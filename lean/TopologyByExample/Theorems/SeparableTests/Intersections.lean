/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SeparableTests.Restriction

/-!
# Forcing finite intersections of open sets

A countable family of tests detects simultaneous intersection of any
prescribed finite number of open sets. Each step of the induction may
pass to a smaller set of points.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.SeparableTests

open Set Topology

universe u

variable {X : Type u} [TopologicalSpace X]

variable [HereditarilySeparableSpace X] {J : Set X → Prop}

/-- Finite intersections detected by a countable family of tests. -/
theorem tests (hp : SetTheory.PFAFor.{u}) (hone : ∀ x, J (closure {x}))
    (hmono : Antitone J) (ht : Large J univ) (n : ℕ) :
    ∃ F : Set (Set X), F.Countable ∧ (∀ A ∈ F, ¬ J (closure A)) ∧
      ∃ T, Large J T ∧ ∀ V : Fin n → Set X, (∀ i, IsOpen (V i)) →
        (∀ A ∈ F, ∀ i, ¬ J (closure (A ∩ V i))) → T ⊆ closure (⋂ i, V i) := by
  induction n with
  | zero =>
    exact ⟨∅, countable_empty, fun _ h ↦ h.elim, univ, ht, fun _ _ _ ↦ by simp⟩
  | succ n ih =>
    obtain ⟨F, hf, hfj, T, ht', htest⟩ := ih
    obtain ⟨E, he, hej, hlarge⟩ := restrict hp hone hmono ht'
    refine ⟨F ∪ E, hf.union he,
      fun _ ha ↦ ha.elim (hfj _) fun h ↦ (hej _ h).2, _, hlarge, ?_⟩
    intro V hv hh x hx
    apply mem_closure_iff.mpr
    intro U hu hux
    obtain ⟨A, ha, hj⟩ := hx.2 U hu hux
    have hm : ¬ A ∩ V 0 ⊆ A \ U :=
      fun h ↦ hh A (Or.inr ha) 0 (hmono (closure_mono h) hj)
    obtain ⟨y, ⟨hy, hyv⟩, hne⟩ := not_subset.mp hm
    have hyu : y ∈ U := by_contra fun h ↦ hne ⟨hy, h⟩
    have hc := htest (fun i ↦ V i.succ) (fun _ ↦ hv _)
      (fun B hb _ ↦ hh B (Or.inl hb) _) ((hej A ha).1 hy)
    obtain ⟨z, ⟨hz, hzv⟩, hmz⟩ := mem_closure_iff.mp hc _ (hu.inter (hv 0)) ⟨hyu, hyv⟩
    exact ⟨z, hz, mem_iInter.mpr (Fin.cases hzv (mem_iInter.mp hmz))⟩

end TopologyByExample.SeparableTests
