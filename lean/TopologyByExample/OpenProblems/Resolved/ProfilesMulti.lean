/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.Order.WellFoundedSet
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups1
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.BetaNatAndUltrafilters
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ1
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.QagtPartQ3
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.TkachukCpOpenProblems
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.NonRealcompactMeasurable
public import TopologyByExample.Theorems.SparseTwin021

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ProfilesMulti`

Consolidated from 9 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesBetaSeqCompact.lean
section _Consolidated_001

/-!
# Sequential compactness and copies of `βℕ`

Establishes a sharp separation threshold for sequentially compact spaces containing a topological
copy of `βℕ` (`Ultrafilter ℕ`):

1. **Obstruction (6 ZFC disproofs)**: No sequentially compact space that is either `KCSpace` or
   `R1Space` (in particular, `RegularSpace`, `CompletelyRegularSpace`, `ZeroDimensionalSpace`,
   `AdmitsTopologicalGroupStructure`, or `KCSquare`) can contain a topological copy of `βℕ`.
   This disproves `TBE-OP-8501, 10569, 10571, 10664, 10666, 10743`.
2. **Sharp witness (3 ZFC proofs)**: The cofinite one-point extension `BetaCofinite` of
   `Ultrafilter ℕ` is `T1Space`, `SeqCompactSpace`, `ContainsBetaNat`,
   `UniqueSequentialLimitsSpace`, and `TotallyPathDisconnectedSpace`.
   This proves `TBE-OP-10210, 10667, 10835`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesBetaSeqCompact

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: General obstructions for `KCSpace` and `R1Space` -/

/-- No sequentially compact `KC`-space contains a topological copy of `Ultrafilter ℕ`. -/
theorem not_containsBetaNat_of_kcSpace_seqCompactSpace {X : Type*} [TopologicalSpace X]
    [KCSpace X] [SeqCompactSpace X] : ¬ ContainsBetaNat X := by
  rintro ⟨e, he⟩
  have hclosed : IsClosed (range e) :=
    KCSpace.isClosed_of_isCompact _ (isCompact_range he.continuous)
  obtain ⟨y, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := fun n : ℕ ↦ e (pure n))
    (fun _ ↦ mem_univ _)
  have hy_range : y ∈ range e :=
    hclosed.mem_of_tendsto hlim (Eventually.of_forall fun k ↦ mem_range_self _)
  obtain ⟨u, rfl⟩ := hy_range
  have hlim_beta : Tendsto (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) atTop (𝓝 u) :=
    he.isInducing.tendsto_nhds_iff.mpr hlim
  have hinj : Function.Injective (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) :=
    Ultrafilter.pure_injective.comp hφ.injective
  exact StoneCechNaturals.not_injective_of_tendsto hlim_beta hinj

/-- No sequentially compact `R₁`-space contains a topological copy of `Ultrafilter ℕ`. -/
theorem not_containsBetaNat_of_r1Space_seqCompactSpace {X : Type*} [TopologicalSpace X]
    [R1Space X] [SeqCompactSpace X] : ¬ ContainsBetaNat X := by
  rintro ⟨e, he⟩
  obtain ⟨y, _, φ, hφ, hlim⟩ := isSeqCompact_univ (x := fun n : ℕ ↦ e (pure n))
    (fun _ ↦ mem_univ _)
  have hex : ∃ u : Ultrafilter ℕ, Specializes y (e u) := by
    by_contra hno
    push Not at hno
    have hsep : ∀ u : Ultrafilter ℕ, ∃ U V : Set X,
        IsOpen U ∧ IsOpen V ∧ y ∈ U ∧ e u ∈ V ∧ Disjoint U V := fun u ↦ by
      have hdisj : Disjoint (𝓝 y) (𝓝 (e u)) :=
        (specializes_or_disjoint_nhds y (e u)).resolve_left (hno u)
      obtain ⟨U, hUy, V, hVu, hUV⟩ := Filter.disjoint_iff.mp hdisj
      obtain ⟨U', hU'sub, hU'o, hyU'⟩ := mem_nhds_iff.mp hUy
      obtain ⟨V', hV'sub, hV'o, huV'⟩ := mem_nhds_iff.mp hVu
      exact ⟨U', V', hU'o, hV'o, hyU', huV', hUV.mono hU'sub hV'sub⟩
    choose U V hUo hVo hyU huV hUV using hsep
    have hcov : (Set.univ : Set (Ultrafilter ℕ)) ⊆ ⋃ u : Ultrafilter ℕ, e ⁻¹' V u := by
      intro u _
      exact mem_iUnion.mpr ⟨u, huV u⟩
    obtain ⟨t, ht⟩ := isCompact_univ.elim_finite_subcover (fun u ↦ e ⁻¹' V u)
      (fun u ↦ (hVo u).preimage he.continuous) hcov
    let W : Set X := ⋂ u ∈ t, U u
    have hWo : IsOpen W := isOpen_biInter_finset fun u _ ↦ hUo u
    have hyW : y ∈ W := mem_iInter₂.mpr fun u _ ↦ hyU u
    have hmem : ∀ᶠ k in atTop, e (pure (φ k)) ∈ W := hlim.eventually (hWo.mem_nhds hyW)
    obtain ⟨k, hk⟩ := hmem.exists
    have hcov_k : (pure (φ k) : Ultrafilter ℕ) ∈ ⋃ u ∈ t, e ⁻¹' V u := ht (mem_univ _)
    obtain ⟨u, hut, hku⟩ := mem_iUnion₂.mp hcov_k
    exact Set.disjoint_left.mp (hUV u) (mem_iInter₂.mp hk u hut) hku
  obtain ⟨u, hsp⟩ := hex
  have hlim_u : Tendsto (fun k : ℕ ↦ e (pure (φ k))) atTop (𝓝 (e u)) :=
    hlim.mono_right hsp
  have hlim_beta : Tendsto (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) atTop (𝓝 u) :=
    he.isInducing.tendsto_nhds_iff.mpr hlim_u
  have hinj : Function.Injective (fun k : ℕ ↦ (pure (φ k) : Ultrafilter ℕ)) :=
    Ultrafilter.pure_injective.comp hφ.injective
  exact StoneCechNaturals.not_injective_of_tendsto hlim_beta hinj

/-! ### Part 2: Cofinite one-point extension `BetaCofinite` of `Ultrafilter ℕ` -/

/-- Cofinite one-point extension of `Ultrafilter ℕ`: open sets not containing `none` are open in
`Ultrafilter ℕ`, while open sets containing `none` have finite complement in `Ultrafilter ℕ`. -/
structure BetaCofinite where
  /-- Underlying value in `Option (Ultrafilter ℕ)`. -/
  val : Option (Ultrafilter ℕ)

namespace BetaCofinite

instance instTopologicalSpace : TopologicalSpace BetaCofinite where
  IsOpen U :=
    IsOpen {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∈ U} ∧
    (BetaCofinite.mk none ∈ U → {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ U}.Finite)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ by simp⟩
  isOpen_inter U V hU hV := by
    refine ⟨hU.1.inter hV.1, fun h ↦ ?_⟩
    have hsub : {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ U ∩ V} ⊆
        {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ U} ∪
        {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∉ V} := by
      intro u hu
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union] at hu ⊢
      exact hu
    exact ((hU.2 h.1).union (hV.2 h.2)).subset hsub
  isOpen_sUnion S hS := by
    refine ⟨?_, fun h ↦ ?_⟩
    · have heq : {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∈ ⋃₀ S} =
          ⋃ U ∈ S, {u : Ultrafilter ℕ | BetaCofinite.mk (some u) ∈ U} := by
        ext u
        simp only [mem_sUnion, mem_ofPred_eq, mem_iUnion, exists_prop]
      rw [heq]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
      exact (hS U hUS).2 hU |>.subset fun u hu hmem ↦ hu (mem_sUnion.mpr ⟨U, hUS, hmem⟩)

/-- Canonical inclusion of `Ultrafilter ℕ` into `BetaCofinite`. -/
def ofBeta (u : Ultrafilter ℕ) : BetaCofinite := BetaCofinite.mk (some u)

theorem isOpenEmbedding_ofBeta : IsOpenEmbedding ofBeta := by
  refine ⟨⟨?_, fun u v h ↦ Option.some.inj (BetaCofinite.mk.inj h)⟩, ?_⟩
  · rw [isInducing_iff]
    ext V
    constructor
    · intro hVo
      refine ⟨ofBeta '' V, ⟨?_, fun hnone ↦ by rcases hnone with ⟨u, _, hu⟩; simp [ofBeta] at hu⟩,
        ?_⟩
      · convert hVo using 1
        ext u
        simp only [ofBeta, mem_image, mk.injEq, Option.some.injEq, exists_eq_right, ofPred_mem_eq]
      · ext u
        simp only [ofBeta, mem_preimage, mem_image, mk.injEq, Option.some.injEq, exists_eq_right]
    · rintro ⟨U, hUo, rfl⟩
      exact hUo.1
  · refine ⟨?_, fun h ↦ ?_⟩
    · convert isOpen_univ using 1
      ext u
      simp only [mem_range, ofBeta, mk.injEq, Option.some.injEq, exists_eq, ofPred_true, mem_univ]
    · rcases h with ⟨u, hu⟩
      simp only [ofBeta, mk.injEq, reduceCtorEq] at hu

theorem containsBetaNat : ContainsBetaNat BetaCofinite :=
  ⟨ofBeta, isOpenEmbedding_ofBeta.isEmbedding⟩

instance instT1Space : T1Space BetaCofinite := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  rcases x with ⟨_ | u⟩
  · refine ⟨?_, fun h ↦ False.elim (h rfl)⟩
    convert isOpen_univ using 1
    ext u
    simp only [mem_compl_iff, mem_singleton_iff, mk.injEq, reduceCtorEq, not_false_eq_true,
        ofPred_true, mem_univ]
  · refine ⟨?_, fun _ ↦ ?_⟩
    · have heq : {v : Ultrafilter ℕ |
          BetaCofinite.mk (some v) ∈ ({BetaCofinite.mk (some u)} : Set BetaCofinite)ᶜ} =
          ({u} : Set (Ultrafilter ℕ))ᶜ := by
        ext v
        simp only [mem_compl_iff, mem_singleton_iff, mk.injEq, Option.some.injEq, mem_ofPred_eq]
      rw [heq]
      exact isClosed_singleton.isOpen_compl
    · have hsub : {v : Ultrafilter ℕ |
          BetaCofinite.mk (some v) ∉ ({BetaCofinite.mk (some u)} : Set BetaCofinite)ᶜ} ⊆ {u} := by
        intro v hv
        simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hv
        exact Option.some.inj (BetaCofinite.mk.inj hv)
      exact (Set.finite_singleton u).subset hsub

/-- Any sequence converging to a point `ofBeta u` in `BetaCofinite` is eventually constant. -/
theorem eventually_eq_of_tendsto_ofBeta {s : ℕ → BetaCofinite} {u : Ultrafilter ℕ}
    (hs : Tendsto s atTop (𝓝 (ofBeta u))) : ∀ᶠ n in atTop, s n = ofBeta u := by
  have hopen : range ofBeta ∈ 𝓝 (ofBeta u) :=
    isOpenEmbedding_ofBeta.isOpen_range.mem_nhds (mem_range_self u)
  have hmem : ∀ᶠ n in atTop, s n ∈ range ofBeta := hs.eventually hopen
  obtain ⟨N, hN⟩ := eventually_atTop.mp hmem
  let g : ℕ → Ultrafilter ℕ := fun n ↦
    match (s (n + N)).val with
    | some v => v
    | none => u
  have hg_eq : ∀ n : ℕ, ofBeta (g n) = s (n + N) := fun n ↦ by
    obtain ⟨v, hv⟩ := hN (n + N) (Nat.le_add_left N n)
    simp only [g, ← hv, ofBeta]
  have hlim_shift : Tendsto (fun n ↦ ofBeta (g n)) atTop (𝓝 (ofBeta u)) := by
    have h1 := hs.comp (tendsto_add_atTop_nat N)
    exact h1.congr fun n ↦ (hg_eq n).symm
  have hlim_beta : Tendsto g atTop (𝓝 u) :=
    isOpenEmbedding_ofBeta.isInducing.tendsto_nhds_iff.mpr hlim_shift
  have _ : ExtremallyDisconnected (Ultrafilter ℕ) :=
    StoneCechNaturals.extremallyDisconnected
  have _ : SequentiallyDiscreteSpace (Ultrafilter ℕ) :=
    SequentiallyDiscreteSpace.of_extremallyDisconnected
  have hev_g : ∀ᶠ n in atTop, g n = u :=
    SequentiallyDiscreteSpace.eventually_eq_of_tendsto g u hlim_beta
  obtain ⟨M, hM⟩ := eventually_atTop.mp hev_g
  refine eventually_atTop.mpr ⟨M + N, fun k hk ↦ ?_⟩
  have hsub : k = (k - N) + N := (Nat.sub_add_cancel (le_trans (Nat.le_add_left N M) hk)).symm
  rw [hsub, ← hg_eq (k - N), hM (k - N) (Nat.le_sub_of_add_le hk)]

instance instSeqCompactSpace : SeqCompactSpace BetaCofinite := by
  classical
  refine ⟨fun s _ ↦ ?_⟩
  by_cases hrep : ∃ x : BetaCofinite, {n : ℕ | s n = x}.Infinite
  · obtain ⟨x, hxinf⟩ := hrep
    have hex : ∀ k : ℕ, ∃ n > k, s n = x := fun k ↦ by
      by_contra hno
      push Not at hno
      have hsub : {n : ℕ | s n = x} ⊆ Set.Iic k := fun n hn ↦ by
        by_contra hgt
        exact hno n (not_le.mp hgt) hn
      exact hxinf ((Set.finite_Iic k).subset hsub)
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      (Classical.choose_spec (hex (φ k))).1
    have hφ_eq : ∀ k : ℕ, s (φ k) = x := fun k ↦ by
      cases k with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ k => exact (Classical.choose_spec (hex (φ k))).2
    exact ⟨x, mem_univ x, φ, hφ_strict, by simp [Function.comp_def, hφ_eq]⟩
  · push Not at hrep
    -- Every value occurs finitely often; build a strictly monotone injective subsequence.
    have hex : ∀ (k : ℕ) (S : Finset BetaCofinite), ∃ n > k, s n ∉ S := fun k S ↦ by
      have hfin : (⋃ x ∈ S, {n : ℕ | s n = x}).Finite :=
        S.finite_toSet.biUnion fun x _ ↦ hrep x
      have hfin' : ((Set.Iic k) ∪ (⋃ x ∈ S, {n : ℕ | s n = x})).Finite :=
        (Set.finite_Iic k).union hfin
      obtain ⟨n, hn⟩ := (Set.infinite_univ.sdiff hfin').nonempty
      refine ⟨n, ?_, ?_⟩
      · by_contra hle
        exact hn.2 (Or.inl (not_lt.mp hle))
      · intro hnS
        exact hn.2 (Or.inr (mem_iUnion₂.mpr ⟨s n, hnS, rfl⟩))
    let build : ℕ → Σ' (n : ℕ), Finset BetaCofinite :=
      Nat.rec ⟨0, {s 0}⟩ fun _ p ↦
        let m := Classical.choose (hex p.1 p.2)
        ⟨m, insert (s m) p.2⟩
    let φ : ℕ → ℕ := fun k ↦ (build k).1
    have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      (Classical.choose_spec (hex (build k).1 (build k).2)).1
    have hmem_S : ∀ {i j : ℕ}, i ≤ j → s (φ i) ∈ (build j).2 := by
      intro i j hij
      induction j with
      | zero =>
        have hi0 : i = 0 := Nat.eq_zero_of_le_zero hij
        subst hi0
        simp only [gt_iff_lt, Nat.rec_zero, Finset.mem_singleton, build, φ]
      | succ j ih =>
        rcases eq_or_lt_of_le hij with rfl | hlt
        · exact Finset.mem_insert_self _ _
        · exact Finset.mem_insert_of_mem (ih (Nat.lt_succ_iff.mp hlt))
    have hinj : Function.Injective (s ∘ φ) := by
      intro i j hij
      change s (φ i) = s (φ j) at hij
      rcases lt_trichotomy i j with hlt | rfl | hgt
      · exfalso
        have hnot : s (φ j) ∉ (build (j - 1)).2 := by
          have hj : j = (j - 1) + 1 := by omega
          rw [hj]
          exact (Classical.choose_spec (hex (build (j - 1)).1 (build (j - 1)).2)).2
        have hin : s (φ i) ∈ (build (j - 1)).2 := hmem_S (by omega)
        exact hnot (hij ▸ hin)
      · rfl
      · exfalso
        have hnot : s (φ i) ∉ (build (i - 1)).2 := by
          have hi : i = (i - 1) + 1 := by omega
          rw [hi]
          exact (Classical.choose_spec (hex (build (i - 1)).1 (build (i - 1)).2)).2
        have hin : s (φ j) ∈ (build (i - 1)).2 := hmem_S (by omega)
        exact hnot (hij.symm ▸ hin)
    -- Every injective sequence converges to `mk none`.
    refine ⟨BetaCofinite.mk none, mem_univ _, φ, hφ_strict, ?_⟩
    rw [tendsto_nhds]
    intro U hUo hnoneU
    have hcompl_fin : Uᶜ.Finite := by
      have hsub : Uᶜ ⊆ ofBeta '' {u : Ultrafilter ℕ | ofBeta u ∉ U} := by
        rintro ⟨_ | u⟩ hx
        · exact False.elim (hx hnoneU)
        · exact ⟨u, hx, rfl⟩
      exact ((hUo.2 hnoneU).image ofBeta).subset hsub
    have hpre_fin : ((s ∘ φ) ⁻¹' Uᶜ).Finite := hcompl_fin.preimage hinj.injOn
    obtain ⟨M, hM⟩ := hpre_fin.bddAbove
    refine eventually_atTop.mpr ⟨M + 1, fun k hk ↦ ?_⟩
    by_contra hnotU
    have hle : k ≤ M := hM hnotU
    omega

theorem uniqueSequentialLimitsSpace : UniqueSequentialLimitsSpace BetaCofinite where
  eq_of_tendsto := fun {s a b} ha hb ↦ by
    rcases a with ⟨_ | u⟩ <;> rcases b with ⟨_ | v⟩
    · rfl
    · have hev := eventually_eq_of_tendsto_ofBeta hb
      have hopen : ({ofBeta v} : Set BetaCofinite)ᶜ ∈ 𝓝 (BetaCofinite.mk none) :=
        isClosed_singleton.isOpen_compl.mem_nhds (by simp [ofBeta])
      obtain ⟨n, hn1, hn2⟩ := (hev.and (ha.eventually hopen)).exists
      exact False.elim (hn2 hn1)
    · have hev := eventually_eq_of_tendsto_ofBeta ha
      have hopen : ({ofBeta u} : Set BetaCofinite)ᶜ ∈ 𝓝 (BetaCofinite.mk none) :=
        isClosed_singleton.isOpen_compl.mem_nhds (by simp [ofBeta])
      obtain ⟨n, hn1, hn2⟩ := (hev.and (hb.eventually hopen)).exists
      exact False.elim (hn2 hn1)
    · have heva := eventually_eq_of_tendsto_ofBeta ha
      have hevb := eventually_eq_of_tendsto_ofBeta hb
      obtain ⟨n, hna, hnb⟩ := (heva.and hevb).exists
      exact hna.symm.trans hnb

theorem totallyPathDisconnectedSpace : TotallyPathDisconnectedSpace BetaCofinite where
  eq_of_joined := fun x y ⟨γ⟩ ↦ by
    have hclopen : ∀ u : Ultrafilter ℕ, IsClopen (γ ⁻¹' {ofBeta u}) := fun u ↦ by
      refine ⟨isClosed_singleton.preimage γ.continuous, ?_⟩
      rw [isOpen_iff_mem_nhds]
      intro t ht
      by_contra hnot
      have hne : ∀ n : ℕ, ∃ t' : unitInterval,
          dist t' t < (1 : ℝ) / ((n + 1 : ℕ) : ℝ) ∧ γ t' ≠ ofBeta u := fun n ↦ by
        by_contra hall
        push Not at hall
        apply hnot
        refine Filter.mem_of_superset
          (Metric.ball_mem_nhds t (show (0 : ℝ) < 1 / ((n + 1 : ℕ) : ℝ) by positivity))
          fun t' ht' ↦ ?_
        exact hall t' ht'
      choose seq hdist hne_u using hne
      have htend_I : Tendsto seq atTop (𝓝 t) := by
        rw [Metric.tendsto_atTop]
        intro ε hε
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
        refine ⟨N, fun n hn ↦ lt_trans (hdist n) ?_⟩
        exact lt_of_le_of_lt (one_div_le_one_div_of_le (by positivity)
          (by exact_mod_cast Nat.add_le_add_right hn 1)) hN
      have htend_X : Tendsto (fun n ↦ γ (seq n)) atTop (𝓝 (ofBeta u)) := by
        have h1 : Tendsto (γ ∘ seq) atTop (𝓝 (γ t)) :=
          γ.continuous.continuousAt.tendsto.comp htend_I
        simpa only [Function.comp_def, show γ t = ofBeta u from ht] using h1
      obtain ⟨n, hn⟩ := (eventually_eq_of_tendsto_ofBeta htend_X).exists
      exact hne_u n hn
    rcases x with ⟨_ | u⟩
    · rcases y with ⟨_ | v⟩
      · rfl
      · have hcl := hclopen v
        have h1 : (1 : unitInterval) ∈ γ ⁻¹' {ofBeta v} := γ.target
        have huniv : γ ⁻¹' {ofBeta v} = univ :=
          isClopen_iff.mp hcl |>.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨1, h1⟩)
        have h0 : (0 : unitInterval) ∈ γ ⁻¹' {ofBeta v} := huniv.symm ▸ mem_univ 0
        have h0' : γ 0 = ofBeta v := h0
        rw [γ.source] at h0'
        exact h0'
    · have hcl := hclopen u
      have h0 : (0 : unitInterval) ∈ γ ⁻¹' {ofBeta u} := γ.source
      have huniv : γ ⁻¹' {ofBeta u} = univ :=
        isClopen_iff.mp hcl |>.resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨0, h0⟩)
      have h1 : (1 : unitInterval) ∈ γ ⁻¹' {ofBeta u} := huniv.symm ▸ mem_univ 1
      have h1' : γ 1 = ofBeta u := h1
      rw [γ.target] at h1'
      exact h1'.symm

end BetaCofinite

/-! ### Part 3: Resolution of all 9 `Curated100` open problems -/

/-- `TBE-OP-8501`: no sequentially compact topological group contains `βℕ`. -/
theorem op8501 : ¬ Curated100Frontier8501 := by
  rintro ⟨X, _, hgrp, hbeta, hsc⟩
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10210`: `BetaCofinite` is `T₁`, sequentially compact, and contains `βℕ`. -/
theorem op10210 : Curated100Frontier10210 :=
  ⟨BetaCofinite, inferInstance, BetaCofinite.containsBetaNat, inferInstance, inferInstance⟩

/-- `TBE-OP-10569`: no sequentially compact `KC`-square space contains `βℕ`. -/
theorem op10569 : ¬ Curated100Frontier10569 := by
  rintro ⟨X, _, hbeta, hkc2, hsc⟩
  obtain ⟨e, he⟩ := hbeta
  let x₀ : X := e (pure 0)
  have _ : KCSpace X := ⟨fun s hs ↦ by
    have hprod : IsClosed (s ×ˢ ({x₀} : Set X)) :=
      hkc2.kc.isClosed_of_isCompact _ (hs.prod isCompact_singleton)
    have heq : s = (fun x : X ↦ (x, x₀)) ⁻¹' (s ×ˢ ({x₀} : Set X)) := by
      ext x
      simp only [mem_singleton_iff, mk_preimage_prod_left]
    rw [heq]
    exact hprod.preimage (continuous_id.prodMk continuous_const)⟩
  exact not_containsBetaNat_of_kcSpace_seqCompactSpace ⟨e, he⟩

/-- `TBE-OP-10571`: no sequentially compact regular space contains `βℕ`. -/
theorem op10571 : ¬ Curated100Frontier10571 := by
  rintro ⟨X, _, hbeta, hreg, hsc⟩
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10664`: no sequentially compact completely regular space contains `βℕ`. -/
theorem op10664 : ¬ Curated100Frontier10664 := by
  rintro ⟨X, _, hcr, hbeta, hsc⟩
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10666`: no sequentially compact `KC`-space contains `βℕ`. -/
theorem op10666 : ¬ Curated100Frontier10666 := by
  rintro ⟨X, _, hbeta, hkc, hsc⟩
  exact not_containsBetaNat_of_kcSpace_seqCompactSpace hbeta

/-- `TBE-OP-10667`: `BetaCofinite` is sequentially compact with unique sequential limits and
contains `βℕ`. -/
theorem op10667 : Curated100Frontier10667 :=
  ⟨BetaCofinite, inferInstance, BetaCofinite.containsBetaNat, inferInstance,
    BetaCofinite.uniqueSequentialLimitsSpace⟩

/-- `TBE-OP-10743`: no sequentially compact zero-dimensional space contains `βℕ`. -/
theorem op10743 : ¬ Curated100Frontier10743 := by
  rintro ⟨X, _, hbeta, hsc, hzd⟩
  have _ : RegularSpace X := inferInstance
  exact not_containsBetaNat_of_r1Space_seqCompactSpace hbeta

/-- `TBE-OP-10835`: `BetaCofinite` is sequentially compact, totally path-disconnected, and
contains `βℕ`. -/
theorem op10835 : Curated100Frontier10835 :=
  ⟨BetaCofinite, inferInstance, BetaCofinite.containsBetaNat, inferInstance,
    BetaCofinite.totallyPathDisconnectedSpace⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesBetaSeqCompact

end
end _Consolidated_001

-- Source: AgyProfilesCCLotsIndep.lean
section _Consolidated_002

/-!
# Three ZFC constructions: `GapLots`, `IndepBaire`, and `DenseGroupTwoPowC`

1. **`GapLots := WithTop (ℕ ×ₗ Lex (OmegaOne ⊕ OmegaOneᵒᵈ))`**: a linearly ordered topological
   space (`OrderTopology`) that is sequentially compact (hence `CountablyCompactSpace`) yet not
   locally compact at `⊤`, since every neighborhood of `⊤` contains a clopen copy of
   `Lex (OmegaOne ⊕ OmegaOneᵒᵈ)`, which has an `(ω₁, ω₁*)`-gap and is therefore not compact.
   Solves `TBE-OP-7312` (30 pts).

2. **`IndepBaire`**: Baire space `ℕ → ℕ` refined along pairwise disjoint closed Cantor blocks
   `K_n = {f | (∀ k < n, f k = 0) ∧ (∀ k ≥ n, f k ∈ {1, 2})}` using `IndependentFamilySpace ℝ`.
   It is `SubmetrizableSpace`, `SeparableSpace` (hence CCC), has weight `> 𝔠` at `0`, and is not
   `CountableDenseHomogeneousSpace` (comparing `D \ {0}` against `D`).
   Solves `TBE-OP-10034`, `TBE-OP-10249`, `TBE-OP-10432`.

3. **`DenseGroupTwoPowC`**: an explicit dense additive subgroup `H ⊆ (Set ℝ → ZMod 2)` of
   cardinality `𝔠` via finite-support trace indicators, giving a homogeneous topological group of
   size `𝔠` and weight `2^𝔠 > 𝔠`.
   Solves `TBE-OP-10417`, `TBE-OP-10945`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCCLotsIndep

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: `GapLots` (`TBE-OP-7312`, 30 pts) -/

/-- The `(ω₁, ω₁*)`-gap linear order `Lex (OmegaOne ⊕ OmegaOneᵒᵈ)`. -/
abbrev GapBlock : Type := Lex (OmegaOne ⊕ OmegaOneᵒᵈ)

/-- The linearly ordered space `WithTop (ℕ ×ₗ GapBlock)`. -/
abbrev GapLots : Type := WithTop (ℕ ×ₗ GapBlock)

namespace GapLots

/-- Order topology on `GapLots`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace GapLots :=
  Preorder.topology GapLots

instance instOrderTopology : OrderTopology GapLots := ⟨rfl⟩

/-- Minimum element of `GapBlock`. -/
noncomputable def blockMin : GapBlock := toLex (Sum.inl (⊥ : OmegaOne))

/-- Maximum element of `GapBlock`. -/
noncomputable def blockMax : GapBlock := toLex (Sum.inr (OrderDual.toDual (⊥ : OmegaOne)))

private theorem toLex_inl_le_inl {α β : OmegaOne} (h : α ≤ β) :
    (toLex (Sum.inl α) : GapBlock) ≤ toLex (Sum.inl β) := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact le_rfl
  · exact le_of_lt (Sum.Lex.inl hlt)

private theorem toLex_inl_lt_inl {α β : OmegaOne} (h : α < β) :
    (toLex (Sum.inl α) : GapBlock) < toLex (Sum.inl β) :=
  Sum.Lex.inl h

private theorem toLex_inr_le_inr {α β : OmegaOne} (h : β ≤ α) :
    (toLex (Sum.inr (OrderDual.toDual α)) : GapBlock) ≤
      toLex (Sum.inr (OrderDual.toDual β)) := by
  rcases eq_or_lt_of_le h with rfl | hlt
  · exact le_rfl
  · exact le_of_lt (Sum.Lex.inr hlt)

private theorem toLex_inr_lt_inr {α β : OmegaOne} (h : β < α) :
    (toLex (Sum.inr (OrderDual.toDual α)) : GapBlock) <
      toLex (Sum.inr (OrderDual.toDual β)) :=
  Sum.Lex.inr h

private theorem toLex_inl_lt_inr (α : OmegaOne) (β : OmegaOneᵒᵈ) :
    (toLex (Sum.inl α) : GapBlock) < toLex (Sum.inr β) :=
  Sum.Lex.sep α β

theorem blockMin_le (g : GapBlock) : blockMin ≤ g := by
  cases hg : ofLex g with
  | inl α =>
    have hge : g = toLex (Sum.inl α) := ofLex.injective hg
    rw [hge]
    exact toLex_inl_le_inl bot_le
  | inr β =>
    have hge : g = toLex (Sum.inr β) := ofLex.injective hg
    rw [hge]
    exact le_of_lt (toLex_inl_lt_inr _ _)

theorem le_blockMax (g : GapBlock) : g ≤ blockMax := by
  cases hg : ofLex g with
  | inl α =>
    have hge : g = toLex (Sum.inl α) := ofLex.injective hg
    rw [hge]
    exact le_of_lt (toLex_inl_lt_inr _ _)
  | inr β =>
    have hge : g = toLex (Sum.inr β) := ofLex.injective hg
    rw [hge]
    exact toLex_inr_le_inr bot_le

/-- Every sequence in the well-ordered type `OmegaOne` has a monotone subsequence. -/
private theorem exists_monotone_subseq_omegaOne (a : ℕ → OmegaOne) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Monotone (a ∘ φ) := by
  have hmin : ∀ n : ℕ, ∃ k ≥ n, ∀ m ≥ n, a k ≤ a m := fun n ↦ by
    let S : Set OmegaOne := {x | ∃ m ≥ n, a m = x}
    have hSne : S.Nonempty := ⟨a n, n, le_rfl, rfl⟩
    let x₀ : OmegaOne := WellFounded.min (wellFounded_lt (α := OmegaOne)) S hSne
    have hx₀ : x₀ ∈ S := WellFounded.min_mem _ S hSne
    obtain ⟨k, hkn, hka⟩ := hx₀
    refine ⟨k, hkn, fun m hm ↦ ?_⟩
    rw [hka]
    exact le_of_not_gt (WellFounded.not_lt_min _ S ⟨m, hm, rfl⟩)
  let φ : ℕ → ℕ := Nat.rec (Classical.choose (hmin 0))
    (fun _ prev ↦ Classical.choose (hmin (prev + 1)))
  have hφ_ge : ∀ i : ℕ, (φ i) + 1 ≤ φ (i + 1) := fun i ↦
    (Classical.choose_spec (hmin (φ i + 1))).1
  have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun i ↦ by
    have := hφ_ge i
    omega
  have hφ_mono : Monotone (a ∘ φ) := monotone_nat_of_le_succ fun i ↦ by
    cases i with
    | zero =>
      exact (Classical.choose_spec (hmin 0)).2 (φ 1) (Nat.zero_le _)
    | succ i =>
      exact (Classical.choose_spec (hmin (φ i + 1))).2 (φ (i + 2))
        (le_trans (hφ_ge i) (Nat.le_of_succ_le (hφ_ge (i + 1))))
  exact ⟨φ, hφ_strict, hφ_mono⟩

/-- Every sequence in `GapBlock` has a convergent subsequence in `GapLots` inside block `n`. -/
private theorem seqCompact_block (n : ℕ) (g : ℕ → GapBlock) :
    ∃ (y : GapLots) (φ : ℕ → ℕ), StrictMono φ ∧
      Tendsto (fun k ↦ (↑(toLex (n, g (φ k))) : GapLots)) atTop (𝓝 y) := by
  by_cases hinl : {k : ℕ | ∃ α : OmegaOne, ofLex (g k) = Sum.inl α}.Infinite
  · have hex : ∀ m : ℕ, ∃ k > m, ∃ α : OmegaOne, ofLex (g k) = Sum.inl α := fun m ↦ by
      by_contra hno
      push Not at hno
      have hsub : {k : ℕ | ∃ α : OmegaOne, ofLex (g k) = Sum.inl α} ⊆ Set.Iic m := fun k hk ↦ by
        obtain ⟨α, hα⟩ := hk
        by_contra hgt
        exact hno k (not_le.mp hgt) α hα
      exact hinl ((Set.finite_Iic m).subset hsub)
    let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
      (Classical.choose_spec (hex (ψ i))).1
    have hψ_inl : ∀ i : ℕ, ∃ α : OmegaOne, ofLex (g (ψ i)) = Sum.inl α := fun i ↦ by
      cases i with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ i => exact (Classical.choose_spec (hex (ψ i))).2
    choose a ha using hψ_inl
    obtain ⟨ρ, hρ_strict, hρ_mono⟩ := exists_monotone_subseq_omegaOne a
    obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range (a ∘ ρ))
    let x : OmegaOne := ⨆ k : ℕ, a (ρ k)
    have hx_ge : ∀ k : ℕ, a (ρ k) ≤ x := fun k ↦ le_ciSup ⟨u, hu⟩ k
    let y : GapLots := ↑(toLex (n, (toLex (Sum.inl x) : GapBlock)))
    refine ⟨y, fun k ↦ ψ (ρ k), hψ_strict.comp hρ_strict, ?_⟩
    have hseq_eq : ∀ k : ℕ, (↑(toLex (n, g (ψ (ρ k)))) : GapLots) =
        ↑(toLex (n, (toLex (Sum.inl (a (ρ k))) : GapBlock))) := fun k ↦ by
      have hg : g (ψ (ρ k)) = toLex (Sum.inl (a (ρ k))) :=
        ofLex.injective (ha (ρ k))
      rw [hg]
    rw [tendsto_order]
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · cases z with
      | top => exact False.elim (not_lt_of_ge le_top hz)
      | coe p =>
        rcases hp : ofLex p with ⟨m, b⟩
        have hp_eq : p = toLex (m, b) := ofLex.injective hp
        subst hp_eq
        have hlt : toLex (m, b) < toLex (n, (toLex (Sum.inl x) : GapBlock)) :=
          WithTop.coe_lt_coe.mp hz
        rcases Prod.Lex.lt_iff.mp hlt with hmn | ⟨rfl, hbx⟩
        · refine eventually_atTop.mpr ⟨0, fun k _ ↦ ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl hmn))
        · cases hb : ofLex b with
          | inl β =>
            have hb_eq : b = toLex (Sum.inl β) := ofLex.injective hb
            subst hb_eq
            have hβx : β < x := by
              cases hbx with
              | inl h => exact h
            have hexk : ∃ k : ℕ, β < a (ρ k) := by
              by_contra hno
              push Not at hno
              exact not_lt_of_ge (ciSup_le hno) hβx
            obtain ⟨k₀, hk₀⟩ := hexk
            refine eventually_atTop.mpr ⟨k₀, fun k hk ↦ ?_⟩
            rw [hseq_eq k]
            exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
              toLex_inl_lt_inl (lt_of_lt_of_le hk₀ (hρ_mono hk))⟩))
          | inr β =>
            have hb_eq : b = toLex (Sum.inr β) := ofLex.injective hb
            subst hb_eq
            exact False.elim (not_lt_of_ge (le_of_lt (toLex_inl_lt_inr x β)) hbx)
    · refine eventually_atTop.mpr ⟨0, fun k _ ↦ lt_of_le_of_lt ?_ hz⟩
      rw [hseq_eq k]
      exact WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
        toLex_inl_le_inl (hx_ge k)⟩))
  · have hinr : {k : ℕ | ∃ β : OmegaOne, ofLex (g k) = Sum.inr (OrderDual.toDual β)}.Infinite := by
      have hcov : (Set.univ : Set ℕ) =
          {k : ℕ | ∃ α : OmegaOne, ofLex (g k) = Sum.inl α} ∪
          {k : ℕ | ∃ β : OmegaOne, ofLex (g k) = Sum.inr (OrderDual.toDual β)} := by
        ext k
        simp only [mem_univ, mem_union, mem_ofPred_eq, true_iff]
        cases hk : ofLex (g k) with
        | inl α => exact Or.inl ⟨α, rfl⟩
        | inr β => exact Or.inr ⟨OrderDual.ofDual β, rfl⟩
      by_contra hfin
      exact Set.infinite_univ (hcov ▸ (Set.not_infinite.mp hinl).union (Set.not_infinite.mp hfin))
    have hex : ∀ m : ℕ, ∃ k > m, ∃ β : OmegaOne,
        ofLex (g k) = Sum.inr (OrderDual.toDual β) := fun m ↦ by
      by_contra hno
      push Not at hno
      have hsub : {k : ℕ | ∃ β : OmegaOne, ofLex (g k) = Sum.inr (OrderDual.toDual β)} ⊆
          Set.Iic m := fun k hk ↦ by
        obtain ⟨β, hβ⟩ := hk
        by_contra hgt
        exact hno k (not_le.mp hgt) β hβ
      exact hinr ((Set.finite_Iic m).subset hsub)
    let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
      (Classical.choose_spec (hex (ψ i))).1
    have hψ_inr : ∀ i : ℕ, ∃ β : OmegaOne,
        ofLex (g (ψ i)) = Sum.inr (OrderDual.toDual β) := fun i ↦ by
      cases i with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ i => exact (Classical.choose_spec (hex (ψ i))).2
    choose b hb using hψ_inr
    obtain ⟨ρ, hρ_strict, hρ_mono⟩ := exists_monotone_subseq_omegaOne b
    obtain ⟨u, hu⟩ := OmegaOne.bddAbove_of_countable (Set.countable_range (b ∘ ρ))
    let x : OmegaOne := ⨆ k : ℕ, b (ρ k)
    have hx_ge : ∀ k : ℕ, b (ρ k) ≤ x := fun k ↦ le_ciSup ⟨u, hu⟩ k
    let y : GapLots := ↑(toLex (n, (toLex (Sum.inr (OrderDual.toDual x)) : GapBlock)))
    refine ⟨y, fun k ↦ ψ (ρ k), hψ_strict.comp hρ_strict, ?_⟩
    have hseq_eq : ∀ k : ℕ, (↑(toLex (n, g (ψ (ρ k)))) : GapLots) =
        ↑(toLex (n, (toLex (Sum.inr (OrderDual.toDual (b (ρ k)))) : GapBlock))) := fun k ↦ by
      have hg : g (ψ (ρ k)) = toLex (Sum.inr (OrderDual.toDual (b (ρ k)))) :=
        ofLex.injective (hb (ρ k))
      rw [hg]
    rw [tendsto_order]
    refine ⟨fun z hz ↦ ?_, fun z hz ↦ ?_⟩
    · refine eventually_atTop.mpr ⟨0, fun k _ ↦ lt_of_lt_of_le hz ?_⟩
      rw [hseq_eq k]
      exact WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
        toLex_inr_le_inr (hx_ge k)⟩))
    · cases z with
      | top =>
        refine eventually_atTop.mpr ⟨0, fun k _ ↦ WithTop.coe_lt_top _⟩
      | coe p =>
        rcases hp : ofLex p with ⟨m, c⟩
        have hp_eq : p = toLex (m, c) := ofLex.injective hp
        subst hp_eq
        have hlt : toLex (n, (toLex (Sum.inr (OrderDual.toDual x)) : GapBlock)) < toLex (m, c) :=
          WithTop.coe_lt_coe.mp hz
        rcases Prod.Lex.lt_iff.mp hlt with hnm | ⟨rfl, hxc⟩
        · refine eventually_atTop.mpr ⟨0, fun k _ ↦ ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl hnm))
        · cases hc : ofLex c with
          | inl α =>
            have hc_eq : c = toLex (Sum.inl α) := ofLex.injective hc
            subst hc_eq
            exact False.elim (not_lt_of_ge (le_of_lt (toLex_inl_lt_inr α _)) hxc)
          | inr γ =>
            have hc_eq : c = toLex (Sum.inr γ) := ofLex.injective hc
            subst hc_eq
            have hγx : OrderDual.ofDual γ < x := by
              cases hxc with
              | inr h => exact h
            have hexk : ∃ k : ℕ, OrderDual.ofDual γ < b (ρ k) := by
              by_contra hno
              push Not at hno
              exact not_lt_of_ge (ciSup_le hno) hγx
            obtain ⟨k₀, hk₀⟩ := hexk
            refine eventually_atTop.mpr ⟨k₀, fun k hk ↦ ?_⟩
            rw [hseq_eq k]
            exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
              toLex_inr_lt_inr (lt_of_lt_of_le hk₀ (hρ_mono hk))⟩))

instance instSeqCompactSpace : SeqCompactSpace GapLots := by
  refine ⟨fun s _ ↦ ?_⟩
  by_cases htop : {k : ℕ | s k = ⊤}.Infinite
  · have hex : ∀ m : ℕ, ∃ k > m, s k = ⊤ := fun m ↦ by
      by_contra hno
      push Not at hno
      exact htop ((Set.finite_Iic m).subset fun k hk ↦ by
        by_contra hgt
        exact hno k (not_le.mp hgt) hk)
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
      (fun _ prev ↦ Classical.choose (hex prev))
    have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun i ↦
      (Classical.choose_spec (hex (φ i))).1
    have hφ_eq : ∀ i : ℕ, s (φ i) = ⊤ := fun i ↦ by
      cases i with
      | zero => exact (Classical.choose_spec (hex 0)).2
      | succ i => exact (Classical.choose_spec (hex (φ i))).2
    exact ⟨⊤, mem_univ _, φ, hφ_strict, by simp [Function.comp_def, hφ_eq]⟩
  · obtain ⟨N, hN⟩ := (Set.not_infinite.mp htop).bddAbove
    have hne_top : ∀ k : ℕ, s (k + (N + 1)) ≠ ⊤ := fun k hk ↦ by
      have := hN hk
      omega
    let nOf : ℕ → ℕ := fun k ↦
      match s (k + (N + 1)) with
      | ⊤ => 0
      | (p : ℕ ×ₗ GapBlock) => (ofLex p).1
    let gOf : ℕ → GapBlock := fun k ↦
      match s (k + (N + 1)) with
      | ⊤ => blockMin
      | (p : ℕ ×ₗ GapBlock) => (ofLex p).2
    have hval : ∀ k : ℕ, s (k + (N + 1)) = ↑(toLex (nOf k, gOf k)) := fun k ↦ by
      cases hs : s (k + (N + 1)) with
      | none => exact False.elim (hne_top k hs)
      | some p => simp only [nOf, gOf, hs]; rfl
    by_cases hrep : ∃ n : ℕ, {k : ℕ | nOf k = n}.Infinite
    · obtain ⟨n, hninf⟩ := hrep
      have hex : ∀ m : ℕ, ∃ k > m, nOf k = n := fun m ↦ by
        by_contra hno
        push Not at hno
        exact hninf ((Set.finite_Iic m).subset fun k hk ↦ by
          by_contra hgt
          exact hno k (not_le.mp hgt) hk)
      let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
        (fun _ prev ↦ Classical.choose (hex prev))
      have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
        (Classical.choose_spec (hex (ψ i))).1
      have hψ_n : ∀ i : ℕ, nOf (ψ i) = n := fun i ↦ by
        cases i with
        | zero => exact (Classical.choose_spec (hex 0)).2
        | succ i => exact (Classical.choose_spec (hex (ψ i))).2
      obtain ⟨y, ρ, hρ_strict, hlim⟩ := seqCompact_block n (fun i ↦ gOf (ψ i))
      refine ⟨y, mem_univ _, fun i ↦ ψ (ρ i) + (N + 1),
        (strictMono_id.add_const (N + 1)).comp (hψ_strict.comp hρ_strict), ?_⟩
      refine hlim.congr fun i ↦ ?_
      change (↑(toLex (n, gOf (ψ (ρ i)))) : GapLots) = s (ψ (ρ i) + (N + 1))
      rw [hval (ψ (ρ i)), hψ_n (ρ i)]
    · push Not at hrep
      have hex : ∀ m : ℕ, ∃ k > m, m < nOf k := fun m ↦ by
        have hfin : (Set.Iic m ∪ ⋃ n ∈ Finset.range (m + 1), {k : ℕ | nOf k = n}).Finite :=
          (Set.finite_Iic m).union ((Finset.range (m + 1)).finite_toSet.biUnion fun n _ ↦ hrep n)
        obtain ⟨k, hk⟩ := (Set.infinite_univ.sdiff hfin).nonempty
        refine ⟨k, ?_, ?_⟩
        · by_contra hle
          exact hk.2 (Or.inl (not_lt.mp hle))
        · by_contra hle
          have hmem : nOf k ∈ Finset.range (m + 1) :=
            Finset.mem_range.mpr (Nat.lt_succ_of_le (not_lt.mp hle))
          exact hk.2 (Or.inr (mem_iUnion₂.mpr ⟨nOf k, hmem, rfl⟩))
      let ψ : ℕ → ℕ := Nat.rec (Classical.choose (hex 0))
        (fun _ prev ↦ Classical.choose (hex (max prev (nOf prev))))
      have hψ_strict : StrictMono ψ := strictMono_nat_of_lt_succ fun i ↦
        lt_of_le_of_lt (le_max_left _ _) (Classical.choose_spec (hex _)).1
      have hψ_n_lt : ∀ i : ℕ, nOf (ψ i) < nOf (ψ (i + 1)) := fun i ↦
        lt_of_le_of_lt (le_max_right _ _) (Classical.choose_spec (hex _)).2
      have hψ_n_strict : StrictMono (nOf ∘ ψ) := strictMono_nat_of_lt_succ hψ_n_lt
      refine ⟨⊤, mem_univ _, fun i ↦ ψ i + (N + 1),
        (strictMono_id.add_const (N + 1)).comp hψ_strict, ?_⟩
      rw [tendsto_order]
      refine ⟨fun z hz ↦ ?_, fun z hz ↦ False.elim (not_lt_of_ge le_top hz)⟩
      cases z with
      | none => exact False.elim (lt_irrefl _ hz)
      | some p =>
        rcases hp : ofLex p with ⟨m, g⟩
        have hp_eq : p = toLex (m, g) := ofLex.injective hp
        subst hp_eq
        refine eventually_atTop.mpr ⟨m + 1, fun i hi ↦ ?_⟩
        change ↑(toLex (m, g)) < s (ψ i + (N + 1))
        rw [hval (ψ i)]
        have hm_lt : m < nOf (ψ i) :=
          lt_of_lt_of_le (Nat.lt_succ_self m) (le_trans hi (hψ_n_strict.id_le i))
        exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl hm_lt))

theorem countablyCompactSpace : CountablyCompactSpace GapLots := inferInstance

/-- `GapLots` is not locally compact: every neighborhood of `⊤` contains a clopen copy of
`GapBlock`, which has an `(ω₁, ω₁*)`-gap and is therefore noncompact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace GapLots := by
  intro hlc
  obtain ⟨K, hKc, hKnhds⟩ := exists_compact_mem_nhds (⊤ : GapLots)
  have _ : Nontrivial GapLots := ⟨⟨↑(toLex (0, blockMin)), ⊤, ne_of_lt (WithTop.coe_lt_top _)⟩⟩
  obtain ⟨z, hztop, hzsub⟩ := nhds_top_basis.mem_iff.mp hKnhds
  cases z with
  | none => exact lt_irrefl _ hztop
  | some p =>
    rcases hp : ofLex p with ⟨n, g⟩
    have hp_eq : p = toLex (n, g) := ofLex.injective hp
    subst hp_eq
    let B : Set GapLots :=
      Set.Icc (↑(toLex (n + 1, blockMin))) (↑(toLex (n + 1, blockMax)))
    have hBsub : B ⊆ K := fun x hx ↦ hzsub <| by
      refine lt_of_lt_of_le ?_ hx.1
      exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inl (Nat.lt_succ_self n)))
    have hBc : IsCompact B := hKc.of_isClosed_subset isClosed_Icc hBsub
    let U : OmegaOne ⊕ OmegaOne → Set GapLots := fun s ↦
      match s with
      | Sum.inl α => Set.Iio (↑(toLex (n + 1, (toLex (Sum.inl α) : GapBlock))))
      | Sum.inr β => Set.Ioi (↑(toLex (n + 1, (toLex (Sum.inr (OrderDual.toDual β)) : GapBlock))))
    have hUo : ∀ s, IsOpen (U s) := fun s ↦ by
      cases s with
      | inl α => exact isOpen_Iio
      | inr β => exact isOpen_Ioi
    have hcov : B ⊆ ⋃ s, U s := by
      intro x hx
      cases x with
      | none => exact False.elim (not_lt_of_ge hx.2 (WithTop.coe_lt_top _))
      | some q =>
        rcases hq : ofLex q with ⟨m, c⟩
        have hq_eq : q = toLex (m, c) := ofLex.injective hq
        subst hq_eq
        have hm1 : n + 1 ≤ m := by
          rcases Prod.Lex.le_iff.mp (WithTop.coe_le_coe.mp hx.1) with hlt | ⟨heq, _⟩
          · exact le_of_lt hlt
          · exact le_of_eq heq
        have hm2 : m ≤ n + 1 := by
          rcases Prod.Lex.le_iff.mp (WithTop.coe_le_coe.mp hx.2) with hlt | ⟨heq, _⟩
          · exact le_of_lt hlt
          · exact le_of_eq heq
        have hm : m = n + 1 := le_antisymm hm2 hm1
        subst hm
        cases hc : ofLex c with
        | inl α =>
          have hc_eq : c = toLex (Sum.inl α) := ofLex.injective hc
          subst hc_eq
          refine mem_iUnion.mpr ⟨Sum.inl (Order.succ α), ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
            toLex_inl_lt_inl (Order.lt_succ α)⟩))
        | inr β =>
          have hc_eq : c = toLex (Sum.inr β) := ofLex.injective hc
          subst hc_eq
          refine mem_iUnion.mpr ⟨Sum.inr (Order.succ (OrderDual.ofDual β)), ?_⟩
          exact WithTop.coe_lt_coe.mpr (Prod.Lex.lt_iff.mpr (Or.inr ⟨rfl,
            toLex_inr_lt_inr (Order.lt_succ (OrderDual.ofDual β))⟩))
    obtain ⟨t, ht⟩ := hBc.elim_finite_subcover U hUo hcov
    let S : Set OmegaOne := {γ : OmegaOne | Sum.inl γ ∈ t ∨ Sum.inr γ ∈ t}
    have hSc : S.Countable := by
      have h1 : {γ : OmegaOne | Sum.inl γ ∈ t}.Countable :=
        (t.finite_toSet.preimage (Sum.inl_injective.injOn)).countable
      have h2 : {γ : OmegaOne | Sum.inr γ ∈ t}.Countable :=
        (t.finite_toSet.preimage (Sum.inr_injective.injOn)).countable
      exact h1.union h2
    obtain ⟨γ₀, hγ₀⟩ := OmegaOne.bddAbove_of_countable hSc
    let γ₁ : OmegaOne := Order.succ γ₀
    let pt : GapLots := ↑(toLex (n + 1, (toLex (Sum.inl γ₁) : GapBlock)))
    have hptB : pt ∈ B := ⟨WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
      blockMin_le _⟩)), WithTop.coe_le_coe.mpr (Prod.Lex.le_iff.mpr (Or.inr ⟨rfl,
      le_blockMax _⟩))⟩
    obtain ⟨s, hst, hpts⟩ := mem_iUnion₂.mp (ht hptB)
    cases s with
    | inl α =>
      have hlt : γ₁ < α := by
        rcases Prod.Lex.lt_iff.mp (WithTop.coe_lt_coe.mp hpts) with h | ⟨_, h2⟩
        · exact False.elim (lt_irrefl _ h)
        · cases h2 with
          | inl h => exact h
      have hle : α ≤ γ₀ := hγ₀ (Or.inl hst)
      exact not_lt_of_ge hle (lt_trans (Order.lt_succ γ₀) hlt)
    | inr β =>
      rcases Prod.Lex.lt_iff.mp (WithTop.coe_lt_coe.mp hpts) with h | ⟨_, h2⟩
      · exact False.elim (lt_irrefl _ h)
      · exact not_lt_of_ge (le_of_lt (toLex_inl_lt_inr γ₁ (OrderDual.toDual β))) h2

end GapLots

/-! ### Part 2: `IndepBaire` (`TBE-OP-10034`, `10249`, `10432`) -/

/-- Carrier of `IndepBaire`, equal to Baire space `ℕ → ℕ`. -/
structure IndepBaire where
  /-- Underlying sequence in `ℕ → ℕ`. -/
  val : ℕ → ℕ

namespace IndepBaire

/-- The countable dense set `D` of eventually-zero sequences. -/
def denseSet : Set IndepBaire := {x | ∀ᶠ k in atTop, x.val k = 0}

/-- The base point `0 : ℕ → ℕ`. -/
def zeroPt : IndepBaire := ⟨fun _ ↦ 0⟩

/-- The `n`-th Cantor block `K_n = {f | (∀ k < n, f k = 0) ∧ (∀ k ≥ n, f k ∈ {1, 2})}`. -/
def block (n : ℕ) : Set IndepBaire :=
  {x | (∀ k < n, x.val k = 0) ∧ (∀ k ≥ n, x.val k = 1 ∨ x.val k = 2)}

theorem block_disjoint {m n : ℕ} (h : m ≠ n) : Disjoint (block m) (block n) := by
  rw [Set.disjoint_left]
  intro x hxm hxn
  rcases lt_or_gt_of_ne h with hlt | hgt
  · rcases hxm.2 m le_rfl with h1 | h2
    · have := hxn.1 m hlt; omega
    · have := hxn.1 m hlt; omega
  · rcases hxn.2 n le_rfl with h1 | h2
    · have := hxm.1 n hgt; omega
    · have := hxm.1 n hgt; omega

theorem denseSet_disjoint_block (n : ℕ) : Disjoint denseSet (block n) := by
  rw [Set.disjoint_left]
  intro x hxd hxb
  obtain ⟨N, hN⟩ := eventually_atTop.mp hxd
  have h0 : x.val (max N n) = 0 := hN (max N n) (le_max_left N n)
  rcases hxb.2 (max N n) (le_max_right N n) with h1 | h2 <;> omega

/-- Explicit bijection `block n ≃ (ℕ → Bool)`. -/
def blockEquiv (n : ℕ) : block n ≃ (ℕ → Bool) where
  toFun x k := decide (x.val.val (k + n) = 1)
  invFun b :=
    ⟨⟨fun k ↦ if k < n then 0 else if b (k - n) then 1 else 2⟩,
      ⟨fun k hk ↦ by simp only [hk, ↓reduceIte], fun k hk ↦ by
        have hnot : ¬ k < n := not_lt.mpr hk
        simp only [hnot, ↓reduceIte]
        cases b (k - n) <;> simp⟩⟩
  left_inv x := by
    cases x with
    | mk xv hx =>
      cases xv with
      | mk f =>
        apply Subtype.ext
        change IndepBaire.mk _ = IndepBaire.mk f
        congr 1
        funext k
        by_cases hk : k < n
        · have h0 : f k = 0 := hx.1 k hk
          simp only [hk, ↓reduceIte, h0]
        · have hge : n ≤ k := not_lt.mp hk
          have hsub : k - n + n = k := Nat.sub_add_cancel hge
          simp only [hk, ↓reduceIte, hsub]
          rcases hx.2 k hge with h1 | h2
          · change f k = 1 at h1
            simp only [h1, decide_true, ↓reduceIte]
          · change f k = 2 at h2
            simp only [h2, OfNat.ofNat_ne_one, decide_false, Bool.false_eq_true, ↓reduceIte]
  right_inv b := by
    funext k
    have hnot : ¬ k + n < n := by omega
    simp only [hnot, ↓reduceIte, Nat.add_sub_cancel]
    cases b k <;> simp

theorem mk_block (n : ℕ) : #(block n) = 𝔠 := by
  rw [Cardinal.mk_congr (blockEquiv n), Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat,
    Cardinal.lift_id, Cardinal.lift_id, Cardinal.two_power_aleph0]

/-- Chosen bijection `IndependentFamilySpace ℝ ≃ block n` for each `n : ℕ`. -/
noncomputable def blockChart (n : ℕ) : IndependentFamilySpace ℝ ≃ block n :=
  Classical.choice (Cardinal.eq.mp ((IndependentFamilySpace.mk_eq ℝ).trans
    (Cardinal.mk_real.trans (mk_block n).symm)))

/-- Standard Baire metric topology on `IndepBaire`. -/
@[instance_reducible]
def baireTop : TopologicalSpace IndepBaire :=
  TopologicalSpace.induced IndepBaire.val inferInstance

theorem metrizable_baireTop : @MetrizableSpace IndepBaire baireTop := by
  let _ : TopologicalSpace IndepBaire := baireTop
  have hind : IsEmbedding IndepBaire.val :=
    ⟨⟨rfl⟩, fun x y h ↦ by cases x; cases y; cases h; rfl⟩
  exact hind.metrizableSpace

/-- The independent-family open set `refSet S` associated to `S : Set ℝ`. -/
noncomputable def refSet (S : Set ℝ) : Set IndepBaire :=
  (⋃ n : ℕ, block n)ᶜ ∪ ⋃ n : ℕ, (Subtype.val ∘ blockChart n) '' IndependentFamilySpace.basicSet S

/-- The refined topology on `IndepBaire`: Baire open sets plus `{refSet S | S : Set ℝ}`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace IndepBaire :=
  TopologicalSpace.generateFrom ({V | @IsOpen IndepBaire baireTop V} ∪ range refSet)

theorem le_baireTop : instTopologicalSpace ≤ baireTop := by
  intro U hUo
  exact isOpen_generateFrom_of_mem (Or.inl hUo)

theorem submetrizableSpace : SubmetrizableSpace IndepBaire :=
  ⟨baireTop, le_baireTop, metrizable_baireTop⟩

theorem isOpen_refSet (S : Set ℝ) : IsOpen (refSet S) :=
  isOpen_generateFrom_of_mem (Or.inr (mem_range_self S))

theorem denseSet_subset_refSet (S : Set ℝ) : denseSet ⊆ refSet S := fun x hx ↦
  Or.inl fun hmem ↦ by
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact Set.disjoint_left.mp (denseSet_disjoint_block n) hx hn

theorem dense_denseSet_diff_zero : Dense (denseSet \ {zeroPt}) := by
  rw [dense_iff_inter_open]
  intro U hUo hUne
  obtain ⟨x, hxU⟩ := hUne
  have hbasic : ∀ {W : Set IndepBaire}, IsOpen W → x ∈ W →
      ∃ (V : Set IndepBaire) (𝒮 : Finset (Set ℝ)),
        @IsOpen IndepBaire baireTop V ∧ x ∈ V ∧
        (V ∩ ⋂ S ∈ 𝒮, refSet S) ⊆ W := by
    classical
    intro W hWo hxW
    change GenerateOpen _ W at hWo
    induction hWo with
    | basic W hW =>
      rcases hW with hV | ⟨S, rfl⟩
      · exact ⟨W, ∅, hV, hxW, fun y hy ↦ hy.1⟩
      · exact ⟨univ, {S}, @isOpen_univ _ baireTop, mem_univ x, fun y hy ↦ by
          simpa only [Finset.mem_singleton, iInter_iInter_eq_left] using hy.2⟩
    | univ => exact ⟨univ, ∅, @isOpen_univ _ baireTop, mem_univ x, fun _ _ ↦ mem_univ _⟩
    | inter A B _ _ ihA ihB =>
      obtain ⟨V₁, 𝒮₁, hV₁, hx₁, hsub₁⟩ := ihA hxW.1
      obtain ⟨V₂, 𝒮₂, hV₂, hx₂, hsub₂⟩ := ihB hxW.2
      refine ⟨V₁ ∩ V₂, 𝒮₁ ∪ 𝒮₂, @IsOpen.inter _ baireTop _ _ hV₁ hV₂, ⟨hx₁, hx₂⟩,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1.1, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_left _ hS)⟩,
        hsub₂ ⟨hy.1.2, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_right _ hS)⟩⟩⟩
    | sUnion K _ ih =>
      obtain ⟨A, hAK, hxA⟩ := hxW
      obtain ⟨V, 𝒮, hV, hxV, hsub⟩ := ih A hAK hxA
      exact ⟨V, 𝒮, hV, hxV, hsub.trans (subset_sUnion_of_mem hAK)⟩
  obtain ⟨V, 𝒮, hVo, hxV, hsub⟩ := hbasic hUo hxU
  obtain ⟨W, hWo, rfl⟩ := hVo
  have hmem_nhds : W ∈ 𝓝 x.val := hWo.mem_nhds hxV
  rw [nhds_pi, Filter.mem_pi] at hmem_nhds
  obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem_nhds
  obtain ⟨N, hN⟩ := hIfin.bddAbove
  let y : IndepBaire := ⟨fun k ↦ if k ≤ N then x.val k else if k = N + 1 then 1 else 0⟩
  have hyV : y.val ∈ W := ht_sub fun i hi ↦ by
    have hiN : i ≤ N := hN hi
    have heq : y.val i = x.val i := by simp only [hiN, ↓reduceIte, y]
    rw [heq]
    exact mem_of_mem_nhds (ht_mem i)
  have hy_dense : y ∈ denseSet := eventually_atTop.mpr ⟨N + 2, fun k hk ↦ by
    have h1 : ¬ k ≤ N := by omega
    have h2 : k ≠ N + 1 := by omega
    simp only [h1, ↓reduceIte, h2, y]⟩
  have hy_ne : y ≠ zeroPt := fun heq ↦ by
    have h1 := congrArg (fun z : IndepBaire ↦ z.val (N + 1)) heq
    have hnot : ¬ N + 1 ≤ N := by omega
    simp [y, zeroPt, hnot] at h1
  refine ⟨y, hsub ⟨hyV, mem_iInter₂.mpr fun S _ ↦ denseSet_subset_refSet S hy_dense⟩,
    hy_dense, hy_ne⟩

theorem countable_denseSet : denseSet.Countable := by
  let f : denseSet → Σ N : ℕ, Fin N → ℕ := fun x ↦
    let N := Classical.choose (eventually_atTop.mp x.property)
    ⟨N, fun i ↦ x.val.val i.val⟩
  have hfinj : Function.Injective f := fun x y hxy ↦ by
    cases x with
    | mk xv hx =>
      cases y with
      | mk yv hy =>
        cases xv with
        | mk fx =>
          cases yv with
          | mk fy =>
            have hspecx := Classical.choose_spec (eventually_atTop.mp hx)
            have hspecy := Classical.choose_spec (eventually_atTop.mp hy)
            dsimp only [f] at hxy
            generalize Classical.choose (eventually_atTop.mp hx) = Nx at hxy hspecx
            generalize Classical.choose (eventually_atTop.mp hy) = Ny at hxy hspecy
            obtain ⟨rfl, hfun⟩ := Sigma.mk.inj_iff.mp hxy
            have hfun' : (fun i : Fin Nx ↦ fx i.val) = (fun i : Fin Nx ↦ fy i.val) := eq_of_heq hfun
            apply Subtype.ext
            change IndepBaire.mk fx = IndepBaire.mk fy
            congr 1
            funext k
            by_cases hk : k < Nx
            · exact congrFun hfun' ⟨k, hk⟩
            · have hge : Nx ≤ k := not_lt.mp hk
              exact (hspecx k hge).trans (hspecy k hge).symm
  exact Set.countable_coe_iff.mp (Function.Injective.countable hfinj)

theorem separableSpace : SeparableSpace IndepBaire :=
  ⟨⟨denseSet \ {zeroPt}, countable_denseSet.mono sdiff_subset, dense_denseSet_diff_zero⟩⟩

theorem ccc : ∀ S : Set (Set IndepBaire),
    (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable := by
  intro S hSo hSdisj
  have hpick : ∀ s : S, ∃ d : (denseSet \ {zeroPt} : Set IndepBaire), d.val ∈ s.val := fun s ↦ by
    obtain ⟨x, hxs, hxd⟩ := dense_denseSet_diff_zero.inter_open_nonempty s.val
      (hSo s.val s.property).1 (hSo s.val s.property).2
    exact ⟨⟨x, hxd⟩, hxs⟩
  choose g hg using hpick
  have hginj : Function.Injective g := fun s₁ s₂ heq ↦ by
    apply Subtype.ext
    by_contra hne
    exact Set.disjoint_left.mp (hSdisj s₁.property s₂.property hne) (hg s₁) (heq ▸ hg s₂)
  have _ : Countable (denseSet \ {zeroPt} : Set IndepBaire) :=
    Set.countable_coe_iff.mpr (countable_denseSet.mono sdiff_subset)
  exact Set.countable_coe_iff.mp hginj.countable

/-- Any open neighborhood of `zeroPt` contains `block N ∩ ⋂ S ∈ 𝒮, refSet S` for some `N, 𝒮`. -/
private theorem exists_block_finset_of_isOpen {U : Set IndepBaire} (hUo : IsOpen U)
    (h0 : zeroPt ∈ U) :
    ∃ (N : ℕ) (𝒮 : Finset (Set ℝ)),
      ∀ p : IndependentFamilySpace ℝ,
        (∀ S ∈ 𝒮, p ∈ IndependentFamilySpace.basicSet S) →
        (blockChart N p).val ∈ U := by
  classical
  have hbasic : ∀ {W : Set IndepBaire}, IsOpen W → zeroPt ∈ W →
      ∃ (V : Set IndepBaire) (𝒮 : Finset (Set ℝ)),
        @IsOpen IndepBaire baireTop V ∧ zeroPt ∈ V ∧
        (V ∩ ⋂ S ∈ 𝒮, refSet S) ⊆ W := by
    intro W hWo h0W
    change GenerateOpen _ W at hWo
    induction hWo with
    | basic W hW =>
      rcases hW with hV | ⟨S, rfl⟩
      · exact ⟨W, ∅, hV, h0W, fun y hy ↦ hy.1⟩
      · exact ⟨univ, {S}, @isOpen_univ _ baireTop, mem_univ _, fun y hy ↦ by
          simpa only [Finset.mem_singleton, iInter_iInter_eq_left] using hy.2⟩
    | univ => exact ⟨univ, ∅, @isOpen_univ _ baireTop, mem_univ _, fun _ _ ↦ mem_univ _⟩
    | inter A B _ _ ihA ihB =>
      obtain ⟨V₁, 𝒮₁, hV₁, h0₁, hsub₁⟩ := ihA h0W.1
      obtain ⟨V₂, 𝒮₂, hV₂, h0₂, hsub₂⟩ := ihB h0W.2
      refine ⟨V₁ ∩ V₂, 𝒮₁ ∪ 𝒮₂, @IsOpen.inter _ baireTop _ _ hV₁ hV₂, ⟨h0₁, h0₂⟩,
        fun y hy ↦ ⟨hsub₁ ⟨hy.1.1, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_left _ hS)⟩,
        hsub₂ ⟨hy.1.2, mem_iInter₂.mpr fun S hS ↦
          mem_iInter₂.mp hy.2 S (Finset.mem_union_right _ hS)⟩⟩⟩
    | sUnion K _ ih =>
      obtain ⟨A, hAK, h0A⟩ := h0W
      obtain ⟨V, 𝒮, hV, h0V, hsub⟩ := ih A hAK h0A
      exact ⟨V, 𝒮, hV, h0V, hsub.trans (subset_sUnion_of_mem hAK)⟩
  obtain ⟨V, 𝒮, hVo, h0V, hsub⟩ := hbasic hUo h0
  obtain ⟨W, hWo, rfl⟩ := hVo
  have hmem_nhds : W ∈ 𝓝 zeroPt.val := hWo.mem_nhds h0V
  rw [nhds_pi, Filter.mem_pi] at hmem_nhds
  obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem_nhds
  obtain ⟨M, hM⟩ := hIfin.bddAbove
  refine ⟨M + 1, 𝒮, fun p hp ↦ ?_⟩
  apply hsub
  refine ⟨?_, mem_iInter₂.mpr fun S hS ↦ Or.inr (mem_iUnion.mpr ⟨M + 1, p, hp S hS, rfl⟩)⟩
  apply ht_sub
  intro i hi
  have hiM : i < M + 1 := Nat.lt_succ_of_le (hM hi)
  have h0i : (blockChart (M + 1) p).val.val i = 0 := (blockChart (M + 1) p).property.1 i hiM
  rw [h0i]
  exact mem_of_mem_nhds (ht_mem i)

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum IndepBaire := by
  rintro ⟨B, hB, hBc⟩
  have h1 (b : Set IndepBaire) : ∃ (N : ℕ) (𝒮 : Finset (Set ℝ)),
      b ∈ B → zeroPt ∈ b → ∀ p : IndependentFamilySpace ℝ,
        (∀ S ∈ 𝒮, p ∈ IndependentFamilySpace.basicSet S) → (blockChart N p).val ∈ b := by
    by_cases hb : b ∈ B ∧ zeroPt ∈ b
    · obtain ⟨N, 𝒮, h𝒮⟩ := exists_block_finset_of_isOpen (hB.isOpen hb.1) hb.2
      exact ⟨N, 𝒮, fun _ _ ↦ h𝒮⟩
    · exact ⟨0, ∅, fun hbB h0 ↦ (hb ⟨hbB, h0⟩).elim⟩
  choose N 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set ℝ)) ⊆ ⋃ b : B, (𝒮 b : Set (Set ℝ)) := by
    intro T _
    have h0T : zeroPt ∈ refSet T :=
      denseSet_subset_refSet T (eventually_atTop.mpr ⟨0, fun _ _ ↦ rfl⟩)
    obtain ⟨b, hbB, h0b, hbT⟩ := hB.exists_subset_of_mem_open h0T (isOpen_refSet T)
    refine mem_iUnion.2 ⟨⟨b, hbB⟩, ?_⟩
    by_contra hT
    obtain ⟨p, hp, hpT⟩ := IndependentFamilySpace.exists_mem_basicSet_notMem (𝒮 b) (T := T)
      (by simpa only [SetLike.mem_coe] using hT)
    have hmem : (blockChart (N b) p).val ∈ refSet T := hbT (h𝒮 b hbB h0b p hp)
    rcases hmem with hnotb | hmem_b
    · exact hnotb (mem_iUnion.mpr ⟨N b, (blockChart (N b) p).property⟩)
    · obtain ⟨m, q, hqT, heq⟩ := mem_iUnion.mp hmem_b
      change (blockChart m q).val = (blockChart (N b) p).val at heq
      have hmn : m = N b := by
        by_contra hne
        exact Set.disjoint_left.mp (block_disjoint hne) (blockChart m q).property
          (heq ▸ (blockChart (N b) p).property)
      subst hmn
      have hqp : q = p := (blockChart (N b)).injective (Subtype.ext heq)
      exact hpT (hqp ▸ hqT)
  have hle : #(Set ℝ) ≤ 𝔠 :=
    calc
      #(Set ℝ) = #(univ : Set (Set ℝ)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (𝒮 b : Set (Set ℝ))) := Cardinal.mk_le_mk_of_subset hcover
      _ ≤ #B * ⨆ b : B, #(𝒮 b : Set (Set ℝ)) := Cardinal.mk_iUnion_le _
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBc
          (ciSup_le' fun b ↦ (Finset.finite_toSet (𝒮 b)).lt_aleph0.le)
      _ = 𝔠 := Cardinal.continuum_mul_aleph0
  have hgt : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
    exact Cardinal.cantor 𝔠
  exact not_lt_of_ge hle hgt

/-- `zeroPt` does not have a countable neighborhood basis. -/
private theorem not_isCountablyGenerated_nhds_zero : ¬ (𝓝 zeroPt).IsCountablyGenerated := by
  intro hcg
  obtain ⟨U, hUbase⟩ := Filter.exists_antitone_basis (𝓝 zeroPt)
  have h1 (k : ℕ) : ∃ (N : ℕ) (𝒮 : Finset (Set ℝ)),
      ∀ p : IndependentFamilySpace ℝ,
        (∀ S ∈ 𝒮, p ∈ IndependentFamilySpace.basicSet S) → (blockChart N p).val ∈ U k := by
    obtain ⟨V, hVsub, hVo, h0V⟩ := mem_nhds_iff.mp (hUbase.mem k)
    obtain ⟨N, 𝒮, h𝒮⟩ := exists_block_finset_of_isOpen hVo h0V
    exact ⟨N, 𝒮, fun p hp ↦ hVsub (h𝒮 p hp)⟩
  choose N 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set ℝ)) ⊆ ⋃ k : ℕ, (𝒮 k : Set (Set ℝ)) := by
    intro T _
    have h0T : zeroPt ∈ refSet T :=
      denseSet_subset_refSet T (eventually_atTop.mpr ⟨0, fun _ _ ↦ rfl⟩)
    obtain ⟨k, _, hkT⟩ := hUbase.toHasBasis.mem_iff.mp ((isOpen_refSet T).mem_nhds h0T)
    refine mem_iUnion.mpr ⟨k, ?_⟩
    by_contra hT
    obtain ⟨p, hp, hpT⟩ := IndependentFamilySpace.exists_mem_basicSet_notMem (𝒮 k) (T := T)
      (by simpa only [SetLike.mem_coe] using hT)
    have hmem : (blockChart (N k) p).val ∈ refSet T := hkT (h𝒮 k p hp)
    rcases hmem with hnotb | hmem_b
    · exact hnotb (mem_iUnion.mpr ⟨N k, (blockChart (N k) p).property⟩)
    · obtain ⟨m, q, hqT, heq⟩ := mem_iUnion.mp hmem_b
      change (blockChart m q).val = (blockChart (N k) p).val at heq
      have hmn : m = N k := by
        by_contra hne
        exact Set.disjoint_left.mp (block_disjoint hne) (blockChart m q).property
          (heq ▸ (blockChart (N k) p).property)
      subst hmn
      have hqp : q = p := (blockChart (N k)).injective (Subtype.ext heq)
      exact hpT (hqp ▸ hqT)
  have hcountable : (univ : Set (Set ℝ)).Countable :=
    (Set.countable_iUnion fun k ↦ (𝒮 k).countable_toSet).mono hcover
  have hle : #(Set ℝ) ≤ ℵ₀ := by
    rw [← Cardinal.mk_univ (α := Set ℝ)]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcountable
  have hgt : ℵ₀ < #(Set ℝ) :=
    lt_trans Cardinal.aleph0_lt_continuum
      (by rw [Cardinal.mk_set, Cardinal.mk_real]; exact Cardinal.cantor 𝔠)
  exact not_lt_of_ge hle hgt

/-- Every point of `denseSet \ {zeroPt}` has a Baire open neighborhood disjoint from `⋃ n, block n`,
so its neighborhood filter is countably generated. -/
private theorem isCountablyGenerated_nhds_of_mem_denseSet {d : IndepBaire}
    (hd : d ∈ denseSet \ {zeroPt}) : (𝓝 d).IsCountablyGenerated := by
  have hne : d ≠ zeroPt := hd.2
  have hexk : ∃ k₀ : ℕ, d.val k₀ ≠ 0 := by
    by_contra hall
    push Not at hall
    apply hne
    cases d with
    | mk f => congr 1; funext k; exact hall k
  obtain ⟨k₀, hk₀⟩ := hexk
  obtain ⟨N, hN⟩ := eventually_atTop.mp hd.1
  let M : ℕ := max N (k₀ + 1)
  have hdM : d.val M = 0 := hN M (le_max_left N (k₀ + 1))
  let W : Set IndepBaire := {x | x.val k₀ = d.val k₀ ∧ x.val M = 0}
  have hW_baire : @IsOpen IndepBaire baireTop W := by
    refine ⟨{f : ℕ → ℕ | f k₀ = d.val k₀ ∧ f M = 0}, ?_, rfl⟩
    have h1 : IsOpen ((fun f : ℕ → ℕ ↦ f k₀) ⁻¹' ({d.val k₀} : Set ℕ)) :=
      (isOpen_discrete _).preimage (continuous_apply k₀)
    have h2 : IsOpen ((fun f : ℕ → ℕ ↦ f M) ⁻¹' ({0} : Set ℕ)) :=
      (isOpen_discrete _).preimage (continuous_apply M)
    exact h1.inter h2
  have hW_open : IsOpen W := le_baireTop W hW_baire
  have hdW : d ∈ W := ⟨rfl, hdM⟩
  have hW_disj : ∀ n : ℕ, Disjoint W (block n) := fun n ↦ by
    rw [Set.disjoint_left]
    intro x hxW hxb
    by_cases hkn : k₀ < n
    · exact hk₀ (hxW.1.symm.trans (hxb.1 k₀ hkn))
    · have hMn : n ≤ M := le_trans (not_lt.mp hkn) (le_trans (Nat.le_succ k₀) (le_max_right N _))
      have h0M : x.val M = 0 := hxW.2
      rcases hxb.2 M hMn with h1 | h2 <;> omega
  have hW_sub_ref : ∀ S : Set ℝ, W ⊆ refSet S := fun S x hxW ↦
    Or.inl fun hmem ↦ by
      obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
      exact Set.disjoint_left.mp (hW_disj n) hxW hn
  have hbasis : (𝓝 d).HasBasis (fun _ : ℕ ↦ True)
      (fun n : ℕ ↦ W ∩ {x : IndepBaire | ∀ k < n, x.val k = d.val k}) := by
    refine ⟨fun U ↦ ⟨fun hU ↦ ?_, fun ⟨n, _, hn⟩ ↦ ?_⟩⟩
    · obtain ⟨A, hAU, hAo, hdA⟩ := mem_nhds_iff.mp hU
      have hbasic : ∀ {Z : Set IndepBaire}, IsOpen Z → d ∈ Z →
          ∃ V : Set IndepBaire, @IsOpen IndepBaire baireTop V ∧ d ∈ V ∧ W ∩ V ⊆ Z := by
        intro Z hZo hdZ
        change GenerateOpen _ Z at hZo
        induction hZo with
        | basic Z hZ =>
          rcases hZ with hV | ⟨S, rfl⟩
          · exact ⟨Z, hV, hdZ, fun _ hy ↦ hy.2⟩
          · exact ⟨univ, @isOpen_univ _ baireTop, mem_univ d, fun _ hy ↦ hW_sub_ref S hy.1⟩
        | univ => exact ⟨univ, @isOpen_univ _ baireTop, mem_univ d, fun _ _ ↦ mem_univ _⟩
        | inter A B _ _ ihA ihB =>
          obtain ⟨V₁, hV₁, hd₁, hsub₁⟩ := ihA hdZ.1
          obtain ⟨V₂, hV₂, hd₂, hsub₂⟩ := ihB hdZ.2
          exact ⟨V₁ ∩ V₂, @IsOpen.inter _ baireTop _ _ hV₁ hV₂, ⟨hd₁, hd₂⟩,
            fun y hy ↦ ⟨hsub₁ ⟨hy.1, hy.2.1⟩, hsub₂ ⟨hy.1, hy.2.2⟩⟩⟩
        | sUnion K _ ih =>
          obtain ⟨B, hBK, hdB⟩ := hdZ
          obtain ⟨V, hV, hdV, hsub⟩ := ih B hBK hdB
          exact ⟨V, hV, hdV, hsub.trans (subset_sUnion_of_mem hBK)⟩
      obtain ⟨V, hVo, hdV, hWV⟩ := hbasic hAo hdA
      obtain ⟨B, hBo, rfl⟩ := hVo
      have hmem := hBo.mem_nhds hdV
      rw [nhds_pi, Filter.mem_pi] at hmem
      obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem
      obtain ⟨n, hn⟩ := hIfin.bddAbove
      refine ⟨n + 1, trivial, fun x hx ↦ hAU (hWV ⟨hx.1, ht_sub fun i hi ↦ ?_⟩)⟩
      have hi' : i < n + 1 := Nat.lt_succ_of_le (hn hi)
      rw [hx.2 i hi']
      exact mem_of_mem_nhds (ht_mem i)
    · refine Filter.mem_of_superset ?_ hn
      have hcyl : @IsOpen IndepBaire baireTop {x : IndepBaire | ∀ k < n, x.val k = d.val k} := by
        refine ⟨{f : ℕ → ℕ | ∀ k < n, f k = d.val k}, ?_, rfl⟩
        have heq : {f : ℕ → ℕ | ∀ k < n, f k = d.val k} =
            ⋂ k ∈ Finset.range n, (fun f : ℕ → ℕ ↦ f k) ⁻¹' {d.val k} := by
          ext f
          simp only [mem_ofPred_eq, Finset.mem_range, mem_iInter, mem_preimage, mem_singleton_iff]
        rw [heq]
        exact isOpen_biInter_finset fun k _ ↦
          (isOpen_discrete ({d.val k} : Set ℕ)).preimage (continuous_apply k)
      exact (hW_open.inter (le_baireTop _ hcyl)).mem_nhds ⟨hdW, fun _ _ ↦ rfl⟩
  exact hbasis.isCountablyGenerated

theorem not_cdh : ¬ CountableDenseHomogeneousSpace IndepBaire := by
  intro hcdh
  obtain ⟨h, hh⟩ := hcdh.out denseSet (denseSet \ {zeroPt})
    countable_denseSet (dense_denseSet_diff_zero.mono sdiff_subset)
    (countable_denseSet.mono sdiff_subset) dense_denseSet_diff_zero
  have h0mem : zeroPt ∈ denseSet := eventually_atTop.mpr ⟨0, fun _ _ ↦ rfl⟩
  have hh0 : h zeroPt ∈ denseSet \ {zeroPt} := hh ▸ mem_image_of_mem h h0mem
  have _ : (𝓝 (h zeroPt)).IsCountablyGenerated := isCountablyGenerated_nhds_of_mem_denseSet hh0
  have hmap : Filter.map h.symm (𝓝 (h zeroPt)) = 𝓝 zeroPt := by simp only [Homeomorph.map_nhds_eq,
      Homeomorph.symm_apply_apply]
  have hcg0 : (𝓝 zeroPt).IsCountablyGenerated := hmap ▸ inferInstance
  exact not_isCountablyGenerated_nhds_zero hcg0

end IndepBaire

/-! ### Part 3: `DenseGroupTwoPowC` (`TBE-OP-10417`, `10945`) -/

/-- Indicator function `S ↦ 1` iff `F.filter (· ∈ S) ∈ g` in `Set ℝ → ZMod 2`. -/
noncomputable def traceIndicator (p : IndependentFamilySpace ℝ) : Set ℝ → ZMod 2 := by
  classical
  exact fun S ↦ if p.support.filter (· ∈ S) ∈ p.traces then 1 else 0

/-- The dense additive subgroup `range traceIndicator ⊆ (Set ℝ → ZMod 2)` of cardinality `𝔠`. -/
noncomputable def denseAddSubgroup : AddSubgroup (Set ℝ → ZMod 2) where
  carrier := range traceIndicator
  zero_mem' := ⟨⟨∅, ∅⟩, by
    classical
    funext S
    simp only [traceIndicator, Finset.filter_empty, Finset.notMem_empty, ↓reduceIte, Pi.zero_apply]⟩
  add_mem' := by
    classical
    rintro _ _ ⟨p₁, rfl⟩ ⟨p₂, rfl⟩
    let F : Finset ℝ := p₁.support ∪ p₂.support
    let g : Finset (Finset ℝ) := F.powerset.filter fun A ↦
      (A.filter (· ∈ p₁.support) ∈ p₁.traces) ≠ (A.filter (· ∈ p₂.support) ∈ p₂.traces)
    refine ⟨⟨F, g⟩, funext fun S ↦ ?_⟩
    simp only [traceIndicator, Pi.add_apply]
    have hpow : F.filter (· ∈ S) ∈ F.powerset := Finset.mem_powerset.mpr (Finset.filter_subset _ _)
    have hf1 : (F.filter (· ∈ S)).filter (· ∈ p₁.support) = p₁.support.filter (· ∈ S) := by
      ext x
      simp only [Finset.mem_filter, F, Finset.mem_union]
      tauto
    have hf2 : (F.filter (· ∈ S)).filter (· ∈ p₂.support) = p₂.support.filter (· ∈ S) := by
      ext x
      simp only [Finset.mem_filter, F, Finset.mem_union]
      tauto
    have hiff : F.filter (· ∈ S) ∈ g ↔
        ((p₁.support.filter (· ∈ S) ∈ p₁.traces) ≠ (p₂.support.filter (· ∈ S) ∈ p₂.traces)) := by
      simp only [ne_eq, eq_iff_iff, Finset.mem_filter, hpow, hf1, hf2, true_and, g]
    have h11 : (1 : ZMod 2) + 1 = 0 := by decide
    by_cases h1 : p₁.support.filter (· ∈ S) ∈ p₁.traces <;>
      by_cases h2 : p₂.support.filter (· ∈ S) ∈ p₂.traces <;>
      simp [hiff, h1, h2, h11]
  neg_mem' := by
    rintro _ ⟨p, rfl⟩
    refine ⟨p, funext fun S ↦ ?_⟩
    have hneg : ∀ a : ZMod 2, -a = a := by decide
    exact (hneg (traceIndicator p S)).symm

/-- The topological group `DenseGroupTwoPowC := denseAddSubgroup`. -/
abbrev DenseGroupTwoPowC : Type := denseAddSubgroup

namespace DenseGroupTwoPowC

/-- Discrete topology on `ZMod 2`. -/
local instance instTopologicalSpaceZMod2 : TopologicalSpace (ZMod 2) := ⊥

/-- Discrete topology instance for `ZMod 2`. -/
local instance instDiscreteTopologyZMod2 : DiscreteTopology (ZMod 2) := ⟨rfl⟩

/-- Subspace topology on `DenseGroupTwoPowC ⊆ (Set ℝ → ZMod 2)`. -/
noncomputable instance instTopologicalSpace : TopologicalSpace DenseGroupTwoPowC :=
  inferInstanceAs (TopologicalSpace {f : Set ℝ → ZMod 2 // f ∈ denseAddSubgroup})

theorem admitsGroup : AdmitsTopologicalGroupStructure DenseGroupTwoPowC := by
  have _ : IsTopologicalAddGroup (ZMod 2) := ⟨⟩
  have _ : IsTopologicalAddGroup (Set ℝ → ZMod 2) := inferInstance
  have _ : IsTopologicalAddGroup DenseGroupTwoPowC := inferInstance
  let instGrp : Group DenseGroupTwoPowC :=
    { mul := (· + ·)
      mul_assoc := add_assoc
      one := 0
      one_mul := zero_add
      mul_one := add_zero
      inv := (- ·)
      inv_mul_cancel := neg_add_cancel }
  have htg : @IsTopologicalGroup DenseGroupTwoPowC _ instGrp :=
    @IsTopologicalGroup.mk DenseGroupTwoPowC _ instGrp ⟨continuous_add⟩ ⟨continuous_neg⟩
  exact ⟨⟨instGrp, htg⟩⟩

theorem homogeneousSpace : HomogeneousSpace DenseGroupTwoPowC := by
  have _ : IsTopologicalAddGroup (ZMod 2) := ⟨⟩
  have _ : IsTopologicalAddGroup (Set ℝ → ZMod 2) := inferInstance
  have _ : IsTopologicalAddGroup DenseGroupTwoPowC := inferInstance
  refine ⟨fun x y ↦ ?_⟩
  exact ⟨Homeomorph.addRight (y - x), by simp only [Homeomorph.coe_addRight, add_sub_cancel]⟩

theorem mk_eq_continuum : #DenseGroupTwoPowC = 𝔠 := by
  apply le_antisymm
  · have hle : #DenseGroupTwoPowC ≤ #(IndependentFamilySpace ℝ) :=
      Cardinal.mk_range_le (f := traceIndicator)
    exact hle.trans (by rw [IndependentFamilySpace.mk_eq ℝ, Cardinal.mk_real])
  · let emb : ℝ → DenseGroupTwoPowC := fun r ↦
      ⟨traceIndicator ⟨{r}, {{r}}⟩, ⟨⟨{r}, {{r}}⟩, rfl⟩⟩
    have hinj : Function.Injective emb := fun r₁ r₂ heq ↦ by
      classical
      have hval := congrArg (fun f : DenseGroupTwoPowC ↦ f.val {r₁}) heq
      by_contra hne
      have h1 : traceIndicator ⟨{r₁}, {{r₁}}⟩ {r₁} = 1 := by
        simp only [traceIndicator, mem_singleton_iff, Finset.mem_singleton, Finset.filter_eq_self,
            imp_self, implies_true, ↓reduceIte]
      have h2 : traceIndicator ⟨{r₂}, {{r₂}}⟩ {r₁} = 0 := by
        simp only [traceIndicator, mem_singleton_iff, Finset.mem_singleton, Finset.filter_eq_self,
            forall_eq, Ne.symm hne, ↓reduceIte]
      change traceIndicator ⟨{r₁}, {{r₁}}⟩ {r₁} = traceIndicator ⟨{r₂}, {{r₂}}⟩ {r₁} at hval
      rw [h1, h2] at hval
      exact absurd hval (by decide)
    exact Cardinal.mk_real ▸ Cardinal.mk_le_of_injective hinj

/-- Density of `denseAddSubgroup`: for any finite set `𝒮 : Finset (Set ℝ)` and `T ∉ 𝒮`,
there exists `h ∈ DenseGroupTwoPowC` vanishing on `𝒮` with `h T = 1`. -/
private theorem exists_mem_vanish_and_one (𝒮 : Finset (Set ℝ)) {T : Set ℝ} (hT : T ∉ 𝒮) :
    ∃ h : DenseGroupTwoPowC, (∀ S ∈ 𝒮, h.val S = 0) ∧ h.val T = 1 := by
  classical
  have hsep (S : Set ℝ) (hS : S ∈ 𝒮) : ∃ x : ℝ, ¬ (x ∈ T ↔ x ∈ S) := by
    by_contra hall
    push Not at hall
    exact hT ((Set.ext hall : T = S) ▸ hS)
  choose x hx using hsep
  let F : Finset ℝ := 𝒮.attach.image fun S ↦ x S.val S.property
  let A_T : Finset ℝ := F.filter (· ∈ T)
  let p : IndependentFamilySpace ℝ := ⟨F, {A_T}⟩
  refine ⟨⟨traceIndicator p, ⟨p, rfl⟩⟩, fun S hS ↦ ?_, ?_⟩
  · have hneq : F.filter (· ∈ S) ≠ A_T := by
      intro heq
      have hmemF : x S hS ∈ F := Finset.mem_image.mpr ⟨⟨S, hS⟩, Finset.mem_attach _ _, rfl⟩
      have hiff : x S hS ∈ F.filter (· ∈ S) ↔ x S hS ∈ A_T := by rw [heq]
      simp only [A_T, Finset.mem_filter, hmemF, true_and] at hiff
      exact hx S hS hiff.symm
    simp only [traceIndicator, Finset.mem_singleton, hneq, ↓reduceIte, p]
  · simp only [traceIndicator, Finset.mem_singleton, ↓reduceIte, A_T, p]

theorem not_weightAtMostContinuum : ¬ WeightAtMostContinuum DenseGroupTwoPowC := by
  classical
  rintro ⟨B, hB, hBc⟩
  have h1 (b : Set DenseGroupTwoPowC) : ∃ 𝒮 : Finset (Set ℝ),
      b ∈ B → (0 : DenseGroupTwoPowC) ∈ b →
        ∀ h : DenseGroupTwoPowC, (∀ S ∈ 𝒮, h.val S = 0) → h ∈ b := by
    by_cases hb : b ∈ B ∧ (0 : DenseGroupTwoPowC) ∈ b
    · obtain ⟨V, hVo, hVeq⟩ := isOpen_induced_iff.mp (hB.isOpen hb.1)
      have h0V : (0 : Set ℝ → ZMod 2) ∈ V := by
        rw [← hVeq] at hb
        exact hb.2
      have hmem := hVo.mem_nhds h0V
      rw [nhds_pi, Filter.mem_pi] at hmem
      obtain ⟨I, hIfin, t, ht_mem, ht_sub⟩ := hmem
      refine ⟨hIfin.toFinset, fun _ _ h hh ↦ ?_⟩
      rw [← hVeq]
      apply ht_sub
      intro S hSI
      have h0S : h.val S = 0 := hh S (hIfin.mem_toFinset.mpr hSI)
      rw [h0S]
      exact mem_of_mem_nhds (ht_mem S)
    · exact ⟨∅, fun hbB h0 ↦ (hb ⟨hbB, h0⟩).elim⟩
  choose 𝒮 h𝒮 using h1
  have hcover : (univ : Set (Set ℝ)) ⊆ ⋃ b : B, (𝒮 b : Set (Set ℝ)) := by
    intro T _
    let U_T : Set DenseGroupTwoPowC := {h | h.val T = 0}
    have hUT_open : IsOpen U_T := by
      change IsOpen (((fun p : Set ℝ → ZMod 2 ↦ p T) ∘ Subtype.val) ⁻¹' ({0} : Set (ZMod 2)))
      exact (isOpen_discrete ({0} : Set (ZMod 2))).preimage
        ((continuous_apply T).comp continuous_subtypeVal)
    have h0UT : (0 : DenseGroupTwoPowC) ∈ U_T := rfl
    obtain ⟨b, hbB, h0b, hbUT⟩ := hB.exists_subset_of_mem_open h0UT hUT_open
    refine mem_iUnion.mpr ⟨⟨b, hbB⟩, ?_⟩
    by_contra hT
    obtain ⟨h, hhS, hhT⟩ := exists_mem_vanish_and_one (𝒮 b) (T := T) (by simpa using hT)
    have h0 : h.val T = 0 := hbUT (h𝒮 b hbB h0b h hhS)
    rw [h0] at hhT
    exact absurd hhT (by decide)
  have hle : #(Set ℝ) ≤ 𝔠 :=
    calc
      #(Set ℝ) = #(univ : Set (Set ℝ)) := Cardinal.mk_univ.symm
      _ ≤ #(⋃ b : B, (𝒮 b : Set (Set ℝ))) := Cardinal.mk_le_mk_of_subset hcover
      _ ≤ #B * ⨆ b : B, #(𝒮 b : Set (Set ℝ)) := Cardinal.mk_iUnion_le _
      _ ≤ 𝔠 * ℵ₀ := mul_le_mul' hBc
          (ciSup_le' fun b ↦ (Finset.finite_toSet (𝒮 b)).lt_aleph0.le)
      _ = 𝔠 := Cardinal.continuum_mul_aleph0
  have hgt : 𝔠 < #(Set ℝ) := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
    exact Cardinal.cantor 𝔠
  exact not_lt_of_ge hle hgt

end DenseGroupTwoPowC

/-! ### Part 4: Resolution of all 6 `Curated100` open problems -/

/-- `TBE-OP-7312`: `GapLots` is a countably compact LOTS that is not locally compact. -/
theorem op7312 : Curated100Frontier7312 :=
  ⟨GapLots, inferInstance, GapLots.countablyCompactSpace, ⟨inferInstance, inferInstance⟩,
    GapLots.not_locallyCompactSpace⟩

/-- `TBE-OP-10034`: `IndepBaire` is separable, submetrizable, and has weight `> 𝔠`. -/
theorem op10034 : Curated100Frontier10034 :=
  ⟨IndepBaire, inferInstance, IndepBaire.separableSpace, IndepBaire.submetrizableSpace,
    IndepBaire.not_weightAtMostContinuum⟩

/-- `TBE-OP-10249`: `IndepBaire` is submetrizable, not CDH, and has weight `> 𝔠`. -/
theorem op10249 : Curated100Frontier10249 :=
  ⟨IndepBaire, inferInstance, IndepBaire.submetrizableSpace, IndepBaire.not_cdh,
    IndepBaire.not_weightAtMostContinuum⟩

/-- `TBE-OP-10417`: `DenseGroupTwoPowC` is a topological group of size `𝔠` and weight `> 𝔠`. -/
theorem op10417 : Curated100Frontier10417 :=
  ⟨DenseGroupTwoPowC, inferInstance, DenseGroupTwoPowC.admitsGroup,
    DenseGroupTwoPowC.mk_eq_continuum, DenseGroupTwoPowC.not_weightAtMostContinuum⟩

/-- `TBE-OP-10432`: `IndepBaire` is CCC, submetrizable, and has weight `> 𝔠`. -/
theorem op10432 : Curated100Frontier10432 :=
  ⟨IndepBaire, inferInstance, IndepBaire.ccc, IndepBaire.submetrizableSpace,
    IndepBaire.not_weightAtMostContinuum⟩

/-- `TBE-OP-10945`: `DenseGroupTwoPowC` is homogeneous of size `𝔠` and weight `> 𝔠`. -/
theorem op10945 : Curated100Frontier10945 :=
  ⟨DenseGroupTwoPowC, inferInstance, DenseGroupTwoPowC.mk_eq_continuum,
    DenseGroupTwoPowC.homogeneousSpace, DenseGroupTwoPowC.not_weightAtMostContinuum⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesCCLotsIndep

end
end _Consolidated_002

-- Source: AgyProfilesCountableCH.lean
section _Consolidated_003

/-!
# Countable-space ZFC theorems and CH consistency refutations for `Curated100` (`|X| < 𝔠`)

Proves five self-contained ZFC theorems about countable topological spaces and applies them under
the Continuum Hypothesis (`𝔠 = ℵ₁`, where `#X < 𝔠 ↔ Countable X`) to obtain 22 `consistent_not`
half-award refutations (`+170` points total):

1. **Countable sequentially discrete spaces**: every countable compact subset of a sequentially
   discrete space is finite (recursive diagonalization against convergence), whence every countable
   sequentially discrete space is `AnticompactSpace`, `KCSpace`, `KCSquare`, `CoherentSpace`, and
   `WellFilteredSpace` (`TBE-OP-7432, 7444, 7449, 7589, 7826`).
2. **Countable `T₁` spaces are metacompact**: enumerating `X` and deleting finite initial segments
   yields a point-finite open refinement of any open cover (`TBE-OP-9788, 10518`).
3. **Sierpiński's partition theorem on `[0, 1]`**: no nontrivial continuum `[0, 1]` can be
   partitioned into `≥ 2` countably many pairwise disjoint closed sets (proved via
   `connectedComponentIn` and the Baire Category Theorem), whence every countable `T₁` space is
   `TotallyPathDisconnectedSpace` (`TBE-OP-8907`).
4. **Countable regular spaces**: direct ZFC proofs that every countable `RegularSpace` is
   `NormalSpace`, `CompletelyNormalSpace`, `ParacompactSpace`, `HereditarilyParacompactSpace`,
   `FullyT4Space`, `CountablyParacompactSpace`, `MetacompactSpace`, and
   `CountablyMetacompactSpace` (`TBE-OP-8688, 8698, 8699, 8962, 9047, 9315, 9362, 9510, 9600,
   9669, 10830, 10953, 11102`).
5. **Countable compact Hausdorff spaces are scattered**: Baire Category on `closure s` shows no
   nonempty preperfect subset exists (`TBE-OP-11101`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesCountableCH

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-- Under CH (`𝔠 = ℵ₁`), `#X < 𝔠` implies `Countable X`. -/
theorem countable_of_mk_lt_continuum_of_ch {X : Type} (hCH : Cardinal.continuum.{0} = ℵ₁)
    (hcard : #X < 𝔠) : Countable X := by
  rw [hCH, ← Cardinal.succ_aleph0] at hcard
  exact Cardinal.mk_le_aleph0_iff.mp (Order.le_of_lt_succ hcard)

/-! ### Part 1: Countable sequentially discrete spaces -/

/-- Every sequentially discrete space is `T₁`. -/
theorem t1Space_of_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] : T1Space X := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro y hy
  by_contra hnot
  have htend : Tendsto (fun _ : ℕ ↦ x) atTop (𝓝 y) := by
    rw [tendsto_nhds]
    intro U hUo hyU
    refine Eventually.of_forall fun _ ↦ ?_
    by_contra hxU
    exact hnot (Filter.mem_of_superset (hUo.mem_nhds hyU) fun z hz hzx ↦ hxU (hzx ▸ hz))
  obtain ⟨_, hn⟩ := (SequentiallyDiscreteSpace.eventually_eq_of_tendsto _ y htend).exists
  exact hy hn.symm

/-- Every countable compact subset of a sequentially discrete space is finite. -/
theorem finite_of_isCompact_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [SequentiallyDiscreteSpace X] {K : Set X} (hKc : IsCompact K) (hKcnt : K.Countable) :
    K.Finite := by
  by_contra hKinf
  have hKinf' : K.Infinite := hKinf
  have hne : K.Nonempty := hKinf'.nonempty
  obtain ⟨enum, henum⟩ := hKcnt.exists_eq_range hne
  -- Given any infinite subset `A ⊆ K` and any point `x : X`, there is an open `U ∋ x`
  -- such that `A \ U` is still infinite.
  have hstep : ∀ (x : X) (A : Set X), A.Infinite → A ⊆ K →
      ∃ U : Set X, IsOpen U ∧ x ∈ U ∧ (A \ U).Infinite := fun x A hAinf _ ↦ by
    have _ : Infinite A := Set.infinite_coe_iff.mpr hAinf
    let e : ℕ ↪ A := Infinite.natEmbedding A
    let u : ℕ → X := fun n ↦ (e n).val
    have hu_inj : Function.Injective u := Subtype.val_injective.comp e.injective
    have hnot_tend : ¬ Tendsto u atTop (𝓝 x) := by
      intro htend
      obtain ⟨N, hN⟩ := eventually_atTop.mp
        (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x htend)
      have h01 : u N = u (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
      exact absurd (hu_inj h01) (by omega)
    rw [tendsto_nhds] at hnot_tend
    push Not at hnot_tend
    obtain ⟨U, hUo, hxU, hfreq⟩ := hnot_tend
    refine ⟨U, hUo, hxU, ?_⟩
    have hinf_nat : {n : ℕ | u n ∉ U}.Infinite := by
      have hfreq' : ∃ᶠ n in atTop, u n ∉ U := Filter.not_eventually.mp hfreq
      rw [Set.infinite_iff_exists_gt]
      intro m
      obtain ⟨n, hnm, hnU⟩ := Filter.frequently_atTop.mp hfreq' (m + 1)
      exact ⟨n, hnU, by omega⟩
    have hsub : u '' {n : ℕ | u n ∉ U} ⊆ A \ U := by
      rintro _ ⟨n, hn, rfl⟩
      exact ⟨(e n).property, hn⟩
    exact (hinf_nat.image hu_inj.injOn).mono hsub
  -- Recursively choose open `U n ∋ enum n` so `A (n + 1) := A n \ U n` stays infinite.
  let build : ℕ → Σ' (A : Set X), A.Infinite ∧ A ⊆ K :=
    Nat.rec ⟨K, hKinf', Subset.rfl⟩ fun n st ↦
      let U := Classical.choose (hstep (enum n) st.1 st.2.1 st.2.2)
      let hU := Classical.choose_spec (hstep (enum n) st.1 st.2.1 st.2.2)
      ⟨st.1 \ U, hU.2.2, sdiff_subset.trans st.2.2⟩
  let U : ℕ → Set X := fun n ↦
    Classical.choose (hstep (enum n) (build n).1 (build n).2.1 (build n).2.2)
  have hUo : ∀ n : ℕ, IsOpen (U n) := fun n ↦
    (Classical.choose_spec (hstep (enum n) (build n).1 (build n).2.1 (build n).2.2)).1
  have hUmem : ∀ n : ℕ, enum n ∈ U n := fun n ↦
    (Classical.choose_spec (hstep (enum n) (build n).1 (build n).2.1 (build n).2.2)).2.1
  have hA_anti : ∀ {m n : ℕ}, m ≤ n → (build n).1 ⊆ (build m).1 := by
    intro m n hmn
    induction n with
    | zero =>
      have hm0 : m = 0 := Nat.eq_zero_of_le_zero hmn
      subst hm0
      exact Subset.rfl
    | succ n ih =>
      rcases eq_or_lt_of_le hmn with rfl | hlt
      · exact Subset.rfl
      · exact sdiff_subset.trans (ih (Nat.lt_succ_iff.mp hlt))
  have hA_disj : ∀ {m n : ℕ}, m < n → Disjoint (build n).1 (U m) := by
    intro m n hmn
    rw [Set.disjoint_left]
    intro x hx hxU
    have hx' : x ∈ (build (m + 1)).1 := hA_anti (Nat.succ_le_of_lt hmn) hx
    exact hx'.2 hxU
  have hcov : K ⊆ ⋃ n : ℕ, U n := by
    intro x hx
    rw [henum] at hx
    obtain ⟨n, rfl⟩ := hx
    exact mem_iUnion.mpr ⟨n, hUmem n⟩
  obtain ⟨t, ht⟩ := hKc.elim_finite_subcover U hUo hcov
  obtain ⟨M, hM⟩ := t.bddAbove
  obtain ⟨x, hxA⟩ := (build (M + 1)).2.1.nonempty
  have hxK : x ∈ K := (build (M + 1)).2.2 hxA
  obtain ⟨n, hnt, hxn⟩ := mem_iUnion₂.mp (ht hxK)
  have hlt : n < M + 1 := Nat.lt_succ_of_le (hM hnt)
  exact Set.disjoint_left.mp (hA_disj hlt) hxA hxn

theorem anticompactSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : AnticompactSpace X :=
  ⟨fun s hs ↦ finite_of_isCompact_of_countable_sequentiallyDiscrete hs (Set.to_countable s)⟩

theorem kcSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : KCSpace X := by
  have _ : T1Space X := t1Space_of_sequentiallyDiscrete
  exact ⟨fun s hs ↦ (finite_of_isCompact_of_countable_sequentiallyDiscrete hs
    (Set.to_countable s)).isClosed⟩

theorem kcSquare_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : KCSquare X := by
  have _ : SequentiallyDiscreteSpace (X × X) := ⟨fun u p hu ↦ by
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.fst ∘ u) p.1
      (continuous_fst.continuousAt.tendsto.comp hu)
    have h2 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (Prod.snd ∘ u) p.2
      (continuous_snd.continuousAt.tendsto.comp hu)
    filter_upwards [h1, h2] with n hn1 hn2
    exact Prod.ext hn1 hn2⟩
  exact ⟨kcSpace_of_countable_sequentiallyDiscrete⟩

theorem coherentSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : CoherentSpace X :=
  ⟨fun K₁ _ hK₁ _ _ _ ↦
    ((finite_of_isCompact_of_countable_sequentiallyDiscrete hK₁ (Set.to_countable K₁)).subset
      inter_subset_left).isCompact⟩

theorem wellFilteredSpace_of_countable_sequentiallyDiscrete {X : Type*} [TopologicalSpace X]
    [Countable X] [SequentiallyDiscreteSpace X] : WellFilteredSpace X := by
  refine ⟨fun 𝒦 h𝒦ne h𝒦dir h𝒦 U _ hsub ↦ ?_⟩
  obtain ⟨K₀, hK₀⟩ := h𝒦ne
  have hK₀fin : K₀.Finite :=
    finite_of_isCompact_of_countable_sequentiallyDiscrete (h𝒦 K₀ hK₀).1 (Set.to_countable K₀)
  -- For every `x ∈ K₀ \ U`, pick `K_x ∈ 𝒦` missing `x`.
  have hmiss : ∀ x ∈ K₀ \ U, ∃ K ∈ 𝒦, x ∉ K := fun x hx ↦ by
    by_contra hall
    push Not at hall
    exact hx.2 (hsub (mem_sInter.mpr hall))
  choose f hf𝒦 hfnot using hmiss
  -- Take a common lower bound `K ∈ 𝒦` below `K₀` and all finitely many `f x` for `x ∈ K₀ \ U`.
  have hDfin : (K₀ \ U).Finite := hK₀fin.subset sdiff_subset
  let F : Finset X := hDfin.toFinset
  have hcommon : ∀ (S : Finset X), (↑S : Set X) ⊆ K₀ \ U →
      ∃ K ∈ 𝒦, K ⊆ K₀ ∧ ∀ x ∈ S, x ∉ K := by
    classical
    intro S
    induction S using Finset.induction_on with
    | empty =>
      intro _
      exact ⟨K₀, hK₀, Subset.rfl, by simp⟩
    | insert a s ha ih =>
      intro hsubS
      obtain ⟨K₁, hK₁𝒦, hK₁K₀, hK₁s⟩ :=
        ih ((Finset.coe_subset.mpr (Finset.subset_insert a s)).trans hsubS)
      have haD : a ∈ K₀ \ U := hsubS (Finset.mem_insert_self a s)
      obtain ⟨K₂, hK₂𝒦, hK₂K₁, hK₂fa⟩ := h𝒦dir K₁ hK₁𝒦 (f a haD) (hf𝒦 a haD)
      refine ⟨K₂, hK₂𝒦, hK₂K₁.trans hK₁K₀, fun x hx ↦ ?_⟩
      rcases Finset.mem_insert.mp hx with rfl | hxs
      · exact fun hmem ↦ hfnot x haD (hK₂fa hmem)
      · exact fun hmem ↦ hK₁s x hxs (hK₂K₁ hmem)
  obtain ⟨K, hK𝒦, hKK₀, hKmiss⟩ := hcommon F (by intro x hx; exact hDfin.mem_toFinset.mp hx)
  refine ⟨K, hK𝒦, fun x hxK ↦ ?_⟩
  by_contra hxU
  exact hKmiss x (hDfin.mem_toFinset.mpr ⟨hKK₀ hxK, hxU⟩) hxK

/-! ### Part 2: Countable `T₁` spaces are metacompact -/

/-- Every countable `T₁` space is metacompact. -/
theorem metacompactSpace_of_countable_t1 {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : MetacompactSpace X := by
  classical
  refine ⟨fun U hUo hcov ↦ ?_⟩
  rcases isEmpty_or_nonempty X with hE | hNE
  · refine ⟨∅, by simp, ?_, fun x ↦ isEmptyElim x, by simp⟩
    ext x
    exact isEmptyElim x
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    have hpick : ∀ n : ℕ, ∃ u ∈ U, e n ∈ u := fun n ↦
      mem_sUnion.mp (hcov.symm ▸ mem_univ (e n))
    choose u huU heu using hpick
    let v : ℕ → Set X := fun n ↦ u n \ (e '' {k : ℕ | k < n})
    refine ⟨range v, ?_, ?_, fun x ↦ ?_, ?_⟩
    · rintro _ ⟨n, rfl⟩
      have hfin : (e '' {k : ℕ | k < n}).Finite := (Set.finite_lt_nat n).image e
      exact (hUo (u n) (huU n)).sdiff hfin.isClosed
    · ext x
      simp only [mem_sUnion, mem_range, mem_univ, iff_true]
      have hex : ∃ n : ℕ, e n = x := he x
      let n₀ : ℕ := Nat.find hex
      have hn₀ : e n₀ = x := Nat.find_spec hex
      refine ⟨v n₀, ⟨n₀, rfl⟩, hn₀ ▸ heu n₀, ?_⟩
      rintro ⟨k, hkn₀, hke⟩
      exact Nat.find_min hex (show k < n₀ from hkn₀) hke
    · obtain ⟨k, rfl⟩ := he x
      have hfin : {n : ℕ | e k ∈ v n}.Finite :=
        (Set.finite_le_nat k).subset fun n hn ↦ by
          by_contra hgt
          have hkn : k < n := Nat.lt_of_not_le hgt
          exact hn.2 ⟨k, hkn, rfl⟩
      have hsub : {w : range v | e k ∈ (w : Set X)} ⊆
          (fun n ↦ (⟨v n, ⟨n, rfl⟩⟩ : range v)) '' {n : ℕ | e k ∈ v n} := by
        rintro ⟨s, n, rfl⟩ hx
        exact ⟨n, hx, rfl⟩
      exact (hfin.image _).subset hsub
    · rintro _ ⟨n, rfl⟩
      exact ⟨u n, huU n, sdiff_subset⟩

/-! ### Part 3: Sierpiński's theorem — countable `T₁` spaces are totally path-disconnected -/

/-- Every countable `T₁` space is totally path-disconnected (via Sierpiński's partition theorem
on `[0, 1]`). -/
theorem totallyPathDisconnectedSpace_of_countable_t1 {X : Type*} [TopologicalSpace X]
    [Countable X] [T1Space X] : TotallyPathDisconnectedSpace X := by
  refine ⟨fun x y ⟨γ⟩ ↦ ?_⟩
  by_contra hxy
  let F : X → Set unitInterval := fun z ↦ γ ⁻¹' {z}
  have hFcl : ∀ z : X, IsClosed (F z) := fun z ↦ isClosed_singleton.preimage γ.continuous
  have hFdisj : ∀ {z₁ z₂ : X}, z₁ ≠ z₂ → Disjoint (F z₁) (F z₂) := fun hne ↦ by
    rw [Set.disjoint_left]
    intro t ht1 ht2
    exact hne (ht1.symm.trans ht2)
  let B : Set unitInterval := (⋃ z : X, interior (F z))ᶜ
  have hBcl : IsClosed B := (isOpen_iUnion fun z ↦ isOpen_interior).isClosed_compl
  have hBne : B.Nonempty := by
    by_contra hBe
    rw [Set.not_nonempty_iff_eq_empty] at hBe
    have hcov : (⋃ z : X, interior (F z)) = univ := compl_empty_iff.mp hBe
    let U₁ : Set unitInterval := interior (F x)
    let U₂ : Set unitInterval := ⋃ z : {z : X // z ≠ x}, interior (F z.val)
    have hU₁o : IsOpen U₁ := isOpen_interior
    have hU₂o : IsOpen U₂ := isOpen_iUnion fun _ ↦ isOpen_interior
    have hU₁₂ : U₁ ∪ U₂ = univ := by
      ext t
      simp only [mem_union, mem_univ, iff_true, U₁, U₂, mem_iUnion]
      have ht : t ∈ ⋃ z : X, interior (F z) := hcov.symm ▸ mem_univ t
      obtain ⟨z, hz⟩ := mem_iUnion.mp ht
      by_cases hzx : z = x
      · exact Or.inl (hzx ▸ hz)
      · exact Or.inr ⟨⟨z, hzx⟩, hz⟩
    have hdisj : Disjoint U₁ U₂ := by
      rw [Set.disjoint_left]
      intro t ht1 ht2
      obtain ⟨⟨z, hzx⟩, hz⟩ := mem_iUnion.mp ht2
      exact Set.disjoint_left.mp (hFdisj hzx.symm) (interior_subset ht1) (interior_subset hz)
    have hU₁_clopen : IsClopen U₁ := by
      refine ⟨?_, hU₁o⟩
      have heq : U₁ = U₂ᶜ := by
        ext t
        constructor
        · intro ht ht2
          exact Set.disjoint_left.mp hdisj ht ht2
        · intro ht2
          have ht : t ∈ U₁ ∪ U₂ := hU₁₂.symm ▸ mem_univ t
          exact ht.resolve_right ht2
      rw [heq]
      exact hU₂o.isClosed_compl
    have h0U₁ : (0 : unitInterval) ∈ U₁ := by
      have h0 : (0 : unitInterval) ∈ U₁ ∪ U₂ := hU₁₂.symm ▸ mem_univ 0
      refine h0.resolve_right fun h02 ↦ ?_
      obtain ⟨⟨z, hzx⟩, hz⟩ := mem_iUnion.mp h02
      exact hzx ((interior_subset hz).symm.trans γ.source)
    have h1U₂ : (1 : unitInterval) ∈ U₂ := by
      have h1 : (1 : unitInterval) ∈ U₁ ∪ U₂ := hU₁₂.symm ▸ mem_univ 1
      refine h1.resolve_left fun h11 ↦ ?_
      exact hxy (γ.target.symm.trans (interior_subset h11)).symm
    have hU₁_univ : U₁ = univ :=
      (isClopen_iff.mp hU₁_clopen).resolve_left (Set.ne_empty_iff_nonempty.mpr ⟨0, h0U₁⟩)
    exact Set.disjoint_left.mp hdisj (hU₁_univ.symm ▸ mem_univ 1) h1U₂
  -- `B` is a nonempty compact Hausdorff space, hence a Baire space.
  have _ : Nonempty B := hBne.to_subtype
  have _ : CompactSpace B := isCompact_iff_compactSpace.mp hBcl.isCompact
  have _ : BaireSpace B := inferInstance
  -- For every `z : X`, the closed subset `Subtype.val ⁻¹' (F z)` of `B` has empty interior in `B`.
  have hdense : ∀ z : X, Dense ((Subtype.val : B → unitInterval) ⁻¹' (F z))ᶜ := fun z ↦ by
    rw [← interior_eq_empty_iff_dense_compl, Set.eq_empty_iff_forall_notMem]
    rintro ⟨t, htB⟩ htint
    obtain ⟨V, hVo, hVeq⟩ :=
      isOpen_induced_iff.mp (isOpen_interior (s := (Subtype.val : B → unitInterval) ⁻¹' F z))
    have htV : t ∈ V := by
      have : (⟨t, htB⟩ : B) ∈ Subtype.val ⁻¹' V := hVeq.symm ▸ htint
      exact this
    obtain ⟨ε, hεpos, hballV⟩ := Metric.isOpen_iff.mp hVo t htV
    let J : Set unitInterval := Metric.ball t ε
    have hJo : IsOpen J := Metric.isOpen_ball
    have htJ : t ∈ J := Metric.mem_ball_self hεpos
    have hJB_sub : J ∩ B ⊆ F z := fun s ⟨hsJ, hsB⟩ ↦ by
      have hsV : s ∈ V := hballV hsJ
      have hsint : (⟨s, hsB⟩ : B) ∈ interior ((Subtype.val : B → unitInterval) ⁻¹' (F z)) := by
        rw [← hVeq]
        exact hsV
      exact (interior_subset hsint : (⟨s, hsB⟩ : B) ∈ (Subtype.val : B → unitInterval) ⁻¹' F z)
    have htz : t ∈ F z := hJB_sub ⟨htJ, htB⟩
    have hJconn : IsPreconnected J := by
      have hord : J.OrdConnected := ⟨fun a ha b hb c ⟨hac, hcb⟩ ↦ by
        simp only [J, Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt] at ha hb ⊢
        constructor <;> linarith [show (a : ℝ) ≤ (c : ℝ) from hac, show (c : ℝ) ≤ (b : ℝ) from hcb]⟩
      exact hord.isPreconnected
    -- Show `J ⊆ F z`; then `t ∈ J ⊆ interior (F z)`, contradicting `t ∈ B`.
    have hJsub : J ⊆ F z := by
      by_contra hnotSub
      obtain ⟨s, hsJ, hsz⟩ := Set.not_subset.mp hnotSub
      have hsNotB : s ∉ B := fun hsB ↦ hsz (hJB_sub ⟨hsJ, hsB⟩)
      have hsU : s ∈ ⋃ w : X, interior (F w) := by
        by_contra hn
        exact hsNotB hn
      obtain ⟨w, hsw⟩ := mem_iUnion.mp hsU
      have hwz : w ≠ z := fun heq ↦ hsz (heq ▸ interior_subset hsw)
      let C : Set unitInterval := connectedComponentIn (J \ F z) s
      have hsC : s ∈ C := mem_connectedComponentIn ⟨hsJ, hsz⟩
      have hCsub : C ⊆ J \ F z := connectedComponentIn_subset (J \ F z) s
      have hCo : IsOpen C := Metric.isOpen_iff.mpr fun q hqC ↦ by
        obtain ⟨δ, hδpos, hball⟩ := Metric.isOpen_iff.mp (hJo.sdiff (hFcl z)) q (hCsub hqC)
        refine ⟨δ, hδpos, ?_⟩
        have hball_conn : IsPreconnected (Metric.ball q δ) :=
          (⟨fun a ha b hb c ⟨hac, hcb⟩ ↦ by
            simp only [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt] at ha hb ⊢
            constructor <;> linarith [show (a : ℝ) ≤ (c : ℝ) from hac,
              show (c : ℝ) ≤ (b : ℝ) from hcb]⟩ :
            (Metric.ball q δ).OrdConnected).isPreconnected
        have hball_sub_q : Metric.ball q δ ⊆ connectedComponentIn (J \ F z) q :=
          hball_conn.subset_connectedComponentIn (Metric.mem_ball_self hδpos) hball
        have hEq : connectedComponentIn (J \ F z) q = C := (connectedComponentIn_eq hqC).symm
        exact hEq ▸ hball_sub_q
      have hCconn : IsPreconnected C := isPreconnected_connectedComponentIn
      -- `C ⊆ interior (F w)` because `{interior (F w')}` is a disjoint open cover of `C`.
      have hC_in_Fw : C ⊆ interior (F w) := by
        have hC_notB : C ⊆ ⋃ w' : X, interior (F w') := fun r hrC ↦ by
          by_contra hrB
          exact (hCsub hrC).2 (hJB_sub ⟨(hCsub hrC).1, hrB⟩)
        let A₁ : Set unitInterval := interior (F w)
        let A₂ : Set unitInterval := ⋃ w' : {w' : X // w' ≠ w}, interior (F w'.val)
        have hA₁o : IsOpen A₁ := isOpen_interior
        have hA₂o : IsOpen A₂ := isOpen_iUnion fun _ ↦ isOpen_interior
        have hCcov : C ⊆ A₁ ∪ A₂ := fun r hrC ↦ by
          obtain ⟨w', hrw'⟩ := mem_iUnion.mp (hC_notB hrC)
          by_cases hww' : w' = w
          · exact Or.inl (by change r ∈ interior (F w); rw [← hww']; exact hrw')
          · exact Or.inr (mem_iUnion.mpr ⟨⟨w', hww'⟩, hrw'⟩)
        have hC_disj : Disjoint (C ∩ A₁) (C ∩ A₂) := by
          rw [Set.disjoint_left]
          intro r ⟨_, hr1⟩ ⟨_, hr2⟩
          obtain ⟨⟨w', hww'⟩, hrw'⟩ := mem_iUnion.mp hr2
          exact Set.disjoint_left.mp (hFdisj hww'.symm) (interior_subset hr1) (interior_subset hrw')
        by_contra hnot
        obtain ⟨r, hrC, hrnot1⟩ := Set.not_subset.mp hnot
        have hr2 : r ∈ A₂ := (hCcov hrC).resolve_left hrnot1
        have hnonempty : (C ∩ (A₁ ∩ A₂)).Nonempty :=
          hCconn A₁ A₂ hA₁o hA₂o hCcov ⟨s, hsC, hsw⟩ ⟨r, hrC, hr2⟩
        obtain ⟨q, hqC, hq1, hq2⟩ := hnonempty
        exact Set.disjoint_left.mp hC_disj ⟨hqC, hq1⟩ ⟨hqC, hq2⟩
      have hclC_Fw : closure C ⊆ F w :=
        (closure_mono (hC_in_Fw.trans interior_subset)).trans (hFcl w).closure_eq.subset
      -- `C` is closed in `J \ F z`, so if `closure C ∩ J ⊆ C` then `C` and `J \ closure C`
      -- disconnect `J`.
      have hcl_hit : (closure C ∩ J ∩ F z).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hC_eq : closure C ∩ J = C := by
          apply Subset.antisymm _ (subset_inter subset_closure (hCsub.trans sdiff_subset))
          intro r ⟨hrcl, hrJ⟩
          have hrz : r ∉ F z := fun hrz ↦ by
            have : r ∈ closure C ∩ J ∩ F z := ⟨⟨hrcl, hrJ⟩, hrz⟩
            rw [hempty] at this
            exact this
          -- `C` is closed in `J \ F z`!
          have hcl_sub : closure C ∩ (J \ F z) ⊆ C := by
            intro q ⟨hqcl, hqJ, hqz⟩
            have hconn_ins : IsPreconnected (insert q C) :=
              hCconn.subset_closure (subset_insert q C) (insert_subset hqcl subset_closure)
            exact hconn_ins.subset_connectedComponentIn (Or.inr hsC)
              (insert_subset (show q ∈ J \ F z from ⟨hqJ, hqz⟩) hCsub) (mem_insert q C)
          exact hcl_sub ⟨hrcl, hrJ, hrz⟩
        have hJcov : J ⊆ C ∪ (closure C)ᶜ := fun r hrJ ↦ by
          by_cases hrcl : r ∈ closure C
          · exact Or.inl (hC_eq ▸ ⟨hrcl, hrJ⟩)
          · exact Or.inr hrcl
        have ht_compl : t ∈ (closure C)ᶜ := fun htcl ↦
          (hCsub (hC_eq ▸ ⟨htcl, htJ⟩)).2 htz
        obtain ⟨q, _, hqC, hqcompl⟩ := hJconn C (closure C)ᶜ hCo isClosed_closure.isOpen_compl
          hJcov ⟨s, hsJ, hsC⟩ ⟨t, htJ, ht_compl⟩
        exact hqcompl (subset_closure hqC)
      obtain ⟨r, ⟨hrcl, _⟩, hrz⟩ := hcl_hit
      exact Set.disjoint_left.mp (hFdisj hwz) (hclC_Fw hrcl) hrz
    have ht_int : t ∈ interior (F z) := mem_interior.mpr ⟨J, hJsub, hJo, htJ⟩
    exact htB (mem_iUnion.mpr ⟨z, ht_int⟩)
  -- By Baire Category on `B`, `⋂ z : X, (Subtype.val ⁻¹' (F z))ᶜ` is dense, hence nonempty.
  have hopen_compl : ∀ z : X, IsOpen ((Subtype.val : B → unitInterval) ⁻¹' (F z))ᶜ := fun z ↦
    ((hFcl z).preimage continuous_subtypeVal).isOpen_compl
  obtain ⟨⟨t, _⟩, ht⟩ := (dense_iInter_of_isOpen hopen_compl hdense).nonempty
  exact mem_iInter.mp ht (γ t) rfl

/-! ### Part 4: Countable regular spaces -/

/-- Every countable regular space is normal. -/
theorem normalSpace_of_countable_regular {X : Type*} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : NormalSpace X := by
  constructor
  intro A B hAc hBc hdisj
  rcases isEmpty_or_nonempty X with hE | hNE
  · exact ⟨∅, ∅, isOpen_empty, isOpen_empty, fun x _ ↦ isEmptyElim x, fun x _ ↦ isEmptyElim x,
      disjoint_empty _⟩
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    -- For each `n`, pick open `U n` covering `e n` with `closure (U n) ⊆ Bᶜ` if `e n ∈ A`
    -- (and `∅` otherwise), and symmetrically `V n` for `B`.
    have hUex : ∀ n : ℕ, ∃ U : Set X, IsOpen U ∧ (e n ∈ A → e n ∈ U) ∧ Disjoint (closure U) B :=
      fun n ↦ by
        by_cases hA : e n ∈ A
        · have hmem : Bᶜ ∈ 𝓝 (e n) :=
            hBc.isOpen_compl.mem_nhds (Set.disjoint_left.mp hdisj hA)
          obtain ⟨K, hKnhds, hKc, hKB⟩ := exists_mem_nhds_isClosed_subset hmem
          obtain ⟨U, hUK, hUo, heU⟩ := mem_nhds_iff.mp hKnhds
          exact ⟨U, hUo, fun _ ↦ heU,
            disjoint_compl_left.mono_left ((closure_minimal hUK hKc).trans hKB)⟩
        · exact ⟨∅, isOpen_empty, fun h ↦ False.elim (hA h), by simp⟩
    have hVex : ∀ n : ℕ, ∃ V : Set X, IsOpen V ∧ (e n ∈ B → e n ∈ V) ∧ Disjoint (closure V) A :=
      fun n ↦ by
        by_cases hB : e n ∈ B
        · have hmem : Aᶜ ∈ 𝓝 (e n) :=
            hAc.isOpen_compl.mem_nhds (Set.disjoint_right.mp hdisj hB)
          obtain ⟨K, hKnhds, hKc, hKA⟩ := exists_mem_nhds_isClosed_subset hmem
          obtain ⟨V, hVK, hVo, heV⟩ := mem_nhds_iff.mp hKnhds
          exact ⟨V, hVo, fun _ ↦ heV,
            disjoint_compl_left.mono_left ((closure_minimal hVK hKc).trans hKA)⟩
        · exact ⟨∅, isOpen_empty, fun h ↦ False.elim (hB h), by simp⟩
    choose U hUo hUA hUdisj using hUex
    choose V hVo hVB hVdisj using hVex
    let U' : ℕ → Set X := fun n ↦ U n \ ⋃ k ≤ n, closure (V k)
    let V' : ℕ → Set X := fun n ↦ V n \ ⋃ k ≤ n, closure (U k)
    have hU'o : ∀ n, IsOpen (U' n) := fun n ↦ by
      have hcl : IsClosed (⋃ k ≤ n, closure (V k)) := by
        have heq : (⋃ k ≤ n, closure (V k)) = ⋃ k ∈ Finset.Iic n, closure (V k) := by
          ext x
          simp only [mem_iUnion, exists_prop, Finset.mem_Iic]
        rw [heq]
        exact isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      exact (hUo n).sdiff hcl
    have hV'o : ∀ n, IsOpen (V' n) := fun n ↦ by
      have hcl : IsClosed (⋃ k ≤ n, closure (U k)) := by
        have heq : (⋃ k ≤ n, closure (U k)) = ⋃ k ∈ Finset.Iic n, closure (U k) := by
          ext x
          simp only [mem_iUnion, exists_prop, Finset.mem_Iic]
        rw [heq]
        exact isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      exact (hVo n).sdiff hcl
    refine ⟨⋃ n, U' n, ⋃ n, V' n, isOpen_iUnion hU'o, isOpen_iUnion hV'o, ?_, ?_, ?_⟩
    · intro x hxA
      obtain ⟨n, rfl⟩ := he x
      refine mem_iUnion.mpr ⟨n, hUA n hxA, ?_⟩
      intro hmem
      obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hmem
      exact Set.disjoint_left.mp (hVdisj k) hxk hxA
    · intro x hxB
      obtain ⟨n, rfl⟩ := he x
      refine mem_iUnion.mpr ⟨n, hVB n hxB, ?_⟩
      intro hmem
      obtain ⟨k, _, hxk⟩ := mem_iUnion₂.mp hmem
      exact Set.disjoint_left.mp (hUdisj k) hxk hxB
    · rw [Set.disjoint_left]
      intro x hx1 hx2
      obtain ⟨m, hxmU, hxmNot⟩ := mem_iUnion.mp hx1
      obtain ⟨n, hxnV, hxnNot⟩ := mem_iUnion.mp hx2
      rcases le_total m n with hmn | hnm
      · exact hxnNot (mem_iUnion₂.mpr ⟨m, hmn, subset_closure hxmU⟩)
      · exact hxmNot (mem_iUnion₂.mpr ⟨n, hnm, subset_closure hxnV⟩)

/-- Every countable regular space is completely normal. -/
theorem completelyNormalSpace_of_countable_regular {X : Type*} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : CompletelyNormalSpace X :=
  completelyNormalSpace_iff_forall_normalSpace.2 fun _ ↦ normalSpace_of_countable_regular

/-- Every countable regular space is paracompact. -/
theorem paracompactSpace_of_countable_regular {X : Type} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : ParacompactSpace X := by
  classical
  refine ⟨fun ι u hu hcov ↦ ?_⟩
  rcases isEmpty_or_nonempty X with hE | hNE
  · refine ⟨Empty, fun e ↦ e.elim, fun e ↦ e.elim, by ext x; exact isEmptyElim x,
      fun x ↦ isEmptyElim x, fun e ↦ e.elim⟩
  · obtain ⟨e, he⟩ := exists_surjective_nat X
    have hpick : ∀ n : ℕ, ∃ (i : ι) (W : Set X),
        IsOpen W ∧ e n ∈ W ∧ closure W ⊆ u i := fun n ↦ by
      have : e n ∈ ⋃ i, u i := hcov.symm ▸ mem_univ (e n)
      obtain ⟨i, hi⟩ := mem_iUnion.mp this
      obtain ⟨K, hKnhds, hKc, hKu⟩ := exists_mem_nhds_isClosed_subset ((hu i).mem_nhds hi)
      obtain ⟨W, hWK, hWo, heW⟩ := mem_nhds_iff.mp hKnhds
      exact ⟨i, W, hWo, heW, (closure_minimal hWK hKc).trans hKu⟩
    choose idx W hWo heW hWcl using hpick
    let v : ℕ → Set X := fun n ↦ u (idx n) \ ⋃ k < n, closure (W k)
    have hvo : ∀ n : ℕ, IsOpen (v n) := fun n ↦ by
      have hcl : IsClosed (⋃ k < n, closure (W k)) := by
        have heq : (⋃ k < n, closure (W k)) = ⋃ k ∈ Finset.range n, closure (W k) := by
          ext x
          simp only [mem_iUnion, exists_prop, Finset.mem_range]
        rw [heq]
        exact isClosed_biUnion_finset fun _ _ ↦ isClosed_closure
      exact (hu (idx n)).sdiff hcl
    refine ⟨ℕ, v, hvo, ?_, ?_, fun n ↦ ⟨idx n, sdiff_subset⟩⟩
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      have hex : ∃ n : ℕ, x ∈ closure (W n) := by
        obtain ⟨n, rfl⟩ := he x
        exact ⟨n, subset_closure (heW n)⟩
      let n₀ : ℕ := Nat.find hex
      have hn₀ : x ∈ closure (W n₀) := Nat.find_spec hex
      refine ⟨n₀, hWcl n₀ hn₀, ?_⟩
      intro hmem
      obtain ⟨k, hkn₀, hxk⟩ := mem_iUnion₂.mp hmem
      exact Nat.find_min hex hkn₀ hxk
    · intro x
      obtain ⟨m, rfl⟩ := he x
      refine ⟨W m, (hWo m).mem_nhds (heW m), (Set.finite_le_nat m).subset fun n hn ↦ ?_⟩
      by_contra hgt
      obtain ⟨y, hyv, hyW⟩ := hn
      exact hyv.2 (mem_iUnion₂.mpr ⟨m, not_le.mp hgt, subset_closure hyW⟩)

/-- Every countable regular space is hereditarily paracompact. -/
theorem hereditarilyParacompactSpace_of_countable_regular {X : Type} [TopologicalSpace X]
    [Countable X] [RegularSpace X] : HereditarilyParacompactSpace X :=
  ⟨fun _ ↦ paracompactSpace_of_countable_regular⟩

/-! ### Part 5: Countable compact Hausdorff spaces are scattered -/

/-- Every countable compact Hausdorff space is scattered. -/
theorem scatteredSpace_of_countable_compact_t2 {X : Type*} [TopologicalSpace X]
    [Countable X] [CompactSpace X] [T2Space X] : ScatteredSpace X := by
  refine ⟨fun s hs ↦ ?_⟩
  by_contra hne
  have hsne : s.Nonempty := Set.ne_empty_iff_nonempty.mp hne
  let K : Set X := closure s
  have hKne : K.Nonempty := hsne.mono subset_closure
  have _ : Nonempty K := hKne.to_subtype
  have _ : CompactSpace K := isCompact_iff_compactSpace.mp isClosed_closure.isCompact
  have _ : BaireSpace K := inferInstance
  -- Every singleton `{x}` in `K` has empty interior in `K` since `s` is preperfect and dense.
  have hdense : ∀ x : K, Dense ({x} : Set K)ᶜ := fun x ↦ by
    rw [← interior_eq_empty_iff_dense_compl, Set.eq_empty_iff_forall_notMem]
    intro y hy
    have hyx : y = x := interior_subset hy
    rcases hyx with rfl
    obtain ⟨U, hUo, hUeq⟩ :=
      isOpen_induced_iff.mp (isOpen_interior (s := ({y} : Set K)))
    have hyU : y.val ∈ U := by
      have : y ∈ Subtype.val ⁻¹' U := hUeq.symm ▸ hy
      exact this
    have hy_s : y.val ∈ s := by
      obtain ⟨z, hzU, hzs⟩ := mem_closure_iff.mp y.property U hUo hyU
      have hzK : (⟨z, subset_closure hzs⟩ : K) ∈ interior ({y} : Set K) := by
        rw [← hUeq]
        exact hzU
      have hzy : z = y.val := congrArg Subtype.val (interior_subset hzK)
      exact hzy ▸ hzs
    -- Since `s` is preperfect, `y.val ∈ derivedSet s`, so `U` contains `z ∈ s` with `z ≠ y.val`.
    have hy_cl : ClusterPt y.val (𝓟 (s \ {y.val})) :=
      accPt_principal_iff_clusterPt.mp (hs y.val hy_s)
    obtain ⟨z, hzU, hzs, hzy⟩ := clusterPt_principal_iff.mp hy_cl U (hUo.mem_nhds hyU)
    have hzK : (⟨z, subset_closure hzs⟩ : K) ∈ interior ({y} : Set K) := by
      rw [← hUeq]
      exact hzU
    exact hzy (congrArg Subtype.val (interior_subset hzK))
  obtain ⟨y, hy⟩ := (dense_iInter_of_isOpen (fun x : K ↦ isClosed_singleton.isOpen_compl)
    hdense).nonempty
  exact mem_iInter.mp hy y rfl

/-! ### Part 6: CH consistency refutations for all 22 `Curated100` open problems -/

/-- `TBE-OP-7432` (`consistent_not` under CH). -/
theorem not_op7432_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7432 := by
  rintro ⟨X, _, hcard, hsd, hncoh⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hncoh coherentSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7444` (`consistent_not` under CH). -/
theorem not_op7444_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7444 := by
  rintro ⟨X, _, hcard, hsd, hnanti⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnanti anticompactSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7449` (`consistent_not` under CH). -/
theorem not_op7449_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7449 := by
  rintro ⟨X, _, hcard, hsd, hnkc⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnkc kcSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7589` (`consistent_not` under CH). -/
theorem not_op7589_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7589 := by
  rintro ⟨X, _, hcard, hsd, hnkc2⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnkc2 kcSquare_of_countable_sequentiallyDiscrete

/-- `TBE-OP-7826` (`consistent_not` under CH). -/
theorem not_op7826_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier7826 := by
  rintro ⟨X, _, hcard, hsd, hnwf⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnwf wellFilteredSpace_of_countable_sequentiallyDiscrete

/-- `TBE-OP-8688` (`consistent_not` under CH). -/
theorem not_op8688_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8688 := by
  rintro ⟨X, _, hcard, hcr, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-8698` (`consistent_not` under CH). -/
theorem not_op8698_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8698 := by
  rintro ⟨X, _, hgrp, hcard, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-8699` (`consistent_not` under CH). -/
theorem not_op8699_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8699 := by
  rintro ⟨X, _, hcard, hrc, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-8907` (`consistent_not` under CH). -/
theorem not_op8907_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8907 := by
  rintro ⟨X, _, hcard, ht1, hntpd⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hntpd totallyPathDisconnectedSpace_of_countable_t1

/-- `TBE-OP-8962` (`consistent_not` under CH). -/
theorem not_op8962_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier8962 := by
  rintro ⟨X, _, hcard, hreg, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncm inferInstance

/-- `TBE-OP-9047` (`consistent_not` under CH). -/
theorem not_op9047_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9047 := by
  rintro ⟨X, _, hgrp, hcard, hncp⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncp inferInstance

/-- `TBE-OP-9315` (`consistent_not` under CH). -/
theorem not_op9315_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9315 := by
  rintro ⟨X, _, hgrp, hcard, hnhp⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact hnhp hereditarilyParacompactSpace_of_countable_regular

/-- `TBE-OP-9362` (`consistent_not` under CH). -/
theorem not_op9362_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9362 := by
  rintro ⟨X, _, hgrp, hcard, hnft4⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : NormalSpace X := normalSpace_of_countable_regular
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hnft4 fullyT4Space_of_normalSpace_of_paracompactSpace

/-- `TBE-OP-9510` (`consistent_not` under CH). -/
theorem not_op9510_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9510 := by
  rintro ⟨X, _, hgrp, hcard, hnn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact hnn normalSpace_of_countable_regular

/-- `TBE-OP-9600` (`consistent_not` under CH). -/
theorem not_op9600_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9600 := by
  rintro ⟨X, _, hgrp, hcard, hnm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hnm inferInstance

/-- `TBE-OP-9669` (`consistent_not` under CH). -/
theorem not_op9669_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9669 := by
  rintro ⟨X, _, hgrp, hcard, hncn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
  exact hncn completelyNormalSpace_of_countable_regular

/-- `TBE-OP-9788` (`consistent_not` under CH). -/
theorem not_op9788_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier9788 := by
  rintro ⟨X, tX, hcard, hsub, hncm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  obtain ⟨t, hle, hmet⟩ := hsub.exists_metrizable_le
  have hT1 : @T1Space X tX := by
    refine @T1Space.mk X tX fun x ↦ ?_
    have ho : @IsOpen X t ({x} : Set X)ᶜ := by
      let _ : MetricSpace X := @TopologicalSpace.metrizableSpaceMetric X t hmet
      exact isClosed_singleton.isOpen_compl
    exact (@isOpen_compl_iff X {x} tX).mp (hle _ ho)
  have _ : @MetacompactSpace X tX := @metacompactSpace_of_countable_t1 X tX _ hT1
  exact hncm (@countablyMetacompactSpace_of_metacompactSpace X tX _)

/-- `TBE-OP-10518` (`consistent_not` under CH). -/
theorem not_op10518_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier10518 := by
  rintro ⟨X, _, hcard, hsd, hnm⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : T1Space X := t1Space_of_sequentiallyDiscrete
  exact hnm metacompactSpace_of_countable_t1

/-- `TBE-OP-10830` (`consistent_not` under CH). -/
theorem not_op10830_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier10830 := by
  rintro ⟨X, _, hcard, hcor, hncn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompactSpace X := hcor.out.1
  have _ : T2Space X := hcor.out.2.1
  exact hncn completelyNormalSpace_of_countable_regular

/-- `TBE-OP-10953` (`consistent_not` under CH). -/
theorem not_op10953_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier10953 := by
  rintro ⟨X, _, hcard, hrc, hncp⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : ParacompactSpace X := paracompactSpace_of_countable_regular
  exact hncp inferInstance

/-- `TBE-OP-11101` (`consistent_not` under CH). -/
theorem not_op11101_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier11101 := by
  rintro ⟨X, _, hcard, hcor, hnsc⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  have _ : CompactSpace X := hcor.out.1
  have _ : T2Space X := hcor.out.2.1
  exact hnsc scatteredSpace_of_countable_compact_t2

/-- `TBE-OP-11102` (`consistent_not` under CH). -/
theorem not_op11102_of_ch (hCH : Cardinal.continuum.{0} = ℵ₁) : ¬ Curated100Frontier11102 := by
  rintro ⟨X, _, hcard, hrc, hnn⟩
  have _ : Countable X := countable_of_mk_lt_continuum_of_ch hCH hcard
  exact hnn normalSpace_of_countable_regular

end TopologyByExample.OpenProblems.Solutions.AgyProfilesCountableCH

end
end _Consolidated_003

-- Source: AgyProfilesEquiv.lean
section _Consolidated_004

/-!
# Open-problem equivalences: measurable-cardinal chain and exact duplicates

This file establishes 17 equivalences between open catalogue problems:

1. **Measurable-cardinal equivalence chain (12 problems merged into `TBE-OP-4886`):**
   Every discrete space is realcompact (`TBE-OP-4886`, `DiscreteSpacesRealcompact`) iff every
   set in `Type` lies below every measurable cardinal (`∀ A : Type, BelowMeasurable A`).
   Consequently, each of the 12 existence problems `TBE-OP-6657`, `6721`, `6722`, `6774`, `6911`,
   `7074`, `7083`, `7085`, `7172`, `7181`, `7186`, and `7190` is equivalent to
   `¬ DiscreteSpacesRealcompact`.
   For the three linearly orderable problems (`6911`, `7172`, `7186`), given a set `A` with
   `¬ BelowMeasurable A`, equipping `A` with a well-order and forming the lexicographic product
   `A ×ₗ ℤ` yields a discrete linearly orderable space of cardinality at least `#A`, which is
   therefore not realcompact.

2. **Five exact duplicate open-problem equivalences:**
   * `TBE-OP-2325` ↔ `TBE-OP-1082`
   * `TBE-OP-1455` ↔ `TBE-OP-1432`
   * `TBE-OP-2735` ↔ `TBE-OP-1480`
   * `TBE-OP-2861` ↔ `TBE-OP-1948`
   * `TBE-OP-3123` ↔ `TBE-OP-2324`

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Helper lemmas for the measurable-cardinal chain -/

private theorem discreteSpacesRealcompact_iff_forall_belowMeasurable :
    DiscreteSpacesRealcompact ↔ ∀ A : Type, BelowMeasurable A := by
  constructor
  · intro h A
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mp (h A inferInstance)
  · intro h X _ _
    exact realcompactSpace_iff_belowMeasurable_of_discrete.mpr (h X)

private theorem not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable :
    ¬ DiscreteSpacesRealcompact ↔ ∃ A : Type, ¬ BelowMeasurable A := by
  rw [discreteSpacesRealcompact_iff_forall_belowMeasurable]
  push Not
  rfl

private theorem paracompactSpace_of_hereditarilyParacompactSpace {X : Type*} [TopologicalSpace X]
    [h : HereditarilyParacompactSpace X] : ParacompactSpace X := by
  have : ParacompactSpace (univ : Set X) := h.out univ
  let e : (univ : Set X) ≃ₜ X := Homeomorph.Set.univ X
  exact ⟨fun α s ho hcov ↦ by
    obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
        (fun a ↦ (ho a).preimage e.continuous)
        (by rw [← preimage_iUnion, hcov, preimage_univ])
    refine ⟨β, fun b ↦ e '' t b, fun b ↦ e.isOpenMap _ (hto b),
      by rw [← image_iUnion, htcov, image_univ, e.surjective.range_eq], ?_, fun b ↦ ?_⟩
    · intro x
      obtain ⟨U, hU, hfin⟩ := htlf (e.symm x)
      have hmem : e '' U ∈ 𝓝 x := by
        simpa only [Homeomorph.apply_symm_apply] using e.isOpenMap.image_mem_nhds hU
      refine ⟨e '' U, hmem, ?_⟩
      refine hfin.subset fun b hb ↦ ?_
      obtain ⟨y, hy1, hy2⟩ := hb
      obtain ⟨u, hu, rfl⟩ := hy1
      obtain ⟨v, hv, hev⟩ := hy2
      have huv : u = v := e.injective hev.symm
      exact ⟨u, hu, huv ▸ hv⟩
    · obtain ⟨a, ha⟩ := htref b
      exact ⟨a, by
        rintro _ ⟨y, hy, rfl⟩
        exact ha hy⟩⟩

private theorem hereditarilyParacompactSpace_of_discrete {X : Type*} [TopologicalSpace X]
    [DiscreteTopology X] : HereditarilyParacompactSpace X := by
  refine ⟨fun s ↦ ⟨fun α u _ hcov ↦ ?_⟩⟩
  refine ⟨s, fun x ↦ {x}, fun _ ↦ isOpen_discrete _, ?_, ?_, fun x ↦ ?_⟩
  · ext x
    simp only [iUnion_coe_set, mem_iUnion, mem_singleton_iff, exists_eq_subtype_mk_iff, exists_eq',
        mem_univ]
  · intro x
    refine ⟨{x}, (isOpen_discrete ({x} : Set s)).mem_nhds rfl,
      (finite_singleton x).subset fun y hy ↦ ?_⟩
    obtain ⟨z, hz1, hz2⟩ := hy
    exact mem_singleton_iff.mpr ((mem_singleton_iff.mp hz1).symm.trans (mem_singleton_iff.mp hz2))
  · obtain ⟨a, ha⟩ := mem_iUnion.mp (hcov ▸ mem_univ x)
    exact ⟨a, singleton_subset_iff.mpr ha⟩

private theorem t2Space_of_functionallyHausdorff {X : Type*} [TopologicalSpace X]
    [h : FunctionallyHausdorffSpace X] : T2Space X := by
  refine ⟨fun x y hxy ↦ ?_⟩
  obtain ⟨f, hx, hy⟩ := h.exists_continuousMap x y hxy
  have h01 : (0 : unitInterval) ≠ 1 := zero_ne_one
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hdis⟩ := t2_separation h01
  exact ⟨f ⁻¹' U, f ⁻¹' V, hUo.preimage f.continuous, hVo.preimage f.continuous,
    by simpa [hx] using h0U, by simpa [hy] using h1V, hdis.preimage f⟩

private theorem discrete_orderTopology_lex_int (A : Type) [LinearOrder A] :
    @DiscreteTopology (A ×ₗ ℤ) (Preorder.topology (A ×ₗ ℤ)) := by
  let : TopologicalSpace (A ×ₗ ℤ) := Preorder.topology (A ×ₗ ℤ)
  have : OrderTopology (A ×ₗ ℤ) := ⟨rfl⟩
  rw [discreteTopology_iff_isOpen_singleton]
  intro p
  obtain ⟨⟨a, k⟩, rfl⟩ : ∃ x : A × ℤ, toLex x = p := ⟨ofLex p, rfl⟩
  have hEq : ({toLex (a, k)} : Set (A ×ₗ ℤ)) = Ioo (toLex (a, k - 1)) (toLex (a, k + 1)) := by
    ext q
    obtain ⟨⟨b, m⟩, rfl⟩ : ∃ y : A × ℤ, toLex y = q := ⟨ofLex q, rfl⟩
    simp only [mem_singleton_iff, mem_Ioo, Prod.Lex.lt_iff, ofLex_toLex]
    constructor
    · intro hEq
      have hba : b = a := congrArg (fun x : A ×ₗ ℤ ↦ (ofLex x).1) hEq
      have hmk : m = k := congrArg (fun x : A ×ₗ ℤ ↦ (ofLex x).2) hEq
      subst hba hmk
      exact ⟨Or.inr ⟨rfl, by omega⟩, Or.inr ⟨rfl, by omega⟩⟩
    · rintro ⟨h1, h2⟩
      have hab : a = b := by
        rcases h1 with hlt | ⟨rfl, _⟩
        · rcases h2 with hlt2 | ⟨rfl, _⟩
          · exact (lt_asymm hlt hlt2).elim
          · exact (lt_irrefl b hlt).elim
        · rfl
      subst hab
      have hkm : m = k := by
        rcases h1 with hlt | ⟨_, hm1⟩
        · exact (lt_irrefl a hlt).elim
        · rcases h2 with hlt2 | ⟨_, hm2⟩
          · exact (lt_irrefl a hlt2).elim
          · omega
      subst hkm
      rfl
  rw [hEq]
  exact isOpen_Ioo

private theorem exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable
    (hA : ∃ A : Type, ¬ BelowMeasurable A) :
    ∃ (X : Type) (_ : TopologicalSpace X),
      DiscreteTopology X ∧
      (∃ o : LinearOrder X, @OrderTopology X _ o.toPreorder) ∧
      ¬ RealcompactSpace X := by
  classical
  obtain ⟨A, hA⟩ := hA
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : TopologicalSpace (A ×ₗ ℤ) := Preorder.topology (A ×ₗ ℤ)
  have hdisc : DiscreteTopology (A ×ₗ ℤ) := discrete_orderTopology_lex_int A
  have hord : OrderTopology (A ×ₗ ℤ) := ⟨rfl⟩
  refine ⟨A ×ₗ ℤ, inferInstance, hdisc, ⟨inferInstance, hord⟩, fun hrc ↦ hA ?_⟩
  have hbm : BelowMeasurable (A ×ₗ ℤ) :=
    realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc
  exact BelowMeasurable.of_injective
    (f := fun a : A ↦ toLex (a, (0 : ℤ)))
    (fun a₁ a₂ h ↦ congrArg (fun p : A ×ₗ ℤ ↦ (ofLex p).1) h) hbm

/-! ### Cluster P1A: 12 measurable-cardinal equivalences into `TBE-OP-4886` -/

/-- `TBE-OP-6657` ↔ `¬ TBE-OP-4886`. -/
theorem op6657_iff_not_op4886 :
    Curated100Frontier6657 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_fullyNormalSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6721` ↔ `¬ TBE-OP-4886`. -/
theorem op6721_iff_not_op4886 :
    Curated100Frontier6721 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_isCompletelyMetrizableSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6722` ↔ `¬ TBE-OP-4886`. -/
theorem op6722_iff_not_op4886 :
    Curated100Frontier6722 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_metrizableSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6774` ↔ `¬ TBE-OP-4886`. -/
theorem op6774_iff_not_op4886 :
    Curated100Frontier6774 ↔ ¬ DiscreteSpacesRealcompact :=
  exists_cwComplexSpace_not_realcompactSpace_iff.trans
    not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable.symm

/-- `TBE-OP-6911` ↔ `¬ TBE-OP-4886`. -/
theorem op6911_iff_not_op4886 :
    Curated100Frontier6911 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, ⟨o, ho⟩, hslf, hnrc⟩
    let := o
    have : OrderTopology X := ho
    have : MetrizableSpace X := metrizableSpace_iff_sigmaLocallyFiniteBase.mpr hslf
    let := metrizableSpaceMetric X
    exact ⟨X, fun hbm ↦ hnrc (realcompactSpace_of_paracompact_of_belowMeasurable hbm)⟩
  · intro hA
    obtain ⟨X, _, hdisc, hord, hnrc⟩ :=
      exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable hA
    have : SigmaLocallyFiniteBase X :=
      metrizableSpace_iff_sigmaLocallyFiniteBase.mp inferInstance
    exact ⟨X, inferInstance, hord, this, hnrc⟩

/-- `TBE-OP-7074` ↔ `¬ TBE-OP-4886`. -/
theorem op7074_iff_not_op4886 :
    Curated100Frontier7074 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7074, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ FunctionallyHausdorffSpace X ∧ HereditarilyParacompactSpace X)
      (fun _ _ _ ↦ ⟨inferInstance, hereditarilyParacompactSpace_of_discrete⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨t2Space_of_functionallyHausdorff,
        paracompactSpace_of_hereditarilyParacompactSpace⟩)

/-- `TBE-OP-7083` ↔ `¬ TBE-OP-4886`. -/
theorem op7083_iff_not_op4886 :
    Curated100Frontier7083 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7083, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ FullyT4Space X ∧ SubmetrizableSpace X)
      (fun _ _ _ ↦ ⟨inferInstance, inferInstance⟩)
      (fun X _ ⟨_, _⟩ ↦ by
        have : T2Space X := t2Space_of_functionallyHausdorff
        exact ⟨this, FullyT4Space.paracompactSpace⟩)

/-- `TBE-OP-7085` ↔ `¬ TBE-OP-4886`. -/
theorem op7085_iff_not_op4886 :
    Curated100Frontier7085 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7085, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ HereditarilyParacompactSpace X ∧ SubmetrizableSpace X)
      (fun _ _ _ ↦ ⟨hereditarilyParacompactSpace_of_discrete, inferInstance⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨t2Space_of_functionallyHausdorff,
        paracompactSpace_of_hereditarilyParacompactSpace⟩)

/-- `TBE-OP-7172` ↔ `¬ TBE-OP-4886`. -/
theorem op7172_iff_not_op4886 :
    Curated100Frontier7172 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, hft4, ⟨o, ho⟩, hnrc⟩
    let := o
    have : OrderTopology X := ho
    have : ParacompactSpace X := FullyT4Space.paracompactSpace
    exact ⟨X, fun hbm ↦ hnrc (realcompactSpace_of_paracompact_of_belowMeasurable hbm)⟩
  · intro hA
    obtain ⟨X, _, hdisc, hord, hnrc⟩ :=
      exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable hA
    exact ⟨X, inferInstance, inferInstance, hord, hnrc⟩

/-- `TBE-OP-7181` ↔ `¬ TBE-OP-4886`. -/
theorem op7181_iff_not_op4886 :
    Curated100Frontier7181 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7181, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ FullyT4Space X ∧ TotallySeparatedSpace X)
      (fun _ _ _ ↦ ⟨inferInstance, inferInstance⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨inferInstance, FullyT4Space.paracompactSpace⟩)

/-- `TBE-OP-7186` ↔ `¬ TBE-OP-4886`. -/
theorem op7186_iff_not_op4886 :
    Curated100Frontier7186 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, hhp, ⟨o, ho⟩, hnrc⟩
    let := o
    have : OrderTopology X := ho
    have : ParacompactSpace X := paracompactSpace_of_hereditarilyParacompactSpace
    exact ⟨X, fun hbm ↦ hnrc (realcompactSpace_of_paracompact_of_belowMeasurable hbm)⟩
  · intro hA
    obtain ⟨X, _, hdisc, hord, hnrc⟩ :=
      exists_discrete_linearOrder_not_realcompact_of_not_belowMeasurable hA
    exact ⟨X, inferInstance, hereditarilyParacompactSpace_of_discrete, hord, hnrc⟩

/-- `TBE-OP-7190` ↔ `¬ TBE-OP-4886`. -/
theorem op7190_iff_not_op4886 :
    Curated100Frontier7190 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  simpa only [Curated100Frontier7190, and_assoc] using
    exists_not_realcompactSpace_iff_exists_not_belowMeasurable
      (fun X _ ↦ HereditarilyParacompactSpace X ∧ TotallySeparatedSpace X)
      (fun _ _ _ ↦ ⟨hereditarilyParacompactSpace_of_discrete, inferInstance⟩)
      (fun _ _ ⟨_, _⟩ ↦ ⟨inferInstance, paracompactSpace_of_hereditarilyParacompactSpace⟩)

/-! ### Cluster P1B: 5 exact duplicate open-problem equivalences -/

/-- `TBE-OP-2325` ↔ `TBE-OP-1082`. -/
theorem op2325_iff_op1082 :
    TkachukCpVol4.DiscretelyRealcompactCpImpliesCpRealcompact ↔
      QagtPartQ3.TkachukCpDiscretelyRealcompactImpliesRealcompact :=
  Iff.rfl

/-- `TBE-OP-1455` ↔ `TBE-OP-1432`. -/
theorem op1455_iff_op1432 :
    TkachukCpOpenProblems.CpDiscreteClosuresLindelofImpliesLindelof ↔
      QagtPartQ2.TkachukDiscretelyLindelofCpIsLindelof :=
  Iff.rfl

/-- `TBE-OP-2735` ↔ `TBE-OP-1480`. -/
theorem op2735_iff_op1480 :
    QagtPartQ2.TkachukDiscretelyFrechetCpIsFrechet ↔
      TkachukCpVol4.DiscretelyFrechetCpImpliesCpFrechet :=
  Iff.rfl

/-- `TBE-OP-2861` ↔ `TBE-OP-1948`. -/
theorem op2861_iff_op1948 :
    RecentProgress2.YashchenkoMoscowGroupCountableOTightness ↔
      ArhangelskiiTkachenkoGroups2.MoscowGroupCountableGTightness := by
  constructor
  · intro h G _ _ hTG hT2 hM U x hU hx
    obtain ⟨A, P, hxA, hP, h1P, hAP⟩ := h G hTG hT2 hM U hU x hx
    exact ⟨A, ⟨P, hP, h1P, hAP⟩, hxA⟩
  · intro h G _ _ hTG hT2 hM U hU x hx
    obtain ⟨A, ⟨P, hP, h1P, hAP⟩, hxA⟩ := h G hTG hT2 hM U x hU hx
    exact ⟨A, P, hxA, hP, h1P, hAP⟩

/-- `TBE-OP-3123` ↔ `TBE-OP-2324`. -/
theorem op3123_iff_op2324 :
    QagtPartQ2.TkachukDiscretelyCountablePseudocharCpSeparable ↔
      TkachukCpVol4.DiscretelyCountablePseudocharacterCpImpliesSeparable :=
  Iff.rfl

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv

end
end _Consolidated_004

-- Source: AgyProfilesEquiv2.lean
section _Consolidated_005

/-!
# Exact equivalences between duplicate open problem statements

This module establishes three exact logical equivalences between independently recorded open
problems:

* `TBE-OP-0091` (`WeaklyInfiniteDimCompactMetricIsCSpace`) is equivalent to `TBE-OP-0090`
  (`PolTorunczykWeaklyInfiniteDimCompactHasPropertyC`), because `RecentProgress3Part1.IsCSpace`
  and `RecentProgress2.HasPropertyC` are identical up to the formulation of pairwise disjointness.
* `TBE-OP-0411` (`ArhangelskiiZeroDimCompactProductHomogeneous`) is equivalent to `TBE-OP-0400`
  (`KunenEveryZdCompactumFactorOfHomogeneous`), because the empty space trivially witnesses the
  conclusion with `Y = PUnit`.
* `TBE-OP-0741` (`NyikosBoundedCardLocallyCompactFcCc`) is equivalent to the negation of
  `TBE-OP-0589` (`PearlA12FirstCountableLocallyCompactCCArbitrarilyLarge`), because boundedness
  of cardinalities is the negation of having arbitrarily large cardinalities.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

open Set Topology
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv2

public section

private theorem hasPropertyC_iff_isCSpace {X : Type*} [TopologicalSpace X] :
    RecentProgress2.HasPropertyC X ↔ RecentProgress3Part1.IsCSpace X := by
  constructor
  · intro h 𝒰 h𝒰
    obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
    refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ⟨(h𝒱 n).1 V hV, (h𝒱 n).2.1 V hV⟩, ?_⟩, hcov⟩
    intro U hU V hV hne
    exact (h𝒱 n).2.2 (show (⟨U, hU⟩ : 𝒱 n) ≠ ⟨V, hV⟩ from
      fun heq ↦ hne (congrArg Subtype.val heq))
  · intro h 𝒰 h𝒰
    obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
    refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ((h𝒱 n).1 V hV).1,
      fun V hV ↦ ((h𝒱 n).1 V hV).2, ?_⟩, hcov⟩
    intro V₁ V₂ hne
    exact (h𝒱 n).2 V₁.property V₂.property fun heq ↦ hne (Subtype.ext heq)

/-- `TBE-OP-0091` is equivalent to `TBE-OP-0090`. -/
theorem op0091_iff_op0090 :
    RecentProgress3Part1.WeaklyInfiniteDimCompactMetricIsCSpace ↔
      RecentProgress2.PolTorunczykWeaklyInfiniteDimCompactHasPropertyC := by
  constructor
  · intro h X _ hC hM hW
    exact hasPropertyC_iff_isCSpace.mpr (h X hC hM hW)
  · intro h X _ hC hM hW
    exact hasPropertyC_iff_isCSpace.mp (h X hC hM hW)

/-- `TBE-OP-0411` is equivalent to `TBE-OP-0400`. -/
theorem op0411_iff_op0400 :
    QagtPartQ2.ArhangelskiiZeroDimCompactProductHomogeneous ↔
      Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous := by
  constructor
  · intro h X _ _ hC hT hZ
    exact h X hC hT hZ
  · intro h X _ hC hT hZ
    by_cases hne : Nonempty X
    · exact h X hne hC hT hZ
    · refine ⟨PUnit, inferInstance, ⟨PUnit.unit⟩, inferInstance, inferInstance, ?_⟩
      intro x _
      exact (hne ⟨x.1⟩).elim

/-- `TBE-OP-0741` is equivalent to the negation of `TBE-OP-0589`. -/
theorem op0741_iff_not_op0589 :
    Opit2Ch18To37.NyikosBoundedCardLocallyCompactFcCc ↔
      ¬PearlTopologyProceedings1.PearlA12FirstCountableLocallyCompactCCArbitrarilyLarge := by
  constructor
  · rintro ⟨κ, hκ⟩ hP
    obtain ⟨X, _, hT2, hFC, hLC, hCC, hcard⟩ := hP (Order.succ κ)
    exact (Order.lt_succ κ).not_ge (hcard.trans (hκ X hT2 hLC hFC hCC))
  · intro hP
    by_contra hN
    apply hP
    intro κ
    have h1 : ¬∀ (X : Type) [TopologicalSpace X],
        T2Space X → LocallyCompactSpace X → FirstCountableTopology X →
        CountablyCompactSpace X → #X ≤ κ := fun h ↦ hN ⟨κ, h⟩
    push Not at h1
    obtain ⟨X, inst, hT2, hLC, hFC, hCC, hlt⟩ := h1
    exact ⟨X, inst, hT2, hFC, hLC, hCC, hlt.le⟩

end

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv2

end _Consolidated_005

-- Source: AgyProfilesEquiv3.lean
section _Consolidated_006

/-!
# Exact and negated equivalences across 24 duplicate open problem pairs

This module proves 24 logical equivalences (direct and negated) between independently recorded
open problems in the catalogue:

* 6 A-tier pairs (`TBE-OP-0148 ↔ TBE-OP-0048`, `TBE-OP-0278 ↔ ¬TBE-OP-0130`,
  `TBE-OP-0294 ↔ ¬TBE-OP-0195`, `TBE-OP-0789 ↔ TBE-OP-0195`,
  `TBE-OP-0712 ↔ ¬TBE-OP-0707`, `TBE-OP-0929 ↔ TBE-OP-0720`);
* 18 B-tier pairs (`TBE-OP-1017 ↔ TBE-OP-0400`, `TBE-OP-1999 ↔ TBE-OP-0315`,
  `TBE-OP-2921 ↔ TBE-OP-0337`, `TBE-OP-1569 ↔ ¬TBE-OP-0451`, `TBE-OP-0969 ↔ TBE-OP-0739`,
  `TBE-OP-1263 ↔ TBE-OP-0779`, `TBE-OP-2928 ↔ TBE-OP-0916`, `TBE-OP-2538 ↔ TBE-OP-0976`,
  `TBE-OP-4409 ↔ TBE-OP-2846`, `TBE-OP-3839 ↔ ¬TBE-OP-1042`, `TBE-OP-1866 ↔ TBE-OP-1094`,
  `TBE-OP-2927 ↔ TBE-OP-1206`, `TBE-OP-1868 ↔ TBE-OP-1449`, `TBE-OP-3479 ↔ TBE-OP-1802`,
  `TBE-OP-2488 ↔ TBE-OP-2080`, `TBE-OP-3638 ↔ TBE-OP-2495`, `TBE-OP-3692 ↔ TBE-OP-2691`,
  `TBE-OP-3851 ↔ TBE-OP-3460`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv3

private theorem compactSpace_betaNatRemainder : CompactSpace BetaNatRemainder := by
  have hcl : IsClosed {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} := by
    have hEq : {u : Ultrafilter ℕ | SetTheory.IsFreeUltrafilter u} =
        ⋂ n : ℕ, {u : Ultrafilter ℕ | {n}ᶜ ∈ u} := by
      ext u
      simp only [mem_ofPred_eq, mem_iInter, SetTheory.IsFreeUltrafilter,
        le_cofinite_iff_compl_singleton_mem, Ultrafilter.mem_coe]
    rw [hEq]
    exact isClosed_iInter fun n ↦ ultrafilter_isClosed_basic _
  exact isCompact_iff_compactSpace.mp hcl.isCompact

private theorem smallInductiveDimLe_of_largeInductiveDimLe :
    ∀ (n : ℕ) {X : Type*} [TopologicalSpace X] [T1Space X],
      LargeInductiveDimLe n X → SmallInductiveDimLe n X
  | 0, _, _, _, h => fun x U hU hx ↦ by
    obtain ⟨V, hV, hsub, hVU, hfr⟩ :=
      h {x} U isClosed_singleton hU (singleton_subset_iff.mpr hx)
    exact ⟨V, hV, hsub (mem_singleton x), hVU, hfr⟩
  | n + 1, _, _, _, h => fun x U hU hx ↦ by
    obtain ⟨V, hV, hsub, hVU, hfr⟩ :=
      h {x} U isClosed_singleton hU (singleton_subset_iff.mpr hx)
    exact ⟨V, hV, hsub (mem_singleton x), hVU, smallInductiveDimLe_of_largeInductiveDimLe n hfr⟩

private theorem isHomogeneousSpace_of_homeomorph {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] (e : X ≃ₜ Y) (h : IsHomogeneousSpace X) :
    IsHomogeneousSpace Y := by
  intro y₁ y₂
  obtain ⟨φ, hφ⟩ := h (e.symm y₁) (e.symm y₂)
  exact ⟨e.symm.trans (φ.trans e), by simp [hφ]⟩

private noncomputable def stoneCechNatHomeomorph : Ultrafilter ℕ ≃ₜ StoneCech ℕ where
  toFun := Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ)
  invFun := stoneCechExtend (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ)))
  left_inv := by
    have hcomp :
        (stoneCechExtend (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ)))) ∘
          Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ) = id := by
      apply denseRange_pure.equalizer
        ((continuous_stoneCechExtend _).comp (continuous_ultrafilter_extend _)) continuous_id
      funext n
      change stoneCechExtend _ (Ultrafilter.extend stoneCechUnit (pure n)) = pure n
      rw [ultrafilter_extend_pure]
      exact congrFun (stoneCechExtend_extends _) n
    exact congrFun hcomp
  right_inv := by
    have hcomp :
        Ultrafilter.extend (stoneCechUnit : ℕ → StoneCech ℕ) ∘
          stoneCechExtend (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ))) = id :=
      by
      apply denseRange_stoneCechUnit.equalizer
        ((continuous_ultrafilter_extend _).comp (continuous_stoneCechExtend _)) continuous_id
      funext n
      change Ultrafilter.extend stoneCechUnit (stoneCechExtend _ (stoneCechUnit n)) =
        stoneCechUnit n
      have h1 : stoneCechExtend
          (continuous_of_discreteTopology (f := (pure : ℕ → Ultrafilter ℕ)))
          (stoneCechUnit n) = pure n :=
        congrFun (stoneCechExtend_extends _) n
      rw [h1, ultrafilter_extend_pure]
    exact congrFun hcomp
  continuous_toFun := continuous_ultrafilter_extend _
  continuous_invFun := continuous_stoneCechExtend _

private theorem isCoveringMap_opit_iff_pearl {X Y : Type*}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Opit1GeneralContinuaAlgCp.IsCoveringMap f ↔ PearlTopologyProceedings2.IsCoveringMap f := by
  constructor
  · rintro ⟨hfC, hfS, hloc⟩
    refine ⟨hfC, hfS, fun y ↦ ?_⟩
    obtain ⟨U, F, _, hU, hyU, hFdisc, h, hh⟩ := hloc y
    let V : F → Set X := fun i ↦ Subtype.val '' (h ⁻¹' (univ ×ˢ {i}))
    have hVopen : ∀ i, IsOpen (V i) := fun i ↦ by
      have hpre : IsOpen (h ⁻¹' (univ ×ˢ ({i} : Set F))) :=
        (isOpen_univ.prod (isOpen_discrete {i})).preimage h.continuous
      exact (hU.preimage hfC).isOpenMap_subtypeVal _ hpre
    have hVdisj : Pairwise fun i j ↦ Disjoint (V i) (V j) := by
      intro i j hij
      rw [Set.disjoint_left]
      rintro x ⟨⟨x₁, hx₁⟩, hx₁h, rfl⟩ ⟨⟨x₂, hx₂⟩, hx₂h, hEq⟩
      have hsub : (⟨x₁, hx₁⟩ : f ⁻¹' U) = ⟨x₂, hx₂⟩ := Subtype.ext hEq.symm
      rw [hsub] at hx₁h
      exact hij ((mem_singleton_iff.mp hx₁h.2).symm.trans (mem_singleton_iff.mp hx₂h.2))
    have hVcov : f ⁻¹' U = ⋃ i, V i := by
      ext x
      constructor
      · intro hx
        refine mem_iUnion.mpr ⟨(h ⟨x, hx⟩).2, ⟨x, hx⟩, ⟨trivial, rfl⟩, rfl⟩
      · intro hx
        obtain ⟨i, ⟨y, hy⟩, _, rfl⟩ := mem_iUnion.mp hx
        exact hy
    refine ⟨U, hU, hyU, F, V, hVopen, hVdisj, hVcov, fun i ↦ ?_⟩
    have hsubV : V i ⊆ f ⁻¹' U := by rw [hVcov]; exact subset_iUnion V i
    refine ⟨{
      toFun := fun x ↦ (h ⟨x.val, hsubV x.property⟩).1
      invFun := fun u ↦ ⟨(h.symm (u, i)).val, h.symm (u, i), by simp, rfl⟩
      left_inv := fun ⟨x, hx⟩ ↦ by
        obtain ⟨⟨z, hz⟩, hzh, rfl⟩ := hx
        have hi : (h ⟨z, hz⟩).2 = i := mem_singleton_iff.mp hzh.2
        apply Subtype.ext
        change (h.symm ((h ⟨z, hz⟩).1, i)).val = z
        rw [← hi]
        exact congrArg Subtype.val (h.symm_apply_apply ⟨z, hz⟩)
      right_inv := fun u ↦ by
        change (h (h.symm (u, i))).1 = u
        simp only [Homeomorph.apply_symm_apply]
      continuous_toFun := continuous_fst.comp (h.continuous.comp (continuous_inclusion hsubV))
      continuous_invFun := Continuous.subtype_mk
        (continuous_subtypeVal.comp
          (h.symm.continuous.comp (continuous_id.prodMk continuous_const)))
        _ }, fun x ↦ hh ⟨x.val, hsubV x.property⟩⟩
  · rintro ⟨hfC, hfS, hloc⟩
    refine ⟨hfC, hfS, fun y ↦ ?_⟩
    obtain ⟨U, hU, hyU, ι, V, hVopen, hVdisj, hVcov, hhomeo⟩ := hloc y
    choose hi hhi using hhomeo
    let : TopologicalSpace ι := ⊥
    have : DiscreteTopology ι := ⟨rfl⟩
    have hmem : ∀ x : f ⁻¹' U, ∃ i, x.val ∈ V i := fun x ↦
      mem_iUnion.mp (hVcov ▸ x.property)
    choose idx hidx using hmem
    have hidx_eq : ∀ (x : f ⁻¹' U) (i : ι), x.val ∈ V i → idx x = i := fun x i hxi ↦ by
      by_contra hne
      exact Set.disjoint_left.mp (hVdisj hne) (hidx x) hxi
    let toF : ↥(f ⁻¹' U) → ↥U × ι := fun x ↦ (hi (idx x) ⟨x.val, hidx x⟩, idx x)
    let invF : ↥U × ι → ↥(f ⁻¹' U) := fun p ↦
      ⟨((hi p.2).symm p.1).val, by
        rw [hVcov]; exact mem_iUnion.mpr ⟨p.2, ((hi p.2).symm p.1).property⟩⟩
    have htoCont : Continuous toF := by
      rw [continuous_iff_continuousAt]
      intro x
      let i := idx x
      let W : Set ↥(f ⁻¹' U) := Subtype.val ⁻¹' V i
      have hWopen : IsOpen W := (hVopen i).preimage continuous_subtypeVal
      have hxW : x ∈ W := hidx x
      have hcont_i : Continuous (fun z : ↥(V i) ↦ (hi i z, i)) :=
        (hi i).continuous.prodMk continuous_const
      have hcontW : ContinuousOn toF W := by
        let emb : W → ↥(V i) := fun z ↦ ⟨z.val.val, z.property⟩
        have hemb : Continuous emb :=
          (continuous_subtypeVal.comp continuous_subtypeVal).subtype_mk _
        rw [continuousOn_iff_continuous_domRestrict]
        have hEqW : W.domRestrict toF = (fun z : ↥(V i) ↦ (hi i z, i)) ∘ emb := by
          funext ⟨z, hz⟩
          dsimp only [domRestrict_apply, Function.comp_apply, emb, toF]
          have hzi : idx z = i := hidx_eq z i hz
          refine Prod.ext ?_ hzi
          generalize_proofs hpf
          revert hpf
          rw [hzi]
          intro hpf
          rfl
        rw [hEqW]
        exact hcont_i.comp hemb
      exact hcontW.continuousAt (hWopen.mem_nhds hxW)
    have hinvCont : Continuous invF := by
      rw [continuous_iff_continuousAt]
      rintro ⟨u, i⟩
      have hopen : IsOpen ((univ : Set ↥U) ×ˢ ({i} : Set ι)) :=
        isOpen_univ.prod (isOpen_discrete {i})
      have hcont_i : Continuous (fun p : ↥U × ι ↦
          (⟨((hi i).symm p.1).val, by
            rw [hVcov]; exact mem_iUnion.mpr ⟨i, ((hi i).symm p.1).property⟩⟩ : ↥(f ⁻¹' U))) :=
        Continuous.subtype_mk
          (continuous_subtypeVal.comp ((hi i).symm.continuous.comp continuous_fst)) _
      refine hcont_i.continuousAt.congr ?_
      filter_upwards [hopen.mem_nhds ⟨trivial, rfl⟩] with p hp
      have hpi : p.2 = i := mem_singleton_iff.mp hp.2
      cases hpi
      rfl
    refine ⟨U, ι, inferInstance, hU, hyU, inferInstance,
      { toFun := toF
        invFun := invF
        left_inv := fun x ↦ by
          apply Subtype.ext
          change ((hi (idx x)).symm (hi (idx x) ⟨x.val, hidx x⟩)).val = x.val
          rw [(hi (idx x)).symm_apply_apply]
        right_inv := fun ⟨u, i⟩ ↦ by
          have hmemV : (invF (u, i)).val ∈ V i := ((hi i).symm u).property
          have hidx' : idx (invF (u, i)) = i := hidx_eq _ i hmemV
          refine Prod.ext ?_ hidx'
          dsimp only [toF]
          generalize_proofs hpf
          revert hpf
          rw [hidx']
          intro hpf
          exact (hi i).apply_symm_apply u
        continuous_toFun := htoCont
        continuous_invFun := hinvCont },
      fun x ↦ hhi (idx x) ⟨x.val, hidx x⟩⟩

private theorem isInverselyCompact_pearl_iff_opit {X : Type} [TopologicalSpace X] :
    PearlTopologyProceedings2.IsInverselyCompact X ↔ Opit2Ch57To70.IsInverselyCompact X := by
  classical
  constructor
  · intro h ℱ hFcl hfin
    by_contra hempty
    have hcov : ⋃₀ (compl '' ℱ) = univ := by
      ext x
      simp only [mem_sUnion, mem_image, mem_univ, iff_true]
      by_contra hall
      push Not at hall
      exact hempty ⟨x, fun F hF ↦ not_not.mp (hall Fᶜ ⟨F, hF, rfl⟩)⟩
    obtain ⟨p, hp, Ffin, hFsub, hFcov⟩ := h (compl '' ℱ)
      (by rintro _ ⟨F, hF, rfl⟩; exact (hFcl F hF).isOpen_compl) hcov
    let A : Set (Set X) := {K | K ∈ ℱ ∧ Kᶜ ∈ Ffin ∧ p Kᶜ = Kᶜ}
    let B : Set (Set X) := {K | K ∈ ℱ ∧ Kᶜ ∈ Ffin ∧ p Kᶜ ≠ Kᶜ}
    have hAfin : A.Finite := (Ffin.finite_toSet.image compl).subset fun K hK ↦
      ⟨Kᶜ, hK.2.1, compl_compl K⟩
    have hBfin : B.Finite := (Ffin.finite_toSet.image compl).subset fun K hK ↦
      ⟨Kᶜ, hK.2.1, compl_compl K⟩
    have hdisj : Disjoint A B := Set.disjoint_left.mpr fun _ hA hB ↦ hB.2.2 hA.2.2
    obtain ⟨x, hxA, hxB⟩ := hfin A B hAfin hBfin (fun _ h ↦ h.1) (fun _ h ↦ h.1) hdisj
    have hxU : x ∈ ⋃ U ∈ Ffin, p U := hFcov ▸ mem_univ x
    obtain ⟨U, hUF, hxp⟩ := mem_iUnion₂.mp hxU
    obtain ⟨K, hKF, rfl⟩ := hFsub U hUF
    by_cases hpK : p Kᶜ = Kᶜ
    · have hxK : x ∈ K := mem_iInter₂.mp hxA K ⟨hKF, hUF, hpK⟩
      rw [hpK] at hxp
      exact hxp hxK
    · have hpK' : p Kᶜ = K := by
        rcases hp Kᶜ ⟨K, hKF, rfl⟩ with h1 | h2
        · exact (hpK h1).elim
        · simpa only [compl_compl] using h2
      have hxKc : x ∈ Kᶜ := mem_iInter₂.mp hxB K ⟨hKF, hUF, hpK⟩
      rw [hpK'] at hxp
      exact hxKc hxp
  · intro h 𝒰 hUopen hUcov
    let ℱ : Set (Set X) := compl '' 𝒰
    have hFcl : ∀ F ∈ ℱ, IsClosed F := by
      rintro _ ⟨U, hU, rfl⟩; exact (hUopen U hU).isClosed_compl
    have hInter : ¬(⋂₀ ℱ).Nonempty := by
      rintro ⟨x, hx⟩
      have hxU : x ∈ ⋃₀ 𝒰 := hUcov ▸ mem_univ x
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.mp hxU
      exact hx Uᶜ ⟨U, hU, rfl⟩ hxU
    have hnot : ¬∀ A B : Set (Set X), A.Finite → B.Finite → A ⊆ ℱ → B ⊆ ℱ →
        Disjoint A B → ((⋂ F ∈ A, F) ∩ (⋂ G ∈ B, Gᶜ)).Nonempty :=
      fun hall ↦ hInter (h ℱ hFcl hall)
    push Not at hnot
    obtain ⟨A, B, hAfin, hBfin, hAsub, hBsub, hdisj, hempty⟩ := hnot
    let p : Set X → Set X := fun U ↦ if Uᶜ ∈ A then U else Uᶜ
    refine ⟨p, fun U _ ↦ by dsimp only [p]; split_ifs <;> simp,
      (hAfin.union hBfin).image compl |>.toFinset, ?_, ?_⟩
    · intro U hU
      rw [Set.Finite.mem_toFinset] at hU
      obtain ⟨K, hK, rfl⟩ := hU
      rcases hK with hKA | hKB
      · obtain ⟨V, hV, hVK⟩ := hAsub hKA
        rw [← hVK, compl_compl]
        exact hV
      · obtain ⟨V, hV, hVK⟩ := hBsub hKB
        rw [← hVK, compl_compl]
        exact hV
    · ext x
      simp only [mem_iUnion, mem_univ, iff_true]
      by_contra hall
      push Not at hall
      have hxA : x ∈ ⋂ F ∈ A, F := mem_iInter₂.mpr fun K hK ↦ by
        have hmem : Kᶜ ∈ ((hAfin.union hBfin).image compl).toFinset := by
          rw [Set.Finite.mem_toFinset]
          exact ⟨K, Or.inl hK, rfl⟩
        have hnotx := hall Kᶜ hmem
        simp only [p, compl_compl, hK, ↓reduceIte] at hnotx
        exact not_not.mp hnotx
      have hxB : x ∈ ⋂ G ∈ B, Gᶜ := mem_iInter₂.mpr fun K hK ↦ by
        have hmem : Kᶜ ∈ ((hAfin.union hBfin).image compl).toFinset := by
          rw [Set.Finite.mem_toFinset]
          exact ⟨K, Or.inr hK, rfl⟩
        have hnotx := hall Kᶜ hmem
        have hnotA : K ∉ A := Set.disjoint_right.mp hdisj hK
        simp only [p, compl_compl, hnotA, ↓reduceIte] at hnotx
        exact hnotx
      have hne : ((⋂ F ∈ A, F) ∩ (⋂ G ∈ B, Gᶜ)).Nonempty := ⟨x, hxA, hxB⟩
      rw [hempty] at hne
      exact not_nonempty_empty hne

private theorem isWeaklyPerfectSpace_rp2_iff_opit {X : Type*} [TopologicalSpace X] :
    RecentProgress2.IsWeaklyPerfectSpace X ↔ Opit2Ch01To17.IsWeaklyPerfectSpace X := by
  constructor
  · intro h F hF
    obtain ⟨G, hG, hGF, hFG⟩ := h F hF
    exact ⟨G, hG, hGF, Subset.antisymm (hF.closure_subset_iff.mpr hGF) hFG⟩
  · intro h F hF
    obtain ⟨G, hG, hGF, hEq⟩ := h F hF
    exact ⟨G, hG, hGF, hEq.ge⟩

public section

/-- `TBE-OP-0148` is equivalent to `TBE-OP-0048`. -/
theorem op0148_iff_op0048 :
    PearlTopologyProceedings2.ArhangelskiiP26ChImpliesCompactCountablyTightNotSequential ↔
      PearlTopologyProceedings1.PearlClassic6ChImpliesCompactCtNonSequential :=
  Iff.rfl

/-- `TBE-OP-0278` is equivalent to the negation of `TBE-OP-0130`. -/
theorem op0278_iff_not_op0130 :
    BetaNatAndUltrafilters.ZfcNonseparableExtremallyDisconnectedImageBetaNatRemainder ↔
      ¬SetTheoreticFlagship.DowExtremallyDisconnectedImageBetaNat := by
  constructor
  · rintro ⟨Y, _, _, hT2, hED, hNS, hf⟩ hDow
    exact hNS (hDow Y hT2 hED hf)
  · intro hNot
    have h1 : ¬∀ (X : Type) [TopologicalSpace X], T2Space X → ExtremallyDisconnected X →
        (∃ f : BetaNatRemainder → X, Continuous f ∧ Function.Surjective f) →
        SeparableSpace X := hNot
    push Not at h1
    obtain ⟨Y, inst, hT2, hED, ⟨f, hfC, hfS⟩, hNS⟩ := h1
    have : CompactSpace BetaNatRemainder := compactSpace_betaNatRemainder
    have hC : CompactSpace Y :=
      ⟨by rw [← hfS.range_eq]; exact isCompact_range hfC⟩
    exact ⟨Y, inst, hC, hT2, hED, hNS, f, hfC, hfS⟩

/-- `TBE-OP-0294` is equivalent to the negation of `TBE-OP-0195`. -/
theorem op0294_iff_not_op0195 :
    QagtPartQ2.ArhangelskiiBetaNatImageOfHomogeneous ↔
      ¬PearlTopologyProceedings1.PearlC03CompactMappingOntoBetaNatNonHomogeneous := by
  let e := stoneCechNatHomeomorph
  constructor
  · rintro ⟨H, _, f, hC, hT2, hHom, hfC, hfS⟩ hNot
    exact hNot H hC hT2
      ⟨e.symm ∘ f, e.symm.continuous.comp hfC, e.symm.surjective.comp hfS⟩ hHom
  · intro hNot
    have h1 : ¬∀ (X : Type) [TopologicalSpace X], CompactSpace X → T2Space X →
        (∃ f : X → Ultrafilter ℕ, Continuous f ∧ Function.Surjective f) →
        ¬IsHomogeneousSpace X := hNot
    push Not at h1
    obtain ⟨H, inst, hC, hT2, ⟨f, hfC, hfS⟩, hHom⟩ := h1
    exact ⟨H, inst, e ∘ f, hC, hT2, hHom, e.continuous.comp hfC, e.surjective.comp hfS⟩

/-- `TBE-OP-0789` is equivalent to `TBE-OP-0195`. -/
theorem op0789_iff_op0195 :
    PearlTopologyProceedings2.RudinD23CompactMappingOntoBetaNatNonhomogeneous ↔
      PearlTopologyProceedings1.PearlC03CompactMappingOntoBetaNatNonHomogeneous := by
  let e := stoneCechNatHomeomorph
  constructor
  · intro h X _ hC hT2 ⟨f, hfC, hfS⟩
    exact h X hC hT2 ⟨e ∘ f, e.continuous.comp hfC, e.surjective.comp hfS⟩
  · intro h X _ hC hT2 ⟨f, hfC, hfS⟩
    exact h X hC hT2 ⟨e.symm ∘ f, e.symm.continuous.comp hfC, e.symm.surjective.comp hfS⟩

/-- `TBE-OP-0712` is equivalent to the negation of `TBE-OP-0707`. -/
theorem op0712_iff_not_op0707 :
    Opit2Ch57To70.PasynkovHomogeneousCompactIndEqLargeInd ↔
      ¬Opit1GeneralContinuaAlgCp.PolHomogeneousCompactIndEqLargeInd := by
  constructor
  · rintro h ⟨X, _, n, hC, hT2, hHom, hind, hInd⟩
    exact hInd ((h X hC hT2 hHom n).mp hind)
  · intro hNot X _ hC hT2 hHom n
    constructor
    · intro hind
      by_contra hInd
      exact hNot ⟨X, inferInstance, n, hC, hT2, hHom, hind, hInd⟩
    · exact smallInductiveDimLe_of_largeInductiveDimLe n

/-- `TBE-OP-0929` is equivalent to `TBE-OP-0720`. -/
theorem op0929_iff_op0720 :
    Opit1GeneralContinuaAlgCp.RogersTypeTwoCurveInverseLimitMengerCoverings ↔
      PearlTopologyProceedings2.Lewis88RogersTypeTwoCurveInverseLimitMengerCoveringMaps := by
  constructor
  · intro h X _ hT
    obtain ⟨f, hf, hEq⟩ := h X hT
    exact ⟨f, fun n ↦ isCoveringMap_opit_iff_pearl.mp (hf n), hEq⟩
  · intro h X _ hT
    obtain ⟨f, hf, hEq⟩ := h X hT
    exact ⟨f, fun n ↦ isCoveringMap_opit_iff_pearl.mpr (hf n), hEq⟩

/-- `TBE-OP-1017` is equivalent to `TBE-OP-0400`. -/
theorem op1017_iff_op0400 :
    PearlTopologyProceedings1.PearlH36ZeroDimCompactProductFactorHomogeneous ↔
      Opit1GeneralContinuaAlgCp.KunenEveryZdCompactumFactorOfHomogeneous := by
  constructor
  · intro h X _ _ hC hT2 hZD
    obtain ⟨Y, inst, hne, hCY, hT2Y, hHom⟩ := h X hC hT2 hZD
    exact ⟨Y, inst, hne, hCY, hT2Y,
      isHomogeneousSpace_of_homeomorph (Homeomorph.prodComm Y X) hHom⟩
  · intro h Y _ hC hT2 hZD
    by_cases hne : Nonempty Y
    · obtain ⟨X, inst, hneX, hCX, hT2X, hHom⟩ := h Y hne hC hT2 hZD
      exact ⟨X, inst, hneX, hCX, hT2X,
        isHomogeneousSpace_of_homeomorph (Homeomorph.prodComm Y X) hHom⟩
    · refine ⟨PUnit, inferInstance, ⟨PUnit.unit⟩, inferInstance, inferInstance, ?_⟩
      intro x _
      exact (hne ⟨x.2⟩).elim

/-- `TBE-OP-1999` is equivalent to `TBE-OP-0315`. -/
theorem op1999_iff_op0315 :
    RecentProgress2.TkachenkoContinuousHomImageRFactorizableIsRFactorizable ↔
      ArhangelskiiTkachenkoGroups2.HomomorphicImageRFactorizableGroupRFactorizable :=
  Iff.rfl

/-- `TBE-OP-2921` is equivalent to `TBE-OP-0337`. -/
theorem op2921_iff_op0337 :
    PearlTopologyProceedings2.Lewis112RogersWeakChainabilityIsWhitneyProperty ↔
      HoustonAndNadlerContinua.KatoWeakChainabilityIsWhitneyProperty :=
  ⟨fun h X _ μ hWC hW t ht hex ↦ h X μ t hWC hW ht hex,
   fun h X _ μ t hWC hW ht hex ↦ h X μ hWC hW t ht hex⟩

/-- `TBE-OP-1569` is equivalent to the negation of `TBE-OP-0451`. -/
theorem op1569_iff_not_op0451 :
    RecentProgress2.ArhangelskiiZfcNonmetrizableRaikovCompleteFrechetGroup ↔
      ¬ArhangelskiiTkachenkoGroups1.At361RaikovCompleteFrechetGroupMetrizable := by
  constructor
  · rintro ⟨G, _, _, hRC, hFU, hNM⟩ hAll
    exact hNM (hAll G hRC hFU)
  · intro hNot
    have h1 : ¬∀ (G : Type) [Group G] [TopologicalSpace G],
        IsRaikovCompleteGroup G → FrechetUrysohnSpace G → MetrizableSpace G := hNot
    push Not at h1
    exact h1

/-- `TBE-OP-0969` is equivalent to `TBE-OP-0739`. -/
theorem op0969_iff_op0739 :
    PearlTopologyProceedings2.OxfordArhangelskiiDiscretelyLindelofLocallyCompactIsLindelof ↔
      Opit2Ch18To37.ArhangelskiiLocallyCompactDiscretelyLindelofIsLindelof :=
  ⟨fun h X _ hT2 hLC hDL ↦ h X hLC hT2 hDL,
   fun h X _ hLC hT2 hDL ↦ h X hT2 hLC hDL⟩

/-- `TBE-OP-1263` is equivalent to `TBE-OP-0779`. -/
theorem op1263_iff_op0779 :
    Opit1SetTheoretic.VaughanVanDouwenCompactCClosedSequential ↔
      EncyclopediaAndHandbook.IsmailNyikosCountablyCompactClosedEquivSequentialZfc :=
  Iff.rfl

/-- `TBE-OP-2928` is equivalent to `TBE-OP-0916`. -/
theorem op2928_iff_op0916 :
    PearlTopologyProceedings2.Lewis13OpenImageOfCircleLikeIsChainableOrCircleLike ↔
      HoustonAndNadlerContinua.FugateOpenImageCircleLikeIsCircleOrArcLike :=
  ⟨fun h X Y _ _ f hCL hMC hfC hfO hfS ↦ (h X Y f hCL hMC hfC hfO hfS).symm,
   fun h X Y _ _ f hCL hMC hfC hfO hfS ↦ (h X Y f hCL hMC hfC hfO hfS).symm⟩

/-- `TBE-OP-2538` is equivalent to `TBE-OP-0976`. -/
theorem op2538_iff_op0976 :
    CardinalInvariantsAndPartitions.FirstCountablePointCountableBaseReflection ↔
      SetTheoreticFlagship.BaloghPointCountableBaseReflection :=
  Iff.rfl

/-- `TBE-OP-4409` is equivalent to `TBE-OP-2846`. -/
theorem op4409_iff_op2846 :
    ArhangelskiiTkachenkoGroups2.ArbitraryProductBoundedSetsParatopologicalGroups ↔
      QagtPartQ1.SanchisParatopGroupProductBoundedSubsets :=
  ⟨fun h ι G _ _ B hB ↦ h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩,
   fun h ι G _ _ B hB ↦ h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩⟩

/-- `TBE-OP-3839` is equivalent to the negation of `TBE-OP-1042`. -/
theorem op3839_iff_not_op1042 :
    PearlTopologyProceedings2.OxfordMatveev5HausdorffInverselyCompactNotCompact ↔
      ¬Opit2Ch57To70.GeorgeMasonHausdorffInverselyCompactIsCompact := by
  constructor
  · rintro ⟨X, _, hT2, hIC, hNC⟩ hAll
    exact hNC (hAll X hT2 (isInverselyCompact_pearl_iff_opit.mp hIC))
  · intro hNot
    have h1 : ¬∀ (X : Type) [TopologicalSpace X],
        T2Space X → Opit2Ch57To70.IsInverselyCompact X → CompactSpace X := hNot
    push Not at h1
    obtain ⟨X, inst, hT2, hIC, hNC⟩ := h1
    exact ⟨X, inst, hT2, isInverselyCompact_pearl_iff_opit.mpr hIC, hNC⟩

/-- `TBE-OP-1866` is equivalent to `TBE-OP-1094`. -/
theorem op1866_iff_op1094 :
    Opit1MobiOrderedCpMauldin.CountableTightnessClosedInCountablyTightTvs ↔
      TkachukCpOpenProblems.CountablyTightClosedEmbedsInCountablyTightTvs :=
  Iff.rfl

/-- `TBE-OP-2927` is equivalent to `TBE-OP-1206`. -/
theorem op2927_iff_op1206 :
    PearlTopologyProceedings2.Lewis136BellamyPlanarHiEmbedsTwoPseudoArcs ↔
      Opit2Ch18To37.BellamyPlanarHiEmbedsProductTwoPseudoArcs :=
  ⟨fun h X _ hMC hHI hP ↦ h X hMC hP hHI,
   fun h X _ hMC hP hHI ↦ h X hMC hHI hP⟩

/-- `TBE-OP-1868` is equivalent to `TBE-OP-1449`. -/
theorem op1868_iff_op1449 :
    Opit1MobiOrderedCpMauldin.CountableTightnessEmbedsInCountablyTightTvs ↔
      TkachukCpOpenProblems.CountablyTightEmbedsInCountablyTightTvs :=
  Iff.rfl

/-- `TBE-OP-3479` is equivalent to `TBE-OP-1802`. -/
theorem op3479_iff_op1802 :
    PearlTopologyProceedings2.RudinF9NormalProductClassClosedUnderClosedMapsParacompactPSpace ↔
      EncyclopediaAndHandbook.RudinStarbirdClosedImageNormalProductParacompactP := by
  constructor
  · intro h X Y T _ _ _ f hT2X hT2Y hP hN hfC hfS hfCl
    have : NormalSpace (X × T) := hN
    have : NormalSpace (T × X) := (Homeomorph.prodComm T X).isClosedEmbedding.normalSpace
    have : NormalSpace (T × Y) := h T X Y f hP hT2X hT2Y inferInstance hfC hfCl hfS
    exact (Homeomorph.prodComm Y T).isClosedEmbedding.normalSpace
  · intro h X Y Z _ _ _ f hP hT2Y hT2Z hN hfC hfCl hfS
    have : NormalSpace (X × Y) := hN
    have : NormalSpace (Y × X) := (Homeomorph.prodComm Y X).isClosedEmbedding.normalSpace
    have : NormalSpace (Z × X) := h Y Z X f hT2Y hT2Z hP inferInstance hfC hfS hfCl
    exact (Homeomorph.prodComm X Z).isClosedEmbedding.normalSpace

/-- `TBE-OP-2488` is equivalent to `TBE-OP-2080`. -/
theorem op2488_iff_op2080 :
    Opit2Ch18To37.CharatonikPrajsArForHereditarilyUnicoherentIsTreeLike ↔
      PearlTopologyProceedings2.PrajsArForHereditarilyUnicoherentIsTreeLike :=
  Iff.rfl

/-- `TBE-OP-3638` is equivalent to `TBE-OP-2495`. -/
theorem op3638_iff_op2495 :
    PearlTopologyProceedings2.Lewis100BellamyArcwiseConnectedHomogeneousSmallCircles ↔
      Opit2Ch18To37.LumArcwiseConnectedHomogeneousSmallSimpleClosedCurves :=
  ⟨fun h X _ hMC hHom hAC hNC ↦ h X hMC hAC hHom hNC,
   fun h X _ hMC hAC hHom hNC ↦ h X hMC hHom hAC hNC⟩

/-- `TBE-OP-3692` is equivalent to `TBE-OP-2691`. -/
theorem op3692_iff_op2691 :
    Opit1SetTheoretic.WatsonParaLindelofScreenableNormalParacompact ↔
      PearlTopologyProceedings2.NyikosSurveyWatson111ParaLindelofScreenableNormalParacompact :=
  ⟨fun h X _ hPL hSc hN hT1 ↦ h X hN hT1 hPL hSc,
   fun h X _ hN hT1 hPL hSc ↦ h X hPL hSc hN hT1⟩

/-- `TBE-OP-3851` is equivalent to `TBE-OP-3460`. -/
theorem op3851_iff_op3460 :
    RecentProgress2.BennettLutzerWeaklyPerfectGOHereditarilyWeaklyPerfect ↔
      Opit2Ch01To17.BennettHeathLutzerWeaklyPerfectGOHereditary :=
  ⟨fun h X _ hGO hWP Y ↦
      isWeaklyPerfectSpace_rp2_iff_opit.mp (h X Y hGO (isWeaklyPerfectSpace_rp2_iff_opit.mpr hWP)),
   fun h X _ Y hGO hWP ↦
      isWeaklyPerfectSpace_rp2_iff_opit.mpr (h X hGO (isWeaklyPerfectSpace_rp2_iff_opit.mp hWP) Y)⟩

end

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv3

end _Consolidated_006

-- Source: AgyProfilesEquiv4.lean
section _Consolidated_007

/-!
# Cross-file equivalences (batch 4)

This module proves five cross-file open-problem equivalences:

- `TBE-OP-0719` ↔ `TBE-OP-0170` (continuous plane decompositions into congruent copies of a
  continuum must be into pseudo-arcs);
- `TBE-OP-1058` ↔ `TBE-OP-0800` (Michael's codimension-1 nowhere-zero continuous selection);
- `TBE-OP-2558` ↔ `¬ TBE-OP-2151` (existence vs. non-existence of a maximal nowhere dense set in
  `ℕ*`);
- `TBE-OP-4276` ↔ `TBE-OP-1307` (connectedness of the subspace of weak P-points in the
  Stone–Čech remainders of `[0, 1)` and `[0, ∞)`, via `[0, 1) ≃ₜ [0, ∞)`);
- `TBE-OP-4666` ↔ `TBE-OP-3959` (arbitrary products of C-compact subsets in Tychonoff
  paratopological groups).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv4

open TopologyByExample.OpenProblems

/-- `TBE-OP-0719` is equivalent to `TBE-OP-0170`. -/
theorem op0719_iff_op0170 :
    PearlTopologyProceedings2.Lewis18ContinuousPlaneDecompositionCongruentElementsIsPseudoArc ↔
    HoustonAndNadlerContinua.KrasinkiewiczContinuousPlaneDecompositionMustBePseudoArc :=
  Iff.rfl

/-- `TBE-OP-1058` is equivalent to `TBE-OP-0800`. -/
theorem op1058_iff_op0800 :
    QagtPartQ2.GutevMichaelCodimensionOneZeroAvoidingSelection ↔
    Opit1GeneralContinuaAlgCp.MichaelSelectionCodimensionOneNonzero :=
  Iff.rfl

/-- `TBE-OP-2558` is equivalent to the negation of `TBE-OP-2151`. -/
theorem op2558_iff_not_op2151 :
    Opit1SetTheoretic.HartVanMillMaximalNowhereDenseBetaNatRemainder ↔
    ¬ Opit2Ch18To37.VekslerNowhereDenseOrderNoMaximalBetaNatRemainder := by
  unfold Opit1SetTheoretic.HartVanMillMaximalNowhereDenseBetaNatRemainder
    Opit2Ch18To37.VekslerNowhereDenseOrderNoMaximalBetaNatRemainder
  push Not
  rfl

/-- Homeomorphism between `[0, 1)` and `[0, ∞)` given by `x ↦ x / (1 - x)`. -/
noncomputable def icoZeroOneHomeomorphIciZero :
    ↥(Set.Ico (0 : ℝ) 1) ≃ₜ ↥(Set.Ici (0 : ℝ)) where
  toFun x := ⟨x.val / (1 - x.val),
    div_nonneg x.property.1 (sub_nonneg.mpr x.property.2.le)⟩
  invFun y := ⟨y.val / (1 + y.val),
    div_nonneg y.property (by have hy : (0 : ℝ) ≤ y.val := y.property; linarith),
    (div_lt_one (by have hy : (0 : ℝ) ≤ y.val := y.property; linarith)).mpr (by linarith)⟩
  left_inv x := by
    ext
    have hx : (1 : ℝ) - x.val ≠ 0 := ne_of_gt (sub_pos.mpr x.property.2)
    have h1 : 1 + x.val / (1 - x.val) ≠ 0 := by
      have hpos : 0 ≤ x.val / (1 - x.val) :=
        div_nonneg x.property.1 (sub_nonneg.mpr x.property.2.le)
      linarith
    field_simp [hx, h1]
    ring
  right_inv y := by
    ext
    have hy0 : (0 : ℝ) ≤ y.val := y.property
    have hy : (1 : ℝ) + y.val ≠ 0 := by linarith
    have h1 : 1 - y.val / (1 + y.val) ≠ 0 := by
      have hlt : y.val / (1 + y.val) < 1 :=
        (div_lt_one (by linarith)).mpr (by linarith)
      linarith
    field_simp [hy, h1]
    ring
  continuous_toFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_subtypeVal.div (continuous_const.sub continuous_subtypeVal) ?_
    intro x
    exact ne_of_gt (sub_pos.mpr x.property.2)
  continuous_invFun := by
    refine Continuous.subtype_mk ?_ _
    refine continuous_subtypeVal.div (continuous_const.add continuous_subtypeVal) ?_
    intro y
    have hy0 : (0 : ℝ) ≤ y.val := y.property
    linarith

/-- A homeomorphism `X ≃ₜ Y` induces a homeomorphism `StoneCech X ≃ₜ StoneCech Y`. -/
noncomputable def stoneCechHomeomorph {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : StoneCech X ≃ₜ StoneCech Y where
  toFun := stoneCechExtend (continuous_stoneCechUnit.comp e.continuous)
  invFun := stoneCechExtend (continuous_stoneCechUnit.comp e.symm.continuous)
  left_inv := by
    intro p
    have hcomp :
        (stoneCechExtend (continuous_stoneCechUnit.comp e.symm.continuous) ∘
          stoneCechExtend (continuous_stoneCechUnit.comp e.continuous)) = id := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_stoneCechExtend _).comp (continuous_stoneCechExtend _)) continuous_id ?_
      funext x
      simp only [Function.comp_apply, id_eq]
      have h1 := congrFun (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) x
      have h2 := congrFun
        (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.symm.continuous)) (e x)
      simp only [Function.comp_apply] at h1 h2
      rw [h1, h2, e.symm_apply_apply]
    exact congrFun hcomp p
  right_inv := by
    intro q
    have hcomp :
        (stoneCechExtend (continuous_stoneCechUnit.comp e.continuous) ∘
          stoneCechExtend (continuous_stoneCechUnit.comp e.symm.continuous)) = id := by
      refine denseRange_stoneCechUnit.equalizer
        ((continuous_stoneCechExtend _).comp (continuous_stoneCechExtend _)) continuous_id ?_
      funext y
      simp only [Function.comp_apply, id_eq]
      have h1 := congrFun
        (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.symm.continuous)) y
      have h2 := congrFun
        (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) (e.symm y)
      simp only [Function.comp_apply] at h1 h2
      rw [h1, h2, e.apply_symm_apply]
    exact congrFun hcomp q
  continuous_toFun := continuous_stoneCechExtend _
  continuous_invFun := continuous_stoneCechExtend _

private theorem stoneCechHomeomorph_mem_range {X Y : Type*} [TopologicalSpace X]
    [TopologicalSpace Y] (e : X ≃ₜ Y) (p : StoneCech X) :
    stoneCechHomeomorph e p ∈ range (stoneCechUnit : Y → StoneCech Y) ↔
    p ∈ range (stoneCechUnit : X → StoneCech X) := by
  constructor
  · rintro ⟨y, hy⟩
    refine ⟨e.symm y, ?_⟩
    apply (stoneCechHomeomorph e).injective
    have h1 := congrFun
      (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) (e.symm y)
    simp only [Function.comp_apply] at h1
    calc
      stoneCechHomeomorph e (stoneCechUnit (e.symm y))
          = stoneCechUnit (e (e.symm y)) := h1
      _ = stoneCechUnit y := by rw [e.apply_symm_apply]
      _ = stoneCechHomeomorph e p := hy
  · rintro ⟨x, rfl⟩
    refine ⟨e x, ?_⟩
    have h1 := congrFun (stoneCechExtend_extends (continuous_stoneCechUnit.comp e.continuous)) x
    simp only [Function.comp_apply] at h1
    exact h1.symm

/-- A homeomorphism preserves weak P-points. -/
private theorem isWeakPPoint_homeomorph_iff {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (x : X) : IsWeakPPoint (e x) ↔ IsWeakPPoint x := by
  constructor
  · intro h C hC hx hmem
    have hC' : (e '' C).Countable := hC.image e
    have hx' : e x ∉ e '' C := by
      rintro ⟨z, hz, heq⟩
      exact hx (e.injective heq ▸ hz)
    have hmem' : e x ∈ closure (e '' C) := by
      rw [← e.image_closure]
      exact ⟨x, hmem, rfl⟩
    exact h (e '' C) hC' hx' hmem'
  · intro h C hC hx hmem
    have hC' : (e.symm '' C).Countable := hC.image e.symm
    have hx' : x ∉ e.symm '' C := by
      rintro ⟨z, hz, heq⟩
      have : e x = z := by rw [← heq, e.apply_symm_apply]
      exact hx (this ▸ hz)
    have hmem' : x ∈ closure (e.symm '' C) := by
      rw [← e.symm.image_closure]
      exact ⟨e x, hmem, e.symm_apply_apply x⟩
    exact h (e.symm '' C) hC' hx' hmem'

/-- `TBE-OP-4276` is equivalent to `TBE-OP-1307`. -/
theorem op4276_iff_op1307 :
    PearlTopologyProceedings1.PearlP31WeakPPointsHalfOpenRemainderConnected ↔
    Opit2Ch57To70.GeorgeMasonWeakPPointsRayRemainderConnected := by
  unfold PearlTopologyProceedings1.PearlP31WeakPPointsHalfOpenRemainderConnected
    Opit2Ch57To70.GeorgeMasonWeakPPointsRayRemainderConnected
  dsimp only
  rw [isConnected_iff_connectedSpace]
  let eβ := stoneCechHomeomorph icoZeroOneHomeomorphIciZero
  let eRem :
      {p : StoneCech ↥(Set.Ico (0 : ℝ) 1) //
        p ∉ range (stoneCechUnit : ↥(Set.Ico (0 : ℝ) 1) → _)} ≃ₜ
      {p : StoneCech ↥(Set.Ici (0 : ℝ)) //
        p ∉ range (stoneCechUnit : ↥(Set.Ici (0 : ℝ)) → _)} :=
    { toFun := fun p ↦ ⟨eβ p.val, by
        rw [stoneCechHomeomorph_mem_range icoZeroOneHomeomorphIciZero]
        exact p.property⟩
      invFun := fun q ↦ ⟨eβ.symm q.val, by
        intro hmem
        apply q.property
        have := (stoneCechHomeomorph_mem_range icoZeroOneHomeomorphIciZero (eβ.symm q.val)).mpr hmem
        simpa only [mem_range, Subtype.exists, mem_Ici, Homeomorph.apply_symm_apply, eβ] using this⟩
      left_inv := fun p ↦ Subtype.ext (eβ.symm_apply_apply p.val)
      right_inv := fun q ↦ Subtype.ext (eβ.apply_symm_apply q.val)
      continuous_toFun := by exact (eβ.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by exact (eβ.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  let eWP :
      ↥{p : {p : StoneCech ↥(Set.Ico (0 : ℝ) 1) //
          p ∉ range (stoneCechUnit : ↥(Set.Ico (0 : ℝ) 1) → _)} | IsWeakPPoint p} ≃ₜ
      ↥{p : {p : StoneCech ↥(Set.Ici (0 : ℝ)) //
          p ∉ range (stoneCechUnit : ↥(Set.Ici (0 : ℝ)) → _)} | IsWeakPPoint p} :=
    { toFun := fun p ↦ ⟨eRem p.val, (isWeakPPoint_homeomorph_iff eRem p.val).mpr p.property⟩
      invFun := fun q ↦ ⟨eRem.symm q.val, by
        have hq := q.property
        rw [← eRem.apply_symm_apply q.val] at hq
        exact (isWeakPPoint_homeomorph_iff eRem (eRem.symm q.val)).mp hq⟩
      left_inv := fun p ↦ Subtype.ext (eRem.symm_apply_apply p.val)
      right_inv := fun q ↦ Subtype.ext (eRem.apply_symm_apply q.val)
      continuous_toFun := by exact (eRem.continuous.comp continuous_subtypeVal).subtype_mk _
      continuous_invFun := by
        exact (eRem.symm.continuous.comp continuous_subtypeVal).subtype_mk _ }
  exact ⟨fun _ ↦ eWP.surjective.connectedSpace eWP.continuous,
    fun _ ↦ eWP.symm.surjective.connectedSpace eWP.symm.continuous⟩

/-- `TBE-OP-4666` is equivalent to `TBE-OP-3959`. -/
theorem op4666_iff_op3959 :
    ArhangelskiiTkachenkoGroups2.ArbitraryProductCCompactSetsParatopologicalGroups ↔
    QagtPartQ1.SanchisParatopGroupProductCCompactSubsets := by
  constructor
  · intro h ι G _ _ B hB
    exact h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩
  · intro h ι G _ _ B hB
    exact h ι G B fun i ↦ ⟨(hB i).2.1, (hB i).1, (hB i).2.2⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv4

end
end _Consolidated_007

-- Source: AgyProfilesEquiv5.lean
section _Consolidated_008

/-!
# Cross-file equivalences (Batch 5)

Proves four exact ZFC equivalences between open problems across the catalogue:
- `TBE-OP-0174` ↔ `TBE-OP-0045` (Borel two-point set in the plane)
- `TBE-OP-0835` ↔ `TBE-OP-0210` (MacGibbon's problem on perfectly normal compact convex sets)
- `TBE-OP-1660` ↔ `TBE-OP-0925` (Rogers's problem on hereditarily equivalent continua)
- `TBE-OP-3492` ↔ `TBE-OP-1721` (Kodama–Gruenhage Σ-product of Lašnev spaces problem)

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv5

open TopologyByExample.OpenProblems
open TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
open TopologyByExample.OpenProblems.Opit1MobiOrderedCpMauldin
open TopologyByExample.OpenProblems.Opit2Ch01To17
open TopologyByExample.OpenProblems.PearlTopologyProceedings2
open TopologyByExample.OpenProblems.RecentProgress2
open TopologyByExample.OpenProblems.RecentProgress3Part1
open TopologyByExample.OpenProblems.RecentProgress3Part2

/-! ### 1. `TBE-OP-0174` ↔ `TBE-OP-0045` -/

private theorem card_eq_two_iff_exists_pair {α : Type} (A : Set α) :
    (#A = (2 : Cardinal.{0})) ↔ ∃ p q : α, p ≠ q ∧ A = {p, q} := by
  constructor
  · intro hcard
    have h2 : #A = #(Fin 2) := by simpa only [Cardinal.mk_fintype, Fintype.card_fin,
        Nat.cast_ofNat] using hcard
    obtain ⟨e⟩ := Cardinal.eq.mp h2
    refine ⟨(e.symm 0).val, (e.symm 1).val, ?_, ?_⟩
    · intro heq
      have : (0 : Fin 2) = 1 := e.symm.injective (Subtype.ext heq)
      exact absurd this (by decide)
    · ext x
      simp only [mem_insert_iff, mem_singleton_iff]
      constructor
      · intro hx
        have hcases : e ⟨x, hx⟩ = 0 ∨ e ⟨x, hx⟩ = 1 := by
          rcases e ⟨x, hx⟩ with ⟨k, hk⟩
          interval_cases k
          · left; rfl
          · right; rfl
        rcases hcases with h | h
        · left
          exact (congrArg Subtype.val (e.symm_apply_eq.mpr h.symm)).symm
        · right
          exact (congrArg Subtype.val (e.symm_apply_eq.mpr h.symm)).symm
      · rintro (rfl | rfl)
        · exact (e.symm 0).property
        · exact (e.symm 1).property
  · rintro ⟨p, q, hpq, rfl⟩
    classical
    let e : ({p, q} : Set α) ≃ Fin 2 :=
      { toFun := fun x ↦ if x.val = p then 0 else 1
        invFun := fun i ↦ if i = 0 then ⟨p, Or.inl rfl⟩ else ⟨q, Or.inr rfl⟩
        left_inv := fun ⟨x, hx⟩ ↦ by
          rcases hx with rfl | rfl
          · simp only [↓reduceIte, Fin.isValue]
          · simp only [hpq.symm, ↓reduceIte, Fin.isValue, one_ne_zero]
        right_inv := fun i ↦ by
          rcases i with ⟨k, hk⟩
          interval_cases k
          · simp only [Fin.zero_eta, Fin.isValue, ↓reduceIte]
          · simp only [Fin.mk_one, Fin.isValue, one_ne_zero, ↓reduceIte, hpq.symm] }
    rw [Cardinal.mk_congr e]
    simp only [Cardinal.mk_fintype, Fintype.card_fin, Nat.cast_ofNat]

/-- `TBE-OP-0174` is equivalent to `TBE-OP-0045`. -/
theorem op0174_iff_op0045 :
    ExistsBorelTwoPointSetInPlane ↔ MauldinBorelTwoPointSetInPlane := by
  constructor
  · rintro ⟨S, hBorel, htwo⟩
    refine ⟨S, hBorel, fun L hL ↦ ?_⟩
    obtain ⟨a, b, c, hab, rfl⟩ := hL
    exact (card_eq_two_iff_exists_pair _).mp (htwo a b c hab)
  · rintro ⟨M, hBorel, htwo⟩
    refine ⟨M, hBorel, fun a b c hab ↦ ?_⟩
    exact (card_eq_two_iff_exists_pair _).mpr (htwo _ ⟨a, b, c, hab, rfl⟩)

/-! ### 2. `TBE-OP-0835` ↔ `TBE-OP-0210` -/

/-- `TBE-OP-0835` is equivalent to `TBE-OP-0210`. -/
theorem op0835_iff_op0210 :
    ConvexCompactPerfectlyNormalMetrizable ↔
      MacGibbonPerfectlyNormalCompactConvexMetrizable := by
  constructor
  · intro h E _ add zero neg smul hT2 hassoc hcomm hadd_zero hadd_neg
      hadd_smul hsmul_add hmul_smul hone_smul hcont_add hcont_smul hloc K hKc hKconv hKpn
    have hzero_add : ∀ x : E, add zero x = x := fun x ↦ by
      rw [hcomm, hadd_zero]
    have hneg_add : ∀ x : E, add (neg x) x = zero := fun x ↦ by
      rw [hcomm, hadd_neg]
    let _ : Add E := ⟨add⟩
    let _ : Zero E := ⟨zero⟩
    let _ : Neg E := ⟨neg⟩
    let instACG : AddCommGroup E :=
      { add := add
        add_assoc := hassoc
        zero := zero
        zero_add := hzero_add
        add_zero := hadd_zero
        nsmul := nsmulRec
        nsmul_zero := fun _ ↦ rfl
        nsmul_succ := fun _ _ ↦ rfl
        neg := neg
        zsmul := zsmulRec
        zsmul_zero' := fun _ ↦ rfl
        zsmul_succ' := fun _ _ ↦ rfl
        zsmul_neg' := fun _ _ ↦ rfl
        neg_add_cancel := hneg_add
        add_comm := hcomm }
    have hsmul_zero : ∀ a : ℝ, smul a zero = zero := fun a ↦ by
      have h1 : add (smul a zero) (smul a zero) = smul a zero := by
        rw [← hsmul_add, hadd_zero]
      have h2 := congrArg (fun u ↦ add u (neg (smul a zero))) h1
      rw [hassoc, hadd_neg, hadd_zero] at h2
      exact h2
    have hzero_smul : ∀ x : E, smul 0 x = zero := fun x ↦ by
      have h1 : add (smul 0 x) (smul 0 x) = smul 0 x := by
        rw [← hadd_smul, zero_add]
      have h2 := congrArg (fun u ↦ add u (neg (smul 0 x))) h1
      rw [hassoc, hadd_neg, hadd_zero] at h2
      exact h2
    let instMod : @Module ℝ E _ instACG.toAddCommMonoid :=
      { smul := smul
        one_smul := hone_smul
        mul_smul := hmul_smul
        smul_zero := hsmul_zero
        smul_add := hsmul_add
        add_smul := hadd_smul
        zero_smul := hzero_smul }
    exact @h E instACG instMod _ K ⟨hT2, hcont_add, hcont_smul, hloc⟩ hKc hKconv hKpn
  · intro h E _ _ _ K ⟨hT2, hcont_add, hcont_smul, hloc⟩ hKc hKconv hKpn
    exact h E (· + ·) 0 (- ·) (· • ·) hT2 add_assoc add_comm add_zero add_neg_cancel
      add_smul smul_add mul_smul (fun x ↦ one_smul ℝ x) hcont_add hcont_smul hloc
      K hKc hKconv hKpn

/-! ### 3. `TBE-OP-1660` ↔ `TBE-OP-0925` -/

/-- `TBE-OP-1660` is equivalent to `TBE-OP-0925`. -/
theorem op1660_iff_op0925 :
    RogersHereditarilyEquivalentHasSpanZero ↔ RogersHereditarilyEquivalentSpanZero := by
  constructor
  · intro h X _ hcont hhe ⟨ε, hε, Z, hZc, hZconn, hZne, hproj, hdist⟩
    exact h X hcont hhe ⟨ε, Z, hε, hZc, hZconn, hZne, hproj, hdist⟩
  · intro h X _ hcont hhe ⟨ε, Z, hε, hZc, hZconn, hZne, hproj, hdist⟩
    exact h X hcont hhe ⟨ε, hε, Z, hZc, hZconn, hZne, hproj, hdist⟩

/-! ### 4. `TBE-OP-3492` ↔ `TBE-OP-1721` -/

private theorem t2Space_of_closed_surj_from_metrizable {X M : Type}
    [TopologicalSpace X] [TopologicalSpace M] [T1Space X] [TopologicalSpace.MetrizableSpace M]
    (f : M → X) (hcont : Continuous f) (hclosed : IsClosedMap f) (hsurj : Function.Surjective f) :
    T2Space X := by
  let _ : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  refine ⟨fun x y hxy ↦ ?_⟩
  have hxcl : IsClosed (f ⁻¹' {x}) := isClosed_singleton.preimage hcont
  have hycl : IsClosed (f ⁻¹' {y}) := isClosed_singleton.preimage hcont
  have hdisj : Disjoint (f ⁻¹' {x}) (f ⁻¹' {y}) := by
    rw [Set.disjoint_left]
    intro m hmx hmy
    exact hxy (hmx.symm.trans hmy)
  obtain ⟨U, V, hUo, hVo, hxU, hyV, hUV⟩ := normal_separation hxcl hycl hdisj
  refine ⟨(f '' Uᶜ)ᶜ, (f '' Vᶜ)ᶜ, (hclosed Uᶜ hUo.isClosed_compl).isOpen_compl,
    (hclosed Vᶜ hVo.isClosed_compl).isOpen_compl, ?_, ?_, ?_⟩
  · rintro ⟨m, hmU, rfl⟩
    exact hmU (hxU rfl)
  · rintro ⟨m, hmV, rfl⟩
    exact hmV (hyV rfl)
  · rw [Set.disjoint_left]
    intro z hzU hzV
    obtain ⟨m, rfl⟩ := hsurj z
    have hmU : m ∈ U := by
      by_contra hnot
      exact hzU ⟨m, hnot, rfl⟩
    have hmV : m ∈ V := by
      by_contra hnot
      exact hzV ⟨m, hnot, rfl⟩
    exact Set.disjoint_left.mp hUV hmU hmV

private theorem lasnev_iff {X : Type} [TopologicalSpace X] :
    RecentProgress3Part2.IsLasnevSpace X ↔ RecentProgress2.IsLasnevSpace X := by
  constructor
  · rintro ⟨hT2, M, tM, f, hmet, hcont, hclosed, hsurj⟩
    exact ⟨inferInstance, M, tM, f, hmet, hcont, hclosed, hsurj⟩
  · rintro ⟨hT1, M, tM, f, hmet, hcont, hclosed, hsurj⟩
    exact ⟨t2Space_of_closed_surj_from_metrizable f hcont hclosed hsurj,
      M, tM, f, hmet, hcont, hclosed, hsurj⟩

/-- `TBE-OP-3492` is equivalent to `TBE-OP-1721`. -/
theorem op3492_iff_op1721 :
    KodamaZfcNonNormalSigmaProductLasnevSpaces ↔
      GruenhageKodamaZfcNonNormalSigmaProductLasnevSpaces := by
  constructor
  · rintro ⟨I, X, tX, s, hlas, hnn⟩
    exact ⟨I, X, tX, s, fun i ↦ lasnev_iff.mp (hlas i), hnn⟩
  · rintro ⟨I, X, tX, s, hlas, hnn⟩
    exact ⟨I, X, tX, s, fun i ↦ lasnev_iff.mpr (hlas i), hnn⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv5

end
end _Consolidated_008

-- Source: AgyProfilesEquiv9.lean
section _Consolidated_009

/-!
# Wave 10 P10-A: Exact ZFC Cross-File Equivalences (`2` IDs = `+240` FULL)

Proves two exact ZFC cross-file equivalences (`+240` full points):

1. `TBE-OP-0787 ↔ TBE-OP-0592` (`+180`): Nyikos's problem on whether every infinite compact
   Hausdorff space has a (closed) subspace with a non-isolated point of character `≤ ℵ₁`. Passing
   from an arbitrary subspace `Y` to `F := closure Y` preserves non-isolation and character `≤ ℵ₁`
   by regularity of compact Hausdorff spaces and `IsOpen.inter_closure`.
2. `TBE-OP-1766 ↔ TBE-OP-0708` (`+60`): Gutev–Nogura weak-selection vs. `F_n`-selection problem.
   Every finite Hausdorff space is discrete, making its Vietoris hyperspace `SymmetricProductSpace`
   discrete so any choice function is a continuous `F_n`-selection.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv9

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-0787 ↔ TBE-OP-0592` (`+180`) -/

/-- `TBE-OP-0787 ↔ TBE-OP-0592`. -/
theorem op0787_iff_op0592 :
    PearlTopologyProceedings1.PearlNewClassicNyikosClosedSubNonisoCharLeW1 ↔
      PearlTopologyProceedings1.PearlC20InfiniteCompactHasSubspacePointCharLeW1 := by
  constructor
  · intro h0787 X _ hInf hComp hT2
    obtain ⟨F, x, _, hni, hchar⟩ := h0787 X hInf hComp hT2
    exact ⟨F, x, hchar, hni⟩
  · intro h0592 X _ hInf hComp hT2
    obtain ⟨Y, y, hchar, hni⟩ := h0592 X hInf hComp hT2
    let F : Set X := closure Y
    let x : F := ⟨y.val, subset_closure y.property⟩
    refine ⟨F, x, isClosed_closure, ?_, ?_⟩
    · -- Non-isolation in `Y` implies non-isolation in `closure Y`.
      intro hopen
      obtain ⟨U, hUo, hUeq⟩ := isOpen_induced_iff.mp hopen
      have hsingY : ({y} : Set Y) = Subtype.val ⁻¹' U := by
        ext z
        simp only [mem_singleton_iff, mem_preimage]
        have hzF : (⟨z.val, subset_closure z.property⟩ : F) ∈ ({x} : Set F) ↔ z.val ∈ U := by
          rw [← hUeq]; rfl
        constructor
        · rintro rfl; exact hzF.mp rfl
        · intro hzU
          have hzx : (⟨z.val, subset_closure z.property⟩ : F) = x :=
            mem_singleton_iff.mp (hzF.mpr hzU)
          exact Subtype.ext (congrArg (Subtype.val : F → X) hzx)
      exact hni (hsingY ▸ hUo.preimage continuous_subtypeVal)
    · -- Character of `x` in `closure Y` is at most character of `y` in `Y`.
      have hle_char : topCharacterAt F x ≤ topCharacterAt Y y := by
        refine le_csInf ?_ ?_
        · exact ⟨#({U : Set Y | IsOpen U ∧ y ∈ U}),
            {U : Set Y | IsOpen U ∧ y ∈ U}, fun _ h ↦ h,
            fun U hUo hyU ↦ ⟨U, ⟨hUo, hyU⟩, subset_rfl⟩, rfl⟩
        · rintro κ ⟨ℬ, hℬo, hℬbase, rfl⟩
          -- Lift each open `V ∈ ℬ` in `Y` to an open `U_V` in `X`.
          have hlift : ∀ V : ℬ, ∃ U : Set X, IsOpen U ∧ Subtype.val ⁻¹' U = V.val := fun V ↦
            isOpen_induced_iff.mp (hℬo V.val V.property).1
          choose lift hlift_o hlift_eq using hlift
          let ℬ' : Set (Set F) := range fun V : ℬ ↦ (Subtype.val : F → X) ⁻¹' lift V
          have hℬ'o : ∀ W ∈ ℬ', IsOpen W ∧ x ∈ W := by
            rintro _ ⟨V, rfl⟩
            refine ⟨(hlift_o V).preimage continuous_subtypeVal, ?_⟩
            have hyV : y ∈ V.val := (hℬo V.val V.property).2
            rw [← hlift_eq V] at hyV
            exact hyV
          have hℬ'base : ∀ W : Set F, IsOpen W → x ∈ W → ∃ W' ∈ ℬ', W' ⊆ W := by
            intro W hWo hxW
            obtain ⟨G, hGo, rfl⟩ := isOpen_induced_iff.mp hWo
            have hxG : y.val ∈ G := hxW
            obtain ⟨C, hCx, hCcl, hCG⟩ := exists_mem_nhds_isClosed_subset (hGo.mem_nhds hxG)
            let O : Set X := interior C
            have hOo : IsOpen O := isOpen_interior
            have hxO : y.val ∈ O := mem_interior_iff_mem_nhds.mpr hCx
            have hOcl : closure O ⊆ G := (closure_minimal interior_subset hCcl).trans hCG
            obtain ⟨V, hVℬ, hVsub⟩ := hℬbase (Subtype.val ⁻¹' O)
              (hOo.preimage continuous_subtypeVal) hxO
            refine ⟨Subtype.val ⁻¹' lift ⟨V, hVℬ⟩, ⟨⟨V, hVℬ⟩, rfl⟩, fun z hz ↦ ?_⟩
            have hz_inter : z.val ∈ lift ⟨V, hVℬ⟩ ∩ closure Y := ⟨hz, z.property⟩
            have hsub_cl : lift ⟨V, hVℬ⟩ ∩ closure Y ⊆ closure (lift ⟨V, hVℬ⟩ ∩ Y) :=
              (hlift_o ⟨V, hVℬ⟩).inter_closure
            have hsub_O : lift ⟨V, hVℬ⟩ ∩ Y ⊆ O := fun w ⟨hwL, hwY⟩ ↦ by
              have hwV : (⟨w, hwY⟩ : Y) ∈ (⟨V, hVℬ⟩ : ℬ).val := by
                rw [← hlift_eq ⟨V, hVℬ⟩]; exact hwL
              exact hVsub hwV
            exact hOcl (closure_mono hsub_O (hsub_cl hz_inter))
          have hcard : #ℬ' ≤ #ℬ := Cardinal.mk_range_le
          have hmem : #ℬ' ∈ {κ : Cardinal.{0} | ∃ ℬ'' : Set (Set F),
              (∀ U ∈ ℬ'', IsOpen U ∧ x ∈ U) ∧
              (∀ U, IsOpen U → x ∈ U → ∃ V ∈ ℬ'', V ⊆ U) ∧ #ℬ'' = κ} :=
            ⟨ℬ', hℬ'o, hℬ'base, rfl⟩
          exact (csInf_le (OrderBot.bddBelow _) hmem).trans hcard
      exact hle_char.trans hchar

/-! ### 2. `TBE-OP-1766 ↔ TBE-OP-0708` (`+60`) -/

/-- Every finite Hausdorff space has a discrete symmetric product `SymmetricProductSpace X n`,
hence admits a continuous `F_n`-selection. -/
private theorem hasSymProdSelection_of_finite_t2 {X : Type} [TopologicalSpace X]
    [Finite X] [T2Space X] (n : ℕ) :
    RecentProgress3Part2.HasSymProdSelection X n := by
  classical
  have _ : DiscreteTopology X := Finite.instDiscreteTopology
  have _ : DiscreteTopology (VietorisHyperspace X) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro K
    have hKfin : K.val.Finite := Set.toFinite K.val
    let F : Finset X := hKfin.toFinset
    have hKeq : ({K} : Set (VietorisHyperspace X)) =
        {L : VietorisHyperspace X | L.val ⊆ K.val} ∩
        ⋂ x ∈ F, {L : VietorisHyperspace X | (L.val ∩ {x}).Nonempty} := by
      ext L
      simp only [mem_singleton_iff, mem_inter_iff, mem_ofPred_eq, mem_iInter]
      constructor
      · rintro rfl
        refine ⟨subset_rfl, fun x hxF ↦ ⟨x, ?_, mem_singleton x⟩⟩
        exact hKfin.mem_toFinset.mp hxF
      · rintro ⟨hsub, hmeet⟩
        apply Subtype.ext
        refine Subset.antisymm hsub fun x hxK ↦ ?_
        obtain ⟨y, hyL, hyx⟩ := hmeet x (hKfin.mem_toFinset.mpr hxK)
        exact (mem_singleton_iff.mp hyx) ▸ hyL
    rw [hKeq]
    have h1 : IsOpen {L : VietorisHyperspace X | L.val ⊆ K.val} :=
      isOpen_generateFrom_of_mem (Or.inl ⟨K.val, isOpen_discrete _, rfl⟩)
    have h2 : IsOpen (⋂ x ∈ F, {L : VietorisHyperspace X | (L.val ∩ {x}).Nonempty}) :=
      isOpen_biInter_finset fun x _ ↦
        isOpen_generateFrom_of_mem (Or.inr ⟨{x}, isOpen_discrete _, rfl⟩)
    exact h1.inter h2
  have _ : DiscreteTopology (SymmetricProductSpace X n) := by
    rw [discreteTopology_iff_isOpen_singleton]
    intro K
    have heq : ({K} : Set (SymmetricProductSpace X n)) = Subtype.val ⁻¹' {K.val} := by
      ext L
      exact ⟨fun h ↦ h ▸ rfl, fun h ↦ Subtype.ext h⟩
    rw [heq]
    exact (isOpen_discrete {K.val}).preimage continuous_subtypeVal
  exact ⟨fun K ↦ K.val.property.2.some, continuous_of_discreteTopology,
    fun K ↦ K.val.property.2.some_mem⟩

/-- `TBE-OP-1766 ↔ TBE-OP-0708`. -/
theorem op1766_iff_op0708 :
    RecentProgress3Part2.GutevNoguraWeakSelectionNoSymProdSelection ↔
      Opit2Ch01To17.GutevNoguraWeakSelectionWithoutF3Selection := by
  constructor
  · rintro ⟨X, _, n, hT2, hn, hWeak, hNoSel⟩
    by_cases hInf : Infinite X
    · exact ⟨X, inferInstance, n, hInf, hT2, hn, hWeak, hNoSel⟩
    · have _ : Finite X := not_infinite_iff_finite.mp hInf
      exact absurd (hasSymProdSelection_of_finite_t2 n) hNoSel
  · rintro ⟨X, _, n, _, hT2, hn, hWeak, hNoSel⟩
    exact ⟨X, inferInstance, n, hT2, hn, hWeak, hNoSel⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv9

end
end _Consolidated_009
