/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.GeneralAndOrdered
import TopologyByExample.OpenProblems.Solutions.TbeOp2212.Bernstein
import TopologyByExample.OpenProblems.Solutions.TbeOp2212.Refinement
import Mathlib.Topology.Separation.DisjointCover
import Mathlib.Topology.UrysohnsLemma

/-!
# TBE-OP-2212: covering dimension of compacta cleavable over a dimension class

We prove `proved : ArhangelskiiCompactCleavableOverCoveringDim`: a compact Hausdorff space
cleavable over a Hausdorff space of covering dimension at most `n` has covering dimension at
most `n`. The stronger `coveringDimLe_of_cleavable_over_class` lets the target depend on the
subset being cleaved, which is cleavability over the class of compacta of dimension at most `n`.

Each finite open cover factors through a separable metric space. Cleaving the inverse image
of a subset splitting its nondegenerate continua yields totally disconnected fiber images.
Their clopen refinements combine with a refinement on the target of the cleaving map.

The proof was written by OpenAI's Codex (GPT-6.2 Astra) and checked by Claude agents and by Lean.

This file was written by OpenAI's Codex (GPT-6.2 Astra) and Claude (Anthropic's AI model) working
under the direction of Lucas Wiman (lucaswiman).
-/

public section

open Set Function TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2212

variable {X : Type} [TopologicalSpace X] [CompactSpace X] [T2Space X] {k : ℕ}
  {U : Fin k → Set X}

private theorem encode_cover (hU : ∀ i, IsOpen (U i)) (hc : (⋃ i, U i) = univ) :
    ∃ (p : X → Fin k → ℝ) (Z : Fin k → Set (Fin k → ℝ)), Continuous p ∧
      (∀ i, IsOpen (Z i)) ∧ (∀ x, ∃ i, p x ∈ Z i) ∧ ∀ i, p ⁻¹' Z i ⊆ U i := by
  obtain ⟨W, _, hw, hcov⟩ := TbeOp1242.normal_finite_shrinking' U hU hc
  choose g hg₀ hg₁ _ using fun i ↦ exists_continuous_zero_one_of_isClosed
    (isClosed_closure (s := W i)) (hU i).isClosed_compl
    (disjoint_left.mpr fun _ hx hn ↦ hn (hw i hx))
  refine ⟨fun x i ↦ g i x, fun i ↦ {v | v i < 1}, continuous_pi fun i ↦ (g i).continuous,
    fun i ↦ isOpen_lt (continuous_apply i) continuous_const, fun x ↦ ?_, fun i x hx ↦ ?_⟩
  · obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov ▸ mem_univ x)
    exact ⟨i, (hg₀ i (subset_closure hi)).trans_lt zero_lt_one⟩
  · by_contra hn
    exact (hg₁ i hn).not_lt hx

omit [TopologicalSpace X] [CompactSpace X] [T2Space X] in
private theorem fiber_monochromatic {Y M : Type} (p : X → M) (S : Set M)
    (f : X → Y) (hcleave : f ⁻¹' (f '' (p ⁻¹' S)) = p ⁻¹' S) (y : range f) :
    p '' (rangeFactorization f ⁻¹' {y}) ⊆ S ∨ p '' (rangeFactorization f ⁻¹' {y}) ⊆ Sᶜ := by
  classical
  by_cases h : y.val ∈ f '' (p ⁻¹' S)
  · left
    rintro _ ⟨x, hx, rfl⟩
    change rangeFactorization f x = y at hx
    have he : f x = y.val := congrArg Subtype.val hx
    have hxF : f x ∈ f '' (p ⁻¹' S) := he.symm ▸ h
    exact show x ∈ p ⁻¹' S from hcleave ▸ hxF
  · right
    rintro _ ⟨x, hx, rfl⟩ hp
    exact h ⟨x, hp, congrArg Subtype.val (show rangeFactorization f x = y from hx)⟩

omit [T2Space X] in
private theorem partitions_of_totallyDisconnected_image {Y M : Type} [TopologicalSpace Y]
    [T2Space Y] [MetricSpace M] (p : X → M) (hp : Continuous p)
    (Z : Fin k → Set M) (hZ : ∀ i, IsOpen (Z i)) (hZc : ∀ x, ∃ i, p x ∈ Z i)
    (hZU : ∀ i, p ⁻¹' Z i ⊆ U i) (f : X → Y) (hf : Continuous f) (y : Y)
    (ht : TotallyDisconnectedSpace (p '' (f ⁻¹' {y}))) :
    ∃ (m : ℕ) (C : Fin m → Set X), (∀ j, IsClosed (C j) ∧ ∃ i, C j ⊆ U i) ∧
      Pairwise (Disjoint on C) ∧ f ⁻¹' {y} ⊆ ⋃ j, C j := by
  classical
  let F := f ⁻¹' {y}
  have hF : IsClosed F := isClosed_singleton.preimage hf
  let K := p '' F
  let : CompactSpace K := isCompact_iff_compactSpace.mp (hF.isCompact.image hp)
  let : TotallyDisconnectedSpace K := ht
  let q (x : F) : K := ⟨p x.val, ⟨x.val, x.property, rfl⟩⟩
  have hq : Continuous q := (hp.comp continuous_subtypeVal).subtype_mk _
  let V (i : Fin k) : Set K := Subtype.val ⁻¹' Z i
  have hV i : IsOpen (V i) := (hZ i).preimage continuous_subtypeVal
  have hVc : (⋃ i, V i) = univ := by
    apply eq_univ_of_forall
    rintro ⟨_, x, _, rfl⟩
    exact mem_iUnion.mpr (hZc x)
  obtain ⟨m, W, hW, hWc, hdis⟩ :=
    (IsOpenCover.of_sets hV hVc).exists_finite_nonempty_disjoint_clopen_cover
  let C (j : Fin m) : Set X := Subtype.val '' (q ⁻¹' (W j : Set K))
  refine ⟨m, C, fun j ↦ ⟨hF.isClosedMap_subtypeVal _ ((W j).isClosed.preimage hq), ?_⟩,
    fun i j hij ↦ disjoint_left.mpr ?_, ?_⟩
  · obtain ⟨i, hi⟩ := (hW j).2
    exact ⟨i, fun _ ⟨x, hx, he⟩ ↦ he ▸ hZU i (hi hx)⟩
  · rintro _ ⟨x, hx, rfl⟩ ⟨x', hx', he⟩
    have he' : x' = x := Subtype.ext he
    subst x'
    exact disjoint_left.1 (Clopens.coe_disjoint.mpr (hdis hij)) hx hx'
  · intro x hx
    let z : F := ⟨x, hx⟩
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hWc (mem_univ (q z)))
    exact mem_iUnion.mpr ⟨j, z, hj, rfl⟩

/-- The covering dimension bound holds even when the Hausdorff target of dimension at most
`n` may be chosen separately for every subset of the compact Hausdorff domain. -/
theorem coveringDimLe_of_cleavable_over_class (n : ℕ)
    (h : ∀ A : Set X, ∃ (Y : Type) (_ : TopologicalSpace Y) (_ : T2Space Y) (f : X → Y),
      CoveringDimLe n Y ∧ Continuous f ∧ f ⁻¹' (f '' A) = A) : CoveringDimLe n X := by
  apply TbeOp1242.coveringDimLe_of_finite_refinement
  intro k U hU hc
  obtain ⟨p, Z, hp, hZ, hZc, hZU⟩ := encode_cover hU hc
  obtain ⟨S, hS⟩ := exists_splitting_set (Fin k → ℝ)
  obtain ⟨Y, tY, hY, f, hdim, hf, hcleave⟩ := h (p ⁻¹' S)
  have hR : IsCompact (range f) := isCompact_range hf
  let : CompactSpace (range f) := isCompact_iff_compactSpace.mp hR
  apply refine_of_fiber_partitions hf.rangeFactorization
    (TbeOp1242.coveringDimLe_subspace_of_isClosed hdim hR.isClosed) hU
  intro y
  apply partitions_of_totallyDisconnected_image p hp Z hZ hZc hZU
    (rangeFactorization f) hf.rangeFactorization y
  apply totallyDisconnected_of_splitting _ hS (fiber_monochromatic p S f hcleave y)
  exact (isClosed_singleton.preimage hf.rangeFactorization).isCompact.image hp

/-- A compact Hausdorff space cleavable over a Hausdorff space of dimension at most `n`
has covering dimension at most `n`. -/
theorem proved : GeneralAndOrdered.ArhangelskiiCompactCleavableOverCoveringDim := by
  intro n X Y _ _ _ _ _ hd h
  apply coveringDimLe_of_cleavable_over_class n
  intro A
  obtain ⟨f, hf, he⟩ := h A
  exact ⟨Y, inferInstance, inferInstance, f, hd, hf, he⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp2212
