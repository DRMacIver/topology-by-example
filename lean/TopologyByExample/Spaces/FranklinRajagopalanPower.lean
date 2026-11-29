/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.FranklinRajagopalan

/-!
# The countable power of the Franklin–Rajagopalan space

The countable power `ℕ → FranklinRajagopalan` of the Franklin–Rajagopalan space, with the product
topology. Hausdorffness, separability and sequential compactness pass from the factor to the
power, so the power is a separable, sequentially compact Hausdorff space. Since the factor is not
compact, the power is not weakly locally compact (and in particular not compact). Its first
countability is that of the factor, so it is independent of ZFC: the power is first countable
exactly when `𝔱 = ℵ₁`.

## Main statements

* `TopologyByExample.FranklinRajagopalanPower.not_compactSpace`;
* `TopologyByExample.FranklinRajagopalanPower.not_weaklyLocallyCompactSpace`;
* `TopologyByExample.FranklinRajagopalanPower.firstCountableTopology_of_towerNumber_eq` and
  `TopologyByExample.FranklinRajagopalanPower.not_firstCountableTopology_of_towerNumber_ne`: the
  power is first countable if `𝔱 = ℵ₁`, and not first countable otherwise.

`T2Space`, `TopologicalSpace.SeparableSpace`, `SeqCompactSpace` and `CountablyCompactSpace` are
found by instance search.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Tags

Franklin–Rajagopalan space, countable power, tower number
-/

@[expose] public section

open TopologicalSpace
open scoped TopologyByExample

namespace TopologyByExample.FranklinRajagopalanPower

example : T2Space (ℕ → FranklinRajagopalan) := inferInstance

example : SeparableSpace (ℕ → FranklinRajagopalan) := inferInstance

example : SeqCompactSpace (ℕ → FranklinRajagopalan) := inferInstance

example : CountablyCompactSpace (ℕ → FranklinRajagopalan) := inferInstance

/-- The countable power of the Franklin–Rajagopalan space is not compact, since the space is
not. -/
theorem not_compactSpace : ¬CompactSpace (ℕ → FranklinRajagopalan) :=
  compactSpace_pi_nat_iff.not.2 FranklinRajagopalan.not_compactSpace

/-- The countable power of the Franklin–Rajagopalan space is not weakly locally compact, since
the space is not compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → FranklinRajagopalan) :=
  weaklyLocallyCompactSpace_pi_nat_iff.not.2 FranklinRajagopalan.not_compactSpace

/-- If `𝔱 = ℵ₁`, the countable power of the Franklin–Rajagopalan space is first countable. -/
theorem firstCountableTopology_of_towerNumber_eq (h : 𝔱 = Cardinal.aleph 1) :
    FirstCountableTopology (ℕ → FranklinRajagopalan) :=
  firstCountableTopology_pi_nat_iff.2
    (FranklinRajagopalan.firstCountableTopology_of_towerNumber_eq h)

/-- If `𝔱 ≠ ℵ₁`, the countable power of the Franklin–Rajagopalan space is not first countable. -/
theorem not_firstCountableTopology_of_towerNumber_ne (h : 𝔱 ≠ Cardinal.aleph 1) :
    ¬FirstCountableTopology (ℕ → FranklinRajagopalan) :=
  firstCountableTopology_pi_nat_iff.not.2
    (FranklinRajagopalan.not_firstCountableTopology_of_towerNumber_ne h)

end TopologyByExample.FranklinRajagopalanPower
