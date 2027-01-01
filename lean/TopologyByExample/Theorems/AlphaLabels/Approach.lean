/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Graph
public import TopologyByExample.Theorems.AlphaCollapse.Composition
import all TopologyByExample.Theorems.AlphaMoving.Approach
import all TopologyByExample.Theorems.AlphaProperties

/-!
# Convergence at a collapsed set of labels

There are two tests. Away from the vertical section the original
convergence criterion must hold. In the label coordinate only
finitely many points can stay outside any neighbourhood of the
collapsed labels. The tube lemma gives the converse.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Labels

open Motion

variable {Y K : Type*} [TopologicalSpace Y] [TopologicalSpace K]

/-- Pull the quotient topology back to the total space. -/
@[instance_reducible] def induced (y : Y) (r : Y → K) (F : Set K) : TopologicalSpace (Source y r) :=
  TopologicalSpace.induced (Collapse.mk (edge y r '' F)) inferInstance

variable {y : Y} {r : Y → K} {F : Set K} {t : K} {k : Kind}

theorem approaches (hf : IsCompact F) (A : Set (Source y r)) :
    Approaches (edge y r '' F) A ↔ Approaches (project y r ⁻¹' {y}) A ∧
      ∀ U ∈ 𝓝ˢ F, (A \ label y r ⁻¹' U).Finite := by
  constructor
  · intro h
    refine ⟨fun W hw he ↦ h W hw (image_subset_iff.mpr fun _ _ ↦ he rfl), fun U hu ↦ ?_⟩
    obtain ⟨V, ⟨hv, hf⟩, hs⟩ := (hasBasis_nhdsSet F).mem_iff.mp hu
    exact (h _ (hv.preimage (continuous_label y r)) (image_subset_iff.mpr hf)).subset
      (sdiff_subset_sdiff_right (preimage_mono hs))
  rintro ⟨ha, hl⟩ W hw he
  obtain ⟨O, ho, rfl⟩ := isOpen_induced_iff.mp hw
  have hs : ({y} : Set Y) ×ˢ F ⊆ O := by
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    obtain rfl : a = y := ha
    exact he (mem_image_of_mem _ hb)
  obtain ⟨U, V, hu, hv, hy, hF, hs⟩ := generalized_tube_lemma isCompact_singleton hf ho hs
  have hm := ha _ (hu.preimage (continuous_project y r)) (preimage_mono hy)
  exact (hm.union (hl _ (hv.mem_nhdsSet.mpr hF))).subset fun b hb ↦
    or_iff_not_imp_left.mpr fun hn ↦ ⟨hb.1, fun h ↦ hb.2 (hs ⟨by_contra fun e ↦ hn ⟨hb.1, e⟩, h⟩)⟩

variable [T2Space Y] [T2Space K]

theorem selects (hf : IsCompact F) (ht : t ∈ F) :
    Selects k (Collapse.mk (edge y r '' F) (edge y r t)) ↔
      @Selects (Source y r) (induced y r F) k (edge y r t) := by
  have hc := Collapse.isClosedMap_mk (hf.image (continuous_edge y r)).isClosed
  exact ⟨Fibres.induced_selects Collapse.continuous_mk hc Collapse.surjective_mk
      (Along.away (mem_image_of_mem _ ht)) rfl,
    Fibres.selects_of_induced Collapse.continuous_mk hc Collapse.surjective_mk rfl⟩

theorem converges [CompactSpace K] (ho : ∀ a ≠ y, IsOpen ({a} : Set Y))
    (hf : IsCompact F) (ht : t ∈ F) (A : Set (Source y r)) :
    @Converges (Source y r) (induced y r F) (edge y r t) A ↔
      Converges y (node y r ⁻¹' A) ∧ ∀ U ∈ 𝓝ˢ F, (A \ label y r ⁻¹' U).Finite := by
  unfold induced
  rw [Fibres.induced_iff Collapse.continuous_mk
      (Collapse.isClosedMap_mk (hf.image (continuous_edge y r)).isClosed) rfl,
    collapse_fibre (mem_image_of_mem _ ht), approaches hf]
  exact and_congr_left' (Fibres.section_iff (continuous_project y r) (proper r ho).isClosedMap
    (injective_away y r) (fun _ ↦ rfl) A)

end TopologyByExample.Alpha.Labels
