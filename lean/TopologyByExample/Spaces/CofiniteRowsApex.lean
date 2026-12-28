/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CofiniteRowExamples
public import TopologyByExample.Theorems.ClosureIntersections
public import TopologyByExample.Theorems.OmegaResolvable
public import TopologyByExample.Theorems.BasisMultiplicity
import all TopologyByExample.Spaces.CofiniteRowProperties

/-!
# Cofinite rows with a single common limit

One tip suffices to receive all the rows. Its countably many
neighbourhood tests can then be added to a σ-disjoint basis.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.RowLimits

open Space

/-- One point over all the cofinite rows. -/
abbrev Apex := Space (fun _ : Unit ↦ (univ : Set Index))

namespace Apex

private def layers : ℕ → ℕ → Set (Set Apex)
  | 0, n => {basic (tip ()) n}
  | m + 1, n => range fun i ↦ basic (row i m) n

private theorem same_row {i : Index} {m n : ℕ} {z : Apex} (hz : z ∈ basic (row i m) n) :
    ∃ k, z = row i k := by
  rcases hz with rfl | ⟨j, hj, k, -, rfl⟩
  · exact ⟨_, rfl⟩
  obtain rfl : j = i := hj
  exact ⟨_, rfl⟩

/-- Group basic row sets by both the height and cutoff. -/
theorem sigmaDisjoint : HasSigmaDisjointBase Apex := by
  let B (i : ℕ) := layers (Nat.unpair i).1 (Nat.unpair i).2
  have hm (x : Apex) (n : ℕ) : basic x n ∈ ⋃ i, B i := by
    cases x with
    | row i m =>
      exact mem_iUnion.mpr ⟨Nat.pair (m+1) n, by simp only [B, Nat.unpair_pair]; exact ⟨i, rfl⟩⟩
    | tip j =>
      cases j
      exact mem_iUnion.mpr ⟨Nat.pair 0 n, by simp only [B, Nat.unpair_pair]; rfl⟩
  refine ⟨B, fun i ↦ ?_, isTopologicalBasis_of_isOpen_of_nhds ?_ ?_⟩
  · unfold B
    rcases Nat.unpair i with ⟨_ | m, n⟩
    · exact pairwiseDisjoint_singleton _ _
    rintro _ ⟨r, rfl⟩ _ ⟨s, rfl⟩ hne
    refine disjoint_left.mpr fun z hz hz' ↦ hne ?_
    obtain ⟨a, ha⟩ := same_row hz
    obtain ⟨b, hb⟩ := same_row hz'
    rw [(row.inj (ha.symm.trans hb)).1]
  · intro U hu
    obtain ⟨i, hi⟩ := mem_iUnion.mp hu
    unfold B at hi
    generalize Nat.unpair i = p at hi
    rcases p with ⟨_ | m, n⟩
    · obtain rfl : U = basic (tip ()) n := hi
      exact open_basic _ _
    obtain ⟨r, rfl⟩ := hi
    exact open_basic _ _
  · intro x U hx ho
    obtain ⟨n, -, hs⟩ := (nhds_basis x).mem_iff.mp (ho.mem_nhds hx)
    exact ⟨_, hm x n, self_basic x n, hs⟩

theorem compactBounded : CompactBoundedSpace Apex :=
  RowLimits.compactBounded (fun _ ↦ univ_nonempty) (fun _ ↦ ⟨(), subset_univ _⟩)

theorem selectivelySequential : SelectivelySequentiallyPseudocompactSpace Apex :=
  RowLimits.selectivelySequential (fun _ ↦ univ_nonempty) (fun _ ↦ ⟨(), subset_univ _⟩)

theorem superconnected : SuperconnectedSpace Apex :=
  RowLimits.superconnected (fun _ ↦ univ_nonempty) (fun _ ↦ ⟨(), subset_univ _⟩)

theorem omegaResolvable : OmegaResolvableSpace Apex :=
  RowLimits.omegaResolvable (fun _ ↦ univ_nonempty)

private theorem large_index : 2 ^ 𝔠 < #Index := by
  rw [show Index = Set (Set ℝ) from rfl, mk_set, mk_set, mk_real]
  exact cantor _

private instance : Uncountable Index := by
  rw [← aleph0_lt_mk_iff]
  exact aleph0_lt_continuum.trans ((cantor _).trans large_index)

theorem large : ¬ #Apex ≤ 2 ^ 𝔠 := by
  have hi : Function.Injective (fun i : Index ↦ (row i 0 : Apex)) :=
    fun _ _ he ↦ (row.inj he).1
  exact (large_index.trans_le (mk_le_of_injective hi)).not_ge

theorem not_ccc :
    ¬ (∀ T : Set (Set Apex), (∀ U ∈ T, IsOpen U ∧ U.Nonempty) →
      T.PairwiseDisjoint id → T.Countable) :=
  RowLimits.not_ccc

/-- A full star for the cutoff-one cover needs a point on every row. -/
theorem not_stronglyStarLindelof : ¬ StarCover.StronglyStarLindelof Apex := by
  intro h
  let L : Apex → Index
    | row i _ => i
    | tip _ => ∅
  obtain ⟨A, ha, hs⟩ := StarCover.PointStar.elim (b := .countable) h
    (fun x ↦ basic x 1) (fun x ↦ open_basic _ _) (fun x ↦ ⟨x, self_basic _ _⟩)
  refine not_countable_univ (α := Index) (((show A.Countable from ha).image L).mono ?_)
  intro i _
  obtain ⟨x, hx, y, hy, hy'⟩ := hs (row i 0)
  obtain rfl := basic_eq hx (show 1 ≤ 1 from le_rfl)
  obtain ⟨k, rfl⟩ := same_row hy'
  exact ⟨_, hy, rfl⟩

end Apex

end TopologyByExample.RowLimits
