/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Theorems.CozeroMore
import all TopologyByExample.Theorems.CozeroMore
import Mathlib.Tactic.TypeStar

/-!
# Cozero sets supported on isolated points

In a scattered T₁ space with the countable chain condition the isolated
points form a countable dense set all of whose subsets are cozero sets.

Written by OpenAI Codex (GPT-6) under the direction of Evgenii Pavlov.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.CozeroMore

variable {X : Type*} [TopologicalSpace X]

private theorem countable_iso
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) :
    {x : X | IsOpen ({x} : Set X)}.Countable := by
  let I := {x : X | IsOpen ({x} : Set X)}
  let f (x : X) := ({x} : Set X)
  have hc : (f '' I).Countable := by
    apply h
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨hx, singleton_nonempty x⟩
    · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
      exact disjoint_singleton.mpr (fun he ↦ hne (congrArg f he))
  exact countable_of_injective_of_countable_image singleton_injective.injOn hc

variable [T1Space X] [hs : ScatteredSpace X]

/-- The isolated points outside a cozero set form a cozero complement. -/
theorem scattered_ccc_complemented
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : CozeroComplementedSpace X := by
  constructor
  intro U _
  let I := {x : X | IsOpen ({x} : Set X)}
  refine ⟨I \ U, isolated ((countable_iso h).mono sdiff_subset) (fun _ hx ↦ hx.1),
    disjoint_left.mpr fun _ hu hv ↦ hv.2 hu, (dense_iso hs).mono ?_⟩
  exact fun x hx ↦ (em (x ∈ U)).imp_right fun hn ↦ ⟨hx, hn⟩

/-- The closure of an open set is the closure of its cozero trace on the isolated points. -/
theorem scattered_ccc_extremallyDisconnected [hb : BasicallyDisconnectedSpace X]
    (h : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : ExtremallyDisconnected X := by
  constructor
  intro U ho
  let I := {x : X | IsOpen ({x} : Set X)}
  have he : closure U = closure (I ∩ U) := by
    refine subset_antisymm (closure_minimal ?_ isClosed_closure) (closure_mono inter_subset_right)
    intro x hx
    refine mem_closure_iff.mpr fun V hv hxv ↦ ?_
    obtain ⟨y, ⟨hyv, hyu⟩, hy⟩ :=
      dense_iff_inter_open.mp (dense_iso hs) _ (hv.inter ho) ⟨x, hxv, hx⟩
    exact ⟨y, hyv, hy, hyu⟩
  rw [he]
  exact hb.out _ (isolated ((countable_iso h).mono inter_subset_left) (fun _ hx ↦ hx.1))

end TopologyByExample.CozeroMore
