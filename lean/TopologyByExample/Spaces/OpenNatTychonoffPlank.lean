/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart01
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Theorems.OpenNatExtension

/-!
# The open-natural extension of the Tychonoff plank

Applying `OpenNatExtension` to `OnePoint OmegaOne × OnePoint ℕ` yields a ZFC example of a T₀,
non-T₁, normal, non-completely-normal, ultraconnected (hence strongly connected and path
connected), scattered space that is not arc connected, not locally connected, not biconnected,
and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the Tychonoff plank `OnePoint OmegaOne × OnePoint ℕ`. -/
abbrev OpenNatTychonoffPlank : Type := OpenNatExtension (OnePoint OmegaOne × OnePoint ℕ)

namespace OpenNatTychonoffPlank

/-- `OpenNatTychonoffPlank` is nonempty. -/
theorem nonempty : Nonempty OpenNatTychonoffPlank := inferInstance

/-- `OpenNatTychonoffPlank` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatTychonoffPlank := inferInstance

/-- `OpenNatTychonoffPlank` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatTychonoffPlank := inferInstance

/-- `OpenNatTychonoffPlank` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace OpenNatTychonoffPlank := fun h ↦ by
  let _ : CompletelyNormalSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    OpenNatExtension.completelyNormalSpace_iff.1 h
  exact TychonoffPlank.not_normalSpace_deleted_onePoint inferInstance

/-- `OpenNatTychonoffPlank` is scattered. -/
theorem scatteredSpace : ScatteredSpace OpenNatTychonoffPlank := by
  let _ : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let _ : ScatteredSpace (OnePoint OmegaOne) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  exact inferInstance

/-- `OpenNatTychonoffPlank` is not locally connected. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace OpenNatTychonoffPlank := fun h ↦ by
  let _ : LocallyConnectedSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    OpenNatExtension.locallyConnectedSpace_iff.1 h
  let _ : ScatteredSpace OmegaOne := OmegaOne.scatteredSpace
  let _ : ScatteredSpace (OnePoint OmegaOne) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint ℕ) := scatteredSpace_onePoint_iff.2 inferInstance
  let _ : ScatteredSpace (OnePoint OmegaOne × OnePoint ℕ) :=
    scatteredSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩
  let _ : TotallyDisconnectedSpace (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  let _ : DiscreteTopology (OnePoint OmegaOne × OnePoint ℕ) :=
    discreteTopology_of_locallyConnectedSpace
  have hfin : (Set.univ : Set (OnePoint OmegaOne × OnePoint ℕ)).Finite :=
    isCompact_univ.finite_of_discrete
  have hinf : Infinite (OnePoint OmegaOne × OnePoint ℕ) := inferInstance
  exact hinf.not_finite (Set.finite_univ_iff.1 hfin)

/-- `OpenNatTychonoffPlank` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace OpenNatTychonoffPlank :=
  OpenNatExtension.not_biconnectedSpace

/-- `OpenNatTychonoffPlank` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatTychonoffPlank :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatTychonoffPlank

end TopologyByExample
