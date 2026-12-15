/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import TopologyByExample.Theorems.FixedPointProperty
import TopologyByExample.Theorems.FullNormality
import TopologyByExample.Theorems.Realcompact
import TopologyByExample.Theorems.MetricRealcompactness
import TopologyByExample.Theorems.PseudoProperties
import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Operators.OpenExtension
import TopologyByExample.Spaces.CofiniteNat
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard05
import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard06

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
        dsimp [x]
        split_ifs with h0
        · exact lt_min (half_pos hεpos) zero_lt_one
        · exact lt_of_le_of_ne p.property.1.1 (Ne.symm h0)
      have hx1 : x ≤ 1 := by
        dsimp [x]
        split_ifs
        · exact min_le_right _ _
        · exact p.property.1.2
      have hxdiff : |x - p.val.1| < ε := by
        dsimp [x]
        split_ifs with h0
        · rw [h0, sub_zero, abs_of_pos (lt_min (half_pos hεpos) zero_lt_one)]
          exact lt_of_le_of_lt (min_le_left _ _) (half_lt_self hεpos)
        · rw [sub_self, abs_zero]; exact hεpos
      let p' : RationalComb := ⟨(x, (r : ℝ)), ⟨hxpos.le, hx1⟩, ⟨hr0, hr1⟩, Or.inr ⟨r, rfl⟩⟩
      have hp'W : p'.val ∈ W := by
        apply hεsub
        rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff]
        exact ⟨by simpa [p', Real.dist_eq] using hxdiff,
          by simpa [p', Real.dist_eq] using hrdiff.trans (half_lt_self hεpos)⟩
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
    simpa [IsMeagre] using rationalComb_isMeagre
  have hdense : Dense (∅ : Set RationalComb) := dense_of_mem_residual hres
  exact Set.not_nonempty_empty hdense.nonempty

private lemma rationalComb_not_pseudocompactSpace : ¬ PseudocompactSpace RationalComb := by
  intro hpc
  let y_irr : ℝ := Real.sqrt 2 / 2
  have hy_irr_pos : 0 < y_irr := by positivity
  have hy_irr_lt1 : y_irr < 1 := by
    have hsq : Real.sqrt 2 < 2 := by
      rw [Real.sqrt_lt' (by norm_num)]; norm_num
    dsimp [y_irr]; linarith
  have hy_irr_not_rat : ∀ q : ℚ, (q : ℝ) ≠ y_irr := by
    intro q hq
    apply irrational_sqrt_two
    refine ⟨2 * q, ?_⟩
    push_cast
    dsimp [y_irr] at hq
    linarith
  let denom : RationalComb → ℝ := fun p => (p.val.1 - 1) ^ 2 + (p.val.2 - y_irr) ^ 2
  have hdenom_pos : ∀ p : RationalComb, 0 < denom p := by
    intro p
    have hnn : 0 ≤ denom p := by dsimp [denom]; positivity
    refine lt_of_le_of_ne hnn (fun h => ?_)
    have h1 : (p.val.1 - 1) ^ 2 = 0 := by
      dsimp [denom] at h; nlinarith [sq_nonneg (p.val.2 - y_irr)]
    have h2 : (p.val.2 - y_irr) ^ 2 = 0 := by
      dsimp [denom] at h; nlinarith [sq_nonneg (p.val.1 - 1)]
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
    dsimp [δ]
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
    have hden_eq : denom p = ((q : ℝ) - y_irr) ^ 2 := by simp [denom, p]
    rw [hden_eq]
    have hlt1 : (q : ℝ) - y_irr < 1 := lt_of_lt_of_le hdiff
      (le_trans hδ_le (by
        rw [div_le_one (by positivity)]
        linarith [le_max_right M (1 : ℝ)]))
    nlinarith
  have hgp_gt : max M 1 + 1 < g p := by
    dsimp [g]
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
  simp [BigIdx]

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
