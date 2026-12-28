/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermSwaps
public import Mathlib.Data.Finset.Card

/-!
# Finite tests for a prescribed image

A conjugated swap and a second swap need not commute. A finite
conjunction of such conditions recovers any desired value of a
permutation.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable (d : Data)

theorem swap_square (x y : d.I) :
    d.transposition x y * d.transposition x y = 1 := by
  classical
  apply d.act_injective
  ext z
  simp

theorem disjoint_swaps {a b x y : d.I} (h1 : a ≠ x) (h2 : a ≠ y)
    (h3 : b ≠ x) (h4 : b ≠ y) :
    d.transposition a b * d.transposition x y =
      d.transposition x y * d.transposition a b := by
  classical
  apply d.act_injective
  simp only [act_mul, act_transposition]
  apply commutes
  refine disjoint_left.mpr ?_
  intro z hz hz'
  rcases eq_or_eq_of_swap_apply_ne_self hz with rfl | rfl <;>
    rcases eq_or_eq_of_swap_apply_ne_self hz' with h | h <;> contradiction

theorem meeting_swaps {a b c : d.I} (hab : a ≠ b) (hac : a ≠ c) (hbc : b ≠ c) :
    d.transposition a b * d.transposition a c ≠
      d.transposition a c * d.transposition a b := by
  classical
  intro he
  have h := congrArg d.act he
  simp only [act_mul, act_transposition] at h
  exact swap_detects (x := a) (by rwa [swap_apply_left, ne_comm])
    (by rwa [swap_apply_left]) hac h

/-- The open test that the conjugate of one permutation fails to commute
with another. -/
def test (p : d.Space × d.Space) :=
  {g : d.Space | (g * p.1 * g⁻¹) * p.2 ≠ p.2 * (g * p.1 * g⁻¹)}

theorem tests (f : d.Space) (x : d.I) :
    ∃ S : Set (d.Space × d.Space), S.Finite ∧
      (∀ p ∈ S, p.1 * p.1 = 1 ∧ p.2 * p.2 = 1) ∧ (∀ p ∈ S, f ∈ d.test p) ∧
      ∀ g, (∀ p ∈ S, g ∈ d.test p) → d.act g x = d.act f x := by
  classical
  obtain ⟨F, hF⟩ := Infinite.exists_subset_card_eq d.I 5
  let T := {p : d.I × d.I | (p.1 ∈ F ∧ p.2 ∈ F) ∧ x ≠ p.1 ∧ x ≠ p.2 ∧ p.1 ≠ p.2}
  have ht : T.Finite :=
    (F.finite_toSet.prod F.finite_toSet).subset (fun _ h ↦ h.1)
  let q (p : d.I × d.I) := (d.transposition x p.1,
    d.transposition (d.act f x) (d.act f p.2))
  refine ⟨q '' T, ht.image _, ?_, ?_, ?_⟩
  · rintro _ ⟨p, -, rfl⟩
    exact ⟨d.swap_square _ _, d.swap_square _ _⟩
  · rintro _ ⟨⟨y, z⟩, ⟨-, h1, h2, h3⟩, rfl⟩
    simp only [test, mem_ofPred_eq, q, conjugate_swap]
    exact d.meeting_swaps ((d.act f).injective.ne h1) ((d.act f).injective.ne h2)
      ((d.act f).injective.ne h3)
  intro g hg
  by_contra h
  obtain ⟨y, hy, hn⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (show ({x, (d.act g).symm (d.act f x)} : Finset d.I).card < F.card from
      Finset.card_le_two.trans_lt (by omega))
  obtain ⟨z, hz, hm⟩ := Finset.exists_mem_notMem_of_card_lt_card
    (show ({x, y, (d.act f).symm (d.act g x), (d.act f).symm (d.act g y)} :
      Finset d.I).card < F.card from Finset.card_le_four.trans_lt (by omega))
  simp only [Finset.mem_insert, Finset.mem_singleton, not_or, Equiv.eq_symm_apply]
    at hn hm
  have hc := hg _ (mem_image_of_mem q (show (y, z) ∈ T from
    ⟨⟨hy, hz⟩, (Ne.symm hn.1), (Ne.symm hm.1), (Ne.symm hm.2.1)⟩))
  simp only [test, mem_ofPred_eq, q, conjugate_swap] at hc
  exact hc (d.disjoint_swaps h (Ne.symm hm.2.2.1) hn.2 (Ne.symm hm.2.2.2))

end Data

end TopologyByExample.PointwisePerm
