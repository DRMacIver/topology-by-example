/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionConeLocal
public import TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroComplements
import all TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.SparseTwin013

/-!
# Cozero complements on ordinal cones

On the product of the compact ordinal interval with a separable space,
a real-valued continuous function is constant along a common final segment
in the ordinal coordinate. Consequently, in the exterior of a cozero set,
one can cover a dense family of points by covering countably many compact
ordinal fibres together with countably many ordinary points. It suffices
that the product occur as a dense open subspace.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.IndependentProjection.OrdinalCone

private theorem common_tail {M : Type} [TopologicalSpace M] [SeparableSpace M]
    {f : Base × M → ℝ} (hf : Continuous f) :
    ∃ T : Set Base, IsClopen T ∧ Tᶜ.Countable ∧
      ∀ x ∈ T, ∀ z ∈ T, ∀ y, f (x, y) = f (z, y) := by
  obtain ⟨D, hc, hd⟩ := exists_countable_dense M
  have := hc.to_subtype
  have ht (y : D) : Continuous (fun a : OmegaOne ↦ f (a, y.val)) :=
    hf.comp (OnePoint.continuous_coe.prodMk continuous_const)
  choose a ha using fun y : D ↦ OmegaOnePlusOne.exists_forall_ge_apply_eq (ht y)
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable (countable_range a)
  let T := (OnePoint.some '' Iic b : Set Base)ᶜ
  have hT : IsClopen T :=
    ⟨(OnePoint.isOpenEmbedding_coe.isOpenMap _ (OmegaOne.isOpen_Iic b)).isClosed_compl,
      ((OmegaOne.isCompact_Iic b).image OnePoint.continuous_coe).isClosed.isOpen_compl⟩
  have const (y : D) (x : Base) (hx : x ∈ T) : f (x, y.val) = f (a y, y.val) := by
    have hs : T ∩ range OnePoint.some ⊆ {z : Base | f (z, y.val) = f (a y, y.val)} := by
      rintro _ ⟨h, z, rfl⟩
      exact ha y z ((hb (mem_range_self y)).trans
        (le_of_not_ge (fun h' ↦ h ⟨z, h', rfl⟩)))
    exact closure_minimal hs
      (isClosed_eq (hf.comp (continuous_id.prodMk continuous_const)) continuous_const)
      (OnePoint.denseRange_coe.open_subset_closure_inter hT.isOpen hx)
  refine ⟨T, hT, by simpa only [T, compl_compl] using
    (OmegaOne.countable_Iic b).image OnePoint.some, fun x hx z hz ↦ ?_⟩
  exact congrFun (Continuous.ext_on hd
    (hf.comp (continuous_const.prodMk continuous_id))
    (hf.comp (continuous_const.prodMk continuous_id))
    (fun y hy ↦ (const ⟨y, hy⟩ x hx).trans (const ⟨y, hy⟩ z hz).symm))

private theorem dense_product {M Z : Type} [TopologicalSpace M] [SeparableSpace M]
    [TopologicalSpace Z] [NormalSpace Z] [T2Space Z] {j : Base × M → Z}
    (hj : IsOpenEmbedding j) (hd : DenseRange j) : CozeroComplementedSpace Z := by
  constructor
  intro U hu
  obtain ⟨f, hfu⟩ := cozero_repr hu
  obtain ⟨T, ht, hc, he⟩ := common_tail (f.continuous.comp hj.continuous)
  obtain ⟨D, hD, hdD⟩ := exists_countable_dense M
  let K (d : M) := j '' (T ×ˢ {d})
  let A := {d ∈ D | Disjoint (closure U) (K d)}
  have := (hD.mono (show A ⊆ D from fun _ h ↦ h.1)).to_subtype
  have hk (d : M) : IsClosed (K d) :=
    ((ht.isClosed.isCompact.prod isCompact_singleton).image hj.continuous).isClosed
  choose V hv hdisj hsub using fun d : A ↦
    CozeroMore.separate isClosed_closure (hk d.val) d.property.2
  have hsep : Disjoint U (⋃₀ range V) := by
    apply disjoint_left.mpr
    rintro _ hu ⟨_, ⟨d, rfl⟩, h⟩
    exact disjoint_left.mp (hdisj d) (subset_closure hu) h
  refine CozeroMore.finish (isCozero_sUnion (countable_range V) (forall_mem_range.mpr hv))
    hsep ((hc.prod hD).image j) (dense_iff_inter_open.mpr ?_)
  intro W hw hn
  by_cases h : (W ∩ U).Nonempty
  · obtain ⟨w, hw, hu⟩ := h
    exact ⟨w, hw, Or.inl (Or.inl hu)⟩
  obtain ⟨_, hw', ⟨x, y⟩, rfl⟩ := hd.inter_open_nonempty W hw hn
  let P := {u | j (x, u) ∈ W}
  have hp : IsOpen P := hw.preimage (hj.continuous.comp (continuous_const.prodMk continuous_id))
  obtain ⟨d, hd, hd'⟩ := hdD.inter_open_nonempty _ hp ⟨y, hw'⟩
  by_cases hx : x ∈ T
  · have hmiss : Disjoint (closure U) (K d) := by
      apply disjoint_left.mpr
      rintro _ hcl ⟨⟨z, q⟩, ⟨hz, hq⟩, rfl⟩
      obtain ⟨_, ⟨⟨w, v⟩, ⟨hw, hv⟩, rfl⟩, hu⟩ := mem_closure_iff.mp hcl _
        (hj.isOpenMap _ (ht.isOpen.prod hp)) ⟨(z, q), ⟨hz, hq ▸ hd⟩, rfl⟩
      apply h
      refine ⟨j (x, v), hv, ?_⟩
      rw [← hfu] at hu ⊢
      exact (show f (j (x, v)) = f (j (w, v)) from he x hx w hw v).trans_ne hu
    let d' : A := ⟨d, hd', hmiss⟩
    exact ⟨_, hd, Or.inl (Or.inr (mem_sUnion.mpr
      ⟨V d', mem_range_self _, hsub d' ⟨(x, d), ⟨hx, rfl⟩, rfl⟩⟩))⟩
  exact ⟨_, hd, Or.inr ⟨(x, d), ⟨hx, hd'⟩, rfl⟩⟩

open UniformCone

/-- The positive-height open part suffices to complement cozero sets. -/
theorem cozero (Y : Type) [TopologicalSpace Y] [CompactSpace Y] [T2Space Y]
    [SeparableSpace Y] : CozeroComplementedSpace (Y × Cone) := by
  have : CompactSpace Cone := UniformCone.compactSpace
  let e : Base × Y × ConeHeight ≃ₜ Y × Base × ConeHeight :=
    { toFun := fun p ↦ (p.2.1, p.1, p.2.2)
      invFun := fun p ↦ (p.2.1, p.1, p.2.2)
      left_inv := fun _ ↦ rfl
      right_inv := fun _ ↦ rfl
      continuous_toFun := by fun_prop
      continuous_invFun := by fun_prop }
  have he : IsOpenEmbedding (fun p : Base × Y × ConeHeight ↦ (p.2.1, of (p.1, p.2.2))) :=
    (IsOpenEmbedding.id.prodMap isOpenEmbedding_of).comp e.isOpenEmbedding
  apply dense_product he
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨⟨y, z⟩, hy⟩
  cases z with
  | some p => exact ⟨_, hy, (p.1, y, p.2), rfl⟩
  | none =>
    obtain ⟨ε, hε, hs⟩ := exists_strip_subset
      ((hu.preimage (continuous_const (y := y) |>.prodMk continuous_id)).mem_nhds hy)
    let t : ConeHeight := ⟨min (ε / 2) 1, lt_min (half_pos hε) one_pos, min_le_right _ _⟩
    refine ⟨(y, of (∞, t)), hs ?_, (∞, y, t), rfl⟩
    exact (min_le_left _ _).trans_lt (half_lt_self hε)

end TopologyByExample.IndependentProjection.OrdinalCone
