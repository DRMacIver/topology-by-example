/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BelowMeasurable
import all TopologyByExample.Theorems.BelowMeasurable

/-!
# Discrete and indiscrete examples at a measurable cardinal

The equivalences keep existence of a measurable cardinal as an explicit hypothesis.
The topology has no bearing on the size condition.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Cardinal Filter Set

namespace TopologyByExample.BelowMeasurable

universe u

/-- A measurable cardinal carries a free countably complete ultrafilter. -/
theorem MeasurableSize.not_below {A : Type u} (h : MeasurableSize A) : ¬BelowMeasurable A := by
  obtain ⟨ha, v, hv, hi⟩ := h
  intro hA
  have hc : CountableInterFilter (v : Filter A) := by
    constructor
    intro S hS hmem
    rw [sInter_eq_iInter]
    exact hi S (lt_of_le_of_lt (le_aleph0_iff_set_countable.mpr hS) ha)
      Subtype.val (fun i ↦ hmem i i.property)
  obtain ⟨x, hx⟩ := hA.out v hc
  exact hv x hx

/-- An arbitrary counterexample contains a subset of measurable cardinality. -/
theorem exists_not_below_iff :
    (∃ A : Type u, ¬BelowMeasurable A) ↔ ∃ A : Type u, MeasurableSize A := by
  constructor
  · rintro ⟨A, hA⟩
    rw [iff_no_measurable_subset] at hA
    push Not at hA
    obtain ⟨s, hs⟩ := hA
    exact ⟨s, hs⟩
  · exact fun ⟨A, hA⟩ ↦ ⟨A, hA.not_below⟩

/-- Discrete spaces suffice to witness failure of the cardinal bound. -/
theorem exists_discrete_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), DiscreteTopology X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A := by
  constructor
  · exact fun ⟨X, _, _, h⟩ ↦ exists_not_below_iff.mp ⟨X, h⟩
  · rintro ⟨X, h⟩
    let : TopologicalSpace X := ⊥
    exact ⟨X, ⊥, ⟨rfl⟩, h.not_below⟩

/-- Indiscrete spaces also suffice to witness failure of the cardinal bound. -/
theorem exists_indiscrete_iff :
    (∃ (X : Type u) (_ : TopologicalSpace X), IndiscreteTopology X ∧ ¬BelowMeasurable X) ↔
      ∃ A : Type u, MeasurableSize A := by
  constructor
  · exact fun ⟨X, _, _, h⟩ ↦ exists_not_below_iff.mp ⟨X, h⟩
  · rintro ⟨X, h⟩
    let : TopologicalSpace X := ⊤
    exact ⟨X, ⊤, ⟨rfl⟩, h.not_below⟩

end TopologyByExample.BelowMeasurable
