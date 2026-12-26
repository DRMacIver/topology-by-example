/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Read
public import TopologyByExample.Forcing.Boolean.Ideal

/-!
# Encoding dense-open names as Baire names

The value of membership in a meagre set agrees on the entire algebra
before and after the conversion to a real code. This equality also
preserves inclusion, since inclusion is tested on all real names.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Reflection

open BooleanCategory BooleanRelation Preparation Point Filter

variable {B : Type u} [CompleteBooleanAlgebra B]

/-- A dense-open name interpreted from a real name. -/
def decodeMeagre (c : RealName B) : MeagreCode B :=
  Code.toBoolean (named_checked c) (Eventually.of_forall fun _ => dense_checked _)

/-- A Baire name coding a particular dense-open name. -/
def encodeMeagre (C : MeagreCode B) : RealName B :=
  (real_name (f := fun w => writeCode (C.atPoint w)) (readable_write C)).choose

theorem decodeMeagre_eval (c : RealName B) :
    ∀ᶠ w in evaluations B, (decodeMeagre c).atPoint w = checkedCode (real w c) :=
  Code.atPoint_toBoolean (named_checked c) _

theorem encodeMeagre_eval (C : MeagreCode B) :
    ∀ᶠ w in evaluations B, real w (encodeMeagre C) = writeCode (C.atPoint w) :=
  (real_name (f := fun w => writeCode (C.atPoint w)) (readable_write C)).choose_spec

/-- Section of the meagre set coded by c, evaluated on x. -/
def meagreSet (c x : RealName B) : B := sectionValue x (decodeMeagre c)

/-- The coded membership relation, point first. -/
def meagreMember (x c : RealName B) : B := meagreSet c x

/-- Inclusion of meagre sections given by Baire names. -/
def subMeagre (c d : RealName B) : B := ⨅ x, meagreSet c x ⇨ meagreSet d x

theorem meagreSet_rep (c x : RealName B) :
    Rep (meagreSet c x) (fun w => MeagreRegion (real w c) (real w x)) := by
  refine ((decodeMeagre c).section_rep x).congr ?_
  filter_upwards [decodeMeagre_eval c] with w hw
  rw [hw, checked_misses]

theorem meagreSet_encode (C : MeagreCode B) (x : RealName B) :
    meagreSet (encodeMeagre C) x = sectionValue x C := by
  refine (meagreSet_rep _ _).eq ((C.section_rep x).congr ?_)
  filter_upwards [encodeMeagre_eval C, C.eventually_dense] with w hw hd
  rw [hw, MeagreRegion, wordCode_writeCode, and_iff_right hd]

theorem subMeagre_encode (C D : MeagreCode B) :
    subMeagre (encodeMeagre C) (encodeMeagre D) = codeInclusion sectionValue C D := by
  simp only [subMeagre, meagreSet_encode, codeInclusion, subsetValue]

end TopologyByExample.Forcing.Reflection
