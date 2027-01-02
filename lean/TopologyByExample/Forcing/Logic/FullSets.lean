/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Full
public import TopologyByExample.Forcing.Logic.Pairs

/-!
# Elementary constructions in full structures

Pairing and successor use small families, with no recursion on membership.
In particular they work when a set is its own singleton. The choice-function
construction uses choice in the metatheory and external closure under ranges.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel.Full

open ZFFormula

variable {M : MembershipModel.{u + 1}} [Full M]

/-- The empty object. -/
def empty (M : MembershipModel.{u + 1}) [Full M] : M.Domain :=
  range M (fun i : PEmpty.{u + 1} => i.elim)

theorem not_mem_empty (x : M.Domain) : ¬ M.mem x (empty M) :=
  fun h => let ⟨i, _⟩ := (mem_range _ _).mp h
    i.elim

instance has_extensionality : M.Has .extensionality :=
  ⟨profile_extensionality.mpr Full.ext⟩

instance has_pairing : M.Has .pairing where
  holds := by
    apply profile_pairing.mpr
    intro x y
    refine ⟨range M (fun i : ULift.{u} Bool => if i.down then x else y), fun z => ?_⟩
    rw [mem_range]
    constructor
    · rintro ⟨⟨i⟩, rfl⟩
      cases i
      · exact .inr rfl
      · exact .inl rfl
    · rintro (rfl | rfl)
      · exact ⟨⟨true⟩, rfl⟩
      · exact ⟨⟨false⟩, rfl⟩

/-- The successor operation, with no restriction on its argument. -/
def succ (M : MembershipModel.{u + 1}) [Full M] (a : M.Domain) : M.Domain :=
  range M (fun i : Option (list M a).Index => i.elim a (list M a).elem)

theorem mem_succ (a z : M.Domain) : M.mem z (succ M a) ↔ z = a ∨ M.mem z a := by
  rw [succ, mem_range]
  constructor
  · rintro ⟨(_ | i), rfl⟩
    · exact .inl rfl
    · exact .inr (elem_mem a i)
  · rintro (rfl | h)
    · exact ⟨none, rfl⟩
    obtain ⟨i, rfl⟩ := ((list M a).spec z).mp h
    exact ⟨some i, rfl⟩

/-- Every set of nonempty sets admits a choice function in a full universe. -/
theorem choice (M : MembershipModel.{u + 1}) [Full M] : M.Holds choiceFunctions := by
  intro ρ
  rw [choiceFunctions, eval_all]
  intro a
  rw [eval_imp, eval_ball]
  intro h
  have hs : ∀ x, ∃ y, M.mem x a → M.mem y x := by
    intro x
    by_cases hx : M.mem x a
    · obtain ⟨y, hy⟩ := h x hx
      exact ⟨y, fun _ => hy⟩
    · exact ⟨x, fun h => (hx h).elim⟩
  let f x := Classical.choose (hs x)
  have hf x (hx : M.mem x a) : M.mem (f x) x := Classical.choose_spec (hs x) hx
  obtain ⟨g, hg⟩ := image_exists a fun x => pair M x (f x)
  obtain ⟨b, hb⟩ := image_exists a f
  refine ⟨g, b, ?_, ?_⟩
  · simp only [isFunc, eval_and, eval_ball, eval_bex, eval_pair, eval_imp, eval_eq,
      cons_zero, cons_succ]
    constructor
    · intro p hp
      obtain ⟨x, hx, rfl⟩ := (hg p).mp hp
      exact ⟨x, hx, _, (hb _).mpr ⟨_, hx, rfl⟩, rfl⟩
    · intro x hx
      refine ⟨f x, (hb _).mpr ⟨_, hx, rfl⟩, ⟨_, (hg _).mpr ⟨_, hx, rfl⟩, rfl⟩, ?_⟩
      rintro z _ ⟨p, hp, rfl⟩
      obtain ⟨x', _, he⟩ := (hg _).mp hp
      obtain ⟨rfl, rfl⟩ := pair_injective he
      rfl
  · simp only [eval_ball, eval_bex, eval_pair, cons_zero, cons_succ]
    exact fun x hx => ⟨_, hf x hx, _, (hg _).mpr ⟨_, hx, rfl⟩, rfl⟩

end TopologyByExample.Forcing.MembershipModel.Full
