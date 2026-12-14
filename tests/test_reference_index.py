"""The reference index validators catch invented quotes, missed labels and leaked file names."""
import json
from pathlib import Path
import sys
import pytest

sys.path.insert(0, str(Path(__file__).parents[1] / "tools"))
import reference_index as ri

PAGES = {
    11: "3.1.9. Theorem (Tychonoff). The Cartesian product of a family of compact\n"
        "spaces is compact.\nProof. Apply the Alexander subbase lemma.\n",
    12: "Theorem 3.1.9 implies that the cube is compact.\n"
        "3.1.10. Example. The Sorgenfrey line is para-\ncompact but its square is not normal.\n",
}


def item(**changes):
    return dict(dict(kind="theorem", label="3.1.9. Theorem", name="Tychonoff theorem", pdf_page=11,
                     printed_page="5", summary="Products of compact spaces are compact.", quote="",
                     keywords=["compactness", "products"]), **changes)


def chunk(items, dismissed=()):
    return dict(chunk="fabc-c001", source_key="fabc", summary="Compactness of products.",
                text_quality="good", headings=[], conventions=[], items=items,
                dismissed_labels=list(dismissed))


def expected():
    labels = {}
    for page, text in PAGES.items():
        for line in text.splitlines():
            label = ri.detect_labels(line)
            if label:
                labels.setdefault(label, page)
    return [dict(label=label, pdf_page=page) for label, page in labels.items()]


EXAMPLE = item(kind="example", label="Example 3.1.10", name="Sorgenfrey line", pdf_page=12,
               summary="The Sorgenfrey line has a non-normal square.")


def errors(data):
    return ri.validate_chunk(data, PAGES, expected(), "fabc-c001").errors


def test_label_detector_prefers_line_starts_and_headings():
    assert ri.detect_labels("3.1.9. Theorem (Tychonoff). The") == "Theorem 3.1.9"
    assert ri.detect_labels("THEOREM 2. 4 Every space") == "Theorem 2.4"
    assert ri.detect_labels("2.4 THEOREM. Every space") == "Theorem 2.4"
    assert ri.detect_labels("Theorem 3.1.9 implies that the cube") is None
    assert ri.detect_labels("by Theorem 3.1.9 we have") is None
    assert ri.detect_labels("T HEOREM 6.2. The following") == "Theorem 6.2"
    assert ri.detect_labels("2.7. Problems 113") is None
    assert {e["label"] for e in expected()} == {"Theorem 3.1.9", "Example 3.1.10"}


def test_exact_and_ocr_tolerant_quotes_pass():
    quote = "The Sorgenfrey line is paracompact but its square is not normal."
    assert errors(chunk([item(), dict(EXAMPLE, quote=quote)])) == []
    assert ri.find_quote("The Cartesian product of a farnily of compact spaces is compact.",
                         PAGES[11])


def test_invented_quote_is_rejected():
    found = errors(chunk([item(quote="Every product of Hausdorff spaces is Hausdorff."), EXAMPLE]))
    assert any("not found in the text near PDF page 11" in e for e in found)


def test_overlong_or_multi_sentence_quote_is_rejected():
    long_quote = " ".join(["word"] * 31)
    assert any("at most 30 allowed" in e for e in errors(chunk([item(quote=long_quote), EXAMPLE])))
    two = "The Cartesian product of a family of compact spaces is compact. Proof."
    assert any("at most one sentence" in e for e in errors(chunk([item(quote=two), EXAMPLE])))


def test_expected_label_must_be_covered_or_dismissed():
    found = errors(chunk([item()]))
    assert len(found) == 1 and "Example 3.1.10" in found[0]
    assert errors(chunk([item()], [dict(label="Example 3.1.10", reason="OCR artefact")])) == []
    assert errors(chunk([item(label="Theorem 3.1.9"), EXAMPLE])) == []


def test_page_range_and_verbatim_summary():
    found = errors(chunk([item(pdf_page=13), EXAMPLE]))
    assert any("pdf_page" in e for e in found)
    copied = "The Cartesian product of a family of compact spaces is compact proof apply the Alexander lemma"
    assert any("own words" in e for e in errors(chunk([item(summary=copied), EXAMPLE])))


def test_kind_must_match_label_and_duplicates_rejected():
    bad = errors(chunk([item(kind="lemma"), EXAMPLE]))
    assert any("set kind to 'theorem'" in e for e in bad)
    dup = errors(chunk([item(), item(name="again"), EXAMPLE]))
    assert any("merge them" in e for e in dup)


def test_definition_cue_warns_without_failing():
    pages = {11: "Sets are called open if they are unions of basic sets.\n" * 3}
    report = ri.validate_chunk(chunk([]), pages, [], "fabc-c001")
    assert not report.errors and any("definition item" in w for w in report.warnings)
    covered = chunk([item(kind="definition", label="", pdf_page=11)])
    assert not any("definition item" in w for w in ri.validate_chunk(covered, pages, [], "fabc-c001").warnings)


def test_ident_ids():
    ident = dict(key="fabc", source_id="engelking", existing_id=True, title="General Topology",
                 authors=["R. Engelking"], year=1989, kind="book", edition="Revised and completed edition",
                 publisher="Heldermann", isbn=None, journal=None, volume=None, pages=None, edition_note="", subject="Topology.",
                 toc_pages=[3], page_offset_note="", notes="")
    assert ri.validate_ident(ident, {"engelking"}, 500, "fabc").errors == []
    assert ri.validate_ident(dict(ident, existing_id=False), {"engelking"}).errors
    assert ri.validate_ident(dict(ident, source_id="Engelking_1989", existing_id=False), {"x"}).errors
    without = {k: v for k, v in ident.items() if k != "publisher"}
    assert any("publisher" in e for e in ri.validate_ident(without, {"engelking"}).errors)


def test_check_rejects_local_file_names(tmp_path):
    sources = tmp_path / "sources"
    sources.mkdir()
    src = dict(source_id="demo", title="Demo", kind="paper", overview="A. B.", pages=3, structure=[],
               caveats=[])
    (sources / "demo.json").write_text(json.dumps(src))
    record = dict(id="demo:1:1", source_id="demo", kind="theorem", label="", name="", pdf_page=1,
                  printed_page="", section="", summary="A result.", quote="", keywords=[])
    (sources / "demo.items.jsonl").write_text(json.dumps(record) + "\n")
    assert ri.check_index(tmp_path, ["some local copy -- 1984.pdf"]).errors == []
    leaked = dict(record, summary="See some local copy -- 1984.pdf.")
    (sources / "demo.items.jsonl").write_text(json.dumps(leaked) + "\n")
    assert ri.check_index(tmp_path, ["some local copy -- 1984.pdf"]).errors
    assert ri.check_index(tmp_path, []).errors  # the generic ".pdf" tell-tale


def _pairs(ranges):
    """Synthetic observations: (first pdf, last pdf, offset, observations per page)."""
    return [(pdf, str(pdf + k)) for first, last, k, n in ranges for pdf in range(first, last + 1) for _ in range(n)]


def _well_formed(ranges, pages):
    assert all(r["first_pdf"] <= r["last_pdf"] for r in ranges)
    assert all(a["last_pdf"] + 1 == b["first_pdf"] for a, b in zip(ranges, ranges[1:]))
    assert ranges[-1]["last_pdf"] == pages


def test_offsets_never_inverted_or_overlapping():
    # two pages disagree on one page where the offset changes: the page goes to the majority
    pairs = _pairs([(1, 10, 2, 3), (11, 20, 4, 3)]) + [(10, "13")] + [(11, "13")]
    ranges = ri.vote_offsets(pairs, 20)
    _well_formed(ranges, 20)
    assert [r["offset"] for r in ranges] == [2, 4]


def test_offsets_drop_noise_that_interrupts_a_run():
    pairs = _pairs([(1, 40, 5, 4), (41, 41, 6, 3), (42, 80, 5, 4)]) + _pairs([(50, 50, 9, 1)])
    ranges = ri.vote_offsets(pairs, 80)
    _well_formed(ranges, 80)
    assert [(r["first_pdf"], r["last_pdf"], r["offset"]) for r in ranges] == [(1, 80, 5)]
    # a real change of offset, with two runs of any length, is kept
    ranges = ri.vote_offsets(_pairs([(1, 3, 0, 2), (4, 6, 1, 2)]), 6)
    assert [r["offset"] for r in ranges] == [0, 1]


def test_dropped_leading_digit_is_restored():
    rows = [dict(pdf_page=p, printed_page=str(p + 30)) for p in range(1000, 1010)]
    rows += [dict(pdf_page=p, printed_page=str(p + 30 - 1000)) for p in range(1010, 1020)]
    rows += [dict(pdf_page=p, printed_page=str(p + 31)) for p in range(1020, 1030)]
    assert ri.repair_thousands(rows) == 10
    assert [int(r["printed_page"]) - r["pdf_page"] for r in rows] == [30] * 20 + [31] * 10
    # genuine jumps (a new section with a bigger offset) are left alone
    jump = [dict(pdf_page=p, printed_page=str(p + (2 if p < 50 else 9))) for p in range(40, 60)]
    assert ri.repair_thousands(jump) == 0
    ranges = ri.vote_offsets([(r["pdf_page"], r["printed_page"]) for r in rows], 1029)
    assert [r["offset"] for r in ranges] == [30, 31]


def test_local_names_and_leak_check(tmp_path):
    work = tmp_path / "work"
    work.mkdir()
    names = ["Some Title -- 1984.pdf", "general-topology.pdf", "arxiv_1608.00292v8.pdf", "Hodel_Chapter.epub"]
    (work / "files.json").write_text(json.dumps({"files": [dict(name=n, path=n) for n in names]}))
    found = ri.local_names(work)
    assert {n.lower() for n in names} <= set(found)
    assert "general-topology" not in found  # a stem of plain lowercase words is ordinary prose
    assert "some title -- 1984" in found and "arxiv_1608.00292v8" in found and "hodel_chapter" in found
    index = tmp_path / "index"
    (index / "sources").mkdir(parents=True)

    def verdict(text):
        record = dict(id="demo:1:1", source_id="demo", kind="theorem", label="", name="", pdf_page=1,
                      printed_page="", section="", summary=text, quote="", keywords=[])
        (index / "sources" / "demo.json").write_text(json.dumps(dict(
            source_id="demo", title="Demo", kind="paper", overview="A. B.", pages=3, structure=[], caveats=[])))
        (index / "sources" / "demo.items.jsonl").write_text(json.dumps(record) + "\n")
        return ri.check_index(index, found).errors

    assert verdict("A broader general-topology perspective.") == []
    assert verdict("See some title -- 1984 for it.")             # a stem with a digit
    assert verdict("See Hodel_Chapter.")                          # an underscore, upper case
    assert verdict("The preprint arxiv_1608.00292v8 says so.")
    assert verdict("In general-topology.pdf there is more.")      # a full name, even for a plain stem
    assert verdict("In demo.pdf.")                                # the generic extension tell-tale


@pytest.mark.integration
def test_tracked_index_is_valid():
    report = ri.check_index(ri.INDEX, ri.local_names(ri.WORK, ri.INDEX))
    assert report.errors == []
