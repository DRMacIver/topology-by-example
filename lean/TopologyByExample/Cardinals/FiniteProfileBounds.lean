/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.FiniteProfile

/-!
# Finite witnesses for the six counts

An antichain meeting every principal down-set counts the minimal
open sets. The dual condition counts maximal kernels. For the width,
one antichain and a covering by equally many chains suffice.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Cardinals.Unfloored

open Cardinal Set Function

variable {X : Type} [TopologicalSpace X] {n : ℕ}

private theorem kernels_injective {f : Fin n → X} (h : ∀ i j, f i ⤳ f j → i = j) :
    Injective (fun i ↦ nhdsKer {f i}) :=
  fun i j he ↦ h i j (specializes_iff_nhdsKer_subset.mpr he.le)

theorem density_of_generators [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i ⤳ f j → i = j) (hc : ∀ x, ∃ i, f i ⤳ x) : density X = n := by
  have he : minimalOpens X = range (fun i ↦ nhdsKer {f i}) := by
    ext U
    constructor
    · intro hu
      obtain ⟨x, hx⟩ := hu.1.2
      obtain ⟨i, hi⟩ := hc x
      have hsub := nhdsKer_minimal (singleton_subset_iff.mpr (hi.mem_open hu.1.1 hx)) hu.1.1
      exact ⟨i, hsub.antisymm (hu.2
        ⟨isOpen_nhdsKer, _, subset_nhdsKer (mem_singleton (f i))⟩ hsub)⟩
    · rintro ⟨i, rfl⟩
      refine ⟨⟨isOpen_nhdsKer, _, subset_nhdsKer (mem_singleton (f i))⟩, ?_⟩
      rintro V ⟨ho, x, hx⟩ hs
      obtain ⟨j, hj⟩ := hc x
      have hc := hj.mem_open ho hx
      have hji := h j i (mem_nhdsKer_singleton.mp (hs hc))
      exact nhdsKer_minimal (singleton_subset_iff.mpr (hji ▸ hc)) ho
  rw [density_eq_mk_minimalOpens, he, mk_range_eq _ (kernels_injective h), mk_fin]

theorem lindelofDegree_of_generators [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i ⤳ f j → i = j) (hc : ∀ x, ∃ i, x ⤳ f i) :
    lindelofDegree X = n := by
  have he : maximalKernels X = range (fun i ↦ nhdsKer {f i}) := by
    ext U
    constructor
    · intro hu
      obtain ⟨x, rfl⟩ := hu.1
      obtain ⟨i, hi⟩ := hc x
      have hs := specializes_iff_nhdsKer_subset.mp hi
      exact ⟨i, (hu.2 ⟨f i, rfl⟩ hs).antisymm hs⟩
    · rintro ⟨i, rfl⟩
      refine ⟨⟨f i, rfl⟩, ?_⟩
      rintro _ ⟨x, rfl⟩ hs
      obtain ⟨j, hj⟩ := hc x
      have hij := h i j ((specializes_iff_nhdsKer_subset.mpr hs).trans hj)
      exact specializes_iff_nhdsKer_subset.mp (hij.symm ▸ hj)
  rw [lindelofDegree_eq_mk_maximalKernels, he, mk_range_eq _ (kernels_injective h), mk_fin]

theorem spread_of_chains [Finite X] (a : Fin n → X) (c : X → Fin n)
    (h : ∀ i j, a i ⤳ a j → i = j)
    (hc : ∀ x y, c x = c y → x ⤳ y ∨ y ⤳ x) : spread X = n := by
  have ha := mk_le_spread_of_specializes X a h
  rw [mk_fin] at ha
  refine le_antisymm ((spread_le_iff X).mpr fun D hd ↦ ?_) ha
  rw [← mk_fin]
  refine mk_le_of_injective (f := fun x : D ↦ c x.val) (fun x y he ↦ Subtype.ext ?_)
  rcases hc _ _ he with hxy | hyx
  · exact hd.eq_of_specializes hxy x.property y.property
  · exact (hd.eq_of_specializes hyx y.property x.property).symm

theorem weight_of_representatives [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i ⤳ f j → f j ⤳ f i → i = j)
    (hc : ∀ x, ∃ i, x ⤳ f i ∧ f i ⤳ x) : weight X = n := by
  have hi : Injective (fun i ↦ nhdsKer {f i}) := fun i j he ↦
    h i j (specializes_iff_nhdsKer_subset.mpr he.le) (specializes_iff_nhdsKer_subset.mpr he.ge)
  have he : range (fun x : X ↦ nhdsKer {x}) = range (fun i ↦ nhdsKer {f i}) := by
    refine Subset.antisymm ?_ ?_
    · rintro _ ⟨x, rfl⟩
      obtain ⟨i, hxi, hix⟩ := hc x
      exact ⟨i, (specializes_iff_nhdsKer_subset.mp hix).antisymm
        (specializes_iff_nhdsKer_subset.mp hxi)⟩
    · rintro _ ⟨i, rfl⟩
      exact ⟨f i, rfl⟩
  rw [weight_eq_mk_range_nhdsKer, he, mk_range_eq _ hi, mk_fin]

theorem extent_of_closed [Finite X] (f : Fin n → X)
    (h : ∀ i j, f i = f j → i = j)
    (hc : ∀ x, (∀ y, x ⤳ y → y = x) ↔ ∃ i, f i = x) : extent X = n := by
  have he : {x : X | IsClosed ({x} : Set X)} = range f := by
    ext x
    rw [mem_ofPred, ← closure_subset_iff_isClosed]
    simpa only [subset_def, mem_singleton_iff, ← specializes_iff_mem_closure, mem_range] using hc x
  rw [extent_eq_mk_closed, he, mk_range_eq f h, mk_fin]

end TopologyByExample.Cardinals.Unfloored
