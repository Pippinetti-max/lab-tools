"""Verifica dell'installazione di lab-tools.

Stampa le versioni effettivamente installate, da riportare nel verbale
delle operazioni tecniche o nella sezione "Materiali e metodi".
Uso: .venv/bin/python install/verifica.py
"""
import importlib
import importlib.metadata
import platform
import shutil
import subprocess
import sys
from datetime import date

PYTHON = ["matchms", "pyopenms", "pymzml", "pyteomics", "rdkit", "pubchempy",
          "numpy", "pandas", "scipy", "statsmodels", "pint", "uncertainties",
          "matplotlib", "seaborn", "pyzotero"]
R = ["tidyverse", "deSolve", "PKNCA", "PKPDsim", "xcms", "Spectra", "MetaboAnnotation"]


def versione_py(nome):
    try:
        mod = importlib.import_module(nome)
    except ImportError:
        return None
    try:
        return importlib.metadata.version(nome)
    except importlib.metadata.PackageNotFoundError:
        return getattr(mod, "__version__", "installato")


def versioni_r(pacchetti):
    if not shutil.which("Rscript"):
        return {p: None for p in pacchetti}
    codice = "; ".join(
        f'cat("{p}", if (requireNamespace("{p}", quietly=TRUE)) '
        f'as.character(packageVersion("{p}")) else "NA", "\\n")' for p in pacchetti)
    out = subprocess.run(["Rscript", "-e", codice], capture_output=True, text=True).stdout
    righe = dict(r.split() for r in out.splitlines() if len(r.split()) == 2)
    return {p: (None if righe.get(p, "NA") == "NA" else righe[p]) for p in pacchetti}


def riga(nome, versione):
    stato = "OK " if versione else "-- "
    print(f"  {stato} {nome:<18} {versione or 'NON INSTALLATO'}")
    return bool(versione)


def main():
    print(f"Verifica lab-tools - {date.today().isoformat()}")
    print(f"Sistema: {platform.platform()} | Python {platform.python_version()}\n")

    print("Python")
    ok_py = all([riga(p, versione_py(p)) for p in PYTHON])

    print("\nR")
    for p, v in versioni_r(R).items():
        riga(p, v)

    print("\nStrumenti a riga di comando")
    for cmd, arg in [("R", "--version"), ("quarto", "--version"), ("java", "-version")]:
        if shutil.which(cmd):
            r = subprocess.run([cmd, arg], capture_output=True, text=True)
            righe = [x for x in (r.stdout + r.stderr).splitlines()
                     if x.strip() and not x.startswith("Picked up")]
            riga(cmd, righe[0].strip() if righe else "installato")
        else:
            riga(cmd, None)

    sys.exit(0 if ok_py else 1)


if __name__ == "__main__":
    main()
