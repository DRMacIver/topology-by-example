/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module -- shake: keep-all

public import TopologyByExample.Forcing.Boolean.Joint.Meet
public import TopologyByExample.Forcing.Boolean.Joint.Names
public import TopologyByExample.Forcing.Boolean.Quotient.Quantifiers

/-!
# Reasoning about Boolean values by generic filters

Use `forcing_ext G hg` on a Boolean equality, inequality or disjointness goal.
It introduces an arbitrary generic and interprets the values at that generic,
turning lattice operations into propositional connectives, embeddings into
preimages and projections into quantification over lifts.

Use `forcing_ext G hg [my_point_lemma]` for a local evaluation rule, or tag
a reusable rule with `@[forcing_simps]`. The same rules work in hypotheses
with `simp only [forcing_simps] at h`. They leave ordinary `simp` unchanged.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

attribute [forcing_simps] IsGeneric.point_inf IsGeneric.point_sup IsGeneric.point_compl
  IsGeneric.point_sdiff IsGeneric.point_top IsGeneric.point_bot IsGeneric.point_atCondition
  CompleteEmbedding.point_internalHom CompleteEmbedding.point_internalRetract
  CompleteEmbedding.point_internalAll CompleteEmbedding.point_quotientHom
  ForcingPoset.point_truthValue Joint.point_value Joint.Request.point_value
  ForcingPoset.Name.eval_checkName ForcingPoset.Name.eval_genericName
  ForcingPoset.Name.eval_map ForcingPoset.Name.eval_pair ForcingPoset.Name.eval_sUnion

attribute [forcing_simps high] PureFormula.point_request

/-- Reduce statements in the internal completion of a CTM to propositions
about a generic. Optional extra rewrite rules apply only to this invocation. -/
syntax "forcing_ext " ident ident (" [" Lean.Parser.Tactic.simpLemma,* "]")? : tactic

macro_rules
  | `(tactic| forcing_ext $g $hg) => `(tactic| forcing_ext $g $hg [])
  | `(tactic| forcing_ext $g $hg [$extra,*]) => `(tactic|
    (first
      | apply ForcingPoset.eq_top_iff_point.mpr
      | apply ForcingPoset.eq_bot_iff_point.mpr
      | apply ForcingPoset.eq_of_point
      | apply ForcingPoset.le_iff_point.mpr
      | apply ForcingPoset.disjoint_iff_point.mpr
     intro $g $hg
     try simp only [forcing_simps, $extra,*]))

namespace CompleteEmbedding

variable {M : CTM.{u}} {P Q : ForcingPoset M.carrier} (i : CompleteEmbedding P Q)

/-- A condition forces a projection exactly when each generic containing
the condition has a lift satisfying the given value. -/
theorem le_internalRetract_iff {p : ZFSet.{u}} (hp : p ∈ P.P) (a : Q.completion) :
    P.atCondition hp ≤ i.internalRetract a ↔
      ∀ G, IsGeneric P G → p ∈ G →
        ∃ H, ∃ hh : IsGeneric Q H, i.preimage H = G ∧ hh.point a := by
  simp only [ForcingPoset.le_iff_point, forcing_simps]

/-- Universally projecting a finite list asks that every lift of the earlier
generic satisfy the entire list. -/
theorem internalAll_requests (rs : List (Joint.Request Q)) :
    i.internalAll (Joint.value rs) = ⊤ ↔
      ∀ G, IsGeneric P G → ∀ H, IsGeneric Q H → i.preimage H = G → Joint.Holds rs H := by
  simp only [ForcingPoset.eq_top_iff_point, forcing_simps]

end CompleteEmbedding

end TopologyByExample.Forcing
