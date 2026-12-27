/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrdinalPatchShrink
public import TopologyByExample.Spaces.OrdinalPatchJoin

/-!
# Upper semicontinuity on the joined patch

Each test that holds at the apex and the limit of the entries holds
throughout every sufficiently late block. These tests suffice at the apex.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OrdinalPatches.Construction

open Set Filter Topology

variable {F : Rows} {a : OmegaOne}

/-- Blocks passing the tests, with the required independent neighbourhoods. -/
structure Prepared (M : Match F a (F a)) (K : OmegaOne → Set OmegaOne)
    (B : ℕ → Set OmegaOne) : Prop extends Blocks M.ladder K B where
  free : ∀ j, ∀ i ≤ j, Independent F i (B j)
  checks : ∀ j, ∀ y ∈ B j, M.checks j y

theorem Match.prepare (M : Match F a (F a)) (K : OmegaOne → Set OmegaOne)
    (h : ∀ b < a, Valid F K b (K b)) : ∃ B, Prepared M K B := by
  have hv (j) := h _ (M.ladder.below j)
  choose B hm hb hc he hi hp using fun j ↦ (hv j).shrink j (M.nearby j (hv j))
  exact ⟨B, ⟨⟨hm, hb, fun j y hy ↦ (hp j y hy).1, hc, he⟩, hi,
    fun j y hy ↦ (hp j y hy).2⟩⟩

namespace Prepared

variable {M : Match F a (F a)} {K : OmegaOne → Set OmegaOne} {B : ℕ → Set OmegaOne}
  (h : Prepared M K B)

include h

theorem upper : Upper F a (join a B) := by
  intro i O ho ha hf
  have ht : M.limit i ∈ O := by
    by_cases he : M.limit i = a
    · exact he.symm ▸ ha
    rwa [M.retains i he] at hf
  obtain ⟨n, hn⟩ := test_basis ho ha ht
  refine h.toBlocks.eventually_join hf ?_
  filter_upwards [eventually_ge_atTop i, eventually_ge_atTop n,
    M.eventually_test i n] with j hi hnj hj
  exact fun y hy ↦ hn ((h.checks j y hy i hi).2 n hnj hj.1 hj.2)

theorem late (i : ℕ) : ∀ᶠ j in atTop,
    i ≤ j ∧ (∀ y ∈ B j, (F y).val i ∈ M.fence i j) ∧
      (M.limit i ≠ a → ∀ y ∈ B j, M.limit i < y) ∧
      ((F a).val i ≠ a → ∀ y ∈ B j, (F a).val i < y) := by
  have above (b) (hb : b ≤ a) : ∀ᶠ j in atTop, b ≠ a → ∀ y ∈ B j, b < y := by
    by_cases he : b = a
    · exact Eventually.of_forall fun _ h ↦ (h he).elim
    exact (h.toBlocks.eventually_above (hb.lt_of_ne he)).mono fun _ h _ ↦ h
  filter_upwards [eventually_ge_atTop i, M.eventually_fence i,
    above _ (M.le i), above _ ((F a).le i)] with j hij hji ht hf
  exact ⟨hij, fun y hy ↦ (h.checks j y hy i hij).1 (.inl (M.ladder.mem_gap j)) hji,
    ht, hf⟩

end Prepared

end TopologyByExample.OrdinalPatches.Construction
