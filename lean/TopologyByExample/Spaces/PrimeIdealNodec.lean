/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GenericNodec
public import TopologyByExample.Spaces.PrimeIdealTopology
import TopologyByExample.Theorems.DomainTheorySeedValues

/-!
# Nodec on the prime spectrum of the integers

The cofinite-plus-generic model transfers the nodec property directly.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.PrimeIdealTopology

/-- Proper closed subsets avoid the zero ideal and are finite. -/
theorem nodec : NodecSpace (PrimeSpectrum ℤ) :=
  (NodecSpace.invariant DomainTheorySeedValues.primeSpectrumIntHomeomorphSpecInt).mpr
    SpecIntSpace.nodec

end TopologyByExample.PrimeIdealTopology
