/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.GeneratingNames
public import TopologyByExample.Forcing.Logic.ForcedUnions
public import TopologyByExample.Forcing.Logic.ForcedSeparation

/-!
# Pairs, unions and cuts of symmetric names

The bounds use a pair of names, the grandchildren of a name,
and the children of a name, respectively. The argument for cuts
combines the support of the given name with the finitely many
parameters occurring in the formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

namespace ForcingOrder

namespace Symmetries

variable {P : ForcingOrder.{u}} {K : P.Symmetries} {g k : P.Aut} {x y z : P.Name}

theorem rename_inj (hg : K.group g) {a b : K.Name}
    (h : K.rename hg a = K.rename hg b) : a = b :=
  Subtype.ext (g.move_inj (congrArg (fun x : K.Name => x.val) h))

theorem pairs (K : P.Symmetries) : K.entries.Pairs := by
  intro a b
  let R := fun (x : K.Name) (_ : P.Condition) => x = a ∨ x = b
  apply make_active (R := R)
  · let f : ULift.{u} Bool → K.Name := fun i => if i.down then a else b
    refine ⟨_, f, ?_⟩
    rintro _ _ (rfl | rfl)
    · exact ⟨⟨true⟩, rfl⟩
    exact ⟨⟨false⟩, rfl⟩
  · apply K.upward (K.inter a.property.supported b.property.supported)
    intro g hg h _ x p
    have e (y : K.Name) (he : g.move y.val = y.val) :
        K.rename hg x = y ↔ x = y :=
      ⟨fun k => rename_inj hg (k.trans (rename_fixed hg he).symm),
        fun k => k.symm ▸ rename_fixed hg he⟩
    exact or_congr (e a h.1) (e b h.2)
  exact fun h _ => h

theorem unions (K : P.Symmetries) : K.entries.Unions := by
  intro a
  let R := fun x p => ∃ y, K.entries.active p y a ∧ K.entries.active p x y
  apply make_active (R := R)
  · let I := Σ i, (P.listing (children a i).val).Index
    refine ⟨I, fun i => children (children a i.1) i.2, ?_⟩
    rintro x p ⟨y, hy, hx⟩
    obtain ⟨i, rfl⟩ := (child_iff _ _).mp hy.child
    obtain ⟨j, rfl⟩ := (child_iff _ _).mp hx.child
    exact ⟨⟨i, j⟩, rfl⟩
  · apply K.upward a.property.supported
    intro g hg h _ x p
    have e := rename_fixed hg (a := a) h
    constructor
    · rintro ⟨y, hy, hx⟩
      obtain ⟨y, rfl⟩ := rename_onto hg y
      exact ⟨y, (active_move hg p y a).mp (e.symm ▸ hy), (active_move hg p x y).mp hx⟩
    rintro ⟨y, hy, hx⟩
    exact ⟨K.rename hg y, e ▸ (active_move hg p y a).mpr hy, (active_move hg p x y).mpr hx⟩
  exact fun ⟨y, hy, hx⟩ hq => ⟨y, K.entries.mono hy hq, K.entries.mono hx hq⟩

theorem cuts (K : P.Symmetries) : K.entries.Cuts := by
  intro a φ ρ
  let R := fun x p => K.entries.active p x a ∧ K.model.force p φ (MembershipModel.cons x ρ)
  apply make_active (R := R)
  · exact bounded_by_children a fun _ _ h => h.1.child
  · apply K.upward (K.inter a.property.supported (K.support_family ρ φ.freeBound))
    intro g hg h _ x p
    have e := rename_fixed hg (a := a) h.1
    have k := active_move hg p x a
    rw [e] at k
    exact and_congr k (force_with_parameters hg p φ ρ x h.2)
  exact fun h hq => ⟨K.entries.mono h.1 hq, h.2.mono hq⟩

end Symmetries

end ForcingOrder

end TopologyByExample.Forcing
