/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWWedgeHSpace
public import TopologyByExample.Theorems.WedgeNeighborhoods
import TopologyByExample.Theorems.WedgeHSpaceSummand
import TopologyByExample.Theorems.FiniteContactCover
import TopologyByExample.Theorems.CWHopf
import TopologyByExample.Theorems.SparseTwin030

/-!
# Finite closed covers of CW H-spaces with the fixed-point property

Suppose a compact connected CW H-space has Euler characteristic zero
and the fixed-point property. In a finite closed cover by path-connected
CW-complexes meeting pairwise in finite sets, some member has both
properties. We do not need CW structures on intermediate unions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Topology

namespace TopologyByExample.CWComplexes

open WedgeAt

variable {X : Type} [TopologicalSpace X]

private def EulerTest (X : Type) [TopologicalSpace X] : Prop :=
  HasPointedNeighborhoods X → AdmitsHSpaceStructure X → FixedPointProperty X → HasEuler X 1

private theorem test_pair [CompactSpace X] [T2Space X] {A B : Set X}
    (ha : IsClosed A) (hb : IsClosed B) (hp : IsPathConnected A) (hq : IsPathConnected B)
    (hu : A ∪ B = univ) (hm : (A ∩ B).Nonempty) (hd : (A ∩ B).Finite)
    (qa : EulerTest A) (qb : EulerTest B) : EulerTest X := by
  intro hn hH hf
  obtain ⟨x, hx, hy⟩ := hm
  have hi (z : X) (hz : z ∈ A) (hz' : z ∈ B) : z = x :=
    FixedPointProperty.subsingleton_inter ha hb hp hq hu hd ⟨hz, hz'⟩ ⟨hx, hy⟩
  have : CompactSpace A := isCompact_iff_compactSpace.mp ha.isCompact
  have : CompactSpace B := isCompact_iff_compactSpace.mp hb.isCompact
  have : PathConnectedSpace A := isPathConnected_iff_pathConnectedSpace.mp hp
  have : PathConnectedSpace B := isPathConnected_iff_pathConnectedSpace.mp hq
  obtain ⟨fa, na⟩ := summand_neighborhoods hn ha hb hu hx hi
  obtain ⟨fb, nb⟩ := summand_neighborhoods hn hb ha ((union_comm B A).trans hu) hy
    (fun z hz hz' ↦ hi z hz' hz)
  let a : A := ⟨x, hx⟩
  let b : B := ⟨x, hy⟩
  let e : WedgeAt A B a b ≃ₜ X := ofClosedCover ha hb hu hx hy hi
  obtain ⟨U, hu', ha', ⟨ca⟩⟩ := na a
  obtain ⟨V, hv', hb', ⟨cb⟩⟩ := nb b
  have hw := (Homeomorph.admitsHSpaceStructure_iff e).mpr hH
  have ea := qa na (admitsHSpaceStructure_left hu' ha' ca hw) fa
  have eb := qb nb (admitsHSpaceStructure_left hv' hb' cb
    ((Homeomorph.admitsHSpaceStructure_iff swapHomeomorph).mp hw)) fb
  have ew := hasEuler_wedge_of_contractions ea eb hu' hv' ha' hb' ca cb
  norm_num only at ew
  exact HasEulerOver.of_equiv (homotopyEquivSingularHomologyEquiv ℚ e.symm.toHomotopyEquiv) ew

private def TestOn (S : Set X) : Prop :=
  ∀ {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T2Space Y] [PathConnectedSpace Y]
    (f : Y → X), IsEmbedding f → range f = S → EulerTest Y

private theorem test_union {A B : Set X} (ha : IsClosed A) (hb : IsClosed B)
    (hp : IsPathConnected A) (hq : IsPathConnected B)
    (hm : (A ∩ B).Nonempty) (hd : (A ∩ B).Finite)
    (qa : TestOn A) (qb : TestOn B) : TestOn (A ∪ B) := by
  intro Y _ _ _ _ f he hr
  have hA : f '' (f ⁻¹' A) = A :=
    image_preimage_eq_of_subset (hr.symm ▸ subset_union_left)
  have hB : f '' (f ⁻¹' B) = B :=
    image_preimage_eq_of_subset (hr.symm ▸ subset_union_right)
  have pa := he.isInducing.isPathConnected_iff.mpr
    (show IsPathConnected (f '' (f ⁻¹' A)) by rwa [hA])
  have pb := he.isInducing.isPathConnected_iff.mpr
    (show IsPathConnected (f '' (f ⁻¹' B)) by rwa [hB])
  have ca := ha.preimage he.continuous
  have cb := hb.preimage he.continuous
  have : CompactSpace (f ⁻¹' A) := isCompact_iff_compactSpace.mp ca.isCompact
  have : CompactSpace (f ⁻¹' B) := isCompact_iff_compactSpace.mp cb.isCompact
  have : PathConnectedSpace (f ⁻¹' A) := isPathConnected_iff_pathConnectedSpace.mp pa
  have : PathConnectedSpace (f ⁻¹' B) := isPathConnected_iff_pathConnectedSpace.mp pb
  refine test_pair ca cb pa pb ?_ ?_ ?_ ?_ ?_
  · rw [← preimage_union, ← hr, preimage_range]
  · obtain ⟨z, za, zb⟩ := hm
    obtain ⟨y, rfl⟩ := show z ∈ range f by rw [hr]; exact Or.inl za
    exact ⟨y, za, zb⟩
  · rw [← preimage_inter]
    exact hd.preimage he.injective.injOn
  · exact qa (f ∘ Subtype.val) (he.comp .subtypeVal) (by rwa [range_comp, Subtype.range_val])
  · exact qb (f ∘ Subtype.val) (he.comp .subtypeVal) (by rwa [range_comp, Subtype.range_val])

/-- In a compact connected CW H-space of Euler characteristic zero with
the fixed-point property, any finite closed cover by path-connected CW
subspaces with pairwise finite intersections has a member of Euler
characteristic zero with the fixed-point property. -/
theorem hSpace_cover [CompactSpace X] [ConnectedSpace X] [CWComplexSpace X]
    (hH : AdmitsHSpaceStructure X) (hχ : EulerCharacteristicZeroSpace X)
    {ι : Type} [Finite ι] (A : ι → Set X) (hc : ∀ i, IsClosed (A i))
    (hp : ∀ i, IsPathConnected (A i)) (hw : ∀ i, CWComplexSpace (A i))
    (hu : ⋃ i, A i = univ) (hd : Pairwise fun i j ↦ (A i ∩ A j).Finite)
    (hf : FixedPointProperty X) :
    ∃ i, EulerCharacteristicZeroSpace (A i) ∧ FixedPointProperty (A i) := by
  by_contra hn
  have base (i : ι) : TestOn (A i) := by
    intro Y _ _ _ _ f he hr _ hY hF
    let e : Y ≃ₜ A i := he.toHomeomorph.trans (Homeomorph.setCongr hr)
    have : CWComplexSpace Y := (Homeomorph.cwComplexSpace_iff e).mpr (hw i)
    have : RationallyAcyclicSpace Y := by
      by_contra h
      exact hn ⟨i, (Homeomorph.eulerCharacteristicZeroSpace_iff e).mp
        (cw_compact_connected_hSpace_not_rationallyAcyclic_eulerZero h),
        (Homeomorph.fixedPointProperty_iff e).mp hF⟩
    exact HasEulerOver.of_acyclic
  have : T2Space X := CWComplexSpace.t2
  have : PathConnectedSpace X := cw_connected_nonempty_pathConnected
  have ht : TestOn (univ : Set X) := finite_cover_induction A hc hp hu hd TestOn base
    (fun _ _ ↦ test_union)
  have h1 := ht (Y := X) id .id range_id (exists_pointedContraction X) hH hf
  have := h1.zero_iff.mp hχ
  norm_num at this

end TopologyByExample.CWComplexes
