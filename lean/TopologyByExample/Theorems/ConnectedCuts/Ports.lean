/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.CutMap
public import TopologyByExample.Theorems.ConnectedCuts.Unions
public import TopologyByExample.Theorems.ConnectedCuts.LargeSubgroup

/-!
# Traces on the two endpoint halves

Extend a clopen of one half by zero on the other half. Its cut vector is
exactly its trace on the labelled points of the half. With a constant
kernel every nonempty clopen must then contain a labelled point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

variable {X : Type*} [TopologicalSpace X] {p q : Coordinate → X} {H : Set X}

theorem clopen_image_subtype (hH : IsClopen H) {U : Set H} (hu : IsClopen U) :
    IsClopen (Subtype.val '' U) :=
  ⟨hH.isClosed.isClosedMap_subtypeVal _ hu.isClosed,
    hH.isOpen.isOpenMap_subtypeVal _ hu.isOpen⟩

omit [TopologicalSpace X] in
theorem Orients.trace (h : Orients p q H) (U : Set H) :
    delta p q (label (Subtype.val '' U)) = mark (h.port ⁻¹' U) := by
  classical
  funext i
  have hne (z : X) (hz : z ∉ H) : z ∉ Subtype.val '' U := by
    rintro ⟨y, _, rfl⟩
    exact hz y.property
  have he (z : X) (hz : z ∈ H) : z ∈ Subtype.val '' U ↔ (⟨z, hz⟩ : H) ∈ U :=
    Subtype.val_injective.mem_set_image (s := U) (a := (⟨z, hz⟩ : H))
  rw [delta, label_apply, label_apply, mark_apply, mem_preimage]
  by_cases hp : p i ∈ H
  · rw [Orients.port, dite_eq_left hp, ite_eq_right (hne _ ((h i).mp hp)), add_zero]
    simp only [he _ hp]
  · have hq : q i ∈ H := Classical.byContradiction fun hq ↦ hp ((h i).mpr hq)
    rw [Orients.port, dite_eq_right hp, ite_eq_right (hne _ hp), zero_add]
    simp only [he _ hq]

theorem Orients.trace_mem (h : Orients p q H) (hH : IsClopen H) (U : Set H)
    (hu : IsClopen U) : mark (h.port ⁻¹' U) ∈ cutSet p q :=
  ⟨_, label_continuous (clopen_image_subtype hH hu), h.trace U⟩

theorem Orients.hits (h : Orients p q H) (hH : IsClopen H) (hk : ConstantKernel p q)
    (U : Set H) (hu : IsClopen U) (hn : U.Nonempty) : (h.port ⁻¹' U).Nonempty := by
  classical
  by_contra! he
  have hz : delta p q (label (Subtype.val '' U)) = 0 := by
    rw [h.trace, he]
    funext i
    simp [mark_apply]
  obtain ⟨u, hu'⟩ := hn
  let v := h.compl.port (basisPoint 0)
  have hv : v.val ∉ Subtype.val '' U := by
    rintro ⟨y, _, hy⟩
    exact v.property (hy ▸ y.property)
  have he' := hk _ (label_continuous (clopen_image_subtype hH hu)) hz u.val v.val
  rw [label_apply, label_apply, ite_eq_right hv, ite_eq_left (mem_image_of_mem _ hu')] at he'
  exact one_ne_zero he'

/-- Both clopen algebras countable implies only countably many cuts. -/
theorem countable_cuts_of_halves (h₀ : {U : Set H | IsClopen U}.Countable)
    (h₁ : {U : Set (↥Hᶜ) | IsClopen U}.Countable) (p q : Coordinate → X) :
    (cutSet p q).Countable := by
  let g := fun t : Set H × Set (↥Hᶜ) ↦
    delta p q (label (Subtype.val '' t.1 ∪ Subtype.val '' t.2))
  refine ((h₀.prod h₁).image g).mono ?_
  rintro _ ⟨f, hf, rfl⟩
  obtain ⟨U, hu, rfl⟩ := label_repr hf
  refine ⟨(Subtype.val ⁻¹' U, Subtype.val ⁻¹' U),
    ⟨hu.preimage continuous_subtypeVal, hu.preimage continuous_subtypeVal⟩, ?_⟩
  dsimp only [g]
  rw [image_preimage_eq_inter_range, image_preimage_eq_inter_range, Subtype.range_coe,
    Subtype.range_coe, ← inter_union_distrib_left, union_compl_self, inter_univ]

end TopologyByExample.ConnectedCuts.Boolean
