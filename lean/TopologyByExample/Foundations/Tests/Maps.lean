/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import TopologyByExample.Foundations.Pullback
import TopologyByExample.Foundations.Families

/-!
# Transfer and rejection tests for typed functions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open TopologyByExample.Forcing
open MembershipModel
open TopologyByExample.Foundations

universe u
variable {M : MembershipModel.{u}} {A B C : M.Domain}

example (_g : Elem A → Elem B) : True := by
  fail_if_success have _ : Map A B := _g
  trivial

example (_P : M.Domain → Prop) : True := by
  fail_if_success have _ : M.ClassDef _P := by set_definable
  trivial

example : preimageInclusion.assumptions = [] := rfl
example : Pullback.point.assumptions = [.extensionality, .pairing] := rfl

/--
error: binder f quantifies outside the model over Map A B.
Quantify over its internal codes and state their defining relation instead.
-/
#guard_msgs (whitespace := lax) in
derive_law Map.mem_preimage

variable [M.Has .extensionality] [M.Has .pairing] [M.Has .separation]

example (f : Map A B) (U V : Part B) (h : U ⊆ V) :
    f.preimage U ⊆ f.preimage V := by
  intro x hx
  exact (f.mem_preimage V x).mpr (h _ ((f.mem_preimage U x).mp hx))

variable [M.Has .union] [M.Has .powerset]

example (g : Map B C) (f : Map A B) : (g.comp f).comp (Map.id A) = g.comp f := by
  apply Map.ext
  intro x
  simp

example (g : Map B C) (f : Map A B) (V : Part C) :
    (g.comp f).preimage V = f.preimage (g.preimage V) := by
  apply Part.ext
  intro x
  simp

example (R : M.Domain → M.Domain → Prop) (hd : M.RelDef R) (x : Elem A) (y : Elem B) :
    y ∈ Parts.collect A B R hd x ↔
      x ∈ Parts.collect B A (fun b a => R a b) (by set_definable) y := by
  simp

example (g : Map B C) (f : Map A B) (x : Elem A) (y : Elem C) :
    y ∈ Parts.collect A C (fun a b => M.Edge (g.comp f).graph a b) (by set_definable) x ↔
      g (f x) = y := by
  rw [Parts.mem_collect, Map.edge_iff, Map.comp_apply]
  exact ⟨fun h => Subtype.ext h.symm, fun h => congrArg Subtype.val h.symm⟩
