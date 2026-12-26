/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Accessible.Drawing
public import TopologyByExample.Theorems.Accessible.Smooth
import Mathlib.Tactic.Linarith

/-!
# Arbitrarily fine drawings of slow oriented walks

Each interval of radius four around a domain vertex is drawn into an
arbitrarily small ball around the smoothed label. The size requirement
on the walk's speed is uniform in the number of vertices drawn.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.Accessible

variable {L R : Track} {δ η : ℝ} {m : ℕ}

private theorem choose_scale (L R : Track) (m : ℕ) (hδ : 0 < δ) :
    ∃ η : ℝ, 0 < η ∧ ∀ x : ℝ, 0 ≤ x → x ≤ (m : ℝ) + 4 →
      η * L.rate x < δ ∧ η * R.rate x < δ := by
  let y := (m : ℝ) + 4
  let d := max (L.rate y) (R.rate y) + 1
  have hd : 0 < d := by
    have hl := L.rate_nonneg (show 0 ≤ y by unfold y; positivity)
    unfold d
    linarith [le_max_left (L.rate y) (R.rate y)]
  refine ⟨δ / d, div_pos hδ hd, fun x _ hx ↦ ?_⟩
  have ht : max (L.rate y) (R.rate y) < d := lt_add_one _
  have hl := (L.strict.monotone hx).trans_lt ((le_max_left _ _).trans_lt ht)
  have hr := (R.strict.monotone hx).trans_lt ((le_max_right _ _).trans_lt ht)
  constructor
  · exact (mul_lt_mul_of_pos_left hl (div_pos hδ hd)).trans_eq (div_mul_cancel₀ _ hd.ne')
  exact (mul_lt_mul_of_pos_left hr (div_pos hδ hd)).trans_eq (div_mul_cancel₀ _ hd.ne')

private theorem sides {A B : ℕ → ℝ} (hδ : 0 < δ) (hl : Tracks A m δ L)
    (hr : Tracks B m δ R) (ho : ∀ t, L.pos t ≤ R.pos t) :
    ∃ F : Chart, ∀ i ≤ m, ∀ x : ℝ, 0 ≤ x → (i : ℝ) ≤ x + 4 → x ≤ (i : ℝ) + 4 →
      dist (F.fn (-x, 0)) (A i, 0) < 12 * δ ∧ dist (F.fn (x, 0)) (B i, 0) < 12 * δ := by
  obtain ⟨η, hη, hh⟩ := choose_scale L R m hδ
  refine ⟨draw L R η ho hη, fun i hi x hx ha hb ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := hh x hx (hb.trans (by gcongr))
  have h₃ := mul_nonneg hη.le (L.rate_nonneg hx)
  have h₄ := mul_nonneg hη.le (R.rate_nonneg hx)
  obtain ⟨hl₁, hl₂⟩ := abs_le.mp (hl i hi x hx ha hb)
  obtain ⟨hr₁, hr₂⟩ := abs_le.mp (hr i hi x hx ha hb)
  rw [draw_left ho hη hx, draw_right ho hη hx]
  simp only [Prod.dist_eq, Real.dist_eq, max_lt_iff, abs_lt]
  constructor <;> constructor <;> constructor <;> linarith

private theorem across {A B : ℕ → ℝ} (ha : A 0 = 0) (hb : B 0 = 0)
    (hδ : 0 < δ) {F : Chart}
    (hf : ∀ i ≤ m, ∀ x : ℝ, 0 ≤ x → (i : ℝ) ≤ x + 4 → x ≤ (i : ℝ) + 4 →
      dist (F.fn (-x, 0)) (A i, 0) < 12 * δ ∧ dist (F.fn (x, 0)) (B i, 0) < 12 * δ)
    (i : ℕ) (hi : i ≤ m) (x : ℝ) :
    (|x - -(i : ℝ)| ≤ 4 → dist (F.fn (x, 0)) (A i, 0) < 32 * δ) ∧
    (|x - (i : ℝ)| ≤ 4 → dist (F.fn (x, 0)) (B i, 0) < 32 * δ) := by
  have h₀ : ∀ x : ℝ, |x| ≤ 4 → dist (F.fn (x, 0)) (0, 0) < 12 * δ := by
    intro y hy
    obtain ⟨h₁, h₂⟩ := abs_le.mp hy
    rcases le_total 0 y with hh | hh
    · simpa [hb] using (hf 0 (Nat.zero_le _) y hh (by simp; linarith) (by simpa)).2
    simpa [ha] using (hf 0 (Nat.zero_le _) (-y) (by linarith)
      (by simp; linarith) (by simp; linarith)).1
  have hi' : 0 ≤ (i : ℝ) := by positivity
  constructor
  · intro hx
    obtain ⟨h₁, h₂⟩ := abs_le.mp hx
    rcases le_total x 0 with h | h
    · have ht := (hf i hi (-x) (by linarith) (by linarith) (by linarith)).1
      rw [neg_neg] at ht
      linarith
    have ht := (hf i hi 0 le_rfl (by linarith) (by linarith)).1
    rw [neg_zero, F.fix 0 le_rfl] at ht
    calc
      _ ≤ _ := dist_triangle _ ((0,0) : Plane) _
      _ < _ := by linarith [h₀ x (abs_le.mpr ⟨by linarith, by linarith⟩)]
  intro hx
  obtain ⟨h₁, h₂⟩ := abs_le.mp hx
  rcases le_total 0 x with h | h
  · linarith [(hf i hi x h (by linarith) (by linarith)).2]
  have ht := (hf i hi 0 le_rfl (by linarith) (by linarith)).2
  rw [F.fix 0 le_rfl] at ht
  calc
    _ ≤ _ := dist_triangle _ ((0,0) : Plane) _
    _ < _ := by linarith [h₀ x (abs_le.mpr ⟨by linarith, by linarith⟩)]

/-- The shadowing estimate on the axis, with speed chosen before the walk. -/
theorem tracking {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ (u : ℤ → ℤ), Slow u N 4 → Oriented u → ∀ m : ℕ, ∃ F : Chart,
      ∀ i : ℤ, i.natAbs ≤ m → ∃ a : ℝ, |a - (u i : ℝ)| ≤ 2 ∧
        ∀ x : ℝ, |x - (i : ℝ)| ≤ 4 → dist (F.fn (x, 0)) (a, 0) < ε := by
  let δ := ε / 32
  have hδ : 0 < δ := by unfold δ; positivity
  obtain ⟨N, hN⟩ := exists_nat_gt (4 / δ)
  have h : 4 < δ * N := by rw [mul_comm]; exact (div_lt_iff₀ hδ).mp hN
  refine ⟨2 * N, fun u hu ho m ↦ ?_⟩
  obtain ⟨A, hA⟩ := smooth hu.paced.1 hδ h
  obtain ⟨B, hB⟩ := smooth hu.paced.2 hδ h
  obtain ⟨L, R, hl, hr, hlr⟩ := ordered_tracks hδ (smooth_ordered hu ho hA hB)
    hA.zero hB.zero hA.step hB.step m
  obtain ⟨F, hf⟩ := sides hδ hl hr hlr
  refine ⟨F, fun i hi ↦ ?_⟩
  have hk := across hA.zero hB.zero hδ hf i.natAbs hi
  have he : 32 * δ = ε := by unfold δ; ring
  rcases le_total i 0 with h' | h'
  · have he' : -(i.natAbs : ℤ) = i := by omega
    refine ⟨A i.natAbs, by simpa only [left, he'] using hA.near i.natAbs, fun x hx ↦ ?_⟩
    rw [← he]
    have hcast : -(i.natAbs : ℝ) = (i : ℝ) := by
      simpa only [Int.cast_neg, Int.cast_natCast] using congrArg (Int.cast : ℤ → ℝ) he'
    exact (hk x).1 (by rwa [hcast])
  have he' : (i.natAbs : ℤ) = i := by omega
  refine ⟨B i.natAbs, by simpa only [right, he'] using hB.near i.natAbs, fun x hx ↦ ?_⟩
  rw [← he]
  have hcast : (i.natAbs : ℝ) = (i : ℝ) := by
    simpa only [Int.cast_natCast] using congrArg (Int.cast : ℤ → ℝ) he'
  exact (hk x).2 (by rwa [hcast])

end TopologyByExample.Accessible
