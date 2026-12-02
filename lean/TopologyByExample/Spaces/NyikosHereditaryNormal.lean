/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NyikosOpenRows

/-!
# Hereditary normality of the actual Nyikos construction

For an open subspace, either every horizontal trace is co-countable, or there
is a first countable trace. In the first case the whole open subspace is
co-countable. In the second case a preserved G record splits it into a
countable clopen piece and a co-countable open subspace of a finite-height
strip. Both pieces are normal. Thus every open subspace is normal, which is
equivalent to hereditary normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample.NyikosDowker

open OrdinalCombinatorics

variable (E : StripEnumeration) (G : GuessingLadderSystem)

/-- A first countable horizontal trace gives a normal open subspace. -/
theorem normalSpace_open_of_first_countable_row {U : Set (BlockSpace E G)}
    (hU : IsOpen U) (k : ℕ) (hk : {x | x ∈ U ∧ x.2.2 = k}.Countable)
    (hmin : ∀ j < k, ¬ {x | x ∈ U ∧ x.2.2 = j}.Countable) : NormalSpace U := by
  obtain ⟨a, ha⟩ := exists_g_cover_upper E G hU k hk
  let C : Set (BlockSpace E G) := ((stageFamily E G a).record (gIndex k)).carrier
  have hCo : IsOpen C := (global_record_valid E G a (gIndex k)).isOpen
  have hCc : C.Countable := Record.countable _
  have hsmall := countable_compl_below_first E G hU k hmin
  let V : Set U := Subtype.val ⁻¹' C
  have hbelow (x : U) (hx : x ∉ V) : x.val.2.2 < k :=
    lt_of_not_ge (fun hn ↦ hx (ha x.val x.property hn))
  have hV : IsClopen V := by
    refine ⟨?_, hCo.preimage continuous_subtypeVal⟩
    rw [← isOpen_compl_iff]
    have he : Vᶜ = (Subtype.val : U → BlockSpace E G) ⁻¹'
        {x | x.2.2 < k ∧ x ∉ C} := by
      ext x
      exact ⟨fun hx ↦ ⟨hbelow x hx, hx⟩, fun hx ↦ hx.2⟩
    rw [he]
    exact (isOpen_height_sdiff_g E G a k).preimage continuous_subtypeVal
  let : LocallyCompactSpace U := hU.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : Countable V := (hCc.preimage Subtype.val_injective).to_subtype
  let : LocallyCompactSpace V := hV.isOpen.isOpenEmbedding_subtypeVal.locallyCompactSpace
  let : SigmaCompactSpace V := sigmaCompactSpace_of_countable
  let : NormalSpace V := inferInstance
  let R : Set (HeightSpace E G k) := {x | x.val ∈ U ∧ x.val ∉ C}
  have hRo : IsOpen R := by
    have ho := (hU.inter (isOpen_height_sdiff_g E G a k)).preimage
      (continuous_subtypeVal (p := fun x : BlockSpace E G ↦ x.2.2 < k))
    have he : R = (Subtype.val : HeightSpace E G k → BlockSpace E G) ⁻¹'
        (U ∩ {x | x.2.2 < k ∧ x ∉ C}) := by
      ext x
      exact ⟨fun hx ↦ ⟨hx.1, x.property, hx.2⟩, fun hx ↦ ⟨hx.1, hx.2.2⟩⟩
    rw [he]
    exact ho
  have hRc : Rᶜ.Countable := by
    apply ((hsmall.union hCc).preimage
      (Subtype.val_injective : Function.Injective (Subtype.val : HeightSpace E G k →
        BlockSpace E G))).mono
    intro x hx
    by_cases hxU : x.val ∈ U
    · exact Or.inr (by by_contra hn; exact hx ⟨hxU, hn⟩)
    · exact Or.inl ⟨hxU, x.property⟩
  let : NormalSpace R := normalSpace_of_open_countable_compl
    (height_countableClopenEnvelopes E G k) hRo hRc
  let e : (Vᶜ : Set U) ≃ₜ R :=
    { toEquiv :=
        { toFun := fun x ↦ ⟨⟨x.val.val, hbelow x.val x.property⟩,
            x.val.property, x.property⟩
          invFun := fun x ↦ ⟨⟨x.val.val, x.property.1⟩, x.property.2⟩
          left_inv := fun _ ↦ rfl
          right_inv := fun _ ↦ rfl }
      continuous_toFun := by
        apply Continuous.subtype_mk
        change Continuous (fun x : (Vᶜ : Set U) ↦
          (⟨x.val.val, hbelow x.val x.property⟩ : HeightSpace E G k))
        exact (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        apply Continuous.subtype_mk
        change Continuous (fun x : R ↦ (⟨x.val.val, x.property.1⟩ : U))
        have hc₁ : Continuous (Subtype.val : R → HeightSpace E G k) :=
          continuous_subtypeVal
        have hc₂ : Continuous (Subtype.val : HeightSpace E G k → BlockSpace E G) :=
          continuous_subtypeVal
        exact (hc₂.comp hc₁).subtype_mk _ }
  let : NormalSpace (Vᶜ : Set U) := e.symm.normalSpace
  exact normalSpace_of_isClopen hV

/-- Every open subspace of the actual constructed topology is normal. -/
theorem normalSpace_open (U : Set (BlockSpace E G)) (hU : IsOpen U) : NormalSpace U := by
  classical
  by_cases h : ∃ k : ℕ, {x | x ∈ U ∧ x.2.2 = k}.Countable
  · exact normalSpace_open_of_first_countable_row E G hU (Nat.find h) (Nat.find_spec h)
      (fun j hj ↦ Nat.find_min h hj)
  · push Not at h
    exact normalSpace_of_open_countable_compl (countableClopenEnvelopes E G) hU
      (countable_compl_of_uncountable_rows E G hU h)

instance : CompletelyNormalSpace (BlockSpace E G) :=
  CompletelyNormalSpace.of_forall_isOpen_normalSpace (normalSpace_open E G)

end TopologyByExample.NyikosDowker
