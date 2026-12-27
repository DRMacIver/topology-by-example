/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HlcDimension.Sequence
import Mathlib.Order.Lattice.Nat
import Mathlib.Tactic.TypeStar

/-!
# Separating countable closed sets

Cover the complement of a countable closed set by a sequence of closed
neighborhoods. Enlarge the nth point to an open side missing the first n
closed neighborhoods as well as the chosen test neighborhood. Thus the
enlargements are locally finite away from the countable set, and their
union still has countable frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HlcDimension

open TopologicalSpace
open scoped Function
open Filter

variable {X : Type*} [TopologicalSpace X] {A B : Set X} {𝓑 : Set (Set X)}

/-- Separating a point on the open side. -/
theorem Separated.neighborhood (ha : Separated A) {x : X} (hx : x ∉ A) :
    ∃ U, OpenSide U ∧ x ∈ U ∧ Disjoint U A := by
  obtain ⟨V, hv, hav, hxv⟩ := ha x hx
  exact ⟨_, hv.exterior, hxv, disjoint_left.mpr fun _ h h' ↦ h (subset_closure (hav h'))⟩

/-- The initial finite union of a sequence of separated sets is separated. -/
theorem separated_finite {U : ℕ → Set X} (h : ∀ i, Separated (U i)) (n : ℕ) :
    Separated (⋃ i < n, U i) := by
  induction n with
  | zero => simpa using (Separated.empty (X := X))
  | succ n ih =>
    rw [biUnion_lt_succ]
    exact ih.union (h n)

private theorem openSide_finite {U : ℕ → Set X} (h : ∀ i, OpenSide (U i)) (n : ℕ) :
    OpenSide (⋃ i < n, U i) := by
  induction n with
  | zero => simpa using (OpenSide.empty (X := X))
  | succ n ih =>
    rw [biUnion_lt_succ]
    exact ih.union (h n)

private theorem countable_frontier {V B : ℕ → Set X}
    (ha : A.Countable) (hv : ∀ i, OpenSide (V i))
    (hc : ∀ x ∉ A, ∃ i, x ∈ interior (B i))
    (hd : ∀ n i, i < n → Disjoint (V n) (B i)) : OpenSide (⋃ n, V n) := by
  let U (i : ℕ) := ⋃ n < i + 1, V n
  have hf (i : ℕ) : OpenSide (U i) := openSide_finite hv _
  refine ⟨isOpen_iUnion fun i ↦ (hv i).1,
    (ha.union (countable_iUnion fun i ↦ (hf i).2)).mono ?_⟩
  intro x hx
  by_cases hxa : x ∈ A
  · exact Or.inl hxa
  obtain ⟨i, hi⟩ := hc x hxa
  have hs : (⋃ n, V n) ⊆ U i ∪ (interior (B i))ᶜ := by
    intro y hy
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    rcases le_or_gt n i with e | e
    · exact Or.inl (mem_iUnion₂.mpr ⟨n, Nat.lt_succ_of_le e, hn⟩)
    · exact Or.inr fun hz ↦ disjoint_left.mp (hd n i e) hn (interior_subset hz)
  have h := closure_mono hs hx.1
  rw [closure_union, isOpen_interior.isClosed_compl.closure_eq] at h
  refine Or.inr (mem_iUnion.mpr ⟨i, h.resolve_right (fun hz ↦ hz hi), ?_⟩)
  exact fun hm ↦ hx.2 (interior_mono (iUnion_subset fun n ↦
    iUnion_subset fun _ ↦ subset_iUnion V n) hm)

variable [SecondCountableTopology X]

/-- Countable closed sets can be separated from exterior points. -/
theorem SeparatorBasis.countable (h : SeparatorBasis 𝓑) (ha : A.Countable)
    (hc : IsClosed A) : Separated A := by
  rcases A.eq_empty_or_nonempty with rfl | hne
  · exact .empty
  obtain ⟨d, hd⟩ := ha.exists_eq_range hne
  intro x hx
  obtain ⟨K, hk, hxk, hka⟩ := h.small x Aᶜ hc.isOpen_compl hx
  obtain ⟨B, hb, hcov⟩ := h.sequence ⟨x, show x ∈ Aᶜ from hx⟩ hc.isOpen_compl Subset.rfl
  have hdn (n : ℕ) : d n ∈ A := hd.symm ▸ mem_range_self _
  have hside (n : ℕ) :
      ∃ V, OpenSide V ∧ d n ∈ V ∧ Disjoint V (K ∪ ⋃ i < n, B i) := by
    apply ((h.separated hk).union (separated_finite (fun i ↦ h.separated (hb i).1) n)).neighborhood
    rintro (he | he)
    · exact hka he (hdn n)
    · obtain ⟨i, _, hi⟩ := mem_iUnion₂.mp he
      exact (hb i).2 hi (hdn n)
  choose V hv hm he using hside
  have hvk : (⋃ n, V n) ⊆ (interior K)ᶜ := by
    intro y hy hy'
    obtain ⟨n, hn⟩ := mem_iUnion.mp hy
    exact disjoint_left.mp (he n) hn (Or.inl (interior_subset hy'))
  refine ⟨_, countable_frontier ha hv hcov ?_, ?_, ?_⟩
  · exact fun n i hi ↦ disjoint_left.mpr fun _ h1 h2 ↦
      disjoint_left.mp (he n) h1 (Or.inr (mem_iUnion₂.mpr ⟨i, hi, h2⟩))
  · rw [hd]
    exact range_subset_iff.mpr fun n ↦ mem_iUnion.mpr ⟨n, hm n⟩
  · exact fun hz ↦ (closure_minimal hvk isOpen_interior.isClosed_compl hz) hxk

/-- Enlarge a side around its countable boundary to separate its closure. -/
theorem SeparatorBasis.separated_closure (h : SeparatorBasis 𝓑) (ha : OpenSide A) :
    Separated (closure A) := by
  intro x hx
  obtain ⟨V, hv, hs, hxv⟩ := h.countable ha.2 isClosed_frontier x fun hz ↦ hx hz.1
  refine ⟨A ∪ V, ha.union hv, ?_, ?_⟩
  · intro y hy
    by_cases hm : y ∈ A
    · exact Or.inl hm
    · exact Or.inr (hs ⟨hy, fun h' ↦ hm (interior_subset h')⟩)
  · rw [closure_union]
    exact fun hz ↦ hz.elim hx hxv

end TopologyByExample.HlcDimension
