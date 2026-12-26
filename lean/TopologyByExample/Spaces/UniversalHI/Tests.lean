/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module


public import Mathlib.Topology.ContinuousMap.SecondCountableSpace
public import Mathlib.Topology.UrysohnsLemma
import Mathlib.Tactic.Linarith

/-!
# Countably many separating tests

The compact-open topology is second countable on continuous real functions on a
compact metrizable space. A countable dense sequence suffices to separate the
two differences of any two incomparable compact sets with room for a fold.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.UniversalHI

open TopologicalSpace ContinuousMap

variable {X : Type*} [TopologicalSpace X] [T2Space X] [CompactSpace X]

/-- The sequence of real tests. -/
def test (X : Type*) [TopologicalSpace X] [T2Space X] [CompactSpace X]
    [SecondCountableTopology X] : ℕ → C(X, ℝ) := denseSeq _

theorem exists_test [SecondCountableTopology X] {A B : Set X} (ha : IsCompact A) (hb : IsCompact B)
    {x y : X} (hxa : x ∈ A) (hxb : x ∉ B) (hyb : y ∈ B) (hya : y ∉ A) :
    ∃ j, test X j x < -3 ∧ 3 < test X j y ∧
      (∀ z ∈ A, test X j z < 2) ∧ ∀ z ∈ B, -2 < test X j z := by
  obtain ⟨u, hu, hu', hu''⟩ := exists_continuous_zero_one_of_isClosed hb.isClosed
    isClosed_singleton (disjoint_singleton_right.mpr hxb)
  obtain ⟨v, hv, hv', hv''⟩ := exists_continuous_zero_one_of_isClosed ha.isClosed
    isClosed_singleton (disjoint_singleton_right.mpr hya)
  let f : C(X, ℝ) := ⟨fun z ↦ 4 * (v z - u z), continuous_const.mul
    (v.continuous.sub u.continuous)⟩
  have hfx : f x < -3 := by
    change 4 * (v x - u x) < -3
    rw [hv hxa, hu' (mem_singleton x)]
    norm_num
  have hfy : 3 < f y := by
    change 3 < 4 * (v y - u y)
    rw [hu hyb, hv' (mem_singleton y)]
    norm_num
  have hfa : MapsTo f A (Iio 2) := by
    intro z hz
    change 4 * (v z - u z) < 2
    rw [show v z = 0 from hv hz]
    linarith [(hu'' z).1]
  have hfb : MapsTo f B (Ioi (-2)) := by
    intro z hz
    change -2 < 4 * (v z - u z)
    rw [show u z = 0 from hu hz]
    linarith [(hv'' z).1]
  let U := {g : C(X, ℝ) | g x < -3} ∩ {g : C(X, ℝ) | 3 < g y} ∩
    {g : C(X, ℝ) | MapsTo g A (Iio 2)} ∩ {g : C(X, ℝ) | MapsTo g B (Ioi (-2))}
  have ho : IsOpen U := (((isOpen_lt (continuous_eval_const x) continuous_const).inter
    (isOpen_lt continuous_const (continuous_eval_const y))).inter
    (isOpen_setOfPred_mapsTo ha isOpen_Iio)).inter (isOpen_setOfPred_mapsTo hb isOpen_Ioi)
  have hd : Dense (range (test X)) := denseRange_denseSeq _
  obtain ⟨_, ⟨j, rfl⟩, ⟨⟨hx, hy⟩, hA⟩, hB⟩ :=
    hd.exists_mem_open ho ⟨f, ⟨⟨hfx, hfy⟩, hfa⟩, hfb⟩
  exact ⟨j, hx, hy, fun _ h ↦ hA h, fun _ h ↦ hB h⟩

end TopologyByExample.UniversalHI
