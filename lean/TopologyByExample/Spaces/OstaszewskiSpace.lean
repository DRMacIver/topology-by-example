/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffOstaszewski
public import TopologyByExample.Theorems.LocalProperties

/-!
# Closed sets and small neighbourhoods in Ostaszewski’s space

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Ostaszewski

open OrdinalCombinatorics Conj3ScatteredNormalZD TopologicalSpace Topology Set Cardinal

variable (h : Diamond)

/-- The space has more than one point. -/
instance nontrivial : Nontrivial (OstaszewskiSpace h) :=
  Cardinal.one_lt_iff_nontrivial.mp ((cardinal_ostaszewskiSpace h).symm ▸
    one_lt_aleph0.trans aleph0_lt_aleph_one)

/-- An open set consisting of the points before a given stage. -/
def before (γ : OrdinalCombinatorics.OmegaOne) : Set (OstaszewskiSpace h) :=
  ostaszewskiHomeomorph h ⁻¹' CHScattered.belowOf (unitStageData (chosenDiamondData h)) γ

theorem isOpen_before (γ) : IsOpen (before h γ) :=
  (CHScattered.isOpen_belowOf _ γ).preimage (ostaszewskiHomeomorph h).continuous

theorem countable_before (γ) : (before h γ).Countable :=
  (countable_below γ).preimage (ostaszewskiHomeomorph h).injective

/-- Every countable subset fits inside a countable open initial segment. -/
theorem countable_envelope {A : Set (OstaszewskiSpace h)} (hA : A.Countable) :
    ∃ γ, A ⊆ before h γ := by
  obtain ⟨γ, hγ⟩ := exists_bound_below_of_countable (hA.image (ostaszewskiHomeomorph h))
  exact ⟨γ, fun _ hx ↦ hγ (mem_image_of_mem _ hx)⟩

theorem locallyCountable : LocallyCountableSpace (OstaszewskiSpace h) where
  out x := by
    obtain ⟨γ, hγ⟩ := countable_envelope h (countable_singleton x)
    exact ⟨_, (isOpen_before h γ).mem_nhds (hγ (mem_singleton x)), countable_before h γ⟩

/-- An uncountable set has a countable part whose closure contains an entire tail. -/
theorem tail_of_uncountable {A : Set (OstaszewskiSpace h)} (hA : ¬A.Countable) :
    ∃ γ, (before h γ)ᶜ ⊆ closure (A ∩ before h γ) := by
  let e := ostaszewskiHomeomorph h
  have ha : ¬(e '' A).Countable := fun hc ↦
    hA ((hc.preimage e.injective).mono (subset_preimage_image _ _))
  obtain ⟨γ, hγ⟩ := exists_countable_dense_tail _ ha
  refine ⟨γ, fun x hx ↦ ?_⟩
  have hm : x ∈ e ⁻¹' closure (e '' A ∩
      CHScattered.belowOf (unitStageData (chosenDiamondData h)) γ) := hγ hx
  rwa [e.preimage_closure, preimage_inter, preimage_image_eq _ e.injective] at hm

/-- Countable closed sets are compact. The other closed sets have countable complement. -/
theorem closed_dichotomy {F : Set (OstaszewskiSpace h)} (hf : IsClosed F) :
    (F.Countable ∧ IsCompact F) ∨ Fᶜ.Countable := by
  by_cases hc : F.Countable
  · let e := ostaszewskiHomeomorph h
    have hk := isCompact_of_isClosed_of_countable _ (e.isClosedMap F hf) (hc.image e)
    exact Or.inl ⟨hc, by simpa using hk.image e.symm.continuous⟩
  obtain ⟨γ, hγ⟩ := tail_of_uncountable h hc
  have hs : (before h γ)ᶜ ⊆ F :=
    hγ.trans ((closure_mono inter_subset_left).trans hf.closure_eq.subset)
  exact Or.inr ((countable_before h γ).mono (compl_subset_comm.mp hs))

/-- Countable compactness obstructs Lindelöfness here. -/
theorem not_lindelof : ¬LindelofSpace (OstaszewskiSpace h) :=
  fun _ ↦ not_compactSpace_ostaszewskiSpace h LindelofSpace.compactSpace

end TopologyByExample.Ostaszewski
