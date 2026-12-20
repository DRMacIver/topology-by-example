/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Profiles
public import TopologyByExample.Slices.Dispersion.SierpinskiAlpha
public import TopologyByExample.Slices.Dispersion.SierpinskiBases
public import TopologyByExample.Slices.Dispersion.SierpinskiCover
public import TopologyByExample.Slices.Dispersion.SierpinskiHomotopy

/-!
# Applying the Sierpiński product to complete dispersion profiles

The product removes both arc properties and all cut points. It preserves the
remaining thirteen signs in the family of fixed-point spaces considered here.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PilotSierpinski

open Pilot CWComplexes

variable {X : Type} [TopologicalSpace X] [T1Space X] {b l m c A C : Prop}

/-- On the stronger input data the product also preserves simple connectedness
and acyclicity. -/
theorem piece (h : Piece X b l m c A C) :
    Piece (X × Prop) b False m c False False := by
  obtain ⟨ha, hb, hz, hp, hd, _, hm, hs, hc, ht, hh, hw, _, hf, _⟩ := h
  exact ⟨alphaOne ha, baireSpace_iff.trans hb, countableDimensionalSpace_iff.mpr hz,
    countablePiWeight_iff.mpr hp, not_hasCountableDispersionSet hd,
    iff_false_intro not_locallyArcConnectedSpace, semiContractible_iff.trans hm,
    stronglyParacompactSpace_iff.mpr hs, subparacompactSpace_iff.trans hc,
    equivalence.simplyConnectedSpace_iff.mpr ht,
    (acyclicSpace_iff_of_homotopyEquiv equivalence).mpr hh, weightAtMostContinuum_iff.mpr hw,
    iff_false_intro not_arcConnectedSpace, fixedPointProperty_iff.mpr hf,
    iff_false_intro not_hasCutPoint⟩

/-- Transfer the sixteen signs directly, without extra homotopy assumptions. -/
theorem row (h : Row X b l m c A C) :
    Row (X × Prop) b False m c False False := by
  obtain ⟨ha, hb, hz, hp, hg, hd, _, hm, hs, hc, ht, hh, hw, _, hf, _⟩ := h
  obtain ⟨x, _⟩ := hf.out id continuous_id
  have : Nonempty X := ⟨x⟩
  exact ⟨alphaOne ha, baireSpace_iff.trans hb, countableDimensionalSpace_iff.mpr hz,
    countablePiWeight_iff.mpr hp, finitelyGeneratedHomologySpace_iff.mpr hg,
    not_hasCountableDispersionSet hd, iff_false_intro not_locallyArcConnectedSpace,
    semiContractible_iff.trans hm, stronglyParacompactSpace_iff.mpr hs,
    subparacompactSpace_iff.trans hc, torsionFreeFundamentalGroupSpace_iff.mpr ht,
    trivialFirstHomologySpace_iff.mpr hh, weightAtMostContinuum_iff.mpr hw,
    iff_false_intro not_arcConnectedSpace, fixedPointProperty_iff.mpr hf,
    iff_false_intro not_hasCutPoint⟩

end TopologyByExample.PilotSierpinski
