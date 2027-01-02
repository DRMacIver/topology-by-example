/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.Fragments

/-!
# Ordered pairs in a membership structure

Pairing suffices to choose an operation forming unordered pairs and
prove injectivity of the associated Kuratowski pairing operation.
Extensionality identifies the result of the operation with the unique
object satisfying its defining formula.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MembershipModel

open ZFFormula

variable {M : MembershipModel.{u}}

variable [M.Has .pairing]

/-- An unordered pair. -/
def upair (M : MembershipModel.{u}) [M.Has .pairing] (x y : M.Domain) : M.Domain :=
  Classical.choose (profile_pairing.mp Has.holds x y)

theorem mem_upair (x y z : M.Domain) : M.mem z (upair M x y) ↔ z = x ∨ z = y :=
  Classical.choose_spec (profile_pairing.mp Has.holds x y) z

/-- The singleton operation. -/
def single (M : MembershipModel.{u}) [M.Has .pairing] (x : M.Domain) : M.Domain :=
  upair M x x

theorem mem_single (x z : M.Domain) : M.mem z (single M x) ↔ z = x :=
  (mem_upair x x z).trans ⟨fun h => h.elim id id, Or.inl⟩

/-- The Kuratowski ordered pair. -/
def pair (M : MembershipModel.{u}) [M.Has .pairing] (x y : M.Domain) : M.Domain :=
  upair M (upair M x x) (upair M x y)

theorem pair_injective {x y x' y' : M.Domain} (h : pair M x y = pair M x' y') :
    x = x' ∧ y = y' := by
  have both {a b c d : M.Domain} (he : upair M a b = upair M c d) :
      (a = c ∨ a = d) ∧ (b = c ∨ b = d) :=
    ⟨(mem_upair _ _ _).mp (he ▸ (mem_upair a b a).mpr (.inl rfl)),
      (mem_upair _ _ _).mp (he ▸ (mem_upair a b b).mpr (.inr rfl))⟩
  have hx : x' = x := by
    rcases (both h).1 with ht | ht <;> exact (both ht.symm).1.elim id id
  subst x'
  refine ⟨rfl, ?_⟩
  have hy : y = x ∨ y = y' := by
    rcases (both h).2 with ht | ht
    · exact .inl ((both ht).2.elim id id)
    · exact (both ht).2
  rcases hy with rfl | he
  · rcases (both h.symm).2 with ht | ht <;> exact ((both ht).2.elim id id).symm
  · exact he

variable [M.Has .extensionality]

theorem eval_upair (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (isUPair i j k) ρ ↔ ρ k = upair M (ρ i) (ρ j) := by
  simp only [isUPair, eval_and, eval_mem, eval_ball, eval_or, eval_eq, cons_zero, cons_succ]
  constructor
  · rintro ⟨⟨hi, hj⟩, h⟩
    refine ext fun x => ?_
    rw [mem_upair]
    exact ⟨h x, fun hx => hx.elim (fun e => e.symm ▸ hi) (fun e => e.symm ▸ hj)⟩
  · intro h
    rw [h]
    exact ⟨⟨(mem_upair _ _ _).mpr (.inl rfl), (mem_upair _ _ _).mpr (.inr rfl)⟩,
      fun x => (mem_upair _ _ x).mp⟩

theorem eval_pair (i j k : Nat) (ρ : Nat → M.Domain) :
    M.eval (isPair i j k) ρ ↔ ρ k = pair M (ρ i) (ρ j) := by
  simp only [isPair, isSingleton, eval_and, eval_bex, eval_ball, eval_or, eval_upair,
    cons_zero, cons_succ]
  constructor
  · rintro ⟨⟨x, hx, rfl⟩, ⟨y, hy, rfl⟩, h⟩
    refine ext fun z => ?_
    rw [pair, mem_upair]
    exact ⟨h z, fun hz => hz.elim (fun e => e.symm ▸ hx) (fun e => e.symm ▸ hy)⟩
  · intro h
    rw [h, pair]
    exact ⟨⟨_, (mem_upair _ _ _).mpr (.inl rfl), rfl⟩,
      ⟨_, (mem_upair _ _ _).mpr (.inr rfl), rfl⟩, fun z => (mem_upair _ _ z).mp⟩

theorem Form.pair {X : Type u} {Γ : M.Context X} {f g p : X → M.Domain}
    (hf : M.Slot Γ f) (hg : M.Slot Γ g) (hp : M.Slot Γ p) :
    M.Form Γ (fun x => p x = M.pair (f x) (g x)) := by
  let ρ := fun x => cons (f x) (cons (g x) (fun _ => p x))
  exact (Form.of_eval (Γ := Γ) (isPair 0 1 2) ρ
    (fun | 0 => hf | 1 => hg | _ + 2 => hp)).congr (fun x => eval_pair 0 1 2 (ρ x))

theorem RelDef.edge (g : M.Domain) : M.RelDef (fun x y => M.mem (M.pair x y) g) := by
  unfold RelDef
  have h : M.Form (.two M) fun p => ∃ q, M.mem q g ∧ q = M.pair p.1 p.2 := by
    apply Form.ex
    exact (Form.mem .last (.param g)).and (Form.pair (.prev .fst) (.prev .snd) .last)
  exact h.congr fun p => ⟨fun ⟨_, hq, rfl⟩ => hq, fun hq => ⟨_, hq, rfl⟩⟩

end TopologyByExample.Forcing.MembershipModel
