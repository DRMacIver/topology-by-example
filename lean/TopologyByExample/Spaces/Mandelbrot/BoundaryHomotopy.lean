/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.SmallLoops
public import TopologyByExample.Theorems.ComplexDynamics.QuadraticHomotopy
public import TopologyByExample.Spaces.HawaiianWildPoint

/-!
# Homotopies of the Mandelbrot boundary

The boundary has a circle in each nonempty open set. This
constrains deformations of its maps, including comparisons with
arbitrary quadratic Julia sets and with the Hawaiian earring.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function Set Topology
open scoped ContinuousMap

namespace TopologyByExample.MandelbrotBoundary

attribute [local instance] dimAtMostOneSpace nonempty nontrivial

/-- The compact-open homeomorphism group of the Mandelbrot boundary
is totally separated. -/
theorem totallySeparated_homeomorphs :
    let := compactOpenHomeoTopology MandelbrotBoundary
    TotallySeparatedSpace (MandelbrotBoundary ≃ₜ MandelbrotBoundary) :=
  totallySeparatedSpace_homeomorphs_of_small_circles small_circles

/-- An injection of the boundary into a normal Hausdorff space of
dimension at most one has a singleton component in the mapping space. -/
theorem connectedComponent_eq_singleton {Y : Type*} [TopologicalSpace Y]
    [NormalSpace Y] [T2Space Y] [DimAtMostOneSpace Y]
    {f : C(MandelbrotBoundary, Y)} (hf : Injective f) : connectedComponent f = {f} :=
  connectedComponent_eq_singleton_of_small_circles small_circles hf

/-- Any self-homotopy equivalence of the boundary is a homeomorphism. -/
theorem isHomeomorph_homotopyEquiv (e : MandelbrotBoundary ≃ₕ MandelbrotBoundary) :
    IsHomeomorph e :=
  (homeomorphOfSmallCircles small_circles small_circles e).isHomeomorph

/-- A homotopy equivalence from the boundary to any quadratic Julia
set is necessarily a homeomorphism. -/
theorem isHomeomorph_to_juliaSet {c : ℂ} (e : MandelbrotBoundary ≃ₕ juliaSet c) :
    IsHomeomorph e :=
  isHomeomorph_homotopyEquiv_juliaSet small_circles e

/-- The Hawaiian earring cannot homotopy dominate the boundary. -/
theorem not_homotopic_id_of_earring (f : C(MandelbrotBoundary, HawaiianEarring))
    (g : C(HawaiianEarring, MandelbrotBoundary)) :
    ¬ (g.comp f).Homotopic (ContinuousMap.id MandelbrotBoundary) := by
  apply HawaiianEarring.not_homotopic_id _ f g
  exact nontrivial_univ.mono (fun x _ ↦ small_circles x)

end TopologyByExample.MandelbrotBoundary
