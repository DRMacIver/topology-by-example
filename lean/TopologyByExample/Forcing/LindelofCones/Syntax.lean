/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Layer009

/-!
# Sentences about the first uncountable ordinal

A property of `ω₁` and `ω` which is given by a formula, uniformly for transitive classes, is
expressed by a closed sentence: bind `ω` and `ω₁` by their characterisations. We also show that the
existence of injections and the values of functions are given by formulas.

The proofs are adapted from `TopologyByExample.Forcing.Bridge.AgreementInSyntax`, written by Codex
(OpenAI's AI model).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel PureDelta0

/-- Injections are given by a formula with bounded quantifiers. -/
theorem PureDelta0.isInjection (a b f : ℕ) :
    PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ IsInjection (ρ a) (ρ b) (ρ f)) :=
  (isFunc a b f).and (ball a (ball (a + 1) (ball (b + 2)
    ((pair_mem 2 0 (f + 3)).imp ((pair_mem 1 0 (f + 3)).imp (eq 2 1))))))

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

private def AlephAt (T : Set ZFSet.{u}) (w a : ZFSet.{u}) : Prop :=
  ZFSet.IsOrdinal a ∧ ¬ HasInjectionIn T a w ∧ ∀ b ∈ a, HasInjectionIn T b w

private theorem alephAt (w a : ℕ) :
    PureFormula (fun T : Set ZFSet.{u} ↦ fun ρ ↦ AlephAt T (ρ w) (ρ a)) :=
  (isOrdinal a).toPureFormula.and ((hasInjectionIn a w).not.and
    (PureFormula.ball a (hasInjectionIn 0 (w + 1))))

private def Expanded (P : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop) (T : Set ZFSet.{u}) :
    Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ a ∈ T, AlephAt T w a ∧ P T a w

/-- A property of `ω₁` and `ω` given by a formula is expressed by a closed sentence. -/
theorem exists_sentence_aleph1 {P : Set ZFSet.{0} → ZFSet.{0} → ZFSet.{0} → Prop}
    (hP : PureFormula fun T ρ ↦ P T (ρ 0) (ρ 1)) : ∃ φ : ZFFormula, φ.IsSentence ∧
      ∀ (M : Set ZFSet.{0}) [TransitiveModel M],
        Satisfies M φ ↔ P M (aleph1In M) ZFSet.omega := by
  have hE : PureFormula (fun T : Set ZFSet.{0} ↦ fun _ ↦ Expanded P T) :=
    PureFormula.ex ((isOmega 0).toPureFormula.and (PureFormula.ex ((alephAt 1 0).and
      (hP.reindex fun | 0 => 0 | n + 1 => n + 1))))
  obtain ⟨φ, hφ⟩ := hE.exists_formula
  refine ⟨_, isSentence_closeAll φ, fun M _ ↦ ?_⟩
  refine (realize_closeAll (nonempty (M := M)) φ.freeBound φ (Expanded P M)
    (hφ M trans) (fun _ ↦ ∅) (fun _ ↦ empty_mem M)).trans ?_
  have hw : ZFSet.omega.{0} ∈ M := omega_mem
  constructor
  · rintro ⟨_, _, rfl, a, _, ⟨ha, hn, hm⟩, h⟩
    rwa [eq_cardSuccIn_of_char hw ha hn hm] at h
  · intro h
    exact ⟨_, hw, rfl, _, aleph1In_mem, ⟨isOrdinal_cardSuccIn hw, not_hasInjectionIn_cardSuccIn hw,
      fun _ hb ↦ hasInjectionIn_of_mem_cardSuccIn hw hb⟩, h⟩

end PureFormula

end TopologyByExample.Forcing
