
import os, shutil, subprocess
from datetime import datetime
from pdf2image import convert_from_path

keyWords = {"[.oc ": "[.\\textbf{O. Coordinada} ",
            "[.os": "[.\\textbf{O. Simple}",
            "[.or": "[.\\textbf{O. Sub. Relativo}",
            "[.ocm": "[.\\textbf{O. Compuesta}",
            "[.gv": "[.\\textbf{SV}",
            "[.gn": "[.\\textbf{SN}",
            "[.gadj": "[.\\textbf{S.Adj}",
            "[.gadv": "[.\\textbf{S.Adv}",
            "[.gp": "[.\\textbf{S.Prep}",
            "[.det": "[.\\textit{det.}",
            "[.n ": "[.\\textit{nombre} ",
            "[.np": "[.\\textit{n. propio}",
            "[.v ": "[.\\textit{verbo} ",
            "[.vc ": "[.\\textit{verbo} ",
            "[.inf": "[.\\textit{verbo}",
            "[.adj": "[.\\textit{adj.}",
            "[.adv": "[.\\textit{adv.}",
            "[.conj": "[.\\textit{conj.}",
            "[.prep": "[.\\textit{prep.}", 
            "[.pro ": "[.\\textit{pron.} "
            }

def parser(sol, keyWords): 
    '''tex_header = "\\documentclass{standalone}\n\\usepackage{qtree}\n\\begin{document}\n\\Tree "'''
    tex_header = "\\documentclass{standalone}\\n\\usepackage{qtree}\\n\\begin{document}\\n\\footnotesize\\n\\Tree "

    tex_body = "[." + sol.replace("(", " [.").replace(", ", "] [.").replace(")", " ] ") + " ]\n" 
    tex_foot = "\\end{document}"

    for word in keyWords.keys(): 
        tex_body = tex_body.replace(word, keyWords[word])

    file_name = datetime.now().strftime("%d-%m-%Y_%H-%M-%S") + ".tex"

    with open(file_name, "w", encoding='utf-8') as tex: 
        tex.write((tex_header + tex_body + tex_foot).replace("'", ""))

    return file_name

def compile(file): 
    temp = [".aux", ".log"]
    print(f"📄 Compilando LaTeX: {file}")

    try:
        result = subprocess.run(
            ["pdflatex", "-interaction=nonstopmode", file],
            stdout=subprocess.PIPE,
            stderr=subprocess.PIPE,
            timeout=15,
            text=True
        )
        if result.returncode != 0:
            print("❌ pdflatex falló con error:")
            print(result.stderr)
            return False

    except subprocess.TimeoutExpired:
        print("❌ pdflatex se quedó colgado (timeout).")
        return False
    except Exception as e:
        print("❌ Error inesperado:", e)
        return False

    for temp_file in temp: 
        try:
            os.remove(file.replace(".tex", temp_file))
        except FileNotFoundError:
            pass

    return os.path.exists(file.replace(".tex", ".pdf"))

def toJPG(file): 
    pdf_path = file.replace(".tex", ".pdf")
    if os.path.exists(pdf_path):
        pdf = convert_from_path(pdf_path, dpi=75)
        pdf[0].save(file.replace(".tex", ".jpg"), "JPEG")
        os.remove(pdf_path)
    else:
        print("❌ No se encontró el PDF para convertirlo a JPG.")

def show(file, mode): 
    if mode == "-pdf": 
        if compile(file):
            os.startfile(file.replace(".tex", ".pdf"))
            os.remove(file)
    elif mode == "-img": 
        if compile(file):
            toJPG(file)
            os.startfile(file.replace(".tex", ".jpg"))
            os.remove(file)
    elif mode == "-latex":
        print(f"✅ Archivo .tex generado y conservado: {file}")

def main(prolog_input, mode): 
    p = parser(prolog_input, keyWords)
    show(p, mode)
    if os.path.exists('__pycache__'):
        shutil.rmtree('__pycache__')
