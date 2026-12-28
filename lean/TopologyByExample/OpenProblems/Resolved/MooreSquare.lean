/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.Theorems.CompactHausdorffBatch13WatsonFleissner
public import TopologyByExample.Theorems.FirstCountableNormalCwhSingular
import TopologyByExample.Theorems.CollectionwiseNormal
import TopologyByExample.Theorems.CompactCharacterDevelopments
import TopologyByExample.Theorems.CompactHausdorffBatch11LocallyCompactParacompact
import TopologyByExample.Theorems.LeafBundle026

/-!
# Locally compact normal Moore spaces under diamond for stationary systems

Assume Fleissner's diamond for stationary systems and the generalized continuum hypothesis, both of
which hold in the constructible universe. Then every normal locally compact Moore space is
metrizable, and so its square is normal.

Collapse each member of a discrete family of compact sets to a point. The quotient map is closed,
and compact subsets of a developable space have countable character, so the quotient is a
first countable normal `T₁` space. By Fleissner's theorem it is collectionwise Hausdorff, and the
compact sets are separated in the original space. A development refines any open cover to countably
many discrete families of closed sets. For a cover by open sets with compact closures these
families have discrete open expansions, and the space is paracompact.

## References

* W. G. Fleissner, *Normal Moore spaces in the constructible universe*, Proc. Amer. Math. Soc. 46
  (1974), 294–298.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.MooreSquare

variable {X : Type*} [TopologicalSpace X] {ι : Type*} {K : ι → Set X}

/-- The relation that collapses each set `K i` to a point. -/
private def glue (hd : Pairwise fun i j ↦ Disjoint (K i) (K j)) : Setoid X where
  r x y := x = y ∨ ∃ i, x ∈ K i ∧ y ∈ K i
  iseqv := by
    refine ⟨fun _ ↦ .inl rfl, ?_, ?_⟩
    · rintro x y (rfl | ⟨i, hx, hy⟩)
      exacts [.inl rfl, .inr ⟨i, hy, hx⟩]
    · rintro x y z (rfl | ⟨i, hx, hy⟩) (rfl | ⟨j, hy', hz⟩)
      · exact .inl rfl
      · exact .inr ⟨j, hy', hz⟩
      · exact .inr ⟨i, hx, hy⟩
      · obtain rfl : i = j := by
          by_contra hne
          exact disjoint_left.mp (hd hne) hy hy'
        exact .inr ⟨i, hx, hz⟩

private theorem pairwise_disjoint (hK : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ i j, (U ∩ K i).Nonempty → (U ∩ K j).Nonempty → i = j) :
    Pairwise fun i j ↦ Disjoint (K i) (K j) := by
  intro i j hij
  rw [disjoint_left]
  intro x hx hy
  obtain ⟨U, -, hU, h⟩ := hK x
  exact hij (h i j ⟨x, hU, hx⟩ ⟨x, hU, hy⟩)

private theorem isClosed_iUnion_sub (hc : ∀ i, IsClosed (K i)) (hK : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
    ∀ i j, (U ∩ K i).Nonempty → (U ∩ K j).Nonempty → i = j) (J : Set ι) :
    IsClosed (⋃ i : J, K i) := by
  refine LocallyFinite.isClosed_iUnion (fun x ↦ ?_) fun i ↦ hc i
  obtain ⟨U, ho, hU, h⟩ := hK x
  refine ⟨U, ho.mem_nhds hU, Subsingleton.finite fun i hi j hj ↦ Subtype.ext ?_⟩
  exact h i j (by rwa [inter_comm]) (by rwa [inter_comm])

/-- A discrete family of compact sets in a normal developable space can be separated as soon as
closed discrete sets of points can be separated in first countable normal `T₁` spaces. -/
private theorem exists_separation {X ι : Type} [TopologicalSpace X] {K : ι → Set X}
    [T1Space X] [NormalSpace X] [Develop.Developable X]
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0})
    (hc : ∀ i, IsCompact (K i)) (hK : ∀ x, ∃ U, IsOpen U ∧ x ∈ U ∧
      ∀ i j, (U ∩ K i).Nonempty → (U ∩ K j).Nonempty → i = j) :
    ∃ O : ι → Set X, (∀ i, IsOpen (O i)) ∧ (∀ i, K i ⊆ O i) ∧
      Pairwise fun i j ↦ Disjoint (O i) (O j) := by
  classical
  have hd := pairwise_disjoint hK
  have hcl i := (hc i).isClosed
  let Q := Quotient (glue hd)
  let q : X → Q := Quotient.mk (glue hd)
  have hq : Continuous q := continuous_quot_mk
  have hs : Function.Surjective q := Quotient.mk_surjective
  have heq {x y : X} : q x = q y ↔ x = y ∨ ∃ i, x ∈ K i ∧ y ∈ K i := Quotient.eq (r := glue hd)
  have hmap : IsClosedMap q := by
    intro C hC
    refine isQuotientMap_quot_mk.isClosed_preimage.mp ?_
    have : q ⁻¹' (q '' C) = C ∪ ⋃ i : {i | (K i ∩ C).Nonempty}, K i := by
      ext x
      simp only [mem_preimage, mem_image, mem_union, mem_iUnion]
      constructor
      · rintro ⟨y, hy, he⟩
        obtain rfl | ⟨i, hi, hx⟩ := heq.mp he
        · exact .inl hy
        · exact .inr ⟨⟨i, y, hi, hy⟩, hx⟩
      · rintro (hx | ⟨⟨i, y, hi, hy⟩, hx⟩)
        · exact ⟨x, hx, rfl⟩
        · exact ⟨y, hy, heq.mpr (.inr ⟨i, hi, hx⟩)⟩
    change IsClosed (q ⁻¹' (q '' C))
    rw [this]
    exact hC.union (isClosed_iUnion_sub hcl hK _)
  have hT1 : T1Space Q := ⟨hs.forall.mpr fun x ↦ by
    simpa using hmap _ (isClosed_singleton (x := x))⟩
  have hN : NormalSpace Q := by
    refine ⟨fun s t hs' ht hst ↦ separatedNhds_iff_disjoint.mpr ?_⟩
    rw [← disjoint_comap_iff hs, hmap.comap_nhdsSet_eq hq, hmap.comap_nhdsSet_eq hq]
    exact separatedNhds_iff_disjoint.mp
      (normal_separation (hs'.preimage hq) (ht.preimage hq) (hst.preimage q))
  have hF : FirstCountableTopology Q := by
    refine ⟨hs.forall.mpr fun x ↦ ?_⟩
    have hk : IsCompact (q ⁻¹' {q x}) := by
      by_cases hx : ∃ i, x ∈ K i
      · obtain ⟨i, hi⟩ := hx
        convert hc i
        ext y
        rw [mem_preimage, mem_singleton_iff, heq]
        constructor
        · rintro (rfl | ⟨j, hy, hx⟩)
          · exact hi
          · obtain rfl : i = j := by
              by_contra hne
              exact disjoint_left.mp (hd hne) hi hx
            exact hy
        · exact fun hy ↦ .inr ⟨i, hy, hi⟩
      · convert isCompact_singleton (x := x)
        ext y
        rw [mem_preimage, mem_singleton_iff, heq, mem_singleton_iff, or_iff_left_iff_imp]
        rintro ⟨i, -, hi⟩
        exact (hx ⟨i, hi⟩).elim
    rw [← map_comap_of_surjective hs (𝓝 (q x)), hmap.comap_nhds_eq hq]
    have := CountableTypeSpace.countable_character_of_locallyDevelopable hk
      fun _ ↦ ⟨univ, univ_mem, Develop.embedding IsEmbedding.subtypeVal⟩
    infer_instance
  have hD J := hmap _ (isClosed_iUnion_sub hcl hK J)
  obtain ⟨U, hU, hsep⟩ := FirstCountableCwh.isPointSeparated_of_diamondStat_of_gch h.1 h.2
    (hD univ) (isDiscrete_iff_forall_mem_exists_isOpen.mpr <| by
      rintro _ ⟨x, hx, rfl⟩
      obtain ⟨⟨i, _⟩, hi⟩ := mem_iUnion.mp hx
      refine ⟨_, (hD {i}ᶜ).isOpen_compl, ?_⟩
      ext y
      simp only [mem_inter_iff, mem_compl_iff, mem_image, mem_iUnion, mem_singleton_iff]
      constructor
      · rintro ⟨hy, z, ⟨⟨j, _⟩, hz⟩, rfl⟩
        obtain rfl | hne := eq_or_ne j i
        · exact heq.mpr (.inr ⟨j, hz, hi⟩)
        · exact (hy ⟨z, ⟨⟨j, hne⟩, hz⟩, rfl⟩).elim
      · rintro rfl
        refine ⟨?_, x, ⟨⟨i, trivial⟩, hi⟩, rfl⟩
        rintro ⟨z, ⟨⟨j, hne⟩, hz⟩, he⟩
        obtain rfl | ⟨k, hk, hk'⟩ := heq.mp he
        · exact disjoint_left.mp (hd hne) hz hi
        · obtain rfl : j = k := by
            by_contra hn
            exact disjoint_left.mp (hd hn) hz hk
          exact disjoint_left.mp (hd hne) hk' hi)
  refine ⟨fun i ↦ ⋃ x ∈ K i, q ⁻¹' U (q x), fun i ↦ isOpen_biUnion fun x hx ↦
    (hU _ ⟨x, mem_iUnion.mpr ⟨⟨i, trivial⟩, hx⟩, rfl⟩).1.preimage hq,
    fun i x hx ↦ mem_biUnion hx
      (hU _ ⟨x, mem_iUnion.mpr ⟨⟨i, trivial⟩, hx⟩, rfl⟩).2, fun i j hij ↦ ?_⟩
  refine disjoint_left.mpr fun z hz hw ↦ ?_
  obtain ⟨x, hx, hzx⟩ := mem_iUnion₂.mp hz
  obtain ⟨y, hy, hzy⟩ := mem_iUnion₂.mp hw
  refine disjoint_left.mp (hsep ⟨x, mem_iUnion.mpr ⟨⟨i, trivial⟩, hx⟩, rfl⟩
    ⟨y, mem_iUnion.mpr ⟨⟨j, trivial⟩, hy⟩, rfl⟩ fun he ↦ ?_) hzx hzy
  obtain rfl | ⟨k, hk, hk'⟩ := heq.mp he
  · exact disjoint_left.mp (hd hij) hx hy
  · obtain rfl : i = k := by
      by_contra hn
      exact disjoint_left.mp (hd hn) hx hk
    exact disjoint_left.mp (hd hij) hk' hy

/-- Under diamond for stationary systems and the generalized continuum hypothesis, every normal
locally compact Moore space is metrizable. -/
public theorem metrizableSpace {X : Type} [TopologicalSpace X]
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0})
    (hm : IsMooreSpace X) [NormalSpace X] [LocallyCompactSpace X] : MetrizableSpace X := by
  obtain ⟨hr, ht, G, hG, hs⟩ := hm
  have hdev : Develop.Developable X := by
    have hex n (x : X) : ∃ V ∈ G n, x ∈ V := by
      have : x ∈ ⋃₀ G n := (hG n).2 ▸ mem_univ x
      exact this
    choose V hV hx using hex
    refine ⟨V, fun n x ↦ ⟨(hG n).1 _ (hV n x), hx n x⟩, fun x U hU ↦ ?_⟩
    obtain ⟨n, hn⟩ := hs x _ isOpen_interior (mem_interior_iff_mem_nhds.mpr hU)
    exact ⟨n, fun y hy z hz ↦ interior_subset (hn (mem_sUnion.mpr ⟨_, ⟨hV n y, hy⟩, hz⟩))⟩
  have hex (x : X) : ∃ W, IsOpen W ∧ x ∈ W ∧ IsCompact (closure W) := by
    obtain ⟨L, hL, hx⟩ := exists_compact_mem_nhds x
    exact ⟨interior L, isOpen_interior, mem_interior_iff_mem_nhds.mpr hx,
      hL.of_isClosed_subset isClosed_closure (hL.isClosed.closure_interior_subset)⟩
  choose W hW hxW hWc using hex
  obtain ⟨D⟩ := Develop.exists_development (X := X)
  obtain ⟨F, hF, hFd, hFW, hFc⟩ := D.exists_discrete_closed_refinement W hW fun x ↦ ⟨x, hxW x⟩
  have step n : ∃ V : X → Set X, (∀ x, IsOpen (V x)) ∧ (∀ x, F n x ⊆ V x) ∧
      (∀ x, closure (V x) ⊆ closure (W x)) ∧ ∀ x, ∃ O, IsOpen O ∧ x ∈ O ∧
        {i | (V i ∩ O).Nonempty}.Subsingleton := by
    obtain ⟨O, hO, hFO, hOd⟩ := exists_separation h
      (fun x ↦ (hWc x).of_isClosed_subset (hF n x) ((hFW n x).trans subset_closure)) (hFd n)
    obtain ⟨V, hV, hFV, hVO, hVd⟩ := CompactHausdorff.normal_discrete_expansion_of_pairwiseDisjoint
      (hF n) (fun x ↦ by
        obtain ⟨U, hU, hx, hu⟩ := hFd n x
        exact ⟨U, hU, hx, fun i hi j hj ↦
          hu i j (by rwa [inter_comm]) (by rwa [inter_comm])⟩)
      (fun x ↦ (hO x).inter (hW x)) (fun x ↦ subset_inter (hFO x) (hFW n x))
      fun i j hij ↦ (hOd hij).mono inter_subset_left inter_subset_left
    exact ⟨V, hV, hFV, fun x ↦ (hVO x).trans (inter_subset_right.trans subset_closure), hVd⟩
  choose V hV hFV hVW hVd using step
  have : ParacompactSpace X :=
    CompactHausdorff.paracompactSpace_of_sigmaDiscrete_compactClosure hV
      (fun n x ↦ (hWc x).of_isClosed_subset isClosed_closure (hVW n x)) hVd
      (eq_univ_of_univ_subset (hFc ▸ iUnion₂_mono hFV))
  have := collectionwiseNormalSpace_of_paracompactSpace (X := X)
  exact metrizable_of_collectionwise_developable

/-- Under diamond for stationary systems and the generalized continuum hypothesis, the square of a
normal locally compact Moore space is normal. -/
public theorem op1696_of_diamond
    (h : OrdinalCombinatorics.DiamondForStationarySystems ∧ Cardinals.GCH.{0}) :
    Opit1SetTheoretic.ReedNormalLocallyCompactMooreSquareNormal := by
  intro X _ hm _ _
  have := metrizableSpace h hm
  infer_instance

end TopologyByExample.OpenProblems.Resolved.MooreSquare
