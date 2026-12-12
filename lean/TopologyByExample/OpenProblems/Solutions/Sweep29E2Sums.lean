/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.Spaces.Sierpinski
public import TopologyByExample.Operators.Product
public import TopologyByExample.Operators.Sum
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.ConnectednessExtremes
public import Mathlib.Topology.Separation.LinearUpperLowerSetTopology

/-!
# Sums as witnesses, and facts about the Sierpiński space and square

Several open rows of the study of countability, compactness, separation and connectedness ask
for a disconnected space with a list of properties each of which a finite sum has exactly when
every summand has it. Such a row is realised by a sum of nonempty spaces each having every
required property, provided each forbidden property fails for at least one summand. The tactic
`sumWitnessTac` closes the resulting goals: it rewrites every property of a sum into the
conjunction of the properties of the summands, proves the positive ones by instance search, and
proves the negative ones by propositional reasoning from hypotheses in the context.

The Sierpiński space `Prop` and the Sierpiński square `Prop × Prop` serve as summands. Every point
of `Prop` specializes to `False`, so the closures of any two points meet: the space is
ultraconnected, and so is its square. An ultraconnected space is normal. Neither space is $T_1$,
and since both are $T_0$, neither is regular.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums

open TopologyByExample

/-- Every point of the Sierpiński space specializes to `False`. -/
theorem specializes_false (p : Prop) : p ⤳ False :=
  specializes_iff_nhds.2 (nhds_false ▸ le_top)

/-- The Sierpiński space is ultraconnected: the closure of every point contains `False`. -/
theorem ultraconnectedSpace : UltraconnectedSpace Prop :=
  ⟨fun x y ↦ ⟨False, specializes_iff_mem_closure.1 (specializes_false x),
    specializes_iff_mem_closure.1 (specializes_false y)⟩⟩

/-- The Sierpiński square is ultraconnected. -/
theorem square_ultraconnectedSpace : UltraconnectedSpace (Prop × Prop) :=
  have := ultraconnectedSpace
  ultraconnectedSpace_prod_iff.2 ⟨inferInstance, inferInstance⟩

/-- The Sierpiński square is normal. -/
theorem square_normalSpace : NormalSpace (Prop × Prop) :=
  have := square_ultraconnectedSpace
  inferInstance

/-- The Sierpiński space is not regular: it is $T_0$ but not $T_1$. -/
theorem not_regularSpace : ¬RegularSpace Prop := fun _ ↦ Sierpinski.not_t1Space inferInstance

/-- The Sierpiński square is not $T_1$. -/
theorem square_not_t1Space : ¬T1Space (Prop × Prop) := fun h ↦
  Sierpinski.not_t1Space (t1Space_prod_iff.1 h).1

/-- The Sierpiński square is not regular: it is $T_0$ but not $T_1$. -/
theorem square_not_regularSpace : ¬RegularSpace (Prop × Prop) := fun _ ↦
  square_not_t1Space inferInstance

/-- Closes the goals of a row realised by a finite sum: splits the conjunction, proves the failure
of (path) connectedness of the sum, rewrites each remaining property of the sum into the
properties of the summands, and proves these by instance search or from the negative hypotheses
in the context. -/
syntax "sumWitnessTac" : tactic

macro_rules
  | `(tactic| sumWitnessTac) => `(tactic| (
      repeat' apply And.intro
      all_goals first
        | exact not_preconnectedSpace_sum
        | exact not_pathPreconnectedSpace_sum
        | (simp only [t0Space_sum_iff, t1Space_sum_iff, t2Space_sum_iff, t25Space_sum_iff,
            regularSpace_sum_iff, completelyRegularSpace_sum_iff, normalSpace_sum_iff,
            completelyNormalSpace_sum_iff, perfectlyNormalSpace_sum_iff,
            locallyConnectedSpace_sum_iff, locallyPathConnectedSpace_sum_iff,
            totallyDisconnectedSpace_sum_iff, totallySeparatedSpace_sum_iff,
            zeroDimensionalSpace_sum_iff, firstCountableTopology_sum_iff,
            secondCountableTopology_sum_iff, TopologicalSpace.separableSpace_sum_iff,
            lindelofSpace_sum_iff, metrizableSpace_sum_iff, compactSpace_sum_iff,
            sigmaCompactSpace_sum_iff, countablyCompactSpace_sum_iff, seqCompactSpace_sum_iff,
            weaklyLocallyCompactSpace_sum_iff]
           repeat' apply And.intro
           all_goals first | infer_instance | tauto)))

end TopologyByExample.OpenProblems.Solutions.Sweep29E2Sums
