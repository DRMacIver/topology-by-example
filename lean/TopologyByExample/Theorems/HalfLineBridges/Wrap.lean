/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.Windows
import Mathlib.Order.Interval.Set.IsoIoo
import Mathlib.Tactic.Linarith

/-!
# The remaining arc on a circle

After a bounded closed interval has been removed from the real chart,
the remaining points form one open contractible arc passing through
the point at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Bands

open Circles

local instance pos_two : Fact (0 < (2 : ℝ)) := ⟨by norm_num⟩

/-- The omitted point of a strip. -/
def pole : Loop := ((-1 : ℝ) : Loop)

theorem range_strip : range strip = {pole}ᶜ := by
  let e := AddCircle.openPartialHomeomorphCoe (2 : ℝ) (-1)
  rw [← show e.target = {pole}ᶜ from rfl, ← e.image_source_eq_target]
  have h : e.source = Ioo (-1 : ℝ) 1 := by
    change Ioo (-1 : ℝ) (-1 + 2) = _
    norm_num
  rw [h]
  ext y
  constructor
  · rintro ⟨x, rfl⟩
    exact ⟨_, (orderIsoIooNegOneOne ℝ x).property, rfl⟩
  rintro ⟨x, hx, rfl⟩
  obtain ⟨t, ht⟩ := (orderIsoIooNegOneOne ℝ).surjective ⟨x, hx⟩
  exact ⟨t, by rw [strip, ht]; rfl⟩

/-- The coordinate in the interval of length two. -/
def coord (x : ℝ) : ℝ := (orderIsoIooNegOneOne ℝ x).val

theorem increasing : StrictMono coord :=
  fun _ _ h ↦ (orderIsoIooNegOneOne ℝ).strictMono h

theorem across (a b : ℝ) : coord b < coord a + 2 := by
  have ha : -1 < coord a := (orderIsoIooNegOneOne ℝ a).property.1
  have hb : coord b < 1 := (orderIsoIooNegOneOne ℝ b).property.2
  linarith

theorem complementary {a b : ℝ} (h : a ≤ b) :
    ((↑) : ℝ → Loop) '' Ioo (coord b) (coord a + 2) = (strip '' Icc a b)ᶜ := by
  have hi := AddCircle.injOn_coe_Ico (2 : ℝ) (coord a)
  have hab := increasing.monotone h
  ext y
  constructor
  · rintro ⟨t, ht, rfl⟩ ⟨x, hx, he⟩
    have hh : coord x = t := hi ⟨increasing.monotone hx.1, across _ _⟩
      ⟨hab.trans ht.1.le, ht.2⟩ he
    exact ht.1.not_ge (hh ▸ increasing.monotone hx.2)
  intro hy
  let z := AddCircle.equivIco (2 : ℝ) (coord a) y
  have hz : (z.val : Loop) = y := AddCircle.coe_equivIco
  refine ⟨z.val, ⟨?_, z.property.2⟩, hz⟩
  by_contra! hs
  have ht : z.val ∈ Ioo (-1 : ℝ) 1 :=
    ⟨lt_of_lt_of_le (orderIsoIooNegOneOne ℝ a).property.1 z.property.1,
      lt_of_le_of_lt hs (orderIsoIooNegOneOne ℝ b).property.2⟩
  obtain ⟨x, hx⟩ := (orderIsoIooNegOneOne ℝ).surjective ⟨z.val, ht⟩
  have he : coord x = z.val := congrArg Subtype.val hx
  exact hy ⟨x, ⟨increasing.le_iff_le.mp (he.symm ▸ z.property.1),
    increasing.le_iff_le.mp (he.symm ▸ hs)⟩, (congrArg ((↑) : ℝ → Loop) he).trans hz⟩

variable {Y : Type} [TopologicalSpace Y] {e : Loop → Y}

/-- The chart wrapping around the omitted point. -/
def wrap (he : IsOpenEmbedding e) {a b : ℝ} (h : a ≤ b) : Patch Y :=
  Patch.window (Ioo (coord b) (coord a + 2)) isOpen_Ioo (convex_Ioo _ _)
    (nonempty_Ioo.mpr (across _ _)) (e ∘ ((↑) : ℝ → Loop))
    (fun _ hx _ hy hxy ↦ AddCircle.injOn_coe_Ico (2 : ℝ) (coord a)
      ⟨(increasing.monotone h).trans hx.1.le, hx.2⟩
      ⟨(increasing.monotone h).trans hy.1.le, hy.2⟩ (he.injective hxy))
    (fun t _ ↦ by rw [← map_map, project, he.map_nhds_eq]; rfl)

theorem wrap_set (he : IsOpenEmbedding e) {a b : ℝ} (h : a ≤ b) :
    (wrap he h).set = e '' (strip '' Icc a b)ᶜ := by
  change (e ∘ ((↑) : ℝ → Loop)) '' Ioo (coord b) (coord a + 2) = _
  rw [image_comp, complementary h]

end Bands

end TopologyByExample.HalfLineBridges
