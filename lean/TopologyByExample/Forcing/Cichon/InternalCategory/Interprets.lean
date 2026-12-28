/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.Families.IdealDefs
public import TopologyByExample.Forcing.Cichon.Families.Relation
public import TopologyByExample.Forcing.Cichon.InternalCategory.Boolean
public import TopologyByExample.Forcing.Cichon.Reflection.Transfer

/-!
# Reading meagre membership and inclusion in generic extensions

All dense word tests are countable. Inclusion is tested on the internal
reals of the extension. For ccc algebras the entire coded membership
relation has an internal graph on all the functions of the model.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open Filter

variable {B : Type u} [CompleteBooleanAlgebra B] [Nontrivial B]

theorem interprets_meagreSet :
    Interprets (@meagreSet B _) (fun _ => MeagreRegion) :=
  Interprets.of_points meagreSet_rep

theorem interprets_meagreMember :
    Interprets (@meagreMember B _) (fun _ x c => MeagreRegion c x) :=
  Interprets.of_points fun x c => meagreSet_rep c x

theorem interprets_subMeagre (hc : BooleanCCC B) :
    Interprets (@subMeagre B _) (fun N => InclusionIn N MeagreRegion) :=
  interprets_meagreSet.inclusion hc

theorem internal_meagre (hc : BooleanCCC B) :
    ∀ᶠ t in frames B, Internal t.N MeagreRegion :=
  interprets_meagreSet.internal hc

end TopologyByExample.Forcing.Reflection
