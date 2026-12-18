/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
import Mathlib.Tactic.TypeStar
import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Traces of finite covers and closed discrete subspaces

A finite-dimensional separable space cannot contain a closed discrete subspace
of size continuum. The cover is built by diagonalising against traces of all
potential shrinkings on one fixed countable dense set.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov (@ep599).
-/

public section

open Set TopologicalSpace Cardinal

namespace TopologyByExample

/-- A diagonal obstruction to a finite bound on the multiplicity of open shrinkings. -/
theorem not_finiteDimensional_of_separable_closedDiscreteContinuum
    {X : Type*} [TopologicalSpace X] [SeparableSpace X]
    (hs : ∃ s : Set X, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s) :
    ¬ FiniteDimensionalSpace X := by
  classical
  obtain ⟨D, hc, hd, hsize⟩ := hs
  obtain ⟨Q, hq, dense⟩ := exists_countable_dense X
  have : Countable Q := hq
  rintro ⟨n, hn⟩
  let I := Fin (n + 2)
  -- Each point of Q must miss some member of any shrinking of order at most n + 1.
  have hle : #(Set (Q × I)) ≤ 𝔠 := by
    rw [mk_set, ← two_power_aleph0]
    exact power_le_power_left two_ne_zero mk_le_aleph0
  obtain ⟨e⟩ := (Cardinal.le_def _ _).mp (hle.trans hsize)
  let T (r : Set (Q × I)) (i : I) : Set X :=
    Subtype.val '' {q : Q | (q, i) ∈ r}
  have pick (r : Set (Q × I)) : ∃ i : I,
      Q ⊆ ⋃ j, T r j → (e r).val ∈ closure (T r i) := by
    by_cases hr : Q ⊆ ⋃ j, T r j
    · have h : (e r).val ∈ ⋃ i, closure (T r i) :=
        closure_minimal (hr.trans (iUnion_mono fun i ↦ subset_closure))
          (isClosed_iUnion_of_finite fun _ ↦ isClosed_closure) (dense _)
      obtain ⟨i, hi⟩ := mem_iUnion.mp h
      exact ⟨i, fun _ ↦ hi⟩
    · exact ⟨⟨0, by omega⟩, fun h ↦ (hr h).elim⟩
  choose label hlabel using pick
  let omitSet (i : I) := {x : X | ∃ r, (e r).val = x ∧ label r ≠ i}
  let U (i : I) := (omitSet i)ᶜ
  have ho (i) : IsOpen (U i) := by
    refine (isClosed_of_subset_discrete_closed (s := omitSet i) ?_ hd hc).isOpen_compl
    rintro _ ⟨r, rfl, _⟩
    exact (e r).property
  have hu : (⋃ i, U i) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : ∃ r, (e r).val = x
    · obtain ⟨r, rfl⟩ := hx
      refine mem_iUnion.mpr ⟨label r, ?_⟩
      rintro ⟨s, he, hne⟩
      exact hne (congrArg label (e.injective (Subtype.ext he)))
    · refine mem_iUnion.mpr ⟨⟨0, by omega⟩, ?_⟩
      rintro ⟨r, he, _⟩
      exact hx ⟨r, he⟩
  obtain ⟨V, hv, hsub, hcov, hord⟩ := hn _ U ho hu
  let r : Set (Q × I) := {p | p.1.val ∉ V p.2}
  have hr : Q ⊆ ⋃ j, T r j := by
    intro q hq'
    by_contra h
    have hall : {i : Fin (n + 2) | q ∈ V i} = Set.univ := by
      apply eq_univ_of_forall
      intro i
      by_contra hi
      exact h (mem_iUnion.mpr ⟨i, ⟨⟨q, hq'⟩, hi, rfl⟩⟩)
    have hh := hord q
    rw [hall, ncard_univ, Nat.card_fin] at hh
    omega
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (e r).val)
  have he : label r = j := by
    by_contra h
    exact hsub j hj ⟨r, rfl, h⟩
  have hcl := hlabel r hr
  rw [he] at hcl
  exact closure_minimal (show T r j ⊆ (V j)ᶜ by
    rintro _ ⟨q, h, rfl⟩
    exact h) (hv j).isClosed_compl hcl hj

end TopologyByExample
