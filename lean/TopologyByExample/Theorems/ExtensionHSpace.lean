/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.HasClosedPoint
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Operators.ConsolidatedPart02
public import TopologyByExample.Operators.ConsolidatedPart01

/-!
# H-space structures from extreme points in the specialization order

A point comparable in the same direction with every other point gives
a pointed contraction. The constant multiplication at that point therefore
admits a homotopy unit. This applies to both one-point extension operators.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set ContinuousMap
open scoped unitInterval

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A pointed contraction gives an H-space with constant multiplication. -/
theorem admitsHSpace_of_pointed_contraction (e : X)
    (H : (ContinuousMap.const X e).HomotopyRel (ContinuousMap.id X) {e}) :
    AdmitsHSpaceStructure X :=
  ⟨⟨{ hmul := ContinuousMap.const (X × X) e
      e := e
      hmul_e_e := rfl
      eHmul := H
      hmulE := H }⟩⟩

/-- A common specialization point can serve as the homotopy unit. -/
theorem admitsHSpace_of_specializes (e : X) (h : ∀ x, x ⤳ e) :
    AdmitsHSpaceStructure X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({0} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact admitsHSpace_of_pointed_contraction e {
    toFun := S.piecewise (fun _ ↦ e) Prod.snd
    continuous_toFun := hs.continuous_piecewise_of_specializes continuous_const continuous_snd
      (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise] }

/-- A dense singleton can serve as the homotopy unit. -/
theorem admitsHSpace_of_generic_point (e : X) (h : ∀ x, e ⤳ x) :
    AdmitsHSpaceStructure X := by
  classical
  let S : Set (I × X) := Prod.fst ⁻¹' ({1} : Set I)
  have hs : IsClosed S := isClosed_singleton.preimage continuous_fst
  exact admitsHSpace_of_pointed_contraction e {
    toFun := S.piecewise Prod.snd (fun _ ↦ e)
    continuous_toFun := hs.continuous_piecewise_of_specializes continuous_snd continuous_const
      (fun p ↦ h p.2)
    map_zero_left := fun x ↦ by simp [S, Set.piecewise]
    map_one_left := fun x ↦ by simp [S, Set.piecewise]
    prop' := by rintro t _ rfl; simp [Set.piecewise] }

/-- Every open extension admits an H-space structure. -/
theorem openExtension_admitsHSpace : AdmitsHSpaceStructure (OpenExtension X) :=
  admitsHSpace_of_specializes OpenExtension.point OpenExtension.specializes_point

/-- Every closed extension admits an H-space structure. -/
theorem closedExtension_admitsHSpace : AdmitsHSpaceStructure (ClosedExtension X) :=
  admitsHSpace_of_generic_point ClosedExtension.point ClosedExtension.point_specializes

/-- In a sober hyperconnected space the generic point is a homotopy unit. -/
theorem sober_preirreducible_admitsHSpace [Nonempty X] [SoberSpace X]
    [PreirreducibleSpace X] : AdmitsHSpaceStructure X := by
  have h : IsIrreducible (univ : Set X) :=
    ⟨univ_nonempty, PreirreducibleSpace.isPreirreducible_univ⟩
  refine admitsHSpace_of_generic_point h.genericPoint fun x ↦ ?_
  rw [specializes_iff_mem_closure, h.isGenericPoint_genericPoint isClosed_univ]
  exact mem_univ x

/-- A closed point in an ultraconnected space is a homotopy unit. -/
theorem ultraconnected_hasClosedPoint_admitsHSpace [UltraconnectedSpace X]
    [HasClosedPoint X] : AdmitsHSpaceStructure X := by
  obtain ⟨p, hp⟩ := HasClosedPoint.exists_isClosed (X := X)
  refine admitsHSpace_of_specializes p fun x ↦ specializes_iff_mem_closure.mpr ?_
  obtain ⟨z, hz, hx⟩ := UltraconnectedSpace.closure_inter_closure_nonempty p x
  rw [hp.closure_eq, mem_singleton_iff] at hz
  exact hz ▸ hx

end TopologyByExample
