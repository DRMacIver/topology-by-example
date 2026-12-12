/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChenLocalization
public import Mathlib.Algebra.Order.Archimedean.Real.Basic
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Tactic.Linarith

/-!
# Height bounds and a cofinal family of masks

The number of letters that may be omitted decreases as height increases.
A small drop in height allows a union of several masks on the tail.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter
open Cardinal hiding univ
open scoped Ordinal

namespace TopologyByExample.Chen

/-- One plus the allowed number of omitted letters. -/
def cap (t : ℝ) (j : ℕ) : ℕ := 2 ^ ⌊(1 - t) * j⌋₊

/-- Compatibility of omissions with a positive height. -/
def Fits (t : ℝ) (A : Mask) : Prop := ∀ j, (A j).card < cap t j


/-- Lower heights permit more omissions. -/
theorem cap_anti {s t : ℝ} (hst : s ≤ t) (j : ℕ) : cap t j ≤ cap s j :=
  Nat.pow_le_pow_right (by decide)
    (Nat.floor_mono (mul_le_mul_of_nonneg_right (sub_le_sub_left hst _) (by positivity)))

/-- Even the highest level permits the empty mask. -/
theorem cap_pos (t : ℝ) (j : ℕ) : 0 < cap t j := by unfold cap; positivity

/-- The bound at any nonnegative height fits the localization width. -/
theorem cap_le {t : ℝ} (ht : 0 ≤ t) (j : ℕ) : cap t j ≤ 2 ^ j := by
  simpa [cap] using cap_anti ht j

/-- A positive height gap absorbs an exponential factor with a smaller exponent. -/
theorem gap {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ j, 2 ^ (j / m) * cap t j ≤ cap s j := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.mpr hst)
  refine ⟨n + 1, Nat.succ_pos _, fun j ↦ ?_⟩
  unfold cap
  rw [← pow_add]
  apply Nat.pow_le_pow_right (by decide)
  apply Nat.le_floor
  have hdiv : (↑(j / (n + 1)) : ℝ) ≤ ↑j * (1 / (↑n + 1)) := by
    simpa [div_eq_mul_inv] using (Nat.cast_div_le (α := ℝ) (m := j) (n := n+1))
  rw [Nat.cast_add]
  refine (add_le_add (hdiv.trans (mul_le_mul_of_nonneg_left hn.le (Nat.cast_nonneg _)))
    (Nat.floor_le (mul_nonneg (sub_nonneg.mpr ht) (Nat.cast_nonneg j)))).trans ?_
  exact le_of_eq (by ring)

/-- On a tail, a drop in height at least doubles the capacity. -/
theorem double {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∀ᶠ j in atTop, 2 * cap t j ≤ cap s j := by
  obtain ⟨m, hm, h⟩ := gap hst ht
  filter_upwards [eventually_ge_atTop m] with j hj
  apply le_trans _ (h j)
  apply Nat.mul_le_mul_right
  have h1 : 1 ≤ j / m := (Nat.le_div_iff_mul_le hm).mpr (by simpa)
  simpa using Nat.pow_le_pow_right (n := 2) (by decide) h1

/-- Bound the size of a union of a bounded family of masks. -/
theorem union_lt {α : Type} {S : Finset α} {j c n : ℕ}
    (A : α → Finset (Letter j)) (hc : 0 < c) (hn : 0 < n)
    (hs : S.card ≤ n) (ha : ∀ i ∈ S, (A i).card < c) :
    (S.biUnion A).card < n * c := by
  have h := Finset.card_biUnion_le_card_mul S A (c - 1) (fun i hi ↦ by
    have := ha i hi
    omega)
  exact lt_of_le_of_lt (h.trans (Nat.mul_le_mul_right _ hs))
    (Nat.mul_lt_mul_of_pos_left (by omega) hn)

/-- A small collection of masks suffices after a fixed drop in height. -/
theorem cofinal {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ R : Stage → Mask, (∀ a, Fits s (R a)) ∧
      ∀ A, Fits t A → ∃ a, ∀ᶠ j in atTop, A j ⊆ R a j := by
  obtain ⟨m, hm, hg⟩ := gap hst ht
  obtain ⟨F, hw, hf⟩ := localization m hm
  let B := fun a j ↦ (F a j).filter fun E ↦ E.card < cap t j
  refine ⟨fun a j ↦ (B a j).biUnion id, fun a j ↦ ?_, fun A hA ↦ ?_⟩
  · apply lt_of_lt_of_le _ (hg j)
    apply union_lt id (cap_pos _ _) (by positivity)
    · exact (Finset.card_filter_le _ _).trans (hw a j)
    · exact fun E he ↦ (Finset.mem_filter.mp he).2
  · obtain ⟨a, ha⟩ := hf A
    refine ⟨a, ?_⟩
    filter_upwards [ha] with j hj
    exact fun l hl ↦ Finset.mem_biUnion.mpr ⟨A j, Finset.mem_filter.mpr ⟨hj, hA j⟩, hl⟩

/-- The data indexing a reference mask. -/
abbrev Key := ℚ × ℚ × Stage

/-- The mask covering a family of configurations from below in the order. -/
def refMask (b : Key) : Mask :=
  if h : (b.1 : ℝ) < b.2.1 ∧ (b.2.1 : ℝ) ≤ 1 then (cofinal h.1 h.2).choose b.2.2
  else fun _ ↦ ∅

/-- For any prescribed loss of height one reference covers the original tail. -/
theorem reference {s t : ℝ} (hst : s < t) (ht : t ≤ 1) {A : Mask} (hA : Fits t A) :
    ∃ b, Fits s (refMask b) ∧ ∀ᶠ j in atTop, A j ⊆ refMask b j := by
  obtain ⟨u, hsu, hut⟩ := exists_rat_btwn hst
  obtain ⟨v, huv, hvt⟩ := exists_rat_btwn hut
  have hv := hvt.le.trans ht
  obtain ⟨a, ha⟩ := (cofinal huv hv).choose_spec.2 A fun j ↦
    (hA j).trans_le (cap_anti hvt.le j)
  have he : refMask (u,v,a) = (cofinal huv hv).choose a := by
    simp [refMask, huv, hv]
  refine ⟨(u,v,a), ?_⟩
  rw [he]
  exact ⟨fun j ↦ ((cofinal huv hv).choose_spec.1 a j).trans_le (cap_anti hsu.le j), ha⟩


/-- One reference can absorb successive masks on increasingly late tails. -/
theorem diagonal {s t : ℝ} (hst : s < t) (ht : t ≤ 1) :
    ∃ m : ℕ, 0 < m ∧ ∀ A : ℕ → Mask, (∀ i, Fits t (A i)) →
      ∃ b, Fits s (refMask b) ∧
        ∀ᶠ j in atTop, ∀ i, m * i ≤ j → A i j ⊆ refMask b j := by
  obtain ⟨u, hsu, hut⟩ := exists_between hst
  obtain ⟨m, hm, hg⟩ := gap hut ht
  refine ⟨m, hm, fun A hA ↦ ?_⟩
  let B : Mask := fun j ↦ (Finset.range (j / m + 1)).biUnion fun i ↦ A i j
  have hb : Fits u B := by
    intro j
    apply lt_of_lt_of_le _ (hg j)
    apply union_lt (fun i ↦ A i j) (cap_pos _ _) (by positivity)
    · rw [Finset.card_range]
      exact Nat.lt_two_pow_self
    · exact fun i _ ↦ hA i j
  obtain ⟨b, hfit, he⟩ := reference hsu (hut.le.trans ht) hb
  refine ⟨b, hfit, ?_⟩
  filter_upwards [he] with j hj
  intro i hi l hl
  have hij := (Nat.le_div_iff_mul_le hm).mpr (Nat.mul_comm m i ▸ hi)
  exact hj (Finset.mem_biUnion.mpr ⟨i, Finset.mem_range.mpr (Nat.lt_succ_of_le hij), hl⟩)

end TopologyByExample.Chen
