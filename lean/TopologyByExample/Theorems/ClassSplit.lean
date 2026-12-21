/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ClassLayer

/-!
# Splitting the first coordinate of a product homeomorphism

If the second coordinate is preserved up to inseparability, restriction
to each layer induces a homeomorphism on the T₀ first factor. For a connected
finite second factor these homeomorphisms agree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.ClassSize

/-- A homeomorphism preserving the second coordinate up to inseparability
acts on the first coordinate independently of the second. -/
theorem split {X : Type*} {Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [T0Space X]
    [Finite Y] [ConnectedSpace Y]
    (h : ∀ (e : X × Y ≃ₜ X × Y) (p : X × Y), Inseparable (e p).2 p.2)
    (e : X × Y ≃ₜ X × Y) : ∃ f : X ≃ₜ X, ∀ p : X × Y, (e p).1 = f p.1 := by
  obtain ⟨b⟩ := (inferInstance : Nonempty Y)
  obtain ⟨f, hf⟩ := split_of_layer_inverse h b (fun g x ↦ (layer_inverse h g x b).eq) e
  exact ⟨f, fun p ↦ ((hf p).map continuous_fst).eq⟩

end TopologyByExample.ClassSize
