/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Hyperplane.Restrictions
public import Mathlib.Topology.Instances.Nat

/-!
# Placing disjoint finite sets in blocks of coordinates

Fix an enumeration of a countable set of labels. For every sequence
assigned to one of those labels we require arbitrarily long strings
of its terms to be represented on a single finite block of positions.
The requests are countable. At each step one may discard an initial
segment to avoid all previously used positions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set

namespace TopologyByExample.Banach.Hyperplane

variable {I : Type*} {A : Assignment I}

/-- One request is fulfilled by putting all positions representing
k consecutive terms on the same finite block. -/
def Captures (m : ℕ → I) (q : ℕ → Finset ℕ) (L : Series I) (k : ℕ) : Prop :=
  ∃ N F, ∀ (i : Fin k) (j : ℕ), m j ∈ L.val (N + i.val) → j ∈ F ∧ q j = F

/-- A fresh block suffices to fulfill any one request. -/
theorem exists_fresh_block {m : ℕ → I} (hm : Function.Injective m)
    (L : Series I) (k : ℕ) (s : Finset ℕ) :
    ∃ (F : Finset ℕ) (N : ℕ), Disjoint F s ∧
      ∀ (i : Fin k) (j : ℕ), m j ∈ L.val (N + i.val) → j ∈ F := by
  classical
  have h (j) : {n | m j ∈ L.val n}.Finite := by
    apply Set.Subsingleton.finite
    intro n hn l hl
    exact by_contra fun hne ↦ Finset.disjoint_left.mp (L.property hne) hn hl
  obtain ⟨b, hb⟩ := (s.finite_toSet.biUnion fun j _ ↦ h j).bddAbove
  let N := b + 1
  let T := ⋃ i : Fin k, m ⁻¹' (L.val (N + i.val) : Set I)
  have ht : T.Finite :=
    finite_iUnion fun i ↦ (L.val _).finite_toSet.preimage hm.injOn
  refine ⟨ht.toFinset, N, Finset.disjoint_left.mpr ?_, fun i j hj ↦
    ht.mem_toFinset.mpr (mem_iUnion.mpr ⟨i, hj⟩)⟩
  intro j hj hs
  obtain ⟨i, hi⟩ := mem_iUnion.mp (ht.mem_toFinset.mp hj)
  have he : N + i.val ≤ b := hb (mem_iUnion₂.mpr ⟨j, hs, hi⟩)
  exact (Nat.lt_succ_self b).not_ge ((Nat.le_add_right N _).trans he)

/-- Fulfill countably many requests by disjoint choices. -/
theorem exists_capturing_blocks {m : ℕ → I} (hm : Function.Injective m)
    (r : ℕ → Series I × ℕ) :
    ∃ q : ℕ → Finset ℕ, (∀ j, j ∈ q j) ∧ ∀ n, Captures m q (r n).1 (r n).2 := by
  classical
  choose block first hd hmem using fun n ↦ exists_fresh_block hm (r n).1 (r n).2
  let used : ℕ → Finset ℕ := Nat.rec ∅ fun n s ↦ s ∪ block n s
  let F (n) := block n (used n)
  have hmono : Monotone used := monotone_nat_of_le_succ fun _ ↦ Finset.subset_union_left
  have hdis (i j : ℕ) (hij : i < j) : Disjoint (F i) (F j) :=
    (hd j (used j)).symm.mono_left
      ((show F i ⊆ used (i + 1) from Finset.subset_union_right).trans (hmono hij))
  have hpair : Pairwise fun i j ↦ Disjoint (F i) (F j) :=
    fun {i j} h ↦ h.lt_or_gt.elim (hdis i j) (fun e ↦ (hdis j i e).symm)
  let q (j) := if h : ∃ n, j ∈ F n then F h.choose else {j}
  refine ⟨q, fun j ↦ ?_, fun n ↦ ⟨first n (used n), F n, fun i j hj ↦ ?_⟩⟩
  · unfold q
    split
    · rename_i hj
      exact hj.choose_spec
    · exact Finset.mem_singleton_self _
  · have h : j ∈ F n := hmem n (used n) i j hj
    have he : ∃ t, j ∈ F t := ⟨n, h⟩
    refine ⟨h, ?_⟩
    unfold q
    rw [dite_eq_left he]
    exact congrArg F (by_contra fun hne ↦ Finset.disjoint_left.mp (hpair hne)
      he.choose_spec h)

/-- The label and finite block recorded at one position. -/
structure Entry (I : Type*) where
  /-- Label at this position. -/
  label : I
  /-- Positions grouped with it. -/
  block : Finset ℕ

instance : TopologicalSpace (Entry I) := ⊥
instance : DiscreteTopology (Entry I) := ⟨rfl⟩

/-- Enumerations with a block assignment satisfying all requests
coming from the enumerated labels. -/
abbrev Codes (A : Assignment I) := {m : ℕ → Entry I //
  Function.Injective (fun j ↦ (m j).label) ∧ (∀ j, j ∈ (m j).block) ∧
  ∀ j, ∀ L ∈ A.known (m j).label, ∀ k,
    Captures (fun i ↦ (m i).label) (fun i ↦ (m i).block) L k}

/-- Read off the enumeration of labels. -/
def labels (m : Codes A) (j : ℕ) : I := (m.val j).label

theorem labels_injective (m : Codes A) : Function.Injective (labels m) :=
  m.property.1

/-- Every enumeration can be equipped with suitable finite blocks. -/
theorem Assignment.exists_code (A : Assignment I) {m : ℕ → I} (hm : Function.Injective m) :
    ∃ c : Codes A, labels c = m := by
  classical
  let T := (⋃ j, A.known (m j)) ×ˢ (univ : Set ℕ)
  have ht : T.Countable := (countable_iUnion fun j ↦ A.small _).prod countable_univ
  have : Nonempty (Series I) :=
    ⟨⟨fun _ ↦ ∅, fun {_ _} _ ↦ Finset.disjoint_empty_left _⟩⟩
  obtain ⟨r, hr⟩ := countable_iff_exists_subset_range.mp ht
  obtain ⟨q, hq, h⟩ := exists_capturing_blocks hm r
  refine ⟨⟨fun j ↦ ⟨m j, q j⟩, hm, hq, ?_⟩, rfl⟩
  intro j L hL k
  obtain ⟨n, hn⟩ := hr (show (L, k) ∈ T from ⟨mem_iUnion.mpr ⟨j, hL⟩, mem_univ _⟩)
  simpa only [hn] using h n

end TopologyByExample.Banach.Hyperplane
