import subprocess
from datetime import datetime
from fpdf import FPDF

# List of kubectl commands to capture
COMMANDS = [
    ("Cluster Info", ["kubectl", "cluster-info"]),
    ("Cluster Version", ["kubectl", "version", "--short"]),
    ("Nodes Status", ["kubectl", "get", "nodes", "-o", "wide"]),
    ("Namespace Details (prod-ns)", ["kubectl", "describe", "ns", "prod-ns"]),
    ("All Resources in prod-ns", ["kubectl", "get", "all,cm,secret,quota", "-n", "prod-ns", "-o", "wide"]),
    ("Pod Details (prod-ns)", ["kubectl", "describe", "pods", "-n", "prod-ns"]),
]

class PDFReport(FPDF):
    def header(self):
        self.set_font("Helvetica", "B", 14)
        self.cell(0, 10, "Kubernetes Cluster & Namespace Report (prod-ns)", border=False, ln=True, align="C")
        self.set_font("Helvetica", "I", 9)
        self.cell(0, 6, f"Generated on: {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}", ln=True, align="C")
        self.ln(5)

    def footer(self):
        self.set_y(-15)
        self.set_font("Helvetica", "I", 8)
        self.cell(0, 10, f"Page {self.page_no()}", align="C")

def run_command(cmd):
    try:
        result = subprocess.run(cmd, capture_output=True, text=True, check=False)
        output = result.stdout if result.stdout else result.stderr
        # Remove ANSI color codes if kubectl outputs any
        return output.replace("\x1b[0;32m", "").replace("\x1b[0;33m", "").replace("\x1b[0m", "")
    except Exception as e:
        return f"Error running command {' '.join(cmd)}: {e}"

def generate_pdf(filename="cluster_report.pdf"):
    pdf = PDFReport(orientation="L", unit="mm", format="A4") # Landscape fits wide kubectl tables better
    pdf.set_auto_page_break(auto=True, margin=15)
    pdf.add_page()

    for title, cmd in COMMANDS:
        # Section Header
        pdf.set_font("Helvetica", "B", 11)
        pdf.set_fill_color(230, 230, 230)
        pdf.cell(0, 8, f"  {title}  ({' '.join(cmd)})", ln=True, fill=True)
        pdf.ln(2)

        # Command Output (Monospace font preserves table alignment)
        pdf.set_font("Courier", size=8)
        output = run_command(cmd)
        # Encode safely for standard PDF fonts
        safe_output = output.encode("latin-1", "replace").decode("latin-1")
        pdf.multi_cell(0, 4.5, safe_output)
        pdf.ln(5)

    pdf.output(filename)
    print(f"Successfully saved report to {filename}")

if __name__ == "__main__":
    generate_pdf()

