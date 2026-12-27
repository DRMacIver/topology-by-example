/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.CountablePowers
public import TopologyByExample.Forcing.Poset.CompleteEmbedding
public import TopologyByExample.Forcing.Proper.AlephOne
public import TopologyByExample.Forcing.Proper.AtomicFormulas
public import TopologyByExample.Forcing.Proper.AxiomA
public import TopologyByExample.Forcing.Proper.CheckNames
public import TopologyByExample.Forcing.Proper.Closed
public import TopologyByExample.Forcing.Proper.Decisions
public import TopologyByExample.Forcing.Proper.Definition

/-!
# The `κ`-chain condition

A poset has the `κ`-chain condition in a model if each of its antichains there is smaller than
`κ`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

section ChainConditions

/-- A forcing poset `poset` in `M` has the `κ`-chain condition (`κ`-cc) if every antichain `A ∈ M`
of `poset` has size `< κ` inside `M` (`∃ μ ∈ κ, HasInjectionIn M A μ`). -/
def HasKappaCC (M : Set ZFSet.{u}) [TransitiveModel M] (poset : ForcingPoset M)
    (κ : ZFSet.{u}) : Prop :=
  ∀ A ∈ M, poset.IsAntichain A → ∃ μ ∈ κ, HasInjectionIn M A μ

/-- For `κ = ℵ₂^M`, `HasKappaCC M poset (aleph2In M)` is equivalent to every antichain `A ∈ M`
having size `≤ ℵ₁^M` (`HasInjectionIn M A (aleph1In M)`). -/
theorem hasKappaCC_aleph2In_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) :
    HasKappaCC M poset (aleph2In M) ↔
      ∀ A ∈ M, poset.IsAntichain A → HasInjectionIn M A (aleph1In M) := by
  constructor
  · intro hcc A hAM hAnti
    obtain ⟨μ, hμ2, hAμ⟩ := hcc A hAM hAnti
    exact hasInjectionIn_trans hAM (TransitiveModel.trans aleph2In_mem hμ2) aleph1In_mem hAμ
      (hasInjectionIn_of_mem_cardSuccIn aleph1In_mem hμ2)
  · intro hcc A hAM hAnti
    exact ⟨aleph1In M, aleph1In_mem_aleph2In, hcc A hAM hAnti⟩

/-- `wfRecGraph step domSet` is a function with domain `domSet` and `apply = wfRec step`. -/
theorem wfRecGraph_props (step : ZFSet.{u} → ZFSet.{u} → ZFSet.{u}) (domSet : ZFSet.{u}) :
    IsFunction (wfRecGraph step domSet) ∧ dom (wfRecGraph step domSet) = domSet ∧
      ∀ x ∈ domSet, apply (wfRecGraph step domSet) x = wfRec step x := by
  have hFn : IsFunction (wfRecGraph step domSet) := by
    refine ⟨fun p hp => ?_, fun x y₁ y₂ h1 h2 => ?_⟩
    · obtain ⟨a, _, rfl⟩ := mem_wfRecGraph.mp hp; exact ⟨a, wfRec step a, rfl⟩
    · obtain ⟨a₁, _, hE1⟩ := mem_wfRecGraph.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE1
      obtain ⟨a₂, _, hE2⟩ := mem_wfRecGraph.mp h2; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE2; rfl
  have hDom : dom (wfRecGraph step domSet) = domSet := ZFSet.ext fun x => by
    rw [mem_dom]; constructor
    · rintro ⟨y, hy⟩; obtain ⟨a, ha, hE⟩ := mem_wfRecGraph.mp hy
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hE; exact ha
    · intro hx; exact ⟨wfRec step x, mem_wfRecGraph.mpr ⟨x, hx, rfl⟩⟩
  refine ⟨hFn, hDom, fun x hx => apply_eq_of_mem hFn (mem_wfRecGraph.mpr ⟨x, hx, rfl⟩)⟩

/-- If a cardinal `κ` of `M` does not inject into `A ∈ M`, then `A` injects into a member of `κ`.
This is the contrapositive. -/
theorem hasInjectionIn_of_not_exists_lt_card {M : Set ZFSet.{u}} [TransitiveModel M]
    {κ A : ZFSet.{u}} (hκM : κ ∈ M) (hκCard : IsCardinalIn M κ) (hAM : A ∈ M)
    (hNo : ¬ ∃ μ ∈ κ, HasInjectionIn M A μ) : HasInjectionIn M κ A :=
  by_contra fun h ↦ hNo (exists_mem_hasInjectionIn_of_not_hasInjectionIn hκM hκCard.1 hAM h)

end ChainConditions

end TopologyByExample.Forcing
