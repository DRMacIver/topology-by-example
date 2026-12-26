/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Topology.UniformSpace.UniformApproximation
public import Mathlib.Topology.Homeomorph.Lemmas
import Mathlib.Topology.DenseEmbedding

/-!
# Uniform limits and reconstruction from a closed embedding

The limits in the two directions take values in different spaces. A map
of dense range with a continuous recovery map to any closed model of its
source must be a homeomorphism.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Banach.Frechet

theorem geometric_limit {X Y : Type*} [TopologicalSpace X] [MetricSpace Y]
    [CompleteSpace Y] (f : ℕ → X → Y) (hc : ∀ n, Continuous (f n))
    (h : ∀ n x, dist (f n x) (f (n + 1) x) ≤ 1 / (2 : ℝ) ^ n) :
    ∃ g : X → Y, Continuous g ∧ TendstoUniformly f g atTop := by
  have hd (x : X) (n : ℕ) :
      dist (f n x) (f (n + 1) x) ≤ (2 : ℝ) / 2 / 2 ^ n := by simpa using h n x
  choose g hg using fun x ↦ cauchySeq_tendsto_of_complete
    (cauchySeq_of_le_geometric_two (f := fun n ↦ f n x) (hd x))
  have hu : TendstoUniformly f g atTop := by
    refine Metric.tendstoUniformly_iff.mpr fun ε hε ↦ ?_
    have ht : Tendsto (fun n : ℕ ↦ (2 : ℝ) / 2 ^ n) atTop (𝓝 0) :=
      tendsto_const_nhds.div_atTop (tendsto_pow_atTop_atTop_of_one_lt (by norm_num))
    filter_upwards [ht.eventually (gt_mem_nhds hε)] with n hn x
    rw [dist_comm]
    exact (dist_le_of_le_geometric_two_of_tendsto (f := fun m ↦ f m x)
      (hd x) (hg x) n).trans_lt hn
  exact ⟨g, hu.continuous (Eventually.of_forall hc).frequently, hu⟩

theorem denseRange_of_uniform_limit {X Y : Type*} [MetricSpace Y]
    {f : ℕ → X → Y} {g : X → Y} (h : TendstoUniformly f g atTop)
    (hd : ∀ n, DenseRange (f n)) : DenseRange g := by
  intro y
  refine Metric.mem_closure_iff.mpr fun ε hε ↦ ?_
  obtain ⟨n, hn⟩ := (Metric.tendstoUniformly_iff.mp h _ (half_pos hε)).exists
  obtain ⟨_, ⟨x, rfl⟩, hx⟩ := Metric.mem_closure_iff.mp (hd n y) _ (half_pos hε)
  exact ⟨g x, mem_range_self x, lt_of_le_of_lt (dist_triangle _ (f n x) _)
    (by rw [dist_comm (f n x)]; exact add_halves ε ▸ add_lt_add hx (hn x))⟩

theorem exists_homeomorph_of_recovery {X Y W : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T2Space Y] [TopologicalSpace W]
    {p : X → W} (hp : IsClosedEmbedding p) {f : X → Y} (hf : Continuous f)
    (hd : DenseRange f) {g : Y → W} (hg : Continuous g) (he : ∀ x, g (f x) = p x) :
    ∃ e : X ≃ₜ Y, ∀ x, e x = f x := by
  have hm (y : Y) : g y ∈ range p := hd.induction_on y
    (hp.isClosed_range.preimage hg) fun x ↦ ⟨x, (he x).symm⟩
  choose k hk using hm
  have hkc : Continuous k := hp.isEmbedding.continuous_iff.mpr
    (show Continuous (p ∘ k) from (show p ∘ k = g from funext hk).symm ▸ hg)
  have hl : Function.LeftInverse k f := fun x ↦ hp.injective ((hk _).trans (he x))
  have hr : f ∘ k = id := hd.equalizer (hf.comp hkc) continuous_id
    (funext fun x ↦ congrArg f (hl x))
  exact ⟨⟨⟨f, k, hl, fun y ↦ congrFun hr y⟩, hf, hkc⟩, fun _ ↦ rfl⟩

end TopologyByExample.Banach.Frechet
