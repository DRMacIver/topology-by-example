/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import TopologyByExample.Theorems.Accessible.Fork

/-!
# Orientation of a composite walk

A reversal in a composite must come either from a reversal of the
outer walk, or from an inner reversal arriving at the endpoints of
a positive fork of the outer walk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.Accessible

/-- The first path reaches a low value, the second a high one.
Neither has reached the other's endpoint. -/
structure Oppose (p q : ℕ → ℤ) (a b : ℕ) : Prop where
  /-- The low endpoint is negative. -/
  low : p a < 0
  /-- The high endpoint is positive. -/
  high : 0 < q b
  /-- The low side stays below the high endpoint. -/
  below : ∀ i ≤ a, p i < q b
  /-- The high side stays above the low endpoint. -/
  above : ∀ i ≤ b, p a < q i

/-- A walk has no negatively oriented departure. -/
def Oriented (u : ℤ → ℤ) : Prop := ∀ a b, ¬ Oppose (right u) (left u) a b

variable {p q : ℕ → ℤ} {u v : ℤ → ℤ} {a b : ℕ}

theorem Oppose.fork (h : Oppose (left u) (right u) a b)
    (hl : Fresh (left u) a) (hr : Fresh (right u) b) : Fork u a b := by
  refine ⟨hl, hr, ?_, ?_⟩
  · rintro ⟨i, hi, he⟩
    exact (h.above _ hi).ne' he
  rintro ⟨i, hi, he⟩
  exact (h.below _ hi).ne he

theorem Oppose.fork' (h : Oppose (right u) (left u) b a)
    (hl : Fresh (left u) a) (hr : Fresh (right u) b) : Fork u a b := by
  refine ⟨hl, hr, ?_, ?_⟩
  · rintro ⟨i, hi, he⟩
    exact (h.below _ hi).ne he
  rintro ⟨i, hi, he⟩
  exact (h.above _ hi).ne' he

theorem Oppose.first (h : Oppose p q a b) :
    ∃ c ≤ a, ∃ d ≤ b, p c = p a ∧ q d = q b ∧
      Fresh p c ∧ Fresh q d ∧ Oppose p q c d := by
  obtain ⟨c, hc, he, hf⟩ := first_visit (seen_self p a)
  obtain ⟨d, hd, he', hf'⟩ := first_visit (seen_self q b)
  exact ⟨c, hc, d, hd, he, he', hf, hf', by
    constructor
    · rw [he]; exact h.low
    · rw [he']; exact h.high
    · intro i hi; rw [he']; exact h.below i (hi.trans hc)
    intro i hi; rw [he]; exact h.above i (hi.trans hd)⟩

theorem oriented_comp (hu : Oriented u) (hv : Walk v)
    (h : ∀ x y, Reverses v x y → Fresh (left u) x → Fresh (right u) y →
      ¬ Oppose (left u) (right u) x y) : Oriented (u ∘ v) := by
  intro a b ho
  let j := right v a
  let k := left v b
  have h₁ : u j < 0 := ho.low
  have h₂ : 0 < u k := ho.high
  have hl (z : ℤ) (hz : z ∈ seen (right v) a) : u z < u k := by
    obtain ⟨i, hi, rfl⟩ := seen_iff.mp hz
    exact ho.below i hi
  have hr (z : ℤ) (hz : z ∈ seen (left v) b) : u j < u z := by
    obtain ⟨i, hi, rfl⟩ := seen_iff.mp hz
    exact ho.above i hi
  have hj : ¬ (min 0 k ≤ j ∧ j ≤ max 0 k) :=
    fun hh ↦ lt_irrefl _ (hr j (hv.left.between hh.1 hh.2))
  have hk : ¬ (min 0 j ≤ k ∧ k ≤ max 0 j) :=
    fun hh ↦ lt_irrefl _ (hl k (hv.right.between hh.1 hh.2))
  rcases (show (0 < j ∧ k < 0) ∨ (j < 0 ∧ 0 < k) by omega) with hsign | hsign
  · apply hu j.natAbs k.natAbs
    have he : right u j.natAbs = u j := by unfold right; congr 1; omega
    have he' : left u k.natAbs = u k := by unfold left; congr 1; omega
    refine ⟨he ▸ h₁, he' ▸ h₂, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · rw [he']
      exact hl _ (hv.right.between (n := a) (by change min 0 j ≤ _; omega)
        (by change _ ≤ max 0 j; omega))
    rw [he]
    exact hr _ (hv.left.between (n := b) (by change min 0 k ≤ _; omega)
      (by change _ ≤ max 0 k; omega))
  have he : left u j.natAbs = u j := by unfold left; congr 1; omega
  have he' : right u k.natAbs = u k := by unfold right; congr 1; omega
  have hp : Oppose (left u) (right u) j.natAbs k.natAbs := by
    refine ⟨he ▸ h₁, he' ▸ h₂, fun i hi ↦ ?_, fun i hi ↦ ?_⟩
    · rw [he']
      exact hl _ (hv.right.between (n := a) (by change min 0 j ≤ _; omega)
        (by change _ ≤ max 0 j; omega))
    rw [he]
    exact hr _ (hv.left.between (n := b) (by change min 0 k ≤ _; omega)
      (by change _ ≤ max 0 k; omega))
  obtain ⟨x, hx, y, hy, hxe, hye, hfx, hfy, heq⟩ := hp.first
  refine h x y ⟨⟨b, hv.left.between ?_ ?_, ?_⟩, a, hv.right.between ?_ ?_, ?_⟩ hfx hfy heq
  · change min 0 k ≤ _; omega
  · change _ ≤ max 0 k; omega
  · exact fun hm ↦ (hr _ hm).ne' (hxe.trans he)
  · change min 0 j ≤ _; omega
  · change _ ≤ max 0 j; omega
  exact fun hm ↦ (hl _ hm).ne (hye.trans he')

end TopologyByExample.Accessible
