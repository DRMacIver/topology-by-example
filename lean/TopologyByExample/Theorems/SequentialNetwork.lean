/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.NetworkCoherence
import TopologyByExample.Theorems.LeafBundle027

/-!
# Sequentially open covers and countable networks

Finite intersections of network elements suffice also for sequentially open
sets. On a sequentially compact space this gives the finite subcover
property even for sequentially open covers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SequentialNetwork

variable {X : Type*} [TopologicalSpace X]


section Countable

variable [CountableNetwork X]

/-- A countable network which also refines complements of sequentially closed sets. -/
theorem refinement :
    ∃ B : Set (Set X), B.Countable ∧ ∀ S : Set X, IsSeqClosed S →
      ∀ x ∉ S, ∃ V ∈ B, x ∈ V ∧ V ⊆ Sᶜ := by
  classical
  obtain ⟨N, hc, hn⟩ := CountableNetwork.out (X := X)
  refine ⟨_, (countable_ofPred_finite_subset hc).image sInter, ?_⟩
  intro S hs x hx
  let M := {U ∈ N | x ∈ U}
  obtain ⟨V, hv, hxv, -⟩ := hn x univ isOpen_univ trivial
  obtain ⟨f, he⟩ := (hc.mono (show M ⊆ N from fun _ h ↦ h.1)).exists_eq_range
    ⟨V, hv, hxv⟩
  have hf : ∀ n, f n ∈ M := fun n ↦ he.symm ▸ mem_range_self n
  let F (n : ℕ) := f '' Iic n
  have hF (n : ℕ) : ⋂₀ F n ∈ sInter '' {a | a.Finite ∧ a ⊆ N} :=
    mem_image_of_mem _ ⟨(finite_Iic n).image _, by rintro _ ⟨i, -, rfl⟩; exact (hf i).1⟩
  have hm (n : ℕ) : x ∈ ⋂₀ F n := by
    apply mem_sInter.mpr
    rintro _ ⟨i, -, rfl⟩
    exact (hf i).2
  by_contra! h
  choose u hu hu' using fun n ↦ not_subset.mp (h _ (hF n) (hm n))
  refine hx (hs (fun n ↦ notMem_compl_iff.mp (hu' n)) (tendsto_nhds.mpr ?_))
  intro U ho hxU
  obtain ⟨W, hw, hxw, hwu⟩ := hn x U ho hxU
  obtain ⟨m, rfl⟩ := show W ∈ range f from he ▸ (show W ∈ M from ⟨hw, hxw⟩)
  exact (eventually_ge_atTop m).mono fun n hmn ↦ hwu (mem_sInter.mp (hu n) _ ⟨m, hmn, rfl⟩)

/-- Sequentially closed sets with the finite intersection property have
a common point, provided the space is sequentially compact. -/
theorem intersection [SeqCompactSpace X] {ι : Type*} [Nonempty ι] {F : ι → Set X}
    (hf : ∀ i, IsSeqClosed (F i))
    (h : ∀ s : Finset ι, ∃ x, ∀ i ∈ s, x ∈ F i) : ∃ x, ∀ i, x ∈ F i := by
  classical
  obtain ⟨N, hn, he⟩ := refinement (X := X)
  let B := {U ∈ N | ∃ i, U ⊆ (F i)ᶜ}
  choose k hk using fun b : B ↦ b.property.2
  have : Countable B := (hn.mono (show B ⊆ N from fun _ h ↦ h.1)).to_subtype
  obtain ⟨e, hes⟩ := countable_iff_exists_subset_range.mp (countable_range k)
  choose u hu using fun n ↦ h ((Finset.range (n+1)).image e)
  obtain ⟨x, φ, hφ, ht⟩ := SeqCompactSpace.tendsto_subseq u
  refine ⟨x, fun i ↦ ?_⟩
  by_contra hi
  obtain ⟨U, hU, hx, hsub⟩ := he _ (hf i) _ hi
  let b : B := ⟨U, hU, i, hsub⟩
  obtain ⟨m, hm⟩ := hes (mem_range_self b)
  refine hk b hx (hf _ (x := (u ∘ φ) ∘ fun n ↦ n + m) ?_
    (ht.comp (tendsto_add_atTop_nat m)))
  intro n
  refine hu _ _ (Finset.mem_image.mpr ⟨m, Finset.mem_range.mpr ?_, hm⟩)
  exact Nat.lt_succ_of_le ((Nat.le_add_left _ _).trans (hφ.id_le _))

end Countable

/-- On compact subspaces a countable network gives sequential compactness. -/
private theorem compactSeq (h : ∀ K : Set X, IsCompact K → CountableNetwork K)
    {K : Set X} (hk : IsCompact K) : IsSeqCompact K := by
  have := h K hk
  have := isCompact_iff_compactSpace.mp hk
  have := CountableNetwork.hereditarilyLindelof (X := K)
  exact isSeqCompact_iff_seqCompactSpace.mpr SequenceLimits.compactHL

/-- It suffices that every compact subspace has a countable network.
The compact sets are then sequentially closed by uniqueness of limits. -/
theorem filtered [UniqueSequentialLimitsSpace X]
    (h : ∀ K : Set X, IsCompact K → CountableNetwork K) : WellFilteredSpace X := by
  classical
  refine ⟨fun 𝒦 hn hd hk U ho hs ↦ ?_⟩
  by_contra! he
  obtain ⟨K, hK⟩ := hn
  let C := K ∩ Uᶜ
  have hc : IsCompact C := (hk K hK).1.inter_right ho.isClosed_compl
  have := h C hc
  have := isSeqCompact_iff_seqCompactSpace.mp (compactSeq h hc)
  have : Nonempty 𝒦 := ⟨⟨K, hK⟩⟩
  let F (k : 𝒦) := (Subtype.val : C → X) ⁻¹' k.val
  have hF (k : 𝒦) : IsSeqClosed (F k) := by
    suffices a : IsSeqClosed k.val from a.preimage continuous_subtypeVal.seqContinuous
    intro u x hu hx
    obtain ⟨y, hy, φ, hφ, ht⟩ := compactSeq h (hk _ k.property).1 hu
    exact UniqueSequentialLimitsSpace.eq_of_tendsto ht (hx.comp hφ.tendsto_atTop) ▸ hy
  have hfin (s : Finset 𝒦) : ∃ x, ∀ k ∈ s, x ∈ F k := by
    obtain ⟨i, hi⟩ := hd.directed_val.finset_le (insert ⟨K, hK⟩ s)
    obtain ⟨x, hx, hxu⟩ := not_subset.mp (he i.val i.property)
    exact ⟨⟨x, hi _ (Finset.mem_insert_self _ _) hx, hxu⟩,
      fun k hks ↦ hi _ (Finset.mem_insert_of_mem hks) hx⟩
  obtain ⟨x, hx⟩ := intersection hF hfin
  exact x.property.2 (hs (mem_sInter.mpr fun k hks ↦ hx ⟨k, hks⟩))

/-- Restrict a σ-locally finite network to compact sets. -/
theorem filtered_network [SigmaLocallyFiniteNetwork X] [UniqueSequentialLimitsSpace X] :
    WellFilteredSpace X := by
  apply filtered
  intro K hk
  have := isCompact_iff_compactSpace.mp hk
  have : SigmaLocallyFiniteNetwork K :=
    SigmaLocallyFiniteNetwork.of_isInducing (IsInducing.subtypeVal (t := K))
  exact SigmaLocallyFiniteNetwork.countable_of_lindelof

end TopologyByExample.SequentialNetwork
