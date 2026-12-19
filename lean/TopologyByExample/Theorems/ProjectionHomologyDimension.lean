/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionHomologyComb
public import TopologyByExample.Theorems.CWComplexExclusions
import all TopologyByExample.Theorems.PolishSpacesClassic1
import TopologyByExample.Theorems.PolishSpacesBrouwerDim
import TopologyByExample.Theorems.SparseTwin031
import TopologyByExample.Spaces.CWManifoldBase

/-!
# Dimension of products with a real line

The two staggered families of intervals used to bound the dimension of the plane
also give a bound for the product of the real line with a compact CW complex.
Indeed, one can refine any given cover separately on the corresponding closed
strips, then restrict to the open strips. At most two strips meet at any point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology
open scoped unitInterval

namespace TopologyByExample.IndependentProjection.LineWedge

open PolishSpaces CWComplexes CWManifolds

variable {X : Type} [TopologicalSpace X]

private theorem realProduct [FiniteDimensionalSpace (I × X)] :
    FiniteDimensionalSpace (ℝ × X) := by
  classical
  obtain ⟨d, hd⟩ := FiniteDimensionalSpace.out (X := I × X)
  refine ⟨d + d + 1, fun m U hU hcov ↦ ?_⟩
  let O (a : Bool) (k : ℤ) := planeTileOpen a k ×ˢ (univ : Set X)
  have pieces (a : Bool) (k : ℤ) : ∃ V : Fin m → Set (ℝ × X),
      (∀ i, IsOpen (V i)) ∧ (∀ i, V i ⊆ U i ∩ O a k) ∧ (⋃ i, V i) = O a k ∧
      ∀ p ∈ O a k, {i | p ∈ V i}.ncard ≤ d + 1 := by
    let K := planeTileClosed a k ×ˢ (univ : Set X)
    have ho : IsOpen (O a k) := (planeTileOpen_isOpen a k).prod isOpen_univ
    have hs : O a k ⊆ K := prod_mono (planeTileOpen_subset_closed a k) Subset.rfl
    obtain ⟨e⟩ := planeTileClosed_homeomorph a k
    let f : K ≃ₜ I × X := (Homeomorph.Set.prod _ _).trans (e.prodCongr (Homeomorph.Set.univ _))
    have hdim := Homeomorph.coveringDimLe_of_homeomorph f.symm hd
    obtain ⟨V, hVo, hVs, hVc, hVd⟩ := hdim m (fun i ↦ Subtype.val ⁻¹' U i)
      (fun i ↦ (hU i).preimage continuous_subtypeVal)
      (by rw [← preimage_iUnion, hcov, preimage_univ])
    choose W hWo hW using fun i ↦ isOpen_induced_iff.mp (hVo i)
    refine ⟨fun i ↦ W i ∩ O a k, fun i ↦ (hWo i).inter ho, ?_, ?_, ?_⟩
    · rintro i p ⟨hp, hpo⟩
      have hw : (⟨p, hs hpo⟩ : K) ∈ Subtype.val ⁻¹' W i := hp
      rw [hW] at hw
      exact ⟨hVs i hw, hpo⟩
    · refine Subset.antisymm (iUnion_subset fun _ ↦ inter_subset_right) fun p hp ↦ ?_
      obtain ⟨i, hi⟩ := mem_iUnion.mp (show (⟨p, hs hp⟩ : K) ∈ ⋃ i, V i by rw [hVc]; trivial)
      rw [← hW] at hi
      exact mem_iUnion.mpr ⟨i, hi, hp⟩
    · intro p hp
      refine (ncard_le_ncard ?_ (toFinite _)).trans (hVd ⟨p, hs hp⟩)
      intro i hi
      change (⟨p, hs hp⟩ : K) ∈ V i
      rw [← hW]
      exact hi.1
  choose V hVo hVs hVc hVd using pieces
  refine ⟨fun i ↦ ⋃ a, ⋃ k, V a k i, fun i ↦ isOpen_iUnion fun a ↦
    isOpen_iUnion fun k ↦ hVo a k i, fun i ↦ iUnion_subset fun a ↦ iUnion_subset fun k ↦
    (hVs a k i).trans inter_subset_left, ?_, ?_⟩
  · refine eq_univ_of_forall fun p ↦ ?_
    obtain ⟨a, k, hk⟩ := planeTileOpen_cover p.1
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show p ∈ ⋃ i, V a k i by rw [hVc]; exact ⟨hk, trivial⟩)
    exact mem_iUnion.mpr ⟨i, mem_iUnion.mpr ⟨a, mem_iUnion.mpr ⟨k, hi⟩⟩⟩
  · intro p
    let S (a : Bool) := {i | ∃ k, p ∈ V a k i}
    have bound (a : Bool) : (S a).ncard ≤ d + 1 := by
      by_cases hp : ∃ k, p ∈ O a k
      · obtain ⟨k, hk⟩ := hp
        refine (ncard_le_ncard ?_ (toFinite _)).trans (hVd a k p hk)
        rintro i ⟨l, hl⟩
        have h : l = k := planeTileOpen_uniq a (hVs a l i hl).2.1 hk.1
        exact h ▸ hl
      · have he : S a = ∅ := eq_empty_of_forall_notMem fun i ⟨k, hi⟩ ↦ hp ⟨k, (hVs a k i hi).2⟩
        simp [he]
    have hs : {i | p ∈ ⋃ a, ⋃ k, V a k i} ⊆ S true ∪ S false := by
      intro i hi
      obtain ⟨a, k, hk⟩ := by simpa only [mem_ofPred_eq, mem_iUnion] using hi
      cases a
      · exact Or.inr ⟨k, hk⟩
      · exact Or.inl ⟨k, hk⟩
    exact (ncard_le_ncard hs (toFinite _)).trans ((ncard_union_le _ _).trans
      ((Nat.add_le_add (bound true) (bound false)).trans (by omega)))

/-- A compact CW factor times the line with compact CW complexes attached has
finite covering dimension. -/
theorem productFiniteDimensional (Y : Type) [TopologicalSpace Y] [CompactSpace Y]
    [CWComplexSpace Y] [CompactSpace X] [hx : CWComplexSpace X] (b : X) :
    FiniteDimensionalSpace (Y × LineWedge b) := by
  have := unitInterval_cwComplexSpace
  have := hx.t2
  have : CWComplexSpace (X × Y) := prod_cwComplex_of_locallyCompact_left
  have : CWComplexSpace (I × X × Y) := prod_cwComplex_of_locallyCompact_left
  have : FiniteDimensionalSpace (I × X × Y) := cw_compact_finiteDimensional
  have : FiniteDimensionalSpace (ℝ × X × Y) := realProduct
  let e := (Homeomorph.prodComm Y (ℝ × X)).trans (Homeomorph.prodAssoc ℝ X Y)
  have : FiniteDimensionalSpace (Y × ℝ × X) := (Homeomorph.finiteDimensionalSpace_iff e).mpr this
  exact finiteDimensionalSpace_of_isClosedEmbedding
    ((IsClosedEmbedding.id (X := Y)).prodMap (closed b).isClosedEmbedding_subtypeVal)

end TopologyByExample.IndependentProjection.LineWedge
