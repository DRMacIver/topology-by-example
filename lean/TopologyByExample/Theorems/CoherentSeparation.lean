/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SparseTwin047
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Hausdorff separation in countable semiregular coherent spaces

If two points have no disjoint neighbourhoods, intersections of neighbourhoods
of the two points form a filter base. Using regular open sets we choose terms
of a sequence following this base while ensuring each term has a neighbourhood
missing a tail. Coherence then contradicts local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableCoherentCore

variable {X : Type*} [TopologicalSpace X] [T1Space X] [Countable X]

private theorem cluster_in_range [CoherentSpace X] (s : ℕ → X)
    (K : ℕ → Set X) (hc : ∀ i, IsCompact (K i)) (he : ∀ i, ∀ᶠ n in atTop, s n ∈ K i)
    (hn : ∀ x, ∃ i, x ∉ K i) : ∃ j, MapClusterPt (s j) atTop s := by
  obtain ⟨φ, hφ, ht⟩ := exists_subsequence_converging_at_cluster_points s
  let t := s ∘ φ
  have hev (i : ℕ) : ∀ᶠ n in atTop, t n ∈ K i := hφ.eventually (he i)
  obtain ⟨z, _, hz⟩ := (hc 0).exists_mapClusterPt_of_frequently (hev 0).frequently
  obtain ⟨i, hi⟩ := hn z
  have sat (A : Set X) : IsSaturated A :=
    isSaturated_iff_forall_specLE.mpr fun a ha b hab ↦ by
      have : a = b := by simpa [SpecLE] using hab
      exact this ▸ ha
  have hK := CoherentSpace.isCompact_inter _ _ (hc i) (sat _)
    (ht _ hz).isCompact_insert_range (sat _)
  obtain ⟨w, hw, hw'⟩ := hK.exists_mapClusterPt_of_frequently
    ((hev i).mono fun n h ↦ ⟨h, Or.inr (mem_range_self n)⟩).frequently
  rcases hw.2 with rfl | ⟨n, rfl⟩
  · exact (hi hw.1).elim
  refine ⟨φ n, mapClusterPt_iff_frequently.mpr fun U hu ↦ ?_⟩
  exact hφ.frequently (mapClusterPt_iff_frequently.mp hw' U hu)

variable [LocallyCompactSpace X] [SemiregularSpace X]

omit [Countable X] in
private theorem shrink {a z : X} (h : a ≠ z) :
    ∃ U K : Set X, IsRegularOpen U ∧ a ∈ U ∧ U ⊆ K ∧ IsCompact K ∧ z ∉ K := by
  obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds a {z}ᶜ
    (isOpen_compl_singleton.mem_nhds h)
  obtain ⟨U, hr, ha, hu⟩ := (semiregularSpace_iff_isRegularOpen.mp
    (inferInstance : SemiregularSpace X)).exists_subset_of_mem_open
    (mem_interior_iff_mem_nhds.mpr hk) isOpen_interior
  exact ⟨U, K, hr, ha, hu.trans interior_subset, hc, fun hz ↦ hs hz rfl⟩

/-- Countable semiregular coherent locally compact T₁ spaces are Hausdorff. -/
theorem t2Space_of_semiregular [CoherentSpace X] : T2Space X := by
  constructor
  intro x y hxy
  by_contra h
  have : Nonempty X := ⟨x⟩
  obtain ⟨e, he⟩ := exists_surjective_nat X
  have aux (n : ℕ) : ∃ U V K : Set X, IsOpen U ∧ IsOpen V ∧ x ∈ U ∧ y ∈ V ∧
      IsRegularOpen (U ∩ V) ∧ U ∩ V ⊆ K ∧ IsCompact K ∧ e n ∉ K := by
    by_cases hn : x = e n
    · obtain ⟨V, K, hr, hy, hs, hc, hm⟩ := shrink (show y ≠ e n from hn ▸ hxy.symm)
      exact ⟨univ, V, K, isOpen_univ, hr.isOpen, trivial, hy, by simpa, by simpa, hc, hm⟩
    obtain ⟨U, K, hr, hx, hs, hc, hm⟩ := shrink hn
    exact ⟨U, univ, K, hr.isOpen, isOpen_univ, hx, trivial, by simpa, by simpa, hc, hm⟩
  choose U V K hu hv hx hy hr hs hc hn using aux
  have step (n : ℕ) : ∃ z, (∀ i ≤ n, z ∈ U i ∩ V i) ∧ ∃ j, z ∉ closure (U j ∩ V j) := by
    let A := ⋂ i ∈ Finset.range (n+1), U i
    let B := ⋂ i ∈ Finset.range (n+1), V i
    have ha : IsOpen A := isOpen_biInter_finset fun i _ ↦ hu i
    have hb : IsOpen B := isOpen_biInter_finset fun i _ ↦ hv i
    have hab : (A ∩ B).Nonempty := by
      by_contra hm
      exact h ⟨A, B, ha, hb, mem_iInter₂.mpr fun i _ ↦ hx i, mem_iInter₂.mpr fun i _ ↦ hy i,
        disjoint_left.mpr fun z hz hz' ↦ hm ⟨z, hz, hz'⟩⟩
    obtain ⟨a, ham⟩ := hab
    obtain ⟨j, rfl⟩ := he a
    have hns : ¬ A ∩ B ⊆ closure (U j ∩ V j) := by
      intro hsub
      apply hn j
      apply hs
      rw [← isRegularOpen_iff.mp (hr j)]
      exact interior_maximal hsub (ha.inter hb) ham
    obtain ⟨z, ⟨hz, hz'⟩, hj⟩ := not_subset.mp hns
    exact ⟨z, fun i hi ↦ ⟨mem_iInter₂.mp hz i (Finset.mem_range.mpr (by omega)),
      mem_iInter₂.mp hz' i (Finset.mem_range.mpr (by omega))⟩, j, hj⟩
  choose s hm miss using step
  have hev (i : ℕ) : ∀ᶠ n in atTop, s n ∈ U i ∩ V i :=
    (eventually_ge_atTop i).mono fun n h ↦ hm n i h
  obtain ⟨m, hm⟩ := cluster_in_range s K hc (fun i ↦ (hev i).mono fun _ h ↦ hs i h)
    (by intro z; obtain ⟨j, rfl⟩ := he z; exact ⟨j, hn j⟩)
  obtain ⟨j, hj⟩ := miss m
  obtain ⟨n, h₁, h₂⟩ := ((mapClusterPt_iff_frequently.mp hm _
    (isClosed_closure.isOpen_compl.mem_nhds hj)).and_eventually (hev j)).exists
  exact h₁ (subset_closure h₂)

end TopologyByExample.CountableCoherentCore
