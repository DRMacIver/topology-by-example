/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.W.Cardinal
public import Mathlib.SetTheory.Cardinal.Continuum
public import Mathlib.Topology.Compactness.CountablyCompact

/-!
# Countably compact sets of cardinality at most the continuum

Every countable subset of a countably compact set lies in a countably compact subset with at most
`𝔠` points. The subset is generated from the countable set by a choice of cluster points of
sequences, and its points are coded by well-founded trees with countable branching.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology Cardinal

namespace TopologyByExample

universe u

/-- The branching of the trees that code the generated points. -/
private def arity : Option ℕ → Type
  | none => ℕ
  | some _ => Empty

/-- There are at most `𝔠` trees. -/
private theorem mk_tree_le : #(WType arity) ≤ 𝔠 := by
  apply WType.cardinalMk_le_of_le
  refine (Cardinal.sum_le_sum _ (fun _ : Option ℕ ↦ 𝔠) ?_).trans ?_
  · intro i
    cases i with
    | none => exact (show 𝔠 ^ #ℕ ≤ 𝔠 by rw [mk_nat, continuum_power_aleph0])
    | some n => simpa [arity] using one_le_aleph0.trans aleph0_le_continuum
  · simp only [Cardinal.sum_const, lift_id]
    exact (mul_le_mul' mk_le_aleph0 le_rfl).trans_eq aleph0_mul_continuum

/-- The points coded by the trees. -/
private def eval {X : Type u} (e : ℕ → X) (c : (ℕ → X) → X) : WType arity → X
  | ⟨some n, _⟩ => e n
  | ⟨none, t⟩ => c fun n ↦ eval e c (t n)

/-- Every countable subset of a countably compact set lies in a countably compact subset with at
most `𝔠` points. -/
theorem exists_isCountablyCompact_mk_le {X : Type u} [TopologicalSpace X] {A C : Set X}
    (hA : IsCountablyCompact A) (hC : C.Countable) (hCA : C ⊆ A) :
    ∃ B, C ⊆ B ∧ B ⊆ A ∧ IsCountablyCompact B ∧ #B ≤ 𝔠 := by
  classical
  obtain rfl | hne := C.eq_empty_or_nonempty
  · exact ⟨∅, Subset.rfl, empty_subset _, isCompact_empty.isCountablyCompact, by simp⟩
  obtain ⟨e, rfl⟩ := hC.exists_eq_range hne
  have hA' (u : ℕ → X) : ∃ x, (∀ n, u n ∈ A) → x ∈ A ∧ MapClusterPt x atTop u := by
    by_cases h : ∀ n, u n ∈ A
    · obtain ⟨x, hx, hu⟩ := isCountablyCompact_iff_seq_clusterPt.1 hA u (.of_forall h)
      exact ⟨x, fun _ ↦ ⟨hx, hu⟩⟩
    · exact ⟨e 0, fun h' ↦ absurd h' h⟩
  choose c hc using hA'
  have hsub (t : WType arity) : eval e c t ∈ A := by
    induction t with
    | mk i t ih =>
      cases i with
      | none => exact (hc _ ih).1
      | some n => exact hCA (mem_range_self n)
  have hsize : #(range (eval e c)) ≤ 𝔠 := by
    simpa using (mk_range_le_lift (f := eval e c)).trans (lift_le.mpr mk_tree_le)
  refine ⟨range (eval e c), ?_, range_subset_iff.2 hsub, ?_, hsize⟩
  · rintro _ ⟨n, rfl⟩
    exact ⟨⟨some n, Empty.elim⟩, rfl⟩
  refine IsCountablyCompact.of_seq_clusterPt fun u hu ↦ ?_
  obtain ⟨t₀, -⟩ : ∃ t, eval e c t = e 0 := ⟨⟨some 0, Empty.elim⟩, rfl⟩
  have ht (n : ℕ) : ∃ t, u n ∈ range (eval e c) → eval e c t = u n := by
    by_cases h : u n ∈ range (eval e c)
    · exact ⟨h.choose, fun _ ↦ h.choose_spec⟩
    · exact ⟨t₀, fun h' ↦ absurd h' h⟩
  choose t ht using ht
  refine ⟨eval e c ⟨none, t⟩, mem_range_self _, ?_⟩
  have h1 := (hc _ fun n ↦ hsub (t n)).2
  have h2 : (fun n ↦ eval e c (t n)) =ᶠ[atTop] u := hu.mono fun n hn ↦ ht n hn
  rwa [MapClusterPt, map_congr h2] at h1

end TopologyByExample
