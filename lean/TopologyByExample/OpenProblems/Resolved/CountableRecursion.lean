/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Spaces.OmegaOne

/-!
# Recursion of length `ω₁` over countable sets of previous values

If each countable subset `s` of a type has a member `a` with `P s a`, then there is a sequence of
length `ω₁` each of whose terms satisfies `P` with respect to the set of the previous terms.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set

namespace TopologyByExample.OpenProblems.Resolved.CountableRecursion

/-- Recursion of length `ω₁` on the set of the previous values. -/
public theorem exists_seq {A : Type} (P : Set A → A → Prop)
    (h : ∀ s : Set A, s.Countable → ∃ a, P s a) :
    ∃ f : OmegaOne → A, ∀ α, P (f '' Iio α) (f α) := by
  classical
  have : Nonempty A := ⟨(h ∅ countable_empty).choose⟩
  let g (s : Set A) : A := Classical.epsilon (P s)
  let step (α : OmegaOne) (f : ∀ β < α, A) : A := g (range fun β : Iio α ↦ f β.val β.property)
  refine ⟨wellFounded_lt.fix step, fun α ↦ ?_⟩
  have he : wellFounded_lt.fix step α = g (wellFounded_lt.fix step '' Iio α) := by
    rw [wellFounded_lt.fix_eq step α, image_eq_range]
  rw [he]
  exact Classical.epsilon_spec (h _ ((OmegaOne.countable_Iio α).image _))

end TopologyByExample.OpenProblems.Resolved.CountableRecursion
