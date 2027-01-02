/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TsabanSelection.TowerScale
public import TopologyByExample.Theorems.TinyBundle047
import Mathlib.Data.Nat.Nth
import all TopologyByExample.Theorems.SparseTwin009

/-!
# Unbounded increasing enumerations with almost decreasing ranges

When 𝔟 < 𝔡, take the positions where a member of a bounding scale falls
below a fixed function escaping the scale. Their increasing enumerations
are unbounded. Together with the tower construction at 𝔱 = 𝔟 this
provides the parameters used for both middle α-gaps.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Cardinal

namespace TopologyByExample.ScaleSets

open CardinalCharacteristics

/-- A function escaping a bounding scale yields an unbounded family of
increasing enumerations whose ranges decrease modulo finite sets. -/
theorem exists_unbounded_tower_of_lt (h : boundingNumber < dominatingNumber) :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ i, StrictMono (f i)) ∧ IsUnbounded (range f) ∧
      ∀ i j, i < j → range (f j) ⊆* range (f i) := by
  obtain ⟨u, hu, hi, he⟩ := exists_bounding_scale
  obtain ⟨g, hg⟩ := exists_not_dominated_of_cardinal_lt
    (F := range u) (mk_range_le.trans_lt (cardinal_boundingIndex.trans_lt h))
  obtain ⟨v, hv, hv'⟩ := exists_strictMono_majorant g
  let P (i : BoundingIndex) (n : ℕ) := u i n < g n
  have hp (i) : (Set.ofPred (P i)).Infinite := by
    intro hn
    obtain ⟨m, hm⟩ := hn.bddAbove
    refine hg _ (mem_range_self i) ((eventually_gt_atTop m).mono fun n hnm ↦ ?_)
    exact le_of_not_gt fun h' ↦ hnm.not_ge (hm h')
  let f (i) := Nat.nth (P i)
  have hf (i) : StrictMono (f i) := Nat.nth_strictMono (hp i)
  refine ⟨f, hf, ?_, ?_⟩
  · rintro ⟨w, hw⟩
    apply he
    refine ⟨v ∘ w, ?_⟩
    rintro _ ⟨i, rfl⟩
    refine (hw _ (mem_range_self i)).mono fun n hn ↦ ?_
    have hl : u i (f i n) < g (f i n) := Nat.nth_mem_of_infinite (hp i) n
    exact ((hu i).monotone ((hf i).id_le n)).trans
      (hl.le.trans ((hv' _).trans (hv.monotone hn)))
  intro i j hij
  obtain ⟨N, hn⟩ := eventually_atTop.mp (hi i j hij)
  rw [almostSubset_iff, show range (f i) = _ from Nat.range_nth_of_infinite (hp i),
    show range (f j) = _ from Nat.range_nth_of_infinite (hp j)]
  exact (finite_Iio N).subset fun n h' ↦ mem_Iio.mpr (lt_of_not_ge fun hN ↦
    h'.2 ((hn n hN).trans h'.1))

/-- Either of the two cardinal hypotheses supplies the same tower data. -/
theorem exists_unbounded_tower_of_eq_or_lt
    (h : towerNumber = boundingNumber ∨ boundingNumber < dominatingNumber) :
    ∃ f : BoundingIndex → ℕ → ℕ, (∀ i, StrictMono (f i)) ∧ IsUnbounded (range f) ∧
      ∀ i j, i < j → range (f j) ⊆* range (f i) := by
  rcases h with he | hl
  · obtain ⟨f, hf, hu, hd⟩ := exists_unbounded_tower he
    exact ⟨f, hf, hu, fun i j hij ↦ (hd i j hij).1⟩
  exact exists_unbounded_tower_of_lt hl

end TopologyByExample.ScaleSets
