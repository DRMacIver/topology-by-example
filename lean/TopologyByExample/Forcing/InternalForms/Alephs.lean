/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LindelofCones.Syntax

/-!
# Sentences about the first two uncountable cardinals and the sets of natural numbers

A property of `ω₂`, `ω₁`, the power set of `ω` and `ω` which is given by a formula, uniformly for
transitive classes, is expressed by a closed sentence. We also give formulas for triples, clubs,
finite subsets and infinite sets of numbers.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

namespace PureFormula

private def SuccAt (T : Set ZFSet.{u}) (k a : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal a ∧ ¬ HasInjectionIn T a k ∧ ∀ b ∈ a, HasInjectionIn T b k

private theorem succAt (k a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ SuccAt T (ρ k) (ρ a)) :=
  (isOrdinal a).toPureFormula.and ((hasInjectionIn a k).not.and
    (PureFormula.ball a (hasInjectionIn 0 (k + 1))))

private def Expanded (P : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (T : Set ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ p ∈ T, (∀ x ∈ T, x ∈ p ↔ x ⊆ w) ∧
    ∃ a ∈ T, SuccAt T w a ∧ ∃ b ∈ T, SuccAt T a b ∧ P T b a p w

/-- A property of `ω₂`, `ω₁`, the power set of `ω` and `ω` given by a formula is expressed by a
closed sentence. -/
theorem exists_sentence_aleph2
    {P : Set ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    (hP : PureFormula fun T ρ ↦ P T (ρ 0) (ρ 1) (ρ 2) (ρ 3)) : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (M : Set ZFSet.{0}) [TransitiveModel M], Satisfies M φ ↔
        P M (aleph2In M) (aleph1In M) (powersetIn M ZFSet.omega) ZFSet.omega := by
  have hE : PureFormula (fun T : Set ZFSet.{0} ↦ fun _ ↦ Expanded P T) :=
    .ex ((isOmega 0).toPureFormula.and (.ex
      ((PureFormula.all ((mem 0 1).iff (subset 0 2)).toPureFormula).and (.ex ((succAt 2 0).and
        (.ex ((succAt 1 0).and hP)))))))
  obtain ⟨φ, hφ⟩ := hE.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  refine (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded P M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans ?_
  have hw : ZFSet.omega.{0} ∈ M := omega_mem
  have ha : aleph1In M ∈ M := aleph1In_mem
  constructor
  · rintro ⟨_, _, rfl, p, hp, hpw, a, _, ⟨ho, hn, hm⟩, b, _, ⟨ho', hn', hm'⟩, h⟩
    obtain rfl : a = aleph1In M := eq_cardSuccIn_of_char hw ho hn hm
    obtain rfl : b = aleph2In M := eq_cardSuccIn_of_char ha ho' hn' hm'
    have : p = powersetIn M ZFSet.omega := by
      ext x
      rw [mem_powersetIn hw]
      exact ⟨fun hx ↦ ⟨trans hp hx, (hpw x (trans hp hx)).mp hx⟩,
        fun hx ↦ (hpw x hx.1).mpr hx.2⟩
    rwa [this] at h
  · intro h
    exact ⟨_, hw, rfl, _, powersetIn_mem hw, fun x hx ↦ by rw [mem_powersetIn hw, and_iff_right hx],
      _, ha, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
        fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, _, aleph2In_mem,
      ⟨isOrdinal_cardSuccIn ha, not_hasInjectionIn_cardSuccIn ha,
        fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn ha hb⟩, h⟩

/-- Being a finite subset is given by a formula. -/
theorem finitePart (s a w : ℕ) : PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦
    ρ s ⊆ ρ a ∧ ∃ n ∈ ρ w, HasInjectionIn T (ρ s) n) :=
  (subset s a).toPureFormula.and (PureFormula.bex w (hasInjectionIn (s + 1) 0))

end PureFormula

namespace PureDelta0

/-- Membership of a triple in a set is given by a formula with bounded quantifiers. -/
theorem tripleMem (a b c r : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦
    ZFSet.pair (ZFSet.pair (ρ a) (ρ b)) (ρ c) ∈ ρ r) := by
  refine (bex r (bex 0 (bex 0 ((isPair (a + 3) (b + 3) 0).and
    (isPair 0 (c + 3) 2))))).of_iff fun ρ ↦ ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨z, hz, t, -, x, -, h1, h2⟩
    have h1 : x = ZFSet.pair (ρ a) (ρ b) := h1
    have h2 : z = ZFSet.pair x (ρ c) := h2
    exact h1 ▸ h2 ▸ hz
  · exact ⟨_, h, {ZFSet.pair (ρ a) (ρ b)}, ZFSet.mem_pair.mpr (.inl rfl), _,
      ZFSet.mem_singleton.mpr rfl, rfl, rfl⟩

/-- Being a relation between two sets is given by a formula with bounded quantifiers. -/
theorem subsetProd (r a b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ρ r ⊆ ZFSet.prod (ρ a) (ρ b)) :=
  (ball r (bex (a + 1) (bex (b + 2) (isPair 1 0 2)))).of_iff fun _ ↦
    forall₂_congr fun _ _ ↦ ZFSet.mem_prod.symm

/-- The set `C` is a club in the ordinal `a`. -/
@[expose] def ClubAt (a C : ZFSet.{u}) : Prop :=
  C ⊆ a ∧ (∀ α ∈ a, ∃ β ∈ C, α ∈ β) ∧
    ∀ α ∈ a, α ≠ ∅ → (∀ β ∈ α, ∃ γ ∈ C, β ∈ γ ∧ γ ∈ α) → α ∈ C

/-- Being a club is given by a formula with bounded quantifiers. -/
theorem clubAt (a C : ℕ) : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ClubAt (ρ a) (ρ C)) :=
  (subset C a).and ((ball a (bex (C + 1) (mem 1 0))).and
    (ball a ((isEmpty 0).not.imp ((ball 0 (bex (C + 2) ((mem 1 0).and (mem 0 2)))).imp
      (mem 0 (C + 1))))))

end PureDelta0

end TopologyByExample.Forcing
