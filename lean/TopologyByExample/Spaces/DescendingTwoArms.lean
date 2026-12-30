/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Real.Cardinality
public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.SeparationMore

/-!
# Two descending arms with a common top

Each nonempty closed set contains an entire uncountable level of an
arm, making pseudonormality automatic. The common top prevents the
two closed arms from being separated.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set TopologicalSpace

namespace TopologyByExample.DescendingTwoArms

/-- Each arm has countably many levels, each a copy of the real numbers. -/
inductive Space
  | top
  | node (b : Bool) (n : ℕ) (r : ℝ)

open Space

/-- The principal upper set. Smaller level indices are higher up the arm. -/
def cone : Space → Set Space
  | top => {top}
  | node b n r => {x | x = top ∨ x = node b n r ∨ ∃ m < n, ∃ s, x = node b m s}

private theorem self_mem (x : Space) : x ∈ cone x := by cases x <;> simp [cone]

private theorem nested {x y : Space} (hy : y ∈ cone x) : cone y ⊆ cone x := by
  cases x with
  | top =>
    obtain rfl : y = top := hy
    exact Subset.rfl
  | node b n r =>
    rcases hy with rfl | rfl | ⟨m, hm, s, rfl⟩
    · exact singleton_subset_iff.mpr (Or.inl rfl)
    · exact Subset.rfl
    rintro z (h | h | ⟨k, hk, t, ht⟩)
    · exact Or.inl h
    · exact Or.inr (Or.inr ⟨m, hm, s, h⟩)
    · exact Or.inr (Or.inr ⟨k, hk.trans hm, t, ht⟩)

/-- The upper set topology. -/
instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, cone x ⊆ U
  isOpen_univ _ _ := subset_univ _
  isOpen_inter _ _ h k x hx := subset_inter (h x hx.1) (k x hx.2)
  isOpen_sUnion _ h x hx := by
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hx
    exact (h _ hU x hu).trans (subset_sUnion_of_mem hU)

/-- Both arms are inhabited. -/
theorem nontrivial : Nontrivial Space :=
  ⟨node false 0 0, node true 0 0, by simp⟩

private theorem cone_open (x : Space) : IsOpen (cone x) := fun _ hy ↦ nested hy

private theorem cone_compact (x : Space) : IsCompact (cone x) := by
  refine isCompact_iff_finite_subcover.mpr fun U ho hc ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (self_mem x))
  exact ⟨{i}, fun _ hy ↦ mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self i, ho i x hi hy⟩⟩

/-- The cones of one descending sequence on each arm cover the space. -/
theorem sigmaCompact : SigmaCompactSpace Space := by
  refine SigmaCompactSpace_iff_exists_compact_covering.mpr
    ⟨fun n ↦ cone (node false n 0) ∪ cone (node true n 0),
      fun n ↦ (cone_compact _).union (cone_compact _), eq_univ_of_forall ?_⟩
  intro x
  cases x with
  | top => exact mem_iUnion.mpr ⟨0, Or.inl (Or.inl rfl)⟩
  | node b n r =>
    have h : node b n r ∈ cone (node b (n + 1) 0) :=
      Or.inr (Or.inr ⟨n, Nat.lt_succ_self _, r, rfl⟩)
    apply mem_iUnion.mpr
    refine ⟨n + 1, ?_⟩
    cases b
    · exact Or.inl h
    · exact Or.inr h

private def level : Space → ℕ
  | top => 0
  | node _ n _ => n + 1

/-- Each level is discrete, since the cone of a point meets its level only there. -/
theorem sigmaDiscrete : SigmaDiscreteSpace Space := by
  refine ⟨fun n ↦ {x | level x = n}, eq_univ_of_forall (fun x ↦
    mem_iUnion.mpr ⟨level x, rfl⟩), fun n ↦ ?_⟩
  refine isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨cone x, cone_open _, Subset.antisymm ?_ (singleton_subset_iff.mpr ⟨self_mem _, hx⟩)⟩
  rintro y ⟨hy, h⟩
  have he : level y = level x := (show level y = n from h).trans (Eq.symm hx)
  cases x with
  | top => exact hy
  | node b m r =>
    rcases hy with rfl | rfl | ⟨k, hk, t, rfl⟩
    · simp [level] at he
    · exact rfl
    · exact (hk.ne (Nat.succ.inj he)).elim

private theorem whole_level (x : Space) :
    ∃ b n, ∀ r, x ∈ cone (node b n r) := by
  cases x with
  | top => exact ⟨false, 0, fun _ ↦ Or.inl rfl⟩
  | node b n r =>
    exact ⟨b, n + 1, fun _ ↦ Or.inr (Or.inr ⟨n, Nat.lt_succ_self _, r, rfl⟩)⟩

/-- Every countable closed set is empty. -/
theorem pseudonormal : PseudonormalSpace Space := by
  constructor
  intro S T hc hs _ _
  have he : S = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    obtain ⟨b, n, h⟩ := whole_level x
    have hi : Function.Injective (node b n) := fun _ _ e ↦ (Space.node.inj e).2.2
    apply not_countable_univ (α := ℝ)
    exact (hc.preimage hi).mono fun r _ ↦ Classical.byContradiction fun hn ↦
      hs.isOpen_compl _ hn (h r) hx
  exact ⟨∅, univ, isOpen_empty, isOpen_univ, he.subset, subset_univ _, by simp⟩

private def arm (b : Bool) : Set Space := {x | ∃ n r, x = node b n r}

private theorem closed_arm (b : Bool) : IsClosed (arm b) := by
  apply isOpen_compl_iff.mp
  rintro x hx y hy ⟨k, t, rfl⟩
  cases x with
  | top => cases hy
  | node a n r =>
    rcases hy with h | h | ⟨m, _, s, h⟩
    · cases h
    · cases h
      exact hx ⟨k, t, rfl⟩
    · cases h
      exact hx ⟨n, r, rfl⟩

/-- The two disjoint closed arms cannot be separated at the common top. -/
theorem not_normal : ¬NormalSpace Space := by
  intro h
  have hd : Disjoint (arm false) (arm true) := by
    rw [disjoint_left]
    rintro _ ⟨n, x, rfl⟩ ⟨m, y, h⟩
    cases h
  obtain ⟨U, V, hu, hv, hs, ht, he⟩ := normal_separation (closed_arm _) (closed_arm _) hd
  have hx : node false 0 0 ∈ U := hs ⟨0, 0, rfl⟩
  have hy : node true 0 0 ∈ V := ht ⟨0, 0, rfl⟩
  exact disjoint_left.mp he (hu _ hx (Or.inl rfl)) (hv _ hy (Or.inl rfl))

end TopologyByExample.DescendingTwoArms
