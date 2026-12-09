/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.MincSpace
public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Observables

/-!
# The continuum `Xm` and its self-map `fm` without periodic points

We instantiate the construction of `MincSpace` with the itinerary space `Hm` of the observable
`obs` along the punctured fibre map `gE`, the shift `rm` on it and the itinerary map `wm`. The
shift has no periodic points (`itinShift_iterate_ne`), so the resulting self-map `fm` of the
compact metrizable space `Xm` has none either (`fm_no_periodic`).

The type `Hm` is a synonym for the itinerary space carrying a compatible metric, so that the
metric does not compete with the uniform structure the itinerary space inherits from the product.

The construction follows P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999); the fibre `Hm` with its maps `rm`, `wm` is the
agents' own ingredient and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

noncomputable section

namespace TopologyByExample.TreeLike.PeriodicPointFree

/-- The itinerary space of the observable, as the fibre of the construction. -/
def Hm : Type := ItinSpace gE obs

/-- The topology of `Hm`, that of the itinerary space. -/
instance : TopologicalSpace Hm := inferInstanceAs (TopologicalSpace (ItinSpace gE obs))

/-- `Hm` is metrizable. -/
instance : TopologicalSpace.MetrizableSpace Hm :=
  inferInstanceAs (TopologicalSpace.MetrizableSpace (ItinSpace gE obs))

/-- A metric on `Hm` compatible with its topology. -/
instance : MetricSpace Hm := TopologicalSpace.metrizableSpaceMetric Hm

/-- `Hm` is compact. -/
instance : CompactSpace Hm := inferInstanceAs (CompactSpace (ItinSpace gE obs))

/-- `Hm` is nonempty. -/
instance : Nonempty Hm := inferInstanceAs (Nonempty (ItinSpace gE obs))

/-- The shift on `Hm`. -/
def rm : C(Hm, Hm) := itinShift gE obs

/-- The itinerary map into `Hm`. -/
def wm : C({y : Base // y ∈ E ∧ y ≠ e}, Hm) := itinMap gE.continuous continuous_obs

/-- The shift intertwines the itinerary map with the base map. -/
theorem rm_wm (y : {y : Base // y ∈ E ∧ y ≠ e}) (hy : gmap y.val ∈ E ∧ gmap y.val ≠ e) :
    rm (wm y) = wm ⟨gmap y.val, hy⟩ :=
  itinShift_comp_itinMap gE.continuous continuous_obs y

/-- The continuum of the construction. -/
abbrev Xm : Type := X wm

/-- The self-map of `Xm`. -/
def fm : C(Xm, Xm) := fbar rm wm rm_wm

/-- The self-map `fm` has no periodic points. -/
theorem fm_no_periodic : ∀ n, 0 < n → ∀ x : Xm, fm^[n] x ≠ x :=
  fbar_no_periodic rm wm rm_wm fun _ hn z ↦ itinShift_iterate_ne hn z

end TopologyByExample.TreeLike.PeriodicPointFree
