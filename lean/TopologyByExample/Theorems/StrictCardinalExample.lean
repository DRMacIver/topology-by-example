/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConcentratedOperations
public import TopologyByExample.Theorems.ConcentratedSelection
public import TopologyByExample.Theorems.TaggedCantor
public import TopologyByExample.Theorems.SelectionImages

/-!
# The exact-size-d construction when b is smaller than d

A size-b unbounded Baire family is placed in one clopen part of Cantor space,
and an actual d-scale with finite supports in the other. The former adds
fewer than d points to a d-concentrated set, so the union has S1(Gamma,O).
The topological-sum presentation retains an unbounded continuous Baire image,
which rules out Hurewicz selection. The cardinality of the union is exactly d.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Cardinal Topology

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics SelectionPrinciples

/-- Under b<d, a Cantor subset of exact size d has S1(Gamma,O) but is not Hurewicz. -/
theorem exists_cantor_menger_not_hurewicz_of_bounding_lt_dominating
    (hbd : boundingNumber < dominatingNumber) :
    ∃ A : Set (ℕ → Bool), #A = dominatingNumber ∧
      SOne (gammaCovers A) (openCovers A) ∧ Menger A ∧ ¬Hurewicz A := by
  obtain ⟨F, hF, hFc⟩ := exists_unbounded_cardinal_eq
  obtain ⟨f, hf, hi, hd⟩ := exists_dominating_scale
  let C := withFiniteSupport f
  let j : F ⊕ C → ℕ → Bool :=
    Sum.elim (tagged false ∘ baireCantor ∘ Subtype.val) (tagged true ∘ Subtype.val)
  have hj : IsEmbedding j := isEmbedding_tagged_sum
    (isEmbedding_baireCantor.comp IsEmbedding.subtypeVal) IsEmbedding.subtypeVal
  let A := range j
  let B := tagged false '' (baireCantor '' F)
  let D := tagged true '' C
  have hAD : A = B ∪ D := by
    ext y
    constructor
    · rintro ⟨x, rfl⟩
      cases x with
      | inl x => exact Or.inl ⟨baireCantor x.val, ⟨x.val, x.property, rfl⟩, rfl⟩
      | inr x => exact Or.inr ⟨x.val, x.property, rfl⟩
    · rintro (⟨_, ⟨x, hx, rfl⟩, rfl⟩ | ⟨x, hx, rfl⟩)
      · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
      · exact ⟨Sum.inr ⟨x, hx⟩, rfl⟩
  have hBc : #B < dominatingNumber :=
    (mk_image_le.trans (mk_image_le.trans hFc.le)).trans_lt hbd
  have hconcD : ConcentratedOn D (tagged true '' finiteSupport) dominatingNumber :=
    (concentrated_dominatingScale f hf hi hd).image (tagged true) (continuous_tagged true)
  have hconcA : ConcentratedOn A (tagged true '' finiteSupport) dominatingNumber :=
    hAD ▸ hconcD.union_small hBc aleph0_lt_dominatingNumber.le
  have hQA : tagged true '' finiteSupport ⊆ A := by
    rintro _ ⟨x, hx, rfl⟩
    exact ⟨Sum.inr ⟨x, finiteSupport_subset_withFiniteSupport f hx⟩, rfl⟩
  have hS := sOne_gamma_open_of_concentrated hconcA
    (countable_finiteSupport.image (tagged true)) (finiteSupport_nonempty.image _) hQA
  have hcard : #A = dominatingNumber := by
    change #(range j) = dominatingNumber
    rw [mk_range_eq _ hj.injective, mk_sum, lift_id, lift_id, hFc,
      cardinal_withFiniteSupport_dominatingScale f hf hi]
    exact Cardinal.add_eq_right aleph0_lt_dominatingNumber.le boundingNumber_le_dominatingNumber
  refine ⟨A, hcard, hS, menger_of_sOne_gamma_open hS, ?_⟩
  intro hH
  let E : (F ⊕ C) ≃ₜ A := hj.toHomeomorph
  let Ψ : F ⊕ C → ℕ → ℕ := Sum.elim Subtype.val (fun _ _ ↦ 0)
  have hΨ : Continuous Ψ := continuous_subtypeVal.sumElim continuous_const
  have hb := hH.isEventuallyBounded_range (hΨ.comp E.symm.continuous)
  rw [E.symm.surjective.range_comp] at hb
  apply hF (hb.mono ?_)
  intro g hg
  exact ⟨Sum.inl ⟨g, hg⟩, rfl⟩

end TopologyByExample.ScaleSets
