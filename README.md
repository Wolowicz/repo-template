# NAZWA PROJEKTU

<!-- 1–2 zdania: co robi projekt -->

## Start

```bash
cp .env.example .env        # uzupełnij sekrety lokalnie
pip install pre-commit && pre-commit install
```

## Praca

Issue → gałąź `typ/nr-opis` → commity w Conventional Commits → PR (`Fixes #nr`) → zielony CI → scalenie (squash). Wydania i CHANGELOG tworzy release-please z PR „chore: release”.

---

## Jak używać tego szablonu (usuń tę sekcję w nowym projekcie)

**Nowy projekt z szablonu:**

```powershell
gh repo create NAZWA --template TWOJ-LOGIN/repo-template --public --clone
cd NAZWA
powershell -ExecutionPolicy Bypass -File .\.github\repo-settings\ustawienia-repo.ps1 -Repo TWOJ-LOGIN/NAZWA
pip install pre-commit; pre-commit install
```

Następnie uzupełnij `CLAUDE.md`, `README.md` i datę w `docs/decisions/0001-szablon-repozytorium.md`.

**Co zawiera:**

| Plik | Rola |
|---|---|
| `.github/workflows/ci.yml` | gitleaks, lint, testy i audyt zależności dla Pythona i Node (uruchamia się tylko to, co jest w projekcie), przegląd zależności w PR |
| `.github/workflows/release-please.yml` | automatyczne wydania SemVer i CHANGELOG |
| `.github/dependabot.yml` | cotygodniowe aktualizacje zależności i akcji |
| `.pre-commit-config.yaml` | lokalnie przed commitem: gitleaks, ruff, wykrywanie kluczy, duże pliki |
| `.github/repo-settings/ustawienia-repo.ps1` | ochrona `main`, CodeQL, secret scanning, Dependabot, squash merge |
| `CLAUDE.md`, `docs/STAN.md`, `docs/decisions/` | pamięć projektu dla Claude i dla Ciebie |

**Uwagi:**
- Akcje GitHub są przypięte do konkretnych commitów (SHA); Dependabot będzie je aktualizował.
- Ochrona gałęzi, secret scanning i CodeQL są darmowe w repozytoriach publicznych. W prywatnych wymagają GitHub Pro: jako studentka możesz go dostać za darmo w GitHub Student Developer Pack.
- gitleaks-action jest darmowy dla kont osobistych; w organizacjach wymaga klucza licencyjnego.
