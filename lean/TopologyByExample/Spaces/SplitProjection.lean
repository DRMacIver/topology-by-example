/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitRows
public import TopologyByExample.Spaces.OscillatingProfile

/-!
# What changes when the two sides of each pair are separated?

The map that forgets the tag is a continuous bijection. For an open set
of untagged rows, taking its closure commutes with taking the preimage.
In particular the finer topology is still neither Baire nor extremally
disconnected.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Cardinal
open TopologyByExample.OpenProblems.Solutions.MooreLSpace

namespace TopologyByExample.SplitRows

open OscillatingPairs (point row Space)

/-- Forget which side a row lies on. -/
def forget (x : Old) : Space := ⟨x.val.1, by
  obtain ⟨p, hp⟩ := x.property
  exact ⟨p, congrArg Prod.fst hp⟩⟩

theorem continuous_forget : Continuous forget :=
  (continuous_fst.comp continuous_subtypeVal).subtype_mk _

theorem bijective_forget : Function.Bijective forget := by
  constructor
  · intro x y he
    obtain ⟨p, rfl⟩ := surjective_mark x
    obtain ⟨q, rfl⟩ := surjective_mark y
    exact congrArg mark (OscillatingPairs.injective_point he)
  intro y
  obtain ⟨p, rfl⟩ := OscillatingPairs.surjective_point y
  exact ⟨mark p, rfl⟩

theorem old_countableSetsClosed : CountableSetsClosed Old := by
  refine ⟨fun A ha ↦ ?_⟩
  have h := (OscillatingPairs.countableSetsClosed.out _ (ha.image forget)).preimage
    continuous_forget
  rwa [preimage_image_eq _ bijective_forget.1] at h

theorem old_cardinality : #Old = ℵ₁ :=
  (mk_congr (Equiv.ofBijective forget bijective_forget)).trans OscillatingPairs.cardinality

theorem old_isolated : HasIsolatedPoint Old := by
  obtain ⟨y, hy⟩ := OscillatingPairs.isolated.exists_isOpen_singleton
  obtain ⟨x, rfl⟩ := bijective_forget.2 y
  refine ⟨x, ?_⟩
  have he : forget ⁻¹' {forget x} = {x} := Set.ext fun z ↦ bijective_forget.1.eq_iff
  exact he ▸ hy.preimage continuous_forget

theorem old_functionallyCountable : FunctionallyCountable Old := by
  have : HereditarilyLindelofSpace Space := OscillatingPairs.hereditarilyLindelof
  exact FunctionallyCountable.of_images
    (fun b ↦ OscillatingPairs.countable_image (X := side b) .subtypeVal isClosed_diagonal.isGδ)
    tag continuous_tag covered

/-- An open set meeting only one side of the original space is countable. -/
theorem countable_of_missing {U : Set Space} (hu : IsOpen U)
    (b : Bool) (hm : ∀ i, point (i, b) ∉ U) : U.Countable := by
  have : HereditarilyLindelofSpace Space := OscillatingPairs.hereditarilyLindelof
  have : LocallyCountableSpace U := by
    refine ⟨fun x ↦ ?_⟩
    obtain ⟨F, hf⟩ := OscillatingPairs.cylinder hu x.property
    obtain ⟨a, ha⟩ := F.finite_toSet.bddAbove
    let V := ⋂ α ∈ F, {y : Space | y.val α = x.val.val α}
    have hv : IsOpen V := isOpen_biInter_finset fun α _ ↦
      (isOpen_discrete ({x.val.val α} : Set ℕ)).preimage (OscillatingPairs.coord_continuous α)
    have hx : x.val ∈ V := mem_iInter₂.mpr fun _ _ ↦ rfl
    refine ⟨Subtype.val ⁻¹' V, (hv.preimage continuous_subtypeVal).mem_nhds hx,
      Countable.preimage ?_ Subtype.val_injective⟩
    apply (((OmegaOne.countable_Iic a).prod (countable_univ (α := Bool))).image point).mono
    intro y hy
    obtain ⟨⟨i, t⟩, rfl⟩ := OscillatingPairs.surjective_point y
    rcases le_or_gt i a with h | h
    · exact mem_image_of_mem _ (show (i, t) ∈ Iic a ×ˢ Set.univ from ⟨h, trivial⟩)
    apply (hm i (hf (point (i, b)) ?_)).elim
    intro α hα
    have hlt := (ha (show α ∈ (F : Set Ω) from hα)).trans_lt h
    have he : row (i, t) α = x.val.val α := mem_iInter₂.mp hy α hα
    change row (i, b) α = _
    rw [OscillatingPairs.row_before (p := (i, t)) hlt] at he
    rw [OscillatingPairs.row_before (p := (i, b)) hlt, he]
  exact countable_coe_iff.mp LocallyCountableSpace.countable

/-- Taking the closure of an open set commutes with pulling back along the projection. -/
theorem closure_preimage {U : Set Space} (hu : IsOpen U) :
    closure (forget ⁻¹' U) = forget ⁻¹' closure U := by
  refine Subset.antisymm (closure_minimal (preimage_mono subset_closure)
    (isClosed_closure.preimage continuous_forget)) fun x hx ↦ ?_
  rw [mem_closure_iff]
  intro V hv hxv
  obtain ⟨W, hw, rfl⟩ := isOpen_induced_iff.mp hv
  obtain ⟨A, B, ha, _, hxa, hxb, hr⟩ := isOpen_prod_iff.mp hw _ _ hxv
  let D := (Subtype.val ⁻¹' A : Set Space)
  have hd : IsOpen D := ha.preimage continuous_subtypeVal
  have hxD : forget x ∈ D := hxa
  by_cases h : ∃ i : Ω, point (i, x.val.2) ∈ D ∩ U
  · obtain ⟨i, hi⟩ := h
    exact ⟨mark (i, x.val.2), hr ⟨hi.1, hxb⟩, hi.2⟩
  have hc := OscillatingPairs.countableSetsClosed.out _
    (countable_of_missing (hd.inter hu) x.val.2 (not_exists.mp h))
  have hx' : forget x ∈ closure (D ∩ U) :=
    hd.inter_closure ⟨hxD, hx⟩
  exact ⟨x, hxv, (show forget x ∈ D ∩ U from hc.closure_eq ▸ hx').2⟩

theorem old_not_baire : ¬ BaireSpace Old := by
  intro h
  apply OscillatingPairs.not_baire
  refine ⟨fun U hu hd ↦ ?_⟩
  have hp (n : ℕ) : Dense (forget ⁻¹' U n) := by
    rw [dense_iff_closure_eq, closure_preimage (hu n), (hd n).closure_eq, preimage_univ]
  have hn := dense_iInter_of_isOpen_nat (fun n ↦ (hu n).preimage continuous_forget) hp
  rw [← preimage_iInter] at hn
  have he := bijective_forget.2.denseRange.dense_image continuous_forget hn
  rwa [image_preimage_eq _ bijective_forget.2] at he

theorem old_not_extremallyDisconnected : ¬ ExtremallyDisconnected Old := by
  intro h
  apply OscillatingPairs.not_extremallyDisconnected
  refine ⟨fun U hu ↦ isClosed_compl_iff.mp (isClosed_of_closure_subset ?_)⟩
  intro y hy hmem
  obtain ⟨x, rfl⟩ := bijective_forget.2 y
  have hd : Disjoint (forget ⁻¹' U) (forget ⁻¹' (closure U)ᶜ) :=
    disjoint_left.mpr fun _ hu h ↦ h (subset_closure hu)
  have he := ExtremallyDisconnected.disjoint_closure_of_disjoint_isOpen hd
    (hu.preimage continuous_forget) (isClosed_closure.isOpen_compl.preimage continuous_forget)
  rw [closure_preimage hu, closure_preimage isClosed_closure.isOpen_compl] at he
  exact disjoint_left.mp he (show x ∈ forget ⁻¹' closure U from hmem) hy

end TopologyByExample.SplitRows
