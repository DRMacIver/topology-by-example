/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AsphericalWedges.Piece
public import TopologyByExample.Spaces.KanThurston.Replacement
public import TopologyByExample.Spaces.CWFrameWedge
public import TopologyByExample.Theorems.HomologyIsoProperties
import TopologyByExample.Theorems.CWLefschetz

/-!
# Aspherical summands from finite order complexes

Use the Kan–Thurston comparison followed by the given homeomorphism.
Its homology isomorphisms determine the Euler characteristic, path
connectedness and both homology tests. For rationally acyclic models
the Lefschetz theorem gives the fixed-point property directly.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.AsphericalWedges

open CWComplexes McCord

variable {P X : Type} [PartialOrder P] [Fintype P] [TopologicalSpace X]
  (e : Realization P ≃ₜ X)

/-- Project the aspherical replacement onto the given space. -/
def comparison : C(KanThurston.Space P, X) :=
  e.toContinuousMap.comp (KanThurston.comparison P)

/-- All homology groups are preserved under the comparison. -/
theorem comparison_iso (R : Type) [CommRing R] : HomologyIso R (comparison e) :=
  (HomologyIso.homeomorph R e).comp (KanThurston.comparison_iso P R)

variable {m : ℤ} {a t : Bool}

/-- A fixed-point aspherical replacement based at a vertex of the order complex. -/
def replace [PathConnectedSpace X] (hf : FixedPointProperty (KanThurston.Space P))
    (hm : HasEuler X m) (ha : TrivialFirstHomologySpace X ↔ a)
    (ht : TorsionFreeHomologySpace X ↔ t) : Piece m a t := by
  have h := comparison_iso e ℤ
  have hp := h.pathConnected_iff.mpr inferInstance
  have : Nonempty (Realization (KanThurston.Model P)) := hp.nonempty
  exact {
    b := CWFrame.Wedge.initial (KanThurston.Model P)
    path := hp
    asph := KanThurston.aspherical P
    fixed := hf
    euler := (comparison_iso e ℚ).hasEuler_iff.mpr hm
    first := h.trivialFirst_iff.trans ha
    free := h.torsionFree_iff.trans ht }

/-- A rationally acyclic summand changes neither the Euler characteristic nor
the fixed-point property of the wedge. -/
def of_rational (hr : RationallyAcyclicSpace X) (ha : TrivialFirstHomologySpace X ↔ a)
    (ht : TorsionFreeHomologySpace X ↔ t) : Piece 1 a t := by
  have := hr.pathConnected
  have := KanThurston.cw P
  have := KanThurston.compact P
  have := ((comparison_iso e ℚ).rational_iff (comparison_iso e ℤ)).mpr hr
  exact replace e cw_compact_rationallyAcyclic_fixedPointProperty HasEulerOver.of_acyclic ha ht

end TopologyByExample.AsphericalWedges
