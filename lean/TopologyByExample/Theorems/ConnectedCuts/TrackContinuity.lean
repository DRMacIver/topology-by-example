/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.MomentGraph
public import TopologyByExample.Theorems.ConnectedCuts.PolishMoments
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Algebra.Monoid

/-!
# Continuous homomorphisms into discrete tables

The coordinate equations of a table homomorphism give closed fibers
when the coordinates are continuous. On a Baire group this gives
continuity into the discrete group of entire tables.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

theorem continuous_discreteSum {P ι : Type} [AddGroup P] [TopologicalSpace P]
    [IsTopologicalAddGroup P] [BaireSpace P] [Countable ι] (f : P →+ DiscreteSum ι)
    (h : ∀ i, Continuous (fun x ↦ DiscreteSum.atIndex i (f x))) : Continuous f := by
  apply continuous_of_Baire_fibers
  intro y
  have he : {x | f x = y} =
      ⋂ i, {x | DiscreteSum.atIndex i (f x) = DiscreteSum.atIndex i y} := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_iInter]
    exact ⟨fun h' _ ↦ congrArg _ h', DiscreteSum.ext⟩
  rw [he]
  have hc := isClosed_iInter fun i ↦ isClosed_eq (h i)
    (continuous_const (y := DiscreteSum.atIndex i y))
  exact hc.isOpen_compl.baireMeasurableSet.of_compl

theorem continuous_coeff (s : Finset ℕ) : Continuous (fun f : Full ↦ coeff f s) := by
  change Continuous (fun f : Full ↦ ∑ t ∈ s.powerset, f (vector t))
  exact continuous_finsetSum _ fun t _ ↦ continuous_apply (vector t)

/-- The additive identification of the graph and the series product. -/
def toGraph : Series ≃+ graph := fullEquiv.trans graphEquiv.symm

theorem forget_toGraph (b : Series) : forget (toGraph b) = evaluate b := by
  rw [← graphEquiv_apply, toGraph, AddEquiv.trans_apply, AddEquiv.apply_symm_apply]
  rfl

theorem entry_fromGraph (x : graph) (s : Finset ℕ) :
    entry s (toGraph.symm x) = coeff (forget x) s := by
  have he := evaluate_coeff (toGraph.symm x)
  rw [← forget_toGraph, AddEquiv.apply_symm_apply] at he
  exact congrFun he.symm s

theorem continuous_track (k : ℕ) : Continuous (fun b ↦ (toGraph b).val.2 k) := by
  have := series_polish
  have := series_group
  let f : Series →+ Track k := {
    toFun := fun b ↦ (toGraph b).val.2 k
    map_zero' := by rw [map_zero]; rfl
    map_add' := by intro x y; rw [map_add]; rfl }
  apply continuous_discreteSum f
  intro z
  have he : ∀ b, DiscreteSum.atIndex z (f b) = atStage z.1 z.2.val (evaluate b) := by
    intro b
    rw [← forget_toGraph]
    exact graph_eq (toGraph b) k z
  simp only [he]
  exact (sumOn_continuous _ _).comp continuous_evaluate

theorem continuous_row (d : ℕ) : Continuous (fun x ↦ (toGraph.symm x).2 d) := by
  have := graph_polish
  have := graph_group
  let f : graph →+ DiscreteSum (Key d) := {
    toFun := fun x ↦ (toGraph.symm x).2 d
    map_zero' := by rw [map_zero]; rfl
    map_add' := by intro x y; rw [map_add]; rfl }
  apply continuous_discreteSum f
  intro i
  have he : ∀ x, DiscreteSum.atIndex i (f x) = coeff (forget x) i.val :=
    fun x ↦ (entry_key i _).symm.trans (entry_fromGraph x i.val)
  simp only [he]
  exact (continuous_coeff i.val).comp continuous_forget

end Moment

end TopologyByExample.ConnectedCuts.Boolean
