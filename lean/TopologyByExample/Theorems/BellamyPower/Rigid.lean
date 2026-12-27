/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.BellamyPower.Connected
public import TopologyByExample.Theorems.BellamyPower.Lift

/-!
# The tower admits only constant maps from continua with real lifts

At a first varying coordinate the real lift takes a rational value. A
target was chosen with exactly this initial segment. From this coordinate
onwards no rule can be free anywhere on the image, since a spiral cannot
be lifted across a zero of its denominator. Thus the rest of the target
prefix is forced, a contradiction.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.BellamyPower

variable {X : Type*} [TopologicalSpace X] [PreconnectedSpace X]

private theorem hit_angle (h : Lifts X) {f : X → Circle} (hf : Continuous f)
    {a b : X} (hne : f a ≠ f b) : ∃ x k, f x = Circle.exp (angles k) := by
  obtain ⟨g, hg⟩ := h f hf
  have hne' : g a ≠ g b := fun he ↦ hne (by rw [← hg, ← hg, he])
  have hlt (x y : X) (he : g x < g y) : ∃ u k, f u = Circle.exp (angles k) := by
    obtain ⟨r, hl, hr⟩ := exists_rat_btwn he
    obtain ⟨k, rfl⟩ := angles_surjective r
    obtain ⟨u, hu⟩ := intermediate_value_univ x y g.continuous ⟨hl.le, hr.le⟩
    exact ⟨u, k, by rw [← hg, hu]⟩
  exact hne'.lt_or_gt.elim (hlt a b) (hlt b a)

omit [TopologicalSpace X] [PreconnectedSpace X] in
private theorem before_first {f : X → Tower} {j : ℕ}
    (h : ∀ i < j, ∀ x y, (f x).val i = (f y).val i)
    {a b : X} (hne : (f a).val j ≠ (f b).val j) (x : X) :
    ∀ i < j, (f x).val i = target (j - 1) i := by
  cases j with
  | zero => exact fun i hi ↦ False.elim (Nat.not_lt_zero i hi)
  | succ j =>
    have he (y : X) : gap j (f y).val = gap j (f x).val :=
      gap_congr fun i hi ↦ h i (Nat.lt_succ_of_le hi) y x
    have hz : gap j (f x).val = 0 := by
      by_contra hn
      apply hne
      rw [(f a).property j (by rwa [he a]), (f b).property j (by rwa [he b]), he a, he b]
    exact fun i hi ↦ gap_zero.mp hz i (Nat.le_of_lt_succ hi)

private theorem forced {f : X → Tower} (h : Lifts X) (hf : Continuous f)
    {j : ℕ} {a b : X} (hne : (f a).val j ≠ (f b).val j)
    (n : ℕ) (hn : j ≤ n) (x : X) : gap n (f x).val ≠ 0 := by
  intro hz
  have hg : Continuous (fun u ↦ gap n (f u).val) :=
    (continuous_gap n).comp hf.subtypeVal
  have hc : Continuous (fun u ↦ (f u).val (n + 1)) :=
    (continuous_apply _).comp hf.subtypeVal
  have he := h.spiral hg hc (fun u ↦ (f u).property n) hz
  exact hne ((gap_zero.mp (he a) j hn).trans (gap_zero.mp (he b) j hn).symm)

private theorem follow_target {z : Tower} {j n : ℕ}
    (h : ∀ i ≤ j, z.val i = target n i) (hn : ∀ i, j ≤ i → gap i z.val ≠ 0) :
    ∀ i ≤ n, z.val i = target n i := by
  intro i
  induction i using Nat.strong_induction_on with
  | ind i ih =>
    intro hi
    rcases le_or_gt i j with he | he
    · exact h i he
    cases i with
    | zero => exact False.elim (Nat.not_lt_zero j he)
    | succ i =>
      have hg : gap i z.val = gap i (target n) :=
        gap_congr fun k hk ↦ ih k (Nat.lt_succ_of_le hk) (Nat.le_succ_of_le hk |>.trans hi)
      have hu := hn i (Nat.le_of_lt_succ he)
      rw [z.property i hu, rule_target hi (hg ▸ hu), hg]

/-- A preconnected space whose circle-valued maps all lift to the real
line has no nonconstant continuous map into the tower. -/
theorem tower_constant (h : Lifts X) (f : X → Tower) (hf : Continuous f) :
    ∀ u v, f u = f v := by
  suffices hv : ∀ j, ∀ u v, (f u).val j = (f v).val j from
    fun u v ↦ Subtype.ext (funext fun j ↦ hv j u v)
  intro j
  induction j using Nat.strong_induction_on with
  | ind j ih =>
    intro a b
    by_contra hne
    have hc : Continuous (fun u ↦ (f u).val j) := (continuous_apply j).comp hf.subtypeVal
    obtain ⟨x, k, he⟩ := hit_angle h hc hne
    have hpre : ∀ i ≤ j, (f x).val i = target (Nat.pair j k) i := by
      intro i hi
      rcases hi.eq_or_lt with rfl | hi
      · exact he.trans (target_at _ _).symm
      rw [before_first ih hne x i hi, target_before hi]
    have hg := forced h hf hne
    exact hg _ (Nat.left_le_pair j k) x
      (gap_zero.mpr (follow_target hpre (fun i hi ↦ hg i hi x)))

end TopologyByExample.BellamyPower
