/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerNodes
public import Mathlib.Data.Set.Card

/-!
# Counting positions with value one

Increasing a trace modulo a finite set can lower any score by at most
the size of the exceptional set.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Tree

open Set Filter PsiPartitions


/-- Positions with bit true. -/
def ones (t : Node) : Set ℕ := {k | ∃ h : k < t.1, t.2 ⟨k, h⟩ = true}

theorem mem_ones {r : Bits} {n k : ℕ} :
    k ∈ ones (node r n) ↔ k < n ∧ r k = true :=
  ⟨fun ⟨h, hh⟩ ↦ ⟨h, hh⟩, fun ⟨h, hh⟩ ↦ ⟨h, hh⟩⟩

theorem ones_finite (t : Node) : (ones t).Finite :=
  (finite_Iio t.1).subset fun _ h ↦ h.choose

/-- How often the node has value true on a given trace. -/
def score (S : Set ℕ) (t : Node) := (S ∩ ones t).ncard

theorem score_le {S T : Set ℕ} (h : (S \ T).Finite) (t : Node) :
    score S t ≤ score T t + (S \ T).ncard := by
  refine le_trans (ncard_le_ncard ?_ (((ones_finite t).inter_of_right T).union h))
    (ncard_union_le _ _)
  intro k hk
  by_cases hm : k ∈ T
  · exact Or.inl ⟨hm, hk.2⟩
  exact Or.inr ⟨hk.1, hm⟩

theorem scores_unbounded {S : Set ℕ} {r : Bits}
    (h : (S ∩ {k | r k = true}).Infinite) :
    Tendsto (fun n ↦ score S (node r n)) atTop atTop := by
  refine tendsto_atTop.mpr fun m ↦ ?_
  obtain ⟨E, hE, rfl⟩ := h.exists_subset_card_eq m
  obtain ⟨k, hk⟩ := E.finite_toSet.bddAbove
  filter_upwards [eventually_gt_atTop k] with n hn
  rw [← ncard_coe_finset]
  exact ncard_le_ncard (fun j hj ↦
    ⟨(hE hj).1, mem_ones.mpr ⟨(hk hj).trans_lt hn, (hE hj).2⟩⟩)
    ((ones_finite _).inter_of_right S)

theorem scores_bounded {S : Set ℕ} {r : Bits}
    (h : (S ∩ {k | r k = true}).Finite) (n : ℕ) :
    score S (node r n) ≤ (S ∩ {k | r k = true}).ncard :=
  ncard_le_ncard (fun _ hk ↦ ⟨hk.1, (mem_ones.mp hk.2).2⟩) h

end TopologyByExample.GammaTowers.Tree
