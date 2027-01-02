/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaBranch.Hulls
public import TopologyByExample.Theorems.AlphaBranch.Detection
import all TopologyByExample.Theorems.AlphaBranch.Departures
import all TopologyByExample.Spaces.PsiBranches
import all TopologyByExample.Theorems.AlphaProperties
import TopologyByExample.Theorems.SparseTwin007
import Mathlib.Topology.Perfect
import Mathlib.Topology.Baire.Lemmas

/-!
# α₂ forces countable perfect meagreness

The closed hull criterion applies in particular to the antichains
of departures from accumulation points of countably many infinite
sets. Testing the basic opens of a countable family of crowded spaces
gives a single Fσ hull which is meagre in every one of those spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Branch

open Ellentuck PsiPartitions Orthogonal OpenProblems.Solutions.TbeOp0149

variable {T : Set Bits}

open PiNat

/-- Given countably many infinite sets of ambient paths there is an
increasing closed cover of the labels whose every stage leaves out
infinitely many points of each prescribed set. -/
theorem sparse_hull (h : Space .two (branches T).compactum)
    {S : ℕ → Set Bits} (hs : ∀ n, (S n).Infinite) :
    ∃ K : ℕ → Set Bits, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ T ⊆ ⋃ j, K j ∧
      ∀ n j, (S n \ K j).Infinite := by
  choose y hy using fun n ↦ (hs n).exists_accPt_principal
  let L (n) := {k | ∃ x ∈ S n, x ≠ y n ∧ firstDiff x (y n) = k}
  have hi (n) : (L n).Infinite := by
    intro hf
    obtain ⟨N, hN⟩ := hf.bddAbove
    obtain ⟨x, ⟨hx, hx'⟩, hne⟩ := accPt_iff_nhds.mp (hy n) _
      ((isOpen_cylinder (fun _ ↦ Bool) (y n) (N + 1)).mem_nhds (self_mem_cylinder _ _))
    exact (Nat.not_succ_le_self N) (((mem_cylinder_iff_le_firstDiff hne _).mp hx).trans
      (hN (a := firstDiff x (y n)) ⟨x, hx', hne, rfl⟩))
  let s (n) := departure (y n) '' L n
  have ha (n) : Avoids (range (branches T).trace) (s n) := by
    rintro _ ⟨x, rfl⟩
    refine (finite_singleton (departure (y n) (firstDiff x.val (y n)))).subset ?_
    rintro _ ⟨⟨k, -, rfl⟩, hk⟩
    exact congrArg _ (departure_mem_iff.mp hk).2.symm
  obtain ⟨K, hk, hm, ht, he⟩ := two_iff_closed_hulls.mp h s
    (fun n ↦ (hi n).image (departure_injective _).injOn) ha
  refine ⟨K, hk, hm, ht, fun n j hf ↦ he n j ?_⟩
  refine (hf.image fun x ↦ departure (y n) (firstDiff x (y n))).subset ?_
  rintro _ ⟨⟨k, ⟨x, hx, hn, rfl⟩, rfl⟩, h'⟩
  exact ⟨x, ⟨hx, fun h ↦ h' _ h (departure_mem_iff.mpr ⟨hn, rfl⟩)⟩, rfl⟩

/-- A single Fσ hull of the labels is meagre on every member of
any prescribed countable family of dense-in-themselves subspaces.
In particular the labels are countably perfectly meagre. -/
theorem countably_perfectly_meagre (h : Space .two (branches T).compactum)
    (P : ℕ → Set Bits) (hp : ∀ i, Preperfect (P i)) :
    ∃ K : ℕ → Set Bits, (∀ j, IsClosed (K j)) ∧ Monotone K ∧ T ⊆ ⋃ j, K j ∧
      ∀ i, IsMeagre ((Subtype.val : P i → Bits) ⁻¹' ⋃ j, K j) := by
  classical
  obtain ⟨U, hu⟩ := ((countable_countableBasis Bits).insert univ).exists_eq_range
    (insert_nonempty _ _)
  let R (n : ℕ) := U n.unpair.1 ∩ P n.unpair.2
  let S (n) := if (R n).Infinite then R n else univ
  have hs (n) : (S n).Infinite := by
    unfold S
    split
    · assumption
    exact infinite_univ
  obtain ⟨K, hk, hm, ht, he⟩ := sparse_hull h hs
  refine ⟨K, hk, hm, ht, fun i ↦ ?_⟩
  rw [preimage_iUnion]
  refine isMeagre_iUnion fun j ↦ IsNowhereDense.isMeagre
    (((hk j).preimage continuous_subtypeVal).isNowhereDense_iff.mpr ?_)
  apply eq_empty_of_forall_notMem
  intro x hx
  obtain ⟨V, hv, hv'⟩ := isOpen_induced_iff.mp (isOpen_interior (s :=
    (Subtype.val : P i → Bits) ⁻¹' K j))
  rw [← hv'] at hx
  obtain ⟨W, hw, hW, hs⟩ := (isBasis_countableBasis Bits).exists_subset_of_mem_open
    (show x.val ∈ V from hx) hv
  have hW' : (W ∩ P i).Infinite :=
    Set.Infinite.of_accPt ((hp i _ x.property).nhds_inter
      ((isOpen_of_mem_countableBasis hw).mem_nhds hW))
  obtain ⟨m, rfl⟩ := hu.subset (mem_insert_of_mem _ hw)
  have hS : S (Nat.pair m i) = U m ∩ P i := by simp only [S, R, Nat.unpair_pair, hW', ite_true]
  obtain ⟨z, hz, hn⟩ := (he (Nat.pair m i) j).nonempty
  rw [hS] at hz
  have hz' := hv'.subset (show (⟨z, hz.2⟩ : P i) ∈ Subtype.val ⁻¹' V from hs hz.1)
  exact hn (interior_subset (s := (Subtype.val : P i → Bits) ⁻¹' K j) hz')

/-- No α₂ family of labels contains a nonempty perfect subset. -/
theorem no_perfect_subset (h : Space .two (branches T).compactum)
    {P : Set Bits} (hp : Perfect P) (hs : P ⊆ T) : P = ∅ := by
  by_contra hn
  have : Nonempty P := nonempty_coe_sort.mpr (ne_empty_iff_nonempty.mp hn)
  have : CompactSpace P := isCompact_iff_compactSpace.mp hp.isClosed.isCompact
  obtain ⟨K, -, -, ht, hm⟩ := countably_perfectly_meagre h (fun _ ↦ P) (fun _ ↦ hp.preperfect)
  apply not_isMeagre_of_isOpen (isOpen_univ : IsOpen (univ : Set P)) univ_nonempty
  exact (hm 0).mono fun x _ ↦ ht (hs x.property)

/-- For all binary paths together it is the internal test that fails. -/
theorem not_selectsDepartures_univ : ¬ SelectsDepartures univ := by
  have : PerfectSpace Bits := perfectSpace_pi_of_infinite
  intro h
  have he (C : Set Bits) (_ : C.Countable) (hd : Disjoint C univ) :
      ∃ G, IsGδ G ∧ C ⊆ G ∧ Disjoint G (univ : Set Bits) :=
    ⟨∅, isOpen_empty.isGδ, fun _ hx ↦ (disjoint_left.mp hd hx (mem_univ _)).elim,
      empty_disjoint _⟩
  exact univ_nonempty.ne_empty
    (no_perfect_subset (two_of_tests he h) (PerfectSpace.univ_perfect _) Subset.rfl)

end TopologyByExample.Alpha.Branch
