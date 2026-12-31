/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RandomGuess.Stage

/-!
# Assigning slots by initial segments

Use the longest initial segment whose length and code are both at most the budget.
Eventually the budget permits any fixed initial segment. This both separates two
different reals and gives a countable family of tests isolating any member of a finite set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.MeasuredModel.Slots

open RandomGuess Encodable PartitionTight Filter

variable {Z Y : Set ℕ} {q i : ℕ} {c : Str}

/-- The maximum length of a prefix within budget. -/
def depth (Z : Set ℕ) (q : ℕ) : ℕ :=
  Nat.findGreatest (fun n ↦ encode (seg (pt Z) n) ≤ q) q

/-- The slot chosen for a real at a place. -/
def slot (Z : Set ℕ) (q : ℕ) : ℕ := encode (seg (pt Z) (depth Z q))

theorem slot_le (Z : Set ℕ) (q : ℕ) : slot Z q ≤ q :=
  Nat.findGreatest_spec (P := fun n ↦ encode (seg (pt Z) n) ≤ q) (Nat.zero_le q)
    (show encode (seg (pt Z) 0) ≤ q from Nat.zero_le q)

/-- An arithmetic description of the graph. -/
theorem slot_eq : slot Z q = i ↔
    ∃ c : Str, Pre Z c ∧ c.length ≤ q ∧ encode c = i ∧ i ≤ q ∧
      ∀ d : Str, Pre Z d → d.length ≤ q → encode d ≤ q → d.length ≤ c.length := by
  constructor
  · rintro rfl
    refine ⟨_, pre_iff.mpr (by simp), ?_, rfl, slot_le _ _, fun d hd hq he ↦ ?_⟩
    · rw [length_seg]
      exact Nat.findGreatest_le _
    rw [length_seg]
    exact Nat.le_findGreatest hq (by rwa [← pre_iff.mp hd])
  · rintro ⟨c, hc, hl, rfl, he, hd⟩
    have h₁ : c.length ≤ depth Z q := Nat.le_findGreatest hl (by rwa [← pre_iff.mp hc])
    have h₂ := hd (seg (pt Z) (depth Z q)) (pre_iff.mpr (by simp))
      (by rw [length_seg]; exact Nat.findGreatest_le _) (slot_le _ _)
    rw [length_seg] at h₂
    rw [slot, le_antisymm h₂ h₁, ← pre_iff.mp hc]

theorem eventually_depth (Z : Set ℕ) (k : ℕ) : ∀ᶠ q in atTop, k ≤ depth Z q := by
  filter_upwards [eventually_ge_atTop k, eventually_ge_atTop (encode (seg (pt Z) k))]
    with q hq he
  exact Nat.le_findGreatest hq he

/-- A test compares the string with a coded prefix. -/
def Matches (c : Str) (i : ℕ) : Prop := ∃ d : Str, encode d = i ∧ c <+: d

theorem eventually_matches (c : Str) (Z : Set ℕ) :
    ∀ᶠ q in atTop, Matches c (slot Z q) ↔ Pre Z c := by
  filter_upwards [eventually_depth Z c.length] with q hq
  rw [pre_iff]
  refine ⟨?_, fun h ↦ ⟨_, rfl, h ▸ ?_⟩⟩
  · rintro ⟨d, hd, hc⟩
    have he : d = seg (pt Z) (depth Z q) := encode_injective hd
    exact eq_seg (he ▸ hc)
  · exact seg_prefix _ hq

/-- All sufficiently long prefixes distinguish different reals. -/
theorem eventually_not_pre (hne : Z ≠ Y) :
    ∀ᶠ n in atTop, ¬ Pre Y (seg (pt Z) n) := by
  obtain ⟨i, hi⟩ : ∃ i, ¬ (i ∈ Z ↔ i ∈ Y) := not_forall.mp fun h ↦ hne (Set.ext h)
  filter_upwards [eventually_gt_atTop i] with n hn h
  have hZ : Pre Z (seg (pt Z) n) := pre_iff.mpr (by simp)
  have hl : i < (seg (pt Z) n).length := by simpa
  exact hi ((hZ i hl).symm.trans (h i hl))

/-- Distinct reals eventually choose different slots. -/
theorem eventually_ne (hne : Z ≠ Y) :
    ∀ᶠ q in atTop, slot Z q ≠ slot Y q := by
  obtain ⟨k, hk⟩ := (eventually_not_pre hne).exists
  filter_upwards [eventually_matches (seg (pt Z) k) Z, eventually_matches (seg (pt Z) k) Y]
    with q hZ hY he
  rw [he] at hZ
  exact hk (hY.mp (hZ.mpr (pre_iff.mpr (by simp))))

end TopologyByExample.Forcing.MeasuredModel.Slots
