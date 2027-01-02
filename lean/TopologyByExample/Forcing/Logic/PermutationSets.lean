/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Permutation

/-!
# Relabeling sets inside a membership structure

The image of a family is bounded by the power set of the image of its
union. This bound allows us to rename arbitrary families using
Separation. No enumeration or well-order of the family is involved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Perm

variable [M.Has .extensionality] (p : Perm M)

theorem undo (a : M.Domain) : p.symm.image (p.image a) = a :=
  ext fun x => (p.symm.mem_image _ _).trans (p.send_image x a)

theorem redo (a : M.Domain) : p.image (p.symm.image a) = a :=
  p.symm.undo a

theorem image_definable : M.MapDef p.image := by
  have h : M.RelDef fun a b => ∀ x, x ∈ b ↔ p.back x ∈ a := by
    unfold RelDef
    apply Form.all
    exact (Form.mem .last (.prev .snd)).iff
      (((RelDef.mem M).pre p.back_definable).app .last (.prev .fst))
  refine h.congr fun a b => ?_
  exact ⟨fun he => ext fun x => (p.mem_image x a).trans (he x).symm, by
    rintro rfl
    exact fun x => p.mem_image x a⟩

variable [M.Has .union] [M.Has .powerset] [M.Has .separation]

theorem preimage_family (a : M.Domain) : M.Rep fun x => p.image x ∈ a := by
  obtain ⟨u, hu⟩ := union_exists a
  obtain ⟨b, hb⟩ := powerset_exists (p.symm.image u)
  have hd := ((RelDef.mem M).pre p.image_definable).right a
  refine (separate b hd).congr fun x => and_iff_right_of_imp fun hx => (hb x).mpr ?_
  intro y hy
  exact (p.symm.mem_image y u).mpr ((hu _).mpr ⟨_, hx, (p.send_image _ _).mpr hy⟩)

/-- Rename each member of a set. -/
def sets : Perm M :=
  ⟨p.image, p.symm.image, p.undo, p.redo, p.image_definable,
    p.symm.preimage_family, p.preimage_family⟩

variable [M.Has .pairing] (s : Switch M)

/-- Rename the elements by p, and the container by the transposition.
Iteration then handles subsets, families, families of families, and so on. -/
def lift : Perm M := s.perm.comp p.sets

theorem mem_lift (x a : M.Domain) :
    s.model.mem (p.send x) ((p.lift s).send a) ↔ x ∈ a :=
  (s.mem_turn (p.send x) (p.image a)).trans (p.send_image x a)

theorem back_lift (x a : M.Domain) :
    s.model.mem x ((p.lift s).send a) ↔ p.back x ∈ a :=
  (s.mem_turn x (p.image a)).trans (p.mem_image x a)

theorem lift_ident (x : M.Domain) : ((ident M).lift s).send x = s.turn x :=
  congrArg s.turn (show (ident M).image x = x from ext fun y => (ident M).mem_image y x)

end Perm

end TopologyByExample.Forcing.MembershipModel
