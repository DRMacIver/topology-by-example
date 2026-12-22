/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.Independence.ClosedPartition.Consistency
public import TopologyByExample.Spaces.CofiniteRowsOmegaOne

/-!
# Small locally path connected spaces and the Baire property

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.SmallPathsBaire

/-- Every locally path connected `T₁` space of cardinality less than the continuum is a Baire
space. -/
def Statement : Prop :=
  ∀ (X : Type) [TopologicalSpace X], T1Space X → LocallyPathConnectedSpace X → #X < continuum →
    BaireSpace X

/-- The statement fails if the unit interval is a union of `ℵ₁` disjoint nonempty closed sets and
the continuum hypothesis fails. -/
theorem not_statement (hp : IntervalAlephOnePartition)
    (h : ¬ continuum.{0} = ℵ₁) : ¬ Statement := fun hs ↦
  CofiniteRowsOmegaOne.not_baireSpace (hs CofiniteRowsOmegaOne.Rows inferInstance
    (CofiniteRowsOmegaOne.locallyPathConnectedSpace hp)
    (CofiniteRowsOmegaOne.mk_rows.trans_lt (lt_of_le_of_ne aleph_one_le_continuum (Ne.symm h))))

/-- If all paths in small `T₁` spaces are constant, the statement holds. -/
private theorem statement_of_paths (h : ∀ (X : Type) [TopologicalSpace X] [T1Space X],
    #X < continuum → TotallyPathDisconnectedSpace X) : Statement := by
  intro X _ _ _ hX
  have hp := h X hX
  have : DiscreteTopology X := by
    refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
    have h : pathComponent x = {x} := by
      refine Subset.antisymm (fun y hy ↦ ?_) (singleton_subset_iff.mpr (mem_pathComponent_self x))
      exact (hp.eq_of_joined _ _ hy).symm
    exact h ▸ IsOpen.pathComponent x
  infer_instance

/-- The statement holds under the continuum hypothesis. -/
theorem statement_of_ch (h : continuum.{0} = ℵ₁) : Statement := by
  refine statement_of_paths fun X _ _ hX ↦ ⟨fun x y hxy ↦ ?_⟩
  have : Countable X := by
    rw [h, ← succ_aleph0, Order.lt_succ_iff] at hX
    exact mk_le_aleph0_iff.mp hX
  exact Joined.eq_of_countable hxy

/-- The statement holds under Martin's axiom for `σ`-centred posets. -/
theorem statement_of_martinsAxiom (h : SetTheory.MartinsAxiomSigmaCentredFull) : Statement :=
  statement_of_paths fun _ _ _ hX ↦ SmallSpaces.totallyPathDisconnected h hX

/-- The statement is settled in opposite ways by two consistent hypotheses. -/
def split : Forcing.SplitByConsistentHypotheses Statement where
  pos := continuum.{0} = ℵ₁
  neg := Forcing.ClosedPartition.PartitionIn (Set.univ : Set ZFSet.{0}) ∧ ¬ continuum.{0} = ℵ₁
  posConsistent := Forcing.chIndependentOfZFC.toConsistentWithZFC
  negConsistent := Forcing.ClosedPartition.partitionNotChConsistent
  of_pos := statement_of_ch
  not_of_neg h := not_statement h.1.interval h.2

end TopologyByExample.OpenProblems.Solutions.SmallPathsBaire
