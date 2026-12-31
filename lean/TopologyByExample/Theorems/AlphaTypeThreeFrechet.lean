/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PointwiseTypeCriteria
public import Mathlib.Topology.Sequences

/-!
# Fréchet selection on compact subspaces at points of countable type

A double sequence with converging row limits admits a compact subspace
containing a subsequence of the row limits and tails of their rows.
Fréchet selection on that compact subspace makes sequential closure
idempotent. The compact test for closedness then gives Fréchet selection
on the ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.Alpha

variable {X : Type*} [TopologicalSpace X]

/-- A compact set and compact pieces eventually inside every neighbourhood
of it have compact union. -/
private theorem compact_pieces {K : Set X} (hk : IsCompact K) {L : ℕ → Set X}
    (hl : ∀ n, IsCompact (L n))
    (ht : ∀ U ∈ 𝓝ˢ K, ∀ᶠ n in atTop, L n ⊆ U) : IsCompact (K ∪ ⋃ n, L n) := by
  classical
  refine isCompact_of_finite_subcover fun U hu hc ↦ ?_
  obtain ⟨F, hf⟩ := hk.elim_finite_subcover U hu (subset_union_left.trans hc)
  let W := ⋃ i ∈ F, U i
  have hw : IsOpen W := isOpen_biUnion fun i _ ↦ hu i
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht W (hw.mem_nhdsSet.mpr hf))
  have he : IsCompact (⋃ n ∈ Iio N, L n) :=
    (finite_Iio N).isCompact_biUnion fun n _ ↦ hl n
  obtain ⟨G, hg⟩ := he.elim_finite_subcover U hu (fun y hy ↦ hc (.inr (by
    obtain ⟨n, -, hyn⟩ := mem_iUnion₂.mp hy
    exact mem_iUnion.mpr ⟨n, hyn⟩)))
  refine ⟨F ∪ G, fun y hy ↦ ?_⟩
  by_cases hym : y ∈ W
  · obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp hym
    exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_left _ hi, hyi⟩
  obtain ⟨n, hyn⟩ := mem_iUnion.mp (hy.resolve_left fun h ↦ hym (hf h))
  have hlt : n < N := lt_of_not_ge fun hle ↦ hym (hn n hle hyn)
  obtain ⟨i, hi, hyi⟩ := mem_iUnion₂.mp (hg (mem_iUnion₂.mpr ⟨n, hlt, hyn⟩))
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_union_right _ hi, hyi⟩

/-- A limit of a sequence from A lies in the closure of its trace on
a compact set inside any prescribed neighbourhood. -/
private theorem compact_row {A : Set X} {x : X} (hx : x ∈ seqClosure A) {U : Set X}
    (hu : U ∈ 𝓝 x) : ∃ L : Set X, IsCompact L ∧ L ⊆ U ∧ x ∈ closure (L ∩ A) := by
  obtain ⟨v, hv, ht⟩ := hx
  obtain ⟨N, hn⟩ := eventually_atTop.mp (ht.eventually hu)
  let w (n : ℕ) := v (n + N)
  have hw : Tendsto w atTop (𝓝 x) := ht.comp (tendsto_add_atTop_nat N)
  refine ⟨_, hw.isCompact_insert_range, insert_subset (mem_of_mem_nhds hu)
    (range_subset_iff.mpr fun n ↦ hn _ (Nat.le_add_left N n)), ?_⟩
  exact isClosed_closure.mem_of_tendsto hw (Eventually.of_forall fun n ↦
    subset_closure ⟨mem_insert_of_mem _ (mem_range_self n), hv _⟩)

/-- Converging row limits and tails of their rows fit into a single compact
subspace after passing to a subsequence of the row limits. -/
theorem seqClosed_seqClosure_of_pointwise_compact (h : PointwiseCountableType X)
    (hc : ∀ K : Set X, IsCompact K → FrechetUrysohnSpace K) (A : Set X) :
    IsSeqClosed (seqClosure A) := by
  intro u x hu ht
  obtain ⟨K, hx, hk, hb⟩ := h x
  obtain ⟨B, ho, hh⟩ := (hasBasis_nhdsSet K).exists_antitone_subbasis
  choose m hm hmu using fun n ↦ ((eventually_ge_atTop n).and
    (ht.eventually ((ho n).1.mem_nhds ((ho n).2 hx)))).exists
  choose L hl hsub hcl using fun n ↦ compact_row (hu (m n)) ((ho n).1.mem_nhds (hmu n))
  let C := K ∪ ⋃ n, L n
  have hC : IsCompact C := by
    refine compact_pieces hk hl fun U hU ↦ ?_
    obtain ⟨N, hn⟩ := hh.mem_iff.mp hU
    exact (eventually_ge_atTop N).mono fun n hle ↦ (hsub n).trans ((hh.antitone hle).trans hn)
  have := hc C hC
  let p : C := ⟨x, .inl hx⟩
  have hp : p ∈ closure ((Subtype.val : C → X) ⁻¹' A) := by
    rw [closure_subtype, Subtype.image_preimage_val]
    have hm' : Tendsto m atTop atTop := tendsto_atTop_mono hm tendsto_id
    refine isClosed_closure.mem_of_tendsto (ht.comp hm') (Eventually.of_forall fun n ↦ ?_)
    exact closure_mono (inter_subset_inter_left _ ((subset_iUnion L n).trans
      (subset_union_right (s := K)))) (hcl n)
  obtain ⟨v, hv, hv'⟩ := mem_closure_iff_seq_limit.mp hp
  exact ⟨fun n ↦ (v n).val, hv, tendsto_subtype_rng.mp hv'⟩

/-- In a k₁-space of pointwise countable type, Fréchet selection on
all compact subspaces gives Fréchet selection on the whole space. -/
theorem frechet_of_pointwise_compact [CompactlyCoherentSpace X] (h : PointwiseCountableType X)
    (hc : ∀ K : Set X, IsCompact K → FrechetUrysohnSpace K) : FrechetUrysohnSpace X := by
  constructor
  intro A
  apply closure_minimal subset_seqClosure
  rw [CompactlyCoherentSpace.isClosed_iff]
  intro K hk
  have := hc K hk
  exact ((seqClosed_seqClosure_of_pointwise_compact h hc A).preimage
    continuous_subtypeVal.seqContinuous).isClosed

end TopologyByExample.Alpha
