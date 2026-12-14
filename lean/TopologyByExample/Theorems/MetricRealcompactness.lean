/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.RealUltrafilters
import TopologyByExample.Theorems.SigmaDiscreteBase
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Realcompactness of metrizable spaces below the first measurable cardinal

The metrizable case of the Katětov–Shirota theorem follows by using a σ-discrete
basis. See also Garrido and Meroño, *The Samuel realcompactification of a metric
space*, §5, for the realcompactness criterion in the absence of measurable cardinals.

A real-convergent ultrafilter on a metrizable space selects a closed subset of a member of
every countable open cover. Applying this to a σ-discrete basis reduces the question of
convergence to countable completeness of an ultrafilter on the set of basis elements.

This file was written by Codex (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

public section

open Filter Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X] {F : Ultrafilter X}

/-- The image of a real-convergent ultrafilter under a continuous map into a metric space
cannot converge to a point outside the image, by taking reciprocal distance to that point. -/
private theorem RealConvergent.mem_range_of_tendsto (hF : RealConvergent (F : Filter X))
    {Y : Type*} [TopologicalSpace Y] [MetrizableSpace Y] {f : X → Y} {y : Y}
    (hf : Continuous f) (h : Tendsto f (F : Filter X) (𝓝 y)) : y ∈ range f := by
  let := metrizableSpaceMetric Y
  by_contra hn
  have hd : ∀ x, dist (f x) y ≠ 0 := fun x ↦ dist_ne_zero.mpr fun he ↦ hn ⟨x, he⟩
  have ht : Tendsto (fun x ↦ dist (f x) y) (F : Filter X) (𝓝 0) := by
    simpa only [dist_self] using h.dist (tendsto_const_nhds (x := y))
  obtain ⟨z, hz⟩ := hF ⟨fun x ↦ (dist (f x) y)⁻¹, (hf.dist continuous_const).inv₀ hd⟩
  have hzero := ht.mul hz
  change Tendsto (fun x ↦ dist (f x) y * (dist (f x) y)⁻¹) _ _ at hzero
  simp only [mul_inv_cancel₀ (hd _), zero_mul] at hzero
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds hzero)

variable [MetrizableSpace X]

/-- In a countable open cover, some member contains a closed member of any given
real-convergent ultrafilter. -/
theorem RealConvergent.exists_closed_of_countable_cover (hF : RealConvergent (F : Filter X))
    {ι : Type*} [Countable ι] (W : ι → Set X) (ho : ∀ i, IsOpen (W i))
    (hc : ∀ x, ∃ i, x ∈ W i) : ∃ i D, IsClosed D ∧ D ∈ F ∧ D ⊆ W i := by
  classical
  let := metrizableSpaceMetric X
  by_cases hall : ∃ i, W i = univ
  · obtain ⟨i, hi⟩ := hall
    exact ⟨i, univ, isClosed_univ, univ_mem, hi.ge⟩
  have hne (i : ι) : (W i)ᶜ.Nonempty := nonempty_compl.mpr fun h ↦ hall ⟨i, h⟩
  let f (i : ι) : C(X, ℝ) :=
    ⟨fun x ↦ Metric.infDist x (W i)ᶜ, Metric.continuous_infDist_pt _⟩
  have hpos (i : ι) (x : X) : x ∈ W i ↔ 0 < f i x := by
    simpa [f] using (ho i).isClosed_compl.notMem_iff_infDist_pos (x := x) (hne i)
  choose z hz using fun i ↦ hF (f i)
  obtain ⟨x, hx⟩ := hF.mem_range_of_tendsto (continuous_pi fun i ↦ (f i).continuous)
    (tendsto_pi_nhds.mpr hz)
  obtain ⟨i, hi⟩ := hc x
  have ha : 0 < z i := (congrFun hx i) ▸ (hpos i x).mp hi
  refine ⟨i, f i ⁻¹' Ici (z i / 2), isClosed_Ici.preimage (f i).continuous,
    hz i (Ici_mem_nhds (half_lt_self ha)), fun y hy ↦ ?_⟩
  exact (hpos i y).mpr ((half_pos ha).trans_le hy)

/-- A map locally constant on a closed member of the ultrafilter pushes it to a
countably complete ultrafilter. -/
private theorem RealConvergent.countableInterFilter_map (hF : RealConvergent (F : Filter X))
    {Y : Type*} (g : X → Y) {D : Set X} (hD : D ∈ F)
    (ho : ∀ s : Set Y, IsOpen (Dᶜ ∪ g ⁻¹' s)) :
    CountableInterFilter (F.map g : Filter Y) := by
  classical
  constructor
  intro S hS hm
  have : Countable S := hS
  let V : Option S → Set Y
    | none => ⋂₀ S
    | some s => (s.val)ᶜ
  have hc (x : X) : ∃ i, x ∈ Dᶜ ∪ g ⁻¹' V i := by
    by_cases hx : g x ∈ ⋂₀ S
    · exact ⟨none, Or.inr hx⟩
    · rw [mem_sInter] at hx
      push Not at hx
      obtain ⟨s, hs, hxs⟩ := hx
      exact ⟨some ⟨s, hs⟩, Or.inr hxs⟩
  obtain ⟨i, A, -, hA, hsub⟩ := hF.exists_closed_of_countable_cover
    (fun i ↦ Dᶜ ∪ g ⁻¹' V i) (fun i ↦ ho (V i)) hc
  have hv : V i ∈ F.map g := Ultrafilter.mem_map.mpr
    (mem_of_superset (inter_mem hA hD) fun _ hx ↦ (hsub hx.1).resolve_left (not_not.mpr hx.2))
  cases i with
  | none => exact hv
  | some s => exact (Ultrafilter.compl_mem_iff_notMem.mp hv (hm s s.property)).elim

/-- A metrizable space of cardinality below every measurable cardinal is realcompact. -/
theorem realcompactSpace_of_metrizable_of_belowMeasurable (hX : BelowMeasurable X) :
    RealcompactSpace X := by
  classical
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  by_contra! hn
  obtain ⟨B, hb, hd⟩ := (sigmaDiscreteBase_of_metrizableSpace (X := X)).exists_basis
  let W (n : ℕ) := ⋃ b ∈ B n, ⋃ (_ : b ∉ F), b
  have ho (n : ℕ) : IsOpen (W n) :=
    isOpen_iUnion fun b ↦ isOpen_iUnion fun h ↦ isOpen_iUnion fun _ ↦
      hb.isOpen (mem_iUnion.mpr ⟨n, h⟩)
  have hc (x : X) : ∃ n, x ∈ W n := by
    have h := hn x
    rw [le_nhds_iff] at h
    push Not at h
    obtain ⟨U, hxU, hu, hU⟩ := h
    obtain ⟨b, hB, hxb, hsub⟩ := hb.mem_nhds_iff.mp (hu.mem_nhds hxU)
    obtain ⟨n, hbn⟩ := mem_iUnion.mp hB
    exact ⟨n, mem_iUnion₂.mpr ⟨b, hbn, mem_iUnion.mpr ⟨fun h ↦ hU (mem_of_superset h hsub),
      hxb⟩⟩⟩
  obtain ⟨n, D, hDc, hD, hDW⟩ := hF.exists_closed_of_countable_cover W ho hc
  let g (x : X) := ⋃ b ∈ B n, ⋃ (_ : x ∈ b), b
  have hg {b : Set X} (hbn : b ∈ B n) {x : X} (hx : x ∈ b) : g x = b := by
    apply Subset.antisymm
    · intro y hy
      obtain ⟨a, han, ha⟩ := mem_iUnion₂.mp hy
      obtain ⟨hxa, hya⟩ := mem_iUnion.mp ha
      have he : (⟨a, han⟩ : B n) = ⟨b, hbn⟩ := by
        by_contra hne
        exact disjoint_left.mp ((hd n).pairwiseDisjoint hne) hxa hx
      have hab : a = b := congrArg Subtype.val he
      exact hab ▸ hya
    · exact fun _ hy ↦ mem_iUnion₂.mpr ⟨b, hbn, mem_iUnion.mpr ⟨hx, hy⟩⟩
  have hop (s : Set (Set X)) : IsOpen (Dᶜ ∪ g ⁻¹' s) := by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    by_cases hxD : x ∈ D
    · obtain ⟨b, hbn, h⟩ := mem_iUnion₂.mp (hDW hxD)
      obtain ⟨-, hxb⟩ := mem_iUnion.mp h
      have hs : g x ∈ s := hx.resolve_left (not_not.mpr hxD)
      rw [hg hbn hxb] at hs
      refine mem_of_superset ((hb.isOpen (mem_iUnion.mpr ⟨n, hbn⟩)).mem_nhds hxb) ?_
      exact fun _ hy ↦ Or.inr (show g _ ∈ s by rwa [hg hbn hy])
    · exact mem_of_superset (hDc.isOpen_compl.mem_nhds hxD) subset_union_left
  obtain ⟨b, hbF⟩ := hX.powerset.out _ (hF.countableInterFilter_map g hD hop)
  have hlarge : D ∩ g ⁻¹' {b} ∈ F := inter_mem hD (Ultrafilter.mem_map.mp hbF)
  have hcell (x : X) (hx : x ∈ D ∩ g ⁻¹' {b}) : x ∈ b ∧ b ∉ F := by
    obtain ⟨a, han, ha⟩ := mem_iUnion₂.mp (hDW hx.1)
    obtain ⟨haF, hxa⟩ := mem_iUnion.mp ha
    have hab : a = b := (hg han hxa).symm.trans hx.2
    exact hab ▸ ⟨hxa, haF⟩
  obtain ⟨x, hx⟩ := F.neBot'.nonempty_of_mem hlarge
  exact (hcell x hx).2 (mem_of_superset hlarge fun y hy ↦ (hcell y hy).1)

end TopologyByExample
