/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.Compactness

/-!
# The countable power `ω₁^ℕ` of the first uncountable ordinal

The space `ω₁^ℕ` is the type `ℕ → OmegaOne` of sequences of countable ordinals, with the product
topology. Nothing about it is proved directly: every value follows from the values of `ω₁`
(`TopologyByExample.Spaces.OmegaOne`) by theorems about countable powers. It is first countable
and Hausdorff (by instance search), ω-bounded, hence countably compact and sequentially
compact, but neither compact nor weakly locally compact, and so not Lindelöf. It differs from
`ω₁` only in weak local compactness.

## Main statements

* `TopologyByExample.OmegaOnePower.omegaBounded`
* `TopologyByExample.OmegaOnePower.instCountablyCompactSpace` (and `SeqCompactSpace`,
  `FirstCountableTopology`, `T2Space` by instance search)
* `TopologyByExample.OmegaOnePower.not_compactSpace`
* `TopologyByExample.OmegaOnePower.not_weaklyLocallyCompactSpace`
* `TopologyByExample.OmegaOnePower.not_lindelofSpace`
* `TopologyByExample.OmegaOnePower.not_separableSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OmegaOnePower

/-- `ω₁^ℕ` is ω-bounded, as a countable power of an ω-bounded space. -/
theorem omegaBounded : ∀ s : Set (ℕ → OmegaOne), s.Countable → IsCompact (closure s) :=
  omegaBounded_pi_nat OmegaOne.omegaBounded

/-- `ω₁^ℕ` is countably compact, being ω-bounded. -/
instance instCountablyCompactSpace : CountablyCompactSpace (ℕ → OmegaOne) :=
  countablyCompactSpace_of_omegaBounded omegaBounded

example : SeqCompactSpace (ℕ → OmegaOne) := inferInstance

example : FirstCountableTopology (ℕ → OmegaOne) := inferInstance

example : T2Space (ℕ → OmegaOne) := inferInstance

/-- `ω₁^ℕ` is not compact, since `ω₁` is not. -/
theorem not_compactSpace : ¬CompactSpace (ℕ → OmegaOne) :=
  compactSpace_pi_nat_iff.not.2 OmegaOne.not_compactSpace

/-- `ω₁^ℕ` is not weakly locally compact, since `ω₁` is not compact. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace (ℕ → OmegaOne) :=
  weaklyLocallyCompactSpace_pi_nat_iff.not.2 OmegaOne.not_compactSpace

/-- `ω₁^ℕ` is not Lindelöf: a countably compact Lindelöf space is compact. -/
theorem not_lindelofSpace : ¬LindelofSpace (ℕ → OmegaOne) := fun _ ↦
  not_compactSpace LindelofSpace.compactSpace

/-- `ω₁^ℕ` is not separable: a separable ω-bounded space is compact. -/
theorem not_separableSpace : ¬TopologicalSpace.SeparableSpace (ℕ → OmegaOne) := fun _ ↦
  not_compactSpace (compactSpace_of_separableSpace_of_omegaBounded omegaBounded)

end TopologyByExample.OmegaOnePower
