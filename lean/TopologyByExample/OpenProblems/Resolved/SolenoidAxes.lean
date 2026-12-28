/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.SolenoidRules

/-!
# Lifting individual coordinates in countable projections

An axis value lifts in every countable projection if its projected
rotation is the value of a continuous character at the appropriate
label. This accounts for all reflections and for every rotation at
the distinguished coordinate.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/


@[expose] public noncomputable section

open Set Filter Topology Function

namespace TopologyByExample.OpenProblems.Resolved.Solenoid

/-- A tuple concentrated on a single coordinate. -/
def spike (i : J) (w : W) : J → W := by
  classical
  exact fun j ↦ if i = j then w else 1

theorem spike_self (i : J) (w : W) : spike i w i = w := by simp [spike]
theorem spike_one (i : J) : spike i 1 = 1 := by ext j; simp [spike]

theorem spike_ne (i : J) {w : W} (hw : w ≠ 1) : spike i w ≠ 1 := by
  intro h
  exact hw (by simpa only [spike_self, Pi.one_apply] using congrFun h i)

theorem spike_mul (i : J) (v w : W) : spike i (v * w) = spike i v * spike i w := by
  funext j
  by_cases h : i = j <;> simp [spike, h]

theorem spike_inv (i : J) (w : W) : spike i w⁻¹ = (spike i w)⁻¹ := by
  funext j
  by_cases h : i = j <;> simp [spike, h]

theorem spike_cont (i : J) : Continuous (spike i) := by
  apply continuous_pi
  intro j
  by_cases h : i = j
  · simp only [spike, h, ↓reduceIte]
    exact continuous_id
  · simp only [spike, h, ↓reduceIte]
    exact continuous_const

theorem kernel_spike (i : J) {a : A} (ha : ev 1 a = 0) : spike i (rot a) ∈ tuples := by
  refine ⟨∅, countable_empty, fun _ ↦ ⟨false, 0, continuous_const, fun j _ ↦ ?_⟩⟩
  by_cases h : i = j <;> simp [spike, h, rot, one_mk, ha]

/-- Every countable projection sees the specified axis value. -/
theorem lift_spike (i : J) (w : W) (f : P →+ T) (hf : Continuous f)
    (hi : ev 1 w.a = f i.label) {C : Set J} (hC : C.Countable) :
    ∃ z ∈ tuples, EqOn (spike i w) z C := by
  classical
  obtain ⟨B, hB, hs⟩ := separate_marks i hC
  let a : J → A := fun j ↦ if i = j then w.a else (ev_surjective (f j.label)).choose
  have ha (j : J) : ev 1 (a j) = f j.label := by
    by_cases h : i = j
    · subst j
      simpa [a] using hi
    · simpa [a, h] using (ev_surjective (f j.label)).choose_spec
  let z : J → W := fun j ↦ if EqOn i.mark j.mark B then ⟨a j, w.s⟩ else 1
  refine ⟨z, ⟨B, hB, ?_⟩, ?_⟩
  · intro σ
    by_cases he : EqOn i.mark σ B
    · refine ⟨w.s, f, hf, fun j hj ↦ ?_⟩
      simp [z, he.trans hj, ha]
    · refine ⟨false, 0, continuous_const, fun j hj ↦ ?_⟩
      have hn : ¬ EqOn i.mark j.mark B := fun e ↦ he (e.trans hj.symm)
      simp [z, hn, one_mk]
  · intro j hj
    by_cases h : i = j
    · subst j
      simp [spike, z, a, eqOn_refl]
    · have hn : ¬ EqOn i.mark j.mark B := fun e ↦ h (hs j hj e)
      simp [spike, h, z, hn]

theorem spike_mem_K (i : J) (w : W) (f : P →+ T) (hf : Continuous f)
    (hi : ev 1 w.a = f i.label) : spike i w ∈ K := by
  refine mem_closure_iff.mpr fun U hu hx ↦ ?_
  obtain ⟨C, u, h, hs⟩ := isOpen_pi_iff.mp hu _ hx
  obtain ⟨z, hz, he⟩ := lift_spike i w f hf hi C.countable_toSet
  refine ⟨z, hs ?_, hz⟩
  intro j hj
  rw [← he hj]
  exact (h j hj).2

theorem reflection_mem (i : J) : spike i reflW ∈ K :=
  spike_mem_K i reflW 0 continuous_const (map_zero _)

/-- Projection onto a circle coordinate, indexed by the projected
rotation at the distinguished axis. -/
def evaluator (a : A) : P →+ T := Pi.evalAddMonoidHom _ (ev 1 a)

theorem evaluator_cont (a : A) : Continuous (evaluator a) := continuous_apply _

theorem special_mem (a : A) : spike starJ (rot a) ∈ K :=
  spike_mem_K starJ (rot a) (evaluator a) (evaluator_cont a) rfl

end TopologyByExample.OpenProblems.Resolved.Solenoid
