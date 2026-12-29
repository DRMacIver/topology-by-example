/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FixedPointMoveOffPlane
public import TopologyByExample.Theorems.FixedPointSupportedSpace
public import TopologyByExample.Theorems.FixedPointChartArc
import TopologyByExample.Theorems.FixedPointAvoidance

/-!
# Removing arc intersections while preserving fixed point germs

If a closed set of arc parameters contains no fixed parameter,
the corresponding image and the original arc meet in a compact
set disjoint from the fixed set. The required perturbation can
have support in a compact neighbourhood of those contacts still
missing the fixed set.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Metric Topology
open scoped unitInterval

namespace TopologyByExample.FixedPointIndex

variable {m : ℕ} {X : Type} [MetricSpace X] [CompactSpace X]
local notation "V" => (Fin m → ℝ)

/-- Clear a closed nonfixed part of the image arc from the original
arc, preserving the fixed set and every germ there. -/
theorem protect_germs (hm : 4 ≤ m) {v : V} (hv : v ≠ 0) (hn : ‖v‖ < 1)
    {e : V → X} (he : IsOpenEmbedding e) (h : X ≃ₜ X)
    {C : Set I} (hc : IsClosed C) (hmv : ∀ s ∈ C, h (chartArc e v s) ≠ chartArc e v s) :
    ∃ P ∈ Isotopy.supportedIn (range e), (∀ y, P.map 1 (h y) = y ↔ h y = y) ∧
      (∀ y, h y = y → (P.map 1 ∘ h) =ᶠ[𝓝 y] h) ∧
      ∀ s ∈ C, P.map 1 (h (chartArc e v s)) ∉ range (chartArc e v) := by
  let a := chartArc e v
  let b := h ∘ a ∘ ((↑) : C → I)
  let := isCompact_iff_compactSpace.mp hc.isCompact
  have hb : OnChartLines m b :=
    ((chartArc.onChartLines he hv hn).restrict hc.isClosedEmbedding_subtypeVal).move h
  let L := range fun s : I ↦ (s : ℝ) • v
  have hL : IsCompact L := isCompact_range (continuous_subtypeVal.smul continuous_const)
  have heL : e '' L = range a := (range_comp e _).symm
  have hp : ∀ y ∈ L, y ∈ Submodule.span ℝ ({v, (0 : V)} : Set V) := by
    rintro _ ⟨s, rfl⟩
    exact Submodule.smul_mem _ _ (Submodule.subset_span (mem_insert _ _))
  let U := range e ∩ {x | h x ≠ x}
  have hu : IsOpen U := he.isOpen_range.inter (isOpen_ne_fun h.continuous continuous_id)
  have hsub : range b ∩ e '' L ⊆ U := by
    rintro _ ⟨⟨s, rfl⟩, hs⟩
    exact ⟨image_subset_range _ _ hs, fun h' ↦ hmv _ s.property (h.injective h')⟩
  obtain ⟨D, hd, hD, hcl⟩ := normal_exists_closure_subset
    ((isCompact_range hb.embedding.continuous).isClosed.inter (hL.image he.continuous).isClosed)
    hu hsub
  obtain ⟨r, hr, hgap⟩ := displacement_gap isClosed_closure.isCompact h.continuous
    (fun x hx ↦ (hcl hx).2)
  obtain ⟨P, hP, hsmall, hmiss⟩ := hb.move_off_plane hm he hL hp hd hD hr
  have hdu : D ⊆ U := subset_closure.trans hcl
  refine ⟨P, fun t y hy ↦ hP t y (fun h ↦ hy (hdu h).1),
    fun y ↦ ⟨fun heq ↦ ?_, fun heq ↦ ?_⟩, fun y hy ↦ ?_, fun s hs ↦ ?_⟩
  · by_cases hy : y ∈ D
    · have hlt := hsmall 1 (h y)
      rw [heq, dist_comm] at hlt
      exact (hlt.not_ge (hgap y (subset_closure hy))).elim
    exact (P.map 1).injective (heq.trans (hP 1 y hy).symm)
  · rw [heq]
    exact hP _ _ fun h ↦ (hdu h).2 heq
  · have hmem : h y ∈ (closure D)ᶜ := by
      rw [hy]
      exact fun h ↦ (hcl h).2 hy
    filter_upwards [(isClosed_closure.isOpen_compl.preimage h.continuous).mem_nhds hmem]
      with x hx
    exact hP _ _ fun h ↦ hx (subset_closure h)
  rw [heL] at hmiss
  exact hmiss ⟨s, hs⟩

end TopologyByExample.FixedPointIndex
