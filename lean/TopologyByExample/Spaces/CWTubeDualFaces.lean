/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWTubeDual
public import TopologyByExample.Spaces.CWTubeOrderChains
public import TopologyByExample.Spaces.CWTubeCarrier
import TopologyByExample.Slices.FiniteT0.PromotedCorePart03

/-!
# Acyclicity of the dual face order

The order complex of the nonempty faces is the barycentric subdivision. The carrier
comparison identifies its augmented exactness with that of the original complex.
Signed complement then transfers exactness to the Alexander dual.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CWTube

open TopologyByExample.CWTube.Dual

variable {V : Type} [Fintype V]

/-- Exact augmented chains are equivalent to integral acyclicity of the order complex
of nonempty faces. -/
theorem exact_iff_acyclic_faces [LinearOrder V] (K : Complex V) :
    Exact (simplices K) ↔ AcyclicSpace (McCord.Realization (Faces K)) :=
  (exact_simplices_iff_flags K).trans
    ((exact_flags_iff (Faces K)).trans McCord.Realization.acyclicSpace_iff.symm)

/-- The Alexander dual of an acyclic complex has acyclic face order. -/
theorem acyclic_dual (K : Complex V) [Nonempty V]
    (h : AcyclicSpace (McCord.Realization (Faces K))) :
    AcyclicSpace (McCord.Realization (Faces K.dual)) := by
  let : LinearOrder V := LinearOrder.lift' (Fintype.equivFin V) (Fintype.equivFin V).injective
  exact (exact_iff_acyclic_faces K.dual).mp (exact_dual K ((exact_iff_acyclic_faces K).mpr h))

end TopologyByExample.CWTube
