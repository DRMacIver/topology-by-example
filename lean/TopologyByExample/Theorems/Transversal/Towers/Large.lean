/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Transversal.Optimal.Cardinals
public import TopologyByExample.Theorems.Transversal.Hitting.Cofinite

/-!
# Escaping many lists at once

For ℵ₂ many labels whose lists contain the whole base, pick one
occurrence of each base element. As the bounding number is ℵ₁, a
single function exceeds the corresponding sequence of bounds
infinitely often for ℵ₂ many of these labels.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Cardinal Filter Function

namespace TopologyByExample.Forcing.RowBounds

open CardinalCharacteristics Alpha Alpha.RowGraphs

variable {b : ℕ → Index} {e : Index → ℕ → Index}

/-- Cofinally many children lists include the entire base. -/
private theorem many_lists (he : Lists b e) :
    #{s | range b ⊆ range (e s)} = ℵ_ 2 := by
  have hc : Order.cof Index = ℵ_ 2 :=
    (Ordinal.cof_toType _).trans regular_index.cof_omega_eq
  apply ((mk_set_le _).trans_eq mk_index).antisymm
  rw [← hc]
  apply Order.cof_le
  intro i
  obtain ⟨s, hs, ha⟩ := he.2 b i
  exact ⟨s, range_subset_iff.mpr ha, hs.le⟩

/-- A family of size ℵ₂ has a subfamily of the same size all failing
to dominate the same increasing function. -/
private theorem many_escapes {I : Type} (hi : #I = ℵ_ 2) (hb : boundingNumber = ℵ₁)
    (w : I → ℕ → ℕ) :
    ∃ r : ℕ → ℕ, StrictMono r ∧ #{i | {k | w i k < r k}.Infinite} = ℵ_ 2 := by
  obtain ⟨u, hu⟩ := boundingNumber_eq_aleph_one_iff.mp hb
  let S (α : OmegaOne) := {i | {k | w i k < rising (u α) k}.Infinite}
  have hcov : (⋃ α, S α) = Set.univ := by
    apply eq_univ_of_forall
    intro i
    by_contra h
    apply hu
    refine ⟨w i, ?_⟩
    rintro _ ⟨α, rfl⟩
    have hf : {k | w i k < rising (u α) k}.Finite := by
      by_contra hn
      exact h (mem_iUnion.mpr ⟨α, hn⟩)
    obtain ⟨m, hm⟩ := hf.bddAbove
    filter_upwards [eventually_gt_atTop m] with k hk
    exact (le_rising _ k).trans (le_of_not_gt fun hlt ↦ hk.not_ge (hm hlt))
  have ho : #OmegaOne < ℵ_ 2 := by
    rw [OrdinalCardinalities.omegaOne]
    exact aleph_lt_aleph.mpr one_lt_two
  have hbig : ¬ #(⋃ α, S α) < ℵ_ 2 := by
    rw [hcov, mk_univ, hi]
    exact (lt_irrefl _)
  rw [card_iUnion_lt_iff_forall_of_isRegular regular_index ho] at hbig
  push Not at hbig
  obtain ⟨α, hα⟩ := hbig
  exact ⟨_, rising_strict (u α), ((mk_set_le (S α)).trans_eq hi).antisymm hα⟩

/-- A set of labels, positions in their lists and the common escape function. -/
theorem Lists.escapes (he : Lists b e) (hb : boundingNumber = ℵ₁)
    (g : Index → ℕ → ℕ) :
    ∃ S : Set Index, #S = ℵ_ 2 ∧ ∃ j : S → ℕ → ℕ, (∀ (s : S) k, e s (j s k) = b k) ∧
      ∃ r : ℕ → ℕ, StrictMono r ∧ ∀ s : S, {k | g s (j s k) < r k}.Infinite := by
  let A := {s | range b ⊆ range (e s)}
  choose j hj using fun (s : A) k ↦ (show ∃ m, e s m = b k from s.property (mem_range_self k))
  obtain ⟨r, hr, h⟩ := many_escapes (I := A) (many_lists he) hb fun s k ↦ g s (j s k)
  let B := {s : A | {k | g s (j s k) < r k}.Infinite}
  let S := Subtype.val '' B
  have hc : #S = ℵ_ 2 := (mk_image_eq (s := B) Subtype.val_injective).trans h
  choose u hu h' using fun s : S ↦ s.property
  refine ⟨S, hc, fun s ↦ j (u s), fun s k ↦ ?_, r, hr, fun s ↦ ?_⟩
  · exact (h' s : (u s).val = s.val) ▸ hj (u s) k
  change {k | g s.val (j (u s) k) < r k}.Infinite
  rw [← show (u s).val = s.val from h' s]
  exact hu s

end TopologyByExample.Forcing.RowBounds
