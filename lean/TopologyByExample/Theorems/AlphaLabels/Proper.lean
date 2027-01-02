/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Tests
public import TopologyByExample.Theorems.AlphaFibres.All

/-!
# The proper image tests on a space of labels

For a countable compact set of labels the entire label space
tests every proper image. For larger compacta the test on the
whole label space still gives a necessary condition.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Labels.Model

variable {X K : Type*} [TopologicalSpace X] [T2Space X] [TopologicalSpace K]
  [FirstCountableTopology K] {e : K → X} {g : ℕ → K} {W : Kind → Set (Set ℕ)} {k : Kind}

theorem compact_test (h : Model e g W) (hp : ProperImages k X) {F : Set K}
    (hf : IsCompact F) (hc : (𝓝ˢ F).IsCountablyGenerated) (hn : F.Nonempty) :
    g ⁻¹' F ∈ W k := by
  obtain ⟨t, ht⟩ := hn
  refine (h.read hf hc ht).mp ((properImages_iff.mp hp) _ (hf.image h.embedding.continuous)
    ?_ _ (mem_image_of_mem _ ht))
  exact (h.embedding.isEmbedding.homeomorphImage F).symm.isEmbedding.isInducing
    |>.firstCountableTopology

variable [CompactSpace K]

theorem necessary (h : Model e g W) (hp : ProperImages k X) : univ ∈ W k :=
  h.compact_test hp isCompact_univ (by rw [isOpen_univ.nhdsSet_eq]; infer_instance)
    ⟨g 0, trivial⟩

theorem all [Countable K] (h : Model e g W) (hw : univ ∈ W k) : AllProperImages k X := by
  intro Y _ f hf hs
  have ht := h.read (k := k) isCompact_univ (countable_outer isCompact_univ (to_countable univ))
    (mem_univ (g 0))
  have hc := isCompact_univ.image h.embedding.continuous
  have hm := mem_image_of_mem e (mem_univ (g 0))
  refine Fibres.minimum Collapse.continuous_mk (Collapse.isClosedMap_mk hc.isClosed)
    Collapse.surjective_mk (Along.away hm) ?_ ?_ ?_ (ht.mpr hw) hf hs
  · rwa [collapse_fibre hm]
  · rw [collapse_fibre hm]
    exact (to_countable _).image _
  intro a ha
  apply h.isolated a
  rintro ⟨t, rfl⟩
  exact ha (Collapse.mk_eq_mk_of_mem (mem_image_of_mem _ (mem_univ t)) hm)

theorem proper_iff [Countable K] (h : Model e g W) :
    ProperImages k X ↔ univ ∈ W k := ⟨h.necessary, fun hw ↦ (h.all hw).first⟩

theorem all_iff [Countable K] (h : Model e g W) :
    AllProperImages k X ↔ univ ∈ W k := ⟨fun hp ↦ h.necessary hp.first, h.all⟩

end TopologyByExample.Alpha.Labels.Model
