/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LSpaces.SphereFibres
public import TopologyByExample.Spaces.LSpaces.SphereProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.LocalOrder

/-!
# Subspaces of Filippov's resolved sphere

The quotient still has uncountably many disjoint copies of the circle.
Every subspace is separable by lifting it to the resolved disk.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.FilippovSphere

open Set Topology Cardinal TopologicalSpace FilippovDiskConstructions

variable (h : continuum.{0} = aleph 1)

/-- The resolved sphere is uncountable, as its projection covers a Luzin set. -/
theorem uncountable : Uncountable (Space h) := by
  rw [← not_countable_iff]
  intro hc
  have : Countable S2 := (surjective_projection h).countable
  exact (isLuzinSet_luzin h).not_countable (Set.to_countable _)

/-- The resolved sphere has distinct points. -/
theorem nontrivial : Nontrivial (Space h) := by
  have := uncountable h
  infer_instance

/-- Every subspace is a continuous image of a subspace of the resolved disk. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace (Space h) := by
  let f := collapse (inside h)
  have hf := quotientMap h
  refine ⟨fun A ↦ ?_⟩
  have : SeparableSpace (f ⁻¹' A) :=
    (CompactHausdorff.filippovDisk_hereditarilySeparable h).out _
  let g : (f ⁻¹' A) → A := fun x ↦ ⟨f x.val, x.property⟩
  have hg : Function.Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hf.surjective y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hg.denseRange.separableSpace
    ((hf.continuous.comp continuous_subtypeVal).subtype_mk _)

/-- Removing a countable set leaves at least one whole circular fibre. -/
theorem not_hasCountableDispersionSet : ¬ HasCountableDispersionSet (Space h) := by
  rintro ⟨D, hD, hd⟩
  obtain ⟨y, hy, hmiss⟩ := not_subset.mp (show ¬ luzin h ⊆ projection h '' D from
    fun he ↦ (isLuzinSet_luzin h).not_countable ((hD.image _).mono he))
  obtain ⟨e⟩ := circle_fibre h hy
  let F := {x | projection h x = y}
  have : PathConnectedSpace S1 := pathConnectedSpace_S1
  have : PathConnectedSpace F := e.surjective.pathConnectedSpace e.continuous
  have hc : IsPreconnected F := isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have hn : Nontrivial S1 :=
    ⟨⟨⟨1, by simp⟩, ⟨-1, by simp⟩, fun h ↦ by
      have := congrArg Subtype.val h
      norm_num at this⟩⟩
  have hF : F.Nontrivial := Set.nontrivial_coe_sort.mp e.injective.nontrivial
  exact hF.not_subsingleton (hd F (fun x hx hxD ↦ hmiss ⟨x, hxD, hx⟩) hc)

end TopologyByExample.FilippovSphere
