/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Rotation.Extension

/-!
# Weak-ball extension by uniform approximation

If a bounded function on the unit sphere is uniformly approximable by
restrictions of weakly continuous functions on the ball, then it extends
continuously to the weak ball.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.Banach.Rotation

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

private theorem exists_value (hi : ¬ FiniteDimensional ℝ E)
    {f : Sphere E → ℝ} {C : ℝ} (hc : ∀ v, |f v| ≤ C) (x : Ball E) :
    ∃ r : ℝ, ∀ g : Ball E → ℝ, @Continuous _ _ (weakBallTopology E) _ g →
      ∀ ε : ℝ, (∀ v : Sphere E, dist (f v) (g ⟨v.val, v.property.le⟩) ≤ ε) →
        dist r (g x) ≤ ε := by
  obtain ⟨u, hu, hw⟩ := exists_weak_unit_net hi x.property
  let U := Ultrafilter.of (atTop : Filter (Finset (StrongDual ℝ E)))
  let v (i) : Sphere E := ⟨_, hu i⟩
  obtain ⟨r, -, hr⟩ := (isCompact_Icc (a := -C) (b := C)).ultrafilter_le_nhds'
    (U.map (fun i ↦ f (v i))) (show _ ∈ Filter.map (fun i ↦ f (v i)) U from
      mem_map.mpr (Eventually.of_forall fun i ↦ abs_le.mp (hc (v i))))
  change Tendsto (fun i ↦ f (v i)) U (𝓝 r) at hr
  refine ⟨r, fun g hg ε he ↦ ?_⟩
  have ht := tendsto_extension hg (w := x) (u := fun i ↦ ⟨_, (hu i).le⟩)
    (hw.mono_left (show (U : Filter _) ≤ atTop from Ultrafilter.of_le _))
  exact le_of_tendsto' (hr.dist ht) fun i ↦ he (v i)

theorem extendsWeakly_of_approximation (hi : ¬ FiniteDimensional ℝ E)
    {f : Sphere E → ℝ} {C : ℝ} (hc : ∀ v, |f v| ≤ C)
    (ha : ∀ ε : ℝ, 0 < ε → ∃ g : Ball E → ℝ, @Continuous _ _ (weakBallTopology E) _ g ∧
      ∀ v : Sphere E, dist (f v) (g ⟨v.val, v.property.le⟩) ≤ ε) : ExtendsWeakly f := by
  let : TopologicalSpace (Ball E) := weakBallTopology E
  choose F hF using exists_value hi hc
  refine ⟨F, continuous_iff_continuousAt.mpr fun x ↦ ?_, fun v ↦ ?_⟩
  · refine Metric.tendsto_nhds.mpr fun ε hε ↦ ?_
    obtain ⟨g, hg, he⟩ := ha (ε / 3) (by positivity)
    filter_upwards [Metric.tendsto_nhds.mp (hg.tendsto x) (ε / 3) (by positivity)] with y hy
    refine (dist_triangle4 _ (g y) (g x) _).trans_lt ?_
    rw [dist_comm (g x)]
    linarith [hF x g hg _ he, hF y g hg _ he]
  · refine eq_of_forall_dist_le fun ε hε ↦ ?_
    obtain ⟨g, hg, he⟩ := ha (ε / 2) (half_pos hε)
    let a : Ball E := ⟨v.val, v.property.le⟩
    apply (dist_triangle_right _ _ (g a)).trans
    exact (add_le_add (hF a g hg _ he) (he v)).trans_eq (add_halves ε)

end TopologyByExample.Banach.Rotation
