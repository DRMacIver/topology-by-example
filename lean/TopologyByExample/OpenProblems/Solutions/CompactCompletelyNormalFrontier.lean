/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.CompactHausdorff
public import TopologyByExample.OpenProblems.FrontierMined.OtherProperties
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Theorems.CompactHausdorffBatch13NSVOCA
public import TopologyByExample.Theorems.SeparationQuotient

/-!
# A Hausdorff reduction for compact completely normal spaces

The subspace of closed points of any compact T₀ space is compact. Any
convergent subsequence of a sequence of closed specializations gives a
convergent subsequence of the original sequence. For completely normal spaces
the closed-point subspace is Hausdorff, so TBE-OP-4870 is equivalent to its
restriction to Hausdorff spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of
Lucas Wiman (lucaswiman). Codex (OpenAI's AI model) added the catalogue equivalence
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Conditional.OtherProperties

open FrontierMined

private theorem completelyNormalSpace_quotient (X : Type*) [TopologicalSpace X]
    [CompletelyNormalSpace X] : CompletelyNormalSpace (SeparationQuotient X) where
  completely_normal := by
    intro s t hs ht
    let q : X → SeparationQuotient X := SeparationQuotient.mk
    have hc (u : Set (SeparationQuotient X)) : closure (q ⁻¹' u) = q ⁻¹' closure u := by
      rw [SeparationQuotient.isInducing_mk.closure_eq_preimage_closure_image,
        image_preimage_eq _ SeparationQuotient.surjective_mk]
    rw [← disjoint_comap_iff SeparationQuotient.surjective_mk,
      SeparationQuotient.comap_mk_nhdsSet, SeparationQuotient.comap_mk_nhdsSet]
    exact completely_normal (by rw [hc]; exact hs.preimage q) (by rw [hc]; exact ht.preimage q)

private theorem seqCompactSpace_of_quotient (X : Type*) [TopologicalSpace X]
    [SeqCompactSpace (SeparationQuotient X)] : SeqCompactSpace X := by
  refine ⟨(SeparationQuotient.isInducing_mk.isSeqCompact_iff).2 ?_⟩
  rw [image_univ, SeparationQuotient.range_mk]
  exact isSeqCompact_univ

private theorem isCompact_closedPoints (X : Type*) [TopologicalSpace X]
    [T0Space X] [CompactSpace X] : IsCompact {x : X | IsClosed ({x} : Set X)} := by
  apply isCompact_iff_finite_subcover.2
  intro ι U hU hcover
  have hcoverUniv : (univ : Set X) ⊆ ⋃ i, U i := by
    intro x _
    by_contra hx
    obtain ⟨y, hy, hclosed⟩ := (isOpen_iUnion hU).isClosed_compl.exists_closed_singleton
      ⟨x, hx⟩
    exact hy (hcover hclosed)
  obtain ⟨I, hI⟩ := isCompact_univ.elim_finite_subcover U hU hcoverUniv
  exact ⟨I, (subset_univ _).trans hI⟩

private theorem seqCompactSpace_of_closedPoints (X : Type*) [TopologicalSpace X]
    [T0Space X] [CompactSpace X]
    [SeqCompactSpace {x : X | IsClosed ({x} : Set X)}] : SeqCompactSpace X := by
  rw [seqCompactSpace_iff]
  intro s _
  have hclosed n := (isClosed_closure (s := ({s n} : Set X))).exists_closed_singleton
    ⟨s n, subset_closure (mem_singleton _)⟩
  choose y hy hcl using hclosed
  let g (n : ℕ) : {x : X | IsClosed ({x} : Set X)} := ⟨y n, hcl n⟩
  obtain ⟨z, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := g) (fun _ ↦ mem_univ _)
  refine ⟨z.val, mem_univ _, φ, hφ, ?_⟩
  have hlim' : Tendsto (y ∘ φ) atTop (𝓝 z.val) :=
    continuous_subtypeVal.continuousAt.tendsto.comp hlim
  refine tendsto_nhds.2 fun U hU hz ↦ ?_
  filter_upwards [hlim'.eventually (hU.mem_nhds hz)] with n hn
  exact (specializes_iff_mem_closure.2 (hy (φ n))).mem_open hU hn

/-- TBE-OP-4870 is equivalent to its restriction to Hausdorff spaces. -/
theorem op4870_iff_hausdorff :
    OtherPropsFrontier17T5AndCompactAndNotSeqCompact ↔
      ∃ (X : Type) (_ : TopologicalSpace X),
        CompletelyNormalSpace X ∧ CompactSpace X ∧ T2Space X ∧ ¬ SeqCompactSpace X := by
  constructor
  · rintro ⟨X, _, _, _, hn⟩
    let Y := SeparationQuotient X
    let Z := {y : Y | IsClosed ({y} : Set Y)}
    let : CompletelyNormalSpace Y := completelyNormalSpace_quotient X
    let : CompactSpace Z := isCompact_iff_compactSpace.mp (isCompact_closedPoints Y)
    let : T1Space Z := ⟨fun z ↦ by
      convert z.property.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ Z)) using 1
      ext w
      simp [Subtype.ext_iff]⟩
    refine ⟨Z, inferInstance, inferInstance, inferInstance, inferInstance, ?_⟩
    exact fun _ ↦ hn (let : SeqCompactSpace Y := seqCompactSpace_of_closedPoints Y
      seqCompactSpace_of_quotient X)
  · rintro ⟨X, _, hN, hC, _, hn⟩
    exact ⟨X, _, hN, hC, hn⟩

/-- The Hausdorff restriction is precisely the compact Hausdorff question 1343. -/
theorem op4870_iff_1343 :
    OtherPropsFrontier17T5AndCompactAndNotSeqCompact ↔ ChZfcBoundary05NotSeqCompactAndT5 := by
  rw [op4870_iff_hausdorff]
  constructor
  · rintro ⟨X, t, hn, hc, ht, hs⟩
    exact ⟨X, t, hc, ht, hs, hn⟩
  · rintro ⟨X, t, hc, ht, hs, hn⟩
    exact ⟨X, t, hn, hc, ht, hs⟩

/-- Fedorchuk's compactum witnesses the Hausdorff formulation under diamond. -/
theorem op1343_of_diamond (h : OrdinalCombinatorics.Diamond) :
    ChZfcBoundary05NotSeqCompactAndT5 :=
  ⟨Fedorchuk.Space h, inferInstance, inferInstance, inferInstance,
    Fedorchuk.not_seqCompactSpace h, inferInstance⟩

/-- TBE-OP-4870 fails under OCA and the Moore–Mrówka property. -/
theorem not_op4870_of_oca_and_mooreMrowka
    (hOCA : SetTheory.OCA)
    (hMM : ∀ (Y : Type) [TopologicalSpace Y],
      CompactSpace Y → T2Space Y → CountablyTightSpace Y → SequentialSpace Y) :
    ¬ OtherPropsFrontier17T5AndCompactAndNotSeqCompact := by
  intro h
  obtain ⟨X, _, _, _, _, hn⟩ := op4870_iff_hausdorff.mp h
  exact hn (CompactHausdorff.compact_t2_completelyNormal_sequentiallyCompact_of_oca_and_mooreMrowka
    hOCA hMM)

end TopologyByExample.OpenProblems.Conditional.OtherProperties
