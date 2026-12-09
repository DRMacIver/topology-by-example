/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.Solutions.CSigma.FrameRado

/-!
# A complete lattice that is not determined by its Scott-closed sets

Problem TBE-OP-0810 (Zhao, *Directed complete posets determined by Scott closed set lattices and
related work*, Questions Answers Gen. Topology 40 (2022), Problem 5) asks whether every complete
lattice `L` is `C_σ`-determined: whether every dcpo whose lattice of Scott-closed sets is
isomorphic to that of `L` is order-isomorphic to `L`. Chen and He answered no (*Cσ-unique dcpos:
intrinsic characterizations and counterexamples*, arXiv:2609.40191, preprint, Theorem 6.11),
with a countable frame `F` and a proper sub-dcpo `P_F` of `F` on which restriction of
Scott-closed sets is an isomorphism; `P_F` has no greatest element, so it is not
order-isomorphic to `F`.

The construction is formalized in the files `CSigma/Frame*.lean`, following Chen–He's
Section 6 with the coordinate lattice `Down(R)` of lower sets of the Rado order:

* `FrameProfile.lean`: the complete lattice `F` of finite-support profiles with a new bottom;
* `FrameRows.lean`: markers, private rows and the retained profiles, over an abstract
  coordinate system;
* `FrameRetained.lean`: the retained set is a sub-dcpo with directed lifting and density, hence
  (by `Restriction.lean`) a dcpo with the same Scott-closed-set lattice, and has no top;
* `FrameRado.lean`: the Rado coordinate system on `Down(R)`.

Departures from Chen–He: the retained set is defined inductively rather than in stages, and its
rows are keyed by pairs `(q, H)` rather than triples `(a, H, q)`; closure under directed suprema
and directed lifting are proved for directed sets directly, by a finite cofinal-class argument,
instead of through increasing cofinal sequences; density is proved in the form (SD) from the
bridge-density witnesses; countability of `Down(R)` is proved by describing lower sets row by
row instead of through the well-quasi-order property. Only the complete-lattice structure of `F`
is used; that `F` is a frame and its Scott space sober (the extra content needed for Zhao's
Problem 6) is not formalized here.

## Main result

* `disproved`: not every complete lattice is `C_σ`-determined.

The arXiv version of Chen–He (v1) and Problem 5 of Zhao's survey were read directly; Chen–He's
paper is an unrefereed preprint.

## References

* D. Zhao, *Directed complete posets determined by Scott closed set lattices and related work*,
  Questions Answers Gen. Topology 40 (2022), 91–106, Problem 5.
* Chen, He, *Cσ-unique dcpos: intrinsic characterizations and counterexamples*,
  arXiv:2609.40191 (preprint).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0810

open TopologyByExample.OpenProblems.QagtPartQ3
open TopologyByExample.OpenProblems.Solutions.CSigma

/-- Not every complete lattice is `C_σ`-determined. -/
theorem disproved : ¬ ZhaoCompleteLatticeCSigmaDetermined :=
  not_zhaoCompleteLatticeCSigmaDetermined radoCoordSystem

end TopologyByExample.OpenProblems.Solutions.TbeOp0810
