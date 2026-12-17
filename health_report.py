import subprocess
from datetime import datetime
from fpdf import FPDF

HEALTH_COMMANDS = [
    ("1. Cluster Info", ["kubectl", "cluster-info"]),
    ("2. Nodes Health & Capacity", ["kubectl", "get", "nodes", "-o", "wide"]),
    ("3. Node CPU & Memory Usage", ["kubectl", "top", "nodes"]),
    ("4. Control Plane & System Pods Health", ["kubectl", "get", "pods", "-n", "kube-system", "-o", "wide"]),
    ("5. Unhealthy / Non-Running Pods (All Namespaces)", ["kubectl", "get", "pods", "-A", "--field-selector=status.phase!=Running"]),
    ("6. Recent Cluster Warnings & Errors", ["kubectl", "get", "events", "-A", "--field-selector=type=Warning"]),
    ("7. prod-ns Resource Quota & Usage", ["kubectl", "describe", "quota", "-n", "prod-ns"]),
    ("8. prod-ns All Resources", ["kubectl", "get", "all,cm,secret", "-n", "prod-ns", "-o", "wide"]),
]

class HealthPDF(FPDF):
    def header(self):
        self.set_font("Helvetica", "B", 14)
        self.cell(0, 10, "Kubernetes Cluster Health Report", border=False, ln=True, align="C")
        self.set_font("Helvetica", "I", 9)
        self.cell(0, 6, f"Generated on: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}", ln=True, align="C")
        self.ln(4)

    def footer(self):
        self.set_y(-15)
        self.set_font("Helvetica", "I", 8)
        self.cell(0, 10, f"Page {self.page_no()}", align="C")

def run_cmd(cmd):
    res = subprocess.run(cmd, capture_output=True, text=True, check=False)
    output = res.stdout.strip() if res.stdout.strip() else res.stderr.strip()
    return output if output else "No issues or output found."

def create_report(filename="cluster_health_report.pdf"):
    pdf = HealthPDF(orientation="L", unit="mm", format="A4")
    pdf.set_auto_page_break(auto=True, margin=15)
    pdf.add_page()

    for title, cmd in HEALTH_COMMANDS:
        pdf.set_font("Helvetica", "B", 11)
        pdf.set_fill_color(220, 230, 240)
        pdf.cell(0, 8, f"  {title}", ln=True, fill=True)
        pdf.ln(2)

        pdf.set_font("Courier", size=8)
        raw_text = run_cmd(cmd)
        clean_text = raw_text.encode("latin-1", "replace").decode("latin-1")
        pdf.multi_cell(0, 4.5, clean_text)
        pdf.ln(5)

    pdf.output(filename)
    print(f"Health report saved successfully: {filename}")

if __name__ == "__main__":
    create_report()
