/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Algebra.Monoid
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Compactness.CountablyCompact
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.Theorems.BiconnectedObstructions
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.SparseTwin013
public import TopologyByExample.Theorems.TinyBundle002

/-!
# `TopologyByExample.Theorems.TinyBundle010`

Antichain bundle of 3 small modules to reduce per-file Lean startup overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Theorems.PseudocompactCovers
section _Consolidated_001

/-!
# Covering consequences of pseudocompactness

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Topology
open scoped unitInterval
namespace TopologyByExample
variable {X : Type*} [TopologicalSpace X] [CompletelyRegularSpace X] [PseudocompactSpace X]

/-- A locally finite family of open sets in a completely regular pseudocompact space has
only finitely many nonempty members. -/
theorem finite_nonempty_locallyFinite_open {ι : Type*} {U : ι → Set X}
    (hU : LocallyFinite U) (ho : ∀ i, IsOpen (U i)) : {i | (U i).Nonempty}.Finite := by
  classical
  by_contra hi
  let e := Set.Infinite.natEmbedding _ hi
  have hne (n : ℕ) : (U (e n)).Nonempty := (e n).property
  choose x hx using hne
  have hex (n : ℕ) := CompletelyRegularSpace.completely_regular_isOpen (x n) (U (e n))
    (ho _) (hx n)
  choose g hg hgx hgone using hex
  let f : ℕ → X → ℝ := fun n z ↦ (n : ℝ) * (1 - (g n z : ℝ))
  have hf : ∀ n, Continuous (f n) := fun n ↦
    continuous_const.mul (continuous_const.sub (continuous_subtypeVal.comp (hg n)))
  have hnonneg (n : ℕ) (z : X) : 0 ≤ f n z :=
    mul_nonneg (Nat.cast_nonneg n) (sub_nonneg.2 (g n z).property.2)
  have hsupport (n : ℕ) : Function.support (f n) ⊆ U (e n) := by
    intro z hz
    by_contra hn
    have he := hgone n hn
    apply hz
    simp [f, he]
  have hlf : LocallyFinite (fun n ↦ Function.support (f n)) :=
    (hU.comp_injective (Subtype.val_injective.comp e.injective)).subset hsupport
  let F : C(X, ℝ) := ⟨fun z ↦ ∑ᶠ n, f n z, continuous_finsum hf hlf⟩
  obtain ⟨M, hM⟩ := PseudocompactSpace.bddAbove_range F
  obtain ⟨n, hn⟩ := exists_nat_gt M
  have hle : f n (x n) ≤ F (x n) :=
    single_le_finsum n (hlf.point_finite (x n)) (fun k ↦ hnonneg k (x n))
  have heq : f n (x n) = n := by simp [f, hgx]
  rw [heq] at hle
  exact hn.not_ge (hle.trans (hM (mem_range_self (x n))))

/-- A completely regular pseudocompact countably paracompact space is countably compact. -/
theorem countablyCompactSpace_of_pseudocompact_of_countablyParacompact
    [CountablyParacompactSpace X] : CountablyCompactSpace X := by
  classical
  constructor
  apply isCountablyCompact_iff_countable_open_cover.2
  intro U ho hcover
  have hU : ⋃₀ range U = univ := by
    rw [sUnion_range]
    exact univ_subset_iff.1 hcover
  obtain ⟨V, hVo, hV, hVlf, hVU⟩ := CountablyParacompactSpace.locallyFinite_refinement
    (range U) (countable_range U) (by simpa using ho) hU
  have hfin := finite_nonempty_locallyFinite_open hVlf (fun v ↦ hVo v.val v.property)
  have hex (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hv⟩ := hVU v.val v.property
    exact ⟨n, hv⟩
  choose n hn using hex
  refine ⟨hfin.toFinset.image n, ?_⟩
  intro x _
  obtain ⟨v, hvV, hxv⟩ := mem_sUnion.1 (hV.symm ▸ mem_univ x)
  refine mem_iUnion₂.2 ⟨n ⟨v, hvV⟩, ?_, hn ⟨v, hvV⟩ hxv⟩
  exact Finset.mem_image.2 ⟨⟨v, hvV⟩, hfin.mem_toFinset.2 ⟨x, hxv⟩, rfl⟩

end TopologyByExample
end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.CompactBiconnectedObstructions
section _Consolidated_002

/-!
# Compactness obstructions for Hausdorff biconnected spaces

See the source notes in `notes/connectedness-separation-study/conjecture-5-formalization.md`.

This file was written by Gemini (Google's AI model) and reorganised by Codex (OpenAI's AI model)
under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
noncomputable section

open Set Topology TopologicalSpace Cardinal Ordinal Filter

namespace TopologyByExample

section CompactAndLocallyCompact

variable {X : Type*} [TopologicalSpace X]

/-- In a compact Hausdorff connected space, any closed neighbourhood of `x` avoiding `y`
contains a nondegenerate connected subset containing `x`. -/
private theorem exists_nontrivial_preconnected_of_mem_nhds_closed [T2Space X] [CompactSpace X]
    [PreconnectedSpace X] {x y : X} {F : Set X} (hFc : IsClosed F) (hFx : F ∈ 𝓝 x)
    (hyF : y ∉ F) : ∃ A ⊆ F, IsPreconnected A ∧ ¬A.Subsingleton := by
  let U := Fᶜ
  have hU : IsOpen U := hFc.isOpen_compl
  have hyU : y ∈ U := hyF
  have hx : x ∈ (univ : Set X) \ U := by simpa [U] using mem_of_mem_nhds hFx
  obtain ⟨z, hzC, hzU⟩ := connectedComponentIn_diff_inter_closure_nonempty
    isPreconnected_univ isCompact_univ hU ⟨y, trivial, hyU⟩ hx
  let A := connectedComponentIn ((univ : Set X) \ U) x
  have hAF : A ⊆ F := by
    simpa [A, U] using connectedComponentIn_subset ((univ : Set X) \ U) x
  have hzint : z ∉ interior F := by
    have : closure U = (interior F)ᶜ := closure_compl
    rwa [this] at hzU
  refine ⟨A, hAF, isPreconnected_connectedComponentIn, ?_⟩
  intro hs
  have hzx : z = x := hs hzC (mem_connectedComponentIn hx)
  exact hzint (hzx ▸ mem_interior_iff_mem_nhds.mpr hFx)

/-- Every compact Hausdorff biconnected space has at most one point. -/
theorem subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace [CompactSpace X] [T2Space X]
    [BiconnectedSpace X] : Subsingleton X := by
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨F, hFx, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset (hU.mem_nhds hxU)
  obtain ⟨G, hGy, hGc, hGV⟩ := exists_mem_nhds_isClosed_subset (hV.mem_nhds hyV)
  have hyF : y ∉ F := fun hy ↦ Set.disjoint_left.mp hUV (hFU hy) hyV
  have hxG : x ∉ G := fun hx ↦ Set.disjoint_left.mp hUV hxU (hGV hx)
  obtain ⟨A, hAF, hAc, hAn⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed hFc hFx hyF
  obtain ⟨B, hBG, hBc, hBn⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed hGc hGy hxG
  have hdisj : Disjoint A B := hUV.mono (hAF.trans hFU) (hBG.trans hGV)
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim hAn hBn

/-- A preconnected subset of a biconnected space is biconnected as a subspace. -/
theorem biconnectedSpace_of_isPreconnected [BiconnectedSpace X] {s : Set X}
    (hs : IsPreconnected s) : BiconnectedSpace s where
  isPreconnected_univ := (isPreconnected_iff_preconnectedSpace.mp hs).isPreconnected_univ
  partition_subsingleton a b ha hb hdisj _ := by
    have hdisj' : Disjoint ((↑) '' a : Set X) ((↑) '' b : Set X) :=
      Set.disjoint_image_of_injective Subtype.val_injective hdisj
    rcases BiconnectedSpace.subsingleton_or_subsingleton
        (ha.image Subtype.val continuous_subtypeVal.continuousOn)
        (hb.image Subtype.val continuous_subtypeVal.continuousOn) hdisj' with ha' | hb'
    · left
      intro x hx y hy
      exact Subtype.ext (ha' (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))
    · right
      intro x hx y hy
      exact Subtype.ext (hb' (mem_image_of_mem _ hx) (mem_image_of_mem _ hy))

/-- Every Hausdorff biconnected space is punctiform: every compact subset is totally
disconnected. -/
theorem isTotallyDisconnected_of_isCompact_of_biconnectedSpace [T2Space X] [BiconnectedSpace X]
    {K : Set X} (hK : IsCompact K) : IsTotallyDisconnected K := by
  intro s hsK hsc x hx y hy
  have hclK : closure s ⊆ K := closure_minimal hsK hK.isClosed
  have hclCompact : IsCompact (closure s) := hK.of_isClosed_subset isClosed_closure hclK
  let : CompactSpace (closure s) := isCompact_iff_compactSpace.mp hclCompact
  let : BiconnectedSpace (closure s) := biconnectedSpace_of_isPreconnected hsc.closure
  have hsub : Subsingleton (closure s) :=
    subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  exact congrArg Subtype.val
    (hsub.elim ⟨x, subset_closure hx⟩ ⟨y, subset_closure hy⟩)

/-- Every σ-compact normal Hausdorff biconnected space has at most one point. -/
theorem subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace
    [SigmaCompactSpace X] [T2Space X] [NormalSpace X] [BiconnectedSpace X] : Subsingleton X := by
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  obtain ⟨K, hK, hcover⟩ := SigmaCompactSpace.exists_compact_covering (X := X)
  exact CompactAvoidance.subsingleton_of_preconnected_compact_cover K hK
    (fun n ↦ isTotallyDisconnected_of_isCompact_of_biconnectedSpace (hK n)) hcover

/-- Every weakly locally compact Hausdorff biconnected space has at most one point. -/
theorem subsingleton_of_weaklyLocallyCompactSpace_of_t2Space_of_biconnectedSpace
    [WeaklyLocallyCompactSpace X] [T2Space X] [BiconnectedSpace X] : Subsingleton X := by
  by_cases hcomp : CompactSpace X
  · exact subsingleton_of_compactSpace_of_t2Space_of_biconnectedSpace
  have : NoncompactSpace X := ⟨fun h ↦ hcomp ⟨h⟩⟩
  have : PreconnectedSpace X := BiconnectedSpace.toPreconnectedSpace
  have : T2Space (OnePoint X) := inferInstance
  have : ConnectedSpace (OnePoint X) := inferInstance
  refine ⟨fun x y ↦ ?_⟩
  by_contra hxy
  obtain ⟨U, V, hU, hV, hxU, hyV, hUV⟩ := t2_separation hxy
  obtain ⟨K, hKc, hKx⟩ := exists_compact_mem_nhds x
  obtain ⟨L, hLc, hLy⟩ := exists_compact_mem_nhds y
  obtain ⟨F, hFx, hFc, hFU⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem (hU.mem_nhds hxU) hKx)
  obtain ⟨G, hGy, hGc, hGV⟩ := exists_mem_nhds_isClosed_subset
    (Filter.inter_mem (hV.mem_nhds hyV) hLy)
  have hFcomp : IsCompact F := hKc.of_isClosed_subset hFc (hFU.trans inter_subset_right)
  have hGcomp : IsCompact G := hLc.of_isClosed_subset hGc (hGV.trans inter_subset_right)
  have hFimg_closed : IsClosed (((↑) : X → OnePoint X) '' F) :=
    (OnePoint.isClosed_image_coe).mpr ⟨hFc, hFcomp⟩
  have hGimg_closed : IsClosed (((↑) : X → OnePoint X) '' G) :=
    (OnePoint.isClosed_image_coe).mpr ⟨hGc, hGcomp⟩
  have hFimg_nhds : (((↑) : X → OnePoint X) '' F) ∈ 𝓝 (x : OnePoint X) := by
    rw [OnePoint.nhds_coe_eq]
    exact Filter.image_mem_map hFx
  have hGimg_nhds : (((↑) : X → OnePoint X) '' G) ∈ 𝓝 (y : OnePoint X) := by
    rw [OnePoint.nhds_coe_eq]
    exact Filter.image_mem_map hGy
  obtain ⟨A', hA'F, hA'c, hA'n⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed
    hFimg_closed hFimg_nhds OnePoint.infty_notMem_image_coe
  obtain ⟨B', hB'G, hB'c, hB'n⟩ := exists_nontrivial_preconnected_of_mem_nhds_closed
    hGimg_closed hGimg_nhds OnePoint.infty_notMem_image_coe
  let A : Set X := ((↑) : X → OnePoint X) ⁻¹' A'
  let B : Set X := ((↑) : X → OnePoint X) ⁻¹' B'
  have hAimg : ((↑) : X → OnePoint X) '' A = A' := by
    apply image_preimage_eq_of_subset
    exact hA'F.trans (image_subset_range _ _)
  have hBimg : ((↑) : X → OnePoint X) '' B = B' := by
    apply image_preimage_eq_of_subset
    exact hB'G.trans (image_subset_range _ _)
  have hAc : IsPreconnected A := by
    rw [← OnePoint.isOpenEmbedding_coe.isInducing.isPreconnected_image, hAimg]
    exact hA'c
  have hBc : IsPreconnected B := by
    rw [← OnePoint.isOpenEmbedding_coe.isInducing.isPreconnected_image, hBimg]
    exact hB'c
  have hAn : ¬A.Subsingleton := fun hs ↦ hA'n (hAimg ▸ hs.image _)
  have hBn : ¬B.Subsingleton := fun hs ↦ hB'n (hBimg ▸ hs.image _)
  have hAF : A ⊆ F := fun z hz ↦ by
    obtain ⟨w, hwF, hwe⟩ := hA'F hz
    exact OnePoint.coe_injective hwe ▸ hwF
  have hBG : B ⊆ G := fun z hz ↦ by
    obtain ⟨w, hwG, hwe⟩ := hB'G hz
    exact OnePoint.coe_injective hwe ▸ hwG
  have hdisj : Disjoint A B :=
    hUV.mono (hAF.trans (hFU.trans inter_subset_left)) (hBG.trans (hGV.trans inter_subset_left))
  exact (BiconnectedSpace.subsingleton_or_subsingleton hAc hBc hdisj).elim hAn hBn

end CompactAndLocallyCompact

end TopologyByExample
end
end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.DoubleJonesProperties
section _Consolidated_003

/-!
# Properties of the double Jones construction

Closed scattered levels give a scattered double Jones space. Boundedness and
countable compactness are controlled by the two tails and finitely many levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
open Set Filter Topology TopologicalSpace
namespace TopologyByExample.DoubleJones.Data

variable {Y : Type*} [TopologicalSpace Y] (d : Data Y)

/-- The ordinary points whose original coordinates belong to a given subset. -/
noncomputable def levels (s : Set Y) : Set (Space d) := ⋃ n, d.chart n '' s

theorem preimage_levels (n : ℤ) (s : Set Y) : d.chart n ⁻¹' d.levels s = s := by
  ext y
  constructor
  · intro h
    obtain ⟨m, z, hz, he⟩ := mem_iUnion.mp h
    exact (Space.point.inj he).2 ▸ hz
  · intro h
    exact mem_iUnion.mpr ⟨n, y, h, rfl⟩

private theorem neg_notMem_levels (s : Set Y) : Space.neg ∉ d.levels s := by
  intro h
  obtain ⟨_, _, _, he⟩ := mem_iUnion.mp h
  contradiction

private theorem pos_notMem_levels (s : Set Y) : Space.pos ∉ d.levels s := by
  intro h
  obtain ⟨_, _, _, he⟩ := mem_iUnion.mp h
  contradiction

theorem isOpen_levels {s : Set Y} (hs : IsOpen s) : IsOpen (d.levels s) := by
  refine d.isOpen_iff.mpr ⟨fun n ↦ by rwa [d.preimage_levels], ?_, ?_⟩
  · exact fun h ↦ (d.neg_notMem_levels s h).elim
  · exact fun h ↦ (d.pos_notMem_levels s h).elim

theorem isSigmaCompact_levels {s : Set Y} (hs : IsSigmaCompact s) : IsSigmaCompact (d.levels s) :=
  isSigmaCompact_iUnion _ fun n ↦ hs.image (d.continuous_chart n)

/-- The complementary ordinary levels, together with both ideal ends, are countably compact
whenever the complementary part of a single level is. -/
theorem isCountablyCompact_compl_levels {s : Set Y} (hs : IsCountablyCompact sᶜ) :
    IsCountablyCompact (d.levels s)ᶜ := by
  classical
  apply isCountablyCompact_iff_countable_open_cover.mpr
  intro U hU hcover
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcover (d.neg_notMem_levels s))
  obtain ⟨j, hj⟩ := mem_iUnion.mp (hcover (d.pos_notMem_levels s))
  obtain ⟨a, ha⟩ := (d.isOpen_iff.mp (hU i)).2.1 hi
  obtain ⟨b, hb⟩ := (d.isOpen_iff.mp (hU j)).2.2 hj
  let F := Finset.Icc a b
  have hmid := F.isCountablyCompact_biUnion (f := fun n ↦ d.chart n '' sᶜ)
    fun n _ ↦ hs.image (d.continuous_chart n)
  have hsub : (⋃ n ∈ F, d.chart n '' sᶜ) ⊆ (d.levels s)ᶜ := by
    rintro x hx
    obtain ⟨n, _, y, hy, rfl⟩ := mem_iUnion₂.mp hx
    exact fun h ↦ hy (show y ∈ s from d.preimage_levels n s ▸
      (show y ∈ d.chart n ⁻¹' d.levels s from h))
  obtain ⟨T, hT⟩ := hmid.elim_finite_subcover hU (hsub.trans hcover)
  refine ⟨insert i (insert j T), fun x hx ↦ ?_⟩
  obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := d.surjective_quotient x
  · exact mem_iUnion₂.mpr ⟨i, by simp, hi⟩
  · exact mem_iUnion₂.mpr ⟨j, by simp, hj⟩
  · by_cases hna : n ≤ a
    · exact mem_iUnion₂.mpr ⟨i, by simp, ha n hna y⟩
    by_cases hnb : b ≤ n
    · exact mem_iUnion₂.mpr ⟨j, by simp, hb n hnb y⟩
    have hy : y ∈ sᶜ := fun hy ↦ hx (mem_iUnion.mpr ⟨n, y, hy, rfl⟩)
    obtain ⟨k, hk, hxk⟩ := mem_iUnion₂.mp (hT (mem_iUnion₂.mpr
      ⟨n, Finset.mem_Icc.mpr ⟨by omega, by omega⟩, y, hy, rfl⟩))
    exact mem_iUnion₂.mpr ⟨k, by simp [hk], hxk⟩

/-- Pseudocompactness of all levels, together with the full tails at the ends,
bounds every continuous real function. -/
theorem pseudocompactSpace [PseudocompactSpace Y] : PseudocompactSpace (Space d) := by
  constructor
  intro f
  let I (x : Space d) := Ioo (f x - 1) (f x + 1)
  have hI (x : Space d) : IsOpen (f ⁻¹' I x) := isOpen_Ioo.preimage f.continuous
  have hxI (x : Space d) : f x ∈ I x := ⟨by linarith, by linarith⟩
  obtain ⟨a, ha⟩ := (d.isOpen_iff.mp (hI .neg)).2.1 (hxI _)
  obtain ⟨b, hb⟩ := (d.isOpen_iff.mp (hI .pos)).2.2 (hxI _)
  let t := ⋃ n ∈ Icc a b, range (f ∘ d.chart n)
  have hbd n := PseudocompactSpace.bddAbove_and_bddBelow_range
    (⟨f ∘ d.chart n, f.continuous.comp (d.continuous_chart n)⟩ : C(Y, ℝ))
  have ht : BddAbove t ∧ BddBelow t :=
    ⟨(finite_Icc a b).bddAbove_biUnion.mpr fun n _ ↦ (hbd n).1,
      (finite_Icc a b).bddBelow_biUnion.mpr fun n _ ↦ (hbd n).2⟩
  have hsub : range f ⊆ I .neg ∪ I .pos ∪ t := by
    rintro _ ⟨x, rfl⟩
    obtain ⟨(_ | _ | ⟨n,y⟩), rfl⟩ := d.surjective_quotient x
    · exact Or.inl (Or.inl (hxI _))
    · exact Or.inl (Or.inr (hxI _))
    · by_cases hna : n ≤ a
      · exact Or.inl (Or.inl (ha n hna y))
      by_cases hnb : b ≤ n
      · exact Or.inl (Or.inr (hb n hnb y))
      exact Or.inr (mem_iUnion₂.mpr ⟨n, ⟨by omega, by omega⟩, y, rfl⟩)
  exact ⟨((bddAbove_Ioo.union bddAbove_Ioo).union ht.1).mono hsub,
    ((bddBelow_Ioo.union bddBelow_Ioo).union ht.2).mono hsub⟩

private theorem isolate_finite_charts [ScatteredSpace Y] (F : Finset ℤ) {s : Set (Space d)}
    (hs : s.Nonempty) (hsub : s ⊆ ⋃ n ∈ F, range (d.chart n)) :
    ∃ x ∈ s, ∃ U ∈ 𝓝 x, U ∩ s ⊆ {x} := by
  classical
  induction F using Finset.induction_on generalizing s with
  | empty =>
    exact (hs.ne_empty (by simpa using hsub)).elim
  | insert n F _ ih =>
    by_cases h : s ⊆ range (d.chart n)
    · exact ScatteredSpace.exists_isolated_of_isEmbedding
        (d.closedEmbedding_chart n).isEmbedding h hs
    have hsub' : s \ range (d.chart n) ⊆ ⋃ m ∈ F, range (d.chart m) := by
      intro x hx
      obtain ⟨m, hm, hxm⟩ := mem_iUnion₂.mp (hsub hx.1)
      rcases Finset.mem_insert.mp hm with rfl | hm
      · exact (hx.2 hxm).elim
      · exact mem_iUnion₂.mpr ⟨m, hm, hxm⟩
    obtain ⟨x, hx, U, hUx, hUs⟩ := ih (sdiff_nonempty.mpr h) hsub'
    exact ⟨x, hx.1, U ∩ (range (d.chart n))ᶜ, inter_mem hUx
      ((d.closedEmbedding_chart n).isClosed_range.isOpen_compl.mem_nhds hx.2),
      fun _ hz ↦ hUs ⟨hz.1.1, hz.2, hz.1.2⟩⟩

/-- With T₁ scattered levels the entire glued space is scattered. -/
theorem scatteredSpace [T1Space Y] [ScatteredSpace Y] : ScatteredSpace (Space d) := by
  classical
  apply scatteredSpace_iff_exists_isolated.mpr
  intro s hs
  by_cases h : ∃ n y, d.chart n y ∈ s
  · obtain ⟨n, y, hy⟩ := h
    let F := Finset.Icc (n-1) (n+1)
    let O := ⋃ m ∈ F, range (Raw.layer (Y := Y) m)
    let W := kernImage d.quotient O
    have hO : IsOpen O := isOpen_biUnion fun m _ ↦
      (Raw.isOpenMap_layer m).isOpen_range
    have hW : IsOpen W := isClosedMap_iff_kernImage.mp d.isClosedMap hO
    have hw : d.chart n y ∈ W := by
      rintro (_ | _ | ⟨j, z⟩) he <;> try contradiction
      obtain ⟨he', he''⟩ := Space.point.inj he
      subst z
      exact mem_iUnion₂.mpr ⟨j, Finset.mem_Icc.mpr (d.nearby he'.symm), y, rfl⟩
    have hsub : W ∩ s ⊆ ⋃ m ∈ F, range (d.chart m) := by
      intro x hx
      obtain ⟨z, rfl⟩ := d.surjective_quotient x
      obtain ⟨m, hm, y, rfl⟩ := mem_iUnion₂.mp (show z ∈ O from hx.1 rfl)
      exact mem_iUnion₂.mpr ⟨m, hm, y, rfl⟩
    obtain ⟨x, hx, V, hV, hVs⟩ := d.isolate_finite_charts F (s := W ∩ s) ⟨_, hw, hy⟩ hsub
    exact ⟨x, hx.2, V ∩ W, inter_mem hV (hW.mem_nhds hx.1),
      fun _ hz ↦ hVs ⟨hz.1.1, hz.1.2, hz.2⟩⟩
  · have hfin : s.Finite := by
      apply (toFinite {Space.neg (d := d), Space.pos}).subset
      intro x hx
      obtain ⟨(_ | _ | ⟨n, y⟩), rfl⟩ := d.surjective_quotient x
      · exact Or.inl rfl
      · exact Or.inr rfl
      · exact (h ⟨n,y,hx⟩).elim
    obtain ⟨x, hx⟩ := hs
    refine ⟨x, hx, (s \ {x})ᶜ, (hfin.sdiff.isClosed.isOpen_compl.mem_nhds (by simp)), ?_⟩
    exact fun _ hz ↦ by by_contra he; exact hz.1 ⟨hz.2, he⟩

end TopologyByExample.DoubleJones.Data
end

end _Consolidated_003
