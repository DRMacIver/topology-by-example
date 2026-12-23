/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointGames
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.WinningPoints
import all TopologyByExample.Theorems.PointGames
import all TopologyByExample.Theorems.WinningPoints

/-!
# W-spaces, uniform-height cones and graphs on dense sets

A space is a W-space if the first player has a winning strategy at every point in the game of
choosing neighbourhoods and points. The two descriptions of strategies, by lists and by finite
sequences, give the same spaces. The apex of a uniform-height cone has a countable neighbourhood
base, so the cone is a W-space exactly when its base is one. The graphs on dense sets with first
countable edges are W-spaces exactly when their spaces of vertices are.

## Main statements

* `TopologyByExample.wSpace_iff_forall_isWinningPoint`.
* `TopologyByExample.UniformCone.wSpace_iff`.
* `TopologyByExample.EdgeGraph.wSpace_iff`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology Filter

namespace TopologyByExample

/-- A space is a W-space if and only if the first player has a winning strategy at every point. -/
theorem wSpace_iff_forall_isWinningPoint {X : Type*} [TopologicalSpace X] :
    WSpace X ↔ ∀ x : X, IsWinningPoint x := by
  have hl (s : ℕ → X) (n : ℕ) : (List.range n).map s = List.ofFn (past s n) :=
    List.ext_getElem (by simp) fun i _ _ ↦ by simp [past]
  constructor
  · rintro ⟨h⟩ x
    obtain ⟨U, hU, hs⟩ := h x
    refine ⟨fun l ↦ U (List.equivSigmaTuple l).1 (List.equivSigmaTuple l).2, fun l ↦ hU _ _,
      fun s h ↦ hs s fun n ↦ ?_⟩
    have key := h n
    rw [hl, show List.ofFn (past s n) = List.equivSigmaTuple.symm ⟨n, past s n⟩ from rfl] at key
    beta_reduce at key
    rwa [Equiv.apply_symm_apply] at key
  · refine fun h ↦ ⟨fun x ↦ ?_⟩
    obtain ⟨σ, hσ, hs⟩ := h x
    exact ⟨fun n t ↦ σ (List.ofFn t), fun n t ↦ hσ _, fun s h ↦ hs s fun n ↦ hl s n ▸ h n⟩

namespace UniformCone

variable {X : Type*} [TopologicalSpace X]

/-- The uniform-height cone is a W-space if and only if its base is. -/
theorem wSpace_iff : WSpace (UniformCone X) ↔ WSpace X := by
  refine ⟨fun _ ↦ WSpace.of_inducing isEmbedding_base.isInducing, fun h ↦ ⟨fun z ↦ ?_⟩⟩
  cases z with
  | none =>
    refine ⟨fun n _ ↦ {z | height z < 1 / ((n : ℝ) + 1)},
      fun n _ ↦ strip_mem_nhds Nat.one_div_pos_of_nat, fun s hs U hU ↦ ?_⟩
    obtain ⟨ε, hε, hεU⟩ := exists_strip_subset hU
    have ht := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
    exact (ht.eventually_lt_const hε).mono fun n hn ↦ hεU ((hs n).trans hn)
  | some p =>
    obtain ⟨U, hU, hs⟩ := (h.prod WSpace.of_first).out p
    have : Nonempty (X × ConeHeight) := ⟨p⟩
    refine ⟨fun n t ↦ of '' U n (Function.invFun of ∘ t),
      fun n t ↦ isOpenEmbedding_of.image_mem_nhds.2 (hU _ _), fun z hz ↦ ?_⟩
    choose u hu huz using hz
    obtain rfl : of ∘ u = z := funext huz
    refine (continuous_of.tendsto p).comp (hs u fun n ↦ ?_)
    convert hu n using 2
    exact funext fun i ↦ (Function.leftInverse_invFun of_injective _).symm

end UniformCone

/-- A graph on a dense set with first-countable edges is a W-space if and only if its space of
vertices is. -/
theorem EdgeGraph.wSpace_iff {X : Type*} [TopologicalSpace X] {S : Set X} {E G : Type*}
    [TopologicalSpace E] [TopologicalSpace G] (O : EdgeGraph S E G) [FirstCountableTopology E] :
    WSpace G ↔ WSpace X :=
  ⟨fun _ ↦ WSpace.of_inducing O.isClosedEmbedding_v.isInducing, fun h ↦
    wSpace_iff_forall_isWinningPoint.2
      (O.isWinningPoint (wSpace_iff_forall_isWinningPoint.1 h))⟩

end TopologyByExample
