/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaWeakRankTrace
public import TopologyByExample.Theorems.NetworkHemicompact
public import TopologyByExample.Theorems.CountableCompactSubsets
import all TopologyByExample.Theorems.CoverGames

/-!
# Countability from covering properties and weak bases

The k-Menger property bounds a weak basic set at each point by a
compact set. If the compact traces on a closed subspace are countable,
iterate these choices to get neighbourhoods with countable trace.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.RadialMore.Weak

open CoverGames

variable {X : Type*} [TopologicalSpace X] [Weak X]

omit [TopologicalSpace X] [Weak X] in
/-- Close a point under countable sets of successors. -/
private theorem countable_orbit {D : X → Set X} (hd : ∀ x, (D x).Countable) (x : X) :
    ∃ A : Set X, A.Countable ∧ x ∈ A ∧ ∀ y ∈ A, D y ⊆ A := by
  let B : ℕ → Set X := Nat.rec {x} (fun _ W ↦ ⋃ y ∈ W, D y)
  have hc (n) : (B n).Countable := by
    induction n with
    | zero => exact countable_singleton x
    | succ n ih => exact ih.biUnion fun y _ ↦ hd y
  refine ⟨⋃ n, B n, countable_iUnion hc, mem_iUnion.mpr ⟨0, rfl⟩, fun y hy z hz ↦ ?_⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp hy
  exact mem_iUnion.mpr ⟨n + 1, mem_iUnion₂.mpr ⟨y, hn, hz⟩⟩

/-- In a weakly first countable k-Menger space, countability of compact
traces on a closed set implies countability of that set. -/
theorem countable_of_compact_traces (h : Wins .compact .fin .sequence X)
    {S : Set X} (hs : IsClosed S) (hc : ∀ K : Set X, IsCompact K → (S ∩ K).Countable) :
    S.Countable := by
  obtain ⟨B, _, hm, ho⟩ := Weak.out (X := X)
  have bound (x : X) : ∃ n, ∃ K : Set X, IsCompact K ∧ B x n ⊆ K := by
    apply compact_bound_of_eventually_subset h (isCompact_singleton (x := x))
    intro U hu hx
    obtain ⟨n, hn⟩ := (ho _).mp hu x (hx rfl)
    exact (eventually_ge_atTop n).mono fun m hm' ↦ (hm x hm').trans hn
  choose n K hk hb using bound
  let D (x : X) := S ∩ B x (n x)
  have hd (x : X) : (D x).Countable := (hc _ (hk x)).mono (inter_subset_inter_right _ (hb x))
  choose A ha hx hr using countable_orbit hd
  have hu (x : X) : IsOpen (A x ∪ Sᶜ) := by
    apply (ho _).mpr
    intro y hy
    rcases hy with hy | hy
    · refine ⟨n y, fun z hz ↦ ?_⟩
      by_cases h : z ∈ S
      · exact Or.inl (hr x y hy ⟨h, hz⟩)
      exact Or.inr h
    obtain ⟨m, hm⟩ := (ho _).mp hs.isOpen_compl y hy
    exact ⟨m, hm.trans subset_union_right⟩
  have := menger_lindelof h.point_finite
  obtain ⟨F, hf, hcov⟩ := isLindelof_univ.elim_countable_subcover (fun x ↦ A x ∪ Sᶜ) hu
    fun y _ ↦ mem_iUnion.mpr ⟨y, Or.inl (hx y)⟩
  refine (hf.biUnion fun y _ ↦ ha y).mono fun x hx ↦ ?_
  obtain ⟨y, hy, hx'⟩ := mem_iUnion₂.mp (hcov (mem_univ x))
  exact mem_iUnion₂.mpr ⟨y, hy, hx'.resolve_right fun hn ↦ hn hx⟩

/-- Countable compacta suffice without any separation assumption. -/
theorem countable_of_compact_sets (h : Wins .compact .fin .sequence X)
    (hc : CompactSetsCountable X) : Countable X :=
  countable_univ_iff.mp (countable_of_compact_traces h isClosed_univ
    fun K hk ↦ (hc K hk).mono inter_subset_right)

variable [T1Space X] [FiniteCantorBendixsonRankSpace X]

/-- Apply the compact trace criterion to each layer. -/
theorem countable_of_k_menger (h : Wins .compact .fin .sequence X) : Countable X := by
  apply countable_univ_iff.mp
  refine finite_rank_induction Set.Countable countable_empty ?_
  intro S hs hd
  exact countable_of_compact_traces h hs fun K hk ↦
    countable_trace hs isOpen_univ (compact_below hk (subset_univ _)) (hd.mono inter_subset_left)

/-- Relative compactness on countably many pieces is sufficient as well. -/
theorem countable_of_sigma [SigmaRelative X] : Countable X := by
  obtain ⟨V, he, hv⟩ := SigmaRelative.out (X := X)
  have hw (n : ℕ) : WayBelowOpen (V n) univ := by
    refine ⟨subset_univ _, fun U ho hc ↦ ?_⟩
    rcases U.eq_empty_or_nonempty with rfl | hn
    · exact ⟨∅, Subset.rfl, finite_empty, (subset_univ _).trans hc⟩
    refine hv n U ⟨hn, ho, fun h ↦ (h rfl).elim, ?_⟩
    rintro _ ⟨x, rfl⟩
    obtain ⟨A, ha, hx⟩ := mem_sUnion.mp (hc (mem_univ x))
    exact ⟨A, ha, singleton_subset_iff.mpr hx⟩
  apply countable_univ_iff.mp
  refine finite_rank_induction Set.Countable countable_empty ?_
  intro S hs hd
  have hc := countable_iUnion fun n ↦
    countable_trace hs isOpen_univ (hw n) (hd.mono inter_subset_left)
  rwa [← inter_iUnion, he, inter_univ] at hc

end TopologyByExample.RadialMore.Weak
