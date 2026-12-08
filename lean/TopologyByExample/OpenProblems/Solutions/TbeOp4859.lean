/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-!
# Countably tight ccc Hausdorff spaces can have weight above the continuum

Problem TBE-OP-4859 asks whether compactness can be dropped from Šapirovskiĭ's theorem that a
compact Hausdorff ccc space of countable tightness has weight at most `𝔠`. It cannot: there is a
Hausdorff ccc space of countable tightness (indeed Fréchet–Urysohn) whose weight is `2^𝔠`.

The counterexample is the σ-product of the Cantor cube `Set ℝ → Bool`: the subspace of points
with only finitely many coordinates equal to `true`. It is Hausdorff as a subspace of a product
of discrete spaces, and it has the countable chain condition because it is dense in the Cantor
cube, which has it. It is a Fréchet–Urysohn space: if `x` lies in the closure of `A`, choose
recursively points of `A` agreeing with `x` on the support of `x` and on the supports of all
earlier choices; each coordinate of the resulting sequence is eventually that of `x`. The
points with a single `true` coordinate show that it has at least `2^𝔠` points, and that every
basis has at least `2^𝔠` members, since a basic neighbourhood of the point with only the
coordinate `i` true, chosen inside the open set where coordinate `i` is true, determines `i`.
See `TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4859

open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-- **TBE-OP-4859** is false: a Hausdorff countably tight space with the countable chain
condition can have weight greater than `𝔠`. -/
theorem disproved : ¬
    TopologyByExample.OpenProblems.FrontierMined.SharpnessT2CountablyTightCccWeightLeCDropCompact :=
  fun h ↦ not_weightAtMostContinuum
    (h (SigmaProduct (Set ℝ)) inferInstance CompactHausdorff.sequential_countablyTight ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4859
