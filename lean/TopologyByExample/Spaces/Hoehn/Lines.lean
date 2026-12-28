/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Hoehn.Words

/-!
# Straight portions of a turning word in a chain

A reading records the positions of the outer marks on a line. Distinct consecutive
colours force a two-step stride, since the intervening vertex is at the hub.
Distinct colours two letters apart forbid reversing such a stride.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Hoehn

/-- Two unit steps in a single direction. -/
def Stride (r s : ℤ) : Prop := r + 2 = s ∨ s + 2 = r

/-- Position after `j` strides, increasing for `true` and decreasing for `false`. -/
def along (k : ℤ) (b : Bool) (j : ℕ) : ℤ :=
  if b then k + 2 * (j : ℤ) else k - 2 * (j : ℤ)

@[simp] theorem along_zero (k : ℤ) (b : Bool) : along k b 0 = k := by
  simp [along]

private theorem straight {p : ℕ → ℤ} {N : ℕ} (hp : 0 < N)
    (adj : ∀ i < N, Stride (p i) (p (i + 1)))
    (skip : ∀ i, i + 2 ≤ N → p i ≠ p (i + 2)) :
    ∃ b, ∀ j ≤ N, p j = along (p 0) b j := by
  obtain ⟨b, hb⟩ : ∃ b, p 1 = along (p 0) b 1 := by
    have hz : Stride (p 0) (p 1) := adj 0 hp
    rcases hz with h | h
    · exact ⟨true, by simp [along]; omega⟩
    · exact ⟨false, by simp [along]; omega⟩
  refine ⟨b, ?_⟩
  intro j hj
  induction j using Nat.twoStepInduction with
  | zero => simp
  | one => exact hb
  | more i ih ih' =>
    specialize ih (by omega)
    specialize ih' (by omega)
    have hs := skip i hj
    have ha : Stride (p (i + 1)) (p (i + 2)) := adj (i + 1) (by omega)
    unfold Stride at ha
    cases b <;> simp [along] at ih ih' ⊢ <;> omega

/-- A reading records the ranks assigned to the letters. At least one block
starting at the first checkpoint rank must come back at a different rank. -/
structure Reading (n : ℕ) (d : Arm) (colour : ℤ → Arm) where
  /-- Rank on the line at each successive outer mark. -/
  pos : ℕ → ℤ
  mark : ∀ j ≤ last n d, colour (pos j) = (word n d j).arm
  next : ∀ j < last n d, (word n d j).arm ≠ (word n d (j + 1)).arm →
    Stride (pos j) (pos (j + 1))
  escape : ∃ i < blocks n, pos (check n d i) = pos (lead n) ∧
    pos (check n d (i + 1)) ≠ pos (lead n)

namespace Reading

variable {n i : ℕ} {d : Arm} {colour : ℤ → Arm} (R : Reading n d colour)

private theorem segment {k N : ℕ} (hp : 0 < N) (hlen : k + N ≤ last n d)
    (hdiff : ∀ i j, i < j → j ≤ i + 2 → j ≤ N →
      (word n d (k + i)).arm ≠ (word n d (k + j)).arm) :
    ∃ b, ∀ j ≤ N, R.pos (k + j) = along (R.pos k) b j := by
  let p (i : ℕ) := R.pos (k + i)
  refine straight (p := p) hp ?_ ?_
  · intro i hi
    exact R.next _ (by omega) (hdiff i (i + 1) (by omega) (by omega) hi)
  · intro i hi he
    have he' := congrArg colour he
    unfold p at he'
    rw [R.mark _ (by omega), R.mark _ (by omega)] at he'
    exact hdiff i (i + 2) (by omega) le_rfl hi he'

private theorem cyclic_diff {i j : ℕ} (h : i < j) (h' : j ≤ i + 2) : cyclic i ≠ cyclic j := by
  rcases show j = i + 1 ∨ j = i + 2 by omega with rfl | rfl
  · exact cyclic_next _
  · exact cyclic_skip _

private theorem lead_arm (d : Arm) {i : ℕ} (hi : 0 < i) (hl : i ≤ lead n) :
    (word n d i).arm = cyclic (lead n - i) := by
  have hw := word_lead d (show lead n - i < lead n by omega)
  rw [Nat.sub_sub_self hl] at hw
  rw [hw, stem_arm]

/-- The initial straight passage, from the terminal marker to checkpoint zero. -/
theorem front : ∃ b, ∀ j ≤ lead n, R.pos j = along (R.pos 0) b j := by
  have hl : 0 < lead n := by unfold lead; omega
  have h := R.segment (k := 0) hl (by simpa using (lead_lt_last n d).le)
  simp only [Nat.zero_add] at h
  apply h
  intro i j hij hij' hj
  rw [lead_arm d (by omega) hj]
  by_cases hi : i = 0
  · rw [hi, word_zero]
    exact (cyclic_ne_terminal _).symm
  · rw [lead_arm d (by omega) (by omega)]
    exact (cyclic_diff (by omega) (by omega)).symm

private theorem out_half (hi : i < blocks n) :
    ∃ b, ∀ j ≤ depth n d i,
      R.pos (check n d i + j) = along (R.pos (check n d i)) b j := by
  have hl := depth_lower d hi
  have hc := check_lt_last d (show i + 1 ≤ blocks n from hi)
  rw [check_succ] at hc
  apply R.segment (by omega) (by omega)
  intro p q hp hq h
  rw [word_out hi (by omega), word_out hi h, stem_arm, stem_arm]
  exact cyclic_diff hp hq

private theorem back_arm (hi : i < blocks n) {j : ℕ} (hj : j ≤ depth n d i) :
    (word n d (check n d i + depth n d i + j)).arm = cyclic (depth n d i - j) := by
  have hw := word_back hi (show depth n d i - j ≤ depth n d i from Nat.sub_le _ _)
  rw [check_succ, show check n d i + 2 * depth n d i - (depth n d i - j) =
    check n d i + depth n d i + j by omega] at hw
  rw [hw, stem_arm]

private theorem back_half (hi : i < blocks n) :
    ∃ b, ∀ j ≤ depth n d i, R.pos (check n d i + depth n d i + j) =
      along (R.pos (check n d i + depth n d i)) b j := by
  have hl := depth_lower d hi
  have hc := check_lt_last d (show i + 1 ≤ blocks n from hi)
  rw [check_succ] at hc
  apply R.segment (by omega) (by omega)
  intro p q hp hq h
  rw [back_arm hi (by omega), back_arm hi h]
  exact (cyclic_diff (by omega) (by omega)).symm

private theorem escape_colours :
    ∃ i < blocks n, ∃ b,
      (∀ j ≤ depth n d i, colour (along (R.pos (lead n)) b j) = cyclic j) ∧
      colour (along (R.pos (lead n)) b (depth n d i + 1)) = cyclic (depth n d i - 1) := by
  obtain ⟨i, hi, hk, hne⟩ := R.escape
  obtain ⟨b, hb⟩ := R.out_half hi
  obtain ⟨c, hc⟩ := R.back_half hi
  have hl := depth_lower d hi
  have ht := check_lt_last d (show i + 1 ≤ blocks n from hi)
  rw [check_succ] at ht hne
  have he := hc _ le_rfl
  rw [show check n d i + depth n d i + depth n d i = check n d i + 2 * depth n d i by omega,
    hb _ le_rfl, hk] at he
  have hbc : b = c := by
    cases b <;> cases c <;> simp [along] at he ⊢ <;> omega
  subst c
  refine ⟨i, hi, b, ?_, ?_⟩
  · intro j hj
    rw [← hk, ← hb _ hj, R.mark _ (by omega), word_out hi hj, stem_arm]
  · have h1 := hc 1 (by omega)
    rw [hb _ le_rfl, hk] at h1
    have h2 : R.pos (check n d i + depth n d i + 1) =
        along (R.pos (lead n)) b (depth n d i + 1) := by
      cases b <;> simp [along] at h1 ⊢ <;> omega
    rw [← h2, R.mark _ (by omega), back_arm hi (by omega)]

private theorem outgoing {b : Bool} (hf : ∀ j ≤ lead n, R.pos j = along (R.pos 0) b j) :
    ∃ i < blocks n,
      (∀ j ≤ depth n d i, colour (along (R.pos (lead n)) b j) = cyclic j) ∧
      colour (along (R.pos (lead n)) b (depth n d i + 1)) = cyclic (depth n d i - 1) := by
  obtain ⟨i, hi, c, h, h'⟩ := R.escape_colours
  suffices he : c = b by exact ⟨i, hi, he ▸ h, he ▸ h'⟩
  by_contra hne
  have hl := depth_lower d hi
  have hu := depth_lt_lead n d i
  have he : along (R.pos (lead n)) c (depth n d i + 1) =
      R.pos (lead n - (depth n d i + 1)) := by
    rw [hf _ (Nat.sub_le _ _), hf _ le_rfl]
    cases b <;> cases c <;> simp [along] at hne ⊢ <;> omega
  rw [he, R.mark _ (by have := lead_lt_last n d; omega), word_lead _ hu, stem_arm] at h'
  exact cyclic_diff (by omega) (by omega) h'.symm

/-- Two readings on the same line, starting in the same place and direction,
encode the same input arm. -/
theorem rigidity {e : Arm} (S : Reading n e colour) (h₀ : R.pos 0 = S.pos 0)
    (h₁ : R.pos 1 = S.pos 1) : d = e := by
  have hl : 1 ≤ lead n := by unfold lead; omega
  obtain ⟨b, hb⟩ := R.front
  obtain ⟨c, hc⟩ := S.front
  rw [hb 1 hl, hc 1 hl, h₀] at h₁
  have hbc : b = c := by
    cases b <;> cases c <;> simp [along] at h₁ ⊢ <;> omega
  subst c
  obtain ⟨i, hi, ha, ha'⟩ := R.outgoing hb
  obtain ⟨j, hj, hs, hs'⟩ := S.outgoing hc
  have he : R.pos (lead n) = S.pos (lead n) := by rw [hb _ le_rfl, hc _ le_rfl, h₀]
  rw [he] at ha ha'
  rcases lt_trichotomy (depth n d i) (depth n e j) with h | h | h
  · have := depth_lower d hi
    rw [hs _ h] at ha'
    exact False.elim (cyclic_diff (by omega) (by omega) ha'.symm)
  · exact depth_injective h
  · have := depth_lower e hj
    rw [ha _ h] at hs'
    exact False.elim (cyclic_diff (by omega) (by omega) hs'.symm)

end Reading

end TopologyByExample.Hoehn
