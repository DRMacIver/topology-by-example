/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCovers
public import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.GDeltaProperties

/-!
# Closed discrete covers of almost discrete spaces

A countable intersection defining the exceptional point gives
countably many closed sets of isolated points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample.AlmostDiscreteSpace

variable {X : Type*} [TopologicalSpace X] [AlmostDiscreteSpace X]

theorem sigmaClosedDiscrete (h : ∀ x : X, IsGδ ({x} : Set X)) : SigmaClosedDiscreteSpace X := by
  have := t1Space_of_gdeltaPoints h
  obtain ⟨p, -, hi⟩ := exists_not_isOpen_singleton (X := X)
  obtain ⟨U, ho, he⟩ := (h p).eq_iInter_nat
  let F : ℕ → Set X
    | 0 => {p}
    | n + 1 => (U n)ᶜ
  refine ⟨F, eq_univ_of_forall fun x ↦ mem_iUnion.mpr ?_, ?_⟩
  · by_cases hxp : x = p
    · exact ⟨0, hxp⟩
    have hx : x ∉ ⋂ n, U n := he ▸ hxp
    rw [mem_iInter, not_forall] at hx
    obtain ⟨n, hn⟩ := hx
    exact ⟨n + 1, hn⟩
  rintro (_ | n)
  · exact ⟨isClosed_singleton, subsingleton_singleton.isDiscrete⟩
  refine ⟨(ho n).isClosed_compl, isDiscrete_iff_forall_mem_exists_isOpen.mpr fun x hx ↦
    ⟨{x}, hi x ?_, inter_eq_left.mpr (singleton_subset_iff.mpr hx)⟩⟩
  rintro rfl
  exact hx (mem_iInter.mp (he ▸ mem_singleton x) n)

end TopologyByExample.AlmostDiscreteSpace
