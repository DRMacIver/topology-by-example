/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import Mathlib.MeasureTheory.Measure.Content
import TopologyByExample.Spaces.CompactHausdorffBatch4ZfcSpaces
import TopologyByExample.OpenProblems.Resolved.MeasureMetric

/-!
# A compact space without caliber `ω₁` whose function space is jointly metrizable on compacta

Let `X` be the Stone space of the measure algebra of the unit interval. The Lebesgue measure gives a
finitely additive function on the clopen subsets of `X`, and this extends to a finite Borel measure
which is positive on all nonempty open sets. Therefore `C_p(X)` is jointly metrizable on compacta.

Assume the continuum hypothesis and write the real line as an increasing union of `ω₁` countable
sets `N ξ`. For each `ξ` choose a compact set `L ξ` of positive measure in the unit interval which
is disjoint from `N ξ`. If uncountably many of the corresponding clopen subsets of `X` had a common
point, then each finite subfamily of the corresponding sets `L ξ` would have a nonempty
intersection, and by compactness all of them would have a common point, which belongs to some
`N ξ`. So `ω₁` is not a caliber of `X`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology Filter MeasureTheory TopologicalSpace
open scoped ENNReal NNReal

public section

namespace TopologyByExample.OpenProblems.Resolved.MeasureCaliber

open MeasureAlgebraStoneSpace OrdinalCombinatorics

/-! ### The measure on the Stone space -/

private theorem clopen_top : clopen MeasureAlg.top = univ :=
  eq_univ_of_forall fun φ ↦ φ.property.2.1

private theorem clopen_sup (a b : MeasureAlg) :
    clopen (MeasureAlg.sup a b) = clopen a ∪ clopen b := by
  ext φ
  change φ.val _ = true ↔ φ.val a = true ∨ φ.val b = true
  rw [φ.property.2.2.1, Bool.or_eq_true]

private theorem exists_clopen_eq {C : Set Space} (hC : IsClopen C) : ∃ a, clopen a = C := by
  have := compactSpace
  obtain ⟨s, hs, rfl⟩ := eq_finite_iUnion_of_isTopologicalBasis_of_isCompact_open _
    isTopologicalBasis_clopen C hC.1.isCompact hC.2
  clear hC
  induction s, hs using Set.Finite.induction_on with
  | empty => exact ⟨MeasureAlg.bot, by simp [clopen_bot]⟩
  | @insert a s _ _ ih =>
    obtain ⟨b, hb⟩ := ih
    exact ⟨MeasureAlg.sup a b, by rw [clopen_sup, hb, biUnion_insert]⟩

/-- The measure of an element of the measure algebra. -/
private noncomputable def v (a : MeasureAlg) : ℝ≥0 := (μ (MeasureAlg.rep a)).toNNReal

private theorem v_mk {s : Set ℝ} (hs : MeasurableSet s) :
    (v (MeasureAlg.mk s hs) : ℝ≥0∞) = μ s := by
  rw [v, ENNReal.coe_toNNReal (measure_ne_top _ _), measure_congr (MeasureAlg.rep_mk_ae s hs)]

private theorem v_mono {a b : MeasureAlg} (h : clopen a ⊆ clopen b) : v a ≤ v b := by
  have hle : MeasureAlg.le a b := by
    rw [MeasureAlg.le_iff_inf_compl_eq_bot]
    by_contra hne
    obtain ⟨φ, hφ⟩ := exists_mem_clopen hne
    rw [clopen_inf, clopen_compl] at hφ
    exact hφ.2 (h hφ.1)
  exact ENNReal.toNNReal_mono (measure_ne_top _ _)
    (measure_mono_ae (ae_subset.mpr hle))

private theorem v_sup_le (a b : MeasureAlg) : v (MeasureAlg.sup a b) ≤ v a + v b := by
  rw [← MeasureAlg.mk_rep a, ← MeasureAlg.mk_rep b, ← ENNReal.coe_le_coe, ENNReal.coe_add]
  change (v (MeasureAlg.mk (MeasureAlg.rep a ∪ MeasureAlg.rep b)
    ((MeasureAlg.measurableSet_rep a).union (MeasureAlg.measurableSet_rep b))) : ℝ≥0∞) ≤ _
  rw [v_mk, v_mk, v_mk]
  exact measure_union_le _ _

private theorem v_inf_add (a b : MeasureAlg) :
    v (MeasureAlg.inf a b) + v (MeasureAlg.inf a (MeasureAlg.compl b)) = v a := by
  rw [← MeasureAlg.mk_rep a, ← MeasureAlg.mk_rep b, ← ENNReal.coe_inj, ENNReal.coe_add]
  change (v (MeasureAlg.mk (MeasureAlg.rep a ∩ MeasureAlg.rep b)
    ((MeasureAlg.measurableSet_rep a).inter (MeasureAlg.measurableSet_rep b))) : ℝ≥0∞) +
    (v (MeasureAlg.mk (MeasureAlg.rep a ∩ (MeasureAlg.rep b)ᶜ)
    ((MeasureAlg.measurableSet_rep a).inter (MeasureAlg.measurableSet_rep b).compl)) : ℝ≥0∞) = _
  rw [v_mk, v_mk, v_mk, ← sdiff_eq]
  exact measure_inter_add_sdiff _ (MeasureAlg.measurableSet_rep b)

private theorem v_pos {a : MeasureAlg} (h : (clopen a).Nonempty) : 0 < v a := by
  refine ENNReal.toNNReal_pos (fun h0 ↦ ?_) (measure_ne_top _ _)
  have ha : a = MeasureAlg.bot := (MeasureAlg.val_eq_zero_iff a).mp (by
    rw [MeasureAlg.val, h0, ENNReal.toReal_zero])
  rw [ha, clopen_bot] at h
  exact not_nonempty_empty h

/-- The outer value of a compact set. -/
private noncomputable def outer (K : Set Space) : ℝ≥0 := ⨅ a : {a // K ⊆ clopen a}, v a.val

private theorem outer_le {K : Set Space} {a : MeasureAlg} (h : K ⊆ clopen a) : outer K ≤ v a :=
  ciInf_le' (fun a : {a // K ⊆ clopen a} ↦ v a.val) ⟨a, h⟩

private theorem le_outer {K : Set Space} {r : ℝ≥0} (h : ∀ a, K ⊆ clopen a → r ≤ v a) :
    r ≤ outer K := by
  have : Nonempty {a // K ⊆ clopen a} := ⟨⟨MeasureAlg.top, by rw [clopen_top]; exact subset_univ _⟩⟩
  exact le_ciInf fun a ↦ h a.val a.property

private theorem outer_clopen (a : MeasureAlg) : outer (clopen a) = v a :=
  le_antisymm (outer_le Subset.rfl) (le_outer fun _ ↦ v_mono)

private theorem exists_outer_lt {K : Set Space} {ε : ℝ≥0} (hε : 0 < ε) :
    ∃ a, K ⊆ clopen a ∧ v a < outer K + ε := by
  by_contra! h
  exact (lt_add_of_pos_right (outer K) hε).not_ge (le_outer h)

private theorem outer_union_le (K L : Set Space) : outer (K ∪ L) ≤ outer K + outer L := by
  refine le_of_forall_pos_le_add fun ε hε ↦ ?_
  obtain ⟨a, ha, ha'⟩ := exists_outer_lt (K := K) (half_pos hε)
  obtain ⟨b, hb, hb'⟩ := exists_outer_lt (K := L) (half_pos hε)
  calc outer (K ∪ L) ≤ v (MeasureAlg.sup a b) :=
        outer_le (by rw [clopen_sup]; exact union_subset_union ha hb)
    _ ≤ v a + v b := v_sup_le a b
    _ ≤ (outer K + ε / 2) + (outer L + ε / 2) := add_le_add ha'.le hb'.le
    _ = outer K + outer L + ε := by rw [add_add_add_comm, add_halves]

private theorem outer_union_eq {K L : Set Space} (hd : Disjoint K L) (hK : IsClosed K)
    (hL : IsClosed L) : outer (K ∪ L) = outer K + outer L := by
  have := compactSpace
  refine le_antisymm (outer_union_le K L) (le_outer fun a ha ↦ ?_)
  obtain ⟨C, hC, hKC, hCL⟩ := exists_clopen_of_closed_subset_open hK hL.isOpen_compl
    (subset_compl_iff_disjoint_right.mpr hd)
  obtain ⟨b, rfl⟩ := exists_clopen_eq hC
  rw [← v_inf_add a b]
  refine add_le_add (outer_le ?_) (outer_le ?_)
  · rw [clopen_inf]
    exact subset_inter (subset_union_left.trans ha) hKC
  · rw [clopen_inf, clopen_compl]
    exact subset_inter (subset_union_right.trans ha) (subset_compl_comm.mp hCL)

/-- The content on the Stone space given by the Lebesgue measure. -/
private noncomputable def content : Content Space where
  toFun K := outer K
  mono' _ _ h := le_outer fun _ ha ↦ outer_le (h.trans ha)
  sup_le' K L := outer_union_le K L
  sup_disjoint' _ _ := outer_union_eq

/-- The space `C_p(X)` is jointly metrizable on compacta if `X` is the Stone space of the measure
algebra. -/
private theorem isJCMSpace : QagtPartQ3.IsJCMSpace (CpSpace Space) := by
  have := compactSpace
  let _ : MeasurableSpace Space := borel Space
  have : BorelSpace Space := ⟨rfl⟩
  have hcl (a : MeasureAlg) : content.measure (clopen a) = v a := by
    have ha := isClopen_clopen a
    rw [content.measure_apply ha.isOpen.measurableSet, content.outerMeasure_of_isOpen _ ha.isOpen,
      content.innerContent_of_isCompact ha.isClosed.isCompact ha.isOpen]
    exact congrArg _ (outer_clopen a)
  have : IsFiniteMeasure content.measure := ⟨by
    rw [← clopen_top, hcl]
    exact ENNReal.coe_lt_top⟩
  have : content.measure.IsOpenPosMeasure := ⟨fun U hU ⟨x, hx⟩ h0 ↦ by
    obtain ⟨_, ⟨a, rfl⟩, ha, haU⟩ := isTopologicalBasis_clopen.isOpen_iff.mp hU x hx
    have h1 := measure_mono_null haU h0
    rw [hcl, ENNReal.coe_eq_zero] at h1
    exact (v_pos ⟨x, ha⟩).ne' h1⟩
  exact MeasureMetric.isJCMSpace_of_measure content.measure

/-! ### The caliber -/

private theorem exists_compact {N : Set ℝ} (hN : N.Countable) :
    ∃ L : Set ℝ, IsCompact L ∧ Disjoint L N ∧ 0 < μ L := by
  have hpos : 0 < volume (Icc (0 : ℝ) 1 \ N) := by
    rw [measure_sdiff_null (hN.measure_zero volume), Real.volume_Icc]
    simp
  obtain ⟨L, hL, hLc, h⟩ :=
    (measurableSet_Icc.diff hN.measurableSet).exists_lt_isCompact hpos
  refine ⟨L, hLc, (disjoint_sdiff_left).mono_left hL, ?_⟩
  rwa [μ, Measure.restrict_eq_self _ (hL.trans sdiff_subset)]

private theorem HasCaliber.of_equiv {X κ κ' : Type} [TopologicalSpace X] (h : HasCaliber X κ)
    (j : κ ≃ κ') : HasCaliber X κ' := by
  intro U hU
  obtain ⟨S, hS, x, hx⟩ := h (fun i ↦ U (j i)) fun i ↦ hU (j i)
  refine ⟨j '' S, ?_, x, ?_⟩
  · rw [Cardinal.mk_image_eq j.injective, hS, Cardinal.mk_congr j]
  · exact mem_iInter₂.mpr (forall_mem_image.mpr fun i hi ↦ mem_iInter₂.mp hx i hi)

/-- Under the continuum hypothesis `ω₁` is not a caliber of the Stone space. -/
private theorem not_hasCaliber (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    ¬ HasCaliber Space OrdinalCombinatorics.OmegaOne := by
  classical
  have hmk : Cardinal.mk OmegaOne = Cardinal.aleph 1 :=
    (Cardinal.mk_toType _).trans (Ordinal.card_omega 1)
  obtain ⟨e⟩ : Nonempty (OmegaOne ≃ ℝ) := Cardinal.eq.mp (by rw [hmk, Cardinal.mk_real, hCH])
  choose L hLc hLN hLpos using fun ξ : OmegaOne ↦
    exists_compact ((OmegaOne.countable_Iio ξ).image e)
  let a (ξ : OmegaOne) : MeasureAlg := MeasureAlg.mk (L ξ) (hLc ξ).measurableSet
  have ha (ξ : OmegaOne) : a ξ ≠ MeasureAlg.bot := fun h ↦ by
    have h1 := (MeasureAlg.val_eq_zero_iff _).mpr h
    rw [MeasureAlg.val_mk, ENNReal.toReal_eq_zero_iff] at h1
    exact h1.elim (hLpos ξ).ne' (measure_ne_top _ _)
  obtain ⟨j⟩ : Nonempty (OrdinalCombinatorics.OmegaOne ≃ OmegaOne) := Cardinal.eq.mp (by
    rw [hmk]
    change Cardinal.mk (RudinDowker.Index 0) = _
    simp [RudinDowker.Index])
  intro hcal
  obtain ⟨S, hS, φ, hφ⟩ := HasCaliber.of_equiv hcal j (fun ξ ↦ clopen (a ξ)) fun ξ ↦
    ⟨(isClopen_clopen _).isOpen, exists_mem_clopen (ha ξ)⟩
  have hfin (F : Finset OmegaOne) (hF : ∀ ξ ∈ F, ξ ∈ S) :
      ∃ h : MeasurableSet (⋂ ξ ∈ F, L ξ), φ ∈ clopen (MeasureAlg.mk _ h) := by
    induction F using Finset.induction_on with
    | empty =>
      have h : (⋂ ξ ∈ (∅ : Finset OmegaOne), L ξ) = univ := by simp
      rw [h]
      exact ⟨.univ, clopen_top.symm ▸ mem_univ φ⟩
    | insert ξ F _ ih =>
      obtain ⟨h, hφF⟩ := ih fun η hη ↦ hF η (Finset.mem_insert_of_mem hη)
      rw [Finset.set_biInter_insert]
      refine ⟨(hLc ξ).measurableSet.inter h, ?_⟩
      change φ ∈ clopen (MeasureAlg.inf (a ξ) (MeasureAlg.mk _ h))
      rw [clopen_inf]
      exact ⟨mem_iInter₂.mp hφ ξ (hF ξ (Finset.mem_insert_self ξ F)), hφF⟩
  have hunb (η : OmegaOne) : ∃ ξ ∈ S, η < ξ := by
    by_contra! h
    have h1 : S.Countable := (OmegaOne.countable_Iio (Order.succ η)).mono fun ξ hξ ↦
      Order.lt_succ_of_le (h ξ hξ)
    have h2 := h1.le_aleph0
    rw [hS, hmk] at h2
    exact Cardinal.aleph0_lt_aleph_one.not_ge h2
  obtain ⟨ξ₀, hξ₀, -⟩ := hunb (e.symm 0)
  obtain ⟨t, -, ht⟩ := (hLc ξ₀).inter_iInter_nonempty (fun ξ : S ↦ L ξ)
    (fun ξ ↦ (hLc ξ).isClosed) fun u ↦ by
      obtain ⟨h, hφu⟩ := hfin (insert ξ₀ (u.image Subtype.val)) (by
        intro ξ hξ
        obtain rfl | hξ := Finset.mem_insert.mp hξ
        · exact hξ₀
        · obtain ⟨ζ, -, rfl⟩ := Finset.mem_image.mp hξ
          exact ζ.property)
      obtain h0 | ⟨t, ht⟩ := (⋂ ξ ∈ insert ξ₀ (u.image Subtype.val), L ξ).eq_empty_or_nonempty
      · simp only [h0] at hφu
        exact (clopen_bot.subset hφu).elim
      · refine ⟨t, mem_iInter₂.mp ht ξ₀ (Finset.mem_insert_self _ _), mem_iInter₂.mpr fun ξ hξ ↦ ?_⟩
        exact mem_iInter₂.mp ht ξ (Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ hξ))
  obtain ⟨ξ, hξ, hlt⟩ := hunb (e.symm t)
  exact disjoint_left.mp (hLN ξ) (mem_iInter.mp ht ⟨ξ, hξ⟩) ⟨e.symm t, hlt, e.apply_symm_apply t⟩

/-- Under the continuum hypothesis there is a compact Hausdorff space without caliber `ω₁` such
that `C_p(X)` is jointly metrizable on compacta. -/
theorem op3189 (hCH : Cardinal.continuum.{0} = Cardinal.aleph 1) :
    QagtPartQ3.TkachukZfcSigmaCompactCpJcmNotCaliberAlephOne := by
  have := compactSpace
  exact ⟨Space, inferInstance, inferInstance, inferInstance, isJCMSpace, not_hasCaliber hCH⟩

end TopologyByExample.OpenProblems.Resolved.MeasureCaliber
