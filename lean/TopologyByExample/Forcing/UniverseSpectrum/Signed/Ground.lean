/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.ByRecipe
public import TopologyByExample.Forcing.Boolean.Strict
public import TopologyByExample.Forcing.Constructible.Axioms

/-!
# A shared ground for the signed examples

Many of the recipes work under a weaker hypothesis. The common ground is
convenient for comparing all their outputs without changing the starting
model between requests.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

namespace Signed

/-- The constructible ground supplies both hypotheses. -/
def Ground (M : CTM.{u}) : Prop := GCHIn M.carrier ∧ DiamondIn M.carrier

theorem exists_ground : ∃ M : CTM.{u}, Ground M := by
  obtain ⟨M, -, hg, -, hd⟩ := exists_ctm_constructible.{u}
  exact ⟨M, hg, hd⟩

theorem byRecipe {φ : CTM.{u} → Prop} (h : CTM.Builds Ground φ) : CTM.ByRecipe φ := by
  obtain ⟨_, hM⟩ := exists_ground.{u}
  exact h.byRecipe hM

end Signed

end TopologyByExample.Forcing
