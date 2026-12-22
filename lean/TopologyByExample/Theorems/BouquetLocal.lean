/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BouquetSequences
import TopologyByExample.Theorems.ClosedCoverTransfers
import TopologyByExample.Theorems.ExtensionTransfers
import TopologyByExample.Theorems.FactorTransfers
import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
import TopologyByExample.Theorems.LocalOrder

/-!
# Local tests for sequences in Knaster–Kuratowski bouquets

The closed base reflects sequential properties. Conversely, compact neighbourhoods
in the index space let us use the sequential compactness argument locally.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.KnasterDowkerBouquet

variable {D : Type*} [TopologicalSpace D]

/-- The base inherits first countability. -/
theorem first_base [FirstCountableTopology (KnasterDowkerBouquet D)] :
    FirstCountableTopology D := isClosedEmbedding_base.isInducing.firstCountableTopology

/-- The base inherits the Fréchet–Urysohn property. -/
theorem frechet_base [FrechetUrysohnSpace (KnasterDowkerBouquet D)] :
    FrechetUrysohnSpace D := isClosedEmbedding_base.isInducing.frechetUrysohnSpace

/-- The base inherits sequentiality since it is closed. -/
theorem sequential_base [SequentialSpace (KnasterDowkerBouquet D)] :
    SequentialSpace D := PointExtension.sequential_closed isClosedEmbedding_base

private def incl (K : Set D) : KnasterDowkerBouquet K → KnasterDowkerBouquet D
  | apex => apex
  | base d => base d.val
  | petal d z => petal d.val z

private lemma continuous_incl (K : Set D) : Continuous (incl K) := by
  apply continuous_def.mpr
  intro U ho
  refine ⟨fun ha ↦ ?_, fun d hd ↦ ?_, fun d ↦ ho.2.2 d.val⟩
  · obtain ⟨r, hr, h⟩ := ho.1 ha
    exact ⟨r, hr, fun d ↦ h d.val⟩
  · obtain ⟨V, hv, hm, r, hr, hb, hp⟩ := ho.2.1 d.val hd
    exact ⟨Subtype.val ⁻¹' V, hv.preimage continuous_subtypeVal, hm, r, hr,
      fun e ↦ hb e.val, fun e ↦ hp e.val⟩

variable [WeaklyLocallyCompactSpace D] [T2Space D]

omit [T2Space D] in
private theorem local_test {S T : Set (KnasterDowkerBouquet D)} (hst : seqClosure S ⊆ T)
    (h : ∀ K : Set D, IsCompact K → closure (incl K ⁻¹' S) ⊆ incl K ⁻¹' T) : closure S ⊆ T := by
  classical
  intro x hx
  cases x with
  | apex =>
    let r (n : ℕ) : ℝ := 1 / (n + 1 : ℝ)
    have hr (n) : 0 < r n := by unfold r; positivity
    have ht : Tendsto r atTop (𝓝 0) := tendsto_one_div_add_atTop_nhds_zero_nat
    choose y hy hy' using fun n ↦
      mem_closure_iff.mp hx _ (isOpen_apexBall (hr n)) trivial
    refine hst ⟨y, hy', tendsto_nhds.mpr ?_⟩
    intro U ho hu
    obtain ⟨a, ha, hb⟩ := (isOpen_iff.mp ho).1 hu
    filter_upwards [ht.eventually_lt_const ha] with n hn
    have hm := hy n
    change y n ∈ U
    generalize y n = w at hm ⊢
    cases w with
    | apex => exact hu
    | base d => exact False.elim hm
    | petal d z => exact hb d z (lt_trans hm hn)
  | base d =>
    obtain ⟨K, hk, hkd⟩ := exists_compact_mem_nhds d
    let b : K := ⟨d, mem_of_mem_nhds hkd⟩
    apply h K hk (a := base b)
    apply mem_closure_iff.mpr
    intro U ho hu
    obtain ⟨V, hv, hdv, r, hr, hb, hp⟩ := ho.2.1 b hu
    obtain ⟨W, hw, he⟩ := IsInducing.subtypeVal.isOpen_iff.mp hv
    subst V
    have hd : d ∈ W ∩ interior K := ⟨hdv, mem_interior_iff_mem_nhds.mpr hkd⟩
    obtain ⟨z, hz, hs⟩ := mem_closure_iff.mp hx _
      (isOpen_baseNbhd (hw.inter isOpen_interior) hr) hd
    cases z with
    | apex => exact False.elim hz
    | base e =>
      have hm : e ∈ W ∩ interior K := hz
      exact ⟨base ⟨e, interior_subset hm.2⟩, hb _ hm.1, hs⟩
    | petal e t =>
      have hm : e ∈ W ∩ interior K := hz.1
      exact ⟨petal ⟨e, interior_subset hm.2⟩ t, hp _ hm.1 _ hz.2, hs⟩
  | petal d z =>
    have hz : z ∈ closure (petal d ⁻¹' S) := by
      apply mem_closure_iff.mpr
      intro V hv hm
      obtain ⟨_, ⟨w, hw, rfl⟩, hs⟩ := mem_closure_iff.mp hx _
        ((isOpenEmbedding_petal d).isOpenMap _ hv) (mem_image_of_mem _ hm)
      exact ⟨w, hw, hs⟩
    obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hz
    exact hst ⟨petal d ∘ f, hf, (continuous_petal d).continuousAt.tendsto.comp ht⟩

/-- Local compactness suffices for Fréchet–Urysohn transfer. -/
theorem frechet_local [FrechetUrysohnSpace D] :
    FrechetUrysohnSpace (KnasterDowkerBouquet D) := by
  constructor
  intro S
  refine local_test Subset.rfl ?_
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SeqCompactSpace K := CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  have : FrechetUrysohnSpace (KnasterDowkerBouquet K) := frechet
  intro x hx
  obtain ⟨f, hf, ht⟩ := FrechetUrysohnSpace.closure_subset_seqClosure _ hx
  exact ⟨incl K ∘ f, hf, (continuous_incl K).continuousAt.tendsto.comp ht⟩

/-- Local compactness suffices for sequential transfer. -/
theorem sequential_local [SequentialSpace D] : SequentialSpace (KnasterDowkerBouquet D) := by
  constructor
  intro S hs
  apply isClosed_of_closure_subset
  refine local_test (S := S) (by rintro x ⟨f, hf, ht⟩; exact hs hf ht) ?_
  intro K hk
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk
  have : SequentialSpace K :=
    PointExtension.sequential_closed hk.isClosed.isClosedEmbedding_subtypeVal
  have : SeqCompactSpace K := CompactHausdorff.seqCompactSpace_of_compactSpace_t2_sequentialSpace
  have : SequentialSpace (KnasterDowkerBouquet K) := sequential
  suffices IsSeqClosed (incl K ⁻¹' S) from this.isClosed.closure_subset
  intro f x hf ht
  exact hs (x := incl K ∘ f) hf ((continuous_incl K).continuousAt.tendsto.comp ht)

end TopologyByExample.KnasterDowkerBouquet
