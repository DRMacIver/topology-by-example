"""Cited-entries-only bibliographies for the monographs.

A monograph's generator writes ``generated/references.bib`` holding exactly the entries of
``data/sources/index.yaml`` that the monograph cites, so adding an uncited source never changes
a monograph.  Cited keys are read from all of the monograph's TeX: its hand-written files, the
shared preamble, and the generated TeX (taken in memory, so it need not be on disk yet).  A key
found in neither ``index.yaml`` nor the monograph's ``extra_refs.bib`` is an error.
"""
from __future__ import annotations

import re
from pathlib import Path

#: ``\cite``, ``\citep``, ``\nocite``, ... with up to two optional arguments and one key list
CITE_RE = re.compile(r"\\(?:no)?cite[A-Za-z]*\*?\s*(?:\[[^\]]*\]\s*){0,2}\{([^}]*)\}")
_COMMENT_RE = re.compile(r"(?<!\\)((?:\\\\)*)%[^\n]*")
_BIB_KEY_RE = re.compile(r"@\w+\s*\{\s*([^,\s]+)\s*,")


class BibliographyError(Exception):
    """A citation cannot be resolved, or cannot be resolved to a finite set of entries."""


def strip_tex_comments(text: str) -> str:
    if "%" not in text:
        return text
    return "\n".join(_COMMENT_RE.sub(r"\1", line) if "%" in line else line for line in text.split("\n"))


def cited_keys(texts: list[str]) -> set[str]:
    """Every key used in a citation command of ``texts`` (comments ignored)."""
    keys: set[str] = set()
    for text in texts:
        for group in CITE_RE.findall(strip_tex_comments(text)):
            keys.update(k.strip() for k in group.split(",") if k.strip())
    return keys


def bib_keys(bib_text: str) -> set[str]:
    return set(_BIB_KEY_RE.findall(strip_tex_comments(bib_text)))


def monograph_tex(mdir: Path, preamble: Path | None, generated_tex: dict[str, str]) -> list[str]:
    """Texts of all hand-written TeX of the monograph (not under ``generated/``) and the generated TeX."""
    texts = [
        p.read_text(encoding="utf-8")
        for p in sorted(mdir.rglob("*.tex"))
        if "generated" not in p.relative_to(mdir).parts
    ]
    if preamble is not None and preamble.is_file():
        texts.append(preamble.read_text(encoding="utf-8"))
    texts.extend(t for name, t in sorted(generated_tex.items()) if name.endswith(".tex"))
    return texts


def cited_entries(
    monograph_id: str,
    mdir: Path,
    preamble: Path | None,
    generated_tex: dict[str, str],
    index_entries: list[dict],
) -> list[dict]:
    """The entries of ``index_entries`` cited by the monograph, in index order."""
    cited = cited_keys(monograph_tex(mdir, preamble, generated_tex))
    if "*" in cited:
        raise BibliographyError(
            f"{monograph_id}: \\nocite{{*}} would cite every bibliography entry; "
            "cite entries by key (the generated bibliography holds cited entries only)"
        )
    extra = mdir / "extra_refs.bib"
    available = {e["id"] for e in index_entries}
    if extra.is_file():
        manual = bib_keys(extra.read_text(encoding="utf-8"))
        duplicates = sorted(cited & available & manual)
        if duplicates:
            raise BibliographyError(
                f"{monograph_id}: remove duplicate key(s) from extra_refs.bib already "
                f"in generated/references.bib: {', '.join(duplicates)}"
            )
        available |= manual
    missing = sorted(cited - available)
    if missing:
        raise BibliographyError(
            f"{monograph_id}: citation key(s) with no bibliography entry (neither in "
            f"data/sources/index.yaml nor in extra_refs.bib): {', '.join(missing)}"
        )
    return [e for e in index_entries if e["id"] in cited]
