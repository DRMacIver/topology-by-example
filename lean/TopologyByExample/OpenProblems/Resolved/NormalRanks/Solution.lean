/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.NormalRanks.Example
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.ContinuousScale
public import TopologyByExample.OpenProblems.Resolved.NormalRanks.NarrowCertificate
import TopologyByExample.Crosswalk.AssertDecl
import Mathlib.Tactic

/-!
# A consistent counterexample to TBE-OP-0040 and TBE-OP-0531

A single normal T₁ space is discretely Lindelöf and linearly Lindelöf
but fails to be Lindelöf. The hypothesis used to construct the scale
is certified by `TopologyByExample.Forcing.Narrow.consistent`.
These are negative consistency results. The ZFC questions remain open.

T. Eisworth and M. Kojman (*A normal linearly Lindelöf space that is not Lindelöf*,
arXiv:2612.23229) obtain a normal linearly Lindelöf space that is not Lindelöf from a
good scale at `ℵ_ω`. The space here is closely related, with a different topology and
proof of normality.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology
open Cardinal hiding univ

namespace TopologyByExample.OpenProblems.Resolved.NormalRanks

open Opit2Ch18To37 SetTheoreticFlagship Forcing.Narrow

/-- A negative answer to the Howes–Miščenko question under small-set guessing. -/
theorem op40 (h : Principle) : ¬ HowesMiscenkoLinearlyLindelofNormal := by
  obtain ⟨s⟩ := scale_of_principle h
  obtain ⟨X, _, hn, ht, -, hl, he⟩ := example_of_scale s
  exact fun H ↦ he (H X hn ht hl)

/-- A negative answer for normal discretely Lindelöf spaces under the same hypothesis. -/
theorem op531 (h : Principle) : ¬ ArhangelskiiNormalDiscretelyLindelofIsLindelof := by
  obtain ⟨s⟩ := scale_of_principle h
  obtain ⟨X, _, hn, ht, hd, -, he⟩ := example_of_scale s
  exact fun H ↦ he (H X hn ht hd)

assert_standard_axioms op40
assert_standard_axioms op531
assert_standard_axioms TopologyByExample.Forcing.Narrow.consistent

end TopologyByExample.OpenProblems.Resolved.NormalRanks
