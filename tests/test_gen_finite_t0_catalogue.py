"""The executable catalogue must match the certified construction plan."""

from pathlib import Path
import sys

sys.path.insert(0, str(Path(__file__).resolve().parents[1] / "tools"))
import gen_finite_t0_catalogue as catalogue  # noqa: E402
import gen_finite_t0_witnesses as projected  # noqa: E402


def test_full_rows_project_to_witness_table():
    # The projected table keeps the first 22 coordinates and the final Euler bit.
    words = catalogue.compact.doubles.allowed()
    assert all(0 <= w < 1 << 32 for w in words)
    projections = {(w & ((1 << 22) - 1)) | ((w >> 31) << 22) for w in words}
    assert projections == {w.word for w in projected.parse_witnesses()}


def test_concrete_catalogue():
    gen = catalogue.compact
    initial = gen.plan()
    plan, costs = catalogue.smaller_plan(initial)
    assert initial.words() == plan.words()
    assert costs.keys() == initial.words()
    # Points and maxima after marking one fibre, including composite recipes.
    assert costs[2760910016] == (42, 18)
    assert costs[34612416] == (415, 135)
    assert costs[2165318848] == (108, 46)
    assert catalogue.OUTPUT.read_text() == catalogue.generate(initial)
    root = catalogue.OUTPUT.with_name("FiniteT0Compact.lean")
    assert root.read_text() == gen.classification(initial)
    assert catalogue.recipes(plan).keys() == gen.doubles.allowed()


def test_size_check_reads_built_models(monkeypatch, capsys):
    import json
    from types import SimpleNamespace

    import pytest

    plan = SimpleNamespace(words=lambda: {17, 18, 19})
    monkeypatch.setattr(catalogue, "smaller_plan", lambda p: (p, {17: (6, 4), 18: (10, 4)}))
    sizes = {17: 6, 18: 10}

    def export(args, *, cwd, **kwargs):
        assert (cwd / "lakefile.toml").exists()
        assert args[:4] == ["lake", "env", "lean", "--run"]
        assert Path(args[4]).is_file()
        assert args[5:] == ["--all-sizes"]
        return SimpleNamespace(stdout="".join(
            json.dumps({"word": w, "size": n}) + "\n" for w, n in sizes.items()))

    monkeypatch.setattr(catalogue.subprocess, "run", export)
    with pytest.raises(ValueError, match="every catalogue word"):
        catalogue.check_sizes(plan)
    plan.words = lambda: {17, 18}
    catalogue.check_sizes(plan)
    assert "Lean enumerated 2 witnesses" in capsys.readouterr().out
    sizes[19] = 9
    with pytest.raises(ValueError, match="unexpected"):
        catalogue.check_sizes(plan)
    del sizes[19]
    sizes[18] = 11
    with pytest.raises(ValueError, match="Word 18 has 11 points"):
        catalogue.check_sizes(plan)


def test_fence_can_revisit_a_peak():
    import pytest

    # Three incomparable minima below a common maximum force a repeated visit.
    peaks, valleys, visits = catalogue.fence((1, 2, 4, 15))
    assert len(peaks) == len(valleys) == 5
    assert peaks.count(3) == 2
    assert [peaks[i] for i in visits] == list(range(4))
    with pytest.raises(ValueError, match="components"):
        catalogue.fence((1, 2))


def test_bundle_attachment_certificates():
    import gen_finite_t0_bundle_attachment as attachment

    for suffix, text in attachment.generate().items():
        path = catalogue.compact.doubles.DIRECTORY / f"FiniteT0FastBundle{suffix}.lean"
        assert path.read_text() == text


def test_higman_double_certificates():
    import gen_finite_t0_bundle_attachment as attachment

    for suffix, text in attachment.generate_double().items():
        path = catalogue.compact.doubles.DIRECTORY / f"FiniteT0FastDouble{suffix}.lean"
        assert path.read_text() == text


def test_distinct_sum_obstructions():
    # The rationally acyclic pair has Euler number two. Mixing zero and nonzero also
    # guarantees a nonzero sum. Two unspecified nonzero numbers may cancel.
    x = 1419256000
    y = 2144871616
    assert catalogue.distinct_sum(x, y) == 1150288064
    assert catalogue.distinct_sum(y, x) is None
    assert catalogue.distinct_sum(x, x) is None
    assert catalogue.distinct_sum(x, y | 1) is None
    assert catalogue.distinct_sum(x ^ 8192, y) is None
    assert catalogue.distinct_sum(x ^ (1 << 28), y) is None
    assert catalogue.distinct_sum(x, 2200962240) == 3145920
