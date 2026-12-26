/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCompactness.Hulls
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import all TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA

/-!
# Cluster sets of subsequences in countably compact spaces

The indices of a sequence need only be distinct. An infinite set of indices has a
cluster point by countable compactness. Consequently, if an open set contains every
cluster point, it contains all but finitely many terms.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CompactHausdorff.FreeTower

variable {X : Type*} [TopologicalSpace X] (d : ℕ → X)

/-- A cluster point sees infinitely many indices from the specified set in each neighborhood. -/
def clusterSet (S : Set ℕ) : Set X :=
  {y | ∀ U : Set X, IsOpen U → y ∈ U → {i ∈ S | d i ∈ U}.Infinite}

/-- Enlarging the index set preserves its cluster points. -/
theorem clusterSet_mono : Monotone (clusterSet d) :=
  fun _ _ h ↦ accSet_mono d h

/-- Cluster sets distribute over binary unions. -/
theorem clusterSet_union (S T : Set ℕ) :
    clusterSet d (S ∪ T) = clusterSet d S ∪ clusterSet d T :=
  accSet_union d S T

/-- Cluster sets distribute over finite unions. -/
theorem clusterSet_biUnion (s : Finset ℕ) (S : ℕ → Set ℕ) :
    clusterSet d (⋃ i ∈ s, S i) = ⋃ i ∈ s, clusterSet d (S i) :=
  accSet_biUnion_finset d s S

/-- Finite modifications do not create cluster points. -/
theorem clusterSet_mono_mod {S T : Set ℕ} (h : (S \ T).Finite) :
    clusterSet d S ⊆ clusterSet d T := by
  change accSet d S ⊆ accSet d T
  rw [← accSet_sdiff_finite d S (S \ T) h]
  exact accSet_mono d (fun i hi ↦ by
    by_contra hn
    exact hi.2 ⟨hi.1, hn⟩)

/-- Every cluster point belongs to the closure of the corresponding sequence terms. -/
theorem clusterSet_subset (S : Set ℕ) : clusterSet d S ⊆ closure (d '' S) :=
  accSet_subset_closure d S

/-- Nonempty cluster set on every infinite index set. -/
theorem clusterSet_nonempty [CountablyCompactSpace X] {S : Set ℕ} (hs : S.Infinite) :
    (clusterSet d S).Nonempty := by
  let f := hs.natEmbedding
  obtain ⟨y, -, hy⟩ := CountablyCompactSpace.isCountablyCompact_univ.seq_clusterPt
    (fun n ↦ d (f n)) (Eventually.of_forall fun _ ↦ mem_univ _)
  refine ⟨y, fun U ho hu hf ↦ ?_⟩
  have h := (hf.preimage (Subtype.val_injective.comp f.injective).injOn).bddAbove
  obtain ⟨k, hk⟩ := h
  obtain ⟨n, hnU, hkn⟩ := ((mapClusterPt_iff_frequently.mp hy U
    (ho.mem_nhds hu)).and_eventually (eventually_gt_atTop k)).exists
  exact hkn.not_ge (hk ⟨(f n).property, hnU⟩)

/-- Only finitely many terms can miss an open set containing the cluster set. -/
theorem finite_outside [CountablyCompactSpace X] {S : Set ℕ} {U : Set X} (ho : IsOpen U)
    (h : clusterSet d S ⊆ U) : {i ∈ S | d i ∉ U}.Finite := by
  by_contra hinf
  obtain ⟨y, hy⟩ := clusterSet_nonempty d (show {i ∈ S | d i ∉ U}.Infinite from hinf)
  obtain ⟨i, hi, hiU⟩ := (hy _ ho (h (clusterSet_mono d (sep_subset S _) hy))).nonempty
  exact hi.2 hiU

/-- If the cluster set of a subsequence is a singleton, the subsequence tends there. -/
theorem tendsto_of_clusterSet [CountablyCompactSpace X] {j : ℕ → ℕ}
    (hj : Function.Injective j) {x : X} (hc : clusterSet d (range j) ⊆ {x}) :
    Tendsto (d ∘ j) atTop (𝓝 x) := by
  refine tendsto_nhds.mpr fun U ho hx ↦ ?_
  have h := (finite_outside d ho (hc.trans (singleton_subset_iff.mpr hx))).preimage hj.injOn
  obtain ⟨k, hk⟩ := h.bddAbove
  filter_upwards [eventually_gt_atTop k] with n hn
  exact Classical.byContradiction fun h ↦ hn.not_ge (hk ⟨mem_range_self n, h⟩)

end TopologyByExample.CompactHausdorff.FreeTower
