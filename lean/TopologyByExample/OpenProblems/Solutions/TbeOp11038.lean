/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.FiniteModificationPower

/-!
# A homogeneous regular space that is not completely regular (TBE-OP-11038)

There is a homogeneous regular space that is not completely regular: the finite modifications of
the universal tuple in a power of the Tychonoff corkscrew. Changing one coordinate embeds the
corkscrew, whose two ends are not separated by any continuous real function.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Function

namespace TopologyByExample.OpenProblems.Solutions.TbeOp11038

open TopologyByExample.FiniteModificationPower

/-- TBE-OP-11038: there is a homogeneous regular space that is not completely regular. -/
theorem curated100Frontier11038 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11038 := by
  refine ⟨FinMod TychonoffCorkscrew.Space, inferInstance, homogeneousSpace, inferInstance, ?_⟩
  intro hcr
  let a : TychonoffCorkscrew.Space := .neg
  let b : TychonoffCorkscrew.Space := .pos
  have hne : inj a a ≠ inj a b := fun h ↦ by
    have := congrFun (congrArg Subtype.val h) (a, 0)
    simp [inj, a, b] at this
  obtain ⟨f, hf, hfa, hfb⟩ := hcr.completely_regular (inj a a) {inj a b} isClosed_singleton
    (by simpa using hne)
  have := TychonoffCorkscrew.ideal_values_eq (hf.comp (continuous_inj a))
  simp only [comp_apply] at this
  have hb : f (inj a b) = 1 := hfb rfl
  rw [this, hb] at hfa
  exact one_ne_zero hfa

end TopologyByExample.OpenProblems.Solutions.TbeOp11038
