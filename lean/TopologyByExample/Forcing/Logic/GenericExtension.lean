/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Logic.ForcingFilter
public import TopologyByExample.Forcing.Logic.ForcingSoundness

/-!
# The quotient of names and the truth lemma

A filter gives an equivalence relation on the admitted names and
a genuine membership structure on the quotient. For generic filters
the truth lemma identifies the complete first-order theory of this
structure. No well-foundedness or collapse is involved.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u v

namespace TopologyByExample.Forcing

open ZFFormula

open MembershipModel

namespace NameModel

variable {P : ForcingOrder.{u}} {S : NameModel.{u,v} P}
  {p q r : P.Condition} {φ ψ : ZFFormula} {ρ σ : Nat → S.Name}
  {F : P.Filter}

/-- Names identified by equality at a condition in the filter. -/
def equality (S : NameModel P) (F : P.Filter) : Setoid S.Name where
  r x y := F.Meets (fun p => S.eq p x y)
  iseqv := {
    refl := by
      intro x
      obtain ⟨p, hp⟩ := F.nonempty
      exact ⟨p, hp, S.eq_refl p x⟩
    symm := fun ⟨p, hp, he⟩ => ⟨p, hp, S.eq_symm he⟩
    trans := by
      rintro x y z ⟨p, hp, he⟩ ⟨q, hq, hf⟩
      obtain ⟨r, hr, hrp, hrq⟩ := F.directed hp hq
      exact ⟨r, hr, S.eq_trans ((S.regular_eq x y).mono he hrp)
        ((S.regular_eq y z).mono hf hrq)⟩
  }

/-- Membership at some condition in the filter. -/
def belongs (S : NameModel P) (F : P.Filter) (x y : S.Name) : Prop :=
  F.Meets (fun p => S.mem p x y)

theorem belongs.transport {x x' y y' : S.Name} (h : S.belongs F x y)
    (hx : (S.equality F).r x x') (hy : (S.equality F).r y y') :
    S.belongs F x' y' := by
  obtain ⟨p, hp, hmem⟩ := h
  obtain ⟨q, hq, h₁⟩ := hx
  obtain ⟨r, hr, h₂⟩ := hy
  obtain ⟨s, hs, hsq, hsr⟩ := F.directed hq hr
  obtain ⟨t, ht, htp, hts⟩ := F.directed hp hs
  exact ⟨t, ht, S.subst_mem ((S.regular_eq x x').mono h₁ (P.trans hts hsq))
    ((S.regular_eq y y').mono h₂ (P.trans hts hsr)) ((S.regular_mem x y).mono hmem htp)⟩

/-- The first-order structure of names modulo the filter. -/
def extension (S : NameModel P) (F : P.Filter) : MembershipModel.{v} where
  Domain := Quotient (S.equality F)
  mem := Quotient.lift₂ (S.belongs F) fun _ _ _ _ hx hy => propext
    ⟨fun h => h.transport hx hy, fun h => h.transport ((S.equality F).iseqv.symm hx)
      ((S.equality F).iseqv.symm hy)⟩
  nonempty := S.nonempty.elim fun x => ⟨Quotient.mk (S.equality F) x⟩

/-- Value of a name in the quotient. -/
def value (S : NameModel P) (F : P.Filter) (x : S.Name) : (S.extension F).Domain :=
  Quotient.mk (S.equality F) x

theorem named (x : (S.extension F).Domain) : ∃ a, S.value F a = x :=
  Quotient.exists_rep x

theorem value_eq (x y : S.Name) : S.value F x = S.value F y ↔ (S.equality F).r x y :=
  ⟨Quotient.exact, @Quotient.sound S.Name (S.equality F) x y⟩

theorem value_mem (x y : S.Name) :
    (S.extension F).mem (S.value F x) (S.value F y) ↔ S.belongs F x y := Iff.rfl

/-- The forcing theorem for arbitrary open formulas. -/
theorem Generic.truth (h : S.Generic F) (φ : ZFFormula) (ρ : Nat → S.Name) :
    (S.extension F).eval φ (S.value F ∘ ρ) ↔ S.InFilter F φ ρ := by
  induction φ generalizing ρ with
  | mem i j => exact value_mem _ _
  | eq i j => exact value_eq _ _
  | not φ ih => exact (not_congr (ih ρ)).trans h.inFilter_not.symm
  | and φ ψ ih ik => exact (and_congr (ih ρ) (ik ρ)).trans inFilter_and.symm
  | ex φ ih =>
    rw [eval_ex, h.inFilter_ex]
    have e (x : S.Name) : cons (S.value F x) (S.value F ∘ ρ) = S.value F ∘ cons x ρ := by
      funext i
      cases i <;> rfl
    constructor
    · rintro ⟨x, hx⟩
      obtain ⟨a, rfl⟩ := named x
      rw [e] at hx
      exact ⟨a, (ih _).mp hx⟩
    rintro ⟨a, ha⟩
    exact ⟨_, (e a).symm ▸ (ih (cons a ρ)).mpr ha⟩

theorem Generic.sentence (h : S.Generic F) (hφ : φ.IsSentence) :
    (S.extension F).Holds φ ↔ F.Meets (fun p => S.Forces p φ) := by
  obtain ⟨x⟩ := S.nonempty
  rw [(S.extension F).holds_iff hφ (S.value F ∘ (fun _ => x)), h.truth]
  exact exists_congr fun _ => and_congr_right fun _ => (forces_iff hφ _).symm

theorem Forces.in_extension (h : S.Forces p φ) (hg : S.Generic F) (hp : F.contains p) :
    (S.extension F).Holds φ := by
  intro σ
  let ρ := fun i => Classical.choose (named (σ i))
  have e : σ = S.value F ∘ ρ := funext fun i => (Classical.choose_spec (named (σ i))).symm
  rw [e]
  exact (hg.truth φ ρ).mpr ⟨p, hp, h ρ⟩

theorem ForcesTheory.in_extension {T : ZFFormula → Prop} (h : S.ForcesTheory p T)
    (hg : S.Generic F) (hp : F.contains p) : (S.extension F).Models T :=
  fun _ ha => (h _ ha).in_extension hg hp

end NameModel

end TopologyByExample.Forcing
