param(
  [string]$VENV = ".venv",
  [string]$Python = "python"
)

if (-not (Test-Path $VENV)) {
  Write-Host "Creating virtual environment at $VENV..."
  & $Python -m venv $VENV
} else {
  Write-Host "Virtual environment $VENV already exists."
}

$PyExe = Join-Path $VENV "Scripts\python.exe"
if (-not (Test-Path $PyExe)) {
  Write-Error "Python executable not found in $VENV. Ensure venv was created or specify a valid Python with -Python."
  exit 1
}

& $PyExe -m pip install --upgrade pip setuptools wheel

if (Test-Path "requirements.txt") {
  Write-Host "Installing requirements from requirements.txt..."
  & $PyExe -m pip install -r requirements.txt
  & $PyExe -m ipykernel install --user --name calculator-venv --display-name "Python (calculator .venv)"
  Write-Host "Kernel 'Python (calculator .venv)' installed for Jupyter."
} else {
  Write-Warning "requirements.txt introuvable — installe manuellement ou crée le fichier."
}
