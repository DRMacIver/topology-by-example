/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SwitchTheory
public import TopologyByExample.Forcing.Logic.Notation

/-!
# Definable permutations of a membership structure

The two image hypotheses let us work without Replacement. They are
automatic for a transposition and persist under composition and the
induced permutation of sets. All images are taken inside the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

/-- A definable permutation carrying sets to sets in both directions. -/
structure Perm (M : MembershipModel.{u}) where
  /-- Send an object to its new label. -/
  send : M.Domain → M.Domain
  /-- Recover the original label. -/
  back : M.Domain → M.Domain
  /-- Recovery after sending. -/
  left : ∀ x, back (send x) = x
  /-- Sending after recovery. -/
  right : ∀ x, send (back x) = x
  /-- The defining formula may use parameters. -/
  definable : M.MapDef send
  /-- Direct images exist. -/
  images : ∀ a : M.Domain, M.Rep (fun x => back x ∈ a)
  /-- Inverse images exist. -/
  preimages : ∀ a : M.Domain, M.Rep (fun x => send x ∈ a)

namespace Perm

variable (p q : Perm M) {x y : M.Domain}

theorem eq : p.send x = p.send y ↔ x = y :=
  ⟨fun e => (p.left x).symm.trans ((congrArg p.back e).trans (p.left y)), congrArg p.send⟩

theorem back_definable : M.MapDef p.back :=
  (RelDef.swap p.definable).congr fun a b =>
    ⟨fun e => (congrArg p.back e.symm).trans (p.left b),
      fun e => (congrArg p.send e.symm).trans (p.right a)⟩

/-- Inverse permutation, exchanging the image and preimage operations. -/
def symm : Perm M :=
  ⟨p.back, p.send, p.right, p.left, p.back_definable, p.preimages, p.images⟩

/-- The identity permutation of the model. -/
def ident (M : MembershipModel.{u}) : Perm M :=
  ⟨id, id, fun _ => rfl, fun _ => rfl, .id M, rep_mem, rep_mem⟩

/-- Apply q and then p. -/
def comp : Perm M where
  send x := p.send (q.send x)
  back x := q.back (p.back x)
  left x := by rw [p.left, q.left]
  right x := by rw [q.right, p.right]
  definable := p.definable.comp q.definable
  images a := by
    obtain ⟨b, hb⟩ := q.images a
    exact (p.images b).congr fun _ => hb _
  preimages a := by
    obtain ⟨b, hb⟩ := p.preimages a
    exact (q.preimages b).congr fun _ => hb _

theorem all {P Q : M.Domain → Prop} (h : ∀ x, P (p.send x) ↔ Q x) :
    (∀ x, P x) ↔ ∀ x, Q x :=
  ⟨fun g x => (h x).mp (g _), fun g x => p.right x ▸ (h _).mpr (g (p.back x))⟩

theorem ex {P Q : M.Domain → Prop} (h : ∀ x, P (p.send x) ↔ Q x) :
    (∃ x, P x) ↔ ∃ x, Q x :=
  ⟨fun ⟨x, hx⟩ => ⟨p.back x, (h _).mp ((p.right x).symm ▸ hx)⟩,
    fun ⟨x, hx⟩ => ⟨_, (h x).mpr hx⟩⟩

/-- The direct image, as an element of the model. -/
def image (a : M.Domain) : M.Domain := Classical.choose (p.images a)

theorem mem_image (x a : M.Domain) : x ∈ p.image a ↔ p.back x ∈ a :=
  Classical.choose_spec (p.images a) x

theorem send_image (x a : M.Domain) : p.send x ∈ p.image a ↔ x ∈ a := by
  rw [p.mem_image, p.left]

end Perm

/-- The permutation induced by a definable involution. -/
def Switch.perm (s : Switch M) [M.Has .pairing] [M.Has .union] [M.Has .separation] : Perm M :=
  ⟨s.turn, s.turn, s.twice, s.twice, s.definable, s.image, s.image⟩

end TopologyByExample.Forcing.MembershipModel
