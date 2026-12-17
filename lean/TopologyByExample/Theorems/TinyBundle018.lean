/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.SigmaCompact
public import TopologyByExample.Operators.Product
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.SparseTwin028
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CollectionwiseNormal
public import TopologyByExample.Theorems.SparseTwin044
public import TopologyByExample.Theorems.TinyBundle011

/-!
# `TopologyByExample.Theorems.TinyBundle018`

Antichain bundle of 7 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.CountableClosedMetacompactCover
section _Consolidated_001

/-!
# Countable closed covers by countably metacompact subspaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X]

/-- Countable metacompactness is preserved under countable closed covers. -/
theorem countablyMetacompactSpace_of_countable_closed_cover (C : ℕ → Set X)
    (hc : ∀ k, IsClosed (C k)) (hcover : ⋃ k, C k = univ)
    (hmeta : ∀ k, CountablyMetacompactSpace (C k)) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  rcases U.eq_empty_or_nonempty with rfl | hn
  · exact ⟨∅, by simp, hU, fun _ ↦ Set.toFinite _, by simp⟩
  obtain ⟨u, rfl⟩ := hUc.exists_eq_range hn
  have hu i := hUo (u i) (mem_range_self i)
  have hex (x : X) : ∃ i, x ∈ u i := by
    simpa only [sUnion_range, mem_iUnion] using (hU ▸ mem_univ x : x ∈ ⋃₀ range u)
  let v (n : ℕ) := ⋃ i ≤ n, u i
  have hv n : IsOpen (v n) := isOpen_iUnion fun i ↦ isOpen_iUnion fun _ ↦ hu i
  have hm : Monotone v := fun _ _ h _ hx ↦ by
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact mem_iUnion₂.mpr ⟨i, hi.trans h, hxi⟩
  have hpieces (k : ℕ) : ∃ K : ℕ → Set X, (∀ n, IsClosed (K n)) ∧
      (∀ n, K n ⊆ v n) ∧ C k ⊆ ⋃ n, K n := by
    let F (n : ℕ) := ((↑) : C k → X) ⁻¹' (v n)ᶜ
    have hempty : ⋂ n, F n = ∅ := by
      apply eq_empty_iff_forall_notMem.mpr
      intro x hx
      obtain ⟨i, hi⟩ := hex x
      exact (mem_iInter.mp hx i) (mem_iUnion₂.mpr ⟨i, le_rfl, hi⟩)
    let _ := hmeta k
    obtain ⟨G, ho, hFG, hG⟩ := exists_open_supersets_of_countablyMetacompactSpace F
      (fun n ↦ (hv n).isClosed_compl.preimage continuous_subtypeVal)
      (fun _ _ h ↦ preimage_mono (compl_subset_compl.mpr (hm h))) hempty
    refine ⟨fun n ↦ (↑) '' (G n)ᶜ, fun n ↦ (hc k).isClosedEmbedding_subtypeVal.isClosedMap
      _ (ho n).isClosed_compl, ?_, ?_⟩
    · rintro n _ ⟨y, hy, rfl⟩
      exact by_contra fun hh ↦ hy (hFG n hh)
    · intro x hx
      have h : ¬ ∀ n, (⟨x, hx⟩ : C k) ∈ G n := fun hh ↦
        (eq_empty_iff_forall_notMem.mp hG _) (mem_iInter.mpr hh)
      obtain ⟨i, hi⟩ := not_forall.mp h
      exact mem_iUnion.mpr ⟨i, ⟨⟨x,hx⟩, hi, rfl⟩⟩
  choose K hKc hKv hKC using hpieces
  let L (n : ℕ) := ⋃ k ∈ Finset.Iic n, ⋃ j ∈ Finset.Iic n, K k j
  have hLc n : IsClosed (L n) := isClosed_biUnion_finset fun k _ ↦
    isClosed_biUnion_finset fun j _ ↦ hKc k j
  have hLv n : L n ⊆ v n := by
    intro x hx
    obtain ⟨k, _, j, hj, hxj⟩ := by simpa [L] using hx
    exact hm hj (hKv k j hxj)
  have hL (x : X) : ∃ n, x ∈ L n := by
    obtain ⟨k, hk⟩ := mem_iUnion.mp (hcover ▸ mem_univ x : x ∈ ⋃ k, C k)
    obtain ⟨j, hj⟩ := mem_iUnion.mp (hKC k hk)
    exact ⟨max k j, by simpa [L] using
      (show ∃ a ≤ max k j, ∃ b ≤ max k j, x ∈ K a b from
        ⟨k, le_max_left .., j, le_max_right .., hj⟩)⟩
  let W (i : ℕ) := u i \ ⋃ j ∈ Finset.range i, L j
  refine ⟨range W, forall_mem_range.mpr (fun i ↦ (hu i).sdiff
    (isClosed_biUnion_finset fun j _ ↦ hLc j)), ?_, ?_, ?_⟩
  · apply eq_univ_of_forall
    intro x
    let i := Nat.find (hex x)
    refine mem_sUnion_of_mem (show x ∈ W i from ⟨Nat.find_spec (hex x), ?_⟩) (mem_range_self i)
    intro hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
    obtain ⟨k, hkj, hxk⟩ := mem_iUnion₂.mp (hLv _ hxj)
    exact (Nat.find_min' (hex x) hxk).not_gt (hkj.trans_lt (Finset.mem_range.mp hj))
  · intro x
    obtain ⟨n, hn⟩ := hL x
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic n).image W).subset
    rintro _ ⟨⟨_, i, rfl⟩, hxi, rfl⟩
    refine ⟨i, mem_Iic.mpr (le_of_not_gt (fun hi ↦ ?_)), rfl⟩
    exact hxi.2 (mem_iUnion₂.mpr ⟨n, Finset.mem_range.mpr hi, hn⟩)
  · rintro _ ⟨i, rfl⟩
    exact ⟨u i, mem_range_self _, sdiff_subset⟩

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableRemainderMetacompact
section _Consolidated_002

/-!
# Closed refinements with countably many missing points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- Countably many closed subsets subordinate to a countable open cover suffice
for point-finite refinement when only countably many points remain uncovered. -/
theorem pointFinite_refinement_of_countable_closed_refinement_countable_remainder
    {X ι : Type*} [TopologicalSpace X] [T1Space X] [Countable ι]
    (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hU : ⋃ i, U i = univ)
    (F : ι → ℕ → Set X) (hFc : ∀ i n, IsClosed (F i n))
    (hFU : ∀ i n, F i n ⊆ U i) (hR : (⋃ i, ⋃ n, F i n)ᶜ.Countable) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ i, v ⊆ U i := by
  classical
  let R := (⋃ i, ⋃ n, F i n)ᶜ
  let : Countable R := hR.to_subtype
  have hex (x : R) : ∃ i, (x : X) ∈ U i := iUnion_eq_univ_iff.mp hU x
  choose f hf using hex
  let A : (ι × ℕ) ⊕ R → Set X := Sum.elim (fun p ↦ F p.1 p.2) (fun x ↦ {(x : X)})
  let B : (ι × ℕ) ⊕ R → Set X := Sum.elim (fun p ↦ U p.1) (fun x ↦ U (f x))
  have hAc : ∀ j, IsClosed (A j) := by
    rintro (⟨i, n⟩ | x)
    · exact hFc i n
    · exact isClosed_singleton
  have hBo : ∀ j, IsOpen (B j) := by
    rintro (⟨i, n⟩ | x)
    · exact hUo i
    · exact hUo (f x)
  have hAB : ∀ j, A j ⊆ B j := by
    rintro (⟨i, n⟩ | x)
    · exact hFU i n
    · exact singleton_subset_iff.mpr (hf x)
  have hA : ⋃ j, A j = univ := by
    apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ R
    · exact mem_iUnion.mpr ⟨Sum.inr ⟨x, hx⟩, rfl⟩
    · have hx' : x ∈ ⋃ i, ⋃ n, F i n := not_not.mp hx
      obtain ⟨i, n, hn⟩ := mem_iUnion₂.mp hx'
      exact mem_iUnion.mpr ⟨Sum.inl (i, n), hn⟩
  obtain ⟨V, hVo, hV, hVf, hVB⟩ :=
    pointFinite_refinement_of_countable_closed_cover A B hAc hBo hAB hA
  refine ⟨V, hVo, hV, hVf, fun v hv ↦ ?_⟩
  obtain ⟨j, hj⟩ := hVB v hv
  rcases j with ⟨i, n⟩ | x
  · exact ⟨i, hj⟩
  · exact ⟨f x, hj⟩

/-- A closed discrete remainder can be assigned to a countable cover without
losing the existence of a point-finite refinement. -/
theorem pointFinite_refinement_of_countable_closed_refinement_discrete_remainder
    {X ι : Type*} [TopologicalSpace X] [T1Space X] [Countable ι]
    (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hU : ⋃ i, U i = univ)
    (F : ι → ℕ → Set X) (hFc : ∀ i n, IsClosed (F i n))
    (hFU : ∀ i n, F i n ⊆ U i)
    (hRc : IsClosed (⋃ i, ⋃ n, F i n)ᶜ) (hRd : IsDiscrete (⋃ i, ⋃ n, F i n)ᶜ) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ i, v ⊆ U i := by
  let R := (⋃ i, ⋃ n, F i n)ᶜ
  let G (i : ι) : ℕ → Set X
    | 0 => R ∩ U i
    | n + 1 => F i n
  apply pointFinite_refinement_of_countable_closed_refinement_countable_remainder U hUo hU G
  · intro i n
    cases n with
    | zero => exact isClosed_of_subset_discrete_closed inter_subset_left hRd hRc
    | succ n => exact hFc i n
  · intro i n
    cases n with
    | zero => exact inter_subset_right
    | succ n => exact hFU i n
  · have he : ⋃ i, ⋃ n, G i n = univ := by
      apply eq_univ_of_forall
      intro x
      by_cases hx : x ∈ R
      · obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hU x
        exact mem_iUnion₂.mpr ⟨i, 0, hx, hi⟩
      · obtain ⟨i, n, hn⟩ := mem_iUnion₂.mp (not_not.mp hx)
        exact mem_iUnion₂.mpr ⟨i, n + 1, hn⟩
    rw [he, compl_univ]
    exact countable_empty

end TopologyByExample
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.OpenRefinementMetacompact
section _Consolidated_003

/-!
# Metacompactness after refining the topology on an open part

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace Filter
namespace TopologyByExample

/-- A refinement confined to an open metacompact part preserves metacompactness
if every subspace of the original topology is metacompact. -/
theorem metacompactSpace_of_refinement_on_open_part
    {X : Type*} [t : TopologicalSpace X] (h : ∀ S : Set X, MetacompactSpace S)
    (t' : TopologicalSpace X) (hle : t' ≤ t) (D : Set X) (hDo : IsOpen[t'] D)
    (hDm : @MetacompactSpace D (induced Subtype.val t'))
    (hnhds : ∀ x ∉ D, @nhds X t' x = @nhds X t x) : @MetacompactSpace X t' := by
  classical
  let : TopologicalSpace X := t
  refine @MetacompactSpace.mk X t' ?_
  intro U hUo hU
  let A := interior '' U
  have hAo : ∀ a ∈ A, IsOpen a := by
    rintro _ ⟨u, hu, rfl⟩
    exact isOpen_interior
  let : MetacompactSpace (⋃₀ A) := h _
  obtain ⟨B, hBo, hB, hBf, hBA⟩ :=
    exists_pointFinite_refinement_of_metacompact_union A hAo
  let : TopologicalSpace D := TopologicalSpace.induced Subtype.val t'
  let : MetacompactSpace D := hDm
  let e : D → X := Subtype.val
  obtain ⟨C, hCo, hC, hCf, hCU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact @IsOpen.preimage D X _ t' e
        (@continuous_subtypeVal X t' (fun x ↦ x ∈ D)) u (hUo u hu)) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, ⟨u, hu, rfl⟩, hxu⟩)
  refine ⟨B ∪ (image e '' C), ?_, ?_, ?_, ?_⟩
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · exact TopologicalSpace.le_def.mp hle v (hBo v hv)
    · let : TopologicalSpace X := t'
      exact hDo.isOpenEmbedding_subtypeVal.isOpenMap c (hCo c hc)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ D
    · obtain ⟨c, hc, hxc⟩ := mem_sUnion.mp (hC ▸ mem_univ (⟨x, hx⟩ : D))
      exact mem_sUnion.mpr ⟨e '' c, Or.inr ⟨c, hc, rfl⟩, ⟨⟨x, hx⟩, hxc, rfl⟩⟩
    · obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
      have hn : u ∈ @nhds X t x := by
        rw [← hnhds x hx]
        exact @IsOpen.mem_nhds X t' x u (hUo u hu) hxu
      have hxA : x ∈ ⋃₀ A := mem_sUnion.mpr
        ⟨interior u, ⟨u, hu, rfl⟩, mem_interior_iff_mem_nhds.mpr hn⟩
      obtain ⟨b, hb, hxb⟩ := mem_sUnion.mp (hB ▸ hxA)
      exact mem_sUnion.mpr ⟨b, Or.inl hb, hxb⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ D
    · apply (((hBf x).image Subtype.val).union
        (((hCf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact Or.inl ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, hyc, hyx⟩ := hxv
        have hy : y = (⟨x, hx⟩ : D) := Subtype.ext hyx
        exact Or.inr ⟨c, ⟨⟨c, hc⟩, by simpa [hy] using hyc, rfl⟩, rfl⟩
    · apply ((hBf x).image Subtype.val).subset
      rintro _ ⟨⟨v, hv⟩, hxv, rfl⟩
      rcases hv with hv | ⟨c, hc, rfl⟩
      · exact ⟨⟨v, hv⟩, hxv, rfl⟩
      · obtain ⟨y, _, hyx⟩ := hxv
        exact (hx (hyx ▸ y.property)).elim
  · intro v hv
    rcases hv with hv | ⟨c, hc, rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hBA v hv
      exact ⟨u, hu, hvu.trans interior_subset⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hcu⟩ := hCU c hc
      exact ⟨u, hu, image_subset_iff.mpr hcu⟩

end TopologyByExample
end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.UpperPlaneMetacompactExamples
section _Consolidated_004

/-!
# `TopologyByExample.Theorems.UpperPlaneMetacompactExamples`

Sparse DAG bundle of 2 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.LocallyCompactRemainderMetacompact
section _Consolidated_001

/-!
# Countable metacompactness with a locally compact open part

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A Hausdorff space with a closed discrete remainder and a locally compact,
second-countable open part is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    {X : Type*} [TopologicalSpace X] [T2Space X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D)
    [LocallyCompactSpace (Dᶜ : Set X)] [SecondCountableTopology (Dᶜ : Set X)] :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_closed_gdelta
  intro A hA
  let U : Set (Dᶜ : Set X) := Subtype.val ⁻¹' Aᶜ
  have hU : IsOpen U := hA.isOpen_compl.preimage continuous_subtypeVal
  let : LocallyCompactSpace U := hU.locallyCompactSpace
  have hs : IsSigmaCompact U := isSigmaCompact_iff_sigmaCompactSpace.mpr inferInstance
  have hi : Subtype.val '' U = Aᶜ ∩ Dᶜ := by
    ext x
    simp only [mem_image, Subtype.exists, mem_inter_iff]
    constructor
    · rintro ⟨_, hxD, hxU, rfl⟩
      exact ⟨hxU, hxD⟩
    · rintro ⟨hxA, hxD⟩
      exact ⟨x, hxD, hxA, rfl⟩
  have hs' : IsSigmaCompact (Aᶜ ∩ Dᶜ) := by
    rw [← hi]
    exact hs.image continuous_subtypeVal
  obtain ⟨K, hK, hKU⟩ := hs'
  have he : IsClosed (Aᶜ ∩ D) :=
    isClosed_of_subset_discrete_closed inter_subset_right hDd hDc
  have hG : IsGδ ((Aᶜ ∩ D)ᶜ ∩ ⋂ n, (K n)ᶜ) :=
    he.isOpen_compl.isGδ.inter (IsGδ.iInter_of_isOpen fun n ↦ (hK n).isClosed.isOpen_compl)
  convert hG using 1
  rw [← compl_iUnion, hKU]
  ext x
  simp only [mem_inter_iff, mem_compl_iff]
  tauto

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.UpperPlaneMetacompactExamples
section _Consolidated_002

/-!
# Countable metacompactness of two upper half-plane topologies

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- The Niemytzki plane is countably metacompact. -/
theorem Niemytzki.countablyMetacompactSpace : CountablyMetacompactSpace Niemytzki := by
  let : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).locallyCompactSpace
  let e : {q : ℝ × ℝ // 0 < q.2} ≃ₜ (axisᶜ : Set Niemytzki) :=
    isOpenEmbedding_ofUpper.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_ofUpper)
  let : LocallyCompactSpace (axisᶜ : Set Niemytzki) := e.symm.isOpenEmbedding.locallyCompactSpace
  let : SecondCountableTopology (axisᶜ : Set Niemytzki) :=
    e.symm.isInducing.secondCountableTopology
  exact countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    isClosed_discreteTopology_mk_axis.1
    (isDiscrete_iff_discreteTopology.mpr isClosed_discreteTopology_mk_axis.2.1)

/-- The HalfDisc plane is countably metacompact. -/
theorem HalfDisc.countablyMetacompactSpace : CountablyMetacompactSpace HalfDisc := by
  let : LocallyCompactSpace {q : ℝ × ℝ // 0 < q.2} :=
    (isOpen_lt continuous_const continuous_snd).locallyCompactSpace
  let e : {q : ℝ × ℝ // 0 < q.2} ≃ₜ (axisᶜ : Set HalfDisc) :=
    isOpenEmbedding_ofUpper.isEmbedding.toHomeomorph.trans (Homeomorph.setCongr range_ofUpper)
  let : LocallyCompactSpace (axisᶜ : Set HalfDisc) := e.symm.isOpenEmbedding.locallyCompactSpace
  let : SecondCountableTopology (axisᶜ : Set HalfDisc) :=
    e.symm.isInducing.secondCountableTopology
  exact countablyMetacompactSpace_of_closed_discrete_locallyCompact_compl
    isClosed_discreteTopology_mk_axis.1
    (isDiscrete_iff_discreteTopology.mpr isClosed_discreteTopology_mk_axis.2.1)

end TopologyByExample

end
end _Consolidated_002

end _Consolidated_004

-- Source: TopologyByExample.Theorems.DiscreteOpenRefinements
section _Consolidated_005

/-!
# Discrete open expansions inside prescribed neighbourhoods

Collectionwise normality first gives disjoint expansions. Normality then shrinks
a neighbourhood of their closed union, making the open expansions a discrete
family in the entire ambient space.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- Discrete closed families have discrete open expansions subordinate to any
prescribed open neighbourhoods of their members. -/
theorem CollectionwiseNormalSpace.discrete_open_expansion [CollectionwiseNormalSpace X]
    {ι : Type*} (H O : ι → Set X) (hHc : ∀ i, IsClosed (H i))
    (hH : IsDiscreteFamily H) (hOo : ∀ i, IsOpen (O i)) (hHO : ∀ i, H i ⊆ O i) :
    ∃ W : ι → Set X, (∀ i, IsOpen (W i)) ∧ (∀ i, H i ⊆ W i) ∧
      (∀ i, W i ⊆ O i) ∧ IsDiscreteFamily W := by
  obtain ⟨U, hUo, hHU, hUU⟩ := CollectionwiseNormalSpace.disjoint_open_expansion H hHc hH
  let V (i : ι) := U i ∩ O i
  have hVo i : IsOpen (V i) := (hUo i).inter (hOo i)
  have hHV i : H i ⊆ V i := fun _ hx ↦ ⟨hHU i hx, hHO i hx⟩
  have hVV : Pairwise (fun i j ↦ Disjoint (V i) (V j)) :=
    fun _ _ hij ↦ (hUU hij).mono inter_subset_left inter_subset_left
  have hclosed : IsClosed (⋃ i, H i) := by
    simpa using hH.isClosed_biUnion hHc univ
  obtain ⟨A, hAo, hHA, hAV⟩ := normal_exists_closure_subset hclosed
    (isOpen_iUnion hVo) (iUnion_mono hHV)
  let W (i : ι) := V i ∩ A
  refine ⟨W, fun i ↦ (hVo i).inter hAo, ?_, ?_, ?_⟩
  · intro i x hx
    exact ⟨hHV i hx, hHA (mem_iUnion.2 ⟨i, hx⟩)⟩
  · exact fun _ _ hx ↦ hx.1.2
  · intro x
    by_cases hx : x ∈ closure A
    · obtain ⟨i, hxi⟩ := mem_iUnion.1 (hAV hx)
      refine ⟨V i, hVo i, hxi, ?_⟩
      intro j k hj hk
      have he : ∀ j, (V i ∩ W j).Nonempty → j = i := by
        rintro j ⟨y, hyi, hyj⟩
        by_contra hji
        exact disjoint_left.1 (hVV hji) hyj.1 hyi
      exact (he j hj).trans (he k hk).symm
    · refine ⟨(closure A)ᶜ, isClosed_closure.isOpen_compl, hx, ?_⟩
      rintro i j ⟨y, hyA, hyi⟩ _
      exact False.elim (hyA (subset_closure hyi.2))

end TopologyByExample
end

end _Consolidated_005

-- Source: TopologyByExample.Theorems.DowkerInterval
section _Consolidated_006

/-!
# The unit interval detects failure of countable paracompactness

A space whose product with the unit interval is normal is countably paracompact.
The reciprocals of positive integers give the required convergent sequence.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample

private def intervalSequence (n : ℕ) : unitInterval :=
  ⟨1 / ((n : ℝ) + 1), by
    constructor
    · positivity
    · apply (div_le_one (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2
      exact le_add_of_nonneg_left (Nat.cast_nonneg n)⟩

private theorem intervalSequence_ne_zero (n : ℕ) : intervalSequence n ≠ 0 := by
  intro h
  have hh := congrArg Subtype.val h
  have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
  exact hp.ne' hh

private theorem tendsto_intervalSequence : Tendsto intervalSequence atTop (𝓝 0) := by
  apply tendsto_subtype_rng.2
  exact tendsto_one_div_add_atTop_nhds_zero_nat

/-- Normality of the product with the unit interval forces countable paracompactness. -/
theorem countablyParacompactSpace_of_normalSpace_prod_unitInterval
    {X : Type*} [TopologicalSpace X] [NormalSpace (X × unitInterval)] :
    CountablyParacompactSpace X :=
  countablyParacompactSpace_of_normalSpace_prod_of_tendsto
    intervalSequence_ne_zero tendsto_intervalSequence

/-- A space that is not countably paracompact has nonnormal product with the unit interval. -/
theorem not_normalSpace_prod_unitInterval_of_not_countablyParacompactSpace
    {X : Type*} [TopologicalSpace X] (h : ¬CountablyParacompactSpace X) :
    ¬NormalSpace (X × unitInterval) := fun _ ↦
  h countablyParacompactSpace_of_normalSpace_prod_unitInterval

end TopologyByExample
end

end _Consolidated_006

-- Source: TopologyByExample.Theorems.BiconnectedProducts
section _Consolidated_007

/-!
# Biconnected products

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- A biconnected binary product has a factor with at most one point. -/
theorem subsingleton_or_subsingleton_of_biconnected_prod {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] [BiconnectedSpace (X × Y)] :
    Subsingleton X ∨ Subsingleton Y := by
  by_contra! h
  let : Nontrivial X := h.1
  let : Nontrivial Y := h.2
  let : PreconnectedSpace X := preconnectedSpace_of_prod_left (Y := Y)
  obtain ⟨v, w, hvw⟩ := exists_pair_ne Y
  let f (y : Y) (x : X) : X × Y := (x, y)
  have hc (y : Y) : IsPreconnected (range (f y)) :=
    isPreconnected_range (continuous_id.prodMk continuous_const)
  have hd : Disjoint (range (f v)) (range (f w)) := by
    apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨z, h⟩
    exact hvw (congrArg Prod.snd h).symm
  have hn (y : Y) (hs : (range (f y)).Subsingleton) : False := by
    obtain ⟨x, z, hxz⟩ := exists_pair_ne X
    exact hxz (congrArg Prod.fst (hs (mem_range_self x) (mem_range_self z)))
  exact (BiconnectedSpace.subsingleton_or_subsingleton (hc v) (hc w) hd).elim (hn v) (hn w)

end TopologyByExample
end

end _Consolidated_007
