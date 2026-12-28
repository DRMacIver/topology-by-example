/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TowerPathsClosure
public import TopologyByExample.Axioms.Independence.SigmaCentred
public import TopologyByExample.OpenProblems.CompactProfiles

/-!
# Connected radial compacta of uncountable tightness

We use the σ-centred tower model based on Nyikos, Soukup and Veličković,
*Hereditary normality of γℕ-spaces* (1995). In the closure of the finite paths,
the vertices corresponding to the successor ordinals converge to the constant
one vector. No countable family of these vertices accumulates there.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the
direction of Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.TowerPaths

open Set Filter Topology TopologicalSpace CompactProfiles
open scoped Cardinal

private theorem large_tightness {S : Set (OmegaOne → ℝ)} (hs : IsClosed S)
    {v : OmegaOne → (OmegaOne → ℝ)} (hv : ∀ α, v α ∈ S)
    (he : ∀ α β, v α β = if α < β then 0 else 1) : ¬ CountablyTightSpace S := by
  have ht : Tendsto v atTop (𝓝 1) := by
    refine tendsto_pi_nhds.mpr fun β ↦ tendsto_const_nhds.congr' ?_
    filter_upwards [eventually_ge_atTop β] with α ha
    rw [he, ite_eq_right ha.not_gt]
    rfl
  let p : S := ⟨1, hs.mem_of_tendsto ht (Eventually.of_forall hv)⟩
  let w : OmegaOne → S := fun α ↦ ⟨v α, hv α⟩
  have hw : Tendsto w atTop (𝓝 p) := IsInducing.subtypeVal.tendsto_nhds_iff.mpr ht
  intro hc
  obtain ⟨C, hC, hcnt, hp⟩ := hc.out _ p (mem_closure_of_tendsto hw (Eventually.of_forall
    fun α ↦ mem_range_self (f := w) α))
  choose j hj using fun z : C ↦ hC z.property
  have : Countable C := hcnt.to_subtype
  obtain ⟨β, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range j)
  have hz : IsClosed {x : S | x.val (Order.succ β) = 0} :=
    isClosed_eq ((continuous_apply _).comp continuous_subtypeVal) continuous_const
  have hsub : C ⊆ {x : S | x.val (Order.succ β) = 0} := by
    intro x hx
    rw [← (show w (j ⟨x, hx⟩) = x from hj ⟨x, hx⟩)]
    exact (he _ _).trans (ite_eq_left ((hb (mem_range_self (f := j) ⟨x, hx⟩)).trans_lt
      (Order.lt_succ β)))
  exact one_ne_zero (show (1 : ℝ) = 0 from closure_minimal hsub hz hp)

/-- The joint hypothesis certified by the σ-centred NSV model. -/
abbrev Hypothesis : Prop :=
  SuslinLine.ExistsBinarySouslinTree ∧ SetTheory.MartinsAxiomSigmaCentredFull ∧
    ¬ (Cardinal.continuum.{0} = ℵ₁) ∧ Cardinal.continuum.{0} = Cardinal.aleph 2 ∧
    (2 : Cardinal.{0}) ^ ℵ₁ = Cardinal.continuum.{0} ∧
    OrdinalCombinatorics.ExistsSigmaCentredNSVTower

/-- TBE-OP-5923. The closure of the selected paths is a separable completely
normal radial continuum of uncountable tightness. -/
theorem op5923 (H : Hypothesis) : CompactProfile0011011000011100010000000001 := by
  obtain ⟨-, hma, hn, -, -, hσ⟩ := H
  let A := NsvGammaNCompactSigmaCentred.tower hσ
  have h : OrdinalCombinatorics.IsIncreasingOmega1Tower A :=
    NsvGammaNCompactSigmaCentred.tower_isIncreasing hσ
  have : T2Space (Base A) := NsvGammaNCompactSigmaCentred.t2Space hma hn hσ
  have : CompletelyNormalSpace (Base A) :=
    NsvGammaNCompactSigmaCentred.completelyNormalSpace hma hn hσ
  have : RadialSpace (Base A) := NsvGammaNCompactSigmaCentred.radialSpace hma hn hσ
  obtain ⟨P⟩ := paths_exist h (by
    rw [SetTheory.pseudoIntersectionNumber_eq_continuum_of_maSigmaCentred hma]
    exact lt_of_le_of_ne Cardinal.aleph_one_le_continuum (Ne.symm hn))
  refine ⟨P.hull, inferInstance, P.compact h, inferInstance, P.separable h,
    large_tightness isClosed_closure (P.contains_stage h) ?_, P.radial h, P.normal h,
    P.connected h⟩
  intro α β
  simp only [Paths.vertex, stage_low, Order.succ_le_iff]

end TopologyByExample.OpenProblems.Resolved.TowerPaths
