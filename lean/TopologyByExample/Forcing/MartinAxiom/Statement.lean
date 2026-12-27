/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.Hessenberg
public import TopologyByExample.Forcing.Cardinals.OrdinalCollapse
public import TopologyByExample.Forcing.Cohen.Poset
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# Martin's axiom inside a model

Martin's axiom for `ℵ₁` dense sets, stated in a transitive model.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- Martin's Axiom at `ℵ₁` inside `M`: for every ccc forcing poset `poset` in `M` with
`|poset.P| ≤ ℵ₁^M` and every family `𝒟 ∈ M` of `≤ ℵ₁^M`-many dense subsets of `poset`, there
exists a filter `H ∈ M` on `poset` meeting every `D ∈ 𝒟`. -/
def MartinAxiomAleph1In (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), HasCCC M poset → HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

end TopologyByExample.Forcing
