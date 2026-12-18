/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.BernsteinConnectedSet
public import TopologyByExample.Spaces.ParacompactCantorChains
public import TopologyByExample.Spaces.BingPart02
public import TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected
public import TopologyByExample.Theorems.SwingleMillerMainClosures
import Mathlib.Tactic.TypeStar

/-!
# Main-property closures for Bing, Paracompact Cantor Chain, and T₁ Biconnected spaces

This file proves 85 minimal asserted main-property theorems closing 240 of the 247 unknown
main-property cells across the 13 base spaces in `TopologyByExample.Spaces.BingPart02`,
`TopologyByExample.Spaces.ParacompactCantorChains`, and
`TopologyByExample.Spaces.T1NonLocallyConnectedBiconnected`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Theorems.T1BiconnectedBingMainClosures

/-! ### Shared helpers -/

/-- Every subset of a `T₁` space is saturated. -/
private theorem isSaturated_of_t1Space {X : Type*} [TopologicalSpace X] [T1Space X]
    (S : Set X) : IsSaturated S := by
  apply Subset.antisymm _ (subset_saturation S)
  intro y hy
  obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp hy
  have heq : x = y := by
    by_contra hne
    have hmem := (specLE_iff_forall_isOpen.mp hxy) ({y}ᶜ) isClosed_singleton.isOpen_compl hne
    exact hmem rfl
  rwa [← heq]

/-- A space containing a nonempty open Baire subspace is of second category. -/
private theorem not_isMeagre_univ_of_open_baire {X U : Type*} [TopologicalSpace X]
    [TopologicalSpace U] [Nonempty U] [BaireSpace U] {f : U → X} (hf : IsOpenEmbedding f) :
    ¬IsMeagre (univ : Set X) := by
  intro hm
  obtain ⟨S, hSnd, hSc, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hm
  have hmU : IsMeagre (univ : Set U) := by
    rw [isMeagre_iff_countable_union_isNowhereDense]
    refine ⟨(fun s ↦ f ⁻¹' s) '' S, ?_, hSc.image _, fun u _ ↦ ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      rw [IsNowhereDense, interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
      intro V hVo hVne
      have hW : IsOpen (f '' V) := hf.isOpenMap V hVo
      have hWne : (f '' V).Nonempty := hVne.image f
      have hd : Dense (closure s)ᶜ :=
        interior_eq_empty_iff_dense_compl.mp (hSnd s hs)
      obtain ⟨y, hyW, hyc⟩ := dense_iff_inter_open.mp hd (f '' V) hW hWne
      obtain ⟨u, huV, rfl⟩ := hyW
      refine ⟨u, huV, fun hucl ↦ hyc ?_⟩
      exact hf.continuous.closure_preimage_subset s hucl
    · obtain ⟨s, hs, hfu⟩ := mem_sUnion.mp (hScov (mem_univ (f u)))
      exact mem_sUnion.mpr ⟨f ⁻¹' s, mem_image_of_mem _ hs, hfu⟩
  exact not_isMeagre_univ_of_baireSpace hmU

/-- A space whose underlying set is a countable union of nowhere dense sets is meagre. -/
private theorem isMeagre_univ_of_countable_nowhereDense {X : Type*} [TopologicalSpace X]
    {S : Set (Set X)} (hSc : S.Countable) (hSnd : ∀ s ∈ S, IsNowhereDense s)
    (hScov : (Set.univ : Set X) ⊆ ⋃₀ S) : IsMeagre (Set.univ : Set X) :=
  isMeagre_iff_countable_union_isNowhereDense.mpr ⟨S, hSnd, hSc, hScov⟩

/-- `¬CoherentSpace` reflects along closed embeddings into `T₁` spaces. -/
private theorem not_coherentSpace_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] [T1Space Y] {f : X → Y} (hf : IsClosedEmbedding f)
    (h : ¬CoherentSpace X) : ¬CoherentSpace Y := by
  intro hY
  let _ : T1Space X := hf.isEmbedding.t1Space
  apply h
  refine ⟨fun K₁ K₂ hK₁ _ hK₂ _ ↦ ?_⟩
  have h1 : IsCompact (f '' K₁) := hK₁.image hf.continuous
  have h2 : IsCompact (f '' K₂) := hK₂.image hf.continuous
  have hinter : IsCompact (f '' K₁ ∩ f '' K₂) :=
    hY.isCompact_inter _ _ h1 (isSaturated_of_t1Space _) h2 (isSaturated_of_t1Space _)
  rw [← Set.image_inter hf.injective] at hinter
  exact hf.isInducing.isCompact_iff.mpr hinter

/-- `TwoLimitSequence` is not coherent. -/
private theorem twoLimitSequence_not_coherentSpace : ¬CoherentSpace TwoLimitSequence := by
  classical
  intro h
  let K₁ : Set TwoLimitSequence := insert (TwoLimitSequence.lim false) (range TwoLimitSequence.nat)
  let K₂ : Set TwoLimitSequence := insert (TwoLimitSequence.lim true) (range TwoLimitSequence.nat)
  have hK : ∀ b : Bool, IsCompact (insert (TwoLimitSequence.lim b) (range TwoLimitSequence.nat)) :=
    fun b ↦ isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ by
      classical
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (mem_insert _ _))
      obtain ⟨N, _, hN⟩ := (TwoLimitSequence.hasBasis_nhds_lim b).mem_iff.mp
        ((hUo i₀).mem_nhds hi₀)
      have hfin : (TwoLimitSequence.nat '' (Finset.range N : Set ℕ)).Finite :=
        (Finset.finite_toSet _).image _
      obtain ⟨t, ht⟩ := hfin.isCompact.elim_finite_subcover U hUo
        (by rintro x ⟨n, _, rfl⟩; exact hUcov (Or.inr ⟨n, rfl⟩))
      refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
      rcases hx with rfl | ⟨n, rfl⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hn : n < N
        · obtain ⟨i, hit, hxi⟩ := mem_iUnion₂.mp (ht ⟨n, Finset.mem_range.mpr hn, rfl⟩)
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hxi⟩
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _,
            hN (TwoLimitSequence.nat_mem_limNhd.mpr (Nat.le_of_not_lt hn))⟩
  have hinter : IsCompact (K₁ ∩ K₂) :=
    h.isCompact_inter K₁ K₂ (hK false) (isSaturated_of_t1Space K₁)
      (hK true) (isSaturated_of_t1Space K₂)
  have heq : K₁ ∩ K₂ = range TwoLimitSequence.nat := by
    ext x
    cases x with
    | nat n => simp only [mem_inter_iff, mem_insert_iff, TwoLimitSequence.nat_ne_lim, mem_range,
        TwoLimitSequence.nat.injEq, exists_eq, or_true, and_self, K₁, K₂]
    | lim b => cases b <;> simp [K₁, K₂]
  rw [heq] at hinter
  let U : ℕ → Set TwoLimitSequence := fun n ↦ {TwoLimitSequence.nat n}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ by
    rw [isOpen_iff_mem_nhds]
    intro x hx
    rw [mem_singleton_iff.mp hx, TwoLimitSequence.nhds_nat]
    exact mem_pure.mpr rfl
  obtain ⟨t, ht⟩ := hinter.elim_finite_subcover U hUo
    (by rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, rfl⟩)
  let M := t.sup id + 1
  obtain ⟨i, hit, hiM⟩ := mem_iUnion₂.mp (ht ⟨M, rfl⟩)
  have hle : i ≤ t.sup id := Finset.le_sup (f := id) hit
  have hMi : M = i := TwoLimitSequence.nat.inj (mem_singleton_iff.mp hiM)
  omega

/-- An uncountable pairwise disjoint family of nonempty open sets refutes the countable chain
condition. -/
private theorem not_ccc_of_uncountable_open_disjoint {X ι : Type*} [TopologicalSpace X]
    [Uncountable ι] (U : ι → Set X) (hUo : ∀ i, IsOpen (U i)) (hUne : ∀ i, (U i).Nonempty)
    (hdisj : Pairwise (Function.onFun Disjoint U)) :
    ¬(∀ S : Set (Set X), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable) := by
  intro hccc
  have hinj : Function.Injective U := by
    intro i j hij
    by_contra hne
    obtain ⟨x, hx⟩ := hUne i
    exact disjoint_left.mp (hdisj hne) hx (hij ▸ hx)
  have hc : (range U).Countable := hccc (range U)
    (by rintro _ ⟨i, rfl⟩; exact ⟨hUo i, hUne i⟩)
    (by
      rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩ hne
      exact hdisj (fun hij ↦ hne (congrArg U hij)))
  have huniv : (univ : Set ι).Countable := by
    simpa only [preimage_range] using hc.preimage hinj
  exact not_countable_univ huniv

private theorem not_metacompactSpace_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) (h : ¬MetacompactSpace X) :
    ¬MetacompactSpace Y := fun hY ↦ by
  let _ : MetacompactSpace Y := hY
  exact h hf.metacompactSpace

private theorem not_fullyT4Space_of_isClosedEmbedding {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] {f : X → Y} (hf : IsClosedEmbedding f) (h : ¬FullyT4Space X) :
    ¬FullyT4Space Y := fun hY ↦ by
  let _ : FullyT4Space Y := hY
  exact h (fullyT4Space_of_isClosedEmbedding hf)

private theorem not_card_le_two_to_c_of_injective {X Y : Type} {f : X → Y}
    (hf : Function.Injective f) (h : ¬(#X ≤ 2 ^ 𝔠)) : ¬(#Y ≤ 2 ^ 𝔠) := fun hY ↦
  h ((Cardinal.mk_le_of_injective hf).trans hY)

/-- Every subset of `ℕ` in `hyperfilter ℕ` is infinite. -/
private theorem infinite_of_mem_hyperfilter {A : Set ℕ} (hA : A ∈ (hyperfilter ℕ : Filter ℕ)) :
    A.Infinite := fun hfin ↦
  (hyperfilter ℕ).compl_notMem_iff.mpr hA (hyperfilter_le_cofinite hfin.compl_mem_cofinite)

/-- Every infinite subset of `ℕ` contains an infinite subset not in `hyperfilter ℕ`. -/
private theorem exists_infinite_subset_notMem_hyperfilter {A : Set ℕ} (hAinf : A.Infinite) :
    ∃ B ⊆ A, B.Infinite ∧ B ∉ (hyperfilter ℕ : Filter ℕ) := by
  let f : ℕ ↪ A := hAinf.natEmbedding
  let B₁ : Set ℕ := {n | ∃ k : ℕ, (f (2 * k) : ℕ) = n}
  let B₂ : Set ℕ := {n | ∃ k : ℕ, (f (2 * k + 1) : ℕ) = n}
  have hB₁_sub : B₁ ⊆ A := by rintro _ ⟨k, rfl⟩; exact (f (2 * k)).property
  have hB₂_sub : B₂ ⊆ A := by rintro _ ⟨k, rfl⟩; exact (f (2 * k + 1)).property
  have hB₁_inf : B₁.Infinite :=
    Set.infinite_of_injective_forall_mem
      (fun a b h ↦ by have := f.injective (Subtype.ext h); omega)
      (fun k ↦ ⟨k, rfl⟩)
  have hB₂_inf : B₂.Infinite :=
    Set.infinite_of_injective_forall_mem
      (fun a b h ↦ by have := f.injective (Subtype.ext h); omega)
      (fun k ↦ ⟨k, rfl⟩)
  have hdisj : Disjoint B₁ B₂ := by
    rw [Set.disjoint_left]
    rintro _ ⟨k₁, rfl⟩ ⟨k₂, h⟩
    have := f.injective (Subtype.ext h.symm)
    omega
  by_cases h1 : B₁ ∈ (hyperfilter ℕ : Filter ℕ)
  · refine ⟨B₂, hB₂_sub, hB₂_inf, fun h2 ↦ ?_⟩
    obtain ⟨n, hn1, hn2⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem h1 h2)
    exact disjoint_left.mp hdisj hn1 hn2
  · exact ⟨B₁, hB₁_sub, hB₁_inf, h1⟩

/-- If a sequence in `ℕ` takes infinitely many values, there exists `A ∈ hyperfilter ℕ` missing
infinitely many terms of the sequence. -/
private theorem exists_mem_hyperfilter_frequently_notMem {a : ℕ → ℕ}
    (hinf : (range a).Infinite) :
    ∃ A ∈ (hyperfilter ℕ : Filter ℕ), ∀ N : ℕ, ∃ n ≥ N, a n ∉ A := by
  obtain ⟨B, hBsub, hBinf, hBnot⟩ := exists_infinite_subset_notMem_hyperfilter hinf
  refine ⟨Bᶜ, (hyperfilter ℕ).compl_mem_iff_notMem.mpr hBnot, fun N ↦ ?_⟩
  have hfin : (a '' (Finset.range N : Set ℕ)).Finite := (Finset.finite_toSet _).image a
  obtain ⟨m, hmB, hmnot⟩ := (hBinf.sdiff hfin).nonempty
  obtain ⟨n, rfl⟩ := hBsub hmB
  have hge : N ≤ n := by
    by_contra hlt
    exact hmnot ⟨n, Finset.mem_range.mpr (Nat.lt_of_not_ge hlt), rfl⟩
  exact ⟨n, hge, fun h ↦ h hmB⟩

/-- Every nonempty open set in `ℕ → Bool` contains a clopen cylinder neighbourhood of any of its
points. -/
private theorem cantor_exists_clopen_nhds {W : Set (ℕ → Bool)} (hWo : IsOpen W)
    {c : ℕ → Bool} (hcW : c ∈ W) :
    ∃ K : Set (ℕ → Bool), IsClopen K ∧ c ∈ K ∧ K ⊆ W := by
  obtain ⟨I, U, hUo, hsub⟩ := isOpen_pi_iff.mp hWo c hcW
  let K : Set (ℕ → Bool) := ⋂ i ∈ I, {c' : ℕ → Bool | c' i = c i}
  have hKclop : IsClopen K := by
    refine ⟨isClosed_biInter fun i _ ↦ ?_, isOpen_biInter_finset fun i _ ↦ ?_⟩
    · exact (isClosed_discrete ({c i} : Set Bool)).preimage
        (continuous_apply (A := fun _ : ℕ ↦ Bool) i)
    · exact (isOpen_discrete ({c i} : Set Bool)).preimage
        (continuous_apply (A := fun _ : ℕ ↦ Bool) i)
  refine ⟨K, hKclop, mem_iInter₂.mpr fun _ _ ↦ rfl, fun c' hc' ↦ hsub fun i hi ↦ ?_⟩
  have hci : c' i = c i := mem_iInter₂.mp hc' i hi
  rw [hci]
  exact (hUo i hi).2

/-- A dense sequence in `ℕ → Bool` (eventually-false sequences). -/
private theorem cantor_separableSpace : SeparableSpace (ℕ → Bool) := inferInstance

/-- `ℕ → Bool` has a sequence of pairwise distinct points converging to `fun _ ↦ false`. -/
private theorem cantor_exists_distinct_tendsto :
    ∃ (c₀ : ℕ → Bool) (u : ℕ → (ℕ → Bool)),
      (∀ n, u n ≠ c₀) ∧ Tendsto u atTop (𝓝 c₀) := by
  let c₀ : ℕ → Bool := fun _ ↦ false
  let u : ℕ → (ℕ → Bool) := fun n k ↦ if k = n then true else false
  refine ⟨c₀, u, fun n h ↦ ?_, ?_⟩
  · have := congrFun h n
    simp only [Bool.ite_false_right, Bool.and_true, decide_true, Bool.true_eq_false, u, c₀] at this
  · rw [tendsto_pi_nhds]
    intro k
    refine tendsto_atTop_of_eventually_const (i₀ := k + 1) fun n hn ↦ ?_
    have hkn : k ≠ n := by omega
    simp only [Bool.ite_false_right, Bool.and_true, hkn, decide_false, u, c₀]

/-- `ℕ → Bool` is uncountable. -/
private theorem uncountable_cantor : Uncountable (ℕ → Bool) := by
  rw [← Cardinal.aleph0_lt_mk_iff]
  have hmk : #(ℕ → Bool) = 𝔠 := by
    simp only [mk_pi, mk_fintype, Fintype.card_bool, Nat.cast_ofNat, prod_const, lift_eq_id, id_eq,
        mk_eq_aleph0, two_power_aleph0]
  rw [hmk]
  exact Cardinal.aleph0_lt_continuum

/-- `ℕ → Bool` minus a point is not compact. -/
private theorem cantor_not_isCompact_compl_singleton (c₀ : ℕ → Bool) :
    ¬IsCompact ({c₀}ᶜ : Set (ℕ → Bool)) := by
  intro hc
  have hcl : IsClosed ({c₀}ᶜ : Set (ℕ → Bool)) := hc.isClosed
  have hopen : IsOpen ({c₀} : Set (ℕ → Bool)) := by
    simpa only [compl_compl] using hcl.isOpen_compl
  obtain ⟨I, U, hUo, hsub⟩ := isOpen_pi_iff.mp hopen c₀ rfl
  let N := I.sup id + 1
  have hN : N ∉ I := fun h ↦ by have h1 := Finset.le_sup (f := id) h; dsimp at h1; omega
  let c₁ : ℕ → Bool := Function.update c₀ N (!c₀ N)
  have hc₁ : c₁ ∈ ({c₀} : Set (ℕ → Bool)) := hsub fun i hi ↦ by
    have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
    simpa only [ne_eq, hiN, not_false_eq_true, Function.update_of_ne, c₁] using (hUo i hi).2
  have := congrFun (mem_singleton_iff.mp hc₁) N
  simp only [Function.update_self, Bool.not_eq_eq_eq_not, Bool.eq_not_self, c₁] at this

/-! ### 1. `BingExampleG` and `BingExampleG.Michael` -/

namespace BingExampleG

/-- `BingExampleG.Space` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace BingExampleG.Space := by
  classical
  intro hsd
  let u : ℕ → BingExampleG.Space := fun n ↦
    ⟨symmDiff (BingExampleG.point 0).support {({(n : ℝ)} : BingExampleG.Coord)}⟩
  have hne : ∀ n, u n ≠ BingExampleG.point 0 := fun n heq ↦ by
    have hmem : ({(n : ℝ)} : BingExampleG.Coord) ∈ (u n).support ↔
        ({(n : ℝ)} : BingExampleG.Coord) ∈ (BingExampleG.point 0).support :=
      iff_of_eq (congrArg (fun x : BingExampleG.Space ↦
        ({(n : ℝ)} : BingExampleG.Coord) ∈ x.support) heq)
    simp only [u, Set.mem_symmDiff, mem_singleton_iff] at hmem
    by_cases h0 : ({(n : ℝ)} : BingExampleG.Coord) ∈ (BingExampleG.point 0).support <;> tauto
  have htend : Tendsto u atTop (𝓝 (BingExampleG.point 0)) := by
    rw [(BingExampleG.nhds_point 0).tendsto_right_iff]
    intro f _
    let N : ℕ := (f.biUnion fun q ↦
      if h : ∃ n : ℕ, q = ({(n : ℝ)} : BingExampleG.Coord) then {h.choose} else ∅).sup id + 1
    filter_upwards [eventually_ge_atTop N] with n hn
    intro q hqf
    have hqne : q ≠ ({(n : ℝ)} : BingExampleG.Coord) := by
      intro hq
      have hex : ∃ m : ℕ, q = ({(m : ℝ)} : BingExampleG.Coord) := ⟨n, hq⟩
      have hch : hex.choose = n := by
        have hspec := hex.choose_spec
        have h1 : ({(n : ℝ)} : Set ℝ) = {(hex.choose : ℝ)} := hq.symm.trans hspec
        exact (Nat.cast_injective (singleton_injective h1)).symm
      have hmem : n ∈ f.biUnion fun q ↦
          if h : ∃ m : ℕ, q = ({(m : ℝ)} : BingExampleG.Coord) then {h.choose} else ∅ := by
        rw [Finset.mem_biUnion]
        refine ⟨q, hqf, ?_⟩
        rw [dite_eq_left hex, Finset.mem_singleton, hch]
      have hle : n ≤ (f.biUnion fun q ↦
          if h : ∃ m : ℕ, q = ({(m : ℝ)} : BingExampleG.Coord) then {h.choose} else ∅).sup id :=
        Finset.le_sup (f := id) hmem
      omega
    simp only [mem_symmDiff, mem_singleton_iff, hqne, not_false_eq_true, and_true, false_and,
        or_false, u]
  obtain ⟨N, hN⟩ := eventually_atTop.mp
    (hsd.eventually_eq_of_tendsto u (BingExampleG.point 0) htend)
  exact hne N (hN N le_rfl)

/-- `BingExampleG.Space` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace BingExampleG.Space := by
  intro hct
  let A : Set BingExampleG.Space := {x | x.support.Finite}
  have hcl : BingExampleG.point 0 ∈ closure A := by
    rw [mem_closure_iff_nhds_basis (BingExampleG.nhds_point 0)]
    intro f _
    let y : BingExampleG.Space := ⟨{q ∈ (f : Set BingExampleG.Coord) | (0 : ℝ) ∈ q}⟩
    refine ⟨y, f.finite_toSet.subset (fun _ h ↦ h.1), ?_⟩
    intro q hqf
    simp only [SetLike.mem_coe, mem_ofPred_eq, hqf, true_and, BingExampleG.point, y]
  obtain ⟨C, hCA, hCc, hclC⟩ := hct.out A (BingExampleG.point 0) hcl
  have hU_cnt : (⋃ x ∈ C, x.support).Countable := hCc.biUnion fun x hx ↦ (hCA hx).countable
  have hex : ∃ q : BingExampleG.Coord, q ∈ (BingExampleG.point 0).support ∧
      q ∉ ⋃ x ∈ C, x.support := by
    by_contra hall
    push Not at hall
    exact BingExampleG.not_countable_support_point 0 (hU_cnt.mono hall)
  obtain ⟨q, hq0, hqnot⟩ := hex
  obtain ⟨y, hyC, hycyl⟩ :=
    (mem_closure_iff_nhds_basis (BingExampleG.nhds_point 0)).mp hclC {q} trivial
  have hqy : q ∈ y.support := (hycyl q (Finset.mem_singleton_self q)).mpr hq0
  exact hqnot (mem_biUnion hyC hqy)

/-- `BingExampleG.Michael` is anticompact. -/
theorem michael_anticompactSpace : AnticompactSpace BingExampleG.Michael := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hKinf
  change K.Infinite at hKinf
  have hprin_fin : (K ∩ range BingExampleG.mPoint).Finite := by
    by_contra hpinf
    change (K ∩ range BingExampleG.mPoint).Infinite at hpinf
    have hcl_prin : IsClosed (range BingExampleG.mPoint) := by
      have heq : range BingExampleG.mPoint = Subtype.val ⁻¹' range BingExampleG.point := by
        ext ⟨x, hx⟩
        constructor
        · rintro ⟨r, hr⟩; exact ⟨r, congrArg Subtype.val hr⟩
        · rintro ⟨r, hr⟩; exact ⟨r, Subtype.ext hr⟩
      rw [heq]
      exact BingExampleG.isClosed_principals.preimage continuous_subtypeVal
    have hKp : IsCompact (K ∩ range BingExampleG.mPoint) := hK.inter_right hcl_prin
    let U : ℝ → Set BingExampleG.Michael := fun r ↦ Subtype.val ⁻¹' BingExampleG.yes {r}
    have hUo : ∀ r, IsOpen (U r) := fun r ↦
      (BingExampleG.isClopen_yes {r}).isOpen.preimage continuous_subtypeVal
    have hcov : K ∩ range BingExampleG.mPoint ⊆ ⋃ r : ℝ, U r := by
      rintro _ ⟨_, r, rfl⟩
      exact mem_iUnion.mpr
        ⟨r, by simp [U, BingExampleG.yes, BingExampleG.mPoint, BingExampleG.point]⟩
    obtain ⟨t, ht⟩ := hKp.elim_finite_subcover U hUo hcov
    have hsub : K ∩ range BingExampleG.mPoint ⊆ BingExampleG.mPoint '' (t : Set ℝ) := by
      rintro x ⟨hxK, r, rfl⟩
      obtain ⟨s, hst, hsx⟩ := mem_iUnion₂.mp (ht ⟨hxK, r, rfl⟩)
      have hrs : r = s := by
        simpa [U, BingExampleG.yes, BingExampleG.mPoint, BingExampleG.point] using hsx
      exact ⟨s, hst, hrs ▸ rfl⟩
    exact hpinf ((t.finite_toSet.image _).subset hsub)
  have hnon_inf : (K \ range BingExampleG.mPoint).Infinite := by
    have heq : K \ range BingExampleG.mPoint = K \ (K ∩ range BingExampleG.mPoint) := by
      ext x; simp only [Set.mem_sdiff, mem_inter_iff]; tauto
    rw [heq]
    exact hKinf.sdiff hprin_fin
  let f : ℕ ↪ ↥(K \ range BingExampleG.mPoint) := hnon_inf.natEmbedding
  let D : Set BingExampleG.Michael := range (fun n : ℕ ↦ (f n : BingExampleG.Michael))
  have hDsub : D ⊆ K := by rintro _ ⟨n, rfl⟩; exact (f n).property.1
  have hDfin_supp : ∀ n : ℕ, (f n : BingExampleG.Michael).val.support.Finite := fun n ↦ by
    rcases (f n : BingExampleG.Michael).property with hpr | hfin
    · exfalso
      obtain ⟨r, hr⟩ := hpr
      exact (f n).property.2 ⟨r, Subtype.ext hr⟩
    · exact hfin
  have hU_cnt : (⋃ n : ℕ, (f n : BingExampleG.Michael).val.support).Countable :=
    countable_iUnion fun n ↦ (hDfin_supp n).countable
  have hDcl : IsClosed D := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro x hx
    by_cases hxp : x ∈ range BingExampleG.mPoint
    · obtain ⟨r, rfl⟩ := hxp
      have hex : ∃ q : BingExampleG.Coord, q ∈ (BingExampleG.point r).support ∧
          q ∉ ⋃ n : ℕ, (f n : BingExampleG.Michael).val.support := by
        by_contra hall
        push Not at hall
        exact BingExampleG.not_countable_support_point r (hU_cnt.mono hall)
      obtain ⟨q, hqr, hqnot⟩ := hex
      refine Filter.mem_of_superset
        (((BingExampleG.isClopen_yes q).isOpen.preimage continuous_subtypeVal).mem_nhds hqr) ?_
      rintro y hy ⟨n, rfl⟩
      exact hqnot (mem_iUnion.mpr ⟨n, hy⟩)
    · have hnotp : x.val ∉ range BingExampleG.point := fun ⟨r, hr⟩ ↦ hxp ⟨r, Subtype.ext hr⟩
      have hopen : IsOpen ({x} : Set BingExampleG.Michael) := by
        have heq : ({x} : Set BingExampleG.Michael) = Subtype.val ⁻¹' {x.val} := by
          ext y; simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage]
        rw [heq]
        exact (BingExampleG.isOpen_singleton_of_not_principal hnotp).preimage continuous_subtypeVal
      exact Filter.mem_of_superset (hopen.mem_nhds rfl) (singleton_subset_iff.mpr hx)
  have hDcomp : IsCompact D := hK.of_isClosed_subset hDcl hDsub
  let V : ℕ → Set BingExampleG.Michael := fun n ↦ {(f n : BingExampleG.Michael)}
  have hVo : ∀ n, IsOpen (V n) := fun n ↦ by
    have hnotp : (f n : BingExampleG.Michael).val ∉ range BingExampleG.point := fun ⟨r, hr⟩ ↦
      (f n).property.2 ⟨r, Subtype.ext hr⟩
    have heq : V n = Subtype.val ⁻¹' {(f n : BingExampleG.Michael).val} := by
      ext y; simp only [mem_singleton_iff, Subtype.ext_iff, mem_preimage, V]
    rw [heq]
    exact (BingExampleG.isOpen_singleton_of_not_principal hnotp).preimage continuous_subtypeVal
  obtain ⟨t, ht⟩ := hDcomp.elim_finite_subcover V hVo
    (by rintro _ ⟨n, rfl⟩; exact mem_iUnion.mpr ⟨n, rfl⟩)
  let M := t.sup id + 1
  obtain ⟨i, hit, hiM⟩ := mem_iUnion₂.mp (ht ⟨M, rfl⟩)
  have hle : i ≤ t.sup id := Finset.le_sup (f := id) hit
  have hMi : M = i := f.injective (Subtype.ext (mem_singleton_iff.mp hiM))
  omega

/-- `BingExampleG.Michael` does not have countable tightness. -/
theorem michael_not_countablyTightSpace : ¬CountablyTightSpace BingExampleG.Michael := by
  intro hct
  let A : Set BingExampleG.Michael := {x | x.val.support.Finite}
  have hcl : BingExampleG.mPoint 0 ∈ closure A := by
    rw [mem_closure_iff]
    intro O hOo h0O
    obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hOo
    have h0U : BingExampleG.point 0 ∈ U := by
      have : BingExampleG.mPoint 0 ∈ Subtype.val ⁻¹' U := hUeq ▸ h0O
      exact this
    obtain ⟨f, _, hfU⟩ := (BingExampleG.nhds_point 0).mem_iff.mp (hUo.mem_nhds h0U)
    let y : BingExampleG.Space := ⟨{q ∈ (f : Set BingExampleG.Coord) | (0 : ℝ) ∈ q}⟩
    have hyfin : y.support.Finite := f.finite_toSet.subset fun _ h ↦ h.1
    refine ⟨⟨y, Or.inr hyfin⟩, ?_, hyfin⟩
    rw [← hUeq]
    exact hfU (fun q hqf ↦ by simp [y, BingExampleG.point, hqf])
  obtain ⟨C, hCA, hCc, hclC⟩ := hct.out A (BingExampleG.mPoint 0) hcl
  have hU_cnt : (⋃ x ∈ C, x.val.support).Countable := hCc.biUnion fun x hx ↦ (hCA hx).countable
  have hex : ∃ q : BingExampleG.Coord, q ∈ (BingExampleG.point 0).support ∧
      q ∉ ⋃ x ∈ C, x.val.support := by
    by_contra hall
    push Not at hall
    exact BingExampleG.not_countable_support_point 0 (hU_cnt.mono hall)
  obtain ⟨q, hq0, hqnot⟩ := hex
  have hmem : BingExampleG.mPoint 0 ∈
      (Subtype.val ⁻¹' BingExampleG.yes q : Set BingExampleG.Michael) := hq0
  have hopen : IsOpen (Subtype.val ⁻¹' BingExampleG.yes q : Set BingExampleG.Michael) :=
    (BingExampleG.isClopen_yes q).isOpen.preimage continuous_subtypeVal
  obtain ⟨y, hyq, hyC⟩ := mem_closure_iff.mp hclC _ hopen hmem
  exact hqnot (mem_biUnion hyC hyq)

end BingExampleG

/-! ### 2. `BingExampleH` and the three Bing H derived spaces -/

/-- `BingExampleH.Space` does not have countable tightness. -/
private theorem bingExampleH_not_countablyTightSpace :
    ¬CountablyTightSpace BingExampleH.Space := by
  intro hct
  let A : Set BingExampleH.Space := {y | {q : BingExampleH.Coord | y.value q % 2 = 1}.Finite}
  have hcl : BingExampleH.point 0 ∈ closure A := by
    rw [mem_closure_iff_nhds_basis (BingExampleH.nhds_point 0)]
    intro ⟨f, n⟩ _
    classical
    let y : BingExampleH.Space :=
      ⟨fun q ↦ if q ∈ f ∧ (0 : ℝ) ∈ q then 2 * (n + 2) + 1 else 2 * (n + 2)⟩
    refine ⟨y, ?_, Or.inr ⟨fun q ↦ ?_, fun q hq ↦ ?_⟩⟩
    · refine f.finite_toSet.subset fun q hq ↦ ?_
      dsimp only [mem_ofPred_eq, y] at hq
      split_ifs at hq with h
      · exact h.1
      · omega
    · dsimp [y]; split_ifs <;> omega
    · dsimp only [BingExampleH.point, y]
      by_cases h0 : (0 : ℝ) ∈ q <;> simp [hq, h0]
  obtain ⟨C, hCA, hCc, hclC⟩ := hct.out A (BingExampleH.point 0) hcl
  have hU_cnt : (⋃ y ∈ C, {q : BingExampleH.Coord | y.value q % 2 = 1}).Countable :=
    hCc.biUnion fun y hy ↦ (hCA hy).countable
  have hnot_cnt_zero : ¬({q : BingExampleH.Coord | (0 : ℝ) ∈ q}).Countable :=
    BingExampleG.not_countable_support_point 0
  have hex : ∃ q : BingExampleH.Coord, (0 : ℝ) ∈ q ∧
      q ∉ ⋃ y ∈ C, {q' : BingExampleH.Coord | y.value q' % 2 = 1} := by
    by_contra hall
    push Not at hall
    exact hnot_cnt_zero (hU_cnt.mono hall)
  obtain ⟨q, hq0, hqnot⟩ := hex
  have hopen : IsOpen (BingExampleH.yes q) := (BingExampleH.isClopen_yes q).isOpen
  have hmem : BingExampleH.point 0 ∈ BingExampleH.yes q := (BingExampleH.point_mem_yes 0 q).mpr hq0
  obtain ⟨y, hyq, hyC⟩ := mem_closure_iff.mp hclC _ hopen hmem
  exact hqnot (mem_biUnion hyC hyq)

namespace BingHArcSpace

/-- `BingHArcSpace` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinality_atMost : ¬(#BingHArcSpace ≤ 2 ^ 𝔠) :=
  not_card_le_two_to_c_of_injective CompleteArcSpace.vertex_injective
    BingExampleH.not_cardinality_atMost

/-- `BingHArcSpace` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set BingHArcSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  let eOf : ℝ → CompleteArcSpace.Edge BingExampleH.Space := fun r ↦
    ⟨(BingExampleH.point r, BingExampleH.point (r + 1)),
      fun h ↦ by have := BingExampleH.point_injective h; linarith⟩
  have heInj : Function.Injective eOf := fun r s h ↦ by
    have h1 := congrArg (fun e : CompleteArcSpace.Edge BingExampleH.Space ↦ e.val.1) h
    exact BingExampleH.point_injective h1
  refine not_ccc_of_uncountable_open_disjoint
    (fun r : ℝ ↦ range (CompleteArcSpace.edgePt (eOf r)))
    (fun r ↦ (CompleteArcSpace.isOpenEmbedding_edgePt (eOf r)).isOpen_range)
    (fun r ↦ ⟨CompleteArcSpace.edgePt (eOf r) ⟨1 / 2, by norm_num, by norm_num⟩,
      ⟨1 / 2, by norm_num, by norm_num⟩, rfl⟩)
    (fun r s hrs ↦ ?_)
  dsimp only [Function.onFun]
  rw [Set.disjoint_left]
  rintro _ ⟨t₁, rfl⟩ ⟨t₂, h⟩
  exact hrs (heInj (CompleteArcSpace.edgePt_eq_iff.mp h.symm).1)

/-- `BingHArcSpace` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace BingHArcSpace :=
  SwingleMillerMainClosures.not_countablyTightSpace_of_isInducing
    CompleteArcSpace.isClosedEmbedding_vertex.isInducing bingExampleH_not_countablyTightSpace

/-- `BingHArcSpace` is not fully T₄. -/
theorem not_fullyT4Space : ¬FullyT4Space BingHArcSpace :=
  not_fullyT4Space_of_isClosedEmbedding CompleteArcSpace.isClosedEmbedding_vertex
    BingExampleH.not_fullyT4Space

/-- `BingHArcSpace` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet BingHArcSpace := by
  classical
  intro ⟨D, hDc, hDtd⟩
  let eOf : ℝ → CompleteArcSpace.Edge BingExampleH.Space := fun r ↦
    ⟨(BingExampleH.point r, BingExampleH.point (r + 1)),
      fun h ↦ by have := BingExampleH.point_injective h; linarith⟩
  have heInj : Function.Injective eOf := fun r s h ↦ by
    have h1 := congrArg (fun e : CompleteArcSpace.Edge BingExampleH.Space ↦ e.val.1) h
    exact BingExampleH.point_injective h1
  let hit : Set ℝ := {r : ℝ | (range (CompleteArcSpace.edgePt (eOf r)) ∩ D).Nonempty}
  have hhit_cnt : hit.Countable := by
    have hsub : hit ⊆ (fun x : BingHArcSpace ↦
        match x with
        | Sum.inl _ => (0 : ℝ)
        | Sum.inr (e, _) => if h : ∃ r : ℝ, eOf r = e then h.choose else 0) '' D := by
      intro r ⟨_, ⟨t, rfl⟩, hxD⟩
      refine ⟨CompleteArcSpace.edgePt (eOf r) t, hxD, ?_⟩
      change (if h : ∃ s : ℝ, eOf s = eOf r then h.choose else 0) = r
      have hex : ∃ s : ℝ, eOf s = eOf r := ⟨r, rfl⟩
      rw [dite_eq_left hex]
      exact heInj hex.choose_spec
    exact (hDc.image _).mono hsub
  have hex : ∃ r : ℝ, r ∉ hit := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hhit_cnt.mono fun r _ ↦ hall r)
  obtain ⟨r, hr⟩ := hex
  have hsub : range (CompleteArcSpace.edgePt (eOf r)) ⊆ Dᶜ := fun x hx hxD ↦ hr ⟨x, hx, hxD⟩
  have hpc : IsPreconnected (range (CompleteArcSpace.edgePt (eOf r))) := by
    rw [← image_univ]
    have hIoo : IsPreconnected (univ : Set CompleteArcSpace.OpenI) :=
      IsInducing.subtypeVal.isPreconnected_image.mp (by
        have heq : (Subtype.val : CompleteArcSpace.OpenI → ℝ) '' univ = Ioo (0 : ℝ) 1 := by
          ext x; simp only [image_univ, Subtype.range_coe_subtype, mem_Ioo, mem_ofPred_eq]
        rw [heq]; exact isPreconnected_Ioo)
    exact hIoo.image _ (CompleteArcSpace.isOpenEmbedding_edgePt (eOf r)).continuous.continuousOn
  have hss := hDtd _ hsub hpc
  have heq := hss ⟨⟨1 / 3, by norm_num, by norm_num⟩, rfl⟩ ⟨⟨2 / 3, by norm_num, by norm_num⟩, rfl⟩
  have h12 : (1 / 3 : ℝ) = 2 / 3 :=
    congrArg Subtype.val (CompleteArcSpace.edgePt_eq_iff.mp heq).2
  norm_num at h12

/-- `BingHArcSpace` is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace BingHArcSpace :=
  not_metacompactSpace_of_isClosedEmbedding CompleteArcSpace.isClosedEmbedding_vertex
    BingExampleH.not_metacompactSpace

/-- `BingHArcSpace` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set BingHArcSpace) := by
  let e : CompleteArcSpace.Edge BingExampleH.Space :=
    ⟨(BingExampleH.point 0, BingExampleH.point 1),
      fun h ↦ by have := BingExampleH.point_injective h; norm_num at this⟩
  let _ : Nonempty CompleteArcSpace.OpenI := ⟨⟨1 / 2, by norm_num, by norm_num⟩⟩
  let _ : BaireSpace CompleteArcSpace.OpenI := isOpen_Ioo.isOpenEmbedding_subtypeVal.baireSpace
  exact not_isMeagre_univ_of_open_baire (CompleteArcSpace.isOpenEmbedding_edgePt e)

end BingHArcSpace

namespace BingHBernsteinSpace

/-- `BingHBernsteinSpace` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinality_atMost : ¬(#BingHBernsteinSpace ≤ 2 ^ 𝔠) :=
  not_card_le_two_to_c_of_injective CompleteBernsteinSpace.vertex_injective
    BingExampleH.not_cardinality_atMost

/-- `BingHBernsteinSpace` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set BingHBernsteinSpace), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  let eOf : ℝ → CompleteBernsteinSpace.Edge BingExampleH.Space := fun r ↦
    ⟨(BingExampleH.point r, BingExampleH.point (r + 1)),
      fun h ↦ by have := BingExampleH.point_injective h; linarith⟩
  have heInj : Function.Injective eOf := fun r s h ↦ by
    have h1 := congrArg (fun e : CompleteBernsteinSpace.Edge BingExampleH.Space ↦ e.val.1) h
    exact BingExampleH.point_injective h1
  let w0 : CompleteBernsteinSpace.OpenB :=
    ⟨⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩,
      by
        have hf : ((BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose).1 = 2 :=
          (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
        refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
        · have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
          rw [CompleteBernsteinSpace.p₀_fst] at h1; linarith
        · have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
          rw [CompleteBernsteinSpace.p₁_fst] at h1; linarith⟩
  refine not_ccc_of_uncountable_open_disjoint
    (fun r : ℝ ↦ range (CompleteBernsteinSpace.edgePt (eOf r)))
    (fun r ↦ (CompleteBernsteinSpace.isOpenEmbedding_edgePt (eOf r)).isOpen_range)
    (fun r ↦ ⟨CompleteBernsteinSpace.edgePt (eOf r) w0, w0, rfl⟩)
    (fun r s hrs ↦ ?_)
  dsimp only [Function.onFun]
  rw [Set.disjoint_left]
  rintro _ ⟨t₁, rfl⟩ ⟨t₂, h⟩
  exact hrs (heInj (CompleteBernsteinSpace.edgePt_eq_iff.mp h.symm).1)

/-- `BingHBernsteinSpace` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace BingHBernsteinSpace :=
  SwingleMillerMainClosures.not_countablyTightSpace_of_isInducing
    CompleteBernsteinSpace.isClosedEmbedding_vertex.isInducing bingExampleH_not_countablyTightSpace

/-- `BingHBernsteinSpace` is not fully T₄. -/
theorem not_fullyT4Space : ¬FullyT4Space BingHBernsteinSpace :=
  not_fullyT4Space_of_isClosedEmbedding CompleteBernsteinSpace.isClosedEmbedding_vertex
    BingExampleH.not_fullyT4Space

/-- `BingHBernsteinSpace` has no countable dispersion set. -/
theorem not_hasCountableDispersionSet : ¬HasCountableDispersionSet BingHBernsteinSpace := by
  classical
  intro ⟨D, hDc, hDtd⟩
  let eOf : ℝ → CompleteBernsteinSpace.Edge BingExampleH.Space := fun r ↦
    ⟨(BingExampleH.point r, BingExampleH.point (r + 1)),
      fun h ↦ by have := BingExampleH.point_injective h; linarith⟩
  have heInj : Function.Injective eOf := fun r s h ↦ by
    have h1 := congrArg (fun e : CompleteBernsteinSpace.Edge BingExampleH.Space ↦ e.val.1) h
    exact BingExampleH.point_injective h1
  let hit : Set ℝ := {r : ℝ | (range (CompleteBernsteinSpace.edgePt (eOf r)) ∩ D).Nonempty}
  have hhit_cnt : hit.Countable := by
    have hsub : hit ⊆ (fun x : BingHBernsteinSpace ↦
        match x with
        | Sum.inl _ => (0 : ℝ)
        | Sum.inr (e, _) => if h : ∃ r : ℝ, eOf r = e then h.choose else 0) '' D := by
      intro r ⟨_, ⟨t, rfl⟩, hxD⟩
      refine ⟨CompleteBernsteinSpace.edgePt (eOf r) t, hxD, ?_⟩
      change (if h : ∃ s : ℝ, eOf s = eOf r then h.choose else 0) = r
      have hex : ∃ s : ℝ, eOf s = eOf r := ⟨r, rfl⟩
      rw [dite_eq_left hex]
      exact heInj hex.choose_spec
    exact (hDc.image _).mono hsub
  have hex : ∃ r : ℝ, r ∉ hit := by
    by_contra hall
    push Not at hall
    exact not_countable_univ (hhit_cnt.mono fun r _ ↦ hall r)
  obtain ⟨r, hr⟩ := hex
  let c : CompleteBernsteinSpace.Bernstein :=
    ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩
  have hc_fst : c.val.1 = 2 := (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
  let B : Set CompleteBernsteinSpace.Bernstein := Metric.ball c (1 / 2)
  have hB_avoid : ∀ w ∈ B, w ≠ CompleteBernsteinSpace.p₀ ∧ w ≠ CompleteBernsteinSpace.p₁ := by
    intro w hw
    have hd : |w.val.1 - c.val.1| < 1 / 2 :=
      lt_of_le_of_lt (Real.dist_eq w.val.1 c.val.1 ▸
        le_max_left (dist w.val.1 c.val.1) (dist w.val.2 c.val.2)) (Metric.mem_ball.mp hw)
    rw [hc_fst] at hd
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
      rw [CompleteBernsteinSpace.p₀_fst] at h1
      rw [h1] at hd; norm_num at hd
    · have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
      rw [CompleteBernsteinSpace.p₁_fst] at h1
      rw [h1] at hd; norm_num at hd
  let B' : Set CompleteBernsteinSpace.OpenB := Subtype.val ⁻¹' B
  have hB'_pc : IsPreconnected B' := by
    have himg : Subtype.val '' B' = B := by
      ext w
      simp only [B', mem_image, mem_preimage, Subtype.exists, exists_and_right, exists_eq_right]
      exact ⟨fun ⟨_, hw⟩ ↦ hw, fun hw ↦ ⟨hB_avoid w hw, hw⟩⟩
    have hBpc : IsPreconnected ((Subtype.val : CompleteBernsteinSpace.OpenB →
        CompleteBernsteinSpace.Bernstein) '' B') := by
      rw [himg]; exact CompleteBernsteinSpace.isPreconnected_ball c (1 / 2)
    have hind : IsInducing (Subtype.val : CompleteBernsteinSpace.OpenB →
        CompleteBernsteinSpace.Bernstein) := ⟨rfl⟩
    exact hind.isPreconnected_image.mp hBpc
  let S : Set BingHBernsteinSpace := CompleteBernsteinSpace.edgePt (eOf r) '' B'
  have hSsub : S ⊆ Dᶜ := by rintro x ⟨w, _, rfl⟩ hxD; exact hr ⟨_, ⟨w, rfl⟩, hxD⟩
  have hSpc : IsPreconnected S :=
    hB'_pc.image _ (CompleteBernsteinSpace.isOpenEmbedding_edgePt (eOf r)).continuous.continuousOn
  have hSss := hDtd S hSsub hSpc
  have hB_nontriv : ∃ w ∈ B, w ≠ c := by
    have hO : IsOpen (Metric.ball c.val (1 / 2) \ {c.val} : Set (ℝ × ℝ)) :=
      Metric.isOpen_ball.sdiff isClosed_singleton
    have hOne : (Metric.ball c.val (1 / 2) \ {c.val} : Set (ℝ × ℝ)).Nonempty := by
      refine ⟨(c.val.1 + 1 / 4, c.val.2), ?_, ?_⟩
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        norm_num
      · intro h; have := congrArg Prod.fst h; linarith
    obtain ⟨p, hpc, hp⟩ := BernsteinPlane.dense_carrier.exists_mem_open hO hOne
    exact ⟨⟨p, hpc⟩, hp.1, fun h ↦ hp.2 (congrArg Subtype.val h)⟩
  obtain ⟨w, hwB, hwc⟩ := hB_nontriv
  have heq := hSss ⟨⟨w, hB_avoid w hwB⟩, hwB, rfl⟩
    ⟨⟨c, hB_avoid c (Metric.mem_ball_self (by norm_num))⟩, Metric.mem_ball_self (by norm_num), rfl⟩
  exact hwc (congrArg Subtype.val (CompleteBernsteinSpace.edgePt_eq_iff.mp heq).2)

/-- `BingHBernsteinSpace` is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace BingHBernsteinSpace :=
  not_metacompactSpace_of_isClosedEmbedding CompleteBernsteinSpace.isClosedEmbedding_vertex
    BingExampleH.not_metacompactSpace

/-- `BingHBernsteinSpace` is not of second category (it is meagre). -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set BingHBernsteinSpace) := by
  intro hnot
  apply hnot
  have hbm : IsMeagre (univ : Set CompleteBernsteinSpace.Bernstein) :=
    not_not.mp BernsteinPlane.not_secondCategory
  obtain ⟨S, hSnd, hSc, hScov⟩ := isMeagre_iff_countable_union_isNowhereDense.mp hbm
  let lift : Set CompleteBernsteinSpace.Bernstein → Set BingHBernsteinSpace := fun s ↦
    ⋃ e : CompleteBernsteinSpace.Edge BingExampleH.Space,
      CompleteBernsteinSpace.edgePt e '' (Subtype.val ⁻¹' s)
  have hnd_vert : IsNowhereDense (range (CompleteBernsteinSpace.vertex :
      BingExampleH.Space → BingHBernsteinSpace)) := by
    rw [IsNowhereDense, CompleteBernsteinSpace.isClosedEmbedding_vertex.isClosed_range.closure_eq,
      interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
    intro W hWo hWne
    obtain ⟨z, hzW⟩ := hWne
    cases z with
    | inl x =>
      obtain ⟨y, hxy⟩ := exists_ne x
      obtain ⟨⟨ε, hε, hcol⟩, -⟩ := hWo.2.2.1 x hzW y hxy.symm
      let r := min ε (CompleteBernsteinSpace.d₀ / 2)
      have hr : 0 < r := lt_min hε (half_pos CompleteBernsteinSpace.d₀_pos)
      have hOne : (Metric.ball CompleteBernsteinSpace.p₀.val r \
          {CompleteBernsteinSpace.p₀.val} : Set (ℝ × ℝ)).Nonempty := by
        refine ⟨(CompleteBernsteinSpace.p₀.val.1 + r / 2, CompleteBernsteinSpace.p₀.val.2), ?_, ?_⟩
        · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
          simp [abs_of_pos (half_pos hr)]; linarith
        · intro h; have := congrArg Prod.fst h; linarith
      obtain ⟨p, hpc, hp⟩ := BernsteinPlane.dense_carrier.exists_mem_open
        (Metric.isOpen_ball.sdiff isClosed_singleton) hOne
      let w : CompleteBernsteinSpace.Bernstein := ⟨p, hpc⟩
      have hwp0 : w ≠ CompleteBernsteinSpace.p₀ := fun h ↦ hp.2 (congrArg Subtype.val h)
      have hdist : dist w CompleteBernsteinSpace.p₀ < r := hp.1
      have hwp1 : w ≠ CompleteBernsteinSpace.p₁ := fun h ↦ by
        rw [h] at hdist
        have : CompleteBernsteinSpace.d₀ < r := by
          simpa only [CompleteBernsteinSpace.d₀, dist_comm] using hdist
        have : r ≤ CompleteBernsteinSpace.d₀ / 2 := min_le_right _ _
        linarith [CompleteBernsteinSpace.d₀_pos]
      refine ⟨CompleteBernsteinSpace.edgePt ⟨(x, y), hxy.symm⟩ ⟨w, hwp0, hwp1⟩,
        hcol ⟨w, hwp0, hwp1⟩ (hdist.trans_le (min_le_left _ _)), ?_⟩
      rintro ⟨u, hu⟩
      exact CompleteBernsteinSpace.vertex_ne_edgePt u _ _ hu
    | inr p =>
      exact ⟨Sum.inr p, hzW, fun ⟨u, hu⟩ ↦ CompleteBernsteinSpace.vertex_ne_edgePt u p.1 p.2 hu⟩
  have hnd_lift : ∀ s ∈ S, IsNowhereDense (lift s) := fun s hs ↦ by
    rw [IsNowhereDense, interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
    intro W hWo hWne
    have hdense_edges : Dense (range (CompleteBernsteinSpace.vertex :
        BingExampleH.Space → BingHBernsteinSpace))ᶜ := by
      have h1 : Dense (closure (range (CompleteBernsteinSpace.vertex :
          BingExampleH.Space → BingHBernsteinSpace)))ᶜ :=
        interior_eq_empty_iff_dense_compl.mp hnd_vert
      rwa [CompleteBernsteinSpace.isClosedEmbedding_vertex.isClosed_range.closure_eq] at h1
    obtain ⟨z, hzW, hznotv⟩ := dense_iff_inter_open.mp hdense_edges W hWo hWne
    cases z with
    | inl x => exact (hznotv ⟨x, rfl⟩).elim
    | inr p =>
      rcases p with ⟨e, w₀⟩
      let V : Set CompleteBernsteinSpace.OpenB := CompleteBernsteinSpace.edgePt e ⁻¹' W
      have hVo : IsOpen V :=
        hWo.preimage (CompleteBernsteinSpace.isOpenEmbedding_edgePt e).continuous
      have hopenB : IsOpen (Subtype.val '' V : Set CompleteBernsteinSpace.Bernstein) := by
        have hopen_sub : IsOpen ({w : CompleteBernsteinSpace.Bernstein |
            w ≠ CompleteBernsteinSpace.p₀ ∧ w ≠ CompleteBernsteinSpace.p₁}) :=
          isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
        exact hopen_sub.isOpenEmbedding_subtypeVal.isOpenMap V hVo
      have hd : Dense (closure s)ᶜ := interior_eq_empty_iff_dense_compl.mp (hSnd s hs)
      obtain ⟨w, ⟨w', hw'V, rfl⟩, hwc⟩ := dense_iff_inter_open.mp hd _ hopenB ⟨w₀.val, w₀, hzW, rfl⟩
      refine ⟨CompleteBernsteinSpace.edgePt e w', hw'V, fun hcl ↦ hwc ?_⟩
      rw [mem_closure_iff]
      intro U hUo hwU
      let U' : Set BingHBernsteinSpace :=
        CompleteBernsteinSpace.edgePt e '' (Subtype.val ⁻¹' U)
      have hU'o : IsOpen U' :=
        (CompleteBernsteinSpace.isOpenEmbedding_edgePt e).isOpenMap _
          (hUo.preimage continuous_subtypeVal)
      obtain ⟨y, hyU', hyL⟩ := mem_closure_iff.mp hcl U' hU'o ⟨w', hwU, rfl⟩
      obtain ⟨u, huU, rfl⟩ := hyU'
      obtain ⟨e', u', hu's, heq⟩ := mem_iUnion.mp hyL
      obtain ⟨he', hu'⟩ := CompleteBernsteinSpace.edgePt_eq_iff.mp heq
      exact ⟨u'.val, hu' ▸ huU, hu's⟩
  refine isMeagre_univ_of_countable_nowhereDense
    ((hSc.image lift).insert _)
    (by
      rintro t (rfl | ⟨s, hs, rfl⟩)
      · exact hnd_vert
      · exact hnd_lift s hs)
    (fun z _ ↦ ?_)
  cases z with
  | inl x => exact mem_sUnion.mpr ⟨_, mem_insert _ _, ⟨x, rfl⟩⟩
  | inr p =>
    rcases p with ⟨e, w⟩
    obtain ⟨s, hs, hws⟩ := mem_sUnion.mp (hScov (mem_univ w.val))
    exact mem_sUnion.mpr ⟨lift s, mem_insert_of_mem _ (mem_image_of_mem lift hs),
      mem_iUnion.mpr ⟨e, w, hws, rfl⟩⟩

/-- `BingHBernsteinSpace` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace BingHBernsteinSpace := by
  let e : CompleteBernsteinSpace.Edge BingExampleH.Space :=
    ⟨(BingExampleH.point 0, BingExampleH.point 1),
      fun h ↦ by have := BingExampleH.point_injective h; norm_num at this⟩
  let c : CompleteBernsteinSpace.Bernstein :=
    ⟨(BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose,
      (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.2⟩
  have hc_fst : c.val.1 = 2 := (BernsteinPlane.meets (BernsteinPlane.vertical 2)).choose_spec.1
  have hpick : ∀ n : ℕ, ∃ w : CompleteBernsteinSpace.Bernstein,
      dist w c < 1 / (2 * (n + 1) : ℝ) ∧ w ≠ c := fun n ↦ by
    let r : ℝ := 1 / (2 * (n + 1) : ℝ)
    have hr : 0 < r := by positivity
    have hOne : (Metric.ball c.val r \ {c.val} : Set (ℝ × ℝ)).Nonempty := by
      refine ⟨(c.val.1 + r / 2, c.val.2), ?_, ?_⟩
      · rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq]
        simp [abs_of_pos (half_pos hr)]; linarith
      · intro h; have := congrArg Prod.fst h; linarith
    obtain ⟨p, hpc, hp⟩ := BernsteinPlane.dense_carrier.exists_mem_open
      (Metric.isOpen_ball.sdiff isClosed_singleton) hOne
    exact ⟨⟨p, hpc⟩, hp.1, fun h ↦ hp.2 (congrArg Subtype.val h)⟩
  have havoid : ∀ w : CompleteBernsteinSpace.Bernstein, dist w c < 1 / 2 →
      w ≠ CompleteBernsteinSpace.p₀ ∧ w ≠ CompleteBernsteinSpace.p₁ := fun w hw ↦ by
    have hd : |w.val.1 - c.val.1| < 1 / 2 :=
      lt_of_le_of_lt (Real.dist_eq w.val.1 c.val.1 ▸
        le_max_left (dist w.val.1 c.val.1) (dist w.val.2 c.val.2)) hw
    rw [hc_fst] at hd
    refine ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
      rw [CompleteBernsteinSpace.p₀_fst] at h1; rw [h1] at hd; norm_num at hd
    · have h1 := congrArg (fun z : CompleteBernsteinSpace.Bernstein ↦ z.val.1) h
      rw [CompleteBernsteinSpace.p₁_fst] at h1; rw [h1] at hd; norm_num at hd
  let u : ℕ → CompleteBernsteinSpace.OpenB := fun n ↦
    ⟨(hpick n).choose, havoid _ ((hpick n).choose_spec.1.trans_le (by
      have : (1 : ℝ) ≤ (n + 1 : ℝ) := by exact_mod_cast Nat.succ_pos n
      exact one_div_le_one_div_of_le (by norm_num) (by linarith)))⟩
  let c' : CompleteBernsteinSpace.OpenB := ⟨c, havoid c (by simp)⟩
  have htend : Tendsto u atTop (𝓝 c') := by
    rw [tendsto_subtype_rng, Metric.tendsto_atTop]
    intro ε hε
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
    refine ⟨N, fun n hn ↦ ?_⟩
    have h1 := (hpick n).choose_spec.1
    have h2 : (1 : ℝ) / (2 * (n + 1 : ℝ)) ≤ 1 / (N + 1 : ℝ) := by
      apply one_div_le_one_div_of_le (by positivity)
      have : (N : ℝ) ≤ n := Nat.cast_le.mpr hn
      linarith
    exact (h1.trans_le h2).trans hN
  intro hsd
  have htend' : Tendsto (fun n ↦ CompleteBernsteinSpace.edgePt e (u n)) atTop
      (𝓝 (CompleteBernsteinSpace.edgePt e c')) :=
    ((CompleteBernsteinSpace.isOpenEmbedding_edgePt e).continuous.tendsto c').comp htend
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto _ _ htend')
  have heq := (CompleteBernsteinSpace.edgePt_eq_iff.mp (hN N le_rfl)).2
  exact (hpick N).choose_spec.2 (congrArg Subtype.val heq)

end BingHBernsteinSpace

namespace KnasterBingHBouquet

/-- `KnasterBingHBouquet` has cardinality strictly greater than `2 ^ 𝔠`. -/
theorem not_cardinality_atMost : ¬(#KnasterBingHBouquet ≤ 2 ^ 𝔠) :=
  not_card_le_two_to_c_of_injective KnasterDowkerBouquet.isClosedEmbedding_base.injective
    BingExampleH.not_cardinality_atMost

/-- `KnasterBingHBouquet` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set KnasterBingHBouquet), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  refine not_ccc_of_uncountable_open_disjoint
    (fun r : ℝ ↦ range (KnasterDowkerBouquet.petal (BingExampleH.point r)))
    (fun r ↦ (KnasterDowkerBouquet.isOpenEmbedding_petal (BingExampleH.point r)).isOpen_range)
    (fun r ↦ ⟨KnasterDowkerBouquet.petal (BingExampleH.point r) KnasterDowkerBouquet.witnessInner,
      KnasterDowkerBouquet.witnessInner, rfl⟩)
    (fun r s hrs ↦ ?_)
  dsimp only [Function.onFun]
  rw [Set.disjoint_left]
  rintro _ ⟨z₁, rfl⟩ ⟨z₂, h⟩
  injection h with hpt _
  exact hrs (BingExampleH.point_injective hpt.symm)

/-- `KnasterBingHBouquet` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace KnasterBingHBouquet :=
  SwingleMillerMainClosures.not_countablyTightSpace_of_isInducing
    KnasterDowkerBouquet.isClosedEmbedding_base.isInducing bingExampleH_not_countablyTightSpace

/-- `KnasterBingHBouquet` is not fully T₄. -/
theorem not_fullyT4Space : ¬FullyT4Space KnasterBingHBouquet :=
  not_fullyT4Space_of_isClosedEmbedding KnasterDowkerBouquet.isClosedEmbedding_base
    BingExampleH.not_fullyT4Space

/-- `KnasterBingHBouquet` is not metacompact. -/
theorem not_metacompactSpace : ¬MetacompactSpace KnasterBingHBouquet :=
  not_metacompactSpace_of_isClosedEmbedding KnasterDowkerBouquet.isClosedEmbedding_base
    BingExampleH.not_metacompactSpace

/-- `KnasterBingHBouquet` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set KnasterBingHBouquet) := by
  let _ : Nonempty KnasterDowkerBouquet.KInner := ⟨KnasterDowkerBouquet.witnessInner⟩
  have hopen : IsOpen ({z : KnasterDowkerBouquet.K |
      z ≠ KnasterDowkerBouquet.kApex ∧ z ≠ KnasterDowkerBouquet.kBase}) :=
    isClosed_singleton.isOpen_compl.inter isClosed_singleton.isOpen_compl
  let _ : BaireSpace KnasterDowkerBouquet.KInner := by
    let _ : BaireSpace KnasterDowkerBouquet.K := KnasterKuratowskiFan.baireSpace
    exact hopen.isOpenEmbedding_subtypeVal.baireSpace
  exact not_isMeagre_univ_of_open_baire
    (KnasterDowkerBouquet.isOpenEmbedding_petal (BingExampleH.point 0))

/-- `KnasterBingHBouquet` is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬SequentiallyDiscreteSpace KnasterBingHBouquet := by
  let e := KnasterKuratowski.someEndpoint
  let he := KnasterKuratowski.someEndpoint_mem
  let p : ℕ → KnasterKuratowski.params := fun n ↦
    ⟨(e, 1 / 4 + 1 / (4 * (n + 2) : ℝ)), he.1,
      ⟨by positivity, by
        have h1 : (1 : ℝ) / (4 * (n + 2 : ℝ)) ≤ 1 / 8 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith)
        linarith⟩,
      iff_of_true he ⟨1 / 4 + 1 / (4 * (n + 2) : ℚ), by push_cast; rfl⟩⟩
  have hp_ne_base : ∀ n, p n ≠ KnasterKuratowski.baseParam := fun n h ↦ by
    have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h
    have : (1 / 4 : ℝ) + 1 / (4 * (n + 2 : ℝ)) = 0 := by
      simpa only [one_div, mul_inv_rev, KnasterKuratowski.baseParam, p] using h2
    have hpos : (0 : ℝ) < (1 / 4 : ℝ) + 1 / (4 * (n + 2 : ℝ)) := by positivity
    linarith
  have hp_ne_wit : ∀ n, p n ≠ KnasterDowkerBouquet.witnessParam := fun n h ↦ by
    have h2 := congrArg (fun q : KnasterKuratowski.params ↦ q.val.2) h
    have : (1 / 4 : ℝ) + 1 / (4 * (n + 2 : ℝ)) = 1 / 4 := by
      simpa only [one_div, mul_inv_rev, _root_.add_eq_left, mul_eq_zero, inv_eq_zero,
          OfNat.ofNat_ne_zero, or_false, KnasterDowkerBouquet.witnessParam, p] using h2
    have : (1 : ℝ) / (4 * (n + 2 : ℝ)) = 0 := by linarith
    exact (by positivity : (0 : ℝ) < 1 / (4 * (n + 2 : ℝ))).ne' this
  let u : ℕ → KnasterDowkerBouquet.KInner := fun n ↦
    ⟨KnasterKuratowski.toFan (p n), by
      refine ⟨?_, fun h ↦ hp_ne_base n (KnasterKuratowski.isEmbedding_toFan.injective h)⟩
      have hmem : KnasterKuratowski.toFan (p n) ∈ range KnasterKuratowski.toFan := ⟨p n, rfl⟩
      rw [KnasterKuratowski.range_toFan] at hmem
      exact hmem⟩
  have htend_p : Tendsto p atTop (𝓝 KnasterDowkerBouquet.witnessParam) := by
    rw [tendsto_subtype_rng, Prod.tendsto_iff]
    refine ⟨tendsto_const_nhds, ?_⟩
    have h0 : Tendsto (fun n : ℕ ↦ (1 : ℝ) / (4 * (n + 2 : ℝ))) atTop (𝓝 0) := by
      rw [Metric.tendsto_atTop]
      intro ε hε
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine ⟨N, fun n hn ↦ ?_⟩
      rw [Real.dist_eq, sub_zero, abs_of_pos (by positivity)]
      have h1 : (1 : ℝ) / (4 * (n + 2 : ℝ)) ≤ 1 / (N + 1 : ℝ) := by
        apply one_div_le_one_div_of_le (by positivity)
        have : (N : ℝ) ≤ n := Nat.cast_le.mpr hn
        linarith
      exact h1.trans_lt hN
    change Tendsto (fun n : ℕ ↦ (1 / 4 : ℝ) + 1 / (4 * (n + 2 : ℝ))) atTop (𝓝 (1 / 4 : ℝ))
    simpa only [one_div, mul_inv_rev, add_zero] using (tendsto_const_nhds (x := (1 / 4 : ℝ))).add h0
  have htend_u : Tendsto u atTop (𝓝 KnasterDowkerBouquet.witnessInner) := by
    rw [tendsto_subtype_rng]
    exact (KnasterKuratowski.isEmbedding_toFan.continuous.tendsto _).comp htend_p
  intro hsd
  have htend' := ((KnasterDowkerBouquet.isOpenEmbedding_petal
    (BingExampleH.point 0)).continuous.tendsto _).comp htend_u
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hsd.eventually_eq_of_tendsto _ _ htend')
  have huN : u N = KnasterDowkerBouquet.witnessInner := by
    injection (hN N le_rfl)
  exact hp_ne_wit N (KnasterKuratowski.isEmbedding_toFan.injective (congrArg Subtype.val huN))

end KnasterBingHBouquet

/-! ### 3. Self-contained `MillerAttach` helpers and the three Miller spaces -/

section MillerAttachHelpers

variable {hCH : continuum.{0} = aleph 1} {D : Type*} [TopologicalSpace D] [SeparableSpace D]

private theorem exists_notMem_millerBiconnectedSet (hCH : continuum.{0} = aleph 1) :
    ∃ q : MillerPlane.carrier, q ∉ millerBiconnectedSet := by
  by_contra! hall
  have heq : millerBiconnectedSet = (Set.univ : Set MillerPlane.carrier) := eq_univ_of_forall hall
  have : CompactSpace MillerPlane.carrier :=
    isCompact_iff_compactSpace.mp MillerPlane.isCompact_carrier
  have hcomp : IsCompact millerBiconnectedSet := by rw [heq]; exact isCompact_univ
  have : CompactSpace MillerBiconnectedSet := isCompact_iff_compactSpace.mp hcomp
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH inferInstance

private theorem millerAttach_separableSpace :
    SeparableSpace (S2MillerRefinements.MillerAttach hCH D) :=
  (S2MillerRefinements.MillerAttach.denseRange_old (hCH := hCH) (D := D)).separableSpace
    (S2MillerRefinements.MillerAttach.continuous_old (hCH := hCH) (D := D))

private theorem millerAttach_firstCountableTopology [FirstCountableTopology D] :
    FirstCountableTopology (S2MillerRefinements.MillerAttach hCH D) where
  nhds_generated_countable w := by
    cases w with
    | old z =>
      rw [← (S2MillerRefinements.MillerAttach.isOpenEmbedding_old
        (hCH := hCH) (D := D)).map_nhds_eq z]
      exact inferInstance
    | rem d =>
      obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 d)
      let B : ℕ × ℕ × ℕ → Set (S2MillerRefinements.MillerAttach hCH D) := fun ⟨j, m, k⟩ ↦
        S2MillerRefinements.MillerAttach.collar (hCH := hCH) (interior (U j))
          (1 / ((m : ℝ) + 1)) (1 / ((k : ℝ) + 1))
      have hbasis : (𝓝 (S2MillerRefinements.MillerAttach.rem d :
          S2MillerRefinements.MillerAttach hCH D)).HasBasis (fun _ : ℕ × ℕ × ℕ ↦ True) B := by
        refine ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨⟨j, m, k⟩, _, hsub⟩ ↦ ?_⟩⟩
        · obtain ⟨W, hWs, hWo, hdW⟩ := mem_nhds_iff.mp hs
          obtain ⟨V, ε, t, hVo, hdV, hε, ht, -, hVsub⟩ :=
            (S2MillerRefinements.MillerAttach.isOpen_iff.mp hWo).2 d hdW
          obtain ⟨j, hj⟩ := hU.mem_iff.mp (hVo.mem_nhds hdV)
          obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt ht
          exact ⟨⟨j, m, k⟩, trivial,
            (S2MillerRefinements.MillerAttach.collar_mono
              (interior_subset.trans hj) hm.le hk.le).trans
              (hVsub.trans hWs)⟩
        · have hmem : d ∈ interior (U j) := mem_interior_iff_mem_nhds.mpr (hU.mem j)
          have hko : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 := by
            rw [div_le_one (by positivity)]; linarith
          exact Filter.mem_of_superset
            ((S2MillerRefinements.MillerAttach.isOpen_collar isOpen_interior
              (by positivity) (by positivity) hko).mem_nhds hmem) hsub
      exact hbasis.isCountablyGenerated

private theorem millerAttach_secondCountableTopology [SecondCountableTopology D] :
    SecondCountableTopology (S2MillerRefinements.MillerAttach hCH D) := by
  let B₁ : Set (Set (S2MillerRefinements.Punctured hCH)) :=
    countableBasis (S2MillerRefinements.Punctured hCH)
  let B₂ : Set (Set D) := countableBasis D
  have hB₁_basis : IsTopologicalBasis B₁ := isBasis_countableBasis _
  have hB₂_basis : IsTopologicalBasis B₂ := isBasis_countableBasis D
  let ℬ : Set (Set (S2MillerRefinements.MillerAttach hCH D)) :=
    ((fun V ↦ S2MillerRefinements.MillerAttach.old '' V) '' B₁) ∪
      range (fun p : B₂ × ℕ × ℕ ↦
        S2MillerRefinements.MillerAttach.collar (hCH := hCH) (p.1 : Set D)
          (1 / ((p.2.1 : ℝ) + 1)) (1 / ((p.2.2 : ℝ) + 1)))
  have hℬ_cnt : ℬ.Countable := by
    refine ((countable_countableBasis _).image _).union ?_
    have : Countable B₂ := (countable_countableBasis D).to_subtype
    exact countable_range _
  have hℬ_basis : IsTopologicalBasis ℬ := by
    refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
    · rintro W (⟨V, hV, rfl⟩ | ⟨⟨⟨U, hU⟩, m, k⟩, rfl⟩)
      · exact S2MillerRefinements.MillerAttach.isOpenEmbedding_old.isOpenMap V (hB₁_basis.isOpen hV)
      · have hko : (1 : ℝ) / ((k : ℝ) + 1) ≤ 1 := by
          rw [div_le_one (by positivity)]; linarith
        exact S2MillerRefinements.MillerAttach.isOpen_collar (hB₂_basis.isOpen hU)
          (by positivity) (by positivity) hko
    · intro w W hwW hWo
      cases w with
      | old z =>
        have hz : z ∈ S2MillerRefinements.MillerAttach.old ⁻¹' W := hwW
        obtain ⟨V, hVB, hzV, hVW⟩ :=
          hB₁_basis.exists_subset_of_mem_open hz
            (S2MillerRefinements.MillerAttach.isOpen_iff.mp hWo).1
        exact ⟨S2MillerRefinements.MillerAttach.old '' V, Or.inl ⟨V, hVB, rfl⟩, ⟨z, hzV, rfl⟩,
          image_subset_iff.mpr hVW⟩
      | rem d =>
        obtain ⟨V, ε, t, hVo, hdV, hε, ht, -, hVsub⟩ :=
          (S2MillerRefinements.MillerAttach.isOpen_iff.mp hWo).2 d hwW
        obtain ⟨U, hUB, hdU, hUV⟩ := hB₂_basis.exists_subset_of_mem_open hdV hVo
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt hε
        obtain ⟨k, hk⟩ := exists_nat_one_div_lt ht
        refine ⟨S2MillerRefinements.MillerAttach.collar (hCH := hCH) U
            (1 / ((m : ℝ) + 1)) (1 / ((k : ℝ) + 1)),
          Or.inr ⟨⟨⟨U, hUB⟩, m, k⟩, rfl⟩, hdU, ?_⟩
        exact (S2MillerRefinements.MillerAttach.collar_mono hUV hm.le hk.le).trans hVsub
  exact ⟨⟨ℬ, hℬ_cnt, hℬ_basis.eq_generateFrom⟩⟩

private theorem millerAttach_not_pseudocompactSpace :
    ¬PseudocompactSpace (S2MillerRefinements.MillerAttach hCH D) := by
  obtain ⟨q, hq⟩ := exists_notMem_millerBiconnectedSet hCH
  let g : S2MillerRefinements.MillerAttach hCH D → ℝ := fun w ↦
    (dist ((S2MillerRefinements.MillerAttach.proj w).val) q)⁻¹
  have hne : ∀ w : S2MillerRefinements.MillerAttach hCH D,
      dist ((S2MillerRefinements.MillerAttach.proj w).val) q ≠ 0 := fun w h ↦
    hq ((dist_eq_zero.mp h) ▸ (S2MillerRefinements.MillerAttach.proj w).property)
  have hg_cont : Continuous g :=
    ((continuous_subtypeVal.comp S2MillerRefinements.MillerAttach.continuous_proj).dist
      continuous_const).inv₀ hne
  intro hpc
  obtain ⟨M, hM⟩ := (hpc.bddAbove_and_bddBelow_range ⟨g, hg_cont⟩).1
  let ε : ℝ := min ((max M 0 + 1)⁻¹) (dist (S2MillerRefinements.millerOffSeedPoint hCH).val q)
  have hε : 0 < ε := lt_min (by positivity)
    (dist_pos.mpr fun h ↦ hq (h ▸ (S2MillerRefinements.millerOffSeedPoint hCH).property))
  obtain ⟨x, hxball, hxM⟩ := mem_closure_iff.mp (MillerBiconnectedSet.dense hCH q)
    (Metric.ball q ε) Metric.isOpen_ball (Metric.mem_ball_self hε)
  have hxne : (⟨x, hxM⟩ : MillerBiconnectedSet) ≠ S2MillerRefinements.millerOffSeedPoint hCH := by
    intro heq
    have hlt : dist x q < dist (S2MillerRefinements.millerOffSeedPoint hCH).val q :=
      lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_right _ _)
    have hxval : x = (S2MillerRefinements.millerOffSeedPoint hCH).val := congrArg Subtype.val heq
    rw [hxval] at hlt
    exact lt_irrefl _ hlt
  let w : S2MillerRefinements.MillerAttach hCH D :=
    S2MillerRefinements.MillerAttach.old ⟨⟨x, hxM⟩, hxne⟩
  have hle : g w ≤ M := hM ⟨w, rfl⟩
  have hdist_pos : 0 < dist x q := dist_pos.mpr fun h ↦ hq (h ▸ hxM)
  have hdist_lt : dist x q < (max M 0 + 1)⁻¹ :=
    lt_of_lt_of_le (Metric.mem_ball.mp hxball) (min_le_left _ _)
  have hgt : max M 0 + 1 < g w := by
    change max M 0 + 1 < (dist x q)⁻¹
    rw [lt_inv_comm₀ (by positivity) hdist_pos]
    exact hdist_lt
  linarith [le_max_left M 0]

private theorem millerAttach_not_sigmaCompactSpace [Nonempty D] :
    ¬SigmaCompactSpace (S2MillerRefinements.MillerAttach hCH D) := by
  intro hsc
  have hsurj : Function.Surjective
      (S2MillerRefinements.MillerAttach.proj (hCH := hCH) (D := D)) := by
    intro m
    by_cases hm : m = S2MillerRefinements.millerOffSeedPoint hCH
    · subst hm; exact ⟨S2MillerRefinements.MillerAttach.rem (Classical.arbitrary D), rfl⟩
    · exact ⟨S2MillerRefinements.MillerAttach.old ⟨m, hm⟩, rfl⟩
  have : SigmaCompactSpace MillerBiconnectedSet :=
    ⟨fun n ↦ S2MillerRefinements.MillerAttach.proj ''
        compactCovering (S2MillerRefinements.MillerAttach hCH D) n,
      fun n ↦ (isCompact_compactCovering (S2MillerRefinements.MillerAttach hCH D) n).image
        S2MillerRefinements.MillerAttach.continuous_proj,
      by
        rw [← image_iUnion, iUnion_compactCovering (S2MillerRefinements.MillerAttach hCH D),
          image_univ, hsurj.range_eq]⟩
  let _ : BiconnectedSpace MillerBiconnectedSet := MillerBiconnectedSet.biconnectedSpace hCH
  let _ : Nontrivial MillerBiconnectedSet := MillerBiconnectedSet.nontrivial hCH
  exact not_subsingleton MillerBiconnectedSet
    subsingleton_of_sigmaCompactSpace_of_t2Space_of_normalSpace_of_biconnectedSpace

private theorem millerAttach_hasCountableDispersionSet [TotallyDisconnectedSpace D] :
    HasCountableDispersionSet (S2MillerRefinements.MillerAttach hCH D) := by
  let S : Set (S2MillerRefinements.MillerAttach hCH D) :=
    S2MillerRefinements.MillerAttach.old ''
      {z : S2MillerRefinements.Punctured hCH | z.val.val ∈ MillerCH.seed}
  refine ⟨S, ?_, ?_⟩
  · have hinj : Function.Injective (fun z : S2MillerRefinements.Punctured hCH ↦ z.val.val) :=
      fun _ _ h ↦ Subtype.ext (Subtype.ext h)
    exact (MillerCH.seed_countable.preimage hinj).image _
  · intro C hCsub hCconn x hx y hy
    by_contra hne
    have hCnot : ¬C.Subsingleton := fun hs ↦ hne (hs hx hy)
    by_cases hproj_sub : (S2MillerRefinements.MillerAttach.proj '' C).Subsingleton
    · have hfib : C ⊆ S2MillerRefinements.MillerAttach.proj ⁻¹'
          {S2MillerRefinements.MillerAttach.proj x} := fun z hz ↦
        hproj_sub ⟨z, hz, rfl⟩ ⟨x, hx, rfl⟩
      exact hne (S2MillerRefinements.MillerAttach.isTotallyDisconnected_proj_fiber
        (S2MillerRefinements.MillerAttach.proj x) C hfib hCconn hx hy)
    · have hproj_conn : IsPreconnected (S2MillerRefinements.MillerAttach.proj '' C) :=
        hCconn.image _ S2MillerRefinements.MillerAttach.continuous_proj.continuousOn
      obtain ⟨m, ⟨⟨z, hzC, rfl⟩, -⟩, hmseed⟩ :=
        S2MillerRefinements.exists_inter_seed_of_preconnected hCH hproj_conn hproj_sub
          hproj_conn hproj_sub
      cases z with
      | rem d => exact S2MillerRefinements.millerOffSeedPoint_notMem_seed hCH hmseed
      | old u => exact hCsub hzC ⟨u, hmseed, rfl⟩

end MillerAttachHelpers

namespace MillerTodorcevicStrongS

/-- `MillerTodorcevicStrongS` is first countable. -/
theorem firstCountableTopology (hCH : continuum.{0} = aleph 1) :
    FirstCountableTopology (S2MillerRefinements.MillerTodorcevicStrongS hCH) := by
  let _ : FirstCountableTopology (S2MillerRefinements.TodorcevicStrongSCH hCH) :=
    inferInstanceAs (FirstCountableTopology TodorcevicStrongSSpace)
  exact millerAttach_firstCountableTopology

/-- `MillerTodorcevicStrongS` has a countable dispersion set. -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet (S2MillerRefinements.MillerTodorcevicStrongS hCH) :=
  millerAttach_hasCountableDispersionSet

/-- `MillerTodorcevicStrongS` is not pseudocompact. -/
theorem not_pseudocompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬PseudocompactSpace (S2MillerRefinements.MillerTodorcevicStrongS hCH) :=
  millerAttach_not_pseudocompactSpace

/-- `MillerTodorcevicStrongS` is separable. -/
theorem separableSpace (hCH : continuum.{0} = aleph 1) :
    SeparableSpace (S2MillerRefinements.MillerTodorcevicStrongS hCH) :=
  millerAttach_separableSpace

end MillerTodorcevicStrongS

namespace MillerTwoLimit

/-- `MillerTwoLimit` is not coherent. -/
theorem not_coherentSpace (hCH : continuum.{0} = aleph 1) :
    ¬CoherentSpace (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) := by
  let _ : T1Space (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) :=
    T1NonLocallyConnectedBiconnected.MillerTwoLimit.t1Space hCH
  exact not_coherentSpace_of_isClosedEmbedding
    S2MillerRefinements.MillerAttach.isClosedEmbedding_rem
    twoLimitSequence_not_coherentSpace

/-- `MillerTwoLimit` has a countable dispersion set. -/
theorem hasCountableDispersionSet (hCH : continuum.{0} = aleph 1) :
    HasCountableDispersionSet (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) :=
  millerAttach_hasCountableDispersionSet

/-- `MillerTwoLimit` is not pseudocompact. -/
theorem not_pseudocompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬PseudocompactSpace (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) :=
  millerAttach_not_pseudocompactSpace

/-- `MillerTwoLimit` is second countable. -/
theorem secondCountableTopology (hCH : continuum.{0} = aleph 1) :
    SecondCountableTopology (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) :=
  millerAttach_secondCountableTopology

/-- `MillerTwoLimit` is not σ-compact. -/
theorem not_sigmaCompactSpace (hCH : continuum.{0} = aleph 1) :
    ¬SigmaCompactSpace (T1NonLocallyConnectedBiconnected.MillerTwoLimit hCH) := by
  let _ : Nonempty TwoLimitSequence := ⟨TwoLimitSequence.lim false⟩
  exact millerAttach_not_sigmaCompactSpace

end MillerTwoLimit

namespace MillerNyikosTwoLimitBlowUp

open OrdinalCombinatorics

/-- `MillerNyikosTwoLimitBlowUp` has cardinality continuum. -/
theorem cardinality_eq_continuum (hdiam : Diamond) :
    #(T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) = 𝔠 := by
  have hCH := hdiam.continuum_hypothesis
  apply le_antisymm
  · have hEx : ∀ z : T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam,
        z.val.1 = MillerConeBlowUp.basePt hCH →
        ∃ d : NyikosDowker.Space hdiam ⊕ TwoLimitSequence, z.val.2 = UniformCone.base d := by
      intro z hz
      rcases z.property with ⟨h1, _⟩ | ⟨_, d, hd⟩
      · exact (h1 hz).elim
      · exact ⟨d, hd⟩
    let f : T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam →
        MillerBiconnectedSet ⊕ (NyikosDowker.Space hdiam ⊕ TwoLimitSequence) := fun z ↦
      if h : z.val.1 = MillerConeBlowUp.basePt hCH then Sum.inr (hEx z h).choose
      else Sum.inl z.val.1
    have hfinj : Function.Injective f := by
      intro a b hab
      by_cases ha : a.val.1 = MillerConeBlowUp.basePt hCH <;>
        by_cases hb : b.val.1 = MillerConeBlowUp.basePt hCH
      · simp only [f, dite_eq_left ha, dite_eq_left hb, Sum.inr.injEq] at hab
        have ha2 : a.val.2 = UniformCone.base (hEx a ha).choose := (hEx a ha).choose_spec
        have hb2 : b.val.2 = UniformCone.base (hEx b hb).choose := (hEx b hb).choose_spec
        exact Subtype.ext (Prod.ext (ha.trans hb.symm) (ha2.trans (hab ▸ hb2.symm)))
      · simp only [dite_eq_left ha, dite_eq_right hb, reduceCtorEq, f] at hab
      · simp only [dite_eq_right ha, dite_eq_left hb, reduceCtorEq, f] at hab
      · simp only [f, dite_eq_right ha, dite_eq_right hb, Sum.inl.injEq] at hab
        rcases a.property with ⟨_, ha2⟩ | ⟨ha1, _⟩
        · rcases b.property with ⟨_, hb2⟩ | ⟨hb1, _⟩
          · exact Subtype.ext (Prod.ext hab (ha2.trans (hab ▸ hb2.symm)))
          · exact (hb hb1).elim
        · exact (ha ha1).elim
    have hle1 : #(T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) ≤
        #MillerBiconnectedSet + (#(NyikosDowker.Space hdiam) + #TwoLimitSequence) := by
      calc #(T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam)
          ≤ #(MillerBiconnectedSet ⊕ (NyikosDowker.Space hdiam ⊕ TwoLimitSequence)) :=
            Cardinal.mk_le_of_injective hfinj
        _ = #MillerBiconnectedSet + (#(NyikosDowker.Space hdiam) + #TwoLimitSequence) := by
            simp only [mk_sum, lift_eq_id, id_eq, add_mk_eq_max]
    have hM : #MillerBiconnectedSet ≤ 𝔠 := by
      have h1 : #MillerBiconnectedSet ≤ #(ℝ × ℝ) :=
        Cardinal.mk_le_of_injective (Subtype.val_injective.comp Subtype.val_injective)
      simpa only [ge_iff_le, mk_prod, lift_eq_id, mk_real, id_eq,
          Cardinal.mul_eq_self aleph0_le_continuum] using h1
    have hN : #(NyikosDowker.Space hdiam) ≤ 𝔠 :=
      (NyikosDowker.cardinal_space_continuum hdiam).le
    have hT : #TwoLimitSequence ≤ 𝔠 := Cardinal.mk_le_aleph0.trans aleph0_le_continuum
    exact hle1.trans (Cardinal.add_le_of_le aleph0_le_continuum hM
      (Cardinal.add_le_of_le aleph0_le_continuum hN hT))
  · have hinj : Function.Injective
        (MillerConeBlowUp.fibre (hCH := hCH)
          (D := NyikosDowker.Space hdiam ⊕ TwoLimitSequence) ∘ Sum.inl) :=
      MillerConeBlowUp.isClosedEmbedding_fibre.injective.comp Sum.inl_injective
    calc 𝔠 = #(NyikosDowker.Space hdiam) := (NyikosDowker.cardinal_space_continuum hdiam).symm
      _ ≤ #(T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) :=
        Cardinal.mk_le_of_injective hinj

/-- `MillerNyikosTwoLimitBlowUp` is not coherent. -/
theorem not_coherentSpace (hdiam : Diamond) :
    ¬CoherentSpace (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) := by
  let _ : T1Space (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) :=
    T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp.t1Space hdiam
  have hf : IsClosedEmbedding
      (MillerConeBlowUp.fibre (hCH := hdiam.continuum_hypothesis)
        (D := NyikosDowker.Space hdiam ⊕ TwoLimitSequence) ∘ Sum.inr) :=
    MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inr
  exact not_coherentSpace_of_isClosedEmbedding hf twoLimitSequence_not_coherentSpace

/-- `MillerNyikosTwoLimitBlowUp` is first countable. -/
theorem firstCountableTopology (hdiam : Diamond) :
    FirstCountableTopology (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) :=
  SwingleMillerMainClosures.millerConeBlowUp_firstCountableTopology

/-- `MillerNyikosTwoLimitBlowUp` has a countable dispersion set. -/
theorem hasCountableDispersionSet (hdiam : Diamond) :
    HasCountableDispersionSet
      (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) := by
  let _ : TotallyDisconnectedSpace (NyikosDowker.Space hdiam ⊕ TwoLimitSequence) :=
    totallyDisconnectedSpace_sum_iff.mpr ⟨inferInstance, inferInstance⟩
  exact SwingleMillerMainClosures.millerConeBlowUp_hasCountableDispersionSet

/-- `MillerNyikosTwoLimitBlowUp` is not Lindelöf. -/
theorem not_lindelofSpace (hdiam : Diamond) :
    ¬LindelofSpace (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) := by
  have hf : IsClosedEmbedding
      (MillerConeBlowUp.fibre (hCH := hdiam.continuum_hypothesis)
        (D := NyikosDowker.Space hdiam ⊕ TwoLimitSequence) ∘ Sum.inl) :=
    MillerConeBlowUp.isClosedEmbedding_fibre.comp IsClosedEmbedding.inl
  exact SwingleMillerMainClosures.not_lindelofSpace_of_isClosedEmbedding hf
    (SwingleMillerMainClosures.not_lindelofSpace_nyikos hdiam)

/-- `MillerNyikosTwoLimitBlowUp` is not pseudocompact. -/
theorem not_pseudocompactSpace (hdiam : Diamond) :
    ¬PseudocompactSpace (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) :=
  SwingleMillerMainClosures.millerConeBlowUp_not_pseudocompactSpace

/-- `MillerNyikosTwoLimitBlowUp` is separable. -/
theorem separableSpace (hdiam : Diamond) :
    SeparableSpace (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) :=
  SwingleMillerMainClosures.millerConeBlowUp_separableSpace

/-- `MillerNyikosTwoLimitBlowUp` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace (hdiam : Diamond) :
    ¬WeaklyLocallyCompactSpace
      (T1NonLocallyConnectedBiconnected.MillerNyikosTwoLimitBlowUp hdiam) := by
  intro hwlc
  have hCH := hdiam.continuum_hypothesis
  let p₀ : MillerPlane.carrier := (MillerConeBlowUp.basePt hCH).val
  have hopen_punct : IsOpen (millerBiconnectedSet \ {p₀}) := by
    rw [isOpen_iff_mem_nhds]
    intro q ⟨hqM, hqne⟩
    have hxne : (⟨q, hqM⟩ : MillerBiconnectedSet) ≠ MillerConeBlowUp.basePt hCH :=
      fun h ↦ hqne (congrArg Subtype.val h)
    let gx := MillerConeBlowUp.graph (hCH := hCH)
      (D := NyikosDowker.Space hdiam ⊕ TwoLimitSequence) ⟨⟨q, hqM⟩, hxne⟩
    obtain ⟨K, hKcomp, hKmem⟩ := hwlc.exists_compact_mem_nhds gx
    let K' : Set MillerPlane.carrier := (Subtype.val ∘ Prod.fst ∘ Subtype.val) '' K
    have hK'comp : IsCompact K' :=
      hKcomp.image (continuous_subtypeVal.comp (continuous_fst.comp continuous_subtypeVal))
    have hK'cl : IsClosed K' := hK'comp.isClosed
    have hK'sub : K' ⊆ millerBiconnectedSet := by
      rintro _ ⟨z, _, rfl⟩
      exact z.val.1.property
    obtain ⟨U, hUK, hUo, hgxU⟩ := mem_nhds_iff.mp hKmem
    have hV : IsOpen (MillerConeBlowUp.graph (hCH := hCH)
        (D := NyikosDowker.Space hdiam ⊕ TwoLimitSequence) ⁻¹' U) :=
      hUo.preimage MillerConeBlowUp.isOpenEmbedding_graph.continuous
    have hW : IsOpen (Subtype.val '' (MillerConeBlowUp.graph (hCH := hCH)
        (D := NyikosDowker.Space hdiam ⊕ TwoLimitSequence) ⁻¹' U) : Set MillerBiconnectedSet) :=
      isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap _ hV
    obtain ⟨O, hOo, hOeq⟩ := isOpen_induced_iff.mp hW
    have hqO : q ∈ O := by
      have : (⟨q, hqM⟩ : MillerBiconnectedSet) ∈ Subtype.val ⁻¹' O := by
        rw [hOeq]; exact ⟨⟨⟨q, hqM⟩, hxne⟩, hgxU, rfl⟩
      exact this
    have hOsub : O ⊆ K' := by
      have hOinter : O ∩ millerBiconnectedSet ⊆ K' := by
        rintro y ⟨hyO, hyM⟩
        have hyW : (⟨y, hyM⟩ : MillerBiconnectedSet) ∈ Subtype.val ⁻¹' O := hyO
        rw [hOeq] at hyW
        obtain ⟨⟨u, hune⟩, huU, hueq⟩ := hyW
        exact ⟨MillerConeBlowUp.graph ⟨u, hune⟩, hUK huU, congrArg Subtype.val hueq⟩
      have hOcl : O ⊆ closure (O ∩ millerBiconnectedSet) := by
        intro y hyO
        rw [mem_closure_iff]
        intro V' hV'o hyV'
        obtain ⟨z, hzVO, hzM⟩ := dense_iff_inter_open.mp (MillerBiconnectedSet.dense hCH)
          (V' ∩ O) (hV'o.inter hOo) ⟨y, hyV', hyO⟩
        exact ⟨z, hzVO.1, hzVO.2, hzM⟩
      calc O ⊆ closure (O ∩ millerBiconnectedSet) := hOcl
        _ ⊆ closure K' := closure_mono hOinter
        _ = K' := hK'cl.closure_eq
    refine mem_nhds_iff.mpr ⟨O \ {p₀}, fun y hy ↦ ⟨hK'sub (hOsub hy.1), hy.2⟩,
      hOo.sdiff isClosed_singleton, ⟨hqO, hqne⟩⟩
  have hgd : IsGδ millerBiconnectedSet := by
    have heq : millerBiconnectedSet =
        ⋂ n : ℕ, (millerBiconnectedSet \ {p₀}) ∪ Metric.ball p₀ (1 / ((n : ℝ) + 1)) := by
      ext q
      simp only [mem_iInter, mem_union, Set.mem_sdiff, mem_singleton_iff, Metric.mem_ball]
      constructor
      · intro hq n
        by_cases hqp : q = p₀
        · subst hqp; exact Or.inr (by rw [dist_self]; positivity)
        · exact Or.inl ⟨hq, hqp⟩
      · intro hall
        by_cases hqp : q = p₀
        · subst hqp; exact (MillerConeBlowUp.basePt hCH).property
        · obtain ⟨n, hn⟩ := exists_nat_one_div_lt (dist_pos.mpr hqp)
          rcases hall n with ⟨hq, _⟩ | hlt
          · exact hq
          · exact (not_lt.mpr hn.le hlt).elim
    rw [heq]
    exact IsGδ.iInter_of_isOpen fun n ↦ hopen_punct.union Metric.isOpen_ball
  have : CompactSpace MillerPlane.carrier :=
    isCompact_iff_compactSpace.mp MillerPlane.isCompact_carrier
  have : IsCompletelyMetrizableSpace MillerBiconnectedSet :=
    hgd.isCompletelyMetrizableSpace
  exact MillerBiconnectedSet.not_isCompletelyMetrizableSpace hCH this

end MillerNyikosTwoLimitBlowUp

/-! ### 4. `DispersionCantorChain`, `AttachedDispersionCantorChain`, `UltrafilterCantorChain` -/

namespace DispersionCantorChain

/-- `DispersionCantorChain` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace DispersionCantorChain := by
  intro h
  let c₀ : ℕ → Bool := fun _ ↦ false
  let K₁ : Set DispersionCantorChain :=
    DispersionCantorChain.apexStar \ {DispersionCantorChain.layer 0 c₀}
  let K₂ : Set DispersionCantorChain := DispersionCantorChain.evenLayer 0
  have hK₁ : IsCompact K₁ := isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ by
      classical
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov ⟨Or.inl rfl, by simp⟩)
    have hfin : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ U i₀}.Finite :=
      (hUo i₀).2.1 hi₀
    let F : Set DispersionCantorChain :=
      DispersionCantorChain.layer 0 '' ({c | DispersionCantorChain.layer 0 c ∉ U i₀} \ {c₀})
    have hFcomp : IsCompact F := ((hfin.subset sdiff_subset).image _).isCompact
    obtain ⟨t, ht⟩ := hFcomp.elim_finite_subcover U hUo (by
      rintro x ⟨c, hc, rfl⟩
      exact hUcov ⟨Or.inr ⟨c, rfl⟩, fun heq ↦ hc.2 (DispersionCantorChain.layer.inj heq).2⟩)
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx.1 with rfl | ⟨c, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hcU : DispersionCantorChain.layer 0 c ∈ U i₀
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hcU⟩
      · have hcne : c ≠ c₀ := fun heq ↦ hx.2 (congrArg _ heq)
        obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨c, ⟨hcU, hcne⟩, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
  have hK₂ : IsCompact K₂ := by
    change IsCompact (range (DispersionCantorChain.layer 0))
    rw [← image_univ]
    exact isCompact_univ.image (DispersionCantorChain.continuous_layer 0)
  have hinter : IsCompact (K₁ ∩ K₂) :=
    h.isCompact_inter K₁ K₂ hK₁ (isSaturated_of_t1Space K₁) hK₂ (isSaturated_of_t1Space K₂)
  have heq : K₁ ∩ K₂ = DispersionCantorChain.layer 0 '' ({c₀}ᶜ : Set (ℕ → Bool)) := by
    ext x
    simp only [K₁, K₂, DispersionCantorChain.apexStar, DispersionCantorChain.evenLayer,
      mem_inter_iff, Set.mem_sdiff, mem_singleton_iff, mem_range, mem_image, mem_compl_iff]
    constructor
    · rintro ⟨⟨_, hne⟩, c, rfl⟩
      exact ⟨c, fun h ↦ hne (congrArg _ h), rfl⟩
    · rintro ⟨c, hne, rfl⟩
      exact ⟨⟨Or.inr ⟨c, rfl⟩, fun h ↦ hne (DispersionCantorChain.layer.inj h).2⟩, c, rfl⟩
  rw [heq] at hinter
  have hemb : IsOpenEmbedding (DispersionCantorChain.layer 0) := by
    refine .of_continuous_injective_isOpenMap (DispersionCantorChain.continuous_layer 0)
      (fun _ _ h ↦ (DispersionCantorChain.layer.inj h).2) fun W hWo ↦ ?_
    refine ⟨fun m ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun _ _ ⟨_, _, h⟩ ↦ by
      have := (DispersionCantorChain.layer.inj h).1; omega⟩
    by_cases hm : m = 0
    · subst hm
      have : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈
          DispersionCantorChain.layer 0 '' W} = W := by ext c; simp only [mem_image,
              DispersionCantorChain.layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
      rw [this]; exact hWo
    · have : {c : ℕ → Bool | DispersionCantorChain.layer m c ∈
          DispersionCantorChain.layer 0 '' W} = ∅ := by
        ext c; simp only [mem_ofPred_eq, mem_image, DispersionCantorChain.layer.injEq,
          mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hm h.2.1.symm
      rw [this]; exact isOpen_empty
  exact cantor_not_isCompact_compl_singleton c₀ (hemb.isInducing.isCompact_iff.mpr hinter)

/-- `DispersionCantorChain` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology DispersionCantorChain := by
  intro hfc
  let _ : Uncountable (ℕ → Bool) := uncountable_cantor
  obtain ⟨U, hU⟩ := exists_antitone_basis (𝓝 DispersionCantorChain.apex)
  have hfin : ∀ n : ℕ, {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ U n}.Finite := fun n ↦ by
    obtain ⟨V, hVU, hVo, hapV⟩ := mem_nhds_iff.mp (hU.mem n)
    exact (hVo.2.1 hapV).subset fun c hc hcV ↦ hc (hVU hcV)
  have hcnt : (⋃ n : ℕ, {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ U n}).Countable :=
    countable_iUnion fun n ↦ (hfin n).countable
  have hex : ∃ c₀ : ℕ → Bool, ∀ n : ℕ, DispersionCantorChain.layer 0 c₀ ∈ U n := by
    by_contra hall
    push Not at hall
    have : (univ : Set (ℕ → Bool)).Countable := hcnt.mono fun c _ ↦ mem_iUnion.mpr (hall c)
    exact not_countable_univ this
  obtain ⟨c₀, hc₀⟩ := hex
  have hnhds : ({DispersionCantorChain.layer 0 c₀}ᶜ : Set DispersionCantorChain) ∈
      𝓝 DispersionCantorChain.apex :=
    isClosed_singleton.isOpen_compl.mem_nhds (by simp)
  obtain ⟨n, hn⟩ := hU.mem_iff.mp hnhds
  exact hn (hc₀ n) rfl

/-- `DispersionCantorChain` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace DispersionCantorChain := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨fun _ ↦ x, fun _ ↦ hxA, tendsto_const_nhds⟩
  cases x with
  | apex =>
    have hinf : ({c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈ A}).Infinite := by
      intro hfin
      let U : Set DispersionCantorChain :=
        DispersionCantorChain.apexStar \ (DispersionCantorChain.layer 0 ''
          {c | DispersionCantorChain.layer 0 c ∈ A})
      have hUo : IsOpen U :=
        DispersionCantorChain.isOpen_apexStar.sdiff (hfin.image _).isClosed
      have hapU : DispersionCantorChain.apex ∈ U := ⟨Or.inl rfl, fun ⟨_, _, h⟩ ↦ by cases h⟩
      obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx U hUo hapU
      rcases hyU.1 with rfl | ⟨c, rfl⟩
      · exact hxA hyA
      · exact hyU.2 ⟨c, hyA, rfl⟩
    let f : ℕ ↪ ↥{c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈ A} := hinf.natEmbedding
    refine ⟨fun n ↦ DispersionCantorChain.layer 0 (f n).val, fun n ↦ (f n).property, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hapU
    have hfin : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ U}.Finite := hUo.2.1 hapU
    have hpre_fin : {n : ℕ | DispersionCantorChain.layer 0 (f n).val ∉ U}.Finite :=
      hfin.preimage (fun a b _ _ hab ↦ f.injective (Subtype.ext hab))
    obtain ⟨N, hN⟩ := hpre_fin.bddAbove.imp fun N hN ↦ (show ∀ n ≥ N + 1,
      DispersionCantorChain.layer 0 (f n).val ∈ U from fun n hn ↦ by
        by_contra hnot
        have : n ≤ N := hN hnot
        omega)
    exact eventually_atTop.mpr ⟨N + 1, hN⟩
  | layer m c =>
    -- Every `layer m c` has a countable neighbourhood base, so `FirstCountableTopology` at `x`.
    obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 c)
    rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have heq : k + k = 2 * k := by ring
      rw [heq] at hx ⊢
      have hpick : ∀ n : ℕ, ∃ y ∈ A, y ∈ DispersionCantorChain.layer (2 * k) '' interior (B n) := by
        intro n
        have hUo : IsOpen (DispersionCantorChain.layer (2 * k) '' interior (B n)) := by
          refine ⟨fun j ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun _ _ ⟨_, _, h⟩ ↦ by
            have := (DispersionCantorChain.layer.inj h).1; omega⟩
          by_cases hj : j = 2 * k
          · subst hj
            have : {c' : ℕ → Bool | DispersionCantorChain.layer (2 * k) c' ∈
                DispersionCantorChain.layer (2 * k) '' interior (B n)} = interior (B n) := by
              ext c'; simp only [mem_image, DispersionCantorChain.layer.injEq, true_and,
                  exists_eq_right, ofPred_mem_eq]
            rw [this]; exact isOpen_interior
          · have : {c' : ℕ → Bool | DispersionCantorChain.layer j c' ∈
                DispersionCantorChain.layer (2 * k) '' interior (B n)} = ∅ := by
              ext c'; simp only [mem_ofPred_eq, mem_image, DispersionCantorChain.layer.injEq,
                mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hj h.2.1.symm
            rw [this]; exact isOpen_empty
        have hcB : c ∈ interior (B n) := mem_interior_iff_mem_nhds.mpr (hB.mem n)
        obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx _ hUo ⟨c, hcB, rfl⟩
        exact ⟨y, hyA, hyU⟩
      choose u huA huB using hpick
      refine ⟨u, huA, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hcU
      obtain ⟨n, hn⟩ := hB.mem_iff.mp ((hUo.1 (2 * k)).mem_nhds hcU)
      exact eventually_atTop.mpr ⟨n, fun j hj ↦ by
        obtain ⟨c', hc', heq'⟩ := huB j
        rw [← heq']
        exact hn (hB.antitone hj (interior_subset hc'))⟩
    · let V : ℕ → Set DispersionCantorChain := fun n ↦
        {z | (∃ c' ∈ interior (B n), z = DispersionCantorChain.layer (2 * k + 1) c') ∨
          (∃ c' ∈ interior (B n), c' ≠ c ∧
            (z = DispersionCantorChain.layer (2 * k) c' ∨
              z = DispersionCantorChain.layer (2 * k + 2) c'))}
      have hVo : ∀ n, IsOpen (V n) := fun n ↦ by
        refine ⟨fun j ↦ ?_, (fun h ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;> cases h),
          fun r d hd ↦ ?_⟩
        · by_cases h1 : j = 2 * k + 1
          · subst h1
            have : {c' | DispersionCantorChain.layer (2 * k + 1) c' ∈ V n} = interior (B n) := by
              ext c'; simp only [V, mem_ofPred_eq]
              constructor
              · rintro (⟨c'', hc'', h⟩ | ⟨c'', _, _, h | h⟩)
                · exact (DispersionCantorChain.layer.inj h).2 ▸ hc''
                · have := (DispersionCantorChain.layer.inj h).1; omega
                · have := (DispersionCantorChain.layer.inj h).1; omega
              · intro hc'; exact Or.inl ⟨c', hc', rfl⟩
            rw [this]; exact isOpen_interior
          · by_cases h2 : j = 2 * k ∨ j = 2 * k + 2
            · have : {c' | DispersionCantorChain.layer j c' ∈ V n} = interior (B n) \ {c} := by
                ext c'; simp only [V, mem_ofPred_eq, Set.mem_sdiff, mem_singleton_iff]
                constructor
                · rintro (⟨_, _, h⟩ | ⟨c'', hc'', hne, h | h⟩)
                  · exact (h1 (DispersionCantorChain.layer.inj h).1).elim
                  · exact (DispersionCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                  · exact (DispersionCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                · rintro ⟨hc', hne⟩
                  rcases h2 with rfl | rfl
                  · exact Or.inr ⟨c', hc', hne, Or.inl rfl⟩
                  · exact Or.inr ⟨c', hc', hne, Or.inr rfl⟩
              rw [this]; exact isOpen_interior.sdiff isClosed_singleton
            · have : {c' | DispersionCantorChain.layer j c' ∈ V n} = ∅ := by
                ext c'; simp only [V, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                rintro (⟨_, _, h⟩ | ⟨_, _, _, h | h⟩)
                · exact h1 (DispersionCantorChain.layer.inj h).1
                · exact h2 (Or.inl (DispersionCantorChain.layer.inj h).1)
                · exact h2 (Or.inr (DispersionCantorChain.layer.inj h).1)
              rw [this]; exact isOpen_empty
        · have hrk : r = k := by
            rcases hd with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;>
              (have := (DispersionCantorChain.layer.inj h).1; omega)
          subst hrk
          have hdB : d ∈ interior (B n) := by
            rcases hd with ⟨c', hc', h⟩ | ⟨_, _, _, h | h⟩
            · exact (DispersionCantorChain.layer.inj h).2 ▸ hc'
            · have := (DispersionCantorChain.layer.inj h).1; omega
            · have := (DispersionCantorChain.layer.inj h).1; omega
          by_cases hdc : d = c
          · subst hdc
            exact ⟨interior (B n), isOpen_interior, hdB, fun c' hc' hne ↦
              ⟨Or.inr ⟨c', hc', hne, Or.inl rfl⟩, Or.inr ⟨c', hc', hne, Or.inr rfl⟩⟩⟩
          · exact ⟨interior (B n) \ {c}, isOpen_interior.sdiff isClosed_singleton, ⟨hdB, hdc⟩,
              fun c' hc' _ ↦
                ⟨Or.inr ⟨c', hc'.1, hc'.2, Or.inl rfl⟩, Or.inr ⟨c', hc'.1, hc'.2, Or.inr rfl⟩⟩⟩
      have hpick : ∀ n : ℕ, ∃ y ∈ A, y ∈ V n := fun n ↦ by
        have hcV : DispersionCantorChain.layer (2 * k + 1) c ∈ V n :=
          Or.inl ⟨c, mem_interior_iff_mem_nhds.mpr (hB.mem n), rfl⟩
        obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.mp hx (V n) (hVo n) hcV
        exact ⟨y, hyA, hyV⟩
      choose u huA huV using hpick
      refine ⟨u, huA, ?_⟩
      rw [tendsto_nhds]
      intro U hUo hcU
      obtain ⟨W, hWo, hcW, hW⟩ := hUo.2.2 k c hcU
      have hW' : IsOpen ({c' | DispersionCantorChain.layer (2 * k + 1) c' ∈ U} ∩ W) :=
        (hUo.1 (2 * k + 1)).inter hWo
      obtain ⟨n, hn⟩ := hB.mem_iff.mp (hW'.mem_nhds ⟨hcU, hcW⟩)
      exact eventually_atTop.mpr ⟨n, fun j hj ↦ by
        rcases huV j with ⟨c', hc', heq'⟩ | ⟨c', hc', hne, heq' | heq'⟩
        · rw [heq']; exact (hn (hB.antitone hj (interior_subset hc'))).1
        · rw [heq']; exact (hW c' (hn (hB.antitone hj (interior_subset hc'))).2 hne).1
        · rw [heq']; exact (hW c' (hn (hB.antitone hj (interior_subset hc'))).2 hne).2⟩

/-- `DispersionCantorChain` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace DispersionCantorChain := by
  refine ⟨fun x s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.mp hs
  cases x with
  | apex =>
    let K : Set DispersionCantorChain := U ∩ DispersionCantorChain.apexStar
    have hKo : IsOpen K := hUo.inter DispersionCantorChain.isOpen_apexStar
    have hKcomp : IsCompact K := isCompact_iff_finite_subcover.mpr fun {ι} V hVo hVcov ↦ by
      classical
      obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hVcov ⟨hxU, Or.inl rfl⟩)
      have hfin : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ V i₀}.Finite :=
        (hVo i₀).2.1 hi₀
      let F : Set DispersionCantorChain :=
        DispersionCantorChain.layer 0 ''
          {c | DispersionCantorChain.layer 0 c ∈ K ∧ DispersionCantorChain.layer 0 c ∉ V i₀}
      have hFsub : {c | DispersionCantorChain.layer 0 c ∈ K ∧
          DispersionCantorChain.layer 0 c ∉ V i₀} ⊆
          {c | DispersionCantorChain.layer 0 c ∉ V i₀} := fun _ h ↦ h.2
      have hFcomp : IsCompact F := ((hfin.subset hFsub).image _).isCompact
      obtain ⟨t, ht⟩ := hFcomp.elim_finite_subcover V hVo (by
        rintro _ ⟨c, hc, rfl⟩; exact hVcov hc.1)
      refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
      rcases hy.2 with rfl | ⟨c, rfl⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
      · by_cases hcV : DispersionCantorChain.layer 0 c ∈ V i₀
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hcV⟩
        · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨c, ⟨hy, hcV⟩, rfl⟩)
          exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
    exact ⟨K, hKo.mem_nhds ⟨hxU, Or.inl rfl⟩, inter_subset_left.trans hUs, hKcomp⟩
  | layer m c =>
    rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have heq : k + k = 2 * k := by ring
      rw [heq] at hxU ⊢
      obtain ⟨W, hWclop, hcW, hWU⟩ := cantor_exists_clopen_nhds (hUo.1 (2 * k)) hxU
      let K : Set DispersionCantorChain := DispersionCantorChain.layer (2 * k) '' W
      have hKo : IsOpen K := by
        refine ⟨fun j ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun _ _ ⟨_, _, h⟩ ↦ by
          have := (DispersionCantorChain.layer.inj h).1; omega⟩
        by_cases hj : j = 2 * k
        · subst hj
          have : {c' | DispersionCantorChain.layer (2 * k) c' ∈ K} = W := by ext c'; simp only [
              mem_image, DispersionCantorChain.layer.injEq, true_and, exists_eq_right,
              ofPred_mem_eq, K]
          rw [this]; exact hWclop.isOpen
        · have : {c' | DispersionCantorChain.layer j c' ∈ K} = ∅ := by
            ext c'; simp only [K, mem_ofPred_eq, mem_image, DispersionCantorChain.layer.injEq,
              mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hj h.2.1.symm
          rw [this]; exact isOpen_empty
      have hKcomp : IsCompact K :=
        hWclop.isClosed.isCompact.image (DispersionCantorChain.continuous_layer (2 * k))
      refine ⟨K, hKo.mem_nhds ⟨c, hcW, rfl⟩, ?_, hKcomp⟩
      rintro _ ⟨c', hc', rfl⟩
      exact hUs (hWU hc')
    · obtain ⟨W₁, hW₁o, hcW₁, hW₁⟩ := hUo.2.2 k c hxU
      have hW₀o : IsOpen ({c' | DispersionCantorChain.layer (2 * k + 1) c' ∈ U} ∩ W₁) :=
        (hUo.1 (2 * k + 1)).inter hW₁o
      obtain ⟨W, hWclop, hcW, hWsub⟩ := cantor_exists_clopen_nhds hW₀o ⟨hxU, hcW₁⟩
      let K : Set DispersionCantorChain :=
        {z | (∃ c' ∈ W, z = DispersionCantorChain.layer (2 * k + 1) c') ∨
          (∃ c' ∈ W, c' ≠ c ∧
            (z = DispersionCantorChain.layer (2 * k) c' ∨
              z = DispersionCantorChain.layer (2 * k + 2) c'))}
      have hKo : IsOpen K := by
        refine ⟨fun j ↦ ?_, (fun h ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;> cases h),
          fun r d hd ↦ ?_⟩
        · by_cases h1 : j = 2 * k + 1
          · subst h1
            have : {c' | DispersionCantorChain.layer (2 * k + 1) c' ∈ K} = W := by
              ext c'; simp only [K, mem_ofPred_eq]
              constructor
              · rintro (⟨c'', hc'', h⟩ | ⟨_, _, _, h | h⟩)
                · exact (DispersionCantorChain.layer.inj h).2 ▸ hc''
                · have := (DispersionCantorChain.layer.inj h).1; omega
                · have := (DispersionCantorChain.layer.inj h).1; omega
              · intro hc'; exact Or.inl ⟨c', hc', rfl⟩
            rw [this]; exact hWclop.isOpen
          · by_cases h2 : j = 2 * k ∨ j = 2 * k + 2
            · have : {c' | DispersionCantorChain.layer j c' ∈ K} = W \ {c} := by
                ext c'; simp only [K, mem_ofPred_eq, Set.mem_sdiff, mem_singleton_iff]
                constructor
                · rintro (⟨_, _, h⟩ | ⟨c'', hc'', hne, h | h⟩)
                  · exact (h1 (DispersionCantorChain.layer.inj h).1).elim
                  · exact (DispersionCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                  · exact (DispersionCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                · rintro ⟨hc', hne⟩
                  rcases h2 with rfl | rfl
                  · exact Or.inr ⟨c', hc', hne, Or.inl rfl⟩
                  · exact Or.inr ⟨c', hc', hne, Or.inr rfl⟩
              rw [this]; exact hWclop.isOpen.sdiff isClosed_singleton
            · have : {c' | DispersionCantorChain.layer j c' ∈ K} = ∅ := by
                ext c'; simp only [K, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                rintro (⟨_, _, h⟩ | ⟨_, _, _, h | h⟩)
                · exact h1 (DispersionCantorChain.layer.inj h).1
                · exact h2 (Or.inl (DispersionCantorChain.layer.inj h).1)
                · exact h2 (Or.inr (DispersionCantorChain.layer.inj h).1)
              rw [this]; exact isOpen_empty
        · have hrk : r = k := by
            rcases hd with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;>
              (have := (DispersionCantorChain.layer.inj h).1; omega)
          subst hrk
          have hdW : d ∈ W := by
            rcases hd with ⟨c', hc', h⟩ | ⟨_, _, _, h | h⟩
            · exact (DispersionCantorChain.layer.inj h).2 ▸ hc'
            · have := (DispersionCantorChain.layer.inj h).1; omega
            · have := (DispersionCantorChain.layer.inj h).1; omega
          by_cases hdc : d = c
          · subst hdc
            exact ⟨W, hWclop.isOpen, hdW, fun c' hc' hne ↦
              ⟨Or.inr ⟨c', hc', hne, Or.inl rfl⟩, Or.inr ⟨c', hc', hne, Or.inr rfl⟩⟩⟩
          · exact ⟨W \ {c}, hWclop.isOpen.sdiff isClosed_singleton, ⟨hdW, hdc⟩,
              fun c' hc' _ ↦
                ⟨Or.inr ⟨c', hc'.1, hc'.2, Or.inl rfl⟩, Or.inr ⟨c', hc'.1, hc'.2, Or.inr rfl⟩⟩⟩
      have hKcomp : IsCompact K := isCompact_iff_finite_subcover.mpr fun {ι} V hVo hVcov ↦ by
        classical
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hVcov (Or.inl ⟨c, hcW, rfl⟩))
        obtain ⟨W₂, hW₂o, hcW₂, hW₂⟩ := (hVo i₀).2.2 k c hi₀
        have hW₃o : IsOpen ({c' | DispersionCantorChain.layer (2 * k + 1) c' ∈ V i₀} ∩ W₂) :=
          ((hVo i₀).1 (2 * k + 1)).inter hW₂o
        obtain ⟨W₃, hW₃clop, hcW₃, hW₃sub⟩ := cantor_exists_clopen_nhds hW₃o ⟨hi₀, hcW₂⟩
        let R : Set (ℕ → Bool) := W \ W₃
        have hRcomp : IsCompact R := (hWclop.isClosed.inter hW₃clop.isOpen.isClosed_compl).isCompact
        have hKrem_comp : IsCompact
            (DispersionCantorChain.layer (2 * k + 1) '' R ∪
              DispersionCantorChain.layer (2 * k) '' R ∪
              DispersionCantorChain.layer (2 * k + 2) '' R) :=
          ((hRcomp.image (DispersionCantorChain.continuous_layer (2 * k + 1))).union
            (hRcomp.image (DispersionCantorChain.continuous_layer (2 * k)))).union
            (hRcomp.image (DispersionCantorChain.continuous_layer (2 * k + 2)))
        have hKrem_sub : DispersionCantorChain.layer (2 * k + 1) '' R ∪
            DispersionCantorChain.layer (2 * k) '' R ∪
            DispersionCantorChain.layer (2 * k + 2) '' R ⊆ ⋃ i, V i := by
          rintro z ((⟨c', hc'R, rfl⟩ | ⟨c', hc'R, rfl⟩) | ⟨c', hc'R, rfl⟩)
          · exact hVcov (Or.inl ⟨c', hc'R.1, rfl⟩)
          · exact hVcov (Or.inr ⟨c', hc'R.1, fun h ↦ hc'R.2 (h ▸ hcW₃), Or.inl rfl⟩)
          · exact hVcov (Or.inr ⟨c', hc'R.1, fun h ↦ hc'R.2 (h ▸ hcW₃), Or.inr rfl⟩)
        obtain ⟨t, ht⟩ := hKrem_comp.elim_finite_subcover V hVo hKrem_sub
        refine ⟨insert i₀ t, fun z hz ↦ ?_⟩
        rcases hz with ⟨c', hc'W, rfl⟩ | ⟨c', hc'W, hne, rfl | rfl⟩
        · by_cases hc'3 : c' ∈ W₃
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, (hW₃sub hc'3).1⟩
          · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht (Or.inl (Or.inl ⟨c', ⟨hc'W, hc'3⟩, rfl⟩)))
            exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
        · by_cases hc'3 : c' ∈ W₃
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, (hW₂ c' (hW₃sub hc'3).2 hne).1⟩
          · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht (Or.inl (Or.inr ⟨c', ⟨hc'W, hc'3⟩, rfl⟩)))
            exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
        · by_cases hc'3 : c' ∈ W₃
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, (hW₂ c' (hW₃sub hc'3).2 hne).2⟩
          · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht (Or.inr ⟨c', ⟨hc'W, hc'3⟩, rfl⟩))
            exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      refine ⟨K, hKo.mem_nhds (Or.inl ⟨c, hcW, rfl⟩), ?_, hKcomp⟩
      rintro z (⟨c', hc'W, rfl⟩ | ⟨c', hc'W, hne, rfl | rfl⟩)
      · exact hUs (hWsub hc'W).1
      · exact hUs (hW₁ c' (hWsub hc'W).2 hne).1
      · exact hUs (hW₁ c' (hWsub hc'W).2 hne).2

/-- `DispersionCantorChain` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace :
    LocallyRelativelyCompactSpace DispersionCantorChain := by
  have hcomp_init : ∀ B : ℕ, IsCompact
      ({DispersionCantorChain.apex} ∪ ⋃ m ∈ Finset.range (B + 1),
        range (DispersionCantorChain.layer m)) := fun B ↦
    isCompact_singleton.union (Finset.isCompact_biUnion _ fun m _ ↦ by
      rw [← image_univ]; exact isCompact_univ.image (DispersionCantorChain.continuous_layer m))
  have hcl_sub : ∀ (U : Set DispersionCantorChain) (B : ℕ),
      (∀ y ∈ U, y = DispersionCantorChain.apex ∨
        ∃ m ≤ B, ∃ c, y = DispersionCantorChain.layer m c) →
      closure U ⊆ {DispersionCantorChain.apex} ∪ ⋃ m ∈ Finset.range (B + 3),
        range (DispersionCantorChain.layer m) := fun U B hB y hy ↦ by
    cases y with
    | apex => exact Or.inl rfl
    | layer m c =>
      by_cases hm : m < B + 3
      · exact Or.inr (mem_biUnion (Finset.mem_range.mpr hm) ⟨c, rfl⟩)
      · exfalso
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · have heq : k + k = 2 * k := by ring
          rw [heq] at hy hm
          obtain ⟨z, hzE, hzU⟩ := mem_closure_iff.mp hy
            (DispersionCantorChain.evenLayer k) (DispersionCantorChain.isOpen_evenLayer k) ⟨c, rfl⟩
          obtain ⟨c', rfl⟩ := hzE
          rcases hB _ hzU with h | ⟨m', hm', _, h⟩
          · cases h
          · have := (DispersionCantorChain.layer.inj h).1; omega
        · obtain ⟨z, hzO, hzU⟩ := mem_closure_iff.mp hy
            (DispersionCantorChain.oddStar k) (DispersionCantorChain.isOpen_oddStar k)
            ⟨c, Or.inr (Or.inl rfl)⟩
          rcases hzO with ⟨c', rfl | rfl | rfl⟩ <;>
            (rcases hB _ hzU with h | ⟨m', hm', _, h⟩; · cases h;
             · have := (DispersionCantorChain.layer.inj h).1; omega)
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | apex =>
    refine ⟨DispersionCantorChain.apexStar, DispersionCantorChain.isOpen_apexStar, Or.inl rfl,
      (hcomp_init 2).of_isClosed_subset isClosed_closure (hcl_sub _ 0 ?_)⟩
    rintro y (rfl | ⟨c, rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr ⟨0, le_rfl, c, rfl⟩
  | layer m c =>
    rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have heq : k + k = 2 * k := by ring
      rw [heq]
      refine ⟨DispersionCantorChain.evenLayer k, DispersionCantorChain.isOpen_evenLayer k, ⟨c, rfl⟩,
        (hcomp_init (2 * k + 2)).of_isClosed_subset isClosed_closure (hcl_sub _ (2 * k) ?_)⟩
      rintro _ ⟨c', rfl⟩
      exact Or.inr ⟨2 * k, le_rfl, c', rfl⟩
    · refine ⟨DispersionCantorChain.oddStar k, DispersionCantorChain.isOpen_oddStar k,
        ⟨c, Or.inr (Or.inl rfl)⟩,
        (hcomp_init (2 * k + 4)).of_isClosed_subset isClosed_closure (hcl_sub _ (2 * k + 2) ?_)⟩
      rintro _ ⟨c', rfl | rfl | rfl⟩
      · exact Or.inr ⟨2 * k, by omega, c', rfl⟩
      · exact Or.inr ⟨2 * k + 1, by omega, c', rfl⟩
      · exact Or.inr ⟨2 * k + 2, le_rfl, c', rfl⟩

/-- `DispersionCantorChain` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set DispersionCantorChain) := by
  have hemb : IsOpenEmbedding (DispersionCantorChain.layer 0) := by
    refine .of_continuous_injective_isOpenMap (DispersionCantorChain.continuous_layer 0)
      (fun _ _ h ↦ (DispersionCantorChain.layer.inj h).2) fun W hWo ↦ ?_
    refine ⟨fun m ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun _ _ ⟨_, _, h⟩ ↦ by
      have := (DispersionCantorChain.layer.inj h).1; omega⟩
    by_cases hm : m = 0
    · subst hm
      have : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈
          DispersionCantorChain.layer 0 '' W} = W := by ext c; simp only [mem_image,
              DispersionCantorChain.layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
      rw [this]; exact hWo
    · have : {c : ℕ → Bool | DispersionCantorChain.layer m c ∈
          DispersionCantorChain.layer 0 '' W} = ∅ := by
        ext c; simp only [mem_ofPred_eq, mem_image, DispersionCantorChain.layer.injEq,
          mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hm h.2.1.symm
      rw [this]; exact isOpen_empty
  exact not_isMeagre_univ_of_open_baire hemb

/-- `DispersionCantorChain` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace DispersionCantorChain := by
  intro hsr
  let c₀ : ℕ → Bool := fun _ ↦ false
  let U : Set DispersionCantorChain :=
    DispersionCantorChain.apexStar \ {DispersionCantorChain.layer 0 c₀}
  have hUo : IsOpen U := DispersionCantorChain.isOpen_apexStar.sdiff isClosed_singleton
  have hapU : DispersionCantorChain.apex ∈ U := ⟨Or.inl rfl, by simp⟩
  obtain ⟨V, hVreg, hapV, hVU⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open hapU hUo
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hfin : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ V}.Finite := hVo.2.1 hapV
  have hcl_layer0 : DispersionCantorChain.layer 0 c₀ ∈ closure V := by
    rw [mem_closure_iff]
    intro W hWo hc₀W
    have hinf : ({c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈ W}).Infinite := by
      intro hf
      have hopen : IsOpen ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \
          ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \ {c₀})) :=
        (hWo.1 0).sdiff (hf.subset sdiff_subset).isClosed
      have hsing : {c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \
          ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \ {c₀}) = {c₀} := by
        ext c; simp only [Set.mem_sdiff, mem_singleton_iff]
        constructor
        · rintro ⟨hcW, h⟩; by_contra hne; exact h ⟨hcW, hne⟩
        · rintro rfl; exact ⟨hc₀W, fun h ↦ h.2 rfl⟩
      rw [hsing] at hopen
      obtain ⟨I, _, hUo', hsub⟩ := isOpen_pi_iff.mp hopen c₀ rfl
      let N := I.sup id + 1
      have hN : N ∉ I := fun h ↦ by have h1 := Finset.le_sup (f := id) h; dsimp at h1; omega
      let c₁ := Function.update c₀ N (!c₀ N)
      have hc₁ : c₁ = c₀ := mem_singleton_iff.mp (hsub fun i hi ↦ by
        have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
        simpa only [ne_eq, hiN, not_false_eq_true, Function.update_of_ne, c₁] using (hUo' i hi).2)
      have := congrFun hc₁ N; simp only [Function.update_self, Bool.not_eq_eq_eq_not,
          Bool.eq_not_self, c₁] at this
    obtain ⟨c, hcW, hcV⟩ := (hinf.sdiff hfin).nonempty
    exact ⟨DispersionCantorChain.layer 0 c, hcW, not_not.mp hcV⟩
  have hsub_cl : DispersionCantorChain.apexStar ⊆ closure V := by
    rintro y (rfl | ⟨c, rfl⟩)
    · exact subset_closure hapV
    · by_cases hcV : DispersionCantorChain.layer 0 c ∈ V
      · exact subset_closure hcV
      · rw [mem_closure_iff]
        intro W hWo hcW
        have hinf : ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W}).Infinite := by
          intro hf
          have hopen : IsOpen ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \
              ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \ {c})) :=
            (hWo.1 0).sdiff (hf.subset sdiff_subset).isClosed
          have hsing : {c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \
              ({c' : ℕ → Bool | DispersionCantorChain.layer 0 c' ∈ W} \ {c}) = {c} := by
            ext c'; simp only [Set.mem_sdiff, mem_singleton_iff]
            constructor
            · rintro ⟨hcW', h⟩; by_contra hne; exact h ⟨hcW', hne⟩
            · rintro rfl; exact ⟨hcW, fun h ↦ h.2 rfl⟩
          rw [hsing] at hopen
          obtain ⟨I, _, hUo', hsub⟩ := isOpen_pi_iff.mp hopen c rfl
          let N := I.sup id + 1
          have hN : N ∉ I := fun h ↦ by have h1 := Finset.le_sup (f := id) h; dsimp at h1; omega
          let c₁ := Function.update c N (!c N)
          have hc₁ : c₁ = c := mem_singleton_iff.mp (hsub fun i hi ↦ by
            have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
            simpa [c₁, hiN] using (hUo' i hi).2)
          have := congrFun hc₁ N; simp only [Function.update_self, Bool.not_eq_eq_eq_not,
              Bool.eq_not_self, c₁] at this
        obtain ⟨c', hc'W, hc'V⟩ := (hinf.sdiff hfin).nonempty
        exact ⟨DispersionCantorChain.layer 0 c', hc'W, not_not.mp hc'V⟩
  have hmem_int : DispersionCantorChain.layer 0 c₀ ∈ interior (closure V) :=
    interior_maximal hsub_cl DispersionCantorChain.isOpen_apexStar (Or.inr ⟨c₀, rfl⟩)
  rw [hVreg] at hmem_int
  exact (hVU hmem_int).2 rfl

/-- `DispersionCantorChain` is separable. -/
theorem separableSpace : SeparableSpace DispersionCantorChain := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (ℕ → Bool)
  refine ⟨⟨⋃ m : ℕ, DispersionCantorChain.layer m '' D,
    countable_iUnion fun m ↦ hDc.image _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | apex =>
    have hfin : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ U}.Finite := hUo.2.1 hxU
    have hDinf : D.Infinite := by
      let _ : Uncountable (ℕ → Bool) := uncountable_cantor
      intro hDfin
      have hcl : IsClosed D := hDfin.isClosed
      have hD_univ : D = (Set.univ : Set (ℕ → Bool)) := by rw [← hcl.closure_eq, hDd.closure_eq]
      exact not_countable_univ (hD_univ ▸ hDfin.countable)
    obtain ⟨c, hcD, hcU⟩ := (hDinf.sdiff hfin).nonempty
    exact ⟨DispersionCantorChain.layer 0 c, not_not.mp hcU, mem_iUnion.mpr ⟨0, c, hcD, rfl⟩⟩
  | layer m c =>
    obtain ⟨c', hc'U, hc'D⟩ := dense_iff_inter_open.mp hDd _ (hUo.1 m) ⟨c, hxU⟩
    exact ⟨DispersionCantorChain.layer m c', hc'U, mem_iUnion.mpr ⟨m, c', hc'D, rfl⟩⟩

end DispersionCantorChain

namespace AttachedDispersionCantorChain

open PointAttachment

private theorem pa_base_injective {X : Type*} [TopologicalSpace X] {p : X} :
    Function.Injective (base p) := (isClosedEmbedding_base p).injective

private theorem pa_point_ne_base {X : Type*} (p x : X) :
    point p ≠ base p x := fun h ↦
  true_ne_false (congrArg (fun z : PointAttachment p ↦ z.val.2) h)

@[simp] private theorem pa_retract_base {X : Type*} (p x : X) :
    retract p (base p x) = x := rfl

@[simp] private theorem pa_retract_point {X : Type*} (p : X) :
    retract p (point p) = p := rfl

/-- `AttachedDispersionCantorChain` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace AttachedDispersionCantorChain := by
  intro h
  let p := DispersionCantorChain.apex
  let c₀ : ℕ → Bool := fun _ ↦ false
  let K₁ : Set AttachedDispersionCantorChain :=
    insert (point p)
      (base p '' (DispersionCantorChain.apexStar \ {DispersionCantorChain.layer 0 c₀}))
  let K₂ : Set AttachedDispersionCantorChain := base p '' DispersionCantorChain.evenLayer 0
  have hK₁_comp : IsCompact K₁ := by
    have hK₁0 : IsCompact (DispersionCantorChain.apexStar \ {DispersionCantorChain.layer 0 c₀}) :=
      isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ by
      classical
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov ⟨Or.inl rfl, by simp⟩)
        have hfin : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∉ U i₀}.Finite :=
          (hUo i₀).2.1 hi₀
        let F : Set DispersionCantorChain :=
          DispersionCantorChain.layer 0 '' ({c | DispersionCantorChain.layer 0 c ∉ U i₀} \ {c₀})
        have hFcomp : IsCompact F := ((hfin.subset sdiff_subset).image _).isCompact
        obtain ⟨t, ht⟩ := hFcomp.elim_finite_subcover U hUo
          (by
            rintro _ ⟨c, hc, rfl⟩
            exact hUcov ⟨Or.inr ⟨c, rfl⟩, fun heq ↦ hc.2 (DispersionCantorChain.layer.inj heq).2⟩)
        refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
        rcases hx.1 with rfl | ⟨c, rfl⟩
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hcU : DispersionCantorChain.layer 0 c ∈ U i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hcU⟩
          · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp
              (ht ⟨c, ⟨hcU, fun heq ↦ hx.2 (congrArg _ heq)⟩, rfl⟩)
            exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
    exact (isCompact_singleton).union (hK₁0.image (continuous_base p))
  have hK₁_sat : IsSaturated K₁ := by
    apply Subset.antisymm _ (subset_saturation K₁)
    intro y hy
    obtain ⟨x, hx, hxy⟩ := mem_saturation_iff.mp hy
    rcases eq_base_or_point p y with ⟨u, rfl⟩ | rfl
    · rcases hx with rfl | ⟨v, hv, rfl⟩
      · have hopen : IsOpen ({point p} : Set AttachedDispersionCantorChain) :=
          isOpen_point p
        have := (specLE_iff_forall_isOpen.mp hxy) _ hopen rfl
        exact (pa_point_ne_base p u (mem_singleton_iff.mp this).symm).elim
      · have huv : v = u := by
          by_contra hne
          have hopen : IsOpen ({base p u}ᶜ : Set AttachedDispersionCantorChain) := by
            have := (isClosedEmbedding_base p).isClosedMap _ (isClosed_singleton (x := u))
            simpa only [isOpen_compl_iff, image_singleton] using this.isOpen_compl
          have hmem := (specLE_iff_forall_isOpen.mp hxy) _ hopen
            (fun h ↦ hne (pa_base_injective h))
          exact hmem rfl
        subst huv
        exact Or.inr ⟨v, hv, rfl⟩
    · exact Or.inl rfl
  have hK₂_comp : IsCompact K₂ := by
    have h0 : IsCompact (DispersionCantorChain.evenLayer 0) := by
      rw [DispersionCantorChain.evenLayer, ← image_univ]
      exact isCompact_univ.image (DispersionCantorChain.continuous_layer 0)
    exact h0.image (continuous_base p)
  have hK₂_sat : IsSaturated K₂ := by
    apply Subset.antisymm _ (subset_saturation K₂)
    intro y hy
    obtain ⟨x, ⟨v, hv, rfl⟩, hxy⟩ := mem_saturation_iff.mp hy
    rcases eq_base_or_point p y with ⟨u, rfl⟩ | rfl
    · have huv : v = u := by
        by_contra hne
        have hopen : IsOpen ({base p u}ᶜ : Set AttachedDispersionCantorChain) := by
          have := (isClosedEmbedding_base p).isClosedMap _ (isClosed_singleton (x := u))
          simpa only [isOpen_compl_iff, image_singleton] using this.isOpen_compl
        exact (specLE_iff_forall_isOpen.mp hxy) _ hopen (fun h ↦ hne (pa_base_injective h)) rfl
      exact ⟨v, hv, huv ▸ rfl⟩
    · have hopen : IsOpen (base p '' ({p}ᶜ : Set DispersionCantorChain)) := by
        have heq : base p '' ({p}ᶜ : Set DispersionCantorChain) =
            (retract p) ⁻¹' ({p}ᶜ : Set DispersionCantorChain) := by
          ext z
          rcases eq_base_or_point p z with ⟨w, rfl⟩ | rfl
          · simp only [mem_image, mem_compl_iff, mem_singleton_iff, pa_base_injective.eq_iff,
              exists_eq_right, preimage_compl, mem_preimage, pa_retract_base]
          · simp only [mem_image, mem_compl_iff, mem_singleton_iff, mem_preimage, pa_retract_point,
              not_true_eq_false, iff_false, not_exists, not_and]
            intro _ _ h
            exact pa_point_ne_base p _ h.symm
        rw [heq]
        exact isClosed_singleton.isOpen_compl.preimage (continuous_retract p)
      have hvne : v ≠ p := by obtain ⟨c, rfl⟩ := hv; simp only [mul_zero, ne_eq, reduceCtorEq,
          not_false_eq_true, p]
      have hmem := (specLE_iff_forall_isOpen.mp hxy) _ hopen ⟨v, hvne, rfl⟩
      obtain ⟨w, _, heq⟩ := hmem
      exact (pa_point_ne_base p w heq.symm).elim
  have hinter : IsCompact (K₁ ∩ K₂) := h.isCompact_inter K₁ K₂ hK₁_comp hK₁_sat hK₂_comp hK₂_sat
  have heq : K₁ ∩ K₂ = base p '' (DispersionCantorChain.layer 0 '' ({c₀}ᶜ : Set (ℕ → Bool))) := by
    ext z
    rcases eq_base_or_point p z with ⟨u, rfl⟩ | rfl
    · simp only [K₁, K₂, mem_inter_iff, mem_insert_iff, (pa_point_ne_base p u).symm, false_or,
        mem_image, pa_base_injective.eq_iff, exists_eq_right, Set.mem_sdiff, mem_singleton_iff,
        DispersionCantorChain.apexStar, DispersionCantorChain.evenLayer, mem_range, mem_compl_iff]
      constructor
      · rintro ⟨⟨_, hne⟩, c, rfl⟩
        exact ⟨c, fun h ↦ hne (congrArg _ h), rfl⟩
      · rintro ⟨c, hne, rfl⟩
        exact ⟨⟨Or.inr ⟨c, rfl⟩, fun h ↦ hne (DispersionCantorChain.layer.inj h).2⟩, c, rfl⟩
    · constructor
      · rintro ⟨_, _, _, h⟩; exact (pa_point_ne_base p _ h.symm).elim
      · rintro ⟨_, _, h⟩; exact (pa_point_ne_base p _ h.symm).elim
  rw [heq] at hinter
  have hcomp0 : IsCompact (DispersionCantorChain.layer 0 '' ({c₀}ᶜ : Set (ℕ → Bool))) :=
    (isClosedEmbedding_base p).isInducing.isCompact_iff.mpr hinter
  have hemb : IsOpenEmbedding (DispersionCantorChain.layer 0) := by
    refine .of_continuous_injective_isOpenMap (DispersionCantorChain.continuous_layer 0)
      (fun _ _ h ↦ (DispersionCantorChain.layer.inj h).2) fun W hWo ↦ ?_
    refine ⟨fun m ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun _ _ ⟨_, _, h⟩ ↦ by
      have := (DispersionCantorChain.layer.inj h).1; omega⟩
    by_cases hm : m = 0
    · subst hm
      have : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈
          DispersionCantorChain.layer 0 '' W} = W := by ext c; simp only [mem_image,
              DispersionCantorChain.layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
      rw [this]; exact hWo
    · have : {c : ℕ → Bool | DispersionCantorChain.layer m c ∈
          DispersionCantorChain.layer 0 '' W} = ∅ := by
        ext c; simp only [mem_ofPred_eq, mem_image, DispersionCantorChain.layer.injEq,
          mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hm h.2.1.symm
      rw [this]; exact isOpen_empty
  exact cantor_not_isCompact_compl_singleton c₀ (hemb.isInducing.isCompact_iff.mpr hcomp0)

/-- `AttachedDispersionCantorChain` is not first countable. -/
theorem not_firstCountableTopology :
    ¬FirstCountableTopology AttachedDispersionCantorChain := fun _ ↦
  DispersionCantorChain.not_firstCountableTopology
    (isClosedEmbedding_base DispersionCantorChain.apex).isInducing.firstCountableTopology

/-- `AttachedDispersionCantorChain` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace AttachedDispersionCantorChain := by
  let p := DispersionCantorChain.apex
  refine ⟨fun A z hz ↦ ?_⟩
  by_cases hzA : z ∈ A
  · exact ⟨fun _ ↦ z, fun _ ↦ hzA, tendsto_const_nhds⟩
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · by_cases hpt : point p ∈ A ∧ x = p
    · rcases hpt with ⟨hptA, rfl⟩
      exact ⟨fun _ ↦ point p, fun _ ↦ hptA,
        tendsto_const_nhds.mono_right (point_specializes_base p)⟩
    · have hxcl : x ∈ closure (base p ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hxU
        by_cases hxp : x = p
        · subst hxp
          have hptnot : point p ∉ A := fun h ↦ hpt ⟨h, rfl⟩
          have hUo' : IsOpen (retract p ⁻¹' U) := hUo.preimage (continuous_retract p)
          obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.mp hz _ hUo'
            (by simpa only [mem_preimage, pa_retract_base] using hxU)
          rcases eq_base_or_point p w with ⟨y, rfl⟩ | rfl
          · exact ⟨y, by simpa only [mem_preimage, pa_retract_base] using hwU, hwA⟩
          · exact (hptnot hwA).elim
        · have hUo' : IsOpen (retract p ⁻¹' (U \ {p})) :=
            (hUo.sdiff isClosed_singleton).preimage (continuous_retract p)
          obtain ⟨w, hwU, hwA⟩ := mem_closure_iff.mp hz _ hUo'
            (by simpa [pa_retract_base] using ⟨hxU, hxp⟩)
          rcases eq_base_or_point p w with ⟨y, rfl⟩ | rfl
          · exact ⟨y, (by simpa [pa_retract_base] using hwU : y ∈ U ∧ y ≠ p).1, hwA⟩
          · exfalso; simp only [preimage_sdiff, Set.mem_sdiff, mem_preimage, pa_retract_point,
              mem_singleton_iff, not_true_eq_false, and_false] at hwU
      let _ : FrechetUrysohnSpace DispersionCantorChain := DispersionCantorChain.frechetUrysohnSpace
      have hxseq : x ∈ seqClosure (base p ⁻¹' A) := by rwa [seqClosure_eq_closure]
      obtain ⟨u, huA, hutend⟩ := hxseq
      exact ⟨base p ∘ u, huA, ((continuous_base p).tendsto x).comp hutend⟩
  · -- `point p` is isolated.
    obtain ⟨w, hw, hwA⟩ := mem_closure_iff.mp hz _ (isOpen_point p) rfl
    exact (hzA (mem_singleton_iff.mp hw ▸ hwA)).elim

/-- `AttachedDispersionCantorChain` is not limit point compact. -/
theorem not_limitPointCompact :
    ¬(∀ s : Set AttachedDispersionCantorChain, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro hlp
  have hbase : ∀ s : Set DispersionCantorChain, s.Infinite → ∃ x, AccPt x (𝓟 s) :=
    PointAttachment.limitPointCompact_base DispersionCantorChain.apex hlp
  let c₀ : ℕ → Bool := fun _ ↦ false
  let f : ℕ → DispersionCantorChain := fun n ↦ DispersionCantorChain.layer (2 * n) c₀
  have hfinj : Function.Injective f := fun a b h ↦ by
    have := (DispersionCantorChain.layer.inj h).1; omega
  obtain ⟨x, hx⟩ := hbase (range f) (Set.infinite_range_of_injective hfinj)
  cases x with
  | apex =>
    let U : Set DispersionCantorChain := DispersionCantorChain.apexStar \ {f 0}
    have hUo : IsOpen U := DispersionCantorChain.isOpen_apexStar.sdiff isClosed_singleton
    have hxU : DispersionCantorChain.apex ∈ U := ⟨Or.inl rfl, by simp [f]⟩
    obtain ⟨y, ⟨hyU, ⟨n, rfl⟩⟩, _⟩ := accPt_iff_nhds.mp hx U (hUo.mem_nhds hxU)
    rcases hyU.1 with h | ⟨_, h⟩
    · cases h
    · have hn0 : n = 0 := by have := (DispersionCantorChain.layer.inj h).1; omega
      exact hyU.2 (hn0 ▸ rfl)
  | layer m c =>
    rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
    · have heq : k + k = 2 * k := by ring
      rw [heq] at hx
      obtain ⟨y, ⟨hyU, ⟨n, rfl⟩⟩, hyne⟩ := accPt_iff_nhds.mp hx
        (DispersionCantorChain.evenLayer k)
        ((DispersionCantorChain.isOpen_evenLayer k).mem_nhds ⟨c, rfl⟩)
      obtain ⟨_, h⟩ := hyU
      have hnk : n = k := by have := (DispersionCantorChain.layer.inj h).1; omega
      by_cases hcc : c = c₀
      · exact hyne (by rw [← hnk, hcc])
      · obtain ⟨y', ⟨hy'U, ⟨n', rfl⟩⟩, _⟩ := accPt_iff_nhds.mp hx
          (DispersionCantorChain.evenLayer k \ {f k})
          (((DispersionCantorChain.isOpen_evenLayer k).sdiff isClosed_singleton).mem_nhds
            ⟨⟨c, rfl⟩, fun h' ↦ hcc (DispersionCantorChain.layer.inj h').2⟩)
        obtain ⟨_, h'⟩ := hy'U.1
        have hn'k : n' = k := by have := (DispersionCantorChain.layer.inj h').1; omega
        exact hy'U.2 (hn'k ▸ rfl)
    · let U : Set DispersionCantorChain :=
        DispersionCantorChain.oddStar k \ ({f k, f (k + 1)})
      have hUo : IsOpen U :=
        (DispersionCantorChain.isOpen_oddStar k).sdiff
          (isClosed_singleton.union isClosed_singleton)
      have hxU : DispersionCantorChain.layer (2 * k + 1) c ∈ U := by
        refine ⟨⟨c, Or.inr (Or.inl rfl)⟩, ?_⟩
        rintro (h | h) <;> (have := (DispersionCantorChain.layer.inj h).1; omega)
      obtain ⟨y, ⟨hyU, ⟨n, rfl⟩⟩, _⟩ := accPt_iff_nhds.mp hx U (hUo.mem_nhds hxU)
      rcases hyU.1 with ⟨_, h | h | h⟩
      · have hnk : n = k := by have := (DispersionCantorChain.layer.inj h).1; omega
        exact hyU.2 (Or.inl (hnk ▸ rfl))
      · have := (DispersionCantorChain.layer.inj h).1; omega
      · have hnk : n = k + 1 := by have := (DispersionCantorChain.layer.inj h).1; omega
        exact hyU.2 (Or.inr (hnk ▸ rfl))

/-- `AttachedDispersionCantorChain` is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace AttachedDispersionCantorChain := by
  let p := DispersionCantorChain.apex
  let _ : LocallyCompactSpace DispersionCantorChain := DispersionCantorChain.locallyCompactSpace
  refine ⟨fun z s hs ↦ ?_⟩
  obtain ⟨U, hUs, hUo, hzU⟩ := mem_nhds_iff.mp hs
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · by_cases hxp : x = p
    · subst hxp
      have hptU : point p ∈ U := (point_specializes_base p).mem_open hUo hzU
      obtain ⟨K₀, hK₀nhds, hK₀sub, hK₀comp⟩ :=
        LocallyCompactSpace.local_compact_nhds p _ ((hUo.preimage (continuous_base p)).mem_nhds hzU)
      let K : Set AttachedDispersionCantorChain := insert (point p) (base p '' K₀)
      have hKcomp : IsCompact K := isCompact_singleton.union (hK₀comp.image (continuous_base p))
      have hKnhds : K ∈ 𝓝 (base p p) := by
        obtain ⟨V, hVK₀, hVo, hpV⟩ := mem_nhds_iff.mp hK₀nhds
        refine mem_nhds_iff.mpr ⟨retract p ⁻¹' V, ?_, hVo.preimage (continuous_retract p),
          by simpa only [mem_preimage, pa_retract_base] using hpV⟩
        intro w hw
        rcases eq_base_or_point p w with ⟨y, rfl⟩ | rfl
        · exact Or.inr ⟨y, hVK₀ (by simpa only [mem_preimage, pa_retract_base] using hw), rfl⟩
        · exact Or.inl rfl
      refine ⟨K, hKnhds, ?_, hKcomp⟩
      rintro _ (rfl | ⟨y, hyK₀, rfl⟩)
      · exact hUs hptU
      · exact hUs (hK₀sub hyK₀)
    · have hnhds0 : (base p ⁻¹' U) \ {p} ∈ 𝓝 x :=
        ((hUo.preimage (continuous_base p)).sdiff isClosed_singleton).mem_nhds ⟨hzU, hxp⟩
      obtain ⟨K₀, hK₀nhds, hK₀sub, hK₀comp⟩ :=
        LocallyCompactSpace.local_compact_nhds x _ hnhds0
      refine ⟨base p '' K₀, ?_, ?_, hK₀comp.image (continuous_base p)⟩
      · obtain ⟨V, hVK₀, hVo, hxV⟩ := mem_nhds_iff.mp hK₀nhds
        refine mem_nhds_iff.mpr ⟨retract p ⁻¹' (V \ {p}), ?_,
          (hVo.sdiff isClosed_singleton).preimage (continuous_retract p),
          by simpa [pa_retract_base] using ⟨hxV, hxp⟩⟩
        intro w hw
        rcases eq_base_or_point p w with ⟨y, rfl⟩ | rfl
        · have hwy : y ∈ V ∧ y ≠ p := by simpa only [ne_eq, preimage_sdiff, Set.mem_sdiff,
            mem_preimage, pa_retract_base, mem_singleton_iff] using hw
          exact ⟨y, hVK₀ hwy.1, rfl⟩
        · exfalso; simp only [preimage_sdiff, Set.mem_sdiff, mem_preimage, pa_retract_point,
            mem_singleton_iff, not_true_eq_false, and_false] at hw
      · rintro _ ⟨y, hy, rfl⟩
        exact hUs (hK₀sub hy).1
  · exact ⟨{point p}, (isOpen_point p).mem_nhds rfl,
      singleton_subset_iff.mpr (hUs hzU), isCompact_singleton⟩

/-- `AttachedDispersionCantorChain` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace :
    LocallyRelativelyCompactSpace AttachedDispersionCantorChain := by
  let p := DispersionCantorChain.apex
  let _ : LocallyRelativelyCompactSpace DispersionCantorChain :=
    DispersionCantorChain.locallyRelativelyCompactSpace
  refine ⟨fun z ↦ ?_⟩
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · obtain ⟨U, hUo, hxU, hclU⟩ :=
      LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure x
    refine ⟨retract p ⁻¹' U, hUo.preimage (continuous_retract p),
      by simpa only [mem_preimage, pa_retract_base] using hxU, ?_⟩
    have hcl_eq : retract p ⁻¹' (insert p (closure U)) =
        insert (point p) (base p '' insert p (closure U)) := by
      ext w
      rcases eq_base_or_point p w with ⟨y, rfl⟩ | rfl
      · simp only [mem_preimage, pa_retract_base, mem_insert_iff, image_insert_eq,
          (pa_point_ne_base p y).symm, pa_base_injective.eq_iff, mem_image, exists_eq_right,
          false_or]
      · simp only [mem_preimage, pa_retract_point, mem_insert_iff, true_or, image_insert_eq,
          mem_image]
    have hcomp : IsCompact (retract p ⁻¹' (insert p (closure U))) := by
      rw [hcl_eq]
      exact isCompact_singleton.union ((isCompact_singleton.union hclU).image (continuous_base p))
    have hclosed : IsClosed (retract p ⁻¹' (insert p (closure U))) :=
      (isClosed_singleton.union isClosed_closure).preimage (continuous_retract p)
    exact hcomp.of_isClosed_subset isClosed_closure
      (closure_minimal (preimage_mono (subset_closure.trans (subset_insert p _))) hclosed)
  · obtain ⟨U, hUo, hpU, hclU⟩ :=
      LocallyRelativelyCompactSpace.exists_isOpen_isCompact_closure p
    refine ⟨retract p ⁻¹' U, hUo.preimage (continuous_retract p),
      by simpa only [mem_preimage, pa_retract_point] using hpU, ?_⟩
    have hcl_eq : retract p ⁻¹' closure U = insert (point p) (base p '' closure U) := by
      ext w
      rcases eq_base_or_point p w with ⟨y, rfl⟩ | rfl
      · simp only [mem_preimage, pa_retract_base, mem_insert_iff, (pa_point_ne_base p y).symm,
          mem_image, pa_base_injective.eq_iff, exists_eq_right, false_or]
      · simp only [mem_preimage, pa_retract_point, subset_closure hpU, mem_insert_iff, mem_image,
          true_or]
    have hcomp : IsCompact (retract p ⁻¹' closure U) := by
      rw [hcl_eq]; exact isCompact_singleton.union (hclU.image (continuous_base p))
    exact hcomp.of_isClosed_subset isClosed_closure
      (closure_minimal (preimage_mono subset_closure)
        (isClosed_closure.preimage (continuous_retract p)))

/-- `AttachedDispersionCantorChain` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set AttachedDispersionCantorChain) := by
  let p := DispersionCantorChain.apex
  have hemb0 : IsOpenEmbedding (DispersionCantorChain.layer 0) := by
    refine .of_continuous_injective_isOpenMap (DispersionCantorChain.continuous_layer 0)
      (fun _ _ h ↦ (DispersionCantorChain.layer.inj h).2) fun W hWo ↦ ?_
    refine ⟨fun m ↦ ?_, (fun ⟨_, _, h⟩ ↦ by cases h), fun _ _ ⟨_, _, h⟩ ↦ by
      have := (DispersionCantorChain.layer.inj h).1; omega⟩
    by_cases hm : m = 0
    · subst hm
      have : {c : ℕ → Bool | DispersionCantorChain.layer 0 c ∈
          DispersionCantorChain.layer 0 '' W} = W := by ext c; simp only [mem_image,
              DispersionCantorChain.layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
      rw [this]; exact hWo
    · have : {c : ℕ → Bool | DispersionCantorChain.layer m c ∈
          DispersionCantorChain.layer 0 '' W} = ∅ := by
        ext c; simp only [mem_ofPred_eq, mem_image, DispersionCantorChain.layer.injEq,
          mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hm h.2.1.symm
      rw [this]; exact isOpen_empty
  have hemb : IsOpenEmbedding (base p ∘ DispersionCantorChain.layer 0) := by
    refine .of_continuous_injective_isOpenMap ((continuous_base p).comp hemb0.continuous)
      (pa_base_injective.comp hemb0.injective) fun W hWo ↦ ?_
    have heq : (base p ∘ DispersionCantorChain.layer 0) '' W =
        retract p ⁻¹' (DispersionCantorChain.layer 0 '' W) := by
      ext z
      rcases eq_base_or_point p z with ⟨u, rfl⟩ | rfl
      · simp only [Function.comp_apply, mem_image, pa_base_injective.eq_iff, mem_preimage,
          pa_retract_base]
      · simp only [mem_image, Function.comp_apply, mem_preimage, pa_retract_point]
        constructor
        · rintro ⟨_, _, h⟩; exact (pa_point_ne_base p _ h.symm).elim
        · rintro ⟨_, _, h⟩; dsimp only [p] at h; cases h
    rw [heq]
    exact (hemb0.isOpenMap W hWo).preimage (continuous_retract p)
  exact not_isMeagre_univ_of_open_baire hemb

/-- `AttachedDispersionCantorChain` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace AttachedDispersionCantorChain := by
  intro hsr
  let p := DispersionCantorChain.apex
  let c₀ : ℕ → Bool := fun _ ↦ false
  let U : Set AttachedDispersionCantorChain :=
    retract p ⁻¹' (DispersionCantorChain.apexStar \ {DispersionCantorChain.layer 0 c₀})
  have hUo : IsOpen U :=
    (DispersionCantorChain.isOpen_apexStar.sdiff isClosed_singleton).preimage (continuous_retract p)
  have hapU : base p p ∈ U := by
    simp only [preimage_sdiff, DispersionCantorChain.apexStar, preimage_ofPred_eq, Set.mem_sdiff,
        mem_ofPred_eq, pa_retract_base, reduceCtorEq, exists_const, or_false, mem_preimage,
        mem_singleton_iff, not_false_eq_true, and_self, p, U]
  obtain ⟨V, hVreg, hapV, hVU⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open hapU hUo
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hfin : {c : ℕ → Bool | base p (DispersionCantorChain.layer 0 c) ∉ V}.Finite :=
    (hVo.preimage (continuous_base p)).2.1 hapV
  have hsub_cl : retract p ⁻¹' DispersionCantorChain.apexStar ⊆ closure V := by
    intro z hz
    rcases eq_base_or_point p z with ⟨u, rfl⟩ | rfl
    · have hu_ap : u ∈ DispersionCantorChain.apexStar := by simpa only [mem_preimage,
        pa_retract_base] using hz
      rcases hu_ap with rfl | ⟨c, rfl⟩
      · exact subset_closure hapV
      · rw [mem_closure_iff]
        intro W hWo hcW
        have hW0 : IsOpen (base p ⁻¹' W) := hWo.preimage (continuous_base p)
        have hinf : ({c' : ℕ → Bool | base p (DispersionCantorChain.layer 0 c') ∈ W}).Infinite := by
          intro hf
          have hopen : IsOpen ({c' : ℕ → Bool | base p (DispersionCantorChain.layer 0 c') ∈ W} \
              ({c' : ℕ → Bool | base p (DispersionCantorChain.layer 0 c') ∈ W} \ {c})) :=
            (hW0.1 0).sdiff (hf.subset sdiff_subset).isClosed
          have hsing : {c' : ℕ → Bool | base p (DispersionCantorChain.layer 0 c') ∈ W} \
              ({c' : ℕ → Bool | base p (DispersionCantorChain.layer 0 c') ∈ W} \ {c}) = {c} := by
            ext c'; simp only [Set.mem_sdiff, mem_singleton_iff]
            constructor
            · rintro ⟨hcW', h⟩; by_contra hne; exact h ⟨hcW', hne⟩
            · rintro rfl; exact ⟨hcW, fun h ↦ h.2 rfl⟩
          rw [hsing] at hopen
          obtain ⟨I, _, hUo', hsub⟩ := isOpen_pi_iff.mp hopen c rfl
          let N := I.sup id + 1
          have hN : N ∉ I := fun h ↦ by have h1 := Finset.le_sup (f := id) h; dsimp at h1; omega
          let c₁ := Function.update c N (!c N)
          have hc₁ : c₁ = c := mem_singleton_iff.mp (hsub fun i hi ↦ by
            have hiN : i ≠ N := fun h ↦ hN (h ▸ hi)
            simpa [c₁, hiN] using (hUo' i hi).2)
          have := congrFun hc₁ N; simp only [Function.update_self, Bool.not_eq_eq_eq_not,
              Bool.eq_not_self, c₁] at this
        obtain ⟨c', hc'W, hc'V⟩ := (hinf.sdiff hfin).nonempty
        exact ⟨base p (DispersionCantorChain.layer 0 c'), hc'W, not_not.mp hc'V⟩
    · exact subset_closure ((point_specializes_base p).mem_open hVo hapV)
  have hmem_int : base p (DispersionCantorChain.layer 0 c₀) ∈ interior (closure V) :=
    interior_maximal hsub_cl
      (DispersionCantorChain.isOpen_apexStar.preimage (continuous_retract p))
      (by simp [pa_retract_base, DispersionCantorChain.apexStar])
  rw [hVreg] at hmem_int
  have hnot := (hVU hmem_int).2
  simp only [pa_retract_base, mem_singleton_iff, not_true_eq_false] at hnot

/-- `AttachedDispersionCantorChain` is separable. -/
theorem separableSpace : SeparableSpace AttachedDispersionCantorChain := by
  let p := DispersionCantorChain.apex
  let _ : SeparableSpace DispersionCantorChain := DispersionCantorChain.separableSpace
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense DispersionCantorChain
  refine ⟨⟨insert (point p) (base p '' D), (hDc.image _).insert _, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨z, hzU⟩ := hUne
  rcases eq_base_or_point p z with ⟨x, rfl⟩ | rfl
  · obtain ⟨y, hyU, hyD⟩ :=
      dense_iff_inter_open.mp hDd _ (hUo.preimage (continuous_base p)) ⟨x, hzU⟩
    exact ⟨base p y, hyU, Or.inr ⟨y, hyD, rfl⟩⟩
  · exact ⟨point p, hzU, Or.inl rfl⟩

end AttachedDispersionCantorChain

namespace UltrafilterCantorChain

/-- `UltrafilterCantorChain` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace UltrafilterCantorChain := by
  intro h
  let c₀ : ℕ → Bool := fun _ ↦ false
  let K₁ : Set UltrafilterCantorChain := UltrafilterCantorChain.oddLayer 0
  let K₂ : Set UltrafilterCantorChain :=
    insert (UltrafilterCantorChain.layer 0 c₀)
      (UltrafilterCantorChain.layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool)))
  have hK₁ : IsCompact K₁ := by
    change IsCompact (range (UltrafilterCantorChain.layer 1))
    rw [← image_univ]
    exact isCompact_univ.image (UltrafilterCantorChain.continuous_layer 1)
  have hK₂ : IsCompact K₂ := isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ by
      classical
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (Or.inl rfl))
    obtain ⟨-, W, hWo, hc₀W, hW⟩ := (hUo i₀).2.2.2.1 c₀ hi₀
    have hcompW : IsCompact (Wᶜ : Set (ℕ → Bool)) := hWo.isClosed_compl.isCompact
    obtain ⟨t, ht⟩ :=
      (hcompW.image (UltrafilterCantorChain.continuous_layer 1)).elim_finite_subcover
      U hUo (by
        rintro _ ⟨c, hcW, rfl⟩
        exact hUcov (Or.inr ⟨c, fun heq ↦ hcW (heq ▸ hc₀W), rfl⟩))
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨c, hne, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hcW : c ∈ W
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hW c hcW hne⟩
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨c, hcW, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
  have hinter : IsCompact (K₁ ∩ K₂) :=
    h.isCompact_inter K₁ K₂ hK₁ (isSaturated_of_t1Space K₁) hK₂ (isSaturated_of_t1Space K₂)
  have heq : K₁ ∩ K₂ = UltrafilterCantorChain.layer 1 '' ({c₀}ᶜ : Set (ℕ → Bool)) := by
    ext x
    simp only [K₁, K₂, UltrafilterCantorChain.oddLayer, mem_inter_iff, mem_range, mem_insert_iff,
      mem_image, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨⟨c, rfl⟩, h | ⟨c', hc', h⟩⟩
      · have := (UltrafilterCantorChain.layer.inj h).1; omega
      · exact ⟨c', hc', h⟩
    · rintro ⟨c, hc, rfl⟩
      exact ⟨⟨c, rfl⟩, Or.inr ⟨c, hc, rfl⟩⟩
  rw [heq] at hinter
  have hemb : IsOpenEmbedding (UltrafilterCantorChain.layer 1) := by
    refine .of_continuous_injective_isOpenMap (UltrafilterCantorChain.continuous_layer 1)
      (fun _ _ h ↦ (UltrafilterCantorChain.layer.inj h).2) fun W hWo ↦ ?_
    refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
      (fun _ ⟨_, _, h⟩ ↦ by have := (UltrafilterCantorChain.layer.inj h).1; omega),
      (fun _ _ ⟨_, _, h⟩ ↦ by have := (UltrafilterCantorChain.layer.inj h).1; omega)⟩
    by_cases hm : m = 1
    · subst hm
      have : {c : ℕ → Bool | UltrafilterCantorChain.layer 1 c ∈
          UltrafilterCantorChain.layer 1 '' W} = W := by ext c; simp only [mem_image,
              UltrafilterCantorChain.layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
      rw [this]; exact hWo
    · have : {c : ℕ → Bool | UltrafilterCantorChain.layer m c ∈
          UltrafilterCantorChain.layer 1 '' W} = ∅ := by
        ext c; simp only [mem_ofPred_eq, mem_image, UltrafilterCantorChain.layer.injEq,
          mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hm h.2.1.symm
      rw [this]; exact isOpen_empty
  exact cantor_not_isCompact_compl_singleton c₀ (hemb.isInducing.isCompact_iff.mpr hinter)

private theorem countablyTight_layer0 {A : Set UltrafilterCantorChain} {c : ℕ → Bool}
    (hx : UltrafilterCantorChain.layer 0 c ∈ closure A) :
    ∃ C ⊆ A, C.Countable ∧ UltrafilterCantorChain.layer 0 c ∈ closure C := by
  obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 c)
  by_cases hnat :
      UltrafilterCantorChain.layer 0 c ∈ closure (A ∩ range UltrafilterCantorChain.nat)
  · exact ⟨A ∩ range UltrafilterCantorChain.nat, inter_subset_left,
      (countable_range _).mono inter_subset_right, hnat⟩
  · have hAnat_not :
        {k : ℕ | UltrafilterCantorChain.nat k ∈ A} ∉ (hyperfilter ℕ : Filter ℕ) := by
      intro hmem
      apply hnat
      rw [mem_closure_iff]
      intro U hUo hcU
      obtain ⟨hU_nat, -⟩ := hUo.2.2.2.1 c hcU
      obtain ⟨k, hkU, hkA⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem hU_nat hmem)
      exact ⟨UltrafilterCantorChain.nat k, hkU, hkA, k, rfl⟩
    have hF : {k : ℕ | UltrafilterCantorChain.nat k ∉ A} ∈ (hyperfilter ℕ : Filter ℕ) :=
      (hyperfilter ℕ).compl_mem_iff_notMem.mpr hAnat_not
    let V : ℕ → Set UltrafilterCantorChain := fun n ↦
      {z | (∃ c' ∈ interior (B n), z = UltrafilterCantorChain.layer 0 c') ∨
        (∃ c' ∈ interior (B n), c' ≠ c ∧ z = UltrafilterCantorChain.layer 1 c')} ∪
        UltrafilterCantorChain.nat '' {k : ℕ | UltrafilterCantorChain.nat k ∉ A}
    have hVo : ∀ n, IsOpen (V n) := fun n ↦ by
      have hnatV : {k : ℕ | UltrafilterCantorChain.nat k ∈ V n} ∈ (hyperfilter ℕ : Filter ℕ) :=
        Filter.mem_of_superset hF fun k hk ↦ Or.inr ⟨k, hk, rfl⟩
      refine ⟨fun _ ↦ hnatV,
        (fun h ↦ by rcases h with (⟨_, _, h⟩ | ⟨_, _, _, h⟩) | ⟨_, _, h⟩ <;> cases h),
        fun j ↦ ?_, fun d hd ↦ ?_,
        (fun _ _ h ↦ by
          rcases h with (⟨_, _, h⟩ | ⟨_, _, _, h⟩) | ⟨_, _, h⟩
          · have := (UltrafilterCantorChain.layer.inj h).1; omega
          · have := (UltrafilterCantorChain.layer.inj h).1; omega
          · cases h)⟩
      · cases j with
        | zero =>
          have : {c' | UltrafilterCantorChain.layer 0 c' ∈ V n} = interior (B n) := by
            ext c'; simp only [V, mem_ofPred_eq, mem_union, mem_image]
            constructor
            · rintro ((⟨c'', hc'', h⟩ | ⟨_, _, _, h⟩) | ⟨_, _, h⟩)
              · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc''
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
              · cases h
            · intro hc'; exact Or.inl (Or.inl ⟨c', hc', rfl⟩)
          rw [this]; exact isOpen_interior
        | succ j =>
          cases j with
          | zero =>
            have : {c' | UltrafilterCantorChain.layer 1 c' ∈ V n} = interior (B n) \ {c} := by
              ext c'; simp only [V, mem_ofPred_eq, mem_union, mem_image, Set.mem_sdiff,
                mem_singleton_iff]
              constructor
              · rintro ((⟨_, _, h⟩ | ⟨c'', hc'', hne, h⟩) | ⟨_, _, h⟩)
                · have := (UltrafilterCantorChain.layer.inj h).1; omega
                · exact (UltrafilterCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                · cases h
              · rintro ⟨hc', hne⟩; exact Or.inl (Or.inr ⟨c', hc', hne, rfl⟩)
            rw [this]; exact isOpen_interior.sdiff isClosed_singleton
          | succ j =>
            have : {c' | UltrafilterCantorChain.layer (j + 2) c' ∈ V n} = ∅ := by
              ext c'; simp only [V, mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false,
                iff_false]
              rintro ((⟨_, _, h⟩ | ⟨_, _, _, h⟩) | ⟨_, _, h⟩)
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
              · cases h
            rw [this]; exact isOpen_empty
      · have hdB : d ∈ interior (B n) := by
          rcases hd with (⟨c', hc', h⟩ | ⟨_, _, _, h⟩) | ⟨_, _, h⟩
          · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
          · have := (UltrafilterCantorChain.layer.inj h).1; omega
          · cases h
        refine ⟨hnatV, ?_⟩
        by_cases hdc : d = c
        · subst hdc
          exact ⟨interior (B n), isOpen_interior, hdB,
            fun c' hc' hne ↦ Or.inl (Or.inr ⟨c', hc', hne, rfl⟩)⟩
        · exact ⟨interior (B n) \ {c}, isOpen_interior.sdiff isClosed_singleton, ⟨hdB, hdc⟩,
            fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc'.1, hc'.2, rfl⟩)⟩
    have hpick : ∀ n : ℕ, ∃ y ∈ A, y ∈ V n := fun n ↦ by
      have hcV : UltrafilterCantorChain.layer 0 c ∈ V n :=
        Or.inl (Or.inl ⟨c, mem_interior_iff_mem_nhds.mpr (hB.mem n), rfl⟩)
      obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.mp hx (V n) (hVo n) hcV
      exact ⟨y, hyA, hyV⟩
    choose u huA huV using hpick
    refine ⟨range u, by rintro _ ⟨n, rfl⟩; exact huA n, countable_range u, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hcU
    obtain ⟨-, W, hWo, hcW, hW⟩ := hUo.2.2.2.1 c hcU
    have hW' : IsOpen ({c' | UltrafilterCantorChain.layer 0 c' ∈ U} ∩ W) :=
      (hUo.2.2.1 0).inter hWo
    obtain ⟨n, hn⟩ := hB.mem_iff.mp (hW'.mem_nhds ⟨hcU, hcW⟩)
    refine ⟨u n, ?_, n, rfl⟩
    rcases huV n with (⟨c', hc', h⟩ | ⟨c', hc', hne, h⟩) | ⟨k, hknot, h⟩
    · rw [h]; exact (hn (interior_subset hc')).1
    · rw [h]; exact hW c' (hn (interior_subset hc')).2 hne
    · exact (hknot (h ▸ huA n)).elim

/-- `UltrafilterCantorChain` has countable tightness. -/
theorem countablyTightSpace : CountablyTightSpace UltrafilterCantorChain := by
  refine ⟨fun A x hx ↦ ?_⟩
  by_cases hxA : x ∈ A
  · exact ⟨{x}, singleton_subset_iff.mpr hxA, countable_singleton x, subset_closure rfl⟩
  cases x with
  | infty =>
    refine ⟨A ∩ range UltrafilterCantorChain.nat, inter_subset_left,
      (countable_range _).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hinfU
    obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx
      (U ∩ insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat))
      (hUo.inter UltrafilterCantorChain.isOpen_inftyNat) ⟨hinfU, Or.inl rfl⟩
    rcases hyU.2 with rfl | ⟨k, rfl⟩
    · exact (hxA hyA).elim
    · exact ⟨UltrafilterCantorChain.nat k, hyU.1, hyA, k, rfl⟩
  | nat k =>
    refine ⟨A ∩ range UltrafilterCantorChain.nat, inter_subset_left,
      (countable_range _).mono inter_subset_right, ?_⟩
    rw [mem_closure_iff]
    intro U hUo hkU
    obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx (U ∩ range UltrafilterCantorChain.nat)
      (hUo.inter UltrafilterCantorChain.isOpen_natRange) ⟨hkU, k, rfl⟩
    exact ⟨y, hyU.1, hyA, hyU.2⟩
  | layer m c =>
    obtain ⟨B, hB⟩ := exists_antitone_basis (𝓝 c)
    cases m with
    | zero => exact countablyTight_layer0 hx
    | succ m =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · have heq : k + k + 1 = 2 * k + 1 := by ring
        rw [heq] at hx ⊢
        have hpick : ∀ n : ℕ, ∃ y ∈ A,
            y ∈ UltrafilterCantorChain.layer (2 * k + 1) '' interior (B n) := fun n ↦ by
          have hUo : IsOpen (UltrafilterCantorChain.layer (2 * k + 1) '' interior (B n)) := by
            refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun j ↦ ?_,
              (fun _ ⟨_, _, h⟩ ↦ by have := (UltrafilterCantorChain.layer.inj h).1; omega),
              (fun _ _ ⟨_, _, h⟩ ↦ by have := (UltrafilterCantorChain.layer.inj h).1; omega)⟩
            by_cases hj : j = 2 * k + 1
            · subst hj
              have : {c' | UltrafilterCantorChain.layer (2 * k + 1) c' ∈
                  UltrafilterCantorChain.layer (2 * k + 1) '' interior (B n)} = interior (B n) := by
                ext c'; simp
              rw [this]; exact isOpen_interior
            · have : {c' | UltrafilterCantorChain.layer j c' ∈
                  UltrafilterCantorChain.layer (2 * k + 1) '' interior (B n)} = ∅ := by
                ext c'; simp only [mem_ofPred_eq, mem_image, UltrafilterCantorChain.layer.injEq,
                  mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hj h.2.1.symm
              rw [this]; exact isOpen_empty
          obtain ⟨y, hyU, hyA⟩ := mem_closure_iff.mp hx _ hUo
            ⟨c, mem_interior_iff_mem_nhds.mpr (hB.mem n), rfl⟩
          exact ⟨y, hyA, hyU⟩
        choose u huA huB using hpick
        refine ⟨range u, by rintro _ ⟨n, rfl⟩; exact huA n, countable_range u, ?_⟩
        rw [mem_closure_iff]
        intro U hUo hcU
        obtain ⟨n, hn⟩ := hB.mem_iff.mp ((hUo.2.2.1 (2 * k + 1)).mem_nhds hcU)
        obtain ⟨c', hc', h⟩ := huB n
        exact ⟨u n, h ▸ hn (interior_subset hc'), n, rfl⟩
      · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
        rw [heq] at hx ⊢
        let V : ℕ → Set UltrafilterCantorChain := fun n ↦
          {z | (∃ c' ∈ interior (B n), z = UltrafilterCantorChain.layer (2 * k + 2) c') ∨
            (∃ c' ∈ interior (B n), c' ≠ c ∧
              (z = UltrafilterCantorChain.layer (2 * k + 1) c' ∨
                z = UltrafilterCantorChain.layer (2 * k + 3) c'))}
        have hVo : ∀ n, IsOpen (V n) := fun n ↦ by
          refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;> cases h),
            (fun h ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;> cases h),
            fun j ↦ ?_,
            (fun _ h ↦ by
              rcases h with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;>
                (have := (UltrafilterCantorChain.layer.inj h).1; omega)),
            fun r d hd ↦ ?_⟩
          · by_cases h1 : j = 2 * k + 2
            · subst h1
              have : {c' | UltrafilterCantorChain.layer (2 * k + 2) c' ∈ V n} = interior (B n) := by
                ext c'; simp only [V, mem_ofPred_eq]
                constructor
                · rintro (⟨c'', hc'', h⟩ | ⟨_, _, _, h | h⟩)
                  · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc''
                  · have := (UltrafilterCantorChain.layer.inj h).1; omega
                  · have := (UltrafilterCantorChain.layer.inj h).1; omega
                · intro hc'; exact Or.inl ⟨c', hc', rfl⟩
              rw [this]; exact isOpen_interior
            · by_cases h2 : j = 2 * k + 1 ∨ j = 2 * k + 3
              · have : {c' | UltrafilterCantorChain.layer j c' ∈ V n} = interior (B n) \ {c} := by
                  ext c'; simp only [V, mem_ofPred_eq, Set.mem_sdiff, mem_singleton_iff]
                  constructor
                  · rintro (⟨_, _, h⟩ | ⟨c'', hc'', hne, h | h⟩)
                    · exact (h1 (UltrafilterCantorChain.layer.inj h).1).elim
                    · exact (UltrafilterCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                    · exact (UltrafilterCantorChain.layer.inj h).2 ▸ ⟨hc'', hne⟩
                  · rintro ⟨hc', hne⟩
                    rcases h2 with rfl | rfl
                    · exact Or.inr ⟨c', hc', hne, Or.inl rfl⟩
                    · exact Or.inr ⟨c', hc', hne, Or.inr rfl⟩
                rw [this]; exact isOpen_interior.sdiff isClosed_singleton
              · have : {c' | UltrafilterCantorChain.layer j c' ∈ V n} = ∅ := by
                  ext c'; simp only [V, mem_ofPred_eq, mem_empty_iff_false, iff_false]
                  rintro (⟨_, _, h⟩ | ⟨_, _, _, h | h⟩)
                  · exact h1 (UltrafilterCantorChain.layer.inj h).1
                  · exact h2 (Or.inl (UltrafilterCantorChain.layer.inj h).1)
                  · exact h2 (Or.inr (UltrafilterCantorChain.layer.inj h).1)
                rw [this]; exact isOpen_empty
          · have hrk : r = k := by
              rcases hd with ⟨_, _, h⟩ | ⟨_, _, _, h | h⟩ <;>
                (have := (UltrafilterCantorChain.layer.inj h).1; omega)
            subst hrk
            have hdB : d ∈ interior (B n) := by
              rcases hd with ⟨c', hc', h⟩ | ⟨_, _, _, h | h⟩
              · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
            by_cases hdc : d = c
            · subst hdc
              exact ⟨interior (B n), isOpen_interior, hdB, fun c' hc' hne ↦
                ⟨Or.inr ⟨c', hc', hne, Or.inl rfl⟩, Or.inr ⟨c', hc', hne, Or.inr rfl⟩⟩⟩
            · exact ⟨interior (B n) \ {c}, isOpen_interior.sdiff isClosed_singleton, ⟨hdB, hdc⟩,
                fun c' hc' _ ↦
                  ⟨Or.inr ⟨c', hc'.1, hc'.2, Or.inl rfl⟩, Or.inr ⟨c', hc'.1, hc'.2, Or.inr rfl⟩⟩⟩
        have hpick : ∀ n : ℕ, ∃ y ∈ A, y ∈ V n := fun n ↦ by
          obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.mp hx (V n) (hVo n)
            (Or.inl ⟨c, mem_interior_iff_mem_nhds.mpr (hB.mem n), rfl⟩)
          exact ⟨y, hyA, hyV⟩
        choose u huA huV using hpick
        refine ⟨range u, by rintro _ ⟨n, rfl⟩; exact huA n, countable_range u, ?_⟩
        rw [mem_closure_iff]
        intro U hUo hcU
        obtain ⟨W, hWo, hcW, hW⟩ := hUo.2.2.2.2 k c hcU
        have hW' : IsOpen ({c' | UltrafilterCantorChain.layer (2 * k + 2) c' ∈ U} ∩ W) :=
          (hUo.2.2.1 (2 * k + 2)).inter hWo
        obtain ⟨n, hn⟩ := hB.mem_iff.mp (hW'.mem_nhds ⟨hcU, hcW⟩)
        refine ⟨u n, ?_, n, rfl⟩
        rcases huV n with ⟨c', hc', h⟩ | ⟨c', hc', hne, h | h⟩
        · rw [h]; exact (hn (interior_subset hc')).1
        · rw [h]; exact (hW c' (hn (interior_subset hc')).2 hne).1
        · rw [h]; exact (hW c' (hn (interior_subset hc')).2 hne).2

private theorem isOpen_cantorCyl_union_range_nat {W : Set (ℕ → Bool)} (hWo : IsOpen W) :
    IsOpen ({z : UltrafilterCantorChain | ∃ m c, c ∈ W ∧ z = UltrafilterCantorChain.layer m c} ∪
      range UltrafilterCantorChain.nat) := by
  have hnat : {k : ℕ | UltrafilterCantorChain.nat k ∈
      {z : UltrafilterCantorChain | ∃ m c, c ∈ W ∧ z = UltrafilterCantorChain.layer m c} ∪
        range UltrafilterCantorChain.nat} ∈ (hyperfilter ℕ : Filter ℕ) :=
    Filter.mem_of_superset univ_mem fun k _ ↦ Or.inr ⟨k, rfl⟩
  refine ⟨fun _ ↦ hnat, (fun h ↦ by rcases h with ⟨_, _, _, h⟩ | ⟨_, h⟩ <;> cases h),
    fun m ↦ ?_, fun c hc ↦ ?_, fun n c hc ↦ ?_⟩
  · have : {c : ℕ → Bool | UltrafilterCantorChain.layer m c ∈
        {z : UltrafilterCantorChain |
          ∃ m' c', c' ∈ W ∧ z = UltrafilterCantorChain.layer m' c'} ∪
          range UltrafilterCantorChain.nat} = W := by
      ext c; simp only [mem_ofPred_eq, mem_union, mem_range]
      constructor
      · rintro (⟨_, c', hc', h⟩ | ⟨_, h⟩)
        · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
        · cases h
      · intro hc; exact Or.inl ⟨m, c, hc, rfl⟩
    rw [this]; exact hWo
  · have hcW : c ∈ W := by
      rcases hc with ⟨_, c', hc', h⟩ | ⟨_, h⟩
      · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
      · cases h
    exact ⟨hnat, W, hWo, hcW, fun c' hc' _ ↦ Or.inl ⟨1, c', hc', rfl⟩⟩
  · have hcW : c ∈ W := by
      rcases hc with ⟨_, c', hc', h⟩ | ⟨_, h⟩
      · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
      · cases h
    exact ⟨W, hWo, hcW, fun c' hc' _ ↦
      ⟨Or.inl ⟨2 * n + 1, c', hc', rfl⟩, Or.inl ⟨2 * n + 3, c', hc', rfl⟩⟩⟩

private theorem isOpen_evenLayer_punct (k : ℕ) (c₀ : ℕ → Bool) :
    IsOpen ({z : UltrafilterCantorChain | (∃ c, z = UltrafilterCantorChain.layer (2 * k + 2) c) ∨
      (∃ c ≠ c₀, z = UltrafilterCantorChain.layer (2 * k + 1) c ∨
        z = UltrafilterCantorChain.layer (2 * k + 3) c)}) := by
  let U : Set UltrafilterCantorChain :=
    {z | (∃ c, z = UltrafilterCantorChain.layer (2 * k + 2) c) ∨
      (∃ c ≠ c₀, z = UltrafilterCantorChain.layer (2 * k + 1) c ∨
        z = UltrafilterCantorChain.layer (2 * k + 3) c)}
  refine ⟨(fun ⟨_, h⟩ ↦ by rcases h with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;> cases h),
    (fun h ↦ by rcases h with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;> cases h),
    fun m ↦ ?_,
    (fun _ h ↦ by rcases h with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;>
      (have := (UltrafilterCantorChain.layer.inj h).1; omega)),
    fun n c hc ↦ ?_⟩
  · by_cases h1 : m = 2 * k + 2
    · subst h1
      have : {c | UltrafilterCantorChain.layer (2 * k + 2) c ∈ U} =
          (Set.univ : Set (ℕ → Bool)) := by ext c; simp only [ne_eq, mem_ofPred_eq,
              UltrafilterCantorChain.layer.injEq, Nat.add_left_cancel_iff, true_and, exists_eq',
              OfNat.ofNat_ne_one, false_and, Nat.reduceEqDiff, or_self, and_false, exists_const,
              or_false, ofPred_true, mem_univ, U]
      rw [this]; exact isOpen_univ
    · by_cases h2 : m = 2 * k + 1 ∨ m = 2 * k + 3
      · have : {c | UltrafilterCantorChain.layer m c ∈ U} = {c₀}ᶜ := by
          ext c; simp only [U, mem_ofPred_eq, mem_compl_iff, mem_singleton_iff]
          constructor
          · rintro (⟨_, h⟩ | ⟨c', hc', h | h⟩)
            · exact (h1 (UltrafilterCantorChain.layer.inj h).1).elim
            · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
            · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
          · intro hc; rcases h2 with rfl | rfl
            · exact Or.inr ⟨c, hc, Or.inl rfl⟩
            · exact Or.inr ⟨c, hc, Or.inr rfl⟩
        rw [this]; exact isClosed_singleton.isOpen_compl
      · have : {c | UltrafilterCantorChain.layer m c ∈ U} = ∅ := by
          ext c; simp only [U, mem_ofPred_eq, mem_empty_iff_false, iff_false]
          rintro (⟨_, h⟩ | ⟨_, _, h | h⟩)
          · exact h1 (UltrafilterCantorChain.layer.inj h).1
          · exact h2 (Or.inl (UltrafilterCantorChain.layer.inj h).1)
          · exact h2 (Or.inr (UltrafilterCantorChain.layer.inj h).1)
        rw [this]; exact isOpen_empty
  · have hnk : n = k := by
      rcases hc with ⟨_, h⟩ | ⟨_, _, h | h⟩ <;>
        (have := (UltrafilterCantorChain.layer.inj h).1; omega)
    subst hnk
    by_cases hcc : c = c₀
    · subst hcc
      exact ⟨(Set.univ : Set (ℕ → Bool)), isOpen_univ, mem_univ c, fun c' _ hne ↦
        ⟨Or.inr ⟨c', hne, Or.inl rfl⟩, Or.inr ⟨c', hne, Or.inr rfl⟩⟩⟩
    · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc, fun c' hc' _ ↦
        ⟨Or.inr ⟨c', hc', Or.inl rfl⟩, Or.inr ⟨c', hc', Or.inr rfl⟩⟩⟩

/-- `UltrafilterCantorChain` has a countable dispersion set (`insert infty (range nat)`). -/
theorem hasCountableDispersionSet : HasCountableDispersionSet UltrafilterCantorChain := by
  refine ⟨insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat),
    (countable_range _).insert _, fun S hSsub hSpc ↦ ?_⟩
  have hno_iso : ∀ x ∈ S, ∀ U : Set UltrafilterCantorChain,
      IsOpen U → U ∩ S = {x} → S.Subsingleton := by
    intro x hxS U hUo hUS
    have hpcS : PreconnectedSpace S := isPreconnected_iff_preconnectedSpace.mp hSpc
    have hclopen : IsClopen ((Subtype.val : S → UltrafilterCantorChain) ⁻¹' {x}) := by
      refine ⟨isClosed_singleton.preimage continuous_subtypeVal, ?_⟩
      have heq : (Subtype.val : S → UltrafilterCantorChain) ⁻¹' {x} =
          (Subtype.val : S → UltrafilterCantorChain) ⁻¹' U := by
        ext ⟨y, hy⟩
        simp only [mem_preimage, mem_singleton_iff]
        exact ⟨fun h ↦ h ▸ (hUS ▸ mem_singleton x).1, fun h ↦ mem_singleton_iff.mp (hUS ▸ ⟨h, hy⟩)⟩
      rw [heq]
      exact hUo.preimage continuous_subtypeVal
    rcases isClopen_iff.mp hclopen with hemp | huniv
    · have hmem : (⟨x, hxS⟩ : S) ∈ (∅ : Set S) :=
        hemp ▸ (rfl : (⟨x, hxS⟩ : S) ∈ Subtype.val ⁻¹' {x})
      exact hmem.elim
    · intro a ha b hb
      have ha' : a = x := by
        have : (⟨a, ha⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set UltrafilterCantorChain) := by
          rw [huniv]; trivial
        exact this
      have hb' : b = x := by
        have : (⟨b, hb⟩ : S) ∈ Subtype.val ⁻¹' ({x} : Set UltrafilterCantorChain) := by
          rw [huniv]; trivial
        exact this
      exact ha'.trans hb'.symm
  let coord : UltrafilterCantorChain → (ℕ → Bool) := fun
    | .layer _ c => c
    | _ => fun _ ↦ false
  have hcoord : ∀ x ∈ S, ∀ y ∈ S, coord x = coord y := fun x hxS y hyS ↦ by
    funext k
    by_contra hne
    let U₁ := {z : UltrafilterCantorChain |
        ∃ m c, c k = coord x k ∧ z = UltrafilterCantorChain.layer m c} ∪
      range UltrafilterCantorChain.nat
    let U₂ := {z : UltrafilterCantorChain |
        ∃ m c, c k ≠ coord x k ∧ z = UltrafilterCantorChain.layer m c} ∪
      range UltrafilterCantorChain.nat
    have hU₁o : IsOpen U₁ := isOpen_cantorCyl_union_range_nat
      ((isOpen_discrete ({coord x k} : Set Bool)).preimage
        (continuous_apply (A := fun _ : ℕ ↦ Bool) k))
    have hU₂o : IsOpen U₂ := isOpen_cantorCyl_union_range_nat
      ((isOpen_discrete ({coord x k}ᶜ : Set Bool)).preimage
        (continuous_apply (A := fun _ : ℕ ↦ Bool) k))
    have hcov : S ⊆ U₁ ∪ U₂ := fun z hzS ↦ by
      cases z with
      | infty => exact (hSsub hzS (Or.inl rfl)).elim
      | nat j => exact (hSsub hzS (Or.inr ⟨j, rfl⟩)).elim
      | layer m c =>
        by_cases h : c k = coord x k
        · exact Or.inl (Or.inl ⟨m, c, h, rfl⟩)
        · exact Or.inr (Or.inl ⟨m, c, h, rfl⟩)
    have hxU₁ : x ∈ U₁ := by
      cases x with
      | infty => exact (hSsub hxS (Or.inl rfl)).elim
      | nat j => exact (hSsub hxS (Or.inr ⟨j, rfl⟩)).elim
      | layer m c => exact Or.inl ⟨m, c, rfl, rfl⟩
    have hyU₂ : y ∈ U₂ := by
      cases y with
      | infty => exact (hSsub hyS (Or.inl rfl)).elim
      | nat j => exact (hSsub hyS (Or.inr ⟨j, rfl⟩)).elim
      | layer m c => exact Or.inl ⟨m, c, Ne.symm hne, rfl⟩
    obtain ⟨z, hzS, hz1, hz2⟩ := hSpc U₁ U₂ hU₁o hU₂o hcov ⟨x, hxS, hxU₁⟩ ⟨y, hyS, hyU₂⟩
    rcases hz1 with ⟨_, c₁, h1, rfl⟩ | ⟨j, rfl⟩
    · rcases hz2 with ⟨_, c₂, h2, heq⟩ | ⟨j, heq⟩
      · exact h2 ((UltrafilterCantorChain.layer.inj heq).2 ▸ h1)
      · cases heq
    · exact hSsub hzS (Or.inr ⟨j, rfl⟩)
  rcases S.eq_empty_or_nonempty with rfl | ⟨x₀, hx₀S⟩
  · exact subsingleton_empty
  cases x₀ with
  | infty => exact (hSsub hx₀S (Or.inl rfl)).elim
  | nat j => exact (hSsub hx₀S (Or.inr ⟨j, rfl⟩)).elim
  | layer m₀ c₀ =>
    have hS_fibre : ∀ z ∈ S, ∃ m : ℕ, z = UltrafilterCantorChain.layer m c₀ := fun z hzS ↦ by
      cases z with
      | infty => exact (hSsub hzS (Or.inl rfl)).elim
      | nat j => exact (hSsub hzS (Or.inr ⟨j, rfl⟩)).elim
      | layer m c =>
        have hcc : c = c₀ := hcoord (UltrafilterCantorChain.layer m c) hzS
          (UltrafilterCantorChain.layer m₀ c₀) hx₀S
        exact ⟨m, hcc ▸ rfl⟩
    cases m₀ with
    | zero =>
      let U : Set UltrafilterCantorChain :=
        {z | (∃ c, z = UltrafilterCantorChain.layer 0 c) ∨
          (∃ c ≠ c₀, z = UltrafilterCantorChain.layer 1 c)} ∪ range UltrafilterCantorChain.nat
      have hUo : IsOpen U := by
        have hnat : {k | UltrafilterCantorChain.nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
          Filter.mem_of_superset univ_mem fun k _ ↦ Or.inr ⟨k, rfl⟩
        refine ⟨fun _ ↦ hnat,
          (fun h ↦ by rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩ <;> cases h),
          fun m ↦ ?_, fun c _ ↦ ?_,
          (fun _ _ h ↦ by
            rcases h with (⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩
            · have := (UltrafilterCantorChain.layer.inj h).1; omega
            · have := (UltrafilterCantorChain.layer.inj h).1; omega
            · cases h)⟩
        · cases m with
          | zero =>
            have : {c | UltrafilterCantorChain.layer 0 c ∈ U} = (Set.univ : Set (ℕ → Bool)) := by
              ext c; simp only [ne_eq, mem_union, mem_ofPred_eq,
                  UltrafilterCantorChain.layer.injEq, true_and, exists_eq', zero_ne_one, false_and,
                  and_false, exists_const, or_false, mem_range, reduceCtorEq, ofPred_true,
                  mem_univ, U]
            rw [this]; exact isOpen_univ
          | succ m =>
            cases m with
            | zero =>
              have : {c | UltrafilterCantorChain.layer 1 c ∈ U} = {c₀}ᶜ := by
                ext c; simp only [U, mem_ofPred_eq, mem_union, mem_range, mem_compl_iff,
                  mem_singleton_iff]
                constructor
                · rintro ((⟨_, h⟩ | ⟨c', hc', h⟩) | ⟨_, h⟩)
                  · have := (UltrafilterCantorChain.layer.inj h).1; omega
                  · exact (UltrafilterCantorChain.layer.inj h).2 ▸ hc'
                  · cases h
                · intro hc; exact Or.inl (Or.inr ⟨c, hc, rfl⟩)
              rw [this]; exact isClosed_singleton.isOpen_compl
            | succ m =>
              have : {c | UltrafilterCantorChain.layer (m + 2) c ∈ U} = ∅ := by
                ext c; simp only [U, mem_ofPred_eq, mem_union, mem_range, mem_empty_iff_false,
                  iff_false]
                rintro ((⟨_, h⟩ | ⟨_, _, h⟩) | ⟨_, h⟩)
                · have := (UltrafilterCantorChain.layer.inj h).1; omega
                · have := (UltrafilterCantorChain.layer.inj h).1; omega
                · cases h
              rw [this]; exact isOpen_empty
        · refine ⟨hnat, ?_⟩
          by_cases hcc : c = c₀
          · subst hcc
            exact ⟨(Set.univ : Set (ℕ → Bool)), isOpen_univ, mem_univ c, fun c' _ hne ↦
              Or.inl (Or.inr ⟨c', hne, rfl⟩)⟩
          · exact ⟨{c₀}ᶜ, isClosed_singleton.isOpen_compl, hcc,
              fun c' hc' _ ↦ Or.inl (Or.inr ⟨c', hc', rfl⟩)⟩
      refine hno_iso (UltrafilterCantorChain.layer 0 c₀) hx₀S U hUo ?_
      ext z
      simp only [U, mem_inter_iff, mem_union, mem_range, mem_singleton_iff]
      constructor
      · rintro ⟨(⟨c, rfl⟩ | ⟨c, hcne, rfl⟩) | ⟨j, rfl⟩, hzS⟩
        · obtain ⟨m, hm⟩ := hS_fibre _ hzS; rw [(UltrafilterCantorChain.layer.inj hm).2]
        · obtain ⟨m, hm⟩ := hS_fibre _ hzS
          exact (hcne (UltrafilterCantorChain.layer.inj hm).2).elim
        · exact (hSsub hzS (Or.inr ⟨j, rfl⟩)).elim
      · rintro rfl; exact ⟨Or.inl (Or.inl ⟨c₀, rfl⟩), hx₀S⟩
    | succ m₀ =>
      rcases Nat.even_or_odd m₀ with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · have heq : k + k + 1 = 2 * k + 1 := by ring
        rw [heq] at hx₀S
        refine hno_iso (UltrafilterCantorChain.layer (2 * k + 1) c₀) hx₀S
          (UltrafilterCantorChain.oddLayer k) (UltrafilterCantorChain.isOpen_oddLayer k) ?_
        ext z
        simp only [UltrafilterCantorChain.oddLayer, mem_inter_iff, mem_range, mem_singleton_iff]
        constructor
        · rintro ⟨⟨c, rfl⟩, hzS⟩
          obtain ⟨m, hm⟩ := hS_fibre _ hzS; rw [(UltrafilterCantorChain.layer.inj hm).2]
        · rintro rfl; exact ⟨⟨c₀, rfl⟩, hx₀S⟩
      · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
        rw [heq] at hx₀S
        let U : Set UltrafilterCantorChain :=
          {z | (∃ c, z = UltrafilterCantorChain.layer (2 * k + 2) c) ∨
            (∃ c ≠ c₀, z = UltrafilterCantorChain.layer (2 * k + 1) c ∨
              z = UltrafilterCantorChain.layer (2 * k + 3) c)}
        refine hno_iso (UltrafilterCantorChain.layer (2 * k + 2) c₀) hx₀S U
          (isOpen_evenLayer_punct k c₀) ?_
        ext z
        simp only [U, mem_inter_iff, mem_singleton_iff]
        constructor
        · rintro ⟨⟨c, rfl⟩ | ⟨c, hcne, rfl | rfl⟩, hzS⟩
          · obtain ⟨m, hm⟩ := hS_fibre _ hzS; rw [(UltrafilterCantorChain.layer.inj hm).2]
          · obtain ⟨m, hm⟩ := hS_fibre _ hzS
            exact (hcne (UltrafilterCantorChain.layer.inj hm).2).elim
          · obtain ⟨m, hm⟩ := hS_fibre _ hzS
            exact (hcne (UltrafilterCantorChain.layer.inj hm).2).elim
        · rintro rfl; exact ⟨Or.inl ⟨c₀, rfl⟩, hx₀S⟩

/-- `UltrafilterCantorChain` is not locally compact. -/
theorem not_locallyCompactSpace : ¬LocallyCompactSpace UltrafilterCantorChain := by
  intro hlc
  obtain ⟨K, hKnhds, hKsub, hKcomp⟩ :=
    LocallyCompactSpace.local_compact_nhds (UltrafilterCantorChain.nat 0) _
      (UltrafilterCantorChain.isOpen_natRange.mem_nhds ⟨0, rfl⟩)
  obtain ⟨U, hUK, hUo, h0U⟩ := mem_nhds_iff.mp hKnhds
  have hA : {k : ℕ | UltrafilterCantorChain.nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
    hUo.1 ⟨0, h0U⟩
  obtain ⟨B, hBsub, hBinf, hBnot⟩ :=
    exists_infinite_subset_notMem_hyperfilter (infinite_of_mem_hyperfilter hA)
  have hBc : Bᶜ ∈ (hyperfilter ℕ : Filter ℕ) := (hyperfilter ℕ).compl_mem_iff_notMem.mpr hBnot
  let V : ℕ → Set UltrafilterCantorChain := fun b ↦
    UltrafilterCantorChain.nat '' (insert b Bᶜ)
  have hVo : ∀ b : ℕ, IsOpen (V b) := fun b ↦ by
    have hmem : {k : ℕ | UltrafilterCantorChain.nat k ∈ V b} ∈ (hyperfilter ℕ : Filter ℕ) :=
      Filter.mem_of_superset hBc fun k hk ↦ ⟨k, Or.inr hk, rfl⟩
    refine ⟨fun _ ↦ hmem, (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ by
        have : {c | UltrafilterCantorChain.layer m c ∈ V b} = ∅ := by ext c; simp only [
            image_insert_eq, mem_insert_iff, reduceCtorEq, mem_image, mem_compl_iff, and_false,
            exists_const, or_self, ofPred_false, mem_empty_iff_false, V]
        rw [this]; exact isOpen_empty,
      (fun _ ⟨_, _, h⟩ ↦ by cases h), (fun _ _ ⟨_, _, h⟩ ↦ by cases h)⟩
  have hcov : K ⊆ ⋃ b : ℕ, V b := fun x hxK ↦ by
    obtain ⟨k, rfl⟩ := hKsub hxK
    exact mem_iUnion.mpr ⟨k, k, Or.inl rfl, rfl⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover V hVo hcov
  obtain ⟨b, hbB, hbt⟩ := (hBinf.sdiff t.finite_toSet).nonempty
  obtain ⟨i, hit, ⟨k, hk, heq⟩⟩ := mem_iUnion₂.mp (ht (hUK (hBsub hbB)))
  have hkb : k = b := UltrafilterCantorChain.nat.inj heq
  subst hkb
  rcases hk with rfl | hnotB
  · exact hbt hit
  · exact hnotB hbB

/-- `UltrafilterCantorChain` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace :
    LocallyRelativelyCompactSpace UltrafilterCantorChain := by
  have hcomp_init : ∀ B : ℕ, IsCompact
      (insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat) ∪
        ⋃ m ∈ Finset.range (B + 1), range (UltrafilterCantorChain.layer m)) := fun B ↦ by
    have hinf_comp : IsCompact
        (insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat)) :=
      isCompact_iff_finite_subcover.mpr fun {ι} U hUo hUcov ↦ by
      classical
        obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hUcov (Or.inl rfl))
        have hfin : {k : ℕ | UltrafilterCantorChain.nat k ∉ U i₀}.Finite := (hUo i₀).2.1 hi₀
        obtain ⟨t, ht⟩ := (hfin.image UltrafilterCantorChain.nat).isCompact.elim_finite_subcover
          U hUo (by rintro _ ⟨k, _, rfl⟩; exact hUcov (Or.inr ⟨k, rfl⟩))
        refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
        rcases hx with rfl | ⟨k, rfl⟩
        · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
        · by_cases hk : UltrafilterCantorChain.nat k ∈ U i₀
          · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hk⟩
          · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨k, hk, rfl⟩)
            exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
    exact hinf_comp.union (Finset.isCompact_biUnion _ fun m _ ↦ by
      rw [← image_univ]; exact isCompact_univ.image (UltrafilterCantorChain.continuous_layer m))
  have hcl_sub : ∀ (U : Set UltrafilterCantorChain) (B : ℕ),
      (∀ y ∈ U, y = UltrafilterCantorChain.infty ∨ (∃ k, y = UltrafilterCantorChain.nat k) ∨
        ∃ m ≤ B, ∃ c, y = UltrafilterCantorChain.layer m c) →
      closure U ⊆ insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat) ∪
        ⋃ m ∈ Finset.range (B + 4), range (UltrafilterCantorChain.layer m) := fun U B hB y hy ↦ by
    cases y with
    | infty => exact Or.inl (Or.inl rfl)
    | nat k => exact Or.inl (Or.inr ⟨k, rfl⟩)
    | layer m c =>
      by_cases hm : m < B + 4
      · exact Or.inr (mem_biUnion (Finset.mem_range.mpr hm) ⟨c, rfl⟩)
      · exfalso
        cases m with
        | zero => omega
        | succ m =>
          rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
          · have heq : k + k + 1 = 2 * k + 1 := by ring
            rw [heq] at hy hm
            obtain ⟨z, hzO, hzU⟩ := mem_closure_iff.mp hy
              (UltrafilterCantorChain.oddLayer k)
              (UltrafilterCantorChain.isOpen_oddLayer k) ⟨c, rfl⟩
            obtain ⟨c', rfl⟩ := hzO
            rcases hB _ hzU with h | ⟨_, h⟩ | ⟨m', hm', _, h⟩
            · cases h
            · cases h
            · have := (UltrafilterCantorChain.layer.inj h).1; omega
          · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
            rw [heq] at hy hm
            obtain ⟨z, hzE, hzU⟩ := mem_closure_iff.mp hy
              (UltrafilterCantorChain.evenStar k) (UltrafilterCantorChain.isOpen_evenStar k)
              ⟨c, Or.inr (Or.inl rfl)⟩
            rcases hzE with ⟨c', rfl | rfl | rfl⟩
            · rcases hB _ hzU with h | ⟨_, h⟩ | ⟨m', hm', _, h⟩
              · cases h
              · cases h
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
            · rcases hB _ hzU with h | ⟨_, h⟩ | ⟨m', hm', _, h⟩
              · cases h
              · cases h
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
            · rcases hB _ hzU with h | ⟨_, h⟩ | ⟨m', hm', _, h⟩
              · cases h
              · cases h
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
  refine ⟨fun x ↦ ?_⟩
  cases x with
  | infty =>
    refine ⟨UltrafilterCantorChain.topStar, UltrafilterCantorChain.isOpen_topStar, Or.inl rfl,
      (hcomp_init 4).of_isClosed_subset isClosed_closure (hcl_sub _ 1 ?_)⟩
    rintro y (rfl | ⟨k, rfl⟩ | ⟨c, rfl | rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inl ⟨k, rfl⟩)
    · exact Or.inr (Or.inr ⟨0, by omega, c, rfl⟩)
    · exact Or.inr (Or.inr ⟨1, le_rfl, c, rfl⟩)
  | nat k =>
    refine ⟨UltrafilterCantorChain.topStar, UltrafilterCantorChain.isOpen_topStar,
      Or.inr (Or.inl ⟨k, rfl⟩),
      (hcomp_init 4).of_isClosed_subset isClosed_closure (hcl_sub _ 1 ?_)⟩
    rintro y (rfl | ⟨j, rfl⟩ | ⟨c, rfl | rfl⟩)
    · exact Or.inl rfl
    · exact Or.inr (Or.inl ⟨j, rfl⟩)
    · exact Or.inr (Or.inr ⟨0, by omega, c, rfl⟩)
    · exact Or.inr (Or.inr ⟨1, le_rfl, c, rfl⟩)
  | layer m c =>
    cases m with
    | zero =>
      refine ⟨UltrafilterCantorChain.topStar, UltrafilterCantorChain.isOpen_topStar,
        Or.inr (Or.inr ⟨c, Or.inl rfl⟩),
        (hcomp_init 4).of_isClosed_subset isClosed_closure (hcl_sub _ 1 ?_)⟩
      rintro y (rfl | ⟨j, rfl⟩ | ⟨c', rfl | rfl⟩)
      · exact Or.inl rfl
      · exact Or.inr (Or.inl ⟨j, rfl⟩)
      · exact Or.inr (Or.inr ⟨0, by omega, c', rfl⟩)
      · exact Or.inr (Or.inr ⟨1, le_rfl, c', rfl⟩)
    | succ m =>
      rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
      · have heq : k + k + 1 = 2 * k + 1 := by ring
        rw [heq]
        refine ⟨UltrafilterCantorChain.oddLayer k, UltrafilterCantorChain.isOpen_oddLayer k,
          ⟨c, rfl⟩,
          (hcomp_init (2 * k + 4)).of_isClosed_subset isClosed_closure (hcl_sub _ (2 * k + 1) ?_)⟩
        rintro _ ⟨c', rfl⟩
        exact Or.inr (Or.inr ⟨2 * k + 1, le_rfl, c', rfl⟩)
      · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
        rw [heq]
        refine ⟨UltrafilterCantorChain.evenStar k, UltrafilterCantorChain.isOpen_evenStar k,
          ⟨c, Or.inr (Or.inl rfl)⟩,
          (hcomp_init (2 * k + 6)).of_isClosed_subset isClosed_closure (hcl_sub _ (2 * k + 3) ?_)⟩
        rintro _ ⟨c', rfl | rfl | rfl⟩
        · exact Or.inr (Or.inr ⟨2 * k + 1, by omega, c', rfl⟩)
        · exact Or.inr (Or.inr ⟨2 * k + 2, by omega, c', rfl⟩)
        · exact Or.inr (Or.inr ⟨2 * k + 3, le_rfl, c', rfl⟩)

/-- `UltrafilterCantorChain` is of second category. -/
theorem secondCategory : ¬IsMeagre (univ : Set UltrafilterCantorChain) := by
  have hemb : IsOpenEmbedding (UltrafilterCantorChain.layer 1) := by
    refine .of_continuous_injective_isOpenMap (UltrafilterCantorChain.continuous_layer 1)
      (fun _ _ h ↦ (UltrafilterCantorChain.layer.inj h).2) fun W hWo ↦ ?_
    refine ⟨(fun ⟨_, _, _, h⟩ ↦ by cases h), (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ ?_,
      (fun _ ⟨_, _, h⟩ ↦ by have := (UltrafilterCantorChain.layer.inj h).1; omega),
      (fun _ _ ⟨_, _, h⟩ ↦ by have := (UltrafilterCantorChain.layer.inj h).1; omega)⟩
    by_cases hm : m = 1
    · subst hm
      have : {c : ℕ → Bool | UltrafilterCantorChain.layer 1 c ∈
          UltrafilterCantorChain.layer 1 '' W} = W := by ext c; simp only [mem_image,
              UltrafilterCantorChain.layer.injEq, true_and, exists_eq_right, ofPred_mem_eq]
      rw [this]; exact hWo
    · have : {c : ℕ → Bool | UltrafilterCantorChain.layer m c ∈
          UltrafilterCantorChain.layer 1 '' W} = ∅ := by
        ext c; simp only [mem_ofPred_eq, mem_image, UltrafilterCantorChain.layer.injEq,
          mem_empty_iff_false, iff_false, not_exists]; intro _ h; exact hm h.2.1.symm
      rw [this]; exact isOpen_empty
  exact not_isMeagre_univ_of_open_baire hemb

/-- `UltrafilterCantorChain` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace UltrafilterCantorChain := by
  intro hsr
  let U : Set UltrafilterCantorChain :=
    insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat) \
      {UltrafilterCantorChain.nat 0}
  have hUo : IsOpen U := UltrafilterCantorChain.isOpen_inftyNat.sdiff isClosed_singleton
  have hinfU : UltrafilterCantorChain.infty ∈ U := ⟨Or.inl rfl, by simp⟩
  obtain ⟨V, hVreg, hinfV, hVU⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open hinfU hUo
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hfin : {k : ℕ | UltrafilterCantorChain.nat k ∉ V}.Finite := hVo.2.1 hinfV
  have hV_nat : {k : ℕ | UltrafilterCantorChain.nat k ∈ V} ∈ (hyperfilter ℕ : Filter ℕ) :=
    hyperfilter_le_cofinite (mem_cofinite.mpr hfin)
  have hsub_cl :
      insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat) ⊆ closure V := by
    rintro y (rfl | ⟨k, rfl⟩)
    · exact subset_closure hinfV
    · rw [mem_closure_iff]
      intro W hWo hkW
      obtain ⟨m, hmW, hmV⟩ := (hyperfilter ℕ).nonempty_of_mem (inter_mem (hWo.1 ⟨k, hkW⟩) hV_nat)
      exact ⟨UltrafilterCantorChain.nat m, hmW, hmV⟩
  have hmem_int : UltrafilterCantorChain.nat 0 ∈ interior (closure V) :=
    interior_maximal hsub_cl UltrafilterCantorChain.isOpen_inftyNat (Or.inr ⟨0, rfl⟩)
  rw [hVreg] at hmem_int
  exact (hVU hmem_int).2 rfl

/-- `UltrafilterCantorChain` is separable. -/
theorem separableSpace : SeparableSpace UltrafilterCantorChain := by
  obtain ⟨D, hDc, hDd⟩ := exists_countable_dense (ℕ → Bool)
  let S : Set UltrafilterCantorChain :=
    insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat) ∪
      ⋃ m : ℕ, UltrafilterCantorChain.layer m '' D
  refine ⟨⟨S, ((countable_range _).insert _).union (countable_iUnion fun m ↦ hDc.image _), ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  cases x with
  | infty => exact ⟨UltrafilterCantorChain.infty, hxU, Or.inl (Or.inl rfl)⟩
  | nat k => exact ⟨UltrafilterCantorChain.nat k, hxU, Or.inl (Or.inr ⟨k, rfl⟩)⟩
  | layer m c =>
    obtain ⟨c', hc'U, hc'D⟩ := dense_iff_inter_open.mp hDd _ (hUo.2.2.1 m) ⟨c, hxU⟩
    exact ⟨UltrafilterCantorChain.layer m c', hc'U, Or.inr (mem_iUnion.mpr ⟨m, c', hc'D, rfl⟩)⟩

/-- `UltrafilterCantorChain` is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace UltrafilterCantorChain := by
  classical
  intro hseq
  let S : Set UltrafilterCantorChain :=
    insert UltrafilterCantorChain.infty (range UltrafilterCantorChain.nat \
      {UltrafilterCantorChain.nat 0})
  have hSsc : IsSeqClosed S := by
    intro u x huS htend
    by_contra hxnot
    have hno_nat : ∀ k : ℕ, ∀ᶠ n in atTop, u n ≠ UltrafilterCantorChain.nat k := fun k ↦ by
      by_cases hkx : x = UltrafilterCantorChain.nat k
      · subst hkx
        have hk0 : k = 0 := by
          by_contra hne
          exact hxnot (Or.inr ⟨⟨k, rfl⟩, fun h ↦ hne (UltrafilterCantorChain.nat.inj h)⟩)
        subst hk0
        exact Eventually.of_forall fun n h ↦ by
          rcases huS n with h1 | ⟨_, h2⟩
          · rw [h] at h1; cases h1
          · exact h2 h
      · exact (tendsto_nhds.mp htend) _ isClosed_singleton.isOpen_compl hkx
    -- `x` cannot be `infty`, and cannot be in `layer m` for `m ≥ 1`.
    cases x with
    | infty => exact hxnot (Or.inl rfl)
    | nat k =>
      have hk0 : k = 0 := by
        by_contra hne
        exact hxnot (Or.inr ⟨⟨k, rfl⟩, fun h ↦ hne (UltrafilterCantorChain.nat.inj h)⟩)
      subst hk0
      have hev_nat : ∀ᶠ n in atTop, u n ∈ range UltrafilterCantorChain.nat :=
        (tendsto_nhds.mp htend) _ UltrafilterCantorChain.isOpen_natRange ⟨0, rfl⟩
      obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp hev_nat
      let a : ℕ → ℕ := fun n ↦
        if h : ∃ j, u (n + N₀) = UltrafilterCantorChain.nat j then h.choose else 0
      have ha_eq : ∀ n, u (n + N₀) = UltrafilterCantorChain.nat (a n) := fun n ↦ by
        obtain ⟨j, hj⟩ := hN₀ (n + N₀) (Nat.le_add_left N₀ n)
        have hex : ∃ i, u (n + N₀) = UltrafilterCantorChain.nat i := ⟨j, hj.symm⟩
        simpa only [dite_eq_left hex, a] using hex.choose_spec
      have hinf : (range a).Infinite := by
        intro hfin
        have hfin' : ∀ j ∈ range a, ∀ᶠ n in atTop, a n ≠ j := fun j _ ↦ by
          obtain ⟨M, hM⟩ := eventually_atTop.mp (hno_nat j)
          refine eventually_atTop.mpr ⟨M, fun n hn h ↦ hM (n + N₀) (by omega) ?_⟩
          rw [ha_eq n, h]
        obtain ⟨M, hM⟩ := eventually_atTop.mp (hfin.eventually_all.mpr hfin')
        exact hM M le_rfl (a M) (mem_range_self M) rfl
      obtain ⟨A, hA, hfreq⟩ := exists_mem_hyperfilter_frequently_notMem hinf
      let U : Set UltrafilterCantorChain := UltrafilterCantorChain.nat '' insert 0 A
      have hUo : IsOpen U := by
        have hmem : {j | UltrafilterCantorChain.nat j ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
          Filter.mem_of_superset hA fun j hj ↦ ⟨j, Or.inr hj, rfl⟩
        refine ⟨fun _ ↦ hmem, (fun ⟨_, _, h⟩ ↦ by cases h), fun m ↦ by
            have : {c | UltrafilterCantorChain.layer m c ∈ U} = ∅ := by ext c; simp only [
                image_insert_eq, mem_insert_iff, reduceCtorEq, mem_image, and_false, exists_const,
                or_self, ofPred_false, mem_empty_iff_false, U]
            rw [this]; exact isOpen_empty,
          (fun _ ⟨_, _, h⟩ ↦ by cases h), (fun _ _ ⟨_, _, h⟩ ↦ by cases h)⟩
      obtain ⟨M, hM⟩ := eventually_atTop.mp ((tendsto_nhds.mp htend) U hUo ⟨0, Or.inl rfl, rfl⟩)
      obtain ⟨n, hn, hnotA⟩ := hfreq M
      have hmemU : UltrafilterCantorChain.nat (a n) ∈ U := ha_eq n ▸ hM (n + N₀) (by omega)
      obtain ⟨j, hj, heq⟩ := hmemU
      have hja : j = a n := UltrafilterCantorChain.nat.inj heq
      subst hja
      rcases hj with h0 | hjA
      · rcases huS (n + N₀) with h1 | ⟨_, h2⟩
        · rw [ha_eq n, h0] at h1; cases h1
        · exact h2 (by simp only [ha_eq n, h0, mem_singleton_iff])
      · exact hnotA hjA
    | layer m c =>
      cases m with
      | zero =>
        -- `layer 0 c` has open neighbourhood `{infty}ᶜ`, so eventually `u n ∈ range nat`.
        have hev_nat : ∀ᶠ n in atTop, u n ∈ range UltrafilterCantorChain.nat := by
          filter_upwards [(tendsto_nhds.mp htend) _ isClosed_singleton.isOpen_compl
            (show UltrafilterCantorChain.layer 0 c ≠ UltrafilterCantorChain.infty by simp)] with
            n hn
          rcases huS n with h1 | ⟨h2, _⟩
          · exact (hn h1).elim
          · exact h2
        obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp hev_nat
        let a : ℕ → ℕ := fun n ↦
          if h : ∃ j, u (n + N₀) = UltrafilterCantorChain.nat j then h.choose else 0
        have ha_eq : ∀ n, u (n + N₀) = UltrafilterCantorChain.nat (a n) := fun n ↦ by
          obtain ⟨j, hj⟩ := hN₀ (n + N₀) (Nat.le_add_left N₀ n)
          have hex : ∃ i, u (n + N₀) = UltrafilterCantorChain.nat i := ⟨j, hj.symm⟩
          simpa only [dite_eq_left hex, a] using hex.choose_spec
        have hinf : (range a).Infinite := by
          intro hfin
          have hfin' : ∀ j ∈ range a, ∀ᶠ n in atTop, a n ≠ j := fun j _ ↦ by
            obtain ⟨M, hM⟩ := eventually_atTop.mp (hno_nat j)
            refine eventually_atTop.mpr ⟨M, fun n hn h ↦ hM (n + N₀) (by omega) ?_⟩
            rw [ha_eq n, h]
          obtain ⟨M, hM⟩ := eventually_atTop.mp (hfin.eventually_all.mpr hfin')
          exact hM M le_rfl (a M) (mem_range_self M) rfl
        obtain ⟨A, hA, hfreq⟩ := exists_mem_hyperfilter_frequently_notMem hinf
        let U : Set UltrafilterCantorChain :=
          {z | ∃ c', z = UltrafilterCantorChain.layer 0 c' ∨
            z = UltrafilterCantorChain.layer 1 c'} ∪
            UltrafilterCantorChain.nat '' A
        have hUo : IsOpen U := by
          have hmem : {j | UltrafilterCantorChain.nat j ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
            Filter.mem_of_superset hA fun j hj ↦ Or.inr ⟨j, hj, rfl⟩
          refine ⟨fun _ ↦ hmem, (fun h ↦ by rcases h with ⟨_, h | h⟩ | ⟨_, _, h⟩ <;> cases h),
            fun j ↦ ?_,
            fun d _ ↦ ⟨hmem, (Set.univ : Set (ℕ → Bool)), isOpen_univ, mem_univ d,
              fun c' _ _ ↦ Or.inl ⟨c', Or.inr rfl⟩⟩,
            (fun _ _ h ↦ by
              rcases h with ⟨_, h | h⟩ | ⟨_, _, h⟩
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
              · have := (UltrafilterCantorChain.layer.inj h).1; omega
              · cases h)⟩
          by_cases hj : j = 0 ∨ j = 1
          · have : {c' | UltrafilterCantorChain.layer j c' ∈ U} = (Set.univ : Set (ℕ → Bool)) := by
              ext c'; simp only [U, mem_ofPred_eq, mem_univ, iff_true]
              rcases hj with rfl | rfl
              · exact Or.inl ⟨c', Or.inl rfl⟩
              · exact Or.inl ⟨c', Or.inr rfl⟩
            rw [this]; exact isOpen_univ
          · have : {c' | UltrafilterCantorChain.layer j c' ∈ U} = ∅ := by
              ext c'; simp only [U, mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false,
                iff_false]
              rintro (⟨_, h | h⟩ | ⟨_, _, h⟩)
              · exact hj (Or.inl (UltrafilterCantorChain.layer.inj h).1)
              · exact hj (Or.inr (UltrafilterCantorChain.layer.inj h).1)
              · cases h
            rw [this]; exact isOpen_empty
        obtain ⟨M, hM⟩ := eventually_atTop.mp
          ((tendsto_nhds.mp htend) U hUo (Or.inl ⟨c, Or.inl rfl⟩))
        obtain ⟨n, hn, hnotA⟩ := hfreq M
        rcases (ha_eq n ▸ hM (n + N₀) (by omega) : UltrafilterCantorChain.nat (a n) ∈ U) with
          ⟨_, h | h⟩ | ⟨j, hjA, heq⟩
        · cases h
        · cases h
        · exact hnotA ((UltrafilterCantorChain.nat.inj heq) ▸ hjA)
      | succ m =>
        rcases Nat.even_or_odd m with ⟨k, rfl⟩ | ⟨k, rfl⟩
        · have heq : k + k + 1 = 2 * k + 1 := by ring
          rw [heq] at htend
          obtain ⟨n, hn⟩ := Filter.Eventually.exists
            ((tendsto_nhds.mp htend) _ (UltrafilterCantorChain.isOpen_oddLayer k) ⟨c, rfl⟩)
          rcases huS n with h1 | ⟨⟨j, h2⟩, _⟩
          · obtain ⟨_, h⟩ := hn; rw [h1] at h; cases h
          · obtain ⟨_, h⟩ := hn; rw [← h2] at h; cases h
        · have heq : 2 * k + 1 + 1 = 2 * k + 2 := by ring
          rw [heq] at htend
          obtain ⟨n, hn⟩ := Filter.Eventually.exists
            ((tendsto_nhds.mp htend) _ (UltrafilterCantorChain.isOpen_evenStar k)
              ⟨c, Or.inr (Or.inl rfl)⟩)
          rcases huS n with h1 | ⟨⟨j, h2⟩, _⟩
          · rcases hn with ⟨_, h | h | h⟩ <;> (rw [h1] at h; cases h)
          · rcases hn with ⟨_, h | h | h⟩ <;> (rw [← h2] at h; cases h)
  have hScl : IsClosed S := hSsc.isClosed
  have h0cl : UltrafilterCantorChain.nat 0 ∈ closure S := by
    rw [mem_closure_iff]
    intro U hUo h0U
    have hA : {k : ℕ | UltrafilterCantorChain.nat k ∈ U} ∈ (hyperfilter ℕ : Filter ℕ) :=
      hUo.1 ⟨0, h0U⟩
    obtain ⟨k, hkU, hk0⟩ := (hyperfilter ℕ).nonempty_of_mem
      (inter_mem hA (hyperfilter_le_cofinite (finite_singleton 0).compl_mem_cofinite))
    exact ⟨UltrafilterCantorChain.nat k, hkU, Or.inr ⟨⟨k, rfl⟩,
      fun h ↦ hk0 (UltrafilterCantorChain.nat.inj h)⟩⟩
  rw [hScl.closure_eq] at h0cl
  rcases h0cl with h | ⟨_, h⟩
  · cases h
  · exact h rfl

/-- `UltrafilterCantorChain` does not have unique sequential limits. -/
theorem not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace UltrafilterCantorChain := by
  intro hus
  obtain ⟨c₀, u, hne, htend⟩ := cantor_exists_distinct_tendsto
  have h1 : Tendsto (fun n ↦ UltrafilterCantorChain.layer 1 (u n)) atTop
      (𝓝 (UltrafilterCantorChain.layer 1 c₀)) :=
    ((UltrafilterCantorChain.continuous_layer 1).tendsto c₀).comp htend
  have h2 : Tendsto (fun n ↦ UltrafilterCantorChain.layer 1 (u n)) atTop
      (𝓝 (UltrafilterCantorChain.layer 0 c₀)) := by
    rw [tendsto_nhds]
    intro U hUo hc₀U
    obtain ⟨-, W, hWo, hc₀W, hW⟩ := hUo.2.2.2.1 c₀ hc₀U
    filter_upwards [(tendsto_nhds.mp htend) W hWo hc₀W] with n hn
    exact hW (u n) hn (hne n)
  have heq := hus.eq_of_tendsto h1 h2
  have := (UltrafilterCantorChain.layer.inj heq).1
  omega

end UltrafilterCantorChain

/-! ### 5. `UltrafilterDoubledRationals` and `UltrafilterDoubledRudinRationals` -/

section UltrafilterDoubleSpaceHelpers

open T1NonLocallyConnectedBiconnected

/-- `UltrafilterDoubleSpace U` is not semiregular. -/
private theorem ultrafilterDouble_not_semiregularSpace (U : Type*) [TopologicalSpace U]
    [T1Space U] : ¬SemiregularSpace (UltrafilterDoubleSpace U) := by
  intro hsr
  let _ : T1Space (UltrafilterDoubleSpace U) := UltrafilterDoubleSpace.t1Space
  let O : Set (UltrafilterDoubleSpace U) :=
    range UltrafilterDoubleSpace.nat \ {UltrafilterDoubleSpace.nat 1}
  have hOo : IsOpen O := UltrafilterDoubleSpace.isOpen_range_nat.sdiff isClosed_singleton
  have h0O : UltrafilterDoubleSpace.nat 0 ∈ O := ⟨⟨0, rfl⟩, by simp⟩
  obtain ⟨V, hVreg, h0V, hVO⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open h0O hOo
  have hVo : IsOpen V := hVreg ▸ isOpen_interior
  have hV_nat : UltrafilterDoubleSpace.nat ⁻¹' V ∈ (hyperfilter ℕ : Filter ℕ) :=
    UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hVo h0V
  have hsub_cl : range (UltrafilterDoubleSpace.nat : ℕ → UltrafilterDoubleSpace U) ⊆ closure V := by
    rintro _ ⟨k, rfl⟩
    rw [mem_closure_iff]
    intro W hWo hkW
    obtain ⟨m, hmW, hmV⟩ := (hyperfilter ℕ).nonempty_of_mem
      (inter_mem (UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hWo hkW) hV_nat)
    exact ⟨UltrafilterDoubleSpace.nat m, hmW, hmV⟩
  have hmem_int : UltrafilterDoubleSpace.nat 1 ∈ interior (closure V) :=
    interior_maximal hsub_cl UltrafilterDoubleSpace.isOpen_range_nat ⟨1, rfl⟩
  rw [hVreg] at hmem_int
  exact (hVO hmem_int).2 rfl

/-- `UltrafilterDoubleSpace U` is not coherent whenever `U` is `T₁` and contains a nontrivial
convergent sequence `u n → u₀` with `u n ≠ u₀`. -/
private theorem ultrafilterDouble_not_coherentSpace {U : Type*} [TopologicalSpace U] [T1Space U]
    {u : ℕ → U} {u₀ : U} (hne : ∀ n, u n ≠ u₀) (hinj : Function.Injective u)
    (htend : Tendsto u atTop (𝓝 u₀)) (hdisc : ∀ n, IsOpen ({u n} : Set U) ∨
      ∃ W : Set U, IsOpen W ∧ u n ∈ W ∧ ∀ m, u m ∈ W → m = n) :
    ¬CoherentSpace (UltrafilterDoubleSpace U) := by
  intro hcoh
  let _ : T1Space (UltrafilterDoubleSpace U) := UltrafilterDoubleSpace.t1Space
  let K₁ : Set (UltrafilterDoubleSpace U) :=
    insert (UltrafilterDoubleSpace.base u₀) (UltrafilterDoubleSpace.base '' range u)
  let K₂ : Set (UltrafilterDoubleSpace U) :=
    insert (UltrafilterDoubleSpace.dup u₀) (UltrafilterDoubleSpace.base '' range u)
  have hK₁ : IsCompact K₁ := isCompact_iff_finite_subcover.mpr fun {ι} V hVo hVcov ↦ by
      classical
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hVcov (Or.inl rfl))
    obtain ⟨N, hN⟩ := eventually_atTop.mp
      ((tendsto_nhds.mp htend) _ (UltrafilterDoubleSpace.isOpen_iff.mp (hVo i₀)).2.1 hi₀)
    obtain ⟨t, ht⟩ := (((Finset.finite_toSet (Finset.range N)).image
      (fun n ↦ UltrafilterDoubleSpace.base (u n))).isCompact).elim_finite_subcover V hVo
      (by rintro _ ⟨n, _, rfl⟩; exact hVcov (Or.inr ⟨u n, ⟨n, rfl⟩, rfl⟩))
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨_, ⟨n, rfl⟩, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨n, Finset.mem_range.mpr hn, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hN n (Nat.le_of_not_lt hn)⟩
  have hK₂ : IsCompact K₂ := isCompact_iff_finite_subcover.mpr fun {ι} V hVo hVcov ↦ by
      classical
    obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp (hVcov (Or.inl rfl))
    obtain ⟨-, W, hWo, hu₀W, hWsub⟩ :=
      (UltrafilterDoubleSpace.isOpen_iff.mp (hVo i₀)).2.2 u₀ hi₀
    obtain ⟨N, hN⟩ := eventually_atTop.mp ((tendsto_nhds.mp htend) W hWo hu₀W)
    obtain ⟨t, ht⟩ := (((Finset.finite_toSet (Finset.range N)).image
      (fun n ↦ UltrafilterDoubleSpace.base (u n))).isCompact).elim_finite_subcover V hVo
      (by rintro _ ⟨n, _, rfl⟩; exact hVcov (Or.inr ⟨u n, ⟨n, rfl⟩, rfl⟩))
    refine ⟨insert i₀ t, fun x hx ↦ ?_⟩
    rcases hx with rfl | ⟨_, ⟨n, rfl⟩, rfl⟩
    · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
    · by_cases hn : n < N
      · obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht ⟨n, Finset.mem_range.mpr hn, rfl⟩)
        exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem hit, hi⟩
      · exact mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _,
          hWsub ⟨hN n (Nat.le_of_not_lt hn), hne n⟩⟩
  have hinter : IsCompact (K₁ ∩ K₂) :=
    hcoh.isCompact_inter K₁ K₂ hK₁ (isSaturated_of_t1Space K₁) hK₂ (isSaturated_of_t1Space K₂)
  have heq : K₁ ∩ K₂ = UltrafilterDoubleSpace.base '' range u := by
    ext x
    simp only [K₁, K₂, mem_inter_iff, mem_insert_iff, mem_image, mem_range]
    constructor
    · rintro ⟨rfl | ⟨_, ⟨n, rfl⟩, rfl⟩, h2 | ⟨_, ⟨m, rfl⟩, hm⟩⟩
      · cases h2
      · exact ⟨u m, ⟨m, rfl⟩, hm⟩
      · cases h2
      · exact ⟨u n, ⟨n, rfl⟩, rfl⟩
    · rintro ⟨_, ⟨n, rfl⟩, rfl⟩
      exact ⟨Or.inr ⟨u n, ⟨n, rfl⟩, rfl⟩, Or.inr ⟨u n, ⟨n, rfl⟩, rfl⟩⟩
  rw [heq] at hinter
  have hpick : ∀ n : ℕ, ∃ W : Set U, IsOpen W ∧ u n ∈ W ∧ ∀ m, u m ∈ W → m = n := fun n ↦ by
    rcases hdisc n with ho | ⟨W, hWo, hmem, huniq⟩
    · exact ⟨{u n}, ho, rfl, fun m hm ↦ hinj (mem_singleton_iff.mp hm)⟩
    · exact ⟨W, hWo, hmem, huniq⟩
  choose W hWo hWmem hWuniq using hpick
  let V : ℕ → Set (UltrafilterDoubleSpace U) := fun n ↦ UltrafilterDoubleSpace.base '' W n
  have hVo : ∀ n, IsOpen (V n) := fun n ↦
    UltrafilterDoubleSpace.isOpenEmbedding_base.isOpenMap _ (hWo n)
  obtain ⟨t, ht⟩ := hinter.elim_finite_subcover V hVo
    (by rintro _ ⟨_, ⟨n, rfl⟩, rfl⟩; exact mem_iUnion.mpr ⟨n, u n, hWmem n, rfl⟩)
  let M := t.sup id + 1
  obtain ⟨i, hit, ⟨y, hyW, heq'⟩⟩ := mem_iUnion₂.mp (ht ⟨u M, ⟨M, rfl⟩, rfl⟩)
  have hyM : y = u M := by cases heq'; rfl
  have hMi : M = i := hWuniq i M (hyM ▸ hyW)
  have hle : i ≤ t.sup id := Finset.le_sup (f := id) hit
  omega

/-- `UltrafilterDoubleSpace U` does not have unique sequential limits whenever `U` has a
sequence `u n → u₀` with `u n ≠ u₀`. -/
private theorem ultrafilterDouble_not_uniqueSequentialLimitsSpace {U : Type*} [TopologicalSpace U]
    {u : ℕ → U} {u₀ : U} (hne : ∀ n, u n ≠ u₀) (htend : Tendsto u atTop (𝓝 u₀)) :
    ¬UniqueSequentialLimitsSpace (UltrafilterDoubleSpace U) := by
  intro hus
  have h1 : Tendsto (fun n ↦ UltrafilterDoubleSpace.base (u n)) atTop
      (𝓝 (UltrafilterDoubleSpace.base u₀)) :=
    (UltrafilterDoubleSpace.isOpenEmbedding_base.continuous.tendsto u₀).comp htend
  have h2 : Tendsto (fun n ↦ UltrafilterDoubleSpace.base (u n)) atTop
      (𝓝 (UltrafilterDoubleSpace.dup u₀)) := by
    rw [tendsto_nhds]
    intro O hOo hu₀O
    obtain ⟨-, W, hWo, hu₀W, hWsub⟩ := (UltrafilterDoubleSpace.isOpen_iff.mp hOo).2.2 u₀ hu₀O
    filter_upwards [(tendsto_nhds.mp htend) W hWo hu₀W] with n hn
    exact hWsub ⟨hn, hne n⟩
  have heq := hus.eq_of_tendsto h1 h2
  cases heq

/-- `UltrafilterDoubleSpace U` is not sequential whenever `U` is `T₁`. -/
private theorem ultrafilterDouble_not_sequentialSpace (U : Type*) [TopologicalSpace U]
    [T1Space U] : ¬SequentialSpace (UltrafilterDoubleSpace U) := by
  intro hseq
  let _ : T1Space (UltrafilterDoubleSpace U) := UltrafilterDoubleSpace.t1Space
  let S : Set (UltrafilterDoubleSpace U) :=
    range UltrafilterDoubleSpace.nat \ {UltrafilterDoubleSpace.nat 0}
  have hSsc : IsSeqClosed S := by
    intro u x huS htend
    by_contra hxnot
    have hno_nat : ∀ k : ℕ, ∀ᶠ n in atTop, u n ≠ UltrafilterDoubleSpace.nat k := fun k ↦ by
      by_cases hkx : x = UltrafilterDoubleSpace.nat k
      · subst hkx
        have hk0 : k = 0 := by
          by_contra hne
          exact hxnot ⟨⟨k, rfl⟩, fun h ↦ hne (by cases h; rfl)⟩
        subst hk0
        exact Eventually.of_forall fun n h ↦ (huS n).2 h
      · exact (tendsto_nhds.mp htend) _ isClosed_singleton.isOpen_compl hkx
    let a : ℕ → ℕ := fun n ↦ (huS n).1.choose
    have ha_eq : ∀ n, u n = UltrafilterDoubleSpace.nat (a n) := fun n ↦ (huS n).1.choose_spec.symm
    have hinf : (range a).Infinite := by
      intro hfin
      have hfin' : ∀ j ∈ range a, ∀ᶠ n in atTop, a n ≠ j := fun j _ ↦ by
        obtain ⟨M, hM⟩ := eventually_atTop.mp (hno_nat j)
        refine eventually_atTop.mpr ⟨M, fun n hn h ↦ hM n hn (by rw [ha_eq n, h])⟩
      obtain ⟨M, hM⟩ := eventually_atTop.mp (hfin.eventually_all.mpr hfin')
      exact hM M le_rfl (a M) (mem_range_self M) rfl
    obtain ⟨A, hA, hfreq⟩ := exists_mem_hyperfilter_frequently_notMem hinf
    cases x with
    | nat k =>
      have hk0 : k = 0 := by
        by_contra hne
        exact hxnot ⟨⟨k, rfl⟩, fun h ↦ hne (by cases h; rfl)⟩
      subst hk0
      let O : Set (UltrafilterDoubleSpace U) := UltrafilterDoubleSpace.nat '' insert 0 A
      have hOo : IsOpen O := UltrafilterDoubleSpace.isOpen_image_nat
        (Filter.mem_of_superset hA (subset_insert 0 A))
      obtain ⟨M, hM⟩ := eventually_atTop.mp ((tendsto_nhds.mp htend) O hOo ⟨0, Or.inl rfl, rfl⟩)
      obtain ⟨n, hn, hnotA⟩ := hfreq M
      obtain ⟨j, hj, heq⟩ := (ha_eq n ▸ hM n hn : UltrafilterDoubleSpace.nat (a n) ∈ O)
      have hja : j = a n := by cases heq; rfl
      subst hja
      rcases hj with h0 | hjA
      · exact (huS n).2 (by simp only [ha_eq n, h0, mem_singleton_iff])
      · exact hnotA hjA
    | base v =>
      obtain ⟨n, hn⟩ := Filter.Eventually.exists
        ((tendsto_nhds.mp htend) _
          UltrafilterDoubleSpace.isOpenEmbedding_base.isOpen_range ⟨v, rfl⟩)
      obtain ⟨w, hw⟩ := hn
      rw [ha_eq n] at hw
      cases hw
    | dup v =>
      let O : Set (UltrafilterDoubleSpace U) :=
        UltrafilterDoubleSpace.nat '' A ∪ range UltrafilterDoubleSpace.base ∪
          range UltrafilterDoubleSpace.dup
      have hOo : IsOpen O := by
        have hpre : UltrafilterDoubleSpace.nat ⁻¹' O = A := by
          ext j; simp only [preimage_union, mem_union, mem_preimage, mem_image,
              UltrafilterDoubleSpace.nat.injEq, exists_eq_right, mem_range, reduceCtorEq,
              exists_false, or_false, O]
        refine UltrafilterDoubleSpace.isOpen_iff.mpr ⟨Or.inl (hpre ▸ hA), ?_, fun w _ ↦
          ⟨hpre ▸ hA, (Set.univ : Set U), isOpen_univ, trivial, fun _ _ ↦ Or.inl (Or.inr ⟨_, rfl⟩)⟩⟩
        have : UltrafilterDoubleSpace.base ⁻¹' O = (Set.univ : Set U) := by ext w; simp only [
            preimage_union, preimage_range, subset_univ, sup_of_le_right, sup_of_le_left, mem_univ,
            O]
        rw [this]; exact isOpen_univ
      obtain ⟨M, hM⟩ := eventually_atTop.mp
        ((tendsto_nhds.mp htend) O hOo (Or.inr ⟨v, rfl⟩))
      obtain ⟨n, hn, hnotA⟩ := hfreq M
      rcases (ha_eq n ▸ hM n hn : UltrafilterDoubleSpace.nat (a n) ∈ O) with
        (⟨j, hjA, heq⟩ | ⟨_, heq⟩) | ⟨_, heq⟩
      · have hja : j = a n := by cases heq; rfl
        exact hnotA (hja ▸ hjA)
      · cases heq
      · cases heq
  have hScl : IsClosed S := hSsc.isClosed
  have h0cl : UltrafilterDoubleSpace.nat 0 ∈ closure S := by
    rw [mem_closure_iff]
    intro O hOo h0O
    have hA := UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hOo h0O
    obtain ⟨k, hkO, hk0⟩ := (hyperfilter ℕ).nonempty_of_mem
      (inter_mem hA (hyperfilter_le_cofinite (finite_singleton 0).compl_mem_cofinite))
    exact ⟨UltrafilterDoubleSpace.nat k, hkO, ⟨k, rfl⟩, fun h ↦ hk0 (by cases h; rfl)⟩
  rw [hScl.closure_eq] at h0cl
  exact h0cl.2 rfl

/-- `UltrafilterDoubleSpace (Y × ℚ)` (and `UltrafilterDoubleSpace ℚ`) is not weakly locally
compact: around any `base`-point, an irrational cut yields a monotone open cover with no finite
subcover. -/
private theorem ultrafilterDouble_not_weaklyLocallyCompactSpace_of_rat_proj {U : Type*}
    [TopologicalSpace U] (p : U → ℚ) (hp : Continuous p) (u₀ : U)
    (hopen_img : ∀ W : Set U, IsOpen W → u₀ ∈ W →
      ∃ ε : ℝ, 0 < ε ∧ ∀ q : ℚ, |(q : ℝ) - (p u₀ : ℝ)| < ε → ∃ u ∈ W, p u = q) :
    ¬WeaklyLocallyCompactSpace (UltrafilterDoubleSpace U) := by
  intro hwlc
  obtain ⟨K, hKcomp, hKnhds⟩ := hwlc.exists_compact_mem_nhds (UltrafilterDoubleSpace.base u₀)
  obtain ⟨V, hVK, hVo, hu₀V⟩ := mem_nhds_iff.mp hKnhds
  obtain ⟨ε, hε, hrat⟩ := hopen_img (UltrafilterDoubleSpace.base ⁻¹' V)
    (UltrafilterDoubleSpace.isOpen_iff.mp hVo).2.1 hu₀V
  -- Pick an irrational `α` in `((p u₀ : ℝ), (p u₀ : ℝ) + ε)`.
  obtain ⟨α, hα_irr, hα_lo, hα_hi⟩ :
      ∃ α : ℝ, Irrational α ∧ (p u₀ : ℝ) < α ∧ α < (p u₀ : ℝ) + ε := by
    obtain ⟨q, hq_lo, hq_hi⟩ := exists_rat_btwn (show (p u₀ : ℝ) < (p u₀ : ℝ) + ε / 2 by linarith)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (show (0 : ℝ) < min (ε / 2) (Real.sqrt 2 / 2) by
      have : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
      exact lt_min (half_pos hε) (half_pos this))
    -- Actually simpler: `q + Real.sqrt 2 / (m + 1)` for large `m`!
    obtain ⟨m, hm⟩ := exists_nat_gt (Real.sqrt 2 / (ε / 2))
    have hmpos : (0 : ℝ) < (m : ℝ) + 1 := by positivity
    let α : ℝ := (q : ℝ) + Real.sqrt 2 / ((m : ℝ) + 1)
    have hsqrt_pos : 0 < Real.sqrt 2 := Real.sqrt_pos.mpr (by norm_num)
    have hstep_pos : 0 < Real.sqrt 2 / ((m : ℝ) + 1) := div_pos hsqrt_pos hmpos
    have hstep_lt : Real.sqrt 2 / ((m : ℝ) + 1) < ε / 2 := by
      rw [div_lt_iff₀ hmpos]
      have h1 : Real.sqrt 2 / (ε / 2) < (m : ℝ) + 1 := hm.trans (by linarith)
      have h2 := (div_lt_iff₀ (half_pos hε)).mp h1
      linarith
    refine ⟨α, ?_, by linarith, by linarith⟩
    have hirr : Irrational (Real.sqrt 2 / ((m : ℝ) + 1)) := by
      have h1 : Irrational (Real.sqrt 2) := irrational_sqrt_two
      have h2 : ((m : ℝ) + 1 : ℝ) = (((m + 1 : ℕ) : ℚ) : ℝ) := by push_cast; rfl
      rw [h2]
      exact h1.div_ratCast (by positivity)
    exact hirr.ratCast_add q
  let O : ℕ → Set (UltrafilterDoubleSpace U) := fun n ↦
    {x | match x with
      | .nat _ => True
      | .base u => 1 / ((n : ℝ) + 1) < |(p u : ℝ) - α|
      | .dup u => 1 / ((n : ℝ) + 1) < |(p u : ℝ) - α|}
  have hOo : ∀ n, IsOpen (O n) := fun n ↦ by
    have hcast_cont : Continuous (fun q : ℚ ↦ (q : ℝ)) :=
      (isometry_iff_dist_eq.mpr fun a b ↦ by rw [Rat.dist_eq, Real.dist_eq]).continuous
    have hopenU : IsOpen {u : U | 1 / ((n : ℝ) + 1) < |(p u : ℝ) - α|} :=
      isOpen_lt continuous_const (((hcast_cont.comp hp).sub continuous_const).abs)
    refine UltrafilterDoubleSpace.isOpen_iff.mpr ⟨Or.inl univ_mem, hopenU, fun u hu ↦
      ⟨univ_mem, {v : U | 1 / ((n : ℝ) + 1) < |(p v : ℝ) - α|}, hopenU, hu, fun _ hv ↦ hv.1⟩⟩
  have hcov : K ⊆ ⋃ n : ℕ, O n := fun x _ ↦ by
    cases x with
    | nat _ => exact mem_iUnion.mpr ⟨0, trivial⟩
    | base u =>
      have hne : (p u : ℝ) ≠ α := fun h ↦ hα_irr ⟨p u, h⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hne))
      exact mem_iUnion.mpr ⟨n, hn⟩
    | dup u =>
      have hne : (p u : ℝ) ≠ α := fun h ↦ hα_irr ⟨p u, h⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (abs_pos.mpr (sub_ne_zero.mpr hne))
      exact mem_iUnion.mpr ⟨n, hn⟩
  obtain ⟨t, ht⟩ := hKcomp.elim_finite_subcover O hOo hcov
  let N := t.sup id
  let δ : ℝ := min (1 / ((N : ℝ) + 1)) (min (α - (p u₀ : ℝ)) ((p u₀ : ℝ) + ε - α))
  have hδ : 0 < δ := lt_min (by positivity) (lt_min (by linarith) (by linarith))
  obtain ⟨q, hq_lo, hq_hi⟩ := exists_rat_btwn (show α < α + δ by linarith)
  have hq_near : |(q : ℝ) - (p u₀ : ℝ)| < ε := by
    rw [abs_lt]
    have h1 : δ ≤ (p u₀ : ℝ) + ε - α := (min_le_right _ _).trans (min_le_right _ _)
    constructor <;> linarith
  obtain ⟨u, huV, hpu⟩ := hrat q hq_near
  obtain ⟨i, hit, hi⟩ := mem_iUnion₂.mp (ht (hVK huV))
  have hle : (i : ℝ) ≤ N := Nat.cast_le.mpr (Finset.le_sup (f := id) hit)
  have h1 : (1 : ℝ) / ((N : ℝ) + 1) ≤ 1 / ((i : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by linarith)
  have h2 : |(p u : ℝ) - α| < 1 / ((N : ℝ) + 1) := by
    rw [hpu, abs_of_pos (by linarith)]
    exact lt_of_lt_of_le (by linarith) (min_le_left _ _)
  change 1 / ((i : ℝ) + 1) < |(p u : ℝ) - α| at hi
  linarith

end UltrafilterDoubleSpaceHelpers

namespace UltrafilterDoubledRationals

open T1NonLocallyConnectedBiconnected

private theorem rat_seq_tendsto :
    Tendsto (fun n : ℕ ↦ (1 / ((n : ℚ) + 1))) atTop (𝓝 (0 : ℚ)) := by
  rw [Metric.tendsto_atTop]
  intro ε hε
  obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
  refine ⟨N, fun n hn ↦ ?_⟩
  rw [Rat.dist_eq, Rat.cast_zero, sub_zero, Rat.cast_div, Rat.cast_one, Rat.cast_add,
    Rat.cast_natCast, Rat.cast_one, abs_of_pos (by positivity)]
  have hle : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
  exact hle.trans_lt hN

/-- `UltrafilterDoubledRationals` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace UltrafilterDoubledRationals := by
  refine ultrafilterDouble_not_coherentSpace (u := fun n : ℕ ↦ 1 / ((n : ℚ) + 1)) (u₀ := 0)
    (fun n ↦ by positivity)
    (fun a b h ↦ by
      have h1 : (a : ℚ) + 1 = (b : ℚ) + 1 := by
        have := congrArg Inv.inv h
        simpa only [add_left_inj, Nat.cast_inj, one_div, inv_inv] using this
      exact Nat.cast_injective (add_right_cancel h1))
    rat_seq_tendsto
    (fun n ↦ Or.inr ?_)
  let r : ℚ := 1 / ((n : ℚ) + 1)
  let δ : ℝ := (1 / (((n : ℝ) + 1) * ((n : ℝ) + 2))) / 2
  have hδ : 0 < δ := by positivity
  refine ⟨Metric.ball r δ, Metric.isOpen_ball, Metric.mem_ball_self hδ, fun m hm ↦ ?_⟩
  rw [Metric.mem_ball, Rat.dist_eq] at hm
  by_contra hne
  have hgap : (1 : ℝ) / (((n : ℝ) + 1) * ((n : ℝ) + 2)) ≤
      |((1 / ((m : ℚ) + 1) : ℚ) : ℝ) - (r : ℝ)| := by
    have hcast_m : ((1 / ((m : ℚ) + 1) : ℚ) : ℝ) = 1 / ((m : ℝ) + 1) := by push_cast; rfl
    have hcast_r : (r : ℝ) = 1 / ((n : ℝ) + 1) := by simp only [r]; push_cast; rfl
    rw [hcast_m, hcast_r]
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
      have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1) := by
        apply sub_pos.mpr; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      rw [abs_of_pos hpos]
      have h1 : (1 : ℝ) / ((n : ℝ)) ≤ 1 / ((m : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hle
      have hn1 : (0 : ℝ) < (n : ℝ) := by
        have : 0 < n := Nat.pos_of_ne_zero (by omega)
        exact_mod_cast this
      have hdiff : (1 : ℝ) / ((n : ℝ) * ((n : ℝ) + 1)) = 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
        field_simp; ring
      have h2 : (1 : ℝ) / (((n : ℝ) + 1) * ((n : ℝ) + 2)) ≤ 1 / ((n : ℝ) * ((n : ℝ) + 1)) := by
        apply one_div_le_one_div_of_le (by positivity); nlinarith
      linarith
    · have hge : (n : ℝ) + 2 ≤ (m : ℝ) + 1 := by
        exact_mod_cast (show n + 2 ≤ m + 1 by omega)
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) - 1 / ((m : ℝ) + 1) := by
        apply sub_pos.mpr; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      rw [abs_sub_comm, abs_of_pos hpos]
      have h1 : (1 : ℝ) / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hge
      have hdiff : (1 : ℝ) / (((n : ℝ) + 1) * ((n : ℝ) + 2)) =
          1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2) := by
        field_simp; ring
      linarith
  have hm' : |((1 / ((m : ℚ) + 1) : ℚ) : ℝ) - (r : ℝ)| < δ := by
    simpa only [one_div, Rat.cast_inv, Rat.cast_add, Rat.cast_natCast, Rat.cast_one] using hm
  have hpos_gap : (0 : ℝ) < 1 / (((n : ℝ) + 1) * ((n : ℝ) + 2)) := by positivity
  dsimp only [δ] at hm'
  linarith

/-- `UltrafilterDoubledRationals` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace UltrafilterDoubledRationals :=
  ultrafilterDouble_not_semiregularSpace ℚ

/-- `UltrafilterDoubledRationals` is not sequential. -/
theorem not_sequentialSpace : ¬SequentialSpace UltrafilterDoubledRationals :=
  ultrafilterDouble_not_sequentialSpace ℚ

/-- `UltrafilterDoubledRationals` does not have unique sequential limits. -/
theorem not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace UltrafilterDoubledRationals :=
  ultrafilterDouble_not_uniqueSequentialLimitsSpace
    (u := fun n : ℕ ↦ 1 / ((n : ℚ) + 1)) (u₀ := 0) (fun n ↦ by positivity) rat_seq_tendsto

/-- `UltrafilterDoubledRationals` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace UltrafilterDoubledRationals :=
  ultrafilterDouble_not_weaklyLocallyCompactSpace_of_rat_proj id continuous_id (0 : ℚ)
    fun W hWo h0W ↦ by
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hWo 0 h0W
      refine ⟨ε, hε, fun q hq ↦ ⟨q, hball ?_, rfl⟩⟩
      rw [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero]
      simpa only [id_eq, Rat.cast_zero, sub_zero] using hq

end UltrafilterDoubledRationals

namespace UltrafilterDoubledRudinRationals

open T1NonLocallyConnectedBiconnected

/-- `UltrafilterDoubledRudinRationals` does not have cardinality less than `𝔠`. -/
theorem not_cardinality_less : ¬(#UltrafilterDoubledRudinRationals < 𝔠) := by
  intro hlt
  have hinj : Function.Injective (fun x : RudinDowker.Space ↦
      UltrafilterDoubleSpace.base (x, (0 : ℚ))) := fun a b h ↦ by
    have : (a, (0 : ℚ)) = (b, (0 : ℚ)) := by cases h; rfl
    exact (Prod.mk.inj this).1
  have hle : #RudinDowker.Space < 𝔠 := lt_of_le_of_lt (Cardinal.mk_le_of_injective hinj) hlt
  exact RudinDowker.not_cardinality_less_than_continuum hle

/-- `UltrafilterDoubledRudinRationals` is not coherent. -/
theorem not_coherentSpace : ¬CoherentSpace UltrafilterDoubledRudinRationals := by
  let x₀ : RudinDowker.Space := Classical.arbitrary RudinDowker.Space
  refine ultrafilterDouble_not_coherentSpace
    (u := fun n : ℕ ↦ (x₀, 1 / ((n : ℚ) + 1))) (u₀ := (x₀, (0 : ℚ)))
    (fun n h ↦ by
      have : (1 / ((n : ℚ) + 1) : ℚ) = 0 := (Prod.mk.inj h).2
      exact (by positivity : (0 : ℚ) < 1 / ((n : ℚ) + 1)).ne' this)
    (fun a b h ↦ by
      have hq : (1 / ((a : ℚ) + 1) : ℚ) = 1 / ((b : ℚ) + 1) := (Prod.mk.inj h).2
      have h1 : (a : ℚ) + 1 = (b : ℚ) + 1 := by simpa using congrArg Inv.inv hq
      exact Nat.cast_injective (add_right_cancel h1))
    (tendsto_const_nhds.prodMk_nhds UltrafilterDoubledRationals.rat_seq_tendsto)
    (fun n ↦ Or.inr ?_)
  let r : ℚ := 1 / ((n : ℚ) + 1)
  let δ : ℝ := (1 / (((n : ℝ) + 1) * ((n : ℝ) + 2))) / 2
  have hδ : 0 < δ := by positivity
  refine ⟨Prod.snd ⁻¹' Metric.ball r δ, Metric.isOpen_ball.preimage continuous_snd,
    Metric.mem_ball_self hδ, fun m hm ↦ ?_⟩
  change dist (1 / ((m : ℚ) + 1)) r < δ at hm
  rw [Rat.dist_eq] at hm
  by_contra hne
  have hgap : (1 : ℝ) / (((n : ℝ) + 1) * ((n : ℝ) + 2)) ≤
      |((1 / ((m : ℚ) + 1) : ℚ) : ℝ) - (r : ℝ)| := by
    have hcast_m : ((1 / ((m : ℚ) + 1) : ℚ) : ℝ) = 1 / ((m : ℝ) + 1) := by push_cast; rfl
    have hcast_r : (r : ℝ) = 1 / ((n : ℝ) + 1) := by simp only [r]; push_cast; rfl
    rw [hcast_m, hcast_r]
    rcases lt_or_gt_of_ne hne with hlt | hgt
    · have hle : (m : ℝ) + 1 ≤ (n : ℝ) := by exact_mod_cast hlt
      have hpos : (0 : ℝ) < 1 / ((m : ℝ) + 1) - 1 / ((n : ℝ) + 1) := by
        apply sub_pos.mpr; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      rw [abs_of_pos hpos]
      have h1 : (1 : ℝ) / ((n : ℝ)) ≤ 1 / ((m : ℝ) + 1) :=
        one_div_le_one_div_of_le (by positivity) hle
      have hn1 : (0 : ℝ) < (n : ℝ) := by
        have : 0 < n := Nat.pos_of_ne_zero (by omega)
        exact_mod_cast this
      have hdiff : (1 : ℝ) / ((n : ℝ) * ((n : ℝ) + 1)) = 1 / (n : ℝ) - 1 / ((n : ℝ) + 1) := by
        field_simp; ring
      have h2 : (1 : ℝ) / (((n : ℝ) + 1) * ((n : ℝ) + 2)) ≤ 1 / ((n : ℝ) * ((n : ℝ) + 1)) := by
        apply one_div_le_one_div_of_le (by positivity); nlinarith
      linarith
    · have hge : (n : ℝ) + 2 ≤ (m : ℝ) + 1 := by
        exact_mod_cast (show n + 2 ≤ m + 1 by omega)
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) - 1 / ((m : ℝ) + 1) := by
        apply sub_pos.mpr; exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
      rw [abs_sub_comm, abs_of_pos hpos]
      have h1 : (1 : ℝ) / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hge
      have hdiff : (1 : ℝ) / (((n : ℝ) + 1) * ((n : ℝ) + 2)) =
          1 / ((n : ℝ) + 1) - 1 / ((n : ℝ) + 2) := by
        field_simp; ring
      linarith
  have hm' : |((1 / ((m : ℚ) + 1) : ℚ) : ℝ) - (r : ℝ)| < δ := by
    simpa only [one_div, Rat.cast_inv, Rat.cast_add, Rat.cast_natCast, Rat.cast_one] using hm
  have hpos_gap : (0 : ℝ) < 1 / (((n : ℝ) + 1) * ((n : ℝ) + 2)) := by positivity
  dsimp only [δ] at hm'
  linarith

/-- `UltrafilterDoubledRudinRationals` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬(∀ S : Set (Set UltrafilterDoubledRudinRationals), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) →
      S.PairwiseDisjoint id → S.Countable) := by
  intro hccc
  apply RudinDowker.not_countableChainCondition
  intro S hSo hSdisj
  let lift : Set RudinDowker.Space → Set UltrafilterDoubledRudinRationals := fun s ↦
    UltrafilterDoubleSpace.base '' (s ×ˢ (univ : Set ℚ))
  have hlift_inj : Set.InjOn lift S := by
    intro s hs t ht heq
    ext x
    constructor
    · intro hx
      have hmem : UltrafilterDoubleSpace.base (x, (0 : ℚ)) ∈ lift t :=
        heq ▸ ⟨(x, 0), ⟨hx, trivial⟩, rfl⟩
      obtain ⟨⟨y, q⟩, ⟨hy, _⟩, hyx⟩ := hmem
      have : (y, q) = (x, (0 : ℚ)) := by cases hyx; rfl
      exact (Prod.mk.inj this).1 ▸ hy
    · intro hx
      have hmem : UltrafilterDoubleSpace.base (x, (0 : ℚ)) ∈ lift s :=
        heq.symm ▸ ⟨(x, 0), ⟨hx, trivial⟩, rfl⟩
      obtain ⟨⟨y, q⟩, ⟨hy, _⟩, hyx⟩ := hmem
      have : (y, q) = (x, (0 : ℚ)) := by cases hyx; rfl
      exact (Prod.mk.inj this).1 ▸ hy
  have hc : (lift '' S).Countable := hccc (lift '' S)
    (by
      rintro _ ⟨s, hs, rfl⟩
      obtain ⟨hso, ⟨x, hxs⟩⟩ := hSo s hs
      exact ⟨UltrafilterDoubleSpace.isOpenEmbedding_base.isOpenMap _ (hso.prod isOpen_univ),
        ⟨UltrafilterDoubleSpace.base (x, 0), (x, 0), ⟨hxs, trivial⟩, rfl⟩⟩)
    (by
      rintro _ ⟨s, hs, rfl⟩ _ ⟨t, ht, rfl⟩ hne
      change Disjoint (lift s) (lift t)
      rw [Set.disjoint_left]
      rintro _ ⟨⟨x, q⟩, ⟨hxs, _⟩, rfl⟩ ⟨⟨y, r⟩, ⟨hyt, _⟩, heq⟩
      have hxy : x = y := by
        injection heq with hpair
        exact ((Prod.mk.inj hpair).1).symm
      exact disjoint_left.mp (hSdisj hs ht (fun h ↦ hne (congrArg lift h))) hxs (hxy ▸ hyt))
  let _ : Countable (lift '' S) := hc.to_subtype
  have hcnt_S : Countable S :=
    Function.Injective.countable
      (f := fun x : S ↦ (⟨lift x.val, mem_image_of_mem lift x.property⟩ : lift '' S))
      fun a b h ↦ Subtype.ext (hlift_inj a.property b.property (congrArg Subtype.val h))
  exact Set.countable_coe_iff.mp hcnt_S

/-- `UltrafilterDoubledRudinRationals` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace UltrafilterDoubledRudinRationals := by
  intro hct
  -- `RudinDowker.Space` is a non-discrete `T₁` P-space, hence not countably tight.
  have hnot_disc : ¬DiscreteTopology RudinDowker.Space := fun h ↦ by
    have : CountablyParacompactSpace RudinDowker.Space := inferInstance
    exact RudinDowker.not_countablyParacompactSpace this
  have hex_noniso : ∃ x₀ : RudinDowker.Space, ¬IsOpen ({x₀} : Set RudinDowker.Space) := by
    by_contra hall
    push Not at hall
    exact hnot_disc (discreteTopology_iff_isOpen_singleton.mpr hall)
  obtain ⟨x₀, hx₀⟩ := hex_noniso
  let A : Set UltrafilterDoubledRudinRationals :=
    UltrafilterDoubleSpace.base '' (({x₀}ᶜ : Set RudinDowker.Space) ×ˢ {(0 : ℚ)})
  have hcl : UltrafilterDoubleSpace.base (x₀, (0 : ℚ)) ∈ closure A := by
    rw [mem_closure_iff]
    intro O hOo hxO
    have hpre : IsOpen (UltrafilterDoubleSpace.base ⁻¹' O) :=
      (UltrafilterDoubleSpace.isOpen_iff.mp hOo).2.1
    obtain ⟨U, V, hUo, hVo, hxU, h0V, hUV⟩ := isOpen_prod_iff.mp hpre x₀ 0 hxO
    have hne : (U \ {x₀}).Nonempty := by
      by_contra hemp
      rw [Set.not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
      have heq : U = {x₀} := Subset.antisymm hemp (singleton_subset_iff.mpr hxU)
      exact hx₀ (heq ▸ hUo)
    obtain ⟨y, hyU, hyne⟩ := hne
    exact ⟨UltrafilterDoubleSpace.base (y, 0), hUV ⟨hyU, h0V⟩, (y, 0), ⟨hyne, rfl⟩, rfl⟩
  obtain ⟨C, hCA, hCc, hclC⟩ := hct.out A (UltrafilterDoubleSpace.base (x₀, 0)) hcl
  let S : Set RudinDowker.Space :=
    (fun z : UltrafilterDoubledRudinRationals ↦ match z with
      | .base p => p.1
      | _ => x₀) '' C
  have hSc : S.Countable := hCc.image _
  have hSnot : x₀ ∉ S := by
    rintro ⟨z, hzC, hzx⟩
    obtain ⟨⟨y, q⟩, ⟨hyne, _⟩, rfl⟩ := hCA hzC
    exact hyne hzx
  have hScl : IsClosed S := PSpace.isClosed_of_countable hSc
  let O : Set UltrafilterDoubledRudinRationals :=
    UltrafilterDoubleSpace.base '' (Sᶜ ×ˢ (univ : Set ℚ))
  have hOo : IsOpen O :=
    UltrafilterDoubleSpace.isOpenEmbedding_base.isOpenMap _ (hScl.isOpen_compl.prod isOpen_univ)
  obtain ⟨z, hzO, hzC⟩ := mem_closure_iff.mp hclC O hOo ⟨(x₀, 0), ⟨hSnot, trivial⟩, rfl⟩
  obtain ⟨⟨y, q⟩, ⟨hyS, _⟩, rfl⟩ := hzO
  exact hyS ⟨UltrafilterDoubleSpace.base (y, q), hzC, rfl⟩

/-- `UltrafilterDoubledRudinRationals` has a countable dispersion set (`range nat`). -/
theorem hasCountableDispersionSet :
    HasCountableDispersionSet UltrafilterDoubledRudinRationals := by
  have : TotallySeparatedSpace RudinDowker.Space := PSpace.totallySeparatedSpace
  exact ⟨range UltrafilterDoubleSpace.nat, countable_range _,
    UltrafilterDoubleSpace.isTotallyDisconnected_compl_range_nat⟩

/-- `UltrafilterDoubledRudinRationals` is not Lindelöf. -/
theorem not_lindelofSpace : ¬LindelofSpace UltrafilterDoubledRudinRationals := by
  intro hl
  have hcl : IsClosed ((range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubledRudinRationals))ᶜ) :=
    UltrafilterDoubleSpace.isOpen_range_nat.isClosed_compl
  have hcomp : IsLindelof ((range (UltrafilterDoubleSpace.nat :
      ℕ → UltrafilterDoubledRudinRationals))ᶜ) :=
    isLindelof_univ.of_isClosed_subset hcl (subset_univ _)
  have hcompl_l : LindelofSpace (UltrafilterDoubleSpace.ComplNat (RudinDowker.Space × ℚ)) :=
    isLindelof_iff_lindelofSpace.mp hcomp
  have hsurj : Function.Surjective
      (Prod.fst ∘ UltrafilterDoubleSpace.projCompl (U := RudinDowker.Space × ℚ)) := fun x ↦
    ⟨⟨UltrafilterDoubleSpace.base (x, 0), by simp⟩, rfl⟩
  have hcont : Continuous
      (Prod.fst ∘ UltrafilterDoubleSpace.projCompl (U := RudinDowker.Space × ℚ)) :=
    continuous_fst.comp UltrafilterDoubleSpace.continuous_projCompl
  have hR : LindelofSpace RudinDowker.Space := by
    rw [← isLindelof_univ_iff, ← hsurj.range_eq, ← image_univ]
    exact isLindelof_univ.image hcont
  let _ : ParacompactSpace RudinDowker.Space := paracompactSpace_of_regularSpace_of_lindelofSpace
  exact RudinDowker.not_countablyParacompactSpace inferInstance

/-- `UltrafilterDoubledRudinRationals` is not of second category (it is meagre). -/
theorem not_secondCategory : ¬¬IsMeagre (univ : Set UltrafilterDoubledRudinRationals) := by
  intro hnot
  apply hnot
  let _ : T1Space UltrafilterDoubledRudinRationals := UltrafilterDoubleSpace.t1Space
  let S : Set (Set UltrafilterDoubledRudinRationals) :=
    insert (range UltrafilterDoubleSpace.dup)
      ((range fun n : ℕ ↦ ({UltrafilterDoubleSpace.nat n} : Set UltrafilterDoubledRudinRationals)) ∪
        range fun q : ℚ ↦ UltrafilterDoubleSpace.base '' ((univ : Set RudinDowker.Space) ×ˢ {q}))
  have hSc : S.Countable := ((countable_range _).union (countable_range _)).insert _
  refine isMeagre_univ_of_countable_nowhereDense hSc ?_ ?_
  · rintro s (rfl | ⟨n, rfl⟩ | ⟨q, rfl⟩)
    · -- `range dup` is closed and has empty interior.
      have hcl : IsClosed (range (UltrafilterDoubleSpace.dup :
          RudinDowker.Space × ℚ → UltrafilterDoubledRudinRationals)) := by
        rw [← isOpen_compl_iff]
        have heq : (range (UltrafilterDoubleSpace.dup :
            RudinDowker.Space × ℚ → UltrafilterDoubledRudinRationals))ᶜ =
            range UltrafilterDoubleSpace.nat ∪ range UltrafilterDoubleSpace.base := by
          ext z; cases z <;> simp
        rw [heq]
        exact UltrafilterDoubleSpace.isOpen_range_nat.union
          UltrafilterDoubleSpace.isOpenEmbedding_base.isOpen_range
      rw [IsNowhereDense, hcl.closure_eq, interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
      intro O hOo ⟨z, hzO⟩
      cases z with
      | nat k => exact ⟨UltrafilterDoubleSpace.nat k, hzO, by simp⟩
      | base p => exact ⟨UltrafilterDoubleSpace.base p, hzO, by simp⟩
      | dup p =>
        obtain ⟨hnat, -⟩ := (UltrafilterDoubleSpace.isOpen_iff.mp hOo).2.2 p hzO
        obtain ⟨k, hk⟩ := (hyperfilter ℕ).nonempty_of_mem hnat
        exact ⟨UltrafilterDoubleSpace.nat k, hk, by simp⟩
    · -- `{nat n}` is closed and has empty interior.
      rw [IsNowhereDense, isClosed_singleton.closure_eq, interior_eq_empty_iff_dense_compl,
        dense_iff_inter_open]
      intro O hOo ⟨z, hzO⟩
      by_cases hzn : z = UltrafilterDoubleSpace.nat n
      · subst hzn
        have hA := UltrafilterDoubleSpace.nat_preimage_mem_of_isOpen hOo hzO
        obtain ⟨k, hkO, hkne⟩ := (hyperfilter ℕ).nonempty_of_mem
          (inter_mem hA (hyperfilter_le_cofinite (finite_singleton n).compl_mem_cofinite))
        exact ⟨UltrafilterDoubleSpace.nat k, hkO, fun h ↦ hkne (by cases h; rfl)⟩
      · exact ⟨z, hzO, hzn⟩
    · -- `base '' (univ × {q})` is nowhere dense.
      rw [IsNowhereDense, interior_eq_empty_iff_dense_compl, dense_iff_inter_open]
      intro O hOo ⟨z, hzO⟩
      cases z with
      | nat k =>
        refine ⟨UltrafilterDoubleSpace.nat k, hzO, fun hcl ↦ ?_⟩
        obtain ⟨y, hyN, ⟨_, _, h⟩⟩ := mem_closure_iff.mp hcl _
          UltrafilterDoubleSpace.isOpen_range_nat ⟨k, rfl⟩
        obtain ⟨m, hm⟩ := hyN
        rw [← h] at hm; cases hm
      | dup p =>
        obtain ⟨hnat, -⟩ := (UltrafilterDoubleSpace.isOpen_iff.mp hOo).2.2 p hzO
        obtain ⟨k, hk⟩ := (hyperfilter ℕ).nonempty_of_mem hnat
        refine ⟨UltrafilterDoubleSpace.nat k, hk, fun hcl ↦ ?_⟩
        obtain ⟨y, hyN, ⟨_, _, h⟩⟩ := mem_closure_iff.mp hcl _
          UltrafilterDoubleSpace.isOpen_range_nat ⟨k, rfl⟩
        obtain ⟨m, hm⟩ := hyN
        rw [← h] at hm; cases hm
      | base p =>
        have hpre : IsOpen (UltrafilterDoubleSpace.base ⁻¹' O) :=
          (UltrafilterDoubleSpace.isOpen_iff.mp hOo).2.1
        obtain ⟨U, V, hUo, hVo, hpU, hpV, hUV⟩ := isOpen_prod_iff.mp hpre p.1 p.2 hzO
        obtain ⟨r, hrV, hrne⟩ : ∃ r ∈ V, r ≠ q := by
          by_contra hall
          push Not at hall
          have hsub : V ⊆ {q} := fun r hr ↦ hall r hr
          have hVeq : V = {p.2} := by
            have hqeq : p.2 = q := mem_singleton_iff.mp (hsub hpV)
            rw [hqeq]
            exact Subset.antisymm hsub (singleton_subset_iff.mpr (hqeq ▸ hpV))
          exact Rationals.not_hasIsolatedPoint ⟨p.2, hVeq ▸ hVo⟩
        refine ⟨UltrafilterDoubleSpace.base (p.1, r), hUV ⟨hpU, hrV⟩, fun hcl ↦ ?_⟩
        have hopenW : IsOpen (UltrafilterDoubleSpace.base ''
            ((univ : Set RudinDowker.Space) ×ˢ ({q}ᶜ : Set ℚ))) :=
          UltrafilterDoubleSpace.isOpenEmbedding_base.isOpenMap _
            (isOpen_univ.prod isClosed_singleton.isOpen_compl)
        obtain ⟨y, hyW, ⟨⟨x, q'⟩, ⟨_, hq'⟩, hyx⟩⟩ := mem_closure_iff.mp hcl _ hopenW
          ⟨(p.1, r), ⟨trivial, hrne⟩, rfl⟩
        obtain ⟨⟨x', r'⟩, ⟨_, hr'⟩, hyx'⟩ := hyW
        have hqr : r' = q' := by
          have heq : UltrafilterDoubleSpace.base (x', r') = UltrafilterDoubleSpace.base (x, q') :=
            hyx'.trans hyx.symm
          injection heq with hpair
          exact (Prod.mk.inj hpair).2
        exact hr' (hqr.trans hq')
  · intro z _
    cases z with
    | nat n => exact mem_sUnion.mpr ⟨_, Or.inr (Or.inl ⟨n, rfl⟩), rfl⟩
    | dup p => exact mem_sUnion.mpr ⟨_, Or.inl rfl, ⟨p, rfl⟩⟩
    | base p => exact mem_sUnion.mpr ⟨_, Or.inr (Or.inr ⟨p.2, rfl⟩), ⟨p, ⟨trivial, rfl⟩, rfl⟩⟩

/-- `UltrafilterDoubledRudinRationals` is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace UltrafilterDoubledRudinRationals :=
  ultrafilterDouble_not_semiregularSpace (RudinDowker.Space × ℚ)

/-- `UltrafilterDoubledRudinRationals` does not have unique sequential limits. -/
theorem not_uniqueSequentialLimitsSpace :
    ¬UniqueSequentialLimitsSpace UltrafilterDoubledRudinRationals := by
  let x₀ : RudinDowker.Space := Classical.arbitrary RudinDowker.Space
  exact ultrafilterDouble_not_uniqueSequentialLimitsSpace
    (u := fun n : ℕ ↦ (x₀, 1 / ((n : ℚ) + 1))) (u₀ := (x₀, (0 : ℚ)))
    (fun n h ↦ by
      have : (1 / ((n : ℚ) + 1) : ℚ) = 0 := (Prod.mk.inj h).2
      exact (by positivity : (0 : ℚ) < 1 / ((n : ℚ) + 1)).ne' this)
    (tendsto_const_nhds.prodMk_nhds UltrafilterDoubledRationals.rat_seq_tendsto)

/-- `UltrafilterDoubledRudinRationals` is not weakly locally compact. -/
theorem not_weaklyLocallyCompactSpace :
    ¬WeaklyLocallyCompactSpace UltrafilterDoubledRudinRationals := by
  let x₀ : RudinDowker.Space := Classical.arbitrary RudinDowker.Space
  exact ultrafilterDouble_not_weaklyLocallyCompactSpace_of_rat_proj Prod.snd continuous_snd
    (x₀, (0 : ℚ)) fun W hWo h0W ↦ by
      obtain ⟨U, V, _, hVo, hxU, h0V, hUV⟩ := isOpen_prod_iff.mp hWo x₀ 0 h0W
      obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hVo 0 h0V
      refine ⟨ε, hε, fun q hq ↦ ⟨(x₀, q), hUV ⟨hxU, hball ?_⟩, rfl⟩⟩
      rw [Metric.mem_ball, Rat.dist_eq, Rat.cast_zero, sub_zero]
      simpa only [Rat.cast_zero, sub_zero] using hq

end UltrafilterDoubledRudinRationals

end TopologyByExample.Theorems.T1BiconnectedBingMainClosures
