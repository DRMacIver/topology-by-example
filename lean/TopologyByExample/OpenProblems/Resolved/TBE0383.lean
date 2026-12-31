/-
Copyright (c) 2026 Vadim. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vadim
-/
module

public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.Theorems.RemainderClopenSeparation

/-!
# TBE-OP-0383. A subspace of ℕ* that is not strongly zero-dimensional

For a continuous real function, use the two cozero sets of the function and
the positive part of one minus the function. A finite clopen refinement
would give a clopen separator, contrary to the counterexample.

The proof and Lean formalisation were developed by ChatGPT (OpenAI Codex, GPT-6)
under the direction of Vadim.
-/

open Set TopologyByExample.OpenProblems

namespace TopologyByExample.OpenProblems.Resolved.TBE0383

private theorem separator {X : Type} [TopologicalSpace X] (h : StronglyZeroDimensional X)
    (f : X → ℝ) (hf : Continuous f) :
    ∃ C : Set X, IsClopen C ∧ (∀ x, f x = 0 → x ∈ C) ∧ ∀ x ∈ C, f x < 1 := by
  classical
  let g : Fin 2 → C(X, ℝ) := fun i =>
    if i = 0 then ⟨f, hf⟩ else ⟨fun x => max (1 - f x) 0,
      (continuous_const.sub hf).max continuous_const⟩
  have hcov : (⋃ i, {x | g i x ≠ 0}) = Set.univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : f x = 0
    · exact mem_iUnion.mpr ⟨1, by simp [g, hx]⟩
    · exact mem_iUnion.mpr ⟨0, by simpa [g] using hx⟩
  obtain ⟨m, W, hW, hall⟩ := h 2 g hcov
  let J := Finset.univ.filter fun j => ∀ x ∈ W j, f x < 1
  refine ⟨⋃ j ∈ J, W j, isClopen_biUnion_finset fun j _ => (hW j).1, ?_, ?_⟩
  · intro x hx
    obtain ⟨j, hj⟩ := mem_iUnion.mp (show x ∈ ⋃ j, W j by rw [hall]; trivial)
    obtain ⟨i, hi⟩ := (hW j).2
    refine mem_iUnion₂.mpr ⟨j, Finset.mem_filter.mpr ⟨Finset.mem_univ _, ?_⟩, hj⟩
    have hn : i ≠ 0 := by
      rintro rfl
      exact (show f x ≠ 0 by simpa [g] using hi hj) hx
    intro y hy
    have hne : max (1 - f y) 0 ≠ 0 := by simpa [g, hn] using hi hy
    exact lt_of_not_ge fun hle => hne (max_eq_right (sub_nonpos.mpr hle))
  · intro x hx
    obtain ⟨j, hj, hx⟩ := mem_iUnion₂.mp hx
    exact (Finset.mem_filter.mp hj).2 x hx

/-- Negative answer to Hart and van Mill, Question 20. -/
public theorem disproved :
    ¬ BetaNatAndUltrafilters.EverySubspaceBetaNatRemainderStronglyZd := by
  intro h
  obtain ⟨S, f, hf, hno⟩ := TopologyByExample.RemainderClopenSeparation.counterexample
  exact hno (separator (h S) f hf)

end TopologyByExample.OpenProblems.Resolved.TBE0383
