/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.FiniteSupport.BoundedPreorder
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.Proper.Closed
import TopologyByExample.Forcing.PartitionForcing.Definability

/-!
# Countable ordinals as forcing conditions

Use a relation given by a list of pairs and a filter if it is a
preorder with bounded antichains. Otherwise take the full relation.
Even if the ground ordinal has become countable, all antichains are
countable. The conditions are hereditarily countable, so the
isomorphism condition follows from properness.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.MartinPoints

open TransitiveModel ProperIteration

variable {V : Set ZFSet.{u}} [TransitiveModel V] {W c g : ZFSet.{u}}

/-- The relation given by the pairs whose first coordinate is in the filter. -/
def read (W c g : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun z ↦ ∃ q ∈ g, ZFSet.pair q z ∈ c) (ZFSet.prod W W)

theorem read_mem (hw : W ∈ V) (hc : c ∈ V) (hg : g ∈ V) : read W c g ∈ V :=
  sep_mem_of_definable (by zfdef) (prod_mem hw hw)

open Classical in
/-- Use every valid entry and fall back to the indiscrete order. -/
def chooseOrder (V : Set ZFSet.{u}) (W c g : ZFSet.{u}) : ZFSet.{u} :=
  if BoundedPreorder V W (read W c g) then read W c g else ZFSet.prod W W

theorem chooseOrder_mem (hw : W ∈ V) (hc : c ∈ V) (hg : g ∈ V) :
    chooseOrder V W c g ∈ V := by
  unfold chooseOrder
  split
  · exact read_mem hw hc hg
  · exact prod_mem hw hw

omit [TransitiveModel V] in
theorem chooseOrder_sub : chooseOrder V W c g ⊆ ZFSet.prod W W := by
  unfold chooseOrder
  split
  · exact ZFSet.sep_subset
  · exact fun _ h ↦ h

omit [TransitiveModel V] in
theorem chooseOrder_bounded (h0 : ∅ ∈ W) :
    BoundedPreorder V W (chooseOrder V W c g) := by
  unfold chooseOrder
  split
  · assumption
  · exact boundedPreorder_prod h0

variable (hw : W ∈ V) (h0 : ∅ ∈ W) (hc : c ∈ V) (hg : g ∈ V)

/-- The forcing on the fixed ordinal with the selected order. -/
def poset : ForcingPoset V where
  P := W
  le := chooseOrder V W c g
  one := ∅
  P_mem := hw
  le_mem := chooseOrder_mem hw hc hg
  one_mem := empty_mem _
  one_mem_P := h0
  le_subset := chooseOrder_sub
  le_refl := (chooseOrder_bounded h0).refl
  le_one := (chooseOrder_bounded h0).top
  le_trans x y z h k := by
    obtain ⟨hx, hy⟩ := ZFSet.pair_mem_prod.mp (chooseOrder_sub h)
    exact (chooseOrder_bounded h0).trans x hx y hy z (ZFSet.pair_mem_prod.mp
      (chooseOrder_sub k)).2 h k

theorem hasCCC (hs : W ⊆ aleph1In V) : HasCCC V (poset hw h0 hc hg) := by
  intro A ha haa
  obtain ⟨α, hα, hb⟩ := (chooseOrder_bounded (V := V) (c := c) (g := g) h0).bounded A ha
    fun p hp ↦ ⟨haa.1 hp, haa.2 p hp⟩
  have hα' := succ_mem_aleph1 (hs hα)
  refine isCountableIn_of_subset ha (trans aleph1In_mem hα') (fun ξ hξ ↦ ?_)
    (isCountableIn_of_mem_aleph1In hα')
  rcases (isOrdinal_aleph1In.mem (hs (haa.1 hξ))).mem_trichotomous
      (isOrdinal_aleph1In.mem (hs hα)) with h | h | h
  · exact ZFSet.mem_insert_of_mem _ h
  · exact h ▸ ZFSet.mem_insert _ _
  · exact (hb ξ hξ h).elim

/-- Every such stage satisfies the proper isomorphism condition. -/
theorem pic (hs : W ⊆ aleph1In V) : IsPicIn V (poset hw h0 hc hg) :=
  isPicIn_of_countable (isProperIn_of_hasCCC _ (hasCCC hw h0 hc hg hs))
    fun _ h ↦ ordinal_mem_heredCardLtIn aleph1In_mem isCardinalIn_aleph1In (hs h)

end TopologyByExample.Forcing.MartinPoints
