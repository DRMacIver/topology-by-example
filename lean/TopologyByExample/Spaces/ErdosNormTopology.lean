/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompleteErdos

/-!
# Recovering norm convergence from coordinates and norms in ℓ²

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section
open Set Filter Topology
open scoped ENNReal

namespace TopologyByExample.CompleteErdos

/-- The truncation to a finite set of coordinates. -/
def finiteHead (s : Finset ℕ) (x : Ambient) : Ambient := ∑ i ∈ s, lp.single 2 i (x i)

/-- Pointwise convergence implies norm convergence of every finite truncation. -/
theorem tendsto_finiteHead {ι : Type*} {l : Filter ι} (u : ι → Ambient) (x : Ambient)
    (h : ∀ i, Tendsto (fun n ↦ u n i) l (𝓝 (x i))) (s : Finset ℕ) :
    Tendsto (fun n ↦ finiteHead s (u n)) l (𝓝 (finiteHead s x)) := by
  apply tendsto_finsetSum
  intro i _
  exact ((lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 2) i).continuous.tendsto _).comp (h i)

/-- The squared norm of the tail is determined by the full norm and the finite head. -/
theorem norm_tail_sq (s : Finset ℕ) (x : Ambient) :
    ‖x - finiteHead s x‖ ^ 2 = ‖x‖ ^ 2 - ∑ i ∈ s, ‖x i‖ ^ 2 := by
  simpa [finiteHead] using lp.norm_compl_sum_single
    (by norm_num : 0 < (2 : ℝ≥0∞).toReal) x s

/-- Coordinate convergence together with norm convergence controls every tail norm. -/
theorem tendsto_tail_norm {ι : Type*} {l : Filter ι} (u : ι → Ambient) (x : Ambient)
    (h : ∀ i, Tendsto (fun n ↦ u n i) l (𝓝 (x i)))
    (hn : Tendsto (fun n ↦ ‖u n‖) l (𝓝 ‖x‖)) (s : Finset ℕ) :
    Tendsto (fun n ↦ ‖u n - finiteHead s (u n)‖) l (𝓝 ‖x - finiteHead s x‖) := by
  have hs : Tendsto (fun n ↦ ∑ i ∈ s, ‖u n i‖ ^ 2) l (𝓝 (∑ i ∈ s, ‖x i‖ ^ 2)) :=
    tendsto_finsetSum s fun i _ ↦ (h i).norm.pow 2
  have ht : Tendsto (fun n ↦ ‖u n - finiteHead s (u n)‖ ^ 2)
      l (𝓝 (‖x - finiteHead s x‖ ^ 2)) := by
    simpa only [norm_tail_sq] using (hn.pow 2).sub hs
  simpa only [Real.sqrt_sq_eq_abs, abs_norm] using ht.sqrt

/-- In real ℓ², coordinate convergence and convergence of norms imply norm convergence. -/
theorem tendsto_of_coordinates_and_norm {ι : Type*} {l : Filter ι}
    (u : ι → Ambient) (x : Ambient)
    (h : ∀ i, Tendsto (fun n ↦ u n i) l (𝓝 (x i)))
    (hn : Tendsto (fun n ↦ ‖u n‖) l (𝓝 ‖x‖)) : Tendsto u l (𝓝 x) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  have htr := (lp.hasSum_single (by norm_num : (2 : ℝ≥0∞) ≠ ⊤) x).tendsto_sum_nat
  have hsmall : ∀ᶠ n in atTop, ‖x - finiteHead (Finset.range n) x‖ < ε / 4 := by
    have hh := (htr.const_sub x).norm
    simpa [finiteHead] using hh.eventually_lt_const (by simpa using (show 0 < ε / 4 by positivity))
  obtain ⟨N, hN⟩ := hsmall.exists
  have htail := (tendsto_tail_norm u x h hn (Finset.range N)).eventually_lt_const
    (show ‖x - finiteHead (Finset.range N) x‖ < ε / 3 by linarith)
  have hhead : ∀ᶠ n in l,
      ‖finiteHead (Finset.range N) (u n) - finiteHead (Finset.range N) x‖ < ε / 3 := by
    have hh := ((tendsto_finiteHead u x h (Finset.range N)).sub_const
      (finiteHead (Finset.range N) x)).norm
    simpa using hh.eventually_lt_const (by simpa using (show 0 < ε / 3 by positivity))
  filter_upwards [htail, hhead] with n ht hh
  rw [dist_eq_norm]
  have he : u n - x = (u n - finiteHead (Finset.range N) (u n)) +
      (finiteHead (Finset.range N) (u n) - finiteHead (Finset.range N) x) +
      (finiteHead (Finset.range N) x - x) := by abel
  rw [he]
  have hb := norm_add_le (u n - finiteHead (Finset.range N) (u n))
    (finiteHead (Finset.range N) (u n) - finiteHead (Finset.range N) x)
  have hc := norm_add_le
    ((u n - finiteHead (Finset.range N) (u n)) +
      (finiteHead (Finset.range N) (u n) - finiteHead (Finset.range N) x))
    (finiteHead (Finset.range N) x - x)
  rw [norm_sub_rev (finiteHead (Finset.range N) x) x] at hc
  linarith

end TopologyByExample.CompleteErdos
