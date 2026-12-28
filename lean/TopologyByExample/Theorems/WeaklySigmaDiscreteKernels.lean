/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import TopologyByExample.Theorems.SparseTwin062
import Mathlib.Tactic.TypeStar

/-!
# Discrete kernels from weakly σ-discrete covers

Use each layer to cover the part of the corresponding closed initial
segment the previous choices have missed.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Every weakly σ-discrete space is a D-space in the sense of van Douwen. -/
theorem WeaklySigmaDiscreteSpace.vanDouwen [WeaklySigmaDiscreteSpace X] : VanDouwenDSpace X := by
  intro N hn
  obtain ⟨D, hd, hc, he⟩ := out (X := X)
  let F (n : ℕ) := ⋃ i < n, D i
  let U (A : Set X) := ⋃ x ∈ A, N x
  have hopen (A) : IsOpen (U A) := isOpen_biUnion fun x _ ↦ (hn x).2
  have hmono : Monotone U := fun _ _ h ↦ biUnion_mono h fun _ _ ↦ Subset.rfl
  let S : ℕ → Set X := Nat.rec ∅ fun n A ↦ A ∪ (F (n + 1) \ U A)
  have step (n) : S (n + 1) = S n ∪ (F (n + 1) \ U (S n)) := rfl
  have hm : Monotone S := monotone_nat_of_le_succ fun _ ↦ subset_union_left
  have hcov (n) : F n ⊆ U (S n) := by
    cases n with
    | zero => exact iUnion₂_subset fun _ h ↦ (Nat.not_lt_zero _ h).elim
    | succ n =>
      intro x hx
      by_cases h : x ∈ U (S n)
      · exact hmono (hm (Nat.le_succ n)) h
      exact mem_iUnion₂.mpr ⟨x, Or.inr ⟨hx, h⟩, (hn x).1⟩
  have hcd (n) : IsClosed (S n) ∧ IsDiscrete (S n) := by
    induction n with
    | zero => exact ⟨isClosed_empty, subsingleton_empty.isDiscrete⟩
    | succ n ih =>
      have hs : F (n + 1) \ U (S n) ⊆ D n := by
        intro x hx
        have hi : x ∈ F n ∪ D n := by rw [← biUnion_lt_succ]; exact hx.1
        exact hi.resolve_left fun h ↦ hx.2 (hcov n h)
      have hcl := (hc (n + 1)).sdiff (hopen (S n))
      rw [step]
      exact ⟨ih.1.union hcl, ih.2.union ((hd n).mono hs) ih.1 hcl⟩
  let K := ⋃ n, S n
  have hall (x : X) : ∃ n, x ∈ U (S n) := by
    obtain ⟨n, hn⟩ := mem_iUnion.mp (he.symm.subset (mem_univ x))
    exact ⟨n + 1, hcov (n + 1) (mem_iUnion₂.mpr ⟨n, Nat.lt_succ_self _, hn⟩)⟩
  have hlocal (n) : U (S n) ∩ K ⊆ S n := by
    rintro x ⟨hx, hx'⟩
    obtain ⟨m, hm'⟩ := mem_iUnion.mp hx'
    induction m with
    | zero => exact False.elim hm'
    | succ m ih =>
      by_cases h : m < n
      · exact hm h hm'
      rw [step] at hm'
      exact ih (hm'.resolve_right fun h' ↦ h'.2 (hmono (hm (le_of_not_gt h)) hx))
  have hker : IsClosed K ∧ IsDiscrete K := by
    refine isClosed_and_discrete_iff.mpr fun x ↦ ?_
    obtain ⟨n, hn⟩ := hall x
    have hne := isClosed_and_discrete_iff.mp (hcd n) x
    rw [Filter.disjoint_principal_right] at hne ⊢
    exact Filter.mem_of_superset
      (Filter.inter_mem (mem_nhdsWithin_of_mem_nhds ((hopen _).mem_nhds hn)) hne)
      fun _ h hk ↦ h.2 (hlocal n ⟨h.1, hk⟩)
  refine ⟨K, hker.1, hker.2, eq_univ_of_forall fun x ↦ ?_⟩
  obtain ⟨n, hn⟩ := hall x
  exact hmono (subset_iUnion S n) hn

end TopologyByExample
