/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CohenSymmetry.Statement

/-!
# Finite tests of the two-column principle

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CohenSymmetry

open TransitiveModel

variable {N : Set ZFSet.{u}} {A B V J I f X : ZFSet.{u}}

/-- The two labels used to represent a pair of columns. -/
def columns : ZFSet.{u} := {∅, {∅}}

/-- The labels belong to every transitive model. -/
theorem columns_mem [TransitiveModel N] : columns ∈ N :=
  insert_mem (empty_mem N) (singleton_mem (singleton_mem (empty_mem N)))

/-- There are countably many labels. -/
theorem columns_countable [TransitiveModel N] : IsCountableIn N columns := by
  refine hasInjectionIn_of_subset columns_mem ?_
  intro x hx
  rcases ZFSet.mem_pair.mp hx with rfl | rfl
  · exact ZFSet.omega_zero
  exact ZFSet.omega_succ ZFSet.omega_zero

/-- Select one column on each of two disjoint sets of inputs. -/
def choices (f A B : ZFSet.{u}) : Set (ZFSet.{u} × ZFSet.{u}) :=
  (fun x ↦ (apply f x, ∅)) '' {x | x ∈ A} ∪ (fun x ↦ (apply f x, {∅})) '' {x | x ∈ B}

/-- An injection from the reals into a set of rows sends disjoint finite
sets to a test in those rows. -/
theorem choices_test (hf : IsInjection V J f) (ha : A ⊆ V) (hb : B ⊆ V)
    (hfa : IsFiniteIn N A) (hfb : IsFiniteIn N B) (hd : ∀ x ∈ A, x ∉ B) :
    Test J columns (choices f A B) := by
  refine ⟨((IsFiniteIn.finite hfa).image _).union ((IsFiniteIn.finite hfb).image _), ?_, ?_⟩
  · rintro _ (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩)
    · exact ⟨apply_mem_codomain hf.1 (ha hx), ZFSet.mem_pair.mpr (.inl rfl)⟩
    exact ⟨apply_mem_codomain hf.1 (hb hx), ZFSet.mem_pair.mpr (.inr rfl)⟩
  rintro _ (⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩) _ (⟨y, hy, rfl⟩ | ⟨y, hy, rfl⟩) he
  · exact Prod.ext he rfl
  · obtain rfl := hf.apply_inj (ha hx) (hb hy) he
    exact (hd _ hx hy).elim
  · obtain rfl := hf.apply_inj (hb hx) (ha hy) he
    exact (hd _ hy hx).elim
  exact Prod.ext he rfl


/-- Independent rows realise the two-column conclusion by an injection. -/
theorem realises_of_independent (hf : IsInjection V J f) (hji : J ⊆ I)
    (h : ∀ T, Test J columns T → ∃ n ∈ ZFSet.omega, ∀ x ∈ T, Matrix X x.1 x.2 n) :
    RealisesIn N V I X f := by
  refine ⟨⟨?_, hf.1.2⟩, fun A _ B _ ha hb hfa hfb hd ↦ ?_⟩
  · intro z hz
    obtain ⟨x, hx, y, hy, rfl⟩ := ZFSet.mem_prod.mp (hf.1.1 hz)
    exact ZFSet.pair_mem_prod.mpr ⟨hx, hji hy⟩
  obtain ⟨n, hn, hn'⟩ := h _ (choices_test hf ha hb hfa hfb hd)
  refine ⟨n, hn, fun x hx i _ hi ↦ ?_, fun x hx i _ hi ↦ ?_⟩
  · rw [← apply_eq_of_mem (isFunction_of_isFunc hf.1) hi]
    exact hn' (apply f x, ∅) (.inl ⟨x, hx, rfl⟩)
  rw [← apply_eq_of_mem (isFunction_of_isFunc hf.1) hi]
  exact hn' (apply f x, {∅}) (.inr ⟨x, hx, rfl⟩)

end TopologyByExample.Forcing.CohenSymmetry
