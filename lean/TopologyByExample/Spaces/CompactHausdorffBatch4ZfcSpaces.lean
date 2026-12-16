/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

import Mathlib.Analysis.Real.Cardinality
public import Mathlib.MeasureTheory.Measure.Lebesgue.Basic
import Mathlib.MeasureTheory.Measure.Regular
import Mathlib.Order.ConditionallyCompleteLattice.WithTop
import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.ExtremallyDisconnected
import Mathlib.Topology.InductiveDimension.Functions
import Mathlib.Topology.MetricSpace.CantorScheme
import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Topology.Order.WithTop
import Mathlib.Topology.Separation.Regular
import TopologyByExample.Spaces.CantorSet
public import TopologyByExample.Spaces.CompactHausdorffHighWeightSpaces
import TopologyByExample.Spaces.LexicographicSquare
public import TopologyByExample.Spaces.LongRay
import TopologyByExample.Theorems.CompactHausdorffClasses
import TopologyByExample.Theorems.CompactHausdorffClassicalTheorems
import TopologyByExample.Theorems.CompactHausdorffParacompactOrderTheorems
import TopologyByExample.Theorems.CompactHausdorffCore
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems
public import TopologyByExample.Theorems.CompactHausdorffProperties
import TopologyByExample.Theorems.CompactHausdorffRadialCorsonTheorems
import TopologyByExample.Theorems.CompactHausdorffTransfers
import TopologyByExample.Theorems.Connectedness
import TopologyByExample.Theorems.Disconnectedness
import TopologyByExample.Theorems.SparseTwin012
public import TopologyByExample.Theorems.ForcingBaseTwin092
public import TopologyByExample.Theorems.SparseTwin083

/-!
# Batch 4 ZFC compact Hausdorff spaces

This file constructs six landmark ZFC compact Hausdorff spaces in `Type`, proving enough generating
properties on each to determine all 28 properties of the Compact Hausdorff spaces study:

1. `TopologyByExample.CantorCubeContinuum.Space`: the Cantor cube `{0, 1}^𝔠` (`ℝ → Bool`), a
   separable zero-dimensional dyadic compactum of weight `≤ 𝔠` containing `βℕ` with a nontrivial
   convergent sequence.
2. `TopologyByExample.LexicographicIntervalCantor.Space`: the lexicographic product
   `[0, 1] ×ₗ cantorSet`, a first-countable, zero-dimensional, non-scattered compact linearly
   ordered space of cardinality and weight `≤ 𝔠` failing the countable chain condition.
3. `TopologyByExample.ClosedLongRayCPlus.Space`: the closed long ray of length `𝔠⁺`, a connected
   compact linearly ordered space of weight `> 𝔠` with a nontrivial convergent sequence that fails
   countable tightness and ccc.
4. `TopologyByExample.LexicographicCubeKappa.Space`: the lexicographically ordered cube
   `{0, 1}^κ` for `κ = min {c | 𝔠 < 2^c}`, a zero-dimensional, non-scattered compact linearly
   ordered space of weight `≤ 𝔠` and cardinality `> 𝔠` with a nontrivial convergent sequence.
5. `TopologyByExample.ConnectedLexicographicCubeKappa.Space`: the connected jump-quotient of
   `{0, 1}^κ`, a connected compact linearly ordered space of weight `≤ 𝔠` and cardinality `> 𝔠`
   with a nontrivial convergent sequence.
6. `TopologyByExample.MeasureAlgebraStoneSpace.Space`: the Stone space of the Lebesgue measure
   algebra of `[0, 1]`, a non-separable extremally disconnected compactum of weight `≤ 𝔠`
   satisfying the countable chain condition.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Cardinal TopologicalSpace Function
open scoped unitInterval ENNReal

namespace TopologyByExample

/-! ### 1. Cantor cube `{0, 1}^𝔠` (`ℝ → Bool`) -/

namespace CantorCubeContinuum

/-- The Cantor cube of weight `𝔠`: the product `ℝ → Bool` in `Type`. -/
abbrev Space : Type := ℝ → Bool

/-- `{0, 1}^𝔠` is compact. -/
theorem compactSpace : CompactSpace Space := inferInstance

/-- `{0, 1}^𝔠` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `{0, 1}^𝔠` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨fun _ ↦ false⟩

/-- `{0, 1}^𝔠` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨fun _ ↦ false, fun _ ↦ true, fun h ↦ Bool.false_ne_true (congrFun h 0)⟩⟩

/-- `{0, 1}^𝔠` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- `{0, 1}^𝔠` is dyadic (witnessed by the identity map on `ℝ → Bool`). -/
theorem dyadicSpace : DyadicSpace Space :=
  ⟨⟨inferInstance, inferInstance, Or.inr ⟨ℝ, id, continuous_id, surjective_id⟩⟩⟩

/-- `{0, 1}^𝔠` is separable (Hewitt–Marczewski–Pondiczery): indicators of finite unions of open
rational intervals form a countable dense subset. -/
theorem separableSpace : SeparableSpace Space := by
  classical
  let φ : Finset (ℚ × ℚ) → Space := fun S r ↦ decide (∃ p ∈ S, (p.1 : ℝ) < r ∧ r < (p.2 : ℝ))
  refine ⟨⟨range φ, countable_range φ, dense_iff_inter_open.2 fun U hUo ⟨x, hxU⟩ ↦ ?_⟩⟩
  obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hUo x hxU
  have hsep : ∀ r ∈ F, ∃ p : ℚ × ℚ, ((p.1 : ℝ) < r ∧ r < (p.2 : ℝ)) ∧
      ∀ s ∈ F, s ≠ r → ¬((p.1 : ℝ) < s ∧ s < (p.2 : ℝ)) := by
    intro r _
    let G : Finset ℝ := F.erase r
    have hε : ∃ ε : ℝ, 0 < ε ∧ ∀ s ∈ G, ε ≤ |s - r| := by
      by_cases hG : G.Nonempty
      · let img : Finset ℝ := G.image fun s ↦ |s - r|
        refine ⟨img.min' (hG.image _), ?_, fun s hs ↦ ?_⟩
        · obtain ⟨s, hsG, hmin⟩ := Finset.mem_image.1 (Finset.min'_mem img (hG.image _))
          rw [← hmin]
          exact abs_pos.2 (sub_ne_zero.2 (Finset.ne_of_mem_erase hsG))
        · exact Finset.min'_le img _ (Finset.mem_image_of_mem _ hs)
      · rw [Finset.not_nonempty_iff_eq_empty] at hG
        exact ⟨1, zero_lt_one, fun s hs ↦ False.elim (by simp [hG] at hs)⟩
    obtain ⟨ε, hεpos, hεle⟩ := hε
    obtain ⟨q₁, hq₁l, hq₁r⟩ := exists_rat_btwn (sub_lt_self r hεpos)
    obtain ⟨q₂, hq₂l, hq₂r⟩ := exists_rat_btwn (lt_add_of_pos_right r hεpos)
    refine ⟨(q₁, q₂), ⟨hq₁r, hq₂l⟩, fun s hsF hsr ⟨h1, h2⟩ ↦ ?_⟩
    have hle : ε ≤ |s - r| := hεle s (Finset.mem_erase.2 ⟨hsr, hsF⟩)
    have hlt : |s - r| < ε := abs_lt.2 ⟨by linarith, by linarith⟩
    exact not_lt_of_ge hle hlt
  let Ftrue : Finset ℝ := F.filter fun r ↦ x r = true
  let pick : ℝ → ℚ × ℚ := fun r ↦ if h : r ∈ F then Classical.choose (hsep r h) else (0, 0)
  let S : Finset (ℚ × ℚ) := Ftrue.image pick
  refine ⟨φ S, hFt fun r hrF ↦ ?_, ⟨S, rfl⟩⟩
  have hmem : x r ∈ t r := (ht r hrF).2
  suffices hEq : φ S r = x r by rwa [hEq]
  cases hxr : x r with
  | true =>
    have hrFt : r ∈ Ftrue := Finset.mem_filter.2 ⟨hrF, hxr⟩
    have hspec := Classical.choose_spec (hsep r hrF)
    simp only [φ, decide_eq_true_eq]
    refine ⟨pick r, Finset.mem_image_of_mem pick hrFt, ?_⟩
    dsimp only [pick]
    rw [dite_eq_left_of_eq_true (eq_true (Finset.mem_coe.1 hrF))]
    exact hspec.1
  | false =>
    simp only [φ, decide_eq_false_iff_not]
    rintro ⟨p, hpS, hpr⟩
    rcases Finset.mem_image.1 hpS with ⟨s, hsFt, rfl⟩
    have hsF : s ∈ F := (Finset.mem_filter.1 hsFt).1
    have hxs : x s = true := (Finset.mem_filter.1 hsFt).2
    have hrs : r ≠ s := fun h ↦ Bool.false_ne_true (hxr.symm.trans (h ▸ hxs))
    have hspec := Classical.choose_spec (hsep s hsF)
    simp only [pick, hsF, dite_true] at hpr
    exact hspec.2 r hrF hrs hpr

/-- `{0, 1}^𝔠` has weight at most `𝔠` (being separable and regular). -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  have : SeparableSpace Space := separableSpace
  CompactHausdorff.separable_regular_weightAtMostContinuum

/-- `{0, 1}^𝔠` contains a copy of `βℕ` via a bijection `Set ℕ ≃ ℝ`. -/
theorem containsBetaNat : ContainsBetaNat Space := by
  classical
  have hcard : #(Set ℕ) = #ℝ := by
    rw [Cardinal.mk_set, Cardinal.mk_nat, Cardinal.two_power_aleph0, Cardinal.mk_real]
  let e : Set ℕ ≃ ℝ := Classical.choice (Cardinal.eq.1 hcard)
  let emb : Ultrafilter ℕ → Space := fun u r ↦ decide (e.symm r ∈ u)
  have hemb_cont : Continuous emb := by
    refine continuous_pi fun r ↦ ?_
    let A : Set ℕ := e.symm r
    have hclopen : IsClopen {u : Ultrafilter ℕ | A ∈ u} :=
      ⟨ultrafilter_isClosed_basic A, ultrafilter_isOpen_basic A⟩
    rw [continuous_iff_continuousAt]
    intro u
    by_cases hu : A ∈ u
    · have hev : (fun v ↦ emb v r) =ᶠ[𝓝 u] fun _ ↦ true := by
        filter_upwards [hclopen.isOpen.mem_nhds hu] with v hv
        simp only [emb, A, hv, decide_true]
      exact continuousAt_const.congr hev.symm
    · have hev : (fun v ↦ emb v r) =ᶠ[𝓝 u] fun _ ↦ false := by
        filter_upwards [hclopen.isClosed.isOpen_compl.mem_nhds hu] with v hv
        have hv' : A ∉ v := hv
        simp only [emb, A, hv', decide_false]
      exact continuousAt_const.congr hev.symm
  have hemb_inj : Injective emb := by
    intro u v huv
    apply Ultrafilter.coe_injective
    ext A
    have hval := congrFun huv (e A)
    simp only [emb, Equiv.symm_apply_apply, decide_eq_decide] at hval
    exact hval
  exact ⟨⟨emb, (hemb_cont.isClosedEmbedding hemb_inj).isEmbedding⟩⟩

/-- `{0, 1}^𝔠` has a nontrivial convergent sequence (pointwise indicators of singletons `n : ℕ`). -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  classical
  let f : ℕ → Space := fun n r ↦ decide (r = (n : ℝ))
  refine ⟨⟨f, fun _ ↦ false, ?_, ?_⟩⟩
  · intro m n h
    have hm := congrFun h (m : ℝ)
    simp only [f, decide_true] at hm
    have heq : (m : ℝ) = (n : ℝ) := of_decide_eq_true hm.symm
    exact Nat.cast_injective heq
  · rw [tendsto_pi_nhds]
    intro r
    refine tendsto_const_nhds.congr' ?_
    obtain ⟨N, hN⟩ := exists_nat_gt r
    filter_upwards [eventually_ge_atTop N] with n hn
    have hne : r ≠ (n : ℝ) := ne_of_lt (hN.trans_le (Nat.cast_le.2 hn))
    simp only [f, hne, decide_false]

/-- `{0, 1}^𝔠` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `{0, 1}^𝔠` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := by
  have : ContainsBetaNat Space := containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_cardinalityAtMostContinuum

/-- `{0, 1}^𝔠` is not sequentially compact. -/
theorem not_seqCompactSpace : ¬SeqCompactSpace Space := by
  have : ContainsBetaNat Space := containsBetaNat
  exact CompactHausdorff.containsBetaNat_t2_not_seqCompact

/-- `{0, 1}^𝔠` is not completely normal. -/
theorem not_completelyNormalSpace : ¬CompletelyNormalSpace Space := by
  have : ContainsBetaNat Space := containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_completelyNormal

/-- `{0, 1}^𝔠` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := by
  have : ContainsBetaNat Space := containsBetaNat
  exact CompactHausdorff.containsBetaNat_not_countablyTight

/-- `{0, 1}^𝔠` is not an F-space. -/
theorem not_fSpace : ¬FSpace Space := fun _ ↦
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence
    hasNontrivialConvergentSequence

/-- `{0, 1}^𝔠` is not radial. -/
theorem not_radialSpace : ¬RadialSpace Space := fun _ ↦ by
  have : DyadicSpace Space := dyadicSpace
  have : MetrizableSpace Space := CompactHausdorff.dyadic_radial_metrizable
  have : SecondCountableTopology Space := inferInstance
  exact not_cardinalityAtMostContinuum
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum

/-- `{0, 1}^𝔠` is not Corson compact. -/
theorem not_corsonCompactSpace : ¬CorsonCompactSpace Space := fun _ ↦ by
  have : SeparableSpace Space := separableSpace
  have : MetrizableSpace Space := CompactHausdorff.corsonCompact_separable_metrizable
  have : SecondCountableTopology Space := inferInstance
  exact not_cardinalityAtMostContinuum
    CompactHausdorff.secondCountable_t0_cardinalityAtMostContinuum

/-- `{0, 1}^𝔠` is not scattered. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := fun _ ↦ by
  have : DyadicSpace Space := dyadicSpace
  have : Countable Space := CompactHausdorff.dyadic_scattered_countable
  exact not_cardinalityAtMostContinuum
    (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- `{0, 1}^𝔠` is not extremally disconnected. -/
theorem not_extremallyDisconnected : ¬ExtremallyDisconnected Space := fun _ ↦
  not_fSpace CompactHausdorff.extremallyDisconnected_fSpace

/-- `{0, 1}^𝔠` is not linearly orderable. -/
theorem not_linearlyOrderable :
    ¬∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder := fun h ↦
  not_radialSpace (CompactHausdorff.linearlyOrderable_radial h)

end CantorCubeContinuum

/-! ### 2. Lexicographic product `[0, 1] ×ₗ C` (`unitInterval ×ₗ cantorSet`) -/

namespace LexicographicIntervalCantor

/-- The middle-thirds Cantor set as a `Type 0` subtype of `ℝ`. -/
abbrev Cantor : Type := _root_.cantorSet

namespace Cantor

/-- Every element of `Cantor` is nonnegative. -/
theorem zero_le_val (c : Cantor) : (0 : ℝ) ≤ c.val :=
  (cantorSet_subset_unitInterval c.property).1

/-- Every element of `Cantor` is at most `1`. -/
theorem val_le_one (c : Cantor) : c.val ≤ (1 : ℝ) :=
  (cantorSet_subset_unitInterval c.property).2

/-- `1` belongs to `cantorSet`. -/
theorem one_mem_cantorSet : (1 : ℝ) ∈ _root_.cantorSet := by
  refine mem_iInter.2 fun n ↦ ?_
  induction n with
  | zero => exact ⟨zero_le_one, le_rfl⟩
  | succ n ih => exact Or.inr ⟨1, ih, by norm_num⟩

/-- The least point `0` of the Cantor set. -/
def botPt : Cantor := ⟨0, zero_mem_cantorSet⟩

/-- The greatest point `1` of the Cantor set. -/
def topPt : Cantor := ⟨1, one_mem_cantorSet⟩

/-- The point `1 / 3` of the Cantor set. -/
def thirdPt : Cantor := ⟨1 / 3, by
  rw [cantorSet_eq_union_halves]
  exact Or.inl ⟨1, one_mem_cantorSet, by norm_num⟩⟩

/-- The point `2 / 3` of the Cantor set. -/
def twoThirdsPt : Cantor := ⟨2 / 3, by
  rw [cantorSet_eq_union_halves]
  exact Or.inr ⟨0, zero_mem_cantorSet, by norm_num⟩⟩

/-- No point of the Cantor set lies strictly between `1 / 3` and `2 / 3`. -/
theorem not_mem_Ioo_third_twoThirds {r : ℝ} (h1 : (1 / 3 : ℝ) < r) (h2 : r < 2 / 3) :
    r ∉ _root_.cantorSet := by
  intro hr
  rw [cantorSet_eq_union_halves] at hr
  rcases hr with ⟨x, hx, rfl⟩ | ⟨x, hx, rfl⟩
  · have := (cantorSet_subset_unitInterval hx).2
    linarith
  · have := (cantorSet_subset_unitInterval hx).1
    linarith

/-- `Cantor` has a least element `0` and greatest element `1`. -/
instance instBoundedOrder : BoundedOrder Cantor where
  bot := botPt
  bot_le c := zero_le_val c
  top := topPt
  le_top c := val_le_one c

open Classical in
/-- Supremum on `Cantor` (taken in `ℝ`, lying in the closed bounded set `cantorSet`). -/
instance instSupSet : SupSet Cantor where
  sSup s :=
    if h : s.Nonempty then
      ⟨sSup (Subtype.val '' s),
        isClosed_cantorSet.closure_subset_iff.2 (by rintro _ ⟨c, -, rfl⟩; exact c.property)
          (csSup_mem_closure (h.image _) ⟨1, by rintro _ ⟨c, -, rfl⟩; exact val_le_one c⟩)⟩
    else botPt

open Classical in
/-- Infimum on `Cantor` (taken in `ℝ`, lying in the closed bounded set `cantorSet`). -/
instance instInfSet : InfSet Cantor where
  sInf s :=
    if h : s.Nonempty then
      ⟨sInf (Subtype.val '' s),
        isClosed_cantorSet.closure_subset_iff.2 (by rintro _ ⟨c, -, rfl⟩; exact c.property)
          (csInf_mem_closure (h.image _) ⟨0, by rintro _ ⟨c, -, rfl⟩; exact zero_le_val c⟩)⟩
    else topPt

/-- `sSup` on `Cantor` is a least upper bound. -/
theorem isLUB_sSup' (s : Set Cantor) : IsLUB s (sSup s) := by
  classical
  by_cases h : s.Nonempty
  · have hb : BddAbove (Subtype.val '' s) := ⟨1, by rintro _ ⟨c, -, rfl⟩; exact val_le_one c⟩
    have hEq : (sSup s).val = sSup (Subtype.val '' s) := by
      change (if h' : s.Nonempty then _ else botPt).val = _
      rw [dite_eq_left_of_eq_true (eq_true h)]
    refine ⟨fun c hc ↦ ?_, fun u hu ↦ ?_⟩
    · change c.val ≤ (sSup s).val
      rw [hEq]
      exact le_csSup hb ⟨c, hc, rfl⟩
    · change (sSup s).val ≤ u.val
      rw [hEq]
      exact csSup_le (h.image _) (by rintro _ ⟨c, hc, rfl⟩; exact hu hc)
  · rw [not_nonempty_iff_eq_empty] at h
    subst h
    have hEq : sSup (∅ : Set Cantor) = botPt := by
      change (if h' : (∅ : Set Cantor).Nonempty then _ else botPt) = botPt
      simp
    rw [hEq]
    exact isLUB_empty_iff.2 fun c ↦ zero_le_val c

/-- `sInf` on `Cantor` is a greatest lower bound. -/
theorem isGLB_sInf' (s : Set Cantor) : IsGLB s (sInf s) := by
  classical
  by_cases h : s.Nonempty
  · have hb : BddBelow (Subtype.val '' s) := ⟨0, by rintro _ ⟨c, -, rfl⟩; exact zero_le_val c⟩
    have hEq : (sInf s).val = sInf (Subtype.val '' s) := by
      change (if h' : s.Nonempty then _ else topPt).val = _
      rw [dite_eq_left_of_eq_true (eq_true h)]
    refine ⟨fun c hc ↦ ?_, fun u hu ↦ ?_⟩
    · change (sInf s).val ≤ c.val
      rw [hEq]
      exact csInf_le hb ⟨c, hc, rfl⟩
    · change u.val ≤ (sInf s).val
      rw [hEq]
      exact le_csInf (h.image _) (by rintro _ ⟨c, hc, rfl⟩; exact hu hc)
  · rw [not_nonempty_iff_eq_empty] at h
    subst h
    have hEq : sInf (∅ : Set Cantor) = topPt := by
      change (if h' : (∅ : Set Cantor).Nonempty then _ else topPt) = topPt
      simp
    rw [hEq]
    exact isGLB_empty_iff.2 fun c ↦ val_le_one c

/-- `Cantor` is a complete lattice. -/
instance instCompleteLattice : CompleteLattice Cantor where
  isLUB_sSup := isLUB_sSup'
  isGLB_sInf := isGLB_sInf'

/-- `Cantor` is a complete linear order. -/
instance instCompleteLinearOrder : CompleteLinearOrder Cantor where
  __ := (inferInstance : LinearOrder Cantor)
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

/-- Every strict left ray in `Cantor` has a countable cofinal subset. -/
theorem exists_countable_cofinal_Iio (a : Cantor) :
    ∃ s ⊆ Iio a, s.Countable ∧ ∀ b < a, ∃ c ∈ s, b ≤ c := by
  classical
  by_cases hmax : ∃ m < a, ∀ b < a, b ≤ m
  · obtain ⟨m, hma, hm⟩ := hmax
    exact ⟨{m}, singleton_subset_iff.2 hma, countable_singleton m, fun b hb ↦ ⟨m, rfl, hm b hb⟩⟩
  · push Not at hmax
    by_cases hne : (Iio a).Nonempty
    · have hsup : ∀ n : ℕ, ∃ c < a, a.val - 1 / ((n : ℝ) + 1) < c.val := by
        intro n
        by_contra hall
        push Not at hall
        have hle : (sSup (Iio a)).val ≤ a.val - 1 / ((n : ℝ) + 1) := by
          have hb : (sSup (Iio a)).val = sSup (Subtype.val '' Iio a) := by
            change (if h' : (Iio a).Nonempty then _ else botPt).val = _
            rw [dite_eq_left_of_eq_true (eq_true hne)]
          rw [hb]
          exact csSup_le (hne.image _) (by rintro _ ⟨c, hc, rfl⟩; exact hall c hc)
        have hlt : sSup (Iio a) < a := by
          have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          exact show (sSup (Iio a)).val < a.val by linarith
        obtain ⟨b, hba, hblt⟩ := hmax (sSup (Iio a)) hlt
        exact not_lt_of_ge (le_sSup (s := Iio a) hba) hblt
      choose u hua hul using hsup
      refine ⟨range u, range_subset_iff.2 hua, countable_range u, fun b hb ↦ ?_⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 (show b.val < a.val from hb))
      refine ⟨u n, mem_range_self n, show b.val ≤ (u n).val by linarith [hul n]⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ False.elim (hne ⟨b, hb⟩)⟩

/-- Every strict right ray in `Cantor` has a countable coinitial subset. -/
theorem exists_countable_coinitial_Ioi (a : Cantor) :
    ∃ s ⊆ Ioi a, s.Countable ∧ ∀ b > a, ∃ c ∈ s, c ≤ b := by
  classical
  by_cases hmin : ∃ m > a, ∀ b > a, m ≤ b
  · obtain ⟨m, hma, hm⟩ := hmin
    exact ⟨{m}, singleton_subset_iff.2 hma, countable_singleton m, fun b hb ↦ ⟨m, rfl, hm b hb⟩⟩
  · push Not at hmin
    by_cases hne : (Ioi a).Nonempty
    · have hinf : ∀ n : ℕ, ∃ c > a, c.val < a.val + 1 / ((n : ℝ) + 1) := by
        intro n
        by_contra hall
        push Not at hall
        have hge : a.val + 1 / ((n : ℝ) + 1) ≤ (sInf (Ioi a)).val := by
          have hb : (sInf (Ioi a)).val = sInf (Subtype.val '' Ioi a) := by
            change (if h' : (Ioi a).Nonempty then _ else topPt).val = _
            rw [dite_eq_left_of_eq_true (eq_true hne)]
          rw [hb]
          exact le_csInf (hne.image _) (by rintro _ ⟨c, hc, rfl⟩; exact hall c hc)
        have hgt : a < sInf (Ioi a) := by
          have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
          exact show a.val < (sInf (Ioi a)).val by linarith
        obtain ⟨b, hba, hblt⟩ := hmin (sInf (Ioi a)) hgt
        exact not_lt_of_ge (sInf_le (s := Ioi a) hba) hblt
      choose u hua hul using hinf
      refine ⟨range u, range_subset_iff.2 hua, countable_range u, fun b hb ↦ ?_⟩
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 (show a.val < b.val from hb))
      refine ⟨u n, mem_range_self n, show (u n).val ≤ b.val by linarith [hul n]⟩
    · exact ⟨∅, empty_subset _, countable_empty, fun b hb ↦ False.elim (hne ⟨b, hb⟩)⟩

/-- Between any two distinct points `c₁ < c₂` of the Cantor set lies an adjacent jump `u < v`
with `Ioo u v = ∅`. -/
theorem exists_jump_between {c₁ c₂ : Cantor} (h : c₁ < c₂) :
    ∃ u v : Cantor, c₁ ≤ u ∧ u < v ∧ v ≤ c₂ ∧ Ioo u v = ∅ := by
  classical
  have hgap : ∃ r : ℝ, c₁.val < r ∧ r < c₂.val ∧ r ∉ _root_.cantorSet := by
    by_contra hall
    push Not at hall
    have hsub : Icc c₁.val c₂.val ⊆ _root_.cantorSet := by
      intro r ⟨h1, h2⟩
      rcases eq_or_lt_of_le h1 with rfl | h1'
      · exact c₁.property
      · rcases eq_or_lt_of_le h2 with rfl | h2'
        · exact c₂.property
        · exact hall r h1' h2'
    have htd : TotallyDisconnectedSpace Cantor :=
      cantorSetHomeomorphNatToBool.symm.totallyDisconnectedSpace
    have hconn : IsPreconnected (Subtype.val ⁻¹' Icc c₁.val c₂.val : Set Cantor) := by
      have himg : Subtype.val '' (Subtype.val ⁻¹' Icc c₁.val c₂.val : Set Cantor) =
          Icc c₁.val c₂.val := by
        ext r
        constructor
        · rintro ⟨x, hx, rfl⟩; exact hx
        · intro hr; exact ⟨⟨r, hsub hr⟩, hr, rfl⟩
      rw [← IsInducing.subtypeVal.isPreconnected_image, himg]
      exact isPreconnected_Icc
    have hsubsing := htd.isTotallyDisconnected_univ _ (subset_univ _) hconn
    have h1 : c₁ ∈ (Subtype.val ⁻¹' Icc c₁.val c₂.val : Set Cantor) := ⟨le_rfl, le_of_lt h⟩
    have h2 : c₂ ∈ (Subtype.val ⁻¹' Icc c₁.val c₂.val : Set Cantor) := ⟨le_of_lt h, le_rfl⟩
    exact h.ne (hsubsing h1 h2)
  obtain ⟨r, hr1, hr2, hrnot⟩ := hgap
  let L : Set Cantor := {c : Cantor | c.val ≤ r}
  let R : Set Cantor := {c : Cantor | r ≤ c.val}
  have hLne : L.Nonempty := ⟨c₁, le_of_lt hr1⟩
  have hRne : R.Nonempty := ⟨c₂, le_of_lt hr2⟩
  let u : Cantor := sSup L
  let v : Cantor := sInf R
  have hu_le_r : u.val ≤ r := by
    have hEq : u.val = sSup (Subtype.val '' L) := by
      change (if h' : L.Nonempty then _ else botPt).val = _
      rw [dite_eq_left_of_eq_true (eq_true hLne)]
    rw [hEq]
    exact csSup_le (hLne.image _) (by rintro _ ⟨c, hc, rfl⟩; exact hc)
  have hr_le_v : r ≤ v.val := by
    have hEq : v.val = sInf (Subtype.val '' R) := by
      change (if h' : R.Nonempty then _ else topPt).val = _
      rw [dite_eq_left_of_eq_true (eq_true hRne)]
    rw [hEq]
    exact le_csInf (hRne.image _) (by rintro _ ⟨c, hc, rfl⟩; exact hc)
  have hu_lt_r : u.val < r := lt_of_le_of_ne hu_le_r fun heq ↦ hrnot (heq ▸ u.property)
  have hr_lt_v : r < v.val := lt_of_le_of_ne hr_le_v fun heq ↦ hrnot (heq.symm ▸ v.property)
  refine ⟨u, v, le_sSup (le_of_lt hr1), hu_lt_r.trans hr_lt_v, sInf_le (le_of_lt hr2), ?_⟩
  ext w
  simp only [mem_Ioo, mem_empty_iff_false, iff_false, not_and, not_lt]
  intro huw
  rcases le_or_gt w.val r with hwr | hrw
  · exact False.elim (not_lt_of_ge (le_sSup (s := L) hwr) huw)
  · exact sInf_le (s := R) (le_of_lt hrw)

/-- The Cantor set has no isolated points in its order topology: every open interval around `c`
contains another point of `Cantor`. -/
theorem exists_ne_in_Ioo {c : Cantor} {a b : ℝ} (ha : a < c.val) (hb : c.val < b) :
    ∃ c' : Cantor, c' ≠ c ∧ a < c'.val ∧ c'.val < b := by
  classical
  let e : (ℕ → Bool) ≃ₜ Cantor := cantorSetHomeomorphNatToBool.symm
  let U : Set Cantor := {d : Cantor | a < d.val ∧ d.val < b}
  have hUo : IsOpen U :=
    (isOpen_lt continuous_const continuous_subtypeVal).inter
      (isOpen_lt continuous_subtypeVal continuous_const)
  have hcU : c ∈ U := ⟨ha, hb⟩
  have hpre : IsOpen (e ⁻¹' U) := hUo.preimage e.continuous
  obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hpre (e.symm c) (by simpa using hcU)
  obtain ⟨n, hnF⟩ := Infinite.exists_notMem_finset F
  let y : ℕ → Bool := fun m ↦ if m = n then !(e.symm c m) else e.symm c m
  have hyU : e y ∈ U := hFt fun m hm ↦ by
    have hmn : m ≠ n := fun h ↦ hnF (h ▸ hm)
    simpa only [y, hmn, ite_false] using (ht m hm).2
  have hyne : e y ≠ c := fun h ↦ by
    have h1 : y = e.symm c := by simpa using congrArg e.symm h
    have h2 := congrFun h1 n
    simp only [y, ite_true] at h2
    cases h3 : e.symm c n <;> simp [h3] at h2
  exact ⟨e y, hyne, hyU.1, hyU.2⟩

end Cantor

/-- The lexicographic product `[0, 1] ×ₗ C` of the unit interval and the Cantor set, in `Type`. -/
abbrev Space : Type := unitInterval ×ₗ Cantor

/-- `[0, 1] ×ₗ C` carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace Space := Preorder.topology _

/-- The topology of `[0, 1] ×ₗ C` is its order topology. -/
instance instOrderTopology : OrderTopology Space := ⟨rfl⟩

/-- `[0, 1] ×ₗ C` is a complete linear order. -/
instance instCompleteLinearOrder : CompleteLinearOrder Space :=
  ProdLex.instCompleteLinearOrder

/-- `[0, 1] ×ₗ C` is compact. -/
theorem compactSpace : CompactSpace Space := compactSpace_of_completeLinearOrder

/-- `[0, 1] ×ₗ C` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `[0, 1] ×ₗ C` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨toLex (0, Cantor.botPt)⟩

/-- `[0, 1] ×ₗ C` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨toLex (0, Cantor.botPt), toLex (1, Cantor.topPt),
    fun h ↦ zero_ne_one (congrArg (fun p : Space ↦ (ofLex p).1) h)⟩⟩

/-- `[0, 1] ×ₗ C` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- `[0, 1] ×ₗ C` is first countable. -/
theorem firstCountableTopology : FirstCountableTopology Space :=
  firstCountableTopology_of_countable_cofinal
    (ProdLex.exists_countable_cofinal_Iio
      TopologyByExample.exists_countable_cofinal_Iio Cantor.exists_countable_cofinal_Iio)
    (ProdLex.exists_countable_coinitial_Ioi
      TopologyByExample.exists_countable_coinitial_Ioi Cantor.exists_countable_coinitial_Ioi)

/-- Between any two points `p < q` in `[0, 1] ×ₗ C` lies an adjacent jump `u < v` with
`Ioo u v = ∅`. -/
private theorem exists_jump_between {p q : Space} (hpq : p < q) :
    ∃ u v : Space, p ≤ u ∧ u < v ∧ v ≤ q ∧ Ioo u v = ∅ := by
  obtain ⟨⟨x₁, c₁⟩, rfl⟩ := toLex.surjective p
  obtain ⟨⟨x₂, c₂⟩, rfl⟩ := toLex.surjective q
  rcases Prod.Lex.toLex_lt_toLex.1 hpq with hx | ⟨rfl, hc⟩
  · obtain ⟨z, hz1, hz2⟩ := exists_between hx
    refine ⟨toLex (z, Cantor.thirdPt), toLex (z, Cantor.twoThirdsPt),
      Prod.Lex.toLex_le_toLex.2 (Or.inl hz1),
      Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, show (1 / 3 : ℝ) < 2 / 3 by norm_num⟩),
      Prod.Lex.toLex_le_toLex.2 (Or.inl hz2), ?_⟩
    ext w
    simp only [mem_Ioo, mem_empty_iff_false, iff_false]
    rintro ⟨h1, h2⟩
    have hfst : (ofLex w).1 = z := ProdLex.fst_eq_of_mem_Ioo ⟨h1, h2⟩
    obtain ⟨⟨z', c'⟩, rfl⟩ := toLex.surjective w
    change z' = z at hfst
    subst hfst
    have hc1 : (1 / 3 : ℝ) < c'.val := by
      rcases Prod.Lex.toLex_lt_toLex.1 h1 with hlt | ⟨-, hc'⟩
      · exact False.elim (lt_irrefl _ hlt)
      · exact hc'
    have hc2 : c'.val < 2 / 3 := by
      rcases Prod.Lex.toLex_lt_toLex.1 h2 with hlt | ⟨-, hc'⟩
      · exact False.elim (lt_irrefl _ hlt)
      · exact hc'
    exact Cantor.not_mem_Ioo_third_twoThirds hc1 hc2 c'.property
  · obtain ⟨u, v, h1, huv, h2, hemp⟩ := Cantor.exists_jump_between hc
    refine ⟨toLex (x₁, u), toLex (x₁, v),
      Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, h1⟩),
      Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, huv⟩),
      Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, h2⟩), ?_⟩
    ext w
    simp only [mem_Ioo, mem_empty_iff_false, iff_false]
    rintro ⟨hw1, hw2⟩
    have hfst : (ofLex w).1 = x₁ := ProdLex.fst_eq_of_mem_Ioo ⟨hw1, hw2⟩
    obtain ⟨⟨z', c'⟩, rfl⟩ := toLex.surjective w
    change z' = x₁ at hfst
    subst hfst
    have hc1 : u < c' := by
      rcases Prod.Lex.toLex_lt_toLex.1 hw1 with hlt | ⟨-, hc'⟩
      · exact False.elim (lt_irrefl _ hlt)
      · exact hc'
    have hc2 : c' < v := by
      rcases Prod.Lex.toLex_lt_toLex.1 hw2 with hlt | ⟨-, hc'⟩
      · exact False.elim (lt_irrefl _ hlt)
      · exact hc'
    have hmem : c' ∈ Ioo u v := ⟨hc1, hc2⟩
    rw [hemp] at hmem
    exact hmem

/-- `[0, 1] ×ₗ C` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  refine ZeroDimensionalSpace.of_isTopologicalBasis (u := {U : Set Space | IsClopen U})
    (fun _ h ↦ h) (isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.isOpen) fun x W hxW hWo ↦ ?_)
  have hjump_clopen : ∀ {u v : Space}, u < v → Ioo u v = ∅ →
      IsClopen (Ioi u) ∧ IsClopen (Iio v) := by
    intro u v huv hemp
    have h1 : Ioi u = Ici v := by
      ext y
      simp only [mem_Ioi, mem_Ici]
      refine ⟨fun huy ↦ ?_, fun hvy ↦ huv.trans_le hvy⟩
      by_contra hlt
      have hy : y ∈ Ioo u v := ⟨huy, lt_of_not_ge hlt⟩
      rw [hemp] at hy
      exact hy
    have h2 : Iio v = Iic u := by
      ext y
      simp only [mem_Iio, mem_Iic]
      refine ⟨fun hyv ↦ ?_, fun hyu ↦ hyu.trans_lt huv⟩
      by_contra hlt
      have hy : y ∈ Ioo u v := ⟨lt_of_not_ge hlt, hyv⟩
      rw [hemp] at hy
      exact hy
    exact ⟨⟨h1 ▸ isClosed_Ici, isOpen_Ioi⟩, ⟨h2 ▸ isClosed_Iic, isOpen_Iio⟩⟩
  rcases CompactHausdorff.orderTopology_nhds_cases (hWo.mem_nhds hxW) with
      huniv | ⟨a, hax, haW⟩ | ⟨b, hxb, hbW⟩ | ⟨a, b, hax, hxb, habW⟩
  · exact ⟨univ, isClopen_univ, mem_univ x, fun y _ ↦ huniv y⟩
  · obtain ⟨u, v, hau, huv, hvx, hemp⟩ := exists_jump_between hax
    exact ⟨Ioi u, (hjump_clopen huv hemp).1, huv.trans_le hvx,
      fun y hy ↦ haW (hau.trans_lt hy)⟩
  · obtain ⟨u, v, hxu, huv, hvb, hemp⟩ := exists_jump_between hxb
    exact ⟨Iio v, (hjump_clopen huv hemp).2, hxu.trans_lt huv,
      fun y hy ↦ hbW (hy.trans_le hvb)⟩
  · obtain ⟨u₁, v₁, hau₁, hu₁v₁, hv₁x, hemp₁⟩ := exists_jump_between hax
    obtain ⟨u₂, v₂, hxu₂, hu₂v₂, hv₂b, hemp₂⟩ := exists_jump_between hxb
    exact ⟨Ioi u₁ ∩ Iio v₂, (hjump_clopen hu₁v₁ hemp₁).1.inter (hjump_clopen hu₂v₂ hemp₂).2,
      ⟨hu₁v₁.trans_le hv₁x, hxu₂.trans_lt hu₂v₂⟩,
      fun y ⟨hy1, hy2⟩ ↦ habW ⟨hau₁.trans_lt hy1, hy2.trans_le hv₂b⟩⟩

/-- `[0, 1] ×ₗ C` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable :=
  ProdLex.not_countableChainCondition
    (a := Cantor.botPt) (b := Cantor.thirdPt) (c := Cantor.topPt)
    (show (0 : ℝ) < 1 / 3 by norm_num) (show (1 / 3 : ℝ) < 1 by norm_num)

/-- `[0, 1] ×ₗ C` is not scattered: the fibre `{0} × C` has no isolated points. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  intro h
  let K : Set Space := range fun c : Cantor ↦ toLex ((0 : unitInterval), c)
  have hKne : K.Nonempty := ⟨toLex (0, Cantor.botPt), ⟨Cantor.botPt, rfl⟩⟩
  refine hKne.ne_empty (h.eq_empty_of_preperfect K ?_)
  rw [preperfect_iff_nhds]
  rintro _ ⟨c, rfl⟩ U hU
  rcases CompactHausdorff.orderTopology_nhds_cases hU with
      huniv | ⟨a, ha, haU⟩ | ⟨b, hb, hbU⟩ | ⟨a, b, ha, hb, habU⟩
  · have hne : Cantor.botPt ≠ Cantor.topPt := fun heq ↦
      zero_ne_one (congrArg Subtype.val heq)
    by_cases hc : c = Cantor.botPt
    · exact ⟨toLex (0, Cantor.topPt), ⟨huniv _, ⟨Cantor.topPt, rfl⟩⟩,
        fun heq ↦ hne (hc ▸ (Prod.mk.inj (toLex.injective heq)).2).symm⟩
    · exact ⟨toLex (0, Cantor.botPt), ⟨huniv _, ⟨Cantor.botPt, rfl⟩⟩,
        fun heq ↦ hc (Prod.mk.inj (toLex.injective heq)).2.symm⟩
  · obtain ⟨⟨x, d⟩, rfl⟩ := toLex.surjective a
    rcases Prod.Lex.toLex_lt_toLex.1 ha with hlt | ⟨hx0, hdc⟩
    · exact False.elim (not_lt_of_ge (unitInterval.nonneg' (t := x)) hlt)
    · change x = 0 at hx0
      subst hx0
      obtain ⟨c', hc'ne, hc'1, _⟩ :=
        Cantor.exists_ne_in_Ioo (c := c) (a := d.val) (b := c.val + 1) hdc (by linarith)
      exact ⟨toLex (0, c'), ⟨haU (Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hc'1⟩)), ⟨c', rfl⟩⟩,
        fun heq ↦ hc'ne (Prod.mk.inj (toLex.injective heq)).2⟩
  · obtain ⟨⟨x, d⟩, rfl⟩ := toLex.surjective b
    rcases Prod.Lex.toLex_lt_toLex.1 hb with hlt | ⟨hx0, hcd⟩
    · obtain ⟨c', hc'ne, _, _⟩ :=
        Cantor.exists_ne_in_Ioo (c := c) (a := c.val - 1) (b := c.val + 1)
          (by linarith) (by linarith)
      exact ⟨toLex (0, c'), ⟨hbU (Prod.Lex.toLex_lt_toLex.2 (Or.inl hlt)), ⟨c', rfl⟩⟩,
        fun heq ↦ hc'ne (Prod.mk.inj (toLex.injective heq)).2⟩
    · change 0 = x at hx0
      subst hx0
      obtain ⟨c', hc'ne, _, hc'2⟩ :=
        Cantor.exists_ne_in_Ioo (c := c) (a := c.val - 1) (b := d.val) (by linarith) hcd
      exact ⟨toLex (0, c'), ⟨hbU (Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hc'2⟩)), ⟨c', rfl⟩⟩,
        fun heq ↦ hc'ne (Prod.mk.inj (toLex.injective heq)).2⟩
  · obtain ⟨⟨x₁, d₁⟩, rfl⟩ := toLex.surjective a
    obtain ⟨⟨x₂, d₂⟩, rfl⟩ := toLex.surjective b
    rcases Prod.Lex.toLex_lt_toLex.1 ha with hlt | ⟨hx1, hd₁c⟩
    · exact False.elim (not_lt_of_ge (unitInterval.nonneg' (t := x₁)) hlt)
    · change x₁ = 0 at hx1
      subst hx1
      rcases Prod.Lex.toLex_lt_toLex.1 hb with hlt | ⟨hx2, hcd₂⟩
      · obtain ⟨c', hc'ne, hc'1, _⟩ :=
          Cantor.exists_ne_in_Ioo (c := c) (a := d₁.val) (b := c.val + 1) hd₁c (by linarith)
        exact ⟨toLex (0, c'),
          ⟨habU ⟨Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hc'1⟩),
            Prod.Lex.toLex_lt_toLex.2 (Or.inl hlt)⟩, ⟨c', rfl⟩⟩,
          fun heq ↦ hc'ne (Prod.mk.inj (toLex.injective heq)).2⟩
      · change 0 = x₂ at hx2
        subst hx2
        obtain ⟨c', hc'ne, hc'1, hc'2⟩ :=
          Cantor.exists_ne_in_Ioo (c := c) (a := d₁.val) (b := d₂.val) hd₁c hcd₂
        exact ⟨toLex (0, c'),
          ⟨habU ⟨Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hc'1⟩),
            Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hc'2⟩)⟩, ⟨c', rfl⟩⟩,
          fun heq ↦ hc'ne (Prod.mk.inj (toLex.injective heq)).2⟩

/-- `[0, 1] ×ₗ C` has cardinality at most `𝔠`. -/
theorem cardinalityAtMostContinuum : #Space ≤ 𝔠 := by
  have heq : Space ≃ unitInterval × Cantor := ofLex
  rw [Cardinal.mk_congr heq, Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id,
    Cardinal.mk_unitInterval]
  have hC : #Cantor ≤ 𝔠 :=
    (Cardinal.mk_subtype_le _).trans_eq Cardinal.mk_real
  exact (mul_le_mul_right hC 𝔠).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)

/-- `[0, 1] ×ₗ C` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  have : CompactSpace Space := compactSpace
  CompactHausdorff.compact_t2_cardinalityAtMostContinuum_weight cardinalityAtMostContinuum

/-- `[0, 1] ×ₗ C` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ZeroDimensionalSpace Space := zeroDimensionalSpace
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `[0, 1] ×ₗ C` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  have : CompactSpace Space := compactSpace
  have : FirstCountableTopology Space := firstCountableTopology
  have : SeqCompactSpace Space := inferInstance
  have hinf : ¬Finite Space := fun _ ↦
    not_countableChainCondition (fun S _ _ ↦ Set.to_countable S)
  exact CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence hinf

end LexicographicIntervalCantor

/-! ### 3. Closed long ray of length `𝔠⁺` (`WithTop (CPlus ×ₗ [0, 1))`) -/

namespace ClosedLongRayCPlus

open Prod.Lex

/-- The open-ended long ray of length `𝔠⁺`: `CPlus ×ₗ [0, 1)` in `Type`. -/
abbrev LongRayCPlus : Type := ClosedOrdinalCPlus.CPlus ×ₗ Ico (0 : ℝ) 1

namespace LongRayCPlus

/-- The long ray of length `𝔠⁺` carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace LongRayCPlus := Preorder.topology _

/-- The topology of `LongRayCPlus` is its order topology. -/
instance instOrderTopology : OrderTopology LongRayCPlus := ⟨rfl⟩

/-- The least point `(0, 0)` of `LongRayCPlus`. -/
instance instOrderBot : OrderBot LongRayCPlus where
  bot := toLex (⊥, icoZero)
  bot_le p := by
    obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
    exact toLex_le_toLex'.2 ⟨bot_le, fun _ ↦ icoZero_le t⟩

/-- `LongRayCPlus` has no greatest element. -/
instance instNoMaxOrder : NoMaxOrder LongRayCPlus := inferInstance

/-- `LongRayCPlus` is nonempty. -/
instance instInhabited : Inhabited LongRayCPlus := ⟨⊥⟩

/-- `LongRayCPlus` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered LongRayCPlus := inferInstance

/-- `LongRayCPlus` is conditionally complete: every nonempty bounded-above subset has a least
upper bound. -/
theorem exists_isLUB (s : Set LongRayCPlus) (hs : s.Nonempty) (hb : BddAbove s) :
    ∃ x, IsLUB s x := by
  set A : Set ClosedOrdinalCPlus.CPlus := (fun p : LongRayCPlus ↦ (ofLex p).1) '' s
  have hAne : A.Nonempty := hs.image _
  have hAb : BddAbove A := by
    obtain ⟨u, hu⟩ := hb
    exact ⟨(ofLex u).1, by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hu hp)⟩
  set a := sSup A
  have hle (p) (hp : p ∈ s) : (ofLex p).1 ≤ a := le_csSup hAb ⟨p, hp, rfl⟩
  have hge (v : LongRayCPlus) (hv : v ∈ upperBounds s) : a ≤ (ofLex v).1 :=
    csSup_le hAne (by rintro _ ⟨p, hp, rfl⟩; exact monotone_fst _ _ (hv hp))
  by_cases haA : a ∈ A
  · set T : Set ℝ := {r | ∃ p ∈ s, (ofLex p).1 = a ∧ ((ofLex p).2 : ℝ) = r}
    obtain ⟨p₀, hp₀, hp₀a⟩ := haA
    have hTne : T.Nonempty := ⟨_, p₀, hp₀, hp₀a, rfl⟩
    have hTb : BddAbove T := ⟨1, by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.2.le⟩
    have hτ0 : 0 ≤ sSup T := (ofLex p₀).2.property.1.trans (le_csSup hTb ⟨p₀, hp₀, hp₀a, rfl⟩)
    have hτ1 : sSup T ≤ 1 :=
      csSup_le hTne (by rintro _ ⟨p, -, -, rfl⟩; exact (ofLex p).2.property.2.le)
    have hτv (w : Ico (0 : ℝ) 1) (hv : toLex (a, w) ∈ upperBounds s) : sSup T ≤ w := by
      refine csSup_le hTne ?_
      rintro _ ⟨p, hp, hpa, rfl⟩
      obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      rcases toLex_le_toLex.1 (hv hp) with h | ⟨-, h⟩
      · exact absurd hpa h.ne
      · exact h
    rcases hτ1.lt_or_eq with hτ1 | hτ1
    · refine ⟨toLex (a, ⟨sSup T, hτ0, hτ1⟩), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        rcases (hle _ hp).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · exact toLex_le_toLex.2 (Or.inr ⟨h, le_csSup hTb ⟨_, hp, h, rfl⟩⟩)
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex.2 (Or.inl h)
        · change a = y at h
          subst h
          exact toLex_le_toLex.2 (Or.inr ⟨rfl, hτv w hv⟩)
    · refine ⟨toLex (Order.succ a, icoZero), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
      · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
        exact toLex_le_toLex.2 (Or.inl ((hle _ hp).trans_lt (Order.lt_succ a)))
      · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
        rcases (hge _ hv).lt_or_eq with h | h
        · exact toLex_le_toLex'.2 ⟨Order.succ_le_of_lt h, fun _ ↦ icoZero_le w⟩
        · change a = y at h
          subst h
          exact absurd (hτv w hv) (not_le.2 (by rw [hτ1]; exact w.property.2))
  · refine ⟨toLex (a, icoZero), fun p hp ↦ ?_, fun v hv ↦ ?_⟩
    · obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
      refine toLex_le_toLex.2 (Or.inl ((hle _ hp).lt_of_ne ?_))
      rintro rfl
      exact haA ⟨_, hp, rfl⟩
    · obtain ⟨⟨y, w⟩, rfl⟩ := toLex.surjective v
      exact toLex_le_toLex'.2 ⟨hge _ hv, fun _ ↦ icoZero_le w⟩

/-- `LongRayCPlus` is a conditionally complete linear order with a least element. -/
instance instConditionallyCompleteLinearOrderBot :
    ConditionallyCompleteLinearOrderBot LongRayCPlus :=
  conditionallyCompleteLinearOrderBotOfExistsIsLUB LongRayCPlus exists_isLUB

/-- Every countable subset of `LongRayCPlus` is bounded above. -/
theorem bddAbove_of_countable {s : Set LongRayCPlus} (hs : s.Countable) : BddAbove s := by
  obtain ⟨c, hc⟩ :=
    ClosedOrdinalCPlus.CPlus.bddAbove_of_countable (hs.image fun p : LongRayCPlus ↦ (ofLex p).1)
  refine ⟨toLex (Order.succ c, icoZero), fun p hp ↦ ?_⟩
  obtain ⟨⟨x, t⟩, rfl⟩ := toLex.surjective p
  exact toLex_le_toLex.2 (Or.inl ((hc ⟨_, hp, rfl⟩).trans_lt (Order.lt_succ c)))

end LongRayCPlus

/-- The closed long ray of length `𝔠⁺`, realized in `Type` as `WithTop LongRayCPlus`. -/
abbrev Space : Type := WithTop LongRayCPlus

/-- `Space` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered Space where
  dense a b hab := by
    induction a using WithTop.recTopCoe with
    | top => exact False.elim (not_top_lt hab)
    | coe x =>
      induction b using WithTop.recTopCoe with
      | top =>
        obtain ⟨y, hxy⟩ := exists_gt x
        exact ⟨y, WithTop.coe_lt_coe.2 hxy, WithTop.coe_lt_top y⟩
      | coe y =>
        obtain ⟨z, hxz, hzy⟩ := exists_between (WithTop.coe_lt_coe.1 hab)
        exact ⟨z, WithTop.coe_lt_coe.2 hxz, WithTop.coe_lt_coe.2 hzy⟩

/-- The closed long ray of length `𝔠⁺` is compact. -/
theorem compactSpace : CompactSpace Space := compactSpace_withTop

/-- The closed long ray of length `𝔠⁺` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The closed long ray of length `𝔠⁺` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨⊤⟩

/-- The closed long ray of length `𝔠⁺` is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  ⟨⟨((⊥ : LongRayCPlus) : Space), ⊤, WithTop.coe_ne_top⟩⟩

/-- The closed long ray of length `𝔠⁺` is connected. -/
theorem preconnectedSpace : PreconnectedSpace Space := inferInstance

/-- The closed long ray of length `𝔠⁺` is connected (as `ConnectedSpace`). -/
theorem connectedSpace : ConnectedSpace Space := ⟨nonempty⟩

/-- The closed long ray of length `𝔠⁺` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The closed long ray of length `𝔠⁺` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := by
  intro hle
  let emb : ClosedOrdinalCPlus.CPlus → Space := fun α ↦ (toLex (α, icoZero) : LongRayCPlus)
  have hemb : Injective emb := fun α₁ α₂ h ↦
    (Prod.mk.inj (toLex.injective (WithTop.coe_injective h))).1
  exact ClosedOrdinalCPlus.CPlus.not_card_le_continuum
    ((Cardinal.mk_le_of_injective hemb).trans hle)

/-- The closed long ray of length `𝔠⁺` does not have weight at most `𝔠`: the open intervals
`((α, 0), (α, 1/2))` for `α : CPlus` are `𝔠⁺`-many pairwise disjoint nonempty open sets. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨⟨B, hB, hBcard⟩⟩
  let U : ClosedOrdinalCPlus.CPlus → Set Space := fun α ↦
    Ioo ((toLex (α, icoZero) : LongRayCPlus) : Space)
      ((toLex (α, icoHalf) : LongRayCPlus) : Space)
  have hpick : ∀ α : ClosedOrdinalCPlus.CPlus, ∃ b : B, b.val.Nonempty ∧ b.val ⊆ U α := by
    intro α
    let mid : Space := (toLex (α, ⟨1 / 4, by norm_num, by norm_num⟩) : LongRayCPlus)
    have hmid : mid ∈ U α :=
      ⟨WithTop.coe_lt_coe.2 (toLex_lt_toLex.2 (Or.inr ⟨rfl, show (0 : ℝ) < 1 / 4 by norm_num⟩)),
        WithTop.coe_lt_coe.2
          (toLex_lt_toLex.2 (Or.inr ⟨rfl, show (1 / 4 : ℝ) < 1 / 2 by norm_num⟩))⟩
    obtain ⟨V, hVB, hmidV, hVU⟩ := hB.isOpen_iff.1 isOpen_Ioo mid hmid
    exact ⟨⟨V, hVB⟩, ⟨mid, hmidV⟩, hVU⟩
  choose φ hφne hφsub using hpick
  have hφ_inj : Injective φ := by
    intro α₁ α₂ h
    obtain ⟨x, hx⟩ := hφne α₁
    have hx1 : x ∈ U α₁ := hφsub α₁ hx
    have hx2 : x ∈ U α₂ := hφsub α₂ (h ▸ hx)
    induction x using WithTop.recTopCoe with
    | top => exact False.elim (not_top_lt hx1.2)
    | coe p =>
      have h1 : (ofLex p).1 = α₁ :=
        ProdLex.fst_eq_of_mem_Ioo ⟨WithTop.coe_lt_coe.1 hx1.1, WithTop.coe_lt_coe.1 hx1.2⟩
      have h2 : (ofLex p).1 = α₂ :=
        ProdLex.fst_eq_of_mem_Ioo ⟨WithTop.coe_lt_coe.1 hx2.1, WithTop.coe_lt_coe.1 hx2.2⟩
      exact h1.symm.trans h2
  exact ClosedOrdinalCPlus.CPlus.not_card_le_continuum
    ((Cardinal.mk_le_of_injective hφ_inj).trans hBcard)

/-- The closed long ray of length `𝔠⁺` does not have countable tightness: `⊤` lies in the closure
of `LongRayCPlus`, yet every countable subset of `LongRayCPlus` is bounded above. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := by
  rintro ⟨hCT⟩
  let A : Set Space := range (WithTop.some : LongRayCPlus → Space)
  have htop_cl : (⊤ : Space) ∈ closure A := by
    rw [mem_closure_iff]
    intro U hUo htopU
    rcases CompactHausdorff.orderTopology_nhds_cases (hUo.mem_nhds htopU) with
      hall | ⟨a, ha, hsub⟩ | ⟨b, hb, _⟩ | ⟨_, b, _, hb, _⟩
    · exact ⟨((⊥ : LongRayCPlus) : Space), hall _, ⟨⊥, rfl⟩⟩
    · induction a using WithTop.recTopCoe with
      | top => exact False.elim (lt_irrefl (⊤ : Space) ha)
      | coe p =>
        obtain ⟨q, hpq⟩ := exists_gt p
        exact ⟨(q : Space), hsub (WithTop.coe_lt_coe.2 hpq), ⟨q, rfl⟩⟩
    · exact False.elim (not_top_lt hb)
    · exact False.elim (not_top_lt hb)
  obtain ⟨C, hCA, hCc, htopC⟩ := hCT A ⊤ htop_cl
  let S : Set LongRayCPlus := (WithTop.some : LongRayCPlus → Space) ⁻¹' C
  have hSc : S.Countable := hCc.preimage WithTop.coe_injective
  obtain ⟨b, hb⟩ := LongRayCPlus.bddAbove_of_countable hSc
  obtain ⟨x, hxIoi, hxC⟩ := mem_closure_iff.1 htopC (Ioi (b : Space)) isOpen_Ioi
    (WithTop.coe_lt_top b)
  rcases hCA hxC with ⟨p, rfl⟩
  exact not_lt_of_ge (hb hxC) (WithTop.coe_lt_coe.1 hxIoi)

/-- The closed long ray of length `𝔠⁺` does not satisfy the countable chain condition. -/
theorem not_countableChainCondition :
    ¬∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  intro h
  let U : ClosedOrdinalCPlus.CPlus → Set Space := fun α ↦
    Ioo ((toLex (α, icoZero) : LongRayCPlus) : Space)
      ((toLex (α, icoHalf) : LongRayCPlus) : Space)
  have hne : ∀ α, (U α).Nonempty := fun α ↦
    ⟨(toLex (α, ⟨1 / 4, by norm_num, by norm_num⟩) : LongRayCPlus),
      WithTop.coe_lt_coe.2 (toLex_lt_toLex.2 (Or.inr ⟨rfl, show (0 : ℝ) < 1 / 4 by norm_num⟩)),
      WithTop.coe_lt_coe.2
        (toLex_lt_toLex.2 (Or.inr ⟨rfl, show (1 / 4 : ℝ) < 1 / 2 by norm_num⟩))⟩
  have hdisj : ∀ {α₁ α₂}, α₁ ≠ α₂ → Disjoint (U α₁) (U α₂) := fun {α₁ α₂} hne' ↦
    disjoint_left.2 fun x hx1 hx2 ↦ by
      induction x using WithTop.recTopCoe with
      | top => exact not_top_lt hx1.2
      | coe p =>
        have h1 : (ofLex p).1 = α₁ :=
          ProdLex.fst_eq_of_mem_Ioo ⟨WithTop.coe_lt_coe.1 hx1.1, WithTop.coe_lt_coe.1 hx1.2⟩
        have h2 : (ofLex p).1 = α₂ :=
          ProdLex.fst_eq_of_mem_Ioo ⟨WithTop.coe_lt_coe.1 hx2.1, WithTop.coe_lt_coe.1 hx2.2⟩
        exact hne' (h1.symm.trans h2)
  have hU_inj : Injective U := fun α₁ α₂ heq ↦ by
    by_contra hne'
    obtain ⟨x, hx⟩ := hne α₁
    exact (disjoint_left.1 (hdisj hne')) hx (heq ▸ hx)
  have hcnt : (range U).Countable := h (range U)
    (forall_mem_range.2 fun α ↦ ⟨isOpen_Ioo, hne α⟩)
    (by
      rintro _ ⟨α₁, rfl⟩ _ ⟨α₂, rfl⟩ hne'
      exact hdisj fun heq ↦ hne' (heq ▸ rfl))
  have hCcnt : (Set.univ : Set ClosedOrdinalCPlus.CPlus).Countable :=
    countable_of_injective_of_countable_image hU_inj.injOn (by simpa using hcnt)
  have : Countable ClosedOrdinalCPlus.CPlus := countable_univ_iff.1 hCcnt
  exact ClosedOrdinalCPlus.CPlus.not_card_le_continuum
    (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)

/-- The closed long ray of length `𝔠⁺` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  let f : ℕ → Space := fun n ↦
    (toLex ((⊥ : ClosedOrdinalCPlus.CPlus),
      ⟨1 / ((n : ℝ) + 2), by positivity, by
        rw [div_lt_one (by positivity)]; linarith⟩) : LongRayCPlus)
  have hf_anti : StrictAnti f := fun m n hmn ↦
    WithTop.coe_lt_coe.2 <| toLex_lt_toLex.2 <| Or.inr ⟨rfl,
      one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.add_lt_add_right hmn 2)⟩
  exact ⟨⟨f, ⨅ n, f n, hf_anti.injective, tendsto_atTop_iInf hf_anti.antitone⟩⟩

end ClosedLongRayCPlus

/-! ### 4. Lexicographic cube `{0, 1}^κ` for `κ = min {λ | 𝔠 < 2^λ}` -/

namespace LexicographicCubeKappa

/-- The least cardinal `κ` with `𝔠 < 2 ^ κ`. In ZFC, `ℵ₀ < κ ≤ 𝔠` and every `μ < κ` satisfies
`2 ^ μ ≤ 𝔠`. -/
def kappa : Cardinal.{0} := sInf {c : Cardinal.{0} | 𝔠 < 2 ^ c}

/-- `𝔠 < 2 ^ kappa`. -/
theorem continuum_lt_two_pow_kappa : 𝔠 < 2 ^ kappa :=
  csInf_mem (s := {c : Cardinal.{0} | 𝔠 < 2 ^ c}) ⟨𝔠, Cardinal.cantor 𝔠⟩

/-- `kappa ≤ 𝔠`. -/
theorem kappa_le_continuum : kappa ≤ 𝔠 :=
  csInf_le (OrderBot.bddBelow _) (Cardinal.cantor 𝔠)

/-- `ℵ₀ < kappa`. -/
theorem aleph0_lt_kappa : ℵ₀ < kappa := by
  by_contra hle
  have hpow : (2 : Cardinal.{0}) ^ kappa ≤ 𝔠 :=
    (Cardinal.power_le_power_left two_ne_zero (le_of_not_gt hle)).trans_eq
      Cardinal.two_power_aleph0
  exact not_lt_of_ge hpow continuum_lt_two_pow_kappa

/-- Every cardinal strictly below `kappa` has `2 ^ μ ≤ 𝔠`. -/
theorem two_pow_le_continuum_of_lt_kappa {μ : Cardinal.{0}} (h : μ < kappa) : 2 ^ μ ≤ 𝔠 :=
  le_of_not_gt fun hgt ↦ not_lt_of_ge (csInf_le (OrderBot.bddBelow _) hgt) h

/-- A `Type 0` well-ordered index set of cardinality at least `kappa` (and at most `𝔠`) whose
strict initial segments all have cardinality strictly below `kappa`. -/
def KappaIdx : Type := {x : ℝ // #{y : ℝ | WellOrderingRel y x} < kappa}

namespace KappaIdx

private theorem wo : IsWellOrder ℝ WellOrderingRel := inferInstance

/-- The well-order linear order on `KappaIdx` inherited from `WellOrderingRel` on `ℝ`. -/
instance instLinearOrder : LinearOrder KappaIdx where
  le a b := WellOrderingRel a.val b.val ∨ a = b
  lt a b := WellOrderingRel a.val b.val
  le_refl _ := Or.inr rfl
  le_trans a b c hab hbc := by
    rcases hab with h1 | rfl
    · rcases hbc with h2 | rfl
      · exact Or.inl (_root_.trans h1 h2)
      · exact Or.inl h1
    · exact hbc
  lt_iff_le_not_ge a b := by
    constructor
    · intro h
      refine ⟨Or.inl h, fun hba ↦ ?_⟩
      rcases hba with h' | rfl
      · exact irrefl_of WellOrderingRel _ (_root_.trans h h')
      · exact irrefl_of WellOrderingRel _ h
    · rintro ⟨h | rfl, hna⟩
      · exact h
      · exact False.elim (hna (Or.inr rfl))
  le_antisymm a b hab hba := by
    rcases hab with h1 | rfl
    · rcases hba with h2 | rfl
      · exact False.elim (irrefl_of WellOrderingRel _ (_root_.trans h1 h2))
      · rfl
    · rfl
  le_total a b := by
    rcases trichotomous_of WellOrderingRel a.val b.val with h | h | h
    · exact Or.inl (Or.inl h)
    · exact Or.inl (Or.inr (Subtype.ext h))
    · exact Or.inr (Or.inl h)
  toDecidableLE := Classical.decRel _

/-- `KappaIdx` is well-ordered under `<`. -/
instance instWellFoundedLT : WellFoundedLT KappaIdx :=
  ⟨(InvImage.wf Subtype.val wo.wf).apply⟩

/-- Every strict initial segment `Iio a` of `KappaIdx` has cardinality strictly less than
`kappa`. -/
theorem card_Iio_lt_kappa (a : KappaIdx) : #(Iio a) < kappa := by
  let φ : Iio a → {y : ℝ | WellOrderingRel y a.val} := fun b ↦
    ⟨b.val.val, show WellOrderingRel b.val.val a.val from b.property⟩
  have hφ : Injective φ := fun _ _ h ↦
    Subtype.ext (Subtype.ext
      (congrArg (Subtype.val : {y : ℝ | WellOrderingRel y a.val} → ℝ) h))
  exact (Cardinal.mk_le_of_injective hφ).trans_lt a.property

/-- `KappaIdx` has cardinality at least `kappa`. -/
theorem kappa_le_card : kappa ≤ #KappaIdx := by
  let T : Set ℝ := {x : ℝ | ¬(#{y : ℝ | WellOrderingRel y x} < kappa)}
  by_cases hTne : T.Nonempty
  · let m : ℝ := wo.wf.min T hTne
    have hmT : m ∈ T := wo.wf.min_mem T hTne
    have hpred : ∀ y : ℝ, WellOrderingRel y m → #{z : ℝ | WellOrderingRel z y} < kappa := by
      intro y hym
      by_contra hyT
      exact wo.wf.not_lt_min T hyT hym
    let ψ : {y : ℝ | WellOrderingRel y m} → KappaIdx := fun y ↦ ⟨y.val, hpred y.val y.property⟩
    have hψ : Injective ψ := fun _ _ h ↦
      Subtype.ext (congrArg (Subtype.val : KappaIdx → ℝ) h)
    exact (le_of_not_gt hmT).trans (Cardinal.mk_le_of_injective hψ)
  · rw [not_nonempty_iff_eq_empty] at hTne
    have hall : ∀ x : ℝ, #{y : ℝ | WellOrderingRel y x} < kappa := by
      intro x
      by_contra hx
      have hmem : x ∈ T := hx
      rw [hTne] at hmem
      exact notMem_empty x hmem
    let φ : ℝ → KappaIdx := fun x ↦ ⟨x, hall x⟩
    have hφ : Injective φ := fun _ _ h ↦ congrArg Subtype.val h
    exact kappa_le_continuum.trans (Cardinal.mk_real.symm.trans_le (Cardinal.mk_le_of_injective hφ))

/-- `KappaIdx` has cardinality at most `𝔠`. -/
theorem card_le_continuum : #KappaIdx ≤ 𝔠 :=
  (Cardinal.mk_le_of_injective (Subtype.val_injective (p := fun x : ℝ ↦
    #{y : ℝ | WellOrderingRel y x} < kappa))).trans_eq Cardinal.mk_real

/-- `KappaIdx` is nonempty. -/
instance instNonempty : Nonempty KappaIdx := by
  by_contra h
  rw [not_nonempty_iff] at h
  have h0 : #KappaIdx = 0 := Cardinal.mk_eq_zero KappaIdx
  have hlt : (0 : Cardinal.{0}) < kappa := Cardinal.aleph0_pos.trans aleph0_lt_kappa
  exact not_lt_of_ge (h0 ▸ kappa_le_card) hlt

/-- `KappaIdx` has a least element. -/
instance instOrderBot : OrderBot KappaIdx := WellFoundedLT.toOrderBot KappaIdx

/-- `KappaIdx` is a successor order. -/
instance instSuccOrder : SuccOrder KappaIdx := SuccOrder.ofLinearWellFoundedLT KappaIdx

/-- `KappaIdx` has no greatest element. -/
instance instNoMaxOrder : NoMaxOrder KappaIdx := ⟨fun a ↦ by
  by_contra! h
  let φ : KappaIdx → (insert a (Iio a) : Set KappaIdx) := fun b ↦
    ⟨b, by
      rcases eq_or_lt_of_le (h b) with rfl | hlt
      · exact mem_insert _ _
      · exact mem_insert_of_mem _ hlt⟩
  have hφ : Injective φ := fun _ _ heq ↦ congrArg Subtype.val heq
  have hle : #KappaIdx ≤ #(Iio a) + 1 :=
    (Cardinal.mk_le_of_injective hφ).trans Cardinal.mk_insert_le
  have hlt : #(Iio a) + 1 < kappa := by
    by_cases hfin : #(Iio a) < ℵ₀
    · exact (Cardinal.add_lt_aleph0 hfin Cardinal.one_lt_aleph0).trans aleph0_lt_kappa
    · have hinf : ℵ₀ ≤ #(Iio a) := le_of_not_gt hfin
      have h1 : (1 : Cardinal.{0}) ≤ #(Iio a) := one_le_aleph0.trans hinf
      rw [Cardinal.add_eq_left hinf h1]
      exact card_Iio_lt_kappa a
  exact not_lt_of_ge (kappa_le_card.trans hle) hlt⟩

end KappaIdx

/-- Carrier of the lexicographic cube `{0, 1}^κ` in `Type`. -/
@[ext]
structure Space : Type where
  /-- Underlying `Bool`-valued function on `KappaIdx`. -/
  val : KappaIdx → Bool

namespace Space

/-- Strict lexicographic order on `{0, 1}^κ`. -/
def ltRel (f g : Space) : Prop :=
  ∃ α : KappaIdx, (∀ β < α, f.val β = g.val β) ∧ f.val α = false ∧ g.val α = true

private theorem ltRel_irrefl (f : Space) : ¬ltRel f f := by
  rintro ⟨α, _, h1, h2⟩
  exact Bool.false_ne_true (h1.symm.trans h2)

private theorem ltRel_trans {f g h : Space} (h1 : ltRel f g) (h2 : ltRel g h) : ltRel f h := by
  rcases h1 with ⟨α, hα, hfα, hgα⟩
  rcases h2 with ⟨β, hβ, hgβ, hhβ⟩
  rcases lt_trichotomy α β with hab | rfl | hba
  · refine ⟨α, fun γ hγ ↦ (hα γ hγ).trans (hβ γ (hγ.trans hab)), hfα, ?_⟩
    rw [← hβ α hab, hgα]
  · exact False.elim (Bool.false_ne_true (hgβ.symm.trans hgα))
  · refine ⟨β, fun γ hγ ↦ (hα γ (hγ.trans hba)).trans (hβ γ hγ), ?_, hhβ⟩
    rw [hα β hba, hgβ]

/-- Lexicographic linear order on `{0, 1}^κ`. -/
instance instLinearOrder : LinearOrder Space where
  le f g := ltRel f g ∨ f = g
  lt := ltRel
  le_refl _ := Or.inr rfl
  le_trans a b c h1 h2 := by
    rcases h1 with h1 | rfl
    · rcases h2 with h2 | rfl
      · exact Or.inl (ltRel_trans h1 h2)
      · exact Or.inl h1
    · exact h2
  lt_iff_le_not_ge f g := by
    constructor
    · intro h
      refine ⟨Or.inl h, fun h2 ↦ ?_⟩
      rcases h2 with h2 | rfl
      · exact ltRel_irrefl f (ltRel_trans h h2)
      · exact ltRel_irrefl _ h
    · rintro ⟨h | rfl, hna⟩
      · exact h
      · exact False.elim (hna (Or.inr rfl))
  le_antisymm f g h1 h2 := by
    rcases h1 with h1 | rfl
    · rcases h2 with h2 | rfl
      · exact False.elim (ltRel_irrefl f (ltRel_trans h1 h2))
      · rfl
    · rfl
  le_total f g := by
    by_cases hfg : f = g
    · exact Or.inl (Or.inr hfg)
    · have hne : {α : KappaIdx | f.val α ≠ g.val α}.Nonempty := by
        by_contra hemp
        rw [not_nonempty_iff_eq_empty] at hemp
        apply hfg
        ext α
        by_contra hne'
        have hmem : α ∈ {α : KappaIdx | f.val α ≠ g.val α} := hne'
        rw [hemp] at hmem
        exact notMem_empty α hmem
      let α : KappaIdx := wellFounded_lt.min {α : KappaIdx | f.val α ≠ g.val α} hne
      have hαne : f.val α ≠ g.val α := wellFounded_lt.min_mem _ hne
      have hagree : ∀ β < α, f.val β = g.val β := by
        intro β hβα
        by_contra hne'
        exact wellFounded_lt.not_lt_min _ hne' hβα
      cases hf : f.val α <;> cases hg : g.val α
      · exact False.elim (hαne (hf.trans hg.symm))
      · exact Or.inl (Or.inl ⟨α, hagree, hf, hg⟩)
      · exact Or.inr (Or.inl ⟨α, fun β hβ ↦ (hagree β hβ).symm, hg, hf⟩)
      · exact False.elim (hαne (hf.trans hg.symm))
  toDecidableLE := Classical.decRel _

/-- Least and greatest elements of `{0, 1}^κ`. -/
instance instBoundedOrder : BoundedOrder Space where
  bot := ⟨fun _ ↦ false⟩
  bot_le f := by
    by_cases hf : (⟨fun _ ↦ false⟩ : Space) = f
    · exact Or.inr hf
    · rcases lt_or_gt_of_ne hf with hlt | hgt
      · exact Or.inl hlt
      · rcases hgt with ⟨α, _, _, hfalse⟩
        exact False.elim (Bool.false_ne_true hfalse)
  top := ⟨fun _ ↦ true⟩
  le_top f := by
    by_cases hf : f = (⟨fun _ ↦ true⟩ : Space)
    · exact Or.inr hf
    · rcases lt_or_gt_of_ne hf with hlt | hgt
      · exact Or.inl hlt
      · rcases hgt with ⟨α, _, htrue, _⟩
        exact False.elim (Bool.false_ne_true htrue.symm)

open Classical in
/-- Coordinatewise transfinite recursion computing the lexicographic supremum of a nonempty set. -/
def supFn (s : Set Space) : KappaIdx → Bool :=
  WellFounded.fix wellFounded_lt fun α rec ↦
    decide (∃ f ∈ s, (∀ (β : KappaIdx) (h : β < α), f.val β = rec β h) ∧ f.val α = true)

/-- Unfolding lemma for `supFn`. -/
theorem supFn_eq_true (s : Set Space) (α : KappaIdx) :
    supFn s α = true ↔ ∃ f ∈ s, (∀ β < α, f.val β = supFn s β) ∧ f.val α = true := by
  classical
  conv_lhs => unfold supFn
  rw [WellFounded.fix_eq]
  simp only [decide_eq_true_eq]
  rfl

open Classical in
/-- Coordinatewise transfinite recursion computing the lexicographic infimum of a nonempty set. -/
def infFn (s : Set Space) : KappaIdx → Bool :=
  WellFounded.fix wellFounded_lt fun α rec ↦
    decide (¬∃ f ∈ s, (∀ (β : KappaIdx) (h : β < α), f.val β = rec β h) ∧ f.val α = false)

/-- Unfolding lemma for `infFn`. -/
theorem infFn_eq_false (s : Set Space) (α : KappaIdx) :
    infFn s α = false ↔ ∃ f ∈ s, (∀ β < α, f.val β = infFn s β) ∧ f.val α = false := by
  classical
  conv_lhs => unfold infFn
  rw [WellFounded.fix_eq]
  simp only [decide_eq_false_iff_not, not_not]
  rfl

open Classical in
/-- Supremum on `{0, 1}^κ`. -/
instance instSupSet : SupSet Space where
  sSup s := if s.Nonempty then ⟨supFn s⟩ else ⊥

open Classical in
/-- Infimum on `{0, 1}^κ`. -/
instance instInfSet : InfSet Space where
  sInf s := if s.Nonempty then ⟨infFn s⟩ else ⊤

/-- `sSup` on `{0, 1}^κ` is a least upper bound. -/
theorem isLUB_sSup' (s : Set Space) : IsLUB s (sSup s) := by
  classical
  by_cases hne : s.Nonempty
  · have hEq : sSup s = (⟨supFn s⟩ : Space) := by
      change (if s.Nonempty then (⟨supFn s⟩ : Space) else ⊥) = _
      rw [ite_eq_left_iff]
      intro h; exact False.elim (h hne)
    rw [hEq]
    refine ⟨fun f hf ↦ ?_, fun u hu ↦ ?_⟩
    · by_contra hlt
      rcases lt_of_not_ge hlt with ⟨α, hagree, hsupf, hft⟩
      have hsupt : supFn s α = true :=
        (supFn_eq_true s α).2 ⟨f, hf, fun β hβ ↦ (hagree β hβ).symm, hft⟩
      exact Bool.false_ne_true (hsupf.symm.trans hsupt)
    · by_contra hlt
      rcases lt_of_not_ge hlt with ⟨α, hagree, huf, hsupt⟩
      obtain ⟨f, hf, hfagree, hft⟩ := (supFn_eq_true s α).1 hsupt
      have huf_lt : u < f := ⟨α, fun β hβ ↦ (hagree β hβ).trans (hfagree β hβ).symm, huf, hft⟩
      exact not_lt_of_ge (hu hf) huf_lt
  · have hEq : sSup s = ⊥ := by
      change (if s.Nonempty then (⟨supFn s⟩ : Space) else ⊥) = ⊥
      rw [ite_eq_right_iff]
      intro h; exact False.elim (hne h)
    rw [not_nonempty_iff_eq_empty] at hne
    subst hne
    rw [hEq]
    exact isLUB_empty_iff.2 fun _ ↦ bot_le

/-- `sInf` on `{0, 1}^κ` is a greatest lower bound. -/
theorem isGLB_sInf' (s : Set Space) : IsGLB s (sInf s) := by
  classical
  by_cases hne : s.Nonempty
  · have hEq : sInf s = (⟨infFn s⟩ : Space) := by
      change (if s.Nonempty then (⟨infFn s⟩ : Space) else ⊤) = _
      rw [ite_eq_left_iff]
      intro h; exact False.elim (h hne)
    rw [hEq]
    refine ⟨fun f hf ↦ ?_, fun u hu ↦ ?_⟩
    · by_contra hlt
      rcases lt_of_not_ge hlt with ⟨α, hagree, hff, hinft⟩
      have hinff : infFn s α = false := (infFn_eq_false s α).2 ⟨f, hf, hagree, hff⟩
      exact Bool.false_ne_true (hinff.symm.trans hinft)
    · by_contra hlt
      rcases lt_of_not_ge hlt with ⟨α, hagree, hinff, hut⟩
      obtain ⟨f, hf, hfagree, hff⟩ := (infFn_eq_false s α).1 hinff
      have hfu_lt : f < u := ⟨α, fun β hβ ↦ (hfagree β hβ).trans (hagree β hβ), hff, hut⟩
      exact not_lt_of_ge (hu hf) hfu_lt
  · have hEq : sInf s = ⊤ := by
      change (if s.Nonempty then (⟨infFn s⟩ : Space) else ⊤) = ⊤
      rw [ite_eq_right_iff]
      intro h; exact False.elim (hne h)
    rw [not_nonempty_iff_eq_empty] at hne
    subst hne
    rw [hEq]
    exact isGLB_empty_iff.2 fun _ ↦ le_top

/-- `{0, 1}^κ` is a complete lattice. -/
instance instCompleteLattice : CompleteLattice Space where
  isLUB_sSup := isLUB_sSup'
  isGLB_sInf := isGLB_sInf'

/-- `{0, 1}^κ` is a complete linear order. -/
instance instCompleteLinearOrder : CompleteLinearOrder Space where
  __ := instLinearOrder
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

/-- `{0, 1}^κ` carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace Space := Preorder.topology Space

/-- The topology of `{0, 1}^κ` is its order topology. -/
instance instOrderTopology : OrderTopology Space := ⟨rfl⟩

end Space

/-- `{0, 1}^κ` is compact. -/
theorem compactSpace : CompactSpace Space := compactSpace_of_completeLinearOrder

/-- `{0, 1}^κ` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- `{0, 1}^κ` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨⊥⟩

/-- `{0, 1}^κ` is nontrivial. -/
theorem nontrivial : Nontrivial Space := by
  obtain ⟨α₀⟩ := (inferInstance : Nonempty KappaIdx)
  exact ⟨⟨⊥, ⊤, fun h ↦ Bool.false_ne_true (congrFun (congrArg Space.val h) α₀)⟩⟩

/-- `{0, 1}^κ` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- `{0, 1}^κ` has cardinality strictly greater than `𝔠` (`2 ^ #KappaIdx ≥ 2 ^ kappa > 𝔠`). -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := by
  intro hle
  let e : Space ≃ (KappaIdx → Bool) := ⟨Space.val, Space.mk, fun _ ↦ rfl, fun _ ↦ rfl⟩
  have hmk : #Space = 2 ^ #KappaIdx := by
    rw [Cardinal.mk_congr e, Cardinal.mk_arrow, Cardinal.mk_bool, Cardinal.lift_id,
      Cardinal.lift_id]
  rw [hmk] at hle
  have hpow : (2 : Cardinal.{0}) ^ kappa ≤ 2 ^ #KappaIdx :=
    Cardinal.power_le_power_left two_ne_zero KappaIdx.kappa_le_card
  exact not_lt_of_ge (hpow.trans hle) continuum_lt_two_pow_kappa

/-- The set of eventually constant functions in `{0, 1}^κ`. -/
def evConst : Set Space :=
  {f : Space | ∃ (α : KappaIdx) (b : Bool), ∀ i : KappaIdx, α ≤ i → f.val i = b}

/-- `evConst` has cardinality at most `𝔠`. -/
theorem card_evConst_le_continuum : #evConst ≤ 𝔠 := by
  let idx : evConst → KappaIdx := fun f ↦ Classical.choose f.property
  let val : ∀ f : evConst, Bool := fun f ↦ Classical.choose (Classical.choose_spec f.property)
  have hspec : ∀ (f : evConst) (i : KappaIdx), idx f ≤ i → f.val.val i = val f := fun f ↦
    Classical.choose_spec (Classical.choose_spec f.property)
  let φ : evConst → (Σ α : KappaIdx, Bool × (Iio α → Bool)) :=
    fun f ↦ ⟨idx f, val f, fun j ↦ f.val.val j.val⟩
  have hφ : Injective φ := by
    intro f₁ f₂ h
    have hidx : idx f₁ = idx f₂ := congrArg Sigma.fst h
    have hheq : HEq (φ f₁).2 (φ f₂).2 := (Sigma.mk.inj_iff.1 h).2
    apply Subtype.ext
    ext i
    by_cases hi : i < idx f₁
    · have hval2 : ∀ (α₁ α₂ : KappaIdx) (p₁ : Bool × (Iio α₁ → Bool)) (p₂ : Bool × (Iio α₂ → Bool))
          (hα : α₁ = α₂), HEq p₁ p₂ → ∀ (j : KappaIdx) (hj₁ : j < α₁) (hj₂ : j < α₂),
            p₁.2 ⟨j, hj₁⟩ = p₂.2 ⟨j, hj₂⟩ := by
        rintro α₁ _ p₁ p₂ rfl hpeq j hj₁ hj₂
        cases eq_of_heq hpeq
        rfl
      exact hval2 (idx f₁) (idx f₂) _ _ hidx hheq i hi (hidx ▸ hi)
    · have hge1 : idx f₁ ≤ i := le_of_not_gt hi
      have hge2 : idx f₂ ≤ i := hidx ▸ hge1
      have hvalb : val f₁ = val f₂ := by
        have hfst : ∀ (α₁ α₂ : KappaIdx) (p₁ : Bool × (Iio α₁ → Bool))
            (p₂ : Bool × (Iio α₂ → Bool)), α₁ = α₂ → HEq p₁ p₂ → p₁.1 = p₂.1 := by
          rintro α₁ _ p₁ p₂ rfl hpeq
          cases eq_of_heq hpeq
          rfl
        exact hfst (idx f₁) (idx f₂) _ _ hidx hheq
      rw [hspec f₁ i hge1, hspec f₂ i hge2, hvalb]
  refine (Cardinal.mk_le_of_injective hφ).trans ?_
  rw [Cardinal.mk_sigma]
  have hterm : ∀ α : KappaIdx, #(Bool × (Iio α → Bool)) ≤ 𝔠 := by
    intro α
    rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool, Cardinal.mk_arrow,
      Cardinal.mk_bool, Cardinal.lift_id, Cardinal.lift_id]
    have h1 : (2 : Cardinal.{0}) ^ #(Iio α) ≤ 𝔠 :=
      two_pow_le_continuum_of_lt_kappa (KappaIdx.card_Iio_lt_kappa α)
    have h2 : (2 : Cardinal.{0}) ≤ 𝔠 :=
      (Cardinal.mk_bool ▸ Cardinal.mk_le_aleph0).trans Cardinal.aleph0_lt_continuum.le
    exact (mul_le_mul' h2 h1).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
  calc
    Cardinal.sum (fun α : KappaIdx ↦ #(Bool × (Iio α → Bool)))
      ≤ Cardinal.sum (fun _ : KappaIdx ↦ (𝔠 : Cardinal.{0})) := Cardinal.sum_le_sum _ _ hterm
    _ = #KappaIdx * 𝔠 := by rw [Cardinal.sum_const, Cardinal.lift_id, Cardinal.lift_id]
    _ ≤ 𝔠 * 𝔠 := mul_le_mul_left KappaIdx.card_le_continuum 𝔠
    _ = 𝔠 := Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le

/-- Between any two points `f < g` in `{0, 1}^κ` lies an adjacent jump `u < v` in `evConst`
with `Ioo u v = ∅`. -/
theorem exists_jump_in_evConst {f g : Space} (h : f < g) :
    ∃ u ∈ evConst, ∃ v ∈ evConst, f ≤ u ∧ u < v ∧ v ≤ g ∧ Ioo u v = ∅ := by
  rcases h with ⟨α, hagree, hfα, hgα⟩
  let u : Space := ⟨fun i ↦ if i < α then f.val i else if i = α then false else true⟩
  let v : Space := ⟨fun i ↦ if i < α then f.val i else if i = α then true else false⟩
  have huD : u ∈ evConst := ⟨Order.succ α, true, fun i hi ↦ by
    have hgt : α < i := (Order.lt_succ α).trans_le hi
    simp only [u, not_lt.2 hgt.le, ne_of_gt hgt, ite_false]⟩
  have hvD : v ∈ evConst := ⟨Order.succ α, false, fun i hi ↦ by
    have hgt : α < i := (Order.lt_succ α).trans_le hi
    simp only [v, not_lt.2 hgt.le, ne_of_gt hgt, ite_false]⟩
  have hfu : f ≤ u := by
    by_contra hlt
    rcases lt_of_not_ge hlt with ⟨β, _, huf, hft⟩
    rcases lt_trichotomy β α with hβα | rfl | hαβ
    · simp only [u, hβα, ite_true] at huf
      exact Bool.false_ne_true (huf.symm.trans hft)
    · simp only [u, lt_irrefl, ite_false, ite_true] at huf
      exact Bool.false_ne_true (hfα.symm.trans hft)
    · simp only [u, not_lt.2 hαβ.le, ne_of_gt hαβ, ite_false] at huf
      exact Bool.false_ne_true huf.symm
  have huv : u < v := ⟨α, fun β hβ ↦ by simp only [u, v, hβ, ite_true],
    by simp only [u, lt_irrefl, ite_false, ite_true],
    by simp only [v, lt_irrefl, ite_false, ite_true]⟩
  have hvg : v ≤ g := by
    by_contra hlt
    rcases lt_of_not_ge hlt with ⟨β, _, hgf, hvt⟩
    rcases lt_trichotomy β α with hβα | rfl | hαβ
    · simp only [v, hβα, ite_true] at hvt
      exact Bool.false_ne_true (hgf.symm.trans ((hagree β hβα).symm.trans hvt))
    · exact Bool.false_ne_true (hgf.symm.trans hgα)
    · simp only [v, not_lt.2 hαβ.le, ne_of_gt hαβ, ite_false] at hvt
      exact Bool.false_ne_true hvt
  have hemp : Ioo u v = ∅ := by
    ext w
    simp only [mem_Ioo, mem_empty_iff_false, iff_false]
    rintro ⟨huw, hwv⟩
    rcases huw with ⟨β, hβ, hub, hwb⟩
    rcases lt_trichotomy β α with hβα | hβα | hαβ
    · have hwlt : v < w := ⟨β, fun γ hγ ↦ by
          have := hβ γ hγ
          simp only [u, v, hγ.trans hβα, ite_true] at this ⊢
          exact this,
        by simpa only [u, v, hβα, ite_true] using hub, hwb⟩
      exact not_lt_of_gt hwlt hwv
    · subst hβα
      rcases hwv with ⟨γ, hγ, hwg, hvg'⟩
      rcases lt_trichotomy γ β with hγβ | rfl | hβγ
      · have h1 := hβ γ hγβ
        simp only [u, hγβ, ite_true] at h1
        simp only [v, hγβ, ite_true] at hvg'
        exact Bool.false_ne_true (hwg.symm.trans (h1.symm.trans hvg'))
      · exact Bool.false_ne_true (hwg.symm.trans hwb)
      · simp only [v, not_lt.2 hβγ.le, ne_of_gt hβγ, ite_false] at hvg'
        exact Bool.false_ne_true hvg'
    · simp only [u, not_lt.2 hαβ.le, ne_of_gt hαβ, ite_false] at hub
      exact Bool.false_ne_true hub.symm
  exact ⟨u, huD, v, hvD, hfu, huv, hvg, hemp⟩

/-- A clopen topological basis of `{0, 1}^κ` of cardinality at most `𝔠`, yielding both
`ZeroDimensionalSpace` and `WeightAtMostContinuum`. -/
private theorem exists_clopen_basis_le_continuum :
    ∃ B : Set (Set Space), (∀ U ∈ B, IsClopen U) ∧ IsTopologicalBasis B ∧ #B ≤ 𝔠 := by
  let B : Set (Set Space) :=
    {U : Set Space | IsClopen U ∧
      (U = Set.univ ∨ (∃ u ∈ evConst, U = Ioi u) ∨ (∃ v ∈ evConst, U = Iio v) ∨
        (∃ u ∈ evConst, ∃ v ∈ evConst, U = Ioo u v))}
  have hjump_clopen : ∀ {u v : Space}, u < v → Ioo u v = ∅ →
      IsClopen (Ioi u) ∧ IsClopen (Iio v) := by
    intro u v huv hemp
    have h1 : Ioi u = Ici v := by
      ext y
      simp only [mem_Ioi, mem_Ici]
      refine ⟨fun huy ↦ ?_, fun hvy ↦ huv.trans_le hvy⟩
      by_contra hlt
      have hy : y ∈ Ioo u v := ⟨huy, lt_of_not_ge hlt⟩
      rw [hemp] at hy
      exact hy
    have h2 : Iio v = Iic u := by
      ext y
      simp only [mem_Iio, mem_Iic]
      refine ⟨fun hyv ↦ ?_, fun hyu ↦ hyu.trans_lt huv⟩
      by_contra hlt
      have hy : y ∈ Ioo u v := ⟨lt_of_not_ge hlt, hyv⟩
      rw [hemp] at hy
      exact hy
    exact ⟨⟨h1 ▸ isClosed_Ici, isOpen_Ioi⟩, ⟨h2 ▸ isClosed_Iic, isOpen_Iio⟩⟩
  refine ⟨B, fun _ h ↦ h.1, isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.1.isOpen) ?_, ?_⟩
  · intro x W hxW hWo
    rcases CompactHausdorff.orderTopology_nhds_cases (hWo.mem_nhds hxW) with
        huniv | ⟨a, hax, haW⟩ | ⟨b, hxb, hbW⟩ | ⟨a, b, hax, hxb, habW⟩
    · exact ⟨univ, ⟨isClopen_univ, Or.inl rfl⟩, mem_univ x, fun y _ ↦ huniv y⟩
    · obtain ⟨u, huD, v, _, hau, huv, hvx, hemp⟩ := exists_jump_in_evConst hax
      exact ⟨Ioi u, ⟨(hjump_clopen huv hemp).1, Or.inr (Or.inl ⟨u, huD, rfl⟩)⟩,
        huv.trans_le hvx, fun y hy ↦ haW (hau.trans_lt hy)⟩
    · obtain ⟨u, _, v, hvD, hxu, huv, hvb, hemp⟩ := exists_jump_in_evConst hxb
      exact ⟨Iio v, ⟨(hjump_clopen huv hemp).2, Or.inr (Or.inr (Or.inl ⟨v, hvD, rfl⟩))⟩,
        hxu.trans_lt huv, fun y hy ↦ hbW (hy.trans_le hvb)⟩
    · obtain ⟨u₁, hu₁D, v₁, _, hau₁, hu₁v₁, hv₁x, hemp₁⟩ := exists_jump_in_evConst hax
      obtain ⟨u₂, _, v₂, hv₂D, hxu₂, hu₂v₂, hv₂b, hemp₂⟩ := exists_jump_in_evConst hxb
      have hIoo : Ioi u₁ ∩ Iio v₂ = Ioo u₁ v₂ := rfl
      refine ⟨Ioo u₁ v₂,
        ⟨hIoo ▸ (hjump_clopen hu₁v₁ hemp₁).1.inter (hjump_clopen hu₂v₂ hemp₂).2,
          Or.inr (Or.inr (Or.inr ⟨u₁, hu₁D, v₂, hv₂D, rfl⟩))⟩,
        ⟨hu₁v₁.trans_le hv₁x, hxu₂.trans_lt hu₂v₂⟩,
        fun y ⟨hy1, hy2⟩ ↦ habW ⟨hau₁.trans_lt hy1, hy2.trans_le hv₂b⟩⟩
  · let g : Unit ⊕ evConst ⊕ evConst ⊕ (evConst × evConst) → Set Space := fun s ↦
      match s with
      | Sum.inl () => univ
      | Sum.inr (Sum.inl u) => Ioi u.val
      | Sum.inr (Sum.inr (Sum.inl v)) => Iio v.val
      | Sum.inr (Sum.inr (Sum.inr p)) => Ioo p.1.val p.2.val
    have hBsub : B ⊆ range g := by
      rintro U ⟨_, rfl | ⟨u, hu, rfl⟩ | ⟨v, hv, rfl⟩ | ⟨u, hu, v, hv, rfl⟩⟩
      · exact ⟨Sum.inl (), rfl⟩
      · exact ⟨Sum.inr (Sum.inl ⟨u, hu⟩), rfl⟩
      · exact ⟨Sum.inr (Sum.inr (Sum.inl ⟨v, hv⟩)), rfl⟩
      · exact ⟨Sum.inr (Sum.inr (Sum.inr (⟨u, hu⟩, ⟨v, hv⟩))), rfl⟩
    refine (Cardinal.mk_le_mk_of_subset hBsub).trans (Cardinal.mk_range_le.trans ?_)
    have hD : #evConst ≤ 𝔠 := card_evConst_le_continuum
    have hD2 : #(evConst × evConst) ≤ 𝔠 := by
      rw [Cardinal.mk_prod, Cardinal.lift_id]
      exact (mul_le_mul' hD hD).trans_eq (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)
    have h1 : #(Unit : Type) ≤ 𝔠 := by
      rw [Cardinal.mk_punit]
      exact one_le_aleph0.trans Cardinal.aleph0_lt_continuum.le
    simp only [Cardinal.mk_sum, Cardinal.lift_id]
    have hadd : ∀ a b : Cardinal.{0}, a ≤ 𝔠 → b ≤ 𝔠 → a + b ≤ 𝔠 := fun a b ha hb ↦
      (add_le_add ha hb).trans_eq (Cardinal.add_eq_self Cardinal.aleph0_lt_continuum.le)
    exact hadd _ _ h1 (hadd _ _ hD (hadd _ _ hD hD2))

/-- `{0, 1}^κ` is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := by
  obtain ⟨B, hBcl, hBbas, _⟩ := exists_clopen_basis_le_continuum
  exact ZeroDimensionalSpace.of_isTopologicalBasis hBcl hBbas

/-- `{0, 1}^κ` has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  obtain ⟨B, _, hBbas, hBcard⟩ := exists_clopen_basis_le_continuum
  exact ⟨⟨B, hBbas, hBcard⟩⟩

/-- `{0, 1}^κ` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : ZeroDimensionalSpace Space := zeroDimensionalSpace
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

/-- `{0, 1}^κ` is not scattered: it has no isolated points. -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := by
  intro h
  refine univ_nonempty.ne_empty (h.eq_empty_of_preperfect univ ?_)
  rw [preperfect_iff_nhds]
  intro x _ U hU
  have hflip : ∀ α : KappaIdx, ∃ y : Space, y ≠ x ∧ ∀ β ≤ α, y.val β = x.val β := by
    intro α
    let γ : KappaIdx := Order.succ α
    have hαγ : α < γ := Order.lt_succ α
    let y : Space := ⟨fun i ↦ if i = γ then !x.val i else x.val i⟩
    refine ⟨y, fun heq ↦ ?_, fun β hβ ↦ ?_⟩
    · have h1 := congrFun (congrArg Space.val heq) γ
      simp only [y, ite_true] at h1
      cases hx : x.val γ <;> simp [hx] at h1
    · have hne : β ≠ γ := ne_of_lt (hβ.trans_lt hαγ)
      simp only [y, hne, ite_false]
  rcases CompactHausdorff.orderTopology_nhds_cases hU with
      huniv | ⟨a, ha, haU⟩ | ⟨b, hb, hbU⟩ | ⟨a, b, ha, hb, habU⟩
  · obtain ⟨y, hne, _⟩ := hflip (⊥ : KappaIdx)
    exact ⟨y, ⟨huniv y, mem_univ y⟩, hne⟩
  · rcases ha with ⟨α, hagree, haf, hxt⟩
    obtain ⟨y, hne, hy⟩ := hflip α
    exact ⟨y, ⟨haU ⟨α, fun β hβ ↦ (hagree β hβ).trans (hy β hβ.le).symm, haf,
      (hy α le_rfl).trans hxt⟩, mem_univ y⟩, hne⟩
  · rcases hb with ⟨α, hagree, hxf, hbt⟩
    obtain ⟨y, hne, hy⟩ := hflip α
    exact ⟨y, ⟨hbU ⟨α, fun β hβ ↦ (hy β hβ.le).trans (hagree β hβ),
      (hy α le_rfl).trans hxf, hbt⟩, mem_univ y⟩, hne⟩
  · rcases ha with ⟨α₁, hagree₁, haf, hxt⟩
    rcases hb with ⟨α₂, hagree₂, hxf, hbt⟩
    obtain ⟨y, hne, hy⟩ := hflip (max α₁ α₂)
    have h1 : a < y := ⟨α₁, fun β hβ ↦ (hagree₁ β hβ).trans
        (hy β (hβ.le.trans (le_max_left _ _))).symm,
      haf, (hy α₁ (le_max_left _ _)).trans hxt⟩
    have h2 : y < b := ⟨α₂, fun β hβ ↦ (hy β (hβ.le.trans (le_max_right _ _))).trans
        (hagree₂ β hβ),
      (hy α₂ (le_max_right _ _)).trans hxf, hbt⟩
    exact ⟨y, ⟨habU ⟨h1, h2⟩, mem_univ y⟩, hne⟩

/-- `{0, 1}^κ` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  have : CompactSpace Space := compactSpace
  have : RadialSpace Space := CompactHausdorff.linearlyOrderable_radial linearlyOrderable
  have : SeqCompactSpace Space := CompactHausdorff.radial_compact_t2_seqCompact
  have hinf : ¬Finite Space := fun _ ↦
    not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)
  exact CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence hinf

/-- `{0, 1}^κ` is not first countable (by Arhangel'skiĭ's theorem, since `|X| > 𝔠`). -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦
  have : CompactSpace Space := compactSpace
  not_cardinalityAtMostContinuum CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- `{0, 1}^κ` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := fun _ ↦
  not_firstCountableTopology
    (CompactHausdorff.linearlyOrderable_countablyTight_firstCountable linearlyOrderable)

/-- `{0, 1}^κ` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun _ ↦
  have : CompactSpace Space := compactSpace
  not_firstCountableTopology
    (CompactHausdorff.compact_linearlyOrderable_hereditarilyParacompact_firstCountable
      linearlyOrderable)

end LexicographicCubeKappa

/-! ### 4b. Connected jump-quotient of `{0, 1}^κ` -/

namespace ConnectedLexicographicCubeKappa

open LexicographicCubeKappa

/-- Adjacent-jump equivalence relation on `{0, 1}^κ`: two points are equivalent iff they are equal
or form an adjacent jump with empty open interval between them. -/
def jumpRel (f g : LexicographicCubeKappa.Space) : Prop :=
  f = g ∨ (f < g ∧ Ioo f g = ∅) ∨ (g < f ∧ Ioo g f = ∅)

/-- Any adjacent jump `f < g` in `{0, 1}^κ` with first difference `α` has `f` all-`true` above `α`
and `g` all-`false` above `α`. -/
private theorem jump_tail {f g : LexicographicCubeKappa.Space} (hfg : f < g)
    (hemp : Ioo f g = ∅) :
    ∃ α : KappaIdx, (∀ β < α, f.val β = g.val β) ∧ f.val α = false ∧ g.val α = true ∧
      (∀ i, α < i → f.val i = true ∧ g.val i = false) := by
  rcases hfg with ⟨α, hagree, hfα, hgα⟩
  refine ⟨α, hagree, hfα, hgα, fun i hαi ↦ ⟨?_, ?_⟩⟩
  · by_contra hnot
    have hfi : f.val i = false := Bool.eq_false_iff.2 hnot
    let m : LexicographicCubeKappa.Space := ⟨fun j ↦ if j = i then true else f.val j⟩
    have hfm : f < m := ⟨i, fun β hβ ↦ by simp only [m, ne_of_lt hβ, ite_false],
      hfi, by simp only [m, ite_true]⟩
    have hmg : m < g := ⟨α, fun β hβ ↦ by
        simp only [m, ne_of_lt (hβ.trans hαi), ite_false]
        exact hagree β hβ,
      by simp only [m, ne_of_lt hαi, ite_false]; exact hfα, hgα⟩
    have hmem : m ∈ Ioo f g := ⟨hfm, hmg⟩
    rw [hemp] at hmem
    exact hmem
  · by_contra hnot
    have hgi : g.val i = true := Bool.eq_true_of_not_eq_false hnot
    let m : LexicographicCubeKappa.Space := ⟨fun j ↦ if j = i then false else g.val j⟩
    have hfm : f < m := ⟨α, fun β hβ ↦ by
        simp only [m, ne_of_lt (hβ.trans hαi), ite_false]
        exact hagree β hβ,
      hfα, by simp only [m, ne_of_lt hαi, ite_false]; exact hgα⟩
    have hmg : m < g := ⟨i, fun β hβ ↦ by simp only [m, ne_of_lt hβ, ite_false],
      by simp only [m, ite_true], hgi⟩
    have hmem : m ∈ Ioo f g := ⟨hfm, hmg⟩
    rw [hemp] at hmem
    exact hmem

/-- No point of `{0, 1}^κ` is simultaneously the right endpoint of one jump and the left endpoint
of another jump. -/
private theorem not_two_consecutive_jumps {f g h : LexicographicCubeKappa.Space}
    (h1 : f < g) (he1 : Ioo f g = ∅) (h2 : g < h) (he2 : Ioo g h = ∅) : False := by
  obtain ⟨α, _, _, _, htail1⟩ := jump_tail h1 he1
  obtain ⟨β, _, _, _, htail2⟩ := jump_tail h2 he2
  let γ : KappaIdx := Order.succ (max α β)
  have hαγ : α < γ := (le_max_left α β).trans_lt (Order.lt_succ _)
  have hβγ : β < γ := (le_max_right α β).trans_lt (Order.lt_succ _)
  exact Bool.false_ne_true ((htail1 γ hαγ).2.symm.trans (htail2 γ hβγ).1)

/-- The equivalence relation `jumpRel` forms a `Setoid` on `{0, 1}^κ`. -/
def jumpSetoid : Setoid LexicographicCubeKappa.Space where
  r := jumpRel
  iseqv :=
    ⟨fun _ ↦ Or.inl rfl,
     fun h ↦ by
       rcases h with rfl | h | h
       · exact Or.inl rfl
       · exact Or.inr (Or.inr h)
       · exact Or.inr (Or.inl h),
     fun {a b c} h1 h2 ↦ by
       rcases h1 with rfl | ⟨h1, he1⟩ | ⟨h1, he1⟩
       · exact h2
       · rcases h2 with rfl | ⟨h2, he2⟩ | ⟨h2, he2⟩
         · exact Or.inr (Or.inl ⟨h1, he1⟩)
         · exact False.elim (not_two_consecutive_jumps h1 he1 h2 he2)
         · rcases lt_trichotomy a c with hac | rfl | hca
           · have hmem : c ∈ Ioo a b := ⟨hac, h2⟩
             rw [he1] at hmem
             exact False.elim hmem
           · exact Or.inl rfl
           · have hmem : a ∈ Ioo c b := ⟨hca, h1⟩
             rw [he2] at hmem
             exact False.elim hmem
       · rcases h2 with rfl | ⟨h2, he2⟩ | ⟨h2, he2⟩
         · exact Or.inr (Or.inr ⟨h1, he1⟩)
         · rcases lt_trichotomy a c with hac | rfl | hca
           · have hmem : a ∈ Ioo b c := ⟨h1, hac⟩
             rw [he2] at hmem
             exact False.elim hmem
           · exact Or.inl rfl
           · have hmem : c ∈ Ioo b a := ⟨h2, hca⟩
             rw [he1] at hmem
             exact False.elim hmem
         · exact False.elim (not_two_consecutive_jumps h2 he2 h1 he1)⟩

/-- The connected jump-quotient of `{0, 1}^κ`, living in `Type`. -/
abbrev Space : Type := Quotient jumpSetoid

/-- The quotient map `{0, 1}^κ → Space`. -/
def proj : LexicographicCubeKappa.Space → Space := Quotient.mk jumpSetoid

/-- The least representative of a quotient class `q : Space`. -/
def repMin (q : Space) : LexicographicCubeKappa.Space := sInf {f | proj f = q}

/-- The greatest representative of a quotient class `q : Space`. -/
def repMax (q : Space) : LexicographicCubeKappa.Space := sSup {f | proj f = q}

/-- Every quotient class `{f | proj f = q}` has a least and a greatest element belonging to it. -/
theorem repMin_mem_and_repMax_mem (q : Space) :
    proj (repMin q) = q ∧ proj (repMax q) = q ∧
      ∀ f, proj f = q → f = repMin q ∨ f = repMax q := by
  obtain ⟨f₀, hf₀⟩ := Quotient.exists_rep q
  change proj f₀ = q at hf₀
  subst hf₀
  have hmem : ∀ f, proj f = proj f₀ ↔ jumpRel f f₀ := fun f ↦ Quotient.eq (r := jumpSetoid)
  by_cases hgt : ∃ g, f₀ < g ∧ Ioo f₀ g = ∅
  · obtain ⟨g, hfg, hemp⟩ := hgt
    have hset : {f | proj f = proj f₀} = {f₀, g} := by
      ext f
      simp only [mem_ofPred_eq, hmem, mem_insert_iff, mem_singleton_iff]
      constructor
      · rintro (rfl | ⟨h1, he1⟩ | ⟨h1, he1⟩)
        · exact Or.inl rfl
        · exact False.elim (not_two_consecutive_jumps h1 he1 hfg hemp)
        · right
          rcases lt_trichotomy f g with hlt | rfl | hgt'
          · have : f ∈ Ioo f₀ g := ⟨h1, hlt⟩; rw [hemp] at this; exact False.elim this
          · rfl
          · have : g ∈ Ioo f₀ f := ⟨hfg, hgt'⟩; rw [he1] at this; exact False.elim this
      · rintro (rfl | rfl)
        · exact Or.inl rfl
        · exact Or.inr (Or.inr ⟨hfg, hemp⟩)
    have hmin : repMin (proj f₀) = f₀ := by
      dsimp only [repMin]; rw [hset, csInf_pair, min_eq_left hfg.le]
    have hmax : repMax (proj f₀) = g := by
      dsimp only [repMax]; rw [hset, csSup_pair, max_eq_right hfg.le]
    refine ⟨by rw [hmin], by rw [hmax]; exact (hmem g).2 (Or.inr (Or.inr ⟨hfg, hemp⟩)),
      fun f hf ↦ ?_⟩
    rw [hmin, hmax]
    have hfin : f ∈ ({f₀, g} : Set _) := by rwa [← hset]
    simpa only [mem_insert_iff, mem_singleton_iff] using hfin
  · by_cases hlt : ∃ g, g < f₀ ∧ Ioo g f₀ = ∅
    · obtain ⟨g, hgf, hemp⟩ := hlt
      have hset : {f | proj f = proj f₀} = {g, f₀} := by
        ext f
        simp only [mem_ofPred_eq, hmem, mem_insert_iff, mem_singleton_iff]
        constructor
        · rintro (rfl | ⟨h1, he1⟩ | ⟨h1, he1⟩)
          · exact Or.inr rfl
          · left
            rcases lt_trichotomy f g with hlt' | rfl | hgt'
            · have : g ∈ Ioo f f₀ := ⟨hlt', hgf⟩; rw [he1] at this; exact False.elim this
            · rfl
            · have : f ∈ Ioo g f₀ := ⟨hgt', h1⟩; rw [hemp] at this; exact False.elim this
          · exact False.elim (hgt ⟨f, h1, he1⟩)
        · rintro (rfl | rfl)
          · exact Or.inr (Or.inl ⟨hgf, hemp⟩)
          · exact Or.inl rfl
      have hmin : repMin (proj f₀) = g := by
        dsimp only [repMin]; rw [hset, csInf_pair, min_eq_left hgf.le]
      have hmax : repMax (proj f₀) = f₀ := by
        dsimp only [repMax]; rw [hset, csSup_pair, max_eq_right hgf.le]
      refine ⟨by rw [hmin]; exact (hmem g).2 (Or.inr (Or.inl ⟨hgf, hemp⟩)), by rw [hmax],
        fun f hf ↦ ?_⟩
      rw [hmin, hmax]
      have hfin : f ∈ ({g, f₀} : Set _) := by rwa [← hset]
      simpa only [mem_insert_iff, mem_singleton_iff] using hfin
    · have hset : {f | proj f = proj f₀} = {f₀} := by
        ext f
        simp only [mem_ofPred_eq, hmem, mem_singleton_iff]
        constructor
        · rintro (rfl | ⟨h1, he1⟩ | ⟨h1, he1⟩)
          · rfl
          · exact False.elim (hlt ⟨f, h1, he1⟩)
          · exact False.elim (hgt ⟨f, h1, he1⟩)
        · rintro rfl; exact Or.inl rfl
      have hmin : repMin (proj f₀) = f₀ := by dsimp only [repMin]; rw [hset, csInf_singleton]
      have hmax : repMax (proj f₀) = f₀ := by dsimp only [repMax]; rw [hset, csSup_singleton]
      refine ⟨by rw [hmin], by rw [hmax], fun f hf ↦ ?_⟩
      rw [hmin]
      have hfin : f ∈ ({f₀} : Set _) := by rwa [← hset]
      exact Or.inl (mem_singleton_iff.1 hfin)

/-- `repMin` is injective. -/
theorem repMin_injective : Injective repMin := fun q₁ q₂ h ↦ by
  rw [← (repMin_mem_and_repMax_mem q₁).1, ← (repMin_mem_and_repMax_mem q₂).1, h]

/-- Linear order on `Space` pulled back along `repMin`. -/
instance (priority := high) instLinearOrder : LinearOrder Space :=
  LinearOrder.lift' repMin repMin_injective

instance (priority := high) instLESpace : LE Space := instLinearOrder.toLE
instance (priority := high) instLTSpace : LT Space := instLinearOrder.toLT
instance (priority := high) instPreorderSpace : Preorder Space := instLinearOrder.toPreorder
instance (priority := high) instPartialOrderSpace : PartialOrder Space :=
  instLinearOrder.toPartialOrder

/-- `proj` is monotone. -/
theorem monotone_proj : Monotone proj := fun f g hfg ↦ by
  change repMin (proj f) ≤ repMin (proj g)
  by_contra hlt
  have hgt : repMin (proj g) < repMin (proj f) := lt_of_not_ge hlt
  have hle1 : repMin (proj f) ≤ f := sInf_le rfl
  have hlt2 : repMin (proj g) < g := hgt.trans_le (hle1.trans hfg)
  have hrel : jumpRel (repMin (proj g)) g :=
    (Quotient.eq (r := jumpSetoid)).1 (repMin_mem_and_repMax_mem (proj g)).1
  rcases hrel with heq | ⟨_, hemp⟩ | ⟨hgt', _⟩
  · exact hlt2.ne heq
  · have hmem : repMin (proj f) ∈ Ioo (repMin (proj g)) g := by
      refine ⟨hgt, ?_⟩
      rcases lt_or_eq_of_le (hle1.trans hfg) with hlt' | heq'
      · exact hlt'
      · exfalso
        have hf_eq_g : f = g := le_antisymm hfg (heq' ▸ hle1)
        exact hgt.ne (congrArg (fun x ↦ repMin (proj x)) hf_eq_g.symm)
    rw [hemp] at hmem
    exact hmem
  · exact not_lt_of_gt hlt2 hgt'

/-- `q₁ < q₂` implies `repMax q₁ < repMin q₂`. -/
theorem repMax_lt_repMin_of_lt {q₁ q₂ : Space} (h : q₁ < q₂) : repMax q₁ < repMin q₂ := by
  have hmin_lt : repMin q₁ < repMin q₂ := h
  by_contra hge
  have hle : repMin q₂ ≤ repMax q₁ := le_of_not_gt hge
  have hrel : jumpRel (repMin q₁) (repMax q₁) :=
    (Quotient.eq (r := jumpSetoid)).1
      ((repMin_mem_and_repMax_mem q₁).1.trans (repMin_mem_and_repMax_mem q₁).2.1.symm)
  rcases hrel with heq | ⟨_, hemp⟩ | ⟨hgt, _⟩
  · exact not_lt_of_ge (heq ▸ hle) hmin_lt
  · rcases lt_or_eq_of_le hle with hlt | heq
    · have hmem : repMin q₂ ∈ Ioo (repMin q₁) (repMax q₁) := ⟨hmin_lt, hlt⟩
      rw [hemp] at hmem
      exact hmem
    · have hq : q₁ = q₂ := by
        rw [← (repMin_mem_and_repMax_mem q₁).2.1, ← (repMin_mem_and_repMax_mem q₂).1, heq]
      exact h.ne hq
  · exact not_lt_of_ge (sInf_le (repMin_mem_and_repMax_mem q₁).2.1) hgt

/-- `Space` is bounded. -/
instance instBoundedOrder : BoundedOrder Space where
  bot := proj ⊥
  bot_le q := by
    rw [← (repMin_mem_and_repMax_mem q).1]
    exact monotone_proj bot_le
  top := proj ⊤
  le_top q := by
    rw [← (repMin_mem_and_repMax_mem q).1]
    exact monotone_proj le_top

/-- Supremum on `Space`. -/
instance instSupSet : SupSet Space where
  sSup S := proj (sSup (proj ⁻¹' S))

/-- Infimum on `Space`. -/
instance instInfSet : InfSet Space where
  sInf S := proj (sInf (proj ⁻¹' S))

/-- `sSup` on `Space` is a least upper bound. -/
theorem isLUB_sSup' (S : Set Space) : IsLUB S (sSup S) := by
  refine ⟨fun q hq ↦ ?_, fun u hu ↦ ?_⟩
  · rw [← (repMin_mem_and_repMax_mem q).1]
    exact monotone_proj (le_sSup (show repMin q ∈ proj ⁻¹' S by
      change proj (repMin q) ∈ S; rwa [(repMin_mem_and_repMax_mem q).1]))
  · rw [← (repMin_mem_and_repMax_mem u).2.1]
    refine monotone_proj (sSup_le fun f hf ↦ ?_)
    have hqu : proj f ≤ u := hu hf
    rcases eq_or_lt_of_le hqu with heq | hlt
    · exact le_sSup (s := {g | proj g = u}) heq
    · exact (le_sSup (s := {g | proj g = proj f}) rfl).trans
        ((repMax_lt_repMin_of_lt hlt).le.trans
          (sInf_le (s := {g | proj g = u}) (repMin_mem_and_repMax_mem u).2.1))

/-- `sInf` on `Space` is a greatest lower bound. -/
theorem isGLB_sInf' (S : Set Space) : IsGLB S (sInf S) := by
  refine ⟨fun q hq ↦ ?_, fun l hl ↦ ?_⟩
  · rw [← (repMin_mem_and_repMax_mem q).1]
    exact monotone_proj (sInf_le (show repMin q ∈ proj ⁻¹' S by
      change proj (repMin q) ∈ S; rwa [(repMin_mem_and_repMax_mem q).1]))
  · rw [← (repMin_mem_and_repMax_mem l).1]
    refine monotone_proj (le_sInf fun f hf ↦ ?_)
    have hlq : l ≤ proj f := hl hf
    rcases eq_or_lt_of_le hlq with heq | hlt
    · exact sInf_le (s := {g | proj g = l}) heq.symm
    · exact (sInf_le (s := {g | proj g = l}) (repMin_mem_and_repMax_mem l).2.1).trans
        ((repMax_lt_repMin_of_lt hlt).le.trans (sInf_le (s := {g | proj g = proj f}) rfl))

/-- `Space` is a complete lattice. -/
instance instCompleteLattice : CompleteLattice Space where
  isLUB_sSup := isLUB_sSup'
  isGLB_sInf := isGLB_sInf'

/-- `Space` is a complete linear order. -/
instance instCompleteLinearOrder : CompleteLinearOrder Space where
  __ := instLinearOrder
  __ := instCompleteLattice
  __ := LinearOrder.toBiheytingAlgebra _

/-- `Space` is densely ordered. -/
instance instDenselyOrdered : DenselyOrdered Space where
  dense q₁ q₂ h := by
    have hlt : repMax q₁ < repMin q₂ := repMax_lt_repMin_of_lt h
    have hne : (Ioo (repMax q₁) (repMin q₂)).Nonempty := by
      by_contra hemp
      rw [not_nonempty_iff_eq_empty] at hemp
      have hrel : jumpRel (repMax q₁) (repMin q₂) := Or.inr (Or.inl ⟨hlt, hemp⟩)
      have hq : q₁ = q₂ := by
        rw [← (repMin_mem_and_repMax_mem q₁).2.1, ← (repMin_mem_and_repMax_mem q₂).1]
        exact Quotient.sound hrel
      exact h.ne hq
    obtain ⟨m, hm1, hm2⟩ := hne
    refine ⟨proj m, ?_, ?_⟩
    · refine lt_of_le_of_ne ?_ fun heq ↦ ?_
      · rw [← (repMin_mem_and_repMax_mem q₁).2.1]
        exact monotone_proj hm1.le
      · exact not_lt_of_ge (le_sSup (s := {f | proj f = q₁}) heq.symm) hm1
    · refine lt_of_le_of_ne ?_ fun heq ↦ ?_
      · rw [← (repMin_mem_and_repMax_mem q₂).1]
        exact monotone_proj hm2.le
      · exact not_lt_of_ge (sInf_le (s := {f | proj f = q₂}) heq) hm2

/-- `Space` carries the order topology. -/
instance instTopologicalSpace : TopologicalSpace Space := Preorder.topology Space

/-- The topology of `Space` is its order topology. -/
instance instOrderTopology : OrderTopology Space := ⟨rfl⟩

/-- `proj` is continuous (being a monotone surjection between order topologies). -/
theorem continuous_proj : Continuous proj :=
  monotone_proj.continuous_of_surjective Quotient.exists_rep

/-- The connected jump-quotient of `{0, 1}^κ` is compact. -/
theorem compactSpace : CompactSpace Space := compactSpace_of_completeLinearOrder

/-- The connected jump-quotient of `{0, 1}^κ` is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The connected jump-quotient of `{0, 1}^κ` is nonempty. -/
theorem nonempty : Nonempty Space := ⟨⊥⟩

/-- The connected jump-quotient of `{0, 1}^κ` is nontrivial. -/
theorem nontrivial : Nontrivial Space := by
  refine ⟨⟨⊥, ⊤, fun h ↦ ?_⟩⟩
  have hrel : jumpRel (⊥ : LexicographicCubeKappa.Space) ⊤ :=
    (Quotient.eq (r := jumpSetoid)).1 h
  rcases hrel with heq | ⟨_, hemp⟩ | ⟨hgt, _⟩
  · exact LexicographicCubeKappa.nontrivial.exists_pair_ne.elim fun x hx ↦
      hx.elim fun y hxy ↦ hxy (le_antisymm (le_top.trans (heq ▸ bot_le))
        (le_top.trans (heq ▸ bot_le)))
  · classical
    let m : LexicographicCubeKappa.Space := ⟨fun i ↦ decide (i = (⊥ : KappaIdx))⟩
    have hbotm : (⊥ : LexicographicCubeKappa.Space) < m :=
      ⟨⊥, fun β hβ ↦ False.elim (not_lt_of_ge bot_le hβ), rfl, by simp [m]⟩
    have hmtop : m < ⊤ :=
      ⟨Order.succ (⊥ : KappaIdx), fun β hβ ↦ by
        have hβbot : β = ⊥ := le_antisymm (Order.le_of_lt_succ hβ) bot_le
        subst hβbot
        simp [m]
        rfl,
        by simp [m, ne_of_gt (Order.lt_succ (⊥ : KappaIdx))], rfl⟩
    have hmem : m ∈ Ioo (⊥ : LexicographicCubeKappa.Space) ⊤ := ⟨hbotm, hmtop⟩
    rw [hemp] at hmem
    exact hmem
  · exact not_lt_of_ge bot_le hgt

/-- The connected jump-quotient of `{0, 1}^κ` is connected. -/
theorem preconnectedSpace : PreconnectedSpace Space := inferInstance

/-- The connected jump-quotient of `{0, 1}^κ` is connected (as `ConnectedSpace`). -/
theorem connectedSpace : ConnectedSpace Space := ⟨nonempty⟩

/-- The connected jump-quotient of `{0, 1}^κ` is linearly orderable. -/
theorem linearlyOrderable :
    ∃ o : LinearOrder Space, @OrderTopology Space _ o.toPreorder :=
  ⟨inferInstance, inferInstance⟩

/-- The connected jump-quotient of `{0, 1}^κ` has cardinality strictly greater than `𝔠`. -/
theorem not_cardinalityAtMostContinuum : ¬(#Space ≤ 𝔠) := by
  classical
  intro hle
  let φ : LexicographicCubeKappa.Space → Space × Bool :=
    fun f ↦ (proj f, decide (f = repMin (proj f)))
  have hφ : Injective φ := by
    intro f₁ f₂ h
    have hq : proj f₁ = proj f₂ := congrArg Prod.fst h
    have hb : decide (f₁ = repMin (proj f₁)) = decide (f₂ = repMin (proj f₂)) :=
      congrArg Prod.snd h
    rcases (repMin_mem_and_repMax_mem (proj f₁)).2.2 f₁ rfl with h1 | h1 <;>
      rcases (repMin_mem_and_repMax_mem (proj f₁)).2.2 f₂ hq.symm with h2 | h2
    · exact h1.trans h2.symm
    · have h1' : f₁ = repMin (proj f₁) := h1
      have hbt : decide (f₂ = repMin (proj f₂)) = true := hb.symm.trans (decide_eq_true h1')
      exact h1'.trans (hq ▸ (of_decide_eq_true hbt).symm)
    · have h2' : f₂ = repMin (proj f₂) := hq ▸ h2
      have hbt : decide (f₁ = repMin (proj f₁)) = true := hb.trans (decide_eq_true h2')
      exact (of_decide_eq_true hbt).trans (hq ▸ h2'.symm)
    · exact h1.trans h2.symm
  have hcard : #LexicographicCubeKappa.Space ≤ #(Space × Bool) := Cardinal.mk_le_of_injective hφ
  rw [Cardinal.mk_prod, Cardinal.lift_id, Cardinal.lift_id, Cardinal.mk_bool] at hcard
  have h2 : (2 : Cardinal.{0}) ≤ 𝔠 :=
    (Cardinal.mk_bool ▸ Cardinal.mk_le_aleph0).trans Cardinal.aleph0_lt_continuum.le
  exact LexicographicCubeKappa.not_cardinalityAtMostContinuum
    (hcard.trans ((mul_le_mul' hle h2).trans_eq
      (Cardinal.mul_eq_self Cardinal.aleph0_lt_continuum.le)))

/-- Helper: `#(Finset α) ≤ 𝔠` whenever `#α ≤ 𝔠` (for `α : Type`). -/
private theorem mk_finset_le_continuum {α : Type} (hα : #α ≤ 𝔠) : #(Finset α) ≤ 𝔠 := by
  by_cases hinf : Infinite α
  · rw [Cardinal.mk_finset_of_infinite]
    exact hα
  · have : Finite α := not_infinite_iff_finite.1 hinf
    have : Countable (Finset α) := inferInstance
    exact Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le

/-- The connected jump-quotient of `{0, 1}^κ` has weight at most `𝔠` (continuous image of compact
`{0, 1}^κ`, which has weight `≤ 𝔠`). -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space := by
  have : CompactSpace LexicographicCubeKappa.Space := LexicographicCubeKappa.compactSpace
  obtain ⟨B, hB, hBc⟩ := LexicographicCubeKappa.weightAtMostContinuum.out
  let V : Finset B → Set Space := fun F ↦ (proj '' (⋃ b ∈ F, b.val)ᶜ)ᶜ
  refine ⟨⟨range V, ?_, Cardinal.mk_range_le.trans (mk_finset_le_continuum hBc)⟩⟩
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨F, rfl⟩
    have hUo : IsOpen (⋃ b ∈ F, b.val) := isOpen_biUnion fun b _ ↦ hB.isOpen b.property
    exact (hUo.isClosed_compl.isCompact.image continuous_proj).isClosed.isOpen_compl
  · intro y W hyW hWo
    have hK : IsCompact (proj ⁻¹' {y}) := (isClosed_singleton.preimage continuous_proj).isCompact
    have hpre : IsOpen (proj ⁻¹' W) := hWo.preimage continuous_proj
    have hcov : ∀ x : proj ⁻¹' {y}, ∃ b : B, x.val ∈ b.val ∧ b.val ⊆ proj ⁻¹' W := fun x ↦ by
      have hxW : x.val ∈ proj ⁻¹' W := by
        change proj x.val ∈ W
        rw [mem_singleton_iff.1 x.property]
        exact hyW
      obtain ⟨U, hUB, hxU, hUW⟩ := hB.isOpen_iff.1 hpre x.val hxW
      exact ⟨⟨U, hUB⟩, hxU, hUW⟩
    choose b hbmem hbsub using hcov
    obtain ⟨t, ht⟩ := hK.elim_finite_subcover (fun x : proj ⁻¹' {y} ↦ (b x).val)
      (fun x ↦ hB.isOpen (b x).property) (fun x hx ↦ mem_iUnion.2 ⟨⟨x, hx⟩, hbmem ⟨x, hx⟩⟩)
    let F : Finset B := t.image b
    refine ⟨V F, ⟨F, rfl⟩, ?_, ?_⟩
    · rintro ⟨x, hxnot, hfx⟩
      obtain ⟨x₀, hx₀t, hxx₀⟩ := mem_iUnion₂.1 (ht hfx)
      exact hxnot (mem_iUnion₂.2 ⟨b x₀, Finset.mem_image_of_mem b hx₀t, hxx₀⟩)
    · intro z hz
      obtain ⟨x, rfl⟩ := Quotient.exists_rep z
      have hxU : x ∈ ⋃ c ∈ F, c.val := by
        by_contra hnot
        exact hz ⟨x, hnot, rfl⟩
      obtain ⟨c, hcF, hxc⟩ := mem_iUnion₂.1 hxU
      rcases Finset.mem_image.1 hcF with ⟨x₀, _, rfl⟩
      exact hbsub x₀ hxc

/-- The connected jump-quotient of `{0, 1}^κ` has a nontrivial convergent sequence. -/
theorem hasNontrivialConvergentSequence : HasNontrivialConvergentSequence Space := by
  have : CompactSpace Space := compactSpace
  have : RadialSpace Space := CompactHausdorff.linearlyOrderable_radial linearlyOrderable
  have : SeqCompactSpace Space := CompactHausdorff.radial_compact_t2_seqCompact
  have hinf : ¬Finite Space := fun _ ↦
    not_cardinalityAtMostContinuum (Cardinal.mk_le_aleph0.trans Cardinal.aleph0_lt_continuum.le)
  exact CompactHausdorff.seqCompact_infinite_hasNontrivialConvergentSequence hinf

/-- The connected jump-quotient of `{0, 1}^κ` is not first countable. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology Space := fun _ ↦
  have : CompactSpace Space := compactSpace
  not_cardinalityAtMostContinuum CompactHausdorff.arhangelskii_firstCountable_compact_t2

/-- The connected jump-quotient of `{0, 1}^κ` does not have countable tightness. -/
theorem not_countablyTightSpace : ¬CountablyTightSpace Space := fun _ ↦
  not_firstCountableTopology
    (CompactHausdorff.linearlyOrderable_countablyTight_firstCountable linearlyOrderable)

/-- The connected jump-quotient of `{0, 1}^κ` is not hereditarily paracompact. -/
theorem not_hereditarilyParacompactSpace : ¬HereditarilyParacompactSpace Space := fun _ ↦
  have : CompactSpace Space := compactSpace
  not_firstCountableTopology
    (CompactHausdorff.compact_linearlyOrderable_hereditarilyParacompact_firstCountable
      linearlyOrderable)

end ConnectedLexicographicCubeKappa

/-! ### 5. Stone space of the Lebesgue measure algebra of `[0, 1]` -/

namespace MeasureAlgebraStoneSpace

open MeasureTheory

/-- Lebesgue measure restricted to `[0, 1]`. -/
def μ : Measure ℝ := volume.restrict (Icc (0 : ℝ) 1)

/-- `μ Set.univ = 1`. -/
theorem μ_univ : μ Set.univ = 1 := by
  simp [μ, Real.volume_Icc]

/-- `μ` is a finite measure. -/
instance instIsFiniteMeasure : IsFiniteMeasure μ :=
  ⟨by rw [μ_univ]; exact ENNReal.one_lt_top⟩

/-- Measurable subsets of `ℝ`, living in `Type`. -/
abbrev MeasSet : Type := {s : Set ℝ // MeasurableSet s}

/-- Equivalence relation of `μ`-a.e. equality on measurable subsets of `ℝ`. -/
def measSetoid : Setoid MeasSet where
  r s t := s.val =ᵐ[μ] t.val
  iseqv := ⟨fun _ ↦ Eventually.of_forall fun _ ↦ Iff.rfl, fun h ↦ h.symm, fun h1 h2 ↦ h1.trans h2⟩

/-- The Lebesgue measure algebra of `[0, 1]` (measurable sets modulo `μ`-null sets), in `Type`. -/
abbrev MeasureAlg : Type := Quotient measSetoid

namespace MeasureAlg

/-- Quotient constructor from a measurable set. -/
def mk (s : Set ℝ) (hs : MeasurableSet s) : MeasureAlg := Quotient.mk measSetoid ⟨s, hs⟩

/-- Bottom element `[∅]` of the measure algebra. -/
def bot : MeasureAlg := mk ∅ MeasurableSet.empty

/-- Top element `[Set.univ]` of the measure algebra. -/
def top : MeasureAlg := mk Set.univ MeasurableSet.univ

/-- `μ`-a.e. equality respects set union. -/
theorem ae_eq_union {s₁ t₁ s₂ t₂ : Set ℝ} (h1 : s₁ =ᵐ[μ] t₁) (h2 : s₂ =ᵐ[μ] t₂) :
    (s₁ ∪ s₂ : Set ℝ) =ᵐ[μ] (t₁ ∪ t₂ : Set ℝ) := by
  filter_upwards [h1, h2] with x hx1 hx2
  simp only [mem_union] at hx1 hx2 ⊢
  exact or_congr hx1 hx2

/-- `μ`-a.e. equality respects set intersection. -/
theorem ae_eq_inter {s₁ t₁ s₂ t₂ : Set ℝ} (h1 : s₁ =ᵐ[μ] t₁) (h2 : s₂ =ᵐ[μ] t₂) :
    (s₁ ∩ s₂ : Set ℝ) =ᵐ[μ] (t₁ ∩ t₂ : Set ℝ) := by
  filter_upwards [h1, h2] with x hx1 hx2
  simp only [mem_inter_iff] at hx1 hx2 ⊢
  exact and_congr hx1 hx2

/-- `μ`-a.e. equality respects set complement. -/
theorem ae_eq_compl {s t : Set ℝ} (h : s =ᵐ[μ] t) : (sᶜ : Set ℝ) =ᵐ[μ] (tᶜ : Set ℝ) := by
  filter_upwards [h] with x hx
  simp only [mem_compl_iff] at hx ⊢
  exact not_congr hx

/-- Binary join `[s] ⊔ [t] = [s ∪ t]`. -/
def sup : MeasureAlg → MeasureAlg → MeasureAlg :=
  Quotient.lift₂ (fun s t ↦ mk (s.val ∪ t.val) (s.property.union t.property))
    fun _ _ _ _ h1 h2 ↦ Quotient.sound (ae_eq_union h1 h2)

/-- Binary meet `[s] ⊓ [t] = [s ∩ t]`. -/
def inf : MeasureAlg → MeasureAlg → MeasureAlg :=
  Quotient.lift₂ (fun s t ↦ mk (s.val ∩ t.val) (s.property.inter t.property))
    fun _ _ _ _ h1 h2 ↦ Quotient.sound (ae_eq_inter h1 h2)

/-- Complement `[s]ᶜ = [sᶜ]`. -/
def compl : MeasureAlg → MeasureAlg :=
  Quotient.lift (fun s ↦ mk s.valᶜ s.property.compl)
    fun _ _ h ↦ Quotient.sound (ae_eq_compl h)

/-- Representative measurable set of a measure-algebra element. -/
def rep (a : MeasureAlg) : Set ℝ := (Quotient.out a).val

/-- Measurability of `rep a`. -/
theorem measurableSet_rep (a : MeasureAlg) : MeasurableSet (rep a) := (Quotient.out a).property

/-- `mk (rep a) _ = a`. -/
theorem mk_rep (a : MeasureAlg) : mk (rep a) (measurableSet_rep a) = a := Quotient.out_eq a

/-- `rep (mk s hs) =ᵐ[μ] s`. -/
theorem rep_mk_ae (s : Set ℝ) (hs : MeasurableSet s) : rep (mk s hs) =ᵐ[μ] s :=
  Quotient.mk_out (s := measSetoid) ⟨s, hs⟩

/-- Partial order on `MeasureAlg`: `a ≤ b` iff `μ (rep a \ rep b) = 0`. -/
def le (a b : MeasureAlg) : Prop := μ (rep a \ rep b) = 0

/-- `le` in terms of any representatives. -/
theorem le_iff_measure_diff_eq_zero {s t : Set ℝ} (hs : MeasurableSet s) (ht : MeasurableSet t) :
    le (mk s hs) (mk t ht) ↔ μ (s \ t) = 0 := by
  have h1 : rep (mk s hs) =ᵐ[μ] s := rep_mk_ae s hs
  have h2 : rep (mk t ht) =ᵐ[μ] t := rep_mk_ae t ht
  have hdiff : (rep (mk s hs) \ rep (mk t ht) : Set ℝ) =ᵐ[μ] (s \ t : Set ℝ) := by
    filter_upwards [h1, h2] with x hx1 hx2
    simp only [Set.mem_sdiff] at hx1 hx2 ⊢
    exact and_congr hx1 (not_congr hx2)
  change μ (rep (mk s hs) \ rep (mk t ht)) = 0 ↔ μ (s \ t) = 0
  rw [measure_congr hdiff]

/-- Measure of an element of `MeasureAlg` as a real number in `[0, 1]`. -/
def val (a : MeasureAlg) : ℝ := (μ (rep a)).toReal

/-- `val` of a class `[s]` equals `(μ s).toReal`. -/
theorem val_mk (s : Set ℝ) (hs : MeasurableSet s) : val (mk s hs) = (μ s).toReal :=
  congrArg ENNReal.toReal (measure_congr (rep_mk_ae s hs))

/-- `val a = 0 ↔ a = bot`. -/
theorem val_eq_zero_iff (a : MeasureAlg) : val a = 0 ↔ a = bot := by
  rw [← mk_rep a]
  change (μ (rep (mk (rep a) (measurableSet_rep a)))).toReal = 0 ↔
    mk (rep a) (measurableSet_rep a) = mk ∅ MeasurableSet.empty
  rw [measure_congr (rep_mk_ae (rep a) (measurableSet_rep a)),
    ENNReal.toReal_eq_zero_iff]
  have hne : μ (rep a) ≠ ⊤ := measure_ne_top μ _
  simp only [hne, or_false]
  constructor
  · intro h0
    apply Quotient.sound
    change rep a =ᵐ[μ] (∅ : Set ℝ)
    exact ae_eq_empty.2 h0
  · intro hq
    have hae : rep a =ᵐ[μ] (∅ : Set ℝ) := Quotient.exact hq
    rw [measure_congr hae, measure_empty]

/-- If `a ≤ b` and `b ≤ a`, then `a = b`. -/
theorem eq_of_le_of_le {a b : MeasureAlg} (hab : le a b) (hba : le b a) : a = b := by
  rw [← mk_rep a, ← mk_rep b]
  apply Quotient.sound
  change rep a =ᵐ[μ] rep b
  rw [ae_eq_set]
  exact ⟨hab, hba⟩

/-- `a ≤ b` implies `sup a b = b`. -/
theorem sup_eq_right_of_le {a b : MeasureAlg} (hab : le a b) : sup a b = b := by
  rw [← mk_rep a, ← mk_rep b]
  apply Quotient.sound
  change (rep a ∪ rep b : Set ℝ) =ᵐ[μ] rep b
  rw [ae_eq_set]
  refine ⟨?_, by rw [Set.sdiff_eq_empty.2 subset_union_right, measure_empty]⟩
  have hEq : (rep a ∪ rep b) \ rep b = rep a \ rep b := by ext x; simp
  rw [hEq]
  exact hab

/-- `a ≤ b` iff `inf a (compl b) = bot`. -/
theorem le_iff_inf_compl_eq_bot (a b : MeasureAlg) : le a b ↔ inf a (compl b) = bot := by
  rw [← mk_rep a, ← mk_rep b]
  change le (mk (rep a) (measurableSet_rep a)) (mk (rep b) (measurableSet_rep b)) ↔
    mk (rep a ∩ (rep b)ᶜ) ((measurableSet_rep a).inter (measurableSet_rep b).compl) =
      mk ∅ MeasurableSet.empty
  rw [le_iff_measure_diff_eq_zero]
  constructor
  · intro h0
    apply Quotient.sound
    change (rep a ∩ (rep b)ᶜ : Set ℝ) =ᵐ[μ] (∅ : Set ℝ)
    exact ae_eq_empty.2 (by rwa [← Set.sdiff_eq])
  · intro hq
    have hae : (rep a ∩ (rep b)ᶜ : Set ℝ) =ᵐ[μ] (∅ : Set ℝ) := Quotient.exact hq
    rw [Set.sdiff_eq, measure_congr hae, measure_empty]

/-- **Completeness of `MeasureAlg`**: every subset `A ⊆ MeasureAlg` has a least upper bound
attained by a countable union. -/
theorem exists_lub (A : Set MeasureAlg) :
    ∃ s : MeasureAlg, (∀ a ∈ A, le a s) ∧ ∀ u, (∀ a ∈ A, le a u) → le s u := by
  classical
  let C : Set ℝ :=
    {r | ∃ T : Set MeasureAlg, T ⊆ A ∧ T.Countable ∧ r = (μ (⋃ a ∈ T, rep a)).toReal}
  have hCne : C.Nonempty := ⟨0, ∅, empty_subset A, countable_empty, by simp⟩
  have hCbdd : BddAbove C := by
    refine ⟨1, ?_⟩
    rintro r ⟨T, _, _, rfl⟩
    have hle : μ (⋃ a ∈ T, rep a) ≤ μ Set.univ := measure_mono (subset_univ _)
    rw [μ_univ] at hle
    exact ENNReal.toReal_le_of_le_ofReal zero_le_one (by simpa using hle)
  let M : ℝ := sSup C
  have hpick : ∀ n : ℕ, ∃ T : Set MeasureAlg, T ⊆ A ∧ T.Countable ∧
      M - 1 / ((n : ℝ) + 1) < (μ (⋃ a ∈ T, rep a)).toReal := by
    intro n
    have hlt : M - 1 / ((n : ℝ) + 1) < M := sub_lt_self M (by positivity)
    obtain ⟨r, hrC, hrl⟩ := exists_lt_of_lt_csSup hCne hlt
    rcases hrC with ⟨T, hTA, hTc, rfl⟩
    exact ⟨T, hTA, hTc, hrl⟩
  choose T hTA hTc hTgt using hpick
  let Tall : Set MeasureAlg := ⋃ n : ℕ, T n
  have hTallA : Tall ⊆ A := iUnion_subset hTA
  have hTallc : Tall.Countable := countable_iUnion hTc
  let E : Set ℝ := ⋃ a ∈ Tall, rep a
  have hEmeas : MeasurableSet E := MeasurableSet.biUnion hTallc fun a _ ↦ measurableSet_rep a
  have hEM : (μ E).toReal = M := by
    apply le_antisymm
    · exact le_csSup hCbdd ⟨Tall, hTallA, hTallc, rfl⟩
    · refine le_of_forall_pos_le_add fun ε hε ↦ ?_
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
      have hsub : (⋃ a ∈ T n, rep a) ⊆ E :=
        biUnion_subset_biUnion_left (subset_iUnion T n)
      have hle : (μ (⋃ a ∈ T n, rep a)).toReal ≤ (μ E).toReal :=
        ENNReal.toReal_mono (measure_ne_top μ E) (measure_mono hsub)
      linarith [hTgt n]
  let s : MeasureAlg := mk E hEmeas
  refine ⟨s, ?_, ?_⟩
  · intro a haA
    rw [← mk_rep a]
    change le (mk (rep a) (measurableSet_rep a)) (mk E hEmeas)
    rw [le_iff_measure_diff_eq_zero]
    have hUmeas : MeasurableSet (rep a ∪ E) := (measurableSet_rep a).union hEmeas
    have hleM : (μ (rep a ∪ E)).toReal ≤ M := by
      refine le_csSup hCbdd ⟨insert a Tall, insert_subset haA hTallA, hTallc.insert a, ?_⟩
      congr 1
      congr 1
      ext x
      simp [E]
    have hgeM : M ≤ (μ (rep a ∪ E)).toReal := by
      rw [← hEM]
      exact ENNReal.toReal_mono (measure_ne_top μ _) (measure_mono subset_union_right)
    have hEq_real : (μ (rep a ∪ E)).toReal = (μ E).toReal :=
      (le_antisymm hleM hgeM).trans hEM.symm
    have hEq : μ (rep a ∪ E) = μ E :=
      (ENNReal.toReal_eq_toReal_iff' (measure_ne_top μ _) (measure_ne_top μ _)).1 hEq_real
    have hsplit : μ (rep a ∪ E) = μ (rep a \ E) + μ E := by
      have h1 : rep a ∪ E = (rep a \ E) ∪ E := (Set.sdiff_union_self).symm
      rw [h1, measure_union disjoint_sdiff_left hEmeas]
    rw [hsplit] at hEq
    exact ENNReal.add_right_inj (measure_ne_top μ E) |>.1 (by simpa using hEq)
  · intro u hu
    rw [← mk_rep u]
    change le (mk E hEmeas) (mk (rep u) (measurableSet_rep u))
    rw [le_iff_measure_diff_eq_zero]
    have hEq : E \ rep u = ⋃ a ∈ Tall, rep a \ rep u := by
      ext x
      simp only [E, Set.mem_sdiff, mem_iUnion]
      exact ⟨fun ⟨⟨a, ha, hxa⟩, hxu⟩ ↦ ⟨a, ha, hxa, hxu⟩,
        fun ⟨a, ha, hxa, hxu⟩ ↦ ⟨⟨a, ha, hxa⟩, hxu⟩⟩
    rw [hEq, measure_biUnion_null_iff hTallc]
    intro a haTall
    exact hu a (hTallA haTall)

/-- Cardinality of `MeasureAlg` is at most `𝔠`: every measurable set agrees `μ`-a.e. with a `G_δ`
intersection of open sets in `ℝ`, and each open set is determined by the elements of
`countableBasis ℝ` contained in it. -/
theorem card_le_continuum : #MeasureAlg ≤ 𝔠 := by
  classical
  let B : Set (Set ℝ) := countableBasis ℝ
  have hB : IsTopologicalBasis B := isBasis_countableBasis ℝ
  have hBc : B.Countable := countable_countableBasis ℝ
  have hopen : ∀ (a : MeasureAlg) (n : ℕ),
      ∃ U : Set ℝ, rep a ∩ Icc (0 : ℝ) 1 ⊆ U ∧ IsOpen U ∧
        volume U < volume (rep a ∩ Icc (0 : ℝ) 1) + (1 / ((n : ℝ≥0∞) + 1)) := by
    intro a n
    have hfin : volume (rep a ∩ Icc (0 : ℝ) 1) ≠ ∞ :=
      ne_top_of_le_ne_top (by simp [Real.volume_Icc]) (measure_mono inter_subset_right)
    have hpos : (1 : ℝ≥0∞) / ((n : ℝ≥0∞) + 1) ≠ 0 := by
      rw [one_div]
      exact ENNReal.inv_ne_zero.2
        (ENNReal.add_ne_top.2 ⟨ENNReal.natCast_ne_top n, ENNReal.one_ne_top⟩)
    exact (rep a ∩ Icc (0 : ℝ) 1).exists_isOpen_lt_add hfin hpos
  choose U hUsub hUo hUvol using hopen
  let φ : MeasureAlg → (ℕ → Set B) := fun a n ↦ {V : B | V.val ⊆ U a n}
  have hφ : Injective φ := by
    intro a b hab
    have hUeq : ∀ n : ℕ, U a n = U b n := by
      intro n
      have hopen_eq : ∀ {O : Set ℝ}, IsOpen O → O = ⋃₀ {W ∈ B | W ⊆ O} := fun {O} hOo ↦ by
        ext x
        constructor
        · intro hxO
          obtain ⟨W, hWB, hxW, hWO⟩ := hB.isOpen_iff.1 hOo x hxO
          exact ⟨W, ⟨hWB, hWO⟩, hxW⟩
        · rintro ⟨W, ⟨_, hWO⟩, hxW⟩
          exact hWO hxW
      rw [hopen_eq (hUo a n), hopen_eq (hUo b n)]
      congr 1
      ext W
      constructor
      · rintro ⟨hWB, hWU⟩
        have hmem : (⟨W, hWB⟩ : B) ∈ φ a n := hWU
        rw [hab] at hmem
        exact ⟨hWB, hmem⟩
      · rintro ⟨hWB, hWU⟩
        have hmem : (⟨W, hWB⟩ : B) ∈ φ b n := hWU
        rw [← hab] at hmem
        exact ⟨hWB, hmem⟩
    have hae_G : ∀ c : MeasureAlg, rep c =ᵐ[μ] (⋂ n : ℕ, U c n) := by
      intro c
      let G : Set ℝ := ⋂ n : ℕ, U c n
      have hGmeas : MeasurableSet G := MeasurableSet.iInter fun n ↦ (hUo c n).measurableSet
      rw [ae_eq_set]
      refine ⟨?_, ?_⟩
      · have hsub : rep c ∩ Icc (0 : ℝ) 1 ⊆ G := subset_iInter fun n ↦ hUsub c n
        have hemp : (rep c \ G) ∩ Icc (0 : ℝ) 1 = ∅ := by
          ext x
          simp only [mem_inter_iff, Set.mem_sdiff, mem_empty_iff_false, iff_false, not_and]
          intro ⟨hxc, hxG⟩ hxI
          exact hxG (hsub ⟨hxc, hxI⟩)
        change volume.restrict (Icc (0 : ℝ) 1) (rep c \ G) = 0
        rw [Measure.restrict_apply ((measurableSet_rep c).diff hGmeas), hemp, measure_empty]
      · have hle_n : ∀ n : ℕ, μ G ≤ μ (rep c) + 1 / ((n : ℝ≥0∞) + 1) := by
          intro n
          have h1 : μ G ≤ μ (U c n) := measure_mono (iInter_subset (U c) n)
          have h2 : μ (U c n) ≤ volume (U c n) := Measure.restrict_le_self _
          have h3 : volume (rep c ∩ Icc (0 : ℝ) 1) = μ (rep c) := by
            rw [μ, Measure.restrict_apply (measurableSet_rep c)]
          exact h1.trans (h2.trans ((hUvol c n).le.trans (by rw [h3])))
        have hμG_le : μ G ≤ μ (rep c) := by
          have hreal : (μ G).toReal ≤ (μ (rep c)).toReal := by
            refine le_of_forall_pos_le_add fun ε hε ↦ ?_
            obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
            have hle' := ENNReal.toReal_mono
              (ENNReal.add_ne_top.2 ⟨measure_ne_top μ _, by
                rw [one_div]; exact ENNReal.inv_ne_top.2 (by simp)⟩) (hle_n n)
            rw [ENNReal.toReal_add (measure_ne_top μ _) (by
                rw [one_div]; exact ENNReal.inv_ne_top.2 (by simp)),
              ENNReal.toReal_div, ENNReal.toReal_one,
              ENNReal.toReal_add (ENNReal.natCast_ne_top n) ENNReal.one_ne_top,
              ENNReal.toReal_natCast, ENNReal.toReal_one] at hle'
            linarith
          exact (ENNReal.toReal_le_toReal (measure_ne_top μ _) (measure_ne_top μ _)).1 hreal
        have hsub : rep c ∩ Icc (0 : ℝ) 1 ⊆ G ∩ Icc (0 : ℝ) 1 :=
          fun x hx ↦ ⟨mem_iInter.2 fun n ↦ hUsub c n hx, hx.2⟩
        have hsplit : μ (G \ rep c) + μ (rep c) = μ G := by
          have h1 : (G \ rep c) ∩ Icc (0 : ℝ) 1 ∪ (rep c ∩ Icc (0 : ℝ) 1) =
              G ∩ Icc (0 : ℝ) 1 := by
            ext x
            simp only [mem_union, mem_inter_iff, Set.mem_sdiff]
            constructor
            · rintro (⟨⟨hxG, _⟩, hxI⟩ | ⟨hxc, hxI⟩)
              · exact ⟨hxG, hxI⟩
              · exact hsub ⟨hxc, hxI⟩
            · rintro ⟨hxG, hxI⟩
              by_cases hxc : x ∈ rep c
              · exact Or.inr ⟨hxc, hxI⟩
              · exact Or.inl ⟨⟨hxG, hxc⟩, hxI⟩
          have hdisj : Disjoint ((G \ rep c) ∩ Icc (0 : ℝ) 1) (rep c ∩ Icc (0 : ℝ) 1) :=
            disjoint_left.2 fun x ⟨⟨_, hnc⟩, _⟩ ⟨hc, _⟩ ↦ hnc hc
          change volume.restrict (Icc (0 : ℝ) 1) (G \ rep c) +
              volume.restrict (Icc (0 : ℝ) 1) (rep c) =
              volume.restrict (Icc (0 : ℝ) 1) G
          rw [Measure.restrict_apply (hGmeas.diff (measurableSet_rep c)),
            Measure.restrict_apply (measurableSet_rep c),
            Measure.restrict_apply hGmeas,
            ← measure_union hdisj ((measurableSet_rep c).inter measurableSet_Icc), h1]
        have hle2 : μ (G \ rep c) + μ (rep c) ≤ 0 + μ (rep c) := by
          rw [hsplit, zero_add]; exact hμG_le
        exact le_antisymm ((ENNReal.add_le_add_iff_right (measure_ne_top μ _)).1 hle2) zero_le
    rw [← mk_rep a, ← mk_rep b]
    apply Quotient.sound
    have hGeq : (⋂ n : ℕ, U a n) = (⋂ n : ℕ, U b n) := by simp only [hUeq]
    exact (hae_G a).trans (hGeq ▸ (hae_G b).symm)
  refine (Cardinal.mk_le_of_injective hφ).trans ?_
  rw [Cardinal.mk_arrow, Cardinal.mk_nat, Cardinal.mk_set, Cardinal.lift_id, Cardinal.lift_id]
  have hBle : #B ≤ ℵ₀ := Cardinal.le_aleph0_iff_set_countable.2 hBc
  calc
    (2 ^ #B) ^ ℵ₀ ≤ (2 ^ ℵ₀) ^ ℵ₀ :=
      Cardinal.power_le_power_right (Cardinal.power_le_power_left two_ne_zero hBle)
    _ = 𝔠 := by
      rw [Cardinal.two_power_aleph0, ← Cardinal.two_power_aleph0, ← Cardinal.power_mul,
        Cardinal.mul_eq_self le_rfl]

end MeasureAlg

/-- The Stone space of the Lebesgue measure algebra of `[0, 1]`: Boolean homomorphisms
`MeasureAlg → Bool` with the subspace topology from `MeasureAlg → Bool`, living in `Type`. -/
abbrev Space : Type :=
  {φ : MeasureAlg → Bool //
    φ MeasureAlg.bot = false ∧ φ MeasureAlg.top = true ∧
    (∀ a b, φ (MeasureAlg.sup a b) = (φ a || φ b)) ∧
    (∀ a b, φ (MeasureAlg.inf a b) = (φ a && φ b)) ∧
    (∀ a, φ (MeasureAlg.compl a) = !φ a)}

/-- The carrier of `Space` is closed in `MeasureAlg → Bool`. -/
private theorem isClosed_space_carrier :
    IsClosed {φ : MeasureAlg → Bool |
      φ MeasureAlg.bot = false ∧ φ MeasureAlg.top = true ∧
      (∀ a b, φ (MeasureAlg.sup a b) = (φ a || φ b)) ∧
      (∀ a b, φ (MeasureAlg.inf a b) = (φ a && φ b)) ∧
      (∀ a, φ (MeasureAlg.compl a) = !φ a)} := by
  have h1 : IsClosed {φ : MeasureAlg → Bool | φ MeasureAlg.bot = false} :=
    isClosed_eq (continuous_apply _) continuous_const
  have h2 : IsClosed {φ : MeasureAlg → Bool | φ MeasureAlg.top = true} :=
    isClosed_eq (continuous_apply _) continuous_const
  have h3 : IsClosed {φ : MeasureAlg → Bool |
      ∀ a b, φ (MeasureAlg.sup a b) = (φ a || φ b)} := by
    have hEq : {φ : MeasureAlg → Bool | ∀ a b, φ (MeasureAlg.sup a b) = (φ a || φ b)} =
        ⋂ a : MeasureAlg, ⋂ b : MeasureAlg,
          {φ : MeasureAlg → Bool | φ (MeasureAlg.sup a b) = (φ a || φ b)} := by
      ext φ; simp
    rw [hEq]
    refine isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
      isClosed_eq (continuous_apply _) ?_
    have hpair : Continuous (fun φ : MeasureAlg → Bool ↦ (φ a, φ b)) :=
      (continuous_apply a).prodMk (continuous_apply b)
    exact (continuous_of_discreteTopology (α := Bool × Bool) (f := fun p ↦ p.1 || p.2)).comp hpair
  have h4 : IsClosed {φ : MeasureAlg → Bool |
      ∀ a b, φ (MeasureAlg.inf a b) = (φ a && φ b)} := by
    have hEq : {φ : MeasureAlg → Bool | ∀ a b, φ (MeasureAlg.inf a b) = (φ a && φ b)} =
        ⋂ a : MeasureAlg, ⋂ b : MeasureAlg,
          {φ : MeasureAlg → Bool | φ (MeasureAlg.inf a b) = (φ a && φ b)} := by
      ext φ; simp
    rw [hEq]
    refine isClosed_iInter fun a ↦ isClosed_iInter fun b ↦
      isClosed_eq (continuous_apply _) ?_
    have hpair : Continuous (fun φ : MeasureAlg → Bool ↦ (φ a, φ b)) :=
      (continuous_apply a).prodMk (continuous_apply b)
    exact (continuous_of_discreteTopology (α := Bool × Bool) (f := fun p ↦ p.1 && p.2)).comp hpair
  have h5 : IsClosed {φ : MeasureAlg → Bool | ∀ a, φ (MeasureAlg.compl a) = !φ a} := by
    have hEq : {φ : MeasureAlg → Bool | ∀ a, φ (MeasureAlg.compl a) = !φ a} =
        ⋂ a : MeasureAlg, {φ : MeasureAlg → Bool | φ (MeasureAlg.compl a) = !φ a} := by
      ext φ; simp
    rw [hEq]
    refine isClosed_iInter fun a ↦
      isClosed_eq (continuous_apply _)
        ((continuous_of_discreteTopology (f := Bool.not)).comp (continuous_apply a))
  exact h1.inter (h2.inter (h3.inter (h4.inter h5)))

/-- The Stone space of the measure algebra is compact. -/
theorem compactSpace : CompactSpace Space :=
  isCompact_iff_compactSpace.1 isClosed_space_carrier.isCompact

/-- The Stone space of the measure algebra is Hausdorff. -/
theorem t2Space : T2Space Space := inferInstance

/-- The Stone space of the measure algebra is zero-dimensional. -/
theorem zeroDimensionalSpace : ZeroDimensionalSpace Space := inferInstance

/-- The basic clopen set `[a]` in `Space` associated to `a : MeasureAlg`. -/
def clopen (a : MeasureAlg) : Set Space := {φ : Space | φ.val a = true}

/-- `clopen a` is clopen in `Space`. -/
theorem isClopen_clopen (a : MeasureAlg) : IsClopen (clopen a) := by
  have hcont : Continuous fun φ : Space ↦ φ.val a :=
    (continuous_apply a).comp continuous_subtypeVal
  have hEq : clopen a = (fun φ : Space ↦ φ.val a) ⁻¹' {true} := rfl
  rw [hEq]
  exact ⟨isClosed_singleton.preimage hcont, (isOpen_discrete _).preimage hcont⟩

/-- `clopen` is monotone with respect to `MeasureAlg.le`. -/
theorem clopen_mono {a b : MeasureAlg} (hab : MeasureAlg.le a b) : clopen a ⊆ clopen b := by
  intro φ hφ
  have hsup : MeasureAlg.sup a b = b := MeasureAlg.sup_eq_right_of_le hab
  have hval := φ.property.2.2.1 a b
  rw [hsup, hφ] at hval
  change φ.val b = true
  simpa using hval

/-- `clopen (inf a b) = clopen a ∩ clopen b`. -/
theorem clopen_inf (a b : MeasureAlg) : clopen (MeasureAlg.inf a b) = clopen a ∩ clopen b := by
  ext φ
  simp only [clopen, mem_ofPred_eq, mem_inter_iff, φ.property.2.2.2.1 a b, Bool.and_eq_true]

/-- `clopen (compl a) = (clopen a)ᶜ`. -/
theorem clopen_compl (a : MeasureAlg) : clopen (MeasureAlg.compl a) = (clopen a)ᶜ := by
  ext φ
  simp only [clopen, mem_ofPred_eq, mem_compl_iff, φ.property.2.2.2.2 a, Bool.not_eq_true',
    Bool.eq_false_iff]

/-- `clopen bot = ∅`. -/
theorem clopen_bot : clopen MeasureAlg.bot = ∅ := by
  ext φ
  simp only [clopen, mem_ofPred_eq, mem_empty_iff_false, iff_false, φ.property.1]
  exact Bool.false_ne_true

/-- **Stone nonemptiness**: every nonzero element `a ≠ bot` of `MeasureAlg` belongs to some
ultrafilter `φ ∈ clopen a` (constructed via `Ultrafilter.of (ae μ ⊓ 𝓟 (rep a))`). -/
theorem exists_mem_clopen {a : MeasureAlg} (ha : a ≠ MeasureAlg.bot) :
    (clopen a).Nonempty := by
  classical
  let F : Filter ℝ := ae μ ⊓ 𝓟 (MeasureAlg.rep a)
  have hFne : F.NeBot := by
    rw [Filter.neBot_iff]
    intro hemp
    have hmem : (∅ : Set ℝ) ∈ F := hemp ▸ Filter.empty_mem_iff_bot.2 rfl
    rcases Filter.mem_inf_iff.1 hmem with ⟨s, hsae, t, htP, hst⟩
    have hsub : MeasureAlg.rep a ⊆ sᶜ := fun x hx hxs ↦ by
      have hx0 : x ∈ (∅ : Set ℝ) := hst ▸ ⟨hxs, htP hx⟩
      exact hx0
    have hzero : μ (MeasureAlg.rep a) = 0 :=
      measure_mono_null hsub (mem_ae_iff.1 hsae)
    apply ha
    rw [← MeasureAlg.val_eq_zero_iff]
    change (μ (MeasureAlg.rep a)).toReal = 0
    rw [hzero, ENNReal.toReal_zero]
  let u : Ultrafilter ℝ := Ultrafilter.of F
  have hu_le : (u : Filter ℝ) ≤ ae μ := (Ultrafilter.of_le F).trans inf_le_left
  have hu_rep : MeasureAlg.rep a ∈ u :=
    (Ultrafilter.of_le F) (Filter.mem_inf_of_right (mem_principal_self _))
  have hae_iff : ∀ {s t : Set ℝ}, s =ᵐ[μ] t → (s ∈ u ↔ t ∈ u) := by
    intro s t hst
    have hmem : {x : ℝ | x ∈ s ↔ x ∈ t} ∈ u := hu_le hst
    constructor
    · intro hs
      exact Filter.mem_of_superset (Filter.inter_mem hs hmem) fun x ⟨hxs, hxeq⟩ ↦ hxeq.1 hxs
    · intro ht
      exact Filter.mem_of_superset (Filter.inter_mem ht hmem) fun x ⟨hxt, hxeq⟩ ↦ hxeq.2 hxt
  let φ : MeasureAlg → Bool := fun x ↦ decide (MeasureAlg.rep x ∈ u)
  have hφ_mk : ∀ (s : Set ℝ) (hs : MeasurableSet s), φ (MeasureAlg.mk s hs) = decide (s ∈ u) :=
    fun s hs ↦ by
      simp only [φ, decide_eq_decide]
      exact hae_iff (MeasureAlg.rep_mk_ae s hs)
  have hφ_prop :
      φ MeasureAlg.bot = false ∧ φ MeasureAlg.top = true ∧
      (∀ x y, φ (MeasureAlg.sup x y) = (φ x || φ y)) ∧
      (∀ x y, φ (MeasureAlg.inf x y) = (φ x && φ y)) ∧
      (∀ x, φ (MeasureAlg.compl x) = !φ x) := by
    refine ⟨?_, ?_, ?_, ?_, ?_⟩
    · rw [MeasureAlg.bot, hφ_mk, decide_eq_false_iff_not]
      exact Ultrafilter.empty_notMem
    · rw [MeasureAlg.top, hφ_mk, decide_eq_true_eq]
      exact Filter.univ_mem
    · intro x y
      rw [← MeasureAlg.mk_rep x, ← MeasureAlg.mk_rep y]
      change φ (MeasureAlg.mk (MeasureAlg.rep x ∪ MeasureAlg.rep y) _) =
        (φ (MeasureAlg.mk (MeasureAlg.rep x) _) || φ (MeasureAlg.mk (MeasureAlg.rep y) _))
      rw [hφ_mk, hφ_mk, hφ_mk]
      by_cases hx : MeasureAlg.rep x ∈ u <;> by_cases hy : MeasureAlg.rep y ∈ u <;>
        simp [Ultrafilter.union_mem_iff, hx, hy]
    · intro x y
      rw [← MeasureAlg.mk_rep x, ← MeasureAlg.mk_rep y]
      change φ (MeasureAlg.mk (MeasureAlg.rep x ∩ MeasureAlg.rep y) _) =
        (φ (MeasureAlg.mk (MeasureAlg.rep x) _) && φ (MeasureAlg.mk (MeasureAlg.rep y) _))
      rw [hφ_mk, hφ_mk, hφ_mk]
      have hinter : (MeasureAlg.rep x ∩ MeasureAlg.rep y ∈ u) ↔
          (MeasureAlg.rep x ∈ u ∧ MeasureAlg.rep y ∈ u) := Filter.inter_mem_iff
      by_cases hx : MeasureAlg.rep x ∈ u <;> by_cases hy : MeasureAlg.rep y ∈ u <;>
        simp [hinter, hx, hy]
    · intro x
      rw [← MeasureAlg.mk_rep x]
      change φ (MeasureAlg.mk (MeasureAlg.rep x)ᶜ _) = !φ (MeasureAlg.mk (MeasureAlg.rep x) _)
      rw [hφ_mk, hφ_mk]
      by_cases hx : MeasureAlg.rep x ∈ u <;> simp [Ultrafilter.compl_mem_iff_notMem, hx]
  refine ⟨⟨φ, hφ_prop⟩, ?_⟩
  change decide (MeasureAlg.rep a ∈ u) = true
  exact decide_eq_true hu_rep

/-- The family `{clopen a | a : MeasureAlg}` is a topological basis of `Space`. -/
theorem isTopologicalBasis_clopen : IsTopologicalBasis (range clopen) := by
  classical
  refine isTopologicalBasis_of_isOpen_of_nhds
    (by rintro _ ⟨a, rfl⟩; exact (isClopen_clopen a).isOpen) ?_
  intro φ W hφW hWo
  rw [isOpen_induced_iff] at hWo
  rcases hWo with ⟨V, hVo, rfl⟩
  obtain ⟨F, t, ht, hFt⟩ := isOpen_pi_iff.1 hVo φ.val hφW
  have hbuild : ∀ G : Finset MeasureAlg,
      ∃ c : MeasureAlg, φ ∈ clopen c ∧
        ∀ ψ ∈ clopen c, ∀ a ∈ G, ψ.val a = φ.val a := by
    intro G
    induction G using Finset.induction_on with
    | empty =>
      exact ⟨MeasureAlg.top, φ.property.2.1, fun _ _ _ ha ↦ False.elim (Finset.notMem_empty _ ha)⟩
    | @insert a G' ha ih =>
      obtain ⟨c, hφc, hc⟩ := ih
      let a' : MeasureAlg := if φ.val a = true then a else MeasureAlg.compl a
      have hφa' : φ ∈ clopen a' := by
        dsimp only [a']
        cases h : φ.val a
        · simp [clopen, φ.property.2.2.2.2, h]
        · simp [clopen, h]
      refine ⟨MeasureAlg.inf a' c, ?_, fun ψ hψ b hb ↦ ?_⟩
      · rw [clopen_inf]
        exact ⟨hφa', hφc⟩
      · rw [clopen_inf] at hψ
        rcases Finset.mem_insert.1 hb with rfl | hbG'
        · have h1 := hψ.1
          dsimp only [a'] at h1
          cases h : φ.val b
          · simp only [h, Bool.false_eq_true, ite_false] at h1
            rw [clopen_compl] at h1
            exact Bool.eq_false_iff.2 h1
          · simp only [h, ite_true] at h1
            exact h1
        · exact hc ψ hψ.2 b hbG'
  obtain ⟨c, hφc, hc⟩ := hbuild F
  refine ⟨clopen c, ⟨c, rfl⟩, hφc, fun ψ hψ ↦ hFt fun a haF ↦ ?_⟩
  rw [hc ψ hψ a haF]
  exact (ht a haF).2

/-- The Stone space of the measure algebra is extremally disconnected. -/
theorem extremallyDisconnected : ExtremallyDisconnected Space := ⟨fun U hUo ↦ by
  let A : Set MeasureAlg := {a : MeasureAlg | clopen a ⊆ U}
  obtain ⟨s, hs_ub, hs_lub⟩ := MeasureAlg.exists_lub A
  have hcl : closure U = clopen s := by
    apply Subset.antisymm
    · refine closure_minimal (fun φ hφU ↦ ?_) (isClopen_clopen s).isClosed
      obtain ⟨_, ⟨a, rfl⟩, hφa, haU⟩ := isTopologicalBasis_clopen.isOpen_iff.1 hUo φ hφU
      exact clopen_mono (hs_ub a haU) hφa
    · intro φ hφs
      rw [mem_closure_iff]
      intro W hWo hφW
      obtain ⟨_, ⟨b, rfl⟩, hφb, hbW⟩ := isTopologicalBasis_clopen.isOpen_iff.1 hWo φ hφW
      by_contra hdisj
      have hdisj' : ∀ a ∈ A, MeasureAlg.le a (MeasureAlg.compl b) := by
        intro a haA
        rw [MeasureAlg.le_iff_inf_compl_eq_bot]
        by_contra hne
        obtain ⟨ψ, hψ⟩ := exists_mem_clopen hne
        have hcomp : MeasureAlg.compl (MeasureAlg.compl b) = b := by
          rw [← MeasureAlg.mk_rep b]
          apply Quotient.sound
          simp [compl_compl]
        rw [hcomp, clopen_inf] at hψ
        exact hdisj ⟨ψ, hbW hψ.2, haA hψ.1⟩
      have hs_le : MeasureAlg.le s (MeasureAlg.compl b) := hs_lub (MeasureAlg.compl b) hdisj'
      have hφnb : φ ∈ clopen (MeasureAlg.compl b) := clopen_mono hs_le hφs
      rw [clopen_compl] at hφnb
      exact hφnb hφb
  rw [hcl]
  exact (isClopen_clopen s).isOpen⟩

/-- The Stone space of the measure algebra satisfies the countable chain condition. -/
theorem countableChainCondition :
    ∀ S : Set (Set Space), (∀ s ∈ S, IsOpen s ∧ s.Nonempty) → S.PairwiseDisjoint id →
      S.Countable := by
  classical
  intro S hSo hSdisj
  have hpick : ∀ U : S, ∃ a : MeasureAlg, clopen a ⊆ U.val ∧ a ≠ MeasureAlg.bot := by
    intro U
    obtain ⟨φ, hφU⟩ := (hSo U.val U.property).2
    obtain ⟨_, ⟨a, rfl⟩, hφa, haU⟩ :=
      isTopologicalBasis_clopen.isOpen_iff.1 (hSo U.val U.property).1 φ hφU
    refine ⟨a, haU, fun hbot ↦ ?_⟩
    rw [hbot, clopen_bot] at hφa
    exact hφa
  choose a haSub haNe using hpick
  have haPos : ∀ U : S, 0 < MeasureAlg.val (a U) := fun U ↦
    lt_of_le_of_ne ENNReal.toReal_nonneg
      (Ne.symm fun h0 ↦ haNe U ((MeasureAlg.val_eq_zero_iff _).1 h0))
  have haDisj : ∀ {U V : S}, U ≠ V → μ (MeasureAlg.rep (a U) ∩ MeasureAlg.rep (a V)) = 0 := by
    intro U V hUV
    have hbot : MeasureAlg.inf (a U) (a V) = MeasureAlg.bot := by
      by_contra hne
      obtain ⟨φ, hφ⟩ := exists_mem_clopen hne
      rw [clopen_inf] at hφ
      have hne' : U.val ≠ V.val := fun h ↦ hUV (Subtype.ext h)
      exact (disjoint_left.1 (hSdisj U.property V.property hne')) (haSub U hφ.1) (haSub V hφ.2)
    have h0 := (MeasureAlg.val_eq_zero_iff _).2 hbot
    rw [← MeasureAlg.mk_rep (a U), ← MeasureAlg.mk_rep (a V)] at h0
    change MeasureAlg.val (MeasureAlg.mk (MeasureAlg.rep (a U) ∩ MeasureAlg.rep (a V)) _) = 0 at h0
    rw [MeasureAlg.val_mk, ENNReal.toReal_eq_zero_iff] at h0
    exact h0.resolve_right (measure_ne_top μ _)
  let Sn : ℕ → Set S := fun n ↦ {U : S | 1 / ((n : ℝ) + 1) ≤ MeasureAlg.val (a U)}
  have hSn_fin : ∀ n : ℕ, (Sn n).Finite := by
    intro n
    by_contra hinf
    have hinf' : (Sn n).Infinite := hinf
    obtain ⟨F, hFsub, hFcard⟩ := hinf'.exists_subset_card_eq (n + 2)
    have hsum_le : ∑ U ∈ F, μ (MeasureAlg.rep (a U)) ≤ 1 := by
      have hle_ind : ∀ G : Finset S,
          ∑ U ∈ G, μ (MeasureAlg.rep (a U)) = μ (⋃ U ∈ G, MeasureAlg.rep (a U)) := by
        intro G
        induction G using Finset.induction_on with
        | empty => simp
        | @insert U G' hUG' ih =>
          rw [Finset.sum_insert hUG', ih, Finset.set_biUnion_insert]
          have hmeasG' : MeasurableSet (⋃ V ∈ G', MeasureAlg.rep (a V)) :=
            G'.finite_toSet.measurableSet_biUnion fun V _ ↦ MeasureAlg.measurableSet_rep (a V)
          have hnull : μ (MeasureAlg.rep (a U) ∩ ⋃ V ∈ G', MeasureAlg.rep (a V)) = 0 := by
            rw [inter_iUnion₂]
            exact (measure_biUnion_null_iff G'.countable_toSet).2 fun V hVG' ↦
              haDisj fun heq ↦ hUG' (heq ▸ hVG')
          have hadd := measure_union_add_inter (μ := μ) (s := MeasureAlg.rep (a U)) hmeasG'
          rw [hnull, add_zero] at hadd
          exact hadd.symm
      rw [hle_ind F, ← μ_univ]
      exact measure_mono (subset_univ _)
    have hsum_real : ∑ U ∈ F, MeasureAlg.val (a U) ≤ 1 := by
      have h1 : (∑ U ∈ F, μ (MeasureAlg.rep (a U))).toReal ≤ (1 : ℝ≥0∞).toReal :=
        ENNReal.toReal_mono ENNReal.one_ne_top hsum_le
      rw [ENNReal.toReal_sum (fun U _ ↦ measure_ne_top μ _), ENNReal.toReal_one] at h1
      exact h1
    have hsum_ge : (F.card : ℝ) * (1 / ((n : ℝ) + 1)) ≤ ∑ U ∈ F, MeasureAlg.val (a U) := by
      calc
        (F.card : ℝ) * (1 / ((n : ℝ) + 1)) = ∑ _U ∈ F, (1 / ((n : ℝ) + 1)) := by
          rw [Finset.sum_const, nsmul_eq_mul]
        _ ≤ ∑ U ∈ F, MeasureAlg.val (a U) :=
          Finset.sum_le_sum fun U hUF ↦ hFsub hUF
    rw [hFcard] at hsum_ge
    have hpos : (0 : ℝ) < (n : ℝ) + 1 := by positivity
    have h1 : ((n + 2 : ℕ) : ℝ) / ((n : ℝ) + 1) ≤ 1 := by
      have h2 := hsum_ge.trans hsum_real
      rwa [mul_one_div] at h2
    rw [div_le_one hpos] at h1
    push_cast at h1
    linarith
  have huniv : (Set.univ : Set S) = ⋃ n : ℕ, Sn n := by
    ext U
    simp only [mem_univ, mem_iUnion, true_iff]
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt (haPos U)
    exact ⟨n, le_of_lt hn⟩
  have hSc : (Set.univ : Set S).Countable := by
    rw [huniv]
    exact countable_iUnion fun n ↦ (hSn_fin n).countable
  have : Countable S := countable_univ_iff.1 hSc
  exact Set.countable_coe_iff.1 inferInstance

/-- The Stone space of the measure algebra has weight at most `𝔠`. -/
theorem weightAtMostContinuum : WeightAtMostContinuum Space :=
  ⟨⟨range clopen, isTopologicalBasis_clopen,
    Cardinal.mk_range_le.trans MeasureAlg.card_le_continuum⟩⟩

/-- Bisection lemma: for every `φ : Space` and every `k : ℕ`, there is a closed interval
`[c, d] ⊆ [0, 1]` of length `1 / 2 ^ k` with `φ ∈ clopen [Icc c d]`. -/
private theorem exists_dyadic_interval_mem (φ : Space) :
    ∀ k : ℕ, ∃ c d : ℝ, 0 ≤ c ∧ c ≤ d ∧ d ≤ 1 ∧ d - c = (1 / 2 : ℝ) ^ k ∧
      φ ∈ clopen (MeasureAlg.mk (Icc c d) measurableSet_Icc) := by
  intro k
  induction k with
  | zero =>
    refine ⟨0, 1, le_rfl, zero_le_one, le_rfl, by norm_num, ?_⟩
    have htop : MeasureAlg.mk (Icc (0 : ℝ) 1) measurableSet_Icc = MeasureAlg.top := by
      apply Quotient.sound
      change Icc (0 : ℝ) 1 =ᵐ[μ] Set.univ
      rw [ae_eq_set]
      refine ⟨by rw [Set.sdiff_univ, measure_empty], ?_⟩
      change volume.restrict (Icc (0 : ℝ) 1) (Set.univ \ Icc (0 : ℝ) 1) = 0
      rw [Measure.restrict_apply (MeasurableSet.univ.diff measurableSet_Icc)]
      have hemp : (Set.univ \ Icc (0 : ℝ) 1) ∩ Icc (0 : ℝ) 1 = ∅ := by ext x; simp
      rw [hemp, measure_empty]
    rw [htop]
    exact φ.property.2.1
  | succ k ih =>
    obtain ⟨c, d, hc0, hcd, hd1, hlen, hφ⟩ := ih
    let m : ℝ := (c + d) / 2
    have hcm : c ≤ m := by dsimp only [m]; linarith
    have hmd : m ≤ d := by dsimp only [m]; linarith
    have hunion : Icc c d = Icc c m ∪ Icc m d := (Icc_union_Icc_eq_Icc hcm hmd).symm
    have hsup : MeasureAlg.mk (Icc c d) measurableSet_Icc =
        MeasureAlg.sup (MeasureAlg.mk (Icc c m) measurableSet_Icc)
          (MeasureAlg.mk (Icc m d) measurableSet_Icc) := by
      apply Quotient.sound
      change Icc c d =ᵐ[μ] (Icc c m ∪ Icc m d : Set ℝ)
      rw [hunion]
    have hval := φ.property.2.2.1 (MeasureAlg.mk (Icc c m) measurableSet_Icc)
      (MeasureAlg.mk (Icc m d) measurableSet_Icc)
    rw [← hsup] at hval
    have htrue : (φ.val (MeasureAlg.mk (Icc c m) measurableSet_Icc) ||
        φ.val (MeasureAlg.mk (Icc m d) measurableSet_Icc)) = true := hval.symm.trans hφ
    rcases Bool.or_eq_true_iff.1 htrue with hL | hR
    · refine ⟨c, m, hc0, hcm, hmd.trans hd1, ?_, hL⟩
      have : m - c = (d - c) / 2 := by dsimp only [m]; ring
      rw [this, hlen, pow_succ]; ring
    · refine ⟨m, d, hc0.trans hcm, hmd, hd1, ?_, hR⟩
      have : d - m = (d - c) / 2 := by dsimp only [m]; ring
      rw [this, hlen, pow_succ]; ring

/-- The Stone space of the measure algebra is not separable. -/
theorem not_separableSpace : ¬SeparableSpace Space := by
  classical
  rintro ⟨⟨D, hDc, hDd⟩⟩
  have hSpaceNe : Nonempty Space := by
    have htop_ne : MeasureAlg.top ≠ MeasureAlg.bot := fun h ↦ by
      have h0 := (MeasureAlg.val_eq_zero_iff _).2 h
      rw [MeasureAlg.top, MeasureAlg.val_mk, μ_univ, ENNReal.toReal_one] at h0
      exact one_ne_zero h0
    obtain ⟨φ, _⟩ := exists_mem_clopen htop_ne
    exact ⟨φ⟩
  have hDne : D.Nonempty := hDd.nonempty
  have : Countable D := hDc.to_subtype
  have : Nonempty D := hDne.to_subtype
  obtain ⟨e, he⟩ := exists_surjective_nat D
  have hpick : ∀ n : ℕ, ∃ c d : ℝ, 0 ≤ c ∧ c ≤ d ∧ d ≤ 1 ∧ d - c = (1 / 2 : ℝ) ^ (n + 2) ∧
      (e n).val ∈ clopen (MeasureAlg.mk (Icc c d) measurableSet_Icc) := fun n ↦
    exists_dyadic_interval_mem (e n).val (n + 2)
  choose c d hc0 hcd hd1 hlen hmem using hpick
  let E : Set ℝ := ⋃ n : ℕ, Icc (c n) (d n)
  have hEmeas : MeasurableSet E := MeasurableSet.iUnion fun _ ↦ measurableSet_Icc
  have hμE_le : μ E ≤ ENNReal.ofReal (1 / 2) := by
    have h1 : μ E ≤ ∑' n : ℕ, μ (Icc (c n) (d n)) := measure_iUnion_le _
    have h2 : ∀ n : ℕ, μ (Icc (c n) (d n)) ≤ ENNReal.ofReal ((1 / 2 : ℝ) ^ (n + 2)) := by
      intro n
      have hle : μ (Icc (c n) (d n)) ≤ volume (Icc (c n) (d n)) := Measure.restrict_le_self _
      rw [Real.volume_Icc, hlen n] at hle
      exact hle
    refine h1.trans ((tsum_le_tsum h2).trans ?_)
    have hsum : HasSum (fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 2)) (1 / 2) := by
      have hgeo := hasSum_geometric_of_lt_one (by norm_num : (0 : ℝ) ≤ 1 / 2)
        (by norm_num : (1 / 2 : ℝ) < 1)
      have hmul := hgeo.mul_left ((1 / 2 : ℝ) ^ 2)
      have hEq : (fun n : ℕ ↦ (1 / 2 : ℝ) ^ 2 * (1 / 2 : ℝ) ^ n) =
          fun n : ℕ ↦ (1 / 2 : ℝ) ^ (n + 2) := by
        funext n; rw [pow_add]; ring
      rw [hEq] at hmul
      convert hmul using 1
      norm_num
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun n ↦ by positivity) hsum.summable, hsum.tsum_eq]
  have hcompl_ne : MeasureAlg.mk Eᶜ hEmeas.compl ≠ MeasureAlg.bot := by
    intro hbot
    have h0 := (MeasureAlg.val_eq_zero_iff _).2 hbot
    rw [MeasureAlg.val_mk, ENNReal.toReal_eq_zero_iff] at h0
    have hEc0 : μ Eᶜ = 0 := h0.resolve_right (measure_ne_top μ _)
    have h1 : μ Set.univ = μ E + μ Eᶜ := by
      rw [← measure_union disjoint_compl_right hEmeas.compl, union_compl_self]
    rw [μ_univ, hEc0, add_zero] at h1
    have hle1 : (1 : ℝ≥0∞) ≤ ENNReal.ofReal (1 / 2) := h1.le.trans hμE_le
    have hle_real : (1 : ℝ) ≤ 1 / 2 := by
      have := ENNReal.toReal_mono ENNReal.ofReal_ne_top hle1
      simpa using this
    linarith
  obtain ⟨φ, hφ⟩ := exists_mem_clopen hcompl_ne
  obtain ⟨ψ, hψcl, hψD⟩ := hDd.inter_open_nonempty
    (clopen (MeasureAlg.mk Eᶜ hEmeas.compl)) (isClopen_clopen _).isOpen ⟨φ, hφ⟩
  obtain ⟨n, hn⟩ := he ⟨ψ, hψD⟩
  have hψeq : (e n).val = ψ := congrArg Subtype.val hn
  have hleE : MeasureAlg.le (MeasureAlg.mk (Icc (c n) (d n)) measurableSet_Icc)
      (MeasureAlg.mk E hEmeas) := by
    rw [MeasureAlg.le_iff_measure_diff_eq_zero]
    rw [Set.sdiff_eq_empty.2 (subset_iUnion (fun k ↦ Icc (c k) (d k)) n), measure_empty]
  have hψE : ψ ∈ clopen (MeasureAlg.mk E hEmeas) :=
    clopen_mono hleE (hψeq ▸ hmem n)
  have hcompl_eq : MeasureAlg.mk Eᶜ hEmeas.compl = MeasureAlg.compl (MeasureAlg.mk E hEmeas) := rfl
  rw [hcompl_eq, clopen_compl] at hψcl
  exact hψcl hψE

/-- The Stone space of the measure algebra is infinite. -/
theorem infinite : Infinite Space := by
  have hI : ∀ n : ℕ, MeasureAlg.mk (Icc (1 / ((n : ℝ) + 2)) (1 / ((n : ℝ) + 1)))
      measurableSet_Icc ≠ MeasureAlg.bot := by
    intro n hbot
    have h0 := (MeasureAlg.val_eq_zero_iff _).2 hbot
    rw [MeasureAlg.val_mk, ENNReal.toReal_eq_zero_iff] at h0
    have hμ0 : μ (Icc (1 / ((n : ℝ) + 2)) (1 / ((n : ℝ) + 1))) = 0 :=
      h0.resolve_right (measure_ne_top μ _)
    have hsub : Icc (1 / ((n : ℝ) + 2)) (1 / ((n : ℝ) + 1)) ⊆ Icc (0 : ℝ) 1 := by
      intro x ⟨h1, h2⟩
      refine ⟨le_trans (by positivity) h1, h2.trans ?_⟩
      rw [div_le_one (by positivity)]; linarith
    change volume.restrict (Icc (0 : ℝ) 1) _ = 0 at hμ0
    rw [Measure.restrict_apply measurableSet_Icc, inter_eq_left.2 hsub, Real.volume_Icc,
      ENNReal.ofReal_eq_zero] at hμ0
    have hlt : (1 : ℝ) / ((n : ℝ) + 2) < 1 / ((n : ℝ) + 1) :=
      one_div_lt_one_div_of_lt (by positivity) (by linarith)
    linarith
  choose φ hφ using fun n ↦ exists_mem_clopen (hI n)
  refine Infinite.of_injective φ fun m n hmn ↦ ?_
  by_contra hne
  have hdisj : μ (Icc (1 / ((m : ℝ) + 2)) (1 / ((m : ℝ) + 1)) ∩
      Icc (1 / ((n : ℝ) + 2)) (1 / ((n : ℝ) + 1))) = 0 := by
    have hsubsing : (Icc (1 / ((m : ℝ) + 2)) (1 / ((m : ℝ) + 1)) ∩
        Icc (1 / ((n : ℝ) + 2)) (1 / ((n : ℝ) + 1))).Subsingleton := by
      intro x hx y hy
      rcases lt_or_gt_of_ne hne with hlt | hgt
      · have hle1 : (1 : ℝ) / ((n : ℝ) + 1) ≤ 1 / ((m : ℝ) + 2) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast show m + 2 ≤ n + 1 by omega)
        linarith [hx.1.1, hx.2.2, hy.1.1, hy.2.2]
      · have hle1 : (1 : ℝ) / ((m : ℝ) + 1) ≤ 1 / ((n : ℝ) + 2) :=
          one_div_le_one_div_of_le (by positivity) (by exact_mod_cast show n + 2 ≤ m + 1 by omega)
        linarith [hx.1.2, hx.2.1, hy.1.2, hy.2.1]
    exact measure_mono_null (Subset.rfl)
      (le_antisymm ((Measure.restrict_le_self _).trans_eq
        (hsubsing.countable.measure_zero volume)) zero_le)
  have hbot : MeasureAlg.inf
      (MeasureAlg.mk (Icc (1 / ((m : ℝ) + 2)) (1 / ((m : ℝ) + 1))) measurableSet_Icc)
      (MeasureAlg.mk (Icc (1 / ((n : ℝ) + 2)) (1 / ((n : ℝ) + 1))) measurableSet_Icc) =
      MeasureAlg.bot := by
    apply Quotient.sound
    exact ae_eq_empty.2 hdisj
  have hmem : φ m ∈ clopen MeasureAlg.bot := by
    rw [← hbot, clopen_inf]
    exact ⟨hφ m, hmn ▸ hφ n⟩
  rw [clopen_bot] at hmem
  exact hmem

/-- The Stone space of the measure algebra is nonempty. -/
theorem nonempty : Nonempty Space :=
  have : Infinite Space := infinite
  inferInstance

/-- The Stone space of the measure algebra is nontrivial. -/
theorem nontrivial : Nontrivial Space :=
  have : Infinite Space := infinite
  inferInstance

/-- The Stone space of the measure algebra is not finite. -/
theorem not_finite : ¬Finite Space :=
  not_finite_iff_infinite.2 infinite

/-- The Stone space of the measure algebra is an F-space. -/
theorem fSpace : FSpace Space :=
  have : ExtremallyDisconnected Space := extremallyDisconnected
  CompactHausdorff.extremallyDisconnected_fSpace

/-- The Stone space of the measure algebra contains a copy of `βℕ`. -/
theorem containsBetaNat : ContainsBetaNat Space :=
  have : CompactSpace Space := compactSpace
  have : FSpace Space := fSpace
  CompactHausdorff.fSpace_compact_t2_infinite_containsBetaNat not_finite

/-- The Stone space of the measure algebra has no nontrivial convergent sequence. -/
theorem not_hasNontrivialConvergentSequence : ¬HasNontrivialConvergentSequence Space :=
  have : CompactSpace Space := compactSpace
  have : FSpace Space := fSpace
  CompactHausdorff.fSpace_completelyRegular_t2_not_hasNontrivialConvergentSequence

/-- The Stone space of the measure algebra is not scattered (a scattered ccc space is
separable). -/
theorem not_scatteredSpace : ¬ScatteredSpace Space := fun _ ↦
  not_separableSpace (CompactHausdorff.scattered_ccc_separable countableChainCondition)

/-- The Stone space of the measure algebra is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace Space := by
  have : Nontrivial Space := nontrivial
  exact not_preconnectedSpace_of_nontrivial

end MeasureAlgebraStoneSpace

end TopologyByExample
