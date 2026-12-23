/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Resolved.FanCodec
public import TopologyByExample.OpenProblems.Resolved.FanReal
public import TopologyByExample.OpenProblems.Resolved.FanBumps
public import TopologyByExample.OpenProblems.Resolved.FanRealSplit

/-!
# A summand invisible to pointwise function spaces

Compare Dobrowolski, Marciszewski and Mogilski, *On topological classification
of function spaces Cₚ(X) of low Borel complexity*, Trans. Amer. Math. Soc. 328
(1991), Theorem 1.1 and Example 7.1. Here the density is measured on disjoint
finite rows. We exhibit the homeomorphism explicitly, using an extra summand
which supplies the null sequences. This also works over the real line.

This file was written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.Fan

open TkachukCpVol4

/-- A compact convergent sequence absorbs a summand that fails the k-space test. -/
theorem tbeOp2331 : ¬ TEquivToCompactIsKSpace :=
  FanAssembly.not_toCompactIsKSpace Carry.codec

/-- In particular the sum cannot be a k-omega space. -/
theorem tbeOp1484 : ¬ TEquivToCompactIsKOmega :=
  FanAssembly.not_toCompactIsKOmega Carry.codec

/-- Read the same homeomorphism in reverse, starting from the compact space. -/
theorem tbeOp1909 : ¬ TEquivPreservesKOmega :=
  FanAssembly.not_preservesKOmega Carry.codec

/-- The real line supplies the same factor by interpolation along a sequence. -/
theorem tbeOp1485 : ¬ TEquivToRealIsKOmega :=
  FanReal.not_toRealIsKOmega Carry.codec (FanRealSplit.split FanBumps.extend
    FanBumps.continuous_extend FanBumps.extend_zero FanBumps.extend_pt)

end TopologyByExample.OpenProblems.Solutions.Fan
