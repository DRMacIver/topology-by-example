/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.OnePoint
public import TopologyByExample.Spaces.FranklinRajagopalanPower
public import TopologyByExample.Spaces.RationalSequenceCompactification

/-!
# The Franklin–Rajagopalan space and its power, summed with a compactification: separation

The one-point compactification `K` of the rational sequence topology is compact Hausdorff, hence
normal, but not completely normal, since it contains the rational sequence topology, which is not
normal. So the sum `FR ⊕ K` of the Franklin–Rajagopalan space and `K` is normal (both summands
are) but neither completely nor perfectly normal; and the sum `FR^ℕ ⊕ K` of the countable power
with `K` is normal exactly when `FR^ℕ` is, and neither completely nor perfectly normal.

## Main statements

* `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_onePoint_rationalSequence`:
  `K` is not completely normal.
* `TopologyByExample.FranklinRajagopalan.instNormalSpaceSumOnePoint`,
  `TopologyByExample.FranklinRajagopalan.not_completelyNormalSpace_sum_onePoint`,
  `TopologyByExample.FranklinRajagopalan.not_perfectlyNormalSpace_sum_onePoint`.
* `TopologyByExample.FranklinRajagopalanPower.normalSpace_sum_onePoint_iff`,
  `TopologyByExample.FranklinRajagopalanPower.not_completelyNormalSpace_sum_onePoint`,
  `TopologyByExample.FranklinRajagopalanPower.not_perfectlyNormalSpace_sum_onePoint`.

## Tags

Franklin–Rajagopalan space, one-point compactification, disjoint sum, normal, completely normal

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open scoped TopologyByExample

namespace TopologyByExample.FranklinRajagopalanPower

open FranklinRajagopalan

/-! ### The sum with the one-point compactification of the rational sequence topology -/

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is completely regular. -/
example : CompletelyRegularSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) :=
  inferInstance

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is normal exactly when the countable power is, the compactification being compact
Hausdorff. -/
theorem normalSpace_sum_onePoint_iff :
    NormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) ↔
      NormalSpace (ℕ → FranklinRajagopalan) :=
  normalSpace_sum_iff.trans (and_iff_left inferInstance)

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is not completely normal. -/
theorem not_completelyNormalSpace_sum_onePoint :
    ¬CompletelyNormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) := fun h ↦
  not_completelyNormalSpace (completelyNormalSpace_sum_iff.1 h).1

/-- The sum of the countable power with the one-point compactification of the rational sequence
topology is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_onePoint :
    ¬PerfectlyNormalSpace ((ℕ → FranklinRajagopalan) ⊕ OnePoint RationalSequence) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

end TopologyByExample.FranklinRajagopalanPower

namespace TopologyByExample.FranklinRajagopalan

/-! ### The sum with the one-point compactification of the rational sequence topology -/

/-- The one-point compactification of the rational sequence topology is normal, being compact
Hausdorff. -/
example : NormalSpace (OnePoint RationalSequence) := inferInstance

/-- The one-point compactification of the rational sequence topology is not completely normal: it
contains the rational sequence topology, which is not normal. -/
theorem not_completelyNormalSpace_onePoint_rationalSequence :
    ¬CompletelyNormalSpace (OnePoint RationalSequence) :=
  TopologyByExample.not_completelyNormalSpace_onePoint RationalSequence.not_normalSpace

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is normal. -/
instance instNormalSpaceSumOnePoint :
    NormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := inferInstance

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is completely regular. -/
example : CompletelyRegularSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) :=
  inferInstance

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is not completely normal, since the compactification is not. -/
theorem not_completelyNormalSpace_sum_onePoint :
    ¬CompletelyNormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := fun h ↦
  not_completelyNormalSpace_onePoint_rationalSequence (completelyNormalSpace_sum_iff.1 h).2

/-- The sum of the Franklin–Rajagopalan space with the one-point compactification of the rational
sequence topology is not perfectly normal. -/
theorem not_perfectlyNormalSpace_sum_onePoint :
    ¬PerfectlyNormalSpace (FranklinRajagopalan ⊕ OnePoint RationalSequence) := fun h ↦
  not_perfectlyNormalSpace (perfectlyNormalSpace_sum_iff.1 h).1

end TopologyByExample.FranklinRajagopalan
