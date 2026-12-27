/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MandelbrotSet
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticPotential
public import Mathlib.Analysis.Calculus.FDeriv.Defs
import MLC.ParameterUniformization

/-!
# The Mandelbrot set is connected

The exterior coordinate is the inverse of the parameter Böttcher
map. Kaarel Kurik's formalisation gives its holomorphy and bijectivity,
its behaviour at infinity and the connectedness of the omitted set.
These facts do not require the estimates on shrinking copies.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Bornology Filter Set Topology

namespace TopologyByExample

/-- The inverse parameter Böttcher coordinate, used only outside
the closed unit disc. -/
noncomputable def mandelbrotExteriorMap : ℂ → ℂ := MLC.Btt.Phi

/-- The exterior coordinate is holomorphic. -/
theorem differentiableOn_mandelbrotExteriorMap :
    DifferentiableOn ℂ mandelbrotExteriorMap {w | 1 < ‖w‖} :=
  MLC.Btt.extMap.diff

/-- The coordinate covers the escaping parameters exactly once. -/
theorem bijOn_mandelbrotExteriorMap :
    BijOn mandelbrotExteriorMap {w | 1 < ‖w‖} mandelbrotSetᶜ := by
  have he : mandelbrotExteriorMap '' {w | 1 < ‖w‖} = mandelbrotSetᶜ :=
    MLC.Btt.extMap.image
  rw [← he]
  exact (show InjOn mandelbrotExteriorMap {w | 1 < ‖w‖} from MLC.Btt.extMap.inj).bijOn_image

/-- The exterior map fixes infinity. -/
theorem tendsto_mandelbrotExteriorMap :
    Tendsto mandelbrotExteriorMap (cobounded ℂ) (cobounded ℂ) :=
  MLC.Btt.extMap.infty

/-- The escape rate of the critical value is the logarithmic radius
in parameter coordinates. -/
theorem quadraticPotential_mandelbrotExteriorMap {w : ℂ} (hw : 1 < ‖w‖) :
    2 * quadraticPotential (mandelbrotExteriorMap w) 0 = Real.log ‖w‖ :=
  MLC.Btt.Phi_Gr hw

/-- Connectedness of the locus of bounded critical orbits. -/
theorem isConnected_mandelbrotSet : IsConnected mandelbrotSet := MLC.Btt.conn_M

/-- The space of parameters with bounded critical orbit is connected. -/
theorem MandelbrotSet.connectedSpace : ConnectedSpace MandelbrotSet :=
  isConnected_iff_connectedSpace.mp isConnected_mandelbrotSet

end TopologyByExample
