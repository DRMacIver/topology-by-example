/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Haar.Basic
import Mathlib.MeasureTheory.Group.Prod

/-!
# The difference map on products with positive open images

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open scoped Pointwise

/-- Some translate of the second positive set meets the first in
positive measure. -/
private theorem translate {A B : Set ℝ} (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hA : volume A ≠ 0) (hB : volume B ≠ 0) :
    ∃ t : ℝ, volume {x | t + x ∈ A ∧ x ∈ B} ≠ 0 := by
  let T := fun z : ℝ × ℝ ↦ (z.1 + z.2, z.2)
  have hm := measurePreserving_add_prod (volume : Measure ℝ) volume
  have he := hm.measure_preimage (ha.prod hb).nullMeasurableSet
  rw [Measure.prod_apply (hm.measurable (ha.prod hb)), Measure.prod_prod] at he
  by_contra! h
  have hz : (fun t ↦ volume (Prod.mk t ⁻¹' (T ⁻¹' (A ×ˢ B)))) = fun _ ↦ 0 := funext h
  rw [hz, lintegral_zero] at he
  exact mul_ne_zero hA hB he.symm

/-- Differences of positive measurable sets contain a nonempty open set. -/
theorem interior_difference {A B : Set ℝ} (ha : MeasurableSet A) (hb : MeasurableSet B)
    (hA : volume A ≠ 0) (hB : volume B ≠ 0) : (interior (A - B)).Nonempty := by
  obtain ⟨t, ht⟩ := translate ha hb hA hB
  let E := {x : ℝ | t + x ∈ A ∧ x ∈ B}
  have he : MeasurableSet E := (ha.preimage (measurable_const.add measurable_id)).inter hb
  have hn := Measure.sub_mem_nhds_zero_of_addHaar_pos volume E he (pos_iff_ne_zero.mpr ht)
  refine ⟨t + 0, mem_interior_iff_mem_nhds.mpr
    (mem_of_superset ((isOpenMap_add_left t).image_mem_nhds hn) ?_)⟩
  rintro _ ⟨r, hr, rfl⟩
  obtain ⟨x, hx, y, hy, rfl⟩ := Set.mem_sub.mp hr
  change t + (x - y) ∈ A - B
  rw [← add_sub_assoc]
  exact Set.sub_mem_sub hx.1 hy.2

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- When all nonempty open sets in the two factors have images of
positive outer measure, their difference map sends nonempty open sets
to somewhere dense subsets of the real line. -/
theorem difference_open {f : X → ℝ} {g : Y → ℝ}
    (hf : ∀ U, IsOpen U → U.Nonempty → volume (f '' U) ≠ 0)
    (hg : ∀ V, IsOpen V → V.Nonempty → volume (g '' V) ≠ 0)
    (W : Set (X × Y)) (hw : IsOpen W) (hn : W.Nonempty) :
    (interior (closure ((fun p ↦ f p.1 - g p.2) '' W))).Nonempty := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hn
  obtain ⟨U, V, hu, hv, hx, hy, hs⟩ := isOpen_prod_iff.mp hw x y hxy
  let A := f '' U
  let B := g '' V
  have ha : volume (closure A) ≠ 0 := fun h ↦ hf U hu ⟨_, hx⟩ (measure_mono_null subset_closure h)
  have hb : volume (closure B) ≠ 0 := fun h ↦ hg V hv ⟨_, hy⟩ (measure_mono_null subset_closure h)
  apply (interior_difference isClosed_closure.measurableSet isClosed_closure.measurableSet
    ha hb).mono
  apply interior_mono
  have hc : Continuous (fun p : ℝ × ℝ ↦ p.1 - p.2) := continuous_fst.sub continuous_snd
  refine Set.sub_subset_iff.mpr fun a ha b hb ↦ ?_
  have hm : (a, b) ∈ closure (A ×ˢ B) := by rw [closure_prod_eq]; exact ⟨ha, hb⟩
  refine closure_mono ?_ (image_closure_subset_closure_image hc (mem_image_of_mem _ hm))
  rintro _ ⟨⟨_, _⟩, ⟨⟨u, hu, rfl⟩, ⟨v, hv, rfl⟩⟩, rfl⟩
  exact ⟨(u, v), hs ⟨hu, hv⟩, rfl⟩

/-- Such maps pull meagre sets back to meagre sets. -/
theorem meagre_preimage {f : X → Y} (hf : Continuous f)
    (ho : ∀ W, IsOpen W → W.Nonempty → (interior (closure (f '' W))).Nonempty)
    {M : Set Y} (hm : IsMeagre M) : IsMeagre (f ⁻¹' M) := by
  obtain ⟨B, hn, hc, rfl⟩ := isMeagre_iff_eq_countable_union_isNowhereDense.mp hm
  rw [sUnion_eq_biUnion, preimage_iUnion₂]
  apply isMeagre_biUnion hc
  intro D hd
  apply IsNowhereDense.isMeagre
  apply not_nonempty_iff_eq_empty.mp
  intro h
  have hs : closure (f ⁻¹' D) ⊆ f ⁻¹' closure D :=
    closure_minimal (preimage_mono subset_closure) (isClosed_closure.preimage hf)
  have hp := (ho _ isOpen_interior h).mono (interior_mono
    (closure_minimal (image_subset_iff.mpr (interior_subset.trans hs)) isClosed_closure))
  rw [hn _ hd] at hp
  exact not_nonempty_empty hp

/-- A meagre range of differences forces the whole product to be meagre. -/
theorem meagre_product {f : X → ℝ} {g : Y → ℝ} (hc : Continuous f) (hd : Continuous g)
    (hf : ∀ U, IsOpen U → U.Nonempty → volume (f '' U) ≠ 0)
    (hg : ∀ V, IsOpen V → V.Nonempty → volume (g '' V) ≠ 0)
    (hm : IsMeagre (range f - range g)) : IsMeagre (univ : Set (X × Y)) := by
  have h := meagre_preimage ((hc.comp continuous_fst).sub (hd.comp continuous_snd))
    (difference_open hf hg) hm
  exact h.mono fun p _ ↦ Set.sub_mem_sub (mem_range_self p.1) (mem_range_self p.2)

/-- The difference set meets null sets countably and is meagre. -/
theorem NullTuples.difference_set (hs : NullTuples S) :
    (∀ N : Set ℝ, volume N = 0 → ((S - S) ∩ N).Countable) ∧ IsMeagre (S - S) :=
  ⟨fun _ h ↦ hs.countable_difference h, hs.meagre_difference⟩

end TopologyByExample.BooleanSierpinski
