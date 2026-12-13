"""Realise the two rigid profiles of the 84-point acyclic order."""

import argparse

from gen_finite_t0_acyclic84 import ORDER, finite, compact
from gen_finite_t0_paired_orders import separate

OUTPUT = finite.DIRECTORY / "FiniteT0BubbleRows.lean"


def rows():
    return {2081956032: ORDER, 2081957056: separate(ORDER)}


def generate():
    header = finite.graphs.header(["BubbleObstruction", "FastPerm", "FastPairs", "FastPieces"],
        "A small acyclic non-aspherical space and its semiregular completion",
        """Both spaces dismantle to the same order. The fixed-point property
comes from rational acyclicity.""")
    header = header.replace("gen_finite_t0_graphs.py", "gen_finite_t0_bubble_rows.py")
    namespace = "TopologyByExample.FinitePoset.BubbleRows"
    body = [header, """namespace TopologyByExample.FinitePoset.BubbleRows

open Pi1Cert.Examples MapSearch

/-- The common core. -/
abbrev bubbleCode := acyclic84Code

/-- The same core for fixed-point checks. -/
abbrev core00 := bubbleCode

theorem core00_fpp : OrderFixedPointProperty core00.Space := acyclic84_fixed

/-- The obstruction on the universal cover determines the asphericity coordinate. -/
def bubbleData : ComponentHomotopyData bubbleCode :=
  .ofFast ⟨false, false, false, true⟩ false acyclic84_pi1Values
    (iff_of_false acyclic84_not_aspherical Bool.false_ne_true)
    HomologyCert.Acyclic84.ok HomologyCert.Acyclic84.low_ok
"""]
    text = finite.row_body(body, namespace, [("bubble", ORDER)], rows(), sorted(rows()),
                           fixed=(finite.projected.CoreClass(0, ORDER),), compact_maps=True)
    return compact.reuse_upper_sets(compact.column_checks(text), packed=True)


if __name__ == "__main__":
    parser = argparse.ArgumentParser(description=__doc__)
    parser.add_argument("--check", action="store_true")
    if parser.parse_args().check:
        if OUTPUT.read_text() != generate():
            raise SystemExit(f"Stale file {OUTPUT}")
    else:
        OUTPUT.write_text(generate())
