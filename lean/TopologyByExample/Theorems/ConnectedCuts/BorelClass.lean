/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Continuous
public import Mathlib.Basic.Denumerable

/-!
# Countable intersections of countable unions of closed sets

The class needed for the two hulls is preserved by continuous preimages
and by finite unions. Countable tests with countable witnesses and closed
verification sets directly certify membership.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A countable union of closed sets. -/
def IsFSigmaSet (s : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ s = ⋃ n, F n

/-- A countable intersection of countable unions of closed sets. -/
def IsFSigmaDeltaSet (s : Set X) : Prop :=
  ∃ F : ℕ → Set X, (∀ n, IsFSigmaSet (F n)) ∧ s = ⋂ n, F n

variable {s t : Set X}

theorem IsFSigmaSet.of_closed {ι : Type*} [Countable ι] [Nonempty ι]
    (U : ι → Set X) (hU : ∀ i, IsClosed (U i)) : IsFSigmaSet (⋃ i, U i) := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  exact ⟨U ∘ e, fun i ↦ hU _, (he.iUnion_comp U).symm⟩

theorem IsFSigmaDeltaSet.of_FSigma {ι : Type*} [Countable ι] [Nonempty ι]
    (U : ι → Set X) (hU : ∀ i, IsFSigmaSet (U i)) : IsFSigmaDeltaSet (⋂ i, U i) := by
  obtain ⟨e, he⟩ := exists_surjective_nat ι
  exact ⟨U ∘ e, fun i ↦ hU _, (he.iInter_comp U).symm⟩

theorem IsFSigmaDeltaSet.of_closed {ι κ : Type*}
    [Countable ι] [Nonempty ι] [Countable κ] [Nonempty κ]
    (U : ι → κ → Set X) (hU : ∀ i j, IsClosed (U i j))
    (hs : ∀ x, x ∈ s ↔ ∀ i, ∃ j, x ∈ U i j) : IsFSigmaDeltaSet s := by
  have he : s = ⋂ i, ⋃ j, U i j := by
    ext x
    simp only [hs, Set.mem_iInter, Set.mem_iUnion]
  rw [he]
  exact .of_FSigma _ fun i ↦ .of_closed (U i) (hU i)

theorem IsFSigmaDeltaSet.preimage {f : Y → X} (hs : IsFSigmaDeltaSet s) (hf : Continuous f) :
    IsFSigmaDeltaSet (f ⁻¹' s) := by
  obtain ⟨U, hU, rfl⟩ := hs
  rw [preimage_iInter]
  refine .of_FSigma _ fun i ↦ ?_
  obtain ⟨F, hF, he⟩ := hU i
  rw [he, preimage_iUnion]
  exact .of_closed _ fun j ↦ (hF j).preimage hf

theorem IsFSigmaSet.union (hs : IsFSigmaSet s) (ht : IsFSigmaSet t) :
    IsFSigmaSet (s ∪ t) := by
  obtain ⟨F, hF, rfl⟩ := hs
  obtain ⟨G, hG, rfl⟩ := ht
  refine ⟨fun n ↦ F n ∪ G n, fun n ↦ (hF n).union (hG n), ?_⟩
  ext x
  simp only [Set.mem_union, Set.mem_iUnion, exists_or]

theorem IsFSigmaDeltaSet.union (hs : IsFSigmaDeltaSet s) (ht : IsFSigmaDeltaSet t) :
    IsFSigmaDeltaSet (s ∪ t) := by
  obtain ⟨F, hF, rfl⟩ := hs
  obtain ⟨G, hG, rfl⟩ := ht
  have he : (⋂ n, F n) ∪ (⋂ n, G n) = ⋂ p : ℕ × ℕ, F p.1 ∪ G p.2 := by
    ext x
    simp only [Set.mem_union, Set.mem_iInter, Prod.forall]
    constructor
    · exact fun h i j ↦ h.imp (· i) (· j)
    · intro h
      by_cases hf : ∀ i, x ∈ F i
      · exact .inl hf
      push Not at hf
      obtain ⟨i, hi⟩ := hf
      exact .inr fun j ↦ (h i j).resolve_left hi
  rw [he]
  exact .of_FSigma _ fun p ↦ (hF _).union (hG _)

end TopologyByExample.ConnectedCuts
