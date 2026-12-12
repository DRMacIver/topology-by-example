/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.DerivedSet
public import TopologyByExample.Spaces.OmegaOne
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.UniqueSequentialLimits

/-!
# Two points at infinity with neighbourhoods defined by finite derived sets

Adjoin two points to the countable ordinals. A neighbourhood of either contains
the complement of a closed set with only finitely many accumulation points.
The resulting compact space has countable tightness and unique sequential limits.
It fails coherence and local compactness.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The ordinal half-line with two extra points. -/
inductive RankExtension
  /-- A countable ordinal. -/
  | pt (α : OmegaOne)
  /-- One of the two points at infinity. -/
  | apex (i : Bool)

namespace RankExtension

private theorem finite_derived_of_finite {s : Set OmegaOne} (hs : s.Finite) :
    (derivedSet s).Finite :=
  hs.subset ((isClosed_iff_derivedSet_subset s).mp hs.isClosed)

/-- A closed set of countable ordinals with finite derived set is compact. Outside
a bounded clopen set containing its accumulation points, only finitely many points remain. -/
theorem compact_of_finite_derived {s : Set OmegaOne} (hs : IsClosed s)
    (hf : (derivedSet s).Finite) : IsCompact s := by
  obtain ⟨a, ha⟩ := hf.bddAbove
  have hfin : (s \ Iic a).Finite := by
    by_contra hi
    obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
      (subset_univ _) hi
    have hx' := derivedSet_subset_closure _ (show x ∈ derivedSet (s \ Iic a) from hx)
    rw [(hs.sdiff (OmegaOne.isOpen_Iic a)).closure_eq] at hx'
    exact hx'.2 (ha (derivedSet_mono _ s sdiff_subset hx))
  have h := ((OmegaOne.isCompact_Iic a).inter_left hs).union hfin.isCompact
  rwa [inter_union_sdiff] at h

private theorem infinite_derived : (derivedSet (univ : Set OmegaOne)).Infinite :=
  fun h ↦ OmegaOne.not_compactSpace (isCompact_univ_iff.mp (compact_of_finite_derived
    isClosed_univ h))

/-- A convergent sequence and its limit have at most one accumulation point. -/
theorem finite_derived_sequence {v : ℕ → OmegaOne} {x : OmegaOne}
    (hv : Tendsto v atTop (𝓝 x)) : (derivedSet (insert x (range v))).Finite := by
  refine (finite_singleton x).subset fun y hy ↦ ?_
  by_contra hne
  obtain ⟨U, V, hU, hV, hyU, hxV, hd⟩ := t2_separation (show y ≠ x from hne)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hv.eventually (hV.eventually_mem hxV))
  apply Set.Infinite.of_accPt ((mem_derivedSet.mp hy).nhds_inter (hU.mem_nhds hyU))
  refine ((finite_lt_nat N).image v).subset ?_
  rintro z ⟨hz, rfl | ⟨n, rfl⟩⟩
  · exact (disjoint_left.mp hd hz hxV).elim
  exact ⟨n, lt_of_not_ge fun hn ↦ disjoint_left.mp hd hz (hN n hn), rfl⟩

instance : TopologicalSpace RankExtension where
  IsOpen U := IsOpen (pt ⁻¹' U) ∧ ∀ i, apex i ∈ U → (derivedSet (pt ⁻¹' U)ᶜ).Finite
  isOpen_univ := by
    simp only [preimage_univ, compl_univ]
    exact ⟨isOpen_univ, fun _ _ ↦ finite_derived_of_finite finite_empty⟩
  isOpen_inter U V hu hv := by
    refine ⟨hu.1.inter hv.1, fun i hi ↦ ?_⟩
    rw [preimage_inter, compl_inter, derivedSet_union]
    exact (hu.2 i hi.1).union (hv.2 i hi.2)
  isOpen_sUnion S hs := by
    constructor
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hs U hU).1
    intro i hi
    obtain ⟨U, hU, hu⟩ := mem_sUnion.mp hi
    exact ((hs U hU).2 i hu).subset
      (derivedSet_mono _ _ (compl_subset_compl.mpr (preimage_mono (subset_sUnion_of_mem hU))))

private theorem pt_injective : Function.Injective pt := fun _ _ ↦ pt.inj

/-- The ordinal half-line is open and has its original topology. -/
theorem openEmbedding_pt : IsOpenEmbedding pt := by
  refine .of_continuous_injective_isOpenMap (continuous_def.mpr fun _ h ↦ h.1) pt_injective ?_
  intro s hs
  refine ⟨by rwa [preimage_image_eq _ pt_injective], ?_⟩
  rintro i ⟨x, _, he⟩
  cases he

private theorem closed_image {A : Set OmegaOne} (ha : IsClosed A)
    (hf : (derivedSet A).Finite) : IsClosed (pt '' A) := by
  apply isOpen_compl_iff.mp
  constructor <;> rw [preimage_compl, preimage_image_eq _ pt_injective]
  · exact ha.isOpen_compl
  · rw [compl_compl]
    exact fun _ _ ↦ hf

private theorem closed_apex (i : Bool) : IsClosed {apex i} := by
  apply isOpen_compl_iff.mp
  have he : pt ⁻¹' ({apex i}ᶜ : Set RankExtension) = univ := by ext; simp
  constructor <;> rw [he]
  · exact isOpen_univ
  · rw [compl_univ]
    exact fun _ _ ↦ finite_derived_of_finite finite_empty

instance : T1Space RankExtension where
  t1 x := by
    cases x with
    | apex i => exact closed_apex i
    | pt a =>
      rw [← image_singleton]
      exact closed_image isClosed_singleton (finite_derived_of_finite (finite_singleton a))

private def sheet (i : Bool) : Set RankExtension := insert (apex i) (range pt)

private theorem open_sheet (i : Bool) : IsOpen (sheet i) := by
  have he : sheet i = {apex (!i)}ᶜ := by
    ext x
    cases x <;> cases i <;> simp [sheet]
  rw [he]
  exact (closed_apex _).isOpen_compl

/-- Either apex together with the ordinals forms a compact open subspace. -/
theorem compact_sheet (i : Bool) : IsCompact (insert (apex i) (range pt)) := by
  classical
  refine isCompact_iff_finite_subcover.mpr fun {ι} U ho hcov ↦ ?_
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcov (mem_insert _ _))
  have hc := (compact_of_finite_derived (ho j).1.isClosed_compl ((ho j).2 i hj)).image
    openEmbedding_pt.continuous
  obtain ⟨t, ht⟩ := hc.elim_finite_subcover U ho
    ((image_subset_range _ _).trans ((subset_insert _ _).trans hcov))
  refine ⟨insert j t, fun z hz ↦ ?_⟩
  by_cases hu : z ∈ U j
  · exact mem_biUnion (Finset.mem_insert_self _ _) hu
  obtain ⟨x, rfl⟩ := hz.resolve_left (by rintro rfl; exact hu hj)
  obtain ⟨k, hk, hkx⟩ := mem_iUnion₂.mp (ht ⟨x, hu, rfl⟩)
  exact mem_biUnion (Finset.mem_insert_of_mem hk) hkx

/-- The two compact sheets cover the space. -/
theorem compactSpace : CompactSpace RankExtension := by
  have he : univ = sheet true ∪ sheet false := by
    ext x
    cases x with
    | pt a => simp [sheet]
    | apex i => cases i <;> simp [sheet]
  rw [← isCompact_univ_iff, he]
  exact (compact_sheet _).union (compact_sheet _)

/-- The compact open sheets intersect in the noncompact ordinal half-line. -/
theorem not_coherentSpace : ¬CoherentSpace RankExtension := by
  intro h
  have he : sheet true ∩ sheet false = range pt := by
    ext x
    cases x with
    | pt a => simp [sheet]
    | apex i => cases i <;> simp [sheet]
  have hc := h.isCompact_inter _ _ (compact_sheet _) (IsOpen.isSaturated (open_sheet true))
    (compact_sheet _) (IsOpen.isSaturated (open_sheet false))
  change IsCompact (sheet true ∩ sheet false) at hc
  rw [he, ← image_univ] at hc
  exact OmegaOne.not_compactSpace (isCompact_univ_iff.mp
    (openEmbedding_pt.isEmbedding.isCompact_iff.mpr hc))

private theorem closed_sequence {v : ℕ → OmegaOne} {x : OmegaOne}
    (hv : Tendsto v atTop (𝓝 x)) : IsClosed (pt '' insert x (range v)) :=
  closed_image hv.isCompact_insert_range.isClosed (finite_derived_sequence hv)

private theorem eventually_apex {u : ℕ → RankExtension} {i : Bool}
    (hu : Tendsto u atTop (𝓝 (apex i))) : ∀ᶠ n in atTop, u n = apex i := by
  by_contra he
  have hf := (not_eventually.mp he).and_eventually
    (hu.eventually ((open_sheet i).eventually_mem (mem_insert _ _)))
  obtain ⟨φ, hφ, h⟩ := frequently_iff_seq_forall.mp hf
  choose v hv using fun n ↦ (h n).2.resolve_left (h n).1
  obtain ⟨x, ψ, hψ, ht⟩ := SeqCompactSpace.tendsto_subseq v
  have hm := (closed_sequence ht).mem_of_tendsto (hu.comp (hφ.comp hψ.tendsto_atTop))
    (.of_forall fun n ↦ ⟨v (ψ n), mem_insert_of_mem _ (mem_range_self n), hv (ψ n)⟩)
  obtain ⟨_, _, he⟩ := hm
  cases he

/-- Sequences converging to either apex are eventually equal to it, and limits
inside the ordinal half-line are unique by Hausdorffness. -/
theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace RankExtension where
  eq_of_tendsto {u x y} hx hy := by
    cases x with
    | apex i => exact ((closed_apex i).mem_of_tendsto hy (eventually_apex hx) :
        y = apex i).symm
    | pt a =>
      cases y with
      | apex i => exact (closed_apex i).mem_of_tendsto hx (eventually_apex hy)
      | pt b =>
        obtain ⟨N, hN⟩ := eventually_atTop.mp
          (hx.eventually (openEmbedding_pt.isOpen_range.eventually_mem (mem_range_self a)))
        choose v hv using fun n ↦ hN (n + N) (Nat.le_add_left _ _)
        have ht (c) (h : Tendsto u atTop (𝓝 (pt c))) : Tendsto v atTop (𝓝 c) :=
          openEmbedding_pt.isEmbedding.tendsto_nhds_iff.mpr
            ((h.comp (tendsto_add_atTop_nat N)).congr fun n ↦ (hv n).symm)
        exact congrArg pt (tendsto_nhds_unique (ht _ hx) (ht _ hy))

private theorem closed_trace {K : Set RankExtension} (hc : IsCompact K) :
    IsClosed (pt ⁻¹' K) := by
  refine IsSeqClosed.isClosed fun v x hv hx ↦ ?_
  have hi := hc.inter_right (closed_sequence hx)
  have hh := openEmbedding_pt.isInducing.isCompact_preimage' hi
    (inter_subset_right.trans (image_subset_range _ _))
  rw [preimage_inter, preimage_image_eq _ pt_injective] at hh
  exact (hh.isClosed.mem_of_tendsto hx
    (.of_forall fun n ↦ ⟨hv n, mem_insert_of_mem _ (mem_range_self n)⟩)).1

/-- A compact neighbourhood of an apex cannot avoid an accumulation point
of the set of limit ordinals. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace RankExtension := by
  intro h
  obtain ⟨x, _, hx⟩ := CountablyCompactSpace.isCountablyCompact_univ.exists_accPt_of_infinite
    (subset_univ _) infinite_derived
  obtain ⟨K, hK, hp, hsub⟩ := exists_compact_subset
    (isClosed_singleton (x := pt x)).isOpen_compl
    (show apex true ∈ ({pt x} : Set RankExtension)ᶜ by simp)
  have hW := (closed_trace hK).isOpen_compl
  have hWx : x ∈ (pt ⁻¹' K)ᶜ := fun hk ↦ hsub hk rfl
  have hio : IsOpen (interior K) := isOpen_interior
  have hf := (hio.2 true hp).subset
    (derivedSet_mono _ _ (compl_subset_compl.mpr (preimage_mono interior_subset)))
  apply Set.Infinite.of_accPt (hx.nhds_inter (hW.mem_nhds hWx))
  refine hf.subset fun y hy ↦ ?_
  have ha := (mem_derivedSet.mp hy.2).nhds_inter (hW.mem_nhds hy.1)
  rw [inter_univ] at ha
  exact ha

private theorem countable_of_infinite_derived {A : Set OmegaOne}
    (hd : (derivedSet A).Infinite) :
    ∃ D ⊆ A, D.Countable ∧ (derivedSet D).Infinite := by
  obtain ⟨S, hS, hc, hi⟩ := hd.exists_subset_countable_infinite
  have : Countable S := hc.to_subtype
  have hm (x : S) : x.val ∈ closure (A \ {x.val}) :=
    mem_closure_iff_clusterPt.mpr (accPt_principal_iff_clusterPt.mp (hS x.property))
  choose v hv ht using fun x : S ↦ mem_closure_iff_seq_limit.mp (hm x)
  let D := ⋃ x : S, range (v x)
  refine ⟨D, iUnion_subset fun x ↦ range_subset_iff.mpr fun n ↦ (hv x n).1,
    countable_iUnion fun _ ↦ countable_range _, hi.mono ?_⟩
  intro a ha
  let x : S := ⟨a, ha⟩
  exact accPt_principal_iff_clusterPt.mpr (mem_closure_iff_clusterPt.mp
    (mem_closure_of_tendsto (ht x) (.of_forall fun n ↦
      ⟨mem_iUnion_of_mem x (mem_range_self n), (hv x n).2⟩)))

/-- Countably many sequences suffice to preserve infinitely many accumulation
points, which is what forces an apex into the closure. -/
theorem countablyTightSpace : CountablyTightSpace RankExtension where
  out A x hx := by
    cases x with
    | pt a =>
      have hm : a ∈ closure (pt ⁻¹' A) := by
        rw [← openEmbedding_pt.isOpenMap.preimage_closure_eq_closure_preimage
          openEmbedding_pt.continuous]
        exact hx
      obtain ⟨v, hv, ht⟩ := mem_closure_iff_seq_limit.mp hm
      exact ⟨range (pt ∘ v), range_subset_iff.mpr hv, countable_range _,
        mem_closure_of_tendsto ((openEmbedding_pt.continuous.tendsto a).comp ht)
          (.of_forall fun n ↦ mem_range_self n)⟩
    | apex i =>
      by_cases hm : apex i ∈ A
      · exact ⟨_, singleton_subset_iff.mpr hm, countable_singleton _, subset_closure rfl⟩
      have hd : (derivedSet (pt ⁻¹' A)).Infinite := by
        intro hf
        have hc := closed_image (isClosed_closure (s := pt ⁻¹' A)) (by rwa [derivedSet_closure])
        have hsub : A ⊆ pt '' closure (pt ⁻¹' A) ∪ {apex (!i)} := by
          rintro (a | j) ha
          · exact Or.inl ⟨a, subset_closure ha, rfl⟩
          have hne : j ≠ i := by rintro rfl; contradiction
          cases i <;> cases j <;> simp_all
        have h := closure_minimal hsub (hc.union (closed_apex _)) hx
        cases i <;> simp at h
      obtain ⟨D, hs, hc, hi⟩ := countable_of_infinite_derived hd
      refine ⟨pt '' D, image_subset_iff.mpr hs, hc.image _, mem_closure_iff.mpr ?_⟩
      intro U hU hu
      by_contra hn
      exact hi ((hU.2 i hu).subset
        (derivedSet_mono D _ fun a ha hpt ↦ hn ⟨pt a, hpt, a, ha, rfl⟩))

end RankExtension
end TopologyByExample
