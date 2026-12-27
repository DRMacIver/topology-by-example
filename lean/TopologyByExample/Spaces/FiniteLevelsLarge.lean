/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiniteLevelsSize
public import TopologyByExample.Theorems.GridProperties

/-!
# Cardinal consequences of the top layer

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Function

namespace TopologyByExample.FiniteLevels

namespace Point

open Cardinal

variable {D : Type} [Infinite D] {k n : ℕ}

theorem nontrivial (h : k ≤ n) (hp : 0 < n) : Nontrivial (Point D k n) := by
  obtain ⟨f, _⟩ := isolated (D := D) h hp
  exact f.injective.nontrivial

theorem has_isolated (h : k ≤ n) (hp : 0 < n) : HasIsolatedPoint (Point D k n) := by
  obtain ⟨f, hf⟩ := isolated (D := D) h hp
  obtain ⟨i⟩ := (inferInstance : Nonempty D)
  exact ⟨f i, hf i⟩

omit [Infinite D] in
theorem not_ccc [Uncountable D] (h : k ≤ n) (hp : 0 < n) :
    ¬ (∀ S : Set (Set (Point D k n)), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  obtain ⟨f, hf⟩ := isolated (D := D) h hp
  intro hc
  have hs : (range fun i ↦ ({f i} : Set (Point D k n))).Countable := by
    apply hc
    · rintro _ ⟨i, rfl⟩
      exact ⟨hf i, singleton_nonempty _⟩
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
    exact disjoint_singleton.mpr fun e ↦ hne (congrArg _ e)
  have := hs.to_subtype
  exact not_countable (α := D)
    (Function.Injective.countable (f := fun i ↦
      (⟨{f i}, mem_range_self i⟩ : range (fun i ↦ ({f i} : Set (Point D k n)))))
      (fun _ _ e ↦ f.injective (singleton_injective (congrArg Subtype.val e))))

end Point

end TopologyByExample.FiniteLevels
