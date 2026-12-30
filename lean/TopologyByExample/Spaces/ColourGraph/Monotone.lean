/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Amalgamate
public import TopologyByExample.Theorems.Collectionwise

/-!
# Why the graph fails monotone normality

A monotone normality operator at a fixed point gives a neighbourhood
assignment whose inverse images, interpreted relationally, shrink at
that point. A spare test beyond all the assigned prescriptions defeats
this even for a clopen neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- At a given point in a monotonically normal space, a single
neighbourhood assignment suffices for all open sets through that point.
The assigned neighbourhoods of the exterior points miss a common
neighbourhood of the given point. -/
theorem local_assignment {X : Type*} [TopologicalSpace X]
    [MonotonicallyNormalSpace X] (x : X) :
    ∃ F : X → Set X, (∀ y, IsOpen (F y) ∧ y ∈ F y) ∧
      ∀ U, IsOpen U → x ∈ U → ∃ W, IsOpen W ∧ x ∈ W ∧
        ∀ y, (W ∩ F y).Nonempty → y ∈ U := by
  classical
  obtain ⟨m,hm,hc⟩ := MonotonicallyNormalSpace.operator (X := X)
  refine ⟨fun y ↦ if y = x then univ else m y {x}ᶜ,fun y ↦ ?_,fun U ho hx ↦ ?_⟩
  · dsimp only
    split
    · exact ⟨isOpen_univ,mem_univ _⟩
    next h => exact hm _ _ isClosed_singleton.isOpen_compl h
  refine ⟨m x U,(hm x U ho hx).1,(hm x U ho hx).2,fun y hy ↦ ?_⟩
  by_cases h : y = x
  · exact h ▸ hx
  simp only [ite_eq_right h] at hy
  exact (hc x U ho hx y {x}ᶜ isClosed_singleton.isOpen_compl h hy).resolve_left
    (fun hn ↦ hn rfl)

/-- Supported prescriptions give local bases on each fibre of the graph. -/
theorem shrink_fibre {x : Space} {U : Set Space} (ho : IsOpen U) (hx : x ∈ U) :
    ∃ P, construction.Good univ P ∧ graph.base x ∈ construction.realize P ∧
      ∀ z, graph.base z ∈ construction.realize P → graph.value z = graph.value x → z ∈ U := by
  obtain ⟨H,K,hh,-,hm,hs⟩ := graph.rectangle ho hx
  obtain ⟨P,hp,hx',ht⟩ := construction.neighbourhood isLowerSet_univ hh
    (show graph.base x ∈ H from hm.1)
  exact ⟨P,hp,hx',fun z hz he ↦ hs ⟨ht hz,show graph.value z ∈ K from he.symm ▸ hm.2⟩⟩

/-- Every open neighbourhood assignment fails the local shrinking condition
at every point of the graph, witnessed by a clopen neighbourhood. -/
theorem defeats_assignment (x : Space) (F : Space → Set Space)
    (hf : ∀ y, IsOpen (F y) ∧ y ∈ F y) :
    ∃ U, IsClopen U ∧ x ∈ U ∧ ∀ W, IsOpen W → x ∈ W →
      ∃ y ∉ U, (W ∩ F y).Nonempty := by
  choose Q hq hmem hsub using fun y ↦ shrink_fibre (hf y).1 (hf y).2
  obtain ⟨i,hi⟩ := common_spare Q (fun y ↦ (hq y).countable)
  refine ⟨_,clopen_test i (test i x),rfl,fun W hw hx ↦ ?_⟩
  obtain ⟨P,hp,-,ht⟩ := shrink_fibre hw hx
  obtain ⟨y,hy,hb,he⟩ := realize_before hp i (!test i x) (graph.value x)
  obtain ⟨z,hz,hz',he'⟩ := realize_together hp (hq y) (hi y) hy (hmem y) (graph.value x)
  refine ⟨y,?_,z,ht z hz he',hsub y z hz' (he'.trans he.symm)⟩
  change test i y ≠ test i x
  rw [hb]
  exact Bool.not_ne_self _

/-- The completely normal graph is not monotonically normal. -/
theorem not_monotonically_normal : ¬ MonotonicallyNormalSpace Space := by
  intro h
  let x := Classical.arbitrary Space
  obtain ⟨F,hf,hs⟩ := local_assignment x
  obtain ⟨U,hu,hx,hw⟩ := defeats_assignment x F hf
  obtain ⟨W,ho,hm,ht⟩ := hs U hu.2 hx
  obtain ⟨y,hy,hn⟩ := hw W ho hm
  exact hy (ht y hn)

end TopologyByExample.ColourGraph
