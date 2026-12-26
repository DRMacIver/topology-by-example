/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Label.Branch
public import TopologyByExample.Forcing.Boolean.Label.Evaluation
public import TopologyByExample.Forcing.Boolean.Equality

/-!
# Choosing a stage in a generic extension

At each generic point the internal Boolean combination evaluates
to the selected order on the same codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Forcing

universe u

open TransitiveModel

namespace BooleanStage

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {L : GroundLabels M.carrier}
  {F K : BooleanStage P L} {p q r x y z : ZFSet.{u}}
  {G : Set ZFSet.{u}} (hG : IsGeneric P G)


theorem eval_ext (h : ∀ x y : L.Label,
    hG.point (F.rel x y) ↔ hG.point (K.rel x y)) : F.eval hG = K.eval hG := by
  refine ForcingPoset.ext_le rfl rfl fun a b => ?_
  have he : a ∈ L.X → b ∈ L.X → ((F.eval hG).Le a b ↔ (K.eval hG).Le a b) :=
    fun ha hb => (F.eval_le hG ⟨a, ha⟩ ⟨b, hb⟩).trans ((h _ _).trans
      (K.eval_le hG ⟨a, ha⟩ ⟨b, hb⟩).symm)
  exact ⟨fun e => (he e.mem_left e.mem_right).mp e,
    fun e => (he e.mem_left e.mem_right).mpr e⟩

variable {b : P.completion} (F K)

theorem eval_branch_left (hb : hG.point b) :
    (branch b F K).eval hG = F.eval hG := by
  apply eval_ext hG
  intro x y
  change hG.point ((b ⇨ F.rel x y) ⊓ (bᶜ ⇨ K.rel x y)) ↔ _
  simp [himp_eq, map_compl', hb]

theorem eval_branch_right (hb : ¬ hG.point b) :
    (branch b F K).eval hG = K.eval hG := by
  apply eval_ext hG
  intro x y
  change hG.point ((b ⇨ F.rel x y) ⊓ (bᶜ ⇨ K.rel x y)) ↔ _
  simp [himp_eq, map_compl', hb]

end BooleanStage

end TopologyByExample.Forcing
