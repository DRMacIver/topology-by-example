"""Generate the fixed-point profiles of the split Seifert order and its gluing."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_small_cores as small
import gen_finite_t0_split_sphere as split
from gen_finite_t0_small_joined import cylinder
import gen_finite_t0_witnesses as projected

OUTPUT = small.OUTPUT.with_name("FiniteT0SplitRows.lean")


def fibres(order, collapse, base=None):
    if base is None:
        base = small.relabel(small.SEIFERT, small.LOOP)[0]
    for ideal in base:
        points = [i for i, j in enumerate(collapse) if ideal >> j & 1]
        steps, last = projected.dismantle(projected.restrict(order, points))
        [root] = projected.bits(last)
        yield (sum(1 << i for i in points), points[root],
               [(points[x], points[y]) for x, y in steps])


def joined_fpp(collapse):
    loop = small.relabel(small.SEIFERT, small.LOOP)[1]
    perm = small.relabel(small.BUNDLE, small.MARK)[2]
    seam = [collapse.index(i) for i in loop]
    retract = list(range(82)) + [seam[small.PROJECTION[i]] for i in perm] + seam
    return f"""/-- Labels of the retraction onto the split Seifert order. -/
def projectionLabels : List ℕ := {retract}

/-- The split sphere occupies the first interval. -/
noncomputable def includeSphere : SplitRows.core00.Space →o core00.Space :=
  let f (x : SplitRows.core00.Space) : core00.Space :=
    ⟨x.val, (show ∀ y : SplitRows.core00.Space, y.val < core00.n by decide +kernel) x⟩
  ⟨f, by unfold Monotone; decide +kernel⟩

/-- Project the bundle to the seam and the seam to its image on the sphere. -/
noncomputable def retract : core00.Space →o SplitRows.core00.Space :=
  let f (x : core00.Space) : SplitRows.core00.Space :=
    ⟨projectionLabels.getD x.val 0, (show ∀ y : core00.Space,
      projectionLabels.getD y.val 0 < SplitRows.core00.n by decide +kernel) x⟩
  ⟨f, Code.monotoneLabels f projectionLabels rfl (fun _ ↦ rfl) (by decide +kernel)⟩

theorem core00_fpp : OrderFixedPointProperty core00.Space :=
  HomologyCert.fixedPointProperty_of_retractSupport (k := 3)
    (HomologyCert.FCert.sound HomologyCert.Split156.ok) includeSphere retract
    (fun _ ↦ rfl) (by decide +kernel) (ms := HomologyCert.Split156.support)
    (by decide +kernel) SplitRows.core00_fpp
"""


def sphere_fpp(order):
    problem = projected.cert.Poset(order)
    tokens, _ = projected.cert.hfpp_certificate(problem)
    return f"""{projected.problem_text(problem, strict=True, accepted=[], name="core00Aut")}
theorem core00_matches : core00Aut.Matches core00 = true := by decide +kernel

theorem core00_fpp : OrderFixedPointProperty core00.Space := by
  apply HomologyCert.fixedPointProperty_of_topSupport (k := 3)
    (HomologyCert.FCert.sound HomologyCert.Split82.ok) (ms := HomologyCert.Split82.support)
  · decide +kernel
  · exact MapSearch.Code.orderAutomorphismFixedPointProperty_of_run core00_matches
      (tokens := {tokens}) (by decide +kernel) rfl rfl
"""


def generate(with_bundle=False):
    imports = ["FastPerm", "FastPairs", "FastPieces"]
    if with_bundle:
        imports += ["SmallJoined", "SmallOrders.Split156", "SmallSupport", "SplitRows"]
        title = "Fixed points on the split double cylinder"
        description = "The top cycle uses exactly the points of the split Seifert retract."
        namespace = "TopologyByExample.FinitePoset.SplitJoinedRows"
        order, collapse = split.joined()
        checks = list(fibres(order, collapse, cylinder()))
        code, base, size = "Split156", "HomologyCert.Joined154.code", 154
        proof, torsion_free = "SmallOrders.joined_homotopy", "false"
        fpp, orders = joined_fpp(collapse), split.joined_rows()
    else:
        imports = ["SmallOrders.Free80", "SmallOrders.Split82", "SmallFibres", "CompactPart1"] + imports
        title = "Fixed points on the split Seifert order"
        description = """Collapsing the two new cells preserves the weak homotopy coordinates.
The top cycle uses every point, so a fixed-point-free map would have to be
an automorphism. The same fixed-point conclusion survives beat extensions."""
        namespace = "TopologyByExample.FinitePoset.SplitRows"
        order, collapse, _ = split.split()
        checks = list(fibres(order, collapse))
        code, base, size = "Split82", "sphere", 80
        proof, torsion_free = "HomologyCert.Free80.homotopy", "true"
        fpp, orders = sphere_fpp(order), split.rows()
    header = finite.graphs.header(imports, title, description)
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_split_rows.py")
    header = header.replace("module\n", "module\n\npublic import "
                            "TopologyByExample.Slices.FiniteT0.MapSearchCode\n", 1)
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    body = [header, projected.wrap(f"""namespace {namespace}

open MapSearch SmallOrders

/-- The order after splitting a single cell. -/
noncomputable abbrev core00 := HomologyCert.{code}.code

/-- Images of the split labels. -/
def image : List ℕ := {collapse}

/-- Collapse both pieces and their common face to the original cell. -/
noncomputable def collapse : core00.Space →o {base}.Space :=
  let f (x : core00.Space) : {base}.Space :=
    ⟨image.getD x.val 0, (show ∀ y : core00.Space, image.getD y.val 0 < {base}.n by
      decide +kernel) x⟩
  ⟨f, Code.monotoneLabels f image rfl (fun _ ↦ rfl) (by decide +kernel)⟩

/-- Principal upper sets of the split order. -/
def ups : List ℕ := {list(projected.ups_of(order))}

/-- Dismantlings of the inverse principal ideals. -/
def checks : List (ℕ × ℕ × List (ℕ × ℕ)) :=
  {checks}

/-- Certificate indexed by a point of the {size}-point order. -/
def entry (a : {base}.Space) := checks.getD a.val (0, 0, [])

/-- Homotopy coordinates inherited along the collapse. -/
noncomputable def core00Data : ComponentHomotopyData core00 :=
  ⟨⟨false, true, false, false, true, false, false, {torsion_free}, true⟩,
    Code.agrees_of_fibres {proof} collapse ups
      (Code.upsOK_of_transposeOK (by decide +kernel)) entry
      (by decide +kernel)
      (Code.fibreMasks collapse entry image rfl (fun _ ↦ rfl) (by decide +kernel))
      (by decide +kernel)⟩

{fpp}
assert_standard_axioms core00_fpp
assert_standard_axioms core00Data

/-- Core used in the partition certificates. -/
noncomputable abbrev core00Code := core00
""")]
    text = finite.row_body(body, namespace, [("core00", order)], orders, sorted(orders),
                           compact_maps=True, fixed=(projected.CoreClass(0, order),))
    text = "\n\n".join(finite.pi.gc.no_long_decl(block) if "def checks :" in block else block
                        for block in text.split("\n\n"))
    text = text.replace("def row", "noncomputable def row")
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    check = parser.parse_args().check
    for with_bundle, path in [(False, OUTPUT), (True, OUTPUT.with_name("FiniteT0SplitJoinedRows.lean"))]:
        text = generate(with_bundle)
        if check:
            if path.read_text() != text:
                raise SystemExit(f"Stale file {path}")
        else:
            path.write_text(text)
