/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BoxRealClosedMap
public import TopologyByExample.Spaces.BoxRealNablaCH
public import TopologyByExample.Theorems.CountableShrinkingRefinement

/-!
# Paracompactness of the real box product under CH

The closed quotient map has Lindelof fibres. Countable subcovers of these fibres
give an open cover of the quotient. Its disjoint clopen refinement separates
the countable shrinking constructions into disjoint pieces.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology TopologicalSpace
namespace TopologyByExample.BoxRealPower

/-- Under CH the countable box product of real lines is paracompact. -/
theorem paracompact_of_ch (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ParacompactSpace Space := by
  classical
  let : CompletelyRegularSpace Space := completelyRegular
  constructor
  intro ι U hU hcover
  have hshrink : ∀ x : Space, ∃ A : Set Space, IsOpen A ∧ x ∈ A ∧
      ∃ i, closure A ⊆ U i := by
    intro x
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover.symm ▸ mem_univ x)
    obtain ⟨K, hK, hKc, hKU⟩ := exists_mem_nhds_isClosed_subset ((hU i).mem_nhds hi)
    exact ⟨interior K, isOpen_interior, mem_interior_iff_mem_nhds.mpr hK, i,
      (closure_minimal interior_subset hKc).trans hKU⟩
  choose A hA hxA idx hAU using hshrink
  have hAcov : ⋃ x, A x = univ := iUnion_eq_univ_iff.mpr fun x ↦ ⟨x, hxA x⟩
  have hseq : ∀ q : Nabla, ∃ e : ℕ → Space, toNabla ⁻¹' {q} ⊆ ⋃ n, A (e n) := by
    intro q
    obtain ⟨S, hSc, hS⟩ := (isLindelof_fibre_toNabla q).elim_countable_subcover A hA
      (hAcov.symm ▸ subset_univ _)
    have hne : S.Nonempty := by
      obtain ⟨x, hx⟩ := isQuotientMap_toNabla.surjective q
      obtain ⟨y, hy⟩ := mem_iUnion.mp (hS hx)
      obtain ⟨hyS, _⟩ := mem_iUnion.mp hy
      exact ⟨y, hyS⟩
    obtain ⟨e, he⟩ := hSc.exists_eq_range hne
    refine ⟨e, ?_⟩
    intro x hx
    obtain ⟨y, hy⟩ := mem_iUnion.mp (hS hx)
    obtain ⟨hyS, hxy⟩ := mem_iUnion.mp hy
    obtain ⟨n, rfl⟩ := he ▸ hyS
    exact mem_iUnion.mpr ⟨n, hxy⟩
  choose e he using hseq
  let H : Nabla → Set Nabla := fun q ↦ kernImage toNabla (⋃ n, A (e q n))
  have hH : ∀ q, IsOpen (H q) := fun q ↦
    isClosedMap_iff_kernImage.mp isClosedMap_toNabla (isOpen_iUnion fun n ↦ hA (e q n))
  have hqH : ∀ q, q ∈ H q := by
    intro q x hx
    exact he q hx
  obtain ⟨P, hP, hPcov, hPd, hPH⟩ := nabla_disjoint_clopen_refinement hCH H hH
    (iUnion_eq_univ_iff.mpr fun q ↦ ⟨q, hqH q⟩)
  choose q hq using hPH
  let C : OmegaOne → Set Space := fun a ↦ toNabla ⁻¹' P a
  have hC : ∀ a, IsClopen (C a) := fun a ↦
    (hP a).preimage isQuotientMap_toNabla.continuous
  have hCcov : ⋃ a, C a = univ := by
    simp only [C, ← preimage_iUnion, hPcov, preimage_univ]
  have hCd : Pairwise fun a b ↦ Disjoint (C a) (C b) := by
    intro a b hab
    exact (hPd hab).preimage toNabla
  have hlocal : ∀ a, ∃ V : ℕ → Set Space, (∀ n, IsOpen (V n)) ∧
      (⋃ n, V n = C a) ∧ LocallyFinite V ∧
      ∀ n, V n ⊆ C a ∩ U (idx (e (q a) n)) := by
    intro a
    apply clopen_countable_shrinking_refinement (hC a)
      (fun n ↦ A (e (q a) n)) (fun n ↦ U (idx (e (q a) n)))
      (fun n ↦ hA _) (fun n ↦ hU _) (fun n ↦ hAU _)
    intro x hx
    exact hq a hx rfl
  choose V hV hVcov hVlf hVU using hlocal
  refine ⟨OmegaOne × ℕ, fun p ↦ V p.1 p.2, fun p ↦ hV p.1 p.2, ?_,
    locallyFinite_of_disjoint_pieces C (fun a ↦ (hC a).isOpen) hCcov hCd V hVlf
      (fun a n ↦ (hVU a n).trans inter_subset_left), fun p ↦
        ⟨idx (e (q p.1) p.2), (hVU p.1 p.2).trans inter_subset_right⟩⟩
  apply iUnion_eq_univ_iff.mpr
  intro x
  obtain ⟨a, ha⟩ := mem_iUnion.mp (hCcov.symm ▸ mem_univ x)
  obtain ⟨n, hn⟩ := mem_iUnion.mp ((hVcov a).symm ▸ ha)
  exact ⟨(a, n), hn⟩

end TopologyByExample.BoxRealPower
