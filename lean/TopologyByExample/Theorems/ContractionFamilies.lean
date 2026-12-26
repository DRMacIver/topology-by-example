/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BoundedOrbits
public import Mathlib.Topology.MetricSpace.Contracting
import Mathlib.Topology.Constructions.SumProd
import Mathlib.Tactic.Linarith

/-!
# Attracting fixed points in families of maps

A common contraction estimate near a fixed point gives a uniform trapping
ball as the parameter varies. Convergence along a positive iterate of a
continuous map suffices for boundedness of the entire orbit.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Filter Topology Bornology
open scoped NNReal

namespace TopologyByExample

variable {X : Type*} [MetricSpace X] {P : Type*} [TopologicalSpace P]

/-- For a continuous self-map, convergence along an arithmetic progression
of positive step suffices for boundedness of the whole forward orbit. -/
theorem mem_boundedOrbitSet_of_tendsto_iterate {f : X → X} {x y : X} {p : ℕ}
    (hf : Continuous f) (hp : 0 < p)
    (ht : Tendsto (fun n : ℕ ↦ (f^[p])^[n] x) atTop (𝓝 y)) :
    x ∈ boundedOrbitSet f := by
  let S := insert y (range (fun n : ℕ ↦ (f^[p])^[n] x))
  have hs : IsCompact S := ht.isCompact_insert_range
  have hb : IsBounded (⋃ i ∈ Iio p, f^[i] '' S) :=
    (isBounded_biUnion (finite_Iio p)).mpr fun i _ ↦ (hs.image (hf.iterate i)).isBounded
  apply hb.subset
  rintro _ ⟨n, rfl⟩
  refine mem_iUnion₂.mpr ⟨n % p, Nat.mod_lt n hp, _, Or.inr ⟨n / p, rfl⟩, ?_⟩
  dsimp only
  rw [← iterate_mul, ← iterate_add_apply, Nat.mod_add_div]

/-- A uniform contraction estimate close to a fixed point persists on a common
invariant closed ball for all sufficiently close parameters. -/
theorem eventually_contracting_ball {F : P → X → X} {a : P} {x : X} {q : ℝ≥0}
    (hq : q < 1) (hx : F a x = x) (hc : ContinuousAt (fun b ↦ F b x) a)
    (hd : ∀ᶠ t : P × X × X in 𝓝 (a, x, x),
      dist (F t.1 t.2.1) (F t.1 t.2.2) ≤ ↑q * dist t.2.1 t.2.2) :
    ∃ r > 0, ∀ᶠ b in 𝓝 a, ∃ h : MapsTo (F b) (closedBall x r) (closedBall x r),
      ContractingWith q (h.restrict _ _ _) := by
  obtain ⟨U, hU, V, hV, hUV⟩ := mem_nhds_prod_iff.mp hd
  obtain ⟨S, hS, T, hT, hST⟩ := mem_nhds_prod_iff.mp hV
  obtain ⟨r, hr, hsub⟩ := nhds_basis_closedBall.mem_iff.mp (inter_mem hS hT)
  have hqr : (q : ℝ) < 1 := by exact_mod_cast hq
  have hpos : 0 < (1 - (q : ℝ)) * r := mul_pos (sub_pos.mpr hqr) hr
  have ht : Tendsto (fun b ↦ F b x) (𝓝 a) (𝓝 x) := by
    simpa only [ContinuousAt, hx] using hc
  refine ⟨r, hr, ?_⟩
  filter_upwards [hU, ht (ball_mem_nhds x hpos)] with b hb hbx
  have h (y : X) (hy : y ∈ closedBall x r) (z : X) (hz : z ∈ closedBall x r) :
      dist (F b y) (F b z) ≤ ↑q * dist y z :=
    hUV (show (b, y, z) ∈ U ×ˢ V from ⟨hb, hST ⟨(hsub hy).1, (hsub hz).2⟩⟩)
  have hm : MapsTo (F b) (closedBall x r) (closedBall x r) := by
    intro y hy
    rw [mem_closedBall]
    apply (dist_triangle _ (F b x) _).trans
    have h₁ := (h y hy x (mem_closedBall_self hr.le)).trans
      (mul_le_mul_of_nonneg_left (mem_closedBall.mp hy) q.coe_nonneg)
    have h₂ : dist (F b x) x < (1 - (q : ℝ)) * r := mem_ball.mp hbx
    linarith
  exact ⟨hm, hq, LipschitzWith.of_dist_le_mul fun y z ↦ h _ y.property _ z.property⟩

/-- Convergence of the iterates persists near a uniformly attracting fixed point. -/
theorem eventually_tendsto_iterate_of_contraction [CompleteSpace X]
    {F : P → X → X} {a : P} {x : X} {q : ℝ≥0}
    (hq : q < 1) (hx : F a x = x) (hc : ContinuousAt (fun b ↦ F b x) a)
    (hd : ∀ᶠ t : P × X × X in 𝓝 (a, x, x),
      dist (F t.1 t.2.1) (F t.1 t.2.2) ≤ ↑q * dist t.2.1 t.2.2) :
    ∀ᶠ b in 𝓝 a, ∃ y, F b y = y ∧ Tendsto (fun n : ℕ ↦ (F b)^[n] x) atTop (𝓝 y) := by
  obtain ⟨r, hr, h⟩ := eventually_contracting_ball hq hx hc hd
  filter_upwards [h] with b hb
  obtain ⟨hm, hf⟩ := hb
  obtain ⟨y, _, hy, ht, _⟩ := ContractingWith.exists_fixedPoint' isClosed_closedBall.isComplete
    hm hf (mem_closedBall_self hr.le) (edist_ne_top _ _)
  exact ⟨y, hy, ht⟩

end TopologyByExample
