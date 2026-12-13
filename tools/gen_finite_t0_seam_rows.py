"""Check the free symmetries of two cylinders with a common circle."""

import argparse
import re
import gen_finite_t0_seam as seam
from gen_finite_t0_paired_orders import compact, finite, separate, add_maximal_points


def rows(index):
    neg, semi = divmod(index, 2)
    x = seam.cores()[2 * neg]
    if semi:
        x = separate(x)
    # Duplicate leaves above two exchanged minima.
    pair = [158 * neg, 158 * neg + 150]
    w = (1149247488 if neg else 3296731136) | (1024 if semi else 0)
    return {w: add_maximal_points(x, pair * 2), w | 128: x}


def path(index):
    return seam.OUTPUT.with_name(f"FiniteT0SeamRows{index}.lean")


def chunk_edges(match):
    edges = re.findall(r"\(\d+,\s*\d+\)", match.group(1))
    chunks = ["[" + ", ".join(edges[i:i+128]) + "]" for i in range(0, len(edges), 128)]
    return seam.projected.wrap("  edges := " + " ++\n      ".join(chunks))


def generate(index):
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
    if index == 3:
        # Avoid elaborating a 2,010-element list for each packed relation.
        text = re.sub(r"  downs := ofLimbs .*?  edges :=",
                      "  downs := Code.packRows w001.n w001.rows\n"
                      "  ups := Code.packRows w001.n w001Ups\n  edges :=", text, flags=re.S)
        text = re.sub(r"  edges := \[([^\]]+)\]", chunk_edges, text)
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
