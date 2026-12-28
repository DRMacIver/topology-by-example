/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.MeagreOrder.TwoStage
public import TopologyByExample.Forcing.Cichon.MeagreOrder.PrefixNames
public import TopologyByExample.Forcing.Cichon.Category.Reduction
public import TopologyByExample.Forcing.Boolean.Ideal

/-!
# Inclusion is bounded by two relational problems in succession

To enclose a given code, first find a point avoiding an auxiliary meagre
set, then dominate the corresponding waiting times. In the other direction
a single point avoiding the target code avoids every code below it.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.BooleanCategory.Order

open Preparation Point BooleanRelation Filter

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem avoid (c : MeagreCode B) : ∃ x, sectionValue x c = ⊥ := by
  have h (x : RealName B) : rel 3 x x = ⊥ :=
    (rel_three_rep x x).eq (Rep.bot.iff fun _ => iff_of_false id fun hn =>
      hn fun N => ⟨N, le_rfl, rfl⟩)
  refine ⟨outputName (budgetName c) (tableName c (budgetName c)), bot_unique ?_⟩
  exact (section_le c _ _).trans (sup_le (h _).le (h _).le)

theorem nonmembership_from_inclusion :
    Tukey (dual (@sectionValue B _)) (codeInclusion (@sectionValue B _)) := by
  choose x hx using (avoid (B := B))
  refine ⟨id, x, fun a c => iInf_le_of_le (x c) ?_⟩
  change sectionValue (x c) a ⇨ sectionValue (x c) c ≤ (sectionValue (x c) a)ᶜ
  rw [himp_eq, hx, bot_sup_eq]

theorem inclusion_from_twoStage :
    Tukey (codeInclusion (@sectionValue B _))
      (twoStage (dual (@sectionValue B _)) (@rel B _ 2)) := by
  refine ⟨fun c => (frontName c, waitName c), fun p => backName p.1 p.2, ?_⟩
  rintro c ⟨x, f⟩
  refine le_iInf fun y => le_himp_iff.mpr ?_
  refine ((((frontName c).section_rep x).compl.inf (dom_rep (waitName c x) f)).inf
    (c.section_rep y)).le ((backName x f).section_rep y) ?_
  filter_upwards [front_eval c, wait_eval c x, back_eval x f] with w hf hw hb
  rw [hf, hw, hb]
  exact fun h => back_misses h.1.1 h.1.2 h.2

end TopologyByExample.Forcing.BooleanCategory.Order
