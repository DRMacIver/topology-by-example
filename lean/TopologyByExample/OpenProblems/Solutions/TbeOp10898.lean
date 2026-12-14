/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.SmallPowerAboveContinuum
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Theorems.SmallCardinalityLargeWeight

/-!
# TBE-OP-10898: fewer than continuum many points, weight above the continuum

A space with fewer than `𝔠` points whose weight exceeds `𝔠` exists exactly when some cardinal
`κ < 𝔠` satisfies `𝔠 < 2 ^ κ`
(`TopologyByExample.exists_mk_lt_continuum_not_weightAtMostContinuum_iff`). That cardinal
statement is independent of ZFC: it fails under the continuum hypothesis and holds when
`ℵ₁ < 𝔠 < 2 ^ ℵ₁`. The equivalence with the topological statement holds in the ambient universe.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp10898

open Cardinal FrontierMined Forcing

/-- The cardinal criterion for TBE-OP-10898. -/
theorem iff10898 :
    Curated100Frontier10898 ↔ ∃ κ : Cardinal.{0}, κ < continuum ∧ continuum < 2 ^ κ :=
  exists_mk_lt_continuum_not_weightAtMostContinuum_iff

/-- Independence of TBE-OP-10898 via the sentence asserting that some cardinal below the
continuum has more than continuum many subsets. -/
def op10898 : IndependentOfZFC Curated100Frontier10898 :=
  smallPowerAboveContinuumIndependentOfZFC.congr iff10898.symm

end TopologyByExample.OpenProblems.Solutions.TbeOp10898
