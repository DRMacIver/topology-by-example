/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
import TopologyByExample.Theorems.PolishSpacesPseudoArc
import TopologyByExample.Theorems.PolishSpacesClassic2
import TopologyByExample.Theorems.Consolidated.Sweep30Part03
import TopologyByExample.Theorems.UltrametricPairs

/-!
# A Baire family of pseudo-arcs

Disjoint open refinements on the base allow one to keep the dimension bound
of the compact fibre. Connected fibres with the fixed-point property rule out
any compatible topological group law.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

open Set Topology TopologicalSpace
open TopologyByExample.PolishSpaces

namespace TopologyByExample.OpenProblems.Resolved.BairePseudoArc

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

private theorem productDimension [h : UltraparacompactSpace X] [CompactSpace Y]
    (hy : DimAtMostOneSpace Y) : DimAtMostOneSpace (X × Y) := by
  classical
  refine ⟨fun m U ho hcov ↦ ?_⟩
  let good (s : Set X) := ∃ V : Fin m → Set Y, (∀ i, IsOpen (V i)) ∧
    (∀ i, s ×ˢ V i ⊆ U i) ∧ (⋃ i, V i) = univ ∧
    ∀ y : Y, {i | y ∈ V i}.ncard ≤ 1 + 1
  let A := {s : Set X | IsOpen s ∧ good s}
  have cover : ⋃₀ A = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    have rect (y : Y) : ∃ (B : Set X) (C : Set Y) (i : Fin m),
        IsOpen B ∧ IsOpen C ∧ x ∈ B ∧ y ∈ C ∧ B ×ˢ C ⊆ U i := by
      obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov.symm ▸ mem_univ (x, y))
      obtain ⟨B, C, hb, hc, hx, hy, hs⟩ := isOpen_prod_iff.mp (ho i) x y hi
      exact ⟨B, C, i, hb, hc, hx, hy, hs⟩
    choose B C j hb hc hx hyc hs using rect
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover C hc
      (fun y _ ↦ mem_iUnion.mpr ⟨y, hyc y⟩)
    let W (i : Fin m) := ⋃ y ∈ t, ⋃ (_ : j y = i), C y
    have hw : (⋃ i, W i) = univ := by
      refine eq_univ_of_forall fun y ↦ ?_
      obtain ⟨z, hz, hyz⟩ := mem_iUnion₂.mp (ht (mem_univ y))
      exact mem_iUnion.mpr ⟨j z, mem_iUnion₂.mpr ⟨z, hz, mem_iUnion.mpr ⟨rfl, hyz⟩⟩⟩
    obtain ⟨V, hv, hsub, hvc, horder⟩ := hy.out m W (fun _ ↦
      isOpen_iUnion fun y ↦ isOpen_iUnion fun _ ↦ isOpen_iUnion fun _ ↦ hc y) hw
    refine mem_sUnion.mpr ⟨⋂ y ∈ t, B y, ⟨isOpen_biInter_finset fun y _ ↦ hb y,
      V, hv, ?_, hvc, horder⟩, mem_iInter₂.mpr fun y _ ↦ hx y⟩
    rintro i ⟨x', y'⟩ ⟨hx', hy'⟩
    obtain ⟨z, hz, hz'⟩ := mem_iUnion₂.mp (hsub i hy')
    obtain ⟨rfl, hyz⟩ := mem_iUnion.mp hz'
    exact hs z ⟨mem_iInter₂.mp hx' z hz, hyz⟩
  obtain ⟨D, hd, hu⟩ := h.refineCover A (fun _ hs ↦ hs.1) cover
  have step (s : D 0) : good s.val := by
    obtain ⟨t, ht, hst⟩ := (hd 0).refines _ s.property
    obtain ⟨V, hv, hs, hc, hm⟩ := ht.2
    exact ⟨V, hv, fun i ↦ (prod_mono hst Subset.rfl).trans (hs i), hc, hm⟩
  choose V hv hsub hc hm using step
  have cell (x : X) : ∃ s : D 0, x ∈ s.val := by
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp ((hd 0).cover.symm ▸ mem_univ x : x ∈ ⋃₀ D 0)
    exact ⟨⟨s, hs⟩, hx⟩
  refine ⟨fun i ↦ ⋃ s : D 0, s.val ×ˢ V s i,
    fun i ↦ isOpen_iUnion fun s ↦ ((hd 0).isOpen _ s.property).prod (hv s i),
    fun i ↦ iUnion_subset fun s ↦ hsub s i, ?_, ?_⟩
  · refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨s, hs⟩ := cell p.1
    obtain ⟨i, hi⟩ := mem_iUnion.mp ((hc s).symm ▸ mem_univ p.2)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨s, hs, hi⟩⟩
  · intro p
    obtain ⟨s, hs⟩ := cell p.1
    refine le_trans (ncard_le_ncard ?_ (toFinite _)) (hm s p.2)
    intro i hi
    obtain ⟨t, ht⟩ := mem_iUnion.mp hi
    have he : t = s := Subtype.ext (hu p.1 ⟨t.property, ht.1⟩ ⟨s.property, hs⟩)
    exact he ▸ ht.2

private theorem noGroup [Nonempty X] [TotallyDisconnectedSpace X] [PreconnectedSpace Y]
    [Nontrivial Y] (h : FixedPointProperty Y) : ¬ AdmitsTopologicalGroupStructure (X × Y) := by
  rintro ⟨⟨g, hg⟩⟩
  let _ : Group (X × Y) := g
  let _ : IsTopologicalGroup (X × Y) := hg
  obtain ⟨a⟩ := ‹Nonempty X›
  obtain ⟨b, c, hbc⟩ := exists_pair_ne Y
  let d := (a, b) * (a, c)⁻¹
  let f : Y → X × Y := fun y ↦ d * (a, y)
  have hf : Continuous f := continuous_const.mul (continuous_const.prodMk continuous_id)
  have hc : f c = (a, b) := inv_mul_cancel_right _ _
  have hc' : (f c).1 = a := congrArg Prod.fst hc
  have hs := (isPreconnected_range (continuous_fst.comp hf)).subsingleton
  obtain ⟨y, hy⟩ := h.out (Prod.snd ∘ f) (continuous_snd.comp hf)
  have he : f y = (a, y) :=
    Prod.ext (hs ⟨y, rfl⟩ ⟨c, hc'⟩) hy
  have hd : d = 1 := mul_right_cancel (he.trans (one_mul (a, y)).symm)
  exact hbc (congrArg Prod.snd (mul_inv_eq_one.mp hd))

/-- TBE-OP-11628. The product of Baire space with the pseudo-arc. -/
public theorem proved : FrontierMined.PolishObstructionRowMUA11628 := by
  have : AdmitsTopologicalGroupStructure (ℕ → ℕ) := baireSpace_admitsTopologicalGroupStructure
  have : BihomogeneousSpace (ℕ → ℕ) := admitsTopologicalGroupStructure_bihomogeneous
  have : HomogeneousSpace (ℕ → ℕ) := bihomogeneous_homogeneous
  have : HomogeneousSpace PseudoArcConstruction.Space := pseudoArc_homogeneous
  have : UltrametrizableSpace (ℕ → ℕ) := ultrametrizable_nat_power
  have : UltraparacompactSpace (ℕ → ℕ) := UltrametrizableSpace.ultraparacompact
  refine ⟨(ℕ → ℕ) × PseudoArcConstruction.Space, inferInstance, inferInstance, inferInstance,
    ?_, ?_, prod_homogeneous, noGroup pseudoArc_fixedPointProperty,
    productDimension pseudoArc_dimAtMostOne⟩
  · apply Solutions.Sweep30F1Toolkit.prod_not_locallyConnected_left
    apply not_locallyConnectedSpace_of_not_discreteTopology
    intro hd
    exact piNat_not_hasIsolatedPoint (X := ℕ) ⟨0, isOpen_discrete _⟩
  · intro h
    have : NowhereLocallyCompactSpace (ℕ → ℕ) :=
      piNat_nowhereLocallyCompact fun _ ↦ noncompact_univ ℕ isCompact_univ
    have : NowhereLocallyCompactSpace ((ℕ → ℕ) × PseudoArcConstruction.Space) :=
      prod_nowhereLocallyCompact_of_left
    exact (sigmaCompact_t2_baire_nowhereLocallyCompact_isEmpty
      (X := (ℕ → ℕ) × PseudoArcConstruction.Space)).false (Classical.arbitrary _)

end TopologyByExample.OpenProblems.Resolved.BairePseudoArc
