/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UnknotVanMill
public import TopologyByExample.Theorems.UnknotSegments
import Mathlib.Tactic.Linarith

/-!
# Joining two deleted cubes inside a box

Join a point of each of two deleted cubes by two straight segments. Keep one
common zero coordinate fixed and take the intermediate point positive in all other
coordinates. The connecting set then avoids the positive part of the cube and
meets no further deleted cube.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology unitInterval

namespace TopologyByExample.VanMillCubes

open TopologyByExample.Unknot

/-- The index set of the original disjoint copies. -/
abbrev Index := ℕ × ℕ

/-- The deleted cube of a given index. -/
def block (i : Index) : Set Cube := range (copy i)

/-- A distinguished point in each deleted cube. -/
def root (i : Index) : Cube := copy i (fun _ ↦ 0)

theorem mem_block (i) : root i ∈ block i := mem_range_self _

theorem root_injective : Injective root := by
  intro i j hij
  by_contra h
  exact disjoint_left.mp (pairwiseDisjoint_range_copy h) (mem_block i) (hij.symm ▸ mem_block j)

/-- Every point of a removed cube has a tail of zero coordinates at multiples of three. -/
theorem zero_in_block {i : Index} {x : Cube} (hx : x ∈ block i) {n : ℕ} (hn : i.2 ≤ n) :
    x (3 * n) = 0 := by
  obtain ⟨y, rfl⟩ := hx
  simp only [copy, ContinuousMap.coe_mk, show ¬3 * n < 3 * i.2 by omega, ↓reduceIte,
    Nat.mul_mod_right]

theorem positive_subset : positive ⊆ remainder := by
  intro x hx
  refine mem_iInter.mpr fun i hi ↦ ?_
  have hz := hx (3 * i.2)
  rw [zero_in_block hi le_rfl, Set.Icc.coe_zero] at hz
  exact lt_irrefl _ hz

theorem block_missing {i : Index} {x : Cube} (hx : x ∈ block i) : x ∉ remainder :=
  fun h ↦ mem_iInter.mp h i hx

private theorem along {x y : Cube} {k : ℕ} (hx : x k = 0) (hy : y k = 0)
    (hz : ∀ i, i ≠ k → 0 < (y i : ℝ)) (t : I) :
    line x y t ∉ positive ∧ (line x y t = x ∨ line x y t ∈ remainder) := by
  constructor
  · intro h
    have h' := h k
    simp [line, hx, hy] at h'
  by_cases ht : t = 0
  · exact Or.inl (ht ▸ line_zero x y)
  refine Or.inr (mem_iInter.mpr fun i hi ↦ ?_)
  let n := k + i.2 + 1
  have hn : 3 * n ≠ k := by unfold n; omega
  have ht' := t.property.1.lt_of_ne (coe_ne_zero.mpr ht).symm
  have hp : 0 < (line x y t (3 * n) : ℝ) := add_pos_of_nonneg_of_pos
    (mul_nonneg (sub_nonneg.mpr t.property.2) (x _).property.1) (mul_pos ht' (hz _ hn))
  rw [zero_in_block hi (show i.2 ≤ n by unfold n; omega), Set.Icc.coe_zero] at hp
  exact lt_irrefl _ hp

/-- Join two roots without leaving a prescribed box or meeting any other deleted
cube. Every point of the connecting set has at least one zero coordinate. -/
theorem join_roots {i j : Index} {D : Finset ℕ} {ε : ℝ} (hε : 0 < ε)
    (h : Close D ε (root j) (root i)) :
    ∃ C : Set Cube, IsCompact C ∧ IsPreconnected C ∧ root i ∈ C ∧ root j ∈ C ∧
      ∀ x ∈ C, Close D ε x (root i) ∧ x ∉ positive ∧
        (x = root i ∨ x = root j ∨ x ∈ remainder) := by
  let k := 3 * (max i.2 j.2)
  have hi : root i k = 0 := zero_in_block (mem_block i) (le_max_left _ _)
  have hj : root j k = 0 := zero_in_block (mem_block j) (le_max_right _ _)
  obtain ⟨w, hw, hw'⟩ := dense_positive.inter_nhds_nonempty
    ((isOpen_close continuous_id continuous_const D ε).mem_nhds (Close.refl D hε (root i)))
  let z := update w k (0 : I)
  have hz : z k = 0 := update_self _ _ _
  have hzp (l) (hl : l ≠ k) : 0 < (z l : ℝ) := by
    simpa only [z, update_of_ne hl] using hw l
  have hzc : Close D ε z (root i) := by
    intro l hl
    by_cases h' : l = k
    · simpa [h', hz, hi]
    simpa only [z, update_of_ne h', id_eq] using hw' l hl
  have hc (x : Cube) : Continuous (line x z) :=
    continuous_line continuous_const continuous_const continuous_id
  refine ⟨range (line (root i) z) ∪ range (line (root j) z),
    (isCompact_range (hc _)).union (isCompact_range (hc _)),
    (isPreconnected_range (hc _)).union z ⟨1, line_one _ _⟩ ⟨1, line_one _ _⟩
      (isPreconnected_range (hc _)), Or.inl ⟨0, line_zero _ _⟩, Or.inr ⟨0, line_zero _ _⟩, ?_⟩
  rintro _ (⟨t, rfl⟩ | ⟨t, rfl⟩)
  · obtain ⟨hn, hm⟩ := along hi hz hzp t
    exact ⟨line_close (Close.refl D hε _) hzc t, hn, hm.imp_right Or.inr⟩
  · obtain ⟨hn, hm⟩ := along hj hz hzp t
    exact ⟨line_close h hzc t, hn, Or.inr hm⟩

/-- Separate infinitely many dense subfamilies by coding an integer in the
length of the retained prefix. -/
def code (p : Index) := (p.2 - 1).unpair.1

/-- A copy of any specified code may be chosen uniformly close to a map. -/
theorem choose_block (m : ℕ) (f : C(Cube, Cube)) (D : Finset ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∃ p : Index, p.2 ≠ 0 ∧ code p = m ∧ ∀ x, Close D ε (copy p x) (f x) := by
  have hd : DenseRange denseMap := TopologicalSpace.denseRange_denseSeq _
  obtain ⟨_, hg, n, rfl⟩ := mem_closure_iff_nhds.mp (hd f) _ (mem_nhds_close (D := D) hε)
  obtain ⟨k, hk⟩ := D.exists_nat_subset_range
  refine ⟨(n, Nat.pair m k + 1), Nat.succ_ne_zero _, by simp [code], fun x i hi ↦ ?_⟩
  have hl : i < 3 * (Nat.pair m k + 1) := by
    have := Nat.right_le_pair m k
    have := Finset.mem_range.mp (hk hi)
    omega
  simpa only [copy, ContinuousMap.coe_mk, ite_eq_left hl] using hg x i hi

/-- A positive tolerance tending to zero. -/
def gauge (n : ℕ) : ℝ := 1 / ((n : ℝ) + 1)

theorem gauge_pos (n) : 0 < gauge n := by unfold gauge; positivity

theorem gauge_tendsto : Tendsto gauge atTop (𝓝 0) :=
  tendsto_one_div_add_atTop_nhds_zero_nat

/-- Bounds on increasingly many coordinates eventually imply any fixed
finite-coordinate bound. -/
theorem close_eventually (D : Finset ℕ) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n in atTop, ∀ x y : Cube, Close (Finset.range n) (gauge n) x y → Close D ε x y := by
  obtain ⟨k, hk⟩ := D.exists_nat_subset_range
  filter_upwards [eventually_ge_atTop k, gauge_tendsto.eventually (gt_mem_nhds hε)] with n hn hn'
  exact fun _ _ h ↦ h.mono (hk.trans (Finset.range_mono hn)) hn'.le

end TopologyByExample.VanMillCubes
