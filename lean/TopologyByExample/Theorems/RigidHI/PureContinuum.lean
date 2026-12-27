/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RigidHI.Pure
public import TopologyByExample.Theorems.HyperspaceDimension.Nested
import TopologyByExample.Theorems.HyperspaceDimension.Descent
import TopologyByExample.Theorems.LightDimension
import TopologyByExample.Theorems.MarkedSheetsSections

/-!
# A pure two-dimensional hereditarily indecomposable continuum

Fold the square into a space with nested subcontinua and
minimize an obstruction to removing zeros. The light projection
retains the upper bound on the covering dimension.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace

namespace TopologyByExample.RigidHI

open HyperspaceDimension

variable {X : Type*} [TopologicalSpace X]

open scoped unitInterval

theorem pure_subset [CompactSpace X] [T2Space X] (h : ¬CoveringDimLe X 1) :
    ∃ C : Set X, IsClosed C ∧ IsConnected C ∧ Pure C := by
  obtain ⟨P, hp⟩ := Prescription.exists_forcing (fun e ↦ h (avoids_iff.mp e))
  obtain ⟨C, hc⟩ := P.critical hp
  exact ⟨C, hc.closed, hc.connected, hc.pure⟩

private theorem dim_square : CoveringDimLe (Fin 2 → I) 2 := by
  let f : (Fin 2 → I) → (Fin 2 → I) × Unit := fun x ↦ (x, ())
  have hf : Continuous f := continuous_id.prodMk continuous_const
  exact MarkedSheets.coveringDimLe_cube
    (hf.isClosedEmbedding fun _ _ e ↦ congrArg Prod.fst e).isInducing

/-- A metric HI continuum of dimension exactly two, all of whose
nonempty relative opens contain closed subsets of dimension two. -/
theorem pure_continuum :
    ∃ (C : Type) (_ : TopologicalSpace C), CompactSpace C ∧ MetrizableSpace C ∧
      ConnectedSpace C ∧ HasNestedSubcontinua C ∧ CoveringDimLe C 2 ∧ Pure C := by
  let S := Fin 2 → I
  have hu : CoveringDimLe (Fold.Space S) 2 :=
    MonotoneLight.coveringDimLe_of_light Fold.base Fold.light dim_square
  have hl : ¬CoveringDimLe (Fold.Space S) 1 := fun h ↦
    PolishSpaces.not_coveringDimLe_fin_unitInterval 1 (Fold.descent (avoids_iff.mpr h)).dimension
  obtain ⟨C, hc, he, hp⟩ := pure_subset hl
  exact ⟨C, inferInstance, isCompact_iff_compactSpace.mp hc.isCompact, inferInstance,
    isConnected_iff_connectedSpace.mp he,
    Fold.nested.of_injective continuous_subtypeVal Subtype.val_injective,
    PolishSpaces.coveringDimLe_of_isClosedEmbedding hc.isClosedEmbedding_subtypeVal hu, hp⟩

end TopologyByExample.RigidHI
