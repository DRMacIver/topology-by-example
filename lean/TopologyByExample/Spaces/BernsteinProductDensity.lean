/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinProductSeparable

/-!
# The threshold for failure of countable dense homogeneity

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.BernsteinCross

open BernsteinAction

variable (A : Set Index)

theorem separable_iff : SeparableSpace (Product A) ↔ #A ≤ 𝔠 :=
  ⟨fun _ ↦ index_bound A, separable A⟩

theorem not_separable (h : 𝔠 < #A) : ¬SeparableSpace (Product A) :=
  fun _ ↦ h.not_ge (index_bound A)

/-- With more than continuum many factors the definition holds vacuously. -/
theorem cdh (h : 𝔠 < #A) : CountableDenseHomogeneousSpace (Product A) :=
  ⟨fun D _ hc hd _ _ ↦ (not_separable A h ⟨⟨D, hc, hd⟩⟩).elim⟩

variable [Nontrivial A]

/-- With at least two factors there is a countable dense subset with
all first coordinates distinct, and one with a repetition. -/
theorem not_cdh (h : #A ≤ 𝔠) : ¬CountableDenseHomogeneousSpace (Product A) := by
  have := separable A h
  have (i : A) := nontrivial i.val
  have (i : A) := perfect i.val
  exact (cross A).not_cdh

theorem cdh_iff : CountableDenseHomogeneousSpace (Product A) ↔ 𝔠 < #A :=
  ⟨fun h ↦ lt_of_not_ge fun hle ↦ not_cdh A hle h, cdh A⟩

end TopologyByExample.BernsteinCross
