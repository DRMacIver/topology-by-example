/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DiscreteCoversCategory
public import TopologyByExample.Theorems.Networks
import Mathlib.Tactic.TypeStar

/-!
# Singleton networks in σ-discrete nodec spaces

In a T_D nodec space each discrete set of nonisolated points is closed.
Its singletons form a locally finite family. Under the countable chain
condition we can add the other points one by one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.NodecSpace

variable {X : Type*} [TopologicalSpace X] [TDSpace X] [SigmaDiscreteSpace X]

/-- The singletons form a σ-locally finite network in a σ-discrete nodec
T_D space satisfying the countable chain condition. -/
theorem network_of_ccc (h : NodecSpace X)
    (hc : ∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) : SigmaLocallyFiniteNetwork X := by
  let I := {x : X | IsOpen ({x} : Set X)}
  let P : Set (Set X) := (fun x ↦ {x}) '' I
  have hp : P.Countable := by
    apply hc
    · rintro _ ⟨x, hx, rfl⟩
      exact ⟨hx, singleton_nonempty x⟩
    rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
    exact disjoint_singleton.mpr fun he ↦ hne (congrArg singleton he)
  obtain ⟨g, hg⟩ := (hp.insert ∅).exists_eq_range (insert_nonempty _ _)
  obtain ⟨A, ha, hd⟩ := SigmaDiscreteSpace.out (X := X)
  let B (n : ℕ) := insert (g n) ((fun x ↦ {x}) '' (A n \ I))
  refine ⟨B, fun x U _ hx ↦ ⟨{x}, ?_, rfl, singleton_subset_iff.mpr hx⟩, fun n x ↦ ?_⟩
  · by_cases hi : x ∈ I
    · have hs : {x} ∈ insert ∅ P := .inr ⟨x, hi, rfl⟩
      rw [hg] at hs
      obtain ⟨n, hn⟩ := hs
      exact mem_iUnion.mpr ⟨n, .inl hn.symm⟩
    obtain ⟨n, hn⟩ := iUnion_eq_univ_iff.mp ha x
    exact mem_iUnion.mpr ⟨n, .inr ⟨x, ⟨hn, hi⟩, rfl⟩⟩
  let W := ((A n \ I) \ {x})ᶜ
  have ho : IsOpen W := (h.closed_of_discrete
    ((hd n).mono (sdiff_subset.trans sdiff_subset)) (fun _ hy ↦ hy.1.2)).isOpen_compl
  have hf (C : Set X) : {s : B n | s.val = C}.Finite :=
    Set.Subsingleton.finite fun _ hs _ ht ↦ Subtype.ext (hs.trans ht.symm)
  refine ⟨W, ho.mem_nhds (fun hy ↦ hy.2 rfl), ((hf (g n)).union (hf {x})).subset ?_⟩
  rintro s ⟨z, hz, hw⟩
  rcases s.property with h | ⟨y, hy, he⟩
  · exact .inl h
  refine .inr ?_
  change z ∈ s.val at hz
  rw [← he] at hz
  obtain rfl : z = y := hz
  exact he.symm.trans (congrArg singleton (by_contra fun h ↦ hw ⟨hy, h⟩))

end TopologyByExample.NodecSpace
