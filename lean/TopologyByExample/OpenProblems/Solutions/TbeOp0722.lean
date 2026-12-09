/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Kelley
public import TopologyByExample.OpenProblems.Solutions.KelleySpiral.Product

/-!
# TBE-OP-0722: a Kelley continuum whose product with `[0, 1]` is not Kelley

We disprove `PrajsPropertyOfKelleyProductInterval`, the question (Kato; Nadler; recorded by Prajs
among the classic problems of Topology Proceedings 2003) whether `X × [0, 1]` has the property of
Kelley for every metric continuum `X` with the property of Kelley.

The negative answer is Theorem 1 (1.1), (1.2) of J. J. Charatonik and W. J. Charatonik, *Property of
Kelley for the Cartesian products and hyperspaces*, Proc. Amer. Math. Soc. 136 (2008) 341–346 (read
in full in the authors' preprint). We use instead the doubled continuum of E. Castañeda-Alvarado and
I. Vidal-Escobar (Comment. Math. Univ. Carolin. 58 (2017) 359–369, Example 2.1; read in full), so
that one space settles both TBE-OP-0722 and TBE-OP-4475; the failure of the property for `X × [0,
1]` is Charatonik and Charatonik's argument run inside the first copy.

The witness is the continuum `X` of `KelleySpiral.Defs` (the construction of the cited
Example 2.1 written in cylinder coordinates, with a straight joining arc). It is a metric
continuum with the property of Kelley (`isMetricContinuum_X`, `hasPropertyOfKelley_X`), and
`not_hasPropertyOfKelley_prod` shows the failure for `X × [0, 1]`.

Departures from the papers: the property of Kelley is used in its Vietoris-neighbourhood form,
through a metric criterion; the lemma that a subcontinuum meeting the limit circle either contains
it or lies in it (which reduces the proof at points of the circle to the two cases treated in the
papers) and the description of the proper subcontinua of the circle as arcs are proved with our
own arguments; when the subcontinuum is a proper arc of the circle, the approximating continua are
explicit arcs on the nearby sheets rather than components of a preimage; and in place of the
components used in the papers for `X × [0, 1]`, a different argument, a "strip" lemma for the
thickening of the continuum `K`, is used. These arguments have not been checked by a human. Not
claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0722

open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.Solutions.KelleySpiral

/-- **TBE-OP-0722** fails: the doubled spiral continuum is a metric continuum with the property of
Kelley whose product with `[0, 1]` does not have the property of Kelley. -/
theorem disproved : ¬ PrajsPropertyOfKelleyProductInterval := fun h =>
  not_hasPropertyOfKelley_prod (h X isMetricContinuum_X hasPropertyOfKelley_X)

end TopologyByExample.OpenProblems.Solutions.TbeOp0722
