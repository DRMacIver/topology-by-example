/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
public import TopologyByExample.Spaces.NovakCofiniteExtension
import all TopologyByExample.Spaces.RationalAffinePlaneCoLineSpace
import all TopologyByExample.Spaces.NovakCofiniteExtension
public import TopologyByExample.Spaces.CompactT1HomogeneousInt.Rigid
public import Mathlib.LinearAlgebra.AffineSpace.AffineSubspace.Basic
public import Mathlib.Analysis.Real.Cardinality

/-!
# Hyperconnectedness and compactness for three coarse topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces

namespace RationalAffinePlaneCoLineSpace

attribute [local instance] planeTopology

private theorem infinite_line {x y : Plane} (h : x ≠ y) : (spanLine x y).Infinite := by
  apply (Set.infinite_range_of_injective (AffineMap.lineMap_injective ℚ h)).mono
  rintro _ ⟨t, rfl⟩
  exact AffineMap.lineMap_mem_affineSpan_pair t x y

private theorem plane_preirreducible : PreirreducibleSpace Plane := by
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU ⟨x, hx⟩ ↦
    dense_iff_inter_open.2 fun V hV ⟨y, hy⟩ ↦ ?_
  by_cases h : x = y
  · exact ⟨y, hy, h ▸ hx⟩
  have hl : IsLine (spanLine x y) := ⟨x, y, rfl⟩
  have h₁ := finite_line_sdiff hl hU (left_mem_affineSpan_pair ℚ x y) hx
  have h₂ := finite_line_sdiff hl hV (right_mem_affineSpan_pair ℚ x y) hy
  by_contra hn
  apply infinite_line h
  exact (h₁.union h₂).subset fun z hz ↦ by
    by_cases hu : z ∈ U
    · exact Or.inr ⟨hz, fun hv ↦ hn ⟨z, hv, hu⟩⟩
    · exact Or.inl ⟨hz, hu⟩

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  let := plane_preirreducible
  exact equivPlane.symm.surjective.preirreducibleSpace equivPlane.symm.continuous

private theorem compact_of_compact_remainder {K : Set Plane}
    (h : ∀ x ∈ K, ∀ U : Set Plane, IsOpen U → x ∈ U → IsCompact (K \ U)) : IsCompact K := by
  classical
  rcases K.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  refine isCompact_iff_finite_subcover.2 fun U hU hcov ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov hx)
  obtain ⟨t, ht⟩ := (h x hx _ (hU i) hi).elim_finite_subcover U hU (sdiff_subset.trans hcov)
  refine ⟨insert i t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hu⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.1 (ht ⟨hz, hu⟩)
  exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

private theorem compact_subset (K : Set Plane) : IsCompact K := by
  refine compact_of_compact_remainder fun x _ U hU hx ↦ ?_
  obtain ⟨F, hF, hl, hc⟩ := finite_lines_at hU hx
  have he : K \ U = ⋃ L ∈ F, (K \ U) ∩ L := by
    refine Subset.antisymm (fun z hz ↦ ?_) (iUnion₂_subset fun _ _ ↦ inter_subset_left)
    obtain ⟨L, hL, hzL⟩ := mem_sUnion.1 (hc hz.2)
    exact mem_iUnion₂.2 ⟨L, hL, hz, hzL⟩
  rw [he]
  refine hF.isCompact_biUnion fun L hL ↦ compact_of_compact_remainder fun p hp V hV hpV ↦ ?_
  apply Set.Finite.isCompact
  exact (finite_line_sdiff (hl L hL).1 hV hp.2 hpV).subset fun _ hz ↦ ⟨hz.1.2, hz.2⟩

theorem noetherianSpace : NoetherianSpace Space := by
  refine noetherianSpace_iff_isCompact.2 fun K ↦ ?_
  simpa using (compact_subset (equivPlane '' K)).image equivPlane.symm.continuous

theorem countable : Countable Space := equivPlane.injective.countable

theorem not_finite : ¬ Finite Space :=
  (Infinite.of_injective _ equivPlane.symm.injective).not_finite

theorem secondCountableTopology : SecondCountableTopology Space := by
  have h : subbasis.Countable := by
    apply (Set.countable_range fun p : Plane × Plane ↦ (spanLine p.1 p.2)ᶜ).mono
    intro U hU
    obtain ⟨a, b, h⟩ := hU
    exact ⟨(a, b), by simpa using congrArg compl h.symm⟩
  have : SecondCountableTopology Plane := ⟨subbasis, h, rfl⟩
  exact equivPlane.isEmbedding.secondCountableTopology

end RationalAffinePlaneCoLineSpace

namespace NovakCofiniteExtension

theorem not_compactSpace : ¬ CompactSpace Space :=
  fun _ ↦ not_countablyMetacompactSpace_square inferInstance

private theorem uncountableA : Uncountable A := _root_.CofiniteTopology.of.injective.uncountable

theorem not_countable : ¬ Countable Space := by
  have := uncountableA
  exact (Sum.inr_injective (α := NovakSpace.Carrier) (β := A)).uncountable.not_countable

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  have := uncountableA
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU hu ↦
    dense_iff_inter_open.2 fun V hV hv ↦ ?_
  obtain ⟨a, ha⟩ := ((hU.2 hu).union (hV.2 hv)).exists_notMem
  exact ⟨extra a, by_contra fun h ↦ ha (.inr h), by_contra fun h ↦ ha (.inl h)⟩

theorem baireSpace_square : BaireSpace (Space × Space) := by
  have := uncountableA
  let d : A → Space × Space := fun a ↦ (extra a, extra a)
  refine ⟨fun U hU hd ↦ dense_iff_inter_open.2 fun V hV hv ↦ ?_⟩
  have : Nonempty (Space × Space) := hv.to_subtype.map Subtype.val
  have hc : (⋃ n, (d ⁻¹' U n)ᶜ).Countable :=
    countable_iUnion fun n ↦ (finite_compl_diagonal (hU n) (hd n).nonempty).countable
  by_contra hn
  apply not_countable_univ (α := A)
  apply ((finite_compl_diagonal hV hv).countable.union hc).mono
  intro a _
  by_cases h : d a ∈ V
  · right
    by_contra h'
    exact hn ⟨d a, h, mem_iInter.2 fun n ↦ by_contra fun he ↦ h' (mem_iUnion.2 ⟨n, he⟩)⟩
  · exact Or.inl h

end NovakCofiniteExtension
end TopologyByExample.Spaces

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4927

private theorem bddBelow_compl {U : Set Space} (h : IsOpen U) (hu : U.Nonempty) :
    BddBelow (Uᶜ : Set ℤ) := by
  rcases isClosed_iff.1 h.isClosed_compl with he | ⟨⟨F, A, B, hs⟩, _⟩
  · obtain ⟨x, hx⟩ := hu
    exact False.elim ((show x ∈ Uᶜ from he.symm ▸ mem_univ x) hx)
  change (Uᶜ : Set ℤ) ⊆ cover F A B at hs
  apply BddBelow.mono hs
  exact (F.finite_toSet.bddBelow.union ((A.finite_toSet.bddBelow_biUnion (S := a)).2 fun k _ ↦
    ⟨k, fun _ hx ↦ sub_nonneg.1 (pos_of_mem_D (P_subset_D (mem_a.1 hx))).le⟩)).union
      ((B.finite_toSet.bddBelow_biUnion (S := g)).2 fun k _ ↦
        ⟨k, fun _ hx ↦ sub_nonneg.1 (pos_of_mem_D (Q_subset_D (mem_g.1 hx))).le⟩)

theorem preirreducibleSpace : PreirreducibleSpace Space := by
  refine (preirreducibleSpace_iff_open_dense _).2 fun U hU hu ↦
    dense_iff_inter_open.2 fun V hV hv ↦ ?_
  obtain ⟨k, hk⟩ := (bddBelow_compl hU hu).union (bddBelow_compl hV hv)
  obtain ⟨n, hn⟩ := exists_lt k
  exact ⟨pt n, by_contra fun h ↦ hn.not_ge (hk (.inr h)), by_contra fun h ↦ hn.not_ge (hk (.inl h))⟩

theorem countable : Countable Space := inferInstanceAs (Countable ℤ)

theorem not_finite : ¬ Finite Space := (inferInstance : Infinite ℤ).not_finite

end TopologyByExample.OpenProblems.Solutions.TbeOp4927
