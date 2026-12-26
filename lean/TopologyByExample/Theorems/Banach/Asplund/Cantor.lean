/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.Perfect
import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Continuous binary coordinates on a space with a preperfect subset

Starting with a nonempty set without isolated points, split each of
finitely many patterns into two by a continuous function which is locally
constant near two prescribed finite sets. This gives a sequence of
continuous unit-ball functions realizing every finite binary pattern.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Banach

variable {K : Type*} [TopologicalSpace K] [CompactSpace K] [T2Space K]

private theorem exists_plateau {s t : Set K} (hs : IsClosed s) (ht : IsClosed t)
    (hd : Disjoint s t) :
    ∃ f : C(K, ℝ), ‖f‖ ≤ 1 ∧ (∀ x ∈ s, ∀ᶠ y in 𝓝 x, f y = 0) ∧
      ∀ x ∈ t, ∀ᶠ y in 𝓝 x, f y = 1 := by
  obtain ⟨g, hgs, hgt, _⟩ := exists_continuous_zero_one_of_isClosed hs ht hd
  let f : C(K, ℝ) := ⟨fun x ↦ min 1 (max 0 (3 * g x - 1)), by fun_prop⟩
  refine ⟨f, (ContinuousMap.norm_le _ zero_le_one).mpr (fun x ↦ ?_), fun x hx ↦ ?_, fun x hx ↦ ?_⟩
  · rw [Real.norm_eq_abs, abs_le]
    exact ⟨(neg_nonpos.mpr zero_le_one).trans (le_min zero_le_one (le_max_left _ _)),
      min_le_left _ _⟩
  · have hl : g x < 1 / 3 := (show g x = 0 from hgs hx).trans_lt (by norm_num)
    filter_upwards [g.continuous.continuousAt.eventually (gt_mem_nhds hl)] with y hy
    change g y < 1 / 3 at hy
    exact (congrArg (min (1 : ℝ)) (max_eq_left (by linarith : 3 * g y - 1 ≤ 0))).trans
      (min_eq_right zero_le_one)
  · have hl : 2 / 3 < g x := (show g x = 1 from hgt hx) ▸ (by norm_num : (2 : ℝ) / 3 < 1)
    filter_upwards [g.continuous.continuousAt.eventually (lt_mem_nhds hl)] with y hy
    change 2 / 3 < g y at hy
    exact min_eq_left ((show 1 ≤ 3 * g y - 1 by linarith).trans (le_max_right _ _))

private def realizes (s : Set K) (n : ℕ) (f : ℕ → C(K, ℝ)) : Prop :=
  ∀ a : Fin n → Bool, ∃ x ∈ s, ∀ᶠ z in 𝓝 x, ∀ i : Fin n, f i.val z = if a i then 1 else 0

private theorem extend_realizes {s : Set K} (hp : Preperfect s)
    (n : ℕ) (f : ℕ → C(K, ℝ)) (hf : realizes s n f) :
    ∃ g : ℕ → C(K, ℝ), realizes s (n + 1) g ∧ ‖g n‖ ≤ 1 ∧ ∀ i < n, g i = f i := by
  choose x hx hx' using hf
  have pair (a : Fin n → Bool) : ∃ y ∈ s, y ≠ x a ∧
      ∀ᶠ z in 𝓝 y, ∀ i : Fin n, f i.val z = if a i then 1 else 0 := by
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hp _ (hx a)) _
      (hx' a).eventually_nhds
    exact ⟨y, hys, hne, hy⟩
  choose y hy hne hy' using pair
  have hd : Disjoint (range x) (range y) := by
    refine disjoint_left.mpr ?_
    rintro _ ⟨a, rfl⟩ ⟨b, hab⟩
    have he : a = b := by
      funext i
      have heq := (hy' b).self_of_nhds i
      rw [hab, (hx' a).self_of_nhds i] at heq
      cases ha : a i <;> cases hb : b i <;> simp_all only [Bool.false_eq_true,
        ↓reduceIte, one_ne_zero, zero_ne_one]
    exact hne b (he ▸ hab)
  obtain ⟨u, hu, hux, huy⟩ := exists_plateau (finite_range x).isClosed (finite_range y).isClosed hd
  let g (i : ℕ) := if i = n then u else f i
  have hold (i : ℕ) (hi : i < n) : g i = f i := by simp [g, hi.ne]
  refine ⟨g, ?_, by simpa [g] using hu, hold⟩
  intro a
  let b (i : Fin n) := a i.castSucc
  have ht : ∃ w ∈ s, (∀ᶠ z in 𝓝 w, ∀ i : Fin n, f i.val z = if b i then 1 else 0) ∧
      ∀ᶠ z in 𝓝 w, u z = if a (Fin.last n) then 1 else 0 := by
    cases he : a (Fin.last n)
    · exact ⟨x b, hx b, hx' b, hux _ (mem_range_self b)⟩
    · exact ⟨y b, hy b, hy' b, huy _ (mem_range_self b)⟩
  obtain ⟨w, hw, hw', hw''⟩ := ht
  refine ⟨w, hw, ?_⟩
  filter_upwards [hw', hw''] with z hz hz'
  intro i
  refine Fin.lastCases ?_ (fun j ↦ ?_) i
  · simpa [g] using hz'
  · rw [Fin.val_castSucc, hold _ j.isLt]
    exact hz j

/-- A nonempty preperfect subset supports every binary pattern on each finite
initial segment of a single sequence of continuous unit-ball functions. -/
theorem exists_binary_coordinates {s : Set K} (hs : s.Nonempty) (hp : Preperfect s) :
    ∃ f : ℕ → C(K, ℝ), (∀ i, ‖f i‖ ≤ 1) ∧ ∀ (a : ℕ → Bool) (n : ℕ),
      ∃ x ∈ s, ∀ i < n, f i x = if a i then 1 else 0 := by
  let A (n : ℕ) := {f : ℕ → C(K, ℝ) // realizes s n f}
  have step (n : ℕ) (u : A n) : ∃ v : A (n + 1), ‖v.val n‖ ≤ 1 ∧
      ∀ i < n, v.val i = u.val i := by
    obtain ⟨g, hg, hh⟩ := extend_realizes hp n _ u.property
    exact ⟨⟨g, hg⟩, hh⟩
  choose next hnext hprev using step
  obtain ⟨x₀, hx₀⟩ := hs
  let init : A 0 := ⟨0, fun _ ↦ ⟨x₀, hx₀, Eventually.of_forall fun _ i ↦ Fin.elim0 i⟩⟩
  let u : (n : ℕ) → A n := Nat.rec (motive := A) init next
  let f (i : ℕ) := (u (i + 1)).val i
  have he (i n : ℕ) (h : i < n) : f i = (u n).val i := by
    induction n, h using Nat.le_induction with
    | base => rfl
    | succ n hn ih => exact ih.trans (hprev n (u n) i hn).symm
  refine ⟨f, fun i ↦ hnext i (u i), fun a n ↦ ?_⟩
  obtain ⟨x, hx, ha⟩ := (u n).property (fun i ↦ a i.val)
  refine ⟨x, hx, fun i hi ↦ ?_⟩
  rw [he i n hi]
  exact ha.self_of_nhds ⟨i, hi⟩

end TopologyByExample.Banach
