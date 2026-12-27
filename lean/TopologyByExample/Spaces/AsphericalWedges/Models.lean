/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AsphericalWedges.Replacement
public import TopologyByExample.Spaces.CWFrameTransfer
public import TopologyByExample.Spaces.CWPowerTransfer
public import TopologyByExample.Spaces.ProjectiveOrders
public import TopologyByExample.Theorems.OrderRealizationSuspension
import all TopologyByExample.Spaces.CWFrameWedge

/-!
# Four aspherical fixed-point summands

The four-square complex and the suspension of the complex projective
plane give the positive and negative Euler characteristics. The fixed
point arguments transfer along the aspherical comparisons by naturality
of the cup square and the cup-one square, respectively. The real projective
plane and its suspension supply the two places to introduce torsion.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AsphericalWedges

open CWComplexes CWManifolds CWFrame CWPower ProjectiveOrders McCord

attribute [local instance] positive_nonempty positive_simple negative_simply
  ComplexPlane.plane_t2 ComplexPlane.plane_compact ComplexPlane.plane_path
  RealProjectivePlane.t2Space RealProjectivePlane.compactSpace RealProjectivePlane.nonempty

/-- Euler characteristic of the four-square complex. -/
theorem positive_euler : HasEuler Positive 8 :=
  Wedge.hasEuler_of_number (Wedge.initial CWFrame.P) 8 (by norm_num; exact positive_id)

/-- Euler characteristic of the suspended complex projective plane. -/
theorem negative_euler : HasEuler Negative (-1) :=
  Wedge.hasEuler_of_number Wedge.negative (-1) (by norm_num; exact negative_id)

/-- The aspherical replacement of the four-square complex. -/
def positive : Piece 8 true true := by
  have := KanThurston.cw CWFrame.P
  have := KanThurston.compact CWFrame.P
  exact replace (P := CWFrame.P) (Homeomorph.refl Positive)
    (fixed_of_positive (KanThurston.comparison_iso CWFrame.P ℚ)
      (KanThurston.comparison_iso CWFrame.P ℤ))
    positive_euler (iff_of_true simplyConnected_trivialFirstHomology rfl)
    (iff_of_true positive_free rfl)

/-- The aspherical replacement of the suspended complex projective plane. -/
def negative : Piece (-1) true true := by
  let e := Suspend.homeomorph complexHomeomorph
  have := KanThurston.cw (Suspend ComplexPlaneOrder)
  have := KanThurston.compact (Suspend ComplexPlaneOrder)
  exact replace e
    (fixed_of_negative (comparison_iso e ℚ) (comparison_iso e ℤ) (comparison_iso e F))
    negative_euler (iff_of_true simplyConnected_trivialFirstHomology rfl)
    (iff_of_true negative_free rfl)

/-- A rationally acyclic aspherical summand with torsion in first homology. -/
def plane : Piece 1 false false :=
  of_rational realHomeomorph realProjectivePlane_rationallyAcyclic
    (iff_of_false realProjectivePlane_not_trivialFirstHomology (by decide))
    (iff_of_false realProjectivePlane_not_torsionFreeHomology (by decide))

/-- A rationally acyclic aspherical summand with torsion but trivial first homology. -/
def suspension : Piece 1 true false :=
  of_rational (Suspend.homeomorph realHomeomorph) SuspendedPlane.rational
    (iff_of_true SuspendedPlane.trivialFirst rfl) (iff_of_false SuspendedPlane.torsion (by decide))

end TopologyByExample.AsphericalWedges
