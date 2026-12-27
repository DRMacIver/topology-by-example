/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.MomentTable

/-!
# The closed graph of the moment sequences

Every compatibility equation is closed in the product of the binary
cube and countably many discrete groups. Projection onto the function
identifies this graph algebraically with the moment space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

namespace Moment

/-- The ambient product for the graph. -/
abbrev Ambient := Full × ∀ k, Track k

/-- All the entries of each table are the moments of the recorded function. -/
def graph : AddSubgroup Ambient where
  carrier := {x | ∀ k z, DiscreteSum.atIndex z (x.2 k) = table k x.1 z}
  zero_mem' := by
    intro k z
    exact (map_zero (DiscreteSum.atIndex z)).trans (map_zero (atStage z.1 z.2.val)).symm
  add_mem' := by
    intro x y hx hy k z
    change DiscreteSum.atIndex z (x.2 k + y.2 k) = atStage z.1 z.2.val (x.1 + y.1)
    rw [map_add, hx k z, hy k z, map_add]
    rfl
  neg_mem' := by
    intro x hx k z
    change DiscreteSum.atIndex z (-(x.2 k)) = atStage z.1 z.2.val (-x.1)
    rw [map_neg, hx k z, map_neg]
    rfl

theorem graph_eq (x : graph) (k : ℕ) (z : ℕ × Test k) :
    DiscreteSum.atIndex z (x.val.2 k) = atStage z.1 z.2.val x.val.1 := x.property k z

theorem graph_closed : IsClosed (graph : Set Ambient) := by
  have he : (graph : Set Ambient) =
      ⋂ k, ⋂ z : ℕ × Test k, {x : Ambient |
        DiscreteSum.atIndex z (x.2 k) = atStage z.1 z.2.val x.1} := by
    ext x
    simp only [Set.mem_iInter, Set.mem_ofPred_eq]
    rfl
  rw [he]
  refine isClosed_iInter fun k ↦ isClosed_iInter fun z ↦ isClosed_eq ?_ ?_
  · exact (DiscreteSum.continuous_atIndex z).comp ((continuous_apply k).comp continuous_snd)
  · exact (sumOn_continuous _ _).comp continuous_fst

theorem graph_polish : PolishSpace graph := by
  classical
  have : Countable V := inferInstance
  have : PolishSpace Scalar := inferInstance
  have : PolishSpace Full := {}
  exact graph_closed.polishSpace

theorem graph_group : IsTopologicalAddGroup graph := by infer_instance

/-- Forget the tables. -/
def forget : graph →+ Full where
  toFun x := x.val.1
  map_zero' := rfl
  map_add' _ _ := rfl

theorem continuous_forget : Continuous forget := continuous_subtypeVal.fst

theorem forget_injective : Injective forget := by
  intro x y h
  refine Subtype.ext (Prod.ext h (funext fun k ↦ DiscreteSum.ext fun z ↦ ?_))
  rw [graph_eq, graph_eq, show x.val.1 = y.val.1 from h]

theorem forget_mem (x : graph) : forget x ∈ full := by
  intro k
  apply (table_finite_iff k _).mp
  refine (DiscreteSum.finite (x.val.2 k)).subset fun z hz he ↦ hz ?_
  exact (graph_eq x k z).symm.trans he

theorem exists_graph {f : Full} (hf : f ∈ full) : ∃ x : graph, forget x = f := by
  have hs (k : ℕ) := (table_finite_iff k f).mpr (mem_full.mp hf k)
  exact ⟨⟨(f, fun k ↦ DiscreteSum.pack _ (hs k)), fun _ _ ↦ rfl⟩, rfl⟩

/-- The graph projects bijectively onto the full moment space. -/
def graphEquiv : graph ≃+ full :=
  AddEquiv.ofBijective (forget.codRestrict full.toAddSubgroup forget_mem)
    ⟨fun _ _ he ↦ forget_injective (congrArg Subtype.val he), fun f ↦ by
      obtain ⟨x, hx⟩ := exists_graph f.property
      exact ⟨x, Subtype.ext hx⟩⟩

theorem graphEquiv_apply (x : graph) : (graphEquiv x).val = forget x := rfl

end Moment

end TopologyByExample.ConnectedCuts.Boolean
