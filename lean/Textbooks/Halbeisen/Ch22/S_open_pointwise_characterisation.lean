/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Halbeisen.Glossary.Ch22

/-!
# Halbeisen 22.S.open_pointwise_characterisation: openness of subsets of the Baire space, pointwise

This file states the pointwise description of the open subsets of the Baire space: a set is open exactly
when each of its points lies in a basic open set that is contained in the set. The book gives this as an
observation following its definition of open sets, and the proof is omitted there as obvious. The open
sets are the glossary's `IsBaireOpen`, and the basic open sets are `baireBasicOpen`, indexed by finite
sequences of natural numbers (`List ℕ`). No convention or degenerate-case hypothesis is needed.

Not formalized: none. The item has no deferred parts.

This file was written by Claude (Anthropic's AI model) working under the direction of David R. MacIver, who
reviews it and is responsible for it.
-/

namespace Halbeisen

open Set

/-- Halbeisen 22.S.open_pointwise_characterisation. A subset of the Baire space is open exactly when every
point of it lies in some basic open set contained in it. -/
theorem isBaireOpen_iff_forall_exists_baireBasicOpen (A : Set (ℕ → ℕ)) :
    IsBaireOpen A ↔ ∀ x ∈ A, ∃ s : List ℕ, x ∈ baireBasicOpen s ∧ baireBasicOpen s ⊆ A := by
  constructor
  · rintro ⟨𝒮, rfl⟩ x hx
    obtain ⟨s, hs, hxs⟩ := Set.mem_iUnion₂.1 hx
    refine ⟨s, hxs, ?_⟩
    intro g hg
    exact Set.mem_iUnion₂.2 ⟨s, hs, hg⟩
  · intro h
    refine ⟨{s | baireBasicOpen s ⊆ A}, ?_⟩
    ext x
    constructor
    · intro hx
      obtain ⟨s, hxs, hsA⟩ := h x hx
      exact Set.mem_iUnion₂.2 ⟨s, hsA, hxs⟩
    · intro hx
      obtain ⟨s, hsA, hxs⟩ := Set.mem_iUnion₂.1 hx
      exact hsA hxs

end Halbeisen
