/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.PorterWoodsMonkSetTheory
public import TopologyByExample.Axioms.CichonDiagram

/-!
# Bounding and K-Lusin sets in Baire space

A common eventual upper bound puts a family of functions into a countable
union of compact boxes. When 𝔟 exceeds the first uncountable cardinal,
every uncountable set has an uncountable subfamily in such a union.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

open Cardinal hiding univ
open Set Filter TopologyByExample.CardinalCharacteristics

namespace TopologyByExample.OpenProblems.Resolved.CompactBounds

open PorterWoodsMonkSetTheory

private theorem boxes {F : Set (ℕ → ℕ)} (hf : #F < CardinalCharacteristics.boundingNumber) :
    ∃ K : ℕ → Set (ℕ → ℕ), (∀ n, IsCompact (K n)) ∧ F ⊆ ⋃ n, K n := by
  obtain ⟨g, hg⟩ := isEventuallyBounded_of_cardinal_lt hf
  let K (m : ℕ) := Set.pi univ fun n ↦ Iic (max m (g n))
  refine ⟨K, fun _ ↦ isCompact_univ_pi fun _ ↦ (finite_Iic _).isCompact, fun f h ↦ ?_⟩
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hg f h)
  obtain ⟨m, hm⟩ := ((finite_Iio N).image f).bddAbove
  refine mem_iUnion.mpr ⟨m, fun n _ ↦ ?_⟩
  rcases lt_or_ge n N with hlt | hge
  · exact (hm (mem_image_of_mem _ hlt)).trans (le_max_left _ _)
  exact (hn n hge).trans (le_max_right _ _)

/-- The two premises of TBE-OP-3845 hold, but the conclusion fails,
when 𝔟 is the continuum and CH fails. -/
public theorem of_large_bounding (h : ℵ₁ < CardinalCharacteristics.boundingNumber)
    (he : CardinalCharacteristics.boundingNumber = 𝔠) :
    ¬NonMeagreAndDominatingEqContinuumImpliesKLusinSet := by
  intro hp
  have hu : nonMeagre = 𝔠 := meagreUniformityNumberOf_real.trans
    (meagreUniformityNumber_le_continuum.antisymm
      (he.ge.trans boundingNumber_le_meagreUniformityNumber))
  have hd : dominatingNumber = 𝔠 := by
    suffices hd : dominatingNumber = CardinalCharacteristics.dominatingNumber from
      hd.trans (dominatingNumber_le_continuum.antisymm
        (he.ge.trans boundingNumber_le_dominatingNumber))
    unfold dominatingNumber CardinalCharacteristics.dominatingNumber
    congr 1
    ext κ
    simp only [mem_ofPred_eq, CardinalCharacteristics.IsDominating, EventuallyLeNat,
      EventuallyLE, eventually_atTop]
    exact exists_congr fun _ ↦ and_comm
  obtain ⟨X, hx, hthin⟩ := hp hu hd
  obtain ⟨F, hs, hf⟩ := le_mk_iff_exists_subset.mp ((h.trans_eq he).le.trans hx.ge)
  obtain ⟨K, hk, hK⟩ := boxes (hf.trans_lt h)
  exact aleph0_lt_aleph_one.not_ge
    (hf.ge.trans (le_aleph0_iff_set_countable.mpr ((hthin K hk).mono (subset_inter hs hK))))

/-- A common model of the two cardinal equalities and the failure of TBE-OP-3845. -/
public theorem of_ma_one_continuum_two
    (h : SetTheory.MartinsAxiomKappa (aleph 1) ∧ continuum.{0} = aleph 2) :
    ¬NonMeagreAndDominatingEqContinuumImpliesKLusinSet := by
  have hb := aleph_one_le_boundingNumber.lt_of_ne'
    (maAlephOne_implies_not_boundingNumber_eq_aleph_one h.1)
  apply of_large_bounding hb (boundingNumber_le_continuum.antisymm ?_)
  rw [h.2, ← one_add_one_eq_two, ← succ_aleph]
  exact Order.succ_le_of_lt hb

end TopologyByExample.OpenProblems.Resolved.CompactBounds
