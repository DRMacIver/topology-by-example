/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidFiber
import Mathlib.Analysis.Real.Cardinality

/-!
# Markers for a countable rule on a power of the solenoid

A coordinate carries a label in a torus P and a function from the
reals to P agreeing with the label off a countable set. Every countable
restriction of the function allows every label. Nevertheless countably
many tests suffice to separate a given coordinate from any prescribed
countable list of other coordinates.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

/-- Parameter group for the characters used in the construction. -/
abbrev P := T → T

/-- A coordinate, with its eventual value and marker. -/
structure J where
  /-- Label of the coordinate. -/
  label : P
  /-- Function distinguishing this coordinate from others. -/
  mark : ℝ → P
  /-- A countable set of arbitrary exceptions. -/
  small : {r | mark r ≠ label}.Countable

/-- Distinguished coordinate, whose label evaluates every circle value to itself. -/
def starJ : J := ⟨id, fun _ ↦ id, by simp⟩

theorem mark_injective : Injective J.mark := by
  rintro ⟨p, f, hp⟩ ⟨q, g, hq⟩ (h : f = g)
  subst g
  have e : p = q := by
    by_contra hn
    apply not_countable_univ (α := ℝ)
    refine (hp.union hq).mono fun r _ ↦ ?_
    by_cases hr : f r = p
    · exact Or.inr fun he ↦ hn (hr.symm.trans he)
    · exact Or.inl hr
  subst q
  rfl

theorem all_labels {B : Set ℝ} (hB : B.Countable) (σ : ℝ → P) (p : P) :
    ∃ j : J, EqOn σ j.mark B ∧ j.label = p := by
  classical
  let f : ℝ → P := fun r ↦ if r ∈ B then σ r else p
  have hs : {r | f r ≠ p}.Countable := by
    refine hB.mono fun r hr ↦ ?_
    by_contra he
    exact hr (by simp [f, he])
  refine ⟨⟨p, f, hs⟩, ?_, rfl⟩
  intro r hr
  change σ r = f r
  simp [f, hr]

theorem separate_marks (i : J) {C : Set J} (hC : C.Countable) :
    ∃ B : Set ℝ, B.Countable ∧ ∀ j ∈ C, EqOn i.mark j.mark B → i = j := by
  classical
  let D := C \ {i}
  have hD : D.Countable := hC.mono sdiff_subset
  have h : ∀ j : D, ∃ r, i.mark r ≠ j.val.mark r := by
    intro j
    by_contra! hn
    exact j.property.2 (mark_injective (funext hn)).symm
  choose r hr using h
  let : Countable D := hD.to_subtype
  refine ⟨range r, countable_range _, fun j hj he ↦ ?_⟩
  by_contra hn
  let k : D := ⟨j, hj, Ne.symm hn⟩
  exact hr k (he (mem_range_self k))

end TopologyByExample.OpenProblems.Resolved.Solenoid
