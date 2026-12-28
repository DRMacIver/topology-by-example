/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cichon.InternalCategory.Tukey
public import TopologyByExample.Forcing.Cichon.MeagreOrder.Exact

/-!
# The four meagre minima on real codes

For each of the two order relations and each of their duals, the Boolean
minimum computed on arbitrary meagre predicates is also the minimum
computed on Baire codes.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Cichon.Forces

open BooleanRelation Reflection

variable {B : Type u} [CompleteBooleanAlgebra B] {p : Thinning.Targets.{u} 4}

theorem covMeagre_code (h : Forces B p) :
    Minimum (@meagreMember B _) (p.d 3) :=
  h.covMeagre.transfer membership_to_real real_to_membership

theorem nonMeagre_code (h : Forces B p) :
    Minimum (dual (@meagreMember B _)) (p.b 3) :=
  h.nonMeagre.transfer real_to_membership.dual membership_to_real.dual

theorem cofMeagre_code (h : Forces B p) :
    Minimum (@subMeagre B _) (p.d 2) :=
  h.cofMeagre.transfer inclusion_to_real real_to_inclusion

theorem addMeagre_code (h : Forces B p) :
    Minimum (dual (@subMeagre B _)) (p.b 2) :=
  h.addMeagre.transfer real_to_inclusion.dual inclusion_to_real.dual

end TopologyByExample.Forcing.Cichon.Forces
