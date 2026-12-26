/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import Mathlib.SetTheory.Cardinal.Continuum
import Mathlib.SetTheory.Cardinal.Ordinal

/-!
# Recursions of length `𝔠`

A set can be built by a recursion of length `𝔠` that starts with a point and adds finitely many
points at each step, so that each of at most `𝔠` tasks is treated after any given finite
subset has been added. The property `Good` must hold for directed unions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Cardinal

namespace TopologyByExample.OpenProblems.Resolved

/-- A recursion of length `𝔠` that adds finitely many points in each step. -/
public theorem exists_transfinite {E T : Type} (hT : #T ≤ 𝔠) {Good : Set E → Prop} {x₀ : E}
    (h0 : Good {x₀})
    (hdir : ∀ (ι : Type) [Nonempty ι] (F : ι → Set E), Directed (· ⊆ ·) F → (∀ i, Good (F i)) →
      Good (⋃ i, F i))
    (R : T → Set E → Set E → Prop)
    (step : ∀ t S, Good S → x₀ ∈ S → #S < 𝔠 →
      ∃ S', S ⊆ S' ∧ (S' \ S).Finite ∧ Good S' ∧ R t S S') :
    ∃ X, Good X ∧ x₀ ∈ X ∧ ∀ t (F : Set E), F.Finite → F ⊆ X →
      ∃ S S', F ⊆ S ∧ S' ⊆ X ∧ R t S S' := by
  classical
  rcases isEmpty_or_nonempty T with hem | hne
  · exact ⟨{x₀}, h0, rfl, fun t ↦ (hem.false t).elim⟩
  obtain ⟨C, hC⟩ : ∃ C : Type, #C = 𝔠 := ⟨ℕ → Bool, by simp⟩
  have hCne : Nonempty C := mk_ne_zero_iff.mp (hC ▸ continuum_ne_zero)
  obtain ⟨_, _, hord⟩ := exists_ord_eq_type_lt C
  have hlt (i : C) : #(Iio i) < 𝔠 := (mk_Iio_lt i hord).trans_eq hC
  -- each task occurs cofinally often
  obtain ⟨τ, hτ⟩ : ∃ τ : C → T, ∀ t i, ∃ j > i, τ j = t := by
    have hTC : #(T × C) ≤ #C := by
      rw [mk_prod, lift_id, lift_id, hC]
      exact (mul_le_mul' hT le_rfl).trans continuum_mul_self.le
    have : Nonempty (T × C) := ⟨hne.some, hCne.some⟩
    obtain ⟨e⟩ := (Cardinal.le_def _ _).mp hTC
    have he : Function.LeftInverse (Function.invFun e) e := Function.leftInverse_invFun e.injective
    refine ⟨fun c ↦ (Function.invFun e c).1, fun t i ↦ ?_⟩
    by_contra! hall
    have hsub : range (fun c : C ↦ e (t, c)) ⊆ Iic i := by
      rintro _ ⟨c, rfl⟩
      refine mem_Iic.mpr (not_lt.mp fun h ↦ hall _ h ?_)
      rw [he]
    have hinj : Function.Injective fun c : C ↦ e (t, c) := fun c d h ↦
      (Prod.ext_iff.mp (e.injective h)).2
    have h1 : 𝔠 ≤ #(Iic i) := by
      rw [← hC, ← mk_range_eq _ hinj]
      exact mk_le_mk_of_subset hsub
    refine h1.not_gt ?_
    rw [← insert_Iio]
    exact (mk_insert_le).trans_lt (add_lt_of_lt aleph0_le_continuum (hlt i)
      (one_lt_aleph0.trans aleph0_lt_continuum))
  have step' (t : T) (S : Set E) : ∃ S', Good S → x₀ ∈ S → #S < 𝔠 →
      S ⊆ S' ∧ (S' \ S).Finite ∧ Good S' ∧ R t S S' := by
    by_cases h : Good S ∧ x₀ ∈ S ∧ #S < 𝔠
    · obtain ⟨S', hS'⟩ := step t S h.1 h.2.1 h.2.2
      exact ⟨S', fun _ _ _ ↦ hS'⟩
    · exact ⟨∅, fun h1 h2 h3 ↦ (h ⟨h1, h2, h3⟩).elim⟩
  choose N hN using step'
  let G : C → Set E := WellFoundedLT.fix fun i prev ↦
    N (τ i) (insert x₀ (⋃ j : Iio i, prev j.val j.property))
  let B (i : C) : Set E := insert x₀ (⋃ j : Iio i, G j)
  have hG (i : C) : G i = N (τ i) (B i) := WellFoundedLT.fix_eq _ i
  have hGB {j i : C} (h : j < i) : G j ⊆ B i :=
    (subset_iUnion (fun k : Iio i ↦ G k) ⟨j, h⟩).trans (subset_insert _ _)
  have key (i : C) : (B i ⊆ G i ∧ (G i \ B i).Finite ∧ Good (G i) ∧ R (τ i) (B i) (G i)) := by
    induction i using WellFoundedLT.induction with
    | ind i ih =>
      rw [hG]
      refine hN (τ i) (B i) ?_ (mem_insert _ _) ?_
      · rcases isEmpty_or_nonempty (Iio i) with hi | hi
        · have : B i = {x₀} := by
            change insert x₀ (⋃ j : Iio i, G j) = {x₀}
            rw [iUnion_of_empty, insert_empty_eq]
          rwa [this]
        · have hB : B i = ⋃ j : Iio i, G j := by
            refine insert_eq_of_mem (mem_iUnion.mpr ⟨hi.some, ?_⟩)
            exact (ih _ hi.some.property).1 (mem_insert _ _)
          rw [hB]
          refine hdir _ _ (Monotone.directed_le fun j k hjk ↦ ?_) fun j ↦ (ih j j.property).2.2.1
          rcases hjk.eq_or_lt with rfl | h
          · exact Subset.rfl
          · exact (hGB h).trans (ih k k.property).1
      · have hsub : B i ⊆ insert x₀ (⋃ j : Iio i, G j \ B j) := by
          have hx (j : C) : j < i → ∀ x ∈ G j, x ∈ insert x₀ (⋃ j : Iio i, G j \ B j) := by
            induction j using WellFoundedLT.induction with
            | ind j ihj =>
              intro hj x hx
              by_cases hxB : x ∈ B j
              · rcases hxB with rfl | hxB
                · exact mem_insert _ _
                · obtain ⟨k, hk⟩ := mem_iUnion.mp hxB
                  exact ihj k k.property (lt_trans k.property hj) x hk
              · exact .inr (mem_iUnion.mpr ⟨⟨j, hj⟩, hx, hxB⟩)
          refine insert_subset (mem_insert _ _) (iUnion_subset fun j x hxj ↦ hx j j.property x hxj)
        refine (mk_le_mk_of_subset hsub).trans_lt (mk_insert_le.trans_lt
          (add_lt_of_lt aleph0_le_continuum ?_ (one_lt_aleph0.trans aleph0_lt_continuum)))
        have hle (j : Iio i) : #(G j \ B j : Set E) ≤ ℵ₀ := (ih j j.property).2.1.lt_aleph0.le
        refine (mk_iUnion_le _).trans_lt ((mul_le_mul_right (ciSup_le' hle) _).trans_lt ?_)
        exact mul_lt_of_lt aleph0_le_continuum (hlt i) aleph0_lt_continuum
  have hmono : Monotone G := fun j k hjk ↦ by
    rcases hjk.eq_or_lt with rfl | h
    exacts [Subset.rfl, (hGB h).trans (key k).1]
  refine ⟨⋃ i, G i, hdir _ _ hmono.directed_le fun i ↦ (key i).2.2.1,
    mem_iUnion.mpr ⟨hCne.some, (key _).1 (mem_insert _ _)⟩, fun t F hF hFX ↦ ?_⟩
  choose! i hi using fun x (hx : x ∈ F) ↦ mem_iUnion.mp (hFX hx)
  obtain ⟨m, hm⟩ := (hF.image i).bddAbove
  obtain ⟨j, hj, hjt⟩ := hτ t m
  refine ⟨B j, G j, fun x hx ↦ ?_, subset_iUnion G j, hjt ▸ (key j).2.2.2⟩
  exact hGB ((hm (mem_image_of_mem i hx)).trans_lt hj) (hi x hx)

end TopologyByExample.OpenProblems.Resolved
