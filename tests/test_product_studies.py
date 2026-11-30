"""Studies whose witnesses are products (``combine: product``), the derivation of nonemptiness
through constructions, and conditional results with exceptions, on synthetic variants of the toy
fixture (tests/study_fixtures.py)."""

from __future__ import annotations

import dataclasses
import json
import re
import shutil
from pathlib import Path

import pytest
import study_fixtures as sf

from topology_by_example.content import (
    ConditionalResult,
    established_conditions,
    evaluate,
    load_content,
    validate_content,
)
from topology_by_example.content_lean import _render_conditional, _render_slice
from topology_by_example.slices import (
    Refuted,
    Witness,
    check_slice,
    conditional_unsettled,
    decide,
    except_rows,
    main,
    parse_row,
    pretty,
    status_rollup,
)

FIXTURE = Path(__file__).parent / "fixtures" / "content"


@pytest.fixture
def copy(tmp_path):
    dest = tmp_path / "content"
    shutil.copytree(FIXTURE, dest)
    return dest


@pytest.fixture
def product(copy):
    return load_content(sf.product_study(copy))


# ---------------------------------------------------------------------------
# The record and its validation


def test_combine_field(copy, product):
    assert load_content(FIXTURE).slices["toy"].combine == "sum"
    assert product.slices["toy"].combine == "product"
    assert validate_content(product) == []
    sf.set_slice(copy, "combine: product\n", "combine: wedge\n")
    assert any("'combine' must be one of sum, product" in p for p in load_content(copy).problems)


def test_product_study_validation(copy):
    sf.product_study(copy)
    (copy / "operators" / "product.md").unlink()
    for pid in ("alpha", "beta", "gamma"):
        (copy / "theorems" / f"product-{pid}.md").unlink()
    probs = validate_content(load_content(copy))
    assert any("the slice algorithm needs the operator 'product'" in p for p in probs)
    sf.write(copy / "operators" / "product.md", sf.PRODUCT_OPERATOR)
    (copy / "conditions.yaml").write_text("")
    probs = validate_content(load_content(copy))
    assert any("a product study needs the side condition 'nonempty'" in p for p in probs)


def test_product_study_with_open_combinations_is_refused(copy):
    sf.product_study(copy)
    shutil.rmtree(copy / "spaces" / "pair")
    sf.set_slice(copy, "base_spaces: [top, s011, s110, s001]", "base_spaces: [top, s011, s110]")
    sf.problem(copy, "[[~alpha, ~beta]]")
    c = load_content(copy)
    assert validate_content(c) == []
    problems = check_slice(c, c.slices["toy"]).problems
    assert "a study combining its witnesses by 'product' with open combinations is not supported (open: 000, 001)" \
        in problems
    sf.set_slice(copy, "top_space: top\n", "top_space: top\nconditional_spaces: [s001]\n")
    assert any("a product study with open combinations (and so 'conditional' or 'conditional_spaces') is not "
               "supported" in p for p in validate_content(load_content(copy)))


# ---------------------------------------------------------------------------
# decide and the check


def test_decide_builds_products(product):
    s = product.slices["toy"]
    assert decide(product, s, parse_row(s, "111")) == Witness("top")
    assert decide(product, s, parse_row(s, "011")) == Witness("s011")
    assert decide(product, s, parse_row(s, "010")) == Witness(("product", ("s011", "s110")))
    w = decide(product, s, parse_row(s, "000"))
    assert w == Witness(("product", (("product", ("s011", "s110")), "s001")))
    assert pretty(w.expression) == "s011 × s110 × s001"
    assert decide(product, s, parse_row(s, "100")) == Refuted("alpha-implies-beta")


def test_check_evaluates_through_the_product_theorems(product):
    s = product.slices["toy"]
    rep = check_slice(product, s)
    assert rep.ok, rep.problems
    assert sum(1 for r in rep.results.values() if r.kind == "witness") == 6
    row = evaluate(product, ("product", (("product", ("s011", "s110")), "s001")))
    assert {p: row.get(p) for p in s.properties} == {"alpha": False, "beta": False, "gamma": False}
    used = {d.theorem for d in row.derivations.values() if d.theorem}
    assert used <= {"product-alpha", "product-beta", "product-gamma", "alpha-implies-beta"}
    assert {"product-alpha", "product-beta", "product-gamma"} <= used


def test_basic_examples_of_a_product_study_must_be_nonempty(copy):
    sf.product_study(copy)
    p = copy / "spaces" / "s001" / "index.md"
    p.write_text(p.read_text().replace("conditions:\n  - {condition: nonempty, status: proved}\n", ""))
    c = load_content(copy)
    rep = check_slice(c, c.slices["toy"])
    assert ("base space s001: the witnesses of a product study are products of its basic examples, whose properties "
            "the product theorems give only for nonempty factors; record that s001 is nonempty (conditions: "
            "[{condition: nonempty, status: ...}] on the space)") in rep.problems
    # and the products with s001 are then not evaluated
    assert any("product(product(s011, s110), s001) leaves alpha undetermined" in x for x in rep.problems)


def test_sum_study_unaffected_by_combine(copy):
    """A sum study still builds sums, and the content check of the plain fixture passes."""
    c = load_content(copy)
    s = c.slices["toy"]
    assert decide(c, s, parse_row(s, "010")) == Witness(("sum", ("s011", "s110")))
    assert check_slice(c, s).ok


# ---------------------------------------------------------------------------
# Nonemptiness through constructions


def test_nonempty_through_products_and_sums(product):
    c = product
    assert established_conditions(c, "s011") == {"nonempty": "proved"}
    # nested products of nonempty spaces, as witness expressions and with repeated arguments
    assert established_conditions(c, "product(s011, s110)") == {"nonempty": "proved"}
    assert established_conditions(c, "product(product(s011, s110), s001)") == {"nonempty": "proved"}
    assert established_conditions(c, "product(s011, s011)#2") == {"nonempty": "proved"}
    # a space built by the product (or a sum) as a record of the content
    assert established_conditions(c, "pair") == {"nonempty": "proved"}  # s110 + s001


def test_nonempty_needs_every_factor_but_one_summand(copy):
    sf.product_study(copy)
    for sid in ("s110", "s001"):
        p = copy / "spaces" / sid / "index.md"
        p.write_text(p.read_text().replace("conditions:\n  - {condition: nonempty, status: proved}\n", ""))
    p = copy / "spaces" / "s011" / "index.md"
    p.write_text(p.read_text().replace("status: proved}", "status: lean, lean: instance}"))
    c = load_content(copy)
    assert established_conditions(c, "product(s011, s110)") == {}
    assert established_conditions(c, "product(s011, top)") == {"nonempty": "proved"}  # the weakest status
    assert established_conditions(c, "product(s011, s011)") == {"nonempty": "lean"}
    assert established_conditions(c, "sum(s110, s011)") == {"nonempty": "lean"}  # the best summand
    assert established_conditions(c, "sum(s110, top)") == {"nonempty": "proved"}
    assert established_conditions(c, "sum(s110, s001)") == {}
    assert established_conditions(c, "pair") == {}
    assert established_conditions(c, "no-such-space") == {}
    # other operators pass nothing on
    assert established_conditions(c, "countable-power(s011)") == {}


# ---------------------------------------------------------------------------
# The status roll-up and the command line


def test_status_rollup_of_a_product_study(product):
    r = status_rollup(product, product.slices["toy"])
    assert r["combine"] == "product"
    assert r["check"]["ok"] and r["rows"]["witness"] == 6
    assert r["theorems"]["transfer"]["proved"] == 3  # the product theorems, not the sum ones
    assert r["conditional"] == []
    assert status_rollup(load_content(FIXTURE), load_content(FIXTURE).slices["toy"])["combine"] == "sum"


def test_cli_shows_products(copy, capsys):
    sf.product_study(copy)
    assert main(["--content", str(copy), "decide", "--slice", "toy", "--row", "000"]) == 0
    assert capsys.readouterr().out == "000: witness s011 × s110 × s001\n"
    assert main(["--content", str(copy), "decide", "--slice", "toy", "--row", "010", "--format", "json"]) == 0
    out = json.loads(capsys.readouterr().out)
    assert out["expression"] == {"operator": "product", "args": ["s011", "s110"]} and out["text"] == "s011 × s110"
    assert main(["--content", str(copy), "table", "--slice", "toy", "--format", "json"]) == 0
    assert json.loads(capsys.readouterr().out)["combine"] == "product"
    assert main(["--content", str(copy), "table", "--slice", "toy"]) == 0
    assert "witnesses combine the basic examples by product" in capsys.readouterr().out


# ---------------------------------------------------------------------------
# The generator


def test_generator_for_a_product_study(product):
    ns = "TopologyByExample.Slices.Toy"
    s = dataclasses.replace(product.slices["toy"], lean={
        "module": f"{ns}.Complete", "correctness": f"{ns}.solve_correct_library",
        "completeness": f"{ns}.exists_topCat_realises_iff_consistent"})
    text = "\n".join(_render_slice(product, s))
    # the shared tree: product witnesses are written with `Expr.node`, read through `.prod`
    assert "(![false, true, false], .witness (.node (.base 1) (.base 2))), -- 010: witness" in text
    assert "(![false, false, false], .witness (.node (.node (.base 1) (.base 2)) (.base 3))), -- 000: witness" in text
    assert f"    ({ns}.data.solve r).CorrectBy .prod {ns}.data {ns}.prop B r :=" in text


# ---------------------------------------------------------------------------
# Conditional results with exceptions


def test_exception_record(copy):
    c = load_content(sf.exception_study(copy))
    s = c.slices["toy"]
    assert validate_content(c) == []
    (cr,) = s.conditional
    assert cr == ConditionalResult(("toy-axiom",), "Toy.completeExcept", "Toy.countExcept",
                                   ((("alpha", False), ("beta", False), ("gamma", True)),), "Toy.exceptRows")
    rep = check_slice(c, s)
    assert rep.ok, rep.problems
    opened = sorted(r for r, x in rep.results.items() if x.kind == "open")
    assert [parse_row(s, x) for x in ("000", "001")] == opened
    assert except_rows(s, cr, opened) == conditional_unsettled(c, s, cr, opened) == [parse_row(s, "001")]
    roll = status_rollup(c, s)["conditional"]
    assert roll == [{"axioms": ["toy-axiom"], "completeness": "Toy.completeExcept", "count": "Toy.countExcept",
                     "except_rows": ["001"], "except_lean": "Toy.exceptRows", "realised": {"min": 5, "max": 6}}]


@pytest.mark.parametrize("except_line, problem", [
    # leaving out nothing that needs leaving out
    ("", "no base or conditional space shows that the open row 001 occurs under these axioms"),
    # leaving out too much: 000 occurs under the axiom
    ("    except: {combinations: [[~alpha, ~beta]], lean: Toy.exceptRows}\n",
     "'except' leaves out every open row, so the result says nothing beyond ZFC"),
    ("    except: {combinations: [[~gamma], [gamma]], lean: Toy.exceptRows}\n",
     "'except' leaves out the open row 000, but s001 has it under these axioms: the exception is exactly the open "
     "rows not shown to occur"),
    # a combination no open row has
    ("    except: {combinations: [[gamma], [alpha]], lean: Toy.exceptRows}\n",
     "the 'except' combination alpha is contained in none of the open rows"),
])
def test_exception_must_be_exactly_the_unsettled_rows(copy, except_line, problem):
    c = load_content(sf.exception_study(copy, except_line))
    problems = check_slice(c, c.slices["toy"]).problems
    assert f"conditional result under toy-axiom: {problem}" in problems


def test_exception_validation(copy):
    sf.exception_study(copy, "    except: {combinations: [[delta]], lean: Toy.exceptRows}\n")
    assert any("'except' combination delta mentions delta, which are not properties of the slice" in p
               for p in validate_content(load_content(copy)))
    sf.set_slice(copy, "    except: {combinations: [[delta]], lean: Toy.exceptRows}\n",
                 "    except: {combinations: [[gamma]]}\n")
    assert any("'except' of a conditional result is {combinations" in p for p in load_content(copy).problems)


def test_generator_for_a_conditional_result_with_exceptions(copy):
    c = load_content(sf.exception_study(copy))
    s = c.slices["toy"]
    text = "\n".join(_render_conditional(c, s, "Ns", 3, 6))
    assert text == "\n".join([
        "",
        "/-! ### Results assuming axioms beyond ZFC -/",
        "",
        "-- completeness assuming toy-axiom, except on the open rows Toy.exceptRows: Toy.completeExcept",
        "-- The rows it leaves out are the content's open rows with one of its 'except' combinations (in any order):",
        "-- 001",
        "example : List.Perm (Toy.exceptRows.map Row.toList) [",
        "    [false, false, true]",
        "    ] := by decide +kernel",
        "example : (True) → ∀ r : Row 3, r ∉ Toy.exceptRows →",
        "    ((∃ X : TopCat.{u}, Realises Ns.prop X r) ↔ Ns.data.Consistent r) :=",
        "  fun h₁ r hr ↦ Toy.completeExcept h₁ (r := r) hr",
        "/-- info: 'Toy.completeExcept' depends on axioms: [propext, Classical.choice, Quot.sound] -/",
        "#guard_msgs (whitespace := lax) in",
        "#print axioms Toy.completeExcept",
        "-- the count assuming toy-axiom: Toy.countExcept",
        "example : (True) → {r : Row 3 | ∃ X : TopCat.{u}, Realises Ns.prop X r}.ncard ∈ Set.Icc 5 6 :=",
        "  fun h₁ ↦ Toy.countExcept h₁",
        "/-- info: 'Toy.countExcept' depends on axioms: [propext, Classical.choice, Quot.sound] -/",
        "#guard_msgs (whitespace := lax) in",
        "#print axioms Toy.countExcept",
    ])
    # the same with the open rows passed in, as `_render_slice` does
    assert "\n".join(_render_conditional(c, s, "Ns", 3, 6, [0, 4])) == text


def test_generator_keeps_the_all_rows_shape(copy):
    c = load_content(sf.exception_study(copy, ""))
    s = c.slices["toy"]
    text = "\n".join(_render_conditional(c, s, "Ns", 3, 6))
    assert "  fun h₁ r ↦ Toy.completeExcept h₁ (r := r)" in text and "List.Perm" not in text
    assert ".ncard = 6 :=" in text
    assert re.search(r"r ∉", text) is None
