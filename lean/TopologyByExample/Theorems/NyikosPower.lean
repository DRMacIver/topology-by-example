/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.ConsolidatedPart01
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.SeqCompactProduct

/-!
# Countable powers of examples for Nyikos's problem

Nyikos's Problem 1 asks for a separable, first countable, countably compact Hausdorff space that is
not compact, in ZFC. We show that the countable power of such a space is again such a space, and is
moreover not weakly locally compact. So an example of either kind gives one that is not weakly
locally compact.

## Main statements

* `TopologyByExample.nyikos_pi_nat`: if `Y` is first countable, separable, Hausdorff, countably
  compact and not compact, then so is `ℕ → Y`, which is moreover not weakly locally compact.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.

## Tags

Nyikos problem, countable power, countably compact
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- The countable power of a first countable, separable, countably compact Hausdorff space that is
not compact is again first countable, separable, Hausdorff, countably compact and not compact, and
it is not weakly locally compact. -/
theorem nyikos_pi_nat {Y : Type*} [TopologicalSpace Y] [FirstCountableTopology Y]
    [SeparableSpace Y] [T2Space Y] [CountablyCompactSpace Y] (h : ¬CompactSpace Y) :
    FirstCountableTopology (ℕ → Y) ∧ SeparableSpace (ℕ → Y) ∧ T2Space (ℕ → Y) ∧
      CountablyCompactSpace (ℕ → Y) ∧ ¬CompactSpace (ℕ → Y) ∧
      ¬WeaklyLocallyCompactSpace (ℕ → Y) :=
  ⟨inferInstance, inferInstance, inferInstance, inferInstance,
    compactSpace_pi_nat_iff.not.2 h, weaklyLocallyCompactSpace_pi_nat_iff.not.2 h⟩

end TopologyByExample
