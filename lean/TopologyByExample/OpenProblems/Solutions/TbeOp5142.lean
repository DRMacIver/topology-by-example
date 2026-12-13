/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Domains
public import TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-!
# TBE-OP-5142: a compact well-filtered $T_1$ space that is not sober

The statement asks for a compact well-filtered $T_1$ space that is not sober. The answer is yes:
`RealCocountableCofinitePoint` is the reals with the co-countable topology together with one extra
point whose open neighbourhoods are the cofinite sets containing it. It is $T_1$ and compact. A
compact set missing the extra point is finite, so every filtered family of compact sets contains a
member $K_0$ with $K_0 \setminus U$ finite for any open $U$ containing the intersection (either some
member misses the extra point, or the extra point lies in $U$, whose complement is then finite);
removing the finitely many points of $K_0 \setminus U$ one at a time using directedness gives a
member inside $U$, so the space is well-filtered. Any two nonempty open sets meet the reals in
co-countable sets and so intersect, so the space is irreducible, but by $T_1$ it is not the closure
of a point; hence it is not sober. A short argument; not claimed as new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp5142

open TopologyByExample TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Solutions.Sweep29GNonHausdorff

/-- TBE-OP-5142: there is a compact well-filtered $T_1$ space that is not sober. -/
theorem proved :
    FrontierMined.NonHausdorffDomainTheoryRowMUA4x024T1AndWellFilteredAndNotSoberAndCompact :=
  ⟨RealCocountableCofinitePoint, inferInstance, inferInstance,
    RealCocountableCofinitePoint.not_soberSpace, inferInstance, inferInstance, inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp5142
