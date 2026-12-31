/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.RankedPSpaces.Tree
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2

/-!
# Two regular P-spaces from a ranked tree

Each side consists of singletons and the ranges of nodes of one parity.
On both sides a test asks whether the point is contained in a fixed singleton
or node range from either parity. Agreement on countably many tests defines
a basic clopen neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Cardinal Function

namespace TopologyByExample.OpenProblems.Resolved.RankedPSpaces

variable {F : Node → Set Node} {k l : ℕ}

/-- A singleton or the range of a node on a level of the specified parity. -/
structure Point (F : Node → Set Node) (k : ℕ) where
  /-- The subset of the common index set represented by this point. -/
  area : Set I
  good : (∃ i, area = {i}) ∨ ∃ p ∈ side F k, area = range p

/-- The isolated point supported on `{i}`. -/
def atom (F : Node → Set Node) (k : ℕ) (i : I) : Point F k := ⟨{i}, Or.inl ⟨i, rfl⟩⟩

theorem Point.ext {x y : Point F k} (h : x.area = y.area) : x = y := by
  cases x
  cases y
  congr

theorem Point.nonempty (x : Point F k) : x.area.Nonempty := by
  have := inhabited_I
  rcases x.good with ⟨i, he⟩ | ⟨p, -, he⟩
  · rw [he]
    exact singleton_nonempty i
  · rw [he]
    exact range_nonempty _

/-- A singleton or the range of a node of either parity, used as an inclusion test. -/
def Test (F : Node → Set Node) :=
  {A : Set I // (∃ i, A = {i}) ∨ ∃ n, ∃ p ∈ level F n, A = range p}

/-- The test for containment in the subset represented by `x`. -/
def Point.test (x : Point F k) : Test F :=
  ⟨x.area, x.good.imp_right fun ⟨p, ⟨n, hp, _⟩, h⟩ ↦ ⟨n, p, hp, h⟩⟩

theorem separate {x : Point F k} {y : Point F l} (hne : x.area ≠ y.area) :
    ∃ t : Test F, ¬ (x.area ⊆ t.val ↔ y.area ⊆ t.val) := by
  by_contra! h
  exact hne (Subset.antisymm ((h y.test).mpr Subset.rfl) ((h x.test).mp Subset.rfl))

/-- Points agreeing with `x` on every inclusion test in `S`. -/
def box (x : Point F k) (S : Set (Test F)) : Set (Point F k) :=
  {y | ∀ t ∈ S, y.area ⊆ t.val ↔ x.area ⊆ t.val}

theorem self_box (x : Point F k) (S : Set (Test F)) : x ∈ box x S := fun _ _ ↦ Iff.rfl

theorem box_rev {x y : Point F k} {S : Set (Test F)} (h : y ∈ box x S) : x ∈ box y S :=
  fun t ht ↦ (h t ht).symm

theorem box_sub {x y : Point F k} {S : Set (Test F)} (h : y ∈ box x S) :
    box y S ⊆ box x S :=
  fun _ hh t ht ↦ (hh t ht).trans (h t ht)

theorem box_anti {S T : Set (Test F)} {x : Point F k} (h : S ⊆ T) : box x T ⊆ box x S :=
  fun _ hh t ht ↦ hh t (h ht)

instance : TopologicalSpace (Point F k) where
  IsOpen U := ∀ x ∈ U, ∃ S : Set (Test F), S.Countable ∧ box x S ⊆ U
  isOpen_univ _ _ := ⟨∅, countable_empty, subset_univ _⟩
  isOpen_inter _ _ hu hv x hx := by
    obtain ⟨S, hs, hs'⟩ := hu x hx.1
    obtain ⟨T, ht, ht'⟩ := hv x hx.2
    exact ⟨S ∪ T, hs.union ht, subset_inter ((box_anti subset_union_left).trans hs')
      ((box_anti subset_union_right).trans ht')⟩
  isOpen_sUnion _ hu x hx := by
    obtain ⟨U, hU, hx⟩ := mem_sUnion.mp hx
    obtain ⟨S, hs, hs'⟩ := hu U hU x hx
    exact ⟨S, hs, hs'.trans (subset_sUnion_of_mem hU)⟩

theorem basis {U : Set (Point F k)} (hu : IsOpen U) {x : Point F k} (hx : x ∈ U) :
    ∃ S : Set (Test F), S.Countable ∧ box x S ⊆ U := hu x hx

theorem box_open (x : Point F k) {S : Set (Test F)} (hs : S.Countable) : IsOpen (box x S) :=
  fun _ hy ↦ ⟨S, hs, box_sub hy⟩

theorem box_closed (x : Point F k) {S : Set (Test F)} (hs : S.Countable) : IsClosed (box x S) :=
  ⟨fun _ hy ↦ ⟨S, hs, fun _ hz hh ↦ hy (box_sub hh (box_rev hz))⟩⟩

instance : RegularSpace (Point F k) := by
  apply RegularSpace.of_exists_mem_nhds_isClosed_subset
  intro x U hu
  obtain ⟨V, hv, hv', hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨S, hs, hs'⟩ := basis hv' hx
  exact ⟨box x S, (box_open x hs).mem_nhds (self_box _ _), box_closed _ hs, hs'.trans hv⟩

instance : T1Space (Point F k) := by
  refine ⟨fun x ↦ ⟨?_⟩⟩
  intro y hy
  obtain ⟨t, ht⟩ := separate (show x.area ≠ y.area from fun h ↦ hy (Point.ext h).symm)
  refine ⟨{t}, countable_singleton _, fun z hz he ↦ ?_⟩
  have : z = x := he
  subst z
  exact ht (hz t rfl)

theorem isP (F : Node → Set Node) (k : ℕ) : IsPSpace (Point F k) := by
  intro U hu x hx
  choose S hs hs' using fun n ↦ basis (hu n) (mem_iInter.mp hx n)
  exact ⟨⋃ n, S n, countable_iUnion hs, subset_iInter fun n ↦
    (box_anti (subset_iUnion S n)).trans (hs' n)⟩

theorem atom_open (F : Node → Set Node) (k : ℕ) (i : I) : IsOpen ({atom F k i} : Set _) := by
  let x := atom F k i
  rintro y (rfl : y = atom F k i)
  refine ⟨{x.test}, countable_singleton _, fun z hz ↦ Point.ext ?_⟩
  have h : z.area ⊆ {i} := (hz x.test rfl).mpr Subset.rfl
  obtain ⟨j, hj⟩ := z.nonempty
  exact Subset.antisymm h (singleton_subset_iff.mpr ((show j = i from h hj) ▸ hj))

end TopologyByExample.OpenProblems.Resolved.RankedPSpaces
