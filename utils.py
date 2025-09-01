# Environment verification at import
try:
    import fitz  # PyMuPDF
    print(f"✓ PyMuPDF {fitz.VersionBind} loaded successfully")
except ImportError as e:
    if "frontend" in str(e):
        print("❌ ERROR: Old 'fitz' package detected. Run: pip uninstall fitz && pip install pymupdf")
    else:
        print(f"❌ ERROR: {e}")
    raise

import docx

def extract_text_from_pdf(file_path):
    text = ""
    doc = fitz.open(file_path)
    for page in doc:
        text += page.get_text()
    doc.close()
    return text

def extract_text_from_docx(file_path):
    doc = docx.Document(file_path)
    return "\n".join([para.text for para in doc.paragraphs])

def clean_text(text):
    return str(text).replace("\x00", "").strip()
