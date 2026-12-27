/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Approximate averages and invariant means

A family of positive normalized averages which is asymptotically invariant under
each fixed translation gives an invariant mean by a common ultralimit.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Filter Set Topology

namespace TopologyByExample.PathAmenability

variable {G : Type*} [Group G] [TopologicalSpace G]

/-- Bounded real functions uniformly continuous for the right uniformity. -/
abbrev Test (G : Type*) [Group G] [TopologicalSpace G] :=
  {f : G → ℝ //
    (∀ ε : ℝ, 0 < ε → ∃ U : Set G, IsOpen U ∧ (1 : G) ∈ U ∧
      ∀ x y : G, x * y⁻¹ ∈ U → |f x - f y| < ε) ∧
    ∃ M : ℝ, ∀ x, |f x| ≤ M}

/-- A positive normalized linear average, with the uniform bound made explicit. -/
structure Average (G : Type*) [Group G] [TopologicalSpace G] where
  /-- Evaluate a bounded test function. -/
  app : Test G → ℝ
  /-- Additivity. -/
  add : ∀ f g h, (∀ x, h.val x = f.val x + g.val x) → app h = app f + app g
  /-- Homogeneity. -/
  smul : ∀ (c : ℝ) f h, (∀ x, h.val x = c * f.val x) → app h = c * app f
  /-- Positivity. -/
  pos : ∀ f, (∀ x, 0 ≤ f.val x) → 0 ≤ app f
  /-- Normalization. -/
  one : ∀ f, (∀ x, f.val x = 1) → app f = 1
  /-- A pointwise bound also bounds the average. -/
  bound : ∀ f M, (∀ x, |f.val x| ≤ M) → |app f| ≤ M

/-- Invariance under all left translations. -/
def Average.Invariant (A : Average G) : Prop :=
  ∀ (g : G) f h, (∀ x, h.val x = f.val (g * x)) → A.app h = A.app f

/-- Evaluation at the identity, used when the mesh parameters are outside their range. -/
def Average.evalOne : Average G where
  app f := f.val 1
  add _ _ _ h := h _
  smul _ _ _ h := h _
  pos _ h := h _
  one _ h := h _
  bound _ _ h := h _

/-- The ultralimit of asymptotically invariant averages is invariant. -/
theorem exists_invariant {I : Type*} (L : Filter I) [L.NeBot] (A : I → Average G)
    (ha : ∀ (g : G) (f h : Test G), (∀ x, h.val x = f.val (g * x)) →
      ∀ ε : ℝ, 0 < ε → ∀ᶠ i in L, |(A i).app h - (A i).app f| < ε) :
    ∃ M : Average G, M.Invariant := by
  let u := Ultrafilter.of L
  have hlim (f : Test G) :
      ∃ r : ℝ, Tendsto (fun i ↦ (A i).app f) (u : Filter I) (𝓝 r) := by
    obtain ⟨C, hC⟩ := f.property.2
    have hm : Icc (-C) C ∈ u.map (fun i ↦ (A i).app f) := by
      change ∀ᶠ i in (u : Filter I), (A i).app f ∈ Icc (-C) C
      exact Filter.Eventually.of_forall fun i ↦ abs_le.mp ((A i).bound f C hC)
    obtain ⟨r, -, hr⟩ := isCompact_Icc.ultrafilter_le_nhds' _ hm
    exact ⟨r, hr⟩
  choose m hm using hlim
  let M : Average G := {
    app := m
    add := fun f g h he ↦ tendsto_nhds_unique (hm h)
      (((hm f).add (hm g)).congr' (Eventually.of_forall fun i ↦ ((A i).add f g h he).symm))
    smul := fun c f h he ↦ tendsto_nhds_unique (hm h)
      (((hm f).const_mul c).congr' (Eventually.of_forall fun i ↦ ((A i).smul c f h he).symm))
    pos := fun f he ↦ ge_of_tendsto' (hm f) fun i ↦ (A i).pos f he
    one := fun f he ↦ tendsto_nhds_unique (hm f)
      (tendsto_const_nhds.congr' (Eventually.of_forall fun i ↦ ((A i).one f he).symm))
    bound := fun f C he ↦ le_of_tendsto' (hm f).abs fun i ↦ (A i).bound f C he }
  refine ⟨M, fun g f h he ↦ sub_eq_zero.mp ?_⟩
  have h0 : Tendsto (fun i ↦ (A i).app h - (A i).app f) L (𝓝 0) := by
    rw [Metric.tendsto_nhds]
    simpa only [Real.dist_eq, sub_zero] using ha g f h he
  exact tendsto_nhds_unique ((hm h).sub (hm f)) (h0.mono_left (Ultrafilter.of_le L))

end TopologyByExample.PathAmenability
