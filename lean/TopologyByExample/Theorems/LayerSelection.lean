/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.LayeredTopology
public import TopologyByExample.Theorems.Consolidated.GeneralLayer013
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.Consolidated.KorovinOrbits
public import TopologyByExample.Theorems.SparseTwin023

/-!
# Spread labellings

A labelling of a set `Y` in a topological space is *spread on* `Y` if every infinite subset of `Y`
has an accumulation point in `Y` with any prescribed label. We construct spread labellings by
choosing representatives, and find small subsets on which a labelling stays spread.

## Main statements

* `TopologyByExample.LayerSelection.exists_selection`: a function `f : K → T` and a labelling
  of `K` whose graph meets, with every label, each of a given family of subsets of `K × T` with
  large projections to `K`.
* `TopologyByExample.LayerSelection.exists_small`: a spread labelling remains spread on some set of
  cardinality `𝔠` containing a given one of cardinality at most `𝔠`.
* `TopologyByExample.LayerSelection.two_pow_le_accPt`: infinite sets in extremally disconnected
  compact Hausdorff spaces have at least `2 ^ 𝔠` accumulation points.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample

/-- Every infinite subset of `Y` has accumulation points in `Y` with every label. -/
@[expose]
def SpreadOn {M P : Type*} [TopologicalSpace M] (ℓ : M → P) (Y : Set M) : Prop :=
  ∀ s ⊆ Y, s.Infinite → ∀ p, ∃ x ∈ Y, ℓ x = p ∧ AccPt x (𝓟 s)

namespace LayerSelection

theorem spread_of_spreadOn {M P Q : Type*} [TopologicalSpace M] {ℓ : M → P} {Y : Set M}
    (h : SpreadOn ℓ Y) {g : P → Q} (hg : Surjective g) : Spread fun y : Y ↦ g (ℓ y) := by
  refine ⟨fun s hs q ↦ ?_⟩
  obtain ⟨p, rfl⟩ := hg q
  obtain ⟨x, hx, rfl, hac⟩ := h (Subtype.val '' s) (Subtype.coe_image_subset _ _)
    (hs.image Subtype.val_injective.injOn) p
  refine ⟨⟨x, hx⟩, rfl, accPt_iff_nhds.2 fun U hU ↦ ?_⟩
  obtain ⟨V, hV, hVU⟩ := mem_nhds_subtype _ _ _ |>.1 hU
  obtain ⟨_, ⟨hyV, y, hy, rfl⟩, hne⟩ := accPt_iff_nhds.1 hac V hV
  exact ⟨y, ⟨hVU hyV, hy⟩, fun he ↦ hne (congrArg Subtype.val he)⟩

/-! ### Representatives -/

theorem exists_selection {K T : Type} [Nonempty T] (hK : ℵ₀ ≤ #K) (𝒜 : Set (Set (K × T)))
    (h𝒜 : #𝒜 ≤ #K) :
    ∃ (f : K → T) (Z : K → ℤ), ∀ A ∈ 𝒜, #K ≤ #(Prod.fst '' A) → ∀ z, ∃ k, Z k = z ∧
      (k, f k) ∈ A := by
  classical
  let J := {A : 𝒜 // #K ≤ #(Prod.fst '' A.val)} × ℤ
  have hJ : #J ≤ #(NovakRecursion.Index #K) := by
    rw [mk_ord_toType]
    simp only [J, mk_prod, lift_id, mk_int]
    exact (mul_le_mul' ((mk_subtype_le _).trans h𝒜) hK).trans (mul_eq_self hK).le
  obtain ⟨e⟩ := (le_def _ _).1 hJ
  let C : NovakRecursion.Index #K → Set K := fun a ↦
    if hh : ∃ j, e j = a then Prod.fst '' hh.choose.1.val.val else univ
  have hCe (j) : C (e j) = Prod.fst '' j.1.val.val := by
    have hh : ∃ j', e j' = e j := ⟨j, rfl⟩
    simp only [C, dite_eq_left_of_eq_true (eq_true hh)]
    rw [e.injective hh.choose_spec]
  have hC (a) : #K ≤ #(C a) := by
    by_cases hh : ∃ j, e j = a
    · obtain ⟨j, rfl⟩ := hh
      rw [hCe]
      exact j.1.property
    · simp [C, hh]
  let h : J → K := fun j ↦ NovakRecursion.points #K hK id C hC (e j)
  have hinj : Injective h := (NovakRecursion.points_injective #K hK id C hC).comp e.injective
  have hmem (j) : ∃ t, (h j, t) ∈ j.1.val.val := by
    have : h j ∈ Prod.fst '' j.1.val.val := by
      rw [← hCe]
      exact (NovakRecursion.points_spec #K hK id C hC (e j)).1
    obtain ⟨⟨k, t⟩, hkt, hk⟩ := this
    exact ⟨t, hk ▸ hkt⟩
  choose t ht using hmem
  refine ⟨fun k ↦ if hk : ∃ j, h j = k then t hk.choose else Classical.arbitrary T,
    fun k ↦ if hk : ∃ j, h j = k then hk.choose.2 else 0, fun A hA hb z ↦ ?_⟩
  let j : J := (⟨⟨A, hA⟩, hb⟩, z)
  have hj : ∃ j', h j' = h j := ⟨j, rfl⟩
  have he : hj.choose = j := hinj hj.choose_spec
  refine ⟨h j, ?_, ?_⟩
  · simp only [dite_eq_left_of_eq_true (eq_true hj), he]
    rfl
  · simp only [dite_eq_left_of_eq_true (eq_true hj), he]
    exact ht j

theorem exists_small {M P : Type} [TopologicalSpace M] [Countable P] {ℓ : M → P} {Y : Set M}
    (h : SpreadOn ℓ Y) (hY : 𝔠 ≤ #Y) {A : Set M} (hA : A ⊆ Y) (hAc : #A ≤ 𝔠) :
    ∃ Y' ⊆ Y, A ⊆ Y' ∧ #Y' = 𝔠 ∧ SpreadOn ℓ Y' := by
  classical
  obtain ⟨B, hB⟩ := le_mk_iff_exists_set.1 hY
  let B' : Set M := Subtype.val '' B
  have hB' : #B' = 𝔠 := (mk_image_eq Subtype.val_injective).trans hB
  have hBn : B'.Nonempty := by
    refine nonempty_coe_sort.1 (mk_ne_zero_iff.1 ?_)
    rw [hB']
    exact continuum_ne_zero
  obtain ⟨x₀, hx₀⟩ := hBn
  have hB'Y : B' ⊆ Y := Subtype.coe_image_subset _ _
  -- An accumulation point in `Y` of the range of an injective sequence, for every label.
  have hac (s : ℕ → M) (p : P) : ∃ x ∈ Y, (Injective s ∧ range s ⊆ Y) →
      ℓ x = p ∧ AccPt x (𝓟 (range s)) := by
    by_cases hs : Injective s ∧ range s ⊆ Y
    · obtain ⟨x, hx, hx'⟩ := h _ hs.2 (infinite_range_of_injective hs.1) p
      exact ⟨x, hx, fun _ ↦ hx'⟩
    · exact ⟨x₀, hB'Y hx₀, fun h ↦ (hs h).elim⟩
  choose a haY ha using hac
  obtain ⟨H, hxH, hHc, hH⟩ := CardinalFunctions.CountableSpread.exists_closed_under
    aleph0_le_continuum continuum_power_aleph0
    (fun s ↦ A ∪ B' ∪ range (a s)) (fun s ↦ (mk_union_le _ _).trans <| add_le_of_le
      aleph0_le_continuum ((mk_union_le _ _).trans <| add_le_of_le aleph0_le_continuum hAc hB'.le)
      ((mk_le_aleph0_iff.2 (countable_range _)).trans aleph0_le_continuum)) x₀
  have hsub := hH (fun _ ↦ x₀) fun _ ↦ hxH
  have hABH : A ∪ B' ⊆ H ∩ Y := subset_inter (subset_union_left.trans hsub)
    (union_subset hA hB'Y)
  refine ⟨H ∩ Y, inter_subset_right, subset_union_left.trans hABH, le_antisymm
    ((mk_le_mk_of_subset inter_subset_left).trans hHc)
    (hB'.ge.trans (mk_le_mk_of_subset (subset_union_right.trans hABH))), fun s hs hi p ↦ ?_⟩
  let u : ℕ → M := fun n ↦ hi.natEmbedding s n
  have hu : Injective u := Subtype.val_injective.comp (hi.natEmbedding s).injective
  have hus : range u ⊆ s := by
    rintro _ ⟨n, rfl⟩
    exact (hi.natEmbedding s n).property
  obtain ⟨hp, hx⟩ := ha u p ⟨hu, (hus.trans hs).trans inter_subset_right⟩
  exact ⟨a u p, ⟨hH u (fun n ↦ (hs (hus (mem_range_self n))).1) (.inr (mem_range_self p)),
    haY u p⟩, hp, hx.mono (principal_mono.2 hus)⟩

/-! ### Accumulation points in extremally disconnected compact spaces -/

section ExtremallyDisconnected

variable {K : Type} [TopologicalSpace K] [CompactSpace K] [T2Space K]

/-- An infinite set contains a sequence of points with pairwise disjoint neighbourhoods. -/
private theorem exists_disjoint_nhds {S : Set K} (hS : S.Infinite) :
    ∃ (s : ℕ → K) (U : ℕ → Set K), (∀ n, s n ∈ S ∧ IsOpen (U n) ∧ s n ∈ U n) ∧
      Pairwise (Disjoint on U) := by
  obtain ⟨x, -, hx⟩ := isCompact_univ.isCountablyCompact.exists_accPt_of_infinite
    (subset_univ S) hS
  have hstep (V : {V : Set K // IsOpen V ∧ x ∈ V}) : ∃ W : {V : Set K // IsOpen V ∧ x ∈ V},
      W.val ⊆ V.val ∧ ∃ y ∈ S, y ∈ V.val ∧ y ∉ closure W.val := by
    obtain ⟨y, ⟨hyV, hyS⟩, hne⟩ := accPt_iff_nhds.1 hx V.val (V.property.1.mem_nhds V.property.2)
    obtain ⟨N, hN, hNc, hNV⟩ := exists_mem_nhds_isClosed_subset
      ((V.property.1.sdiff (isClosed_singleton (x := y))).mem_nhds ⟨V.property.2, hne.symm⟩)
    refine ⟨⟨interior N, isOpen_interior, mem_interior_iff_mem_nhds.2 hN⟩,
      (interior_subset.trans hNV).trans sdiff_subset, y, hyS, hyV, fun hy ↦ ?_⟩
    exact (hNV (closure_minimal interior_subset hNc hy)).2 rfl
  choose W hWV y hyS hyV hyW using hstep
  let V : ℕ → {V : Set K // IsOpen V ∧ x ∈ V} :=
    fun n ↦ W^[n] ⟨univ, isOpen_univ, mem_univ x⟩
  have hV (n : ℕ) : V (n + 1) = W (V n) := iterate_succ_apply' W n _
  have hanti : Antitone fun n ↦ (V n).val := antitone_nat_of_succ_le fun n ↦ by
    rw [hV]
    exact hWV _
  refine ⟨fun n ↦ y (V n), fun n ↦ (V n).val \ closure (V (n + 1)).val, fun n ↦ ⟨hyS _,
    (V n).property.1.sdiff isClosed_closure, hyV _, ?_⟩, ?_⟩
  · rw [hV]
    exact hyW _
  · have hlt {m n : ℕ} (hmn : m < n) : Disjoint ((V m).val \ closure (V (m + 1)).val)
        ((V n).val \ closure (V (n + 1)).val) :=
      disjoint_left.2 fun z hz hz' ↦ hz.2 (subset_closure (hanti hmn hz'.1))
    exact fun m n hmn ↦ hmn.lt_or_gt.elim hlt fun h ↦ (hlt h).symm

theorem two_pow_le_accPt [ExtremallyDisconnected K] {S : Set K} (hS : S.Infinite) :
    2 ^ 𝔠 ≤ #{x | AccPt x (𝓟 S)} := by
  obtain ⟨s, U, hs, hU⟩ := exists_disjoint_nhds hS
  let g : Ultrafilter ℕ → K := Ultrafilter.extend s
  have hg (u : Ultrafilter ℕ) : Tendsto s u (𝓝 (g u)) := ultrafilter_extend_eq_iff.1 rfl
  have hmem {u : Ultrafilter ℕ} {A : Set ℕ} (hA : A ∈ u) : g u ∈ closure (⋃ n ∈ A, U n) :=
    mem_closure_of_tendsto (hg u) (Filter.mem_of_superset hA fun n hn ↦
      mem_biUnion hn (hs n).2.2)
  have hinj : Injective g := by
    intro u v huv
    by_contra hne
    obtain ⟨A, hA, hA'⟩ : ∃ A ∈ u, A ∉ v := by
      by_contra h
      push Not at h
      exact hne (Ultrafilter.eq_of_le fun A hA ↦ by_contra fun hA' ↦
        (Ultrafilter.compl_mem_iff_notMem.1 (h _ (Ultrafilter.compl_mem_iff_notMem.2 hA'))) hA)
    have ho (B : Set ℕ) : IsOpen (⋃ n ∈ B, U n) := isOpen_biUnion fun n _ ↦ (hs n).2.1
    have hd : Disjoint (⋃ n ∈ A, U n) (⋃ n ∈ Aᶜ, U n) := by
      simp only [disjoint_iUnion_left, disjoint_iUnion_right]
      exact fun n hn m hm ↦ hU fun h ↦ hn (h ▸ hm)
    have hcl := (hd.closure_left (ho _)).closure_right
      (ExtremallyDisconnected.open_closure _ (ho A))
    exact disjoint_left.1 hcl (hmem hA)
      (huv ▸ hmem (Ultrafilter.compl_mem_iff_notMem.2 hA'))
  have hsub : g '' {u | g u ∉ range s} ⊆ {x | AccPt x (𝓟 S)} := by
    rintro _ ⟨u, hu, rfl⟩
    refine accPt_iff_nhds.2 fun V hV ↦ ?_
    obtain ⟨n, hn⟩ := (((hg u).eventually hV)).exists
    exact ⟨s n, ⟨hn, (hs n).1⟩, fun h ↦ hu ⟨n, h⟩⟩
  refine le_trans ?_ (mk_le_mk_of_subset hsub)
  rw [mk_image_eq hinj]
  have hc : #{u | g u ∈ range s} ≤ ℵ₀ :=
    mk_le_aleph0_iff.2 ((countable_range s).preimage hinj)
  have hinf : Infinite (Ultrafilter ℕ) := by
    rw [infinite_iff, NovakAccumulation.cardinal_ambient]
    exact aleph0_le_continuum.trans (cantor _).le
  have := mk_compl_of_infinite {u | g u ∈ range s} (hc.trans_lt (by
    rw [NovakAccumulation.cardinal_ambient]
    exact aleph0_lt_continuum.trans (cantor _)))
  rw [NovakAccumulation.cardinal_ambient] at this
  exact this.ge

end ExtremallyDisconnected

end LayerSelection

end TopologyByExample
