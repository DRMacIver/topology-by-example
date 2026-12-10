/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.KnasterHyperspace.SpiralSquare

/-!
# The square and spiral form a metric continuum

A point on the limiting circle lies in the closure of the ray. This gives connectedness of the
union and completes the proof of its fixed-point property.

This file was written by Codex (OpenAI) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open TopologyByExample Set Topology Filter Function
open scoped NNReal unitInterval
namespace TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
noncomputable section

/-! ### Separation of the two path components -/

/-- Projection onto the closed topologist's sine curve by retaining height and rescaling the
second coordinate of the square. -/
def sineProjection (x : X) : ClosedTopologistsSineCurve :=
  ⟨((x.val.1 : ℝ), 2 * (x.val.2 1 : ℝ) - 1), by
    by_cases h : (x.val.1 : ℝ) = 0
    · apply Or.inr
      exact ⟨h, by constructor <;> linarith [(x.val.2 1).property.1, (x.val.2 1).property.2]⟩
    · apply Or.inl
      have hgraph := SineCurves.mk_mem_graph (x := (x.val.1 : ℝ))
        ⟨lt_of_le_of_ne x.val.1.property.1 (Ne.symm h), x.val.1.property.2⟩
      have hy : 2 * (x.val.2 1 : ℝ) - 1 = Real.sin ((x.val.1 : ℝ)⁻¹) := by
        rw [x.property.resolve_left h]
        simp [circ]; ring
      rwa [hy]⟩

lemma continuous_sineProjection : Continuous sineProjection := by
  apply Continuous.subtype_mk
  apply Continuous.prodMk (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
  apply Continuous.sub _ continuous_const
  apply Continuous.mul continuous_const
  exact continuous_subtypeVal.comp
    ((continuous_apply 1).comp (continuous_snd.comp continuous_subtypeVal))

/-- Every path-connected subset lies either in the square or wholly on the spiral, since its
projection cannot join the two path components of the sine curve. -/
lemma path_separation (Y : Set X) (hY : IsPathConnected Y) : Y ⊆ disk ∨ Y ⊆ diskᶜ := by
  by_cases hh : Y ⊆ disk
  · exact Or.inl hh
  obtain ⟨x, hx, hxd⟩ := not_subset.mp hh
  right
  intro y hy hyd
  exact hxd (((ClosedTopologistsSineCurve.joined_iff _ _).1
    ((hY.joinedIn x hx y hy).joined.map continuous_sineProjection)).mpr hyd)

/-- The spiral accumulates on the square. Otherwise its closed image in the compact ambient
space would make the whole ray compact. -/
lemma attachment : (disk ∩ closure (range ray)).Nonempty := by
  by_contra h
  have hc : IsClosed (range ray) := isClosed_of_closure_subset (by
    intro x hx
    rw [range_ray]
    exact fun hd => h ⟨x, hd, hx⟩)
  have hu : IsCompact (univ : Set ℝ≥0) :=
    ray_embedding.isCompact_iff.mpr (by simpa using hc.isCompact)
  obtain ⟨b, hb⟩ := hu.bddAbove
  exact (not_lt_of_ge (hb (mem_univ (b + 1)))) (lt_add_one b)

instance : Nontrivial X := ⟨⟨ray 0, base 0, by
  intro h
  have hdis := range_ray ▸ (show ray 0 ∈ range ray from mem_range_self 0)
  exact hdis (h ▸ (show base 0 ∈ disk from rfl))⟩⟩

instance : ConnectedSpace X := by
  let _ : PathConnectedSpace ℝ≥0 := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Ici (𝕜 := ℝ) (0 : ℝ)).isPathConnected nonempty_Ici)
  have h := IsPreconnected.union' attachment disk_pathConnected.isConnected.isPreconnected
    (isPathConnected_range continuous_ray).isConnected.isPreconnected.closure
  have H : disk ∪ closure (range ray) = univ := eq_univ_of_forall (fun x => by
    by_cases hx : x ∈ disk
    · exact Or.inl hx
    · exact Or.inr (subset_closure (range_ray.symm ▸ (show x ∈ diskᶜ from hx))))
  rw [H] at h
  let _ : PreconnectedSpace X := ⟨h⟩
  exact ⟨inferInstance⟩

/-! ### The continuum and its fixed point property -/

/-- The square with the spiral is a nondegenerate compact connected metrizable Hausdorff space.
-/
theorem metricContinuum : OpenProblems.IsMetricContinuum X :=
  ⟨⟨inferInstance, inferInstance, inferInstance, inferInstance⟩, inferInstance⟩

/-- Every continuous self-map of the square with the spiral has a fixed point. -/
theorem fixedPoint : OpenProblems.HasFixedPointProperty X :=
  fixed_of_disk_ray disk closed_disk disk_pathConnected disk_FPP ray ray_embedding range_ray
    attachment path_separation


end
end TopologyByExample.OpenProblems.Solutions.Knaster54.SpiralSquare
