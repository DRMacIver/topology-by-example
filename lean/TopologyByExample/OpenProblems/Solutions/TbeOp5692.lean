/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.NamedNOPQ
public import TopologyByExample.Spaces.OscillatoryGraph

/-!
# Local connectedness distinguishes the poles of the oscillatory graph

At a continuity point of the oscillation, the graph over small open intervals gives a
connected neighbourhood basis. Conversely, a connected open neighbourhood projects to an
interval containing points on both sides of the base point. A basis of such neighbourhoods
would give continuity of the graph parametrization there. Thus the rational poles are
topologically distinguishable from all other graph points.

This file was written by Codex (OpenAI's AI model) under the direction of Evgenii Pavlov.
-/

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions
namespace OscillatoryHomogeneity

open OscillatoryGraph

/-- Every open neighbourhood of this point contains a smaller open connected neighbourhood. -/
public def HasConnectedBasis {X : Type*} [TopologicalSpace X] (p : X) : Prop :=
  ∀ U : Set X, IsOpen U → p ∈ U →
    ∃ V : Set X, IsOpen V ∧ p ∈ V ∧ IsPreconnected V ∧ V ⊆ U

/-- Local connectedness at a point is invariant under homeomorphisms. -/
public theorem HasConnectedBasis.map {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {p : X} (hp : HasConnectedBasis p) (h : X ≃ₜ Y) : HasConnectedBasis (h p) := by
  intro U hU hpU
  obtain ⟨V, hV, hpV, hc, hVU⟩ := hp (h ⁻¹' U) (hU.preimage h.continuous) hpU
  exact ⟨h '' V, h.isOpenMap _ hV, mem_image_of_mem h hpV, hc.image h h.continuous.continuousOn,
    image_subset_iff.mpr hVU⟩

private theorem tendsto_points {u : ℕ → ℝ} {x : ℝ}
    (hu : Tendsto u atTop (𝓝 x))
    (hv : Tendsto (fun n ↦ oscillation (u n)) atTop (𝓝 (oscillation x))) :
    Tendsto (fun n ↦ point (u n)) atTop (𝓝 (point x)) :=
  tendsto_subtype_rng.mpr (hu.prodMk_nhds hv)

/-- A connected neighbourhood projects onto an ordinary neighbourhood in the line. -/
public theorem projection_image_mem_nhds {x : ℝ} {V : Set Space}
    (hV : V ∈ 𝓝 (point x)) (hc : IsPreconnected V) : projection '' V ∈ 𝓝 x := by
  obtain ⟨u, hu, hux, huy⟩ := left_approach x
  obtain ⟨v, hv, hvx, hvy⟩ := right_approach x
  obtain ⟨i, hi⟩ := ((tendsto_points hux huy).eventually hV).exists
  obtain ⟨j, hj⟩ := ((tendsto_points hvx hvy).eventually hV).exists
  apply mem_of_superset (Ioo_mem_nhds (hu i) (hv j))
  have hI := hc.image projection continuous_projection.continuousOn
  exact Ioo_subset_Icc_self.trans (hI.Icc_subset
    (mem_image_of_mem projection hi) (mem_image_of_mem projection hj))

/-- A graph point has a connected neighbourhood basis exactly at a continuity point of the sum. -/
public theorem hasConnectedBasis_iff (x : ℝ) :
    HasConnectedBasis (point x) ↔ ContinuousAt oscillation x := by
  constructor
  · intro h
    have hp : ContinuousAt point x := by
      apply tendsto_def.mpr
      intro U hU
      obtain ⟨W, hWU, hW, hxW⟩ := mem_nhds_iff.mp hU
      obtain ⟨V, hVo, hxV, hc, hVW⟩ := h W hW hxW
      apply mem_of_superset (projection_image_mem_nhds (hVo.mem_nhds hxV) hc)
      rintro y ⟨p, hpV, rfl⟩
      exact (show point (projection p) ∈ U by rw [point_projection]; exact hWU (hVW hpV))
    exact (continuous_snd.comp continuous_subtypeVal).continuousAt.comp hp
  · intro hc U hU hxU
    have hp : ContinuousAt point x := tendsto_subtype_rng.mpr (continuousAt_id.prodMk hc)
    obtain ⟨a, b, hab, hsub⟩ := mem_nhds_iff_exists_Ioo_subset.mp (hp (hU.mem_nhds hxU))
    refine ⟨projection ⁻¹' Ioo a b, isOpen_Ioo.preimage continuous_projection, hab,
      isPreconnected_preimage_projection isOpen_Ioo isPreconnected_Ioo, ?_⟩
    intro p hpI
    simpa only [mem_preimage, point_projection] using hsub hpI

end OscillatoryHomogeneity

open OscillatoryGraph OscillatoryHomogeneity

/-- The oscillatory graph is locally connected at irrational abscissas and fails to be
locally connected at its rational poles. Consequently it is not homogeneous. -/
public theorem TbeOp5692.disproved :
    ¬FrontierMined.PartialMatchOscillatoryPunctiformGraphHasHomogeneous := by
  intro h
  let x : ℝ := √2
  have hc := continuousAt_oscillation (x := x) (fun n ↦ irrational_sqrt_two.ne_rat _)
  obtain ⟨e, he⟩ := h.out (point x) (point (rational 0))
  have hlocal := ((hasConnectedBasis_iff x).mpr hc).map e
  rw [he] at hlocal
  exact not_continuousAt_oscillation_pole 0 ((hasConnectedBasis_iff _).mp hlocal)

end TopologyByExample.OpenProblems.Solutions
