/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CHScatteredQuotients
public import TopologyByExample.Spaces.CompactHausdorffBatch8QuickWins

/-!
# Collapsing closed sets in Fréchet–Urysohn spaces

Collapsing one closed set, or two disjoint closed sets, to points is a closed map. The quotient of
a Fréchet–Urysohn space is therefore Fréchet–Urysohn. This applies to the scattered plane with one
or two vertical lines collapsed.

## Main results

* `TopologyByExample.isClosedMap_collapseOneMap`, `TopologyByExample.isClosedMap_collapseTwoMap`
* `TopologyByExample.CHScattered.Single.frechetUrysohnSpace`,
  `TopologyByExample.CHScattered.Double.frechetUrysohnSpace`

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample

open Conj3ScatteredNormalZD

variable {X : Type*} [TopologicalSpace X] {A B : Set X}

/-- Collapsing a closed set to a point is a closed map. -/
theorem isClosedMap_collapseOneMap (hA : IsClosed A) : IsClosedMap (collapseOneMap A) := by
  intro F hF
  refine isClosed_coinduced.mpr ?_
  by_cases h : (F ∩ A).Nonempty
  · convert hF.union hA using 1
    ext x
    simp only [mem_preimage, mem_image, mem_union]
    constructor
    · rintro ⟨y, hy, hyx⟩
      by_cases hx : x ∈ A
      · exact .inr hx
      · rw [(collapseOneMap_eq_of_iff (y := ⟨x, hx⟩)).mpr rfl, collapseOneMap_eq_of_iff] at hyx
        exact .inl ((show y = x from hyx) ▸ hy)
    · rintro (hx | hx)
      · exact ⟨x, hx, rfl⟩
      · obtain ⟨y, hy, hyA⟩ := h
        exact ⟨y, hy, (collapseOneMap_eq_pt_iff.mpr hyA).trans
          (collapseOneMap_eq_pt_iff.mpr hx).symm⟩
  · convert hF using 1
    ext x
    simp only [mem_preimage, mem_image]
    refine ⟨?_, fun hx ↦ ⟨x, hx, rfl⟩⟩
    rintro ⟨y, hy, hyx⟩
    have hyA : y ∉ A := fun hyA ↦ h ⟨y, hy, hyA⟩
    rw [(collapseOneMap_eq_of_iff (y := ⟨y, hyA⟩)).mpr rfl, eq_comm,
      collapseOneMap_eq_of_iff] at hyx
    exact hyx ▸ hy

/-- Collapsing two disjoint closed sets to two points is a closed map. -/
theorem isClosedMap_collapseTwoMap (hA : IsClosed A) (hB : IsClosed B) (hAB : Disjoint A B) :
    IsClosedMap (collapseTwoMap A B) := by
  classical
  intro F hF
  refine isClosed_coinduced.mpr ?_
  have he : collapseTwoMap A B ⁻¹' (collapseTwoMap A B '' F) =
      F ∪ (if (F ∩ A).Nonempty then A else ∅) ∪ (if (F ∩ B).Nonempty then B else ∅) := by
    ext x
    simp only [mem_preimage, mem_image, mem_union]
    constructor
    · rintro ⟨y, hy, hyx⟩
      by_cases hxA : x ∈ A
      · rw [(collapseTwoMap_eq_ptA_iff (B := B)).mpr hxA, collapseTwoMap_eq_ptA_iff] at hyx
        exact .inl (.inr (by rwa [ite_eq_left ⟨y, hy, hyx⟩]))
      by_cases hxB : x ∈ B
      · rw [(collapseTwoMap_eq_ptB_iff hAB).mpr hxB, collapseTwoMap_eq_ptB_iff hAB] at hyx
        exact .inr (by rwa [ite_eq_left ⟨y, hy, hyx⟩])
      · rw [(collapseTwoMap_eq_of_iff (y := ⟨x, hxA, hxB⟩)).mpr rfl,
          collapseTwoMap_eq_of_iff] at hyx
        exact .inl (.inl ((show y = x from hyx) ▸ hy))
    · rintro ((hx | hx) | hx)
      · exact ⟨x, hx, rfl⟩
      · split_ifs at hx with h
        · obtain ⟨y, hy, hyA⟩ := h
          exact ⟨y, hy, (collapseTwoMap_eq_ptA_iff.mpr hyA).trans
            (collapseTwoMap_eq_ptA_iff.mpr hx).symm⟩
        · exact hx.elim
      · split_ifs at hx with h
        · obtain ⟨y, hy, hyB⟩ := h
          exact ⟨y, hy, ((collapseTwoMap_eq_ptB_iff hAB).mpr hyB).trans
            ((collapseTwoMap_eq_ptB_iff hAB).mpr hx).symm⟩
        · exact hx.elim
  rw [he]
  refine (hF.union ?_).union ?_ <;> split_ifs <;> first | assumption | exact isClosed_empty

/-- The scattered plane with one line collapsed is Fréchet–Urysohn. -/
theorem CHScattered.Single.frechetUrysohnSpace (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrechetUrysohnSpace (CHScattered.Single h) := by
  have : FirstCountableTopology (CHScattered.Space h) :=
    ⟨fun p ↦ (CHScattered.nhds_hasBasis_nhdSet (CHScattered.data h) p).isCountablyGenerated⟩
  refine CompactHausdorff.frechetUrysohn_of_isClosedMap_surjective
    (f := collapseOneMap (CHScattered.line h 0)) continuous_coinduced_rng
    (isClosedMap_collapseOneMap (CHScattered.isClosed_line h 0)) ?_
  rintro (_ | x)
  · obtain ⟨x, hx⟩ := CHScattered.nonempty_line h 0
    exact ⟨x, collapseOneMap_eq_pt_iff.mpr hx⟩
  · exact ⟨x.val, collapseOneMap_eq_of_iff.mpr rfl⟩

/-- The scattered plane with two lines collapsed is Fréchet–Urysohn. -/
theorem CHScattered.Double.frechetUrysohnSpace (h : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrechetUrysohnSpace (CHScattered.Double h) := by
  have : FirstCountableTopology (CHScattered.Space h) :=
    ⟨fun p ↦ (CHScattered.nhds_hasBasis_nhdSet (CHScattered.data h) p).isCountablyGenerated⟩
  refine CompactHausdorff.frechetUrysohn_of_isClosedMap_surjective
    (f := collapseTwoMap (CHScattered.line h 0) (CHScattered.line h 1)) continuous_coinduced_rng
    (isClosedMap_collapseTwoMap (CHScattered.isClosed_line h 0) (CHScattered.isClosed_line h 1)
      (CHScattered.disjoint_lines h)) ?_
  rintro (_ | _ | x)
  · obtain ⟨x, hx⟩ := CHScattered.nonempty_line h 0
    exact ⟨x, collapseTwoMap_eq_ptA_iff.mpr hx⟩
  · obtain ⟨x, hx⟩ := CHScattered.nonempty_line h 1
    exact ⟨x, (collapseTwoMap_eq_ptB_iff (CHScattered.disjoint_lines h)).mpr hx⟩
  · exact ⟨x.val, collapseTwoMap_eq_of_iff.mpr rfl⟩

end TopologyByExample
