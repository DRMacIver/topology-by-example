/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CountableCompactSubsets
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DenseSaturation
import TopologyByExample.Theorems.TightnessNetworkBounds

/-!
# Countable compact subspaces and finite discrete subspaces

In the topology of saturated sets the space is locally countable.
Discrete subsets there are T₁ in the original topology and hence
compact in the absence of infinite discrete subspaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.CompactSetsCountable

theorem hereditarilySeparable {X : Type*} [TopologicalSpace X]
    [NoInfiniteDiscreteSubspace X] (h : CompactSetsCountable X) :
    HereditarilySeparableSpace X := by
  constructor
  intro S
  have : NoInfiniteDiscreteSubspace S :=
    NoInfiniteDiscreteSubspace.of_embedding IsEmbedding.subtypeVal
  obtain ⟨K, hd, hc, -⟩ := NoInfiniteDiscreteSubspace.dense_compact S
  exact ⟨K, h.of_injective continuous_subtypeVal Subtype.val_injective _ hc, hd⟩

@[instance_reducible]
private def refined (X : Type*) [TopologicalSpace X] : TopologicalSpace X where
  IsOpen U := ∀ x ∈ U, ∀ y, SpecLE x y → y ∈ U
  isOpen_univ := fun _ _ _ _ ↦ trivial
  isOpen_inter _ _ hu hv := fun x hx y he ↦ ⟨hu x hx.1 y he, hv x hx.2 y he⟩
  isOpen_sUnion S hs := by
    intro x hx y he
    obtain ⟨U, hu, hx⟩ := mem_sUnion.mp hx
    exact mem_sUnion.mpr ⟨U, hu, hs U hu x hx y he⟩

private theorem loc {X : Type*} [TopologicalSpace X] (h : CompactSetsCountable X) :
    @LocallyCountableSpace X (refined X) := by
  refine @LocallyCountableSpace.mk X (refined X) ?_
  intro x
  have ho : @IsOpen X (refined X) (saturation {x}) :=
    isSaturated_iff_forall_specLE.mp (isSaturated_saturation _)
  exact ⟨_, @IsOpen.mem_nhds X (refined X) _ _ ho (mem_saturation_singleton x),
    h _ (isCompact_saturation_singleton x)⟩

private theorem spread {X : Type*} [TopologicalSpace X] [NoInfiniteDiscreteSubspace X]
    (h : CompactSetsCountable X) : @CountableSpread X (refined X) := by
  refine @CountableSpread.mk X (refined X) ?_
  intro D hd
  have : T1Space D := by
    refine t1Space_iff_specializes_imp_eq.mpr fun x y e ↦ ?_
    obtain ⟨V, ho, he⟩ :=
      (@isDiscrete_iff_forall_mem_exists_isOpen X (refined X) D).mp hd y.val y.property
    have hv := (he.symm.subset (mem_singleton y.val)).1
    have hx : x.val ∈ V := ho y.val hv x.val
      (specLE_iff_specializes.mpr (e.map continuous_subtypeVal))
    exact Subtype.ext (he.subset ⟨hx, x.property⟩)
  have : NoInfiniteDiscreteSubspace D :=
    NoInfiniteDiscreteSubspace.of_embedding IsEmbedding.subtypeVal
  have : NoetherianSpace D := NoInfiniteDiscreteSubspace.noetherian
  exact h D (isCompact_iff_compactSpace.mpr inferInstance)

/-- Apply the locally countable cardinal bound in the topology of saturated sets. -/
theorem alephOne {X : Type*} [TopologicalSpace X] [NoInfiniteDiscreteSubspace X]
    (h : CompactSetsCountable X) (hu : ¬Countable X) : #X = ℵ₁ :=
  (@SatN.mk_le_aleph_one_of_countableSpread X (refined X) h.spread h.loc).antisymm
    (aleph_one_le_iff.mpr (lt_of_not_ge (mt mk_le_aleph0_iff.mp hu)))

end TopologyByExample.CompactSetsCountable
