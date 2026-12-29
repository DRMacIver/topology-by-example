/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwistedTorus.BaseCells
public import TopologyByExample.Theorems.FlatBundle.CellCount

/-!
# Gluing finitely many copies of a CW complex along cells

Suppose the identifications never change the point in the original
complex. Suppose also that identifying two copies at one point of an
open cell identifies them on that entire cell. Use one copy of a cell
for each distinct image of its centre.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CellGluing

open Set Topology Metric TwistedTorus

variable {X Y ι : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [cw : CWComplex (univ : Set X)] (f : ι → C(X, Y))

/-- The map from a characteristic disk in the common complex. -/
def disk (b : BaseCell X) : (Fin b.1 → ℝ) → X := cw.map b.1 b.2

/-- The different copies agree throughout an open cell if they agree at one point. -/
def AlongCells : Prop :=
  ∀ (i j : ι) (b : BaseCell X) (x y : Fin b.1 → ℝ), x ∈ ball 0 1 → y ∈ ball 0 1 →
    f i (disk b x) = f j (disk b x) → f i (disk b y) = f j (disk b y)

/-- An original cell and one of its centre images. -/
abbrev Label := Σ b : BaseCell X, range fun i ↦ f i (disk b 0)

theorem finite [Finite ι] [Finite (BaseCell X)] : Finite (Label f) := by
  have hs (b : BaseCell X) : Finite (range fun i ↦ f i (disk b 0)) :=
    (finite_range _).to_subtype
  infer_instance

/-- A representative mapping the centre to its specified image. -/
def rep (a : Label f) : ι := a.2.property.choose

theorem rep_eq (a : Label f) : f (rep f a) (disk a.1 0) = a.2.val :=
  a.2.property.choose_spec

/-- A characteristic map followed by a chosen copy of the gluing map. -/
def chart (a : Label f) : (Fin a.1.1 → ℝ) → Y := f (rep f a) ∘ disk a.1

theorem chart_cont (a : Label f) : ContinuousOn (chart f a) (closedBall 0 1) :=
  (f _).continuous.comp_continuousOn (cw.continuousOn _ _)

variable (rigid : ∀ i j x y, f i x = f j y → x = y)
  (along : AlongCells f) (onto : ∀ y, ∃ i x, f i x = y)

include rigid in
theorem chart_inj (a : Label f) : InjOn (chart f a) (ball 0 1) := by
  intro x hx y hy he
  exact (cw.map a.1.1 a.1.2).injOn (by rw [cw.source_eq]; exact hx)
    (by rw [cw.source_eq]; exact hy) (rigid _ _ _ _ he)

include rigid along in
theorem chart_same (a b : Label f) (x : Fin a.1.1 → ℝ) (y : Fin b.1.1 → ℝ)
    (hx : x ∈ ball 0 1) (hy : y ∈ ball 0 1) (he : chart f a x = chart f b y) :
    a = b := by
  obtain ⟨u, p⟩ := a
  obtain ⟨v, q⟩ := b
  have h : disk u x = disk v y := rigid _ _ _ _ he
  have huv : u = v := CWComplex.eq_of_not_disjoint_openCell
    (C := (univ : Set X)) (j := u.2) (i := v.2)
    (not_disjoint_iff.mpr ⟨_, ⟨x, hx, h⟩, ⟨y, hy, rfl⟩⟩)
  subst v
  apply congrArg (Sigma.mk u)
  apply Subtype.ext
  change (⟨u, p⟩ : Label f).2.val = (⟨u, q⟩ : Label f).2.val
  rw [← rep_eq, ← rep_eq]
  apply along _ _ u x 0 hx (mem_ball_self zero_lt_one)
  change f (rep f ⟨u, p⟩) (disk u x) = f (rep f ⟨u, q⟩) (disk u y) at he
  rwa [← h] at he

include along onto in
theorem chart_onto (y : Y) : ∃ a x, x ∈ ball 0 1 ∧ chart f a x = y := by
  obtain ⟨i, z, rfl⟩ := onto y
  obtain ⟨n, b, x, hx, he⟩ := mem_iUnion₂.mp
    (show z ∈ ⋃ n, ⋃ b : RelCWComplex.cell (univ : Set X) n, RelCWComplex.openCell n b by
      rw [CWComplex.iUnion_openCell_eq_complex]; trivial)
  let a : Label f := ⟨⟨n, b⟩, _, mem_range_self i⟩
  refine ⟨a, x, hx, ?_⟩
  rw [← he]
  exact along (rep f a) i a.1 0 x (mem_ball_self zero_lt_one) hx (rep_eq f a)

include rigid in
theorem chart_lower [T2Space X] (a b : Label f) (x : Fin a.1.1 → ℝ) (y : Fin b.1.1 → ℝ)
    (hx : x ∈ sphere 0 1) (hy : y ∈ ball 0 1) (he : chart f a x = chart f b y) :
    b.1.1 < a.1.1 := by
  have h : disk a.1 x = disk b.1 y := rigid _ _ _ _ he
  have hs := CWComplex.cellFrontier_subset_skeletonLT (C := (univ : Set X)) a.1.1 a.1.2
    ⟨x, hx, rfl⟩
  by_contra! hle
  have hd := RelCWComplex.disjoint_skeletonLT_openCell (C := (univ : Set X)) (j := b.1.2)
    (show (a.1.1 : ENat) ≤ b.1.1 by exact_mod_cast hle)
  exact disjoint_left.mp hd hs ⟨y, hy, h.symm⟩

variable [Finite ι] [CompactSpace X]

omit cw in
include onto in
theorem compact : CompactSpace Y := by
  have hr : (⋃ i, range (f i)) = univ := eq_univ_of_forall fun y ↦ mem_iUnion.mpr (onto y)
  constructor
  rw [← hr]
  exact isCompact_iUnion fun i ↦ isCompact_range (f i).continuous

include rigid along onto in
/-- A finite quotient obtained by matching copies only along entire
open cells has a CW structure. -/
theorem assemble [T2Space X] [T2Space Y] : CWComplexSpace Y := by
  have : Finite (BaseCell X) :=
    CWComplex.finite_iff_finite_cells.mp CWComplexes.cw_compact_finiteCells
  have := finite f
  let := Fintype.ofFinite (Label f)
  exact (FlatBundle.count (fun a : Label f ↦ a.1.1) (chart f)
    (chart_cont f) (chart_inj f rigid) (chart_same f rigid along)
    (chart_onto f along onto) (chart_lower f rigid)).1

end TopologyByExample.CellGluing
