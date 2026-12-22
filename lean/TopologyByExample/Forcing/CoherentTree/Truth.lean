/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Layer007
public import TopologyByExample.Forcing.Layer015
import TopologyByExample.Forcing.Sacks.Luzin

/-!
# The truth lemma for predicates given by a formula

A first order property of finitely many sets which holds in a generic extension is forced: some
condition of the filter ensures it in every generic extension whose filter contains the condition.
Countability is such a property.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

variable {P : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop}

/-- Existence of an injection between two sets is given by a formula. -/
theorem PureFormula.hasInjectionIn (a b : ℕ) :
    PureFormula (fun T (ρ : ℕ → ZFSet.{u}) ↦ HasInjectionIn T (ρ a) (ρ b)) :=
  (pureDelta0_isInjection (a + 1) (b + 1) 0).toPureFormula.ex.of_iff fun _ _ _ _ ↦ Iff.rfl

/-- **Truth lemma.** A property given by a formula which holds in a generic extension holds in all
extensions by generic filters containing some fixed condition of the filter. -/
theorem PureFormula.exists_forcing (hP : PureFormula P) (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric poset G)
    {ρ : ℕ → ZFSet.{u}} (hρ : ∀ i, ρ i ∈ M.carrier) (hn : ∀ i, IsName poset.P (ρ i))
    (h : P (M.extend poset hG).carrier (val G ∘ ρ)) :
    ∃ p ∈ G, ∀ H (hH : IsGeneric poset H), p ∈ H → P (M.extend poset hH).carrier (val H ∘ ρ) := by
  obtain ⟨φ, hφ⟩ := hP.exists_formula
  have hr (H) (hH : IsGeneric poset H) : Realize (M.extend poset hH).carrier φ (val H ∘ ρ) ↔
      P (M.extend poset hH).carrier (val H ∘ ρ) :=
    hφ _ (M.extend poset hH).model.trans _ fun i ↦ ⟨ρ i, hρ i, hn i, rfl⟩
  obtain ⟨p, hp, hpf⟩ := (truth_lemma hG φ hρ hn).mp ((hr G hG).mpr h)
  exact ⟨p, hp, fun H hH hpH ↦ (hr H hH).mp ((truth_lemma hH φ hρ hn).mpr ⟨p, hpH, hpf⟩)⟩

end TopologyByExample.Forcing
