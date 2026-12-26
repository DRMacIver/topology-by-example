/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Shrinking.ApproxCollapse

/-!
# Uniform collapse along the fibres

The estimates are independent of the point in the closed ball. This
uniformity will let us shrink all fibres above a neighbourhood of a
point on the boundary at the same time.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Metric Topology Filter
open scoped unitInterval

namespace TopologyByExample.Banach.Shrinking

variable {X Y F : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace F]

/-- The image of every sufficiently nearby fibre is contained in
any prescribed neighbourhood of the given output point. -/
def Contracts (g : X × F → Y) (x : X) (p : Y) : Prop :=
  ∀ V ∈ 𝓝 p, ∀ᶠ z in 𝓝 x, ∀ b, g (z, b) ∈ V

omit [TopologicalSpace F] in
theorem Contracts.apply [T1Space Y] {g : X × F → Y} {x : X} {p : Y}
    (h : Contracts g x p) (b : F) : g (x, b) = p := by
  by_contra hn
  exact (h {g (x, b)}ᶜ (isClosed_singleton.isOpen_compl.mem_nhds
    (by simpa using Ne.symm hn))).self_of_nhds b rfl

variable {Z E : Type*} [MetricSpace Z] [NormedAddCommGroup E] [NormedSpace ℝ E] {d : Z → ℝ}

/-- As the base point approaches the zero set at height zero,
the entire ball converges to the centre. -/
theorem Wedge.contracts (hd : ∀ z, 0 ≤ d z) (hc : Continuous d)
    {z₀ : Z} (h : d z₀ = 0) :
    Contracts (compress hd 0) (z₀, 0) ((z₀, 0), centre E) := by
  intro V hv
  obtain ⟨ε, he, hm⟩ := Metric.mem_nhds_iff.mp hv
  let R (q : Z × I) := reach (d q.1) 0 q.2
  have hr : Continuous R := by unfold R reach; fun_prop
  have hz : R (z₀, 0) < ε / 2 := by
    simpa [R, reach, h] using half_pos he
  filter_upwards [ball_mem_nhds (z₀, (0 : I)) (half_pos he),
    (isOpen_lt hr continuous_const).mem_nhds hz] with q hq hn
  intro b
  have ht : dist (q, centre E) (compress hd 0 (q, b)) < ε / 2 := by
    refine (dist_compress_le hd 0 (q, b)).trans_lt ?_
    change ‖(scale (hd q.1) 0 q.2 b).val‖ < ε / 2
    rw [norm_scale]
    exact (mul_le_of_le_one_right (reach_nonneg (hd _) q.2.property.1) (norm_mem b).2).trans_lt hn
  apply hm
  rw [mem_ball, dist_comm]
  refine (dist_triangle _ (q, centre E) _).trans_lt ?_
  rw [Prod.dist_eq, dist_self, max_eq_left dist_nonneg, dist_comm (z₀, (0 : I))]
  exact add_halves ε ▸ add_lt_add (mem_ball.mp hq) ht

end TopologyByExample.Banach.Shrinking
