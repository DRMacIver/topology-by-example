/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.Obs4

/-!
# Observables on the punctured fibre

This file collects the four parts `Obs1`–`Obs4`: the depth, index and renormalisation on the
punctured fibre `E'`; the phases, bits and the continuous observable `obs`; the itinerary space
`ItinSpace gE obs`, on which the shift has no periodic points (`itinShift_iterate_ne`); and the
cells of the itinerary space, with the determination of the cells of an itinerary by finitely many
coordinates (`cell_itinMap_eq`).

The construction is the agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
