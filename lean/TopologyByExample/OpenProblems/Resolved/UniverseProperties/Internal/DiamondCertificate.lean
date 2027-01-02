/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.UniverseProperties.Internal
import TopologyByExample.Forcing.Internal.Compacta.DiamondSigns

/-!
# A joint certificate for six topological signs

All conjuncts use the same model and the individual sentences for the catalogue
properties themselves. The diamond hypothesis only enters when choosing the
witnessing model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Forcing.Internal

open TransitiveModel

/-- A single internal model and one conjunction of the interpreted statements. -/
theorem diamond_signs_consistent :
    Nonempty (ConsistentWithZFC (¬ UniverseProperty.A ∧ ¬ UniverseProperty.B ∧
      ¬ UniverseProperty.K ∧ UniverseProperty.J ∧
      UniverseProperty.T ∧ ¬ UniverseProperty.V)) :=
  ⟨(A.interpretation.not.and (B.interpretation.not.and (K.interpretation.not.and
    (J.interpretation.and (T.interpretation.and V.interpretation.not))))).consistent
      exists_ctm_diamond_signs⟩

end TopologyByExample.Forcing.Internal
