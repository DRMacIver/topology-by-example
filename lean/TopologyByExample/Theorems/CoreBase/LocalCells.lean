/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Marks
public import Mathlib.Topology.Homotopy.Equiv
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Analysis.Convex.Basic

/-!
# Homotopy type of a time interval with a fixed neighbourhood in the vertex space

Use a small interval around the time of a centre point, any set of vertex
coordinates, and the least neighbourhood of the grid coordinate and tag.
This subspace retracts up to homotopy onto its vertex coordinates. Change
all tags to the central tag, move time linearly to the central time, and
finally specialise the grid coordinate to the central grid coordinate.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology ContinuousMap
open scoped unitInterval

namespace TopologyByExample.CoreBase.Space

open SpecializationContractions

variable {F : Type} {v : F × Grid} {P C Q : Bool}

/-- Restrict the time and vertex and take the principal neighbourhood
in the grid and tag. -/
def cell (x : Space v P C Q) (J : Set ℝ) (W : Set F) : Set (Space v P C Q) :=
  time ⁻¹' J ∩ (fun y ↦ y.vertex.1) ⁻¹' W ∩
    (fun y ↦ (y.vertex.2, y.tag)) ⁻¹' nhdsKer {(x.vertex.2, x.tag)}

/-- The available vertex coordinates in a cell at the centre time.
Beyond three on the whisker the only available coordinate is fixed. -/
def vertexTrace (x : Space v P C Q) (W : Set F) : Set F :=
  {z ∈ W | Q = true → 3 < x.time → z = x.vertex.1}

variable {x : Space v P C Q} {J : Set ℝ} {W : Set F}

private theorem fibre_spec (y : cell x J W) :
    (y.val.vertex.2, y.val.tag) ⤳ (x.vertex.2, x.tag) :=
  mem_nhdsKer_singleton.mp y.property.2

private theorem tag_imp (y : cell x J W) : x.tag → y.val.tag :=
  (Topology.IsUpperSet.specializes_iff_le (a := y.val.tag)).mp (fibre_spec y).snd

variable [TopologicalSpace F]

private def slide (hx : x.time ∈ J) (hc : Convex ℝ J) (hw : 3 < x.time → J ⊆ Ioi 3) :
    C(I × ↥(cell x J W), ↥(cell x J W)) where
  toFun p := by
    let y := p.2.val
    let t := AffineMap.lineMap y.time x.time p.1.val
    have ht : Allowed P t :=
      ⟨(convex_Ici (𝕜 := ℝ) (0 : ℝ)).lineMap_mem y.allowed.1 x.allowed.1 p.1.property,
        fun hp ↦ (convex_Iic (𝕜 := ℝ) (4 : ℝ)).lineMap_mem
          (y.allowed.2 hp) (x.allowed.2 hp) p.1.property⟩
    have hv : Q = true → 3 < t → y.vertex = v := by
      intro hq h3
      apply y.whisker hq
      by_cases h : 3 < x.time
      · exact hw h p.2.property.1.1
      · by_contra! hy
        exact h3.not_ge ((convex_Iic (𝕜 := ℝ) (3 : ℝ)).lineMap_mem
          hy (le_of_not_gt h) p.1.property)
    have he : x.tag → C = false ∧ t = 0 := by
      intro h
      refine ⟨(x.extra h).1, ?_⟩
      unfold t
      rw [(y.extra (tag_imp p.2 h)).2, (x.extra h).2, AffineMap.lineMap_same_apply]
    exact ⟨⟨(t, y.vertex, x.tag), ht, hv, he⟩,
      ⟨hc.lineMap_mem p.2.property.1.1 hx p.1.property, p.2.property.1.2⟩,
      mem_nhdsKer_singleton.mpr ((fibre_spec p.2).fst.prod specializes_rfl)⟩
  continuous_toFun := by
    have ht : Continuous (fun p : I × ↥(cell x J W) ↦
        AffineMap.lineMap p.2.val.time x.time p.1.val) := by
      simp only [AffineMap.lineMap_apply_ring]
      fun_prop
    exact ((ht.prodMk ((continuous_vertex.comp
      (continuous_subtypeVal.comp continuous_snd)).prodMk continuous_const)).subtype_mk
        _).subtype_mk _

/-- Projection of the cell onto its available vertices. -/
def cellProjection (hw : 3 < x.time → J ⊆ Ioi 3) :
    C(↥(cell x J W), ↥(vertexTrace x W)) where
  toFun y := ⟨y.val.vertex.1, y.property.1.2, fun hq h ↦ congrArg Prod.fst
    ((y.val.whisker hq (hw h y.property.1.1)).trans (x.whisker hq h).symm)⟩
  continuous_toFun := (continuous_vertex.fst.comp continuous_subtypeVal).subtype_mk _

/-- The section keeping time, grid coordinate and tag at their central values. -/
def cellSection (hx : x.time ∈ J) :
    C(↥(vertexTrace x W), ↥(cell x J W)) where
  toFun z := by
    have hv : Q = true → 3 < x.time → (z.val, x.vertex.2) = v := by
      intro hq h
      rw [z.property.2 hq h]
      exact x.whisker hq h
    exact ⟨⟨(x.time, (z.val, x.vertex.2), x.tag), x.allowed, hv, x.extra⟩,
      ⟨hx, z.property.1⟩, mem_nhdsKer_singleton.mpr specializes_rfl⟩
  continuous_toFun := ((continuous_const.prodMk
    ((continuous_subtypeVal.prodMk continuous_const).prodMk continuous_const)).subtype_mk
      _).subtype_mk _

/-- A cell has the homotopy type of its available vertices whenever the
time interval is convex and lies beyond three if the centre does. -/
def cellEquiv (hx : x.time ∈ J) (hc : Convex ℝ J) (hw : 3 < x.time → J ⊆ Ioi 3) :
    cell x J W ≃ₕ ↥(vertexTrace x W) where
  toFun := cellProjection hw
  invFun := cellSection hx
  right_inv := Homotopic.refl _
  left_inv := by
    let H := slide (W := W) hx hc hw
    let f (t : I) : C(↥(cell x J W), ↥(cell x J W)) :=
      ⟨fun y ↦ H (t, y), H.continuous.comp (continuous_const.prodMk continuous_id)⟩
    have h : (f 0).Homotopic (f 1) := ⟨{
      toFun := H
      continuous_toFun := H.continuous
      map_zero_left := fun _ ↦ rfl
      map_one_left := fun _ ↦ rfl }⟩
    refine Homotopic.symm (Homotopic.trans ?_ (h.trans ?_))
    · exact homotopic_of_specializes fun y ↦ (subtype_specializes_iff _ _).mpr
        (spec.mpr ⟨(AffineMap.lineMap_apply_zero y.val.time x.time).symm,
          specializes_rfl, tag_imp y⟩)
    · exact homotopic_of_specializes fun y ↦ (subtype_specializes_iff _ _).mpr
        (spec.mpr ⟨AffineMap.lineMap_apply_one y.val.time x.time,
          specializes_rfl.prod (fibre_spec y).fst, id⟩)

end TopologyByExample.CoreBase.Space
