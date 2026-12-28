/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.MetricSpace.Pseudo.Pi
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A limit argument for matching two parametrisations

Suppose the closure of the image of every open ball contains a
neighbourhood of the image of its centre. Given two parametrisations
with this property, alternately change the parameters, making the
images arbitrarily close. Each change is small enough to guarantee
that the parameters converge. Completeness and continuity turn the
approximate matching into equality.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Filter Topology

namespace TopologyByExample.FixedPointIndex

variable {A B Y : Type*} [MetricSpace A] [MetricSpace B] [MetricSpace Y]

/-- The image of each open ball is dense in a neighbourhood of the
image of its centre. -/
@[expose] def DenseNearImages (f : A → Y) : Prop :=
  ∀ p : A, ∀ r : ℝ, 0 < r → closure (f '' ball p r) ∈ 𝓝 (f p)

private theorem matching_step {f : A → Y} {g : B → Y}
    (hf : DenseNearImages f) (hg : DenseNearImages g)
    {r s : ℝ} (hr : 0 < r) (hs : 0 < s) {p : A} {q : B}
    (h : g q ∈ closure (f '' ball p r)) :
    ∃ a b, dist p a ≤ r ∧ dist q b ≤ r ∧ dist (f a) (g b) ≤ r ∧
      g b ∈ closure (f '' ball a s) := by
  obtain ⟨_, h', a, ha, rfl⟩ := mem_closure_iff_nhds.mp h _ (hg q r hr)
  obtain ⟨_, ⟨h₁, h₂⟩, b, hb, rfl⟩ := mem_closure_iff_nhds.mp h' _
    (inter_mem (hf a s hs) (ball_mem_nhds _ hr))
  refine ⟨a, b, ?_, ?_, ?_, h₁⟩
  · rw [dist_comm]
    exact (mem_ball.mp ha).le
  · rw [dist_comm]
    exact (mem_ball.mp hb).le
  · rw [dist_comm]
    exact (mem_ball.mp h₂).le

/-- For two continuous maps with complete metric domains and local
density near their images, an initial approximation gives exact
matching at a cost bounded by twice the original radius. -/
theorem DenseNearImages.matching [CompleteSpace A] [CompleteSpace B]
    {f : A → Y} {g : B → Y} (hf : DenseNearImages f) (hg : DenseNearImages g)
    (hf' : Continuous f) (hg' : Continuous g) {p : A} {q : B}
    {r : ℝ} (hr : 0 < r) (h : g q ∈ closure (f '' ball p r)) :
    ∃ a b, dist p a ≤ 2 * r ∧ dist q b ≤ 2 * r ∧ f a = g b := by
  let R (n : ℕ) := r * (1 / 2 : ℝ) ^ n
  have hR (n) : 0 < R n := by unfold R; positivity
  let D (n : ℕ) := {z : A × B // g z.2 ∈ closure (f '' ball z.1 (R n))}
  have step (n : ℕ) (z : D n) : ∃ w : D (n + 1), dist z.val w.val ≤ R n ∧
      dist (f w.val.1) (g w.val.2) ≤ R n := by
    obtain ⟨a, b, ha, hb, hd, h'⟩ := matching_step hf hg (hR n) (hR (n + 1)) z.property
    exact ⟨⟨(a, b), h'⟩, (Prod.dist_eq ..).trans_le (max_le ha hb), hd⟩
  choose advance hadv using step
  let F : ∀ n, D n := Nat.rec (motive := D) ⟨(p, q),
    by simpa only [R, pow_zero, mul_one] using h⟩ advance
  let G (n) := (F n).val
  have hstep (n) : dist (G n) (G (n + 1)) ≤ R n := (hadv n (F n)).1
  have hC : CauchySeq G := cauchySeq_of_le_geometric _ _ (half_lt_self one_pos) hstep
  obtain ⟨z, hz⟩ := cauchySeq_tendsto_of_complete hC
  have hd : dist (p, q) z ≤ 2 * r :=
    (dist_le_of_le_geometric_of_tendsto₀ _ _ (half_lt_self one_pos) hstep hz).trans_eq
      (by ring)
  rw [Prod.dist_eq, max_le_iff] at hd
  refine ⟨z.1, z.2, hd.1, hd.2, dist_le_zero.mp ?_⟩
  have hz' : Tendsto (fun n ↦ G (n + 1)) atTop (𝓝 z) := hz.comp (tendsto_add_atTop_nat 1)
  have hlim : Tendsto R atTop (𝓝 0) := by
    simpa only [mul_zero] using (tendsto_const_nhds (x := r)).mul
      (tendsto_pow_atTop_nhds_zero_of_lt_one (half_pos one_pos).le (half_lt_self one_pos))
  exact le_of_tendsto_of_tendsto'
    ((hf'.continuousAt.tendsto.comp hz'.fst_nhds).dist
      (hg'.continuousAt.tendsto.comp hz'.snd_nhds))
    hlim (fun n ↦ (hadv n (F n)).2)

end TopologyByExample.FixedPointIndex
