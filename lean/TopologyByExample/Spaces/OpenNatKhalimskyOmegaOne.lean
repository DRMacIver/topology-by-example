/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.KhalimskyOmegaOne
public import TopologyByExample.Theorems.OpenNatExtension

/-!
# The open-natural extension of the Khalimsky topology on `ω₁ + 1`

Applying `OpenNatExtension` to `KhalimskyOmegaOne` yields a ZFC example of a T₀, non-T₁, normal,
non-completely-normal, ultraconnected (hence strongly connected and path connected), locally
connected, scattered space that is not arc connected, not locally path connected, not biconnected,
and not countably metacompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The open-natural extension of the Khalimsky topology on `ω₁ + 1`. -/
abbrev OpenNatKhalimskyOmegaOne : Type := OpenNatExtension KhalimskyOmegaOne

namespace OpenNatKhalimskyOmegaOne

/-- `OpenNatKhalimskyOmegaOne` is nonempty. -/
theorem nonempty : Nonempty OpenNatKhalimskyOmegaOne := inferInstance

/-- `OpenNatKhalimskyOmegaOne` is nontrivial. -/
theorem nontrivial : Nontrivial OpenNatKhalimskyOmegaOne := inferInstance

/-- `OpenNatKhalimskyOmegaOne` is ultraconnected. -/
theorem ultraconnectedSpace : UltraconnectedSpace OpenNatKhalimskyOmegaOne := inferInstance

/-- `OpenNatKhalimskyOmegaOne` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace OpenNatKhalimskyOmegaOne := fun h ↦ by
  let _ : CompletelyNormalSpace KhalimskyOmegaOne :=
    OpenNatExtension.completelyNormalSpace_iff.1 h
  exact KhalimskyOmegaOne.not_normalSpace inferInstance

/-- `OpenNatKhalimskyOmegaOne` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace OpenNatKhalimskyOmegaOne := by
  let _ : LocallyConnectedSpace KhalimskyOmegaOne := KhalimskyOmegaOne.locallyConnectedSpace
  exact OpenNatExtension.locallyConnectedSpace_iff.2 inferInstance

/-- `OpenNatKhalimskyOmegaOne` is not locally path connected. -/
theorem not_locallyPathConnectedSpace :
    ¬LocallyPathConnectedSpace OpenNatKhalimskyOmegaOne := fun h ↦ by
  let _ : LocallyPathConnectedSpace KhalimskyOmegaOne :=
    OpenNatExtension.locallyPathConnectedSpace_iff.1 h
  let _ : PreconnectedSpace KhalimskyOmegaOne := KhalimskyOmegaOne.preconnectedSpace
  exact KhalimskyOmegaOne.not_pathPreconnectedSpace
    pathPreconnectedSpace_of_locallyPathConnectedSpace

/-- `OpenNatKhalimskyOmegaOne` is scattered. -/
theorem scatteredSpace : ScatteredSpace OpenNatKhalimskyOmegaOne := by
  let _ : ScatteredSpace KhalimskyOmegaOne := KhalimskyOmegaOne.scatteredSpace
  exact inferInstance

/-- `OpenNatKhalimskyOmegaOne` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace OpenNatKhalimskyOmegaOne :=
  OpenNatExtension.not_biconnectedSpace

/-- `OpenNatKhalimskyOmegaOne` is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace OpenNatKhalimskyOmegaOne :=
  OpenNatExtension.not_countablyMetacompactSpace

end OpenNatKhalimskyOmegaOne

end TopologyByExample
