/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GateParameters
public import Mathlib.Topology.UnitInterval
import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Topology.Order.ProjIcc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Fine grids on finite parameter boxes

In an integer grid of mesh `1/n`, slot `i < M` records parameter `i+1`,
slot `M` records parameter zero, and slot `M+1` records time clipped to
the unit interval. A Lebesgue number lets us fit each cube of a finite
box into a prescribed neighbourhood of some parameter and time in that
box. The parameter and time need not belong to the cube.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Topology Metric
open scoped NNReal unitInterval

noncomputable section

namespace TopologyByExample.Gate.Mesh

private abbrev Euclid (M : ℕ) := Fin (M + 2) → ℝ

private def params (M : ℕ) (x : Euclid M) : Parameters
  | 0 => (x ⟨M, by omega⟩).toNNReal
  | i+1 => if h : i < M then (x ⟨i, by omega⟩).toNNReal else 0

private def decode (M : ℕ) (x : Euclid M) : Parameters × I :=
  (params M x, Set.projIcc 0 1 zero_le_one (x ⟨M + 1, by omega⟩))

private theorem continuous_decode (M : ℕ) : Continuous (decode M) := by
  refine Continuous.prodMk (continuous_pi fun i ↦ ?_) (continuous_projIcc.comp (continuous_apply _))
  cases i with
  | zero => exact continuous_real_toNNReal.comp (continuous_apply _)
  | succ i =>
    by_cases hi : i < M
    · simp only [params, dite_eq_left hi]
      exact continuous_real_toNNReal.comp (continuous_apply _)
    · simp only [params, dite_eq_right hi]
      exact continuous_const

private def place (M n : ℕ) (x : ℕ → ℕ) : Euclid M := fun i ↦ (x i : ℝ) / n

/-- The parameter and time of a lattice vertex. -/
def sample (M n : ℕ) (x : ℕ → ℕ) : Parameters × I := decode M (place M n x)

/-- Sampled parameter zero is read from slot `M`. -/
theorem base (M n : ℕ) (x : ℕ → ℕ) :
    (sample M n x).1 0 = ((x M : ℝ) / n).toNNReal := by
  simp [sample, decode, params, place]

/-- A sampled label parameter is read from the slot immediately before it. -/
theorem label {M n i : ℕ} (x : ℕ → ℕ) (hi : i < M) :
    (sample M n x).1 (i + 1) = ((x i : ℝ) / n).toNNReal := by
  simp [sample, decode, params, place, hi]

/-- A lower time face is sampled at time zero. -/
theorem start {M n : ℕ} {x : ℕ → ℕ} (hx : x (M + 1) = 0) :
    (sample M n x).2 = 0 := by
  apply projIcc_eq_zero.mpr
  simp [place, hx]

/-- An upper time face in a box of side at least one is sampled at time one. -/
theorem finish {M N n : ℕ} {x : ℕ → ℕ} (hn : 0 < n) (hN : 0 < N)
    (hx : x (M + 1) = N * n) : (sample M n x).2 = 1 := by
  apply projIcc_eq_one.mpr
  simp only [place, hx, Nat.cast_mul]
  rw [mul_div_cancel_right₀ _ (Nat.cast_ne_zero.mpr hn.ne')]
  exact_mod_cast hN

private theorem bounded {M N : ℕ} {x : Euclid M} (hx : x ∈ Set.Icc 0 (fun _ ↦ (N : ℝ))) :
    ∀ i, (decode M x).1 i ≤ N := by
  have hb (i : Fin (M + 2)) : (x i).toNNReal ≤ N := by
    simpa using Real.toNNReal_mono (hx.2 i)
  intro i
  cases i with
  | zero => exact hb _
  | succ i =>
    by_cases hi : i < M
    · simpa [decode, params, hi] using hb ⟨i, by omega⟩
    · simp [decode, params, hi]

private theorem near {M n : ℕ} {δ : ℝ} (hd : 0 < δ) (hn : 0 < n)
    (hs : 1 / (n : ℝ) < δ) {x v : ℕ → ℕ}
    (hv : ∀ i, x i ≤ v i ∧ v i ≤ x i + 1) :
    place M n v ∈ ball (place M n x) δ := by
  rw [mem_ball, dist_pi_lt_iff hd]
  intro i
  have hp : (0 : ℝ) < n := by exact_mod_cast hn
  have hle : (x i : ℝ) ≤ v i := by exact_mod_cast (hv i).1
  have hhi : (v i : ℝ) ≤ x i + 1 := by exact_mod_cast (hv i).2
  rw [Real.dist_eq, place, place, ← sub_div, abs_of_nonneg (div_nonneg (sub_nonneg.mpr hle) hp.le)]
  exact lt_of_le_of_lt (div_le_div_of_nonneg_right (by linarith) hp.le) hs

/-- Any prescribed neighbourhoods of the parameters and times suffice to
cover all cubes of a sufficiently fine grid, including their vertices. -/
theorem refine (M N : ℕ) (U : Parameters × I → Set (Parameters × I))
    (h : ∀ w, U w ∈ 𝓝 w) :
    ∃ n : ℕ, 0 < n ∧ ∀ x : ℕ → ℕ, (∀ i, x i ≤ N * n) →
      ∃ w, (∀ i, w.1 i ≤ (N : ℝ≥0)) ∧
        ∀ v : ℕ → ℕ, (∀ i, x i ≤ v i ∧ v i ≤ x i + 1) → sample M n v ∈ U w := by
  let K : Set (Euclid M) := Set.Icc 0 (fun _ ↦ (N : ℝ))
  let V (a : K) := decode M ⁻¹' interior (U (decode M a))
  have ho (a : K) : IsOpen (V a) := isOpen_interior.preimage (continuous_decode M)
  have hc : K ⊆ ⋃ a : K, V a := fun a ha ↦
    Set.mem_iUnion.mpr ⟨⟨a, ha⟩, mem_interior_iff_mem_nhds.mpr (h _)⟩
  obtain ⟨δ, hd, hδ⟩ := lebesgue_number_lemma_of_metric (show IsCompact K from isCompact_Icc) ho hc
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hd
  let n := k + 1
  have hn : 0 < n := Nat.succ_pos _
  have hs : 1 / (n : ℝ) < δ := by simpa [n] using hk
  refine ⟨n, hn, fun x hx ↦ ?_⟩
  have hx' : place M n x ∈ K := by
    refine ⟨fun i ↦ div_nonneg (Nat.cast_nonneg _) (Nat.cast_nonneg _), fun i ↦ ?_⟩
    change (x i : ℝ) / n ≤ N
    exact (div_le_iff₀ (show (0 : ℝ) < n by exact_mod_cast hn)).mpr (by exact_mod_cast hx i)
  obtain ⟨w, hw⟩ := hδ (place M n x) hx'
  exact ⟨decode M w, bounded w.property, fun _ hv ↦ interior_subset (hw (near hd hn hs hv))⟩

end TopologyByExample.Gate.Mesh
