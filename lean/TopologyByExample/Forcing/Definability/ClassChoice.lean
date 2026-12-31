/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FormulaMeta.Substitution

/-!
# Definable choice with unbounded inputs and outputs

In a ground model with definable choice one can choose two witnesses depending on three
parameters, for instance two names depending on a stage and a forcing order. The resulting
terms are total even on inputs for which no witnesses exist.

The definition of `HasDefinableChoice` was written by Claude (Anthropic's AI model).
The selection lemmas were written by Codex (OpenAI's AI model), both working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Each total definable relation on the model `V` contains a definable function. -/
@[expose] def HasDefinableChoice (V : Set ZFSet.{u}) : Prop :=
  ∀ Φ : ZFSet.{u} → ZFSet.{u} → Prop, Definable2 V Φ → (∀ p ∈ V, ∃ x ∈ V, Φ p x) →
    ∃ f : ZFSet.{u} → ZFSet.{u}, (∀ p ∈ V, f p ∈ V ∧ Φ p (f p)) ∧ Definable2 V fun p x ↦ x = f p

namespace HasDefinableChoice

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Select a witness for a definable relation with three parameters wherever one exists. -/
theorem select₃ (h : HasDefinableChoice V)
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hR : DefinablePred V fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3)) :
    ∃ f : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u},
      (DefTerm V fun ρ ↦ f (ρ 0) (ρ 1) (ρ 2)) ∧
      ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, (∃ x ∈ V, R a b c x) → R a b c (f a b c) := by
  let S (p x : ZFSet.{u}) := ∃ a ∈ V, ∃ b ∈ V, ∃ c ∈ V,
    p = ZFSet.pair a (ZFSet.pair b c) ∧ R a b c x
  have hs : Definable2 V S := by
    unfold S
    zfdef
    exact hR.reindex fun | 0 => 2 | 1 => 1 | 2 => 0 | _ => 4
  obtain ⟨f, hf, hd⟩ := h (fun p x ↦ (∃ y ∈ V, S p y) → S p x) (by zfdef [hs]) fun p _ ↦ by
    by_cases hp : ∃ y ∈ V, S p y
    · obtain ⟨y, hy, hy'⟩ := hp
      exact ⟨y, hy, fun _ ↦ hy'⟩
    · exact ⟨∅, empty_mem V, fun h ↦ (hp h).elim⟩
  refine ⟨fun a b c ↦ f (ZFSet.pair a (ZFSet.pair b c)), ?_, fun a ha b hb c hc h ↦ ?_⟩
  · exact .app1 (hd.reindex (fun | 0 => 1 | _ => 0)) (fun p hp ↦ (hf p hp).1)
      (.pair (.var 0) (.pair (.var 1) (.var 2)))
  obtain ⟨x, hx, h⟩ := h
  obtain ⟨_, _, _, _, _, _, he, h'⟩ := (hf _ (pair_mem ha (pair_mem hb hc))).2
    ⟨x, hx, a, ha, b, hb, c, hc, rfl, h⟩
  obtain ⟨rfl, he₂⟩ := ZFSet.pair_inj.mp he
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
  exact h'

/-- Choose two definable terms together, allowing the witnesses to depend on one another. -/
theorem selectPair (h : HasDefinableChoice V)
    (R : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop)
    (hR : DefinablePred V fun ρ ↦ R (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4)) :
    ∃ f g : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u},
      (DefTerm V fun ρ ↦ f (ρ 0) (ρ 1) (ρ 2)) ∧ (DefTerm V fun ρ ↦ g (ρ 0) (ρ 1) (ρ 2)) ∧
      ∀ a ∈ V, ∀ b ∈ V, ∀ c ∈ V, (∃ x ∈ V, ∃ y ∈ V, R a b c x y) → R a b c (f a b c) (g a b c) := by
  obtain ⟨f, hf, h₁⟩ := h.select₃ (fun a b c x ↦ ∃ y ∈ V, R a b c x y)
    (DefinablePred.ex' (hR.reindex (fun | 4 => 0 | i => i + 1)))
  obtain ⟨g, hg, h₂⟩ := h.select₃ (fun a b c y ↦ R a b c (f a b c) y)
    (hR.substitute (.cons (.var 0) (.cons (.var 1) (.cons (.var 2) (.cons hf (.last (.var 3)))))))
  exact ⟨f, g, hf, hg, fun a ha b hb c hc h ↦ h₂ a ha b hb c hc (h₁ a ha b hb c hc h)⟩

end HasDefinableChoice

end TopologyByExample.Forcing
