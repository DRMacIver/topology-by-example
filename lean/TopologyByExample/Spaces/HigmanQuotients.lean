/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DyadicSubgroup
public import TopologyByExample.Spaces.TowerHomotopy
public import TopologyByExample.Spaces.StepInduced
public import TopologyByExample.Theorems.IntermediateOrbits
import TopologyByExample.Theorems.AsphericalComparison

/-!
# The intermediate quotient corresponding to the dyadic subgroup

Use the same finite step functions for both quotients. The marked chain
comparison identifies the homology of one with that of the acyclic Higman
complex and the homology of the other with that of the circle tower.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.DyadicDouble

open GroupTheory StepOrbits

/-- The quotient by all constant translations. -/
abbrev Base := StepOrbits.Space HigmanGroup

/-- The quotient by the image of the fundamental group of the tower. -/
abbrev Middle := Intermediate inclusion.range

/-- Projection from the intermediate quotient to the full quotient. -/
abbrev f : C(Middle, Base) := forgetStage inclusion.range

/-- A point in the intermediate quotient. -/
def y : Middle := stage inclusion.range 1

theorem map_injective (z : Middle) : Function.Injective (FundamentalGroup.map f z) := by
  have := contractible (G := HigmanGroup)
  have : SimplyConnectedSpace (Total HigmanGroup) := CWComplexes.contractible_simplyConnected
  exact forgetStage_injective inclusion.range z

theorem base_path : PathConnectedSpace Base := by
  have := contractible (G := HigmanGroup)
  exact quotient_covering.surjective.pathConnectedSpace quotient_covering.continuous

theorem middle_path : PathConnectedSpace Middle := by
  have := contractible (G := HigmanGroup)
  exact (stage_covering inclusion.range).surjective.pathConnectedSpace
    (stage_covering inclusion.range).continuous

theorem base_local : LocalHomotopy.LocalContractible Base :=
  CoverCharts.localContractible quotient_covering.isCoveringMap.isLocalHomeomorph
    quotient_covering.surjective total_localContractible

theorem middle_local : LocalHomotopy.LocalContractible Middle :=
  CoverCharts.localContractible (stage_covering inclusion.range).isCoveringMap.isLocalHomeomorph
    (stage_covering inclusion.range).surjective total_localContractible

theorem base_asph : AsphericalSpace Base :=
  LabelCover.aspherical_of_cover quotient_covering contractible

theorem middle_asph : AsphericalSpace Middle :=
  LabelCover.aspherical_of_cover (stage_covering inclusion.range) contractible

theorem base_group (z : Base) : Nonempty (HigmanGroup ≃* FundamentalGroup Base z) :=
  LabelCover.group_of_cover quotient_covering contractible z

theorem base_acyclic : AcyclicSpace Base := by
  have := base_path
  have := base_asph
  have := HigmanActing.aspherical
  have := HigmanActing.pathConnected
  obtain ⟨e⟩ := base_group (f y)
  refine ⟨base_path, fun n hn ↦ ?_⟩
  obtain ⟨l⟩ := Copies.asphericalComparison (f y) HigmanActing.x
    (e.symm.trans presentation.symm) n
  have := HigmanActing.acyclic.vanish n hn
  exact l.injective.subsingleton

/-- The intermediate quotient has the integral homology of the tower. -/
theorem tower (n : ℕ) :
    Nonempty (SingularHomology ℤ Middle n ≃ₗ[ℤ] SingularHomology ℤ CircleTower.Space n) := by
  have := middle_path
  have := middle_asph
  have := CircleTower.aspherical
  have := CircleTower.pathConnected
  obtain ⟨e⟩ := LabelCover.group_of_cover (stage_covering inclusion.range) contractible y
  exact Copies.asphericalComparison y (CircleTower.level 0 1)
    (e.symm.trans (MonoidHom.ofInjective injective).symm) n

theorem middle_tf : TorsionFreeHomologySpace Middle := by
  refine ⟨fun n x k hk h ↦ ?_⟩
  obtain ⟨e⟩ := tower n
  apply e.injective
  rw [map_zero]
  exact CircleTower.torsionFree.out _ _ k hk (by rw [← map_nsmul, h, map_zero])

theorem middle_infinite : ¬ FinitelyGeneratedHomologySpace Middle := by
  intro h
  obtain ⟨N, hN⟩ := h.bounded
  refine CircleTower.infinite ⟨⟨N, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · have := hN n hn
    exact (tower n).some.symm.injective.subsingleton
  · have := h.fg n
    exact Module.Finite.equiv (tower n).some

end TopologyByExample.DyadicDouble
