/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerRead
public import TopologyByExample.Spaces.GammaTowerPaths
public import TopologyByExample.Theorems.SparseTwin009

/-!
# A sufficient bound on gaps in successor increments

The bounding number supplies a uniform bound whenever it exceeds ℵ₁.
The construction itself needs only the bound on this particular chain.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Cardinal CardinalCharacteristics GammaTowers.Tree


variable (C : Chain)

/-- Each sufficiently late occurrence in an increment has another occurrence
by the prescribed deadline. -/
def Gaps (F : ℕ → ℕ) :=
  ∀ i, ∀ᶠ k in atTop, k ∈ C.inc i → ∃ j ∈ C.inc i, k < j ∧ j ≤ F k

theorem gaps_of_bounding (h : ℵ₁ < boundingNumber) : ∃ F, C.Gaps F := by
  choose f hf hg using fun i ↦ (C.inc_infinite i).exists_gt
  have hu : #OmegaOne = ℵ₁ := by rw [OmegaOne, mk_toType, Ordinal.card_omega]
  obtain ⟨F, hF⟩ := isEventuallyBounded_of_cardinal_lt
    ((mk_range_le (f := f)).trans_lt (hu.trans_lt h))
  exact ⟨F, fun i ↦ (hF _ (mem_range_self i)).mono fun k hk _ ↦
    ⟨_, hf i k, hg i k, hk⟩⟩

theorem allowed_eventually {F : ℕ → ℕ} (h : C.Gaps F) (i : OmegaOne) :
    ∀ᶠ n in atTop, (allowed F (node (C.path i) n)).Nonempty := by
  classical
  obtain ⟨k, hk⟩ := eventually_atTop.mp (h i)
  obtain ⟨m, hm, hm'⟩ := (C.inc_infinite i).exists_gt k
  filter_upwards [eventually_gt_atTop m] with n hn
  let P (l : ℕ) := l ∈ ones (node (C.path i) n)
  let u := Nat.findGreatest P n
  have hmp : P m := mem_ones.mpr ⟨hn, C.path_true.mpr hm⟩
  have hu : P u := Nat.findGreatest_spec hn.le hmp
  have hmu : m ≤ u := Nat.le_findGreatest hn.le hmp
  obtain ⟨j, hj, huj, hj'⟩ := hk u (hm'.le.trans hmu)
    (C.path_true.mp (mem_ones.mp hu).2)
  refine ⟨u, hu, le_trans (show n ≤ j from le_of_not_gt fun h' ↦ ?_) hj'⟩
  exact Nat.findGreatest_is_greatest (P := P) huj h'.le (mem_ones.mpr ⟨h', C.path_true.mpr hj⟩)

theorem read_eventually {F : ℕ → ℕ} (h : C.Gaps F) (i : OmegaOne) :
    ∀ᶠ n in atTop, (labels F).read (before (C.path i) n) ∈ C.inc i := by
  filter_upwards [C.allowed_eventually h i] with n hn
  change read F (GammaTowers.Tree.code _) ∈ _
  rw [read_code]
  exact C.path_true.mp (mem_ones.mp (readAt_spec F hn).1).2

end TopologyByExample.GammaTowers.Chain
