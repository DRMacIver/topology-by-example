/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ChartWGroup.Vertical
public import TopologyByExample.Theorems.ChartWGroup.Long

/-!
# Two limits at each attached interval

Deleting the central vertical together with the origin leaves a
connected plane stage. Some other point over the same cut must then
be approachable from the left. At the same heights the original
vertical approaches the origin.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ChartWGroup

open ChartGood GoodManifold OrdinalCombinatorics TopologicalSpace

variable {D : StageData} (H : Model D) (a : PositiveIndex)

private def left (D : StageData) (a : PositiveIndex) : Set D.Space :=
  proj ⁻¹' Iio (positiveCut a)

private theorem slit_row (D : StageData) (t : Ioo (0 : ℝ) 1)
    {x : OpenLongRay} (hne : x ≠ positiveCut a) (hx : x.val < cut (next a.val)) :
    row D t x ∈ slit D a := by
  refine ⟨hx, ?_⟩
  rintro ⟨v, hv⟩
  exact hne ((congrArg proj hv).symm.trans (ray_proj a D v))

private theorem extra_point {p : D.Space} (he : proj p = positiveCut a)
    (hn : p ∉ range (ray D a)) :
    alt p = 1 ∧ p ≠ edge D a icoZero := by
  constructor
  · refine (alt_mem p).2.eq_or_lt.resolve_right fun h ↦ ?_
    have ht : p ∈ range (inside D) := (height_lt_one_iff p).mp h
    obtain ⟨⟨x,t⟩,rfl⟩ := ht
    change x = positiveCut a at he
    subst x
    exact hn ⟨⟨t.val,t.property.1,t.property.2.le⟩, line_inside D a t⟩
  rintro rfl
  exact hn ⟨⟨1,zero_lt_one,le_rfl⟩, dite_eq_right (by simp)⟩

include H

private theorem edge_limit :
    ∃ p ∈ closure (left D a ∩ range (inside D)),
      proj p = positiveCut a ∧ alt p = 1 ∧ p ≠ edge D a icoZero := by
  let c := positiveCut a
  let d := positiveCut ⟨next a.val, a.property.trans (lt_next _)⟩
  have hcd : c < d := strictMono_cut (lt_next _)
  obtain ⟨x, hx⟩ := exists_lt c
  obtain ⟨z, hz, hz'⟩ := exists_between hcd
  let t : Ioo (0 : ℝ) 1 := ⟨1/2, by norm_num, by norm_num⟩
  have hx' : row D t x ∈ slit D a := slit_row a D t hx.ne (hx.trans hcd)
  have hz'' : row D t z ∈ slit D a := slit_row a D t hz.ne' hz'
  have ho : IsOpen (left D a) := isOpen_Iio.preimage H.proj_continuous
  have hn : ¬ closure (left D a) ∩ slit D a ⊆ left D a := by
    intro h
    exact hz.not_ge ((show z < c from (slit_connected H a).subset_of_closure_inter_subset
      ho ⟨_,hx',hx⟩ h hz'').le)
  obtain ⟨p, ⟨hp, hps⟩, hp'⟩ := not_subset.mp hn
  have he : proj p = c := le_antisymm (closure_minimal
    (preimage_mono (Iio_subset_Iic_self (a := c))) (isClosed_Iic.preimage H.proj_continuous)
      hp) (le_of_not_gt hp')
  have hd : Dense (range (inside D)) := H.dense
  exact ⟨p, closure_minimal (hd.open_subset_closure_inter ho) isClosed_closure hp,
    he, extra_point a he hps.2⟩

/-- Every attached interval has a point distinct from the origin
which can be approached from the left at the same heights as the origin. -/
theorem paired_origins :
    ∃ p : D.Space, proj p = positiveCut a ∧ alt p = 1 ∧ p ≠ edge D a icoZero ∧
      Paired (inside D) (positiveCut a) p (edge D a icoZero) := by
  obtain ⟨p, hp, he, ht, hn⟩ := edge_limit H a
  refine ⟨p, he, ht, hn, fun b hb U hu V hv ↦ ?_⟩
  have : Nonempty (Ioo (0 : ℝ) 1) := (nonempty_Ioo.mpr zero_lt_one).to_subtype
  obtain ⟨t₀, ht₀⟩ := eventually_atTop.mp
    ((H.limit a).eventually (eventually_mem_set.mpr (interior_mem_nhds.mpr hv)))
  have h1 : b < proj p := hb.trans_eq he.symm
  have h2 : t₀.val < alt p := t₀.property.2.trans_eq ht.symm
  have hm := inter_mem (inter_mem hu (H.proj_continuous.continuousAt.preimage_mem_nhds
    (lt_mem_nhds h1))) (H.vertical.continuousAt.preimage_mem_nhds (lt_mem_nhds h2))
  obtain ⟨_, ⟨⟨hx, hb'⟩, ht'⟩, hc, ⟨⟨x,t⟩,rfl⟩⟩ := mem_closure_iff_nhds.mp hp _ hm
  have hv' : V ∈ 𝓝 (row D t (positiveCut a)) :=
    mem_interior_iff_mem_nhds.mp (ht₀ t (show t₀.val < t.val from ht').le)
  have hy := inter_mem (lt_mem_nhds hb)
    ((H.row_continuous t).continuousAt.preimage_mem_nhds hv')
  obtain ⟨l,r,⟨hl,hr⟩,hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hy
  obtain ⟨z, hz, hz'⟩ := exists_between hl
  have hh := hs ⟨hz, hz'.trans hr⟩
  exact ⟨x, ⟨hb',hc⟩, z, ⟨hh.1, hz'⟩, t, hx, hh.2⟩

end TopologyByExample.ChartWGroup
