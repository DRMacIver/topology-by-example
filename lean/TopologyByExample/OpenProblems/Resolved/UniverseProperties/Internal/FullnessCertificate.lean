/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal
import TopologyByExample.Forcing.Internal.Compacta.FullnessSigns
import TopologyByExample.Forcing.Internal.Compacta.DiamondSigns

/-!
# The paired iteration and the diamond model give opposite signs of A and B

Both statements hold after the iteration and fail in the model of diamond.
Each independence certificate uses a single sentence for the two sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- Joint consistency using the final model of the paired iteration. -/
theorem fullness_signs_consistent :
    Nonempty (ConsistentWithZFC (UniverseProperty.A ∧ UniverseProperty.B ∧
      UniverseProperty.J ∧ UniverseProperty.T ∧ ¬ UniverseProperty.V)) :=
  ⟨(A.interpretation.and (B.interpretation.and (J.interpretation.and
    (T.interpretation.and V.interpretation.not)))).consistent exists_ctm_fullness_signs⟩

/-- The countably tight compact Hausdorff question has opposite answers. -/
theorem A.independent : Nonempty (IndependentOfZFC UniverseProperty.A) :=
  ⟨A.interpretation.independent (exists_ctm_fullness_signs.imp fun _ h ↦ h.1)
    (exists_ctm_diamond_signs.imp fun _ h ↦ h.1)⟩

/-- The completely normal compact Hausdorff question has opposite answers. -/
theorem B.independent : Nonempty (IndependentOfZFC UniverseProperty.B) :=
  ⟨B.interpretation.independent (exists_ctm_fullness_signs.imp fun _ h ↦ h.2.1)
    (exists_ctm_diamond_signs.imp fun _ h ↦ h.2.1)⟩

end TopologyByExample.Forcing.Internal
