/-
Copyright (c) 2026 Sohail Farhangi, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Sohail Farhangi, Evgenii Pavlov

Adapted from Sohail Farhangi's Lean-Certificates, produced by OpenAI Codex.
Modified for Topology by Example by OpenAI Codex (GPT-6) under the direction
of Evgenii Pavlov. See README.md for the source revision and port details.
-/
module
public import Katznelson.Defs

/-! Factoring through a compact parametrization. -/
@[expose] public section
noncomputable section
namespace Katznelson

theorem compact_descent {X Y Z : Type} [TopologicalSpace X] [CompactSpace X]
    [TopologicalSpace Y] [T2Space Y] [TopologicalSpace Z] {π : X → Y} {f : X → Z}
    (hp : Continuous π) (hs : Function.Surjective π) (hc : Continuous f)
    (he : ∀ a b, π a = π b → f a = f b) :
    ∃ g : Y → Z, Continuous g ∧ ∀ a, g (π a) = f a := by
  have hq := hp.isClosedMap.isQuotientMap hp hs
  choose σ hσ using hs
  have he' (a : X) : f (σ (π a)) = f a := he _ _ (hσ _)
  refine ⟨f ∘ σ,?_,he'⟩
  rw [hq.continuous_iff]
  exact hc.congr (fun a => (he' a).symm)

end Katznelson
end
