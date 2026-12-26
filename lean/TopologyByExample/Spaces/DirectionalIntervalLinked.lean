/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.DirectionalIntervalCenter
public import TopologyByExample.Spaces.DirectionalIntervalObstruction

/-!
# Common sequence limits distinguish the central labels

Opposite labels have disjoint sectors, while each is linked by a common
sequence to the ordinary point in the same fibre.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.DirectionalInterval

open Point

/-- Two points occur as limits of the same sequence. -/
def Linked {Y : Type*} [TopologicalSpace Y] (x y : Y) : Prop :=
  ∃ u : ℕ → Y, Tendsto u atTop (𝓝 x) ∧ Tendsto u atTop (𝓝 y)

variable {Y Z : Type*} [TopologicalSpace Y] [TopologicalSpace Z] {x y : Y}

theorem Linked.map (h : Linked x y) {f : Y → Z} (hf : Continuous f) : Linked (f x) (f y) := by
  obtain ⟨u, hx, hy⟩ := h
  exact ⟨f ∘ u, (hf.tendsto _).comp hx, (hf.tendsto _).comp hy⟩

theorem Linked.eq [T2Space Y] (h : Linked x y) : x = y := by
  obtain ⟨u, hx, hy⟩ := h
  exact tendsto_nhds_unique hx hy

/-- The chosen central label is linked to every label at its level. -/
theorem linked_center (p : Space) : Linked p (center (level p)) := by
  rcases p.property with h | h | h
  · have hnb : (𝓝 p ⊓ 𝓝 (center (level p))).NeBot := by
      rw [neBot_iff]
      intro he
      obtain ⟨U, hu, V, hv, hd⟩ := Filter.inf_eq_bot_iff.mp he
      obtain ⟨W, hw, ho, hp⟩ := mem_nhds_iff.mp hu
      obtain ⟨T, ht, hr, hq⟩ := mem_nhds_iff.mp hv
      have hm := (isOpen_segment zero_lt_one).isOpenEmbedding_subtypeVal.isOpenMap
      obtain ⟨z, ⟨a, ha, haz⟩, ⟨b, hb, hbz⟩⟩ :=
        meet_ordinary (hm _ ho) (hm _ hr) ⟨p, hp, rfl⟩
          ⟨center (level p), hq, center_inner (x := level p) h⟩
      obtain rfl : a = b := Subtype.ext (haz.trans hbz.symm)
      exact disjoint_left.mp (Set.disjoint_iff_inter_eq_empty.mpr hd) (hw ha) (ht hb)
    obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝 p ⊓ 𝓝 (center (level p)))
    exact ⟨u, tendsto_inf.mp hu⟩
  · have he : center (level p) = p := Subtype.ext (by simp [center, level, h, coord])
    rw [he]
    exact ⟨fun _ ↦ p, tendsto_const_nhds, tendsto_const_nhds⟩
  have he : center (level p) = p := Subtype.ext (by simp [center, level, h, coord])
  rw [he]
  exact ⟨fun _ ↦ p, tendsto_const_nhds, tendsto_const_nhds⟩

/-- Two opposite labels cannot have a common convergent sequence. -/
theorem not_linked_opposite (t : ℝ) : ¬Linked (left t) (right t) := by
  rintro ⟨u, hu, hv⟩
  obtain ⟨n, h, h'⟩ := ((tendsto_point.mp hu).2.and (tendsto_point.mp hv).2).exists
  obtain ⟨he, he'⟩ := same_level h h' rfl
  cases he.symm.trans he'

/-- Being linked to every point of the fibre characterises its centre. -/
theorem eq_center_of_linked {p : Space} (h : ∀ q, level q = level p → Linked q p) :
    p = center (level p) := by
  rcases p.property with hp | hp | hp
  · obtain ⟨p, hmem⟩ := p
    cases p with
    | left t =>
      let q : Space := ⟨right t, Or.inl hp⟩
      obtain ⟨u, hu, hv⟩ := (h q rfl).map continuous_subtypeVal
      exact (not_linked_opposite t ⟨u, hv, hu⟩).elim
    | right t =>
      let q : Space := ⟨left t, Or.inl hp⟩
      exact (not_linked_opposite t ((h q rfl).map continuous_subtypeVal)).elim
    | ordinary t => exact Subtype.ext (center_inner (x := level ⟨ordinary t, hmem⟩) hp).symm
  · exact Subtype.ext (by simp [center, level, hp, coord])
  exact Subtype.ext (by simp [center, level, hp, coord])

end TopologyByExample.DirectionalInterval
