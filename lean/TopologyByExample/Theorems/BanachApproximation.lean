/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.TietzeExtension
public import Mathlib.Analysis.Normed.Module.Basic
import Mathlib.Analysis.Normed.Group.FunctionSeries
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Topology.Algebra.InfiniteSum.Module

/-!
# Approximate extension into a separable Banach space

Apply Urysohn's lemma to the inverse images of balls with centres
in a fixed dense sequence. A weighted average gives a vector-valued
approximation, with control on the closed subspace alone.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.BanachExtension

variable {X E : Type*} [TopologicalSpace X] [NormalSpace X] {A : Set X}
  [NormedAddCommGroup E]

private theorem weight (hA : IsClosed A) (f : C(A, E)) {ε : ℝ} (hε : 0 < ε) (d : E)
    {b : ℝ} (hb : 0 < b) :
    ∃ w : C(X, ℝ), (∀ x, 0 ≤ w x ∧ w x ≤ b ∧ w x * ‖d‖ ≤ b) ∧
      (∀ a : A, ε ≤ dist (f a) d → w a = 0) ∧
      ∀ a : A, dist (f a) d < ε / 2 → 0 < w a := by
  let V := (Subtype.val : A → X)
  have hV := hA.isClosedEmbedding_subtypeVal
  have hc : Continuous fun a ↦ dist (f a) d := f.continuous.dist continuous_const
  have hd : Disjoint (V '' {a | ε ≤ dist (f a) d}) (V '' {a | dist (f a) d ≤ ε / 2}) := by
    apply disjoint_left.mpr
    rintro _ ⟨x, hx, rfl⟩ ⟨y, hy, he⟩
    obtain rfl := hV.injective he
    exact (half_lt_self hε).not_ge (hx.trans hy)
  obtain ⟨g, h₀, h₁, hg⟩ := exists_continuous_zero_one_of_isClosed
    (hV.isClosedMap _ (isClosed_le continuous_const hc))
    (hV.isClosedMap _ (isClosed_le hc continuous_const)) hd
  have hp : 0 < 1 + ‖d‖ := by positivity
  let t := b / (1 + ‖d‖)
  have ht : 0 < t := div_pos hb hp
  refine ⟨⟨fun x ↦ g x * t, g.continuous.mul continuous_const⟩, fun x ↦ ?_, ?_, ?_⟩
  · have hgt := mul_le_of_le_one_left ht.le (hg x).2
    have hge := mul_nonneg (hg x).1 ht.le
    have hn : g x * t * (1 + ‖d‖) ≤ b := by
      exact (mul_le_mul_of_nonneg_right hgt hp.le).trans_eq (div_mul_cancel₀ b hp.ne')
    change 0 ≤ g x * t ∧ g x * t ≤ b ∧ g x * t * ‖d‖ ≤ b
    rw [mul_add, mul_one] at hn
    exact ⟨hge, le_trans (le_add_of_nonneg_right (mul_nonneg hge (norm_nonneg _))) hn,
      le_trans (le_add_of_nonneg_left hge) hn⟩
  · intro a ha
    change g a * t = 0
    rw [show g a = 0 from h₀ ⟨a, ha, rfl⟩, zero_mul]
  · intro a ha
    change 0 < g a * t
    rwa [show g a = 1 from h₁ ⟨a, ha.le, rfl⟩, one_mul]

variable [NormedSpace ℝ E]

private theorem average_bound {w : ℕ → ℝ} {d : ℕ → E} (hw : ∀ n, 0 ≤ w n)
    (hs : Summable w) (hv : Summable fun n ↦ w n • d n) (hp : 0 < ∑' n, w n)
    {ε : ℝ} {y : E} (ha : ∀ n, ε ≤ dist y (d n) → w n = 0) :
    dist ((∑' n, w n)⁻¹ • ∑' n, w n • d n) y ≤ ε := by
  have bound (n : ℕ) : ‖w n • d n - w n • y‖ ≤ w n * ε := by
    rw [← smul_sub, norm_smul, Real.norm_of_nonneg (hw _), ← dist_eq_norm, dist_comm]
    rcases le_total ε (dist y (d n)) with hn | hn
    · simp [ha n hn]
    exact mul_le_mul_of_nonneg_left hn (hw _)
  have hsum := (hs.mul_right ε).of_nonneg_of_le (fun _ ↦ norm_nonneg _) bound
  rw [dist_eq_norm, ← inv_smul_smul₀ hp.ne' y, ← smul_sub, norm_smul,
    Real.norm_of_nonneg (inv_nonneg.mpr hp.le), inv_mul_le_iff₀ hp]
  rw [← hs.tsum_smul_const, ← hv.tsum_sub (hs.smul_const y), ← hs.tsum_mul_right ε]
  exact (norm_tsum_le_tsum_norm hsum).trans (hsum.tsum_le_tsum bound (hs.mul_right ε))

/-- Every continuous map from a closed set in a normal space to a separable real
Banach space admits global continuous approximations of arbitrary accuracy. -/
theorem approximate [CompleteSpace E] [SeparableSpace E] (hA : IsClosed A) (f : C(A, E))
    {ε : ℝ} (hε : 0 < ε) : ∃ g : C(X, E), ∀ a : A, dist (g a) (f a) ≤ ε := by
  let d := denseSeq E
  choose w hw h₀ h₁ using fun n : ℕ ↦ weight hA f hε (d n)
    (show 0 < ((1 : ℝ) / 2) ^ n by positivity)
  have hb (n : ℕ) (x : X) : ‖w n x‖ ≤ ((1 : ℝ) / 2) ^ n := by
    rw [Real.norm_of_nonneg (hw n x).1]
    exact (hw n x).2.1
  have hb' (n : ℕ) (x : X) : ‖w n x • d n‖ ≤ ((1 : ℝ) / 2) ^ n := by
    rw [norm_smul, Real.norm_of_nonneg (hw n x).1]
    exact (hw n x).2.2
  have hs (x : X) := summable_geometric_two.of_norm_bounded (fun n ↦ hb n x)
  have hs' (x : X) := summable_geometric_two.of_norm_bounded (fun n ↦ hb' n x)
  have hp (a : A) : 0 < ∑' n, w n a := by
    obtain ⟨n, hn⟩ := (denseRange_denseSeq E).exists_dist_lt (f a) (half_pos hε)
    exact (hs a).tsum_pos (fun n ↦ (hw n _).1) n (h₁ n a hn)
  have hc : Continuous fun x ↦ ∑' n, w n x :=
    continuous_tsum (fun n ↦ (w n).continuous) summable_geometric_two hb
  have hc' : Continuous fun x ↦ ∑' n, w n x • d n :=
    continuous_tsum (fun n ↦ (w n).continuous.smul continuous_const) summable_geometric_two hb'
  let r : C(A, ℝ) := ⟨fun a ↦ (∑' n, w n a)⁻¹,
    (hc.comp continuous_subtypeVal).inv₀ fun a ↦ (hp a).ne'⟩
  obtain ⟨g, hg⟩ := r.exists_restrict_eq hA
  refine ⟨⟨_, g.continuous.smul hc'⟩, fun a ↦ ?_⟩
  change dist (g a • ∑' n, w n a • d n) (f a) ≤ ε
  rw [show g a = (∑' n, w n a)⁻¹ from DFunLike.congr_fun hg a]
  exact average_bound (fun n ↦ (hw n _).1) (hs a) (hs' a) (hp a) (fun n ↦ h₀ n a)

end TopologyByExample.BanachExtension
