/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CompactHausdorffBatch8QSetCompacta
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
import TopologyByExample.Theorems.LuzinSets
import Mathlib.Tactic.TypeStar

/-!
# Connected completely normal compacta: cone engine, Q-set cone, Kunen cone, and Luzin comb

This file formalizes a ZFC engine for connected, completely normal (`T₅`) one-point
compactifications of half-open cylinders `X × (0, 1]`, together with three conditional connected
completely normal compact Hausdorff spaces:

1. **ZFC core engine** (`TopologyByExample.ConnectedT5Engine`):
   * `perfectlyNormalSpace_prod_unitInterval`: if `X` is perfectly normal, then `X × [0, 1]` is
     perfectly normal (every open set of `X × [0, 1]` is a cozero set via a rational-interval
     tube-lemma exhaustion and a uniformly convergent series of Urysohn functions).
   * `preconnectedSpace_onePoint_prod_Ioc`: `OnePoint (X × (0, 1])` is preconnected whenever `X`
     is nonempty.
   * `completelyNormalSpace_onePoint_prod_Ioc`: `OnePoint (X × (0, 1])` is compact, Hausdorff,
     and completely normal whenever `X` is weakly locally compact, Hausdorff, and perfectly normal.
   * `frechetUrysohnSpace_onePoint_prod_Ioc`: `OnePoint (X × (0, 1])` is Fréchet–Urysohn whenever
     `X` is Hausdorff, first countable, and `OnePoint X` is Fréchet–Urysohn.
2. **`TopologyByExample.ConeMrowkaQSet.Space`** under `MA(σ-centred) ∧ ¬CH`: the connected
   one-point compactification `OnePoint (MrowkaQSet cantorQ × (0, 1])`, which is compact Hausdorff,
   connected, separable, completely normal, Fréchet–Urysohn, of cardinality and weight at most `𝔠`,
   and neither first countable, hereditarily paracompact, nor hereditarily separable.
3. **Kunen-line refinement on `[0, 1]` under `CH`** and
   **`TopologyByExample.ConeKunenLine.Space`**: the connected one-point compactification
   `OnePoint (Base × (0, 1])`, which is compact Hausdorff, connected, hereditarily separable,
   completely normal, Fréchet–Urysohn, of cardinality and weight at most `𝔠`, and neither first
   countable nor hereditarily paracompact.
4. **`TopologyByExample.LuzinCombCompact.Space`** under `CH`: the connected first-countable
   compactification `(Base × (0, 1]) ⊕ [0, 1]`, which is compact Hausdorff, connected, first
   countable, hereditarily separable, completely normal, of cardinality and weight at most `𝔠`,
   and not hereditarily paracompact.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function OnePoint
open scoped Cardinal unitInterval

/-! ## Section 1: ZFC Core Engine for Connected `T₅` One-Point Compactifications -/

namespace TopologyByExample

section ConnectedT5Engine

/-- Every open subset of a perfectly normal space is the positive locus of a continuous function
with values in `[0, 1]`. -/
private theorem exists_continuous_cozero_of_perfectlyNormalSpace {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] {U : Set X} (hUo : IsOpen U) :
    ∃ f : C(X, ℝ), (∀ x, f x ∈ Set.Icc (0 : ℝ) 1) ∧ U = {x | 0 < f x} := by
  obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.1 hUo.isClosed_compl.isGδ
  have hUeq : U = ⋃ n : ℕ, (G n)ᶜ := by
    rw [← compl_iInter, ← hGeq, compl_compl]
  have hfun : ∀ n : ℕ, ∃ g : C(X, ℝ),
      EqOn g 0 Uᶜ ∧ EqOn g 1 (G n)ᶜ ∧ ∀ x, g x ∈ Set.Icc (0 : ℝ) 1 := by
    intro n
    have hdisj : Disjoint Uᶜ (G n)ᶜ := by
      rw [Set.disjoint_left]
      intro x hxUc hxGn
      have hxG : x ∈ ⋂ k, G k := hGeq ▸ hxUc
      exact hxGn (mem_iInter.1 hxG n)
    exact exists_continuous_zero_one_of_isClosed hUo.isClosed_compl (hGo n).isClosed_compl hdisj
  choose g hg0 hg1 hgrange using hfun
  let w : ℕ → ℝ := fun n ↦ (1 / 2 : ℝ) ^ (n + 1)
  have hw_pos : ∀ n, 0 < w n := fun n ↦ pow_pos (by norm_num) (n + 1)
  have hw_sum : Summable w := by
    have hgeom : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) :=
      summable_geometric_of_lt_one (by norm_num) (by norm_num)
    simpa [w, pow_succ] using hgeom.mul_right (1 / 2 : ℝ)
  have hw_tsum : ∑' n, w n = 1 := by
    have h1 : ∑' n : ℕ, (1 / 2 : ℝ) ^ n = 2 := by
      rw [tsum_geometric_of_lt_one (by norm_num) (by norm_num)]
      norm_num
    have h2 : (∑' n : ℕ, w n) = (∑' n : ℕ, (1 / 2 : ℝ) ^ n) * (1 / 2 : ℝ) := by
      simp only [w, pow_succ, tsum_mul_right]
    rw [h2, h1]
    norm_num
  have hbound : ∀ (n : ℕ) (x : X), ‖w n * g n x‖ ≤ w n := fun n x ↦ by
    rw [Real.norm_eq_abs, abs_mul, abs_of_pos (hw_pos n), abs_of_nonneg (hgrange n x).1]
    exact mul_le_of_le_one_right (hw_pos n).le (hgrange n x).2
  have hcont : Continuous (fun x : X ↦ ∑' n : ℕ, w n * g n x) :=
    continuous_tsum (fun n ↦ continuous_const.mul (g n).continuous) hw_sum hbound
  have hsumm : ∀ x : X, Summable (fun n : ℕ ↦ w n * g n x) := fun x ↦
    Summable.of_norm_bounded hw_sum (fun n ↦ hbound n x)
  refine ⟨⟨fun x ↦ ∑' n : ℕ, w n * g n x, hcont⟩, fun x ↦ ⟨?_, ?_⟩, ?_⟩
  · exact tsum_nonneg fun n ↦ mul_nonneg (hw_pos n).le (hgrange n x).1
  · calc ∑' n, w n * g n x
        ≤ ∑' n, w n := (hsumm x).tsum_le_tsum
          (fun n ↦ mul_le_of_le_one_right (hw_pos n).le (hgrange n x).2) hw_sum
      _ = 1 := hw_tsum
  · ext x
    simp only [ContinuousMap.coe_mk, mem_ofPred_eq]
    constructor
    · intro hxU
      rw [hUeq] at hxU
      obtain ⟨n, hxn⟩ := mem_iUnion.1 hxU
      have hterm : 0 < w n * g n x := by
        have hgn : g n x = 1 := hg1 n hxn
        rw [hgn, mul_one]
        exact hw_pos n
      exact lt_of_lt_of_le hterm
        ((hsumm x).le_tsum n fun k _ ↦ mul_nonneg (hw_pos k).le (hgrange k x).1)
    · intro hpos
      by_contra hxNotU
      have hzero : (∑' n, w n * g n x) = 0 := by
        have hfun0 : (fun n : ℕ ↦ w n * g n x) = fun _ ↦ 0 := by
          funext n
          have hgn : g n x = 0 := hg0 n hxNotU
          rw [hgn, mul_zero]
        rw [hfun0, tsum_zero]
      linarith

/-- The product of a perfectly normal space with the closed unit interval `unitInterval` is
perfectly normal (ZFC). -/
theorem perfectlyNormalSpace_prod_unitInterval {X : Type*} [TopologicalSpace X]
    [PerfectlyNormalSpace X] : PerfectlyNormalSpace (X × unitInterval) := by
  classical
  have hcozero : ∀ O : Set (X × unitInterval), IsOpen O →
      ∃ H : C(X × unitInterval, ℝ), (∀ p, 0 ≤ H p) ∧ O = {p | 0 < H p} := by
    intro O hOo
    let QPair : Type := {pq : ℚ × ℚ // pq.1 < pq.2}
    have : Countable QPair := inferInstance
    have : Nonempty QPair := ⟨⟨(0, 1), by norm_num⟩⟩
    let enum : ℕ → QPair := Classical.choose (exists_surjective_nat QPair)
    have henum_surj : Surjective enum := Classical.choose_spec (exists_surjective_nat QPair)
    let W (m : QPair) : Set unitInterval :=
      {t : unitInterval | (m.val.1 : ℝ) < (t : ℝ) ∧ (t : ℝ) < (m.val.2 : ℝ)}
    let K (m : QPair) : Set unitInterval :=
      {t : unitInterval | (m.val.1 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ (m.val.2 : ℝ)}
    have hKcomp : ∀ m : QPair, IsCompact (K m) := fun m ↦ by
      have hcl : IsClosed (K m) :=
        (isClosed_le continuous_const continuous_subtypeVal).inter
          (isClosed_le continuous_subtypeVal continuous_const)
      exact hcl.isCompact
    let U (m : QPair) : Set X := {x : X | ∀ t ∈ K m, (x, t) ∈ O}
    have hUo : ∀ m : QPair, IsOpen (U m) := fun m ↦ by
      rw [isOpen_iff_forall_mem_open]
      intro x hx
      have hsub : ({x} : Set X) ×ˢ K m ⊆ O := by
        rintro ⟨x', t⟩ ⟨rfl, ht⟩
        exact hx t ht
      obtain ⟨V₁, V₂, hV₁o, _, hxV₁, hKV₂, hprod⟩ :=
        generalized_tube_lemma isCompact_singleton (hKcomp m) hOo hsub
      exact ⟨V₁, fun y hy t ht ↦ hprod ⟨hy, hKV₂ ht⟩, hV₁o, hxV₁ rfl⟩
    have hOeq : O = ⋃ m : QPair, U m ×ˢ W m := by
      ext ⟨x, t⟩
      constructor
      · intro hxt
        obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, htV₂, hprod⟩ := isOpen_prod_iff.1 hOo x t hxt
        obtain ⟨ε, hεpos, hball⟩ := Metric.isOpen_iff.1 hV₂o t htV₂
        obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (t : ℝ) - ε < (t : ℝ) by linarith)
        obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (t : ℝ) < (t : ℝ) + ε by linarith)
        have hpq : p < q := by exact_mod_cast hp2.trans hq1
        let m : QPair := ⟨(p, q), hpq⟩
        refine mem_iUnion.2 ⟨m, ?_, hp2, hq1⟩
        intro s hs
        refine hprod ⟨hxV₁, hball ?_⟩
        rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
        exact ⟨by linarith [hs.1], by linarith [hs.2]⟩
      · intro hmem
        obtain ⟨m, hxU, htW⟩ := mem_iUnion.1 hmem
        exact hxU t ⟨htW.1.le, htW.2.le⟩
    have hgetf : ∀ n : ℕ, ∃ f : C(X, ℝ),
        (∀ x, f x ∈ Set.Icc (0 : ℝ) 1) ∧ U (enum n) = {x | 0 < f x} :=
      fun n ↦ exists_continuous_cozero_of_perfectlyNormalSpace (hUo (enum n))
    choose f hfrange hfeq using hgetf
    let g (n : ℕ) : C(unitInterval, ℝ) :=
      ⟨fun t ↦ min 1 (max 0 (min ((t : ℝ) - (enum n).val.1) ((enum n).val.2 - (t : ℝ)))),
        continuous_const.min (continuous_const.max
          ((continuous_subtypeVal.sub continuous_const).min
            (continuous_const.sub continuous_subtypeVal)))⟩
    have hgrange : ∀ (n : ℕ) (t : unitInterval), g n t ∈ Set.Icc (0 : ℝ) 1 := fun n t ↦
      ⟨le_min (by norm_num) (le_max_left _ _), min_le_left _ _⟩
    have hgeq : ∀ (n : ℕ) (t : unitInterval), 0 < g n t ↔ t ∈ W (enum n) := fun n t ↦ by
      simp only [g, ContinuousMap.coe_mk, lt_min_iff, zero_lt_one, true_and, lt_max_iff,
        lt_self_iff_false, false_or, sub_pos, W, mem_ofPred_eq]
    let w : ℕ → ℝ := fun n ↦ (1 / 2 : ℝ) ^ (n + 1)
    have hw_pos : ∀ n, 0 < w n := fun n ↦ pow_pos (by norm_num) (n + 1)
    have hw_sum : Summable w := by
      have hgeom : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ n) :=
        summable_geometric_of_lt_one (by norm_num) (by norm_num)
      simpa [w, pow_succ] using hgeom.mul_right (1 / 2 : ℝ)
    have hbound : ∀ (n : ℕ) (p : X × unitInterval), ‖w n * (f n p.1 * g n p.2)‖ ≤ w n :=
      fun n p ↦ by
        have hfg0 : 0 ≤ f n p.1 * g n p.2 :=
          mul_nonneg (hfrange n p.1).1 (hgrange n p.2).1
        have hfg1 : f n p.1 * g n p.2 ≤ 1 := by
          calc f n p.1 * g n p.2 ≤ 1 * 1 :=
                mul_le_mul (hfrange n p.1).2 (hgrange n p.2).2 (hgrange n p.2).1 (by norm_num)
            _ = 1 := one_mul 1
        rw [Real.norm_eq_abs, abs_mul, abs_of_pos (hw_pos n), abs_of_nonneg hfg0]
        exact mul_le_of_le_one_right (hw_pos n).le hfg1
    have hcont : Continuous (fun p : X × unitInterval ↦ ∑' n : ℕ, w n * (f n p.1 * g n p.2)) :=
      continuous_tsum
        (fun n ↦ continuous_const.mul
          (((f n).continuous.comp continuous_fst).mul ((g n).continuous.comp continuous_snd)))
        hw_sum hbound
    have hsumm : ∀ p : X × unitInterval, Summable (fun n : ℕ ↦ w n * (f n p.1 * g n p.2)) :=
      fun p ↦ Summable.of_norm_bounded hw_sum (fun n ↦ hbound n p)
    refine ⟨⟨fun p ↦ ∑' n : ℕ, w n * (f n p.1 * g n p.2), hcont⟩, fun p ↦ ?_, ?_⟩
    · exact tsum_nonneg fun n ↦ mul_nonneg (hw_pos n).le
        (mul_nonneg (hfrange n p.1).1 (hgrange n p.2).1)
    · ext ⟨x, t⟩
      simp only [ContinuousMap.coe_mk, mem_ofPred_eq]
      constructor
      · intro hxt
        rw [hOeq] at hxt
        obtain ⟨m, hxU, htW⟩ := mem_iUnion.1 hxt
        obtain ⟨n, rfl⟩ := henum_surj m
        have hfpos : 0 < f n x := by
          have : x ∈ {y | 0 < f n y} := hfeq n ▸ hxU
          exact this
        have hgpos : 0 < g n t := (hgeq n t).2 htW
        have hterm : 0 < w n * (f n x * g n t) := mul_pos (hw_pos n) (mul_pos hfpos hgpos)
        exact lt_of_lt_of_le hterm
          ((hsumm (x, t)).le_tsum n fun k _ ↦
            mul_nonneg (hw_pos k).le (mul_nonneg (hfrange k x).1 (hgrange k t).1))
      · intro hpos
        by_contra hnotO
        have hzero : (∑' n : ℕ, w n * (f n x * g n t)) = 0 := by
          have hfun0 : (fun n : ℕ ↦ w n * (f n x * g n t)) = fun _ ↦ 0 := by
            funext n
            by_cases hxU : x ∈ U (enum n)
            · have htNotW : t ∉ W (enum n) := fun htW ↦
                hnotO (hOeq ▸ mem_iUnion.2 ⟨enum n, hxU, htW⟩)
              have hg0 : g n t = 0 :=
                le_antisymm (not_lt.1 ((hgeq n t).not.2 htNotW)) (hgrange n t).1
              simp only [hg0, mul_zero]
            · have hf0 : f n x = 0 := by
                have hnotpos : ¬0 < f n x := fun h ↦ hxU (by rw [hfeq n]; exact h)
                exact le_antisymm (not_lt.1 hnotpos) (hfrange n x).1
              simp only [hf0, zero_mul, mul_zero]
          rw [hfun0, tsum_zero]
        linarith
  have hnorm : NormalSpace (X × unitInterval) := ⟨fun A B hAc hBc hAB ↦ by
    obtain ⟨HA, hHA0, hHAeq⟩ := hcozero Aᶜ hAc.isOpen_compl
    obtain ⟨HB, hHB0, hHBeq⟩ := hcozero Bᶜ hBc.isOpen_compl
    refine ⟨{p | HA p < HB p}, {p | HB p < HA p},
      isOpen_lt HA.continuous HB.continuous, isOpen_lt HB.continuous HA.continuous, ?_, ?_, ?_⟩
    · intro p hpA
      have hA0 : HA p = 0 := by
        have hnotpos : ¬0 < HA p := fun h ↦ (Set.ext_iff.1 hHAeq p).2 h hpA
        exact le_antisymm (not_lt.1 hnotpos) (hHA0 p)
      have hBpos : 0 < HB p := (Set.ext_iff.1 hHBeq p).1 (Set.disjoint_left.1 hAB hpA)
      change HA p < HB p
      linarith
    · intro p hpB
      have hB0 : HB p = 0 := by
        have hnotpos : ¬0 < HB p := fun h ↦ (Set.ext_iff.1 hHBeq p).2 h hpB
        exact le_antisymm (not_lt.1 hnotpos) (hHB0 p)
      have hApos : 0 < HA p := (Set.ext_iff.1 hHAeq p).1 (Set.disjoint_right.1 hAB hpB)
      change HB p < HA p
      linarith
    · rw [Set.disjoint_left]
      intro p h1 h2
      exact lt_asymm (show HA p < HB p from h1) (show HB p < HA p from h2)⟩
  refine ⟨fun F hFc ↦ ?_⟩
  obtain ⟨H, hH0, hHeq⟩ := hcozero Fᶜ hFc.isOpen_compl
  have hFeq : F = ⋂ n : ℕ, {p | H p < 1 / ((n : ℝ) + 1)} := by
    ext p
    simp only [mem_iInter, mem_ofPred_eq]
    constructor
    · intro hpF n
      have hHp0 : H p = 0 := by
        have hnotpos : ¬0 < H p := fun h ↦ (Set.ext_iff.1 hHeq p).2 h hpF
        exact le_antisymm (not_lt.1 hnotpos) (hH0 p)
      rw [hHp0]
      positivity
    · intro hall
      by_contra hpNotF
      have hpos : 0 < H p := (Set.ext_iff.1 hHeq p).1 hpNotF
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
      exact not_lt_of_ge hn.le (hall n)
  rw [hFeq]
  exact IsGδ.iInter_of_isOpen fun n ↦ isOpen_lt H.continuous continuous_const

/-- Embedding of `(0, 1]` into `[0, 1]`. -/
private def iocToUnit (t : Set.Ioc (0 : ℝ) 1) : unitInterval :=
  ⟨t.val, t.property.1.le, t.property.2⟩

private theorem isOpenEmbedding_iocToUnit : IsOpenEmbedding iocToUnit := by
  have hemb : IsEmbedding iocToUnit :=
    IsEmbedding.subtypeVal.of_comp_iff.1 IsEmbedding.subtypeVal
  have hrange : range iocToUnit = {u : unitInterval | 0 < (u : ℝ)} := by
    ext u
    constructor
    · rintro ⟨t, rfl⟩; exact t.property.1
    · intro hu; exact ⟨⟨u.val, hu, u.property.2⟩, rfl⟩
  refine ⟨hemb, ?_⟩
  rw [hrange]
  exact isOpen_lt continuous_const continuous_subtypeVal

/-- `(0, 1]` is weakly locally compact as an open subspace of `[0, 1]`. -/
private theorem weaklyLocallyCompactSpace_Ioc : WeaklyLocallyCompactSpace (Set.Ioc (0 : ℝ) 1) := by
  have : LocallyCompactSpace (Set.Ioc (0 : ℝ) 1) :=
    isOpenEmbedding_iocToUnit.locallyCompactSpace
  infer_instance

/-- The product of a perfectly normal space with `(0, 1]` is perfectly normal (ZFC). -/
theorem perfectlyNormalSpace_prod_Ioc {X : Type*} [TopologicalSpace X] [PerfectlyNormalSpace X] :
    PerfectlyNormalSpace (X × Set.Ioc (0 : ℝ) 1) := by
  have : PerfectlyNormalSpace (X × unitInterval) := perfectlyNormalSpace_prod_unitInterval
  have hind : IsInducing (Prod.map (id : X → X) iocToUnit) :=
    IsInducing.id.prodMap isOpenEmbedding_iocToUnit.isInducing
  exact hind.perfectlyNormalSpace

/-- For any nonempty space `X`, the one-point compactification `OnePoint (X × (0, 1])` is
preconnected (ZFC). -/
theorem preconnectedSpace_onePoint_prod_Ioc {X : Type*} [TopologicalSpace X] [Nonempty X] :
    PreconnectedSpace (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := by
  have hIoc_conn : IsPreconnected (Set.univ : Set (Set.Ioc (0 : ℝ) 1)) := by
    have : PreconnectedSpace (Set.Ioc (0 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc
    exact isPreconnected_univ
  let ray (x : X) : Set (OnePoint (X × Set.Ioc (0 : ℝ) 1)) :=
    (fun t : Set.Ioc (0 : ℝ) 1 ↦ ((x, t) : OnePoint (X × Set.Ioc (0 : ℝ) 1))) '' Set.univ
  have hray_conn : ∀ x : X, IsPreconnected (insert ∞ (ray x)) := by
    intro x
    have hcont : Continuous (fun t : Set.Ioc (0 : ℝ) 1 ↦
        ((x, t) : OnePoint (X × Set.Ioc (0 : ℝ) 1))) :=
      OnePoint.continuous_coe.comp (continuous_const.prodMk continuous_id)
    have hpre : IsPreconnected (ray x) := hIoc_conn.image _ hcont.continuousOn
    refine hpre.subset_closure (subset_insert ∞ (ray x)) ?_
    refine insert_subset ?_ subset_closure
    rw [mem_closure_iff]
    intro U hUo hinfU
    have hKcomp : IsCompact ((((↑) : X × Set.Ioc (0 : ℝ) 1 → _) ⁻¹' U)ᶜ) :=
      ((OnePoint.isOpen_iff_of_mem hinfU).1 hUo).2
    let S : Set ℝ := (fun p : X × Set.Ioc (0 : ℝ) 1 ↦ (p.2 : ℝ)) ''
      ((((↑) : X × Set.Ioc (0 : ℝ) 1 → _) ⁻¹' U)ᶜ)
    have hScomp : IsCompact S := hKcomp.image (continuous_subtypeVal.comp continuous_snd)
    rcases S.eq_empty_or_nonempty with hSemp | hSne
    · let t₁ : Set.Ioc (0 : ℝ) 1 := ⟨1, by norm_num, le_rfl⟩
      have hmem : ((x, t₁) : OnePoint (X × Set.Ioc (0 : ℝ) 1)) ∈ U := by
        by_contra hnot
        have : (1 : ℝ) ∈ S := ⟨(x, t₁), hnot, rfl⟩
        rw [hSemp] at this
        exact this
      exact ⟨((x, t₁) : OnePoint (X × Set.Ioc (0 : ℝ) 1)), hmem, ⟨t₁, mem_univ _, rfl⟩⟩
    · obtain ⟨m, hmS, hmin⟩ := hScomp.exists_isMinOn hSne continuousOn_id
      obtain ⟨p, _, hpm⟩ := hmS
      have hmpos : 0 < m := hpm ▸ p.2.property.1
      have hmle : m ≤ 1 := hpm ▸ p.2.property.2
      let t₀ : Set.Ioc (0 : ℝ) 1 := ⟨m / 2, by linarith, by linarith⟩
      have hmem : ((x, t₀) : OnePoint (X × Set.Ioc (0 : ℝ) 1)) ∈ U := by
        by_contra hnot
        have htS : (t₀ : ℝ) ∈ S := ⟨(x, t₀), hnot, rfl⟩
        have hle : m ≤ m / 2 := hmin htS
        linarith
      exact ⟨((x, t₀) : OnePoint (X × Set.Ioc (0 : ℝ) 1)), hmem, ⟨t₀, mem_univ _, rfl⟩⟩
  refine ⟨?_⟩
  have huniv : (Set.univ : Set (OnePoint (X × Set.Ioc (0 : ℝ) 1))) =
      ⋃ x : X, insert ∞ (ray x) := by
    ext z
    simp only [mem_univ, mem_iUnion, true_iff]
    cases z with
    | infty => exact ⟨Classical.arbitrary X, Or.inl rfl⟩
    | coe p => exact ⟨p.1, Or.inr ⟨p.2, mem_univ _, rfl⟩⟩
  rw [huniv]
  exact isPreconnected_iUnion ⟨∞, mem_iInter.2 fun _ ↦ Or.inl rfl⟩ hray_conn

/-- If `X` is weakly locally compact, Hausdorff, and perfectly normal, then
`OnePoint (X × (0, 1])` is completely normal (ZFC). -/
theorem completelyNormalSpace_onePoint_prod_Ioc {X : Type*} [TopologicalSpace X]
    [WeaklyLocallyCompactSpace X] [T2Space X] [PerfectlyNormalSpace X] :
    CompletelyNormalSpace (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := by
  have : WeaklyLocallyCompactSpace (Set.Ioc (0 : ℝ) 1) := weaklyLocallyCompactSpace_Ioc
  have : PerfectlyNormalSpace (X × Set.Ioc (0 : ℝ) 1) := perfectlyNormalSpace_prod_Ioc
  exact completelyNormalSpace_onePoint

/-- If `X` is Hausdorff and first countable, and `OnePoint X` is Fréchet–Urysohn, then
`OnePoint (X × (0, 1])` is Fréchet–Urysohn (ZFC). -/
theorem frechetUrysohnSpace_onePoint_prod_Ioc {X : Type*} [TopologicalSpace X]
    [T2Space X] [FirstCountableTopology X] [FrechetUrysohnSpace (OnePoint X)] :
    FrechetUrysohnSpace (OnePoint (X × Set.Ioc (0 : ℝ) 1)) := by
  classical
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | coe p =>
    have h1 : p ∈ closure
        (((↑) : X × Set.Ioc (0 : ℝ) 1 → OnePoint (X × Set.Ioc (0 : ℝ) 1)) ⁻¹' A) := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image, mem_preimage]
      refine mem_closure_iff.2 fun U hUo hpU ↦ ?_
      have hUopen : IsOpen (((↑) : X × Set.Ioc (0 : ℝ) 1 → OnePoint (X × Set.Ioc (0 : ℝ) 1)) ''
          (((↑) : X × Set.Ioc (0 : ℝ) 1 → OnePoint (X × Set.Ioc (0 : ℝ) 1)) ⁻¹' U)) :=
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (hUo.preimage OnePoint.continuous_coe)
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.1 hz _ hUopen ⟨p, hpU, rfl⟩
      rcases hw1 with ⟨q, hqU, rfl⟩
      exact ⟨(q : OnePoint (X × Set.Ioc (0 : ℝ) 1)), hqU, ⟨q, hw2, rfl⟩⟩
    obtain ⟨u, hu, hup⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨fun n ↦ (u n : OnePoint (X × Set.Ioc (0 : ℝ) 1)), hu,
      (OnePoint.continuous_coe.tendsto p).comp hup⟩
  | infty =>
    by_cases hinfA : (∞ : OnePoint (X × Set.Ioc (0 : ℝ) 1)) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set (X × Set.Ioc (0 : ℝ) 1) :=
      ((↑) : X × Set.Ioc (0 : ℝ) 1 → OnePoint (X × Set.Ioc (0 : ℝ) 1)) ⁻¹' A
    have hB_not_compact : ∀ K : Set (X × Set.Ioc (0 : ℝ) 1),
        IsClosed K → IsCompact K → ∃ p ∈ B, p ∉ K := by
      intro K hKc hKk
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint (X × Set.Ioc (0 : ℝ) 1))) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff_nhds.1 hz _ hnhd
      rcases hw1 with ⟨p, hpK, rfl⟩ | rfl
      · exact ⟨p, hw2, hpK⟩
      · exact (hinfA hw2).elim
    by_cases hlow : ∀ n : ℕ, ∃ p ∈ B, (p.2 : ℝ) < 1 / ((n : ℝ) + 1)
    · choose p hpB hplt using hlow
      refine ⟨fun n ↦ (p n : OnePoint (X × Set.Ioc (0 : ℝ) 1)), hpB,
        OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      let S : Set ℝ := (fun q : X × Set.Ioc (0 : ℝ) 1 ↦ (q.2 : ℝ)) '' K
      have hScomp : IsCompact S := hK.2.image (continuous_subtypeVal.comp continuous_snd)
      rcases S.eq_empty_or_nonempty with hSemp | hSne
      · refine Filter.Eventually.of_forall fun n ↦ Or.inl ⟨p n, fun hmem ↦ ?_, rfl⟩
        have : ((p n).2 : ℝ) ∈ S := ⟨p n, hmem, rfl⟩
        rw [hSemp] at this
        exact this
      · obtain ⟨m, hmS, hmin⟩ := hScomp.exists_isMinOn hSne continuousOn_id
        obtain ⟨q, _, hqm⟩ := hmS
        have hmpos : 0 < m := hqm ▸ q.2.property.1
        obtain ⟨N, hN⟩ := exists_nat_one_div_lt hmpos
        refine Filter.eventually_atTop.2 ⟨N, fun n hn ↦ Or.inl ⟨p n, fun hmem ↦ ?_, rfl⟩⟩
        have hle : m ≤ ((p n).2 : ℝ) := hmin ⟨p n, hmem, rfl⟩
        have hdiv : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
        linarith [hplt n]
    · push Not at hlow
      obtain ⟨N, hN⟩ := hlow
      let ε : ℝ := 1 / ((N : ℝ) + 1)
      have hεpos : 0 < ε := by positivity
      let J : Set (Set.Ioc (0 : ℝ) 1) := {t : Set.Ioc (0 : ℝ) 1 | ε ≤ (t : ℝ)}
      have hJcomp : IsCompact J := by
        have hEq : Subtype.val '' J = Set.Icc ε 1 := by
          ext r
          simp only [J, mem_image, mem_ofPred_eq, Subtype.exists, mem_Ioc, mem_Icc]
          constructor
          · rintro ⟨s, ⟨_, hs1⟩, hεs, rfl⟩; exact ⟨hεs, hs1⟩
          · rintro ⟨hεr, hr1⟩; exact ⟨r, ⟨lt_of_lt_of_le hεpos hεr, hr1⟩, hεr, rfl⟩
        rw [IsEmbedding.subtypeVal.isCompact_iff, hEq]
        exact isCompact_Icc
      let AX : Set (OnePoint X) := ((↑) : X → OnePoint X) '' (Prod.fst '' B)
      have hinfAX : (∞ : OnePoint X) ∈ closure AX := by
        rw [mem_closure_iff_nhds_basis OnePoint.hasBasis_nhds_infty]
        intro KX ⟨hKXc, hKXk⟩
        have hprod_k : IsCompact (KX ×ˢ J) := hKXk.prod hJcomp
        obtain ⟨p, hpB, hpNot⟩ := hB_not_compact (KX ×ˢ J) hprod_k.isClosed hprod_k
        have hp1Not : p.1 ∉ KX := fun hp1 ↦ hpNot ⟨hp1, hN p hpB⟩
        exact ⟨(p.1 : OnePoint X), ⟨p.1, ⟨p, hpB, rfl⟩, rfl⟩, Or.inl ⟨p.1, hp1Not, rfl⟩⟩
      obtain ⟨u, huAX, hutend⟩ := FrechetUrysohnSpace.closure_subset_seqClosure AX hinfAX
      have hlift : ∀ n : ℕ, ∃ p ∈ B, (p.1 : OnePoint X) = u n := fun n ↦ by
        obtain ⟨x, ⟨p, hpB, rfl⟩, hx⟩ := huAX n
        exact ⟨p, hpB, hx⟩
      choose p hpB hpeq using hlift
      refine ⟨fun n ↦ (p n : OnePoint (X × Set.Ioc (0 : ℝ) 1)), hpB,
        OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
      let KX : Set X := Prod.fst '' K
      have hKXk : IsCompact KX := hK.2.image continuous_fst
      have hnhdX : ((↑) '' KXᶜ ∪ {∞} : Set (OnePoint X)) ∈ 𝓝 (∞ : OnePoint X) :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKXk.isClosed, hKXk⟩
      filter_upwards [hutend.eventually hnhdX] with n hn
      refine Or.inl ⟨p n, fun hpK ↦ ?_, rfl⟩
      rw [← hpeq n] at hn
      rcases hn with ⟨x, hxNot, hxeq⟩ | hinf
      · exact hxNot (OnePoint.coe_injective hxeq ▸ ⟨p n, hpK, rfl⟩)
      · exact OnePoint.coe_ne_infty (p n).1 hinf

end ConnectedT5Engine

end TopologyByExample

/-! ## Section 2: `ConeMrowkaQSet.Space` under `MA(σ-centred) ∧ ¬CH` -/

namespace TopologyByExample.MrowkaQSetConstruction.MrowkaQSet

/-- Every subset of `range tip` is closed in `MrowkaQSet Q`. -/
private theorem isClosed_of_subset_range_tip {Q : Set (ℕ → Bool)} {S : Set (MrowkaQSet Q)}
    (hS : S ⊆ range tip) : IsClosed S := by
  rw [← isOpen_compl_iff]
  intro q hqNot
  refine ⟨0, fun x hx hxS ↦ ?_⟩
  obtain ⟨q', rfl⟩ := hS hxS
  rw [mem_basicNbhd_tip_iff] at hx
  exact hqNot (hx ▸ hxS)

/-- Under `MA(σ-centred) ∧ ¬CH`, `MrowkaQSet Q` is perfectly normal whenever `#Q ≤ ℵ₁`. -/
theorem perfectlyNormalSpace {Q : Set (ℕ → Bool)}
    (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hnotCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1)
    (hQ : #Q ≤ Cardinal.aleph 1) :
    PerfectlyNormalSpace (MrowkaQSet Q) := by
  have : CompletelyNormalSpace (MrowkaQSet Q) := completelyNormalSpace hMA hnotCH hQ
  refine ⟨fun F hFc ↦ ?_⟩
  let S_tip : Set (MrowkaQSet Q) := Fᶜ ∩ range tip
  have hStip_closed : IsClosed S_tip := isClosed_of_subset_range_tip inter_subset_right
  let S_node : Set (List Bool) := {s : List Bool | (node s : MrowkaQSet Q) ∈ Fᶜ}
  have hFeq : F = S_tipᶜ ∩ ⋂ s ∈ S_node, ({node s} : Set (MrowkaQSet Q))ᶜ := by
    ext x
    simp only [mem_inter_iff, mem_compl_iff, mem_iInter, mem_singleton_iff, S_tip, S_node]
    cases x with
    | tip q =>
      constructor
      · intro hxF
        exact ⟨fun h ↦ h.1 hxF, fun s _ hEq ↦ by cases hEq⟩
      · rintro ⟨hnot, _⟩
        by_contra hxNot
        exact hnot ⟨hxNot, ⟨q, rfl⟩⟩
    | node s =>
      constructor
      · intro hxF
        refine ⟨fun ⟨_, h⟩ ↦ ?_, fun s' hs' hEq ↦ ?_⟩
        · obtain ⟨q, hq⟩ := h; cases hq
        · cases hEq; exact hs' hxF
      · rintro ⟨_, hall⟩
        by_contra hxNot
        exact hall s hxNot rfl
  rw [hFeq]
  exact hStip_closed.isOpen_compl.isGδ.inter
    (IsGδ.biInter_of_isOpen (Set.to_countable S_node) fun s _ ↦
      (isClopen_singleton_node s).isClosed.isOpen_compl)

end TopologyByExample.MrowkaQSetConstruction.MrowkaQSet

namespace TopologyByExample.ConeMrowkaQSet

open TopologyByExample.MrowkaQSetConstruction

/-- The connected one-point compactification `OnePoint (MrowkaQSet cantorQ × (0, 1])` under
`MA(σ-centred) ∧ ¬CH`. -/
@[ext]
structure Space (hMA : SetTheory.MartinsAxiomSigmaCentredFull)
    (hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1) : Type where
  /-- The underlying point of `OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)`. -/
  toOnePoint : OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)

variable {hMA : SetTheory.MartinsAxiomSigmaCentredFull}
  {hNCH : Cardinal.continuum.{0} ≠ Cardinal.aleph 1}

/-- The `TopologicalSpace` instance on `ConeMrowkaQSet.Space hMA hNCH`, induced from
`OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)`. -/
instance instTopologicalSpace : TopologicalSpace (Space hMA hNCH) :=
  TopologicalSpace.induced Space.toOnePoint inferInstance

/-- Homeomorphism between `ConeMrowkaQSet.Space hMA hNCH` and
`OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)`. -/
private def homeoOnePoint :
    Space hMA hNCH ≃ₜ OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1) where
  toFun := Space.toOnePoint
  invFun := Space.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.2 continuous_id

/-- `ConeMrowkaQSet.Space hMA hNCH` is compact. -/
instance instCompactSpace : CompactSpace (Space hMA hNCH) :=
  homeoOnePoint.symm.compactSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` is compact. -/
theorem compactSpace : CompactSpace (Space hMA hNCH) := instCompactSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` is Hausdorff. -/
instance instT2Space : T2Space (Space hMA hNCH) := by
  have : WeaklyLocallyCompactSpace (Set.Ioc (0 : ℝ) 1) := weaklyLocallyCompactSpace_Ioc
  have : T2Space (OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)) := t2Space_onePoint
  exact homeoOnePoint.isEmbedding.t2Space

/-- `ConeMrowkaQSet.Space hMA hNCH` is Hausdorff. -/
theorem t2Space : T2Space (Space hMA hNCH) := instT2Space

/-- `ConeMrowkaQSet.Space hMA hNCH` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (Space hMA hNCH) := by
  have : Nonempty (MrowkaQSet cantorQ) := ⟨MrowkaQSet.node []⟩
  have : PreconnectedSpace (OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)) :=
    preconnectedSpace_onePoint_prod_Ioc
  exact ⟨by
    have hEq : (homeoOnePoint (hMA := hMA) (hNCH := hNCH)).symm '' Set.univ = Set.univ := by
      rw [image_univ,
        Set.range_eq_univ.2 (homeoOnePoint (hMA := hMA) (hNCH := hNCH)).symm.surjective]
    rw [← hEq]
    exact isPreconnected_univ.image _
      (homeoOnePoint (hMA := hMA) (hNCH := hNCH)).symm.continuous.continuousOn⟩

/-- `ConeMrowkaQSet.Space hMA hNCH` is nonempty. -/
theorem nonempty : Nonempty (Space hMA hNCH) := ⟨⟨∞⟩⟩

/-- `ConeMrowkaQSet.Space hMA hNCH` is nontrivial. -/
theorem nontrivial : Nontrivial (Space hMA hNCH) :=
  ⟨⟨⟨∞⟩, ⟨((MrowkaQSet.node [], ⟨1, by norm_num, le_rfl⟩) :
    MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)⟩,
    fun h ↦ (OnePoint.coe_ne_infty _).symm (congrArg Space.toOnePoint h)⟩⟩

/-- `ConeMrowkaQSet.Space hMA hNCH` is separable. -/
instance instSeparableSpace : SeparableSpace (Space hMA hNCH) :=
  (Homeomorph.separableSpace_iff homeoOnePoint).2 inferInstance

/-- `ConeMrowkaQSet.Space hMA hNCH` is separable. -/
theorem separableSpace : SeparableSpace (Space hMA hNCH) := instSeparableSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` satisfies the countable chain condition. -/
theorem ccc :
    ∀ S : Set (Set (Space hMA hNCH)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  countableChainCondition_of_separableSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` has cardinality at most the continuum. -/
theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hMA hNCH) := by
  change #(Space hMA hNCH) ≤ 𝔠
  rw [TopologyByExample.cardinalityAtMostContinuum_iff homeoOnePoint,
    CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff, Cardinal.mk_prod,
    Cardinal.lift_id, Cardinal.lift_id]
  have hM : #(MrowkaQSet cantorQ) ≤ 𝔠 := by
    rw [Cardinal.mk_congr (MrowkaQSet.equivSum (Q := cantorQ)), Cardinal.mk_sum]
    have h1 : #(List Bool) ≤ 𝔠 :=
      (Cardinal.mk_le_aleph0 (α := List Bool)).trans Cardinal.aleph0_lt_continuum.le
    have h2 : #cantorQ ≤ 𝔠 := cantorQ_card.le.trans Cardinal.aleph_one_le_continuum
    simpa only [Cardinal.lift_eq_id, Cardinal.mk_eq_aleph0, id_eq,
        ge_iff_le] using Cardinal.add_le_of_le Cardinal.aleph0_lt_continuum.le h1 h2
  have hI : #(Set.Ioc (0 : ℝ) 1) ≤ 𝔠 := by
    have hle : #(Set.Ioc (0 : ℝ) 1) ≤ #ℝ := Cardinal.mk_set_le _
    rwa [Cardinal.mk_real] at hle
  calc #(MrowkaQSet cantorQ) * #(Set.Ioc (0 : ℝ) 1)
      ≤ 𝔠 * 𝔠 := mul_le_mul' hM hI
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-- `ConeMrowkaQSet.Space hMA hNCH` has weight at most the continuum. -/
instance instWeightAtMostContinuum : WeightAtMostContinuum (Space hMA hNCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum (hMA := hMA) (hNCH := hNCH))

/-- `ConeMrowkaQSet.Space hMA hNCH` has weight at most the continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum (Space hMA hNCH) :=
  instWeightAtMostContinuum

/-- `ConeMrowkaQSet.Space hMA hNCH` is completely normal (`T₅`). -/
instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hMA hNCH) := by
  have : PerfectlyNormalSpace (MrowkaQSet cantorQ) :=
    MrowkaQSet.perfectlyNormalSpace hMA hNCH cantorQ_card.le
  have : CompletelyNormalSpace (OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)) :=
    completelyNormalSpace_onePoint_prod_Ioc
  exact homeoOnePoint.isInducing.completelyNormalSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` is completely normal (`T₅`). -/
theorem completelyNormalSpace : CompletelyNormalSpace (Space hMA hNCH) :=
  instCompletelyNormalSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` is Fréchet–Urysohn. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace (Space hMA hNCH) := by
  have : FrechetUrysohnSpace (OnePoint (MrowkaQSet cantorQ)) :=
    MrowkaQSet.frechetUrysohnSpace_onePoint hMA hNCH cantorQ_card.le
  have : FrechetUrysohnSpace (OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)) :=
    frechetUrysohnSpace_onePoint_prod_Ioc
  exact homeoOnePoint.isInducing.frechetUrysohnSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace (Space hMA hNCH) :=
  instFrechetUrysohnSpace

/-- Closed embedding of `MrowkaQSet cantorQ` into `MrowkaQSet cantorQ × (0, 1]` at height `1`. -/
private theorem isClosedEmbedding_sliceOne :
    IsClosedEmbedding (fun x : MrowkaQSet cantorQ ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) := by
  have hemb : IsEmbedding (fun x : MrowkaQSet cantorQ ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) := by
    refine ⟨⟨?_⟩, fun _ _ h ↦ congrArg Prod.fst h⟩
    refine le_antisymm ?_ ?_
    · rw [← continuous_iff_le_induced]
      exact continuous_id.prodMk continuous_const
    · intro U hUo
      refine ⟨U ×ˢ Set.univ, hUo.prod isOpen_univ, ?_⟩
      ext x; simp only [Ioc.mk_one, mem_univ, mk_preimage_prod_left]
  refine ⟨hemb, ?_⟩
  have hrange : range (fun x : MrowkaQSet cantorQ ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) =
      Prod.snd ⁻¹' {(⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1)} := by
    ext ⟨x, t⟩
    simp only [Ioc.mk_one, mem_range, eq_comm, Prod.mk.injEq, exists_and_right, ↓existsAndEq,
        true_and, mem_preimage, mem_singleton_iff]
  rw [hrange]
  exact isClosed_singleton.preimage continuous_snd

/-- `ConeMrowkaQSet.Space hMA hNCH` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Space hMA hNCH) := by
  intro _
  have : FirstCountableTopology (OnePoint (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)) :=
    homeoOnePoint.symm.isEmbedding.firstCountableTopology
  have hnotL : ¬LindelofSpace (MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1) := by
    intro _
    have hLsub : LindelofSpace (range (fun x : MrowkaQSet cantorQ ↦
        (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1)))) :=
      isLindelof_iff_lindelofSpace.1 isClosedEmbedding_sliceOne.isClosed_range.isLindelof
    have : LindelofSpace (MrowkaQSet cantorQ) :=
      (Homeomorph.lindelofSpace_iff isClosedEmbedding_sliceOne.isEmbedding.toHomeomorph).2 hLsub
    exact MrowkaQSet.not_paracompactSpace cantorQ_uncountable inferInstance
  exact CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnotL inferInstance

/-- `ConeMrowkaQSet.Space hMA hNCH` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hMA hNCH) := by
  intro hHP
  let f : MrowkaQSet cantorQ → Space hMA hNCH :=
    fun x ↦ ⟨((x, ⟨1, by norm_num, le_rfl⟩) : MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)⟩
  have hf : IsEmbedding f :=
    homeoOnePoint.symm.isEmbedding.comp
      (OnePoint.isOpenEmbedding_coe.isEmbedding.comp isClosedEmbedding_sliceOne.isEmbedding)
  have : ParacompactSpace (range f) := hHP.out (range f)
  exact MrowkaQSet.not_paracompactSpace cantorQ_uncountable
    ((Homeomorph.paracompactSpace_iff hf.toHomeomorph).2 inferInstance)

/-- `ConeMrowkaQSet.Space hMA hNCH` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace : ¬HereditarilySeparableSpace (Space hMA hNCH) := by
  intro hHS
  let f : MrowkaQSet cantorQ → Space hMA hNCH :=
    fun x ↦ ⟨((x, ⟨1, by norm_num, le_rfl⟩) : MrowkaQSet cantorQ × Set.Ioc (0 : ℝ) 1)⟩
  have hf : IsEmbedding f :=
    homeoOnePoint.symm.isEmbedding.comp
      (OnePoint.isOpenEmbedding_coe.isEmbedding.comp isClosedEmbedding_sliceOne.isEmbedding)
  have hHS_M : HereditarilySeparableSpace (MrowkaQSet cantorQ) := ⟨fun S ↦ by
    have hemb : IsEmbedding (fun x : S ↦ f x.val) := hf.comp IsEmbedding.subtypeVal
    have hEq : range (fun x : S ↦ f x.val) = f '' S := by
      ext y; simp only [mem_range, Subtype.exists, exists_prop, mem_image]
    have : SeparableSpace (f '' S : Set (Space hMA hNCH)) := hHS.out (f '' S)
    exact (Homeomorph.separableSpace_iff (hemb.toHomeomorph.trans (Homeomorph.setCongr hEq))).2
      inferInstance⟩
  exact MrowkaQSet.not_hereditarilySeparableSpace cantorQ_uncountable hHS_M

/-- `ConeMrowkaQSet.Space hMA hNCH` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (Space hMA hNCH) := fun _ ↦
  not_firstCountableTopology (hMA := hMA) (hNCH := hNCH)
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `ConeMrowkaQSet.Space hMA hNCH` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace (Space hMA hNCH) := fun _ ↦
  not_perfectlyNormalSpace (hMA := hMA) (hNCH := hNCH) inferInstance

/-- `ConeMrowkaQSet.Space hMA hNCH` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space hMA hNCH) := fun _ ↦ by
  have : Nontrivial (Space hMA hNCH) := nontrivial
  exact not_preconnectedSpace_of_nontrivial (preconnectedSpace (hMA := hMA) (hNCH := hNCH))

/-- `ConeMrowkaQSet.Space hMA hNCH` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace (Space hMA hNCH) := fun _ ↦
  not_zeroDimensionalSpace (hMA := hMA) (hNCH := hNCH) inferInstance

/-- `ConeMrowkaQSet.Space hMA hNCH` is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace (Space hMA hNCH) := fun _ ↦
  not_metrizableSpace (hMA := hMA) (hNCH := hNCH)
    CompactHausdorff.corsonCompact_separable_metrizable

/-- `ConeMrowkaQSet.Space hMA hNCH` is not dyadic. -/
theorem not_dyadicSpace : ¬DyadicSpace (Space hMA hNCH) := fun _ ↦
  not_metrizableSpace (hMA := hMA) (hNCH := hNCH)
    CompactHausdorff.dyadic_completelyNormal_metrizable

end TopologyByExample.ConeMrowkaQSet

/-! ## Section 3: Two-sided Kunen-line refinement on `unitInterval` under `CH` -/

namespace TopologyByExample.KunenUnitInterval

/-! ### Subsection 3.1: `unitInterval` metric helpers and dense Luzin subset under `CH` -/

/-- Radius `2 / (k + 1)` used in the Kunen-line refinement on `unitInterval`. -/
private def rad (k : ℕ) : ℝ := 2 / ((k : ℝ) + 1)

private theorem rad_pos (k : ℕ) : 0 < rad k := by
  unfold rad; positivity

private theorem rad_anti {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) : rad k₂ ≤ rad k₁ := by
  unfold rad
  have h1 : (0 : ℝ) < (k₁ : ℝ) + 1 := by positivity
  have h2 : (k₁ : ℝ) + 1 ≤ (k₂ : ℝ) + 1 := by exact_mod_cast Nat.add_le_add_right hle 1
  exact div_le_div_of_nonneg_left (by norm_num) h1 h2

/-- Open ball of radius `2 / (k + 1)` in `unitInterval`. -/
private def ballR (c : unitInterval) (k : ℕ) : Set unitInterval :=
  Metric.ball c (rad k)

private theorem ballR_anti {c : unitInterval} {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) :
    ballR c k₂ ⊆ ballR c k₁ :=
  Metric.ball_subset_ball (rad_anti hle)

private theorem self_mem_ballR (c : unitInterval) (k : ℕ) : c ∈ ballR c k :=
  Metric.mem_ball_self (rad_pos k)

private theorem isOpen_ballR (c : unitInterval) (k : ℕ) : IsOpen (ballR c k) :=
  Metric.isOpen_ball

private theorem exists_rad_lt {ε : ℝ} (hε : 0 < ε) : ∃ k : ℕ, rad k < ε := by
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < ε / 2 by linarith)
  refine ⟨k, ?_⟩
  unfold rad
  rw [show (2 : ℝ) / ((k : ℝ) + 1) = 2 * (1 / ((k : ℝ) + 1)) by ring]
  linarith

private theorem exists_ballR_subset_of_isOpen {U : Set unitInterval} (hUo : IsOpen U)
    {c : unitInterval} (hc : c ∈ U) : ∃ k : ℕ, ballR c k ⊆ U := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo c hc
  obtain ⟨k, hk⟩ := exists_rad_lt hε
  exact ⟨k, (Metric.ball_subset_ball hk.le).trans hball⟩

private theorem disjoint_ball_of_two_mul_le {c₁ c₂ : unitInterval} {r : ℝ}
    (hr : 2 * r ≤ dist c₁ c₂) : Disjoint (Metric.ball c₁ r) (Metric.ball c₂ r) := by
  rw [Set.disjoint_left]
  intro d hd₁ hd₂
  have h1 : dist d c₁ < r := Metric.mem_ball.1 hd₁
  have h2 : dist d c₂ < r := Metric.mem_ball.1 hd₂
  have htri : dist c₁ c₂ ≤ dist c₁ d + dist d c₂ := dist_triangle c₁ d c₂
  rw [dist_comm c₁ d] at htri
  linarith

private theorem perfectSpace_unitInterval : PerfectSpace unitInterval := by
  by_contra h
  obtain ⟨c, hc⟩ := (hasIsolatedPoint_iff_not_perfectSpace.mpr h).exists_isOpen_singleton
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hc c (mem_singleton c)
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδpos : 0 < δ := lt_min (by linarith) (by norm_num)
  have hδlt : δ < ε := lt_of_le_of_lt (min_le_left _ _) (by linarith)
  have hδle : δ ≤ 1 / 2 := min_le_right _ _
  by_cases hhalf : (c : ℝ) ≤ 1 / 2
  · let c' : unitInterval := ⟨(c : ℝ) + δ, by linarith [c.property.1], by linarith⟩
    have hc'ball : c' ∈ Metric.ball c ε := by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have : (c' : ℝ) - (c : ℝ) = δ := by simp only [add_sub_cancel_left, c']
      rw [this, abs_of_pos hδpos]
      exact hδlt
    have heq : c' = c := mem_singleton_iff.1 (hball hc'ball)
    have hval : (c' : ℝ) = (c : ℝ) := congrArg Subtype.val heq
    simp only [add_eq_left, c'] at hval
    linarith
  · let c' : unitInterval := ⟨(c : ℝ) - δ, by linarith, by linarith [c.property.2]⟩
    have hc'ball : c' ∈ Metric.ball c ε := by
      rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
      have : (c' : ℝ) - (c : ℝ) = -δ := by simp only [sub_sub_cancel_left, c']
      rw [this, abs_neg, abs_of_pos hδpos]
      exact hδlt
    have heq : c' = c := mem_singleton_iff.1 (hball hc'ball)
    have hval : (c' : ℝ) = (c : ℝ) := congrArg Subtype.val heq
    simp only [sub_eq_self, c'] at hval
    linarith

private theorem cardinal_unitInterval : #unitInterval = 𝔠 :=
  Cardinal.mk_Icc_real zero_lt_one

/-- Countable dense subset of `unitInterval` consisting of rational points. -/
private def denseCountableUnit : Set unitInterval :=
  { t : unitInterval | ∃ q : ℚ, (t : ℝ) = (q : ℝ) }

private theorem countable_denseCountableUnit : denseCountableUnit.Countable := by
  have hsub : denseCountableUnit ⊆ Subtype.val ⁻¹' range (Rat.cast : ℚ → ℝ) := by
    intro t ⟨q, hq⟩
    exact ⟨q, hq.symm⟩
  exact ((countable_range (Rat.cast : ℚ → ℝ)).preimage Subtype.val_injective).mono hsub

private theorem dense_denseCountableUnit : Dense denseCountableUnit := by
  rw [dense_iff_inter_open]
  intro U hUo ⟨c, hcU⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hUo c hcU
  by_cases hhalf : (c : ℝ) ≤ 1 / 2
  · let δ : ℝ := min ε (1 / 2)
    have hδpos : 0 < δ := lt_min hε (by norm_num)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (c : ℝ) < (c : ℝ) + δ by linarith)
    let t : unitInterval :=
      ⟨(q : ℝ), by linarith [c.property.1], by linarith [min_le_right ε (1 / 2 : ℝ)]⟩
    refine ⟨t, hball ?_, ⟨q, rfl⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith, by linarith [min_le_left ε (1 / 2 : ℝ)]⟩
  · let δ : ℝ := min ε (1 / 2)
    have hδpos : 0 < δ := lt_min hε (by norm_num)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (c : ℝ) - δ < (c : ℝ) by linarith)
    let t : unitInterval :=
      ⟨(q : ℝ), by linarith [min_le_right ε (1 / 2 : ℝ)], by linarith [c.property.2]⟩
    refine ⟨t, hball ?_, ⟨q, rfl⟩⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith [min_le_left ε (1 / 2 : ℝ)], by linarith⟩

/-- Every open subset of `unitInterval` is covered by countably many open sets whose closures lie
inside it. -/
theorem exists_countable_open_closure_cover_unitInterval {O : Set unitInterval} (hOo : IsOpen O) :
    ∃ 𝒞 : Set (Set unitInterval),
      𝒞.Countable ∧ (∀ U ∈ 𝒞, IsOpen U ∧ closure U ⊆ O) ∧ O ⊆ ⋃₀ 𝒞 := by
  let openI (pq : ℚ × ℚ) : Set unitInterval :=
    {t : unitInterval | (pq.1 : ℝ) < (t : ℝ) ∧ (t : ℝ) < (pq.2 : ℝ)}
  let closedI (pq : ℚ × ℚ) : Set unitInterval :=
    {t : unitInterval | (pq.1 : ℝ) ≤ (t : ℝ) ∧ (t : ℝ) ≤ (pq.2 : ℝ)}
  let 𝒞 : Set (Set unitInterval) :=
    {U | ∃ pq : ℚ × ℚ, U = openI pq ∧ closedI pq ⊆ O}
  refine ⟨𝒞, ?_, ?_, ?_⟩
  · refine (countable_range openI).mono ?_
    rintro U ⟨pq, hU, -⟩
    exact ⟨pq, hU.symm⟩
  · rintro U ⟨pq, rfl, hsub⟩
    have hUo : IsOpen (openI pq) :=
      (isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const)
    have hKc : IsClosed (closedI pq) :=
      (isClosed_le continuous_const continuous_subtypeVal).inter
        (isClosed_le continuous_subtypeVal continuous_const)
    have hUK : openI pq ⊆ closedI pq := fun _ h ↦ ⟨h.1.le, h.2.le⟩
    exact ⟨hUo, (closure_minimal hUK hKc).trans hsub⟩
  · intro t htO
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hOo t htO
    obtain ⟨p, hp1, hp2⟩ := exists_rat_btwn (show (t : ℝ) - ε < (t : ℝ) by linarith)
    obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show (t : ℝ) < (t : ℝ) + ε by linarith)
    refine ⟨openI (p, q), ⟨(p, q), rfl, fun s hs ↦ hball ?_⟩, hp2, hq1⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq, abs_lt]
    exact ⟨by linarith [hs.1], by linarith [hs.2]⟩

private theorem exists_dense_luzin_injection (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ∃ π : OmegaOne → unitInterval,
      Injective π ∧ IsLuzinSet (range π) ∧ Dense (range π) := by
  have : PerfectSpace unitInterval := perfectSpace_unitInterval
  obtain ⟨L, hL⟩ := LuzinCH.exists_isLuzinSet (X := unitInterval) hCH
  let P : Set unitInterval := L ∪ denseCountableUnit
  have hPLuz : IsLuzinSet P := by
    refine ⟨fun hc ↦ hL.not_countable (hc.mono subset_union_left), fun M hM ↦ ?_⟩
    rw [union_inter_distrib_right]
    exact (hL.countable_inter M hM).union (countable_denseCountableUnit.mono inter_subset_left)
  have hPDense : Dense P := dense_denseCountableUnit.mono subset_union_right
  have hle : #P ≤ #OmegaOne := by
    rw [OrdinalCardinalities.omegaOne, ← hCH, ← cardinal_unitInterval]
    exact Cardinal.mk_set_le P
  have hge : #OmegaOne ≤ #P := by
    rw [OrdinalCardinalities.omegaOne, Cardinal.aleph_one_le_iff]
    exact lt_of_not_ge fun hle' ↦ hPLuz.not_countable_type (Cardinal.mk_le_aleph0_iff.1 hle')
  obtain ⟨e⟩ := Cardinal.eq.1 (le_antisymm hge hle)
  have hr : range (fun α ↦ (e α).val) = P := by
    ext c
    constructor
    · rintro ⟨α, rfl⟩; exact (e α).property
    · intro hc; exact ⟨e.symm ⟨c, hc⟩, by simp⟩
  exact ⟨fun α ↦ (e α).val, Subtype.val_injective.comp e.injective, hr.symm ▸ hPLuz,
    hr.symm ▸ hPDense⟩

/-- Under `CH`, a fixed injective map `OmegaOne → unitInterval` with dense Luzin range. -/
def luzinMap (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OmegaOne → unitInterval :=
  (exists_dense_luzin_injection hCH).choose

private theorem luzinMap_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (luzinMap hCH) :=
  (exists_dense_luzin_injection hCH).choose_spec.1

private theorem isLuzinSet_range_luzinMap (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    IsLuzinSet (range (luzinMap hCH)) :=
  (exists_dense_luzin_injection hCH).choose_spec.2.1

/-- Preimages of meagre subsets of `unitInterval` under `luzinMap hCH` are countable. -/
theorem countable_preimage_of_isMeagre (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {M : Set unitInterval} (hM : IsMeagre M) : (luzinMap hCH ⁻¹' M).Countable := by
  have hc := (isLuzinSet_range_luzinMap hCH).countable_inter M hM
  refine countable_of_injective_of_countable_image (luzinMap_injective hCH).injOn (hc.mono ?_)
  rintro _ ⟨α, hα, rfl⟩
  exact ⟨⟨α, rfl⟩, hα⟩

/-! ### Subsection 3.2: Two-sided Kunen-line recursion on `OmegaOne` over `unitInterval` -/

/-- Every countable subset of `OmegaOne` is strictly bounded above. -/
theorem exists_bound_of_countable {A : Set OmegaOne} (hA : A.Countable) :
    ∃ β : OmegaOne, A ⊆ Iio β := by
  obtain ⟨b, hb⟩ := OmegaOne.bddAbove_of_countable hA
  obtain ⟨β, hβ⟩ := exists_gt b
  exact ⟨β, fun x hx ↦ mem_Iio.2 (lt_of_le_of_lt (hb hx) hβ)⟩

/-- Under `CH`, a bijection enumerating all sequences `ℕ → OmegaOne`. -/
private def seqEquiv (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OmegaOne ≃ (ℕ → OmegaOne) :=
  Classical.choice (Cardinal.eq.1 (by
    rw [OrdinalCardinalities.omegaOne, Cardinal.mk_arrow, Cardinal.mk_nat,
      OrdinalCardinalities.omegaOne, Cardinal.lift_id, Cardinal.lift_aleph0, ← hCH,
      Cardinal.continuum_power_aleph0]))

/-- The `γ`-th enumerated countable subset of `OmegaOne`. -/
def guess (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (γ : OmegaOne) : Set OmegaOne :=
  range (seqEquiv hCH γ)

/-- Every countable nonempty subset of `OmegaOne` appears as `guess hCH γ` for some `γ`. -/
theorem exists_guess (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A : Set OmegaOne} (hA : A.Countable) (hAn : A.Nonempty) :
    ∃ γ : OmegaOne, guess hCH γ = A := by
  obtain ⟨g, hg⟩ := hA.exists_eq_range hAn
  exact ⟨(seqEquiv hCH).symm g, by simp [guess, hg]⟩

/-- A fixed surjection `ℕ → Iic α` for every `α : OmegaOne`. -/
private def enumLe (α : OmegaOne) : ℕ → Iic α := by
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : Nonempty (Iic α) := ⟨⟨α, mem_Iic.2 le_rfl⟩⟩
  exact Classical.choose (exists_surjective_nat (Iic α))

private theorem enumLe_surjective (α : OmegaOne) : Surjective (enumLe α) := by
  have : Countable (Iic α) := (OmegaOne.countable_Iic α).to_subtype
  have : Nonempty (Iic α) := ⟨⟨α, mem_Iic.2 le_rfl⟩⟩
  exact Classical.choose_spec (exists_surjective_nat (Iic α))

/-- Restrict a neighbourhood family `N` to `Iio α`, assigning `{β}` elsewhere. -/
private def restrictBelow (α : OmegaOne) (N : OmegaOne → ℕ → Set OmegaOne)
    (β : OmegaOne) (k : ℕ) : Set OmegaOne :=
  if β < α then N β k else {β}

private theorem restrictBelow_of_lt {α : OmegaOne} {N : OmegaOne → ℕ → Set OmegaOne}
    {β : OmegaOne} (hβ : β < α) (k : ℕ) : restrictBelow α N β k = N β k := by
  simp only [restrictBelow, hβ, ↓reduceIte]

private theorem restrictBelow_congr {α : OmegaOne} {N₁ N₂ : OmegaOne → ℕ → Set OmegaOne}
    (heq : ∀ β < α, ∀ k, N₁ β k = N₂ β k) :
    restrictBelow α N₁ = restrictBelow α N₂ := by
  funext β k
  unfold restrictBelow
  split_ifs with hβ
  · exact heq β hβ k
  · rfl

/-- Validity of a neighbourhood family `N` on `Iio α`. -/
private structure ValidBelow (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) : Prop where
  mem : ∀ β < α, ∀ k, β ∈ N β k
  anti : ∀ β < α, ∀ {k₁ k₂}, k₁ ≤ k₂ → N β k₂ ⊆ N β k₁
  sub_Iic : ∀ β < α, ∀ k, N β k ⊆ Iic β
  proj_ball : ∀ β < α, ∀ k, ∀ γ ∈ N β k, luzinMap hCH γ ∈ ballR (luzinMap hCH β) k
  open_like : ∀ β < α, ∀ k, ∀ γ ∈ N β k, ∃ m, N γ m ⊆ N β k
  closed_like : ∀ β < α, ∀ k, ∀ γ < α, γ ∉ N β k → ∃ m, Disjoint (N γ m) (N β k)
  closed_image : ∀ β < α, ∀ k, IsClosed (luzinMap hCH '' N β k)

/-- Validity of a neighbourhood family `N` on `Iic α`. -/
private structure ValidLe (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) : Prop where
  mem : ∀ β ≤ α, ∀ k, β ∈ N β k
  anti : ∀ β ≤ α, ∀ {k₁ k₂}, k₁ ≤ k₂ → N β k₂ ⊆ N β k₁
  sub_Iic : ∀ β ≤ α, ∀ k, N β k ⊆ Iic β
  proj_ball : ∀ β ≤ α, ∀ k, ∀ γ ∈ N β k, luzinMap hCH γ ∈ ballR (luzinMap hCH β) k
  open_like : ∀ β ≤ α, ∀ k, ∀ γ ∈ N β k, ∃ m, N γ m ⊆ N β k
  closed_like : ∀ β ≤ α, ∀ k, ∀ γ ≤ α, γ ∉ N β k → ∃ m, Disjoint (N γ m) (N β k)
  closed_image : ∀ β ≤ α, ∀ k, IsClosed (luzinMap hCH '' N β k)

private theorem validBelow_of_forall_validLe {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {N : OmegaOne → ℕ → Set OmegaOne} {α : OmegaOne}
    (h : ∀ β < α, ValidLe hCH N β) : ValidBelow hCH N α where
  mem β hβ k := (h β hβ).mem β le_rfl k
  anti β hβ _ _ hle := (h β hβ).anti β le_rfl hle
  sub_Iic β hβ k := (h β hβ).sub_Iic β le_rfl k
  proj_ball β hβ k γ hγ := (h β hβ).proj_ball β le_rfl k γ hγ
  open_like β hβ k γ hγ := (h β hβ).open_like β le_rfl k γ hγ
  closed_like β hβ k γ hγ hnot :=
    (h (max β γ) (max_lt hβ hγ)).closed_like β (le_max_left _ _) k γ (le_max_right _ _) hnot
  closed_image β hβ k := (h β hβ).closed_image β le_rfl k

private theorem validBelow_restrictBelow_iff {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    {N : OmegaOne → ℕ → Set OmegaOne} {α : OmegaOne} :
    ValidBelow hCH (restrictBelow α N) α ↔ ValidBelow hCH N α := by
  constructor <;> intro hv
  · refine ⟨fun β hβ k ↦ by have h := hv.mem β hβ k; rwa [restrictBelow_of_lt hβ k] at h,
      fun β hβ _ _ hle ↦ by
        have h := hv.anti β hβ hle
        rwa [restrictBelow_of_lt hβ, restrictBelow_of_lt hβ] at h,
      fun β hβ k ↦ by have h := hv.sub_Iic β hβ k; rwa [restrictBelow_of_lt hβ k] at h,
      fun β hβ k γ hγ ↦ hv.proj_ball β hβ k γ (by rwa [restrictBelow_of_lt hβ k]),
      fun β hβ k γ hγ ↦ ?_,
      fun β hβ k γ hγ hnot ↦ ?_,
      fun β hβ k ↦ by have h := hv.closed_image β hβ k; rwa [restrictBelow_of_lt hβ k] at h⟩
    · have hγR : γ ∈ restrictBelow α N β k := by rwa [restrictBelow_of_lt hβ k]
      have hγlt : γ < α := lt_of_le_of_lt (mem_Iic.1 (hv.sub_Iic β hβ k hγR)) hβ
      obtain ⟨m, hm⟩ := hv.open_like β hβ k γ hγR
      exact ⟨m, by rwa [restrictBelow_of_lt hγlt m, restrictBelow_of_lt hβ k] at hm⟩
    · have hnotR : γ ∉ restrictBelow α N β k := by rwa [restrictBelow_of_lt hβ k]
      obtain ⟨m, hm⟩ := hv.closed_like β hβ k γ hγ hnotR
      exact ⟨m, by rwa [restrictBelow_of_lt hγ m, restrictBelow_of_lt hβ k] at hm⟩
  · refine ⟨fun β hβ k ↦ by rw [restrictBelow_of_lt hβ k]; exact hv.mem β hβ k,
      fun β hβ _ _ hle ↦ by
        rw [restrictBelow_of_lt hβ, restrictBelow_of_lt hβ]; exact hv.anti β hβ hle,
      fun β hβ k ↦ by rw [restrictBelow_of_lt hβ k]; exact hv.sub_Iic β hβ k,
      fun β hβ k γ hγ ↦ hv.proj_ball β hβ k γ (by rwa [restrictBelow_of_lt hβ k] at hγ),
      fun β hβ k γ hγ ↦ ?_,
      fun β hβ k γ hγ hnot ↦ ?_,
      fun β hβ k ↦ by rw [restrictBelow_of_lt hβ k]; exact hv.closed_image β hβ k⟩
    · rw [restrictBelow_of_lt hβ k] at hγ
      have hγlt : γ < α := lt_of_le_of_lt (mem_Iic.1 (hv.sub_Iic β hβ k hγ)) hβ
      obtain ⟨m, hm⟩ := hv.open_like β hβ k γ hγ
      exact ⟨m, by rw [restrictBelow_of_lt hγlt m, restrictBelow_of_lt hβ k]; exact hm⟩
    · rw [restrictBelow_of_lt hβ k] at hnot
      obtain ⟨m, hm⟩ := hv.closed_like β hβ k γ hγ hnot
      exact ⟨m, by rw [restrictBelow_of_lt hγ m, restrictBelow_of_lt hβ k]; exact hm⟩

/-- The two-point picking condition at stage `α`, task `γ`, and radius `r₀ > 0`. -/
private def CanPick (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α γ : OmegaOne) (r₀ : ℝ) : Prop :=
  ∃ p ∈ guess hCH γ ∩ Iio α, ∃ q ∈ guess hCH γ ∩ Iio α,
    p ≠ q ∧
    luzinMap hCH p ∈ Metric.ball (luzinMap hCH α) r₀ ∧
    luzinMap hCH q ∈ Metric.ball (luzinMap hCH α) r₀

private theorem canPick_of_mem_closure (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α γ : OmegaOne} (hcl : luzinMap hCH α ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio α)))
    {r₀ : ℝ} (hr₀ : 0 < r₀) : CanPick hCH α γ r₀ := by
  let π := luzinMap hCH
  obtain ⟨_, hpBall, p, hpR, rfl⟩ := mem_closure_iff.1 hcl (Metric.ball (π α) r₀)
    Metric.isOpen_ball (Metric.mem_ball_self hr₀)
  have hp_ne : p ≠ α := ne_of_lt (mem_Iio.1 hpR.2)
  have hπp_ne : π p ≠ π α := fun h ↦ hp_ne (luzinMap_injective hCH h)
  have hd_pos : 0 < dist (π p) (π α) := dist_pos.2 hπp_ne
  let r' : ℝ := min r₀ (dist (π p) (π α))
  have hr'_pos : 0 < r' := lt_min hr₀ hd_pos
  obtain ⟨_, hqBall, q, hqR, rfl⟩ := mem_closure_iff.1 hcl (Metric.ball (π α) r')
    Metric.isOpen_ball (Metric.mem_ball_self hr'_pos)
  have hpq : p ≠ q := by
    intro h
    subst h
    have hlt : dist (π p) (π α) < dist (π p) (π α) :=
      lt_of_lt_of_le (Metric.mem_ball.1 hqBall) (min_le_right _ _)
    exact lt_irrefl _ hlt
  exact ⟨p, hpR, q, hqR, hpq, hpBall, Metric.ball_subset_ball (min_le_left _ _) hqBall⟩

/-- One step of the `ℕ`-recursion at stage `α`, returning `(nextRadius, chosenPiece)`. -/
private def stageStep (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) (r₀ : ℝ) : ℝ × Option (OmegaOne × ℕ × OmegaOne) := by
  classical
  let π := luzinMap hCH
  let γ : OmegaOne := (enumLe α (Nat.unpair n).1).val
  exact if h : CanPick hCH α γ r₀ ∧ 0 < r₀ then
    let p : OmegaOne := Classical.choose h.1
    have hpSpec := Classical.choose_spec h.1
    let q : OmegaOne := Classical.choose hpSpec.2
    have hqSpec := Classical.choose_spec hpSpec.2
    let r₁ : ℝ :=
      min (min (r₀ / 2) (rad (n + 1)))
        (min (min (dist (π p) (π α) / 3) (dist (π q) (π α) / 3))
          (min (dist (π p) (π q) / 3) ((r₀ - dist (π p) (π α)) / 2)))
    have hr₁_pos : 0 < r₁ := by
      have hp_ne : p ≠ α := ne_of_lt (mem_Iio.1 hpSpec.1.2)
      have hq_ne : q ≠ α := ne_of_lt (mem_Iio.1 hqSpec.1.2)
      have h1 : 0 < dist (π p) (π α) := dist_pos.2 fun he ↦ hp_ne (luzinMap_injective hCH he)
      have h2 : 0 < dist (π q) (π α) := dist_pos.2 fun he ↦ hq_ne (luzinMap_injective hCH he)
      have h3 : 0 < dist (π p) (π q) := dist_pos.2 fun he ↦ hqSpec.2.1 (luzinMap_injective hCH he)
      have h4 : 0 < r₀ - dist (π p) (π α) := sub_pos.2 (Metric.mem_ball.1 hqSpec.2.2.1)
      exact lt_min (lt_min (by linarith [h.2]) (rad_pos (n + 1)))
        (lt_min (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith)))
    let m₁ : ℕ := Classical.choose (exists_rad_lt hr₁_pos)
    (r₁, Option.some (p, m₁, q))
  else
    (min (r₀ / 2) (rad (n + 1)), Option.none)

/-- The `ℕ`-recursion at stage `α`, returning `(rad n, choice (n - 1))`. -/
private def stageRec (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ℕ → ℝ × Option (OmegaOne × ℕ × OmegaOne)
  | 0 => (rad 0, none)
  | n + 1 => stageStep hCH α n (stageRec hCH α n).1

/-- The shrinking real radius at step `n` of stage `α`. -/
private def stageRad (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (n : ℕ) :
    ℝ :=
  (stageRec hCH α n).1

/-- The chosen `(p, m₁, q)` at step `n` of stage `α`, if any. -/
private def stageChoice (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (n : ℕ) :
    Option (OmegaOne × ℕ × OmegaOne) :=
  (stageRec hCH α (n + 1)).2

/-- The `n`-th piece set at stage `α` built from an earlier neighbourhood family `N_lt`. -/
private def stagePiece (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N_lt : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) (n : ℕ) : Set OmegaOne :=
  match stageChoice hCH α n with
  | Option.none => ∅
  | Option.some (p, m₁, _) => N_lt p m₁

private theorem stageRad_pos_and_le (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) :
    0 < stageRad hCH α n ∧ stageRad hCH α n ≤ rad n := by
  induction n with
  | zero => exact ⟨rad_pos 0, le_rfl⟩
  | succ n ih =>
    change 0 < (stageStep hCH α n (stageRad hCH α n)).1 ∧
      (stageStep hCH α n (stageRad hCH α n)).1 ≤ rad (n + 1)
    unfold stageStep
    dsimp only
    split_ifs with h
    · set p := Classical.choose h.1
      have hpSpec := Classical.choose_spec h.1
      set q := Classical.choose hpSpec.2
      have hqSpec := Classical.choose_spec hpSpec.2
      have hp_ne : p ≠ α := ne_of_lt (mem_Iio.1 hpSpec.1.2)
      have hq_ne : q ≠ α := ne_of_lt (mem_Iio.1 hqSpec.1.2)
      have h1 : 0 < dist (luzinMap hCH p) (luzinMap hCH α) :=
        dist_pos.2 fun he ↦ hp_ne (luzinMap_injective hCH he)
      have h2 : 0 < dist (luzinMap hCH q) (luzinMap hCH α) :=
        dist_pos.2 fun he ↦ hq_ne (luzinMap_injective hCH he)
      have h3 : 0 < dist (luzinMap hCH p) (luzinMap hCH q) :=
        dist_pos.2 fun he ↦ hqSpec.2.1 (luzinMap_injective hCH he)
      have h4 : 0 < stageRad hCH α n - dist (luzinMap hCH p) (luzinMap hCH α) :=
        sub_pos.2 (Metric.mem_ball.1 hqSpec.2.2.1)
      refine ⟨lt_min (lt_min (by linarith [ih.1]) (rad_pos (n + 1)))
        (lt_min (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith))),
        (min_le_left _ _).trans (min_le_right _ _)⟩
    · exact ⟨lt_min (by linarith [ih.1]) (rad_pos (n + 1)), min_le_right _ _⟩

private theorem stageRad_pos (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) : 0 < stageRad hCH α n :=
  (stageRad_pos_and_le hCH α n).1

private theorem stageRad_le_rad (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) : stageRad hCH α n ≤ rad n :=
  (stageRad_pos_and_le hCH α n).2

private theorem stageRad_strictAnti (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) : StrictAnti (stageRad hCH α) := by
  refine strictAnti_nat_of_succ_lt fun n ↦ ?_
  change (stageStep hCH α n (stageRad hCH α n)).1 < stageRad hCH α n
  have hrpos := stageRad_pos hCH α n
  unfold stageStep
  dsimp only
  split_ifs
  · exact lt_of_le_of_lt ((min_le_left _ _).trans (min_le_left _ _)) (by linarith)
  · exact lt_of_le_of_lt (min_le_left _ _) (by linarith)

private theorem stageChoice_spec (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) :
    let π := luzinMap hCH
    let γ : OmegaOne := (enumLe α (Nat.unpair n).1).val
    let r₀ := stageRad hCH α n
    let r₁ := stageRad hCH α (n + 1)
    (∀ p m₁ q, stageChoice hCH α n = Option.some (p, m₁, q) →
      rad m₁ < r₁ ∧
      p ∈ guess hCH γ ∩ Iio α ∧
      q ∈ guess hCH γ ∩ Iio α ∧
      p ≠ q ∧
      π p ∈ Metric.ball (π α) r₀ ∧
      π q ∈ Metric.ball (π α) r₀ ∧
      r₁ ≤ dist (π p) (π α) / 3 ∧
      r₁ ≤ dist (π q) (π α) / 3 ∧
      r₁ ≤ dist (π p) (π q) / 3 ∧
      r₁ ≤ (r₀ - dist (π p) (π α)) / 2) ∧
    (CanPick hCH α γ r₀ → ∃ p m₁ q, stageChoice hCH α n = Option.some (p, m₁, q)) := by
  classical
  have hr₀pos : 0 < stageRad hCH α n := stageRad_pos hCH α n
  dsimp only [stageChoice, stageRad, stageRec, stageStep]
  set π := luzinMap hCH
  set γ : OmegaOne := (enumLe α (Nat.unpair n).1).val
  set r₀ := (stageRec hCH α n).1
  split_ifs with h
  · set p := Classical.choose h.1
    have hpSpec := Classical.choose_spec h.1
    set q := Classical.choose hpSpec.2
    have hqSpec := Classical.choose_spec hpSpec.2
    set r₁ : ℝ :=
      min (min (r₀ / 2) (rad (n + 1)))
        (min (min (dist (π p) (π α) / 3) (dist (π q) (π α) / 3))
          (min (dist (π p) (π q) / 3) ((r₀ - dist (π p) (π α)) / 2)))
    have hr₁_pos : 0 < r₁ := by
      have hp_ne : p ≠ α := ne_of_lt (mem_Iio.1 hpSpec.1.2)
      have hq_ne : q ≠ α := ne_of_lt (mem_Iio.1 hqSpec.1.2)
      have h1 : 0 < dist (π p) (π α) := dist_pos.2 fun he ↦ hp_ne (luzinMap_injective hCH he)
      have h2 : 0 < dist (π q) (π α) := dist_pos.2 fun he ↦ hq_ne (luzinMap_injective hCH he)
      have h3 : 0 < dist (π p) (π q) := dist_pos.2 fun he ↦ hqSpec.2.1 (luzinMap_injective hCH he)
      have h4 : 0 < r₀ - dist (π p) (π α) := sub_pos.2 (Metric.mem_ball.1 hqSpec.2.2.1)
      exact lt_min (lt_min (by linarith [h.2]) (rad_pos (n + 1)))
        (lt_min (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith)))
    set m₁ : ℕ := Classical.choose (exists_rad_lt hr₁_pos)
    have hm₁ : rad m₁ < r₁ := Classical.choose_spec (exists_rad_lt hr₁_pos)
    constructor
    · intro p' m₁' q' hEq
      have htuple : (p, m₁, q) = (p', m₁', q') := Option.some.inj hEq
      have hp' : p = p' := congrArg Prod.fst htuple
      have hm' : m₁ = m₁' := congrArg (fun t ↦ t.2.1) htuple
      have hq' : q = q' := congrArg (fun t ↦ t.2.2) htuple
      subst hp'; subst hm'; subst hq'
      refine ⟨hm₁, hpSpec.1, hqSpec.1, hqSpec.2.1, hqSpec.2.2.1, hqSpec.2.2.2, ?_, ?_, ?_, ?_⟩
      · exact (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_left _ _))
      · exact (min_le_right _ _).trans ((min_le_left _ _).trans (min_le_right _ _))
      · exact (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_left _ _))
      · exact (min_le_right _ _).trans ((min_le_right _ _).trans (min_le_right _ _))
    · intro _
      exact ⟨p, m₁, q, rfl⟩
  · constructor
    · intro p m₁ q hEq; cases hEq
    · intro hc; exact (h ⟨hc, hr₀pos⟩).elim

private theorem stagePiece_proj_ring (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {N_lt : OmegaOne → ℕ → Set OmegaOne} {α : OmegaOne} (hv : ValidBelow hCH N_lt α) (n : ℕ) :
    luzinMap hCH '' stagePiece hCH N_lt α n ⊆
      Metric.ball (luzinMap hCH α) (stageRad hCH α n) \
      Metric.closedBall (luzinMap hCH α) (stageRad hCH α (n + 1)) := by
  unfold stagePiece
  rcases hc : stageChoice hCH α n with _ | ⟨p, m₁, q⟩
  · simp only [image_empty, empty_subset]
  · have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
    rcases hs with ⟨hm₁, hpR, -, -, hpBall, -, hr₁_p, -, -, hr₁_gap⟩
    have hplt : p < α := mem_Iio.1 hpR.2
    have hr₁pos : 0 < stageRad hCH α (n + 1) := stageRad_pos hCH α (n + 1)
    rintro _ ⟨u, hu, rfl⟩
    have huBall : dist (luzinMap hCH u) (luzinMap hCH p) < rad m₁ :=
      Metric.mem_ball.1 (hv.proj_ball p hplt m₁ u hu)
    have h1 : dist (luzinMap hCH u) (luzinMap hCH α) < stageRad hCH α n := by
      have htri := dist_triangle (luzinMap hCH u) (luzinMap hCH p) (luzinMap hCH α)
      linarith [Metric.mem_ball.1 hpBall]
    have h2 : ¬dist (luzinMap hCH u) (luzinMap hCH α) ≤ stageRad hCH α (n + 1) := by
      have htri := dist_triangle (luzinMap hCH p) (luzinMap hCH u) (luzinMap hCH α)
      rw [dist_comm (luzinMap hCH p) (luzinMap hCH u)] at htri
      linarith
    exact ⟨Metric.mem_ball.2 h1, fun hmem ↦ h2 (Metric.mem_closedBall.1 hmem)⟩

/-- Stage-`α` neighbourhood definition normalized to depend only on `Iio α`. -/
private def stageNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (N_raw : OmegaOne → ℕ → Set OmegaOne) (α : OmegaOne) (k : ℕ) : Set OmegaOne :=
  {α} ∪ ⋃ n ≥ k, stagePiece hCH (restrictBelow α N_raw) α n

/-- Well-founded recursion defining the basic neighbourhoods `nhd hCH α k` on `OmegaOne`. -/
def nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    OmegaOne → ℕ → Set OmegaOne :=
  wellFounded_lt.fix fun α prev ↦
    let N_lt : OmegaOne → ℕ → Set OmegaOne := fun β k ↦
      if h : β < α then prev β h k else {β}
    stageNhd hCH N_lt α

private theorem nhd_eq_stageNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) :
    nhd hCH α k = stageNhd hCH (nhd hCH) α k := by
  have hfix : nhd hCH α k =
      stageNhd hCH (fun β m ↦ if β < α then nhd hCH β m else {β}) α k := by
    conv_lhs => unfold nhd
    rw [WellFounded.fix_eq]
    rfl
  rw [hfix]
  unfold stageNhd
  have hres : restrictBelow α (fun β m ↦ if β < α then nhd hCH β m else {β}) =
      restrictBelow α (nhd hCH) :=
    restrictBelow_congr fun β hβ m ↦ by simp only [hβ, ↓reduceIte]
  rw [hres]

private theorem stagePiece_nhd_eq (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (n : ℕ) :
    stagePiece hCH (restrictBelow α (nhd hCH)) α n =
      match stageChoice hCH α n with
      | Option.none => ∅
      | Option.some (p, m₁, _) => nhd hCH p m₁ := by
  unfold stagePiece
  rcases hc : stageChoice hCH α n with _ | ⟨p, m₁, q⟩
  · rfl
  · have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
    exact restrictBelow_of_lt (mem_Iio.1 hs.2.1.2) m₁

/-- All seven neighbourhood invariants hold at every ordinal `α : OmegaOne`. -/
private theorem validLe_all (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ValidLe hCH (nhd hCH) α := by
  refine wellFounded_lt.induction α fun α ih ↦ ?_
  have hv : ValidBelow hCH (nhd hCH) α := validBelow_of_forall_validLe ih
  have hvR : ValidBelow hCH (restrictBelow α (nhd hCH)) α := validBelow_restrictBelow_iff.2 hv
  have hpiece_sub_Iio : ∀ n : ℕ, stagePiece hCH (restrictBelow α (nhd hCH)) α n ⊆ Iio α := by
    intro n
    rw [stagePiece_nhd_eq]
    rcases hc : stageChoice hCH α n with _ | ⟨p, m₁, q⟩
    · exact empty_subset _
    · have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
      have hplt : p < α := mem_Iio.1 hs.2.1.2
      exact (hv.sub_Iic p hplt m₁).trans (Iic_subset_Iio.2 hplt)
  have hpiece_closed : ∀ n : ℕ,
      IsClosed (luzinMap hCH '' stagePiece hCH (restrictBelow α (nhd hCH)) α n) := by
    intro n
    rw [stagePiece_nhd_eq]
    rcases hc : stageChoice hCH α n with _ | ⟨p, m₁, q⟩
    · simp only [image_empty, finite_empty, Finite.isClosed]
    · have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
      exact hv.closed_image p (mem_Iio.1 hs.2.1.2) m₁
  have hproj_α : ∀ k, ∀ γ ∈ nhd hCH α k,
      luzinMap hCH γ ∈ ballR (luzinMap hCH α) k := by
    intro k γ hγ
    rw [nhd_eq_stageNhd, stageNhd] at hγ
    rcases hγ with rfl | hγ
    · exact self_mem_ballR _ k
    · obtain ⟨n, hnk, hγn⟩ := mem_iUnion₂.1 hγ
      have hring := stagePiece_proj_ring hCH hvR n (mem_image_of_mem _ hγn)
      exact Metric.ball_subset_ball ((stageRad_le_rad hCH α n).trans (rad_anti hnk)) hring.1
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro β hβ k
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.mem β hlt k
    · rw [hβeq, nhd_eq_stageNhd, stageNhd]; exact Or.inl rfl
  · intro β hβ k₁ k₂ hle
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.anti β hlt hle
    · rw [hβeq, nhd_eq_stageNhd, nhd_eq_stageNhd, stageNhd, stageNhd]
      exact union_subset_union_right _
        (iUnion₂_subset fun n hn ↦ subset_iUnion₂_of_subset n (hle.trans hn) Subset.rfl)
  · intro β hβ k
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.sub_Iic β hlt k
    · rw [hβeq, nhd_eq_stageNhd, stageNhd]
      rintro γ (rfl | hγ)
      · exact mem_Iic.2 le_rfl
      · obtain ⟨n, -, hγn⟩ := mem_iUnion₂.1 hγ
        exact mem_Iic.2 (mem_Iio.1 (hpiece_sub_Iio n hγn)).le
  · intro β hβ k γ hγ
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.proj_ball β hlt k γ hγ
    · rw [hβeq] at hγ ⊢
      exact hproj_α k γ hγ
  · intro β hβ k γ hγ
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.open_like β hlt k γ hγ
    · rw [hβeq] at hγ ⊢
      rw [nhd_eq_stageNhd, stageNhd] at hγ
      rcases hγ with rfl | hγ
      · exact ⟨k, Subset.rfl⟩
      · obtain ⟨n, hnk, hγn⟩ := mem_iUnion₂.1 hγ
        rw [stagePiece_nhd_eq] at hγn
        rcases hc : stageChoice hCH α n with _ | ⟨p, m₁, q⟩
        · rw [hc] at hγn; exact hγn.elim
        · rw [hc] at hγn
          have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
          obtain ⟨m, hm⟩ := hv.open_like p (mem_Iio.1 hs.2.1.2) m₁ γ hγn
          refine ⟨m, hm.trans fun u hu ↦ ?_⟩
          rw [nhd_eq_stageNhd, stageNhd]
          refine Or.inr (mem_iUnion₂.2 ⟨n, hnk, ?_⟩)
          rw [stagePiece_nhd_eq, hc]
          exact hu
  · intro β hβ k γ hγ hnot
    rcases lt_or_eq_of_le hβ with hβlt | hβeq <;> rcases lt_or_eq_of_le hγ with hγlt | hγeq
    · exact hv.closed_like β hβlt k γ hγlt hnot
    · rw [hγeq] at hnot ⊢
      have hαNotImg : luzinMap hCH α ∉ luzinMap hCH '' nhd hCH β k := by
        rintro ⟨u, hu, heq⟩
        have huEq : u = α := luzinMap_injective hCH heq
        subst huEq
        exact not_lt_of_ge (mem_Iic.1 (hv.sub_Iic β hβlt k hu)) hβlt
      obtain ⟨m, hm⟩ := exists_ballR_subset_of_isOpen
        (hv.closed_image β hβlt k).isOpen_compl hαNotImg
      refine ⟨m, Set.disjoint_left.2 fun u huα huβ ↦ ?_⟩
      exact hm (hproj_α m u huα) (mem_image_of_mem _ huβ)
    · rw [hβeq] at hnot ⊢
      have hne : luzinMap hCH γ ≠ luzinMap hCH α :=
        fun h ↦ (ne_of_lt hγlt) (luzinMap_injective hCH h)
      have hdpos : 0 < dist (luzinMap hCH γ) (luzinMap hCH α) := dist_pos.2 hne
      obtain ⟨M, hM⟩ := exists_rad_lt (show 0 < dist (luzinMap hCH γ) (luzinMap hCH α) / 2 by
        linarith)
      have hdisjM : Disjoint (ballR (luzinMap hCH γ) M) (ballR (luzinMap hCH α) M) :=
        disjoint_ball_of_two_mul_le (by linarith)
      have hfin : ∀ n : Fin M, ∃ mn : ℕ, n.val ≥ k →
          Disjoint (nhd hCH γ mn)
            (stagePiece hCH (restrictBelow α (nhd hCH)) α n.val) := by
        intro n
        by_cases hnk : n.val ≥ k
        · rw [stagePiece_nhd_eq]
          rcases hc : stageChoice hCH α n.val with _ | ⟨p, m₁, q⟩
          · exact ⟨0, fun _ ↦ disjoint_empty _⟩
          · have hs := (stageChoice_spec hCH α n.val).1 p m₁ q hc
            have hγ_not : γ ∉ nhd hCH p m₁ := fun hmem ↦ by
              apply hnot
              rw [nhd_eq_stageNhd, stageNhd]
              refine Or.inr (mem_iUnion₂.2 ⟨n.val, hnk, ?_⟩)
              rw [stagePiece_nhd_eq, hc]
              exact hmem
            obtain ⟨mn, hmn⟩ := hv.closed_like p (mem_Iio.1 hs.2.1.2) m₁ γ hγlt hγ_not
            exact ⟨mn, fun _ ↦ hmn⟩
        · exact ⟨0, fun h ↦ (hnk h).elim⟩
      choose mn hmn using hfin
      let m : ℕ := max M (Finset.univ.sup mn)
      refine ⟨m, Set.disjoint_left.2 fun u huγ huα ↦ ?_⟩
      rw [nhd_eq_stageNhd, stageNhd] at huα
      have huBallγ : luzinMap hCH u ∈ ballR (luzinMap hCH γ) M :=
        hv.proj_ball γ hγlt M u (hv.anti γ hγlt (le_max_left _ _) huγ)
      rcases huα with rfl | huα
      · exact Set.disjoint_left.1 hdisjM huBallγ (self_mem_ballR _ M)
      · obtain ⟨n, hnk, hun⟩ := mem_iUnion₂.1 huα
        by_cases hnM : n < M
        · have hle : mn ⟨n, hnM⟩ ≤ m :=
            (Finset.le_sup (f := mn) (Finset.mem_univ ⟨n, hnM⟩)).trans (le_max_right _ _)
          exact Set.disjoint_left.1 (hmn ⟨n, hnM⟩ hnk) (hv.anti γ hγlt hle huγ) hun
        · have hMn : M ≤ n := not_lt.1 hnM
          have hring := stagePiece_proj_ring hCH hvR n (mem_image_of_mem _ hun)
          have huBallα : luzinMap hCH u ∈ ballR (luzinMap hCH α) M :=
            Metric.ball_subset_ball ((stageRad_le_rad hCH α n).trans (rad_anti hMn)) hring.1
          exact Set.disjoint_left.1 hdisjM huBallγ huBallα
    · exfalso
      rw [hβeq, hγeq, nhd_eq_stageNhd, stageNhd] at hnot
      exact hnot (Or.inl rfl)
  · intro β hβ k
    rcases lt_or_eq_of_le hβ with hlt | hβeq
    · exact hv.closed_image β hlt k
    · rw [hβeq, ← isOpen_compl_iff, isOpen_iff_forall_mem_open]
      intro c hc
      have hcne : c ≠ luzinMap hCH α := fun h ↦
        hc ⟨α, by rw [nhd_eq_stageNhd, stageNhd]; exact Or.inl rfl, h.symm⟩
      have hdpos : 0 < dist c (luzinMap hCH α) := dist_pos.2 hcne
      obtain ⟨M, hM⟩ := exists_rad_lt (show 0 < dist c (luzinMap hCH α) / 2 by linarith)
      have hdisjM : Disjoint (ballR c M) (ballR (luzinMap hCH α) M) :=
        disjoint_ball_of_two_mul_le (by linarith)
      let F : Set unitInterval :=
        ⋃ n ∈ Finset.Ico k M, luzinMap hCH '' stagePiece hCH (restrictBelow α (nhd hCH)) α n
      have hFcl : IsClosed F :=
        (Finset.finite_toSet _).isClosed_biUnion fun n _ ↦ hpiece_closed n
      have hcNotF : c ∉ F := by
        intro hcF
        obtain ⟨n, hn, u, hun, rfl⟩ := mem_iUnion₂.1 hcF
        apply hc
        refine ⟨u, ?_, rfl⟩
        rw [nhd_eq_stageNhd, stageNhd]
        exact Or.inr (mem_iUnion₂.2 ⟨n, (Finset.mem_Ico.1 hn).1, hun⟩)
      refine ⟨ballR c M \ F, ?_, (isOpen_ballR c M).sdiff hFcl, ⟨self_mem_ballR c M, hcNotF⟩⟩
      rintro d ⟨hdBall, hdNotF⟩ ⟨u, hu, rfl⟩
      rw [nhd_eq_stageNhd, stageNhd] at hu
      rcases hu with rfl | hu
      · exact Set.disjoint_left.1 hdisjM hdBall (self_mem_ballR _ M)
      · obtain ⟨n, hnk, hun⟩ := mem_iUnion₂.1 hu
        by_cases hnM : n < M
        · exact hdNotF (mem_iUnion₂.2 ⟨n, Finset.mem_Ico.2 ⟨hnk, hnM⟩, mem_image_of_mem _ hun⟩)
        · have hring := stagePiece_proj_ring hCH hvR n (mem_image_of_mem _ hun)
          have huBallα : luzinMap hCH u ∈ ballR (luzinMap hCH α) M :=
            Metric.ball_subset_ball ((stageRad_le_rad hCH α n).trans (rad_anti (not_lt.1 hnM)))
              hring.1
          exact Set.disjoint_left.1 hdisjM hdBall huBallα

private theorem validBelow_all (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) :
    ValidBelow hCH (nhd hCH) α :=
  validBelow_of_forall_validLe fun β _ ↦ validLe_all hCH β

private theorem mem_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne) (k : ℕ) :
    α ∈ nhd hCH α k := (validLe_all hCH α).mem α le_rfl k

private theorem anti_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (α : OmegaOne)
    {k₁ k₂ : ℕ} (h : k₁ ≤ k₂) : nhd hCH α k₂ ⊆ nhd hCH α k₁ :=
  (validLe_all hCH α).anti α le_rfl h

private theorem sub_Iic_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) : nhd hCH α k ⊆ Iic α :=
  (validLe_all hCH α).sub_Iic α le_rfl k

private theorem proj_ball_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) {β : OmegaOne} (hβ : β ∈ nhd hCH α k) :
    luzinMap hCH β ∈ ballR (luzinMap hCH α) k :=
  (validLe_all hCH α).proj_ball α le_rfl k β hβ

private theorem open_like_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) {β : OmegaOne} (hβ : β ∈ nhd hCH α k) :
    ∃ m : ℕ, nhd hCH β m ⊆ nhd hCH α k :=
  (validLe_all hCH α).open_like α le_rfl k β hβ

private theorem closed_like_nhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (α : OmegaOne) (k : ℕ) {β : OmegaOne} (hβ : β ∉ nhd hCH α k) :
    ∃ m : ℕ, Disjoint (nhd hCH β m) (nhd hCH α k) :=
  (validLe_all hCH (max α β)).closed_like α (le_max_left _ _) k β (le_max_right _ _) hβ

/-- The two-sided diagonalization lemma over `unitInterval`. -/
theorem two_sided_hit (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {α γ : OmegaOne} (hγα : γ ≤ α)
    (hcl : luzinMap hCH α ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio α))) (k : ℕ) :
    (∃ p ∈ guess hCH γ ∩ Iio α, p ∈ nhd hCH α k) ∧
    (∃ q ∈ guess hCH γ ∩ Iio α,
      luzinMap hCH q ∈ Metric.ball (luzinMap hCH α) (2 / ((k : ℝ) + 1)) ∧ q ∉ nhd hCH α 0) := by
  obtain ⟨j, hj⟩ := enumLe_surjective α ⟨γ, mem_Iic.2 hγα⟩
  let n : ℕ := Nat.pair j k
  have hkn : k ≤ n := Nat.right_le_pair j k
  have hunp : (Nat.unpair n).1 = j := by simp only [Nat.unpair_pair, n]
  have hγeq : (enumLe α (Nat.unpair n).1).val = γ := by rw [hunp, hj]
  have hcan : CanPick hCH α (enumLe α (Nat.unpair n).1).val (stageRad hCH α n) := by
    rw [hγeq]
    exact canPick_of_mem_closure hCH hcl (stageRad_pos hCH α n)
  obtain ⟨p, m₁, q, hc⟩ := (stageChoice_spec hCH α n).2 hcan
  have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
  rw [hγeq] at hs
  rcases hs with ⟨hm₁, hpR, hqR, -, -, hqBall, -, hr₁_q, hr₁_pq, -⟩
  constructor
  · refine ⟨p, hpR, ?_⟩
    rw [nhd_eq_stageNhd, stageNhd]
    refine Or.inr (mem_iUnion₂.2 ⟨n, hkn, ?_⟩)
    rw [stagePiece_nhd_eq, hc]
    exact mem_nhd hCH p m₁
  · refine ⟨q, hqR, Metric.ball_subset_ball ((stageRad_le_rad hCH α n).trans (rad_anti hkn)) hqBall,
      ?_⟩
    rw [nhd_eq_stageNhd, stageNhd]
    rintro (rfl | hqU)
    · exact lt_irrefl _ (mem_Iio.1 hqR.2)
    · obtain ⟨n', -, hqn'⟩ := mem_iUnion₂.1 hqU
      have hvR : ValidBelow hCH (restrictBelow α (nhd hCH)) α :=
        validBelow_restrictBelow_iff.2 (validBelow_all hCH α)
      rcases lt_trichotomy n' n with hlt | rfl | hgt
      · have hring := stagePiece_proj_ring hCH hvR n' (mem_image_of_mem _ hqn')
        have hle : stageRad hCH α n ≤ stageRad hCH α (n' + 1) :=
          (stageRad_strictAnti hCH α).antitone (Nat.succ_le_of_lt hlt)
        exact hring.2 (Metric.mem_closedBall.2 ((Metric.mem_ball.1 hqBall).le.trans hle))
      · rw [stagePiece_nhd_eq, hc] at hqn'
        have hqBallP : dist (luzinMap hCH q) (luzinMap hCH p) < rad m₁ :=
          Metric.mem_ball.1 (proj_ball_nhd hCH p m₁ hqn')
        have hr₁pos : 0 < stageRad hCH α (n + 1) := stageRad_pos hCH α (n + 1)
        rw [dist_comm] at hqBallP
        linarith
      · have hring := stagePiece_proj_ring hCH hvR n' (mem_image_of_mem _ hqn')
        have hle : stageRad hCH α n' ≤ stageRad hCH α (n + 1) :=
          (stageRad_strictAnti hCH α).antitone (Nat.succ_le_of_lt hgt)
        have hqlt : dist (luzinMap hCH q) (luzinMap hCH α) < stageRad hCH α (n + 1) :=
          lt_of_lt_of_le (Metric.mem_ball.1 hring.1) hle
        have hr₁pos : 0 < stageRad hCH α (n + 1) := stageRad_pos hCH α (n + 1)
        linarith

/-! ### Subsection 3.3: The locally compact base space `Base hCH` over `unitInterval` -/

/-- The locally compact, locally countable, perfectly normal, hereditarily separable Kunen-line
refinement on `OmegaOne` over `unitInterval` under `CH`. -/
@[ext]
structure Base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type where
  /-- The underlying countable ordinal index. -/
  idx : OmegaOne

/-- The `k`-th compact clopen basic neighbourhood of `x` in `Base hCH`. -/
def nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : Set (Base hCH) :=
  Base.mk '' nhd hCH x.idx k

/-- Continuous injective projection `Base hCH → unitInterval`. -/
def projBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (x : Base hCH) : unitInterval :=
  luzinMap hCH x.idx

/-- `projBase hCH` is injective. -/
theorem projBase_injective (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Injective (projBase hCH) := fun _ _ h ↦ Base.ext (luzinMap_injective hCH h)

/-- The Kunen-line topology on `Base hCH`. -/
instance instTopologicalSpaceBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Base hCH) where
  IsOpen U := ∀ x ∈ U, ∃ k : ℕ, nhdBase hCH x k ⊆ U
  isOpen_univ := fun _ _ ↦ ⟨0, subset_univ _⟩
  isOpen_inter s t hs ht := fun x ⟨hxs, hxt⟩ ↦ by
    obtain ⟨k₁, hk₁⟩ := hs x hxs
    obtain ⟨k₂, hk₂⟩ := ht x hxt
    refine ⟨max k₁ k₂, fun y hy ↦ ?_⟩
    obtain ⟨β, hβ, rfl⟩ := hy
    exact ⟨hk₁ ⟨β, anti_nhd hCH x.idx (le_max_left _ _) hβ, rfl⟩,
      hk₂ ⟨β, anti_nhd hCH x.idx (le_max_right _ _) hβ, rfl⟩⟩
  isOpen_sUnion S hS := fun x ⟨s, hsS, hxs⟩ ↦ by
    obtain ⟨k, hk⟩ := hS s hsS x hxs
    exact ⟨k, hk.trans (subset_sUnion_of_mem hsS)⟩

/-- Every point belongs to its basic neighbourhoods. -/
theorem mem_nhdBase_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : x ∈ nhdBase hCH x k :=
  ⟨x.idx, mem_nhd hCH x.idx k, rfl⟩

/-- Basic neighbourhoods in `Base hCH` are open. -/
theorem isOpen_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsOpen (nhdBase hCH x k) := by
  rintro ⟨β⟩ ⟨α, hα, heq⟩
  cases heq
  obtain ⟨m, hm⟩ := open_like_nhd hCH x.idx k hα
  exact ⟨m, image_mono hm⟩

/-- Basic neighbourhoods in `Base hCH` are closed. -/
theorem isClosed_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsClosed (nhdBase hCH x k) := by
  rw [← isOpen_compl_iff]
  intro y hy
  have hyNot : y.idx ∉ nhd hCH x.idx k := fun hm ↦ hy ⟨y.idx, hm, rfl⟩
  obtain ⟨m, hm⟩ := closed_like_nhd hCH x.idx k hyNot
  refine ⟨m, fun z hz hmem ↦ ?_⟩
  obtain ⟨γ, hγ, rfl⟩ := hz
  obtain ⟨γ', hγ', heq⟩ := hmem
  cases heq
  exact Set.disjoint_left.1 hm hγ hγ'

/-- Basic neighbourhoods in `Base hCH` are clopen. -/
theorem isClopen_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsClopen (nhdBase hCH x k) :=
  ⟨isClosed_nhdBase hCH x k, isOpen_nhdBase hCH x k⟩

/-- Neighbourhood basis at `x` in `Base hCH`. -/
theorem nhds_hasBasis_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) : (𝓝 x).HasBasis (fun _ : ℕ ↦ True) (nhdBase hCH x) := by
  refine ⟨fun s ↦ ⟨fun hs ↦ ?_, ?_⟩⟩
  · obtain ⟨U, hUs, hUo, hxU⟩ := mem_nhds_iff.1 hs
    obtain ⟨k, hk⟩ := hUo x hxU
    exact ⟨k, trivial, hk.trans hUs⟩
  · rintro ⟨k, -, hks⟩
    exact Filter.mem_of_superset ((isOpen_nhdBase hCH x k).mem_nhds (mem_nhdBase_self hCH x k)) hks

/-- `projBase hCH` is continuous. -/
theorem continuous_projBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Continuous (projBase hCH) := by
  rw [continuous_def]
  intro U hUo x hx
  obtain ⟨k, hk⟩ := exists_ballR_subset_of_isOpen hUo hx
  refine ⟨k, fun y hy ↦ ?_⟩
  obtain ⟨β, hβ, rfl⟩ := hy
  exact hk (proj_ball_nhd hCH x.idx k hβ)

/-- Basic neighbourhoods in `Base hCH` are compact. -/
theorem isCompact_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (x : Base hCH) (k : ℕ) : IsCompact (nhdBase hCH x k) := by
  suffices h : ∀ α : OmegaOne, ∀ k : ℕ, IsCompact (nhdBase hCH ⟨α⟩ k) from h x.idx k
  intro α
  refine wellFounded_lt.induction (C := fun α ↦ ∀ k : ℕ, IsCompact (nhdBase hCH ⟨α⟩ k)) α
    fun α ih k ↦ ?_
  refine isCompact_iff_finite_subcover.2 fun U hUo hcov ↦ ?_
  have hαU : (⟨α⟩ : Base hCH) ∈ ⋃ i, U i := hcov (mem_nhdBase_self hCH ⟨α⟩ k)
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 hαU
  obtain ⟨m, hm⟩ := hUo i₀ ⟨α⟩ hi₀
  let piece (n : ℕ) : Set (Base hCH) :=
    Base.mk '' stagePiece hCH (restrictBelow α (nhd hCH)) α n
  have hcomp_piece : ∀ n : ℕ, IsCompact (piece n) := fun n ↦ by
    dsimp only [piece]
    rw [stagePiece_nhd_eq]
    rcases hc : stageChoice hCH α n with _ | ⟨p, m₁, q⟩
    · simp only [image_empty, finite_empty, Finite.isCompact]
    · have hs := (stageChoice_spec hCH α n).1 p m₁ q hc
      exact ih p (mem_Iio.1 hs.2.1.2) m₁
  have hfin_union : IsCompact (⋃ n ∈ Finset.Ico k (max k m), piece n) :=
    (Finset.finite_toSet _).isCompact_biUnion fun n _ ↦ hcomp_piece n
  have hsub_cov : (⋃ n ∈ Finset.Ico k (max k m), piece n) ⊆ ⋃ i, U i := by
    intro y hy
    obtain ⟨n, hn, β, hβn, rfl⟩ := mem_iUnion₂.1 hy
    refine hcov ⟨β, ?_, rfl⟩
    rw [nhd_eq_stageNhd, stageNhd]
    exact Or.inr (mem_iUnion₂.2 ⟨n, (Finset.mem_Ico.1 hn).1, hβn⟩)
  obtain ⟨t, ht⟩ := isCompact_iff_finite_subcover.1 hfin_union U hUo hsub_cov
  classical
  refine ⟨insert i₀ t, fun y hy ↦ ?_⟩
  obtain ⟨β, hβ, rfl⟩ := hy
  rw [nhd_eq_stageNhd, stageNhd] at hβ
  rcases hβ with rfl | hβ
  · exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hi₀⟩
  · obtain ⟨n, hnk, hβn⟩ := mem_iUnion₂.1 hβ
    by_cases hnm : n < max k m
    · obtain ⟨i, hit, hiβ⟩ := mem_iUnion₂.1
        (ht (mem_iUnion₂.2 ⟨n, Finset.mem_Ico.2 ⟨hnk, hnm⟩, ⟨β, hβn, rfl⟩⟩))
      exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_of_mem hit, hiβ⟩
    · have hmn : m ≤ n := (le_max_right k m).trans (not_lt.1 hnm)
      have hmem : (⟨β⟩ : Base hCH) ∈ nhdBase hCH ⟨α⟩ m := by
        refine ⟨β, ?_, rfl⟩
        rw [nhd_eq_stageNhd, stageNhd]
        exact Or.inr (mem_iUnion₂.2 ⟨n, hmn, hβn⟩)
      exact mem_iUnion₂.2 ⟨i₀, Finset.mem_insert_self i₀ t, hm hmem⟩

/-- `Base hCH` is Hausdorff. -/
instance instT2SpaceBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    T2Space (Base hCH) := by
  refine ⟨fun x y hne ↦ ?_⟩
  have hnot : y.idx ∉ nhd hCH x.idx 0 ∨ x.idx ∉ nhd hCH y.idx 0 := by
    by_contra h
    push Not at h
    exact hne (Base.ext (le_antisymm (mem_Iic.1 (sub_Iic_nhd hCH y.idx 0 h.2))
      (mem_Iic.1 (sub_Iic_nhd hCH x.idx 0 h.1))))
  rcases hnot with hy | hx
  · obtain ⟨m, hm⟩ := closed_like_nhd hCH x.idx 0 hy
    refine ⟨nhdBase hCH x 0, nhdBase hCH y m, isOpen_nhdBase hCH x 0, isOpen_nhdBase hCH y m,
      mem_nhdBase_self hCH x 0, mem_nhdBase_self hCH y m, Set.disjoint_left.2 ?_⟩
    rintro _ ⟨α, hα, rfl⟩ ⟨β, hβ, heq⟩
    cases heq
    exact Set.disjoint_left.1 hm hβ hα
  · obtain ⟨m, hm⟩ := closed_like_nhd hCH y.idx 0 hx
    refine ⟨nhdBase hCH x m, nhdBase hCH y 0, isOpen_nhdBase hCH x m, isOpen_nhdBase hCH y 0,
      mem_nhdBase_self hCH x m, mem_nhdBase_self hCH y 0, Set.disjoint_left.2 ?_⟩
    rintro _ ⟨α, hα, rfl⟩ ⟨β, hβ, heq⟩
    cases heq
    exact Set.disjoint_left.1 hm hα hβ

/-- `Base hCH` is weakly locally compact. -/
instance instWeaklyLocallyCompactSpaceBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    WeaklyLocallyCompactSpace (Base hCH) where
  exists_compact_mem_nhds x :=
    ⟨nhdBase hCH x 0, isCompact_nhdBase hCH x 0,
      (isOpen_nhdBase hCH x 0).mem_nhds (mem_nhdBase_self hCH x 0)⟩

/-- `Base hCH` is first countable. -/
instance instFirstCountableTopologyBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FirstCountableTopology (Base hCH) where
  nhds_generated_countable x := (nhds_hasBasis_nhdBase hCH x).isCountablyGenerated

/-- `Base hCH` is hereditarily separable. -/
theorem hereditarilySeparableSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    HereditarilySeparableSpace (Base hCH) := by
  refine ⟨fun S ↦ ?_⟩
  let f := projBase hCH
  have hinj := projBase_injective hCH
  obtain ⟨T, hTc, hTS, hST⟩ := exists_countable_dense_subset (f '' S)
  let A : Set (Base hCH) := f ⁻¹' T
  have hAc : A.Countable := hTc.preimage hinj
  have hAS : A ⊆ S := fun x hx ↦ hinj.mem_set_image.1 (hTS hx)
  have himg : f '' A = T := by
    ext c
    constructor
    · rintro ⟨x, hx, rfl⟩; exact hx
    · intro hc
      obtain ⟨x, hxS, rfl⟩ := hTS hc
      exact ⟨x, hc, rfl⟩
  rcases A.eq_empty_or_nonempty with hA | hA
  · have hSemp : S = ∅ := by
      rw [eq_empty_iff_forall_notMem]
      intro x hxS
      have hcl : f x ∈ closure (f '' A) := by rw [himg]; exact hST (mem_image_of_mem f hxS)
      rw [hA, image_empty, closure_empty] at hcl
      exact hcl
    have : IsEmpty S := by rw [hSemp]; infer_instance
    infer_instance
  let A₀ : Set OmegaOne := Base.idx '' A
  have hA₀c : A₀.Countable := hAc.image Base.idx
  have hA₀n : A₀.Nonempty := hA.image Base.idx
  obtain ⟨γ, hγ⟩ := exists_guess hCH hA₀c hA₀n
  obtain ⟨β, hβ⟩ := exists_bound_of_countable hA₀c
  let δ : OmegaOne := max γ β
  let D : Set (Base hCH) := A ∪ (S ∩ (Base.mk '' Iio δ))
  have hDc : D.Countable :=
    hAc.union (((OmegaOne.countable_Iio δ).image Base.mk).mono inter_subset_right)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨x, hxS⟩, hxU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  by_cases hlt : x.idx < δ
  · exact ⟨⟨x, hxS⟩, hxU, Or.inr ⟨hxS, ⟨x.idx, mem_Iio.2 hlt, rfl⟩⟩⟩
  · have hδx : δ ≤ x.idx := not_lt.1 hlt
    have hγx : γ ≤ x.idx := (le_max_left γ β).trans hδx
    have hβx : β ≤ x.idx := (le_max_right γ β).trans hδx
    have hEq : guess hCH γ ∩ Iio x.idx = A₀ := by
      rw [hγ, inter_eq_left]
      exact hβ.trans (Iio_subset_Iio hβx)
    have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio x.idx) = f '' A := by
      rw [hEq]; ext c; simp only [mem_image, exists_exists_and_eq_and, projBase, A₀, f]
    have hcl : luzinMap hCH x.idx ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio x.idx)) := by
      rw [hImgEq, himg]
      exact hST (mem_image_of_mem f hxS)
    obtain ⟨k, hk⟩ := hVo x hxU
    obtain ⟨p, hpR, hpN⟩ := (two_sided_hit hCH hγx hcl k).1
    have hpA₀ : p ∈ A₀ := hEq ▸ hpR
    obtain ⟨y, hyA, rfl⟩ := hpA₀
    exact ⟨⟨y, hAS hyA⟩, hk ⟨y.idx, hpN, rfl⟩, Or.inl hyA⟩

/-- `Base hCH` is not Lindelöf. -/
theorem not_lindelofSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬LindelofSpace (Base hCH) := by
  intro _
  obtain ⟨J, hJc, hJcov⟩ := isLindelof_univ.elim_countable_subcover
    (fun x : Base hCH ↦ nhdBase hCH x 0)
    (fun x ↦ isOpen_nhdBase hCH x 0)
    (fun x _ ↦ mem_iUnion.2 ⟨x, mem_nhdBase_self hCH x 0⟩)
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (hJc.image Base.idx)
  obtain ⟨x, hxJ, hβx⟩ := mem_iUnion₂.1 (hJcov (mem_univ ⟨β⟩))
  obtain ⟨γ, hγ, heq⟩ := hβx
  have hγβ : γ = β := congrArg Base.idx heq
  subst hγβ
  have hle : γ ≤ x.idx := mem_Iic.1 (sub_Iic_nhd hCH x.idx 0 hγ)
  have hlt : x.idx < γ := mem_Iio.1 (hβ (mem_image_of_mem Base.idx hxJ))
  exact not_lt_of_ge hle hlt

/-- `Base hCH` is not paracompact. -/
theorem not_paracompactSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ParacompactSpace (Base hCH) := by
  intro _
  have : HereditarilySeparableSpace (Base hCH) := hereditarilySeparableSpace_base hCH
  have : SeparableSpace (Base hCH) := CompactHausdorff.hereditarilySeparable_separable
  exact not_lindelofSpace_base hCH
    (lindelofSpace_of_paracompactSpace_of_ccc countableChainCondition_of_separableSpace)

/-- Every initial segment `Base.mk '' Iio δ` is open in `Base hCH`. -/
theorem isOpen_image_Iio (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (δ : OmegaOne) :
    IsOpen (Base.mk '' Iio δ : Set (Base hCH)) := by
  rintro x ⟨α, hα, rfl⟩
  refine ⟨0, fun y hy ↦ ?_⟩
  obtain ⟨β, hβ, rfl⟩ := hy
  exact ⟨β, mem_Iio.2 (lt_of_le_of_lt (mem_Iic.1 (sub_Iic_nhd hCH α 0 hβ)) (mem_Iio.1 hα)), rfl⟩

/-- `Base hCH` is completely normal (hence normal). -/
theorem completelyNormalSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    CompletelyNormalSpace (Base hCH) := by
  classical
  have hcover : ∀ {A B : Set (Base hCH)}, Disjoint A (closure B) →
      ∃ U : ℕ → Set (Base hCH),
        (∀ n, IsOpen (U n)) ∧ A ⊆ ⋃ n, U n ∧ ∀ n, Disjoint (closure (U n)) B := by
    intro A B hAB
    rcases B.eq_empty_or_nonempty with rfl | hBn
    · exact ⟨fun _ ↦ Set.univ, fun _ ↦ isOpen_univ, fun _ _ ↦ mem_iUnion.2 ⟨0, trivial⟩,
        fun _ ↦ disjoint_empty _⟩
    have hBsep : SeparableSpace B := (hereditarilySeparableSpace_base hCH).out B
    obtain ⟨E₀, hE₀c, hE₀d⟩ := exists_countable_dense B
    let E : Set (Base hCH) := Subtype.val '' E₀
    have hEc : E.Countable := hE₀c.image Subtype.val
    have hEB : E ⊆ B := by rintro _ ⟨b, -, rfl⟩; exact b.property
    have hB_sub_clE : B ⊆ closure E := by
      intro b hb
      rw [mem_closure_iff]
      intro U hUo hbU
      obtain ⟨e, heU, heE⟩ := dense_iff_inter_open.1 hE₀d (Subtype.val ⁻¹' U)
        (hUo.preimage continuous_subtypeVal) ⟨⟨b, hb⟩, hbU⟩
      exact ⟨e.val, heU, ⟨e, heE, rfl⟩⟩
    have hEn : E.Nonempty := by
      obtain ⟨b, hb⟩ := hBn
      by_contra hEmp
      rw [Set.not_nonempty_iff_eq_empty] at hEmp
      have hcl := hB_sub_clE hb
      rw [hEmp, closure_empty] at hcl
      exact hcl
    let F : Set unitInterval := closure (projBase hCH '' E)
    have hFcl : IsClosed F := isClosed_closure
    have hB_img_F : projBase hCH '' B ⊆ F :=
      (image_mono hB_sub_clE).trans (image_closure_subset_closure_image (continuous_projBase hCH))
    let E_idx : Set OmegaOne := Base.idx '' E
    obtain ⟨γ, hγ⟩ := exists_guess hCH (hEc.image Base.idx) (hEn.image Base.idx)
    obtain ⟨β, hβ⟩ := exists_bound_of_countable (hEc.image Base.idx)
    let δ : OmegaOne := max γ β
    have hsmall_pick : ∀ x : A, ∃ k : ℕ, Disjoint (nhdBase hCH x.val k) B := by
      intro x
      have hxNot : x.val ∉ closure B := fun hc ↦ Set.disjoint_left.1 hAB x.property hc
      obtain ⟨k, -, hk⟩ := (nhds_hasBasis_nhdBase hCH x.val).mem_iff.1
        (isClosed_closure.isOpen_compl.mem_nhds hxNot)
      exact ⟨k, Set.disjoint_left.2 fun w hwk hwB ↦ hk hwk (subset_closure hwB)⟩
    choose k hk using hsmall_pick
    let 𝒰₁ : Set (Set (Base hCH)) :=
      range (fun x : {x : A | x.val.idx < δ} ↦ nhdBase hCH x.val.val (k x.val))
    have h𝒰₁c : 𝒰₁.Countable := by
      have hinj : Injective (fun x : A ↦ x.val.idx) := fun x y h ↦ Subtype.ext (Base.ext h)
      have hsub : ({x : A | x.val.idx < δ} : Set A).Countable := by
        refine countable_of_injective_of_countable_image hinj.injOn
          ((OmegaOne.countable_Iio δ).mono ?_)
        rintro _ ⟨x, hx, rfl⟩
        exact mem_Iio.2 hx
      let : Countable {x : A | x.val.idx < δ} := hsub.to_subtype
      exact countable_range _
    obtain ⟨𝒞, h𝒞c, h𝒞o, h𝒞cov⟩ :=
      exists_countable_open_closure_cover_unitInterval hFcl.isOpen_compl
    let 𝒰₂ : Set (Set (Base hCH)) := (fun S ↦ projBase hCH ⁻¹' S) '' 𝒞
    let 𝒰 : Set (Set (Base hCH)) := insert ∅ (𝒰₁ ∪ 𝒰₂)
    have h𝒰c : 𝒰.Countable := (h𝒰₁c.union (h𝒞c.image _)).insert _
    obtain ⟨U, hUeq⟩ := h𝒰c.exists_eq_range (insert_nonempty _ _)
    refine ⟨U, ?_, ?_, ?_⟩
    · intro n
      have hmem : U n ∈ 𝒰 := hUeq ▸ mem_range_self n
      rcases hmem with hEmp | (⟨⟨x, _⟩, hEq⟩ | ⟨S, hS, hEq⟩)
      · rw [hEmp]; exact isOpen_empty
      · rw [← hEq]; exact isOpen_nhdBase hCH x.val (k x)
      · rw [← hEq]; exact (h𝒞o S hS).1.preimage (continuous_projBase hCH)
    · intro x hxA
      by_cases hlt : x.idx < δ
      · have hmem : nhdBase hCH x (k ⟨x, hxA⟩) ∈ 𝒰 :=
          Or.inr (Or.inl ⟨⟨⟨x, hxA⟩, hlt⟩, rfl⟩)
        rw [hUeq] at hmem
        obtain ⟨n, hn⟩ := hmem
        exact mem_iUnion.2 ⟨n, hn.symm ▸ mem_nhdBase_self hCH x _⟩
      · have hδx : δ ≤ x.idx := not_lt.1 hlt
        have hγx : γ ≤ x.idx := (le_max_left γ β).trans hδx
        have hβx : β ≤ x.idx := (le_max_right γ β).trans hδx
        have hxNotF : projBase hCH x ∉ F := by
          intro hxF
          have hEq : guess hCH γ ∩ Iio x.idx = E_idx := by
            rw [hγ, inter_eq_left]
            exact hβ.trans (Iio_subset_Iio hβx)
          have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio x.idx) = projBase hCH '' E := by
            rw [hEq]; ext c; simp only [mem_image, exists_exists_and_eq_and, projBase, E_idx]
          have hcl : luzinMap hCH x.idx ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio x.idx)) := by
            rwa [hImgEq]
          have hxclE : x ∈ closure E := by
            rw [mem_closure_iff_nhds_basis (nhds_hasBasis_nhdBase hCH x)]
            intro m _
            obtain ⟨p, hpR, hpN⟩ := (two_sided_hit hCH hγx hcl m).1
            obtain ⟨e, heE, rfl⟩ : p ∈ E_idx := hEq ▸ hpR
            exact ⟨e, heE, ⟨e.idx, hpN, rfl⟩⟩
          exact Set.disjoint_left.1 hAB hxA (closure_mono hEB hxclE)
        obtain ⟨S, hS, hxS⟩ := h𝒞cov hxNotF
        have hmem : projBase hCH ⁻¹' S ∈ 𝒰 := Or.inr (Or.inr ⟨S, hS, rfl⟩)
        rw [hUeq] at hmem
        obtain ⟨n, hn⟩ := hmem
        exact mem_iUnion.2 ⟨n, hn.symm ▸ hxS⟩
    · intro n
      have hmem : U n ∈ 𝒰 := hUeq ▸ mem_range_self n
      rcases hmem with hEmp | (⟨⟨x, _⟩, hEq⟩ | ⟨S, hS, hEq⟩)
      · rw [hEmp]; simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, empty_disjoint]
      · rw [← hEq, (isClosed_nhdBase hCH x.val (k x)).closure_eq]
        exact hk x
      · rw [← hEq, Set.disjoint_left]
        intro w hwcl hwB
        have hwclS : projBase hCH w ∈ closure S :=
          (continuous_projBase hCH).closure_preimage_subset S hwcl
        exact (h𝒞o S hS).2 hwclS (hB_img_F (mem_image_of_mem _ hwB))
  refine ⟨fun A B hAB hBA ↦ separatedNhds_iff_disjoint.1 ?_⟩
  obtain ⟨U, hUo, hAcov, hUB⟩ := hcover hBA
  obtain ⟨V, hVo, hBcov, hVA⟩ := hcover hAB.symm
  exact MrowkaQSetConstruction.separated_of_countable_open_covers hUo hVo hAcov hBcov hUB hVA

/-- `Base hCH` is perfectly normal (using hereditary separability and the `p`-side sealing). -/
theorem perfectlyNormalSpace_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    PerfectlyNormalSpace (Base hCH) := by
  have : CompletelyNormalSpace (Base hCH) := completelyNormalSpace_base hCH
  refine ⟨fun F hFc ↦ ?_⟩
  rcases F.eq_empty_or_nonempty with rfl | hFn
  · exact isOpen_empty.isGδ
  have hFsep : SeparableSpace F := (hereditarilySeparableSpace_base hCH).out F
  obtain ⟨E₀, hE₀c, hE₀d⟩ := exists_countable_dense F
  let E : Set (Base hCH) := Subtype.val '' E₀
  have hEc : E.Countable := hE₀c.image Subtype.val
  have hEF : E ⊆ F := by rintro _ ⟨a, -, rfl⟩; exact a.property
  have hF_sub_clE : F ⊆ closure E := by
    intro a ha
    rw [mem_closure_iff]
    intro U hUo haU
    obtain ⟨e, heU, heE⟩ := dense_iff_inter_open.1 hE₀d (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨a, ha⟩, haU⟩
    exact ⟨e.val, heU, ⟨e, heE, rfl⟩⟩
  have hEn : E.Nonempty := by
    obtain ⟨a, ha⟩ := hFn
    by_contra hEmp
    rw [Set.not_nonempty_iff_eq_empty] at hEmp
    have hcl := hF_sub_clE ha
    rw [hEmp, closure_empty] at hcl
    exact hcl
  let C : Set unitInterval := closure (projBase hCH '' E)
  have hCcl : IsClosed C := isClosed_closure
  have hF_img_C : projBase hCH '' F ⊆ C :=
    (image_mono hF_sub_clE).trans (image_closure_subset_closure_image (continuous_projBase hCH))
  let E_idx : Set OmegaOne := Base.idx '' E
  obtain ⟨γ, hγ⟩ := exists_guess hCH (hEc.image Base.idx) (hEn.image Base.idx)
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (hEc.image Base.idx)
  let δ : OmegaOne := max γ β
  let seg : Set (Base hCH) := Base.mk '' Iio δ
  have hsego : IsOpen seg := isOpen_image_Iio hCH δ
  have hsegc : seg.Countable := (OmegaOne.countable_Iio δ).image Base.mk
  obtain ⟨G, hGo, hGeq⟩ := isGδ_iff_eq_iInter_nat.1 hCcl.isGδ
  have hFeq : F = (⋂ n : ℕ, projBase hCH ⁻¹' (G n) ∪ seg) ∩
      ⋂ x ∈ (Fᶜ ∩ seg), ({x} : Set (Base hCH))ᶜ := by
    ext x
    simp only [mem_inter_iff, mem_iInter, mem_union, mem_preimage, mem_compl_iff, mem_singleton_iff]
    constructor
    · intro hxF
      refine ⟨fun n ↦ Or.inl ?_, fun y hy hxy ↦ hy.1 (hxy ▸ hxF)⟩
      have hxC : projBase hCH x ∈ C := hF_img_C (mem_image_of_mem _ hxF)
      rw [hGeq] at hxC
      exact mem_iInter.1 hxC n
    · rintro ⟨h1, h2⟩
      by_cases hxSeg : x ∈ seg
      · by_contra hxNotF
        exact h2 x ⟨hxNotF, hxSeg⟩ rfl
      · have hδx : δ ≤ x.idx := by
          by_contra hlt
          exact hxSeg ⟨x.idx, mem_Iio.2 (not_le.1 hlt), rfl⟩
        have hγx : γ ≤ x.idx := (le_max_left γ β).trans hδx
        have hβx : β ≤ x.idx := (le_max_right γ β).trans hδx
        have hxC : projBase hCH x ∈ C := by
          rw [hGeq]
          refine mem_iInter.2 fun n ↦ (h1 n).resolve_right hxSeg
        have hEq : guess hCH γ ∩ Iio x.idx = E_idx := by
          rw [hγ, inter_eq_left]
          exact hβ.trans (Iio_subset_Iio hβx)
        have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio x.idx) = projBase hCH '' E := by
          rw [hEq]; ext c; simp only [mem_image, exists_exists_and_eq_and, projBase, E_idx]
        have hcl : luzinMap hCH x.idx ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio x.idx)) := by
          rwa [hImgEq]
        have hxclE : x ∈ closure E := by
          rw [mem_closure_iff_nhds_basis (nhds_hasBasis_nhdBase hCH x)]
          intro m _
          obtain ⟨p, hpR, hpN⟩ := (two_sided_hit hCH hγx hcl m).1
          obtain ⟨e, heE, rfl⟩ : p ∈ E_idx := hEq ▸ hpR
          exact ⟨e, heE, ⟨e.idx, hpN, rfl⟩⟩
        exact hFc.closure_eq ▸ closure_mono hEF hxclE
  rw [hFeq]
  refine (IsGδ.iInter_of_isOpen fun n ↦
    ((hGo n).preimage (continuous_projBase hCH)).union hsego).inter ?_
  exact IsGδ.biInter_of_isOpen (hsegc.mono inter_subset_right) fun x _ ↦
    isClosed_singleton.isOpen_compl

/-- The basic neighbourhood subtracted at `c ∈ unitInterval`: `nhdBase x 0` if `projBase x = c`,
and `∅` otherwise. -/
def subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : unitInterval) :
    Set (Base hCH) := by
  classical
  exact if h : ∃ x : Base hCH, projBase hCH x = c then nhdBase hCH h.choose 0 else ∅

/-- At a point `projBase hCH x`, `subtract hCH` equals `nhdBase hCH x 0`. -/
theorem subtract_eq_nhdBase (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (x : Base hCH) :
    subtract hCH (projBase hCH x) = nhdBase hCH x 0 := by
  classical
  have hex : ∃ y : Base hCH, projBase hCH y = projBase hCH x := ⟨x, rfl⟩
  simp only [subtract, dite_eq_left hex]
  have heq : hex.choose = x := projBase_injective hCH hex.choose_spec
  rw [heq]

/-- Outside `range (projBase hCH)`, `subtract hCH` is empty. -/
theorem subtract_eq_empty (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) {c : unitInterval}
    (hc : c ∉ range (projBase hCH)) : subtract hCH c = ∅ := by
  classical
  have hne : ¬∃ x : Base hCH, projBase hCH x = c := hc
  simp only [subtract, hne, ↓reduceDIte]

/-- `subtract hCH c` is clopen in `Base hCH`. -/
theorem isClopen_subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : unitInterval) :
    IsClopen (subtract hCH c) := by
  classical
  unfold subtract
  split_ifs
  · exact isClopen_nhdBase hCH _ 0
  · exact isClopen_empty

/-- `subtract hCH c` is compact in `Base hCH`. -/
theorem isCompact_subtract (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) (c : unitInterval) :
    IsCompact (subtract hCH c) := by
  classical
  unfold subtract
  split_ifs
  · exact isCompact_nhdBase hCH _ 0
  · exact isCompact_empty

/-- If `projBase hCH w = c`, then `w ∈ subtract hCH c`. -/
theorem mem_subtract_of_projBase_eq (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {c : unitInterval} {w : Base hCH} (hw : projBase hCH w = c) : w ∈ subtract hCH c := by
  rw [← hw, subtract_eq_nhdBase]
  exact mem_nhdBase_self hCH w 0

/-- `OnePoint (Base hCH)` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace_onePoint_base (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    FrechetUrysohnSpace (OnePoint (Base hCH)) := by
  classical
  refine ⟨fun A z hz ↦ ?_⟩
  cases z with
  | coe y =>
    have h1 : y ∈ closure (((↑) : Base hCH → OnePoint (Base hCH)) ⁻¹' A) := by
      rw [OnePoint.isOpenEmbedding_coe.isInducing.closure_eq_preimage_closure_image, mem_preimage]
      refine mem_closure_iff.2 fun U hUo hyU ↦ ?_
      have hUopen : IsOpen (((↑) : Base hCH → OnePoint (Base hCH)) ''
          (((↑) : Base hCH → OnePoint (Base hCH)) ⁻¹' U)) :=
        OnePoint.isOpenEmbedding_coe.isOpenMap _ (hUo.preimage OnePoint.continuous_coe)
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff.1 hz _ hUopen ⟨y, hyU, rfl⟩
      rcases hw1 with ⟨q, hqU, rfl⟩
      exact ⟨(q : OnePoint (Base hCH)), hqU, ⟨q, hw2, rfl⟩⟩
    obtain ⟨u, hu, huy⟩ := mem_closure_iff_seq_limit.1 h1
    exact ⟨fun n ↦ (u n : OnePoint (Base hCH)), hu, (OnePoint.continuous_coe.tendsto y).comp huy⟩
  | infty =>
    by_cases hinfA : (∞ : OnePoint (Base hCH)) ∈ A
    · exact ⟨fun _ ↦ ∞, fun _ ↦ hinfA, tendsto_const_nhds⟩
    let B : Set (Base hCH) := ((↑) : Base hCH → OnePoint (Base hCH)) ⁻¹' A
    have hB_not_compact : ∀ K : Set (Base hCH), IsClosed K → IsCompact K → ∃ a ∈ B, a ∉ K := by
      intro K hKc hKk
      have hnhd : ((↑) '' Kᶜ ∪ {∞} : Set (OnePoint (Base hCH))) ∈ 𝓝 ∞ :=
        OnePoint.hasBasis_nhds_infty.mem_of_mem ⟨hKc, hKk⟩
      obtain ⟨w, hw1, hw2⟩ := mem_closure_iff_nhds.1 hz _ hnhd
      rcases hw1 with ⟨a, haK, rfl⟩ | rfl
      · exact ⟨a, hw2, haK⟩
      · exact (hinfA hw2).elim
    have hex_c : ∃ c : unitInterval, ∀ k : ℕ,
        ∃ a ∈ B, a ∉ subtract hCH c ∧ projBase hCH a ∈ Metric.ball c (1 / ((k : ℝ) + 1)) := by
      by_contra hno
      push Not at hno
      choose kc hkc using hno
      obtain ⟨F, hFcov⟩ := isCompact_univ.elim_finite_subcover
        (fun c : unitInterval ↦ Metric.ball c (1 / ((kc c : ℝ) + 1)))
        (fun _ ↦ Metric.isOpen_ball)
        (fun c _ ↦ mem_iUnion.2 ⟨c, Metric.mem_ball_self (by positivity)⟩)
      let K : Set (Base hCH) := ⋃ c ∈ F, subtract hCH c
      have hKcomp : IsCompact K :=
        (Finset.finite_toSet F).isCompact_biUnion fun c _ ↦ isCompact_subtract hCH c
      obtain ⟨a, haB, haNotK⟩ := hB_not_compact K hKcomp.isClosed hKcomp
      obtain ⟨c, hcF, hac⟩ := mem_iUnion₂.1 (hFcov (mem_univ (projBase hCH a)))
      have haSub : a ∈ subtract hCH c := by
        by_contra haNot
        exact hkc c a haB haNot hac
      exact haNotK (mem_iUnion₂.2 ⟨c, hcF, haSub⟩)
    obtain ⟨c, hc⟩ := hex_c
    choose a haB haNotSub haBall using hc
    refine ⟨fun n ↦ (a n : OnePoint (Base hCH)), haB,
      OnePoint.hasBasis_nhds_infty.tendsto_right_iff.2 fun K hK ↦ ?_⟩
    let K' : Set (Base hCH) := K \ subtract hCH c
    have hK'comp : IsCompact K' := hK.2.diff (isClopen_subtract hCH c).isOpen
    have hK'img_cl : IsClosed (projBase hCH '' K') :=
      (hK'comp.image (continuous_projBase hCH)).isClosed
    have hcNotImg : c ∉ projBase hCH '' K' := by
      rintro ⟨w, hwK', hwc⟩
      exact hwK'.2 (mem_subtract_of_projBase_eq hCH hwc)
    obtain ⟨ε, hεpos, hεball⟩ := Metric.isOpen_iff.1 hK'img_cl.isOpen_compl c hcNotImg
    obtain ⟨N, hN⟩ := exists_nat_one_div_lt hεpos
    refine Filter.eventually_atTop.2 ⟨N, fun n hn ↦ Or.inl ⟨a n, fun haK ↦ ?_, rfl⟩⟩
    have haK' : a n ∈ K' := ⟨haK, haNotSub n⟩
    have hdiv : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
      one_div_le_one_div_of_le (by positivity) (by exact_mod_cast Nat.add_le_add_right hn 1)
    have hball : projBase hCH (a n) ∈ Metric.ball c ε :=
      Metric.ball_subset_ball (hdiv.trans hN.le) (haBall n)
    exact hεball hball (mem_image_of_mem _ haK')

end TopologyByExample.KunenUnitInterval

/-! ## Section 4: `ConeKunenLine.Space` under `CH` -/

namespace TopologyByExample.ConeKunenLine

open TopologyByExample.KunenUnitInterval

/-- The connected one-point compactification `OnePoint (Base hCH × (0, 1])` of the Kunen-line
refinement over `unitInterval` under `CH`. -/
@[ext]
structure Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type where
  /-- The underlying point in `OnePoint (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1)`. -/
  toOnePoint : OnePoint (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1)

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}

/-- The `TopologicalSpace` instance on `ConeKunenLine.Space hCH`, induced from
`OnePoint (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1)`. -/
instance instTopologicalSpace : TopologicalSpace (Space hCH) :=
  TopologicalSpace.induced Space.toOnePoint inferInstance

/-- Homeomorphism between `ConeKunenLine.Space hCH` and
`OnePoint (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1)`. -/
private def homeoOnePoint :
    Space hCH ≃ₜ OnePoint (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1) where
  toFun := Space.toOnePoint
  invFun := Space.mk
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := continuous_induced_dom
  continuous_invFun := continuous_induced_rng.2 continuous_id

/-- `ConeKunenLine.Space hCH` is compact. -/
instance instCompactSpace : CompactSpace (Space hCH) :=
  homeoOnePoint.symm.compactSpace

/-- `ConeKunenLine.Space hCH` is compact. -/
theorem compactSpace : CompactSpace (Space hCH) := instCompactSpace

/-- `ConeKunenLine.Space hCH` is Hausdorff. -/
instance instT2Space : T2Space (Space hCH) := by
  have : WeaklyLocallyCompactSpace (Set.Ioc (0 : ℝ) 1) := weaklyLocallyCompactSpace_Ioc
  have : T2Space (OnePoint (Base hCH × Set.Ioc (0 : ℝ) 1)) := t2Space_onePoint
  exact homeoOnePoint.isEmbedding.t2Space

/-- `ConeKunenLine.Space hCH` is Hausdorff. -/
theorem t2Space : T2Space (Space hCH) := instT2Space

/-- `ConeKunenLine.Space hCH` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (Space hCH) := by
  have : Nonempty (Base hCH) := ⟨⟨Classical.arbitrary OmegaOne⟩⟩
  have : PreconnectedSpace (OnePoint (Base hCH × Set.Ioc (0 : ℝ) 1)) :=
    preconnectedSpace_onePoint_prod_Ioc
  exact ⟨by
    have hEq : (homeoOnePoint (hCH := hCH)).symm '' Set.univ = Set.univ := by
      rw [image_univ, Set.range_eq_univ.2 (homeoOnePoint (hCH := hCH)).symm.surjective]
    rw [← hEq]
    exact isPreconnected_univ.image _
      (homeoOnePoint (hCH := hCH)).symm.continuous.continuousOn⟩

/-- `ConeKunenLine.Space hCH` is nonempty. -/
theorem nonempty : Nonempty (Space hCH) := ⟨⟨∞⟩⟩

/-- `ConeKunenLine.Space hCH` is nontrivial. -/
theorem nontrivial : Nontrivial (Space hCH) :=
  ⟨⟨⟨∞⟩, ⟨((⟨Classical.arbitrary OmegaOne⟩, ⟨1, by norm_num, le_rfl⟩) :
    Base hCH × Set.Ioc (0 : ℝ) 1)⟩,
    fun h ↦ (OnePoint.coe_ne_infty _).symm (congrArg Space.toOnePoint h)⟩⟩

/-- `ConeKunenLine.Space hCH` is hereditarily separable. -/
instance instHereditarilySeparableSpace : HereditarilySeparableSpace (Space hCH) := by
  have : HereditarilySeparableSpace (Base hCH) := hereditarilySeparableSpace_base hCH
  have : HereditarilySeparableSpace (Base hCH × Set.Ioc (0 : ℝ) 1) :=
    CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
  have : HereditarilySeparableSpace (OnePoint (Base hCH × Set.Ioc (0 : ℝ) 1)) :=
    CompactHausdorff.onePoint_hereditarilySeparable_iff.2 inferInstance
  exact (Homeomorph.hereditarilySeparableSpace_iff homeoOnePoint).2 inferInstance

/-- `ConeKunenLine.Space hCH` is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace (Space hCH) :=
  instHereditarilySeparableSpace

/-- `ConeKunenLine.Space hCH` is separable. -/
instance instSeparableSpace : SeparableSpace (Space hCH) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `ConeKunenLine.Space hCH` is separable. -/
theorem separableSpace : SeparableSpace (Space hCH) := instSeparableSpace

/-- `ConeKunenLine.Space hCH` satisfies the countable chain condition. -/
theorem ccc :
    ∀ S : Set (Set (Space hCH)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  countableChainCondition_of_separableSpace

/-- `ConeKunenLine.Space hCH` has cardinality at most the continuum. -/
theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hCH) := by
  change #(Space hCH) ≤ 𝔠
  rw [TopologyByExample.cardinalityAtMostContinuum_iff homeoOnePoint,
    CompactHausdorff.onePoint_cardinalityAtMostContinuum_iff, Cardinal.mk_prod,
    Cardinal.lift_id, Cardinal.lift_id]
  have hB : #(Base hCH) ≤ 𝔠 := by
    have hEq : #(Base hCH) = #OmegaOne := Cardinal.mk_congr
      ⟨Base.idx, Base.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
    rw [hEq, OrdinalCardinalities.omegaOne]
    exact Cardinal.aleph_one_le_continuum
  have hI : #(Set.Ioc (0 : ℝ) 1) ≤ 𝔠 := by
    have hle : #(Set.Ioc (0 : ℝ) 1) ≤ #ℝ := Cardinal.mk_set_le _
    rwa [Cardinal.mk_real] at hle
  calc #(Base hCH) * #(Set.Ioc (0 : ℝ) 1)
      ≤ 𝔠 * 𝔠 := mul_le_mul' hB hI
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-- `ConeKunenLine.Space hCH` has weight at most the continuum. -/
instance instWeightAtMostContinuum : WeightAtMostContinuum (Space hCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum (hCH := hCH))

/-- `ConeKunenLine.Space hCH` has weight at most the continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum (Space hCH) :=
  instWeightAtMostContinuum

/-- `ConeKunenLine.Space hCH` is completely normal (`T₅`). -/
instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hCH) := by
  have : PerfectlyNormalSpace (Base hCH) := perfectlyNormalSpace_base hCH
  have : CompletelyNormalSpace (OnePoint (Base hCH × Set.Ioc (0 : ℝ) 1)) :=
    completelyNormalSpace_onePoint_prod_Ioc
  exact homeoOnePoint.isInducing.completelyNormalSpace

/-- `ConeKunenLine.Space hCH` is completely normal (`T₅`). -/
theorem completelyNormalSpace : CompletelyNormalSpace (Space hCH) :=
  instCompletelyNormalSpace

/-- `ConeKunenLine.Space hCH` is Fréchet–Urysohn. -/
instance instFrechetUrysohnSpace : FrechetUrysohnSpace (Space hCH) := by
  have : FrechetUrysohnSpace (OnePoint (Base hCH)) := frechetUrysohnSpace_onePoint_base hCH
  have : FrechetUrysohnSpace (OnePoint (Base hCH × Set.Ioc (0 : ℝ) 1)) :=
    frechetUrysohnSpace_onePoint_prod_Ioc
  exact homeoOnePoint.isInducing.frechetUrysohnSpace

/-- `ConeKunenLine.Space hCH` is Fréchet–Urysohn. -/
theorem frechetUrysohnSpace : FrechetUrysohnSpace (Space hCH) :=
  instFrechetUrysohnSpace

/-- Closed embedding of `Base hCH` into `Base hCH × (0, 1]` at height `1`. -/
private theorem isClosedEmbedding_sliceOne :
    IsClosedEmbedding (fun x : Base hCH ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) := by
  have hemb : IsEmbedding (fun x : Base hCH ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) := by
    refine ⟨⟨?_⟩, fun _ _ h ↦ congrArg Prod.fst h⟩
    refine le_antisymm ?_ ?_
    · rw [← continuous_iff_le_induced]
      exact continuous_id.prodMk continuous_const
    · intro U hUo
      refine ⟨U ×ˢ Set.univ, hUo.prod isOpen_univ, ?_⟩
      ext x; simp only [Ioc.mk_one, mem_univ, mk_preimage_prod_left]
  refine ⟨hemb, ?_⟩
  have hrange : range (fun x : Base hCH ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) =
      Prod.snd ⁻¹' {(⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1)} := by
    ext ⟨x, t⟩; simp only [Ioc.mk_one, mem_range, eq_comm, Prod.mk.injEq, exists_and_right,
        ↓existsAndEq, true_and, mem_preimage, mem_singleton_iff]
  rw [hrange]
  exact isClosed_singleton.preimage continuous_snd

/-- `ConeKunenLine.Space hCH` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology (Space hCH) := by
  intro _
  have : FirstCountableTopology (OnePoint (Base hCH × Set.Ioc (0 : ℝ) 1)) :=
    homeoOnePoint.symm.isEmbedding.firstCountableTopology
  have hnotL : ¬LindelofSpace (Base hCH × Set.Ioc (0 : ℝ) 1) := by
    intro _
    have hLsub : LindelofSpace (range (fun x : Base hCH ↦
        (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1)))) :=
      isLindelof_iff_lindelofSpace.1 isClosedEmbedding_sliceOne.isClosed_range.isLindelof
    have : LindelofSpace (Base hCH) :=
      (Homeomorph.lindelofSpace_iff isClosedEmbedding_sliceOne.isEmbedding.toHomeomorph).2 hLsub
    exact not_lindelofSpace_base hCH this
  exact CompactHausdorff.onePoint_not_firstCountable_of_not_lindelof hnotL inferInstance

/-- `ConeKunenLine.Space hCH` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hCH) := by
  intro hHP
  let f : Base hCH → Space hCH :=
    fun x ↦ ⟨((x, ⟨1, by norm_num, le_rfl⟩) : Base hCH × Set.Ioc (0 : ℝ) 1)⟩
  have hf : IsEmbedding f :=
    homeoOnePoint.symm.isEmbedding.comp
      (OnePoint.isOpenEmbedding_coe.isEmbedding.comp isClosedEmbedding_sliceOne.isEmbedding)
  have : ParacompactSpace (range f) := hHP.out (range f)
  exact not_paracompactSpace_base hCH
    ((Homeomorph.paracompactSpace_iff hf.toHomeomorph).2 inferInstance)

/-- `ConeKunenLine.Space hCH` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (Space hCH) := fun _ ↦
  not_firstCountableTopology (hCH := hCH)
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `ConeKunenLine.Space hCH` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace (Space hCH) := fun _ ↦
  not_perfectlyNormalSpace (hCH := hCH) inferInstance

/-- `ConeKunenLine.Space hCH` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space hCH) := fun _ ↦ by
  have : Nontrivial (Space hCH) := nontrivial
  exact not_preconnectedSpace_of_nontrivial (preconnectedSpace (hCH := hCH))

/-- `ConeKunenLine.Space hCH` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace (Space hCH) := fun _ ↦
  not_zeroDimensionalSpace (hCH := hCH) inferInstance

/-- `ConeKunenLine.Space hCH` is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace (Space hCH) := fun _ ↦
  not_metrizableSpace (hCH := hCH) CompactHausdorff.corsonCompact_separable_metrizable

/-- `ConeKunenLine.Space hCH` is not dyadic. -/
theorem not_dyadicSpace : ¬DyadicSpace (Space hCH) := fun _ ↦
  not_metrizableSpace (hCH := hCH) CompactHausdorff.dyadic_completelyNormal_metrizable

end TopologyByExample.ConeKunenLine

/-! ## Section 5: `LuzinCombCompact.Space` under `CH` -/

namespace TopologyByExample.LuzinCombCompact

open TopologyByExample.KunenUnitInterval

/-- The connected first-countable compact completely normal S-space `(Base hCH × (0, 1]) ⊕ [0, 1]`
under `CH`. -/
@[ext]
structure Space (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Type where
  /-- The underlying point in `(Base hCH × Set.Ioc (0 : ℝ) 1) ⊕ unitInterval`. -/
  toSum : (KunenUnitInterval.Base hCH × Set.Ioc (0 : ℝ) 1) ⊕ unitInterval

private def inlPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (p : Base hCH × Set.Ioc (0 : ℝ) 1) : Space hCH :=
  ⟨Sum.inl p⟩

private def inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (c : unitInterval) : Space hCH :=
  ⟨Sum.inr c⟩

private theorem inlPt_injective {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Injective (inlPt (hCH := hCH)) := fun _ _ h ↦
  Sum.inl_injective (congrArg Space.toSum h)

private theorem inrPt_injective {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    Injective (inrPt (hCH := hCH)) := fun _ _ h ↦
  Sum.inr_injective (congrArg Space.toSum h)

private theorem inlPt_ne_inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}
    (p : Base hCH × Set.Ioc (0 : ℝ) 1) (c : unitInterval) : inlPt p ≠ inrPt c := fun h ↦
  Sum.inl_ne_inr (congrArg Space.toSum h)

/-- Projection `Space hCH → unitInterval`. -/
private def proj (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) : Space hCH → unitInterval
  | ⟨Sum.inl (x, _)⟩ => projBase hCH x
  | ⟨Sum.inr c⟩ => c

/-- Basic radius `1 / (k + 1)` for remainder neighbourhoods in `LuzinCombCompact.Space hCH`. -/
private def combRad (k : ℕ) : ℝ := 1 / ((k : ℝ) + 1)

private theorem combRad_pos (k : ℕ) : 0 < combRad k := by
  unfold combRad; positivity

private theorem combRad_anti {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) : combRad k₂ ≤ combRad k₁ := by
  unfold combRad
  exact one_div_le_one_div_of_le (by positivity)
    (by exact_mod_cast Nat.add_le_add_right hle 1)

/-- Basic open neighbourhood of `inrPt c` in `LuzinCombCompact.Space hCH`. -/
private def remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : unitInterval) (k : ℕ) : Set (Space hCH) :=
  (inrPt '' Metric.ball c (combRad k)) ∪
    (inlPt '' {p : Base hCH × Set.Ioc (0 : ℝ) 1 |
      projBase hCH p.1 ∈ Metric.ball c (combRad k) ∧
        (p.1 ∈ subtract hCH c → (p.2 : ℝ) < combRad k)})

private theorem mem_remNhd_self (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : unitInterval) (k : ℕ) : inrPt c ∈ remNhd hCH c k :=
  Or.inl ⟨c, Metric.mem_ball_self (combRad_pos k), rfl⟩

private theorem remNhd_anti (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {c : unitInterval} {k₁ k₂ : ℕ} (hle : k₁ ≤ k₂) :
    remNhd hCH c k₂ ⊆ remNhd hCH c k₁ := by
  rintro z (⟨d, hd, rfl⟩ | ⟨p, ⟨hball, hsub⟩, rfl⟩)
  · exact Or.inl ⟨d, Metric.ball_subset_ball (combRad_anti hle) hd, rfl⟩
  · exact Or.inr ⟨p, ⟨Metric.ball_subset_ball (combRad_anti hle) hball,
      fun hp ↦ lt_of_lt_of_le (hsub hp) (combRad_anti hle)⟩, rfl⟩

/-- The connected first-countable compact completely normal topology on `Space hCH`. -/
@[instance_reducible]
def spaceTopology (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) where
  IsOpen U :=
    IsOpen (inlPt ⁻¹' U) ∧
    ∀ c : unitInterval, inrPt c ∈ U → ∃ k : ℕ, remNhd hCH c k ⊆ U
  isOpen_univ := ⟨isOpen_univ, fun _ _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun c hc ↦ ?_⟩
    obtain ⟨k₁, hk₁⟩ := hs.2 c hc.1
    obtain ⟨k₂, hk₂⟩ := ht.2 c hc.2
    exact ⟨max k₁ k₂, subset_inter ((remNhd_anti hCH (le_max_left _ _)).trans hk₁)
      ((remNhd_anti hCH (le_max_right _ _)).trans hk₂)⟩
  isOpen_sUnion S hS := by
    refine ⟨?_, fun c ⟨U, hUS, hcU⟩ ↦ ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hUS ↦ (hS U hUS).1
    · obtain ⟨k, hk⟩ := (hS U hUS).2 c hcU
      exact ⟨k, hk.trans (subset_sUnion_of_mem hUS)⟩

/-- The `TopologicalSpace` instance on `LuzinCombCompact.Space hCH`. -/
instance instTopologicalSpace (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    TopologicalSpace (Space hCH) :=
  spaceTopology hCH

private theorem isOpen_remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : unitInterval) (k : ℕ) : IsOpen (remNhd hCH c k) := by
  constructor
  · have hEq : inlPt ⁻¹' remNhd hCH c k =
        ((projBase hCH ⁻¹' Metric.ball c (combRad k)) ×ˢ Set.univ) ∩
          (((subtract hCH c)ᶜ ×ˢ Set.univ) ∪
            (Set.univ ×ˢ {t : Set.Ioc (0 : ℝ) 1 | (t : ℝ) < combRad k})) := by
      ext ⟨x, t⟩
      simp only [remNhd, mem_preimage, mem_union, mem_image, mem_ofPred_eq, mem_inter_iff,
        mem_prod, mem_univ, and_true, true_and, mem_compl_iff]
      constructor
      · rintro (⟨d, -, hd⟩ | ⟨p, hp, hpeq⟩)
        · exact False.elim (inlPt_ne_inrPt (x, t) d hd.symm)
        · have hEq' := inlPt_injective hpeq
          cases hEq'
          refine ⟨hp.1, ?_⟩
          by_cases hx : x ∈ subtract hCH c
          · exact Or.inr (hp.2 hx)
          · exact Or.inl hx
      · rintro ⟨hball, hnot | hlt⟩
        · exact Or.inr ⟨(x, t), ⟨hball, fun hx ↦ False.elim (hnot hx)⟩, rfl⟩
        · exact Or.inr ⟨(x, t), ⟨hball, fun _ ↦ hlt⟩, rfl⟩
    rw [hEq]
    refine ((Metric.isOpen_ball.preimage (continuous_projBase hCH)).prod isOpen_univ).inter ?_
    exact ((isClopen_subtract hCH c).isClosed.isOpen_compl.prod isOpen_univ).union
      (isOpen_univ.prod (isOpen_lt continuous_subtypeVal continuous_const))
  · intro d hd
    have hdball : d ∈ Metric.ball c (combRad k) := by
      rcases hd with ⟨e, he, heq⟩ | ⟨p, -, heq⟩
      · exact inrPt_injective heq ▸ he
      · exact False.elim (inlPt_ne_inrPt p d heq)
    obtain ⟨ε₁, hε₁pos, hε₁sub⟩ := Metric.isOpen_iff.1 Metric.isOpen_ball d hdball
    let A : Set (Base hCH) := subtract hCH c \ subtract hCH d
    have hAcomp : IsCompact A :=
      (isCompact_subtract hCH c).diff (isClopen_subtract hCH d).isOpen
    have hAcl : IsClosed (projBase hCH '' A) :=
      (hAcomp.image (continuous_projBase hCH)).isClosed
    have hdNot : d ∉ projBase hCH '' A := by
      rintro ⟨w, hwA, hwd⟩
      exact hwA.2 (mem_subtract_of_projBase_eq hCH hwd)
    obtain ⟨ε₂, hε₂pos, hε₂sub⟩ := Metric.isOpen_iff.1 hAcl.isOpen_compl d hdNot
    obtain ⟨m₀, hm₀⟩ := exists_nat_one_div_lt (lt_min hε₁pos hε₂pos)
    let m : ℕ := max k m₀
    have hrm_le : combRad m ≤ combRad k := combRad_anti (le_max_left k m₀)
    have hrm_lt : combRad m < min ε₁ ε₂ :=
      lt_of_le_of_lt (combRad_anti (le_max_right k m₀)) hm₀
    have hrm_ε₁ : combRad m < ε₁ := lt_of_lt_of_le hrm_lt (min_le_left _ _)
    have hrm_ε₂ : combRad m < ε₂ := lt_of_lt_of_le hrm_lt (min_le_right _ _)
    refine ⟨m, ?_⟩
    rintro z (⟨e, he, rfl⟩ | ⟨⟨w, t⟩, ⟨hwball, hwsub⟩, rfl⟩)
    · exact Or.inl ⟨e, hε₁sub (Metric.ball_subset_ball hrm_ε₁.le he), rfl⟩
    · refine Or.inr ⟨(w, t), ⟨hε₁sub (Metric.ball_subset_ball hrm_ε₁.le hwball), fun hwc ↦ ?_⟩, rfl⟩
      have hwd : w ∈ subtract hCH d := by
        by_contra hwnot
        exact hε₂sub (Metric.ball_subset_ball hrm_ε₂.le hwball) ⟨w, ⟨hwc, hwnot⟩, rfl⟩
      exact lt_of_lt_of_le (hwsub hwd) hrm_le

private theorem continuous_proj (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    Continuous (proj hCH) := by
  rw [continuous_def]
  intro U hUo
  refine ⟨?_, fun c hc ↦ ?_⟩
  · have hEq : inlPt ⁻¹' (proj hCH ⁻¹' U) = (projBase hCH ⁻¹' U) ×ˢ Set.univ := by
      ext ⟨x, t⟩; simp only [mem_preimage, inlPt, proj, mem_prod, mem_univ, and_true]
    rw [hEq]
    exact (hUo.preimage (continuous_projBase hCH)).prod isOpen_univ
  · obtain ⟨ε, hεpos, hεsub⟩ := Metric.isOpen_iff.1 hUo c hc
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hεpos
    refine ⟨k, ?_⟩
    rintro z (⟨d, hd, rfl⟩ | ⟨⟨w, t⟩, ⟨hw, -⟩, rfl⟩)
    · exact hεsub (Metric.ball_subset_ball hk.le hd)
    · exact hεsub (Metric.ball_subset_ball hk.le hw)

private theorem isOpenEmbedding_inlPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    IsOpenEmbedding (inlPt (hCH := hCH)) := by
  refine IsOpenEmbedding.of_continuous_injective_isOpenMap ?_ inlPt_injective ?_
  · rw [continuous_def]
    intro U hUo
    exact hUo.1
  · intro U hUo
    refine ⟨?_, fun c hc ↦ ?_⟩
    · rw [preimage_image_eq U inlPt_injective]
      exact hUo
    · obtain ⟨p, -, heq⟩ := hc
      exact False.elim (inlPt_ne_inrPt p c heq)

private theorem isEmbedding_inrPt {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1} :
    IsEmbedding (inrPt (hCH := hCH)) := by
  refine ⟨⟨le_antisymm ?_ ?_⟩, inrPt_injective⟩
  · intro U hUo
    obtain ⟨V, hVo, rfl⟩ := hUo
    rw [isOpen_iff_forall_mem_open]
    intro c hc
    obtain ⟨k, hk⟩ := hVo.2 c hc
    exact ⟨Metric.ball c (combRad k), fun d hd ↦ hk (Or.inl ⟨d, hd, rfl⟩),
      Metric.isOpen_ball, Metric.mem_ball_self (combRad_pos k)⟩
  · intro U hUo
    refine ⟨proj hCH ⁻¹' U, hUo.preimage (continuous_proj hCH), ?_⟩
    ext c; rfl

private theorem nhds_hasBasis_remNhd (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    (c : unitInterval) : (𝓝 (inrPt c : Space hCH)).HasBasis (fun _ : ℕ ↦ True) (remNhd hCH c) := by
  rw [Filter.hasBasis_iff]
  intro U
  constructor
  · intro hU
    obtain ⟨V, hVU, hVo, hcV⟩ := mem_nhds_iff.1 hU
    obtain ⟨k, hk⟩ := hVo.2 c hcV
    exact ⟨k, trivial, hk.trans hVU⟩
  · rintro ⟨k, -, hk⟩
    exact mem_nhds_iff.2 ⟨remNhd hCH c k, hk, isOpen_remNhd hCH c k, mem_remNhd_self hCH c k⟩

variable {hCH : Cardinal.continuum.{0} = Cardinal.aleph 1}

/-- `LuzinCombCompact.Space hCH` is first countable. -/
instance instFirstCountableTopology : FirstCountableTopology (Space hCH) := by
  refine ⟨fun z ↦ ?_⟩
  rcases z with ⟨p | c⟩
  · change (𝓝 (inlPt (hCH := hCH) p)).IsCountablyGenerated
    have hmap : Filter.map (inlPt (hCH := hCH)) (𝓝 p) = 𝓝 (inlPt p) :=
      isOpenEmbedding_inlPt.map_nhds_eq p
    rw [← hmap]
    infer_instance
  · exact (nhds_hasBasis_remNhd hCH c).isCountablyGenerated

/-- `LuzinCombCompact.Space hCH` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology (Space hCH) :=
  instFirstCountableTopology

/-- `LuzinCombCompact.Space hCH` is Hausdorff. -/
instance instT2Space : T2Space (Space hCH) := by
  refine ⟨fun z₁ z₂ hne ↦ ?_⟩
  rcases z₁ with ⟨⟨x₁, t₁⟩ | c₁⟩ <;> rcases z₂ with ⟨⟨x₂, t₂⟩ | c₂⟩
  · have hp : (x₁, t₁) ≠ (x₂, t₂) := fun h ↦ hne (congrArg inlPt h)
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hp
    exact ⟨inlPt '' U, inlPt '' V,
      isOpenEmbedding_inlPt.isOpenMap _ hUo, isOpenEmbedding_inlPt.isOpenMap _ hVo,
      ⟨(x₁, t₁), h1U, rfl⟩, ⟨(x₂, t₂), h2V, rfl⟩,
      disjoint_image_of_injective inlPt_injective hUV⟩
  · by_cases hEq : projBase hCH x₁ = c₂
    · have htpos : 0 < (t₁ : ℝ) := t₁.property.1
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < (t₁ : ℝ) / 2 by linarith)
      let U : Set (Space hCH) :=
        inlPt '' (nhdBase hCH x₁ 0 ×ˢ {s : Set.Ioc (0 : ℝ) 1 | (t₁ : ℝ) / 2 < (s : ℝ)})
      have hUo : IsOpen U := isOpenEmbedding_inlPt.isOpenMap _
        ((isOpen_nhdBase hCH x₁ 0).prod (isOpen_lt continuous_const continuous_subtypeVal))
      refine ⟨U, remNhd hCH c₂ k, hUo, isOpen_remNhd hCH c₂ k,
        ⟨(x₁, t₁), ⟨mem_nhdBase_self hCH x₁ 0, by change (t₁ : ℝ) / 2 < (t₁ : ℝ); linarith⟩, rfl⟩,
        mem_remNhd_self hCH c₂ k, Set.disjoint_left.2 ?_⟩
      rintro z ⟨⟨w, s⟩, ⟨hwN, hsgt⟩, rfl⟩ hzV
      rcases hzV with ⟨d, -, hne'⟩ | ⟨p, ⟨_, hsub⟩, hpeq⟩
      · exact inlPt_ne_inrPt (w, s) d hne'.symm
      · have hEq' := inlPt_injective hpeq
        cases hEq'
        have hwsub : w ∈ subtract hCH c₂ := by
          rw [← hEq, subtract_eq_nhdBase]; exact hwN
        have hslt : (s : ℝ) < combRad k := hsub hwsub
        have hgt : (t₁ : ℝ) / 2 < (s : ℝ) := hsgt
        unfold combRad at hslt
        linarith
    · obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hEq
      exact ⟨proj hCH ⁻¹' U, proj hCH ⁻¹' V,
        hUo.preimage (continuous_proj hCH), hVo.preimage (continuous_proj hCH),
        h1U, h2V, hUV.preimage _⟩
  · by_cases hEq : projBase hCH x₂ = c₁
    · have htpos : 0 < (t₂ : ℝ) := t₂.property.1
      obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < (t₂ : ℝ) / 2 by linarith)
      let V : Set (Space hCH) :=
        inlPt '' (nhdBase hCH x₂ 0 ×ˢ {s : Set.Ioc (0 : ℝ) 1 | (t₂ : ℝ) / 2 < (s : ℝ)})
      have hVo : IsOpen V := isOpenEmbedding_inlPt.isOpenMap _
        ((isOpen_nhdBase hCH x₂ 0).prod (isOpen_lt continuous_const continuous_subtypeVal))
      refine ⟨remNhd hCH c₁ k, V, isOpen_remNhd hCH c₁ k, hVo,
        mem_remNhd_self hCH c₁ k,
        ⟨(x₂, t₂), ⟨mem_nhdBase_self hCH x₂ 0, by change (t₂ : ℝ) / 2 < (t₂ : ℝ); linarith⟩, rfl⟩,
        Set.disjoint_right.2 ?_⟩
      rintro z ⟨⟨w, s⟩, ⟨hwN, hsgt⟩, rfl⟩ hzU
      rcases hzU with ⟨d, -, hne'⟩ | ⟨p, ⟨_, hsub⟩, hpeq⟩
      · exact inlPt_ne_inrPt (w, s) d hne'.symm
      · have hEq' := inlPt_injective hpeq
        cases hEq'
        have hwsub : w ∈ subtract hCH c₁ := by
          rw [← hEq, subtract_eq_nhdBase]; exact hwN
        have hslt : (s : ℝ) < combRad k := hsub hwsub
        have hgt : (t₂ : ℝ) / 2 < (s : ℝ) := hsgt
        unfold combRad at hslt
        linarith
    · obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation (Ne.symm hEq)
      exact ⟨proj hCH ⁻¹' U, proj hCH ⁻¹' V,
        hUo.preimage (continuous_proj hCH), hVo.preimage (continuous_proj hCH),
        h1U, h2V, hUV.preimage _⟩
  · have hc : c₁ ≠ c₂ := fun h ↦ hne (congrArg inrPt h)
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ := t2_separation hc
    exact ⟨proj hCH ⁻¹' U, proj hCH ⁻¹' V,
      hUo.preimage (continuous_proj hCH), hVo.preimage (continuous_proj hCH),
      h1U, h2V, hUV.preimage _⟩

/-- `LuzinCombCompact.Space hCH` is Hausdorff. -/
theorem t2Space : T2Space (Space hCH) := instT2Space

/-- Closed upper tail `{t : (0, 1] | ε ≤ t}` is compact in `(0, 1]` whenever `0 < ε`. -/
private theorem isCompact_upperTail {ε : ℝ} (hε : 0 < ε) :
    IsCompact {t : Set.Ioc (0 : ℝ) 1 | ε ≤ (t : ℝ)} := by
  have hEq : Subtype.val '' {t : Set.Ioc (0 : ℝ) 1 | ε ≤ (t : ℝ)} = Set.Icc ε 1 := by
    ext r
    simp only [mem_image, mem_ofPred_eq, Subtype.exists, mem_Ioc, mem_Icc]
    constructor
    · rintro ⟨s, ⟨_, hs1⟩, hεs, rfl⟩; exact ⟨hεs, hs1⟩
    · rintro ⟨hεr, hr1⟩; exact ⟨r, ⟨lt_of_lt_of_le hε hεr, hr1⟩, hεr, rfl⟩
  rw [IsEmbedding.subtypeVal.isCompact_iff, hEq]
  exact isCompact_Icc

/-- `LuzinCombCompact.Space hCH` is compact. -/
instance instCompactSpace : CompactSpace (Space hCH) := by
  classical
  rw [← isCompact_univ_iff, isCompact_iff_finite_subcover]
  intro ι U hUo hcov
  have hpick : ∀ c : unitInterval, ∃ (i : ι) (k : ℕ), remNhd hCH c k ⊆ U i := fun c ↦ by
    obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (inrPt c)))
    obtain ⟨k, hk⟩ := (hUo i).2 c hi
    exact ⟨i, k, hk⟩
  choose ic kc hkc using hpick
  obtain ⟨F, hF⟩ := isCompact_univ.elim_finite_subcover
    (fun c : unitInterval ↦ Metric.ball c (combRad (kc c)))
    (fun _ ↦ Metric.isOpen_ball)
    (fun c _ ↦ mem_iUnion.2 ⟨c, Metric.mem_ball_self (combRad_pos (kc c))⟩)
  let K : Set (Space hCH) :=
    ⋃ c ∈ F, inlPt '' (subtract hCH c ×ˢ {t : Set.Ioc (0 : ℝ) 1 | combRad (kc c) ≤ (t : ℝ)})
  have hKcomp : IsCompact K :=
    (Finset.finite_toSet F).isCompact_biUnion fun c _ ↦
      ((isCompact_subtract hCH c).prod (isCompact_upperTail (combRad_pos (kc c)))).image
        isOpenEmbedding_inlPt.continuous
  obtain ⟨G, hG⟩ := hKcomp.elim_finite_subcover U hUo (fun z _ ↦ hcov (mem_univ z))
  refine ⟨F.image ic ∪ G, fun z _ ↦ ?_⟩
  rcases z with ⟨⟨x, t⟩ | d⟩
  · obtain ⟨c, hcF, hxc⟩ := mem_iUnion₂.1 (hF (mem_univ (projBase hCH x)))
    by_cases hcond : x ∈ subtract hCH c ∧ combRad (kc c) ≤ (t : ℝ)
    · have hzK : inlPt (x, t) ∈ K :=
        mem_iUnion₂.2 ⟨c, hcF, ⟨(x, t), ⟨hcond.1, hcond.2⟩, rfl⟩⟩
      obtain ⟨i, hiG, hzi⟩ := mem_iUnion₂.1 (hG hzK)
      exact mem_iUnion₂.2 ⟨i, Finset.mem_union_right _ hiG, hzi⟩
    · refine mem_iUnion₂.2 ⟨ic c, Finset.mem_union_left _ (Finset.mem_image_of_mem ic hcF), ?_⟩
      refine hkc c (Or.inr ⟨(x, t), ⟨hxc, fun hxs ↦ ?_⟩, rfl⟩)
      by_contra hnotlt
      exact hcond ⟨hxs, not_lt.1 hnotlt⟩
  · obtain ⟨c, hcF, hdc⟩ := mem_iUnion₂.1 (hF (mem_univ d))
    refine mem_iUnion₂.2 ⟨ic c, Finset.mem_union_left _ (Finset.mem_image_of_mem ic hcF), ?_⟩
    exact hkc c (Or.inl ⟨d, hdc, rfl⟩)

/-- `LuzinCombCompact.Space hCH` is compact. -/
theorem compactSpace : CompactSpace (Space hCH) := instCompactSpace

/-- `LuzinCombCompact.Space hCH` is preconnected. -/
theorem preconnectedSpace : PreconnectedSpace (Space hCH) := by
  have hbase_conn : IsPreconnected (inrPt '' (Set.univ : Set unitInterval) : Set (Space hCH)) :=
    isPreconnected_univ.image _ (isEmbedding_inrPt (hCH := hCH)).continuous.continuousOn
  have hIoc_conn : IsPreconnected (Set.univ : Set (Set.Ioc (0 : ℝ) 1)) := by
    have : PreconnectedSpace (Set.Ioc (0 : ℝ) 1) :=
      isPreconnected_iff_preconnectedSpace.1 isPreconnected_Ioc
    exact isPreconnected_univ
  let tooth (x : Base hCH) : Set (Space hCH) :=
    insert (inrPt (projBase hCH x))
      ((fun t : Set.Ioc (0 : ℝ) 1 ↦ inlPt (x, t)) '' Set.univ)
  have htooth_conn : ∀ x : Base hCH, IsPreconnected (tooth x) := by
    intro x
    let S : Set (Space hCH) := (fun t : Set.Ioc (0 : ℝ) 1 ↦ inlPt (x, t)) '' Set.univ
    have hcont : Continuous (fun t : Set.Ioc (0 : ℝ) 1 ↦ inlPt (hCH := hCH) (x, t)) :=
      isOpenEmbedding_inlPt.continuous.comp (continuous_const.prodMk continuous_id)
    have hSconn : IsPreconnected S := hIoc_conn.image _ hcont.continuousOn
    refine hSconn.subset_closure (subset_insert _ _) ?_
    refine insert_subset ?_ subset_closure
    rw [mem_closure_iff_nhds_basis (nhds_hasBasis_remNhd hCH (projBase hCH x))]
    intro k _
    have hrpos : 0 < combRad k := combRad_pos k
    have hrle : combRad k ≤ 1 := by
      unfold combRad
      exact div_le_one_of_le₀ (by linarith [Nat.cast_nonneg (α := ℝ) k]) (by positivity)
    let t₀ : Set.Ioc (0 : ℝ) 1 := ⟨combRad k / 2, by linarith, by linarith⟩
    refine ⟨inlPt (x, t₀), ⟨t₀, mem_univ _, rfl⟩, Or.inr ⟨(x, t₀), ?_, rfl⟩⟩
    exact ⟨Metric.mem_ball_self hrpos, fun _ ↦ by change combRad k / 2 < combRad k; linarith⟩
  let piece (x : Base hCH) : Set (Space hCH) :=
    (inrPt '' (Set.univ : Set unitInterval)) ∪ tooth x
  have hpiece_conn : ∀ x : Base hCH, IsPreconnected (piece x) := fun x ↦
    hbase_conn.union (inrPt (projBase hCH x)) ⟨projBase hCH x, mem_univ _, rfl⟩ (Or.inl rfl)
      (htooth_conn x)
  refine ⟨?_⟩
  have huniv : (Set.univ : Set (Space hCH)) = ⋃ x : Base hCH, piece x := by
    ext z
    simp only [mem_univ, mem_iUnion, true_iff]
    rcases z with ⟨⟨x, t⟩ | c⟩
    · exact ⟨x, Or.inr (Or.inr ⟨t, mem_univ _, rfl⟩)⟩
    · exact ⟨⟨Classical.arbitrary OmegaOne⟩, Or.inl ⟨c, mem_univ _, rfl⟩⟩
  rw [huniv]
  exact isPreconnected_iUnion
    ⟨inrPt (0 : unitInterval), mem_iInter.2 fun _ ↦ Or.inl ⟨0, mem_univ _, rfl⟩⟩ hpiece_conn

/-- `LuzinCombCompact.Space hCH` is hereditarily separable. -/
instance instHereditarilySeparableSpace : HereditarilySeparableSpace (Space hCH) := by
  refine ⟨fun S ↦ ?_⟩
  have : HereditarilySeparableSpace (Base hCH) := hereditarilySeparableSpace_base hCH
  have hX : HereditarilySeparableSpace (Base hCH × Set.Ioc (0 : ℝ) 1) :=
    CompactHausdorff.product_hereditarilySeparable_of_secondCountable_right
  have : SeparableSpace (inlPt ⁻¹' S : Set (Base hCH × Set.Ioc (0 : ℝ) 1)) := hX.out _
  have : SeparableSpace (inrPt ⁻¹' S : Set unitInterval) := inferInstance
  obtain ⟨D₁, hD₁c, hD₁d⟩ :=
    exists_countable_dense (inlPt ⁻¹' S : Set (Base hCH × Set.Ioc (0 : ℝ) 1))
  obtain ⟨D₂, hD₂c, hD₂d⟩ := exists_countable_dense (inrPt ⁻¹' S : Set unitInterval)
  let D : Set (Space hCH) :=
    ((fun p : (inlPt ⁻¹' S : Set (Base hCH × Set.Ioc (0 : ℝ) 1)) ↦ inlPt p.val) '' D₁) ∪
      ((fun q : (inrPt ⁻¹' S : Set unitInterval) ↦ inrPt q.val) '' D₂)
  have hDc : D.Countable := (hD₁c.image _).union (hD₂c.image _)
  refine ⟨⟨Subtype.val ⁻¹' D, hDc.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_inter_open]
  intro U hUo ⟨⟨z, hzS⟩, hzU⟩
  obtain ⟨V, hVo, rfl⟩ := isOpen_induced_iff.1 hUo
  rcases z with ⟨p | c⟩
  · have hV1 : IsOpen (Subtype.val ⁻¹' (inlPt ⁻¹' V) :
        Set (inlPt ⁻¹' S : Set (Base hCH × Set.Ioc (0 : ℝ) 1))) :=
      (hVo.preimage isOpenEmbedding_inlPt.continuous).preimage continuous_subtypeVal
    obtain ⟨q, hqV, hqD⟩ := dense_iff_inter_open.1 hD₁d _ hV1 ⟨⟨p, hzS⟩, hzU⟩
    exact ⟨⟨inlPt q.val, q.property⟩, hqV, Or.inl ⟨q, hqD, rfl⟩⟩
  · have hV2 : IsOpen (Subtype.val ⁻¹' (inrPt ⁻¹' V) :
        Set (inrPt ⁻¹' S : Set unitInterval)) :=
      (hVo.preimage isEmbedding_inrPt.continuous).preimage continuous_subtypeVal
    obtain ⟨q, hqV, hqD⟩ := dense_iff_inter_open.1 hD₂d _ hV2 ⟨⟨c, hzS⟩, hzU⟩
    exact ⟨⟨inrPt q.val, q.property⟩, hqV, Or.inr ⟨q, hqD, rfl⟩⟩

/-- `LuzinCombCompact.Space hCH` is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace (Space hCH) :=
  instHereditarilySeparableSpace

/-- `LuzinCombCompact.Space hCH` is separable. -/
instance instSeparableSpace : SeparableSpace (Space hCH) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `LuzinCombCompact.Space hCH` is separable. -/
theorem separableSpace : SeparableSpace (Space hCH) := instSeparableSpace

/-- `LuzinCombCompact.Space hCH` satisfies the countable chain condition. -/
theorem ccc :
    ∀ S : Set (Set (Space hCH)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  countableChainCondition_of_separableSpace

/-- `LuzinCombCompact.Space hCH` has cardinality at most the continuum. -/
theorem cardinalityAtMostContinuum : CardinalityAtMostContinuum (Space hCH) :=
  CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- `LuzinCombCompact.Space hCH` has weight at most the continuum. -/
instance instWeightAtMostContinuum : WeightAtMostContinuum (Space hCH) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum (hCH := hCH))

/-- `LuzinCombCompact.Space hCH` has weight at most the continuum. -/
theorem weightAtMostContinuum : WeightAtMostContinuum (Space hCH) :=
  instWeightAtMostContinuum

/-- `LuzinCombCompact.Space hCH` is nontrivial. -/
theorem nontrivial : Nontrivial (Space hCH) :=
  ⟨⟨inlPt (⟨Classical.arbitrary OmegaOne⟩, ⟨1, by norm_num, le_rfl⟩),
    inrPt (0 : unitInterval), inlPt_ne_inrPt _ _⟩⟩

/-- `LuzinCombCompact.Space hCH` is nonempty. -/
theorem nonempty : Nonempty (Space hCH) := ⟨inrPt (0 : unitInterval)⟩

/-! ### Complete normality (`T₅`) of `LuzinCombCompact.Space hCH` -/

/-- Two sets are separated by disjoint open neighbourhoods. -/
private def OpenSeparated {X : Type*} [TopologicalSpace X] (A B : Set X) : Prop :=
  ∃ U V : Set X, IsOpen U ∧ IsOpen V ∧ A ⊆ U ∧ B ⊆ V ∧ Disjoint U V

private theorem openSeparated_symm {X : Type*} [TopologicalSpace X] {A B : Set X}
    (h : OpenSeparated A B) : OpenSeparated B A := by
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := h
  exact ⟨V, U, hVo, hUo, hBV, hAU, hUV.symm⟩

private theorem openSeparated_union {X : Type*} [TopologicalSpace X] {A₀ A₁ B₀ B₁ : Set X}
    (h00 : OpenSeparated A₀ B₀) (h11 : OpenSeparated A₁ B₁)
    (h10 : OpenSeparated A₁ B₀) (h01 : OpenSeparated A₀ B₁) :
    OpenSeparated (A₀ ∪ A₁) (B₀ ∪ B₁) := by
  obtain ⟨U00, V00, hU00, hV00, hA00, hB00, hD00⟩ := h00
  obtain ⟨U11, V11, hU11, hV11, hA11, hB11, hD11⟩ := h11
  obtain ⟨U10, V10, hU10, hV10, hA10, hB10, hD10⟩ := h10
  obtain ⟨U01, V01, hU01, hV01, hA01, hB01, hD01⟩ := h01
  refine ⟨(U00 ∩ U01) ∪ (U10 ∩ U11), (V00 ∩ V10) ∪ (V01 ∩ V11),
    (hU00.inter hU01).union (hU10.inter hU11),
    (hV00.inter hV10).union (hV01.inter hV11),
    union_subset ((subset_inter hA00 hA01).trans subset_union_left)
      ((subset_inter hA10 hA11).trans subset_union_right),
    union_subset ((subset_inter hB00 hB10).trans subset_union_left)
      ((subset_inter hB01 hB11).trans subset_union_right), ?_⟩
  rw [disjoint_union_left, disjoint_union_right, disjoint_union_right]
  exact ⟨⟨hD00.mono inter_subset_left inter_subset_left,
      hD01.mono inter_subset_right inter_subset_left⟩,
    ⟨hD10.mono inter_subset_left inter_subset_right,
      hD11.mono inter_subset_right inter_subset_right⟩⟩

/-- Pair `(A₀, B₀)`: separated subsets of `range inrPt` are separated via `proj`. -/
private theorem openSeparated_inr_inr (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₀ B₀ : Set (Space hCH)} (hA₀ : A₀ ⊆ range inrPt) (hB₀ : B₀ ⊆ range inrPt)
    (hAB : Disjoint (closure A₀) B₀) (hBA : Disjoint A₀ (closure B₀)) :
    OpenSeparated A₀ B₀ := by
  let S : Set unitInterval := inrPt ⁻¹' A₀
  let T : Set unitInterval := inrPt ⁻¹' B₀
  have hST : Disjoint (closure S) T := by
    rw [Set.disjoint_left]
    intro c hcS hcT
    have hcl : inrPt (hCH := hCH) c ∈ closure A₀ := by
      have h1 : inrPt (hCH := hCH) c ∈ inrPt (hCH := hCH) '' closure S := ⟨c, hcS, rfl⟩
      have h2 := image_closure_subset_closure_image (isEmbedding_inrPt (hCH := hCH)).continuous h1
      exact closure_mono (image_preimage_subset (inrPt (hCH := hCH)) A₀) h2
    exact Set.disjoint_left.1 hAB hcl hcT
  have hTS : Disjoint S (closure T) := by
    rw [Set.disjoint_left]
    intro c hcS hcT
    have hcl : inrPt (hCH := hCH) c ∈ closure B₀ := by
      have h1 : inrPt (hCH := hCH) c ∈ inrPt (hCH := hCH) '' closure T := ⟨c, hcT, rfl⟩
      have h2 := image_closure_subset_closure_image (isEmbedding_inrPt (hCH := hCH)).continuous h1
      exact closure_mono (image_preimage_subset (inrPt (hCH := hCH)) B₀) h2
    exact Set.disjoint_left.1 hBA hcS hcl
  obtain ⟨U₀, hU₀, V₀, hV₀, hD₀⟩ :=
    Filter.disjoint_iff.1 (CompletelyNormalSpace.completely_normal hST hTS)
  obtain ⟨U, hUo, hSU, hUU₀⟩ := mem_nhdsSet_iff_exists.1 hU₀
  obtain ⟨V, hVo, hTV, hVV₀⟩ := mem_nhdsSet_iff_exists.1 hV₀
  refine ⟨proj hCH ⁻¹' U, proj hCH ⁻¹' V,
    hUo.preimage (continuous_proj hCH), hVo.preimage (continuous_proj hCH), ?_, ?_,
    (hD₀.mono hUU₀ hVV₀).preimage (proj hCH)⟩
  · intro z hzA
    obtain ⟨c, rfl⟩ := hA₀ hzA
    exact hSU hzA
  · intro z hzB
    obtain ⟨c, rfl⟩ := hB₀ hzB
    exact hTV hzB

/-- Pair `(A₁, B₁)`: separated subsets of `range inlPt` are separated directly inside the open
perfectly normal subspace `Base hCH × (0, 1]`. -/
private theorem openSeparated_inl_inl (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₁ B₁ : Set (Space hCH)} (hA₁ : A₁ ⊆ range inlPt) (hB₁ : B₁ ⊆ range inlPt)
    (hAB : Disjoint (closure A₁) B₁) (hBA : Disjoint A₁ (closure B₁)) :
    OpenSeparated A₁ B₁ := by
  have : PerfectlyNormalSpace (Base hCH) := perfectlyNormalSpace_base hCH
  have : PerfectlyNormalSpace (Base hCH × Set.Ioc (0 : ℝ) 1) := perfectlyNormalSpace_prod_Ioc
  let A' : Set (Base hCH × Set.Ioc (0 : ℝ) 1) := inlPt ⁻¹' A₁
  let B' : Set (Base hCH × Set.Ioc (0 : ℝ) 1) := inlPt ⁻¹' B₁
  have hAeq : inlPt '' A' = A₁ := image_preimage_eq_iff.2 hA₁
  have hBeq : inlPt '' B' = B₁ := image_preimage_eq_iff.2 hB₁
  have hAB' : Disjoint (closure A') B' := by
    rw [Set.disjoint_left]
    intro p hpA hpB
    have hcl : inlPt (hCH := hCH) p ∈ closure A₁ := by
      have h1 := image_closure_subset_closure_image
        (isOpenEmbedding_inlPt (hCH := hCH)).continuous ⟨p, hpA, rfl⟩
      rwa [hAeq] at h1
    exact Set.disjoint_left.1 hAB hcl hpB
  have hBA' : Disjoint A' (closure B') := by
    rw [Set.disjoint_left]
    intro p hpA hpB
    have hcl : inlPt (hCH := hCH) p ∈ closure B₁ := by
      have h1 := image_closure_subset_closure_image
        (isOpenEmbedding_inlPt (hCH := hCH)).continuous ⟨p, hpB, rfl⟩
      rwa [hBeq] at h1
    exact Set.disjoint_left.1 hBA hpA hcl
  obtain ⟨U', V', hUo', hVo', hAU', hBV', hUV'⟩ :=
    separatedNhds_iff_disjoint.2 (CompletelyNormalSpace.completely_normal hAB' hBA')
  refine ⟨inlPt '' U', inlPt '' V',
    isOpenEmbedding_inlPt.isOpenMap _ hUo', isOpenEmbedding_inlPt.isOpenMap _ hVo',
    hAeq ▸ image_mono hAU', hBeq ▸ image_mono hBV',
    disjoint_image_of_injective inlPt_injective hUV'⟩

/-- For any compact open `S ⊆ Base hCH` and `n : ℕ`, the open cylinder slice
`inlPt '' (S ×ˢ {t | 1 / (n + 2) < t})` has closure contained in `range inlPt`. -/
private theorem closure_openSlice_subset_range_inlPt
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {S : Set (Base hCH)} (hScomp : IsCompact S) (n : ℕ) :
    closure (inlPt '' (S ×ˢ {t : Set.Ioc (0 : ℝ) 1 | 1 / ((n : ℝ) + 2) < (t : ℝ)})) ⊆
      range (inlPt (hCH := hCH)) := by
  let K : Set (Space hCH) :=
    inlPt '' (S ×ˢ {t : Set.Ioc (0 : ℝ) 1 | 1 / ((n : ℝ) + 2) ≤ (t : ℝ)})
  have hKcomp : IsCompact K :=
    (hScomp.prod (isCompact_upperTail (show (0 : ℝ) < 1 / ((n : ℝ) + 2) by positivity))).image
      isOpenEmbedding_inlPt.continuous
  have hsub : inlPt '' (S ×ˢ {t : Set.Ioc (0 : ℝ) 1 | 1 / ((n : ℝ) + 2) < (t : ℝ)}) ⊆ K :=
    image_mono (prod_mono Subset.rfl fun _ ht ↦
      le_of_lt (show 1 / ((n : ℝ) + 2) < _ from ht))
  exact (closure_minimal hsub hKcomp.isClosed).trans (image_subset_range _ _)

/-- Helper for `(A₁, B₀)` separation: given `A₁ ⊆ range inlPt` and `B₀ ⊆ range inrPt` with
`Disjoint (closure A₁) B₀`, there is a closed `F₀ ⊆ unitInterval` containing `proj '' A₁` whose
intersection with `inrPt ⁻¹' B₀` is countable. -/
private theorem exists_closed_proj_cover_countable_inter
    (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₁ B₀ : Set (Space hCH)} (hA₁ : A₁ ⊆ range inlPt)
    (hAB : Disjoint (closure A₁) B₀) (hAn : (inlPt ⁻¹' A₁ : Set _).Nonempty) :
    ∃ F₀ : Set unitInterval, IsClosed F₀ ∧
      projBase hCH '' (Prod.fst '' (inlPt ⁻¹' A₁ : Set _)) ⊆ F₀ ∧
      ((inrPt ⁻¹' B₀ : Set unitInterval) ∩ F₀).Countable := by
  classical
  let A' : Set (Base hCH × Set.Ioc (0 : ℝ) 1) := inlPt ⁻¹' A₁
  let B' : Set unitInterval := inrPt ⁻¹' B₀
  have hAeq : inlPt '' A' = A₁ := image_preimage_eq_iff.2 hA₁
  let S : Set (Base hCH) := Prod.fst '' A'
  have hSsep : SeparableSpace S := (hereditarilySeparableSpace_base hCH).out S
  obtain ⟨E₀, hE₀c, hE₀d⟩ := exists_countable_dense S
  let E : Set (Base hCH) := Subtype.val '' E₀
  have hEc : E.Countable := hE₀c.image Subtype.val
  have hES : E ⊆ S := by rintro _ ⟨a, -, rfl⟩; exact a.property
  have hS_sub_clE : S ⊆ closure E := by
    intro a ha
    rw [mem_closure_iff]
    intro U hUo haU
    obtain ⟨e, heU, heE⟩ := dense_iff_inter_open.1 hE₀d (Subtype.val ⁻¹' U)
      (hUo.preimage continuous_subtypeVal) ⟨⟨a, ha⟩, haU⟩
    exact ⟨e.val, heU, ⟨e, heE, rfl⟩⟩
  have hEn : E.Nonempty := by
    obtain ⟨p, hp⟩ := hAn
    by_contra hEmp
    rw [Set.not_nonempty_iff_eq_empty] at hEmp
    have hcl := hS_sub_clE ⟨p, hp, rfl⟩
    rw [hEmp, closure_empty] at hcl
    exact hcl
  let F₀ : Set unitInterval := closure (projBase hCH '' E)
  have hS_img_F₀ : projBase hCH '' S ⊆ F₀ :=
    (image_mono hS_sub_clE).trans (image_closure_subset_closure_image (continuous_projBase hCH))
  let E_idx : Set OmegaOne := Base.idx '' E
  obtain ⟨γ, hγ⟩ := exists_guess hCH (hEc.image Base.idx) (hEn.image Base.idx)
  obtain ⟨β, hβ⟩ := exists_bound_of_countable (hEc.image Base.idx)
  let δ : OmegaOne := max γ β
  have hBF_sub : B' ∩ F₀ ⊆ luzinMap hCH '' Iio δ := by
    rintro c ⟨hcB, hcF⟩
    by_cases hcr : c ∈ range (projBase hCH)
    · obtain ⟨⟨α⟩, rfl⟩ := hcr
      refine ⟨α, ?_, rfl⟩
      by_contra hge
      have hδα : δ ≤ α := not_lt.1 (fun hlt ↦ hge (mem_Iio.2 hlt))
      have hγα : γ ≤ α := (le_max_left γ β).trans hδα
      have hβα : β ≤ α := (le_max_right γ β).trans hδα
      have hEq : guess hCH γ ∩ Iio α = E_idx := by
        rw [hγ, inter_eq_left]
        exact hβ.trans (Iio_subset_Iio hβα)
      have hImgEq : luzinMap hCH '' (guess hCH γ ∩ Iio α) = projBase hCH '' E := by
        rw [hEq]; ext d; simp only [mem_image, exists_exists_and_eq_and, projBase, E_idx]
      have hcl : luzinMap hCH α ∈ closure (luzinMap hCH '' (guess hCH γ ∩ Iio α)) := by
        rwa [hImgEq]
      have hInCl : inrPt (projBase hCH ⟨α⟩) ∈ closure A₁ := by
        rw [mem_closure_iff_nhds_basis (nhds_hasBasis_remNhd hCH (projBase hCH ⟨α⟩))]
        intro k _
        obtain ⟨q, hqR, hqBall, hqNot⟩ := (two_sided_hit hCH hγα hcl (2 * k + 1)).2
        obtain ⟨e, heE, rfl⟩ : q ∈ E_idx := hEq ▸ hqR
        obtain ⟨⟨e', t⟩, hetA', he'eq⟩ := hES heE
        dsimp only at he'eq
        subst he'eq
        have hball : projBase hCH e' ∈ Metric.ball (projBase hCH ⟨α⟩) (combRad k) := by
          have hradEq : (2 : ℝ) / (((2 * k + 1 : ℕ) : ℝ) + 1) = combRad k := by
            unfold combRad
            push_cast
            have hk1 : (k : ℝ) + 1 ≠ 0 := by positivity
            have hk2 : (2 : ℝ) * (k : ℝ) + 1 + 1 ≠ 0 := by positivity
            field_simp
            ring
          rwa [hradEq] at hqBall
        refine ⟨inlPt (e', t), hAeq ▸ mem_image_of_mem inlPt hetA',
          Or.inr ⟨(e', t), ⟨hball, fun hsub ↦ ?_⟩, rfl⟩⟩
        rw [subtract_eq_nhdBase] at hsub
        obtain ⟨η, hη, heq⟩ := hsub
        have hηe : η = e'.idx := congrArg Base.idx heq
        exact False.elim (hqNot (hηe ▸ hη))
      exact Set.disjoint_left.1 hAB hInCl hcB
    · exfalso
      have hInCl : inrPt c ∈ closure A₁ := by
        rw [mem_closure_iff_nhds_basis (nhds_hasBasis_remNhd hCH c)]
        intro k _
        obtain ⟨_, hball, e, heE, rfl⟩ := mem_closure_iff.1 hcF (Metric.ball c (combRad k))
          Metric.isOpen_ball (Metric.mem_ball_self (combRad_pos k))
        obtain ⟨⟨e', t⟩, hetA', he'eq⟩ := hES heE
        dsimp only at he'eq
        subst he'eq
        refine ⟨inlPt (e', t), hAeq ▸ mem_image_of_mem inlPt hetA',
          Or.inr ⟨(e', t), ⟨hball, fun hsub ↦ ?_⟩, rfl⟩⟩
        rw [subtract_eq_empty hCH hcr] at hsub
        exact False.elim hsub
      exact Set.disjoint_left.1 hAB hInCl hcB
  exact ⟨F₀, isClosed_closure, hS_img_F₀, ((OmegaOne.countable_Iio δ).image _).mono hBF_sub⟩

/-- Cross pair `(A₁, B₀)`: separated subsets with `A₁ ⊆ range inlPt` and `B₀ ⊆ range inrPt` are
separated by disjoint open sets (using the `q`-side diagonalization, Luzin property, and
compactness of truncated slices). -/
private theorem openSeparated_inl_inr (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1)
    {A₁ B₀ : Set (Space hCH)} (hA₁ : A₁ ⊆ range inlPt) (hB₀ : B₀ ⊆ range inrPt)
    (hAB : Disjoint (closure A₁) B₀) :
    OpenSeparated A₁ B₀ := by
  classical
  let A' : Set (Base hCH × Set.Ioc (0 : ℝ) 1) := inlPt ⁻¹' A₁
  let B' : Set unitInterval := inrPt ⁻¹' B₀
  have hAeq : inlPt '' A' = A₁ := image_preimage_eq_iff.2 hA₁
  have hBeq : inrPt '' B' = B₀ := image_preimage_eq_iff.2 hB₀
  rcases A'.eq_empty_or_nonempty with hAemp | hAn
  · have hA₁emp : A₁ = ∅ := by rw [← hAeq, hAemp, image_empty]
    subst hA₁emp
    exact ⟨∅, univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
  obtain ⟨F₀, hF₀cl, hS_img_F₀, hBF_cnt⟩ :=
    exists_closed_proj_cover_countable_inter hCH hA₁ hAB hAn
  -- Step 2: for each `c ∈ B' ∩ F₀`, choose `nc c` with `Disjoint (closure (remNhd c (nc c))) A₁`.
  have hpick : ∀ c : (B' ∩ F₀ : Set unitInterval),
      ∃ k : ℕ, Disjoint (closure (remNhd hCH c.val k)) A₁ := by
    intro c
    have hcNot : inrPt c.val ∉ closure A₁ := fun hcl ↦ Set.disjoint_left.1 hAB hcl c.property.1
    obtain ⟨K, hKnhds, hKc, hKA⟩ :=
      exists_mem_nhds_isClosed_subset (isClosed_closure.isOpen_compl.mem_nhds hcNot)
    obtain ⟨k, -, hk⟩ := (nhds_hasBasis_remNhd hCH c.val).mem_iff.1 hKnhds
    refine ⟨k, Set.disjoint_left.2 fun z hzcl hzA ↦ ?_⟩
    exact hKA (closure_minimal hk hKc hzcl) (subset_closure hzA)
  choose nc hnc using hpick
  -- Step 3: countable open cover `𝒱` of `B₀` whose closures avoid `A₁`.
  obtain ⟨𝒞₁, h𝒞₁c, h𝒞₁o, h𝒞₁cov⟩ :=
    exists_countable_open_closure_cover_unitInterval hF₀cl.isOpen_compl
  let : Countable (B' ∩ F₀ : Set unitInterval) := hBF_cnt.to_subtype
  let 𝒱 : Set (Set (Space hCH)) :=
    insert ∅ (((fun W ↦ proj hCH ⁻¹' W) '' 𝒞₁) ∪
      range (fun c : (B' ∩ F₀ : Set unitInterval) ↦ remNhd hCH c.val (nc c)))
  have h𝒱c : 𝒱.Countable := ((h𝒞₁c.image _).union (countable_range _)).insert _
  obtain ⟨V, hVeq⟩ := h𝒱c.exists_eq_range (insert_nonempty _ _)
  have hVo : ∀ n, IsOpen (V n) := fun n ↦ by
    have hmem : V n ∈ 𝒱 := hVeq ▸ mem_range_self n
    rcases hmem with hEmp | (⟨W, hW, hEq⟩ | ⟨c, hEq⟩)
    · rw [hEmp]; exact isOpen_empty
    · rw [← hEq]; exact (h𝒞₁o W hW).1.preimage (continuous_proj hCH)
    · rw [← hEq]; exact isOpen_remNhd hCH c.val (nc c)
  have hVA : ∀ n, Disjoint (closure (V n)) A₁ := fun n ↦ by
    have hmem : V n ∈ 𝒱 := hVeq ▸ mem_range_self n
    rcases hmem with hEmp | (⟨W, hW, hEq⟩ | ⟨c, hEq⟩)
    · rw [hEmp]; simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, empty_disjoint]
    · rw [← hEq, Set.disjoint_left]
      intro z hzcl hzA
      rw [← hAeq] at hzA
      obtain ⟨⟨a, t⟩, hatA', rfl⟩ := hzA
      have hclW : proj hCH (inlPt (a, t)) ∈ closure W :=
        (continuous_proj hCH).closure_preimage_subset W hzcl
      exact (h𝒞₁o W hW).2 hclW (hS_img_F₀ ⟨a, ⟨(a, t), hatA', rfl⟩, rfl⟩)
    · rw [← hEq]; exact hnc c
  have hBcov : B₀ ⊆ ⋃ n, V n := by
    intro z hzB
    rw [← hBeq] at hzB
    obtain ⟨c, hcB, rfl⟩ := hzB
    by_cases hcF : c ∈ F₀
    · have hmem : remNhd hCH c (nc ⟨c, hcB, hcF⟩) ∈ 𝒱 :=
        Or.inr (Or.inr ⟨⟨c, hcB, hcF⟩, rfl⟩)
      rw [hVeq] at hmem
      obtain ⟨n, hn⟩ := hmem
      exact mem_iUnion.2 ⟨n, hn.symm ▸ mem_remNhd_self hCH c _⟩
    · obtain ⟨W, hW, hcW⟩ := h𝒞₁cov hcF
      have hmem : proj hCH ⁻¹' W ∈ 𝒱 := Or.inr (Or.inl ⟨W, hW, rfl⟩)
      rw [hVeq] at hmem
      obtain ⟨n, hn⟩ := hmem
      exact mem_iUnion.2 ⟨n, hn.symm ▸ hcW⟩
  -- Step 4: countable open cover `𝒰` of `A₁` whose closures avoid `B₀`.
  let O : Set unitInterval := ⋃ c : (B' ∩ F₀ : Set unitInterval), Metric.ball c.val (combRad (nc c))
  have hOo : IsOpen O := isOpen_iUnion fun _ ↦ Metric.isOpen_ball
  let J : Set unitInterval := F₀ \ O
  have hJcl : IsClosed J := hF₀cl.sdiff hOo
  have hJB_disj : Disjoint J B' := by
    rw [Set.disjoint_left]
    rintro c ⟨hcF, hcNotO⟩ hcB
    exact hcNotO (mem_iUnion.2 ⟨⟨c, hcB, hcF⟩, Metric.mem_ball_self (combRad_pos _)⟩)
  let K : Set unitInterval := J \ interior J
  have hKcl : IsClosed K := hJcl.sdiff isOpen_interior
  have hKint : interior K = ∅ := by
    rw [eq_empty_iff_forall_notMem]
    intro c hc
    exact (interior_subset hc).2 (interior_mono sdiff_subset hc)
  have hKmeagre : IsMeagre K := (hKcl.isNowhereDense_iff.2 hKint).isMeagre
  have hKpre_cnt : (luzinMap hCH ⁻¹' K).Countable := countable_preimage_of_isMeagre hCH hKmeagre
  obtain ⟨𝒞₂, h𝒞₂c, h𝒞₂o, h𝒞₂cov⟩ :=
    exists_countable_open_closure_cover_unitInterval (isOpen_interior (s := J))
  let openSlice (S_base : Set (Base hCH)) (n : ℕ) : Set (Space hCH) :=
    inlPt '' (S_base ×ˢ {t : Set.Ioc (0 : ℝ) 1 | 1 / ((n : ℝ) + 2) < (t : ℝ)})
  let 𝒰₁ : Set (Set (Space hCH)) :=
    range (fun p : (B' ∩ F₀ : Set unitInterval) × ℕ ↦ openSlice (subtract hCH p.1.val) p.2)
  let 𝒰₂ : Set (Set (Space hCH)) := (fun W ↦ proj hCH ⁻¹' W) '' 𝒞₂
  let : Countable (luzinMap hCH ⁻¹' K : Set OmegaOne) := hKpre_cnt.to_subtype
  let 𝒰₃ : Set (Set (Space hCH)) :=
    range (fun p : (luzinMap hCH ⁻¹' K : Set OmegaOne) × ℕ ↦
      openSlice (nhdBase hCH ⟨p.1.val⟩ 0) p.2)
  let 𝒰 : Set (Set (Space hCH)) := insert ∅ (𝒰₁ ∪ 𝒰₂ ∪ 𝒰₃)
  have h𝒰c : 𝒰.Countable :=
    (((countable_range _).union (h𝒞₂c.image _)).union (countable_range _)).insert _
  obtain ⟨U, hUeq⟩ := h𝒰c.exists_eq_range (insert_nonempty _ _)
  have hUo : ∀ n, IsOpen (U n) := fun n ↦ by
    have hmem : U n ∈ 𝒰 := hUeq ▸ mem_range_self n
    rcases hmem with hEmp | ((⟨⟨c, m⟩, hEq⟩ | ⟨W, hW, hEq⟩) | ⟨⟨α, m⟩, hEq⟩)
    · rw [hEmp]; exact isOpen_empty
    · rw [← hEq]
      exact isOpenEmbedding_inlPt.isOpenMap _
        ((isClopen_subtract hCH c.val).isOpen.prod
          (isOpen_lt continuous_const continuous_subtypeVal))
    · rw [← hEq]; exact (h𝒞₂o W hW).1.preimage (continuous_proj hCH)
    · rw [← hEq]
      exact isOpenEmbedding_inlPt.isOpenMap _
        ((isOpen_nhdBase hCH ⟨α.val⟩ 0).prod (isOpen_lt continuous_const continuous_subtypeVal))
  have hUB : ∀ n, Disjoint (closure (U n)) B₀ := fun n ↦ by
    have hmem : U n ∈ 𝒰 := hUeq ▸ mem_range_self n
    rcases hmem with hEmp | ((⟨⟨c, m⟩, hEq⟩ | ⟨W, hW, hEq⟩) | ⟨⟨α, m⟩, hEq⟩)
    · rw [hEmp]; simp only [finite_empty, Finite.isClosed, IsClosed.closure_eq, empty_disjoint]
    · rw [← hEq, Set.disjoint_left]
      intro z hzcl hzB
      obtain ⟨p, hp⟩ :=
        closure_openSlice_subset_range_inlPt hCH (isCompact_subtract hCH c.val) m hzcl
      obtain ⟨d, hd⟩ := hB₀ hzB
      exact inlPt_ne_inrPt p d (hp.trans hd.symm)
    · rw [← hEq, Set.disjoint_left]
      intro z hzcl hzB
      rw [← hBeq] at hzB
      obtain ⟨c, hcB, rfl⟩ := hzB
      have hclW : c ∈ closure W := (continuous_proj hCH).closure_preimage_subset W hzcl
      exact Set.disjoint_left.1 hJB_disj (interior_subset ((h𝒞₂o W hW).2 hclW)) hcB
    · rw [← hEq, Set.disjoint_left]
      intro z hzcl hzB
      obtain ⟨p, hp⟩ :=
        closure_openSlice_subset_range_inlPt hCH (isCompact_nhdBase hCH ⟨α.val⟩ 0) m hzcl
      obtain ⟨d, hd⟩ := hB₀ hzB
      exact inlPt_ne_inrPt p d (hp.trans hd.symm)
  have hAcov : A₁ ⊆ ⋃ n, U n := by
    intro z hzA
    rw [← hAeq] at hzA
    obtain ⟨⟨a, t⟩, hatA', rfl⟩ := hzA
    have haF : projBase hCH a ∈ F₀ := hS_img_F₀ ⟨a, ⟨(a, t), hatA', rfl⟩, rfl⟩
    by_cases haO : projBase hCH a ∈ O
    · obtain ⟨c, hcBall⟩ := mem_iUnion.1 haO
      have haSub : a ∈ subtract hCH c.val ∧ combRad (nc c) ≤ (t : ℝ) := by
        by_contra hnot
        have hinRem : inlPt (a, t) ∈ remNhd hCH c.val (nc c) :=
          Or.inr ⟨(a, t), ⟨hcBall, fun hsub ↦ by
            by_contra hge
            exact hnot ⟨hsub, not_lt.1 hge⟩⟩, rfl⟩
        exact Set.disjoint_left.1 (hnc c) (subset_closure hinRem)
          (hAeq ▸ mem_image_of_mem inlPt hatA')
      have hlt : 1 / (((nc c : ℕ) : ℝ) + 2) < (t : ℝ) := by
        have h1 : 1 / (((nc c : ℕ) : ℝ) + 2) < combRad (nc c) := by
          unfold combRad
          exact one_div_lt_one_div_of_lt (by positivity) (by linarith)
        exact lt_of_lt_of_le h1 haSub.2
      have hmem : openSlice (subtract hCH c.val) (nc c) ∈ 𝒰 :=
        Or.inr (Or.inl (Or.inl ⟨(c, nc c), rfl⟩))
      rw [hUeq] at hmem
      obtain ⟨n, hn⟩ := hmem
      exact mem_iUnion.2 ⟨n, hn.symm ▸ ⟨(a, t), ⟨haSub.1, hlt⟩, rfl⟩⟩
    · have haJ : projBase hCH a ∈ J := ⟨haF, haO⟩
      by_cases haInt : projBase hCH a ∈ interior J
      · obtain ⟨W, hW, haW⟩ := h𝒞₂cov haInt
        have hmem : proj hCH ⁻¹' W ∈ 𝒰 := Or.inr (Or.inl (Or.inr ⟨W, hW, rfl⟩))
        rw [hUeq] at hmem
        obtain ⟨n, hn⟩ := hmem
        exact mem_iUnion.2 ⟨n, hn.symm ▸ haW⟩
      · have haK : a.idx ∈ luzinMap hCH ⁻¹' K := ⟨haJ, haInt⟩
        obtain ⟨m, hm⟩ := exists_nat_one_div_lt t.property.1
        have hlt : 1 / ((m : ℝ) + 2) < (t : ℝ) := by
          have h1 : 1 / ((m : ℝ) + 2) < 1 / ((m : ℝ) + 1) :=
            one_div_lt_one_div_of_lt (by positivity) (by linarith)
          exact h1.trans hm
        have hmem : openSlice (nhdBase hCH a 0) m ∈ 𝒰 :=
          Or.inr (Or.inr ⟨(⟨a.idx, haK⟩, m), rfl⟩)
        rw [hUeq] at hmem
        obtain ⟨n, hn⟩ := hmem
        exact mem_iUnion.2 ⟨n, hn.symm ▸ ⟨(a, t), ⟨mem_nhdBase_self hCH a 0, hlt⟩, rfl⟩⟩
  exact MrowkaQSetConstruction.separated_of_countable_open_covers hUo hVo hAcov hBcov hUB hVA

/-- `LuzinCombCompact.Space hCH` is completely normal (`T₅`). -/
instance instCompletelyNormalSpace : CompletelyNormalSpace (Space hCH) := by
  refine ⟨fun A B hAB hBA ↦ ?_⟩
  let A₀ : Set (Space hCH) := A ∩ range inrPt
  let A₁ : Set (Space hCH) := A ∩ range inlPt
  let B₀ : Set (Space hCH) := B ∩ range inrPt
  let B₁ : Set (Space hCH) := B ∩ range inlPt
  have hAeq : A = A₀ ∪ A₁ := by
    ext ⟨p | c⟩ <;> simp [A₀, A₁, inlPt, inrPt]
  have hBeq : B = B₀ ∪ B₁ := by
    ext ⟨p | c⟩ <;> simp [B₀, B₁, inlPt, inrPt]
  have h00 : OpenSeparated A₀ B₀ :=
    openSeparated_inr_inr hCH inter_subset_right inter_subset_right
      (hAB.mono (closure_mono inter_subset_left) inter_subset_left)
      (hBA.mono inter_subset_left (closure_mono inter_subset_left))
  have h11 : OpenSeparated A₁ B₁ :=
    openSeparated_inl_inl hCH inter_subset_right inter_subset_right
      (hAB.mono (closure_mono inter_subset_left) inter_subset_left)
      (hBA.mono inter_subset_left (closure_mono inter_subset_left))
  have h10 : OpenSeparated A₁ B₀ :=
    openSeparated_inl_inr hCH inter_subset_right inter_subset_right
      (hAB.mono (closure_mono inter_subset_left) inter_subset_left)
  have h01 : OpenSeparated A₀ B₁ :=
    openSeparated_symm (openSeparated_inl_inr hCH inter_subset_right inter_subset_right
      (hBA.symm.mono (closure_mono inter_subset_left) inter_subset_left))
  obtain ⟨U, V, hUo, hVo, hAU, hBV, hUV⟩ := openSeparated_union h00 h11 h10 h01
  rw [← hAeq] at hAU
  rw [← hBeq] at hBV
  exact Filter.disjoint_iff.2 ⟨U, hUo.mem_nhdsSet.2 hAU, V, hVo.mem_nhdsSet.2 hBV, hUV⟩

/-- `LuzinCombCompact.Space hCH` is completely normal (`T₅`). -/
theorem completelyNormalSpace : CompletelyNormalSpace (Space hCH) :=
  instCompletelyNormalSpace

/-! ### Negative properties of `LuzinCombCompact.Space hCH` -/

private theorem isEmbedding_baseSliceOne :
    IsEmbedding (fun x : Base hCH ↦
      inlPt (hCH := hCH) (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) := by
  have h1 : IsEmbedding (fun x : Base hCH ↦
      (x, (⟨1, by norm_num, le_rfl⟩ : Set.Ioc (0 : ℝ) 1))) := by
    refine ⟨⟨?_⟩, fun _ _ h ↦ congrArg Prod.fst h⟩
    refine le_antisymm ?_ ?_
    · rw [← continuous_iff_le_induced]
      exact continuous_id.prodMk continuous_const
    · intro U hUo
      refine ⟨U ×ˢ Set.univ, hUo.prod isOpen_univ, ?_⟩
      ext x; simp only [Ioc.mk_one, mem_univ, mk_preimage_prod_left]
  exact isOpenEmbedding_inlPt.isEmbedding.comp h1

private theorem not_hereditarilyLindelofSpace : ¬HereditarilyLindelofSpace (Space hCH) := by
  intro hHL
  let f : Base hCH → Space hCH := fun x ↦ inlPt (x, ⟨1, by norm_num, le_rfl⟩)
  have hSub : LindelofSpace (range f) := isLindelof_iff_lindelofSpace.1 (hHL.isLindelof (range f))
  exact not_lindelofSpace_base hCH
    ((Homeomorph.lindelofSpace_iff isEmbedding_baseSliceOne.toHomeomorph).2 hSub)

/-- `LuzinCombCompact.Space hCH` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace (Space hCH) := by
  intro hHP
  let f : Base hCH → Space hCH := fun x ↦ inlPt (x, ⟨1, by norm_num, le_rfl⟩)
  have : ParacompactSpace (range f) := hHP.out (range f)
  exact not_paracompactSpace_base hCH
    ((Homeomorph.paracompactSpace_iff isEmbedding_baseSliceOne.toHomeomorph).2 inferInstance)

/-- `LuzinCombCompact.Space hCH` is not perfectly normal. -/
theorem not_perfectlyNormalSpace : ¬PerfectlyNormalSpace (Space hCH) := fun _ ↦
  not_hereditarilyLindelofSpace (hCH := hCH)
    hereditarilyLindelofSpace_of_lindelofSpace_of_perfectlyNormalSpace

/-- `LuzinCombCompact.Space hCH` is not metrizable. -/
theorem not_metrizableSpace : ¬MetrizableSpace (Space hCH) := fun _ ↦
  not_perfectlyNormalSpace (hCH := hCH) inferInstance

/-- `LuzinCombCompact.Space hCH` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace : ¬ZeroDimensionalSpace (Space hCH) := fun _ ↦ by
  have : Nontrivial (Space hCH) := nontrivial
  exact not_preconnectedSpace_of_nontrivial (preconnectedSpace (hCH := hCH))

/-- `LuzinCombCompact.Space hCH` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace (Space hCH) := fun _ ↦
  not_zeroDimensionalSpace (hCH := hCH) inferInstance

/-- `LuzinCombCompact.Space hCH` is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace (Space hCH) := fun _ ↦
  not_metrizableSpace (hCH := hCH) CompactHausdorff.corsonCompact_separable_metrizable

/-- `LuzinCombCompact.Space hCH` is not dyadic. -/
theorem not_dyadicSpace : ¬DyadicSpace (Space hCH) := fun _ ↦
  not_metrizableSpace (hCH := hCH) CompactHausdorff.dyadic_completelyNormal_metrizable

end TopologyByExample.LuzinCombCompact
