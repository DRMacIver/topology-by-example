/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TwoMarkovGrid.GridGame
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.FortissimoLookups

/-!
# Weak P-spaces in finite-memory Menger games

Two uncountable spaces in which all countable subsets are closed
cannot have a 2-Markov Menger product. Even a single such space
rules out the same memory in finite- or compact-target games.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CoverGames

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- Distinct fibres of a continuous map into a weak P-space admit
locally finite thinnings, as do subsets of such fibres. -/
theorem thin_fibres [CountableSetsClosed X] {f : Z → X} (hf : Continuous f)
    {S : X → Set Z} (h : ∀ i, ∀ z ∈ S i, f z = i) : HasLocallyFiniteThinnings S := by
  intro I hi
  obtain ⟨J,hj,hc,hh⟩ := hi.exists_subset_countable_infinite
  refine ⟨J,hj,hh,fun z ↦ ?_⟩
  have ho := (CountableSetsClosed.out _ (hc.mono (sdiff_subset (t := {f z})))).isOpen_compl
  refine ⟨_,ho.preimage hf,fun hm ↦ hm.2 rfl,(finite_singleton (f z)).subset ?_⟩
  rintro i ⟨hi,w,hw,hs⟩
  exact by_contra fun hh ↦ hw ((h i w hs).symm ▸ (show i ∈ J \ {f z} from ⟨hi,hh⟩))

/-- A continuous surjection onto the product of two uncountable weak
P-spaces suffices for the grid obstruction. -/
theorem not_two_of_product [Uncountable X] [Uncountable Y]
    [CountableSetsClosed X] [CountableSetsClosed Y] {f : Z → X × Y}
    (hf : Continuous f) (hs : Surjective f) : ¬ Wins .point .fin .two Z := by
  choose x hx using fun i j ↦ hs (i,j)
  apply ThinGrid.not_two_markov (x := x)
  constructor
  · refine thin_fibres hf.fst ?_
    rintro i _ ⟨j,rfl⟩
    exact congrArg Prod.fst (hx i j)
  intro i
  refine thin_fibres hf.snd ?_
  rintro j _ rfl
  exact congrArg Prod.snd (hx i j)

/-- The product of two uncountable weak P-spaces is never
2-Markov Menger. -/
theorem not_two_product [Uncountable X] [Uncountable Y]
    [CountableSetsClosed X] [CountableSetsClosed Y] : ¬ Wins .point .fin .two (X × Y) :=
  not_two_of_product continuous_id surjective_id

/-- On a weak P-space the 2-Markov strategy for finite or compact
targets requires a countable underlying set. -/
theorem countable_of_two_targets [CountableSetsClosed X] {k : Kind} (hk : k ≠ .point)
    (h : Wins k .fin .two X) : Countable X := by
  by_contra hn
  have : Uncountable X := ⟨hn⟩
  have hs : Surjective (fun p : Bool → X ↦ (p false,p true)) := fun ⟨x,y⟩ ↦
    ⟨fun b ↦ if b then y else x,rfl⟩
  exact not_two_of_product ((continuous_apply _).prodMk (continuous_apply _)) hs
    (h.finite_power hk).points

end TopologyByExample.CoverGames
