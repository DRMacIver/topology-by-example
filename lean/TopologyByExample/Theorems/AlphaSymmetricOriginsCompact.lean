/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaSymmetricOrigins
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.UniqueSequentialLimits
import TopologyByExample.Theorems.CoherentTotallyDisconnected
import all TopologyByExample.Theorems.AlphaProperties
import Mathlib.Analysis.Real.Cardinality

/-!
# Compactness in the family of lines

A compact set has compact traces, and every nonempty open set covers it outside
finitely many lines. These two conditions characterize compactness and pass to
finite nonempty intersections. An infinite converging family of origins gives
a cofinite subspace witnessing failure of well-filteredness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.Alpha.OriginLines

variable {X : Type} [TopologicalSpace X] {x : X}

/-- Adding an entire line to a nonempty open set preserves openness. -/
theorem isOpen_add_row {U : Set (OriginLines x)} (hu : IsOpen U) (hn : U.Nonempty) (a : X) :
    IsOpen {p : OriginLines x | p.idx = a ∨ p ∈ U} := by
  refine ⟨fun b ↦ ?_, fun _ A ha ↦ ?_⟩
  · by_cases h : b = a
    · simp [row, h]
    simpa [row, h, preimage] using hu.1 b
  obtain ⟨V, hv, hf⟩ := hu.2 hn A ha
  exact ⟨V, hv, hf.subset fun _ h ↦ ⟨h.1, fun h' ↦ h.2 fun _ ht ↦ Or.inr (h' ht)⟩⟩

/-- A compact set is compact on each line. Every nonempty open set must cover
its traces on all but finitely many lines. These conditions also suffice. -/
theorem isCompact_iff {K : Set (OriginLines x)} :
    IsCompact K ↔ (∀ a, IsCompact (row a ⁻¹' K)) ∧
      ∀ U, IsOpen U → U.Nonempty → (idx '' (K \ U)).Finite := by
  constructor
  · intro h
    refine ⟨fun a ↦ (embedding_row a).isCompact_preimage h, fun U hu hn ↦ ?_⟩
    obtain ⟨F, hf⟩ := h.elim_finite_subcover _ (isOpen_add_row hu hn)
      (fun p _ ↦ mem_iUnion.mpr ⟨p.idx, Or.inl rfl⟩)
    refine F.finite_toSet.subset ?_
    rintro _ ⟨p, hp, rfl⟩
    obtain ⟨a, ha, he | hu'⟩ := mem_iUnion₂.mp (hf hp.1)
    · exact he.symm ▸ ha
    exact (hp.2 hu').elim
  rintro ⟨hk, hf⟩
  rcases K.eq_empty_or_nonempty with rfl | ⟨p, hp⟩
  · exact isCompact_empty
  classical
  refine isCompact_iff_finite_subcover.mpr fun {_} U hu h ↦ ?_
  obtain ⟨i, hi⟩ := mem_iUnion.mp (h hp)
  have ht := (hf _ (hu i) ⟨p, hi⟩).isCompact_biUnion
    (f := fun a ↦ (row a : ℝ → OriginLines x) '' (row a ⁻¹' K)) fun a _ ↦
      (hk a).image (embedding_row a).continuous
  obtain ⟨F, hF⟩ := ht.elim_finite_subcover U hu
    ((iUnion₂_subset fun _ _ ↦ image_preimage_subset _ _).trans h)
  refine ⟨insert i F, fun q hq ↦ ?_⟩
  by_cases hq' : q ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, hq'⟩
  obtain ⟨j, hj, hj'⟩ := mem_iUnion₂.mp (hF (mem_iUnion₂.mpr
    ⟨q.idx, mem_image_of_mem _ ⟨hq, hq'⟩, q.val, hq, rfl⟩))
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, hj'⟩

/-- Intersecting compact sets preserves both parts of the compactness criterion. -/
theorem coherent : CoherentSpace (OriginLines x) := by
  constructor
  intro K L hk _ hl _
  obtain ⟨hk', hf⟩ := isCompact_iff.mp hk
  obtain ⟨hl', -⟩ := isCompact_iff.mp hl
  exact isCompact_iff.mpr ⟨fun a ↦ (hk' a).inter (hl' a), fun U hu hn ↦
    (hf U hu hn).subset (image_mono (sdiff_subset_sdiff inter_subset_left Subset.rfl))⟩

variable {A : Set X}

/-- Every subset of the indicated set of origins is compact. -/
theorem isCompact_of_origins (ha : Converges x A) {K : Set (OriginLines x)}
    (hk : K ⊆ origin '' A) : IsCompact K := by
  refine isCompact_iff.mpr ⟨fun a ↦ ?_, fun U hu hn ↦ ?_⟩
  · refine ((finite_singleton (0 : ℝ)).subset ?_).isCompact
    intro r hr
    obtain ⟨b, -, h⟩ := hk hr
    exact (congrArg val h).symm
  obtain ⟨p, hp⟩ := hn
  exact (((converges_origin ha p) _ (hu.mem_nhds hp)).subset
    (sdiff_subset_sdiff hk Subset.rfl)).image _

/-- The cofinite subsets of an infinite convergent set of origins form a filtered
family of compact saturated sets with empty intersection. -/
theorem not_wellFiltered [Countable X] (hi : A.Infinite) (ha : Converges x A) :
    ¬WellFilteredSpace (OriginLines x) := by
  intro h
  have : Develop.Symmetrizable (OriginLines x) := symmetrizable
  have : T1Space (OriginLines x) := Develop.t1
  let S : Set (OriginLines x) := origin '' A
  have hs : S.Infinite := hi.image (show Injective (origin : X → OriginLines x)
    from fun _ _ he ↦ congrArg idx he).injOn
  let 𝒦 := {K | K ⊆ S ∧ (S \ K).Finite}
  have hn : 𝒦.Nonempty := ⟨S, Subset.rfl, by simp⟩
  have hd : DirectedOn (· ⊇ ·) 𝒦 := by
    intro K hk L hl
    refine ⟨K ∩ L, ⟨inter_subset_left.trans hk.1, ?_⟩, inter_subset_left, inter_subset_right⟩
    rw [sdiff_inter]
    exact hk.2.union hl.2
  have he : ⋂₀ 𝒦 ⊆ ∅ := by
    intro p hp
    have hm : S \ {p} ∈ 𝒦 :=
      ⟨sdiff_subset, by rw [sdiff_sdiff_right_self]; exact (finite_singleton _).inter_of_right _⟩
    exact ((mem_sInter.mp hp _ hm).2 rfl).elim
  obtain ⟨K, hk, hk'⟩ := h.exists_subset_of_sInter_subset 𝒦 hn hd (fun _ hm ↦
    ⟨isCompact_of_origins ha hm.1, CoherentTotallyDisconnected.isSaturated_of_t1 _⟩)
    ∅ isOpen_empty he
  exact hs (hk.2.of_sdiff (finite_empty.subset hk'))

omit [TopologicalSpace X] in
/-- An infinite set of indices gives infinitely many distinct origins. -/
theorem infinite_origin (hi : A.Infinite) : ((origin : X → OriginLines x) '' A).Infinite :=
  hi.image (show Injective (origin : X → OriginLines x)
    from fun _ _ he ↦ congrArg idx he).injOn

/-- One infinite family of origins suffices for hyperconnectedness. -/
theorem hyperconnected (hi : A.Infinite) (ha : Converges x A) :
    PreirreducibleSpace (OriginLines x) := by
  refine PreirreducibleSpace.of_forall_nonempty_inter ?_
  rintro U V hu hv ⟨p, hp⟩ ⟨q, hq⟩
  have h := ((converges_origin ha p) _ (hu.mem_nhds hp)).union
    ((converges_origin ha q) _ (hv.mem_nhds hq))
  rw [← sdiff_inter] at h
  obtain ⟨r, hr, hr'⟩ := (infinite_origin hi).exists_notMem_finite h
  exact ⟨r, by_contra fun hn ↦ hr' ⟨hr, hn⟩⟩

/-- The indicated origins meet every open set. -/
theorem dense_origin (hi : A.Infinite) (ha : Converges x A) :
    Dense (range (origin : X → OriginLines x)) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hu ⟨p, hp⟩
  obtain ⟨q, hq, hq'⟩ := (infinite_origin hi).exists_notMem_finite
    (converges_origin ha p _ (hu.mem_nhds hp))
  exact ⟨q, by_contra fun h ↦ hq' ⟨hq, h⟩, image_subset_range _ _ hq⟩

/-- The same sequence of origins tends to two different points. -/
theorem not_unique (hi : A.Infinite) (ha : Converges x A) :
    ¬UniqueSequentialLimitsSpace (OriginLines x) := by
  intro h
  let e := (infinite_origin (x := x) hi).natEmbedding _
  let u : ℕ → OriginLines x := fun n ↦ (e n).val
  have ht (p : OriginLines x) : Tendsto u atTop (𝓝 p) := by
    refine tendsto_def.mpr fun U hu ↦ ?_
    have hi' : Injective u := Subtype.val_injective.comp e.injective
    have hf := ((converges_origin ha p U hu).preimage hi'.injOn).eventually_cofinite_notMem
    rw [Nat.cofinite_eq_atTop] at hf
    exact hf.mono fun n hn ↦ by_contra fun h' ↦ hn ⟨(e n).property, h'⟩
  exact zero_ne_one (congrArg val (h.eq_of_tendsto (ht (row x 0)) (ht (row x 1))))

/-- There are nonconstant paths in individual lines. -/
theorem not_totallyPathDisconnected : ¬TotallyPathDisconnectedSpace (OriginLines x) := by
  intro h
  exact zero_ne_one (congrArg val (h.eq_of_joined _ _
    ((PathConnectedSpace.joined (0 : ℝ) 1).map (embedding_row x).continuous)))

open Cardinal hiding univ

omit [TopologicalSpace X] in
/-- A countable family of real lines has size continuum. -/
theorem cardinality [Countable X] : #(OriginLines x) = 𝔠 := by
  let f : X × ℝ → OriginLines x := fun p ↦ row p.1 p.2
  have hf : Surjective f := fun p ↦ ⟨(p.idx, p.val), rfl⟩
  refine le_antisymm ((mk_le_of_surjective hf).trans ?_) ?_
  · rw [mk_prod, lift_id, lift_id, mk_real]
    exact (mul_le_mul' (mk_le_aleph0.trans aleph0_le_continuum) le_rfl).trans
      (mul_eq_self aleph0_le_continuum).le
  · exact mk_real.symm.le.trans (mk_le_of_injective
      (show Injective (row x : ℝ → OriginLines x) from fun _ _ he ↦ congrArg val he))

/-- Every nonempty open set contains an interval on one of the lines. -/
theorem uncountable_open {U : Set (OriginLines x)} (hu : IsOpen U) (hn : U.Nonempty) :
    ¬U.Countable := by
  rintro hc
  obtain ⟨⟨a, r⟩, hr⟩ := hn
  obtain ⟨b, c, ⟨hb, hc'⟩, ht⟩ := mem_nhds_iff_exists_Ioo_subset.mp ((hu.1 a).mem_nhds hr)
  have : Countable (Ioo b c) := ((hc.preimage (embedding_row a).injective).mono ht).to_subtype
  exact aleph0_lt_continuum.not_ge ((mk_Ioo_real (hb.trans hc')).symm.le.trans mk_le_aleph0)

/-- Removing countably many points still leaves a hyperconnected subspace with
more than one point. -/
theorem not_countableDispersion (hi : A.Infinite) (ha : Converges x A) :
    ¬HasCountableDispersionSet (OriginLines x) := by
  rintro ⟨D, hd, ht⟩
  have : PreirreducibleSpace (OriginLines x) := hyperconnected hi ha
  have h : IsPreirreducible Dᶜ := by
    rintro U V hu hv ⟨p, -, hp⟩ ⟨q, -, hq⟩
    by_contra hn
    apply uncountable_open (hu.inter hv)
      (nonempty_preirreducible_inter hu hv ⟨p, hp⟩ ⟨q, hq⟩)
    exact hd.mono fun r hr ↦ by_contra fun h' ↦ hn ⟨r, h', hr⟩
  have hf := (ht _ Subset.rfl h.isPreconnected).finite
  exact uncountable_open isOpen_univ univ_nonempty (by simpa using hd.union hf.countable)

end TopologyByExample.Alpha.OriginLines
