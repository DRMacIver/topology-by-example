/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Compactness.NhdsKer
public import TopologyByExample.Theorems.ClosedRetracts
public import TopologyByExample.Theorems.CompactTests
public import TopologyByExample.Theorems.LocalProperties

/-!
# Compact tests and separation

Closedness tests on compact Hausdorff subspaces can be compared with tests using maps
from arbitrary compact Hausdorff spaces by studying their images. In a locally Hausdorff
space one can instead restrict each map to small compact neighbourhoods in the domain.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

public section

open Set Topology Filter

namespace TopologyByExample.CompactTests

universe u

variable {X : Type u} [TopologicalSpace X]

/-- A singleton restricts to a closed subset of each Hausdorff test. -/
theorem three_t1 [h : KThree X] : T1Space X where
  t1 x := h.out _ fun _ _ _ ↦ ((finite_singleton x).preimage Subtype.val_injective.injOn).isClosed

/-- A retraction sends the compact portion of a test that maps back into the test
onto its intersection with the retract. -/
theorem one_kc_closedRetracts [CompactlyCoherentSpace X] [KCSpace X] : ClosedRetracts X where
  out A f hf hfa hid := by
    apply (CompactlyCoherentSpace.isClosed_iff A).mpr
    intro K hk
    have hc := KCSpace.isClosed_of_isCompact _ hk
    have ht := (hk.inter_right (hc.preimage hf)).image hf
    have he : (Subtype.val : K → X) ⁻¹' A = Subtype.val ⁻¹' (f '' (K ∩ f ⁻¹' K)) := by
      ext x
      exact ⟨fun hx ↦ ⟨x, ⟨x.property, show f x ∈ K from (hid hx).symm ▸ x.property⟩, hid hx⟩,
        fun ⟨y, _, hy⟩ ↦ show x.val ∈ A from hy ▸ hfa y⟩
    rw [he]
    exact (KCSpace.isClosed_of_isCompact _ ht).preimage continuous_subtypeVal

/-- Two points have a common compact neighbourhood in which they can be separated. -/
theorem weak_k1h_t2 [WeaklyLocallyCompactSpace X] [h : KOneHausdorff X] : T2Space X := by
  apply t2Space_iff_disjoint_nhds.mpr
  intro x y hxy
  obtain ⟨A, ha, hax⟩ := exists_compact_mem_nhds x
  obtain ⟨B, hb, hby⟩ := exists_compact_mem_nhds y
  let K := A ∪ B
  have := h.out K (ha.union hb)
  have hx : K ∈ 𝓝 x := mem_of_superset hax subset_union_left
  have hy : K ∈ 𝓝 y := mem_of_superset hby subset_union_right
  let a : K := ⟨x, mem_of_mem_nhds hx⟩
  let b : K := ⟨y, mem_of_mem_nhds hy⟩
  have hd := (disjoint_map Subtype.val_injective).mpr
    (disjoint_nhds_nhds.mpr (show a ≠ b from fun he ↦ hxy (congrArg Subtype.val he)))
  rw [map_nhds_subtypeVal, map_nhds_subtypeVal] at hd
  exact (nhdsWithin_eq_nhds.mpr hx) ▸ (nhdsWithin_eq_nhds.mpr hy) ▸ hd

/-- Pull back a range along a test map by projecting the closed coincidence relation. -/
theorem two_k2h_cgwh [CompactlyGeneratedSpace X] [h : KTwoHausdorff X] :
    CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X := by
  refine ⟨inferInstance, ⟨?_⟩⟩
  intro K _ _ _ f hf
  apply CompactlyGeneratedSpace.isClosed'
  intro L _ _ _ g hg
  have hc := h.out (L × K) _ _ (hg.comp continuous_fst) (hf.comp continuous_snd)
  have he : g ⁻¹' range f = Prod.fst '' {z : L × K | g z.1 = f z.2} := by
    ext x
    exact ⟨fun ⟨y, hy⟩ ↦ ⟨(x, y), hy.symm, rfl⟩, fun ⟨⟨_, y⟩, he, rfl⟩ ↦
      ⟨y, Eq.symm he⟩⟩
  rw [he]
  exact isClosedMap_fst_of_compactSpace _ hc

/-- A closed map from a compact Hausdorff space separates the fibres over distinct
points of its range when these fibres are closed. -/
theorem t2_range_of_weakHausdorff [WeakHausdorffSpace X] {K : Type*} [TopologicalSpace K]
    [CompactSpace K] [T2Space K] {f : K → X} (hf : Continuous f) : T2Space (range f) where
  t2 x y hxy := by
    have : T1Space X := t1_of_weakHausdorff
    have hc : IsClosed (f ⁻¹' {x.val}) := isClosed_singleton.preimage hf
    have hd : IsClosed (f ⁻¹' {y.val}) := isClosed_singleton.preimage hf
    obtain ⟨U, V, hu, hv, hU, hV, hdj⟩ := normal_separation hc hd
      (disjoint_left.mpr fun _ hx hy ↦ hxy (Subtype.ext ((Eq.symm hx).trans hy)))
    have hcl := WeakHausdorffSpace.isClosedMap hf
    refine ⟨_, _, (hcl _ hu.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      (hcl _ hv.isClosed_compl).isOpen_compl.preimage continuous_subtypeVal,
      fun ⟨_, hk, he⟩ ↦ hk (hU he), fun ⟨_, hk, he⟩ ↦ hk (hV he), ?_⟩
    apply disjoint_left.mpr
    rintro ⟨_, k, rfl⟩ h₁ h₂
    exact disjoint_left.mp hdj (show k ∈ U from by_contra fun hn ↦ h₁ ⟨k, hn, rfl⟩)
      (by_contra fun hn ↦ h₂ ⟨k, hn, rfl⟩)

/-- In a CGWH space the compact Hausdorff test maps have Hausdorff images. -/
theorem cgwh_three (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KThree X where
  out A ha := by
    have := h.1
    have := h.2
    apply CompactlyGeneratedSpace.isClosed'
    intro K _ _ _ f hf
    exact (ha _ (isCompact_range hf) (t2_range_of_weakHausdorff hf)).preimage hf.rangeFactorization

/-- A compact set meets each closed Hausdorff test in a compact set. -/
theorem cgwh_kc (h : CompactlyGeneratedSpace X ∧ WeakHausdorffSpace X) : KCSpace X where
  isClosed_of_isCompact A ha := by
    have := h.2
    apply (cgwh_three h).out
    intro K hk _
    have := isCompact_iff_compactSpace.mp hk
    have hc : IsClosed K := by
      simpa using WeakHausdorffSpace.isClosed_range (continuous_subtypeVal (p := (· ∈ K)))
    apply IsCompact.isClosed
    rw [IsEmbedding.subtypeVal.isCompact_iff, Subtype.image_preimage_coe]
    exact ha.inter_left hc

private theorem isClosed_preimage_of_local [h : LocallyHausdorffSpace X] {A : Set X}
    (ha : ∀ K : Set X, IsCompact K → T2Space K → IsClosed ((Subtype.val : K → X) ⁻¹' A))
    {Y : Type*} [TopologicalSpace Y] [LocallyCompactSpace Y] {f : Y → X} (hf : Continuous f) :
    IsClosed (f ⁻¹' A) := by
  apply isOpen_compl_iff.mp
  refine isOpen_iff_mem_nhds.mpr fun y hy ↦ ?_
  obtain ⟨U, hu, ht⟩ := h.out (f y)
  obtain ⟨K, hyk, hku, hk⟩ := LocallyCompactSpace.local_compact_nhds y _
    (hf.continuousAt.preimage_mem_nhds hu)
  have hc := ha _ (hk.image hf) (IsEmbedding.inclusion (image_subset_iff.mpr hku)).t2Space
  let g : K → f '' K := fun z ↦ ⟨f z, mem_image_of_mem _ z.property⟩
  have hg : Continuous g := (hf.comp continuous_subtypeVal).subtype_mk _
  let z : K := ⟨y, mem_of_mem_nhds hyk⟩
  rw [← nhdsWithin_eq_nhds.mpr hyk, ← show map Subtype.val (𝓝 z) = 𝓝[K] y from
    map_nhds_subtypeVal z, mem_map]
  exact (hc.preimage hg).isOpen_compl.mem_nhds hy

/-- Local compactness supplies compact neighbourhoods inside Hausdorff neighbourhoods. -/
theorem locallyHausdorff_three [LocallyHausdorffSpace X] [LocallyCompactSpace X] : KThree X :=
  ⟨fun _ ha ↦ isClosed_preimage_of_local ha continuous_id⟩

/-- Each point in a compact Hausdorff domain has a compact neighbourhood with Hausdorff image. -/
theorem locallyHausdorff_two_three [LocallyHausdorffSpace X] [CompactlyGeneratedSpace X] :
    KThree X where
  out _ ha := CompactlyGeneratedSpace.isClosed' fun _ _ _ _ _ hf ↦ isClosed_preimage_of_local ha hf

/-- Saturating the compact stages makes them cofinal even without separation axioms. -/
theorem omega_hemi_of_arbitrary (h : KOmega false X) : Hemicompact X := by
  obtain ⟨K, hm, hk, -, hu, ht⟩ := h.out
  refine ⟨fun n ↦ nhdsKer (K n), fun n ↦ (hk n).nhdsKer, fun A ha ↦ ?_⟩
  by_contra hn
  push Not at hn
  choose x hx hnot using fun n ↦ not_subset.mp (hn n)
  have hmiss {i n : ℕ} (hin : i ≤ n) {y : X} (hy : y ∈ K i) : y ∉ closure {x n} :=
    fun hc ↦ hnot n (mem_nhdsKer_iff_specializes.mpr
      ⟨y, hm hin hy, specializes_iff_mem_closure.mpr hc⟩)
  let F (m : ℕ) := ⋃ n ≥ m, closure {x n}
  have hcl (m : ℕ) : IsClosed (F m) := by
    apply ht
    intro i
    have he : (Subtype.val : K i → X) ⁻¹' F m =
        ⋃ n ∈ Set.Ico m i, (Subtype.val : K i → X) ⁻¹' closure {x n} := by
      ext y
      constructor
      · intro hy
        obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp (show y.val ∈ F m from hy)
        exact mem_iUnion₂.mpr ⟨n, ⟨hn, lt_of_not_ge fun h ↦ hmiss h y.property hc⟩, hc⟩
      · intro hy
        obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp hy
        exact mem_iUnion₂.mpr ⟨n, hn.1, hc⟩
    rw [he]
    exact (Set.finite_Ico m i).isClosed_biUnion fun _ _ ↦
      isClosed_closure.preimage continuous_subtypeVal
  have hcov : A ⊆ ⋃ m, (F m)ᶜ := by
    intro y _
    obtain ⟨i, hi⟩ := mem_iUnion.mp (show y ∈ ⋃ i, K i from hu ▸ trivial)
    refine mem_iUnion.mpr ⟨i, fun hc ↦ ?_⟩
    obtain ⟨n, hn, hc⟩ := mem_iUnion₂.mp hc
    exact hmiss hn hi hc
  have hmono : Monotone fun m ↦ (F m)ᶜ := by
    intro i j hij
    apply compl_subset_compl.mpr
    exact iUnion₂_subset fun n hn _ hy ↦ mem_iUnion₂.mpr ⟨n, hij.trans hn, hy⟩
  obtain ⟨m, hm⟩ := ha.elim_directed_cover _ (fun i ↦ (hcl i).isOpen_compl) hcov
    hmono.directed_le
  exact hm (hx m) (mem_iUnion₂.mpr ⟨m, le_rfl, subset_closure rfl⟩)

end TopologyByExample.CompactTests
