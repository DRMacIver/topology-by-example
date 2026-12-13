"""Two copies of the 154-point cylinder with a common four-point circle."""

import argparse

from gen_finite_t0_paired_orders import finite, projected
from gen_finite_t0_seifert_rows import CORE
from gen_finite_t0_small_joined import cylinder


OUTPUT = finite.DIRECTORY / "FiniteT0SeamOrders.lean"
NAMESPACE = "TopologyByExample.FinitePoset.SeamOrders"


def double():
    """Identify the top circles after a half-turn on one copy."""
    x = cylinder()
    sides = x[:150] + tuple(m << 150 for m in x[:150])
    mask = (1 << 150) - 1
    return sides + tuple((x[i] & mask) | ((x[i ^ 1] & mask) << 150)
                         | ((x[i] >> 150) << 300) for i in range(150, 154))


def attach(x, p):
    """Identify the last point of the extra sphere with a chosen maximum."""
    assert projected.ups_of(x)[p] == 1 << p
    y = list(CORE[:-1]) + [m << 79 for m in x]
    y[p + 79] |= CORE[-1] ^ (1 << 79)
    return tuple(y)


def cores():
    x = double()
    y = attach(x, 79)
    return x, y, attach(y, 229 + 79)


def mask(labels):
    return sum(1 << i for i in labels)


def format_blocks(text):
    """Scope style exceptions to the affected generated literal tables."""
    out = []
    for block in text.split("\n\n"):
        if block.count("\n") > 180 and "linter.longDeclaration" not in block:
            block = "set_option linter.longDeclaration false in\n" + block
        if any(len(line) > 100 for line in block.splitlines()):
            block = "set_option linter.style.longLine false in\n" + block
        out.append(block)
    return "\n\n".join(out)


def generate():
    header = finite.graphs.header(["SeamWedge"], "Two cylinders identified along a circle",
        """Each chart uses the original 154 labels. The four shared points
are identified by interchanging the minima and interchanging the maxima.
For the negative Euler characteristic case attach two more Seifert orders.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_seam.py")
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    x, y, z = cores()
    l = [300, 301, 302, 303]
    r = [301, 300, 303, 302]
    u = list(range(150)) + l
    v = list(range(150, 300)) + r
    proof = "(by decide +kernel)"
    body = [header, projected.wrap(f"""namespace {NAMESPACE}

open PerfectWedge

set_option maxRecDepth 12000

/-- The two cylinders with their common seam. -/
def seamCode : Code := ⟨{list(x)}, by decide +kernel⟩

theorem seam_agrees : (values false).Agrees seamCode.Space :=
  SmallOrders.assemble (m := {mask(u)}) (n := {mask(v)})
    (u := {u})
    (v := {v})
    (l := {l}) (r := {r})
    {proof} {proof} {proof} {proof}
    {proof} {proof} {proof}
    {proof} {proof}
""")]
    for name, old, order, p in [("one", "seam", y, 158), ("both", "one", z, 387)]:
        a = list(range(79, len(order)))
        b = list(range(79)) + [p]
        body.append(projected.wrap(f"""/-- The order after attachment at point {p}. -/
def {name}Code : Code := ⟨{list(order)}, by decide +kernel⟩

theorem {name}_agrees : (values false).Agrees {name}Code.Space :=
  PerfectWedge.attach {old}_agrees ⟨{p}, by decide +kernel⟩
    (m := {mask(a)}) (n := {mask(b)})
    (u := {a})
    (v := {b})
    {proof} {proof} {proof} {proof}
    {proof} {proof} {proof}
"""))
    body.append(f"""assert_standard_axioms seam_agrees
assert_standard_axioms both_agrees

end {NAMESPACE}
""")
    return format_blocks("\n".join(body))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
