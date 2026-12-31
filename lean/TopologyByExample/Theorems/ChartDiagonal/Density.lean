/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ChartDiagonal.Perfection
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Hereditary separability and failure of submetrizability

Each subset has countably many witnesses over the late rays. On the
single strip that remains, a countable dense subset is available from
the Euclidean coordinates. A continuous map to a metric space must
then factor through a single projection on its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartDiagonal

open TopologicalSpace
open NormalSurface SpecialAronszajn

namespace Atlas

-- The topology on the labels comes from the chosen plan.
set_option linter.concreteInstances false
variable [t : TopologicalSpace Point] {e : Plan} (ht : t = e.space)
variable (A : Atlas e) [u : TopologicalSpace (Total Point)]
  (hu : u = (A.bundle ht).space)

include hu

/-- The bundle is hereditarily separable. -/
theorem hereditary : HereditarilySeparableSpace (Total Point) := by
  constructor
  intro B
  obtain ⟨D, hd, hc, i, hi⟩ := A.saturation ht hu B
  let U : Set (Total Point) := Total.base ⁻¹' (e.row i).domain
  let f := (Subtype.val : U → Total Point)
  have hf : Continuous f := continuous_subtypeVal
  have : SecondCountableTopology U := (A.embedding ht hu i).secondCountableTopology
  obtain ⟨S, hs, ha, hS⟩ := exists_countable_dense_subset (f ⁻¹' B)
  let E := D ∪ f '' S
  have he : E ⊆ B := union_subset hd (image_subset_iff.mpr ha)
  have : Countable E := (hc.union (hs.image f)).to_subtype
  refine ⟨range (E.inclusion he), countable_range _, Subtype.dense_iff.mpr ?_⟩
  rw [← range_comp, val_comp_inclusion, Subtype.range_coe,
    show E = D ∪ f '' S from rfl, closure_union]
  intro p hp
  by_cases hm : p ∈ U
  · exact Or.inr ((mapsTo_image f S).closure hf (hS (show (⟨p, hm⟩ : U) ∈ f ⁻¹' B from hp)))
  exact Or.inl (hi p hm (subset_closure (mem_image_of_mem _ hp)))

/-- The countable projection obstruction rules out every coarser
metrizable topology. -/
theorem not_submetrizable : ¬ SubmetrizableSpace (Total Point) := by
  have := (A.hereditary ht hu).out univ
  let f := (Equiv.Set.univ (Total Point))
  have : SeparableSpace (Total Point) :=
    f.surjective.denseRange.separableSpace continuous_subtypeVal
  apply (A.detects ht hu).not_submetrizable _ A.identifies
  intro S hs
  obtain ⟨j, hj⟩ := CountableStages.bounded hs
  exact ⟨j, fun _ hy ↦ (hj hy).le⟩

end Atlas

end TopologyByExample.ChartDiagonal
