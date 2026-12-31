/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PavingProduct
public import TopologyByExample.Spaces.Octagon.BridgeOpen

/-!
# Cell structure of a double mapping cylinder

In addition to the cells at the ends, there is a prism for each cell of
the common domain. Its two faces map to lower dimensions by cellularity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open FixedPointIndex

namespace Tile

/-- Affine coordinates on the one-dimensional disk, clipped to the unit interval. -/
def affine : C((Fin 1 → ℝ), I) :=
  ⟨fun x ↦ Set.projIcc 0 1 zero_le_one (Line.coord x),
    continuous_projIcc.comp Line.coord.continuous⟩

theorem affine_val {x : Fin 1 → ℝ} (hx : x ∈ closedBall 0 1) :
    (affine x).val = Line.coord x :=
  congrArg Subtype.val (Set.projIcc_of_mem zero_le_one ((Line.closed_iff _).mp hx))

/-- Dimensions of the three standard cells of an interval. -/
def intervalLevel (s : I) := if 0 < s ∧ s < 1 then 1 else 0

/-- The open one-cell of the interval. -/
def interval : Tile intervalLevel where
  piece := ⟨1, affine, by
    intro x hx y hy he
    apply Line.coord.injective
    rw [← affine_val hy, ← affine_val (ball_subset_closedBall hx), he]⟩
  level := by
    rintro _ ⟨x, hx, rfl⟩
    have h : (affine x).val ∈ Ioo (0 : ℝ) 1 := by
      rw [affine_val (ball_subset_closedBall hx)]
      exact (Line.ball_iff _).mp hx
    exact ite_eq_left h
  lower := by
    rintro _ ⟨x, hx, rfl⟩
    have h : (affine x).val = 0 ∨ (affine x).val = 1 := by
      rw [affine_val (sphere_subset_closedBall hx)]
      exact (Line.sphere_iff _).mp hx
    have h' : ¬(0 < affine x ∧ affine x < 1) := fun h' ↦
      h.elim (fun e ↦ h'.1.ne' (Subtype.ext e)) (fun e ↦ h'.2.ne (Subtype.ext e))
    exact (ite_eq_right h').trans_lt Nat.zero_lt_one

theorem interval_cell (s : I) : s ∈ interval.piece.cell ↔ 0 < s ∧ s < 1 := by
  constructor
  · rintro ⟨x, hx, rfl⟩
    change (affine x).val ∈ Ioo (0 : ℝ) 1
    rw [affine_val (ball_subset_closedBall hx)]
    exact (Line.ball_iff _).mp hx
  intro h
  obtain ⟨x, hx, he⟩ := (show s.val ∈ Line.coord '' ball 0 1 from
    Line.image_ball.symm ▸ (show s.val ∈ Ioo (0 : ℝ) 1 from h))
  exact ⟨x, hx, Subtype.ext ((affine_val (ball_subset_closedBall hx)).trans he)⟩

end Tile


namespace Bridge

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]
  {f : C(A, X)} {g : C(A, Y)} {d : A → ℕ} {l : X → ℕ} {r : Y → ℕ}

/-- The cells of the cylinder interior are prisms. -/
def level (d : A → ℕ) (l : X → ℕ) (r : Y → ℕ) : Bridge f g → ℕ
  | left x => l x
  | right y => r y
  | mid _ a => 1 + d a

variable (hf : ∀ a, l (f a) ≤ d a) (hg : ∀ a, r (g a) ≤ d a)

include hf hg in
theorem level_line (t : I) (a : A) :
    level d l r (line f g t a) ≤ Tile.intervalLevel t + d a := by
  by_cases h : t = 0
  · subst t
    rw [line_zero]
    exact (hf a).trans (Nat.le_add_left _ _)
  by_cases h' : t = 1
  · subst t
    rw [line_one]
    exact (hg a).trans (Nat.le_add_left _ _)
  let s : Ioo (0 : I) 1 :=
    ⟨t, lt_of_le_of_ne unitInterval.nonneg' (Ne.symm h), lt_of_le_of_ne unitInterval.le_one' h'⟩
  rw [show line f g t a = mid s a from line_mid f g s a, level, Tile.intervalLevel,
    ite_eq_left (show 0 < t ∧ t < 1 from s.property)]

/-- A cell of the gluing space times the open interval. -/
def prism (t : Tile d) : Tile (level (f := f) (g := g) d l r) :=
  (Tile.interval.prod t).image (tube f g)
    (by
      rintro ⟨s, a⟩ h ⟨u, b⟩ - he
      rw [Tile.prod_cell] at h
      have hs := (Tile.interval_cell s).mp h.1
      change line f g u b = line f g s a at he
      obtain rfl : u = s := by simpa only [height_line] using congrArg height he
      exact Prod.ext rfl (line_injective hs.1.ne' hs.2.ne he))
    (by
      rintro ⟨s, a⟩ h
      rw [Tile.prod_cell] at h
      have hs := (Tile.interval_cell s).mp h.1
      rw [tube_apply, show line f g s a = mid ⟨s, hs⟩ a from line_mid f g ⟨s, hs⟩ a,
        level, prodLevel, Tile.intervalLevel, ite_eq_left hs])
    (fun p h ↦ lt_of_le_of_lt (level_line hf hg p.1 p.2) ((Tile.interval.prod t).lower p h))

theorem prism_cell (t : Tile d) (z : Bridge f g) :
    z ∈ (prism hf hg t).piece.cell ↔ ∃ s a, a ∈ t.piece.cell ∧ mid s a = z := by
  have h : (prism hf hg t).piece.cell = tube f g '' (Tile.interval.prod t).piece.cell := by
    rw [Piece.cell, Piece.cell, image_image]
    rfl
  rw [h, Tile.prod_cell]
  constructor
  · rintro ⟨⟨s, a⟩, ⟨hs, ha⟩, rfl⟩
    exact ⟨⟨s, (Tile.interval_cell _).mp hs⟩, a, ha, (line_mid _ _ _ _).symm⟩
  rintro ⟨s, a, ha, rfl⟩
  exact ⟨(s, a), ⟨(Tile.interval_cell _).mpr s.property, ha⟩, line_mid _ _ _ _⟩


include hf hg in
theorem paved (hd : Paved d) (hl : Paved l) (hr : Paved r) :
    Paved (level (f := f) (g := g) d l r) := by
  obtain ⟨ι, hι, a, ha⟩ := hd
  obtain ⟨κ, hκ, x, hx⟩ := hl
  obtain ⟨μ, hμ, y, hy⟩ := hr
  let D := level (f := f) (g := g) d l r
  let L (i : κ) := (x i).embed (e := D) (first f g) (fun _ _ h ↦ left.inj h) (fun _ ↦ rfl)
  let R (i : μ) := (y i).embed (e := D) (last f g) (fun _ _ h ↦ right.inj h) (fun _ ↦ rfl)
  let T : κ ⊕ μ ⊕ ι → Tile D := Sum.elim L (Sum.elim R fun i ↦ prism hf hg (a i))
  have hL (k : κ) : (T (.inl k)).piece.cell = left '' (x k).piece.cell := by
    rw [Piece.cell, Piece.cell, image_image]
    rfl
  have hR (k : μ) : (T (.inr (.inl k))).piece.cell = right '' (y k).piece.cell := by
    rw [Piece.cell, Piece.cell, image_image]
    rfl
  have hT (k : ι) (z : Bridge f g) :
      z ∈ (T (.inr (.inr k))).piece.cell ↔ ∃ s b, b ∈ (a k).piece.cell ∧ mid s b = z :=
    prism_cell hf hg (a k) z
  refine ⟨κ ⊕ μ ⊕ ι, inferInstance, T, fun z ↦ ?_⟩
  cases z with
  | left u =>
    obtain ⟨i, hi, hi'⟩ := hx u
    refine ⟨.inl i, ?_, ?_⟩
    · simp only [hL]
      exact mem_image_of_mem left hi
    rintro (j | (j | j)) hj
    · simp only [hL, mem_image, left.injEq, exists_eq_right] at hj
      exact congrArg Sum.inl (hi' _ hj)
    · simp only [hR, mem_image, reduceCtorEq, and_false, exists_false] at hj
    simp only [hT, reduceCtorEq, and_false, exists_false] at hj
  | right u =>
    obtain ⟨i, hi, hi'⟩ := hy u
    refine ⟨.inr (.inl i), ?_, ?_⟩
    · simp only [hR]
      exact mem_image_of_mem right hi
    rintro (j | (j | j)) hj
    · simp only [hL, mem_image, reduceCtorEq, and_false, exists_false] at hj
    · simp only [hR, mem_image, right.injEq, exists_eq_right] at hj
      exact congrArg (Sum.inr ∘ Sum.inl) (hi' _ hj)
    simp only [hT, reduceCtorEq, and_false, exists_false] at hj
  | mid s u =>
    obtain ⟨i, hi, hi'⟩ := ha u
    refine ⟨.inr (.inr i), (hT i _).mpr ⟨s, u, hi, rfl⟩, ?_⟩
    rintro (j | (j | j)) hj
    · simp only [hL, mem_image, reduceCtorEq, and_false, exists_false] at hj
    · simp only [hR, mem_image, reduceCtorEq, and_false, exists_false] at hj
    obtain ⟨_, _, hb, e⟩ := (hT _ _).mp hj
    obtain ⟨rfl, rfl⟩ := mid.inj e
    exact congrArg (Sum.inr ∘ Sum.inr) (hi' _ hb)

end Bridge

end TopologyByExample.CWOctagon
