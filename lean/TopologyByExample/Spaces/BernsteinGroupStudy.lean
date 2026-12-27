/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinGroupCounterexample
public import TopologyByExample.Spaces.BernsteinGroupGraph
public import TopologyByExample.Spaces.BernsteinGroupRelations
public import Mathlib.Algebra.Module.Rat

/-!
# Additive Bernstein subgroups which fail countable dense homogeneity

Every ambient countable set lies in a Bernstein subgroup which splits
all the eligible closed relations. A match of suitably chosen dense
sets would have a splittable graph closure, contradicting continuity
of the homeomorphism inside the subgroup.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.BernsteinGroup

open CDHBernstein

variable {V : Type} [NormedAddCommGroup V] [NormedSpace ℝ V]

/-- Every eligible closed relation contains an ordered pair directed
from the given set to its complement, using the rational scalar action. -/
def Splits (X : Set V) : Prop :=
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  ∀ R : Set (V × V), IsClosed R → Splittable R → ∃ p ∈ R, p.1 ∈ X ∧ p.2 ∉ X

/-- Invariance under all rational dilations in the ambient space. -/
def RationalClosed (X : Set V) : Prop :=
  ∀ q : ℚ, ∀ x ∈ X, (q : ℝ) • x ∈ X

variable [Nontrivial V] [CompleteSpace V] [SeparableSpace V]

/-- Splitting all such closed relations precludes countable dense
homogeneity, whether or not the original set is a subgroup. -/
theorem not_cdh {X : Set V} (hX : Bernstein X) (ho : Splits X) :
    ¬CountableDenseHomogeneousSpace X := by
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  have : Nonempty X := hX.dense.nonempty.to_subtype
  obtain ⟨D, hD, hd, hd'⟩ := hX.dense.exists_countable_dense_subset
  obtain ⟨E, hE, he, he', hs⟩ := separated_dense hX hd
  intro hm
  have dD := dense_inside hd' hD
  have dE := dense_inside he' hE
  obtain ⟨h, hh⟩ := hm.out _ _ (hd.preimage Subtype.val_injective) dD
    (he.preimage Subtype.val_injective) dE
  have : PerfectSpace X := by
    by_contra hn
    exact hX.crowded (hasIsolatedPoint_iff_not_perfectSpace.mpr hn)
  have heq (x : X) (hx : x.val ∈ D) : (h x).val ∈ E := by
    change h x ∈ (Subtype.val ⁻¹' E : Set X)
    rw [← hh]
    exact mem_image_of_mem _ hx
  have hg := graph_split h hs dD heq
  obtain ⟨⟨x, y⟩, hp, hx, hy⟩ := ho _ isClosed_closure hg
  have ha : y = (h ⟨x, hx⟩).val := vertical h ⟨x, hx⟩ y hp
  exact hy (show y ∈ X from ha.symm ▸ (h ⟨x, hx⟩).property)

/-- In ZFC every countable subset of a nontrivial separable real
Banach space is contained in an additive Bernstein subgroup failing
countable dense homogeneity. -/
theorem exists_unmatched {B : Set V} (hc : B.Countable) :
    ∃ H : AddSubgroup V, B ⊆ H ∧ Bernstein (H : Set V) ∧ Splits (H : Set V) ∧
      RationalClosed (H : Set V) ∧ ¬CountableDenseHomogeneousSpace H := by
  let _ : NormedSpace ℚ V := NormedSpace.restrictScalars ℚ ℝ V
  have : PerfectSpace V := perfectSpace_of_module ℝ V
  obtain ⟨H, hb, hH, ho⟩ := BernsteinGroup.splitting (hc.insert 0) (insert_nonempty _ _)
  refine ⟨H.toAddSubgroup, (subset_insert _ _).trans hb, hH, ho, ?_, not_cdh hH ho⟩
  intro q x hx
  rw [Rat.cast_smul_eq_qsmul ℝ]
  exact H.smul_mem q hx

variable (V)

/-- An additive Bernstein colour with a forbidden dense match. -/
noncomputable def unmatched : Color V :=
  ⟨(exists_unmatched (V := V) countable_empty).choose,
    (exists_unmatched (V := V) countable_empty).choose_spec.2.1⟩

theorem unmatched_additive : Additive (unmatched V).val :=
  ⟨(exists_unmatched (V := V) countable_empty).choose, rfl⟩

theorem unmatched_splits : Splits (unmatched V).val :=
  (exists_unmatched (V := V) countable_empty).choose_spec.2.2.1

theorem unmatched_rational : RationalClosed (unmatched V).val :=
  (exists_unmatched (V := V) countable_empty).choose_spec.2.2.2.1

end TopologyByExample.BernsteinGroup
