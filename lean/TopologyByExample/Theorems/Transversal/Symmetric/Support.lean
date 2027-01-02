/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Submatrix
public import TopologyByExample.Theorems.AlphaReflection
import all TopologyByExample.Theorems.Transversal.Tests
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaInjection

/-!
# Countable support for the seven local selection properties

At a given point, add the supports of the two transversal obstructions,
when present, to a countable support for the five α-properties. Every
embedding covering the resulting countable set reflects all seven
requirements at that point.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Topology

namespace TopologyByExample.Alpha.Transversal

universe u v

variable {X : Type u} [TopologicalSpace X]

private theorem full_support (x : X) :
    ∃ D : Set X, D.Countable ∧ ∀ (Y : Type v) [TopologicalSpace Y] (y : Y) (f : Y → X),
      IsEmbedding f → f y = x → D ⊆ range f → FullAt y → FullAt x := by
  by_cases h : FullAt x
  · exact ⟨∅, countable_empty, fun _ _ _ _ _ _ _ _ ↦ h⟩
  unfold FullAt at h
  push Not at h
  obtain ⟨s, hs, hd, ht, hn⟩ := h
  refine ⟨⋃ n, s n, countable_iUnion fun n ↦ (hs n).1, fun Y _ y f hf he hr hy ↦ ?_⟩
  obtain ⟨A, ha, hm⟩ := hy.on_matrix hs hd hf he
    (fun n ↦ (subset_iUnion s n).trans hr) ht
  exact (hn A ha hm).elim

private theorem partial_support (x : X) :
    ∃ D : Set X, D.Countable ∧ ∀ (Y : Type v) [TopologicalSpace Y] (y : Y) (f : Y → X),
      IsEmbedding f → f y = x → D ⊆ range f → PartialAt y → PartialAt x := by
  by_cases h : PartialAt x
  · exact ⟨∅, countable_empty, fun _ _ _ _ _ _ _ _ ↦ h⟩
  unfold PartialAt at h
  push Not at h
  obtain ⟨s, hs, hd, ht, hn⟩ := h
  refine ⟨⋃ n, s n, countable_iUnion fun n ↦ (hs n).1, fun Y _ y f hf he hr hy ↦ ?_⟩
  obtain ⟨A, ha, hm⟩ := hy.on_matrix hs hd hf he
    (fun n ↦ (subset_iUnion s n).trans hr) ht
  exact (hn A ha hm).elim

/-- All five local α-properties and both dichotomies are preserved
simultaneously in every subspace containing one countable support. -/
theorem simultaneous_support (x : X) :
    ∃ D : Set X, D.Countable ∧ x ∈ D ∧
      ∀ (Y : Type v) [TopologicalSpace Y] (y : Y) (f : Y → X),
        IsEmbedding f → f y = x → D ⊆ range f →
          (∀ k, Selects k y ↔ Selects k x) ∧ (FullAt y ↔ FullAt x) ∧
            (PartialAt y ↔ PartialAt x) := by
  obtain ⟨B, hb, hx, -, hB⟩ := Alpha.simultaneous_support x
  obtain ⟨C, hc, hC⟩ := full_support.{u, v} x
  obtain ⟨D, hd, hD⟩ := partial_support.{u, v} x
  refine ⟨B ∪ C ∪ D, (hb.union hc).union hd, .inl (.inl hx), fun Y _ y f hf he hr ↦ ?_⟩
  have hb' : B ⊆ range f := fun _ h ↦ hr (.inl (.inl h))
  refine ⟨fun k ↦ ⟨fun h ↦ (hB _ hb' k).mp (h.on_subset hf he Subset.rfl),
    fun h ↦ h.of_embedding hf he⟩, ?_, ?_⟩
  · exact ⟨hC Y y f hf he (fun _ h ↦ hr (.inl (.inr h))),
      fun h ↦ h.restrict hf.injective (converges_image_iff hf he)⟩
  exact ⟨hD Y y f hf he (fun _ h ↦ hr (.inr h)),
    fun h ↦ h.restrict hf.injective (converges_image_iff hf he)⟩

/-- A single topology on ℕ represents the seven local conditions, and
there is always an infinite converging set at its designated point. -/
theorem countable_point (x : X) :
    ∃ (t : TopologicalSpace ℕ) (a : ℕ) (B : Set ℕ), B.Infinite ∧ @Converges ℕ t a B ∧
      (∀ k, @Selects ℕ t k a ↔ Selects k x) ∧
      (@FullAt ℕ t a ↔ FullAt x) ∧ (@PartialAt ℕ t a ↔ PartialAt x) := by
  by_cases h : ∃ A, A.Countable ∧ A.Infinite ∧ Converges x A
  · obtain ⟨A, hA, hi, ha⟩ := h
    obtain ⟨D, hd, hx, hD⟩ := simultaneous_support.{u, 0} x
    let E := D ∪ A
    have : Countable E := (hd.union hA).to_subtype
    have : Infinite E := (hi.mono (show A ⊆ E from subset_union_right)).to_subtype
    obtain ⟨e⟩ : Nonempty (ℕ ≃ E) := nonempty_equiv_of_countable
    let f : ℕ → X := fun n ↦ (e n).val
    let a := e.symm ⟨x, Or.inl hx⟩
    have he : f a = x := congrArg Subtype.val (e.apply_symm_apply ⟨x, Or.inl hx⟩)
    have hr : E ⊆ range f := fun z hz ↦
      ⟨e.symm ⟨z, hz⟩, congrArg Subtype.val (e.apply_symm_apply ⟨z, hz⟩)⟩
    let t : TopologicalSpace ℕ := .induced f inferInstance
    have hf : IsEmbedding f := .induced (Subtype.val_injective.comp e.injective)
    have him : f '' (f ⁻¹' A) = A :=
      image_preimage_eq_of_subset (subset_union_right.trans hr)
    exact ⟨t, a, f ⁻¹' A, .of_image f (by rwa [him]),
      (converges_image_iff hf he _).mp (by rwa [him]),
      hD ℕ a f hf he (subset_union_left.trans hr)⟩
  have hall (k : Kind) : Selects k x := fun s hs ↦
    (h ⟨s 0, (hs 0).1, (hs 0).2⟩).elim
  let t : TopologicalSpace ℕ := ⊤
  have hc : Converges (0 : ℕ) univ := by
    intro U hu
    rw [nhds_top, Filter.mem_top] at hu
    rw [hu, sdiff_self]
    exact finite_empty
  have hn (k : Kind) : Selects k (0 : ℕ) :=
    selects_of_countable (by rw [nhds_top]; infer_instance)
  exact ⟨t, 0, univ, infinite_univ, hc, fun k ↦ iff_of_true (hn k) (hall k),
    iff_of_true (half_iff_two_full.mp (hn .half)).2 (half_iff_two_full.mp (hall .half)).2,
    iff_of_true (three_iff_four_partial.mp (hn .three)).2
      (three_iff_four_partial.mp (hall .three)).2⟩

end TopologyByExample.Alpha.Transversal
