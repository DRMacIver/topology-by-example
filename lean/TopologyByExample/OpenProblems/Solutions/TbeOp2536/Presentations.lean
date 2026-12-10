/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
import Mathlib.Tactic

/-!
# Equivalent presentations of the Wijsman space and the strong Choquet game

The catalogue presents distance evaluations both by an initial topology and by two kinds
of subbasic open set. The history of a finite play can be specified by a list or a tuple.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Metric TopologicalSpace Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2536

open SpmAndArxivSurveys

private theorem eval_eq {X : Type} [MetricSpace X] (F : Set X) (hF : F.Nonempty) (x : X) :
    sInf (dist x '' F) = infDist x F :=
  (isGLB_infDist hF).csInf_eq (hF.image _)

private theorem above {X : Type} [MetricSpace X] (F : Set X) (hF : F.Nonempty) (x : X) (r : ℝ) :
    r < infDist x F ↔ ∃ ε : ℝ, 0 < ε ∧ ∀ z ∈ F, r + ε ≤ dist x z := by
  constructor
  · intro h
    refine ⟨infDist x F - r, sub_pos.mpr h, fun z hz ↦ ?_⟩
    linarith [infDist_le_dist_of_mem (x := x) hz]
  · rintro ⟨ε, h, hb⟩
    have := (le_infDist hF).mpr (fun _ hz ↦ hb _ hz)
    linarith

/-- The coordinatewise and subbasic presentations of the Wijsman hyperspace are
homeomorphic by the identity on underlying closed sets. -/
theorem same_hyperspace (X : Type) [MetricSpace X] :
    Nonempty (@Homeomorph (VietorisHyperspace X) (NonemptyClosed X)
      (QagtPartQ2.wijsmanTopology X) (SpmAndArxivSurveys.wijsmanTopology X)) := by
  let f (F : VietorisHyperspace X) : NonemptyClosed X := ⟨F.val, F.property.2, F.property.1⟩
  let g (F : NonemptyClosed X) : VietorisHyperspace X := ⟨F.val, F.property.2, F.property.1⟩
  let : TopologicalSpace (VietorisHyperspace X) := QagtPartQ2.wijsmanTopology X
  let : TopologicalSpace (NonemptyClosed X) := SpmAndArxivSurveys.wijsmanTopology X
  have he (p : X) : Continuous (fun F : VietorisHyperspace X ↦ infDist p F.val) := by
    have hmap : Continuous (fun F : VietorisHyperspace X ↦ fun x ↦ sInf (dist x '' F.val)) :=
      continuous_induced_dom
    exact ((continuous_apply p).comp hmap).congr fun F ↦ eval_eq _ F.property.2 p
  refine ⟨{ toFun := f, invFun := g, left_inv := fun _ ↦ rfl, right_inv := fun _ ↦ rfl,
            continuous_toFun := ?_, continuous_invFun := ?_ }⟩
  · apply continuous_generateFrom_iff.mpr
    rintro _ (⟨x, r, rfl⟩ | ⟨x, r, rfl⟩)
    · convert (isOpen_lt (he x) (continuous_const (y := r))) using 1
      ext F
      exact (infDist_lt_iff F.property.2).symm
    · convert (isOpen_lt (continuous_const (y := r)) (he x)) using 1
      ext F
      exact (above _ F.property.2 x r).symm
  · apply continuous_induced_rng.mpr
    apply continuous_pi
    intro x
    apply Continuous.congr (f := fun F : NonemptyClosed X ↦ infDist x F.val) ?_
      (fun F ↦ (eval_eq _ F.property.1 x).symm)
    apply OrderTopology.continuous_iff.mpr
    intro r
    constructor
    · apply TopologicalSpace.GenerateOpen.basic
      apply Or.inr
      refine ⟨x, r, ?_⟩
      ext F
      exact above _ F.property.1 x r
    · apply TopologicalSpace.GenerateOpen.basic
      apply Or.inl
      refine ⟨x, r, ?_⟩
      ext F
      exact infDist_lt_iff F.property.1

/-- A winning strategy written for list histories gives a winning strategy for histories
indexed by a finite ordinal. -/
theorem tuple_strategy {X : Type} [TopologicalSpace X] (h : IsStronglyChoquetSpace X) :
    QagtPartQ2.IsStronglyChoquet X := by
  obtain ⟨σ, hσ⟩ := h
  refine ⟨fun _ l ↦ σ (List.ofFn l), fun x U ↦ ?_⟩
  have he (n : ℕ) : List.ofFn (fun i : Fin (n + 1) ↦ (x i.val, U i.val)) =
      (List.range (n + 1)).map fun j ↦ (x j, U j) := by
    apply List.ext_getElem (by simp)
    intro i _ _
    simp only [List.getElem_ofFn, List.getElem_map, List.getElem_range]
  simp only [he]
  refine ⟨(hσ x U).1, fun hlegal hnext ↦ ?_⟩
  obtain ⟨z, hz⟩ := (hσ x U).2 hlegal hnext
  exact ⟨z, mem_iInter.mpr fun i ↦ hnext i (mem_iInter.mp hz (i + 1))⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2536
