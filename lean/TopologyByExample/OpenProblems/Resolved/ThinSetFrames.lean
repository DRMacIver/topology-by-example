/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.Theorems.ThinSets.Perfect
import TopologyByExample.OpenProblems.Resolved.ClosedSeparablePFA

/-!
# A Lindelöf frame from the thin set principle

If every finite power of a space is hereditarily Lindelöf, the space of
continuous real-valued functions is hereditarily separable. The thin set
principle with large tower number makes the function space hereditarily
Lindelöf, so it can serve as its own Lindelöf frame.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Resolved.ThinSetFrames

/-- The two hypotheses used in the marked tree model. -/
@[expose] def Hypotheses : Prop :=
  towerNumber ≠ ℵ₁ ∧ ThinSetPrinciple

/-- TBE-OP-1463. Take the frame to be the space of continuous functions itself. -/
theorem op1463 (h : Hypotheses) :
    TkachukCpOpenProblems.FinitePowersHereditarilyLindelofCpLindelofFramed := by
  intro X _ _ hp
  let Z := {f : X → ℝ | Continuous f}
  have : HereditarilySeparableSpace Z := ClosedSeparablePFA.Powers.separable (X := X) hp
  have : HereditarilyLindelofSpace Z :=
    hereditarilyLindelofSpace_of_lt_towerNumber_thinSetPrinciple
      (lt_of_le_of_ne aleph_one_le_towerNumber (Ne.symm h.1)) h.2
  exact ⟨Z, Set.Subset.rfl, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.ThinSetFrames
