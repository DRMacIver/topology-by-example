/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.CH
public import TopologyByExample.OpenProblems.Resolved.CompactaAndHomogeneity
public import TopologyByExample.Theorems.PolishSpacesProperties

/-!
# Small countable dense homogeneous spaces and the Baire property

The statement that every countable dense homogeneous space of cardinality less than the continuum
is a Baire space is equivalent to the continuum hypothesis.

* A countable space is a countable dense subset of itself. If it is countable dense homogeneous,
  all its dense subsets are the whole space, so it is a Baire space.
* There is a countable dense homogeneous metrizable space of cardinality `ℵ₁` whose countable
  subsets are `Gδ`. It has two disjoint dense `Gδ` subsets, so it is not a Baire space.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SmallCdhBaire

/-- A countable dense homogeneous space with countably many points is a Baire space. -/
theorem baireSpace_of_countable {X : Type*} [TopologicalSpace X] [Countable X]
    [CountableDenseHomogeneousSpace X] : BaireSpace X := by
  refine ⟨fun D _ hD ↦ ?_⟩
  have h (n : ℕ) : D n = Set.univ := by
    obtain ⟨e, he⟩ := CountableDenseHomogeneousSpace.out Set.univ (D n) (to_countable _) dense_univ
      (to_countable _) (hD n)
    rw [← he, image_univ, e.surjective.range_eq]
  simp [h]

/-- The tail-invariant λ-set is countable dense homogeneous. -/
instance : CountableDenseHomogeneousSpace TbeOp1778.Carrier :=
  ⟨fun _ _ hcD hD hcE hE ↦ TbeOp1778.match_dense hD hcD hE hcE⟩

/-- The tail-invariant λ-set is not a Baire space. -/
theorem not_baireSpace_carrier : ¬ BaireSpace TbeOp1778.Carrier := by
  intro _
  have := TbeOp1778.uncountable_carrier
  obtain ⟨D, hd, hD⟩ := exists_countable_dense TbeOp1778.Carrier
  obtain ⟨H, hH, _, _, hdense⟩ := TbeOp1778.exists_saturated hd
  obtain ⟨x, hx, _, hnot⟩ := (hD.inter_of_Gδ (TbeOp1778.isGdelta_countable hd)
    (TbeOp1778.isGdelta_countable (hH.mono sdiff_subset)) hdense).nonempty
  exact hnot hx

/-- Every countable dense homogeneous space of cardinality less than the continuum is a Baire
space. -/
def Statement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], CountableDenseHomogeneousSpace X → #X < continuum →
    BaireSpace X

/-- The statement is equivalent to the continuum hypothesis. -/
theorem statement_iff : Statement ↔ continuum.{0} = ℵ₁ := by
  constructor
  · intro h
    by_contra hne
    have hlt : ℵ₁ < continuum.{0} := lt_of_le_of_ne aleph_one_le_continuum (Ne.symm hne)
    exact not_baireSpace_carrier (h _ inferInstance (TbeOp3037.mk_carrier.trans_lt hlt))
  · intro h X _ _ hX
    have : Countable X := by
      rw [h, ← succ_aleph0, Order.lt_succ_iff] at hX
      exact mk_le_aleph0_iff.mp hX
    exact baireSpace_of_countable

/-- The statement is neither provable nor refutable in ZFC. -/
def independentOfZFC : Forcing.IndependentOfZFC Statement :=
  Forcing.chIndependentOfZFC.congr statement_iff.symm

end TopologyByExample.OpenProblems.Solutions.SmallCdhBaire
