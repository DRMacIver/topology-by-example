/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.VanMill.Main
public import TopologyByExample.Spaces.VanMill.Matching
public import TopologyByExample.Spaces.VanMill.Self

/-!
# A countable set of values and displacements

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace Cardinal
namespace TopologyByExample.VanMill

/-- Extract a countable cover of the graph by constant and translation graphs. -/
theorem countable_cover (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) :
    ∃ S : Set Carrier, S.Countable ∧ ∀ x ∈ Aᶜ, f x ∈ S ∨ f x + x ∈ S := by
  let e : ↥Aᶜ → Plane := fun x ↦ x.val.val
  let u : ↥Aᶜ → Plane := fun x ↦ (f x.val).val
  let B := range (fun x ↦ (e x, u x))
  by_cases h : ∃ S : Set Plane, S.Countable ∧ ∀ x ∈ B, x.1 ∈ S ∨ x.2 ∈ S ∨ x.2 + x.1 ∈ S
  · obtain ⟨S, hs, hc⟩ := h
    let T : Set Carrier := Subtype.val ⁻¹' S
    have ht : T.Countable := hs.preimage Subtype.val_injective
    refine ⟨T ∪ f '' T, ht.union (ht.image _), fun x hx ↦ ?_⟩
    rcases hc _ (mem_range_self (f := fun x ↦ (e x, u x)) ⟨x, hx⟩) with h₁ | h₂ | h₃
    · exact Or.inl (Or.inr ⟨x, h₁, rfl⟩)
    · exact Or.inl (Or.inl h₂)
    · exact Or.inr (Or.inl h₃)
  obtain ⟨g, hg, hb, hp, hq, hr⟩ :=
    matching Prod.fst Prod.snd (fun x ↦ x.2 + x.1) continuous_fst continuous_snd
      (continuous_snd.add continuous_fst) B h
  let p := fun t ↦ (g t).1
  let q := fun t ↦ (g t).2
  let r := fun t ↦ q t + p t
  have hi : IsInducing e :=
    IsEmbedding.subtypeVal.isInducing.comp IsEmbedding.subtypeVal.isInducing
  have hu : Continuous u := continuous_subtypeVal.comp hf.domRestrict
  obtain ⟨F, hF, hgraph⟩ := (hi.prodMap (IsInducing.id (X := Plane))).isClosed_iff.mp
    hu.isClosed_graph
  have hs : B ⊆ F := by
    rintro _ ⟨x, rfl⟩
    change (x, u x) ∈ Prod.map e id ⁻¹' F
    rw [hgraph, Function.mem_graph]
  have agrees (t) (x : Carrier) (hx : x ∈ Aᶜ) (he : p t = x.val) :
      (f x).val = q t := by
    have hh : (p t, q t) ∈ F := closure_minimal hs hF (hb (mem_range_self t))
    rw [he] at hh
    change ((⟨x, hx⟩ : ↥Aᶜ), q t) ∈ Prod.map e id ⁻¹' F at hh
    rw [hgraph, Function.mem_graph] at hh
    exact hh
  obtain ⟨S, hS, hsmall⟩ := construction.2.2 A ha f hf
  let T : Set Plane := Subtype.val '' S
  let D := q ⁻¹' T ∪ r ⁻¹' T
  have ht : #T < 𝔠 := mk_image_le.trans_lt hS
  have hd : #D < 𝔠 := (mk_union_le _ _).trans_lt
    (add_lt_of_lt aleph0_le_continuum ((mk_preimage_of_injective q T hq).trans_lt ht)
      ((mk_preimage_of_injective r T hr).trans_lt ht))
  have sub : range p ∩ (subgroup : Set Plane) ⊆ Subtype.val '' A ∪ p '' D := by
    rintro _ ⟨⟨t, rfl⟩, hx⟩
    let x : Carrier := ⟨p t, hx⟩
    by_cases he : x ∈ A
    · exact Or.inl ⟨x, he, rfl⟩
    refine Or.inr ⟨t, ?_, rfl⟩
    have eq := agrees t x he rfl
    rcases hsmall x he with h₁ | h₂
    · exact Or.inl ⟨f x, h₁, eq⟩
    · exact Or.inr ⟨f x + x, h₂, congrArg (· + p t) eq⟩
  have hn : ¬(range p).Countable := by
    intro hc
    have he := le_aleph0_iff_set_countable.mpr hc
    have hp' : Function.Injective p := hp
    rw [mk_range_eq p hp', show #(ℕ → Bool) = 𝔠 by simp] at he
    exact aleph0_lt_continuum.not_ge he
  have hh := construction.2.1 _ (isCompact_range hg.fst).isClosed hn
  exact False.elim ((hh.ge.trans (mk_le_mk_of_subset sub)).not_gt
    ((mk_union_le _ _).trans_lt (add_lt_of_lt aleph0_le_continuum
      ((le_aleph0_iff_set_countable.mpr (ha.image Subtype.val)).trans_lt aleph0_lt_continuum)
      (mk_image_le.trans_lt hd))))

/-- The constant-or-translation alternative follows without CH for this subgroup. -/
theorem classified (A : Set Carrier) (ha : A.Countable) (f : Carrier → Carrier)
    (hf : ContinuousOn f Aᶜ) :
    (∃ a, ∀ x ∈ Aᶜ, f x = a) ∨ ∃ a, ∀ x ∈ Aᶜ, f x = x + a := by
  obtain ⟨S, hs, hc⟩ := countable_cover A ha f hf
  exact constant_or_translation subgroup (fun _ ↦ meets_gdelta_of_meets_closed hits)
    dense_grid boolean A ha f hf S hs hc

/-- Only constants and the identity act continuously on the puncture. -/
theorem Punctured.classified (f : Punctured → Punctured) (hf : Continuous f) :
    (∀ x y, f x = f y) ∨ f = id :=
  VanMillProfile.punctured_constant_or_id TopologyByExample.VanMill.classified 0 f hf

/-- The rigid puncture has the fixed-point property for continuous maps. -/
theorem Punctured.fixedPointProperty : FixedPointProperty Punctured :=
  fixedPointProperty_of_constant_or_id Punctured.classified

/-- Removing the identity destroys even the possibility of an H-space structure. -/
theorem Punctured.not_hSpace : ¬AdmitsHSpaceStructure Punctured := by
  have : TotallyPathDisconnectedSpace Punctured :=
    PolishSpaces.punctiform_totallyPathDisconnected
  exact not_admitsHSpaceStructure_of_constant_or_id Punctured.classified

end TopologyByExample.VanMill
