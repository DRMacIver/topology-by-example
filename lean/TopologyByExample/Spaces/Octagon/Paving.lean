/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWFixedPoints.Assembly.Line

/-!
# Finite cell structures with prescribed dimensions

An integer-valued function on the space records the dimensions of the open
cells containing each point. A finite paving realizes such a function by
characteristic maps. This description keeps track of cellularity under
products, sums and gluing.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology Metric
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open FixedPointIndex

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A characteristic map realizing the given dimension on its interior. -/
structure Tile (d : X → ℕ) where
  /-- The characteristic map. -/
  piece : Piece X
  /-- Points of the interior have the prescribed dimension. -/
  level : ∀ x ∈ piece.cell, d x = piece.dim
  /-- Boundary points have strictly smaller dimension. -/
  lower : ∀ x ∈ piece.rim, d x < piece.dim

/-- A finite partition by the interiors of characteristic maps. -/
def Paved (d : X → ℕ) : Prop :=
  ∃ (ι : Type) (_ : Finite ι) (t : ι → Tile d), ∀ x : X, ∃! i, x ∈ (t i).piece.cell

namespace Tile

variable {d : X → ℕ} {e : Y → ℕ} (t : Tile d)

theorem bound {x : X} (hx : x ∈ t.piece.whole) : d x ≤ t.piece.dim := by
  obtain ⟨v, hv, rfl⟩ := hx
  rcases (mem_closedBall.mp hv).eq_or_lt with h | h
  · exact (t.lower _ ⟨v, h, rfl⟩).le
  exact (t.level _ ⟨v, h, rfl⟩).le

/-- Transport a cell by a map injective over its interior. -/
def image (k : C(X, Y)) (hi : ∀ x ∈ t.piece.cell, ∀ y ∈ t.piece.whole, k y = k x → y = x)
    (hc : ∀ x ∈ t.piece.cell, e (k x) = d x)
    (hr : ∀ x ∈ t.piece.rim, e (k x) < t.piece.dim) : Tile e where
  piece := ⟨t.piece.dim, k.comp t.piece.disk, fun x hx y hy h ↦
    t.piece.unique x hx y hy (hi _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩ h)⟩
  level := by
    rintro _ ⟨v, hv, rfl⟩
    exact (hc _ ⟨v, hv, rfl⟩).trans (t.level _ ⟨v, hv, rfl⟩)
  lower := by
    rintro _ ⟨v, hv, rfl⟩
    exact hr _ ⟨v, hv, rfl⟩

theorem image_cell {k : C(X, Y)} {hi hc hr} :
    (t.image (e := e) k hi hc hr).piece.cell = k '' t.piece.cell := by
  rw [Piece.cell, Piece.cell, image_image]
  rfl

/-- An embedding preserving all point dimensions transports any tile. -/
def embed (k : C(X, Y)) (hi : Injective k) (hd : ∀ x, e (k x) = d x) : Tile e :=
  t.image k (fun _ _ _ _ ↦ @hi _ _) (fun _ _ ↦ hd _)
    fun _ h ↦ (hd _).trans_lt (t.lower _ h)

theorem embed_cell {k : C(X, Y)} {hi hd} :
    (t.embed (e := e) k hi hd).piece.cell = k '' t.piece.cell :=
  t.image_cell

/-- A zero-dimensional tile. -/
def point (x : X) (h : d x = 0) : Tile d where
  piece := Piece.vertex x
  level := by rw [Piece.vertex_cell]; rintro _ rfl; exact h
  lower := by rw [Piece.vertex_rim]; simp

end Tile

namespace Paved

variable {d : X → ℕ}

theorem cw [Nonempty X] [T2Space X] (h : Paved d) : CWComplexSpace X := by
  obtain ⟨ι, hι, t, ht⟩ := h
  suffices CWComplexSpace (univ : Set X) from cwComplexSpace_of_homeomorph (Homeomorph.Set.univ X)
  refine Piece.cw (fun i ↦ (t i).piece) univ_nonempty ?_ ?_ ?_
  · intro i j h
    exact disjoint_left.mpr fun x hx hy ↦ h ((ht x).unique hx hy)
  · intro i x hx
    obtain ⟨j, hj, -⟩ := ht x
    refine ⟨j, (t j).level x hj ▸ (t i).lower x hx, ?_⟩
    exact image_mono ball_subset_closedBall hj
  intro x
  obtain ⟨i, hi, -⟩ := ht x
  exact iff_of_true (mem_univ _) ⟨i, image_mono ball_subset_closedBall hi⟩

theorem finite [Finite X] : Paved (fun _ : X ↦ 0) := by
  refine ⟨X, inferInstance, fun x ↦ .point x rfl, fun x ↦ ?_⟩
  simp [Tile.point, Piece.vertex_cell]

theorem sum {e : Y → ℕ} (hx : Paved d) (hy : Paved e) : Paved (Sum.elim d e) := by
  obtain ⟨ι, hι, t, ht⟩ := hx
  obtain ⟨κ, hκ, u, hu⟩ := hy
  let l : C(X, X ⊕ Y) := ⟨Sum.inl, continuous_inl⟩
  let r : C(Y, X ⊕ Y) := ⟨Sum.inr, continuous_inr⟩
  let a (i : ι) := (t i).embed (e := Sum.elim d e) l Sum.inl_injective (fun _ ↦ rfl)
  let b (i : κ) := (u i).embed (e := Sum.elim d e) r Sum.inr_injective (fun _ ↦ rfl)
  have ha (i : ι) : (a i).piece.cell = Sum.inl '' (t i).piece.cell := by
    rw [Piece.cell, Piece.cell, image_image]
    rfl
  have hb (j : κ) : (b j).piece.cell = Sum.inr '' (u j).piece.cell := by
    rw [Piece.cell, Piece.cell, image_image]
    rfl
  refine ⟨ι ⊕ κ, inferInstance, Sum.elim a b, fun z ↦ ?_⟩
  cases z with
  | inl x =>
    obtain ⟨i, hi, hi'⟩ := ht x
    refine ⟨.inl i, ?_, ?_⟩
    · simp only [Sum.elim_inl, ha]
      exact mem_image_of_mem _ hi
    rintro (j | j) hj
    · simp only [Sum.elim_inl, ha] at hj
      exact congrArg Sum.inl (hi' _ (Sum.inl_injective.mem_set_image.mp hj))
    simp only [Sum.elim_inr, hb] at hj
    obtain ⟨_, _, h⟩ := hj
    exact nomatch h
  | inr y =>
    obtain ⟨i, hi, hi'⟩ := hu y
    refine ⟨.inr i, ?_, ?_⟩
    · simp only [Sum.elim_inr, hb]
      exact mem_image_of_mem _ hi
    rintro (j | j) hj
    · simp only [Sum.elim_inl, ha] at hj
      obtain ⟨_, _, h⟩ := hj
      exact nomatch h
    simp only [Sum.elim_inr, hb] at hj
    exact congrArg Sum.inr (hi' _ (Sum.inr_injective.mem_set_image.mp hj))

end Paved

end TopologyByExample.CWOctagon
