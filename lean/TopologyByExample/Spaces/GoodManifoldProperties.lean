/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GoodManifoldConstruction
public import TopologyByExample.Spaces.GoodManifoldStudy

/-!
# The properties of the constructed Good manifold

The chosen coherent construction supplies the surface controls used by the
property proofs. The only hypothesis is the explicit club-guessing principle.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GoodManifold

open OrdinalCombinatorics

variable (h : ClubGuessingStar)

/-- The constructed manifold is normal. -/
theorem normalSpace : NormalSpace (Space h) := (space_control h).normalSpace

/-- The constructed manifold is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace (Space h) :=
  (space_control h).toOriginStageData.not_completelyNormalSpace

/-- The constructed manifold is not countably metacompact. -/
theorem not_countablyMetacompactSpace : ¬CountablyMetacompactSpace (Space h) :=
  (space_control h).toOriginStageData.not_countablyMetacompactSpace

/-- The constructed manifold has more than one point. -/
instance : Nontrivial (Space h) := by
  apply not_subsingleton_iff_nontrivial.mp
  intro hs
  exact not_completelyNormalSpace h inferInstance

/-- Six direct facts determine the manifold's connectedness, separation and covering profile. -/
theorem study_facts :
    T2Space (Space h) ∧ NormalSpace (Space h) ∧ ¬CompletelyNormalSpace (Space h) ∧
    ArcConnectedSpace (Space h) ∧ LocallyArcConnectedSpace (Space h) ∧
    ¬CountablyMetacompactSpace (Space h) :=
  (space_control h).study_facts

end TopologyByExample.GoodManifold
