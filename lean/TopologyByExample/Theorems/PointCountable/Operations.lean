/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointCountable.Trimming
public import TopologyByExample.Theorems.CantorColouring.Closure

/-!
# Closing sets of rows and columns

An infinite set determines at most one row containing it. Consequently at
most |D|^ℵ₀ rows meet D in infinitely many entries. We also close under
taking the common entries of two distinct rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.PointCountable

open Set
open Cardinal CantorColouring

variable {X : Type} {R : X → Set X}

/-- The rows with infinitely many entries in the given set. -/
def hits (R : X → Set X) (D : Set X) : Set X := {x | (R x ∩ D).Infinite}

theorem hits_mono (R : X → Set X) : Monotone (hits R) :=
  fun _ _ hs _ hx ↦ Set.Infinite.mono (inter_subset_inter_right _ hs) hx

theorem stream {D : Set X} (h : D.Infinite) :
    ∃ f : ℕ → X, Function.Injective f ∧ ∀ n, f n ∈ D :=
  ⟨fun n ↦ (h.natEmbedding _ n).val,
    Subtype.val_injective.comp (h.natEmbedding _).injective, fun n ↦ (h.natEmbedding _ n).property⟩

theorem mk_hits (hr : AlmostDisjointRows R) (D : Set X) : #(hits R D) ≤ #D ^ ℵ₀ := by
  have h (x : hits R D) : ∃ f : ℕ → D, Function.Injective f ∧ ∀ n, (f n).val ∈ R x := by
    obtain ⟨g, hg, hs⟩ := stream x.property
    exact ⟨fun n ↦ ⟨g n, (hs n).2⟩, fun _ _ he ↦ hg (congrArg Subtype.val he),
      fun n ↦ (hs n).1⟩
  choose f hf hs using h
  have hi : Function.Injective f := by
    intro x y he
    apply Subtype.ext
    by_contra hn
    refine infinite_range_of_injective (Subtype.val_injective.comp (hf x)) ((hr hn).subset ?_)
    rintro _ ⟨n, rfl⟩
    exact ⟨hs x n, by simpa only [← he, Function.comp_apply] using hs y n⟩
  simpa only [← power_def, mk_nat] using mk_le_of_injective hi

/-- Entries determined by a pair of rows. -/
def common (R : X → Set X) (x y : X) := {b | x ≠ y ∧ b ∈ R x ∧ b ∈ R y}

theorem common_finite (hr : AlmostDisjointRows R) (x y : X) : (common R x y).Finite := by
  by_cases he : x = y
  · simp [common, he]
  exact (hr he).subset (fun _ h ↦ h.2)

/-- The finite output attached to a sequence of arguments. -/
def step (R : X → Set X) (s : ℕ → X) :=
  common R (s 0) (s 1) ∪ {x | Function.Injective s ∧ ∀ n, s n ∈ R x}

theorem step_finite (hr : AlmostDisjointRows R) (s : ℕ → X) : (step R s).Finite := by
  refine (common_finite hr _ _).union (Set.Subsingleton.finite ?_)
  intro x hx y hy
  by_contra h
  exact infinite_range_of_injective hx.1 ((hr h).subset (range_subset_iff.mpr
    fun n ↦ ⟨hx.2 n, hy.2 n⟩))

/-- A set closed under the finite outputs of all its sequences. -/
def Closed (R : X → Set X) (S : Set X) : Prop :=
  ∀ s : ℕ → X, (∀ n, s n ∈ S) → step R s ⊆ S

theorem Closed.outside {S : Set X} (hs : Closed R S) {x} (hx : x ∉ S) :
    (R x ∩ S).Finite := by
  by_contra hi
  obtain ⟨f, hf, hm⟩ := stream hi
  exact hx (hs f (fun n ↦ (hm n).2) (.inr ⟨hf, fun n ↦ (hm n).1⟩))

theorem Closed.inside {S : Set X} (hs : Closed R S) {x y} (hx : x ∈ S) (hy : y ∈ S)
    (hne : x ≠ y) : R x ∩ R y ⊆ S := by
  let s (n : ℕ) := if n = 0 then x else y
  have hm : ∀ n, s n ∈ S := by intro n; unfold s; split <;> assumption
  exact fun _ h ↦ hs s hm (.inl (show _ ∈ common R x y from ⟨hne, h⟩))

/-- The least closed superset of D. -/
def span (R : X → Set X) (D : Set X) : Set X :=
  {x | ∀ S, D ⊆ S → Closed R S → x ∈ S}

theorem subset_span (R : X → Set X) (D : Set X) : D ⊆ span R D :=
  fun _ hx _ h _ ↦ h hx

theorem span_mono (R : X → Set X) : Monotone (span R) :=
  fun _ _ h _ hx S hs hc ↦ hx S (h.trans hs) hc

theorem closed_span (R : X → Set X) (D : Set X) : Closed R (span R D) :=
  fun s hs _ hx S hd hc ↦ hc s (fun n ↦ hs n S hd hc) hx

theorem mk_span [Nonempty X] (hr : AlmostDisjointRows R) {D : Set X} {μ : Cardinal}
    (hm : ℵ₀ ≤ μ) (he : μ ^ ℵ₀ = μ) (hd : #D ≤ μ) : #(span R D) ≤ μ := by
  let F (s : ℕ → X) := step R s ∪ D
  have hF (s) : #(F s) ≤ μ :=
    (mk_union_le _ _).trans (add_le_of_le hm
      ((le_aleph0_iff_set_countable.mpr (step_finite hr s).countable).trans hm) hd)
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨H, hx, hc, hs⟩ := CardinalFunctions.CountableSpread.exists_closed_under hm he F hF x
  have h : D ⊆ H := fun _ hy ↦ hs (fun _ ↦ x) (fun _ ↦ hx) (Or.inr hy)
  have h' : Closed R H := fun s h _ hy ↦ hs s h (.inl hy)
  exact (mk_le_mk_of_subset (show span R D ⊆ H from fun _ hu ↦ hu H h h')).trans hc

end TopologyByExample.PointCountable
