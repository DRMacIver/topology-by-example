/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedLocalization.RemainderSlaloms

/-!
# Localisation below one bound

*Localisation below one bound* says that `ℵ₁` slaloms of some width `w` capture all functions below
a single function `b` which is much larger than `w`. It follows from bounded localisation, in which
the slaloms of width `w` exist for every bound. It is enough for the theorem of S. Shelah and
J. Steprāns, *Non-trivial automorphisms of `𝒫(ℕ)/[ℕ]^{<ℵ₀}` from variants of small dominating
number* (2015): some autohomeomorphism of `βℕ \ ℕ` is not induced by a self-map of `ℕ`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Filter

namespace TopologyByExample

/-- *Localisation below one bound*: there are functions `w` and `b`, where `b` grows faster than
`2 ^ 2 ^ (k * w)` for each `k`, and `ℵ₁` slaloms of width `w` such that every function below `b` is
captured everywhere by one of them. -/
@[expose] def SetTheory.OneBoundLocalization : Prop :=
  ∃ w b : ℕ → ℕ, (∀ k, ∀ᶠ n in atTop, 2 ^ 2 ^ (k * w n) ≤ b n) ∧
    ∃ S : OmegaOne → ℕ → Finset ℕ, (∀ ξ n, (S ξ n).card ≤ w n) ∧
      ∀ h : ℕ → ℕ, (∀ n, h n ≤ b n) → ∃ ξ, ∀ n, h n ∈ S ξ n

/-- Bounded localisation gives localisation below one bound. -/
theorem SetTheory.BoundedLocalization.oneBoundLocalization (h : SetTheory.BoundedLocalization) :
    SetTheory.OneBoundLocalization := by
  obtain ⟨w, hw⟩ := h
  refine ⟨w, fun n ↦ 2 ^ 2 ^ (n * w n), fun k ↦ ?_, hw _⟩
  filter_upwards [eventually_ge_atTop k] with n hn
  exact Nat.pow_le_pow_right two_pos
    (Nat.pow_le_pow_right two_pos (Nat.mul_le_mul_right _ hn))

/-- Localisation below one bound gives an autohomeomorphism of `ℕ*` which is not induced by any
self-map of `ℕ`. -/
theorem StoneCechRemainder.exists_homeomorph_not_map_of_oneBoundLocalization
    (h : SetTheory.OneBoundLocalization) :
    ∃ h : StoneCechRemainder ≃ₜ StoneCechRemainder,
      ∀ g : ℕ → ℕ, ∃ u : StoneCechRemainder, (h u).val ≠ u.val.map g := by
  obtain ⟨w, b, hb, S, hS, hcatch⟩ := h
  have hw (n : ℕ) : 1 ≤ w n := by
    obtain ⟨ξ, hξ⟩ := hcatch (fun _ ↦ 0) fun n ↦ Nat.zero_le _
    exact (Finset.card_pos.mpr ⟨_, hξ n⟩).trans_le (hS ξ n)
  let f (n : ℕ) : ℕ := (Nat.log 2 (b n)).sqrt
  have hb0 : ∀ᶠ n in atTop, 2 ^ (f n * f n) ≤ b n := by
    filter_upwards [hb 0] with n hn
    exact (Nat.pow_le_pow_right two_pos (Nat.sqrt_le _)).trans
      (Nat.pow_log_le_self 2 (Nat.pos_iff_ne_zero.mp ((Nat.two_pow_pos _).trans_le hn)))
  refine exists_homeomorph_not_map_of_slaloms (f := f) (b := b) (fun k ↦ ?_)
    (hb0.mono fun n hn ↦ (Nat.pow_le_pow_right two_pos (Nat.le_mul_self _)).trans hn)
    (hb0.mono fun n hn ↦ ?_) hS fun h hh ↦ ?_
  · filter_upwards [hb (4 * k)] with n hn
    refine Nat.le_sqrt.mpr ?_
    rw [← pow_add]
    refine (Nat.pow_le_pow_right two_pos ?_).trans (Nat.le_log_of_pow_le one_lt_two hn)
    nlinarith [hw n, Nat.mul_le_mul_left k (hw n)]
  · refine le_trans ?_ hn
    rw [pow_mul]
    exact Nat.pow_le_pow_left Nat.lt_two_pow_self.le _
  · obtain ⟨ξ, hξ⟩ := hcatch (fun n ↦ min (h n) (b n)) fun n ↦ min_le_right _ _
    refine ⟨ξ, hh.mono fun n hn ↦ ?_⟩
    simpa [min_eq_left hn.le] using hξ n

end TopologyByExample
