/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Connected.TotallyDisconnected
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# A tree topology with prescribed local cardinal bounds

A node is a finite list. Adding an entry at the front moves to a child.
A basic neighbourhood keeps the node and all descendants except those in
branches beginning with a prescribed small set of children. The bound on the
size of this exceptional set may vary from node to node.

Each basic neighbourhood is clopen. From another node, at most one child
can lead toward the centre of the neighbourhood. Removing that branch suffices
to stay in the complement.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Cardinal Topology TopologicalSpace

namespace TopologyByExample.Spaces.Branch

variable {I : Type}

/-- Nodes of the tree with local bounds given by k. -/
def X (_k : List I → Cardinal.{0}) := List I

variable (k : List I → Cardinal.{0})

/-- Regard a list as a point. -/
abbrev pt (l : List I) : X k := l

/-- Read the list underlying a point. -/
abbrev val (x : X k) : List I := x

/-- The subtree rooted at x with branches in S deleted. -/
def basic (x : X k) (S : Set I) : Set (X k) :=
  {y | y = x ∨ ∃ i ∉ S, (i :: val k x) <:+ val k y}

/-- The centre is kept regardless of the deleted branches. -/
theorem mem_basic (x : X k) (S : Set I) : x ∈ basic k x S := Or.inl rfl

/-- Every point of a basic set extends its centre. -/
theorem basic_suffix {x y : X k} {S : Set I} (hy : y ∈ basic k x S) :
    val k x <:+ val k y := by
  rcases hy with rfl | ⟨i, _, hi⟩
  · exact List.suffix_refl _
  exact (List.suffix_cons i _).trans hi

/-- Deleting more branches produces a smaller set. -/
theorem basic_anti (x : X k) {S T : Set I} (h : S ⊆ T) : basic k x T ⊆ basic k x S := by
  rintro y (rfl | ⟨i, hi, hs⟩)
  · exact mem_basic _ _ _
  exact Or.inr ⟨i, fun h' ↦ hi (h h'), hs⟩

variable [Fact (∀ x, ℵ₀ < k x)]

/-- The local deletion bound is uncountable. -/
theorem bound (x : X k) : ℵ₀ < k (val k x) :=
  (Fact.out : ∀ t, ℵ₀ < k t) _

/-- The whole subtree is always an allowed neighbourhood. -/
theorem empty_lt (x : X k) : #(∅ : Set I) < k (val k x) := by
  simpa using aleph0_pos.trans (bound k x)

instance : TopologicalSpace (X k) where
  IsOpen U := ∀ x ∈ U, ∃ S : Set I, #S < k (val k x) ∧ basic k x S ⊆ U
  isOpen_univ := fun x _ ↦ ⟨∅, empty_lt k x, subset_univ _⟩
  isOpen_inter U V hU hV := by
    rintro x ⟨hx, hy⟩
    obtain ⟨S, hs, hS⟩ := hU x hx
    obtain ⟨T, ht, hT⟩ := hV x hy
    refine ⟨S ∪ T, (mk_union_le _ _).trans_lt (add_lt_of_lt (bound k x).le hs ht), ?_⟩
    exact subset_inter ((basic_anti k x subset_union_left).trans hS)
      ((basic_anti k x subset_union_right).trans hT)
  isOpen_sUnion F hF := by
    rintro x ⟨U, hu, hx⟩
    obtain ⟨S, hs, hS⟩ := hF U hu x hx
    exact ⟨S, hs, hS.trans (subset_sUnion_of_mem hu)⟩

/-- Away from the centre a basic open set contains whole subtrees. -/
theorem basic_open (x : X k) (S : Set I) (hS : #S < k (val k x)) :
    IsOpen (basic k x S) := by
  rintro y (rfl | ⟨i, hi, hiy⟩)
  · exact ⟨S, hS, Subset.rfl⟩
  exact ⟨∅, empty_lt k y, fun z hz ↦ Or.inr ⟨i, hi, hiy.trans (basic_suffix k hz)⟩⟩

/-- From y at most one child leads toward x. -/
private theorem toward_lt (y x : X k) :
    #{i | (i :: val k y) <:+ val k x} < k (val k y) := by
  refine lt_of_le_of_lt (mk_le_one_iff_set_subsingleton.mpr ?_)
    (one_lt_aleph0.trans (bound k y))
  intro i hi j hj
  have he := List.suffix_of_suffix_length_le hi hj (by simp)
  exact (List.cons.inj (he.eq_of_length (by simp))).1

/-- A pruned subtree is closed even for arbitrarily many deleted branches. -/
theorem basic_closed (x : X k) (S : Set I) : IsClosed (basic k x S) := by
  rw [← isOpen_compl_iff]
  intro y hy
  refine ⟨_, toward_lt k y x, ?_⟩
  rintro z (rfl | ⟨i, hi, hiz⟩)
  · exact hy
  intro hz
  have hxz := basic_suffix k hz
  have hyz := (List.suffix_cons i _).trans hiz
  have hle : (val k x).length ≤ (val k y).length := by
    by_contra! h
    exact hi (List.suffix_of_suffix_length_le hiz hxz h)
  have hxy := List.suffix_of_suffix_length_le hxz hyz hle
  apply hy
  rcases hle.eq_or_lt with he | he
  · exact Or.inl (hxy.eq_of_length he).symm
  rcases hz with rfl | ⟨j, hj, hjz⟩
  · exact (he.not_ge hyz.length_le).elim
  exact Or.inr ⟨j, hj, List.suffix_of_suffix_length_le hjz hyz he⟩

/-- Every permitted deletion gives a clopen set. -/
theorem basic_clopen (x : X k) (S : Set I) (hS : #S < k (val k x)) :
    IsClopen (basic k x S) :=
  ⟨basic_closed k x S, basic_open k x S hS⟩

/-- Neighbourhoods are exactly the sets containing a basic neighbourhood. -/
theorem nhds (x : X k) (U : Set (X k)) :
    U ∈ 𝓝 x ↔ ∃ S : Set I, #S < k (val k x) ∧ basic k x S ⊆ U := by
  constructor
  · intro h
    obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp h
    obtain ⟨S, hs, hS⟩ := ho x hx
    exact ⟨S, hs, hS.trans hv⟩
  rintro ⟨S, hs, hS⟩
  exact Filter.mem_of_superset ((basic_open k x S hs).mem_nhds (mem_basic _ _ _)) hS

instance : T1Space (X k) where
  t1 x := by
    rw [← isOpen_compl_iff]
    intro y hy
    refine ⟨_, toward_lt k y x, ?_⟩
    rintro z (rfl | ⟨i, hi, hiz⟩)
    · exact hy
    rintro (rfl : z = x)
    exact hi hiz

instance : ZeroDimensionalSpace (X k) := by
  apply ZeroDimensionalSpace.of_hasBasis
  exact fun x ↦ ⟨Set I, fun S ↦ #S < k (val k x), basic k x, basic_clopen k x,
    ⟨fun {U} ↦ nhds k x U⟩⟩

/-- The clopen basis separates every pair of distinct nodes. -/
theorem totallySeparated : TotallySeparatedSpace (X k) := inferInstance

end TopologyByExample.Spaces.Branch
