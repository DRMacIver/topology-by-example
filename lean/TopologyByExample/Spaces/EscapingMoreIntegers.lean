/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.EscapingTraceProfiles
public import TopologyByExample.Theorems.EscapingMoreLimits

/-!
# Converging subsequences among the isolated integers

Every infinite subset of the dense isolated set has infinite
intersection with one of the supports.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.EscapingTraces.Data

open Set Space Topology Filter Function

variable {X : Type} [TopologicalSpace X] (M : Data X)

theorem isolated_integers : ∀ y ∈ range (added (M := M)), IsOpen {y} :=
  forall_mem_range.mpr M.singleton_open

theorem integer_sequences :
    IsolatedSequences.HasConvergingSequences (range (added (M := M))) := by
  intro S hs hi
  have h : (added ⁻¹' S).Infinite := fun he ↦
    hi (image_preimage_eq_of_subset hs ▸ he.image added)
  obtain ⟨i, he⟩ := M.meets _ h
  obtain ⟨y, hy⟩ := M.support_converges i (he.mono inter_subset_left)
  let j := he.natEmbedding
  let a : ℕ → ℕ := fun n ↦ j n
  have ha : Injective a := Subtype.val_injective.comp j.injective
  refine ⟨added ∘ a, y, M.added_injective.comp ha, fun n ↦ (j n).property.2, ?_⟩
  intro U hu
  exact (ha.nat_tendsto_atTop.eventually (hy U hu)).mono fun n hn ↦ hn (j n).property.1

theorem isolated_sequence : ∃ (a : ℕ → M.Space) (p : M.Space), Injective a ∧
    (∀ n, IsOpen {a n}) ∧ Tendsto a atTop (𝓝 p) := by
  obtain ⟨a, p, hi, ha, ht⟩ :=
    M.integer_sequences _ Subset.rfl (infinite_range_of_injective M.added_injective)
  exact ⟨a, p, hi, fun n ↦ M.isolated_integers _ (ha n), ht⟩

end TopologyByExample.EscapingTraces.Data
