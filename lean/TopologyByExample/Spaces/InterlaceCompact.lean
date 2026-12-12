/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PolishInterlace
import all TopologyByExample.Spaces.PolishInterlace

/-!
# Compact neighbourhoods in the interlaced intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishInterlace

/-- A compact neighbourhood at zero would give a last point in a nonempty
union of open blocks bounded above by a closed block. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  let o : Space := ⟨0, hneg (by simp)⟩
  obtain ⟨C, hc, hn⟩ := h.exists_compact_mem_nhds o
  obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hn
  have hm : ∀ t ∈ S, t ∈ Ioo 0 ε → t ∈ Subtype.val '' C := by
    intro t ht he'
    refine ⟨⟨t, ht⟩, hb ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |t - 0| < ε
    simpa only [sub_zero, abs_of_pos he'.1] using he'.2
  obtain ⟨b, hbk, hbe⟩ := hk ε he
  obtain ⟨a, ha, hab, hna⟩ := hq b hbe.1
  have hf : a ∈ F := interior_subset (ha.resolve_left hna).1
  have hc' := ((hc.image continuous_subtypeVal).inter_right compact_F.isClosed).inter_right
    (isClosed_Icc (a := a) (b := b))
  obtain ⟨x, ⟨⟨hx, hxf⟩, hax, hxb⟩, hmax⟩ := hc'.exists_isMaxOn
    ⟨a, ⟨hm a ha ⟨hab.1, hab.2.trans hbe.2⟩, hf⟩, le_rfl, hab.2.le⟩ continuousOn_id
  have hxS : x ∈ S := by
    obtain ⟨z, _, rfl⟩ := hx
    exact z.property
  have hpos := hab.1.trans_le hax
  have hxk : x ∉ K := fun e ↦ separate e hpos hxf
  have hlt : x < b := lt_of_le_of_ne hxb (fun e ↦ hxk (e.symm ▸ hbk))
  have hne : interior F ∩ Ioi 0 ∈ 𝓝 x := open_part.mem_nhds (hxS.resolve_left hxk)
  obtain ⟨l, r, ⟨hl, hr'⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hne
  obtain ⟨y, hxy, hy⟩ := exists_between (lt_min hr' hlt)
  have hyb := hy.trans_le (min_le_right _ _)
  have hyF := hs (show y ∈ Ioo l r from ⟨hl.trans hxy, hy.trans_le (min_le_left _ _)⟩)
  exact hxy.not_ge (hmax (show y ∈ (Subtype.val '' C ∩ F) ∩ Icc a b from
    ⟨⟨hm y (.inr hyF) ⟨hpos.trans hxy, hyb.trans hbe.2⟩, interior_subset hyF.1⟩,
      hax.trans hxy.le, hyb.le⟩))

end TopologyByExample.PolishInterlace
