/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointVerticalDrop
import TopologyByExample.Theorems.FixedPointCompactExtension

/-!
# Removing all fixed points on the bottom edge by a vertical shift

Suppose every projected return in a compact neighbourhood of the
strip starts on the axis, and just outside its ends has negative
height. A downward shift sending the top below the bottom then
eliminates exactly the fixed points of the bottom edge.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex.ChartStrip

variable {n : ℕ} {X : Type} [MetricSpace X] {c : ℝ → ℝ} {e : Space n → X}

/-- A drop supported in a neighbourhood of the strip eliminates all
fixed points on its bottom edge and preserves the germs elsewhere. -/
theorem drop_removal (he : IsOpenEmbedding e) (g : X ≃ₜ X)
    (hc : Continuous c) (hn : ∀ s ∈ Icc 0 1, 0 ≤ c s)
    (hβ : ∀ s ∈ Icc 0 1, g (e (s, 0, 0)) = e (s, c s, 0))
    {D : Set (Space n)} (hd : IsCompact D) (hi : stripSet n c ⊆ interior D)
    (hr : ∀ s z w u, (s, z, w) ∈ D → (s, u, w) ∈ D →
      g (e (s, z, w)) = e (s, u, w) → z = 0 ∧ w = 0 ∧ (s ∉ Icc 0 1 → u < 0)) :
    ∃ F ∈ Isotopy.supportedIn (range e),
      (∀ x, F.map 1 (g x) = x ↔ g x = x ∧ x ∉ range (bottom e)) ∧
      ∀ x, g x = x → x ∉ range (bottom e) → F.map 1 =ᶠ[𝓝 x] id := by
  obtain ⟨H, hH, hdown, hdrop⟩ := vertical_drop hc hn isOpen_interior hi
  have hD : H ∈ Isotopy.supportedIn D :=
    fun t y hy ↦ hH t y fun h ↦ hy (interior_subset h)
  obtain ⟨F, hF, hF'⟩ := extend_compact_isotopy he hd hD
  have hB : range (bottom e) ⊆ e '' D := range_subset_iff.mpr fun s ↦
    mem_image_of_mem _ (interior_subset (hi (stripSet_bottom n hn s.property)))
  have hout (x) (hx : g x = x) (hb : x ∉ range (bottom e)) : x ∉ e '' D := by
    rintro ⟨⟨s, z, w⟩, hy, rfl⟩
    obtain ⟨rfl, rfl, hs⟩ := hr s z w z hy hy hx
    exact hb ⟨⟨s, not_not.mp (mt hs (lt_irrefl _))⟩, rfl⟩
  have hfree (x) (hx : x ∈ e '' D) : F.map 1 (g x) ≠ x := by
    intro h
    have hy : g x ∈ e '' D := by
      by_contra h'
      exact h' (mem_of_eq_of_mem ((hF 1 _ h').symm.trans h) hx)
    obtain ⟨y, hys, rfl⟩ := hx
    obtain ⟨⟨s, u, w⟩, hu, heq⟩ := hy
    obtain ⟨z, hz, hz'⟩ := hdown s u w
    have hy' : y = (s, z, w) := he.injective (by rw [← h, ← heq, hF', hz'])
    subst y
    obtain ⟨rfl, rfl, hs⟩ := hr s z w u hys hu heq.symm
    have hseg : s ∈ Icc (0 : ℝ) 1 := not_not.mp (mt hs hz.not_gt)
    have hc' : u = c s := congrArg (fun p : Space n ↦ p.2.1)
      (he.injective (heq.trans (hβ s hseg)))
    subst u
    have hneg := hdrop s hseg
    rw [hz'] at hneg
    exact (lt_irrefl (0 : ℝ)) hneg
  refine ⟨F, fun t y hy ↦ hF t y fun h ↦ hy (image_subset_range _ _ h),
    fun x ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩, fun x hx hb ↦ ?_⟩
  · have hn' : x ∉ e '' D := fun hx ↦ hfree _ hx h
    exact ⟨(F.map 1).injective (h.trans (hF 1 x hn').symm), mt (@hB x) hn'⟩
  · rw [h.1]
    exact hF _ _ (hout x h.1 h.2)
  exact Filter.eventually_of_mem
    ((hd.image he.continuous).isClosed.isOpen_compl.mem_nhds (hout x hx hb))
    (fun y hy ↦ hF 1 y hy)

end TopologyByExample.FixedPointIndex.ChartStrip
