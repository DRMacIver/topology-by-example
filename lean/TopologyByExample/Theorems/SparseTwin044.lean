/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Irreducible
public import TopologyByExample.Theorems.Metacompactness

/-!
# `TopologyByExample.Theorems.SparseTwin044`

Sparse DAG bundle of 10 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.ClosedCountablyCompactCover
section _Consolidated_001

/-!
# Countable closed covers by countably compact sets

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

/-- A countable closed cover by countably compact sets gives countable metacompactness. -/
theorem countablyMetacompactSpace_of_closed_countablyCompact_cover
    {X : Type*} [TopologicalSpace X] (F : ℕ → Set X)
    (hFc : ∀ n, IsClosed (F n)) (hFk : ∀ n, IsCountablyCompact (F n))
    (hF : ⋃ n, F n = univ) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let : Countable U := hUc.to_subtype
  have hex (n : ℕ) : ∃ t : Finset U, F n ⊆ ⋃ u ∈ t, (u : Set X) := by
    apply (hFk n).elim_finite_subcover (fun u : U ↦ hUo u u.property)
    intro x _
    obtain ⟨u, hu, hx⟩ := mem_sUnion.1 (hU.symm ▸ mem_univ x)
    exact mem_iUnion.2 ⟨⟨u, hu⟩, hx⟩
  choose t ht using hex
  let E (n : ℕ) : Set X := ⋃ k ∈ Iio n, F k
  have hE (n : ℕ) : IsClosed (E n) := (finite_Iio n).isClosed_biUnion fun k _ ↦ hFc k
  let v (i : ℕ × U) : Set X := (i.2 : Set X) \ E i.1
  let J : Set (ℕ × U) := {i | i.2 ∈ t i.1}
  refine ⟨v '' J, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨i, _, rfl⟩
    exact (hUo i.2 i.2.property).sdiff (hE i.1)
  · apply eq_univ_of_forall
    intro x
    have hx : ∃ n, x ∈ F n := mem_iUnion.1 (hF.symm ▸ mem_univ x)
    obtain ⟨u, hu, hxu⟩ := mem_iUnion₂.1 (ht (Nat.find hx) (Nat.find_spec hx))
    refine mem_sUnion.2 ⟨v (Nat.find hx, u), ⟨(Nat.find hx, u), hu, rfl⟩, hxu, ?_⟩
    intro he
    obtain ⟨k, hklt, hxk⟩ := mem_iUnion₂.1 he
    exact Nat.find_min hx hklt hxk
  · intro x
    obtain ⟨n, hxn⟩ := mem_iUnion.1 (hF.symm ▸ mem_univ x)
    have hfinite : (⋃ k ∈ Iic n, {k} ×ˢ (t k : Set U)).Finite :=
      (finite_Iic n).biUnion fun k _ ↦ (finite_singleton k).prod (t k).finite_toSet
    apply Set.Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (hfinite.image v).subset
    rintro _ ⟨⟨w, i, hi, rfl⟩, hxw, rfl⟩
    have hle : i.1 ≤ n := by
      by_contra hn
      exact hxw.2 (mem_iUnion₂.2 ⟨n, lt_of_not_ge hn, hxn⟩)
    exact ⟨i, mem_iUnion₂.2 ⟨i.1, hle, rfl, hi⟩, rfl⟩
  · rintro _ ⟨i, _, rfl⟩
    exact ⟨i.2, i.2.property, sdiff_subset⟩

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Theorems.CountableT1Metacompact
section _Consolidated_002

/-!
# Metacompactness of countable T₁ spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

/-- Every countable T₁ space is metacompact. -/
theorem metacompactSpace_of_countable_of_t1Space {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : MetacompactSpace X := by
  classical
  obtain ⟨f, hf⟩ := Countable.exists_injective_nat X
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hcover (x : X) : ∃ u ∈ U, x ∈ u := mem_sUnion.1 (hU ▸ mem_univ x)
  choose u hu hxu using hcover
  let v (x : X) : Set X := u x \ f ⁻¹' Iio (f x)
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨x, rfl⟩
    exact (hUo _ (hu x)).sdiff (((finite_Iio (f x)).preimage hf.injOn).isClosed)
  · refine eq_univ_of_forall fun x ↦ ?_
    exact mem_sUnion.2 ⟨v x, mem_range_self x, hxu x, lt_irrefl (f x)⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply (((finite_Iic (f x)).preimage hf.injOn).image v).subset
    rintro _ ⟨⟨w, ⟨y, rfl⟩⟩, hx, rfl⟩
    exact ⟨y, (show f y ≤ f x from le_of_not_gt hx.2), rfl⟩
  · rintro _ ⟨x, rfl⟩
    exact ⟨u x, hu x, sdiff_subset⟩

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Theorems.CountablyMetacompactDecreasing
section _Consolidated_003

/-!
# Decreasing closed sets and countable metacompactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- Decreasing closed sets with empty intersection admit open supersets with
empty intersection in a countably metacompact space. -/
theorem exists_open_supersets_of_countablyMetacompactSpace
    {X : Type*} [TopologicalSpace X] [CountablyMetacompactSpace X]
    (F : ℕ → Set X) (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hF : ⋂ n, F n = ∅) :
    ∃ G : ℕ → Set X, (∀ n, IsOpen (G n)) ∧ (∀ n, F n ⊆ G n) ∧ ⋂ n, G n = ∅ := by
  classical
  let U : ℕ → Set X := fun n ↦ (F n)ᶜ
  have hU : ⋃₀ range U = univ := by
    rw [sUnion_range]
    simp only [U, ← compl_iInter, hF, compl_empty]
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range U) (countable_range U) (forall_mem_range.mpr fun n ↦ (hFc n).isOpen_compl) hU
  have hex (v : V) : ∃ n, (v : Set X) ⊆ (F n)ᶜ := by
    obtain ⟨_, ⟨n, rfl⟩, hn⟩ := hVU v v.property
    exact ⟨n, hn⟩
  choose idx hidx using hex
  let G (n : ℕ) : Set X := ⋃ v : V, ⋃ (_ : n < idx v), (v : Set X)
  refine ⟨G, fun n ↦ isOpen_iUnion fun v ↦ isOpen_iUnion fun _ ↦ hVo v v.property, ?_, ?_⟩
  · intro n x hx
    obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
    have hi : n < idx ⟨v, hv⟩ := by
      by_contra hi
      exact hidx ⟨v, hv⟩ hxv (hFm (le_of_not_gt hi) hx)
    exact mem_iUnion₂.mpr ⟨⟨v, hv⟩, hi, hxv⟩
  · apply eq_empty_iff_forall_notMem.mpr
    intro x hx
    obtain ⟨N, hN⟩ := ((hVf x).image idx).bddAbove
    obtain ⟨v, hvN, hxv⟩ := mem_iUnion₂.mp (mem_iInter.mp hx N)
    exact (not_lt_of_ge (hN (mem_image_of_mem idx hxv))) hvN

/-- Dense ordinary interiors of traces give a Baire obstruction to countable
metacompactness, without requiring continuity of the trace map. -/
theorem not_countablyMetacompactSpace_of_dense_interiors
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [BaireSpace Y] [Nonempty Y]
    (e : Y → X) (F : ℕ → Set X) (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F)
    (hF : ⋂ n, F n = ∅)
    (hd : ∀ n U, IsOpen U → F n ⊆ U → Dense (interior (e ⁻¹' U))) :
    ¬ CountablyMetacompactSpace X := by
  intro h
  let := h
  obtain ⟨G, hGo, hFG, hG⟩ :=
    exists_open_supersets_of_countablyMetacompactSpace F hFc hFm hF
  have hden := dense_iInter_of_isOpen (fun _ ↦ isOpen_interior)
    (fun n ↦ hd n (G n) (hGo n) (hFG n))
  obtain ⟨y, hy⟩ := hden.nonempty
  have hey : e y ∈ ⋂ n, G n :=
    mem_iInter.mpr fun n ↦ (show y ∈ e ⁻¹' G n from interior_subset (mem_iInter.mp hy n))
  simp only [hG, notMem_empty] at hey

/-- A Baire subspace obstructs countable metacompactness when every open
superset of each closed set in a decreasing null sequence meets it densely. -/
theorem not_countablyMetacompactSpace_of_dense_traces
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [BaireSpace Y] [Nonempty Y]
    (e : Y → X) (he : Continuous e) (F : ℕ → Set X)
    (hFc : ∀ n, IsClosed (F n)) (hFm : Antitone F) (hF : ⋂ n, F n = ∅)
    (hd : ∀ n U, IsOpen U → F n ⊆ U → Dense (e ⁻¹' U)) :
    ¬ CountablyMetacompactSpace X := by
  apply not_countablyMetacompactSpace_of_dense_interiors e F hFc hFm hF
  intro n U hU hFU
  simpa only [(hU.preimage he).interior_eq] using hd n U hU hFU

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Theorems.HyperconnectedMetacompact
section _Consolidated_004

/-!
# Point-finite covers of nonmeagre hyperconnected spaces

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- In a nonmeagre hyperconnected space, a point-finite open family has only finitely
many nonempty members. -/
theorem finite_nonempty_of_pointFinite_of_nonmeagre {X : Type*} [TopologicalSpace X]
    [PreirreducibleSpace X] (hcat : ¬ IsMeagre (univ : Set X))
    (V : Set (Set X)) (hVo : ∀ v ∈ V, IsOpen v)
    (hpf : ∀ x, {v : V | x ∈ (v : Set X)}.Finite) :
    {v : V | (v : Set X).Nonempty}.Finite := by
  classical
  by_contra hinf
  obtain ⟨f, hf⟩ := Set.Infinite.natEmbedding _ hinf
  let g : ℕ → V := fun n ↦ (f n).val
  have hg : Function.Injective g := fun i j h ↦ hf (Subtype.ext h)
  have hmeagre (n : ℕ) : IsMeagre ((g n : Set X)ᶜ) :=
    (isClosed_compl_and_isNowhereDense_compl.mpr
      ⟨hVo _ (g n).property, (hVo _ (g n).property).dense (f n).property⟩).2.isMeagre
  apply hcat
  apply (isMeagre_iUnion hmeagre).mono
  intro x _
  have hfin : {n | x ∈ (g n : Set X)}.Finite := (hpf x).preimage hg.injOn
  obtain ⟨n, hn⟩ := hfin.exists_notMem
  exact mem_iUnion.mpr ⟨n, hn⟩

/-- Countable metacompactness forces countable compactness in a nonmeagre
hyperconnected space. -/
theorem countablyCompactSpace_of_countablyMetacompact_of_nonmeagre
    {X : Type*} [TopologicalSpace X] [PreirreducibleSpace X]
    [CountablyMetacompactSpace X] (hcat : ¬ IsMeagre (univ : Set X)) :
    CountablyCompactSpace X := by
  classical
  refine ⟨isCountablyCompact_iff_countable_open_cover'.mpr fun U hUo hU ↦ ?_⟩
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (range U) (countable_range U) (forall_mem_range.mpr hUo)
    (by rw [sUnion_range]; exact univ_subset_iff.mp hU)
  have hvu : ∀ v : V, ∃ i, (v : Set X) ⊆ U i := by
    intro v
    obtain ⟨_, ⟨i, rfl⟩, hi⟩ := hVU v v.property
    exact ⟨i, hi⟩
  choose f hf using hvu
  have hfin := finite_nonempty_of_pointFinite_of_nonmeagre hcat V hVo hVf
  refine ⟨f '' {v : V | (v : Set X).Nonempty}, hfin.image f, ?_⟩
  intro x _
  obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
  exact mem_iUnion₂.mpr ⟨f ⟨v, hv⟩, mem_image_of_mem f ⟨x, hxv⟩, hf ⟨v, hv⟩ hxv⟩

end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Theorems.OpenFamilyMetacompact
section _Consolidated_005

/-!
# Refining open families on their union

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open family whose union is metacompact has a point-finite open refinement
with the same union. -/
theorem exists_pointFinite_refinement_of_metacompact_union
    {X : Type*} [TopologicalSpace X] (U : Set (Set X))
    (hUo : ∀ u ∈ U, IsOpen u) [MetacompactSpace (⋃₀ U)] :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = ⋃₀ U ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  classical
  let O := ⋃₀ U
  let e : O → X := Subtype.val
  have hO : IsOpen O := isOpen_sUnion hUo
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := MetacompactSpace.pointFinite_refinement
    (preimage e '' U) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage continuous_subtypeVal) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp x.property
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  refine ⟨image e '' V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact hO.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · ext x
    constructor
    · rintro ⟨_, ⟨v, hv, rfl⟩, y, hy, rfl⟩
      exact y.property
    · intro hx
      obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (⟨x, hx⟩ : O))
      exact mem_sUnion.mpr ⟨e '' v, ⟨v, hv, rfl⟩, ⟨⟨x, hx⟩, hxv, rfl⟩⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ O
    · apply (((hVf ⟨x, hx⟩).image Subtype.val).image (image e)).subset
      rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, ⟨y, hyv, hyx⟩, rfl⟩
      have hy : y = (⟨x, hx⟩ : O) := Subtype.ext hyx
      exact ⟨v, ⟨⟨v, hv⟩, by simpa [hy] using hyv, rfl⟩, rfl⟩
    · apply finite_empty.subset
      rintro _ ⟨⟨_, ⟨v, hv, rfl⟩⟩, ⟨y, _, hyx⟩, rfl⟩
      exact (hx (hyx ▸ y.property)).elim
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    exact ⟨u, hu, image_subset_iff.mpr hvu⟩

end TopologyByExample

end
end _Consolidated_005

-- Source: TopologyByExample.Theorems.OpenPartMetacompact
section _Consolidated_006

/-!
# Countable metacompactness from an open part and countably compact remainder

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- An open countably metacompact part with countably compact complement makes
its ambient space countably metacompact. -/
theorem countablyMetacompactSpace_of_open_of_countablyCompact_compl
    {X : Type*} [TopologicalSpace X] {O : Set X} (hO : IsOpen O)
    [CountablyMetacompactSpace O] (hK : IsCountablyCompact Oᶜ) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  obtain ⟨C, hCU, hCf, hKC⟩ := hK.elim_finite_subcover_image hUc (U := id) hUo
    (by simpa only [id, ← sUnion_eq_biUnion, hU] using (subset_univ Oᶜ))
  have hc : Oᶜ ⊆ ⋃₀ C := by simpa only [id, ← sUnion_eq_biUnion] using hKC
  let e : O → X := Subtype.val
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (preimage e '' U) (hUc.image _) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage continuous_subtypeVal) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hxu⟩)
  let W : Set (Set X) := C ∪ (image e '' V)
  refine ⟨W, ?_, ?_, ?_, ?_⟩
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact hUo w (hCU hw)
    · exact hO.isOpenEmbedding_subtypeVal.isOpenMap v (hVo v hv)
  · apply eq_univ_of_forall
    intro x
    by_cases hx : x ∈ O
    · obtain ⟨v, hv, hxv⟩ := mem_sUnion.mp (hV ▸ mem_univ (⟨x, hx⟩ : O))
      exact mem_sUnion.mpr ⟨e '' v, Or.inr ⟨v, hv, rfl⟩, ⟨⟨x, hx⟩, hxv, rfl⟩⟩
    · obtain ⟨c, hcC, hxc⟩ := mem_sUnion.mp (hc hx)
      exact mem_sUnion.mpr ⟨c, Or.inl hcC, hxc⟩
  · intro x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    by_cases hx : x ∈ O
    · apply (hCf.union (((hVf ⟨x, hx⟩).image Subtype.val).image (image e))).subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact Or.inl hw
      · obtain ⟨y, hyv, hyx⟩ := hxw
        have hy : y = (⟨x, hx⟩ : O) := Subtype.ext hyx
        exact Or.inr ⟨v, ⟨⟨v, hv⟩, by simpa [hy] using hyv, rfl⟩, rfl⟩
    · apply hCf.subset
      rintro _ ⟨⟨w, hw⟩, hxw, rfl⟩
      rcases hw with hw | ⟨v, hv, rfl⟩
      · exact hw
      · obtain ⟨y, _, rfl⟩ := hxw
        exact (hx y.property).elim
  · intro w hw
    rcases hw with hw | ⟨v, hv, rfl⟩
    · exact ⟨w, hCU hw, subset_rfl⟩
    · obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
      exact ⟨u, hu, image_subset_iff.mpr hvu⟩

end TopologyByExample

end
end _Consolidated_006

-- Source: TopologyByExample.Theorems.PerfectMetacompact
section _Consolidated_007

/-!
# Countable metacompactness when closed sets are G-delta

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A countable closed refinement yields a point-finite open refinement. -/
theorem pointFinite_refinement_of_countable_closed_cover {X ι : Type*}
    [TopologicalSpace X] [Countable ι] (F U : ι → Set X)
    (hF : ∀ i, IsClosed (F i)) (hU : ∀ i, IsOpen (U i)) (hFU : ∀ i, F i ⊆ U i)
    (hcover : ⋃ i, F i = univ) :
    ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
      (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ i, v ⊆ U i := by
  classical
  obtain ⟨code, hcode⟩ := Countable.exists_injective_nat ι
  let earlier (i : ι) : Set X := ⋃ j ∈ code ⁻¹' Iio (code i), F j
  have he (i : ι) : IsClosed (earlier i) :=
    ((finite_Iio (code i)).preimage hcode.injOn).isClosed_biUnion fun j _ ↦ hF j
  let v (i : ι) := U i \ earlier i
  refine ⟨range v, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨i, rfl⟩
    exact (hU i).sdiff (he i)
  · apply eq_univ_of_forall
    intro x
    have hex : ∃ n, ∃ i, code i = n ∧ x ∈ F i := by
      obtain ⟨i, hi⟩ := iUnion_eq_univ_iff.mp hcover x
      exact ⟨code i, i, rfl, hi⟩
    obtain ⟨i, hi, hxi⟩ := Nat.find_spec hex
    refine mem_sUnion.mpr ⟨v i, mem_range_self i, hFU i hxi, ?_⟩
    intro hx
    obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.mp hx
    exact Nat.find_min hex (by simpa [hi] using hj) ⟨j, rfl, hxj⟩
  · intro x
    obtain ⟨i, hxi⟩ := iUnion_eq_univ_iff.mp hcover x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((((finite_Iic (code i)).preimage hcode.injOn).image v)).subset
    rintro _ ⟨⟨w, ⟨j, rfl⟩⟩, hxj, rfl⟩
    refine ⟨j, ?_, rfl⟩
    change code j ≤ code i
    by_contra hj
    exact hxj.2 (mem_iUnion₂.mpr ⟨i, lt_of_not_ge hj, hxi⟩)
  · rintro _ ⟨i, rfl⟩
    exact ⟨i, sdiff_subset⟩

/-- If every closed set is a G-delta, the space is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_gdelta {X : Type*} [TopologicalSpace X]
    (hG : ∀ s : Set X, IsClosed s → IsGδ s) : CountablyMetacompactSpace X := by
  classical
  refine ⟨fun U hUc hUo hU ↦ ?_⟩
  let : Countable U := hUc.to_subtype
  have hrep (u : U) : ∃ F : ℕ → Set X, (∀ n, IsClosed (F n)) ∧ ⋃ n, F n = u := by
    obtain ⟨G, hGo, hG⟩ := (hG _ (hUo u u.property).isClosed_compl).eq_iInter_nat
    exact ⟨fun n ↦ (G n)ᶜ, fun n ↦ (hGo n).isClosed_compl,
      by rw [← compl_iInter, ← hG, compl_compl]⟩
  choose F hFc hFU using hrep
  let A (i : U × ℕ) : Set X := F i.1 i.2
  let B (i : U × ℕ) : Set X := i.1
  have hAB (i : U × ℕ) : A i ⊆ B i := by
    change F i.1 i.2 ⊆ (i.1 : Set X)
    rw [← hFU i.1]
    exact subset_iUnion _ i.2
  have hA : ⋃ i, A i = univ := by
    apply eq_univ_of_forall
    intro x
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hU ▸ mem_univ x)
    have he : u = ⋃ n, F ⟨u, hu⟩ n := (hFU ⟨u, hu⟩).symm
    rw [he] at hxu
    obtain ⟨n, hn⟩ := mem_iUnion.mp hxu
    exact mem_iUnion.mpr ⟨(⟨u, hu⟩, n), hn⟩
  obtain ⟨V, hVo, hV, hVf, hVB⟩ := pointFinite_refinement_of_countable_closed_cover A B
    (fun i ↦ hFc i.1 i.2) (fun i ↦ hUo i.1 i.1.property) hAB hA
  refine ⟨V, hVo, hV, hVf, fun v hv ↦ ?_⟩
  obtain ⟨i, hi⟩ := hVB v hv
  exact ⟨i.1, i.1.property, hi⟩

/-- A T₁ space consisting of a closed discrete set and countably many other points
is countably metacompact. -/
theorem countablyMetacompactSpace_of_closed_discrete_countable_compl
    {X : Type*} [TopologicalSpace X] [T1Space X] {D : Set X}
    (hDc : IsClosed D) (hDd : IsDiscrete D) (hcount : Dᶜ.Countable) :
    CountablyMetacompactSpace X := by
  apply countablyMetacompactSpace_of_closed_gdelta
  intro A _
  have hclosed : IsClosed (Aᶜ ∩ D) :=
    isClosed_of_subset_discrete_closed inter_subset_right hDd hDc
  have hc : (Aᶜ ∩ Dᶜ).Countable := hcount.mono inter_subset_right
  have he : A = (Aᶜ ∩ D)ᶜ ∩ (Aᶜ ∩ Dᶜ)ᶜ := by
    ext x
    simp only [mem_inter_iff, mem_compl_iff]
    tauto
  rw [he]
  exact hclosed.isOpen_compl.isGδ.inter hc.isGδ_compl

end TopologyByExample

end
end _Consolidated_007

-- Source: TopologyByExample.Theorems.RetractMetacompactness
section _Consolidated_008

/-!
# Point-finite refinements on continuous retracts and product factors

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

private def HasPointFiniteOpenRefinement (U : Set (Set X)) : Prop :=
  ∃ V : Set (Set X), (∀ v ∈ V, IsOpen v) ∧ ⋃₀ V = univ ∧
    (∀ x, {v : V | x ∈ (v : Set X)}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u

private theorem refinement_of_retract {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s)
    (U : Set (Set Y)) (hUo : ∀ u ∈ U, IsOpen u) (hU : ⋃₀ U = univ)
    (href : (∀ u ∈ (preimage r) '' U, IsOpen u) → ⋃₀ (preimage r '' U) = univ →
      HasPointFiniteOpenRefinement (preimage r '' U)) : HasPointFiniteOpenRefinement U := by
  obtain ⟨V, hVo, hV, hpf, hVU⟩ := href
    (fun _ ⟨u, hu, he⟩ ↦ he ▸ (hUo u hu).preimage hr) (eq_univ_of_forall fun x ↦ by
      obtain ⟨u, hu, hx⟩ := mem_sUnion.1 (hU ▸ mem_univ (r x))
      exact mem_sUnion.2 ⟨_, mem_image_of_mem _ hu, hx⟩)
  refine ⟨preimage s '' V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact (hVo v hv).preimage hs
  · refine eq_univ_of_forall fun y ↦ ?_
    obtain ⟨v, hv, hy⟩ := mem_sUnion.1 (hV ▸ mem_univ (s y))
    exact mem_sUnion.2 ⟨_, mem_image_of_mem _ hv, hy⟩
  · intro y
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((hpf (s y)).image (fun v : V ↦ s ⁻¹' (v : Set X))).subset
    rintro _ ⟨⟨_, v, hv, rfl⟩, hy, rfl⟩
    exact ⟨⟨v, hv⟩, hy, rfl⟩
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    exact ⟨u, hu, fun y hy ↦ hrs y ▸ hvu hy⟩

/-- Metacompactness passes to a continuous retract. -/
theorem metacompactSpace_of_retract [h : MetacompactSpace X] {s : Y → X} {r : X → Y}
    (hs : Continuous s) (hr : Continuous r) (hrs : Function.LeftInverse r s) : MetacompactSpace Y :=
  ⟨fun U hUo hU ↦ refinement_of_retract hs hr hrs U hUo hU (h.pointFinite_refinement _)⟩

/-- Countable metacompactness passes to a continuous retract. -/
theorem countablyMetacompactSpace_of_retract [h : CountablyMetacompactSpace X]
    {s : Y → X} {r : X → Y} (hs : Continuous s) (hr : Continuous r)
    (hrs : Function.LeftInverse r s) : CountablyMetacompactSpace Y :=
  ⟨fun U hc hUo hU ↦ refinement_of_retract hs hr hrs U hUo hU
    (h.pointFinite_refinement _ (hc.image _))⟩

/-- The first factor of a metacompact product is metacompact if the other factor is nonempty. -/
theorem metacompactSpace_of_prod_left [Nonempty Y] (h : MetacompactSpace (X × Y)) :
    MetacompactSpace X :=
  metacompactSpace_of_retract (s := fun x ↦ (x, Classical.arbitrary Y))
    (continuous_id.prodMk continuous_const) continuous_fst (fun _ ↦ rfl)

/-- The second factor of a metacompact product is metacompact if the other factor is nonempty. -/
theorem metacompactSpace_of_prod_right [Nonempty X] (h : MetacompactSpace (X × Y)) :
    MetacompactSpace Y :=
  metacompactSpace_of_retract (s := fun y ↦ (Classical.arbitrary X, y))
    (continuous_const.prodMk continuous_id) continuous_snd (fun _ ↦ rfl)

/-- Countable metacompactness passes to the first factor if the second is nonempty. -/
theorem countablyMetacompactSpace_of_prod_left [Nonempty Y]
    (h : CountablyMetacompactSpace (X × Y)) : CountablyMetacompactSpace X :=
  countablyMetacompactSpace_of_retract (s := fun x ↦ (x, Classical.arbitrary Y))
    (continuous_id.prodMk continuous_const) continuous_fst (fun _ ↦ rfl)

/-- Countable metacompactness passes to the second factor if the first is nonempty. -/
theorem countablyMetacompactSpace_of_prod_right [Nonempty X]
    (h : CountablyMetacompactSpace (X × Y)) : CountablyMetacompactSpace Y :=
  countablyMetacompactSpace_of_retract (s := fun y ↦ (Classical.arbitrary X, y))
    (continuous_const.prodMk continuous_id) continuous_snd (fun _ ↦ rfl)

end TopologyByExample

end
end _Consolidated_008

-- Source: TopologyByExample.Theorems.SigmaCompactMetacompact
section _Consolidated_009

/-!
# Metacompactness from a countable closed compact cover

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology TopologicalSpace
namespace TopologyByExample

/-- A countable cover by closed compact sets yields point-finite open refinements. -/
theorem metacompactSpace_of_closed_compact_cover {X : Type*} [TopologicalSpace X]
    (K : ℕ → Set X) (hKc : ∀ n, IsCompact (K n)) (hKclosed : ∀ n, IsClosed (K n))
    (hK : ⋃ n, K n = univ) : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hU ↦ ?_⟩
  have hc (n : ℕ) : ∃ c : Set (Set X), c ⊆ U ∧ c.Finite ∧ K n ⊆ ⋃₀ c := by
    obtain ⟨c, hcU, hcf, hcover⟩ := (hKc n).elim_finite_subcover_image (c := id) hUo
      (by simpa only [id, ← sUnion_eq_biUnion, hU] using (subset_univ (K n)))
    exact ⟨c, hcU, hcf, by simpa only [id, ← sUnion_eq_biUnion] using hcover⟩
  choose c hcU hcf hcK using hc
  let earlier (n : ℕ) : Set X := ⋃ i ∈ Finset.range n, K i
  have hclosed (n : ℕ) : IsClosed (earlier n) :=
    isClosed_biUnion_finset fun i _ ↦ hKclosed i
  let layer (n : ℕ) : Set (Set X) := (fun u ↦ u \ earlier n) '' c n
  have hlf (n : ℕ) : (layer n).Finite := (hcf n).image _
  let V : Set (Set X) := ⋃ n, layer n
  refine ⟨V, ?_, ?_, ?_, ?_⟩
  · intro v hv
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact (hUo u (hcU n hu)).sdiff (hclosed n)
  · apply eq_univ_of_forall
    intro x
    have hex : ∃ n, x ∈ K n := iUnion_eq_univ_iff.mp hK x
    let n := Nat.find hex
    obtain ⟨u, hu, hxu⟩ := mem_sUnion.mp (hcK n (Nat.find_spec hex))
    refine mem_sUnion.mpr ⟨u \ earlier n, mem_iUnion.mpr ⟨n, u, hu, rfl⟩, hxu, ?_⟩
    intro hx
    obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.mp hx
    exact Nat.find_min hex (Finset.mem_range.mp hi) hxi
  · intro x
    obtain ⟨N, hxN⟩ := iUnion_eq_univ_iff.mp hK x
    apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
    apply ((finite_Iic N).biUnion fun n _ ↦ hlf n).subset
    rintro v ⟨⟨w, hw⟩, hxw, rfl⟩
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hw
    have hn : n ≤ N := by
      by_contra hn
      exact hxw.2 (mem_iUnion₂.mpr ⟨N, Finset.mem_range.mpr (lt_of_not_ge hn), hxN⟩)
    exact mem_iUnion₂.mpr ⟨n, hn, u, hu, rfl⟩
  · intro v hv
    obtain ⟨n, u, hu, rfl⟩ := mem_iUnion.mp hv
    exact ⟨u, hcU n hu, sdiff_subset⟩

/-- A Hausdorff sigma-compact space is metacompact. -/
theorem metacompactSpace_of_sigmaCompactSpace_of_t2Space {X : Type*} [TopologicalSpace X]
    [SigmaCompactSpace X] [T2Space X] : MetacompactSpace X :=
  metacompactSpace_of_closed_compact_cover (compactCovering X) (isCompact_compactCovering X)
    (fun n ↦ (isCompact_compactCovering X n).isClosed) (iUnion_compactCovering X)

end TopologyByExample

end
end _Consolidated_009

-- Source: TopologyByExample.Theorems.SumCountablyMetacompact
section _Consolidated_010

/-!
# Countable metacompactness of disjoint sums

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample

private theorem refinement_on_open_embedding
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [CountablyMetacompactSpace X] {e : X → Y} (he : IsOpenEmbedding e)
    (U : Set (Set Y)) (hUc : U.Countable) (hUo : ∀ u ∈ U, IsOpen u)
    (hU : ⋃₀ U = univ) :
    ∃ V : Set (Set Y), (∀ v ∈ V, IsOpen v) ∧ range e ⊆ ⋃₀ V ∧
      (∀ y, {v ∈ V | y ∈ v}.Finite) ∧ ∀ v ∈ V, ∃ u ∈ U, v ⊆ u := by
  obtain ⟨V, hVo, hV, hVf, hVU⟩ := CountablyMetacompactSpace.pointFinite_refinement
    (preimage e '' U) (hUc.image _) (by
      rintro _ ⟨u, hu, rfl⟩
      exact (hUo u hu).preimage he.continuous) (by
      apply eq_univ_of_forall
      intro x
      obtain ⟨u, hu, hx⟩ := mem_sUnion.mp (hU ▸ mem_univ (e x))
      exact mem_sUnion.mpr ⟨e ⁻¹' u, mem_image_of_mem _ hu, hx⟩)
  refine ⟨image e '' V, ?_, ?_, ?_, ?_⟩
  · rintro _ ⟨v, hv, rfl⟩
    exact he.isOpenMap v (hVo v hv)
  · rintro _ ⟨x, rfl⟩
    obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (hV ▸ mem_univ x)
    exact mem_sUnion.mpr ⟨e '' v, mem_image_of_mem _ hv, mem_image_of_mem _ hx⟩
  · intro y
    by_cases hy : y ∈ range e
    · obtain ⟨x, rfl⟩ := hy
      apply ((hVf x).image (fun v : V ↦ e '' (v : Set X))).subset
      rintro w ⟨⟨v, hv, rfl⟩, hx⟩
      exact ⟨⟨v, hv⟩, (he.injective.mem_set_image).mp hx, rfl⟩
    · have h : {v ∈ image e '' V | y ∈ v} = ∅ := by
        apply eq_empty_iff_forall_notMem.mpr
        rintro w ⟨⟨v, _, rfl⟩, x, _, rfl⟩
        exact hy (mem_range_self x)
      rw [h]
      exact finite_empty
  · rintro _ ⟨v, hv, rfl⟩
    obtain ⟨_, ⟨u, hu, rfl⟩, hvu⟩ := hVU v hv
    exact ⟨u, hu, image_subset_iff.mpr hvu⟩

/-- A disjoint sum is countably metacompact exactly when both summands are. -/
theorem countablyMetacompactSpace_sum_iff
    {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] :
    CountablyMetacompactSpace (X ⊕ Y) ↔
      CountablyMetacompactSpace X ∧ CountablyMetacompactSpace Y := by
  constructor
  · intro h
    exact ⟨(IsClosedEmbedding.inl (X := X) (Y := Y)).countablyMetacompactSpace,
      (IsClosedEmbedding.inr (X := X) (Y := Y)).countablyMetacompactSpace⟩
  · rintro ⟨hX, hY⟩
    refine ⟨fun U hUc hUo hU ↦ ?_⟩
    obtain ⟨V, hVo, hV, hVf, hVU⟩ :=
      refinement_on_open_embedding IsOpenEmbedding.inl U hUc hUo hU
    obtain ⟨W, hWo, hW, hWf, hWU⟩ :=
      refinement_on_open_embedding IsOpenEmbedding.inr U hUc hUo hU
    refine ⟨V ∪ W, ?_, ?_, ?_, ?_⟩
    · intro u hu
      exact hu.elim (hVo u) (hWo u)
    · apply eq_univ_of_forall
      intro z
      cases z with
      | inl x => exact sUnion_mono subset_union_left (hV (mem_range_self x))
      | inr y => exact sUnion_mono subset_union_right (hW (mem_range_self y))
    · intro z
      apply Finite.of_finite_image (f := Subtype.val) _ Subtype.val_injective.injOn
      apply ((hVf z).union (hWf z)).subset
      rintro _ ⟨⟨u, hu⟩, hz, rfl⟩
      exact hu.elim (fun h ↦ Or.inl ⟨h, hz⟩) (fun h ↦ Or.inr ⟨h, hz⟩)
    · intro u hu
      exact hu.elim (hVU u) (hWU u)

end TopologyByExample

end
end _Consolidated_010
