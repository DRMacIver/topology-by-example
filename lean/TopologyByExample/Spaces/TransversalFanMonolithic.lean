/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Bases

/-!
# Open external networks from a basis countable on pairs

A point of a set can use its own countable neighbourhood basis.
At a limit point outside the set there are two distinct witnesses
in each basic neighbourhood.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TransversalFans

open Set TopologicalSpace Topology

variable {X : Type*} [TopologicalSpace X]

/-- A basis in which each pair of distinct points lies together in at most
countably many members. -/
def CountablePairs (B : Set (Set X)) : Prop :=
  ∀ x y : X, x ≠ y → {U ∈ B | x ∈ U ∧ y ∈ U}.Countable

/-- Assign countably many open sets to each finite subset to obtain external
networks for closures by taking unions over finite subsets. -/
def StronglyMonolithic (X : Type*) [TopologicalSpace X] : Prop :=
  ∃ N : Finset X → Set (Set X),
    (∀ F : Finset X, (N F).Countable ∧ ∀ U ∈ N F, IsOpen U) ∧
    ∀ A : Set X, ∀ x ∈ closure A, ∀ U : Set X, IsOpen U → x ∈ U →
      ∃ V ∈ ⋃ F : {F : Finset X // (F : Set X) ⊆ A}, N F.val, x ∈ V ∧ V ⊆ U

theorem CountablePairs.stronglyMonolithic [T1Space X] [FirstCountableTopology X]
    {B : Set (Set X)} (h : CountablePairs B) (hb : IsTopologicalBasis B) :
    StronglyMonolithic X := by
  classical
  choose L hl hb' using fun x : X ↦ (nhds_basis_opens x).exists_antitone_subbasis
  let P (x y : X) := if x = y then range (L x) else {U ∈ B | x ∈ U ∧ y ∈ U}
  have hc (x y : X) : (P x y).Countable := by
    unfold P
    split
    · exact countable_range _
    · exact h _ _ ‹_›
  let N (F : Finset X) := ⋃ x ∈ (F : Set X), ⋃ y ∈ (F : Set X), P x y
  refine ⟨N, fun F ↦ ⟨F.finite_toSet.countable.biUnion fun x _ ↦
    F.finite_toSet.countable.biUnion fun y _ ↦ hc x y, ?_⟩, ?_⟩
  · intro U hu
    obtain ⟨x, _, hx⟩ := mem_iUnion₂.mp hu
    obtain ⟨y, _, hv⟩ := mem_iUnion₂.mp hx
    unfold P at hv
    split at hv
    · obtain ⟨n, rfl⟩ := hv
      exact (hl x n).2
    exact hb.isOpen hv.1
  intro A x hx U ho hu
  by_cases ha : x ∈ A
  · obtain ⟨k, _, hk⟩ := (hb' x).toHasBasis.mem_iff.mp (ho.mem_nhds hu)
    have hsub : (({x} : Finset X) : Set X) ⊆ A := by simpa using ha
    have hp : L x k ∈ P x x := by simpa only [P, ite_true] using mem_range_self (f := L x) k
    refine ⟨_, mem_iUnion.mpr ⟨⟨{x}, hsub⟩, ?_⟩, (hl x k).1, hk⟩
    exact mem_iUnion₂.mpr ⟨x, by simp, mem_iUnion₂.mpr ⟨x, by simp, hp⟩⟩
  obtain ⟨V, hv, hxv, hsub⟩ := hb.exists_subset_of_mem_open hu ho
  obtain ⟨a, hav, haa⟩ := mem_closure_iff.mp hx _ (hb.isOpen hv) hxv
  have hxa : x ≠ a := fun he ↦ ha (he ▸ haa)
  obtain ⟨b, ⟨hbv, hb'⟩, hba⟩ := mem_closure_iff.mp hx _
    ((hb.isOpen hv).sdiff isClosed_singleton) ⟨hxv, hxa⟩
  have hp : V ∈ P b a := by
    simp only [P, ite_eq_right (show b ≠ a from hb')]
    exact ⟨hv, hbv, hav⟩
  have hfin : (({b, a} : Finset X) : Set X) ⊆ A := by simp [Set.insert_subset_iff, haa, hba]
  refine ⟨V, mem_iUnion.mpr ⟨⟨{b, a}, hfin⟩, ?_⟩, hxv, hsub⟩
  exact mem_iUnion₂.mpr ⟨b, by simp, mem_iUnion₂.mpr ⟨a, by simp, hp⟩⟩

end TopologyByExample.TransversalFans
