"""Data-integrity checks for the 30-property monograph (monograph/).

Runs without TeX installed so the Python CI job validates:
  1. All generated LaTeX/BibTeX files in monograph/generated/ are strictly up to date.
  2. Every .tex and .bib source file under monograph/ is pure ASCII.
  3. Every ZFC base space (181), every active conditional seed space (33), and every
     irredundant exclusion theorem (104) has a unique label in monograph/chapters/.
  4. Every \\cite{...} key used in monograph/chapters/ resolves in references.bib or extra_refs.bib.
"""
from __future__ import annotations

import importlib.util
import re
from collections import Counter
from pathlib import Path

import pytest

from topology_by_example import REPO_ROOT

MONOGRAPH_DIR = REPO_ROOT / "monograph"
CHAPTERS_DIR = MONOGRAPH_DIR / "chapters"
GENERATED_DIR = MONOGRAPH_DIR / "generated"


def _load_generator():
    spec = importlib.util.spec_from_file_location("monograph_generate", MONOGRAPH_DIR / "generate.py")
    assert spec and spec.loader
    mod = importlib.util.module_from_spec(spec)
    spec.loader.exec_module(mod)
    return mod


@pytest.mark.integration
def test_monograph_generated_files_up_to_date():
    gen = _load_generator()
    expected = gen.build_all()
    for name, content in expected.items():
        path = GENERATED_DIR / name
        assert path.is_file(), f"Missing generated monograph file: {path}"
        assert path.read_text(encoding="utf-8") == content, (
            f"Stale monograph generated file {path.relative_to(REPO_ROOT)}; "
            f"run `uv run python monograph/generate.py`"
        )


def test_monograph_sources_are_pure_ascii():
    bad = []
    for path in sorted(MONOGRAPH_DIR.rglob("*")):
        if path.suffix not in {".tex", ".bib"}:
            continue
        data = path.read_bytes()
        non_ascii = [(i, b) for i, b in enumerate(data) if b >= 128]
        if non_ascii:
            bad.append(f"{path.relative_to(REPO_ROOT)}: {len(non_ascii)} non-ASCII byte(s)")
    assert not bad, "\n".join(bad)


def test_monograph_labels_and_citations_complete():
    chapter_texts = {
        p.name: p.read_text(encoding="utf-8")
        for p in sorted(CHAPTERS_DIR.glob("*.tex"))
    }
    all_text = "\n".join(chapter_texts.values())

    # 1. Every space indexed in Appendix B has a unique \spacelabel{...}
    app_spaces = (GENERATED_DIR / "appendix_spaces.tex").read_text(encoding="utf-8")
    expected_spaces = set(re.findall(r"\\hyperref\[sp:([^\]]+)\]", app_spaces))
    found_spaces = Counter(re.findall(r"\\spacelabel\{([^}]+)\}", all_text))
    missing_spaces = sorted(expected_spaces - set(found_spaces))
    dup_spaces = sorted(k for k, v in found_spaces.items() if v > 1)
    assert not missing_spaces, f"Missing \\spacelabel for spaces: {missing_spaces}"
    assert not dup_spaces, f"Duplicate \\spacelabel definitions: {dup_spaces}"

    # 2. Every theorem indexed in Appendix C has a unique \thmlabel{...}
    app_theorems = (GENERATED_DIR / "appendix_theorems.tex").read_text(encoding="utf-8")
    expected_thms = set(re.findall(r"\\ref\{thm:([^}]+)\}", app_theorems))
    found_thms = Counter(re.findall(r"\\thmlabel\{([^}]+)\}", all_text))
    missing_thms = sorted(expected_thms - set(found_thms))
    dup_thms = sorted(k for k, v in found_thms.items() if v > 1)
    assert not missing_thms, f"Missing \\thmlabel for theorems: {missing_thms}"
    assert not dup_thms, f"Duplicate \\thmlabel definitions: {dup_thms}"

    # 3. Every \cite{...} key resolves in references.bib or extra_refs.bib
    bib_text = (
        (GENERATED_DIR / "references.bib").read_text(encoding="utf-8")
        + "\n"
        + (MONOGRAPH_DIR / "extra_refs.bib").read_text(encoding="utf-8")
    )
    bib_keys = set(re.findall(r"@\w+\{([^,\s]+),", bib_text))
    cited_keys: set[str] = set()
    for match in re.findall(r"\\cite(?:\[[^\]]*\])?\{([^}]+)\}", all_text):
        for key in match.split(","):
            cited_keys.add(key.strip())
    missing_cites = sorted(cited_keys - bib_keys)
    assert not missing_cites, f"Undefined citation key(s): {missing_cites}"
