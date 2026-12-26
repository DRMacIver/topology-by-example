/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Boolean
public import TopologyByExample.Forcing.Cichon.Category.Meagre

/-!
# Tukey comparison with all meagre predicates

The real coding of dense-open sets gives the same Boolean cardinal bounds
as membership and inclusion on all extensional meagre predicates.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open BooleanCategory BooleanRelation Preparation

variable {B : Type u} [CompleteBooleanAlgebra B]

theorem membership_to_real :
    Tukey (@membership B _) (@meagreMember B _) :=
  sets_to_codes.trans ⟨id, decodeMeagre, fun _ _ => le_rfl⟩

theorem real_to_membership :
    Tukey (@meagreMember B _) (@membership B _) :=
  Tukey.trans ⟨id, encodeMeagre, fun x C => (meagreSet_encode C x).ge⟩ codes_to_sets

theorem inclusion_to_real :
    Tukey (inclusion (E := @realEq B _) (F := @sectionValue B _)) (@subMeagre B _) := by
  refine meagreBasis.inclusion_to_codes.trans ⟨encodeMeagre, decodeMeagre, fun C d => ?_⟩
  simp only [subMeagre, meagreSet_encode, codeInclusion, subsetValue]
  exact le_rfl

theorem real_to_inclusion :
    Tukey (@subMeagre B _) (inclusion (E := @realEq B _) (F := @sectionValue B _)) := by
  refine Tukey.trans ⟨decodeMeagre, encodeMeagre, fun c D => ?_⟩ meagreBasis.codes_to_inclusion
  simp only [subMeagre, meagreSet_encode, codeInclusion, subsetValue]
  exact le_rfl

end TopologyByExample.Forcing.Reflection
