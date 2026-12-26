/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CoveredNodes.Principle
public import TopologyByExample.OpenProblems.Resolved.LindelofCones.Basic
public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Definitions
public import TopologyByExample.Theorems.CompactLSpaces.Principle
import TopologyByExample.OpenProblems.Resolved.UniverseProperties.TranslatedPropertyRules
import TopologyByExample.Theorems.CorsonPerfectlyNormal
import TopologyByExample.Theorems.Separation
import Mathlib.Topology.InductiveDimension.Classes

/-!
# Lindelöf cones from a zero-dimensional compact L-space

Choose a left-separated sequence of length `ω₁` and a clopen set separating each term from
the closure of its predecessors. On the closure of the sequence every point is in only
countably many of the clopens. Mapping into the Boolean cube makes them separate points
without losing compactness or hereditary Lindelöfness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

open CorsonPerfectlyNormal.Construction

/-- A nonseparable zero-dimensional perfectly normal compact space supplies Lindelöf cones. -/
theorem ConeSpaces.lindelofCones_of_not_separableSpace {K : Type} [TopologicalSpace K]
    [CompactSpace K] [PerfectlyNormalSpace K] [ZeroDimensionalSpace K]
    (hK : ¬SeparableSpace K) : ConeSpaces.LindelofCones := by
  choose U hU hx hsub using fun a ↦ exists_isClopen_mem_of_isOpen
    (isClosed_stage hK a).isOpen_compl (seq_notMem_stage hK a)
  let f : K → OmegaOne → Bool := fun x a ↦ (U a).boolIndicator x
  have hf : Continuous f := continuous_pi fun a ↦ (continuous_boolIndicator_iff_isClopen _).2 (hU a)
  let Y := f '' kernel hK
  have : CompactSpace Y := isCompact_iff_compactSpace.mp ((isCompact_kernel hK).image hf)
  have : CompactSpace (kernel hK) := isCompact_iff_compactSpace.mp (isCompact_kernel hK)
  have : PerfectlyNormalSpace Y := by
    refine SuslinCantorCone.perfectlyNormalSpace_image
      (f := fun x : kernel hK ↦ (⟨f x, mem_image_of_mem _ x.property⟩ : Y))
      (Continuous.subtype_mk (f := fun x : kernel hK ↦ f x) (hf.comp continuous_subtypeVal) _) ?_
    rintro ⟨_, x, hx', rfl⟩
    exact ⟨⟨x, hx'⟩, rfl⟩
  let C := fun a : OmegaOne ↦ {y : Y | y.val a = true}
  let z : OmegaOne → Y := fun a ↦
    ⟨f (seq hK a), mem_image_of_mem _ (subset_closure (mem_range_self a))⟩
  have hz (a : OmegaOne) : z a ∈ C a := ((U a).mem_iff_boolIndicator _).mp (hx a)
  have hne {a b : OmegaOne} (hab : a < b) : C a ≠ C b := by
    intro he
    have h : z a ∈ C b := he ▸ hz a
    exact hsub b (((U b).mem_iff_boolIndicator _).mpr h)
      (subset_closure (mem_image_of_mem _ hab))
  refine ⟨Y, _, C, fun _ ↦ ∅, inferInstance, inferInstance,
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace, ?_, fun a ↦ ⟨z a, hz a⟩,
    ?_, ?_, fun _ ↦ isClopen_empty, ?_⟩
  · exact fun a ↦ (isClopen_discrete ({true} : Set Bool)).preimage
      ((continuous_apply a).comp continuous_subtypeVal)
  · intro a b h
    exact le_antisymm (le_of_not_gt fun h' ↦ hne h' h.symm) (le_of_not_gt fun h' ↦ hne h' h)
  · rintro ⟨_, x, hx', rfl⟩
    obtain ⟨b, hb⟩ := exists_mem_stage hK hx'
    refine (OmegaOne.countable_Iio b).mono fun a ha ↦ ?_
    exact lt_of_not_ge fun h ↦ hsub a (((U a).mem_iff_boolIndicator _).mpr ha) (stage_mono hK h hb)
  · intro x y h _
    exact Subtype.ext (funext fun a ↦ Bool.eq_iff_iff.mpr (h a))

/-- The compact L-space principle gives Lindelöf cones. -/
theorem CompactLSpaces.CompactLSpacePrinciple.lindelofCones
    (h : CompactLSpaces.CompactLSpacePrinciple) : ConeSpaces.LindelofCones := by
  obtain ⟨t, ht⟩ := h
  have := ht.perfectlyNormalSpace
  exact ConeSpaces.lindelofCones_of_not_separableSpace ht.not_separableSpace

/-- Finite covers by nodes give a zero-dimensional compact L-space, hence Lindelöf cones. -/
theorem CompactLSpaces.CoveredNodesPrinciple.lindelofCones
    (h : CompactLSpaces.CoveredNodesPrinciple) : ConeSpaces.LindelofCones := by
  obtain ⟨t, ht⟩ := h
  have := ht.perfectlyNormalSpace
  exact ConeSpaces.lindelofCones_of_not_separableSpace ht.not_separableSpace

namespace UniverseProperty

/-- If `Hu` holds and an uncountable Q-set exists, then `Hp` forces separability for
zero-dimensional perfectly normal compacta. -/
theorem separableSpace_of_Hp_of_Hu_of_not_E (hp : Hp) (hb : Hu) (he : ¬E)
    (K : Type) [TopologicalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]
    [ZeroDimensionalSpace K] : SeparableSpace K := by
  by_contra hK
  have lc := ConeSpaces.lindelofCones_of_not_separableSpace hK
  exact Hp_iff_catalogue.mp hp (lc.exists_corsonCompactum (Hu_iff.mp hb)
    (not_not.mp (mt E_iff.mpr he)))

/-- When the tower number is large, a zero-dimensional compact L-space refutes `Hp`.
This applies in particular to the iteration preserving such a space while killing Souslin trees. -/
theorem separableSpace_of_Hp_of_C (hp : Hp) (hc : C)
    (K : Type) [TopologicalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]
    [ZeroDimensionalSpace K] : SeparableSpace K :=
  separableSpace_of_Hp_of_Hu_of_not_E hp (C_imp_Hu hc) (C_imp_not_E hc) K

/-- The three simultaneous counterexamples given by a zero-dimensional compact L-space
in a universe with large tower number and Souslin's hypothesis. -/
theorem joint_not_Hp_of_clopen_L_space (hc : C) (ho : O)
    {K : Type} [TopologicalSpace K] [CompactSpace K] [PerfectlyNormalSpace K]
    [ZeroDimensionalSpace K] (hK : ¬SeparableSpace K) : M ∧ Hu ∧ ¬D ∧ O ∧ ¬Hp :=
  ⟨not_D_imp_M (C_imp_not_D hc), C_imp_Hu hc, C_imp_not_D hc, ho,
    fun hp ↦ hK (separableSpace_of_Hp_of_C hp hc K)⟩

end UniverseProperty

end TopologyByExample
