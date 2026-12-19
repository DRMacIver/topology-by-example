"""Synthetic tests for the cited-entries-only monograph bibliography (monograph_bib)."""
from __future__ import annotations

import pytest

from topology_by_example.monograph_bib import BibliographyError, bib_keys, cited_entries, cited_keys

INDEX = [{"id": "a"}, {"id": "b"}, {"id": "c"}, {"id": "unused"}]


def test_cited_keys_forms():
    text = r"""
    \cite{a} \citep[p.~3]{b,  c} \citet[see][Ch.~2]{d} \nocite{e}
    \cite[Example~1]{f}
    % \cite{commented}
    50\% of \cite{g} % \cite{h}
    \\% \cite{i}
    """
    assert cited_keys([text]) == {"a", "b", "c", "d", "e", "f", "g"}


def _monograph(tmp_path, chapter, extra=None, generated=None):
    (tmp_path / "chapters").mkdir()
    (tmp_path / "chapters" / "1.tex").write_text(chapter)
    if extra is not None:
        (tmp_path / "extra_refs.bib").write_text(extra)
    return tmp_path, generated or {}


def test_cited_entries_selects_cited_in_index_order(tmp_path):
    mdir, gen = _monograph(tmp_path, r"\cite{c} % \cite{unused}", generated={"t.tex": r"\cite[x]{a}"})
    got = cited_entries("m", mdir, None, gen, INDEX)
    assert [e["id"] for e in got] == ["a", "c"]


def test_extra_refs_satisfy_citation_without_entry(tmp_path):
    mdir, gen = _monograph(tmp_path, r"\cite{old-1921,a}", extra="@article{old-1921,\n title={T}\n}\n")
    assert [e["id"] for e in cited_entries("m", mdir, None, gen, INDEX)] == ["a"]
    assert bib_keys("@article{k1,\n x\n}\n% @book{k2,\n") == {"k1"}


def test_only_generated_keys_can_conflict_with_extra_refs(tmp_path):
    mdir, gen = _monograph(tmp_path, r"\cite{b}", extra="@book{a, title={A}}")
    assert cited_entries("m", mdir, None, gen, INDEX) == [{"id": "b"}]
    with pytest.raises(BibliographyError, match=r"m: .*extra_refs\.bib.*references\.bib: a"):
        cited_entries("m", mdir, None, {"t.tex": r"\cite{a}"}, INDEX)


def test_missing_key_is_an_error_naming_key_and_monograph(tmp_path):
    mdir, gen = _monograph(tmp_path, r"\cite{a,nope}", generated={"t.tex": r"\cite{also-nope}"})
    with pytest.raises(BibliographyError, match=r"m: .*also-nope, nope"):
        cited_entries("m", mdir, None, gen, INDEX)


def test_nocite_star_is_an_error(tmp_path):
    mdir, gen = _monograph(tmp_path, r"\nocite{*}")
    with pytest.raises(BibliographyError, match="nocite"):
        cited_entries("m", mdir, None, gen, INDEX)


def test_citations_in_main_tex_and_preamble_count(tmp_path):
    mdir, gen = _monograph(tmp_path, "")
    (mdir / "main.tex").write_text(r"\cite{a}")
    pre = tmp_path / "preamble.tex"
    pre.write_text(r"\nocite{b}")
    assert [e["id"] for e in cited_entries("m", mdir, pre, gen, INDEX)] == ["a", "b"]
