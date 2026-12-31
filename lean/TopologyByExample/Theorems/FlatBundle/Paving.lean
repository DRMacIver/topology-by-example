/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.PavingProduct
import TopologyByExample.Theorems.CWFixedPoints.Assembly.FromCW

/-!
# Finite pavings of compact CW complexes

Extend the characteristic disks to the ambient Euclidean spaces by a
radial retraction. Give each point the dimension of its unique open
cell. This supplies the dimension function required for a paving.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CWOctagon

open Set Metric Topology FixedPointIndex FixedPointIndex.ClassicalCells CWComplexes

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem unique_cell [W : CWComplex (univ : Set X)] (x : X) :
    ∃! b : Σ n, W.cell n, x ∈ cwOpenCell b.1 b.2 := by
  have h := (CWComplex.iUnion_openCell_eq_complex (C := (univ : Set X))).ge (mem_univ x)
  obtain ⟨n, i, hi⟩ := mem_iUnion₂.mp h
  exact ⟨⟨n, i⟩, hi, fun b hb ↦ CWComplex.eq_of_not_disjoint_openCell
    (C := (univ : Set X)) (j := b.2) (i := i) (not_disjoint_iff.mpr ⟨x, hb, hi⟩)⟩

private theorem unique_disk [W : CWComplex (univ : Set X)] {n : ℕ} (i : W.cell n)
    (x : Fin n → ℝ) (hx : x ∈ ball 0 1) (y : Fin n → ℝ) (hy : y ∈ closedBall 0 1)
    (he : disk i y = disk i x) : y = x := by
  rcases (mem_closedBall.mp hy).lt_or_eq with h | h
  · exact disk_inj i h hx he
  obtain ⟨m, hm, j, hj⟩ := below i ⟨y, h, he⟩
  have hi : disk i x ∈ cwOpenCell n i := (disk_image i).le (mem_image_of_mem _ hx)
  exact (disjoint_left.mp (ClassicalCells.disjoint hm.ne') hi hj).elim

/-- Every compact CW complex has a paving by finitely many tiles. -/
theorem exists_paved (X : Type) [TopologicalSpace X] [CompactSpace X] [CWComplexSpace X] :
    ∃ d : X → ℕ, Paved d := by
  have := CWComplexSpace.t2 (X := X)
  let W := Classical.choice (CWComplexSpace.cw (X := X))
  let B := Σ n, W.cell n
  have hB : Finite B := CWComplex.finite_iff_finite_cells.mp cw_compact_finiteCells
  let d (x : X) := (unique_cell x).exists.choose.1
  have hd {n : ℕ} {i : W.cell n} {x : X} (hx : x ∈ cwOpenCell n i) : d x = n :=
    congrArg Sigma.fst ((unique_cell x).unique (unique_cell x).exists.choose_spec
      (show x ∈ cwOpenCell (⟨n, i⟩ : B).1 (⟨n, i⟩ : B).2 from hx))
  let t (b : B) : Tile d :=
    { piece := ⟨b.1, disk b.2, unique_disk b.2⟩
      level := fun _ h ↦ hd ((disk_image b.2).le h)
      lower := by
        intro x h
        obtain ⟨m, hm, i, hi⟩ := below b.2 h
        exact (hd hi).trans_lt hm }
  refine ⟨d, B, hB, t, fun x ↦ ?_⟩
  change ∃! b : B, x ∈ disk b.2 '' ball 0 1
  simp only [disk_image]
  exact unique_cell x

/-- A homeomorphism transports a finite paving. -/
theorem Paved.homeomorph {d : X → ℕ} (h : Paved d) (f : Y ≃ₜ X) :
    Paved (d ∘ f) := by
  obtain ⟨ι, hι, t, ht⟩ := h
  let u (i : ι) := (t i).embed (e := d ∘ f) f.symm.toContinuousMap
    f.symm.injective (fun x ↦ congrArg d (f.apply_symm_apply x))
  have hu (i : ι) (y : Y) : y ∈ (u i).piece.cell ↔ f y ∈ (t i).piece.cell := by
    rw [show (u i).piece.cell = f.symm '' (t i).piece.cell from Tile.embed_cell (t i)]
    constructor
    · rintro ⟨x, hx, rfl⟩
      simpa using hx
    exact fun hy ↦ ⟨f y, hy, f.symm_apply_apply y⟩
  exact ⟨ι, hι, u, fun y ↦ by simp only [hu]; exact ht (f y)⟩

end TopologyByExample.CWOctagon
