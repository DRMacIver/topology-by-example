"""Compare a rigid 23-point fixed-point space to the 16-point Klein bottle."""

import argparse

import gen_finite_t0_compact as compact
import gen_finite_t0_finite_pi as finite
import gen_finite_t0_witnesses as projected
from finite_poset_constructions import add_maximal_points
from gen_finite_t0_klein import KLEIN
from gen_finite_t0_split_rows import OUTPUT as SPLIT_OUTPUT, fibres

OUTPUT = SPLIT_OUTPUT.with_name("FiniteT0SmallKlein.lean")

CORE = (1, 2, 4, 8, 16, 35, 73, 140, 276, 524, 1044, 2058, 4114, 8210, 16408, 32793,
 98393, 148636, 279324, 561211, 1091611, 2103710, 4204159)
REFINED = (1, 2, 4, 8, 16, 35, 73, 140, 276, 524, 1044, 2058, 4114, 8210, 16408, 32777,
 65553, 131096, 491545, 557129, 1066140, 2114332, 4263987, 8529946, 16783774,
 33564287)
COMMON = (1, 2, 4, 8, 16, 35, 76, 148, 268, 532, 1034, 2066, 4114, 8216, 16401, 32792,
 65545, 245785, 270940, 532892, 1067059, 2135066, 4197598, 8459071)
TRIANGULATED = (1, 2, 4, 8, 16, 35, 76, 148, 268, 532, 1034, 2066, 4114, 8216, 16401, 32792,
 65545, 131078, 262161, 524293, 1163289, 2105948, 4202908, 8407091, 16815130,
 33686606, 67242134, 134484019, 269025549, 537657877)
LEFT = (0, 1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12, 13, 14, 15, 16, 22, 23, 23, 17, 18, 19,
 20, 21, 22, 22, 23, 23, 23)
RIGHT = (1, 1, 0, 2, 3, 1, 8, 15, 10, 13, 12, 11, 9, 7, 11, 6, 14, 4, 9, 5, 14, 13, 15,
 11, 12, 12, 15, 9, 14, 13)
TIPS = (5, 6, 7, 8, 9, 10, 11, 12, 13, 14)
COLLAPSE = [0, 1, 2, 3, 4, 5, 16, 6, 7, 8, 9, 10, 11, 12, 13, 16, 14, 15, 17, 16, 18, 19, 20, 21, 22, 23]


def rows():
    return {2224562368: CORE, 2224563392: add_maximal_points(CORE, TIPS)}


def comparisons():
    yield "Resolve", "refined", "core00", list(range(15)) + [15] * 4 + list(range(16, 23))
    yield "Fold", "refined", "common", COLLAPSE
    yield "Left", "subdivision", "common", LEFT
    yield "Right", "subdivision", "kleinQuotientCode", RIGHT


def comparison(name, src, dst, labels, orders):
    order = orders[src]
    checks = list(fibres(order, labels, orders[dst]))
    return projected.wrap(f"""namespace {name}

/-- Images of the points. -/
def labels : List ℕ := {list(labels)}

/-- Comparison map of finite orders. -/
noncomputable def projection : {src}.Space →o {dst}.Space :=
  let f (x : {src}.Space) : {dst}.Space :=
    ⟨labels.getD x.val 0, (show ∀ y : {src}.Space, labels.getD y.val 0 < {dst}.n by
      decide +kernel) x⟩
  ⟨f, by unfold Monotone; decide +kernel⟩

/-- Principal upper sets in the domain. -/
def ups : List ℕ := {list(projected.ups_of(order))}

/-- Dismantlings of inverse principal ideals. -/
def checks : List (ℕ × ℕ × List (ℕ × ℕ)) := {checks}

/-- Certificate at each point of the codomain. -/
def entry (a : {dst}.Space) := checks.getD a.val (0, 0, [])

theorem same : SameWeakHomotopyCoordinates {src}.Space {dst}.Space :=
  Code.same_of_fibres projection ups (Code.upsOK_of_transposeOK (by decide +kernel))
    entry (by decide +kernel) (by decide +kernel) (by decide +kernel)

end {name}
""")


def generate():
    imports = ["SmallFibres", "FastKlein", "FastPerm", "FastPairs", "FastPieces"]
    header = finite.graphs.header(imports, "A rigid fixed-point model of the Klein bottle",
                                  """The maps 23 ← 26 → 24 ← 30 → 16 have dismantlable lower fibres.
The fixed-point property is checked separately on the 23-point order.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_small_klein.py")
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    namespace = "TopologyByExample.FinitePoset.SmallKlein"
    body = [header, f"namespace {namespace}\n\nopen MapSearch Pi1Cert.Examples\n"]
    orders = dict(core00=CORE, refined=REFINED, common=COMMON, subdivision=TRIANGULATED)
    for name, order in orders.items():
        body.append(projected.wrap(f"""/-- The {len(order)}-point order in the comparison. -/
def {name} : Code := ⟨{projected.nat_list(order)}, by decide +kernel⟩
"""))
    orders["kleinQuotientCode"] = KLEIN
    body.extend(comparison(*args, orders) for args in comparisons())
    problem = projected.cert.Poset(CORE)
    tokens, _ = projected.cert.fpp_certificate(problem)
    body.append(projected.wrap(f"""/-- Homotopy data transported across the four comparisons. -/
noncomputable def core00Data : ComponentHomotopyData core00 :=
  ⟨FastKlein.kleinQuotientData.values, FastKlein.kleinQuotientData.agrees.of_sameCoordinates
    (Resolve.same.symm.trans (Fold.same.trans (Left.same.symm.trans Right.same)))⟩

{projected.problem_text(problem, strict=False, accepted=[], name="core00Problem")}
theorem core00_matches : core00Problem.Matches core00 = true := by decide +kernel

/-- Search tree excluding fixed-point-free maps. -/
def tokens : List ℕ := {projected.nat_list(tokens)}

theorem core00_fpp : OrderFixedPointProperty core00.Space :=
  MapSearch.Code.orderFixedPointProperty_of_run core00_matches (tokens := tokens)
    (by decide +kernel) rfl rfl

assert_standard_axioms core00_fpp
assert_standard_axioms core00Data

/-- Core used in the partition certificates. -/
abbrev core00Code := core00
"""))
    text = finite.row_body(body, namespace, [("core00", CORE)], rows(), sorted(rows()),
                           compact_maps=True, fixed=(projected.CoreClass(0, CORE),))
    text = text.replace("def row", "noncomputable def row")
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
