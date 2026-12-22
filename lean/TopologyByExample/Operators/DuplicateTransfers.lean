/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Theorems.TinyBundle048
import Mathlib.Tactic.TypeStar

/-!
# The Alexandroff duplicate and core compactness

Every open neighbourhood of an inner point contains both layers over an open
neighbourhood in the base, with finitely many outer exceptions. This allows
finite subcovers to lift without separation assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.AlexandroffDuplicate

variable {X : Type*} [TopologicalSpace X]

private def block (U F : Set X) : Set (AlexandroffDuplicate X) :=
  (fst ⁻¹' U) \ (outer '' F)

private theorem isOpen_block {U F : Set X} (hu : IsOpen U) (hf : F.Finite) :
    IsOpen (block U F) := by
  apply (isOpen_fst_preimage hu).sdiff
  rw [← biUnion_of_singleton (outer '' F)]
  exact (hf.image outer).isClosed_biUnion
    (by rintro _ ⟨x, _, rfl⟩; exact (isClopen_singleton_outer x).1)

private theorem exists_block {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    {x : X} (hx : inner x ∈ W) :
    ∃ U F : Set X, IsOpen U ∧ x ∈ U ∧ F.Finite ∧ block U F ⊆ W := by
  change GenerateOpen (generators X) W at hw
  induction hw with
  | basic W h =>
    rcases h with (⟨U, hu, rfl⟩ | ⟨y, rfl⟩) | ⟨y, rfl⟩
    · exact ⟨U, ∅, hu, hx, finite_empty, sdiff_subset⟩
    · exact (inner_ne_outer x y hx).elim
    · exact ⟨univ, {y}, isOpen_univ, trivial, finite_singleton y, fun _ h he ↦
        h.2 ⟨y, rfl, (show _ = outer y from he).symm⟩⟩
  | univ => exact ⟨univ, ∅, isOpen_univ, trivial, finite_empty, subset_univ _⟩
  | inter A B _ _ ha hb =>
    obtain ⟨U, F, hu, hxu, hf, huA⟩ := ha hx.1
    obtain ⟨V, G, hv, hxv, hg, hvB⟩ := hb hx.2
    refine ⟨U ∩ V, F ∪ G, hu.inter hv, ⟨hxu, hxv⟩, hf.union hg, fun p hp ↦ ?_⟩
    exact ⟨huA ⟨hp.1.1, fun h ↦ hp.2 (image_mono subset_union_left h)⟩,
      hvB ⟨hp.1.2, fun h ↦ hp.2 (image_mono subset_union_right h)⟩⟩
  | sUnion S _ ih =>
    obtain ⟨W, hw, hx⟩ := hx
    obtain ⟨U, F, hu, hxu, hf, h⟩ := ih W hw hx
    exact ⟨U, F, hu, hxu, hf, h.trans (subset_sUnion_of_mem hw)⟩

private theorem wayBelow_block {V U F : Set X} (hv : WayBelowOpen V U) :
    WayBelowOpen (block V F) (block U F) := by
  classical
  refine ⟨sdiff_subset_sdiff (preimage_mono hv.1) subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
  let A := {Z : Set X | IsOpen Z ∧ ∃ W ∈ 𝒰, ∃ G : Set X, G.Finite ∧ block Z G ⊆ W}
  have hA : U ⊆ ⋃₀ A := by
    intro x hx
    have hx' : inner x ∈ block U F := ⟨hx, by simp⟩
    obtain ⟨W, hw, hxw⟩ := hc hx'
    obtain ⟨Z, G, hz, hxz, hg, h⟩ := exists_block (ho W hw) hxw
    exact ⟨Z, ⟨hz, W, hw, G, hg, h⟩, hxz⟩
  obtain ⟨I, hi, hfin, hcov⟩ := hv.2 A (fun _ h ↦ h.1) hA
  have hs : ∀ Z ∈ I, ∃ W ∈ 𝒰, ∃ G : Set X, G.Finite ∧ block Z G ⊆ W :=
    fun _ hz ↦ (hi hz).2
  choose! W hw G hg h using hs
  let E := (outer '' (⋃ Z ∈ I, G Z)) ∩ block V F
  have he : E.Finite := ((hfin.biUnion hg).image outer).inter_of_left _
  obtain ⟨J, hj, hjf, hjc⟩ := he.isCompact.elim_finite_subcover_image ho
    (by
      rw [← sUnion_eq_biUnion]
      exact inter_subset_right.trans
        ((sdiff_subset_sdiff (preimage_mono hv.1) subset_rfl).trans hc))
  refine ⟨W '' I ∪ J, union_subset (image_subset_iff.mpr hw) hj, (hfin.image W).union hjf, ?_⟩
  rw [← sUnion_eq_biUnion] at hjc
  rw [sUnion_union]
  intro p hp
  obtain ⟨Z, hz, hpz⟩ := hcov hp.1
  by_cases hpe : p ∈ outer '' G Z
  · exact Or.inr (hjc ⟨image_mono (subset_biUnion_of_mem hz) hpe, hp⟩)
  exact Or.inl ⟨W Z, mem_image_of_mem _ hz, h Z hz ⟨hpz, hpe⟩⟩

/-- Inner points form a copy of the original space. -/
theorem innerEmbedding : IsEmbedding (inner : X → AlexandroffDuplicate X) :=
  IsEmbedding.of_comp continuous_inner continuous_fst IsEmbedding.id

private theorem compact_block {K : Set X} (hk : IsCompact K) (F : Set X) :
    IsCompact (block K F) := by
  classical
  have hh : WayBelowOpen K K := by
    refine ⟨subset_rfl, fun 𝒰 ho hc ↦ ?_⟩
    rw [sUnion_eq_biUnion] at hc
    obtain ⟨I, hi, hf, hcov⟩ := hk.elim_finite_subcover_image ho hc
    exact ⟨I, hi, hf, by rwa [sUnion_eq_biUnion]⟩
  refine isCompact_iff_finite_subcover.mpr fun {ι} U hu hcov ↦ ?_
  rw [← sUnion_range] at hcov
  obtain ⟨J, hj, hfin, hsub⟩ := (wayBelow_block (F := F) hh).2 (U '' univ)
    (by rintro _ ⟨i, _, rfl⟩; exact hu i) (by simpa using hcov)
  obtain ⟨I, _, hi, rfl⟩ := hfin.exists_subset_finite_image_eq hj
  exact ⟨hi.toFinset, by simpa [sUnion_image] using hsub⟩

private theorem compact_preimage {K : Set X} (hk : IsCompact K) : IsCompact (fst ⁻¹' K) := by
  simpa [block] using compact_block hk ∅

private theorem isSaturated_preimage {K : Set X} (hk : IsSaturated K) :
    IsSaturated (fst ⁻¹' K) := by
  apply isSaturated_iff_forall_specLE.mpr
  intro a ha b hab
  apply isSaturated_iff_forall_specLE.mp hk (fst a) ha (fst b)
  exact specLE_iff_forall_isOpen.mpr fun U hu ↦
    specLE_iff_forall_isOpen.mp hab _ (isOpen_fst_preimage hu)

private theorem compact_of_preimage {K : Set X} (hk : IsCompact (fst ⁻¹' K)) : IsCompact K := by
  have hsur : Function.Surjective (fst : AlexandroffDuplicate X → X) :=
    fun x ↦ ⟨inner x, rfl⟩
  simpa [image_preimage_eq _ hsur] using hk.image continuous_fst

/-- Coherence of the duplicate implies coherence of the base. -/
theorem reflectCoherentSpace (h : CoherentSpace (AlexandroffDuplicate X)) : CoherentSpace X where
  isCompact_inter _ _ hk hs hl ht :=
    compact_of_preimage (h.isCompact_inter _ _ (compact_preimage hk) (isSaturated_preimage hs)
      (compact_preimage hl) (isSaturated_preimage ht))

/-- A duplicate is compact exactly when its base is. -/
theorem compactSpace_iff : CompactSpace (AlexandroffDuplicate X) ↔ CompactSpace X := by
  rw [← isCompact_univ_iff, ← isCompact_univ_iff]
  exact ⟨compact_of_preimage (K := univ), compact_preimage (K := univ)⟩

/-- Local compactness passes in both directions. -/
theorem locallyCompactSpace_iff :
    LocallyCompactSpace (AlexandroffDuplicate X) ↔ LocallyCompactSpace X := by
  constructor
  · intro h
    constructor
    intro x N hn
    obtain ⟨K, hk, hs, hc⟩ := h.local_compact_nhds (inner x) (fst ⁻¹' N)
      (continuous_fst.continuousAt.preimage_mem_nhds hn)
    refine ⟨fst '' K, ?_, image_subset_iff.mpr hs, hc.image continuous_fst⟩
    exact Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hk)
      fun z hz ↦ ⟨inner z, hz, rfl⟩
  intro h
  constructor
  intro p N hn
  induction p using induction with
  | outer x =>
    exact ⟨_, (isOpen_singleton_outer x).mem_nhds rfl,
      singleton_subset_iff.mpr (mem_of_mem_nhds hn), isCompact_singleton⟩
  | inner x =>
    obtain ⟨W, hwn, hw, hx⟩ := mem_nhds_iff.mp hn
    obtain ⟨U, F, hu, hxu, hf, hsub⟩ := exists_block hw hx
    obtain ⟨K, hk, hku, hc⟩ := h.local_compact_nhds x U (hu.mem_nhds hxu)
    obtain ⟨V, hvk, hv, hxv⟩ := mem_nhds_iff.mp hk
    refine ⟨_, ?_, ?_, compact_block hc F⟩
    · exact Filter.mem_of_superset ((isOpen_block hv hf).mem_nhds (show inner x ∈ block V F from
        ⟨hxv, by simp⟩)) (sdiff_subset_sdiff (preimage_mono hvk) subset_rfl)
    · exact (sdiff_subset_sdiff (preimage_mono hku) subset_rfl).trans (hsub.trans hwn)

private theorem finite_open {W : Set (AlexandroffDuplicate X)} (hw : IsOpen W)
    (hne : W.Nonempty) :
    ∃ A ⊆ W, IsOpen A ∧ A.Nonempty ∧ A.Finite := by
  by_cases h : ∃ x, outer x ∈ W
  · obtain ⟨x, hx⟩ := h
    exact ⟨_, singleton_subset_iff.mpr hx, isOpen_singleton_outer x, singleton_nonempty _,
      finite_singleton _⟩
  obtain ⟨p, hp⟩ := hne
  induction p using induction with
  | outer x => exact (h ⟨x, hp⟩).elim
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hsub⟩ := exists_block hw hp
    have huf : U ⊆ F := by
      intro z hz
      by_contra hn
      exact h ⟨z, hsub ⟨hz, by simpa using hn⟩⟩
    refine ⟨_, hsub, isOpen_block hu hf, ⟨inner x, hx, by simp⟩, (hf.image inner).subset ?_⟩
    intro y hy
    induction y using induction with
    | inner z => exact ⟨z, huf hy.1, rfl⟩
    | outer z => exact (h ⟨z, hsub hy⟩).elim

/-- Every Alexandroff duplicate is Baire, regardless of separation assumptions. -/
theorem baireSpace : BaireSpace (AlexandroffDuplicate X) where
  baire_property f ho hd := by
    apply dense_iff_inter_open.mpr
    intro W hw hne
    obtain ⟨A, ha, hao, han, haf⟩ := finite_open hw hne
    let S := {B | B ⊆ A ∧ IsOpen B ∧ B.Nonempty}
    have hs : S.Finite := haf.powerset.subset fun _ h ↦ h.1
    obtain ⟨B, ⟨hb, hbo, hbn⟩, hm⟩ := hs.exists_minimal ⟨A, subset_rfl, hao, han⟩
    obtain ⟨x, hx⟩ := hbn
    refine ⟨x, ha (hb hx), mem_iInter.mpr fun n ↦ ?_⟩
    have hn : B ∩ f n ∈ S :=
      ⟨inter_subset_left.trans hb, hbo.inter (ho n), dense_iff_inter_open.mp (hd n) B hbo ⟨x, hx⟩⟩
    exact (hm hn inter_subset_left hx).2
/-- Duplicating the points preserves and reflects core compactness. -/
theorem coreCompactSpace_iff :
    CoreCompactSpace (AlexandroffDuplicate X) ↔ CoreCompactSpace X := by
  constructor
  · intro h
    exact coreCompactSpace_of_retract inner fst continuous_inner continuous_fst (fun _ ↦ rfl)
  intro h
  constructor
  intro W hw p hp
  induction p using induction with
  | outer x =>
    refine ⟨_, isOpen_singleton_outer x, rfl, singleton_subset_iff.mpr hp, fun 𝒰 _ hc ↦ ?_⟩
    obtain ⟨O, ho, hx⟩ := hc hp
    exact ⟨{O}, singleton_subset_iff.mpr ho, finite_singleton _,
      by simpa using hx⟩
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hsub⟩ := exists_block hw hp
    obtain ⟨V, hv, hxv, hway⟩ := h.exists_wayBelowOpen U hu x hx
    exact ⟨_, isOpen_block hv hf, ⟨hxv, by simp⟩, WayBelowOpen.mono subset_rfl
      (wayBelow_block hway) hsub⟩

/-- The inner copy is closed. -/
theorem closedInnerEmbedding : IsClosedEmbedding (inner : X → AlexandroffDuplicate X) where
  toIsEmbedding := innerEmbedding
  isClosed_range := by
    apply isOpen_compl_iff.mp
    apply isOpen_iff_forall_mem_open.mpr
    intro p hp
    induction p using induction with
    | inner x => exact (hp ⟨x, rfl⟩).elim
    | outer x => exact ⟨_, singleton_subset_iff.mpr hp, isOpen_singleton_outer x, rfl⟩

/-- A compact open basis passes in both directions. -/
theorem prespectralSpace_iff :
    PrespectralSpace (AlexandroffDuplicate X) ↔ PrespectralSpace X := by
  constructor
  · intro h
    exact PrespectralSpace.of_isClosedEmbedding inner closedInnerEmbedding
  intro h
  constructor
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1) fun p W hp hw ↦ ?_
  induction p using induction with
  | outer x =>
    exact ⟨_, ⟨isOpen_singleton_outer x, isCompact_singleton⟩, rfl, singleton_subset_iff.mpr hp⟩
  | inner x =>
    obtain ⟨U, F, hu, hx, hf, hsub⟩ := exists_block hw hp
    obtain ⟨V, ⟨hv, hc⟩, hxv, hvu⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hx hu
    exact ⟨_, ⟨isOpen_block hv hf, compact_block hc F⟩, ⟨hxv, by simp⟩,
      (sdiff_subset_sdiff (preimage_mono hvu) subset_rfl).trans hsub⟩

omit [TopologicalSpace X] in
/-- Countability passes in both directions. -/
theorem countable_iff : Countable (AlexandroffDuplicate X) ↔ Countable X :=
  ⟨fun _ ↦ (show Function.Injective (inner : X → AlexandroffDuplicate X) from
    fun _ _ ↦ inner_inj.mp).countable, fun _ ↦ inferInstanceAs (Countable (X × Bool))⟩

/-- T₁ passes in both directions. -/
theorem t1Space_iff : T1Space (AlexandroffDuplicate X) ↔ T1Space X := by
  constructor
  · intro h
    exact innerEmbedding.t1Space
  intro h
  constructor
  intro p
  induction p using induction with
  | outer x => exact (isClopen_singleton_outer x).1
  | inner x =>
    simpa [image_singleton] using closedInnerEmbedding.isClosedMap _ (isClosed_singleton (x := x))

/-- Hausdorffness passes in both directions. -/
theorem t2Space_iff : T2Space (AlexandroffDuplicate X) ↔ T2Space X :=
  ⟨fun _ ↦ innerEmbedding.t2Space, fun _ ↦ inferInstance⟩

/-- First countability of the duplicate implies first countability of the base. -/
theorem reflectFirstCountableTopology (h : FirstCountableTopology (AlexandroffDuplicate X)) :
    FirstCountableTopology X := innerEmbedding.firstCountableTopology

omit [TopologicalSpace X] in
/-- Duplicating a nonempty space gives a nonempty space. -/
instance nonempty [Nonempty X] : Nonempty (AlexandroffDuplicate X) :=
  ⟨inner (Classical.arbitrary X)⟩

omit [TopologicalSpace X] in
/-- A duplicate of a nonempty space contains two distinct points. -/
theorem nontrivial [Nonempty X] : Nontrivial (AlexandroffDuplicate X) :=
  let x := Classical.arbitrary X
  ⟨inner x, outer x, inner_ne_outer _ _⟩
/-- T₀ passes in both directions. -/
theorem t0Space_iff : T0Space (AlexandroffDuplicate X) ↔ T0Space X := by
  constructor
  · intro h
    exact innerEmbedding.t0Space
  intro h
  apply (t0Space_iff_inseparable _).mpr
  intro p q hpq
  induction p using induction with
  | outer x => exact (show q = outer x from
      (hpq.mem_open_iff (isOpen_singleton_outer x)).mp rfl).symm
  | inner x =>
    induction q using induction with
    | inner y => exact inner_inj.mpr (hpq.map continuous_fst).eq
    | outer y => exact (hpq.mem_open_iff (isOpen_singleton_outer y)).mpr rfl

/-- Weak local compactness passes in both directions. -/
theorem weaklyLocallyCompactSpace_iff :
    WeaklyLocallyCompactSpace (AlexandroffDuplicate X) ↔ WeaklyLocallyCompactSpace X := by
  constructor
  · intro h
    constructor
    intro x
    obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds (inner x)
    exact ⟨_, hc.image continuous_fst,
      Filter.mem_of_superset (continuous_inner.continuousAt.preimage_mem_nhds hk)
        fun z hz ↦ ⟨inner z, hz, rfl⟩⟩
  intro h
  constructor
  intro p
  obtain ⟨K, hc, hk⟩ := h.exists_compact_mem_nhds (fst p)
  exact ⟨_, compact_preimage hc, continuous_fst.continuousAt.preimage_mem_nhds hk⟩
end TopologyByExample.AlexandroffDuplicate
