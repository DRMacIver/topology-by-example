/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Topology.Instances.CantorSet
public import TopologyByExample.OpenProblems.ArhangelskiiTkachenkoGroups2
public import TopologyByExample.OpenProblems.Opit1GeneralContinuaAlgCp
public import TopologyByExample.OpenProblems.Opit2Ch01To17
public import TopologyByExample.OpenProblems.Opit2Ch57To70
public import TopologyByExample.OpenProblems.PearlTopologyProceedings1
public import TopologyByExample.OpenProblems.PearlTopologyProceedings2
public import TopologyByExample.OpenProblems.QagtPartQ2
public import TopologyByExample.OpenProblems.RecentProgress2
public import TopologyByExample.OpenProblems.RecentProgress3Part1
public import TopologyByExample.OpenProblems.RecentProgress3Part2
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys
public import TopologyByExample.OpenProblems.TkachukCpVol4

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
    simp [hri]
  have hcl : IsClosed (range i) := by
    have heq : range i = {g : G | i (r g) = g} := by
      ext g
      constructor
      · rintro ⟨x, rfl⟩
        simp [hri]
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
      simp [fa, fb, hak, hbk]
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
