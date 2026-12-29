/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch01To17

/-!
# Compact spaces of sets of branches

At level n take all sets of branches such that any two distinct members
first differ at n. These sets form a compact subspace of a Cantor cube.
Two such sets at different levels have at most one branch in common.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.CliqueSpace

/-- Branching is uncountable at every node. -/
abbrev Branch := ℕ → ℝ

/-- Two branches first differ at a chosen level. -/
def Split (n : ℕ) (x y : Branch) : Prop :=
  (∀ i < n, x i = y i) ∧ x n ≠ y n

/-- The allowed sets at level n, identified with their indicator functions. -/
def block (n : ℕ) : Set (Branch → Bool) :=
  {s | ∀ x y, s x = true → s y = true → x ≠ y → Split n x y}

/-- The compact lower space at level n. -/
abbrev Block (n : ℕ) := ↥(block n)

theorem block_closed (n : ℕ) : IsClosed (block n) := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro s hs
  change ¬ ∀ x y, s x = true → s y = true → x ≠ y → Split n x y at hs
  push Not at hs
  obtain ⟨x, y, hx, hy, hne, h⟩ := hs
  have ht (z : Branch) : IsOpen {s : Branch → Bool | s z = true} :=
    (isOpen_discrete ({true} : Set Bool)).preimage
      (show Continuous (fun p : Branch → Bool ↦ p z) from continuous_apply z)
  exact mem_of_superset ((ht x).inter (ht y) |>.mem_nhds (x := s) ⟨hx, hy⟩)
    fun _ hs' hh ↦ h (hh x y hs'.1 hs'.2 hne)

instance (n : ℕ) : CompactSpace (Block n) :=
  isCompact_iff_compactSpace.mp (block_closed n).isCompact

variable {n m : ℕ}

theorem common_unique (hne : n ≠ m) (s : Block n) (t : Block m)
    {x y : Branch} (hx : s.val x = true) (hy : s.val y = true)
    (hx' : t.val x = true) (hy' : t.val y = true) : x = y := by
  by_contra h
  have h₁ := s.property x y hx hy h
  have h₂ := t.property x y hx' hy' h
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · exact h₁.2 (h₂.1 n hlt)
  · exact h₂.2 (h₁.1 m hlt)

theorem exists_block {S : Set Branch} (h : S.Pairwise (Split n)) :
    ∃ s : Block n, ∀ x ∈ S, s.val x = true := by
  classical
  let s (x : Branch) := decide (x ∈ S)
  have hs : s ∈ block n := by
    intro x y hx hy hne
    exact h (by simpa [s] using hx) (by simpa [s] using hy) hne
  exact ⟨⟨s, hs⟩, fun x hx ↦ decide_eq_true hx⟩

theorem clopen_cylinder (n : ℕ) (x : Branch) :
    IsClopen {s : Block n | s.val x = true} :=
  (isClopen_discrete ({true} : Set Bool)).preimage
    ((continuous_apply x).comp continuous_subtypeVal)

/-- The space of cliques: an open copy of each compact block, with one further point per branch. -/
inductive Point where
  /-- A point of a compact block. -/
  | low (n : ℕ) (s : Block n)
  /-- The limit associated to a branch. -/
  | tip (x : Branch)

open Point

/-- A neighbourhood of a branch, including the cylinders from a specified level on. -/
def tail (x : Branch) (k : ℕ) : Set Point :=
  {p | match p with
    | .low n s => k ≤ n ∧ s.val x = true
    | .tip y => y = x}

@[simp] theorem low_tail (n : ℕ) (s : Block n) (x : Branch) (k : ℕ) :
    low n s ∈ tail x k ↔ k ≤ n ∧ s.val x = true := Iff.rfl

@[simp] theorem tip_tail (y x : Branch) (k : ℕ) :
    tip y ∈ tail x k ↔ y = x := Iff.rfl

instance : TopologicalSpace Point where
  IsOpen U := (∀ n, IsOpen (low n ⁻¹' U)) ∧ ∀ x, tip x ∈ U → ∃ k, tail x k ⊆ U
  isOpen_univ := ⟨fun n ↦ by simp, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hu hv := by
    refine ⟨fun n ↦ (hu.1 n).inter (hv.1 n), ?_⟩
    intro x hx
    obtain ⟨a, ha⟩ := hu.2 _ hx.1
    obtain ⟨b, hb⟩ := hv.2 _ hx.2
    refine ⟨max a b, ?_⟩
    rintro (⟨n, s⟩ | ⟨y⟩) h
    · exact ⟨ha ⟨le_trans (le_max_left _ _) h.1, h.2⟩, hb ⟨le_trans (le_max_right _ _) h.1, h.2⟩⟩
    · exact ⟨ha h, hb h⟩
  isOpen_sUnion F hf := by
    constructor
    · intro n
      rw [preimage_sUnion]
      exact isOpen_biUnion fun U hu ↦ (hf U hu).1 n
    · rintro x ⟨U, hu, hx⟩
      obtain ⟨k, hk⟩ := (hf U hu).2 x hx
      exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩

theorem contains_tail {U : Set Point} (hU : IsOpen U) {x : Branch} (hx : tip x ∈ U) :
    ∃ k, tail x k ⊆ U :=
  hU.2 x hx

theorem tail_open (x : Branch) (k : ℕ) : IsOpen (tail x k) := by
  constructor
  · intro n
    by_cases h : k ≤ n
    · simpa only [preimage, low_tail, h, true_and] using (clopen_cylinder n x).isOpen
    · simp [preimage, h]
  · intro y hy
    obtain rfl := (tip_tail _ _ _).mp hy
    exact ⟨k, Subset.rfl⟩

theorem low_continuous (n : ℕ) : Continuous (low n) :=
  continuous_def.mpr fun _ h ↦ h.1 n

theorem low_open (n : ℕ) : IsOpenMap (low n) := by
  intro U hu
  constructor
  · intro m
    by_cases h : n = m
    · subst m
      rwa [preimage_image_eq _ (show Injective (low n) by
        intro a b he
        simpa using he)]
    · have he : low m ⁻¹' (low n '' U) = ∅ := by
        ext s
        simp [h]
      rw [he]
      exact isOpen_empty
  · intro x hx
    simp at hx

theorem row_open (n : ℕ) : IsOpen (range (low n)) :=
  (low_open n).isOpen_range

theorem row_compact (n : ℕ) : IsCompact (range (low n)) :=
  isCompact_range (low_continuous n)

theorem tower_compact (x : Branch) : IsCompact (tail x 0) := by
  classical
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc (show tip x ∈ tail x 0 from rfl))
  obtain ⟨k, hk⟩ := contains_tail (ho i) hi
  let W (n : ℕ) := low n '' {s : Block n | s.val x = true}
  have hw : IsCompact (⋃ n ∈ Finset.range k, W n) := (Finset.range k).isCompact_biUnion
    fun n _ ↦ (clopen_cylinder n x).isClosed.isCompact.image (low_continuous n)
  have hf : (⋃ n ∈ Finset.range k, W n) ⊆ ⋃ j, U j := by
    refine Subset.trans ?_ hc
    intro z hz
    obtain ⟨n, _, s, hs, rfl⟩ := mem_iUnion₂.mp hz
    exact ⟨Nat.zero_le _, hs⟩
  obtain ⟨F, hF⟩ := hw.elim_finite_subcover U ho hf
  refine ⟨insert i F, ?_⟩
  rintro (⟨n, s⟩ | ⟨y⟩) h
  · by_cases hb : k ≤ n
    · exact mem_biUnion (Finset.mem_insert_self _ _) (hk ⟨hb, h.2⟩)
    obtain ⟨j, hj, hu⟩ := mem_iUnion₂.mp (hF (mem_biUnion
      (Finset.mem_range.mpr (lt_of_not_ge hb)) (show low n s ∈ W n from ⟨s, h.2, rfl⟩)))
    exact mem_biUnion (Finset.mem_insert_of_mem hj) hu
  · exact mem_biUnion (Finset.mem_insert_self _ _) (hk h)

end TopologyByExample.OpenProblems.Resolved.CliqueSpace
