/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeakProductSchedule
import all TopologyByExample.Theorems.PointGames

/-!
# The W-game on arbitrary subspaces of Σ-products

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Games

variable {I : Type} {X : I → Type} [∀ i, TopologicalSpace (X i)] {b : ∀ i, X i}

theorem wSpace_of_countable_support {A : Set (∀ i, X i)}
    (hc : ∀ x : A, {i | x.val i ≠ b i}.Countable) (hw : ∀ i, WSpace (X i)) :
    WSpace A := by
  constructor
  intro x
  choose U hu hz using fun i ↦ (hw i).out (x.val i)
  have hd (y : A) : {i | y.val i ≠ x.val i}.Countable := by
    refine ((hc y).union (hc x)).mono fun i hi ↦ ?_
    by_cases he : y.val i = b i
    · exact Or.inr fun h ↦ hi (he.trans h.symm)
    exact Or.inl he
  obtain ⟨T, ht, he⟩ := schedule hd
  let Q (i : I) (n : ℕ) (t : Fin n → A) : Set A :=
    {y | y.val i ∈ U i n (fun j ↦ (t j).val i)}
  have hq (i n t) : Q i n t ∈ 𝓝 x :=
    ((continuous_apply i).comp continuous_subtypeVal).continuousAt.preimage_mem_nhds (hu i _ _)
  refine ⟨move T Q, move_mem T Q ht hq, fun s hs ↦ ?_⟩
  refine IsInducing.subtypeVal.tendsto_nhds_iff.mpr (tendsto_pi_nhds.mpr fun i ↦ ?_)
  by_cases h : ∀ n, (s n).val i = x.val i
  · exact tendsto_const_nhds.congr fun n ↦ (h n).symm
  obtain ⟨m, hm⟩ := not_forall.mp h
  obtain ⟨k, hk⟩ := tail_game T Q (s := s) (m := m) (he _ i hm)
  exact (tendsto_add_atTop_iff_nat k).mp
    (hz i (fun n ↦ (s (n + k)).val i) fun j ↦ hk j (hs _))

theorem wSpace (hw : ∀ i, WSpace (X i)) : WSpace (Space b) :=
  wSpace_of_countable_support (b := b) (fun x ↦ (supp_finite x).countable) hw

end Games

end TopologyByExample.WeakProduct
