/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BooleanTrace.Slices
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic

/-!
# Null sets and countably many exceptional coordinates

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function Metric MeasureTheory
open scoped ENNReal

namespace TopologyByExample.BooleanSierpinski

open BooleanTrace

/-- Every null subset of a finite power of the line misses all
injective tuples outside a countable set of exceptional coordinates. -/
def NullTuples (S : Set ℝ) : Prop :=
  ∀ n : ℕ, ∀ N : Set (Fin n → ℝ), volume N = 0 → ∃ C : Set ℝ, C.Countable ∧
    ∀ t : Fin n → ℝ, Injective t → (∀ i, t i ∈ S \ C) → t ∉ N

variable {S : Set ℝ}

/-- In arity one the condition is the countable intersection property
of a Sierpiński set. -/
theorem NullTuples.countable_inter (h : NullTuples S) {N : Set ℝ} (hn : volume N = 0) :
    (S ∩ N).Countable := by
  have hN : volume (univ.pi fun _ : Fin 1 ↦ N) = 0 := by rw [volume_pi_pi]; simp [hn]
  obtain ⟨C, hc, ha⟩ := h 1 _ hN
  apply hc.mono
  intro x hx
  by_contra hnot
  exact ha (fun _ ↦ x) (injective_of_subsingleton _) (fun _ ↦ ⟨hx.1, hnot⟩) (fun _ _ ↦ hx.2)

/-- In particular the uncountable sets satisfying the hypothesis have
positive outer measure. -/
theorem NullTuples.nonnull (h : NullTuples S) (hs : ¬ S.Countable) : volume S ≠ 0 :=
  fun hn ↦ hs (by simpa using h.countable_inter hn)

/-- A tuple condition holding almost everywhere transfers to every
injectively labelled space away from slices and diagonals. -/
theorem NullTuples.away (h : NullTuples S) {X : Type} {e : X → ℝ} (he : Injective e)
    (hs : ∀ x, e x ∈ S) {n : ℕ} {P : (Fin n → ℝ) → Prop} (hp : ∀ᵐ t ∂volume, P t) :
    Away fun t : Fin n → X ↦ P (e ∘ t) := by
  obtain ⟨C, hc, ha⟩ := h n _ (ae_iff.mp hp)
  refine ⟨_, hc.preimage he, fun t ht hm ↦ ?_⟩
  exact not_not.mp (ha _ (he.comp ht) fun i ↦ ⟨hs _, hm i⟩)

end TopologyByExample.BooleanSierpinski
