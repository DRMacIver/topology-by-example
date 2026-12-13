"""Check the free symmetries of two cylinders with a common circle."""

import argparse
import gen_finite_t0_seam as seam
from gen_finite_t0_paired_orders import compact, finite, separate, add_maximal_points


def rows(index):
    neg, semi = divmod(index, 2)
    x = seam.cores()[2 * neg]
    # Duplicate leaves above two exchanged minima.
    pair = [158 * neg, 158 * neg + 150]
    w = (1149247488 if neg else 3296731136) | (1024 if semi else 0)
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
    for j, (w, order) in enumerate(sorted(rows(index - 1).items())):
        code = f"{base}.w{j:03}"
        target = w | 1024
        beat = ("fun _ x _ ↦ SparseSemi.noBeat (c := " + code + ") (by decide +kernel) x"
                if w & 128 else "fun h ↦ Bool.false_ne_true h |>.elim")
        body.append(f"""/-- The sparse completion of the {len(order)}-point order. -/
def row{target} : Certified {target} := by
  exact SparseSemi.complete (.ofCode {base}.row{w})
    ({beat})
    (by decide +kernel)

assert_standard_axioms row{target}
""")
    return "\n".join([*body, f"end {namespace}\n"])


def generate(index):
    if index % 2:
        return completed(index)
    header = finite.graphs.header(["SeamOrders", "CompactCommon", "FastPerm", "FastPairs", "FastPieces"],
        "The exchanged cylinders and their free symmetry",
        """Use the order on the common circle to exchange the two sides.
The extra leaves can introduce noncommuting automorphisms.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_seam_rows.py")
    namespace = f"TopologyByExample.FinitePoset.SeamRows{index}"
    name = "both" if index >= 2 else "seam"
    body = [header, f"""namespace {namespace}

open SeamOrders MapSearch

/-- The core of the two orders before marking. -/
def {name}Data : ComponentHomotopyData {name}Code :=
  ⟨PerfectWedge.values false, {name}_agrees⟩
"""]
    if index:
        body.insert(1, "set_option maxRecDepth 12000\n")
    orders = rows(index)
    core = seam.cores()[2 * (index // 2)]
    text = finite.row_body(body, namespace, [(name, core)], orders, sorted(orders),
                           reuse_free_aut=True, compact_maps=True)
    text = seam.format_blocks(compact.reuse_upper_sets(compact.column_checks(text), packed=True))
    if index:
        # The literal orders, transition tables and reflected proofs can exceed
        # the default elaboration budget above 400 points.
        budget = ("set_option maxHeartbeats 1500000 in\n"
                  "-- Elaborating the large order masks and their reflected checks exceeds 200k.\n")
        text = "\n\n".join(budget + block if "decide +kernel" in block or " : Problem " in block
                            else block for block in text.split("\n\n"))
    return text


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
