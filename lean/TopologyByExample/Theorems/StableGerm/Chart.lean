/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StableGerm.Germ
public import TopologyByExample.Theorems.StableGerm.Local
public import TopologyByExample.Theorems.StableGerm.Match
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import TopologyByExample.Crosswalk.AssertDecl

/-!
# Realising the germ of an inessential return to a chart

An isotopy can be changed, preserving its final map, so that the
chosen track stays in the chart. Factor off the motion of that one
point and localise the remaining stationary isotopy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.Isotopy

variable {X V : Type} [MetricSpace X] [CompactSpace X] [NormedAddCommGroup V]
    [NormedSpace ℝ V] [ProperSpace V] [TietzeExtension.{0, 0} V] {e : V → X}

local notation "E" => Fin 3 → ℝ

private theorem in_chart (hc : ∀ z : X, ∃ a : E → X, IsOpenEmbedding a ∧ a 0 = z)
    (J : Isotopy X) (he : IsOpenEmbedding e) (x : V) (h : ∀ t, J.map t (e x) ∈ range e) :
    ChartGerm e (J.map 1) x := by
  have hp : Continuous fun t ↦ J.map t (e x) :=
    J.continuous.comp (continuous_id.prodMk continuous_const)
  obtain ⟨B, ⟨K, hk, hs, hb⟩, hB, -⟩ := Tracks.match_in_chart he
    (p := fun _ ↦ e x) continuous_const hp (J.start _).symm (fun _ ↦ mem_range_self x) h
  let A := J.trans B.inverse
  have hA (t) : A.map t (e x) = e x := (B.map t).symm_apply_eq.mpr (hB t).symm
  have ha := (localize_stationary hc A hA).chartGerm he
  obtain ⟨G, hg, hG⟩ := restrict_to_chart (h := B.map 1) he hk hs (hb 1)
  have ht : ChartGerm e ((B.map 1) ∘ (A.map 1)) x :=
    ha.comp fun y _ ↦ ⟨G, hg, Eventually.of_forall hG⟩
  have heq : (B.map 1) ∘ (A.map 1) = J.map 1 :=
    funext fun y ↦ (B.map 1).apply_symm_apply (J.map 1 y)
  rwa [heq] at ht

/-- A track homotopic relative to its endpoints to a path in the chart
gives a compactly supported model of the final coordinate germ. -/
theorem chart_germ (hc : ∀ z : X, ∃ a : E → X, IsOpenEmbedding a ∧ a 0 = z)
    (J : Isotopy X) (he : IsOpenEmbedding e) (x : V)
    (h : ∃ P : C(I × I, X), (∀ t, P (0, t) = J.map t (e x)) ∧
      (∀ t, P (1, t) ∈ range e) ∧ (∀ a, P (a, 0) = e x) ∧
      (∀ a, P (a, 1) = J.map 1 (e x))) :
    ChartGerm e (J.map 1) x := by
  obtain ⟨P, h₀, h₁, hx, hy⟩ := h
  obtain ⟨G, hg, hG⟩ := Tracks.match_homotopy hc P hx hy
  have ht (t) : (J.trans G).map t (e x) ∈ range e := by
    change G.map t (J.map t (e x)) ∈ range e
    rw [← h₀, hG]
    exact h₁ t
  have heq : (J.trans G).map 1 = J.map 1 := Homeomorph.ext fun y ↦ hg (J.map 1 y)
  rw [← heq]
  exact in_chart hc (J.trans G) he x ht

/-- In a simply connected compact three-manifold every return to a chart
by an isotopy admits a compactly supported coordinate model. -/
theorem chart_germ_of_simplyConnected [SimplyConnectedSpace X]
    (hc : ∀ z : X, ∃ a : E → X, IsOpenEmbedding a ∧ a 0 = z)
    (J : Isotopy X) (he : IsOpenEmbedding e) (x : V) (h : J.map 1 (e x) ∈ range e) :
    ChartGerm e (J.map 1) x := by
  obtain ⟨y, hy⟩ := h
  let p : Path (e x) (J.map 1 (e x)) :=
    ⟨⟨fun t ↦ J.map t (e x), J.continuous.comp (continuous_id.prodMk continuous_const)⟩,
      J.start _, rfl⟩
  let u (t : I) := (1 - (t : ℝ)) • x + (t : ℝ) • y
  have hu : Continuous u := by unfold u; fun_prop
  let q : Path (e x) (J.map 1 (e x)) :=
    ⟨⟨e ∘ u, he.continuous.comp hu⟩, by simp [u], by simp [u, hy]⟩
  obtain ⟨P⟩ := SimplyConnectedSpace.paths_homotopic p q
  refine chart_germ hc J he x ⟨⟨_, P.continuous⟩, P.map_zero_left,
    fun t ↦ ?_, P.source, P.target⟩
  exact ⟨u t, (P.map_one_left t).symm⟩

assert_standard_axioms chart_germ
assert_standard_axioms chart_germ_of_simplyConnected

end TopologyByExample.FixedPointIndex.Isotopy
