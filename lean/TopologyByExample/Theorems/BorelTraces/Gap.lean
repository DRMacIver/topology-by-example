/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BorelTraces.Relative
public import TopologyByExample.Theorems.BorelTraces.Test
public import Mathlib.MeasureTheory.Constructions.Polish.Basic

/-!
# An analytic trace without a coanalytic representative

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BorelTraces

open Set Topology TopologicalSpace

open MeasureTheory Cardinal

/-- The small-set obstruction used for Mauldin's problem. The relative
complement of an analytic trace has no ambient analytic representative. -/
def AnalyticGap (S A : Set Cantor) : Prop :=
  AnalyticSet A ∧ ¬ ∃ B, AnalyticSet B ∧ ∀ x ∈ S, x ∈ B ↔ x ∉ A

variable {S A : Set Cantor}

/-- A relative Borel set always has an ambient Borel representative.
Apply this to the complement of the given trace. -/
theorem AnalyticGap.not_borel (h : AnalyticGap S A) :
    ¬ MeasurableSet[borel S] {x : S | x.val ∈ A} := by
  intro hb
  have hc := hb.compl
  rw [show borel S = (borel Cantor).comap Subtype.val from borel_comap,
    MeasurableSpace.measurableSet_comap] at hc
  obtain ⟨B, hm, he⟩ := hc
  let : MeasurableSpace Cantor := borel Cantor
  have : BorelSpace Cantor := ⟨rfl⟩
  have : PolishSpace Cantor := {}
  exact h.2 ⟨B, hm.analyticSet, fun x hx ↦ Set.ext_iff.mp he ⟨x, hx⟩⟩

/-- A countable set cannot witness the obstruction. -/
theorem AnalyticGap.uncountable (h : AnalyticGap S A) : ℵ₁ ≤ #S := by
  rw [aleph_one_le_iff]
  apply lt_of_not_ge
  intro hs
  let : MeasurableSpace Cantor := borel Cantor
  have : BorelSpace Cantor := ⟨rfl⟩
  have : PolishSpace Cantor := {}
  have hc : (S \ A).Countable := Countable.mono sdiff_subset (le_aleph0_iff_set_countable.mp hs)
  exact h.2 ⟨S \ A, hc.measurableSet.analyticSet,
    fun _ hx ↦ and_iff_right hx⟩

/-- Invariant formulation with an arbitrary cardinal bound. -/
def AnalyticGapAtMost (κ : Cardinal.{0}) : Prop :=
  ∃ S A : Set Cantor, #S ≤ κ ∧ AnalyticGap S A

/-- For a bound of ℵ₁ the witness must have size exactly ℵ₁. -/
theorem analyticGap_aleph_one_iff :
    AnalyticGapAtMost ℵ₁ ↔ ∃ S A : Set Cantor, #S = ℵ₁ ∧ AnalyticGap S A := by
  constructor
  · rintro ⟨S, A, hs, h⟩
    exact ⟨S, A, hs.antisymm h.uncountable, h⟩
  · rintro ⟨S, A, hs, h⟩
    exact ⟨S, A, hs.le, h⟩

end TopologyByExample.BorelTraces
