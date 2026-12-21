/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DoubleRay
public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.SetTheory.Cardinal.Continuum
import TopologyByExample.Theorems.CompactDispersionRemainder
import TopologyByExample.Theorems.PolishSpacesCore

/-!
# Dimension of a space with two wings and poles

A shrinking of a finite cover on the base extends to the three copies
without increasing multiplicity. Adjoining the two disjoint caps to
suitable members increases multiplicity by at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.DoubleRay

open Space

variable {X : Type}

open Cardinal in
/-- Three copies and four poles preserve the cardinal bound by the continuum. -/
theorem size (h : #X ≤ 𝔠) : #(Space X) ≤ 𝔠 := by
  let f : X ⊕ (Bool × X) ⊕ (Bool × Bool) → Space X :=
    Sum.elim base (Sum.elim (fun z ↦ wing z.1 z.2) (fun z ↦ pole z.1 z.2))
  have hs : Function.Surjective f := by
    rintro (x | ⟨b, x⟩ | ⟨b, i⟩)
    · exact ⟨.inl x, rfl⟩
    · exact ⟨.inr (.inl (b, x)), rfl⟩
    · exact ⟨.inr (.inr (b, i)), rfl⟩
  refine (mk_le_of_surjective hs).trans ?_
  have hw : #(Bool × X) ≤ 𝔠 := by
    rw [mk_prod, lift_id, lift_id]
    have hb : #Bool ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
    exact (mul_le_mul' hb h).trans_eq continuum_mul_self
  have hp : #(Bool × Bool) ≤ 𝔠 := mk_le_aleph0.trans aleph0_le_continuum
  simp only [mk_sum, lift_id]
  exact (add_le_add h ((add_le_add hw hp).trans_eq continuum_add_self)).trans_eq continuum_add_self

variable [TopologicalSpace X]

/-- The three copies and the four singleton poles give a finite cover
by countable-dimensional subspaces. -/
theorem countableDimensional (h : CountableDimensionalSpace X) :
    CountableDimensionalSpace (Space X) := by
  let U : Option Bool ⊕ (Bool × Bool) → Set (Space X)
    | .inl none => range base
    | .inl (some b) => range (wing b)
    | .inr (b, i) => {pole b i}
  refine PolishSpaces.countableDimensional_of_countable_cover U ?_ ?_
  · apply eq_univ_of_forall
    rintro (x | ⟨b, x⟩ | ⟨b, i⟩)
    · exact mem_iUnion.mpr ⟨.inl none, mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨.inl (some b), mem_range_self x⟩
    · exact mem_iUnion.mpr ⟨.inr (b, i), rfl⟩
  · rintro ((_ | b) | ⟨b, i⟩)
    · exact (Homeomorph.countableDimensionalSpace_iff base_emb.isEmbedding.toHomeomorph).mp h
    · exact (Homeomorph.countableDimensionalSpace_iff
        (wing_emb b).isEmbedding.toHomeomorph).mp h
    · change CountableDimensionalSpace ({pole b i} : Set (Space X))
      exact PolishSpaces.countableDimensional_of_subsingleton

/-- Adding the wings and poles increases the covering dimension by at most one. -/
theorem coveringDimLe {n : ℕ} (h : CoveringDimLe X n) : CoveringDimLe (Space X) (n + 1) := by
  intro m U ho hc
  have ht : (⋃ i, base ⁻¹' U i) = univ := by rw [← preimage_iUnion, hc, preimage_univ]
  obtain ⟨V, hv, hs, hc', hm⟩ := h m _ (fun i ↦ (ho i).preimage base_cont) ht
  have hp (b : Bool) : ∃ i, cap b ⊆ U i := by
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show pole b false ∈ ⋃ i, U i by rw [hc]; trivial)
    exact ⟨i, cap_sub (ho i) hi⟩
  choose j hj using hp
  let P (i : Fin m) : Set (Space X) := ⋃ b, ⋃ (_ : j b = i), cap b
  refine ⟨fun i ↦ band (V i) ∪ P i, ?_, ?_, ?_, ?_⟩
  · exact fun i ↦ (band_open (hv i)).union
      (isOpen_iUnion fun b ↦ isOpen_iUnion fun _ ↦ cap_open b)
  · intro i
    refine union_subset ?_ (iUnion₂_subset fun b hb ↦ hb ▸ hj b)
    rintro _ (⟨x, hx, rfl⟩ | hz)
    · exact hs i hx
    obtain ⟨b, x, hx, rfl⟩ := mem_iUnion.mp hz
    exact (ho i).2.2.1 x (hs i hx) b
  · apply eq_univ_of_forall
    rintro (x | ⟨b, x⟩ | ⟨b, k⟩)
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (show x ∈ ⋃ i, V i by rw [hc']; trivial)
      exact mem_iUnion.mpr ⟨i, Or.inl (base_mem_band.mpr hi)⟩
    · exact mem_iUnion.mpr ⟨j b, Or.inr (mem_iUnion₂.mpr ⟨b, rfl, wing_mem_cap.mpr rfl⟩)⟩
    · exact mem_iUnion.mpr ⟨j b, Or.inr (mem_iUnion₂.mpr ⟨b, rfl, pole_mem_cap.mpr rfl⟩)⟩
  · intro z
    have hb : {i | z ∈ band (V i)}.ncard ≤ n + 1 := by
      cases z with
      | base x => simpa using hm x
      | wing b x => simpa using hm x
      | pole b k => simp
    have hsingle : {i | z ∈ P i}.ncard ≤ 1 := by
      apply ncard_le_one_iff_subsingleton.mpr
      intro i hi k hk
      obtain ⟨a, ha, hz⟩ := mem_iUnion₂.mp hi
      obtain ⟨b, hb, hw⟩ := mem_iUnion₂.mp hk
      have he : a = b := by cases z <;> simp_all
      exact ha.symm.trans ((congrArg j he).trans hb)
    exact (ncard_union_le _ _).trans (Nat.add_le_add hb hsingle)

/-- Finite covering dimension passes to the space with wings and poles. -/
theorem finiteDimensional (h : FiniteDimensionalSpace X) : FiniteDimensionalSpace (Space X) := by
  obtain ⟨n, hn⟩ := h.out
  exact ⟨n + 1, coveringDimLe hn⟩

end TopologyByExample.DoubleRay
