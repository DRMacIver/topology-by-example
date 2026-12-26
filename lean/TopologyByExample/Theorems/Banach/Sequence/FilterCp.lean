/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Sequence.FilterSum
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Separation.CompletelyRegular

/-!
# Pointwise function spaces on one-point filter extensions

A continuous function on a filter space is determined by its value at
the distinguished point and a function tending to zero along the filter.
This decomposition respects the pointwise topology. For a free filter on
an infinite set, the filter null space absorbs the extra coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Filter Topology TopologicalSpace

namespace TopologyByExample.Banach

variable {ι V : Type*} [TopologicalSpace (Option ι)] {ℱ : Filter ι}

/-- The one-point extension with isolated ordinary points and neighbourhood
filter `ℱ` at the added point, traced on the ordinary points. -/
def IsFilterExtension (ℱ : Filter ι) : Prop :=
  ∀ U : Set (Option ι), IsOpen U ↔ (none ∈ U → {i | some i ∈ U} ∈ ℱ)

namespace IsFilterExtension

/-- The one-point extension of a discrete set by a free filter is T₁. -/
theorem t1Space (h : IsFilterExtension ℱ) (hℱ : ℱ ≤ cofinite) : T1Space (Option ι) := by
  refine ⟨fun x ↦ isOpen_compl_iff.mp ((h _).mpr fun hx ↦ ?_)⟩
  cases x with
  | none => exact (hx rfl).elim
  | some i =>
    apply hℱ
    rw [mem_cofinite]
    refine (Set.finite_singleton i).subset fun j hj ↦ ?_
    exact Option.some.inj (show some j = some i from not_not.mp hj)

/-- Clopens form a basis in every free filter space. -/
theorem zeroDimensionalSpace (h : IsFilterExtension ℱ) (hℱ : ℱ ≤ cofinite) :
    ZeroDimensionalSpace (Option ι) := by
  let := h.t1Space hℱ
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ IsClopen.isOpen hs)
    (fun x U hx hU ↦ ?_)
  cases x with
  | none => exact ⟨U, ⟨isOpen_compl_iff.mp ((h _).mpr fun hn ↦ (hn hx).elim), hU⟩,
      hx, Set.Subset.rfl⟩
  | some i =>
    exact ⟨{some i}, ⟨isClosed_singleton,
      (h _).mpr fun hn ↦ by cases (show none = some i from hn)⟩,
      rfl, Set.singleton_subset_iff.mpr hx⟩

/-- Free filter spaces are Tychonoff. -/
theorem t35Space (h : IsFilterExtension ℱ) (hℱ : ℱ ≤ cofinite) : T35Space (Option ι) := by
  let := h.t1Space hℱ
  let := h.zeroDimensionalSpace hℱ
  exact ⟨⟩

variable [TopologicalSpace V]

/-- Continuity is equivalent to convergence along the filter. -/
theorem continuous_iff (h : IsFilterExtension ℱ) {f : Option ι → V} :
    Continuous f ↔ Tendsto (fun i ↦ f (some i)) ℱ (𝓝 (f none)) := by
  rw [continuous_def, tendsto_nhds]
  exact ⟨fun hf U hU ↦ (h _).mp (hf U hU), fun hf U hU ↦ (h _).mpr (hf U hU)⟩

variable [AddGroup V] [IsTopologicalAddGroup V]

/-- Recording the differences from the distinguished value and the value
itself gives a homeomorphism for the pointwise topologies. -/
def cpProd (h : IsFilterExtension ℱ) :
    {f : Option ι → V // Continuous f} ≃ₜ filterNull ℱ V × V where
  toFun f := (⟨fun i ↦ f.val (some i) - f.val none, by
    simpa only [sub_self] using ((h.continuous_iff.mp f.property).sub_const (f.val none))⟩,
    f.val none)
  invFun g := ⟨fun i ↦ i.elim g.2 (fun j ↦ g.1.val j + g.2), by
    apply h.continuous_iff.mpr
    change Tendsto (fun i ↦ g.1.val i + g.2) ℱ (𝓝 g.2)
    simpa only [zero_add] using g.1.property.add_const g.2⟩
  left_inv f := by
    apply Subtype.ext
    funext i
    cases i with
    | none => rfl
    | some i => exact sub_add_cancel _ _
  right_inv g := by
    refine Prod.ext (Subtype.ext (funext fun i ↦ ?_)) rfl
    exact add_sub_cancel_right _ _
  continuous_toFun := by
    apply Continuous.prodMk
    · apply Continuous.subtype_mk
      apply continuous_pi
      intro i
      exact ((continuous_apply (some i)).comp continuous_subtypeVal).sub
        ((continuous_apply none).comp continuous_subtypeVal)
    exact (continuous_apply none).comp continuous_subtypeVal
  continuous_invFun := by
    apply Continuous.subtype_mk
    apply continuous_pi
    intro i
    cases i with
    | none => exact continuous_snd
    | some i =>
      exact ((continuous_apply i).comp (continuous_subtypeVal.comp continuous_fst)).add
        continuous_snd

/-- Continuous functions on a free filter space, with pointwise convergence,
are homeomorphic to functions tending to zero along the filter. -/
def cp [Infinite ι] (h : IsFilterExtension ℱ) (hℱ : ℱ ≤ cofinite) :
    {f : Option ι → V // Continuous f} ≃ₜ filterNull ℱ V :=
  h.cpProd.trans (filterNullProd hℱ).symm

end IsFilterExtension

/-- The property of being homeomorphic to one's own power depends only on
the homeomorphism type of the space. -/
theorem homeomorphic_power_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (κ : Type*) :
    Nonempty (X ≃ₜ (κ → X)) ↔ Nonempty (Y ≃ₜ (κ → Y)) := by
  let p : (κ → X) ≃ₜ (κ → Y) := Homeomorph.piCongrRight (fun _ ↦ e)
  exact ⟨fun ⟨h⟩ ↦ ⟨e.symm.trans (h.trans p)⟩, fun ⟨h⟩ ↦ ⟨e.trans (h.trans p.symm)⟩⟩

end TopologyByExample.Banach
