/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Tactic

/-!
# A connected relation on the simple triod

The relation is a polygonal path in the square of the triod. Positions are recorded on a grid
in quarter units. Its blue coordinate covers all three arms. Its red coordinate misses the
upper endpoint, and the path avoids its reflection across the diagonal.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2472

open HoustonAndNadlerContinua (simpleTriodSet)

private abbrev Point := ℤ × ℤ
private abbrev PairPos := Point × Point
private abbrev Box := PairPos × PairPos

private def horiz (a b : ℤ) : Point × Point := ((a, 0), (b, 0))

private def vert (a b : ℤ) : Point × Point := ((0, a), (0, b))

private def box (red blue : Point × Point) : Box := ((red.1, blue.1), (red.2, blue.2))

-- Consecutive boxes meet. In a box only one token moves, along one straight arm.
private def route : Fin 13 → Box := ![
  box (horiz (-2) (-2)) (horiz (-4) (-3)),
  box (horiz (-2) (-1)) (horiz (-3) (-3)),
  box (horiz (-1) (-1)) (horiz (-3) (-2)),
  box (horiz (-1) 0) (horiz (-2) (-2)),
  box (horiz 0 0) (horiz (-2) (-1)),
  box (vert 0 1) (horiz (-1) (-1)),
  box (vert 1 1) (horiz (-1) 4),
  box (vert 0 1) (horiz 2 2),
  box (horiz (-2) 0) (horiz 2 2),
  box (horiz (-2) (-2)) (horiz 1 2),
  box (horiz (-4) (-2)) (horiz 1 1),
  box (horiz (-4) (-4)) (horiz 0 1),
  box (horiz (-4) (-4)) (vert 0 4)]

private def withinArms (a b : Point) : Prop :=
  (a.2 = 0 ∧ b.2 = 0 ∧ -4 ≤ a.1 ∧ b.1 ≤ 4) ∨
  (a.1 = 0 ∧ b.1 = 0 ∧ 0 ≤ a.2 ∧ b.2 ≤ 4)

private instance (a b : Point) : Decidable (withinArms a b) := by
  unfold withinArms
  infer_instance

private theorem route_valid (i : Fin 13) :
    (route i).1 ≤ (route i).2 ∧
      withinArms (route i).1.1 (route i).2.1 ∧ withinArms (route i).1.2 (route i).2.2 := by
  decide +revert

private noncomputable def scale (a : Point) : ℝ × ℝ := (a.1 / 4, a.2 / 4)

private theorem scale_le {a b : Point} : scale a ≤ scale b ↔ a ≤ b := by
  norm_num [scale, Prod.le_def, div_le_div_iff_of_pos_right]

private noncomputable def grid (a : PairPos) := (scale a.1, scale a.2)

private theorem grid_le {a b : PairPos} : grid a ≤ grid b ↔ a ≤ b := by
  exact and_congr scale_le scale_le

private noncomputable def segmentBox (i : Fin 13) := Icc (grid (route i).1) (grid (route i).2)

private noncomputable def pathSet := ⋃ i, segmentBox i

private theorem inside {a b : Point} (h : withinArms a b) {x : ℝ × ℝ}
    (hl : scale a ≤ x) (hu : x ≤ scale b) : x ∈ simpleTriodSet := by
  rcases a with ⟨ax, ay⟩
  rcases b with ⟨bx, by'⟩
  rcases x with ⟨x, y⟩
  change (0 ≤ x ∧ x ≤ 1 ∧ y = 0) ∨ (-1 ≤ x ∧ x ≤ 0 ∧ y = 0) ∨
    (x = 0 ∧ 0 ≤ y ∧ y ≤ 1)
  change (ax : ℝ) / 4 ≤ x ∧ (ay : ℝ) / 4 ≤ y at hl
  change x ≤ (bx : ℝ) / 4 ∧ y ≤ (by' : ℝ) / 4 at hu
  rcases h with ⟨rfl, rfl, ha, hb⟩ | ⟨rfl, rfl, ha, hb⟩
  · have hax : (-4 : ℝ) ≤ ax := by exact_mod_cast ha
    have hbx : (bx : ℝ) ≤ 4 := by exact_mod_cast hb
    by_cases hx : 0 ≤ x
    · left; push_cast at *; exact ⟨hx, by linarith, by linarith⟩
    · right; left; push_cast at *; exact ⟨by linarith, le_of_not_ge hx, by linarith⟩
  · have hay : (0 : ℝ) ≤ ay := by exact_mod_cast ha
    have hby : (by' : ℝ) ≤ 4 := by exact_mod_cast hb
    right; right; push_cast at *; exact ⟨by linarith, by linarith, by linarith⟩

private theorem triod_pair {p} (hp : p ∈ pathSet) :
    p.1 ∈ simpleTriodSet ∧ p.2 ∈ simpleTriodSet := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  have h := route_valid i
  exact ⟨inside h.2.1 hi.1.1 hi.2.1, inside h.2.2 hi.1.2 hi.2.2⟩

private theorem path_connected : IsConnected pathSet := by
  apply IsConnected.iUnion_of_chain
  · intro i
    have h := grid_le.mpr (route_valid i).1
    change IsConnected (Icc _ _)
    rw [← Icc_prod_Icc, ← Icc_prod_Icc, ← Icc_prod_Icc]
    exact ((isConnected_Icc h.1.1).prod (isConnected_Icc h.1.2)).prod
      ((isConnected_Icc h.2.1).prod (isConnected_Icc h.2.2))
  · intro i
    let j := Order.succ i
    have h : (route i).1 ⊔ (route j).1 ≤ (route i).2 ⊓ (route j).2 := by
      change (route i).1 ⊔ (route (Order.succ i)).1 ≤
        (route i).2 ⊓ (route (Order.succ i)).2
      decide +revert
    refine ⟨grid ((route i).1 ⊔ (route j).1), ?_, ?_⟩
    · exact ⟨grid_le.mpr le_sup_left, grid_le.mpr (h.trans inf_le_left)⟩
    · exact ⟨grid_le.mpr le_sup_right, grid_le.mpr (h.trans inf_le_right)⟩

private theorem path_no_swap {p} (hp : p ∈ pathSet) (hq : p.swap ∈ pathSet) : False := by
  obtain ⟨i, hi⟩ := mem_iUnion.mp hp
  obtain ⟨j, hj⟩ := mem_iUnion.mp hq
  have bad : ∀ i j : Fin 13, ¬ ((route i).1 ≤ (route j).2.swap ∧
      (route j).1 ≤ (route i).2.swap) := by decide
  apply bad i j
  exact ⟨grid_le.mp ⟨hi.1.1.trans hj.2.2, hi.1.2.trans hj.2.1⟩,
    grid_le.mp ⟨hj.1.1.trans hi.2.2, hj.1.2.trans hi.2.1⟩⟩

private theorem blue_covered (p : simpleTriodSet) :
    ∃ i : Fin 13, scale (route i).1.2 ≤ p.val ∧ p.val ≤ scale (route i).2.2 := by
  obtain ⟨⟨x, y⟩, hx⟩ := p
  change ∃ i, scale (route i).1.2 ≤ (x, y) ∧ (x, y) ≤ scale (route i).2.2
  change (0 ≤ x ∧ x ≤ 1 ∧ y = 0) ∨ (-1 ≤ x ∧ x ≤ 0 ∧ y = 0) ∨
    (x = 0 ∧ 0 ≤ y ∧ y ≤ 1) at hx
  rcases hx with ⟨h₁, h₂, rfl⟩ | ⟨h₁, h₂, rfl⟩ | ⟨rfl, h₁, h₂⟩
  · refine ⟨6, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind
  · by_cases h₃ : x ≤ -3 / 4
    · refine ⟨0, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    by_cases h₄ : x ≤ -2 / 4
    · refine ⟨2, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    by_cases h₅ : x ≤ -1 / 4
    · refine ⟨4, ?_⟩
      norm_num [route, box, horiz, vert, scale, Prod.le_def]
      grind
    refine ⟨6, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind
  · refine ⟨12, ?_⟩
    norm_num [route, box, horiz, vert, scale, Prod.le_def]
    grind

/-- An oriented continuum in the square of the triod covers all blue positions, omits a
red endpoint, and is disjoint from its coordinate transpose. -/
theorem triod_relation :
    ∃ (K : Set (simpleTriodSet × simpleTriodSet)) (o : simpleTriodSet),
      IsCompact K ∧ IsConnected K ∧ (∀ y, ∃ x, (x, y) ∈ K) ∧
      (∀ p ∈ K, p.1 ≠ o) ∧ (∀ p ∈ K, p.swap ∉ K) := by
  let v (p : simpleTriodSet × simpleTriodSet) := (p.1.val, p.2.val)
  let K := v ⁻¹' pathSet
  have he : IsEmbedding v := IsEmbedding.subtypeVal.prodMap IsEmbedding.subtypeVal
  have hcover : v '' K = pathSet := by
    apply Subset.antisymm (image_preimage_subset _ _)
    intro p hp
    exact ⟨(⟨p.1, (triod_pair hp).1⟩, ⟨p.2, (triod_pair hp).2⟩), hp, rfl⟩
  let o : simpleTriodSet := ⟨(0, 1), Or.inr (Or.inr ⟨rfl, zero_le_one, le_rfl⟩)⟩
  refine ⟨K, o, ?_, ?_, ?_, ?_, fun _ hp hsw => path_no_swap hp hsw⟩
  · rw [he.isCompact_iff, hcover]
    exact isCompact_iUnion fun _ => isCompact_Icc
  · refine ⟨?_, he.isInducing.isPreconnected_image.mp (hcover ▸ path_connected.isPreconnected)⟩
    obtain ⟨p, hp⟩ := path_connected.nonempty
    rw [← hcover] at hp
    obtain ⟨q, hq, -⟩ := hp
    exact ⟨q, hq⟩
  · intro y
    obtain ⟨i, hl, hu⟩ := blue_covered y
    let x := scale (route i).1.1
    have h := (grid_le.mpr (route_valid i).1).1
    have hp : (x, y.val) ∈ pathSet := mem_iUnion.mpr ⟨i, ⟨⟨le_rfl, hl⟩, ⟨h, hu⟩⟩⟩
    exact ⟨⟨x, (triod_pair hp).1⟩, hp⟩
  · rintro ⟨x, y⟩ hp rfl
    obtain ⟨i, hi⟩ := mem_iUnion.mp hp
    have bound : ∀ j : Fin 13, (route j).2.1.2 ≤ 1 := by decide
    have hb : (((route i).2.1.2 : ℤ) : ℝ) ≤ 1 := by exact_mod_cast bound i
    have hu := hi.2.1.2
    change 1 ≤ (((route i).2.1.2 : ℤ) : ℝ) / 4 at hu
    linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp2472
