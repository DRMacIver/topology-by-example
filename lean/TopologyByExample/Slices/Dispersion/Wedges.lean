/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.Wedge
public import TopologyByExample.Slices.Dispersion.BridgeAlpha
public import TopologyByExample.Slices.Dispersion.BridgeArcs
public import TopologyByExample.Slices.Dispersion.BridgeCover
public import TopologyByExample.Slices.Dispersion.BridgePi
public import TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Closed-point wedge transfers from the dispersion constructions

The proofs for wedges at specified closed points apply in particular at the
canonical basepoints used by the closed-point wedge operator.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- The expanded α₁ condition coincides with the project's named property. -/
theorem Pilot.alphaOne_iff : Pilot.AlphaOne X ↔ Alpha.Space .one X := by
  constructor
  · exact fun h ↦ ⟨fun x s hs _ ↦ h x s hs⟩
  · exact fun h x s hs ↦ h.out x s hs (by simp)

namespace ClosedPointWedge

open PilotBridge

variable [hX : HasClosedPoint X] [hY : HasClosedPoint Y]

/-- The α₁ condition holds exactly when it holds in both summands. -/
theorem alphaOne_iff :
    Alpha.Space .one (ClosedPointWedge X Y) ↔ Alpha.Space .one X ∧ Alpha.Space .one Y := by
  refine (Alpha.space_iff (equivWedgeAt (X := X) (Y := Y))).trans ?_
  rw [← Pilot.alphaOne_iff, ← Pilot.alphaOne_iff, ← Pilot.alphaOne_iff]
  exact wedge_alpha_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY)

/-- Countable π-weight is preserved and reflected by closed-point wedges. -/
theorem countablePiWeight_iff :
    CountablePiWeight (ClosedPointWedge X Y) ↔ CountablePiWeight X ∧ CountablePiWeight Y :=
  (CountablePiWeight.congr (equivWedgeAt (X := X) (Y := Y))).trans
    (wedge_pi_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- Arc connectedness is preserved and reflected by closed-point wedges. -/
theorem arcConnectedSpace_iff :
    ArcConnectedSpace (ClosedPointWedge X Y) ↔ ArcConnectedSpace X ∧ ArcConnectedSpace Y :=
  (Homeomorph.arcConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (wedge_arc_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- Local arc connectedness is preserved and reflected by closed-point wedges. -/
theorem locallyArcConnectedSpace_iff :
    LocallyArcConnectedSpace (ClosedPointWedge X Y) ↔
      LocallyArcConnectedSpace X ∧ LocallyArcConnectedSpace Y :=
  (Homeomorph.locallyArcConnectedSpace_iff (equivWedgeAt (X := X) (Y := Y))).trans
    (wedge_local_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY))

/-- Two strongly paracompact summands give a strongly paracompact wedge. -/
theorem stronglyParacompact (hx : StronglyParacompactSpace X) (hy : StronglyParacompactSpace Y) :
    StronglyParacompactSpace (ClosedPointWedge X Y) :=
  (Homeomorph.strong_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ((wedge_strong_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY)).mpr
      ⟨hx, hy⟩)

/-- Two subparacompact summands give a subparacompact wedge. -/
theorem subparacompact (hx : SubparacompactSpace X) (hy : SubparacompactSpace Y) :
    SubparacompactSpace (ClosedPointWedge X Y) :=
  (Homeomorph.subpara_iff (equivWedgeAt (X := X) (Y := Y))).mpr
    ((wedge_subpara_iff (isClosed_canonicalBasepoint hX) (isClosed_canonicalBasepoint hY)).mpr
      ⟨hx, hy⟩)

end ClosedPointWedge

end TopologyByExample
