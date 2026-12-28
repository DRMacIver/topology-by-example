/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Capture.Signs.Certificates.Ticket
public import TopologyByExample.Forcing.Capture.Signs.Certificates.Frequency

/-!
# Isolating the coordinates with small atoms

If a coordinate has a large atom, pass to that atom and remove the
coordinate. The number of such steps is bounded by the original length
of the tuple. Each step can use the final threshold.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing.CaptureSmall

namespace Ticket

variable {β κ : Type*} {q d j D : ℕ} {u : Ticket q j} {x : Index q j → β → κ}
  {s : Finset β}

/-- Constant on all live rows at coordinates outside `s`. -/
def Stable (u : Ticket q j) (x : Index q j → β → κ) (s : Finset β) : Prop :=
  ∀ i ∉ s, ∀ a ∈ u.live, ∀ b ∈ u.live, x a i = x b i

/-- No heavy atoms at the remaining coordinates. -/
def Light (u : Ticket q j) (x : Index q j → β → κ) (s : Finset β) (D : ℕ) : Prop :=
  ∀ i ∈ s, ∀ y, ¬ Code.Many u.live (w D j) fun a ↦ x a i = y

theorem Light.bound (h : u.Light x s D) (hu : u.live.Nonempty) :
    ∀ i ∈ s, ∀ y, (Mass.onSet hu).avg (fun a ↦ bit (x a i = y)) ≤ 1 / (w D j : ℝ) :=
  fun i hi y ↦ le_of_not_ge (fun hh ↦ h i hi y ((many_iff hu (w_pos _ _)).mpr hh))

theorem Valid.weaken (h : u.Valid d) (hd : d ≤ D) : u.Valid D := by
  obtain ⟨⟨hc, hz, ha, hm, hn, hreg⟩, he, hr⟩ := h
  refine ⟨⟨hc, hz, ha, hm, hn, fun C hs hh ↦ hreg _ hs (hh.trans ?_)⟩, he, hr⟩
  exact Nat.mul_le_mul_left _ (w_anti hd j)

theorem Valid.thin (h : u.Valid d) (hd : d + s.card ≤ D) (hj : D ≤ j)
    (hs : u.Stable x s) :
    ∃ v : Ticket q j, ∃ t ⊆ s, v.Valid D ∧ v.row = u.row ∧ v.live ⊆ u.live ∧
      v.Stable x t ∧ v.Light x t D := by
  classical
  induction hn : s.card using Nat.strong_induction_on generalizing d s u with
  | ind n ih =>
    by_cases ht : u.Light x s D
    · exact ⟨u, s, Finset.Subset.refl _, h.weaken (by omega), rfl,
        Finset.Subset.refl _, hs, ht⟩
    unfold Light at ht
    push Not at ht
    obtain ⟨i, hi, y, C, hc, hcard, he⟩ := ht
    have hh := Finset.card_pos.mpr (show s.Nonempty from ⟨i, hi⟩)
    have h₁ : d + 1 ≤ D := by omega
    obtain ⟨E, hE⟩ := h.restrict (h₁.trans hj) hc
      (hcard.trans (Nat.mul_le_mul_left _ (w_anti h₁ j)))
    have hk : (s.erase i).card + 1 = n := (Finset.card_erase_add_one hi).trans hn
    have hs' : Stable {u with live := C, exc := E} x (s.erase i) := by
      intro k hne a ha b hb
      by_cases hki : k = i
      · rw [hki, he a ha, he b hb]
      exact hs k (fun hl ↦ hne (Finset.mem_erase.mpr ⟨hki, hl⟩)) a (hc ha) b (hc hb)
    obtain ⟨v, t, ht, hv, hr, hsub, hst, hlt⟩ :=
      ih _ (show (s.erase i).card < n by omega) hE (by omega) hs' rfl
    exact ⟨v, t, ht.trans (Finset.erase_subset _ _), hv, hr, hsub.trans hc, hst, hlt⟩

end Ticket

end TopologyByExample.Forcing.CaptureSmall
