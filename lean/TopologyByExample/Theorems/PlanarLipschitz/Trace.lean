/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlanarLipschitz.Chains

/-!
# A finite succession of blocked image pairs

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Metric Function

namespace TopologyByExample.PlanarLipschitz

/-- A trace starts at a point of the continuum at scale `r`. It continues
through a nearby pair whose images are blocked, passing to either image
and scaling the new radius in proportion to their separation. -/
inductive Trace (K : Set ℂ) (f : ℂ → ℂ) (a r α R : ℝ) : ℕ → ℂ → ℝ → Prop
  /-- Any point of the continuum is a possible start. -/
  | start {x : ℂ} (hx : x ∈ K) : Trace K f a r α R 0 x r
  /-- One more blocked image pair. -/
  | next {n : ℕ} {x y z : ℂ} {t u : ℝ} (before : Trace K f a r α R n x t)
      (ht : t ≤ R) (hy : y ∈ K) (hd : dist x y < 2 * t)
      (hb : Blocked K a r (f x) (f y)) (hz : z = f x ∨ z = f y)
      (hu : u = α * dist (f x) (f y) / 2) (hr : r < u) : Trace K f a r α R (n + 1) z u

variable {K : Set ℂ} {f : ℂ → ℂ} {a r α R t : ℝ} {x : ℂ} {n : ℕ}

namespace Trace

theorem radius (h : Trace K f a r α R n x t) : r ≤ t := by
  cases h with
  | start => exact le_rfl
  | next _ _ _ _ _ _ _ hr => exact hr.le

theorem mem (h : Trace K f a r α R n x t) (hf : MapsTo f K K) : x ∈ K := by
  induction h with
  | start hx => exact hx
  | next _ _ hy _ _ hz _ _ ih =>
    rcases hz with rfl | rfl
    · exact hf ih
    · exact hf hy

/-- The set of radii occurring at a point after any finite number of steps. -/
def occurs (K : Set ℂ) (f : ℂ → ℂ) (a r α R : ℝ) (x : ℂ) (t : ℝ) : Prop :=
  ∃ n, Trace K f a r α R n x t

theorem initial (hx : x ∈ K) : occurs K f a r α R x r := ⟨0, start hx⟩

theorem lower (h : occurs K f a r α R x t) : r ≤ t := h.choose_spec.radius

/-- The same trace written as explicit sequences of centres, partner
points and radii, with an extra terminal centre and radius. -/
theorem sequences (h : Trace K f a r α R n x t) (hf : MapsTo f K K) :
    ∃ X Y : ℕ → ℂ, ∃ T : ℕ → ℝ,
      T 0 = r ∧ T n = t ∧ X n = x ∧ (∀ i ≤ n, X i ∈ K ∧ r ≤ T i) ∧
      ∀ i < n, T i ≤ R ∧ Y i ∈ K ∧ dist (X i) (Y i) < 2 * T i ∧
        Blocked K a r (f (X i)) (f (Y i)) ∧
        (X (i + 1) = f (X i) ∨ X (i + 1) = f (Y i)) ∧
        T (i + 1) = α * dist (f (X i)) (f (Y i)) / 2 := by
  induction h with
  | @start x hx =>
    exact ⟨fun _ ↦ x, fun _ ↦ x, fun _ ↦ r, rfl, rfl, rfl,
      fun _ _ ↦ ⟨hx, le_rfl⟩, fun i hi ↦ (Nat.not_lt_zero i hi).elim⟩
  | @next n x y z t u h ht hy hd hb hz hu hr ih =>
    obtain ⟨X, Y, T, h₀, hn, hx, ha, hs⟩ := ih
    refine ⟨fun i ↦ if i ≤ n then X i else z, fun i ↦ if i < n then Y i else y,
      fun i ↦ if i ≤ n then T i else u, ?_, ?_, ?_, ?_, ?_⟩
    · exact (ite_eq_left (Nat.zero_le n)).trans h₀
    · exact ite_eq_right (Nat.not_succ_le_self _)
    · exact ite_eq_right (Nat.not_succ_le_self _)
    · intro i _
      by_cases hi : i ≤ n
      · simpa only [ite_eq_left hi] using ha i hi
      · simp only [ite_eq_right hi]
        exact ⟨hz.elim (fun e ↦ e.symm ▸ hf (h.mem hf)) (fun e ↦ e.symm ▸ hf hy), hr.le⟩
    · intro i hi
      by_cases h' : i < n
      · simpa only [ite_eq_left h'.le, ite_eq_left h', ite_eq_left (Nat.succ_le_of_lt h')]
          using hs i h'
      · have hi' : i = n := by omega
        subst i
        simp only [ite_eq_left le_rfl, ite_eq_right (Nat.lt_irrefl _),
          ite_eq_right (Nat.not_succ_le_self _), hn, hx]
        exact ⟨ht, hy, hd, hb, hz, hu⟩

end Trace

end TopologyByExample.PlanarLipschitz
