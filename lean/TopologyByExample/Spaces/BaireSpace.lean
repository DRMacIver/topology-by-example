/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountablePower

/-!
# The Baire space `ℕ^ℕ`

The *Baire space* is the countable power `ℕ → ℕ` of the discrete natural numbers, with the
product topology. It is second countable and metrizable, as a countable power of a second
countable metrizable space, but it is not σ-compact, since a σ-compact countable power has a
compact factor and `ℕ` is not compact. Being Lindelöf and not σ-compact, it is not weakly locally
compact either.

## Main statements

* `TopologyByExample.BaireSpace.not_sigmaCompactSpace`: `ℕ → ℕ` is not σ-compact;
* `TopologyByExample.BaireSpace.not_weaklyLocallyCompactSpace`: `ℕ → ℕ` is not weakly locally
  compact.

Second countability (`SecondCountableTopology`) and metrizability
(`TopologyByExample.metrizableSpace_pi_countable`) are found by instance search.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Tags

Baire space, countable power
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample.BaireSpace

example : SecondCountableTopology (ℕ → ℕ) := inferInstance

example : MetrizableSpace (ℕ → ℕ) := inferInstance

/-- The Baire space `ℕ → ℕ` is not σ-compact, since `ℕ` is not compact. -/
theorem not_sigmaCompactSpace : ¬SigmaCompactSpace (ℕ → ℕ) :=
  sigmaCompactSpace_pi_nat_iff.not.2 fun _ ↦
    Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))

/-- The Baire space `ℕ → ℕ` is not weakly locally compact, since `ℕ` is not compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → ℕ) :=
  weaklyLocallyCompactSpace_pi_nat_iff.not.2 fun _ ↦
    Infinite.not_finite (finite_of_compact_of_discrete (X := ℕ))

end TopologyByExample.BaireSpace
