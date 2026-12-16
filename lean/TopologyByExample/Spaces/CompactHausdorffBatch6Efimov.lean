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
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Axioms.ConsolidatedPart01
public import TopologyByExample.Spaces.CompactHausdorffFedorchuk
public import TopologyByExample.Spaces.ConcentricCircles
public import TopologyByExample.Theorems.CompactHausdorffClasses
public import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
public import TopologyByExample.Theorems.CompactHausdorffCore
public import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.CountableChainCondition
public import TopologyByExample.Theorems.DiamondLadders
public import TopologyByExample.Theorems.Disconnectedness
public import TopologyByExample.Theorems.Separation

/-!
# Connected Fedorchuk compactum and Efimov diversity under diamond

Under Jensen's diamond principle (`OrdinalCombinatorics.Diamond`), this file constructs five
Efimov-type compact Hausdorff spaces (each living in `Type 0` with all 28 study properties
established):

1. `TopologyByExample.ConnectedFedorchuk.Space h : Type`: a **connected** Fedorchuk compactum
   (a compact Hausdorff continuum of cardinality `2 ^ 𝔠` with weight at most `𝔠`, completely
   normal, hereditarily separable, countably tight, with no nontrivial convergent sequence and no
   copy of `βℕ`). It is built as a transfinite inverse limit inside `ω₁ → [0, 1]` via monotone
   single-point `[0, 1]`-splittings governed by continuous piecewise-linear annulus functions of a
   stage pseudometric `distBelow`.
2. `TopologyByExample.FedorchukDuplicate.Space h : Type`: the Alexandroff duplicate of
   `Fedorchuk.Space h`, a zero-dimensional, completely normal, countably tight Efimov compactum
   with weight strictly above `𝔠` and failing the countable chain condition (hence non-separable
   and not hereditarily separable).
3. `TopologyByExample.ConnectedFedorchukDuplicate.Space h : Type`: the Alexandroff duplicate of
   `ConnectedFedorchuk.Space h`, a disconnected, non-zero-dimensional, completely normal, countably
   tight Efimov compactum with weight strictly above `𝔠` and failing `ccc`.
4. `TopologyByExample.FedorchukPartialDuplicate.Space h : Type`: a partial Alexandroff duplicate
   of `Fedorchuk.Space h` over a continuum-sized subset, yielding a zero-dimensional, completely
   normal, countably tight, non-`ccc` Efimov compactum of weight at most `𝔠`.
5. `TopologyByExample.ConnectedFedorchukPartialDuplicate.Space h : Type`: a partial Alexandroff
   duplicate of `ConnectedFedorchuk.Space h` over a continuum-sized subset, yielding a
   disconnected, non-zero-dimensional, completely normal, countably tight, non-`ccc` Efimov
   compactum of weight at most `𝔠`.

In the sequential variant, each splitting reserves the midpoint
which is never split again. Both endpoints remain available for
the binary tree. Any sequence without a constant subsequence clusters
on an entire projection fibre, thus at a point determined by countably
many coordinates. This gives a convergent subsequence.

This file was written by Gemini (Google's AI model) and Codex (OpenAI's
AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section

open Set Order Filter Topology TopologicalSpace Function
open scoped Cardinal

namespace TopologyByExample.ConnectedFedorchuk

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

private theorem countable_Iic_stageOrd (α : StageOrd) : (Iic α).Countable :=
  (countable_Iio_stageOrd (Order.succ α)).mono fun _ hx ↦
    mem_Iio.2 (Order.lt_succ_of_le (mem_Iic.1 hx))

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

private theorem satBelow_mono {β α : StageOrd} (hβα : β ≤ α) {S : Set Ambient}
    (hS : SatBelow β S) : SatBelow α S :=
  fun _ _ hxy ↦ hS (agree_mono hβα hxy)

private theorem satBelow_inter {α : StageOrd} {S T : Set Ambient}
    (hS : SatBelow α S) (hT : SatBelow α T) : SatBelow α (S ∩ T) :=
  fun _ _ hxy ↦ and_congr (hS hxy) (hT hxy)

private theorem satBelow_compl {α : StageOrd} {S : Set Ambient} (hS : SatBelow α S) :
    SatBelow α Sᶜ :=
  fun _ _ hxy ↦ not_congr (hS hxy)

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

private theorem distBelow_le_one (α : StageOrd) (hα : ⊥ < α) (x y : Ambient) :
    distBelow α hα x y ≤ 1 := by
  have htsum : (∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1)) = 1 := by
    have h1 : (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 1)) = fun n : ℕ ↦ (1 / 2 : ℝ) * (1 / 2 : ℝ) ^ n := by
      ext n; ring
    rw [h1, tsum_mul_left, tsum_geometric_two]
    norm_num
  calc distBelow α hα x y
      ≤ ∑' n : ℕ, (1 / 2 : ℝ) ^ (n + 1) :=
        (summable_distBelow_term α hα x y).tsum_le_tsum (fun n ↦ by
          calc (1 / 2 : ℝ) ^ (n + 1) *
                  |(x (enumOrd α hα n).val : ℝ) - (y (enumOrd α hα n).val : ℝ)|
              ≤ (1 / 2 : ℝ) ^ (n + 1) * 1 :=
                mul_le_mul_of_nonneg_left (abs_sub_unitI_le_one _ _) (by positivity)
            _ = (1 / 2 : ℝ) ^ (n + 1) := mul_one _) summable_half_pow_succ
    _ = 1 := htsum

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

/-- Fixed combinatorial data extracted from `Diamond`: a diamond sequence, a coding bijection for
tagged `ω₁ × ω₁`-arrays of points in `[0, 1]`, a cofinal point-scheduling function, and stage
enumerations of all partial projections. -/
private structure FedorchukData where
  /-- Reserve a terminal child at every split. -/
  freeze : Bool
  /-- The underlying diamond guessing sequence on `StageOrd`. -/
  d : DiamondSequence
  /-- Bijection coding tagged coordinates into `StageOrd`. -/
  code : Bool × StageOrd × StageOrd × UnitI ≃ StageOrd
  /-- Cofinal schedule of `(stage, index)` pairs. -/
  sched : StageOrd → StageOrd × StageOrd
  /-- Every `(β, γ)` is scheduled unboundedly often. -/
  sched_cofinal : ∀ β γ μ, ∃ α, μ < α ∧ sched α = (β, γ)
  /-- Surjection enumerating `Iio β → UnitI` by `StageOrd`. -/
  enumProj : ∀ β : StageOrd, StageOrd → (Iio β → UnitI)
  /-- Each `enumProj β` is surjective. -/
  enumProj_surj : ∀ β, Surjective (enumProj β)

/-- `Diamond` supplies `FedorchukData`. -/
private theorem exists_fedorchukData (h : Diamond) : Nonempty FedorchukData := by
  obtain ⟨d⟩ := h
  have hCH : 𝔠 = ℵ₁ := Diamond.continuum_hypothesis ⟨d⟩
  have hmkO : #StageOrd = ℵ₁ := cardinal_stageOrd
  have hmkU : #UnitI = ℵ₁ := by
    calc #UnitI = 𝔠 := Cardinal.mk_Icc_real zero_lt_one
      _ = ℵ₁ := hCH
  have h1ne : (ℵ₁ : Cardinal.{0}) ≠ 0 :=
    (Cardinal.aleph0_pos.trans Cardinal.aleph0_lt_aleph_one).ne'
  have hmkCode : #(Bool × StageOrd × StageOrd × UnitI) = ℵ₁ := by
    have hle : #(Bool × StageOrd × StageOrd × UnitI) ≤ ℵ₁ := by
      simp only [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.mk_bool, hmkO, hmkU]
      rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
        Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
      have h2le : (2 : Cardinal.{0}) ≤ ℵ₁ :=
        Cardinal.mk_bool ▸ (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_aleph_one.le)
      exact (mul_le_mul' h2le le_rfl).trans
        (Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le).le
    have hge : ℵ₁ ≤ #(Bool × StageOrd × StageOrd × UnitI) := by
      rw [← hmkO]
      exact Cardinal.mk_le_of_injective
        (f := fun α : StageOrd ↦ (false, α, ⊥, (0 : UnitI)))
        fun _ _ h ↦ congrArg (fun t ↦ t.2.1) h
    exact le_antisymm hle hge
  obtain ⟨code⟩ := Cardinal.eq.1 (hmkCode.trans hmkO.symm)
  have hmkSched : #((StageOrd × StageOrd) × StageOrd) = ℵ₁ := by
    simp only [Cardinal.mk_prod, Cardinal.lift_id, hmkO]
    rw [Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le,
      Cardinal.mul_eq_self Cardinal.aleph0_lt_aleph_one.le]
  obtain ⟨eSched⟩ := Cardinal.eq.1 (hmkO.trans hmkSched.symm)
  have hsched_cof : ∀ β γ μ, ∃ α, μ < α ∧ (eSched α).1 = (β, γ) := by
    intro β γ μ
    by_contra hnot
    push Not at hnot
    let S : Set StageOrd := {α | (eSched α).1 = (β, γ)}
    have hSsub : S ⊆ Iic μ := fun α hα ↦ not_lt.1 fun hlt ↦ hnot α hlt hα
    have hScnt : S.Countable := (countable_Iic_stageOrd μ).mono hSsub
    have hinj : Injective (fun δ : StageOrd ↦ (⟨eSched.symm ((β, γ), δ), by
        simp [S]⟩ : S)) := fun δ₁ δ₂ h ↦
      congrArg Prod.snd (eSched.symm.injective (congrArg Subtype.val h))
    have hle : ℵ₁ ≤ ℵ₀ := by
      rw [← hmkO]
      exact (Cardinal.mk_le_of_injective hinj).trans
        (Cardinal.mk_le_aleph0_iff.2 hScnt.to_subtype)
    exact Cardinal.aleph0_lt_aleph_one.not_ge hle
  have henum : ∀ β : StageOrd, ∃ f : StageOrd → (Iio β → UnitI), Surjective f := by
    intro β
    have hle : #(Iio β → UnitI) ≤ ℵ₁ := by
      have hIio : #(Iio β) ≤ ℵ₀ :=
        Cardinal.mk_le_aleph0_iff.2 (countable_Iio_stageOrd β).to_subtype
      calc #(Iio β → UnitI) = #UnitI ^ #(Iio β) := by
            rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id]
        _ = ℵ₁ ^ #(Iio β) := by rw [hmkU]
        _ ≤ ℵ₁ ^ ℵ₀ := Cardinal.power_le_power_left h1ne hIio
        _ = (2 ^ ℵ₀) ^ ℵ₀ := by rw [← hCH, Cardinal.two_power_aleph0]
        _ = 2 ^ (ℵ₀ * ℵ₀) := (Cardinal.power_mul (a := 2) (b := ℵ₀) (c := ℵ₀)).symm
        _ = 2 ^ ℵ₀ := by rw [Cardinal.mul_eq_self le_rfl]
        _ = ℵ₁ := by rw [Cardinal.two_power_aleph0, hCH]
    have hne : Nonempty (Iio β → UnitI) := ⟨fun _ ↦ 0⟩
    have hle' : #(Iio β → UnitI) ≤ #StageOrd := hmkO ▸ hle
    obtain ⟨g⟩ := (Cardinal.le_def _ _).1 hle'
    exact ⟨Function.invFun g, Function.invFun_surjective g.injective⟩
  choose enumProj henumProj using henum
  exact ⟨⟨false, d, code, fun α ↦ (eSched α).1, hsched_cof, enumProj, henumProj⟩⟩

/-- The `b`-tagged countable set decoded from `D.d.guess β`, saturated below `β`. -/
private def decodeSet (D : FedorchukData) (b : Bool) (β : StageOrd) : Set Ambient :=
  {y : Ambient | ∃ η < β, ∀ ξ : Iio β,
    D.code (b, η, ξ.val, y ξ.val) ∈ D.d.guess β ∧
    ∀ v : UnitI, D.code (b, η, ξ.val, v) ∈ D.d.guess β → v = y ξ.val}

/-- Simultaneous diamond guessing for two `ω₁`-sequences of points in `Ambient` inside any club. -/
private theorem exists_stage_decode_pair (D : FedorchukData)
    (x₀ x₁ : StageOrd → Ambient) {K : Set StageOrd} (hK : IsClub K) :
    ∃ lam ∈ K, IsSuccLimit lam ∧
      decodeSet D false lam = {y : Ambient | ∃ η < lam, Agree lam y (x₀ η)} ∧
      decodeSet D true lam = {y : Ambient | ∃ η < lam, Agree lam y (x₁ η)} := by
  let E : Set StageOrd :=
    {D.code (false, η, ξ, x₀ η ξ) | (η : StageOrd) (ξ : StageOrd)} ∪
    {D.code (true, η, ξ, x₁ η ξ) | (η : StageOrd) (ξ : StageOrd)}
  have hbd : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ η < β, ∀ ξ < β,
        D.code (false, η, ξ, x₀ η ξ) < γ ∧ D.code (true, η, ξ, x₁ η ξ) < γ := by
    intro β
    let S : Set StageOrd :=
      (⋃ η : Iio β, ⋃ ξ : Iio β, {D.code (false, η.val, ξ.val, x₀ η.val ξ.val)}) ∪
      (⋃ η : Iio β, ⋃ ξ : Iio β, {D.code (true, η.val, ξ.val, x₁ η.val ξ.val)})
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    have hSc : S.Countable :=
      (Set.countable_iUnion fun _ ↦ Set.countable_iUnion fun _ ↦ countable_singleton _).union
        (Set.countable_iUnion fun _ ↦ Set.countable_iUnion fun _ ↦ countable_singleton _)
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable hSc
    refine ⟨γ, fun η hη ξ hξ ↦ ⟨?_, ?_⟩⟩
    · exact hγ (Or.inl (mem_iUnion.2 ⟨⟨η, hη⟩, mem_iUnion.2 ⟨⟨ξ, hξ⟩, rfl⟩⟩))
    · exact hγ (Or.inr (mem_iUnion.2 ⟨⟨η, hη⟩, mem_iUnion.2 ⟨⟨ξ, hξ⟩, rfl⟩⟩))
  choose f hf using hbd
  let C₁ : Set StageOrd := {lam | ∀ β < lam, f β < lam}
  have hC₁ : IsClub C₁ := IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (f β)
  let C : Set StageOrd := (K ∩ {lam | IsSuccLimit lam}) ∩ C₁
  have hC : IsClub C :=
    (hK.inter cof_stageOrd_ne_aleph0 isClub_limitStages).inter cof_stageOrd_ne_aleph0 hC₁
  obtain ⟨lam, hlamg, ⟨hlamK, hlamlim⟩, hlamC₁⟩ := D.d.stationary E hC
  have hcode_lt : ∀ (b : Bool), ∀ η < lam, ∀ ξ < lam,
      D.code (b, η, ξ, (if b then x₁ else x₀) η ξ) < lam := by
    intro b η hη ξ hξ
    let β := Order.succ (max η ξ)
    have hβlam : β < lam := hlamlim.succ_lt (max_lt hη hξ)
    have hηβ : η < β := Order.lt_succ_of_le (le_max_left η ξ)
    have hξβ : ξ < β := Order.lt_succ_of_le (le_max_right η ξ)
    cases b with
    | false => exact (hf β η hηβ ξ hξβ).1.trans (hlamC₁ β hβlam)
    | true => exact (hf β η hηβ ξ hξβ).2.trans (hlamC₁ β hβlam)
  have hdec : ∀ b : Bool,
      decodeSet D b lam = {y : Ambient | ∃ η < lam, Agree lam y ((if b then x₁ else x₀) η)} := by
    intro b
    ext y
    simp only [decodeSet, mem_ofPred_eq]
    constructor
    · rintro ⟨η, hη, hy⟩
      refine ⟨η, hη, fun ξ hξ ↦ ?_⟩
      have hmem : D.code (b, η, ξ, y ξ) ∈ E := by
        have h1 := (hy ⟨ξ, hξ⟩).1
        rw [hlamg] at h1
        exact h1.1
      rcases hmem with ⟨η', ξ', heq⟩ | ⟨η', ξ', heq⟩
      · have hinj := D.code.injective heq
        cases b with
        | false =>
          have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
          have hξeq : ξ' = ξ := congrArg (fun t ↦ t.2.2.1) hinj
          have hveq : x₀ η' ξ' = y ξ := congrArg (fun t ↦ t.2.2.2) hinj
          simpa [hηeq, hξeq] using hveq.symm
        | true => exact (Bool.false_ne_true (congrArg Prod.fst hinj)).elim
      · have hinj := D.code.injective heq
        cases b with
        | false => exact (Bool.false_ne_true (congrArg Prod.fst hinj).symm).elim
        | true =>
          have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
          have hξeq : ξ' = ξ := congrArg (fun t ↦ t.2.2.1) hinj
          have hveq : x₁ η' ξ' = y ξ := congrArg (fun t ↦ t.2.2.2) hinj
          simpa [hηeq, hξeq] using hveq.symm
    · rintro ⟨η, hη, hagree⟩
      refine ⟨η, hη, fun ξ ↦ ⟨?_, ?_⟩⟩
      · rw [hlamg, hagree ξ.val ξ.property]
        refine ⟨?_, hcode_lt b η hη ξ.val ξ.property⟩
        cases b with
        | false => exact Or.inl ⟨η, ξ.val, rfl⟩
        | true => exact Or.inr ⟨η, ξ.val, rfl⟩
      · intro v hv
        rw [hlamg] at hv
        rw [hagree ξ.val ξ.property]
        rcases hv.1 with ⟨η', ξ', heq⟩ | ⟨η', ξ', heq⟩
        · have hinj := D.code.injective heq
          cases b with
          | false =>
            have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
            have hξeq : ξ' = ξ.val := congrArg (fun t ↦ t.2.2.1) hinj
            have hveq : x₀ η' ξ' = v := congrArg (fun t ↦ t.2.2.2) hinj
            simpa [hηeq, hξeq] using hveq.symm
          | true => exact (Bool.false_ne_true (congrArg Prod.fst hinj)).elim
        · have hinj := D.code.injective heq
          cases b with
          | false => exact (Bool.false_ne_true (congrArg Prod.fst hinj).symm).elim
          | true =>
            have hηeq : η' = η := congrArg (fun t ↦ t.2.1) hinj
            have hξeq : ξ' = ξ.val := congrArg (fun t ↦ t.2.2.1) hinj
            have hveq : x₁ η' ξ' = v := congrArg (fun t ↦ t.2.2.2) hinj
            simpa [hηeq, hξeq] using hveq.symm
  exact ⟨lam, hlamK, hlamlim, hdec false, hdec true⟩

/-- Simultaneous diamond guessing for two nonempty countable subsets of `Ambient` above a bound. -/
private theorem exists_stage_decode_countable_pair (D : FedorchukData)
    {C₀ C₁ : Set Ambient} (hC₀c : C₀.Countable) (hC₀ne : C₀.Nonempty)
    (hC₁c : C₁.Countable) (hC₁ne : C₁.Nonempty) (μ : StageOrd) :
    ∃ lam > μ,
      decodeSet D false lam = {y : Ambient | ∃ c ∈ C₀, Agree lam y c} ∧
      decodeSet D true lam = {y : Ambient | ∃ c ∈ C₁, Agree lam y c} := by
  classical
  have : Countable C₀ := hC₀c.to_subtype
  have : Nonempty C₀ := hC₀ne.to_subtype
  have : Countable C₁ := hC₁c.to_subtype
  have : Nonempty C₁ := hC₁ne.to_subtype
  obtain ⟨e₀, he₀⟩ := exists_surjective_nat C₀
  obtain ⟨e₁, he₁⟩ := exists_surjective_nat C₁
  have : Infinite StageOrd := Cardinal.aleph0_le_mk_iff.1 (by
    rw [cardinal_stageOrd]; exact Cardinal.aleph0_le_aleph 1)
  let emb : ℕ ↪ StageOrd := Infinite.natEmbedding StageOrd
  obtain ⟨μ₀, hμ₀⟩ := exists_bound_of_countable (countable_range emb)
  let x₀ : StageOrd → Ambient := fun η ↦
    if h : ∃ n : ℕ, emb n = η then (e₀ (Classical.choose h)).val else hC₀ne.some
  let x₁ : StageOrd → Ambient := fun η ↦
    if h : ∃ n : ℕ, emb n = η then (e₁ (Classical.choose h)).val else hC₁ne.some
  have hx₀_mem : ∀ η, x₀ η ∈ C₀ := fun η ↦ by
    dsimp only [x₀]
    split_ifs
    · exact (e₀ _).property
    · exact hC₀ne.some_mem
  have hx₁_mem : ∀ η, x₁ η ∈ C₁ := fun η ↦ by
    dsimp only [x₁]
    split_ifs
    · exact (e₁ _).property
    · exact hC₁ne.some_mem
  obtain ⟨lam, hlamgt, _, hdec0, hdec1⟩ :=
    exists_stage_decode_pair D x₀ x₁ (isClub_Ioi (max μ μ₀))
  change max μ μ₀ < lam at hlamgt
  refine ⟨lam, lt_of_le_of_lt (le_max_left _ _) hlamgt, ?_, ?_⟩
  · rw [hdec0]
    ext y
    constructor
    · rintro ⟨η, _, hy⟩; exact ⟨x₀ η, hx₀_mem η, hy⟩
    · rintro ⟨c, hc, hy⟩
      obtain ⟨n, hn⟩ := he₀ ⟨c, hc⟩
      have hlt : emb n < lam :=
        (hμ₀ (mem_range_self n)).trans (lt_of_le_of_lt (le_max_right _ _) hlamgt)
      refine ⟨emb n, hlt, ?_⟩
      have hx : x₀ (emb n) = c := by
        dsimp only [x₀]
        have hex : ∃ m : ℕ, emb m = emb n := ⟨n, rfl⟩
        rw [dite_eq_left_of_eq_true (eq_true hex)]
        have hch : Classical.choose hex = n := emb.injective (Classical.choose_spec hex)
        rw [hch, hn]
      rwa [hx]
  · rw [hdec1]
    ext y
    constructor
    · rintro ⟨η, _, hy⟩; exact ⟨x₁ η, hx₁_mem η, hy⟩
    · rintro ⟨c, hc, hy⟩
      obtain ⟨n, hn⟩ := he₁ ⟨c, hc⟩
      have hlt : emb n < lam :=
        (hμ₀ (mem_range_self n)).trans (lt_of_le_of_lt (le_max_right _ _) hlamgt)
      refine ⟨emb n, hlt, ?_⟩
      have hx : x₁ (emb n) = c := by
        dsimp only [x₁]
        have hex : ∃ m : ℕ, emb m = emb n := ⟨n, rfl⟩
        rw [dite_eq_left_of_eq_true (eq_true hex)]
        have hch : Classical.choose hex = n := emb.injective (Classical.choose_spec hex)
        rw [hch, hn]
      rwa [hx]

/-! ### Stage partial systems and one-step `[0, 1]`-splitting -/

/-- The stage-`β` closed subset defined by partial stage data `F` below `α` (for `β ≤ α`). -/
private def partialX {α : StageOrd} (F : ∀ β, β < α → Ambient × (Ambient → UnitI))
    (β : StageOrd) (hβα : β ≤ α) : Set Ambient :=
  {x : Ambient | ∀ (γ : StageOrd) (hγ : γ < β),
    Agree γ x (F γ (lt_of_lt_of_le hγ hβα)).1 ∨
      x γ = (F γ (lt_of_lt_of_le hγ hβα)).2 x}

/-- Invariant satisfied by the partial transfinite construction strictly below stage `α`. -/
private structure ValidBefore {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) : Prop where
  /-- Each split point lies in its stage space. -/
  p_mem : ∀ (β : StageOrd) (hβ : β < α), (F β hβ).1 ∈ partialX F β hβ.le
  /-- Each splitting map depends only on coordinates strictly below its stage. -/
  g_sat : ∀ (β : StageOrd) (hβ : β < α) (x y : Ambient),
    Agree β x y → (F β hβ).2 x = (F β hβ).2 y
  /-- Each splitting map is continuous away from the `p_β`-fibre. -/
  g_cont : ∀ (β : StageOrd) (hβ : β < α) (x : Ambient), ¬ Agree β x (F β hβ).1 →
    ContinuousAt (F β hβ).2 x

private theorem satBelow_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : SatBelow β (partialX F β hβα) := by
  intro x y hxy
  simp only [partialX, mem_ofPred_eq]
  refine forall₂_congr fun γ hγ ↦ ?_
  have hxyγ : Agree γ x y := agree_mono hγ.le hxy
  have h1 : Agree γ x (F γ (lt_of_lt_of_le hγ hβα)).1 ↔
      Agree γ y (F γ (lt_of_lt_of_le hγ hβα)).1 :=
    ⟨fun h ↦ agree_trans (agree_symm hxyγ) h, fun h ↦ agree_trans hxyγ h⟩
  have h2 : x γ = (F γ (lt_of_lt_of_le hγ hβα)).2 x ↔
      y γ = (F γ (lt_of_lt_of_le hγ hβα)).2 y := by
    rw [hxy γ hγ, hV.g_sat γ (lt_of_lt_of_le hγ hβα) x y hxyγ]
  exact or_congr h1 h2

private theorem isClosed_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : IsClosed (partialX F β hβα) := by
  have hEq : partialX F β hβα =
      ⋂ γ : Iio β, {x : Ambient |
        Agree γ.val x (F γ.val (lt_of_lt_of_le γ.property hβα)).1 ∨
        x γ.val = (F γ.val (lt_of_lt_of_le γ.property hβα)).2 x} := by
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
    U ∩ {y : Ambient | ¬ Agree γ.val y (F γ.val (lt_of_lt_of_le γ.property hβα)).1} ∩
      (fun y : Ambient ↦ y γ.val) ⁻¹' V₁
  refine ⟨W', ?_, ?_, ?_⟩
  · intro y ⟨⟨hyU, hyNot⟩, hyV₁⟩
    simp only [mem_compl_iff, mem_ofPred_eq, not_or]
    refine ⟨hyNot, fun hEqy ↦ disjoint_left.1 hdisj hyV₁ ?_⟩
    change y γ.val ∈ V₂
    rw [hEqy]
    exact hUsub hyU
  · exact (hUo.inter (isClosed_agree γ.val _).isOpen_compl).inter
      (hV₁o.preimage (continuous_apply γ.val))
  · exact ⟨⟨hxU, hnotAg⟩, hxV₁⟩

private theorem partialX_anti {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)}
    {δ β : StageOrd} (hδβ : δ ≤ β) (hβα : β ≤ α) :
    partialX F β hβα ⊆ partialX F δ (hδβ.trans hβα) :=
  fun _ hx γ hγ ↦ hx γ (lt_of_lt_of_le hγ hδβ)

/-- Every point of `partialX F δ` lifts to a point of `partialX F β` agreeing below `δ`. -/
private theorem partialX_surj {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)} (hV : ValidBefore F)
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
      let x : Ambient := Function.update z γ ((F γ hγα).2 z)
      have hxz : Agree γ x z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hxXγ : x ∈ partialX F γ hγα.le := (satBelow_partialX hV hγα.le hxz).2 hz
      refine ⟨x, fun θ hθ ↦ ?_, agree_trans (agree_mono hδγ hxz) hzy⟩
      rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with hEq | hθγ
      · subst hEq
        right
        dsimp only [x]
        rw [Function.update_self, hV.g_sat θ hγα x z hxz]
      · exact hxXγ θ hθγ

private theorem nonempty_partialX {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) : (partialX F β hβα).Nonempty := by
  have h0 : (fun _ ↦ (0 : UnitI) : Ambient) ∈ partialX F ⊥ (bot_le.trans hβα) :=
    fun γ hγ ↦ (not_lt_bot hγ).elim
  obtain ⟨x, hx, _⟩ := partialX_surj hV bot_le hβα h0
  exact ⟨x, hx⟩

/-- For every `δ < β ≤ α`, the `p_δ`-fibre inside `partialX F β` has no isolated points in the
`β`-projection. -/
private theorem no_isolated_in_split_fiber {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)} (hV : ValidBefore F)
    {δ β : StageOrd} (hδβ : δ < β) (hβα : β ≤ α) {z : Ambient}
    (hz : z ∈ partialX F β hβα) (hzδ : Agree δ z (F δ (lt_of_lt_of_le hδβ hβα)).1)
    {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow β U) (hzU : z ∈ U) :
    ∃ z' ∈ U ∩ partialX F β hβα,
      Agree δ z' (F δ (lt_of_lt_of_le hδβ hβα)).1 ∧ ¬ Agree β z' z := by
  classical
  revert hδβ hβα z hz hzδ U hUo hUsat hzU
  refine wellFounded_lt.induction
    (C := fun β ↦ (hδβ : δ < β) → (hβα : β ≤ α) → ∀ {z : Ambient},
      z ∈ partialX F β hβα → Agree δ z (F δ (lt_of_lt_of_le hδβ hβα)).1 →
      ∀ {U : Set Ambient}, IsOpen U → SatBelow β U → z ∈ U →
      ∃ z' ∈ U ∩ partialX F β hβα,
        Agree δ z' (F δ (lt_of_lt_of_le hδβ hβα)).1 ∧ ¬ Agree β z' z) β
    fun β ih hδβ hβα z hz hzδ U hUo hUsat hzU ↦ ?_
  by_cases hlim : IsSuccLimit β
  · obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hzU
    let μ : StageOrd := max (Order.succ δ) (Order.succ (I.sup Subtype.val))
    have hμβ : μ < β :=
      max_lt (hlim.succ_lt hδβ) (hlim.succ_lt (finset_sup_lt (bot_le.trans_lt hδβ)
        fun ξ _ ↦ ξ.property))
    have hδμ : δ < μ := (Order.lt_succ δ).trans_le (le_max_left _ _)
    let B : Set Ambient := {y : Ambient | ∀ ξ ∈ I, y ξ.val ∈ u ξ}
    have hBsat : SatBelow μ B := by
      intro y₁ y₂ hy
      simp only [B, mem_ofPred_eq]
      refine forall₂_congr fun ξ hξ ↦ ?_
      have hξμ : ξ.val < μ :=
        (Order.lt_succ_of_le (Finset.le_sup (f := Subtype.val) hξ)).trans_le (le_max_right _ _)
      rw [hy ξ.val hξμ]
    have hBo : IsOpen B := isOpen_box I u fun ξ hξ ↦ (hu ξ hξ).1
    obtain ⟨w, ⟨hwB, hwX⟩, hwδ, hwne⟩ :=
      ih μ hμβ hδμ (hμβ.le.trans hβα) (partialX_anti hμβ.le hβα hz) hzδ hBo hBsat
        (fun ξ hξ ↦ (hu ξ hξ).2)
    obtain ⟨z', hz'X, hz'w⟩ := partialX_surj hV hμβ.le hβα hwX
    refine ⟨z', ⟨hIu ((hBsat hz'w).2 hwB), hz'X⟩,
      agree_trans (agree_mono hδμ.le hz'w) hwδ,
      fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono hμβ.le h))⟩
  · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hδβ)
      ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
    have hex : ∃ γ, CovBy γ β := by
      by_contra hall
      push Not at hall
      exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
    obtain ⟨γ, hγβ⟩ := hex
    have hγα : γ < α := lt_of_lt_of_le hγβ.lt hβα
    have hδγ : δ ≤ γ := hγβ.le_of_lt hδβ
    obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hzU
    let V_eq : Set UnitI := if h : ⟨γ, hγβ.lt⟩ ∈ I then u ⟨γ, hγβ.lt⟩ else Set.univ
    have hV_eq_o : IsOpen V_eq := by
      dsimp only [V_eq]; split_ifs with h
      · exact (hu _ h).1
      · exact isOpen_univ
    have hzV_eq : z γ ∈ V_eq := by
      dsimp only [V_eq]; split_ifs with h
      · exact (hu _ h).2
      · trivial
    by_cases hzp : Agree γ z (F γ hγα).1
    · obtain ⟨c', hc'V, hc'ne⟩ := exists_ne_in_open_unitI hV_eq_o hzV_eq
      let z' : Ambient := Function.update z γ c'
      have hz'zγ : Agree γ z' z := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hz'Xγ : z' ∈ partialX F γ hγα.le :=
        (satBelow_partialX hV hγα.le hz'zγ).2 (partialX_anti hγβ.lt.le hβα hz)
      have hz'X : z' ∈ partialX F β hβα := by
        intro θ hθ
        rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with rfl | hθγ
        · exact Or.inl (agree_trans hz'zγ hzp)
        · exact hz'Xγ θ hθγ
      have hz'U : z' ∈ U := by
        apply hIu
        intro ξ hξ
        rcases eq_or_lt_of_le (hγβ.le_of_lt ξ.property) with hξeq | hξlt
        · have hsub : ξ = ⟨γ, hγβ.lt⟩ := Subtype.ext hξeq
          subst hsub
          dsimp only [z']
          rw [Function.update_self]
          simpa only [V_eq, hξ, ↓reduceDIte] using hc'V
        · rw [hz'zγ ξ.val hξlt]
          exact (hu ξ hξ).2
      refine ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδγ hz'zγ) hzδ, fun h ↦ ?_⟩
      have h1 : z' γ = z γ := h γ hγβ.lt
      dsimp only [z'] at h1
      rw [Function.update_self] at h1
      exact hc'ne h1
    · have hδltγ : δ < γ := lt_of_le_of_ne hδγ fun h ↦ by
        subst h; exact hzp hzδ
      let I_lt : Finset (Iio γ) :=
        I.attach.biUnion fun ξ ↦ if h : ξ.val.val < γ then {⟨ξ.val.val, h⟩} else ∅
      let u_lt : Iio γ → Set UnitI := fun ξ ↦ u ⟨ξ.val, ξ.property.trans hγβ.lt⟩
      let B_lt : Set Ambient := {y : Ambient | ∀ ξ ∈ I_lt, y ξ.val ∈ u_lt ξ}
      have hB_lt_o : IsOpen B_lt := isOpen_box I_lt u_lt fun ξ hξ ↦ by
        rcases Finset.mem_biUnion.1 hξ with ⟨ξ₀, _, hmem⟩
        split_ifs at hmem with hlt
        · have hEq : ξ = ⟨ξ₀.val.val, hlt⟩ := Finset.mem_singleton.1 hmem
          subst hEq
          exact (hu ξ₀.val ξ₀.property).1
        · exact (Finset.notMem_empty _ hmem).elim
      have hB_lt_sat : SatBelow γ B_lt := satBelow_box I_lt u_lt
      have hzB_lt : z ∈ B_lt := fun ξ hξ ↦ by
        rcases Finset.mem_biUnion.1 hξ with ⟨ξ₀, _, hmem⟩
        split_ifs at hmem with hlt
        · have hEq : ξ = ⟨ξ₀.val.val, hlt⟩ := Finset.mem_singleton.1 hmem
          subst hEq
          exact (hu ξ₀.val ξ₀.property).2
        · exact (Finset.notMem_empty _ hmem).elim
      have hzγ_eq : z γ = (F γ hγα).2 z := (hz γ hγβ.lt).resolve_left hzp
      let W : Set Ambient :=
        B_lt ∩ {y : Ambient | ¬ Agree γ y (F γ hγα).1} ∩ ((F γ hγα).2 ⁻¹' V_eq)
      have hWo : IsOpen W := by
        rw [isOpen_iff_forall_mem_open]
        intro y ⟨⟨hyB, hynot⟩, hyV⟩
        obtain ⟨U_y, hU_ysub, hU_yo, hyU_y⟩ :=
          mem_nhds_iff.1 ((hV.g_cont γ hγα y hynot).preimage_mem_nhds (hV_eq_o.mem_nhds hyV))
        refine ⟨B_lt ∩ {q | ¬ Agree γ q (F γ hγα).1} ∩ U_y,
          fun q ⟨⟨hqB, hqnot⟩, hqU⟩ ↦ ⟨⟨hqB, hqnot⟩, hU_ysub hqU⟩,
          (hB_lt_o.inter (isClosed_agree γ _).isOpen_compl).inter hU_yo,
          ⟨⟨hyB, hynot⟩, hyU_y⟩⟩
      have hWsat : SatBelow γ W :=
        satBelow_inter (satBelow_inter hB_lt_sat (satBelow_not_agree γ _))
          fun y₁ y₂ hy ↦ by simp only [mem_preimage, hV.g_sat γ hγα y₁ y₂ hy]
      have hzW : z ∈ W :=
        ⟨⟨hzB_lt, hzp⟩, by change (F γ hγα).2 z ∈ V_eq; rw [← hzγ_eq]; exact hzV_eq⟩
      obtain ⟨w, ⟨hwW, hwX⟩, hwδ, hwne⟩ :=
        ih γ hγβ.lt hδltγ hγα.le (partialX_anti hγβ.lt.le hβα hz) hzδ hWo hWsat hzW
      let z' : Ambient := Function.update w γ ((F γ hγα).2 w)
      have hz'w : Agree γ z' w := fun ξ hξ ↦ Function.update_of_ne (ne_of_lt hξ) _ _
      have hz'Xγ : z' ∈ partialX F γ hγα.le := (satBelow_partialX hV hγα.le hz'w).2 hwX
      have hz'X : z' ∈ partialX F β hβα := by
        intro θ hθ
        rcases eq_or_lt_of_le (hγβ.le_of_lt hθ) with hEq | hθγ
        · subst hEq
          right
          dsimp only [z']
          rw [Function.update_self, hV.g_sat θ hγα z' w hz'w]
        · exact hz'Xγ θ hθγ
      have hz'U : z' ∈ U := by
        apply hIu
        intro ξ hξ
        rcases eq_or_lt_of_le (hγβ.le_of_lt ξ.property) with hξeq | hξlt
        · have hsub : ξ = ⟨γ, hγβ.lt⟩ := Subtype.ext hξeq
          subst hsub
          dsimp only [z']
          rw [Function.update_self]
          simpa only [V_eq, hξ, ↓reduceDIte, mem_preimage] using hwW.2
        · rw [hz'w ξ.val hξlt]
          exact hwW.1.1 ⟨ξ.val, hξlt⟩ (Finset.mem_biUnion.2
            ⟨⟨ξ, hξ⟩, Finset.mem_attach _ _, by simp [hξlt]⟩)
      refine ⟨z', ⟨hz'U, hz'X⟩, agree_trans (agree_mono hδltγ.le hz'w) hwδ,
        fun h ↦ hwne (agree_trans (agree_symm hz'w) (agree_mono hγβ.lt.le h))⟩

/-! ### Constructing the single-stage step `(p_α, g_α)` via continuous annulus radii -/

/-- A point `p` is an accumulation point of a set `S` in the `β`-projection. -/
private def IsAccBelow (β : StageOrd) (S : Set Ambient) (p : Ambient) : Prop :=
  ∀ U : Set Ambient, IsOpen U → SatBelow β U → p ∈ U →
    ∃ x ∈ U ∩ S, ¬ Agree β x p

/-- The `β`-fibre of `p` inside `partialX F α` is a singleton up to `Agree α`. -/
private def IsSingletonFiber {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (β : StageOrd) (p : Ambient) : Prop :=
  ∀ z ∈ partialX F α le_rfl, Agree β z p → Agree α z p

/-- The terminal child lies strictly between the two endpoints. -/
private def terminal : UnitI := ⟨1/2, by constructor <;> norm_num⟩

private theorem left_ne_terminal : (0 : UnitI) ≠ terminal := by
  intro h
  have he : (0 : ℝ) = 1/2 := congrArg Subtype.val h
  norm_num at he

private def Active (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (β : StageOrd) (h : β ≤ α)
    (x : Ambient) : Prop :=
  D.freeze = true → ∀ γ (hg : γ < β), Agree γ x (F γ (hg.trans_le h)).1 → x γ ≠ terminal

private theorem active_extend (D : FedorchukData) {α : StageOrd}
    {F : ∀ β, β < α → Ambient × (Ambient → UnitI)} (hV : ValidBefore F)
    {β : StageOrd} (hβα : β ≤ α) {y : Ambient} (hy : y ∈ partialX F β hβα)
    (ha : Active D F β hβα y) :
    ∃ x ∈ partialX F α le_rfl, Active D F α le_rfl x ∧ Agree β x y := by
  classical
  let step (γ : StageOrd) (f : ∀ δ : StageOrd, δ < γ → UnitI) : UnitI :=
    let w : Ambient := fun δ ↦ if h : δ < γ then f δ h else terminal
    if γ < β then y γ else if h : γ < α then
      if Agree γ w (F γ h).1 then 0 else (F γ h).2 w
    else terminal
  let x : Ambient := wellFounded_lt.fix step
  have he (γ : StageOrd) : x γ = step γ (fun δ _ ↦ x δ) := wellFounded_lt.fix_eq step γ
  have hag : Agree β x y := fun γ hg ↦ by rw [he]; simp [step, hg]
  have hs (γ : StageOrd) (hg : γ < α) (hb : ¬ γ < β) :
      x γ = if Agree γ x (F γ hg).1 then 0 else (F γ hg).2 x := by
    let w : Ambient := fun δ ↦ if δ < γ then x δ else terminal
    have hw : Agree γ w x := fun δ hd ↦ ite_eq_left hd
    have hi : Agree γ w (F γ hg).1 ↔ Agree γ x (F γ hg).1 :=
      ⟨agree_trans (agree_symm hw), agree_trans hw⟩
    rw [he]
    simp only [step, ite_eq_right hb, dite_eq_left hg]
    change (if Agree γ w _ then _ else _) = _
    exact if_congr hi rfl (hV.g_sat γ hg w x hw)
  refine ⟨x, ?_, ?_, hag⟩
  · intro γ hg
    by_cases hb : γ < β
    · exact ((satBelow_partialX hV hβα hag).2 hy) γ hb
    by_cases h : Agree γ x (F γ hg).1
    · exact Or.inl h
    exact Or.inr ((hs γ hg hb).trans (ite_eq_right h))
  · intro hd γ hg h
    by_cases hb : γ < β
    · rw [hag γ hb]
      exact ha hd γ hb (agree_trans (agree_symm (agree_mono hb.le hag)) h)
    rw [hs γ hg hb, ite_eq_left h]
    exact left_ne_terminal

private theorem exists_active_split (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F) :
    ∃ x ∈ partialX F α le_rfl, Active D F α le_rfl x ∧
      ∀ {β γ} (hb : β ≤ α), D.sched α = (β, γ) →
        ∀ y ∈ partialX F β hb, Active D F β hb y →
          proj β y = D.enumProj β γ → Agree β x y := by
  by_cases h : ∃ β γ, ∃ hb : β ≤ α, D.sched α = (β, γ) ∧
      ∃ y ∈ partialX F β hb, Active D F β hb y ∧ proj β y = D.enumProj β γ
  · obtain ⟨β, γ, hb, he, y, hy, ha, hp⟩ := h
    obtain ⟨x, hx, hax, hag⟩ := active_extend D hV hb hy ha
    refine ⟨x, hx, hax, ?_⟩
    intro β' γ' _ he' z _ _ hz
    obtain ⟨rfl, rfl⟩ := Prod.mk.inj (he.symm.trans he')
    exact agree_trans hag (agree_iff_proj_eq.mpr (hp.trans hz.symm))
  · obtain ⟨y, hy⟩ := nonempty_partialX hV (bot_le : (⊥ : StageOrd) ≤ α)
    obtain ⟨x, hx, ha, _⟩ := active_extend D hV bot_le hy
      (fun _ _ hg ↦ (not_lt_bot hg).elim)
    exact ⟨x, hx, ha, fun hb he y hy ha hp ↦ (h ⟨_, _, hb, he, y, hy, ha, hp⟩).elim⟩

private def chooseSplitPoint (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F) : Ambient :=
  (exists_active_split D F hV).choose

private theorem chooseSplitPoint_mem (D : FedorchukData) {α : StageOrd}
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F) :
    chooseSplitPoint D F hV ∈ partialX F α le_rfl :=
  (exists_active_split D F hV).choose_spec.1

/-- Task type at stage `α > ⊥`: either a Type 1 task `(b, β)` with `β ≤ α` or a Type 2 task
`δ < α`. -/
private abbrev StageTask (α : StageOrd) : Type := (Bool × Iic α) ⊕ Iio α

private theorem countable_stageTask (α : StageOrd) : Countable (StageTask α × ℕ) := by
  let : Countable (Iic α) := (countable_Iic_stageOrd α).to_subtype
  let : Countable (Iio α) := (countable_Iio_stageOrd α).to_subtype
  infer_instance

/-- Surjection enumerating `StageTask α × ℕ` infinitely often (via `Nat.unpair`). -/
private def enumTasks (α : StageOrd) : ℕ → StageTask α × ℕ :=
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (false, ⟨⊥, mem_Iic.2 bot_le⟩), 0)⟩
  let e : ℕ → StageTask α × ℕ := Classical.choose (exists_surjective_nat (StageTask α × ℕ))
  fun r ↦ e (Nat.unpair r).1

private theorem enumTasks_infinite (α : StageOrd) (t : StageTask α × ℕ) (M : ℕ) :
    ∃ r ≥ M, enumTasks α r = t := by
  let : Countable (StageTask α × ℕ) := countable_stageTask α
  let : Nonempty (StageTask α × ℕ) := ⟨(Sum.inl (false, ⟨⊥, mem_Iic.2 bot_le⟩), 0)⟩
  have hsurj : Surjective (Classical.choose (exists_surjective_nat (StageTask α × ℕ))) :=
    Classical.choose_spec (exists_surjective_nat (StageTask α × ℕ))
  obtain ⟨a, ha⟩ := hsurj t
  refine ⟨Nat.pair a M, Nat.right_le_pair a M, ?_⟩
  dsimp only [enumTasks]
  rw [Nat.unpair_pair, ha]

/-- Existence of an inner radius `a ∈ (0, b)` serving a single stage task inside the closed annulus
`[a, b]` around `p`. -/
private theorem exists_stepRadius (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl)
    (task : StageTask α) {b : ℝ} (hb : 0 < b) :
    ∃ a : ℝ, 0 < a ∧ a < b ∧
      (match task with
        | Sum.inl (tag, β) =>
            (IsAccBelow β.val (decodeSet D tag β.val ∩ partialX F β.val β.property) p ∧
             IsSingletonFiber F β.val p) →
            ∃ x ∈ decodeSet D tag β.val ∩ partialX F β.val β.property,
              ¬ Agree β.val x p ∧
              ∀ z ∈ partialX F α le_rfl, Agree β.val z x →
                a ≤ distBelow α hα z p ∧ distBelow α hα z p ≤ b
        | Sum.inr δ =>
            Agree δ.val p (F δ.val δ.property).1 →
            ∃ z ∈ partialX F α le_rfl,
              Agree δ.val z (F δ.val δ.property).1 ∧
              a ≤ distBelow α hα z p ∧ distBelow α hα z p ≤ b) := by
  classical
  cases task with
  | inl bβ =>
    rcases bβ with ⟨tag, β⟩
    by_cases hact :
        IsAccBelow β.val (decodeSet D tag β.val ∩ partialX F β.val β.property) p ∧
        IsSingletonFiber F β.val p
    · rcases hact with ⟨hacc, hsing⟩
      let K : Set Ambient := partialX F α le_rfl ∩ {z : Ambient | b ≤ distBelow α hα z p}
      have hKc : IsCompact K :=
        ((isClosed_partialX hV le_rfl).inter
          (isClosed_le continuous_const (continuous_distBelow_left α hα p))).isCompact
      have hKimgClosed : IsClosed (proj β.val '' K) :=
        (hKc.image (continuous_proj β.val)).isClosed
      let W : Set Ambient := proj β.val ⁻¹' (proj β.val '' K)ᶜ
      have hWo : IsOpen W := hKimgClosed.isOpen_compl.preimage (continuous_proj β.val)
      have hWsat : SatBelow β.val W := fun y₁ y₂ hy ↦ by
        simp only [W, mem_preimage, agree_iff_proj_eq.1 hy]
      have hpW : p ∈ W := by
        rintro ⟨z, ⟨hzX, hzdist⟩, hzp⟩
        have hzag : Agree α z p := hsing z hzX (agree_iff_proj_eq.2 hzp)
        have hzero : distBelow α hα z p = 0 := (distBelow_eq_zero_iff α hα z p).2 hzag
        change b ≤ distBelow α hα z p at hzdist
        linarith
      obtain ⟨x, ⟨hxW, hxS⟩, hxne⟩ := hacc W hWo hWsat hpW
      let Kx : Set Ambient := partialX F α le_rfl ∩ {z : Ambient | Agree β.val z x}
      have hKxc : IsCompact Kx :=
        ((isClosed_partialX hV le_rfl).inter (isClosed_agree β.val x)).isCompact
      have hKxne : Kx.Nonempty := by
        obtain ⟨z, hzX, hzx⟩ := partialX_surj hV β.property le_rfl hxS.2
        exact ⟨z, hzX, hzx⟩
      obtain ⟨z₀, hz₀Kx, hz₀Min⟩ :=
        hKxc.exists_isMinOn hKxne (continuous_distBelow_left α hα p).continuousOn
      have hz₀pos : 0 < distBelow α hα z₀ p :=
        (distBelow_pos_iff α hα z₀ p).2 fun hag ↦
          hxne (agree_trans (agree_symm hz₀Kx.2) (agree_mono β.property hag))
      have hz₀lt : distBelow α hα z₀ p < b := by
        by_contra hge
        push Not at hge
        have hz₀K : z₀ ∈ K := ⟨hz₀Kx.1, hge⟩
        have hproj : proj β.val x = proj β.val z₀ := (agree_iff_proj_eq.1 hz₀Kx.2).symm
        exact hxW ⟨z₀, hz₀K, hproj.symm⟩
      refine ⟨distBelow α hα z₀ p, hz₀pos, hz₀lt, fun _ ↦ ⟨x, hxS, hxne, fun z hzX hzx ↦ ?_⟩⟩
      refine ⟨hz₀Min ⟨hzX, hzx⟩, ?_⟩
      by_contra hgt
      push Not at hgt
      have hzK : z ∈ K := ⟨hzX, hgt.le⟩
      have hproj : proj β.val x = proj β.val z := (agree_iff_proj_eq.1 hzx).symm
      exact hxW ⟨z, hzK, hproj.symm⟩
    · exact ⟨b / 2, half_pos hb, half_lt_self hb, fun h ↦ (hact h).elim⟩
  | inr δ =>
    by_cases hact : Agree δ.val p (F δ.val δ.property).1
    · let U : Set Ambient := {y : Ambient | distBelow α hα y p < b}
      have hUo : IsOpen U := isOpen_lt (continuous_distBelow_left α hα p) continuous_const
      have hUsat : SatBelow α U := fun y₁ y₂ hy ↦ by
        simp only [U, mem_ofPred_eq, distBelow_sat_left hα hy]
      have hpU : p ∈ U := by
        change distBelow α hα p p < b
        rw [(distBelow_eq_zero_iff α hα p p).2 (agree_refl α p)]
        exact hb
      obtain ⟨z, ⟨hzU, hzX⟩, hzδ, hzne⟩ :=
        no_isolated_in_split_fiber hV δ.property le_rfl hp hact hUo hUsat hpU
      have hzpos : 0 < distBelow α hα z p := (distBelow_pos_iff α hα z p).2 hzne
      exact ⟨distBelow α hα z p, hzpos, hzU, fun _ ↦ ⟨z, hzX, hzδ, le_rfl, hzU.le⟩⟩
    · exact ⟨b / 2, half_pos hb, half_lt_self hb, fun h ↦ (hact h).elim⟩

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
private def radiusRec (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) : ∀ r : ℕ, RadiusRecState r :=
  Nat.rec
    (let h0 := exists_stepRadius D hα F hV hp (enumTasks α 0).1 zero_lt_one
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
      let hstep := exists_stepRadius D hα F hV hp (enumTasks α (r + 1)).1 hb'pos
      let a' := Classical.choose hstep
      have ha' := Classical.choose_spec hstep
      ⟨b', a', hb'pos, ha'.1, ha'.2.1, hb'le⟩)

private theorem radiusRec_outer_succ_lt_inner (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) (r : ℕ) :
    (radiusRec D hα F hV hp (r + 1)).outer < (radiusRec D hα F hV hp r).inner := by
  dsimp only [radiusRec]
  exact (min_le_left _ _).trans_lt (half_lt_self (radiusRec D hα F hV hp r).inner_pos)

/-- The stage-`α` splitting map `g_α : Ambient → [0, 1]` (for `⊥ < α`), continuous away from the
`p`-fibre. -/
private def stageMapPos (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) (x : Ambient) : UnitI :=
  annulusMap
    (fun r ↦ (radiusRec D hα F hV hp r).inner)
    (fun r ↦ (radiusRec D hα F hV hp r).outer)
    (fun r ↦ denseUnitI (enumTasks α r).2)
    (distBelow α hα x p)

private theorem stageMapPos_sat (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {x y : Ambient} (hxy : Agree α x y) :
    stageMapPos D hα F hV hp x = stageMapPos D hα F hV hp y := by
  unfold stageMapPos
  rw [distBelow_sat_left hα hxy]

private theorem stageMapPos_cont (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) {x : Ambient} (hxp : ¬ Agree α x p) :
    ContinuousAt (stageMapPos D hα F hV hp) x := by
  have hpos : 0 < distBelow α hα x p := (distBelow_pos_iff α hα x p).2 hxp
  have hφ := continuousAt_annulusMap
    (v := fun r ↦ denseUnitI (enumTasks α r).2)
    (fun r ↦ (radiusRec D hα F hV hp r).inner_lt_outer)
    (fun r ↦ radiusRec_outer_succ_lt_inner D hα F hV hp r)
    (fun r ↦ (radiusRec D hα F hV hp r).outer_le)
    hpos
  exact ContinuousAt.comp
    (g := annulusMap
      (fun r ↦ (radiusRec D hα F hV hp r).inner)
      (fun r ↦ (radiusRec D hα F hV hp r).outer)
      (fun r ↦ denseUnitI (enumTasks α r).2))
    (f := fun y : Ambient ↦ distBelow α hα y p)
    hφ (continuous_distBelow_left α hα p).continuousAt

private theorem radiusRec_succ_spec (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl) (r' : ℕ) :
    match (enumTasks α (r' + 1)).1 with
    | Sum.inl (tag, β) =>
        (IsAccBelow β.val (decodeSet D tag β.val ∩ partialX F β.val β.property) p ∧
         IsSingletonFiber F β.val p) →
        ∃ x ∈ decodeSet D tag β.val ∩ partialX F β.val β.property,
          ¬ Agree β.val x p ∧
          ∀ z ∈ partialX F α le_rfl, Agree β.val z x →
            (radiusRec D hα F hV hp (r' + 1)).inner ≤ distBelow α hα z p ∧
            distBelow α hα z p ≤ (radiusRec D hα F hV hp (r' + 1)).outer
    | Sum.inr δ =>
        Agree δ.val p (F δ.val δ.property).1 →
        ∃ z ∈ partialX F α le_rfl,
          Agree δ.val z (F δ.val δ.property).1 ∧
          (radiusRec D hα F hV hp (r' + 1)).inner ≤ distBelow α hα z p ∧
          distBelow α hα z p ≤ (radiusRec D hα F hV hp (r' + 1)).outer := by
  dsimp only [radiusRec]
  exact (Classical.choose_spec (exists_stepRadius D hα F hV hp (enumTasks α (r' + 1)).1
    (lt_min (half_pos (radiusRec D hα F hV hp r').inner_pos)
      (half_pos (radiusRec D hα F hV hp r').outer_pos)))).2.2

private theorem stageMapPos_spec1 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl)
    {tag : Bool} {β : StageOrd} (hβα : β ≤ α)
    (hacc : IsAccBelow β (decodeSet D tag β ∩ partialX F β hβα) p)
    (hsing : IsSingletonFiber F β p)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : p ∈ U) :
    ∃ x ∈ decodeSet D tag β ∩ partialX F β hβα,
      ¬ Agree β x p ∧
      ∀ z ∈ partialX F α le_rfl, Agree β z x →
        z ∈ U ∧ ¬ Agree α z p ∧ stageMapPos D hα F hV hp z = denseUnitI k := by
  have hsub : {y : Ambient | Agree α y p} ⊆ U := fun y hy ↦ (hUsat hy).2 hpU
  obtain ⟨ε, hεpos, hεsub⟩ := exists_pos_distBelow_subset_of_isOpen hα hUo hsub
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hεpos (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (Sum.inl (tag, ⟨β, hβα⟩), k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have hspec' := radiusRec_succ_spec D hα F hV hp r'
  have h1 : (enumTasks α (r' + 1)).1 = Sum.inl (tag, ⟨β, hβα⟩) := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  rw [h1] at hspec'
  obtain ⟨x, hxS, hxne, hxfib⟩ := hspec' ⟨hacc, hsing⟩
  refine ⟨x, hxS, hxne, fun z hzX hzx ↦ ?_⟩
  obtain ⟨hlo, hhi⟩ := hxfib z hzX hzx
  have houter_lt : (radiusRec D hα F hV hp (r' + 1)).outer < ε := by
    calc (radiusRec D hα F hV hp (r' + 1)).outer
        ≤ (1 / 2 : ℝ) ^ (r' + 1) := (radiusRec D hα F hV hp (r' + 1)).outer_le
      _ ≤ (1 / 2 : ℝ) ^ M := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hM
  have hzU : z ∈ U := hεsub (hhi.trans_lt houter_lt)
  have hznep : ¬ Agree α z p :=
    (distBelow_pos_iff α hα z p).1 ((radiusRec D hα F hV hp (r' + 1)).inner_pos.trans_le hlo)
  have hzg : stageMapPos D hα F hV hp z = denseUnitI k := by
    unfold stageMapPos
    rw [annulusMap_eq_of_mem_Icc
      (fun j ↦ (radiusRec D hα F hV hp j).inner_lt_outer)
      (fun j ↦ radiusRec_outer_succ_lt_inner D hα F hV hp j) hlo hhi, h2]
  exact ⟨hzU, hznep, hzg⟩

private theorem stageMapPos_spec2 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) (hV : ValidBefore F)
    {p : Ambient} (hp : p ∈ partialX F α le_rfl)
    {δ : StageOrd} (hδα : δ < α) (hpδ : Agree δ p (F δ hδα).1)
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : p ∈ U) :
    ∃ z ∈ U ∩ partialX F α le_rfl,
      Agree δ z (F δ hδα).1 ∧ ¬ Agree α z p ∧
      stageMapPos D hα F hV hp z = denseUnitI k := by
  have hsub : {y : Ambient | Agree α y p} ⊆ U := fun y hy ↦ (hUsat hy).2 hpU
  obtain ⟨ε, hεpos, hεsub⟩ := exists_pos_distBelow_subset_of_isOpen hα hUo hsub
  obtain ⟨M, hM⟩ := exists_pow_lt_of_lt_one hεpos (by norm_num : (1 / 2 : ℝ) < 1)
  obtain ⟨r, hrM, hrtk⟩ := enumTasks_infinite α (Sum.inr ⟨δ, hδα⟩, k) (M + 1)
  obtain ⟨r', rfl⟩ : ∃ r', r = r' + 1 := ⟨r - 1, by omega⟩
  have hspec' := radiusRec_succ_spec D hα F hV hp r'
  have h1 : (enumTasks α (r' + 1)).1 = Sum.inr ⟨δ, hδα⟩ := congrArg Prod.fst hrtk
  have h2 : (enumTasks α (r' + 1)).2 = k := congrArg Prod.snd hrtk
  rw [h1] at hspec'
  obtain ⟨z, hzX, hzδ, hlo, hhi⟩ := hspec' hpδ
  have houter_lt : (radiusRec D hα F hV hp (r' + 1)).outer < ε := by
    calc (radiusRec D hα F hV hp (r' + 1)).outer
        ≤ (1 / 2 : ℝ) ^ (r' + 1) := (radiusRec D hα F hV hp (r' + 1)).outer_le
      _ ≤ (1 / 2 : ℝ) ^ M := pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)
      _ < ε := hM
  have hzU : z ∈ U := hεsub (hhi.trans_lt houter_lt)
  have hznep : ¬ Agree α z p :=
    (distBelow_pos_iff α hα z p).1 ((radiusRec D hα F hV hp (r' + 1)).inner_pos.trans_le hlo)
  have hzg : stageMapPos D hα F hV hp z = denseUnitI k := by
    unfold stageMapPos
    rw [annulusMap_eq_of_mem_Icc
      (fun j ↦ (radiusRec D hα F hV hp j).inner_lt_outer)
      (fun j ↦ radiusRec_outer_succ_lt_inner D hα F hV hp j) hlo hhi, h2]
  exact ⟨z, ⟨hzU, hzX⟩, hzδ, hznep, hzg⟩

/-- Single-stage step constructor producing `(p_α, g_α)` from valid prior stages. -/
private def buildStep (D : FedorchukData) (α : StageOrd)
    (F : ∀ β, β < α → Ambient × (Ambient → UnitI)) :
    Ambient × (Ambient → UnitI) := by
  classical
  exact if hV : ValidBefore F then
    let p := chooseSplitPoint D F hV
    if hα : ⊥ < α then
      (p, stageMapPos D hα F hV (chooseSplitPoint_mem D F hV))
    else
      (p, fun _ ↦ denseUnitI 0)
  else
    (fun _ ↦ (0 : UnitI), fun _ ↦ denseUnitI 0)

/-! ### Transfinite recursion and the connected Fedorchuk compactum -/

/-- The transfinite sequence of `(p_α, g_α)` pairs indexed by `StageOrd`. -/
private def stage (D : FedorchukData) : StageOrd → Ambient × (Ambient → UnitI) :=
  wellFounded_lt.fix fun α F ↦ buildStep D α F

/-- The split point at stage `α`. -/
private def splitPt (D : FedorchukData) (α : StageOrd) : Ambient :=
  (stage D α).1

/-- The splitting map at stage `α`. -/
private def splitMap (D : FedorchukData) (α : StageOrd) : Ambient → UnitI :=
  (stage D α).2

/-- The stage-`α` closed subset `X_α ⊆ Ambient`. -/
private def XStage (D : FedorchukData) (α : StageOrd) : Set Ambient :=
  {x : Ambient | ∀ β < α, Agree β x (splitPt D β) ∨ x β = splitMap D β x}

/-- The inverse-limit closed subset `X ⊆ Ambient`. -/
private def XSet (D : FedorchukData) : Set Ambient :=
  {x : Ambient | ∀ β : StageOrd, Agree β x (splitPt D β) ∨ x β = splitMap D β x}

private theorem stage_eq_buildStep (D : FedorchukData) (α : StageOrd) :
    stage D α = buildStep D α (fun β _ ↦ stage D β) := by
  unfold stage
  rw [wellFounded_lt.fix_eq]

/-- Every initial segment of `stage D` satisfies `ValidBefore`. -/
private theorem validBefore_stage (D : FedorchukData) (α : StageOrd) :
    ValidBefore (fun β (_ : β < α) ↦ stage D β) := by
  refine wellFounded_lt.induction
    (C := fun α ↦ ValidBefore (fun β (_ : β < α) ↦ stage D β)) α fun α ih ↦ ?_
  refine ⟨fun β hβ ↦ ?_, fun β hβ x y hxy ↦ ?_, fun β hβ x hxp ↦ ?_⟩
  · have hVβ := ih β hβ
    have hst := stage_eq_buildStep D β
    change (stage D β).1 ∈ XStage D β
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hVβ)]
    split_ifs
    · exact chooseSplitPoint_mem D _ hVβ
    · exact chooseSplitPoint_mem D _ hVβ
  · have hVβ := ih β hβ
    have hst := stage_eq_buildStep D β
    change (stage D β).2 x = (stage D β).2 y
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hVβ)]
    split_ifs with hβpos
    · exact stageMapPos_sat D hβpos _ hVβ (chooseSplitPoint_mem D _ hVβ) hxy
    · rfl
  · have hVβ := ih β hβ
    have hst := stage_eq_buildStep D β
    change ¬ Agree β x (stage D β).1 at hxp
    rw [hst] at hxp ⊢
    dsimp only [buildStep] at hxp ⊢
    rw [dite_eq_left_of_eq_true (eq_true hVβ)] at hxp ⊢
    by_cases hβpos : ⊥ < β
    · rw [dite_eq_left_of_eq_true (eq_true hβpos)] at hxp ⊢
      exact stageMapPos_cont D hβpos _ hVβ (chooseSplitPoint_mem D _ hVβ) hxp
    · exfalso
      have hβbot : β = ⊥ := le_antisymm (not_lt.1 hβpos) bot_le
      subst hβbot
      exact hxp fun ξ hξ ↦ (not_lt_bot hξ).elim

private theorem splitPt_mem (D : FedorchukData) (α : StageOrd) :
    splitPt D α ∈ XStage D α :=
  (validBefore_stage D (Order.succ α)).p_mem α (Order.lt_succ α)

private theorem splitMap_sat (D : FedorchukData) (α : StageOrd) {x y : Ambient}
    (hxy : Agree α x y) : splitMap D α x = splitMap D α y :=
  (validBefore_stage D (Order.succ α)).g_sat α (Order.lt_succ α) x y hxy

private theorem splitMap_cont (D : FedorchukData) (α : StageOrd) {x : Ambient}
    (hxp : ¬ Agree α x (splitPt D α)) :
    ContinuousAt (splitMap D α) x :=
  (validBefore_stage D (Order.succ α)).g_cont α (Order.lt_succ α) x hxp

private theorem satBelow_XStage (D : FedorchukData) (α : StageOrd) :
    SatBelow α (XStage D α) :=
  satBelow_partialX (validBefore_stage D α) le_rfl

private theorem isClosed_XStage (D : FedorchukData) (α : StageOrd) :
    IsClosed (XStage D α) :=
  isClosed_partialX (validBefore_stage D α) le_rfl

private theorem XStage_anti (D : FedorchukData) {β α : StageOrd} (hβα : β ≤ α) :
    XStage D α ⊆ XStage D β :=
  fun _ hx γ hγ ↦ hx γ (lt_of_lt_of_le hγ hβα)

private theorem XStage_surj (D : FedorchukData) {δ β : StageOrd} (hδβ : δ ≤ β) {y : Ambient}
    (hy : y ∈ XStage D δ) : ∃ x ∈ XStage D β, Agree δ x y :=
  partialX_surj (validBefore_stage D β) hδβ le_rfl hy

private theorem isClosed_XSet (D : FedorchukData) : IsClosed (XSet D) := by
  have hEq : XSet D = ⋂ α : StageOrd, XStage D α := by
    ext x
    simp only [XSet, XStage, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h _ β _ ↦ h β, fun h β ↦ h (Order.succ β) β (Order.lt_succ β)⟩
  rw [hEq]
  exact isClosed_iInter fun α ↦ isClosed_XStage D α

private theorem XSet_subset_XStage (D : FedorchukData) (α : StageOrd) :
    XSet D ⊆ XStage D α :=
  fun _ hx β _ ↦ hx β

/-- Every point of `XStage D α` lifts to a point of `XSet D` agreeing below `α`. -/
private theorem XSet_surj (D : FedorchukData) (α : StageOrd) {y : Ambient}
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

private def Live (D : FedorchukData) (β : StageOrd) (x : Ambient) : Prop :=
  D.freeze = true → ∀ γ < β, Agree γ x (splitPt D γ) → x γ ≠ terminal

private theorem split_live (D : FedorchukData) (α : StageOrd) : Live D α (splitPt D α) := by
  have hV := validBefore_stage D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]
    rw [stage_eq_buildStep]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV)]
    split_ifs <;> rfl
  rw [hpt]
  exact (exists_active_split D _ hV).choose_spec.2.1

/-- Every live point of `XStage D β` is eventually split at some stage `α ≥ β`. -/
private theorem exists_split_above (D : FedorchukData) {β : StageOrd} {y : Ambient}
    (hy : y ∈ XStage D β) (ha : Live D β y) : ∃ α ≥ β, Agree β (splitPt D α) y := by
  obtain ⟨γ, hγ⟩ := D.enumProj_surj β (proj β y)
  obtain ⟨α, hβα, hsched⟩ := D.sched_cofinal β γ β
  refine ⟨α, hβα.le, ?_⟩
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]
    rw [hst]
    dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV)]
    split_ifs <;> rfl
  rw [hpt]
  exact (exists_active_split D _ hV).choose_spec.2.2 hβα.le hsched y hy ha hγ.symm

private theorem splitMap_spec1 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    {tag : Bool} {β : StageOrd} (hβα : β ≤ α)
    (hacc : IsAccBelow β (decodeSet D tag β ∩ XStage D β) (splitPt D α))
    (hsing : ∀ z ∈ XStage D α, Agree β z (splitPt D α) → Agree α z (splitPt D α))
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : splitPt D α ∈ U) :
    ∃ x ∈ decodeSet D tag β ∩ XStage D β,
      ¬ Agree β x (splitPt D α) ∧
      ∀ z ∈ XStage D α, Agree β z x →
        z ∈ U ∧ ¬ Agree α z (splitPt D α) ∧ splitMap D α z = denseUnitI k := by
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ stage D ξ) hV
      (chooseSplitPoint_mem D _ hV) := by
    dsimp only [splitMap]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hpt] at hacc hsing hpU ⊢
  rw [hmp]
  exact stageMapPos_spec1 D hα (fun ξ _ ↦ stage D ξ) hV (chooseSplitPoint_mem D _ hV)
    hβα hacc hsing k hUo hUsat hpU

private theorem splitMap_spec2 (D : FedorchukData) {α : StageOrd} (hα : ⊥ < α)
    {δ : StageOrd} (hδα : δ < α) (hpδ : Agree δ (splitPt D α) (splitPt D δ))
    (k : ℕ) {U : Set Ambient} (hUo : IsOpen U) (hUsat : SatBelow α U) (hpU : splitPt D α ∈ U) :
    ∃ z ∈ U ∩ XStage D α,
      Agree δ z (splitPt D δ) ∧ ¬ Agree α z (splitPt D α) ∧
      splitMap D α z = denseUnitI k := by
  have hV := validBefore_stage D α
  have hst := stage_eq_buildStep D α
  have hpt : splitPt D α = chooseSplitPoint D (fun ξ _ ↦ stage D ξ) hV := by
    dsimp only [splitPt]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  have hmp : splitMap D α = stageMapPos D hα (fun ξ _ ↦ stage D ξ) hV
      (chooseSplitPoint_mem D _ hV) := by
    dsimp only [splitMap]; rw [hst]; dsimp only [buildStep]
    rw [dite_eq_left_of_eq_true (eq_true hV), dite_eq_left_of_eq_true (eq_true hα)]
  rw [hpt] at hpδ hpU ⊢
  rw [hmp]
  exact stageMapPos_spec2 D hα (fun ξ _ ↦ stage D ξ) hV (chooseSplitPoint_mem D _ hV)
    hδα hpδ k hUo hUsat hpU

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
private theorem isPreconnected_stepFiber (D : FedorchukData) {α : StageOrd} {y : Ambient}
    (hy : y ∈ XStage D α) :
    IsPreconnected {x : Ambient | x ∈ XStage D (Order.succ α) ∧ Agree α x y} := by
  classical
  by_cases hyp : Agree α y (splitPt D α)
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
          have hnot : ¬ Agree α x (splitPt D α) := fun h ↦ hyp (agree_trans (agree_symm hag) h)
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
private theorem isPreconnected_XStage (D : FedorchukData) (α : StageOrd) :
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
private theorem isPreconnected_XSet (D : FedorchukData) : IsPreconnected (XSet D) := by
  have hEq : XSet D = ⋂ α : StageOrd, XStage D α := by
    ext x
    simp only [XSet, XStage, mem_iInter, mem_ofPred_eq]
    exact ⟨fun h _ β _ ↦ h β, fun h β ↦ h (Order.succ β) β (Order.lt_succ β)⟩
  rw [hEq]
  exact isPreconnected_iInter_of_directed
    (fun α₁ α₂ ↦ ⟨max α₁ α₂, XStage_anti D (le_max_left _ _), XStage_anti D (le_max_right _ _)⟩)
    (isClosed_XStage D) (isPreconnected_XStage D)

/-! ### Master Closure Theorem -/

/-- Helper for `fiber_subset_closure_of_decode`: if `α₀ ≥ lam` is the least stage whose split
point lies over `y`, then the `lam`-fibre of `y` in `XStage D α₀` is a singleton. -/
private theorem fiber_singleton_of_min_split (D : FedorchukData) {lam α₀ : StageOrd}
    {y : Ambient} (hα₀_ge : lam ≤ α₀) (hα₀_ag : Agree lam (splitPt D α₀) y)
    (hα₀_min : ∀ β < α₀, ¬ (lam ≤ β ∧ Agree lam (splitPt D β) y)) :
    ∀ z ∈ XStage D α₀, Agree lam z (splitPt D α₀) → Agree α₀ z (splitPt D α₀) := by
  have hsing_all : ∀ β ≤ α₀, lam ≤ β → ∀ z₁ ∈ XStage D β, ∀ z₂ ∈ XStage D β,
      Agree lam z₁ y → Agree lam z₂ y → Agree β z₁ z₂ := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ β ≤ α₀ → lam ≤ β → ∀ z₁ ∈ XStage D β, ∀ z₂ ∈ XStage D β,
        Agree lam z₁ y → Agree lam z₂ y → Agree β z₁ z₂) β
      fun β ih hβα₀ hlamβ z₁ hz₁ z₂ hz₂ h1 h2 ↦ ?_
    intro ξ hξβ
    rcases lt_or_ge ξ lam with hξlam | hlamξ
    · exact (h1 ξ hξlam).trans (h2 ξ hξlam).symm
    · have hξα₀ : ξ < α₀ := lt_of_lt_of_le hξβ hβα₀
      have hIH : Agree ξ z₁ z₂ :=
        ih ξ hξβ hξα₀.le hlamξ z₁ (XStage_anti D hξβ.le hz₁) z₂ (XStage_anti D hξβ.le hz₂) h1 h2
      have h1ne : ¬ Agree ξ z₁ (splitPt D ξ) := fun h ↦
        hα₀_min ξ hξα₀ ⟨hlamξ, agree_trans (agree_mono hlamξ (agree_symm h)) h1⟩
      have h2ne : ¬ Agree ξ z₂ (splitPt D ξ) := fun h ↦
        hα₀_min ξ hξα₀ ⟨hlamξ, agree_trans (agree_mono hlamξ (agree_symm h)) h2⟩
      have heq1 : z₁ ξ = splitMap D ξ z₁ := (hz₁ ξ hξβ).resolve_left h1ne
      have heq2 : z₂ ξ = splitMap D ξ z₂ := (hz₂ ξ hξβ).resolve_left h2ne
      rw [heq1, heq2, splitMap_sat D ξ hIH]
  exact fun z hz hzp ↦ hsing_all α₀ le_rfl hα₀_ge z hz (splitPt D α₀) (splitPt_mem D α₀)
    (agree_trans hzp hα₀_ag) hα₀_ag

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

private theorem eq_of_no_split (D : FedorchukData) {lam : StageOrd} {x y : XSet D}
    (hag : Agree lam x.val y.val)
    (hn : ¬ ∃ α ≥ lam, Agree lam (splitPt D α) y.val) : x = y := by
  apply Subtype.ext
  funext ξ
  refine wellFounded_lt.induction (C := fun ξ ↦ x.val ξ = y.val ξ) ξ fun γ ih ↦ ?_
  rcases lt_or_ge γ lam with h | h
  · exact hag γ h
  have hy : ¬ Agree γ y.val (splitPt D γ) :=
    fun he ↦ hn ⟨γ, h, agree_mono h (agree_symm he)⟩
  have hx : ¬ Agree γ x.val (splitPt D γ) := fun he ↦ hy (agree_trans (agree_symm ih) he)
  exact ((x.property γ).resolve_left hx).trans
    ((splitMap_sat D γ ih).trans ((y.property γ).resolve_left hy).symm)

private theorem unsplit_fiber_closure (D : FedorchukData)
    {C : Set (XSet D)} {b : Bool} {lam : StageOrd}
    (hdec : ∀ x ∈ decodeSet D b lam ∩ XStage D lam, ∃ c ∈ C, Agree lam x c.val)
    {y : Ambient}
    (hexSplit : ¬ ∃ α ≥ lam, Agree lam (splitPt D α) y)
    (hyAcc : IsAccBelow lam (decodeSet D b lam ∩ XStage D lam) y) :
    {x : XSet D | Agree lam x.val y} ⊆ closure C := by
  classical
  intro x hx
  let π : XSet D → (Iio lam → UnitI) := fun z ↦ proj lam z.val
  have hp : Continuous π := (continuous_proj lam).comp continuous_subtypeVal
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact
  have hc := hp.isClosedMap (closure C) isClosed_closure
  by_cases h : π x ∈ π '' closure C
  · obtain ⟨z, hz, he⟩ := h
    have heq : z = x := eq_of_no_split D (agree_iff_proj_eq.mpr he)
      (fun ⟨α, hα, ha⟩ ↦ hexSplit ⟨α, hα, agree_trans ha hx⟩)
    exact heq ▸ hz
  have hy : proj lam y ∈ (π '' closure C)ᶜ := by
    rw [← agree_iff_proj_eq.mp (show Agree lam x.val y from hx)]
    exact h
  obtain ⟨u, ⟨hu, hd⟩, _⟩ := hyAcc _ (hc.isOpen_compl.preimage (continuous_proj lam))
    (fun _ _ ha ↦ by simp only [mem_preimage, agree_iff_proj_eq.mp ha]) hy
  obtain ⟨c, hc, hag⟩ := hdec u hd
  exact (hu ⟨c, subset_closure hc, (agree_iff_proj_eq.mp hag).symm⟩).elim

/-- If a subset `C ⊆ XSet D` has its `lam`-projection captured by `decodeSet D b lam`, then for
every accumulation point `y ∈ XStage D lam` of `C` below `lam`, the entire `lam`-fibre over `y`
lies in `closure C`. -/
private theorem fiber_subset_closure_of_decode (D : FedorchukData)
    {C : Set (XSet D)} {b : Bool} {lam : StageOrd}
    (hdec : ∀ x ∈ decodeSet D b lam ∩ XStage D lam, ∃ c ∈ C, Agree lam x c.val)
    {y : Ambient} (hyX : y ∈ XStage D lam)
    (hyAcc : IsAccBelow lam (decodeSet D b lam ∩ XStage D lam) y) :
    {x : XSet D | Agree lam x.val y} ⊆ closure C := by
  classical
  by_cases hexSplit : ∃ α ≥ lam, Agree lam (splitPt D α) y
  case neg =>
    exact unsplit_fiber_closure D hdec hexSplit hyAcc
  change ({α : StageOrd | lam ≤ α ∧ Agree lam (splitPt D α) y}).Nonempty at hexSplit
  let α₀ : StageOrd := wellFounded_lt.min {α | lam ≤ α ∧ Agree lam (splitPt D α) y} hexSplit
  have hα₀_mem : lam ≤ α₀ ∧ Agree lam (splitPt D α₀) y := wellFounded_lt.min_mem _ hexSplit
  have hα₀_min : ∀ β < α₀, ¬ (lam ≤ β ∧ Agree lam (splitPt D β) y) := fun β hβ hmem ↦
    wellFounded_lt.not_lt_min _ hmem hβ
  have hlampos : ⊥ < lam := by
    by_contra h
    have hlambot : lam = ⊥ := le_antisymm (not_lt.1 h) bot_le
    subst hlambot
    obtain ⟨x, _, hne⟩ := hyAcc Set.univ isOpen_univ (fun _ _ _ ↦ Iff.rfl) trivial
    exact hne fun ξ hξ ↦ (not_lt_bot hξ).elim
  have hα₀pos : ⊥ < α₀ := lt_of_lt_of_le hlampos hα₀_mem.1
  have hsing : ∀ z ∈ XStage D α₀, Agree lam z (splitPt D α₀) → Agree α₀ z (splitPt D α₀) :=
    fiber_singleton_of_min_split D hα₀_mem.1 hα₀_mem.2 hα₀_min
  have hacc_p : IsAccBelow lam (decodeSet D b lam ∩ XStage D lam) (splitPt D α₀) := by
    intro U hUo hUsat hpU
    have hyU : y ∈ U := (hUsat hα₀_mem.2).1 hpU
    obtain ⟨x, ⟨hxU, hxS⟩, hxne⟩ := hyAcc U hUo hUsat hyU
    exact ⟨x, ⟨hxU, hxS⟩, fun h ↦ hxne (agree_trans h hα₀_mem.2)⟩
  have hstageCl : ∀ β : StageOrd, Order.succ α₀ ≤ β → ∀ w ∈ XStage D β,
      Agree α₀ w (splitPt D α₀) →
      ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U →
      ∃ c ∈ C, c.val ∈ U := by
    intro β
    refine wellFounded_lt.induction
      (C := fun β ↦ Order.succ α₀ ≤ β → ∀ w ∈ XStage D β, Agree α₀ w (splitPt D α₀) →
        ∀ U : Set Ambient, IsOpen U → SatBelow β U → w ∈ U → ∃ c ∈ C, c.val ∈ U) β
      fun β ih hβge w hwX hwα₀ U hUo hUsat hwU ↦ ?_
    rcases eq_or_lt_of_le hβge with rfl | hβgt
    · obtain ⟨U_lt, V_eq, hU_lt_o, hU_lt_sat, hwU_lt, hV_eq_o, hwV_eq, hUVsub⟩ :=
        exists_split_box_below (Order.covBy_succ α₀) hUo hUsat hwU
      have hpU_lt : splitPt D α₀ ∈ U_lt := (hU_lt_sat (agree_symm hwα₀)).2 hwU_lt
      obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseUnitI.inter_open_nonempty V_eq hV_eq_o
        ⟨w α₀, hwV_eq⟩
      obtain ⟨x, hxS, _, hxfib⟩ := splitMap_spec1 D hα₀pos hα₀_mem.1 hacc_p hsing k
        hU_lt_o hU_lt_sat hpU_lt
      obtain ⟨c, hcC, hcx⟩ := hdec x hxS
      have hcXα₀ : c.val ∈ XStage D α₀ := XSet_subset_XStage D α₀ c.property
      have ⟨hcU_lt, hcne, hcg⟩ := hxfib c.val hcXα₀ (agree_symm hcx)
      have hcα₀ : c.val α₀ = denseUnitI k :=
        (c.property α₀).resolve_left hcne |> fun h ↦ h.trans hcg
      exact ⟨c, hcC, hUVsub c.val hcU_lt (hcα₀.symm ▸ hkV)⟩
    · by_cases hlim : IsSuccLimit β
      · obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hwU
        let μ : StageOrd := max (Order.succ α₀) (Order.succ (I.sup Subtype.val))
        have hμβ : μ < β :=
          max_lt hβgt (hlim.succ_lt (finset_sup_lt (bot_le.trans_lt hβgt)
            fun ξ _ ↦ ξ.property))
        let B : Set Ambient := {z : Ambient | ∀ ξ ∈ I, z ξ.val ∈ u ξ}
        have hBsat : SatBelow μ B := by
          intro y₁ y₂ hy
          simp only [B, mem_ofPred_eq]
          refine forall₂_congr fun ξ hξ ↦ ?_
          have hξμ : ξ.val < μ :=
            (Order.lt_succ_of_le (Finset.le_sup (f := Subtype.val) hξ)).trans_le (le_max_right _ _)
          rw [hy ξ.val hξμ]
        obtain ⟨c, hcC, hcB⟩ :=
          ih μ hμβ (le_max_left _ _) w (XStage_anti D hμβ.le hwX) hwα₀
            B (isOpen_box I u fun ξ hξ ↦ (hu ξ hξ).1) hBsat (fun ξ hξ ↦ (hu ξ hξ).2)
        exact ⟨c, hcC, hIu hcB⟩
      · have hnotmin : ¬ IsMin β := fun hmin ↦ (not_le_of_gt hβgt)
          ((le_antisymm (hmin bot_le) bot_le) ▸ bot_le)
        have hex : ∃ γ, CovBy γ β := by
          by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun γ hγβ ↦ hall γ hγβ⟩
        obtain ⟨γ, hγβ⟩ := hex
        have hγge : Order.succ α₀ ≤ γ := hγβ.le_of_lt hβgt
        have hα₀ltγ : α₀ < γ := lt_of_lt_of_le (Order.lt_succ α₀) hγge
        have hγpos : ⊥ < γ := lt_trans hα₀pos hα₀ltγ
        obtain ⟨U_lt, V_eq, hU_lt_o, hU_lt_sat, hwU_lt, hV_eq_o, hwV_eq, hUVsub⟩ :=
          exists_split_box_below hγβ hUo hUsat hwU
        let W' : Set Ambient :=
          U_lt ∩ {z : Ambient | ¬ Agree γ z (splitPt D γ)} ∩ (splitMap D γ ⁻¹' V_eq)
        have hW'o : IsOpen W' := by
          rw [isOpen_iff_forall_mem_open]
          intro q ⟨⟨hqU, hqnot⟩, hqV⟩
          obtain ⟨U_q, hU_qsub, hU_qo, hqU_q⟩ :=
            mem_nhds_iff.1 ((splitMap_cont D γ hqnot).preimage_mem_nhds (hV_eq_o.mem_nhds hqV))
          refine ⟨U_lt ∩ {z | ¬ Agree γ z (splitPt D γ)} ∩ U_q,
            fun z ⟨⟨hzU, hznot⟩, hzUq⟩ ↦ ⟨⟨hzU, hznot⟩, hU_qsub hzUq⟩,
            (hU_lt_o.inter (isClosed_agree γ _).isOpen_compl).inter hU_qo,
            ⟨⟨hqU, hqnot⟩, hqU_q⟩⟩
        have hW'sat : SatBelow γ W' :=
          satBelow_inter (satBelow_inter hU_lt_sat (satBelow_not_agree γ _))
            fun y₁ y₂ hy ↦ by simp only [mem_preimage, splitMap_sat D γ hy]
        by_cases hwp : Agree γ w (splitPt D γ)
        · have hpα₀ : Agree α₀ (splitPt D γ) (splitPt D α₀) :=
            agree_trans (agree_mono hα₀ltγ.le (agree_symm hwp)) hwα₀
          have hpU_lt : splitPt D γ ∈ U_lt := (hU_lt_sat (agree_symm hwp)).2 hwU_lt
          obtain ⟨_, hkV, ⟨k, rfl⟩⟩ := dense_range_denseUnitI.inter_open_nonempty V_eq hV_eq_o
            ⟨w γ, hwV_eq⟩
          obtain ⟨u₀, ⟨huU_lt, huX⟩, huα₀, hune, hug⟩ :=
            splitMap_spec2 D hγpos hα₀ltγ hpα₀ k hU_lt_o hU_lt_sat hpU_lt
          obtain ⟨c, hcC, hcW'⟩ := ih γ hγβ.lt hγge u₀ huX huα₀ W' hW'o hW'sat
            ⟨⟨huU_lt, hune⟩, by change splitMap D γ u₀ ∈ V_eq; rw [hug]; exact hkV⟩
          have hcγ : c.val γ ∈ V_eq := by
            rw [(c.property γ).resolve_left hcW'.1.2]
            exact hcW'.2
          exact ⟨c, hcC, hUVsub c.val hcW'.1.1 hcγ⟩
        · have hwγ : w γ = splitMap D γ w := (hwX γ hγβ.lt).resolve_left hwp
          obtain ⟨c, hcC, hcW'⟩ := ih γ hγβ.lt hγge w (XStage_anti D hγβ.lt.le hwX) hwα₀
            W' hW'o hW'sat
            ⟨⟨hwU_lt, hwp⟩, by change splitMap D γ w ∈ V_eq; rw [← hwγ]; exact hwV_eq⟩
          have hcγ : c.val γ ∈ V_eq := by
            rw [(c.property γ).resolve_left hcW'.1.2]
            exact hcW'.2
          exact ⟨c, hcC, hUVsub c.val hcW'.1.1 hcγ⟩
  intro x hxy
  rw [mem_closure_iff]
  intro O hOo hxO
  rw [isOpen_induced_iff] at hOo
  rcases hOo with ⟨U, hUo, rfl⟩
  change x.val ∈ U at hxO
  obtain ⟨I, u, hu, hIu⟩ := exists_box_subset hUo hxO
  let β : StageOrd := max (Order.succ α₀) (Order.succ (I.sup id))
  let B : Set Ambient := {z : Ambient | ∀ ξ ∈ I, z ξ ∈ u ξ}
  have hBo : IsOpen B := by
    have hEq : B = ⋂ ξ ∈ I, (fun z : Ambient ↦ z ξ) ⁻¹' (u ξ) := by ext z; simp [B]
    rw [hEq]
    exact isOpen_biInter_finset fun ξ hξ ↦ (hu ξ hξ).1.preimage (continuous_apply ξ)
  have hBsat : SatBelow β B := by
    intro y₁ y₂ hy
    simp only [B, mem_ofPred_eq]
    refine forall₂_congr fun ξ hξ ↦ ?_
    have hξβ : ξ < β :=
      (Order.lt_succ_of_le (Finset.le_sup (f := id) hξ)).trans_le (le_max_right _ _)
    rw [hy ξ hξβ]
  have hxα₀ : Agree α₀ x.val (splitPt D α₀) :=
    hsing x.val (XSet_subset_XStage D α₀ x.property) (agree_trans hxy (agree_symm hα₀_mem.2))
  obtain ⟨c, hcC, hcB⟩ :=
    hstageCl β (le_max_left _ _) x.val (XSet_subset_XStage D β x.property) hxα₀
      B hBo hBsat (fun ξ hξ ↦ (hu ξ hξ).2)
  exact ⟨c, hIu hcB, hcC⟩

/-! ### Every live fibre has cardinality at least `2 ^ ℵ₁` -/

/-- Tree recursion state along `s : StageOrd → Bool` inside a fibre over `y ∈ XStage D lam`. -/
private structure BranchState (D : FedorchukData) (lam : StageOrd) (y : Ambient) where
  /-- Current stage ordinal `≥ lam`. -/
  ord : StageOrd
  /-- Current partial point in `XStage D ord`. -/
  pt : Ambient

/-- Least upper bound of a countable family in `StageOrd`. -/
private def omegaSup {ι : Type} [Countable ι] (f : ι → StageOrd) : StageOrd :=
  have hex : ({γ : StageOrd | ∀ i : ι, f i ≤ γ}).Nonempty := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range f)
    exact ⟨b, fun i ↦ (hb (mem_range_self i)).le⟩
  wellFounded_lt.min {γ : StageOrd | ∀ i : ι, f i ≤ γ} hex

private theorem le_omegaSup {ι : Type} [Countable ι] (f : ι → StageOrd) (i : ι) :
    f i ≤ omegaSup f := by
  have hex : ({γ : StageOrd | ∀ j : ι, f j ≤ γ}).Nonempty := by
    obtain ⟨b, hb⟩ := exists_bound_of_countable (countable_range f)
    exact ⟨b, fun j ↦ (hb (mem_range_self j)).le⟩
  exact wellFounded_lt.min_mem {γ : StageOrd | ∀ j : ι, f j ≤ γ} hex i

private theorem omegaSup_le {ι : Type} [Countable ι] {f : ι → StageOrd} {b : StageOrd}
    (h : ∀ i, f i ≤ b) : omegaSup f ≤ b :=
  le_of_not_gt fun hlt ↦ wellFounded_lt.not_lt_min {γ : StageOrd | ∀ i : ι, f i ≤ γ} h hlt

/-- Convert a Boolean branch choice to `0` or `1` in `[0, 1]`. -/
private def boolToUnitI (b : Bool) : UnitI :=
  if b then 1 else 0

private theorem boolToUnitI_injective : Injective boolToUnitI := by
  intro b₁ b₂ h
  cases b₁ <;> cases b₂
  · rfl
  · exfalso
    have hval : (0 : ℝ) = 1 := congrArg Subtype.val h
    norm_num at hval
  · exfalso
    have hval : (1 : ℝ) = 0 := congrArg Subtype.val h
    norm_num at hval
  · rfl

/-- One successor step in the binary-tree branch recursion inside a fibre. -/
private def branchStep (D : FedorchukData) {lam : StageOrd} {y : Ambient}
    (st : BranchState D lam y) (b : Bool) : BranchState D lam y := by
  classical
  exact if h : st.pt ∈ XStage D st.ord ∧ Live D st.ord st.pt then
    let hex : ({α : StageOrd | st.ord ≤ α ∧ Agree st.ord (splitPt D α) st.pt}).Nonempty :=
      exists_split_above D h.1 h.2
    let α := wellFounded_lt.min {α | st.ord ≤ α ∧ Agree st.ord (splitPt D α) st.pt} hex
    ⟨Order.succ α, Function.update (splitPt D α) α (boolToUnitI b)⟩
  else st

/-- Transfinite branch recursion along `s : StageOrd → Bool` inside the `lam`-fibre over `y`. -/
private def branchRec (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) : StageOrd → BranchState D lam y := by
  classical
  exact wellFounded_lt.fix fun ξ prev ↦
    if hbot : ξ = ⊥ then ⟨lam, y⟩
    else if hlim : IsSuccLimit ξ then
      let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
      let μ : StageOrd := omegaSup (fun τ : Iio ξ ↦ (prev τ.val τ.property).ord)
      let K : Set Ambient := ⋂ τ : Iio ξ,
        (XStage D (prev τ.val τ.property).ord ∩
          {x : Ambient | Agree (prev τ.val τ.property).ord x (prev τ.val τ.property).pt})
      ⟨μ, if hK : K.Nonempty then hK.some else y⟩
    else
      have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      let τ := Classical.choose hex
      branchStep D (prev τ (Classical.choose_spec hex).lt) (s τ)

private theorem branchRec_bot (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) : branchRec D lam y s ⊥ = ⟨lam, y⟩ := by
  unfold branchRec
  rw [wellFounded_lt.fix_eq]
  simp

private theorem branchRec_limit (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) {ξ : StageOrd} (hlim : IsSuccLimit ξ) :
    let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
    let μ : StageOrd := omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord)
    let K : Set Ambient := ⋂ τ : Iio ξ,
      (XStage D (branchRec D lam y s τ.val).ord ∩
        {x : Ambient | Agree (branchRec D lam y s τ.val).ord x (branchRec D lam y s τ.val).pt})
    branchRec D lam y s ξ = ⟨μ, @dite _ K.Nonempty (Classical.propDecidable _)
      (fun hK ↦ hK.some) (fun _ ↦ y)⟩ := by
  dsimp only
  conv_lhs => unfold branchRec
  rw [wellFounded_lt.fix_eq]
  have hnbot : ξ ≠ ⊥ := ne_of_gt hlim.bot_lt
  rw [dite_eq_right_of_eq_false (eq_false hnbot), dite_eq_left_of_eq_true (eq_true hlim)]
  rfl

private theorem branchRec_covBy (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s : StageOrd → Bool) {τ ξ : StageOrd} (hτξ : CovBy τ ξ) :
    branchRec D lam y s ξ = branchStep D (branchRec D lam y s τ) (s τ) := by
  conv_lhs => unfold branchRec
  rw [wellFounded_lt.fix_eq]
  have hnbot : ξ ≠ ⊥ := ne_of_gt (bot_le.trans_lt hτξ.lt)
  have hnlim : ¬ IsSuccLimit ξ := fun hlim ↦ hlim.isSuccPrelimit τ hτξ
  rw [dite_eq_right_of_eq_false (eq_false hnbot), dite_eq_right_of_eq_false (eq_false hnlim)]
  dsimp only
  have huniq : ∀ h : ∃ τ', CovBy τ' ξ, Classical.choose h = τ := fun h ↦ by
    have hc := Classical.choose_spec h
    exact le_antisymm (hτξ.le_of_lt hc.lt) (hc.le_of_lt hτξ.lt)
  congr 1
  · exact congrArg (branchRec D lam y s) (huniq _)
  · exact congrArg s (huniq _)

private theorem branchRec_inv (D : FedorchukData) {lam : StageOrd} {y : Ambient}
    (hy : y ∈ XStage D lam) (ha : Live D lam y) (s : StageOrd → Bool) (ξ : StageOrd) :
    lam ≤ (branchRec D lam y s ξ).ord ∧
    ((branchRec D lam y s ξ).pt ∈ XStage D (branchRec D lam y s ξ).ord ∧
      Live D (branchRec D lam y s ξ).ord (branchRec D lam y s ξ).pt) ∧
    (∀ τ < ξ, (branchRec D lam y s τ).ord < (branchRec D lam y s ξ).ord ∧
      Agree (branchRec D lam y s τ).ord (branchRec D lam y s ξ).pt (branchRec D lam y s τ).pt) := by
  refine wellFounded_lt.induction
    (C := fun ξ ↦ lam ≤ (branchRec D lam y s ξ).ord ∧
      ((branchRec D lam y s ξ).pt ∈ XStage D (branchRec D lam y s ξ).ord ∧
      Live D (branchRec D lam y s ξ).ord (branchRec D lam y s ξ).pt) ∧
      (∀ τ < ξ, (branchRec D lam y s τ).ord < (branchRec D lam y s ξ).ord ∧
        Agree (branchRec D lam y s τ).ord (branchRec D lam y s ξ).pt
          (branchRec D lam y s τ).pt)) ξ fun ξ ih ↦ ?_
  by_cases hbot : ξ = ⊥
  · subst hbot
    rw [branchRec_bot]
    exact ⟨le_rfl, ⟨hy, ha⟩, fun τ hτ ↦ (not_lt_bot hτ).elim⟩
  · by_cases hlim : IsSuccLimit ξ
    · rw [branchRec_limit D lam y s hlim]
      dsimp only
      let : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
      let Fk : Iio ξ → Set Ambient := fun τ ↦
        XStage D (branchRec D lam y s τ.val).ord ∩
          {x : Ambient | Agree (branchRec D lam y s τ.val).ord x (branchRec D lam y s τ.val).pt}
      have hdir : Directed (· ⊇ ·) Fk := fun τ₁ τ₂ ↦ by
        rcases le_total τ₁.val τ₂.val with hle | hle
        · refine ⟨τ₂, ?_, Subset.rfl⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · have : τ₁ = τ₂ := Subtype.ext hEq; rw [this]
          · obtain ⟨hord, hcoh⟩ := (ih τ₂.val τ₂.property).2.2 τ₁.val hlt
            exact fun x ⟨hxX, hxA⟩ ↦
              ⟨XStage_anti D hord.le hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
        · refine ⟨τ₁, Subset.rfl, ?_⟩
          rcases eq_or_lt_of_le hle with hEq | hlt
          · have : τ₁ = τ₂ := Subtype.ext hEq.symm; rw [this]
          · obtain ⟨hord, hcoh⟩ := (ih τ₁.val τ₁.property).2.2 τ₂.val hlt
            exact fun x ⟨hxX, hxA⟩ ↦
              ⟨XStage_anti D hord.le hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
      have hKne : ∀ τ : Iio ξ, (Fk τ).Nonempty := fun τ ↦
        ⟨(branchRec D lam y s τ.val).pt, (ih τ.val τ.property).2.1.1, agree_refl _ _⟩
      have hKclosed : ∀ τ : Iio ξ, IsClosed (Fk τ) := fun τ ↦
        (isClosed_XStage D _).inter (isClosed_agree _ _)
      have : Nonempty (Iio ξ) := ⟨⟨⊥, hlim.bot_lt⟩⟩
      have hInterNe : (⋂ τ : Iio ξ, Fk τ).Nonempty :=
        IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed Fk hdir hKne
          (fun τ ↦ (hKclosed τ).isCompact) hKclosed
      rw [dite_eq_left_of_eq_true (eq_true hInterNe)]
      have hmem := mem_iInter.1 hInterNe.some_mem
      refine ⟨(ih ⊥ hlim.bot_lt).1.trans
          (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord) ⟨⊥, hlim.bot_lt⟩),
        ?_, fun τ hτ ↦ ?_⟩
      · have hexτ : ∀ β < omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord),
            ∃ τ : Iio ξ, β < (branchRec D lam y s τ.val).ord := by
          intro β hβμ
          by_contra hall
          push Not at hall
          exact not_le_of_gt hβμ (omegaSup_le fun τ ↦ hall τ)
        constructor
        · intro β hβμ
          obtain ⟨τ, hτβ⟩ := hexτ β hβμ
          exact (hmem τ).1 β hτβ
        · intro hd β hb hag
          obtain ⟨τ, hτβ⟩ := hexτ β hb
          have he := (hmem τ).2
          rw [he β hτβ]
          exact (ih τ.val τ.property).2.1.2 hd β hτβ
            (agree_trans (agree_symm (agree_mono hτβ.le he)) hag)
      · have hsucc : Order.succ τ < ξ := hlim.succ_lt hτ
        have hlt := ((ih (Order.succ τ) hsucc).2.2 τ (Order.lt_succ τ)).1
        exact ⟨lt_of_lt_of_le hlt
          (le_omegaSup (fun τ : Iio ξ ↦ (branchRec D lam y s τ.val).ord) ⟨Order.succ τ, hsucc⟩),
          (hmem ⟨τ, hτ⟩).2⟩
    · have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      obtain ⟨τ, hτξ⟩ := hex
      rw [branchRec_covBy D lam y s hτξ]
      obtain ⟨hτlam, hτX, hτcoh⟩ := ih τ hτξ.lt
      dsimp only [branchStep]
      rw [dite_eq_left_of_eq_true (eq_true hτX)]
      have hexS : ({α : StageOrd | (branchRec D lam y s τ).ord ≤ α ∧
          Agree (branchRec D lam y s τ).ord (splitPt D α) (branchRec D lam y s τ).pt}).Nonempty :=
        exists_split_above D hτX.1 hτX.2
      let α := wellFounded_lt.min {α | (branchRec D lam y s τ).ord ≤ α ∧
        Agree (branchRec D lam y s τ).ord (splitPt D α) (branchRec D lam y s τ).pt} hexS
      have hα_mem : (branchRec D lam y s τ).ord ≤ α ∧
          Agree (branchRec D lam y s τ).ord (splitPt D α) (branchRec D lam y s τ).pt :=
        wellFounded_lt.min_mem _ hexS
      have hupdAg : Agree α (Function.update (splitPt D α) α (boolToUnitI (s τ))) (splitPt D α) :=
        fun θ hθ ↦ Function.update_of_ne (ne_of_lt hθ) _ _
      have hupdX : Function.update (splitPt D α) α (boolToUnitI (s τ)) ∈
          XStage D (Order.succ α) := by
        intro θ hθ
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hθ) with rfl | hθα
        · exact Or.inl hupdAg
        · exact (satBelow_XStage D α hupdAg).2 (splitPt_mem D α) θ hθα
      have hl : Live D (Order.succ α) (Function.update (splitPt D α) α (boolToUnitI (s τ))) := by
        intro hd β hb hag
        rcases eq_or_lt_of_le (Order.le_of_lt_succ hb) with rfl | hlt
        · rw [Function.update_self]
          cases s τ
          · exact left_ne_terminal
          · intro h
            have he : (1 : ℝ) = 1/2 := congrArg Subtype.val h
            norm_num at he
        rw [hupdAg β hlt]
        exact split_live D α hd β hlt (agree_trans (agree_symm (agree_mono hlt.le hupdAg)) hag)
      refine ⟨hτlam.trans (hα_mem.1.trans (Order.lt_succ α).le), ⟨hupdX, hl⟩, fun θ hθ ↦ ?_⟩
      rcases eq_or_lt_of_le (hτξ.le_of_lt hθ) with rfl | hθτ
      · exact ⟨lt_of_le_of_lt hα_mem.1 (Order.lt_succ α),
          agree_trans (agree_mono hα_mem.1 hupdAg) hα_mem.2⟩
      · obtain ⟨hord, hcoh⟩ := hτcoh θ hθτ
        exact ⟨hord.trans (lt_of_le_of_lt hα_mem.1 (Order.lt_succ α)),
          agree_trans (agree_mono hord.le (agree_trans (agree_mono hα_mem.1 hupdAg) hα_mem.2))
            hcoh⟩

private theorem branchRec_loc (D : FedorchukData) (lam : StageOrd) (y : Ambient)
    (s₁ s₂ : StageOrd → Bool) (ξ : StageOrd) (hs : ∀ τ < ξ, s₁ τ = s₂ τ) :
    branchRec D lam y s₁ ξ = branchRec D lam y s₂ ξ := by
  revert hs
  refine wellFounded_lt.induction
    (C := fun ξ ↦ (∀ τ < ξ, s₁ τ = s₂ τ) → branchRec D lam y s₁ ξ = branchRec D lam y s₂ ξ) ξ
    fun ξ ih hs ↦ ?_
  by_cases hbot : ξ = ⊥
  · subst hbot; rw [branchRec_bot, branchRec_bot]
  · by_cases hlim : IsSuccLimit ξ
    · rw [branchRec_limit D lam y s₁ hlim, branchRec_limit D lam y s₂ hlim]
      have heqPrev : (fun τ : Iio ξ ↦ branchRec D lam y s₁ τ.val) =
          (fun τ : Iio ξ ↦ branchRec D lam y s₂ τ.val) :=
        funext fun τ ↦ ih τ.val τ.property fun θ hθ ↦ hs θ (hθ.trans τ.property)
      have hordEq : (fun τ : Iio ξ ↦ (branchRec D lam y s₁ τ.val).ord) =
          (fun τ : Iio ξ ↦ (branchRec D lam y s₂ τ.val).ord) :=
        funext fun τ ↦ congrArg (·.ord) (congrFun heqPrev τ)
      have hKeq : (⋂ τ : Iio ξ, XStage D (branchRec D lam y s₁ τ.val).ord ∩
            {x : Ambient | Agree (branchRec D lam y s₁ τ.val).ord x
              (branchRec D lam y s₁ τ.val).pt}) =
          (⋂ τ : Iio ξ, XStage D (branchRec D lam y s₂ τ.val).ord ∩
            {x : Ambient | Agree (branchRec D lam y s₂ τ.val).ord x
              (branchRec D lam y s₂ τ.val).pt}) := by
        congr 1; funext τ; rw [congrFun heqPrev τ]
      congr 1
      · exact congrArg omegaSup hordEq
      · exact congrArg
          (fun K : Set Ambient ↦ @dite _ K.Nonempty (Classical.propDecidable _)
            (fun hK ↦ hK.some) (fun _ ↦ y)) hKeq
    · have hnotmin : ¬ IsMin ξ := fun hmin ↦ hbot (le_antisymm (hmin bot_le) bot_le)
      have hex : ∃ τ, CovBy τ ξ := by
        by_contra hall; push Not at hall; exact hlim ⟨hnotmin, fun τ hτ ↦ hall τ hτ⟩
      obtain ⟨τ, hτξ⟩ := hex
      rw [branchRec_covBy D lam y s₁ hτξ, branchRec_covBy D lam y s₂ hτξ,
        ih τ hτξ.lt (fun θ hθ ↦ hs θ (hθ.trans hτξ.lt)), hs τ hτξ.lt]

/-- Every live fibre over a point of `XStage D lam` has cardinality at least
`2 ^ ℵ₁`. -/
private theorem two_pow_aleph_one_le_mk_fiber (D : FedorchukData) {lam : StageOrd}
    {y : Ambient} (hy : y ∈ XStage D lam) (ha : Live D lam y) :
    (2 : Cardinal.{0}) ^ ℵ₁ ≤ #{x : XSet D | Agree lam x.val y} := by
  classical
  have hexLim : ∀ s : StageOrd → Bool, ∃ x : XSet D,
      ∀ ξ : StageOrd, Agree (branchRec D lam y s ξ).ord x.val (branchRec D lam y s ξ).pt := by
    intro s
    let K : StageOrd → Set Ambient := fun ξ ↦
      XSet D ∩ {x : Ambient | Agree (branchRec D lam y s ξ).ord x (branchRec D lam y s ξ).pt}
    have hKclosed : ∀ ξ, IsClosed (K ξ) := fun ξ ↦ (isClosed_XSet D).inter (isClosed_agree _ _)
    have hKne : ∀ ξ, (K ξ).Nonempty := fun ξ ↦ by
      obtain ⟨x, hxX, hxA⟩ :=
        XSet_surj D (branchRec D lam y s ξ).ord (branchRec_inv D hy ha s ξ).2.1.1
      exact ⟨x, hxX, hxA⟩
    have hdir : Directed (· ⊇ ·) K := fun ξ₁ ξ₂ ↦ by
      rcases le_total ξ₁ ξ₂ with hle | hle
      · refine ⟨ξ₂, ?_, Subset.rfl⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact Subset.rfl
        · obtain ⟨hord, hcoh⟩ := (branchRec_inv D hy ha s ξ₂).2.2 ξ₁ hlt
          exact fun x ⟨hxX, hxA⟩ ↦ ⟨hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
      · refine ⟨ξ₁, Subset.rfl, ?_⟩
        rcases eq_or_lt_of_le hle with rfl | hlt
        · exact Subset.rfl
        · obtain ⟨hord, hcoh⟩ := (branchRec_inv D hy ha s ξ₁).2.2 ξ₂ hlt
          exact fun x ⟨hxX, hxA⟩ ↦ ⟨hxX, agree_trans (agree_mono hord.le hxA) hcoh⟩
    obtain ⟨x, hx⟩ :=
      IsCompact.nonempty_iInter_of_directed_nonempty_isCompact_isClosed K hdir hKne
        (fun ξ ↦ (hKclosed ξ).isCompact) hKclosed
    exact ⟨⟨x, (mem_iInter.1 hx ⊥).1⟩, fun ξ ↦ (mem_iInter.1 hx ξ).2⟩
  choose Φ hΦ using hexLim
  have hΦmem : ∀ s : StageOrd → Bool, Φ s ∈ {x : XSet D | Agree lam x.val y} := fun s ↦ by
    have h0 := hΦ s ⊥
    rw [branchRec_bot] at h0
    exact h0
  have hΦinj : Injective (fun s : StageOrd → Bool ↦ (⟨Φ s, hΦmem s⟩ :
      {x : XSet D | Agree lam x.val y})) := by
    intro s₁ s₂ hEq
    by_contra hne
    have hexDiff : ({ξ : StageOrd | s₁ ξ ≠ s₂ ξ}).Nonempty := by
      by_contra h
      exact hne (funext fun ξ ↦ by_contra fun hn ↦ h ⟨ξ, hn⟩)
    let ξ₀ := wellFounded_lt.min {ξ : StageOrd | s₁ ξ ≠ s₂ ξ} hexDiff
    have hξ₀ne : s₁ ξ₀ ≠ s₂ ξ₀ := wellFounded_lt.min_mem _ hexDiff
    have hagree : ∀ τ < ξ₀, s₁ τ = s₂ τ := fun τ hτ ↦
      by_contra fun h ↦ wellFounded_lt.not_lt_min _ h hτ
    have hstEq : branchRec D lam y s₁ ξ₀ = branchRec D lam y s₂ ξ₀ :=
      branchRec_loc D lam y s₁ s₂ ξ₀ hagree
    have hX := (branchRec_inv D hy ha s₁ ξ₀).2.1
    have hexS : ({α : StageOrd | (branchRec D lam y s₁ ξ₀).ord ≤ α ∧
        Agree (branchRec D lam y s₁ ξ₀).ord (splitPt D α)
          (branchRec D lam y s₁ ξ₀).pt}).Nonempty :=
      exists_split_above D hX.1 hX.2
    let α := wellFounded_lt.min {α | (branchRec D lam y s₁ ξ₀).ord ≤ α ∧
      Agree (branchRec D lam y s₁ ξ₀).ord (splitPt D α) (branchRec D lam y s₁ ξ₀).pt} hexS
    have hval1 : (Φ s₁).val α = boolToUnitI (s₁ ξ₀) := by
      have hag := hΦ s₁ (Order.succ ξ₀)
      rw [branchRec_covBy D lam y s₁ (Order.covBy_succ ξ₀)] at hag
      dsimp only [branchStep] at hag
      rw [dite_eq_left_of_eq_true (eq_true hX)] at hag
      simpa only [α, Function.update_self] using hag α (Order.lt_succ α)
    have hval2 : (Φ s₂).val α = boolToUnitI (s₂ ξ₀) := by
      have hag := hΦ s₂ (Order.succ ξ₀)
      rw [branchRec_covBy D lam y s₂ (Order.covBy_succ ξ₀), ← hstEq] at hag
      dsimp only [branchStep] at hag
      rw [dite_eq_left_of_eq_true (eq_true hX)] at hag
      simpa only [α, Function.update_self] using hag α (Order.lt_succ α)
    have hΦeq : (Φ s₁).val = (Φ s₂).val := congrArg (fun t ↦ t.val.val) hEq
    exact hξ₀ne (boolToUnitI_injective (hval1.symm.trans ((congrFun hΦeq α).trans hval2)))
  calc (2 : Cardinal.{0}) ^ ℵ₁
      = #(StageOrd → Bool) := by
        rw [Cardinal.mk_arrow, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool,
          cardinal_stageOrd]
    _ ≤ #{x : XSet D | Agree lam x.val y} := Cardinal.mk_le_of_injective hΦinj

/-! ### Hereditary separability, complete normality, and no convergent sequences -/

/-- `XSet D` is hereditarily separable. -/
private theorem hereditarilySeparableSpace_XSet (D : FedorchukData) :
    HereditarilySeparableSpace (XSet D) := ⟨fun A ↦ by
  classical
  by_contra hnotSep
  have hnextA : ∀ (ξ : StageOrd) (prev : ∀ η < ξ, A),
      ∃ a : A, a.val ∉ closure {y : XSet D | ∃ η, ∃ (_ : η < ξ), y = (prev η ‹_›).val} := by
    intro ξ prev
    by_contra hall
    push Not at hall
    let C : Set A := range fun η : Iio ξ ↦ prev η.val η.property
    have : Countable (Iio ξ) := (countable_Iio_stageOrd ξ).to_subtype
    have hCc : C.Countable := countable_range _
    have hCd : Dense C := by
      rw [dense_iff_inter_open]
      intro U hUo ⟨a, haU⟩
      rw [isOpen_induced_iff] at hUo
      rcases hUo with ⟨V, hVo, rfl⟩
      obtain ⟨y, hyV, η, hη, rfl⟩ := mem_closure_iff.1 (hall a) V hVo haU
      exact ⟨prev η hη, hyV, ⟨⟨η, hη⟩, rfl⟩⟩
    exact hnotSep ⟨⟨C, hCc, hCd⟩⟩
  let xA : StageOrd → A := wellFounded_lt.fix fun ξ prev ↦ Classical.choose (hnextA ξ prev)
  have hxA_left : ∀ ξ : StageOrd,
      (xA ξ).val ∉ closure {y : XSet D | ∃ η < ξ, y = (xA η).val} := fun ξ ↦ by
    have h1 := Classical.choose_spec (hnextA ξ (fun η _ ↦ xA η))
    have h2 : xA ξ = Classical.choose (hnextA ξ (fun η _ ↦ xA η)) :=
      wellFounded_lt.fix_eq _ ξ
    rw [← h2] at h1
    simpa only [exists_prop] using h1
  have hxA_inj : Injective (fun ξ ↦ (xA ξ).val.val) := by
    intro η₁ η₂ hEq
    rcases lt_trichotomy η₁ η₂ with hlt | rfl | hgt
    · exfalso
      apply hxA_left η₂
      apply subset_closure
      exact ⟨η₁, hlt, Subtype.ext hEq.symm⟩
    · rfl
    · exfalso
      apply hxA_left η₁
      apply subset_closure
      exact ⟨η₂, hgt, Subtype.ext hEq⟩
  have hf1 : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ U : Set (Iio β → UnitI), U ∈ countableBasis (Iio β → UnitI) →
        (∃ η : StageOrd, proj β (xA η).val.val ∈ U) →
        ∃ η < γ, proj β (xA η).val.val ∈ U := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    let B := countableBasis (Iio β → UnitI)
    let pick : B → StageOrd := fun U ↦
      if h : ∃ η : StageOrd, proj β (xA η).val.val ∈ U.val then Classical.choose h else ⊥
    have : Countable B := (countable_countableBasis (Iio β → UnitI)).to_subtype
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range pick)
    refine ⟨γ, fun U hUB hex ↦ ?_⟩
    refine ⟨pick ⟨U, hUB⟩, hγ (mem_range_self (⟨U, hUB⟩ : B)), ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    exact Classical.choose_spec hex
  have hf2 : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ η₁ < β, ∀ η₂ < β, η₁ ≠ η₂ →
        ∃ ξ < γ, (xA η₁).val.val ξ ≠ (xA η₂).val.val ξ := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    have hdiff : ∀ p : Iio β × Iio β, p.1.val ≠ p.2.val →
        ∃ ξ : StageOrd, (xA p.1.val).val.val ξ ≠ (xA p.2.val).val.val ξ := fun p h ↦
      by_contra fun hall ↦ by
        push Not at hall
        exact h (hxA_inj (funext hall))
    let pick : Iio β × Iio β → StageOrd := fun p ↦
      if h : p.1.val ≠ p.2.val then Classical.choose (hdiff p h) else ⊥
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range pick)
    refine ⟨γ, fun η₁ hη₁ η₂ hη₂ hne ↦ ?_⟩
    refine ⟨pick (⟨η₁, hη₁⟩, ⟨η₂, hη₂⟩), hγ (mem_range_self _), ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hne)]
    exact Classical.choose_spec (hdiff (⟨η₁, hη₁⟩, ⟨η₂, hη₂⟩) hne)
  have hf3 : ∀ β : StageOrd, ∃ γ : StageOrd,
      ∀ δ < β, ∀ η < β,
        (∃ ζ : StageOrd, ζ ≠ η ∧ Agree δ (xA ζ).val.val (xA η).val.val) →
        ∃ ζ < γ, ζ ≠ η ∧ Agree δ (xA ζ).val.val (xA η).val.val := by
    intro β
    have : Countable (Iio β) := (countable_Iio_stageOrd β).to_subtype
    let pick : Iio β × Iio β → StageOrd := fun p ↦
      if h : ∃ ζ : StageOrd, ζ ≠ p.2.val ∧
          Agree p.1.val (xA ζ).val.val (xA p.2.val).val.val then
        Classical.choose h
      else ⊥
    obtain ⟨γ, hγ⟩ := exists_bound_of_countable (countable_range pick)
    refine ⟨γ, fun δ hδ η hη hex ↦ ?_⟩
    refine ⟨pick (⟨δ, hδ⟩, ⟨η, hη⟩), hγ (mem_range_self _), ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true hex)]
    exact Classical.choose_spec hex
  choose f1 hf1 using hf1
  choose f2 hf2 using hf2
  choose f3 hf3 using hf3
  let K : Set StageOrd := {lam | ∀ β < lam, max (f1 β) (max (f2 β) (f3 β)) < lam}
  have hK : IsClub K :=
    IsClub.diag cof_stageOrd_ne_aleph0 fun β ↦ isClub_Ioi (max (f1 β) (max (f2 β) (f3 β)))
  obtain ⟨lam, hlamK, hlamlim, hdec0, _⟩ :=
    exists_stage_decode_pair D (fun η ↦ (xA η).val.val) (fun η ↦ (xA η).val.val) hK
  let C : Set (XSet D) := {z : XSet D | ∃ η < lam, z = (xA η).val}
  have hdecC : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdec0] at hzD
    obtain ⟨η, hη, hagree⟩ := hzD
    exact ⟨(xA η).val, ⟨η, hη, rfl⟩, hagree⟩
  have hyAcc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) (xA lam).val.val := by
    intro U hUo hUsat hyU
    obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hyU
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
    have : Countable (Iio δ) := (countable_Iio_stageOrd δ).to_subtype
    obtain ⟨B₀, hB₀, hmemB₀, hB₀sub⟩ :=
      (isBasis_countableBasis (Iio δ → UnitI)).exists_subset_of_mem_open
        (show proj δ (xA lam).val.val ∈ V from fun ξ ↦ (hu ξ.val ξ.property).2) hVo
    obtain ⟨η₀, hη₀f1, hη₀B₀⟩ := hf1 δ B₀ hB₀ ⟨lam, hmemB₀⟩
    have hη₀lam : η₀ < lam := hη₀f1.trans ((le_max_left _ _).trans_lt (hlamK δ hδlam))
    have hη₀U : (xA η₀).val.val ∈ U := by
      apply hIu
      intro ξ hξ
      exact hB₀sub hη₀B₀ ⟨ξ, hξ⟩
    have hη₀in : (xA η₀).val.val ∈ decodeSet D false lam ∩ XStage D lam := by
      refine ⟨?_, XSet_subset_XStage D lam (xA η₀).val.property⟩
      rw [hdec0]
      exact ⟨η₀, hη₀lam, agree_refl _ _⟩
    by_cases hne : ¬ Agree lam (xA η₀).val.val (xA lam).val.val
    · exact ⟨(xA η₀).val.val, ⟨hη₀U, hη₀in⟩, hne⟩
    · push Not at hne
      let β := Order.succ (max δ η₀)
      have hβlam : β < lam := hlamlim.succ_lt (max_lt hδlam hη₀lam)
      have hδβ : δ < β := Order.lt_succ_of_le (le_max_left _ _)
      have hη₀β : η₀ < β := Order.lt_succ_of_le (le_max_right _ _)
      obtain ⟨η₁, hη₁f3, hη₁ne, hη₁ag⟩ := hf3 β δ hδβ η₀ hη₀β
        ⟨lam, ne_of_gt hη₀lam, agree_mono hδlam.le (agree_symm hne)⟩
      have hη₁lam : η₁ < lam :=
        hη₁f3.trans (((le_max_right (f2 β) (f3 β)).trans
          (le_max_right (f1 β) _)).trans_lt (hlamK β hβlam))
      let β' := Order.succ (max η₀ η₁)
      have hβ'lam : β' < lam := hlamlim.succ_lt (max_lt hη₀lam hη₁lam)
      obtain ⟨ξ, hξf2, hξne⟩ := hf2 β' η₀ (Order.lt_succ_of_le (le_max_left _ _))
        η₁ (Order.lt_succ_of_le (le_max_right _ _)) hη₁ne.symm
      have hξlam : ξ < lam :=
        hξf2.trans (((le_max_left (f2 β') (f3 β')).trans
          (le_max_right (f1 β') _)).trans_lt (hlamK β' hβ'lam))
      have hη₁U : (xA η₁).val.val ∈ U := by
        apply hIu
        intro q hq
        have hqδ : q.val < δ :=
          Order.lt_succ_of_le (Finset.le_sup (f := Subtype.val) hq)
        rw [hη₁ag q.val hqδ]
        exact hB₀sub hη₀B₀ ⟨q, hq⟩
      have hη₁in : (xA η₁).val.val ∈ decodeSet D false lam ∩ XStage D lam := by
        refine ⟨?_, XSet_subset_XStage D lam (xA η₁).val.property⟩
        rw [hdec0]
        exact ⟨η₁, hη₁lam, agree_refl _ _⟩
      refine ⟨(xA η₁).val.val, ⟨hη₁U, hη₁in⟩, fun h ↦ hξne ?_⟩
      exact (hne ξ hξlam).trans (h ξ hξlam).symm
  have hcl := fiber_subset_closure_of_decode D hdecC
    (XSet_subset_XStage D lam (xA lam).val.property) hyAcc
  exact hxA_left lam (hcl (agree_refl lam (xA lam).val.val))⟩

/-- Helper for `completelyNormalSpace_XSet`. -/
private theorem disjoint_closure_proj_of_separated (D : FedorchukData)
    {A B C E : Set (XSet D)} {bC bE : Bool} {lam : StageOrd}
    (hAB : Disjoint (closure A) B) (hBA : Disjoint A (closure B))
    (hCA : C ⊆ A) (hEB : E ⊆ B) (hAcl : A ⊆ closure C) (hBcl : B ⊆ closure E)
    (hdecC : decodeSet D bC lam = {y : Ambient | ∃ c ∈ Subtype.val '' C, Agree lam y c})
    (hdecE : decodeSet D bE lam = {y : Ambient | ∃ e ∈ Subtype.val '' E, Agree lam y e})
    (hCEdisj_lam : ∀ c ∈ C, ∀ e ∈ E, ¬ Agree lam c.val e.val) :
    Disjoint (closure ((fun x : XSet D ↦ proj lam x.val) '' A))
      ((fun x : XSet D ↦ proj lam x.val) '' B) := by
  let π : XSet D → (Iio lam → UnitI) := fun x ↦ proj lam x.val
  have hπcont : Continuous π := (continuous_proj lam).comp continuous_subtypeVal
  have hdecC' : ∀ z ∈ decodeSet D bC lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdecC] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hdecE' : ∀ z ∈ decodeSet D bE lam ∩ XStage D lam, ∃ e ∈ E, Agree lam z e.val := by
    intro z ⟨hzD, _⟩
    rw [hdecE] at hzD
    rcases hzD with ⟨_, ⟨e, heE, rfl⟩, hag⟩
    exact ⟨e, heE, hag⟩
  have hnotAcc_mem : ∀ {S : Set (XSet D)} {bS : Bool}
      (_ : decodeSet D bS lam = {y : Ambient | ∃ s ∈ Subtype.val '' S, Agree lam y s})
      {x : XSet D}, π x ∈ closure (π '' S) →
      ¬ IsAccBelow lam (decodeSet D bS lam ∩ XStage D lam) x.val →
      ∃ s ∈ S, Agree lam s.val x.val := by
    intro S bS hdecS x hxCl hnotAcc
    unfold IsAccBelow at hnotAcc
    push Not at hnotAcc
    obtain ⟨U, hUo, hUsat, hxU, hno⟩ := hnotAcc
    obtain ⟨I, u, hu, hIu⟩ := exists_box_below hUo hUsat hxU
    let V : Set (Iio lam → UnitI) := {v | ∀ ξ ∈ I, v ξ ∈ u ξ}
    have hVo : IsOpen V := by
      have hEq : V = ⋂ ξ ∈ I, (fun v : Iio lam → UnitI ↦ v ξ) ⁻¹' (u ξ) := by
        ext v; simp [V]
      rw [hEq]
      exact isOpen_biInter_finset fun ξ hξ ↦ (hu ξ hξ).1.preimage (continuous_apply ξ)
    obtain ⟨_, hvV, ⟨s, hsS, rfl⟩⟩ := mem_closure_iff.1 hxCl V hVo (fun ξ hξ ↦ (hu ξ hξ).2)
    have hsU : s.val ∈ U := hIu hvV
    have hsIn : s.val ∈ decodeSet D bS lam ∩ XStage D lam := by
      refine ⟨?_, XSet_subset_XStage D lam s.property⟩
      rw [hdecS]
      exact ⟨s.val, ⟨s, hsS, rfl⟩, agree_refl _ _⟩
    exact ⟨s, hsS, hno s.val ⟨hsU, hsIn⟩⟩
  rw [disjoint_left]
  rintro q hqCl ⟨b, hbB, rfl⟩
  have hqClC : π b ∈ closure (π '' C) :=
    closure_minimal ((image_mono hAcl).trans (image_closure_subset_closure_image hπcont))
      isClosed_closure hqCl
  by_cases haccC : IsAccBelow lam (decodeSet D bC lam ∩ XStage D lam) b.val
  · have hbClC : b ∈ closure C :=
      fiber_subset_closure_of_decode D hdecC' (XSet_subset_XStage D lam b.property) haccC
        (agree_refl lam b.val)
    exact disjoint_left.1 hAB (closure_mono hCA hbClC) hbB
  · obtain ⟨c, hcC, hcb⟩ := hnotAcc_mem hdecC hqClC haccC
    have hqClE : π c ∈ closure (π '' E) := by
      have hEq : π c = π b := agree_iff_proj_eq.1 hcb
      rw [hEq]
      exact image_closure_subset_closure_image hπcont (mem_image_of_mem π (hBcl hbB))
    by_cases haccE : IsAccBelow lam (decodeSet D bE lam ∩ XStage D lam) c.val
    · have hcClE : c ∈ closure E :=
        fiber_subset_closure_of_decode D hdecE' (XSet_subset_XStage D lam c.property) haccE
          (agree_refl lam c.val)
      exact disjoint_left.1 hBA (hCA hcC) (closure_mono hEB hcClE)
    · obtain ⟨e, heE, hec⟩ := hnotAcc_mem hdecE hqClE haccE
      exact hCEdisj_lam c hcC e heE (agree_symm hec)

/-- `XSet D` is completely normal (`T₅*`). -/
private theorem completelyNormalSpace_XSet (D : FedorchukData) :
    CompletelyNormalSpace (XSet D) where
  completely_normal {A B} hAB hBA := by
    rw [← separatedNhds_iff_disjoint]
    by_cases hA : A = ∅
    · subst hA
      exact ⟨∅, Set.univ, isOpen_empty, isOpen_univ, Subset.rfl, subset_univ _, empty_disjoint _⟩
    by_cases hB : B = ∅
    · subst hB
      exact ⟨Set.univ, ∅, isOpen_univ, isOpen_empty, subset_univ _, Subset.rfl, disjoint_empty _⟩
    have hAne : A.Nonempty := Set.ne_empty_iff_nonempty.1 hA
    have hBne : B.Nonempty := Set.ne_empty_iff_nonempty.1 hB
    have hHS := hereditarilySeparableSpace_XSet D
    have : SeparableSpace A := hHS.out A
    have : SeparableSpace B := hHS.out B
    obtain ⟨Csub, hCsub_c, hCsub_d⟩ := exists_countable_dense A
    obtain ⟨Dsub, hDsub_c, hDsub_d⟩ := exists_countable_dense B
    let C : Set (XSet D) := Subtype.val '' Csub
    let E : Set (XSet D) := Subtype.val '' Dsub
    have hCA : C ⊆ A := Subtype.coe_image_subset A Csub
    have hEB : E ⊆ B := Subtype.coe_image_subset B Dsub
    have hCc : C.Countable := hCsub_c.image _
    have hEc : E.Countable := hDsub_c.image _
    have hAcl : A ⊆ closure C := fun a ha ↦ by
      have : (⟨a, ha⟩ : A) ∈ closure Csub := by rw [hCsub_d.closure_eq]; trivial
      exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ this)
    have hBcl : B ⊆ closure E := fun b hb ↦ by
      have : (⟨b, hb⟩ : B) ∈ closure Dsub := by rw [hDsub_d.closure_eq]; trivial
      exact image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ this)
    have hCne : C.Nonempty := by
      by_contra h
      have hCe : C = ∅ := not_nonempty_iff_eq_empty.1 h
      obtain ⟨a, ha⟩ := hAne
      have := hAcl ha
      rw [hCe, closure_empty] at this
      exact this
    have hEne : E.Nonempty := by
      by_contra h
      have hEe : E = ∅ := not_nonempty_iff_eq_empty.1 h
      obtain ⟨b, hb⟩ := hBne
      have := hBcl hb
      rw [hEe, closure_empty] at this
      exact this
    have hCEdisj : Disjoint C E := (hAB.mono_left subset_closure).mono hCA hEB
    have hsepCoord : ∀ p : C × E, ∃ ξ : StageOrd, p.1.val.val ξ ≠ p.2.val.val ξ := fun p ↦ by
      by_contra hall
      push Not at hall
      have heq : p.1.val = p.2.val := Subtype.ext (funext hall)
      exact disjoint_left.1 hCEdisj p.1.property (heq ▸ p.2.property)
    choose sepCoord hsepCoord using hsepCoord
    have : Countable C := hCc.to_subtype
    have : Countable E := hEc.to_subtype
    obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepCoord)
    obtain ⟨lam, hlamgt, hdecC, hdecE⟩ := exists_stage_decode_countable_pair D
      (hCc.image Subtype.val) (hCne.image Subtype.val)
      (hEc.image Subtype.val) (hEne.image Subtype.val) μ
    have hCEdisj_lam : ∀ c ∈ C, ∀ e ∈ E, ¬ Agree lam c.val e.val := by
      intro c hc e he hag
      let ξ := sepCoord (⟨c, hc⟩, ⟨e, he⟩)
      have hξlam : ξ < lam := (hμ (mem_range_self _)).trans hlamgt
      exact hsepCoord (⟨c, hc⟩, ⟨e, he⟩) (hag ξ hξlam)
    let π : XSet D → (Iio lam → UnitI) := fun x ↦ proj lam x.val
    have hπcont : Continuous π := (continuous_proj lam).comp continuous_subtypeVal
    have hsep1 : Disjoint (closure (π '' A)) (π '' B) :=
      disjoint_closure_proj_of_separated D hAB hBA hCA hEB hAcl hBcl hdecC hdecE hCEdisj_lam
    have hsep2 : Disjoint (π '' A) (closure (π '' B)) :=
      (disjoint_closure_proj_of_separated D hBA.symm hAB.symm hEB hCA hBcl hAcl hdecE hdecC
        fun e he c hc hag ↦ hCEdisj_lam c hc e he (agree_symm hag)).symm
    have : Countable (Iio lam) := (countable_Iio_stageOrd lam).to_subtype
    let _ : MetrizableSpace (Iio lam → UnitI) :=
      TopologicalSpace.metrizableSpace_of_t3_secondCountable (Iio lam → UnitI)
    have hsep := separatedNhds_iff_disjoint.2
      (CompletelyNormalSpace.completely_normal hsep1 hsep2)
    obtain ⟨U₀, V₀, hU₀, hV₀, hAU₀, hBV₀, hUV₀⟩ := hsep
    exact ⟨π ⁻¹' U₀, π ⁻¹' V₀, hU₀.preimage hπcont, hV₀.preimage hπcont,
      fun a ha ↦ hAU₀ (mem_image_of_mem π ha),
      fun b hb ↦ hBV₀ (mem_image_of_mem π hb),
      hUV₀.preimage π⟩

/-- `XSet D` has no nontrivial convergent sequence: the closure of any countably infinite subset
contains a full fibre of cardinality at least `2 ^ ℵ₁`. -/
private theorem not_hasNontrivialConvergentSequence_XSet (D : FedorchukData)
    (hd : D.freeze = false) :
    ¬ HasNontrivialConvergentSequence (XSet D) := by
  rintro ⟨f, x, hfinj, htend⟩
  let C : Set (XSet D) := range f \ {x}
  have hCc : C.Countable := (countable_range f).mono sdiff_subset
  have hCinf : C.Infinite := (infinite_range_of_injective hfinj).sdiff (finite_singleton x)
  have hCne : C.Nonempty := hCinf.nonempty
  have hsepX : ∀ c : C, ∃ ξ : StageOrd, c.val.val ξ ≠ x.val ξ := fun c ↦ by
    by_contra hall
    push Not at hall
    exact c.property.2 (Subtype.ext (funext hall))
  choose sepX hsepX using hsepX
  have : Countable C := hCc.to_subtype
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepX)
  obtain ⟨lam, hlamgt, hdecC, _⟩ := exists_stage_decode_countable_pair D
    (hCc.image Subtype.val) (hCne.image Subtype.val)
    (hCc.image Subtype.val) (hCne.image Subtype.val) μ
  have hdecC' : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdecC] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hxneC : ∀ c ∈ C, ¬ Agree lam c.val x.val := fun c hc hag ↦
    hsepX ⟨c, hc⟩ (hag (sepX ⟨c, hc⟩) ((hμ (mem_range_self _)).trans hlamgt))
  have hxAcc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) x.val := by
    intro U hUo _ hxU
    have hUsub : Subtype.val ⁻¹' U ∈ 𝓝 x := (hUo.preimage continuous_subtypeVal).mem_nhds hxU
    obtain ⟨N, hN⟩ := eventually_atTop.1 (htend hUsub)
    have hexn : ∃ n ≥ N, f n ≠ x := by
      by_cases h1 : f N = x
      · exact ⟨N + 1, Nat.le_succ N, fun h2 ↦ Nat.succ_ne_self N (hfinj (h2.trans h1.symm))⟩
      · exact ⟨N, le_rfl, h1⟩
    obtain ⟨n, hnN, hnNe⟩ := hexn
    have hfnC : f n ∈ C := ⟨⟨n, rfl⟩, hnNe⟩
    refine ⟨(f n).val, ⟨hN n hnN, ?_, XSet_subset_XStage D lam (f n).property⟩, hxneC (f n) hfnC⟩
    rw [hdecC]
    exact ⟨(f n).val, ⟨f n, hfnC, rfl⟩, agree_refl _ _⟩
  have hfib_sub : {z : XSet D | Agree lam z.val x.val} ⊆ closure C :=
    fiber_subset_closure_of_decode D hdecC' (XSet_subset_XStage D lam x.property) hxAcc
  have hcl_sub : closure C ⊆ insert x (range f) := by
    refine closure_minimal (sdiff_subset.trans (subset_insert x (range f))) ?_
    rw [← isOpen_compl_iff, isOpen_iff_forall_mem_open]
    intro z hz
    have hzx : z ≠ x := fun h ↦ hz (Or.inl h)
    obtain ⟨U, V, hUo, hVo, hzU, hxV, hUV⟩ := t2_separation hzx
    obtain ⟨N, hN⟩ := eventually_atTop.1 (htend (hVo.mem_nhds hxV))
    let F : Set (XSet D) := f '' {n : ℕ | n < N}
    have hFc : IsClosed F := ((finite_lt_nat N).image f).isClosed
    have hzF : z ∉ F := fun ⟨n, _, hfn⟩ ↦ hz (Or.inr ⟨n, hfn⟩)
    refine ⟨U \ F, ?_, hUo.sdiff hFc, hzU, hzF⟩
    intro w ⟨hwU, hwF⟩ hwIn
    rcases hwIn with rfl | ⟨n, rfl⟩
    · exact disjoint_left.1 hUV hwU hxV
    · rcases lt_or_ge n N with hlt | hge
      · exact hwF ⟨n, hlt, rfl⟩
      · exact disjoint_left.1 hUV hwU (hN n hge)
  have hfib_cnt : ({z : XSet D | Agree lam z.val x.val}).Countable :=
    ((countable_range f).insert x).mono (hfib_sub.trans hcl_sub)
  have hle : (2 : Cardinal.{0}) ^ ℵ₁ ≤ ℵ₀ :=
    (two_pow_aleph_one_le_mk_fiber D (XSet_subset_XStage D lam x.property)
      (by simp [Live, hd])).trans
      (Cardinal.mk_le_aleph0_iff.2 hfib_cnt.to_subtype)
  have hlt : (ℵ₀ : Cardinal.{0}) < 2 ^ ℵ₁ :=
    Cardinal.aleph0_lt_aleph_one.trans (Cardinal.cantor ℵ₁)
  exact hlt.not_ge hle

/-! ### Connected Fedorchuk compactum (`Type 0`) and all 28 Compact Hausdorff properties -/

/-- Each fibre has an extension which no later splitting can touch. -/
private theorem terminal_extension (D : FedorchukData) (hd : D.freeze = true)
    (lam : StageOrd) (x : XSet D) :
    ∃ y : XSet D, Agree lam y.val x.val ∧
      ∃ μ : StageOrd, ¬ ∃ α ≥ μ, Agree μ (splitPt D α) y.val := by
  by_cases h : ∃ α ≥ lam, Agree lam (splitPt D α) x.val
  · obtain ⟨α, hα, ha⟩ := h
    let z := Function.update (splitPt D α) α terminal
    have hz : Agree α z (splitPt D α) := fun β hb ↦ Function.update_of_ne hb.ne _ _
    have hzX : z ∈ XStage D (Order.succ α) := by
      intro β hb
      rcases eq_or_lt_of_le (Order.le_of_lt_succ hb) with rfl | hlt
      · exact Or.inl hz
      exact (satBelow_XStage D α hz).2 (splitPt_mem D α) β hlt
    obtain ⟨y, hy, hag⟩ := XSet_surj D _ hzX
    refine ⟨⟨y, hy⟩, agree_trans (agree_mono hα
      (agree_trans (agree_mono (Order.lt_succ α).le hag) hz)) ha, Order.succ α, ?_⟩
    rintro ⟨β, hβ, hb⟩
    have he := agree_trans hb hag
    apply split_live D β hd α ((Order.lt_succ α).trans_le hβ)
      (agree_trans (agree_mono (Order.lt_succ α).le he) hz)
    exact (he α (Order.lt_succ α)).trans (Function.update_self _ _ _)
  exact ⟨x, agree_refl _ _, lam, h⟩

private theorem seqCompact_XSet (D : FedorchukData) (hd : D.freeze = true) :
    SeqCompactSpace (XSet D) := by
  classical
  have : CompactSpace (XSet D) := isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact
  apply isSeqCompact_univ_iff.mp
  intro f _
  obtain ⟨x, _, hx⟩ := isCompact_univ.exists_mapClusterPt_of_frequently
    (show ∃ᶠ n in atTop, f n ∈ univ from Frequently.of_forall fun _ ↦ trivial)
  by_cases hf : ∃ᶠ n in atTop, f n = x
  · obtain ⟨φ, hφ, he⟩ := extraction_of_frequently_atTop hf
    exact ⟨x, trivial, φ, hφ, tendsto_const_nhds.congr (fun n ↦ (he n).symm)⟩
  have hne := not_frequently.mp hf
  let C : Set (XSet D) := range f \ {x}
  have hCc : C.Countable := (countable_range f).mono sdiff_subset
  obtain ⟨n, hn⟩ := hne.exists
  have hCne : C.Nonempty := ⟨f n, mem_range_self _, hn⟩
  have hsepX : ∀ c : C, ∃ ξ : StageOrd, c.val.val ξ ≠ x.val ξ := fun c ↦ by
    by_contra hall
    push Not at hall
    exact c.property.2 (Subtype.ext (funext hall))
  choose sepX hsepX using hsepX
  have : Countable C := hCc.to_subtype
  obtain ⟨μ, hμ⟩ := exists_bound_of_countable (countable_range sepX)
  obtain ⟨lam, hlamgt, hdecC, _⟩ := exists_stage_decode_countable_pair D
    (hCc.image Subtype.val) (hCne.image Subtype.val)
    (hCc.image Subtype.val) (hCne.image Subtype.val) μ
  have hdecC' : ∀ z ∈ decodeSet D false lam ∩ XStage D lam, ∃ c ∈ C, Agree lam z c.val := by
    intro z ⟨hzD, _⟩
    rw [hdecC] at hzD
    rcases hzD with ⟨_, ⟨c, hcC, rfl⟩, hag⟩
    exact ⟨c, hcC, hag⟩
  have hxneC : ∀ c ∈ C, ¬ Agree lam c.val x.val := fun c hc hag ↦
    hsepX ⟨c, hc⟩ (hag (sepX ⟨c, hc⟩) ((hμ (mem_range_self _)).trans hlamgt))
  have hxAcc : IsAccBelow lam (decodeSet D false lam ∩ XStage D lam) x.val := by
    intro U hUo _ hxU
    have hUsub : Subtype.val ⁻¹' U ∈ 𝓝 x := (hUo.preimage continuous_subtypeVal).mem_nhds hxU
    obtain ⟨m, hm, hmx⟩ := ((mapClusterPt_iff_frequently.mp hx _ hUsub).and_eventually hne).exists
    refine ⟨(f m).val, ⟨hm, ?_, XSet_subset_XStage D lam (f m).property⟩,
      hxneC (f m) ⟨mem_range_self _, hmx⟩⟩
    rw [hdecC]
    exact ⟨(f m).val, ⟨f m, ⟨mem_range_self _, hmx⟩, rfl⟩, agree_refl _ _⟩
  obtain ⟨y, hag, ν, hns⟩ := terminal_extension D hd lam x
  have hy : y ∈ closure C :=
    fiber_subset_closure_of_decode D hdecC' (XSet_subset_XStage D lam x.property) hxAcc hag
  have hycl : MapClusterPt y atTop f := by
    apply mapClusterPt_iff_frequently.mpr
    intro U hU
    apply frequently_atTop.mpr
    intro N
    have hf : y ∉ C ∩ (f '' Iio N) := fun h ↦ hxneC y h.1 hag
    have ho := ((finite_Iio N).image f).inter_of_right C
    obtain ⟨z, ⟨hz, hz'⟩, hc⟩ := mem_closure_iff_nhds.mp hy _
      (inter_mem hU (ho.isClosed.isOpen_compl.mem_nhds hf))
    obtain ⟨m, rfl⟩ := hc.1
    exact ⟨m, le_of_not_gt fun h ↦ hz' ⟨hc, m, h, rfl⟩, hz⟩
  let π : XSet D → (Iio ν → UnitI) := fun z ↦ proj ν z.val
  have hp : Continuous π := (continuous_proj ν).comp continuous_subtypeVal
  let : Countable (Iio ν) := (countable_Iio_stageOrd ν).to_subtype
  obtain ⟨φ, hφ, ht⟩ := (hycl.continuousAt_comp hp.continuousAt).tendsto_subseq
  refine ⟨y, trivial, φ, hφ, ?_⟩
  apply tendsto_nhds.mpr
  intro U hU hyU
  have ho := (hp.isClosedMap _ hU.isClosed_compl).isOpen_compl
  have hm : π y ∈ (π '' Uᶜ)ᶜ := by
    rintro ⟨z, hz, he⟩
    exact hz ((eq_of_no_split D (agree_iff_proj_eq.mpr he) hns).symm ▸ hyU)
  filter_upwards [ht (ho.mem_nhds hm)] with m h
  exact by_contra fun hn ↦ h ⟨_, hn, rfl⟩

/-- Fixed `FedorchukData` extracted from `Diamond`. -/
private def chosenData (h : Diamond) : FedorchukData :=
  { Classical.choice (exists_fedorchukData h) with freeze := false }

/-- Connected Fedorchuk compactum (`Type 0`), defined under `OrdinalCombinatorics.Diamond` as a
closed connected subspace of `OrdinalCombinatorics.OmegaOne → [0, 1]`. -/
def Space (h : Diamond) : Type := XSet (chosenData h)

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

/-- `Space h` has cardinality at least `2 ^ 𝔠`. -/
theorem two_pow_continuum_le_cardinal {h : Diamond} :
    (2 : Cardinal.{0}) ^ 𝔠 ≤ #(Space h) := by
  have hCH : 𝔠 = ℵ₁ := Diamond.continuum_hypothesis h
  have h0 : (fun _ ↦ (0 : UnitI) : Ambient) ∈ XStage (chosenData h) ⊥ :=
    fun β hβ ↦ (not_lt_bot hβ).elim
  rw [hCH]
  exact (two_pow_aleph_one_le_mk_fiber (chosenData h) h0
    (fun _ _ hb ↦ (not_lt_bot hb).elim)).trans (Cardinal.mk_subtype_le _)

/-- `Space h` does not have cardinality at most `𝔠` (property 3: false). -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  (Cardinal.cantor 𝔠).not_ge (two_pow_continuum_le_cardinal.trans hle)

/-- `Space h` is uncountable (property 2: `countable` = false). -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite (property 1: `finite` = false). -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) := by
  by_contra hne
  have : IsEmpty (Space h) := not_nonempty_iff.1 hne
  exact not_finite (h := h) inferInstance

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

/-- `Space h` is not zero-dimensional (property 21: false). -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ ZeroDimensionalSpace (Space h) := by
  intro _
  obtain ⟨x, y, hxy⟩ := exists_pair_ne (Space h)
  obtain ⟨U, hUclop, hxU, hUsub⟩ := exists_isClopen_mem_of_isOpen isOpen_compl_singleton hxy
  exact hUsub (hUclop.eq_univ ⟨x, hxU⟩ ▸ mem_univ y) rfl

/-- `Space h` is separable (property 6). -/
theorem separableSpace {h : Diamond} : SeparableSpace (Space h) :=
  CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` satisfies the countable chain condition (property 7). -/
theorem ccc {h : Diamond} :
    ∀ S : Set (Set (Space h)),
      (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  have := separableSpace (h := h)
  countableChainCondition_of_separableSpace

/-- `Space h` has weight at most `𝔠` (property 4). -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := separableSpace (h := h)
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- `Space h` has countable tightness (property 11). -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  CompactHausdorff.hereditarilySeparable_countablyTight

/-- `Space h` has no nontrivial convergent sequence (property 14: false). -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_XSet (chosenData h) rfl

/-- `Space h` is not sequentially compact (property 13: false). -/
theorem not_seqCompactSpace {h : Diamond} : ¬ SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h)))

/-- `Space h` is not sequential (property 10: false). -/
theorem not_sequentialSpace {h : Diamond} : ¬ SequentialSpace (Space h) := by
  intro _
  have : SequentiallyDiscreteSpace (Space h) :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      not_hasNontrivialConvergentSequence
  have hdisc : DiscreteTopology (Space h) := by
    rw [discreteTopology_iff_forall_isClosed]
    intro S
    refine IsSeqClosed.isClosed fun u x hu htend ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x htend)
    exact hN N le_rfl ▸ hu N
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x : Space h ↦ ({x} : Set (Space h)))
    (fun _ ↦ isOpen_discrete _)
    (fun x _ ↦ mem_iUnion.2 ⟨x, rfl⟩)
  have hfin : (Set.univ : Set (Space h)).Finite :=
    (s.finite_toSet.biUnion fun x _ ↦ finite_singleton x).subset hs
  exact not_finite (h := h) (Set.finite_univ_iff.1 hfin)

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
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := by
  intro _
  have := countablyTightSpace (h := h)
  exact CompactHausdorff.containsBetaNat_not_countablyTight this

/-- `Space h` is not perfectly normal (property 16: false). -/
theorem not_perfectlyNormalSpace {h : Diamond} : ¬ PerfectlyNormalSpace (Space h) := fun _ ↦
  not_firstCountableTopology (h := h)
    firstCountableTopology_of_countablyCompactSpace_of_perfectlyNormalSpace

/-- `Space h` is not hereditarily paracompact (property 17: false). -/
theorem not_hereditarilyParacompactSpace {h : Diamond} :
    ¬ HereditarilyParacompactSpace (Space h) := fun _ ↦
  not_perfectlyNormalSpace (h := h)
    (CompactHausdorff.hereditarilyParacompact_ccc_normal_t1_perfectlyNormal (ccc (h := h)))

/-- `Space h` is not scattered (property 20: false). -/
theorem not_scatteredSpace {h : Diamond} : ¬ ScatteredSpace (Space h) := fun _ ↦
  not_seqCompactSpace (h := h) CompactHausdorff.compact_t2_scattered_seqCompact

/-- `Space h` is not an F-space (property 23: false). -/
theorem not_fSpace {h : Diamond} : ¬ FSpace (Space h) := fun _ ↦
  not_containsBetaNat (h := h)
    (CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat (not_finite (h := h)))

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

/-- Under diamond, reserving one terminal point in each new interval fibre gives
a large hereditarily separable sequentially compact space. -/
theorem exists_large_seqCompact (h : Diamond) :
    ∃ (X : Type) (_ : TopologicalSpace X), CompactSpace X ∧ T2Space X ∧
      PreconnectedSpace X ∧ HereditarilySeparableSpace X ∧ CompletelyNormalSpace X ∧
      SeqCompactSpace X ∧ ¬ #X ≤ 𝔠 := by
  let D : FedorchukData := { chosenData h with freeze := true }
  refine ⟨XSet D, inferInstance, isCompact_iff_compactSpace.mp (isClosed_XSet D).isCompact,
    inferInstance, Subtype.preconnectedSpace (isPreconnected_XSet D),
    hereditarilySeparableSpace_XSet D,
    completelyNormalSpace_XSet D, seqCompact_XSet D rfl, ?_⟩
  have h0 : (fun _ ↦ 0 : Ambient) ∈ XStage D ⊥ :=
    fun β hβ ↦ (not_lt_bot hβ).elim
  have hbig : (2 : Cardinal.{0}) ^ ℵ₁ ≤ #(XSet D) :=
    (two_pow_aleph_one_le_mk_fiber D h0 (fun _ _ hb ↦ (not_lt_bot hb).elim)).trans
      (Cardinal.mk_subtype_le _)
  rw [Diamond.continuum_hypothesis h]
  exact fun he ↦ (Cardinal.cantor ℵ₁).not_ge (hbig.trans he)

end TopologyByExample.ConnectedFedorchuk

/-! ### Efimov diversity via full and partial Alexandroff duplicates -/

namespace TopologyByExample.EfimovDiversity

open AlexandroffDuplicate

/-- The inner inclusion `Y → AlexandroffDuplicate Y` is a topological embedding. -/
theorem isEmbedding_inner {Y : Type*} [TopologicalSpace Y] :
    IsEmbedding (AlexandroffDuplicate.inner : Y → AlexandroffDuplicate Y) := by
  refine ⟨⟨?_⟩, fun _ _ h ↦ inner_inj.1 h⟩
  refine le_antisymm continuous_inner.le_induced ?_
  intro U hU
  exact ⟨fst ⁻¹' U, isOpen_fst_preimage hU, rfl⟩

/-- The Alexandroff duplicate of a countably tight `T₁` space is countably tight. -/
theorem countablyTightSpace_alexandroffDuplicate {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    [hct : CountablyTightSpace Y] : CountablyTightSpace (AlexandroffDuplicate Y) where
  out A p hp := by
    induction p using AlexandroffDuplicate.induction with
    | outer y =>
      have hyA : outer y ∈ A := by
        obtain ⟨q, hqO, hqA⟩ := mem_closure_iff.1 hp {outer y} (isOpen_singleton_outer y) rfl
        rw [mem_singleton_iff.1 hqO] at hqA
        exact hqA
      exact ⟨{outer y}, singleton_subset_iff.2 hyA, countable_singleton _, subset_closure rfl⟩
    | inner y =>
      by_cases hyA : AlexandroffDuplicate.inner y ∈ A
      · exact ⟨{AlexandroffDuplicate.inner y}, singleton_subset_iff.2 hyA,
          countable_singleton _, subset_closure rfl⟩
      · let A' : Set (AlexandroffDuplicate Y) := A \ {outer y}
        let B : Set Y := fst '' A'
        have hyB : y ∈ closure B := by
          rw [mem_closure_iff]
          intro U hUo hyU
          let O : Set (AlexandroffDuplicate Y) := fst ⁻¹' U ∩ {outer y}ᶜ
          have hOo : IsOpen O := (isOpen_fst_preimage hUo).inter (isOpen_compl_singleton_outer y)
          obtain ⟨q, ⟨hqU, hqne⟩, hqA⟩ := mem_closure_iff.1 hp O hOo ⟨hyU, inner_ne_outer y y⟩
          exact ⟨fst q, hqU, q, ⟨hqA, hqne⟩, rfl⟩
        obtain ⟨B₀, hB₀sub, hB₀cnt, hyB₀⟩ := hct.out B y hyB
        have hpick : ∀ b : B₀, ∃ q ∈ A', fst q = b.val := fun b ↦ hB₀sub b.property
        choose qf hqfA' hqffst using hpick
        let C : Set (AlexandroffDuplicate Y) := range qf
        have : Countable B₀ := hB₀cnt.to_subtype
        refine ⟨C, ?_, countable_range qf, ?_⟩
        · rintro _ ⟨b, rfl⟩
          exact (hqfA' b).1
        · rw [mem_closure_iff]
          intro O hOo hyO
          obtain ⟨W, hW, hWO⟩ := mem_nhds_inner_iff.1 (hOo.mem_nhds hyO)
          obtain ⟨U, hUW, hUo, hyU⟩ := mem_nhds_iff.1 hW
          obtain ⟨b, hbU, hbB₀⟩ := mem_closure_iff.1 hyB₀ U hUo hyU
          refine ⟨qf ⟨b, hbB₀⟩, hWO _ ?_ (hqfA' ⟨b, hbB₀⟩).2, mem_range_self _⟩
          rw [hqffst ⟨b, hbB₀⟩]
          exact hUW hbU

/-- The Alexandroff duplicate of a space with no nontrivial convergent sequence has no nontrivial
convergent sequence. -/
theorem not_hasNontrivialConvergentSequence_alexandroffDuplicate {Y : Type*} [TopologicalSpace Y]
    (hY : ¬ HasNontrivialConvergentSequence Y) :
    ¬ HasNontrivialConvergentSequence (AlexandroffDuplicate Y) := by
  rintro ⟨f, p, hfinj, htend⟩
  let g : ℕ → Y := fun n ↦ fst (f n)
  have hgtend : Tendsto g atTop (𝓝 (fst p)) :=
    (AlexandroffDuplicate.continuous_fst.continuousAt.tendsto).comp htend
  have hfibFin : ∀ y : Y, {k : ℕ | g k = y}.Finite := by
    intro y
    have hsub : {k : ℕ | g k = y} ⊆
        f ⁻¹' ({AlexandroffDuplicate.inner y, outer y} : Set (AlexandroffDuplicate Y)) := by
      intro k hk
      change f k ∈ ({AlexandroffDuplicate.inner y, outer y} : Set (AlexandroffDuplicate Y))
      have hfk : fst (f k) = y := hk
      cases hf : f k with
      | mk z b =>
        have hz : z = y := by
          rw [hf] at hfk
          exact hfk
        subst hz
        cases b
        · exact Or.inl rfl
        · exact Or.inr rfl
    exact (((finite_singleton (AlexandroffDuplicate.inner y)).union
      (finite_singleton (outer y))).preimage hfinj.injOn).subset hsub
  have hexNext : ∀ (m : ℕ) (S : Finset ℕ), ∃ k : ℕ, m < k ∧ ∀ j ∈ S, g k ≠ g j := by
    intro m S
    let bad : Set ℕ := Set.Iic m ∪ ⋃ j ∈ S, {k : ℕ | g k = g j}
    have hbadFin : bad.Finite :=
      (finite_Iic m).union (S.finite_toSet.biUnion fun j _ ↦ hfibFin (g j))
    obtain ⟨k, hk⟩ := hbadFin.infinite_compl.nonempty
    refine ⟨k, not_le.1 fun hle ↦ hk (Or.inl hle), fun j hj hEq ↦
      hk (Or.inr (mem_biUnion hj hEq))⟩
  let nextIdx : (m : ℕ) → (Finset ℕ) → ℕ := fun m S ↦ Classical.choose (hexNext m S)
  let seqRec : ℕ → ℕ × Finset ℕ :=
    Nat.rec (0, {0}) fun _ prev ↦
      let k := nextIdx prev.1 prev.2
      (k, insert k prev.2)
  let φ : ℕ → ℕ := fun n ↦ (seqRec n).1
  have hφ_mem : ∀ n : ℕ, ∀ j ≤ n, φ j ∈ (seqRec n).2 := by
    intro n
    induction n with
    | zero =>
      intro j hj
      have hj0 : j = 0 := Nat.eq_zero_of_le_zero hj
      subst hj0
      exact Finset.mem_singleton_self 0
    | succ n ih =>
      intro j hj
      rcases eq_or_lt_of_le hj with rfl | hlt
      · exact Finset.mem_insert_self _ _
      · exact Finset.mem_insert_of_mem (ih j (Nat.lt_succ_iff.1 hlt))
  have hφ_step : ∀ n : ℕ, φ n < φ (n + 1) ∧ ∀ j ≤ n, g (φ (n + 1)) ≠ g (φ j) := fun n ↦ by
    have hspec := Classical.choose_spec (hexNext (seqRec n).1 (seqRec n).2)
    exact ⟨hspec.1, fun j hj ↦ hspec.2 (φ j) (hφ_mem n j hj)⟩
  have hφ_strict : StrictMono φ := strictMono_nat_of_lt_succ fun n ↦ (hφ_step n).1
  have hgφ_inj : Injective (g ∘ φ) := by
    intro i j hEq
    rcases lt_trichotomy i j with hlt | rfl | hgt
    · obtain ⟨n, rfl⟩ : ∃ n, j = n + 1 := ⟨j - 1, by omega⟩
      exact ((hφ_step n).2 i (Nat.lt_succ_iff.1 hlt) hEq.symm).elim
    · rfl
    · obtain ⟨n, rfl⟩ : ∃ n, i = n + 1 := ⟨i - 1, by omega⟩
      exact ((hφ_step n).2 j (Nat.lt_succ_iff.1 hgt) hEq).elim
  exact hY ⟨g ∘ φ, fst p, hgφ_inj, hgtend.comp hφ_strict.tendsto_atTop⟩

/-- If `Y` has cardinality strictly greater than `𝔠`, its Alexandroff duplicate does not have
weight at most `𝔠` (it has `#Y` isolated outer singletons). -/
theorem not_weightAtMostContinuum_alexandroffDuplicate {Y : Type} [TopologicalSpace Y]
    (hcard : ¬ #Y ≤ 𝔠) : ¬ WeightAtMostContinuum (AlexandroffDuplicate Y) := by
  rintro ⟨ℬ, hℬbasis, hℬcard⟩
  have hmem : ∀ y : Y, ({outer y} : Set (AlexandroffDuplicate Y)) ∈ ℬ := by
    intro y
    obtain ⟨U, hUℬ, hyU, hUsub⟩ :=
      hℬbasis.exists_subset_of_mem_open (mem_singleton (outer y)) (isOpen_singleton_outer y)
    have hEq : U = {outer y} := subset_antisymm hUsub (singleton_subset_iff.2 hyU)
    rwa [← hEq]
  have hinj : Injective (fun y : Y ↦ (⟨{outer y}, hmem y⟩ : ℬ)) := fun y₁ y₂ h ↦
    outer_inj.1 (singleton_eq_singleton_iff.1 (congrArg Subtype.val h))
  exact hcard ((Cardinal.mk_le_of_injective hinj).trans hℬcard)

/-- The Alexandroff duplicate of a zero-dimensional `T₁` space is zero-dimensional. -/
theorem zeroDimensionalSpace_alexandroffDuplicate {Y : Type*} [TopologicalSpace Y] [T1Space Y]
    [ZeroDimensionalSpace Y] : ZeroDimensionalSpace (AlexandroffDuplicate Y) := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis
    (u := {U : Set (AlexandroffDuplicate Y) | IsClopen U}) (fun _ h ↦ h) ?_
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) ?_
  intro p O hpO hOo
  induction p using AlexandroffDuplicate.induction with
  | outer y =>
    exact ⟨{outer y}, isClopen_singleton_outer y, rfl, singleton_subset_iff.2 hpO⟩
  | inner y =>
    obtain ⟨W, hW, hWO⟩ := mem_nhds_inner_iff.1 (hOo.mem_nhds hpO)
    obtain ⟨U, hUW, hUo, hyU⟩ := mem_nhds_iff.1 hW
    obtain ⟨C, hCclop, hyC, hCU⟩ := exists_isClopen_mem_of_isOpen hUo hyU
    refine ⟨fst ⁻¹' C ∩ {outer y}ᶜ,
      (hCclop.preimage continuous_fst).inter (isClopen_singleton_outer y).compl,
      ⟨hyC, inner_ne_outer y y⟩, fun q ⟨hqC, hqne⟩ ↦ hWO q (hUW (hCU hqC)) hqne⟩

/-- If `Y` is not zero-dimensional, neither is `AlexandroffDuplicate Y`. -/
theorem not_zeroDimensionalSpace_alexandroffDuplicate {Y : Type*} [TopologicalSpace Y]
    (hY : ¬ ZeroDimensionalSpace Y) : ¬ ZeroDimensionalSpace (AlexandroffDuplicate Y) := fun _ ↦
  hY (zeroDimensionalSpace_of_isInducing isEmbedding_inner.isInducing)

/-- The partial Alexandroff duplicate of `Y` over a subset `S ⊆ Y`, realized as the closed subspace
`(Y × {false}) ∪ (S × {true})` of `AlexandroffDuplicate Y`. -/
abbrev PartialDuplicate (Y : Type) (S : Set Y) : Type :=
  {p : AlexandroffDuplicate Y | p.2 = false ∨ p.1 ∈ S}

/-- The underlying set of `PartialDuplicate Y S` is closed in `AlexandroffDuplicate Y`. -/
theorem isClosed_partialDuplicateSet {Y : Type} [TopologicalSpace Y] (S : Set Y) :
    IsClosed {p : AlexandroffDuplicate Y | p.2 = false ∨ p.1 ∈ S} := by
  rw [← isOpen_compl_iff]
  have hEq : ({p : AlexandroffDuplicate Y | p.2 = false ∨ p.1 ∈ S})ᶜ =
      ⋃ y ∈ Sᶜ, ({outer y} : Set (AlexandroffDuplicate Y)) := by
    ext p
    induction p using AlexandroffDuplicate.induction with
    | inner y =>
      constructor
      · intro hp
        exfalso
        exact hp (Or.inl rfl)
      · rintro ⟨_, ⟨z, rfl⟩, ⟨_, ⟨_, rfl⟩, hz⟩⟩
        exact (inner_ne_outer y z hz).elim
    | outer y =>
      constructor
      · intro hp
        have hyS : y ∉ S := fun hy ↦ hp (Or.inr hy)
        exact mem_biUnion hyS rfl
      · rintro ⟨_, ⟨z, rfl⟩, ⟨_, ⟨hzS, rfl⟩, hEq⟩⟩
        have hzy : y = z := outer_inj.1 hEq
        subst hzy
        rintro (hfalse | hyS)
        · exact Bool.false_ne_true hfalse.symm
        · exact hzS hyS
  rw [hEq]
  exact isOpen_biUnion fun y _ ↦ isOpen_singleton_outer y

/-- `PartialDuplicate Y S` is compact whenever `Y` is compact `T₁`. -/
theorem compactSpace_partialDuplicate {Y : Type} [TopologicalSpace Y] [CompactSpace Y] [T1Space Y]
    (S : Set Y) : CompactSpace (PartialDuplicate Y S) :=
  isCompact_iff_compactSpace.1 (isClosed_partialDuplicateSet S).isCompact

/-- `PartialDuplicate Y S` is Hausdorff whenever `Y` is Hausdorff. -/
theorem t2Space_partialDuplicate {Y : Type} [TopologicalSpace Y] [T2Space Y] (S : Set Y) :
    T2Space (PartialDuplicate Y S) :=
  inferInstance

/-- `PartialDuplicate Y S` is completely normal whenever `Y` is completely normal `T₁`. -/
theorem completelyNormalSpace_partialDuplicate {Y : Type} [TopologicalSpace Y]
    [CompletelyNormalSpace Y] [T1Space Y] (S : Set Y) :
    CompletelyNormalSpace (PartialDuplicate Y S) :=
  inferInstance

/-- `PartialDuplicate Y S` is countably tight whenever `Y` is countably tight `T₁`. -/
theorem countablyTightSpace_partialDuplicate {Y : Type} [TopologicalSpace Y] [T1Space Y]
    [CountablyTightSpace Y] (S : Set Y) : CountablyTightSpace (PartialDuplicate Y S) := by
  have hct : CountablyTightSpace (AlexandroffDuplicate Y) :=
    countablyTightSpace_alexandroffDuplicate
  refine ⟨fun A x hx ↦ ?_⟩
  have hx' : x.val ∈ closure (Subtype.val '' A) :=
    image_closure_subset_closure_image continuous_subtypeVal (mem_image_of_mem _ hx)
  obtain ⟨C', hC'sub, hC'cnt, hxC'⟩ := hct.out (Subtype.val '' A) x.val hx'
  let C : Set (PartialDuplicate Y S) := Subtype.val ⁻¹' C'
  have hCA : C ⊆ A := fun z hz ↦ by
    rcases hC'sub hz with ⟨w, hwA, hwEq⟩
    exact (Subtype.ext hwEq) ▸ hwA
  have hCcnt : C.Countable := hC'cnt.preimage Subtype.val_injective
  refine ⟨C, hCA, hCcnt, ?_⟩
  rw [mem_closure_iff]
  intro O hOo hxO
  rw [isOpen_induced_iff] at hOo
  rcases hOo with ⟨U, hUo, rfl⟩
  obtain ⟨q, hqU, hqC'⟩ := mem_closure_iff.1 hxC' U hUo hxO
  rcases hC'sub hqC' with ⟨w, _, rfl⟩
  exact ⟨w, hqU, hqC'⟩

/-- `PartialDuplicate Y S` has no nontrivial convergent sequence whenever `Y` has none. -/
theorem not_hasNontrivialConvergentSequence_partialDuplicate {Y : Type} [TopologicalSpace Y]
    (S : Set Y) (hY : ¬ HasNontrivialConvergentSequence Y) :
    ¬ HasNontrivialConvergentSequence (PartialDuplicate Y S) := by
  rintro ⟨f, x, hfinj, htend⟩
  exact not_hasNontrivialConvergentSequence_alexandroffDuplicate hY
    ⟨Subtype.val ∘ f, x.val, Subtype.val_injective.comp hfinj,
      (continuous_subtypeVal.continuousAt.tendsto).comp htend⟩

/-- The inner embedding `Y → PartialDuplicate Y S`. -/
def innerPartial {Y : Type} (S : Set Y) (y : Y) : PartialDuplicate Y S :=
  ⟨AlexandroffDuplicate.inner y, Or.inl rfl⟩

/-- `innerPartial S` is a topological embedding. -/
theorem isEmbedding_innerPartial {Y : Type} [TopologicalSpace Y] (S : Set Y) :
    IsEmbedding (innerPartial S) := by
  have hcomp : (Subtype.val : PartialDuplicate Y S → AlexandroffDuplicate Y) ∘ innerPartial S =
      AlexandroffDuplicate.inner := rfl
  refine ⟨⟨?_⟩, fun y₁ y₂ h ↦ inner_inj.1 (congrArg Subtype.val h)⟩
  have hind : IsInducing (Subtype.val ∘ innerPartial S) := hcomp.symm ▸ isEmbedding_inner.isInducing
  rw [isInducing_iff] at hind
  change ‹TopologicalSpace Y› = induced (innerPartial S) (induced Subtype.val _)
  rw [induced_compose]
  exact hind

/-- `PartialDuplicate Y S` is zero-dimensional whenever `Y` is zero-dimensional `T₁`. -/
theorem zeroDimensionalSpace_partialDuplicate {Y : Type} [TopologicalSpace Y] [T1Space Y]
    [ZeroDimensionalSpace Y] (S : Set Y) : ZeroDimensionalSpace (PartialDuplicate Y S) := by
  have : ZeroDimensionalSpace (AlexandroffDuplicate Y) :=
    zeroDimensionalSpace_alexandroffDuplicate
  exact zeroDimensionalSpace_of_isInducing IsEmbedding.subtypeVal.isInducing

/-- If `Y` is not zero-dimensional, neither is `PartialDuplicate Y S`. -/
theorem not_zeroDimensionalSpace_partialDuplicate {Y : Type} [TopologicalSpace Y] (S : Set Y)
    (hY : ¬ ZeroDimensionalSpace Y) : ¬ ZeroDimensionalSpace (PartialDuplicate Y S) := fun _ ↦
  hY (zeroDimensionalSpace_of_isInducing (isEmbedding_innerPartial S).isInducing)

/-- If `S` is nonempty, `PartialDuplicate Y S` is not preconnected. -/
theorem not_preconnectedSpace_partialDuplicate {Y : Type} [TopologicalSpace Y] {S : Set Y}
    (hSne : S.Nonempty) : ¬ PreconnectedSpace (PartialDuplicate Y S) := by
  intro _
  obtain ⟨y, hy⟩ := hSne
  let U : Set (PartialDuplicate Y S) := Subtype.val ⁻¹' {outer y}
  have hUclop : IsClopen U := (isClopen_singleton_outer y).preimage continuous_subtypeVal
  rcases isClopen_iff.1 hUclop with hU | hU
  · have hm : (⟨outer y, Or.inr hy⟩ : PartialDuplicate Y S) ∈ U := rfl
    rw [hU] at hm
    exact hm
  · have hm : innerPartial S y ∈ U := by rw [hU]; trivial
    exact inner_ne_outer y y hm

/-- If `S` is uncountable, `PartialDuplicate Y S` fails the countable chain condition. -/
theorem not_countableChainCondition_partialDuplicate {Y : Type} [TopologicalSpace Y] {S : Set Y}
    (hSunc : ¬ S.Countable) :
    ¬ ∀ ℱ : Set (Set (PartialDuplicate Y S)),
        (∀ s ∈ ℱ, IsOpen s ∧ s.Nonempty) → ℱ.PairwiseDisjoint id → ℱ.Countable := by
  intro hccc
  let f : S → Set (PartialDuplicate Y S) := fun y ↦ {⟨outer y.val, Or.inr y.property⟩}
  have hfOpen : ∀ y : S, IsOpen (f y) := fun y ↦ by
    have hEq : f y = Subtype.val ⁻¹' {outer y.val} := by
      ext p
      exact ⟨fun h ↦ by rw [mem_singleton_iff.1 h]; rfl,
        fun h ↦ Subtype.ext (mem_singleton_iff.1 h)⟩
    rw [hEq]
    exact (isOpen_singleton_outer y.val).preimage continuous_subtypeVal
  have hcnt := hccc (range f)
    (by rintro _ ⟨y, rfl⟩; exact ⟨hfOpen y, singleton_nonempty _⟩)
    (by
      rintro _ ⟨y₁, rfl⟩ _ ⟨y₂, rfl⟩ hne
      exact disjoint_singleton.2 fun h ↦ hne (by simp only [f, h]))
  have hfinj : Injective f := fun y₁ y₂ h ↦
    Subtype.ext (outer_inj.1 (congrArg Subtype.val (singleton_eq_singleton_iff.1 h)))
  have hScnt : (Set.univ : Set S).Countable :=
    (hcnt.preimage hfinj).mono fun _ _ ↦ mem_range_self _
  have : Countable S := countable_univ_iff.1 hScnt
  exact hSunc (Set.countable_coe_iff.1 this)

/-- If `Y` is `T₁` with weight at most `𝔠` and `#S ≤ 𝔠`, then `PartialDuplicate Y S` has weight
at most `𝔠`. -/
theorem weightAtMostContinuum_partialDuplicate {Y : Type} [TopologicalSpace Y] [T1Space Y]
    [hw : WeightAtMostContinuum Y] {S : Set Y} (hScard : #S ≤ 𝔠) :
    WeightAtMostContinuum (PartialDuplicate Y S) := by
  obtain ⟨ℬ, hℬbasis, hℬcard⟩ := hw
  let B₁ : Set (Set (PartialDuplicate Y S)) :=
    range fun y : S ↦ ({⟨outer y.val, Or.inr y.property⟩} : Set (PartialDuplicate Y S))
  let B₂ : Set (Set (PartialDuplicate Y S)) :=
    range fun U : ℬ ↦ (Subtype.val ⁻¹' (fst ⁻¹' U.val) : Set (PartialDuplicate Y S))
  let B₃ : Set (Set (PartialDuplicate Y S)) :=
    range fun p : ℬ × S ↦
      (Subtype.val ⁻¹' (fst ⁻¹' p.1.val ∩ {outer p.2.val}ᶜ) : Set (PartialDuplicate Y S))
  let ℬ' : Set (Set (PartialDuplicate Y S)) := B₁ ∪ B₂ ∪ B₃
  refine ⟨ℬ', isTopologicalBasis_of_isOpen_of_nhds ?_ ?_, ?_⟩
  · rintro V ((⟨y, rfl⟩ | ⟨U, rfl⟩) | ⟨⟨U, y⟩, rfl⟩)
    · have hEq : ({⟨outer y.val, Or.inr y.property⟩} : Set (PartialDuplicate Y S)) =
          Subtype.val ⁻¹' {outer y.val} := by
        ext p
        exact ⟨fun h ↦ by rw [mem_singleton_iff.1 h]; rfl,
          fun h ↦ Subtype.ext (mem_singleton_iff.1 h)⟩
      change IsOpen ({⟨outer y.val, Or.inr y.property⟩} : Set (PartialDuplicate Y S))
      rw [hEq]
      exact (isOpen_singleton_outer y.val).preimage continuous_subtypeVal
    · exact (isOpen_fst_preimage (hℬbasis.isOpen U.property)).preimage continuous_subtypeVal
    · exact ((isOpen_fst_preimage (hℬbasis.isOpen U.property)).inter
        (isOpen_compl_singleton_outer y.val)).preimage continuous_subtypeVal
  · intro p O hpO hOo
    rcases p with ⟨q, hq⟩
    induction q using AlexandroffDuplicate.induction with
    | outer y =>
      have hyS : y ∈ S := hq.resolve_left (by simp [outer])
      exact ⟨{⟨outer y, Or.inr hyS⟩}, Or.inl (Or.inl ⟨⟨y, hyS⟩, rfl⟩), rfl,
        singleton_subset_iff.2 hpO⟩
    | inner y =>
      rw [isOpen_induced_iff] at hOo
      rcases hOo with ⟨O', hO'o, rfl⟩
      obtain ⟨W, hW, hWO'⟩ := mem_nhds_inner_iff.1 (hO'o.mem_nhds hpO)
      obtain ⟨U, hUℬ, hyU, hUW⟩ := hℬbasis.mem_nhds_iff.1 hW
      by_cases hyS : y ∈ S
      · refine ⟨Subtype.val ⁻¹' (fst ⁻¹' U ∩ {outer y}ᶜ),
          Or.inr ⟨(⟨U, hUℬ⟩, ⟨y, hyS⟩), rfl⟩, ⟨hyU, inner_ne_outer y y⟩, fun r ⟨hrU, hrne⟩ ↦
            hWO' r.val (hUW hrU) hrne⟩
      · refine ⟨Subtype.val ⁻¹' (fst ⁻¹' U), Or.inl (Or.inr ⟨⟨U, hUℬ⟩, rfl⟩), hyU, fun r hrU ↦ ?_⟩
        have hrne : r.val ≠ outer y := by
          intro hEq
          rcases r.property with hfalse | hrS
          · rw [hEq] at hfalse; exact Bool.false_ne_true hfalse.symm
          · rw [hEq] at hrS; exact hyS hrS
        exact hWO' r.val (hUW hrU) hrne
  · have hB₁ : #B₁ ≤ 𝔠 := (Cardinal.mk_range_le).trans hScard
    have hB₂ : #B₂ ≤ 𝔠 := (Cardinal.mk_range_le).trans hℬcard
    have hB₃ : #B₃ ≤ 𝔠 := by
      calc #B₃ ≤ #(ℬ × S) := Cardinal.mk_range_le
        _ = #ℬ * #S := by rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id]
        _ ≤ 𝔠 * 𝔠 := mul_le_mul' hℬcard hScard
        _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_le_continuum
    calc #ℬ' ≤ #((B₁ ∪ B₂ : Set _) : Type _) + #B₃ := Cardinal.mk_union_le (B₁ ∪ B₂) B₃
      _ ≤ (#B₁ + #B₂) + #B₃ := add_le_add (Cardinal.mk_union_le B₁ B₂) le_rfl
      _ ≤ (𝔠 + 𝔠) + 𝔠 := add_le_add (add_le_add hB₁ hB₂) hB₃
      _ = 𝔠 := by
        rw [Cardinal.add_eq_self Cardinal.aleph0_le_continuum,
          Cardinal.add_eq_self Cardinal.aleph0_le_continuum]

/-- Any type of cardinality strictly greater than `𝔠` contains a subset of cardinality `𝔠`
(in particular nonempty, uncountable, and of cardinality at most `𝔠`). -/
theorem exists_continuum_subset {Y : Type} (hcard : ¬ #Y ≤ 𝔠) :
    ∃ S : Set Y, S.Nonempty ∧ ¬ S.Countable ∧ #S ≤ 𝔠 := by
  have hle : #ℝ ≤ #Y := by
    rw [Cardinal.mk_real]
    exact (not_le.1 hcard).le
  obtain ⟨f⟩ := (Cardinal.le_def ℝ Y).1 hle
  refine ⟨range f, ⟨f 0, mem_range_self 0⟩, ?_, ?_⟩
  · intro hcnt
    have hRcnt : (Set.univ : Set ℝ).Countable :=
      (hcnt.preimage f.injective).mono fun _ _ ↦ mem_range_self _
    have : Countable ℝ := countable_univ_iff.1 hRcnt
    have hle0 : 𝔠 ≤ ℵ₀ := Cardinal.mk_real ▸ Cardinal.mk_le_aleph0
    exact Cardinal.aleph0_lt_continuum.not_ge hle0
  · exact Cardinal.mk_range_le.trans (le_of_eq Cardinal.mk_real)

end TopologyByExample.EfimovDiversity

/-! ### Space 2: Alexandroff duplicate of Fedorchuk's space (`ZD`, `w > 𝔠`, `¬ccc`, `T₅*`) -/

namespace TopologyByExample.FedorchukDuplicate

open OrdinalCombinatorics AlexandroffDuplicate EfimovDiversity

/-- The Alexandroff duplicate of `Fedorchuk.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type := AlexandroffDuplicate (Fedorchuk.Space h)

/-- The topology on `Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (AlexandroffDuplicate (Fedorchuk.Space h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (AlexandroffDuplicate (Fedorchuk.Space h)))

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (AlexandroffDuplicate (Fedorchuk.Space h)))

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace_alexandroffDuplicate

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) :=
  inferInstanceAs (CompletelyNormalSpace (AlexandroffDuplicate (Fedorchuk.Space h)))

/-- `Space h` is completely normal (instance). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := Fedorchuk.countablyTightSpace h
  countablyTightSpace_alexandroffDuplicate

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  Fedorchuk.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (f := (inner : Fedorchuk.Space h → Space h))
      fun _ _ hEq ↦ inner_inj.1 hEq).trans hle)

/-- `Space h` is uncountable. -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite. -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) :=
  ⟨inner (Classical.arbitrary (Fedorchuk.Space h))⟩

/-- `Space h` is nontrivial. -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {h : Diamond} : ¬ WeightAtMostContinuum (Space h) :=
  not_weightAtMostContinuum_alexandroffDuplicate (Fedorchuk.not_cardinalityAtMostContinuum (h := h))

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬ ∀ S : Set (Set (Space h)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  AlexandroffDuplicate.not_countableChainCondition (Fedorchuk.not_countable h)

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬ HereditarilySeparableSpace (Space h) :=
  fun _ ↦ not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_alexandroffDuplicate
    (Fedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` is not sequentially compact. -/
theorem not_seqCompactSpace {h : Diamond} : ¬ SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h)))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬ PreconnectedSpace (Space h) :=
  AlexandroffDuplicate.not_preconnectedSpace

/-- `Space h` is not radial. -/
theorem not_radialSpace {h : Diamond} : ¬ RadialSpace (Space h) := fun _ ↦ by
  have hFU : FrechetUrysohnSpace (Space h) := CompactHausdorff.radial_countablyTight_frechetUrysohn
  have hSeq : SequentialSpace (Space h) := inferInstance
  have : SequentiallyDiscreteSpace (Space h) :=
    CompactHausdorff.not_hasNontrivialConvergentSequence_t1_sequentiallyDiscrete
      not_hasNontrivialConvergentSequence
  have hdisc : DiscreteTopology (Space h) := by
    rw [discreteTopology_iff_forall_isClosed]
    intro S
    refine IsSeqClosed.isClosed fun u x hu htend ↦ ?_
    obtain ⟨N, hN⟩ := eventually_atTop.1
      (SequentiallyDiscreteSpace.eventually_eq_of_tendsto u x htend)
    exact hN N le_rfl ▸ hu N
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover
    (fun x : Space h ↦ ({x} : Set (Space h)))
    (fun _ ↦ isOpen_discrete _) (fun x _ ↦ mem_iUnion.2 ⟨x, rfl⟩)
  exact not_finite (h := h) (Set.finite_univ_iff.1
    ((s.finite_toSet.biUnion fun x _ ↦ finite_singleton x).subset hs))

end TopologyByExample.FedorchukDuplicate

/-! ### Space 3: Alexandroff duplicate of Connected Fedorchuk (`¬ZD`, `¬C`, `w > 𝔠`, `¬ccc`, `T₅*`)
-/

namespace TopologyByExample.ConnectedFedorchukDuplicate

open OrdinalCombinatorics AlexandroffDuplicate EfimovDiversity

/-- The Alexandroff duplicate of `ConnectedFedorchuk.Space h` (`Type 0`). -/
def Space (h : Diamond) : Type := AlexandroffDuplicate (ConnectedFedorchuk.Space h)

/-- The topology on `Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (AlexandroffDuplicate (ConnectedFedorchuk.Space h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  inferInstanceAs (CompactSpace (AlexandroffDuplicate (ConnectedFedorchuk.Space h)))

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  inferInstanceAs (T2Space (AlexandroffDuplicate (ConnectedFedorchuk.Space h)))

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ ZeroDimensionalSpace (Space h) :=
  not_zeroDimensionalSpace_alexandroffDuplicate
    (ConnectedFedorchuk.not_zeroDimensionalSpace (h := h))

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬ PreconnectedSpace (Space h) :=
  AlexandroffDuplicate.not_preconnectedSpace

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) :=
  inferInstanceAs (CompletelyNormalSpace (AlexandroffDuplicate (ConnectedFedorchuk.Space h)))

/-- `Space h` is completely normal (instance). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  countablyTightSpace_alexandroffDuplicate

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (f := (inner : ConnectedFedorchuk.Space h → Space h))
      fun _ _ hEq ↦ inner_inj.1 hEq).trans hle)

/-- `Space h` is uncountable. -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite. -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) :=
  ⟨inner (Classical.arbitrary (ConnectedFedorchuk.Space h))⟩

/-- `Space h` is nontrivial. -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` does not have weight at most `𝔠`. -/
theorem not_weightAtMostContinuum {h : Diamond} : ¬ WeightAtMostContinuum (Space h) :=
  not_weightAtMostContinuum_alexandroffDuplicate
    (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h))

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬ ∀ S : Set (Set (Space h)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  AlexandroffDuplicate.not_countableChainCondition (ConnectedFedorchuk.not_countable (h := h))

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬ HereditarilySeparableSpace (Space h) :=
  fun _ ↦ not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_alexandroffDuplicate
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` is not sequentially compact. -/
theorem not_seqCompactSpace {h : Diamond} : ¬ SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h)))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end TopologyByExample.ConnectedFedorchukDuplicate

/-! ### Space 4: Partial duplicate of Fedorchuk's space (`ZD`, `w ≤ 𝔠`, `¬ccc`, `T₅*`) -/

namespace TopologyByExample.FedorchukPartialDuplicate

open OrdinalCombinatorics EfimovDiversity

/-- A fixed continuum-sized subset of `Fedorchuk.Space h`. -/
private def chosenSubset (h : Diamond) : Set (Fedorchuk.Space h) :=
  Classical.choose (exists_continuum_subset (Fedorchuk.not_cardinalityAtMostContinuum (h := h)))

private theorem chosenSubset_spec (h : Diamond) :
    (chosenSubset h).Nonempty ∧ ¬ (chosenSubset h).Countable ∧ #(chosenSubset h) ≤ 𝔠 :=
  Classical.choose_spec
    (exists_continuum_subset (Fedorchuk.not_cardinalityAtMostContinuum (h := h)))

/-- Partial Alexandroff duplicate of `Fedorchuk.Space h` over a continuum-sized subset (`Type 0`).
-/
def Space (h : Diamond) : Type := PartialDuplicate (Fedorchuk.Space h) (chosenSubset h)

/-- The topology on `Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs (TopologicalSpace (PartialDuplicate (Fedorchuk.Space h) (chosenSubset h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  compactSpace_partialDuplicate (chosenSubset h)

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  t2Space_partialDuplicate (chosenSubset h)

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is zero-dimensional. -/
theorem zeroDimensionalSpace {h : Diamond} : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace_partialDuplicate (chosenSubset h)

/-- `Space h` is zero-dimensional (instance). -/
instance instZeroDimensionalSpace (h : Diamond) : ZeroDimensionalSpace (Space h) :=
  zeroDimensionalSpace

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace_partialDuplicate (chosenSubset h)

/-- `Space h` is completely normal (instance). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := Fedorchuk.countablyTightSpace h
  countablyTightSpace_partialDuplicate (chosenSubset h)

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := Fedorchuk.weightAtMostContinuum (h := h)
  weightAtMostContinuum_partialDuplicate (chosenSubset_spec h).2.2

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  Fedorchuk.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (isEmbedding_innerPartial (chosenSubset h)).injective).trans hle)

/-- `Space h` is uncountable. -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite. -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) :=
  ⟨innerPartial (chosenSubset h) (Classical.arbitrary (Fedorchuk.Space h))⟩

/-- `Space h` is nontrivial. -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬ ∀ S : Set (Set (Space h)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_partialDuplicate (chosenSubset_spec h).2.1

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬ HereditarilySeparableSpace (Space h) :=
  fun _ ↦ not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_partialDuplicate (chosenSubset h)
    (Fedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` is not sequentially compact. -/
theorem not_seqCompactSpace {h : Diamond} : ¬ SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h)))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬ PreconnectedSpace (Space h) :=
  not_preconnectedSpace_partialDuplicate (chosenSubset_spec h).1

end TopologyByExample.FedorchukPartialDuplicate

/-! ### Space 5: Partial duplicate of Connected Fedorchuk (`¬ZD`, `¬C`, `w ≤ 𝔠`, `¬ccc`, `T₅*`) -/

namespace TopologyByExample.ConnectedFedorchukPartialDuplicate

open OrdinalCombinatorics EfimovDiversity

/-- A fixed continuum-sized subset of `ConnectedFedorchuk.Space h`. -/
private def chosenSubset (h : Diamond) : Set (ConnectedFedorchuk.Space h) :=
  Classical.choose
    (exists_continuum_subset (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)))

private theorem chosenSubset_spec (h : Diamond) :
    (chosenSubset h).Nonempty ∧ ¬ (chosenSubset h).Countable ∧ #(chosenSubset h) ≤ 𝔠 :=
  Classical.choose_spec
    (exists_continuum_subset (ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)))

/-- Partial Alexandroff duplicate of `ConnectedFedorchuk.Space h` over a continuum-sized subset
(`Type 0`). -/
def Space (h : Diamond) : Type := PartialDuplicate (ConnectedFedorchuk.Space h) (chosenSubset h)

/-- The topology on `Space h`. -/
@[instance_reducible]
def spaceTopology (h : Diamond) : TopologicalSpace (Space h) :=
  inferInstanceAs
    (TopologicalSpace (PartialDuplicate (ConnectedFedorchuk.Space h) (chosenSubset h)))

/-- The `TopologicalSpace` instance on `Space h`. -/
instance instTopologicalSpace (h : Diamond) : TopologicalSpace (Space h) :=
  spaceTopology h

/-- `Space h` is compact. -/
theorem compactSpace {h : Diamond} : CompactSpace (Space h) :=
  compactSpace_partialDuplicate (chosenSubset h)

/-- `Space h` is compact (instance). -/
instance instCompactSpace (h : Diamond) : CompactSpace (Space h) := compactSpace

/-- `Space h` is Hausdorff. -/
theorem t2Space {h : Diamond} : T2Space (Space h) :=
  t2Space_partialDuplicate (chosenSubset h)

/-- `Space h` is Hausdorff (instance). -/
instance instT2Space (h : Diamond) : T2Space (Space h) := t2Space

/-- `Space h` is not zero-dimensional. -/
theorem not_zeroDimensionalSpace {h : Diamond} : ¬ ZeroDimensionalSpace (Space h) :=
  not_zeroDimensionalSpace_partialDuplicate (chosenSubset h)
    (ConnectedFedorchuk.not_zeroDimensionalSpace (h := h))

/-- `Space h` is not preconnected. -/
theorem not_preconnectedSpace {h : Diamond} : ¬ PreconnectedSpace (Space h) :=
  not_preconnectedSpace_partialDuplicate (chosenSubset_spec h).1

/-- `Space h` is completely normal (`T₅*`). -/
theorem completelyNormalSpace {h : Diamond} : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace_partialDuplicate (chosenSubset h)

/-- `Space h` is completely normal (instance). -/
instance instCompletelyNormalSpace (h : Diamond) : CompletelyNormalSpace (Space h) :=
  completelyNormalSpace

/-- `Space h` has countable tightness. -/
theorem countablyTightSpace {h : Diamond} : CountablyTightSpace (Space h) :=
  have := ConnectedFedorchuk.countablyTightSpace (h := h)
  countablyTightSpace_partialDuplicate (chosenSubset h)

/-- `Space h` has countable tightness (instance). -/
instance instCountablyTightSpace (h : Diamond) : CountablyTightSpace (Space h) :=
  countablyTightSpace

/-- `Space h` has weight at most `𝔠`. -/
theorem weightAtMostContinuum {h : Diamond} : WeightAtMostContinuum (Space h) :=
  have := ConnectedFedorchuk.weightAtMostContinuum (h := h)
  weightAtMostContinuum_partialDuplicate (chosenSubset_spec h).2.2

/-- `Space h` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum {h : Diamond} : ¬ #(Space h) ≤ 𝔠 := fun hle ↦
  ConnectedFedorchuk.not_cardinalityAtMostContinuum (h := h)
    ((Cardinal.mk_le_of_injective (isEmbedding_innerPartial (chosenSubset h)).injective).trans hle)

/-- `Space h` is uncountable. -/
theorem not_countable {h : Diamond} : ¬ Countable (Space h) := fun _ ↦
  not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `Space h` is infinite. -/
theorem not_finite {h : Diamond} : ¬ Finite (Space h) := fun _ ↦
  not_countable (h := h) inferInstance

/-- `Space h` is nonempty. -/
instance instNonempty (h : Diamond) : Nonempty (Space h) :=
  ⟨innerPartial (chosenSubset h) (Classical.arbitrary (ConnectedFedorchuk.Space h))⟩

/-- `Space h` is nontrivial. -/
instance instNontrivial (h : Diamond) : Nontrivial (Space h) := by
  by_contra hnt
  have : Subsingleton (Space h) := not_nontrivial_iff_subsingleton.1 hnt
  exact not_finite (h := h) inferInstance

/-- `Space h` fails the countable chain condition. -/
theorem not_ccc {h : Diamond} :
    ¬ ∀ S : Set (Set (Space h)),
        (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id → S.Countable :=
  not_countableChainCondition_partialDuplicate (chosenSubset_spec h).2.1

/-- `Space h` is not separable. -/
theorem not_separableSpace {h : Diamond} : ¬ SeparableSpace (Space h) := fun _ ↦
  not_ccc (h := h) countableChainCondition_of_separableSpace

/-- `Space h` is not hereditarily separable. -/
theorem not_hereditarilySeparableSpace {h : Diamond} : ¬ HereditarilySeparableSpace (Space h) :=
  fun _ ↦ not_separableSpace (h := h) CompactHausdorff.hereditarilySeparable_separable

/-- `Space h` has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence {h : Diamond} :
    ¬ HasNontrivialConvergentSequence (Space h) :=
  not_hasNontrivialConvergentSequence_partialDuplicate (chosenSubset h)
    (ConnectedFedorchuk.not_hasNontrivialConvergentSequence (h := h))

/-- `Space h` is not sequentially compact. -/
theorem not_seqCompactSpace {h : Diamond} : ¬ SeqCompactSpace (Space h) := fun _ ↦
  not_hasNontrivialConvergentSequence
    (CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence (not_finite (h := h)))

/-- `Space h` does not contain a copy of `βℕ`. -/
theorem not_containsBetaNat {h : Diamond} : ¬ ContainsBetaNat (Space h) := fun _ ↦
  CompactHausdorff.containsBetaNat_not_countablyTight countablyTightSpace

end TopologyByExample.ConnectedFedorchukPartialDuplicate
