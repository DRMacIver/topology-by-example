/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Quantitative
import Mathlib.Tactic.Linarith

/-!
# Explicit sequences of successive detours

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function
open TopologyByExample.PlaneFixed

namespace TopologyByExample.PlanarLipschitz

open scoped NNReal

variable {K : Set ℂ} {f : ℂ → ℂ} {L : ℝ≥0} {q R r α : ℝ}

/-- Successive blocked pairs at a prescribed chain scale. The statement
includes the terminal centre reached after the final pair. -/
theorem Displacement.detours (D : Displacement K f) (hα : 1 < α)
    (hr : 0 < r) (hr' : r ≤ R) (hR : R ≤ D.R) :
    ∃ n : ℕ, 0 < n ∧ ∃ X Y : ℕ → ℂ, ∃ T : ℕ → ℝ,
      T 0 = r ∧ R < T n ∧ X n ∈ K ∧
      ∀ i < n, r ≤ T i ∧ T i ≤ R ∧ X i ∈ K ∧ Y i ∈ K ∧ dist (X i) (Y i) < 2 * T i ∧
        Blocked K D.a r (f (X i)) (f (Y i)) ∧
        (X (i + 1) = f (X i) ∨ X (i + 1) = f (Y i)) ∧
        T (i + 1) = α * dist (f (X i)) (f (Y i)) / 2 := by
  obtain ⟨n, _, _, ht, he⟩ := D.growth hα hr hR
  obtain ⟨X, Y, T, h₀, hₙ, _, hk, hs⟩ := ht.sequences D.maps
  have hn : 0 < n := Nat.pos_of_ne_zero fun hz ↦ by
    subst n
    exact (he.trans_eq hₙ.symm).not_ge (h₀.trans_le hr')
  refine ⟨n, hn, X, Y, T, h₀, he.trans_eq hₙ.symm, (hk _ le_rfl).1, ?_⟩
  intro i hi
  exact ⟨(hk i hi.le).2, (hs i hi).1, (hk i hi.le).1, (hs i hi).2⟩

/-- The Lipschitz case with the exact displacement scale, the upper bound
at every step and the final logarithmic lower bound on the length. -/
theorem logarithmic_detours (hk : IsCompact K) (hc : IsConnected K)
    (ho : IsConnected Kᶜ) (hf : LipschitzOnWith L f K) (hm : MapsTo f K K)
    (hn : ∀ x ∈ K, f x ≠ x) (hq : 1 < q) (hL : (L : ℝ) < q) :
    ∃ a > 0, IsLeast ((fun x ↦ dist x (f x)) '' K) (8 * a) ∧
      ∃ R₀ > 0, ∃ α > 1, α * L < q ∧
      ∀ R ≤ R₀, ∀ r > 0, r ≤ R →
        ∃ n : ℕ, ∃ X Y : ℕ → ℂ, ∃ T : ℕ → ℝ,
          T 0 = r ∧ R < T n ∧ T n ≤ q ^ n * r ∧ Real.log (R / r) / Real.log q < n ∧
          X n ∈ K ∧ ∀ i < n, r ≤ T i ∧ T i ≤ R ∧ X i ∈ K ∧ Y i ∈ K ∧
            dist (X i) (Y i) < 2 * T i ∧ Blocked K a r (f (X i)) (f (Y i)) ∧
            (X (i + 1) = f (X i) ∨ X (i + 1) = f (Y i)) ∧
            T (i + 1) = α * dist (f (X i)) (f (Y i)) / 2 ∧ T (i + 1) ≤ q * T i := by
  obtain ⟨a, ha, hmin, R₀, hR₀, α, hα, hα', h⟩ :=
    logarithmic_trace hk hc ho hf hm hn hq hL
  refine ⟨a, ha, hmin, R₀, hR₀, α, hα, hα', ?_⟩
  intro R hR r hr hr'
  obtain ⟨n, x, t, ht, he, hb, hl⟩ := h _ hR _ hr hr'
  obtain ⟨X, Y, T, h₀, hₙ, _, hx, hs⟩ := ht.sequences hm
  refine ⟨n, X, Y, T, h₀, he.trans_eq hₙ.symm, hₙ.trans_le hb, hl, (hx _ le_rfl).1, ?_⟩
  intro i hi
  obtain ⟨h₁, h₂, hd, hsep, hnext, hu⟩ := hs i hi
  obtain ⟨h₃, h₄⟩ := hx i hi.le
  refine ⟨h₄, h₁, h₃, h₂, hd, hsep, hnext, hu, ?_⟩
  have hdist := (hf.dist_le_mul _ h₃ _ h₂).trans
    (mul_le_mul_of_nonneg_left hd.le L.coe_nonneg)
  linarith [mul_le_mul_of_nonneg_left hdist (zero_le_one.trans hα.le),
    mul_le_mul_of_nonneg_right hα'.le (hr.le.trans h₄)]

end TopologyByExample.PlanarLipschitz
