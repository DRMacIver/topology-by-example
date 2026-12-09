/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import Mathlib.Topology.Order.ScottTopology

/-!
# Scott topologies on posets and their products

* `isScott_of_isScottTopology`: a topology satisfying the catalogue's `IsScottTopology` is
  Mathlib's Scott topology `Topology.scott P univ`.
* Scott-continuous maps (monotone maps preserving existing suprema of nonempty directed sets)
  between posets with their Scott topologies are continuous. For the Scott topology of the
  product order on `α × β` this gives continuity of the projections, of the swap map and of
  the sections `x ↦ (x, d)` and `y ↦ (c, y)`.

The topology on `α × β` is the Scott topology of the product order, supplied as a local
instance; it is in general different from the product topology.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1852

open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-- A topology that is a Scott topology in the catalogue's sense is Mathlib's Scott topology. -/
theorem isScott_of_isScottTopology {P : Type*} [PartialOrder P] {t : TopologicalSpace P}
    (h : IsScottTopology t) : @IsScott P univ _ t := by
  refine ⟨TopologicalSpace.ext_iff.2 fun U ↦ ?_⟩
  rw [h U]
  let : TopologicalSpace P := scott P univ
  have : IsScott P univ := ⟨rfl⟩
  rw [IsScott.isOpen_iff_isUpperSet_and_dirSupInaccOn (D := univ), dirSupInaccOn_univ]
  refine and_congr ⟨fun h a b hab ha ↦ h a ha b hab, fun h a ha b hab ↦ h hab ha⟩ ?_
  exact ⟨fun h _ hd hdir a ha haU ↦ h _ hd hdir a ha haU,
    fun h _ hd hdir a ha haU ↦ h hd hdir ha haU⟩

variable {α β : Type*} [PartialOrder α] [PartialOrder β]

/-- A Scott-continuous map between Scott spaces is continuous. -/
theorem continuous_of_scottContinuous [TopologicalSpace α] [IsScott α univ]
    [TopologicalSpace β] [IsScott β univ] {f : α → β} (hf : ScottContinuous f) :
    Continuous f :=
  (IsScott.scottContinuousOn_iff_continuous (D := univ) fun _ _ _ ↦ mem_univ _).1
    hf.scottContinuousOn

/-- The section `x ↦ (x, d)` is Scott-continuous for the product order. -/
theorem scottContinuous_mk_const_right (d : β) : ScottContinuous fun x : α ↦ (x, d) := by
  intro s hne _ a ha
  rw [isLUB_prod, image_image, image_image]
  refine ⟨by simpa using ha, ?_⟩
  rw [hne.image_const]
  exact isLUB_singleton

/-- The section `y ↦ (c, y)` is Scott-continuous for the product order. -/
theorem scottContinuous_mk_const_left (c : α) : ScottContinuous fun y : β ↦ (c, y) := by
  intro s hne _ a ha
  rw [isLUB_prod, image_image, image_image]
  refine ⟨?_, by simpa using ha⟩
  rw [hne.image_const]
  exact isLUB_singleton

/-- The first projection is Scott-continuous for the product order. -/
theorem scottContinuous_fst : ScottContinuous (Prod.fst : α × β → α) :=
  fun _ _ _ _ ha ↦ (isLUB_prod.1 ha).1

/-- The second projection is Scott-continuous for the product order. -/
theorem scottContinuous_snd : ScottContinuous (Prod.snd : α × β → β) :=
  fun _ _ _ _ ha ↦ (isLUB_prod.1 ha).2

/-- The swap map is Scott-continuous for the product orders. -/
theorem scottContinuous_swap : ScottContinuous (Prod.swap : α × β → β × α) := by
  intro s _ _ a ha
  rw [isLUB_prod, image_image, image_image]
  exact ⟨by simpa using (isLUB_prod.1 ha).2, by simpa using (isLUB_prod.1 ha).1⟩

section Scott

variable [TopologicalSpace α] [IsScott α univ] [TopologicalSpace β] [IsScott β univ]
  [TopologicalSpace (α × β)] [IsScott (α × β) univ]

omit [TopologicalSpace β] [IsScott β univ] in
/-- `x ↦ (x, d)` is continuous for the Scott topologies. -/
theorem continuous_mk_const_right (d : β) : Continuous fun x : α ↦ (x, d) :=
  continuous_of_scottContinuous (scottContinuous_mk_const_right d)

omit [TopologicalSpace α] [IsScott α univ] in
/-- `y ↦ (c, y)` is continuous for the Scott topologies. -/
theorem continuous_mk_const_left (c : α) : Continuous fun y : β ↦ (c, y) :=
  continuous_of_scottContinuous (scottContinuous_mk_const_left c)

omit [TopologicalSpace β] [IsScott β univ] in
/-- The first projection is continuous for the Scott topologies. -/
theorem continuous_fst_scott : Continuous (Prod.fst : α × β → α) :=
  continuous_of_scottContinuous scottContinuous_fst

omit [TopologicalSpace α] [IsScott α univ] in
/-- The second projection is continuous for the Scott topologies. -/
theorem continuous_snd_scott : Continuous (Prod.snd : α × β → β) :=
  continuous_of_scottContinuous scottContinuous_snd

omit [TopologicalSpace α] [IsScott α univ] [TopologicalSpace β] [IsScott β univ] in
/-- The swap map is continuous for the Scott topologies of the product orders. -/
theorem continuous_swap_scott [TopologicalSpace (β × α)] [IsScott (β × α) univ] :
    Continuous (Prod.swap : α × β → β × α) :=
  continuous_of_scottContinuous scottContinuous_swap

end Scott

end TopologyByExample.OpenProblems.Solutions.TbeOp1852
