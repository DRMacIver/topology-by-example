/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.Set.Countable
import Mathlib.Data.Set.Finite.Range
import Mathlib.Order.Interval.Finset.Nat

/-!
# Injective choice from countably many infinite sets

The same elementary selection argument is useful both for marking ultrafilters
and for choosing points in prescribed fibres of a height function.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI
model) working under the direction of David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

/-- Points can be chosen from countably many infinite sets without repetition. -/
theorem exists_injective_choice_of_countable {ι X : Type*} [Countable ι] (A : ι → Set X)
    (hA : ∀ i, (A i).Infinite) : ∃ f : ι → X, Function.Injective f ∧ ∀ i, f i ∈ A i := by
  obtain ⟨e, he⟩ := exists_injective_nat ι
  have h (i : ι) (g : ∀ j, e j < e i → X) : ∃ x ∈ A i, ∀ j hj, x ≠ g j hj := by
    have hf : {j | e j < e i}.Finite := (finite_Iio (e i)).preimage he.injOn
    have := hf.to_subtype
    obtain ⟨x, hx, hxg⟩ := (hA i).exists_notMem_finite
      (finite_range fun j : {j | e j < e i} ↦ g j.val j.property)
    exact ⟨x, hx, fun j hj h ↦ hxg ⟨⟨j, hj⟩, h.symm⟩⟩
  have hw : WellFounded fun j i ↦ e j < e i := InvImage.wf e wellFounded_lt
  let f : ι → X := hw.fix fun i g ↦ (h i g).choose
  have hf (i : ι) : f i ∈ A i ∧ ∀ j, e j < e i → f i ≠ f j := by
    have h' : f i = (h i fun j _ ↦ f j).choose := hw.fix_eq _ i
    rw [h']
    exact (h i fun j _ ↦ f j).choose_spec
  refine ⟨f, fun i j hij ↦ ?_, fun i ↦ (hf i).1⟩
  rcases lt_trichotomy (e i) (e j) with hl | hl | hl
  · exact ((hf j).2 i hl hij.symm).elim
  · exact he hl
  · exact ((hf i).2 j hl hij).elim

end TopologyByExample
