/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Expansion
public import TopologyByExample.Spaces.Hoehn.Lines
import Mathlib.Tactic.Linarith

/-!
# Reading the ranks along an expanded edge

Every checkpoint has a blue mark immediately before it. Among three such marks
at heights one quarter, five eighths and one, no two can share a rank. Therefore
the checkpoints cannot all have the same rank. This supplies the departure
condition used in the rigidity theorem.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

open OdSpace

variable {F : T → T} {x y z v : T} {d : Arm} {t : ℝ} {i j k n : ℕ}

namespace Ranks

open Classical in
/-- Colour of an outer rank. The unused ranks have an arbitrary colour. -/
def colour (R : Ranks F) (k : ℤ) : Arm :=
  if h : ∃ d, ∃ x, Reach F x ∧ (R.r x : ℤ) = k ∧ Outer (F x) d then h.choose else 0

theorem colour_outer (R : Ranks F) (hx : Reach F x) (hd : Outer (F x) d) :
    R.colour (R.r x) = d := by
  have h : ∃ i, ∃ y, Reach F y ∧ (R.r y : ℤ) = R.r x ∧ Outer (F y) i := ⟨_, _, hx, rfl, hd⟩
  rw [colour, dite_eq_left h]
  obtain ⟨y, hy, he, hi⟩ := h.choose_spec
  exact (R.respect hy hx (by omega) hi).unique hd

end Ranks

namespace Traversal

variable (e : Traversal F x y d t) (hx : Reach F x) (R : Ranks (fold n ∘ F))

include hx

theorem walk_adj (hj : j < 2 * last n d) :
    Neighbor (R.r (e.walk n j)) (R.r (e.walk n (j + 1))) := by
  rcases e.walk_step hj with h | h
  · exact R.step (e.walk_reach hx hj.le) h
  · exact (R.step (e.walk_reach hx hj) h).symm

theorem mark_colour (hj : j ≤ last n d) :
    R.colour (R.r (e.walk n (2 * j))) = (word n d j).arm :=
  R.colour_outer (e.walk_reach hx (by omega)) (e.walk_outer hj)

theorem mark_ne (hj : j ≤ last n d) (hk : k ≤ last n d)
    (he : (word n d j).arm ≠ (word n d k).arm) :
    R.r (e.walk n (2 * j)) ≠ R.r (e.walk n (2 * k)) := by
  intro h
  exact he (by rw [← e.mark_colour hx R hj, ← e.mark_colour hx R hk, h])

theorem mark_stride (hj : j < last n d) (he : (word n d j).arm ≠ (word n d (j + 1)).arm) :
    Stride (R.r (e.walk n (2 * j))) (R.r (e.walk n (2 * (j + 1)))) := by
  have hne := e.mark_ne hx R hj.le (k := j + 1) hj he
  have h₁ := R.step (e.walk_reach hx (by omega)) (e.walk_left hj)
  have h₂ := R.step (e.walk_reach hx (by omega)) (e.walk_right hj)
  unfold Neighbor at h₁ h₂
  unfold Stride
  omega

omit hx in
private theorem prev_letter (d : Arm) (hi : i ≤ blocks n) (hj : j ≤ 2) :
    word n d (check n d i - j) = stem n i j := by
  cases i with
  | zero => exact word_lead d (by unfold lead; omega)
  | succ i =>
    have h := depth_lower d (show i < blocks n by omega)
    exact word_back (show i < blocks n by omega) (by omega)

omit hx in
private theorem prev_pos (n : ℕ) (d : Arm) (i : ℕ) : 2 < check n d i := by
  have h := lead_le_check n d i
  unfold lead at h
  omega

private theorem prev_stride (hi : i ≤ blocks n) :
    Stride (R.r (e.walk n (2 * (check n d i - 1)))) (R.r (e.walk n (2 * check n d i))) := by
  have hp := prev_pos n d i
  have hl := check_lt_last d hi
  have he : check n d i - 1 + 1 = check n d i := by omega
  have h := e.mark_stride hx R (show check n d i - 1 < last n d by omega)
  rw [he] at h
  exact h (by rw [prev_letter d hi (by omega), word_check d hi, stem_arm]; decide)

omit hx in
private theorem prev_mark (hi : i ≤ blocks n) :
    (fold n ∘ F) (e.walk n (2 * (check n d i - 1))) = leg blue (1 + shade n i) := by
  have hp := prev_pos n d i
  have hl := check_lt_last d hi
  rw [e.walk_mark (by omega), height, ite_eq_right (by omega), prev_letter d hi (by omega)]
  rfl

private theorem prev_difference (hi : i ≤ blocks n) (hj : j ≤ blocks n)
    (he : R.r (e.walk n (2 * (check n d i - 1))) = R.r (e.walk n (2 * (check n d j - 1)))) :
    shade n j - shade n i < 1 / 3 := by
  have hp := prev_pos n d i
  have hl := check_lt_last d hi
  have hl' := check_lt_last d hj
  have h₀ : check n d i - 2 + 1 = check n d i - 1 := by omega
  have h₁ := e.walk_right (show check n d i - 2 < last n d by omega)
  rw [h₀] at h₁
  have h₂ := e.walk_left (show check n d i - 1 < last n d by omega)
  refine R.radial (e.walk_reach hx (by omega)) (e.walk_reach hx (by omega)) h₁ h₂ ?_ he.symm
    ⟨(shade_pos _ _).le, shade_le _ _⟩ ⟨(shade_pos _ _).le, shade_le _ _⟩
    (e.prev_mark hi) (e.prev_mark hj)
  have h₃ := e.prev_stride hx R hi
  have h₄ := e.mark_stride hx R (show check n d i - 2 < last n d by omega)
  rw [h₀] at h₄
  specialize h₄ (by rw [prev_letter d hi le_rfl, prev_letter d hi (by omega), stem_arm, stem_arm]
                    decide)
  have h₅ := e.mark_ne hx R (j := check n d i - 2) (k := check n d i) (by omega) hl.le
    (by rw [prev_letter d hi le_rfl, stem_arm, word_check d hi]; decide)
  have h₆ := R.step (e.walk_reach hx (by omega)) h₁
  have h₇ := R.step (e.walk_reach hx (by omega)) h₂
  have h₈ := R.step (e.walk_reach hx (by omega))
    (e.walk_left (show check n d i - 2 < last n d by omega))
  have h₉ := R.step (e.walk_reach hx (by omega))
    (e.walk_right (show check n d i - 1 < last n d by omega))
  rw [show check n d i - 1 + 1 = check n d i by omega] at h₉
  unfold Stride at h₃ h₄
  unfold Neighbor at h₆ h₇ h₈ h₉
  omega

private theorem escape :
    ∃ i < blocks n, R.r (e.walk n (2 * check n d i)) = R.r (e.walk n (2 * lead n)) ∧
      R.r (e.walk n (2 * check n d (i + 1))) ≠ R.r (e.walk n (2 * lead n)) := by
  by_contra! hn
  have hall (k : ℕ) (hk : k ≤ blocks n) :
      R.r (e.walk n (2 * check n d k)) = R.r (e.walk n (2 * lead n)) := by
    induction k with
    | zero => rfl
    | succ k ih => exact hn k hk (ih (by omega))
  have h₀ : 0 ≤ blocks n := Nat.zero_le _
  have h₁ : 2 ^ n ≤ blocks n := by unfold blocks; omega
  have h₂ : blocks n ≤ blocks n := le_rfl
  have st (k : ℕ) (hk : k ≤ blocks n) :
      Stride (R.r (e.walk n (2 * (check n d k - 1)))) (R.r (e.walk n (2 * lead n))) := by
    have h := e.prev_stride hx R hk
    rw [hall _ hk] at h
    exact h
  have ne {a b : ℕ} (ha : a ≤ blocks n) (hb : b ≤ blocks n)
      (h : 1 / 3 ≤ shade n b - shade n a) :
      R.r (e.walk n (2 * (check n d a - 1))) ≠ R.r (e.walk n (2 * (check n d b - 1))) :=
    fun he ↦ h.not_gt (e.prev_difference hx R ha hb he)
  have ne₁ := ne h₀ h₁ (by rw [shade_zero, shade_half]; norm_num)
  have ne₂ := ne h₀ h₂ (by rw [shade_zero, shade_last]; norm_num)
  have ne₃ := ne h₁ h₂ (by rw [shade_half, shade_last]; norm_num)
  have s₀ := st _ h₀
  have s₁ := st _ h₁
  have s₂ := st _ h₂
  unfold Stride at s₀ s₁ s₂
  omega

/-- The reading induced by ranks on the expanded component. -/
def reading (e : Traversal F x y d t) (hx : Reach F x) (R : Ranks (fold n ∘ F)) :
    Reading n d R.colour where
  pos j := R.r (e.walk n (2 * j))
  mark _ hj := e.mark_colour hx R hj
  next _ hj := e.mark_stride hx R hj
  escape := by
    obtain ⟨i, hi, he, hne⟩ := e.escape hx R
    exact ⟨i, hi, congrArg (Nat.cast : ℕ → ℤ) he, fun h ↦ hne (Int.ofNat_inj.mp h)⟩

theorem rigid {a : Arm} {u : ℝ} (e' : Traversal F z v a u) (hz : Reach F z)
    (h : R.r y = R.r v) (h' : R.r (e.walk n 2) = R.r (e'.walk n 2)) : d = a := by
  apply (e.reading hx R).rigidity (e'.reading hz R)
  · simpa [reading] using h
  · simpa [reading] using h'

end Traversal

end TopologyByExample.Hoehn
