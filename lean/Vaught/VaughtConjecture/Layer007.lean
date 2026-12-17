/-
Copyright (c) 2026 Cameron Freer, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Cameron Freer, Deklan Webster
-/
module

public import Mathlib.Logic.Function.Defs

/-!
# `VaughtConjecture.Layer007`

DAG-level consolidated bundle of 1 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: VaughtConjecture.CapCompatibleExtension
section _Consolidated_001

/-! # Simultaneous compatibility of unique extensions

An injective restriction commuting with a family of operations reflects compatibility with
each operation. Surjectivity supplies one extension before any operation or ambient is chosen.
The types may be lawful-section spaces; closure under permitted operations then belongs in the
operations' types. No order, idempotence, or existence from uniqueness is assumed.

Adapted from the Ackerman–Freer–Knight formalization by Cameron Freer.
This port was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

namespace VaughtConjecture.CapCompatibleExtension

variable {X Y Γ : Type*} (restrict : X → Y)
  (capX : Γ → X → X) (capY : Γ → Y → Y)

/-- Any extension preserves all compatible caps against all ambients. -/
theorem preserves_all (hinj : Function.Injective restrict)
    (hcomm : ∀ γ x, restrict (capX γ x) = capY γ (restrict x))
    {p : Y} {z : X} (hz : restrict z = p) :
    ∀ γ q, capY γ p = capY γ (restrict q) → capX γ z = capX γ q := by
  intro γ q hq
  apply hinj
  rw [hcomm, hcomm, hz]
  exact hq

/-- Choose the extension once, independently of both the cap and the ambient. -/
theorem exists_extension (hr : Function.Bijective restrict)
    (hcomm : ∀ γ x, restrict (capX γ x) = capY γ (restrict x)) (p : Y) :
    ∃ z : X, restrict z = p ∧
      ∀ γ q, capY γ p = capY γ (restrict q) → capX γ z = capX γ q := by
  obtain ⟨z, hz⟩ := hr.2 p
  exact ⟨z, hz, preserves_all restrict capX capY hr.1 hcomm hz⟩

end VaughtConjecture.CapCompatibleExtension

end

end _Consolidated_001
