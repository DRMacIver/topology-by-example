/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.GridProperties
import Mathlib.Topology.UrysohnsLemma
import TopologyByExample.Theorems.SeparationVariants
import TopologyByExample.Theorems.Category

/-!
# Points at infinity seen from open sets

Let `S i` be a family of open subsets of a locally compact Hausdorff space `B`. The space `Ends S`
adds to `B` a point `x i` for each `i`, whose basic neighbourhoods are the sets
`{x i} ∪ S i \ K` with `K` compact. If `S i` is all of `B`, then this is a one-point
compactification. In general closed noncompact sets that avoid all `S i` make it irregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

variable {B I : Type*}

/-- The space `B` with a point at infinity for each member of a family of subsets. -/
def Ends (_S : I → Set B) : Type _ := B ⊕ I

namespace Ends

variable {S : I → Set B}

/-- The inclusion of the space. -/
def of (b : B) : Ends S := Sum.inl b

/-- The points at infinity. -/
def pt (i : I) : Ends S := Sum.inr i

theorem of_injective : Function.Injective (of (S := S)) := Sum.inl_injective

theorem of_ne_pt (b : B) (i : I) : (of b : Ends S) ≠ pt i := Sum.inl_ne_inr

theorem of_or_pt (z : Ends S) : (∃ b, z = of b) ∨ ∃ i, z = pt i := by
  rcases z with b | i
  exacts [.inl ⟨b, rfl⟩, .inr ⟨i, rfl⟩]

variable [TopologicalSpace B]

instance : TopologicalSpace (Ends S) where
  IsOpen U := IsOpen (of ⁻¹' U) ∧ ∀ i, pt i ∈ U → ∃ K, IsCompact K ∧ S i \ K ⊆ of ⁻¹' U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨∅, isCompact_empty, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun i hi ↦ ?_⟩
    obtain ⟨K, hK, hKU⟩ := hU.2 i hi.1
    obtain ⟨L, hL, hLV⟩ := hV.2 i hi.2
    exact ⟨K ∪ L, hK.union hL, fun b hb ↦ ⟨hKU ⟨hb.1, fun h ↦ hb.2 (.inl h)⟩,
      hLV ⟨hb.1, fun h ↦ hb.2 (.inr h)⟩⟩⟩
  isOpen_sUnion F hF := by
    refine ⟨?_, fun i ⟨U, hU, hi⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hF U hU).1
    · obtain ⟨K, hK, hKU⟩ := (hF U hU).2 i hi
      exact ⟨K, hK, fun b hb ↦ ⟨U, hU, hKU hb⟩⟩

theorem isOpen_iff {U : Set (Ends S)} : IsOpen U ↔
    IsOpen (of ⁻¹' U) ∧ ∀ i, pt i ∈ U → ∃ K, IsCompact K ∧ S i \ K ⊆ of ⁻¹' U := Iff.rfl

theorem isOpenEmbedding_of : IsOpenEmbedding (of (S := S)) := by
  refine .of_continuous_injective_isOpenMap (continuous_def.2 fun U hU ↦ hU.1) of_injective
    fun U hU ↦ isOpen_iff.2 ⟨?_, fun i ⟨b, _, hb⟩ ↦ (of_ne_pt b i hb).elim⟩
  rwa [preimage_image_eq _ of_injective]

/-- The basic neighbourhood of a point at infinity. -/
def nbhd (i : I) (K : Set B) : Set (Ends S) := insert (pt i) (of '' (S i \ K))

omit [TopologicalSpace B] in
theorem pt_mem_nbhd (i : I) (K : Set B) : (pt i : Ends S) ∈ nbhd i K := mem_insert _ _

omit [TopologicalSpace B] in
theorem of_mem_nbhd {i : I} {K : Set B} {b : B} : (of b : Ends S) ∈ nbhd i K ↔ b ∈ S i \ K := by
  simp [nbhd, of_ne_pt, of_injective.eq_iff]

omit [TopologicalSpace B] in
theorem pt_mem_nbhd_iff {i j : I} {K : Set B} : (pt j : Ends S) ∈ nbhd i K ↔ j = i := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ pt_mem_nbhd _ _⟩
  rcases h with h | ⟨b, _, h⟩
  exacts [Sum.inr_injective h, (of_ne_pt _ _ h).elim]

variable [T2Space B]

theorem isOpen_nbhd (hS : ∀ i, IsOpen (S i)) (i : I) {K : Set B} (hK : IsCompact K) :
    IsOpen (nbhd i K : Set (Ends S)) := by
  refine isOpen_iff.2 ⟨?_, fun j hj ↦ ⟨K, hK, fun b hb ↦ of_mem_nbhd.2 ?_⟩⟩
  · convert (hS i).sdiff hK.isClosed using 1
    ext b
    exact of_mem_nbhd
  · rwa [← pt_mem_nbhd_iff.1 hj]

theorem mem_nhds_pt (hS : ∀ i, IsOpen (S i)) {i : I} {U : Set (Ends S)} :
    U ∈ 𝓝 (pt i) ↔ ∃ K, IsCompact K ∧ nbhd i K ⊆ U := by
  refine ⟨fun h ↦ ?_, fun ⟨K, hK, h⟩ ↦
    mem_of_superset ((isOpen_nbhd hS i hK).mem_nhds (pt_mem_nbhd _ _)) h⟩
  obtain ⟨V, hVU, hV, hi⟩ := mem_nhds_iff.1 h
  obtain ⟨K, hK, hKV⟩ := hV.2 i hi
  exact ⟨K, hK, insert_subset (hVU hi) (image_subset_iff.2 (hKV.trans (preimage_mono hVU)))⟩

/-- A map into `B` converges to a point at infinity if it is eventually in the open set and leaves
every compact set. -/
theorem tendsto_pt (hS : ∀ i, IsOpen (S i)) {i : I} {A : Type*} {l : Filter A} {f : A → B}
    (hf : ∀ᶠ a in l, f a ∈ S i) (hK : ∀ K, IsCompact K → ∀ᶠ a in l, f a ∉ K) :
    Tendsto (fun a ↦ (of (f a) : Ends S)) l (𝓝 (pt i)) := by
  intro U hU
  obtain ⟨K, hK', hKU⟩ := (mem_nhds_pt hS).1 hU
  have h0 : ∀ᶠ a in l, (of (f a) : Ends S) ∈ U := by
    filter_upwards [hf, hK K hK'] with a h1 h2
    exact hKU (of_mem_nbhd.2 ⟨h1, h2⟩)
  exact h0

theorem isClosed_of_compact {K : Set B} (hK : IsCompact K) :
    IsClosed (of '' K : Set (Ends S)) := by
  refine isOpen_compl_iff.1 (isOpen_iff.2 ⟨?_, fun i _ ↦ ⟨K, hK, fun b hb ⟨c, hc, h⟩ ↦ ?_⟩⟩)
  · rw [preimage_compl, preimage_image_eq _ of_injective]
    exact hK.isClosed.isOpen_compl
  · exact hb.2 (of_injective h ▸ hc)

variable [WeaklyLocallyCompactSpace B]

/-! ### Separation -/

theorem t2Space (hS : ∀ i, IsOpen (S i)) (hd : Pairwise (Function.onFun Disjoint S)) :
    T2Space (Ends S) := by
  have key (b : B) (i : I) : ∃ U V : Set (Ends S), IsOpen U ∧ IsOpen V ∧ of b ∈ U ∧ pt i ∈ V ∧
      Disjoint U V := by
    obtain ⟨K, hK, hb⟩ := exists_compact_mem_nhds b
    refine ⟨of '' interior K, nbhd i K, isOpenEmbedding_of.isOpenMap _ isOpen_interior,
      isOpen_nbhd hS i hK, mem_image_of_mem _ (mem_interior_iff_mem_nhds.2 hb), pt_mem_nbhd _ _, ?_⟩
    rw [Set.disjoint_left]
    rintro _ ⟨c, hc, rfl⟩ h
    exact (of_mem_nbhd.1 h).2 (interior_subset hc)
  refine ⟨fun z w hzw ↦ ?_⟩
  rcases of_or_pt z with ⟨b, rfl⟩ | ⟨i, rfl⟩ <;> rcases of_or_pt w with ⟨c, rfl⟩ | ⟨j, rfl⟩
  · obtain ⟨U, V, hU, hV, hb, hc, h⟩ := t2_separation fun h : b = c ↦ hzw (h ▸ rfl)
    exact ⟨_, _, isOpenEmbedding_of.isOpenMap _ hU, isOpenEmbedding_of.isOpenMap _ hV,
      mem_image_of_mem _ hb, mem_image_of_mem _ hc, (disjoint_image_iff of_injective).2 h⟩
  · exact key b j
  · obtain ⟨U, V, hU, hV, hb, hc, h⟩ := key c i
    exact ⟨V, U, hV, hU, hc, hb, h.symm⟩
  · have hij : i ≠ j := fun h ↦ hzw (h ▸ rfl)
    refine ⟨nbhd i ∅, nbhd j ∅, isOpen_nbhd hS i isCompact_empty, isOpen_nbhd hS j isCompact_empty,
      pt_mem_nbhd _ _, pt_mem_nbhd _ _, Set.disjoint_left.2 fun z hz hz' ↦ ?_⟩
    rcases of_or_pt z with ⟨b, rfl⟩ | ⟨k, rfl⟩
    · exact Set.disjoint_left.1 (hd hij) (of_mem_nbhd.1 hz).1 (of_mem_nbhd.1 hz').1
    · exact hij ((pt_mem_nbhd_iff.1 hz).symm.trans (pt_mem_nbhd_iff.1 hz'))

/-- A point of `B` is separated from every other point by a continuous function. -/
theorem exists_continuousMap (b : B) (z : Ends S) (hz : z ≠ of b) :
    ∃ f : C(Ends S, ℝ), f z ≠ f (of b) := by
  have : LocallyCompactSpace B := inferInstance
  let T : Set B := {c | z = of c}
  have hT : IsClosed T := by
    rcases of_or_pt z with ⟨c, rfl⟩ | ⟨i, rfl⟩
    · convert isClosed_singleton (x := c) using 1
      ext d
      simp [T, of_injective.eq_iff, eq_comm]
    · convert isClosed_empty using 1
      ext d
      simp [T, (of_ne_pt d i).symm]
  obtain ⟨f, hf1, hf0, hfc, -⟩ := exists_continuous_one_zero_of_isCompact (isCompact_singleton
    (x := b)) hT (Set.disjoint_singleton_left.2 hz)
  let g : Ends S → ℝ := Sum.elim f fun _ ↦ 0
  have hg : Continuous g := by
    refine continuous_def.2 fun U hU ↦ isOpen_iff.2 ⟨hU.preimage f.continuous, fun i hi ↦
      ⟨tsupport f, hfc, fun c hc ↦ ?_⟩⟩
    change f c ∈ U
    rw [image_eq_zero_of_notMem_tsupport hc.2]
    exact hi
  refine ⟨⟨g, hg⟩, ?_⟩
  have h1 : g (of b) = 1 := hf1 rfl
  have h0 : g z = 0 := by
    rcases of_or_pt z with ⟨c, rfl⟩ | ⟨i, rfl⟩
    exacts [hf0 (show c ∈ T from rfl), rfl]
  change g z ≠ g (of b)
  rw [h0, h1]
  exact zero_ne_one

theorem functionallyHausdorffSpace [Subsingleton I] : FunctionallyHausdorffSpace (Ends S) := by
  refine functionallyHausdorffSpace_iff_real.2 fun z w hzw ↦ ?_
  rcases of_or_pt z with ⟨b, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨f, hf⟩ := exists_continuousMap b w hzw.symm
    exact ⟨f, hf.symm⟩
  · rcases of_or_pt w with ⟨c, rfl⟩ | ⟨j, rfl⟩
    · exact exists_continuousMap c _ hzw
    · exact (hzw (Subsingleton.elim i j ▸ rfl)).elim

/-- The points `a` outside `⋃ i, S i` that are in the closure of each `S i`. -/
def edge (S : I → Set B) : Set B := {a | ∀ i, a ∉ S i ∧ a ∈ closure (S i)}

theorem not_isMeagre_univ [Nonempty B] : ¬IsMeagre (univ : Set (Ends S)) := fun h ↦ by
  have h := h.preimage_of_isOpenMap isOpenEmbedding_of.continuous isOpenEmbedding_of.isOpenMap
  rw [preimage_univ] at h
  exact not_isMeagre_of_isOpen isOpen_univ univ_nonempty h

omit [WeaklyLocallyCompactSpace B] in
theorem of_mem_closure {a : B} (ha : a ∈ edge S)
    {K : Set B} (hK : IsCompact K) (haK : a ∉ K) (i : I) {U : Set (Ends S)}
    (hU : nbhd i K ⊆ U) : of a ∈ closure U := by
  refine mem_closure_iff.2 fun V hV haV ↦ ?_
  obtain ⟨b, ⟨hbV, hbK⟩, hb⟩ := mem_closure_iff.1 (ha i).2 _
    ((hV.preimage isOpenEmbedding_of.continuous).inter hK.isClosed.isOpen_compl) ⟨haV, haK⟩
  exact ⟨of b, hbV, hU (of_mem_nbhd.2 ⟨hb, hbK⟩)⟩

omit [WeaklyLocallyCompactSpace B] in
theorem not_regularSpace [hI : Nonempty I] (hS : ∀ i, IsOpen (S i))
    (he : ∀ K, IsCompact K → ¬edge S ⊆ K) : ¬RegularSpace (Ends S) := by
  intro _
  obtain ⟨i⟩ := hI
  obtain ⟨F, hF, hFc, hFS⟩ := exists_mem_nhds_isClosed_subset
    ((isOpen_nbhd hS i isCompact_empty).mem_nhds (pt_mem_nbhd _ _))
  obtain ⟨K, hK, hKF⟩ := (mem_nhds_pt hS).1 hF
  obtain ⟨a, ha, haK⟩ := not_subset.1 (he K hK)
  have := hFS (hFc.closure_subset (of_mem_closure ha hK haK i hKF))
  exact (ha i).1 (of_mem_nbhd.1 this).1

omit [WeaklyLocallyCompactSpace B] in
theorem not_t25Space [Nontrivial I] (hS : ∀ i, IsOpen (S i))
    (he : ∀ K, IsCompact K → ¬edge S ⊆ K) : ¬T25Space (Ends S) := by
  intro _
  obtain ⟨i, j, hij⟩ := exists_pair_ne I
  obtain ⟨U, hU, V, hV, hd⟩ := exists_nhds_disjoint_closure
    (show (pt i : Ends S) ≠ pt j from fun h ↦ hij (Sum.inr_injective h))
  obtain ⟨K, hK, hKU⟩ := (mem_nhds_pt hS).1 hU
  obtain ⟨L, hL, hLV⟩ := (mem_nhds_pt hS).1 hV
  obtain ⟨a, ha, haK⟩ := not_subset.1 (he _ (hK.union hL))
  exact Set.disjoint_left.1 hd (of_mem_closure ha hK (fun h ↦ haK (.inl h)) i hKU)
    (of_mem_closure ha hL (fun h ↦ haK (.inr h)) j hLV)

omit [WeaklyLocallyCompactSpace B] in
/-- If the only set is dense, then the space is not semiregular. -/
theorem not_semiregularSpace [Unique I] (hS : ∀ i, IsOpen (S i)) (hdense : ∀ i, Dense (S i))
    (he : ∀ K, IsCompact K → ¬edge S ⊆ K) : ¬SemiregularSpace (Ends S) := by
  intro h
  let i : I := default
  obtain ⟨V, hV, hiV, hVS⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (pt_mem_nbhd i ∅) (isOpen_nbhd (S := S) hS i isCompact_empty)
  have hVo : IsOpen V := (show interior (closure V) = V from hV) ▸ isOpen_interior
  obtain ⟨K, hK, hKV⟩ := (mem_nhds_pt hS).1 (hVo.mem_nhds hiV)
  obtain ⟨a, ha, haK⟩ := not_subset.1 (he K hK)
  have h1 : of '' Kᶜ ⊆ closure V := by
    rintro _ ⟨b, hb, rfl⟩
    refine closure_mono hKV (mem_closure_iff.2 fun W hW hbW ↦ ?_)
    obtain ⟨c, ⟨hcW, hcK⟩, hc⟩ := (hdense i).inter_open_nonempty _
      ((hW.preimage isOpenEmbedding_of.continuous).inter hK.isClosed.isOpen_compl) ⟨b, hbW, hb⟩
    exact ⟨of c, hcW, of_mem_nbhd.2 ⟨hc, hcK⟩⟩
  have h2 : of a ∈ interior (closure V) :=
    mem_interior.2 ⟨_, h1, isOpenEmbedding_of.isOpenMap _ hK.isClosed.isOpen_compl,
      mem_image_of_mem _ haK⟩
  rw [show interior (closure V) = V from hV] at h2
  exact (ha i).1 (of_mem_nbhd.1 (hVS h2)).1

/-- If the open sets are regular open and pairwise disjoint, then the space is semiregular. -/
theorem semiregularSpace (hS : ∀ i, interior (closure (S i)) = S i)
    (hd : Pairwise (Function.onFun Disjoint S)) : SemiregularSpace (Ends S) := by
  have hSo (i) : IsOpen (S i) := hS i ▸ isOpen_interior
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun s hs ↦ hs ▸ isOpen_interior) fun z U hz hU ↦ ?_⟩
  have idem (s : Set (Ends S)) (hs : IsOpen s) :
      interior (closure (interior (closure s))) = interior (closure s) :=
    interior_closure_idem
  rcases of_or_pt z with ⟨b, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨K, ⟨hK, hKc⟩, hKU⟩ := (compact_basis_nhds b).mem_iff.1
      ((hU.preimage isOpenEmbedding_of.continuous).mem_nhds hz)
    have ho : IsOpen (of '' interior K : Set (Ends S)) :=
      isOpenEmbedding_of.isOpenMap _ isOpen_interior
    refine ⟨_, idem _ ho, interior_maximal subset_closure ho
      (mem_image_of_mem _ (mem_interior_iff_mem_nhds.2 hK)), interior_subset.trans ?_⟩
    exact (closure_minimal (image_mono interior_subset) (isClosed_of_compact hKc)).trans
      (image_subset_iff.2 hKU)
  · obtain ⟨K, hK, hKU⟩ := (mem_nhds_pt hSo).1 (hU.mem_nhds hz)
    obtain ⟨L, hL, hKL⟩ := exists_compact_superset hK
    have ho := isOpen_nbhd (S := S) hSo i hL
    refine ⟨_, idem _ ho, interior_maximal subset_closure ho (pt_mem_nbhd _ _), fun w hw ↦ hKU ?_⟩
    rcases of_or_pt w with ⟨b, rfl⟩ | ⟨j, rfl⟩
    · refine of_mem_nbhd.2 ⟨?_, fun hb ↦ ?_⟩
      · rw [← hS i]
        have : b ∈ interior (of ⁻¹' closure (nbhd i L : Set (Ends S))) :=
          mem_interior.2 ⟨_, preimage_mono interior_subset,
            isOpen_interior.preimage isOpenEmbedding_of.continuous, hw⟩
        refine interior_mono ?_ this
        rw [isOpenEmbedding_of.isOpenMap.preimage_closure_eq_closure_preimage
          isOpenEmbedding_of.continuous]
        exact closure_mono fun c hc ↦ (of_mem_nbhd.1 hc).1
      · obtain ⟨v, ⟨c, hc, rfl⟩, hv⟩ := mem_closure_iff.1 (interior_subset hw) _
          (isOpenEmbedding_of.isOpenMap _ isOpen_interior) (mem_image_of_mem of (hKL hb))
        exact (of_mem_nbhd.1 hv).2 (interior_subset hc)
    · refine pt_mem_nbhd_iff.2 ?_
      by_contra hij
      obtain ⟨v, hv, hv'⟩ := mem_closure_iff.1 (interior_subset hw) _
        (isOpen_nbhd hSo j isCompact_empty) (pt_mem_nbhd _ _)
      rcases of_or_pt v with ⟨b, rfl⟩ | ⟨k, rfl⟩
      · exact Set.disjoint_left.1 (hd hij) (of_mem_nbhd.1 hv).1 (of_mem_nbhd.1 hv').1
      · exact hij ((pt_mem_nbhd_iff.1 hv).symm.trans (pt_mem_nbhd_iff.1 hv'))

/-! ### Sequences -/

omit [WeaklyLocallyCompactSpace B] in
/-- The space is a Fréchet–Urysohn space if `B` is one and every subset of `S i` that is not
contained in a compact set contains a sequence that leaves every compact set. -/
theorem frechetUrysohnSpace [FrechetUrysohnSpace B] (hS : ∀ i, IsOpen (S i))
    (h : ∀ i, ∀ A ⊆ S i, (∀ K, IsCompact K → ¬A ⊆ K) →
      ∃ a : ℕ → B, (∀ n, a n ∈ A) ∧ ∀ K, IsCompact K → ∀ᶠ n in atTop, a n ∉ K) :
    FrechetUrysohnSpace (Ends S) := by
  refine ⟨fun A z hz ↦ ?_⟩
  by_cases hzA : z ∈ A
  · exact subset_seqClosure hzA
  rcases of_or_pt z with ⟨b, rfl⟩ | ⟨i, rfl⟩
  · have hb : b ∈ closure (of ⁻¹' A) := by
      rwa [← isOpenEmbedding_of.isOpenMap.preimage_closure_eq_closure_preimage
          isOpenEmbedding_of.continuous]
    obtain ⟨a, ha, hab⟩ := mem_closure_iff_seq_limit.1 hb
    exact ⟨_, ha, (isOpenEmbedding_of.continuous.tendsto b).comp hab⟩
  · obtain ⟨a, ha, hK⟩ := h i (S i ∩ of ⁻¹' A) inter_subset_left fun K hK hA ↦ by
      obtain ⟨w, hw, hwA⟩ := mem_closure_iff.1 hz _ (isOpen_nbhd hS i hK) (pt_mem_nbhd _ _)
      rcases of_or_pt w with ⟨b, rfl⟩ | ⟨j, rfl⟩
      · exact (of_mem_nbhd.1 hw).2 (hA ⟨(of_mem_nbhd.1 hw).1, hwA⟩)
      · exact hzA (pt_mem_nbhd_iff.1 hw ▸ hwA)
    exact ⟨_, fun n ↦ (ha n).2, tendsto_pt hS (.of_forall fun n ↦ (ha n).1) hK⟩

omit [WeaklyLocallyCompactSpace B] in
/-- The space is sequentially compact if each sequence in `B` has a subsequence that converges or
that stays in some `S i` and leaves every compact set. -/
theorem seqCompactSpace [Finite I] (hS : ∀ i, IsOpen (S i))
    (h : ∀ a : ℕ → B, ∃ φ : ℕ → ℕ, StrictMono φ ∧ ((∃ b, Tendsto (a ∘ φ) atTop (𝓝 b)) ∨
      ∃ i, (∀ᶠ n in atTop, a (φ n) ∈ S i) ∧ ∀ K, IsCompact K → ∀ᶠ n in atTop, a (φ n) ∉ K)) :
    SeqCompactSpace (Ends S) := by
  refine ⟨fun z _ ↦ ?_⟩
  by_cases hz : ∃ᶠ n in atTop, ∃ b, z n = of b
  · obtain ⟨φ, hφ, hb⟩ := extraction_of_frequently_atTop hz
    choose a ha using hb
    obtain ⟨ψ, hψ, ⟨b, hb⟩ | ⟨i, hi, hK⟩⟩ := h a
    · refine ⟨of b, mem_univ _, φ ∘ ψ, hφ.comp hψ, ?_⟩
      refine ((isOpenEmbedding_of.continuous.tendsto b).comp hb).congr fun n ↦ (ha _).symm
    · exact ⟨pt i, mem_univ _, φ ∘ ψ, hφ.comp hψ,
        (tendsto_pt hS hi hK).congr fun n ↦ (ha _).symm⟩
  · have hi : ∀ᶠ n in atTop, ∃ i, z n = pt i := by
      filter_upwards [not_frequently.1 hz] with n hn
      exact (of_or_pt (z n)).resolve_left hn
    obtain ⟨N, hN⟩ := eventually_atTop.1 hi
    choose j hj using fun n ↦ hN (N + n) (Nat.le_add_right _ _)
    obtain ⟨i, hi⟩ := Finite.exists_infinite_fiber j
    obtain ⟨φ, hφ, h⟩ := extraction_of_frequently_atTop
      (Nat.frequently_atTop_iff_infinite.2 (infinite_coe_iff.1 hi))
    refine ⟨pt i, mem_univ _, fun n ↦ N + φ n, fun m n h ↦ Nat.add_lt_add_left (hφ h) N, ?_⟩
    refine tendsto_const_nhds.congr fun n ↦ ?_
    change pt i = z (N + φ n)
    rw [hj, show j (φ n) = i from h n]

/-! ### Paths -/

omit [WeaklyLocallyCompactSpace B] in
/-- A point is joined to a point at infinity by a ray that leaves every compact set. -/
theorem joinedIn_of_ray (hS : ∀ i, IsOpen (S i)) {i : I} {U : Set (Ends S)} (hi : pt i ∈ U)
    (c : ℝ → B) (hc : ContinuousOn c (Ici 1)) (hcS : ∀ t, 1 ≤ t → c t ∈ S i)
    (hcU : ∀ t, 1 ≤ t → of (c t) ∈ U) (hK : ∀ K, IsCompact K → ∀ᶠ t in atTop, c t ∉ K) :
    JoinedIn U (of (c 1)) (pt i) := by
  classical
  let f : unitInterval → Ends S := fun t ↦ if (t : ℝ) = 1 then pt i else of (c (1 - t)⁻¹)
  have h1 (t : unitInterval) (ht : (t : ℝ) ≠ 1) : 0 < 1 - (t : ℝ) :=
    sub_pos.2 (lt_of_le_of_ne t.property.2 ht)
  have h2 (t : unitInterval) (ht : (t : ℝ) ≠ 1) : 1 ≤ (1 - (t : ℝ))⁻¹ :=
    (one_le_inv₀ (h1 t ht)).2 (by linarith [t.property.1])
  have hf : Continuous f := by
    refine continuous_iff_continuousAt.2 fun t ↦ ?_
    by_cases ht : (t : ℝ) = 1
    · have hft : f t = pt i := ite_eq_left ht
      rw [ContinuousAt, hft]
      intro V hV
      have h3 : Tendsto (fun s : unitInterval ↦ (1 - (s : ℝ))⁻¹) (𝓝[≠] t) atTop := by
        refine tendsto_inv_nhdsGT_zero.comp (tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩)
        · have : Continuous fun s : unitInterval ↦ 1 - (s : ℝ) := by fun_prop
          have h := this.tendsto t
          rw [ht, sub_self] at h
          exact h.mono_left nhdsWithin_le_nhds
        · filter_upwards [self_mem_nhdsWithin] with s hs
          exact h1 s fun h ↦ hs (Subtype.ext (h.trans ht.symm))
      have h4 : Tendsto (fun t ↦ (of (c t) : Ends S)) atTop (𝓝 (pt i)) :=
        tendsto_pt hS ((eventually_ge_atTop 1).mono hcS) hK
      have h5 := (h4.comp h3) hV
      rw [mem_map, mem_nhdsWithin_iff_eventually] at h5
      have h7 (s : unitInterval) (hs : s ∈ ({t}ᶜ : Set unitInterval) →
          s ∈ ((fun t ↦ (of (c t) : Ends S)) ∘ fun s : unitInterval ↦ (1 - (s : ℝ))⁻¹) ⁻¹' V) :
          f s ∈ V := by
        by_cases hst : (s : ℝ) = 1
        · rw [show f s = pt i from ite_eq_left hst]
          exact mem_of_mem_nhds hV
        · rw [show f s = _ from ite_eq_right hst]
          exact hs fun h ↦ hst (congrArg Subtype.val h |>.trans ht)
      have h6 : ∀ᶠ s in 𝓝 t, f s ∈ V := by
        filter_upwards [h5] with s hs
        exact h7 s hs
      exact h6
    · have hev : f =ᶠ[𝓝 t] fun s ↦ of (c (1 - (s : ℝ))⁻¹) := by
        filter_upwards [(isOpen_ne.preimage continuous_subtypeVal).mem_nhds ht] with s hs
        exact ite_eq_right hs
      refine ContinuousAt.congr ?_ hev.symm
      refine isOpenEmbedding_of.continuous.continuousAt.comp ?_
      have hs : ContinuousAt (fun s : unitInterval ↦ (1 - (s : ℝ))⁻¹) t :=
        ContinuousAt.inv₀ (by fun_prop) (h1 t ht).ne'
      have hw := hc (1 - (t : ℝ))⁻¹ (h2 t ht)
      refine Tendsto.comp hw (tendsto_nhdsWithin_iff.2 ⟨hs, ?_⟩)
      filter_upwards [(isOpen_ne.preimage continuous_subtypeVal).mem_nhds ht] with s hs
      exact h2 s hs
  refine ⟨⟨⟨f, hf⟩, ?_, ?_⟩, fun t ↦ ?_⟩
  · simp [f]
  · simp [f]
  · change f t ∈ U
    by_cases ht : (t : ℝ) = 1
    · rwa [show f t = pt i from ite_eq_left ht]
    · rw [show f t = _ from ite_eq_right ht]
      exact hcU _ (h2 t ht)

omit [T2Space B] [WeaklyLocallyCompactSpace B] in
theorem pathConnectedSpace [PathConnectedSpace B] (h : ∀ i, ∃ b, Joined (of b) (pt i : Ends S)) :
    PathConnectedSpace (Ends S) := by
  have hb (b c : B) : Joined (of b : Ends S) (of c) :=
    (PathConnectedSpace.joined b c).map isOpenEmbedding_of.continuous
  obtain ⟨b₀⟩ := (inferInstance : Nonempty B)
  have hz (z : Ends S) : Joined (of b₀) z := by
    rcases of_or_pt z with ⟨b, rfl⟩ | ⟨i, rfl⟩
    · exact hb _ _
    · obtain ⟨b, h⟩ := h i
      exact (hb _ _).trans h
  exact ⟨⟨of b₀⟩, fun z w ↦ (hz z).symm.trans (hz w)⟩

omit [WeaklyLocallyCompactSpace B] in
theorem locallyPathConnectedSpace [LocallyPathConnectedSpace B] (hS : ∀ i, IsOpen (S i))
    (h : ∀ i, ∀ K, IsCompact K → ∃ L, IsCompact L ∧ K ⊆ L ∧
      ∀ b ∈ S i \ L, JoinedIn (nbhd i L) (of b : Ends S) (pt i)) :
    LocallyPathConnectedSpace (Ends S) := by
  refine ⟨fun z ↦ hasBasis_self.2 fun U hU ↦ ?_⟩
  rcases of_or_pt z with ⟨b, rfl⟩ | ⟨i, rfl⟩
  · obtain ⟨V, ⟨hV, hVp⟩, hVU⟩ :=
      (LocallyPathConnectedSpace.path_connected_basis b).mem_iff.1
        (isOpenEmbedding_of.continuous.continuousAt hU)
    exact ⟨of '' V, isOpenEmbedding_of.image_mem_nhds.2 hV,
      hVp.image isOpenEmbedding_of.continuous, image_subset_iff.2 hVU⟩
  · obtain ⟨K, hK, hKU⟩ := (mem_nhds_pt hS).1 hU
    obtain ⟨L, hL, hKL, hp⟩ := h i K hK
    refine ⟨nbhd i L, (isOpen_nbhd hS i hL).mem_nhds (pt_mem_nbhd _ _),
      ⟨pt i, pt_mem_nbhd _ _, fun {w} hw ↦ ?_⟩, Subset.trans ?_ hKU⟩
    · rcases of_or_pt w with ⟨b, rfl⟩ | ⟨j, rfl⟩
      · exact (hp b (of_mem_nbhd.1 hw)).symm
      · rw [pt_mem_nbhd_iff.1 hw]
        exact .refl (pt_mem_nbhd _ _)
    · exact insert_subset_insert (image_mono (sdiff_subset_sdiff_right hKL))

end Ends

end TopologyByExample
