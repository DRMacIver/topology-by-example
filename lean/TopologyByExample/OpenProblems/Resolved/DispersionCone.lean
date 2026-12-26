/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Operators.HedgehogCone
public import TopologyByExample.Spaces.CompleteErdosInfinityHomeomorphisms
public import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.EngelkingIntegration

/-!
# Joining copies of a dispersion space at one point

Let `T` be the complete Erdős space with an additional point `p` which makes it connected, and let
`Y` be a totally disconnected space. In the product of `T` with the metric cone over `Y` take the
pairs whose second coordinate has the height `dist t p`. This closed subspace consists of copies of
`T`, one for each point of `Y`, which have the point `p` in common. It is connected and `p` is a
dispersion point. It is realcompact if `Y` is, and it contains a closed copy of `Y`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.DispersionCone

open HedgehogCone

/-- The pairs of a point of the dispersion space and a point of the cone at the same height. -/
def carrier (Y : Type) : Set (CompleteErdosInfinity × HedgehogCone Y) :=
  {p | height p.2 = dist p.1 CompleteErdosInfinity.point}

/-- Copies of a dispersion space, one for each point of `Y`, joined at one point. -/
abbrev Fan (Y : Type) : Type := carrier Y

variable {Y : Type} [TopologicalSpace Y]

theorem isClosed_carrier : IsClosed (carrier Y) :=
  isClosed_eq (continuous_height.comp continuous_snd) (continuous_fst.dist continuous_const)

theorem realcompactSpace [T35Space Y] [RealcompactSpace Y] : RealcompactSpace (Fan Y) :=
  have : RealcompactSpace (HedgehogCone Y) := HedgehogCone.realcompactSpace
  have : RealcompactSpace CompleteErdosInfinity := realcompactSpace_of_lindelofSpace
  IsClosed.realcompactSpace isClosed_carrier

/-- The common point. -/
def center (Y : Type) : Fan Y :=
  ⟨(CompleteErdosInfinity.point, apex), (dist_self _).symm⟩

omit [TopologicalSpace Y] in
theorem height_rayMap (y : Y) (t : Icc (0 : ℝ) 1) : height (rayMap y t) = t := by
  by_cases h : 0 < (t : ℝ)
  · rw [rayMap_of_pos y h]
    rfl
  · have h0 : t = ⟨0, le_rfl, zero_le_one⟩ := Subtype.ext (le_antisymm (not_lt.mp h) t.property.1)
    rw [h0, rayMap_zero]
    rfl

/-- The copy of the dispersion space over a point of `Y`. -/
def sheet (y : Y) (t : CompleteErdosInfinity) : Fan Y :=
  ⟨(t, rayMap y ⟨dist t CompleteErdosInfinity.point, dist_nonneg,
    CompleteErdosInfinity.dist_point_le_one t⟩), height_rayMap y _⟩

theorem continuous_sheet (y : Y) : Continuous (sheet y) :=
  (continuous_id.prodMk ((continuous_rayMap y).comp
    ((continuous_id.dist continuous_const).subtype_mk _))).subtype_mk _

omit [TopologicalSpace Y] in
theorem sheet_point (y : Y) : sheet y CompleteErdosInfinity.point = center Y := by
  refine Subtype.ext (Prod.ext rfl (height_eq_zero_iff.mp ?_))
  exact (height_rayMap y _).trans (dist_self _)

omit [TopologicalSpace Y] in
theorem eq_sheet {p : Fan Y} (hp : p ≠ center Y) : ∃ y, p = sheet y p.val.1 := by
  obtain ⟨⟨t, c⟩, h⟩ := p
  cases c with
  | apex =>
    refine (hp (Subtype.ext (Prod.ext ?_ rfl))).elim
    exact dist_eq_zero.mp (Eq.symm h)
  | ray y r =>
    refine ⟨y, Subtype.ext (Prod.ext rfl ?_)⟩
    have h1 : (r : ℝ) = dist t CompleteErdosInfinity.point := h
    have h2 : 0 < dist t CompleteErdosInfinity.point := h1 ▸ r.property.1
    exact (congrArg (ray y) (Subtype.ext h1)).trans (rayMap_of_pos y h2).symm

/-- The union of the copies is connected, and it is totally disconnected without the centre. -/
theorem hasDispersionPoint [TotallyDisconnectedSpace Y] : HasDispersionPoint (Fan Y) where
  isPreconnected_univ := by
    refine isPreconnected_of_forall (center Y) fun p _ ↦ ?_
    by_cases h : p = center Y
    · exact ⟨{center Y}, subset_univ _, rfl, h, isPreconnected_singleton⟩
    · obtain ⟨y, hy⟩ := eq_sheet h
      exact ⟨range (sheet y), subset_univ _, ⟨_, sheet_point y⟩, ⟨_, hy.symm⟩,
        isPreconnected_range (continuous_sheet y)⟩
  exists_point := by
    refine ⟨center Y, fun S hS hSc p hp q hq ↦ ?_⟩
    have hfst : p.val.1 = q.val.1 := by
      have h1 : (fun p : Fan Y ↦ p.val.1) '' S ⊆ {CompleteErdosInfinity.point}ᶜ := by
        rintro _ ⟨r, hr, rfl⟩ h
        obtain ⟨y, hy⟩ := eq_sheet (hS hr)
        exact hS hr (hy.trans ((congrArg (sheet y) h).trans (sheet_point y)))
      exact CompleteErdosInfinity.isTotallyDisconnected_compl_point _ h1
        (hSc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
        ⟨p, hp, rfl⟩ ⟨q, hq, rfl⟩
    obtain ⟨y, hy⟩ := eq_sheet (hS hp)
    obtain ⟨z, hz⟩ := eq_sheet (hS hq)
    have hpos (r : Fan Y) (hr : r ∈ S) : 0 < dist r.val.1 CompleteErdosInfinity.point := by
      refine dist_pos.mpr fun h ↦ hS hr ?_
      obtain ⟨y, hy⟩ := eq_sheet (hS hr)
      exact hy.trans ((congrArg (sheet y) h).trans (sheet_point y))
    have hval (r : Fan Y) (hr : r ∈ S) (y : Y) (hy : r = sheet y r.val.1) :
        r.val.2 = ofProd (y, ⟨dist r.val.1 CompleteErdosInfinity.point, hpos r hr,
          CompleteErdosInfinity.dist_point_le_one _⟩) :=
      (congrArg (fun r : Fan Y ↦ r.val.2) hy).trans (rayMap_of_pos y (hpos r hr))
    let S' : Set (HedgehogCone Y) := (fun p : Fan Y ↦ p.val.2) '' S
    have h2 : S' ⊆ range (ofProd : Y × Ioc (0 : ℝ) 1 → HedgehogCone Y) := by
      rintro _ ⟨r, hr, rfl⟩
      obtain ⟨y, hy⟩ := eq_sheet (hS hr)
      exact ⟨_, (hval r hr y hy).symm⟩
    have h3 : IsPreconnected (ofProd ⁻¹' S' : Set (Y × Ioc (0 : ℝ) 1)) :=
      (hSc.image _ (continuous_snd.comp continuous_subtypeVal).continuousOn).preimage_of_isOpenMap
        ofProd_injective isOpenEmbedding_ofProd.isOpenMap h2
    have h4 : y = z := (h3.image Prod.fst continuous_fst.continuousOn).subsingleton
      ⟨_, ⟨p, hp, hval p hp y hy⟩, rfl⟩
      ⟨_, ⟨q, hq, hval q hq z hz⟩, rfl⟩
    rw [hy, hz, hfst, h4]

/-- A closed copy of `Y`. -/
theorem exists_isClosedEmbedding : ∃ f : Y → Fan Y, IsClosedEmbedding f := by
  let t : CompleteErdosInfinity := CompleteErdosInfinity.ofErdos 0
  let r : Ioc (0 : ℝ) 1 := ⟨dist t CompleteErdosInfinity.point,
    dist_pos.mpr (CompleteErdosInfinity.ofErdos_ne_point 0),
    CompleteErdosInfinity.dist_point_le_one t⟩
  have h1 : IsClosedEmbedding fun y : Y ↦ (t, ray y r) :=
    IsClosedEmbedding.comp (g := Prod.mk t) ⟨isEmbedding_prodMkRight t, by
      have h : range (Prod.mk t : HedgehogCone Y → _) = Prod.fst ⁻¹' {t} := by
        ext ⟨a, b⟩
        simp [eq_comm]
      exact h ▸ isClosed_singleton.preimage continuous_fst⟩ (isClosedEmbedding_slice r)
  exact ⟨fun y ↦ ⟨(t, ray y r), rfl⟩, (isClosed_carrier.isClosedEmbedding_subtypeVal.of_comp_iff
    (f := fun y : Y ↦ (⟨(t, ray y r), rfl⟩ : Fan Y))).mp h1⟩

end TopologyByExample.OpenProblems.Resolved.DispersionCone
