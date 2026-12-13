/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid.Stages

/-!
# Assigning labels at the first stage covering them

A proposed move to a different label that is reversed by another test is
impossible. If the destination was chosen earlier then the reverse test
excludes the source label. Otherwise the forward test excludes the height
assigned at this stage.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Cardinal Topology Function
namespace TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid

variable (Q : Stage → ℕ → Code) (v : Stage → Choice)

private theorem first_choice :
    ∃ d : Bool → R → R, ∀ i t, t ∈ covers (Q i) (v i) →
      ∃ j ≤ i, t ∈ covers (Q j) (v j) ∧ ∀ b, d b t = (v j).height b t := by
  classical
  let S := fun t ↦ {i | t ∈ covers (Q i) (v i)}
  let d := fun b t ↦ if h : (S t).Nonempty then
    (v (wellFounded_lt.min _ h)).height b t else 0
  refine ⟨d, fun i t ht ↦ ?_⟩
  have hn : (S t).Nonempty := ⟨i, ht⟩
  exact ⟨_, WellFoundedLT.min_le (show i ∈ S t from ht), wellFounded_lt.min_mem _ hn,
    fun _ ↦ dite_eq_left hn⟩

/-- A pair of graphs meeting all cross tests and all tests with partial inverses. -/
theorem graph_tests :
    ∃ d : Bool → R → R, ∀ T : ℕ → Code, ∃ r : R,
      (∀ n b, ¬ Reads (T n) (atGraph d b r) (atGraph d (!b) r)) ∧
      ∀ n m b c t, Reads (T n) (atGraph d b r) (atGraph d c t) →
        Reads (T m) (atGraph d c t) (atGraph d b r) → r = t := by
  classical
  obtain ⟨Q, hQ⟩ := enumerate
  obtain ⟨v, hv, avoid⟩ := choose_all Q
  obtain ⟨d, hd⟩ := first_choice Q v
  refine ⟨d, fun T ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hQ T
  have at_i (b) : atGraph d b (v i).label = (v i).p b := by
    obtain ⟨j, hj, hm, he⟩ := hd i (v i).label (mem_insert _ _)
    have : j = i := hj.eq_or_lt.resolve_right (fun hlt ↦ avoid j i hlt (.inl hm))
    subst j
    rw [atGraph, he b, Choice.height, ite_eq_left rfl]
    rfl
  refine ⟨(v i).label, fun n b ↦ ?_, ?_⟩
  · rw [at_i, at_i]
    exact (hv i).1 n b
  intro n m b c t hx hy
  rw [at_i] at hx hy
  have hcov : t ∈ covers (Q i) (v i) :=
    .inr ⟨(n, b), congrArg Prod.fst hx.eq⟩
  obtain ⟨j, hj, ht, he⟩ := hd i t hcov
  rcases hj.eq_or_lt with rfl | hlt
  · by_contra hn
    have he' : d c t = (v j).other := by
      rw [he c, Choice.height, ite_eq_right (Ne.symm hn)]
    exact (hv j).2 n b ((congrArg Prod.snd hx.eq).trans he')
  exfalso
  apply avoid j i hlt
  right
  refine mem_iUnion.mpr ⟨(m, c), t, ht, ?_⟩
  have ey := congrArg Prod.fst hy.eq
  rw [atGraph, he c] at ey
  exact ey

end TopologyByExample.OpenProblems.Solutions.TbeOp0449.Rigid
