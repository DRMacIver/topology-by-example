/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TreeLike.PeriodicPointFree.TreeMaps4

/-!
# Tree maps of the construction

This file collects the four parts `TreeMaps1`–`TreeMaps4`. On the parameter space
`tmP = H × [0, 1] × A` (with `H` the itinerary space) we define continuous surjections
`σt k : tmP → tmT k` onto the realizations of finite trees `tmT k` (chains of stars with gluings),
which have tree covers (`tmT_hasTreeCovers`). Each map respects the identifications of the
continuum built from `tmP` (`σt_eq_of_dEnd`, `σt_eq_of_eEnd`), determines the previous one
(`σt_mono`), and together they separate the points of the continuum (`σt_sep`).

The tree maps follow P. Minc, *A weakly chainable tree-like continuum without the fixed point
property*, Trans. Amer. Math. Soc. 351 (1999), §4, in a simplified form; the simplification is the
agents' own and is not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/
