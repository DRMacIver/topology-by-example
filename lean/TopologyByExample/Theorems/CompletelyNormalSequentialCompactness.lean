/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.PFAConsequences
public import TopologyByExample.Operators.KolmogorovQuotient
public import TopologyByExample.Theorems.CompactSequenceClosure
public import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact

/-!
# Sequential compactness of completely normal compact spaces

In a compact `T₀` space every point specializes to a closed point. A subsequence of closed
specializations converging to a closed point gives a convergent subsequence of the original
sequence, so sequential compactness only has to be tested on the closed points. For a completely
normal space these form a compact Hausdorff space, and the theorem for completely normal compacta
under `PFA` and `𝔱 = 𝔠` extends to all completely normal compact spaces, with no separation
axiom. Compact subsets of completely normal sequentially discrete spaces are then finite.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample

/-- The closed points of a compact `T₀` space form a compact set. -/
theorem isCompact_closedPoints (X : Type*) [TopologicalSpace X] [T0Space X] [CompactSpace X] :
    IsCompact {x : X | IsClosed ({x} : Set X)} := by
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

/-- A compact `T₀` space is sequentially compact if its subspace of closed points is. -/
theorem seqCompactSpace_of_closedPoints (X : Type*) [TopologicalSpace X]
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

universe u

/-- For compact completely normal spaces, sequential compactness reduces to the
Hausdorff case by considering the closed points of the Kolmogorov quotient. -/
theorem seqCompactSpace_of_completelyNormal_t2 {X : Type u} [TopologicalSpace X]
    [CompletelyNormalSpace X] [CompactSpace X]
    (h : ∀ (Z : Type u) [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]
      [CompletelyNormalSpace Z], SeqCompactSpace Z) : SeqCompactSpace X := by
  let Y := SeparationQuotient X
  let Z := {y : Y | IsClosed ({y} : Set Y)}
  have : CompletelyNormalSpace Y := KolmogorovQuotient.completelyNormalSpace_iff.mpr ‹_›
  have : CompactSpace Z := isCompact_iff_compactSpace.mp (isCompact_closedPoints Y)
  have : T1Space Z := ⟨fun z ↦ by
    convert z.property.preimage (continuous_subtypeVal (p := fun y ↦ y ∈ Z)) using 1
    ext w
    simp [Subtype.ext_iff]⟩
  have : CompletelyNormalSpace Z := IsEmbedding.subtypeVal.isInducing.completelyNormalSpace
  have : SeqCompactSpace Z := h Z
  exact KolmogorovQuotient.seqCompactSpace_iff.mp (seqCompactSpace_of_closedPoints Y)

/-- Under `PFA` and `𝔱 = 𝔠`, every completely normal compact space is sequentially compact. -/
theorem seqCompactSpace_of_pfa_tower_completelyNormal {X : Type*} [TopologicalSpace X]
    [CompletelyNormalSpace X] [CompactSpace X] (hp : SetTheory.PFA)
    (ht : towerNumber = continuum) : SeqCompactSpace X :=
  seqCompactSpace_of_completelyNormal_t2 fun _ _ _ _ _ ↦
    CompactHausdorff.seqCompact_of_pfa_tower_coloring hp ht (SetTheory.ocaAleph1_of_pfa hp)

/-- Under `PFA` and `𝔱 = 𝔠`, compact subsets of a completely normal sequentially discrete space
are finite. -/
theorem anticompactSpace_of_pfa_tower_completelyNormal {X : Type*} [TopologicalSpace X]
    [CompletelyNormalSpace X] [SequentiallyDiscreteSpace X] (hp : SetTheory.PFA)
    (ht : towerNumber = continuum) : AnticompactSpace X := by
  refine ⟨fun K hK ↦ ?_⟩
  have := isCompact_iff_compactSpace.mp hK
  have := SequentiallyDiscreteSpace.subtype K
  have : CompletelyNormalSpace K := IsEmbedding.subtypeVal.isInducing.completelyNormalSpace
  have : SeqCompactSpace K := seqCompactSpace_of_pfa_tower_completelyNormal hp ht
  exact Set.finite_coe_iff.mp SequentiallyDiscreteSpace.finite

end TopologyByExample
