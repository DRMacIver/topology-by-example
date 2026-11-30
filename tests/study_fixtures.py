"""Synthetic variants of the toy content fixture (tests/fixtures/content) for studies with chains,
open combinations and conditional spaces. Each builder edits a writable copy in place.

The toy fixture: properties alpha, beta, gamma; alpha => beta; sum transfers (iff-all) for all
three; base spaces top (111), s011, s110, s001; pair = s110 + s001.
"""

from pathlib import Path

CHAIN_KEY = "alpha-implies-delta--delta-implies-beta"

TOY_AXIOM = """---
name: Toy axiom
abbreviation: TA
consistency: cited
lean: "True"
references:
  - {source: toy-book, locator: "p. 1", note: "consistency of the toy axiom"}
  - {source: toy-book, locator: "p. 2", note: "consistency of the negation of the toy axiom"}
---
## Statement

Toy.
"""


def write(path: Path, text: str) -> None:
    path.parent.mkdir(parents=True, exist_ok=True)
    path.write_text(text, encoding="utf-8")


def forms(adjective: str) -> str:
    """A property's ``forms`` front-matter line, for a toy property named by an adjective."""
    a = adjective
    return (f"forms: {{adjective: {a}, predicate: is {a}, negation: is not {a}, plural: are {a}, "
            f"plural_negation: are not {a}}}\n")


def secondary(root: Path, pid: str = "delta", lean: str = "ToyDelta X") -> None:
    write(root / "properties" / f"{pid}.md",
          f"---\nname: {pid.title()}\n{forms(pid)}role: secondary\nlean: \"{lean}\"\n---\nA secondary property.\n")


def implication(root: Path, tid: str, hyps: str, concl: str, extra: str = "") -> None:
    write(root / "theorems" / f"{tid}.md",
          f"---\nname: {tid.replace('-', ' ').capitalize()}\nkind: implication\nhypotheses: [{hyps}]\n"
          f"conclusion: {concl}\n{extra}status: proved\n---\nx\n")


def set_slice(root: Path, old: str, new: str) -> None:
    p = root / "slices" / "toy.md"
    text = p.read_text()
    assert old in text, old
    p.write_text(text.replace(old, new))


def chain_study(root: Path) -> Path:
    """alpha => beta replaced by alpha => delta => beta through a secondary property delta; the
    study lists the chain, so its basis still rules out "alpha, not beta"."""
    (root / "theorems" / "alpha-implies-beta.md").unlink()
    secondary(root)
    implication(root, "alpha-implies-delta", "alpha", "delta")
    implication(root, "delta-implies-beta", "delta", "beta")
    set_slice(root, "top_space: top\n", "top_space: top\nchains:\n  - [alpha-implies-delta, delta-implies-beta]\n")
    return root


def problem(root: Path, combinations: str, studies: str = "[toy]", axioms: str = "") -> None:
    write(root / "problems" / "toy-problem.md",
          f"---\nname: The toy problem\norigin: here\nstatus: open\nstudies: {studies}\n"
          f"properties: [alpha, beta, gamma]\ncombinations: {combinations}\n{axioms}---\n"
          "## Statement\n\nIs there a toy space?\n")


def open_study(root: Path) -> Path:
    """Without the basic example s001 (and pair, built from it): the combinations 000 and 001 are
    consistent but realised by no sum of basic examples, and an open problem asks about "not
    alpha, not beta", which both contain."""
    import shutil

    shutil.rmtree(root / "spaces" / "s001")
    shutil.rmtree(root / "spaces" / "pair")
    set_slice(root, "base_spaces: [top, s011, s110, s001]", "base_spaces: [top, s011, s110]")
    problem(root, "[[~alpha, ~beta]]")
    return root


def conditional_study(root: Path) -> Path:
    """The open study, with s001 back as a conditional space: in ZFC its beta is independent,
    and under the toy axiom (an axiom of the problem) delta and the axiom give not beta, so
    s011 + s001 realises 001 and s011 + s110 + s001 realises 000 under the axiom."""
    open_study(root)
    secondary(root)
    write(root / "axioms" / "toy-axiom.md", TOY_AXIOM)
    implication(root, "delta-implies-not-beta", "delta", "~beta", "axioms: [toy-axiom]\n")
    d = root / "spaces" / "s001"
    write(d / "index.md", "---\nname: s001\nconstruction: base\nlean: null\n---\nToy space s001.\n")
    for pid, value in (("alpha", "false"), ("gamma", "true"), ("delta", "true")):
        write(d / f"{pid}.md", f"---\nvalue: {value}\nstatus: proved\n---\nToy value.\n")
    write(d / "beta.md", "---\nvalue: independent\ncases:\n  - {axioms: [toy-axiom], value: false, status: proved}\n"
          "  - {axioms: [~toy-axiom], value: true, status: proved}\n---\nToy independent value.\n")
    set_slice(root, "top_space: top\n", "top_space: top\nconditional_spaces: [s001]\n")
    problem(root, "[[~alpha, ~beta]]", axioms="axioms: [toy-axiom]\n")
    return root


def independent_study(root: Path) -> Path:
    """The conditional study without the theorem "delta => not beta" (under the toy axiom): the
    conditional space s001 gets its row under the toy axiom from its independent value alone (the
    case for the axiom), so the conditional witnesses are the same."""
    conditional_study(root)
    (root / "theorems" / "delta-implies-not-beta.md").unlink()
    return root


#: The open cell of :func:`open_cell`: (space, property, problem).
OPEN_CELL = ("s110", "delta", "delta-question")


def open_cell(root: Path, explained: bool = True) -> Path:
    """A main property delta outside the toy study, settled on every space except the base space
    s110, where it is an open cell; with ``explained`` an open problem of our own (origin: here)
    asks that cell, and the value file names it."""
    write(root / "properties" / "delta.md",
          f"---\nname: Delta\nlean: ToyDelta X\n{forms('delta')}---\nA toy property outside the study.\n")
    for sid, v in (("top", "true"), ("s011", "false"), ("s001", "true"), ("pair", "false")):
        write(root / "spaces" / sid / "delta.md",
              f"---\nvalue: {v}\nstatus: proved\nsources: [{{source: toy, locator: here}}]\n---\nToy value.\n")
    problem_line = "problem: delta-question\n" if explained else ""
    write(root / "spaces" / "s110" / "delta.md",
          f"---\nvalue: unknown\n{problem_line}---\nNothing is known yet; a proof either way would settle it.\n")
    if explained:
        write(root / "problems" / "delta-question.md",
              "---\nname: Is the toy space s110 delta?\norigin: here\nstatus: open\nproperties: [delta]\n"
              "cells:\n  - {space: s110, property: delta}\n---\n## Statement\n\nIs the toy space s110 delta?\n")
    return root


# ---------------------------------------------------------------------------
# A study whose witnesses are products, and a conditional result with exceptions

PRODUCT_OPERATOR = """---
name: Binary product
arity: 2
lean: "{arg1} × {arg2}"
notation: '{arg1} \\times {arg2}'
---
Toy product.
"""

NONEMPTY_CONDITION = (
    "- {id: nonempty, lean: Nonempty X, forms: {adjective: nonempty, predicate: is nonempty, negation: is empty, "
    "plural: are nonempty, plural_negation: are empty}}\n")

#: The basic examples of the toy study, each of which the product study records as nonempty.
TOY_BASES = ("top", "s011", "s110", "s001")


def record_nonempty(root: Path, sid: str) -> None:
    p = root / "spaces" / sid / "index.md"
    text = p.read_text()
    assert "construction: base\n" in text, sid
    p.write_text(text.replace("construction: base\n",
                              "construction: base\nconditions:\n  - {condition: nonempty, status: proved}\n"))


def product_study(root: Path) -> Path:
    """The toy study with its witnesses combined by products (``combine: product``): a binary
    product operator (with notation), the side condition nonempty, product transfer theorems
    (iff-all, for nonempty factors) for alpha, beta and gamma, and every basic example recorded as
    nonempty. The row algebra is the sum study's: 010 is s011 × s110, 000 is s011 × s110 × s001
    (whose inner product is nonempty by its construction). The sum transfers stay (pair is still
    s110 + s001)."""
    write(root / "operators" / "product.md", PRODUCT_OPERATOR)
    write(root / "conditions.yaml", NONEMPTY_CONDITION)
    for pid in ("alpha", "beta", "gamma"):
        write(root / "theorems" / f"product-{pid}.md",
              f"---\nname: Product {pid}\nkind: transfer\noperator: product\nrule: iff-all\nproperty: {pid}\n"
              "conditions: [arg1.nonempty, arg2.nonempty]\nstatus: proved\n---\nToy.\n")
    for sid in TOY_BASES:
        record_nonempty(root, sid)
    set_slice(root, "top_space: top\n", "top_space: top\ncombine: product\n")
    return root


#: The excepted open combination of :func:`exception_study`.
EXCEPT_COMBINATION = "[~alpha, ~beta, gamma]"


def exception_study(root: Path, except_line: str | None = None) -> Path:
    """The conditional study with s001 not gamma: under the toy axiom s001 has the row 000, so the
    open combination 000 occurs under it, and nothing realises the open combination 001. The study
    records completeness under the toy axiom except on 001 (``except``), with a count. Its ``lean``
    names the real S5 modules only so that the record validates (nothing here is checked in Lean)."""
    conditional_study(root)
    write(root / "spaces" / "s001" / "gamma.md", "---\nvalue: false\nstatus: proved\n---\nToy value.\n")
    exc = except_line if except_line is not None else (
        f"    except: {{combinations: [{EXCEPT_COMBINATION}], lean: Toy.exceptRows}}\n")
    set_slice(root, "conditional_spaces: [s001]\n",
              "conditional_spaces: [s001]\nlean_name: S5\n"
              "lean: {module: TopologyByExample.Slices.S5.Conditional, correctness: Toy.correct, "
              "completeness: Toy.complete}\n"
              "conditional:\n  - axioms: [toy-axiom]\n    completeness: Toy.completeExcept\n"
              "    count: Toy.countExcept\n" + exc)
    return root
