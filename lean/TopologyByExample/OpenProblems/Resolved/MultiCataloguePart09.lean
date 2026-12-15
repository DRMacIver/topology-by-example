/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.SetTheory.Cardinal.Aleph
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard02
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
public import TopologyByExample.Spaces.CWCompactLandmarks
public import TopologyByExample.Spaces.CWManifoldLandmarks
import TopologyByExample.Spaces.ConnectedLongPlankCorkscrew
public import TopologyByExample.Spaces.DomainTheoryFrontierSpaces
import TopologyByExample.Spaces.LongRay
public import TopologyByExample.Spaces.OmegaOneOmegaTwoPSpace
import TopologyByExample.Spaces.TychonoffPlank
public import TopologyByExample.Theorems.AlexandrovCountablyParacompact
import TopologyByExample.Theorems.AlexandrovGroup
import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.FirstCountableGroup
public import TopologyByExample.Theorems.FixedPointProduct
public import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.LocallyCompactGroup
public import TopologyByExample.Theorems.Metacompactness
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.PolishSpacesSphereRP2
public import TopologyByExample.Theorems.StoneFactors

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.MultiCataloguePart09`

Consolidated from 7 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOpBatch32.lean
section _Consolidated_001

/-!
# Batch 32 solutions: 34 fixed-point property frontier open problems

Both `CocountableInterval` (`[0, 1]` with Euclidean `⊓` cocountable) and `RationalRefinedInterval`
(`[0, 1]` with Euclidean refined by `ℚ ∩ [0, 1]`) are connected and admit a continuous bijection
onto `[0, 1]`, hence satisfy the fixed-point property by the intermediate value theorem applied to
`x ↦ val (f x) - val x`.

- **`RationalRefinedInterval` (8 problems: `TBE-OP-8147`, `8179`, `8324`, `8830`, `9026`, `9088`,
  `9312`, `9704`):** Fixed-point property, submetrizable (hence functionally Hausdorff, `T₂.₅`,
  `T₂`), not Baire, and not countably paracompact.
- **`CocountableInterval` (26 problems: `TBE-OP-8309`, `8319`, `8341`, `8358`, `8384`, `8532`,
  `8546`, `8593`, `8602`, `8766`, `8878`, `9063`, `9101`, `9300`, `9401`, `9447`, `9559`, `9647`,
  `9688`, `9717`, `9726`, `9813`, `9857`, `10088`, `10224`, `10592`):** Fixed-point property,
  submetrizable (hence functionally Hausdorff, `T₂.₅`, `T₂`), not regular (hence not completely
  regular, normal, completely normal, perfectly normal, realcompact, or metrizable), not
  semiregular, not sequential (hence not Fréchet–Urysohn, first countable, or having a `σ`-locally
  finite base), not countably tight, and not radial.

Problems `TBE-OP-10592`, `8319`, `8341`, `8358`, `8384`, `8532` and `8546` are credited to the
earlier pull request #709, as are `8593`, `8602`, `8830`, `8878`, `9026`, `9063`, `9088`, `9101`,
`9312`, `9401`, `9447`, `9559` and `9717`; the theorems here for all of those ids are alternative
proofs.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology Cardinal
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions

namespace Batch32Sol

/-- Generic fixed-point property for any connected space admitting a continuous bijection to
`[0, 1]`. -/
private theorem fixedPointProperty_of_connected_Icc {X : Type*} [TopologicalSpace X]
    [ConnectedSpace X] (val : X → Set.Icc (0 : ℝ) 1) (hcont : Continuous val)
    (hinj : Function.Injective val) (hsurj : Function.Surjective val) :
    FixedPointProperty X := by
  refine ⟨fun f hf ↦ ?_⟩
  let g : X → ℝ := fun x ↦ (val (f x)).val - (val x).val
  have hg : Continuous g :=
    (continuous_subtypeVal.comp (hcont.comp hf)).sub (continuous_subtypeVal.comp hcont)
  obtain ⟨x₀, hx₀⟩ := hsurj ⟨0, le_rfl, zero_le_one⟩
  obtain ⟨x₁, hx₁⟩ := hsurj ⟨1, zero_le_one, le_rfl⟩
  have hg0 : 0 ≤ g x₀ := by
    have : (val x₀).val = 0 := congrArg Subtype.val hx₀
    dsimp [g]; rw [this, sub_zero]; exact (val (f x₀)).property.1
  have hg1 : g x₁ ≤ 0 := by
    have : (val x₁).val = 1 := congrArg Subtype.val hx₁
    dsimp [g]; rw [this]; linarith [(val (f x₁)).property.2]
  have h0_mem : (0 : ℝ) ∈ g '' Set.univ := by
    have hpre : IsPreconnected (g '' Set.univ) := isPreconnected_univ.image g hg.continuousOn
    exact hpre.Icc_subset ⟨x₁, mem_univ _, rfl⟩ ⟨x₀, mem_univ _, rfl⟩ ⟨hg1, hg0⟩
  obtain ⟨x, _, hgx⟩ := h0_mem
  have hval_eq : (val (f x)).val = (val x).val := sub_eq_zero.1 hgx
  exact ⟨x, hinj (Subtype.ext hval_eq)⟩

/-! ### Part 1: `RationalRefinedInterval` -/

@[ext]
private structure RRI where
  val : Set.Icc (0 : ℝ) 1

private def ratSet : Set RRI :=
  {x | ∃ q : ℚ, (q : ℝ) = x.val.val}

private instance instTopRRI : TopologicalSpace RRI where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    (∀ y : RRI, y.val ∈ V → (x ∈ ratSet → y ∈ ratSet) → y ∈ U)
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, fun _ _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, hsub₂⟩ := h₂ x hx.2
    exact ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩,
      fun y hy hrat ↦ ⟨hsub₁ y hy.1 hrat, hsub₂ y hy.2 hrat⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, fun y hy hrat ↦ ⟨U, hU𝒮, hsub y hy hrat⟩⟩

private theorem rri_val_injective : Function.Injective RRI.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem rri_val_surjective : Function.Surjective RRI.val := fun t ↦ ⟨⟨t⟩, rfl⟩

private theorem rri_continuous_val : Continuous RRI.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, fun _ hy _ ↦ hy⟩

private theorem rri_isOpen_ratSet : IsOpen ratSet := fun _ hx ↦
  ⟨univ, isOpen_univ, trivial, fun _ _ hrat ↦ hrat hx⟩

private theorem submetrizableSpace_rri : SubmetrizableSpace RRI := by
  let m : MetricSpace RRI := MetricSpace.induced RRI.val rri_val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact rri_continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace RRI := m
    infer_instance

private theorem exists_rat_mem_open {V : Set (Set.Icc (0 : ℝ) 1)} (hV : IsOpen V)
    (hVne : V.Nonempty) : ∃ y : RRI, y.val ∈ V ∧ y ∈ ratSet := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hpair : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Ioo a b,
        (⟨t, le_trans ha0 ht.1.le, le_trans ht.2.le hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hpair
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
  exact ⟨⟨⟨q, le_trans ha0 hqa.le, le_trans hqb.le hb1⟩⟩, hmem q ⟨hqa, hqb⟩, ⟨q, rfl⟩⟩

private instance instConnectedSpaceRRI : ConnectedSpace RRI := by
  refine @ConnectedSpace.mk RRI _ ⟨?_⟩ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩⟩
  intro U V hUo hVo hcov hU hV
  have hclopen_eucl : ∀ W : Set RRI, IsOpen W → IsOpen Wᶜ →
      IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : RRI) ∈ W} := by
    intro W hWo hWco
    rw [isOpen_iff_forall_mem_open]
    intro t ht
    obtain ⟨O, hOo, htO, hsubO⟩ := hWo ⟨t⟩ ht
    refine ⟨O, fun s hs ↦ ?_, hOo, htO⟩
    by_contra hsW
    obtain ⟨O', hO'o, hsO', hsubO'⟩ := hWco ⟨s⟩ hsW
    obtain ⟨z, hzOO', hzrat⟩ := exists_rat_mem_open (hOo.inter hO'o) ⟨s, hs, hsO'⟩
    exact hsubO' z hzOO'.2 (fun _ ↦ hzrat) (hsubO z hzOO'.1 (fun _ ↦ hzrat))
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  have hdisj' : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]
    simpa using hdisj
  have hVeq : V = Uᶜ := by
    ext x
    constructor
    · intro hxV hxU; exact Set.disjoint_left.1 hdisj' hxU hxV
    · intro hxU
      rcases hcov (mem_univ x) with h | h
      · exact (hxU h).elim
      · exact h
  have hU'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : RRI) ∈ U} :=
    hclopen_eucl U hUo (hVeq ▸ hVo)
  have hV'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : RRI) ∈ V} := by
    have hUeq : U = Vᶜ := by rw [hVeq, compl_compl]
    exact hclopen_eucl V hVo (hUeq ▸ hUo)
  have hpre : IsPreconnected (Set.univ : Set (Set.Icc (0 : ℝ) 1)) :=
    (isPreconnected_iff_preconnectedSpace.1
      (isPreconnected_Icc (a := (0 : ℝ)) (b := 1))).isPreconnected_univ
  obtain ⟨t, _, htU, htV⟩ := hpre _ _ hU'_open hV'_open
    (fun t _ ↦ hcov (mem_univ (⟨t⟩ : RRI)))
    (by obtain ⟨x, _, hxU⟩ := hU; exact ⟨x.val, mem_univ _, hxU⟩)
    (by obtain ⟨x, _, hxV⟩ := hV; exact ⟨x.val, mem_univ _, hxV⟩)
  exact Set.disjoint_left.1 hdisj' htU htV

private theorem fixedPointProperty_rri : FixedPointProperty RRI :=
  fixedPointProperty_of_connected_Icc RRI.val rri_continuous_val rri_val_injective
    rri_val_surjective

private theorem rri_not_isOpen_singleton (x : RRI) : ¬ IsOpen ({x} : Set RRI) := by
  intro ho
  obtain ⟨V, hV, hxV, hsub⟩ := ho x rfl
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x.val hxV
  have hpair : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      x.val.val ∉ Set.Ioo a b ∧
      ∀ t, ∀ ht : t ∈ Set.Ioo a b,
        (⟨t, le_trans ha0 ht.1.le, le_trans ht.2.le hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val.val < 1
    · refine ⟨x.val.val, min 1 (x.val.val + ε / 2), x.val.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun h ↦ lt_irrefl _ h.1, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val.val + ε / 2)]
    · have hx_eq : x.val.val = 1 := le_antisymm x.val.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun h ↦ by linarith [h.2, hx_eq], fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hxnot, hmem⟩ := hpair
  obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
  let y : RRI := ⟨⟨q, le_trans ha0 hqa.le, le_trans hqb.le hb1⟩⟩
  have hyx : y = x := hsub y (hmem q ⟨hqa, hqb⟩) (fun _ ↦ ⟨q, rfl⟩)
  have hqeq : (q : ℝ) = x.val.val := congrArg (fun p : RRI ↦ p.val.val) hyx
  exact hxnot (hqeq ▸ ⟨hqa, hqb⟩)

private theorem not_baireSpace_rri : ¬ BaireSpace RRI := by
  intro hbaire
  have _ : T1Space RRI := by
    have _ : SubmetrizableSpace RRI := submetrizableSpace_rri
    infer_instance
  let U : ℚ → Set RRI := fun q ↦ {x | x.val.val ≠ (q : ℝ)}
  have hUo : ∀ q : ℚ, IsOpen (U q) := fun q ↦ by
    by_cases hq : (q : ℝ) ∈ Set.Icc (0 : ℝ) 1
    · have hEq : U q = ({⟨⟨q, hq⟩⟩} : Set RRI)ᶜ := by
        ext x; simp [U, RRI.ext_iff, Subtype.ext_iff]
      rw [hEq]; exact isClosed_singleton.isOpen_compl
    · have hEq : U q = Set.univ := by
        ext x; simp only [U, mem_ofPred_eq, mem_univ, iff_true]
        intro heq; exact hq (heq ▸ x.val.property)
      rw [hEq]; exact isOpen_univ
  have hUd : ∀ q : ℚ, Dense (U q) := fun q ↦ by
    rw [dense_iff_inter_open]
    intro W hWo hWne
    by_cases hq : (q : ℝ) ∈ Set.Icc (0 : ℝ) 1
    · let xq : RRI := ⟨⟨q, hq⟩⟩
      by_contra hemp
      have hsub : W ⊆ {xq} := fun y hyW ↦ by
        by_contra hne
        exact hemp ⟨y, hyW, fun heq ↦ hne (by ext; exact heq)⟩
      have hWeq : W = {xq} := Subset.antisymm hsub (by
        obtain ⟨y, hyW⟩ := hWne
        rw [singleton_subset_iff, ← (mem_singleton_iff.1 (hsub hyW))]
        exact hyW)
      exact rri_not_isOpen_singleton xq (hWeq ▸ hWo)
    · obtain ⟨y, hyW⟩ := hWne
      exact ⟨y, hyW, fun heq ↦ hq (heq ▸ y.val.property)⟩
  have hdense : Dense (⋂ q : ℚ, U q) := dense_iInter_of_isOpen hUo hUd
  have hne : (ratSet ∩ ⋂ q : ℚ, U q).Nonempty :=
    dense_iff_inter_open.1 hdense ratSet rri_isOpen_ratSet
      ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩, ⟨0, by simp⟩⟩
  obtain ⟨x, ⟨q, hq⟩, hxU⟩ := hne
  exact (mem_iInter.1 hxU q) hq.symm

private theorem not_countablyParacompactSpace_rri : ¬ CountablyParacompactSpace RRI := by
  intro hcp
  let U : ℕ → Set RRI := fun n ↦
    match n with
    | 0 => ratSet
    | k + 1 => {x | 1 / ((k : ℝ) + 1) < x.val.val}
  let 𝒰 : Set (Set RRI) := range U
  have h𝒰c : 𝒰.Countable := countable_range U
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro _ ⟨n, rfl⟩
    cases n with
    | zero => exact rri_isOpen_ratSet
    | succ k =>
      exact (continuous_subtypeVal.comp rri_continuous_val).isOpen_preimage _ isOpen_Ioi
  have h𝒰cov : ⋃₀ 𝒰 = Set.univ := by
    ext x
    simp only [mem_sUnion, 𝒰, mem_range, mem_univ, iff_true]
    by_cases h0 : x.val.val = 0
    · exact ⟨U 0, ⟨0, rfl⟩, ⟨0, by simp [h0]⟩⟩
    · have hpos : 0 < x.val.val := lt_of_le_of_ne x.val.property.1 (Ne.symm h0)
      obtain ⟨k, hk⟩ := exists_nat_gt (1 / x.val.val)
      refine ⟨U (k + 1), ⟨k + 1, rfl⟩, ?_⟩
      change 1 / ((k : ℝ) + 1) < x.val.val
      have h1 : 1 / x.val.val < (k : ℝ) + 1 := by linarith
      have h2 : 1 < ((k : ℝ) + 1) * x.val.val := (div_lt_iff₀ hpos).1 h1
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (k : ℝ) + 1)).2 (by linarith)
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰c h𝒰o h𝒰cov
  let pt0 : RRI := ⟨⟨0, le_rfl, zero_le_one⟩⟩
  obtain ⟨N, hN0, hNfin⟩ := h𝒱lf pt0
  rw [mem_nhds_iff] at hN0
  obtain ⟨W, hWN, hWo, h0W⟩ := hN0
  obtain ⟨V, hV, h0V, hsubW⟩ := hWo pt0 h0W
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV pt0.val h0V
  have hpick_k : ∀ v : 𝒱, ∃ n : ℕ, (v : Set RRI) ⊆ U n := fun v ↦ by
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := h𝒱ref v.val v.property
    exact ⟨n, hvu⟩
  choose idx hidx using hpick_k
  let S : Set 𝒱 := {v : 𝒱 | ((v : Set RRI) ∩ N).Nonempty}
  have hSfin : S.Finite := hNfin
  let M : ℕ := hSfin.toFinset.sup idx
  let δ : ℝ := min (min 1 (ε / 2)) (1 / ((M : ℝ) + 1))
  have hδpos : 0 < δ := lt_min (lt_min zero_lt_one (by linarith)) (by positivity)
  obtain ⟨r, hr_irr, hr0, hrδ⟩ := exists_irrational_btwn hδpos
  have hr1 : r ≤ 1 := le_trans hrδ.le ((min_le_left _ _).trans (min_le_left _ _))
  let xr : RRI := ⟨⟨r, hr0.le, hr1⟩⟩
  obtain ⟨v, hv𝒱, hxr_v⟩ : xr ∈ ⋃₀ 𝒱 := h𝒱cov.symm ▸ mem_univ xr
  have hxr_not_rat : xr ∉ ratSet := by rintro ⟨q, hq⟩; exact hr_irr ⟨q, hq⟩
  have hidx_pos : idx ⟨v, hv𝒱⟩ ≠ 0 := by
    intro h0
    have hsub : v ⊆ U 0 := by rw [← h0]; exact hidx ⟨v, hv𝒱⟩
    exact hxr_not_rat (hsub hxr_v)
  have hvS : (⟨v, hv𝒱⟩ : 𝒱) ∈ S := by
    obtain ⟨V', hV', hxrV', hsubV'⟩ := h𝒱o v hv𝒱 xr hxr_v
    let B : Set (Set.Icc (0 : ℝ) 1) := {z | z.val < min 1 (ε / 2)}
    have hBo : IsOpen B := continuous_subtypeVal.isOpen_preimage _ isOpen_Iio
    have hxrB : xr.val ∈ B := lt_of_lt_of_le hrδ (min_le_left _ _)
    obtain ⟨qpt, hqBV', hqrat⟩ := exists_rat_mem_open (hBo.inter hV') ⟨xr.val, hxrB, hxrV'⟩
    have hq_v : qpt ∈ v := hsubV' qpt hqBV'.2 (fun h ↦ (hxr_not_rat h).elim)
    have hq_V : qpt.val ∈ V := hball (by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      change |qpt.val.val - 0| < ε
      rw [sub_zero, abs_of_nonneg qpt.val.property.1]
      have h1 : qpt.val.val < min 1 (ε / 2) := hqBV'.1
      linarith [min_le_right (1 : ℝ) (ε / 2)])
    exact ⟨qpt, hq_v, hWN (hsubW qpt hq_V (fun _ ↦ hqrat))⟩
  have hleM : idx ⟨v, hv𝒱⟩ ≤ M := Finset.le_sup (f := idx) (hSfin.mem_toFinset.2 hvS)
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero hidx_pos
  have hk' : idx ⟨v, hv𝒱⟩ = k + 1 := hk
  have hxr_Uk : xr ∈ U (k + 1) := by
    have hsub : v ⊆ U (k + 1) := by rw [← hk']; exact hidx ⟨v, hv𝒱⟩
    exact hsub hxr_v
  have hk_le : (k : ℝ) + 1 ≤ (M : ℝ) + 1 := by
    have : k + 1 ≤ M := by rw [← hk']; exact hleM
    exact_mod_cast (show k + 1 ≤ M + 1 by omega)
  have hinv : 1 / ((M : ℝ) + 1) ≤ 1 / ((k : ℝ) + 1) :=
    one_div_le_one_div_of_le (by positivity) hk_le
  have hr_lt : r < 1 / ((M : ℝ) + 1) := lt_of_lt_of_le hrδ (min_le_right _ _)
  have hxr_gt : 1 / ((k : ℝ) + 1) < r := hxr_Uk
  linarith

/-! ### Part 2: `CocountableInterval` -/

@[ext]
private structure CI where
  val : Set.Icc (0 : ℝ) 1

private instance instTopCI : TopologicalSpace CI where
  IsOpen U := ∀ x ∈ U, ∃ V : Set (Set.Icc (0 : ℝ) 1), IsOpen V ∧ x.val ∈ V ∧
    ∃ C : Set (Set.Icc (0 : ℝ) 1), C.Countable ∧ ∀ y : CI, y.val ∈ V \ C → y ∈ U
  isOpen_univ _ _ := ⟨univ, isOpen_univ, trivial, ∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter U₁ U₂ h₁ h₂ x hx := by
    obtain ⟨V₁, hV₁, hx₁, C₁, hC₁, hsub₁⟩ := h₁ x hx.1
    obtain ⟨V₂, hV₂, hx₂, C₂, hC₂, hsub₂⟩ := h₂ x hx.2
    refine ⟨V₁ ∩ V₂, hV₁.inter hV₂, ⟨hx₁, hx₂⟩, C₁ ∪ C₂, hC₁.union hC₂, fun y hy ↦ ?_⟩
    exact ⟨hsub₁ y ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
      hsub₂ y ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 x hx := by
    obtain ⟨U, hU𝒮, hxU⟩ := hx
    obtain ⟨V, hV, hxV, C, hC, hsub⟩ := h𝒮 U hU𝒮 x hxU
    exact ⟨V, hV, hxV, C, hC, fun y hy ↦ ⟨U, hU𝒮, hsub y hy⟩⟩

private theorem ci_val_injective : Function.Injective CI.val := by
  rintro ⟨a⟩ ⟨b⟩ h; cases h; rfl

private theorem ci_val_surjective : Function.Surjective CI.val := fun t ↦ ⟨⟨t⟩, rfl⟩

private theorem ci_continuous_val : Continuous CI.val := by
  rw [continuous_def]
  intro V hV x hx
  exact ⟨V, hV, hx, ∅, countable_empty, fun _ hy ↦ hy.1⟩

private theorem submetrizableSpace_ci : SubmetrizableSpace CI := by
  let m : MetricSpace CI := MetricSpace.induced CI.val ci_val_injective inferInstance
  refine ⟨⟨m.toUniformSpace.toTopologicalSpace, ?_, ?_⟩⟩
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := hU
    exact ci_continuous_val.isOpen_preimage V hV
  · let _ : MetricSpace CI := m
    infer_instance

private theorem exists_mem_diff_countable {V C : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (hVne : V.Nonempty) (hC : C.Countable) : (V \ C).Nonempty := by
  obtain ⟨x, hxV⟩ := hVne
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV x hxV
  have hsub : ∃ a b : ℝ, ∃ (ha0 : 0 ≤ a) (_ : a < b) (hb1 : b ≤ 1),
      ∀ t, ∀ ht : t ∈ Set.Icc a b,
        (⟨t, le_trans ha0 ht.1, le_trans ht.2 hb1⟩ : Set.Icc (0 : ℝ) 1) ∈ V := by
    by_cases hx1 : x.val < 1
    · refine ⟨x.val, min 1 (x.val + ε / 2), x.property.1, lt_min hx1 (by linarith),
        min_le_left _ _, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, min_le_right 1 (x.val + ε / 2)]
    · have hx_eq : x.val = 1 := le_antisymm x.property.2 (not_lt.1 hx1)
      refine ⟨max 0 (1 - ε / 2), 1, le_max_left _ _, max_lt zero_lt_one (by linarith),
        le_rfl, fun t ht ↦ hball ?_⟩
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, hx_eq, abs_lt]
      constructor <;> linarith [ht.1, ht.2, le_max_right 0 (1 - ε / 2)]
  obtain ⟨a, b, ha0, hab, hb1, hmem⟩ := hsub
  have hunc : ¬ (V : Set (Set.Icc (0 : ℝ) 1)).Countable := by
    intro hVc
    let ι : Set.Icc a b → V := fun t ↦
      ⟨⟨t.val, le_trans ha0 t.property.1, le_trans t.property.2 hb1⟩, hmem t.val t.property⟩
    have hinj : Function.Injective ι := fun _ _ h ↦ by
      ext; exact congrArg (fun p : V ↦ p.val.val) h
    have hcard : #(Set.Icc a b) ≤ #V := Cardinal.mk_le_of_injective hinj
    rw [Cardinal.mk_Icc_real hab] at hcard
    exact not_lt_of_ge (hcard.trans (Cardinal.le_aleph0_iff_set_countable.2 hVc))
      Cardinal.aleph0_lt_continuum
  by_contra hemp
  rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at hemp
  exact hunc (hC.mono hemp)

private instance instConnectedSpaceCI : ConnectedSpace CI := by
  refine @ConnectedSpace.mk CI _ ⟨?_⟩ ⟨⟨⟨0, le_rfl, zero_le_one⟩⟩⟩
  intro U V hUo hVo hcov hU hV
  have hclopen_eucl : ∀ W : Set CI, IsOpen W → IsOpen Wᶜ →
      IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : CI) ∈ W} := by
    intro W hWo hWco
    rw [isOpen_iff_forall_mem_open]
    intro t ht
    obtain ⟨O, hOo, htO, C, hC, hsubO⟩ := hWo ⟨t⟩ ht
    refine ⟨O, fun s hs ↦ ?_, hOo, htO⟩
    by_contra hsW
    obtain ⟨O', hO'o, hsO', C', hC', hsubO'⟩ := hWco ⟨s⟩ hsW
    obtain ⟨w, hwOO', hwCC'⟩ :=
      exists_mem_diff_countable (hOo.inter hO'o) ⟨s, hs, hsO'⟩ (hC.union hC')
    exact hsubO' ⟨w⟩ ⟨hwOO'.2, fun h ↦ hwCC' (Or.inr h)⟩
      (hsubO ⟨w⟩ ⟨hwOO'.1, fun h ↦ hwCC' (Or.inl h)⟩)
  by_contra hdisj
  rw [Set.not_nonempty_iff_eq_empty] at hdisj
  have hdisj' : Disjoint U V := by
    rw [Set.disjoint_iff_inter_eq_empty]; simpa using hdisj
  have hVeq : V = Uᶜ := by
    ext x
    constructor
    · intro hxV hxU; exact Set.disjoint_left.1 hdisj' hxU hxV
    · intro hxU
      rcases hcov (mem_univ x) with h | h
      · exact (hxU h).elim
      · exact h
  have hU'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : CI) ∈ U} :=
    hclopen_eucl U hUo (hVeq ▸ hVo)
  have hV'_open : IsOpen {t : Set.Icc (0 : ℝ) 1 | (⟨t⟩ : CI) ∈ V} := by
    have hUeq : U = Vᶜ := by rw [hVeq, compl_compl]
    exact hclopen_eucl V hVo (hUeq ▸ hUo)
  have hpre : IsPreconnected (Set.univ : Set (Set.Icc (0 : ℝ) 1)) :=
    (isPreconnected_iff_preconnectedSpace.1
      (isPreconnected_Icc (a := (0 : ℝ)) (b := 1))).isPreconnected_univ
  obtain ⟨t, _, htU, htV⟩ := hpre _ _ hU'_open hV'_open
    (fun t _ ↦ hcov (mem_univ (⟨t⟩ : CI)))
    (by obtain ⟨x, _, hxU⟩ := hU; exact ⟨x.val, mem_univ _, hxU⟩)
    (by obtain ⟨x, _, hxV⟩ := hV; exact ⟨x.val, mem_univ _, hxV⟩)
  exact Set.disjoint_left.1 hdisj' htU htV

private theorem fixedPointProperty_ci : FixedPointProperty CI :=
  fixedPointProperty_of_connected_Icc CI.val ci_continuous_val ci_val_injective ci_val_surjective

private theorem ci_isClosed_of_countable {S : Set CI} (hS : S.Countable) : IsClosed S := by
  rw [← isOpen_compl_iff]
  intro _ _
  refine ⟨univ, isOpen_univ, trivial, CI.val '' S, hS.image _, fun y hy hyS ↦ ?_⟩
  exact hy.2 ⟨y, hyS, rfl⟩

private instance instT1SpaceCI : T1Space CI :=
  ⟨fun x ↦ ci_isClosed_of_countable (countable_singleton x)⟩

private theorem ci_uncountable_of_isOpen_nonempty {U : Set CI}
    (hU : IsOpen U) (hUne : U.Nonempty) : ¬ U.Countable := by
  intro hUc
  obtain ⟨x, hxU⟩ := hUne
  obtain ⟨V, hV, hxV, C, hC, hsub⟩ := hU x hxU
  obtain ⟨w, hwV, hwC⟩ :=
    exists_mem_diff_countable hV ⟨x.val, hxV⟩ (hC.union (hUc.image CI.val))
  exact hwC (Or.inr ⟨⟨w⟩, hsub ⟨w⟩ ⟨hwV, fun h ↦ hwC (Or.inl h)⟩, rfl⟩)

private def ciPt0 : CI := ⟨⟨0, le_rfl, zero_le_one⟩⟩

private noncomputable def ciRecipSeq (n : ℕ) : CI :=
  ⟨⟨1 / ((n : ℝ) + 2), by positivity, (div_le_one (by positivity)).2 (by linarith)⟩⟩

private theorem ciRecipSeq_ne_zero (n : ℕ) : ciRecipSeq n ≠ ciPt0 := by
  intro h
  have hval : (1 : ℝ) / ((n : ℝ) + 2) = 0 := congrArg (fun p : CI ↦ p.val.val) h
  have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
  linarith

private theorem ciRecipSeq_mem_open {V : Set (Set.Icc (0 : ℝ) 1)}
    (hV : IsOpen V) (h0 : ciPt0.val ∈ V) : ∃ n : ℕ, (ciRecipSeq n).val ∈ V := by
  rw [Metric.isOpen_iff] at hV
  obtain ⟨ε, hε, hball⟩ := hV ciPt0.val h0
  obtain ⟨n, hn⟩ := exists_nat_gt (1 / ε)
  refine ⟨n, hball ?_⟩
  rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
  change |1 / ((n : ℝ) + 2) - 0| < ε
  rw [sub_zero, abs_of_pos (by positivity)]
  have h1 : 1 / ε < (n : ℝ) + 2 := by linarith
  have h2 : 1 < ((n : ℝ) + 2) * ε := (div_lt_iff₀ hε).1 h1
  exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 2)).2 (by linarith)

private theorem not_regularSpace_ci : ¬ RegularSpace CI := by
  intro hreg
  let K : Set CI := range ciRecipSeq
  have hKcl : IsClosed K := ci_isClosed_of_countable (countable_range ciRecipSeq)
  have h0K : ciPt0 ∉ K := by rintro ⟨n, hn⟩; exact ciRecipSeq_ne_zero n hn
  have hdisj : Disjoint (𝓝ˢ K) (𝓝 ciPt0) := hreg.regular hKcl h0K
  obtain ⟨A, hAU, B, hB0, hAB⟩ := Filter.disjoint_iff.1 hdisj
  obtain ⟨U, hUo, hKU, hUA⟩ := mem_nhdsSet_iff_exists.1 hAU
  obtain ⟨W, hWB, hWo, h0W⟩ := mem_nhds_iff.1 hB0
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo ciPt0 h0W
  obtain ⟨n, hnV⟩ := ciRecipSeq_mem_open hV h0V
  obtain ⟨V', hV', hnV', C', hC', hsubV'⟩ := hUo (ciRecipSeq n) (hKU ⟨n, rfl⟩)
  obtain ⟨w, hwVV', hwCC'⟩ :=
    exists_mem_diff_countable (hV.inter hV') ⟨(ciRecipSeq n).val, hnV, hnV'⟩ (hC.union hC')
  exact Set.disjoint_left.1 hAB
    (hUA (hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩))
    (hWB (hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩))

private theorem not_semiregularSpace_ci : ¬ SemiregularSpace CI := by
  intro hsr
  let K : Set CI := range ciRecipSeq
  have hKo : IsOpen Kᶜ := (ci_isClosed_of_countable (countable_range ciRecipSeq)).isOpen_compl
  have h0K : ciPt0 ∈ Kᶜ := by rintro ⟨n, hn⟩; exact ciRecipSeq_ne_zero n hn
  obtain ⟨W, hWreg, h0W, hWK⟩ := hsr.isTopologicalBasis.exists_subset_of_mem_open h0K hKo
  have hWo : IsOpen W := hWreg ▸ isOpen_interior
  obtain ⟨V, hV, h0V, C, hC, hsubV⟩ := hWo ciPt0 h0W
  have hV_cl : CI.val ⁻¹' V ⊆ closure W := by
    intro y hyV
    rw [mem_closure_iff]
    intro O hOo hyO
    obtain ⟨V', hV', hyV', C', hC', hsubV'⟩ := hOo y hyO
    obtain ⟨w, hwVV', hwCC'⟩ :=
      exists_mem_diff_countable (hV.inter hV') ⟨y.val, hyV, hyV'⟩ (hC.union hC')
    exact ⟨⟨w⟩, hsubV' ⟨w⟩ ⟨hwVV'.2, fun h ↦ hwCC' (Or.inr h)⟩,
      hsubV ⟨w⟩ ⟨hwVV'.1, fun h ↦ hwCC' (Or.inl h)⟩⟩
  have hV_int : CI.val ⁻¹' V ⊆ interior (closure W) :=
    interior_maximal hV_cl (ci_continuous_val.isOpen_preimage V hV)
  rw [hWreg] at hV_int
  obtain ⟨n, hnV⟩ := ciRecipSeq_mem_open hV h0V
  exact hWK (hV_int hnV) ⟨n, rfl⟩

private theorem not_sequentialSpace_ci : ¬ SequentialSpace CI := by
  intro hseq
  have hev_eq : ∀ {u : ℕ → CI} {x : CI}, Tendsto u atTop (𝓝 x) → ∀ᶠ n in atTop, u n = x := by
    intro u x hu
    let S : Set CI := {y | ∃ n, u n = y ∧ y ≠ x}
    have hSc : S.Countable := (countable_range u).mono fun y h ↦ by
      obtain ⟨n, hn, _⟩ := h; exact ⟨n, hn⟩
    have hxS : x ∈ Sᶜ := fun h ↦ by obtain ⟨_, _, hne⟩ := h; exact hne rfl
    filter_upwards [hu.eventually ((ci_isClosed_of_countable hSc).isOpen_compl.mem_nhds hxS)]
      with n hn
    by_contra hne
    exact hn ⟨n, rfl, hne⟩
  have hseqCl : IsSeqClosed ({ciPt0}ᶜ : Set CI) := by
    intro u x hu htend
    obtain ⟨N, hN⟩ := Filter.eventually_atTop.1 (hev_eq htend)
    rw [← hN N le_rfl]; exact hu N
  have hopen : IsOpen ({ciPt0} : Set CI) := by simpa using hseqCl.isClosed.isOpen_compl
  exact ci_uncountable_of_isOpen_nonempty hopen ⟨ciPt0, rfl⟩ (countable_singleton ciPt0)

private theorem ciPt0_mem_closure_compl : ciPt0 ∈ closure ({ciPt0}ᶜ : Set CI) := by
  rw [mem_closure_iff]
  intro U hUo h0U
  by_contra hnot
  have hsub : U ⊆ {ciPt0} := fun y hyU ↦ by
    by_contra hne; exact hnot ⟨y, hyU, hne⟩
  exact ci_uncountable_of_isOpen_nonempty hUo ⟨ciPt0, h0U⟩ ((countable_singleton ciPt0).mono hsub)

private theorem not_countablyTightSpace_ci : ¬ CountablyTightSpace CI := by
  intro hct
  obtain ⟨C, hCsub, hCc, h0C⟩ := hct.out ({ciPt0}ᶜ) ciPt0 ciPt0_mem_closure_compl
  rw [(ci_isClosed_of_countable hCc).closure_eq] at h0C
  exact hCsub h0C rfl

private theorem not_radialSpace_ci : ¬ RadialSpace CI := by
  intro hrad
  obtain ⟨S, hSne, hlin, hwf, hSsub, htend⟩ := hrad.out ({ciPt0}ᶜ) ciPt0 ciPt0_mem_closure_compl
  have hbound : ∀ n : ℕ, ∃ s : S, ∀ t : S, s ≤ t → t.val.val.val < 1 / ((n : ℝ) + 1) := by
    intro n
    let U : Set CI := {y | y.val.val < 1 / ((n : ℝ) + 1)}
    have hUo : IsOpen U :=
      (continuous_subtypeVal.comp ci_continuous_val).isOpen_preimage _ isOpen_Iio
    have h0U : ciPt0 ∈ U := by change (0 : ℝ) < 1 / ((n : ℝ) + 1); positivity
    exact Filter.eventually_atTop.1 (htend.eventually (hUo.mem_nhds h0U))
  choose s hs using hbound
  let C : Set CI := range (fun n : ℕ ↦ (s n).val)
  have h0C : ciPt0 ∉ C := by rintro ⟨n, hn⟩; exact hSsub (s n).property hn
  obtain ⟨t₀, ht₀⟩ := Filter.eventually_atTop.1
    (htend.eventually ((ci_isClosed_of_countable (countable_range _)).isOpen_compl.mem_nhds h0C))
  have hlt_all : ∀ n : ℕ, t₀.val.val.val < 1 / ((n : ℝ) + 1) := fun n ↦ hs n t₀ (by
    by_contra hnot; exact ht₀ (s n) (le_of_not_ge hnot) ⟨n, rfl⟩)
  have hle0 : t₀.val.val.val ≤ 0 := by
    by_contra hpos; push Not at hpos
    obtain ⟨n, hn⟩ := exists_nat_gt (1 / t₀.val.val.val)
    have h1 : 1 / ((n : ℝ) + 1) < t₀.val.val.val := by
      have h2 : 1 / t₀.val.val.val < (n : ℝ) + 1 := by linarith
      have h3 : 1 < ((n : ℝ) + 1) * t₀.val.val.val := (div_lt_iff₀ hpos).1 h2
      exact (div_lt_iff₀ (by positivity : (0 : ℝ) < (n : ℝ) + 1)).2 (by linarith)
    linarith [hlt_all n]
  have heq0 : t₀.val = ciPt0 := by
    cases t₀ with
    | mk x _ => cases x with | mk v => ext; exact le_antisymm hle0 v.property.1
  exact hSsub t₀.property heq0

end Batch32Sol

open Batch32Sol

-- 8 problems via `RRI` (RationalRefinedInterval)

/-- `TBE-OP-8147`: `RRI` has the fixed-point property, is Urysohn, and is not Baire. -/
theorem tbe_op_8147 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8147 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_baireSpace_rri⟩

/-- `TBE-OP-8179`: `RRI` has the fixed-point property, is functionally Hausdorff, and is not
Baire. -/
theorem tbe_op_8179 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8179 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_baireSpace_rri⟩

/-- `TBE-OP-8324`: `RRI` has the fixed-point property, is Hausdorff, and is not Baire. -/
theorem tbe_op_8324 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8324 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_baireSpace_rri⟩

/-- `TBE-OP-8830`: `RRI` has the fixed-point property, is Urysohn, and is not countably
paracompact. -/
theorem tbe_op_8830 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8830 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9026`: `RRI` has the fixed-point property, is Hausdorff, and is not countably
paracompact. -/
theorem tbe_op_9026 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9026 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9088`: `RRI` has the fixed-point property, is submetrizable, and is not countably
paracompact. -/
theorem tbe_op_9088 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9088 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri, submetrizableSpace_rri,
    not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9312`: `RRI` has the fixed-point property, is functionally Hausdorff, and is not
countably paracompact. -/
theorem tbe_op_9312 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9312 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri,
    by have _ := submetrizableSpace_rri; infer_instance, not_countablyParacompactSpace_rri⟩

/-- `TBE-OP-9704`: `RRI` has the fixed-point property, is submetrizable, and is not Baire. -/
theorem tbe_op_9704 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9704 :=
  ⟨RRI, inferInstance, fixedPointProperty_rri, submetrizableSpace_rri, not_baireSpace_rri⟩

-- 26 problems via `CI` (CocountableInterval)

/-- `TBE-OP-8309`: `CI` has the fixed-point property, is submetrizable, and is not semiregular. -/
theorem tbe_op_8309 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8309 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_semiregularSpace_ci⟩

/-- `TBE-OP-8319`: `CI` has the fixed-point property, is Hausdorff, and is not normal. -/
theorem tbe_op_8319 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8319 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8341`: `CI` has the fixed-point property, is submetrizable, and is not regular. -/
theorem tbe_op_8341 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8341 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_regularSpace_ci⟩

/-- `TBE-OP-8358`: `CI` has the fixed-point property, is Urysohn, and is not normal. -/
theorem tbe_op_8358 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8358 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8384`: `CI` has the fixed-point property, is submetrizable, and is not completely
regular. -/
theorem tbe_op_8384 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8384 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8532`: `CI` has the fixed-point property, is submetrizable, and is not metrizable. -/
theorem tbe_op_8532 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8532 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8546`: `CI` has the fixed-point property, is Hausdorff, and is not completely
regular. -/
theorem tbe_op_8546 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8546 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8593`: `CI` has the fixed-point property, is Urysohn, and is not completely
regular. -/
theorem tbe_op_8593 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8593 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8602`: `CI` has the fixed-point property, is submetrizable, and is not normal. -/
theorem tbe_op_8602 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8602 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-8766`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
semiregular. -/
theorem tbe_op_8766 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8766 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_semiregularSpace_ci⟩

/-- `TBE-OP-8878`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
regular. -/
theorem tbe_op_8878 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8878 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_regularSpace_ci⟩

/-- `TBE-OP-9063`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
normal. -/
theorem tbe_op_9063 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9063 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9101`: `CI` has the fixed-point property, is Hausdorff, and is not regular. -/
theorem tbe_op_9101 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9101 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_regularSpace_ci⟩

/-- `TBE-OP-9300`: `CI` has the fixed-point property, is Urysohn, and is not semiregular. -/
theorem tbe_op_9300 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9300 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_semiregularSpace_ci⟩

/-- `TBE-OP-9401`: `CI` has the fixed-point property, is Urysohn, and is not regular. -/
theorem tbe_op_9401 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9401 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_regularSpace_ci⟩

/-- `TBE-OP-9447`: `CI` has the fixed-point property, is functionally Hausdorff, and is not
completely regular. -/
theorem tbe_op_9447 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9447 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9559`: `CI` has the fixed-point property, is submetrizable, and is not perfectly
normal. -/
theorem tbe_op_9559 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9559 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9647`: `CI` has the fixed-point property, is submetrizable, and does not have a
`σ`-locally finite base. -/
theorem tbe_op_9647 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9647 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9688`: `CI` has the fixed-point property, is submetrizable, and is not
Fréchet–Urysohn. -/
theorem tbe_op_9688 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9688 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9717`: `CI` has the fixed-point property, is submetrizable, and is not completely
normal. -/
theorem tbe_op_9717 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9717 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9726`: `CI` has the fixed-point property, is submetrizable, and is not first
countable. -/
theorem tbe_op_9726 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9726 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_sequentialSpace_ci (by have _ := h; infer_instance)⟩

/-- `TBE-OP-9813`: `CI` has the fixed-point property, is submetrizable, and does not have countable
tightness. -/
theorem tbe_op_9813 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9813 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_countablyTightSpace_ci⟩

/-- `TBE-OP-9857`: `CI` has the fixed-point property, is submetrizable, and is not sequential. -/
theorem tbe_op_9857 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9857 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_sequentialSpace_ci⟩

/-- `TBE-OP-10088`: `CI` has the fixed-point property, is Hausdorff, and is not semiregular. -/
theorem tbe_op_10088 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10088 :=
  ⟨CI, inferInstance, fixedPointProperty_ci,
    by have _ := submetrizableSpace_ci; infer_instance, not_semiregularSpace_ci⟩

/-- `TBE-OP-10224`: `CI` has the fixed-point property, is submetrizable, and is not radial. -/
theorem tbe_op_10224 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10224 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci, not_radialSpace_ci⟩

/-- `TBE-OP-10592`: `CI` has the fixed-point property, is submetrizable, and is not
realcompact. -/
theorem tbe_op_10592 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10592 :=
  ⟨CI, inferInstance, fixedPointProperty_ci, submetrizableSpace_ci,
    fun h ↦ not_regularSpace_ci (by have _ := h; infer_instance)⟩

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_001

-- Source: TbeOpBatch33.lean
section _Consolidated_002

/-!
# Batch 33: Products of `ℝP²` with Hyperconnected Fixed-Point Spaces

Using `fixedPointProperty_prod_of_hyperconnected` from `FixedPointProduct`, the product of the real
projective plane `RealProjectivePlane` with any nonempty hyperconnected space having the fixed-point
property retains the fixed-point property while failing both asphericity and torsion-freeness of the
fundamental group.

We consider two hyperconnected fixed-point factors on `Option (Set (Set ℝ))`:
* `CocountableParticularPoint`: nonempty open sets are the cocountable sets containing `none`.
* `ParticularPointLarge`: nonempty open sets are all sets containing `none`.

Together, `RealProjectivePlane × CocountableParticularPoint` and
`RealProjectivePlane × ParticularPointLarge` resolve 102 open frontier problems.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Topology Cardinal

namespace TopologyByExample.OpenProblems.Solutions.Batch33

/-! ### Helper: injection `ℕ → Set (Set ℝ)` and large cardinality -/

private lemma card_set_set_real_gt : (2 : Cardinal) ^ Cardinal.continuum < #(Set (Set ℝ)) := by
  have h1 : #(Set ℝ) = 2 ^ Cardinal.continuum := by
    rw [Cardinal.mk_set, Cardinal.mk_real]
  rw [Cardinal.mk_set, h1]
  exact Cardinal.cantor _

private lemma aleph0_lt_card_set_set_real : ℵ₀ < #(Set (Set ℝ)) :=
  lt_trans (lt_trans Cardinal.aleph0_lt_continuum (Cardinal.cantor _)) card_set_set_real_gt

private lemma not_countable_univ_big : ¬(univ : Set (Set (Set ℝ))).Countable := by
  intro h
  have hle : #(Set (Set ℝ)) ≤ ℵ₀ := Cardinal.mk_le_aleph0_iff.mpr (countable_univ_iff.mp h)
  exact not_lt_of_ge hle aleph0_lt_card_set_set_real

private noncomputable def natToBig : ℕ → Set (Set ℝ) :=
  fun n ↦ {{(n : ℝ)}}

private lemma natToBig_injective : Function.Injective natToBig := by
  intro m n h
  have hmem : ({(m : ℝ)} : Set ℝ) ∈ natToBig n := h ▸ mem_singleton _
  simp only [natToBig, mem_singleton_iff, singleton_eq_singleton_iff, Nat.cast_inj] at hmem
  exact hmem

/-! ### Factor 1: `CocountableParticularPoint` -/

/-- `Option (Set (Set ℝ))` with the cocountable particular-point topology: a set is open iff it is
empty or contains `none` and has countable complement. -/
@[ext]
structure CocountableParticularPoint : Type where
  /-- Underlying `Option (Set (Set ℝ))` point. -/
  val : Option (Set (Set ℝ))

private def cppNone : CocountableParticularPoint := ⟨none⟩
private def cppSome (a : Set (Set ℝ)) : CocountableParticularPoint := ⟨some a⟩

private lemma cppSome_injective : Function.Injective cppSome := fun _ _ h ↦
  Option.some.inj (congrArg CocountableParticularPoint.val h)

private lemma cppSome_ne_none (a : Set (Set ℝ)) : cppSome a ≠ cppNone := fun h ↦
  Option.some_ne_none a (congrArg CocountableParticularPoint.val h)

instance : TopologicalSpace CocountableParticularPoint where
  IsOpen U := U = ∅ ∨ ((⟨none⟩ : CocountableParticularPoint) ∈ U ∧ Uᶜ.Countable)
  isOpen_univ := Or.inr ⟨mem_univ _, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with rfl | ⟨hUn, hUc⟩
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | ⟨hVn, hVc⟩
    · exact Or.inl (inter_empty _)
    refine Or.inr ⟨⟨hUn, hVn⟩, ?_⟩
    rw [compl_inter]
    exact hUc.union hVc
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | ⟨hU₀n, hU₀c⟩
      · exact hxU₀.elim
      refine Or.inr ⟨mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩, ?_⟩
      exact hU₀c.mono (compl_subset_compl.mpr (subset_sUnion_of_mem hU₀S))
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

private lemma cpp_none_mem_of_isOpen {U : Set CocountableParticularPoint}
    (hU : IsOpen U) (hne : U.Nonempty) : cppNone ∈ U := by
  rcases hU with rfl | ⟨hn, _⟩
  · exact absurd hne not_nonempty_empty
  · exact hn

private lemma cpp_compl_countable_of_isOpen {U : Set CocountableParticularPoint}
    (hU : IsOpen U) (hne : U.Nonempty) : Uᶜ.Countable := by
  rcases hU with rfl | ⟨_, hc⟩
  · exact absurd hne not_nonempty_empty
  · exact hc

private lemma cpp_hyperconnected (U V : Set CocountableParticularPoint)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty :=
  ⟨cppNone, cpp_none_mem_of_isOpen hU hUne, cpp_none_mem_of_isOpen hV hVne⟩

private lemma cpp_isOpen_compl_countable {S : Set CocountableParticularPoint}
    (hnone : cppNone ∉ S) (hSc : S.Countable) :
    IsOpen Sᶜ :=
  Or.inr ⟨hnone, by simpa using hSc⟩

private lemma cpp_isClosed_singleton_some (a : Set (Set ℝ)) :
    IsClosed ({cppSome a} : Set CocountableParticularPoint) := by
  rw [← isOpen_compl_iff]
  exact cpp_isOpen_compl_countable (fun h ↦ cppSome_ne_none a (mem_singleton_iff.mp h).symm)
    (countable_singleton _)

private lemma not_countable_univ_cpp : ¬(univ : Set CocountableParticularPoint).Countable := by
  intro h
  exact not_countable_univ_big ((h.preimage cppSome_injective).mono (subset_univ _))

instance : Nonempty CocountableParticularPoint := ⟨cppNone⟩

instance : FixedPointProperty CocountableParticularPoint := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f cppNone).val with _ | a
  · exact ⟨cppNone, CocountableParticularPoint.ext hval⟩
  · have hfn : f cppNone = cppSome a := CocountableParticularPoint.ext hval
    have hopen : IsOpen ({cppSome a}ᶜ : Set CocountableParticularPoint) :=
      cpp_isOpen_compl_countable (fun h ↦ cppSome_ne_none a (mem_singleton_iff.mp h).symm)
        (countable_singleton _)
    have hpre : IsOpen (f ⁻¹' ({cppSome a}ᶜ)) := hopen.preimage hf
    have hnot : cppNone ∉ f ⁻¹' ({cppSome a}ᶜ) := by
      simp [hfn]
    rcases hpre with hemp | ⟨hn, _⟩
    · refine ⟨cppSome a, ?_⟩
      by_contra hne
      have hmem : cppSome a ∈ f ⁻¹' ({cppSome a}ᶜ) := by simpa using hne
      rw [hemp] at hmem
      exact hmem
    · exact absurd hn hnot

private lemma cpp_isCompact_finite {K : Set CocountableParticularPoint} (hK : IsCompact K) :
    K.Finite := by
  by_contra hinf
  have hinf' : Set.Infinite (K \ {cppNone}) := Set.Infinite.sdiff hinf (finite_singleton _)
  let f := hinf'.natEmbedding
  have hf : Function.Injective f := f.injective
  let s : ℕ → CocountableParticularPoint := fun n ↦ (f n).val
  have hsK : ∀ n, s n ∈ K \ {cppNone} := fun n ↦ (f n).property
  have hs_inj : Function.Injective s := fun m n h ↦ hf (Subtype.ext h)
  let U : ℕ → Set CocountableParticularPoint := fun n ↦ (range s \ {s n})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ cpp_isOpen_compl_countable
    (by
      rintro ⟨⟨k, hk⟩, _⟩
      exact (hsK k).2 (mem_singleton_iff.mpr hk))
    ((countable_range s).mono sdiff_subset)
  have hcov : K ⊆ ⋃ n, U n := by
    intro y _
    by_cases hy : y ∈ range s
    · obtain ⟨k, rfl⟩ := hy
      exact mem_iUnion.mpr ⟨k, by simp [U]⟩
    · exact mem_iUnion.mpr ⟨0, fun h ↦ hy h.1⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo hcov
  obtain ⟨k, hk⟩ : ∃ k : ℕ, k ∉ t := Infinite.exists_notMem_finset t
  have hsk : s k ∈ ⋃ i ∈ t, U i := ht (hsK k).1
  simp only [mem_iUnion, exists_prop] at hsk
  obtain ⟨i, hit, hsi⟩ := hsk
  have hne : s k ≠ s i := fun h ↦ hk (hs_inj h ▸ hit)
  exact hsi ⟨⟨k, rfl⟩, hne⟩

/-! ### Product `RP2CPP := RealProjectivePlane × CocountableParticularPoint` -/

/-- The product of the real projective plane with `CocountableParticularPoint`. -/
abbrev RP2CPP : Type := RealProjectivePlane × CocountableParticularPoint

private noncomputable def rp2Pt : RealProjectivePlane := Classical.arbitrary RealProjectivePlane

private lemma rp2cpp_fixedPointProperty : FixedPointProperty RP2CPP := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : FixedPointProperty RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
  exact fixedPointProperty_prod_of_hyperconnected cpp_hyperconnected

private lemma rp2cpp_not_aspherical : ¬AsphericalSpace RP2CPP :=
  not_asphericalSpace_prod_left TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical

private lemma rp2cpp_not_torsionFree : ¬TorsionFreeFundamentalGroupSpace RP2CPP :=
  not_torsionFreeFundamentalGroupSpace_prod_left
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

private lemma rp2cpp_mem_none_of_isOpen {W : Set RP2CPP} (hW : IsOpen W)
    {x : RealProjectivePlane} {y : CocountableParticularPoint} (hxy : (x, y) ∈ W) :
    (x, cppNone) ∈ W := by
  rw [isOpen_prod_iff] at hW
  obtain ⟨A, B, _, hBo, hxA, hyB, hAB⟩ := hW x y hxy
  exact hAB ⟨hxA, cpp_none_mem_of_isOpen hBo ⟨y, hyB⟩⟩

private lemma rp2cpp_not_isClosed_singleton_none (x : RealProjectivePlane) :
    ¬IsClosed ({(x, cppNone)} : Set RP2CPP) := by
  intro hcl
  have ho : IsOpen ({(x, cppNone)}ᶜ : Set RP2CPP) := hcl.isOpen_compl
  have hmem : (x, cppSome (natToBig 0)) ∈ ({(x, cppNone)}ᶜ : Set RP2CPP) := by
    intro h
    exact cppSome_ne_none (natToBig 0) (Prod.mk.inj (mem_singleton_iff.mp h)).2
  have hnone := rp2cpp_mem_none_of_isOpen ho hmem
  exact hnone (mem_singleton _)

private lemma rp2cpp_not_t1 : ¬T1Space RP2CPP := fun _ ↦
  rp2cpp_not_isClosed_singleton_none rp2Pt isClosed_singleton

private lemma rp2cpp_not_t2 : ¬T2Space RP2CPP := fun _ ↦ rp2cpp_not_t1 inferInstance
private lemma rp2cpp_not_t25 : ¬T25Space RP2CPP := fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_funcHaus : ¬FunctionallyHausdorffSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_kc : ¬KCSpace RP2CPP := fun h ↦
  rp2cpp_not_isClosed_singleton_none rp2Pt (h.isClosed_of_isCompact _ isCompact_singleton)
private lemma rp2cpp_not_kcSquare : ¬KCSquare RP2CPP := fun h ↦ by
  have hcl : IsClosed ({((rp2Pt, cppNone), (rp2Pt, cppNone))} : Set (RP2CPP × RP2CPP)) :=
    h.kc.isClosed_of_isCompact _ isCompact_singleton
  have hpre : (fun z : RP2CPP ↦ (z, z)) ⁻¹' {((rp2Pt, cppNone), (rp2Pt, cppNone))} =
      {(rp2Pt, cppNone)} := by
    ext z; simp [Prod.ext_iff]
  have hcl' : IsClosed ({(rp2Pt, cppNone)} : Set RP2CPP) := by
    rw [← hpre]; exact hcl.preimage (continuous_id.prodMk continuous_id)
  exact rp2cpp_not_isClosed_singleton_none rp2Pt hcl'
private lemma rp2cpp_not_us : ¬UniqueSequentialLimitsSpace RP2CPP := fun h ↦ by
  have h1 : Tendsto (fun _ : ℕ ↦ (rp2Pt, cppNone)) atTop (𝓝 (rp2Pt, cppNone)) := tendsto_const_nhds
  have h2 : Tendsto (fun _ : ℕ ↦ (rp2Pt, cppNone)) atTop (𝓝 (rp2Pt, cppSome (natToBig 0))) := by
    rw [tendsto_nhds]
    intro W hWo hmem
    exact Eventually.of_forall fun _ ↦ rp2cpp_mem_none_of_isOpen hWo hmem
  have heq := h.eq_of_tendsto h1 h2
  exact cppSome_ne_none (natToBig 0) (Prod.mk.inj heq).2.symm
private lemma rp2cpp_not_submetrizable : ¬SubmetrizableSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_metrizable : ¬TopologicalSpace.MetrizableSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_completelyMetrizable :
    ¬TopologicalSpace.IsCompletelyMetrizableSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_t2 inferInstance
private lemma rp2cpp_not_corsonCompact : ¬CorsonCompactSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 h.out.2.1
private lemma rp2cpp_not_dyadic : ¬DyadicSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 h.out.2.1
private lemma rp2cpp_not_cwComplex : ¬CWComplexSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 h.t2
private lemma rp2cpp_not_fullyNormal : ¬(FullyT4Space RP2CPP ∧ T1Space RP2CPP) :=
  fun h ↦ rp2cpp_not_t1 h.2
private lemma rp2cpp_not_realcompact : ¬RealcompactSpace RP2CPP := fun h ↦
  rp2cpp_not_t2 (.of_injective_continuous h.isClosedEmbedding_realEvaluation.injective
    h.isClosedEmbedding_realEvaluation.continuous)

private lemma rp2cpp_isClosed_singleton_some (a : Set (Set ℝ)) :
    IsClosed ({(rp2Pt, cppSome a)} : Set RP2CPP) := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have h : ({(rp2Pt, cppSome a)} : Set RP2CPP) =
      ({rp2Pt} : Set RealProjectivePlane) ×ˢ ({cppSome a} : Set CocountableParticularPoint) := by
    ext ⟨x, y⟩
    simp [Prod.ext_iff]
  rw [h]
  exact isClosed_singleton.prod (cpp_isClosed_singleton_some a)

private lemma rp2cpp_not_regular : ¬RegularSpace RP2CPP := by
  intro h
  let U : Set RP2CPP := univ ×ˢ ({cppSome (natToBig 0)}ᶜ : Set CocountableParticularPoint)
  have hUo : IsOpen U := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxU : (rp2Pt, cppNone) ∈ U := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨F, ⟨hFmem, hFcl⟩, hFU⟩ :=
    (closed_nhds_basis (rp2Pt, cppNone)).mem_iff.mp (hUo.mem_nhds hxU)
  have hnotF : (rp2Pt, cppSome (natToBig 0)) ∉ F := fun hm ↦ (hFU hm).2 (mem_singleton _)
  have hnone := rp2cpp_mem_none_of_isOpen hFcl.isOpen_compl hnotF
  exact hnone (mem_of_mem_nhds hFmem)

private lemma rp2cpp_not_completelyRegular : ¬CompletelyRegularSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_regular inferInstance

private lemma rp2cpp_not_normal : ¬NormalSpace RP2CPP := by
  intro h
  have h0 := rp2cpp_isClosed_singleton_some (natToBig 0)
  have h1 := rp2cpp_isClosed_singleton_some (natToBig 1)
  have hdisj : Disjoint ({(rp2Pt, cppSome (natToBig 0))} : Set RP2CPP)
      ({(rp2Pt, cppSome (natToBig 1))} : Set RP2CPP) := by
    rw [disjoint_singleton]
    intro heq
    have := natToBig_injective (cppSome_injective (Prod.mk.inj heq).2)
    omega
  obtain ⟨U, V, hUo, hVo, h0U, h1V, hUV⟩ := h.normal _ _ h0 h1 hdisj
  have hU0 := rp2cpp_mem_none_of_isOpen hUo (h0U (mem_singleton _))
  have hV0 := rp2cpp_mem_none_of_isOpen hVo (h1V (mem_singleton _))
  exact Set.disjoint_left.mp hUV hU0 hV0

private lemma rp2cpp_not_completelyNormal : ¬CompletelyNormalSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_normal inferInstance
private lemma rp2cpp_not_perfectlyNormal : ¬PerfectlyNormalSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_normal inferInstance
private lemma rp2cpp_not_fullyT4 : ¬FullyT4Space RP2CPP :=
  fun _ ↦ rp2cpp_not_normal inferInstance

private lemma rp2cpp_not_semiregular : ¬SemiregularSpace RP2CPP := by
  intro h
  let U : Set RP2CPP := univ ×ˢ ({cppSome (natToBig 0)}ᶜ : Set CocountableParticularPoint)
  have hUo : IsOpen U := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxU : (rp2Pt, cppNone) ∈ U := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none (natToBig 0) (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  change interior (closure W) = W at hWreg
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, hAo, hBo, hxA, hnB, hAB⟩ := hWo rp2Pt cppNone hxW
  have hBdense : closure B = univ := by
    ext y
    simp only [mem_closure_iff, mem_univ, iff_true]
    intro O hOo hyO
    exact cpp_hyperconnected O B hOo hBo ⟨y, hyO⟩ ⟨cppNone, hnB⟩
  have hsub : A ×ˢ (univ : Set CocountableParticularPoint) ⊆ closure W := by
    rw [← hBdense]
    calc A ×ˢ closure B ⊆ closure A ×ˢ closure B := prod_mono subset_closure subset_rfl
      _ = closure (A ×ˢ B) := closure_prod_eq.symm
      _ ⊆ closure W := closure_mono hAB
  have hint : A ×ˢ (univ : Set CocountableParticularPoint) ⊆ W := by
    rw [← hWreg]
    exact interior_maximal hsub (hAo.prod isOpen_univ)
  have hbad : (rp2Pt, cppSome (natToBig 0)) ∈ U := hWU (hint ⟨hxA, mem_univ _⟩)
  exact hbad.2 (mem_singleton _)

private lemma rp2cpp_not_countablyMetacompact : ¬CountablyMetacompactSpace RP2CPP := by
  intro h
  let D : Set CocountableParticularPoint := range (fun n ↦ cppSome (natToBig n))
  have hDc : D.Countable := countable_range _
  let U : ℕ → Set RP2CPP := fun n ↦ univ ×ˢ (D \ {cppSome (natToBig n)})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨k, hk⟩, _⟩; exact cppSome_ne_none (natToBig k) hk)
      (hDc.mono sdiff_subset))
  have hcov : ⋃₀ range U = univ := by
    ext ⟨x, y⟩
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    by_cases hy : y ∈ D
    · obtain ⟨k, rfl⟩ := hy
      exact ⟨U k, ⟨k, rfl⟩, ⟨mem_univ _, fun hm ↦ hm.2 rfl⟩⟩
    · exact ⟨U 0, ⟨0, rfl⟩, ⟨mem_univ _, fun hm ↦ hy hm.1⟩⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hpick : ∀ k : ℕ, ∃ v : V, (rp2Pt, cppSome (natToBig k)) ∈ v.val := by
    intro k
    have hxk : (rp2Pt, cppSome (natToBig k)) ∈ ⋃₀ V := by rw [hVcov]; exact mem_univ _
    obtain ⟨v, hvV, hkv⟩ := mem_sUnion.mp hxk
    exact ⟨⟨v, hvV⟩, hkv⟩
  choose v hv using hpick
  have hv_inj : Function.Injective v := by
    intro j k hjk
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := hVref (v j).val (v j).property
    have hj : cppSome (natToBig j) ∉ D \ {cppSome (natToBig n)} := (hvu (hv j)).2
    have hk : cppSome (natToBig k) ∉ D \ {cppSome (natToBig n)} := (hvu (hjk ▸ hv k)).2
    have hjn : j = n := by
      by_contra hne
      exact hj ⟨⟨j, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
    have hkn : k = n := by
      by_contra hne
      exact hk ⟨⟨k, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
    exact hjn.trans hkn.symm
  have hnone_mem : ∀ k : ℕ, (rp2Pt, cppNone) ∈ (v k).val := fun k ↦
    rp2cpp_mem_none_of_isOpen (hVo (v k).val (v k).property) (hv k)
  have hinf : Set.Infinite {w : V | (rp2Pt, cppNone) ∈ (w : Set RP2CPP)} :=
    (infinite_range_of_injective hv_inj).mono (by rintro _ ⟨k, rfl⟩; exact hnone_mem k)
  exact hinf (hVpf (rp2Pt, cppNone))

private lemma rp2cpp_not_countablyParacompact : ¬CountablyParacompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyMetacompact inferInstance
private lemma rp2cpp_not_metacompact : ¬MetacompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyMetacompact inferInstance
private lemma rp2cpp_not_paracompact : ¬ParacompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_metacompact inferInstance
private lemma rp2cpp_not_hereditarilyParacompact :
    ¬HereditarilyParacompactSpace RP2CPP := fun h ↦ by
  have : ParacompactSpace (univ : Set RP2CPP) := h.out univ
  have : ParacompactSpace RP2CPP := by
    refine ⟨fun α s hso hscov ↦ ?_⟩
    let e := Homeomorph.Set.univ RP2CPP
    obtain ⟨β, t, hto, htcov, htlf, htsub⟩ :=
      ParacompactSpace.locallyFinite_refinement α (fun a ↦ e ⁻¹' s a)
        (fun a ↦ (hso a).preimage e.continuous)
        (by
          ext y
          simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
          have : e y ∈ ⋃ a, s a := by rw [hscov]; exact mem_univ _
          exact mem_iUnion.mp this)
    refine ⟨β, fun b ↦ e.symm ⁻¹' t b, fun b ↦ (hto b).preimage e.symm.continuous, ?_, ?_, ?_⟩
    · ext x
      simp only [mem_iUnion, mem_preimage, mem_univ, iff_true]
      have : e.symm x ∈ ⋃ b, t b := by rw [htcov]; exact mem_univ _
      exact mem_iUnion.mp this
    · intro x
      obtain ⟨V, hVnhds, hVfin⟩ := htlf (e.symm x)
      refine ⟨e.symm ⁻¹' V, e.symm.continuous.continuousAt.preimage_mem_nhds hVnhds, ?_⟩
      refine hVfin.subset fun b ⟨z, hz1, hz2⟩ ↦ ⟨e.symm z, hz1, hz2⟩
    · intro b
      obtain ⟨a, hba⟩ := htsub b
      exact ⟨a, fun x hx ↦ by simpa using hba hx⟩
  exact rp2cpp_not_paracompact inferInstance

private lemma rp2cpp_not_countablyCompact : ¬CountablyCompactSpace RP2CPP := by
  intro h
  let D : Set CocountableParticularPoint := range (fun n ↦ cppSome (natToBig n))
  let U : ℕ → Set RP2CPP := fun n ↦ univ ×ˢ (D \ {cppSome (natToBig n)})ᶜ
  have hUo : ∀ n, IsOpen (U n) := fun n ↦
    isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨k, hk⟩, _⟩; exact cppSome_ne_none (natToBig k) hk)
      ((countable_range _).mono sdiff_subset))
  have hcov : (univ : Set RP2CPP) ⊆ ⋃ n, U n := by
    intro ⟨x, y⟩ _
    by_cases hy : y ∈ D
    · obtain ⟨k, rfl⟩ := hy
      exact mem_iUnion.mpr ⟨k, ⟨mem_univ _, fun h ↦ h.2 rfl⟩⟩
    · exact mem_iUnion.mpr ⟨0, ⟨mem_univ _, fun h ↦ hy h.1⟩⟩
  obtain ⟨t, ht⟩ := h.isCountablyCompact_univ.elim_finite_subcover hUo hcov
  obtain ⟨k, hk⟩ := Infinite.exists_notMem_finset t
  have hxk := ht (mem_univ (rp2Pt, cppSome (natToBig k)))
  simp only [mem_iUnion, exists_prop] at hxk
  obtain ⟨i, hit, hi⟩ := hxk
  have hnot : cppSome (natToBig k) ∉ D \ {cppSome (natToBig i)} := hi.2
  have hki : k = i := by
    by_contra hne
    exact hnot ⟨⟨k, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
  exact hk (hki ▸ hit)

private lemma rp2cpp_not_compact : ¬CompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyCompact inferInstance
private lemma rp2cpp_not_seqCompact : ¬SeqCompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_countablyCompact inferInstance

private lemma rp2cpp_not_limitPointCompact :
    ¬(∀ s : Set RP2CPP, s.Infinite → ∃ x, AccPt x (𝓟 s)) := by
  intro h
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  let D : Set CocountableParticularPoint := range (fun n ↦ cppSome (natToBig n))
  let S : Set RP2CPP := range (fun n ↦ (rp2Pt, cppSome (natToBig n)))
  have hSinf : S.Infinite := infinite_range_of_injective fun m n hmn ↦
    natToBig_injective (cppSome_injective (Prod.mk.inj hmn).2)
  obtain ⟨⟨x, y⟩, hacc⟩ := h S hSinf
  rw [accPt_iff_nhds] at hacc
  by_cases hy : y ∈ D
  · obtain ⟨k, rfl⟩ := hy
    let W : Set RP2CPP := univ ×ˢ (D \ {cppSome (natToBig k)})ᶜ
    have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨j, hj⟩, _⟩; exact cppSome_ne_none (natToBig j) hj)
      ((countable_range _).mono sdiff_subset))
    obtain ⟨z, ⟨hzW, ⟨j, rfl⟩⟩, hzne⟩ := hacc W (hWo.mem_nhds ⟨mem_univ _, fun hm ↦ hm.2 rfl⟩)
    have hjk : j = k := by
      by_contra hne
      exact hzW.2 ⟨⟨j, rfl⟩, fun heq ↦ hne (natToBig_injective (cppSome_injective heq))⟩
    subst hjk
    by_cases hxp : x = rp2Pt
    · exact hzne (by simp [hxp])
    · obtain ⟨A, B, hAo, _, hxA, hpB, hAB⟩ := t2_separation hxp
      obtain ⟨z', ⟨hz'A, ⟨j', rfl⟩⟩, _⟩ := hacc (A ×ˢ univ)
        ((hAo.prod isOpen_univ).mem_nhds ⟨hxA, mem_univ _⟩)
      exact Set.disjoint_left.mp hAB hz'A.1 hpB
  · let W : Set RP2CPP := univ ×ˢ Dᶜ
    have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨j, hj⟩; exact cppSome_ne_none (natToBig j) hj) (countable_range _))
    obtain ⟨z, ⟨hzW, ⟨j, rfl⟩⟩, _⟩ := hacc W (hWo.mem_nhds ⟨mem_univ _, hy⟩)
    exact hzW.2 ⟨j, rfl⟩

private lemma rp2cpp_not_weaklyLocallyCompact : ¬WeaklyLocallyCompactSpace RP2CPP := by
  intro h
  obtain ⟨K, hKc, hKmem⟩ := h.exists_compact_mem_nhds (rp2Pt, cppNone)
  rw [mem_nhds_iff] at hKmem
  obtain ⟨W, hWK, hWo, hxW⟩ := hKmem
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, _, hBo, hxA, hnB, hAB⟩ := hWo rp2Pt cppNone hxW
  have hK2 : (Prod.snd '' K).Finite := cpp_isCompact_finite (hKc.image continuous_snd)
  have hBfin : B.Finite := hK2.subset fun y hyB ↦ ⟨(rp2Pt, y), hWK (hAB ⟨hxA, hyB⟩), rfl⟩
  have htot : (univ : Set CocountableParticularPoint).Countable := by
    rw [← union_compl_self B]
    exact hBfin.countable.union (cpp_compl_countable_of_isOpen hBo ⟨cppNone, hnB⟩)
  exact not_countable_univ_cpp htot

private lemma rp2cpp_not_locallyCompact : ¬LocallyCompactSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_weaklyLocallyCompact inferInstance

private lemma rp2cpp_not_locallyRelativelyCompact : ¬LocallyRelativelyCompactSpace RP2CPP := by
  intro h
  obtain ⟨U, hUo, hxU, hcl⟩ := h.exists_isOpen_isCompact_closure (rp2Pt, cppNone)
  rw [isOpen_prod_iff] at hUo
  obtain ⟨A, B, _, hBo, hxA, hnB, hAB⟩ := hUo rp2Pt cppNone hxU
  have hK2 : (Prod.snd '' closure U).Finite := cpp_isCompact_finite (hcl.image continuous_snd)
  have hBfin : B.Finite := hK2.subset fun y hyB ↦
    ⟨(rp2Pt, y), subset_closure (hAB ⟨hxA, hyB⟩), rfl⟩
  have htot : (univ : Set CocountableParticularPoint).Countable := by
    rw [← union_compl_self B]
    exact hBfin.countable.union (cpp_compl_countable_of_isOpen hBo ⟨cppNone, hnB⟩)
  exact not_countable_univ_cpp htot

private lemma rp2cpp_not_sigmaCompact : ¬SigmaCompactSpace RP2CPP := by
  intro h
  have hcov : (univ : Set CocountableParticularPoint) =
      ⋃ n, Prod.snd '' (compactCovering RP2CPP n) := by
    ext y
    simp only [mem_univ, mem_iUnion, mem_image, true_iff]
    have hmem : (rp2Pt, y) ∈ ⋃ n, compactCovering RP2CPP n := by
      rw [iUnion_compactCovering]; exact mem_univ _
    obtain ⟨n, hn⟩ := mem_iUnion.mp hmem
    exact ⟨n, (rp2Pt, y), hn, rfl⟩
  have hcnt : (univ : Set CocountableParticularPoint).Countable := by
    rw [hcov]
    exact countable_iUnion fun n ↦
      (cpp_isCompact_finite ((isCompact_compactCovering RP2CPP n).image continuous_snd)).countable
  exact not_countable_univ_cpp hcnt

private lemma rp2cpp_not_sigmaLocallyCompact :
    ¬(SigmaCompactSpace RP2CPP ∧ WeaklyLocallyCompactSpace RP2CPP) :=
  fun h ↦ rp2cpp_not_sigmaCompact h.1

private lemma rp2cpp_not_coreCompact : ¬CoreCompactSpace RP2CPP := by
  intro h
  obtain ⟨V, hVo, hxV, hway⟩ := h.exists_wayBelowOpen univ isOpen_univ (rp2Pt, cppNone) (mem_univ _)
  rw [isOpen_prod_iff] at hVo
  obtain ⟨A, B, _, hBo, hxA, hnB, hAB⟩ := hVo rp2Pt cppNone hxV
  have hBinf : Set.Infinite (B \ {cppNone}) := by
    intro hfin
    have htot : (univ : Set CocountableParticularPoint).Countable := by
      have hsub : (univ : Set CocountableParticularPoint) ⊆ (B \ {cppNone}) ∪ {cppNone} ∪ Bᶜ := by
        intro y _
        by_cases hy : y ∈ B
        · by_cases hyn : y = cppNone
          · exact Or.inl (Or.inr hyn)
          · exact Or.inl (Or.inl ⟨hy, hyn⟩)
        · exact Or.inr hy
      exact ((hfin.countable.union (countable_singleton _)).union
        (cpp_compl_countable_of_isOpen hBo ⟨cppNone, hnB⟩)).mono hsub
    exact not_countable_univ_cpp htot
  let f := hBinf.natEmbedding
  have hf : Function.Injective f := f.injective
  let D : Set CocountableParticularPoint := range (fun n ↦ (f n).val)
  let W : ℕ → Set RP2CPP := fun N ↦ univ ×ˢ (D \ (fun k ↦ (f k).val) '' {k | k < N})ᶜ
  have hWo : ∀ N, IsOpen (W N) := fun N ↦
    isOpen_univ.prod (cpp_isOpen_compl_countable
      (by rintro ⟨⟨k, hk⟩, _⟩; exact (f k).property.2 (mem_singleton_iff.mpr hk))
      ((countable_range _).mono sdiff_subset))
  have hcov : (univ : Set RP2CPP) ⊆ ⋃₀ range W := by
    intro ⟨x, y⟩ _
    by_cases hy : y ∈ D
    · obtain ⟨k, rfl⟩ := hy
      exact mem_sUnion.mpr ⟨W (k + 1), ⟨k + 1, rfl⟩,
        ⟨mem_univ _, fun hm ↦ hm.2 ⟨k, Nat.lt_succ_self k, rfl⟩⟩⟩
    · exact mem_sUnion.mpr ⟨W 0, ⟨0, rfl⟩, ⟨mem_univ _, fun hm ↦ hy hm.1⟩⟩
  obtain ⟨F, hFsub, hFfin, hVF⟩ := hway.2 (range W) (by rintro _ ⟨N, rfl⟩; exact hWo N) hcov
  have hM : ∃ M : ℕ, ∀ s ∈ F, ∃ N ≤ M, s = W N := by
    classical
    let Ffin : Finset (Set RP2CPP) := hFfin.toFinset
    choose idx hidx using fun s (hs : s ∈ Ffin) ↦ hFsub (hFfin.mem_toFinset.mp hs)
    refine ⟨Ffin.attach.sup (fun s ↦ idx s.val s.property), fun s hs ↦ ?_⟩
    have hs' : s ∈ Ffin := hFfin.mem_toFinset.mpr hs
    exact ⟨idx s hs', Finset.le_sup (f := fun t : {t // t ∈ Ffin} ↦ idx t.val t.property)
      (Finset.mem_attach Ffin ⟨s, hs'⟩), (hidx s hs').symm⟩
  obtain ⟨M, hM⟩ := hM
  have hbad : (rp2Pt, (f M).val) ∈ ⋃₀ F := hVF (hAB ⟨hxA, (f M).property.1⟩)
  obtain ⟨s, hsF, hmem⟩ := mem_sUnion.mp hbad
  obtain ⟨N, hNM, rfl⟩ := hM s hsF
  have hnot : (f M).val ∉ D \ (fun k ↦ (f k).val) '' {k | k < N} := hmem.2
  have hex : ∃ k < N, (f k).val = (f M).val := by
    by_contra hall
    exact hnot ⟨⟨M, rfl⟩, fun ⟨k, hkN, hkeq⟩ ↦ hall ⟨k, hkN, hkeq⟩⟩
  obtain ⟨k, hkN, hkeq⟩ := hex
  have hMk : k = M := hf (Subtype.ext hkeq)
  omega

private lemma rp2cpp_not_countablyTight : ¬CountablyTightSpace RP2CPP := by
  intro h
  let S : Set RP2CPP := {p | p.1 = rp2Pt ∧ ∃ a : Set (Set ℝ), p.2 = cppSome a ∧ a ≠ natToBig 0}
  have hcl : (rp2Pt, cppSome (natToBig 0)) ∈ closure S := by
    rw [mem_closure_iff]
    intro O hOo hxO
    rw [isOpen_prod_iff] at hOo
    obtain ⟨A, B, _, hBo, hxA, h0B, hAB⟩ := hOo rp2Pt (cppSome (natToBig 0)) hxO
    have hBcc : Bᶜ.Countable := cpp_compl_countable_of_isOpen hBo ⟨cppSome (natToBig 0), h0B⟩
    have hex : ∃ a : Set (Set ℝ), a ≠ natToBig 0 ∧ cppSome a ∈ B := by
      by_contra hall
      push Not at hall
      have hsub : (univ : Set (Set (Set ℝ))) ⊆ {natToBig 0} ∪ (cppSome ⁻¹' Bᶜ) := by
        intro a _
        by_cases ha : a = natToBig 0
        · exact Or.inl ha
        · exact Or.inr (hall a ha)
      exact not_countable_univ_big (((countable_singleton _).union
        (hBcc.preimage cppSome_injective)).mono hsub)
    obtain ⟨a, hane, haB⟩ := hex
    exact ⟨(rp2Pt, cppSome a), hAB ⟨hxA, haB⟩, ⟨rfl, a, rfl, hane⟩⟩
  obtain ⟨T, hTS, hTcnt, hTcl⟩ := h.out S _ hcl
  let W : Set RP2CPP := univ ×ˢ (Prod.snd '' T)ᶜ
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (by
      rintro ⟨p, hpT, hp2⟩
      obtain ⟨_, a, ha, _⟩ := hTS hpT
      rw [ha] at hp2
      exact cppSome_ne_none a hp2)
    (hTcnt.image _))
  have hxW : (rp2Pt, cppSome (natToBig 0)) ∈ W := by
    refine ⟨mem_univ _, ?_⟩
    rintro ⟨p, hpT, hp2⟩
    obtain ⟨_, a, ha, hane⟩ := hTS hpT
    rw [ha] at hp2
    exact hane (cppSome_injective hp2)
  obtain ⟨z, hzW, hzT⟩ := mem_closure_iff.mp hTcl W hWo hxW
  exact hzW.2 ⟨z, hzT, rfl⟩

private lemma rp2cpp_not_firstCountable : ¬FirstCountableTopology RP2CPP := by
  intro h
  obtain ⟨U, hUbas⟩ := exists_antitone_basis (𝓝 (rp2Pt, cppNone))
  have hslice_cnt : ∀ n : ℕ, ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U n})ᶜ.Countable := by
    intro n
    have hmem : U n ∈ 𝓝 (rp2Pt, cppNone) := hUbas.mem n
    rw [mem_nhds_iff] at hmem
    obtain ⟨O, hOU, hOo, hxO⟩ := hmem
    rw [isOpen_prod_iff] at hOo
    obtain ⟨A, C, _, hCo, hxA, hnC, hAC⟩ := hOo rp2Pt cppNone hxO
    exact (cpp_compl_countable_of_isOpen hCo ⟨cppNone, hnC⟩).mono
      (compl_subset_compl.mpr fun y hyC ↦ hOU (hAC ⟨hxA, hyC⟩))
  let bad : Set CocountableParticularPoint := ⋃ n : ℕ, ({y | (rp2Pt, y) ∈ U n})ᶜ
  have hbad_cnt : bad.Countable := countable_iUnion hslice_cnt
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ bad := by
    by_contra hall
    push Not at hall
    exact not_countable_univ_big ((hbad_cnt.preimage cppSome_injective).mono fun a _ ↦ hall a)
  obtain ⟨a, ha⟩ := hex
  let W : Set RP2CPP := univ ×ˢ ({cppSome a}ᶜ : Set CocountableParticularPoint)
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none a (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxW : (rp2Pt, cppNone) ∈ W := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none a (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨n, hUnW⟩ := hUbas.mem_iff.mp (hWo.mem_nhds hxW)
  have hnotmem : (rp2Pt, cppSome a) ∉ U n := fun hm ↦ (hUnW hm).2 (mem_singleton _)
  exact ha (mem_iUnion.mpr ⟨n, hnotmem⟩)
private lemma rp2cpp_not_secondCountable : ¬SecondCountableTopology RP2CPP :=
  fun _ ↦ rp2cpp_not_firstCountable inferInstance
private lemma rp2cpp_not_sequential : ¬SequentialSpace RP2CPP := fun h ↦ by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  let S : Set RP2CPP := {p | p.1 = rp2Pt ∧ ∃ a : Set (Set ℝ), p.2 = cppSome a ∧ a ≠ natToBig 0}
  have hseq : IsSeqClosed S := by
    intro u z hu hlim
    let R : Set CocountableParticularPoint := range (fun n ↦ (u n).2)
    have hRcnt : R.Countable := countable_range _
    have hRnone : cppNone ∉ R := by
      rintro ⟨n, hn⟩
      obtain ⟨_, a, ha, _⟩ := hu n
      exact cppSome_ne_none a (ha.symm.trans hn)
    have hzR : z.2 ∈ R := by
      by_contra hznot
      let W : Set RP2CPP := univ ×ˢ Rᶜ
      have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable hRnone hRcnt)
      have hmem : z ∈ W := ⟨mem_univ _, hznot⟩
      obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp (hlim.eventually (hWo.mem_nhds hmem))
      exact (hN N le_rfl).2 ⟨N, rfl⟩
    obtain ⟨n, hn⟩ := hzR
    obtain ⟨_, a, ha, hane⟩ := hu n
    have hz1 : z.1 = rp2Pt := by
      have hlim1 : Tendsto (fun k ↦ (u k).1) atTop (𝓝 z.1) :=
        continuous_fst.continuousAt.tendsto.comp hlim
      have hconst1 : (fun k ↦ (u k).1) = fun _ ↦ rp2Pt := funext fun k ↦ (hu k).1
      rw [hconst1] at hlim1
      exact tendsto_nhds_unique tendsto_const_nhds hlim1 |>.symm
    exact ⟨hz1, a, hn.symm.trans ha, hane⟩
  have hcl : IsClosed S := hseq.isClosed
  have hmem : (rp2Pt, cppSome (natToBig 0)) ∈ closure S := by
    rw [mem_closure_iff]
    intro O hOo hxO
    rw [isOpen_prod_iff] at hOo
    obtain ⟨A, B, _, hBo, hxA, h0B, hAB⟩ := hOo rp2Pt (cppSome (natToBig 0)) hxO
    have hBcc : Bᶜ.Countable := cpp_compl_countable_of_isOpen hBo ⟨cppSome (natToBig 0), h0B⟩
    have hex : ∃ a : Set (Set ℝ), a ≠ natToBig 0 ∧ cppSome a ∈ B := by
      by_contra hall
      push Not at hall
      have hsub : (univ : Set (Set (Set ℝ))) ⊆ {natToBig 0} ∪ (cppSome ⁻¹' Bᶜ) := by
        intro a _
        by_cases ha : a = natToBig 0
        · exact Or.inl ha
        · exact Or.inr (hall a ha)
      exact not_countable_univ_big (((countable_singleton _).union
        (hBcc.preimage cppSome_injective)).mono hsub)
    obtain ⟨a, hane, haB⟩ := hex
    exact ⟨(rp2Pt, cppSome a), hAB ⟨hxA, haB⟩, ⟨rfl, a, rfl, hane⟩⟩
  rw [hcl.closure_eq] at hmem
  obtain ⟨_, a, ha, hane⟩ := hmem
  exact hane (cppSome_injective ha).symm

private lemma rp2cpp_not_frechetUrysohn : ¬FrechetUrysohnSpace RP2CPP :=
  fun _ ↦ rp2cpp_not_sequential inferInstance

private lemma rp2cpp_not_sigmaLocallyFiniteBase : ¬SigmaLocallyFiniteBase RP2CPP := by
  intro h
  obtain ⟨B, hBbas, hBlf⟩ := h.exists_basis
  have hfin : ∀ n : ℕ, {U ∈ B n | (rp2Pt, cppNone) ∈ U}.Finite := by
    intro n
    obtain ⟨V, hVnhds, hVfin⟩ := hBlf n (rp2Pt, cppNone)
    have hsub : {U ∈ B n | (rp2Pt, cppNone) ∈ U} ⊆
        Subtype.val '' {b : B n | (b.val ∩ V).Nonempty} := by
      intro U ⟨hUB, hxU⟩
      exact ⟨⟨U, hUB⟩, ⟨(rp2Pt, cppNone), hxU, mem_of_mem_nhds hVnhds⟩, rfl⟩
    exact (hVfin.image Subtype.val).subset hsub
  let ℱ : Set (Set RP2CPP) := ⋃ n, {U ∈ B n | (rp2Pt, cppNone) ∈ U}
  have hℱcnt : ℱ.Countable := countable_iUnion fun n ↦ (hfin n).countable
  have hslice_cnt : ∀ U ∈ ℱ, ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U})ᶜ.Countable := by
    intro U hU
    obtain ⟨n, hUB, hxU⟩ := mem_iUnion.mp hU
    have hUo : IsOpen U := hBbas.isOpen (mem_iUnion.mpr ⟨n, hUB⟩)
    rw [isOpen_prod_iff] at hUo
    obtain ⟨A, C, _, hCo, hxA, hnC, hAC⟩ := hUo rp2Pt cppNone hxU
    exact (cpp_compl_countable_of_isOpen hCo ⟨cppNone, hnC⟩).mono
      (compl_subset_compl.mpr fun y hyC ↦ hAC ⟨hxA, hyC⟩)
  let bad : Set CocountableParticularPoint := ⋃ U ∈ ℱ, ({y | (rp2Pt, y) ∈ U})ᶜ
  have hbad_cnt : bad.Countable := hℱcnt.biUnion hslice_cnt
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ bad := by
    by_contra hall
    push Not at hall
    exact not_countable_univ_big ((hbad_cnt.preimage cppSome_injective).mono fun a _ ↦ hall a)
  obtain ⟨a, ha⟩ := hex
  let W : Set RP2CPP := univ ×ˢ ({cppSome a}ᶜ : Set CocountableParticularPoint)
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none a (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxW : (rp2Pt, cppNone) ∈ W := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none a (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨U, hUB, hxU, hUW⟩ := hBbas.exists_subset_of_mem_open hxW hWo
  obtain ⟨n, hUn⟩ := mem_iUnion.mp hUB
  have hUℱ : U ∈ ℱ := mem_iUnion.mpr ⟨n, hUn, hxU⟩
  have hnotmem : (rp2Pt, cppSome a) ∉ U := fun hmem ↦ (hUW hmem).2 (mem_singleton _)
  exact ha (mem_biUnion hUℱ hnotmem)

private lemma rp2cpp_not_hereditarilySeparable : ¬HereditarilySeparableSpace RP2CPP := by
  intro h
  let S : Set RP2CPP := {p | p.1 = rp2Pt ∧ ∃ a : Set (Set ℝ), p.2 = cppSome a}
  have : TopologicalSpace.SeparableSpace S := h.out S
  obtain ⟨D, hDcnt, hDdense⟩ := TopologicalSpace.exists_countable_dense S
  let imgD : Set CocountableParticularPoint := (fun p : S ↦ p.val.2) '' D
  have himg_cnt : imgD.Countable := hDcnt.image _
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ imgD := by
    by_contra hall
    push Not at hall
    exact not_countable_univ_big ((himg_cnt.preimage cppSome_injective).mono fun a _ ↦ hall a)
  obtain ⟨a, ha⟩ := hex
  let p : S := ⟨(rp2Pt, cppSome a), rfl, a, rfl⟩
  let W : Set RP2CPP := univ ×ˢ imgDᶜ
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (by
      rintro ⟨⟨⟨_, _⟩, _, b, hb⟩, _, h2⟩
      exact cppSome_ne_none b (hb.symm.trans h2))
    himg_cnt)
  have hsubo : IsOpen (((↑) : S → RP2CPP) ⁻¹' W) := hWo.preimage continuous_subtypeVal
  have hpW : p ∈ ((↑) : S → RP2CPP) ⁻¹' W := ⟨mem_univ _, ha⟩
  obtain ⟨q, hqW, hqD⟩ := hDdense.inter_open_nonempty _ hsubo ⟨p, hpW⟩
  exact hqW.2 ⟨q, hqD, rfl⟩

private lemma rp2cpp_card_gt : (2 : Cardinal) ^ Cardinal.continuum < #RP2CPP := by
  calc (2 : Cardinal) ^ Cardinal.continuum
      < #(Set (Set ℝ)) := card_set_set_real_gt
    _ ≤ #RP2CPP := Cardinal.mk_le_of_injective (f := fun a ↦ (rp2Pt, cppSome a))
        (fun _ _ h ↦ cppSome_injective (Prod.mk.inj h).2)

private lemma rp2cpp_not_card_le_two_pow_c : ¬(#RP2CPP ≤ 2 ^ Cardinal.continuum) :=
  not_le_of_gt rp2cpp_card_gt

private lemma rp2cpp_not_card_eq_c : ¬(#RP2CPP = Cardinal.continuum) := by
  intro h
  have hlt := lt_trans (Cardinal.cantor Cardinal.continuum) rp2cpp_card_gt
  rw [h] at hlt
  exact lt_irrefl _ hlt

private lemma rp2cpp_not_weight_le_c : ¬WeightAtMostContinuum RP2CPP := by
  intro h
  obtain ⟨B, hBbas, hBcard⟩ := h.out
  let ℱ : Set (Set RP2CPP) := {U ∈ B | (rp2Pt, cppNone) ∈ U}
  have hℱcard : #ℱ ≤ Cardinal.continuum :=
    le_trans (Cardinal.mk_le_mk_of_subset fun _ hU ↦ hU.1) hBcard
  have hslice_cnt : ∀ U ∈ ℱ, ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U})ᶜ.Countable := by
    intro U ⟨hUB, hxU⟩
    have hUo : IsOpen U := hBbas.isOpen hUB
    rw [isOpen_prod_iff] at hUo
    obtain ⟨A, C, _, hCo, hxA, hnC, hAC⟩ := hUo rp2Pt cppNone hxU
    exact (cpp_compl_countable_of_isOpen hCo ⟨cppNone, hnC⟩).mono
      (compl_subset_compl.mpr fun y hyC ↦ hAC ⟨hxA, hyC⟩)
  let slice : ℱ → Set CocountableParticularPoint :=
    fun U ↦ ({y : CocountableParticularPoint | (rp2Pt, y) ∈ U.val})ᶜ
  let bad : Set CocountableParticularPoint := ⋃ U : ℱ, slice U
  have hbad_le : #bad ≤ Cardinal.continuum := by
    calc #bad ≤ Cardinal.sum (fun U : ℱ ↦ #(slice U)) := Cardinal.mk_iUnion_le_sum_mk
      _ ≤ #ℱ * ℵ₀ := by
          calc Cardinal.sum (fun U : ℱ ↦ #(slice U))
              ≤ Cardinal.sum (fun _ : ℱ ↦ (ℵ₀ : Cardinal)) :=
                Cardinal.sum_le_sum _ _ fun U ↦
                  Cardinal.mk_le_aleph0_iff.mpr (hslice_cnt U.val U.property).to_subtype
            _ = #ℱ * ℵ₀ := by simp [Cardinal.sum_const]
      _ ≤ Cardinal.continuum * Cardinal.continuum :=
          mul_le_mul' hℱcard (le_of_lt Cardinal.aleph0_lt_continuum)
      _ = Cardinal.continuum := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
  have hex : ∃ a : Set (Set ℝ), cppSome a ∉ bad := by
    by_contra hall
    push Not at hall
    have hle : #(Set (Set ℝ)) ≤ #bad :=
      Cardinal.mk_le_of_injective (f := fun a ↦ ⟨cppSome a, hall a⟩)
        (fun _ _ h ↦ cppSome_injective (congrArg Subtype.val h))
    have hgt : Cardinal.continuum < #(Set (Set ℝ)) :=
      lt_trans (Cardinal.cantor _) card_set_set_real_gt
    exact not_lt_of_ge (le_trans hle hbad_le) hgt
  obtain ⟨a, ha⟩ := hex
  let W : Set RP2CPP := univ ×ˢ ({cppSome a}ᶜ : Set CocountableParticularPoint)
  have hWo : IsOpen W := isOpen_univ.prod (cpp_isOpen_compl_countable
    (fun hm ↦ cppSome_ne_none a (mem_singleton_iff.mp hm).symm) (countable_singleton _))
  have hxW : (rp2Pt, cppNone) ∈ W := ⟨mem_univ _, fun hm ↦
    cppSome_ne_none a (mem_singleton_iff.mp hm).symm⟩
  obtain ⟨U, hUB, hxU, hUW⟩ := hBbas.exists_subset_of_mem_open hxW hWo
  have hnotmem : (rp2Pt, cppSome a) ∉ U := fun hmem ↦ (hUW hmem).2 (mem_singleton _)
  exact ha (mem_iUnion.mpr ⟨⟨U, hUB, hxU⟩, hnotmem⟩)

private lemma rp2cpp_not_homogeneous : ¬HomogeneousSpace RP2CPP := by
  intro h
  obtain ⟨φ, hφ⟩ := h.out (rp2Pt, cppNone) (rp2Pt, cppSome (natToBig 0))
  have hcl : IsClosed ({(rp2Pt, cppNone)} : Set RP2CPP) := by
    have hpre : φ ⁻¹' ({(rp2Pt, cppSome (natToBig 0))} : Set RP2CPP) = {(rp2Pt, cppNone)} := by
      ext z
      simp only [mem_preimage]
      constructor
      · intro hz; exact φ.injective (hz.trans hφ.symm)
      · rintro rfl; exact hφ
    rw [← hpre]
    exact (rp2cpp_isClosed_singleton_some (natToBig 0)).preimage φ.continuous
  exact rp2cpp_not_isClosed_singleton_none rp2Pt hcl

private lemma rp2cpp_not_cdh : ¬CountableDenseHomogeneousSpace RP2CPP := by
  intro h
  have : CompactSpace RealProjectivePlane := RealProjectivePlane.compactSpace
  have : TopologicalSpace.MetrizableSpace RealProjectivePlane := RealProjectivePlane.metrizableSpace
  let : MetricSpace RealProjectivePlane :=
    TopologicalSpace.metrizableSpaceMetric RealProjectivePlane
  obtain ⟨D0, hD0cnt, hD0dense⟩ := TopologicalSpace.exists_countable_dense RealProjectivePlane
  let D1 : Set RP2CPP := (fun x ↦ (x, cppNone)) '' D0
  let D2 : Set RP2CPP := insert (rp2Pt, cppSome (natToBig 0)) D1
  have hD1cnt : D1.Countable := hD0cnt.image _
  have hD2cnt : D2.Countable := hD1cnt.insert _
  have hD1dense : Dense D1 := by
    rw [dense_iff_inter_open]
    intro W hWo ⟨⟨x, y⟩, hxy⟩
    have hnone := rp2cpp_mem_none_of_isOpen hWo hxy
    rw [isOpen_prod_iff] at hWo
    obtain ⟨A, B, hAo, _, hxA, hnB, hAB⟩ := hWo x cppNone hnone
    obtain ⟨d, hdA, hdD0⟩ := hD0dense.inter_open_nonempty A hAo ⟨x, hxA⟩
    exact ⟨(d, cppNone), hAB ⟨hdA, hnB⟩, ⟨d, hdD0, rfl⟩⟩
  have hD2dense : Dense D2 := hD1dense.mono (subset_insert _ _)
  obtain ⟨φ, hφ⟩ := h.out D1 D2 hD1cnt hD1dense hD2cnt hD2dense
  have hmem : (rp2Pt, cppSome (natToBig 0)) ∈ φ '' D1 := by
    rw [hφ]; exact mem_insert _ _
  obtain ⟨p, ⟨d, _, rfl⟩, hpd⟩ := hmem
  have hcl : IsClosed ({(d, cppNone)} : Set RP2CPP) := by
    have hpre : φ ⁻¹' ({(rp2Pt, cppSome (natToBig 0))} : Set RP2CPP) = {(d, cppNone)} := by
      ext z
      simp only [mem_preimage]
      constructor
      · intro hz; exact φ.injective (hz.trans hpd.symm)
      · rintro rfl; exact hpd
    rw [← hpre]
    exact (rp2cpp_isClosed_singleton_some (natToBig 0)).preimage φ.continuous
  exact rp2cpp_not_isClosed_singleton_none d hcl

/-! ### Factor 2: `ParticularPointLarge` (for `¬LindelofSpace` and `¬HereditarilyLindelofSpace`) -/

/-- `Option (Set (Set ℝ))` with the particular-point topology at `none`. -/
@[ext]
structure ParticularPointLarge : Type where
  /-- Underlying `Option (Set (Set ℝ))` point. -/
  val : Option (Set (Set ℝ))

private def pplNone : ParticularPointLarge := ⟨none⟩
private def pplSome (a : Set (Set ℝ)) : ParticularPointLarge := ⟨some a⟩

private lemma pplSome_injective : Function.Injective pplSome := fun _ _ h ↦
  Option.some.inj (congrArg ParticularPointLarge.val h)

private lemma pplSome_ne_none (a : Set (Set ℝ)) : pplSome a ≠ pplNone := fun h ↦
  Option.some_ne_none a (congrArg ParticularPointLarge.val h)

instance : TopologicalSpace ParticularPointLarge where
  IsOpen U := U = ∅ ∨ (⟨none⟩ : ParticularPointLarge) ∈ U
  isOpen_univ := Or.inr (mem_univ _)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUn
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | hVn
    · exact Or.inl (inter_empty _)
    exact Or.inr ⟨hUn, hVn⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | hU₀n
      · exact hxU₀.elim
      exact Or.inr (mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩)
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

instance : Nonempty ParticularPointLarge := ⟨pplNone⟩

private lemma ppl_hyperconnected (U V : Set ParticularPointLarge)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  rcases hU with rfl | hUn
  · exact absurd hUne not_nonempty_empty
  rcases hV with rfl | hVn
  · exact absurd hVne not_nonempty_empty
  exact ⟨pplNone, hUn, hVn⟩

instance : FixedPointProperty ParticularPointLarge := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f pplNone).val with _ | a
  · exact ⟨pplNone, ParticularPointLarge.ext hval⟩
  · have hfn : f pplNone = pplSome a := ParticularPointLarge.ext hval
    have hopen0 : IsOpen ({pplNone} : Set ParticularPointLarge) := Or.inr (mem_singleton _)
    have hpre0 : IsOpen (f ⁻¹' {pplNone}) := hopen0.preimage hf
    have hno0 : f ⁻¹' {pplNone} = ∅ := by
      rcases hpre0 with hemp | hn
      · exact hemp
      · exfalso
        have : f pplNone = pplNone := hn
        rw [hfn] at this
        exact pplSome_ne_none a this
    refine ⟨pplSome a, ?_⟩
    rcases hval2 : (f (pplSome a)).val with _ | b
    · exfalso
      have hmem : pplSome a ∈ f ⁻¹' {pplNone} := ParticularPointLarge.ext hval2
      rw [hno0] at hmem
      exact hmem
    · have hf2 : f (pplSome a) = pplSome b := ParticularPointLarge.ext hval2
      by_cases hab : b = a
      · rw [hf2, hab]
      · exfalso
        have hopenb : IsOpen ({pplNone, pplSome b} : Set ParticularPointLarge) :=
          Or.inr (mem_insert _ _)
        have hpreb : IsOpen (f ⁻¹' {pplNone, pplSome b}) := hopenb.preimage hf
        rcases hpreb with hemp | hn
        · have hmem : pplSome a ∈ f ⁻¹' {pplNone, pplSome b} :=
            Or.inr (mem_singleton_iff.mpr hf2)
          rw [hemp] at hmem
          exact hmem
        · rcases hn with h1 | h1
          · change f pplNone = pplNone at h1
            rw [hfn] at h1
            exact pplSome_ne_none a h1
          · change f pplNone ∈ {pplSome b} at h1
            rw [hfn] at h1
            exact hab (pplSome_injective (mem_singleton_iff.mp h1)).symm

/-- The product of the real projective plane with `ParticularPointLarge`. -/
abbrev RP2PP : Type := RealProjectivePlane × ParticularPointLarge

private lemma rp2pp_fixedPointProperty : FixedPointProperty RP2PP := by
  have : T2Space RealProjectivePlane := RealProjectivePlane.t2Space
  have : FixedPointProperty RealProjectivePlane :=
    TopologyByExample.PolishSpaces.realProjectivePlane_fixedPointProperty
  exact fixedPointProperty_prod_of_hyperconnected ppl_hyperconnected

private lemma rp2pp_not_aspherical : ¬AsphericalSpace RP2PP :=
  not_asphericalSpace_prod_left TopologyByExample.CWManifolds.realProjectivePlane_not_aspherical

private lemma rp2pp_not_torsionFree : ¬TorsionFreeFundamentalGroupSpace RP2PP :=
  not_torsionFreeFundamentalGroupSpace_prod_left
    TopologyByExample.CWManifolds.realProjectivePlane_not_torsionFreeFundamentalGroup

private lemma rp2pp_not_lindelof : ¬LindelofSpace RP2PP := by
  intro h
  let U : Set (Set ℝ) → Set RP2PP := fun a ↦ univ ×ˢ {pplNone, pplSome a}
  have hUo : ∀ a, IsOpen (U a) := fun a ↦ isOpen_univ.prod (Or.inr (mem_insert _ _))
  have hcov : (univ : Set RP2PP) ⊆ ⋃ a, U a := by
    intro ⟨x, y⟩ _
    rcases hy : y.val with _ | a
    · have hyn : y = pplNone := ParticularPointLarge.ext hy
      rw [hyn]
      exact mem_iUnion.mpr ⟨natToBig 0, ⟨mem_univ _, mem_insert _ _⟩⟩
    · have hya : y = pplSome a := ParticularPointLarge.ext hy
      rw [hya]
      exact mem_iUnion.mpr ⟨a, ⟨mem_univ _, Or.inr rfl⟩⟩
  obtain ⟨t, htcnt, htcov⟩ := (isLindelof_univ (X := RP2PP)).elim_countable_subcover U hUo hcov
  have htot : (univ : Set (Set (Set ℝ))).Countable := by
    refine htcnt.mono fun a _ ↦ ?_
    have hmem := htcov (mem_univ (rp2Pt, pplSome a))
    simp only [mem_iUnion, exists_prop] at hmem
    obtain ⟨b, hbt, _, hb⟩ := hmem
    rcases hb with h1 | h1
    · exact absurd h1 (pplSome_ne_none a)
    · rw [pplSome_injective (mem_singleton_iff.mp h1)]; exact hbt
  exact not_countable_univ_big htot

private lemma rp2pp_not_hereditarilyLindelof : ¬HereditarilyLindelofSpace RP2PP :=
  fun _ ↦ rp2pp_not_lindelof inferInstance


/-! ### Solutions to 102 Open Problems -/

/-- Solution to TBE-OP-7800. -/
theorem tbeOp7800 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7800 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_metrizable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7801. -/
theorem tbeOp7801 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7801 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_metrizable⟩

/-- Solution to TBE-OP-7924. -/
theorem tbeOp7924 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7924 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_corsonCompact⟩

/-- Solution to TBE-OP-7925. -/
theorem tbeOp7925 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7925 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_corsonCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7929. -/
theorem tbeOp7929 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7929 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_completelyMetrizable⟩

/-- Solution to TBE-OP-7931. -/
theorem tbeOp7931 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7931 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_completelyMetrizable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7991. -/
theorem tbeOp7991 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7991 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_perfectlyNormal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-7994. -/
theorem tbeOp7994 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7994 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_perfectlyNormal⟩

/-- Solution to TBE-OP-8016. -/
theorem tbeOp8016 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8016 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_kc, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8020. -/
theorem tbeOp8020 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8020 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_kc⟩

/-- Solution to TBE-OP-8028. -/
theorem tbeOp8028 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8028 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_kcSquare, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8031. -/
theorem tbeOp8031 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8031 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_kcSquare⟩

/-- Solution to TBE-OP-8037. -/
theorem tbeOp8037 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8037 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_t2, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8040. -/
theorem tbeOp8040 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8040 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_t2⟩

/-- Solution to TBE-OP-8041. -/
theorem tbeOp8041 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8041 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_completelyRegular⟩

/-- Solution to TBE-OP-8045. -/
theorem tbeOp8045 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8045 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_completelyRegular, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8054. -/
theorem tbeOp8054 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8054 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_t25⟩

/-- Solution to TBE-OP-8058. -/
theorem tbeOp8058 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8058 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_t25⟩

/-- Solution to TBE-OP-8091. -/
theorem tbeOp8091 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8091 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_dyadic⟩

/-- Solution to TBE-OP-8092. -/
theorem tbeOp8092 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8092 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_dyadic, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8117. -/
theorem tbeOp8117 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8117 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_cwComplex⟩

/-- Solution to TBE-OP-8121. -/
theorem tbeOp8121 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8121 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_cwComplex, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8150. -/
theorem tbeOp8150 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8150 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_fullyNormal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8151. -/
theorem tbeOp8151 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8151 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_fullyNormal⟩

/-- Solution to TBE-OP-8246. -/
theorem tbeOp8246 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8246 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_regular, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8249. -/
theorem tbeOp8249 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8249 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_regular⟩

/-- Solution to TBE-OP-8255. -/
theorem tbeOp8255 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8255 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_funcHaus, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8258. -/
theorem tbeOp8258 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8258 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_funcHaus⟩

/-- Solution to TBE-OP-8359. -/
theorem tbeOp8359 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8359 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_t1, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8363. -/
theorem tbeOp8363 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8363 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_t1⟩

/-- Solution to TBE-OP-8370. -/
theorem tbeOp8370 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8370 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_us⟩

/-- Solution to TBE-OP-8372. -/
theorem tbeOp8372 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8372 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_us⟩

/-- Solution to TBE-OP-8574. -/
theorem tbeOp8574 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8574 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_submetrizable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8578. -/
theorem tbeOp8578 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8578 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_submetrizable⟩

/-- Solution to TBE-OP-8579. -/
theorem tbeOp8579 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8579 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_compact⟩

/-- Solution to TBE-OP-8583. -/
theorem tbeOp8583 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8583 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_compact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8752. -/
theorem tbeOp8752 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8752 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyParacompact⟩

/-- Solution to TBE-OP-8756. -/
theorem tbeOp8756 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8756 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyParacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8857. -/
theorem tbeOp8857 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8857 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_paracompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8861. -/
theorem tbeOp8861 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8861 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_paracompact⟩

/-- Solution to TBE-OP-8979. -/
theorem tbeOp8979 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8979 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyMetacompact⟩

/-- Solution to TBE-OP-8988. -/
theorem tbeOp8988 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8988 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyMetacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-8999. -/
theorem tbeOp8999 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8999 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_realcompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9000. -/
theorem tbeOp9000 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9000 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_secondCountable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9004. -/
theorem tbeOp9004 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9004 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_realcompact⟩

/-- Solution to TBE-OP-9005. -/
theorem tbeOp9005 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9005 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_secondCountable⟩

/-- Solution to TBE-OP-9033. -/
theorem tbeOp9033 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9033 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_metacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9037. -/
theorem tbeOp9037 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9037 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_metacompact⟩

/-- Solution to TBE-OP-9038. -/
theorem tbeOp9038 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9038 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyTight⟩

/-- Solution to TBE-OP-9041. -/
theorem tbeOp9041 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9041 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyTight, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9102. -/
theorem tbeOp9102 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9102 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sequential, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9105. -/
theorem tbeOp9105 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9105 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sequential⟩

/-- Solution to TBE-OP-9151. -/
theorem tbeOp9151 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9151 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_frechetUrysohn, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9158. -/
theorem tbeOp9158 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9158 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_frechetUrysohn⟩

/-- Solution to TBE-OP-9331. -/
theorem tbeOp9331 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9331 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sigmaLocallyFiniteBase, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9342. -/
theorem tbeOp9342 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9342 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sigmaLocallyFiniteBase⟩

/-- Solution to TBE-OP-9399. -/
theorem tbeOp9399 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9399 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_fullyT4, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9432. -/
theorem tbeOp9432 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9432 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_fullyT4⟩

/-- Solution to TBE-OP-9433. -/
theorem tbeOp9433 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9433 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_firstCountable⟩

/-- Solution to TBE-OP-9452. -/
theorem tbeOp9452 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9452 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_firstCountable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9490. -/
theorem tbeOp9490 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9490 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_semiregular, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9495. -/
theorem tbeOp9495 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9495 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_semiregular⟩

/-- Solution to TBE-OP-9646. -/
theorem tbeOp9646 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9646 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_hereditarilyParacompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9657. -/
theorem tbeOp9657 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9657 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_hereditarilyParacompact⟩

/-- Solution to TBE-OP-9702. -/
theorem tbeOp9702 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9702 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_countablyCompact⟩

/-- Solution to TBE-OP-9720. -/
theorem tbeOp9720 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9720 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_countablyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9795. -/
theorem tbeOp9795 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9795 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_lindelof, rp2pp_not_torsionFree⟩

/-- Solution to TBE-OP-9796. -/
theorem tbeOp9796 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9796 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_normal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9806. -/
theorem tbeOp9806 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9806 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_aspherical, rp2pp_not_lindelof⟩

/-- Solution to TBE-OP-9807. -/
theorem tbeOp9807 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9807 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_normal⟩

/-- Solution to TBE-OP-9913. -/
theorem tbeOp9913 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9913 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_completelyNormal⟩

/-- Solution to TBE-OP-9917. -/
theorem tbeOp9917 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9917 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_completelyNormal, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-9978. -/
theorem tbeOp9978 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9978 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_weaklyLocallyCompact⟩

/-- Solution to TBE-OP-9987. -/
theorem tbeOp9987 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9987 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_weaklyLocallyCompact⟩

/-- Solution to TBE-OP-10022. -/
theorem tbeOp10022 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10022 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_hereditarilySeparable, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10024. -/
theorem tbeOp10024 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10024 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sigmaCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10036. -/
theorem tbeOp10036 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10036 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_hereditarilySeparable⟩

/-- Solution to TBE-OP-10037. -/
theorem tbeOp10037 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10037 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sigmaCompact⟩

/-- Solution to TBE-OP-10089. -/
theorem tbeOp10089 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10089 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_sigmaLocallyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10117. -/
theorem tbeOp10117 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10117 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_sigmaLocallyCompact⟩

/-- Solution to TBE-OP-10220. -/
theorem tbeOp10220 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10220 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_limitPointCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10225. -/
theorem tbeOp10225 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10225 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_seqCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10231. -/
theorem tbeOp10231 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10231 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_limitPointCompact⟩

/-- Solution to TBE-OP-10233. -/
theorem tbeOp10233 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10233 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_seqCompact⟩

/-- Solution to TBE-OP-10317. -/
theorem tbeOp10317 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10317 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_hereditarilyLindelof, rp2pp_not_torsionFree⟩

/-- Solution to TBE-OP-10319. -/
theorem tbeOp10319 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10319 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_locallyRelativelyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10349. -/
theorem tbeOp10349 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10349 :=
  ⟨RP2PP, inferInstance, rp2pp_fixedPointProperty,
    rp2pp_not_aspherical, rp2pp_not_hereditarilyLindelof⟩

/-- Solution to TBE-OP-10351. -/
theorem tbeOp10351 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10351 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_locallyRelativelyCompact⟩

/-- Solution to TBE-OP-10482. -/
theorem tbeOp10482 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10482 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_locallyCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10491. -/
theorem tbeOp10491 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10491 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_locallyCompact⟩

/-- Solution to TBE-OP-10612. -/
theorem tbeOp10612 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10612 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_card_le_two_pow_c⟩

/-- Solution to TBE-OP-10613. -/
theorem tbeOp10613 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10613 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_coreCompact⟩

/-- Solution to TBE-OP-10621. -/
theorem tbeOp10621 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10621 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_card_le_two_pow_c, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10631. -/
theorem tbeOp10631 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10631 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_coreCompact, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10768. -/
theorem tbeOp10768 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10768 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_card_eq_c⟩

/-- Solution to TBE-OP-10773. -/
theorem tbeOp10773 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10773 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_card_eq_c, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-10851. -/
theorem tbeOp10851 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10851 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_torsionFree, rp2cpp_not_weight_le_c⟩

/-- Solution to TBE-OP-10873. -/
theorem tbeOp10873 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10873 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_weight_le_c⟩

/-- Solution to TBE-OP-11116. -/
theorem tbeOp11116 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11116 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_homogeneous, rp2cpp_not_torsionFree⟩

/-- Solution to TBE-OP-11131. -/
theorem tbeOp11131 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11131 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_homogeneous⟩

/-- Solution to TBE-OP-11132. -/
theorem tbeOp11132 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11132 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_aspherical, rp2cpp_not_cdh⟩

/-- Solution to TBE-OP-11143. -/
theorem tbeOp11143 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11143 :=
  ⟨RP2CPP, inferInstance, rp2cpp_fixedPointProperty,
    rp2cpp_not_cdh, rp2cpp_not_torsionFree⟩

end TopologyByExample.OpenProblems.Solutions.Batch33

end
end _Consolidated_002

-- Source: TbeOpBatch36.lean
section _Consolidated_003

/-!
# Batch 36: Alexandrov countable paracompactness and `I² × ParticularPointNat`

This module proves 6 open frontier problems. Four are recorded from this module (`TBE-OP-10935`,
`10936`, `11052` and `11056`); `TBE-OP-9604` and `10593` are alternative proofs of problems already
recorded from other proofs.
* `TBE-OP-9604` (disproved): every locally relatively compact Alexandrov-discrete space is countably
  paracompact (`countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact`).
* `TBE-OP-10593`, `TBE-OP-10935`, `TBE-OP-10936`, `TBE-OP-11052`, `TBE-OP-11056` (proved):
  `(I × I) × ParticularPointNat` has the fixed-point property, is arc connected and locally arc
  connected, and is neither countably metacompact, countably paracompact, semiregular, nor strongly
  connected.

This file was written by Antigravity (Google DeepMind's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter
open scoped Topology unitInterval

namespace TopologyByExample.OpenProblems.Solutions.Batch36

/-! ### Part 1: Disproof of TBE-OP-9604 -/

/-- Disproof of TBE-OP-9604: every locally relatively compact Alexandrov space is countably
paracompact. -/
theorem tbeOp9604 : ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9604 := by
  rintro ⟨X, _, hAlex, hLRC, hnotCP⟩
  exact hnotCP countablyParacompactSpace_of_alexandrovDiscrete_locallyRelativelyCompact

/-! ### Part 3: `(I × I) × ParticularPointNat` -/

/-- `Option ℕ` with the particular-point topology at `none`. -/
@[ext]
structure ParticularPointNat : Type where
  /-- Underlying `Option ℕ` point. -/
  val : Option ℕ

private def ppnNone : ParticularPointNat := ⟨none⟩
private def ppnSome (n : ℕ) : ParticularPointNat := ⟨some n⟩

private lemma ppnSome_injective : Function.Injective ppnSome := fun _ _ h ↦
  Option.some.inj (congrArg ParticularPointNat.val h)

private lemma ppnSome_ne_none (n : ℕ) : ppnSome n ≠ ppnNone := fun h ↦
  Option.some_ne_none n (congrArg ParticularPointNat.val h)

instance : TopologicalSpace ParticularPointNat where
  IsOpen U := U = ∅ ∨ (⟨none⟩ : ParticularPointNat) ∈ U
  isOpen_univ := Or.inr (mem_univ _)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hUn
    · exact Or.inl (empty_inter _)
    rcases hV with rfl | hVn
    · exact Or.inl (inter_empty _)
    exact Or.inr ⟨hUn, hVn⟩
  isOpen_sUnion S hS := by
    by_cases hne : ∃ U ∈ S, U.Nonempty
    · obtain ⟨U₀, hU₀S, x, hxU₀⟩ := hne
      rcases hS U₀ hU₀S with rfl | hU₀n
      · exact hxU₀.elim
      exact Or.inr (mem_sUnion.mpr ⟨U₀, hU₀S, hU₀n⟩)
    · refine Or.inl ?_
      ext x
      simp only [mem_sUnion, mem_empty_iff_false, iff_false, not_exists, not_and]
      intro U hUS hxU
      exact hne ⟨U, hUS, x, hxU⟩

private lemma ppn_hyperconnected (U V : Set ParticularPointNat)
    (hU : IsOpen U) (hV : IsOpen V) (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  rcases hU with rfl | hUn
  · exact absurd hUne not_nonempty_empty
  rcases hV with rfl | hVn
  · exact absurd hVne not_nonempty_empty
  exact ⟨ppnNone, hUn, hVn⟩

private lemma ppn_fpp : FixedPointProperty ParticularPointNat := by
  refine ⟨fun f hf ↦ ?_⟩
  rcases hval : (f ppnNone).val with _ | a
  · exact ⟨ppnNone, ParticularPointNat.ext hval⟩
  · have hfn : f ppnNone = ppnSome a := ParticularPointNat.ext hval
    have hopen0 : IsOpen ({ppnNone} : Set ParticularPointNat) := Or.inr (mem_singleton _)
    have hpre0 : IsOpen (f ⁻¹' {ppnNone}) := hopen0.preimage hf
    have hno0 : f ⁻¹' {ppnNone} = ∅ := by
      rcases hpre0 with hemp | hn
      · exact hemp
      · exfalso
        have : f ppnNone = ppnNone := hn
        rw [hfn] at this
        exact ppnSome_ne_none a this
    refine ⟨ppnSome a, ?_⟩
    rcases hval2 : (f (ppnSome a)).val with _ | b
    · exfalso
      have hmem : ppnSome a ∈ f ⁻¹' {ppnNone} := ParticularPointNat.ext hval2
      rw [hno0] at hmem
      exact hmem
    · have hf2 : f (ppnSome a) = ppnSome b := ParticularPointNat.ext hval2
      by_cases hab : b = a
      · rw [hf2, hab]
      · exfalso
        have hopenb : IsOpen ({ppnNone, ppnSome b} : Set ParticularPointNat) :=
          Or.inr (mem_insert _ _)
        have hpreb : IsOpen (f ⁻¹' {ppnNone, ppnSome b}) := hopenb.preimage hf
        rcases hpreb with hemp | hn
        · have hmem : ppnSome a ∈ f ⁻¹' {ppnNone, ppnSome b} :=
            Or.inr (mem_singleton_iff.mpr hf2)
          rw [hemp] at hmem
          exact hmem
        · rcases hn with h1 | h1
          · change f ppnNone = ppnNone at h1
            rw [hfn] at h1
            exact ppnSome_ne_none a h1
          · change f ppnNone ∈ {ppnSome b} at h1
            rw [hfn] at h1
            exact hab (ppnSome_injective (mem_singleton_iff.mp h1)).symm

/-- The product `(I × I) × ParticularPointNat`. -/
abbrev SqPPN : Type := (I × I) × ParticularPointNat

private lemma sqppn_fpp : FixedPointProperty SqPPN := by
  have hX : FixedPointProperty (I × I) := unitInterval_sq_fixedPointProperty
  refine ⟨fun f hf ↦ ?_⟩
  have hconst : ∀ x y₁ y₂, (f (x, y₁)).1 = (f (x, y₂)).1 := fun x y₁ y₂ ↦ by
    by_contra hne
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hdisj⟩ := t2_separation hne
    have hg : Continuous (fun y : ParticularPointNat ↦ (f (x, y)).1) :=
      continuous_fst.comp (hf.comp (continuous_const.prodMk continuous_id))
    obtain ⟨y, hyU, hyV⟩ := ppn_hyperconnected _ _ (hUo.preimage hg) (hVo.preimage hg)
      ⟨y₁, h1U⟩ ⟨y₂, h2V⟩
    exact Set.disjoint_left.mp hdisj hyU hyV
  obtain ⟨x₀, hx₀⟩ := hX.out (fun x ↦ (f (x, ppnNone)).1)
    (continuous_fst.comp (hf.comp (continuous_id.prodMk continuous_const)))
  obtain ⟨y₁, hy₁⟩ := ppn_fpp.out (fun y ↦ (f (x₀, y)).2)
    (continuous_snd.comp (hf.comp (continuous_const.prodMk continuous_id)))
  refine ⟨(x₀, y₁), Prod.ext ?_ hy₁⟩
  calc (f (x₀, y₁)).1 = (f (x₀, ppnNone)).1 := hconst x₀ y₁ ppnNone
    _ = x₀ := hx₀

private lemma sqppn_mem_none_of_isOpen {W : Set SqPPN} (hW : IsOpen W)
    {x : I × I} {y : ParticularPointNat} (hxy : (x, y) ∈ W) :
    (x, ppnNone) ∈ W := by
  rw [isOpen_prod_iff] at hW
  obtain ⟨A, B, _, hBo, hxA, hyB, hAB⟩ := hW x y hxy
  rcases hBo with rfl | hnB
  · exact hyB.elim
  · exact hAB ⟨hxA, hnB⟩

private lemma sqppn_not_countablyMetacompact : ¬CountablyMetacompactSpace SqPPN := by
  intro h
  let U : ℕ → Set SqPPN := fun n ↦ univ ×ˢ {ppnNone, ppnSome n}
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ isOpen_univ.prod (Or.inr (mem_insert _ _))
  have hcov : ⋃₀ range U = univ := by
    ext ⟨x, y⟩
    simp only [mem_sUnion, mem_range, mem_univ, iff_true]
    rcases hy : y.val with _ | n
    · have hyn : y = ppnNone := ParticularPointNat.ext hy
      rw [hyn]
      exact ⟨U 0, ⟨0, rfl⟩, ⟨mem_univ _, mem_insert _ _⟩⟩
    · have hyn : y = ppnSome n := ParticularPointNat.ext hy
      rw [hyn]
      exact ⟨U n, ⟨n, rfl⟩, ⟨mem_univ _, Or.inr rfl⟩⟩
  obtain ⟨V, hVo, hVcov, hVpf, hVref⟩ := h.pointFinite_refinement (range U) (countable_range U)
    (by rintro _ ⟨n, rfl⟩; exact hUo n) hcov
  have hpick : ∀ k : ℕ, ∃ v : V, (((0, 0) : I × I), ppnSome k) ∈ v.val := by
    intro k
    have hxk : (((0, 0) : I × I), ppnSome k) ∈ ⋃₀ V := by rw [hVcov]; exact mem_univ _
    obtain ⟨v, hvV, hkv⟩ := mem_sUnion.mp hxk
    exact ⟨⟨v, hvV⟩, hkv⟩
  choose v hv using hpick
  have hv_inj : Function.Injective v := by
    intro j k hjk
    obtain ⟨u, ⟨n, rfl⟩, hvu⟩ := hVref (v j).val (v j).property
    have hj : ppnSome j ∈ ({ppnNone, ppnSome n} : Set ParticularPointNat) := (hvu (hv j)).2
    have hk : ppnSome k ∈ ({ppnNone, ppnSome n} : Set ParticularPointNat) :=
      (hvu (hjk ▸ hv k)).2
    rcases hj with h1 | h1
    · exact absurd h1 (ppnSome_ne_none j)
    rcases hk with h2 | h2
    · exact absurd h2 (ppnSome_ne_none k)
    exact (ppnSome_injective (mem_singleton_iff.mp h1)).trans
      (ppnSome_injective (mem_singleton_iff.mp h2)).symm
  have hnone_mem : ∀ k : ℕ, (((0, 0) : I × I), ppnNone) ∈ (v k).val := fun k ↦
    sqppn_mem_none_of_isOpen (hVo (v k).val (v k).property) (hv k)
  have hinf : Set.Infinite {w : V | (((0, 0) : I × I), ppnNone) ∈ (w : Set SqPPN)} :=
    (infinite_range_of_injective hv_inj).mono (by rintro _ ⟨k, rfl⟩; exact hnone_mem k)
  exact hinf (hVpf ((0, 0), ppnNone))

private lemma sqppn_not_countablyParacompact : ¬CountablyParacompactSpace SqPPN :=
  fun _ ↦ sqppn_not_countablyMetacompact inferInstance

private lemma sqppn_not_semiregular : ¬SemiregularSpace SqPPN := by
  intro h
  let U : Set SqPPN := univ ×ˢ ({ppnNone} : Set ParticularPointNat)
  have hUo : IsOpen U := isOpen_univ.prod (Or.inr (mem_singleton _))
  have hxU : (((0, 0) : I × I), ppnNone) ∈ U := ⟨mem_univ _, rfl⟩
  obtain ⟨W, hWreg, hxW, hWU⟩ := h.isTopologicalBasis.exists_subset_of_mem_open hxU hUo
  change interior (closure W) = W at hWreg
  have hWo : IsOpen W := by rw [← hWreg]; exact isOpen_interior
  rw [isOpen_prod_iff] at hWo
  obtain ⟨A, B, hAo, hBo, hxA, hnB, hAB⟩ := hWo (0, 0) ppnNone hxW
  have hBdense : closure B = univ := by
    ext y
    simp only [mem_closure_iff, mem_univ, iff_true]
    intro O hOo hyO
    exact ppn_hyperconnected O B hOo hBo ⟨y, hyO⟩ ⟨ppnNone, hnB⟩
  have hsub : A ×ˢ (univ : Set ParticularPointNat) ⊆ closure W := by
    rw [← hBdense]
    calc A ×ˢ closure B ⊆ closure A ×ˢ closure B := prod_mono subset_closure subset_rfl
      _ = closure (A ×ˢ B) := closure_prod_eq.symm
      _ ⊆ closure W := closure_mono hAB
  have hint : A ×ˢ (univ : Set ParticularPointNat) ⊆ W := by
    rw [← hWreg]
    exact interior_maximal hsub (hAo.prod isOpen_univ)
  have hbad : (((0, 0) : I × I), ppnSome 0) ∈ U := hWU (hint ⟨hxA, mem_univ _⟩)
  exact ppnSome_ne_none 0 (mem_singleton_iff.mp hbad.2)

private lemma sqppn_not_stronglyConnected : ¬StronglyConnectedSpace SqPPN := by
  intro h
  let f : C(SqPPN, ℝ) := ⟨fun p ↦ (p.1.1 : ℝ),
    continuous_subtypeVal.comp (continuous_fst.comp continuous_fst)⟩
  have heq := h.apply_eq_apply f ((0, 0), ppnNone) ((1, 0), ppnNone)
  change (0 : ℝ) = (1 : ℝ) at heq
  exact zero_ne_one heq

/-- Continuous path in `ParticularPointNat` taking arbitrary endpoints and `ppnNone` on `(0, 1)`. -/
private lemma continuous_ppnBridge (y₁ y₂ : ParticularPointNat) :
    Continuous (fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) := by
  rw [continuous_def]
  intro U hUo
  rcases hUo with rfl | hnU
  · exact isOpen_empty
  · have hsub : ∀ t : I, t ≠ 0 → t ≠ 1 →
        (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ∈ U := by
      intro t h0 h1
      simp only [h0, h1, ↓reduceIte]
      exact hnU
    have hcl : IsClosed
        ((fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ⁻¹' U)ᶜ := by
      have hfin : ((fun t : I ↦ if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ⁻¹' U)ᶜ ⊆
          {(0 : I), (1 : I)} := by
        intro t ht
        by_contra hnot
        simp only [mem_insert_iff, mem_singleton_iff, not_or] at hnot
        exact ht (hsub t hnot.1 hnot.2)
      exact ((finite_singleton (1 : I)).insert 0).subset hfin |>.isClosed
    exact isClosed_compl_iff.mp hcl

/-- Given a nonempty open rectangle `B = S₁ ×ˢ S₂` in `I × I` where `S₁, S₂` are convex intervals
with `a < b` in `S₁` and `c < d` in `S₂`, any point `p ∈ B` lies on a continuous loop
`γ : I → I × I` staying in `B` with `γ 0 = γ 1 = p` and `γ` injective on `[0, 1)`. -/
private lemma exists_inj_loop_in_box {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (ha0 : 0 ≤ a) (hb1 : b ≤ 1) (hc0 : 0 ≤ c) (hd1 : d ≤ 1)
    {p : I × I} (hp1 : a ≤ p.1.val ∧ p.1.val ≤ b) (hp2 : c ≤ p.2.val ∧ p.2.val ≤ d) :
    ∃ γ : Path p p,
      (∀ t : I, a ≤ (γ t).1.val ∧ (γ t).1.val ≤ b ∧ c ≤ (γ t).2.val ∧ (γ t).2.val ≤ d) ∧
      (∀ s t : I, s < 1 → t < 1 → γ s = γ t → s = t) := by
  -- Pick a second point `q` and third point `r` forming a nondegenerate triangle `(p, q, r)`
  -- inside `[a, b] × [c, d]`:
  let x1 : ℝ := if p.1.val - a ≥ b - p.1.val then a else b
  let y1 : ℝ := if p.2.val - c ≥ d - p.2.val then c else d
  have hx1_mem : a ≤ x1 ∧ x1 ≤ b := by
    dsimp [x1]; split_ifs <;> constructor <;> linarith
  have hy1_mem : c ≤ y1 ∧ y1 ≤ d := by
    dsimp [y1]; split_ifs <;> constructor <;> linarith
  have hx1_ne : x1 ≠ p.1.val := by
    dsimp [x1]; split_ifs <;> linarith
  have hy1_ne : y1 ≠ p.2.val := by
    dsimp [y1]; split_ifs <;> linarith
  -- Triangle vertices in `ℝ × ℝ`: `P = (p.1, p.2)`, `Q = (x1, p.2)`, `R = (x1, y1)`!
  -- Edge 1 (t ∈ [0, 1/3]): P → Q:  `(p.1 + 3t(x1 - p.1), p.2)`
  -- Edge 2 (t ∈ [1/3, 2/3]): Q → R: `(x1, p.2 + (3t - 1)(y1 - p.2))`
  -- Edge 3 (t ∈ [2/3, 1]): R → P: `(x1 + (3t - 2)(p.1 - x1), y1 + (3t - 2)(p.2 - y1))`
  let fx : ℝ → ℝ := fun t ↦
    if t ≤ 1 / 3 then p.1.val + (3 * t) * (x1 - p.1.val)
    else if t ≤ 2 / 3 then x1
    else x1 + (3 * t - 2) * (p.1.val - x1)
  let fy : ℝ → ℝ := fun t ↦
    if t ≤ 1 / 3 then p.2.val
    else if t ≤ 2 / 3 then p.2.val + (3 * t - 1) * (y1 - p.2.val)
    else y1 + (3 * t - 2) * (p.2.val - y1)
  have hfx_bounds : ∀ t : I, a ≤ fx t.val ∧ fx t.val ≤ b := fun t ↦ by
    have ht0 : 0 ≤ t.val := t.property.1
    have ht1 : t.val ≤ 1 := t.property.2
    dsimp [fx]
    split_ifs with h1 h2
    · constructor <;> nlinarith
    · exact hx1_mem
    · constructor <;> nlinarith
  have hfy_bounds : ∀ t : I, c ≤ fy t.val ∧ fy t.val ≤ d := fun t ↦ by
    have ht0 : 0 ≤ t.val := t.property.1
    have ht1 : t.val ≤ 1 := t.property.2
    dsimp [fy]
    split_ifs with h1 h2
    · exact hp2
    · constructor <;> nlinarith
    · constructor <;> nlinarith
  have hfx_cont : Continuous fx := by
    have hc1 : Continuous (fun t : ℝ ↦ p.1.val + (3 * t) * (x1 - p.1.val)) := by fun_prop
    have hc2 : Continuous (fun _ : ℝ ↦ x1) := continuous_const
    have hc3 : Continuous (fun t : ℝ ↦ x1 + (3 * t - 2) * (p.1.val - x1)) := by fun_prop
    have h23 : Continuous (fun t : ℝ ↦
        if t ≤ 2 / 3 then x1 else x1 + (3 * t - 2) * (p.1.val - x1)) :=
      hc2.if_le hc3 continuous_id continuous_const (fun t ht ↦ by rw [ht]; ring)
    exact hc1.if_le h23 continuous_id continuous_const (fun t ht ↦ by
      rw [ht]; simp only [show (1 / 3 : ℝ) ≤ 2 / 3 by norm_num, ↓reduceIte]; ring)
  have hfy_cont : Continuous fy := by
    have hc1 : Continuous (fun _ : ℝ ↦ p.2.val) := continuous_const
    have hc2 : Continuous (fun t : ℝ ↦ p.2.val + (3 * t - 1) * (y1 - p.2.val)) := by fun_prop
    have hc3 : Continuous (fun t : ℝ ↦ y1 + (3 * t - 2) * (p.2.val - y1)) := by fun_prop
    have h23 : Continuous (fun t : ℝ ↦
        if t ≤ 2 / 3 then p.2.val + (3 * t - 1) * (y1 - p.2.val)
        else y1 + (3 * t - 2) * (p.2.val - y1)) :=
      hc2.if_le hc3 continuous_id continuous_const (fun t ht ↦ by rw [ht]; ring)
    exact hc1.if_le h23 continuous_id continuous_const (fun t ht ↦ by
      rw [ht]; simp only [show (1 / 3 : ℝ) ≤ 2 / 3 by norm_num, ↓reduceIte]; ring)
  let γ : Path p p := {
    toFun := fun t ↦
      (⟨fx t.val, le_trans ha0 (hfx_bounds t).1, le_trans (hfx_bounds t).2 hb1⟩,
       ⟨fy t.val, le_trans hc0 (hfy_bounds t).1, le_trans (hfy_bounds t).2 hd1⟩)
    continuous_toFun := by
      refine Continuous.prodMk ?_ ?_
      · exact (hfx_cont.comp continuous_subtypeVal).subtype_mk _
      · exact (hfy_cont.comp continuous_subtypeVal).subtype_mk _
    source' := by
      ext
      · change fx 0 = p.1.val
        simp [fx]
      · change fy 0 = p.2.val
        simp [fy]
    target' := by
      ext
      · change fx 1 = p.1.val
        simp only [fx, show ¬((1 : ℝ) ≤ 1 / 3) by norm_num, show ¬((1 : ℝ) ≤ 2 / 3) by norm_num,
          ↓reduceIte]
        ring
      · change fy 1 = p.2.val
        simp only [fy, show ¬((1 : ℝ) ≤ 1 / 3) by norm_num, show ¬((1 : ℝ) ≤ 2 / 3) by norm_num,
          ↓reduceIte]
        ring
  }
  refine ⟨γ, fun t ↦ ⟨(hfx_bounds t).1, (hfx_bounds t).2, (hfy_bounds t).1, (hfy_bounds t).2⟩, ?_⟩
  intro s t hs1 ht1 heq
  have h1 : fx s.val = fx t.val := congrArg (fun q : I × I ↦ q.1.val) heq
  have h2 : fy s.val = fy t.val := congrArg (fun q : I × I ↦ q.2.val) heq
  have hs0 : 0 ≤ s.val := s.property.1
  have ht0 : 0 ≤ t.val := t.property.1
  have hs_lt : s.val < 1 := hs1
  have ht_lt : t.val < 1 := ht1
  have hst : s.val = t.val := by
    dsimp [fx, fy] at h1 h2
    split_ifs at h1 h2 with h1s h2s h1t h2t h1t' h2t'
    all_goals first
      | (have hmul : (3 * s.val) * (x1 - p.1.val) = (3 * t.val) * (x1 - p.1.val) := by linarith
         have := mul_right_cancel₀ (sub_ne_zero.mpr hx1_ne) hmul
         linarith)
      | (have hmul : (3 * s.val - 1) * (y1 - p.2.val) = (3 * t.val - 1) * (y1 - p.2.val) := by
           linarith
         have := mul_right_cancel₀ (sub_ne_zero.mpr hy1_ne) hmul
         linarith)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 1) * (y1 - p.2.val) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h))
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 1) * (y1 - p.2.val) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h))
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 3) * (p.2.val - y1) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 3) * (p.2.val - y1) = 0)
         rcases this with h | h
         · linarith
         · exact hy1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * s.val - 2) * (p.1.val - x1) = 0)
         rcases this with h | h
         · linarith
         · exact hx1_ne (sub_eq_zero.mp h).symm)
      | (exfalso; have := mul_eq_zero.mp (by linarith : (3 * t.val - 2) * (p.1.val - x1) = 0)
         rcases this with h | h
         · linarith
         · exact hx1_ne (sub_eq_zero.mp h).symm)
  exact Subtype.ext hst

private lemma injectivelyPathConnected_box_prod {A : Set (I × I)} {B : Set ParticularPointNat}
    {a b c d : ℝ} (hab : a < b) (hcd : c < d)
    (ha0 : 0 ≤ a) (hb1 : b ≤ 1) (hc0 : 0 ≤ c) (hd1 : d ≤ 1)
    (hAbox : ∀ x : I × I, a ≤ x.1.val → x.1.val ≤ b → c ≤ x.2.val → x.2.val ≤ d → x ∈ A)
    (hAsub : ∀ x ∈ A, a ≤ x.1.val ∧ x.1.val ≤ b ∧ c ≤ x.2.val ∧ x.2.val ≤ d)
    (hnB : ppnNone ∈ B) :
    InjectivelyPathConnectedSpace ((A ×ˢ B : Set SqPPN)) := by
  refine ⟨fun ⟨⟨p₁, y₁⟩, hp₁A, hy₁B⟩ ⟨⟨p₂, y₂⟩, hp₂A, hy₂B⟩ hne ↦ ?_⟩
  have hbridge_cont := continuous_ppnBridge y₁ y₂
  have hbridge_mem : ∀ t : I,
      (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) ∈ B := fun t ↦ by
    split_ifs <;> assumption
  by_cases hp : p₁ = p₂
  · subst hp
    have hyne : y₁ ≠ y₂ := fun h ↦ hne (Subtype.ext (Prod.ext rfl h))
    obtain ⟨γ, hγbox, hγinj⟩ := exists_inj_loop_in_box hab hcd ha0 hb1 hc0 hd1
      ⟨(hAsub p₁ hp₁A).1, (hAsub p₁ hp₁A).2.1⟩ ⟨(hAsub p₁ hp₁A).2.2.1, (hAsub p₁ hp₁A).2.2.2⟩
    refine ⟨{
      toFun := fun t ↦ ⟨(γ t, if t = 0 then y₁ else if t = 1 then y₂ else ppnNone),
        hAbox (γ t) (hγbox t).1 (hγbox t).2.1 (hγbox t).2.2.1 (hγbox t).2.2.2, hbridge_mem t⟩
      continuous_toFun := (γ.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext γ.source (by simp))
      target' := Subtype.ext (Prod.ext γ.target (by simp))
    }, ?_⟩
    intro s t heq
    have h1 : γ s = γ t := congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.1) heq
    have h2 : (if s = 0 then y₁ else if s = 1 then y₂ else ppnNone) =
        (if t = 0 then y₁ else if t = 1 then y₂ else ppnNone) :=
      congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.2) heq
    by_cases hs1 : s = 1
    · by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · have ht_lt : t < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))
        have h0_lt : (0 : I) < 1 := zero_lt_one
        have hγ0t : γ 0 = γ t :=
          γ.source.trans (γ.target.symm.trans ((congrArg γ hs1.symm).trans h1))
        have ht0 : (0 : I) = t := hγinj 0 t h0_lt ht_lt hγ0t
        subst hs1
        rw [← ht0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2.symm hyne
    · by_cases ht1 : t = 1
      · have hs_lt : s < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h)))
        have h0_lt : (0 : I) < 1 := zero_lt_one
        have hγs0 : γ s = γ 0 :=
          h1.trans ((congrArg γ ht1).trans (γ.target.trans γ.source.symm))
        have hs0 : s = 0 := hγinj s 0 hs_lt h0_lt hγs0
        subst ht1
        rw [hs0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2 hyne
      · exact hγinj s t
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))))
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))) h1
  · -- Straight-line segment in `I × I` from `p₁` to `p₂`!
    let seg : Path p₁ p₂ := {
      toFun := fun t ↦
        (⟨(1 - t.val) * p₁.1.val + t.val * p₂.1.val,
          by nlinarith [t.property.1, t.property.2, p₁.1.property.1, p₂.1.property.1],
          by nlinarith [t.property.1, t.property.2, p₁.1.property.2, p₂.1.property.2]⟩,
         ⟨(1 - t.val) * p₁.2.val + t.val * p₂.2.val,
          by nlinarith [t.property.1, t.property.2, p₁.2.property.1, p₂.2.property.1],
          by nlinarith [t.property.1, t.property.2, p₁.2.property.2, p₂.2.property.2]⟩)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      source' := by ext <;> simp
      target' := by ext <;> simp
    }
    have hseg_mem : ∀ t : I, seg t ∈ A := fun t ↦ by
      have hp1 := hAsub p₁ hp₁A
      have hp2 := hAsub p₂ hp₂A
      exact hAbox (seg t)
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.1, hp2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.1, hp2.2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.2.1, hp2.2.2.1])
        (by dsimp [seg]; nlinarith [t.property.1, t.property.2, hp1.2.2.2, hp2.2.2.2])
    have hseg_inj : Function.Injective seg := by
      intro s t heq
      have h1 : (1 - s.val) * p₁.1.val + s.val * p₂.1.val =
          (1 - t.val) * p₁.1.val + t.val * p₂.1.val :=
        congrArg (fun q : I × I ↦ q.1.val) heq
      have h2 : (1 - s.val) * p₁.2.val + s.val * p₂.2.val =
          (1 - t.val) * p₁.2.val + t.val * p₂.2.val :=
        congrArg (fun q : I × I ↦ q.2.val) heq
      by_cases h1ne : p₂.1.val ≠ p₁.1.val
      · have : (s.val - t.val) * (p₂.1.val - p₁.1.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h1ne
      · push Not at h1ne
        have h2ne : p₂.2.val ≠ p₁.2.val := fun h2eq ↦
          hp (Prod.ext (Subtype.ext h1ne.symm) (Subtype.ext h2eq.symm))
        have : (s.val - t.val) * (p₂.2.val - p₁.2.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h2ne
    refine ⟨{
      toFun := fun t ↦ ⟨(seg t, if t = 0 then y₁ else if t = 1 then y₂ else ppnNone),
        hseg_mem t, hbridge_mem t⟩
      continuous_toFun := (seg.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext seg.source (by simp))
      target' := Subtype.ext (Prod.ext seg.target (by simp))
    }, fun s t heq ↦ hseg_inj (congrArg (fun z : (A ×ˢ B : Set SqPPN) ↦ z.val.1) heq)⟩

private lemma sqppn_injectivelyPathConnected : InjectivelyPathConnectedSpace SqPPN := by
  have h : InjectivelyPathConnectedSpace
      (((univ : Set (I × I)) ×ˢ (univ : Set ParticularPointNat) : Set SqPPN)) :=
    injectivelyPathConnected_box_prod (a := 0) (b := 1) (c := 0) (d := 1) zero_lt_one zero_lt_one
      le_rfl le_rfl le_rfl le_rfl (fun _ _ _ _ _ ↦ mem_univ _)
      (fun x _ ↦ ⟨x.1.property.1, x.1.property.2, x.2.property.1, x.2.property.2⟩) (mem_univ _)
  have heq : ((univ : Set (I × I)) ×ˢ (univ : Set ParticularPointNat) : Set SqPPN) = univ :=
    univ_prod_univ
  exact injectivelyPathConnectedSpace_of_homeomorph
    ((Homeomorph.setCongr heq).trans (Homeomorph.Set.univ SqPPN)) h

private lemma sqppn_locallyInjectivelyPathConnected : LocallyInjectivelyPathConnectedSpace SqPPN
    := by
  refine ⟨fun ⟨p, y⟩ U hUo hmem ↦ ?_⟩
  rw [isOpen_prod_iff] at hUo
  obtain ⟨A, B, hAo, hBo, hpA, hyB, hAB⟩ := hUo p y hmem
  have hnB : ppnNone ∈ B := by
    rcases hBo with rfl | hn
    · exact hyB.elim
    · exact hn
  rw [isOpen_prod_iff] at hAo
  obtain ⟨A₁, A₂, hA₁o, hA₂o, hp1, hp2, hA₁₂⟩ := hAo p.1 p.2 hpA
  obtain ⟨ε₁, hε₁, hball₁⟩ := Metric.isOpen_iff.mp hA₁o p.1 hp1
  obtain ⟨ε₂, hε₂, hball₂⟩ := Metric.isOpen_iff.mp hA₂o p.2 hp2
  let S₁ : Set I := {x : I | p.1.val - ε₁ / 2 < x.val ∧ x.val < p.1.val + ε₁ / 2}
  let S₂ : Set I := {x : I | p.2.val - ε₂ / 2 < x.val ∧ x.val < p.2.val + ε₂ / 2}
  have hS₁o : IsOpen S₁ :=
    (isOpen_Ioo.preimage continuous_subtypeVal)
  have hS₂o : IsOpen S₂ :=
    (isOpen_Ioo.preimage continuous_subtypeVal)
  have hpS₁ : p.1 ∈ S₁ := ⟨by linarith, by linarith⟩
  have hpS₂ : p.2 ∈ S₂ := ⟨by linarith, by linarith⟩
  have hS₁sub : S₁ ⊆ A₁ := fun x hx ↦ hball₁ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [hx.1, hx.2])
  have hS₂sub : S₂ ⊆ A₂ := fun x hx ↦ hball₂ (by
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    constructor <;> linarith [hx.1, hx.2])
  --Wait: `S₁ ×ˢ S₂` is open and convex, and we can use `injectivelyPathConnected_box_prod` on ANY
  -- open box?
  -- No, `injectivelyPathConnected_box_prod` needs a CLOSED box `[a', b'] × [c', d'] ⊆ S₁ ×ˢ S₂` for
  -- each pair!
  -- Even simpler: for any two points `q₁, q₂ ∈ S₁ ×ˢ S₂`, if `q₁ ≠ q₂` use straight segment;
  -- if `q₁ = q₂`, pick a tiny closed box `[a', b'] × [c', d'] ⊆ S₁ ×ˢ S₂` containing `q₁`!
  refine ⟨(S₁ ×ˢ S₂) ×ˢ B, (hS₁o.prod hS₂o).prod hBo, ⟨⟨hpS₁, hpS₂⟩, hyB⟩,
    fun z hz ↦ hAB ⟨hA₁₂ ⟨hS₁sub hz.1.1, hS₂sub hz.1.2⟩, hz.2⟩, ?_⟩
  refine ⟨fun ⟨⟨q₁, z₁⟩, ⟨hq11, hq12⟩, hz₁B⟩ ⟨⟨q₂, z₂⟩, ⟨hq21, hq22⟩, hz₂B⟩ hne ↦ ?_⟩
  have hbridge_cont := continuous_ppnBridge z₁ z₂
  have hbridge_mem : ∀ t : I,
      (if t = 0 then z₁ else if t = 1 then z₂ else ppnNone) ∈ B := fun t ↦ by
    split_ifs <;> assumption
  by_cases hq : q₁ = q₂
  · subst hq
    have hzne : z₁ ≠ z₂ := fun h ↦ hne (Subtype.ext (Prod.ext rfl h))
    -- Pick a tiny closed box inside `S₁ ×ˢ S₂` containing `q₁`:
    let δ₁ : ℝ := min (q₁.1.val - (p.1.val - ε₁ / 2)) ((p.1.val + ε₁ / 2) - q₁.1.val) / 2
    let δ₂ : ℝ := min (q₁.2.val - (p.2.val - ε₂ / 2)) ((p.2.val + ε₂ / 2) - q₁.2.val) / 2
    have hδ₁ : 0 < δ₁ := by
      dsimp [δ₁]; apply half_pos; exact lt_min (by linarith [hq11.1]) (by linarith [hq11.2])
    have hδ₂ : 0 < δ₂ := by
      dsimp [δ₂]; apply half_pos; exact lt_min (by linarith [hq12.1]) (by linarith [hq12.2])
    let a' : ℝ := max 0 (q₁.1.val - δ₁)
    let b' : ℝ := min 1 (q₁.1.val + δ₁)
    let c' : ℝ := max 0 (q₁.2.val - δ₂)
    let d' : ℝ := min 1 (q₁.2.val + δ₂)
    have ha'b' : a' < b' := by
      dsimp [a', b']; simp only [max_lt_iff, lt_min_iff]
      have h0 : (0 : ℝ) ≤ q₁.1.val := q₁.1.property.1
      have h1 : q₁.1.val ≤ (1 : ℝ) := q₁.1.property.2
      exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    have hc'd' : c' < d' := by
      dsimp [c', d']; simp only [max_lt_iff, lt_min_iff]
      have h0 : (0 : ℝ) ≤ q₁.2.val := q₁.2.property.1
      have h1 : q₁.2.val ≤ (1 : ℝ) := q₁.2.property.2
      exact ⟨⟨zero_lt_one, by linarith⟩, ⟨by linarith, by linarith⟩⟩
    obtain ⟨γ, hγbox, hγinj⟩ := exists_inj_loop_in_box ha'b' hc'd'
      (le_max_left _ _) (min_le_left _ _) (le_max_left _ _) (min_le_left _ _)
      ⟨max_le q₁.1.property.1 (by linarith), le_min q₁.1.property.2 (by linarith)⟩
      ⟨max_le q₁.2.property.1 (by linarith), le_min q₁.2.property.2 (by linarith)⟩
    have hγmem : ∀ t : I, γ t ∈ S₁ ×ˢ S₂ := fun t ↦ by
      have hb := hγbox t
      have hδ1l : δ₁ ≤ (q₁.1.val - (p.1.val - ε₁ / 2)) / 2 :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
      have hδ1r : δ₁ ≤ ((p.1.val + ε₁ / 2) - q₁.1.val) / 2 :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
      have hδ2l : δ₂ ≤ (q₁.2.val - (p.2.val - ε₂ / 2)) / 2 :=
        div_le_div_of_nonneg_right (min_le_left _ _) (by norm_num)
      have hδ2r : δ₂ ≤ ((p.2.val + ε₂ / 2) - q₁.2.val) / 2 :=
        div_le_div_of_nonneg_right (min_le_right _ _) (by norm_num)
      refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
      · linarith [le_max_right (0 : ℝ) (q₁.1.val - δ₁), hb.1, hq11.1]
      · linarith [min_le_right (1 : ℝ) (q₁.1.val + δ₁), hb.2.1, hq11.2]
      · linarith [le_max_right (0 : ℝ) (q₁.2.val - δ₂), hb.2.2.1, hq12.1]
      · linarith [min_le_right (1 : ℝ) (q₁.2.val + δ₂), hb.2.2.2, hq12.2]
    refine ⟨{
      toFun := fun t ↦ ⟨(γ t, if t = 0 then z₁ else if t = 1 then z₂ else ppnNone),
        hγmem t, hbridge_mem t⟩
      continuous_toFun := (γ.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext γ.source (by simp))
      target' := Subtype.ext (Prod.ext γ.target (by simp))
    }, ?_⟩
    intro s t heq
    have h1 : γ s = γ t := congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.1) heq
    have h2 : (if s = 0 then z₁ else if s = 1 then z₂ else ppnNone) =
        (if t = 0 then z₁ else if t = 1 then z₂ else ppnNone) :=
      congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.2) heq
    by_cases hs1 : s = 1
    · by_cases ht1 : t = 1
      · exact hs1.trans ht1.symm
      · have ht_lt : t < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))
        have hγ0t : γ 0 = γ t :=
          γ.source.trans (γ.target.symm.trans ((congrArg γ hs1.symm).trans h1))
        have ht0 : (0 : I) = t := hγinj 0 t zero_lt_one ht_lt hγ0t
        subst hs1
        rw [← ht0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2.symm hzne
    · by_cases ht1 : t = 1
      · have hs_lt : s < 1 := Subtype.mk_lt_mk.mpr
          (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h)))
        have hγs0 : γ s = γ 0 :=
          h1.trans ((congrArg γ ht1).trans (γ.target.trans γ.source.symm))
        have hs0 : s = 0 := hγinj s 0 hs_lt zero_lt_one hγs0
        subst ht1
        rw [hs0] at h2
        simp only [one_ne_zero, ↓reduceIte] at h2
        exact absurd h2 hzne
      · exact hγinj s t
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne s.property.2 (fun h ↦ hs1 (Subtype.ext h))))
          (Subtype.mk_lt_mk.mpr (lt_of_le_of_ne t.property.2 (fun h ↦ ht1 (Subtype.ext h)))) h1
  · let seg : Path q₁ q₂ := {
      toFun := fun t ↦
        (⟨(1 - t.val) * q₁.1.val + t.val * q₂.1.val,
          by nlinarith [t.property.1, t.property.2, q₁.1.property.1, q₂.1.property.1],
          by nlinarith [t.property.1, t.property.2, q₁.1.property.2, q₂.1.property.2]⟩,
         ⟨(1 - t.val) * q₁.2.val + t.val * q₂.2.val,
          by nlinarith [t.property.1, t.property.2, q₁.2.property.1, q₂.2.property.1],
          by nlinarith [t.property.1, t.property.2, q₁.2.property.2, q₂.2.property.2]⟩)
      continuous_toFun := by
        refine Continuous.prodMk ?_ ?_
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
        · exact ((continuous_const.sub continuous_subtypeVal).mul continuous_const |>.add
            (continuous_subtypeVal.mul continuous_const)).subtype_mk _
      source' := by ext <;> simp
      target' := by ext <;> simp
    }
    have hseg_mem : ∀ t : I, seg t ∈ S₁ ×ˢ S₂ := fun t ↦ by
      have h11 : p.1.val - ε₁ / 2 < q₁.1.val ∧ q₁.1.val < p.1.val + ε₁ / 2 := hq11
      have h21 : p.1.val - ε₁ / 2 < q₂.1.val ∧ q₂.1.val < p.1.val + ε₁ / 2 := hq21
      have h12 : p.2.val - ε₂ / 2 < q₁.2.val ∧ q₁.2.val < p.2.val + ε₂ / 2 := hq12
      have h22 : p.2.val - ε₂ / 2 < q₂.2.val ∧ q₂.2.val < p.2.val + ε₂ / 2 := hq22
      have hcvx : ∀ {lo hi x y u : ℝ}, lo < x → x < hi → lo < y → y < hi →
          0 ≤ u → u ≤ 1 → lo < (1 - u) * x + u * y ∧ (1 - u) * x + u * y < hi := by
        intro lo hi x y u hx1 hx2 hy1 hy2 hu0 hu1
        by_cases hu : u = 0
        · subst hu; simpa using ⟨hx1, hx2⟩
        · have hupos : 0 < u := lt_of_le_of_ne hu0 (Ne.symm hu)
          exact ⟨by nlinarith, by nlinarith⟩
      exact ⟨hcvx h11.1 h11.2 h21.1 h21.2 t.property.1 t.property.2,
        hcvx h12.1 h12.2 h22.1 h22.2 t.property.1 t.property.2⟩
    have hseg_inj : Function.Injective seg := by
      intro s t heq
      have h1 : (1 - s.val) * q₁.1.val + s.val * q₂.1.val =
          (1 - t.val) * q₁.1.val + t.val * q₂.1.val :=
        congrArg (fun w : I × I ↦ w.1.val) heq
      have h2 : (1 - s.val) * q₁.2.val + s.val * q₂.2.val =
          (1 - t.val) * q₁.2.val + t.val * q₂.2.val :=
        congrArg (fun w : I × I ↦ w.2.val) heq
      by_cases h1ne : q₂.1.val ≠ q₁.1.val
      · have : (s.val - t.val) * (q₂.1.val - q₁.1.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h1ne
      · push Not at h1ne
        have h2ne : q₂.2.val ≠ q₁.2.val := fun h2eq ↦
          hq (Prod.ext (Subtype.ext h1ne.symm) (Subtype.ext h2eq.symm))
        have : (s.val - t.val) * (q₂.2.val - q₁.2.val) = 0 := by linarith
        rcases mul_eq_zero.mp this with h | h
        · exact Subtype.ext (sub_eq_zero.mp h)
        · exact absurd (sub_eq_zero.mp h) h2ne
    refine ⟨{
      toFun := fun t ↦ ⟨(seg t, if t = 0 then z₁ else if t = 1 then z₂ else ppnNone),
        hseg_mem t, hbridge_mem t⟩
      continuous_toFun := (seg.continuous.prodMk hbridge_cont).subtype_mk _
      source' := Subtype.ext (Prod.ext seg.source (by simp))
      target' := Subtype.ext (Prod.ext seg.target (by simp))
    }, fun s t heq ↦ hseg_inj (congrArg (fun w : ((S₁ ×ˢ S₂) ×ˢ B : Set SqPPN) ↦ w.val.1) heq)⟩

/-! ### Solutions to TBE-OP-10593, 10935, 10936, 11052, 11056 -/

/-- Solution to TBE-OP-10593. -/
theorem tbeOp10593 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10593 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_not_semiregular, sqppn_not_stronglyConnected⟩

/-- Solution to TBE-OP-10935. -/
theorem tbeOp10935 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10935 :=
  ⟨SqPPN, inferInstance, sqppn_injectivelyPathConnected, sqppn_fpp, sqppn_not_countablyMetacompact⟩

/-- Solution to TBE-OP-10936. -/
theorem tbeOp10936 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10936 :=
  ⟨SqPPN, inferInstance, sqppn_injectivelyPathConnected, sqppn_fpp, sqppn_not_countablyParacompact⟩

/-- Solution to TBE-OP-11052. -/
theorem tbeOp11052 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11052 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_locallyInjectivelyPathConnected,
      sqppn_not_countablyMetacompact⟩

/-- Solution to TBE-OP-11056. -/
theorem tbeOp11056 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier11056 :=
  ⟨SqPPN, inferInstance, sqppn_fpp, sqppn_locallyInjectivelyPathConnected,
      sqppn_not_countablyParacompact⟩

end TopologyByExample.OpenProblems.Solutions.Batch36

end
end _Consolidated_003

-- Source: TbeOpBatch39.lean
section _Consolidated_004

/-!
# Batch 39 open-problem solutions (7 problems)

Four are recorded from this module (`TBE-OP-10431`, `10477`, `10710` and `10744`). The theorems
for `TBE-OP-9508`, `9466` and `9725` are alternative proofs of problems already recorded from
other proofs.

* Disproves `TBE-OP-9508` via `TopologyByExample.Theorems.AlexandrovGroup`: every
  Alexandrov-discrete topological group is extremally disconnected.
* Resolves `TBE-OP-9466`, `TBE-OP-10431`, `TBE-OP-10477`, `TBE-OP-10710`, and `TBE-OP-10744` via
  the punctured cone over `ω₁ + 1`: `((OnePoint OmegaOne × unitInterval) / (t = 0)) \ {[(∞, 1)]}`,
  which is locally compact Hausdorff (hence locally relatively compact), contractible (hence simply
  connected and arc connected), and not countably paracompact (hence not paracompact and not
  `σ`-compact).
* Resolves `TBE-OP-9725` via `(OnePoint LongRay × unitInterval) \ {(∞, 1)}`, which is locally
  connected, locally compact Hausdorff (hence locally relatively compact), and not countably
  paracompact.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace
open TopologyByExample

namespace TopologyByExample.OpenProblems.Solutions.Batch39

/-! ### Part 1: Disproof of `TBE-OP-9508` -/

/-- Solution to TBE-OP-9508. -/
theorem tbeOp9508 : ¬TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9508 := by
  rintro ⟨X, _, ⟨g, hg⟩, _, hnotED⟩
  exact hnotED (@extremallyDisconnected_of_alexandrovDiscrete_isTopologicalGroup X g _ hg _)

/-! ### Part 2: Punctured cone over `ω₁ + 1` (5 problems) -/

private def coneSetoid : Setoid (OnePoint OmegaOne × unitInterval) where
  r p q := (p.2 = 0 ∧ q.2 = 0) ∨ (p.1 = q.1 ∧ p.2 = q.2)
  iseqv :=
    ⟨fun _ ↦ Or.inr ⟨rfl, rfl⟩,
     fun h ↦ h.elim (fun ⟨h1, h2⟩ ↦ Or.inl ⟨h2, h1⟩) (fun ⟨h1, h2⟩ ↦ Or.inr ⟨h1.symm, h2.symm⟩),
     fun h1 h2 ↦ by
       rcases h1 with ⟨ha, hb⟩ | ⟨ha, hb⟩
       · rcases h2 with ⟨_, hc⟩ | ⟨_, hc⟩
         · exact Or.inl ⟨ha, hc⟩
         · exact Or.inl ⟨ha, hc ▸ hb⟩
       · rcases h2 with ⟨hb', hc⟩ | ⟨hc, hd⟩
         · exact Or.inl ⟨hb.trans hb', hc⟩
         · exact Or.inr ⟨ha.trans hc, hb.trans hd⟩⟩

private abbrev ConeOmegaOne : Type := Quotient coneSetoid

private def qmk (p : OnePoint OmegaOne × unitInterval) : ConeOmegaOne :=
  Quotient.mk coneSetoid p

private def coneHeight : ConeOmegaOne → unitInterval :=
  Quotient.lift Prod.snd fun _ _ h ↦ h.elim (fun ⟨h1, h2⟩ ↦ h1.trans h2.symm) (fun h ↦ h.2)

private lemma continuous_coneHeight : Continuous coneHeight :=
  continuous_snd.quotient_lift _

private lemma qmk_eq_iff {p q : OnePoint OmegaOne × unitInterval} :
    qmk p = qmk q ↔ (p.2 = 0 ∧ q.2 = 0) ∨ (p.1 = q.1 ∧ p.2 = q.2) :=
  Quotient.eq

private lemma isOpen_qmk_image_pos {U : Set (OnePoint OmegaOne)} (hUo : IsOpen U) :
    IsOpen (qmk '' (U ×ˢ Ioi (0 : unitInterval))) := by
  rw [isOpen_coinduced]
  have hpre : qmk ⁻¹' (qmk '' (U ×ˢ Ioi (0 : unitInterval))) = U ×ˢ Ioi (0 : unitInterval) := by
    ext ⟨x, t⟩
    simp only [mem_preimage, mem_image, mem_prod, mem_Ioi]
    constructor
    · rintro ⟨⟨y, s⟩, ⟨hyU, hspos⟩, heq⟩
      rcases qmk_eq_iff.mp heq with ⟨hs0, _⟩ | ⟨rfl, rfl⟩
      · exact absurd hs0 hspos.ne'
      · exact ⟨hyU, hspos⟩
    · intro h
      exact ⟨(x, t), h, rfl⟩
  change IsOpen (qmk ⁻¹' (qmk '' (U ×ˢ Ioi (0 : unitInterval))))
  rw [hpre]
  exact hUo.prod isOpen_Ioi

private lemma cone_t2 : T2Space ConeOmegaOne := by
  refine ⟨fun a b hab ↦ ?_⟩
  refine Quotient.inductionOn₂ a b (fun ⟨x, t⟩ ⟨y, s⟩ hab ↦ ?_) hab
  by_cases hts : t = s
  · subst hts
    have htpos : (0 : unitInterval) < t := by
      rcases eq_or_lt_of_le t.property.1 with h0 | hpos
      · exact absurd (qmk_eq_iff.mpr (Or.inl ⟨Subtype.ext h0.symm, Subtype.ext h0.symm⟩)) hab
      · exact hpos
    have hxy : x ≠ y := fun h ↦ hab (qmk_eq_iff.mpr (Or.inr ⟨h, rfl⟩))
    obtain ⟨U, V, hUo, hVo, hxU, hyV, hdisj⟩ := t2_separation hxy
    refine ⟨qmk '' (U ×ˢ Ioi 0), qmk '' (V ×ˢ Ioi 0),
      isOpen_qmk_image_pos hUo, isOpen_qmk_image_pos hVo,
      ⟨(x, t), ⟨hxU, htpos⟩, rfl⟩, ⟨(y, t), ⟨hyV, htpos⟩, rfl⟩, ?_⟩
    rw [disjoint_left]
    rintro _ ⟨⟨x', t'⟩, ⟨hx'U, ht'pos⟩, rfl⟩ ⟨⟨y', s'⟩, ⟨hy'V, hs'pos⟩, heq⟩
    rcases qmk_eq_iff.mp heq with ⟨hs'0, _⟩ | ⟨rfl, rfl⟩
    · exact hs'pos.ne' (congrArg Subtype.val hs'0)
    · exact disjoint_left.mp hdisj hx'U hy'V
  · obtain ⟨U, V, hUo, hVo, htU, hsV, hdisj⟩ := t2_separation hts
    exact ⟨coneHeight ⁻¹' U, coneHeight ⁻¹' V,
      hUo.preimage continuous_coneHeight, hVo.preimage continuous_coneHeight,
      htU, hsV, hdisj.preimage coneHeight⟩

private abbrev PuncturedConeOmegaOne : Type := {q : ConeOmegaOne // q ≠ qmk (OnePoint.infty, 1)}

private lemma puncturedCone_t2 : T2Space PuncturedConeOmegaOne := by
  have : T2Space ConeOmegaOne := cone_t2
  exact inferInstance

private lemma puncturedCone_locallyRelativelyCompact :
    LocallyRelativelyCompactSpace PuncturedConeOmegaOne := by
  have : T2Space ConeOmegaOne := cone_t2
  have ho : IsOpen ({qmk (OnePoint.infty, 1)}ᶜ : Set ConeOmegaOne) :=
    isClosed_singleton.isOpen_compl
  have : LocallyCompactSpace PuncturedConeOmegaOne :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : WeaklyLocallyCompactSpace PuncturedConeOmegaOne := inferInstance
  have : RegularSpace PuncturedConeOmegaOne := inferInstance
  exact inferInstance

private def coneScale (s : unitInterval) : ConeOmegaOne → ConeOmegaOne :=
  Quotient.lift (fun p ↦ qmk (p.1, s * p.2)) fun p q h ↦ by
    rcases h with ⟨hp, hq⟩ | ⟨h1, h2⟩
    · exact qmk_eq_iff.mpr (Or.inl ⟨by simp [hp], by simp [hq]⟩)
    · exact qmk_eq_iff.mpr (Or.inr ⟨h1, by rw [h2]⟩)

private lemma eq_one_of_mul_eq_one {a b : unitInterval} (h : a * b = 1) : b = 1 :=
  Subtype.ext (le_antisymm b.property.2 (by
    have h1 : (a : ℝ) * (b : ℝ) = 1 := congrArg Subtype.val h
    change (1 : ℝ) ≤ (b : ℝ)
    nlinarith [a.property.1, a.property.2, b.property.1]))

private lemma continuous_coneScale :
    Continuous (fun p : unitInterval × ConeOmegaOne ↦ coneScale p.1 p.2) := by
  have : T2Space ConeOmegaOne := cone_t2
  have hcont : Continuous (Prod.map (id : unitInterval → unitInterval) qmk) :=
    continuous_id.prodMap continuous_quot_mk
  have hq : Topology.IsQuotientMap (Prod.map (id : unitInterval → unitInterval) qmk) :=
    hcont.isClosedMap.isQuotientMap hcont
      (Function.Surjective.prodMap Function.surjective_id Quotient.mk_surjective)
  rw [hq.continuous_iff]
  have hcomp : ((fun p : unitInterval × ConeOmegaOne ↦ coneScale p.1 p.2) ∘
      Prod.map id qmk) = fun p ↦ qmk (p.2.1, p.1 * p.2.2) := rfl
  rw [hcomp]
  exact continuous_quot_mk.comp (continuous_fst.comp continuous_snd |>.prodMk
    (continuous_fst.mul (continuous_snd.comp continuous_snd)))

private lemma coneScale_ne_top (s : unitInterval) (q : PuncturedConeOmegaOne) :
    coneScale s q.val ≠ qmk (OnePoint.infty, 1) := by
  rcases q with ⟨q, hne⟩
  refine Quotient.inductionOn q (fun ⟨x, t⟩ hne ↦ ?_) hne
  intro h
  rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hst⟩
  · exact one_ne_zero h10
  · exact hne (qmk_eq_iff.mpr (Or.inr ⟨hx, eq_one_of_mul_eq_one hst⟩))

private lemma puncturedCone_contractible : ContractibleSpace PuncturedConeOmegaOne := by
  let apex : PuncturedConeOmegaOne := ⟨qmk (OnePoint.infty, 0), fun h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨_, h01⟩
    · exact one_ne_zero h10
    · exact zero_ne_one h01⟩
  refine ⟨⟨⟨ContinuousMap.const _ (), ContinuousMap.const _ apex, ⟨{
    toFun := fun p ↦ ⟨coneScale p.1 p.2, coneScale_ne_top p.1 p.2⟩
    continuous_toFun := Continuous.subtype_mk
      (continuous_coneScale.comp
        (continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))) _
    map_zero_left := fun q ↦ by
      rcases q with ⟨q, hne⟩
      refine Quotient.inductionOn q (fun ⟨x, t⟩ _ ↦ ?_) hne
      apply Subtype.ext
      exact qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩)
    map_one_left := fun q ↦ by
      rcases q with ⟨q, hne⟩
      refine Quotient.inductionOn q (fun ⟨x, t⟩ _ ↦ ?_) hne
      apply Subtype.ext
      exact qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩) }⟩, ⟨ContinuousMap.Homotopy.refl _⟩⟩⟩⟩

private lemma puncturedCone_simplyConnected : SimplyConnectedSpace PuncturedConeOmegaOne := by
  have : ContractibleSpace PuncturedConeOmegaOne := puncturedCone_contractible
  exact inferInstance

private lemma puncturedCone_injectivelyPathConnected : InjectivelyPathConnectedSpace
    PuncturedConeOmegaOne := by
  refine ⟨fun a b hab ↦ ?_⟩
  rcases a with ⟨a, ha⟩
  rcases b with ⟨b, hb⟩
  refine Quotient.inductionOn₂ a b (fun ⟨x, t⟩ ⟨y, s⟩ ha hb hab ↦ ?_) ha hb hab
  have hne_pair : ¬((t = 0 ∧ s = 0) ∨ (x = y ∧ t = s)) := fun h ↦
    hab (Subtype.ext (qmk_eq_iff.mpr h))
  by_cases ht0 : t = 0
  · subst ht0
    have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_ne s.property.1 fun h ↦
      hne_pair (Or.inl ⟨rfl, Subtype.ext h.symm⟩)
    let γ : unitInterval → PuncturedConeOmegaOne := fun u ↦
      ⟨qmk (y, u * s), fun h ↦ by
        rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hy, hus⟩
        · exact one_ne_zero h10
        · exact hb (qmk_eq_iff.mpr (Or.inr ⟨hy, eq_one_of_mul_eq_one hus⟩))⟩
    refine ⟨⟨⟨γ, Continuous.subtype_mk (continuous_quot_mk.comp
      (continuous_const.prodMk (continuous_id.mul continuous_const))) _⟩,
      Subtype.ext (qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩)),
      Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩))⟩, ?_⟩
    intro u₁ u₂ hu
    have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
    change (u₁ : ℝ) * (s : ℝ) = (u₂ : ℝ) * (s : ℝ) at hval
    exact Subtype.ext (mul_right_cancel₀ hspos.ne' hval)
  · by_cases hs0 : s = 0
    · subst hs0
      have htpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm)
      let γ : unitInterval → PuncturedConeOmegaOne := fun u ↦
        ⟨qmk (x, unitInterval.symm u * t), fun h ↦ by
          rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hut⟩
          · exact one_ne_zero h10
          · exact ha (qmk_eq_iff.mpr (Or.inr ⟨hx, eq_one_of_mul_eq_one hut⟩))⟩
      refine ⟨⟨⟨γ, Continuous.subtype_mk (continuous_quot_mk.comp
        (continuous_const.prodMk (unitInterval.continuous_symm.mul continuous_const))) _⟩,
        Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, by simp⟩)),
        Subtype.ext (qmk_eq_iff.mpr (Or.inl ⟨by simp, rfl⟩))⟩, ?_⟩
      intro u₁ u₂ hu
      have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
      change (1 - (u₁ : ℝ)) * (t : ℝ) = (1 - (u₂ : ℝ)) * (t : ℝ) at hval
      have h1 := mul_right_cancel₀ htpos.ne' hval
      exact Subtype.ext (by linarith)
    · have htpos : (0 : ℝ) < (t : ℝ) := lt_of_le_of_ne t.property.1 fun h ↦ ht0 (Subtype.ext h.symm)
      have hspos : (0 : ℝ) < (s : ℝ) := lt_of_le_of_ne s.property.1 fun h ↦ hs0 (Subtype.ext h.symm)
      by_cases hxy : x = y
      · subst hxy
        have hts : (t : ℝ) ≠ (s : ℝ) := fun h ↦ hne_pair (Or.inr ⟨rfl, Subtype.ext h⟩)
        let f : unitInterval → unitInterval := fun u ↦
          ⟨(1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ),
            by nlinarith [u.property.1, u.property.2, t.property.1, s.property.1],
            by nlinarith [u.property.1, u.property.2, t.property.2, s.property.2]⟩
        have hf_cont : Continuous f := Continuous.subtype_mk
          (((continuous_const.sub continuous_subtypeVal).mul continuous_const).add
            (continuous_subtypeVal.mul continuous_const)) _
        have hne_top : ∀ u : unitInterval, qmk (x, f u) ≠ qmk (OnePoint.infty, 1) := fun u h ↦ by
          rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hfu⟩
          · exact one_ne_zero h10
          · subst hx
            have ht_lt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
              ha (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
            have hs_lt : (s : ℝ) < 1 := lt_of_le_of_ne s.property.2 fun h1 ↦
              hb (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
            have hfu' : (1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ) = 1 := congrArg Subtype.val hfu
            have hle_max : (1 - (u : ℝ)) * (t : ℝ) + (u : ℝ) * (s : ℝ) ≤ max (t : ℝ) (s : ℝ) := by
              nlinarith [u.property.1, u.property.2, le_max_left (t : ℝ) (s : ℝ),
                le_max_right (t : ℝ) (s : ℝ)]
            have hmax_lt : max (t : ℝ) (s : ℝ) < 1 := max_lt ht_lt hs_lt
            linarith
        refine ⟨⟨⟨fun u ↦ ⟨qmk (x, f u), hne_top u⟩,
          Continuous.subtype_mk (continuous_quot_mk.comp (continuous_const.prodMk hf_cont)) _⟩,
          Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by simp [f])⟩)),
          Subtype.ext (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by simp [f])⟩))⟩, ?_⟩
        intro u₁ u₂ hu
        have hval := congrArg (fun p : PuncturedConeOmegaOne ↦ (coneHeight p.val : ℝ)) hu
        change (1 - (u₁ : ℝ)) * (t : ℝ) + (u₁ : ℝ) * (s : ℝ) =
          (1 - (u₂ : ℝ)) * (t : ℝ) + (u₂ : ℝ) * (s : ℝ) at hval
        have hmul : ((u₁ : ℝ) - (u₂ : ℝ)) * ((s : ℝ) - (t : ℝ)) = 0 := by linarith
        rcases mul_eq_zero.mp hmul with h1 | h2
        · exact Subtype.ext (by linarith)
        · exact absurd (by linarith) hts
      · -- Two-piece arc through the apex
        let g : unitInterval → ConeOmegaOne := fun u ↦
          if h : (u : ℝ) ≤ 1 / 2 then
            qmk (x, ⟨(1 - 2 * (u : ℝ)) * (t : ℝ),
              by nlinarith [u.property.1, t.property.1],
              by nlinarith [u.property.1, t.property.1, t.property.2]⟩)
          else
            qmk (y, ⟨(2 * (u : ℝ) - 1) * (s : ℝ),
              by nlinarith [u.property.2, s.property.1],
              by nlinarith [u.property.2, s.property.1, s.property.2]⟩)
        have hg_cont : Continuous g := by
          have h1 : ContinuousOn (fun u : unitInterval ↦
              qmk (x, ⟨max 0 ((1 - 2 * (u : ℝ)) * (t : ℝ)),
                le_max_left _ _, max_le zero_le_one
                  (by nlinarith [u.property.1, t.property.1, t.property.2])⟩))
              {u : unitInterval | (u : ℝ) ≤ 1 / 2} :=
            (continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk
              (continuous_const.max ((continuous_const.sub
                (continuous_const.mul continuous_subtypeVal)).mul
                  continuous_const)) _))).continuousOn
          have h2 : ContinuousOn (fun u : unitInterval ↦
              qmk (y, ⟨max 0 ((2 * (u : ℝ) - 1) * (s : ℝ)),
                le_max_left _ _, max_le zero_le_one
                  (by nlinarith [u.property.2, s.property.1, s.property.2])⟩))
              {u : unitInterval | 1 / 2 ≤ (u : ℝ)} :=
            (continuous_quot_mk.comp (continuous_const.prodMk (Continuous.subtype_mk
              (continuous_const.max (((continuous_const.mul continuous_subtypeVal).sub
                continuous_const).mul continuous_const)) _))).continuousOn
          have hcl1 : IsClosed {u : unitInterval | (u : ℝ) ≤ 1 / 2} :=
            isClosed_le continuous_subtypeVal continuous_const
          have hcl2 : IsClosed {u : unitInterval | 1 / 2 ≤ (u : ℝ)} :=
            isClosed_le continuous_const continuous_subtypeVal
          have hunion : {u : unitInterval | (u : ℝ) ≤ 1 / 2} ∪
              {u : unitInterval | 1 / 2 ≤ (u : ℝ)} = univ := by
            ext u; simp only [mem_union, mem_ofPred_eq, mem_univ, iff_true]; exact le_total _ _
          rw [← continuousOn_univ, ← hunion]
          refine ContinuousOn.union_of_isClosed ?_ ?_ hcl1 hcl2
          · refine h1.congr fun u hu ↦ ?_
            have hu' : (u : ℝ) ≤ 1 / 2 := hu
            dsimp only [g]
            rw [dite_eq_left hu']
            exact congrArg qmk (Prod.ext rfl (Subtype.ext
              (max_eq_right (by nlinarith [t.property.1])).symm))
          · refine h2.congr fun u hu ↦ ?_
            by_cases heq : (u : ℝ) = 1 / 2
            · dsimp only [g]
              rw [dite_eq_left (le_of_eq heq)]
              exact qmk_eq_iff.mpr
                (Or.inl ⟨Subtype.ext (by simp [heq]), Subtype.ext (by simp [heq])⟩)
            · have hgt : ¬(u : ℝ) ≤ 1 / 2 := not_le.mpr (lt_of_le_of_ne hu (Ne.symm heq))
              dsimp only [g]
              rw [dite_eq_right hgt]
              exact congrArg qmk (Prod.ext rfl (Subtype.ext
                (max_eq_right (by nlinarith [s.property.1])).symm))
        have hg_ne : ∀ u : unitInterval, g u ≠ qmk (OnePoint.infty, 1) := fun u h ↦ by
          dsimp [g] at h
          split_ifs at h with hu
          · rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hx, hval⟩
            · exact one_ne_zero h10
            · have hval' : (1 - 2 * (u : ℝ)) * (t : ℝ) = 1 := congrArg Subtype.val hval
              have ht1 : t = 1 := Subtype.ext (le_antisymm t.property.2 (show (1 : ℝ) ≤ (t : ℝ) by
                nlinarith [u.property.1, t.property.1, t.property.2]))
              exact ha (qmk_eq_iff.mpr (Or.inr ⟨hx, ht1⟩))
          · rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hy, hval⟩
            · exact one_ne_zero h10
            · have hval' : (2 * (u : ℝ) - 1) * (s : ℝ) = 1 := congrArg Subtype.val hval
              have hs1 : s = 1 := Subtype.ext (le_antisymm s.property.2 (show (1 : ℝ) ≤ (s : ℝ) by
                nlinarith [u.property.2, s.property.1, s.property.2]))
              exact hb (qmk_eq_iff.mpr (Or.inr ⟨hy, hs1⟩))
        refine ⟨⟨⟨fun u ↦ ⟨g u, hg_ne u⟩, Continuous.subtype_mk hg_cont _⟩,
          Subtype.ext (by
            have h0 : ((0 : unitInterval) : ℝ) ≤ 1 / 2 := by norm_num
            dsimp only [g]; rw [dite_eq_left h0]
            exact qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by norm_num)⟩)),
          Subtype.ext (by
            have h1 : ¬((1 : unitInterval) : ℝ) ≤ 1 / 2 := by norm_num
            dsimp only [g]; rw [dite_eq_right h1]
            exact qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext (by norm_num)⟩))⟩, ?_⟩
        intro u₁ u₂ hu
        have hgu : g u₁ = g u₂ := congrArg Subtype.val hu
        dsimp [g] at hgu
        split_ifs at hgu with h1 h2
        · have hval := congrArg (fun q ↦ (coneHeight q : ℝ)) hgu
          change (1 - 2 * (u₁ : ℝ)) * (t : ℝ) = (1 - 2 * (u₂ : ℝ)) * (t : ℝ) at hval
          have h12 := mul_right_cancel₀ htpos.ne' hval
          exact Subtype.ext (by linarith)
        · rcases qmk_eq_iff.mp hgu with ⟨_, hz⟩ | ⟨hxy', _⟩
          · have hz' : (2 * (u₂ : ℝ) - 1) * (s : ℝ) = 0 := congrArg Subtype.val hz
            have h2' : 1 / 2 < (u₂ : ℝ) := not_le.mp h2
            nlinarith
          · exact absurd hxy' hxy
        · rcases qmk_eq_iff.mp hgu with ⟨hz, _⟩ | ⟨hxy', _⟩
          · have hz' : (2 * (u₁ : ℝ) - 1) * (s : ℝ) = 0 := congrArg Subtype.val hz
            have h1' : 1 / 2 < (u₁ : ℝ) := not_le.mp h1
            nlinarith
          · exact absurd hxy'.symm hxy
        · have hval := congrArg (fun q ↦ (coneHeight q : ℝ)) hgu
          change (2 * (u₁ : ℝ) - 1) * (s : ℝ) = (2 * (u₂ : ℝ) - 1) * (s : ℝ) at hval
          have h12 := mul_right_cancel₀ hspos.ne' hval
          exact Subtype.ext (by linarith)

private lemma puncturedCone_not_countablyParacompact :
    ¬CountablyParacompactSpace PuncturedConeOmegaOne := by
  intro hcp
  let U₀ : Set PuncturedConeOmegaOne :=
    {p | p.val ∈ qmk '' (({OnePoint.infty}ᶜ : Set (OnePoint OmegaOne)) ×ˢ Ioi 0) ∨
      (coneHeight p.val : ℝ) < 1 / 2}
  let Un : ℕ → Set PuncturedConeOmegaOne := fun n ↦
    {p | (coneHeight p.val : ℝ) < 1 - 1 / ((n : ℝ) + 2)}
  have hU₀o : IsOpen U₀ := by
    have h1 : IsOpen {q : ConeOmegaOne |
        q ∈ qmk '' (({OnePoint.infty}ᶜ : Set (OnePoint OmegaOne)) ×ˢ Ioi 0)} :=
      isOpen_qmk_image_pos isClosed_singleton.isOpen_compl
    have h2 : IsOpen {q : ConeOmegaOne | (coneHeight q : ℝ) < 1 / 2} :=
      (isOpen_Iio.preimage continuous_subtypeVal).preimage continuous_coneHeight
    exact (h1.union h2).preimage continuous_subtypeVal
  have hUno : ∀ n : ℕ, IsOpen (Un n) := fun n ↦
    ((isOpen_Iio.preimage continuous_subtypeVal).preimage continuous_coneHeight).preimage
      continuous_subtypeVal
  let 𝒰 : Set (Set PuncturedConeOmegaOne) := insert U₀ (range Un)
  have h𝒰cnt : 𝒰.Countable := (countable_range Un).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext ⟨q, hq⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    refine Quotient.inductionOn q (fun ⟨x, t⟩ hq ↦ ?_) hq
    by_cases ht : (t : ℝ) < 1 / 2
    · exact ⟨U₀, Or.inl rfl, Or.inr ht⟩
    · by_cases hx : x = OnePoint.infty
      · subst hx
        have htlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
          hq (qmk_eq_iff.mpr (Or.inr ⟨rfl, Subtype.ext h1⟩))
        obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (t : ℝ)))
        refine ⟨Un n, Or.inr ⟨n, rfl⟩, ?_⟩
        change (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)
        have hpos1 : 0 < 1 - (t : ℝ) := sub_pos.mpr htlt
        have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
        have hlt : 1 / ((n : ℝ) + 2) < 1 - (t : ℝ) := by
          rw [div_lt_iff₀ hpos2]
          have h1 : 1 < (n : ℝ) * (1 - (t : ℝ)) := (div_lt_iff₀ hpos1).mp hn
          nlinarith
        linarith
      · have htpos : (0 : unitInterval) < t := by
          change (0 : ℝ) < (t : ℝ); linarith
        exact ⟨U₀, Or.inl rfl, Or.inl ⟨(x, t), ⟨hx, htpos⟩, rfl⟩⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  let tn : ℕ → unitInterval := fun n ↦
    ⟨1 - 1 / ((n : ℝ) + 2),
      by have : (2 : ℝ) ≤ (n : ℝ) + 2 := by linarith [Nat.cast_nonneg (α := ℝ) n]
         have : 1 / ((n : ℝ) + 2) ≤ 1 / 2 := by
           exact one_div_le_one_div_of_le (by norm_num) this
         linarith,
      by have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
         linarith⟩
  have htn_ne : ∀ n : ℕ, qmk (OnePoint.infty, tn n) ≠ qmk (OnePoint.infty, 1) := fun n h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨_, ht1⟩
    · exact one_ne_zero h10
    · have : 1 - 1 / ((n : ℝ) + 2) = 1 := congrArg Subtype.val ht1
      have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
      linarith
  have hpick : ∀ n : ℕ, ∃ V ∈ 𝒱,
      (⟨qmk (OnePoint.infty, tn n), htn_ne n⟩ : PuncturedConeOmegaOne) ∈ V ∧
      ∃ α : OmegaOne, ∀ β : OmegaOne, α < β →
        ∀ hne : qmk ((β : OnePoint OmegaOne), tn n) ≠ qmk (OnePoint.infty, 1),
          (⟨qmk ((β : OnePoint OmegaOne), tn n), hne⟩ : PuncturedConeOmegaOne) ∈ V := by
    intro n
    have hmem : (⟨qmk (OnePoint.infty, tn n), htn_ne n⟩ : PuncturedConeOmegaOne) ∈ ⋃₀ 𝒱 :=
      h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, hnV⟩ := mem_sUnion.mp hmem
    have hpre_o : IsOpen ((fun x : OnePoint OmegaOne ↦ qmk (x, tn n)) ⁻¹' (Subtype.val '' V)) := by
      have : T2Space ConeOmegaOne := cone_t2
      have hVo' : IsOpen (Subtype.val '' V) :=
        isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap V (h𝒱o V hV𝒱)
      exact hVo'.preimage (continuous_quot_mk.comp (continuous_id.prodMk continuous_const))
    have hinf_mem : (OnePoint.infty : OnePoint OmegaOne) ∈
        (fun x : OnePoint OmegaOne ↦ qmk (x, tn n)) ⁻¹' (Subtype.val '' V) :=
      ⟨⟨qmk (OnePoint.infty, tn n), htn_ne n⟩, hnV, rfl⟩
    obtain ⟨α, hα⟩ := TychonoffPlank.exists_forall_lt_mem_of_mem_nhds_infty
      (hpre_o.mem_nhds hinf_mem)
    refine ⟨V, hV𝒱, hnV, α, fun β hαβ hne ↦ ?_⟩
    obtain ⟨p, hpV, hpval⟩ := hα β hαβ
    have hpeq : p = ⟨qmk ((β : OnePoint OmegaOne), tn n), hne⟩ := Subtype.ext hpval
    exact hpeq ▸ hpV
  choose V hV𝒱 hnV α hα using hpick
  obtain ⟨α₀, hα₀⟩ := OmegaOne.bddAbove_of_countable (countable_range α)
  let αstar : OmegaOne := Order.succ α₀
  have hα_lt : ∀ n : ℕ, α n < αstar := fun n ↦
    lt_of_le_of_lt (hα₀ ⟨n, rfl⟩) (Order.lt_succ α₀)
  have hstar_ne : qmk ((αstar : OnePoint OmegaOne), 1) ≠ qmk (OnePoint.infty, 1) := fun h ↦ by
    rcases qmk_eq_iff.mp h with ⟨h10, _⟩ | ⟨hinf, _⟩
    · exact one_ne_zero h10
    · exact OnePoint.coe_ne_infty αstar hinf
  have hstar_tn_ne : ∀ n : ℕ,
      qmk ((αstar : OnePoint OmegaOne), tn n) ≠ qmk (OnePoint.infty, 1) := fun n h ↦ by
    rcases qmk_eq_iff.mp h with ⟨_, h10⟩ | ⟨hinf, _⟩
    · exact one_ne_zero h10
    · exact OnePoint.coe_ne_infty αstar hinf
  obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf ⟨qmk ((αstar : OnePoint OmegaOne), 1), hstar_ne⟩
  have hlim : Tendsto (fun n : ℕ ↦ (⟨qmk ((αstar : OnePoint OmegaOne), tn n), hstar_tn_ne n⟩ :
      PuncturedConeOmegaOne)) atTop (𝓝 ⟨qmk ((αstar : OnePoint OmegaOne), 1), hstar_ne⟩) := by
    rw [tendsto_subtype_rng]
    have ht_lim : Tendsto tn atTop (𝓝 (1 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 (0 : ℝ)) := by
        simpa [Function.comp_def, add_assoc, one_add_one_eq_two] using
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) - 1 / ((n : ℝ) + 2)) atTop (𝓝 ((1 : ℝ) - 0)) :=
        tendsto_const_nhds.sub h0
      simpa [tn] using h1
    exact (continuous_quot_mk.comp
      (continuous_const.prodMk continuous_id)).continuousAt.tendsto.comp ht_lim
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually hWnhds)
  have hWmeet : ∀ n ≥ N,
      (⟨V n, hV𝒱 n⟩ : 𝒱) ∈ {v : 𝒱 | ((v : Set PuncturedConeOmegaOne) ∩ W).Nonempty} :=
    fun n hn ↦ ⟨⟨qmk ((αstar : OnePoint OmegaOne), tn n), hstar_tn_ne n⟩,
      hα n αstar (hα_lt n) (hstar_tn_ne n), hN n hn⟩
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → V n ≠ V m := fun n ↦ by
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V n) (hV𝒱 n)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exfalso
      rcases hVu (hnV n) with ⟨⟨x, t⟩, ⟨hxinf, _⟩, heq⟩ | hlt
      · rcases qmk_eq_iff.mp heq with ⟨_, htn0⟩ | ⟨hxeq, _⟩
        · have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
            one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
          have h0 : 1 - 1 / ((n : ℝ) + 2) = 0 := congrArg Subtype.val htn0
          linarith
        · exact hxinf hxeq
      · have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
          one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
        change 1 - 1 / ((n : ℝ) + 2) < 1 / 2 at hlt
        linarith
    · refine ⟨k, fun m hkm heq ↦ ?_⟩
      have hm_mem : (⟨qmk (OnePoint.infty, tn m), htn_ne m⟩ : PuncturedConeOmegaOne) ∈ Un k :=
        hVu (heq ▸ hnV m)
      change 1 - 1 / ((m : ℝ) + 2) < 1 - 1 / ((k : ℝ) + 2) at hm_mem
      have hle : (k : ℝ) + 2 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hkm 2
      have hdiv : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
  have hinf_range : (range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Infinite := by
    intro hfin
    have hex : ∀ v : 𝒱, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → (∃ n, V (N + n) = v.val) → V m ≠ v.val := by
      intro v
      by_cases hv : ∃ n, V (N + n) = v.val
      · obtain ⟨n, hn⟩ := hv
        obtain ⟨k, hk⟩ := hbound (N + n)
        exact ⟨k, fun m hkm _ heq ↦ hk m hkm (hn.trans heq.symm)⟩
      · exact ⟨0, fun _ _ h ↦ absurd h hv⟩
    choose K hK using hex
    have hKfin : (K '' range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Finite := hfin.image K
    obtain ⟨M, hM⟩ := hKfin.bddAbove
    let m := max N (M + 1)
    have hm_in : (⟨V (N + (m - N)), hV𝒱 (N + (m - N))⟩ : 𝒱) ∈
        range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱)) := ⟨m - N, rfl⟩
    have hm_eq : N + (m - N) = m := Nat.add_sub_of_le (le_max_left N (M + 1))
    have hKm : K ⟨V m, hV𝒱 m⟩ ≤ M := hM ⟨⟨V m, hV𝒱 m⟩, hm_eq ▸ hm_in, rfl⟩
    exact hK ⟨V m, hV𝒱 m⟩ m (le_trans hKm (le_trans (Nat.le_succ M) (le_max_right N (M + 1))))
      ⟨m - N, by rw [hm_eq]⟩ rfl
  exact hinf_range (hWfin.subset fun v ⟨n, hn⟩ ↦ hn ▸ hWmeet (N + n) (Nat.le_add_right N n))

private lemma puncturedCone_not_paracompact : ¬ParacompactSpace PuncturedConeOmegaOne := fun _ ↦
  puncturedCone_not_countablyParacompact inferInstance

private lemma puncturedCone_not_sigmaCompact :
    ¬SigmaCompactSpace PuncturedConeOmegaOne := fun _ ↦ by
  have : T2Space PuncturedConeOmegaOne := puncturedCone_t2
  have : LocallyRelativelyCompactSpace PuncturedConeOmegaOne :=
    puncturedCone_locallyRelativelyCompact
  have : RegularSpace PuncturedConeOmegaOne := inferInstance
  have : LindelofSpace PuncturedConeOmegaOne := inferInstance
  exact puncturedCone_not_paracompact inferInstance

/-! ### Part 3: Punctured `OnePoint LongRay × unitInterval` (`TBE-OP-9725`) -/

private abbrev PuncturedLongRaySquare : Type :=
  {p : OnePoint LongRay × unitInterval // p ≠ (OnePoint.infty, 1)}

private lemma puncturedLongRay_locallyConnected :
    LocallyConnectedSpace PuncturedLongRaySquare := by
  have h1 : LocallyConnectedSpace (OnePoint LongRay) :=
    ConnectedLongPlankCorkscrew.locallyConnectedSpace_closedLongRay
  have h2 : LocallyConnectedSpace unitInterval := locallyConnectedSpace_of_orderTopology
  have hprod : LocallyConnectedSpace (OnePoint LongRay × unitInterval) := by
    refine locallyConnectedSpace_iff_subsets_isOpen_isConnected.mpr fun ⟨x, t⟩ W hW ↦ ?_
    obtain ⟨W', hW'sub, hW'o, hxt⟩ := mem_nhds_iff.mp hW
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, htU₂, hsub⟩ := isOpen_prod_iff.mp hW'o x t hxt
    obtain ⟨V₁, hV₁sub, hV₁o, hxV₁, hV₁c⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h1 x U₁ (hU₁o.mem_nhds hxU₁)
    obtain ⟨V₂, hV₂sub, hV₂o, htV₂, hV₂c⟩ :=
      locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp h2 t U₂ (hU₂o.mem_nhds htU₂)
    exact ⟨V₁ ×ˢ V₂, ((prod_mono hV₁sub hV₂sub).trans hsub).trans hW'sub, hV₁o.prod hV₂o,
      ⟨hxV₁, htV₂⟩, hV₁c.prod hV₂c⟩
  have ho : IsOpen ({((OnePoint.infty : OnePoint LongRay), (1 : unitInterval))}ᶜ :
      Set (OnePoint LongRay × unitInterval)) := isClosed_singleton.isOpen_compl
  exact ho.locallyConnectedSpace

private lemma puncturedLongRay_locallyRelativelyCompact :
    LocallyRelativelyCompactSpace PuncturedLongRaySquare := by
  have ho : IsOpen ({((OnePoint.infty : OnePoint LongRay), (1 : unitInterval))}ᶜ :
      Set (OnePoint LongRay × unitInterval)) := isClosed_singleton.isOpen_compl
  have : LocallyCompactSpace PuncturedLongRaySquare :=
    ho.isOpenEmbedding_subtypeVal.locallyCompactSpace
  have : WeaklyLocallyCompactSpace PuncturedLongRaySquare := inferInstance
  have : RegularSpace PuncturedLongRaySquare := inferInstance
  exact inferInstance

private lemma puncturedLongRay_not_countablyParacompact :
    ¬CountablyParacompactSpace PuncturedLongRaySquare := by
  intro hcp
  let U₀ : Set PuncturedLongRaySquare := {p | p.val.1 ≠ OnePoint.infty}
  let Un : ℕ → Set PuncturedLongRaySquare := fun n ↦
    {p | (p.val.2 : ℝ) < 1 - 1 / ((n : ℝ) + 2)}
  have hU₀o : IsOpen U₀ :=
    isClosed_singleton.isOpen_compl.preimage (continuous_fst.comp continuous_subtypeVal)
  have hUno : ∀ n : ℕ, IsOpen (Un n) := fun n ↦
    isOpen_Iio.preimage (continuous_subtypeVal.comp (continuous_snd.comp continuous_subtypeVal))
  let 𝒰 : Set (Set PuncturedLongRaySquare) := insert U₀ (range Un)
  have h𝒰cnt : 𝒰.Countable := (countable_range Un).insert U₀
  have h𝒰o : ∀ u ∈ 𝒰, IsOpen u := by
    rintro u (rfl | ⟨n, rfl⟩)
    · exact hU₀o
    · exact hUno n
  have h𝒰cov : ⋃₀ 𝒰 = univ := by
    ext ⟨⟨x, t⟩, hne⟩
    simp only [mem_sUnion, mem_univ, iff_true]
    by_cases hx : x = OnePoint.infty
    · subst hx
      have htlt : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 fun h1 ↦
        hne (Prod.ext rfl (Subtype.ext h1))
      obtain ⟨n, hn⟩ := exists_nat_gt (1 / (1 - (t : ℝ)))
      refine ⟨Un n, Or.inr ⟨n, rfl⟩, ?_⟩
      change (t : ℝ) < 1 - 1 / ((n : ℝ) + 2)
      have hpos1 : 0 < 1 - (t : ℝ) := sub_pos.mpr htlt
      have hpos2 : (0 : ℝ) < (n : ℝ) + 2 := by positivity
      have hlt : 1 / ((n : ℝ) + 2) < 1 - (t : ℝ) := by
        rw [div_lt_iff₀ hpos2]
        have h1 : 1 < (n : ℝ) * (1 - (t : ℝ)) := (div_lt_iff₀ hpos1).mp hn
        nlinarith
      linarith
    · exact ⟨U₀, Or.inl rfl, hx⟩
  obtain ⟨𝒱, h𝒱o, h𝒱cov, h𝒱lf, h𝒱ref⟩ := hcp.locallyFinite_refinement 𝒰 h𝒰cnt h𝒰o h𝒰cov
  let tn : ℕ → unitInterval := fun n ↦
    ⟨1 - 1 / ((n : ℝ) + 2),
      by have : (1 : ℝ) / ((n : ℝ) + 2) ≤ 1 / 2 :=
           one_div_le_one_div_of_le (by norm_num) (by linarith [Nat.cast_nonneg (α := ℝ) n])
         linarith,
      by have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
         linarith⟩
  have htn_ne : ∀ n : ℕ,
      ((OnePoint.infty : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1) := fun n h ↦ by
    have : 1 - 1 / ((n : ℝ) + 2) = 1 :=
      congrArg (fun p : OnePoint LongRay × unitInterval ↦ (p.2 : ℝ)) h
    have : (0 : ℝ) < 1 / ((n : ℝ) + 2) := by positivity
    linarith
  have hpick : ∀ n : ℕ, ∃ V ∈ 𝒱, (⟨(OnePoint.infty, tn n), htn_ne n⟩ : PuncturedLongRaySquare) ∈ V ∧
      ∃ a : LongRay, ∀ b : LongRay, a < b →
        ∀ hne : ((b : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1),
          (⟨((b : OnePoint LongRay), tn n), hne⟩ : PuncturedLongRaySquare) ∈ V := by
    intro n
    have hmem : (⟨(OnePoint.infty, tn n), htn_ne n⟩ : PuncturedLongRaySquare) ∈ ⋃₀ 𝒱 :=
      h𝒱cov.symm ▸ mem_univ _
    obtain ⟨V, hV𝒱, hnV⟩ := mem_sUnion.mp hmem
    have hVo' : IsOpen (Subtype.val '' V) :=
      isClosed_singleton.isOpen_compl.isOpenEmbedding_subtypeVal.isOpenMap V (h𝒱o V hV𝒱)
    have hpre_o : IsOpen ((fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V)) :=
      hVo'.preimage (continuous_id.prodMk continuous_const)
    have hinf_mem : (OnePoint.infty : OnePoint LongRay) ∈
        (fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V) :=
      ⟨⟨(OnePoint.infty, tn n), htn_ne n⟩, hnV, rfl⟩
    have hcomp : IsCompact (OnePoint.some ⁻¹'
        ((fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V))ᶜ : Set LongRay) :=
      ((OnePoint.isOpen_iff_of_mem hinf_mem).mp hpre_o).2
    obtain ⟨F, hF⟩ := hcomp.elim_finite_subcover (fun b : LongRay ↦ Iio b)
      (fun _ ↦ isOpen_Iio) (fun y _ ↦ mem_iUnion.mpr (exists_gt y))
    refine ⟨V, hV𝒱, hnV, F.sup id, fun b hb hne ↦ ?_⟩
    have hb_in : (b : OnePoint LongRay) ∈
        (fun x : OnePoint LongRay ↦ (x, tn n)) ⁻¹' (Subtype.val '' V) := by
      by_contra hnot
      obtain ⟨d, hdF, hbd⟩ := mem_iUnion₂.mp (hF hnot)
      exact not_lt_of_ge (Finset.le_sup (f := id) hdF) (lt_trans hb hbd)
    obtain ⟨p, hpV, hpval⟩ := hb_in
    exact (Subtype.ext hpval : p = ⟨((b : OnePoint LongRay), tn n), hne⟩) ▸ hpV
  choose V hV𝒱 hnV a ha using hpick
  obtain ⟨a₀, ha₀⟩ := LongRay.bddAbove_of_countable (countable_range a)
  obtain ⟨astar, hastar⟩ := exists_gt a₀
  have ha_lt : ∀ n : ℕ, a n < astar := fun n ↦ lt_of_le_of_lt (ha₀ ⟨n, rfl⟩) hastar
  have hstar_ne : ((astar : OnePoint LongRay), (1 : unitInterval)) ≠ (OnePoint.infty, 1) := fun h ↦
    OnePoint.coe_ne_infty astar (congrArg Prod.fst h)
  have hstar_tn_ne : ∀ n : ℕ, ((astar : OnePoint LongRay), tn n) ≠ (OnePoint.infty, 1) := fun n h ↦
    OnePoint.coe_ne_infty astar (congrArg Prod.fst h)
  obtain ⟨W, hWnhds, hWfin⟩ := h𝒱lf ⟨((astar : OnePoint LongRay), 1), hstar_ne⟩
  have hlim : Tendsto (fun n : ℕ ↦ (⟨((astar : OnePoint LongRay), tn n), hstar_tn_ne n⟩ :
      PuncturedLongRaySquare)) atTop (𝓝 ⟨((astar : OnePoint LongRay), 1), hstar_ne⟩) := by
    rw [tendsto_subtype_rng]
    have ht_lim : Tendsto tn atTop (𝓝 (1 : unitInterval)) := by
      rw [tendsto_subtype_rng]
      have h0 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 (0 : ℝ)) := by
        simpa [Function.comp_def, add_assoc, one_add_one_eq_two] using
          (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
      have h1 : Tendsto (fun n : ℕ ↦ (1 : ℝ) - 1 / ((n : ℝ) + 2)) atTop (𝓝 ((1 : ℝ) - 0)) :=
        tendsto_const_nhds.sub h0
      simpa [tn] using h1
    exact (continuous_const.prodMk continuous_id).continuousAt.tendsto.comp ht_lim
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hlim.eventually hWnhds)
  have hWmeet : ∀ n ≥ N,
      (⟨V n, hV𝒱 n⟩ : 𝒱) ∈ {v : 𝒱 | ((v : Set PuncturedLongRaySquare) ∩ W).Nonempty} :=
    fun n hn ↦ ⟨⟨((astar : OnePoint LongRay), tn n), hstar_tn_ne n⟩,
      ha n astar (ha_lt n) (hstar_tn_ne n), hN n hn⟩
  have hbound : ∀ n : ℕ, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → V n ≠ V m := fun n ↦ by
    obtain ⟨u, hu𝒰, hVu⟩ := h𝒱ref (V n) (hV𝒱 n)
    rcases hu𝒰 with rfl | ⟨k, rfl⟩
    · exact absurd rfl (hVu (hnV n))
    · refine ⟨k, fun m hkm heq ↦ ?_⟩
      have hm_mem : (⟨(OnePoint.infty, tn m), htn_ne m⟩ : PuncturedLongRaySquare) ∈ Un k :=
        hVu (heq ▸ hnV m)
      change 1 - 1 / ((m : ℝ) + 2) < 1 - 1 / ((k : ℝ) + 2) at hm_mem
      have hle : (k : ℝ) + 2 ≤ (m : ℝ) + 2 := by exact_mod_cast Nat.add_le_add_right hkm 2
      have hdiv : 1 / ((m : ℝ) + 2) ≤ 1 / ((k : ℝ) + 2) :=
        one_div_le_one_div_of_le (by positivity) hle
      linarith
  have hinf_range : (range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Infinite := by
    intro hfin
    have hex : ∀ v : 𝒱, ∃ k : ℕ, ∀ m : ℕ, k ≤ m → (∃ n, V (N + n) = v.val) → V m ≠ v.val := by
      intro v
      by_cases hv : ∃ n, V (N + n) = v.val
      · obtain ⟨n, hn⟩ := hv
        obtain ⟨k, hk⟩ := hbound (N + n)
        exact ⟨k, fun m hkm _ heq ↦ hk m hkm (hn.trans heq.symm)⟩
      · exact ⟨0, fun _ _ h ↦ absurd h hv⟩
    choose K hK using hex
    have hKfin : (K '' range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱))).Finite := hfin.image K
    obtain ⟨M, hM⟩ := hKfin.bddAbove
    let m := max N (M + 1)
    have hm_in : (⟨V (N + (m - N)), hV𝒱 (N + (m - N))⟩ : 𝒱) ∈
        range (fun n : ℕ ↦ (⟨V (N + n), hV𝒱 (N + n)⟩ : 𝒱)) := ⟨m - N, rfl⟩
    have hm_eq : N + (m - N) = m := Nat.add_sub_of_le (le_max_left N (M + 1))
    have hKm : K ⟨V m, hV𝒱 m⟩ ≤ M := hM ⟨⟨V m, hV𝒱 m⟩, hm_eq ▸ hm_in, rfl⟩
    exact hK ⟨V m, hV𝒱 m⟩ m (le_trans hKm (le_trans (Nat.le_succ M) (le_max_right N (M + 1))))
      ⟨m - N, by rw [hm_eq]⟩ rfl
  exact hinf_range (hWfin.subset fun v ⟨n, hn⟩ ↦ hn ▸ hWmeet (N + n) (Nat.le_add_right N n))

/-! ### Solutions to 6 Open Problems from Parts 2 & 3 -/

/-- Solution to TBE-OP-9466. -/
theorem tbeOp9466 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9466 :=
  ⟨PuncturedConeOmegaOne, inferInstance, (haveI := puncturedCone_t2
    haveI := puncturedCone_injectivelyPathConnected
    .of_injectivelyPathConnectedSpace),
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-9725. -/
theorem tbeOp9725 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9725 :=
  ⟨PuncturedLongRaySquare, inferInstance, puncturedLongRay_locallyConnected,
    puncturedLongRay_locallyRelativelyCompact, puncturedLongRay_not_countablyParacompact⟩

/-- Solution to TBE-OP-10431. -/
theorem tbeOp10431 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10431 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-10477. -/
theorem tbeOp10477 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10477 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_sigmaCompact⟩

/-- Solution to TBE-OP-10710. -/
theorem tbeOp10710 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10710 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_locallyRelativelyCompact,
    puncturedCone_simplyConnected, puncturedCone_not_countablyParacompact⟩

/-- Solution to TBE-OP-10744. -/
theorem tbeOp10744 : TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10744 :=
  ⟨PuncturedConeOmegaOne, inferInstance, puncturedCone_contractible,
    puncturedCone_locallyRelativelyCompact, puncturedCone_not_paracompact⟩

end TopologyByExample.OpenProblems.Solutions.Batch39

end
end _Consolidated_004

-- Source: TbeOpFirstCountableGroupAndStoneGroup.lean
section _Consolidated_005

/-!
# Solutions to 10 frontier problems on topological groups (`TBE-OP-7775`..`9823`)

1. By the Birkhoff–Kakutani theorem
   (`TopologyByExample.pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable`), every
   first-countable topological group is pseudometrizable, hence normal, perfectly normal,
   paracompact, hereditarily paracompact, fully `T₄`, metacompact, countably paracompact,
   countably metacompact, and admits a `σ`-locally finite base. This refutes `TBE-OP-7775`,
   `7805`, `8010`, `8097`, `8141`, `8594`, `8940`, and `9029` in ZFC.
2. The uncountable power `ℝ ^ ω₁` is a contractible (hence simply connected) abelian topological
   group that is not normal by Stone's factor obstruction (`TopologyByExample.StoneFactors`). This
   resolves `TBE-OP-9201` and `TBE-OP-9823` positively in ZFC.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpFirstCountableGroupAndStoneGroup

private theorem fullyT4_of_pseudoMetrizable {X : Type*} [TopologicalSpace X]
    [PseudoMetrizableSpace X] : FullyT4Space X := by
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact fullyT4Space_of_normalSpace_of_paracompactSpace

/-- Refutation of `TBE-OP-7775`: every first-countable topological group is pseudometrizable, hence
paracompact and countably metacompact. -/
theorem not_curated100Frontier7775 : ¬ Curated100Frontier7775 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-7805`: every first-countable topological group is pseudometrizable, hence
paracompact and countably paracompact. -/
theorem not_curated100Frontier7805 : ¬ Curated100Frontier7805 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8010`: every first-countable topological group is pseudometrizable, hence
fully `T₄`. -/
theorem not_curated100Frontier8010 : ¬ Curated100Frontier8010 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  exact hnot fullyT4_of_pseudoMetrizable

/-- Refutation of `TBE-OP-8097`: every first-countable topological group is pseudometrizable, hence
normal. -/
theorem not_curated100Frontier8097 : ¬ Curated100Frontier8097 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8141`: every first-countable topological group is pseudometrizable, hence
metacompact. -/
theorem not_curated100Frontier8141 : ¬ Curated100Frontier8141 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8594`: every first-countable topological group is pseudometrizable, hence
perfectly normal. -/
theorem not_curated100Frontier8594 : ¬ Curated100Frontier8594 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot inferInstance

/-- Refutation of `TBE-OP-8940`: every first-countable topological group is pseudometrizable, hence
hereditarily paracompact. -/
theorem not_curated100Frontier8940 : ¬ Curated100Frontier8940 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  let : PseudoMetricSpace X := pseudoMetrizableSpacePseudoMetric X
  exact hnot ⟨fun _ ↦ inferInstance⟩

/-- Refutation of `TBE-OP-9029`: every first-countable topological group is pseudometrizable, hence
admits a `σ`-locally finite base. -/
theorem not_curated100Frontier9029 : ¬ Curated100Frontier9029 := by
  rintro ⟨X, _, ⟨g, htg⟩, hfc, hnot⟩
  have : PseudoMetrizableSpace X :=
    @pseudoMetrizableSpace_of_isTopologicalGroup_firstCountable X _ g htg hfc
  exact hnot sigmaLocallyFiniteBase_of_pseudoMetrizableSpace

private abbrev UncountableIndex : Type := (Cardinal.aleph 1).out

private abbrev RealUncountablePower : Type := UncountableIndex → ℝ

private theorem realUncountablePower_admitsGroup :
    AdmitsTopologicalGroupStructure RealUncountablePower := by
  let g : Group RealUncountablePower :=
    inferInstanceAs (Group (Multiplicative RealUncountablePower))
  have htg : @IsTopologicalGroup RealUncountablePower _ g :=
    @IsTopologicalGroup.mk RealUncountablePower _ g
      (@ContinuousMul.mk RealUncountablePower _ g.toMul
        (continuous_add (M := RealUncountablePower)))
      (@ContinuousInv.mk RealUncountablePower _ g.toInv
        (continuous_neg (G := RealUncountablePower)))
  exact ⟨g, htg⟩

private theorem realUncountablePower_contractible :
    ContractibleSpace RealUncountablePower := by
  refine ⟨⟨{
    toFun := ContinuousMap.const _ ()
    invFun := ContinuousMap.const _ (0 : RealUncountablePower)
    left_inv := ⟨{
      toFun := fun p ↦ (p.1 : ℝ) • p.2
      continuous_toFun := (continuous_subtypeVal.comp continuous_fst).smul continuous_snd
      map_zero_left := fun x ↦ by simp
      map_one_left := fun x ↦ by simp
    }⟩
    right_inv := ⟨ContinuousMap.Homotopy.refl _⟩
  }⟩⟩

private theorem realUncountablePower_not_normal :
    ¬ NormalSpace RealUncountablePower := by
  intro hnorm
  have hcount := countable_non_countablyCompact_factors_of_normal_pi
    (ι := UncountableIndex) (X := fun _ ↦ ℝ)
  have hR_not_cc : ¬ CountablyCompactSpace ℝ := by
    intro hcc
    have hcov : (univ : Set ℝ) ⊆ ⋃ n : ℕ, Ioo (-(n : ℝ)) (n : ℝ) := by
      intro x _
      obtain ⟨n, hn⟩ := exists_nat_gt |x|
      have h1 := abs_lt.mp hn
      exact mem_iUnion.mpr ⟨n, h1.1, h1.2⟩
    obtain ⟨t, ht⟩ := hcc.isCountablyCompact_univ.elim_finite_subcover
      (fun _ ↦ isOpen_Ioo) hcov
    let N : ℕ := t.sup id + 1
    have hmem := ht (mem_univ (N : ℝ))
    rcases mem_iUnion₂.mp hmem with ⟨n, hnt, _, hnlt⟩
    have hnle : (n : ℝ) ≤ (N : ℝ) := by
      exact_mod_cast le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
    linarith
  have hall : {i : UncountableIndex | ¬ CountablyCompactSpace ℝ} = univ :=
    eq_univ_iff_forall.mpr fun _ ↦ hR_not_cc
  rw [hall] at hcount
  have hle : Cardinal.mk UncountableIndex ≤ Cardinal.aleph0 := by
    rw [← Cardinal.mk_univ]
    exact Cardinal.le_aleph0_iff_set_countable.mpr hcount
  rw [Cardinal.mk_out] at hle
  exact not_lt_of_ge hle (by simp)

/-- Resolution of `TBE-OP-9201`: `ℝ ^ ω₁` is a contractible non-normal topological group. -/
theorem curated100Frontier9201 : Curated100Frontier9201 :=
  ⟨RealUncountablePower, inferInstance, realUncountablePower_admitsGroup,
    realUncountablePower_contractible, realUncountablePower_not_normal⟩

/-- Resolution of `TBE-OP-9823`: `ℝ ^ ω₁` is a simply connected non-normal topological group. -/
theorem curated100Frontier9823 : Curated100Frontier9823 := by
  have : ContractibleSpace RealUncountablePower := realUncountablePower_contractible
  exact ⟨RealUncountablePower, inferInstance, realUncountablePower_admitsGroup,
    inferInstance, realUncountablePower_not_normal⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpFirstCountableGroupAndStoneGroup

end
end _Consolidated_005

-- Source: TbeOpLocallyCompactGroup.lean
section _Consolidated_006

/-!
# Resolutions of locally compact topological group frontier problems

Applies `TopologyByExample.Theorems.LocallyCompactGroup` to refute six frontier-mined open problems
about locally compact and σ-compact topological groups:

* `TBE-OP-7305`: every locally compact topological group is paracompact;
* `TBE-OP-7815`: every locally compact topological group is countably metacompact;
* `TBE-OP-8237`: every locally compact topological group is countably paracompact;
* `TBE-OP-8433`: every locally compact topological group is metacompact;
* `TBE-OP-8587`: every locally compact topological group is normal;
* `TBE-OP-9369`: every σ-compact weakly locally compact topological group satisfies ccc.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions

open TopologyByExample.OpenProblems.FrontierMined

/-- Resolution of `TBE-OP-7305`: every locally compact topological group is paracompact. -/
theorem not_curated100Frontier7305 : ¬Curated100Frontier7305 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  exact hnot paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup

/-- Resolution of `TBE-OP-7815`: every locally compact topological group is countably
metacompact. -/
theorem not_curated100Frontier7815 : ¬Curated100Frontier7815 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8237`: every locally compact topological group is countably
paracompact. -/
theorem not_curated100Frontier8237 : ¬Curated100Frontier8237 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8433`: every locally compact topological group is metacompact. -/
theorem not_curated100Frontier8433 : ¬Curated100Frontier8433 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  have : ParacompactSpace X := paracompactSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup
  exact hnot inferInstance

/-- Resolution of `TBE-OP-8587`: every locally compact topological group is normal. -/
theorem not_curated100Frontier8587 : ¬Curated100Frontier8587 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, _, hnot⟩
  exact hnot normalSpace_of_weaklyLocallyCompactSpace_of_isTopologicalGroup

/-- Resolution of `TBE-OP-9369`: every σ-compact weakly locally compact topological group satisfies
the countable chain condition. -/
theorem not_curated100Frontier9369 : ¬Curated100Frontier9369 := by
  rintro ⟨X, _, ⟨⟨_, _⟩⟩, ⟨_, _⟩, hnot⟩
  exact hnot fun S hSo hSdisj ↦
    countable_pairwiseDisjoint_open_of_sigmaCompact_locallyCompact_group S hSo hSdisj

end TopologyByExample.OpenProblems.Solutions

end
end _Consolidated_006

-- Source: TbeOpOmegaOneOmegaTwoPSpace.lean
section _Consolidated_007

/-!
# Non-radial P-space witnesses from `OmegaOneOmegaTwoPSpace`

`TopologyByExample.OmegaOneOmegaTwoPSpace` is a P-space that is not radial and satisfies
`FullyT4Space ∧ T1Space`, `FunctionallyHausdorffSpace`, `CompletelyRegularSpace`,
`TotallyDisconnectedSpace`, `SemiregularSpace`, `Cardinal.mk X ≤ 2 ^ Cardinal.continuum`,
`T25Space`, `HereditarilyParacompactSpace`, `CompletelyNormalSpace`, and `ScatteredSpace`.
This resolves `TBE-OP-9241`, `9332`, `9386`, `9699`, `9982`, `10446`, `10998`, `11106` and
`11123` positively in ZFC. It also gives a second ZFC witness for `TBE-OP-10203`, which is
credited to a separate solution using the club fan.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open TopologyByExample.OmegaOneOmegaTwoPSpace
open TopologyByExample.OpenProblems.FrontierMined

namespace TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPSpace

/-- Resolution of `TBE-OP-9241`: `OmegaOneOmegaTwoPSpace` is a fully `T₄` `T₁` non-radial
P-space. -/
theorem curated100Frontier9241 : Curated100Frontier9241 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, ⟨fullyT4Space, inferInstance⟩, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9332`: `OmegaOneOmegaTwoPSpace` is a functionally Hausdorff non-radial
P-space. -/
theorem curated100Frontier9332 : Curated100Frontier9332 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, functionallyHausdorffSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9386`: `OmegaOneOmegaTwoPSpace` is a completely regular non-radial
P-space. -/
theorem curated100Frontier9386 : Curated100Frontier9386 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, completelyRegularSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9699`: `OmegaOneOmegaTwoPSpace` is a totally disconnected non-radial
P-space. -/
theorem curated100Frontier9699 : Curated100Frontier9699 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, totallyDisconnectedSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-9982`: `OmegaOneOmegaTwoPSpace` is a semiregular non-radial P-space. -/
theorem curated100Frontier9982 : Curated100Frontier9982 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, semiregularSpace, not_radialSpace⟩

/-- A second witness for `TBE-OP-10203` (credited elsewhere): `OmegaOneOmegaTwoPSpace` is a
non-radial P-space of cardinality at most `2 ^ 𝔠`. -/
theorem curated100Frontier10203 : Curated100Frontier10203 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, card_le_two_pow_continuum, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-10446`: `OmegaOneOmegaTwoPSpace` is a `T₂.₅` non-radial P-space. -/
theorem curated100Frontier10446 : Curated100Frontier10446 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, t25Space, not_radialSpace⟩

/-- Resolution of `TBE-OP-10998`: `OmegaOneOmegaTwoPSpace` is a hereditarily paracompact
non-radial P-space. -/
theorem curated100Frontier10998 : Curated100Frontier10998 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, hereditarilyParacompactSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-11106`: `OmegaOneOmegaTwoPSpace` is a completely normal non-radial
P-space. -/
theorem curated100Frontier11106 : Curated100Frontier11106 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, completelyNormalSpace, pSpace, not_radialSpace⟩

/-- Resolution of `TBE-OP-11123`: `OmegaOneOmegaTwoPSpace` is a scattered non-radial P-space. -/
theorem curated100Frontier11123 : Curated100Frontier11123 :=
  ⟨OmegaOneOmegaTwoPSpace, inferInstance, pSpace, scatteredSpace, not_radialSpace⟩

end TopologyByExample.OpenProblems.Solutions.TbeOpOmegaOneOmegaTwoPSpace

end
end _Consolidated_007
