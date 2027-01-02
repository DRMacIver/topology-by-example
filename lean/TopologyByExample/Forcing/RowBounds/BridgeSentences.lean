/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.RowBounds.Principle
public import TopologyByExample.Forcing.Principles.Sentences
import TopologyByExample.Forcing.FormulaMeta.SmallSubsets

/-!
# Sentences for the row bounds and the size of the continuum

The test functions have domain the product of ω with the set of finite
subsets of ω₂. Both factors are uniformly definable in transitive models.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

namespace TopologyByExample.Forcing.RowBounds

open TransitiveModel

/-- One sentence expresses the row bounds principle in every transitive model. -/
theorem PrincipleIn.hasSentence : HasSentence.{0} PrincipleIn :=
  HasSentence.of_uniform (by
    unfold PrincipleIn Earlier CoversIn BoundsIn Succeeds
    uform_auto)

/-- One sentence expresses the upper bound on the size of the continuum. -/
theorem continuum_le_hasSentence :
    HasSentence.{0} (fun V _ ↦ HasInjectionIn V (powersetIn V ZFSet.omega) (aleph2In V)) :=
  HasSentence.of_uniform (by uform_auto)

end TopologyByExample.Forcing.RowBounds
