/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.DeltaSolutions
import TopologyByExample.Theorems.ReznichenkoMaps
import TopologyByExample.Theorems.ReznichenkoConverse

/-!
# The two directions of Sakai's grouping question

The cover property suffices for pointwise convergence on any T₁ space.
For the converse we can treat covers with an assigned functional shrinking.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions

open SpmAndArxivSurveys SelectionPrinciples

/-- The right-to-left implication of TBE-OP-1773. -/
theorem op1773_of_groupable {X : Type} [TopologicalSpace X] [T1Space X]
    (h : ChooseCovers (omegaCovers X) (openOmegaGroupableCovers X)) :
    HasReznichenkoProperty (CpSpace X) :=
  (ReznichenkoSpace.invariant (cpEquivPointwise X)).mpr
    (PointwiseFunctionSpace.reznichenko_of_groupable h inferInstance)

/-- TBE-OP-1773 in the other direction for functionally shrinkable covers. -/
theorem op1773_shrinkable {X : Type} [TopologicalSpace X]
    (h : HasReznichenkoProperty (CpSpace X)) {U : Set (Set X)} (hu : U ∈ omegaCovers X)
    (g : U → C(X, ℝ)) (hoff : ∀ u : U, ∀ x ∉ u.val, g u x = 1)
    (hon : ∀ s : Finset X, ∃ u : U, ∀ x ∈ s, g u x = 0) :
    ∃ V ⊆ U, V ∈ openOmegaGroupableCovers X :=
  PointwiseFunctionSpace.groupable_of_functional_shrinking
    ((ReznichenkoSpace.invariant (cpEquivPointwise X)).mp h) hu g hoff hon

open Set Filter RecentProgress3Part2

/-- Removing shrinkability in Theorem 4.46 is exactly the missing implication
of TBE-OP-1773. The other implication follows from grouping labelled approximations. -/
theorem op4366_iff_op1773 :
    SakaiReznichenkoCpRemoveOmegaShrinkable ↔
      TsabanSakaiReznichenkoCpEquivOmegaChooseOmegaGroupable := by
  constructor
  · intro h X _ _
    refine ⟨fun hr U hu ↦ ?_, op1773_of_groupable⟩
    have h' := h X inferInstance
    have hcov : ∃ B : ℕ → Set (Set X), (∀ n, (B n).Finite ∧ B n ⊆ U) ∧
        Pairwise (fun i j ↦ Disjoint (B i) (B j)) ∧
        ∀ s : Finset X, ∀ᶠ n in atTop, ∃ u ∈ B n, (s : Set X) ⊆ u := by
      refine h' ?_ U hu
      intro f A hf hn
      obtain ⟨F, hf, hd, he⟩ := hr A f hf hn
      refine ⟨F, hf, hd, fun W hw hfw ↦ (he W hw hfw).subset fun n ha ↦ ?_⟩
      exact Set.not_nonempty_iff_eq_empty.mp ha
    obtain ⟨B, hb, hd, he⟩ := hcov
    obtain ⟨N, hN⟩ := eventually_atTop.mp (he ∅)
    refine omegaGroupable_of_blocks hu (fun n ↦ B (N + n))
      (fun n ↦ ⟨(hb _).1, ?_, (hb _).2⟩)
      (fun i j hij ↦ hd (show N + i ≠ N + j by omega)) fun s ↦ ?_
    · obtain ⟨v, hv, -⟩ := hN (N + n) (by omega)
      exact ⟨v, hv⟩
    obtain ⟨k, hk⟩ := eventually_atTop.mp (he s)
    exact (eventually_ge_atTop k).mono fun n hn ↦ hk _ (by omega)
  intro h X _ ht hr U hu
  have hcp : HasReznichenkoProperty (CpSpace X) := by
    intro A f hf hn
    obtain ⟨F, hf, hd, he⟩ := hr f A hf hn
    refine ⟨F, hf, hd, fun W hw hfw ↦ (he W hw hfw).subset fun n ha ↦ ?_⟩
    exact Set.not_nonempty_iff_eq_empty.mpr ha
  obtain ⟨V, hv, -, B, hb, hd, he, hs⟩ := (h X).mp hcp U hu
  refine ⟨B, fun n ↦ ⟨(hb n).1, ?_⟩, hd, hs⟩
  intro u hu
  exact hv (he ▸ mem_iUnion.mpr ⟨n, hu⟩)

end TopologyByExample.OpenProblems.Solutions
