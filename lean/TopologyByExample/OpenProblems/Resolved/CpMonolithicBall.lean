/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
import Mathlib.Topology.ContinuousMap.Bounded.Normed
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas

/-!
# A uniform ball for one piece of a countable cover

Work in the Banach space of bounded continuous functions. Baire's theorem
puts a ball inside the uniform closure of one piece. Translating and
rescaling gives a pointwise embedding whose preimage of that piece
approximates every function bounded by two.

This file was written by Codex (OpenAI's GPT-6 model) working under the direction
of Evgenii Pavlov.
-/

noncomputable section

open Set Topology
open scoped BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.CpMonolithic

variable {X : Type} [TopologicalSpace X]

private def forward (c : X →ᵇ ℝ) (s : ℝ) (f : CpSpace X) : CpSpace X :=
  ⟨fun x ↦ c x + s * f.val x, c.continuous.add (continuous_const.mul f.property)⟩

private def back (c : X →ᵇ ℝ) (s : ℝ) (f : CpSpace X) : CpSpace X :=
  ⟨fun x ↦ (f.val x - c x) / s, (f.property.sub c.continuous).div_const s⟩

private theorem back_forward (c : X →ᵇ ℝ) {s : ℝ} (hs : 0 < s) (f : CpSpace X) :
    back c s (forward c s f) = f := by
  refine Subtype.ext (funext fun x ↦ ?_)
  change (c x + s * f.val x - c x) / s = f.val x
  rw [add_sub_cancel_left, mul_div_cancel_left₀ _ hs.ne']

private theorem forward_back (c : X →ᵇ ℝ) {s : ℝ} (hs : 0 < s) (f : CpSpace X) :
    forward c s (back c s f) = f := by
  refine Subtype.ext (funext fun x ↦ ?_)
  change c x + s * ((f.val x - c x) / s) = f.val x
  rw [mul_div_cancel₀ _ hs.ne']
  ring

private theorem embedding (c : X →ᵇ ℝ) {s : ℝ} (hs : 0 < s) : IsEmbedding (forward c s) := by
  have hi : IsInducing (Subtype.val : CpSpace X → X → ℝ) := ⟨rfl⟩
  refine IsEmbedding.of_leftInverse (back_forward c hs) ?_ ?_
  · exact Continuous.subtype_mk (continuous_pi fun x ↦
      (((continuous_apply x).comp hi.continuous).sub continuous_const).div_const s) _
  · exact Continuous.subtype_mk (continuous_pi fun x ↦
      continuous_const.add (continuous_const.mul ((continuous_apply x).comp hi.continuous))) _

private def toCp (f : X →ᵇ ℝ) : CpSpace X := ⟨f, f.continuous⟩

private def bounded (f : CpSpace X) (h : ∀ x, |f.val x| ≤ 2) : X →ᵇ ℝ :=
  BoundedContinuousFunction.mkOfBound ⟨f.val, f.property⟩ (2 * 2)
    (BoundedContinuousFunction.dist_le_two_norm' (f := f.val) fun x ↦
      by rw [Real.norm_eq_abs]; exact h x)

/-- The preimage under a pointwise affine embedding of one of the pieces
uniformly approximates all functions bounded by two. -/
public theorem ball (Y : ℕ → Set (CpSpace X)) (hY : ⋃ n, Y n = univ) :
    ∃ (n : ℕ) (L : CpSpace X → CpSpace X), IsEmbedding L ∧
      ∀ f : CpSpace X, (∀ x, |f.val x| ≤ 2) → ∀ ε : ℝ, 0 < ε →
        ∃ g : CpSpace X, L g ∈ Y n ∧ ∀ x, |g.val x - f.val x| < ε := by
  let V (n : ℕ) := toCp ⁻¹' Y n
  have hV : ⋃ n, closure (V n) = univ := by
    refine eq_univ_of_forall fun f ↦ ?_
    obtain ⟨n, hn⟩ := mem_iUnion.mp (show toCp f ∈ ⋃ n, Y n by rw [hY]; exact mem_univ _)
    exact mem_iUnion.mpr ⟨n, subset_closure hn⟩
  obtain ⟨n, c, hc⟩ := nonempty_interior_of_iUnion_of_closed (fun _ ↦ isClosed_closure) hV
  obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hc)
  let s := r / 3
  have hs : 0 < s := by unfold s; positivity
  refine ⟨n, forward c s, embedding c hs, fun f hf ε hε ↦ ?_⟩
  let b := c + s • bounded f hf
  have hb : b ∈ closure (V n) := by
    refine hsub (Metric.mem_ball.mpr (lt_of_le_of_lt
      ((BoundedContinuousFunction.dist_le (show 0 ≤ s * 2 by positivity)).mpr ?_) ?_))
    · intro x
      change dist (c x + s * f.val x) (c x) ≤ s * 2
      rw [Real.dist_eq, add_sub_cancel_left, abs_mul, abs_of_pos hs]
      exact mul_le_mul_of_nonneg_left (hf x) hs.le
    · unfold s
      linarith
  obtain ⟨u, hu, hub⟩ := Metric.mem_closure_iff.mp hb (s * ε) (mul_pos hs hε)
  refine ⟨back c s (toCp u), by rw [forward_back c hs]; exact hu, fun x ↦ ?_⟩
  have hx := (BoundedContinuousFunction.dist_coe_le_dist (f := u) (g := b) x).trans_lt
    ((dist_comm _ _).trans_lt hub)
  change dist (u x) (c x + s * f.val x) < s * ε at hx
  change |(u x - c x) / s - f.val x| < ε
  have he : (u x - c x) / s - f.val x = (u x - (c x + s * f.val x)) / s := by
    field_simp
    ring
  rw [he, abs_div, abs_of_pos hs, div_lt_iff₀ hs, mul_comm ε]
  rwa [Real.dist_eq] at hx

end TopologyByExample.OpenProblems.Resolved.CpMonolithic
