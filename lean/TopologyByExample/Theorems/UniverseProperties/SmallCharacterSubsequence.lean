/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
import TopologyByExample.Theorems.PseudoIntersectionCompactness

/-!
# Convergent subsequences below the pseudointersection number

Let `u` be a sequence in a compact Hausdorff space and let `R` be the set of its cluster points. If
some point of `R` has fewer than `𝔭` neighbourhoods which form a basis in the subspace `R`, then a
subsequence of `u` converges to it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology

namespace TopologyByExample

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X]

/-- A cluster point of a sequence in a compact Hausdorff space, at which the subspace of all cluster
points has character less than `𝔭`, is the limit of a subsequence. -/
theorem exists_subseq_tendsto_of_character_lt_pseudoIntersectionNumber {u : ℕ → X}
    (x : {x : X | MapClusterPt x atTop u}) {B : Set (Set {x : X | MapClusterPt x atTop u})}
    (hB : (𝓝 x).HasBasis (· ∈ B) id) (hc : #B < pseudoIntersectionNumber) :
    ∃ f : ℕ → ℕ, StrictMono f ∧ Tendsto (u ∘ f) atTop (𝓝 x.val) := by
  classical
  have hF (b : B) : ∃ F ∈ 𝓝 x.val, IsClosed F ∧ Subtype.val ⁻¹' F ⊆ b.val := by
    obtain ⟨V, hV, hVb⟩ := mem_nhds_subtype _ _ _ |>.mp (hB.mem_of_mem b.property)
    obtain ⟨F, hF, hFc, hFV⟩ := exists_mem_nhds_isClosed_subset hV
    exact ⟨F, hF, hFc, (preimage_mono hFV).trans hVb⟩
  choose F hFn hFc hFb using hF
  have hcard : #(B ⊕ ℕ) < pseudoIntersectionNumber := by
    rw [mk_sum, lift_id, lift_id, mk_nat]
    have h0 : ℵ₀ < pseudoIntersectionNumber :=
      aleph0_lt_aleph_one.trans_le aleph_one_le_pseudoIntersectionNumber
    exact add_lt_of_lt h0.le hc h0
  obtain ⟨s, hs⟩ := exists_eventually_of_lt_pseudoIntersectionNumber (D := ℕ) hcard
    (fun i n ↦ i.elim (fun b ↦ u n ∈ F b) (fun k ↦ k ≤ n)) fun J ↦ by
      have h1 : ∀ᶠ y in 𝓝 x.val, ∀ i ∈ J, i.elim (fun b ↦ y ∈ F b) fun _ ↦ True := by
        refine (Finset.eventually_all J).mpr ?_
        rintro (b | k) -
        · exact hFn b
        · exact Eventually.of_forall fun _ ↦ trivial
      have h2 : ∀ᶠ n in atTop, ∀ i ∈ J, i.elim (fun _ ↦ True) fun k ↦ k ≤ n := by
        refine (Finset.eventually_all J).mpr ?_
        rintro (b | k) -
        · exact Eventually.of_forall fun _ ↦ trivial
        · exact eventually_ge_atTop k
      obtain ⟨n, hn1, hn2⟩ := ((x.property.frequently h1).and_eventually h2).exists
      refine ⟨n, ?_⟩
      rintro (b | k) hi
      · exact hn1 _ hi
      · exact hn2 _ hi
  have hsT : Tendsto s atTop atTop := tendsto_atTop.mpr fun k ↦ hs (.inr k)
  have hlim : Tendsto (u ∘ s) atTop (𝓝 x.val) := by
    refine le_nhds_of_unique_clusterPt fun y hy ↦ ?_
    have hyu : MapClusterPt y atTop u := hy.mono (by rw [← map_map]; exact map_mono hsT)
    by_contra hne
    have hn : ({⟨y, hyu⟩}ᶜ : Set {x : X | MapClusterPt x atTop u}) ∈ 𝓝 x :=
      isOpen_compl_singleton.mem_nhds fun h ↦ hne (congrArg Subtype.val h).symm
    obtain ⟨b, hb, hbn⟩ := hB.mem_iff.mp hn
    refine hbn (hFb ⟨b, hb⟩ (show (⟨y, hyu⟩ : {x : X | MapClusterPt x atTop u}) ∈ _ from ?_)) rfl
    exact (hFc ⟨b, hb⟩).mem_of_mapClusterPt hy (hs (.inl ⟨b, hb⟩))
  obtain ⟨φ, hφ, hφs⟩ := strictMono_subseq_of_tendsto_atTop hsT
  exact ⟨s ∘ φ, hφs, hlim.comp hφ.tendsto_atTop⟩

end TopologyByExample
