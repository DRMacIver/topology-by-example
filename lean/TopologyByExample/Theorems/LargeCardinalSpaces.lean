/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MeasurableExamples
public import TopologyByExample.Theorems.WellOrderUpperSets
public import TopologyByExample.Theorems.CompactHausdorffExamples
public import TopologyByExample.Theorems.FortSpaces
public import TopologyByExample.Theorems.OrderExtra
public import TopologyByExample.Theorems.Door

/-!
# Spaces above the measurable cardinal bound

Each construction admits an injection of the given set of measurable size.
The existence of such a set is always an explicit assumption.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Set Topology

namespace TopologyByExample.BelowMeasurable

/-- The upper sets of a well-order give a rigid topology on a set of measurable size. -/
theorem exists_rigid (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), RigidSpace X ∧ ¬BelowMeasurable X := by
  classical
  obtain ⟨A, hA⟩ := h
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT A := ⟨(IsWellOrder.wf (α := A) (r := WellOrderingRel)).apply⟩
  exact ⟨WithUpperSet A, inferInstance, inferInstance, hA.not_below⟩

/-- Adjoining a last element gives a compact ordinal space above the bound. -/
theorem exists_ordinal (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), OrdinalTopologySpace X ∧ CompactSpace X ∧
      ¬BelowMeasurable X := by
  classical
  obtain ⟨A, hA⟩ := h
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : WellFoundedLT A := ⟨(IsWellOrder.wf (α := A) (r := WellOrderingRel)).apply⟩
  let := WellFoundedLT.toOrderBot (WithTop A)
  let := WellFoundedLT.conditionallyCompleteLinearOrderBot (WithTop A)
  let : TopologicalSpace (WithTop A) := Preorder.topology _
  have : OrderTopology (WithTop A) := ⟨rfl⟩
  refine ⟨WithTop A, inferInstance, ⟨inferInstance, inferInstance, inferInstance⟩, ?_,
    fun hb ↦ hA.not_below (of_injective WithTop.coe_injective hb)⟩
  exact ⟨by simpa using (isCompact_Icc (a := (⊥ : WithTop A)) (b := ⊤))⟩

/-- The Fort space over a measurable set is almost discrete and Eberlein compact. -/
theorem exists_fort (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), AlmostDiscreteSpace X ∧ EberleinCompactSpace X ∧
      ¬BelowMeasurable X := by
  obtain ⟨A, hA⟩ := h
  have : Infinite A := not_finite_iff_infinite.mp fun hf ↦ hA.not_below of_countable
  let : TopologicalSpace A := ⊥
  have : DiscreteTopology A := ⟨rfl⟩
  exact ⟨OnePoint A, inferInstance, FortSpaces.almostDiscreteSpace,
    CompactHausdorff.fort_eberleinCompact, fun hb ↦
      hA.not_below (of_injective OnePoint.coe_injective hb)⟩

/-- Ultrafilters on a measurable set give a large Stonean space. -/
theorem exists_stonean (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), (CompactSpace X ∧ T2Space X ∧
      ExtremallyDisconnected X) ∧ ¬BelowMeasurable X := by
  obtain ⟨A, hA⟩ := h
  exact ⟨Ultrafilter A, inferInstance, ⟨inferInstance, inferInstance,
    extremallyDisconnected_ultrafilter A⟩,
    fun hb ↦ hA.not_below (of_injective Ultrafilter.pure_injective hb)⟩

private theorem not_below_cube {A B : Type} (ha : MeasurableSize A) [Nontrivial B] :
    ¬BelowMeasurable (A → B) := by
  classical
  obtain ⟨b, c, hbc⟩ := exists_pair_ne B
  intro hb
  apply ha.not_below
  refine of_injective (f := fun a i ↦ if a = i then b else c) ?_ hb
  intro i j he
  by_contra hn
  exact hbc (by simpa [Ne.symm hn] using congrFun he i)

/-- The Cantor cube on a measurable set is dyadic and above the bound. -/
theorem exists_dyadic (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), DyadicSpace X ∧ ¬BelowMeasurable X := by
  obtain ⟨A, hA⟩ := h
  exact ⟨A → Bool, inferInstance, ⟨inferInstance, inferInstance,
    Or.inr ⟨A, id, continuous_id, Function.surjective_id⟩⟩, not_below_cube hA⟩

/-- The unit cube on a measurable set is compact, Hausdorff and path connected. -/
theorem exists_cube (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      PathPreconnectedSpace X ∧ ¬BelowMeasurable X := by
  obtain ⟨A, hA⟩ := h
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.mp
    ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, unitInterval.zero_mem⟩)
  exact ⟨A → unitInterval, inferInstance, inferInstance, inferInstance,
    ⟨fun _ _ ↦ Joined.pi fun _ ↦ PathConnectedSpace.joined _ _⟩, not_below_cube hA⟩

/-- Cofinite spaces also witness failure of the bound. -/
theorem exists_cofinite (h : ∃ A : Type, MeasurableSize A) :
    ∃ (X : Type) (_ : TopologicalSpace X), HasCofiniteTopology X ∧ ¬BelowMeasurable X := by
  obtain ⟨A, hA⟩ := h
  exact ⟨_root_.CofiniteTopology A, inferInstance, HasCofiniteTopology.canonical,
    fun hb ↦ hA.not_below (of_injective _root_.CofiniteTopology.of.injective hb)⟩

end TopologyByExample.BelowMeasurable
