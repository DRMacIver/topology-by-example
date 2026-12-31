/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GammaPairBoolean
public import TopologyByExample.Theorems.FirstHitAlpha
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Binary first-hit functions in Okunev's group

Singleton supports distinguish the target indices of the tests. Given
the target, two-element supports distinguish the thresholds. Thus the
binary tests already give pairwise disjoint rows, even without attaching
real labels to the individual events.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Filter

namespace TopologyByExample.Alpha.TowerGroup

open GammaPair OpenProblems.Solutions.OkunevProduct FirstHit

/-- The inclusion of a set of binary sequences in Cantor space. -/
def code (B : Set Bits) : C(B, Bits) := ⟨Subtype.val, continuous_subtypeVal⟩

/-- The event is determined by the first m + 1 coordinates. -/
theorem depends (n m : ℕ) {x y : Bits} (he : ∀ k < m + 1, x k = y k)
    (hx : x ∈ event (ContinuousMap.id Bits) n m) :
    y ∈ event (ContinuousMap.id Bits) n m := by
  obtain ⟨hm, hk⟩ := (mem_event _).mp hx
  refine (mem_event _).mpr ⟨(he m (Nat.lt_succ_self _)).symm.trans hm, fun k h hy ↦
    hk k ((he k (Nat.lt_succ_of_lt hy.2)).trans h) hy⟩

open scoped Classical in
/-- The binary test for the first member of a support above n to be m,
used for n strictly smaller than m. -/
def test (B : Set Bits) (n m : ℕ) : Hgrp B := by
  let g (x : Bits) : ZMod 2 := if x ∈ event (ContinuousMap.id Bits) n m then 1 else 0
  refine ⟨resB B g, AddSubgroup.mem_map_of_mem _ (show g ∈ LC from ?_)⟩
  refine ⟨m + 1, fun x y he ↦ ?_⟩
  have h : x ∈ event (ContinuousMap.id Bits) n m ↔ y ∈ event (ContinuousMap.id Bits) n m :=
    ⟨depends n m he, depends n m (fun k hk ↦ (he k hk).symm)⟩
  simp only [g, h]

variable {B : Set Bits} {n m p q : ℕ} {x : B}

theorem hit (h : x ∈ event (code B) n m) : (test B n m).val x = 1 := by
  classical
  change (if x.val ∈ event (ContinuousMap.id Bits) n m then (1 : ZMod 2) else 0) = 1
  exact ite_eq_left (show x.val ∈ event (ContinuousMap.id Bits) n m from
    (mem_event _).mpr ((mem_event (code B)).mp h))

theorem miss (h : x ∉ event (code B) n m) : (test B n m).val x = 0 := by
  classical
  change (if x.val ∈ event (ContinuousMap.id Bits) n m then (1 : ZMod 2) else 0) = 0
  exact ite_eq_right (show x.val ∉ event (ContinuousMap.id Bits) n m from
    fun h' ↦ h ((mem_event _).mpr ((mem_event (ContinuousMap.id Bits)).mp h')))

/-- The row with fixed threshold n. -/
def row (B : Set Bits) (n : ℕ) := test B n '' Ioi n

/-- The rows converge to the identity for any choice of B. -/
theorem converges (B : Set Bits) (n : ℕ) : Converges 0 (row B n) := by
  have ht : Tendsto (test B n) atTop (𝓝 0) := by
    refine IsEmbedding.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun x ↦ ?_)
    suffices h : ∀ᶠ m in atTop, (test B n m).val x = 0 from
      tendsto_const_nhds.congr' (EventuallyEq.symm h)
    by_cases h : ∃ k, n < k ∧ k ∈ support (code B) x
    · obtain ⟨k, hk, hx⟩ := h
      filter_upwards [eventually_gt_atTop k] with m hm
      exact miss fun he ↦ ((mem_event _).mp he).2 k hx ⟨hk, hm⟩
    filter_upwards [eventually_gt_atTop n] with m hm
    exact miss fun he ↦ h ⟨m, hm, ((mem_event _).mp he).1⟩
  intro U hu
  obtain ⟨b, hb⟩ := eventually_atTop.1 (ht.eventually hu)
  refine ((finite_Iio b).image (test B n)).subset ?_
  rintro _ ⟨⟨m, -, rfl⟩, hn⟩
  exact ⟨m, lt_of_not_ge fun hm ↦ hn (hb m hm), rfl⟩

variable (hs : ∀ s : Set ℕ, s.Finite → ∃ b : B, support (code B) b = s)

include hs in
/-- Singleton supports distinguish the target indices. -/
theorem target (he : test B n m = test B p q) : m = q := by
  obtain ⟨x, hx⟩ := hs {m} (finite_singleton m)
  have hv : x ∈ event (code B) n m := by
    rw [mem_event, hx]
    simp
  by_contra hn
  have hw : x ∉ event (code B) p q := by
    rw [mem_event, hx]
    exact fun h ↦ hn (mem_singleton_iff.mp h.1).symm
  have h := hit hv
  rw [he, miss hw] at h
  exact zero_ne_one h

include hs in
private theorem ordered (hn : n < p) (hp : p < m) : test B n m ≠ test B p m := by
  obtain ⟨x, hx⟩ := hs {p, m} ((finite_singleton m).insert p)
  have ha : x ∉ event (code B) n m := by
    rw [mem_event, hx]
    exact fun h ↦ h.2 p (mem_insert _ _) ⟨hn, hp⟩
  have hb : x ∈ event (code B) p m := by
    rw [mem_event, hx]
    simp
  intro he
  have h := miss ha
  rw [he, hit hb] at h
  exact one_ne_zero h

include hs in
/-- Two-element supports distinguish thresholds with a common target. -/
theorem distinguish (hn : n < m) (hp : p < q)
    (he : test B n m = test B p q) : n = p := by
  obtain rfl := target hs he
  exact le_antisymm (le_of_not_gt fun h ↦ ordered hs h hn he.symm)
    (le_of_not_gt fun h ↦ ordered hs h hp he)

include hs in
theorem infinite (n : ℕ) : (row B n).Infinite :=
  (Set.Ioi_infinite n).image (fun _ _ _ _ he ↦ target hs he)

include hs in
theorem disjoint : Pairwise (Disjoint on row B) := by
  intro n p hn
  apply disjoint_left.mpr
  rintro _ ⟨m, hm, rfl⟩ ⟨q, hq, he⟩
  exact hn (distinguish hs hm hq he.symm)

end TopologyByExample.Alpha.TowerGroup
