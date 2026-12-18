/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/

import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard01
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard07
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard08
import TopologyByExample.Operators.SparseTwin001
import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.Spaces.OmegaOne
import TopologyByExample.Spaces.StoneCechNaturals
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.TinyBundle021
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.GridProperties
import TopologyByExample.Theorems.MetricRealcompactness
import TopologyByExample.Theorems.TinyBundle015
import TopologyByExample.Theorems.PSpaces
import TopologyByExample.Theorems.Paracompactness
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.SparseTwin085
import TopologyByExample.Theorems.SmallClasses
import TopologyByExample.Theorems.TinyBundle023

/-!
# Consolidated module `TopologyByExample.OpenProblems.Resolved.NonModuleProfilesPart02`

Consolidated from 4 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TbeOpBatch47.lean
section _Consolidated_001

/-!
# Batch 47: Fixed-point property via the rational comb and large cofinite open extension

Proves 15 frontier-mined open problems in ZFC. Twelve are recorded from this module (`TBE-OP-8233`,
`8377`, `8378`, `8380`, `8435`, `8504`, `8915`, `8922`, `8923`, `8975`, `9040` and `9576`); `8753`,
`9330` and `8581` are already recorded from earlier proofs, so the theorems here are alternative
proofs of them.
* 14 proofs (`TBE-OP-8233`, `8377`, `8378`, `8380`, `8435`, `8504`, `8753`, `8915`, `8922`,
  `8923`, `8975`, `9040`, `9330`, `9576`) via `RationalComb := {(x, y) ∈ [0, 1]² | x = 0 ∨ y ∈ ℚ}`,
  a separable metrizable (hence regular, completely regular, perfectly normal, fully normal,
  realcompact) subspace of `ℝ × ℝ` that is meagre (hence neither second category nor Baire),
  not pseudocompact, and has the fixed-point property (by a two-stage intermediate-value
  argument on the spine and the hit rational tooth).
* 1 proof (`TBE-OP-8581`: fixed-point property, hereditarily separable, cardinality `> 2 ^ 𝔠`)
  via `OpenExtension (CofiniteTopology BigIdx)` where `#BigIdx = succ (2 ^ 𝔠)`.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Topology Filter Cardinal

namespace TopologyByExample.OpenProblems.Solutions.TbeOpBatch47

noncomputable section

/-! ### Part 1: `RationalComb` (solves 14 FPP + meagre / ¬Baire / ¬pseudocompact problems) -/

section RationalCombSection

/-- The rational comb `{(x, y) ∈ [0, 1]² | x = 0 ∨ y ∈ ℚ}` as a subspace of `ℝ × ℝ`. -/
private abbrev RationalComb : Type :=
  {p : ℝ × ℝ // p.1 ∈ Set.Icc (0 : ℝ) 1 ∧ p.2 ∈ Set.Icc (0 : ℝ) 1 ∧
    (p.1 = 0 ∨ ∃ q : ℚ, (q : ℝ) = p.2)}

private lemma rationalComb_spine_mem (y : ℝ) (hy : y ∈ Set.Icc (0 : ℝ) 1) :
    ((0 : ℝ), y) ∈ {p : ℝ × ℝ | p.1 ∈ Set.Icc (0 : ℝ) 1 ∧ p.2 ∈ Set.Icc (0 : ℝ) 1 ∧
      (p.1 = 0 ∨ ∃ q : ℚ, (q : ℝ) = p.2)} :=
  ⟨⟨le_rfl, zero_le_one⟩, hy, Or.inl rfl⟩

/-- A continuous map from a preconnected set into `ℝ` taking only rational values is constant. -/
private lemma eq_of_continuousOn_rat {s : Set ℝ} (hs : IsPreconnected s) {φ : ℝ → ℝ}
    (hφ : ContinuousOn φ s) (hrat : ∀ x ∈ s, ∃ q : ℚ, (q : ℝ) = φ x)
    {a b : ℝ} (ha : a ∈ s) (hb : b ∈ s) : φ a = φ b := by
  by_contra hne
  have hconn : IsPreconnected (φ '' s) := hs.image φ hφ
  have hmem_a : φ a ∈ φ '' s := ⟨a, ha, rfl⟩
  have hmem_b : φ b ∈ φ '' s := ⟨b, hb, rfl⟩
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · rcases exists_irrational_btwn hlt with ⟨r, hrirr, har, hrb⟩
    have hr_in : r ∈ φ '' s :=
      hconn.ordConnected.out hmem_a hmem_b ⟨har.le, hrb.le⟩
    rcases hr_in with ⟨x, hx, hxr⟩
    rcases hrat x hx with ⟨q, hq⟩
    exact hrirr ⟨q, hq.trans hxr⟩
  · rcases exists_irrational_btwn hgt with ⟨r, hrirr, hbr, hra⟩
    have hr_in : r ∈ φ '' s :=
      hconn.ordConnected.out hmem_b hmem_a ⟨hbr.le, hra.le⟩
    rcases hr_in with ⟨x, hx, hxr⟩
    rcases hrat x hx with ⟨q, hq⟩
    exact hrirr ⟨q, hq.trans hxr⟩

/-- The rational comb has the fixed-point property. -/
private lemma rationalComb_fixedPointProperty : FixedPointProperty RationalComb := by
  refine ⟨fun f hf => ?_⟩
  -- Step 1: find `y₀ ∈ [0, 1]` with `(f (0, y₀)).2 = y₀` by IVT on `[0, 1]`.
  let spine : ℝ → RationalComb := fun y =>
    if hy : y ∈ Set.Icc (0 : ℝ) 1 then ⟨(0, y), rationalComb_spine_mem y hy⟩
    else ⟨(0, 0), rationalComb_spine_mem 0 ⟨le_rfl, zero_le_one⟩⟩
  have hspine_cont : ContinuousOn spine (Set.Icc (0 : ℝ) 1) := by
    rw [continuousOn_iff_continuous_domRestrict]
    refine Continuous.subtype_mk ?_ _
    convert (continuous_const.prodMk continuous_subtypeVal :
      Continuous fun y : Set.Icc (0 : ℝ) 1 => ((0 : ℝ), y.val)) using 1
    funext y
    change (spine y.val).val = _
    dsimp only [spine]
    simp only [y.property, ↓reduceDIte]
  let g : ℝ → ℝ := fun y => (f (spine y)).val.2 - y
  have hg_cont : ContinuousOn g (Set.Icc (0 : ℝ) 1) :=
    ((continuous_snd.comp continuous_subtypeVal).comp hf).comp_continuousOn hspine_cont
      |>.sub continuousOn_id
  have hg0 : 0 ≤ g 0 := by
    have hmem : (f (spine 0)).val.2 ∈ Set.Icc (0 : ℝ) 1 := (f (spine 0)).property.2.1
    dsimp only [g]
    linarith [hmem.1]
  have hg1 : g 1 ≤ 0 := by
    have hmem : (f (spine 1)).val.2 ∈ Set.Icc (0 : ℝ) 1 := (f (spine 1)).property.2.1
    dsimp only [g]
    linarith [hmem.2]
  have h0_mem : (0 : ℝ) ∈ g '' Set.Icc (0 : ℝ) 1 :=
    intermediate_value_Icc' (by norm_num) hg_cont ⟨hg1, hg0⟩
  rcases h0_mem with ⟨y₀, hy₀, hgy₀⟩
  have hy₀_fix : (f (spine y₀)).val.2 = y₀ := sub_eq_zero.mp hgy₀
  let x₀ : ℝ := (f (spine y₀)).val.1
  have hx₀_mem : x₀ ∈ Set.Icc (0 : ℝ) 1 := (f (spine y₀)).property.1
  by_cases hx₀_zero : x₀ = 0
  · refine ⟨spine y₀, Subtype.ext (Prod.ext ?_ ?_)⟩
    · have hsp : (spine y₀).val.1 = 0 := by dsimp only [spine]; simp only [hy₀, ↓reduceDIte]
      rw [hsp]; exact hx₀_zero
    · have hsp : (spine y₀).val.2 = y₀ := by dsimp only [spine]; simp only [hy₀, ↓reduceDIte]
      rw [hsp]; exact hy₀_fix
  · -- `x₀ > 0`, so `y₀ ∈ ℚ` and the whole tooth `[0, 1] × {y₀}` lies in `RationalComb`.
    have hx₀_pos : 0 < x₀ := lt_of_le_of_ne hx₀_mem.1 (Ne.symm hx₀_zero)
    have hy₀_rat : ∃ q : ℚ, (q : ℝ) = y₀ := by
      rcases (f (spine y₀)).property.2.2 with h0 | hq
      · exact absurd h0 hx₀_zero
      · rwa [hy₀_fix] at hq
    let tooth : ℝ → RationalComb := fun x =>
      if hx : x ∈ Set.Icc (0 : ℝ) 1 then ⟨(x, y₀), hx, hy₀, Or.inr hy₀_rat⟩
      else ⟨(0, y₀), ⟨le_rfl, zero_le_one⟩, hy₀, Or.inr hy₀_rat⟩
    have htooth_cont : ContinuousOn tooth (Set.Icc (0 : ℝ) 1) := by
      rw [continuousOn_iff_continuous_domRestrict]
      refine Continuous.subtype_mk ?_ _
      convert (continuous_subtypeVal.prodMk continuous_const :
        Continuous fun x : Set.Icc (0 : ℝ) 1 => (x.val, y₀)) using 1
      funext x
      change (tooth x.val).val = _
      dsimp only [tooth]
      simp only [x.property, ↓reduceDIte]
    have htooth0 : tooth 0 = spine y₀ := by
      apply Subtype.ext
      dsimp only [tooth, spine]
      simp only [hy₀, show (0 : ℝ) ∈ Set.Icc (0 : ℝ) 1 from ⟨le_rfl, zero_le_one⟩, ↓reduceDIte]
    let h₁ : ℝ → ℝ := fun x => (f (tooth x)).val.1
    let h₂ : ℝ → ℝ := fun x => (f (tooth x)).val.2
    have hh₁_cont : ContinuousOn h₁ (Set.Icc (0 : ℝ) 1) :=
      ((continuous_fst.comp continuous_subtypeVal).comp hf).comp_continuousOn htooth_cont
    have hh₂_cont : ContinuousOn h₂ (Set.Icc (0 : ℝ) 1) :=
      ((continuous_snd.comp continuous_subtypeVal).comp hf).comp_continuousOn htooth_cont
    have hh₁_0 : h₁ 0 = x₀ := by dsimp only [h₁]; rw [htooth0]
    have hh₂_0 : h₂ 0 = y₀ := by dsimp only [h₂]; rw [htooth0]; exact hy₀_fix
    let Z : Set ℝ := {x ∈ Set.Icc (0 : ℝ) 1 | h₁ x = 0}
    by_cases hZ : Z.Nonempty
    · -- Case B: `tooth` hits the spine; let `a = sInf Z > 0`.
      have hZ_closed : IsClosed Z := by
        have hcont_sub : Continuous (fun x : Set.Icc (0 : ℝ) 1 => h₁ x.val) :=
          continuousOn_iff_continuous_domRestrict.mp hh₁_cont
        have hcl_sub : IsClosed {x : Set.Icc (0 : ℝ) 1 | h₁ x.val = 0} :=
          isClosed_singleton.preimage hcont_sub
        have himg : Subtype.val '' {x : Set.Icc (0 : ℝ) 1 | h₁ x.val = 0} = Z := by
          ext x
          simp only [Z, mem_image, Subtype.exists]
          exact ⟨fun ⟨y, hy, h0, hyx⟩ => hyx ▸ ⟨hy, h0⟩, fun ⟨hx, h0⟩ => ⟨x, hx, h0, rfl⟩⟩
        rw [← himg]
        exact (isClosed_Icc.isClosedEmbedding_subtypeVal.isClosedMap _ hcl_sub)
      have hZ_bdd : BddBelow Z := ⟨0, fun x hx => hx.1.1⟩
      let a : ℝ := sInf Z
      have haZ : a ∈ Z := hZ_closed.csInf_mem hZ hZ_bdd
      have ha_pos : 0 < a := by
        have ha0 : 0 ≤ a := haZ.1.1
        refine lt_of_le_of_ne ha0 (fun h => ?_)
        have h0Z : (0 : ℝ) ∈ Z := h ▸ haZ
        exact hx₀_zero (hh₁_0 ▸ h0Z.2)
      have ha_le1 : a ≤ 1 := haZ.1.2
      -- On `[0, a)`, `h₁ x > 0`, so `h₂ x ∈ ℚ`, hence `h₂` is constant `= y₀` on `[0, a)`.
      have hh₂_const : ∀ x ∈ Set.Ico (0 : ℝ) a, h₂ x = y₀ := by
        intro x hx
        have hsub : Set.Ico (0 : ℝ) a ⊆ Set.Icc (0 : ℝ) 1 :=
          fun t ht => ⟨ht.1, ht.2.le.trans ha_le1⟩
        have hrat : ∀ t ∈ Set.Ico (0 : ℝ) a, ∃ q : ℚ, (q : ℝ) = h₂ t := by
          intro t ht
          have hne0 : h₁ t ≠ 0 := fun h0 =>
            not_lt_of_ge (csInf_le hZ_bdd ⟨hsub ht, h0⟩) ht.2
          rcases (f (tooth t)).property.2.2 with h0 | hq
          · exact absurd h0 hne0
          · exact hq
        have heq := eq_of_continuousOn_rat isPreconnected_Ico (hh₂_cont.mono hsub) hrat
          hx ⟨le_rfl, ha_pos⟩
        exact heq.trans hh₂_0
      -- Apply IVT to `h₁ x - x` on `[0, a]`.
      have hsub_a : Set.Icc (0 : ℝ) a ⊆ Set.Icc (0 : ℝ) 1 :=
        fun t ht => ⟨ht.1, ht.2.trans ha_le1⟩
      have hdiff_cont : ContinuousOn (fun x => h₁ x - x) (Set.Icc (0 : ℝ) a) :=
        (hh₁_cont.mono hsub_a).sub continuousOn_id
      have hdiff0 : 0 ≤ h₁ 0 - 0 := by linarith [hh₁_0, hx₀_pos]
      have hdiffa : h₁ a - a ≤ 0 := by linarith [haZ.2, ha_pos]
      rcases intermediate_value_Icc' ha_pos.le hdiff_cont ⟨hdiffa, hdiff0⟩ with ⟨x, hx, hxeq⟩
      have hx_fix1 : h₁ x = x := sub_eq_zero.mp hxeq
      have hx_lt_a : x < a := by
        refine lt_of_le_of_ne hx.2 (fun h => ?_)
        rw [h] at hx_fix1
        linarith [haZ.2, ha_pos]
      have hx_Icc : x ∈ Set.Icc (0 : ℝ) 1 := hsub_a hx
      refine ⟨tooth x, Subtype.ext (Prod.ext ?_ ?_)⟩
      · have ht1 : (tooth x).val.1 = x := by dsimp only [tooth]; simp only [hx_Icc, ↓reduceDIte]
        rw [ht1]; exact hx_fix1
      · have ht2 : (tooth x).val.2 = y₀ := by dsimp only [tooth]; simp only [hx_Icc, ↓reduceDIte]
        rw [ht2]; exact hh₂_const x ⟨hx.1, hx_lt_a⟩
    · -- Case A: `h₁ x > 0` for all `x ∈ [0, 1]`, so `h₂` is constant `= y₀` on `[0, 1]`.
      have hrat : ∀ x ∈ Set.Icc (0 : ℝ) 1, ∃ q : ℚ, (q : ℝ) = h₂ x := by
        intro x hx
        have hne0 : h₁ x ≠ 0 := fun h0 => hZ ⟨x, hx, h0⟩
        rcases (f (tooth x)).property.2.2 with h0 | hq
        · exact absurd h0 hne0
        · exact hq
      have hh₂_const : ∀ x ∈ Set.Icc (0 : ℝ) 1, h₂ x = y₀ := fun x hx =>
        (eq_of_continuousOn_rat isPreconnected_Icc hh₂_cont hrat
          hx ⟨le_rfl, zero_le_one⟩).trans hh₂_0
      have hdiff_cont : ContinuousOn (fun x => h₁ x - x) (Set.Icc (0 : ℝ) 1) :=
        hh₁_cont.sub continuousOn_id
      have hdiff0 : 0 ≤ h₁ 0 - 0 := by linarith [hh₁_0, hx₀_pos]
      have hdiff1 : h₁ 1 - 1 ≤ 0 := by linarith [(f (tooth 1)).property.1.2]
      rcases intermediate_value_Icc' (by norm_num) hdiff_cont ⟨hdiff1, hdiff0⟩ with ⟨x, hx, hxeq⟩
      have hx_fix1 : h₁ x = x := sub_eq_zero.mp hxeq
      refine ⟨tooth x, Subtype.ext (Prod.ext ?_ ?_)⟩
      · have ht1 : (tooth x).val.1 = x := by dsimp only [tooth]; simp only [hx, ↓reduceDIte]
        rw [ht1]; exact hx_fix1
      · have ht2 : (tooth x).val.2 = y₀ := by dsimp only [tooth]; simp only [hx, ↓reduceDIte]
        rw [ht2]; exact hh₂_const x hx

/-- `RationalComb` is meagre (a countable union of closed nowhere-dense sets). -/
private lemma rationalComb_isMeagre : IsMeagre (univ : Set RationalComb) := by
  let F : Option ℚ → Set RationalComb := fun o =>
    match o with
    | none => {p | p.val.1 = 0}
    | some q => {p | p.val.2 = (q : ℝ)}
  have hU_open : ∀ o : Option ℚ, IsOpen (F o)ᶜ := by
    intro o
    rw [isOpen_compl_iff]
    cases o with
    | none => exact isClosed_eq (continuous_fst.comp continuous_subtypeVal) continuous_const
    | some q => exact isClosed_eq (continuous_snd.comp continuous_subtypeVal) continuous_const
  have hU_dense : ∀ o : Option ℚ, Dense (F o)ᶜ := by
    intro o
    rw [dense_iff_inter_open]
    intro U hUopen ⟨p, hpU⟩
    rcases isOpen_induced_iff.mp hUopen with ⟨W, hWopen, hWeq⟩
    have hpW : p.val ∈ W := by rw [← hWeq] at hpU; exact hpU
    rcases Metric.isOpen_iff.mp hWopen p.val hpW with ⟨ε, hεpos, hεsub⟩
    cases o with
    | none =>
      have hlo : max 0 (p.val.2 - ε / 2) < min 1 (p.val.2 + ε / 2) := by
        simp only [lt_min_iff, max_lt_iff]
        refine ⟨⟨zero_lt_one, by linarith [p.property.2.1.2]⟩,
                ⟨by linarith [p.property.2.1.1], by linarith⟩⟩
      rcases exists_rat_btwn hlo with ⟨r, hrlo, hrhi⟩
      have hr0 : (0 : ℝ) ≤ (r : ℝ) := le_trans (le_max_left _ _) hrlo.le
      have hr1 : (r : ℝ) ≤ 1 := le_trans hrhi.le (min_le_left _ _)
      have hrdiff : |(r : ℝ) - p.val.2| < ε / 2 := by
        rw [abs_lt]
        exact ⟨by linarith [le_max_right (0 : ℝ) (p.val.2 - ε / 2)],
               by linarith [min_le_right (1 : ℝ) (p.val.2 + ε / 2)]⟩
      let x : ℝ := if p.val.1 = 0 then min (ε / 2) 1 else p.val.1
      have hxpos : 0 < x := by
        dsimp only [x]
        split_ifs with h0
        · exact lt_min (half_pos hεpos) zero_lt_one
        · exact lt_of_le_of_ne p.property.1.1 (Ne.symm h0)
      have hx1 : x ≤ 1 := by
        dsimp only [x]
        split_ifs
        · exact min_le_right _ _
        · exact p.property.1.2
      have hxdiff : |x - p.val.1| < ε := by
        dsimp only [x]
        split_ifs with h0
        · rw [h0, sub_zero, abs_of_pos (lt_min (half_pos hεpos) zero_lt_one)]
          exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hεpos)
        · rw [sub_self, abs_zero]; exact hεpos
      let p' : RationalComb := ⟨(x, (r : ℝ)), ⟨hxpos.le, hx1⟩, ⟨hr0, hr1⟩, Or.inr ⟨r, rfl⟩⟩
      have hp'W : p'.val ∈ W := by
        apply hεsub
        rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
        exact ⟨by simpa only [Real.dist_eq, p'] using hxdiff,
          by simpa only [Real.dist_eq, p'] using hrdiff.trans (half_lt_self hεpos)⟩
      exact ⟨p', hWeq ▸ hp'W, ne_of_gt hxpos⟩
    | some q =>
      have hlo : max 0 (p.val.2 - ε) < min 1 (p.val.2 + ε) := by
        simp only [lt_min_iff, max_lt_iff]
        refine ⟨⟨zero_lt_one, by linarith [p.property.2.1.2]⟩,
                ⟨by linarith [p.property.2.1.1], by linarith⟩⟩
      have hr_ex :
          ∃ r : ℚ, (r : ℝ) ∈ Set.Ioo (max 0 (p.val.2 - ε)) (min 1 (p.val.2 + ε)) ∧ r ≠ q := by
        rcases exists_rat_btwn hlo with ⟨r₁, hr₁lo, hr₁hi⟩
        by_cases h1 : r₁ = q
        · rcases exists_rat_btwn hr₁hi with ⟨r₂, hr₂lo, hr₂hi⟩
          exact ⟨r₂, ⟨hr₁lo.trans hr₂lo, hr₂hi⟩, fun h => by
            have : (r₁ : ℝ) < (r₂ : ℝ) := hr₂lo
            rw [h1, h] at this
            exact lt_irrefl _ this⟩
        · exact ⟨r₁, ⟨hr₁lo, hr₁hi⟩, h1⟩
      rcases hr_ex with ⟨r, ⟨hrlo, hrhi⟩, hrq⟩
      have hr0 : (0 : ℝ) ≤ (r : ℝ) := le_trans (le_max_left _ _) hrlo.le
      have hr1 : (r : ℝ) ≤ 1 := le_trans hrhi.le (min_le_left _ _)
      have hrdiff : |(r : ℝ) - p.val.2| < ε := by
        rw [abs_lt]
        exact ⟨by linarith [le_max_right (0 : ℝ) (p.val.2 - ε)],
               by linarith [min_le_right (1 : ℝ) (p.val.2 + ε)]⟩
      let p' : RationalComb := ⟨(p.val.1, (r : ℝ)), p.property.1, ⟨hr0, hr1⟩, Or.inr ⟨r, rfl⟩⟩
      have hp'W : p'.val ∈ W := by
        apply hεsub
        rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
        exact ⟨by simpa [p', Real.dist_eq] using hεpos, by simpa [p', Real.dist_eq] using hrdiff⟩
      exact ⟨p', hWeq ▸ hp'W, fun h => hrq (Rat.cast_injective h)⟩
  have hinter : (⋂ o : Option ℚ, (F o)ᶜ) = ∅ := by
    ext p
    simp only [mem_iInter, mem_compl_iff, mem_empty_iff_false, iff_false, not_forall, not_not]
    rcases p.property.2.2 with hp0 | ⟨q, hq⟩
    · exact ⟨none, hp0⟩
    · exact ⟨some q, hq.symm⟩
  change (Set.univ : Set RationalComb)ᶜ ∈ residual RationalComb
  rw [compl_univ, ← hinter]
  exact countable_iInter_mem.mpr fun o =>
    residual_of_dense_open (hU_open o) (hU_dense o)

private lemma rationalComb_not_baireSpace : ¬ BaireSpace RationalComb := by
  intro hBaire
  have hne : Nonempty RationalComb :=
    ⟨⟨(0, 0), rationalComb_spine_mem 0 ⟨le_rfl, zero_le_one⟩⟩⟩
  have hres : (∅ : Set RationalComb) ∈ residual RationalComb := by
    simpa only [IsMeagre, compl_univ] using rationalComb_isMeagre
  have hdense : Dense (∅ : Set RationalComb) := dense_of_mem_residual hres
  exact Set.not_nonempty_empty hdense.nonempty

private lemma rationalComb_not_pseudocompactSpace : ¬ PseudocompactSpace RationalComb := by
  intro hpc
  let y_irr : ℝ := Real.sqrt 2 / 2
  have hy_irr_pos : 0 < y_irr := by positivity
  have hy_irr_lt1 : y_irr < 1 := by
    have hsq : Real.sqrt 2 < 2 := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    dsimp only [y_irr]; linarith
  have hy_irr_not_rat : ∀ q : ℚ, (q : ℝ) ≠ y_irr := by
    intro q hq
    apply irrational_sqrt_two
    refine ⟨2 * q, ?_⟩
    push_cast
    dsimp only [y_irr] at hq
    linarith
  let denom : RationalComb → ℝ := fun p => (p.val.1 - 1) ^ 2 + (p.val.2 - y_irr) ^ 2
  have hdenom_pos : ∀ p : RationalComb, 0 < denom p := by
    intro p
    have hnn : 0 ≤ denom p := by dsimp only [denom]; positivity
    refine lt_of_le_of_ne hnn (fun h => ?_)
    have h1 : (p.val.1 - 1) ^ 2 = 0 := by
      dsimp only [denom] at h; nlinarith [sq_nonneg (p.val.2 - y_irr)]
    have h2 : (p.val.2 - y_irr) ^ 2 = 0 := by
      dsimp only [denom] at h; nlinarith [sq_nonneg (p.val.1 - 1)]
    have hp1 : p.val.1 = 1 := sub_eq_zero.mp (sq_eq_zero_iff.mp h1)
    have hp2 : p.val.2 = y_irr := sub_eq_zero.mp (sq_eq_zero_iff.mp h2)
    rcases p.property.2.2 with h0 | ⟨q, hq⟩
    · linarith
    · exact hy_irr_not_rat q (hq.trans hp2)
  let g : RationalComb → ℝ := fun p => (denom p)⁻¹
  have hg_cont : Continuous g := by
    refine Continuous.inv₀ ?_ (fun p => ne_of_gt (hdenom_pos p))
    exact (((continuous_fst.comp continuous_subtypeVal).sub continuous_const).pow 2).add
      (((continuous_snd.comp continuous_subtypeVal).sub continuous_const).pow 2)
  rcases PseudocompactSpace.bddAbove_range ⟨g, hg_cont⟩ with ⟨M, hM⟩
  let δ : ℝ := min (min y_irr (1 - y_irr)) (1 / (max M 1 + 1))
  have hδ_pos : 0 < δ := by
    dsimp only [δ]
    apply lt_min
    · exact lt_min hy_irr_pos (by linarith)
    · positivity
  rcases exists_rat_btwn (show y_irr < y_irr + δ by linarith) with ⟨q, hqlo, hqhi⟩
  have hq0 : (0 : ℝ) ≤ (q : ℝ) := by linarith
  have hq1 : (q : ℝ) ≤ 1 := by
    have : δ ≤ 1 - y_irr := le_trans (min_le_left _ _) (min_le_right _ _)
    linarith
  let p : RationalComb := ⟨(1, (q : ℝ)), ⟨zero_le_one, le_rfl⟩, ⟨hq0, hq1⟩, Or.inr ⟨q, rfl⟩⟩
  have hle : g p ≤ M := hM ⟨p, rfl⟩
  have hdiff : (q : ℝ) - y_irr < δ := by linarith
  have hdiff_pos : 0 < (q : ℝ) - y_irr := by linarith
  have hδ_le : δ ≤ 1 / (max M 1 + 1) := min_le_right _ _
  have hden_lt : denom p < 1 / (max M 1 + 1) := by
    have hden_eq : denom p = ((q : ℝ) - y_irr) ^ 2 := by simp only [sub_self, ne_eq,
        OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_add, denom, p]
    rw [hden_eq]
    have hlt1 : (q : ℝ) - y_irr < 1 := lt_of_lt_of_le hdiff
      (le_trans hδ_le (by
        rw [div_le_one (by positivity)]
        linarith [le_max_right M (1 : ℝ)]))
    nlinarith
  have hgp_gt : max M 1 + 1 < g p := by
    dsimp only [g]
    rw [← one_div, lt_div_iff₀ (hdenom_pos p)]
    have hmul : denom p * (max M 1 + 1) < 1 :=
      (lt_div_iff₀ (by positivity : (0 : ℝ) < max M 1 + 1)).mp hden_lt
    linarith
  linarith [le_max_left M (1 : ℝ)]

private lemma rationalComb_fullyT4Space : FullyT4Space RationalComb :=
  fullyT4Space_of_normalSpace_of_paracompactSpace

private lemma rationalComb_realcompactSpace : RealcompactSpace RationalComb := by
  refine RealcompactSpace.of_real_ultrafilters fun F hF => ?_
  by_contra hno
  push Not at hno
  have hex : ∀ x : RationalComb, ∃ U : Set RationalComb, IsOpen U ∧ x ∈ U ∧ U ∉ F := by
    intro x
    have hnot : ¬ (F : Filter RationalComb) ≤ 𝓝 x := hno x
    rw [Filter.not_le] at hnot
    rcases hnot with ⟨W, hWx, hWF⟩
    rcases mem_nhds_iff.mp hWx with ⟨U, hUW, hUopen, hxU⟩
    exact ⟨U, hUopen, hxU, fun hUF => hWF (Filter.mem_of_superset hUF hUW)⟩
  let U : RationalComb → Set RationalComb := fun x => Classical.choose (hex x)
  have hUo : ∀ x, IsOpen (U x) := fun x => (Classical.choose_spec (hex x)).1
  have hUm : ∀ x, x ∈ U x := fun x => (Classical.choose_spec (hex x)).2.1
  have hUn : ∀ x, U x ∉ F := fun x => (Classical.choose_spec (hex x)).2.2
  have hcov : (Set.univ : Set RationalComb) ⊆ ⋃ x, U x := fun x _ => mem_iUnion.mpr ⟨x, hUm x⟩
  rcases isLindelof_univ.elim_countable_subcover U hUo hcov with ⟨C, hCcnt, hCcov⟩
  have hCne : C.Nonempty := by
    let p₀ : RationalComb := ⟨(0, 0), rationalComb_spine_mem 0 ⟨le_rfl, zero_le_one⟩⟩
    rcases mem_iUnion₂.mp (hCcov (mem_univ p₀)) with ⟨c, hcC, _⟩
    exact ⟨c, hcC⟩
  rcases hCcnt.exists_eq_range hCne with ⟨seq, hseq⟩
  have hcov' : ∀ x : RationalComb, ∃ n : ℕ, x ∈ U (seq n) := by
    intro x
    rcases mem_iUnion₂.mp (hCcov (mem_univ x)) with ⟨c, hcC, hxc⟩
    rw [hseq] at hcC
    rcases hcC with ⟨n, rfl⟩
    exact ⟨n, hxc⟩
  rcases hF.exists_closed_of_countable_cover (fun n => U (seq n)) (fun n => hUo (seq n)) hcov' with
    ⟨n, A, _, hAF, hAU⟩
  exact hUn (seq n) (Filter.mem_of_superset hAF hAU)

end RationalCombSection

/-! ### Part 2: `OpenExtension (CofiniteTopology BigIdx)` (solves `TBE-OP-8581`) -/

section LargeFPPSepsSection

/-- Index type of cardinality `succ (2 ^ 𝔠)` in `Type 0`. -/
private abbrev BigIdx : Type := (Order.succ (2 ^ Cardinal.continuum : Cardinal.{0})).ord.ToType

private lemma mk_bigIdx : #BigIdx = Order.succ (2 ^ Cardinal.continuum : Cardinal.{0}) := by
  simp only [BigIdx, mk_toType, card_ord]

private lemma two_pow_continuum_lt_mk_bigIdx : 2 ^ Cardinal.continuum < #BigIdx := by
  rw [mk_bigIdx]
  exact Order.lt_succ _

private abbrev LargeCofiniteExt : Type := OpenExtension (CofiniteTopology BigIdx)

private lemma fixedPointProperty_largeCofiniteExt : FixedPointProperty LargeCofiniteExt :=
  OpenExtension.fixedPointProperty

private lemma not_card_le_largeCofiniteExt :
    ¬ (#LargeCofiniteExt ≤ 2 ^ Cardinal.continuum) := by
  intro hle
  have h1 : #BigIdx ≤ #LargeCofiniteExt :=
    Cardinal.mk_le_of_injective
      (f := fun x : BigIdx => (OpenExtension.some (CofiniteTopology.of x) : LargeCofiniteExt))
      (fun _ _ h => CofiniteTopology.of.injective (OpenExtension.some_injective h))
  exact not_lt_of_ge (h1.trans hle) two_pow_continuum_lt_mk_bigIdx

private lemma hereditarilySeparableSpace_largeCofiniteExt :
    HereditarilySeparableSpace LargeCofiniteExt := by
  refine ⟨fun S => ?_⟩
  by_cases hcnt : S.Countable
  · have : Countable S := hcnt.to_subtype
    exact inferInstance
  · have hinf_sub : (OpenExtension.some ⁻¹' S : Set (CofiniteTopology BigIdx)).Infinite := by
      intro hfin
      apply hcnt
      have hsub : S ⊆ insert OpenExtension.point
          (OpenExtension.some '' (OpenExtension.some ⁻¹' S)) := by
        intro z hz
        cases z with
        | none => exact Or.inl rfl
        | some x => exact Or.inr ⟨x, hz, rfl⟩
      exact ((hfin.image _).insert _).countable.mono hsub
    let emb := hinf_sub.natEmbedding
    let D₀ : Set (CofiniteTopology BigIdx) := range (fun n : ℕ => (emb n).val)
    have hD₀sub : D₀ ⊆ OpenExtension.some ⁻¹' S := by
      rintro _ ⟨n, rfl⟩
      exact (emb n).property
    have hD₀_inf : D₀.Infinite :=
      Set.infinite_range_of_injective (Subtype.val_injective.comp emb.injective)
    have hD₀_cnt : D₀.Countable := Set.countable_range _
    let D : Set S := {z : S | ∃ x ∈ D₀, OpenExtension.some x = z.val}
    have hD_cnt : D.Countable := by
      have hsub : D ⊆ (fun x : D₀ =>
          (⟨OpenExtension.some x.val, hD₀sub x.property⟩ : S)) '' Set.univ := by
        rintro ⟨z, hzS⟩ ⟨x, hxD, rfl⟩
        exact ⟨⟨x, hxD⟩, mem_univ _, rfl⟩
      have : Countable D₀ := hD₀_cnt.to_subtype
      exact (Set.countable_univ.image _).mono hsub
    refine ⟨⟨D, hD_cnt, ?_⟩⟩
    rw [dense_iff_inter_open]
    intro U hUopen ⟨z, hzU⟩
    rcases isOpen_induced_iff.mp hUopen with ⟨V, hVopen, hVeq⟩
    have hzV : z.val ∈ V := by rw [← hVeq] at hzU; exact hzU
    by_cases hVuniv : V = Set.univ
    · rcases hD₀_inf.nonempty with ⟨x, hxD⟩
      refine ⟨⟨OpenExtension.some x, hD₀sub hxD⟩, ?_, ⟨x, hxD, rfl⟩⟩
      rw [← hVeq, mem_preimage, hVuniv]
      trivial
    · have hVopen' : IsOpen (OpenExtension.some ⁻¹' V : Set (CofiniteTopology BigIdx)) :=
        (OpenExtension.isOpen_iff.mp hVopen).1
      have hVne : (OpenExtension.some ⁻¹' V : Set (CofiniteTopology BigIdx)).Nonempty := by
        cases hzv : z.val with
        | none =>
          have hptV : OpenExtension.point ∈ V := by
            change (Option.none : OpenExtension (CofiniteTopology BigIdx)) ∈ V
            rw [← hzv]
            exact hzV
          exact absurd ((OpenExtension.isOpen_iff.mp hVopen).2 hptV) hVuniv
        | some x =>
          refine ⟨x, ?_⟩
          change (Option.some x : OpenExtension (CofiniteTopology BigIdx)) ∈ V
          rw [← hzv]
          exact hzV
      have hcompl_fin : (OpenExtension.some ⁻¹' V : Set (CofiniteTopology BigIdx))ᶜ.Finite :=
        (CofiniteTopology.isOpen_iff.mp hVopen') hVne
      rcases (hD₀_inf.sdiff hcompl_fin).nonempty with ⟨x, hxD, hxV⟩
      have hxV' : OpenExtension.some x ∈ V := by
        by_contra hnot
        exact hxV hnot
      refine ⟨⟨OpenExtension.some x, hD₀sub hxD⟩, ?_, ⟨x, hxD, rfl⟩⟩
      rw [← hVeq]
      exact hxV'

end LargeFPPSepsSection

/-! ### Main Solution Theorems -/

section Theorems

/-- Solution to `TBE-OP-8233`: completely regular, fixed-point property, not Baire. -/
theorem tbe_op_8233 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8233 :=
  ⟨RationalComb, inferInstance, inferInstance,
    rationalComb_fixedPointProperty, rationalComb_not_baireSpace⟩

/-- Solution to `TBE-OP-8377`: fixed-point property, fully normal, not second category. -/
theorem tbe_op_8377 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8377 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    ⟨rationalComb_fullyT4Space, inferInstance⟩, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-8378`: fixed-point property, perfectly normal, not second category. -/
theorem tbe_op_8378 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8378 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    inferInstance, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-8380`: fixed-point property, regular, not Baire. -/
theorem tbe_op_8380 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8380 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    inferInstance, rationalComb_not_baireSpace⟩

/-- Solution to `TBE-OP-8435`: completely regular, fixed-point property, not second category. -/
theorem tbe_op_8435 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8435 :=
  ⟨RationalComb, inferInstance, inferInstance,
    rationalComb_fixedPointProperty, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-8504`: fixed-point property, metrizable, not second category. -/
theorem tbe_op_8504 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8504 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    inferInstance, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-8581`: fixed-point property, hereditarily separable,
not card `≤ 2 ^ 𝔠`. -/
theorem tbe_op_8581 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8581 :=
  ⟨LargeCofiniteExt, inferInstance, fixedPointProperty_largeCofiniteExt,
    hereditarilySeparableSpace_largeCofiniteExt, not_card_le_largeCofiniteExt⟩

/-- Solution to `TBE-OP-8753`: fixed-point property, not Baire, not pseudocompact. -/
theorem tbe_op_8753 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8753 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    rationalComb_not_baireSpace, rationalComb_not_pseudocompactSpace⟩

/-- Solution to `TBE-OP-8915`: fixed-point property, regular, not second category. -/
theorem tbe_op_8915 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8915 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    inferInstance, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-8922`: fixed-point property, fully normal, not Baire. -/
theorem tbe_op_8922 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8922 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    ⟨rationalComb_fullyT4Space, inferInstance⟩, rationalComb_not_baireSpace⟩

/-- Solution to `TBE-OP-8923`: fixed-point property, perfectly normal, not Baire. -/
theorem tbe_op_8923 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8923 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    inferInstance, rationalComb_not_baireSpace⟩

/-- Solution to `TBE-OP-8975`: fixed-point property, realcompact, not second category. -/
theorem tbe_op_8975 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier8975 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    rationalComb_realcompactSpace, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-9040`: fixed-point property, metrizable, not Baire. -/
theorem tbe_op_9040 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9040 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    inferInstance, rationalComb_not_baireSpace⟩

/-- Solution to `TBE-OP-9330`: fixed-point property, not pseudocompact, not second category. -/
theorem tbe_op_9330 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9330 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    rationalComb_not_pseudocompactSpace, not_not.mpr rationalComb_isMeagre⟩

/-- Solution to `TBE-OP-9576`: fixed-point property, realcompact, not Baire. -/
theorem tbe_op_9576 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9576 :=
  ⟨RationalComb, inferInstance, rationalComb_fixedPointProperty,
    rationalComb_realcompactSpace, rationalComb_not_baireSpace⟩

end Theorems

end

end TopologyByExample.OpenProblems.Solutions.TbeOpBatch47

end _Consolidated_001

-- Source: TbeOpNonNormalGroups.lean
section _Consolidated_002

/-!
# Solutions to 8 frontier open problems on non-normal topological groups

We prove 8 frontier-mined open problems on non-normal topological groups in ZFC using two
constructions. Four are recorded from this module (`TBE-OP-10266`, `10541`, `9964` and `10644`);
`TBE-OP-9748`, `9773`, `10542` and `10647` are alternative proofs of problems already recorded
from other proofs.

1. `SigmaZMod2 × (ℝ → ZMod 2)` (4 problems: `TBE-OP-10266`, `10541`, `9964`, `10644`):
   the product of the `Σ`-product `Σ(ℝ → ZMod 2)` (countably supported functions `ℝ → ZMod 2`)
   with the compact cube `ℝ → ZMod 2`. It is a countably compact (hence pseudocompact, countably
   paracompact, and countably metacompact) topological abelian group, yet not normal (witnessed by
   the diagonal `{(x, x)}` and `Σ × {const 1}`, following Tamano's theorem).
2. `CountableSupportPiReal` (`Set ℝ → ℝ` with the countable-support P-space topology; 4 problems:
   `TBE-OP-9748`, `9773`, `10542`, `10647`): a T₁ P-space topological additive group (hence
   sequentially discrete, without nontrivial convergent sequences, and anticompact) that is not
   normal by a cardinal-shifted version of A. H. Stone's 1948 proof on `ω₁` recursion steps.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.OpenProblems.Solutions

namespace NonNormalGroups

/-! ### Part 1: `SigmaZMod2 × (ℝ → ZMod 2)` -/

/-- Discrete topology on `ZMod 2`. -/
private local instance instTopZMod2 : TopologicalSpace (ZMod 2) := ⊥
private local instance : DiscreteTopology (ZMod 2) := ⟨rfl⟩

/-- The `Σ`-product of `ℝ`-many copies of `ZMod 2`: functions `ℝ → ZMod 2` with countable
support. -/
private def sigmaZMod2Subgroup : AddSubgroup (ℝ → ZMod 2) where
  carrier := {f : ℝ → ZMod 2 | {r : ℝ | f r ≠ 0}.Countable}
  add_mem' {f g} hf hg := by
    refine (hf.union hg).mono fun r hr ↦ ?_
    by_contra h
    simp only [mem_union, mem_ofPred_eq, not_or, not_ne_iff] at h
    exact hr (by simp only [Pi.add_apply, h.1, h.2, add_zero])
  zero_mem' := by simp only [ne_eq, mem_ofPred_eq, Pi.zero_apply, not_true_eq_false, ofPred_false,
      countable_empty]
  neg_mem' {f} hf := by simpa only [ne_eq, mem_ofPred_eq, Pi.neg_apply,
      ZMod.neg_eq_self_mod_two] using hf

private abbrev SigmaZMod2 : Type := sigmaZMod2Subgroup

private abbrev SigmaTimesCube : Type := SigmaZMod2 × (ℝ → ZMod 2)

private theorem admitsTopologicalGroupStructure_sigmaTimesCube :
    AdmitsTopologicalGroupStructure SigmaTimesCube := by
  let g : Group SigmaTimesCube := inferInstanceAs (Group (Multiplicative SigmaTimesCube))
  exact ⟨g, @IsTopologicalGroup.mk _ _ g
    (@ContinuousMul.mk _ _ g.toMul continuous_add)
    (@ContinuousInv.mk _ _ g.toInv continuous_neg)⟩

private theorem seqCompactSpace_sigmaZMod2 : SeqCompactSpace SigmaZMod2 := by
  classical
  refine ⟨fun u _ ↦ ?_⟩
  let C : Set ℝ := ⋃ n : ℕ, {r : ℝ | (u n).val r ≠ 0}
  have hC : C.Countable := countable_iUnion fun n ↦ (u n).property
  have : Countable C := hC.to_subtype
  let v : ℕ → (C → ZMod 2) := fun n c ↦ (u n).val c.val
  obtain ⟨limC, -, φ, hφ_mono, hφ_lim⟩ :=
    isSeqCompact_univ (x := v) (fun _ ↦ trivial)
  let x : ℝ → ZMod 2 := fun r ↦ if hr : r ∈ C then limC ⟨r, hr⟩ else 0
  have hx_mem : x ∈ sigmaZMod2Subgroup :=
    hC.mono fun r hr ↦ by
      by_contra hnr
      exact hr (by simp only [hnr, ↓reduceDIte, x])
  refine ⟨⟨x, hx_mem⟩, trivial, φ, hφ_mono, ?_⟩
  rw [tendsto_subtype_rng, tendsto_pi_nhds]
  intro r
  by_cases hr : r ∈ C
  · have hcoord := (tendsto_pi_nhds.1 hφ_lim) ⟨r, hr⟩
    simpa [x, hr, v, Function.comp] using hcoord
  · have hzero : ∀ n : ℕ, (u (φ n)).val r = 0 := fun n ↦ by
      by_contra hne
      exact hr (mem_iUnion.2 ⟨φ n, hne⟩)
    simp only [Function.comp_apply, hzero, hr, ↓reduceDIte, nhds_discrete, pure_zero, tendsto_zero,
        eventually_atTop, implies_true, exists_const, x]

private theorem countablyCompactSpace_sigmaTimesCube :
    CountablyCompactSpace SigmaTimesCube := by
  have : SeqCompactSpace SigmaZMod2 := seqCompactSpace_sigmaZMod2
  have : CountablyCompactSpace SigmaZMod2 := inferInstance
  refine ⟨isCountablyCompact_iff_countable_open_cover.2 fun U hUo hcov ↦ ?_⟩
  let W : Finset ℕ → Set SigmaZMod2 := fun F ↦
    {x | ∃ V : Set SigmaZMod2, IsOpen V ∧ x ∈ V ∧
      V ×ˢ (Set.univ : Set (ℝ → ZMod 2)) ⊆ ⋃ i ∈ F, U i}
  have hWo : ∀ F : Finset ℕ, IsOpen (W F) := fun F ↦ by
    rw [isOpen_iff_forall_mem_open]
    rintro x ⟨V, hVo, hxV, hVsub⟩
    exact ⟨V, fun y hy ↦ ⟨V, hVo, hy, hVsub⟩, hVo, hxV⟩
  have hWcov : (Set.univ : Set SigmaZMod2) ⊆ ⋃ F : Finset ℕ, W F := by
    intro x _
    have hslice : IsCompact (({x} : Set SigmaZMod2) ×ˢ (Set.univ : Set (ℝ → ZMod 2))) :=
      isCompact_singleton.prod isCompact_univ
    obtain ⟨F, hF⟩ := hslice.elim_finite_subcover U hUo fun p _ ↦ hcov trivial
    have hUopen : IsOpen (⋃ i ∈ F, U i) := isOpen_biUnion fun i _ ↦ hUo i
    obtain ⟨V, V', hVo, _, hxV, hV'univ, hprod⟩ :=
      generalized_tube_lemma isCompact_singleton isCompact_univ hUopen hF
    refine mem_iUnion.2 ⟨F, V, hVo, hxV rfl, ?_⟩
    exact (Set.prod_mono Subset.rfl hV'univ).trans hprod
  obtain ⟨𝒯, h𝒯⟩ :=
    (CountablyCompactSpace.isCountablyCompact_univ (E := SigmaZMod2)).elim_finite_subcover hWo hWcov
  classical
  refine ⟨𝒯.biUnion id, fun ⟨x, z⟩ _ ↦ ?_⟩
  obtain ⟨F, hF𝒯, V, _, hxV, hVsub⟩ := mem_iUnion₂.1 (h𝒯 (mem_univ x))
  obtain ⟨i, hiF, hxz⟩ := mem_iUnion₂.1 (hVsub (show (x, z) ∈ V ×ˢ Set.univ from ⟨hxV, trivial⟩))
  exact mem_iUnion₂.2 ⟨i, Finset.mem_biUnion.2 ⟨F, hF𝒯, hiF⟩, hxz⟩

private theorem not_normalSpace_sigmaTimesCube : ¬ NormalSpace SigmaTimesCube := by
  classical
  intro hnorm
  let A : Set SigmaTimesCube := {p | p.1.val = p.2}
  let c1 : ℝ → ZMod 2 := fun _ ↦ 1
  let B : Set SigmaTimesCube := Set.univ ×ˢ {c1}
  have hAcl : IsClosed A := isClosed_eq continuous_subtypeVal.fst' continuous_snd
  have hBcl : IsClosed B := isClosed_univ.prod isClosed_singleton
  have hdisj : Disjoint A B := by
    rw [disjoint_left]
    rintro ⟨x, z⟩ hxA ⟨_, hzB⟩
    have hx1 : x.val = c1 := hxA.trans hzB
    have hsupp : {r : ℝ | x.val r ≠ 0} = Set.univ := by
      ext r; simp only [hx1, ne_eq, one_ne_zero, not_false_eq_true, ofPred_true, mem_univ, c1]
    have hcount : {r : ℝ | x.val r ≠ 0}.Countable := x.property
    rw [hsupp] at hcount
    exact Cardinal.not_countable_real (by simpa only using hcount)
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := normal_separation hAcl hBcl hdisj
  -- For each `x : SigmaZMod2`, pick finite sets `Fx x` and `Gx x`.
  have hpickV : ∀ x : SigmaZMod2, ∃ F : Finset ℝ,
      {y : SigmaZMod2 | ∀ r ∈ F, y.val r = x.val r} ×ˢ
        {z : ℝ → ZMod 2 | ∀ r ∈ F, z r = 1} ⊆ V := by
    intro x
    have hmem : (x, c1) ∈ V := hBV ⟨trivial, rfl⟩
    rw [isOpen_prod_iff] at hVo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hc1U₂, hprod⟩ := hVo x c1 hmem
    obtain ⟨W₁, hW₁o, hW₁eq⟩ := isOpen_induced_iff.1 hU₁o
    rw [isOpen_pi_iff] at hW₁o hU₂o
    obtain ⟨F₁, u₁, hu₁, hF₁⟩ := hW₁o x.val (by rwa [← hW₁eq] at hxU₁)
    obtain ⟨F₂, u₂, hu₂, hF₂⟩ := hU₂o c1 hc1U₂
    refine ⟨F₁ ∪ F₂, fun ⟨y, z⟩ ⟨hy, hz⟩ ↦ hprod ⟨?_, ?_⟩⟩
    · rw [← hW₁eq]
      exact hF₁ fun r hr ↦ by rw [hy r (Finset.mem_union_left _ hr)]; exact (hu₁ r hr).2
    · exact hF₂ fun r hr ↦ by rw [hz r (Finset.mem_union_right _ hr)]; exact (hu₂ r hr).2
  have hpickU : ∀ x : SigmaZMod2, ∃ G : Finset ℝ,
      {y : SigmaZMod2 | ∀ r ∈ G, y.val r = x.val r} ×ˢ
        {z : ℝ → ZMod 2 | ∀ r ∈ G, z r = x.val r} ⊆ U := by
    intro x
    have hmem : (x, x.val) ∈ U := hAU rfl
    rw [isOpen_prod_iff] at hUo
    obtain ⟨U₁, U₂, hU₁o, hU₂o, hxU₁, hxU₂, hprod⟩ := hUo x x.val hmem
    obtain ⟨W₁, hW₁o, hW₁eq⟩ := isOpen_induced_iff.1 hU₁o
    rw [isOpen_pi_iff] at hW₁o hU₂o
    obtain ⟨G₁, u₁, hu₁, hG₁⟩ := hW₁o x.val (by rwa [← hW₁eq] at hxU₁)
    obtain ⟨G₂, u₂, hu₂, hG₂⟩ := hU₂o x.val hxU₂
    refine ⟨G₁ ∪ G₂, fun ⟨y, z⟩ ⟨hy, hz⟩ ↦ hprod ⟨?_, ?_⟩⟩
    · rw [← hW₁eq]
      exact hG₁ fun r hr ↦ by rw [hy r (Finset.mem_union_left _ hr)]; exact (hu₁ r hr).2
    · exact hG₂ fun r hr ↦ by rw [hz r (Finset.mem_union_right _ hr)]; exact (hu₂ r hr).2
  choose Fx hFx using hpickV
  choose Gx hGx using hpickU
  -- Helper: indicator of a countable set `S ⊆ ℝ` lies in `SigmaZMod2`.
  let ind : ∀ S : Set ℝ, S.Countable → SigmaZMod2 := fun S hS ↦
    ⟨fun r ↦ if r ∈ S then 1 else 0, hS.mono fun r hr ↦ by
      by_contra hnr; exact hr (by simp only [hnr, ↓reduceIte])⟩
  -- Recursively build an increasing chain of countable sets `C n`.
  let step : {S : Set ℝ // S.Countable} → {S : Set ℝ // S.Countable} := fun ⟨S, hS⟩ ↦
    let x := ind S hS
    ⟨S ∪ (Fx x : Set ℝ) ∪ (Gx x : Set ℝ),
      (hS.union (Fx x).countable_toSet).union (Gx x).countable_toSet⟩
  let seq : ℕ → {S : Set ℝ // S.Countable} := Nat.rec ⟨∅, countable_empty⟩ (fun _ prev ↦ step prev)
  have hseq_mono : ∀ {m n : ℕ}, m ≤ n → (seq m).val ⊆ (seq n).val := by
    intro m n hmn
    induction hmn with
    | refl => exact Subset.rfl
    | @step k _ ih =>
      exact ih.trans (fun r hr ↦ Or.inl (Or.inl hr))
  let C : Set ℝ := ⋃ n : ℕ, (seq n).val
  have hC : C.Countable := countable_iUnion fun n ↦ (seq n).property
  let x : SigmaZMod2 := ind C hC
  -- Since `Gx x` is finite, `Gx x ∩ C ⊆ (seq N).val` for some `N : ℕ`.
  have hchooseN : ∀ r : {r : ℝ // r ∈ Gx x ∧ r ∈ C}, ∃ n : ℕ, r.val ∈ (seq n).val := fun r ↦
    mem_iUnion.1 r.property.2
  choose idx hidx using hchooseN
  have hfin_inter : ({r : ℝ | r ∈ Gx x ∧ r ∈ C}).Finite :=
    (Gx x).finite_toSet.subset fun _ h ↦ h.1
  let : Fintype {r : ℝ // r ∈ Gx x ∧ r ∈ C} := hfin_inter.fintype
  let N : ℕ := Finset.univ.sup idx
  have hGxC : ∀ r ∈ Gx x, r ∈ C → r ∈ (seq N).val := fun r hrG hrC ↦
    hseq_mono (Finset.le_sup (f := idx) (Finset.mem_univ ⟨r, hrG, hrC⟩)) (hidx ⟨r, hrG, hrC⟩)
  let xN : SigmaZMod2 := ind (seq N).val (seq N).property
  have hFxN_sub : (Fx xN : Set ℝ) ⊆ C := fun r hr ↦
    mem_iUnion.2 ⟨N + 1, Or.inl (Or.inr hr)⟩
  -- Build `(y, z) ∈ U ∩ V`:
  -- `y` agrees with `xN` on `Fx xN` and with `x` on `Gx x`;
  -- `z` agrees with `1` on `Fx xN` and with `x` on `Gx x`.
  let yfun : ℝ → ZMod 2 := fun r ↦ if r ∈ Fx xN then xN.val r else if r ∈ Gx x then x.val r else 0
  have hy_mem : yfun ∈ sigmaZMod2Subgroup :=
    ((Fx xN).countable_toSet.union (Gx x).countable_toSet).mono fun r hr ↦ by
      by_contra hnr
      simp only [mem_union, Finset.mem_coe, not_or] at hnr
      exact hr (by simp only [hnr.1, ↓reduceIte, hnr.2, yfun])
  let y : SigmaZMod2 := ⟨yfun, hy_mem⟩
  let z : ℝ → ZMod 2 := fun r ↦ if r ∈ Fx xN then 1 else if r ∈ Gx x then x.val r else 0
  have hy_V : (y, z) ∈ V := by
    apply hFx xN
    exact ⟨fun r hr ↦ by simp [y, yfun, hr], fun r hr ↦ by simp [z, hr]⟩
  have hy_U : (y, z) ∈ U := by
    apply hGx x
    refine ⟨fun r hrG ↦ ?_, fun r hrG ↦ ?_⟩
    · by_cases hrF : r ∈ Fx xN
      · have hrC : r ∈ C := hFxN_sub hrF
        have hrN : r ∈ (seq N).val := hGxC r hrG hrC
        simp only [hrF, ↓reduceIte, hrN, hrC, yfun, xN, ind, x, y]
      · simp only [hrF, ↓reduceIte, hrG, yfun, y]
    · by_cases hrF : r ∈ Fx xN
      · have hrC : r ∈ C := hFxN_sub hrF
        simp only [hrF, ↓reduceIte, hrC, z, x, ind]
      · simp only [hrF, ↓reduceIte, hrG, z]
  exact Set.disjoint_left.1 hUV hy_U hy_V

/-! ### Part 2: `CountableSupportPiReal` (`Set ℝ → ℝ` with countable-support P-space topology) -/

/-- `Set ℝ → ℝ` equipped with the countable-support P-space topology: a subset `U` is open iff
every `f ∈ U` has a countable set `C ⊆ Set ℝ` such that all `g` agreeing with `f` on `C` lie in
`U`. -/
private structure CountableSupportPiReal : Type where
  toFun : Set ℝ → ℝ

private def csPiRealEquiv : CountableSupportPiReal ≃ (Set ℝ → ℝ) where
  toFun := CountableSupportPiReal.toFun
  invFun := CountableSupportPiReal.mk
  left_inv _ := rfl
  right_inv _ := rfl

private instance : AddCommGroup CountableSupportPiReal :=
  csPiRealEquiv.addCommGroup

private instance : TopologicalSpace CountableSupportPiReal where
  IsOpen U := ∀ f ∈ U, ∃ C : Set (Set ℝ), C.Countable ∧
    ∀ g : CountableSupportPiReal, (∀ A ∈ C, g.toFun A = f.toFun A) → g ∈ U
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter s t hs ht f hf := by
    obtain ⟨C₁, hC₁, hs₁⟩ := hs f hf.1
    obtain ⟨C₂, hC₂, ht₂⟩ := ht f hf.2
    exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun g hg ↦
      ⟨hs₁ g fun A hA ↦ hg A (Or.inl hA), ht₂ g fun A hA ↦ hg A (Or.inr hA)⟩⟩
  isOpen_sUnion S hS f hf := by
    obtain ⟨U, hUS, hfU⟩ := mem_sUnion.1 hf
    obtain ⟨C, hC, hCU⟩ := hS U hUS f hfU
    exact ⟨C, hC, fun g hg ↦ mem_sUnion.2 ⟨U, hUS, hCU g hg⟩⟩

private instance : IsTopologicalAddGroup CountableSupportPiReal where
  continuous_add := by
    rw [continuous_def]
    intro U hUo
    rw [isOpen_prod_iff]
    intro f g hfg
    obtain ⟨C, hC, hCU⟩ := hUo (f + g) hfg
    let U₁ : Set CountableSupportPiReal := {f' | ∀ A ∈ C, f'.toFun A = f.toFun A}
    let U₂ : Set CountableSupportPiReal := {g' | ∀ A ∈ C, g'.toFun A = g.toFun A}
    have hU₁o : IsOpen U₁ := fun f' hf' ↦ ⟨C, hC, fun h hh A hA ↦ (hh A hA).trans (hf' A hA)⟩
    have hU₂o : IsOpen U₂ := fun g' hg' ↦ ⟨C, hC, fun h hh A hA ↦ (hh A hA).trans (hg' A hA)⟩
    refine ⟨U₁, U₂, hU₁o, hU₂o, fun _ _ ↦ rfl, fun _ _ ↦ rfl, ?_⟩
    rintro ⟨f', g'⟩ ⟨hf', hg'⟩
    exact hCU (f' + g') fun A hA ↦ by
      change f'.toFun A + g'.toFun A = f.toFun A + g.toFun A
      rw [hf' A hA, hg' A hA]
  continuous_neg := by
    rw [continuous_def]
    intro U hUo f hf
    obtain ⟨C, hC, hCU⟩ := hUo (-f) hf
    exact ⟨C, hC, fun g hg ↦ hCU (-g) fun A hA ↦ by
      change -g.toFun A = -f.toFun A
      rw [hg A hA]⟩

private theorem admitsTopologicalGroupStructure_csPiReal :
    AdmitsTopologicalGroupStructure CountableSupportPiReal := by
  let g : Group CountableSupportPiReal :=
    inferInstanceAs (Group (Multiplicative CountableSupportPiReal))
  exact ⟨g, @IsTopologicalGroup.mk _ _ g
    (@ContinuousMul.mk _ _ g.toMul continuous_add)
    (@ContinuousInv.mk _ _ g.toInv continuous_neg)⟩

private instance : PSpace CountableSupportPiReal where
  isOpen_of_isGδ s hs := by
    obtain ⟨𝒰, h𝒰o, h𝒰c, rfl⟩ := hs
    intro f hf
    have hchoose : ∀ U : 𝒰, ∃ C : Set (Set ℝ), C.Countable ∧
        ∀ g : CountableSupportPiReal, (∀ A ∈ C, g.toFun A = f.toFun A) → g ∈ U.val :=
      fun U ↦ h𝒰o U.val U.property f (mem_sInter.1 hf U.val U.property)
    choose C hCc hCU using hchoose
    have : Countable 𝒰 := h𝒰c.to_subtype
    refine ⟨⋃ U : 𝒰, C U, countable_iUnion hCc, fun g hg U hU𝒰 ↦ ?_⟩
    exact hCU ⟨U, hU𝒰⟩ g fun A hA ↦ hg A (mem_iUnion.2 ⟨⟨U, hU𝒰⟩, hA⟩)

private instance : SequentiallyDiscreteSpace CountableSupportPiReal where
  eventually_eq_of_tendsto u f hu := by
    have hpick : ∀ n : ℕ, ∃ A : Set ℝ, u n ≠ f → (u n).toFun A ≠ f.toFun A := fun n ↦ by
      by_cases h : u n = f
      · exact ⟨∅, fun hc ↦ (hc h).elim⟩
      · have hne : ∃ A : Set ℝ, (u n).toFun A ≠ f.toFun A := by
          by_contra hall
          push Not at hall
          apply h
          cases h1 : u n
          cases f
          congr 1
          ext A
          simpa only [h1] using hall A
        obtain ⟨A, hA⟩ := hne
        exact ⟨A, fun _ ↦ hA⟩
    choose As hAs using hpick
    let C : Set (Set ℝ) := range As
    have hC : C.Countable := countable_range As
    let U : Set CountableSupportPiReal := {g | ∀ A ∈ C, g.toFun A = f.toFun A}
    have hUo : IsOpen U := fun g hg ↦ ⟨C, hC, fun h hh A hA ↦ (hh A hA).trans (hg A hA)⟩
    filter_upwards [hu.eventually (hUo.mem_nhds fun _ _ ↦ rfl)] with n hn
    by_contra hne
    exact hAs n hne (hn (As n) ⟨n, rfl⟩)

private theorem not_hasNontrivialConvergentSequence_csPiReal :
    ¬ HasNontrivialConvergentSequence CountableSupportPiReal := by
  rintro ⟨f, x, hinj, hlim⟩
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hlim
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  exact Nat.ne_of_lt (Nat.lt_succ_self N)
    (hinj ((hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm))

private theorem anticompactSpace_csPiReal : AnticompactSpace CountableSupportPiReal := by
  refine ⟨fun K hK ↦ ?_⟩
  by_contra hinf
  have : Infinite K := Set.infinite_coe_iff.2 hinf
  let y : ℕ ↪ K := Infinite.natEmbedding K
  -- `CountableSupportPiReal` is T₁, so every countable set is closed; hence `y '' univ` is a
  -- closed discrete infinite subset of `K`.
  have hT1 : ∀ a : CountableSupportPiReal, IsClosed ({a} : Set CountableSupportPiReal) := fun a ↦ by
    rw [← isOpen_compl_iff]
    intro b hb
    have hne : ∃ A : Set ℝ, b.toFun A ≠ a.toFun A := by
      by_contra h
      push Not at h
      exact hb (by cases b; cases a; congr 1; exact funext h)
    obtain ⟨A, hA⟩ := hne
    exact ⟨{A}, countable_singleton A, fun g hg heq ↦
      hA (by rw [← hg A rfl, congrArg CountableSupportPiReal.toFun heq])⟩
  let C : ℕ → Set CountableSupportPiReal := fun n ↦ ⋃ k : {k : ℕ // n ≤ k}, {(y k.val).val}
  have hC_cl : ∀ n, IsClosed (C n) := fun n ↦ by
    rw [← isOpen_compl_iff]
    have heq : (C n)ᶜ =
        ⋂ k : {k : ℕ // n ≤ k}, ({(y k.val).val} : Set CountableSupportPiReal)ᶜ := by
      ext z; simp only [iUnion_singleton_eq_range, mem_compl_iff, mem_range, eq_comm,
          Subtype.exists, exists_prop, not_exists, not_and, mem_iInter, mem_singleton_iff,
          Subtype.forall, C]
    rw [heq]
    exact PSpace.isOpen_iInter _ fun k ↦ (hT1 _).isOpen_compl
  have hcov : K ⊆ ⋃ n : ℕ, (C n)ᶜ := by
    intro z _
    by_cases hz : ∃ m : ℕ, (y m).val = z
    · obtain ⟨m, rfl⟩ := hz
      refine mem_iUnion.2 ⟨m + 1, ?_⟩
      rintro hmem
      obtain ⟨⟨k, hk⟩, hkeq⟩ := mem_iUnion.1 hmem
      have : k = m := y.injective (Subtype.ext hkeq.symm)
      omega
    · refine mem_iUnion.2 ⟨0, ?_⟩
      rintro hmem
      obtain ⟨⟨k, _⟩, hkeq⟩ := mem_iUnion.1 hmem
      exact hz ⟨k, hkeq.symm⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun n ↦ (C n)ᶜ)
    (fun n ↦ (hC_cl n).isOpen_compl) hcov
  let N : ℕ := t.sup id + 1
  obtain ⟨n, hnt, hyN⟩ := mem_iUnion₂.1 (ht (y N).property)
  have hn_le : n ≤ N := le_trans (Finset.le_sup (f := id) hnt) (Nat.le_succ _)
  exact hyN (mem_iUnion.2 ⟨⟨N, hn_le⟩, rfl⟩)

/-- For any `c : ℝ`, the set of functions taking every value other than `c` at most once is closed
in `CountableSupportPiReal`. -/
private theorem isClosed_subsingleton_ne (c : ℝ) :
    IsClosed {f : CountableSupportPiReal | ∀ r : ℝ, r ≠ c → (f.toFun ⁻¹' {r}).Subsingleton} := by
  rw [← isOpen_compl_iff]
  intro f hf
  simp only [mem_compl_iff, mem_ofPred_eq, not_forall] at hf
  obtain ⟨r, hrc, hnot⟩ := hf
  rw [Set.Subsingleton] at hnot
  push Not at hnot
  obtain ⟨X₁, hX₁, X₂, hX₂, hne⟩ := hnot
  refine ⟨{X₁, X₂}, (countable_singleton X₂).insert X₁, fun g hg hgA ↦ hne ?_⟩
  exact hgA r hrc
    (show g.toFun X₁ = r by rw [hg X₁ (Or.inl rfl)]; exact hX₁)
    (show g.toFun X₂ = r by rw [hg X₂ (Or.inr rfl)]; exact hX₂)

/-- There is an injection `OmegaOne × ℕ → ℝ` taking values at least `2`. -/
private theorem exists_omegaOne_nat_code :
    ∃ code : OmegaOne × ℕ → ℝ, Function.Injective code ∧ ∀ p, 2 ≤ code p := by
  have hcard : #(OmegaOne × ℕ) ≤ #ℝ := by
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, h1, Cardinal.mk_nat, Cardinal.mk_real]
    calc Cardinal.aleph 1 * ℵ₀ ≤ Cardinal.aleph 1 * Cardinal.aleph 1 := by
            gcongr; exact Cardinal.aleph0_le_aleph 1
      _ = Cardinal.aleph 1 := Cardinal.mul_eq_self (Cardinal.aleph0_le_aleph 1)
      _ ≤ 𝔠 := by
            rw [← Cardinal.succ_aleph0]
            exact Order.succ_le_of_lt Cardinal.aleph0_lt_continuum
  obtain ⟨⟨rawCode, hrawInj⟩⟩ := (Cardinal.le_def _ _).1 hcard
  refine ⟨fun p ↦ Real.exp (rawCode p) + 2,
    fun p q h ↦ hrawInj (Real.exp_injective (by linarith)),
    fun p ↦ by linarith [Real.exp_pos (rawCode p)]⟩

/-- Canonical enumeration of a countable set of subsets of `ℝ`. -/
private noncomputable def csStepEnum (S : {S : Set (Set ℝ) // S.Countable}) (x : S.val) : ℕ :=
  let : Countable S.val := S.property.to_subtype
  @Encodable.encode _ (Encodable.ofCountable _) x

private theorem csStepEnum_injective (S : {S : Set (Set ℝ) // S.Countable}) :
    Function.Injective (csStepEnum S) := fun x y h ↦ by
  let : Countable S.val := S.property.to_subtype
  exact @Encodable.encode_injective _ (Encodable.ofCountable _) x y h

private theorem csPiReal_disjoint_subsingleton :
    Disjoint
      {f : CountableSupportPiReal | ∀ r : ℝ, r ≠ 0 → (f.toFun ⁻¹' {r}).Subsingleton}
      {f : CountableSupportPiReal | ∀ r : ℝ, r ≠ 1 → (f.toFun ⁻¹' {r}).Subsingleton} := by
  rw [disjoint_left]
  intro f hf₀ hf₁
  have hinj : Function.Injective f.toFun := fun X₁ X₂ hEq ↦ by
    by_cases h0 : f.toFun X₁ = 0
    · exact hf₁ 0 (by norm_num) h0 (hEq.symm.trans h0)
    · exact hf₀ (f.toFun X₁) h0 rfl hEq.symm
  have hle : #(Set ℝ) ≤ #ℝ := Cardinal.mk_le_of_injective hinj
  rw [Cardinal.mk_set, Cardinal.mk_real] at hle
  exact not_lt_of_ge hle (Cardinal.cantor 𝔠)

/-- `CountableSupportPiReal` is not normal (cardinal-shifted A. H. Stone 1948 theorem). -/
private theorem not_normalSpace_csPiReal : ¬ NormalSpace CountableSupportPiReal := by
  classical
  intro hnorm
  let A₀ : Set CountableSupportPiReal :=
    {f | ∀ r : ℝ, r ≠ 0 → (f.toFun ⁻¹' {r}).Subsingleton}
  let A₁ : Set CountableSupportPiReal :=
    {f | ∀ r : ℝ, r ≠ 1 → (f.toFun ⁻¹' {r}).Subsingleton}
  obtain ⟨U, V, hUo, hVo, hA₀U, hA₁V, hUV⟩ :=
    normal_separation (isClosed_subsingleton_ne 0) (isClosed_subsingleton_ne 1)
      csPiReal_disjoint_subsingleton
  have hpickU : ∀ f : CountableSupportPiReal, ∃ C : Set (Set ℝ), C.Countable ∧
      (f ∈ A₀ → ∀ g : CountableSupportPiReal,
        (∀ A ∈ C, g.toFun A = f.toFun A) → g ∈ U) := fun f ↦ by
    by_cases hf : f ∈ A₀
    · obtain ⟨C, hC, hCU⟩ := hUo f (hA₀U hf)
      exact ⟨C, hC, fun _ ↦ hCU⟩
    · exact ⟨∅, countable_empty, fun h ↦ (hf h).elim⟩
  choose CU hCU_count hCU_sub using hpickU
  obtain ⟨code, hcode_inj, hcode_ge2⟩ := exists_omegaOne_nat_code
  let StepData := {S : Set (Set ℝ) // S.Countable}
  let enumData := csStepEnum
  have henumData_inj := csStepEnum_injective
  let recStep : ∀ (α : OmegaOne), (∀ β < α, StepData) → StepData := fun α prev ↦
    let prevU : Set (Set ℝ) := ⋃ β : {β : OmegaOne // β < α}, (prev β.val β.property).val
    let fFun : Set ℝ → ℝ := fun X ↦
      if hX : X ∈ prevU then
        let S_X : Set OmegaOne := {β : OmegaOne | ∃ h : β < α, X ∈ (prev β h).val}
        have hS_ne : S_X.Nonempty := by
          obtain ⟨⟨β, hβα⟩, hXβ⟩ := mem_iUnion.1 hX
          exact ⟨β, hβα, hXβ⟩
        let β₀ : OmegaOne := (wellFounded_lt (α := OmegaOne)).min S_X hS_ne
        have hβ₀ : β₀ ∈ S_X := (wellFounded_lt (α := OmegaOne)).min_mem S_X hS_ne
        code (β₀, enumData (prev β₀ hβ₀.1) ⟨X, hβ₀.2⟩)
      else 0
    have hprevCount : prevU.Countable := by
      have : Countable {β : OmegaOne // β < α} := OmegaOne.countable_Iio α
      exact countable_iUnion fun β ↦ (prev β.val β.property).property
    ⟨prevU ∪ CU ⟨fFun⟩, hprevCount.union (hCU_count ⟨fFun⟩)⟩
  let F : OmegaOne → StepData := WellFounded.fix (wellFounded_lt (α := OmegaOne)) recStep
  have hF_eq : ∀ α : OmegaOne, F α = recStep α (fun β _ ↦ F β) := fun α ↦
    WellFounded.fix_eq (wellFounded_lt (α := OmegaOne)) recStep α
  have hF_mono : ∀ {β α : OmegaOne}, β ≤ α → (F β).val ⊆ (F α).val := by
    intro β α hle
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Subset.rfl
    · intro X hX
      rw [hF_eq α]
      exact Or.inl (mem_iUnion.2 ⟨⟨β, hlt⟩, hX⟩)
  -- Define the global function `h : CountableSupportPiReal` using the global minimum `β_min(X)`.
  let Uall : Set (Set ℝ) := ⋃ α : OmegaOne, (F α).val
  let hFun : Set ℝ → ℝ := fun X ↦
    if hX : X ∈ Uall then
      let S_X : Set OmegaOne := {β : OmegaOne | X ∈ (F β).val}
      have hS_ne : S_X.Nonempty := mem_iUnion.1 hX
      let β₀ : OmegaOne := (wellFounded_lt (α := OmegaOne)).min S_X hS_ne
      have hβ₀ : X ∈ (F β₀).val := (wellFounded_lt (α := OmegaOne)).min_mem S_X hS_ne
      code (β₀, enumData (F β₀) ⟨X, hβ₀⟩)
    else 1
  -- Show `hFun` is injective on `Uall` and takes values `≥ 2` on `Uall`.
  have hhFun_ge2 : ∀ X ∈ Uall, 2 ≤ hFun X := fun X hX ↦ by
    simp only [hFun, hX, ↓reduceDIte]
    exact hcode_ge2 _
  have hhFun_inj : ∀ X₁ ∈ Uall, ∀ X₂ ∈ Uall, hFun X₁ = hFun X₂ → X₁ = X₂ := by
    have henum_eq : ∀ {β₁ β₂ : OmegaOne}, β₁ = β₂ →
        ∀ {x₁ : (F β₁).val} {x₂ : (F β₂).val},
          enumData (F β₁) x₁ = enumData (F β₂) x₂ → x₁.val = x₂.val := by
      rintro β _ rfl x₁ x₂ h
      exact congrArg Subtype.val (henumData_inj (F β) h)
    intro X₁ hX₁ X₂ hX₂ hEq
    simp only [hFun, hX₁, hX₂, ↓reduceDIte] at hEq
    have hpair := hcode_inj hEq
    exact henum_eq (congrArg Prod.fst hpair) (congrArg Prod.snd hpair)
  -- Therefore `h := ⟨hFun⟩ ∈ A₁`.
  have hh_mem : (⟨hFun⟩ : CountableSupportPiReal) ∈ A₁ := by
    intro r hr1 X₁ hX₁ X₂ hX₂
    have hX₁U : X₁ ∈ Uall := by
      by_contra hnot
      have : hFun X₁ = 1 := by simp only [hnot, ↓reduceDIte, hFun]
      exact hr1 (hX₁.symm.trans this)
    have hX₂U : X₂ ∈ Uall := by
      by_contra hnot
      have : hFun X₂ = 1 := by simp only [hnot, ↓reduceDIte, hFun]
      exact hr1 (hX₂.symm.trans this)
    exact hhFun_inj X₁ hX₁U X₂ hX₂U (hX₁.trans hX₂.symm)
  -- Since `⟨hFun⟩ ∈ A₁ ⊆ V`, pick a countable cylinder `G` around `⟨hFun⟩` inside `V`.
  obtain ⟨G, hGc, hGV⟩ := hVo ⟨hFun⟩ (hA₁V hh_mem)
  -- Since `G` is countable, `G ∩ Uall` is bounded below some `α₀ : OmegaOne`.
  have hpickα : ∀ X : Set ℝ, ∃ α : OmegaOne, X ∈ Uall → X ∈ (F α).val := fun X ↦ by
    by_cases hX : X ∈ Uall
    · obtain ⟨α, hα⟩ := mem_iUnion.1 hX
      exact ⟨α, fun _ ↦ hα⟩
    · exact ⟨⊥, fun h ↦ (hX h).elim⟩
  choose αOf hαOf using hpickα
  have hImg_count : (αOf '' G).Countable := hGc.image αOf
  have hexists_gt : ∃ α₀ : OmegaOne, ∀ β ∈ αOf '' G, β < α₀ := by
    by_contra h
    push Not at h
    have hcov : (Set.univ : Set OmegaOne) ⊆ ⋃ β ∈ αOf '' G, Iic β := by
      intro α _
      obtain ⟨β, hβmem, hαβ⟩ := h α
      exact mem_biUnion hβmem hαβ
    have hcount_univ : (Set.univ : Set OmegaOne).Countable := by
      refine (hImg_count.biUnion fun β _ ↦ ?_).mono hcov
      have hIio : (Iio β).Countable := (OmegaOne.countable_Iio β).to_set
      have heq : Iic β = insert β (Iio β) := by ext x; simp only [mem_Iic, le_iff_eq_or_lt,
          insert_Iio]
      rw [heq]
      exact hIio.insert β
    have hle : #OmegaOne ≤ ℵ₀ := by
      rw [← Cardinal.mk_univ]
      exact Cardinal.le_aleph0_iff_set_countable.2 hcount_univ
    have h1 : #OmegaOne = Cardinal.aleph 1 := by
      change #(Ordinal.omega 1).ToType = Cardinal.aleph 1
      rw [Cardinal.mk_toType, Ordinal.card_omega]
    rw [h1] at hle
    exact not_lt_of_ge hle (Cardinal.aleph0_lt_aleph_one)
  obtain ⟨α₀, hα₀⟩ := hexists_gt
  -- Let `α₁ := Order.succ α₀` (so `α₀ < α₁`), and examine `f_{α₁}`!
  let α₁ : OmegaOne := Order.succ α₀
  have hα₀₁ : α₀ < α₁ := Order.lt_succ α₀
  let prevU₁ : Set (Set ℝ) := ⋃ β : {β : OmegaOne // β < α₁}, (F β.val).val
  have hprevU₁_eq : prevU₁ = (F α₀).val := by
    ext X
    simp only [prevU₁, mem_iUnion]
    constructor
    · rintro ⟨⟨β, hβα₁⟩, hXβ⟩
      exact hF_mono (Order.lt_succ_iff.1 hβα₁) hXβ
    · intro hX
      exact ⟨⟨α₀, hα₀₁⟩, hX⟩
  let f₁Fun : Set ℝ → ℝ := fun X ↦
    if hX : X ∈ prevU₁ then
      let S_X : Set OmegaOne := {β : OmegaOne | ∃ h : β < α₁, X ∈ (F β).val}
      have hS_ne : S_X.Nonempty := by
        obtain ⟨⟨β, hβα₁⟩, hXβ⟩ := mem_iUnion.1 hX
        exact ⟨β, hβα₁, hXβ⟩
      let β₀ : OmegaOne := (wellFounded_lt (α := OmegaOne)).min S_X hS_ne
      have hβ₀ : β₀ ∈ S_X := (wellFounded_lt (α := OmegaOne)).min_mem S_X hS_ne
      code (β₀, enumData (F β₀) ⟨X, hβ₀.2⟩)
    else 0
  -- On `prevU₁`, `f₁Fun X = hFun X`!
  have hf₁_eq_h : ∀ X ∈ prevU₁, f₁Fun X = hFun X := by
    intro X hX
    have hXU : X ∈ Uall := by
      obtain ⟨⟨β, _⟩, hXβ⟩ := mem_iUnion.1 hX
      exact mem_iUnion.2 ⟨β, hXβ⟩
    have hcode_eq : ∀ {β₁ β₂ : OmegaOne}, β₁ = β₂ →
        ∀ (h1 : X ∈ (F β₁).val) (h2 : X ∈ (F β₂).val),
          code (β₁, enumData (F β₁) ⟨X, h1⟩) = code (β₂, enumData (F β₂) ⟨X, h2⟩) := by
      rintro β _ rfl _ _
      rfl
    simp only [f₁Fun, hFun, hX, hXU, ↓reduceDIte]
    refine hcode_eq ?_ _ _
    set S₁ : Set OmegaOne := {β : OmegaOne | ∃ _ : β < α₁, X ∈ (F β).val}
    set S₂ : Set OmegaOne := {β : OmegaOne | X ∈ (F β).val}
    have hS₁ : S₁.Nonempty := by
      obtain ⟨⟨β, hβα₁⟩, hXβ⟩ := mem_iUnion.1 hX
      exact ⟨β, hβα₁, hXβ⟩
    have hS₂ : S₂.Nonempty := mem_iUnion.1 hXU
    set m₁ := (wellFounded_lt (α := OmegaOne)).min S₁ hS₁
    set m₂ := (wellFounded_lt (α := OmegaOne)).min S₂ hS₂
    have hm₁ : m₁ ∈ S₁ := (wellFounded_lt (α := OmegaOne)).min_mem S₁ hS₁
    have hm₂ : m₂ ∈ S₂ := (wellFounded_lt (α := OmegaOne)).min_mem S₂ hS₂
    have hle1 : m₂ ≤ m₁ := not_lt.1 ((wellFounded_lt (α := OmegaOne)).not_lt_min S₂ hm₁.2)
    have hle2 : m₁ ≤ m₂ :=
      not_lt.1 ((wellFounded_lt (α := OmegaOne)).not_lt_min S₁ ⟨lt_of_le_of_lt hle1 hm₁.1, hm₂⟩)
    exact le_antisymm hle2 hle1
  have hf₁_mem : (⟨f₁Fun⟩ : CountableSupportPiReal) ∈ A₀ := by
    intro r hr0 X₁ hX₁ X₂ hX₂
    have hmem : ∀ X, f₁Fun X = r → X ∈ prevU₁ := fun X hX ↦ by
      by_contra hnot; exact hr0 (hX.symm.trans (by simp [f₁Fun, hnot]))
    have hX₁p := hmem X₁ hX₁
    have hX₂p := hmem X₂ hX₂
    have hsub : ∀ X ∈ prevU₁, X ∈ Uall := fun X hX ↦ by
      obtain ⟨⟨β, _⟩, hXβ⟩ := mem_iUnion.1 hX; exact mem_iUnion.2 ⟨β, hXβ⟩
    exact hhFun_inj X₁ (hsub X₁ hX₁p) X₂ (hsub X₂ hX₂p)
      (((hf₁_eq_h X₁ hX₁p).symm.trans hX₁).trans ((hf₁_eq_h X₂ hX₂p).symm.trans hX₂).symm)
  have hCU₁_sub : CU ⟨f₁Fun⟩ ⊆ (F α₁).val := by rw [hF_eq α₁]; exact subset_union_right
  -- Define `p` agreeing with `hFun` on `prevU₁ = (F α₀).val`, `0` on `(F α₁).val \ prevU₁`, and `1`
  -- outside `(F α₁).val`.
  let pFun : Set ℝ → ℝ := fun X ↦
    if X ∈ prevU₁ then hFun X else if X ∈ (F α₁).val then 0 else 1
  have hp_U : (⟨pFun⟩ : CountableSupportPiReal) ∈ U := by
    apply hCU_sub ⟨f₁Fun⟩ hf₁_mem
    intro X hXC
    have hXF₁ : X ∈ (F α₁).val := hCU₁_sub hXC
    by_cases hXp : X ∈ prevU₁
    · simp only [pFun, hXp, ↓reduceIte]
      exact (hf₁_eq_h X hXp).symm
    · simp only [hXp, ↓reduceIte, hXF₁, exists_prop, ↓reduceDIte, pFun, f₁Fun]
  have hp_V : (⟨pFun⟩ : CountableSupportPiReal) ∈ V := by
    apply hGV
    intro X hXG
    by_cases hXp : X ∈ prevU₁
    · simp only [hXp, ↓reduceIte, pFun]
    · have hXnotU : X ∉ Uall := by
        intro hXU
        have hlt : αOf X < α₀ := hα₀ (αOf X) ⟨X, hXG, rfl⟩
        have hXα₀ : X ∈ (F α₀).val := hF_mono hlt.le (hαOf X hXU)
        exact hXp (hprevU₁_eq.symm ▸ hXα₀)
      have hXnotF₁ : X ∉ (F α₁).val := fun h ↦ hXnotU (mem_iUnion.2 ⟨α₁, h⟩)
      simp only [hXp, ↓reduceIte, hXnotF₁, hXnotU, ↓reduceDIte, pFun, hFun]
  exact Set.disjoint_left.1 hUV hp_U hp_V

end NonNormalGroups

open NonNormalGroups

/-- Discrete topology on `ZMod 2`. -/
private local instance instTopZMod2 : TopologicalSpace (ZMod 2) := ⊥
private local instance : DiscreteTopology (ZMod 2) := ⟨rfl⟩

/-- `TBE-OP-10266`: `SigmaTimesCube` admits a topological group structure, is countably compact,
and is not normal. -/
theorem tbe_op_10266 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10266 :=
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    countablyCompactSpace_sigmaTimesCube,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-10541`: `SigmaTimesCube` admits a topological group structure, is pseudocompact, and
is not normal. -/
theorem tbe_op_10541 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10541 :=
  have : CountablyCompactSpace SigmaTimesCube := countablyCompactSpace_sigmaTimesCube
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    inferInstance,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-9964`: `SigmaTimesCube` admits a topological group structure, is countably
metacompact, and is not normal. -/
theorem tbe_op_9964 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9964 :=
  have : CountablyCompactSpace SigmaTimesCube := countablyCompactSpace_sigmaTimesCube
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    inferInstance,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-10644`: `SigmaTimesCube` admits a topological group structure, is countably
paracompact, and is not normal. -/
theorem tbe_op_10644 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10644 :=
  have : CountablyCompactSpace SigmaTimesCube := countablyCompactSpace_sigmaTimesCube
  ⟨SigmaTimesCube, inferInstance,
    admitsTopologicalGroupStructure_sigmaTimesCube,
    inferInstance,
    not_normalSpace_sigmaTimesCube⟩

/-- `TBE-OP-9748`: `CountableSupportPiReal` admits a topological group structure, is a P-space,
and is not normal. -/
theorem tbe_op_9748 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9748 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    inferInstance,
    not_normalSpace_csPiReal⟩

/-- `TBE-OP-9773`: `CountableSupportPiReal` admits a topological group structure, is anticompact,
and is not normal. -/
theorem tbe_op_9773 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9773 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    anticompactSpace_csPiReal,
    not_normalSpace_csPiReal⟩

/-- `TBE-OP-10542`: `CountableSupportPiReal` admits a topological group structure, is sequentially
discrete, and is not normal. -/
theorem tbe_op_10542 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10542 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    inferInstance,
    not_normalSpace_csPiReal⟩

/-- `TBE-OP-10647`: `CountableSupportPiReal` admits a topological group structure, has no
nontrivial convergent sequence, and is not normal. -/
theorem tbe_op_10647 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10647 :=
  ⟨CountableSupportPiReal, inferInstance,
    admitsTopologicalGroupStructure_csPiReal,
    not_hasNontrivialConvergentSequence_csPiReal,
    not_normalSpace_csPiReal⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_002

-- Source: TbeOpPSpaceAndBetaNat.lean
section _Consolidated_003

/-!
# Proofs of 9 frontier open problems on P-spaces, `βℕ`, and sequentially discrete spaces

Three are recorded from this module (`TBE-OP-10458`, `10470` and `10702`). The theorems for
`TBE-OP-10678`, `10208`, `10462`, `6816`, `7193` and `7896` are alternative proofs of problems
that are recorded from other proofs or elsewhere.

1. Via `PSpaceAnticompact` (3 refutations: `TBE-OP-10458`, `10470`, `10678`): every P-space without
   nontrivial convergent sequences is anticompact, hence coherent and well-filtered.
2. Via `Ultrafilter ℕ` (`βℕ`, 3 proofs: `TBE-OP-10208`, `10462`, `10702`): compact (hence countably
   compact and weakly locally compact), sequentially discrete, and not countable dense homogeneous.
3. Via `DoubledPointBetaNat × CountableSupportFinsupp` (3 proofs: `TBE-OP-6816`, `7193`, `7896`):
   splitting a free ultrafilter `p ∈ βℕ \ ℕ` into two points yields a compact T₁ sequentially
   discrete non-KC, non-coherent space; taking its product with the countable-support P-space
   `ℝ →₀ ℕ` makes the space meagre (not second category) while preserving sequential discreteness
   and failure of KC / coherence.

This file was written by Antigravity (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.OpenProblems.Solutions

/-! ### Part 1: P-spaces without nontrivial convergent sequences (3 refutations) -/

/-- `TBE-OP-10458` is FALSE: every P-space without nontrivial convergent sequences is anticompact,
hence coherent. -/
theorem tbe_op_10458 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10458 := by
  rintro ⟨X, _, hP, hncoh, hno⟩
  have := anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence hno
  exact hncoh coherentSpace_of_anticompactSpace

/-- `TBE-OP-10470` is FALSE: every P-space without nontrivial convergent sequences is anticompact,
hence well-filtered. -/
theorem tbe_op_10470 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10470 := by
  rintro ⟨X, _, hP, hno, hnwf⟩
  have := anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence hno
  exact hnwf wellFilteredSpace_of_anticompactSpace

/-- `TBE-OP-10678` is FALSE: every P-space without nontrivial convergent sequences is
anticompact. -/
theorem tbe_op_10678 :
    ¬ TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10678 := by
  rintro ⟨X, _, hP, hnanti, hno⟩
  exact hnanti (anticompactSpace_of_pSpace_of_not_hasNontrivialConvergentSequence hno)

/-! ### Part 2: `Ultrafilter ℕ` (`βℕ`, 3 proofs) -/

private noncomputable def freeUltrafilterNat : Ultrafilter ℕ :=
  Ultrafilter.of cofinite

private theorem freeUltrafilterNat_le_cofinite :
    (freeUltrafilterNat : Filter ℕ) ≤ cofinite :=
  Ultrafilter.of_le cofinite

private theorem freeUltrafilterNat_ne_pure (n : ℕ) : freeUltrafilterNat ≠ pure n := by
  intro h
  have h1 : ({n}ᶜ : Set ℕ) ∈ freeUltrafilterNat :=
    freeUltrafilterNat_le_cofinite (by simp only [mem_cofinite, compl_compl, finite_singleton])
  rw [h] at h1
  exact h1 rfl

private theorem not_isOpen_singleton_freeUltrafilterNat :
    ¬ IsOpen ({freeUltrafilterNat} : Set (Ultrafilter ℕ)) := by
  intro hopen
  obtain ⟨_, ⟨A, rfl⟩, hA_mem, hA_sub⟩ := ultrafilterBasis_is_basis.isOpen_iff.1 hopen
    freeUltrafilterNat rfl
  have hA_inf : A.Infinite := by
    intro hfin
    have hcompl : Aᶜ ∈ freeUltrafilterNat :=
      freeUltrafilterNat_le_cofinite (by simpa only [mem_cofinite, compl_compl] using hfin)
    exact (Ultrafilter.compl_mem_iff_notMem.1 hcompl) hA_mem
  obtain ⟨n, hnA⟩ := hA_inf.nonempty
  have hpure : (pure n : Ultrafilter ℕ) ∈ {u : Ultrafilter ℕ | A ∈ u} := hnA
  exact freeUltrafilterNat_ne_pure n (hA_sub hpure).symm

private theorem isOpen_singleton_pure (n : ℕ) :
    IsOpen ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) := by
  have heq : ({(pure n : Ultrafilter ℕ)} : Set (Ultrafilter ℕ)) =
      {u : Ultrafilter ℕ | ({n} : Set ℕ) ∈ u} := by
    ext u
    simp only [mem_singleton_iff, mem_ofPred_eq]
    constructor
    · rintro rfl; simp only [Ultrafilter.mem_pure, mem_singleton_iff]
    · intro h
      ext s
      constructor
      · intro hs
        have : ({n} ∩ s).Nonempty := Ultrafilter.nonempty_of_mem (u.inter_sets h hs)
        obtain ⟨k, hk1, hk2⟩ := this
        rwa [mem_singleton_iff.1 hk1] at hk2
      · intro hs
        exact u.sets_of_superset h fun k hk ↦ by rwa [mem_singleton_iff.1 hk]
  rw [heq]
  exact ultrafilter_isOpen_basic {n}

private theorem betaNat_not_countableDenseHomogeneous :
    ¬ CountableDenseHomogeneousSpace (Ultrafilter ℕ) := by
  intro hcdh
  let D₁ : Set (Ultrafilter ℕ) := range (pure : ℕ → Ultrafilter ℕ)
  let D₂ : Set (Ultrafilter ℕ) := insert freeUltrafilterNat D₁
  have hD₁_count : D₁.Countable := countable_range _
  have hD₂_count : D₂.Countable := hD₁_count.insert _
  have hD₁_dense : Dense D₁ := denseRange_pure
  have hD₂_dense : Dense D₂ := hD₁_dense.mono (subset_insert _ _)
  obtain ⟨e, he⟩ := hcdh.out D₁ D₂ hD₁_count hD₁_dense hD₂_count hD₂_dense
  have hmem : freeUltrafilterNat ∈ e '' D₁ := by rw [he]; exact mem_insert _ _
  obtain ⟨_, ⟨n, rfl⟩, hn_eq⟩ := hmem
  have hopen : IsOpen ({freeUltrafilterNat} : Set (Ultrafilter ℕ)) := by
    rw [← hn_eq, ← Set.image_singleton]
    exact e.isOpenMap _ (isOpen_singleton_pure n)
  exact not_isOpen_singleton_freeUltrafilterNat hopen

private theorem betaNat_sequentiallyDiscrete : SequentiallyDiscreteSpace (Ultrafilter ℕ) := by
  have : ExtremallyDisconnected (Ultrafilter ℕ) := StoneCechNaturals.extremallyDisconnected
  exact SequentiallyDiscreteSpace.of_extremallyDisconnected

/-- `TBE-OP-10208`: `Ultrafilter ℕ` is compact, sequentially discrete, and not countable dense
homogeneous. -/
theorem tbe_op_10208 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10208 :=
  ⟨Ultrafilter ℕ, inferInstance, inferInstance,
    betaNat_sequentiallyDiscrete,
    betaNat_not_countableDenseHomogeneous⟩

/-- `TBE-OP-10462`: `Ultrafilter ℕ` is sequentially discrete, weakly locally compact, and not
countable dense homogeneous. -/
theorem tbe_op_10462 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10462 :=
  ⟨Ultrafilter ℕ, inferInstance,
    betaNat_sequentiallyDiscrete,
    inferInstance,
    betaNat_not_countableDenseHomogeneous⟩

/-- `TBE-OP-10702`: `Ultrafilter ℕ` is countably compact, sequentially discrete, and not
countable dense homogeneous. -/
theorem tbe_op_10702 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier10702 :=
  ⟨Ultrafilter ℕ, inferInstance,
    inferInstance,
    betaNat_sequentiallyDiscrete,
    betaNat_not_countableDenseHomogeneous⟩

/-! ### Part 3: `DoubledPointBetaNat × CountableSupportFinsupp` (3 proofs) -/

namespace DoubledPointBetaNatSpace

/-- `βℕ` with the free ultrafilter `p = freeUltrafilterNat` split into two points `pt0` and
`pt1`. -/
private inductive DoubledBetaNat : Type
  | regular (u : {u : Ultrafilter ℕ // u ≠ freeUltrafilterNat})
  | pt0
  | pt1

private noncomputable def proj : DoubledBetaNat → Ultrafilter ℕ
  | .regular u => u.val
  | .pt0 => freeUltrafilterNat
  | .pt1 => freeUltrafilterNat

/-- Open sets in `DoubledBetaNat`: sets `U` such that for each `x ∈ U`, there is an open
neighbourhood `V` of `proj x` in `βℕ` with `proj ⁻¹' V \ {other} ⊆ U` (where `other` is the twin
of `x` when `x ∈ {pt0, pt1}`). -/
private instance : TopologicalSpace DoubledBetaNat where
  IsOpen U :=
    (∀ u : {u : Ultrafilter ℕ // u ≠ freeUltrafilterNat},
      .regular u ∈ U → ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ u.val ∈ V ∧
        ∀ w : {w : Ultrafilter ℕ // w ≠ freeUltrafilterNat}, w.val ∈ V → .regular w ∈ U) ∧
    (.pt0 ∈ U → ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ freeUltrafilterNat ∈ V ∧
        ∀ w : {w : Ultrafilter ℕ // w ≠ freeUltrafilterNat}, w.val ∈ V → .regular w ∈ U) ∧
    (.pt1 ∈ U → ∃ V : Set (Ultrafilter ℕ), IsOpen V ∧ freeUltrafilterNat ∈ V ∧
        ∀ w : {w : Ultrafilter ℕ // w ≠ freeUltrafilterNat}, w.val ∈ V → .regular w ∈ U)
  isOpen_univ :=
    ⟨fun _ _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩,
     fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩,
     fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ ↦ trivial⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨fun u hu ↦ ?_, fun h0 ↦ ?_, fun h1 ↦ ?_⟩
    · obtain ⟨V₁, hV₁o, huV₁, hV₁s⟩ := hs.1 u hu.1
      obtain ⟨V₂, hV₂o, huV₂, hV₂t⟩ := ht.1 u hu.2
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨huV₁, huV₂⟩, fun w hw ↦ ⟨hV₁s w hw.1, hV₂t w hw.2⟩⟩
    · obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := hs.2.1 h0.1
      obtain ⟨V₂, hV₂o, hpV₂, hV₂t⟩ := ht.2.1 h0.2
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩, fun w hw ↦ ⟨hV₁s w hw.1, hV₂t w hw.2⟩⟩
    · obtain ⟨V₁, hV₁o, hpV₁, hV₁s⟩ := hs.2.2 h1.1
      obtain ⟨V₂, hV₂o, hpV₂, hV₂t⟩ := ht.2.2 h1.2
      exact ⟨V₁ ∩ V₂, hV₁o.inter hV₂o, ⟨hpV₁, hpV₂⟩, fun w hw ↦ ⟨hV₁s w hw.1, hV₂t w hw.2⟩⟩
  isOpen_sUnion S hS := by
    refine ⟨fun u hu ↦ ?_, fun h0 ↦ ?_, fun h1 ↦ ?_⟩
    · obtain ⟨U, hUS, huU⟩ := mem_sUnion.1 hu
      obtain ⟨V, hVo, huV, hVU⟩ := (hS U hUS).1 u huU
      exact ⟨V, hVo, huV, fun w hw ↦ mem_sUnion.2 ⟨U, hUS, hVU w hw⟩⟩
    · obtain ⟨U, hUS, h0U⟩ := mem_sUnion.1 h0
      obtain ⟨V, hVo, hpV, hVU⟩ := (hS U hUS).2.1 h0U
      exact ⟨V, hVo, hpV, fun w hw ↦ mem_sUnion.2 ⟨U, hUS, hVU w hw⟩⟩
    · obtain ⟨U, hUS, h1U⟩ := mem_sUnion.1 h1
      obtain ⟨V, hVo, hpV, hVU⟩ := (hS U hUS).2.2 h1U
      exact ⟨V, hVo, hpV, fun w hw ↦ mem_sUnion.2 ⟨U, hUS, hVU w hw⟩⟩

private theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro V hVo
  exact ⟨fun u hu ↦ ⟨V, hVo, hu, fun _ hw ↦ hw⟩,
    fun h0 ↦ ⟨V, hVo, h0, fun _ hw ↦ hw⟩,
    fun h1 ↦ ⟨V, hVo, h1, fun _ hw ↦ hw⟩⟩

private theorem isOpen_compl_pt0 : IsOpen ({DoubledBetaNat.pt0}ᶜ : Set DoubledBetaNat) := by
  refine ⟨fun u _ ↦ ⟨{freeUltrafilterNat}ᶜ, isClosed_singleton.isOpen_compl, u.property,
      fun _ _ h ↦ by cases h⟩,
    fun h ↦ (h rfl).elim,
    fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ h ↦ by cases h⟩⟩

private theorem isOpen_compl_pt1 : IsOpen ({DoubledBetaNat.pt1}ᶜ : Set DoubledBetaNat) := by
  refine ⟨fun u _ ↦ ⟨{freeUltrafilterNat}ᶜ, isClosed_singleton.isOpen_compl, u.property,
      fun _ _ h ↦ by cases h⟩,
    fun _ ↦ ⟨Set.univ, isOpen_univ, trivial, fun _ _ h ↦ by cases h⟩,
    fun h ↦ (h rfl).elim⟩

private instance : T1Space DoubledBetaNat where
  t1 x := by
    rw [← isOpen_compl_iff]
    cases x with
    | pt0 => exact isOpen_compl_pt0
    | pt1 => exact isOpen_compl_pt1
    | regular u =>
      refine ⟨fun w hw ↦ ⟨{u.val}ᶜ, isClosed_singleton.isOpen_compl,
          fun h ↦ hw (congrArg DoubledBetaNat.regular (Subtype.ext h)),
          fun v hv h ↦ hv (congrArg Subtype.val (DoubledBetaNat.regular.inj h))⟩,
        fun _ ↦ ⟨{u.val}ᶜ, isClosed_singleton.isOpen_compl, u.property.symm,
          fun v hv h ↦ hv (congrArg Subtype.val (DoubledBetaNat.regular.inj h))⟩,
        fun _ ↦ ⟨{u.val}ᶜ, isClosed_singleton.isOpen_compl, u.property.symm,
          fun v hv h ↦ hv (congrArg Subtype.val (DoubledBetaNat.regular.inj h))⟩⟩

private instance : SequentiallyDiscreteSpace DoubledBetaNat where
  eventually_eq_of_tendsto f x hf := by
    have hproj : Tendsto (proj ∘ f) atTop (𝓝 (proj x)) :=
      continuous_proj.continuousAt.tendsto.comp hf
    have := betaNat_sequentiallyDiscrete
    have hev_proj := SequentiallyDiscreteSpace.eventually_eq_of_tendsto (proj ∘ f) (proj x) hproj
    cases x with
    | regular u =>
      filter_upwards [hev_proj] with n hn
      cases hfn : f n with
      | regular w =>
        have hval : w.val = u.val := by simpa only [ne_eq, Function.comp_apply, proj, hfn] using hn
        exact congrArg DoubledBetaNat.regular (Subtype.ext hval)
      | pt0 =>
        have hval : freeUltrafilterNat = u.val := by simpa only [ne_eq, Function.comp_apply, proj,
            hfn] using hn
        exact (u.property hval.symm).elim
      | pt1 =>
        have hval : freeUltrafilterNat = u.val := by simpa only [ne_eq, Function.comp_apply, proj,
            hfn] using hn
        exact (u.property hval.symm).elim
    | pt0 =>
      have hne1 : ∀ᶠ n in atTop, f n ≠ .pt1 :=
        hf.eventually (isOpen_compl_pt1.mem_nhds (fun h ↦ by cases h))
      filter_upwards [hev_proj, hne1] with n hn h1
      cases hfn : f n with
      | regular w =>
        have hval : w.val = freeUltrafilterNat := by simpa only [ne_eq, Function.comp_apply, proj,
            hfn] using hn
        exact (w.property hval).elim
      | pt0 => rfl
      | pt1 => exact (h1 hfn).elim
    | pt1 =>
      have hne0 : ∀ᶠ n in atTop, f n ≠ .pt0 :=
        hf.eventually (isOpen_compl_pt0.mem_nhds (fun h ↦ by cases h))
      filter_upwards [hev_proj, hne0] with n hn h0
      cases hfn : f n with
      | regular w =>
        have hval : w.val = freeUltrafilterNat := by simpa only [ne_eq, Function.comp_apply, proj,
            hfn] using hn
        exact (w.property hval).elim
      | pt0 => exact (h0 hfn).elim
      | pt1 => rfl

private noncomputable def sec0 (u : Ultrafilter ℕ) : DoubledBetaNat :=
  open Classical in
  if h : u = freeUltrafilterNat then .pt0 else .regular ⟨u, h⟩

private noncomputable def sec1 (u : Ultrafilter ℕ) : DoubledBetaNat :=
  open Classical in
  if h : u = freeUltrafilterNat then .pt1 else .regular ⟨u, h⟩

private theorem continuous_sec0 : Continuous sec0 := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro u hu
  by_cases hup : u = freeUltrafilterNat
  · subst hup
    have h0U : DoubledBetaNat.pt0 ∈ U := by simpa only [mem_preimage, sec0, ↓reduceDIte] using hu
    obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2.1 h0U
    refine ⟨V, fun w hw ↦ ?_, hVo, hpV⟩
    by_cases hwp : w = freeUltrafilterNat
    · subst hwp; simpa only [mem_preimage, sec0, ↓reduceDIte] using h0U
    · simp only [mem_preimage, sec0, hwp, ↓reduceDIte]
      exact hVU ⟨w, hwp⟩ hw
  · have huU : DoubledBetaNat.regular ⟨u, hup⟩ ∈ U := by simpa only [ne_eq, mem_preimage, sec0,
      hup, ↓reduceDIte] using hu
    obtain ⟨V, hVo, huV, hVU⟩ := hUo.1 ⟨u, hup⟩ huU
    refine ⟨V ∩ {freeUltrafilterNat}ᶜ, fun w hw ↦ ?_, hVo.inter isClosed_singleton.isOpen_compl,
      ⟨huV, hup⟩⟩
    have hwp : w ≠ freeUltrafilterNat := hw.2
    simp only [mem_preimage, sec0, hwp, ↓reduceDIte]
    exact hVU ⟨w, hwp⟩ hw.1

private theorem continuous_sec1 : Continuous sec1 := by
  classical
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff_forall_mem_open]
  intro u hu
  by_cases hup : u = freeUltrafilterNat
  · subst hup
    have h1U : DoubledBetaNat.pt1 ∈ U := by simpa only [mem_preimage, sec1, ↓reduceDIte] using hu
    obtain ⟨V, hVo, hpV, hVU⟩ := hUo.2.2 h1U
    refine ⟨V, fun w hw ↦ ?_, hVo, hpV⟩
    by_cases hwp : w = freeUltrafilterNat
    · subst hwp; simpa only [mem_preimage, sec1, ↓reduceDIte] using h1U
    · simp only [mem_preimage, sec1, hwp, ↓reduceDIte]
      exact hVU ⟨w, hwp⟩ hw
  · have huU : DoubledBetaNat.regular ⟨u, hup⟩ ∈ U := by simpa only [ne_eq, mem_preimage, sec1,
      hup, ↓reduceDIte] using hu
    obtain ⟨V, hVo, huV, hVU⟩ := hUo.1 ⟨u, hup⟩ huU
    refine ⟨V ∩ {freeUltrafilterNat}ᶜ, fun w hw ↦ ?_, hVo.inter isClosed_singleton.isOpen_compl,
      ⟨huV, hup⟩⟩
    have hwp : w ≠ freeUltrafilterNat := hw.2
    simp only [mem_preimage, sec1, hwp, ↓reduceDIte]
    exact hVU ⟨w, hwp⟩ hw.1

private theorem isCompact_range_sec0 : IsCompact (range sec0) :=
  isCompact_range continuous_sec0

private theorem isCompact_range_sec1 : IsCompact (range sec1) :=
  isCompact_range continuous_sec1

private theorem inter_sec0_sec1_eq :
    range sec0 ∩ range sec1 = range DoubledBetaNat.regular := by
  classical
  ext x
  cases x with
  | regular u =>
    simp only [mem_inter_iff, mem_range]
    exact ⟨fun _ ↦ ⟨u, rfl⟩, fun _ ↦ ⟨⟨u.val, by simp [sec0, u.property]⟩,
      ⟨u.val, by simp only [sec1, ne_eq, u.property, ↓reduceDIte, Subtype.coe_eta]⟩⟩⟩
  | pt0 =>
    refine ⟨?_, fun ⟨_, h⟩ ↦ by cases h⟩
    rintro ⟨_, ⟨u, hu⟩⟩
    by_cases h : u = freeUltrafilterNat <;> simp [sec1, h] at hu
  | pt1 =>
    refine ⟨?_, fun ⟨_, h⟩ ↦ by cases h⟩
    rintro ⟨⟨u, hu⟩, _⟩
    by_cases h : u = freeUltrafilterNat <;> simp [sec0, h] at hu

private theorem not_isCompact_range_regular :
    ¬ IsCompact (range DoubledBetaNat.regular) := by
  intro hc
  have hImg : IsCompact (proj '' range DoubledBetaNat.regular) := hc.image continuous_proj
  have heq : proj '' range DoubledBetaNat.regular =
      ({freeUltrafilterNat}ᶜ : Set (Ultrafilter ℕ)) := by
    ext u
    simp only [mem_image, mem_range, mem_compl_iff, mem_singleton_iff]
    constructor
    · rintro ⟨_, ⟨w, rfl⟩, rfl⟩; exact w.property
    · intro h; exact ⟨.regular ⟨u, h⟩, ⟨⟨u, h⟩, rfl⟩, rfl⟩
  rw [heq] at hImg
  exact not_isOpen_singleton_freeUltrafilterNat (by simpa using hImg.isClosed.isOpen_compl)

private theorem not_isClosed_range_sec0 : ¬ IsClosed (range sec0) := by
  classical
  intro hcl
  have hopen : IsOpen (range sec0)ᶜ := hcl.isOpen_compl
  have h1mem : DoubledBetaNat.pt1 ∈ (range sec0)ᶜ := by
    rintro ⟨u, hu⟩
    by_cases h : u = freeUltrafilterNat <;> simp [sec0, h] at hu
  obtain ⟨V, hVo, hpV, hVU⟩ := hopen.2.2 h1mem
  have hV_ne : (V \ {freeUltrafilterNat}).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty] at h
    have hsub : V ⊆ {freeUltrafilterNat} := fun x hx ↦ by
      by_contra hx'
      have : x ∈ V \ {freeUltrafilterNat} := ⟨hx, hx'⟩
      rw [h] at this
      exact this
    have hVeq : V = {freeUltrafilterNat} :=
      Subset.antisymm hsub (singleton_subset_iff.2 hpV)
    rw [hVeq] at hVo
    exact not_isOpen_singleton_freeUltrafilterNat hVo
  obtain ⟨w, hwV, hwp⟩ := hV_ne
  have hwp' : w ≠ freeUltrafilterNat := hwp
  exact hVU ⟨w, hwp'⟩ hwV ⟨w, by simp only [sec0, hwp', ↓reduceDIte, ne_eq]⟩

/-- Countable-support P-space on `ℝ →₀ ℕ`: basic open sets fix countably many coordinates.
This space is T₁, a P-space (hence sequentially discrete), and meagre (`IsMeagre univ`). -/
private structure CountableSupportFinsupp : Type where
  toFinsupp : ℝ →₀ ℕ

private def zeroCSF : CountableSupportFinsupp := ⟨0⟩

private instance : TopologicalSpace CountableSupportFinsupp where
  IsOpen U := ∀ f ∈ U, ∃ C : Set ℝ, C.Countable ∧
    ∀ g : CountableSupportFinsupp, (∀ r ∈ C, g.toFinsupp r = f.toFinsupp r) → g ∈ U
  isOpen_univ _ _ := ⟨∅, countable_empty, fun _ _ ↦ trivial⟩
  isOpen_inter s t hs ht f hf := by
    obtain ⟨C₁, hC₁, hs₁⟩ := hs f hf.1
    obtain ⟨C₂, hC₂, ht₂⟩ := ht f hf.2
    exact ⟨C₁ ∪ C₂, hC₁.union hC₂, fun g hg ↦
      ⟨hs₁ g fun r hr ↦ hg r (Or.inl hr), ht₂ g fun r hr ↦ hg r (Or.inr hr)⟩⟩
  isOpen_sUnion S hS f hf := by
    obtain ⟨U, hUS, hfU⟩ := mem_sUnion.1 hf
    obtain ⟨C, hC, hCU⟩ := hS U hUS f hfU
    exact ⟨C, hC, fun g hg ↦ mem_sUnion.2 ⟨U, hUS, hCU g hg⟩⟩

private instance : SequentiallyDiscreteSpace CountableSupportFinsupp where
  eventually_eq_of_tendsto u f hu := by
    let C : Set ℝ := (f.toFinsupp.support : Set ℝ) ∪ ⋃ n : ℕ, ((u n).toFinsupp.support : Set ℝ)
    have hC : C.Countable :=
      (f.toFinsupp.support.countable_toSet).union
        (countable_iUnion fun n ↦ (u n).toFinsupp.support.countable_toSet)
    let U : Set CountableSupportFinsupp := {g | ∀ r ∈ C, g.toFinsupp r = f.toFinsupp r}
    have hUo : IsOpen U := fun g hg ↦ ⟨C, hC, fun h hh r hr ↦ (hh r hr).trans (hg r hr)⟩
    have hfU : f ∈ U := fun _ _ ↦ rfl
    filter_upwards [hu.eventually (hUo.mem_nhds hfU)] with n hn
    cases h1 : u n
    cases f
    congr 1
    ext r
    by_cases hr : r ∈ C
    · simpa only [h1] using hn r hr
    · have hu0 : r ∉ (u n).toFinsupp.support := fun h ↦ hr (Or.inr (mem_iUnion.2 ⟨n, h⟩))
      have hf0 : r ∉ (CountableSupportFinsupp.mk _).toFinsupp.support := fun h ↦ hr (Or.inl h)
      simp only [h1, Finsupp.mem_support_iff, not_not] at hu0 hf0
      rw [hu0, hf0]

/-- Product of `DoubledBetaNat` and `CountableSupportFinsupp`: sequentially discrete, meagre,
non-KC, and non-coherent. -/
private abbrev MeagreNonCoherentBetaNat : Type :=
  DoubledBetaNat × CountableSupportFinsupp

private instance : SequentiallyDiscreteSpace MeagreNonCoherentBetaNat where
  eventually_eq_of_tendsto u x hu := by
    have h1 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (Prod.fst ∘ u) x.1 (continuous_fst.continuousAt.tendsto.comp hu)
    have h2 := SequentiallyDiscreteSpace.eventually_eq_of_tendsto
      (Prod.snd ∘ u) x.2 (continuous_snd.continuousAt.tendsto.comp hu)
    filter_upwards [h1, h2] with n hn1 hn2
    exact Prod.ext hn1 hn2

private theorem not_hasNontrivialConvergentSequence_meagre :
    ¬ HasNontrivialConvergentSequence MeagreNonCoherentBetaNat := by
  rintro ⟨f, x, hinj, hlim⟩
  have hev := SequentiallyDiscreteSpace.eventually_eq_of_tendsto f x hlim
  rw [Filter.eventually_atTop] at hev
  obtain ⟨N, hN⟩ := hev
  have hEq : f N = f (N + 1) := (hN N le_rfl).trans (hN (N + 1) (Nat.le_succ N)).symm
  exact Nat.ne_of_lt (Nat.lt_succ_self N) (hinj hEq)

private theorem isMeagre_univ_meagre : IsMeagre (Set.univ : Set MeagreNonCoherentBetaNat) := by
  let F : ℕ → Set MeagreNonCoherentBetaNat := fun n ↦ {p | p.2.toFinsupp.support.card ≤ n}
  have hcov : (Set.univ : Set MeagreNonCoherentBetaNat) = ⋃ n : ℕ, F n := by
    ext p
    simp only [mem_univ, mem_iUnion, true_iff]
    exact ⟨p.2.toFinsupp.support.card, show p.2.toFinsupp.support.card ≤ _ from le_rfl⟩
  rw [hcov]
  refine isMeagre_iUnion fun n ↦ IsNowhereDense.isMeagre ?_
  have hF_closed : IsClosed (F n) := by
    rw [← isOpen_compl_iff]
    have heq : (F n)ᶜ =
        Prod.snd ⁻¹' {f : CountableSupportFinsupp | ¬ f.toFinsupp.support.card ≤ n} := rfl
    rw [heq]
    refine IsOpen.preimage continuous_snd ?_
    intro f hf
    refine ⟨(f.toFinsupp.support : Set ℝ), f.toFinsupp.support.countable_toSet,
      fun g hg hgn ↦ hf ?_⟩
    have hsub : f.toFinsupp.support ⊆ g.toFinsupp.support := fun r hr ↦ by
      have hrg := hg r hr
      rw [Finsupp.mem_support_iff] at hr ⊢
      rwa [hrg]
    exact (Finset.card_le_card hsub).trans hgn
  rw [IsNowhereDense, hF_closed.closure_eq]
  ext p
  simp only [mem_empty_iff_false, iff_false]
  intro hp_int
  obtain ⟨U, hUsub, hUo, hpU⟩ := mem_interior.1 hp_int
  rw [isOpen_prod_iff] at hUo
  obtain ⟨U₁, U₂, _, hU₂o, hp1, hp2, hUprod⟩ := hUo p.1 p.2 hpU
  obtain ⟨C, hC, hCU₂⟩ := hU₂o p.2 hp2
  have hcompl_uncount : ¬ Cᶜ.Countable := fun hc ↦
    Cardinal.not_countable_real (by simpa only [sup_compl_eq_top, top_eq_univ] using hC.union hc)
  have hcompl_inf : Cᶜ.Infinite := fun hfin ↦ hcompl_uncount hfin.countable
  obtain ⟨S, hSsub, hScard⟩ := hcompl_inf.exists_subset_card_eq (n + 1)
  let g : CountableSupportFinsupp := ⟨p.2.toFinsupp + ∑ r ∈ S, Finsupp.single r 1⟩
  have hgU₂ : g ∈ U₂ := by
    apply hCU₂
    intro r hrC
    have hrS : r ∉ S := fun hrS ↦ hSsub hrS hrC
    have h0 : ∀ i ∈ S, (Finsupp.single i (1 : ℕ)) r = 0 := fun i hi ↦
      Finsupp.single_eq_of_ne (fun h ↦ hrS (h ▸ hi))
    simpa [g] using h0
  have hcard : n + 1 ≤ g.toFinsupp.support.card := by
    rw [← hScard]
    refine Finset.card_le_card fun r hrS ↦ ?_
    rw [Finsupp.mem_support_iff]
    have h1 : ∃ x ∈ S, (Finsupp.single x (1 : ℕ)) r ≠ 0 := ⟨r, hrS, by simp⟩
    simpa [g] using fun _ ↦ h1
  have hgn : g.toFinsupp.support.card ≤ n :=
    hUsub (hUprod (show (p.1, g) ∈ U₁ ×ˢ U₂ from ⟨hp1, hgU₂⟩))
  omega

private theorem not_kcSpace_meagre : ¬ KCSpace MeagreNonCoherentBetaNat := by
  intro hkc
  let K : Set MeagreNonCoherentBetaNat := range sec0 ×ˢ ({zeroCSF} : Set _)
  have hKc : IsCompact K := isCompact_range_sec0.prod isCompact_singleton
  have hKcl : IsClosed K := hkc.isClosed_of_isCompact K hKc
  have hsec0_cl : IsClosed (range sec0) := by
    have heq : range sec0 = (fun x : DoubledBetaNat ↦ (x, zeroCSF)) ⁻¹' K := by
      ext x; simp only [mem_range, mem_singleton_iff, mk_preimage_prod_left, K]
    rw [heq]
    exact hKcl.preimage (continuous_id.prodMk continuous_const)
  exact not_isClosed_range_sec0 hsec0_cl

private theorem not_coherentSpace_meagre : ¬ CoherentSpace MeagreNonCoherentBetaNat := by
  intro hcoh
  have hT1_csf : T1Space CountableSupportFinsupp := ⟨fun f ↦ by
    rw [← isOpen_compl_iff]
    intro g hg
    have hne : ∃ r : ℝ, g.toFinsupp r ≠ f.toFinsupp r := by
      by_contra h
      push Not at h
      exact hg (by cases g; cases f; congr 1; exact Finsupp.ext h)
    obtain ⟨r, hr⟩ := hne
    exact ⟨{r}, countable_singleton r, fun h hh heq ↦
      hr (by rw [← hh r rfl, heq])⟩⟩
  have : T1Space MeagreNonCoherentBetaNat := inferInstance
  let K₀ : Set MeagreNonCoherentBetaNat := range sec0 ×ˢ ({zeroCSF} : Set _)
  let K₁ : Set MeagreNonCoherentBetaNat := range sec1 ×ˢ ({zeroCSF} : Set _)
  have hsat : ∀ S : Set MeagreNonCoherentBetaNat, IsSaturated S := fun S ↦
    isSaturated_iff_forall_specLE.2 fun x hx y hxy ↦ by
      have : x = y := by
        have hmem : x ∈ closure ({y} : Set _) := hxy
        rw [isClosed_singleton.closure_eq] at hmem
        exact hmem
      rwa [← this]
  have hinter_c : IsCompact (K₀ ∩ K₁) :=
    hcoh.isCompact_inter K₀ K₁ (isCompact_range_sec0.prod isCompact_singleton) (hsat K₀)
      (isCompact_range_sec1.prod isCompact_singleton) (hsat K₁)
  have hproj_c : IsCompact (Prod.fst '' (K₀ ∩ K₁)) := hinter_c.image continuous_fst
  have heq : Prod.fst '' (K₀ ∩ K₁) = range DoubledBetaNat.regular := by
    rw [← inter_sec0_sec1_eq]
    ext x
    simp only [mem_image, mem_inter_iff, K₀, K₁, mem_prod, mem_singleton_iff]
    constructor
    · rintro ⟨⟨a, b⟩, ⟨⟨ha0, _⟩, ⟨ha1, _⟩⟩, rfl⟩; exact ⟨ha0, ha1⟩
    · rintro ⟨hx0, hx1⟩; exact ⟨(x, zeroCSF), ⟨⟨hx0, rfl⟩, ⟨hx1, rfl⟩⟩, rfl⟩
  rw [heq] at hproj_c
  exact not_isCompact_range_regular hproj_c

end DoubledPointBetaNatSpace

open DoubledPointBetaNatSpace in
/-- `TBE-OP-6816`: `MeagreNonCoherentBetaNat` is sequentially discrete, not KC, and meagre. -/
theorem tbe_op_6816 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier6816 :=
  ⟨MeagreNonCoherentBetaNat, inferInstance,
    inferInstance, not_kcSpace_meagre, fun h ↦ h isMeagre_univ_meagre⟩

open DoubledPointBetaNatSpace in
/-- `TBE-OP-7193`: `MeagreNonCoherentBetaNat` is sequentially discrete, not coherent, and
meagre. -/
theorem tbe_op_7193 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7193 :=
  ⟨MeagreNonCoherentBetaNat, inferInstance,
    inferInstance, not_coherentSpace_meagre, fun h ↦ h isMeagre_univ_meagre⟩

open DoubledPointBetaNatSpace in
/-- `TBE-OP-7896`: `MeagreNonCoherentBetaNat` is not coherent, has no nontrivial convergent
sequence, and is meagre. -/
theorem tbe_op_7896 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier7896 :=
  ⟨MeagreNonCoherentBetaNat, inferInstance,
    not_coherentSpace_meagre, not_hasNontrivialConvergentSequence_meagre,
    fun h ↦ h isMeagre_univ_meagre⟩

end TopologyByExample.OpenProblems.Solutions

end _Consolidated_003

-- Source: TbeOp9636.lean
section _Consolidated_004

/-!
# An anticompact topological group that is not fully T₄ (TBE-OP-9636)

A fully T₄ space is normal, so an anticompact topological group that is not normal is not
fully T₄. Such a group is the countable-support P-space group of `TBE-OP-9773`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

namespace TopologyByExample.OpenProblems.Solutions.TbeOp9636

/-- `TBE-OP-9636`: some anticompact topological group is not fully T₄. -/
theorem curated100Frontier9636 :
    TopologyByExample.OpenProblems.FrontierMined.Curated100Frontier9636 := by
  obtain ⟨X, t, hG, hA, hN⟩ := TopologyByExample.OpenProblems.Solutions.tbe_op_9773
  exact ⟨X, t, hG, hA, fun h ↦ hN inferInstance⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp9636

end _Consolidated_004
