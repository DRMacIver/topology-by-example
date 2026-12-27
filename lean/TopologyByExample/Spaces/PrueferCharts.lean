/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferHalfPlane
import all TopologyByExample.Theorems.Consolidated.Sweep30Part02

/-!
# Prüfer surfaces on selected subsets of the axis

Retain the open upper half-plane and the entire boundary line over each
point of a chosen subset of the real axis. The upper chart uses the
coordinates (x/y, y) of the point (x, y).

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.Pruefer

open OpenProblems.Solutions.Sweep30E1 PruferHalf
open Set Topology TopologicalSpace

/-- The open part of the Prüfer half-plane that keeps the boundary lines over A. -/
def part (A : Set ℝ) : Set PruferHalf := {p | match p with
  | .upper _ _ _ => True
  | .bdy a _ => a ∈ A}

/-- The surface obtained by Prüferising precisely at the points of A. -/
abbrev Space (A : Set ℝ) := ↥(part A)

/-- The closed half-plane of chart coordinates. -/
abbrev Half := ℝ × Ici (0 : ℝ)

/-- The open half-plane of chart coordinates. -/
abbrev Upper := ℝ × Ioi (0 : ℝ)

variable {A : Set ℝ}

/-- Every choice of boundary components gives an open subspace. -/
theorem isOpen_part (A : Set ℝ) : IsOpen (part A) := by
  intro a
  by_cases h : a ∈ A
  · have he : chart a ⁻¹' part A = univ := by
      ext p
      by_cases hp : 0 < (p.2 : ℝ) <;> simp [chart, hp, part, h]
    rw [he]
    exact isOpen_univ
  have he : chart a ⁻¹' part A = {p : Half | 0 < (p.2 : ℝ)} := by
    ext p
    by_cases hp : 0 < (p.2 : ℝ) <;> simp [chart, hp, part, h]
  rw [he]
  exact isOpen_lt continuous_const (continuous_subtypeVal.comp continuous_snd)

/-- The point of slope parameter u at the axis point a. -/
def edge (a : A) (u : ℝ) : Space A := ⟨.bdy a u, a.property⟩

/-- The chart at an axis point whose boundary line was retained. -/
def patch (a : A) (p : Half) : Space A := ⟨chart a p, by
  by_cases h : 0 < (p.2 : ℝ) <;> simp [chart, h, part]⟩

/-- The upper chart, with coordinates u = x / y and y. -/
def sky (A : Set ℝ) (p : Upper) : Space A :=
  ⟨.upper (p.1 * p.2.val) p.2.val p.2.property, trivial⟩

/-- Each chart is an open embedding. -/
theorem isOpenEmbedding_patch (a : A) : IsOpenEmbedding (patch a) :=
  .of_comp _ (isOpen_part A).isOpenEmbedding_subtypeVal (isOpenEmbedding_chart a)

private def raise (y : Ioi (0 : ℝ)) : Ici (0 : ℝ) := ⟨y, le_of_lt y.property⟩

private theorem isOpenEmbedding_raise : IsOpenEmbedding raise := by
  refine ⟨IsEmbedding.inclusion (Ioi_subset_Ici_self (a := (0 : ℝ))), ?_⟩
  have he : range raise = Subtype.val ⁻¹' Ioi (0 : ℝ) := by
    ext y
    constructor
    · rintro ⟨z, rfl⟩
      exact z.property
    · exact fun h ↦ ⟨⟨y, h⟩, rfl⟩
  rw [he]
  exact isOpen_Ioi.preimage continuous_subtypeVal

/-- The interior is an open copy of the upper half-plane. -/
theorem isOpenEmbedding_sky (A : Set ℝ) : IsOpenEmbedding (sky A) := by
  apply IsOpenEmbedding.of_comp _ (isOpen_part A).isOpenEmbedding_subtypeVal
  have he : Subtype.val ∘ sky A = chart 0 ∘ Prod.map id raise := by
    funext p
    have h : 0 < (p.2 : ℝ) := p.2.property
    simp [sky, chart, raise, h]
  rw [he]
  exact (isOpenEmbedding_chart 0).comp (.prodMap .id isOpenEmbedding_raise)

/-- A boundary line has its usual parameter in its own chart. -/
theorem patch_zero (a : A) (u : ℝ) : patch a (u, ⟨0, le_rfl⟩) = edge a u := by
  apply Subtype.ext
  simp [patch, chart, edge]

/-- The coordinates of an upper point as seen in a given chart. -/
def coords (a : A) (p : Upper) : Half :=
  (p.1 - a.val / p.2.val, ⟨p.2, le_of_lt p.2.property⟩)

/-- Changing upper coordinates preserves the point of the surface. -/
theorem patch_coords (a : A) (p : Upper) : patch a (coords a p) = sky A p := by
  apply Subtype.ext
  have h : 0 < (p.2 : ℝ) := p.2.property
  simp only [patch, chart, coords, h, ↓reduceDIte, sky]
  congr 1
  field_simp
  ring

/-- Every point is in the upper chart or on a retained boundary line. -/
theorem cases_space (p : Space A) :
    (∃ x : Upper, p = sky A x) ∨ ∃ (a : A) (s : ℝ), p = edge a s := by
  rcases p with ⟨(⟨x, y, h⟩ | ⟨a, u⟩), hp⟩
  · refine .inl ⟨(x / y, ⟨y, h⟩), Subtype.ext ?_⟩
    simp [sky, h.ne']
  exact .inr ⟨⟨a, hp⟩, u, rfl⟩

/-- A boundary point never lies in the open half-plane. -/
theorem edge_ne_sky (a : A) (u : ℝ) (p : Upper) : edge a u ≠ sky A p := by
  intro h
  cases congrArg Subtype.val h

/-- A chart contains a boundary point only over its own centre. -/
theorem patch_eq_edge {a b : A} {p : Half} {u : ℝ} (h : patch a p = edge b u) :
    a = b ∧ p = (u, ⟨0, le_rfl⟩) := by
  have ha : a = b := by
    have he := congrArg Subtype.val h
    by_cases hp : 0 < p.2.val
    · simp [patch, chart, hp, edge] at he
    have h' : a.val = b.val ∧ p.1 = u := by simpa [patch, chart, hp, edge] using he
    exact Subtype.ext h'.1
  subst b
  exact ⟨rfl, (isOpenEmbedding_patch a).injective (h.trans (patch_zero a u).symm)⟩

/-- All the surfaces are Hausdorff. -/
theorem t2 (A : Set ℝ) : T2Space (Space A) := by
  have := t2Space
  infer_instance

/-- All the surfaces are locally compact. -/
theorem locallyCompact (A : Set ℝ) : LocallyCompactSpace (Space A) := by
  have := t2Space
  have := weaklyLocallyCompactSpace
  exact (isOpen_part A).locallyCompactSpace

/-- All the surfaces are locally path connected. -/
theorem locallyPathConnected (A : Set ℝ) : LocallyPathConnectedSpace (Space A) := by
  have := locallyPathConnectedSpace
  exact (isOpen_part A).isOpenEmbedding_subtypeVal.locallyPathConnectedSpace

/-- All the surfaces are separable. -/
theorem separable (A : Set ℝ) : SeparableSpace (Space A) := by
  have := PruferHalf.separableSpace
  exact (isOpen_part A).isOpenEmbedding_subtypeVal.separableSpace

end TopologyByExample.Pruefer
