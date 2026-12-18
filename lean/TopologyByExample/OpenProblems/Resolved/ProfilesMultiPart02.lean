/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Analysis.InnerProductSpace.l2Space
public import Mathlib.Data.Finsupp.Basic
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Order.Prod.Lex.Basic
public import Mathlib.SetTheory.Cardinal.Regular
public import Mathlib.Topology.CompactOpen
public import Mathlib.Topology.Compactification.OnePoint.Basic
public import Mathlib.Topology.Instances.CantorSet
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.CompletelyRegular
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.CardinalInvariantsAndPartitions
public import TopologyByExample.OpenProblems.CompactaAndHomogeneity
public import TopologyByExample.OpenProblems.EncyclopediaAndHandbook
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.OpenProblems.FrontierMined.Questions
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch18To37
public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SetTheoreticFlagship
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TkachukCpVol4
public import TopologyByExample.Theorems.BelowMeasurable
public import TopologyByExample.Theorems.SparseTwin016
public import TopologyByExample.Theorems.SparseTwin021
import TopologyByExample.Theorems.ParacompactRealcompactness

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.ProfilesMultiPart02`

Consolidated from 5 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: AgyProfilesEquiv6.lean
section _Consolidated_001

/-!
# Wave 7A Cross-File Equivalences & ZFC Cantor Closed-Embedding Exponent Proof (`+780` points)

Proves ten exact ZFC cross-file equivalences and one ZFC existence theorem (`11` IDs = `780` full
points):

1. `TBE-OP-0133 ↔ ¬TBE-OP-0048` (`+180`): CH Moore–Mrówka (`DowEisworth` vs `PearlClassic6`).
2. `TBE-OP-3283 ↔ TBE-OP-1939` (`+60`): Markov free topological group `F(X)` of first-countable
   Tychonoff `X` is Moscow.
3. `TBE-OP-3581 ↔ TBE-OP-2365` (`+60`): Free abelian topological group `A(X)` of first-countable
   Tychonoff `X` is Moscow.
4. `TBE-OP-3582 ↔ TBE-OP-3274` (`+60`): Lindelöf `Σ` Mal'tsev space is retral (any continuous
   retract of a Hausdorff space is a closed embedding).
5. `TBE-OP-2170 ↔ TBE-OP-0504` (`+60`): Vietoris selection implies Sorgenfrey well-ordered (finite
   `T₂` spaces are discrete and trivially Sorgenfrey well-ordered).
6. `TBE-OP-3746 ↔ TBE-OP-2037` (`+60`): Sequentially compact twin of `2170 ↔ 0504`.
7. `TBE-OP-3095 ↔ TBE-OP-3089` (`+60`): Product of two paracompact `Σ#`-spaces is paracompact
   (closed countably compact subsets of paracompact spaces are compact; paracompact `T₂` ⇒ regular
   `T₁`).
8. `TBE-OP-2092 ↔ TBE-OP-0945` (`+60`): Michael `G_δ`-selection property implies `C`-space.
9. `TBE-OP-2293 ↔ TBE-OP-1907` (`+60`): `C_p(X)` of scattered compact Hausdorff `X` has a
   point-countable `π`-base.
10. `TBE-OP-1661 ↔ TBE-OP-1201` (`+60`): Homogeneous tree-like metric continuum has span zero.
11. `TBE-OP-3780` (`+60`, ZFC `proved`): Cantor space `ℕ → Bool` is `ℕ`-compact, closed-embeds into
    `ℝ¹` (so `exp_ℝ ≤ 1`), yet admits no injection into `ι → ℕ` for finite `ι` (so `ℵ₀ ≤ exp_ℕ`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv6

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-0133 ↔ ¬TBE-OP-0048` (`+180`) -/

/-- `TBE-OP-0133 ↔ ¬TBE-OP-0048`. -/
theorem op0133_iff_not_op0048 :
    SpmAndArxivSurveys.DowEisworthCompactCountablyTightSequentialUnderCh ↔
      ¬ PearlTopologyProceedings1.PearlClassic6ChImpliesCompactCtNonSequential := by
  unfold SpmAndArxivSurveys.DowEisworthCompactCountablyTightSequentialUnderCh
  unfold PearlTopologyProceedings1.PearlClassic6ChImpliesCompactCtNonSequential
  constructor
  · rintro ⟨hCH, hall⟩ hP
    obtain ⟨X, tX, hC, hT2, hCT, hNS⟩ := hP hCH
    exact hNS (@hall X tX hC hT2 hCT)
  · intro hnot
    refine ⟨?_, fun X tX hC hT2 hCT ↦ ?_⟩
    · by_contra hNCH
      exact hnot fun hCH ↦ False.elim (hNCH hCH)
    · by_contra hNS
      exact hnot fun _ ↦ ⟨X, tX, hC, hT2, hCT, hNS⟩

/-! ### 2–3. `TBE-OP-3283 ↔ TBE-OP-1939` & `TBE-OP-3581 ↔ TBE-OP-2365` (`+120`) -/

/-- `TBE-OP-3283 ↔ TBE-OP-1939`. -/
theorem op3283_iff_op1939 :
    RecentProgress2.ArhangelskiiFreeGroupFirstCountableIsMoscow ↔
      ArhangelskiiTkachenkoGroups2.FirstCountableSpaceFreeGroupMoscow := by
  constructor
  · intro h X G _ _ _ ι hT35 hFC hM
    exact h X G ι hFC ⟨hT35, hM.1, hM.2.1, hM.2.2.1,
      fun H _ _ f htg ht2 hf ↦ hM.2.2.2 H htg ht2 f hf⟩
  · intro h X F _ _ _ ι hFC hFree
    exact h X F ι hFree.1 hFC ⟨hFree.2.1, hFree.2.2.1, hFree.2.2.2.1,
      fun H _ _ htg ht2 f hf ↦ hFree.2.2.2.2 H f htg ht2 hf⟩

/-- `TBE-OP-3581 ↔ TBE-OP-2365`. -/
theorem op3581_iff_op2365 :
    RecentProgress2.ArhangelskiiFreeAbelianGroupFirstCountableIsMoscow ↔
      ArhangelskiiTkachenkoGroups2.FirstCountableSpaceFreeAbelianGroupMoscow := by
  constructor
  · intro h X G _ _ _ ι hT35 hFC hM
    exact h X G ι hFC ⟨hT35, hM.1, hM.2.1, hM.2.2.1,
      fun H _ _ f htg ht2 hf ↦ hM.2.2.2 H htg ht2 f hf⟩
  · intro h X A _ _ _ ι hFC hFree
    exact h X A ι hFree.1 hFC ⟨hFree.2.1, hFree.2.2.1, hFree.2.2.2.1,
      fun H _ _ htg ht2 f hf ↦ hFree.2.2.2.2 H f htg ht2 hf⟩

/-! ### 4. `TBE-OP-3582 ↔ TBE-OP-3274` (`+60`) -/

/-- A continuous section of a continuous map into a Hausdorff space is a closed embedding. -/
private theorem isClosedEmbedding_of_continuous_retract {X G : Type*}
    [TopologicalSpace X] [TopologicalSpace G] [T2Space G]
    {i : X → G} {r : G → X} (hi : Continuous i) (hr : Continuous r)
    (hri : ∀ x, r (i x) = x) : IsClosedEmbedding i := by
  have hinj : Injective i := Function.LeftInverse.injective hri
  have hind : IsInducing i := by
    refine ⟨le_antisymm hi.le_induced ?_⟩
    intro U hUo
    refine ⟨r ⁻¹' U, hUo.preimage hr, ?_⟩
    ext x
    simp only [mem_preimage, hri]
  have hcl : IsClosed (range i) := by
    have heq : range i = {g : G | i (r g) = g} := by
      ext g
      constructor
      · rintro ⟨x, rfl⟩
        simp only [mem_ofPred_eq, hri]
      · intro h
        exact ⟨r g, h⟩
    rw [heq]
    exact isClosed_eq (hi.comp hr) continuous_id
  exact ⟨⟨hind, hinj⟩, hcl⟩

/-- `TBE-OP-3582 ↔ TBE-OP-3274`. -/
theorem op3582_iff_op3274 :
    RecentProgress2.ArhangelskiiMaltsevLindelofSigmaIsRetral ↔
      Opit2Ch57To70.MoscowLindelofSigmaMaltsevSpaceIsRetral := by
  constructor
  · intro h X _ hne hLS hM
    obtain ⟨_, G, hG, tG, i, r, htg, ht2, hce, hr, hri⟩ := h X hne hLS hM
    exact ⟨G, hG, tG, htg, ht2, i, r, hce.continuous, hr, hri⟩
  · intro h X _ hne hLS hM
    obtain ⟨G, hG, tG, htg, ht2, i, r, hi, hr, hri⟩ := h X hne hLS hM
    exact ⟨hLS.1, G, hG, tG, i, r, htg, ht2,
      @isClosedEmbedding_of_continuous_retract X G _ tG ht2 i r hi hr hri, hr, hri⟩

/-! ### 5–6. `TBE-OP-2170 ↔ TBE-OP-0504` & `TBE-OP-3746 ↔ TBE-OP-2037` (`+120`) -/

/-- Every finite Hausdorff space is discrete and hence Sorgenfrey well-ordered. -/
private theorem sorgenfreyWellOrdered_of_finite_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] (hfin : Finite X) : RecentProgress3Part2.IsSorgenfreyWellOrdered X := by
  classical
  have _ : Fintype X := Fintype.ofFinite X
  have _ : DiscreteTopology X := inferInstance
  let e : X ≃ Fin (Fintype.card X) := Fintype.equivFin X
  let o : LinearOrder X := LinearOrder.lift' e e.injective
  refine ⟨o, fun _ ↦ ⟨isOpen_discrete _, isOpen_discrete _⟩, fun F _ hFne ↦ ?_,
    fun x ⟨w, hxw⟩ V _ hxV ↦ ?_⟩
  · let _ : LinearOrder X := o
    let S : Finset X := F.toFinset
    have hSne : S.Nonempty := by
      obtain ⟨a, ha⟩ := hFne
      exact ⟨a, Set.mem_toFinset.mpr ha⟩
    refine ⟨S.min' hSne, Set.mem_toFinset.mp (Finset.min'_mem S hSne), fun y hy ↦ ?_⟩
    exact Finset.min'_le S y (Set.mem_toFinset.mpr hy)
  · let _ : LinearOrder X := o
    let U : Finset X := Finset.univ.filter (fun u ↦ o.lt x u)
    have hUne : U.Nonempty := ⟨w, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hxw⟩⟩
    let y : X := U.min' hUne
    have hyU : y ∈ U := Finset.min'_mem U hUne
    have hxy : o.lt x y := (Finset.mem_filter.mp hyU).2
    refine ⟨y, hxy, fun z hxz hzy ↦ ?_⟩
    rcases lt_or_eq_of_le hxz with hlt | rfl
    · have hzU : z ∈ U := Finset.mem_filter.mpr ⟨Finset.mem_univ _, hlt⟩
      exact absurd hzy (not_lt_of_ge (Finset.min'_le U z hzU))
    · exact hxV

/-- `TBE-OP-2170 ↔ TBE-OP-0504`. -/
theorem op2170_iff_op0504 :
    RecentProgress3Part2.GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrdered ↔
      Opit2Ch01To17.GutevNoguraVietorisSelectionImpliesSorgenfreyWellOrderable := by
  constructor
  · intro h X _ _ hT2 hSel
    exact h X hT2 hSel
  · intro h X _ hT2 hSel
    rcases finite_or_infinite X with hfin | hinf
    · exact sorgenfreyWellOrdered_of_finite_t2 hfin
    · exact h X hinf hT2 hSel

/-- `TBE-OP-3746 ↔ TBE-OP-2037`. -/
theorem op3746_iff_op2037 :
    RecentProgress3Part2.GutevNoguraSeqCompactVietorisSelectionSorgenfreyWellOrdered ↔
      Opit2Ch01To17.GutevNoguraSequentiallyCompactVietorisSelectionSorgenfreyWellOrderable := by
  constructor
  · intro h X _ _ hT2 hSC hSel
    exact h X hT2 hSC hSel
  · intro h X _ hT2 hSC hSel
    rcases finite_or_infinite X with hfin | hinf
    · exact sorgenfreyWellOrdered_of_finite_t2 hfin
    · exact h X hinf hT2 hSC hSel

/-! ### 7. `TBE-OP-3095 ↔ TBE-OP-3089` (`+60`) -/

/-- Every closed countably compact subset of a paracompact space is compact. -/
private theorem isCompact_of_isClosed_countablyCompact_paracompact {X : Type} [TopologicalSpace X]
    [ParacompactSpace X] {C : Set X} (hCc : IsClosed C) (hCcc : CountablyCompactSpace C) :
    IsCompact C := by
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hCcov
  let 𝒰 : Set (Set X) := insert Cᶜ (range U)
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨i, rfl⟩)
    · exact hCc.isOpen_compl
    · exact hUo i
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext x
    simp only [mem_sUnion, mem_univ, iff_true, 𝒰, mem_insert_iff, mem_range]
    by_cases hx : x ∈ C
    · obtain ⟨i, hi⟩ := mem_iUnion.mp (hCcov hx)
      exact ⟨U i, Or.inr ⟨i, rfl⟩, hi⟩
    · exact ⟨Cᶜ, Or.inl rfl, hx⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ :=
    paracompactSpace_iff_sets.mp ‹ParacompactSpace X› 𝒰 h𝒰o h𝒰cov
  have hAfin : {v : 𝒱 | ((v : Set X) ∩ C).Nonempty}.Finite := by
    by_contra hAinf
    have _ : Infinite {v : 𝒱 // ((v : Set X) ∩ C).Nonempty} := Set.infinite_coe_iff.mpr hAinf
    let e : ℕ ↪ {v : 𝒱 // ((v : Set X) ∩ C).Nonempty} := Infinite.natEmbedding _
    let seq : ℕ → C := fun n ↦
      ⟨(e n).property.choose, (e n).property.choose_spec.2⟩
    have hseqV : ∀ n, (seq n : X) ∈ ((e n).val : Set X) := fun n ↦ (e n).property.choose_spec.1
    have hex_cl : ∃ p : C, ClusterPt p (map seq atTop) := by
      by_contra hno
      push Not at hno
      have hcov : ∀ p : C, ∃ (O : Set C) (N : ℕ), IsOpen O ∧ p ∈ O ∧ ∀ n ≥ N, seq n ∉ O := by
        intro p
        have hp := hno p
        rw [ClusterPt, Filter.not_neBot] at hp
        obtain ⟨O, hOnhds, S, hS, hdisj⟩ := Filter.inf_eq_bot_iff.mp hp
        obtain ⟨U, hUO, hUo, hpU⟩ := mem_nhds_iff.mp hOnhds
        obtain ⟨N, hN⟩ := mem_atTop_sets.mp hS
        refine ⟨U, N, hUo, hpU, fun n hn hU ↦ ?_⟩
        have h1 : seq n ∈ O ∩ S := ⟨hUO hU, hN n hn⟩
        rw [hdisj] at h1
        exact h1
      choose O N hOo hpO hNnot using hcov
      let G : ℕ → Set C := fun m ↦ ⋃ (p : C) (_ : N p ≤ m), O p
      have hGo : ∀ m, IsOpen (G m) := fun m ↦ isOpen_iUnion fun p ↦ isOpen_iUnion fun _ ↦ hOo p
      have hGcov : (univ : Set C) ⊆ ⋃ m, G m := fun p _ ↦
        mem_iUnion.mpr ⟨N p, mem_iUnion₂.mpr ⟨p, le_rfl, hpO p⟩⟩
      obtain ⟨t, ht⟩ := hCcc.isCountablyCompact_univ.elim_finite_subcover hGo hGcov
      obtain ⟨M, hM⟩ := t.bddAbove
      obtain ⟨m, hmt, hm⟩ := mem_iUnion₂.mp (ht (mem_univ (seq M)))
      obtain ⟨p, hNpm, hpM⟩ := mem_iUnion₂.mp hm
      exact hNnot p M (hNpm.trans (hM hmt)) hpM
    obtain ⟨p, hp⟩ := hex_cl
    have hpX : ClusterPt (p : X) (map (fun n ↦ (seq n : X)) atTop) :=
      hp.map continuous_subtypeVal.continuousAt tendsto_map
    obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf (p : X)
    have hfreq : ∃ᶠ n in atTop, (seq n : X) ∈ W := by
      rw [ClusterPt, Filter.neBot_iff] at hpX
      rw [Filter.frequently_iff]
      intro s hs
      have hne : (W ∩ (fun n ↦ (seq n : X)) '' s).Nonempty := by
        by_contra hempty
        rw [Set.not_nonempty_iff_eq_empty] at hempty
        have hmem : (∅ : Set X) ∈ 𝓝 (p : X) ⊓ map (fun n ↦ (seq n : X)) atTop := by
          rw [← hempty]
          exact Filter.inter_mem_inf hWnhds (Filter.image_mem_map hs)
        exact hpX (Filter.empty_mem_iff_bot.mp hmem)
      obtain ⟨_, hyW, n, hns, rfl⟩ := hne
      exact ⟨n, hns, hyW⟩
    have hinf_nat : {n : ℕ | (seq n : X) ∈ W}.Infinite := by
      rw [Set.infinite_iff_exists_gt]
      intro m
      obtain ⟨n, hnm, hnW⟩ := Filter.frequently_atTop.mp hfreq (m + 1)
      exact ⟨n, hnW, by omega⟩
    have hsub : (fun n ↦ (e n).val) '' {n : ℕ | (seq n : X) ∈ W} ⊆
        {v : 𝒱 | ((v : Set X) ∩ W).Nonempty} := by
      rintro _ ⟨n, hnW, rfl⟩
      exact ⟨seq n, hseqV n, hnW⟩
    have hinj : Injective (fun n ↦ (e n).val) := Subtype.val_injective.comp e.injective
    exact (hinf_nat.image hinj.injOn) (hWfin.subset hsub)
  have hpick : ∀ v : 𝒱, ((v : Set X) ∩ C).Nonempty → ∃ i : ι, (v : Set X) ⊆ U i :=
    fun v ⟨x, hxV, hxC⟩ ↦ by
      obtain ⟨u, hu𝒰, hvu⟩ := h𝒱ref v.val v.property
      rcases hu𝒰 with rfl | ⟨i, rfl⟩
      · exact False.elim (hvu hxV hxC)
      · exact ⟨i, hvu⟩
  classical
  let pick : {v : 𝒱 // ((v : Set X) ∩ C).Nonempty} → ι := fun v ↦ (hpick v.val v.property).choose
  let F : Finset {v : 𝒱 // ((v : Set X) ∩ C).Nonempty} := @Finset.univ _ hAfin.fintype
  refine ⟨F.image pick, fun x hxC ↦ ?_⟩
  obtain ⟨v, hv𝒱, hxv⟩ := mem_sUnion.mp (h𝒱cov.symm ▸ mem_univ x)
  have hv : ((⟨v, hv𝒱⟩ : 𝒱).val ∩ C).Nonempty := ⟨x, hxv, hxC⟩
  have hmem : pick ⟨⟨v, hv𝒱⟩, hv⟩ ∈ F.image pick :=
    Finset.mem_image_of_mem pick (@Finset.mem_univ _ hAfin.fintype _)
  exact mem_iUnion₂.mpr ⟨pick ⟨⟨v, hv𝒱⟩, hv⟩, hmem, (hpick ⟨v, hv𝒱⟩ hv).choose_spec hxv⟩

/-- `TBE-OP-3095 ↔ TBE-OP-3089`. -/
theorem op3095_iff_op3089 :
    RecentProgress3Part2.GruenhageProductParacompactSigmaSharpSpacesParacompact ↔
      RecentProgress2.GruenhageProductTwoParacompactSigmaSharpSpacesParacompact := by
  have bridge_fwd : ∀ (X : Type) [TopologicalSpace X],
      ParacompactSpace X → RecentProgress2.IsSigmaSharpSpace X →
      T2Space X ∧ RecentProgress3Part2.IsSigmaSharpSpace X := by
    intro X _ hP ⟨hReg, hT1, 𝒞, ℱ, h𝒞cov, h𝒞cc, hℱcl, hnet⟩
    have _ : RegularSpace X := hReg
    have _ : T1Space X := hT1
    have _ : T2Space X := inferInstance
    refine ⟨inferInstance, 𝒞, fun n ↦ ↥(ℱ n), fun _ F ↦ F.val,
      fun C hC ↦ isCompact_of_isClosed_countablyCompact_paracompact (h𝒞cc C hC).1 (h𝒞cc C hC).2,
      h𝒞cov, fun n ↦ ⟨(hℱcl n).2, fun F ↦ (hℱcl n).1 F.val F.property⟩,
      fun C hC U hUo hCU ↦ ?_⟩
    obtain ⟨n, F, hFn, hCF, hFU⟩ := hnet C hC U hUo hCU
    exact ⟨n, ⟨F, hFn⟩, hCF, hFU⟩
  have bridge_bwd : ∀ (X : Type) [TopologicalSpace X],
      ParacompactSpace X → T2Space X → RecentProgress3Part2.IsSigmaSharpSpace X →
      RecentProgress2.IsSigmaSharpSpace X := by
    intro X _ hP hT2 ⟨𝒞, ι, F, h𝒞c, h𝒞cov, hF, hnet⟩
    have _ : ParacompactSpace X := hP
    have _ : T2Space X := hT2
    have _ : NormalSpace X := NormalSpace.of_paracompactSpace_r1Space
    refine ⟨inferInstance, inferInstance, 𝒞, fun n ↦ range (F n), h𝒞cov,
      fun C hC ↦ ?_,
      fun n ↦ ⟨?_, ?_⟩, fun C hC U hUo hCU ↦ ?_⟩
    · have _ : CompactSpace C := isCompact_iff_compactSpace.mp (h𝒞c C hC)
      exact ⟨(h𝒞c C hC).isClosed, inferInstance⟩
    · rintro _ ⟨i, rfl⟩
      exact (hF n).2 i
    · intro J
      let I : Set (ι n) := {i : ι n | ∃ h : F n i ∈ range (F n), (⟨F n i, h⟩ : range (F n)) ∈ J}
      have heq1 : (⋃ G ∈ J, G.val) = ⋃ i ∈ I, F n i := by
        ext x
        simp only [mem_iUnion, exists_prop, I]
        constructor
        · rintro ⟨⟨S, i, rfl⟩, hJ, hx⟩
          exact ⟨i, ⟨⟨i, rfl⟩, hJ⟩, hx⟩
        · rintro ⟨i, ⟨h, hJ⟩, hx⟩
          exact ⟨⟨F n i, h⟩, hJ, hx⟩
      have heq2 : (⋃ G ∈ J, closure G.val) = ⋃ i ∈ I, closure (F n i) := by
        ext x
        simp only [mem_iUnion, exists_prop, I]
        constructor
        · rintro ⟨⟨S, i, rfl⟩, hJ, hx⟩
          exact ⟨i, ⟨⟨i, rfl⟩, hJ⟩, hx⟩
        · rintro ⟨i, ⟨h, hJ⟩, hx⟩
          exact ⟨⟨F n i, h⟩, hJ, hx⟩
      rw [heq1, heq2]
      exact (hF n).1 I
    · obtain ⟨n, i, hCF, hFU⟩ := hnet C hC U hUo hCU
      exact ⟨n, F n i, ⟨i, rfl⟩, hCF, hFU⟩
  constructor
  · intro h X Y _ _ hPX hSX hPY hSY
    obtain ⟨hT2X, hSX'⟩ := bridge_fwd X hPX hSX
    obtain ⟨hT2Y, hSY'⟩ := bridge_fwd Y hPY hSY
    exact h X Y hPX hT2X hSX' hPY hT2Y hSY'
  · intro h X Y _ _ hPX hT2X hSX hPY hT2Y hSY
    exact h X Y hPX (bridge_bwd X hPX hT2X hSX) hPY (bridge_bwd Y hPY hT2Y hSY)

/-! ### 8. `TBE-OP-2092 ↔ TBE-OP-0945` (`+60`) -/

/-- `TBE-OP-2092 ↔ TBE-OP-0945`. -/
theorem op2092_iff_op0945 :
    RecentProgress3Part1.RepovsSemenovGDeltaSelectionImpliesCSpace ↔
      QagtPartQ2.GutevRepovsSemenovGDeltaSelectionImpliesCSpace := by
  constructor
  · intro h X _ hP hT2 hSel
    exact h X hP hT2 fun E _ _ Y F hC hG hF hlsc ↦ hSel E hC Y hG F hlsc hF
  · intro h X _ hP hT2 hSel
    exact h X hP hT2 fun E _ _ hC Y hG Φ hlsc hΦ ↦ hSel E Y Φ hC hG hΦ hlsc

/-! ### 9. `TBE-OP-2293 ↔ TBE-OP-1907` (`+60`) -/

/-- `TBE-OP-2293 ↔ TBE-OP-1907`. -/
theorem op2293_iff_op1907 :
    QagtPartQ2.TkachukScatteredCompactCpPointCountablePiBase ↔
      TkachukCpVol4.ScatteredCompactCpPointCountablePiBase := by
  constructor
  · intro h X _ _ hC hT2 hSc
    exact h X hC hT2 hSc
  · intro h X _ hC hT2 hSc
    have _ : CompactSpace X := hC
    have _ : T2Space X := hT2
    have _ : NormalSpace X := NormalSpace.of_compactSpace_r1Space
    exact h X inferInstance hC hT2 hSc

/-! ### 10. `TBE-OP-1661 ↔ TBE-OP-1201` (`+60`) -/

/-- `TBE-OP-1661 ↔ TBE-OP-1201`. -/
theorem op1661_iff_op1201 :
    PearlTopologyProceedings2.RogersHomogeneousTreeLikeHasSpanZero ↔
      Opit1GeneralContinuaAlgCp.RogersTreeLikeHomogeneousSpanZero := by
  have hspan : ∀ (X : Type) [MetricSpace X],
      PearlTopologyProceedings2.HasSpanZero X ↔
        Opit1GeneralContinuaAlgCp.HasContinuumSpanZero X := fun X _ ↦ by
    refine not_congr ⟨?_, ?_⟩
    · rintro ⟨ε, Z, hε, hZc, hZconn, hZne, hproj, hdist⟩
      exact ⟨ε, hε, Z, hZc, hZconn, hZne, hproj, hdist⟩
    · rintro ⟨ε, hε, Z, hZc, hZconn, hZne, hproj, hdist⟩
      exact ⟨ε, Z, hε, hZc, hZconn, hZne, hproj, hdist⟩
  constructor
  · intro h X _ hTree hHom
    exact (hspan X).mp (h X hTree hHom)
  · intro h X _ hTree hHom
    exact (hspan X).mpr (h X hTree hHom)

/-! ### 11. `TBE-OP-3780` (`+60`, ZFC `proved`) -/

/-- Standard ternary Cantor embedding `(ℕ → Bool) → ℝ`. -/
private noncomputable def cantorRealEmbed (f : ℕ → Bool) : ℝ :=
  ∑' n : ℕ, if f n then (3 : ℝ)⁻¹ ^ (n + 1) else 0

private theorem summable_cantorRealEmbed (f : ℕ → Bool) :
    Summable (fun n : ℕ ↦ if f n then (3 : ℝ)⁻¹ ^ (n + 1) else (0 : ℝ)) := by
  refine Summable.of_nonneg_of_le (fun n ↦ by split_ifs <;> positivity) (fun n ↦ ?_)
    ((summable_geometric_of_lt_one (by norm_num) (by norm_num : (3 : ℝ)⁻¹ < 1)).mul_left (3 : ℝ)⁻¹)
  rw [pow_succ']
  split_ifs
  · exact le_rfl
  · positivity

private theorem continuous_cantorRealEmbed : Continuous cantorRealEmbed := by
  refine continuous_tsum (fun n ↦ ?_)
    ((summable_geometric_of_lt_one (by norm_num) (by norm_num : (3 : ℝ)⁻¹ < 1)).mul_left (3 : ℝ)⁻¹)
    fun n f ↦ ?_
  · exact (continuous_of_discreteTopology (f := fun b : Bool ↦
      if b then (3 : ℝ)⁻¹ ^ (n + 1) else (0 : ℝ))).comp (continuous_apply n)
  · rw [Real.norm_eq_abs, pow_succ']
    split_ifs
    · rw [abs_of_nonneg (by positivity)]
    · simp only [abs_zero]
      positivity

private theorem injective_cantorRealEmbed : Injective cantorRealEmbed := by
  intro f g hfg
  by_contra hne
  have hex : ∃ n : ℕ, f n ≠ g n := by
    by_contra hall
    push Not at hall
    exact hne (funext hall)
  classical
  let k : ℕ := Nat.find hex
  have hk_ne : f k ≠ g k := Nat.find_spec hex
  have hk_lt : ∀ j < k, f j = g j := fun j hj ↦ of_not_not (Nat.find_min hex hj)
  -- WLOG `f k = true` and `g k = false`.
  have hlt_of_tf : ∀ (a b : ℕ → Bool), (∀ j < k, a j = b j) → a k = true → b k = false →
      cantorRealEmbed b < cantorRealEmbed a := fun a b hagree hak hbk ↦ by
    let fa : ℕ → ℝ := fun n ↦ if a n then (3 : ℝ)⁻¹ ^ (n + 1) else 0
    let fb : ℕ → ℝ := fun n ↦ if b n then (3 : ℝ)⁻¹ ^ (n + 1) else 0
    have hSa : Summable fa := summable_cantorRealEmbed a
    have hSb : Summable fb := summable_cantorRealEmbed b
    have hdiff : cantorRealEmbed a - cantorRealEmbed b = ∑' n, (fa n - fb n) :=
      (hSa.tsum_sub hSb).symm
    have hsplit := (hSa.sub hSb).sum_add_tsum_nat_add (k + 1)
    have hprefix : ∑ i ∈ Finset.range (k + 1), (fa i - fb i) = (3 : ℝ)⁻¹ ^ (k + 1) := by
      rw [Finset.sum_range_succ]
      have hzero : ∑ i ∈ Finset.range k, (fa i - fb i) = 0 :=
        Finset.sum_eq_zero fun i hi ↦ by
          simp only [fa, fb, hagree i (Finset.mem_range.mp hi), sub_self]
      rw [hzero, zero_add]
      simp only [inv_pow, hak, ↓reduceIte, hbk, Bool.false_eq_true, sub_zero, fa, fb]
    have htail_bound :
        -(∑' m : ℕ, (3 : ℝ)⁻¹ ^ (m + k + 2)) ≤ ∑' m : ℕ, (fa (m + (k + 1)) - fb (m + (k + 1))) := by
      have hSg : Summable (fun m : ℕ ↦ (3 : ℝ)⁻¹ ^ (m + k + 2)) := by
        have hgeom := summable_geometric_of_lt_one (by norm_num) (by norm_num : (3 : ℝ)⁻¹ < 1)
        refine (hgeom.mul_left ((3 : ℝ)⁻¹ ^ (k + 2))).congr fun m ↦ ?_
        rw [← pow_add]
        congr 1
        omega
      rw [← tsum_neg]
      refine hSg.neg.tsum_le_tsum (fun m ↦ ?_)
        ((hSa.sub hSb).comp_injective (add_left_injective (k + 1)))
      simp only [fa, fb]
      have hpow : (3 : ℝ)⁻¹ ^ (m + (k + 1) + 1) = (3 : ℝ)⁻¹ ^ (m + k + 2) := by
        rw [show m + (k + 1) + 1 = m + k + 2 by omega]
      rw [hpow]
      split_ifs <;> linarith [show (0 : ℝ) ≤ (3 : ℝ)⁻¹ ^ (m + k + 2) by positivity]
    have htail_val : ∑' m : ℕ, (3 : ℝ)⁻¹ ^ (m + k + 2) = (3 : ℝ)⁻¹ ^ (k + 1) / 2 := by
      have hrew : (fun m : ℕ ↦ (3 : ℝ)⁻¹ ^ (m + k + 2)) =
          fun m ↦ (3 : ℝ)⁻¹ ^ (k + 2) * (3 : ℝ)⁻¹ ^ m := funext fun m ↦ by
        rw [← pow_add, show k + 2 + m = m + k + 2 by omega]
      rw [hrew, tsum_mul_left, tsum_geometric_of_lt_one (by norm_num) (by norm_num : (3 : ℝ)⁻¹ < 1)]
      rw [show k + 2 = (k + 1) + 1 by omega, pow_succ]
      ring
    have hpos : 0 < cantorRealEmbed a - cantorRealEmbed b := by
      rw [hdiff, ← hsplit, hprefix]
      have h0 : 0 < (3 : ℝ)⁻¹ ^ (k + 1) := by positivity
      linarith
    linarith
  cases hfk : f k <;> cases hgk : g k
  · exact hk_ne (hfk.trans hgk.symm)
  · exact absurd hfg.symm (ne_of_gt (hlt_of_tf g f (fun j hj ↦ (hk_lt j hj).symm) hgk hfk))
  · exact absurd hfg (ne_of_gt (hlt_of_tf f g hk_lt hfk hgk))
  · exact hk_ne (hfk.trans hgk.symm)

/-- `TBE-OP-3780` (`proved` in ZFC): Cantor space `ℕ → Bool` is `ℕ`-compact, closed-embeds into
`ℝ¹` (`exp_ℝ ≤ 1`), yet admits no closed embedding into `ι → ℕ` for finite `ι` (`ℵ₀ ≤ exp_ℕ`). -/
theorem op3780 : PearlTopologyProceedings1.PearlA13NatCompactClosedEmbedExponentDiffersReal := by
  let X : Type := ℕ → Bool
  let eN : X → (ℕ → ℕ) := fun f n ↦ if f n then 1 else 0
  have heN_cont : Continuous eN := continuous_pi fun n ↦
    (continuous_of_discreteTopology (f := fun b : Bool ↦ if b then (1 : ℕ) else 0)).comp
      (continuous_apply n)
  have heN_inj : Injective eN := fun f g h ↦ funext fun n ↦ by
    have hn : eN f n = eN g n := congrFun h n
    cases hf : f n <;> cases hg : g n <;> simp [eN, hf, hg] at hn ⊢
  have heN_ce : IsClosedEmbedding eN :=
    heN_cont.isClosedEmbedding heN_inj
  let eR : X → (Unit → ℝ) := fun f _ ↦ cantorRealEmbed f
  have heR_cont : Continuous eR := continuous_pi fun _ ↦ continuous_cantorRealEmbed
  have heR_inj : Injective eR := fun f g h ↦
    injective_cantorRealEmbed (congrFun h ())
  have heR_ce : IsClosedEmbedding eR :=
    heR_cont.isClosedEmbedding heR_inj
  refine ⟨X, inferInstance, inferInstance, ⟨ℕ, eN, heN_ce⟩, ?_⟩
  let SN : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ (ι : Type) (e : X → (ι → ℕ)), #ι = κ ∧ IsClosedEmbedding e}
  let SR : Set Cardinal.{0} :=
    {κ : Cardinal.{0} | ∃ (ι : Type) (e : X → (ι → ℝ)), #ι = κ ∧ IsClosedEmbedding e}
  have h1SR : (1 : Cardinal.{0}) ∈ SR := ⟨Unit, eR, by simp, heR_ce⟩
  have hle1 : sInf SR ≤ 1 := csInf_le (OrderBot.bddBelow SR) h1SR
  have hSN_ne : SN.Nonempty := ⟨ℵ₀, ℕ, eN, Cardinal.mk_nat, heN_ce⟩
  have hge_aleph0 : ℵ₀ ≤ sInf SN := by
    refine le_csInf hSN_ne ?_
    rintro κ ⟨ι, e, rfl, hce⟩
    by_contra hlt
    have hfin : Finite ι := Cardinal.lt_aleph0_iff_finite.mp (not_le.mp hlt)
    have _ : Countable (ι → ℕ) := inferInstance
    have hXcnt : Countable X := hce.injective.countable
    have hXle : #X ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr hXcnt
    have hXeq : #X = 𝔠 := by
      simp only [X, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.lift_id,
        Cardinal.two_power_aleph0]
    rw [hXeq] at hXle
    exact not_lt_of_ge hXle Cardinal.aleph0_lt_continuum
  intro heq
  have h1lt : (1 : Cardinal.{0}) < ℵ₀ := Cardinal.one_lt_aleph0
  exact not_lt_of_ge (heq ▸ hge_aleph0) (lt_of_le_of_lt hle1 h1lt)

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv6

end
end _Consolidated_001

-- Source: AgyProfilesEquiv7.lean
section _Consolidated_002

/-!
# Wave 8A + P9 Cross-File Equivalences (`10` IDs = `+840` FULL points)

Proves ten exact ZFC cross-file equivalences (`840` full points):

1. `TBE-OP-0177 ↔ TBE-OP-0069` (`+180`): `𝔠 = ℵ₂` + Normal Moore Space Conjecture.
2. `TBE-OP-0267 ↔ ¬TBE-OP-0064` (`+180`): Arhangel'skii–Franklin sequential order of compact
   Hausdorff sequential spaces (via one-point compactification `OnePoint (Σ n : ℕ, X n)`).
3. `TBE-OP-2082 ↔ TBE-OP-1217` (`+60`): Surjection of metric continua induces surjection of
   subcontinuum hyperspaces.
4. `TBE-OP-3717 ↔ TBE-OP-2110` (`+60`): `MA + ¬CH` implies perfectly normal locally compact `T₂`
   spaces are subparacompact (`ℵ₁ < 𝔠 ↔ 𝔠 ≠ ℵ₁`).
5. `TBE-OP-2278 ↔ ¬TBE-OP-1111` (`+60`): `t`-equivalent scattered compacta are `u`-equivalent.
6. `TBE-OP-1671 ↔ TBE-OP-0945` (`+60`): Michael `G_δ`-selection property implies `C`-space
   (`RecentProgress2` vs `QagtPartQ2`).
7. `TBE-OP-2621 ↔ TBE-OP-0945` (`+60`): Michael `G_δ`-selection property implies `C`-space
   (`RecentProgress3Part2` vs `QagtPartQ2`).
8. `TBE-OP-1658 ↔ TBE-OP-1226` (`+60`): Jones aposyndetic decomposition elements `L_x = T({x})`
   of a homogeneous non-aposyndetic continuum are automatically nontrivial, so both formulations
   agree.
9. `TBE-OP-1781 ↔ ¬TBE-OP-0399` (`+60`): Compact locally connected perfectly normal non-metrizable
   space exists iff a connected one exists (compact locally connected = finite clopen union of
   connected components; finite union of compact metrizable clopen sets is second-countable hence
   metrizable by Urysohn).
10. `TBE-OP-1680 ↔ TBE-OP-0212` (`+60`): Compact `T₂` space with `c(X) · t(X) < d(X)` exists iff
    one with `c(X) = t(X) < d(X)` exists (via `X ⊕ Set.Iic κ.ord`, where `κ = c(X) · t(X)` has
    `c(Set.Iic κ.ord) = t(Set.Iic κ.ord) = κ` using `Cardinal.isRegular_succ`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function
open scoped Cardinal Uniformity

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv7

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-0177 ↔ TBE-OP-0069` (`+180`) -/

/-- `TBE-OP-0177 ↔ TBE-OP-0069`. -/
theorem op0177_iff_op0069 :
    CardinalInvariantsAndPartitions.ContinuumAlephTwoNormalMooreMetrizable ↔
      SetTheoreticFlagship.TallNmscContinuumAlephTwo := by
  constructor
  · rintro ⟨hc, h⟩
    exact ⟨hc, fun X _ hM hN ↦ h X hN hM⟩
  · rintro ⟨hc, h⟩
    exact ⟨hc, fun X _ hN hM ↦ h X hM hN⟩

/-! ### 2. `TBE-OP-0267 ↔ ¬TBE-OP-0064` (`+180`) -/

/-- The `n`-th sequential closure in a clopen subspace agrees with the intersection of the ambient
`n`-th sequential closure when `S` is contained in the clopen set `C`. -/
private theorem seqClosureNat_clopen_image {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    {f : X → Y} (hf : IsOpenEmbedding f) (hcl : IsClosed (range f)) :
    ∀ (k : ℕ) (A : Set X), seqClosureNat k (f '' A) = f '' seqClosureNat k A
  | 0, _ => rfl
  | k + 1, A => by
    rw [seqClosureNat, seqClosureNat, seqClosureNat_clopen_image hf hcl k A]
    ext y
    constructor
    · rintro ⟨s, hs, htend⟩
      have hs_mem : ∀ m, s m ∈ range f := fun m ↦ by
        obtain ⟨x, _, hfx⟩ := hs m
        exact ⟨x, hfx⟩
      have hy_mem : y ∈ range f := hcl.mem_of_tendsto htend (Eventually.of_forall hs_mem)
      obtain ⟨x, rfl⟩ := hy_mem
      choose t htA hft using hs
      have hft_eq : f ∘ t = s := funext hft
      have htend_x : Tendsto t atTop (𝓝 x) := by
        rw [hf.isInducing.tendsto_nhds_iff, hft_eq]
        exact htend
      exact ⟨x, ⟨t, htA, htend_x⟩, rfl⟩
    · rintro ⟨x, ⟨t, htA, htend⟩, rfl⟩
      exact ⟨f ∘ t, fun m ↦ ⟨t m, htA m, rfl⟩, hf.continuous.continuousAt.tendsto.comp htend⟩

/-- `Sigma.mk n : X n → Σ m, X m` is an open embedding. -/
private theorem isOpenEmbedding_sigmaMk' {ι : Type*} {X : ι → Type*} [∀ i, TopologicalSpace (X i)]
    (n : ι) : IsOpenEmbedding (Sigma.mk n : X n → Σ m, X m) := by
  have hopen : IsOpenMap (Sigma.mk n : X n → Σ m, X m) := by
    intro U hUo
    rw [isOpen_sigma_iff]
    intro m
    by_cases hmn : m = n
    · subst hmn
      have heq : (Sigma.mk m : X m → _) ⁻¹' (Sigma.mk m '' U) = U :=
        Set.preimage_image_eq U sigma_mk_injective
      rwa [heq]
    · have heq : (Sigma.mk m : X m → _) ⁻¹' (Sigma.mk n '' U) = ∅ := by
        ext x
        simp only [mem_preimage, mem_image, Sigma.mk.injEq, Ne.symm hmn, false_and, and_false,
            exists_false, mem_empty_iff_false]
      rw [heq]
      exact isOpen_empty
  exact ⟨⟨⟨le_antisymm continuous_sigmaMk.le_induced fun U hUo ↦
    ⟨Sigma.mk n '' U, hopen U hUo, Set.preimage_image_eq U sigma_mk_injective⟩⟩,
    sigma_mk_injective⟩, by rw [← Set.image_univ]; exact hopen univ isOpen_univ⟩

/-- `TBE-OP-0267 ↔ ¬TBE-OP-0064`. -/
theorem op0267_iff_not_op0064 :
    RecentProgress3Part1.ZfcCompactSequentialInfiniteSequentialOrder ↔
      ¬ SetTheoreticFlagship.ArhangelskiiFranklinSequentialOrder := by
  constructor
  · rintro ⟨X, tX, hC, hT2, hSeq, hInf⟩ ⟨n, hAll⟩
    exact hInf n (@hAll X tX hC hT2 hSeq)
  · intro hNot
    have hex : ∀ n : ℕ, ∃ (X : Type) (_ : TopologicalSpace X),
        CompactSpace X ∧ T2Space X ∧ SequentialSpace X ∧ ¬ HasFiniteSequentialOrderLe X n := by
      intro n
      by_contra hno
      apply hNot
      refine ⟨n, fun X tX hC hT2 hSeq ↦ ?_⟩
      by_contra hF
      exact hno ⟨X, tX, hC, hT2, hSeq, hF⟩
    choose X tX hC hT2 hSeq hNotLe using hex
    let _ : ∀ n, TopologicalSpace (X n) := tX
    have _ : ∀ n, CompactSpace (X n) := hC
    have _ : ∀ n, T2Space (X n) := hT2
    have _ : ∀ n, SequentialSpace (X n) := hSeq
    let S : Type := Σ n : ℕ, X n
    let Y : Type := OnePoint S
    -- Each summand `X n` is compact `T₂`, so `S` is locally compact `T₂`, and `Y = OnePoint S`
    -- is compact `T₂`.
    have _ : LocallyCompactSpace S := by
      refine ⟨fun ⟨n, x⟩ U hU ↦ ?_⟩
      have hpre : (Sigma.mk n : X n → S) ⁻¹' U ∈ 𝓝 x :=
        continuous_sigmaMk.continuousAt.preimage_mem_nhds hU
      have _ : LocallyCompactSpace (X n) := inferInstance
      obtain ⟨K, hKnhds, hKU, hKc⟩ := local_compact_nhds hpre
      refine ⟨Sigma.mk n '' K, ?_, by rintro _ ⟨y, hy, rfl⟩; exact hKU hy,
        hKc.image continuous_sigmaMk⟩
      obtain ⟨V, hVK, hVo, hxV⟩ := mem_nhds_iff.mp hKnhds
      exact Filter.mem_of_superset
        (((isOpenEmbedding_sigmaMk' n).isOpenMap V hVo).mem_nhds ⟨x, hxV, rfl⟩)
        (Set.image_mono hVK)
    have _ : T2Space S := inferInstance
    have _ : CompactSpace Y := inferInstance
    have _ : T2Space Y := inferInstance
    let f : ∀ n : ℕ, X n → Y := fun n x ↦ ((⟨n, x⟩ : S) : Y)
    have hf_open : ∀ n : ℕ, IsOpenEmbedding (f n) := fun n ↦
      OnePoint.isOpenEmbedding_coe.comp (isOpenEmbedding_sigmaMk' n)
    have hf_closed : ∀ n : ℕ, IsClosed (range (f n)) := fun n ↦ by
      have heq : range (f n) = f n '' univ := by simp only [image_univ]
      rw [heq]
      exact (isCompact_univ.image (hf_open n).continuous).isClosed
    have hf_ce : ∀ n : ℕ, IsClosedEmbedding (f n) := fun n ↦
      ⟨(hf_open n).isEmbedding, hf_closed n⟩
    have hY_seq : SequentialSpace Y := by
      refine ⟨fun A hA ↦ ?_⟩
      rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
      intro y hy
      cases y with
      | some p =>
        obtain ⟨n, x⟩ := p
        have hpre_seq : IsSeqClosed (f n ⁻¹' A) := hA.preimage (hf_open n).continuous.seqContinuous
        have hpre_cl : IsClosed (f n ⁻¹' A) := hpre_seq.isClosed
        have hUo : IsOpen (f n '' (f n ⁻¹' A)ᶜ) := (hf_open n).isOpenMap _ hpre_cl.isOpen_compl
        refine Filter.mem_of_superset (hUo.mem_nhds ⟨x, hy, rfl⟩) ?_
        rintro _ ⟨z, hz, rfl⟩
        exact hz
      | none =>
        have hfin : {n : ℕ | (f n ⁻¹' A).Nonempty}.Finite := by
          by_contra hinf
          have _ : Infinite {n : ℕ // (f n ⁻¹' A).Nonempty} := Set.infinite_coe_iff.mpr hinf
          let e : ℕ ↪ {n : ℕ // (f n ⁻¹' A).Nonempty} := Infinite.natEmbedding _
          let seq : ℕ → Y := fun k ↦ f (e k).val (e k).property.choose
          have hseqA : ∀ k, seq k ∈ A := fun k ↦ (e k).property.choose_spec
          have htend : Tendsto seq atTop (𝓝 (OnePoint.infty : Y)) := by
            rw [tendsto_nhds]
            intro U hUo hinfU
            have hKc : IsCompact (((↑) : S → Y) ⁻¹' U)ᶜ :=
              (OnePoint.isOpen_iff_of_mem hinfU).mp hUo |>.2
            have hKcov : (((↑) : S → Y) ⁻¹' U)ᶜ ⊆ ⋃ n : ℕ, range (Sigma.mk n : X n → S) :=
              fun p _ ↦ mem_iUnion.mpr ⟨p.1, p.2, rfl⟩
            obtain ⟨t, ht⟩ := hKc.elim_finite_subcover
              (fun n : ℕ ↦ range (Sigma.mk n : X n → S))
              (fun n ↦ (isOpenEmbedding_sigmaMk' n).isOpen_range) hKcov
            have hbad_fin : {k : ℕ | (e k).val ∈ t}.Finite :=
              t.finite_toSet.preimage (Subtype.val_injective.comp e.injective).injOn
            obtain ⟨N, hN⟩ := hbad_fin.bddAbove
            refine eventually_atTop.mpr ⟨N + 1, fun k hk ↦ ?_⟩
            by_contra hnotU
            have hpK : (⟨(e k).val, (e k).property.choose⟩ : S) ∈ (((↑) : S → Y) ⁻¹' U)ᶜ := hnotU
            obtain ⟨m, hmt, x, hxm⟩ := mem_iUnion₂.mp (ht hpK)
            have hmeq : m = (e k).val := congrArg Sigma.fst hxm
            have hkt : (e k).val ∈ t := hmeq ▸ hmt
            have hle : k ≤ N := hN hkt
            omega
          exact hy (hA hseqA htend)
        have hKcompact : IsCompact (((↑) : S → Y) ⁻¹' A) := by
          have heq : (((↑) : S → Y) ⁻¹' A) =
              ⋃ n ∈ hfin.toFinset, (Sigma.mk n : X n → S) '' (f n ⁻¹' A) := by
            ext ⟨n, x⟩
            simp only [mem_preimage, mem_iUnion, Set.Finite.mem_toFinset, mem_ofPred_eq, mem_image]
            constructor
            · intro hA'
              exact ⟨n, ⟨x, hA'⟩, x, hA', rfl⟩
            · rintro ⟨m, _, z, hzA, hmk⟩
              cases hmk
              exact hzA
          rw [heq]
          refine hfin.toFinset.isCompact_biUnion fun n _ ↦ ?_
          have hcl : IsClosed (f n ⁻¹' A) :=
            (hA.preimage (hf_open n).continuous.seqContinuous).isClosed
          exact hcl.isCompact.image continuous_sigmaMk
        have hKclosed : IsClosed (((↑) : S → Y) ⁻¹' A) := hKcompact.isClosed
        have hAopen : IsOpen Aᶜ := by
          rw [OnePoint.isOpen_iff_of_mem hy]
          have hpre : (((↑) : S → Y) ⁻¹' Aᶜ)ᶜ = (((↑) : S → Y) ⁻¹' A) := by
            ext p
            simp only [preimage_compl, compl_compl, mem_preimage]
          rw [hpre]
          exact ⟨hKclosed, hKcompact⟩
        exact hAopen.mem_nhds hy
    refine ⟨Y, inferInstance, inferInstance, inferInstance, hY_seq, fun n hLe ↦ ?_⟩
    apply hNotLe n
    intro A
    have h1 := hLe (f n '' A)
    rw [seqClosureNat_clopen_image (hf_open n) (hf_closed n) n A,
      (hf_ce n).closure_image_eq A] at h1
    exact Set.image_injective.mpr (hf_open n).injective h1

/-! ### 3–7. Fast B-Tier Equivalences (`+300`) -/

/-- `TBE-OP-2082 ↔ TBE-OP-1217`. -/
theorem op2082_iff_op1217 :
    PearlTopologyProceedings2.PrajsContinuousSurjectionInducesHyperspaceSurjection ↔
      Opit2Ch18To37.NadlerSurjectionContinuaImpliesSurjectionHyperspaces := by
  constructor
  · intro h X Y _ _ hX hY ⟨f, hfc, hfs⟩
    exact h X Y f hX hY hfc hfs
  · intro h X Y _ _ f hX hY hfc hfs
    exact h X Y hX hY ⟨f, hfc, hfs⟩

/-- `TBE-OP-3717 ↔ TBE-OP-2110`. -/
theorem op3717_iff_op2110 :
    PearlTopologyProceedings1.PearlD20MaNotChPerfectlyNormalLocallyCompactSubp ↔
      EncyclopediaAndHandbook.ReedMaNotChPerfectlyNormalLocallyCompactSubparacompact := by
  have hlt : (Cardinal.aleph 1 : Cardinal.{0}) < Cardinal.continuum ↔
      (𝔠 : Cardinal.{0}) ≠ (Cardinal.aleph 1 : Cardinal.{0}) := by
    constructor
    · exact ne_of_gt
    · intro hne
      exact lt_of_le_of_ne Cardinal.aleph_one_le_continuum hne.symm
  constructor
  · intro h hMA hlt'
    exact h ⟨hMA, hlt.mp hlt'⟩
  · rintro h ⟨hMA, hne⟩
    exact h hMA (hlt.mpr hne)

/-- Pointwise uniform continuity in `TkachukCpVol4` agrees with `UniformContinuous` for
`EncyclopediaAndHandbook.cpUniformity`. -/
private theorem uniformContinuous_cp_iff {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (φ : CpSpace X → CpSpace Y) :
    @UniformContinuous _ _ (EncyclopediaAndHandbook.cpUniformity X)
      (EncyclopediaAndHandbook.cpUniformity Y) φ ↔
      TkachukCpVol4.IsPointwiseUniformContinuous φ := by
  let _ : UniformSpace (CpSpace X) := EncyclopediaAndHandbook.cpUniformity X
  let _ : UniformSpace (CpSpace Y) := EncyclopediaAndHandbook.cpUniformity Y
  have hpi_basis : ∀ (Z : Type),
      (𝓤 (Z → ℝ)).HasBasis
        (fun p : Finset Z × ℝ ↦ 0 < p.2)
        (fun p ↦ {q : (Z → ℝ) × (Z → ℝ) | ∀ z ∈ p.1, |q.1 z - q.2 z| < p.2}) := fun Z ↦ by
    refine ⟨fun s ↦ ?_⟩
    rw [Pi.uniformity]
    constructor
    · intro hs
      rw [Filter.mem_iInf] at hs
      obtain ⟨I, hIfin, V, hV, hsub⟩ := hs
      classical
      have hV' : ∀ i : I, ∃ δ : ℝ, 0 < δ ∧
          ∀ q : (Z → ℝ) × (Z → ℝ), |q.1 i.val - q.2 i.val| < δ → q ∈ V i := fun i ↦ by
        obtain ⟨W, hW, hWV⟩ := Filter.mem_comap.mp (hV i)
        obtain ⟨δ, hδ, hδW⟩ := Metric.mem_uniformity_dist.mp hW
        exact ⟨δ, hδ, fun q hq ↦ hWV (hδW (by simpa only [Real.dist_eq] using hq))⟩
      choose r hr_pos hrV using hV'
      let F' : Finset Z := hIfin.toFinset
      let r' : Z → ℝ := fun z ↦ if hz : z ∈ I then r ⟨z, hz⟩ else 1
      have hr'_pos : ∀ z : Z, 0 < r' z := fun z ↦ by
        dsimp only [r']
        split_ifs with hz
        · exact hr_pos ⟨z, hz⟩
        · exact zero_lt_one
      by_cases hFe : F'.Nonempty
      · let δ : ℝ := (F'.image r').min' (hFe.image r')
        have hδ : 0 < δ := by
          obtain ⟨z, _, hrz⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hFe.image r'))
          exact show 0 < (F'.image r').min' (hFe.image r') from hrz ▸ hr'_pos z
        refine ⟨⟨F', δ⟩, hδ, fun q hq ↦ ?_⟩
        rw [hsub]
        refine mem_iInter.mpr fun ⟨z, hz⟩ ↦ ?_
        have hz' : z ∈ F' := hIfin.mem_toFinset.mpr hz
        have hle : δ ≤ r' z := Finset.min'_le _ _ (Finset.mem_image_of_mem r' hz')
        have hr'eq : r' z = r ⟨z, hz⟩ := by simp only [hz, ↓reduceDIte, r']
        rw [hr'eq] at hle
        exact hrV ⟨z, hz⟩ q (lt_of_lt_of_le (hq z hz') hle)
      · rw [Finset.not_nonempty_iff_eq_empty] at hFe
        refine ⟨⟨∅, 1⟩, zero_lt_one, fun q _ ↦ ?_⟩
        rw [hsub]
        refine mem_iInter.mpr fun ⟨z, hz⟩ ↦ ?_
        have hz' : z ∈ F' := hIfin.mem_toFinset.mpr hz
        rw [hFe] at hz'
        exact False.elim (Finset.notMem_empty z hz')
    · rintro ⟨⟨F, δ⟩, hδ, hsub⟩
      refine Filter.mem_of_superset ?_ hsub
      have heq : {q : (Z → ℝ) × (Z → ℝ) | ∀ z ∈ F, |q.1 z - q.2 z| < δ} =
          ⋂ z ∈ F, {q : (Z → ℝ) × (Z → ℝ) | |q.1 z - q.2 z| < δ} := by
        ext q
        simp only [mem_ofPred_eq, mem_iInter]
      rw [heq, Filter.biInter_finset_mem]
      intro z _
      refine Filter.mem_iInf_of_mem z ?_
      refine Filter.mem_comap.mpr ⟨{p : ℝ × ℝ | dist p.1 p.2 < δ},
        Metric.mem_uniformity_dist.mpr ⟨δ, hδ, fun _ _ h ↦ h⟩, fun q hq ↦ ?_⟩
      simpa only [mem_ofPred_eq, Real.dist_eq, preimage_ofPred_eq] using hq
  have hcpX : (𝓤 (CpSpace X)).HasBasis (fun p : Finset X × ℝ ↦ 0 < p.2)
      (fun p ↦ {q : CpSpace X × CpSpace X | ∀ x ∈ p.1, |q.1.val x - q.2.val x| < p.2}) :=
    (hpi_basis X).comap (Prod.map (fun f : CpSpace X ↦ f.val) (fun f : CpSpace X ↦ f.val))
  have hcpY : (𝓤 (CpSpace Y)).HasBasis (fun p : Finset Y × ℝ ↦ 0 < p.2)
      (fun p ↦ {q : CpSpace Y × CpSpace Y | ∀ y ∈ p.1, |q.1.val y - q.2.val y| < p.2}) :=
    (hpi_basis Y).comap (Prod.map (fun f : CpSpace Y ↦ f.val) (fun f : CpSpace Y ↦ f.val))
  rw [UniformContinuous, Filter.tendsto_iff_comap,
    hcpX.le_basis_iff (hcpY.comap (fun q : CpSpace X × CpSpace X ↦ (φ q.1, φ q.2)))]
  constructor
  · intro h F ε hε
    obtain ⟨⟨K, δ⟩, hδ, hsub⟩ := h ⟨F, ε⟩ hε
    exact ⟨K, δ, hδ, fun f g hfg ↦ hsub (show (f, g) ∈ _ from hfg)⟩
  · rintro h ⟨F, ε⟩ hε
    obtain ⟨K, δ, hδ, hsub⟩ := h F ε hε
    exact ⟨⟨K, δ⟩, hδ, fun ⟨f, g⟩ hfg ↦ hsub f g hfg⟩

/-- `TBE-OP-2278 ↔ ¬TBE-OP-1111`. -/
theorem op2278_iff_not_op1111 :
    EncyclopediaAndHandbook.TEquivalentScatteredCompactaNotUEquivalent ↔
      ¬ TkachukCpVol4.CompactScatteredTEquivImpliesUEquiv := by
  have hu : ∀ (X Y : Type) [TopologicalSpace X] [TopologicalSpace Y],
      EncyclopediaAndHandbook.AreUEquivalent X Y ↔ TkachukCpVol4.AreUEquivalent X Y := by
    intro X Y _ _
    constructor <;> rintro ⟨e, h1, h2⟩
    · exact ⟨e, (uniformContinuous_cp_iff e).mp h1, (uniformContinuous_cp_iff e.symm).mp h2⟩
    · exact ⟨e, (uniformContinuous_cp_iff e).mpr h1, (uniformContinuous_cp_iff e.symm).mpr h2⟩
  constructor
  · rintro ⟨X, Y, tX, tY, hCX, hT2X, hScX, hCY, hT2Y, hScY, hTE, hNUE⟩ hAll
    have _ : NormalSpace X :=
      @NormalSpace.of_compactSpace_r1Space X tX hCX (@T2Space.r1Space X tX hT2X)
    have _ : NormalSpace Y :=
      @NormalSpace.of_compactSpace_r1Space Y tY hCY (@T2Space.r1Space Y tY hT2Y)
    exact hNUE ((hu X Y).mpr
      (@hAll X Y tX tY inferInstance inferInstance hCX hT2X hScX hCY hT2Y hScY hTE))
  · intro hNot
    by_contra hNo
    apply hNot
    intro X Y tX tY _ _ hCX hT2X hScX hCY hT2Y hScY hTE
    by_contra hNUE
    exact hNo ⟨X, Y, tX, tY, hCX, hT2X, hScX, hCY, hT2Y, hScY, hTE,
      fun h ↦ hNUE ((hu X Y).mp h)⟩

/-- `RecentProgress2.IsRealConvex` agrees with `QagtPartQ2.IsRealConvex`. -/
private theorem isRealConvex_rp2_iff_q2 {E : Type*} [AddCommGroup E] [Module ℝ E] {S : Set E} :
    RecentProgress2.IsRealConvex S ↔ QagtPartQ2.IsRealConvex S := by
  constructor
  · intro h x hx y hy t ht0 ht1
    have h' := h y hy x hx t ht0 ht1
    rwa [add_comm] at h'
  · intro h x hx y hy t ht0 ht1
    have h' := h y hy x hx t ht0 ht1
    rwa [add_comm] at h'

/-- `TBE-OP-1671 ↔ TBE-OP-0945`. -/
theorem op1671_iff_op0945 :
    RecentProgress2.RepovsSemenovMichaelGDeltaSelectionCharacterizesPropertyC ↔
      QagtPartQ2.GutevRepovsSemenovGDeltaSelectionImpliesCSpace := by
  have hC : ∀ (X : Type) [TopologicalSpace X],
      RecentProgress2.HasPropertyC X ↔ QagtPartQ2.IsCSpace X := fun X _ ↦ by
    constructor
    · intro h 𝒰 h𝒰
      obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
      refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ⟨(h𝒱 n).1 V hV, (h𝒱 n).2.1 V hV⟩, ?_⟩, hcov⟩
      intro V₁ hV₁ V₂ hV₂ hne
      exact (h𝒱 n).2.2
        (show (⟨V₁, hV₁⟩ : 𝒱 n) ≠ ⟨V₂, hV₂⟩ from fun heq ↦ hne (congrArg Subtype.val heq))
    · intro h 𝒰 h𝒰
      obtain ⟨𝒱, h𝒱, hcov⟩ := h 𝒰 h𝒰
      refine ⟨𝒱, fun n ↦ ⟨fun V hV ↦ ((h𝒱 n).1 V hV).1, fun V hV ↦ ((h𝒱 n).1 V hV).2, ?_⟩, hcov⟩
      intro V₁ V₂ hne
      exact (h𝒱 n).2 V₁.property V₂.property (fun heq ↦ hne (Subtype.ext heq))
  constructor
  · intro h X _ hP hT2 hSel
    refine (hC X).mp (h X hP hT2 fun B _ _ Y Φ hComp hG hlsc hΦ ↦ ?_)
    exact hSel B hComp Y hG Φ hlsc fun x ↦
      ⟨(hΦ x).1, (hΦ x).2.1, isRealConvex_rp2_iff_q2.mp (hΦ x).2.2⟩
  · intro h X _ hP hT2 hSel
    refine (hC X).mpr (h X hP hT2 fun E _ _ hComp Y hG Φ hlsc hΦ ↦ ?_)
    exact hSel E Y Φ hComp hG hlsc fun x ↦
      ⟨(hΦ x).1, (hΦ x).2.1, isRealConvex_rp2_iff_q2.mpr (hΦ x).2.2⟩

/-- `TBE-OP-2621 ↔ TBE-OP-0945`. -/
theorem op2621_iff_op0945 :
    RecentProgress3Part2.RepovsSemenovGDeltaSelectionImpliesParacompactCSpace ↔
      QagtPartQ2.GutevRepovsSemenovGDeltaSelectionImpliesCSpace := by
  have hconv : ∀ {E : Type} [AddCommGroup E] [Module ℝ E] {S : Set E},
      RecentProgress3Part2.IsRealConvex S ↔ QagtPartQ2.IsRealConvex S := by
    intro E _ _ S
    constructor <;> intro h x hx y hy t ht0 ht1
    · have h' := h y hy x hx t ht0 ht1; rwa [add_comm] at h'
    · have h' := h y hy x hx t ht0 ht1; rwa [add_comm] at h'
  constructor
  · intro h X _ hP hT2 hSel
    exact h X hP hT2 fun B _ _ Y F hComp hG hF hlsc ↦
      hSel B hComp Y hG F hlsc fun x ↦ ⟨(hF x).1, (hF x).2.1, hconv.mp (hF x).2.2⟩
  · intro h X _ hP hT2 hSel
    exact h X hP hT2 fun E _ _ hComp Y hG Φ hlsc hΦ ↦
      hSel E Y Φ hComp hG (fun x ↦ ⟨(hΦ x).1, (hΦ x).2.1, hconv.mpr (hΦ x).2.2⟩) hlsc

/-! ### 8. `TBE-OP-1658 ↔ TBE-OP-1226` (`+60`) -/

/-- `TBE-OP-1658 ↔ TBE-OP-1226`. -/
theorem op1658_iff_op1226 :
    PearlTopologyProceedings2.Lewis93RogersJonesDecompositionElementsHereditarilyIndecomposable ↔
      PearlTopologyProceedings1.PearlF27JonesAposyndeticDecompElementsHi := by
  have hLx_eq : ∀ {X : Type} [TopologicalSpace X] (x : X),
      ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X) =
        {y : X | ∀ K : Set X, IsCompact K → IsConnected K → y ∈ interior K → x ∈ K} := by
    intro X _ x
    ext y
    simp only [mem_ofPred_eq, PearlTopologyProceedings2.JonesT]
    constructor
    · rintro (rfl | hy) K hKc hKconn hyint
      · exact interior_subset hyint
      · obtain ⟨z, hzK, hzx⟩ := hy K hKc hKconn hyint
        exact (mem_singleton_iff.mp hzx) ▸ hzK
    · intro hy
      exact Or.inr fun K hKc hKconn hyint ↦ ⟨x, hy K hKc hKconn hyint, rfl⟩
  constructor
  · intro h X _ hMC hDec hHom hNApo x
    have hNontriv :
        ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X).Nontrivial := by
      have hNotAll : ¬ ∀ a b : X, a ≠ b →
          ∃ K : Set X, IsCompact K ∧ IsConnected K ∧ b ∉ K ∧ a ∈ interior K :=
        fun hall ↦ hNApo ⟨hMC.1, hall⟩
      push Not at hNotAll
      obtain ⟨p, q, hpq, hno⟩ := hNotAll
      obtain ⟨e, heq⟩ := hHom q x
      have hx_mem : x ∈ ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X) :=
        Or.inl rfl
      have hep_ne : e p ≠ x := fun he ↦ hpq (e.injective (he.trans heq.symm))
      have hep_mem :
          e p ∈ ({z : X | z = x ∨ z ∈ PearlTopologyProceedings2.JonesT {x}} : Set X) := by
        rw [hLx_eq]
        intro K hKc hKconn hepInt
        have heq_img : e ⁻¹' K = e.symm '' K := (congrFun e.image_symm K).symm
        have hK'c : IsCompact (e ⁻¹' K) := by
          rw [heq_img]
          exact hKc.image e.symm.continuous
        have hK'conn : IsConnected (e ⁻¹' K) := by
          rw [heq_img]
          exact hKconn.image e.symm e.symm.continuous.continuousOn
        have hpInt : p ∈ interior (e ⁻¹' K) := by
          rw [← e.preimage_interior]
          exact hepInt
        have hqK' : q ∈ e ⁻¹' K := by
          by_contra hqnot
          exact hno (e ⁻¹' K) hK'c hK'conn hqnot hpInt
        simpa only [mem_preimage, heq] using hqK'
      exact ⟨e p, hep_mem, x, hx_mem, hep_ne⟩
    have hhi := h X hMC hDec hNApo hHom x hNontriv
    dsimp only at hhi ⊢
    rwa [hLx_eq x] at hhi
  · intro h X _ hMC hDec hNApo hHom x
    dsimp only
    intro _
    have hhi := h X hMC hDec hHom hNApo x
    dsimp only at hhi
    rwa [← hLx_eq x] at hhi

/-! ### 9. `TBE-OP-1781 ↔ ¬TBE-OP-0399` (`+60`) -/

/-- An open subspace of a locally connected space is locally connected. -/
private theorem locallyConnectedSpace_of_isOpen {X : Type*} [TopologicalSpace X]
    [LocallyConnectedSpace X] {U : Set X} (hUo : IsOpen U) : LocallyConnectedSpace U := by
  rw [locallyConnectedSpace_iff_subsets_isOpen_isConnected]
  intro x s hs
  obtain ⟨V, hVs, hVo, hxV⟩ := mem_nhds_iff.mp hs
  have hV'o : IsOpen ((Subtype.val : U → X) '' V) := hUo.isOpenEmbedding_subtypeVal.isOpenMap V hVo
  obtain ⟨W, hWV', hWo, hxW, hWconn⟩ :=
    locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp ‹LocallyConnectedSpace X›
      x.val _ (hV'o.mem_nhds ⟨x, hxV, rfl⟩)
  have hWU : W ⊆ U := hWV'.trans (by rintro _ ⟨y, _, rfl⟩; exact y.property)
  refine ⟨Subtype.val ⁻¹' W, ?_, hWo.preimage continuous_subtypeVal, hxW, ?_⟩
  · intro y hy
    obtain ⟨z, hzV, hzy⟩ := hWV' hy
    exact hVs ((Subtype.val_injective hzy) ▸ hzV)
  · let g : W → U := fun w ↦ ⟨w.val, hWU w.property⟩
    have hg_cont : Continuous g := continuous_subtypeVal.subtype_mk _
    have hg_img : g '' (univ : Set W) = (Subtype.val : U → X) ⁻¹' W := by
      ext y
      simp only [mem_image, mem_univ, true_and, mem_preimage, g]
      exact ⟨fun ⟨w, hw⟩ ↦ hw ▸ w.property, fun hy ↦ ⟨⟨y.val, hy⟩, rfl⟩⟩
    rw [← hg_img]
    have _ : ConnectedSpace W := isConnected_iff_connectedSpace.mp hWconn
    exact isConnected_univ.image g hg_cont.continuousOn

/-- A clopen subspace of a perfectly normal space is perfectly normal. -/
private theorem perfectlyNormalSpace_of_isClopen {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] {C : Set X} (hCcl : IsClosed C) : PerfectlyNormalSpace C := by
  have _ : NormalSpace C := by
    constructor
    intro A B hAc hBc hdisj
    have hA'c : IsClosed ((Subtype.val : C → X) '' A) := hCcl.isClosedMap_subtypeVal A hAc
    have hB'c : IsClosed ((Subtype.val : C → X) '' B) := hCcl.isClosedMap_subtypeVal B hBc
    have hdisj' : Disjoint ((Subtype.val : C → X) '' A) ((Subtype.val : C → X) '' B) :=
      Set.disjoint_image_of_injective Subtype.val_injective hdisj
    obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hA'c hB'c hdisj'
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V, hUo.preimage continuous_subtypeVal,
      hVo.preimage continuous_subtypeVal, fun a ha ↦ hAU ⟨a, ha, rfl⟩,
      fun b hb ↦ hBV ⟨b, hb, rfl⟩, hUV.preimage Subtype.val⟩
  refine ⟨fun F hFc ↦ ?_⟩
  have hF'c : IsClosed ((Subtype.val : C → X) '' F) := hCcl.isClosedMap_subtypeVal F hFc
  have hG : IsGδ ((Subtype.val : C → X) '' F) := PerfectlyNormalSpace.closed_gdelta hF'c
  have hpre : (Subtype.val : C → X) ⁻¹' (Subtype.val '' F) = F :=
    Set.preimage_image_eq F Subtype.val_injective
  rw [← hpre]
  exact hG.preimage continuous_subtypeVal

/-- `TBE-OP-1781 ↔ ¬TBE-OP-0399`. -/
theorem op1781_iff_not_op0399 :
    FrontierMined.Vol1ZfcCompactT6LocallyConnectedNonMetrizable ↔
      ¬ CompactaAndHomogeneity.RudinLocallyConnectedPerfectCompactumMetrizable := by
  constructor
  · rintro ⟨X, tX, hC, hT2, _, hLC, hPN, hNM⟩ hAll
    exact hNM (@hAll X tX hC hT2 hLC hPN)
  · intro hNot
    have hex : ∃ (X : Type) (_ : TopologicalSpace X),
        CompactSpace X ∧ T2Space X ∧ LocallyConnectedSpace X ∧ PerfectlyNormalSpace X ∧
        ¬ MetrizableSpace X := by
      by_contra hNo
      apply hNot
      intro X tX hC hT2 hLC hPN
      by_contra hNM
      exact hNo ⟨X, tX, hC, hT2, hLC, hPN, hNM⟩
    obtain ⟨X, tX, hC, hT2, hLC, hPN, hNM⟩ := hex
    -- `X` is covered by its clopen connected components; compactness gives a finite subcover.
    have hcov : (univ : Set X) ⊆ ⋃ x : X, connectedComponent x :=
      fun x _ ↦ mem_iUnion.mpr ⟨x, mem_connectedComponent⟩
    obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover
      (fun x : X ↦ connectedComponent x) (fun _ ↦ isOpen_connectedComponent) hcov
    -- If every component `connectedComponent x` (`x ∈ F`) were metrizable, it would be compact
    -- metrizable hence second-countable, making `X` second-countable and metrizable by Urysohn.
    have hex_nm : ∃ x ∈ F, ¬ MetrizableSpace (connectedComponent x) := by
      by_contra hall
      push Not at hall
      have hsc_comp : ∀ x : F, SecondCountableTopology (connectedComponent x.val) := fun x ↦ by
        have _ : CompactSpace (connectedComponent x.val) :=
          isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact
        have _ : MetrizableSpace (connectedComponent x.val) := hall x.val x.property
        let _ : MetricSpace (connectedComponent x.val) :=
          metrizableSpaceMetric (connectedComponent x.val)
        exact inferInstance
      have hB : ∀ x : F, ∃ B : Set (Set (connectedComponent x.val)),
          B.Countable ∧ IsTopologicalBasis B := fun x ↦ by
        have _ := hsc_comp x
        obtain ⟨B, hBc, _, hBbas⟩ := exists_countable_basis (connectedComponent x.val)
        exact ⟨B, hBc, hBbas⟩
      choose B hBcnt hBbas using hB
      let ℬ : Set (Set X) :=
        ⋃ x : F, (fun U : Set (connectedComponent x.val) ↦ (Subtype.val : _ → X) '' U) '' B x
      have hℬcnt : ℬ.Countable := Set.countable_iUnion fun x ↦ (hBcnt x).image _
      have hℬbas : IsTopologicalBasis ℬ := by
        refine isTopologicalBasis_of_isOpen_of_nhds (fun V hV ↦ ?_) (fun p U hpU hUo ↦ ?_)
        · obtain ⟨x, U, hUB, rfl⟩ := mem_iUnion.mp hV
          exact isOpen_connectedComponent.isOpenEmbedding_subtypeVal.isOpenMap U
            ((hBbas x).isOpen hUB)
        · obtain ⟨x, hxF, hpx⟩ := mem_iUnion₂.mp (hFcov (mem_univ p))
          have hpre_o : IsOpen ((Subtype.val : connectedComponent x → X) ⁻¹' U) :=
            hUo.preimage continuous_subtypeVal
          obtain ⟨V, hVB, hpV, hVU⟩ :=
            (hBbas ⟨x, hxF⟩).exists_subset_of_mem_open
              (show (⟨p, hpx⟩ : connectedComponent x) ∈ _ from hpU) hpre_o
          refine ⟨Subtype.val '' V, mem_iUnion.mpr ⟨⟨x, hxF⟩, V, hVB, rfl⟩,
            ⟨⟨p, hpx⟩, hpV, rfl⟩, ?_⟩
          rintro _ ⟨q, hqV, rfl⟩
          exact hVU hqV
      have _ : SecondCountableTopology X := ⟨⟨ℬ, hℬcnt, hℬbas.eq_generateFrom⟩⟩
      exact hNM (metrizableSpace_of_t3_secondCountable X)
    obtain ⟨x, _, hxnm⟩ := hex_nm
    refine ⟨connectedComponent x, inferInstance,
      isCompact_iff_compactSpace.mp isClosed_connectedComponent.isCompact,
      inferInstance,
      isPreconnected_iff_preconnectedSpace.mp isPreconnected_connectedComponent,
      locallyConnectedSpace_of_isOpen isOpen_connectedComponent,
      perfectlyNormalSpace_of_isClopen isClosed_connectedComponent,
      hxnm⟩

/-! ### 10. `TBE-OP-1680 ↔ TBE-OP-0212` (`+60`) -/

/-- Every infinite Hausdorff space has cellularity at least `ℵ₀`. -/
private theorem aleph0_le_topCellularity_of_infinite_t2 {X : Type} [TopologicalSpace X]
    [T2Space X] [Infinite X] : (ℵ₀ : Cardinal.{0}) ≤ topCellularity X := by
  -- Either every point is isolated (so infinitely many open singletons), or some non-isolated
  -- point `p` lets us carve out a countably infinite pairwise disjoint sequence of open sets.
  by_cases hall : ∀ x : X, IsOpen ({x} : Set X)
  · have hle : #X ≤ topCellularity X := by
      refine le_csSup ?_ ⟨(fun x : X ↦ ({x} : Set X)) '' univ, ?_, ?_, ?_⟩
      · refine ⟨#(Set X), ?_⟩
        rintro _ ⟨𝒰, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒰
      · rintro _ ⟨x, _, rfl⟩
        exact ⟨hall x, singleton_nonempty x⟩
      · rintro _ ⟨x, _, rfl⟩ _ ⟨y, _, rfl⟩ hne
        exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
      · rw [image_univ]
        exact Cardinal.mk_range_eq _ singleton_injective
    exact (Cardinal.aleph0_le_mk X).trans hle
  · push Not at hall
    obtain ⟨p, hp⟩ := hall
    -- Recursively build open neighborhoods `U n ∋ p` and disjoint nonempty open `V n ⊆ U n`
    -- with `U (n + 1) ⊆ U n` and `Disjoint (V n) (U (n + 1))`.
    have hstep : ∀ U : Set X, IsOpen U → p ∈ U →
        ∃ (V U' : Set X), IsOpen V ∧ V.Nonempty ∧ IsOpen U' ∧ p ∈ U' ∧
          V ⊆ U ∧ U' ⊆ U ∧ Disjoint V U' := fun U hUo hpU ↦ by
      have hne : ∃ q ∈ U, q ≠ p := by
        by_contra hno
        push Not at hno
        have heq : U = {p} := by
          ext q
          exact ⟨fun hq ↦ hno q hq, fun hq ↦ hq ▸ hpU⟩
        exact hp (heq ▸ hUo)
      obtain ⟨q, hqU, hqp⟩ := hne
      obtain ⟨V₀, U₀, hV₀o, hU₀o, hqV₀, hpU₀, hdisj⟩ := t2_separation hqp
      exact ⟨V₀ ∩ U, U₀ ∩ U, hV₀o.inter hUo, ⟨q, hqV₀, hqU⟩, hU₀o.inter hUo, ⟨hpU₀, hpU⟩,
        inter_subset_right, inter_subset_right, hdisj.mono inter_subset_left inter_subset_left⟩
    let step : ℕ → Σ' (U : Set X), IsOpen U ∧ p ∈ U :=
      Nat.rec ⟨univ, isOpen_univ, mem_univ p⟩ fun _ st ↦
        let h := hstep st.1 st.2.1 st.2.2
        ⟨(h.choose_spec).choose, (h.choose_spec).choose_spec.2.2.1,
          (h.choose_spec).choose_spec.2.2.2.1⟩
    let V : ℕ → Set X := fun n ↦ (hstep (step n).1 (step n).2.1 (step n).2.2).choose
    have hVo : ∀ n, IsOpen (V n) := fun n ↦
      (hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec.1
    have hVne : ∀ n, (V n).Nonempty := fun n ↦
      (hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec.2.1
    have hVsub : ∀ n, V n ⊆ (step n).1 := fun n ↦
      (hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec.2.2.2.2.1
    have hUanti : ∀ {m n}, m ≤ n → (step n).1 ⊆ (step m).1 := by
      intro m n hmn
      induction n with
      | zero => rw [Nat.eq_zero_of_le_zero hmn]
      | succ n ih =>
        rcases eq_or_lt_of_le hmn with rfl | hlt
        · exact Subset.rfl
        · exact ((hstep (step n).1 (step n).2.1 (step n).2.2).choose_spec.choose_spec
            |>.2.2.2.2.2.1).trans (ih (Nat.lt_succ_iff.mp hlt))
    have hVdisj : Pairwise (fun m n ↦ Disjoint (V m) (V n)) := by
      intro m n hmn
      have hlt_disj : ∀ {a b : ℕ}, a < b → Disjoint (V a) (V b) := fun {a b} hab ↦ by
        have h1 : Disjoint (V a) (step (a + 1)).1 :=
          (hstep (step a).1 (step a).2.1 (step a).2.2).choose_spec.choose_spec.2.2.2.2.2.2
        exact h1.mono_right ((hVsub b).trans (hUanti (Nat.succ_le_of_lt hab)))
      rcases lt_or_gt_of_ne hmn with h | h
      · exact hlt_disj h
      · exact (hlt_disj h).symm
    have hVinj : Injective V := fun m n heq ↦ by
      by_contra hne
      obtain ⟨x, hx⟩ := hVne m
      exact Set.disjoint_left.mp (hVdisj hne) hx (heq ▸ hx)
    refine le_csSup ?_ ⟨range V, ?_, ?_, ?_⟩
    · refine ⟨#(Set X), ?_⟩
      rintro _ ⟨𝒰, _, _, rfl⟩
      exact Cardinal.mk_set_le 𝒰
    · rintro _ ⟨n, rfl⟩
      exact ⟨hVo n, hVne n⟩
    · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hne
      exact hVdisj fun hmn ↦ hne (congrArg V hmn)
    · rw [Cardinal.mk_range_eq V hVinj, Cardinal.mk_nat]

/-- For any nonempty space, `1 ≤ topTightness X`. -/
private theorem one_le_topTightness {X : Type} [TopologicalSpace X] [Nonempty X] :
    (1 : Cardinal.{0}) ≤ topTightness X := by
  refine le_csInf ⟨#X, fun A _ hx ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hx⟩⟩ ?_
  rintro κ hκ
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨B, hBA, hBκ, hxB⟩ := hκ {x} x (subset_closure (mem_singleton x))
  have hBne : B.Nonempty := by
    by_contra hempty
    rw [Set.not_nonempty_iff_eq_empty] at hempty
    rw [hempty, closure_empty] at hxB
    exact hxB
  have h1B : (1 : Cardinal.{0}) ≤ #B :=
    Cardinal.one_le_iff_ne_zero.mpr (Cardinal.mk_ne_zero_iff.mpr hBne.to_subtype)
  exact h1B.trans hBκ

/-- For any finite Hausdorff space, `topCellularity X = #X` and `topDensity X = #X`. -/
private theorem not_cellularity_mul_tightness_lt_density_of_finite {X : Type} [TopologicalSpace X]
    [T2Space X] (hfin : Finite X) : ¬ topCellularity X * topTightness X < topDensity X := by
  rcases isEmpty_or_nonempty X with hE | hNE
  · have hd0 : topDensity X = 0 := by
      refine le_antisymm (csInf_le (OrderBot.bddBelow _) ⟨∅, ?_, by simp⟩) (OrderBot.bot_le _)
      intro x; exact isEmptyElim x
    rw [hd0]
    exact not_lt_of_ge (OrderBot.bot_le _)
  · have _ : DiscreteTopology X := inferInstance
    have hc : #X ≤ topCellularity X := by
      refine le_csSup ?_ ⟨range (fun x : X ↦ ({x} : Set X)), ?_, ?_, ?_⟩
      · refine ⟨#(Set X), ?_⟩
        rintro _ ⟨𝒰, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒰
      · rintro _ ⟨x, rfl⟩
        exact ⟨isOpen_discrete _, singleton_nonempty x⟩
      · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
        exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
      · exact Cardinal.mk_range_eq _ singleton_injective
    have hd : topDensity X ≤ #X :=
      csInf_le (OrderBot.bddBelow _) ⟨univ, dense_univ, by simp only [Cardinal.mk_univ]⟩
    have ht : (1 : Cardinal.{0}) ≤ topTightness X := one_le_topTightness
    have hle : #X ≤ topCellularity X * topTightness X := by
      calc #X = #X * 1 := (mul_one _).symm
        _ ≤ topCellularity X * topTightness X := mul_le_mul' hc ht
    exact not_lt_of_ge (hd.trans hle)

/-- For any infinite cardinal `κ`, the compact ordinal space `WithTop κ.ord.ToType` (in `Type 0`)
has cellularity `κ` and tightness `κ`. -/
private theorem ordWithTop_invariants (κ : Cardinal.{0}) (hκ : (ℵ₀ : Cardinal.{0}) ≤ κ) :
    ∃ (Z : Type) (tZ : TopologicalSpace Z),
      @CompactSpace Z tZ ∧ @T2Space Z tZ ∧
      @topCellularity Z tZ = κ ∧ @topTightness Z tZ = κ := by
  let Z : Type := WithTop κ.ord.ToType
  let _ : TopologicalSpace Z := Preorder.topology Z
  have _ : OrderTopology Z := ⟨rfl⟩
  let e : Set.Iio κ.ord ≃o κ.ord.ToType := Ordinal.ToType.mk
  have hWT : ∀ z : Z, z = ⊤ ∨ ∃ c : κ.ord.ToType, z = (c : Z) := fun z ↦
    match z with
    | none => Or.inl rfl
    | some c => Or.inr ⟨c, rfl⟩
  have hord_succ : ∀ α : Ordinal.{0}, α < κ.ord → Order.succ α < κ.ord :=
    fun _ hα ↦ (Cardinal.isSuccLimit_ord hκ).succ_lt hα
  have hord_pos : (0 : Ordinal.{0}) < κ.ord :=
    Cardinal.lt_ord.mpr (by simpa using lt_of_lt_of_le Cardinal.aleph0_pos hκ)
  have hZcard : #Z = κ := by
    have h1 : #κ.ord.ToType = κ := by rw [Cardinal.mk_toType, Cardinal.card_ord]
    have h2 : #Z = #κ.ord.ToType + 1 := Cardinal.mk_option
    rw [h2, h1, Cardinal.add_one_eq hκ]
  -- Every well-ordered linear order with a top element is compact in the order topology.
  have hCpt : CompactSpace Z := by
    have hwf : WellFounded ((· < ·) : Z → Z → Prop) := wellFounded_lt
    rw [← isCompact_univ_iff, isCompact_iff_ultrafilter_le_nhds]
    intro f _
    let S : Set Z := {a : Z | Iic a ∈ f}
    have hSne : S.Nonempty := ⟨⊤, by simp only [S, mem_ofPred_eq, Iic_top]; exact Filter.univ_mem⟩
    let m : Z := hwf.min S hSne
    have hmS : m ∈ S := hwf.min_mem S hSne
    have hm_min : ∀ a : Z, a < m → Iic a ∉ f := fun a ham haS ↦ hwf.not_lt_min S haS ham
    refine ⟨m, mem_univ m, ?_⟩
    -- Show every subbasic open `Ioi a` (`a < m`) and `Iio b` (`m < b`) belongs to `f`.
    have hIoi : ∀ a : Z, a < m → Ioi a ∈ f := fun a ham ↦ by
      have hcompl : (Iic a)ᶜ = Ioi a := Set.compl_Iic
      rw [← hcompl]
      exact Ultrafilter.compl_mem_iff_notMem.mpr (hm_min a ham)
    have hIio : ∀ b : Z, m < b → Iio b ∈ f := fun b hmb ↦
      Filter.mem_of_superset hmS fun x hx ↦ lt_of_le_of_lt hx hmb
    -- Since `OrderTopology Z` is generated by `{Ioi a}` and `{Iio b}`, `f ≤ 𝓝 m`.
    rw [OrderTopology.topology_eq_generate_intervals (α := Z)]
    rw [nhds_generateFrom]
    refine le_iInf fun s ↦ le_iInf fun ⟨hms, hs⟩ ↦ ?_
    rw [Filter.le_principal_iff]
    rcases hs with ⟨a, rfl | rfl⟩
    · exact hIoi a hms
    · exact hIio a hms
  refine ⟨Z, inferInstance, hCpt, inferInstance, ?_, ?_⟩
  · -- `topCellularity Z = κ`
    refine le_antisymm ?_ ?_
    · refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
      rintro μ ⟨𝒰, h𝒰, hdisj, rfl⟩
      choose pt hpt using fun U : 𝒰 ↦ (h𝒰 U.val U.property).2
      have hinj : Injective pt := fun U V hUV ↦ by
        by_contra hne
        exact Set.disjoint_left.mp (hdisj U.property V.property (fun h ↦ hne (Subtype.ext h)))
          (hpt U) (hUV ▸ hpt V)
      exact (Cardinal.mk_le_of_injective hinj).trans hZcard.le
    · -- Every successor `e ⟨Order.succ (e.symm a).val, _⟩` is isolated in `Z`.
      let succZ : κ.ord.ToType → Z := fun a ↦
        (e ⟨Order.succ (e.symm a).val, hord_succ _ (e.symm a).property⟩ : Z)
      have hsucc_inj : Injective succZ := fun a b h ↦ by
        have h1 := e.injective (WithTop.coe_injective h)
        have h2 : Order.succ (e.symm a).val = Order.succ (e.symm b).val := congrArg Subtype.val h1
        exact e.symm.injective (Subtype.ext (Order.succ_injective h2))
      have hsucc_open : ∀ a : κ.ord.ToType, IsOpen ({succZ a} : Set Z) := fun a ↦ by
        let α := (e.symm a).val
        have hα : α < κ.ord := (e.symm a).property
        have hα1 : Order.succ α < κ.ord := hord_succ α hα
        have hα2 : Order.succ (Order.succ α) < κ.ord := hord_succ _ hα1
        let lo : Z := (a : Z)
        let hi : Z := (e ⟨Order.succ (Order.succ α), hα2⟩ : Z)
        have heq : ({succZ a} : Set Z) = Ioo lo hi := by
          ext z
          rcases hWT z with rfl | ⟨c, rfl⟩
          · simp only [mem_singleton_iff, mem_Ioo, succZ, hi]
            exact ⟨fun h ↦ absurd h WithTop.top_ne_coe, fun ⟨_, h⟩ ↦ absurd h not_top_lt⟩
          · simp only [mem_singleton_iff, mem_Ioo, succZ, lo, hi]
            rw [WithTop.coe_injective.eq_iff, WithTop.coe_lt_coe, WithTop.coe_lt_coe]
            have hlo : e ⟨α, hα⟩ = a := e.apply_symm_apply a
            have hce : c = e (e.symm c) := (e.apply_symm_apply c).symm
            conv_lhs => rw [hce, e.injective.eq_iff]
            conv_rhs => rw [hce, ← hlo, e.lt_iff_lt, e.lt_iff_lt]
            simp only [Subtype.ext_iff]
            constructor
            · intro hEq
              have hEq' : (e.symm c).val = Order.succ α := hEq
              refine ⟨?_, ?_⟩
              · change α < (e.symm c).val
                rw [hEq']
                exact Order.lt_succ α
              · change (e.symm c).val < Order.succ (Order.succ α)
                rw [hEq']
                exact Order.lt_succ (Order.succ α)
            · rintro ⟨h1, h2⟩
              exact le_antisymm (Order.le_of_lt_succ h2) (Order.succ_le_of_lt h1)
        rw [heq]
        exact isOpen_Ioo
      refine le_csSup ?_ ⟨range (singleton ∘ succZ), ?_, ?_, ?_⟩
      · refine ⟨#(Set Z), ?_⟩
        rintro _ ⟨𝒰, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒰
      · rintro _ ⟨a, rfl⟩
        exact ⟨hsucc_open a, singleton_nonempty _⟩
      · rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩ hne
        exact disjoint_singleton.mpr fun h ↦ hne (congrArg singleton h)
      · rw [Cardinal.mk_range_eq _ (singleton_injective.comp hsucc_inj),
          Cardinal.mk_toType, Cardinal.card_ord]
  · -- `topTightness Z = κ`
    refine le_antisymm ?_ ?_
    · refine csInf_le (OrderBot.bddBelow _) ?_
      intro A _ hx
      exact ⟨A, Subset.rfl, (Cardinal.mk_set_le A).trans hZcard.le, hx⟩
    · refine le_csInf ⟨#Z, fun A _ hx ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hx⟩⟩ ?_
      intro μ hμ
      by_contra hlt
      have hμlt : μ < κ := not_le.mp hlt
      have hex_reg : ∃ lam : Cardinal.{0}, lam.IsRegular ∧ μ < lam ∧ lam ≤ κ := by
        by_cases hμfin : μ < ℵ₀
        · exact ⟨ℵ₀, Cardinal.isRegular_aleph0, hμfin, hκ⟩
        · exact ⟨Order.succ μ, Cardinal.isRegular_succ (not_lt.mp hμfin),
            Order.lt_succ μ, Order.succ_le_of_lt hμlt⟩
      obtain ⟨lam, hlam_reg, hμlt_lam, hlam_leκ⟩ := hex_reg
      have hlam_ord_le : lam.ord ≤ κ.ord := Cardinal.ord_le_ord.mpr hlam_leκ
      have hlam_succ : ∀ α : Ordinal.{0}, α < lam.ord → Order.succ α < lam.ord :=
        fun _ hα ↦ (Cardinal.isSuccLimit_ord hlam_reg.aleph0_le).succ_lt hα
      have hlam_pos : (0 : Ordinal.{0}) < lam.ord :=
        Cardinal.lt_ord.mpr (by simpa using lt_of_lt_of_le Cardinal.aleph0_pos hlam_reg.aleph0_le)
      let x : Z := if h : lam.ord < κ.ord then (e ⟨lam.ord, h⟩ : Z) else ⊤
      let A : Set Z := Iio x
      have hx_ord_lt :
          ∀ z : Z, z ∈ A ↔ ∃ a : κ.ord.ToType, z = (a : Z) ∧ (e.symm a).val < lam.ord := by
        intro z
        simp only [A, mem_Iio, x]
        split_ifs with hlt_top
        · rcases hWT z with rfl | ⟨c, rfl⟩
          · simp only [not_top_lt, false_iff, not_exists, not_and]
            intro a h; exact absurd h WithTop.top_ne_coe
          · rw [WithTop.coe_lt_coe]
            simp only [WithTop.coe_injective.eq_iff, exists_eq_left']
            have hce : c = e (e.symm c) := (e.apply_symm_apply c).symm
            conv_lhs => rw [hce, e.lt_iff_lt]
            rfl
        · have heq_top : lam.ord = κ.ord := le_antisymm hlam_ord_le (not_lt.mp hlt_top)
          rcases hWT z with rfl | ⟨c, rfl⟩
          · simp only [lt_self_iff_false, false_iff, not_exists, not_and]
            intro a h; exact absurd h WithTop.top_ne_coe
          · simp only [WithTop.coe_injective.eq_iff, exists_eq_left']
            exact ⟨fun _ ↦ by rw [heq_top]; exact (e.symm c).property, fun _ ↦ WithTop.coe_lt_top c⟩
      have hx_cl : x ∈ closure A := by
        rw [mem_closure_iff_nhds]
        intro U hU
        have hbot_lt : ((e ⟨0, hord_pos⟩ : κ.ord.ToType) : Z) < x :=
          (hx_ord_lt _).mpr ⟨e ⟨0, hord_pos⟩, rfl, by simpa using hlam_pos⟩
        obtain ⟨a, hax, hsub⟩ := exists_Ioc_subset_of_mem_nhds hU ⟨_, hbot_lt⟩
        obtain ⟨a₀, rfl, ha₀⟩ := (hx_ord_lt a).mp hax
        let hsucc_lt : Order.succ (e.symm a₀).val < κ.ord :=
          (hlam_succ _ ha₀).trans_le hlam_ord_le
        let y : Z := (e ⟨Order.succ (e.symm a₀).val, hsucc_lt⟩ : Z)
        have hay : (a₀ : Z) < y := by
          rw [WithTop.coe_lt_coe]
          have h1 : e (e.symm a₀) < e ⟨Order.succ (e.symm a₀).val, hsucc_lt⟩ :=
            e.lt_iff_lt.mpr (Order.lt_succ (e.symm a₀).val)
          simpa only [Order.succ_eq_add_one, gt_iff_lt, OrderIso.apply_symm_apply] using h1
        have hyA : y ∈ A := (hx_ord_lt y).mpr ⟨_, rfl, by simpa using hlam_succ _ ha₀⟩
        exact ⟨y, hsub ⟨hay, le_of_lt hyA⟩, hyA⟩
      obtain ⟨B, hBA, hBμ, hxB⟩ := hμ A x hx_cl
      -- Map `B` into `lam.ord.ToType`; since `#B ≤ μ < lam = Order.cof lam.ord.ToType`,
      -- its image is bounded in `lam.ord.ToType`.
      let eL : Set.Iio lam.ord ≃o lam.ord.ToType := Ordinal.ToType.mk
      let g : B → lam.ord.ToType := fun b ↦
        eL ⟨(e.symm ((hx_ord_lt b.val).mp (hBA b.property)).choose).val,
          ((hx_ord_lt b.val).mp (hBA b.property)).choose_spec.2⟩
      have hB_bdd : ∃ β : lam.ord.ToType, ∀ b : B, g b ≤ β := by
        by_contra hno
        push Not at hno
        have h_isCof : IsCofinal (range g) := fun y ↦ by
          obtain ⟨b, hb⟩ := hno y
          exact ⟨g b, ⟨b, rfl⟩, le_of_lt hb⟩
        have hcof_le : Order.cof lam.ord.ToType ≤ #(range g) := Order.cof_le h_isCof
        have hcof_eq : Order.cof lam.ord.ToType = lam := by
          rw [Ordinal.cof_toType, hlam_reg.cof_ord]
        have hcard_le : #(range g) ≤ #B := Cardinal.mk_range_le
        rw [hcof_eq] at hcof_le
        exact not_lt_of_ge (hcof_le.trans (hcard_le.trans hBμ)) hμlt_lam
      obtain ⟨β, hβbound⟩ := hB_bdd
      let βZ : Z := (e ⟨(eL.symm β).val, (eL.symm β).property.trans_le hlam_ord_le⟩ : Z)
      have hβx : βZ < x := (hx_ord_lt βZ).mpr ⟨_, rfl, by
        have h1 : (e.symm (e ⟨(eL.symm β).val, (eL.symm β).property.trans_le hlam_ord_le⟩)).val =
            (eL.symm β).val := by simp only [OrderIso.symm_apply_apply]
        rw [h1]
        exact (eL.symm β).property⟩
      obtain ⟨b, hbIoi, hbB⟩ := mem_closure_iff.mp hxB (Ioi βZ) isOpen_Ioi hβx
      have hbeq : b = (((hx_ord_lt b).mp (hBA hbB)).choose : Z) :=
        ((hx_ord_lt b).mp (hBA hbB)).choose_spec.1
      rw [hbeq] at hbIoi
      have hlt_ord : (eL.symm β).val < (e.symm ((hx_ord_lt b).mp (hBA hbB)).choose).val := by
        have h1 : e ⟨(eL.symm β).val, (eL.symm β).property.trans_le hlam_ord_le⟩ <
            ((hx_ord_lt b).mp (hBA hbB)).choose := WithTop.coe_lt_coe.mp hbIoi
        have h2 := e.symm.lt_iff_lt.mpr h1
        simpa using Subtype.mk_lt_mk.mp h2
      have hle_ord : (e.symm ((hx_ord_lt b).mp (hBA hbB)).choose).val ≤ (eL.symm β).val := by
        have h1 : eL.symm (g ⟨b, hbB⟩) ≤ eL.symm β := eL.symm.le_iff_le.mpr (hβbound ⟨b, hbB⟩)
        simpa [g] using Subtype.mk_le_mk.mp h1
      exact not_lt_of_ge hle_ord hlt_ord

/-- Cellularity of a disjoint union `X ⊕ Z` equals `κ` when `c(X) ≤ κ` and `c(Z) = κ ≥ ℵ₀`. -/
private theorem topCellularity_sum_eq {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {κ : Cardinal.{0}} (hκ_inf : (ℵ₀ : Cardinal.{0}) ≤ κ)
    (hcX : topCellularity X ≤ κ) (hcZ : topCellularity Z = κ) :
    topCellularity (X ⊕ Z) = κ := by
  let Y : Type := X ⊕ Z
  refine le_antisymm ?_ ?_
  · refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
    rintro μ ⟨𝒰, h𝒰, hdisj, rfl⟩
    let 𝒰₁ : Set (Set X) :=
      (fun U : Set Y ↦ Sum.inl ⁻¹' U) '' {U ∈ 𝒰 | (Sum.inl ⁻¹' U).Nonempty}
    let 𝒰₂ : Set (Set Z) :=
      (fun U : Set Y ↦ Sum.inr ⁻¹' U) '' {U ∈ 𝒰 | (Sum.inr ⁻¹' U).Nonempty}
    have hle1 : #𝒰₁ ≤ topCellularity X := by
      refine le_csSup ?_ ⟨𝒰₁, ?_, ?_, rfl⟩
      · refine ⟨#(Set X), ?_⟩
        rintro _ ⟨𝒱, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒱
      · rintro _ ⟨U, ⟨hU, hne⟩, rfl⟩
        exact ⟨(h𝒰 U hU).1.preimage continuous_inl, hne⟩
      · rintro _ ⟨U, ⟨hU, _⟩, rfl⟩ _ ⟨V, ⟨hV, _⟩, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        exact (hdisj hU hV hUV).preimage Sum.inl
    have hle2 : #𝒰₂ ≤ topCellularity Z := by
      refine le_csSup ?_ ⟨𝒰₂, ?_, ?_, rfl⟩
      · refine ⟨#(Set Z), ?_⟩
        rintro _ ⟨𝒱, _, _, rfl⟩
        exact Cardinal.mk_set_le 𝒱
      · rintro _ ⟨U, ⟨hU, hne⟩, rfl⟩
        exact ⟨(h𝒰 U hU).1.preimage continuous_inr, hne⟩
      · rintro _ ⟨U, ⟨hU, _⟩, rfl⟩ _ ⟨V, ⟨hV, _⟩, rfl⟩ hne
        have hUV : U ≠ V := fun h ↦ hne (congrArg _ h)
        exact (hdisj hU hV hUV).preimage Sum.inr
    have hsplit : #𝒰 ≤ #𝒰₁ + #𝒰₂ := by
      classical
      let f : 𝒰 → 𝒰₁ ⊕ 𝒰₂ := fun U ↦
        if h1 : (Sum.inl ⁻¹' U.val).Nonempty then
          Sum.inl ⟨Sum.inl ⁻¹' U.val, U.val, ⟨U.property, h1⟩, rfl⟩
        else
          have h2 : (Sum.inr ⁻¹' U.val).Nonempty := by
            obtain ⟨y, hy⟩ := (h𝒰 U.val U.property).2
            cases y with
            | inl x => exact False.elim (h1 ⟨x, hy⟩)
            | inr z => exact ⟨z, hy⟩
          Sum.inr ⟨Sum.inr ⁻¹' U.val, U.val, ⟨U.property, h2⟩, rfl⟩
      have hfinj : Injective f := fun U V hUV ↦ by
        by_contra hne
        have hdis := hdisj U.property V.property (fun h ↦ hne (Subtype.ext h))
        dsimp only [f] at hUV
        by_cases hU1 : (Sum.inl ⁻¹' U.val).Nonempty <;>
          by_cases hV1 : (Sum.inl ⁻¹' V.val).Nonempty
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          have heq : Sum.inl ⁻¹' U.val = Sum.inl ⁻¹' V.val :=
            congrArg Subtype.val (Sum.inl.inj hUV)
          obtain ⟨x, hx⟩ := hU1
          have hxV : x ∈ Sum.inl ⁻¹' V.val := heq ▸ hx
          exact Set.disjoint_left.mp hdis hx hxV
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          exact Sum.inl_ne_inr hUV
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          exact Sum.inr_ne_inl hUV
        · simp only [hU1, hV1, ↓reduceDIte] at hUV
          have heq : Sum.inr ⁻¹' U.val = Sum.inr ⁻¹' V.val :=
            congrArg Subtype.val (Sum.inr.inj hUV)
          obtain ⟨y, hy⟩ := (h𝒰 U.val U.property).2
          cases y with
          | inl x => exact hU1 ⟨x, hy⟩
          | inr z =>
            have hzV : z ∈ Sum.inr ⁻¹' V.val := heq ▸ hy
            exact Set.disjoint_left.mp hdis hy hzV
      simpa only [ge_iff_le, Cardinal.mk_sum, Cardinal.lift_eq_id,
          id_eq] using Cardinal.mk_le_of_injective hfinj
    calc #𝒰 ≤ #𝒰₁ + #𝒰₂ := hsplit
      _ ≤ topCellularity X + topCellularity Z := add_le_add hle1 hle2
      _ ≤ κ + κ := add_le_add hcX hcZ.le
      _ = κ := Cardinal.add_eq_self hκ_inf
  · rw [← hcZ]
    refine csSup_le ⟨0, ∅, by simp, by simp, by simp⟩ ?_
    rintro μ ⟨𝒰, h𝒰, hdisj, rfl⟩
    refine le_csSup ?_ ⟨(fun U : Set Z ↦ Sum.inr '' U) '' 𝒰, ?_, ?_, ?_⟩
    · refine ⟨#(Set Y), ?_⟩
      rintro _ ⟨𝒱, _, _, rfl⟩
      exact Cardinal.mk_set_le 𝒱
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨isOpenMap_inr U (h𝒰 U hU).1, (h𝒰 U hU).2.image Sum.inr⟩
    · rintro _ ⟨U, hU, rfl⟩ _ ⟨V, hV, rfl⟩ hne
      exact Set.disjoint_image_of_injective Sum.inr_injective
        (hdisj hU hV fun h ↦ hne (congrArg _ h))
    · exact Cardinal.mk_image_eq (Set.image_injective.mpr Sum.inr_injective)

/-- Tightness of a disjoint union `X ⊕ Z` equals `κ` when `t(X) ≤ κ` and `t(Z) = κ`. -/
private theorem topTightness_sum_eq {X Z : Type} [TopologicalSpace X] [TopologicalSpace Z]
    {κ : Cardinal.{0}} (htX : topTightness X ≤ κ) (htZ : topTightness Z = κ) :
    topTightness (X ⊕ Z) = κ := by
  let Y : Type := X ⊕ Z
  refine le_antisymm ?_ ?_
  · refine csInf_le (OrderBot.bddBelow _) ?_
    intro A y hy
    cases y with
    | inl x =>
      have hx : x ∈ closure (Sum.inl ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hxU
        obtain ⟨p, hpU, hpA⟩ := mem_closure_iff.mp hy (Sum.inl '' U) (isOpenMap_inl U hUo)
          ⟨x, hxU, rfl⟩
        obtain ⟨x', hx'U, rfl⟩ := hpU
        exact ⟨x', hx'U, hpA⟩
      have hXκ : ∀ (S : Set X) (a : X), a ∈ closure S → ∃ B ⊆ S, #B ≤ κ ∧ a ∈ closure B := by
        have hmem : topTightness X ∈
            {μ : Cardinal.{0} | ∀ (S : Set X) (a : X), a ∈ closure S →
              ∃ B ⊆ S, #B ≤ μ ∧ a ∈ closure B} :=
          csInf_mem ⟨#X, fun S _ ha ↦ ⟨S, Subset.rfl, Cardinal.mk_set_le S, ha⟩⟩
        intro S a ha
        obtain ⟨B, hBS, hB, haB⟩ := hmem S a ha
        exact ⟨B, hBS, hB.trans htX, haB⟩
      obtain ⟨B, hBA, hBκ, hxB⟩ := hXκ (Sum.inl ⁻¹' A) x hx
      refine ⟨Sum.inl '' B, by rintro _ ⟨b, hb, rfl⟩; exact hBA hb,
        (Cardinal.mk_image_le).trans hBκ, ?_⟩
      exact image_closure_subset_closure_image continuous_inl ⟨x, hxB, rfl⟩
    | inr z =>
      have hz : z ∈ closure (Sum.inr ⁻¹' A) := by
        rw [mem_closure_iff]
        intro U hUo hzU
        obtain ⟨p, hpU, hpA⟩ := mem_closure_iff.mp hy (Sum.inr '' U) (isOpenMap_inr U hUo)
          ⟨z, hzU, rfl⟩
        obtain ⟨z', hz'U, rfl⟩ := hpU
        exact ⟨z', hz'U, hpA⟩
      have hZκ : ∀ (S : Set Z) (a : Z), a ∈ closure S → ∃ B ⊆ S, #B ≤ κ ∧ a ∈ closure B := by
        have hmem : topTightness Z ∈
            {μ : Cardinal.{0} | ∀ (S : Set Z) (a : Z), a ∈ closure S →
              ∃ B ⊆ S, #B ≤ μ ∧ a ∈ closure B} :=
          csInf_mem ⟨#Z, fun S _ ha ↦ ⟨S, Subset.rfl, Cardinal.mk_set_le S, ha⟩⟩
        intro S a ha
        obtain ⟨B, hBS, hB, haB⟩ := hmem S a ha
        exact ⟨B, hBS, hB.trans htZ.le, haB⟩
      obtain ⟨B, hBA, hBκ, hzB⟩ := hZκ (Sum.inr ⁻¹' A) z hz
      refine ⟨Sum.inr '' B, by rintro _ ⟨b, hb, rfl⟩; exact hBA hb,
        (Cardinal.mk_image_le).trans hBκ, ?_⟩
      exact image_closure_subset_closure_image continuous_inr ⟨z, hzB, rfl⟩
  · rw [← htZ]
    refine le_csInf ⟨#Y, fun A _ hy ↦ ⟨A, Subset.rfl, Cardinal.mk_set_le A, hy⟩⟩ ?_
    intro μ hμ
    refine csInf_le (OrderBot.bddBelow _) ?_
    intro A z hz
    have hzY : Sum.inr z ∈ closure ((Sum.inr : Z → Y) '' A) :=
      image_closure_subset_closure_image continuous_inr ⟨z, hz, rfl⟩
    obtain ⟨B, hBA, hBμ, hzB⟩ := hμ (Sum.inr '' A) (Sum.inr z) hzY
    refine ⟨Sum.inr ⁻¹' B, fun a ha ↦ ?_, ?_, ?_⟩
    · obtain ⟨a', ha'A, heq⟩ := hBA ha
      exact (Sum.inr_injective heq) ▸ ha'A
    · exact (Cardinal.mk_le_of_injective (f := fun a : ↥(Sum.inr ⁻¹' B) ↦
        (⟨Sum.inr a.val, a.property⟩ : B)) fun a b h ↦
          Subtype.ext (Sum.inr_injective (congrArg Subtype.val h))).trans hBμ
    · rw [mem_closure_iff]
      intro U hUo hzU
      obtain ⟨p, hpU, hpB⟩ := mem_closure_iff.mp hzB (Sum.inr '' U) (isOpenMap_inr U hUo)
        ⟨z, hzU, rfl⟩
      obtain ⟨z', hz'U, rfl⟩ := hpU
      exact ⟨z', hz'U, hpB⟩

/-- `TBE-OP-1680 ↔ TBE-OP-0212`. -/
theorem op1680_iff_op0212 :
    PearlTopologyProceedings2.ArhangelskiiS32P4CompactDensityGtCellularityMulTightness ↔
      PearlTopologyProceedings1.PearlA06CompactCellularityTightnessLtDensityZfc := by
  constructor
  · rintro ⟨X, tX, hC, hT2, hlt⟩
    have hinf : Infinite X := by
      by_contra hnot
      exact not_cellularity_mul_tightness_lt_density_of_finite (not_infinite_iff_finite.mp hnot) hlt
    have _ : Infinite X := hinf
    have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ topCellularity X :=
      aleph0_le_topCellularity_of_infinite_t2
    have ht_pos : (1 : Cardinal.{0}) ≤ topTightness X := one_le_topTightness
    let κ : Cardinal.{0} := topCellularity X * topTightness X
    have hc_le : topCellularity X ≤ κ := by
      calc topCellularity X = topCellularity X * 1 := (mul_one _).symm
        _ ≤ topCellularity X * topTightness X := mul_le_mul' le_rfl ht_pos
    have ht_le : topTightness X ≤ κ := by
      have h1c : (1 : Cardinal.{0}) ≤ topCellularity X :=
        le_trans (le_of_lt Cardinal.one_lt_aleph0) hc_inf
      calc topTightness X = 1 * topTightness X := (one_mul _).symm
        _ ≤ topCellularity X * topTightness X := mul_le_mul' h1c le_rfl
    have hκ_inf : (ℵ₀ : Cardinal.{0}) ≤ κ := hc_inf.trans hc_le
    obtain ⟨Z, tZ, hCZ, hT2Z, hcZ, htZ⟩ := ordWithTop_invariants κ hκ_inf
    let _ : TopologicalSpace Z := tZ
    let Y : Type := X ⊕ Z
    have hcY : topCellularity Y = κ := topCellularity_sum_eq hκ_inf hc_le hcZ
    have htY : topTightness Y = κ := topTightness_sum_eq ht_le htZ
    have hdY : topDensity X ≤ topDensity Y := by
      refine le_csInf ⟨#Y, univ, dense_univ, by simp only [Cardinal.mk_univ]⟩ ?_
      rintro μ ⟨D, hDd, rfl⟩
      have hD_X : Dense (Sum.inl ⁻¹' D : Set X) := by
        rw [dense_iff_inter_open]
        intro U hUo ⟨x, hxU⟩
        obtain ⟨p, ⟨x', hx'U, rfl⟩, hpD⟩ := dense_iff_inter_open.mp hDd (Sum.inl '' U)
          (isOpenMap_inl U hUo) ⟨Sum.inl x, x, hxU, rfl⟩
        exact ⟨x', hx'U, hpD⟩
      refine (csInf_le (OrderBot.bddBelow _)
        (show #(Sum.inl ⁻¹' D : Set X) ∈
          {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ} from
          ⟨Sum.inl ⁻¹' D, hD_X, rfl⟩)).trans ?_
      exact Cardinal.mk_le_of_injective (f := fun a : ↥(Sum.inl ⁻¹' D) ↦
        (⟨Sum.inl a.val, a.property⟩ : D)) fun a b h ↦
          Subtype.ext (Sum.inl_injective (congrArg Subtype.val h))
    refine ⟨Y, inferInstance, inferInstance, inferInstance, hcY.trans htY.symm, ?_⟩
    rw [htY]
    exact lt_of_lt_of_le hlt hdY
  · rintro ⟨X, tX, hC, hT2, hct, htd⟩
    have hinf : Infinite X := by
      by_contra hnot
      have hfin : Finite X := not_infinite_iff_finite.mp hnot
      rcases isEmpty_or_nonempty X with hE | hNE
      · have hD0 : Dense (∅ : Set X) := fun x ↦ isEmptyElim x
        have h0mem : (0 : Cardinal.{0}) ∈
            {κ : Cardinal.{0} | ∃ D : Set X, Dense D ∧ #D = κ} :=
          ⟨∅, hD0, by simp only [Cardinal.mk_eq_zero]⟩
        have hd0 : topDensity X = 0 :=
          le_antisymm (csInf_le (OrderBot.bddBelow _) h0mem) (OrderBot.bot_le _)
        rw [hd0] at htd
        exact not_lt_of_ge (OrderBot.bot_le _) htd
      · have _ : DiscreteTopology X := inferInstance
        have hc : #X ≤ topCellularity X := by
          refine le_csSup ?_ ⟨range (fun x : X ↦ ({x} : Set X)), ?_, ?_, ?_⟩
          · refine ⟨#(Set X), ?_⟩
            rintro _ ⟨𝒰, _, _, rfl⟩
            exact Cardinal.mk_set_le 𝒰
          · rintro _ ⟨x, rfl⟩
            exact ⟨isOpen_discrete _, singleton_nonempty x⟩
          · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩ hne
            exact disjoint_singleton.mpr fun hxy ↦ hne (congrArg singleton hxy)
          · exact Cardinal.mk_range_eq _ singleton_injective
        have hd : topDensity X ≤ #X :=
          csInf_le (OrderBot.bddBelow _) ⟨univ, dense_univ, by simp only [Cardinal.mk_univ]⟩
        exact not_lt_of_ge (hd.trans (hc.trans hct.le)) htd
    have _ : Infinite X := hinf
    have hc_inf : (ℵ₀ : Cardinal.{0}) ≤ topCellularity X :=
      aleph0_le_topCellularity_of_infinite_t2
    refine ⟨X, tX, hC, hT2, ?_⟩
    rw [← hct, Cardinal.mul_eq_self hc_inf, hct]
    exact htd

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv7

end
end _Consolidated_002

-- Source: AgyProfilesEquiv8.lean
section _Consolidated_003

/-!
# Wave 7A-2 Functional-Analysis & Unitary/Homeomorphism Group Equivalences (`3` IDs = `+300` FULL)

Proves three exact ZFC cross-file equivalences (`300` full points):

1. `TBE-OP-3893 ↔ TBE-OP-3270` (`+60`): Reflexively trivial Polish group admitting a nontrivial
   separable reflexive linear isometric representation as a discrete group.
2. `TBE-OP-1879 ↔ TBE-OP-1148` (`+60`): Reflexive triviality of `Homeo([0, 1]^ℕ)` (constructs the
   topological group structure on `HilbertCube ≃ₜ HilbertCube` in the compact-open topology using
   compactness of `[0, 1]^ℕ` and `MapsTo h⁻¹ K U ↔ MapsTo h Uᶜ Kᶜ`).
3. `TBE-OP-0227 ↔ TBE-OP-0165` (`+180`): Kechris's problem on whether every Polish group is a
   quotient of a topological subgroup of `U(ℓ²)`. Uses `lp (fun _ : ℕ ↦ ℂ) 2` for `←`, and for `→`
   embeds any separable complex Hilbert space `H₀` isometrically onto a closed subspace `M` of any
   separable infinite-dimensional complex Hilbert space `H` via countable Hilbert bases, extending
   unitary operators on `H₀` by `id` on `Mᗮ`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv8

open TopologyByExample
open TopologyByExample.OpenProblems

/-! ### 1. `TBE-OP-3893 ↔ TBE-OP-3270` (`+60`) -/

/-- `TBE-OP-3893 ↔ TBE-OP-3270`. -/
theorem op3893_iff_op3270 :
    RecentProgress3Part2.GlasnerMegrelishviliReflexivelyTrivialPolishDiscreteNontrivial ↔
      Opit2Ch38To55.GlasnerMegrelishviliReflexivelyTrivialPolishNontrivialDiscreteRep := by
  have htriv : ∀ (G : Type) [Group G] [TopologicalSpace G],
      Opit2Ch38To55.IsReflexivelyTrivial G ↔
        ∀ (V : Type) [NormedAddCommGroup V] [NormedSpace ℝ V] (π : G → V → V),
          RecentProgress3Part2.IsReflexiveBanach V →
          RecentProgress3Part2.IsStronglyContIsoRep G V π → ∀ g x, π g x = x := by
    intro G _ _
    constructor
    · intro h V _ _ π hRef ⟨hIso, h1, hmul, hcont⟩
      let h' : G → Opit2Ch38To55.LinIsoOp V := fun g ↦
        ⟨π g, (hIso g).1, (hIso g).2.1, (hIso g).2.2.2, (hIso g).2.2.1⟩
      have h'cont : Continuous h' := (continuous_pi fun v ↦ hcont v).subtype_mk _
      exact h V h' hRef ⟨h'cont, h1, hmul⟩
    · intro h V _ _ h' hRef ⟨h'cont, h1, hmul⟩
      refine h V (fun g ↦ (h' g).val) hRef ⟨fun g ↦ ?_, h1, hmul, fun v ↦ ?_⟩
      · exact ⟨(h' g).property.1, (h' g).property.2.1, (h' g).property.2.2.2, (h' g).property.2.2.1⟩
      · exact (continuous_apply v).comp (continuous_subtypeVal.comp h'cont)
  constructor
  · rintro ⟨G, hG, tG, htg, hPol, hTriv, W, hWn, hWs, ρ, hRef, hSep, hIso, h1, hmul, g₀, x₀, hne⟩
    refine ⟨G, hG, tG, htg, hPol, (htriv G).mpr hTriv, W, hWn, hWs,
      fun g ↦ ⟨ρ g, (hIso g).1, (hIso g).2.1, (hIso g).2.2.2, (hIso g).2.2.1⟩,
      hRef, hSep, h1, hmul, g₀, x₀, hne⟩
  · rintro ⟨G, hG, tG, htg, hPol, hTriv, V, hVn, hVs, h, hRef, hSep, h1, hmul, g₀, v₀, hne⟩
    refine ⟨G, hG, tG, htg, hPol, (htriv G).mp hTriv, V, hVn, hVs, fun g ↦ (h g).val,
      hRef, hSep, fun g ↦ ⟨(h g).property.1, (h g).property.2.1, (h g).property.2.2.2,
        (h g).property.2.2.1⟩, h1, hmul, g₀, v₀, hne⟩

/-! ### 2. `TBE-OP-1879 ↔ TBE-OP-1148` (`+60`) -/

/-- The homeomorphism group of `HilbertCube` with composition `(a * b) x = a (b x)`. -/
@[instance_reducible]
private def hilbertCubeGroup : Group (RecentProgress3Part2.HilbertCube ≃ₜ
    RecentProgress3Part2.HilbertCube) where
  mul a b := b.trans a
  one := Homeomorph.refl _
  inv a := a.symm
  mul_assoc a b c := Homeomorph.ext fun _ ↦ rfl
  one_mul a := Homeomorph.ext fun _ ↦ rfl
  mul_one a := Homeomorph.ext fun _ ↦ rfl
  inv_mul_cancel a := Homeomorph.ext fun x ↦ a.symm_apply_apply x

private theorem hilbertCubeGroup_isTopologicalGroup :
    letI : Group (RecentProgress3Part2.HilbertCube ≃ₜ RecentProgress3Part2.HilbertCube) :=
      hilbertCubeGroup
    letI : TopologicalSpace (RecentProgress3Part2.HilbertCube ≃ₜ
      RecentProgress3Part2.HilbertCube) := RecentProgress3Part2.hilbertCubeHomeoTopology
    IsTopologicalGroup (RecentProgress3Part2.HilbertCube ≃ₜ RecentProgress3Part2.HilbertCube) := by
  let Q := RecentProgress3Part2.HilbertCube
  let _ : Group (Q ≃ₜ Q) := hilbertCubeGroup
  let _ : TopologicalSpace (Q ≃ₜ Q) := RecentProgress3Part2.hilbertCubeHomeoTopology
  let emb : (Q ≃ₜ Q) → C(Q, Q) := fun h ↦ ⟨h, h.continuous⟩
  have hemb_ind : IsInducing emb := ⟨rfl⟩
  have hmul : Continuous (fun p : (Q ≃ₜ Q) × (Q ≃ₜ Q) ↦ p.1 * p.2) := by
    rw [hemb_ind.continuous_iff]
    have hcomp : Continuous (fun p : C(Q, Q) × C(Q, Q) ↦ p.1.comp p.2) :=
      ContinuousMap.continuous_comp'.comp (continuous_snd.prodMk continuous_fst)
    exact hcomp.comp (hemb_ind.continuous.prodMap hemb_ind.continuous)
  have hinv : Continuous (fun h : Q ≃ₜ Q ↦ h⁻¹) := by
    rw [hemb_ind.continuous_iff, ContinuousMap.compactOpen_eq, continuous_generateFrom_iff]
    rintro _ ⟨K, hKc, U, hUo, rfl⟩
    have heq : (emb ∘ fun h : Q ≃ₜ Q ↦ h⁻¹) ⁻¹' {f : C(Q, Q) | MapsTo f K U} =
        emb ⁻¹' {f : C(Q, Q) | MapsTo f Uᶜ Kᶜ} := by
      ext h
      change MapsTo h.symm K U ↔ MapsTo h Uᶜ Kᶜ
      constructor
      · intro hmap x hxU hxK
        have := hmap hxK
        rw [h.symm_apply_apply] at this
        exact hxU this
      · intro hmap x hxK
        by_contra hxU
        have := hmap hxU
        rw [h.apply_symm_apply] at this
        exact this hxK
    rw [heq]
    have hUc_c : IsCompact Uᶜ := hUo.isClosed_compl.isCompact
    have hKc_o : IsOpen Kᶜ := hKc.isClosed.isOpen_compl
    exact (ContinuousMap.isOpen_setOfPred_mapsTo hUc_c hKc_o).preimage hemb_ind.continuous
  have _ : ContinuousMul (Q ≃ₜ Q) := ⟨hmul⟩
  have _ : ContinuousInv (Q ≃ₜ Q) := ⟨hinv⟩
  exact ⟨⟩

/-- `TBE-OP-1879 ↔ TBE-OP-1148`. -/
theorem op1879_iff_op1148 :
    RecentProgress3Part2.GlasnerMegrelishviliHomeoHilbertCubeReflexivelyTrivial ↔
      Opit2Ch38To55.MegrelishviliHomeoHilbertCubeReflexivelyTrivial := by
  let Q := RecentProgress3Part2.HilbertCube
  let _ : Group (Q ≃ₜ Q) := hilbertCubeGroup
  let _ : TopologicalSpace (Q ≃ₜ Q) := RecentProgress3Part2.hilbertCubeHomeoTopology
  let toSub : (Q ≃ₜ Q) → {h : C(Q, Q) // Bijective h} := fun h ↦ ⟨⟨h, h.continuous⟩, h.bijective⟩
  let ofSub : {h : C(Q, Q) // Bijective h} → (Q ≃ₜ Q) := fun f ↦
    Continuous.homeoOfEquivCompactToT2 (f := Equiv.ofBijective f.val f.property) f.val.continuous
  let hHomeo : (Q ≃ₜ Q) ≃ₜ {h : C(Q, Q) // Bijective h} :=
    { toFun := toSub
      invFun := ofSub
      left_inv := fun h ↦ Homeomorph.ext fun _ ↦ rfl
      right_inv := fun f ↦ Subtype.ext (ContinuousMap.ext fun _ ↦ rfl)
      continuous_toFun := continuous_induced_dom.subtype_mk _
      continuous_invFun := continuous_induced_rng.mpr continuous_subtypeVal }
  constructor
  · intro h1879 G hG tG e htg h1 hmul V hVn hVs rep hRef ⟨hcont, hrep1, hrepmul⟩ g v
    let φ : (Q ≃ₜ Q) ≃ₜ G := hHomeo.trans e.symm
    let π : (Q ≃ₜ Q) → V → V := fun h x ↦ (rep (φ h)).val x
    have hφ1 : φ (Homeomorph.refl Q) = 1 := by
      apply e.injective
      apply Subtype.ext
      apply ContinuousMap.ext
      intro x
      have h1' : (e 1).val x = x := h1 x
      simpa [φ, hHomeo, toSub] using h1'.symm
    have hφmul : ∀ h₁ h₂ : Q ≃ₜ Q, φ (h₁.trans h₂) = φ h₂ * φ h₁ := fun h₁ h₂ ↦ by
      apply e.injective
      apply Subtype.ext
      apply ContinuousMap.ext
      intro x
      have hm := hmul (φ h₂) (φ h₁) x
      simpa only [Homeomorph.trans_apply, Homeomorph.homeomorph_mk_coe, Equiv.coe_fn_mk,
          Homeomorph.apply_symm_apply, ContinuousMap.coe_mk, φ, hHomeo, toSub] using hm.symm
    have htriv := h1879 V π hRef
      (fun h ↦ ⟨(rep (φ h)).property.1, (rep (φ h)).property.2.1, (rep (φ h)).property.2.2.2,
        (rep (φ h)).property.2.2.1⟩)
      (fun x ↦ by
        change (rep (φ (Homeomorph.refl Q))).val x = x
        rw [hφ1]
        exact hrep1 x)
      (fun h₁ h₂ x ↦ by
        change (rep (φ (h₁.trans h₂))).val x = (rep (φ h₂)).val ((rep (φ h₁)).val x)
        rw [hφmul]
        exact hrepmul (φ h₂) (φ h₁) x)
      (fun x ↦ (continuous_apply x).comp (continuous_subtypeVal.comp (hcont.comp φ.continuous)))
    have := htriv (φ.symm g) v
    simpa [π] using this
  · intro h1148 V hVn hVs π hRef hIso h1 hmul hcont h x
    have htg : IsTopologicalGroup (Q ≃ₜ Q) := hilbertCubeGroup_isTopologicalGroup
    let rep : (Q ≃ₜ Q) → Opit2Ch38To55.LinIsoOp V := fun k ↦
      ⟨π k, (hIso k).1, (hIso k).2.1, (hIso k).2.2.2, (hIso k).2.2.1⟩
    have hrep_cont : Continuous rep := (continuous_pi fun v ↦ hcont v).subtype_mk _
    exact h1148 (Q ≃ₜ Q) hHomeo htg (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) V rep hRef
      ⟨hrep_cont, h1, fun a b v ↦ hmul b a v⟩ h x

/-! ### 3. `TBE-OP-0227 ↔ TBE-OP-0165` (`+180`) -/

/-- Canonical `Group` structure on `UnitaryOp H` given by operator composition. -/
@[instance_reducible]
private noncomputable def unitaryOpGroup (H : Type) [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] : Group (Opit2Ch38To55.UnitaryOp H) where
  mul a b := ⟨a.val ∘ b.val,
    fun x y ↦ by simp only [comp_apply, b.property.1, a.property.1],
    fun c x ↦ by simp only [comp_apply, b.property.2.1, a.property.2.1],
    a.property.2.2.1.comp b.property.2.2.1,
    fun x ↦ by simp only [comp_apply, a.property.2.2.2, b.property.2.2.2]⟩
  one := ⟨id, fun _ _ ↦ rfl, fun _ _ ↦ rfl, bijective_id, fun _ ↦ rfl⟩
  inv a :=
    let e := Equiv.ofBijective a.val a.property.2.2.1
    ⟨e.symm,
      fun x y ↦ e.injective (by
        have h1 : e (e.symm (x + y)) = x + y := e.apply_symm_apply (x + y)
        have h2 : e (e.symm x + e.symm y) = a.val (e.symm x) + a.val (e.symm y) :=
          a.property.1 (e.symm x) (e.symm y)
        have h3 : a.val (e.symm x) = x := e.apply_symm_apply x
        have h4 : a.val (e.symm y) = y := e.apply_symm_apply y
        rw [h1, h2, h3, h4]),
      fun c x ↦ e.injective (by
        have h1 : e (e.symm (c • x)) = c • x := e.apply_symm_apply (c • x)
        have h2 : e (c • e.symm x) = c • a.val (e.symm x) := a.property.2.1 c (e.symm x)
        have h3 : a.val (e.symm x) = x := e.apply_symm_apply x
        rw [h1, h2, h3]),
      e.symm.bijective,
      fun x ↦ by
        have h := a.property.2.2.2 (e.symm x)
        have heq : a.val (e.symm x) = x := e.apply_symm_apply x
        rw [heq] at h
        exact h.symm⟩
  mul_assoc a b c := Subtype.ext rfl
  one_mul a := Subtype.ext rfl
  mul_one a := Subtype.ext rfl
  inv_mul_cancel a := Subtype.ext (funext fun x ↦
    (Equiv.ofBijective a.val a.property.2.2.1).symm_apply_apply x)

/-- `UnitaryOp H` with the strong operator topology (subspace of `H → H`) is a topological group. -/
private theorem unitaryOp_isTopologicalGroup (H : Type) [NormedAddCommGroup H]
    [InnerProductSpace ℂ H] :
    letI : Group (Opit2Ch38To55.UnitaryOp H) := unitaryOpGroup H
    IsTopologicalGroup (Opit2Ch38To55.UnitaryOp H) := by
  let _ : Group (Opit2Ch38To55.UnitaryOp H) := unitaryOpGroup H
  have hsub_add : ∀ (a : Opit2Ch38To55.UnitaryOp H) (x y : H),
      a.val (x - y) = a.val x - a.val y := fun a x y ↦ by
    have h1 := a.property.1 (x - y) y
    rw [sub_add_cancel] at h1
    exact eq_sub_of_add_eq h1.symm
  have hmul : Continuous (fun p : Opit2Ch38To55.UnitaryOp H × Opit2Ch38To55.UnitaryOp H ↦
      p.1 * p.2) := by
    refine (continuous_pi fun v ↦ ?_).subtype_mk _
    rw [continuous_iff_continuousAt]
    rintro ⟨a₀, b₀⟩
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    let U₁ : Set (Opit2Ch38To55.UnitaryOp H) :=
      (fun a ↦ a.val (b₀.val v)) ⁻¹' Metric.ball (a₀.val (b₀.val v)) (ε / 2)
    let U₂ : Set (Opit2Ch38To55.UnitaryOp H) :=
      (fun b ↦ b.val v) ⁻¹' Metric.ball (b₀.val v) (ε / 2)
    have hU₁ : U₁ ∈ 𝓝 a₀ :=
      (Metric.isOpen_ball.preimage ((continuous_apply (b₀.val v)).comp
        continuous_subtypeVal)).mem_nhds (Metric.mem_ball_self (half_pos hε))
    have hU₂ : U₂ ∈ 𝓝 b₀ :=
      (Metric.isOpen_ball.preimage ((continuous_apply v).comp
        continuous_subtypeVal)).mem_nhds (Metric.mem_ball_self (half_pos hε))
    rw [nhds_prod_eq]
    refine Filter.mem_of_superset (Filter.prod_mem_prod hU₁ hU₂) ?_
    rintro ⟨a, b⟩ ⟨ha, hb⟩
    change dist (a.val (b.val v)) (a₀.val (b₀.val v)) < ε
    have h1 : dist (a.val (b.val v)) (a.val (b₀.val v)) = dist (b.val v) (b₀.val v) := by
      rw [dist_eq_norm, dist_eq_norm, ← hsub_add, a.property.2.2.2]
    calc dist (a.val (b.val v)) (a₀.val (b₀.val v))
        ≤ dist (a.val (b.val v)) (a.val (b₀.val v)) +
          dist (a.val (b₀.val v)) (a₀.val (b₀.val v)) := dist_triangle _ _ _
      _ = dist (b.val v) (b₀.val v) + dist (a.val (b₀.val v)) (a₀.val (b₀.val v)) := by rw [h1]
      _ < ε / 2 + ε / 2 := add_lt_add hb ha
      _ = ε := add_halves ε
  have hinv : Continuous (fun a : Opit2Ch38To55.UnitaryOp H ↦ a⁻¹) := by
    refine (continuous_pi fun v ↦ ?_).subtype_mk _
    rw [continuous_iff_continuousAt]
    intro a₀
    rw [ContinuousAt, Metric.tendsto_nhds]
    intro ε hε
    let w : H := a₀⁻¹.val v
    have hU : (fun a : Opit2Ch38To55.UnitaryOp H ↦ a.val w) ⁻¹' Metric.ball (a₀.val w) ε ∈
        𝓝 a₀ :=
      (Metric.isOpen_ball.preimage ((continuous_apply w).comp
        continuous_subtypeVal)).mem_nhds (Metric.mem_ball_self hε)
    refine Filter.mem_of_superset hU fun a ha ↦ ?_
    change dist (a⁻¹.val v) (a₀⁻¹.val v) < ε
    have h1 : dist (a⁻¹.val v) (a₀⁻¹.val v) = dist (a.val (a⁻¹.val v)) (a.val (a₀⁻¹.val v)) := by
      rw [dist_eq_norm, dist_eq_norm, ← hsub_add, a.property.2.2.2]
    have ha_app : a.val (a⁻¹.val v) = v :=
      (Equiv.ofBijective a.val a.property.2.2.1).apply_symm_apply v
    have ha0_app : a₀.val w = v :=
      (Equiv.ofBijective a₀.val a₀.property.2.2.1).apply_symm_apply v
    rw [h1, ha_app, show a₀⁻¹.val v = w from rfl, ← ha0_app, dist_comm]
    exact ha
  have _ : ContinuousMul (Opit2Ch38To55.UnitaryOp H) := ⟨hmul⟩
  have _ : ContinuousInv (Opit2Ch38To55.UnitaryOp H) := ⟨hinv⟩
  exact ⟨⟩

/-- Every separable complex Hilbert space `H₀` embeds linearly and isometrically onto a closed
subspace `M` of any complete complex inner product space `H` carrying an orthonormal sequence
`b : ℕ → H`. -/
private theorem exists_closed_subspace_linearIsometryEquiv
    (H₀ H : Type) [NormedAddCommGroup H₀] [InnerProductSpace ℂ H₀] [CompleteSpace H₀]
    [SeparableSpace H₀] [NormedAddCommGroup H] [InnerProductSpace ℂ H] [CompleteSpace H]
    (b : ℕ → H) (hb_norm : ∀ n, ‖b n‖ = 1)
    (hb_orth : ∀ m n, m ≠ n → inner ℂ (b m) (b n) = 0) :
    ∃ (M : Submodule ℂ H) (_ : CompleteSpace M), Nonempty (H₀ ≃ₗᵢ[ℂ] M) := by
  obtain ⟨ι₀, B₀, _⟩ := exists_hilbertBasis ℂ H₀
  have hι₀_cnt : Countable ι₀ := by
    have horth : Orthonormal ℂ B₀ := B₀.orthonormal
    have hdist : ∀ i j : ι₀, i ≠ j → (1 : ℝ) ≤ dist (B₀ i) (B₀ j) := fun i j hij ↦ by
      rw [dist_eq_norm, sub_eq_add_neg]
      have h0 : inner ℂ (B₀ i) (-B₀ j) = 0 := by
        rw [inner_neg_right, horth.2 hij, neg_zero]
      have hsq := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero (B₀ i) (-B₀ j) h0
      rw [norm_neg, horth.1 i, horth.1 j] at hsq
      have hnn : 0 ≤ ‖B₀ i + -B₀ j‖ := norm_nonneg _
      nlinarith
    obtain ⟨D, hDcnt, hDd⟩ := exists_countable_dense H₀
    have hpick : ∀ i : ι₀, ∃ d ∈ D, dist (B₀ i) d < 1 / 2 := fun i ↦ by
      obtain ⟨d, hdB, hdD⟩ :=
        dense_iff_inter_open.mp hDd (Metric.ball (B₀ i) (1 / 2)) Metric.isOpen_ball
          ⟨B₀ i, Metric.mem_ball_self (by norm_num)⟩
      exact ⟨d, hdD, by simpa only [dist_comm, one_div, Metric.mem_ball] using hdB⟩
    choose f hfD hfdist using hpick
    have hfinj : Injective (fun i : ι₀ ↦ (⟨f i, hfD i⟩ : D)) := fun i j hij ↦ by
      by_contra hne
      have hfeq : f i = f j := congrArg Subtype.val hij
      have htri : dist (B₀ i) (B₀ j) ≤ dist (B₀ i) (f i) + dist (f j) (B₀ j) := by
        rw [← hfeq]; exact dist_triangle _ _ _
      rw [dist_comm (f j) (B₀ j)] at htri
      linarith [hdist i j hne, hfdist i, hfdist j]
    have _ : Countable D := Set.countable_coe_iff.mpr hDcnt
    exact hfinj.countable
  obtain ⟨j, hj_inj⟩ := exists_injective_nat ι₀
  let v : ι₀ → H := fun i ↦ b (j i)
  have hv_orth : Orthonormal ℂ v := by
    classical
    rw [orthonormal_iff_ite]
    intro i₁ i₂
    by_cases h : i₁ = i₂
    · subst h
      simp only [inner_self_eq_norm_sq_to_K, hb_norm, Complex.coe_algebraMap, Complex.ofReal_one,
          one_pow, ↓reduceIte, v]
    · simp only [h, ↓reduceIte]
      exact hb_orth (j i₁) (j i₂) (fun heq ↦ h (hj_inj heq))
  let M : Submodule ℂ H := (Submodule.span ℂ (range v)).topologicalClosure
  have hMcl : IsClosed (M : Set H) := Submodule.isClosed_topologicalClosure _
  have hMc : CompleteSpace M := hMcl.completeSpace_coe
  let vM : ι₀ → M := fun i ↦
    ⟨v i, Submodule.le_topologicalClosure _ (Submodule.subset_span ⟨i, rfl⟩)⟩
  have hvM_orth : Orthonormal ℂ vM := hv_orth
  have hvM_top : (Submodule.span ℂ (range vM))ᗮ = ⊥ := by
    rw [Submodule.eq_bot_iff]
    rintro ⟨x, hxM⟩ hxorth
    apply Subtype.ext
    change x = 0
    have hspan_sub : ∀ y, ∀ hy : y ∈ Submodule.span ℂ (range v),
        (⟨y, Submodule.le_topologicalClosure _ hy⟩ : M) ∈
          Submodule.span ℂ (range vM) := by
      intro y hy
      induction hy using Submodule.span_induction with
      | mem z hz =>
        obtain ⟨i, rfl⟩ := hz
        exact Submodule.subset_span ⟨i, rfl⟩
      | zero => exact Submodule.zero_mem _
      | add z₁ z₂ _ _ ih₁ ih₂ => exact Submodule.add_mem _ ih₁ ih₂
      | smul c z _ ih => exact Submodule.smul_mem _ c ih
    have hinner0 : ∀ y ∈ Submodule.span ℂ (range v), inner ℂ y x = 0 := fun y hy ↦
      hxorth ⟨y, Submodule.le_topologicalClosure _ hy⟩ (hspan_sub y hy)
    have hinner_cl : ∀ y ∈ M, inner ℂ y x = 0 := by
      have hcl : IsClosed {y : H | inner ℂ y x = 0} :=
        isClosed_eq (continuous_id.inner continuous_const) continuous_const
      exact hcl.closure_subset_iff.mpr hinner0
    exact inner_self_eq_zero.mp (hinner_cl x hxM)
  let BM : HilbertBasis ι₀ ℂ M := HilbertBasis.mkOfOrthogonalEqBot hvM_orth hvM_top
  exact ⟨M, hMc, ⟨B₀.repr.trans BM.repr.symm⟩⟩

/-- Extend a unitary operator `T` on `H₀` to a unitary operator on `H = M ⊕ Mᗮ` via `Ψ : H₀ ≃ₗᵢ M`,
acting as the identity on `Mᗮ`. -/
private noncomputable def extendUnitaryOp {H₀ H : Type} [NormedAddCommGroup H₀]
    [InnerProductSpace ℂ H₀] [NormedAddCommGroup H] [InnerProductSpace ℂ H]
    (M : Submodule ℂ H) [M.HasOrthogonalProjection] [Mᗮ.HasOrthogonalProjection]
    (Ψ : H₀ ≃ₗᵢ[ℂ] M) (T Tinv : H₀ → H₀)
    (hadd : ∀ x y, T (x + y) = T x + T y) (hsmul : ∀ (c : ℂ) x, T (c • x) = c • T x)
    (hnorm : ∀ x, ‖T x‖ = ‖x‖) (hleft : ∀ x, Tinv (T x) = x) (hright : ∀ x, T (Tinv x) = x) :
    Opit2Ch38To55.UnitaryOp H :=
  let projM : H →L[ℂ] M := M.orthogonalProjectionOnto
  let projP : H →L[ℂ] Mᗮ := Mᗮ.orthogonalProjectionOnto
  have hprojM_sum : ∀ (m : M) (p : Mᗮ), projM ((m : H) + (p : H)) = m := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self,
      Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal p.property, add_zero]
  have hprojP_sum : ∀ (m : M) (p : Mᗮ), projP ((m : H) + (p : H)) = p := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero m.property,
      Submodule.orthogonalProjectionOnto_mem_subspace_eq_self, zero_add]
  have hsplit : ∀ v : H, (projM v : H) + (projP v : H) = v := fun v ↦
    M.starProjection_add_starProjection_orthogonal v
  ⟨fun v ↦ (Ψ (T (Ψ.symm (projM v))) : H) + (projP v : H),
    fun x y ↦ by simp only [map_add, hadd, Submodule.coe_add]; abel,
    fun c x ↦ by simp only [map_smul, hsmul, Submodule.coe_smul, smul_add],
    Function.bijective_iff_has_inverse.mpr
      ⟨fun v ↦ (Ψ (Tinv (Ψ.symm (projM v))) : H) + (projP v : H),
        fun v ↦ by
          dsimp only
          rw [hprojM_sum, hprojP_sum, Ψ.symm_apply_apply, hleft, Ψ.apply_symm_apply, hsplit],
        fun v ↦ by
          dsimp only
          rw [hprojM_sum, hprojP_sum, Ψ.symm_apply_apply, hright, Ψ.apply_symm_apply, hsplit]⟩,
    fun v ↦ by
      have horth1 : inner ℂ (Ψ (T (Ψ.symm (projM v))) : H) (projP v : H) = 0 :=
        (M.mem_orthogonal _).1 (projP v).property _ (Ψ _).property
      have horth2 : inner ℂ (projM v : H) (projP v : H) = 0 :=
        (M.mem_orthogonal _).1 (projP v).property _ (projM v).property
      have hsq1 := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ horth1
      have hsq2 := norm_add_sq_eq_norm_sq_add_norm_sq_of_inner_eq_zero _ _ horth2
      have hnorm_eq : ‖(Ψ (T (Ψ.symm (projM v))) : H)‖ = ‖(projM v : H)‖ := by
        change ‖Ψ (T (Ψ.symm (projM v)))‖ = ‖projM v‖
        rw [Ψ.norm_map, hnorm, Ψ.symm.norm_map]
      rw [hsplit v] at hsq2
      rw [hnorm_eq] at hsq1
      have hsq : ‖(Ψ (T (Ψ.symm (projM v))) : H) + (projP v : H)‖ ^ 2 = ‖v‖ ^ 2 := by linarith
      have hnn1 : 0 ≤ ‖(Ψ (T (Ψ.symm (projM v))) : H) + (projP v : H)‖ := norm_nonneg _
      have hnn2 : 0 ≤ ‖v‖ := norm_nonneg _
      nlinarith⟩

private theorem op0227_to_op0165 :
    RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup →
      Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup := by
  intro h0227 H hHn hHi hHc hHsep ⟨b, hb_norm, hb_orth⟩ U hUg tU e hUtg he1 hemul
    G hGg tG hGtg hGpol
  obtain ⟨H₀, hH₀n, hH₀i, G', hG'g, tG', π, φ, hH₀c, hH₀sep, hG'tg, hπ_unit, hπ1, hπmul,
    hπcont, hπinj, hπsot, hφcont, hφopen, hφsurj⟩ := h0227 G hGtg hGpol
  obtain ⟨M, hMc, ⟨Ψ⟩⟩ := exists_closed_subspace_linearIsometryEquiv H₀ H b hb_norm hb_orth
  let projM : H →L[ℂ] M := M.orthogonalProjectionOnto
  let projP : H →L[ℂ] Mᗮ := Mᗮ.orthogonalProjectionOnto
  have hprojM_sum : ∀ (m : M) (p : Mᗮ), projM ((m : H) + (p : H)) = m := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_mem_subspace_eq_self,
      Submodule.orthogonalProjectionOnto_apply_of_mem_orthogonal p.property, add_zero]
  have hprojP_sum : ∀ (m : M) (p : Mᗮ), projP ((m : H) + (p : H)) = p := fun m p ↦ by
    rw [map_add, Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero m.property,
      Submodule.orthogonalProjectionOnto_mem_subspace_eq_self, zero_add]
  let extOp : G' → Opit2Ch38To55.UnitaryOp H := fun g ↦
    extendUnitaryOp M Ψ (π g) (π g⁻¹) (hπ_unit g).1 (hπ_unit g).2.1 (hπ_unit g).2.2.1
      (fun x ↦ by rw [← hπmul, inv_mul_cancel, hπ1])
      (fun x ↦ by rw [← hπmul, mul_inv_cancel, hπ1])
  have hextOp_on_M : ∀ (g : G') (x : H₀), (extOp g).val (Ψ x : H) = (Ψ (π g x) : H) := fun g x ↦ by
    change (Ψ (π g (Ψ.symm (projM (Ψ x : H)))) : H) + (projP (Ψ x : H) : H) = _
    rw [Submodule.orthogonalProjectionOnto_mem_subspace_eq_self (Ψ x),
      Submodule.orthogonalProjectionOnto_orthogonal_apply_eq_zero (Ψ x).property,
      Ψ.symm_apply_apply, Submodule.coe_zero, add_zero]
  let ι : G' →* U :=
    { toFun := fun g ↦ e.symm (extOp g)
      map_one' := by
        apply e.injective
        apply Subtype.ext
        ext v
        rw [e.apply_symm_apply, he1]
        change (Ψ (π 1 (Ψ.symm (projM v))) : H) + (projP v : H) = v
        rw [hπ1, Ψ.apply_symm_apply]
        exact M.starProjection_add_starProjection_orthogonal v
      map_mul' := fun g₁ g₂ ↦ by
        apply e.injective
        apply Subtype.ext
        ext v
        rw [e.apply_symm_apply, hemul, e.apply_symm_apply, e.apply_symm_apply]
        change (Ψ (π (g₁ * g₂) (Ψ.symm (projM v))) : H) + (projP v : H) =
          (Ψ (π g₁ (Ψ.symm (projM ((Ψ (π g₂ (Ψ.symm (projM v))) : H) + (projP v : H))))) : H) +
            (projP ((Ψ (π g₂ (Ψ.symm (projM v))) : H) + (projP v : H)) : H)
        rw [hprojM_sum, hprojP_sum, Ψ.symm_apply_apply, hπmul] }
  have hι_inj : Injective ι := fun g₁ g₂ heq ↦ by
    apply hπinj
    ext x
    have h1 := congrFun (congrArg Subtype.val (e.symm.injective heq)) (Ψ x : H)
    rw [hextOp_on_M, hextOp_on_M] at h1
    exact Ψ.injective (Subtype.ext h1)
  have hι_cont : Continuous ι := by
    refine e.symm.continuous.comp ((continuous_pi fun v ↦ ?_).subtype_mk _)
    exact ((continuous_subtypeVal.comp Ψ.continuous).comp (hπcont _)).add continuous_const
  let S : Subgroup U := ι.range
  let eS : G' ≃* S := MulEquiv.ofBijective ι.rangeRestrict ⟨fun a b h ↦
    hι_inj (congrArg Subtype.val h), fun ⟨_, g, hg⟩ ↦ ⟨g, Subtype.ext hg⟩⟩
  have heS_inv_cont : Continuous eS.symm := by
    rw [continuous_iff_continuousAt]
    intro s₀
    obtain ⟨g₀, rfl⟩ := eS.surjective s₀
    rw [continuousAt_def]
    intro W hW
    have hW1 : (fun g ↦ g₀ * g) ⁻¹' W ∈ 𝓝 (1 : G') :=
      (continuous_const_mul g₀).continuousAt.preimage_mem_nhds (by simpa using hW)
    obtain ⟨V, hVW1, hVo, h1V⟩ := mem_nhds_iff.mp hW1
    obtain ⟨F, ε, hε, hFsub⟩ := hπsot V hVo h1V
    let N : Set S := {s | ∀ x ∈ F,
      ‖(e ((eS g₀)⁻¹.val * s.val)).val (Ψ x : H) - (Ψ x : H)‖ < ε}
    have hNo : IsOpen N := by
      have heqN : N = ⋂ x ∈ F, {s : S |
          dist ((e ((eS g₀)⁻¹.val * s.val)).val (Ψ x : H)) (Ψ x : H) < ε} := by
        ext s
        simp only [N, mem_ofPred_eq, mem_iInter, dist_eq_norm]
      rw [heqN]
      refine isOpen_biInter_finset fun x _ ↦ ?_
      have hcont_x : Continuous (fun s : S ↦ (e ((eS g₀)⁻¹.val * s.val)).val (Ψ x : H)) :=
        ((continuous_apply (Ψ x : H)).comp (continuous_subtypeVal.comp e.continuous)).comp
          ((continuous_const_mul (eS g₀)⁻¹.val).comp continuous_subtypeVal)
      exact Metric.isOpen_ball.preimage hcont_x
    have hs0N : eS g₀ ∈ N := fun x _ ↦ by
      have hinv : (eS g₀)⁻¹.val * (eS g₀).val = (1 : U) := inv_mul_cancel _
      change ‖(e ((eS g₀)⁻¹.val * (eS g₀).val)).val (Ψ x : H) - (Ψ x : H)‖ < ε
      rw [hinv, he1, sub_self, norm_zero]
      exact hε
    refine Filter.mem_of_superset (hNo.mem_nhds hs0N) ?_
    intro s hs
    obtain ⟨g, rfl⟩ := eS.surjective s
    have hdiff : g₀⁻¹ * g ∈ V := by
      refine hFsub (g₀⁻¹ * g) fun x hxF ↦ ?_
      have h1 := hs x hxF
      change ‖(e ((eS g₀)⁻¹.val * (eS g).val)).val (Ψ x : H) - (Ψ x : H)‖ < ε at h1
      have hprod : (eS g₀)⁻¹.val * (eS g).val = ι (g₀⁻¹ * g) := by
        rw [map_mul, map_inv]
        rfl
      rw [hprod, show e (ι (g₀⁻¹ * g)) = extOp (g₀⁻¹ * g) from e.apply_symm_apply _,
        hextOp_on_M] at h1
      have hnorm : ‖(Ψ (π (g₀⁻¹ * g) x) : H) - (Ψ x : H)‖ = ‖π (g₀⁻¹ * g) x - x‖ := by
        rw [← Submodule.coe_sub]
        change ‖Ψ (π (g₀⁻¹ * g) x) - Ψ x‖ = ‖π (g₀⁻¹ * g) x - x‖
        rw [← map_sub, Ψ.norm_map]
      rwa [hnorm] at h1
    have hmemW : g₀ * (g₀⁻¹ * g) ∈ W := hVW1 hdiff
    rw [mul_inv_cancel_left] at hmemW
    simpa only [mem_preimage, MulEquiv.symm_apply_apply] using hmemW
  let πG : S →* G := φ.comp eS.symm.toMonoidHom
  refine ⟨S, πG, hφcont.comp heS_inv_cont, ?_, hφsurj.comp eS.symm.surjective⟩
  intro W hWo
  have heS_cont : Continuous eS := hι_cont.subtype_mk _
  have hpre_o : IsOpen (eS.symm '' W) := by
    have heq : eS.symm '' W = eS ⁻¹' W := by
      ext g
      simp only [mem_image, mem_preimage]
      exact ⟨fun ⟨s, hsW, hsg⟩ ↦ hsg ▸ (by simpa only [MulEquiv.apply_symm_apply] using hsW),
        fun hg ↦ ⟨eS g, hg, eS.symm_apply_apply g⟩⟩
    rw [heq]
    exact hWo.preimage heS_cont
  change IsOpen ((φ ∘ eS.symm) '' W)
  rw [Set.image_comp]
  exact hφopen _ hpre_o

/-- `ℓ²(ℕ, ℂ)` is separable (approximated by finitely supported sequences in a countable dense
subset of `ℂ`). -/
private theorem separableSpace_l2_nat : SeparableSpace (lp (fun _ : ℕ ↦ ℂ) 2) := by
  classical
  obtain ⟨D, hDcnt, hDd⟩ := exists_countable_dense ℂ
  have _ : Countable D := hDcnt.to_subtype
  let Φ : List (ℕ × D) → lp (fun _ : ℕ ↦ ℂ) 2 :=
    fun l ↦ (l.map fun p ↦ lp.single 2 p.1 (p.2 : ℂ)).sum
  refine ⟨range Φ, countable_range Φ, Metric.dense_iff.mpr fun x ε hε ↦ ?_⟩
  have hsum := lp.hasSum_single (p := 2) (by norm_num : (2 : ENNReal) ≠ ⊤) x
  rw [HasSum, Metric.tendsto_nhds] at hsum
  obtain ⟨s, hs⟩ := Filter.eventually_atTop.mp (hsum (ε / 2) (half_pos hε))
  have hs_approx : dist (∑ i ∈ s, lp.single 2 i (x i)) x < ε / 2 := hs s le_rfl
  let δ : ℝ := ε / (2 * ((s.card : ℝ) + 1))
  have hδ : 0 < δ := by positivity
  have hpick : ∀ i : ℕ, ∃ d : D, dist (d : ℂ) (x i) < δ := fun i ↦ by
    obtain ⟨c, hcB, hcD⟩ := dense_iff_inter_open.mp hDd (Metric.ball (x i) δ)
      Metric.isOpen_ball ⟨x i, Metric.mem_ball_self hδ⟩
    exact ⟨⟨c, hcD⟩, hcB⟩
  choose d hd using hpick
  let l : List (ℕ × D) := s.toList.map fun i ↦ (i, d i)
  refine ⟨Φ l, ?_, ⟨l, rfl⟩⟩
  rw [Metric.mem_ball]
  have hΦeq : Φ l = ∑ i ∈ s, lp.single 2 i (d i : ℂ) := by
    have hmap : l.map (fun p : ℕ × D ↦ lp.single (E := fun _ : ℕ ↦ ℂ) 2 p.1 (p.2 : ℂ)) =
        s.toList.map (fun i ↦ lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ)) := by
      simp only [List.map_map, List.map_inj_left, Finset.mem_toList, comp_apply, implies_true, l]
    change (l.map fun p ↦ lp.single (E := fun _ : ℕ ↦ ℂ) 2 p.1 (p.2 : ℂ)).sum = _
    rw [hmap, ← Multiset.sum_coe, ← Multiset.map_coe, Finset.coe_toList]
    rfl
  have hdiff : dist (Φ l) (∑ i ∈ s, lp.single 2 i (x i)) < ε / 2 := by
    rw [hΦeq, dist_eq_norm, ← Finset.sum_sub_distrib]
    calc ‖∑ i ∈ s, (lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ) - lp.single 2 i (x i))‖
        ≤ ∑ i ∈ s, ‖lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ) - lp.single 2 i (x i)‖ :=
          norm_sum_le _ _
      _ = ∑ i ∈ s, dist ((d i : ℂ)) (x i) := by
          refine Finset.sum_congr rfl fun i _ ↦ ?_
          have hsub : lp.single (E := fun _ : ℕ ↦ ℂ) 2 i (d i : ℂ) - lp.single 2 i (x i) =
              lp.single (E := fun _ : ℕ ↦ ℂ) 2 i ((d i : ℂ) - x i) := by
            ext j
            by_cases hj : j = i
            · subst hj; simp only [AddSubgroupClass.coe_sub, PreLp.sub_apply, lp.single_apply,
                Pi.single_eq_same, lp.single_sub]
            · simp only [AddSubgroupClass.coe_sub, PreLp.sub_apply, lp.single_apply, ne_eq, hj,
                not_false_eq_true, Pi.single_eq_of_ne, sub_self, lp.single_sub]
          rw [hsub, lp.norm_single (by norm_num : (0 : ENNReal) < 2), dist_eq_norm]
      _ ≤ ∑ _i ∈ s, δ := Finset.sum_le_sum fun i _ ↦ le_of_lt (hd i)
      _ = (s.card : ℝ) * δ := by simp only [Finset.sum_const, nsmul_eq_mul]
      _ < ((s.card : ℝ) + 1) * δ := by nlinarith
      _ = ε / 2 := by
          dsimp only [δ]
          field_simp
  exact lt_of_le_of_lt (dist_triangle _ _ _) (by linarith)

private theorem op0165_to_op0227 :
    Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup →
      RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup := by
  intro h0165 G hGg tG hGtg hGpol
  let H : Type := lp (fun _ : ℕ ↦ ℂ) 2
  let b : ℕ → H := fun n ↦ lp.single 2 n (1 : ℂ)
  have hb_norm : ∀ n : ℕ, ‖b n‖ = 1 := fun n ↦ by
    rw [show b n = lp.single 2 n (1 : ℂ) from rfl,
      lp.norm_single (by norm_num : (0 : ENNReal) < 2), norm_one]
  have hb_orth : ∀ m n : ℕ, m ≠ n → inner ℂ (b m) (b n) = 0 := fun m n hmn ↦ by
    rw [lp.inner_eq_tsum (b m) (b n)]
    have h0 : ∀ k : ℕ, inner ℂ (b m k) (b n k) = 0 := fun k ↦ by
      by_cases hkm : k = m
      · subst hkm
        simp only [lp.single_apply, Pi.single_eq_same, ne_eq, Ne.symm hmn, not_false_eq_true,
            Pi.single_eq_of_ne', RCLike.inner_apply, map_one, mul_one, b]
      · simp only [lp.single_apply, ne_eq, hkm, not_false_eq_true, Pi.single_eq_of_ne,
          RCLike.inner_apply, map_zero, mul_zero, b]
    simp_rw [h0]
    exact tsum_zero
  have hHsep : SeparableSpace H := separableSpace_l2_nat
  let _ : Group (Opit2Ch38To55.UnitaryOp H) := unitaryOpGroup H
  have hUtg : IsTopologicalGroup (Opit2Ch38To55.UnitaryOp H) := unitaryOp_isTopologicalGroup H
  obtain ⟨S, π, hπcont, hπopen, hπsurj⟩ :=
    h0165 H inferInstance hHsep ⟨b, hb_norm, hb_orth⟩ (Opit2Ch38To55.UnitaryOp H)
      (Homeomorph.refl _) hUtg (fun _ ↦ rfl) (fun _ _ _ ↦ rfl) G hGtg hGpol
  refine ⟨H, inferInstance, inferInstance, S, inferInstance, inferInstance,
    fun s ↦ s.val.val, π, inferInstance, hHsep, inferInstance,
    fun s ↦ ⟨s.val.property.1, s.val.property.2.1, s.val.property.2.2.2, s.val.property.2.2.1⟩,
    fun _ ↦ rfl, fun _ _ _ ↦ rfl,
    fun x ↦ (continuous_apply x).comp (continuous_subtypeVal.comp continuous_subtypeVal),
    fun s₁ s₂ heq ↦ Subtype.ext (Subtype.ext heq),
    fun U hUo h1U ↦ ?_, hπcont, hπopen, hπsurj⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.mp hUo
  obtain ⟨W, hWo, rfl⟩ := isOpen_induced_iff.mp hVo
  have h1W : (id : H → H) ∈ W := h1U
  rw [isOpen_pi_iff] at hWo
  obtain ⟨F, u, hu, hFsub⟩ := hWo id h1W
  have hε_ex : ∀ v ∈ F, ∃ δ : ℝ, 0 < δ ∧ Metric.ball v δ ⊆ u v := fun v hv ↦
    Metric.isOpen_iff.mp (hu v hv).1 v (hu v hv).2
  classical
  choose r hr_pos hr_sub using hε_ex
  by_cases hFe : F.Nonempty
  · let r' : H → ℝ := fun v ↦ if hv : v ∈ F then r v hv else 1
    let ε : ℝ := (F.image r').min' (hFe.image r')
    have hε : 0 < ε := by
      obtain ⟨v, hvF, hrv⟩ := Finset.mem_image.mp (Finset.min'_mem _ (hFe.image r'))
      have hpos : 0 < r' v := by simp only [hvF, ↓reduceDIte, hr_pos v hvF, r']
      exact show 0 < (F.image r').min' (hFe.image r') from hrv ▸ hpos
    refine ⟨F, ε, hε, fun s hs ↦ hFsub fun v hvF ↦ ?_⟩
    have hvF' : v ∈ F := Finset.mem_coe.mp hvF
    have hle : ε ≤ r' v := Finset.min'_le _ _ (Finset.mem_image_of_mem r' hvF')
    have hr'eq : r' v = r v hvF' := by simp only [r', hvF', ↓reduceDIte]
    rw [hr'eq] at hle
    exact hr_sub v hvF'
      (by simpa only [Metric.mem_ball, dist_eq_norm] using lt_of_lt_of_le (hs v hvF') hle)
  · rw [Finset.not_nonempty_iff_eq_empty] at hFe
    subst hFe
    exact ⟨∅, 1, zero_lt_one, fun s _ ↦ hFsub fun v hv ↦ False.elim (Finset.notMem_empty v hv)⟩

/-- `TBE-OP-0227 ↔ TBE-OP-0165`. -/
theorem op0227_iff_op0165 :
    RecentProgress3Part2.KechrisPolishGroupQuotientOfUnitarySubgroup ↔
      Opit2Ch38To55.KechrisEveryPolishGroupQuotientOfUnitarySubgroup :=
  ⟨op0227_to_op0165, op0165_to_op0227⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesEquiv8

end
end _Consolidated_003

-- Source: AgyProfilesKatetovShirota.lean
section _Consolidated_004

/-!
# Katětov–Shirota measurable-cardinal equivalences

This module proves two general ZFC theorems and derives nine open-problem equivalences merged into
`¬ TBE-OP-4886` (`¬ DiscreteSpacesRealcompact`):

1. **Submetrizable Tychonoff Katětov–Shirota theorem:** Every completely regular submetrizable
   space whose cardinality lies below every measurable cardinal is realcompact. Given a
   real-convergent ultrafilter `F`, the coarser metrizable topology forces `F` to converge to a
   point `x` in the metric `d`; if `F` failed to converge to `x` in the finer topology, complete
   regularity would yield `g ∈ C(X, ℝ)` with `g x = 0` and `g → 1` along `F`, so
   `y ↦ (d y x + |g y - 1|)⁻¹` would be continuous on `X` yet diverge along `F`.
   This establishes equivalence with `¬ TBE-OP-4886` for the eight submetrizable problems
   `TBE-OP-7175`, `7389`, `7477`, `7485`, `7488`, `7503`, `7505`, and `7644`.

2. **Extremally disconnected linearly orderable spaces are discrete:** For any point `x` in an
   extremally disconnected LOTS, if `x ∈ closure (Iio x)` then `Iio x` has a cofinal well-ordered
   subset `C` with no maximum; colouring `C` in `Fin 4` by well-founded recursion splits `Iio x`
   into two disjoint open unions of intervals whose closures both contain `x`, contradicting
   extremal disconnectedness. Dually `x ∉ closure (Ioi x)`, so `{x}` is open.
   This establishes equivalence with `¬ TBE-OP-4886` for `TBE-OP-7508`.

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesKatetovShirota

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Equivalence with `¬ DiscreteSpacesRealcompact` -/

private theorem not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable :
    ¬ DiscreteSpacesRealcompact ↔ ∃ A : Type, ¬ BelowMeasurable A := by
  have h : DiscreteSpacesRealcompact ↔ ∀ A : Type, BelowMeasurable A := by
    constructor
    · intro h A
      let : TopologicalSpace A := ⊥
      have : DiscreteTopology A := ⟨rfl⟩
      exact realcompactSpace_iff_belowMeasurable_of_discrete.mp (h A inferInstance)
    · intro h X _ _
      exact realcompactSpace_iff_belowMeasurable_of_discrete.mpr (h X)
  rw [h]
  push Not
  rfl

private theorem t2_of_metrizable {X : Type*} [TopologicalSpace X] [MetrizableSpace X] :
    T2Space X := by
  let := metrizableSpaceMetric X
  infer_instance

private theorem t2Space_of_submetrizableSpace {X : Type*} [τ : TopologicalSpace X]
    [hsub : SubmetrizableSpace X] : T2Space X := by
  obtain ⟨t, hle, hmet⟩ := hsub.exists_metrizable_le
  have ht2 : @T2Space X t := @t2_of_metrizable X t hmet
  exact @T2Space.mk X τ fun x y hxy ↦ by
    obtain ⟨u, v, hu, hv, hxu, hyv, huv⟩ := @t2_separation X t ht2 x y hxy
    exact ⟨u, v, hle u hu, hle v hv, hxu, hyv, huv⟩

private theorem exists_dist_of_metrizable {X : Type*} [TopologicalSpace X] [MetrizableSpace X]
    (x : X) :
    ∃ d : X → ℝ, Continuous d ∧ (∀ y, 0 ≤ d y) ∧ (∀ y, d y = 0 ↔ y = x) ∧
      Tendsto d (𝓝 x) (𝓝 0) := by
  let := metrizableSpaceMetric X
  refine ⟨fun y ↦ dist y x, continuous_id.dist continuous_const, fun _ ↦ dist_nonneg,
    fun _ ↦ dist_eq_zero, ?_⟩
  have hcont : Continuous (fun y : X ↦ dist y x) := continuous_id.dist continuous_const
  simpa only [dist_self] using hcont.tendsto x

private theorem exists_tendsto_dist_of_submetrizable {X : Type*} [τ : TopologicalSpace X]
    [hsub : SubmetrizableSpace X] (hX : BelowMeasurable X) {F : Filter X} [F.NeBot]
    (hF : @RealConvergent X τ F) :
    ∃ (x : X) (d : X → ℝ), @Continuous X ℝ τ _ d ∧ (∀ y, 0 ≤ d y) ∧ (∀ y, d y = 0 ↔ y = x) ∧
      Tendsto d F (𝓝 0) := by
  obtain ⟨t, hle, hmet⟩ := hsub.exists_metrizable_le
  have hreal_t : @RealcompactSpace X t :=
    @realcompactSpace_of_metrizable_of_belowMeasurable X t hmet hX
  have hid : @Continuous X X τ t id := continuous_id_of_le hle
  obtain ⟨x, hx_t⟩ :=
    @RealConvergent.exists_tendsto_of_realcompactSpace X τ F _ hF X t hreal_t id hid
  obtain ⟨d, hd_cont_t, hd_nonneg, hd_zero, hd_tend_t⟩ := @exists_dist_of_metrizable X t hmet x
  exact ⟨x, d, @continuous_def X ℝ τ _ d |>.mpr fun s hs ↦ hle _ (hd_cont_t.isOpen_preimage s hs),
    hd_nonneg, hd_zero, hd_tend_t.comp hx_t⟩

/-! ### Katětov–Shirota theorem for submetrizable Tychonoff spaces -/

/-- Every completely regular submetrizable space whose cardinality lies below every measurable
cardinal is realcompact. -/
theorem realcompactSpace_of_submetrizable_of_belowMeasurable {X : Type*} [τ : TopologicalSpace X]
    [CompletelyRegularSpace X] [hsub : SubmetrizableSpace X] (hX : BelowMeasurable X) :
    RealcompactSpace X := by
  have : T2Space X := t2Space_of_submetrizableSpace
  have : T0Space X := inferInstance
  have : T35Space X := {}
  refine RealcompactSpace.of_real_ultrafilters fun F hF ↦ ?_
  obtain ⟨x, d, hd_cont, hd_nonneg, hd_zero, hd_tend⟩ :=
    exists_tendsto_dist_of_submetrizable hX hF
  refine ⟨x, ?_⟩
  rw [le_nhds_iff]
  intro U hxU hUo
  by_contra hUF
  have hUc : Uᶜ ∈ F := F.compl_mem_iff_notMem.mpr hUF
  obtain ⟨g, hg_cont, hgx, hgU⟩ :=
    CompletelyRegularSpace.completely_regular_isOpen x U hUo hxU
  have hg_one : ∀ y ∈ Uᶜ, (g y : ℝ) = 1 := fun y hy ↦ by
    have := hgU hy
    simpa only [Icc.coe_eq_one, Pi.one_apply, Icc.coe_one] using congrArg Subtype.val this
  have hg_tend : Tendsto (fun y ↦ (g y : ℝ)) (F : Filter X) (𝓝 1) :=
    tendsto_nhds_of_eventually_eq (Filter.mem_of_superset hUc hg_one)
  let k : X → ℝ := fun y ↦ d y + |(g y : ℝ) - 1|
  have hk_cont : Continuous k :=
    hd_cont.add (((continuous_subtypeVal.comp hg_cont).sub continuous_const).abs)
  have hk_ne : ∀ y : X, k y ≠ 0 := fun y hy ↦ by
    have hd0 : 0 ≤ d y := hd_nonneg y
    have ha0 : 0 ≤ |(g y : ℝ) - 1| := abs_nonneg _
    have hdist0 : d y = 0 := by linarith
    have habs0 : |(g y : ℝ) - 1| = 0 := by linarith
    have hyx : y = x := (hd_zero y).mp hdist0
    have hgy1 : (g y : ℝ) = 1 := sub_eq_zero.mp (abs_eq_zero.mp habs0)
    have hgx0 : (g x : ℝ) = 0 := by simpa only [Icc.coe_eq_zero,
        Icc.coe_zero] using congrArg Subtype.val hgx
    rw [hyx, hgx0] at hgy1
    exact zero_ne_one hgy1
  have hk_tend : Tendsto k (F : Filter X) (𝓝 0) := by
    have hsub_tend : Tendsto (fun y ↦ |(g y : ℝ) - 1|) (F : Filter X) (𝓝 |(1 : ℝ) - 1|) :=
      (hg_tend.sub tendsto_const_nhds).abs
    simpa only [sub_self, abs_zero, add_zero] using hd_tend.add hsub_tend
  obtain ⟨L, hL⟩ := hF ⟨fun y ↦ (k y)⁻¹, hk_cont.inv₀ hk_ne⟩
  have hprod : Tendsto (fun y ↦ k y * (k y)⁻¹) (F : Filter X) (𝓝 (0 * L)) := hk_tend.mul hL
  simp only [mul_inv_cancel₀ (hk_ne _), zero_mul] at hprod
  exact one_ne_zero (tendsto_nhds_unique tendsto_const_nhds hprod)

/-! ### Complete regularity helpers -/

private theorem completelyRegularSpace_of_locallyCompact_t2 {X : Type*} [TopologicalSpace X]
    [LocallyCompactSpace X] [T2Space X] : CompletelyRegularSpace X := by
  have : CompactSpace (OnePoint X) := inferInstance
  have : T2Space (OnePoint X) := inferInstance
  have : NormalSpace (OnePoint X) := inferInstance
  have : CompletelyRegularSpace (OnePoint X) := inferInstance
  exact (OnePoint.isOpenEmbedding_coe (X := X)).isEmbedding.isInducing.completelyRegularSpace

private theorem completelyRegularSpace_of_zeroDimensional {X : Type*} [TopologicalSpace X]
    [hzd : ZeroDimensionalSpace X] : CompletelyRegularSpace X := by
  refine ⟨fun x s hs hxs ↦ ?_⟩
  obtain ⟨U, ⟨hUcl, hxU⟩, hUs⟩ :=
    (zeroDimensionalSpace_iff_nhds_hasBasis_isClopen.mp hzd x).mem_iff.mp
      (hs.isOpen_compl.mem_nhds hxs)
  classical
  let f : X → unitInterval := fun y ↦ if y ∈ U then 0 else 1
  have hf : Continuous f := by
    rw [continuous_def]
    intro V _
    have hpre : f ⁻¹' V =
        (if (0 : unitInterval) ∈ V then U else ∅) ∪
        (if (1 : unitInterval) ∈ V then Uᶜ else ∅) := by
      ext y
      by_cases hy : y ∈ U <;> simp [f, hy]
    rw [hpre]
    refine IsOpen.union ?_ ?_
    · split_ifs
      · exact hUcl.isOpen
      · exact isOpen_empty
    · split_ifs
      · exact hUcl.isClosed.isOpen_compl
      · exact isOpen_empty
  refine ⟨f, hf, by simp only [hxU, ↓reduceIte, f], fun y hy ↦ ?_⟩
  have hyU : y ∉ U := fun h ↦ hUs h hy
  simp only [hyU, ↓reduceIte, Pi.one_apply, f]

/-! ### Discrete LOTS and discrete topological group witnesses -/

private theorem orderTopology_lex_discrete {A : Type} :
    ∃ (τ : TopologicalSpace (A ×ₗ ℤ)) (o : LinearOrder (A ×ₗ ℤ)),
      @OrderTopology (A ×ₗ ℤ) τ o.toPreorder ∧ @DiscreteTopology (A ×ₗ ℤ) τ := by
  classical
  let : LinearOrder A := linearOrderOfSTO WellOrderingRel
  let : TopologicalSpace (A ×ₗ ℤ) := Preorder.topology (A ×ₗ ℤ)
  have hord : OrderTopology (A ×ₗ ℤ) := ⟨rfl⟩
  have hdisc : DiscreteTopology (A ×ₗ ℤ) := by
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
  exact ⟨inferInstance, inferInstance, hord, hdisc⟩

private theorem not_realcompactSpace_lex_discrete {A : Type} (hA : ¬ BelowMeasurable A) :
    ∃ (X : Type) (τ : TopologicalSpace X) (o : LinearOrder X),
      @OrderTopology X τ o.toPreorder ∧ @DiscreteTopology X τ ∧ ¬ @RealcompactSpace X τ := by
  obtain ⟨τ, o, hord, hdisc⟩ := orderTopology_lex_discrete (A := A)
  refine ⟨A ×ₗ ℤ, τ, o, hord, hdisc, fun hrc ↦ hA ?_⟩
  have hbm : BelowMeasurable (A ×ₗ ℤ) :=
    @realcompactSpace_iff_belowMeasurable_of_discrete (A ×ₗ ℤ) τ hdisc |>.mp hrc
  exact BelowMeasurable.of_le
    (Cardinal.mk_le_of_injective (f := fun a : A ↦ toLex (a, (0 : ℤ)))
      fun a b h ↦ congrArg (fun p ↦ (ofLex p).1) h) hbm

private theorem not_realcompactSpace_group_discrete {A : Type} (hA : ¬ BelowMeasurable A) :
    ∃ (X : Type) (τ : TopologicalSpace X),
      @AdmitsTopologicalGroupStructure X τ ∧ @DiscreteTopology X τ ∧ ¬ @RealcompactSpace X τ := by
  let G := Multiplicative (A →₀ ℤ)
  let τ : TopologicalSpace G := ⊥
  have hdisc : @DiscreteTopology G τ := ⟨rfl⟩
  have hgrp : @IsTopologicalGroup G τ inferInstance := by
    let : TopologicalSpace G := τ
    exact { continuous_mul := continuous_of_discreteTopology
            continuous_inv := continuous_of_discreteTopology }
  have hadm : @AdmitsTopologicalGroupStructure G τ := ⟨⟨inferInstance, hgrp⟩⟩
  refine ⟨G, τ, hadm, hdisc, fun hrc ↦ hA ?_⟩
  have hbm : BelowMeasurable G :=
    @realcompactSpace_iff_belowMeasurable_of_discrete G τ hdisc |>.mp hrc
  have hinj : Function.Injective (fun a : A ↦ Multiplicative.ofAdd (Finsupp.single a (1 : ℤ))) := by
    intro a b h
    have h' : Finsupp.single a (1 : ℤ) = Finsupp.single b (1 : ℤ) :=
      Multiplicative.ofAdd.injective h
    exact (Finsupp.single_left_inj (one_ne_zero : (1 : ℤ) ≠ 0)).mp h'
  exact BelowMeasurable.of_le (Cardinal.mk_le_of_injective hinj) hbm

/-! ### Extremally disconnected LOTS are discrete -/

/-- In an extremally disconnected linearly ordered topological space, no point lies in the closure
of its strict lower ray `Iio x`. -/
private theorem not_mem_closure_Iio_of_extremallyDisconnected {X : Type*} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [ExtremallyDisconnected X] (x : X) :
    x ∉ closure (Iio x) := by
  classical
  intro hx_cl
  have hno_max : ∀ a < x, ∃ b, a < b ∧ b < x := by
    intro a ha
    have hne : (Ioi a ∩ Iio x).Nonempty :=
      mem_closure_iff.mp hx_cl (Ioi a) isOpen_Ioi ha
    obtain ⟨b, hba, hbx⟩ := hne
    exact ⟨b, hba, hbx⟩
  obtain ⟨y₀, hy₀⟩ : ∃ y, y < x := by
    obtain ⟨y, _, hy⟩ := mem_closure_iff.mp hx_cl univ isOpen_univ (mem_univ x)
    exact ⟨y, hy⟩
  -- Build a cofinal well-ordered subset `C ⊆ Iio x` via left-to-right maxima of `WellOrderingRel`.
  let hwfW : WellFounded (WellOrderingRel (α := X)) :=
    (inferInstance : IsWellOrder X WellOrderingRel).wf
  let C : Set X := {y | y < x ∧ ∀ z, z < x → WellOrderingRel z y → z < y}
  have hC_sub : ∀ c : C, c.val < x := fun c ↦ c.property.1
  have hC_wf : WellFounded (fun a b : C ↦ a < b) := by
    refine ⟨fun c ↦ ?_⟩
    suffices ∀ y : X, ∀ hy : y ∈ C, Acc (fun a b : C ↦ a < b) ⟨y, hy⟩ from this c.val c.property
    intro y
    refine hwfW.induction (C := fun y ↦ ∀ hy : y ∈ C, Acc (fun a b : C ↦ a < b) ⟨y, hy⟩) y
      fun y ih hy ↦ Acc.intro _ fun b hby ↦ ?_
    have hrel : WellOrderingRel b.val y := by
      rcases @trichotomous _ WellOrderingRel _ b.val y with h | heq | h
      · exact h
      · exact False.elim (ne_of_lt hby (Subtype.ext heq))
      · exact False.elim (lt_asymm hby (b.property.2 y hy.1 h))
    exact ih b.val hrel b.property
  have hC_cofinal : ∀ a < x, ∃ c : C, a ≤ c.val := by
    intro a ha
    let S : Set X := {w | a ≤ w ∧ w < x}
    have hSne : S.Nonempty := ⟨a, le_rfl, ha⟩
    let w := hwfW.min S hSne
    have hwS : w ∈ S := hwfW.min_mem S hSne
    refine ⟨⟨w, hwS.2, fun z hzx hzw ↦ ?_⟩, hwS.1⟩
    by_contra hle
    have haw : a ≤ z := hwS.1.trans (not_lt.mp hle)
    exact hwfW.not_lt_min S ⟨haw, hzx⟩ hzw
  have hC_no_max : ∀ c : C, ∃ d : C, c < d := by
    intro c
    obtain ⟨b, hcb, hbx⟩ := hno_max c.val (hC_sub c)
    obtain ⟨d, hbd⟩ := hC_cofinal b hbx
    exact ⟨d, show c.val < d.val from lt_of_lt_of_le hcb hbd⟩
  let succ : C → C := fun c ↦ hC_wf.min {d : C | c < d} (hC_no_max c)
  have hlt_succ : ∀ c : C, c < succ c := fun c ↦
    hC_wf.min_mem {d : C | c < d} (hC_no_max c)
  have hsucc_le : ∀ {c d : C}, c < d → succ c ≤ d := fun {c d} hcd ↦ by
    by_contra hlt
    exact hC_wf.not_lt_min {e : C | c < e} hcd (not_le.mp hlt)
  -- Colour `C` in `Fin 4` by well-founded recursion so `col (succ c) = col c + 1`.
  let col : C → Fin 4 := hC_wf.fix fun c rec ↦
    if h : ∃ p : C, succ p = c then
      rec h.choose (lt_of_lt_of_eq (hlt_succ h.choose) h.choose_spec) + 1
    else
      0
  have hcol_succ : ∀ c : C, col (succ c) = col c + 1 := by
    intro c
    dsimp only [col]
    rw [WellFounded.fix_eq]
    have hex : ∃ p : C, succ p = succ c := ⟨c, rfl⟩
    simp only [hex, ↓reduceDIte]
    have heq : hex.choose = c := by
      have hspec : succ hex.choose = succ c := hex.choose_spec
      rcases lt_trichotomy hex.choose c with hlt | heq | hgt
      · exfalso
        have h1 : succ hex.choose ≤ c := hsucc_le hlt
        rw [hspec] at h1
        exact not_lt_of_ge h1 (hlt_succ c)
      · exact heq
      · exfalso
        have h1 : succ c ≤ hex.choose := hsucc_le hgt
        exact not_lt_of_ge (le_of_eq_of_le hspec h1) (hlt_succ hex.choose)
    exact congrArg (· + 1) (congrArg col heq)
  let U : Set X := ⋃ c ∈ {c : C | col c = 0}, Ioo c.val (succ (succ c)).val
  let V : Set X := ⋃ c ∈ {c : C | col c = 2}, Ioo c.val (succ (succ c)).val
  have hUo : IsOpen U := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
  have hVo : IsOpen V := isOpen_biUnion fun _ _ ↦ isOpen_Ioo
  have hdisj : Disjoint U V := by
    rw [Set.disjoint_left]
    intro y hyU hyV
    simp only [U, V, mem_iUnion, mem_ofPred_eq, mem_Ioo] at hyU hyV
    obtain ⟨c₁, hc₁, hy1a, hy1b⟩ := hyU
    obtain ⟨c₂, hc₂, hy2a, hy2b⟩ := hyV
    rcases lt_trichotomy c₁ c₂ with hlt | rfl | hgt
    · have hle1 : succ c₁ ≤ c₂ := hsucc_le hlt
      have hne1 : succ c₁ ≠ c₂ := by
        intro heq
        have := hcol_succ c₁
        rw [heq, hc₁, hc₂] at this
        exact absurd this (by decide)
      have hle2 : succ (succ c₁) ≤ c₂ := hsucc_le (lt_of_le_of_ne hle1 hne1)
      exact not_lt_of_ge (hle2 : (succ (succ c₁)).val ≤ c₂.val) (hy2a.trans hy1b)
    · rw [hc₁] at hc₂
      exact absurd hc₂ (by decide)
    · have hle1 : succ c₂ ≤ c₁ := hsucc_le hgt
      have hne1 : succ c₂ ≠ c₁ := by
        intro heq
        have := hcol_succ c₂
        rw [heq, hc₂, hc₁] at this
        exact absurd this (by decide)
      have hle2 : succ (succ c₂) ≤ c₁ := hsucc_le (lt_of_le_of_ne hle1 hne1)
      exact not_lt_of_ge (hle2 : (succ (succ c₂)).val ≤ c₁.val) (hy1a.trans hy2b)
  -- Show `x ∈ closure U` and `x ∈ closure V`.
  have hx_in_cl : ∀ target : Fin 4,
      x ∈ closure (⋃ c ∈ {c : C | col c = target}, Ioo c.val (succ (succ c)).val) := by
    intro target
    rw [mem_closure_iff]
    intro W hWo hxW
    obtain ⟨a, hax, hsub⟩ : ∃ a < x, Ioo a x ⊆ W := by
      have hnhds : W ∈ 𝓝[<] x := nhdsWithin_le_nhds (hWo.mem_nhds hxW)
      exact (mem_nhdsLT_iff_exists_Ioo_subset' hy₀).mp hnhds
    obtain ⟨c₀, hac₀⟩ := hC_cofinal a hax
    have hhit : ∃ c : C, c₀ ≤ c ∧ col c = target := by
      let c₁ := succ c₀
      let c₂ := succ c₁
      let c₃ := succ c₂
      have h1 : col c₁ = col c₀ + 1 := hcol_succ c₀
      have h2 : col c₂ = col c₀ + 2 := by rw [hcol_succ c₁, h1, add_assoc]; rfl
      have h3 : col c₃ = col c₀ + 3 := by rw [hcol_succ c₂, h2, add_assoc]; rfl
      have hsub4 : ∀ u v : Fin 4, v = u ∨ v = u + 1 ∨ v = u + 2 ∨ v = u + 3 := by decide
      rcases hsub4 (col c₀) target with h | h | h | h
      · exact ⟨c₀, le_rfl, h.symm⟩
      · exact ⟨c₁, (hlt_succ c₀).le, h1.trans h.symm⟩
      · exact ⟨c₂, ((hlt_succ c₀).trans (hlt_succ c₁)).le, h2.trans h.symm⟩
      · exact ⟨c₃, (((hlt_succ c₀).trans (hlt_succ c₁)).trans (hlt_succ c₂)).le, h3.trans h.symm⟩
    obtain ⟨c, hc₀c, hcolc⟩ := hhit
    refine ⟨(succ c).val, hsub ⟨?_, hC_sub (succ c)⟩, ?_⟩
    · exact lt_of_le_of_lt (hac₀.trans hc₀c) (hlt_succ c)
    · exact mem_biUnion hcolc ⟨hlt_succ c, hlt_succ (succ c)⟩
  have hxU : x ∈ closure U := hx_in_cl 0
  have hxV : x ∈ closure V := hx_in_cl 2
  have hclU_open : IsOpen (closure U) := ExtremallyDisconnected.open_closure U hUo
  have hcl_disj : Disjoint (closure U) V := by
    rw [Set.disjoint_left]
    intro y hyU hyV
    have ⟨z, hzV, hzU⟩ := mem_closure_iff.mp hyU V hVo hyV
    exact Set.disjoint_left.mp hdisj hzU hzV
  obtain ⟨y, hyU, hyV⟩ := mem_closure_iff.mp hxV (closure U) hclU_open hxU
  exact Set.disjoint_left.mp hcl_disj hyU hyV

/-- Every extremally disconnected linearly ordered topological space is discrete. -/
theorem discreteTopology_of_extremallyDisconnected_orderTopology {X : Type*} [TopologicalSpace X]
    [LinearOrder X] [OrderTopology X] [ExtremallyDisconnected X] : DiscreteTopology X := by
  rw [discreteTopology_iff_isOpen_singleton]
  intro x
  have hleft : x ∉ closure (Iio x) := not_mem_closure_Iio_of_extremallyDisconnected x
  have hright : x ∉ closure (Ioi x) := by
    have hed : ExtremallyDisconnected Xᵒᵈ :=
      ⟨fun U hU ↦ @ExtremallyDisconnected.open_closure X _ _ U hU⟩
    exact @not_mem_closure_Iio_of_extremallyDisconnected Xᵒᵈ _ _ _ hed (OrderDual.toDual x)
  have heq : ({x} : Set X) = (closure (Iio x))ᶜ ∩ (closure (Ioi x))ᶜ := by
    ext y
    simp only [mem_singleton_iff, mem_inter_iff, mem_compl_iff]
    constructor
    · rintro rfl
      exact ⟨hleft, hright⟩
    · rintro ⟨h1, h2⟩
      rcases lt_trichotomy y x with hlt | rfl | hgt
      · exact False.elim (h1 (subset_closure hlt))
      · rfl
      · exact False.elim (h2 (subset_closure hgt))
  rw [heq]
  exact isClosed_closure.isOpen_compl.inter isClosed_closure.isOpen_compl

/-! ### Nine equivalences merged into `¬ TBE-OP-4886` -/

/-- `TBE-OP-7175`: perfectly normal submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7175_iff_not_op4886 :
    Curated100Frontier7175 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : NormalSpace X := inferInstance
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7389`: locally compact submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7389_iff_not_op4886 :
    Curated100Frontier7389 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : CompletelyRegularSpace X := completelyRegularSpace_of_locallyCompact_t2
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7477`: completely regular submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7477_iff_not_op4886 :
    Curated100Frontier7477 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7485`: normal submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7485_iff_not_op4886 :
    Curated100Frontier7485 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7488`: completely normal submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7488_iff_not_op4886 :
    Curated100Frontier7488 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : T2Space X := t2Space_of_submetrizableSpace
    have : NormalSpace X := inferInstance
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7503`: linearly orderable submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7503_iff_not_op4886 :
    Curated100Frontier7503 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, ⟨o, hord⟩, _, hrc⟩
    have : NormalSpace X := inferInstance
    have : CompletelyRegularSpace X := inferInstance
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    obtain ⟨X, τ, o, hord, hdisc, hrc⟩ := not_realcompactSpace_lex_discrete hA
    exact ⟨X, τ, ⟨o, hord⟩, @SubmetrizableSpace.of_metrizableSpace X τ inferInstance, hrc⟩

/-- `TBE-OP-7505`: topological-group-admitting submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7505_iff_not_op4886 :
    Curated100Frontier7505 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : CompletelyRegularSpace X := completelyRegularSpace_of_admitsGroup
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    obtain ⟨X, τ, hadm, hdisc, hrc⟩ := not_realcompactSpace_group_discrete hA
    exact ⟨X, τ, hadm, @SubmetrizableSpace.of_metrizableSpace X τ inferInstance, hrc⟩

/-- `TBE-OP-7644`: zero-dimensional submetrizable non-realcompact iff `¬ TBE-OP-4886`. -/
theorem op7644_iff_not_op4886 :
    Curated100Frontier7644 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, _, hrc⟩
    have : CompletelyRegularSpace X := completelyRegularSpace_of_zeroDimensional
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_of_submetrizable_of_belowMeasurable hX)⟩
  · rintro ⟨A, hA⟩
    let : TopologicalSpace A := ⊥
    have : DiscreteTopology A := ⟨rfl⟩
    exact ⟨A, ⊥, inferInstance, inferInstance,
      fun hrc ↦ hA (realcompactSpace_iff_belowMeasurable_of_discrete.mp hrc)⟩

/-- `TBE-OP-7508`: extremally disconnected linearly orderable non-realcompact iff
`¬ TBE-OP-4886`. -/
theorem op7508_iff_not_op4886 :
    Curated100Frontier7508 ↔ ¬ DiscreteSpacesRealcompact := by
  rw [not_discreteSpacesRealcompact_iff_exists_not_belowMeasurable]
  constructor
  · rintro ⟨X, _, _, ⟨o, hord⟩, hrc⟩
    have : DiscreteTopology X := discreteTopology_of_extremallyDisconnected_orderTopology
    exact ⟨X, fun hX ↦ hrc (realcompactSpace_iff_belowMeasurable_of_discrete.mpr hX)⟩
  · rintro ⟨A, hA⟩
    obtain ⟨X, τ, o, hord, hdisc, hrc⟩ := not_realcompactSpace_lex_discrete hA
    have : @ExtremallyDisconnected X τ := by
      let : TopologicalSpace X := τ
      exact ⟨fun U _ ↦ isOpen_discrete _⟩
    exact ⟨X, τ, this, ⟨o, hord⟩, hrc⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesKatetovShirota

end
end _Consolidated_004

-- Source: AgyProfilesPGroup.lean
section _Consolidated_005

/-!
# Free P-group functor and a non-normal, non-countably-metacompact P-space topological group

We construct:

1. **A deleted P-space plank `PPlank`:** Equip `Option OmegaOne` with the cocountable-at-`none`
   topology (isolated points `some α`) and `Option OmegaTwo` with the co-`≤ ℵ₁`-at-`none`
   topology (isolated points `some β`), and form the deleted product
   `PPlank := {p : Option OmegaOne × Option OmegaTwo // p ≠ (none, none)}`.
   Then `PPlank` is a regular Hausdorff P-space that is not normal (separating the two closed
   edges fails by pigeonhole since `#OmegaTwo = ℵ₂ > ℵ₁ = #OmegaOne`).

2. **The universal clopen-partition P-group functor `FreePGroup X`:** For any regular Hausdorff
   P-space `X`, equip `Multiplicative (X →₀ ZMod 2)` with the group topology whose neighborhood
   basis at `1` consists of the open subgroups `K P` of finitely supported functions summing to
   `0 mod 2` on every cell of a clopen partition `P` of `X`. Countable intersections of clopen
   partitions remain clopen partitions in a P-space, so `FreePGroup X` is a Hausdorff P-space
   abelian topological group (hence completely regular, anticompact, sequentially discrete, and
   without nontrivial convergent sequences) containing `X` as a closed subspace via
   `x ↦ single x 1`.

Applying `FreePGroup` to `PPlank ⊕ RudinDowker.Space` produces a single ZFC P-space topological
group that is neither normal nor countably metacompact (hence fails complete normality, countable
paracompactness, metacompactness, paracompactness, and hereditary paracompactness), resolving 22
`Curated100` open problems simultaneously (`TBE-OP-9509`, `9637`, `9748`, `9773`, `9775`, `9776`,
`9820`, `9902`, `9963`, `9965`, `10003`, `10192`, `10263`, `10272`, `10540`, `10542`, `10645`,
`10646`, `10647`, `10808`, `10813`, `10914`).

This file was written by Antigravity (Google's Gemini 4 Neon) working under the direction of
Evgenii Pavlov.
-/

@[expose] public section

open Cardinal Filter Set Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions.AgyProfilesPGroup

open TopologyByExample
open TopologyByExample.OpenProblems.FrontierMined

/-! ### Part 1: The deleted P-space plank `PPlank` -/

/-- A type of cardinality `ℵ₂` (`(Order.succ ℵ₁).ord.ToType`). -/
def AlephTwo : Type := (Order.succ (Cardinal.aleph 1)).ord.ToType

theorem mk_alephTwo : #AlephTwo = Order.succ (Cardinal.aleph 1) := by
  change #(Order.succ (Cardinal.aleph 1)).ord.ToType = _
  rw [Cardinal.mk_toType, Cardinal.card_ord]

theorem mk_omegaOne : #OmegaOne = Cardinal.aleph 1 := by
  change #(Ordinal.omega 1 : Ordinal.{0}).ToType = Cardinal.aleph 1
  rw [Cardinal.mk_toType, Ordinal.card_omega]

/-- One-point Lindelöfication of discrete `OmegaOne` (neighborhoods of `none` have countable
complement). -/
structure LOne where
  /-- Underlying value in `Option OmegaOne`. -/
  val : Option OmegaOne

namespace LOne

instance instTopologicalSpace : TopologicalSpace LOne where
  IsOpen U := LOne.mk none ∈ U → {α : OmegaOne | LOne.mk (some α) ∉ U}.Countable
  isOpen_univ _ := by simp only [mem_univ, not_true_eq_false, ofPred_false, countable_empty]
  isOpen_inter U V hU hV h := by
    refine ((hU h.1).union (hV h.2)).mono fun α hα ↦ ?_
    simp only [mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union] at hα ⊢
    exact hα
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
    have hsub : {α : OmegaOne | LOne.mk (some α) ∉ ⋃₀ S} ⊆
        {α : OmegaOne | LOne.mk (some α) ∉ U} := fun α hα hmem ↦
      hα (mem_sUnion.mpr ⟨U, hUS, hmem⟩)
    exact (hS U hUS hU).mono hsub

theorem isOpen_singleton_some (α : OmegaOne) : IsOpen ({LOne.mk (some α)} : Set LOne) :=
  fun h ↦ by simp only [mem_singleton_iff, mk.injEq, reduceCtorEq] at h

theorem isClosed_singleton_some (α : OmegaOne) : IsClosed ({LOne.mk (some α)} : Set LOne) := by
  rw [← isOpen_compl_iff]
  intro _
  exact (Set.countable_singleton α).mono fun β hβ ↦ by
    simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hβ
    exact Option.some.inj (LOne.mk.inj hβ)

instance instT2Space : T2Space LOne := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with ⟨_ | α⟩ <;> rcases y with ⟨_ | β⟩
  · exact False.elim (hxy rfl)
  · exact ⟨({LOne.mk (some β)} : Set LOne)ᶜ, {LOne.mk (some β)},
      (isClosed_singleton_some β).isOpen_compl, isOpen_singleton_some β,
      by simp, rfl, disjoint_compl_left⟩
  · exact ⟨{LOne.mk (some α)}, ({LOne.mk (some α)} : Set LOne)ᶜ,
      isOpen_singleton_some α, (isClosed_singleton_some α).isOpen_compl,
      rfl, by simp, disjoint_compl_right⟩
  · exact ⟨{LOne.mk (some α)}, {LOne.mk (some β)},
      isOpen_singleton_some α, isOpen_singleton_some β,
      rfl, rfl, disjoint_singleton.mpr hxy⟩

instance instPSpace : PSpace LOne := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro hmem
  have hsub : {α : OmegaOne | LOne.mk (some α) ∉ ⋂ n, u n} ⊆
      ⋃ n : ℕ, {α : OmegaOne | LOne.mk (some α) ∉ u n} := by
    intro α hα
    simp only [mem_ofPred_eq, mem_iInter, not_forall] at hα
    obtain ⟨n, hn⟩ := hα
    exact mem_iUnion.mpr ⟨n, hn⟩
  exact (countable_iUnion fun n ↦ hu n (mem_iInter.mp hmem n)).mono hsub

instance instRegularSpace : RegularSpace LOne := by
  refine RegularSpace.of_hasBasis (p := fun x U ↦ x ∈ U ∧ IsClopen U) (fun x ↦ ?_)
    (fun _ _ h ↦ h.2.isClosed)
  refine ⟨fun s ↦ ?_⟩
  rw [mem_nhds_iff]
  constructor
  · rintro ⟨U, hUs, hUo, hxU⟩
    rcases x with ⟨_ | α⟩
    · refine ⟨U, ⟨hxU, ?_, hUo⟩, hUs⟩
      rw [← isOpen_compl_iff]
      intro hnone
      exact False.elim (hnone hxU)
    · exact ⟨{LOne.mk (some α)},
        ⟨rfl, isClosed_singleton_some α, isOpen_singleton_some α⟩,
        singleton_subset_iff.mpr (hUs hxU)⟩
  · rintro ⟨U, ⟨hxU, hUcl⟩, hUs⟩
    exact ⟨U, hUs, hUcl.isOpen, hxU⟩

end LOne

/-- One-point `ℵ₂`-Lindelöfication of discrete `AlephTwo` (neighborhoods of `none` have
complement of cardinality `≤ ℵ₁`). -/
structure LTwo where
  /-- Underlying value in `Option AlephTwo`. -/
  val : Option AlephTwo

namespace LTwo

instance instTopologicalSpace : TopologicalSpace LTwo where
  IsOpen U := LTwo.mk none ∈ U → #{β : AlephTwo | LTwo.mk (some β) ∉ U} ≤ Cardinal.aleph 1
  isOpen_univ _ := by simp only [mem_univ, not_true_eq_false, ofPred_false, mk_eq_zero, zero_le]
  isOpen_inter U V hU hV h := by
    have hsub : {β : AlephTwo | LTwo.mk (some β) ∉ U ∩ V} ⊆
        {β : AlephTwo | LTwo.mk (some β) ∉ U} ∪ {β : AlephTwo | LTwo.mk (some β) ∉ V} := by
      intro β hβ
      simp only [mem_ofPred_eq, mem_inter_iff, not_and_or, mem_union] at hβ ⊢
      exact hβ
    calc
      #{β : AlephTwo | LTwo.mk (some β) ∉ U ∩ V}
          ≤ #({β : AlephTwo | LTwo.mk (some β) ∉ U} ∪ {β : AlephTwo | LTwo.mk (some β) ∉ V} :
            Set AlephTwo) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ #{β : AlephTwo | LTwo.mk (some β) ∉ U} + #{β : AlephTwo | LTwo.mk (some β) ∉ V} :=
          Cardinal.mk_union_le _ _
      _ ≤ Cardinal.aleph 1 + Cardinal.aleph 1 := add_le_add (hU h.1) (hV h.2)
      _ = Cardinal.aleph 1 := Cardinal.add_eq_self (Cardinal.aleph0_le_aleph 1)
  isOpen_sUnion S hS h := by
    obtain ⟨U, hUS, hU⟩ := mem_sUnion.mp h
    have hsub : {β : AlephTwo | LTwo.mk (some β) ∉ ⋃₀ S} ⊆
        {β : AlephTwo | LTwo.mk (some β) ∉ U} := fun β hβ hmem ↦
      hβ (mem_sUnion.mpr ⟨U, hUS, hmem⟩)
    exact (Cardinal.mk_le_mk_of_subset hsub).trans (hS U hUS hU)

theorem isOpen_singleton_some (β : AlephTwo) : IsOpen ({LTwo.mk (some β)} : Set LTwo) :=
  fun h ↦ by simp only [mem_singleton_iff, mk.injEq, reduceCtorEq] at h

theorem isClosed_singleton_some (β : AlephTwo) : IsClosed ({LTwo.mk (some β)} : Set LTwo) := by
  rw [← isOpen_compl_iff]
  intro _
  have hsub : {γ : AlephTwo | LTwo.mk (some γ) ∉ ({LTwo.mk (some β)} : Set LTwo)ᶜ} ⊆ {β} := by
    intro γ hγ
    simp only [mem_ofPred_eq, mem_compl_iff, mem_singleton_iff, not_not] at hγ
    exact Option.some.inj (LTwo.mk.inj hγ)
  exact (Cardinal.mk_le_mk_of_subset hsub).trans (by
    rw [Cardinal.mk_singleton]
    exact Cardinal.one_le_aleph0.trans (Cardinal.aleph0_le_aleph 1))

instance instT2Space : T2Space LTwo := by
  refine ⟨fun x y hxy ↦ ?_⟩
  rcases x with ⟨_ | α⟩ <;> rcases y with ⟨_ | β⟩
  · exact False.elim (hxy rfl)
  · exact ⟨({LTwo.mk (some β)} : Set LTwo)ᶜ, {LTwo.mk (some β)},
      (isClosed_singleton_some β).isOpen_compl, isOpen_singleton_some β,
      by simp, rfl, disjoint_compl_left⟩
  · exact ⟨{LTwo.mk (some α)}, ({LTwo.mk (some α)} : Set LTwo)ᶜ,
      isOpen_singleton_some α, (isClosed_singleton_some α).isOpen_compl,
      rfl, by simp, disjoint_compl_right⟩
  · exact ⟨{LTwo.mk (some α)}, {LTwo.mk (some β)},
      isOpen_singleton_some α, isOpen_singleton_some β,
      rfl, rfl, disjoint_singleton.mpr hxy⟩

instance instPSpace : PSpace LTwo := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro hmem
  have hsub : {β : AlephTwo | LTwo.mk (some β) ∉ ⋂ n, u n} ⊆
      ⋃ n : ℕ, {β : AlephTwo | LTwo.mk (some β) ∉ u n} := by
    intro β hβ
    simp only [mem_ofPred_eq, mem_iInter, not_forall] at hβ
    obtain ⟨n, hn⟩ := hβ
    exact mem_iUnion.mpr ⟨n, hn⟩
  calc
    #{β : AlephTwo | LTwo.mk (some β) ∉ ⋂ n, u n}
        ≤ #(⋃ n : ℕ, {β : AlephTwo | LTwo.mk (some β) ∉ u n} : Set AlephTwo) :=
        Cardinal.mk_le_mk_of_subset hsub
    _ ≤ Cardinal.sum (fun n : ℕ ↦ #{β : AlephTwo | LTwo.mk (some β) ∉ u n}) :=
        Cardinal.mk_iUnion_le_sum_mk
    _ ≤ Cardinal.sum (fun _ : ℕ ↦ Cardinal.aleph 1) :=
        Cardinal.sum_le_sum _ _ fun n ↦ hu n (mem_iInter.mp hmem n)
    _ = ℵ₀ * Cardinal.aleph 1 := by simp only [sum_const, lift_eq_id, mk_eq_aleph0, id_eq,
        aleph0_le_aleph, aleph0_mul_eq]
    _ = Cardinal.aleph 1 :=
        Cardinal.mul_eq_right (Cardinal.aleph0_le_aleph 1) (Cardinal.aleph0_le_aleph 1)
          Cardinal.aleph0_ne_zero

instance instRegularSpace : RegularSpace LTwo := by
  refine RegularSpace.of_hasBasis (p := fun x U ↦ x ∈ U ∧ IsClopen U) (fun x ↦ ?_)
    (fun _ _ h ↦ h.2.isClosed)
  refine ⟨fun s ↦ ?_⟩
  rw [mem_nhds_iff]
  constructor
  · rintro ⟨U, hUs, hUo, hxU⟩
    rcases x with ⟨_ | β⟩
    · refine ⟨U, ⟨hxU, ?_, hUo⟩, hUs⟩
      rw [← isOpen_compl_iff]
      intro hnone
      exact False.elim (hnone hxU)
    · exact ⟨{LTwo.mk (some β)},
        ⟨rfl, isClosed_singleton_some β, isOpen_singleton_some β⟩,
        singleton_subset_iff.mpr (hUs hxU)⟩
  · rintro ⟨U, ⟨hxU, hUcl⟩, hUs⟩
    exact ⟨U, hUs, hUcl.isOpen, hxU⟩

end LTwo

/-- Product of two P-spaces is a P-space. -/
private theorem pSpace_prod {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PSpace X] [PSpace Y] : PSpace (X × Y) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  rw [isOpen_iff_forall_mem_open]
  intro p hp
  have hex : ∀ n : ℕ, ∃ (A : Set X) (B : Set Y),
      IsOpen A ∧ IsOpen B ∧ p.1 ∈ A ∧ p.2 ∈ B ∧ A ×ˢ B ⊆ u n := fun n ↦ by
    obtain ⟨A, B, hAo, hBo, hpA, hpB, hsub⟩ :=
      isOpen_prod_iff.mp (hu n) p.1 p.2 (mem_iInter.mp hp n)
    exact ⟨A, B, hAo, hBo, hpA, hpB, hsub⟩
  choose A B hAo hBo hpA hpB hsub using hex
  refine ⟨(⋂ n, A n) ×ˢ (⋂ n, B n), ?_,
    (PSpace.isOpen_iInter A hAo).prod (PSpace.isOpen_iInter B hBo),
    ⟨mem_iInter.mpr hpA, mem_iInter.mpr hpB⟩⟩
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  exact mem_iInter.mpr fun n ↦ hsub n ⟨mem_iInter.mp hx n, mem_iInter.mp hy n⟩

/-- The deleted P-space plank `(LOne × LTwo) \ {(none, none)}`. -/
def PPlank : Type := {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)}

namespace PPlank

instance instTopologicalSpace : TopologicalSpace PPlank :=
  inferInstanceAs (TopologicalSpace {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)})

instance instT2Space : T2Space PPlank :=
  inferInstanceAs (T2Space {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)})

instance instRegularSpace : RegularSpace PPlank :=
  inferInstanceAs (RegularSpace {p : LOne × LTwo // p ≠ (LOne.mk none, LTwo.mk none)})

instance instPSpace : PSpace PPlank := by
  have : PSpace (LOne × LTwo) := pSpace_prod
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  choose v hv hveq using fun n ↦ isOpen_induced_iff.mp (hu n)
  rw [show (⋂ n, u n) = Subtype.val ⁻¹' (⋂ n, v n) by
    rw [preimage_iInter]
    exact iInter_congr fun n ↦ (hveq n).symm]
  exact (PSpace.isOpen_iInter v hv).preimage continuous_subtypeVal

/-- `PPlank` is not normal: the two deleted edges cannot be separated by disjoint open sets. -/
theorem not_normalSpace : ¬ NormalSpace PPlank := by
  intro hnorm
  let A : Set PPlank := {p | p.val.1 = LOne.mk none}
  let B : Set PPlank := {p | p.val.2 = LTwo.mk none}
  have hAc : IsClosed A :=
    isClosed_singleton.preimage (continuous_fst.comp continuous_subtypeVal)
  have hBc : IsClosed B :=
    isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)
  have hdisj : Disjoint A B := by
    rw [Set.disjoint_left]
    intro p hpA hpB
    exact p.property (Prod.ext hpA hpB)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hAc hBc hdisj
  have hU_open_prod : ∀ β : AlephTwo,
      ∃ C : Set OmegaOne, C.Countable ∧
        ∀ α ∉ C, (⟨(LOne.mk (some α), LTwo.mk (some β)), by simp⟩ : PPlank) ∈ U := by
    intro β
    let pt : PPlank := ⟨(LOne.mk none, LTwo.mk (some β)), by simp⟩
    have hptU : pt ∈ U := hAU rfl
    obtain ⟨W, hWo, hW_eq⟩ := isOpen_induced_iff.mp hUo
    have hptW : pt.val ∈ W := by rw [← hW_eq] at hptU; exact hptU
    obtain ⟨U₁, U₂, hU₁o, _, hnoneU₁, hβU₂, hsub⟩ := isOpen_prod_iff.mp hWo _ _ hptW
    refine ⟨{α : OmegaOne | LOne.mk (some α) ∉ U₁}, hU₁o hnoneU₁, fun α hα ↦ ?_⟩
    have hαU₁ : LOne.mk (some α) ∈ U₁ := by
      by_contra hnot
      exact hα hnot
    have hmemW : (LOne.mk (some α), LTwo.mk (some β)) ∈ W := hsub ⟨hαU₁, hβU₂⟩
    rw [← hW_eq]
    exact hmemW
  choose C hCc hCU using hU_open_prod
  have hbound : ∀ β : AlephTwo, ∃ α : OmegaOne,
      ∀ α' : OmegaOne, α < α' →
        (⟨(LOne.mk (some α'), LTwo.mk (some β)), by simp⟩ : PPlank) ∈ U := by
    intro β
    obtain ⟨α, hα⟩ := OmegaOne.bddAbove_of_countable (hCc β)
    exact ⟨α, fun α' hlt ↦ hCU β α' fun hmem ↦ not_lt_of_ge (hα hmem) hlt⟩
  choose αOf hαOf using hbound
  -- By pigeonhole (`#AlephTwo = succ ℵ₁ > ℵ₁ = #OmegaOne`), some fiber of `αOf` has size `> ℵ₁`.
  have hbig : ∃ α₀ : OmegaOne, ¬ #{β : AlephTwo | αOf β = α₀} ≤ Cardinal.aleph 1 := by
    by_contra hsmall
    push Not at hsmall
    have hcov : (Set.univ : Set AlephTwo) = ⋃ α₀ : OmegaOne, {β : AlephTwo | αOf β = α₀} := by
      ext β
      simp only [mem_univ, mem_iUnion, mem_ofPred_eq, exists_eq']
    have hle : #AlephTwo ≤ Cardinal.aleph 1 := by
      calc
        #AlephTwo = #(Set.univ : Set AlephTwo) := (Cardinal.mk_univ (α := AlephTwo)).symm
        _ = #(⋃ α₀ : OmegaOne, {β : AlephTwo | αOf β = α₀} : Set AlephTwo) := by rw [hcov]
        _ ≤ Cardinal.sum (fun α₀ : OmegaOne ↦ #{β : AlephTwo | αOf β = α₀}) :=
            Cardinal.mk_iUnion_le_sum_mk
        _ ≤ Cardinal.sum (fun _ : OmegaOne ↦ Cardinal.aleph 1) :=
            Cardinal.sum_le_sum _ _ hsmall
        _ = #OmegaOne * Cardinal.aleph 1 := by simp only [sum_const, lift_eq_id, id_eq]
        _ = Cardinal.aleph 1 * Cardinal.aleph 1 := by rw [mk_omegaOne]
        _ = Cardinal.aleph 1 := Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)
    rw [mk_alephTwo] at hle
    exact not_lt_of_ge hle (Order.lt_succ (Cardinal.aleph 1))
  obtain ⟨α₀, hα₀_big⟩ := hbig
  let α₁ : OmegaOne := Order.succ α₀
  let ptB : PPlank := ⟨(LOne.mk (some α₁), LTwo.mk none), by simp⟩
  have hptBV : ptB ∈ V := hBV rfl
  obtain ⟨W, hWo, hW_eq⟩ := isOpen_induced_iff.mp hVo
  have hptBW : ptB.val ∈ W := by rw [← hW_eq] at hptBV; exact hptBV
  obtain ⟨V₁, V₂, _, hV₂o, hα₁V₁, hnoneV₂, hsub⟩ := isOpen_prod_iff.mp hWo _ _ hptBW
  let D : Set AlephTwo := {β : AlephTwo | LTwo.mk (some β) ∉ V₂}
  have hD_small : #D ≤ Cardinal.aleph 1 := hV₂o hnoneV₂
  have hnot_sub : ¬ {β : AlephTwo | αOf β = α₀} ⊆ D := fun hsubD ↦
    hα₀_big ((Cardinal.mk_le_mk_of_subset hsubD).trans hD_small)
  obtain ⟨β, hβeq, hβnotD⟩ := Set.not_subset.mp hnot_sub
  have hβV₂ : LTwo.mk (some β) ∈ V₂ := by
    by_contra hnot
    exact hβnotD hnot
  let q : PPlank := ⟨(LOne.mk (some α₁), LTwo.mk (some β)), by simp⟩
  have hqU : q ∈ U := hαOf β α₁ (hβeq.symm ▸ Order.lt_succ α₀)
  have hqV : q ∈ V := by
    rw [← hW_eq]
    exact hsub ⟨hα₁V₁, hβV₂⟩
  exact Set.disjoint_left.mp hUV hqU hqV

end PPlank

/-! ### Part 2: The clopen-partition P-group functor `FreePGroup` -/

/-- A clopen partition of a topological space `X`: an equivalence relation whose equivalence
classes are all open. -/
structure ClopenPartition (X : Type) [TopologicalSpace X] where
  /-- Underlying equivalence relation. -/
  rel : X → X → Prop
  /-- Equivalence proof. -/
  iseqv : Equivalence rel
  /-- Every equivalence class is open. -/
  isOpen_class : ∀ x : X, IsOpen {y : X | rel x y}

namespace ClopenPartition

variable {X : Type} [TopologicalSpace X]

/-- Trivial one-cell partition of `X`. -/
def top : ClopenPartition X where
  rel _ _ := True
  iseqv := ⟨fun _ ↦ trivial, fun _ ↦ trivial, fun _ _ ↦ trivial⟩
  isOpen_class _ := isOpen_univ

/-- Binary partition induced by a clopen set `U`. -/
def ofClopen {U : Set X} (hU : IsClopen U) : ClopenPartition X where
  rel x y := x ∈ U ↔ y ∈ U
  iseqv := ⟨fun _ ↦ Iff.rfl, fun h ↦ h.symm, fun h1 h2 ↦ h1.trans h2⟩
  isOpen_class x := by
    by_cases hx : x ∈ U
    · convert hU.isOpen using 1
      ext y
      simp only [hx, true_iff, ofPred_mem_eq]
    · convert hU.isClosed.isOpen_compl using 1
      ext y
      simp only [hx, false_iff, mem_ofPred_eq, mem_compl_iff]

/-- Common refinement of two clopen partitions. -/
def inf (P Q : ClopenPartition X) : ClopenPartition X where
  rel x y := P.rel x y ∧ Q.rel x y
  iseqv := ⟨fun x ↦ ⟨P.iseqv.refl x, Q.iseqv.refl x⟩,
    fun h ↦ ⟨P.iseqv.symm h.1, Q.iseqv.symm h.2⟩,
    fun h1 h2 ↦ ⟨P.iseqv.trans h1.1 h2.1, Q.iseqv.trans h1.2 h2.2⟩⟩
  isOpen_class x := (P.isOpen_class x).inter (Q.isOpen_class x)

/-- Countable common refinement of clopen partitions on a P-space. -/
def iInf [PSpace X] (P : ℕ → ClopenPartition X) : ClopenPartition X where
  rel x y := ∀ n : ℕ, (P n).rel x y
  iseqv := ⟨fun x n ↦ (P n).iseqv.refl x,
    fun h n ↦ (P n).iseqv.symm (h n),
    fun h1 h2 n ↦ (P n).iseqv.trans (h1 n) (h2 n)⟩
  isOpen_class x := by
    have heq : {y : X | ∀ n : ℕ, (P n).rel x y} = ⋂ n : ℕ, {y : X | (P n).rel x y} := by
      ext y
      simp only [mem_ofPred_eq, mem_iInter]
    rw [heq]
    exact PSpace.isOpen_iInter _ fun n ↦ (P n).isOpen_class x

end ClopenPartition

/-- Underlying additive group of `FreePGroup X`, namely `X →₀ ZMod 2`. -/
abbrev FreePGroup (X : Type) : Type := X →₀ ZMod 2

namespace FreePGroup

variable {X : Type} [TopologicalSpace X]

/-- Sum of `f` over the `P`-equivalence class of `x`. -/
noncomputable def cellSum (P : ClopenPartition X) (f : FreePGroup X) (x : X) : ZMod 2 := by
  classical
  exact ∑ y ∈ f.support.filter (P.rel x), f y

theorem cellSum_eq_sum_filter {S : Finset X} (P : ClopenPartition X) (f : FreePGroup X)
    (hS : f.support ⊆ S) (x : X) :
    cellSum P f x = by classical exact ∑ y ∈ S.filter (P.rel x), f y := by
  classical
  unfold cellSum
  refine Finset.sum_subset (Finset.filter_subset_filter _ hS) fun y hyS hyNot ↦ ?_
  rw [Finset.mem_filter] at hyS hyNot
  have hnot : y ∉ f.support := fun hmem ↦ hyNot ⟨hmem, hyS.2⟩
  exact Finsupp.notMem_support_iff.mp hnot

theorem cellSum_add (P : ClopenPartition X) (f g : FreePGroup X) (x : X) :
    cellSum P (f + g) x = cellSum P f x + cellSum P g x := by
  classical
  let S := f.support ∪ g.support
  have hfg : (f + g).support ⊆ S := Finsupp.support_add
  rw [cellSum_eq_sum_filter P (f + g) hfg x,
    cellSum_eq_sum_filter P f Finset.subset_union_left x,
    cellSum_eq_sum_filter P g Finset.subset_union_right x]
  rw [← Finset.sum_add_distrib]
  rfl

theorem cellSum_zero (P : ClopenPartition X) (x : X) : cellSum P 0 x = 0 := by
  classical
  simp only [cellSum, Finsupp.support_zero, Finset.filter_empty, Finsupp.coe_zero, Pi.zero_apply,
      Finset.sum_const_zero]

theorem cellSum_neg (P : ClopenPartition X) (f : FreePGroup X) (x : X) :
    cellSum P (-f) x = -cellSum P f x := by
  classical
  have h := cellSum_add P f (-f) x
  rw [add_neg_cancel, cellSum_zero] at h
  exact eq_neg_of_add_eq_zero_right h.symm

open Classical in
theorem cellSum_single (P : ClopenPartition X) (a x : X) :
    cellSum P (Finsupp.single a (1 : ZMod 2)) x = if P.rel x a then 1 else 0 := by
  unfold cellSum
  have hsupp : (Finsupp.single a (1 : ZMod 2)).support = {a} := by
    ext y
    simp only [Finsupp.mem_support_iff, Finset.mem_singleton, Finsupp.single_apply]
    by_cases hy : a = y
    · subst hy
      simp only [↓reduceIte, ne_eq, one_ne_zero, not_false_eq_true]
    · simp only [hy, ↓reduceIte, ne_eq, not_true_eq_false, Ne.symm hy]
  rw [hsupp]
  by_cases h : P.rel x a
  · have hfilt : ({a} : Finset X).filter (P.rel x) = {a} := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_singleton]
      exact ⟨fun hy ↦ hy.1, fun hy ↦ ⟨hy, hy ▸ h⟩⟩
    rw [hfilt]
    simp only [Finset.sum_singleton, Finsupp.single_eq_same, h, ↓reduceIte]
  · have hfilt : ({a} : Finset X).filter (P.rel x) = ∅ := by
      ext y
      simp only [Finset.mem_filter, Finset.mem_singleton, Finset.notMem_empty, iff_false]
      rintro ⟨rfl, hrel⟩
      exact h hrel
    rw [hfilt]
    simp only [Finset.sum_empty, h, ↓reduceIte]

/-- The basic open subgroup associated to a clopen partition `P`. -/
def openSubgroup (P : ClopenPartition X) : Set (FreePGroup X) :=
  {f | ∀ x : X, cellSum P f x = 0}

theorem zero_mem_openSubgroup (P : ClopenPartition X) : (0 : FreePGroup X) ∈ openSubgroup P :=
  fun x ↦ cellSum_zero P x

theorem add_mem_openSubgroup {P : ClopenPartition X} {f g : FreePGroup X}
    (hf : f ∈ openSubgroup P) (hg : g ∈ openSubgroup P) : f + g ∈ openSubgroup P := fun x ↦ by
  rw [cellSum_add, hf x, hg x, add_zero]

theorem neg_mem_openSubgroup {P : ClopenPartition X} {f : FreePGroup X}
    (hf : f ∈ openSubgroup P) : -f ∈ openSubgroup P := fun x ↦ by
  rw [cellSum_neg, hf x, neg_zero]

theorem openSubgroup_mono {P Q : ClopenPartition X} (hle : ∀ x y, P.rel x y → Q.rel x y) :
    openSubgroup P ⊆ openSubgroup Q := by
  classical
  intro f hf x
  -- Decompose `f.support.filter (Q.rel x)` into `P`-equivalence classes.
  let S : Finset X := f.support.filter (Q.rel x)
  have hS : cellSum Q f x = ∑ y ∈ S, f y := rfl
  rw [hS]
  let setoidP : Setoid X := ⟨P.rel, P.iseqv⟩
  let qmap : X → Quotient setoidP := Quotient.mk setoidP
  rw [← Finset.sum_fiberwise_of_maps_to (s := S) (t := S.image qmap) (g := qmap)
    (fun y hy ↦ Finset.mem_image_of_mem qmap hy)]
  refine Finset.sum_eq_zero fun c hc ↦ ?_
  obtain ⟨z, hzS, rfl⟩ := Finset.mem_image.mp hc
  have hfilt : S.filter (fun y ↦ qmap y = qmap z) = f.support.filter (P.rel z) := by
    ext y
    simp only [S, Finset.mem_filter, qmap, Quotient.eq]
    constructor
    · rintro ⟨⟨hyf, _⟩, hyz⟩
      exact ⟨hyf, P.iseqv.symm hyz⟩
    · rintro ⟨hyf, hzy⟩
      have hxz : Q.rel x z := (Finset.mem_filter.mp hzS).2
      exact ⟨⟨hyf, Q.iseqv.trans hxz (hle z y hzy)⟩, P.iseqv.symm hzy⟩
  rw [hfilt]
  exact hf z

/-- The clopen-partition P-group topology on `FreePGroup X`. -/
@[instance_reducible]
def groupTopology (X : Type) [TopologicalSpace X] : TopologicalSpace (FreePGroup X) where
  IsOpen U := ∀ f ∈ U, ∃ P : ClopenPartition X, ∀ g : FreePGroup X, g - f ∈ openSubgroup P → g ∈ U
  isOpen_univ _ _ := ⟨ClopenPartition.top, fun _ _ ↦ trivial⟩
  isOpen_inter U V hU hV f hf := by
    obtain ⟨P, hP⟩ := hU f hf.1
    obtain ⟨Q, hQ⟩ := hV f hf.2
    refine ⟨P.inf Q, fun g hg ↦ ⟨hP g ?_, hQ g ?_⟩⟩
    · exact openSubgroup_mono (P := P.inf Q) (Q := P) (fun _ _ h ↦ h.1) hg
    · exact openSubgroup_mono (P := P.inf Q) (Q := Q) (fun _ _ h ↦ h.2) hg
  isOpen_sUnion S hS f hf := by
    obtain ⟨U, hUS, hfU⟩ := mem_sUnion.mp hf
    obtain ⟨P, hP⟩ := hS U hUS f hfU
    exact ⟨P, fun g hg ↦ mem_sUnion.mpr ⟨U, hUS, hP g hg⟩⟩

/-- Local topological space instance for `FreePGroup X`. -/
local instance instTopologicalSpaceFreePGroup : TopologicalSpace (FreePGroup X) := groupTopology X

theorem isOpen_coset (f : FreePGroup X) (P : ClopenPartition X) :
    IsOpen {g : FreePGroup X | g - f ∈ openSubgroup P} := by
  intro g hg
  refine ⟨P, fun h hh ↦ ?_⟩
  change h - f ∈ openSubgroup P
  have hsub : h - f = (h - g) + (g - f) := by abel
  rw [hsub]
  exact add_mem_openSubgroup hh hg

theorem isTopologicalAddGroup : IsTopologicalAddGroup (FreePGroup X) := by
  have hadd : ContinuousAdd (FreePGroup X) := ⟨by
    rw [continuous_iff_continuousAt]
    rintro ⟨f₁, f₂⟩
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hfU
    obtain ⟨P, hP⟩ := hUo (f₁ + f₂) hfU
    let W₁ : Set (FreePGroup X) := {g | g - f₁ ∈ openSubgroup P}
    let W₂ : Set (FreePGroup X) := {g | g - f₂ ∈ openSubgroup P}
    have hmem : W₁ ×ˢ W₂ ∈ 𝓝 (f₁, f₂) :=
      prod_mem_nhds
        ((isOpen_coset f₁ P).mem_nhds (by simpa [W₁] using zero_mem_openSubgroup P))
        ((isOpen_coset f₂ P).mem_nhds (by simpa [W₂] using zero_mem_openSubgroup P))
    refine Filter.mem_of_superset hmem ?_
    rintro ⟨g₁, g₂⟩ ⟨hg₁, hg₂⟩
    apply hP (g₁ + g₂)
    have hsub : (g₁ + g₂) - (f₁ + f₂) = (g₁ - f₁) + (g₂ - f₂) := by abel
    rw [hsub]
    exact add_mem_openSubgroup hg₁ hg₂⟩
  have hneg : ContinuousNeg (FreePGroup X) := ⟨by
    rw [continuous_iff_continuousAt]
    intro f
    rw [ContinuousAt, tendsto_nhds]
    intro U hUo hfU
    obtain ⟨P, hP⟩ := hUo (-f) hfU
    let W : Set (FreePGroup X) := {g | g - f ∈ openSubgroup P}
    have hmem : W ∈ 𝓝 f :=
      (isOpen_coset f P).mem_nhds (by simpa [W] using zero_mem_openSubgroup P)
    refine Filter.mem_of_superset hmem fun g hg ↦ ?_
    apply hP (-g)
    have hsub : (-g) - (-f) = -(g - f) := by abel
    rw [hsub]
    exact neg_mem_openSubgroup hg⟩
  exact {}

theorem admitsTopologicalGroupStructure : AdmitsTopologicalGroupStructure (FreePGroup X) := by
  let _ : IsTopologicalAddGroup (FreePGroup X) := isTopologicalAddGroup
  let instGrp : Group (FreePGroup X) :=
    { mul := (· + ·)
      mul_assoc := add_assoc
      one := 0
      one_mul := zero_add
      mul_one := add_zero
      inv := (- ·)
      inv_mul_cancel := neg_add_cancel }
  have hmul : Continuous (fun p : FreePGroup X × FreePGroup X ↦ instGrp.mul p.1 p.2) :=
    continuous_add
  have hinv : Continuous (fun f : FreePGroup X ↦ instGrp.inv f) := continuous_neg
  have htg : @IsTopologicalGroup (FreePGroup X) _ instGrp :=
    @IsTopologicalGroup.mk (FreePGroup X) _ instGrp
      (@ContinuousMul.mk _ _ instGrp.toMul hmul) (@ContinuousInv.mk _ _ instGrp.toInv hinv)
  exact ⟨⟨instGrp, htg⟩⟩

theorem pSpace [PSpace X] : PSpace (FreePGroup X) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  intro f hf
  choose P hP using fun n ↦ hu n f (mem_iInter.mp hf n)
  refine ⟨ClopenPartition.iInf P, fun g hg ↦ mem_iInter.mpr fun n ↦ hP n g ?_⟩
  exact openSubgroup_mono (P := ClopenPartition.iInf P) (Q := P n) (fun _ _ h ↦ h n) hg

theorem t1Space [T2Space X] [RegularSpace X] [PSpace X] : T1Space (FreePGroup X) := by
  classical
  refine ⟨fun f ↦ ?_⟩
  rw [← isOpen_compl_iff]
  intro g hgf
  have hne : g - f ≠ 0 := sub_ne_zero.mpr hgf
  obtain ⟨x, hx⟩ : ∃ x : X, (g - f) x ≠ 0 := by
    by_contra hall
    push Not at hall
    exact hne (Finsupp.ext hall)
  -- Separate `x` from `(g - f).support \ {x}` by a clopen set `U`.
  let F : Finset X := (g - f).support.erase x
  have hFc : IsClosed (F : Set X) := F.finite_toSet.isClosed
  have hxF : x ∉ (F : Set X) := by simp only [Finset.coe_erase, Set.mem_sdiff, SetLike.mem_coe,
      Finsupp.mem_support_iff, Finsupp.coe_sub, Pi.sub_apply, ne_eq, mem_singleton_iff,
      not_true_eq_false, and_false, not_false_eq_true, F]
  obtain ⟨U, hUcl, hxU, hUF⟩ := PSpace.exists_isClopen_subset (hFc.isOpen_compl.mem_nhds hxF)
  refine ⟨ClopenPartition.ofClopen hUcl, fun h hh hhf ↦ ?_⟩
  have hhf' : h = f := hhf
  rw [hhf'] at hh
  have hsum := hh x
  rw [show f - g = -(g - f) by abel, cellSum_neg, neg_eq_zero] at hsum
  have hfilt : (g - f).support.filter ((ClopenPartition.ofClopen hUcl).rel x) = {x} := by
    ext y
    simp only [Finset.mem_filter, Finset.mem_singleton, ClopenPartition.ofClopen, hxU, true_iff]
    constructor
    · rintro ⟨hy, hyU⟩
      by_contra hyx
      have hyF : y ∈ (F : Set X) := Finset.mem_erase.mpr ⟨hyx, hy⟩
      exact hUF hyU hyF
    · rintro rfl
      exact ⟨Finsupp.mem_support_iff.mpr hx, hxU⟩
  have hval : cellSum (ClopenPartition.ofClopen hUcl) (g - f) x = (g - f) x := by
    unfold cellSum
    rw [hfilt]
    simp only [Finsupp.coe_sub, Pi.sub_apply, Finset.sum_sub_distrib, Finset.sum_singleton]
  rw [hval] at hsum
  exact hx hsum

/-- Canonical generator map `x ↦ single x 1`. -/
noncomputable def embed (x : X) : FreePGroup X := Finsupp.single x (1 : ZMod 2)

omit [TopologicalSpace X] in
theorem embed_injective : Function.Injective (embed (X := X)) := fun x y h ↦
  (Finsupp.single_left_inj (by decide : (1 : ZMod 2) ≠ 0)).mp h

theorem embed_sub_mem_iff (P : ClopenPartition X) (x y : X) :
    embed y - embed x ∈ openSubgroup P ↔ P.rel x y := by
  classical
  constructor
  · intro h
    have hsum := h x
    unfold embed at hsum
    rw [sub_eq_add_neg, cellSum_add, cellSum_neg, cellSum_single, cellSum_single] at hsum
    simp only [P.iseqv.refl x, ↓reduceIte] at hsum
    by_contra hnot
    simp only [hnot, ↓reduceIte] at hsum
    exact absurd hsum (by decide)
  · intro hxy z
    unfold embed
    rw [sub_eq_add_neg, cellSum_add, cellSum_neg, cellSum_single, cellSum_single]
    by_cases hzx : P.rel z x
    · simp only [hzx, P.iseqv.trans hzx hxy, ↓reduceIte]
      decide
    · have hzy : ¬ P.rel z y := fun h ↦ hzx (P.iseqv.trans h (P.iseqv.symm hxy))
      simp only [hzx, hzy, ↓reduceIte]
      decide

/-- `embed : X → FreePGroup X` is a closed embedding whenever `X` is a regular `T₂` P-space. -/
theorem isClosedEmbedding_embed [T2Space X] [RegularSpace X] [PSpace X] :
    IsClosedEmbedding (embed (X := X)) := by
  classical
  have hcont : Continuous (embed (X := X)) := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨P, hP⟩ := hUo (embed x) hx
    refine ⟨{y | P.rel x y}, fun y hy ↦ hP (embed y) ((embed_sub_mem_iff P x y).mpr hy),
      P.isOpen_class x, P.iseqv.refl x⟩
  have hind : IsInducing (embed (X := X)) := by
    rw [isInducing_iff_nhds]
    intro x
    apply le_antisymm
    · exact hcont.continuousAt.tendsto.le_comap
    · intro U hU
      obtain ⟨V, hVcl, hxV, hVU⟩ := PSpace.exists_isClopen_subset hU
      let P := ClopenPartition.ofClopen hVcl
      let W : Set (FreePGroup X) := {g | g - embed x ∈ openSubgroup P}
      refine Filter.mem_comap.mpr ⟨W, (isOpen_coset (embed x) P).mem_nhds
        (by simpa only [mem_ofPred_eq, sub_self] using zero_mem_openSubgroup P), fun y hy ↦ hVU ?_⟩
      have hrel : P.rel x y := (embed_sub_mem_iff P x y).mp hy
      exact hrel.mp hxV
  have hclosed : IsClosed (range (embed (X := X))) := by
    rw [← isOpen_compl_iff]
    intro f hf
    by_cases hf0 : f = 0
    · subst hf0
      refine ⟨ClopenPartition.top, fun g hg ⟨x, hgx⟩ ↦ ?_⟩
      subst hgx
      have hsum := hg x
      unfold embed at hsum
      rw [sub_zero, cellSum_single] at hsum
      simp only [ClopenPartition.top, ↓reduceIte] at hsum
      exact absurd hsum (by decide)
    · -- Since `f ≠ 0` and `f ∉ range embed`, `f.support` has at least two distinct elements.
      have hne1 : ∀ a : ZMod 2, a ≠ 0 → a = 1 := by decide
      obtain ⟨x₁, hx₁⟩ : ∃ x₁, x₁ ∈ f.support :=
        Finset.ne_empty_iff_nonempty.mp (mt Finsupp.support_eq_empty.mp hf0)
      have hx₁_val : f x₁ = 1 := hne1 (f x₁) (Finsupp.mem_support_iff.mp hx₁)
      have hex₂ : ∃ x₂ ∈ f.support, x₂ ≠ x₁ := by
        by_contra hno
        push Not at hno
        apply hf
        refine ⟨x₁, Finsupp.ext fun y ↦ ?_⟩
        by_cases hy : y = x₁
        · subst hy
          simp only [embed, Finsupp.single_eq_same, hx₁_val]
        · have hy0 : f y = 0 := by
            by_contra hne
            exact hy (hno y (Finsupp.mem_support_iff.mpr hne))
          simp only [embed, ne_eq, Ne.symm hy, not_false_eq_true, Finsupp.single_eq_of_ne', hy0]
      obtain ⟨x₂, hx₂, hx₂₁⟩ := hex₂
      have hx₂_val : f x₂ = 1 := hne1 (f x₂) (Finsupp.mem_support_iff.mp hx₂)
      -- Separate `x₁` from `f.support \ {x₁}` and `x₂` from `f.support \ {x₂}` by clopen sets.
      let F₁ : Finset X := f.support.erase x₁
      have hx₁F₁ : x₁ ∉ (F₁ : Set X) := by simp only [Finset.coe_erase, Set.mem_sdiff,
          SetLike.mem_coe, Finsupp.mem_support_iff, ne_eq, mem_singleton_iff, not_true_eq_false,
          and_false, not_false_eq_true, F₁]
      obtain ⟨U₁, hU₁cl, hx₁U₁, hU₁F⟩ :=
        PSpace.exists_isClopen_subset (F₁.finite_toSet.isClosed.isOpen_compl.mem_nhds hx₁F₁)
      let F₂ : Finset X := f.support.erase x₂
      have hx₂F₂ : x₂ ∉ (F₂ : Set X) := by simp only [Finset.coe_erase, Set.mem_sdiff,
          SetLike.mem_coe, Finsupp.mem_support_iff, ne_eq, mem_singleton_iff, not_true_eq_false,
          and_false, not_false_eq_true, F₂]
      obtain ⟨U₂, hU₂cl, hx₂U₂, hU₂F⟩ :=
        PSpace.exists_isClopen_subset (F₂.finite_toSet.isClosed.isOpen_compl.mem_nhds hx₂F₂)
      let P : ClopenPartition X :=
        (ClopenPartition.ofClopen hU₁cl).inf (ClopenPartition.ofClopen hU₂cl)
      have hP1 : f.support.filter (P.rel x₁) = {x₁} := by
        ext y
        simp only [Finset.mem_filter, Finset.mem_singleton, P, ClopenPartition.inf,
          ClopenPartition.ofClopen, hx₁U₁, true_iff]
        constructor
        · rintro ⟨hy, ⟨hyU₁, _⟩⟩
          by_contra hyx
          exact hU₁F hyU₁ (Finset.mem_erase.mpr ⟨hyx, hy⟩)
        · rintro rfl
          exact ⟨hx₁, hx₁U₁, Iff.rfl⟩
      have hP2 : f.support.filter (P.rel x₂) = {x₂} := by
        ext y
        simp only [Finset.mem_filter, Finset.mem_singleton, P, ClopenPartition.inf,
          ClopenPartition.ofClopen, hx₂U₂, true_iff]
        constructor
        · rintro ⟨hy, ⟨_, hyU₂⟩⟩
          by_contra hyx
          exact hU₂F hyU₂ (Finset.mem_erase.mpr ⟨hyx, hy⟩)
        · rintro rfl
          exact ⟨hx₂, Iff.rfl, hx₂U₂⟩
      refine ⟨P, fun g hg ⟨z, hgz⟩ ↦ ?_⟩
      subst hgz
      have hsum1 : cellSum P (embed z) x₁ = 1 := by
        have h0 := hg x₁
        rw [sub_eq_add_neg, cellSum_add, cellSum_neg] at h0
        have hf1 : cellSum P f x₁ = 1 := by
          unfold cellSum
          rw [hP1]
          simp only [Finset.sum_singleton, hx₁_val]
        rw [hf1] at h0
        exact eq_of_sub_eq_zero (by simpa only [sub_eq_add_neg, ZMod.neg_eq_self_mod_two] using h0)
      have hsum2 : cellSum P (embed z) x₂ = 1 := by
        have h0 := hg x₂
        rw [sub_eq_add_neg, cellSum_add, cellSum_neg] at h0
        have hf2 : cellSum P f x₂ = 1 := by
          unfold cellSum
          rw [hP2]
          simp only [Finset.sum_singleton, hx₂_val]
        rw [hf2] at h0
        exact eq_of_sub_eq_zero (by simpa only [sub_eq_add_neg, ZMod.neg_eq_self_mod_two] using h0)
      unfold embed at hsum1 hsum2
      rw [cellSum_single] at hsum1 hsum2
      have h1 : P.rel x₁ z := by
        by_contra hn
        simp only [hn, ↓reduceIte] at hsum1
        exact absurd hsum1 (by decide)
      have h2 : P.rel x₂ z := by
        by_contra hn
        simp only [hn, ↓reduceIte] at hsum2
        exact absurd hsum2 (by decide)
      have h12 : P.rel x₁ x₂ := P.iseqv.trans h1 (P.iseqv.symm h2)
      have hx₂U₁ : x₂ ∈ U₁ := h12.1.mp hx₁U₁
      exact hU₁F hx₂U₁ (Finset.mem_erase.mpr ⟨hx₂₁, hx₂⟩)
  exact ⟨⟨hind, embed_injective⟩, hclosed⟩

end FreePGroup

/-! ### Part 3: Witness P-group resolving all 22 P4C2 problems -/

/-- Sum of `PPlank` and `RudinDowker.Space`. -/
abbrev BaseSum : Type := PPlank ⊕ RudinDowker.Space

private theorem pSpace_sum {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [PSpace X] [PSpace Y] : PSpace (X ⊕ Y) := by
  refine ⟨fun s hs ↦ ?_⟩
  obtain ⟨u, hu, rfl⟩ := hs.eq_iInter_nat
  rw [isOpen_sum_iff]
  constructor
  · rw [preimage_iInter]
    exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_sum_iff.mp (hu n)).1
  · rw [preimage_iInter]
    exact PSpace.isOpen_iInter _ fun n ↦ (isOpen_sum_iff.mp (hu n)).2

/-- The P-space abelian topological group `FreePGroup (PPlank ⊕ RudinDowker.Space)`. -/
abbrev WitnessGroup : Type := FreePGroup BaseSum

namespace WitnessGroup

noncomputable instance instTopologicalSpace : TopologicalSpace WitnessGroup :=
  FreePGroup.groupTopology BaseSum

theorem admitsGroup : AdmitsTopologicalGroupStructure WitnessGroup :=
  FreePGroup.admitsTopologicalGroupStructure

theorem completelyRegularSpace : CompletelyRegularSpace WitnessGroup := by
  have : AdmitsTopologicalGroupStructure WitnessGroup := admitsGroup
  exact completelyRegularSpace_of_admitsGroup

theorem pSpace : PSpace WitnessGroup := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.pSpace

theorem t1Space : T1Space WitnessGroup := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.t1Space

theorem anticompactSpace : AnticompactSpace WitnessGroup := by
  have : PSpace WitnessGroup := pSpace
  have : T1Space WitnessGroup := t1Space
  refine ⟨fun K hK ↦ ?_⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : CountablyCompactSpace K := inferInstance
  have : Finite K := PSpace.finite_of_countablyCompactSpace
  exact Set.toFinite K

theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace WitnessGroup := by
  have : PSpace WitnessGroup := pSpace
  have : T1Space WitnessGroup := t1Space
  exact PSpace.sequentiallyDiscreteSpace

theorem not_hasNontrivialConvergentSequence : ¬ HasNontrivialConvergentSequence WitnessGroup := by
  have : AnticompactSpace WitnessGroup := anticompactSpace
  exact not_hasNontrivialConvergentSequence_of_anticompactSpace

theorem closedEmbedding_plank :
    IsClosedEmbedding (FreePGroup.embed ∘ (Sum.inl : PPlank → BaseSum)) := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.isClosedEmbedding_embed.comp IsClosedEmbedding.inl

theorem closedEmbedding_rudin :
    IsClosedEmbedding (FreePGroup.embed ∘ (Sum.inr : RudinDowker.Space → BaseSum)) := by
  have : PSpace BaseSum := pSpace_sum
  exact FreePGroup.isClosedEmbedding_embed.comp IsClosedEmbedding.inr

theorem not_normalSpace : ¬ NormalSpace WitnessGroup := fun h ↦ by
  have : NormalSpace PPlank := closedEmbedding_plank.normalSpace
  exact PPlank.not_normalSpace this

theorem not_completelyNormalSpace : ¬ CompletelyNormalSpace WitnessGroup := fun _ ↦
  not_normalSpace inferInstance

theorem not_countablyMetacompactSpace : ¬ CountablyMetacompactSpace WitnessGroup := fun _ ↦ by
  have : CountablyMetacompactSpace RudinDowker.Space :=
    closedEmbedding_rudin.countablyMetacompactSpace
  exact RudinDowker.not_countablyParacompactSpace
    countablyParacompactSpace_of_normal_countablyMetacompact

theorem not_countablyParacompactSpace : ¬ CountablyParacompactSpace WitnessGroup := fun _ ↦
  not_countablyMetacompactSpace inferInstance

theorem not_metacompactSpace : ¬ MetacompactSpace WitnessGroup := fun _ ↦
  not_countablyMetacompactSpace inferInstance

theorem not_paracompactSpace : ¬ ParacompactSpace WitnessGroup := fun _ ↦
  not_metacompactSpace inferInstance

theorem not_hereditarilyParacompactSpace : ¬ HereditarilyParacompactSpace WitnessGroup :=
  fun h ↦ by
    have : ParacompactSpace (Set.univ : Set WitnessGroup) := h.out Set.univ
    let e : (Set.univ : Set WitnessGroup) ≃ₜ WitnessGroup := Homeomorph.Set.univ WitnessGroup
    have hpara : ParacompactSpace WitnessGroup := ⟨fun α s ho hcov ↦ by
      obtain ⟨β, t, hto, htcov, htlf, htref⟩ :=
        ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
          (fun a ↦ (ho a).preimage e.continuous)
          (by rw [← preimage_iUnion, hcov, preimage_univ])
      refine ⟨β, fun b ↦ e '' t b, fun b ↦ e.isOpenMap _ (hto b),
        by rw [← image_iUnion, htcov, image_univ, e.surjective.range_eq], ?_, fun b ↦ ?_⟩
      · intro x
        obtain ⟨U, hU, hfin⟩ := htlf (e.symm x)
        refine ⟨e '' U, by simpa using e.isOpenMap.image_mem_nhds hU,
          hfin.subset fun b hb ↦ ?_⟩
        obtain ⟨y, ⟨u, hu, rfl⟩, ⟨v, hv, hev⟩⟩ := hb
        exact ⟨u, hu, e.injective hev.symm ▸ hv⟩
      · obtain ⟨a, ha⟩ := htref b
        exact ⟨a, by rintro _ ⟨y, hy, rfl⟩; exact ha hy⟩⟩
    exact not_paracompactSpace hpara

end WitnessGroup

/-! ### Part 4: Resolution of all 22 `Curated100` P-group open problems -/

/-- `TBE-OP-9509`: topological group, anticompact, not countably metacompact. -/
theorem op9509 : Curated100Frontier9509 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_countablyMetacompactSpace⟩

/-- `TBE-OP-9637`: topological group, P-space, not paracompact. -/
theorem op9637 : Curated100Frontier9637 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_paracompactSpace⟩

/-- `TBE-OP-9748`: topological group, P-space, not normal. -/
theorem op9748 : Curated100Frontier9748 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-9773`: topological group, anticompact, not normal. -/
theorem op9773 : Curated100Frontier9773 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-9775`: topological group, not completely normal, no nontrivial convergent sequence. -/
theorem op9775 : Curated100Frontier9775 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.not_completelyNormalSpace,
    WitnessGroup.not_hasNontrivialConvergentSequence⟩

/-- `TBE-OP-9776`: topological group, P-space, not countably metacompact. -/
theorem op9776 : Curated100Frontier9776 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_countablyMetacompactSpace⟩

/-- `TBE-OP-9820`: topological group, anticompact, not countably paracompact. -/
theorem op9820 : Curated100Frontier9820 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_countablyParacompactSpace⟩

/-- `TBE-OP-9902`: completely regular, P-space, not normal. -/
theorem op9902 : Curated100Frontier9902 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.completelyRegularSpace, WitnessGroup.pSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-9963`: topological group, anticompact, not hereditarily paracompact. -/
theorem op9963 : Curated100Frontier9963 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_hereditarilyParacompactSpace⟩

/-- `TBE-OP-9965`: topological group, P-space, not hereditarily paracompact. -/
theorem op9965 : Curated100Frontier9965 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_hereditarilyParacompactSpace⟩

/-- `TBE-OP-10003`: topological group, P-space, not countably paracompact. -/
theorem op10003 : Curated100Frontier10003 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_countablyParacompactSpace⟩

/-- `TBE-OP-10192`: topological group, not countably paracompact, no nontrivial convergent
sequence. -/
theorem op10192 : Curated100Frontier10192 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup,
    WitnessGroup.not_countablyParacompactSpace, WitnessGroup.not_hasNontrivialConvergentSequence⟩

/-- `TBE-OP-10263`: topological group, anticompact, not metacompact. -/
theorem op10263 : Curated100Frontier10263 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_metacompactSpace⟩

/-- `TBE-OP-10272`: topological group, P-space, not metacompact. -/
theorem op10272 : Curated100Frontier10272 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_metacompactSpace⟩

/-- `TBE-OP-10540`: topological group, sequentially discrete, not countably metacompact. -/
theorem op10540 : Curated100Frontier10540 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_countablyMetacompactSpace⟩

/-- `TBE-OP-10542`: topological group, sequentially discrete, not normal. -/
theorem op10542 : Curated100Frontier10542 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-10645`: topological group, sequentially discrete, not completely normal. -/
theorem op10645 : Curated100Frontier10645 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_completelyNormalSpace⟩

/-- `TBE-OP-10646`: topological group, not countably metacompact, no nontrivial convergent
sequence. -/
theorem op10646 : Curated100Frontier10646 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup,
    WitnessGroup.not_countablyMetacompactSpace, WitnessGroup.not_hasNontrivialConvergentSequence⟩

/-- `TBE-OP-10647`: topological group, no nontrivial convergent sequence, not normal. -/
theorem op10647 : Curated100Frontier10647 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup,
    WitnessGroup.not_hasNontrivialConvergentSequence, WitnessGroup.not_normalSpace⟩

/-- `TBE-OP-10808`: topological group, anticompact, not completely normal. -/
theorem op10808 : Curated100Frontier10808 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.anticompactSpace,
    WitnessGroup.not_completelyNormalSpace⟩

/-- `TBE-OP-10813`: topological group, sequentially discrete, not countably paracompact. -/
theorem op10813 : Curated100Frontier10813 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.sequentiallyDiscreteSpace,
    WitnessGroup.not_countablyParacompactSpace⟩

/-- `TBE-OP-10914`: topological group, P-space, not completely normal. -/
theorem op10914 : Curated100Frontier10914 :=
  ⟨WitnessGroup, inferInstance, WitnessGroup.admitsGroup, WitnessGroup.pSpace,
    WitnessGroup.not_completelyNormalSpace⟩

end TopologyByExample.OpenProblems.Solutions.AgyProfilesPGroup

end
end _Consolidated_005
