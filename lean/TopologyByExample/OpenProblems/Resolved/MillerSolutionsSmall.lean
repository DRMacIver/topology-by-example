/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.SelectionAndReals
public import TopologyByExample.Theorems.CountableCoversSize

/-!
# A consistency direction for the two Borel countability assertions

If the dominating number exceeds ℵ₁, every set of ℵ₁ reals
simultaneously refutes both assertions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Miller

open Set Cardinal CardinalCharacteristics SelectionPrinciples

/-- TBE-OP-1769, the positive consistency direction under 𝔡 ≠ ℵ₁. -/
theorem borel_countability_equiv (h : ¬ CardinalCharacteristics.dominatingNumber = aleph 1) :
    SelectionAndReals.BorelConjectureSfinBorelEquivS1BorelGammaOmega := by
  have hd := lt_of_le_of_ne
    (aleph_one_le_boundingNumber.trans boundingNumber_le_dominatingNumber) (Ne.symm h)
  obtain ⟨X, hx⟩ := le_mk_iff_exists_set.mp (aleph_one_le_continuum.trans mk_real.ge)
  have hs : #X < CardinalCharacteristics.dominatingNumber := hx.trans_lt hd
  have hu : ¬ X.Countable := fun hc ↦ aleph0_lt_aleph_one.not_ge (hx.ge.trans hc.le_aleph0)
  constructor
  · intro hc
    exfalso
    apply hu (hc X ?_)
    intro U hU
    obtain ⟨F, hf, hcov⟩ := sFinite_countable_of_cardinal_lt_dominatingNumber hs _ U hU
    exact ⟨fun n ↦ F n, fun n ↦ ⟨(F n).finite_toSet, hf n⟩, hcov⟩
  intro hc
  exact (hu (hc X (sOne_countable_gamma_omega_of_cardinal_lt_dominatingNumber hs _))).elim

end TopologyByExample.OpenProblems.Solutions.Miller
