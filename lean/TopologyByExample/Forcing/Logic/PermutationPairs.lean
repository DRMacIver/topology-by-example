/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.PermutationSets

/-!
# Independent changes of the two coordinates of an ordered pair

The product action can use different permutations on inputs and
outputs. It extends to a permutation of the entire domain by fixing
objects which are not ordered pairs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

namespace Perm

variable [M.Has .pairing] (p q : Perm M)

private def IsCode (x : M.Domain) : Prop := ∃ a b, x = M.pair a b

private def change (x : M.Domain) : M.Domain := by
  classical
  exact if h : IsCode (M := M) x then
    M.pair (p.send h.choose) (q.send h.choose_spec.choose) else x

private theorem change_pair (a b : M.Domain) :
    change p q (M.pair a b) = M.pair (p.send a) (q.send b) := by
  have h : IsCode (M.pair a b) := ⟨a, b, rfl⟩
  unfold change
  rw [dite_eq_left h]
  obtain ⟨ha, hb⟩ := pair_injective h.choose_spec.choose_spec
  exact congr (congrArg M.pair (congrArg p.send ha.symm)) (congrArg q.send hb.symm)

private theorem change_fixed {x : M.Domain} (h : ¬ IsCode x) : change p q x = x :=
  dite_eq_right h

private theorem undo_change (x : M.Domain) : change p.symm q.symm (change p q x) = x := by
  by_cases h : IsCode x
  · obtain ⟨a, b, rfl⟩ := h
    rw [change_pair, change_pair]
    exact congr (congrArg M.pair (p.left a)) (q.left b)
  rw [change_fixed _ _ h, change_fixed _ _ h]

private theorem change_iff (x y : M.Domain) :
    change p q x = y ↔
      (¬ IsCode x ∧ x = y) ∨
        ∃ a b, x = M.pair a b ∧ ∃ c d, p.send a = c ∧ q.send b = d ∧ y = M.pair c d := by
  constructor
  · rintro rfl
    by_cases h : IsCode x
    · obtain ⟨a, b, rfl⟩ := h
      exact .inr ⟨a, b, rfl, _, _, rfl, rfl, change_pair _ _ _ _⟩
    exact .inl ⟨h, (change_fixed _ _ h).symm⟩
  rintro (⟨h, rfl⟩ | ⟨a, b, rfl, _, _, rfl, rfl, rfl⟩)
  · exact change_fixed _ _ h
  exact change_pair _ _ _ _

variable [M.Has .extensionality]

private theorem change_definable : M.MapDef (change p q) := by
  unfold MapDef RelDef
  refine Form.congr ?_ (fun xy => (p.change_iff q xy.1 xy.2).symm)
  apply Form.or
  · refine Form.and (Form.not ?_) (Form.eq .fst .snd)
    unfold IsCode
    apply Form.ex
    apply Form.ex
    exact Form.pair (.prev .last) .last (.prev (.prev .fst))
  apply Form.ex
  apply Form.ex
  refine Form.and (Form.pair (.prev .last) .last (.prev (.prev .fst))) ?_
  apply Form.ex
  apply Form.ex
  exact (RelDef.app p.definable (.prev (.prev (.prev .last))) (.prev .last)).and
    ((RelDef.app q.definable (.prev (.prev .last)) .last).and
      (Form.pair (.prev .last) .last (.prev (.prev (.prev (.prev .snd))))))

variable [M.Has .union] [M.Has .powerset] [M.Has .separation]

private theorem change_preimage (A : M.Domain) :
    M.Rep (fun x => change p q x ∈ A) := by
  obtain ⟨u, hu⟩ := union_exists A
  obtain ⟨w, hw⟩ := union_exists u
  obtain ⟨v, hv⟩ := binary_union (p.symm.image w) (q.symm.image w)
  obtain ⟨d, hd⟩ := powerset_exists v
  obtain ⟨t, ht⟩ := powerset_exists d
  obtain ⟨B, hB⟩ := binary_union A t
  have hr := ((RelDef.mem M).pre (p.change_definable q)).right A
  refine (separate B hr).congr fun x => and_iff_right_of_imp fun h => (hB x).mpr ?_
  by_cases hx : IsCode x
  · obtain ⟨a, b, rfl⟩ := hx
    rw [change_pair] at h
    have hab := (hu _).mpr ⟨_, h, (mem_upair _ _ _).mpr (.inr rfl)⟩
    have ha := (hv a).mpr (.inl ((p.symm.mem_image a _).mpr
      ((hw _).mpr ⟨_, hab, (mem_upair _ _ _).mpr (.inl rfl)⟩)))
    have hb := (hv b).mpr (.inr ((q.symm.mem_image b _).mpr
      ((hw _).mpr ⟨_, hab, (mem_upair _ _ _).mpr (.inr rfl)⟩)))
    refine .inr ((ht _).mpr fun d' hd' => (hd _).mpr fun z hz => ?_)
    rcases (mem_upair _ _ _).mp hd' with rfl | rfl
    · rcases (mem_upair _ _ _).mp hz with rfl | rfl <;> exact ha
    rcases (mem_upair _ _ _).mp hz with rfl | rfl
    · exact ha
    exact hb
  rw [change_fixed _ _ hx] at h
  exact .inl h

/-- Act on each coordinate of an ordered pair, leaving all other labels fixed. -/
def prod : Perm M :=
  ⟨p.change q, p.symm.change q.symm, p.undo_change q, p.symm.undo_change q.symm,
    p.change_definable q, p.symm.change_preimage q.symm, p.change_preimage q⟩

theorem prod_pair (a b : M.Domain) :
    (p.prod q).send (M.pair a b) = M.pair (p.send a) (q.send b) :=
  p.change_pair q a b

end Perm

end TopologyByExample.Forcing.MembershipModel
