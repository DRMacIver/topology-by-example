/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.SymmetricClosure
public import TopologyByExample.Forcing.Logic.GroundGenerators
public import TopologyByExample.Forcing.Logic.Universe

/-!
# Ground sets as permanent names

The check-name construction applies to any full well-founded
membership structure in the indicated universe. Its images are
fixed by every automorphism. No assumption about well-foundedness
is made about the collection of future generic extensions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

variable {P : ForcingOrder.{u}}

open MembershipModel

variable {V : MembershipModel.{u+1}} [Full V] (hw : WellFounded V.mem)

/-- A ground name with all its entries active at every condition. -/
noncomputable def check (P : ForcingOrder.{u}) (hw : WellFounded V.mem)
    (a : V.Domain) : P.Name :=
  hw.fix (C := fun _ => P.Name) (fun x ih =>
    P.family fun i : (Full.list V x).Index => ih _ (Full.elem_mem x i)) a

theorem check_eq (P : ForcingOrder.{u}) (a : V.Domain) :
    P.check hw a =
      P.family (fun i : (Full.list V a).Index => P.check hw ((Full.list V a).elem i)) := by
  rw [check, WellFounded.fix_eq]
  rfl

theorem edge_check (x : P.Name) (p : P.Condition) (a : V.Domain) :
    P.edge (P.check hw a) x p ↔ ∃ b, V.mem b a ∧ P.check hw b = x := by
  rw [check_eq, edge_family]
  constructor
  · exact fun ⟨i, h⟩ => ⟨_, Full.elem_mem a i, h⟩
  rintro ⟨b, hb, he⟩
  obtain ⟨i, rfl⟩ := ((Full.list V a).spec b).mp hb
  exact ⟨i, he⟩

theorem Aut.move_check (g : P.Aut) (a : V.Domain) :
    g.move (P.check hw a) = P.check hw a := by
  induction a using hw.induction with
  | h a ih =>
    rw [check_eq, Aut.move_family]
    exact congrArg P.family (funext fun i => ih _ (Full.elem_mem a i))

namespace Symmetries

variable (K : P.Symmetries)

theorem hs_check (a : V.Domain) : K.HS (P.check hw a) := by
  induction a using hw.induction with
  | h a ih =>
    refine .intro _ (K.supported_of_fixed (fun g _ => g.move_check hw a)) ?_
    rintro x ⟨p, he⟩
    obtain ⟨b, hb, rfl⟩ := (edge_check hw x p a).mp he
    exact ih b hb

/-- A ground set, as an admitted name. -/
noncomputable def checkName (a : V.Domain) : K.Name :=
  ⟨P.check hw a, K.hs_check hw a⟩

theorem checks : K.entries.Checks V (K.checkName hw) := by
  intro p a x
  constructor
  · rintro ⟨s, he, _⟩
    obtain ⟨b, hb, hk⟩ := (edge_check hw x.val s a).mp he
    exact ⟨b, hb, Subtype.ext hk⟩
  rintro ⟨b, hb, rfl⟩
  exact ⟨p, (edge_check hw _ p a).mpr ⟨b, hb, rfl⟩, P.refl p⟩

/-- Bounded formulas are absolute for this interpretation of the ground. -/
noncomputable def ground : K.model.Ground V :=
  (K.checks hw).ground hw Full.ext

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
