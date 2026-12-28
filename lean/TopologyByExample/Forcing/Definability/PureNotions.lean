/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.AlephOne

/-!
# Pure formulas for injections, values, clubs and sets of numbers

Formulas, uniform in all transitive classes, for the notions from which combinatorial principles
are built: injections, the least ordinal without an injection into a given set, values of functions,
triples, relations between two sets, clubs, finite subsets, and infinite and almost included sets of
natural numbers.

This file was written by Codex (OpenAI's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

/-- The set `s` is a finite subset of `a` in the sense of the class `T`: it injects into a natural
number. -/
@[expose] def FinitePartIn (T : Set ZFSet.{u}) (a s : ZFSet.{u}) : Prop :=
  s ⊆ a ∧ ∃ n ∈ ZFSet.omega, HasInjectionIn T s n

namespace PureFormula

/-- The existence of an injection is given by a formula. -/
theorem hasInjectionIn (a b : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  PureFormula.ex (PureDelta0.isInjection (a + 1) (b + 1) 0).toPureFormula

/-- The value of a function is given by a formula. -/
theorem isApply (f x v : ℕ) :
    PureFormula (fun _ : Set ZFSet.{u} ↦ fun ρ ↦ ρ v = apply (ρ f) (ρ x)) := by
  refine PureFormula.of_iff (P := fun T ρ ↦ ∀ z ∈ T, z ∈ ρ v ↔
    ∃ b ∈ T, ZFSet.pair (ρ x) b ∈ ρ f ∧ z ∈ b)
    (PureFormula.all ((PureDelta0.mem 0 (v + 1)).toPureFormula.iff
      (PureFormula.ex ((pair_mem (x + 2) 0 (f + 2)).and (PureDelta0.mem 1 0)).toPureFormula)))
    fun T hT ρ hρ ↦ ?_
  have hb {b : ZFSet.{u}} (h : ZFSet.pair (ρ x) b ∈ ρ f) : b ∈ T := by
    have h1 := hT (hρ f) h
    have h2 : ({ρ x, b} : ZFSet.{u}) ∈ T := hT h1 (ZFSet.mem_pair.mpr (.inr rfl))
    exact hT h2 (ZFSet.mem_pair.mpr (.inr rfl))
  have hm (z : ZFSet.{u}) : z ∈ apply (ρ f) (ρ x) ↔ ∃ b ∈ T, ZFSet.pair (ρ x) b ∈ ρ f ∧ z ∈ b := by
    rw [apply, ZFSet.mem_sUnion]
    constructor
    · rintro ⟨b, hb', hz⟩
      have h := (ZFSet.mem_sep.mp hb').2
      exact ⟨b, hb h, h, hz⟩
    · rintro ⟨b, -, h, hz⟩
      exact ⟨b, ZFSet.mem_sep.mpr ⟨mem_ran.mpr ⟨_, h⟩, h⟩, hz⟩
  constructor
  · intro h
    ext z
    rw [hm]
    exact ⟨fun hz ↦ (h z (hT (hρ v) hz)).mp hz, fun hz ↦ (h z (let ⟨_, hb, _, hz⟩ := hz
      hT hb hz)).mpr hz⟩
  · intro h z _
    rw [h, hm]

/-- `a` is the least ordinal which does not inject into `w` in `T`. -/
@[expose] def AlephAt (T : Set ZFSet.{u}) (w a : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal a ∧ ¬ HasInjectionIn T a w ∧ ∀ b ∈ a, HasInjectionIn T b w

/-- Being the least ordinal which does not inject into `w` is given by a formula. -/
theorem alephAt (w a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ AlephAt T (ρ w) (ρ a)) :=
  (isOrdinal a).toPureFormula.and ((hasInjectionIn a w).not.and
    (PureFormula.ball a (hasInjectionIn 0 (w + 1))))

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

/-- `b` is an unbounded subset of `w`. -/
@[expose] def InfiniteAt (w b : ZFSet.{u}) : Prop :=
  b ⊆ w ∧ ∀ k ∈ w, ∃ n ∈ b, k ∈ n

/-- Being an unbounded subset is given by a formula with bounded quantifiers. -/
theorem infinite_def (w b : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ InfiniteAt (ρ w) (ρ b)) :=
  (subset b w).and (ball w (bex (b + 1) (mem 1 0)))

/-- All members of `b` above some number belong to `a`. -/
@[expose] def AlmostAt (w b a : ZFSet.{u}) : Prop :=
  ∃ k ∈ w, ∀ n ∈ b, k ∈ n → n ∈ a

/-- Inclusion above some number is given by a formula with bounded quantifiers. -/
theorem almost_def (w b a : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ AlmostAt (ρ w) (ρ b) (ρ a)) :=
  bex w (ball (b + 1) ((mem 1 0).imp (mem 0 (a + 2))))

/-- To speak about the value of a function one can quantify over the pairs in its graph. -/
theorem value_iff {x y f i : ZFSet.{u}} (hf : ZFSet.IsFunc x y f) (hi : i ∈ x)
    (P : ZFSet.{u} → Prop) :
    (∀ v ∈ y, ZFSet.pair i v ∈ f → P v) ↔ P (apply f i) := by
  refine ⟨fun h ↦ h _ (apply_mem_codomain hf hi) ?_, fun h v _ hv ↦ ?_⟩
  · exact pair_apply_mem (isFunction_of_isFunc hf) ((dom_eq_of_isFunc hf).symm ▸ hi)
  exact (apply_eq_of_mem (isFunction_of_isFunc hf) hv) ▸ h

end PureDelta0

end TopologyByExample.Forcing
