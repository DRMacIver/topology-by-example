/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CellFan
public import TopologyByExample.Spaces.LadderFan
import all TopologyByExample.Spaces.LadderFan
public import Mathlib.Topology.Instances.Rat
public import TopologyByExample.Theorems.CapturingSums
public import TopologyByExample.Theorems.NetworkPairs

/-!
# Sums with the ladder fan

A stage of the ladder system that is closed under a given function and has an
empty ladder yields countably many compact sets that capture all the others.
So the sum of the ladder fan and a k-Menger space is k-Menger, and the sum of
the ladder fan and a k-Lindelöf space is k-Lindelöf.

This file was written by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

public section

open Set Filter

namespace TopologyByExample.LadderFan

open OrdinalCombinatorics CoverGames Fan

/-- Zero is the least countable ordinal. -/
noncomputable local instance : OrderBot I := WellFoundedLT.toOrderBot I

variable {d : System}

/-- Countably many compact subsets of the ladder fan capture all the others. -/
theorem capturing : Capturing (Fan d) := by
  classical
  intro Φ hΦ
  let K (s : Finset I) : Set (Fan d) := insert tip (⋃ i ∈ s, piece d i)
  have hK (s : Finset I) : IsCompact (K s) :=
    (s.finite_toSet.isCompact_biUnion fun i _ ↦ compact_piece i).insert _
  have ht (n : ℕ) (s : Finset I) : tip ∈ Φ n (K s) := (hΦ n _ (hK s)).2 (mem_insert _ _)
  have hp (n : ℕ) (s : Finset I) (i : I) (hi : i ∈ s) : piece d i ⊆ Φ n (K s) :=
    fun _ hx ↦ (hΦ n _ (hK s)).2 (mem_insert_of_mem _ (mem_iUnion₂.mpr ⟨i, hi, hx⟩))
  have bound (b : I) : ∃ c : I, ∀ n s, (∀ i ∈ s, i ≤ b) → ∀ x, pt x ∉ Φ n (K s) → x < c := by
    obtain ⟨c, hc⟩ := exists_bound_of_countable (countable_iUnion fun n : ℕ ↦
      (countable_lists b).biUnion fun s _ ↦ missed_countable (hΦ n _ (hK s)).1 (ht n s))
    exact ⟨c, fun n s hs x hx ↦ hc (mem_iUnion.mpr ⟨n, mem_iUnion₂.mpr ⟨s, hs, hx⟩⟩)⟩
  choose f hf using bound
  obtain ⟨a, ha, hrow, hcl⟩ := d.quiet f
  obtain ⟨e, he⟩ := (to_countable (Iio a)).exists_surjective ⟨⊥, ha.bot_lt⟩
  let g : ℕ → I := fun n ↦ (e n).val
  let s (n : ℕ) := (Finset.range (n + 1)).image g
  let V (n : ℕ) := ⋂ m, Φ m (K (s n))
  have late (n : ℕ) (x : I) (hx : pt x ∉ V n) : x < a := by
    obtain ⟨m, hm⟩ := not_forall.mp fun h ↦ hx (mem_iInter.mpr h)
    have hs : ∀ i ∈ s n, i < a := by
      intro i hi
      obtain ⟨k, _, rfl⟩ := Finset.mem_image.mp hi
      exact (e k).property
    have hne : (s n).Nonempty :=
      ⟨g 0, Finset.mem_image.mpr ⟨0, Finset.mem_range.mpr (Nat.zero_lt_succ _), rfl⟩⟩
    exact (hf _ m (s n) (fun _ hi ↦ Finset.le_max' _ _ hi) x hm).trans
      (hcl _ (hs _ (Finset.max'_mem _ hne)))
  have early (b : I) (hb : b < a) : ∀ᶠ n in atTop, piece d b ⊆ V n := by
    obtain ⟨k, hk⟩ := he ⟨b, hb⟩
    refine (eventually_ge_atTop k).mono fun n hn ↦ subset_iInter fun m ↦
      hp _ _ _ (Finset.mem_image.mpr ?_)
    exact ⟨k, Finset.mem_range.mpr (Nat.lt_succ_of_le hn), congrArg Subtype.val hk⟩
  have points (x : I) : ∀ᶠ n in atTop, pt x ∈ V n := by
    by_cases hx : x < a
    · exact (early x hx).mono fun _ h ↦ h (mem_insert_of_mem _ (mem_insert _ _))
    exact Eventually.of_forall fun n ↦ by_contra fun hn ↦ hx (late n x hn)
  have rows (b : I) : ∀ᶠ n in atTop, ∀ x ∈ d.row b, pt x ∈ V n := by
    rcases lt_trichotomy b a with h | rfl | h
    · exact (early b h).mono fun _ hh x hx ↦ hh
        (mem_insert_of_mem _ (mem_insert_of_mem _ (mem_image_of_mem _ hx)))
    · simp [hrow]
    filter_upwards [(eventually_all_finite (d.thin b a h)).mpr fun i _ ↦ points i] with n hn
    exact fun x hx ↦ by_contra fun hm ↦ hm (hn x ⟨hx, late n x hm⟩)
  refine ⟨fun n ↦ K (s n), fun n ↦ hK _, fun L hL ↦ ?_⟩
  obtain ⟨n, hn⟩ := get_compact (fun n ↦ mem_iInter.mpr fun m ↦ ht m _) points rows hL
  exact ⟨n, fun m ↦ hn.trans (iInter_subset _ m)⟩

/-- The sum of the ladder fan and a k-Menger space is k-Menger. -/
theorem sum_kMenger {Y : Type*} [TopologicalSpace Y] (hY : Wins .compact .fin .sequence Y) :
    Wins .compact .fin .sequence (Fan d ⊕ Y) :=
  capturing.sum_kMenger hY

/-- The sum of the ladder fan and a k-Lindelöf space is k-Lindelöf. -/
theorem sum_kLindelof {Y : Type*} [TopologicalSpace Y] (hY : CountableSubcover .compact Y) :
    CountableSubcover .compact (Fan d ⊕ Y) :=
  capturing.sum_kLindelof hY

/-- The sum of the ladder fan and the rationals is k-Lindelöf. -/
theorem sum_rat_kLindelof : CountableSubcover .compact (Fan d ⊕ ℚ) :=
  have := CountableKNetwork.of_secondCountable (X := ℚ)
  sum_kLindelof NetworkPairs.kLindelof

/-- The sum of the ladder fan and the cell fan is k-Menger. -/
theorem sum_cellFan_kMenger {e : CellLadders.System} :
    Wins .compact .fin .sequence (Fan d ⊕ CellLadders.Fan e) :=
  sum_kMenger CellLadders.kMenger

end TopologyByExample.LadderFan
