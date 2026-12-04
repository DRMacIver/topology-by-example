/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.TychonoffCorkscrew
public import TopologyByExample.Theorems.CompleteBernsteinSpace

/-!
# The complete Bernstein space over the Tychonoff corkscrew

Applying `CompleteBernsteinSpace` to `TychonoffCorkscrew.Space` yields a ZFC example of a
Hausdorff, regular, countably metacompact, connected, locally connected, totally path disconnected
space that is neither functionally Hausdorff nor completely regular.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample

/-- The complete Bernstein space over the Tychonoff corkscrew. -/
abbrev TychonoffCorkscrewBernsteinSpace : Type :=
  CompleteBernsteinSpace TychonoffCorkscrew.Space

namespace TychonoffCorkscrewBernsteinSpace

/-- `TychonoffCorkscrewBernsteinSpace` is nonempty. -/
theorem nonempty : Nonempty TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is nontrivial. -/
theorem nontrivial : Nontrivial TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is Hausdorff. -/
theorem t2Space : T2Space TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is regular. -/
theorem regularSpace : RegularSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is not functionally Hausdorff. -/
theorem not_functionallyHausdorffSpace :
    ¬FunctionallyHausdorffSpace TychonoffCorkscrewBernsteinSpace :=
  CompleteBernsteinSpace.not_functionallyHausdorffSpace_of_not
    TychonoffCorkscrew.not_functionallyHausdorffSpace

/-- `TychonoffCorkscrewBernsteinSpace` is countably metacompact. -/
theorem countablyMetacompactSpace :
    CountablyMetacompactSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : CountablyMetacompactSpace TychonoffCorkscrew.Space :=
    TychonoffCorkscrew.countablyMetacompactSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is connected. -/
theorem connectedSpace : ConnectedSpace TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace TychonoffCorkscrewBernsteinSpace := inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace TychonoffCorkscrewBernsteinSpace :=
  inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is totally path disconnected. -/
theorem totallyPathDisconnectedSpace :
    TotallyPathDisconnectedSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact inferInstance

/-- `TychonoffCorkscrewBernsteinSpace` is not strongly connected. -/
theorem not_stronglyConnectedSpace : ¬StronglyConnectedSpace TychonoffCorkscrewBernsteinSpace := by
  let _ : ScatteredSpace TychonoffCorkscrew.Space := TychonoffCorkscrew.scatteredSpace
  have _ : T25Space TychonoffCorkscrew.Space := t25Space_of_t0Space_of_regularSpace
  exact CompleteBernsteinSpace.not_stronglyConnectedSpace

/-- `TychonoffCorkscrewBernsteinSpace` is not biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace TychonoffCorkscrewBernsteinSpace :=
  CompleteBernsteinSpace.not_biconnectedSpace

end TychonoffCorkscrewBernsteinSpace

end TopologyByExample
