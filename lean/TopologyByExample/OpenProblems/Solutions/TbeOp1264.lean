/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Solutions.DowkerAlephTwo.Space

/-!
# A ZFC Dowker space of cardinality less than `ℵ_ω`

Problem TBE-OP-1264 (Watson's Problem 48 in *Open Problems in Topology*) asks whether there is,
in ZFC, a Dowker space of cardinality less than `ℵ_ω`. In a recent preprint Carvalho and
Rodrigues construct in ZFC a Dowker space of cardinality `ℵ₂`, which answers it positively; the
library's
`TopologyByExample.DowkerAlephTwo.exists_dowkerSpace_card_le_aleph_two` gives one of cardinality at
most `ℵ₂`.

## References

* S. Watson, *Problems I wish I could solve*, in *Open Problems in Topology* (J. van Mill,
  G. M. Reed, eds.), North-Holland, 1990, Problem 48 (the question).
* R. R. Carvalho and V. de O. Rodrigues, *A Dowker P-space of cardinality ℵ₂ in ZFC*,
  arXiv:2612.09821v1 (2026), preprint (§§6–7 read in full). The mathematics is theirs; the
  library formalizes only the Dowker property and the cardinality bound of their Theorem D, with
  the departures listed in `TopologyByExample.DowkerAlephTwo.Space`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1264

/-- **Carvalho–Rodrigues (preprint).** There is a Dowker space of cardinality less than `ℵ_ω`. -/
theorem proved : Opit1SetTheoretic.WatsonDowkerCardLtAlephOmega := by
  obtain ⟨X, _, hX, hcard⟩ := DowkerAlephTwo.exists_dowkerSpace_card_le_aleph_two
  refine ⟨X, inferInstance, hX, hcard.trans_lt ?_⟩
  exact aleph_lt_aleph.mpr (Ordinal.ofNat_lt_omega0 2)

end TopologyByExample.OpenProblems.Solutions.TbeOp1264
