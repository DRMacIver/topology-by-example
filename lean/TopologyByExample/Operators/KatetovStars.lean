/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.KatetovDisjoint
public import Mathlib.SetTheory.Cardinal.Arithmetic

/-!
# Strong star-Lindelöfness of Katětov extensions of discrete spaces

An infinite discrete space contains as many disjoint countably infinite
sets as there are points in it. Apply the trace obstruction for stars.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.KatetovExtension

variable {X : Type*} [TopologicalSpace X] [DiscreteTopology X]

/-- A discrete space with a strongly star-Lindelöf extension is countable. -/
theorem countable_of_discrete_of_stronglyStarLindelof
    (h : StarCover.StronglyStarLindelof (KatetovExtension X)) : Countable X := by
  cases finite_or_infinite X with
  | inl => exact inferInstance
  | inr =>
    have he : #(X × ℕ) = #X := by
      simp only [mk_prod, mk_nat, lift_uzero, lift_aleph0, mk_mul_aleph0_eq]
    obtain ⟨e⟩ := Cardinal.eq.mp he
    let f (x : X) (n : ℕ) := e (x, n)
    refine countable_of_stronglyStarLindelof h (fun x ↦ range (f x))
      (fun _ ↦ isOpen_discrete _) (fun x y hn ↦ disjoint_left.mpr ?_) fun x ↦ ?_
    · rintro _ ⟨n, rfl⟩ ⟨m, hm⟩
      exact hn (congrArg Prod.fst (e.injective hm.symm))
    refine ⟨fun n ↦ {f x n}, fun y ↦ ?_, fun n ↦
      ⟨isOpen_discrete _, singleton_nonempty _, singleton_subset_iff.mpr (mem_range_self n)⟩⟩
    refine ⟨{y}, (isOpen_discrete _).mem_nhds (mem_singleton y), Set.Subsingleton.finite ?_⟩
    rintro n ⟨_, rfl, rfl⟩ m ⟨_, rfl, hm⟩
    exact congrArg Prod.snd (e.injective (Eq.symm hm))

end TopologyByExample.KatetovExtension
