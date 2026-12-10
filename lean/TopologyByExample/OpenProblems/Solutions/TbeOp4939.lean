/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined
import TopologyByExample.Spaces.NovakSquare
import TopologyByExample.Theorems.Compactness
import TopologyByExample.Theorems.CountablyMetacompactDecreasing
import Mathlib.Analysis.Real.Cardinality
import Mathlib.Topology.NoetherianSpace

/-!
# TBE-OP-4939: a countably compact T₁ space whose square fails countable metacompactness

We disprove `FrontierMined.TransferProductCountablyMetacompact`. Adjoin an uncountable cofinite
space to Novák's countably compact space so that each nonempty open set has cofinite trace on
the added points. The result is T₁ (not Hausdorff) and countably compact, hence countably
metacompact. Its square contains Novák's square, which is not countably compact, as a closed
subspace, and every nonempty open set in the square has cofinite trace on the added diagonal;
for such a space countable metacompactness forces countable compactness (via open supersets with
empty intersection of a decreasing sequence of closed sets), a contradiction. The Hausdorff
version of the question is not settled here.

The construction was proposed by OpenAI's Codex; no published source recording this answer was
found. It is not claimed as new.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and revised by Claude (Anthropic's AI
model), working under the direction of Lucas Wiman (lucaswiman); the proof was checked by Claude
agents and by Lean.
-/

public section

open Set Filter Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4939

private abbrev A := _root_.CofiniteTopology ℝ

private def Extension (X : Type) := X ⊕ A

variable {X : Type} [TopologicalSpace X]

private def base : X → Extension X := Sum.inl

private def extra : A → Extension X := Sum.inr

private instance : TopologicalSpace (Extension X) where
  IsOpen U := IsOpen (base ⁻¹' U) ∧ (U.Nonempty → (extra ⁻¹' U)ᶜ.Finite)
  isOpen_univ := ⟨isOpen_univ, by simp⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun ⟨x, hxs, hxt⟩ ↦ ?_⟩
    rw [preimage_inter, compl_inter]
    exact (hs.2 ⟨x, hxs⟩).union (ht.2 ⟨x, hxt⟩)
  isOpen_sUnion T hT := by
    constructor
    · rw [sUnion_eq_biUnion, preimage_iUnion₂]
      exact isOpen_biUnion fun s hs ↦ (hT s hs).1
    · rintro ⟨x, s, hs, hxs⟩
      exact ((hT s hs).2 ⟨x, hxs⟩).subset
        (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hs)))

private theorem continuous_base : Continuous (base (X := X)) :=
  continuous_def.mpr fun _ h ↦ h.1

private theorem continuous_extra : Continuous (extra (X := X)) :=
  continuous_def.mpr fun _ h ↦ _root_.CofiniteTopology.isOpen_iff.mpr
    fun ⟨a, ha⟩ ↦ h.2 ⟨extra a, ha⟩

private theorem closedEmbedding_base : IsClosedEmbedding (base (X := X)) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap continuous_base
    Sum.inl_injective fun s hs ↦ ?_
  rw [← isOpen_compl_iff]
  constructor
  · have hinj : Function.Injective (base (X := X)) := Sum.inl_injective
    rw [preimage_compl, preimage_image_eq _ hinj]
    exact hs.isOpen_compl
  · intro _
    change (Sum.inr ⁻¹' ((Sum.inl : X → X ⊕ A) '' s)ᶜ)ᶜ.Finite
    rw [preimage_compl, compl_compl, preimage_inr_image_inl]
    exact finite_empty

private instance [T1Space X] : T1Space (Extension X) where
  t1 z := by
    rw [← isOpen_compl_iff]
    constructor
    · rw [preimage_compl]
      exact ((subsingleton_singleton (a := z)).preimage Sum.inl_injective).isClosed.isOpen_compl
    · rw [preimage_compl, compl_compl]
      exact fun _ ↦ ((subsingleton_singleton (a := z)).preimage Sum.inr_injective).finite

private instance [CountablyCompactSpace X] : CountablyCompactSpace (Extension X) := by
  have hcover : range (base (X := X)) ∪ range extra = univ := range_inl_union_range_inr
  rw [← isCountablyCompact_univ_iff, ← hcover, ← image_univ, ← image_univ]
  exact (CountablyCompactSpace.isCountablyCompact_univ.image continuous_base).union
    (isCompact_univ.image continuous_extra).isCountablyCompact

private theorem finite_compl_diagonal {U : Set (Extension X × Extension X)}
    (hU : IsOpen U) (hne : U.Nonempty) :
    ((fun a ↦ (extra a, extra a)) ⁻¹' U)ᶜ.Finite := by
  obtain ⟨⟨x, y⟩, hxy⟩ := hne
  obtain ⟨V, W, hV, hW, hx, hy, hVW⟩ := isOpen_prod_iff.mp hU x y hxy
  refine ((hV.2 ⟨x, hx⟩).union (hW.2 ⟨y, hy⟩)).subset ?_
  intro a ha
  simp only [mem_union, mem_compl_iff, mem_preimage] at *
  by_contra! h
  exact ha (hVW ⟨h.1, h.2⟩)

private theorem countablyCompact_of_cofinite_traces {Y : Type} [TopologicalSpace Y]
    [CountablyMetacompactSpace Y] (d : A → Y)
    (hd : ∀ U : Set Y, IsOpen U → U.Nonempty → (d ⁻¹' U)ᶜ.Finite) :
    CountablyCompactSpace Y := by
  refine ⟨IsCountablyCompact.of_seq_clusterPt fun u _ ↦ ?_⟩
  by_contra! h
  let F (n : ℕ) := closure (u '' Ici n)
  have hempty : ⋂ n, F n = ∅ := eq_empty_iff_forall_notMem.mpr fun y hy ↦
    h y (mem_univ y) (mapClusterPt_atTop_iff_forall_mem_closure.mpr (mem_iInter.mp hy))
  have hanti : Antitone F := fun _ _ hij ↦ closure_mono (image_mono (Ici_subset_Ici.mpr hij))
  obtain ⟨G, hGo, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace
    F (fun _ ↦ isClosed_closure) hanti hempty
  have hfin (n : ℕ) : (d ⁻¹' G n)ᶜ.Finite :=
    hd _ (hGo n) ⟨u n, hFG n (subset_closure (mem_image_of_mem _ (self_mem_Ici (a := n))))⟩
  have : Uncountable A := _root_.CofiniteTopology.of.injective.uncountable
  apply not_countable_univ (α := A)
  apply (countable_iUnion (fun n ↦ (hfin n).countable)).mono
  intro a _
  by_contra ha
  have haG : d a ∈ ⋂ n, G n := mem_iInter.mpr fun n ↦
    by_contra fun hn ↦ ha (mem_iUnion.mpr ⟨n, hn⟩)
  exact (hG ▸ haG : d a ∈ (∅ : Set Y))

/-- A countably compact T₁ space can have a square that fails countable metacompactness. -/
theorem exists_t1_counterexample :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T1Space Y ∧ CountablyCompactSpace Y ∧
      ¬ CountablyMetacompactSpace (Y × Y) := by
  let Y := Extension NovakSpace.Carrier
  refine ⟨Y, inferInstance, inferInstance, inferInstance, fun h ↦ ?_⟩
  have : CountablyCompactSpace (Y × Y) :=
    countablyCompact_of_cofinite_traces (fun a ↦ (extra a, extra a))
      fun _ ↦ finite_compl_diagonal
  exact NovakSpace.not_countablyCompactSpace_square
    (closedEmbedding_base.prodMap closedEmbedding_base).countablyCompactSpace

/-- Binary products do not preserve countable metacompactness. -/
theorem disproved : ¬ FrontierMined.TransferProductCountablyMetacompact := by
  obtain ⟨Y, tY, _, hY, hsq⟩ := exists_t1_counterexample
  exact fun h ↦ hsq (h Y Y inferInstance inferInstance)

end TopologyByExample.OpenProblems.Solutions.TbeOp4939
