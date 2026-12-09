/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Space

/-!
# Not every Dowker space has cardinality at least `ℵ_{ω+1}`

Problem TBE-OP-0740 (Kojman, Shelah and Watson, recorded by Szeptycki in *Open Problems in
Topology II*) asks whether it is consistent that every Dowker space has cardinality at least
`ℵ_{ω+1}`. In a recent preprint Carvalho and Rodrigues construct in ZFC a Dowker space of
cardinality `ℵ₂`, so ZFC refutes the statement and it is not consistent (if ZFC is). Here this is
`TopologyByExample.DowkerAlephTwo.exists_dowkerSpace_card_le_aleph_two`.

## References

* P. J. Szeptycki, *Small Dowker spaces*, in *Open Problems in Topology II* (E. Pearl, ed.),
  Elsevier, 2007, Problem 11 (the question).
* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint (§§6–7 read in full). The mathematics is theirs; the
  library formalizes only the Dowker property and the cardinality bound of their Theorem D, with
  the departures listed in `TopologyByExample.DowkerAlephTwo.Space`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0740

/-- **Carvalho–Rodrigues (preprint).** ZFC proves that some Dowker space has cardinality less
than `ℵ_{ω+1}`. -/
theorem disproved : ¬ Opit2Ch18To37.KojmanShelahWatsonEveryDowkerCardGeAlephOmegaPlusOne := by
  intro h
  obtain ⟨X, _, hX, hcard⟩ := DowkerAlephTwo.exists_dowkerSpace_card_le_aleph_two
  have hle := (h X hX).trans hcard
  refine absurd hle (not_le.mpr (aleph_lt_aleph.mpr ?_))
  exact (Ordinal.ofNat_lt_omega0 2).trans
    (Order.lt_add_one_iff.mpr le_rfl)

end TopologyByExample.OpenProblems.Solutions.TbeOp0740
