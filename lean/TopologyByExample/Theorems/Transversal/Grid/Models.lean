/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Grid.Tests
import all TopologyByExample.Theorems.Transversal.Tests
public import TopologyByExample.Theorems.Transversal.Basic
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.AlphaRowIdeals
import all TopologyByExample.Theorems.AlphaProperties

/-!
# From the grid tests to disjoint converging rows

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Transversal.Grid

open CardinalCharacteristics

variable {R I : Type} {X : Type*} [TopologicalSpace X] {x : X} {p : R × ℕ → X}
  {E : I → Set (R × ℕ)}

/-- An injectively labelled grid whose convergent sets are exactly those
meeting the tests finitely. -/
structure Models (x : X) (p : R × ℕ → X) (E : I → Set (R × ℕ)) : Prop where
  /-- No labels are repeated. -/
  injective : Injective p
  /-- All tests are necessary and together they suffice. -/
  iff_passes : ∀ A, Converges x (p '' A) ↔ Passes E A

/-- The rows of the grid in the order specified by `r`. -/
def matrix (p : R × ℕ → X) (r : ℕ ≃ R) (n : ℕ) : Set X := range fun m ↦ p (r n, m)

namespace Models

theorem rows_of_test (r : ℕ ≃ R) {P : Set (R × ℕ) → Prop} (hp : Injective p)
    (hc : ∀ A, Converges x (p '' A) ↔ P A) (hr : ∀ i, P (range (Prod.mk i))) :
    Rows x (matrix p r) := by
  intro i
  refine ⟨countable_range _, infinite_range_of_injective (fun _ _ e ↦
    congrArg Prod.snd (hp e)), ?_⟩
  change Converges x (range (p ∘ Prod.mk (r i)))
  rw [range_comp, hc]
  exact hr _

private theorem pass_rows (he : RowFinite E) (j : R) :
    Passes E (range (Prod.mk j)) := by
  intro i
  refine ((he i j).image (Prod.mk j)).subset ?_
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, hm, rfl⟩

theorem rows (h : Models x p E) (he : RowFinite E) (r : ℕ ≃ R) :
    Rows x (matrix p r) :=
  rows_of_test r h.injective h.iff_passes (pass_rows he)

omit [TopologicalSpace X] in
theorem disjoint_of_injective (hp : Injective p) (r : ℕ ≃ R) :
    Pairwise (Disjoint on matrix p r) := by
  intro n l hn
  apply disjoint_left.mpr
  rintro _ ⟨a, rfl⟩ ⟨b, hb⟩
  exact hn (r.injective (congrArg Prod.fst (hp hb.symm)))

theorem disjoint (h : Models x p E) (r : ℕ ≃ R) :
    Pairwise (Disjoint on matrix p r) :=
  disjoint_of_injective h.injective r

theorem preimage (h : Models x p E) {A : Set X} (ha : Converges x A) :
    Passes E (p ⁻¹' A) :=
  (h.iff_passes _).mp (ha.subset (image_preimage_subset _ _))

/-- Graphs successful after arbitrary thinning contradict the full dichotomy
when successful sets contain only finitely many tails. -/
theorem not_full (h : Models x p E) (he : RowFinite E) (r : ℕ ≃ R)
    (hw : ∀ M : R → Set ℕ, (∀ i, (M i).Infinite) →
      ∃ g, (∀ i, g i ∈ M i) ∧ Passes E (graph g univ))
    (hf : ∀ A, Passes E A → {i | (sectionAt A i)ᶜ.Finite}.Finite) :
    ¬FullAt x := by
  intro hh
  have hit : HasFull x (matrix p r) := by
    intro t ht hi
    let M (i : R) := {m | p (i, m) ∈ t (r.symm i)}
    have hi' (i) : (M i).Infinite := by
      intro fin
      refine hi (r.symm i) ((fin.image fun m ↦ p (i, m)).subset ?_)
      intro y hy
      obtain ⟨m, hm⟩ := ht _ hy
      rw [r.apply_symm_apply] at hm
      rw [← hm] at hy
      exact ⟨m, hy, hm⟩
    obtain ⟨g, hg, hp⟩ := hw M hi'
    refine ⟨_, (h.iff_passes _).mpr hp, fun n _ ↦ ⟨p (r n, g (r n)), ?_,
      mem_image_of_mem p (mem_image_of_mem _ (mem_univ _))⟩⟩
    simpa only [M, mem_ofPred_eq, r.symm_apply_apply] using hg (r n)
  obtain ⟨A, ha, hh'⟩ := hh _ (h.rows he r) (h.disjoint r) hit
  apply hh'
  refine ((hf _ (h.preimage ha)).preimage r.injective.injOn).subset ?_
  intro n hn
  have hfn : (matrix p r n \ A).Finite := hn
  have hin : Injective (fun m ↦ p (r n, m)) := fun _ _ e ↦ congrArg Prod.snd (h.injective e)
  exact (hfn.preimage hin.injOn).subset fun m hm ↦ ⟨mem_range_self m, hm⟩

/-- The grid argument works for any prescribed test for convergence
of sets in the image of the grid. One arbitrary choice per row must
admit a successful infinite restriction. -/
theorem not_partial_of_test (r : ℕ ≃ R) {P : Set (R × ℕ) → Prop} (hp : Injective p)
    (hc : ∀ A, Converges x (p '' A) ↔ P A)
    (hr : ∀ i, P (range (Prod.mk i)))
    (hw : ∀ g : R → ℕ, ∃ A, P A ∧ {i | (i, g i) ∈ A}.Infinite)
    (hf : ∀ A, P A → {i | (sectionAt A i).Infinite}.Finite) :
    ¬PartialAt x := by
  intro hh
  have hit : ∀ t : ℕ → Set X, (∀ i, t i ⊆ matrix p r i) → (∀ i, (t i).Infinite) →
      ∃ A, Converges x A ∧ Captures t A .four := by
    intro t ht hi
    have ex (i : R) : ∃ m, p (i, m) ∈ t (r.symm i) := by
      obtain ⟨y, hy⟩ := (hi (r.symm i)).nonempty
      obtain ⟨m, hm⟩ := ht _ hy
      rw [r.apply_symm_apply] at hm
      rw [← hm] at hy
      exact ⟨m, hy⟩
    choose g hg using ex
    obtain ⟨B, hb, hj⟩ := hw g
    refine ⟨_, (hc _).mpr hb, (hj.image r.symm.injective.injOn).mono ?_⟩
    rintro _ ⟨i, hi', rfl⟩
    exact ⟨_, hg i, mem_image_of_mem p hi'⟩
  obtain ⟨A, ha, hh'⟩ := hh _ (rows_of_test r hp hc hr) (disjoint_of_injective hp r) hit
  apply hh'
  have pre : P (p ⁻¹' A) := (hc _).mp (ha.subset (image_preimage_subset _ _))
  refine ((hf _ pre).preimage r.injective.injOn).subset ?_
  intro n hn
  change (sectionAt (p ⁻¹' A) (r n)).Infinite
  intro fin
  refine hn ((fin.image fun m ↦ p (r n, m)).subset ?_)
  rintro _ ⟨⟨m, rfl⟩, hm⟩
  exact ⟨m, hm, rfl⟩

/-- An obstruction on a grid becomes a failure of the partial dichotomy.
It suffices that every full graph have an infinite successful restriction. -/
theorem not_partial (h : Models x p E) (he : RowFinite E) (r : ℕ ≃ R)
    (hw : ∀ g, ∃ J, J.Infinite ∧ Passes E (graph g J))
    (hf : ∀ A, Passes E A → {i | (sectionAt A i).Infinite}.Finite) :
    ¬PartialAt x := by
  apply not_partial_of_test r h.injective h.iff_passes (pass_rows he) _ hf
  intro g
  obtain ⟨J, hj, hg⟩ := hw g
  exact ⟨graph g J, hg, hj.mono fun _ h ↦ mem_image_of_mem _ h⟩

end Models

end TopologyByExample.Alpha.Transversal.Grid
