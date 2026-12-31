/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Axioms.SetTheoryFoundation
public import TopologyByExample.Theorems.CofiniteProfiles
import all TopologyByExample.Theorems.CofiniteProfiles
import TopologyByExample.Theorems.ForcingBaseTwin092
import TopologyByExample.Theorems.Morita.Hurewicz

/-!
# Partitions of compact metrizable spaces into `ℵ₁` closed sets

If a compact metrizable space is a union of `ℵ₁` disjoint nonempty closed sets then `𝔡 = ℵ₁`.
Remove the open set of points with a neighbourhood meeting only countably many pieces. In the set
`F` that remains every piece has empty interior. Remove from `F` countably many pieces with dense
union. What is left is a Polish space no nonempty open subset of which has compact closure in it,
so it contains a closed copy of `ℕ → ℕ`. Intersecting the pieces with this copy gives a partition
of Baire space by compact sets. Keeping disjointness allows us to transfer the partition to
other spaces.

Such a partition exists if some space of size `ℵ₁` with the cofinite topology has a nonconstant
path. The fibres of the path are closed, and by Sierpiński's theorem there are uncountably many.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

open Cardinal Set TopologicalSpace Topology unitInterval

namespace TopologyByExample

open CardinalCharacteristics

/-- A compact set of functions is bounded by one function. -/
private theorem exists_bound {K : Set (ℕ → ℕ)} (hK : IsCompact K) :
    ∃ g : ℕ → ℕ, ∀ f ∈ K, ∀ n, f n ≤ g n := by
  choose g hg using fun n ↦ (hK.image (continuous_apply n)).bddAbove
  exact ⟨g, fun f hf n ↦ hg n (mem_image_of_mem _ hf)⟩

/-- Baire space has a partition into at most `ℵ₁` compact sets, allowing an empty piece. -/
@[expose] def BaireCompactPartition : Prop :=
  ∃ K : Set (Set (ℕ → ℕ)), #K ≤ ℵ₁ ∧ (∀ s ∈ K, IsCompact s) ∧
    K.PairwiseDisjoint id ∧ ⋃₀ K = Set.univ

/-- The bounds for the pieces form a dominating family. -/
theorem BaireCompactPartition.dominatingNumber_le (h : BaireCompactPartition) :
    dominatingNumber ≤ ℵ₁ := by
  obtain ⟨S, hc, hS, _, hu⟩ := h
  choose g hg using fun s : S ↦ exists_bound (hS s s.property)
  have hdom : IsDominating (range g) := fun f ↦ by
    obtain ⟨s, hs, hfs⟩ := mem_sUnion.mp (hu ▸ mem_univ f)
    exact ⟨_, ⟨⟨s, hs⟩, rfl⟩, .of_forall (hg ⟨s, hs⟩ f hfs)⟩
  refine (csInf_le' ⟨_, hdom, rfl⟩ : dominatingNumber ≤ #(range g)).trans ?_
  exact mk_range_le.trans hc

/-- If all pieces have empty interior, remove countably many with dense union and pull the
remaining pieces back to a closed copy of Baire space. -/
theorem baireCompactPartition_of_nowhereDense {F : Type} [TopologicalSpace F]
    [CompactSpace F] [MetrizableSpace F] [Nonempty F] {S : Set (Set F)}
    (hS : ∀ s ∈ S, IsClosed s ∧ interior s = ∅) (hd : S.PairwiseDisjoint id)
    (hu : ⋃₀ S = Set.univ) (hc : #S ≤ ℵ₁) : BaireCompactPartition := by
  have : PolishSpace F := by
    let := metrizableSpaceMetric F
    infer_instance
  obtain ⟨D, hD, hDd⟩ := exists_countable_dense F
  let 𝒦 : Set (Set F) := {s ∈ S | (s ∩ D).Nonempty}
  have h𝒦 : 𝒦.Countable := by
    choose! p hp using fun s (hs : s ∈ 𝒦) ↦ hs.2
    refine MapsTo.countable_of_injOn (f := p) (t := D) (fun s hs ↦ (hp s hs).2) ?_ hD
    exact fun s hs t ht h ↦ hd.elim_set hs.1 ht.1 (p s) (hp s hs).1 (h ▸ (hp t ht).1)
  let G : Set F := ⋂ s ∈ 𝒦, sᶜ
  have hGδ : IsGδ G := .biInter h𝒦 fun s hs ↦ (hS s hs.1).1.isOpen_compl.isGδ
  have hGd : Dense G := dense_biInter_of_isOpen (fun s hs ↦ (hS s hs.1).1.isOpen_compl) h𝒦
    fun s hs ↦ interior_eq_empty_iff_dense_compl.mp (hS s hs.1).2
  have hGD (x : F) (hx : x ∈ D) : x ∉ G := fun hxG ↦ by
    obtain ⟨s, hs, hxs⟩ := mem_sUnion.mp (hu ▸ mem_univ x)
    exact mem_iInter₂.mp hxG s ⟨hs, x, hxs, hx⟩ hxs
  have : PolishSpace G := hGδ.polishSpace
  have : Nonempty G := hGd.nonempty.to_subtype
  let := upgradeIsCompletelyMetrizable G
  obtain ⟨e, he⟩ := Morita.exists_isClosedEmbedding_baire_of_not_isSigmaLocallyCompact
    (X := G) fun ⟨A, hA, hAu⟩ ↦ by
      obtain ⟨n, x, hx⟩ := nonempty_interior_of_iUnion_of_closed (fun n ↦ (hA n).1) hAu
      have := (hA n).2
      obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds (⟨x, interior_subset hx⟩ : A n)
      -- A compact neighbourhood of `x` in `G`.
      have hKG : Subtype.val '' K ∈ 𝓝 x := by
        rw [← map_nhds_subtypeVal_eq_nhds (interior_subset hx) (mem_interior_iff_mem_nhds.mp hx)]
        exact Filter.image_mem_map hKx
      obtain ⟨V, hV, hVK⟩ := mem_nhds_induced _ _ _ |>.mp hKG
      obtain ⟨O, hOV, hO, hxO⟩ := mem_nhds_iff.mp hV
      let L : Set F := Subtype.val '' (Subtype.val '' K)
      have hL : IsClosed L :=
        ((hK.image continuous_subtypeVal).image continuous_subtypeVal).isClosed
      have hOL : O ⊆ L := by
        refine (hGd.open_subset_closure_inter hO).trans (closure_minimal ?_ hL)
        exact fun y hy ↦ ⟨⟨y, hy.2⟩, hVK (hOV hy.1), rfl⟩
      obtain ⟨y, hyO, hyD⟩ := hDd.inter_open_nonempty O hO ⟨x, hxO⟩
      obtain ⟨z, -, hz⟩ := hOL hyO
      exact hGD y hyD (hz ▸ z.property)
  let f : (ℕ → ℕ) → F := fun x ↦ e x
  refine ⟨(fun s ↦ f ⁻¹' s) '' S, mk_image_le.trans hc, ?_, ?_, ?_⟩
  · rintro _ ⟨s, hs, rfl⟩
    by_cases h : s ∈ 𝒦
    · have : f ⁻¹' s = ∅ := eq_empty_of_forall_notMem fun x hx ↦
        mem_iInter₂.mp (e x).property _ h hx
      change IsCompact (f ⁻¹' s)
      rw [this]
      exact isCompact_empty
    · have hsG : s ⊆ G := fun x hx ↦ mem_iInter₂.mpr fun t ht hxt ↦
        h (hd.elim_set hs ht.1 x hx hxt ▸ ht)
      have hcomp : IsCompact (Subtype.val ⁻¹' s : Set G) := by
        rw [Subtype.isCompact_iff, image_preimage_eq_of_subset (by simpa using hsG)]
        exact (hS s hs).1.isCompact
      exact he.isCompact_preimage hcomp
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact (hd hs ht fun h ↦ hst (h ▸ rfl)).preimage f
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp (hu ▸ mem_univ (f x))
    exact ⟨_, ⟨s, hs, rfl⟩, hx⟩

/-- A partition into at most `ℵ₁` nowhere dense closed sets gives a small dominating family. -/
theorem dominatingNumber_le_of_nowhereDense_partition {F : Type} [TopologicalSpace F]
    [CompactSpace F] [MetrizableSpace F] [Nonempty F] {S : Set (Set F)}
    (hS : ∀ s ∈ S, IsClosed s ∧ interior s = ∅) (hd : S.PairwiseDisjoint id)
    (hu : ⋃₀ S = Set.univ) (hc : #S ≤ ℵ₁) : dominatingNumber ≤ ℵ₁ :=
  (baireCompactPartition_of_nowhereDense hS hd hu hc).dominatingNumber_le

/-- Every partition of a compact metrizable space into `ℵ₁` nonempty closed sets gives
a partition of Baire space into at most `ℵ₁` compact sets. -/
theorem baireCompactPartition_of_closed {X : Type} [TopologicalSpace X] [CompactSpace X]
    [MetrizableSpace X] {S : Set (Set X)} (hc : #S = ℵ₁) (hS : ∀ s ∈ S, IsClosed s ∧ s.Nonempty)
    (hd : S.PairwiseDisjoint id) (hu : ⋃₀ S = Set.univ) : BaireCompactPartition := by
  let meets (V : Set X) : Set (Set X) := {s ∈ S | (s ∩ V).Nonempty}
  let 𝒱 : Set (Set X) := {V ∈ countableBasis X | (meets V).Countable}
  have h𝒱 : 𝒱.Countable := (countable_countableBasis X).mono (sep_subset _ _)
  have hUc : (meets (⋃₀ 𝒱)).Countable := by
    refine (h𝒱.biUnion fun V hV ↦ hV.2).mono ?_
    rintro s ⟨hs, x, hxs, V, hV, hxV⟩
    exact mem_biUnion hV ⟨hs, x, hxs, hxV⟩
  let F : Set X := (⋃₀ 𝒱)ᶜ
  have hF : IsClosed F :=
    (isOpen_sUnion fun V (hV : V ∈ 𝒱) ↦ isOpen_of_mem_countableBasis hV.1).isClosed_compl
  have hSc : ¬S.Countable := fun h ↦ by
    rw [← le_aleph0_iff_set_countable, hc] at h
    exact aleph0_lt_aleph_one.not_ge h
  have : Nonempty F := by
    by_contra hn
    refine hSc (hUc.mono fun s hs ↦ ?_)
    obtain ⟨x, hx⟩ := (hS s hs).2
    exact ⟨hs, x, hx, of_not_not fun h ↦ hn ⟨x, h⟩⟩
  have : CompactSpace F := isCompact_iff_compactSpace.mp hF.isCompact
  let T : Set (Set F) := (fun s ↦ Subtype.val ⁻¹' s) '' S
  refine baireCompactPartition_of_nowhereDense (F := F) (S := T) ?_ ?_ ?_ ?_
  · rintro _ ⟨s, hs, rfl⟩
    refine ⟨(hS s hs).1.preimage continuous_subtypeVal, not_nonempty_iff_eq_empty.mp ?_⟩
    rintro ⟨x, hx⟩
    obtain ⟨W, hW, hWs⟩ := (mem_nhds_induced _ _ _).mp (mem_interior_iff_mem_nhds.mp hx)
    obtain ⟨V, hV, hxV, hVW⟩ := (isBasis_countableBasis X).mem_nhds_iff.mp hW
    refine x.property ⟨V, ⟨hV, (hUc.insert s).mono ?_⟩, hxV⟩
    rintro t ⟨ht, y, hyt, hyV⟩
    by_cases hy : y ∈ ⋃₀ 𝒱
    · exact Or.inr ⟨ht, y, hyt, hy⟩
    · exact Or.inl (hd.elim_set ht hs y hyt (hWs (show (⟨y, hy⟩ : F) ∈ _ from hVW hyV)))
  · rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hst
    exact (hd hs ht fun h ↦ hst (h ▸ rfl)).preimage _
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs, hx⟩ := mem_sUnion.mp (hu ▸ mem_univ (x : X))
    exact ⟨_, ⟨s, hs, rfl⟩, hx⟩
  · simpa using mk_image_le.trans hc.le

/-- A partition of the unit interval into `ℵ₁` nonempty closed sets implies `𝔡 = ℵ₁`. -/
theorem IntervalAlephOnePartition.dominatingNumber_eq
    (h : IntervalAlephOnePartition) : dominatingNumber = ℵ₁ := by
  obtain ⟨S, hc, hS, hd, hu⟩ := h
  exact le_antisymm (baireCompactPartition_of_closed hc hS hd hu).dominatingNumber_le
    CardinalCharacteristics.aleph_one_le_dominatingNumber

/-- A nonconstant path in a space of size `ℵ₁` with the cofinite topology gives a partition of the
unit interval into `ℵ₁` nonempty closed sets. -/
theorem HasCofiniteTopology.intervalAlephOnePartition_of_not_totallyPathDisconnected
    {X : Type} [TopologicalSpace X] [HasCofiniteTopology X] (hX : #X = ℵ₁)
    (h : ¬TotallyPathDisconnectedSpace X) : IntervalAlephOnePartition := by
  have : T1Space X := HasCofiniteTopology.t1
  obtain ⟨f, hf⟩ : ∃ f : C(I, X), f 0 ≠ f 1 := by
    rw [totallyPathDisconnectedSpace_iff] at h
    push Not at h
    obtain ⟨x, y, ⟨p⟩, hxy⟩ := h
    exact ⟨p.toContinuousMap, by simpa using hxy⟩
  let S : Set (Set I) := (fun x ↦ f ⁻¹' {x}) '' range f
  have hS : ∀ s ∈ S, IsClosed s ∧ s.Nonempty := by
    rintro _ ⟨_, ⟨t, rfl⟩, rfl⟩
    exact ⟨isClosed_singleton.preimage f.continuous, t, rfl⟩
  have hd : S.PairwiseDisjoint id := by
    rintro _ ⟨x, -, rfl⟩ _ ⟨y, -, rfl⟩ hxy
    exact Disjoint.preimage _ (disjoint_singleton.mpr fun h ↦ hxy (h ▸ rfl))
  have hu : ⋃₀ S = Set.univ := Set.eq_univ_of_forall fun t ↦ ⟨_, ⟨f t, ⟨t, rfl⟩, rfl⟩, rfl⟩
  refine ⟨S, le_antisymm ((mk_image_le.trans (mk_set_le _)).trans hX.le) ?_, hS, hd, hu⟩
  rw [← succ_aleph0, Order.succ_le_iff]
  by_contra! hc
  have : Countable S := mk_le_aleph0_iff.mp hc
  have hsub := isPreconnected_univ.subsingleton_setOf_inter_nonempty (F := fun s : S ↦ s.val)
    (fun s ↦ (hS s s.property).1)
    (fun s t hst ↦ hd s.property t.property fun h ↦ hst (Subtype.ext h)) (C := (Set.univ : Set I))
    isCompact_univ (by rw [← sUnion_eq_iUnion, hu])
  have hmem (t : I) : (⟨f ⁻¹' {f t}, f t, ⟨t, rfl⟩, rfl⟩ : S) ∈
      {s : S | (Set.univ ∩ s.val).Nonempty} := ⟨t, mem_univ t, rfl⟩
  have hab := congrArg Subtype.val (hsub (hmem 0) (hmem 1))
  exact hf ((Set.ext_iff.mp hab 0).mp rfl)

end TopologyByExample
