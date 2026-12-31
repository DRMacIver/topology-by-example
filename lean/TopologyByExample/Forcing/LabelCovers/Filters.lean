/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LabelCovers.Criteria
public import TopologyByExample.Forcing.Preservation.CCC

/-!
# A filter axiom for orders preserving the label tests

A family of dense sets indexed by the countable ordinals can be met by
a filter on a small ccc order, provided it preserves all the label tests.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.LabelCovers

open TransitiveModel

/-- The filter axiom restricted to orders preserving the label tests. -/
def Filters (V : Set ZFSet.{u}) [TransitiveModel V] (B H : ZFSet.{u}) : Prop :=
  ∀ Q : ForcingPoset V, HasInjectionIn V Q.P (aleph1In V) → HasCCC V Q → Keeps Q B H →
    ∀ Δ ∈ V, (∀ j ∈ aleph1In V, ∀ p ∈ Q.P, ∃ q, Q.Le q p ∧ ZFSet.pair j q ∈ Δ) →
      ∃ F ∈ V, F ⊆ Q.P ∧ Q.one ∈ F ∧
        (∀ p ∈ F, ∀ q ∈ Q.P, Q.Le p q → q ∈ F) ∧
        (∀ p ∈ F, ∀ q ∈ F, ∃ r ∈ F, Q.Le r p ∧ Q.Le r q) ∧
        ∀ j ∈ aleph1In V, ∃ q ∈ F, ZFSet.pair j q ∈ Δ

end TopologyByExample.Forcing.LabelCovers
