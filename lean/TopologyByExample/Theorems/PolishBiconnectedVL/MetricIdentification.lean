/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishBiconnectedVL.CoanalyticInduction
public import TopologyByExample.Theorems.PolishBiconnectedVL.TestFamily
import TopologyByExample.Theorems.SparseTwin085

/-!
# The metric identification `Y → X` (Section 6)

This module formalises Section 6 of Vinicius de Oliveira Rodrigues,
*A Polish biconnected space without a dispersion point under `V = L`*.

Given the test family `(h_λ, ℓ_λ)` of Lemma 6 over `TestIndex`, we set `BaseY := TestIndex × ZSpace`
and `setA := univ ×ˢ PStar`, construct a compatible complete metric `delta ≤ 1` on `BaseY`
dominating the pullback of `ρ := min 1 distK` under `u(λ, v) = h_λ(projZ v)` and assigning
distance `1` between distinct label classes `setAd d`, and form the metric identification
`QuotX := ↥(setAᶜ) ⊕ ℕ` collapsing each `setAd d` to `Sum.inr d`.

Note: using `s_d(y) = dist_{δ₀}(y, A_d)` and `t_d(y) = dist_{δ₀}(y, A \ A_d)` ensures
`s_d(y) + t_d(y) > 0` everywhere on `Y` (since `A_d` and `A \ A_d` are disjoint closed sets),
avoiding the `0 / 0` case on `A \ A_d`. Using the `ℓ^∞` distance `vDist` on `[0, 1]^ℕ` (where at
most one coordinate is nonzero at each point) gives a direct compatible complete metric `delta ≤ 1`
without needing `ℓ^2` imports, and the quotient chain metric on `QuotX` has an exact closed form.

This file was written by Antigravity (Google DeepMind's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter MeasureTheory

namespace TopologyByExample.PolishBiconnectedVL

/-! ### Packaged data from Proposition 4 and Lemma 6 -/

/-- The combined output of Proposition 4 and Lemma 6 needed to build the Polish space `X`. -/
structure TestFamilyData where
  /-- The analytic set `M₀ ⊆ K` of Proposition 4. -/
  M₀ : Set K
  /-- `M₀` is analytic in `K`. -/
  hM₀ : AnalyticSet M₀
  /-- `M₀` contains all dyadic horizontal circles `Cantor × Dyadic`. -/
  hDyad : ∀ (x : Cantor) (q : DyadicPt),
    openChart (x, ⟨q.val, q.property.1, q.property.2.1⟩) ∈ M₀
  /-- Monochromatic admissible pair property (Proposition 4(2)). -/
  hPair : ∀ c : ℕ → Bool, ∃ J : AdmissiblePair,
    J.carrier ∩ M₀ = J.carrier ∩ D ∧
    ∃ b : Bool, ∀ r : ℕ, markedPt r ∈ J.carrier → c r = b
  /-- The jointly continuous family of embeddings `h_λ : Cantor → K`. -/
  h : TestIndex → Cantor → K
  /-- The continuous discrete label maps `ℓ_λ : ℕ → ℕ`. -/
  ℓ : TestIndex → ℕ → ℕ
  /-- Joint continuity of `(λ, x) ↦ h_λ x`. -/
  h_cont : Continuous (fun q : TestIndex × Cantor ↦ h q.1 q.2)
  /-- Continuity of each coordinate `λ ↦ ℓ_λ m`. -/
  ℓ_cont : ∀ m : ℕ, Continuous (fun lam : TestIndex ↦ ℓ lam m)
  /-- Each `h_λ` is a topological embedding. -/
  h_emb : ∀ lam : TestIndex, IsEmbedding (h lam)
  /-- Each `h_λ` maps into `M₀`. -/
  h_range : ∀ lam : TestIndex, range (h lam) ⊆ M₀
  /-- Each `h_λ` pulls `D` back to `B_0`. -/
  h_preD : ∀ lam : TestIndex, (h lam) ⁻¹' D = BSet 0
  /-- `h_λ` matches `bPt 0 m` to `markedPt (ℓ_λ m)`. -/
  h_mark : ∀ lam : TestIndex, ∀ m : ℕ, h lam (bPt 0 m) = markedPt (ℓ lam m)
  /-- Test family property (Lemma 6(2)). -/
  h_test : ∀ (F : Finset ℕ) (c : ℕ → Bool),
    (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
    {lam : TestIndex | (∀ m, ℓ lam m ∉ F) ∧
      ∀ (f : ZSpace → Bool), Continuous f → ¬(∀ m, f (ePt m) = c (ℓ lam m))}.Infinite

/-- `VidnyanszkyCoanalyticInduction` produces a `TestFamilyData` witness. -/
theorem nonempty_testFamilyData (hV : VidnyanszkyCoanalyticInduction) :
    Nonempty TestFamilyData := by
  obtain ⟨M₀, hM₀, hDyad, hMix, hPair⟩ := exists_analytic_M0 hV
  have hMix' : ∀ (F : Finset ℕ) (c : ℕ → Bool),
      (∃ m ∉ F, c m = false) → (∃ n ∉ F, c n = true) →
      ∃ k ∈ M₀, (∀ i ∈ F, k ≠ markedPt i) ∧
        k ∈ closure {x : K | ∃ m ∉ F, c m = false ∧ markedPt m = x} ∧
        k ∈ closure {x : K | ∃ n ∉ F, c n = true ∧ markedPt n = x} := fun F c h0 h1 ↦ by
    obtain ⟨k, hkM, hkF, hcl0, hcl1⟩ := hMix F c h0 h1
    refine ⟨k, hkM, hkF, ?_, ?_⟩
    · convert hcl0 using 2; ext x
      exact ⟨fun ⟨m, hmF, hcm, hx⟩ ↦ ⟨m, hmF, hcm, hx.symm⟩,
        fun ⟨m, hmF, hcm, hx⟩ ↦ ⟨m, hmF, hcm, hx.symm⟩⟩
    · convert hcl1 using 2; ext x
      exact ⟨fun ⟨n, hnF, hcn, hx⟩ ↦ ⟨n, hnF, hcn, hx.symm⟩,
        fun ⟨n, hnF, hcn, hx⟩ ↦ ⟨n, hnF, hcn, hx.symm⟩⟩
  obtain ⟨h, ℓ, h_cont, ℓ_cont, h1, h2⟩ := exists_test_family hM₀ hDyad hMix'
  exact ⟨⟨M₀, hM₀, hDyad, hPair, h, ℓ, h_cont, ℓ_cont,
    fun lam ↦ (h1 lam).1, fun lam ↦ (h1 lam).2.1,
    fun lam ↦ (h1 lam).2.2.1, fun lam ↦ (h1 lam).2.2.2, h2⟩⟩

/-! ### The base Polish space `BaseY = TestIndex × ZSpace` and the closed set `setA` -/

/-- The base zero-dimensional Polish space `Y = Λ × Z`. -/
abbrev BaseY := TestIndex × ZSpace

/-- `BaseY` is a Polish space. -/
instance instPolishSpaceBaseY : PolishSpace BaseY := ⟨⟩

/-- The closed set `A = Λ × P_* ⊂ Y` of marked points. -/
def setA : Set BaseY :=
  (univ : Set TestIndex) ×ˢ PStar

theorem isClosed_setA : IsClosed setA :=
  isClosed_univ.prod isClosed_PStar

/-- The continuous map `u : Y → K`, `u(λ, v) = h_λ(projZ v)`. -/
def uMap (data : TestFamilyData) (y : BaseY) : K :=
  data.h y.1 (projZ y.2)

theorem continuous_uMap (data : TestFamilyData) : Continuous (uMap data) :=
  data.h_cont.comp (continuous_fst.prodMk (continuous_projZ.comp continuous_snd))

theorem uMap_preimage_D (data : TestFamilyData) : uMap data ⁻¹' D = setA := by
  ext ⟨lam, v⟩
  simp only [mem_preimage, uMap, setA, mem_prod, mem_univ, true_and]
  have h1 : data.h lam (projZ v) ∈ D ↔ projZ v ∈ BSet 0 := by
    rw [← data.h_preD lam]; rfl
  rw [h1, ← projZ_preimage_B0]
  rfl

/-- The discrete label map on `BaseY`: at `(lam, ePt m) ∈ setA` it returns `data.ℓ lam m`. -/
def labelY (data : TestFamilyData) (y : BaseY) : ℕ :=
  open Classical in
  if h : y.2 ∈ PStar then data.ℓ y.1 h.choose else 0

theorem labelY_ePt (data : TestFamilyData) (lam : TestIndex) (m : ℕ) :
    labelY data (lam, ePt m) = data.ℓ lam m := by
  classical
  have hm : ePt m ∈ PStar := mem_range_self m
  simp only [labelY, hm, ↓reduceDIte]
  have hEq : hm.choose = m := ePt_injective hm.choose_spec
  rw [hEq]

theorem uMap_eq_markedPt_of_mem_setA (data : TestFamilyData) {y : BaseY} (hy : y ∈ setA) :
    uMap data y = markedPt (labelY data y) := by
  obtain ⟨m, hm⟩ := hy.2
  have hyEq : y = (y.1, ePt m) := Prod.ext rfl hm.symm
  rw [hyEq, labelY_ePt]
  exact data.h_mark y.1 m

/-- The label class `A_d = {y ∈ A | labelY y = d} ⊂ Y`. -/
def setAd (data : TestFamilyData) (d : ℕ) : Set BaseY :=
  {y ∈ setA | labelY data y = d}

theorem isClosed_setAd (data : TestFamilyData) (d : ℕ) : IsClosed (setAd data d) := by
  have hEq : setAd data d = setA ∩ uMap data ⁻¹' {markedPt d} := by
    ext y
    simp only [setAd, mem_ofPred_eq, mem_inter_iff, mem_preimage, mem_singleton_iff]
    constructor
    · rintro ⟨hyA, hlab⟩
      exact ⟨hyA, by rw [uMap_eq_markedPt_of_mem_setA data hyA, hlab]⟩
    · rintro ⟨hyA, hu⟩
      rw [uMap_eq_markedPt_of_mem_setA data hyA] at hu
      exact ⟨hyA, markedPt_injective hu⟩
  rw [hEq]
  exact isClosed_setA.inter (isClosed_singleton.preimage (continuous_uMap data))

theorem isClosed_setA_sdiff_setAd (data : TestFamilyData) (d : ℕ) :
    IsClosed (setA \ setAd data d) := by
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro y hy
  by_cases hyA : y ∈ setA
  · have hlab : labelY data y = d := by
      by_contra hne
      exact hy ⟨hyA, fun hd ↦ hne hd.2⟩
    obtain ⟨m, hm⟩ := hyA.2
    obtain ⟨Uz, hUzo, hUz_eq⟩ := isOpen_singleton_ePt_inter_PStar m
    let U : Set BaseY := ((fun lam : TestIndex ↦ data.ℓ lam m) ⁻¹' {d}) ×ˢ Uz
    have hUo : IsOpen U := ((isOpen_discrete _).preimage (data.ℓ_cont m)).prod hUzo
    have hyU : y ∈ U := by
      refine ⟨?_, ?_⟩
      · change data.ℓ y.1 m = d
        have h1 : labelY data (y.1, ePt m) = d := by
          have : (y.1, ePt m) = y := Prod.ext rfl hm
          rw [this]; exact hlab
        rwa [labelY_ePt] at h1
      · have : ePt m ∈ Uz ∩ PStar := by rw [hUz_eq]; rfl
        rw [← hm]; exact this.1
    refine ⟨U, fun w hw ⟨hwA, hwNot⟩ ↦ hwNot ⟨hwA, ?_⟩, hUo, hyU⟩
    have hw_in : w.2 ∈ Uz ∩ PStar := ⟨hw.2, hwA.2⟩
    rw [hUz_eq, mem_singleton_iff] at hw_in
    have hwEq : w = (w.1, ePt m) := Prod.ext rfl hw_in
    rw [hwEq, labelY_ePt]
    exact hw.1
  · refine ⟨setAᶜ, fun w hw hmem ↦ hw hmem.1, isClosed_setA.isOpen_compl, hyA⟩

/-- Every label `d : ℕ` occurs in `setA` (so `setAd data d` is nonempty). -/
theorem setAd_nonempty (data : TestFamilyData) (d : ℕ) : (setAd data d).Nonempty := by
  let c : ℕ → Bool := fun r ↦ decide (r = d)
  have h0 : ∃ m ∉ (∅ : Finset ℕ), c m = false :=
    ⟨d + 1, Finset.notMem_empty _, by simp [c]⟩
  have h1 : ∃ n ∉ (∅ : Finset ℕ), c n = true :=
    ⟨d, Finset.notMem_empty _, by simp [c]⟩
  obtain ⟨lam, -, hno⟩ := (data.h_test ∅ c h0 h1).nonempty
  by_contra hemp
  apply hno (fun _ ↦ false) continuous_const
  intro m
  have hne : data.ℓ lam m ≠ d := fun hEq ↦
    hemp ⟨(lam, ePt m), ⟨mem_univ _, mem_range_self m⟩, by rw [labelY_ePt, hEq]⟩
  simp only [hne, decide_false, c]

theorem setA_nonempty (data : TestFamilyData) : setA.Nonempty :=
  let ⟨y, hy⟩ := setAd_nonempty data 0
  ⟨y, hy.1⟩

theorem setA_sdiff_setAd_nonempty (data : TestFamilyData) (d : ℕ) :
    (setA \ setAd data d).Nonempty := by
  obtain ⟨y, hyA, hlab⟩ := setAd_nonempty data (d + 1)
  exact ⟨y, hyA, fun h ↦ by have := h.2; omega⟩

/-! ### Compatible complete metric `delta ≤ 1` on `BaseY` -/

/-- Bounded compatible metric `ρ(a, b) = min 1 (distK a b)` on `K`. -/
def rhoK (a b : K) : ℝ :=
  min 1 (distK a b)

theorem rhoK_nonneg (a b : K) : 0 ≤ rhoK a b := le_min zero_le_one (distK_nonneg a b)
theorem rhoK_le_one (a b : K) : rhoK a b ≤ 1 := min_le_left _ _
theorem rhoK_self (a : K) : rhoK a a = 0 := by simp only [rhoK, distK_self, zero_le_one,
    inf_of_le_right]
theorem rhoK_comm (a b : K) : rhoK a b = rhoK b a := by simp only [rhoK, distK_comm]

theorem rhoK_triangle (a b c : K) : rhoK a c ≤ rhoK a b + rhoK b c := by
  simp only [rhoK]
  have h0a := distK_nonneg a b
  have h0b := distK_nonneg b c
  have htri := distK_triangle a b c
  rcases le_total 1 (distK a b) with h1 | h1 <;> rcases le_total 1 (distK b c) with h2 | h2
  · simp only [min_eq_left h1, min_eq_left h2]; linarith [min_le_left (1 : ℝ) (distK a c)]
  · simp only [min_eq_left h1, min_eq_right h2]; linarith [min_le_left (1 : ℝ) (distK a c)]
  · simp only [min_eq_right h1, min_eq_left h2]; linarith [min_le_left (1 : ℝ) (distK a c)]
  · simp only [min_eq_right h1, min_eq_right h2]
    exact (min_le_right _ _).trans htri

theorem continuous_rhoK : Continuous (fun p : K × K ↦ rhoK p.1 p.2) :=
  continuous_const.min continuous_distK

/-- Base complete metric `δ₀` on `BaseY`. -/
def distY0 (y₁ y₂ : BaseY) : ℝ :=
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  dist y₁ y₂

theorem distY0_nonneg (y₁ y₂ : BaseY) : 0 ≤ distY0 y₁ y₂ := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact dist_nonneg

theorem distY0_self (y : BaseY) : distY0 y y = 0 := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact dist_self y

theorem distY0_comm (y₁ y₂ : BaseY) : distY0 y₁ y₂ = distY0 y₂ y₁ := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact dist_comm y₁ y₂

theorem distY0_triangle (y₁ y₂ y₃ : BaseY) : distY0 y₁ y₃ ≤ distY0 y₁ y₂ + distY0 y₂ y₃ := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact dist_triangle y₁ y₂ y₃

theorem distY0_eq_zero {y₁ y₂ : BaseY} : distY0 y₁ y₂ = 0 ↔ y₁ = y₂ := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact dist_eq_zero

/-- Distance `s(y) = infDist_{δ₀}(y, A)` from `y` to `setA`. -/
def distToA (y : BaseY) : ℝ :=
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  Metric.infDist y setA

/-- Distance `s_d(y) = infDist_{δ₀}(y, A_d)` from `y` to `setAd d`. -/
def distToAd (data : TestFamilyData) (d : ℕ) (y : BaseY) : ℝ :=
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  Metric.infDist y (setAd data d)

/-- Distance `t_d(y) = infDist_{δ₀}(y, A \ A_d)` from `y` to `setA \ setAd d`. -/
def distToAOther (data : TestFamilyData) (d : ℕ) (y : BaseY) : ℝ :=
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  Metric.infDist y (setA \ setAd data d)

theorem distToA_nonneg (y : BaseY) : 0 ≤ distToA y := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact Metric.infDist_nonneg

theorem distToAd_nonneg (data : TestFamilyData) (d : ℕ) (y : BaseY) : 0 ≤ distToAd data d y := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact Metric.infDist_nonneg

theorem distToAOther_nonneg (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    0 ≤ distToAOther data d y := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY; exact Metric.infDist_nonneg

theorem continuous_distToAd (data : TestFamilyData) (d : ℕ) : Continuous (distToAd data d) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  exact Metric.continuous_infDist_pt _

theorem continuous_distToAOther (data : TestFamilyData) (d : ℕ) :
    Continuous (distToAOther data d) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  exact Metric.continuous_infDist_pt _

theorem distToA_le_distToAd (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    distToA y ≤ distToAd data d y := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  exact Metric.infDist_le_infDist_of_subset (fun _ h ↦ h.1) (setAd_nonempty data d)

theorem distToAOther_le_distToAd (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂) (y : BaseY) :
    distToAOther data d₁ y ≤ distToAd data d₂ y := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  exact Metric.infDist_le_infDist_of_subset
    (fun z hz ↦ ⟨hz.1, fun h1 ↦ hne (h1.2.symm.trans hz.2)⟩) (setAd_nonempty data d₂)

theorem distToAd_eq_zero_iff (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    distToAd data d y = 0 ↔ y ∈ setAd data d := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  rw [distToAd, (isClosed_setAd data d).mem_iff_infDist_zero (setAd_nonempty data d)]

theorem distToAOther_eq_zero_iff (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    distToAOther data d y = 0 ↔ y ∈ setA \ setAd data d := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  rw [distToAOther, (isClosed_setA_sdiff_setAd data d).mem_iff_infDist_zero
    (setA_sdiff_setAd_nonempty data d)]

theorem distToA_eq_zero_iff (data : TestFamilyData) (y : BaseY) :
    distToA y = 0 ↔ y ∈ setA := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  rw [distToA, isClosed_setA.mem_iff_infDist_zero (setA_nonempty data)]

theorem distToAd_add_distToAOther_pos (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    0 < distToAd data d y + distToAOther data d y := by
  by_cases hyd : y ∈ setAd data d
  · have hne : distToAOther data d y ≠ 0 := fun h0 ↦
      ((distToAOther_eq_zero_iff data d y).mp h0).2 hyd
    have hgt : 0 < distToAOther data d y :=
      lt_of_le_of_ne (distToAOther_nonneg data d y) hne.symm
    linarith [distToAd_nonneg data d y]
  · have hne : distToAd data d y ≠ 0 := fun h0 ↦
      hyd ((distToAd_eq_zero_iff data d y).mp h0)
    have hgt : 0 < distToAd data d y :=
      lt_of_le_of_ne (distToAd_nonneg data d y) hne.symm
    linarith [distToAOther_nonneg data d y]

/-- Separating coordinate `v_d(y) = max 0 ((t_d y - 2 s_d y) / (t_d y + s_d y)) ∈ [0, 1]`. -/
def vCoord (data : TestFamilyData) (d : ℕ) (y : BaseY) : ℝ :=
  max 0 ((distToAOther data d y - 2 * distToAd data d y) /
    (distToAOther data d y + distToAd data d y))

theorem continuous_vCoord (data : TestFamilyData) (d : ℕ) : Continuous (vCoord data d) := by
  refine continuous_const.max ?_
  refine ((continuous_distToAOther data d).sub
    (continuous_const.mul (continuous_distToAd data d))).div
    ((continuous_distToAOther data d).add (continuous_distToAd data d)) fun y ↦ ?_
  linarith [distToAd_add_distToAOther_pos data d y]

theorem vCoord_nonneg (data : TestFamilyData) (d : ℕ) (y : BaseY) : 0 ≤ vCoord data d y :=
  le_max_left _ _

theorem vCoord_le_one (data : TestFamilyData) (d : ℕ) (y : BaseY) : vCoord data d y ≤ 1 := by
  refine max_le zero_le_one ?_
  have hden : 0 < distToAOther data d y + distToAd data d y := by
    linarith [distToAd_add_distToAOther_pos data d y]
  rw [div_le_one hden]
  linarith [distToAd_nonneg data d y]

theorem vCoord_of_mem_setAd (data : TestFamilyData) {d : ℕ} {y : BaseY} (hy : y ∈ setAd data d) :
    vCoord data d y = 1 := by
  have hs : distToAd data d y = 0 := (distToAd_eq_zero_iff data d y).mpr hy
  have ht : 0 < distToAOther data d y := by
    have := distToAd_add_distToAOther_pos data d y; linarith
  simp only [vCoord, hs, mul_zero, sub_zero, add_zero, div_self ht.ne']
  exact max_eq_right zero_le_one

theorem vCoord_of_mem_other (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂) {y : BaseY}
    (hy : y ∈ setAd data d₂) : vCoord data d₁ y = 0 := by
  have ht : distToAOther data d₁ y = 0 :=
    (distToAOther_eq_zero_iff data d₁ y).mpr ⟨hy.1, fun h ↦ hne (h.2.symm.trans hy.2)⟩
  have hs : 0 < distToAd data d₁ y := by
    have := distToAd_add_distToAOther_pos data d₁ y; linarith
  simp only [vCoord, ht, zero_sub, zero_add]
  refine max_eq_left ?_
  rw [div_nonpos_iff]
  exact Or.inr ⟨by linarith, hs.le⟩

/-- At most one coordinate `vCoord data d y` is strictly positive at any point `y`. -/
theorem vCoord_eq_zero_of_pos (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂) {y : BaseY}
    (h1 : 0 < vCoord data d₁ y) : vCoord data d₂ y = 0 := by
  by_contra h2ne
  have h2 : 0 < vCoord data d₂ y := lt_of_le_of_ne (vCoord_nonneg data d₂ y) (Ne.symm h2ne)
  have hden1 : 0 < distToAOther data d₁ y + distToAd data d₁ y := by
    linarith [distToAd_add_distToAOther_pos data d₁ y]
  have hden2 : 0 < distToAOther data d₂ y + distToAd data d₂ y := by
    linarith [distToAd_add_distToAOther_pos data d₂ y]
  have hnum1 : 0 < distToAOther data d₁ y - 2 * distToAd data d₁ y := by
    by_contra hle
    have hdiv : (distToAOther data d₁ y - 2 * distToAd data d₁ y) /
        (distToAOther data d₁ y + distToAd data d₁ y) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (not_lt.mp hle) hden1.le
    have h0 : vCoord data d₁ y = 0 := max_eq_left hdiv
    linarith
  have hnum2 : 0 < distToAOther data d₂ y - 2 * distToAd data d₂ y := by
    by_contra hle
    have hdiv : (distToAOther data d₂ y - 2 * distToAd data d₂ y) /
        (distToAOther data d₂ y + distToAd data d₂ y) ≤ 0 :=
      div_nonpos_of_nonpos_of_nonneg (not_lt.mp hle) hden2.le
    have h0 : vCoord data d₂ y = 0 := max_eq_left hdiv
    linarith
  have hle12 := distToAOther_le_distToAd data hne y
  have hle21 := distToAOther_le_distToAd data hne.symm y
  have hs1 := distToAd_nonneg data d₁ y
  linarith

/-- The `ℓ^∞` separating pseudometric `vDist y₁ y₂ = ⨆ d, |v_d(y₁) - v_d(y₂)| ∈ [0, 1]`. -/
def vDist (data : TestFamilyData) (y₁ y₂ : BaseY) : ℝ :=
  ⨆ d : ℕ, |vCoord data d y₁ - vCoord data d y₂|

private theorem bddAbove_vDist (data : TestFamilyData) (y₁ y₂ : BaseY) :
    BddAbove (range fun d : ℕ ↦ |vCoord data d y₁ - vCoord data d y₂|) := by
  refine ⟨1, ?_⟩
  rintro _ ⟨d, rfl⟩
  rw [abs_le]
  have h1 := vCoord_nonneg data d y₁
  have h2 := vCoord_le_one data d y₁
  have h3 := vCoord_nonneg data d y₂
  have h4 := vCoord_le_one data d y₂
  constructor <;> linarith

theorem vDist_nonneg (data : TestFamilyData) (y₁ y₂ : BaseY) : 0 ≤ vDist data y₁ y₂ :=
  le_trans (abs_nonneg _) (le_ciSup (bddAbove_vDist data y₁ y₂) 0)

theorem vDist_le_one (data : TestFamilyData) (y₁ y₂ : BaseY) : vDist data y₁ y₂ ≤ 1 := by
  refine ciSup_le fun d ↦ ?_
  rw [abs_le]
  have h1 := vCoord_nonneg data d y₁
  have h2 := vCoord_le_one data d y₁
  have h3 := vCoord_nonneg data d y₂
  have h4 := vCoord_le_one data d y₂
  constructor <;> linarith

theorem vDist_self (data : TestFamilyData) (y : BaseY) : vDist data y y = 0 := by
  simp only [vDist, sub_self, abs_zero, ciSup_const]

theorem vDist_comm (data : TestFamilyData) (y₁ y₂ : BaseY) :
    vDist data y₁ y₂ = vDist data y₂ y₁ := by
  simp only [vDist, abs_sub_comm]

theorem vDist_triangle (data : TestFamilyData) (y₁ y₂ y₃ : BaseY) :
    vDist data y₁ y₃ ≤ vDist data y₁ y₂ + vDist data y₂ y₃ := by
  refine ciSup_le fun d ↦ ?_
  calc |vCoord data d y₁ - vCoord data d y₃|
      ≤ |vCoord data d y₁ - vCoord data d y₂| + |vCoord data d y₂ - vCoord data d y₃| :=
        abs_sub_le _ _ _
    _ ≤ vDist data y₁ y₂ + vDist data y₂ y₃ :=
        add_le_add (le_ciSup (bddAbove_vDist data y₁ y₂) d)
          (le_ciSup (bddAbove_vDist data y₂ y₃) d)

theorem vDist_eq_one_of_distinct_setAd (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂)
    {y₁ y₂ : BaseY} (h1 : y₁ ∈ setAd data d₁) (h2 : y₂ ∈ setAd data d₂) :
    vDist data y₁ y₂ = 1 := by
  refine le_antisymm (vDist_le_one data y₁ y₂) ?_
  have hge := le_ciSup (bddAbove_vDist data y₁ y₂) d₁
  rw [vCoord_of_mem_setAd data h1, vCoord_of_mem_other data hne h2] at hge
  simpa only [vDist, ge_iff_le, sub_zero, abs_one] using hge

/-- `y ↦ vDist data y y₀` tends to `0` as `y → y₀` in `BaseY`. -/
theorem tendsto_vDist_zero (data : TestFamilyData) (y₀ : BaseY) :
    Tendsto (fun y : BaseY ↦ vDist data y y₀) (𝓝 y₀) (𝓝 0) := by
  rw [Metric.tendsto_nhds]
  intro ε hε
  by_cases hex : ∃ d₀ : ℕ, 0 < vCoord data d₀ y₀
  · obtain ⟨d₀, hd₀⟩ := hex
    have hcont := continuous_vCoord data d₀
    have hU₁ : IsOpen ((vCoord data d₀) ⁻¹' Ioi 0) := isOpen_Ioi.preimage hcont
    have hU₂ : IsOpen {y : BaseY | |vCoord data d₀ y - vCoord data d₀ y₀| < ε} :=
      isOpen_Iio.preimage ((hcont.sub continuous_const).abs)
    have hmem : y₀ ∈ ((vCoord data d₀) ⁻¹' Ioi 0) ∩
        {y : BaseY | |vCoord data d₀ y - vCoord data d₀ y₀| < ε} :=
      ⟨hd₀, by simp [hε]⟩
    refine Filter.mem_of_superset ((hU₁.inter hU₂).mem_nhds hmem) fun y ⟨hypos, hyε⟩ ↦ ?_
    change dist (vDist data y y₀) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (vDist_nonneg data y y₀)]
    have hEq : vDist data y y₀ = |vCoord data d₀ y - vCoord data d₀ y₀| := by
      refine le_antisymm (ciSup_le fun d ↦ ?_) (le_ciSup (bddAbove_vDist data y y₀) d₀)
      by_cases hdd : d = d₀
      · subst hdd; exact le_rfl
      · rw [vCoord_eq_zero_of_pos data (Ne.symm hdd) hypos,
          vCoord_eq_zero_of_pos data (Ne.symm hdd) hd₀, sub_self, abs_zero]
        exact abs_nonneg _
    rw [hEq]; exact hyε
  · push Not at hex
    have hzero : ∀ d : ℕ, vCoord data d y₀ = 0 := fun d ↦
      le_antisymm (hex d) (vCoord_nonneg data d y₀)
    have hy₀_notA : y₀ ∉ setA := by
      intro hyA
      have h1 := vCoord_of_mem_setAd data (show y₀ ∈ setAd data (labelY data y₀) from ⟨hyA, rfl⟩)
      linarith [hzero (labelY data y₀)]
    have hs₀_pos : 0 < distToA y₀ :=
      lt_of_le_of_ne (distToA_nonneg y₀)
        (fun h0 ↦ hy₀_notA ((distToA_eq_zero_iff data y₀).mp h0.symm))
    let r : ℝ := min (distToA y₀ / 4) (ε * distToA y₀ / 8)
    have hr_pos : 0 < r := lt_min (by positivity) (by positivity)
    let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
    refine Filter.mem_of_superset (Metric.ball_mem_nhds y₀ hr_pos) fun y hy ↦ ?_
    change dist (vDist data y y₀) 0 < ε
    rw [Real.dist_eq, sub_zero, abs_of_nonneg (vDist_nonneg data y y₀)]
    have hdist : distY0 y y₀ < r := hy
    have hle_all : ∀ d : ℕ, |vCoord data d y - vCoord data d y₀| ≤ 3 * r / (distToA y₀ - r) := by
      intro d
      rw [hzero d, sub_zero, abs_of_nonneg (vCoord_nonneg data d y)]
      have ht_le : distToAOther data d y₀ ≤ 2 * distToAd data d y₀ := by
        by_contra hgt
        have hden : 0 < distToAOther data d y₀ + distToAd data d y₀ := by
          linarith [distToAd_add_distToAOther_pos data d y₀]
        have hpos : 0 < (distToAOther data d y₀ - 2 * distToAd data d y₀) /
            (distToAOther data d y₀ + distToAd data d y₀) :=
          div_pos (by linarith) hden
        have : 0 < vCoord data d y₀ := lt_of_lt_of_le hpos (le_max_right _ _)
        linarith [hzero d]
      have hlip_s : distToAd data d y₀ - distY0 y y₀ ≤ distToAd data d y := by
        have h1 := Metric.infDist_le_infDist_add_dist (x := y₀) (y := y) (s := setAd data d)
        rw [dist_comm] at h1
        exact sub_le_iff_le_add.mpr h1
      have hlip_t : distToAOther data d y ≤ distToAOther data d y₀ + distY0 y y₀ :=
        Metric.infDist_le_infDist_add_dist (x := y) (y := y₀) (s := setA \ setAd data d)
      have hs_ge_A : distToA y₀ ≤ distToAd data d y₀ := distToA_le_distToAd data d y₀
      have hr_lt : r ≤ distToA y₀ / 4 := min_le_left _ _
      have hden_ge : distToA y₀ - r ≤ distToAOther data d y + distToAd data d y := by
        linarith [distToAOther_nonneg data d y]
      have hden_pos : 0 < distToA y₀ - r := by linarith
      refine max_le (by positivity) ?_
      have hnum_le : distToAOther data d y - 2 * distToAd data d y ≤ 3 * r := by linarith
      calc (distToAOther data d y - 2 * distToAd data d y) /
              (distToAOther data d y + distToAd data d y)
          ≤ (3 * r) / (distToAOther data d y + distToAd data d y) :=
            div_le_div_of_nonneg_right hnum_le (by linarith)
        _ ≤ (3 * r) / (distToA y₀ - r) :=
            div_le_div_of_nonneg_left (by positivity) hden_pos hden_ge
    have hv_le : vDist data y y₀ ≤ 3 * r / (distToA y₀ - r) := ciSup_le hle_all
    have hr1 : r ≤ distToA y₀ / 4 := min_le_left _ _
    have hr2 : r ≤ ε * distToA y₀ / 8 := min_le_right _ _
    have hden_pos : 0 < distToA y₀ - r := by linarith
    have hlt_eps : 3 * r / (distToA y₀ - r) < ε := by
      rw [div_lt_iff₀ hden_pos]
      nlinarith
    linarith

/-- The compatible complete metric `δ ≤ 1` on `BaseY` dominating `ρ ∘ uMap` and giving distance
`1` between distinct label classes `setAd d`. -/
def deltaY (data : TestFamilyData) (y₁ y₂ : BaseY) : ℝ :=
  min 1 (distY0 y₁ y₂ + rhoK (uMap data y₁) (uMap data y₂) + vDist data y₁ y₂)

theorem deltaY_nonneg (data : TestFamilyData) (y₁ y₂ : BaseY) : 0 ≤ deltaY data y₁ y₂ := by
  refine le_min zero_le_one ?_
  linarith [distY0_nonneg y₁ y₂, rhoK_nonneg (uMap data y₁) (uMap data y₂),
    vDist_nonneg data y₁ y₂]

theorem deltaY_le_one (data : TestFamilyData) (y₁ y₂ : BaseY) : deltaY data y₁ y₂ ≤ 1 :=
  min_le_left _ _

theorem deltaY_self (data : TestFamilyData) (y : BaseY) : deltaY data y y = 0 := by
  simp only [deltaY, distY0_self, rhoK_self, add_zero, vDist_self, zero_le_one, inf_of_le_right]

theorem deltaY_comm (data : TestFamilyData) (y₁ y₂ : BaseY) :
    deltaY data y₁ y₂ = deltaY data y₂ y₁ := by
  simp only [deltaY, distY0_comm, rhoK_comm, vDist_comm]

theorem deltaY_triangle (data : TestFamilyData) (y₁ y₂ y₃ : BaseY) :
    deltaY data y₁ y₃ ≤ deltaY data y₁ y₂ + deltaY data y₂ y₃ := by
  set a := distY0 y₁ y₂ + rhoK (uMap data y₁) (uMap data y₂) + vDist data y₁ y₂
  set b := distY0 y₂ y₃ + rhoK (uMap data y₂) (uMap data y₃) + vDist data y₂ y₃
  set c := distY0 y₁ y₃ + rhoK (uMap data y₁) (uMap data y₃) + vDist data y₁ y₃
  have ha : 0 ≤ a := by
    linarith [distY0_nonneg y₁ y₂, rhoK_nonneg (uMap data y₁) (uMap data y₂),
      vDist_nonneg data y₁ y₂]
  have hb : 0 ≤ b := by
    linarith [distY0_nonneg y₂ y₃, rhoK_nonneg (uMap data y₂) (uMap data y₃),
      vDist_nonneg data y₂ y₃]
  have hc : c ≤ a + b := by
    linarith [distY0_triangle y₁ y₂ y₃,
      rhoK_triangle (uMap data y₁) (uMap data y₂) (uMap data y₃),
      vDist_triangle data y₁ y₂ y₃]
  change min 1 c ≤ min 1 a + min 1 b
  rcases le_total 1 a with h1 | h1 <;> rcases le_total 1 b with h2 | h2
  · simp only [min_eq_left h1, min_eq_left h2]; linarith [min_le_left (1 : ℝ) c]
  · simp only [min_eq_left h1, min_eq_right h2]; linarith [min_le_left (1 : ℝ) c]
  · simp only [min_eq_right h1, min_eq_left h2]; linarith [min_le_left (1 : ℝ) c]
  · simp only [min_eq_right h1, min_eq_right h2]; exact (min_le_right _ _).trans hc

theorem rhoK_le_deltaY (data : TestFamilyData) (y₁ y₂ : BaseY) :
    rhoK (uMap data y₁) (uMap data y₂) ≤ deltaY data y₁ y₂ := by
  refine le_min (rhoK_le_one _ _) ?_
  linarith [distY0_nonneg y₁ y₂, vDist_nonneg data y₁ y₂]

theorem distY0_le_deltaY_of_lt_one (data : TestFamilyData) {y₁ y₂ : BaseY}
    (h : deltaY data y₁ y₂ < 1) : distY0 y₁ y₂ ≤ deltaY data y₁ y₂ := by
  have hlt : distY0 y₁ y₂ + rhoK (uMap data y₁) (uMap data y₂) + vDist data y₁ y₂ < 1 := by
    by_contra hge
    have : deltaY data y₁ y₂ = 1 := min_eq_left (not_lt.mp hge)
    linarith
  have hEq : deltaY data y₁ y₂ =
      distY0 y₁ y₂ + rhoK (uMap data y₁) (uMap data y₂) + vDist data y₁ y₂ :=
    min_eq_right hlt.le
  linarith [rhoK_nonneg (uMap data y₁) (uMap data y₂), vDist_nonneg data y₁ y₂]

theorem deltaY_eq_zero_iff (data : TestFamilyData) {y₁ y₂ : BaseY} :
    deltaY data y₁ y₂ = 0 ↔ y₁ = y₂ := by
  constructor
  · intro h0
    have hle := distY0_le_deltaY_of_lt_one data (by linarith)
    exact distY0_eq_zero.mp (le_antisymm (by linarith) (distY0_nonneg y₁ y₂))
  · rintro rfl; exact deltaY_self data y₁

theorem deltaY_eq_one_of_distinct_setAd (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂)
    {y₁ y₂ : BaseY} (h1 : y₁ ∈ setAd data d₁) (h2 : y₂ ∈ setAd data d₂) :
    deltaY data y₁ y₂ = 1 := by
  refine le_antisymm (deltaY_le_one data y₁ y₂) (le_min le_rfl ?_)
  have hv := vDist_eq_one_of_distinct_setAd data hne h1 h2
  linarith [distY0_nonneg y₁ y₂, rhoK_nonneg (uMap data y₁) (uMap data y₂)]

theorem tendsto_deltaY_zero (data : TestFamilyData) (y₀ : BaseY) :
    Tendsto (fun y : BaseY ↦ deltaY data y y₀) (𝓝 y₀) (𝓝 0) := by
  let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
  have h1 : Tendsto (fun y : BaseY ↦ distY0 y y₀) (𝓝 y₀) (𝓝 0) := by
    have hcont : Continuous fun y : BaseY ↦ dist y y₀ := continuous_id.dist continuous_const
    simpa only [distY0, dist_self] using (hcont.continuousAt (x := y₀)).tendsto
  have h2 : Tendsto (fun y : BaseY ↦ rhoK (uMap data y) (uMap data y₀)) (𝓝 y₀) (𝓝 0) := by
    have hcont : Continuous fun y : BaseY ↦ rhoK (uMap data y) (uMap data y₀) :=
      continuous_rhoK.comp ((continuous_uMap data).prodMk continuous_const)
    simpa only [rhoK_self] using (hcont.continuousAt (x := y₀)).tendsto
  have h3 := tendsto_vDist_zero data y₀
  have hsum : Tendsto (fun y : BaseY ↦
      distY0 y y₀ + rhoK (uMap data y) (uMap data y₀) + vDist data y y₀) (𝓝 y₀) (𝓝 0) := by
    simpa only [add_zero] using (h1.add h2).add h3
  have hmin : Tendsto (fun y : BaseY ↦ deltaY data y y₀) (𝓝 y₀) (𝓝 (min 1 0)) :=
    tendsto_const_nhds.min hsum
  simpa only [zero_le_one, inf_of_le_right] using hmin

/-! ### The quotient space `QuotX` and its closed-form chain metric `distX` -/

/-- The `δ`-distance `a_d(y) = ⨅ z ∈ A_d, δ(y, z)` from `y : BaseY` to `setAd data d`. -/
def distDeltaToAd (data : TestFamilyData) (d : ℕ) (y : BaseY) : ℝ :=
  ⨅ z : ↥(setAd data d), deltaY data y z.val

private theorem bddBelow_distDeltaToAd (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    BddBelow (range fun z : ↥(setAd data d) ↦ deltaY data y z.val) :=
  ⟨0, by rintro _ ⟨z, rfl⟩; exact deltaY_nonneg data y z.val⟩

theorem distDeltaToAd_nonneg (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    0 ≤ distDeltaToAd data d y := by
  have : Nonempty ↥(setAd data d) := (setAd_nonempty data d).to_subtype
  exact le_ciInf fun z ↦ deltaY_nonneg data y z.val

theorem distDeltaToAd_le_one (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    distDeltaToAd data d y ≤ 1 := by
  obtain ⟨z, hz⟩ := setAd_nonempty data d
  exact (ciInf_le (bddBelow_distDeltaToAd data d y) ⟨z, hz⟩).trans (deltaY_le_one data y z)

theorem distDeltaToAd_le_deltaY (data : TestFamilyData) {d : ℕ} (y : BaseY) {z : BaseY}
    (hz : z ∈ setAd data d) : distDeltaToAd data d y ≤ deltaY data y z :=
  ciInf_le (bddBelow_distDeltaToAd data d y) ⟨z, hz⟩

theorem distDeltaToAd_triangle (data : TestFamilyData) (d : ℕ) (y₁ y₂ : BaseY) :
    distDeltaToAd data d y₁ ≤ deltaY data y₁ y₂ + distDeltaToAd data d y₂ := by
  have : Nonempty ↥(setAd data d) := (setAd_nonempty data d).to_subtype
  rw [← sub_le_iff_le_add']
  refine le_ciInf fun z ↦ ?_
  rw [sub_le_iff_le_add']
  exact (distDeltaToAd_le_deltaY data y₁ z.property).trans (deltaY_triangle data y₁ y₂ z.val)

theorem one_le_distDeltaToAd_add (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂) (y : BaseY) :
    1 ≤ distDeltaToAd data d₁ y + distDeltaToAd data d₂ y := by
  have : Nonempty ↥(setAd data d₁) := (setAd_nonempty data d₁).to_subtype
  have : Nonempty ↥(setAd data d₂) := (setAd_nonempty data d₂).to_subtype
  rw [← sub_le_iff_le_add]
  refine le_ciInf fun z₁ ↦ ?_
  rw [sub_le_iff_le_add, ← sub_le_iff_le_add']
  refine le_ciInf fun z₂ ↦ ?_
  rw [sub_le_iff_le_add']
  have h1 := deltaY_eq_one_of_distinct_setAd data hne z₁.property z₂.property
  have htri := deltaY_triangle data z₁.val y z₂.val
  rw [deltaY_comm data z₁.val y] at htri
  linarith

theorem rhoK_markedPt_le_distDeltaToAd (data : TestFamilyData) (d : ℕ) (y : BaseY) :
    rhoK (uMap data y) (markedPt d) ≤ distDeltaToAd data d y := by
  have : Nonempty ↥(setAd data d) := (setAd_nonempty data d).to_subtype
  refine le_ciInf fun z ↦ ?_
  have hz : uMap data z.val = markedPt d := by
    rw [uMap_eq_markedPt_of_mem_setA data z.property.1, z.property.2]
  rw [← hz]
  exact rhoK_le_deltaY data y z.val

/-- The `δ`-distance `inf_{z ∈ setA} δ(y, z)` from `y` to `setA`, which is positive off `setA`. -/
theorem distDeltaToAd_pos_of_not_mem_setA (data : TestFamilyData) {y : BaseY} (hy : y ∉ setA) :
    ∃ r > 0, ∀ d : ℕ, r ≤ distDeltaToAd data d y := by
  have hs_pos : 0 < distToA y :=
    lt_of_le_of_ne (distToA_nonneg y) (fun h0 ↦ hy ((distToA_eq_zero_iff data y).mp h0.symm))
  refine ⟨min (1 / 2) (distToA y), lt_min (by norm_num) hs_pos, fun d ↦ ?_⟩
  have : Nonempty ↥(setAd data d) := (setAd_nonempty data d).to_subtype
  refine le_ciInf fun z ↦ ?_
  by_cases hlt : deltaY data y z.val < 1
  · have hle := distY0_le_deltaY_of_lt_one data hlt
    have hA : distToA y ≤ distY0 y z.val := by
      let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
      exact Metric.infDist_le_dist_of_mem z.property.1
    exact (min_le_right _ _).trans (hA.trans hle)
  · exact (min_le_left _ _).trans (by linarith)

/-- The quotient space `X = (Y \ A) ⊕ ℕ`, collapsing each `setAd data d` to `QuotX.mark d`. -/
inductive QuotX (data : TestFamilyData) : Type
  | unm : ↥(setAᶜ : Set BaseY) → QuotX data
  | mark : ℕ → QuotX data

theorem QuotX.unm_injective {data : TestFamilyData} :
    Function.Injective (QuotX.unm (data := data)) :=
  fun _ _ h ↦ by cases h; rfl

theorem QuotX.mark_injective {data : TestFamilyData} :
    Function.Injective (QuotX.mark (data := data)) :=
  fun _ _ h ↦ by cases h; rfl

/-- The closed-form chain metric on `QuotX data`. -/
def distX (data : TestFamilyData) : QuotX data → QuotX data → ℝ
  | .mark d₁, .mark d₂ => if d₁ = d₂ then 0 else 1
  | .unm y, .mark d => distDeltaToAd data d y.val
  | .mark d, .unm y => distDeltaToAd data d y.val
  | .unm y₁, .unm y₂ =>
    min (deltaY data y₁.val y₂.val)
      (⨅ d : ℕ, distDeltaToAd data d y₁.val + distDeltaToAd data d y₂.val)

private theorem bddBelow_iInf_via_mark (data : TestFamilyData) (y₁ y₂ : BaseY) :
    BddBelow (range fun d : ℕ ↦ distDeltaToAd data d y₁ + distDeltaToAd data d y₂) :=
  ⟨0, by rintro _ ⟨d, rfl⟩; linarith [distDeltaToAd_nonneg data d y₁,
    distDeltaToAd_nonneg data d y₂]⟩

theorem distX_self (data : TestFamilyData) (x : QuotX data) : distX data x x = 0 := by
  cases x with
  | mark d => simp only [distX, ↓reduceIte]
  | unm y =>
    simp only [distX, deltaY_self]
    refine min_eq_left (le_ciInf fun d ↦ ?_)
    linarith [distDeltaToAd_nonneg data d y.val]

theorem distX_comm (data : TestFamilyData) (x₁ x₂ : QuotX data) :
    distX data x₁ x₂ = distX data x₂ x₁ := by
  cases x₁ <;> cases x₂
  · simp only [distX, deltaY_comm]
    congr 1; exact iInf_congr fun d ↦ add_comm _ _
  · rfl
  · rfl
  · simp only [distX, eq_comm]

theorem distX_le_one (data : TestFamilyData) (x₁ x₂ : QuotX data) : distX data x₁ x₂ ≤ 1 := by
  cases x₁ <;> cases x₂
  · exact (min_le_left _ _).trans (deltaY_le_one data _ _)
  · exact distDeltaToAd_le_one data _ _
  · exact distDeltaToAd_le_one data _ _
  · simp only [distX]; split_ifs <;> norm_num

private theorem distX_triangle_unm_unm_mark (data : TestFamilyData)
    (y₁ y₂ : ↥(setAᶜ : Set BaseY)) (d : ℕ) :
    distX data (.unm y₁) (.mark d) ≤
      distX data (.unm y₁) (.unm y₂) + distX data (.unm y₂) (.mark d) := by
  simp only [distX]
  rw [← sub_le_iff_le_add, le_min_iff]
  refine ⟨?_, ?_⟩
  · rw [sub_le_iff_le_add]
    exact distDeltaToAd_triangle data d y₁.val y₂.val
  · refine le_ciInf fun d' ↦ ?_
    rw [sub_le_iff_le_add]
    by_cases hdd : d' = d
    · subst hdd; linarith [distDeltaToAd_nonneg data d' y₂.val]
    · have h1 := one_le_distDeltaToAd_add data hdd y₂.val
      have h2 := distDeltaToAd_le_one data d y₁.val
      have h3 := distDeltaToAd_nonneg data d' y₁.val
      linarith

private theorem distX_triangle_unm_unm_unm (data : TestFamilyData)
    (y₁ y₂ y₃ : ↥(setAᶜ : Set BaseY)) :
    distX data (.unm y₁) (.unm y₃) ≤
      distX data (.unm y₁) (.unm y₂) + distX data (.unm y₂) (.unm y₃) := by
  simp only [distX]
  rw [← sub_le_iff_le_add, le_min_iff]
  constructor
  · rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_min_iff]
    constructor
    · rw [sub_le_iff_le_add']
      exact (min_le_left _ _).trans (deltaY_triangle data y₁.val y₂.val y₃.val)
    · refine le_ciInf fun d ↦ ?_
      rw [sub_le_iff_le_add']
      have h1 := ciInf_le (bddBelow_iInf_via_mark data y₁.val y₃.val) d
      have h2 := distDeltaToAd_triangle data d y₁.val y₂.val
      exact (min_le_right _ _).trans (by linarith)
  · refine le_ciInf fun d₁ ↦ ?_
    rw [sub_le_iff_le_add, ← sub_le_iff_le_add', le_min_iff]
    constructor
    · rw [sub_le_iff_le_add']
      have h1 := ciInf_le (bddBelow_iInf_via_mark data y₁.val y₃.val) d₁
      have h2 := distDeltaToAd_triangle data d₁ y₃.val y₂.val
      rw [deltaY_comm data y₃.val y₂.val] at h2
      exact (min_le_right _ _).trans (by linarith)
    · refine le_ciInf fun d₂ ↦ ?_
      rw [sub_le_iff_le_add']
      by_cases hdd : d₁ = d₂
      · subst hdd
        have h1 := ciInf_le (bddBelow_iInf_via_mark data y₁.val y₃.val) d₁
        have h2 := distDeltaToAd_nonneg data d₁ y₂.val
        exact (min_le_right _ _).trans (by linarith)
      · have h1 := one_le_distDeltaToAd_add data hdd y₂.val
        have h2 := deltaY_le_one data y₁.val y₃.val
        have h3 := distDeltaToAd_nonneg data d₁ y₁.val
        have h4 := distDeltaToAd_nonneg data d₂ y₃.val
        exact (min_le_left _ _).trans (by linarith)

theorem distX_triangle (data : TestFamilyData) (x₁ x₂ x₃ : QuotX data) :
    distX data x₁ x₃ ≤ distX data x₁ x₂ + distX data x₂ x₃ := by
  cases x₁ with
  | mark d₁ =>
    cases x₂ with
    | mark d₂ =>
      cases x₃ with
      | mark d₃ =>
        simp only [distX]
        by_cases h12 : d₁ = d₂ <;> by_cases h23 : d₂ = d₃ <;> by_cases h13 : d₁ = d₃ <;>
          simp_all
      | unm y₃ =>
        simp only [distX]
        by_cases h12 : d₁ = d₂
        · subst h12; simp only [↓reduceIte, zero_add, Std.le_refl]
        · simp only [h12, ↓reduceIte]
          linarith [distDeltaToAd_le_one data d₁ y₃.val, distDeltaToAd_nonneg data d₂ y₃.val]
    | unm y₂ =>
      cases x₃ with
      | mark d₃ =>
        simp only [distX]
        by_cases h13 : d₁ = d₃
        · subst h13; simp only [↓reduceIte]; linarith [distDeltaToAd_nonneg data d₁ y₂.val]
        · simp only [h13, ↓reduceIte]; exact one_le_distDeltaToAd_add data h13 y₂.val
      | unm y₃ =>
        have h1 := distX_triangle_unm_unm_mark data y₃ y₂ d₁
        rw [distX_comm data (.unm y₃) (.mark d₁),
          distX_comm data (.unm y₃) (.unm y₂),
          distX_comm data (.unm y₂) (.mark d₁)] at h1
        linarith
  | unm y₁ =>
    cases x₂ with
    | mark d₂ =>
      cases x₃ with
      | mark d₃ =>
        simp only [distX]
        by_cases h23 : d₂ = d₃
        · subst h23; simp only [↓reduceIte, add_zero, Std.le_refl]
        · simp only [h23, ↓reduceIte]
          linarith [distDeltaToAd_le_one data d₃ y₁.val, distDeltaToAd_nonneg data d₂ y₁.val]
      | unm y₃ =>
        simp only [distX]
        exact (min_le_right _ _).trans (ciInf_le (bddBelow_iInf_via_mark data y₁.val y₃.val) d₂)
    | unm y₂ =>
      cases x₃ with
      | mark d₃ => exact distX_triangle_unm_unm_mark data y₁ y₂ d₃
      | unm y₃ => exact distX_triangle_unm_unm_unm data y₁ y₂ y₃

/-- Short-chain lemma: if `y₁ ∉ setA` has `∀ d, r ≤ distDeltaToAd data d y₁`, and
`distX (.unm y₁) (.unm y₂) < r`, then `distX (.unm y₁) (.unm y₂) = deltaY data y₁ y₂`. -/
theorem distX_eq_deltaY_of_lt (data : TestFamilyData) {y₁ y₂ : ↥(setAᶜ : Set BaseY)} {r : ℝ}
    (hr : ∀ d : ℕ, r ≤ distDeltaToAd data d y₁.val)
    (hlt : distX data (.unm y₁) (.unm y₂) < r) :
    distX data (.unm y₁) (.unm y₂) = deltaY data y₁.val y₂.val := by
  have hge : r ≤ ⨅ d : ℕ, distDeltaToAd data d y₁.val + distDeltaToAd data d y₂.val :=
    le_ciInf fun d ↦ by linarith [hr d, distDeltaToAd_nonneg data d y₂.val]
  have hdl : deltaY data y₁.val y₂.val < r := by
    by_contra hnot
    have : r ≤ distX data (.unm y₁) (.unm y₂) := le_min (not_lt.mp hnot) hge
    linarith
  exact min_eq_left (hdl.le.trans hge)

theorem distX_eq_zero_iff (data : TestFamilyData) {x₁ x₂ : QuotX data} :
    distX data x₁ x₂ = 0 ↔ x₁ = x₂ := by
  constructor
  · intro h0
    cases x₁ with
    | mark d₁ =>
      cases x₂ with
      | mark d₂ =>
        simp only [distX] at h0
        by_cases h : d₁ = d₂
        · exact congrArg QuotX.mark h
        · simp only [h, ↓reduceIte, one_ne_zero] at h0
      | unm y₂ =>
        obtain ⟨r, hr_pos, hr⟩ := distDeltaToAd_pos_of_not_mem_setA data y₂.property
        have : r ≤ 0 := h0 ▸ hr d₁
        linarith
    | unm y₁ =>
      cases x₂ with
      | mark d₂ =>
        obtain ⟨r, hr_pos, hr⟩ := distDeltaToAd_pos_of_not_mem_setA data y₁.property
        have : r ≤ 0 := h0 ▸ hr d₂
        linarith
      | unm y₂ =>
        obtain ⟨r, hr_pos, hr⟩ := distDeltaToAd_pos_of_not_mem_setA data y₁.property
        have hEq := distX_eq_deltaY_of_lt data hr (by linarith)
        rw [h0] at hEq
        exact congrArg QuotX.unm (Subtype.ext ((deltaY_eq_zero_iff data).mp hEq.symm))
  · rintro rfl; exact distX_self data x₁

/-- `MetricSpace` structure on `QuotX data` given by `distX data`. -/
instance instMetricSpaceQuotX (data : TestFamilyData) : MetricSpace (QuotX data) where
  dist := distX data
  dist_self := distX_self data
  dist_comm := distX_comm data
  dist_triangle := distX_triangle data
  eq_of_dist_eq_zero := fun h ↦ (distX_eq_zero_iff data).mp h

/-! ### The quotient map `quotMap`, the projection `piX`, and `PolishSpace (QuotX data)` -/

/-- The natural quotient map `Q : BaseY → QuotX data`. -/
def quotMap (data : TestFamilyData) (y : BaseY) : QuotX data :=
  open Classical in
  if h : y ∈ setA then .mark (labelY data y) else .unm ⟨y, h⟩

theorem quotMap_of_mem_setA (data : TestFamilyData) {y : BaseY} (hy : y ∈ setA) :
    quotMap data y = .mark (labelY data y) := by
  classical
  simp only [quotMap, hy, ↓reduceDIte]

theorem quotMap_of_not_mem_setA (data : TestFamilyData) {y : BaseY} (hy : y ∉ setA) :
    quotMap data y = .unm ⟨y, hy⟩ := by
  classical
  simp only [quotMap, hy, ↓reduceDIte]

theorem dist_quotMap_le_deltaY (data : TestFamilyData) (y₁ y₂ : BaseY) :
    dist (quotMap data y₁) (quotMap data y₂) ≤ deltaY data y₁ y₂ := by
  change distX data (quotMap data y₁) (quotMap data y₂) ≤ deltaY data y₁ y₂
  by_cases h1 : y₁ ∈ setA <;> by_cases h2 : y₂ ∈ setA
  · rw [quotMap_of_mem_setA data h1, quotMap_of_mem_setA data h2]
    simp only [distX]
    by_cases hlab : labelY data y₁ = labelY data y₂
    · simp only [hlab, ↓reduceIte, deltaY_nonneg]
    · simp only [hlab, ↓reduceIte]
      rw [deltaY_eq_one_of_distinct_setAd data hlab ⟨h1, rfl⟩ ⟨h2, rfl⟩]
  · rw [quotMap_of_mem_setA data h1, quotMap_of_not_mem_setA data h2]
    change distDeltaToAd data (labelY data y₁) y₂ ≤ deltaY data y₁ y₂
    rw [deltaY_comm]
    exact distDeltaToAd_le_deltaY data y₂ ⟨h1, rfl⟩
  · rw [quotMap_of_not_mem_setA data h1, quotMap_of_mem_setA data h2]
    change distDeltaToAd data (labelY data y₂) y₁ ≤ deltaY data y₁ y₂
    exact distDeltaToAd_le_deltaY data y₁ ⟨h2, rfl⟩
  · rw [quotMap_of_not_mem_setA data h1, quotMap_of_not_mem_setA data h2]
    exact min_le_left _ _

theorem continuous_quotMap (data : TestFamilyData) : Continuous (quotMap data) := by
  rw [continuous_iff_continuousAt]
  intro y₀
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  have ht := (Metric.tendsto_nhds.mp (tendsto_deltaY_zero data y₀)) ε hε
  refine Filter.mem_of_superset ht fun y hy ↦ ?_
  change dist (deltaY data y y₀) 0 < ε at hy
  change dist (quotMap data y) (quotMap data y₀) < ε
  rw [Real.dist_eq, sub_zero, abs_of_nonneg (deltaY_nonneg data y y₀)] at hy
  exact lt_of_le_of_lt (dist_quotMap_le_deltaY data y y₀) hy

theorem surjective_quotMap (data : TestFamilyData) : Function.Surjective (quotMap data) := by
  rintro (⟨y, hy⟩ | d)
  · exact ⟨y, quotMap_of_not_mem_setA data hy⟩
  · obtain ⟨y, hyA, hlab⟩ := setAd_nonempty data d
    exact ⟨y, by rw [quotMap_of_mem_setA data hyA, hlab]⟩

/-- The set `D_X = range QuotX.mark ⊂ QuotX data` of collapsed marked points. -/
def setDX (data : TestFamilyData) : Set (QuotX data) :=
  range QuotX.mark

theorem isClosed_setDX (data : TestFamilyData) : IsClosed (setDX data) := by
  rw [← isOpen_compl_iff, Metric.isOpen_iff]
  rintro (y | d) hx
  · obtain ⟨r, hr_pos, hr⟩ := distDeltaToAd_pos_of_not_mem_setA data y.property
    refine ⟨r, hr_pos, fun w hw ⟨d, hd⟩ ↦ ?_⟩
    subst hd
    rw [Metric.mem_ball] at hw
    change distDeltaToAd data d y.val < r at hw
    linarith [hr d]
  · exact False.elim (hx (mem_range_self d))

theorem dist_mark_mark (data : TestFamilyData) {d₁ d₂ : ℕ} (hne : d₁ ≠ d₂) :
    dist (QuotX.mark d₁ : QuotX data) (.mark d₂) = 1 := by
  change distX data (.mark d₁) (.mark d₂) = 1
  simp only [distX, hne, ↓reduceIte]

/-- The inclusion `QuotX.unm : ↥(setAᶜ) → QuotX data` is an open embedding onto `(setDX data)ᶜ`. -/
theorem isOpenEmbedding_unm (data : TestFamilyData) :
    IsOpenEmbedding (QuotX.unm : ↥(setAᶜ : Set BaseY) → QuotX data) := by
  have hcont : Continuous (QuotX.unm : ↥(setAᶜ : Set BaseY) → QuotX data) := by
    have hEq : (QuotX.unm : ↥(setAᶜ : Set BaseY) → QuotX data) =
        fun y ↦ quotMap data y.val := funext fun y ↦ (quotMap_of_not_mem_setA data y.property).symm
    rw [hEq]
    exact (continuous_quotMap data).comp continuous_subtypeVal
  have hinj : Function.Injective (QuotX.unm : ↥(setAᶜ : Set BaseY) → QuotX data) :=
    QuotX.unm_injective
  have hopen : IsOpenMap (QuotX.unm : ↥(setAᶜ : Set BaseY) → QuotX data) := by
    intro U hUo
    rw [Metric.isOpen_iff]
    rintro _ ⟨y, hyU, rfl⟩
    obtain ⟨U', hU'o, hU'eq⟩ := isOpen_induced_iff.mp hUo
    let := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
    have hyU' : y.val ∈ U' := (Set.ext_iff.mp hU'eq y).mpr hyU
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hU'o y.val hyU'
    obtain ⟨r, hr_pos, hr⟩ := distDeltaToAd_pos_of_not_mem_setA data y.property
    let ρ := min (min r ε) (1 / 2)
    have hρ_pos : 0 < ρ := lt_min (lt_min hr_pos hε) (by norm_num)
    refine ⟨ρ, hρ_pos, fun w hw ↦ ?_⟩
    rw [Metric.mem_ball] at hw
    cases w with
    | mark d =>
      change distDeltaToAd data d y.val < ρ at hw
      have hle : ρ ≤ r := (min_le_left _ _).trans (min_le_left _ _)
      linarith [hr d]
    | unm y' =>
      have hlt_r : distX data (.unm y') (.unm y) < r :=
        lt_of_lt_of_le hw ((min_le_left _ _).trans (min_le_left _ _))
      rw [distX_comm] at hlt_r
      have hEq := distX_eq_deltaY_of_lt data hr hlt_r
      have hlt1 : deltaY data y.val y'.val < 1 := by
        rw [← hEq]
        exact lt_of_lt_of_le (by rwa [dist_comm] at hw)
          (by linarith [min_le_right (min r ε) (1 / 2)])
      have hd0 : distY0 y.val y'.val < ε := by
        have h1 := distY0_le_deltaY_of_lt_one data hlt1
        have h2 : deltaY data y.val y'.val < ε := by
          rw [← hEq]
          exact lt_of_lt_of_le (by rwa [dist_comm] at hw)
            ((min_le_left _ _).trans (min_le_right _ _))
        linarith
      have hy'U' : y'.val ∈ U' := hball (by rwa [Metric.mem_ball, dist_comm])
      exact ⟨y', (Set.ext_iff.mp hU'eq y').mp hy'U', rfl⟩
  exact IsOpenEmbedding.of_continuous_injective_isOpenMap hcont hinj hopen

/-- `QuotX data` is separable as the continuous surjective image of `BaseY`. -/
instance instSeparableSpaceQuotX (data : TestFamilyData) : SeparableSpace (QuotX data) := by
  obtain ⟨s, hs_cnt, hs_dense⟩ := TopologicalSpace.exists_countable_dense BaseY
  refine ⟨⟨quotMap data '' s, hs_cnt.image _, ?_⟩⟩
  rw [dense_iff_closure_eq]
  have h1 : range (quotMap data) ⊆ closure (quotMap data '' s) := by
    rw [← image_univ, ← hs_dense.closure_eq]
    exact image_closure_subset_closure_image (continuous_quotMap data)
  rw [(surjective_quotMap data).range_eq] at h1
  exact subset_antisymm (subset_univ _) h1

/-- `QuotX data` is complete: a Cauchy sequence either approaches `D_X` (and its nearest marks
stabilize by unit separation) or stays bounded away from `D_X` (so its lifts are `δ₀`-Cauchy). -/
instance instCompleteSpaceQuotX (data : TestFamilyData) : CompleteSpace (QuotX data) := by
  refine Metric.complete_of_cauchySeq_tendsto fun u hu ↦ ?_
  -- Case 1: `∀ ε > 0, ∃ N, ∀ n ≥ N, ∃ d, dist (u n) (.mark d) < ε` (approaches `D_X`).
  by_cases hnear : ∀ ε > 0, ∃ N : ℕ, ∀ n ≥ N, ∃ d : ℕ, dist (u n) (.mark d) < ε
  · obtain ⟨N₁, hN₁⟩ := Metric.cauchySeq_iff.mp hu (1 / 4) (by norm_num)
    obtain ⟨N₂, hN₂⟩ := hnear (1 / 4) (by norm_num)
    let N₀ := max N₁ N₂
    obtain ⟨d₀, hd₀⟩ := hN₂ N₀ (le_max_right _ _)
    refine ⟨.mark d₀, Metric.tendsto_atTop.mpr fun ε hε ↦ ?_⟩
    obtain ⟨M, hM⟩ := hnear (min ε (1 / 4)) (lt_min hε (by norm_num))
    refine ⟨max N₀ M, fun n hn ↦ ?_⟩
    obtain ⟨d, hd⟩ := hM n (le_trans (le_max_right _ _) hn)
    have hdd : d = d₀ := by
      by_contra hne
      have h1 := dist_mark_mark data hne
      have htri1 := dist_triangle (QuotX.mark d : QuotX data) (u n) (.mark d₀)
      have htri2 := dist_triangle (u n) (u N₀) (.mark d₀)
      have hc := hN₁ n (le_trans (le_max_left _ _) (le_trans (le_max_left _ _) hn))
        N₀ (le_max_left _ _)
      rw [dist_comm (QuotX.mark d) (u n)] at htri1
      have hd_le : dist (u n) (.mark d) < 1 / 4 := lt_of_lt_of_le hd (min_le_right _ _)
      linarith
    subst hdd
    exact lt_of_lt_of_le hd (min_le_left _ _)
  · -- Case 2: there is `ε₀ > 0` such that infinitely often `∀ d, ε₀ ≤ dist (u n) (.mark d)`.
    push Not at hnear
    obtain ⟨ε₀, hε₀, hinf⟩ := hnear
    -- Since `u` is Cauchy, a tail stays at distance `≥ ε₀ / 2` from every mark `.mark d`!
    obtain ⟨N₁, hN₁⟩ := Metric.cauchySeq_iff.mp hu (min (ε₀ / 2) (1 / 2))
      (lt_min (by linarith) (by norm_num))
    obtain ⟨k₀, hk₀, hfar⟩ := hinf N₁
    have htail_far : ∀ n ≥ N₁, ∀ d : ℕ, ε₀ / 2 < dist (u n) (.mark d) := fun n hn d ↦ by
      have htri := dist_triangle (u k₀) (u n) (.mark d)
      have hc := hN₁ k₀ hk₀ n hn
      have hc1 : dist (u k₀) (u n) < ε₀ / 2 := lt_of_lt_of_le hc (min_le_left _ _)
      linarith [hfar d]
    -- Hence for every `n ≥ N₁`, `u n` is unmarked: `u n = .unm (y n)`.
    have hunm : ∀ n ≥ N₁, ∃ y : ↥(setAᶜ : Set BaseY), u n = .unm y := fun n hn ↦ by
      cases h : u n with
      | unm y => exact ⟨y, rfl⟩
      | mark d =>
        have h1 := htail_far n hn d
        rw [h, dist_self] at h1
        linarith
    -- Define the lifted sequence `w : ℕ → BaseY` on the tail `n ≥ N₁`.
    let w : ℕ → BaseY := fun n ↦
      if h : n ≥ N₁ then (hunm n h).choose.val else (hunm N₁ le_rfl).choose.val
    have hw_mem : ∀ n ≥ N₁, w n ∈ setAᶜ := fun n hn ↦ by
      simp only [w, hn, ↓reduceDIte]
      exact (hunm n hn).choose.property
    have hw_eq : ∀ n (hn : n ≥ N₁), u n = .unm ⟨w n, hw_mem n hn⟩ := fun n hn ↦ by
      simp only [w, hn, ↓reduceDIte]
      exact (hunm n hn).choose_spec
    -- Show `w` is Cauchy in `distY0` (using the upgraded complete metric on `BaseY`).
    let mY := TopologicalSpace.upgradeIsCompletelyMetrizable BaseY
    have hw_cauchy : @CauchySeq BaseY ℕ mY.toUniformSpace _ w := by
      rw [@Metric.cauchySeq_iff BaseY ℕ mY.toPseudoMetricSpace]
      intro ε hε
      obtain ⟨N₂, hN₂⟩ := Metric.cauchySeq_iff.mp hu (min (min ε (ε₀ / 2)) (1 / 2))
        (lt_min (lt_min hε (by linarith)) (by norm_num))
      refine ⟨max N₁ N₂, fun m hm n hn ↦ ?_⟩
      have hm1 : m ≥ N₁ := le_trans (le_max_left _ _) hm
      have hn1 : n ≥ N₁ := le_trans (le_max_left _ _) hn
      have hcmn := hN₂ m (le_trans (le_max_right _ _) hm) n (le_trans (le_max_right _ _) hn)
      have hwm := hw_eq m hm1
      have hwn := hw_eq n hn1
      have hfar_m : ∀ d : ℕ, ε₀ / 2 ≤ distDeltaToAd data d (w m) := fun d ↦ by
        have h1 := htail_far m hm1 d
        rw [hwm] at h1
        exact h1.le
      have hlt_r : distX data (.unm ⟨w m, hw_mem m hm1⟩) (.unm ⟨w n, hw_mem n hn1⟩) < ε₀ / 2 := by
        rw [← hwm, ← hwn]
        exact lt_of_lt_of_le hcmn ((min_le_left _ _).trans (min_le_right _ _))
      have hEq_d := distX_eq_deltaY_of_lt data hfar_m hlt_r
      have hlt1 : deltaY data (w m) (w n) < 1 := by
        rw [← hEq_d, ← hwm, ← hwn]
        exact lt_of_lt_of_le hcmn (by linarith [min_le_right (min ε (ε₀ / 2)) (1 / 2)])
      have hle0 := distY0_le_deltaY_of_lt_one data hlt1
      have hlt_eps : deltaY data (w m) (w n) < ε := by
        rw [← hEq_d, ← hwm, ← hwn]
        exact lt_of_lt_of_le hcmn ((min_le_left _ _).trans (min_le_left _ _))
      exact lt_of_le_of_lt hle0 hlt_eps
    obtain ⟨yLim, hyLim⟩ :=
      @CompleteSpace.complete BaseY mY.toUniformSpace mY.toCompleteSpace _ hw_cauchy
    refine ⟨quotMap data yLim, ?_⟩
    have hqt : Tendsto (fun n ↦ quotMap data (w n)) atTop (𝓝 (quotMap data yLim)) :=
      ((continuous_quotMap data).continuousAt.tendsto).comp hyLim
    refine hqt.congr' ?_
    filter_upwards [Filter.eventually_ge_atTop N₁] with n hn
    rw [hw_eq n hn, quotMap_of_not_mem_setA data]

/-- `QuotX data` is a Polish space. -/
instance instPolishSpaceQuotX (data : TestFamilyData) : PolishSpace (QuotX data) := ⟨⟩

/-- The `1`-Lipschitz projection `π : QuotX data → K` descending `uMap data`. -/
def piX (data : TestFamilyData) : QuotX data → K
  | .unm y => uMap data y.val
  | .mark d => markedPt d

theorem piX_quotMap (data : TestFamilyData) (y : BaseY) :
    piX data (quotMap data y) = uMap data y := by
  by_cases hy : y ∈ setA
  · rw [quotMap_of_mem_setA data hy, piX, uMap_eq_markedPt_of_mem_setA data hy]
  · rw [quotMap_of_not_mem_setA data hy, piX]

theorem rhoK_piX_le_dist (data : TestFamilyData) (x₁ x₂ : QuotX data) :
    rhoK (piX data x₁) (piX data x₂) ≤ dist x₁ x₂ := by
  change rhoK (piX data x₁) (piX data x₂) ≤ distX data x₁ x₂
  cases x₁ with
  | mark d₁ =>
    cases x₂ with
    | mark d₂ =>
      simp only [piX, distX]
      split_ifs with h
      · subst h; rw [rhoK_self]
      · exact rhoK_le_one _ _
    | unm y₂ =>
      simp only [piX, distX]
      rw [rhoK_comm]
      exact rhoK_markedPt_le_distDeltaToAd data d₁ y₂.val
  | unm y₁ =>
    cases x₂ with
    | mark d₂ =>
      simp only [piX, distX]
      exact rhoK_markedPt_le_distDeltaToAd data d₂ y₁.val
    | unm y₂ =>
      simp only [piX, distX]
      refine le_min (rhoK_le_deltaY data y₁.val y₂.val) (le_ciInf fun d ↦ ?_)
      have h1 := rhoK_markedPt_le_distDeltaToAd data d y₁.val
      have h2 := rhoK_markedPt_le_distDeltaToAd data d y₂.val
      have htri := rhoK_triangle (uMap data y₁.val) (markedPt d) (uMap data y₂.val)
      rw [rhoK_comm (markedPt d)] at htri
      linarith

theorem continuous_piX (data : TestFamilyData) : Continuous (piX data) := by
  rw [continuous_iff_continuousAt]
  intro x₀
  let := TopologicalSpace.upgradeIsCompletelyMetrizable K
  rw [ContinuousAt, Metric.tendsto_nhds]
  intro ε hε
  refine Filter.mem_of_superset
    (Metric.ball_mem_nhds x₀ (lt_min hε (by norm_num : (0 : ℝ) < 1 / 2))) fun x hx ↦ ?_
  rw [Metric.mem_ball] at hx
  have hρ := rhoK_piX_le_dist data x x₀
  have hlt1 : rhoK (piX data x) (piX data x₀) < 1 :=
    lt_of_le_of_lt hρ (lt_of_lt_of_le hx (by linarith [min_le_right ε (1 / 2)]))
  have hEq : rhoK (piX data x) (piX data x₀) = distK (piX data x) (piX data x₀) := by
    by_contra hne
    have hge : 1 ≤ distK (piX data x) (piX data x₀) := by
      by_contra hlt; exact hne (min_eq_right (not_le.mp hlt).le)
    have : rhoK (piX data x) (piX data x₀) = 1 := min_eq_left hge
    linarith
  change distK (piX data x) (piX data x₀) < ε
  rw [← hEq]
  exact lt_of_le_of_lt hρ (lt_of_lt_of_le hx (min_le_left _ _))

theorem piX_mem_M0 (data : TestFamilyData) (x : QuotX data) : piX data x ∈ data.M₀ := by
  cases x with
  | unm y => exact data.h_range y.val.1 (mem_range_self _)
  | mark d =>
    obtain ⟨y, hy⟩ := setAd_nonempty data d
    have h1 : uMap data y = markedPt d := by
      rw [uMap_eq_markedPt_of_mem_setA data hy.1, hy.2]
    rw [piX, ← h1]
    exact data.h_range y.1 (mem_range_self _)

theorem piX_preimage_markedPt (data : TestFamilyData) (d : ℕ) :
    piX data ⁻¹' {markedPt d} = {.mark d} := by
  ext x
  simp only [mem_preimage, mem_singleton_iff]
  cases x with
  | mark d' =>
    change markedPt d' = markedPt d ↔ (QuotX.mark d' : QuotX data) = .mark d
    exact ⟨fun h ↦ congrArg QuotX.mark (markedPt_injective h),
      fun h ↦ congrArg markedPt (QuotX.mark_injective h)⟩
  | unm y =>
    change uMap data y.val = markedPt d ↔ (QuotX.unm y : QuotX data) = .mark d
    refine ⟨fun hEq ↦ False.elim ?_, fun h ↦ by cases h⟩
    have hyA : y.val ∈ setA :=
      (Set.ext_iff.mp (uMap_preimage_D data) y.val).mp ⟨d, hEq.symm⟩
    exact y.property hyA

end TopologyByExample.PolishBiconnectedVL
