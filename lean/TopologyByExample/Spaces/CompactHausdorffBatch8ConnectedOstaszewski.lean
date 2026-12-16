/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Topology.Compactness.Compact
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Separation.GDelta
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.OnePointCompletelyNormal
public import TopologyByExample.Theorems.ParacompactScattered
public import TopologyByExample.Theorems.Separation

/-!
# Connected Ostaszewski continuum under diamond

Under Jensen's diamond principle (`OrdinalCombinatorics.Diamond`), this file constructs a
**connected Ostaszewski continuum** `TopologyByExample.ConnectedOstaszewski.Space h : Type`: a
compact Hausdorff continuum of cardinality `𝔠` and weight at most `𝔠` that is completely normal,
hereditarily separable, countably tight, and sequentially compact (with a nontrivial convergent
sequence), yet is not sequential (hence neither Fréchet–Urysohn, radial, first countable,
metrizable, perfectly normal, hereditarily paracompact, linearly orderable, dyadic, Eberlein
compact, Corson compact, scattered, zero-dimensional, extremally disconnected, an F-space, nor
containing `βℕ`).

The space is constructed as a closed connected inverse limit inside `ω₁ → [0, 1]` by splitting
solely the constant-`0` point `∞` at every positive stage `α < ω₁` into `[0, 1]` via a continuous
piecewise-linear annulus map of a stage pseudometric `distBelow` governed by a diamond sequence.
Every point other than `∞` has a least non-zero coordinate, after which all higher coordinates are
uniquely determined, so the complement `L = X \ {∞}` is an increasing union of open
second-countable subspaces `U_α` and has cardinality `𝔠`. Under the diamond sealing property, any
subset of `L` with `∞` in its closure contains a countable subset whose closure contains an entire
tail `X \ U_α`, yielding hereditary separability, perfect normality of `L` (hence complete
normality of `X`), sequential compactness of `L` and `X`, and non-sequentiality of `X`.

All 28 properties of the Compact Hausdorff spaces study are established for
`TopologyByExample.ConnectedOstaszewski.Space h`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.ConnectedOstaszewski

open OrdinalCombinatorics

/-- Local alias for the first uncountable ordinal from `OrdinalCombinatorics`. -/
private abbrev StageOrd : Type := OrdinalCombinatorics.OmegaOne

/-- Bottom element on `StageOrd` from its well-founded linear order. -/
local instance : OrderBot OrdinalCombinatorics.OmegaOne :=
  WellFoundedLT.toOrderBot OrdinalCombinatorics.OmegaOne

/-- Successor order on `StageOrd` from its well-founded linear order. -/
local instance : SuccOrder OrdinalCombinatorics.OmegaOne :=
  SuccOrder.ofLinearWellFoundedLT OrdinalCombinatorics.OmegaOne

/-! ### Ambient Tychonoff cube, projections, agreement, boxes, and stage pseudometric -/

/-- The closed unit interval `[0, 1]`. -/
private abbrev UnitI : Type := unitInterval

/-- The ambient Tychonoff cube `ω₁ → [0, 1]` (`Type 0`). -/
private abbrev Ambient : Type := StageOrd → UnitI

/-- The distinguished constant-`0` point `∞` in `Ambient`, split at every positive stage. -/
private def infty : Ambient := fun _ ↦ (0 : UnitI)

/-- Coordinate projection onto coordinates strictly below `α`. -/
private def proj (α : StageOrd) (x : Ambient) : Iio α → UnitI :=
  fun ξ ↦ x ξ.val

/-- Two points of `Ambient` agree strictly below `α`. -/
private def Agree (α : StageOrd) (x y : Ambient) : Prop :=
  ∀ ξ < α, x ξ = y ξ

/-- A subset of `Ambient` depends only on coordinates strictly below `α`. -/
private def SatBelow (α : StageOrd) (S : Set Ambient) : Prop :=
  ∀ ⦃x y : Ambient⦄, Agree α x y → (x ∈ S ↔ y ∈ S)

private theorem cof_stageOrd_ne_aleph0 : Order.cof StageOrd ≠ ℵ₀ := by
  simpa only [StageOrd, OrdinalCombinatorics.OmegaOne, RudinDowker.cof_index,
    Nat.cast_zero, zero_add] using Cardinal.aleph0_lt_aleph_one.ne'

private theorem cardinal_stageOrd : #StageOrd = ℵ₁ := by
  simpa only [StageOrd, OrdinalCombinatorics.OmegaOne, Nat.cast_zero, zero_add] using
    RudinDowker.cardinal_index 0

private theorem countable_Iio_stageOrd (α : StageOrd) : (Iio α).Countable :=
  Set.to_countable (Iio α)

private theorem finset_sup_lt {ι : Type*} {F : Finset ι} {f : ι → StageOrd} {b : StageOrd}
    (hb : ⊥ < b) (h : ∀ a ∈ F, f a < b) : F.sup f < b :=
  (Finset.sup_lt_iff hb).2 h

private theorem agree_refl (α : StageOrd) (x : Ambient) : Agree α x x :=
  fun _ _ ↦ rfl

private theorem agree_symm {α : StageOrd} {x y : Ambient} (h : Agree α x y) : Agree α y x :=
  fun ξ hξ ↦ (h ξ hξ).symm

private theorem agree_trans {α : StageOrd} {x y z : Ambient}
    (h1 : Agree α x y) (h2 : Agree α y z) : Agree α x z :=
  fun ξ hξ ↦ (h1 ξ hξ).trans (h2 ξ hξ)

private theorem agree_mono {β α : StageOrd} (hβα : β ≤ α) {x y : Ambient}
    (h : Agree α x y) : Agree β x y :=
  fun ξ hξ ↦ h ξ (lt_of_lt_of_le hξ hβα)

private theorem agree_iff_proj_eq {α : StageOrd} {x y : Ambient} :
    Agree α x y ↔ proj α x = proj α y := by
  constructor
  · intro h; funext ξ; exact h ξ.val ξ.property
  · intro h ξ hξ; exact congrFun h ⟨ξ, hξ⟩

private theorem continuous_proj (α : StageOrd) : Continuous (proj α) :=
  continuous_pi fun ξ ↦ continuous_apply ξ.val

private theorem satBelow_inter {α : StageOrd} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∩ T) :=
  fun _ _ hxy ↦ and_congr (hS hxy) (hT hxy)

private theorem satBelow_not_agree (α : StageOrd) (p : Ambient) :
    SatBelow α {y : Ambient | ¬ Agree α y p} :=
  fun _ _ hxy ↦ not_congr ⟨fun h ↦ agree_trans (agree_symm hxy) h, fun h ↦ agree_trans hxy h⟩

private theorem isClosed_agree (α : StageOrd) (p : Ambient) :
    IsClosed {x : Ambient | Agree α x p} := by
  have hEq : {x : Ambient | Agree α x p} = proj α ⁻¹' {proj α p} := by
    ext x
    simp [agree_iff_proj_eq]
  rw [hEq]
  exact isClosed_singleton.preimage (continuous_proj α)

/-- A fixed countable dense sequence in `[0, 1]`. -/
private def denseUnitI (k : ℕ) : UnitI :=
  TopologicalSpace.denseSeq UnitI k

private theorem dense_range_denseUnitI : Dense (range denseUnitI) :=
  TopologicalSpace.denseRange_denseSeq UnitI

/-- `[0, 1]` has no isolated points: every open neighbourhood of `t` contains a distinct point. -/
private theorem exists_ne_in_open_unitI {V : Set UnitI} (hVo : IsOpen V) {t : UnitI} (htV : t ∈ V) :
    ∃ t' ∈ V, t' ≠ t := by
  rw [isOpen_induced_iff] at hVo
  rcases hVo with ⟨W, hWo, rfl⟩
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hWo t.val htV
  let δ : ℝ := min (ε / 2) (1 / 2)
  have hδpos : 0 < δ := lt_min (half_pos hε) (by norm_num)
  have hδlt : δ < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hδhalf : δ ≤ 1 / 2 := min_le_right _ _
  by_cases hle : (t : ℝ) ≤ 1 / 2
  · let t' : UnitI := ⟨(t : ℝ) + δ, ⟨by linarith [t.property.1], by linarith⟩⟩
    refine ⟨t', hball ?_, fun h ↦ by
      have hval : (t : ℝ) + δ = (t : ℝ) := congrArg Subtype.val h
      linarith⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have hsub : (t : ℝ) + δ - (t : ℝ) = δ := by ring
    rw [hsub, abs_of_pos hδpos]
    exact hδlt
  · let t' : UnitI := ⟨(t : ℝ) - δ, ⟨by linarith, by linarith [t.property.2]⟩⟩
    refine ⟨t', hball ?_, fun h ↦ by
      have hval : (t : ℝ) - δ = (t : ℝ) := congrArg Subtype.val h
      linarith⟩
    rw [Metric.mem_ball, Real.dist_eq]
    have hsub : (t : ℝ) - δ - (t : ℝ) = -δ := by ring
    rw [hsub, abs_neg, abs_of_pos hδpos]
    exact hδlt

/-- Every open neighbourhood of `x` in `Ambient` contains a basic product open box. -/
private theorem exists_box_subset {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hxU : x ∈ U) :
    ∃ (I : Finset StageOrd) (u : StageOrd → Set UnitI),
      (∀ ξ ∈ I, IsOpen (u ξ) ∧ x ξ ∈ u ξ) ∧
      {y : Ambient | ∀ ξ ∈ I, y ξ ∈ u ξ} ⊆ U := by
  rw [isOpen_pi_iff] at hUo
  obtain ⟨I, u, hu, hIU⟩ := hUo x hxU
  exact ⟨I, u, hu, fun y hy ↦ hIU hy⟩

/-- Every open neighbourhood of `x` that is saturated below `α` contains a product box depending
only on finitely many coordinates strictly below `α`. -/
private theorem exists_box_below {α : StageOrd} {x : Ambient} {U : Set Ambient}
    (hUo : IsOpen U) (hUsat : SatBelow α U) (hxU : x ∈ U) :
    ∃ (I : Finset (Iio α)) (u : Iio α → Set UnitI),
      (∀ ξ ∈ I, IsOpen (u ξ) ∧ x ξ.val ∈ u ξ) ∧
      {y : Ambient | ∀ ξ ∈ I, y ξ.val ∈ u ξ} ⊆ U := by
  classical
  obtain ⟨I₀, u₀, hu₀, hI₀⟩ := exists_box_subset hUo hxU
  let I : Finset (Iio α) :=
    I₀.attach.biUnion fun ξ ↦ if h : ξ.val < α then {⟨ξ.val, h⟩} else ∅
  let u : Iio α → Set UnitI := fun ξ ↦ u₀ ξ.val
  refine ⟨I, u, ?_, fun y hy ↦ ?_⟩
  · intro ξ hξ
    rcases Finset.mem_biUnion.1 hξ with ⟨ξ₀, _, hmem⟩
    split_ifs at hmem with hlt
    · have hEq : ξ = ⟨ξ₀.val, hlt⟩ := Finset.mem_singleton.1 hmem
      subst hEq
      exact hu₀ ξ₀.val ξ₀.property
    · exact (Finset.notMem_empty _ hmem).elim
  · let z : Ambient := fun ξ ↦ if ξ < α then y ξ else x ξ
    have hzy : Agree α z y := fun ξ hξ ↦ by simp [z, hξ]
    rw [← hUsat hzy]
    apply hI₀
    intro ξ hξ
    dsimp only [z]
    split_ifs with hlt
    · exact hy ⟨ξ, hlt⟩ (Finset.mem_biUnion.2 ⟨⟨ξ, hξ⟩, Finset.mem_attach _ _, by simp [hlt]⟩)
    · exact (hu₀ ξ hξ).2

private theorem isOpen_box {α : StageOrd} (I : Finset (Iio α)) (u : Iio α → Set UnitI)
    (hu : ∀ ξ ∈ I, IsOpen (u ξ)) :
    IsOpen {y : Ambient | ∀ ξ ∈ I, y ξ.val ∈ u ξ} := by
  have hEq : {y : Ambient | ∀ ξ ∈ I, y ξ.val ∈ u ξ} =
      ⋂ ξ ∈ I, (fun y : Ambient ↦ y ξ.val) ⁻¹' (u ξ) := by
    ext y; simp
  rw [hEq]
  exact isOpen_biInter_finset fun ξ hξ ↦ (hu ξ hξ).preimage (continuous_apply ξ.val)

private theorem satBelow_box {α : StageOrd} (I : Finset (Iio α)) (u : Iio α → Set UnitI) :
    SatBelow α {y : Ambient | ∀ ξ ∈ I, y ξ.val ∈ u ξ} := by
  intro y₁ y₂ hy
  simp only [mem_ofPred_eq]
  exact forall₂_congr fun ξ _ ↦ by rw [hy ξ.val ξ.property]

/-- Splitting an open neighbourhood saturated below `β` across a cover step `γ ⋖ β` into a
`SatBelow γ` open set and an open neighbourhood of the `γ`-coordinate. -/
private theorem exists_split_box_below {γ β : StageOrd} (hγβ : CovBy γ β) {w : Ambient}
    {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow β U) (hwU : w ∈ U) :
    ∃ (U_lt : Set Ambient) (V_eq : Set UnitI),
      IsOpen U_lt ∧ SatBelow γ U_lt ∧ w ∈ U_lt ∧
      IsOpen V_eq ∧ w γ ∈ V_eq ∧
      ∀ z : Ambient, z ∈ U_lt → z γ ∈ V_eq → z ∈ U := by
  classical
  obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hwU
  let I_lt : Finset (Iio γ) :=
    I.attach.biUnion fun ξ ↦ if h : ξ.val.val < γ then {⟨ξ.val.val, h⟩} else ∅
  let u_lt : Iio γ → Set UnitI := fun ξ ↦ u ⟨ξ.val, ξ.property.trans hγβ.lt⟩
  let U_lt : Set Ambient := {z : Ambient | ∀ ξ ∈ I_lt, z ξ.val ∈ u_lt ξ}
  let V_eq : Set UnitI := if h : ⟨γ, hγβ.lt⟩ ∈ I then u ⟨γ, hγβ.lt⟩ else Set.univ
  have hU_lt_o : IsOpen U_lt := isOpen_box I_lt u_lt fun ξ hξ ↦ by
    rcases Finset.mem_biUnion.1 hξ with ⟨ξ₀, _, hmem⟩
    split_ifs at hmem with hlt
    · have hEq : ξ = ⟨ξ₀.val.val, hlt⟩ := Finset.mem_singleton.1 hmem
      subst hEq
      exact (hu ξ₀.val ξ₀.property).1
    · exact (Finset.notMem_empty _ hmem).elim
  have hU_lt_sat : SatBelow γ U_lt := satBelow_box I_lt u_lt
  have hwU_lt : w ∈ U_lt := fun ξ hξ ↦ by
    rcases Finset.mem_biUnion.1 hξ with ⟨ξ₀, _, hmem⟩
    split_ifs at hmem with hlt
    · have hEq : ξ = ⟨ξ₀.val.val, hlt⟩ := Finset.mem_singleton.1 hmem
      subst hEq
      exact (hu ξ₀.val ξ₀.property).2
    · exact (Finset.notMem_empty _ hmem).elim
  have hV_eq_o : IsOpen V_eq := by
    dsimp only [V_eq]; split_ifs with h
    · exact (hu _ h).1
    · exact isOpen_univ
  have hwV_eq : w γ ∈ V_eq := by
    dsimp only [V_eq]; split_ifs with h
    · exact (hu _ h).2
    · trivial
  refine ⟨U_lt, V_eq, hU_lt_o, hU_lt_sat, hwU_lt, hV_eq_o, hwV_eq,
    fun z hzU hzV ↦ hIu fun ξ hξ ↦ ?_⟩
  rcases eq_or_lt_of_le (hγβ.le_of_lt ξ.property) with hξeq | hξlt
  · have hsub : ξ = ⟨γ, hγβ.lt⟩ := Subtype.ext hξeq
    subst hsub
    simpa only [V_eq, hξ, ↓reduceDIte] using hzV
  · exact hzU ⟨ξ.val, hξlt⟩ (Finset.mem_biUnion.2
      ⟨⟨ξ, hξ⟩, Finset.mem_attach _ _, by simp [hξlt]⟩)

/-- A fixed surjection `ℕ → Iio α` whenever `⊥ < α`. -/
private def enumOrd (α : StageOrd) (hα : ⊥ < α) : ℕ → Iio α :=
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  let : Nonempty (Iio α) := ⟨⟨⊥, hα⟩⟩
  Classical.choose (exists_surjective_nat (Iio α))

private theorem enumOrd_surjective (α : StageOrd) (hα : ⊥ < α) :
    Surjective (enumOrd α hα) := by
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  let : Nonempty (Iio α) := ⟨⟨⊥, hα⟩⟩
  exact Classical.choose_spec (exists_surjective_nat (Iio α))

/-- Continuous pseudometric on `Ambient` depending only on coordinates strictly below `α`. -/
private def distBelow (α : StageOrd) (hα : ⊥ < α) (x y : Ambient) : ℝ :=
  ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) * |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)|

private theorem abs_sub_unitI_le_one (a b : UnitI) : |(a : ℝ) - (b : ℝ)| ≤ 1 := by
  rw [abs_le]
  constructor <;> linarith [a.property.1, a.property.2, b.property.1, b.property.2]

private theorem summable_half_pow_succ : Summable (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1)) :=
  (summable_geometric_two).comp_injective Nat.succ_injective

private theorem summable_distBelow_term (α : StageOrd) (hα : ⊥ < α) (x y : Ambient) :
    Summable (fun n : ℕ ↦
      (1 / 2 : ℝ) ^ (n + 1) * |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)|) := by
  refine Summable.of_nonneg_of_le (fun n ↦ ?_) (fun n ↦ ?_) summable_half_pow_succ
  · exact mul_nonneg (by positivity) (abs_nonneg _)
  · calc (1 / 2 : ℝ) ^ (n + 1) * |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)|
        ≤ (1 / 2 : ℝ) ^ (n + 1) * 1 :=
          mul_le_mul_of_nonneg_left (abs_sub_unitI_le_one _ _) (by positivity)
      _ = (1 / 2 : ℝ) ^ (n + 1) := mul_one _

private theorem distBelow_nonneg (α : StageOrd) (hα : ⊥ < α) (x y : Ambient) :
    0 ≤ distBelow α hα x y :=
  tsum_nonneg fun _ ↦ mul_nonneg (by positivity) (abs_nonneg _)

private theorem distBelow_sat_left {α : StageOrd} (hα : ⊥ < α) {x₁ x₂ y : Ambient}
    (hx : Agree α x₁ x₂) : distBelow α hα x₁ y = distBelow α hα x₂ y := by
  unfold distBelow
  congr 1
  funext n
  rw [hx (enumOrd α hα n).val (enumOrd α hα n).property]

private theorem distBelow_eq_zero_iff (α : StageOrd) (hα : ⊥ < α) (x y : Ambient) :
    distBelow α hα x y = 0 ↔ Agree α x y := by
  constructor
  · intro h ξ hξ
    obtain ⟨n, hn⟩ := enumOrd_surjective α hα ⟨ξ, hξ⟩
    have hle :
        (1 / 2 : ℝ) ^ (n + 1) *
          |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)| ≤ distBelow α hα x y :=
      (summable_distBelow_term α hα x y).le_tsum n fun _ _ ↦
        mul_nonneg (by positivity) (abs_nonneg _)
    have hnonneg :
        0 ≤ (1 / 2 : ℝ) ^ (n + 1) *
          |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)| :=
      mul_nonneg (by positivity) (abs_nonneg _)
    have hterm :
        (1 / 2 : ℝ) ^ (n + 1) *
          |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)| = 0 := by linarith
    have hpow : (1 / 2 : ℝ) ^ (n + 1) ≠ 0 := by positivity
    have habs : |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)| = 0 :=
      (mul_eq_zero.1 hterm).resolve_left hpow
    have hsub : (x (enumOrd α hα n).val : ℝ) = (y (enumOrd α hα n).val : ℝ) :=
      sub_eq_zero.1 (abs_eq_zero.1 habs)
    rw [hn] at hsub
    exact Subtype.ext hsub
  · intro h
    have hzero : ∀ n : ℕ,
        (1 / 2 : ℝ) ^ (n + 1) *
          |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)| = 0 := fun n ↦ by
      rw [h (enumOrd α hα n).val (enumOrd α hα n).property, sub_self, abs_zero, mul_zero]
    simp only [distBelow, hzero, tsum_zero]

private theorem distBelow_pos_iff (α : StageOrd) (hα : ⊥ < α) (x y : Ambient) :
    0 < distBelow α hα x y ↔ ¬ Agree α x y := by
  rw [← distBelow_eq_zero_iff α hα x y]
  exact ⟨fun h ↦ h.ne', fun h ↦ lt_of_le_of_ne (distBelow_nonneg α hα x y) (Ne.symm h)⟩

private theorem continuous_distBelow_left (α : StageOrd) (hα : ⊥ < α) (p : Ambient) :
    Continuous (fun x : Ambient ↦ distBelow α hα x p) := by
  refine continuous_tsum (fun n ↦ ?_) summable_half_pow_succ (fun n x ↦ ?_)
  · exact continuous_const.mul
      (((continuous_subtypeVal.comp (continuous_apply (enumOrd α hα n).val)).sub
        continuous_const).abs)
  · rw [Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < (1 / 2 : ℝ) ^ (n + 1)),
      abs_abs]
    calc (1 / 2 : ℝ) ^ (n + 1) * |(x (enumOrd α hα n).val : ℝ) - (p (enumOrd α hα n).val : ℝ)|
        ≤ (1 / 2 : ℝ) ^ (n + 1) * 1 :=
          mul_le_mul_of_nonneg_left (abs_sub_unitI_le_one _ _) (by positivity)
      _ = (1 / 2 : ℝ) ^ (n + 1) := mul_one _

private theorem exists_pos_distBelow_subset_of_isOpen {α : StageOrd} (hα : ⊥ < α) {p : Ambient}
    {W : Set Ambient} (hWo : IsOpen W) (hsub : {y : Ambient | Agree α y p} ⊆ W) :
    ∃ ε : ℝ, 0 < ε ∧ {y : Ambient | distBelow α hα y p < ε} ⊆ W := by
  by_cases hne : Wᶜ.Nonempty
  · have hKc : IsCompact Wᶜ := hWo.isClosed_compl.isCompact
    obtain ⟨z, hzWc, hzMin⟩ :=
      hKc.exists_isMinOn hne (continuous_distBelow_left α hα p).continuousOn
    have hpos : 0 < distBelow α hα z p :=
      (distBelow_pos_iff α hα z p).2 fun hag ↦ hzWc (hsub hag)
    refine ⟨distBelow α hα z p, hpos, fun y hy ↦ ?_⟩
    by_contra hyW
    exact not_lt.2 (hzMin hyW) hy
  · rw [not_nonempty_iff_eq_empty, compl_empty_iff] at hne
    refine ⟨1, zero_lt_one, fun _ _ ↦ by rw [hne]; trivial⟩

/-! ### Continuous piecewise-linear annulus map on `(0, ∞)` -/

/-- Clamped linear interpolation from `(x₀, y₀)` to `(x₁, y₁)` valued in `[0, 1]`. -/
private def lerpUnitI (x₀ x₁ : ℝ) (y₀ y₁ : UnitI) (t : ℝ) : UnitI :=
  let lam : ℝ := max 0 (min 1 ((t - x₀) / (x₁ - x₀)))
  ⟨(1 - lam) * (y₀ : ℝ) + lam * (y₁ : ℝ), by
    have h0 : 0 ≤ lam := le_max_left _ _
    have h1 : lam ≤ 1 := max_le zero_le_one (min_le_left _ _)
    constructor
    · nlinarith [y₀.property.1, y₁.property.1]
    · nlinarith [y₀.property.2, y₁.property.2]⟩

private theorem continuous_lerpUnitI (x₀ x₁ : ℝ) (y₀ y₁ : UnitI) :
    Continuous (lerpUnitI x₀ x₁ y₀ y₁) := by
  refine Continuous.subtype_mk ?_ _
  have hlam : Continuous (fun t : ℝ ↦ max 0 (min 1 ((t - x₀) / (x₁ - x₀)))) :=
    continuous_const.max (continuous_const.min ((continuous_id.sub continuous_const).div_const _))
  exact ((continuous_const.sub hlam).mul continuous_const).add (hlam.mul continuous_const)

private theorem lerpUnitI_of_le {x₀ x₁ : ℝ} (hx : x₀ < x₁) (y₀ y₁ : UnitI) {t : ℝ} (ht : t ≤ x₀) :
    lerpUnitI x₀ x₁ y₀ y₁ t = y₀ := by
  apply Subtype.ext
  dsimp only [lerpUnitI]
  have hdiv : (t - x₀) / (x₁ - x₀) ≤ 0 := div_nonpos_of_nonpos_of_nonneg (by linarith) (by linarith)
  have hmin : min (1 : ℝ) ((t - x₀) / (x₁ - x₀)) ≤ 0 := (min_le_right _ _).trans hdiv
  rw [max_eq_left hmin]
  ring

private theorem lerpUnitI_of_ge {x₀ x₁ : ℝ} (hx : x₀ < x₁) (y₀ y₁ : UnitI) {t : ℝ} (ht : x₁ ≤ t) :
    lerpUnitI x₀ x₁ y₀ y₁ t = y₁ := by
  apply Subtype.ext
  dsimp only [lerpUnitI]
  have hdiv : 1 ≤ (t - x₀) / (x₁ - x₀) := (one_le_div (by linarith)).2 (by linarith)
  rw [min_eq_left hdiv, max_eq_right zero_le_one]
  ring

/-- Piecewise-linear function on `(0, ∞)` equal to `v r` on every annulus `[a r, b r]` and linearly
interpolating on each gap `[b (r + 1), a r]`. -/
private def annulusMap (a b : ℕ → ℝ) (v : ℕ → UnitI) (t : ℝ) : UnitI := by
  classical
  exact if b 0 ≤ t then v 0
  else if h : ∃ r : ℕ, b (r + 1) < t then
    let r := Nat.find h
    lerpUnitI (b (r + 1)) (a r) (v (r + 1)) (v r) t
  else v 0

private theorem seq_anti_of_step {a b : ℕ → ℝ}
    (hab : ∀ r, a r < b r) (hba : ∀ r, b (r + 1) < a r) :
    StrictAnti b :=
  strictAnti_nat_of_succ_lt fun r ↦ (hba r).trans (hab r)

private theorem exists_lt_of_le_half_pow {b : ℕ → ℝ} (hb_le : ∀ r, b r ≤ (1 / 2 : ℝ) ^ r)
    {t : ℝ} (ht : 0 < t) : ∃ r : ℕ, b r < t := by
  obtain ⟨r, hr⟩ := exists_pow_lt_of_lt_one ht (by norm_num : (1 / 2 : ℝ) < 1)
  exact ⟨r, (hb_le r).trans_lt hr⟩

private theorem annulusMap_eq_of_mem_Icc {a b : ℕ → ℝ} {v : ℕ → UnitI}
    (hab : ∀ r, a r < b r) (hba : ∀ r, b (r + 1) < a r)
    {r : ℕ} {t : ℝ} (hat : a r ≤ t) (htb : t ≤ b r) :
    annulusMap a b v t = v r := by
  classical
  have hbAnti : StrictAnti b := seq_anti_of_step hab hba
  dsimp only [annulusMap]
  by_cases h0 : b 0 ≤ t
  · have hr0 : r = 0 := by
      by_contra hne
      have hlt : b r < b 0 := hbAnti (Nat.pos_of_ne_zero hne)
      linarith
    subst hr0
    simp only [h0, ↓reduceIte]
  · simp only [h0, ↓reduceIte]
    have hex : ∃ k : ℕ, b (k + 1) < t := ⟨r, (hba r).trans_le hat⟩
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    have hfind : Nat.find hex = r := by
      apply le_antisymm
      · exact Nat.find_min' hex ((hba r).trans_le hat)
      · by_contra hlt
        push Not at hlt
        have hspec : b (Nat.find hex + 1) < t := Nat.find_spec hex
        have hle : Nat.find hex + 1 ≤ r := hlt
        have hbge : b r ≤ b (Nat.find hex + 1) := hbAnti.antitone hle
        linarith
    rw [hfind]
    exact lerpUnitI_of_ge (hba r) (v (r + 1)) (v r) hat

private theorem annulusMap_eq_of_gt_a0 {a b : ℕ → ℝ} {v : ℕ → UnitI}
    (hab : ∀ r, a r < b r) (hba : ∀ r, b (r + 1) < a r)
    {t : ℝ} (ht : a 0 < t) :
    annulusMap a b v t = v 0 := by
  by_cases h0 : b 0 ≤ t
  · classical
    dsimp only [annulusMap]
    simp only [h0, ↓reduceIte]
  · exact annulusMap_eq_of_mem_Icc hab hba ht.le (le_of_not_ge h0)

private theorem annulusMap_eq_lerp_of_mem_Ioo {a b : ℕ → ℝ} {v : ℕ → UnitI}
    (hab : ∀ r, a r < b r) (hba : ∀ r, b (r + 1) < a r)
    {r : ℕ} {t : ℝ} (ht1 : a (r + 1) < t) (ht2 : t < b r) :
    annulusMap a b v t = lerpUnitI (b (r + 1)) (a r) (v (r + 1)) (v r) t := by
  classical
  have hbAnti : StrictAnti b := seq_anti_of_step hab hba
  by_cases hle : t ≤ b (r + 1)
  · rw [annulusMap_eq_of_mem_Icc hab hba ht1.le hle,
      lerpUnitI_of_le (hba r) (v (r + 1)) (v r) hle]
  · push Not at hle
    have hnot0 : ¬ b 0 ≤ t := not_le.2 (ht2.trans_le (hbAnti.antitone (Nat.zero_le r)))
    dsimp only [annulusMap]
    simp only [hnot0, ↓reduceIte]
    have hex : ∃ k : ℕ, b (k + 1) < t := ⟨r, hle⟩
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    have hfind : Nat.find hex = r := by
      apply le_antisymm
      · exact Nat.find_min' hex hle
      · by_contra hlt
        push Not at hlt
        have hspec : b (Nat.find hex + 1) < t := Nat.find_spec hex
        have hle' : Nat.find hex + 1 ≤ r := hlt
        have hbge : b r ≤ b (Nat.find hex + 1) := hbAnti.antitone hle'
        linarith
    rw [hfind]

private theorem continuousAt_annulusMap {a b : ℕ → ℝ} {v : ℕ → UnitI}
    (hab : ∀ r, a r < b r) (hba : ∀ r, b (r + 1) < a r)
    (hb_le : ∀ r, b r ≤ (1 / 2 : ℝ) ^ r) {t : ℝ} (ht : 0 < t) :
    ContinuousAt (annulusMap a b v) t := by
  classical
  by_cases hgt : a 0 < t
  · refine (continuousAt_const (y := v 0)).congr ?_
    filter_upwards [isOpen_Ioi.mem_nhds hgt] with s hs
    exact (annulusMap_eq_of_gt_a0 hab hba hs).symm
  · push Not at hgt
    have hex : ∃ r : ℕ, a (r + 1) < t := by
      obtain ⟨k, hk⟩ := exists_lt_of_le_half_pow hb_le ht
      exact ⟨k, ((hab (k + 1)).trans ((hba k).trans (hab k))).trans hk⟩
    let r := Nat.find hex
    have h1 : a (r + 1) < t := Nat.find_spec hex
    have h2 : t < b r := by
      cases hr : r with
      | zero => exact hgt.trans_lt (hab 0)
      | succ r' =>
        have hnot : ¬ a (r' + 1) < t := Nat.find_min hex (by omega)
        exact (not_lt.1 hnot).trans_lt (hab (r' + 1))
    refine (continuous_lerpUnitI (b (r + 1)) (a r) (v (r + 1)) (v r)).continuousAt.congr ?_
    filter_upwards [isOpen_Ioo.mem_nhds ⟨h1, h2⟩] with s hs
    exact (annulusMap_eq_lerp_of_mem_Ioo hab hba hs.1 hs.2).symm

/-! ### Combinatorial data from diamond -/

/-- Fixed combinatorial data extracted from `Diamond`: a diamond guessing sequence on `StageOrd`
and a coding bijection for `ω₁ × ω₁`-arrays of points in `[0, 1]`. -/
private structure ConnOstData where
  /-- The underlying diamond guessing sequence on `StageOrd`. -/
  d : DiamondSequence
  /-- Bijection coding coordinates into `StageOrd`. -/
  code : StageOrd × StageOrd × UnitI ≃ StageOrd

/-- `Diamond` supplies `ConnOstData`. -/
private theorem exists_connOstData (h : Diamond) : Nonempty ConnOstData := by
  obtain ⟨d⟩ := h
  have hCH : 𝔠 = ℵ₁ := Diamond.continuum_hypothesis ⟨d⟩
  have hmkO : #StageOrd = ℵ₁ := cardinal_stageOrd
  have hmkU : #UnitI = ℵ₁ := by
    calc #UnitI = 𝔠 := Cardinal.mk_Icc_real zero_lt_one
      _ = ℵ₁ := hCH
  have hmkCode : #(StageOrd × StageOrd × UnitI) = ℵ₁ := by
    have hle : #(StageOrd × StageOrd × UnitI) ≤ ℵ₁ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, hmkO, hmkU]
      rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
    have hge : ℵ₁ ≤ #(StageOrd × StageOrd × UnitI) := by
      rw [← hmkO]
      exact Cardinal.mk_le_of_injective
        (f := fun α : StageOrd ↦ (α, ⊥, (0 : UnitI)))
        fun _ _ hEq ↦ congrArg Prod.fst hEq
    exact le_antisymm hle hge
  obtain ⟨code⟩ := Cardinal.eq.1 (hmkCode.trans hmkO.symm)
  exact ⟨⟨d, code⟩⟩

/-- The countable set decoded from `D.d.guess β`, saturated below `β`. -/
private def decodeSet (D : ConnOstData) (β : StageOrd) : Set Ambient :=
  {y : Ambient | ∃ η < β, ∀ ξ : Iio β,
    D.code (η, ξ.val, y ξ.val) ∈ D.d.guess β ∧
    ∀ v : UnitI, D.code (η, ξ.val, v) ∈ D.d.guess β → v = y ξ.val}

/-- Diamond guessing for an `ω₁`-sequence of points in `Ambient` inside any club. -/
private theorem exists_stage_decode (D : ConnOstData)
    (x₀ : StageOrd → Ambient) {K : Set StageOrd} (hK : IsClub K) :
    ∃ lam ∈ K, IsSuccLimit lam ∧
      decodeSet D lam = {y : Ambient | ∃ η < lam, Agree lam y (x₀ η)} := by
  let E : Set StageOrd :=
    {D.code (η, ξ, x₀ η ξ) | (η : StageOrd) (ξ : StageOrd)}
  have hbd : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ η < β, ∀ ξ < β, D.code (η, ξ, x₀ η ξ) < γ := by
    intro β
    let S : Set StageOrd :=
      ⋃ η : Iio β, ⋃ ξ : Iio β, {D.code (η.val, ξ.val, x₀ η.val ξ.val)}
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    have hSc : S.Countable :=
      Set.countable_iUnion fun _ ↦ Set.countable_iUnion fun _ ↦ countable_singleton _
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable hSc
    exact ⟨γ, fun η hη ξ hξ ↦ hγ (mem_iUnion.2 ⟨⟨η, hη⟩, mem_iUnion.2 ⟨⟨ξ, hξ⟩, rfl⟩⟩)⟩
  choose f hf using hbd
  let C₁ : Set StageOrd := {lam | ∀ β < lam, f β < lam}
  have hC₁ : IsClub C₁ := IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (f β)
  let C : Set StageOrd := (K ∩ {lam | IsSuccLimit lam}) ∩ C₁
  have hC : IsClub C :=
    (hK.inter cof_stageOrd_ne_aleph0 isClub_limitStages).inter cof_stageOrd_ne_aleph0 hC₁
  obtain ⟨lam, hlamg, ⟨hlamK, hlamlim⟩, hlamC₁⟩ := D.d.stationary E hC
  have hcode_lt : ∀ η < lam, ∀ ξ < lam, D.code (η, ξ, x₀ η ξ) < lam := by
    intro η hη ξ hξ
    let β := Order.succ (max η ξ)
    have hβlam : β < lam := hlamlim.succ_lt (max_lt hη hξ)
    have hηβ : η < β := Order.lt_succ_of_le (le_max_left η ξ)
    have hξβ : ξ < β := Order.lt_succ_of_le (le_max_right η ξ)
    exact (hf β η hηβ ξ hξβ).trans (hlamC₁ β hβlam)
  refine ⟨lam, hlamK, hlamlim, ?_⟩
  ext y
  simp only [decodeSet, mem_ofPred_eq]
  constructor
  · rintro ⟨η, hη, hy⟩
    refine ⟨η, hη, fun ξ hξ ↦ ?_⟩
    have hmem : D.code (η, ξ, y ξ) ∈ E := by
      have h1 := (hy ⟨ξ, hξ⟩).1
      rw [hlamg] at h1
      exact h1.1
    rcases hmem with ⟨η', ξ', heq⟩
    have hinj := D.code.injective heq
    have hηeq : η' = η := congrArg Prod.fst hinj
    have hξeq : ξ' = ξ := congrArg (fun t ↦ t.2.1) hinj
    have hveq : x₀ η' ξ' = y ξ := congrArg (fun t ↦ t.2.2) hinj
    simpa [hηeq, hξeq] using hveq.symm
  · rintro ⟨η, hη, hagree⟩
    refine ⟨η, hη, fun ξ ↦ ⟨?_, ?_⟩⟩
    · rw [hlamg, hagree ξ.val ξ.property]
      exact ⟨⟨η, ξ.val, rfl⟩, hcode_lt η hη ξ.val ξ.property⟩
    · intro v hv
      rw [hlamg] at hv
      rw [hagree ξ.val ξ.property]
      rcases hv.1 with ⟨η', ξ', heq⟩
      have hinj := D.code.injective heq
      have hηeq : η' = η := congrArg Prod.fst hinj
      have hξeq : ξ' = ξ.val := congrArg (fun t ↦ t.2.1) hinj
      have hveq : x₀ η' ξ' = v := congrArg (fun t ↦ t.2.2) hinj
      simpa [hηeq, hξeq] using hveq.symm

/-! ### Stage partial systems and one-step `[0, 1]`-splitting at `∞` -/

/-- The stage-`β` closed subset defined by partial splitting maps `F` below `α` (for `β ≤ α`). -/
private def partialX {α : StageOrd} (F : ∀ β, β < α → Ambient → UnitI)
    (β : StageOrd) (hβα : β ≤ α) : Set Ambient :=
  {x : Ambient | ∀ (γ : StageOrd) (hγ : γ < β),
    Agree γ x infty ∨ x γ = F γ (lt_of_lt_of_le hγ hβα) x}

/-- Invariant satisfied by the partial transfinite construction strictly below stage `α`. -/
private structure ValidBefore {α : StageOrd}
    (F : ∀ β, β < α → Ambient → UnitI) : Prop where
  /-- Each splitting map depends only on coordinates strictly below its stage. -/
  g_sat : ∀ (β : StageOrd) (hβ : β < α) (x y : Ambient),
    Agree β x y → F β hβ x = F β hβ y
  /-- Each splitting map is continuous away from the `∞`-fibre. -/
  g_cont : ∀ (β : StageOrd) (hβ : β < α) (x : Ambient), ¬ Agree β x infty →
    ContinuousAt (F β hβ) x

private theorem infty_mem_partialX {α : StageOrd}
    (F : ∀ β, β < α → Ambient → UnitI) (β : StageOrd) (hβα : β ≤ α) :
    infty ∈ partialX F β hβα :=
  fun γ _ ↦ Or.inl (agree_refl γ infty)

private theorem satBelow_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient → UnitI} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : SatBelow β (partialX F β hβα) := by
  intro x y hxy
  simp only [partialX, mem_ofPred_eq]
  refine forall₂_congr fun γ hγ ↦ ?_
  have hxyγ : Agree γ x y := agree_mono hγ.le hxy
  have h1 : Agree γ x infty ↔ Agree γ y infty :=
    ⟨fun h ↦ agree_trans (agree_symm hxyγ) h, fun h ↦ agree_trans hxyγ h⟩
  have h2 : x γ = F γ (lt_of_lt_of_le hγ hβα) x ↔ y γ = F γ (lt_of_lt_of_le hγ hβα) y := by
    rw [hxy γ hγ, hV.g_sat γ (lt_of_lt_of_le hγ hβα) x y hxyγ]
  exact or_congr h1 h2

private theorem isClosed_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient → UnitI} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : IsClosed (partialX F β hβα) := by
  have hEq : partialX F β hβα =
      ⋂ γ : Iio β, {x : Ambient |
        Agree γ.val x infty ∨ x γ.val = F γ.val (lt_of_lt_of_le γ.property hβα) x} := by
    ext x
    simp [partialX]
  rw [hEq]
  refine isClosed_iInter fun γ ↦ ?_
  rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
  intro x hx
  simp only [mem_compl_iff, mem_ofPred_eq, not_or] at hx
  obtain ⟨hnotAg, hne⟩ := hx
  have hcont := hV.g_cont γ.val (lt_of_lt_of_le γ.property hβα) x hnotAg
  obtain ⟨V₁, V₂, hV₁o, hV₂o, hxV₁, hgV₂, hdisj⟩ := t2_separation hne
  obtain ⟨U, hUsub, hUo, hxU⟩ := mem_nhds_iff.1 (hcont.preimage_mem_nhds (hV₂o.mem_nhds hgV₂))
  let W' : Set Ambient :=
    U ∩ {y : Ambient | ¬ Agree γ.val y infty} ∩ (fun y : Ambient ↦ y γ.val) ⁻¹' V₁
  refine ⟨W', ?_, ?_, ?_⟩
  · intro y ⟨⟨hyU, hyNot⟩, hyV₁⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_or]
    refine ⟨hyNot, fun hEqy ↦ disjoint_left.1 hdisj hyV₁ ?_⟩
    change y γ.val ∈ V₂
    rw [hEqy]
    exact hUsub hyU
  · exact (hUo.inter (isClosed_agree γ.val infty).isOpen_compl).inter
      (hV₁o.preimage (continuous_apply γ.val))
  · exact ⟨⟨hxU, hnotAg⟩, hxV₁⟩

private theorem partialX_anti {α : StageOrd}
    {F : ∀ β, β < α → Ambient → UnitI}
    {δ β : StageOrd} (hδβ : δ ≤ β) (hβα : β ≤ α) :
    partialX F β hβα ⊆ partialX F δ (hδβ.trans hβα) :=
  fun _ hx γ hγ ↦ hx γ (lt_of_lt_of_le hγ hδβ)

/-- Every point of `partialX F δ` lifts to a point of `partialX F β` agreeing below `δ`. -/
private theorem partialX_surj {α : StageOrd}
    {F : ∀ β, β < α → Ambient → UnitI} (hV : ValidBefore F)
    {δ β : StageOrd} (hδβ : δ ≤ β) (hβα : β ≤ α) {y : Ambient}
    (hy : y ∈ partialX F δ (hδβ.trans hβα)) :
    ∃ x ∈ partialX F β hβα, Agree δ x y := by
  revert hδβ hβα hy
  refine wellFounded_lt.induction
    (C := fun β ↦ (hδβ : δ ≤ β) → (hβα : β ≤ α) →
      y ∈ partialX F δ (hδβ.trans hβα) → ∃ x ∈ partialX F β hβα, Agree δ x y) β
    fun β ih hδβ hβα hy ↦ ?_
  rcases eq_or_lt_of_le hδβ with rfl | hδlt
  · exact ⟨y, hy, agree_refl δ y⟩
  · by_cases hlim : IsSuccLimit β
    · let K : Ico δ β → Set Ambient := fun γ ↦
        partialX F γ.val (γ.property.2.le.trans hβα) ∩ {x : Ambient | Agree δ x y}
      have hKclosed : ∀ γ : Ico δ β, IsClosed (K γ) := fun γ ↦
        (isClosed_partialX hV (γ.property.2.le.trans hβα)).inter (isClosed_agree δ y)
      have hKcomp : ∀ γ : Ico δ β, IsCompact (K γ) := fun γ ↦ (hKclosed γ).isCompact
      have hKne : ∀ γ : Ico δ β, (K γ).Nonempty := fun γ ↦ by
        obtain ⟨x, hx, hxy⟩ := ih γ.val γ.property.2 γ.property.1 (γ.property.2.le.trans hβα) hy
        exact ⟨x, hx, hxy⟩
      have hdir : Directed (· ⊇ ·) K := fun γ₁ γ₂ ↦ by
        refine ⟨⟨max γ₁.val γ₂.val, le_max_of_le_left γ₁.property.1,
            max_lt γ₁.property.2 γ₂.property.2⟩, ?_, ?_⟩
        · exact inter_subset_inter_left _ (partialX_anti (le_max_left _ _) _)
        · exact inter_subset_inter_left _ (partialX_anti (le_max_right _ _) _)
      have : Nonempty (Ico δ β) := ⟨⟨δ, le_rfl, hδlt⟩⟩
      obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
        K hdir hKne hKcomp hKclosed
      refine ⟨x, fun γ hγ ↦ ?_, (mem_iInter.1 hx ⟨δ, le_rfl, hδlt⟩).2⟩
      let γ' : StageOrd := max δ (Order.succ γ)
      have hγ'β : γ' < β := max_lt hδlt (hlim.succ_lt hγ)
      have hxγ' := (mem_iInter.1 hx ⟨γ', le_max_left _ _, hγ'β⟩).1
      exact hxγ' γ ((Order.lt_succ γ).trans_le (le_max_right _ _))
    · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hδlt)
        ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
      have hex : ∃ γ, CovBy γ β := by
        by_contra hall
        push Not at hall
        exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
      obtain ⟨γ, hγβ⟩ := hex
      have hδγ : δ ≤ γ := by
        by_contra h
        exact hγβ.2 (not_le.1 h) hδlt
      have hγα : γ < α := lt_of_lt_of_le hγβ.lt hβα
      obtain ⟨z, hz, hzy⟩ := ih γ hγβ.lt hδγ hγα.le hy
      let x : Ambient := Function.update z γ (F γ hγα z)
      have hxz : Agree γ x z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hxXγ : x ∈ partialX F γ hγα.le := (satBelow_partialX hV hγα.le hxz).2 hz
      refine ⟨x, fun θ hθ ↦ ?_, agree_trans (agree_mono hδγ hxz) hzy⟩
      rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with hEq | hθγ
      · subst hEq
        right
        dsimp only [x]
        rw [Function.update_self, hV.g_sat θ hγα x z hxz]
      · exact hxXγ θ hθγ

/-- For every `δ < β ≤ α`, every `SatBelow β` open neighbourhood of `∞` contains a point of
`partialX F β` lying in the `δ`-fibre of `∞` but outside the `β`-fibre of `∞`. -/
private theorem exists_near_infty_in_tail {α : StageOrd}
    {F : ∀ β, β < α → Ambient → UnitI} (hV : ValidBefore F)
    {δ β : StageOrd} (hδβ : δ < β) (hβα : β ≤ α)
    {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow β U) (hinfU : infty ∈ U) :
    ∃ z ∈ U ∩ partialX F β hβα, Agree δ z infty ∧ ¬ Agree β z infty := by
  classical
  obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hinfU
  by_cases hlim : IsSuccLimit β
  · let m : StageOrd := I.sup Subtype.val
    have hmβ : m < β := finset_sup_lt (bot_le.trans_lt hδβ) fun ξ _ ↦ ξ.property
    let γ : StageOrd := max δ (Order.succ m)
    have hγβ : γ < β := max_lt hδβ (hlim.succ_lt hmβ)
    have hsγβ : Order.succ γ < β := hlim.succ_lt hγβ
    let w : Ambient := Function.update infty γ (1 : UnitI)
    have hwX : w ∈ partialX F (Order.succ γ) (hsγβ.le.trans hβα) := fun θ hθ ↦ Or.inl fun ξ hξ ↦
      Function.update_of_ne (ne_of_lt (lt_of_lt_of_le hξ (Order.le_of_lt_succ hθ))) _ _
    obtain ⟨z, hzX, hzw⟩ := partialX_surj hV hsγβ.le hβα hwX
    have hzU : z ∈ U := by
      apply hIu
      intro ξ hξ
      have hξγ : ξ.val < γ :=
        (Order.lt_succ_of_le (Finset.le_sup (f := Subtype.val) hξ)).trans_le (le_max_right _ _)
      rw [hzw ξ.val (hξγ.trans (Order.lt_succ γ))]
      dsimp only [w]
      rw [Function.update_of_ne (ne_of_lt hξγ)]
      exact (hu ξ hξ).2
    have hzδ : Agree δ z infty := fun ξ hξ ↦ by
      have hξγ : ξ < γ := lt_of_lt_of_le hξ (le_max_left _ _)
      rw [hzw ξ (hξγ.trans (Order.lt_succ γ))]
      exact Function.update_of_ne (ne_of_lt hξγ) _ _
    have hzne : ¬ Agree β z infty := fun hag ↦ by
      have h1 : z γ = infty γ := hag γ hγβ
      have h2 : z γ = (1 : UnitI) := by
        rw [hzw γ (Order.lt_succ γ)]
        exact Function.update_self γ (1 : UnitI) infty
      have hval : (1 : ℝ) = 0 := congrArg Subtype.val (h2.symm.trans h1)
      norm_num at hval
    exact ⟨z, ⟨hzU, hzX⟩, hzδ, hzne⟩
  · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hδβ)
      ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
    have hex : ∃ γ, CovBy γ β := by
      by_contra hall
      push Not at hall
      exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
    obtain ⟨γ, hγβ⟩ := hex
    have hδγ : δ ≤ γ := hγβ.le_of_lt hδβ
    let V_eq : Set UnitI := if h : ⟨γ, hγβ.lt⟩ ∈ I then u ⟨γ, hγβ.lt⟩ else Set.univ
    have hV_eq_o : IsOpen V_eq := by
      dsimp only [V_eq]; split_ifs with h
      · exact (hu _ h).1
      · exact isOpen_univ
    have h0V_eq : (0 : UnitI) ∈ V_eq := by
      dsimp only [V_eq]; split_ifs with h
      · exact (hu _ h).2
      · trivial
    obtain ⟨c', hc'V, hc'ne⟩ := exists_ne_in_open_unitI hV_eq_o h0V_eq
    let z : Ambient := Function.update infty γ c'
    have hzX : z ∈ partialX F β hβα := fun θ hθ ↦ Or.inl fun ξ hξ ↦
      Function.update_of_ne (ne_of_lt (lt_of_lt_of_le hξ (hγβ.le_of_lt hθ))) _ _
    have hzU : z ∈ U := by
      apply hIu
      intro ξ hξ
      rcases eq_or_lt_of_le (hγβ.le_of_lt ξ.property) with hξeq | hξlt
      · have hsub : ξ = ⟨γ, hγβ.lt⟩ := Subtype.ext hξeq
        subst hsub
        dsimp only [z]
        rw [Function.update_self]
        simpa only [V_eq, hξ, ↓reduceDIte] using hc'V
      · dsimp only [z]
        rw [Function.update_of_ne (ne_of_lt hξlt)]
        exact (hu ξ hξ).2
    have hzδ : Agree δ z infty := fun ξ hξ ↦
      Function.update_of_ne (ne_of_lt (lt_of_lt_of_le hξ hδγ)) _ _
    have hzne : ¬ Agree β z infty := fun hag ↦ by
      have h1 : z γ = (0 : UnitI) := hag γ hγβ.lt
      dsimp only [z] at h1
      rw [Function.update_self] at h1
      exact hc'ne h1
    exact ⟨z, ⟨hzU, hzX⟩, hzδ, hzne⟩

/-! ### Constructing the single-stage splitting map `g_α` via continuous annulus radii -/

/-- A point `p` is an accumulation point of a set `S` in the `β`-projection. -/
private def IsAccBelow (β : StageOrd) (S : Set Ambient) (p : Ambient) : Prop :=
  ∀ U : Set Ambient, IsOpen U → SatBelow β U → p ∈ U →
    ∃ x ∈ U ∩ S, ¬ Agree β x p

/-- Task type at stage `α > ⊥`: either the diamond-guess task `()` or a tail-propagation task
`δ < α`. -/
private abbrev StageTask (α : StageOrd) : Type := Unit ⊕ Iio α

private theorem countable_stageTask (α : StageOrd) : Countable (StageTask α × ℕ) := by
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  infer_instance

/-- Surjection enumerating `StageTask α × ℕ` infinitely often (via `Nat.unpair`). -/
private def enumTasks (α : StageOrd) : ℕ → StageTask α × ℕ :=
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (), 0)⟩
  let e : ℕ → StageTask α × ℕ := Classical.choose (exists_surjective_nat (StageTask α × ℕ))
  fun r ↦ e (Nat.unpair r).1

private theorem enumTasks_infinite (α : StageOrd) (t : StageTask α × ℕ) (M : ℕ) :
    ∃ r ≥ M, enumTasks α r = t := by
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (), 0)⟩
  have hsurj : Surjective (Classical.choose (exists_surjective_nat (StageTask α × ℕ))) :=
    Classical.choose_spec (exists_surjective_nat (StageTask α × ℕ))
  obtain ⟨a, ha⟩ := hsurj t
  refine ⟨Nat.pair a M, Nat.right_le_pair a M, ?_⟩
  dsimp only [enumTasks]
  rw [Nat.unpair_pair, ha]

/-- Existence of an inner radius `a ∈ (0, b)` serving a single stage task inside the closed annulus
`[a, b]` around `∞`. -/
private theorem exists_stepRadius (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F)
    (task : StageTask α) {b : ℝ} (hb : 0 < b) :
    ∃ a : ℝ, 0 < a ∧ a < b ∧
      (match task with
        | Sum.inl () =>
            IsAccBelow α (decodeSet D α ∩ partialX F α le_rfl) infty →
            ∃ x ∈ decodeSet D α ∩ partialX F α le_rfl,
              ¬ Agree α x infty ∧
              a ≤ distBelow α hα x infty ∧ distBelow α hα x infty ≤ b
        | Sum.inr δ =>
            ∃ z ∈ partialX F α le_rfl,
              Agree δ.val z infty ∧
              a ≤ distBelow α hα z infty ∧ distBelow α hα z infty ≤ b) := by
  classical
  let U : Set Ambient := {y : Ambient | distBelow α hα y infty < b}
  have hUo : IsOpen U := isOpen_lt (continuous_distBelow_left α hα infty) continuous_const
  have hUsat : SatBelow α U := fun y₁ y₂ hy ↦ by
    simp only [U, mem_ofPred_eq, distBelow_sat_left hα hy]
  have hinfU : infty ∈ U := by
    change distBelow α hα infty infty < b
    rw [(distBelow_eq_zero_iff α hα infty infty).2 (agree_refl α infty)]
    exact hb
  cases task with
  | inl u =>
    cases u
    by_cases hacc : IsAccBelow α (decodeSet D α ∩ partialX F α le_rfl) infty
    · obtain ⟨x, ⟨hxU, hxS⟩, hxne⟩ := hacc U hUo hUsat hinfU
      have hxpos : 0 < distBelow α hα x infty := (distBelow_pos_iff α hα x infty).2 hxne
      exact ⟨distBelow α hα x infty, hxpos, hxU, fun _ ↦ ⟨x, hxS, hxne, le_rfl, hxU.le⟩⟩
    · exact ⟨b / 2, half_pos hb, half_lt_self hb, fun h ↦ (hacc h).elim⟩
  | inr δ =>
    obtain ⟨z, ⟨hzU, hzX⟩, hzδ, hzne⟩ :=
      exists_near_infty_in_tail hV δ.property le_rfl hUo hUsat hinfU
    have hzpos : 0 < distBelow α hα z infty := (distBelow_pos_iff α hα z infty).2 hzne
    exact ⟨distBelow α hα z infty, hzpos, hzU, ⟨z, hzX, hzδ, le_rfl, hzU.le⟩⟩

/-- State of the `ℕ`-recursion building strictly decreasing annuli `[a r, b r]` at stage `α > ⊥`.
-/
private structure RadiusRecState (r : ℕ) where
  /-- Outer radius `b r ≤ (1 / 2) ^ r`. -/
  outer : ℝ
  /-- Inner radius `a r ∈ (0, b r)`. -/
  inner : ℝ
  /-- `0 < outer`. -/
  outer_pos : 0 < outer
  /-- `0 < inner`. -/
  inner_pos : 0 < inner
  /-- `inner < outer`. -/
  inner_lt_outer : inner < outer
  /-- Geometric decay `outer ≤ (1 / 2) ^ r`. -/
  outer_le : outer ≤ (1 / 2 : ℝ) ^ r

/-- Full `ℕ`-recursion producing nested annuli `[a r, b r]` serving every task infinitely often. -/
private def radiusRec (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F) : ∀ r : ℕ, RadiusRecState r :=
  Nat.rec
    (let h0 := exists_stepRadius D hα F hV (enumTasks α 0).1 zero_lt_one
     let a0 := Classical.choose h0
     have ha0 := Classical.choose_spec h0
     ⟨1, a0, zero_lt_one, ha0.1, ha0.2.1, by norm_num⟩)
    (fun r prev ↦
      let b' : ℝ := min (prev.inner / 2) (prev.outer / 2)
      have hb'pos : 0 < b' := lt_min (half_pos prev.inner_pos) (half_pos prev.outer_pos)
      have hb'le : b' ≤ (1 / 2 : ℝ) ^ (r + 1) := by
        calc b' ≤ prev.outer / 2 := min_le_right _ _
          _ ≤ (1 / 2 : ℝ) ^ r / 2 := div_le_div_of_nonneg_right prev.outer_le (by norm_num)
          _ = (1 / 2 : ℝ) ^ (r + 1) := by ring
      let hstep := exists_stepRadius D hα F hV (enumTasks α (r + 1)).1 hb'pos
      let a' := Classical.choose hstep
      have ha' := Classical.choose_spec hstep
      ⟨b', a', hb'pos, ha'.1, ha'.2.1, hb'le⟩)

private theorem radiusRec_outer_succ_lt_inner (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F) (r : ℕ) :
    (radiusRec D hα F hV (r + 1)).outer < (radiusRec D hα F hV r).inner := by
  dsimp only [radiusRec]
  exact (min_le_left _ _).trans_lt (half_lt_self (radiusRec D hα F hV r).inner_pos)

/-- The stage-`α` splitting map `g_α : Ambient → [0, 1]` (for `⊥ < α`), continuous away from the
`∞`-fibre. -/
private def stageMapPos (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F) (x : Ambient) : UnitI :=
  annulusMap
    (fun r ↦ (radiusRec D hα F hV r).inner)
    (fun r ↦ (radiusRec D hα F hV r).outer)
    (fun r ↦ denseUnitI (enumTasks α r).2)
    (distBelow α hα x infty)

private theorem stageMapPos_sat (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F)
    {x y : Ambient} (hxy : Agree α x y) :
    stageMapPos D hα F hV x = stageMapPos D hα F hV y := by
  unfold stageMapPos
  rw [distBelow_sat_left hα hxy]

private theorem stageMapPos_cont (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F)
    {x : Ambient} (hxp : ¬ Agree α x infty) :
    ContinuousAt (stageMapPos D hα F hV) x := by
  have hpos : 0 < distBelow α hα x infty := (distBelow_pos_iff α hα x infty).2 hxp
  have hφ := continuousAt_annulusMap
    (v := fun r ↦ denseUnitI (enumTasks α r).2)
    (fun r ↦ (radiusRec D hα F hV r).inner_lt_outer)
    (fun r ↦ radiusRec_outer_succ_lt_inner D hα F hV r)
    (fun r ↦ (radiusRec D hα F hV r).outer_le)
    hpos
  exact ContinuousAt.comp
    (g := annulusMap
      (fun r ↦ (radiusRec D hα F hV r).inner)
      (fun r ↦ (radiusRec D hα F hV r).outer)
      (fun r ↦ denseUnitI (enumTasks α r).2))
    (f := fun y : Ambient ↦ distBelow α hα y infty)
    hφ (continuous_distBelow_left α hα infty).continuousAt

private theorem radiusRec_succ_spec (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F) (r' : ℕ) :
    match (enumTasks α (r' + 1)).1 with
    | Sum.inl () =>
        IsAccBelow α (decodeSet D α ∩ partialX F α le_rfl) infty →
        ∃ x ∈ decodeSet D α ∩ partialX F α le_rfl,
          ¬ Agree α x infty ∧
          (radiusRec D hα F hV (r' + 1)).inner ≤ distBelow α hα x infty ∧
          distBelow α hα x infty ≤ (radiusRec D hα F hV (r' + 1)).outer
    | Sum.inr δ =>
        ∃ z ∈ partialX F α le_rfl,
          Agree δ.val z infty ∧
          (radiusRec D hα F hV (r' + 1)).inner ≤ distBelow α hα z infty ∧
          distBelow α hα z infty ≤ (radiusRec D hα F hV (r' + 1)).outer := by
  dsimp only [radiusRec]
  exact (Classical.choose_spec (exists_stepRadius D hα F hV (enumTasks α (r' + 1)).1
    (lt_min (half_pos (radiusRec D hα F hV r').inner_pos)
      (half_pos (radiusRec D hα F hV r').outer_pos)))).2.2

private theorem stageMapPos_spec1 (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F)
    (hacc : IsAccBelow α (decodeSet D α ∩ partialX F α le_rfl) infty)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hinfU : infty ∈ U) :
    ∃ x ∈ decodeSet D α ∩ partialX F α le_rfl,
      x ∈ U ∧ ¬ Agree α x infty ∧ stageMapPos D hα F hV x = denseUnitI k := by
  have hsub : {y : Ambient | Agree α y infty} ⊆ U := fun y hy ↦ (hUsat hy).2 hinfU
  obtain ⟨ε, hεpos, hεsub⟩ := exists_pos_distBelow_subset_of_isOpen hα hUo hsub
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hεpos (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (Sum.inl (), k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have hspec' := radiusRec_succ_spec D hα F hV r'
  have h1 : (enumTasks α (r' + 1)).1 = Sum.inl () := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  rw [h1] at hspec'
  obtain ⟨x, hxS, hxne, hlo, hhi⟩ := hspec' hacc
  have houter_lt : (radiusRec D hα F hV (r' + 1)).outer < ε := by
    calc (radiusRec D hα F hV (r' + 1)).outer
        ≤ (1 / 2 : ℝ) ^ (r' + 1) := (radiusRec D hα F hV (r' + 1)).outer_le
      _ ≤ (1 / 2 : ℝ) ^ M := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hM
  have hxU : x ∈ U := hεsub (hhi.trans_lt houter_lt)
  have hxg : stageMapPos D hα F hV x = denseUnitI k := by
    unfold stageMapPos
    rw [annulusMap_eq_of_mem_Icc
      (fun j ↦ (radiusRec D hα F hV j).inner_lt_outer)
      (fun j ↦ radiusRec_outer_succ_lt_inner D hα F hV j) hlo hhi, h2]
  exact ⟨x, hxS, hxU, hxne, hxg⟩

private theorem stageMapPos_spec2 (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient → UnitI) (hV : ValidBefore F)
    {δ : StageOrd} (hδα : δ < α)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hinfU : infty ∈ U) :
    ∃ z ∈ U ∩ partialX F α le_rfl,
      Agree δ z infty ∧ ¬ Agree α z infty ∧
      stageMapPos D hα F hV z = denseUnitI k := by
  have hsub : {y : Ambient | Agree α y infty} ⊆ U := fun y hy ↦ (hUsat hy).2 hinfU
  obtain ⟨ε, hεpos, hεsub⟩ := exists_pos_distBelow_subset_of_isOpen hα hUo hsub
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hεpos (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (Sum.inr ⟨δ, hδα⟩, k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have hspec' := radiusRec_succ_spec D hα F hV r'
  have h1 : (enumTasks α (r' + 1)).1 = Sum.inr ⟨δ, hδα⟩ := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  rw [h1] at hspec'
  obtain ⟨z, hzX, hzδ, hlo, hhi⟩ := hspec'
  have houter_lt : (radiusRec D hα F hV (r' + 1)).outer < ε := by
    calc (radiusRec D hα F hV (r' + 1)).outer
        ≤ (1 / 2 : ℝ) ^ (r' + 1) := (radiusRec D hα F hV (r' + 1)).outer_le
      _ ≤ (1 / 2 : ℝ) ^ M := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hM
  have hzU : z ∈ U := hεsub (hhi.trans_lt houter_lt)
  have hzne : ¬ Agree α z infty :=
    (distBelow_pos_iff α hα z infty).1 ((radiusRec D hα F hV (r' + 1)).inner_pos.trans_le hlo)
  have hzg : stageMapPos D hα F hV z = denseUnitI k := by
    unfold stageMapPos
    rw [annulusMap_eq_of_mem_Icc
      (fun j ↦ (radiusRec D hα F hV j).inner_lt_outer)
      (fun j ↦ radiusRec_outer_succ_lt_inner D hα F hV j) hlo hhi, h2]
  exact ⟨z, ⟨hzU, hzX⟩, hzδ, hzne, hzg⟩

/-- Single-stage step constructor producing `g_α` from valid prior stages. -/
private def buildStep (D : ConnOstData) (α : StageOrd)
    (F : ∀ β, β < α → Ambient → UnitI) : Ambient → UnitI := by
  classical
  exact if hV : ValidBefore F then
    if hα : ⊥ < α then
      stageMapPos D hα F hV
    else
      fun _ ↦ (0 : UnitI)
  else
    fun _ ↦ (0 : UnitI)

/-! ### Transfinite recursion and the connected Ostaszewski continuum -/

/-- The transfinite sequence of splitting maps `g_α` indexed by `StageOrd`. -/
private def splitMap (D : ConnOstData) : StageOrd → Ambient → UnitI :=
  wellFounded_lt.fix fun α F ↦ buildStep D α F

/-- The stage-`α` closed subset `X_α ⊆ Ambient`. -/
private def XStage (D : ConnOstData) (α : StageOrd) : Set Ambient :=
  {x : Ambient | ∀ β < α, Agree β x infty ∨ x β = splitMap D β x}

/-- The inverse-limit closed subset `X ⊆ Ambient`. -/
private def XSet (D : ConnOstData) : Set Ambient :=
  {x : Ambient | ∀ β : StageOrd, Agree β x infty ∨ x β = splitMap D β x}

private theorem splitMap_eq_buildStep (D : ConnOstData) (α : StageOrd) :
    splitMap D α = buildStep D α (fun β _ ↦ splitMap D β) := by
  unfold splitMap
  rw [wellFounded_lt.fix_eq]

/-- Every initial segment of `splitMap D` satisfies `ValidBefore`. -/
private theorem validBefore_splitMap (D : ConnOstData) (α : StageOrd) :
    ValidBefore (fun β (_ : β < α) ↦ splitMap D β) := by
  refine wellFounded_lt.induction
    (C := fun α ↦ ValidBefore (fun β (_ : β < α) ↦ splitMap D β)) α fun α ih ↦ ?_
  refine ⟨fun β hβ x y hxy ↦ ?_, fun β hβ x hxp ↦ ?_⟩
  · have hVβ := ih β hβ
    have hst := splitMap_eq_buildStep D β
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hVβ)]
    split_ifs with hβpos
    · exact stageMapPos_sat D hβpos _ hVβ hxy
    · rfl
  · have hVβ := ih β hβ
    have hst := splitMap_eq_buildStep D β
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hVβ)]
    by_cases hβpos : ⊥ < β
    · rw [dite_eq_left_of_eq_true (eq_true hβpos)]
      exact stageMapPos_cont D hβpos _ hVβ hxp
    · exfalso
      have hβbot : β = ⊥ := le_antisymm (not_lt.1 hβpos) bot_le
      subst hβbot
      exact hxp fun ξ hξ ↦ (not_lt_bot hξ).elim

private theorem splitMap_sat (D : ConnOstData) (α : StageOrd) {x y : Ambient}
    (hxy : Agree α x y) : splitMap D α x = splitMap D α y :=
  (validBefore_splitMap D (Order.succ α)).g_sat α (Order.lt_succ α) x y hxy

private theorem splitMap_cont (D : ConnOstData) (α : StageOrd) {x : Ambient}
    (hxp : ¬ Agree α x infty) : ContinuousAt (splitMap D α) x :=
  (validBefore_splitMap D (Order.succ α)).g_cont α (Order.lt_succ α) x hxp

private theorem satBelow_XStage (D : ConnOstData) (α : StageOrd) :
    SatBelow α (XStage D α) :=
  satBelow_partialX (validBefore_splitMap D α) le_rfl

private theorem isClosed_XStage (D : ConnOstData) (α : StageOrd) :
    IsClosed (XStage D α) :=
  isClosed_partialX (validBefore_splitMap D α) le_rfl

private theorem XStage_anti (D : ConnOstData) {β α : StageOrd} (hβα : β ≤ α) :
    XStage D α ⊆ XStage D β :=
  fun _ hx γ hγ ↦ hx γ (lt_of_lt_of_le hγ hβα)

private theorem XStage_surj (D : ConnOstData) {δ β : StageOrd} (hδβ : δ ≤ β) {y : Ambient}
    (hy : y ∈ XStage D δ) : ∃ x ∈ XStage D β, Agree δ x y :=
  partialX_surj (validBefore_splitMap D β) hδβ le_rfl hy

private theorem isClosed_XSet (D : ConnOstData) : IsClosed (XSet D) := by
  have hEq : XSet D = ⋂ α : StageOrd, XStage D α := by
    ext x
    simp only [XSet, XStage, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h _ β _ ↦ h β, fun h β ↦ h (Order.succ β) β (Order.lt_succ β)⟩
  rw [hEq]
  exact isClosed_iInter fun α ↦ isClosed_XStage D α

private theorem XSet_subset_XStage (D : ConnOstData) (α : StageOrd) :
    XSet D ⊆ XStage D α :=
  fun _ hx β _ ↦ hx β

private theorem infty_mem_XSet (D : ConnOstData) : infty ∈ XSet D :=
  fun β ↦ Or.inl (agree_refl β infty)

/-- The distinguished point `∞` inside `XSet D`. -/
private def infPtOf (D : ConnOstData) : XSet D :=
  ⟨infty, infty_mem_XSet D⟩

/-- Every point of `XStage D α` lifts to a point of `XSet D` agreeing below `α`. -/
private theorem XSet_surj (D : ConnOstData) (α : StageOrd) {y : Ambient}
    (hy : y ∈ XStage D α) : ∃ x ∈ XSet D, Agree α x y := by
  let K : Ici α → Set Ambient := fun β ↦ XStage D β.val ∩ {x : Ambient | Agree α x y}
  have hKclosed : ∀ β : Ici α, IsClosed (K β) := fun β ↦
    (isClosed_XStage D β.val).inter (isClosed_agree α y)
  have hKcomp : ∀ β : Ici α, IsCompact (K β) := fun β ↦ (hKclosed β).isCompact
  have hKne : ∀ β : Ici α, (K β).Nonempty := fun β ↦ by
    obtain ⟨x, hx, hxy⟩ := XStage_surj D β.property hy
    exact ⟨x, hx, hxy⟩
  have hdir : Directed (· ⊇ ·) K := fun β₁ β₂ ↦
    ⟨⟨max β₁.val β₂.val, mem_Ici.2 (le_max_of_le_left β₁.property)⟩,
      inter_subset_inter_left _ (XStage_anti D (le_max_left _ _)),
      inter_subset_inter_left _ (XStage_anti D (le_max_right _ _))⟩
  have : Nonempty (Ici α) := ⟨⟨α, mem_Ici.2 le_rfl⟩⟩
  obtain ⟨x, hx⟩ :=
    IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hKne hKcomp hKclosed
  refine ⟨x, fun β ↦ ?_, (mem_iInter.1 hx ⟨α, mem_Ici.2 le_rfl⟩).2⟩
  let γ := max α (Order.succ β)
  exact (mem_iInter.1 hx ⟨γ, mem_Ici.2 (le_max_left _ _)⟩).1 β
    ((Order.lt_succ β).trans_le (le_max_right _ _))

/-- Existence of a point in `XSet D` agreeing with `∞` below `α` and equal to `t` at `α`. -/
private theorem exists_XSet_at_level (D : ConnOstData) (α : StageOrd) (t : UnitI) :
    ∃ x : XSet D, Agree α x.val infty ∧ x.val α = t := by
  let y : Ambient := Function.update infty α t
  have hyX : y ∈ XStage D (Order.succ α) := fun β hβ ↦ Or.inl fun ξ hξ ↦
    Function.update_of_ne (ne_of_lt (lt_of_lt_of_le hξ (Order.le_of_lt_succ hβ))) _ _
  obtain ⟨x, hxX, hxy⟩ := XSet_surj D (Order.succ α) hyX
  refine ⟨⟨x, hxX⟩, fun ξ hξ ↦ ?_, ?_⟩
  · change x ξ = infty ξ
    rw [hxy ξ (hξ.trans (Order.lt_succ α))]
    exact Function.update_of_ne (ne_of_lt hξ) _ _
  · change x α = t
    rw [hxy α (Order.lt_succ α)]
    exact Function.update_self α t infty

private theorem splitMap_spec1 (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    (hacc : IsAccBelow α (decodeSet D α ∩ XStage D α) infty)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hinfU : infty ∈ U) :
    ∃ x ∈ decodeSet D α ∩ XStage D α,
      x ∈ U ∧ ¬ Agree α x infty ∧ splitMap D α x = denseUnitI k := by
  have hV := validBefore_splitMap D α
  have hst := splitMap_eq_buildStep D α
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ splitMap D ξ) hV := by
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hmp]
  exact stageMapPos_spec1 D hα (fun ξ _ ↦ splitMap D ξ) hV hacc k hUo hUsat hinfU

private theorem splitMap_spec2 (D : ConnOstData) {α : StageOrd} (hα : ⊥ < α)
    {δ : StageOrd} (hδα : δ < α)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hinfU : infty ∈ U) :
    ∃ z ∈ U ∩ XStage D α,
      Agree δ z infty ∧ ¬ Agree α z infty ∧
      splitMap D α z = denseUnitI k := by
  have hV := validBefore_splitMap D α
  have hst := splitMap_eq_buildStep D α
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ splitMap D ξ) hV := by
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hmp]
  exact stageMapPos_spec2 D hα (fun ξ _ ↦ splitMap D ξ) hV hδα k hUo hUsat hinfU

/-! ### Connectedness of every stage `XStage D α` and of the inverse limit `XSet D` -/

/-- A directed decreasing intersection of closed preconnected sets in a compact Hausdorff space is
preconnected. -/
private theorem isPreconnected_iInter_of_directed {ι : Type*} [Nonempty ι]
    {K : ι → Set Ambient} (hdir : Directed (· ⊇ ·) K)
    (hclosed : ∀ i, IsClosed (K i)) (hconn : ∀ i, IsPreconnected (K i)) :
    IsPreconnected (⋂ i, K i) := by
  intro U V hUo hVo hsub hU hV
  by_contra hdisj
  have hKUclosed : IsClosed ((⋂ i, K i) ∩ U) := by
    have hEq : (⋂ i, K i) ∩ U = (⋂ i, K i) \ V := by
      ext x
      constructor
      · intro ⟨hxK, hxU⟩
        exact ⟨hxK, fun hxV ↦ hdisj ⟨x, hxK, hxU, hxV⟩⟩
      · intro ⟨hxK, hxV⟩
        exact ⟨hxK, (hsub hxK).resolve_right hxV⟩
    rw [hEq]
    exact (isClosed_iInter hclosed).sdiff hVo
  have hKVclosed : IsClosed ((⋂ i, K i) ∩ V) := by
    have hEq : (⋂ i, K i) ∩ V = (⋂ i, K i) \ U := by
      ext x
      constructor
      · intro ⟨hxK, hxV⟩
        exact ⟨hxK, fun hxU ↦ hdisj ⟨x, hxK, hxU, hxV⟩⟩
      · intro ⟨hxK, hxU⟩
        exact ⟨hxK, (hsub hxK).resolve_left hxU⟩
    rw [hEq]
    exact (isClosed_iInter hclosed).sdiff hUo
  have hdisjUV : Disjoint ((⋂ i, K i) ∩ U) ((⋂ i, K i) ∩ V) :=
    disjoint_left.2 fun x ⟨hxK, hxU⟩ ⟨_, hxV⟩ ↦ hdisj ⟨x, hxK, hxU, hxV⟩
  obtain ⟨U', V', hU'o, hV'o, hsubU', hsubV', hdisj'⟩ :=
    normal_separation hKUclosed hKVclosed hdisjUV
  have hcov : (⋂ i, K i) ⊆ U' ∪ V' := fun x hxK ↦
    (hsub hxK).elim (fun hxU ↦ Or.inl (hsubU' ⟨hxK, hxU⟩))
      (fun hxV ↦ Or.inr (hsubV' ⟨hxK, hxV⟩))
  have hex : ∃ i, K i ⊆ U' ∪ V' := by
    by_contra hall
    push Not at hall
    let L : ι → Set Ambient := fun i ↦ K i ∩ (U' ∪ V')ᶜ
    have hLdir : Directed (· ⊇ ·) L := fun i j ↦ by
      obtain ⟨k, hk1, hk2⟩ := hdir i j
      exact ⟨k, inter_subset_inter_left _ hk1, inter_subset_inter_left _ hk2⟩
    have hLne : ∀ i, (L i).Nonempty := fun i ↦ by
      obtain ⟨x, hxK, hxNot⟩ := not_subset.1 (hall i)
      exact ⟨x, hxK, hxNot⟩
    have hLcl : ∀ i, IsClosed (L i) := fun i ↦ (hclosed i).inter (hU'o.union hV'o).isClosed_compl
    obtain ⟨x, hx⟩ := IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed
      L hLdir hLne (fun i ↦ (hLcl i).isCompact) hLcl
    have hxK : x ∈ ⋂ i, K i := mem_iInter.2 fun i ↦ (mem_iInter.1 hx i).1
    obtain ⟨i₀⟩ := ‹Nonempty ι›
    exact (mem_iInter.1 hx i₀).2 (hcov hxK)
  obtain ⟨i, hi⟩ := hex
  have hKiU' : (K i ∩ U').Nonempty := by
    obtain ⟨x, hxK, hxU⟩ := hU
    exact ⟨x, mem_iInter.1 hxK i, hsubU' ⟨hxK, hxU⟩⟩
  have hKiV' : (K i ∩ V').Nonempty := by
    obtain ⟨x, hxK, hxV⟩ := hV
    exact ⟨x, mem_iInter.1 hxK i, hsubV' ⟨hxK, hxV⟩⟩
  obtain ⟨x, _, hxU', hxV'⟩ := hconn i U' V' hU'o hV'o hi hKiU' hKiV'
  exact disjoint_left.1 hdisj' hxU' hxV'

/-- Every one-step fibre `{x ∈ XStage D (Order.succ α) | Agree α x y}` over `y ∈ XStage D α` is
preconnected (it is a product of `[0, 1]` factors). -/
private theorem isPreconnected_stepFiber (D : ConnOstData) {α : StageOrd} {y : Ambient}
    (hy : y ∈ XStage D α) :
    IsPreconnected {x : Ambient | x ∈ XStage D (Order.succ α) ∧ Agree α x y} := by
  classical
  by_cases hyp : Agree α y infty
  · let f : (Ici α → UnitI) → Ambient := fun t ξ ↦
      if h : ξ < α then y ξ else t ⟨ξ, not_lt.1 h⟩
    have hfcont : Continuous f := continuous_pi fun ξ ↦ by
      dsimp only [f]
      split_ifs with h
      · exact continuous_const
      · exact continuous_apply (⟨ξ, not_lt.1 h⟩ : Ici α)
    have hrange : range f = {x : Ambient | x ∈ XStage D (Order.succ α) ∧ Agree α x y} := by
      ext x
      constructor
      · rintro ⟨t, rfl⟩
        have hag : Agree α (f t) y := fun ξ hξ ↦ by simp [f, hξ]
        refine ⟨fun β hβ ↦ ?_, hag⟩
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hβ) with rfl | hβα
        · exact Or.inl (agree_trans hag hyp)
        · exact (satBelow_XStage D α hag).2 hy β hβα
      · intro ⟨_, hag⟩
        refine ⟨fun ξ ↦ x ξ.val, ?_⟩
        funext ξ
        dsimp only [f]
        split_ifs with h
        · exact (hag ξ h).symm
        · rfl
    rw [← hrange, ← image_univ]
    exact isPreconnected_univ.image f hfcont.continuousOn
  · let f : (Ioi α → UnitI) → Ambient := fun t ξ ↦
      if h : ξ < α then y ξ
      else if h' : ξ = α then splitMap D α y
      else t ⟨ξ, lt_of_le_of_ne (not_lt.1 h) (Ne.symm h')⟩
    have hfcont : Continuous f := continuous_pi fun ξ ↦ by
      dsimp only [f]
      split_ifs with h h'
      · exact continuous_const
      · exact continuous_const
      · exact continuous_apply (⟨ξ, lt_of_le_of_ne (not_lt.1 h) (Ne.symm h')⟩ : Ioi α)
    have hrange : range f = {x : Ambient | x ∈ XStage D (Order.succ α) ∧ Agree α x y} := by
      ext x
      constructor
      · rintro ⟨t, rfl⟩
        have hag : Agree α (f t) y := fun ξ hξ ↦ by simp [f, hξ]
        refine ⟨fun β hβ ↦ ?_, hag⟩
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hβ) with rfl | hβα
        · right
          dsimp only [f]
          simp only [lt_irrefl, ↓reduceDIte]
          exact (splitMap_sat D β hag).symm
        · exact (satBelow_XStage D α hag).2 hy β hβα
      · intro ⟨hx, hag⟩
        have hxα : x α = splitMap D α y := by
          have hnot : ¬ Agree α x infty := fun h ↦ hyp (agree_trans (agree_symm hag) h)
          rw [(hx α (Order.lt_succ α)).resolve_left hnot, splitMap_sat D α hag]
        refine ⟨fun ξ ↦ x ξ.val, ?_⟩
        funext ξ
        dsimp only [f]
        split_ifs with h h'
        · exact (hag ξ h).symm
        · subst h'; exact hxα.symm
        · rfl
    rw [← hrange, ← image_univ]
    exact isPreconnected_univ.image f hfcont.continuousOn

/-- Every stage space `XStage D α` is preconnected. -/
private theorem isPreconnected_XStage (D : ConnOstData) (α : StageOrd) :
    IsPreconnected (XStage D α) := by
  refine wellFounded_lt.induction (C := fun α ↦ IsPreconnected (XStage D α)) α fun α ih ↦ ?_
  by_cases hbot : α = ⊥
  · subst hbot
    have huniv : XStage D ⊥ = Set.univ := by
      ext x; simp [XStage]
    rw [huniv]
    exact isPreconnected_univ
  · by_cases hlim : IsSuccLimit α
    · have hEq : XStage D α = ⋂ β : Iio α, XStage D β.val := by
        ext x
        simp only [XStage, mem_iInter, mem_ofPred_eq]
        constructor
        · intro h β γ hγ
          exact h γ (hγ.trans β.property)
        · intro h γ hγ
          exact h ⟨Order.succ γ, hlim.succ_lt hγ⟩ γ (Order.lt_succ γ)
      rw [hEq]
      have : Nonempty (Iio α) := ⟨⟨⊥, hlim.bot_lt⟩⟩
      refine isPreconnected_iInter_of_directed
        (fun β₁ β₂ ↦ ⟨⟨max β₁.val β₂.val,
            mem_Iio.2 (max_lt (mem_Iio.1 β₁.property) (mem_Iio.1 β₂.property))⟩,
          XStage_anti D (le_max_left _ _), XStage_anti D (le_max_right _ _)⟩)
        (fun β ↦ isClosed_XStage D β.val)
        (fun β ↦ ih β.val β.property)
    · have hnotmin : ¬ IsMin α := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ γ, CovBy γ α := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun γ hγ ↦ hall γ hγ⟩
      obtain ⟨γ, hγα⟩ := hex
      have hαeq : α = Order.succ γ :=
        le_antisymm (by by_contra h; exact hγα.2 (Order.lt_succ γ) (not_le.1 h))
          (Order.succ_le_of_lt hγα.lt)
      subst hαeq
      intro U V hUo hVo hsub hU hV
      by_contra hdisj
      let AU : Set Ambient := XStage D (Order.succ γ) ∩ U
      let AV : Set Ambient := XStage D (Order.succ γ) ∩ V
      have hAUcl : IsClosed AU := by
        have hEq : AU = XStage D (Order.succ γ) \ V := by
          ext x
          exact ⟨fun ⟨hx, hxU⟩ ↦ ⟨hx, fun hxV ↦ hdisj ⟨x, hx, hxU, hxV⟩⟩,
            fun ⟨hx, hxV⟩ ↦ ⟨hx, (hsub hx).resolve_right hxV⟩⟩
        rw [hEq]
        exact (isClosed_XStage D _).sdiff hVo
      have hAVcl : IsClosed AV := by
        have hEq : AV = XStage D (Order.succ γ) \ U := by
          ext x
          exact ⟨fun ⟨hx, hxV⟩ ↦ ⟨hx, fun hxU ↦ hdisj ⟨x, hx, hxU, hxV⟩⟩,
            fun ⟨hx, hxU⟩ ↦ ⟨hx, (hsub hx).resolve_left hxU⟩⟩
        rw [hEq]
        exact (isClosed_XStage D _).sdiff hUo
      let A : Set Ambient := XStage D γ ∩ (proj γ ⁻¹' (proj γ '' AU))
      let B : Set Ambient := XStage D γ ∩ (proj γ ⁻¹' (proj γ '' AV))
      have hAcl : IsClosed A :=
        (isClosed_XStage D γ).inter
          ((hAUcl.isCompact.image (continuous_proj γ)).isClosed.preimage (continuous_proj γ))
      have hBcl : IsClosed B :=
        (isClosed_XStage D γ).inter
          ((hAVcl.isCompact.image (continuous_proj γ)).isClosed.preimage (continuous_proj γ))
      have hdisjAB : Disjoint A B := by
        rw [disjoint_left]
        rintro y ⟨hyX, x₁, ⟨hx₁X, hx₁U⟩, hx₁y⟩ ⟨_, x₂, ⟨hx₂X, hx₂V⟩, hx₂y⟩
        have hfibConn := isPreconnected_stepFiber D hyX
        obtain ⟨z, ⟨hzX, _⟩, hzU, hzV⟩ := hfibConn U V hUo hVo
          (fun z ⟨hzX, _⟩ ↦ hsub hzX)
          ⟨x₁, ⟨hx₁X, agree_iff_proj_eq.2 hx₁y⟩, hx₁U⟩
          ⟨x₂, ⟨hx₂X, agree_iff_proj_eq.2 hx₂y⟩, hx₂V⟩
        exact hdisj ⟨z, hzX, hzU, hzV⟩
      have hcov : XStage D γ ⊆ A ∪ B := by
        intro y hy
        obtain ⟨x, hx, hxy⟩ := XStage_surj D (Order.lt_succ γ).le hy
        rcases hsub hx with hxU | hxV
        · exact Or.inl ⟨hy, x, ⟨hx, hxU⟩, agree_iff_proj_eq.1 hxy⟩
        · exact Or.inr ⟨hy, x, ⟨hx, hxV⟩, agree_iff_proj_eq.1 hxy⟩
      have hAne : (XStage D γ ∩ Bᶜ).Nonempty := by
        obtain ⟨x, hxX, hxU⟩ := hU
        have hxγ : x ∈ XStage D γ := XStage_anti D (Order.lt_succ γ).le hxX
        have hxA : x ∈ A := ⟨hxγ, x, ⟨hxX, hxU⟩, rfl⟩
        exact ⟨x, hxγ, fun hxB ↦ disjoint_left.1 hdisjAB hxA hxB⟩
      have hBne : (XStage D γ ∩ Aᶜ).Nonempty := by
        obtain ⟨x, hxX, hxV⟩ := hV
        have hxγ : x ∈ XStage D γ := XStage_anti D (Order.lt_succ γ).le hxX
        have hxB : x ∈ B := ⟨hxγ, x, ⟨hxX, hxV⟩, rfl⟩
        exact ⟨x, hxγ, fun hxA ↦ disjoint_left.1 hdisjAB hxA hxB⟩
      obtain ⟨y, hyγ, hyB, hyA⟩ := ih γ hγα.lt Bᶜ Aᶜ hBcl.isOpen_compl hAcl.isOpen_compl
        (fun y _ ↦ by
          by_cases h : y ∈ A
          · exact Or.inl fun hB ↦ disjoint_left.1 hdisjAB h hB
          · exact Or.inr h)
        hAne hBne
      exact (hcov hyγ).elim hyA hyB

/-- The inverse limit `XSet D` is preconnected. -/
private theorem isPreconnected_XSet (D : ConnOstData) : IsPreconnected (XSet D) := by
  have hEq : XSet D = ⋂ α : StageOrd, XStage D α := by
    ext x
    simp only [XSet, XStage, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h _ β _ ↦ h β, fun h β ↦ h (Order.succ β) β (Order.lt_succ β)⟩
  rw [hEq]
  exact isPreconnected_iInter_of_directed
    (fun α₁ α₂ ↦ ⟨max α₁ α₂, XStage_anti D (le_max_left _ _), XStage_anti D (le_max_right _ _)⟩)
    (isClosed_XStage D) (isPreconnected_XStage D)

/-! ### Open stratification `UOpen α`, uniqueness off `∞`, and Master Sealing Property -/

/-- The open subspace of `XSet D` consisting of points departing from `∞` strictly below `α`. -/
private def UOpen (D : ConnOstData) (α : StageOrd) : Set (XSet D) :=
  {x : XSet D | ¬ Agree α x.val infty}

/-- The complement of `∞` inside `XSet D`. -/
private def LSet (D : ConnOstData) : Set (XSet D) :=
  {infPtOf D}ᶜ

private theorem isOpen_UOpen (D : ConnOstData) (α : StageOrd) : IsOpen (UOpen D α) :=
  ((isClosed_agree α infty).isOpen_compl).preimage continuous_subtypeVal

private theorem UOpen_subset_LSet (D : ConnOstData) (α : StageOrd) :
    UOpen D α ⊆ LSet D := fun x hx hEq ↦ by
  apply hx
  rw [hEq]
  exact agree_refl α infty

/-- Once two points of `XSet D` agree strictly below `α` and depart from `∞` below `α`, they are
equal everywhere. -/
private theorem unique_above_of_not_agree (D : ConnOstData) {α : StageOrd} {x y : XSet D}
    (hxnot : ¬ Agree α x.val infty) (hxy : Agree α x.val y.val) : x = y := by
  apply Subtype.ext
  funext γ
  refine wellFounded_lt.induction (C := fun γ ↦ x.val γ = y.val γ) γ fun γ ih ↦ ?_
  rcases lt_or_ge γ α with hγα | hαγ
  · exact hxy γ hγα
  · have hxyγ : Agree γ x.val y.val := fun ξ hξ ↦ ih ξ hξ
    have hxnotγ : ¬ Agree γ x.val infty := fun h ↦ hxnot (agree_mono hαγ h)
    have hynotγ : ¬ Agree γ y.val infty := fun h ↦ hxnotγ (agree_trans hxyγ h)
    rw [(x.property γ).resolve_left hxnotγ, (y.property γ).resolve_left hynotγ]
    exact splitMap_sat D γ hxyγ

/-- The projection `proj α` embeds `UOpen D α` into the second-countable cube `Iio α → UnitI`. -/
private theorem isEmbedding_proj_UOpen (D : ConnOstData) (α : StageOrd) :
    IsEmbedding (fun x : UOpen D α ↦ proj α x.val.val) := by
  let f : UOpen D α → (Iio α → UnitI) := fun x ↦ proj α x.val.val
  let π : XSet D → (Iio α → UnitI) := fun x ↦ proj α x.val
  have hπcont : Continuous π := (continuous_proj α).comp continuous_subtypeVal
  have hfcont : Continuous f := hπcont.comp continuous_subtypeVal
  have hfinj : Injective f := fun x₁ x₂ hEq ↦
    Subtype.ext (unique_above_of_not_agree D x₁.property (agree_iff_proj_eq.2 hEq))
  have hcompX : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  refine ⟨⟨le_antisymm hfcont.le_induced ?_⟩, hfinj⟩
  intro O hOo
  let V : Set (XSet D) := Subtype.val '' O
  have hVo : IsOpen V := (isOpen_UOpen D α).isOpenMap_subtypeVal O hOo
  let W : Set (Iio α → UnitI) := (π '' Vᶜ)ᶜ
  have hWo : IsOpen W := ((hVo.isClosed_compl.isCompact.image hπcont).isClosed).isOpen_compl
  refine ⟨W, hWo, ?_⟩
  ext x
  simp only [mem_preimage, W, mem_compl_iff, mem_image, not_exists, not_and]
  constructor
  · intro hxW
    by_contra hxO
    have hxVc : x.val ∈ Vᶜ := fun ⟨y, hyO, hyEq⟩ ↦ hxO (Subtype.ext hyEq ▸ hyO)
    exact hxW x.val hxVc rfl
  · intro hxO y hyVc hπEq
    have hyEq : x.val = y := unique_above_of_not_agree D x.property (agree_iff_proj_eq.2 hπEq.symm)
    exact hyVc ⟨x, hxO, hyEq⟩

private theorem secondCountableTopology_UOpen (D : ConnOstData) (α : StageOrd) :
    SecondCountableTopology (UOpen D α) := by
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  exact (isEmbedding_proj_UOpen D α).secondCountableTopology

/-- Any subset of `XSet D` whose closure avoids `∞` lies inside some `UOpen D α`. -/
private theorem subset_UOpen_of_not_mem_closure (D : ConnOstData) {S : Set (XSet D)}
    (hnot : infPtOf D ∉ closure S) : ∃ α : StageOrd, closure S ⊆ UOpen D α := by
  have hVo : IsOpen (closure S)ᶜ := isClosed_closure.isOpen_compl
  rw [isOpen_induced_iff] at hVo
  rcases hVo with ⟨U, hUo, hUeq⟩
  have hinfU : infty ∈ U := by
    have : infPtOf D ∈ Subtype.val ⁻¹' U := hUeq.symm ▸ hnot
    exact this
  obtain ⟨I, u, hu, hIu⟩ := exists_box_subset hUo hinfU
  let α : StageOrd := Order.succ (I.sup id)
  refine ⟨α, fun x hxCl hag ↦ ?_⟩
  have hxU : x.val ∈ U := hIu fun ξ hξ ↦ by
    have hξα : ξ < α := Order.lt_succ_of_le (Finset.le_sup (f := id) hξ)
    rw [hag ξ hξα]
    exact (hu ξ hξ).2
  have hxCompl : x ∈ (closure S)ᶜ := hUeq ▸ hxU
  exact hxCompl hxCl

/-- Tail sealing from diamond decoding: if `decodeSet D lam` captures `B ⊆ XSet D` and `∞` is an
accumulation point of `decodeSet D lam ∩ XStage D lam` below `lam`, then the entire `lam`-fibre
`(UOpen D lam)ᶜ` lies in `closure B`. -/
private theorem fiber_subset_closure_of_decode (D : ConnOstData)
    {B : Set (XSet D)} {lam : StageOrd} (hlam : ⊥ < lam)
    (hdec : ∀ x ∈ decodeSet D lam ∩ XStage D lam, ∃ b ∈ B, Agree lam x b.val)
    (hacc : IsAccBelow lam (decodeSet D lam ∩ XStage D lam) infty) :
    (UOpen D lam)ᶜ ⊆ closure B := by
  classical
  have hstageCl : ∀ β : StageOrd, Order.succ lam ≤ β → ∀ w ∈ XStage D β,
      Agree lam w infty →
      ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U →
      ∃ b ∈ B, b.val ∈ U := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ Order.succ lam ≤ β → ∀ w ∈ XStage D β, Agree lam w infty →
        ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U → ∃ b ∈ B, b.val ∈ U) β
      fun β ih hβge w hwX hwlam U hUo hUsat hwU ↦ ?_
    rcases eq_or_lt_of_le hβge with rfl | hβgt
    · obtain ⟨U_lt, V_eq, hU_lt_o, hU_lt_sat, hwU_lt, hV_eq_o, hwV_eq, hUVsub⟩ :=
        exists_split_box_below (Order.covBy_succ lam) hUo hUsat hwU
      have hinfU_lt : infty ∈ U_lt := (hU_lt_sat (agree_symm hwlam)).2 hwU_lt
      obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseUnitI.inter_open_nonempty V_eq hV_eq_o
        ⟨w lam, hwV_eq⟩
      obtain ⟨x, hxS, hxU_lt, hxne, hxg⟩ :=
        splitMap_spec1 D hlam hacc k hU_lt_o hU_lt_sat hinfU_lt
      obtain ⟨b, hbB, hbx⟩ := hdec x hxS
      have hbU_lt : b.val ∈ U_lt := (hU_lt_sat hbx).1 hxU_lt
      have hbne : ¬ Agree lam b.val infty := fun h ↦ hxne (agree_trans hbx h)
      have hblam : b.val lam = denseUnitI k := by
        rw [(b.property lam).resolve_left hbne, ← splitMap_sat D lam hbx, hxg]
      exact ⟨b, hbB, hUVsub b.val hbU_lt (hblam.symm ▸ hkV)⟩
    · by_cases hlim : IsSuccLimit β
      · obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hwU
        let μ : StageOrd := max (Order.succ lam) (Order.succ (I.sup Subtype.val))
        have hμβ : μ < β :=
          max_lt hβgt (hlim.succ_lt (finset_sup_lt (bot_le.trans_lt hβgt)
            fun ξ _ ↦ ξ.property))
        let Bbox : Set Ambient := {z : Ambient | ∀ ξ ∈ I, z ξ.val ∈ u ξ}
        have hBsat : SatBelow μ Bbox := by
          intro y₁ y₂ hy
          simp only [Bbox, mem_ofPred_eq]
          refine forall₂_congr fun ξ hξ ↦ ?_
          have hξμ : ξ.val < μ :=
            (Order.lt_succ_of_le (Finset.le_sup (f := Subtype.val) hξ)).trans_le (le_max_right _ _)
          rw [hy ξ.val hξμ]
        obtain ⟨b, hbB, hbBox⟩ :=
          ih μ hμβ (le_max_left _ _) w (XStage_anti D hμβ.le hwX) hwlam
            Bbox (isOpen_box I u fun ξ hξ ↦ (hu ξ hξ).1) hBsat (fun ξ hξ ↦ (hu ξ hξ).2)
        exact ⟨b, hbB, hIu hbBox⟩
      · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hβgt)
          ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
        have hex : ∃ γ, CovBy γ β := by
          by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
        obtain ⟨γ, hγβ⟩ := hex
        have hγge : Order.succ lam ≤ γ := hγβ.le_of_lt hβgt
        have hlamltγ : lam < γ := lt_of_lt_of_le (Order.lt_succ lam) hγge
        have hγpos : ⊥ < γ := lt_trans hlam hlamltγ
        obtain ⟨U_lt, V_eq, hU_lt_o, hU_lt_sat, hwU_lt, hV_eq_o, hwV_eq, hUVsub⟩ :=
          exists_split_box_below hγβ hUo hUsat hwU
        let W' : Set Ambient :=
          U_lt ∩ {z : Ambient | ¬ Agree γ z infty} ∩ (splitMap D γ ⁻¹' V_eq)
        have hW'o : IsOpen W' := by
          rw [isOpen_iff_forall_mem_open]
          intro q ⟨⟨hqU, hqnot⟩, hqV⟩
          obtain ⟨U_q, hU_qsub, hU_qo, hqU_q⟩ :=
            mem_nhds_iff.1 ((splitMap_cont D γ hqnot).preimage_mem_nhds (hV_eq_o.mem_nhds hqV))
          refine ⟨U_lt ∩ {z | ¬ Agree γ z infty} ∩ U_q,
            fun z ⟨⟨hzU, hznot⟩, hzUq⟩ ↦ ⟨⟨hzU, hznot⟩, hU_qsub hzUq⟩,
            (hU_lt_o.inter (isClosed_agree γ infty).isOpen_compl).inter hU_qo,
            ⟨⟨hqU, hqnot⟩, hqU_q⟩⟩
        have hW'sat : SatBelow γ W' :=
          satBelow_inter (satBelow_inter hU_lt_sat (satBelow_not_agree γ infty))
            fun y₁ y₂ hy ↦ by simp only [mem_preimage, splitMap_sat D γ hy]
        by_cases hwp : Agree γ w infty
        · have hinfU_lt : infty ∈ U_lt := (hU_lt_sat (agree_symm hwp)).2 hwU_lt
          obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseUnitI.inter_open_nonempty V_eq hV_eq_o
            ⟨w γ, hwV_eq⟩
          obtain ⟨u₀, ⟨huU_lt, huX⟩, hulam, hune, hug⟩ :=
            splitMap_spec2 D hγpos hlamltγ k hU_lt_o hU_lt_sat hinfU_lt
          obtain ⟨b, hbB, hbW'⟩ := ih γ hγβ.lt hγge u₀ huX hulam W' hW'o hW'sat
            ⟨⟨huU_lt, hune⟩, by change splitMap D γ u₀ ∈ V_eq; rw [hug]; exact hkV⟩
          have hbγ : b.val γ ∈ V_eq := by
            rw [(b.property γ).resolve_left hbW'.1.2]
            exact hbW'.2
          exact ⟨b, hbB, hUVsub b.val hbW'.1.1 hbγ⟩
        · have hwγ : w γ = splitMap D γ w := (hwX γ hγβ.lt).resolve_left hwp
          obtain ⟨b, hbB, hbW'⟩ := ih γ hγβ.lt hγge w (XStage_anti D hγβ.lt.le hwX) hwlam
            W' hW'o hW'sat
            ⟨⟨hwU_lt, hwp⟩, by change splitMap D γ w ∈ V_eq; rw [← hwγ]; exact hwV_eq⟩
          have hbγ : b.val γ ∈ V_eq := by
            rw [(b.property γ).resolve_left hbW'.1.2]
            exact hbW'.2
          exact ⟨b, hbB, hUVsub b.val hbW'.1.1 hbγ⟩
  intro x hxNotU
  have hxlam : Agree lam x.val infty := not_not.1 hxNotU
  rw [mem_closure_iff]
  intro O hOo hxO
  rw [isOpen_induced_iff] at hOo
  rcases hOo with ⟨U, hUo, rfl⟩
  change x.val ∈ U at hxO
  obtain ⟨I, u, hu, hIu⟩ := exists_box_subset hUo hxO
  let β : StageOrd := max (Order.succ lam) (Order.succ (I.sup id))
  let Bbox : Set Ambient := {z : Ambient | ∀ ξ ∈ I, z ξ ∈ u ξ}
  have hBo : IsOpen Bbox := by
    have hEq : Bbox = ⋂ ξ ∈ I, (fun z : Ambient ↦ z ξ) ⁻¹' (u ξ) := by ext z; simp [Bbox]
    rw [hEq]
    exact isOpen_biInter_finset fun ξ hξ ↦ (hu ξ hξ).1.preimage (continuous_apply ξ)
  have hBsat : SatBelow β Bbox := by
    intro y₁ y₂ hy
    simp only [Bbox, mem_ofPred_eq]
    refine forall₂_congr fun ξ hξ ↦ ?_
    have hξβ : ξ < β :=
      (Order.lt_succ_of_le (Finset.le_sup (f := id) hξ)).trans_le (le_max_right _ _)
    rw [hy ξ hξβ]
  obtain ⟨b, hbB, hbBox⟩ :=
    hstageCl β (le_max_left _ _) x.val (XSet_subset_XStage D β x.property) hxlam
      Bbox hBo hBsat (fun ξ hξ ↦ (hu ξ hξ).2)
  exact ⟨b, hIu hbBox, hbB⟩

/-- Fixed countable basis of `Iio δ → UnitI` for each `δ : StageOrd`. -/
private def stageBasis (δ : StageOrd) : Set (Set (Iio δ → UnitI)) :=
  let : Countable (Iio δ) := (countable_Iio_stageOrd δ).to_subtype
  countableBasis (Iio δ → UnitI)

private theorem countable_stageBasis (δ : StageOrd) : (stageBasis δ).Countable := by
  let : Countable (Iio δ) := (countable_Iio_stageOrd δ).to_subtype
  exact countable_countableBasis (Iio δ → UnitI)

private theorem isBasis_stageBasis (δ : StageOrd) : IsTopologicalBasis (stageBasis δ) := by
  let : Countable (Iio δ) := (countable_Iio_stageOrd δ).to_subtype
  exact isBasis_countableBasis (Iio δ → UnitI)

/-- **Master Sealing Property (★)**: if `∞` lies in the closure of `A \ {∞}`, then there exist a
countable subset `B ⊆ A \ {∞}` and a stage `lam` such that the entire tail `(UOpen D lam)ᶜ` is
contained in `closure B`. -/
private theorem master_sealing (D : ConnOstData) {A : Set (XSet D)}
    (hinf : infPtOf D ∈ closure (A \ {infPtOf D})) :
    ∃ (B : Set (XSet D)) (lam : StageOrd),
      B ⊆ A \ {infPtOf D} ∧ B.Countable ∧ (UOpen D lam)ᶜ ⊆ closure B := by
  classical
  let A' : Set (XSet D) := A \ {infPtOf D}
  have hA'ne : A'.Nonempty := by
    by_contra h
    have hAe : A \ {infPtOf D} = ∅ := not_nonempty_iff_eq_empty.1 h
    rw [hAe, closure_empty] at hinf
    exact hinf
  have hpick : ∀ (δ : StageOrd) (B₀ : stageBasis δ),
      ∃ (a : XSet D) (ξ : StageOrd),
        a ∈ A' ∧ a.val ξ ≠ (0 : UnitI) ∧ (proj δ infty ∈ B₀.val → proj δ a.val ∈ B₀.val) := by
    intro δ B₀
    by_cases hmem : proj δ infty ∈ B₀.val
    · have hBo : IsOpen B₀.val := (isBasis_stageBasis δ).isOpen B₀.property
      have hpreO : IsOpen ((fun x : XSet D ↦ proj δ x.val) ⁻¹' B₀.val) :=
        hBo.preimage ((continuous_proj δ).comp continuous_subtypeVal)
      obtain ⟨a, haB, haA'⟩ := mem_closure_iff.1 hinf _ hpreO hmem
      have hane : a.val ≠ infty := fun hEq ↦ haA'.2 (Subtype.ext hEq)
      have hexξ : ∃ ξ : StageOrd, a.val ξ ≠ (0 : UnitI) := by
        by_contra hall
        push Not at hall
        exact hane (funext hall)
      obtain ⟨ξ, hξ⟩ := hexξ
      exact ⟨a, ξ, haA', hξ, fun _ ↦ haB⟩
    · obtain ⟨a, haA'⟩ := hA'ne
      have hane : a.val ≠ infty := fun hEq ↦ haA'.2 (Subtype.ext hEq)
      have hexξ : ∃ ξ : StageOrd, a.val ξ ≠ (0 : UnitI) := by
        by_contra hall
        push Not at hall
        exact hane (funext hall)
      obtain ⟨ξ, hξ⟩ := hexξ
      exact ⟨a, ξ, haA', hξ, fun h ↦ (hmem h).elim⟩
  choose pickPt pickCoord hpickA' hpickNe hpickProj using hpick
  let Pair : Type := Σ δ : StageOrd, stageBasis δ
  have hmkPair : #Pair ≤ #StageOrd := by
    calc #Pair = Cardinal.sum (fun δ : StageOrd ↦ #(stageBasis δ)) := Cardinal.mk_sigma _
      _ ≤ Cardinal.sum (fun _ : StageOrd ↦ (ℵ₀ : Cardinal.{0})) :=
          Cardinal.sum_le_sum _ _ fun δ ↦
            Cardinal.mk_le_aleph0_iff.2 (countable_stageBasis δ).to_subtype
      _ = #StageOrd * ℵ₀ := by
          simpa only [Cardinal.lift_id] using Cardinal.sum_const StageOrd (ℵ₀ : Cardinal.{0})
      _ = ℵ₁ * ℵ₀ := by rw [cardinal_stageOrd]
      _ ≤ ℵ₁ * ℵ₁ := mul_le_mul_right Cardinal.aleph0_lt_aleph_one.le ℵ₁
      _ = ℵ₁ := Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le
      _ = #StageOrd := cardinal_stageOrd.symm
  obtain ⟨enc⟩ := (Cardinal.le_def _ _).1 hmkPair
  let ptSeq : StageOrd → XSet D := fun η ↦
    if h : ∃ p : Pair, enc p = η then
      let p := Classical.choose h
      pickPt p.1 p.2
    else hA'ne.some
  have hptSeq_mem : ∀ η : StageOrd, ptSeq η ∈ A' := fun η ↦ by
    dsimp only [ptSeq]
    split_ifs with h
    · exact hpickA' _ _
    · exact hA'ne.some_mem
  have hptSeq_enc : ∀ (δ : StageOrd) (B₀ : stageBasis δ),
      ptSeq (enc ⟨δ, B₀⟩) = pickPt δ B₀ := fun δ B₀ ↦ by
    dsimp only [ptSeq]
    have hex : ∃ p : Pair, enc p = enc ⟨δ, B₀⟩ := ⟨⟨δ, B₀⟩, rfl⟩
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    have hp : Classical.choose hex = ⟨δ, B₀⟩ := enc.injective (Classical.choose_spec hex)
    rw [hp]
  have hbd : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ δ < β, ∀ B₀ : stageBasis δ, enc ⟨δ, B₀⟩ < γ ∧ pickCoord δ B₀ < γ := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    let S : Set StageOrd :=
      (⋃ δ : Iio β, ⋃ B₀ : stageBasis δ.val, {enc ⟨δ.val, B₀⟩}) ∪
      (⋃ δ : Iio β, ⋃ B₀ : stageBasis δ.val, {pickCoord δ.val B₀})
    have hSc : S.Countable := by
      refine (Set.countable_iUnion fun δ ↦ ?_).union (Set.countable_iUnion fun δ ↦ ?_)
      · let : Countable (stageBasis δ.val) := (countable_stageBasis δ.val).to_subtype
        exact Set.countable_iUnion fun _ ↦ countable_singleton _
      · let : Countable (stageBasis δ.val) := (countable_stageBasis δ.val).to_subtype
        exact Set.countable_iUnion fun _ ↦ countable_singleton _
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable hSc
    refine ⟨γ, fun δ hδ B₀ ↦ ⟨?_, ?_⟩⟩
    · exact hγ (Or.inl (mem_iUnion.2 ⟨⟨δ, hδ⟩, mem_iUnion.2 ⟨B₀, rfl⟩⟩))
    · exact hγ (Or.inr (mem_iUnion.2 ⟨⟨δ, hδ⟩, mem_iUnion.2 ⟨B₀, rfl⟩⟩))
  choose f hf using hbd
  let K : Set StageOrd := {lam | ∀ β < lam, f β < lam}
  have hK : IsClub K := IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (f β)
  obtain ⟨lam, hlamK, hlamlim, hdecEq⟩ := exists_stage_decode D (fun η ↦ (ptSeq η).val) hK
  let B : Set (XSet D) := ptSeq '' Iio lam
  have hBA' : B ⊆ A' := by
    rintro _ ⟨η, _, rfl⟩
    exact hptSeq_mem η
  have hBc : B.Countable := (countable_Iio_stageOrd lam).image ptSeq
  have hdecB : ∀ x ∈ decodeSet D lam ∩ XStage D lam, ∃ b ∈ B, Agree lam x b.val := by
    intro x ⟨hxD, _⟩
    rw [hdecEq] at hxD
    obtain ⟨η, hη, hag⟩ := hxD
    exact ⟨ptSeq η, ⟨η, hη, rfl⟩, hag⟩
  have hacc : IsAccBelow lam (decodeSet D lam ∩ XStage D lam) infty := by
    intro U hUo hUsat hinfU
    obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hinfU
    let δ : StageOrd := Order.succ (I.sup Subtype.val)
    have hδlam : δ < lam :=
      hlamlim.succ_lt (finset_sup_lt hlamlim.bot_lt fun ξ _ ↦ ξ.property)
    let V : Set (Iio δ → UnitI) :=
      {v | ∀ ξ : I, v ⟨ξ.val.val, Order.lt_succ_of_le
        (Finset.le_sup (f := Subtype.val) ξ.property)⟩ ∈ u ξ.val}
    have hVo : IsOpen V := by
      have hEq : V = ⋂ ξ : I,
          (fun v : Iio δ → UnitI ↦ v ⟨ξ.val.val, Order.lt_succ_of_le
            (Finset.le_sup (f := Subtype.val) ξ.property)⟩) ⁻¹' (u ξ.val) := by
        ext v; simp [V]
      rw [hEq]
      exact isOpen_iInter_of_finite fun ξ ↦
        (hu ξ.val ξ.property).1.preimage
          (continuous_apply (⟨ξ.val.val, Order.lt_succ_of_le
            (Finset.le_sup (f := Subtype.val) ξ.property)⟩ : Iio δ))
    obtain ⟨B₀, hB₀, hmemB₀, hB₀sub⟩ :=
      (isBasis_stageBasis δ).exists_subset_of_mem_open
        (show proj δ infty ∈ V from fun ξ ↦ (hu ξ.val ξ.property).2) hVo
    let β : StageOrd := Order.succ δ
    have hβlam : β < lam := hlamlim.succ_lt hδlam
    have hηlam : enc ⟨δ, ⟨B₀, hB₀⟩⟩ < lam :=
      (hf β δ (Order.lt_succ δ) ⟨B₀, hB₀⟩).1.trans (hlamK β hβlam)
    have hξlam : pickCoord δ ⟨B₀, hB₀⟩ < lam :=
      (hf β δ (Order.lt_succ δ) ⟨B₀, hB₀⟩).2.trans (hlamK β hβlam)
    let a : XSet D := pickPt δ ⟨B₀, hB₀⟩
    have haU : a.val ∈ U := by
      apply hIu
      intro ξ hξ
      exact hB₀sub (hpickProj δ ⟨B₀, hB₀⟩ hmemB₀) ⟨ξ, hξ⟩
    have haDec : a.val ∈ decodeSet D lam ∩ XStage D lam := by
      refine ⟨?_, XSet_subset_XStage D lam a.property⟩
      rw [hdecEq]
      refine ⟨enc ⟨δ, ⟨B₀, hB₀⟩⟩, hηlam, ?_⟩
      rw [hptSeq_enc]
      exact agree_refl lam a.val
    have hane : ¬ Agree lam a.val infty := fun hag ↦
      hpickNe δ ⟨B₀, hB₀⟩ (hag (pickCoord δ ⟨B₀, hB₀⟩) hξlam)
    exact ⟨a.val, ⟨haU, haDec⟩, hane⟩
  exact ⟨B, lam, hBA', hBc, fiber_subset_closure_of_decode D hlamlim.bot_lt hdecB hacc⟩

/-! ### Hereditary separability, complete normality, and sequential properties -/

/-- `XSet D` is hereditarily separable. -/
private theorem hereditarilySeparableSpace_XSet (D : ConnOstData) :
    HereditarilySeparableSpace (XSet D) := ⟨fun A ↦ by
  classical
  have hsep_of_sub_UOpen : ∀ {S : Set (XSet D)} {α : StageOrd}, S ⊆ UOpen D α →
      ∃ C : Set (XSet D), C ⊆ S ∧ C.Countable ∧ S ⊆ closure C := by
    intro S α hSsub
    have : SecondCountableTopology (UOpen D α) := secondCountableTopology_UOpen D α
    let S' : Set (UOpen D α) := Subtype.val ⁻¹' S
    have : SeparableSpace S' := inferInstance
    obtain ⟨C', hC'c, hC'd⟩ := exists_countable_dense S'
    let f : S' → XSet D := fun z ↦ z.val.val
    have hfcont : Continuous f := continuous_subtypeVal.comp continuous_subtypeVal
    refine ⟨f '' C', ?_, hC'c.image f, fun s hsS ↦ ?_⟩
    · rintro _ ⟨z, _, rfl⟩
      exact z.property
    · have hsU : s ∈ UOpen D α := hSsub hsS
      have hmem : (⟨⟨s, hsU⟩, hsS⟩ : S') ∈ closure C' := by rw [hC'd.closure_eq]; trivial
      exact image_closure_subset_closure_image hfcont (mem_image_of_mem f hmem)
  by_cases hinf : infPtOf D ∈ closure (A \ {infPtOf D})
  · obtain ⟨B, lam, hBA', hBc, hBtail⟩ := master_sealing D hinf
    obtain ⟨C, hCsub, hCc, hCcl⟩ := hsep_of_sub_UOpen (S := A ∩ UOpen D lam) inter_subset_right
    let Dset : Set (XSet D) := B ∪ C
    have hDsub : Dset ⊆ A := union_subset (hBA'.trans sdiff_subset) (hCsub.trans inter_subset_left)
    have hDc : Dset.Countable := hBc.union hCc
    let Dsub : Set A := Subtype.val ⁻¹' Dset
    have hDsub_c : Dsub.Countable := hDc.preimage Subtype.val_injective
    refine ⟨⟨Dsub, hDsub_c, dense_iff_inter_open.2 fun O hOo ⟨a, haO⟩ ↦ ?_⟩⟩
    rw [isOpen_induced_iff] at hOo
    rcases hOo with ⟨V, hVo, rfl⟩
    change a.val ∈ V at haO
    have haCl : a.val ∈ closure Dset := by
      by_cases haU : a.val ∈ UOpen D lam
      · exact closure_mono subset_union_right (hCcl ⟨a.property, haU⟩)
      · exact closure_mono subset_union_left (hBtail haU)
    obtain ⟨y, hyV, hyD⟩ := mem_closure_iff.1 haCl V hVo haO
    exact ⟨⟨y, hDsub hyD⟩, hyV, hyD⟩
  · obtain ⟨lam, hlam⟩ := subset_UOpen_of_not_mem_closure D hinf
    obtain ⟨C, hCsub, hCc, hCcl⟩ := hsep_of_sub_UOpen (S := A \ {infPtOf D})
      (subset_closure.trans hlam)
    let Dset : Set (XSet D) := if infPtOf D ∈ A then insert (infPtOf D) C else C
    have hDsub : Dset ⊆ A := by
      dsimp only [Dset]
      split_ifs with hmem
      · exact insert_subset hmem (hCsub.trans sdiff_subset)
      · exact hCsub.trans sdiff_subset
    have hDc : Dset.Countable := by
      dsimp only [Dset]
      split_ifs
      · exact hCc.insert _
      · exact hCc
    let Dsub : Set A := Subtype.val ⁻¹' Dset
    have hDsub_c : Dsub.Countable := hDc.preimage Subtype.val_injective
    refine ⟨⟨Dsub, hDsub_c, dense_iff_inter_open.2 fun O hOo ⟨a, haO⟩ ↦ ?_⟩⟩
    rw [isOpen_induced_iff] at hOo
    rcases hOo with ⟨V, hVo, rfl⟩
    change a.val ∈ V at haO
    have haCl : a.val ∈ closure Dset := by
      by_cases hEq : a.val = infPtOf D
      · have hmemA : infPtOf D ∈ A := hEq ▸ a.property
        have hmemD : a.val ∈ Dset := by
          dsimp only [Dset]
          simp only [hmemA, ↓reduceIte, hEq]
          exact mem_insert _ _
        exact subset_closure hmemD
      · have hCD : C ⊆ Dset := by
          dsimp only [Dset]
          split_ifs
          · exact subset_insert _ _
          · exact Subset.rfl
        exact closure_mono hCD (hCcl ⟨a.property, hEq⟩)
    obtain ⟨y, hyV, hyD⟩ := mem_closure_iff.1 haCl V hVo haO
    exact ⟨⟨y, hDsub hyD⟩, hyV, hyD⟩⟩

/-- Every closed subset `F` of `LSet D` whose `XSet D`-closure avoids `∞` is already closed in
`XSet D`. -/
private theorem isClosed_image_of_not_mem_closure (D : ConnOstData) {F : Set (LSet D)}
    (hF : IsClosed F) (hnot : infPtOf D ∉ closure (Subtype.val '' F)) :
    IsClosed (Subtype.val '' F : Set (XSet D)) := by
  have hEq : closure (Subtype.val '' F : Set (XSet D)) = Subtype.val '' F := by
    apply Subset.antisymm _ subset_closure
    intro x hxCl
    have hxL : x ∈ LSet D := fun hEq ↦ hnot (hEq ▸ hxCl)
    have hxF : (⟨x, hxL⟩ : LSet D) ∈ closure F := by
      rw [closure_subtype]
      exact hxCl
    rw [hF.closure_eq] at hxF
    exact ⟨⟨x, hxL⟩, hxF, rfl⟩
  rw [← hEq]
  exact isClosed_closure

/-- `LSet D` is normal: two disjoint closed subsets of `LSet D` cannot both have `∞` in their
`XSet D`-closure, so one is closed in the compact Hausdorff space `XSet D`. -/
private theorem normalSpace_LSet (D : ConnOstData) : NormalSpace (LSet D) := by
  have hcompX : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  refine ⟨fun F₁ F₂ hF₁ hF₂ hdisj ↦ ?_⟩
  have hsep_left : ∀ {K₁ K₂ : Set (LSet D)}, IsClosed K₁ → IsClosed K₂ → Disjoint K₁ K₂ →
      infPtOf D ∉ closure (Subtype.val '' K₁) → SeparatedNhds K₁ K₂ := by
    intro K₁ K₂ hK₁ hK₂ hKdisj hnot
    have hcl1 : IsClosed (Subtype.val '' K₁ : Set (XSet D)) :=
      isClosed_image_of_not_mem_closure D hK₁ hnot
    have hdisjX : Disjoint (Subtype.val '' K₁ : Set (XSet D)) (closure (Subtype.val '' K₂)) := by
      rw [disjoint_left]
      rintro _ ⟨x, hxK₁, rfl⟩ hxCl₂
      have hxK₂ : x ∈ closure K₂ := by
        rw [closure_subtype]
        exact hxCl₂
      rw [hK₂.closure_eq] at hxK₂
      exact disjoint_left.1 hKdisj hxK₁ hxK₂
    obtain ⟨U, V, hUo, hVo, h1U, h2V, hUV⟩ :=
      normal_separation hcl1 isClosed_closure hdisjX
    exact ⟨Subtype.val ⁻¹' U, Subtype.val ⁻¹' V,
      hUo.preimage continuous_subtypeVal, hVo.preimage continuous_subtypeVal,
      fun x hx ↦ h1U ⟨x, hx, rfl⟩,
      fun x hx ↦ h2V (subset_closure ⟨x, hx, rfl⟩),
      hUV.preimage Subtype.val⟩
  by_cases h1 : infPtOf D ∉ closure (Subtype.val '' F₁)
  · exact hsep_left hF₁ hF₂ hdisj h1
  · push Not at h1
    by_cases h2 : infPtOf D ∉ closure (Subtype.val '' F₂)
    · exact (hsep_left hF₂ hF₁ hdisj.symm h2).symm
    · push Not at h2
      exfalso
      have hsdiff1 : (Subtype.val '' F₁ : Set (XSet D)) \ {infPtOf D} = Subtype.val '' F₁ :=
        sdiff_singleton_eq_self fun ⟨x, _, hxEq⟩ ↦ x.property hxEq
      have hsdiff2 : (Subtype.val '' F₂ : Set (XSet D)) \ {infPtOf D} = Subtype.val '' F₂ :=
        sdiff_singleton_eq_self fun ⟨x, _, hxEq⟩ ↦ x.property hxEq
      obtain ⟨B₁, lam₁, hB₁sub, _, hB₁tail⟩ := master_sealing D (hsdiff1.symm ▸ h1)
      obtain ⟨B₂, lam₂, hB₂sub, _, hB₂tail⟩ := master_sealing D (hsdiff2.symm ▸ h2)
      let lam : StageOrd := max lam₁ lam₂
      obtain ⟨x, hxAg, hxVal⟩ := exists_XSet_at_level D lam (1 : UnitI)
      have hxL : x ∈ LSet D := fun hEq ↦ by
        have h0 : x.val lam = (0 : UnitI) := congrFun (congrArg Subtype.val hEq) lam
        have hval : (1 : ℝ) = 0 := congrArg Subtype.val (hxVal.symm.trans h0)
        norm_num at hval
      have hx1 : (⟨x, hxL⟩ : LSet D) ∈ F₁ := by
        have hxCl : x ∈ closure (Subtype.val '' F₁) :=
          closure_mono (hB₁sub.trans sdiff_subset)
            (hB₁tail fun h ↦ h (agree_mono (le_max_left lam₁ lam₂) hxAg))
        have : (⟨x, hxL⟩ : LSet D) ∈ closure F₁ := by rw [closure_subtype]; exact hxCl
        rwa [hF₁.closure_eq] at this
      have hx2 : (⟨x, hxL⟩ : LSet D) ∈ F₂ := by
        have hxCl : x ∈ closure (Subtype.val '' F₂) :=
          closure_mono (hB₂sub.trans sdiff_subset)
            (hB₂tail fun h ↦ h (agree_mono (le_max_right lam₁ lam₂) hxAg))
        have : (⟨x, hxL⟩ : LSet D) ∈ closure F₂ := by rw [closure_subtype]; exact hxCl
        rwa [hF₂.closure_eq] at this
      exact disjoint_left.1 hdisj hx1 hx2

/-- `LSet D` is perfectly normal (hence completely normal). -/
private theorem perfectlyNormalSpace_LSet (D : ConnOstData) : PerfectlyNormalSpace (LSet D) := by
  have hcompX : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  have : NormalSpace (LSet D) := normalSpace_LSet D
  refine ⟨fun F hF ↦ ?_⟩
  by_cases hinf : infPtOf D ∉ closure (Subtype.val '' F)
  · obtain ⟨lam, hlam⟩ := subset_UOpen_of_not_mem_closure D hinf
    let U_L : Set (LSet D) := Subtype.val ⁻¹' (UOpen D lam)
    have hU_Lo : IsOpen U_L := (isOpen_UOpen D lam).preimage continuous_subtypeVal
    have hFU_L : F ⊆ U_L := fun x hx ↦ hlam (subset_closure ⟨x, hx, rfl⟩)
    let e : U_L → UOpen D lam := fun x ↦ ⟨x.val.val, x.property⟩
    have heEmb : IsEmbedding e := by
      refine ⟨?_, fun x₁ x₂ h ↦
        Subtype.ext (Subtype.ext (congrArg (Subtype.val : UOpen D lam → XSet D) h))⟩
      have h2 : IsInducing ((Subtype.val : LSet D → XSet D) ∘ (Subtype.val : U_L → LSet D)) :=
        IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have heq : (Subtype.val : UOpen D lam → XSet D) ∘ e =
          (Subtype.val : LSet D → XSet D) ∘ (Subtype.val : U_L → LSet D) := rfl
      rw [← heq] at h2
      exact IsInducing.of_comp (continuous_subtypeVal.comp continuous_subtypeVal |>.subtype_mk _)
        continuous_subtypeVal h2
    have : SecondCountableTopology (UOpen D lam) := secondCountableTopology_UOpen D lam
    have : SecondCountableTopology U_L := heEmb.secondCountableTopology
    have : MetrizableSpace U_L := TopologicalSpace.metrizableSpace_of_t3_secondCountable U_L
    have hFsub_cl : IsClosed (Subtype.val ⁻¹' F : Set U_L) := hF.preimage continuous_subtypeVal
    obtain ⟨T, hTo, hTc, hTeq⟩ := hFsub_cl.isGδ
    have hFeq : F = U_L ∩ ⋂ t ∈ T, (Subtype.val '' t : Set (LSet D)) := by
      ext x
      simp only [mem_inter_iff, mem_iInter, mem_image]
      constructor
      · intro hxF
        refine ⟨hFU_L hxF, fun t htT ↦ ⟨⟨x, hFU_L hxF⟩, ?_, rfl⟩⟩
        have hxS : (⟨x, hFU_L hxF⟩ : U_L) ∈ ⋂₀ T := hTeq.symm ▸ hxF
        exact mem_sInter.1 hxS t htT
      · rintro ⟨hxU, hxT⟩
        have hxS : (⟨x, hxU⟩ : U_L) ∈ ⋂₀ T := by
          rw [mem_sInter]
          intro t htT
          obtain ⟨y, hyt, hyEq⟩ := hxT t htT
          have hSub : y = ⟨x, hxU⟩ := Subtype.ext hyEq
          exact hSub ▸ hyt
        rw [← hTeq] at hxS
        exact hxS
    rw [hFeq]
    exact hU_Lo.isGδ.inter
      (IsGδ.biInter_of_isOpen hTc fun t htT ↦ hU_Lo.isOpenMap_subtypeVal t (hTo t htT))
  · push Not at hinf
    have hsdiff : (Subtype.val '' F : Set (XSet D)) \ {infPtOf D} = Subtype.val '' F :=
      sdiff_singleton_eq_self fun ⟨x, _, hxEq⟩ ↦ x.property hxEq
    obtain ⟨B, lam, hBsub, _, hBtail⟩ := master_sealing D (hsdiff.symm ▸ hinf)
    let U_L : Set (LSet D) := Subtype.val ⁻¹' (UOpen D lam)
    have hFc_sub : Fᶜ ⊆ U_L := fun x hxFc ↦ by
      by_contra hxNotU
      have hxCl : x.val ∈ closure (Subtype.val '' F) :=
        closure_mono (hBsub.trans sdiff_subset) (hBtail hxNotU)
      have hxF : x ∈ closure F := by rw [closure_subtype]; exact hxCl
      rw [hF.closure_eq] at hxF
      exact hxFc hxF
    let e : (Fᶜ : Set (LSet D)) → UOpen D lam := fun x ↦ ⟨x.val.val, hFc_sub x.property⟩
    have heEmb : IsEmbedding e := by
      refine ⟨?_, fun x₁ x₂ h ↦
        Subtype.ext (Subtype.ext (congrArg (Subtype.val : UOpen D lam → XSet D) h))⟩
      have h2 : IsInducing ((Subtype.val : LSet D → XSet D) ∘
          (Subtype.val : (Fᶜ : Set (LSet D)) → LSet D)) :=
        IsInducing.subtypeVal.comp IsInducing.subtypeVal
      have heq : (Subtype.val : UOpen D lam → XSet D) ∘ e =
          (Subtype.val : LSet D → XSet D) ∘ (Subtype.val : (Fᶜ : Set (LSet D)) → LSet D) := rfl
      rw [← heq] at h2
      exact IsInducing.of_comp (continuous_subtypeVal.comp continuous_subtypeVal |>.subtype_mk _)
        continuous_subtypeVal h2
    have : SecondCountableTopology (UOpen D lam) := secondCountableTopology_UOpen D lam
    have : SecondCountableTopology (Fᶜ : Set (LSet D)) := heEmb.secondCountableTopology
    have hreg : ∀ x : (Fᶜ : Set (LSet D)),
        ∃ W K : Set (LSet D), IsOpen W ∧ IsClosed K ∧ x.val ∈ W ∧ W ⊆ K ∧ K ⊆ Fᶜ := by
      intro x
      obtain ⟨K, ⟨hKnhds, hKcl⟩, hKsub⟩ :=
        (closed_nhds_basis x.val).mem_iff.1 (hF.isOpen_compl.mem_nhds x.property)
      exact ⟨interior K, K, isOpen_interior, hKcl, mem_interior_iff_mem_nhds.2 hKnhds,
        interior_subset, hKsub⟩
    choose W K hWo hKcl hxW hWK hKF using hreg
    let Bs : Set (Set (Fᶜ : Set (LSet D))) :=
      {B₀ ∈ countableBasis (Fᶜ : Set (LSet D)) |
        ∃ x : (Fᶜ : Set (LSet D)), B₀ ⊆ Subtype.val ⁻¹' W x}
    have hBsc : Bs.Countable := (countable_countableBasis _).mono fun _ h ↦ h.1
    choose xOf hxOf using fun B₀ : Bs ↦ B₀.property.2
    have hFeq : F = ⋂ B₀ : Bs, (K (xOf B₀))ᶜ := by
      ext y
      simp only [mem_iInter, mem_compl_iff]
      constructor
      · intro hyF B₀ hyK
        exact hKF (xOf B₀) hyK hyF
      · intro hall
        by_contra hyFc
        let y' : (Fᶜ : Set (LSet D)) := ⟨y, hyFc⟩
        have hWy'o : IsOpen (Subtype.val ⁻¹' W y' : Set (Fᶜ : Set (LSet D))) :=
          (hWo y').preimage continuous_subtypeVal
        obtain ⟨B₀, hB₀, hy'B₀, hB₀sub⟩ :=
          (isBasis_countableBasis (Fᶜ : Set (LSet D))).exists_subset_of_mem_open (hxW y') hWy'o
        have hB₀in : B₀ ∈ Bs := ⟨hB₀, ⟨y', hB₀sub⟩⟩
        have hyK : y ∈ K (xOf ⟨B₀, hB₀in⟩) := hWK _ (hxOf ⟨B₀, hB₀in⟩ hy'B₀)
        exact hall ⟨B₀, hB₀in⟩ hyK
    rw [hFeq]
    have : Countable Bs := hBsc.to_subtype
    exact IsGδ.iInter_of_isOpen fun B₀ ↦ (hKcl (xOf B₀)).isOpen_compl

/-- `XSet D` is completely normal (`T₅*`). -/
private theorem completelyNormalSpace_XSet (D : ConnOstData) :
    CompletelyNormalSpace (XSet D) := by
  have hcompX : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  have : PerfectlyNormalSpace (LSet D) := perfectlyNormalSpace_LSet D
  have : CompletelyNormalSpace (LSet D) := inferInstance
  have he : IsOpenEmbedding (Subtype.val : LSet D → XSet D) :=
    (isClosed_singleton (x := infPtOf D)).isOpen_compl.isOpenEmbedding_subtypeVal
  exact completelyNormalSpace_of_isOpenEmbedding he (y := infPtOf D) Subtype.range_coe

/-- Extracting a convergent subsequence in `LSet D` from a cluster point in some open `UOpen D α`.
-/
private theorem exists_subseq_tendsto_of_mapClusterPt (D : ConnOstData) {u : ℕ → LSet D}
    {α : StageOrd} {z : LSet D} (hzU : z.val ∈ UOpen D α)
    (hclust : MapClusterPt z.val atTop (fun n ↦ (u n).val)) :
    ∃ φ : ℕ → ℕ, StrictMono φ ∧ Tendsto (u ∘ φ) atTop (𝓝 z) := by
  have : SecondCountableTopology (UOpen D α) := secondCountableTopology_UOpen D α
  have hcg : (𝓝 z.val).IsCountablyGenerated := by
    have hmap := (isOpen_UOpen D α).isOpenEmbedding_subtypeVal.map_nhds_eq ⟨z.val, hzU⟩
    rw [← hmap]
    infer_instance
  obtain ⟨B, hB⟩ := Filter.exists_antitone_basis (𝓝 z.val)
  have hstep : ∀ N k : ℕ, ∃ n ≥ N, (u n).val ∈ B k := fun N k ↦
    Filter.frequently_atTop.1
      (mapClusterPt_iff_frequently.1 hclust (B k) (hB.mem k)) N
  let φ : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0 0)) fun k prev ↦
    Classical.choose (hstep (prev + 1) (k + 1))
  have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
    Nat.lt_of_succ_le (Classical.choose_spec (hstep (φ k + 1) (k + 1))).1
  have hφ_mem : ∀ k : ℕ, (u (φ k)).val ∈ B k := fun k ↦ by
    cases k with
    | zero => exact (Classical.choose_spec (hstep 0 0)).2
    | succ k => exact (Classical.choose_spec (hstep (φ k + 1) (k + 1))).2
  refine ⟨φ, hφ_mono, ?_⟩
  rw [IsInducing.subtypeVal.tendsto_nhds_iff, hB.toHasBasis.tendsto_right_iff]
  intro k _
  exact eventually_atTop.2 ⟨k, fun n hn ↦ hB.antitone hn (hφ_mem n)⟩

/-- `LSet D` is sequentially compact. -/
private theorem seqCompactSpace_LSet (D : ConnOstData) : SeqCompactSpace (LSet D) := by
  have hcompX : CompactSpace (XSet D) := isCompact_iff_compactSpace.1 (isClosed_XSet D).isCompact
  rw [seqCompactSpace_iff]
  intro u _
  let S : Set (XSet D) := range (fun n ↦ (u n).val)
  by_cases hinf : infPtOf D ∉ closure S
  · obtain ⟨lam, hlam⟩ := subset_UOpen_of_not_mem_closure D hinf
    have hKc : IsCompact (closure S) := isClosed_closure.isCompact
    obtain ⟨z, hzCl, hclust⟩ := hKc.exists_clusterPt (f := Filter.map (fun n ↦ (u n).val) atTop)
      (le_principal_iff.2 (Filter.mem_map.2
        (Eventually.of_forall fun n ↦ subset_closure (mem_range_self n))))
    have hzU : z ∈ UOpen D lam := hlam hzCl
    have hzL : z ∈ LSet D := UOpen_subset_LSet D lam hzU
    obtain ⟨φ, hφ, htend⟩ :=
      exists_subseq_tendsto_of_mapClusterPt D (z := ⟨z, hzL⟩) hzU hclust
    exact ⟨⟨z, hzL⟩, mem_univ _, φ, hφ, htend⟩
  · push Not at hinf
    have hsdiff : S \ {infPtOf D} = S :=
      sdiff_singleton_eq_self fun ⟨n, hn⟩ ↦ (u n).property hn
    obtain ⟨B, lam, hBsub, _, hBtail⟩ := master_sealing D (hsdiff.symm ▸ hinf)
    have htail : (UOpen D lam)ᶜ ⊆ closure S :=
      hBtail.trans (closure_mono (hBsub.trans sdiff_subset))
    have hpt : ∀ t : Ioc (0 : ℝ) 1,
        ∃ z : XSet D, Agree lam z.val infty ∧ z.val lam = ⟨t.val, t.property.1.le, t.property.2⟩ :=
      fun t ↦ exists_XSet_at_level D lam ⟨t.val, t.property.1.le, t.property.2⟩
    choose zPt hzAg hzVal using hpt
    have hzInj : Injective zPt := fun t₁ t₂ hEq ↦ by
      apply Subtype.ext
      have h1 : (zPt t₁).val lam = (zPt t₂).val lam := congrFun (congrArg Subtype.val hEq) lam
      rw [hzVal t₁, hzVal t₂] at h1
      exact congrArg (Subtype.val : UnitI → ℝ) h1
    have hexNot : ∃ t : Ioc (0 : ℝ) 1, zPt t ∉ S := by
      by_contra hall
      push Not at hall
      have hcnt : (range zPt).Countable := (countable_range _).mono fun _ ⟨t, ht⟩ ↦ ht ▸ hall t
      have hle : #(Ioc (0 : ℝ) 1) ≤ ℵ₀ := by
        have h1 : #(Ioc (0 : ℝ) 1) ≤ #(range zPt) :=
          Cardinal.mk_le_of_injective (f := fun t ↦ (⟨zPt t, mem_range_self t⟩ : range zPt))
            fun _ _ h ↦ hzInj (congrArg Subtype.val h)
        exact h1.trans (Cardinal.mk_le_aleph0_iff.2 hcnt.to_subtype)
      rw [Cardinal.mk_Ioc_real zero_lt_one] at hle
      exact Cardinal.aleph0_lt_continuum.not_ge hle
    obtain ⟨t, htNot⟩ := hexNot
    have hzCl : zPt t ∈ closure S := htail fun h ↦ h (hzAg t)
    have hclust : MapClusterPt (zPt t) atTop (fun n ↦ (u n).val) := by
      rw [mapClusterPt_iff_frequently]
      intro W hW
      rw [Filter.frequently_atTop]
      intro N
      let F : Set (XSet D) := (fun n ↦ (u n).val) '' {n : ℕ | n < N}
      have hFc : IsClosed F := ((finite_lt_nat N).image _).isClosed
      have hzF : zPt t ∉ F := fun ⟨n, _, hne⟩ ↦ htNot ⟨n, hne⟩
      have hV : W \ F ∈ 𝓝 (zPt t) := inter_mem hW (hFc.isOpen_compl.mem_nhds hzF)
      obtain ⟨y, hyV, n, rfl⟩ := mem_closure_iff_nhds.1 hzCl (W \ F) hV
      refine ⟨n, ?_, hyV.1⟩
      by_contra hlt
      exact hyV.2 ⟨n, not_le.1 hlt, rfl⟩
    have hzU : zPt t ∈ UOpen D (Order.succ lam) := fun hag ↦ by
      have h0 : (zPt t).val lam = (0 : UnitI) := hag lam (Order.lt_succ lam)
      rw [hzVal t] at h0
      have hval : (t : ℝ) = 0 := congrArg Subtype.val h0
      linarith [t.property.1]
    have hzL : zPt t ∈ LSet D := UOpen_subset_LSet D (Order.succ lam) hzU
    obtain ⟨φ, hφ, htend⟩ :=
      exists_subseq_tendsto_of_mapClusterPt D (z := ⟨zPt t, hzL⟩) hzU hclust
    exact ⟨⟨zPt t, hzL⟩, mem_univ _, φ, hφ, htend⟩

/-- `XSet D` is sequentially compact. -/
private theorem seqCompactSpace_XSet (D : ConnOstData) : SeqCompactSpace (XSet D) := by
  have : SeqCompactSpace (LSet D) := seqCompactSpace_LSet D
  rw [seqCompactSpace_iff]
  intro u _
  by_cases hfreq : ∃ᶠ n in atTop, u n = infPtOf D
  · have hstep : ∀ N : ℕ, ∃ n ≥ N, u n = infPtOf D := fun N ↦ Filter.frequently_atTop.1 hfreq N
    let φ : ℕ → ℕ := Nat.rec (Classical.choose (hstep 0)) fun _ prev ↦
      Classical.choose (hstep (prev + 1))
    have hφ_mono : StrictMono φ := strictMono_nat_of_lt_succ fun k ↦
      Nat.lt_of_succ_le (Classical.choose_spec (hstep (φ k + 1))).1
    have hφ_eq : ∀ k : ℕ, u (φ k) = infPtOf D := fun k ↦ by
      cases k with
      | zero => exact (Classical.choose_spec (hstep 0)).2
      | succ k => exact (Classical.choose_spec (hstep (φ k + 1))).2
    refine ⟨infPtOf D, mem_univ _, φ, hφ_mono, ?_⟩
    exact tendsto_const_nhds.congr fun k ↦ (hφ_eq k).symm
  · rw [Filter.not_frequently] at hfreq
    obtain ⟨N, hN⟩ := eventually_atTop.1 hfreq
    let v : ℕ → LSet D := fun k ↦ ⟨u (N + k), hN (N + k) (Nat.le_add_right N k)⟩
    obtain ⟨z, -, ψ, hψ_mono, htend⟩ :=
      SeqCompactSpace.isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    refine ⟨z.val, mem_univ _, fun k ↦ N + ψ k, fun _ _ h ↦ Nat.add_lt_add_left (hψ_mono h) N, ?_⟩
    exact (continuous_subtypeVal.tendsto z).comp htend

/-- `XSet D` is not sequential: `LSet D` is sequentially closed (being sequentially compact) yet
not closed (its complement `{∞}` is not open in the nontrivial preconnected space `XSet D`). -/
private theorem not_sequentialSpace_XSet (D : ConnOstData) : ¬ SequentialSpace (XSet D) := by
  intro _
  have : SeqCompactSpace (LSet D) := seqCompactSpace_LSet D
  have hLseq : IsSeqClosed (LSet D) := by
    intro u z hu huz
    let v : ℕ → LSet D := fun n ↦ ⟨u n, hu n⟩
    obtain ⟨x, -, φ, hφ, hx⟩ :=
      SeqCompactSpace.isSeqCompact_univ (x := v) (fun _ ↦ mem_univ _)
    have h1 : Tendsto (u ∘ φ) atTop (𝓝 x.val) := (continuous_subtypeVal.tendsto x).comp hx
    have h2 : Tendsto (u ∘ φ) atTop (𝓝 z) := huz.comp hφ.tendsto_atTop
    have hzx : z = x.val := tendsto_nhds_unique h2 h1
    exact hzx ▸ x.property
  have hLclosed : IsClosed (LSet D) := hLseq.isClosed
  have hinfOpen : IsOpen ({infPtOf D} : Set (XSet D)) := by
    have hEq : ({infPtOf D} : Set (XSet D)) = (LSet D)ᶜ := by simp [LSet]
    rw [hEq]
    exact hLclosed.isOpen_compl
  have hinfClopen : IsClopen ({infPtOf D} : Set (XSet D)) := ⟨isClosed_singleton, hinfOpen⟩
  have hconn : PreconnectedSpace (XSet D) := Subtype.preconnectedSpace (isPreconnected_XSet D)
  have huniv : ({infPtOf D} : Set (XSet D)) = Set.univ :=
    hinfClopen.eq_univ ⟨infPtOf D, rfl⟩
  obtain ⟨x, _, hxVal⟩ := exists_XSet_at_level D ⊥ (1 : UnitI)
  have hxEq : x = infPtOf D := by
    have : x ∈ ({infPtOf D} : Set (XSet D)) := huniv ▸ mem_univ x
    exact mem_singleton_iff.1 this
  have h0 : x.val ⊥ = (0 : UnitI) := congrFun (congrArg Subtype.val hxEq) ⊥
  have hval : (1 : ℝ) = 0 := congrArg Subtype.val (hxVal.symm.trans h0)
  norm_num at hval

/-! ### Cardinality bounds on `XSet D` -/

private theorem card_le_continuum_XSet (D : ConnOstData) : #(XSet D) ≤ 𝔠 := by
  classical
  let f : XSet D → Option (StageOrd × UnitI) := fun x ↦
    if h : ∃ β : StageOrd, x.val β ≠ (0 : UnitI) then
      let α := wellFounded_lt.min {β | x.val β ≠ (0 : UnitI)} h
      some (α, x.val α)
    else none
  have hfinj : Injective f := by
    intro x y hEq
    dsimp only [f] at hEq
    by_cases hx : ∃ β : StageOrd, x.val β ≠ (0 : UnitI) <;>
      by_cases hy : ∃ β : StageOrd, y.val β ≠ (0 : UnitI) <;>
      simp only [hx, hy, ↓reduceDIte] at hEq
    · have hpair := Option.some.inj hEq
      have hαeq : wellFounded_lt.min {β | x.val β ≠ (0 : UnitI)} hx =
          wellFounded_lt.min {β | y.val β ≠ (0 : UnitI)} hy := congrArg Prod.fst hpair
      let α := wellFounded_lt.min {β | x.val β ≠ (0 : UnitI)} hx
      have hxlt : ∀ ξ < α, x.val ξ = (0 : UnitI) := fun ξ hξ ↦
        not_not.1 fun hne ↦ wellFounded_lt.not_lt_min {β | x.val β ≠ (0 : UnitI)} hne hξ
      have hylt : ∀ ξ < α, y.val ξ = (0 : UnitI) := fun ξ hξ ↦
        not_not.1 fun hne ↦ by
          have hξy : ξ < wellFounded_lt.min {β | y.val β ≠ (0 : UnitI)} hy := hαeq ▸ hξ
          exact wellFounded_lt.not_lt_min {β | y.val β ≠ (0 : UnitI)} hne hξy
      have hvalEq : x.val α = y.val α := by
        have hv := congrArg Prod.snd hpair
        simpa only [← hαeq] using hv
      have hnotAg : ¬ Agree (Order.succ α) x.val infty := fun hag ↦
        wellFounded_lt.min_mem {β | x.val β ≠ (0 : UnitI)} hx (hag α (Order.lt_succ α))
      have hxyAg : Agree (Order.succ α) x.val y.val := fun ξ hξ ↦ by
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hξ) with rfl | hξlt
        · exact hvalEq
        · rw [hxlt ξ hξlt, hylt ξ hξlt]
      exact unique_above_of_not_agree D hnotAg hxyAg
    · exact (Option.some_ne_none _ hEq).elim
    · exact (Option.some_ne_none _ hEq.symm).elim
    · push Not at hx hy
      exact Subtype.ext (funext fun β ↦ (hx β).trans (hy β).symm)
  calc #(XSet D) ≤ #(Option (StageOrd × UnitI)) := Cardinal.mk_le_of_injective hfinj
    _ = #(StageOrd × UnitI) + 1 := Cardinal.mk_option
    _ = #StageOrd * #UnitI + 1 := by simp only [Cardinal.mk_prod, Cardinal.lift_id]
    _ = ℵ₁ * 𝔠 + 1 := by rw [cardinal_stageOrd, Cardinal.mk_Icc_real zero_lt_one]
    _ ≤ 𝔠 * 𝔠 + 1 := by gcongr; exact Cardinal.aleph_one_le_continuum
    _ = 𝔠 + 1 := by rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le]
    _ = 𝔠 := Cardinal.add_one_eq Cardinal.aleph0_lt_continuum.le

private theorem continuum_le_card_XSet (D : ConnOstData) : 𝔠 ≤ #(XSet D) := by
  choose lift _ hlift using fun t : UnitI ↦ exists_XSet_at_level D ⊥ t
  have hlinj : Injective lift := fun t₁ t₂ hEq ↦ by
    have h1 : (lift t₁).val ⊥ = (lift t₂).val ⊥ := congrFun (congrArg Subtype.val hEq) ⊥
    rwa [hlift t₁, hlift t₂] at h1
  calc 𝔠 = #UnitI := (Cardinal.mk_Icc_real zero_lt_one).symm
    _ ≤ #(XSet D) := Cardinal.mk_le_of_injective hlinj

/-! ### Connected Ostaszewski continuum (`Type 0`) and all 28 Compact Hausdorff properties -/

/-- Fixed `ConnOstData` extracted from `Diamond`. -/
private def chosenData (h : Diamond) : ConnOstData :=
  Classical.choice (exists_connOstData h)

/-- Connected Ostaszewski continuum (`Type 0`), defined under `OrdinalCombinatorics.Diamond` as a
closed connected subspace of `OrdinalCombinatorics.OmegaOne → [0, 1]`. -/
def Space (h : Diamond) : Type := XSet (chosenData h)

/-- The distinguished point `∞` of `Space h`. -/
def infPt (h : Diamond) : Space h := infPtOf (chosenData h)

/-- The subspace topology on `Space h`, inherited from
`OrdinalCombinatorics.OmegaOne → [0, 1]`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (XSet (chosenData h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact (ambient, theorem form). -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  isCompact_iff_compactSpace.1 (isClosed_XSet (chosenData h)).isCompact

/-- `Space h` is compact (ambient). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) :=
  compactSpace

/-- `Space h` is Hausdorff (ambient, theorem form). -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (XSet (chosenData h)))

/-- `Space h` is Hausdorff (ambient). -/
instance instT2Space (h : Diamond) : T2Space (Space h) :=
  t2Space

/-- `Space h` is preconnected (property 28, theorem form). -/
theorem preconnectedSpace {h : Diamond} : PreconnectedSpace (Space h) :=
  Subtype.preconnectedSpace (isPreconnected_XSet (chosenData h))

/-- `Space h` is preconnected (property 28). -/
instance instPreconnectedSpace (h : Diamond) : PreconnectedSpace (Space h) :=
  preconnectedSpace

/-- `Space h` is hereditarily separable (property 19, theorem form). -/
theorem hereditarilySeparableSpace {h : Diamond} : HereditarilySeparableSpace (Space h) :=
  hereditarilySeparableSpace_XSet (chosenData h)

/-- `Space h` is hereditarily separable (property 19). -/
instance instHereditarilySeparableSpace (h : Diamond) : HereditarilySeparableSpace (Space h) :=
  hereditarilySeparableSpace

/-- `Space h` is completely normal (property 18, theorem form). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace_XSet (chosenData h)

/-- `Space h` is completely normal (property 18). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` is sequentially compact (property 13, theorem form). -/
theorem seqCompactSpace {h : Diamond} : SeqCompactSpace (Space h) :=
  seqCompactSpace_XSet (chosenData h)

/-- `Space h` is sequentially compact (property 13). -/
instance instSeqCompactSpace (h : Diamond) : SeqCompactSpace (Space h) :=
  seqCompactSpace

/-- `Space h` has cardinality at most `𝔠` (property 3). -/
theorem cardinalityAtMostContinuum {h : Diamond} : #(Space h) ≤ 𝔠 :=
  card_le_continuum_XSet (chosenData h)

/-- `Space h` has cardinality exactly `𝔠`. -/
theorem cardinal_eq_continuum {h : Diamond} : #(Space h) = 𝔠 :=
  le_antisymm cardinalityAtMostContinuum (continuum_le_card_XSet (chosenData h))

/-- `Space h` is uncountable (property 2: `countable` = false). -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦ by
  have hle : #(Space h) ≤ ℵ₀ := Cardinal.mk_le_aleph0
  rw [cardinal_eq_continuum] at hle
  exact Cardinal.aleph0_lt_continuum.not_ge hle

/-- `Space h` is infinite (property 1: `finite` = false). -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) :=
  ⟨infPt h⟩

/-- `Space h` is nontrivial. -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` is connected (nonempty and preconnected). -/
theorem connectedSpace {h : Diamond} : ConnectedSpace (Space h) :=
  { toPreconnectedSpace := preconnectedSpace
    toNonempty := instNonempty h }

/-- `Space h` is connected. -/
instance instConnectedSpace (h : Diamond) : ConnectedSpace (Space h) :=
  connectedSpace

/-- `Space h` has weight at most `𝔠` (property 4). -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight
    (cardinalityAtMostContinuum (h := h))

/-- `Space h` is separable (property 6). -/
theorem separableSpace {h : Diamond} : SeparableSpace (Space h) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` satisfies the countable chain condition (property 7). -/
theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace (h := h)
  countableChainCondition_of_separableSpace

/-- `Space h` has countable tightness (property 11). -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- `Space h` has a nontrivial convergent sequence (property 14). -/
theorem hasNontrivialConvergentSequence {h : Diamond} :
    HasNontrivialConvergentSequence (Space h) :=
  CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h))

/-- `Space h` is not sequential (property 10: false). -/
theorem not_sequentialSpace {h : Diamond} : ¬ SequentialSpace (Space h) :=
  not_sequentialSpace_XSet (chosenData h)

/-- `Space h` is not Fréchet–Urysohn (property 9: false). -/
theorem not_frechetUrysohnSpace {h : Diamond} : ¬ FrechetUrysohnSpace (Space h) := fun _ ↦
  not_sequentialSpace (h := h) inferInstance

/-- `Space h` is not first countable (property 8: false). -/
theorem not_firstCountableTopology {h : Diamond} : ¬ FirstCountableTopology (Space h) := fun _ ↦
  not_frechetUrysohnSpace (h := h) inferInstance

/-- `Space h` is not metrizable (property 5: false). -/
theorem not_metrizableSpace {h : Diamond} : ¬ MetrizableSpace (Space h) := fun _ ↦
  not_firstCountableTopology (h := h) inferInstance

/-- `Space h` is not radial (property 12: false). -/
theorem not_radialSpace {h : Diamond} : ¬ RadialSpace (Space h) := by
  intro _
  have := countablyTightSpace (h := h)
  exact not_frechetUrysohnSpace (h := h) CompactHausdorff.radial_countablyTight_frechetUrysohn

/-- `Space h` does not contain a copy of `βℕ` (property 15: false). -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum
    (cardinalityAtMostContinuum (h := h))

/-- `Space h` is not perfectly normal (property 16: false). -/
theorem not_perfectlyNormalSpace {h : Diamond} : ¬ PerfectlyNormalSpace (Space h) := fun _ ↦
  not_firstCountableTopology (h := h)
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `Space h` is not hereditarily paracompact (property 17: false). -/
theorem not_hereditarilyParacompactSpace {h : Diamond} :
    ¬ HereditarilyParacompactSpace (Space h) := fun _ ↦
  not_perfectlyNormalSpace (h := h)
    (CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal (ccc (h := h)))

/-- `Space h` is not zero-dimensional (property 21: false). -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ ZeroDimensionalSpace (Space h) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Space h)
  obtain ⟨U, hUclop, hxU, hUsub⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton hxy
  exact hUsub (hUclop.eq_univ ⟨x, hxU⟩ ▸ mem_univ y) rfl

/-- `Space h` is not scattered (property 20: false). -/
theorem not_scatteredSpace {h : Diamond} : ¬ ScatteredSpace (Space h) := fun _ ↦
  not_zeroDimensionalSpace (h := h)
    TopologyByExample.zeroDimensionalSpace_of_paracompactSpace_of_t2Space_of_scatteredSpace

/-- `Space h` is not an F-space (property 23: false). -/
theorem not_fSpace {h : Diamond} : ¬ FSpace (Space h) := fun _ ↦
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
    (hasNontrivialConvergentSequence (h := h))

/-- `Space h` is not extremally disconnected (property 22: false). -/
theorem not_extremallyDisconnected {h : Diamond} : ¬ ExtremallyDisconnected (Space h) := fun _ ↦
  not_fSpace (h := h) CompactHausdorff.extremallyDisconnected_fSpace

/-- `Space h` is not linearly orderable (property 24: false). -/
theorem not_linearlyOrderable {h : Diamond} :
    ¬ ∃ o : LinearOrder (Space h), @OrderTopology (Space h) _ o.toPreorder := fun ho ↦
  not_radialSpace (h := h) (CompactHausdorff.linearlyOrderable_radial ho)

/-- `Space h` is not dyadic (property 25: false). -/
theorem not_dyadicSpace {h : Diamond} : ¬ DyadicSpace (Space h) := by
  intro _
  have := countablyTightSpace (h := h)
  exact not_metrizableSpace (h := h) CompactHausdorff.dyadic_countableTightness_metrizable

/-- `Space h` is not Corson compact (property 27: false). -/
theorem not_corsonCompactSpace {h : Diamond} : ¬ CorsonCompactSpace (Space h) := fun _ ↦
  not_frechetUrysohnSpace (h := h) CompactHausdorff.corsonCompact_frechetUrysohn

/-- `Space h` is not Eberlein compact (property 26: false). -/
theorem not_eberleinCompactSpace {h : Diamond} : ¬ EberleinCompactSpace (Space h) := fun _ ↦
  not_corsonCompactSpace (h := h) CompactHausdorff.eberleinCompact_corsonCompact

end TopologyByExample.ConnectedOstaszewski
