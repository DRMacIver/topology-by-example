/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Forcing.TreePoset.Definable
public import TopologyByExample.OpenProblems.Resolved.T5RadialModel.Sets

/-!
# A tactic for formulas uniform in the model

The tactic follows the syntax of the assertion, reducing atomic tests
to uniformity of their arguments.

Adapted from `PartitionForcing.Definability`, written by Claude (Anthropic's AI model)
under the direction of David R. MacIver.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.StageChoice

open TransitiveModel

open TreePoset

/-- Derive uniform definability, optionally supplying additional rules for terms or tests. -/
syntax "udef" ("[" term,* "]")? : tactic

open Lean in
macro_rules
| `(tactic| udef) => `(tactic| udef [])
| `(tactic| udef [$hs,*]) => do
  let user ← hs.getElems.foldrM (init := ← `(tactic| fail)) fun h a ↦
    `(tactic| first | with_reducible apply $h | ($a:tactic))
  `(tactic| (
    repeat' ((try beta_reduce); first
      | with_reducible exact Term.var _
      | with_reducible exact Term.aleph
      | with_reducible exact Term.omega
      | with_reducible exact Term.empty
      | with_reducible refine Term.pair ?_ ?_
      | with_reducible refine Term.prod ?_ ?_
      | with_reducible refine Term.power ?_
      | with_reducible refine Term.fins ?_
      | with_reducible refine Term.eq ?_ ?_
      | with_reducible refine Term.member ?_ ?_
      | with_reducible refine Term.subset ?_ ?_
      | with_reducible refine Term.func ?_ ?_ ?_
      | with_reducible refine Term.ordinal ?_
      | with_reducible refine Term.countable ?_
      | with_reducible refine Term.finite ?_
      | with_reducible refine Term.infinite ?_
      | with_reducible refine finiteSep ?_ ?_
      | with_reducible refine Uniform.and ?_ ?_
      | with_reducible refine Uniform.or ?_ ?_
      | with_reducible refine Uniform.not ?_
      | with_reducible refine Uniform.iff ?_ ?_
      | with_reducible refine existsIn ?_
      | with_reducible refine forallIn ?_
      | with_reducible refine existsMem ?_ ?_
      | with_reducible refine forallMem ?_ ?_
      | with_reducible refine implication ?_ ?_
      | ($user:tactic))))

/-- A uniform assertion with no arguments gives a sentence. -/
theorem sentence {H : ∀ (V : Set ZFSet.{u}) [TransitiveModel V], Prop}
    (h : Uniform fun V _ _ ↦ H V) :
    ∃ φ : ZFFormula, φ.IsSentence ∧ ∀ V : Set ZFSet.{u}, ∀ [TransitiveModel V],
      Satisfies V φ ↔ H V := by
  obtain ⟨φ, hφ⟩ := h
  refine ⟨_, isSentence_closeAll φ, fun V _ ↦ ?_⟩
  exact realize_closeAll (nonempty (M := V)) φ.freeBound φ (H V)
    (hφ V) (fun _ ↦ ∅) (fun _ ↦ empty_mem V)

end TopologyByExample.Forcing.StageChoice
