/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LineBridges.Colours
public import Mathlib.Topology.DiscreteSubset

/-!
# Open covers with a dense member of every colour in each shrinking

Exclude all the other colours in the closed discrete set. The
remaining open set contains all points of one colour, each of which
must stay in this member in every shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.LineBridges

namespace ClosureTests

/-- A cover whose members have exclusive subsets meeting the
closure of every nonempty open set. -/
structure ColourCover (X : Type*) [TopologicalSpace X] (J : Type*) where
  /-- The members of the cover. -/
  U : J → Set X
  /-- Every member is open. -/
  opened : ∀ i, IsOpen (U i)
  /-- The members cover the space. -/
  covers : (⋃ i, U i) = univ
  /-- The points of each colour. -/
  A : J → Set X
  /-- A point of one colour lies in no member of another colour. -/
  only : ∀ i j x, x ∈ A i → x ∈ U j → i = j
  /-- Every colour meets the closure of every nonempty open set. -/
  hit : ∀ i W, IsOpen W → W.Nonempty → (A i ∩ closure W).Nonempty

variable {X J : Type*} [TopologicalSpace X] {F : Set X}

theorem cover [Nonempty X] [CountablePiWeight X] (hc : IsClosed F) (hd : IsDiscrete F)
    (h : Hits F) (J : Type*) [Nonempty J] [Countable J] : Nonempty (ColourCover X J) := by
  obtain ⟨A, ha, hp, hh⟩ := colours h
  obtain ⟨e, he⟩ := Countable.exists_injective_nat J
  let omitSet (j : J) := {x | ∃ i, i ≠ j ∧ x ∈ A (e i)}
  refine ⟨fun j ↦ (omitSet j)ᶜ, ?_, ?_, A ∘ e, ?_, fun i ↦ hh (e i)⟩
  · intro j
    refine (isClosed_of_subset_discrete_closed (s := omitSet j) ?_ hd hc).isOpen_compl
    rintro x ⟨i, -, hx⟩
    exact ha _ hx
  · apply eq_univ_of_forall
    intro x
    by_cases hx : ∃ i, x ∈ A (e i)
    · obtain ⟨i, hi⟩ := hx
      refine mem_iUnion.mpr ⟨i, ?_⟩
      rintro ⟨j, hji, hj⟩
      exact disjoint_left.mp (hp (he.ne hji)) hj hi
    refine mem_iUnion.mpr ⟨Classical.arbitrary J, ?_⟩
    rintro ⟨j, -, hj⟩
    exact hx ⟨j, hj⟩
  intro i j x hi hj
  by_contra hn
  exact hj ⟨i, hn, hi⟩

namespace ColourCover

variable (C : ColourCover X J)

theorem remains {V : J → Set X} (hs : ∀ i, V i ⊆ C.U i) (hc : (⋃ i, V i) = univ) (i : J) :
    C.A i ⊆ V i := by
  intro x hx
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hc.symm ▸ mem_univ x)
  exact (C.only i j x hx (hs j hj)).symm ▸ hj

theorem dense_shrinking {V : J → Set X} (ho : ∀ i, IsOpen (V i)) (hs : ∀ i, V i ⊆ C.U i)
    (hc : (⋃ i, V i) = univ) (i : J) : Dense (V i) :=
  dense (C.hit i) (ho i) (C.remains hs hc i)

end ColourCover

end ClosureTests

end TopologyByExample.LineBridges
