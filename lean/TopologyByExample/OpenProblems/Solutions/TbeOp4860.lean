/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
public import TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-!
# Fréchet–Urysohn ccc Hausdorff spaces can have more than continuum many points

Problem TBE-OP-4860 asks whether every Hausdorff Fréchet–Urysohn space with the countable chain
condition has at most `𝔠` points, as compact ones do. It does not: there is a Hausdorff
Fréchet–Urysohn ccc space with `2^𝔠` points.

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

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4860

open TopologyByExample.OpenProblems.Solutions.SigmaProductCantorCube

/-- **TBE-OP-4860** is false: a Hausdorff Fréchet–Urysohn space with the countable chain
condition can have more than `𝔠` points. -/
theorem disproved :
    ¬ TopologyByExample.OpenProblems.FrontierMined.SharpnessT2FrechetCccCardLeCDropCompact :=
  fun h ↦ not_cardinalityAtMostContinuum
    (h (SigmaProduct (Set ℝ)) inferInstance inferInstance ccc)

end TopologyByExample.OpenProblems.Solutions.TbeOp4860
