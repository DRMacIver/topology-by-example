/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.BoundedQuotient
public import TopologyByExample.OpenProblems.Resolved.BanachQuotients

/-!
# TBE-OP-0477 for continuous function spaces

The Banach quotient theorem gives an open additive quotient onto
a group homeomorphic to the countable product of real lines.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open scoped ZeroAtInfty BoundedContinuousFunction

namespace TopologyByExample.OpenProblems.Resolved.BanachQuotients

variable (X E : Type) [TopologicalSpace X] [T2Space X] [Infinite X] [NormedAddCommGroup E]
  [NormedSpace ℝ E] [CompleteSpace E] [Nontrivial E]

/-- TBE-OP-0477 holds for continuous Banach-valued functions on infinite
compact Hausdorff domains. -/
theorem op0477_continuousMap [CompactSpace X] : HasGroupQuotient C(X, E) :=
  op0477_of_hasSeparableQuotient (BanachCK.hasSeparableQuotient X E)

/-- TBE-OP-0477 holds for the functions vanishing at infinity on any
infinite locally compact Hausdorff space. -/
theorem op0477_zeroAtInfty [WeaklyLocallyCompactSpace X] : HasGroupQuotient C₀(X, E) :=
  op0477_of_hasSeparableQuotient (BanachCK.C0.hasSeparableQuotient X E)

omit [T2Space X] in
/-- TBE-OP-0477 holds for bounded continuous functions on any infinite
Tychonoff space. -/
theorem op0477_boundedContinuousFunction [T35Space X] : HasGroupQuotient (X →ᵇ E) :=
  op0477_of_hasSeparableQuotient (BanachCK.hasSeparableQuotient_bounded E X)

end TopologyByExample.OpenProblems.Resolved.BanachQuotients
