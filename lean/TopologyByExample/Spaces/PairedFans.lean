/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseCountableType
public import TopologyByExample.Theorems.CompactOuterCharacter
public import Mathlib.Tactic.DeriveCountable

/-!
# Fans with paired vertices

The first vertices of the fans converge to the apex. Each pair of
vertices has countable character, but the compact convergent sequence
lies in no compact set of countable character.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.PairedFans

/-- Two vertices per block, countably many rows of leaves, and one limit. -/
inductive Space
  | apex
  | first (n : ℕ)
  | second (n : ℕ)
  | leaf (n i j : ℕ)
  deriving Countable

open Space

instance : Nontrivial Space := ⟨apex, first 0, by simp⟩

/-- A basic neighbourhood of the apex. -/
def tail (k : ℕ) : Set Space :=
  {x | match x with
    | apex => True
    | first n => k ≤ n
    | second _ => False
    | leaf n _ _ => k ≤ n}

private theorem tail_anti : Antitone tail := by
  intro j k hj x
  cases x with
  | apex => exact id
  | first _ => exact fun h ↦ hj.trans h
  | second _ => exact id
  | leaf _ _ _ => exact fun h ↦ hj.trans h

/-- The first vertex requires a tail in each row, the second a cofinite
set of leaves in the block. -/
def OpenPred (U : Set Space) : Prop :=
  (apex ∈ U → ∃ k, tail k ⊆ U) ∧
    (∀ n, first n ∈ U → ∀ i, ∃ k : ℕ, ∀ j ≥ k, leaf n i j ∈ U) ∧
    (∀ n, second n ∈ U → ∃ k : ℕ, ∀ i j, k ≤ max i j → leaf n i j ∈ U)

instance : TopologicalSpace Space where
  IsOpen := OpenPred
  isOpen_univ := ⟨fun _ ↦ ⟨0, subset_univ _⟩, fun _ _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩,
    fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
  isOpen_inter _ _ hu hv := by
    refine ⟨fun h ↦ ?_, fun n h i ↦ ?_, fun n h ↦ ?_⟩
    · obtain ⟨k, hk⟩ := hu.1 h.1
      obtain ⟨l, hl⟩ := hv.1 h.2
      exact ⟨max k l, subset_inter ((tail_anti (le_max_left _ _)).trans hk)
        ((tail_anti (le_max_right _ _)).trans hl)⟩
    · obtain ⟨k, hk⟩ := hu.2.1 n h.1 i
      obtain ⟨l, hl⟩ := hv.2.1 n h.2 i
      exact ⟨max k l, fun j hj ↦ ⟨hk j (le_of_max_le_left hj), hl j (le_of_max_le_right hj)⟩⟩
    obtain ⟨k, hk⟩ := hu.2.2 n h.1
    obtain ⟨l, hl⟩ := hv.2.2 n h.2
    exact ⟨max k l, fun i j hj ↦
      ⟨hk i j (le_of_max_le_left hj), hl i j (le_of_max_le_right hj)⟩⟩
  isOpen_sUnion S h := by
    refine ⟨fun hx ↦ ?_, fun n hx i ↦ ?_, fun n hx ↦ ?_⟩
    · obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      obtain ⟨k, hk⟩ := (h U hu).1 hx
      exact ⟨k, hk.trans (subset_sUnion_of_mem hu)⟩
    · obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
      obtain ⟨k, hk⟩ := (h U hu).2.1 n hx i
      exact ⟨k, fun j hj ↦ mem_sUnion.mpr ⟨U, hu, hk j hj⟩⟩
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    obtain ⟨k, hk⟩ := (h U hu).2.2 n hx
    exact ⟨k, fun i j hj ↦ mem_sUnion.mpr ⟨U, hu, hk i j hj⟩⟩

private theorem open_tail (k : ℕ) : IsOpen (tail k) :=
  ⟨fun _ ↦ ⟨k, Subset.rfl⟩, fun _ h _ ↦ ⟨0, fun _ _ ↦ h⟩, fun _ h ↦ False.elim h⟩

private theorem open_leaf (n i j : ℕ) : IsOpen ({leaf n i j} : Set Space) :=
  ⟨by simp, by simp, by simp⟩

private def bound : Space → ℕ
  | apex => 0
  | first n => n
  | second n => n
  | leaf n i j => max n (max i j)

instance : T1Space Space := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  refine ⟨fun h ↦ ⟨bound x + 1, ?_⟩, fun n _ i ↦ ⟨bound x + 1, ?_⟩,
    fun n _ ↦ ⟨bound x + 1, ?_⟩⟩
  · rintro y hy rfl
    cases y with
    | apex => exact h rfl
    | first n => exact Nat.not_succ_le_self _ hy
    | second _ => exact hy
    | leaf n i j => exact Nat.not_succ_le_self _ (hy.trans (le_max_left _ _))
  · rintro j hj rfl
    exact Nat.not_succ_le_self _ (hj.trans ((le_max_right _ _).trans (le_max_right _ _)))
  · rintro i j h rfl
    exact Nat.not_succ_le_self _ (h.trans (le_max_right _ _))

/-- A neighbourhood of the pair of vertices in one block. -/
def box (n k : ℕ) : Set Space :=
  {x | match x with
    | apex => False
    | first m => m = n
    | second m => m = n
    | leaf m i j => m = n ∧ k ≤ max i j}

private theorem open_box (n k : ℕ) : IsOpen (box n k) := by
  refine ⟨fun h ↦ False.elim h, fun m h i ↦ ⟨k, ?_⟩, fun m h ↦ ⟨k, ?_⟩⟩
  · exact fun j hj ↦ ⟨h, hj.trans (le_max_right _ _)⟩
  · exact fun _ _ hj ↦ ⟨h, hj⟩

private theorem pair_character (n : ℕ) :
    (𝓝ˢ ({first n, second n} : Set Space)).IsCountablyGenerated := by
  suffices (𝓝ˢ ({first n, second n} : Set Space)).HasBasis (fun _ ↦ True) (box n) from
    this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hv, hs, hs'⟩ := mem_nhdsSet_iff_exists.mp hu
    obtain ⟨k, hk⟩ := hv.2.2 n (hs (by simp))
    refine ⟨k, trivial, fun x hx ↦ hs' ?_⟩
    cases x with
    | apex => exact False.elim hx
    | first m =>
      obtain rfl : m = n := hx
      exact hs (by simp)
    | second m =>
      obtain rfl : m = n := hx
      exact hs (by simp)
    | leaf m i j =>
      obtain ⟨rfl, h⟩ := hx
      exact hk i j h
  · rintro ⟨k, -, hs⟩
    refine mem_of_superset ((open_box n k).mem_nhdsSet.mpr ?_) hs
    rintro x (rfl | rfl) <;> exact rfl

private theorem apex_character :
    (𝓝ˢ ({apex} : Set Space)).IsCountablyGenerated := by
  rw [nhdsSet_singleton]
  suffices (𝓝 apex).HasBasis (fun _ ↦ True) tail from this.isCountablyGenerated
  refine hasBasis_iff.mpr fun U ↦ ⟨fun hu ↦ ?_, ?_⟩
  · obtain ⟨V, hs, hv, hx⟩ := mem_nhds_iff.mp hu
    obtain ⟨k, hk⟩ := hv.1 hx
    exact ⟨k, trivial, hk.trans hs⟩
  · rintro ⟨k, -, hs⟩
    exact mem_of_superset ((open_tail k).mem_nhds trivial) hs

theorem pointwise : PointwiseCountableType Space := by
  intro x
  cases x with
  | apex => exact ⟨{apex}, rfl, isCompact_singleton, apex_character⟩
  | first n => exact ⟨_, by simp, (finite_singleton _).insert _ |>.isCompact, pair_character n⟩
  | second n => exact ⟨_, by simp, (finite_singleton _).insert _ |>.isCompact, pair_character n⟩
  | leaf n i j =>
    exact ⟨{_}, rfl, isCompact_singleton, by rw [(open_leaf n i j).nhdsSet_eq]; infer_instance⟩

private theorem compact_first : IsCompact (insert apex (range first)) := by
  have ht : Tendsto first atTop (𝓝 apex) := by
    refine tendsto_nhds.mpr fun U hu hx ↦ ?_
    obtain ⟨k, hk⟩ := hu.1 hx
    exact eventually_atTop.mpr ⟨k, fun _ h ↦ hk h⟩
  exact ht.isCompact_insert_range

private def allow (k : ℕ) : Set Space :=
  {x | match x with
    | second n => n < k
    | _ => True}

private theorem misses {K : Set Space} (hk : IsCompact K) : ∃ n, second n ∉ K := by
  have ho (k : ℕ) : IsOpen (allow k) := by
    refine ⟨fun _ ↦ ⟨0, ?_⟩, fun _ _ _ ↦ ⟨0, fun _ _ ↦ trivial⟩,
      fun _ _ ↦ ⟨0, fun _ _ _ ↦ trivial⟩⟩
    intro x hx
    cases x
    · trivial
    · trivial
    · exact False.elim hx
    · trivial
  have hm : Monotone allow := by
    intro i j h x hx
    cases x
    · trivial
    · trivial
    · exact lt_of_lt_of_le hx h
    · trivial
  have hs : K ⊆ ⋃ k, allow k := by
    intro x _
    apply mem_iUnion.mpr
    cases x
    · exact ⟨0, trivial⟩
    · exact ⟨0, trivial⟩
    · exact ⟨_, Nat.lt_succ_self _⟩
    · exact ⟨0, trivial⟩
  obtain ⟨n, hn⟩ := hk.elim_directed_cover allow ho hs hm.directed_le
  exact ⟨n, fun hx ↦ lt_irrefl n (hn hx)⟩

/-- Delete one vertex and a tail of a diagonal across its rows. -/
private def avoid (n : ℕ) (d : ℕ → ℕ) (k : ℕ) : Set Space :=
  {x | match x with
    | second m => m ≠ n
    | leaf m i j => m = n → k ≤ i → j ≠ d i
    | _ => True}

private theorem open_avoid (n : ℕ) (d : ℕ → ℕ) (k : ℕ) : IsOpen (avoid n d k) := by
  refine ⟨fun _ ↦ ⟨n + 1, ?_⟩, fun _ _ i ↦ ⟨d i + 1, ?_⟩, fun _ h ↦ ⟨0, ?_⟩⟩
  · intro x hx
    cases x with
    | apex => trivial
    | first _ => trivial
    | second _ => exact False.elim hx
    | leaf _ _ _ => exact fun he ↦ False.elim (Nat.ne_of_gt hx he)
  · exact fun _ h _ _ ↦ Nat.ne_of_gt h
  · exact fun _ _ _ he ↦ False.elim (h he)

private theorem avoid_tail {K : Set Space} (hk : IsCompact K) {n : ℕ} (hn : second n ∉ K)
    (d : ℕ → ℕ) : ∃ k, K ⊆ avoid n d k := by
  have hm : Monotone (avoid n d) := by
    intro i j h x hx
    cases x with
    | leaf _ _ _ => exact fun he hl ↦ hx he (h.trans hl)
    | _ => exact hx
  refine hk.elim_directed_cover _ (open_avoid n d) ?_ hm.directed_le
  intro x hx
  apply mem_iUnion.mpr
  cases x with
  | leaf _ i _ => exact ⟨i + 1, fun _ hi ↦ False.elim (Nat.not_succ_le_self i hi)⟩
  | second m => exact ⟨0, fun he ↦ hn (he ▸ hx)⟩
  | apex => exact ⟨0, trivial⟩
  | first _ => exact ⟨0, trivial⟩

theorem not_countableType : ¬ CountableTypeSpace Space := by
  intro h
  obtain ⟨K, hs, hk, hb⟩ := h _ compact_first
  obtain ⟨n, hn⟩ := misses hk
  obtain ⟨U, hu⟩ := (𝓝ˢ K).exists_antitone_basis
  have he (i : ℕ) : ∃ j, leaf n i j ∈ U i := by
    obtain ⟨V, hv, hs', hs''⟩ := mem_nhdsSet_iff_exists.mp (hu.mem i)
    obtain ⟨k, hk⟩ := hv.2.1 n (hs' (hs (mem_insert_of_mem _ (mem_range_self n)))) i
    exact ⟨k, hs'' (hk _ le_rfl)⟩
  choose d hd using he
  obtain ⟨k, hk⟩ := avoid_tail hk hn d
  obtain ⟨l, hl⟩ := hu.mem_iff.mp ((open_avoid n d k).mem_nhdsSet.mpr hk)
  exact hl (hu.antitone (le_max_right k l) (hd _)) rfl (le_max_left _ _) rfl

end TopologyByExample.PairedFans
