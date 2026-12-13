"""Check the free symmetries of two cylinders with a common circle."""

import argparse
import gen_finite_t0_seam as seam
from gen_finite_t0_paired_orders import finite, separate, add_maximal_points


BASE_WORDS = (3296731136, 1149247488)


def rows(index):
    neg, semi = divmod(index, 2)
    x = seam.cores()[2 * neg]
    # Duplicate leaves above two exchanged minima.
    pair = [158 * neg, 158 * neg + 150]
    w = BASE_WORDS[neg] | (1024 if semi else 0)
    orders = {w: add_maximal_points(x, pair * 2), w | 128: x}
    return {k: separate(o) for k, o in orders.items()} if semi else orders


def path(index):
    return seam.OUTPUT.with_name(f"FiniteT0SeamRows{index}.lean")


def completed(index):
    """Derive both models by adding just the separating leaves to the previous pair."""
    base = f"SeamRows{index - 1}"
    header = finite.graphs.header([base, "SparseSemi"], "Semiregular orders from the common seam",
        "Each new leaf marks a point not determined by its strict upper bounds.")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_seam_rows.py")
    header = header.replace("\n/-!", "\nimport TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    namespace = f"TopologyByExample.FinitePoset.SeamRows{index}"
    body = [header, f"namespace {namespace}\n"]
    for w, order in sorted(rows(index - 1).items()):
        code = "SeamOrders.bothCode" if index == 3 else "SeamOrders.seamCode"
        model = f"{base}.row{w}"
        if w & 128:
            model = f"(.ofCode {model})"
        target = w | 1024
        beat = ("fun _ x _ ↦ SparseSemi.noBeat (c := " + code + ") (by decide +kernel) x"
                if w & 128 else "fun h ↦ Bool.false_ne_true h |>.elim")
        body.append(f"""/-- The sparse completion of the {len(order)}-point order. -/
def row{target} : Certified {target} := by
  exact SparseSemi.complete {model}
    ({beat})
    (by decide +kernel)

assert_standard_axioms row{target}
""")
    return "\n".join([*body, f"end {namespace}\n"])


def refine(order, code):
    """Separate automorphism orbits by iterative sums over comparable points."""
    p = seam.projected
    ups = p.ups_of(order)
    n = len(order)
    labels = [0] * n
    lines = [f"""/-- Principal upper sets. -/
def ups : List ℕ := {p.nat_list(ups)}

theorem transpose : {code}.upsOK ups = true :=
  Code.upsOK_of_transposeOK (by decide +kernel)"""]
    prev = f"(Code.Colour.start {code})"
    for i in range(1, 7):
        labels = [(1 + (v + 65537 * sum(labels[j] for j in p.bits(d | u))) ** 2) % (1 << 32)
                  for v, d, u in zip(labels, order, ups, strict=True)]
        packed = sum(v << (32 * j) for j, v in enumerate(labels))
        lines.append(f"""/-- Packed colours after round {i}. -/
def colours{i} : ℕ := {p.limbs(packed)}

theorem stable{i} : Code.Colour.Stable {code} colours{i} :=
  {prev}.next transpose (by decide +kernel)""")
        prev = f"stable{i}"
        classes = {}
        for j, v in enumerate(labels):
            classes.setdefault(v, []).append(j)
        if all(len(v) <= 2 for v in classes.values()):
            break
    else:
        raise ValueError("Refinement failed to separate the orbits")
    assert n <= 1024
    modulus = next(m for m in range(len(classes), 65536)
                   if len({k % m for k in classes}) == len(classes))
    packed = sum((xs[0] + 1024 * xs[-1]) << (20 * (v % modulus)) for v, xs in classes.items())
    lines.append(f"""/-- Two possible indices for each residue of a final colour. -/
def slots : ℕ := {p.limbs(packed)}

theorem abelian : AbelianHomeomorphismGroup {code}.Space :=
  Code.abelian_of_orderAutomorphismsCommute
    ({prev}.commutes (modulus := {modulus}) (table := slots) (by decide +kernel))""")
    return "\n\n".join(lines)


def generate(index):
    if index % 2:
        return completed(index)
    header = finite.graphs.header(["SeamOrders", "Colour", "TwinTips"],
        "The exchanged cylinders and their free symmetry",
        """Certify the automorphisms on the core. The noncommuting pair
comes from duplicating leaves on one orbit of the free symmetry.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_seam_rows.py")
    header = header.replace("/-!", "import TopologyByExample.Crosswalk.AssertDecl\n\n/-!")
    namespace = f"TopologyByExample.FinitePoset.SeamRows{index}"
    name = "both" if index else "seam"
    ((target, marked), (word, core)) = sorted(rows(index).items())
    low = word % (1 << 22) + ((word >> 31) << 22)
    p = seam.projected
    order = p.cert.Poset(core)
    _, accepted, _ = p.cert.aut_certificate(order, max_nodes=20000)
    turn, = [f for f in accepted if all(i != j for i, j in enumerate(f))]
    a = 158 if index else 0
    b = turn[a]
    assert marked == add_maximal_points(core, [a, b] * 2)

    body = f"""namespace {namespace}

open SeamOrders

set_option maxRecDepth 12000

{refine(core, name + "Code")}

/-- The exchange involution. -/
def turn : List ℕ := {p.nat_list(turn)}

theorem maps : {name}Code.isMapList turn = true := by decide +kernel

theorem columns : {name}Code.columnsOK turn true = true := by decide +kernel

theorem free : Code.freeList turn = true := by decide +kernel

theorem no_fixed : ¬ HomeomorphismFixedPointProperty {name}Code.Space :=
  Code.not_hfpp_of_not_orderAutomorphismFixedPointProperty
    (Code.not_orderAutomorphismFixedPointProperty_of_columns maps columns free)

theorem not_rigid : ¬ RigidSpace {name}Code.Space :=
  Code.not_rigidSpace_of_not_orderRigid
    (Code.not_orderRigid_of_columns maps columns (by decide +kernel))

theorem not_hspace : ¬ AdmitsHSpaceStructure {name}Code.Space := by
  have := FiniteT0.pathPreconnectedSpace_iff_preconnectedSpace.mpr
    (Code.checkConnected_eq_true_iff (c := {name}Code) |>.mp (by decide +kernel))
  intro h
  exact Bool.false_ne_true ({name}_agrees.abelianFundamentalGroup.mp
    CWComplexes.pathPreconnected_admitsHSpaceStructure_abelianFundamentalGroup)

theorem projected : {name}Code.RealisesWord {low} :=
  {name}Code.realisesWord_of {low} (by decide +kernel)
    (Code.iff_bit_of_false not_rigid rfl)
    (Code.iff_bit_of_true abelian rfl)
    (Code.iff_bit_of_false
      (fun h ↦ no_fixed (@HomeoGroups.fixedPointProperty_hfpp _ _ h)) rfl)
    (Code.iff_bit_of_false no_fixed rfl)
    (Code.iff_bit_of_false not_hspace rfl)
    (by decide +kernel)

theorem row{word} : {name}Code.RealisesWord32 {word} :=
  {name}Code.realisesWord32_of_realisesWord projected
    (by decide +kernel) (by decide +kernel) {name}_agrees (by decide +kernel)

/-- Two leaves above each exchanged point. Vertex 40 still violates semiregularity. -/
def row{target} : Certified {target} :=
  TwinTips.duplicate row{word} ⟨{a}, by decide +kernel⟩ ⟨{b}, by decide +kernel⟩
    ⟨0, by decide +kernel⟩ ⟨40, by decide +kernel⟩ turn maps columns free
    (by decide +kernel) (by decide +kernel) (by decide +kernel)

assert_standard_axioms row{word}
assert_standard_axioms row{target}

end {namespace}
"""
    text = seam.format_blocks(header + "\n" + p.wrap(body))
    budget = ("set_option maxHeartbeats 1500000 in\n"
              "-- The literal order and reflected checks can exceed 200k heartbeats.\n")
    return "\n\n".join(budget + block if "decide +kernel" in block or " : Problem " in block
                       else block for block in text.split("\n\n"))


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    parser.add_argument("--part", type=int, choices=range(4))
    args = parser.parse_args()
    for i in range(4) if args.part is None else [args.part]:
        if args.check:
            if path(i).read_text() != generate(i):
                raise SystemExit(f"Stale file {path(i)}")
        else:
            path(i).write_text(generate(i))
