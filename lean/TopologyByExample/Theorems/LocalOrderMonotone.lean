/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Collectionwise
public import TopologyByExample.Theorems.LocalOrder
import all TopologyByExample.Theorems.LocallyConnectedOrder

/-!
# Monotone normality from connected ordered charts

Well-order the underlying set. On each side of a point in an ordered
chart, stop before the first point of that side in the well-order.
Two intersecting neighbourhoods violating cross membership would have
to pass each other's stopping points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.LocalOrderMonotone

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def Inside [LinearOrder X] (x : X) (U : Set X) (z p : X) : Prop :=
  (∃ K O : Set X, IsClosed K ∧ IsOpen O ∧ z ∈ O ∧ O ⊆ K ∧ K ⊆ U ∧
    ∀ t ∈ K, t ∉ O → t = x ∨ t = p) ∧
  ∃ S : Set X, IsPreconnected S ∧ x ∈ S ∧ z ∈ S ∧ S ⊆ U ∧ ∀ t ∈ S, t ≠ x → p < t

private theorem cross [LinearOrder X] {x y z p q : X} {U V : Set X}
    (hp : Inside x U z p) (hq : Inside y V z q) (hx : x ∉ V) (hy : y ∉ U) : q < p := by
  obtain ⟨K, O, hk, ho, hz, hok, hku, hb⟩ := hp.1
  obtain ⟨S, hs, hys, hzs, hsv, hlt⟩ := hq.2
  have h : ∃ t ∈ S, t ∈ K ∧ t ∉ O := by
    by_contra! hn
    have hcov : S ⊆ O ∪ Kᶜ := fun t ht ↦ or_iff_not_imp_right.mpr fun hn' ↦
      hn t ht (not_not.mp hn')
    obtain ⟨t, _, hto, htk⟩ := hs O Kᶜ ho hk.isOpen_compl hcov ⟨z, hzs, hz⟩
      ⟨y, hys, fun h ↦ hy (hku h)⟩
    exact htk (hok hto)
  obtain ⟨t, hts, htk, hto⟩ := h
  rcases hb t htk hto with rfl | rfl
  · exact (hx (hsv hts)).elim
  exact hlt _ hts fun h ↦ hy (h ▸ hku htk)

private theorem interval [LinearOrder Y] [OrderTopology Y] [PreconnectedSpace Y]
    (a b : Y) (hab : a ≤ b) : IsPreconnected (Icc a b) := by
  let f (t : Y) := max a (min b t)
  have hf : Continuous f := continuous_const.max (continuous_const.min continuous_id)
  have he : f '' univ = Icc a b := by
    apply Subset.antisymm
    · rintro _ ⟨t, _, rfl⟩
      exact ⟨le_max_left _ _, max_le hab (min_le_left _ _)⟩
    exact fun t ht ↦ ⟨t, trivial, by simp only [f, min_eq_right ht.2,
      max_eq_right ht.1]⟩
  exact he ▸ isPreconnected_univ.image f hf.continuousOn

private theorem side [T2Space X] [LinearOrder X] (wf : WellFounded ((· < ·) : X → X → Prop))
    [LinearOrder Y] [OrderTopology Y] [ConnectedSpace Y]
    {f : Y → X} (hf : IsOpenEmbedding f) {U : Set X} (hu : range f ⊆ U) (a : Y) :
    ∀ᶠ b in 𝓝 a, a < b → ∃ p, Inside (f a) U (f b) p := by
  by_cases h : (f '' Ioi a).Nonempty
  · obtain ⟨d, had, he⟩ := wf.min_mem (f '' Ioi a) h
    filter_upwards [isOpen_Iio.mem_nhds (show a ∈ Iio d from had)] with b hb hab
    refine ⟨f d, ⟨f '' Icc a d, f '' Ioo a d,
      ((isCompact_Icc_of_preconnected a d).image hf.continuous).isClosed,
      hf.isOpenMap _ isOpen_Ioo, ⟨b, ⟨hab, hb⟩, rfl⟩, image_mono Ioo_subset_Icc_self,
      (image_subset_range _ _).trans hu, ?_⟩, f '' Icc a b,
      (interval a b hab.le).image f hf.continuous.continuousOn,
      mem_image_of_mem _ (left_mem_Icc.mpr hab.le),
      mem_image_of_mem _ (right_mem_Icc.mpr hab.le), (image_subset_range _ _).trans hu, ?_⟩
    · rintro _ ⟨t, ht, rfl⟩ hn
      by_cases ha : a = t
      · exact .inl (congrArg f ha.symm)
      right
      exact congrArg f (ht.2.eq_or_lt.resolve_right fun htd ↦
        hn ⟨t, ⟨lt_of_le_of_ne ht.1 ha, htd⟩, rfl⟩)
    rintro _ ⟨t, ht, rfl⟩ hne
    have hat : a < t := lt_of_le_of_ne ht.1 fun h ↦ hne (congrArg f h.symm)
    have htd : t < d := lt_of_le_of_lt ht.2 hb
    refine lt_of_le_of_ne ?_ (fun h ↦ htd.ne (hf.injective h.symm))
    rw [he]
    exact le_of_not_gt (wf.not_lt_min _ (mem_image_of_mem f hat))
  exact Eventually.of_forall fun b hb ↦ (h ⟨f b, b, hb, rfl⟩).elim

private theorem small [T2Space X] [LinearOrder X] (wf : WellFounded ((· < ·) : X → X → Prop))
    [LinearOrder Y] [OrderTopology Y] [ConnectedSpace Y]
    {f : Y → X} (hf : IsOpenEmbedding f) {U : Set X} (hu : range f ⊆ U) (a : Y) :
    {z | z = f a ∨ ∃ p, Inside (f a) U z p} ∈ 𝓝 (f a) := by
  rw [← hf.map_nhds_eq]
  apply mem_map.mpr
  have hr := side wf hf hu a
  have : ConnectedSpace Yᵒᵈ := (inferInstance : ConnectedSpace Y)
  have hl := side (Y := Yᵒᵈ) wf (f := f) hf hu a
  filter_upwards [hr, hl] with b hb hb'
  rcases lt_trichotomy a b with hab | hab | hab
  · exact .inr (hb hab)
  · exact .inl (congrArg f hab.symm)
  exact .inr (hb' hab)

universe u

private theorem chart {Z : Type u} [TopologicalSpace Z] [LocallyConnectedSpace Z]
    [LocallyOrderableSpace Z] (x : Z) (U : Set Z) (ho : IsOpen U) (hx : x ∈ U) :
    ∃ (Y : Type u) (_ : TopologicalSpace Y) (_ : LinearOrder Y),
      OrderTopology Y ∧ ConnectedSpace Y ∧
        ∃ f : Y → Z, IsOpenEmbedding f ∧ range f ⊆ U ∧ x ∈ range f := by
  obtain ⟨V, hv, o, ht⟩ := LocallyOrderableSpace.out x
  obtain ⟨W, ⟨hw, hxw, hc⟩, hs⟩ := (LocallyConnectedSpace.open_connected_basis x).mem_iff.mp
    (inter_mem (ho.mem_nhds hx) hv)
  let B := (Subtype.val : V → Z) ⁻¹' W
  have he : Subtype.val '' B = W := image_preimage_eq_of_subset (by
    rw [Subtype.range_coe]
    exact hs.trans inter_subset_right)
  have hB : IsPreconnected B := IsInducing.subtypeVal.isPreconnected_image.mp
    (he.symm ▸ hc.isPreconnected)
  have : OrdConnected B := hB.ordConnected
  have : ConnectedSpace B := isConnected_iff_connectedSpace.mp
    ⟨⟨⟨x, mem_of_mem_nhds hv⟩, hxw⟩, hB⟩
  let f : B → Z := Subtype.val ∘ Subtype.val
  have hr : range f = W := (range_comp _ _).trans (by rw [Subtype.range_coe, he])
  have hf : IsOpenEmbedding f :=
    ⟨IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal, hr.symm ▸ hw⟩
  exact ⟨B, inferInstance, inferInstance, inferInstance, inferInstance, f, hf,
    hr.subset.trans (hs.trans inter_subset_left), hr.symm ▸ hxw⟩

/-- Every Hausdorff locally connected locally orderable space is monotonically normal. -/
theorem monotone [T2Space X] [LocallyConnectedSpace X] [LocallyOrderableSpace X] :
    MonotonicallyNormalSpace X := by
  classical
  let _ : LinearOrder X := linearOrderOfSTO WellOrderingRel
  have wf : WellFounded ((· < ·) : X → X → Prop) := IsWellOrder.wf (r := WellOrderingRel)
  let μ (x : X) (U : Set X) := interior {z | z = x ∨ ∃ p, Inside x U z p}
  refine ⟨⟨μ, fun x U ho hx ↦ ⟨isOpen_interior, mem_interior_iff_mem_nhds.mpr ?_⟩, ?_⟩⟩
  · obtain ⟨Y, t, o, ht, hc, f, hf, hu, a, rfl⟩ := chart x U ho hx
    exact small wf hf hu a
  intro x U _ _ y V _ _ h
  obtain ⟨z, hz, hz'⟩ := h
  have sub {a : X} {S : Set X} (ha : a ∈ S) : μ a S ⊆ S := by
    intro t ht
    rcases interior_subset ht with h | ⟨p, hp⟩
    · exact h ▸ ha
    obtain ⟨_, _, _, _, hto, ho, hs, _⟩ := hp.1
    exact hs (ho hto)
  by_contra! hn
  rcases interior_subset hz with rfl | ⟨p, hp⟩
  · exact hn.1 (sub (by assumption) hz')
  rcases interior_subset hz' with rfl | ⟨q, hq⟩
  · exact hn.2 (sub (by assumption) hz)
  exact (cross hp hq hn.1 hn.2).asymm (cross hq hp hn.2 hn.1)

end TopologyByExample.LocalOrderMonotone
