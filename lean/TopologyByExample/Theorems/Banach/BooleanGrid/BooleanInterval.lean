/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Transvections.IntervalPowers

/-!
# Increasing interval homeomorphisms and groups of exponent two

A nonidentity increasing interval compression cannot be its own inverse.
This rules out even abstract embeddings into a Boolean group.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped unitInterval

namespace TopologyByExample.Banach

/-- The group of increasing homeomorphisms of the unit interval admits
no injective homomorphism into any group of exponent two. -/
theorem not_injective_interval_of_exponent_two {H G : Type*} [Group H] [Group G]
    (e : H ≃ {f : C(I, I) // Bijective f ∧ Monotone f})
    (h₁ : ∀ x, (e 1).val x = x)
    (hm : ∀ g h x, (e (g * h)).val x = (e g).val ((e h).val x))
    (hG : ∀ g : G, g * g = 1) (π : H →* G) : ¬ Injective π := by
  intro hi
  obtain ⟨f, hf, hmono, hle, -, x, hx⟩ := exists_interval_compression one_pos le_rfl
  obtain ⟨g, hg⟩ := e.surjective ⟨f, hf, hmono⟩
  have he : g * g = 1 := hi (by rw [map_mul, hG, map_one])
  have h := hm g g x
  rw [he, h₁, hg] at h
  exact hx (le_antisymm (hle x) (h.trans_le (hle (f x))))

end TopologyByExample.Banach
