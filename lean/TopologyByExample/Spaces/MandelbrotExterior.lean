/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.Connected
public import TopologyByExample.Theorems.PlaneTopology.PlaneExteriors
public import TopologyByExample.Theorems.ExteriorFixedPoints
import TopologyByExample.Theorems.ComplexDynamics.QuadraticComplements
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# The escaping parameters

The parameter uniformisation gives the homeomorphism type of the
exterior. Its local properties and the obstructions to contractibility
and to the fixed-point property also follow directly in the plane.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set

namespace TopologyByExample

namespace MandelbrotExterior

/-- The exterior has the homeomorphism type of the punctured plane. -/
theorem homeomorph_punctured : Nonempty (MandelbrotExterior ≃ₜ ({0}ᶜ : Set ℂ)) :=
  homeomorph_punctured_of_exterior differentiableOn_mandelbrotExteriorMap
    bijOn_mandelbrotExteriorMap

/-- The escaping parameters form a connected space. -/
theorem connectedSpace : ConnectedSpace MandelbrotExterior :=
  isConnected_iff_connectedSpace.mp isConnected_compl_mandelbrotSet

/-- Every exterior point has a basis of path connected neighbourhoods. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace MandelbrotExterior :=
  isOpen.locallyPathConnectedSpace

/-- The exterior is locally connected. -/
theorem locallyConnectedSpace : LocallyConnectedSpace MandelbrotExterior :=
  isOpen.locallyConnectedSpace

/-- The omitted compactum obstructs simple connectivity. -/
theorem not_simplyConnectedSpace : ¬SimplyConnectedSpace MandelbrotExterior :=
  not_isSimplyConnected_compl_of_isCompact isCompact_mandelbrotSet
    isConnected_mandelbrotSet.nonempty

/-- In particular the exterior is not contractible. -/
theorem not_contractibleSpace : ¬ContractibleSpace MandelbrotExterior :=
  fun _ ↦ not_simplyConnectedSpace inferInstance

/-- Sending each parameter further out on a fixed ray avoids every fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty MandelbrotExterior :=
  not_fixedPointProperty_compl_of_isBounded isCompact_mandelbrotSet.isBounded

end MandelbrotExterior

end TopologyByExample
