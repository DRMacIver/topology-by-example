/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Lift
public import TopologyByExample.Forcing.Boolean.Inclusion

/-!
# Lifting inclusion and extension orders

When passing to a larger model, equality of the two carriers suffices
to identify orders built from the same inclusion convention and top.
The definability proofs may be completely different.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset

open TransitiveModel


variable {V W : Set ZFSet.{u}} [TransitiveModel V] [TransitiveModel W] {A B o : ZFSet.{u}}
  {ha : A ∈ V} {hb : B ∈ W}

/-- No new conditions means the extension order is unchanged. -/
theorem ofExtension_eq_lift {h₁ : ∅ ∈ A} {h₂ : ∅ ∈ B} (h : V ⊆ W) (e : B = A) :
    ofExtension hb h₂ = (ofExtension ha h₁).lift h := by
  subst B
  rfl

/-- Inclusion below the same largest element is absolute on the same carrier. -/
theorem ofInclusion_eq_lift {h₁ : o ∈ A} {h₂ : o ∈ B}
    {hA : ∀ ⦃p⦄, p ∈ A → p ⊆ o} {hB : ∀ ⦃p⦄, p ∈ B → p ⊆ o}
    (h : V ⊆ W) (e : B = A) :
    ofInclusion hb h₂ hB = (ofInclusion ha h₁ hA).lift h := by
  subst B
  rfl

end TopologyByExample.Forcing.ForcingPoset
