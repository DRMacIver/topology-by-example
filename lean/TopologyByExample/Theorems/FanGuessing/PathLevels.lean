/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FanGuessing.Schedule
import all TopologyByExample.Theorems.FanGuessing.Steps

/-!
# Coherence and bounds along a path

A path listing a limit ordinal gives levels continuing every earlier stage. The starting
times also ensure monotonicity along arbitrary paths. Any finite set of coordinates can be
included by extending the current word.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Filter
open scoped Finset

namespace TopologyByExample.Capturing.Guided

open OrdinalCombinatorics (OmegaOne)
open SplittingCompacta (exists_forall_lt)

variable {R : Run} {p : Path} {i n : ℕ} {b : OmegaOne}

private theorem level_iff (h : Continues R (stage p (slot R p n))
    (R (stage p (slot R p n))).level) (hi : i ≤ slot R p n) (x : OmegaOne) :
    x ∈ (R (stage p i)).level n ↔ x ∈ level R p n ∧ x < stage p i := by
  rcases hi.lt_or_eq with hi | rfl
  · exact (waitAt_ready h).2.1 i hi n
      ((waitAt_le_start R p (Nat.zero_lt_of_lt hi)).trans (start_slot_le R p n)) x
  · exact ⟨fun hx ↦ ⟨hx, h.isLevel.lt n x hx⟩, And.left⟩

theorem level_mono (h : ∀ i, IsStep R (stage p i)) : Monotone (level R p) := by
  intro m n hmn x hx
  exact ((level_iff (h _).continues (slot_mono _ _ hmn) x).mp
    ((h _).continues.isLevel.mono hmn hx)).1

theorem level_card (h : ∀ a, IsStep R a) (p : Path) (n : ℕ) : #(level R p n) ≤ n :=
  (h _).continues.card_le n

theorem subset_level (h : ∀ i, IsStep R (stage p i)) {t : Finset OmegaOne}
    (ht : ∀ x ∈ t, x < stage p i) : ∃ n, t ⊆ level R p n := by
  obtain ⟨n, hn⟩ := (h i).continues.isLevel.exists_subset ht
  refine ⟨max n (start R p i), fun x hx ↦ ?_⟩
  exact ((level_iff (h _).continues (le_slot (le_max_right _ _)) x).mp
    ((h i).continues.isLevel.mono (le_max_left _ _) (hn hx))).1

theorem extend_level (h : ∀ a, IsStep R a) (p : Path) (m : ℕ) (t : Finset OmegaOne) :
    ∃ q n, m < n ∧ Prefix m p q ∧ t ⊆ level R q n := by
  obtain ⟨d, hd⟩ := exists_forall_lt t.countable_toSet
  let q := Function.update p (2 * m) d
  have hq : q (2 * m) = d := Function.update_self _ _ _
  have hL (i) := h (stage q i)
  obtain ⟨n, hn⟩ := subset_level (i := m + 1) hL (t := t)
    fun x hx ↦ (hd x hx).trans (hq ▸ letter_lt q m.lt_succ_self)
  refine ⟨q, max (m + 1) n, Nat.lt_of_succ_le (le_max_left _ _), fun l hl ↦ ?_,
    hn.trans (level_mono hL (le_max_right _ _))⟩
  exact (Function.update_of_ne (show l ≠ 2 * m by omega) _ _).symm

variable {H : OmegaOne → ℕ} {P : Prediction}

/-- At a fan endpoint the exponent available at the active stage grows without bound. -/
private theorem eventually_estimates (hv : Valid H P b) (h : ∀ a < b, IsStep R a)
    {d : OmegaOne} (hd : d < b) (u : ℕ) :
    ∀ᶠ k in atTop, k ≤ ((R d).fan k).1 →
      ∃ i, i = slot R P.path ((R d).fan k).1 ∧ u ≤ i ∧ d < stage P.path i ∧
        Estimates R d (stage P.path i) i k := by
  obtain ⟨j, hj⟩ := hv.lists d hd
  subst d
  filter_upwards [eventually_ge_atTop (start R P.path (max u (j + 1)))] with k hk hF
  have hi := le_slot (hk.trans hF)
  have hj' := le_of_max_le_right hi
  exact ⟨_, rfl, le_of_max_le_left hi, letter_lt P.path hj',
    (waitAt_ready (h _ (hv.stage_lt _)).continues).2.2 j hj' k
      ((waitAt_le_start _ _ (by omega)).trans (start_slot_le _ _ _)) hF⟩

/-- The levels of a valid prediction continue all stages below its height. -/
theorem Valid.continues (hv : Valid H P b) (h : ∀ a < b, IsStep R a) :
    Continues R b (level R P.path) := by
  have hs (i) := h _ (hv.stage_lt i)
  have hc (d : OmegaOne) (hd : d < b) : ∃ i, d < stage P.path i := by
    obtain ⟨j, rfl⟩ := hv.lists d hd
    exact ⟨j + 1, letter_lt _ j.lt_succ_self⟩
  refine ⟨⟨fun n x hx ↦ ((hs _).continues.isLevel.lt n x hx).trans (hv.stage_lt _),
    level_mono hs, fun x hx ↦ ?_⟩, fun n ↦ (hs _).continues.card_le n,
    fun u ↦ ?_, fun d hd ↦ ?_, fun d hd u ↦ ?_, fun d hd u ↦ ?_⟩
  · obtain ⟨i, hi⟩ := hc x hx
    obtain ⟨n, hn⟩ := subset_level (i := i) hs (t := {x}) (by simpa)
    exact ⟨n, hn (Finset.mem_singleton_self _)⟩
  · filter_upwards [eventually_ge_atTop (start R P.path (u + 1))] with n hn
    have hu := le_slot hn
    have hz := (waitAt_le_start R P.path (Nat.zero_lt_of_lt hu)).trans (start_slot_le _ _ _)
    exact (Nat.add_le_add_left (Nat.le_of_lt hu) _).trans
      ((waitAt_ready (hs _).continues).1 n hz)
  · obtain ⟨i, hi⟩ := hc d hd
    filter_upwards [(hs i).continues.coheres d hi, eventually_ge_atTop (start R P.path i)]
      with n hn hin x
    rw [hn x, level_iff (hs _).continues (le_slot hin) x, and_assoc]
    exact and_congr_right fun _ ↦ and_iff_right_of_imp fun hx ↦ hx.trans hi
  · filter_upwards [eventually_estimates hv h hd u] with k hk hF
    obtain ⟨i, rfl, hu, -, hE⟩ := hk hF
    exact (Nat.pow_le_pow_right Nat.one_le_two_pow hu).trans hE.1
  · filter_upwards [eventually_estimates hv h hd u, eventually_ge_atTop 1] with k hk hk1 x hx hxk
    have hF : k ≤ ((R d).fan k).1 := by
      obtain ⟨n, hn⟩ := (Set.ncard_pos finite_levels).mp ((Nat.pow_pos hk1).trans_le hxk)
      exact hn.1.trans hn.2.1.le
    obtain ⟨i, rfl, hu, hlt, hE⟩ := hk hF
    refine (Nat.pow_le_pow_right hk1 hu).trans (((hE.2 x (points_anti (hv.stage_lt _).le hx)
      hxk)).trans (Set.ncard_le_ncard ?_ finite_levels))
    exact levels_subset (L := level R P.path) (L' := (R (stage P.path
      (slot R P.path ((R d).fan k).1))).level) (fun a ha ↦ (h a ha).isGood) (hv.stage_lt _)
      hlt.le (h _ hd).continues.isLevel.lt rfl x

end TopologyByExample.Capturing.Guided
