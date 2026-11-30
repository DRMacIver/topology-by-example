/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import TopologyByExample.Theorems.Separation

/-!
# Countability and separation properties of the one-point compactification

Mathlib's `OnePoint X` is the one-point (Alexandroff) compactification of `X`. It is always
compact (a Mathlib instance), and it is Hausdorff when `X` is Hausdorff and weakly
locally compact (through Mathlib's instance `NormalSpace (OnePoint X)`). This file adds:

* the converse for the Hausdorff property: if `OnePoint X` is Hausdorff, then `X` is Hausdorff and
  weakly locally compact;
* separability: `OnePoint X` is separable if and only if `X` is, since adding the point at
  infinity to a countable dense subset of `X` gives a countable dense subset of `OnePoint X`;
* first and second countability pass from `OnePoint X` down to `X`, an open subspace.

## Main statements

* `TopologyByExample.t2Space_onePoint`: `OnePoint X` is Hausdorff if `X` is Hausdorff and weakly
  locally compact.
* `TopologyByExample.t2Space_onePoint_iff`: the converse as well.
* `TopologyByExample.separableSpace_onePoint_iff`: `OnePoint X` is separable if and only if `X`
  is.

## Separation axioms

`OnePoint X` is T₀ (respectively T₁) if and only if `X` is, and T₂½ if and only if `X` is Hausdorff
and weakly locally compact; for a T₁ space `X` the same holds for regularity, complete regularity
and normality (`TopologyByExample.t0Space_onePoint_iff`, `TopologyByExample.t1Space_onePoint_iff`,
`TopologyByExample.t25Space_onePoint_iff`, `TopologyByExample.normalSpace_onePoint_iff`, ...).
Regularity, complete regularity, complete normality and perfect normality pass to `X`, an open
subspace; and if `X` is not normal, `OnePoint X` is not completely normal
(`TopologyByExample.not_completelyNormalSpace_onePoint`).

## Tags

one-point compactification, Alexandroff compactification, separable, Hausdorff

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace OnePoint

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- The one-point compactification of a Hausdorff, weakly locally compact space is Hausdorff. -/
theorem t2Space_onePoint [T2Space X] [WeaklyLocallyCompactSpace X] : T2Space (OnePoint X) :=
  inferInstance

/-- If the one-point compactification of `X` is Hausdorff, then `X` is weakly locally compact:
a point of `X` and the point at infinity have disjoint open neighbourhoods `U` and `V`, and the
complement of `V` is a compact set of `X` containing `U`. -/
theorem weaklyLocallyCompactSpace_of_t2Space_onePoint [T2Space (OnePoint X)] :
    WeaklyLocallyCompactSpace X where
  exists_compact_mem_nhds x := by
    obtain ⟨U, V, hU, hV, hxU, hVinf, hUV⟩ := t2_separation (OnePoint.coe_ne_infty x)
    refine ⟨((↑) ⁻¹' V : Set X)ᶜ, ((isOpen_iff_of_mem hVinf).1 hV).2, ?_⟩
    refine mem_of_superset ((hU.preimage continuous_coe).mem_nhds hxU) fun y hyU hyV ↦ ?_
    exact hUV.le_bot ⟨hyU, hyV⟩

/-- The one-point compactification of `X` is Hausdorff if and only if `X` is Hausdorff and weakly
locally compact. -/
theorem t2Space_onePoint_iff :
    T2Space (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ ⟨isOpenEmbedding_coe.isEmbedding.t2Space,
    weaklyLocallyCompactSpace_of_t2Space_onePoint⟩, fun ⟨_, _⟩ ↦ t2Space_onePoint⟩

/-- The one-point compactification of a separable space is separable: a countable dense subset of
`X` together with the point at infinity is dense. -/
instance [SeparableSpace X] : SeparableSpace (OnePoint X) := by
  obtain ⟨D, hDc, hD⟩ := exists_countable_dense X
  refine ⟨⟨insert ∞ ((↑) '' D), (hDc.image _).insert _, ?_⟩⟩
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun z ↦ ?_)
  cases z with
  | infty => exact subset_closure (mem_insert _ _)
  | coe x =>
    refine closure_mono (subset_insert _ _) ?_
    exact image_closure_subset_closure_image continuous_coe ⟨x, hD.closure_eq ▸ mem_univ x, rfl⟩

/-- The one-point compactification of `X` is separable if and only if `X` is. -/
theorem separableSpace_onePoint_iff : SeparableSpace (OnePoint X) ↔ SeparableSpace X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.separableSpace, fun _ ↦ inferInstance⟩

/-- If the one-point compactification of `X` is first countable, then so is `X`. -/
theorem firstCountableTopology_of_onePoint [FirstCountableTopology (OnePoint X)] :
    FirstCountableTopology X :=
  isOpenEmbedding_coe.isEmbedding.firstCountableTopology

/-- If the one-point compactification of `X` is second countable, then so is `X`. -/
theorem secondCountableTopology_of_onePoint [SecondCountableTopology (OnePoint X)] :
    SecondCountableTopology X :=
  isOpenEmbedding_coe.isInducing.secondCountableTopology

/-! ### The one-point compactification -/

section OnePoint

variable {X : Type*} [TopologicalSpace X]

/-- The one-point compactification of `X` is T₀ if and only if `X` is. -/
theorem t0Space_onePoint_iff : T0Space (OnePoint X) ↔ T0Space X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.isEmbedding.t0Space, fun _ ↦ inferInstance⟩

/-- The one-point compactification of `X` is T₁ if and only if `X` is. -/
theorem t1Space_onePoint_iff : T1Space (OnePoint X) ↔ T1Space X :=
  ⟨fun _ ↦ isOpenEmbedding_coe.isEmbedding.t1Space, fun _ ↦ inferInstance⟩

/-- The one-point compactification of a Hausdorff, weakly locally compact space is normal and
T₁, hence completely regular, regular and T₂½. -/
theorem t25Space_onePoint [T2Space X] [WeaklyLocallyCompactSpace X] : T25Space (OnePoint X) :=
  inferInstance

/-- The one-point compactification of `X` is T₂½ if and only if `X` is Hausdorff and weakly
locally compact. -/
theorem t25Space_onePoint_iff :
    T25Space (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ t25Space_onePoint⟩

/-- The one-point compactification of a T₁ space `X` is regular if and only if `X` is Hausdorff and
weakly locally compact. -/
theorem regularSpace_onePoint_iff [T1Space X] :
    RegularSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The one-point compactification of a T₁ space `X` is completely regular if and only if `X` is
Hausdorff and weakly locally compact. -/
theorem completelyRegularSpace_onePoint_iff [T1Space X] :
    CompletelyRegularSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- The one-point compactification of a T₁ space `X` is normal if and only if `X` is Hausdorff and
weakly locally compact. -/
theorem normalSpace_onePoint_iff [T1Space X] :
    NormalSpace (OnePoint X) ↔ T2Space X ∧ WeaklyLocallyCompactSpace X :=
  ⟨fun _ ↦ t2Space_onePoint_iff.1 inferInstance, fun ⟨_, _⟩ ↦ inferInstance⟩

/-- If the one-point compactification of `X` is regular, then so is `X`. -/
theorem regularSpace_of_onePoint [RegularSpace (OnePoint X)] : RegularSpace X :=
  isOpenEmbedding_coe.isInducing.regularSpace

/-- If the one-point compactification of `X` is completely regular, then so is `X`. -/
theorem completelyRegularSpace_of_onePoint [CompletelyRegularSpace (OnePoint X)] :
    CompletelyRegularSpace X :=
  isOpenEmbedding_coe.isInducing.completelyRegularSpace

/-- If the one-point compactification of `X` is completely normal, then so is `X`. -/
theorem completelyNormalSpace_of_onePoint [CompletelyNormalSpace (OnePoint X)] :
    CompletelyNormalSpace X :=
  isOpenEmbedding_coe.isInducing.completelyNormalSpace

/-- If the one-point compactification of `X` is perfectly normal, then so is `X`. -/
theorem perfectlyNormalSpace_of_onePoint [PerfectlyNormalSpace (OnePoint X)] :
    PerfectlyNormalSpace X :=
  isOpenEmbedding_coe.isInducing.perfectlyNormalSpace

/-- The one-point compactification of a space that is not normal is not completely normal. -/
theorem not_completelyNormalSpace_onePoint (h : ¬NormalSpace X) :
    ¬CompletelyNormalSpace (OnePoint X) :=
  not_completelyNormalSpace_of_isInducing isOpenEmbedding_coe.isInducing h

end OnePoint

end TopologyByExample
