/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ThinSets.Principle
import Mathlib.Order.Filter.Ultrafilter.Basic

/-!
# Uncountable sets with countable parts covered by finitely many rows

If each countable part of an uncountable set is covered by finitely many rows, a fixed
number of rows suffices for all its finite parts. Choosing the position of one row along
an ultrafilter gives an uncountable subset whose finite parts lie in single rows.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.ThinSets

open Set Filter

variable {R : OmegaOne → Set OmegaOne} {b : Set OmegaOne}

/-- The countable union of finite obstructions is again countable. -/
private theorem uniform_bound
    (h : ∀ c ⊆ b, Set.Countable c → RowCovered R c) :
    ∃ n : ℕ, ∀ s : Finset OmegaOne, ∃ f : Fin n → OmegaOne,
      ∀ x ∈ b, x ∈ s → ∃ i, x ∈ R (f i) := by
  classical
  by_contra! hn
  choose s hs using hn
  let c := b ∩ ⋃ n, (s n : Set OmegaOne)
  have hc : c.Countable := (countable_iUnion fun n ↦ (s n).countable_toSet).mono inter_subset_right
  obtain ⟨t, ht, hcover⟩ := h c inter_subset_left hc
  let := ht.fintype
  let e := Fintype.equivFin t
  obtain ⟨x, hx, hxs, he⟩ := hs (Fintype.card t) (fun i ↦ e.symm i)
  obtain ⟨j, hj, hxr⟩ := hcover x ⟨hx, mem_iUnion.mpr ⟨_, hxs⟩⟩
  exact he (e ⟨j, hj⟩) (by simpa using hxr)

/-- On an uncountable subset, one row suffices for each finite part. -/
theorem exists_single_row_covers (hb : ¬ b.Countable)
    (h : ∀ c ⊆ b, Set.Countable c → RowCovered R c) :
    ∃ a ⊆ b, ¬ a.Countable ∧ ∀ s : Set OmegaOne, s.Finite → s ⊆ a → ∃ j, s ⊆ R j := by
  classical
  obtain ⟨n, hn⟩ := uniform_bound h
  choose f hf using hn
  let U := Ultrafilter.of (atTop : Filter (Finset OmegaOne))
  let A (i : Fin n) := {x ∈ b | ∀ᶠ s in U, x ∈ R (f s i)}
  have hsub : b ⊆ ⋃ i, A i := by
    intro x hx
    have he : ∀ᶠ s in U, ∃ i, x ∈ R (f s i) := by
      apply Ultrafilter.of_le
      filter_upwards [eventually_ge_atTop ({x} : Finset OmegaOne)] with s hs
      exact hf s x hx (hs (Finset.mem_singleton_self x))
    obtain ⟨i, hi⟩ := Ultrafilter.eventually_exists_iff.mp he
    exact mem_iUnion.mpr ⟨i, hx, hi⟩
  obtain ⟨i, hi⟩ : ∃ i, ¬ (A i).Countable := by
    by_contra! ha
    exact hb ((countable_iUnion ha).mono hsub)
  refine ⟨A i, fun _ hx ↦ hx.1, hi, fun s hs ha ↦ ?_⟩
  obtain ⟨t, ht⟩ := ((eventually_all_finite hs).mpr fun x hx ↦ (ha hx).2).exists
  exact ⟨f t i, fun _ hx ↦ ht _ hx⟩

end TopologyByExample.ThinSets
