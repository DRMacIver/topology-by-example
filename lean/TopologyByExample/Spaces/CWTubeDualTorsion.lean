/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDualFree
public import TopologyByExample.Spaces.CWTubeOrderTorsion
public import TopologyByExample.Spaces.CWTubeCarrierTorsion
import TopologyByExample.Slices.FiniteT0.PromotedCorePart01

/-!
# Torsion-free homology of the dual face order

Saturation of the integral boundaries is invariant under barycentric subdivision
and passes to the Alexander dual. Comparing flag chains with singular chains
therefore gives the corresponding implication for realisations of face orders.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWTube

open TopologyByExample.CWTube.Dual

variable {V : Type} [Fintype V]

/-- Saturation of boundaries is equivalent to torsion-free homology of the realisation. -/
theorem saturated_iff_torsionFree_faces [LinearOrder V] (K : Complex V) :
    Saturated (simplices K) ↔ TorsionFreeHomologySpace (McCord.Realization (Faces K)) :=
  (saturated_simplices_iff_flags K).trans ((saturated_flags_iff (Faces K)).trans
    McCord.Realization.weakComparison.torsionFreeHomologySpace_iff.symm)

/-- Alexander duality preserves torsion freedom of the integral homology
of the realisation of the face order. -/
theorem torsionFree_dual (K : Complex V) [Nonempty V]
    (h : TorsionFreeHomologySpace (McCord.Realization (Faces K))) :
    TorsionFreeHomologySpace (McCord.Realization (Faces K.dual)) := by
  let : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  exact (saturated_iff_torsionFree_faces K.dual).mp
    (saturated_dual K ((saturated_iff_torsionFree_faces K).mpr h))

end TopologyByExample.CWTube
