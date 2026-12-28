/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.MarkedCompactness
public import TopologyByExample.Theorems.SharedExtension
public import TopologyByExample.Theorems.StarCovering
import Mathlib.Tactic.TypeStar

/-!
# Marked compactness tests in the shared extension

Any two base neighbourhoods contain a common hub. Private leaves
detect cluster points independently of the hubs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SharedExtension

variable {X Y ι : Type*} [TopologicalSpace X] [TopologicalSpace Y]

open StarCover

/-- One hub has full star in every cover of a shared extension of a nonempty space. -/
theorem stronglyStarCompact [Nonempty X] : StronglyStarCompact (SharedExtension X) := by
  intro U ho hc
  refine ⟨{hub 0}, finite_singleton _, eq_univ_of_forall fun z ↦ ?_⟩
  have h (x : X) : ∃ V ∈ U, base x ∈ V ∧ leaf x ∈ V ∧ ∀ n, hub n ∈ V := by
    obtain ⟨V, hv, hx⟩ := covered hc (base x)
    exact ⟨V, hv, hx, (ho _ hv).2 _ hx⟩
  cases z with
  | base x =>
    obtain ⟨V, hv, hm, _, hh⟩ := h x
    exact mem_star.mpr ⟨V, hv, hm, hub 0, rfl, hh _⟩
  | leaf x =>
    obtain ⟨V, hv, _, hm, hh⟩ := h x
    exact mem_star.mpr ⟨V, hv, hm, hub 0, rfl, hh _⟩
  | hub n =>
    obtain ⟨x⟩ := ‹Nonempty X›
    obtain ⟨V, hv, _, _, hh⟩ := h x
    exact mem_star.mpr ⟨V, hv, hh _, hub 0, rfl, hh _⟩

/-- The countably many hubs always have full star. -/
theorem stronglyStarLindelof : StronglyStarLindelof (SharedExtension X) := by
  intro U ho hc
  refine ⟨range hub, countable_range _, eq_univ_of_forall fun z ↦ ?_⟩
  cases z with
  | base x =>
    obtain ⟨V, hv, hm⟩ := covered hc (base x)
    exact mem_star.mpr ⟨V, hv, hm, hub 0, mem_range_self _, ((ho _ hv).2 _ hm).2 _⟩
  | leaf x =>
    obtain ⟨V, hv, hm⟩ := covered hc (base x)
    obtain ⟨hl, hh⟩ := (ho _ hv).2 _ hm
    exact mem_star.mpr ⟨V, hv, hl, hub 0, mem_range_self _, hh _⟩
  | hub n =>
    obtain ⟨V, hv, hm⟩ := covered hc (hub n)
    exact mem_star.mpr ⟨V, hv, hm, hub n, mem_range_self _, hm⟩

/-- Every point specializes to a point of the nonempty original space. -/
theorem specializationCover [Nonempty X] :
    SpecializationCover (base : X → SharedExtension X) := by
  refine ⟨embedding.continuous, ∅, subsingleton_empty, fun z ↦ .inr ?_⟩
  cases z with
  | base x => exact ⟨x, specializes_refl _⟩
  | leaf x => exact ⟨x, specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho.2 _ hx).1⟩
  | hub n =>
    obtain ⟨x⟩ := ‹Nonempty X›
    exact ⟨x, specializes_iff_forall_open.mpr fun _ ho hx ↦ (ho.2 _ hx).2 n⟩

/-- The private leaves of a shared extension supply isolated marks. -/
def marks (a : X) : OpenMarks X (SharedExtension X) where
  mark := leaf
  isolated := open_leaf
  carrier := (range hub)ᶜ
  closed := by
    apply IsOpen.isClosed_compl
    refine isOpen_iff_mem_nhds.mpr ?_
    rintro _ ⟨n, rfl⟩
    exact mem_of_superset ((open_hub n).mem_nhds rfl) (singleton_subset_iff.mpr (mem_range_self n))
  mem x := by simp
  proj
    | .base x => x
    | .leaf x => x
    | .hub _ => a
  continuousOn := by
    refine continuousOn_iff'.mpr fun U ho ↦ ⟨expand U, open_expand ho, ?_⟩
    ext z
    cases z <;> simp [expand]
  left _ := rfl

/-- Compactness tests through the private leaves and shared points. -/
theorem markedCompactness [Nonempty X] : MarkedCompactness X (SharedExtension X) := by
  obtain ⟨x⟩ := ‹Nonempty X›
  exact .of_marks specializationCover (marks x)

end TopologyByExample.SharedExtension
