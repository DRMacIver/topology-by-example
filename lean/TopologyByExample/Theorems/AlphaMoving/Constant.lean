/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaMoving.Basic
public import TopologyByExample.Theorems.AlphaProductsCompactRows
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks

/-!
# Constant and moving limits for infinite thinning

For a common limit, uniform thinning is precisely α₃. With completely
unrestricted row limits it splits into α₃ and the moving condition,
since one type of row must occur infinitely often.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X] {x : X} {s : ℕ → ℕ → X}

/-- The local form of simultaneous thinning at a common limit. -/
theorem Selects.thin (h : Selects .three x) (hs : ∀ i, Tendsto (s i) atTop (𝓝 x)) :
    ThinRows x s := by
  obtain ⟨u, hu, hp, -⟩ := h.realise
  have hz : ∀ i, Tendsto (s i) atTop (@nhds X u x) := by rwa [hu]
  obtain ⟨B, hb, he⟩ := @CompactProducts.thin X u hp s x hz
  rw [hu] at he
  obtain ⟨r, hr, hi⟩ := extraction_of_frequently_atTop
    (Nat.frequently_atTop_iff_infinite.mpr hb)
  choose c hc hm using fun i ↦ extraction_of_frequently_atTop
    (Nat.frequently_atTop_iff_infinite.mpr (hi i))
  refine ⟨r, c, hr, hc, fun U hU ↦ ?_⟩
  obtain ⟨N, hn⟩ := ((he U hU).image Prod.fst).bddAbove
  filter_upwards [hr.tendsto_atTop.eventually (eventually_gt_atTop N)] with i hi' j
  exact by_contra fun hv ↦ hi'.not_ge (hn (mem_image_of_mem _
    (show (r i, c i j) ∈ {p ∈ B | s p.1 p.2 ∉ U} from ⟨hm i j, hv⟩)))

/-- Keeping infinitely many infinite subrows uniformly suffices even for set capture. -/
theorem three_iff_thin :
    Selects .three x ↔ ∀ s : ℕ → ℕ → X, (∀ i, Tendsto (s i) atTop (𝓝 x)) → ThinRows x s := by
  refine ⟨fun h _ ↦ h.thin, fun h ↦ selects_iff_disjoint.mpr fun S hs _ ↦ ?_⟩
  choose s hi hm ht using fun i ↦ tendsto_of_infinite (hs i).2.2 (hs i).2.1
  obtain ⟨r, c, hr, hc, he⟩ := h s ht
  refine ⟨⋃ i, range (s (r i) ∘ c i), fun U hu ↦ ?_,
    (infinite_range_of_injective hr.injective).mono ?_⟩
  · obtain ⟨N, hn⟩ := eventually_atTop.mp (he U hu)
    refine ((finite_Iio N).biUnion fun i _ ↦ (hs (r i)).2.2 U hu).subset ?_
    rintro _ ⟨ha, hv⟩
    obtain ⟨i, j, rfl⟩ := mem_iUnion.mp ha
    exact mem_iUnion₂.mpr ⟨i, lt_of_not_ge fun h ↦ hv (hn i h j), hm _ _, hv⟩
  rintro _ ⟨i, rfl⟩
  exact (infinite_range_of_injective ((hi (r i)).comp (hc i).injective)).mono
    (subset_inter (range_subset_iff.mpr fun _ ↦ hm _ _)
      (subset_iUnion (fun j ↦ range (s (r j) ∘ c j)) i))

/-- Discarding rows before thinning keeps the conclusion. -/
theorem ThinRows.of_comp {r : ℕ → ℕ} (h : ThinRows x (s ∘ r)) (hr : StrictMono r) :
    ThinRows x s := by
  obtain ⟨a, b, ha, hb, he⟩ := h
  exact ⟨r ∘ a, b, hr.comp ha, hb, he⟩

/-- Exact separation of the contributions of stationary and moving limits. -/
theorem thinRows_iff :
    (∀ (z : ℕ → X) (s : ℕ → ℕ → X), Tendsto z atTop (𝓝 x) →
      (∀ i, Tendsto (s i) atTop (𝓝 (z i))) → ThinRows x s) ↔
    Selects .three x ∧ MovingRows x := by
  refine ⟨fun h ↦ ⟨three_iff_thin.mpr fun s ↦ h _ s tendsto_const_nhds,
    fun _ _ _ ↦ h _ _⟩, fun ⟨h, hm⟩ z s hz hs ↦ ?_⟩
  by_cases he : ∃ᶠ i in atTop, z i = x
  · obtain ⟨r, hr, he'⟩ := extraction_of_frequently_atTop he
    exact (h.thin (s := s ∘ r) fun i ↦ (he' i) ▸ hs (r i)).of_comp hr
  obtain ⟨r, hr, he'⟩ := extraction_of_frequently_atTop (not_frequently.mp he).frequently
  exact (hm (s := s ∘ r) (z := z ∘ r) he' (hz.comp hr.tendsto_atTop)
    fun _ ↦ hs _).of_comp hr

end TopologyByExample.Alpha
