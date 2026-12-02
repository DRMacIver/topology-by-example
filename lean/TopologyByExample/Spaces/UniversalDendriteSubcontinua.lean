/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.UniversalDendriteRetainedStages
public import TopologyByExample.Theorems.DendriteArcAttachments

/-!
# Continuumwise density of the retained ports

Every nondegenerate subcontinuum contains a retained nondegenerate coordinate image,
and hence one of the countably many rational ports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.UniversalDendriteConstruction

open SequentialInverseLimit

/-- Retaining a nondegenerate coordinate image stays inside every later image of a continuum. -/
theorem forward_mem_projection_image {C : Set Space} (hC : IsPreconnected C)
    {n : ℕ} (hCn : ¬(projection (X := fun n ↦ (stage n).carrier) bonding n '' C).Subsingleton)
    (m : ℕ) (hnm : n ≤ m) {y : (stage n).carrier}
    (hy : y ∈ projection (X := fun n ↦ (stage n).carrier) bonding n '' C) :
    forward (X := fun n ↦ (stage n).carrier) inclusion n m hnm y ∈
      projection (X := fun n ↦ (stage n).carrier) bonding m '' C := by
  induction m, hnm using Nat.le_induction with
  | base => simpa only [forward_self, ContinuousMap.id_apply] using hy
  | succ m hnm ih =>
    obtain ⟨z, hzC, hz⟩ := ih
    rw [forward_succ inclusion n m hnm]
    change inclusion m (forward inclusion n m hnm y) ∈ _
    rw [← hz, ← bonding_projection (X := fun n ↦ (stage n).carrier) bonding m z]
    apply DendriteTheory.ArcAttachment.base_projection_mem
      (attachmentPoint m) (hC.image _
        (projection (X := fun n ↦ (stage n).carrier) bonding (m + 1)).continuous.continuousOn)
      ?_ (mem_image_of_mem _ hzC)
    change ¬(bonding m ''
      (projection (X := fun n ↦ (stage n).carrier) bonding (m + 1) '' C)).Subsingleton
    rw [bonding_projection_image (X := fun n ↦ (stage n).carrier) bonding C m]
    exact not_subsingleton_projection_image_of_le (X := fun n ↦ (stage n).carrier) bonding hnm hCn

/-- A compact subcontinuum contains the retained copy of every nondegenerate projection. -/
theorem retained_mem_subcontinuum {C : Set Space} (hCc : IsCompact C) (hC : IsPreconnected C)
    {n : ℕ} (hCn : ¬(projection (X := fun n ↦ (stage n).carrier) bonding n '' C).Subsingleton)
    {y : (stage n).carrier}
    (hy : y ∈ projection (X := fun n ↦ (stage n).carrier) bonding n '' C) :
    retained n y ∈ C := by
  apply (mem_compact_iff_projections (X := fun n ↦ (stage n).carrier) bonding hCc _).mpr
  intro m
  rcases le_total n m with hnm | hmn
  · rw [show projection (X := fun n ↦ (stage n).carrier) bonding m (retained n y) =
        forward inclusion n m hnm y from
      projection_retainedStage (X := fun n ↦ (stage n).carrier)
        bonding inclusion bonding_inclusion n m hnm y]
    exact forward_mem_projection_image hC hCn m hnm hy
  · obtain ⟨z, hzC, hz⟩ := hy
    refine ⟨z, hzC, ?_⟩
    apply projection_eq_of_le (X := fun n ↦ (stage n).carrier) bonding hmn
    exact hz.trans (projection_retainedStage_self (X := fun n ↦ (stage n).carrier)
      bonding inclusion bonding_inclusion n y).symm

/-- The countable set of all rational ports retained from all finite stages. -/
def retainedPorts : Set Space := ⋃ n, range (fun i ↦ retained n ((stage n).port i))

/-- The retained-port set is countable. -/
theorem countable_retainedPorts : retainedPorts.Countable :=
  countable_iUnion fun _ ↦ countable_range _

/-- Every nondegenerate subcontinuum contains a retained rational port. -/
theorem retainedPorts_meets_subcontinuum {C : Set Space} (hCc : IsCompact C)
    (hC : IsPreconnected C) (hCn : ¬C.Subsingleton) : (C ∩ retainedPorts).Nonempty := by
  obtain ⟨n, hn⟩ := exists_not_subsingleton_projection_image
    (X := fun n ↦ (stage n).carrier) bonding hCn
  obtain ⟨y, hyC, i, hi⟩ := (stage n).port_meets_subcontinuum
    (hCc.image (projection (X := fun n ↦ (stage n).carrier) bonding n).continuous)
    (hC.image _ (projection (X := fun n ↦ (stage n).carrier) bonding n).continuous.continuousOn) hn
  exact ⟨retained n y, retained_mem_subcontinuum hCc hC hn hyC,
    mem_iUnion.mpr ⟨n, i, congrArg (retained n) hi⟩⟩

end TopologyByExample.UniversalDendriteConstruction
