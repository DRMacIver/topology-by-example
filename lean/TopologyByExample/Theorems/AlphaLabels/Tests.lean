/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaLabels.Model
import all TopologyByExample.Theorems.AlphaInjection
import all TopologyByExample.Theorems.AlphaProperties
import all TopologyByExample.Theorems.AlphaBreaks
import all TopologyByExample.Theorems.CantorBendixsonRank

/-!
# Profiles on a space with compact labels

Singleton tests read the ordinary profile. The labels occurring
in one fibre of any proper map suffice for the corresponding
selection test, as long as they have countable outer character.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology

namespace TopologyByExample.Alpha.Labels.Model

variable {X Y K : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace K]
  {e : K → X} {g : ℕ → K} {W : Kind → Set (Set ℕ)} {k : Kind}

theorem small (h : Model e g W) [Countable K] : Countable X := by
  have hs := (countable_range e).union h.countable
  simpa only [union_compl_self, countable_univ_iff] using hs

theorem derivative (h : Model e g W) : cbDerivedSet univ ⊆ range e :=
  fun a ha ↦ by_contra fun he ↦ not_mem_cbDerivedSet_univ_iff_isOpen_singleton.mpr
    (h.isolated a he) ha

variable [T2Space X]

theorem trace (h : Model e g W) {f : X → Y} {b : Y}
    (hf : Continuous f) (hc : IsClosedMap f) (hs : Surjective f)
    (hk : IsCompact (f ⁻¹' {b})) (hb : (𝓝ˢ (e ⁻¹' (f ⁻¹' {b}))).IsCountablyGenerated)
    (hw : g ⁻¹' (e ⁻¹' (f ⁻¹' {b})) ∈ W k) : Selects k b := by
  let F := e ⁻¹' (f ⁻¹' {b})
  have hF : IsCompact F := h.embedding.isProperMap.isCompact_preimage hk
  rcases F.eq_empty_or_nonempty with he | ⟨t, ht⟩
  · refine Fibres.via_derivative hf hc hs hk fun a ha ↦ ?_
    obtain ⟨t, rfl⟩ := h.derivative ha.2
    exact (he.subset (show t ∈ F from ha.1)).elim
  refine Fibres.via_collapse (hF.image h.embedding.continuous) (mem_image_of_mem e ht)
    ((h.read hF hb ht).mpr hw) hf hc hs hk ?_ ?_
  · rintro a ⟨ha, hn⟩
    apply h.isolated a
    rintro ⟨u, rfl⟩
    exact hn ⟨u, ha, rfl⟩
  exact countable_empty.mono fun _ h ↦ (h.2 (image_preimage_subset _ _ h.1)).elim

variable [FirstCountableTopology K]

theorem point (h : Model e g W) (t : K) : Selects k (e t) ↔ g ⁻¹' {t} ∈ W k := by
  have hv := h.read (k := k) isCompact_singleton
    (countable_outer isCompact_singleton (countable_singleton t)) (mem_singleton t)
  have he := Along.empty (k := k) (x := e t) (z := fun _ ↦ e t) tendsto_const_nhds
  refine he.symm.trans (Iff.trans ?_ hv)
  apply iff_of_eq
  exact congrArg (fun F ↦ Selects k (Collapse.mk F (e t)))
    (show Along.fibre (e t) (fun _ ↦ e t) ∅ = e '' {t} by
      rw [Along.fibre, image_empty, insert_empty_eq, image_singleton])

theorem space_iff (h : Model e g W) : Space k X ↔ ∀ t, g ⁻¹' {t} ∈ W k := by
  refine ⟨fun hs t ↦ (h.point t).mp (hs.out _), fun hw ↦ ⟨fun a ↦ ?_⟩⟩
  by_cases ha : a ∈ range e
  · obtain ⟨t, rfl⟩ := ha
    exact (h.point t).mpr (hw t)
  intro s hs _
  exact ((hs 0).2.1 (Finite.of_sdiff ((hs 0).2.2 _ ((h.isolated a ha).mem_nhds rfl))
    (finite_singleton _))).elim

end TopologyByExample.Alpha.Labels.Model
