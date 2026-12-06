/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
import Engelking.Glossary.Ch1

/-!
# `Engelking.Ch1.Part1` (part 1 of 3)

This module consolidates 78 items of the library, each in its own section, in dependency order:

* `Engelking.Ch1.S1_1.I1_1_1`
* `Engelking.Ch1.S1_1.I1_1_10`
* `Engelking.Ch1.S1_1.I1_1_11`
* `Engelking.Ch1.S1_1.I1_1_12`
* `Engelking.Ch1.S1_1.I1_1_13`
* `Engelking.Ch1.S1_1.I1_1_14`
* `Engelking.Ch1.S1_1.I1_1_15`
* `Engelking.Ch1.S1_1.I1_1_16`
* `Engelking.Ch1.S1_1.I1_1_2`
* `Engelking.Ch1.S1_1.I1_1_3`
* `Engelking.Ch1.S1_1.I1_1_4`
* `Engelking.Ch1.S1_1.I1_1_5`
* `Engelking.Ch1.S1_1.I1_1_6`
* `Engelking.Ch1.S1_1.I1_1_7`
* `Engelking.Ch1.S1_1.I1_1_8`
* `Engelking.Ch1.S1_1.I1_1_D_O1_O3_`
* `Engelking.Ch1.S1_1.I1_1_9`
* `Engelking.Ch1.S1_1.I1_1_D_B1_B2`
* `Engelking.Ch1.S1_1.I1_1_D_BP1_BP3`
* `Engelking.Ch1.S1_1.I1_1_D_C1_C3`
* `Engelking.Ch1.S1_1.I1_1_D_C1_C3_`
* `Engelking.Ch1.S1_1.I1_1_D_base_at_point_facts`
* `Engelking.Ch1.S1_1.I1_1_D_base_characterization`
* `Engelking.Ch1.S1_1.I1_1_D_closed_iff_closure`
* `Engelking.Ch1.S1_1.I1_1_D_closed_in_I`
* `Engelking.Ch1.S1_1.I1_1_D_closed_in_R_sequences`
* `Engelking.Ch1.S1_1.I1_1_D_closure`
* `Engelking.Ch1.S1_1.I1_1_D_closure_monotone`
* `Engelking.Ch1.S1_1.I1_1_D_discrete_finest`
* `Engelking.Ch1.S1_1.I1_1_D_discrete_finite_locally_finite`
* `Engelking.Ch1.S1_1.I1_1_D_finite_additivity`
* `Engelking.Ch1.S1_1.I1_1_D_finite_intersections`
* `Engelking.Ch1.S1_1.I1_1_D_finite_m_base_subset`
* `Engelking.Ch1.S1_1.I1_1_D_incomparable_topologies`
* `Engelking.Ch1.S1_1.I1_1_D_infinite_closed_intersect`
* `Engelking.Ch1.S1_1.I1_1_D_open_iff_neighbourhoods`
* `Engelking.Ch1.S1_1.I1_1_D_open_iff_own_interior`
* `Engelking.Ch1.S1_1.I1_1_D_topologies_ordered`
* `Engelking.Ch1.S1_1.I1_1_Ex_B`
* `Engelking.Ch1.S1_2.I1_2_1`
* `Engelking.Ch1.S1_2.I1_2_10`
* `Engelking.Ch1.S1_2.I1_2_2`
* `Engelking.Ch1.S1_2.I1_2_3`
* `Engelking.Ch1.S1_2.I1_2_4`
* `Engelking.Ch1.S1_2.I1_2_5`
* `Engelking.Ch1.S1_2.I1_2_6`
* `Engelking.Ch1.S1_2.I1_2_7`
* `Engelking.Ch1.S1_2.I1_2_8`
* `Engelking.Ch1.S1_2.I1_2_9`
* `Engelking.Ch1.S1_2.I1_2_D_closure_monotone`
* `Engelking.Ch1.S1_3.I1_3_1`
* `Engelking.Ch1.S1_3.I1_3_2`
* `Engelking.Ch1.S1_3.I1_3_3`
* `Engelking.Ch1.S1_3.I1_3_4`
* `Engelking.Ch1.S1_3.I1_3_5`
* `Engelking.Ch1.S1_3.I1_3_6`
* `Engelking.Ch1.S1_3.I1_3_7`
* `Engelking.Ch1.S1_3.I1_3_8`
* `Engelking.Ch1.S1_3.I1_3_9`
* `Engelking.Ch1.S1_3.I1_3_D_BS_replacements`
* `Engelking.Ch1.S1_3.I1_3_D_F_sigma_intersection`
* `Engelking.Ch1.S1_3.I1_3_D_G_delta_union`
* `Engelking.Ch1.S1_3.I1_3_D_borel_well_defined`
* `Engelking.Ch1.S1_3.I1_3_D_complement_F_G`
* `Engelking.Ch1.S1_3.I1_3_D_countable_intersection_union_remark`
* `Engelking.Ch1.S1_3.I1_3_D_countable_unions`
* `Engelking.Ch1.S1_3.I1_3_D_discrete_borel_remark`
* `Engelking.Ch1.S1_3.I1_3_D_isolated_point_space`
* `Engelking.Ch1.S1_3.I1_3_D_rationals_F_sigma`
* `Engelking.Ch1.S1_3.I1_3_ex_G`
* `Engelking.Ch1.S1_4.I1_4_1`
* `Engelking.Ch1.S1_4.I1_4_10`
* `Engelking.Ch1.S1_4.I1_4_11`
* `Engelking.Ch1.S1_4.I1_4_12`
* `Engelking.Ch1.S1_4.I1_4_13`
* `Engelking.Ch1.S1_4.I1_4_14`
* `Engelking.Ch1.S1_4.I1_4_15`
* `Engelking.Ch1.S1_4.I1_4_16`

The items collected here come from the raw import described in `lean/Textbooks/Engelking/manifest.yaml`. This
file was assembled by `tools/consolidate_textbook.py`, a generator written by Claude (Anthropic's AI model)
working under the direction of David R. MacIver, who reviews it and is responsible for it.
-/

section I1_1_1

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.1. A point in the closure of a set meets every neighbourhood of the point
in that set. -/
theorem forall_isNbhd_inter_ne_empty_of_mem_closure {x : X} {A : Set X} (hx : x ∈ closure A) :
    ∀ U, IsNbhd x U → U ∩ A ≠ ∅ := by
  -- Unfold closure membership into the neighbourhood language, then take non-emptiness.
  intro U hU
  exact Set.ne_empty_iff_nonempty.2 (mem_closure_iff_forall_isNbhd.1 hx U hU)

/-- Engelking 1.1.1. If a point has the property that each of its neighbourhoods meets the set,
then some base at the point consists of sets that each meet the set. -/
theorem exists_isBaseAt_inter_ne_empty_of_forall_isNbhd {x : X} {A : Set X}
    (h : ∀ U, IsNbhd x U → U ∩ A ≠ ∅) :
    ∃ B : Set (Set X), IsBaseAt x B ∧ ∀ U ∈ B, U ∩ A ≠ ∅ :=
  -- The family of all neighbourhoods of `x` is a base at `x`, and by (h) each of them meets `A`.
  ⟨{U | IsNbhd x U}, isBaseAt_isNbhd x, fun U hU => h U hU⟩

/-- Engelking 1.1.1. If some base at a point consists of sets that each meet the set, then the
point lies in the closure of the set. -/
theorem mem_closure_of_exists_isBaseAt_inter_ne_empty {x : X} {A : Set X}
    (h : ∃ B : Set (Set X), IsBaseAt x B ∧ ∀ U ∈ B, U ∩ A ≠ ∅) :
    x ∈ closure A := by
  -- Given a neighbourhood `U` of `x`, the base element inside `U` meets `A`, so `U` meets `A`.
  obtain ⟨B, hB, hmeet⟩ := h
  refine mem_closure_iff_forall_isNbhd.2 fun U hU => ?_
  obtain ⟨V, hVB, -, hVU⟩ := hB.2 U hU
  obtain ⟨y, hy⟩ := Set.ne_empty_iff_nonempty.1 (hmeet V hVB)
  exact ⟨y, hVU hy.1, hy.2⟩

end Engelking

end I1_1_1

section I1_1_10

open Set Topology
namespace Engelking

/-! Engelking 1.1.10. The unit interval `I = [0,1]` with the topology induced from `ℝ`.
The local families below are the sets of intervals used in the example. -/

-- LOCAL DEF: the intervals `(q, r)` with rationals `0 < q < r < 1`, as subsets of `I`.
/-- Engelking 1.1.10 (local): the traces on `I` of the open intervals `(q, r)`, `0 < q < r < 1`. -/
def unitIntervalOpenBasic : Set (Set unitInterval) :=
  {W | ∃ q r : ℚ, 0 < q ∧ q < r ∧ r < 1 ∧ W = Subtype.val ⁻¹' Ioo (q : ℝ) (r : ℝ)}

-- LOCAL DEF: the intervals `[0, r)`, with rational `0 < r < 1`, as subsets of `I`.
/-- Engelking 1.1.10 (local): the traces on `I` of the intervals `[0, r)`, `r` rational in `(0, 1)`. -/
def unitIntervalLeftBasic : Set (Set unitInterval) :=
  {W | ∃ r : ℚ, 0 < r ∧ r < 1 ∧ W = Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ)}

-- LOCAL DEF: the intervals `(q, 1]`, with rational `0 < q < 1`, as subsets of `I`.
/-- Engelking 1.1.10 (local): the traces on `I` of the intervals `(q, 1]`, `q` rational in `(0, 1)`. -/
def unitIntervalRightBasic : Set (Set unitInterval) :=
  {W | ∃ q : ℚ, 0 < q ∧ q < 1 ∧ W = Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ)}

-- LOCAL DEF: the candidate base of the example, the union of the three families of intervals.
/-- Engelking 1.1.10 (local): all intervals of the three forms listed in the example. -/
def unitIntervalBase : Set (Set unitInterval) :=
  unitIntervalOpenBasic ∪ unitIntervalLeftBasic ∪ unitIntervalRightBasic

-- LOCAL DEF: the candidate subbase of the example, the intervals of the last two forms.
/-- Engelking 1.1.10 (local): the intervals of the forms `[0, r)` and `(q, 1]`. -/
def unitIntervalSubbase : Set (Set unitInterval) :=
  unitIntervalLeftBasic ∪ unitIntervalRightBasic

/-! Auxiliary facts. The traces of `ℝ`-open sets are open; the sets `[0, r)` and `(q, 1]` are
open because on `I` they coincide with the traces of the open rays `(-∞, r)` and `(q, ∞)`. -/

private theorem trace_isOpen {U : Set ℝ} (hU : IsOpen U) :
    IsOpen (Subtype.val ⁻¹' U : Set unitInterval) :=
  (isOpen_unitInterval_iff _).2 ⟨U, hU, rfl⟩

private theorem left_isOpen (r : ℝ) :
    IsOpen (Subtype.val ⁻¹' Ico (0 : ℝ) r : Set unitInterval) := by
  have h : (Subtype.val ⁻¹' Ico (0 : ℝ) r : Set unitInterval) = Subtype.val ⁻¹' Iio r := by
    ext y
    simp only [Set.mem_preimage, Set.mem_Ico, Set.mem_Iio]
    exact ⟨fun h => h.2, fun h => ⟨unitInterval.nonneg y, h⟩⟩
  rw [h]
  exact trace_isOpen isOpen_Iio

private theorem right_isOpen (q : ℝ) :
    IsOpen (Subtype.val ⁻¹' Ioc q (1 : ℝ) : Set unitInterval) := by
  have h : (Subtype.val ⁻¹' Ioc q (1 : ℝ) : Set unitInterval) = Subtype.val ⁻¹' Ioi q := by
    ext y
    simp only [Set.mem_preimage, Set.mem_Ioc, Set.mem_Ioi]
    exact ⟨fun h => h.1, fun h => ⟨h, unitInterval.le_one y⟩⟩
  rw [h]
  exact trace_isOpen isOpen_Ioi

-- Membership of the three forms of intervals in each family.
private theorem memO {q r : ℚ} (h0 : 0 < q) (hqr : q < r) (hr : r < 1) :
    (Subtype.val ⁻¹' Ioo (q : ℝ) (r : ℝ) : Set unitInterval) ∈ unitIntervalOpenBasic := by
  simp only [unitIntervalOpenBasic, Set.mem_ofPred_eq]
  exact ⟨q, r, h0, hqr, hr, rfl⟩

private theorem memL {r : ℚ} (h0 : 0 < r) (hr : r < 1) :
    (Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ) : Set unitInterval) ∈ unitIntervalLeftBasic := by
  simp only [unitIntervalLeftBasic, Set.mem_ofPred_eq]
  exact ⟨r, h0, hr, rfl⟩

private theorem memR {q : ℚ} (h0 : 0 < q) (hq : q < 1) :
    (Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ) : Set unitInterval) ∈ unitIntervalRightBasic := by
  simp only [unitIntervalRightBasic, Set.mem_ofPred_eq]
  exact ⟨q, h0, hq, rfl⟩

/-- Engelking 1.1.10. The topology of the unit interval `I` is the family of traces `I ∩ U` of
open sets `U ⊆ ℝ`: a subset of `I` is open exactly when it is such a trace. -/
theorem isOpen_unitInterval_iff_trace (W : Set unitInterval) :
    IsOpen W ↔ ∃ U : Set ℝ, IsOpen U ∧ Subtype.val ⁻¹' U = W :=
  isOpen_unitInterval_iff W

/-- Engelking 1.1.10. The intervals `(q, r)`, `[0, r)` and `(q, 1]` with rational endpoints as
specified form a base of the unit interval. -/
theorem isBase_unitIntervalBase : Engelking.IsBase unitIntervalBase := by
  rw [Engelking.isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · intro W hW
    simp only [unitIntervalBase, Set.mem_union] at hW
    rcases hW with (hW | hW) | hW
    · simp only [unitIntervalOpenBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨q, r, -, -, -, rfl⟩ := hW
      exact trace_isOpen isOpen_Ioo
    · simp only [unitIntervalLeftBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨r, -, -, rfl⟩ := hW
      exact left_isOpen _
    · simp only [unitIntervalRightBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨q, -, -, rfl⟩ := hW
      exact right_isOpen _
  · intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨U, hUo, rfl⟩ := (isOpen_unitInterval_iff V).1 hVo
    obtain ⟨ε, hε, hεU⟩ := (isOpen_real_iff U).1 hUo x.1 hxV
    rcases (unitInterval.nonneg x).eq_or_lt with h0 | h0
    · -- the point `0`: use `[0, r)` with `0 < r < min ε 1`
      obtain ⟨r, hr0, hr⟩ := exists_rat_btwn (lt_min hε one_pos : (0 : ℝ) < min ε 1)
      have hrε : (r : ℝ) < ε := lt_of_lt_of_le hr (min_le_left _ _)
      have hr1 : (r : ℝ) < 1 := lt_of_lt_of_le hr (min_le_right _ _)
      have hr0' : (0 : ℚ) < r := by exact_mod_cast hr0
      have hr1' : r < 1 := by exact_mod_cast hr1
      refine ⟨Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ), ?_, ?_, ?_⟩
      · exact Set.mem_union_left _ (Set.mem_union_right _ (memL hr0' hr1'))
      · exact Set.mem_preimage.2 (Set.mem_Ico.2 ⟨unitInterval.nonneg x, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ico.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    rcases (unitInterval.le_one x).eq_or_lt with h1 | h1
    · -- the point `1`: use `(q, 1]` with `max (1 - ε) 0 < q < 1`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) one_pos : max (1 - ε) 0 < (1 : ℝ))
      have hq1 : 1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hq1' : q < 1 := by exact_mod_cast hq.2
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      refine ⟨Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ), ?_, ?_, ?_⟩
      · exact Set.mem_union_right _ (memR hq0' hq1')
      · exact Set.mem_preimage.2 (Set.mem_Ioc.2 ⟨by linarith, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ioc.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    · -- an interior point: use `(q, r)` with `q < x < r`, inside `(x - ε, x + ε)`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) h0 : max (x.1 - ε) 0 < x.1)
      obtain ⟨r, hr⟩ := exists_rat_btwn (lt_min (by linarith : x.1 < x.1 + ε) h1)
      have hq1 : x.1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hqx : (q : ℝ) < x.1 := hq.2
      have hxr : x.1 < (r : ℝ) := hr.1
      have hr1 : (r : ℝ) < x.1 + ε := lt_of_lt_of_le hr.2 (min_le_left _ _)
      have hr1' : (r : ℝ) < 1 := lt_of_lt_of_le hr.2 (min_le_right _ _)
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      have hqr : q < r := by exact_mod_cast (show (q : ℝ) < r by linarith)
      have hr1'' : r < 1 := by exact_mod_cast hr1'
      refine ⟨Subtype.val ⁻¹' Ioo (q : ℝ) (r : ℝ),
        Set.mem_union_left _ (Set.mem_union_left _ (memO hq0' hqr hr1'')), ?_, ?_⟩
      · exact Set.mem_preimage.2 (Set.mem_Ioo.2 ⟨hqx, hxr⟩)
      · intro y hy
        have hy' := Set.mem_Ioo.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU

/-- Engelking 1.1.10. The intervals `[0, r)` and `(q, 1]` with rational endpoints as specified
form a subbase of the unit interval. -/
theorem isSubbase_unitIntervalSubbase : Engelking.IsSubbase unitIntervalSubbase := by
  have hP : ∀ U ∈ unitIntervalSubbase, IsOpen U := by
    intro W hW
    simp only [unitIntervalSubbase, Set.mem_union] at hW
    rcases hW with hW | hW
    · simp only [unitIntervalLeftBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨r, -, -, rfl⟩ := hW
      exact left_isOpen _
    · simp only [unitIntervalRightBasic, Set.mem_ofPred_eq] at hW
      obtain ⟨q, -, -, rfl⟩ := hW
      exact right_isOpen _
  -- intersections of two members of the subbase lie in the family of finite intersections
  have hFI : ∀ A B : Set unitInterval, A ∈ unitIntervalSubbase → B ∈ unitIntervalSubbase →
      A ∩ B ∈ Engelking.finiteIntersections unitIntervalSubbase := by
    intro A B hA hB
    classical
    simp only [Engelking.finiteIntersections, Set.mem_ofPred_eq]
    refine ⟨{A, B}, by simp, ?_, ?_⟩
    · rw [Finset.coe_pair]
      exact Set.insert_subset_iff.2 ⟨hA, Set.singleton_subset_iff.2 hB⟩
    · rw [Finset.coe_pair, Set.sInter_pair]
  have hFI1 : ∀ A : Set unitInterval, A ∈ unitIntervalSubbase →
      A ∈ Engelking.finiteIntersections unitIntervalSubbase := by
    intro A hA
    have := hFI A A hA hA
    rwa [Set.inter_self] at this
  refine ⟨hP, ?_⟩
  rw [Engelking.isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro W ⟨F, -, hFP, rfl⟩
    exact F.finite_toSet.isOpen_sInter fun s hs => hP s (hFP hs)
  · intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨U, hUo, rfl⟩ := (isOpen_unitInterval_iff V).1 hVo
    obtain ⟨ε, hε, hεU⟩ := (isOpen_real_iff U).1 hUo x.1 hxV
    rcases (unitInterval.nonneg x).eq_or_lt with h0 | h0
    · -- the point `0`: the single member `[0, r)`
      obtain ⟨r, hr0, hr⟩ := exists_rat_btwn (lt_min hε one_pos : (0 : ℝ) < min ε 1)
      have hrε : (r : ℝ) < ε := lt_of_lt_of_le hr (min_le_left _ _)
      have hr1 : (r : ℝ) < 1 := lt_of_lt_of_le hr (min_le_right _ _)
      have hr0' : (0 : ℚ) < r := by exact_mod_cast hr0
      have hr1' : r < 1 := by exact_mod_cast hr1
      refine ⟨Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ), hFI1 _ (Set.mem_union_left _ (memL hr0' hr1')),
        ?_, ?_⟩
      · exact Set.mem_preimage.2 (Set.mem_Ico.2 ⟨unitInterval.nonneg x, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ico.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    rcases (unitInterval.le_one x).eq_or_lt with h1 | h1
    · -- the point `1`: the single member `(q, 1]`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) one_pos : max (1 - ε) 0 < (1 : ℝ))
      have hq1 : 1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hq1' : q < 1 := by exact_mod_cast hq.2
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      refine ⟨Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ), hFI1 _ (Set.mem_union_right _ (memR hq0' hq1')),
        ?_, ?_⟩
      · exact Set.mem_preimage.2 (Set.mem_Ioc.2 ⟨by linarith, by linarith⟩)
      · intro y hy
        have hy' := Set.mem_Ioc.1 (Set.mem_preimage.1 hy)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hy'.1], by linarith [hy'.2]⟩)
        exact hyU
    · -- an interior point: the intersection of `(q, 1]` and `[0, r)` is `(q, r)`
      obtain ⟨q, hq⟩ := exists_rat_btwn (max_lt (by linarith) h0 : max (x.1 - ε) 0 < x.1)
      obtain ⟨r, hr⟩ := exists_rat_btwn (lt_min (by linarith : x.1 < x.1 + ε) h1)
      have hq1 : x.1 - ε < (q : ℝ) := lt_of_le_of_lt (le_max_left _ _) hq.1
      have hq0 : 0 < (q : ℝ) := lt_of_le_of_lt (le_max_right _ _) hq.1
      have hqx : (q : ℝ) < x.1 := hq.2
      have hxr : x.1 < (r : ℝ) := hr.1
      have hr1 : (r : ℝ) < x.1 + ε := lt_of_lt_of_le hr.2 (min_le_left _ _)
      have hr1' : (r : ℝ) < 1 := lt_of_lt_of_le hr.2 (min_le_right _ _)
      have hq0' : (0 : ℚ) < q := by exact_mod_cast hq0
      have hr0' : (0 : ℚ) < r := by exact_mod_cast (show (0 : ℝ) < r by linarith)
      have hq1'' : q < 1 := by exact_mod_cast (show (q : ℝ) < 1 by linarith)
      have hr1'' : r < 1 := by exact_mod_cast hr1'
      refine ⟨Subtype.val ⁻¹' Ioc (q : ℝ) (1 : ℝ) ∩ Subtype.val ⁻¹' Ico (0 : ℝ) (r : ℝ),
        hFI _ _ (Set.mem_union_right _ (memR hq0' hq1'')) (Set.mem_union_left _ (memL hr0' hr1'')),
        Set.mem_inter (Set.mem_preimage.2 (Set.mem_Ioc.2 ⟨hqx, by linarith⟩))
          (Set.mem_preimage.2 (Set.mem_Ico.2 ⟨by linarith, hxr⟩)), ?_⟩
      · intro y hy
        obtain ⟨hA, hB⟩ := hy
        have hA' := Set.mem_Ioc.1 (Set.mem_preimage.1 hA)
        have hB' := Set.mem_Ico.1 (Set.mem_preimage.1 hB)
        have hyU : (y : ℝ) ∈ U := hεU (Set.mem_Ioo.2 ⟨by linarith [hA'.1], by linarith [hB'.2]⟩)
        exact hyU

/-- Engelking 1.1.10. The unit interval satisfies the first axiom of countability. -/
theorem firstCountable_unitInterval : Engelking.FirstCountable unitInterval :=
  Engelking.firstCountable_iff.2 inferInstance

/-- Engelking 1.1.10. The unit interval satisfies the second axiom of countability. -/
theorem secondCountable_unitInterval : Engelking.SecondCountable unitInterval :=
  Engelking.secondCountable_iff.2 inferInstance

/-- Engelking 1.1.10. A subset of the unit interval is closed in the unit interval if and only
if it is closed as a subset of the real line. -/
theorem isClosed_iff_isClosed_image_val (A : Set unitInterval) :
    IsClosed A ↔ IsClosed (Subtype.val '' A : Set ℝ) :=
  (isClosed_Icc.isClosedEmbedding_subtypeVal).isClosed_iff_image_isClosed

end Engelking

end I1_1_10

section I1_1_11

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.11. For a locally finite family of sets, the closure of the union of the
family equals the union of the closures of the members. -/
theorem closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily {S : Type*} (A : S → Set X)
    (hA : LocallyFiniteFamily A) :
    closure (⋃ s, A s) = ⋃ s, closure (A s) := by
  apply Set.Subset.antisymm
  · intro x hx
    -- Local finiteness at `x` gives a neighbourhood `U` meeting only finitely many `A s`.
    obtain ⟨U, hU, hfin⟩ := hA x
    -- Split the union into the part `A0` over the indices `S0` meeting `U`, and the rest `C`.
    have hcover : (⋃ s, A s) ⊆ (⋃ s ∈ {s | (U ∩ A s).Nonempty}, A s) ∪ (⋃ s ∈ {s | (U ∩ A s).Nonempty}ᶜ, A s) := by
      intro y hy
      obtain ⟨s, hs⟩ := Set.mem_iUnion.1 hy
      by_cases h : (U ∩ A s).Nonempty
      · exact Or.inl (Set.mem_biUnion h hs)
      · exact Or.inr (Set.mem_biUnion h hs)
    -- `x` is not in the closure of `C`: the neighbourhood `U` misses every set in `C`.
    have hxC : x ∉ closure (⋃ s ∈ {s | (U ∩ A s).Nonempty}ᶜ, A s) := by
      intro h
      obtain ⟨y, hyU, hyC⟩ := (mem_closure_iff_forall_isNbhd.1 h) U hU
      obtain ⟨s, hs, hys⟩ := Set.mem_iUnion₂.1 hyC
      exact hs ⟨y, hyU, hys⟩
    have hx' := closure_mono hcover hx
    rw [closure_union] at hx'
    rcases hx' with h0 | hC
    · -- Finitely many pieces: the closure of the finite union is the union of closures.
      rw [Set.Finite.closure_biUnion hfin] at h0
      simp only [Set.mem_iUnion] at h0 ⊢
      obtain ⟨i, _, hi⟩ := h0
      exact ⟨i, hi⟩
    · exact absurd hC hxC
  · exact Set.iUnion_subset fun s => closure_mono (Set.subset_iUnion A s)

end Engelking

end I1_1_11

section I1_1_12

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.12. The union of a locally finite indexed family of closed sets is closed. -/
theorem isClosed_iUnion_of_locallyFiniteFamily {S : Type*} {A : S → Set X}
    (hA : LocallyFiniteFamily A) (hclosed : ∀ s, IsClosed (A s)) :
    IsClosed (⋃ s, A s) := by
  -- By 1.1.11 the closure of the union is the union of the closures, which are the sets themselves.
  rw [← closure_eq_iff_isClosed, closure_iUnion_eq_iUnion_closure_of_locallyFiniteFamily A hA]
  exact Set.iUnion_congr fun s => (hclosed s).closure_eq

/-- Engelking 1.1.12. The union of a locally finite indexed family of clopen sets is clopen. -/
theorem isClopen_iUnion_of_locallyFiniteFamily {S : Type*} {A : S → Set X}
    (hA : LocallyFiniteFamily A) (hclopen : ∀ s, IsClopen (A s)) :
    IsClopen (⋃ s, A s) := by
  -- Closedness follows from the closed case, since each clopen set is closed.
  -- Openness holds because an arbitrary union of open sets is open.
  exact ⟨isClosed_iUnion_of_locallyFiniteFamily hA fun s => (hclopen s).isClosed,
    isOpen_iUnion fun s => (hclopen s).isOpen⟩

end Engelking

end I1_1_12

section I1_1_13

open Set Topology
namespace Engelking

/-- Engelking 1.1.13. Taking closures preserves local finiteness of an indexed family of sets:
if `{A s}` is locally finite, then so is `{closure (A s)}`. -/
theorem locallyFiniteFamily_closure {X : Type*} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (h : LocallyFiniteFamily A) :
    LocallyFiniteFamily (fun s => closure (A s)) := by
  -- The same neighbourhood works: if an open set meets the closure of `A s`,
  -- it already meets `A s`, so the index set can only shrink.
  intro x
  obtain ⟨U, hU, hfin⟩ := h x
  refine ⟨U, hU, hfin.subset ?_⟩
  rintro s ⟨y, hyU, hy⟩
  exact mem_closure_iff.1 hy U hU.1 hyU

/-- Engelking 1.1.13. Taking closures preserves discreteness of an indexed family of sets:
if `{A s}` is discrete, then so is `{closure (A s)}`. -/
theorem discreteFamily_closure {X : Type*} [TopologicalSpace X] {S : Type*}
    {A : S → Set X} (h : DiscreteFamily A) :
    DiscreteFamily (fun s => closure (A s)) := by
  -- Same neighbourhood as for `A`; the index set for the closures is contained in
  -- the index set for `A`, and a subset of a subsingleton is a subsingleton.
  intro x
  obtain ⟨U, hU, hsub⟩ := h x
  refine ⟨U, hU, hsub.anti ?_⟩
  rintro s ⟨y, hyU, hy⟩
  exact mem_closure_iff.1 hy U hU.1 hyU

end Engelking

end I1_1_13

section I1_1_14

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.14. If the weight of `X` is at most `m`, then for every indexed family of
open sets there is a subfamily, indexed by a subset `S₀` of the index set with `|S₀| ≤ m`,
having the same union. -/
theorem exists_subset_card_le_iUnion_eq_iUnion_of_weight_le {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} (hw : weight X ≤ m) {S : Type u} (U : S → Set X)
    (hU : ∀ s, IsOpen (U s)) :
    ∃ S₀ : Set S, Cardinal.mk S₀ ≤ m ∧ ⋃ s ∈ S₀, U s = ⋃ s, U s := by
  classical
  -- Take a base `B` of size at most `m`. Each basic set `V` lying inside some `U s` is
  -- assigned one such index `s`; the indices assigned form `S₀`.
  obtain ⟨B, hB, hcard⟩ := weight_le_iff.1 hw
  rcases isEmpty_or_nonempty S with hS | hS
  · -- No indices at all: the empty subfamily works.
    refine ⟨∅, by simp, ?_⟩
    ext x
    simp
  · let B₀ : Set (Set X) := {V | V ∈ B ∧ ∃ s, V ⊆ U s}
    let f : Set X → S := fun V => if h : ∃ s, V ⊆ U s then h.choose else hS.some
    have hf : ∀ V, (∃ s, V ⊆ U s) → V ⊆ U (f V) := by
      intro V h
      simp only [f, h, dite_true]
      exact h.choose_spec
    refine ⟨f '' B₀, ?_, ?_⟩
    · calc Cardinal.mk (f '' B₀) ≤ Cardinal.mk B₀ := Cardinal.mk_image_le
        _ ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset (fun V hV => hV.1)
        _ ≤ m := hcard
    · ext x
      constructor
      · intro hx
        obtain ⟨s, _, hxs⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨s, hxs⟩
      · intro hx
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
        obtain ⟨V, hVB, hxV, hVs⟩ :=
          ((isBase_iff_forall_isNbhd.1 hB).2 x (U s)) ⟨hU s, hxs⟩
        have hV₀ : V ∈ B₀ := ⟨hVB, s, hVs⟩
        exact mem_iUnion₂.2 ⟨f V, mem_image_of_mem f hV₀, hf V ⟨s, hVs⟩ hxV⟩

end Engelking

end I1_1_14

section I1_1_15

open Set Topology
universe u

namespace Engelking

/-- Engelking 1.1.15. If the weight of `X` is at most `m`, then from any base `B` for `X`
one can extract a base `B₀ ⊆ B` of cardinality at most `m`. -/
theorem exists_isBase_subset_card_le_of_weight_le {X : Type u} [TopologicalSpace X]
    {m : Cardinal.{u}} (hw : weight X ≤ m) {B : Set (Set X)} (hB : IsBase B) :
    ∃ B₀ : Set (Set X), IsBase B₀ ∧ Cardinal.mk B₀ ≤ m ∧ B₀ ⊆ B := by
  classical
  have hBo : ∀ U ∈ B, IsOpen U := (isBase_iff_forall_isNbhd.1 hB).1
  rcases lt_or_ge (weight X) Cardinal.aleph0 with hfin | hinf
  · -- Finite weight: a base `B₁` of minimal size is contained in every base.
    obtain ⟨B₁, hB₁, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
    have hfinB₁ : B₁.Finite := Cardinal.lt_aleph0_iff_set_finite.1 (by rw [hcard]; exact hfin)
    have hBo₁ : ∀ U ∈ B₁, IsOpen U := (isBase_iff_forall_isNbhd.1 hB₁).1
    have hsub : B₁ ⊆ B := by
      intro W hW1
      by_contra hW
      -- `B₁ \ {W}` is strictly smaller than `B₁`, hence cannot be a base.
      have hlt : Cardinal.mk (B₁ \ {W} : Set (Set X)) < Cardinal.mk B₁ :=
        Cardinal.card_lt_card_of_right_finite hfinB₁
          ⟨Set.sdiff_subset, fun h => by have := h hW1; simp at this⟩
      have hC : ¬ IsBase (B₁ \ {W}) := by
        intro hC
        have h1 := weight_le_mk hC
        rw [← hcard] at h1
        exact absurd h1 (not_le_of_gt hlt)
      have hopen : ∀ U ∈ B₁ \ {W}, IsOpen U := fun U hU => hBo₁ U hU.1
      obtain ⟨x, V, hxV, hno⟩ : ∃ x V, IsNbhd x V ∧
          ¬ ∃ U ∈ B₁ \ {W}, x ∈ U ∧ U ⊆ V := by
        by_contra hcon
        push Not at hcon
        exact hC (isBase_iff_forall_isNbhd.2 ⟨hopen, hcon⟩)
      -- The basic set of `B₁` inside `V` around `x` must be `W`.
      obtain ⟨V₁, hV₁B, hxV₁, hV₁V⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V hxV
      have hV₁W : V₁ = W := by
        by_contra hne
        exact hno ⟨V₁, ⟨hV₁B, hne⟩, hxV₁, hV₁V⟩
      rw [hV₁W] at hxV₁ hV₁V
      -- Using the base `B` at `x` inside `W`, and then `B₁` inside that, gives a
      -- member of `B₁ \ {W}` near `x` inside `V`, a contradiction.
      obtain ⟨U, hUB, hxU, hUW⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x W ⟨hBo₁ W hW1, hxV₁⟩
      have hUne : U ≠ W := fun h => hW (h ▸ hUB)
      obtain ⟨V₂, hV₂B₁, hxV₂, hV₂U⟩ :=
        (isBase_iff_forall_isNbhd.1 hB₁).2 x U ⟨hBo U hUB, hxU⟩
      have hV₂ne : V₂ ≠ W := by
        intro h
        rw [h] at hV₂U
        exact hUne (subset_antisymm hUW hV₂U)
      exact hno ⟨V₂, ⟨hV₂B₁, hV₂ne⟩, hxV₂, hV₂U.trans (hUW.trans hV₁V)⟩
    exact ⟨B₁, hB₁, hcard.le.trans hw, hsub⟩
  · -- Infinite weight: the argument of the book, using 1.1.14 for each basic set.
    have hm : Cardinal.aleph0 ≤ m := le_trans hinf hw
    obtain ⟨B₁, hB₁, hB₁card⟩ := (weight_le_iff (X := X)).1 hw
    have hBo₁ : ∀ U ∈ B₁, IsOpen U := (isBase_iff_forall_isNbhd.1 hB₁).1
    -- For each open `W`, the members of `B` inside `W` that are needed to cover `W`.
    have key : ∀ W : Set X, IsOpen W → ∃ F : Set (Set X), F ⊆ B ∧ Cardinal.mk F ≤ m ∧
        ∀ x ∈ W, ∃ V ∈ F, x ∈ V ∧ V ⊆ W := by
      intro W hWo
      have hU : ∀ s : {V : Set X // V ∈ B ∧ V ⊆ W}, IsOpen s.1 := fun s => hBo _ s.2.1
      obtain ⟨S₀, hS₀card, hS₀⟩ :=
        exists_subset_card_le_iUnion_eq_iUnion_of_weight_le hw
          (fun s : {V : Set X // V ∈ B ∧ V ⊆ W} => s.1) hU
      have hcover : (⋃ s : {V : Set X // V ∈ B ∧ V ⊆ W}, s.1) = W := by
        apply Subset.antisymm
        · exact iUnion_subset fun s => s.2.2
        · intro x hx
          obtain ⟨V, hVB, hxV, hVW⟩ :=
            (isBase_iff_forall_isNbhd.1 hB).2 x W ⟨hWo, hx⟩
          exact mem_iUnion.2 ⟨⟨V, hVB, hVW⟩, hxV⟩
      refine ⟨(fun s : {V : Set X // V ∈ B ∧ V ⊆ W} => s.1) '' S₀, ?_, ?_, ?_⟩
      · rintro _ ⟨s, -, rfl⟩
        exact s.2.1
      · exact Cardinal.mk_image_le.trans hS₀card
      · intro x hx
        have hx' : x ∈ ⋃ s ∈ S₀, s.1 := by
          rw [hS₀, hcover]
          exact hx
        obtain ⟨s, hs, hxs⟩ := mem_iUnion₂.1 hx'
        exact ⟨s.1, mem_image_of_mem _ hs, hxs, s.2.2⟩
    choose! F hFB hFcard hFcov using key
    refine ⟨⋃ i : B₁, F i.1, ?_, ?_, ?_⟩
    · refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
      · intro U hU
        obtain ⟨i, hi⟩ := mem_iUnion.1 hU
        exact hBo U (hFB i.1 (hBo₁ i.1 i.2) hi)
      · intro x V hV
        obtain ⟨W, hW, hxW, hWV⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V hV
        obtain ⟨U, hU, hxU, hUW⟩ := hFcov W (hBo₁ W hW) x hxW
        exact ⟨U, mem_iUnion.2 ⟨⟨W, hW⟩, hU⟩, hxU, hUW.trans hWV⟩
    · calc Cardinal.mk (⋃ i : B₁, F i.1)
          ≤ Cardinal.mk B₁ * ⨆ i : B₁, Cardinal.mk (F i.1) := Cardinal.mk_iUnion_le _
        _ ≤ m * m := mul_le_mul' hB₁card
            (ciSup_le' fun i : B₁ => hFcard i.1 (hBo₁ i.1 i.2))
        _ = m := Cardinal.mul_eq_self hm
    · exact iUnion_subset fun i : B₁ => hFB i.1 (hBo₁ i.1 i.2)

end Engelking

end I1_1_15

section I1_1_16

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.16. The covering lemma of 1.1.14 holds under a weaker hypothesis: instead of
`weight X ≤ m`, it suffices to have a family `B` of at most `m` sets (not required to be open)
such that every neighbourhood of every point contains a member of `B` that contains the point. -/
theorem exists_subset_card_le_iUnion_eq_iUnion_of_card_le_of_forall_isNbhd_exists_mem
    {X : Type u} [TopologicalSpace X] {m : Cardinal.{u}} {B : Set (Set X)}
    (hBcard : Cardinal.mk B ≤ m)
    (hB : ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V)
    {S : Type u} (U : S → Set X) (hU : ∀ s, IsOpen (U s)) :
    ∃ S₀ : Set S, Cardinal.mk S₀ ≤ m ∧ ⋃ s ∈ S₀, U s = ⋃ s, U s := by
  -- As in 1.1.14, keep the members of `B` that fit inside some `U s` and index each one by a
  -- chosen such `s`. Openness of the members of `B` is never used.
  classical
  rcases isEmpty_or_nonempty S with hS | hS
  · -- No indices at all: the empty subfamily works.
    refine ⟨∅, by simp, ?_⟩
    ext x
    simp
  · let B₀ : Set (Set X) := {V | V ∈ B ∧ ∃ s, V ⊆ U s}
    let f : Set X → S := fun V => if h : ∃ s, V ⊆ U s then h.choose else hS.some
    have hf : ∀ V, (∃ s, V ⊆ U s) → V ⊆ U (f V) := by
      intro V h
      simp only [f, h, dite_true]
      exact h.choose_spec
    refine ⟨f '' B₀, ?_, ?_⟩
    · calc Cardinal.mk (f '' B₀) ≤ Cardinal.mk B₀ := Cardinal.mk_image_le
        _ ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset (fun V hV => hV.1)
        _ ≤ m := hBcard
    · ext x
      constructor
      · intro hx
        obtain ⟨s, _, hxs⟩ := mem_iUnion₂.1 hx
        exact mem_iUnion.2 ⟨s, hxs⟩
      · intro hx
        obtain ⟨s, hxs⟩ := mem_iUnion.1 hx
        obtain ⟨V, hVB, hxV, hVs⟩ := hB x (U s) ⟨hU s, hxs⟩
        have hV₀ : V ∈ B₀ := ⟨hVB, s, hVs⟩
        exact mem_iUnion₂.2 ⟨f V, mem_image_of_mem f hV₀, hf V ⟨s, hVs⟩ hxV⟩

end Engelking

end I1_1_16

section I1_1_2

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.2. An open set disjoint from `A` is also disjoint from the closure of `A`. -/
theorem IsOpen.inter_closure_eq_empty_of_inter_eq_empty {U A : Set X} (hU : IsOpen U)
    (hUA : U ∩ A = ∅) :
    U ∩ closure A = ∅ := by
  -- If a point of `U` lay in the closure of `A`, then by 1.1.1 the open neighbourhood `U`
  -- would meet `A`, contradicting `U ∩ A = ∅`.
  rw [Set.eq_empty_iff_forall_notMem]
  rintro x ⟨hxU, hxcl⟩
  have hmeet := forall_isNbhd_inter_ne_empty_of_mem_closure hxcl U ⟨hU, hxU⟩
  exact hmeet hUA

/-- Engelking 1.1.2. If `U` and `V` are disjoint open sets, then `U` does not meet the closure of `V`. -/
theorem IsOpen.inter_closure_eq_empty_of_disjoint_open {U V : Set X} (hU : IsOpen U)
    (_hV : IsOpen V) (hUV : U ∩ V = ∅) :
    U ∩ closure V = ∅ :=
  -- Apply the previous statement with `A := V`, using `U ∩ V = ∅`.
  IsOpen.inter_closure_eq_empty_of_inter_eq_empty hU hUV

/-- Engelking 1.1.2. If `U` and `V` are disjoint open sets, then the closure of `U` does not meet `V`. -/
theorem IsOpen.closure_inter_eq_empty_of_disjoint_open {U V : Set X} (hU : IsOpen U)
    (hV : IsOpen V) (hUV : U ∩ V = ∅) :
    closure U ∩ V = ∅ := by
  -- Symmetric to the previous statement: swap the roles of `U` and `V`.
  rw [Set.inter_comm]
  exact IsOpen.inter_closure_eq_empty_of_disjoint_open hV hU (by rw [Set.inter_comm]; exact hUV)

end Engelking

end I1_1_2

section I1_1_3

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.3. (CO1) The closure of the empty set is empty. -/
theorem closure_empty_eq_empty : closure (∅ : Set X) = ∅ :=
  closure_empty

/-- Engelking 1.1.3. (CO2) Every set is contained in its closure. -/
theorem self_subset_closure (A : Set X) : A ⊆ closure A :=
  subset_closure

/-- Engelking 1.1.3. (CO3) The closure of a union of two sets is the union of their closures. -/
theorem closure_union_eq_union_closure (A B : Set X) :
    closure (A ∪ B) = closure A ∪ closure B := by
  -- Monotonicity gives `cl A ∪ cl B ⊆ cl (A ∪ B)`.
  apply Subset.antisymm
  · -- `A ∪ B ⊆ cl A ∪ cl B`, and the right side is closed, so it contains the closure.
    apply closure_minimal _ (isClosed_closure.union isClosed_closure)
    exact union_subset_union subset_closure subset_closure
  · exact union_subset (closure_mono subset_union_left) (closure_mono subset_union_right)

/-- Engelking 1.1.3. (CO4) Taking the closure twice gives the same result as taking it once. -/
theorem closure_closure_eq_closure (A : Set X) : closure (closure A) = closure A :=
  closure_closure

end Engelking

end I1_1_3

section I1_1_4

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.4. A point lies in the interior of a set exactly when some neighbourhood
of that point is contained in the set. -/
theorem mem_interior_iff_exists_isNbhd_subset (x : X) (A : Set X) :
    x ∈ interior A ↔ ∃ U : Set X, IsNbhd x U ∧ U ⊆ A := by
  -- The interior is the union of the open subsets of `A`, so `x` lies in it exactly when
  -- some open set containing `x` is contained in `A`; that open set is the neighbourhood.
  rw [mem_interior]
  constructor
  · rintro ⟨t, hts, ht, hxt⟩
    exact ⟨t, ⟨ht, hxt⟩, hts⟩
  · rintro ⟨U, ⟨hU, hxU⟩, hUA⟩
    exact ⟨U, hUA, hU, hxU⟩

end Engelking

end I1_1_4

section I1_1_5

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.5. The interior of a set is the complement of the closure of the complement. -/
theorem interior_eq_compl_closure_compl (A : Set X) :
    interior A = univ \ closure (univ \ A) := by
  -- Read `univ \ s` as the complement `-s`, then apply Mathlib's `interior_compl` to `-A`.
  simp only [← compl_eq_univ_sdiff]
  have h : interior (Aᶜᶜ) = (closure Aᶜ)ᶜ := interior_compl
  rwa [compl_compl] at h

end Engelking

end I1_1_5

section I1_1_6

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.6. (IO1) The interior of the whole space is the whole space. -/
theorem interior_univ_eq_univ : interior (univ : Set X) = univ :=
  -- The whole space is open and contains every subset of itself, so it is its own interior.
  interior_univ

/-- Engelking 1.1.6. (IO2) The interior of a set is contained in the set. -/
theorem interior_subset_self (A : Set X) : interior A ⊆ A :=
  -- The interior is the union of the open subsets of `A`, so it lies inside `A`.
  interior_subset

/-- Engelking 1.1.6. (IO3) The interior of an intersection of two sets is the intersection of
their interiors. -/
theorem interior_inter_eq_inter_interior (A B : Set X) :
    interior (A ∩ B) = interior A ∩ interior B :=
  -- A point has an open neighbourhood inside `A` and one inside `B`; intersecting them gives
  -- an open neighbourhood inside `A ∩ B`, and conversely.
  interior_inter

/-- Engelking 1.1.6. (IO4) The interior operator is idempotent: the interior of the interior of a
set is that interior. -/
theorem interior_interior_eq_interior (A : Set X) : interior (interior A) = interior A :=
  -- The interior is open, so it is its own interior.
  interior_interior

end Engelking

end I1_1_6

section I1_1_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.7. The family of all subsets of a set is a topology on it (the discrete
topology, `⊥`). -/
theorem isOpen_all_subsets {X : Type u} (U : Set X) : IsOpen[(⊥ : TopologicalSpace X)] U := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact isOpen_discrete U

/-- Engelking 1.1.7. In the discrete topology every subset is open and closed. -/
theorem isClopen_of_bot {X : Type u} (A : Set X) : @IsClopen X (⊥ : TopologicalSpace X) A := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact isClopen_discrete A

/-- Engelking 1.1.7. In the discrete topology every set containing a point is a neighbourhood
of that point. -/
theorem isNbhd_of_bot {X : Type u} {x : X} {U : Set X} (hx : x ∈ U) :
    @IsNbhd X (⊥ : TopologicalSpace X) x U := by
  exact And.intro (isOpen_all_subsets U) hx

/-- Engelking 1.1.7. In the discrete topology the one-point sets form a base. -/
theorem isBase_singletons_of_bot {X : Type u} :
    @IsBase X (⊥ : TopologicalSpace X) {S : Set X | ∃ x : X, S = {x}} := by
  refine (@isBase_iff_forall_isNbhd X ⊥ _).2 ⟨?_, fun x V hV => ⟨{x}, ⟨x, rfl⟩, rfl, ?_⟩⟩
  · rintro _ ⟨x, rfl⟩
    exact isOpen_all_subsets _
  · exact Set.singleton_subset_iff.2 hV.2

/-- Engelking 1.1.7. The family of one-point sets has cardinality equal to that of the space,
so the weight of the discrete space equals the cardinality of the space. -/
theorem mk_singletons_eq_mk {X : Type u} :
    Cardinal.mk {S : Set X | ∃ x : X, S = {x}} = Cardinal.mk X := by
  have h : {S : Set X | ∃ x : X, S = {x}} = Set.range (fun x : X => ({x} : Set X)) := by
    ext S
    simp only [Set.mem_ofPred_eq, Set.mem_range]
    exact ⟨fun ⟨x, hx⟩ => ⟨x, hx.symm⟩, fun ⟨x, hx⟩ => ⟨x, hx.symm⟩⟩
  rw [h]
  exact (Cardinal.mk_congr (Equiv.ofInjective _ Set.singleton_injective)).symm

/-- Engelking 1.1.7. Every base of the discrete topology has at least as many members as the
space has points, so the one-point base has minimal cardinality. -/
theorem mk_le_mk_of_isBase_bot {X : Type u} {B : Set (Set X)}
    (hB : @IsBase X (⊥ : TopologicalSpace X) B) :
    Cardinal.mk X ≤ Cardinal.mk B := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  have key : ∀ x : X, ∃ U ∈ B, x ∈ U ∧ U ⊆ ({x} : Set X) := fun x =>
    ((isBase_iff_forall_isNbhd.1 hB).2 x {x} ⟨isOpen_discrete _, Set.mem_singleton x⟩)
  choose f hfB hxf hfsub using key
  have hinj : Function.Injective (fun x : X => (⟨f x, hfB x⟩ : B)) := by
    intro x y hxy
    have hfxy : f x = f y := congrArg Subtype.val hxy
    have hx : x ∈ ({y} : Set X) := hfsub y (hfxy ▸ hxf x)
    exact Set.mem_singleton_iff.1 hx
  exact Cardinal.mk_le_of_injective hinj

/-- Engelking 1.1.7. In the discrete topology the weight equals the cardinality of the space. -/
theorem weight_bot {X : Type u} :
    @Engelking.weight X (⊥ : TopologicalSpace X) = Cardinal.mk X := by
  apply le_antisymm
  · exact (@weight_le_mk X ⊥ _ isBase_singletons_of_bot).trans_eq mk_singletons_eq_mk
  · obtain ⟨B, hB, e⟩ := @exists_isBase_mk_eq_weight X ⊥
    exact (mk_le_mk_of_isBase_bot hB).trans e.le

/-- Engelking 1.1.7. In the discrete topology, for each point the family consisting of the
one-point set at that point is a base at the point. -/
theorem isBaseAt_singleton_of_bot {X : Type u} (x : X) :
    @IsBaseAt X (⊥ : TopologicalSpace X) x {({x} : Set X)} := by
  refine ⟨?_, fun V hV => ⟨{x}, Set.mem_singleton _, Set.mem_singleton x,
    Set.singleton_subset_iff.2 hV.2⟩⟩
  intro U hU
  rw [Set.mem_singleton_iff.1 hU]
  exact And.intro (isOpen_all_subsets _) (Set.mem_singleton x)

/-- Engelking 1.1.7. The discrete space satisfies the first axiom of countability. -/
theorem firstCountable_bot {X : Type u} :
    @Engelking.FirstCountable X (⊥ : TopologicalSpace X) := by
  show @Engelking.character X ⊥ ≤ Cardinal.aleph0
  refine (@character_le_iff X ⊥ _).2 fun x => ?_
  exact (@charAt_le_iff X ⊥ x _).2
    ⟨({({x} : Set X)} : Set (Set X)), isBaseAt_singleton_of_bot x,
      Cardinal.mk_le_aleph0_iff.2 (Set.countable_singleton _).to_subtype⟩

/-- Engelking 1.1.7. In the discrete topology every set equals its own closure. -/
theorem closure_eq_self_of_bot {X : Type u} (A : Set X) :
    @closure X (⊥ : TopologicalSpace X) A = A := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact (isClosed_discrete A).closure_eq

/-- Engelking 1.1.7. In the discrete topology every set equals its own interior. -/
theorem interior_eq_self_of_bot {X : Type u} (A : Set X) :
    @interior X (⊥ : TopologicalSpace X) A = A := by
  let : TopologicalSpace X := ⊥
  have : DiscreteTopology X := ⟨rfl⟩
  exact (isOpen_discrete A).interior_eq

end Engelking

end I1_1_7

section I1_1_8

open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.1.8. The sets avoiding a fixed point `x₀`, together with the sets with finite
complement, form the open sets of a topology on `X`. -/
theorem cofiniteAtPoint_exists_topology (x₀ : X) [Infinite X] :
    ∃ t : TopologicalSpace X, ∀ U : Set X, IsOpen[t] U ↔ x₀ ∉ U ∨ Uᶜ.Finite := by
  exact ⟨cofiniteAtPoint x₀, fun U => isOpen_cofiniteAtPoint_iff x₀ U⟩

/-! Auxiliary facts about `cofiniteAtPoint x₀`. -/

/-- A singleton `{x}` with `x ≠ x₀` is open. -/
private theorem cof_isOpen_singleton {x₀ x : X} (hx : x ≠ x₀) :
    IsOpen[cofiniteAtPoint x₀] ({x} : Set X) :=
  (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => hx (mem_singleton_iff.1 h).symm)

/-- The complement of any singleton is open (it has finite complement). -/
private theorem cof_isOpen_compl_singleton (x₀ x : X) :
    IsOpen[cofiniteAtPoint x₀] ({x}ᶜ : Set X) :=
  (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact finite_singleton x))

/-- Every singleton is closed. -/
private theorem cof_isClosed_singleton (x₀ x : X) :
    IsClosed[cofiniteAtPoint x₀] ({x} : Set X) :=
  (@isOpen_compl_iff X {x} (cofiniteAtPoint x₀)).1 (cof_isOpen_compl_singleton x₀ x)

/-- The singletons `{x}`, `x ≠ x₀`, form a family of the same cardinality as `X`. -/
private theorem cof_mk_singletons_ne (x₀ : X) [Infinite X] :
    Cardinal.mk {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} = Cardinal.mk X := by
  have hset : {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} =
      Set.range (fun x : {x : X // x ≠ x₀} => ({x.1} : Set X)) := by
    ext U
    constructor
    · rintro ⟨x, hx, rfl⟩
      exact ⟨⟨x, hx⟩, rfl⟩
    · rintro ⟨⟨x, hx⟩, rfl⟩
      exact ⟨x, hx, rfl⟩
  have hinj : Function.Injective (fun x : {x : X // x ≠ x₀} => ({x.1} : Set X)) := by
    intro a b h
    exact Subtype.ext (Set.singleton_injective h)
  rw [hset]
  refine (Cardinal.mk_congr (Equiv.ofInjective _ hinj)).symm.trans ?_
  have h1 : Cardinal.mk {x : X // x ≠ x₀} = Cardinal.mk (({x₀}ᶜ : Set X)) := rfl
  rw [h1, Cardinal.mk_compl_of_infinite {x₀}
    (by rw [Cardinal.mk_singleton]; exact Cardinal.one_lt_aleph0.trans_le (Cardinal.aleph0_le_mk X))]

/-- If `B` is a base for `cofiniteAtPoint x₀`, then `{x}` belongs to `B` for every `x ≠ x₀`. -/
private theorem cof_singleton_mem_of_isBase {x₀ x : X} {B : Set (Set X)}
    (hB : @IsBase X (cofiniteAtPoint x₀) B) (hx : x ≠ x₀) : ({x} : Set X) ∈ B := by
  unfold IsBase at hB
  obtain ⟨A, hAB, hA⟩ := hB.2 {x} (cof_isOpen_singleton hx) (singleton_nonempty x)
  have hxA : x ∈ ⋃₀ A := by
    rw [← hA]
    exact mem_singleton x
  obtain ⟨U, hUA, hxU⟩ := hxA
  have hsub : U ⊆ {x} := (subset_sUnion_of_mem hUA).trans hA.symm.subset
  have hUeq : U = {x} := Subset.antisymm hsub (singleton_subset_iff.2 hxU)
  rw [← hUeq]
  exact hAB hUA

/-- Engelking 1.1.8. Every singleton `{x}` with `x ≠ x₀` is open and closed in the topology
`cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isClopen_singleton (x₀ : X) [Infinite X] {x : X} (hx : x ≠ x₀) :
    @IsClopen X (cofiniteAtPoint x₀) {x} := by
  unfold IsClopen
  exact ⟨cof_isClosed_singleton x₀ x, cof_isOpen_singleton hx⟩

/-- Engelking 1.1.8. The singleton `{x₀}` is closed in the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isClosed_singleton_basepoint (x₀ : X) [Infinite X] :
    @IsClosed X (cofiniteAtPoint x₀) {x₀} :=
  cof_isClosed_singleton x₀ x₀

/-- Engelking 1.1.8. The singleton `{x₀}` is not open in the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_not_isOpen_singleton_basepoint (x₀ : X) [Infinite X] :
    ¬ IsOpen[cofiniteAtPoint x₀] {x₀} := by
  intro h
  rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 h with h' | h'
  · exact h' (mem_singleton x₀)
  · have hu : (univ : Set X).Finite := by
      have := h'.union (finite_singleton x₀)
      rwa [compl_union_self] at this
    have : Finite X := Set.finite_univ_iff.1 hu
    exact not_finite X

/-- Engelking 1.1.8. The one-point sets `{x}` with `x ≠ x₀` together with the sets `X \ F`,
`F` finite, form a base of the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isBase (x₀ : X) [Infinite X] (B : Set (Set X))
    (hB : B = {U | ∃ x, x ≠ x₀ ∧ U = {x}} ∪ {U | ∃ F : Set X, F.Finite ∧ U = Fᶜ}) :
    @IsBase X (cofiniteAtPoint x₀) B := by
  subst hB
  unfold IsBase
  refine ⟨?_, ?_⟩
  · rintro U (⟨x, hx, rfl⟩ | ⟨F, hF, rfl⟩)
    · exact cof_isOpen_singleton hx
    · exact (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hF))
  · intro V hV _
    rcases (isOpen_cofiniteAtPoint_iff x₀ V).1 hV with h | h
    · refine ⟨{U | ∃ x ∈ V, U = {x}}, ?_, ?_⟩
      · rintro U ⟨x, hxV, rfl⟩
        exact Or.inl ⟨x, fun hx => h (by rw [← hx]; exact hxV), rfl⟩
      · ext y
        constructor
        · intro hy
          exact ⟨{y}, ⟨y, hy, rfl⟩, mem_singleton y⟩
        · rintro ⟨U, ⟨x, hxV, rfl⟩, hy⟩
          rw [mem_singleton_iff.1 hy]
          exact hxV
    · refine ⟨{V}, ?_, ?_⟩
      · rintro U hU
        rw [mem_singleton_iff.1 hU]
        exact Or.inr ⟨Vᶜ, h, (compl_compl V).symm⟩
      · exact (sUnion_singleton V).symm

/-- Engelking 1.1.8. The base described above has cardinality equal to that of `X`. -/
theorem cofiniteAtPoint_base_mk_eq (x₀ : X) [Infinite X] (B : Set (Set X))
    (hB : B = {U | ∃ x, x ≠ x₀ ∧ U = {x}} ∪ {U | ∃ F : Set X, F.Finite ∧ U = Fᶜ}) :
    Cardinal.mk B = Cardinal.mk X := by
  apply le_antisymm
  · -- Every member of the base is of the form `{x}` or `(↑F)ᶜ`, so it lies in the range of
    -- a map out of `X ⊕ Finset X`.
    let f : X ⊕ Finset X → Set X := fun s =>
      s.elim (fun x : X => ({x} : Set X)) (fun F : Finset X => (↑F : Set X)ᶜ)
    have hsub : B ⊆ Set.range f := by
      rw [hB]
      rintro U (⟨x, hx, rfl⟩ | ⟨F, hF, rfl⟩)
      · exact ⟨Sum.inl x, rfl⟩
      · exact ⟨Sum.inr hF.toFinset, by simp [f]⟩
    calc Cardinal.mk B ≤ Cardinal.mk (Set.range f) := Cardinal.mk_le_mk_of_subset hsub
      _ ≤ Cardinal.mk (X ⊕ Finset X) := Cardinal.mk_range_le
      _ = Cardinal.mk X + Cardinal.mk (Finset X) := by
          simp only [Cardinal.mk_sum, Cardinal.lift_id]
      _ = Cardinal.mk X := by
          rw [Cardinal.mk_finset_of_infinite X, Cardinal.add_eq_self (Cardinal.aleph0_le_mk X)]
  · refine (cof_mk_singletons_ne x₀).symm.le.trans (Cardinal.mk_le_mk_of_subset ?_)
    rw [hB]
    exact Set.subset_union_left

/-- Engelking 1.1.8. Every base of the topology `cofiniteAtPoint x₀` has cardinality at least
that of `X`, so the base above is of minimal cardinality. -/
theorem cofiniteAtPoint_base_mk_ge (x₀ : X) [Infinite X] (B : Set (Set X))
    (hB : @IsBase X (cofiniteAtPoint x₀) B) :
    Cardinal.mk X ≤ Cardinal.mk B := by
  have hS : {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} ⊆ B := by
    rintro U ⟨x, hx, rfl⟩
    exact cof_singleton_mem_of_isBase hB hx
  calc Cardinal.mk X = Cardinal.mk {U : Set X | ∃ x, x ≠ x₀ ∧ U = {x}} :=
        (cof_mk_singletons_ne x₀).symm
    _ ≤ Cardinal.mk B := Cardinal.mk_le_mk_of_subset hS

/-- Engelking 1.1.8. The weight of the topology `cofiniteAtPoint x₀` equals the cardinality of `X`. -/
theorem cofiniteAtPoint_weight (x₀ : X) [Infinite X] :
    @weight X (cofiniteAtPoint x₀) = Cardinal.mk X := by
  have hbase := cofiniteAtPoint_isBase x₀ _ rfl
  refine le_antisymm ?_ ?_
  · exact (@weight_le_mk X (cofiniteAtPoint x₀) _ hbase).trans
      (cofiniteAtPoint_base_mk_eq x₀ _ rfl).le
  · unfold weight
    refine le_csInf ⟨_, _, hbase, rfl⟩ ?_
    rintro κ ⟨B', hB', rfl⟩
    exact cofiniteAtPoint_base_mk_ge x₀ B' hB'

/-- Engelking 1.1.8. The one-point sets `{x}` with `x ≠ x₀` together with all sets `X \ {x}`
form a subbase of the topology `cofiniteAtPoint x₀`. -/
theorem cofiniteAtPoint_isSubbase (x₀ : X) [Infinite X] (P : Set (Set X))
    (hP : P = {U | ∃ x, x ≠ x₀ ∧ U = {x}} ∪ {U | ∃ x : X, U = {x}ᶜ}) :
    @IsSubbase X (cofiniteAtPoint x₀) P := by
  have hmem1 : ∀ x : X, x ≠ x₀ → ({x} : Set X) ∈ P := fun x hx => by
    rw [hP]
    exact Or.inl ⟨x, hx, rfl⟩
  have hmem2 : ∀ x : X, ({x}ᶜ : Set X) ∈ P := fun x => by
    rw [hP]
    exact Or.inr ⟨x, rfl⟩
  have hopen : ∀ U ∈ P, IsOpen[cofiniteAtPoint x₀] U := by
    intro U hU
    rw [hP] at hU
    rcases hU with ⟨x, hx, rfl⟩ | ⟨x, rfl⟩
    · exact cof_isOpen_singleton hx
    · exact cof_isOpen_compl_singleton x₀ x
  refine (@isSubbase_iff X (cofiniteAtPoint x₀) _).2 ⟨hopen, ?_, ?_⟩
  · apply le_antisymm (le_generateFrom hopen)
    intro U hU
    rcases (isOpen_cofiniteAtPoint_iff x₀ U).1 hU with h | h
    · -- `U` is the union of the singletons `{x}`, `x ∈ U`; each such `{x}` lies in `P`.
      have hU' : U = ⋃₀ {V : Set X | ∃ x ∈ U, V = {x}} := by
        ext y
        constructor
        · intro hy
          exact ⟨{y}, ⟨y, hy, rfl⟩, mem_singleton y⟩
        · rintro ⟨V, ⟨x, hx, rfl⟩, hy⟩
          rw [mem_singleton_iff.1 hy]
          exact hx
      rw [hU']
      refine @isOpen_sUnion X (TopologicalSpace.generateFrom P) _ ?_
      rintro V ⟨x, hxU, rfl⟩
      exact TopologicalSpace.isOpen_generateFrom_of_mem (hmem1 x fun e => h (by rw [← e]; exact hxU))
    · -- `U` is the intersection of the sets `X \ {x}`, `x ∈ Uᶜ`, a finite family.
      have hU' : U = ⋂₀ ((fun x : X => ({x}ᶜ : Set X)) '' Uᶜ) := by
        ext y
        constructor
        · intro hy
          rintro S ⟨x, hx, rfl⟩ hyx
          rw [mem_singleton_iff.1 hyx] at hy
          exact hx hy
        · intro hy
          by_contra hyU
          exact (hy {y}ᶜ ⟨y, hyU, rfl⟩) (mem_singleton y)
      rw [hU']
      refine @Set.Finite.isOpen_sInter X (TopologicalSpace.generateFrom P) _ (h.image _) ?_
      rintro S ⟨x, -, rfl⟩
      exact TopologicalSpace.isOpen_generateFrom_of_mem (hmem2 x)
  · refine eq_univ_of_forall fun x => ?_
    by_cases hx : x = x₀
    · obtain ⟨y, hy⟩ := exists_ne x₀
      refine ⟨{y}ᶜ, hmem2 y, ?_⟩
      rw [hx]
      intro h
      exact hy (mem_singleton_iff.1 h).symm
    · exact ⟨{x}, hmem1 x hx, mem_singleton x⟩

/-- Engelking 1.1.8. Closure of a finite set in the topology `cofiniteAtPoint x₀` is the set itself. -/
theorem cofiniteAtPoint_closure_of_finite (x₀ : X) [Infinite X] {A : Set X} (hA : A.Finite) :
    @closure X (cofiniteAtPoint x₀) A = A := by
  have hcl : @IsClosed X (cofiniteAtPoint x₀) A :=
    (@isOpen_compl_iff X A (cofiniteAtPoint x₀)).1
      ((isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inr (by rw [compl_compl]; exact hA)))
  exact @IsClosed.closure_eq X (cofiniteAtPoint x₀) A hcl

/-- Engelking 1.1.8. Closure of an infinite set in the topology `cofiniteAtPoint x₀` is the set
together with `x₀`. -/
theorem cofiniteAtPoint_closure_of_infinite (x₀ : X) [Infinite X] {A : Set X} (hA : A.Infinite) :
    @closure X (cofiniteAtPoint x₀) A = A ∪ {x₀} := by
  apply Set.Subset.antisymm
  · have hcl : @IsClosed X (cofiniteAtPoint x₀) (A ∪ {x₀}) := by
      refine (@isOpen_compl_iff X (A ∪ {x₀}) (cofiniteAtPoint x₀)).1
        ((isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl ?_))
      intro h
      exact h (Set.mem_union_right _ (mem_singleton x₀))
    exact @closure_minimal X (cofiniteAtPoint x₀) A (A ∪ {x₀}) subset_union_left hcl
  · have hx0 : x₀ ∈ @closure X (cofiniteAtPoint x₀) A := by
      refine (@mem_closure_iff X (cofiniteAtPoint x₀) x₀ A).2 ?_
      intro o ho hx
      rcases (isOpen_cofiniteAtPoint_iff x₀ o).1 ho with h | h
      · exact absurd hx h
      · by_contra hne
        exact hA (h.subset fun a ha hao => hne ⟨a, hao, ha⟩)
    exact Set.union_subset (@subset_closure X (cofiniteAtPoint x₀) A)
      (singleton_subset_iff.2 hx0)

/-- Engelking 1.1.8. Interior of a set with finite complement, in the topology
`cofiniteAtPoint x₀`, is the set itself. -/
theorem cofiniteAtPoint_interior_of_compl_finite (x₀ : X) [Infinite X] {A : Set X}
    (hA : Aᶜ.Finite) :
    @interior X (cofiniteAtPoint x₀) A = A := by
  have hopen : IsOpen[cofiniteAtPoint x₀] A := (isOpen_cofiniteAtPoint_iff x₀ A).2 (Or.inr hA)
  exact @IsOpen.interior_eq X (cofiniteAtPoint x₀) A hopen

/-- Engelking 1.1.8. Interior of a set with infinite complement, in the topology
`cofiniteAtPoint x₀`, is the set with `x₀` removed. -/
theorem cofiniteAtPoint_interior_of_compl_infinite (x₀ : X) [Infinite X] {A : Set X}
    (hA : Aᶜ.Infinite) :
    @interior X (cofiniteAtPoint x₀) A = A \ {x₀} := by
  have hW : IsOpen[cofiniteAtPoint x₀] (A \ {x₀}) :=
    (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl fun h => h.2 (mem_singleton x₀))
  apply Set.Subset.antisymm
  · intro x hx
    refine ⟨(@interior_subset X (cofiniteAtPoint x₀) A) hx, fun hxx => ?_⟩
    have hx0 : x₀ ∈ @interior X (cofiniteAtPoint x₀) A := (mem_singleton_iff.1 hxx) ▸ hx
    have hI : IsOpen[cofiniteAtPoint x₀] (@interior X (cofiniteAtPoint x₀) A) :=
      @isOpen_interior X (cofiniteAtPoint x₀) A
    rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 hI with h1 | h2
    · exact h1 hx0
    · exact hA (h2.subset (compl_subset_compl.2 (@interior_subset X (cofiniteAtPoint x₀) A)))
  · exact @interior_maximal X (cofiniteAtPoint x₀) A (A \ {x₀}) Set.sdiff_subset hW

/-- Engelking 1.1.8. In the topology `cofiniteAtPoint x₀`, any two infinite closed sets meet. -/
theorem cofiniteAtPoint_inter_nonempty_of_infinite_closed (x₀ : X) [Infinite X] {F G : Set X}
    (hF : @IsClosed X (cofiniteAtPoint x₀) F) (hG : @IsClosed X (cofiniteAtPoint x₀) G)
    (hFi : F.Infinite) (hGi : G.Infinite) :
    (F ∩ G).Nonempty := by
  have hx₀F : x₀ ∈ F := by
    have h2 : x₀ ∈ @closure X (cofiniteAtPoint x₀) F := by
      rw [cofiniteAtPoint_closure_of_infinite x₀ hFi]
      exact Set.mem_union_right _ (mem_singleton x₀)
    rwa [@IsClosed.closure_eq X (cofiniteAtPoint x₀) F hF] at h2
  have hx₀G : x₀ ∈ G := by
    have h2 : x₀ ∈ @closure X (cofiniteAtPoint x₀) G := by
      rw [cofiniteAtPoint_closure_of_infinite x₀ hGi]
      exact Set.mem_union_right _ (mem_singleton x₀)
    rwa [@IsClosed.closure_eq X (cofiniteAtPoint x₀) G hG] at h2
  exact ⟨x₀, hx₀F, hx₀G⟩

end Engelking

end I1_1_8

section I1_1_D_O1_O3_

open Set Topology

namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.O1'-O3'. The empty set is open. -/
theorem isOpen_empty_space : IsOpen (∅ : Set X) :=
  isOpen_empty

/-- Engelking 1.1.D.O1'-O3'. The whole space is open. -/
theorem isOpen_univ_space : IsOpen (univ : Set X) :=
  isOpen_univ

/-- Engelking 1.1.D.O1'-O3'. The intersection of two open sets is open. -/
theorem isOpen_inter_of_isOpen {U V : Set X} (hU : IsOpen U) (hV : IsOpen V) :
    IsOpen (U ∩ V) :=
  hU.inter hV

/-- Engelking 1.1.D.O1'-O3'. The union of any indexed family of open sets is open. -/
theorem isOpen_iUnion_of_isOpen {ι : Type*} (U : ι → Set X) (h : ∀ i, IsOpen (U i)) :
    IsOpen (⋃ i, U i) :=
  isOpen_iUnion h

end Engelking

end I1_1_D_O1_O3_

section I1_1_9

open Set Topology
namespace Engelking

/-- Engelking 1.1.9. The natural topology on the real line, described by the open sets
`naturalOpens`: a set is open when each of its points has a symmetric open interval around it
contained in the set. -/
-- LOCAL DEF: the family of sets in Example 1.1.9 (the natural topology on ℝ), not in the glossary.
def naturalOpens : Set (Set ℝ) :=
  {U | ∀ x ∈ U, ∃ ε > 0, Ioo (x - ε) (x + ε) ⊆ U}

/-- Unfolding of membership in `naturalOpens`. -/
theorem mem_naturalOpens_iff {U : Set ℝ} :
    U ∈ naturalOpens ↔ ∀ x ∈ U, ∃ ε > 0, Ioo (x - ε) (x + ε) ⊆ U :=
  Iff.rfl

/-- Every open interval `(a, b)` is in `naturalOpens`: around each of its points, the largest
symmetric interval that still fits inside `(a, b)` works. -/
theorem Ioo_mem_naturalOpens (a b : ℝ) : Ioo a b ∈ naturalOpens := by
  refine mem_naturalOpens_iff.2 fun x hx => ?_
  have h1 : 0 < x - a := by linarith [hx.1]
  have h2 : 0 < b - x := by linarith [hx.2]
  refine ⟨min (x - a) (b - x), lt_min h1 h2, fun z hz => ⟨?_, ?_⟩⟩
  · linarith [hz.1, min_le_left (x - a) (b - x)]
  · linarith [hz.2, min_le_right (x - a) (b - x)]

/-- The complement of a point is in `naturalOpens`: a point `z ≠ y` is separated from `y` by the
interval of radius `|z - y|` around `z`. -/
theorem compl_singleton_mem_naturalOpens (y : ℝ) : ({y}ᶜ : Set ℝ) ∈ naturalOpens := by
  refine mem_naturalOpens_iff.2 fun z hz => ?_
  have hz' : z ≠ y := hz
  have hpos : 0 < |z - y| := abs_pos.2 (sub_ne_zero.2 hz')
  refine ⟨|z - y|, hpos, fun w hw => ?_⟩
  have hwy : w ≠ y := by
    intro h
    rw [h] at hw
    rcases abs_cases (z - y) with ⟨h1, _⟩ | ⟨h1, _⟩ <;> linarith [hw.1, hw.2]
  exact hwy

/-- Engelking 1.1.9. The natural family of open sets on the real line contains the empty set
and the whole line, is closed under binary intersections, and is closed under arbitrary unions
(axioms (O1)–(O3)). -/
theorem naturalOpens_O1_O3 :
    (∅ ∈ naturalOpens) ∧ (univ ∈ naturalOpens) ∧
      (∀ U ∈ naturalOpens, ∀ V ∈ naturalOpens, U ∩ V ∈ naturalOpens) ∧
      (∀ 𝒰 : Set (Set ℝ), 𝒰 ⊆ naturalOpens → ⋃₀ 𝒰 ∈ naturalOpens) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · refine mem_naturalOpens_iff.2 fun x hx => ?_
    simp at hx
  · refine mem_naturalOpens_iff.2 fun x _ => ⟨1, one_pos, fun y _ => mem_univ y⟩
  · intro U hU V hV
    refine mem_naturalOpens_iff.2 fun x hx => ?_
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 hU x hx.1
    obtain ⟨δ, hδ, hsub'⟩ := mem_naturalOpens_iff.1 hV x hx.2
    have h1 : min ε δ ≤ ε := min_le_left _ _
    have h2 : min ε δ ≤ δ := min_le_right _ _
    refine ⟨min ε δ, lt_min hε hδ, fun y hy => ⟨?_, ?_⟩⟩
    · exact hsub ⟨by linarith [hy.1], by linarith [hy.2]⟩
    · exact hsub' ⟨by linarith [hy.1], by linarith [hy.2]⟩
  · intro 𝒰 h𝒰
    refine mem_naturalOpens_iff.2 fun x hx => ?_
    obtain ⟨U, hU𝒰, hxU⟩ := hx
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 (h𝒰 hU𝒰) x hxU
    exact ⟨ε, hε, fun y hy => ⟨U, hU𝒰, hsub hy⟩⟩

/-- Engelking 1.1.9. Hypothesis shape used below: `T` is a topology on `ℝ` whose open sets are exactly
the members of `naturalOpens`, i.e. `T` is the space `(R, 𝒪)` of the book. -/
def IsNaturalTopology (T : TopologicalSpace ℝ) : Prop :=
  ∀ U : Set ℝ, IsOpen[T] U ↔ U ∈ naturalOpens

/-- Engelking 1.1.9. In the space `(R, 𝒪)`, a set is closed if and only if, whenever a sequence of
its points converges to a real number, that limit belongs to the set. -/
theorem isClosed_natural_iff_seq_limit_mem (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T)
    (A : Set ℝ) :
    IsClosed[T] A ↔
      ∀ (u : ℕ → ℝ) (y : ℝ), (∀ n, u n ∈ A) →
        Filter.Tendsto u Filter.atTop (@nhds ℝ T y) → y ∈ A := by
  let := T
  rw [← isOpen_compl_iff]
  constructor
  · intro hO u y hu hlim
    by_contra hy
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 ((hT _).1 hO) y hy
    have hnhds : Ioo (y - ε) (y + ε) ∈ 𝓝 y :=
      IsOpen.mem_nhds ((hT _).2 (Ioo_mem_naturalOpens _ _)) ⟨by linarith, by linarith⟩
    obtain ⟨n, hn⟩ := (hlim.eventually (Filter.eventually_mem_set.2 hnhds)).exists
    exact (hsub hn) (hu n)
  · intro hseq
    refine (hT _).2 (mem_naturalOpens_iff.2 fun x hx => ?_)
    by_contra hno
    have h : ∀ n : ℕ, ∃ z ∈ A, z ∈ Ioo (x - 1 / ((n : ℝ) + 1)) (x + 1 / ((n : ℝ) + 1)) := by
      intro n
      have hpos : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
      by_contra hc
      apply hno
      refine ⟨1 / ((n : ℝ) + 1), hpos, fun z hz => ?_⟩
      by_contra hzA
      exact hc ⟨z, by simpa using hzA, hz⟩
    choose u huA hu using h
    have hlim : Filter.Tendsto u Filter.atTop (𝓝 x) := by
      refine tendsto_nhds.2 fun s hs hxs => ?_
      obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 ((hT s).1 hs) x hxs
      obtain ⟨N, hN⟩ := exists_nat_one_div_lt hε
      refine Filter.eventually_atTop.2 ⟨N, fun n hn => hsub ⟨?_, ?_⟩⟩
      · have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by
            have : (N : ℝ) ≤ n := by exact_mod_cast hn
            linarith)
        linarith [(hu n).1]
      · have hle : 1 / ((n : ℝ) + 1) ≤ 1 / ((N : ℝ) + 1) :=
          one_div_le_one_div_of_le (by positivity) (by
            have : (N : ℝ) ≤ n := by exact_mod_cast hn
            linarith)
        linarith [(hu n).2]
    exact hx (hseq u x huA hlim)

/-- Engelking 1.1.9. The open intervals with rational end-points. -/
-- LOCAL DEF: the family of open intervals with rational end-points in Example 1.1.9.
def rationalIntervals : Set (Set ℝ) :=
  {I | ∃ a b : ℚ, I = Ioo (a : ℝ) (b : ℝ)}

/-- The family of open intervals with rational end-points is countable. -/
theorem rationalIntervals_countable : rationalIntervals.Countable := by
  have h : rationalIntervals = Set.range (fun p : ℚ × ℚ => Ioo (p.1 : ℝ) (p.2 : ℝ)) := by
    ext I
    constructor
    · rintro ⟨a, b, rfl⟩
      exact ⟨(a, b), rfl⟩
    · rintro ⟨p, rfl⟩
      exact ⟨p.1, p.2, rfl⟩
  rw [h]
  exact Set.countable_range _

/-- Engelking 1.1.9. The family of open intervals with rational end-points is a base for `(R, 𝒪)`. -/
theorem rationalIntervals_isBase (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @IsBase ℝ T rationalIntervals := by
  let := T
  rw [isBase_iff_forall_isNbhd]
  refine ⟨?_, ?_⟩
  · rintro U ⟨a, b, rfl⟩
    exact (hT _).2 (Ioo_mem_naturalOpens _ _)
  · intro x V hV
    obtain ⟨hVo, hxV⟩ := hV
    obtain ⟨ε, hε, hsub⟩ := mem_naturalOpens_iff.1 ((hT V).1 hVo) x hxV
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show x - ε < x by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show x < x + ε by linarith)
    exact ⟨Ioo (a : ℝ) (b : ℝ), ⟨a, b, rfl⟩, ⟨ha2, hb1⟩,
      fun z hz => hsub ⟨by linarith [hz.1], by linarith [hz.2]⟩⟩

/-- Engelking 1.1.9. Among all bases of `(R, 𝒪)`, the family of open intervals with rational
end-points has the least possible cardinality, so its cardinality equals the weight. -/
theorem rationalIntervals_minimal (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @IsBase ℝ T rationalIntervals ∧
      ∀ B : Set (Set ℝ), @IsBase ℝ T B → Cardinal.mk rationalIntervals ≤ Cardinal.mk B := by
  refine ⟨rationalIntervals_isBase T hT, fun B hB => ?_⟩
  let := T
  -- A base is infinite: if it were finite, the points of `ℝ` would inject into its finitely many
  -- subfamilies, since points `x ≠ y` are separated by a basic set missing `y`.
  have hinf : B.Infinite := by
    intro hfin
    let g : ℝ → Set (Set ℝ) := fun x => {W | W ∈ B ∧ x ∈ W}
    have hinj : Function.Injective g := by
      intro x y hxy
      by_contra hne
      obtain ⟨U, hUB, hxU, hUsub⟩ :=
        (isBase_iff_forall_isNbhd.1 hB).2 x {y}ᶜ ⟨(hT _).2 (compl_singleton_mem_naturalOpens y), hne⟩
      have hU : U ∈ g y := hxy ▸ ⟨hUB, hxU⟩
      exact hUsub hU.2 rfl
    have hmem : ∀ x, g x ∈ 𝒫 B := fun x W hW => hW.1
    exact (Set.infinite_of_injective_forall_mem hinj hmem) hfin.powerset
  have := hinf.to_subtype
  exact (Cardinal.mk_le_aleph0_iff.2 rationalIntervals_countable.to_subtype).trans
    (Cardinal.aleph0_le_mk B)

/-- Engelking 1.1.9. The cardinality of that base is the weight of `(R, 𝒪)`. -/
theorem rationalIntervals_card_eq_weight (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    Cardinal.mk rationalIntervals = @weight ℝ T := by
  let := T
  apply le_antisymm
  · obtain ⟨B, hB, hmk⟩ := exists_isBase_mk_eq_weight (X := ℝ)
    rw [← hmk]
    exact (rationalIntervals_minimal T hT).2 B hB
  · exact weight_le_mk (rationalIntervals_isBase T hT)

/-- Engelking 1.1.9. `(R, 𝒪)` is second-countable. -/
theorem natural_secondCountable (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @SecondCountable ℝ T := by
  unfold SecondCountable
  exact (le_of_eq (rationalIntervals_card_eq_weight T hT).symm).trans
    (Cardinal.mk_le_aleph0_iff.2 rationalIntervals_countable.to_subtype)

/-- Engelking 1.1.9. `(R, 𝒪)` is first-countable. -/
theorem natural_firstCountable (T : TopologicalSpace ℝ) (hT : IsNaturalTopology T) :
    @FirstCountable ℝ T := by
  let := T
  have : SecondCountableTopology ℝ := secondCountable_iff.1 (natural_secondCountable T hT)
  exact firstCountable_iff.2 inferInstance

end Engelking

end I1_1_9

section I1_1_D_B1_B2

open Set Topology
namespace Engelking

/-- Engelking 1.1.D.B1-B2 (B1): in a base, any point lying in the intersection of two members
has a member of the base containing it and contained in that intersection. -/
theorem IsBase.exists_mem_subset_inter {X : Type*} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) {U₁ U₂ : Set X} (h₁ : U₁ ∈ B) (h₂ : U₂ ∈ B) {x : X} (hx : x ∈ U₁ ∩ U₂) :
    ∃ U ∈ B, x ∈ U ∧ U ⊆ U₁ ∩ U₂ := by
  -- `U₁ ∩ U₂` is open, so it is a union of members of `B`; one of them contains `x`.
  unfold IsBase at hB
  obtain ⟨hopen, h⟩ := hB
  have hV : IsOpen (U₁ ∩ U₂) := (hopen U₁ h₁).inter (hopen U₂ h₂)
  obtain ⟨A, hAB, heq⟩ := h (U₁ ∩ U₂) hV ⟨x, hx⟩
  have hxA : x ∈ ⋃₀ A := by rw [← heq]; exact hx
  obtain ⟨U, hUA, hxU⟩ := hxA
  refine ⟨U, hAB hUA, hxU, ?_⟩
  rw [heq]
  exact subset_sUnion_of_mem hUA

/-- Engelking 1.1.D.B1-B2 (B2): every point of the space lies in some member of a base. -/
theorem IsBase.exists_mem_contains {X : Type*} [TopologicalSpace X] {B : Set (Set X)}
    (hB : IsBase B) (x : X) : ∃ U ∈ B, x ∈ U := by
  -- The whole space is open, so it is a union of members of `B`; one of them contains `x`.
  unfold IsBase at hB
  obtain ⟨hopen, h⟩ := hB
  obtain ⟨A, hAB, heq⟩ := h univ isOpen_univ ⟨x, mem_univ x⟩
  have hxA : x ∈ ⋃₀ A := by rw [← heq]; exact mem_univ x
  obtain ⟨U, hUA, hxU⟩ := hxA
  exact ⟨U, hAB hUA, hxU⟩

end Engelking

end I1_1_D_B1_B2

section I1_1_D_BP1_BP3

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.BP1-BP3. (BP1) In a neighbourhood system, each `B x` is non-empty and each of
its members contains `x`. -/
theorem isNbhdSystem_BP1 {B : X → Set (Set X)} (hB : IsNbhdSystem B) (x : X) :
    (B x).Nonempty ∧ ∀ U ∈ B x, x ∈ U := by
  -- Glossary bridge: `IsNbhdSystem.BP1`.
  exact hB.BP1 x

/-- Engelking 1.1.D.BP1-BP3. (BP2) In a neighbourhood system, if `x ∈ U` and `U ∈ B y`, then some
member of `B x` is contained in `U`. -/
theorem isNbhdSystem_BP2 {B : X → Set (Set X)} (hB : IsNbhdSystem B) {x y : X} {U : Set X}
    (hxU : x ∈ U) (hU : U ∈ B y) : ∃ V ∈ B x, V ⊆ U := by
  -- Glossary bridge: `IsNbhdSystem.BP2`.
  exact hB.BP2 hxU hU

/-- Engelking 1.1.D.BP1-BP3. (BP3) In a neighbourhood system, any two members of `B x` have a
common refinement in `B x`: some member of `B x` is contained in their intersection. -/
theorem isNbhdSystem_BP3 {B : X → Set (Set X)} (hB : IsNbhdSystem B) {x : X} {U₁ U₂ : Set X}
    (h₁ : U₁ ∈ B x) (h₂ : U₂ ∈ B x) : ∃ U ∈ B x, U ⊆ U₁ ∩ U₂ := by
  -- Glossary bridge: `IsNbhdSystem.BP3`.
  exact hB.BP3 h₁ h₂

end Engelking

end I1_1_D_BP1_BP3

section I1_1_D_C1_C3

open Set Topology

namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.C1-C3. The whole space is a closed set. -/
theorem closed_univ_mem : IsClosed (univ : Set X) := by
  -- The complement of the whole space is empty, which is open by (O1).
  rw [← isOpen_compl_iff, compl_univ]
  exact isOpen_empty_space

/-- Engelking 1.1.D.C1-C3. The empty set is a closed set. -/
theorem closed_empty_mem : IsClosed (∅ : Set X) := by
  -- The complement of the empty set is the whole space, which is open by (O1).
  rw [← isOpen_compl_iff, compl_empty]
  exact isOpen_univ_space

/-- Engelking 1.1.D.C1-C3. The union of two closed sets is closed. -/
theorem closed_union_mem {F₁ F₂ : Set X} (h₁ : IsClosed F₁) (h₂ : IsClosed F₂) :
    IsClosed (F₁ ∪ F₂) := by
  -- The complement of the union is the intersection of the complements, open by (O2).
  rw [← isOpen_compl_iff, compl_union]
  exact isOpen_inter_of_isOpen (isOpen_compl_iff.2 h₁) (isOpen_compl_iff.2 h₂)

/-- Engelking 1.1.D.C1-C3. The intersection of any family of closed sets is closed. -/
theorem closed_sInter_mem (𝒜 : Set (Set X)) (h𝒜 : ∀ A ∈ 𝒜, IsClosed A) :
    IsClosed (⋂₀ 𝒜) := by
  -- By De Morgan, the complement of the intersection is the union of the complements,
  -- which is open by (O3) since each complement is open.
  rw [← isOpen_compl_iff, compl_sInter]
  refine isOpen_sUnion ?_
  rintro _ ⟨A, hA, rfl⟩
  exact isOpen_compl_iff.2 (h𝒜 A hA)

end Engelking

end I1_1_D_C1_C3

section I1_1_D_C1_C3_

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.C1'-C3'.
The whole space is a closed set. -/
theorem isClosed_univ_space : IsClosed (univ : Set X) := by
  -- The complement is empty, which is open by (O1).
  exact isClosed_univ

/-- Engelking 1.1.D.C1'-C3'.
The empty set is a closed set. -/
theorem isClosed_empty_space : IsClosed (∅ : Set X) := by
  -- The complement is the whole space, which is open by (O1).
  exact isClosed_empty

/-- Engelking 1.1.D.C1'-C3'.
The union of two closed sets is closed. -/
theorem isClosed_union_of_isClosed {A B : Set X} (hA : IsClosed A) (hB : IsClosed B) :
    IsClosed (A ∪ B) := by
  -- The complement of the union is the intersection of the complements, open by (O2).
  exact hA.union hB

/-- Engelking 1.1.D.C1'-C3'.
The intersection of an indexed family of closed sets is closed. -/
theorem isClosed_iInter_of_isClosed {ι : Type*} (A : ι → Set X) (h : ∀ i, IsClosed (A i)) :
    IsClosed (⋂ i, A i) := by
  -- The complement is the union of the complements, open by (O3).
  exact isClosed_iInter h

/-- Engelking 1.1.D.C1'-C3'.
The intersection of an unindexed family of closed sets (a family of sets) is closed. -/
theorem isClosed_sInter_of_isClosed (𝓕 : Set (Set X)) (h : ∀ A ∈ 𝓕, IsClosed A) :
    IsClosed (⋂₀ 𝓕) := by
  -- By De Morgan, the complement is the union of the complements, open by (O3).
  exact isClosed_sInter h

end Engelking

end I1_1_D_C1_C3_

section I1_1_D_base_at_point_facts

open Set Topology

universe u

namespace Engelking

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.base-at-point-facts. The members of a base that contain a fixed point
form a base at that point. -/
theorem isBaseAt_setOf_mem_and_mem_of_isBase {B : Set (Set X)} (hB : IsBase B) (x : X) :
    IsBaseAt x {U | U ∈ B ∧ x ∈ U} := by
  -- Neighbourhoods of `x` are open and contain `x`; a member of `B` inside such a
  -- neighbourhood contains `x` automatically, so it is in the family.
  rw [isBase_iff_forall_isNbhd] at hB
  refine ⟨fun U hU => ⟨hB.1 U hU.1, hU.2⟩, fun V hV => ?_⟩
  obtain ⟨U, hU, hxU, hUV⟩ := hB.2 x V hV
  exact ⟨U, ⟨hU, hxU⟩, hxU, hUV⟩

/-- Engelking 1.1.D.base-at-point-facts. If a base at each point is chosen, the union of
all the chosen families is a base for the space. -/
theorem isBase_iUnion_of_forall_isBaseAt {B : X → Set (Set X)} (h : ∀ x, IsBaseAt x (B x)) :
    IsBase (⋃ x, B x) := by
  -- Check the neighbourhood characterisation of a base: every member is open (it lies in
  -- some `B y`, a neighbourhood of `y`), and every neighbourhood of `x` contains a member
  -- of the chosen base at `x`, which is in the union.
  rw [isBase_iff_forall_isNbhd]
  refine ⟨fun U hU => ?_, fun x V hV => ?_⟩
  · obtain ⟨y, hy⟩ := mem_iUnion.1 hU
    exact ((h y).1 U hy).1
  · obtain ⟨U, hU, hxU, hUV⟩ := (h x).2 V hV
    exact ⟨U, mem_iUnion.2 ⟨x, hU⟩, hxU, hUV⟩

end Engelking

end I1_1_D_base_at_point_facts

section I1_1_D_base_characterization

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.base-characterization. A family of subsets of a space is a base exactly when
its members are open and every neighbourhood of every point contains a member of the family that
contains that point. -/
theorem isBase_iff_subset_and_forall_isNbhd {B : Set (Set X)} :
    IsBase B ↔ B ⊆ {U : Set X | IsOpen U} ∧
      ∀ (x : X) (V : Set X), IsNbhd x V → ∃ U ∈ B, x ∈ U ∧ U ⊆ V := by
  -- Membership in `{U | IsOpen U}` is definitionally `IsOpen U`, so the subset clause is
  -- the same as "every member of `B` is open", which is the glossary's characterization.
  rw [isBase_iff_forall_isNbhd]
  exact Iff.rfl

end Engelking

end I1_1_D_base_characterization

section I1_1_D_closed_iff_closure

open Set Topology

namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.closed-iff-closure. A set is closed exactly when it equals its own closure. -/
theorem isClosed_iff_closure_eq {A : Set X} :
    IsClosed A ↔ closure A = A :=
  -- The book calls this obvious: a set is closed iff it contains its closure,
  -- and Mathlib packages exactly this equivalence as `closure_eq_iff_isClosed`.
  closure_eq_iff_isClosed.symm

end Engelking

end I1_1_D_closed_iff_closure

section I1_1_D_closed_in_I

open Set Topology
namespace Engelking

/-- Engelking 1.1.D.closed-in-I. A subset of the unit interval `I` is closed in `I` exactly when,
viewed as a subset of the real line, it is closed in `ℝ`. -/
theorem isClosed_iff_isClosed_image_val_real (A : Set unitInterval) :
    IsClosed A ↔ IsClosed (Subtype.val '' A : Set ℝ) := by
  -- The inclusion `I ↪ ℝ` is a closed embedding, since `I = [0,1]` is closed in `ℝ`.
  -- A closed embedding carries closed sets exactly to closed sets of its image.
  have hemb : IsClosedEmbedding (Subtype.val : unitInterval → ℝ) :=
    isClosed_Icc.isClosedEmbedding_subtypeVal
  exact hemb.isClosed_iff_image_isClosed

end Engelking

end I1_1_D_closed_in_I

section I1_1_D_closed_in_R_sequences

open Set Topology

namespace Engelking

/-- Engelking 1.1.D.closed-in-R-sequences. A set `A` of reals is closed if and only if every
convergent sequence of points of `A` has its limit in `A`. -/
theorem isClosed_iff_forall_tendsto_mem_real (A : Set ℝ) :
    IsClosed A ↔
      ∀ (x : ℕ → ℝ) (p : ℝ), (∀ n, x n ∈ A) → Filter.Tendsto x Filter.atTop (𝓝 p) → p ∈ A := by
  constructor
  · -- If `A` is closed, the limit of a convergent sequence in `A` cannot lie outside `A`:
    -- eventually the terms lie in `A`, and a closed set contains such limits.
    intro hA x p hxA hlim
    exact hA.mem_of_tendsto hlim (Filter.Eventually.of_forall hxA)
  · -- Conversely, a point of the closure of `A` is the limit of a sequence in `A`
    -- (ℝ is first countable), so the hypothesis puts it in `A`.
    intro h
    rw [← closure_subset_iff_isClosed]
    intro p hp
    obtain ⟨x, hxA, hlim⟩ := mem_closure_iff_seq_limit.mp hp
    exact h x p hxA hlim

end Engelking

end I1_1_D_closed_in_R_sequences

section I1_1_D_closure

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.closure. The family of closed sets containing a given set `A` is non-empty,
since the whole space is closed. -/
theorem closedSupersets_nonempty (A : Set X) :
    {F : Set X | IsClosed F ∧ A ⊆ F}.Nonempty :=
  ⟨univ, closed_univ_mem, A.subset_univ⟩

/-- Engelking 1.1.D.closure. The intersection of all closed supersets of `A` is closed. -/
theorem isClosed_sInter_closedSupersets (A : Set X) :
    IsClosed (⋂₀ {F : Set X | IsClosed F ∧ A ⊆ F}) :=
  -- Each member of the family is closed, so the intersection is closed by the earlier closed-set lemma.
  closed_sInter_mem _ fun _ hF => hF.1

/-- Engelking 1.1.D.closure. The closure of `A` is the intersection of all closed sets containing `A`. -/
theorem closure_eq_sInter_closedSupersets (A : Set X) :
    closure A = ⋂₀ {F : Set X | IsClosed F ∧ A ⊆ F} := by
  apply Set.Subset.antisymm
  · -- `closure A` lies in every closed superset of `A`.
    exact subset_sInter fun F hF => closure_minimal hF.2 hF.1
  · -- `closure A` itself is a closed superset of `A`, so the intersection lies inside it.
    exact sInter_subset_of_mem ⟨isClosed_closure, subset_closure⟩

/-- Engelking 1.1.D.closure. The closure of any set is a closed set. -/
theorem isClosed_closure_of_closedSupersets (A : Set X) :
    IsClosed (closure A) := by
  rw [closure_eq_sInter_closedSupersets]
  exact isClosed_sInter_closedSupersets A

/-- Engelking 1.1.D.closure. Every set is contained in its closure. -/
theorem subset_closure_of_closedSupersets (A : Set X) :
    A ⊆ closure A := by
  rw [closure_eq_sInter_closedSupersets]
  exact subset_sInter fun _ hF => hF.2

/-- Engelking 1.1.D.closure. The closure of `A` is contained in every closed set that contains `A`,
so it is the smallest closed set containing `A`. -/
theorem closure_subset_of_isClosed {A F : Set X} (hF : IsClosed F) (hAF : A ⊆ F) :
    closure A ⊆ F := by
  rw [closure_eq_sInter_closedSupersets]
  exact sInter_subset_of_mem ⟨hF, hAF⟩

end Engelking

end I1_1_D_closure

section I1_1_D_closure_monotone

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.closure-monotone. Taking closures preserves inclusion: if `A ⊆ B`
then the closure of `A` is contained in the closure of `B`. -/
theorem closure_monotone_of_subset {A B : Set X} (h : A ⊆ B) :
    closure A ⊆ closure B :=
  -- Closure is monotone in the Mathlib order on sets, so this is immediate.
  closure_mono h

end Engelking

end I1_1_D_closure_monotone

section I1_1_D_discrete_finest

open Set Topology

namespace Engelking

variable {X : Type*}

/-- Engelking 1.1.D.discrete-finest. The discrete topology (every subset open) is finer than
any topology on the same set. -/
theorem discrete_finer_any (D O : TopologicalSpace X) (hD : ∀ U : Set X, IsOpen[D] U) :
    Finer D O :=
  -- Every set is D-open, so in particular every O-open set is D-open.
  fun U _ => hD U

/-- Engelking 1.1.D.discrete-finest. Any topology that is finer than every topology on the set
makes every subset open, so the finest topology is the discrete one (uniqueness in "the finest"). -/
theorem isOpen_of_finer_than_all (O : TopologicalSpace X)
    (hO : ∀ T : TopologicalSpace X, Finer O T) (U : Set X) : IsOpen[O] U :=
  -- Apply the hypothesis to the discrete topology `⊥`, in which every set is open.
  hO ⊥ U (Engelking.isOpen_bot U)

end Engelking

end I1_1_D_discrete_finest

section I1_1_D_discrete_finite_locally_finite

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.discrete-finite-locally-finite. Every discrete indexed family of subsets of `X`
is locally finite. -/
theorem locallyFiniteFamily_of_discreteFamily {S : Type*} {A : S → Set X}
    (h : DiscreteFamily A) : LocallyFiniteFamily A := by
  -- Each point has a neighbourhood meeting at most one `A s`, so in particular it meets
  -- only finitely many.
  intro x
  obtain ⟨U, hU, hs⟩ := h x
  exact ⟨U, hU, hs.finite⟩

/-- Engelking 1.1.D.discrete-finite-locally-finite. Every indexed family of subsets of `X` indexed
by a finite type is locally finite. -/
theorem locallyFiniteFamily_of_finiteIndex {S : Type*} [Finite S] (A : S → Set X) :
    LocallyFiniteFamily A := by
  -- The whole space is a neighbourhood of every point, and only finitely many indices exist.
  intro x
  exact ⟨univ, ⟨isOpen_univ, mem_univ x⟩, Set.toFinite _⟩

end Engelking

end I1_1_D_discrete_finite_locally_finite

section I1_1_D_finite_additivity

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.D.finite-additivity. The closure of a union of two sets is the union of
their closures. -/
theorem closure_union_of_two (A B : Set X) :
    closure (A ∪ B) = closure A ∪ closure B :=
  -- The closure of a union of two sets is the union of their closures.
  closure_union

/-- Engelking 1.1.D.finite-additivity. The closure of a finite indexed union is the union of
the closures of the sets, with the index set given as a finset. -/
theorem closure_biUnion_of_finset {ι : Type*} (s : Finset ι) (A : ι → Set X) :
    closure (⋃ i ∈ s, A i) = ⋃ i ∈ s, closure (A i) :=
  -- Finite additivity over a finset, by induction on the finset (Mathlib's lemma).
  Finset.closure_biUnion s A

end Engelking

end I1_1_D_finite_additivity

section I1_1_D_finite_intersections

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.D.finite-intersections. An intersection of finitely many open sets, indexed by a
finite type, is open. -/
theorem isOpen_iInter_of_finite_family {X : Type u} [TopologicalSpace X] {ι : Type*} [Finite ι]
    {U : ι → Set X} (hU : ∀ i, IsOpen (U i)) : IsOpen (⋂ i, U i) := by
  -- Axiom (O2) gives closure under binary intersections; induction on the finite index set
  -- is packaged in Mathlib.
  exact isOpen_iInter_of_finite hU

/-- Engelking 1.1.D.finite-intersections. An intersection of a finite, unindexed family of open
sets is open. -/
theorem isOpen_sInter_of_finite_family {X : Type u} [TopologicalSpace X] {𝓕 : Set (Set X)}
    (h𝓕 : 𝓕.Finite) (hopen : ∀ A ∈ 𝓕, IsOpen A) : IsOpen (⋂₀ 𝓕) :=
  h𝓕.isOpen_sInter hopen

end Engelking

end I1_1_D_finite_intersections

section I1_1_D_finite_m_base_subset

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.1.D.finite-m-base-subset. Where the weight is a finite cardinal `m`, a base of
minimal size (cardinality equal to the weight) is contained in every base of the space. This is
the finite case of the argument for 1.1.15. -/
theorem base_subset_of_card_eq_weight_of_weight_le_natCast {X : Type u} [TopologicalSpace X]
    {m : ℕ} (hw : weight X ≤ (m : Cardinal.{u})) {B₁ B : Set (Set X)}
    (hB₁ : IsBase B₁) (hB : IsBase B) (hcard : Cardinal.mk B₁ = weight X) :
    B₁ ⊆ B := by
  -- The minimal base is finite, since its size is the weight, which is at most `m`.
  have hwfin : Cardinal.mk B₁ < Cardinal.aleph0 := by
    rw [hcard]
    exact lt_of_le_of_lt hw Cardinal.natCast_lt_aleph0
  have hB₁fin : B₁.Finite := Cardinal.lt_aleph0_iff_set_finite.1 hwfin
  intro U hU
  -- Step A: some point of `U` is covered by no other member of `B₁` lying inside `U`.
  have hA : ∃ x ∈ U, ∀ W ∈ B₁, x ∈ W → W ⊆ U → W = U := by
    by_contra hcon
    push Not at hcon
    -- Otherwise `B₁ \ {U}` is still a base, which is too small to be minimal.
    have hbase : IsBase (B₁ \ {U} : Set (Set X)) := by
      rw [isBase_iff_forall_isNbhd]
      refine ⟨fun W hW => (isBase_iff_forall_isNbhd.1 hB₁).1 W hW.1, ?_⟩
      rintro x V ⟨hV, hxV⟩
      obtain ⟨W, hW, hxW, hWV⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V ⟨hV, hxV⟩
      by_cases hWU : W = U
      · rw [hWU] at hxW hWV
        obtain ⟨W', hW'B, hxW', hW'U, hne⟩ := hcon x hxW
        exact ⟨W', ⟨hW'B, hne⟩, hxW', hW'U.trans hWV⟩
      · exact ⟨W, ⟨hW, hWU⟩, hxW, hWV⟩
    have hlt : Cardinal.mk ↥(B₁ \ {U} : Set (Set X)) < Cardinal.mk ↥B₁ := by
      have hd : (B₁ \ {U} : Set (Set X)).Finite := hB₁fin.subset sdiff_subset
      have : Finite ↥B₁ := hB₁fin.to_subtype
      have : Finite ↥(B₁ \ {U} : Set (Set X)) := hd.to_subtype
      rw [← Nat.cast_card, ← Nat.cast_card, Nat.card_coe_set_eq, Nat.card_coe_set_eq]
      exact_mod_cast Set.ncard_sdiff_singleton_lt_of_mem hU hB₁fin
    have hle := weight_le_mk hbase
    rw [hcard] at hlt
    exact absurd hle (not_le.2 hlt)
  obtain ⟨x, hxU, hx⟩ := hA
  have hUopen : IsOpen U := (isBase_iff_forall_isNbhd.1 hB₁).1 U hU
  obtain ⟨V, hVB, hxV, hVU⟩ := (isBase_iff_forall_isNbhd.1 hB).2 x U ⟨hUopen, hxU⟩
  have hVopen : IsOpen V := (isBase_iff_forall_isNbhd.1 hB).1 V hVB
  obtain ⟨W, hWB₁, hxW, hWV⟩ := (isBase_iff_forall_isNbhd.1 hB₁).2 x V ⟨hVopen, hxV⟩
  have hWU : W = U := hx W hWB₁ hxW (hWV.trans hVU)
  rw [hWU] at hWV
  have hVeq : V = U := Subset.antisymm hVU hWV
  rw [← hVeq]
  exact hVB

end Engelking

end I1_1_D_finite_m_base_subset

section I1_1_D_incomparable_topologies

open Set Topology

namespace Engelking

variable {X : Type*}

/-- Engelking 1.1.D.incomparable-topologies. For an infinite set `X` and two distinct points
`x₀`, `x₀'`, the cofinite-at-a-point topologies determined by `x₀` and by `x₀'` are incomparable:
neither is finer than the other. -/
theorem incomparable_cofiniteAtPoint [Infinite X] {x₀ x₀' : X} (h : x₀ ≠ x₀') :
    Incomparable (cofiniteAtPoint x₀) (cofiniteAtPoint x₀') := by
  -- The one-point set `{x₀}` is open for the topology at `x₀'` (it avoids `x₀'`) but not
  -- for the topology at `x₀`, since its complement is infinite. Symmetrically for `{x₀'}`.
  rw [incomparable_iff, ← finer_iff_le, ← finer_iff_le]
  refine ⟨fun hF => ?_, fun hF => ?_⟩
  · have hO' : IsOpen[cofiniteAtPoint x₀'] {x₀} :=
      (isOpen_cofiniteAtPoint_iff x₀' _).2 (Or.inl (by simpa using h.symm))
    rcases (isOpen_cofiniteAtPoint_iff x₀ _).1 (hF {x₀} hO') with h1 | h2
    · exact h1 (Set.mem_singleton x₀)
    · exact Set.infinite_univ (by simpa using h2.union (Set.finite_singleton x₀))
  · have hO : IsOpen[cofiniteAtPoint x₀] {x₀'} :=
      (isOpen_cofiniteAtPoint_iff x₀ _).2 (Or.inl (by simpa using h))
    rcases (isOpen_cofiniteAtPoint_iff x₀' _).1 (hF {x₀'} hO) with h1 | h2
    · exact h1 (Set.mem_singleton x₀')
    · exact Set.infinite_univ (by simpa using h2.union (Set.finite_singleton x₀'))

end Engelking

end I1_1_D_incomparable_topologies

section I1_1_D_infinite_closed_intersect

open Set Topology
namespace Engelking

/-- Engelking 1.1.D.infinite-closed-intersect. In the space of Example 1.1.8 (an infinite set with
the cofinite-at-a-point topology), any two infinite closed sets have a common point. -/
theorem cofiniteAtPoint_infinite_closed_inter_nonempty {X : Type*} [Infinite X] (x₀ : X)
    {F G : Set X} (hF : IsClosed[cofiniteAtPoint x₀] F) (hG : IsClosed[cofiniteAtPoint x₀] G)
    (hFinf : F.Infinite) (hGinf : G.Infinite) : (F ∩ G).Nonempty := by
  -- An infinite closed set must contain `x₀`: its complement is open, so either `x₀` is not in
  -- the complement (i.e. `x₀ ∈ F`) or the complement is cofinite (i.e. `F` is finite).
  have key : ∀ {H : Set X}, IsClosed[cofiniteAtPoint x₀] H → H.Infinite → x₀ ∈ H := by
    intro H hH hHinf
    have hopen : IsOpen[cofiniteAtPoint x₀] Hᶜ := hH.isOpen_compl
    rw [isOpen_cofiniteAtPoint_iff, compl_compl] at hopen
    rcases hopen with h | h
    · exact not_not.mp h
    · exact absurd h hHinf
  exact ⟨x₀, key hF hFinf, key hG hGinf⟩

end Engelking

end I1_1_D_infinite_closed_intersect

section I1_1_D_open_iff_neighbourhoods

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.open-iff-neighbourhoods.
A set is open exactly when each of its points has a neighbourhood lying inside the set. -/
theorem isOpen_iff_forall_mem_exists_isNbhd_subset {V : Set X} :
    IsOpen V ↔ ∀ x ∈ V, ∃ U : Set X, IsNbhd x U ∧ U ⊆ V := by
  constructor
  · -- If V is open, it is its own neighbourhood of each of its points.
    intro hV x hx
    exact ⟨V, ⟨hV, hx⟩, subset_rfl⟩
  · -- Conversely, V is the union of the chosen neighbourhoods, hence open.
    intro h
    choose! U hU hUV using h
    have hEq : V = ⋃ x ∈ V, U x := by
      apply Subset.antisymm
      · intro x hx
        exact mem_biUnion hx (hU x hx).2
      · exact iUnion₂_subset fun x hx => hUV x hx
    rw [hEq]
    exact isOpen_biUnion fun x hx => (hU x hx).1

end Engelking

end I1_1_D_open_iff_neighbourhoods

section I1_1_D_open_iff_own_interior

open Set Topology
namespace Engelking

variable {X : Type*} [TopologicalSpace X]

/-- Engelking 1.1.D.open-iff-own-interior.
A set is open exactly when it coincides with its own interior. -/
theorem isOpen_iff_interior_eq {U : Set X} :
    IsOpen U ↔ interior U = U :=
  -- Mathlib packages this as `interior_eq_iff_isOpen`; we only need to flip the direction.
  interior_eq_iff_isOpen.symm

end Engelking

end I1_1_D_open_iff_own_interior

section I1_1_D_topologies_ordered

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.1.D.topologies-ordered. Inclusion of the families of open sets is reflexive
on topologies on `X`. -/
theorem topologies_subset_refl (O : TopologicalSpace X) :
    ∀ U : Set X, IsOpen[O] U → IsOpen[O] U := by
  -- Inclusion of open-set families is the identity relation: nothing to do.
  intro U hU
  exact hU

/-- Engelking 1.1.D.topologies-ordered. Inclusion of the families of open sets is transitive
on topologies on `X`. -/
theorem topologies_subset_trans {O₁ O₂ O₃ : TopologicalSpace X}
    (h₁₂ : ∀ U : Set X, IsOpen[O₁] U → IsOpen[O₂] U)
    (h₂₃ : ∀ U : Set X, IsOpen[O₂] U → IsOpen[O₃] U) :
    ∀ U : Set X, IsOpen[O₁] U → IsOpen[O₃] U := by
  -- Chain the two inclusions pointwise on each open set.
  intro U hU
  exact h₂₃ U (h₁₂ U hU)

/-- Engelking 1.1.D.topologies-ordered. Inclusion of the families of open sets is antisymmetric
on topologies on `X`: mutual inclusion forces equality of the topologies. -/
theorem topologies_subset_antisymm {O₁ O₂ : TopologicalSpace X}
    (h₁₂ : ∀ U : Set X, IsOpen[O₁] U → IsOpen[O₂] U)
    (h₂₁ : ∀ U : Set X, IsOpen[O₂] U → IsOpen[O₁] U) :
    O₁ = O₂ := by
  -- Two topologies with the same open sets are equal; mutual inclusion gives that.
  apply TopologicalSpace.ext
  funext U
  exact propext ⟨h₁₂ U, h₂₁ U⟩

end Engelking

end I1_1_D_topologies_ordered

section I1_1_Ex_B

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.1.Ex.B. The closure of a countable union is the union of the closures together
with the set of points lying in the closure of every tail `⋃ j, A (i + j)`. Indexing starts at `0`,
which does not change the statement since the tails are nested.
(Statement corrected 2026-12-04: a transcription error had put the closure on each `A (i + j)`
instead of on the tail union; see docs/DECISIONS.md, D4.) -/
theorem closure_iUnion_seq_eq_union_closure_union_inter_closure (A : ℕ → Set X) :
    closure (⋃ i, A i) = (⋃ i, closure (A i)) ∪ ⋂ i, closure (⋃ j, A (i + j)) := by
  apply Set.Subset.antisymm
  · intro x hx
    by_contra hcon
    -- x is in no closure of a single member, and for some i it is outside the tail closure.
    have hA : ∀ k, x ∉ closure (A k) := fun k hk => hcon (Or.inl (mem_iUnion.2 ⟨k, hk⟩))
    have hT : ∃ i, x ∉ closure (⋃ j, A (i + j)) := by
      by_contra h'
      push Not at h'
      exact hcon (Or.inr (mem_iInter.2 h'))
    obtain ⟨i, hi⟩ := hT
    -- Near x, each of the finitely many members A k (k < i) is absent.
    have hnotA : ∀ k, ∀ᶠ y in 𝓝 x, y ∉ A k := fun k =>
      Filter.mem_of_superset
        ((isOpen_compl_iff.mpr isClosed_closure).mem_nhds (hA k))
        (fun y hy hk => hy (subset_closure hk))
    have hfin : ∀ᶠ y in 𝓝 x, ∀ k ∈ Finset.range i, y ∉ A k :=
      (Filter.eventually_all_finset (Finset.range i)).2 (fun k _ => hnotA k)
    -- Near x, the tail union is absent as well.
    have hTail : ∀ᶠ y in 𝓝 x, y ∉ ⋃ j, A (i + j) :=
      Filter.mem_of_superset
        ((isOpen_compl_iff.mpr isClosed_closure).mem_nhds hi)
        (fun y hy hk => hy (subset_closure hk))
    -- Together: a neighbourhood of x misses the whole union.
    have hall : ∀ᶠ y in 𝓝 x, y ∉ ⋃ k, A k := by
      filter_upwards [hfin, hTail] with y h1 h2
      intro hy
      obtain ⟨k, hk⟩ := mem_iUnion.1 hy
      by_cases hki : k < i
      · exact h1 k (Finset.mem_range.2 hki) hk
      · apply h2
        refine mem_iUnion.2 ⟨k - i, ?_⟩
        rw [Nat.add_sub_of_le (by omega : i ≤ k)]
        exact hk
    -- This contradicts x being in the closure of the union.
    obtain ⟨y, hy1, hy2⟩ := mem_closure_iff_nhds.1 hx {y | y ∉ ⋃ k, A k} hall
    exact (show y ∉ ⋃ k, A k from hy1) hy2
  · intro x hx
    rcases hx with hx | hx
    · obtain ⟨k, hk⟩ := mem_iUnion.1 hx
      exact closure_mono (subset_iUnion A k) hk
    · have hi := mem_iInter.1 hx 0
      exact closure_mono (iUnion_subset fun j => subset_iUnion A (0 + j)) hi

/-- Engelking 1.1.Ex.B. Example: in the real line, there is a sequence of sets whose union has a
closure strictly larger than the union of the closures of its members. So the second term on the
right of the formula above cannot simply be dropped. -/
theorem exists_closure_iUnion_seq_ne_iUnion_closure :
    ∃ A : ℕ → Set ℝ, closure (⋃ i, A i) ≠ ⋃ i, closure (A i) := by
  -- Take the singletons {1/(i+1)}. Their union accumulates at 0, which lies in no member's closure.
  refine ⟨fun i => {(1:ℝ) / ((i:ℝ) + 1)}, ?_⟩
  intro h
  have h0 : (0:ℝ) ∈ closure (⋃ i : ℕ, ({(1:ℝ) / ((i:ℝ) + 1)} : Set ℝ)) := by
    apply mem_closure_of_tendsto (f := fun n : ℕ => (1:ℝ) / ((n:ℝ) + 1)) (b := Filter.atTop)
    · exact tendsto_one_div_add_atTop_nhds_zero_nat
    · exact Filter.Eventually.of_forall fun n => mem_iUnion.2 ⟨n, rfl⟩
  rw [h, mem_iUnion] at h0
  obtain ⟨i, hi⟩ := h0
  rw [isClosed_singleton.closure_eq, mem_singleton_iff] at hi
  have : (0:ℝ) < 1 / ((i:ℝ) + 1) := by positivity
  linarith

end Engelking

end I1_1_Ex_B

section I1_2_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.2.1. If a family `B` of subsets of a set satisfies (B1)-(B2), then the family of
all unions of subfamilies of `B` satisfies (O1)-(O3). -/
theorem isTopologyFamily_sUnion_of_baseAxioms {X : Type u} {B : Set (Set X)} (hB : BaseAxioms B) :
    IsTopologyFamily {U : Set X | ∃ A ⊆ B, U = ⋃₀ A} := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (O1): `∅` is the union of the empty subfamily.
    exact ⟨∅, empty_subset _, by simp⟩
  · -- (O1): `X` is the union of all of `B`, by (B2).
    refine ⟨B, subset_rfl, ?_⟩
    ext x
    simp only [mem_univ, true_iff]
    obtain ⟨U, hU, hx⟩ := hB.cover x
    exact mem_sUnion.2 ⟨U, hU, hx⟩
  · -- (O2): for `U₁ = ⋃A₁` and `U₂ = ⋃A₂`, the intersection is the union of all `V ∈ B` lying
    -- inside some `s ∩ t` with `s ∈ A₁`, `t ∈ A₂`; such `V` exist by (B1).
    rintro U₁ ⟨A₁, hA₁, rfl⟩ U₂ ⟨A₂, hA₂, rfl⟩
    refine ⟨{V | V ∈ B ∧ ∃ s ∈ A₁, ∃ t ∈ A₂, V ⊆ s ∩ t}, fun V hV => hV.1, ?_⟩
    ext x
    constructor
    · -- from `x ∈ U₁ ∩ U₂` to the union: use (B1) on `s ∋ x` and `t ∋ x`
      intro hx
      obtain ⟨s, hs, hxs⟩ := mem_sUnion.1 hx.1
      obtain ⟨t, ht, hxt⟩ := mem_sUnion.1 hx.2
      obtain ⟨V, hVB, hxV, hVst⟩ := hB.inter s (hA₁ hs) t (hA₂ ht) x ⟨hxs, hxt⟩
      exact mem_sUnion.2 ⟨V, ⟨hVB, s, hs, t, ht, hVst⟩, hxV⟩
    · -- from the union back to `U₁ ∩ U₂`
      intro hx
      obtain ⟨V, ⟨_, s, hs, t, ht, hVst⟩, hxV⟩ := mem_sUnion.1 hx
      exact ⟨mem_sUnion.2 ⟨s, hs, (hVst hxV).1⟩, mem_sUnion.2 ⟨t, ht, (hVst hxV).2⟩⟩
  · -- (O3): the union of a family `A` of such unions is the union of all members of `B` lying
    -- inside some member of `A`.
    intro A hA
    refine ⟨{V | V ∈ B ∧ ∃ U ∈ A, V ⊆ U}, fun V hV => hV.1, ?_⟩
    ext x
    constructor
    · -- from `⋃A` to the union of the members of `B` inside members of `A`
      intro hx
      obtain ⟨U, hU, hxU⟩ := mem_sUnion.1 hx
      obtain ⟨C, hCB, hUC⟩ := hA hU
      rw [hUC] at hxU
      obtain ⟨V, hVC, hxV⟩ := mem_sUnion.1 hxU
      exact mem_sUnion.2 ⟨V, ⟨hCB hVC, U, hU, by rw [hUC]; exact subset_sUnion_of_mem hVC⟩, hxV⟩
    · -- from the union back to `⋃A`
      intro hx
      obtain ⟨V, ⟨_, U, hU, hVU⟩, hxV⟩ := mem_sUnion.1 hx
      exact mem_sUnion.2 ⟨U, hU, hVU hxV⟩

/-- Engelking 1.2.1. Under (B1)-(B2), a set is open in the topology generated by `B` exactly when
it is a union of a subfamily of `B`; this identifies the space `(X, 𝒪)` of the proposition. -/
theorem isOpen_topologyOfBase_iff_exists_sUnion {X : Type u} {B : Set (Set X)} (hB : BaseAxioms B)
    {U : Set X} :
    IsOpen[topologyOfBase B] U ↔ ∃ A ⊆ B, U = ⋃₀ A := by
  -- Glossary bridge: the open sets of `generateFrom B` are exactly the unions of subfamilies.
  exact BaseAxioms.isOpen_topologyOfBase_iff hB

/-- Engelking 1.2.1. Under (B1)-(B2), the family `B` is a base of the topological space
`(X, 𝒪)` obtained from it by taking unions of subfamilies. -/
theorem isBase_of_baseAxioms {X : Type u} {B : Set (Set X)} (hB : BaseAxioms B) :
    @IsBase X (topologyOfBase B) B := by
  refine ⟨fun U hU => ?_, fun V hV _ => ?_⟩
  · -- every member of `B` is open: it is the union of the subfamily `{U}`
    exact (isOpen_topologyOfBase_iff_exists_sUnion hB).2 ⟨{U}, singleton_subset_iff.2 hU, (sUnion_singleton U).symm⟩
  · -- every non-empty open set is a union of a subfamily of `B`, by the previous theorem
    exact (isOpen_topologyOfBase_iff_exists_sUnion hB).1 hV

end Engelking

end I1_2_1

section I1_2_10

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.10. The operator `A ↦ A ∩ X₀` on proper subsets of `X`, with `X ↦ X`, satisfies
the interior axioms (IO1)-(IO4), for a space with more than one point and a subset `X₀` whose
complement has more than one point. -/
theorem interiorOpAxioms_restrictedInterior (_hX : Nontrivial X) {X₀ : Set X}
    (hX₀ : 1 < (univ \ X₀).encard) :
    InteriorOpAxioms (restrictedInterior X₀) := by
  -- `X₀ ≠ X`, since otherwise the complement is empty.
  have hne : X₀ ≠ univ := by
    rintro rfl
    simp at hX₀
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (IO1)
    simp [restrictedInterior]
  · -- (IO2)
    intro A
    unfold restrictedInterior
    split_ifs with h
    · simp [h]
    · exact inter_subset_left
  · -- (IO3)
    intro A B
    by_cases hA : A = univ <;> by_cases hB : B = univ
    · simp [restrictedInterior, hA, hB]
    · simp [restrictedInterior, hA, hB]
    · simp [restrictedInterior, hA, hB]
    · have hAB : A ∩ B ≠ univ := fun h =>
        hA (eq_univ_of_univ_subset (by rw [← h]; exact inter_subset_left))
      simp only [restrictedInterior, hA, hB, hAB, ↓reduceIte]
      ext x
      simp only [mem_inter_iff]
      tauto
  · -- (IO4)
    intro A
    by_cases hA : A = univ
    · simp [restrictedInterior, hA]
    · have hAX : A ∩ X₀ ≠ univ := fun h =>
        hne (eq_univ_of_univ_subset (by rw [← h]; exact inter_subset_right))
      simp only [restrictedInterior, hA, hAX, ↓reduceIte]
      rw [inter_assoc, inter_self]

/-- Engelking 1.2.10. In the topology generated by the restricted interior operator, a subset of `X`
is open exactly when it is a subset of `X₀` or is the whole space. -/
theorem isOpen_topologyOfInteriorOp_restrictedInterior_iff (hX : Nontrivial X) {X₀ : Set X}
    (hX₀ : 1 < (univ \ X₀).encard) (U : Set X) :
    IsOpen[topologyOfInteriorOp (restrictedInterior X₀)] U ↔ U ⊆ X₀ ∨ U = univ := by
  rw [(interiorOpAxioms_restrictedInterior hX hX₀).isOpen_topologyOfInteriorOp_iff]
  by_cases hU : U = univ
  · simp [restrictedInterior, hU]
  · simp only [restrictedInterior, hU, ↓reduceIte]
    constructor
    · intro h
      left
      intro x hx
      have : x ∈ U ∩ X₀ := by rw [h]; exact hx
      exact this.2
    · rintro (h | h)
      · exact inter_eq_left.2 h
      · exact h.elim

/-- Engelking 1.2.10. If the subset `X₀` is empty, the topology generated by the restricted interior
operator is the anti-discrete topology on `X`. -/
theorem topologyOfInteriorOp_restrictedInterior_eq_top (hX : Nontrivial X) {X₀ : Set X}
    (hX₀ : 1 < (univ \ X₀).encard) (hempty : X₀ = ∅) :
    topologyOfInteriorOp (restrictedInterior X₀) = ⊤ := by
  -- The open sets are exactly `∅` and `X`, which are the open sets of the indiscrete topology `⊤`.
  ext U
  rw [isOpen_topologyOfInteriorOp_restrictedInterior_iff hX hX₀ U,
    TopologicalSpace.isOpen_top_iff, hempty, subset_empty_iff]

end Engelking

end I1_2_10

section I1_2_2

open Set Topology
namespace Engelking

/-- Engelking 1.2.2. The family of all intervals `[x, r[` with `x < r` and `r` rational
satisfies the base axioms (B1)-(B2). -/
theorem sorgenfreyBase_satisfies_B1_B2 : BaseAxioms sorgenfreyBase :=
  sorgenfreyBase_baseAxioms

/-- Each basic set `[x, q[` is open in the Sorgenfrey line (it is a member of the base). -/
theorem sorgenfreyBase_isOpen_aux {x : ℝ} {q : ℚ} (hxq : x < q) :
    IsOpen (X := SorgenfreyLine) (Ico x (q : ℝ) : Set ℝ) :=
  (isOpen_sorgenfreyLine_iff _).2
    ⟨{Ico x (q : ℝ)}, singleton_subset_iff.2 ⟨x, q, hxq, rfl⟩, (sUnion_singleton _).symm⟩

/-- Engelking 1.2.2. Every member of the Sorgenfrey base is open and closed in the
Sorgenfrey line. -/
theorem sorgenfreyBase_isClopen : ∀ U ∈ sorgenfreyBase, @IsClopen SorgenfreyLine _ U := by
  rintro U ⟨x, q, hxq, rfl⟩
  refine ⟨?_, sorgenfreyBase_isOpen_aux hxq⟩
  -- The complement `(-∞, x[ ∪ [q, ∞)` is open: every point of it has a basic neighbourhood
  -- `[z, r[` contained in it, so it is the union of the basic sets lying inside it.
  refine (isOpen_compl_iff (X := SorgenfreyLine) (s := (Ico x (q : ℝ) : Set ℝ))).1 ?_
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{V : Set ℝ | V ∈ sorgenfreyBase ∧ V ⊆ (Ico x (q : ℝ))ᶜ}, ?_, ?_⟩
  · intro V hV
    exact hV.1
  refine Subset.antisymm ?_ ?_
  · rintro (z : ℝ) hz
    have hz' : z ∉ Ico x (q : ℝ) := hz
    by_cases hzx : z < x
    · -- Points left of `x`: take a rational `r` with `z < r < x`.
      obtain ⟨r, hzr, hrx⟩ := exists_rat_btwn hzx
      refine ⟨Ico z (r : ℝ), ⟨⟨z, r, hzr, rfl⟩, ?_⟩, left_mem_Ico.2 hzr⟩
      intro w hw hwI
      obtain ⟨h1, h2⟩ := hw
      obtain ⟨h3, _⟩ := hwI
      linarith
    · -- Points at or right of `q`: take a rational `r > z`.
      have hxz : x ≤ z := not_lt.1 hzx
      have hqz : (q : ℝ) ≤ z := by
        by_contra hc
        exact hz' ⟨hxz, not_le.1 hc⟩
      obtain ⟨r, hzr⟩ := exists_rat_gt z
      refine ⟨Ico z (r : ℝ), ⟨⟨z, r, hzr, rfl⟩, ?_⟩, left_mem_Ico.2 hzr⟩
      intro w hw hwI
      obtain ⟨h1, _⟩ := hw
      obtain ⟨h4, _⟩ := hwI
      linarith
  · rintro w ⟨V, hV, hwV⟩
    exact hV.2 hwV

/-- The Sorgenfrey base is a family of at most continuum many sets: `[x, q[` is determined by
its infimum `x` and its supremum `q`. -/
theorem sorgenfreyBase_card_eq_continuum :
    Cardinal.mk ↥sorgenfreyBase = Cardinal.continuum := by
  apply le_antisymm
  · have hinj : Function.Injective
        (fun U : ↥sorgenfreyBase => (sInf (U : Set ℝ), sSup (U : Set ℝ))) := by
      rintro ⟨U, x, q, hxq, rfl⟩ ⟨V, y, r, hyr, rfl⟩ h
      dsimp only at h
      have h1 := congrArg Prod.fst h
      have h2 := congrArg Prod.snd h
      dsimp only at h1 h2
      rw [csInf_Ico hxq, csInf_Ico hyr] at h1
      rw [csSup_Ico hxq, csSup_Ico hyr] at h2
      have hq : q = r := by exact_mod_cast h2
      subst h1 hq
      rfl
    calc Cardinal.mk ↥sorgenfreyBase ≤ Cardinal.mk (ℝ × ℝ) := Cardinal.mk_le_of_injective hinj
      _ = Cardinal.continuum := by
        rw [Cardinal.mk_prod, Cardinal.mk_real, Cardinal.lift_id, Cardinal.continuum_mul_self]
  · choose g hg using fun x : ℝ => exists_rat_gt x
    have hinj : Function.Injective
        (fun x : ℝ => (⟨Ico x (g x : ℝ), ⟨x, g x, hg x, rfl⟩⟩ : ↥sorgenfreyBase)) := by
      intro x y h
      have h' : Ico x (g x : ℝ) = Ico y (g y : ℝ) := congrArg Subtype.val h
      have hx : x ∈ Ico y (g y : ℝ) := h' ▸ left_mem_Ico.2 (hg x)
      have hy : y ∈ Ico x (g x : ℝ) := h'.symm ▸ left_mem_Ico.2 (hg y)
      exact le_antisymm hy.1 hx.1
    calc Cardinal.continuum = Cardinal.mk ℝ := Cardinal.mk_real.symm
      _ ≤ Cardinal.mk ↥sorgenfreyBase := Cardinal.mk_le_of_injective hinj

/-- Engelking 1.2.2. The weight of the Sorgenfrey line is the continuum. -/
theorem weight_sorgenfreyLine_eq_continuum :
    weight SorgenfreyLine = Cardinal.continuum := by
  apply le_antisymm
  · exact weight_le_iff.2 ⟨sorgenfreyBase, isBase_sorgenfreyBase,
      sorgenfreyBase_card_eq_continuum.le⟩
  · -- Lower bound: in any base `B`, some real `x` is not the least point of any member of `B`.
    have key : ∀ B : Set (Set SorgenfreyLine), IsBase B → Cardinal.continuum ≤ Cardinal.mk B := by
      intro B hB
      by_contra hlt
      rw [not_le] at hlt
      have hcov : ∃ x : ℝ, ¬ ∃ V ∈ B, (x : SorgenfreyLine) ∈ V ∧ ∀ y ∈ V, x ≤ (y : ℝ) := by
        by_contra hall
        rw [not_exists] at hall
        simp only [not_not] at hall
        choose g hgB hg using hall
        have hinj : Function.Injective (fun x : ℝ => (⟨g x, hgB x⟩ : ↥B)) := by
          intro x y h
          have hxy : g x = g y := congrArg Subtype.val h
          have h1 : x ≤ y := (hg x).2 y (by rw [hxy]; exact (hg y).1)
          have h2 : y ≤ x := (hg y).2 x (by rw [← hxy]; exact (hg x).1)
          exact le_antisymm h1 h2
        have hle : Cardinal.mk ℝ ≤ Cardinal.mk ↥B := Cardinal.mk_le_of_injective hinj
        rw [Cardinal.mk_real] at hle
        exact absurd hle (not_le.2 hlt)
      obtain ⟨x0, hx0⟩ := hcov
      obtain ⟨q, hq⟩ := exists_rat_gt x0
      have hWo := sorgenfreyBase_isOpen_aux hq
      unfold IsBase at hB
      obtain ⟨-, hcov'⟩ := hB
      obtain ⟨A, hAB, hWeq⟩ := hcov' _ hWo ⟨(x0 : SorgenfreyLine), ⟨le_rfl, hq⟩⟩
      have hx0A : (x0 : SorgenfreyLine) ∈ ⋃₀ A := by
        rw [← hWeq]; exact ⟨le_rfl, hq⟩
      obtain ⟨V, hVA, hxV⟩ := hx0A
      have hVW : ∀ z ∈ V, x0 ≤ (z : ℝ) := fun z hz => by
        have hz' : z ∈ ⋃₀ A := ⟨V, hVA, hz⟩
        rw [← hWeq] at hz'
        exact hz'.1
      exact hx0 ⟨V, hAB hVA, hxV, hVW⟩
    exact le_csInf ⟨_, _, isBase_isOpen, rfl⟩ (by
      rintro κ ⟨B, hB, rfl⟩
      exact key B hB)

end Engelking

end I1_2_2

section I1_2_3

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.2.3. Given a collection of families `B x` satisfying (BP1)-(BP3), the family of all
unions of subfamilies of `⋃ x, B x` satisfies (O1)-(O3). -/
theorem NbhdSystemAxioms.isTopologyFamily_sUnion_subfamilies {X : Type u} {B : X → Set (Set X)}
    (h : NbhdSystemAxioms B) :
    IsTopologyFamily {U : Set X | ∃ A ⊆ ⋃ x, B x, U = ⋃₀ A} := by
  -- The union `⋃ x, B x` is a base (B1)-(B2), and the unions of its subfamilies are the
  -- open sets of the topology it generates, so (O1)-(O3) follow from the base case.
  exact h.baseAxioms.isTopologyFamily

/-- Engelking 1.2.3. Given a collection of families `B x` satisfying (BP1)-(BP3), and a topology on
the underlying set whose open sets are exactly the unions of subfamilies of `⋃ x, B x`, the
collection `B` is a neighbourhood system for that topological space. -/
theorem NbhdSystemAxioms.isNbhdSystem_of_isOpen_iff_sUnion_subfamilies {X : Type u}
    [TopologicalSpace X] {B : X → Set (Set X)} (h : NbhdSystemAxioms B)
    (hO : ∀ U : Set X, IsOpen U ↔ U ∈ {U : Set X | ∃ A ⊆ ⋃ x, B x, U = ⋃₀ A}) :
    IsNbhdSystem B := by
  -- The given topology coincides with the topology generated by `B`, since both have the same
  -- open sets; then the generated-topology result applies.
  have heq : topologyOfNbhdSystem B = ‹TopologicalSpace X› := by
    refine TopologicalSpace.ext_iff.2 fun s => ?_
    exact h.isOpen_topologyOfNbhdSystem_iff.trans (hO s).symm
  have key : @IsNbhdSystem X (topologyOfNbhdSystem B) B := h.isNbhdSystem
  rw [heq] at key
  exact key

end Engelking

end I1_2_3

section I1_2_4

open Set Topology

namespace Engelking

/-! Auxiliary facts about the Niemytzki plane. Points of `NiemytzkiPlane` are pairs `(a, b)` with
`b ≥ 0`; a point `x` is in `L₁` iff `x.1.2 = 0`. The neighbourhood `U(x, r)` of a point of `L₁` is
the open disc tangent to `L₁` at `x`, and of a point of `L₂` the open disc centred at `x`. -/

theorem niemytzki_nonneg (z : NiemytzkiPlane) : 0 ≤ z.1.2 := z.2

/-- Some index `i > 0` makes `1/i` smaller than a given positive number. -/
theorem niemytzki_exists_index_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 0 < i ∧ 1 / (i : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

theorem niemytzki_one_div_le {i k : ℕ} (hi : 0 < i) (hik : i ≤ k) :
    1 / (k : ℝ) ≤ 1 / (i : ℝ) := by
  apply one_div_le_one_div_of_le
  · exact_mod_cast hi
  · exact_mod_cast hik

/-- If `a² + b² < s²` with `s ≥ 0`, then `|a| < s` and `|b| < s`. -/
theorem niemytzki_abs_lt_of_sq {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

/-- A set `D` of `ℝ × ℝ` open in the product (sup) metric yields, around each of its points `x`,
a box of some radius `ε` whose points all lie in `D`. -/
theorem niemytzki_box_of_open {D : Set (ℝ × ℝ)} (hD : IsOpen D) {x : NiemytzkiPlane}
    (hx : x.1 ∈ D) :
    ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε →
      z ∈ {z : NiemytzkiPlane | z.1 ∈ D} := by
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hD x.1 hx
  refine ⟨ε, hε, fun z h1 h2 => hball ?_⟩
  rw [Metric.mem_ball, Prod.dist_eq, max_lt_iff, Real.dist_eq, Real.dist_eq]
  exact ⟨h1, h2⟩

/-- If a box around `x` lies in `S`, then some centred disc of `x` lies in `S`. -/
theorem niemytzki_centred_sub {S : Set NiemytzkiPlane} {x : NiemytzkiPlane}
    (h : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε → z ∈ S) :
    ∃ i : ℕ, 0 < i ∧ ∀ z : NiemytzkiPlane, z ∈ centredDisc x (1 / (i : ℝ)) → z ∈ S := by
  obtain ⟨ε, hε, hS⟩ := h
  obtain ⟨i, hi, hsmall⟩ := niemytzki_exists_index_small hε
  have hs : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
  refine ⟨i, hi, fun z hz => hS z ?_ ?_⟩
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    exact lt_trans (niemytzki_abs_lt_of_sq hs hz').1 hsmall
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    exact lt_trans (niemytzki_abs_lt_of_sq hs hz').2 hsmall

/-- If `x ∈ L₁` and a box around `x` lies in `S`, then some tangent disc at `x` lies in `S`. The
tangent disc of radius `s` has all its points within distance `2s` of `x`. -/
theorem niemytzki_tangent_sub {S : Set NiemytzkiPlane} {x : NiemytzkiPlane} (hx : x.1.2 = 0)
    (h : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε → z ∈ S) :
    ∃ i : ℕ, 0 < i ∧ ∀ z : NiemytzkiPlane, z ∈ tangentDisc x.1.1 (1 / (i : ℝ)) → z ∈ S := by
  obtain ⟨ε, hε, hS⟩ := h
  obtain ⟨i, hi, hsmall⟩ := niemytzki_exists_index_small (half_pos hε)
  have hs : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
  have hs0 : (0 : ℝ) < 1 / (i : ℝ) := one_div_pos.2 (by exact_mod_cast hi)
  refine ⟨i, hi, fun z hz => hS z ?_ ?_⟩
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    exact lt_trans (niemytzki_abs_lt_of_sq hs hz').1 (by linarith)
  · have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
    have hz2 : z.1.2 < 2 * (1 / (i : ℝ)) := by
      nlinarith [sq_nonneg (z.1.1 - x.1.1), niemytzki_nonneg z]
    rw [hx, sub_zero, abs_of_nonneg (niemytzki_nonneg z)]
    linarith

/-- Tangent discs are monotone in the radius (for points of `L`). -/
theorem niemytzki_tangent_mono {a s s' : ℝ} {z : NiemytzkiPlane} (hss : s ≤ s')
    (hz : z ∈ tangentDisc a s) : z ∈ tangentDisc a s' := by
  have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
  show (z.1.1 - a) ^ 2 + (z.1.2 - s') ^ 2 < s' ^ 2
  nlinarith [mul_nonneg (niemytzki_nonneg z) (sub_nonneg.2 hss)]

/-- Centred discs are monotone in the radius. -/
theorem niemytzki_centred_mono {x z : NiemytzkiPlane} {s s' : ℝ} (hs : 0 ≤ s) (hss : s ≤ s')
    (hz : z ∈ centredDisc x s) : z ∈ centredDisc x s' := by
  have hz' : (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < s ^ 2 := hz
  show (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < s' ^ 2
  nlinarith [mul_nonneg hs (sub_nonneg.2 hss), mul_nonneg (sub_nonneg.2 hss) (sub_nonneg.2 hss)]

/-- A point of a tangent disc (at a point of `L₁`) lies in `L₂`. -/
theorem niemytzki_pos_of_mem_tangentDisc {a s : ℝ} {z : NiemytzkiPlane}
    (hz : z ∈ tangentDisc a s) : 0 < z.1.2 := by
  rcases (niemytzki_nonneg z).eq_or_lt with h | h
  · exfalso
    have hz' : (z.1.1 - a) ^ 2 + (z.1.2 - s) ^ 2 < s ^ 2 := hz
    rw [← h] at hz'
    nlinarith [sq_nonneg (z.1.1 - a)]
  · exact h

/-- Engelking 1.2.4. The neighbourhood system of the Niemytzki plane satisfies (BP1)-(BP3). -/
theorem niemytzkiNbhd_nbhdSystemAxioms : NbhdSystemAxioms niemytzkiNbhd := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (BP1) part 1: each `𝓑(x)` is nonempty; take `i = 1`.
    intro x
    by_cases hx : x.1.2 = 0
    · exact ⟨tangentDisc x.1.1 (1 / ((1 : ℕ) : ℝ)) ∪ {x}, Or.inl ⟨hx, 1, one_pos, rfl⟩⟩
    · have hpos : 0 < x.1.2 := lt_of_le_of_ne (niemytzki_nonneg x) (Ne.symm hx)
      exact ⟨centredDisc x (1 / ((1 : ℕ) : ℝ)), Or.inr ⟨hpos, 1, one_pos, rfl⟩⟩
  · -- (BP1) part 2: each member of `𝓑(x)` contains `x`.
    intro x U hU
    rcases hU with ⟨_, i, _, rfl⟩ | ⟨_, i, hi, rfl⟩
    · exact Or.inr (mem_singleton x)
    · have hi' : (0 : ℝ) < i := by exact_mod_cast hi
      show (x.1.1 - x.1.1) ^ 2 + (x.1.2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
      nlinarith [pow_pos (one_div_pos.2 hi') 2]
  · -- (BP2)
    intro x y U hxU hU
    rcases hU with ⟨hy0, i, hi, rfl⟩ | ⟨hy0, i, hi, rfl⟩
    · -- `U = U(y, 1/i) ∪ {y}` with `y ∈ L₁`.
      rcases hxU with hT | hxy
      · -- `x` lies in the tangent disc, so `x ∈ L₂`; use a centred disc around `x`.
        have hx0 : 0 < x.1.2 := niemytzki_pos_of_mem_tangentDisc hT
        have hDopen : IsOpen {w : ℝ × ℝ | (w.1 - y.1.1) ^ 2 + (w.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2} :=
          isOpen_lt (by fun_prop) continuous_const
        obtain ⟨ε, hε, hbox⟩ := niemytzki_box_of_open hDopen (x := x) hT
        have hbox' : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε →
            z ∈ tangentDisc y.1.1 (1 / (i : ℝ)) ∪ {y} :=
          ⟨ε, hε, fun z h1 h2 => Or.inl (hbox z h1 h2)⟩
        obtain ⟨j, hj, hsub⟩ := niemytzki_centred_sub hbox'
        exact ⟨centredDisc x (1 / (j : ℝ)), Or.inr ⟨hx0, j, hj, rfl⟩, fun z hz => hsub z hz⟩
      · -- `x = y`: take `V = U`.
        rw [mem_singleton_iff] at hxy
        rw [hxy]
        exact ⟨tangentDisc y.1.1 (1 / (i : ℝ)) ∪ {y}, Or.inl ⟨hy0, i, hi, rfl⟩, subset_rfl⟩
    · -- `U = U(y, 1/i)` with `y ∈ L₂`.
      have hDopen : IsOpen {w : ℝ × ℝ | (w.1 - y.1.1) ^ 2 + (w.2 - y.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2} :=
        isOpen_lt (by fun_prop) continuous_const
      obtain ⟨ε, hε, hbox⟩ := niemytzki_box_of_open hDopen (x := x) hxU
      have hbox' : ∃ ε > 0, ∀ z : NiemytzkiPlane, |z.1.1 - x.1.1| < ε → |z.1.2 - x.1.2| < ε →
          z ∈ centredDisc y (1 / (i : ℝ)) :=
        ⟨ε, hε, fun z h1 h2 => hbox z h1 h2⟩
      rcases (niemytzki_nonneg x).eq_or_lt with h0 | hpos
      · -- `x ∈ L₁`: use a tangent disc at `x`, together with `x` itself.
        obtain ⟨j, hj, hsub⟩ := niemytzki_tangent_sub h0.symm hbox'
        refine ⟨tangentDisc x.1.1 (1 / (j : ℝ)) ∪ {x}, Or.inl ⟨h0.symm, j, hj, rfl⟩, ?_⟩
        intro z hz
        rcases hz with hz | hz
        · exact hsub z hz
        · rw [mem_singleton_iff] at hz
          rw [hz]
          exact hxU
      · -- `x ∈ L₂`: use a centred disc at `x`.
        obtain ⟨j, hj, hsub⟩ := niemytzki_centred_sub hbox'
        exact ⟨centredDisc x (1 / (j : ℝ)), Or.inr ⟨hpos, j, hj, rfl⟩, fun z hz => hsub z hz⟩
  · -- (BP3)
    intro x U₁ hU₁ U₂ hU₂
    rcases hU₁ with ⟨h1, i, hi, rfl⟩ | ⟨h1, i, hi, rfl⟩ <;>
      rcases hU₂ with ⟨h2, j, hj, rfl⟩ | ⟨h2, j, hj, rfl⟩
    · -- both tangent type: `x ∈ L₁`; take `U(x, 1/(i+j)) ∪ {x}`.
      have hki := niemytzki_one_div_le hi (show i ≤ i + j by omega)
      have hkj := niemytzki_one_div_le hj (show j ≤ i + j by omega)
      refine ⟨tangentDisc x.1.1 (1 / ((i + j : ℕ) : ℝ)) ∪ {x}, Or.inl ⟨h1, i + j, by omega, rfl⟩, ?_⟩
      intro z hz
      rcases hz with hz | hz
      · exact ⟨Or.inl (niemytzki_tangent_mono hki hz), Or.inl (niemytzki_tangent_mono hkj hz)⟩
      · rw [mem_singleton_iff] at hz
        rw [hz]
        exact ⟨Or.inr (mem_singleton x), Or.inr (mem_singleton x)⟩
    · exact absurd h1 h2.ne'
    · exact absurd h2 h1.ne'
    · -- both centred type: `x ∈ L₂`; take `U(x, 1/(i+j))`.
      have hki := niemytzki_one_div_le hi (show i ≤ i + j by omega)
      have hkj := niemytzki_one_div_le hj (show j ≤ i + j by omega)
      have hk0 : (0 : ℝ) ≤ 1 / ((i + j : ℕ) : ℝ) := by positivity
      refine ⟨centredDisc x (1 / ((i + j : ℕ) : ℝ)), Or.inr ⟨h1, i + j, by omega, rfl⟩, ?_⟩
      intro z hz
      exact ⟨niemytzki_centred_mono hk0 hki hz, niemytzki_centred_mono hk0 hkj hz⟩

/-- The set of points of `L₂` is open in the topology generated by `niemytzkiNbhd`: each such
point `p` has the disc `U(p, 1/i)`, with `1/i < p.2`, inside `L₂`. -/
theorem niemytzki_isOpen_upper : IsOpen {p : NiemytzkiPlane | 0 < p.1.2} := by
  refine (niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff).2
    ⟨{V | V ∈ (⋃ x, niemytzkiNbhd x) ∧ V ⊆ {p : NiemytzkiPlane | 0 < p.1.2}}, fun V hV => hV.1, ?_⟩
  apply Set.Subset.antisymm
  · intro p hp
    have hp' : 0 < p.1.2 := hp
    obtain ⟨i, hi, hsmall⟩ := niemytzki_exists_index_small hp'
    have hs : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
    refine mem_sUnion.2 ⟨centredDisc p (1 / (i : ℝ)),
      ⟨mem_iUnion.2 ⟨p, Or.inr ⟨hp', i, hi, rfl⟩⟩, ?_⟩, ?_⟩
    · intro z hz
      have hz' : (z.1.1 - p.1.1) ^ 2 + (z.1.2 - p.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hz
      have hb := (abs_lt.1 (niemytzki_abs_lt_of_sq hs hz').2).1
      show 0 < z.1.2
      linarith
    · show (p.1.1 - p.1.1) ^ 2 + (p.1.2 - p.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
      nlinarith [pow_pos (one_div_pos.2 (by exact_mod_cast hi : (0 : ℝ) < i)) 2]
  · intro z hz
    obtain ⟨V, hVA, hzV⟩ := hz
    exact hVA.2 hzV

/-- Engelking 1.2.4. The line `L₁ = {(a, 0)}` is a closed subset of the Niemytzki plane, with
the topology generated by its neighbourhood system. -/
theorem isClosed_niemytzkiLine :
    IsClosed {p : NiemytzkiPlane | p.1.2 = 0} := by
  have hc : {p : NiemytzkiPlane | p.1.2 = 0} = {p : NiemytzkiPlane | 0 < p.1.2}ᶜ := by
    ext p
    simp only [mem_ofPred_eq, mem_compl_iff, not_lt]
    exact ⟨fun h => h.le, fun h => le_antisymm h (niemytzki_nonneg p)⟩
  rw [hc]
  exact niemytzki_isOpen_upper.isClosed_compl

end Engelking

end I1_2_4

section I1_2_5

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.5. Complements of the members of a family `C` satisfying (C1)-(C3) form a
family satisfying (O1)-(O3). -/
theorem closedFamily_compl_isTopologyFamily {C : Set (Set X)} (h : ClosedFamilyAxioms C) :
    IsTopologyFamily {O : Set X | ∃ F ∈ C, O = Fᶜ} := by
  -- The family of complements is the family of `U` with `Uᶜ ∈ C`, which satisfies (O1)-(O3)
  -- by the glossary bridge lemma.
  have hset : {O : Set X | ∃ F ∈ C, O = Fᶜ} = {U : Set X | Uᶜ ∈ C} := by
    ext O
    constructor
    · rintro ⟨F, hF, rfl⟩
      simpa using hF
    · intro hO
      exact ⟨Oᶜ, hO, by simp⟩
  rw [hset]
  exact h.isTopologyFamily

/-- Engelking 1.2.5. In any topological space whose open sets are exactly the complements of the
members of a family `C` satisfying (C1)-(C3), the closed sets are exactly the members of `C`. -/
theorem isClosed_iff_mem_of_compl_closedFamily {C : Set (Set X)} (_h : ClosedFamilyAxioms C)
    {t : TopologicalSpace X} (ht : ∀ O : Set X, IsOpen[t] O ↔ ∃ F ∈ C, O = Fᶜ) (F : Set X) :
    IsClosed[t] F ↔ F ∈ C := by
  -- `F` is closed iff `Fᶜ` is open, and the open sets are the complements of members of `C`.
  rw [← @isOpen_compl_iff X F t, ht]
  constructor
  · rintro ⟨F', hF', hEq⟩
    -- complements are equal, so the underlying sets are equal
    obtain rfl := compl_inj_iff.mp hEq
    exact hF'
  · intro hF
    exact ⟨F, hF, rfl⟩

end Engelking

end I1_2_5

section I1_2_6

open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.6. In the infinite set `X`, the finite subsets together with `X` itself
satisfy the axioms (C1)-(C3) for a family of closed sets. -/
theorem finiteClosedFamily_closedFamilyAxioms [Infinite X] :
    ClosedFamilyAxioms (finiteClosedFamily X) := by
  -- The sets in the family are the finite sets and `X`; (C1)-(C3) are checked case by case.
  refine ⟨?_, ?_, ?_, ?_⟩
  · exact Or.inr rfl
  · exact Or.inl finite_empty
  · rintro F₁ (h₁ | h₁) F₂ (h₂ | h₂)
    · exact Or.inl (h₁.union h₂)
    · exact Or.inr (by have : F₂ = univ := h₂; rw [this, union_univ]; exact mem_singleton _)
    · exact Or.inr (by have : F₁ = univ := h₁; rw [this, univ_union]; exact mem_singleton _)
    · exact Or.inr (by have : F₁ = univ := h₁; rw [this, univ_union]; exact mem_singleton _)
  · intro A hA
    by_cases hfin : ∃ F ∈ A, F.Finite
    · obtain ⟨F, hFA, hF⟩ := hfin
      exact Or.inl (hF.subset (sInter_subset_of_mem hFA))
    · have hall : ∀ F ∈ A, F = univ := fun F hF =>
        (hA hF).resolve_left (fun h => hfin ⟨F, hF, h⟩)
      have : ⋂₀ A = univ := by
        ext x
        simp only [mem_sInter, mem_univ, iff_true]
        intro F hF
        rw [hall F hF]
        trivial
      exact Or.inr this

/-- Engelking 1.2.6. For the topology generated by the family of finite sets and `X`, the
complement of every finite set is open. -/
theorem isOpen_compl_of_finite_topologyOfFiniteClosedFamily [Infinite X] {F : Set X}
    (hF : F.Finite) :
    IsOpen[topologyOfClosedSets (finiteClosedFamily X)] Fᶜ := by
  -- A finite set is closed in this topology, so its complement is open.
  let _ := topologyOfClosedSets (finiteClosedFamily X)
  exact isOpen_compl_iff.mpr
    ((finiteClosedFamily_closedFamilyAxioms (X := X)).isClosed_topologyOfClosedSets_iff.mpr
      (Or.inl hF))

/-- Engelking 1.2.6. For the topology generated by the family of finite sets and `X`, the
empty set is open. -/
theorem isOpen_empty_topologyOfFiniteClosedFamily [Infinite X] :
    IsOpen[topologyOfClosedSets (finiteClosedFamily X)] (∅ : Set X) := by
  -- The empty set is open in any topology.
  exact @isOpen_empty X (topologyOfClosedSets (finiteClosedFamily X))

/-- Engelking 1.2.6. For the topology generated by the family of finite sets and `X`, the
open sets are exactly the empty set and the complements of finite sets. -/
theorem isOpen_topologyOfFiniteClosedFamily_iff [Infinite X] (U : Set X) :
    IsOpen[topologyOfClosedSets (finiteClosedFamily X)] U ↔
      U = ∅ ∨ ∃ F : Set X, F.Finite ∧ U = Fᶜ := by
  let _ := topologyOfClosedSets (finiteClosedFamily X)
  constructor
  · intro hU
    have hC : Uᶜ ∈ finiteClosedFamily X :=
      ((finiteClosedFamily_closedFamilyAxioms (X := X)).isClosed_topologyOfClosedSets_iff).mp
        (isClosed_compl_iff.mpr hU)
    rcases hC with hfin | huniv
    · exact Or.inr ⟨Uᶜ, hfin, (compl_compl U).symm⟩
    · have huniv' : Uᶜ = univ := huniv
      exact Or.inl (by rw [← compl_compl U, huniv', compl_univ])
  · rintro (rfl | ⟨F, hF, rfl⟩)
    · exact isOpen_empty
    · exact isOpen_compl_of_finite_topologyOfFiniteClosedFamily hF

/-- Engelking 1.2.6. For the topology generated by the family of finite sets and `X`, any two
non-empty open sets have a common point. -/
theorem nonempty_inter_of_isOpen_topologyOfFiniteClosedFamily [Infinite X] {U V : Set X}
    (hU : IsOpen[topologyOfClosedSets (finiteClosedFamily X)] U)
    (hV : IsOpen[topologyOfClosedSets (finiteClosedFamily X)] V)
    (hUne : U.Nonempty) (hVne : V.Nonempty) :
    (U ∩ V).Nonempty := by
  -- Each non-empty open set is the complement of a finite set; the union of two finite sets
  -- leaves a complement that is infinite, hence non-empty.
  let _ := topologyOfClosedSets (finiteClosedFamily X)
  obtain ⟨F, hF, rfl⟩ : ∃ F : Set X, F.Finite ∧ U = Fᶜ := by
    rcases (isOpen_topologyOfFiniteClosedFamily_iff U).mp hU with h | h
    · exact absurd h hUne.ne_empty
    · exact h
  obtain ⟨G, hG, rfl⟩ : ∃ G : Set X, G.Finite ∧ V = Gᶜ := by
    rcases (isOpen_topologyOfFiniteClosedFamily_iff V).mp hV with h | h
    · exact absurd h hVne.ne_empty
    · exact h
  rw [← compl_union]
  exact (hF.union hG).infinite_compl.nonempty

end Engelking

end I1_2_6

section I1_2_7

open Set Topology
namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.7. If a closure operator `cl` satisfies (CO1)-(CO4), then the family of
complements of its fixed points (the sets `A` with `cl A = A`, complemented) satisfies (O1)-(O3). -/
theorem isTopologyFamily_compl_fixedPoints_of_closureOp {cl : Set X → Set X}
    (h : ClosureOpAxioms cl) :
    IsTopologyFamily {U : Set X | ∃ A : Set X, cl A = A ∧ U = Aᶜ} := by
  -- The complements of the fixed points are exactly the complements of members of the
  -- closed family `{A | cl A = A}`, which satisfies (C1)-(C3); apply the bridge lemma.
  have hset : {U : Set X | ∃ A : Set X, cl A = A ∧ U = Aᶜ} =
      {U : Set X | Uᶜ ∈ {A : Set X | cl A = A}} := by
    ext U
    constructor
    · rintro ⟨A, hA, rfl⟩
      show cl Aᶜᶜ = Aᶜᶜ
      rw [compl_compl]
      exact hA
    · intro hU
      exact ⟨Uᶜ, hU, (compl_compl U).symm⟩
  rw [hset]
  exact h.closedFamilyAxioms.isTopologyFamily

/-- Engelking 1.2.7. If a closure operator `cl` satisfies (CO1)-(CO4), then for every set `A`,
`cl A` is the closure of `A` in the topological space whose open sets are the complements of the
fixed points of `cl`. -/
theorem closure_eq_closureOp_of_closureOp {cl : Set X → Set X} (h : ClosureOpAxioms cl)
    (A : Set X) :
    @closure X (TopologicalSpace.generateFrom {U : Set X | ∃ B : Set X, cl B = B ∧ U = Bᶜ}) A = cl A := by
  -- The generating family coincides with the one defining `topologyOfClosureOp cl`,
  -- so the topologies agree and the bridge lemma `ClosureOpAxioms.closure_eq` applies.
  have hset : {U : Set X | ∃ B : Set X, cl B = B ∧ U = Bᶜ} =
      {U : Set X | Uᶜ ∈ {A : Set X | cl A = A}} := by
    ext U
    constructor
    · rintro ⟨B, hB, rfl⟩
      show cl Bᶜᶜ = Bᶜᶜ
      rw [compl_compl]
      exact hB
    · intro hU
      exact ⟨Uᶜ, hU, (compl_compl U).symm⟩
  have ht : TopologicalSpace.generateFrom {U : Set X | ∃ B : Set X, cl B = B ∧ U = Bᶜ} =
      topologyOfClosureOp cl := by
    rw [hset]
    rfl
  rw [ht]
  exact h.closure_eq A

end Engelking

end I1_2_7

section I1_2_8

open Set Topology

namespace Engelking

universe u

variable {X : Type u}

/-- Engelking 1.2.8. On a set with more than one point, the operator `A ↦ A ∪ {x₀}` for
nonempty `A`, with `∅ ↦ ∅`, satisfies the closure axioms (CO1)-(CO4). -/
theorem pointClosureOp_closureOpAxioms [Nontrivial X] (x₀ : X) :
    ClosureOpAxioms (pointClosureOp x₀) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- (CO1)
    simp [pointClosureOp]
  · -- (CO2)
    intro A
    by_cases hA : A = ∅
    · simp [pointClosureOp, hA]
    · simp only [pointClosureOp, hA, ↓reduceIte]
      exact subset_union_left
  · -- (CO3): split on whether `A` and `B` are empty
    intro A B
    by_cases hA : A = ∅
    · subst hA
      simp [pointClosureOp]
    by_cases hB : B = ∅
    · subst hB
      simp [pointClosureOp]
    have hAB : A ∪ B ≠ ∅ := fun h =>
      hA (eq_empty_of_subset_empty (by rw [← h]; exact subset_union_left))
    simp only [pointClosureOp, hA, hB, hAB, ↓reduceIte]
    ext x
    simp only [mem_union, mem_singleton_iff]
    tauto
  · -- (CO4): `A ∪ {x₀}` is nonempty whenever it is used
    intro A
    by_cases hA : A = ∅
    · simp [pointClosureOp, hA]
    have hne : A ∪ {x₀} ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x₀, Set.mem_union_right A rfl⟩
    simp only [pointClosureOp, hA, hne, ↓reduceIte]
    ext x
    simp only [mem_union, mem_singleton_iff]
    tauto

/-- Engelking 1.2.8. In the topology generated by the closure operator `A ↦ A ∪ {x₀}`,
the one-point set `{x₀}` is closed. -/
theorem isClosed_singleton_pointClosureOp [Nontrivial X] (x₀ : X) :
    IsClosed[topologyOfClosureOp (pointClosureOp x₀)] ({x₀} : Set X) := by
  rw [(pointClosureOp_closureOpAxioms x₀).isClosed_topologyOfClosureOp_iff]
  simp [pointClosureOp]

/-- Engelking 1.2.8. In the topology generated by the closure operator `A ↦ A ∪ {x₀}`,
a one-point set is closed exactly when it is `{x₀}`. -/
theorem isClosed_singleton_pointClosureOp_iff [Nontrivial X] (x₀ y : X) :
    IsClosed[topologyOfClosureOp (pointClosureOp x₀)] ({y} : Set X) ↔ y = x₀ := by
  constructor
  · intro h
    by_contra hy
    rw [(pointClosureOp_closureOpAxioms x₀).isClosed_topologyOfClosureOp_iff] at h
    have hmem : x₀ ∈ pointClosureOp x₀ ({y} : Set X) := by
      simp [pointClosureOp]
    rw [h] at hmem
    exact hy (Set.mem_singleton_iff.1 hmem).symm
  · intro h
    subst h
    exact isClosed_singleton_pointClosureOp _

/-- Engelking 1.2.8. In the topology generated by the closure operator `A ↦ A ∪ {x₀}`,
every one-point set `{y}` with `y ≠ x₀` is not closed. -/
theorem not_isClosed_singleton_pointClosureOp_of_ne [Nontrivial X] (x₀ y : X) (hy : y ≠ x₀) :
    ¬ IsClosed[topologyOfClosureOp (pointClosureOp x₀)] ({y} : Set X) := by
  intro h
  rw [(pointClosureOp_closureOpAxioms x₀).isClosed_topologyOfClosureOp_iff] at h
  have hmem : x₀ ∈ pointClosureOp x₀ ({y} : Set X) := by
    simp [pointClosureOp]
  rw [h] at hmem
  exact hy (Set.mem_singleton_iff.1 hmem).symm

/-- Engelking 1.2.8. In the topology generated by the closure operator `A ↦ A ∪ {x₀}`,
every one-point set `{y}` with `y ≠ x₀` is open. -/
theorem isOpen_singleton_pointClosureOp_of_ne [Nontrivial X] (x₀ y : X) (hy : y ≠ x₀) :
    IsOpen[topologyOfClosureOp (pointClosureOp x₀)] ({y} : Set X) := by
  rw [(pointClosureOp_closureOpAxioms x₀).isOpen_topologyOfClosureOp_iff]
  have hx : x₀ ∈ ({y} : Set X)ᶜ := fun h => hy (Set.mem_singleton_iff.1 h).symm
  have hne : ({y} : Set X)ᶜ ≠ ∅ := Set.ne_empty_iff_nonempty.2 ⟨x₀, hx⟩
  simp only [pointClosureOp, hne, ↓reduceIte]
  exact union_eq_self_of_subset_right (Set.singleton_subset_iff.2 hx)

end Engelking

end I1_2_8

section I1_2_9

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.2.9. If an operator `I` on subsets of a set `X` satisfies (IO1)-(IO4), then the
family of its fixed points `{A | A = I A}` satisfies (O1)-(O3). -/
theorem isTopologyFamily_fixedPoints_of_interiorOp {X : Type u} {I : Set X → Set X}
    (hI : InteriorOpAxioms I) :
    IsTopologyFamily {A : Set X | A = I A} := by
  -- The fixed-point family is the same as the one in the glossary, up to the orientation of `=`.
  have hset : {A : Set X | A = I A} = {A : Set X | I A = A} := by
    ext A
    exact eq_comm
  rw [hset]
  exact hI.isTopologyFamily

/-- Engelking 1.2.9. Let `t` be a topology on `X` whose family of open sets is the family of
fixed points of an operator `I` satisfying (IO1)-(IO4). Then for every `A ⊆ X`, `I A` is the
interior of `A` in `t`. -/
theorem interior_eq_of_isOpen_iff_fixedPoints {X : Type u} {I : Set X → Set X}
    (hI : InteriorOpAxioms I) (t : TopologicalSpace X)
    (ht : ∀ U : Set X, IsOpen[t] U ↔ U = I U) (A : Set X) :
    @interior X t A = I A := by
  let _ : TopologicalSpace X := t
  -- `I A` is open: it is a fixed point of `I` by (IO4).
  have hIA : IsOpen (I A) := (ht _).2 (hI.io4 A).symm
  -- The interior of `A` is open, hence fixed by `I`.
  have hint : I (interior A) = interior A := ((ht _).1 isOpen_interior).symm
  apply subset_antisymm
  · -- interior A = I (interior A) ⊆ I A, by monotonicity of `I`.
    have h := hI.mono (interior_subset (s := A))
    rw [hint] at h
    exact h
  · -- `I A` is open and contained in `A`, hence lies in the interior.
    exact interior_maximal (hI.io2 A) hIA

/-- Engelking 1.2.9, specialised to the topology generated by `I`: for every `A ⊆ X`, `I A` is the
interior of `A` in the topology generated by the interior operator `I`. -/
theorem interior_eq_topologyOfInteriorOp {X : Type u} {I : Set X → Set X}
    (hI : InteriorOpAxioms I) (A : Set X) :
    @interior X (topologyOfInteriorOp I) A = I A :=
  hI.interior_eq A

end Engelking

end I1_2_9

section I1_2_D_closure_monotone

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.2.D.closure-monotone. Formula (1): if an operator `cl` on subsets of `X` satisfies
the additivity condition (CO3), then taking `cl` preserves inclusion, so `A ⊆ B` gives
`cl A ⊆ cl B`. -/
theorem closureOp_subset_closureOp_of_subset {X : Type u} (cl : Set X → Set X)
    (h : ∀ A B : Set X, cl (A ∪ B) = cl A ∪ cl B) {A B : Set X} (hAB : A ⊆ B) :
    cl A ⊆ cl B := by
  -- By (CO3), cl A ∪ cl B = cl (A ∪ B), and A ∪ B = B since A ⊆ B.
  -- So cl B already contains cl A.
  have hcl : cl A ∪ cl B = cl B := by
    rw [← h A B, Set.union_eq_right.mpr hAB]
  intro x hx
  have hx' : x ∈ cl A ∪ cl B := Or.inl hx
  rwa [hcl] at hx'

end Engelking

end I1_2_D_closure_monotone

section I1_3_1

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.1. A point `x` lies in the boundary `Fr A` exactly when every neighbourhood `U`
of `x` meets both `A` and its complement. -/
theorem mem_frontier_iff_forall_isNbhd_meets {X : Type u} [TopologicalSpace X] {x : X} {A : Set X} :
    x ∈ frontier A ↔ ∀ U : Set X, IsNbhd x U → U ∩ A ≠ ∅ ∧ U \ A ≠ ∅ := by
  -- The glossary already gives the neighbourhood form with `Set.Nonempty`; translate to `≠ ∅`.
  constructor
  · intro h U hU
    obtain ⟨h1, h2⟩ := mem_frontier_iff_forall_isNbhd.1 h U hU
    exact ⟨Set.ne_empty_iff_nonempty.2 h1, Set.ne_empty_iff_nonempty.2 h2⟩
  · intro h
    refine mem_frontier_iff_forall_isNbhd.2 fun U hU => ?_
    obtain ⟨h1, h2⟩ := h U hU
    exact ⟨Set.ne_empty_iff_nonempty.1 h1, Set.ne_empty_iff_nonempty.1 h2⟩

/-- Engelking 1.3.1 (the parenthetical equivalent form). For a base `B` at the point `x`, a point
`x` lies in the boundary `Fr A` exactly when every member `U` of `B` meets both `A` and its
complement. -/
theorem mem_frontier_iff_forall_isBaseAt_meets {X : Type u} [TopologicalSpace X] {x : X} {A : Set X}
    {B : Set (Set X)} (hB : IsBaseAt x B) :
    x ∈ frontier A ↔ ∀ U ∈ B, U ∩ A ≠ ∅ ∧ U \ A ≠ ∅ := by
  constructor
  · -- Every member of a base at `x` is a neighbourhood of `x`, so the first form applies.
    intro h U hU
    exact mem_frontier_iff_forall_isNbhd_meets.1 h U (hB.1 U hU)
  · -- Any neighbourhood `V` of `x` contains a base member `U`; the property for `U` passes to `V`.
    intro h
    refine mem_frontier_iff_forall_isNbhd_meets.2 fun V hV => ?_
    obtain ⟨U, hUB, -, hUV⟩ := hB.2 V hV
    obtain ⟨h1, h2⟩ := h U hUB
    have hI : U ∩ A ⊆ V ∩ A := fun y hy => ⟨hUV hy.1, hy.2⟩
    have hD : U \ A ⊆ V \ A := fun y hy => ⟨hUV hy.1, hy.2⟩
    exact ⟨Set.ne_empty_iff_nonempty.2 ((Set.ne_empty_iff_nonempty.1 h1).mono hI),
      Set.ne_empty_iff_nonempty.2 ((Set.ne_empty_iff_nonempty.1 h2).mono hD)⟩

end Engelking

end I1_3_1

section I1_3_2

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.2. The interior of a set is the set minus its boundary. -/
theorem interior_eq_diff_frontier {X : Type u} [TopologicalSpace X] (A : Set X) :
    interior A = A \ frontier A := by
  rw [self_sdiff_frontier]

/-- Engelking 1.3.2. The closure of a set is the set together with its boundary. -/
theorem closure_eq_union_frontier {X : Type u} [TopologicalSpace X] (A : Set X) :
    closure A = A ∪ frontier A :=
  (closure_eq_self_union_frontier A)

/-- Engelking 1.3.2. The boundary of a union lies in the union of the boundaries. -/
theorem frontier_union_subset {X : Type u} [TopologicalSpace X] (A B : Set X) :
    frontier (A ∪ B) ⊆ frontier A ∪ frontier B := by
  intro x hx
  rcases _root_.frontier_union_subset A B hx with h | h
  · exact Or.inl h.1
  · exact Or.inr h.2

/-- Engelking 1.3.2. The boundary of an intersection is contained in the union of two pieces:
the closure of one set meeting the boundary of the other, and vice versa. -/
theorem frontier_inter_subset {X : Type u} [TopologicalSpace X] (A B : Set X) :
    frontier (A ∩ B) ⊆ (closure A ∩ frontier B) ∪ (frontier A ∩ closure B) := by
  intro x hx
  rcases _root_.frontier_inter_subset A B hx with h | h
  · exact Or.inr h
  · exact Or.inl h

/-- Engelking 1.3.2. The boundary of the complement of a set equals the boundary of the set. -/
theorem frontier_univ_diff {X : Type u} [TopologicalSpace X] (A : Set X) :
    frontier (univ \ A) = frontier A := by
  rw [← compl_eq_univ_sdiff, frontier_compl]

/-- Engelking 1.3.2. The space is covered by the interior of a set, its boundary,
and the interior of its complement. -/
theorem univ_eq_interior_union_frontier_union_interior_compl {X : Type u} [TopologicalSpace X]
    (A : Set X) :
    (univ : Set X) = interior A ∪ frontier A ∪ interior (univ \ A) := by
  rw [← compl_eq_univ_sdiff, interior_compl]
  ext x
  simp only [mem_univ, mem_union, mem_compl_iff, frontier, mem_sdiff, true_iff]
  by_cases h1 : x ∈ interior A <;> by_cases h2 : x ∈ closure A <;> tauto

/-- Engelking 1.3.2. The boundary of a closure is contained in the boundary of the set. -/
theorem frontier_closure_subset {X : Type u} [TopologicalSpace X] (A : Set X) :
    frontier (closure A) ⊆ frontier A :=
  _root_.frontier_closure_subset

/-- Engelking 1.3.2. The boundary of an interior is contained in the boundary of the set. -/
theorem frontier_interior_subset {X : Type u} [TopologicalSpace X] (A : Set X) :
    frontier (interior A) ⊆ frontier A :=
  _root_.frontier_interior_subset

/-- Engelking 1.3.2. A set is open exactly when its boundary is its closure minus the set. -/
theorem isOpen_iff_frontier_eq_closure_diff {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsOpen A ↔ frontier A = closure A \ A := by
  constructor
  · intro h
    exact h.frontier_eq
  · intro h
    rw [← interior_eq_iff_isOpen, interior_eq_diff_frontier, h]
    ext x
    simp only [mem_sdiff]
    exact ⟨fun hx => hx.1, fun hx => ⟨hx, fun hc => hc.2 hx⟩⟩

/-- Engelking 1.3.2. A set is closed exactly when its boundary is the set minus its interior. -/
theorem isClosed_iff_frontier_eq_diff_interior {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsClosed A ↔ frontier A = A \ interior A := by
  constructor
  · intro h
    exact h.frontier_eq
  · intro h
    rw [← closure_eq_iff_isClosed, closure_eq_self_union_frontier, h]
    ext x
    simp only [mem_union, mem_sdiff]
    constructor
    · rintro (hx | hx)
      · exact hx
      · exact hx.1
    · exact Or.inl

/-- Engelking 1.3.2. A set is both open and closed exactly when its boundary is empty. -/
theorem isClopen_iff_frontier_eq_empty {X : Type u} [TopologicalSpace X] (A : Set X) :
    IsClopen A ↔ frontier A = ∅ :=
  _root_.isClopen_iff_frontier_eq_empty

end Engelking

end I1_3_2

section I1_3_3

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.3.3. A point lies in the derived set of `A` exactly when each of its
neighbourhoods contains a point of `A` other than the point itself. -/
theorem mem_derived_iff_forall_isNbhd_exists_ne {x : X} {A : Set X} :
    x ∈ derived A ↔ ∀ U : Set X, IsNbhd x U → ∃ y ∈ U, y ∈ A ∧ y ≠ x := by
  -- Reshuffle the bridge `mem_derived_iff_forall_isNbhd` (which groups `y ∈ U ∩ A`).
  rw [mem_derived_iff_forall_isNbhd]
  constructor
  · intro h U hU
    obtain ⟨y, ⟨hy1, hy2⟩, hy3⟩ := h U hU
    exact ⟨y, hy1, hy2, hy3⟩
  · intro h U hU
    obtain ⟨y, hy1, hy2, hy3⟩ := h U hU
    exact ⟨y, ⟨hy1, hy2⟩, hy3⟩

/-- Engelking 1.3.3. The same criterion may be checked on any base at the point: a point lies in
the derived set of `A` exactly when every member of a base at it contains a point of `A` other
than the point itself. -/
theorem mem_derived_iff_forall_isBaseAt_exists_ne {x : X} {A : Set X} {B : Set (Set X)}
    (hB : IsBaseAt x B) :
    x ∈ derived A ↔ ∀ U ∈ B, ∃ y ∈ U, y ∈ A ∧ y ≠ x := by
  constructor
  · -- Members of a base are neighbourhoods, so the neighbourhood criterion applies to them.
    intro h U hU
    exact mem_derived_iff_forall_isNbhd_exists_ne.1 h U (hB.1 U hU)
  · -- Any neighbourhood contains a base member `U ∋ x`, which contains the witness.
    intro h
    refine mem_derived_iff_forall_isNbhd_exists_ne.2 fun V hV => ?_
    obtain ⟨U, hUB, -, hUV⟩ := hB.2 V hV
    obtain ⟨y, hyU, hyA, hyx⟩ := h U hUB
    exact ⟨y, hUV hyU, hyA, hyx⟩

end Engelking

end I1_3_3

section I1_3_4

open Set Topology

namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.3.4. The closure of a set is the set together with its derived set. -/
theorem closure_eq_union_derived (A : Set X) : closure A = A ∪ derived A := by
  rw [derived_eq_derivedSet, closure_eq_self_union_derivedSet]

/-- Engelking 1.3.4. The derived set operator is monotone with respect to inclusion. -/
theorem derived_mono {A B : Set X} (hAB : A ⊆ B) : derived A ⊆ derived B := by
  rw [derived_eq_derivedSet, derived_eq_derivedSet]
  exact derivedSet_mono _ _ hAB

/-- Engelking 1.3.4. The derived set of a union of two sets is the union of their derived sets. -/
theorem derived_union (A B : Set X) : derived (A ∪ B) = derived A ∪ derived B := by
  simp only [derived_eq_derivedSet]
  exact derivedSet_union A B

/-- Engelking 1.3.4. The union of the derived sets of an indexed family of sets is contained in
the derived set of the union of the family. -/
theorem iUnion_derived_subset_derived_iUnion {S : Type*} (A : S → Set X) :
    (⋃ s, derived (A s)) ⊆ derived (⋃ s, A s) := by
  intro x hx
  obtain ⟨s, hs⟩ := mem_iUnion.1 hx
  rw [derived_eq_derivedSet] at hs ⊢
  exact derivedSet_mono _ _ (subset_iUnion A s) hs

end Engelking

end I1_3_4

section I1_3_5

open Set Topology
namespace Engelking

universe u

variable {X : Type u} [TopologicalSpace X]

/-- Engelking 1.3.5. Density of a set, characterised by meeting every non-empty open set. -/
theorem dense_iff_forall_isOpen_nonempty_exists_mem_mem (A : Set X) :
    Dense A ↔ ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x, x ∈ U ∧ x ∈ A := by
  -- Mathlib's `dense_iff_inter_open` is exactly this, with the intersection written as a set.
  rw [dense_iff_inter_open]
  rfl

/-- Engelking 1.3.5. Co-density of a set, characterised by every non-empty open set
containing a point outside the set. -/
theorem coDense_iff_forall_isOpen_nonempty_exists_mem_compl (A : Set X) :
    Engelking.CoDense A ↔ ∀ U : Set X, IsOpen U → U.Nonempty → ∃ x, x ∈ U ∧ x ∈ Aᶜ := by
  -- Co-dense means the complement is dense; then apply the density case.
  rw [coDense_iff_dense_compl, dense_iff_inter_open]
  rfl

/-- Engelking 1.3.5. Nowhere density of a set, characterised by every non-empty open set
containing a non-empty open subset disjoint from the set. -/
theorem nowhereDense_iff_forall_isOpen_nonempty_exists_open_subset_disjoint (A : Set X) :
    Engelking.NowhereDense A ↔
      ∀ U : Set X, IsOpen U → U.Nonempty →
        ∃ V : Set X, IsOpen V ∧ V.Nonempty ∧ V ⊆ U ∧ Disjoint V A := by
  constructor
  · intro h U hU hne
    -- Nowhere dense: `(closure A)ᶜ` is dense, so `U` meets it.
    have hd : Dense (closure A)ᶜ := coDense_iff_dense_compl.1 h
    obtain ⟨x, hxU, hxc⟩ := dense_iff_inter_open.1 hd U hU hne
    -- Take `V = U \ closure A`: open, non-empty, inside `U`, and missing `A`.
    refine ⟨U ∩ (closure A)ᶜ, hU.inter isClosed_closure.isOpen_compl, ⟨x, hxU, hxc⟩,
      inter_subset_left, ?_⟩
    exact Set.disjoint_left.2 fun y hy hyA => hy.2 (subset_closure hyA)
  · intro H
    -- Show `(closure A)ᶜ` is dense by checking it meets every non-empty open `U`.
    have hd : Dense (closure A)ᶜ := by
      refine dense_iff_inter_open.2 fun U hU hne => ?_
      obtain ⟨V, hV, ⟨x, hxV⟩, hVU, hVA⟩ := H U hU hne
      have hxc : x ∉ closure A := fun hc => by
        obtain ⟨y, hyV, hyA⟩ := mem_closure_iff.1 hc V hV hxV
        exact Set.disjoint_left.1 hVA hyV hyA
      exact ⟨x, hVU hxV, hxc⟩
    exact coDense_iff_dense_compl.2 hd

end Engelking

end I1_3_5

section I1_3_6

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.6. If a set `A` is dense in a space `X`, then for every open set `U` of `X`
the closure of `U` equals the closure of `U ∩ A`. -/
theorem closure_eq_closure_inter_of_dense {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : Dense A) {U : Set X} (hU : IsOpen U) :
    closure U = closure (U ∩ A) := by
  apply Set.Subset.antisymm
  · -- Take `x` in `closure U` and an open `W ∋ x`. Then `W ∩ U` is open and non-empty,
    -- so by 1.3.5 (density) it meets `A`, which gives `W ∩ (U ∩ A) ≠ ∅`.
    intro x hx
    rw [mem_closure_iff]
    intro W hW hxW
    have hopen : IsOpen (W ∩ U) := hW.inter hU
    have hne : (W ∩ U).Nonempty := mem_closure_iff.1 hx W hW hxW
    obtain ⟨z, hzWU, hzA⟩ :=
      (dense_iff_forall_isOpen_nonempty_exists_mem_mem A).1 hA (W ∩ U) hopen hne
    exact ⟨z, hzWU.1, hzWU.2, hzA⟩
  · -- The reverse inclusion is monotonicity of closure, since `U ∩ A ⊆ U`.
    exact closure_mono Set.inter_subset_left

end Engelking

end I1_3_6

section I1_3_7

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.7. For every topological space, the density is at most the weight. -/
theorem density_le_weight (X : Type u) [TopologicalSpace X] :
    density X ≤ weight X := by
  -- Take a base `B` with `|B| = w(X)`.
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  -- Pick one point in each non-empty member of `B`; the picked points form `A`.
  let T := {U : B // (U : Set X).Nonempty}
  let f : T → X := fun p => p.2.some
  have hA : Dense (Set.range f) := by
    rw [dense_iff_inter_open]
    intro V hV hVne
    obtain ⟨x, hxV⟩ := hVne
    -- A base member `U` with `x ∈ U ⊆ V` exists.
    obtain ⟨U, hUB, hxU, hUV⟩ :=
      (isBase_iff_isTopologicalBasis.1 hB).exists_subset_of_mem_open hxV hV
    have hUne : (U : Set X).Nonempty := ⟨x, hxU⟩
    let p : T := ⟨⟨U, hUB⟩, hUne⟩
    exact ⟨f p, hUV hUne.some_mem, p, rfl⟩
  -- `|A| ≤ |T| ≤ |B| = w(X)`.
  have hcardA : Cardinal.mk (Set.range f) ≤ Cardinal.mk B :=
    (Cardinal.mk_range_le).trans (Cardinal.mk_subtype_le _)
  exact (density_le_iff (X := X)).2 ⟨Set.range f, hA, hcardA.trans hcard.le⟩

end Engelking

end I1_3_7

section I1_3_8

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.8. A topological space satisfying the second axiom of countability is
separable, in the sense of the glossary's `Separable`. -/
theorem separable_of_secondCountable {X : Type u} [TopologicalSpace X] (h : SecondCountable X) :
    Separable X := by
  -- Unfold: we need `d(X) ≤ ℵ₀`.
  unfold Separable
  -- By 1.3.7 the density is at most the weight, and the weight is at most `ℵ₀`
  -- by the second axiom of countability.
  exact (density_le_weight X).trans h

end Engelking

end I1_3_8

section I1_3_9

open Set Topology
namespace Engelking

universe u

-- LOCAL DEF: the rational numbers as a subset of the real line. Used for the rationals of `ℝ`
-- and of the Sorgenfrey line (the latter has the same underlying set as `ℝ`).
/-- The set of rational numbers, as a subset of `ℝ`. -/
def ratSet : Set ℝ := Set.range ((↑) : ℚ → ℝ)

-- LOCAL DEF: the irrational numbers, as the complement of the rationals in `ℝ`.
/-- The set of irrational numbers, as a subset of `ℝ`. -/
def irratSet : Set ℝ := ratSetᶜ

/-! ### Real-number helpers -/

private lemma inv_nat_pos {i : ℕ} (hi : 0 < i) : (0 : ℝ) < 1 / (i : ℝ) :=
  one_div_pos.2 (by exact_mod_cast hi)

/-- Approximating a point of `ℝ²` by a point with rational coordinates. -/
private lemma rat_near (c1 c2 ε : ℝ) (hε : 0 < ε) :
    ∃ q1 q2 : ℚ, (↑q1 - c1) ^ 2 + (↑q2 - c2) ^ 2 < ε ^ 2 := by
  obtain ⟨q1, h1, h1'⟩ := exists_rat_btwn (show c1 - ε / 2 < c1 + ε / 2 by linarith)
  obtain ⟨q2, h2, h2'⟩ := exists_rat_btwn (show c2 - ε / 2 < c2 + ε / 2 by linarith)
  refine ⟨q1, q2, ?_⟩
  have a1 : (↑q1 - c1) ^ 2 < (ε / 2) ^ 2 := by nlinarith
  have a2 : (↑q2 - c2) ^ 2 < (ε / 2) ^ 2 := by nlinarith
  nlinarith [sq_nonneg ε]

/-- If `x > 0`, `0 ≤ ε ≤ x` and `(y - x)² < ε²`, then `y > 0`. -/
private lemma lower_pos {x y ε : ℝ} (hx : 0 < x) (hε : 0 ≤ ε) (hεx : ε ≤ x)
    (h : (y - x) ^ 2 < ε ^ 2) : 0 < y := by
  by_contra hy
  push Not at hy
  nlinarith [mul_nonneg hx.le (neg_nonneg.2 hy), sq_nonneg y, mul_le_mul hεx hεx hε hx.le]

/-- A Cauchy–Schwarz type estimate for sums of vectors in `ℝ²` (squared form). -/
private lemma cross_lt {u1 u2 w1 w2 p q : ℝ} (hp : 0 ≤ p) (hq : 0 ≤ q)
    (hu : u1 ^ 2 + u2 ^ 2 ≤ p ^ 2) (hw : w1 ^ 2 + w2 ^ 2 < q ^ 2) :
    (u1 + w1) ^ 2 + (u2 + w2) ^ 2 < (p + q) ^ 2 := by
  have hcs : (u1 * w1 + u2 * w2) ^ 2 ≤ (u1 ^ 2 + u2 ^ 2) * (w1 ^ 2 + w2 ^ 2) := by
    nlinarith [sq_nonneg (u1 * w2 - u2 * w1)]
  have hprod : (u1 ^ 2 + u2 ^ 2) * (w1 ^ 2 + w2 ^ 2) ≤ p ^ 2 * q ^ 2 :=
    mul_le_mul hu hw.le (by positivity) (by positivity)
  have hsq : (u1 * w1 + u2 * w2) ^ 2 ≤ (p * q) ^ 2 := by
    rw [mul_pow]; linarith
  have hdot : u1 * w1 + u2 * w2 ≤ p * q := by
    nlinarith [mul_nonneg hp hq]
  nlinarith

/-- Given a disc of radius `R` about `(c, d)` containing `(a, b)`, a small disc about `(a, b)`
lies in the bigger disc. -/
private lemma exists_ball_sub {a b c d R : ℝ} (hR : 0 < R)
    (h : (a - c) ^ 2 + (b - d) ^ 2 < R ^ 2) :
    ∃ j : ℕ, 0 < j ∧ ∀ z1 z2 : ℝ, (z1 - a) ^ 2 + (z2 - b) ^ 2 < (1 / (j : ℝ)) ^ 2 →
      (z1 - c) ^ 2 + (z2 - d) ^ 2 < R ^ 2 := by
  set p := Real.sqrt ((a - c) ^ 2 + (b - d) ^ 2) with hp_def
  have hp0 : 0 ≤ p := Real.sqrt_nonneg _
  have hp2 : p ^ 2 = (a - c) ^ 2 + (b - d) ^ 2 := Real.sq_sqrt (by positivity)
  have hpR : p < R := by nlinarith
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt (sub_pos.2 hpR)
  refine ⟨n + 1, Nat.succ_pos n, fun z1 z2 hz => ?_⟩
  have hq : 1 / ((n + 1 : ℕ) : ℝ) < R - p := by push_cast; exact hn
  have hq0 : 0 ≤ 1 / ((n + 1 : ℕ) : ℝ) := by positivity
  have key := cross_lt (u1 := a - c) (u2 := b - d) (w1 := z1 - a) (w2 := z2 - b) hp0 hq0
    hp2.symm.le hz
  have e1 : (a - c) + (z1 - a) = z1 - c := by ring
  have e2 : (b - d) + (z2 - b) = z2 - d := by ring
  rw [e1, e2] at key
  have hsum : p + 1 / ((n + 1 : ℕ) : ℝ) < R := by linarith
  have hsum0 : 0 ≤ p + 1 / ((n + 1 : ℕ) : ℝ) := by linarith
  nlinarith

/-- If `z` lies in the tangent disc of radius `ρ` at `a` (on the line `b = 0`), then `z` is
within distance `2ρ` of the point `(a, 0)` in squared form. -/
private lemma tangent_pos {a ρ z1 z2 : ℝ} (hρ : 0 < ρ)
    (h : (z1 - a) ^ 2 + (z2 - ρ) ^ 2 < ρ ^ 2) : 0 < z2 := by
  by_contra hc
  push Not at hc
  nlinarith [sq_nonneg (z1 - a), sq_nonneg z2, mul_nonneg hρ.le (neg_nonneg.2 hc)]

private lemma tangent_sq_le {a ρ z1 z2 : ℝ} (hρ : 0 < ρ)
    (h : (z1 - a) ^ 2 + (z2 - ρ) ^ 2 < ρ ^ 2) : (z1 - a) ^ 2 + (z2 - 0) ^ 2 < (2 * ρ) ^ 2 := by
  have hz : 0 < z2 := tangent_pos hρ h
  have hlt : z2 < 2 * ρ := by nlinarith
  nlinarith [mul_lt_mul_of_pos_left hlt hρ]

/-! ### Discrete spaces -/

/-- Engelking 1.3.9. In a discrete space every boundary is empty. -/
theorem frontier_eq_empty_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : frontier A = ∅ :=
  (isClopen_discrete A).frontier_eq

/-- Engelking 1.3.9. In a discrete space every derived set is empty. -/
theorem derived_eq_empty_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : Engelking.derived A = ∅ := by
  ext x
  simp only [Set.mem_empty_iff_false, iff_false]
  rw [mem_derived_iff, (isClosed_discrete _).closure_eq]
  intro h
  exact h.2 rfl

/-- Engelking 1.3.9. In a discrete space, a set is dense only if it is the whole space. -/
theorem dense_iff_eq_univ_of_discrete {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : Dense A ↔ A = univ := by
  rw [dense_iff_closure_eq, (isClosed_discrete _).closure_eq]

/-- Engelking 1.3.9. A discrete space is separable iff its cardinality is at most `ℵ₀`. -/
theorem separable_iff_card_le_aleph0_of_discrete {X : Type u} [TopologicalSpace X]
    [DiscreteTopology X] : Engelking.Separable X ↔ Cardinal.mk X ≤ Cardinal.aleph0 := by
  rw [Engelking.separable_iff, Cardinal.mk_le_aleph0_iff]
  constructor
  · intro h
    obtain ⟨s, hs, hd⟩ := h.exists_countable_dense
    have hsu : s = univ := (dense_iff_eq_univ_of_discrete s).1 hd
    rw [hsu] at hs
    exact Set.countable_univ_iff.1 hs
  · intro h
    exact ⟨⟨univ, Set.countable_univ_iff.2 h, dense_univ⟩⟩

/-! ### The real line, rationals and irrationals -/

/-- Engelking 1.3.9. The rationals are dense in the real line. -/
theorem dense_ratSet_real : Dense ratSet :=
  Rat.denseRange_cast

/-- Engelking 1.3.9. The rationals are co-dense in the real line. -/
theorem coDense_ratSet_real : Engelking.CoDense ratSet := by
  unfold Engelking.CoDense
  rw [← compl_eq_univ_sdiff]
  exact dense_irrational

/-- Engelking 1.3.9. The irrationals are dense in the real line. -/
theorem dense_irratSet_real : Dense irratSet :=
  dense_irrational

/-- Engelking 1.3.9. The irrationals are co-dense in the real line. -/
theorem coDense_irratSet_real : Engelking.CoDense irratSet := by
  unfold Engelking.CoDense
  rw [← compl_eq_univ_sdiff]
  unfold irratSet
  rw [compl_compl]
  exact Rat.denseRange_cast

/-! ### The Sorgenfrey line -/

/-- A point of an open set of the Sorgenfrey line lies in a basic interval `[a, q[` inside the set. -/
private lemma sorg_nbhd_I1_3_9 {U : Set SorgenfreyLine} (hU : IsOpen U) {x : ℝ}
    (hx : x ∈ (U : Set ℝ)) :
    ∃ a : ℝ, ∃ q : ℚ, a ≤ x ∧ x < q ∧ Set.Ico a q ⊆ (U : Set ℝ) := by
  obtain ⟨A, hA, hUA⟩ := (isOpen_sorgenfreyLine_iff U).1 hU
  have hxA : x ∈ ⋃₀ A := by rw [← hUA]; exact hx
  obtain ⟨B, hBA, hxB⟩ := Set.mem_sUnion.1 hxA
  obtain ⟨a, q, -, rfl⟩ := hA hBA
  refine ⟨a, q, hxB.1, hxB.2, ?_⟩
  rw [hUA]
  exact Set.subset_sUnion_of_mem hBA

/-- Engelking 1.3.9. The rationals are dense in the Sorgenfrey line. -/
theorem dense_ratSet_sorgenfrey : @Dense SorgenfreyLine _ (ratSet : Set SorgenfreyLine) := by
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd_I1_3_9 hU hx
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hxq
  exact ⟨(r : ℝ), hsub ⟨hax.trans hr1.le, hr2⟩, ⟨r, rfl⟩⟩

/-- Engelking 1.3.9. The irrationals are dense in the Sorgenfrey line. -/
theorem dense_irratSet_sorgenfrey : @Dense SorgenfreyLine _ (irratSet : Set SorgenfreyLine) := by
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd_I1_3_9 hU hx
  obtain ⟨z, hz, hxz, hzq⟩ := exists_irrational_btwn hxq
  exact ⟨z, hsub ⟨hax.trans hxz.le, hzq⟩, hz⟩

/-- Engelking 1.3.9. The rationals are co-dense in the Sorgenfrey line. -/
theorem coDense_ratSet_sorgenfrey : @Engelking.CoDense SorgenfreyLine _ (ratSet : Set SorgenfreyLine) := by
  unfold Engelking.CoDense
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd_I1_3_9 hU hx
  obtain ⟨z, hz, hxz, hzq⟩ := exists_irrational_btwn hxq
  exact ⟨z, hsub ⟨hax.trans hxz.le, hzq⟩, mem_univ _, hz⟩

/-- Engelking 1.3.9. The irrationals are co-dense in the Sorgenfrey line. -/
theorem coDense_irratSet_sorgenfrey : @Engelking.CoDense SorgenfreyLine _ (irratSet : Set SorgenfreyLine) := by
  unfold Engelking.CoDense
  refine dense_iff_inter_open.2 ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨a, q, hax, hxq, hsub⟩ := sorg_nbhd_I1_3_9 hU hx
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hxq
  exact ⟨(r : ℝ), hsub ⟨hax.trans hr1.le, hr2⟩, mem_univ _, fun h => h ⟨r, rfl⟩⟩

/-! ### The Niemytzki plane

The topology of the Niemytzki plane is generated by `niemytzkiNbhd`.  The axioms (BP1)-(BP3) for
that neighbourhood system are proved here directly (they are not taken from Example 1.2.4). -/

private lemma mem_niem_iff {x : NiemytzkiPlane} {V : Set NiemytzkiPlane} :
    V ∈ niemytzkiNbhd x ↔
      (x.1.2 = 0 ∧ ∃ i : ℕ, 0 < i ∧ V = tangentDisc x.1.1 (1 / (i : ℝ)) ∪ {x}) ∨
      (0 < x.1.2 ∧ ∃ i : ℕ, 0 < i ∧ V = centredDisc x (1 / (i : ℝ))) := Iff.rfl

private lemma mem_niem_L1 {x : NiemytzkiPlane} (hx : x.1.2 = 0) {V : Set NiemytzkiPlane} :
    V ∈ niemytzkiNbhd x ↔ ∃ i : ℕ, 0 < i ∧ V = tangentDisc x.1.1 (1 / (i : ℝ)) ∪ {x} := by
  rw [mem_niem_iff]
  constructor
  · rintro (⟨_, h⟩ | ⟨h, _⟩)
    · exact h
    · exact absurd hx h.ne'
  · exact fun h => Or.inl ⟨hx, h⟩

private lemma mem_niem_L2 {x : NiemytzkiPlane} (hx : 0 < x.1.2) {V : Set NiemytzkiPlane} :
    V ∈ niemytzkiNbhd x ↔ ∃ i : ℕ, 0 < i ∧ V = centredDisc x (1 / (i : ℝ)) := by
  rw [mem_niem_iff]
  constructor
  · rintro (⟨h, _⟩ | ⟨_, h⟩)
    · exact absurd h hx.ne'
    · exact h
  · exact fun h => Or.inr ⟨hx, h⟩

private lemma mem_tangent {a r : ℝ} {z : NiemytzkiPlane} :
    z ∈ tangentDisc a r ↔ (z.1.1 - a) ^ 2 + (z.1.2 - r) ^ 2 < r ^ 2 := Iff.rfl

private lemma mem_centred {x z : NiemytzkiPlane} {r : ℝ} :
    z ∈ centredDisc x r ↔ (z.1.1 - x.1.1) ^ 2 + (z.1.2 - x.1.2) ^ 2 < r ^ 2 := Iff.rfl

private lemma tangent_mono {a r r' : ℝ} {z : NiemytzkiPlane} (hr' : r' ≤ r)
    (h : z ∈ tangentDisc a r') : z ∈ tangentDisc a r := by
  have hz : (0 : ℝ) ≤ z.1.2 := z.2
  have h' : (z.1.1 - a) ^ 2 + (z.1.2 - r') ^ 2 < r' ^ 2 := h
  show (z.1.1 - a) ^ 2 + (z.1.2 - r) ^ 2 < r ^ 2
  nlinarith [mul_nonneg hz (sub_nonneg.2 hr')]

private lemma centred_mono {x : NiemytzkiPlane} {r r' : ℝ} (hr : r' ≤ r) (hr' : 0 ≤ r') :
    centredDisc x r' ⊆ centredDisc x r := by
  intro z hz
  have h' := mem_centred.1 hz
  have h2 : r' ^ 2 ≤ r ^ 2 := by nlinarith
  exact mem_centred.2 (lt_of_lt_of_le h' h2)

/-- The neighbourhood system `niemytzkiNbhd` satisfies (BP1)-(BP3). -/
private lemma niem_BP : NbhdSystemAxioms niemytzkiNbhd where
  nonempty := by
    intro x
    rcases x.2.eq_or_lt with h | h
    · exact ⟨_, (mem_niem_L1 h.symm).2 ⟨1, one_pos, rfl⟩⟩
    · exact ⟨_, (mem_niem_L2 h).2 ⟨1, one_pos, rfl⟩⟩
  mem := by
    intro x U hU
    rcases mem_niem_iff.1 hU with ⟨_, i, _, rfl⟩ | ⟨h, i, hi, rfl⟩
    · exact Set.mem_union_right _ (Set.mem_singleton x)
    · refine mem_centred.2 ?_
      have h1 := pow_pos (inv_nat_pos hi) 2
      have e : (x.1.1 - x.1.1) ^ 2 + (x.1.2 - x.1.2) ^ 2 = 0 := by ring
      rw [e]
      exact h1
  trans := by
    intro x y U hxU hU
    rcases mem_niem_iff.1 hU with ⟨hy, i, hi, rfl⟩ | ⟨hy, i, hi, rfl⟩
    · have hr := inv_nat_pos hi
      rcases hxU with hxT | hxy
      · have hx2 : 0 < x.1.2 := tangent_pos hr (mem_tangent.1 hxT)
        obtain ⟨j, hj, hball⟩ := exists_ball_sub hr (mem_tangent.1 hxT)
        refine ⟨centredDisc x (1 / (j : ℝ)), (mem_niem_L2 hx2).2 ⟨j, hj, rfl⟩, ?_⟩
        intro w hw
        exact Set.mem_union_left _ (mem_tangent.2 (hball _ _ (mem_centred.1 hw)))
      · rw [mem_singleton_iff] at hxy
        refine ⟨tangentDisc y.1.1 (1 / (i : ℝ)) ∪ {y}, ?_, subset_rfl⟩
        rw [hxy]
        exact (mem_niem_L1 hy).2 ⟨i, hi, rfl⟩
    · have hr := inv_nat_pos hi
      obtain ⟨j, hj, hball⟩ := exists_ball_sub hr (mem_centred.1 hxU)
      rcases x.2.eq_or_lt with hx0 | hx0
      · refine ⟨tangentDisc x.1.1 (1 / ((2 * j : ℕ) : ℝ)) ∪ {x},
          (mem_niem_L1 hx0.symm).2 ⟨2 * j, by omega, rfl⟩, ?_⟩
        intro w hw
        rcases hw with hwT | hwx
        · have hρ : (0 : ℝ) < 1 / ((2 * j : ℕ) : ℝ) := inv_nat_pos (by omega)
          have h1 := tangent_sq_le hρ (mem_tangent.1 hwT)
          have h2 : 2 * (1 / ((2 * j : ℕ) : ℝ)) = 1 / (j : ℝ) := by
            have hj' : (j : ℝ) ≠ 0 := by positivity
            push_cast
            field_simp
          rw [h2] at h1
          have hxz : (w.1.1 - x.1.1) ^ 2 + (w.1.2 - x.1.2) ^ 2 < (1 / (j : ℝ)) ^ 2 := by
            rw [← hx0]
            exact h1
          exact mem_centred.2 (hball _ _ hxz)
        · rw [mem_singleton_iff] at hwx
          rw [hwx]
          exact hxU
      · refine ⟨centredDisc x (1 / (j : ℝ)), (mem_niem_L2 hx0).2 ⟨j, hj, rfl⟩, ?_⟩
        intro w hw
        exact mem_centred.2 (hball _ _ (mem_centred.1 hw))
  inter := by
    intro x U₁ h₁ U₂ h₂
    rcases x.2.eq_or_lt with hx0 | hx0
    · obtain ⟨i, hi, rfl⟩ := (mem_niem_L1 hx0.symm).1 h₁
      obtain ⟨i', hi', rfl⟩ := (mem_niem_L1 hx0.symm).1 h₂
      have hpos : (0 : ℝ) < (i : ℝ) := by exact_mod_cast hi
      have hpos' : (0 : ℝ) < (i' : ℝ) := by exact_mod_cast hi'
      have hle1 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i : ℝ) :=
        one_div_le_one_div_of_le hpos (by push_cast; linarith)
      have hle2 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i' : ℝ) :=
        one_div_le_one_div_of_le hpos' (by push_cast; linarith)
      refine ⟨tangentDisc x.1.1 (1 / ((i + i' : ℕ) : ℝ)) ∪ {x},
        (mem_niem_L1 hx0.symm).2 ⟨i + i', by omega, rfl⟩, ?_⟩
      intro z hz
      rw [Set.mem_union] at hz
      rcases hz with hzT | hzx
      · exact Set.mem_inter (Set.mem_union_left _ (tangent_mono hle1 hzT))
          (Set.mem_union_left _ (tangent_mono hle2 hzT))
      · rw [Set.mem_singleton_iff] at hzx
        rw [hzx]
        exact Set.mem_inter (Set.mem_union_right _ rfl) (Set.mem_union_right _ rfl)
    · obtain ⟨i, hi, rfl⟩ := (mem_niem_L2 hx0).1 h₁
      obtain ⟨i', hi', rfl⟩ := (mem_niem_L2 hx0).1 h₂
      have hpos : (0 : ℝ) < (i : ℝ) := by exact_mod_cast hi
      have hpos' : (0 : ℝ) < (i' : ℝ) := by exact_mod_cast hi'
      have hle1 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i : ℝ) :=
        one_div_le_one_div_of_le hpos (by push_cast; linarith)
      have hle2 : 1 / ((i + i' : ℕ) : ℝ) ≤ 1 / (i' : ℝ) :=
        one_div_le_one_div_of_le hpos' (by push_cast; linarith)
      refine ⟨centredDisc x (1 / ((i + i' : ℕ) : ℝ)),
        (mem_niem_L2 hx0).2 ⟨i + i', by omega, rfl⟩, ?_⟩
      intro z hz
      exact Set.mem_inter
        (centred_mono hle1 (by positivity) hz) (centred_mono hle2 (by positivity) hz)

/-- The open sets of the Niemytzki plane are the sets such that each point has a basic
neighbourhood inside them. -/
private lemma niem_isOpen_iff {U : Set NiemytzkiPlane} :
    IsOpen U ↔ ∀ x ∈ U, ∃ V ∈ niemytzkiNbhd x, V ⊆ U := by
  have key : IsOpen U ↔ IsOpen[topologyOfNbhdSystem niemytzkiNbhd] U := Iff.rfl
  rw [key, NbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff niem_BP]
  constructor
  · rintro ⟨A, hA, rfl⟩ x hx
    obtain ⟨W, hWA, hxW⟩ := Set.mem_sUnion.1 hx
    obtain ⟨y, hy⟩ := mem_iUnion.1 (hA hWA)
    obtain ⟨V, hV, hVW⟩ := niem_BP.trans x y W hxW hy
    exact ⟨V, hV, hVW.trans (Set.subset_sUnion_of_mem hWA)⟩
  · intro h
    refine ⟨{W | ∃ x ∈ U, W ∈ niemytzkiNbhd x ∧ W ⊆ U}, ?_, ?_⟩
    · rintro W ⟨x, -, hW, -⟩
      exact mem_iUnion.2 ⟨x, hW⟩
    · ext z
      constructor
      · intro hz
        obtain ⟨V, hV, hVU⟩ := h z hz
        exact ⟨V, ⟨z, hz, hV, hVU⟩, niem_BP.mem z V hV⟩
      · rintro ⟨W, ⟨x, -, -, hWU⟩, hzW⟩
        exact hWU hzW

private lemma niem_T_open {x : NiemytzkiPlane} (hx : x.1.2 = 0) {R : ℝ} (hR : 0 < R) :
    IsOpen (tangentDisc x.1.1 R ∪ {x}) := by
  rw [niem_isOpen_iff]
  rintro z (hzT | hzx)
  · have hz2 : 0 < z.1.2 := tangent_pos hR (mem_tangent.1 hzT)
    obtain ⟨j, hj, hball⟩ := exists_ball_sub hR (mem_tangent.1 hzT)
    refine ⟨centredDisc z (1 / (j : ℝ)), (mem_niem_L2 hz2).2 ⟨j, hj, rfl⟩, ?_⟩
    intro w hw
    exact Set.mem_union_left _ (mem_tangent.2 (hball _ _ (mem_centred.1 hw)))
  · rw [Set.mem_singleton_iff] at hzx
    rw [hzx]
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hR
    have hle : 1 / ((n + 1 : ℕ) : ℝ) ≤ R := by push_cast; exact hn.le
    refine ⟨tangentDisc x.1.1 (1 / ((n + 1 : ℕ) : ℝ)) ∪ {x},
      (mem_niem_L1 hx).2 ⟨n + 1, Nat.succ_pos n, rfl⟩, ?_⟩
    intro w hw
    rcases hw with hwT | hwx
    · exact Set.mem_union_left _ (tangent_mono hle hwT)
    · rw [Set.mem_singleton_iff] at hwx
      rw [hwx]
      exact Set.mem_union_right _ rfl

/-- The half-plane `L₂ = {b > 0}` is open in the Niemytzki plane. -/
private lemma niem_L2_isOpen : IsOpen niemytzkiL2 := by
  rw [niem_isOpen_iff]
  intro x hx
  have hx' : 0 < x.1.2 := hx
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx'
  have hr : 1 / ((n + 1 : ℕ) : ℝ) ≤ x.1.2 := by push_cast; exact hn.le
  have hr0 : (0 : ℝ) ≤ 1 / ((n + 1 : ℕ) : ℝ) := by positivity
  refine ⟨centredDisc x (1 / ((n + 1 : ℕ) : ℝ)), (mem_niem_L2 hx').2 ⟨n + 1, Nat.succ_pos n, rfl⟩, ?_⟩
  intro z hz
  have h' := mem_centred.1 hz
  have h2 : (z.1.2 - x.1.2) ^ 2 < (1 / ((n + 1 : ℕ) : ℝ)) ^ 2 := by
    nlinarith [sq_nonneg (z.1.1 - x.1.1)]
  show 0 < z.1.2
  exact lower_pos hx' hr0 hr h2

/-- Every non-empty open set of the Niemytzki plane meets `L₂`. -/
private lemma niem_meets_L2 {U : Set NiemytzkiPlane} (hU : IsOpen U) {x : NiemytzkiPlane}
    (hx : x ∈ U) : ∃ w ∈ U, 0 < w.1.2 := by
  rw [niem_isOpen_iff] at hU
  obtain ⟨V, hV, hVU⟩ := hU x hx
  rcases x.2.eq_or_lt with h0 | h0
  · obtain ⟨i, hi, rfl⟩ := (mem_niem_L1 h0.symm).1 hV
    have hr := inv_nat_pos hi
    let w : NiemytzkiPlane := ⟨(x.1.1, 1 / (i : ℝ)), hr.le⟩
    have hw : w ∈ tangentDisc x.1.1 (1 / (i : ℝ)) := by
      rw [mem_tangent]
      show (x.1.1 - x.1.1) ^ 2 + (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2
      nlinarith [mul_pos hr hr]
    exact ⟨w, hVU (Set.mem_union_left _ hw), hr⟩
  · exact ⟨x, hx, h0⟩

/-- Engelking 1.3.9. The set `L₂` is dense in the Niemytzki plane. -/
theorem dense_niemytzkiL2 : Dense niemytzkiL2 := by
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  obtain ⟨w, hwU, hw⟩ := niem_meets_L2 hU hx
  exact ⟨w, hwU, hw⟩

/-- Engelking 1.3.9. The line `L₁` is nowhere dense in the Niemytzki plane. -/
theorem nowhereDense_niemytzkiL1 : Engelking.NowhereDense niemytzkiL1 := by
  unfold Engelking.NowhereDense
  rw [coDense_iff_interior_eq_empty, Set.eq_empty_iff_forall_notMem]
  intro w hw
  obtain ⟨w', hw'O, hw'2⟩ := niem_meets_L2 isOpen_interior hw
  have hcl : w' ∈ closure niemytzkiL1 := interior_subset hw'O
  obtain ⟨z, hzL2, hzL1⟩ := mem_closure_iff.1 hcl niemytzkiL2 niem_L2_isOpen hw'2
  have h1 : 0 < z.1.2 := hzL2
  have h2 : z.1.2 = 0 := hzL1
  linarith

/-- Engelking 1.3.9. The derived set of `L₁` in the Niemytzki plane is empty. -/
theorem derived_niemytzkiL1_eq_empty : Engelking.derived niemytzkiL1 = ∅ := by
  ext x
  simp only [Set.mem_empty_iff_false, iff_false]
  rw [mem_derived_iff]
  intro hx
  rcases x.2.eq_or_lt with h0 | h0
  · obtain ⟨z, hzU, hz⟩ := mem_closure_iff.1 hx (tangentDisc x.1.1 1 ∪ {x})
      (niem_T_open h0.symm one_pos) (Set.mem_union_right _ rfl)
    have hzL1 : z.1.2 = 0 := ((Set.mem_sdiff z).1 hz).1
    have hzx : z ∉ ({x} : Set NiemytzkiPlane) := ((Set.mem_sdiff z).1 hz).2
    rcases hzU with hzT | hzX
    · have hpos : 0 < z.1.2 := tangent_pos one_pos (mem_tangent.1 hzT)
      linarith
    · exact absurd hzX hzx
  · obtain ⟨z, hzU, hz⟩ := mem_closure_iff.1 hx niemytzkiL2 niem_L2_isOpen h0
    have h1 : 0 < z.1.2 := hzU
    have h2 : z.1.2 = 0 := ((Set.mem_sdiff z).1 hz).1
    linarith

/-- Engelking 1.3.9. `L₂` is dense in itself. -/
theorem denseInItself_niemytzkiL2 : Engelking.DenseInItself niemytzkiL2 := by
  unfold Engelking.DenseInItself
  intro x hx
  have hx' : 0 < x.1.2 := hx
  rw [mem_derived_iff_forall_isNbhd]
  rintro U ⟨hUo, hxU⟩
  rw [niem_isOpen_iff] at hUo
  obtain ⟨V, hV, hVU⟩ := hUo x hxU
  obtain ⟨i, hi, rfl⟩ := (mem_niem_L2 hx').1 hV
  have hr := inv_nat_pos hi
  have hpos : (0 : ℝ) ≤ x.1.2 + 1 / (i : ℝ) / 2 := by linarith
  let y : NiemytzkiPlane := ⟨(x.1.1, x.1.2 + 1 / (i : ℝ) / 2), hpos⟩
  have hyV : y ∈ centredDisc x (1 / (i : ℝ)) := by
    rw [mem_centred]
    show (x.1.1 - x.1.1) ^ 2 + (x.1.2 + 1 / (i : ℝ) / 2 - x.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
    nlinarith [mul_pos hr hr]
  refine ⟨y, ⟨hVU hyV, ?_⟩, ?_⟩
  · show 0 < x.1.2 + 1 / (i : ℝ) / 2
    linarith
  · intro h
    have h2 : y.1.2 = x.1.2 := by rw [h]
    have h3 : y.1.2 = x.1.2 + 1 / (i : ℝ) / 2 := rfl
    linarith

/-- A countable dense subset of the Niemytzki plane: the points with rational coordinates. -/
private lemma niem_rat_dense :
    ∃ D : Set NiemytzkiPlane, D.Countable ∧ Dense D := by
  refine ⟨Set.range (fun p : {p : ℚ × ℚ // 0 ≤ p.2} =>
    (⟨((p.1.1 : ℝ), (p.1.2 : ℝ)), Rat.cast_nonneg.2 p.2⟩ : NiemytzkiPlane)),
    Set.countable_range _, ?_⟩
  rw [dense_iff_inter_open]
  rintro U hU ⟨x, hx⟩
  rw [niem_isOpen_iff] at hU
  obtain ⟨V, hV, hVU⟩ := hU x hx
  rcases x.2.eq_or_lt with h0 | h0
  · obtain ⟨i, hi, rfl⟩ := (mem_niem_L1 h0.symm).1 hV
    have hr := inv_nat_pos hi
    obtain ⟨q1, q2, hq⟩ := rat_near x.1.1 (1 / (i : ℝ)) (1 / (i : ℝ)) hr
    have hq2 : (0 : ℝ) < q2 := tangent_pos hr hq
    have hq2' : (0 : ℚ) < q2 := by exact_mod_cast hq2
    refine ⟨⟨((q1 : ℝ), (q2 : ℝ)), Rat.cast_nonneg.2 hq2'.le⟩,
      hVU (Set.mem_union_left _ (mem_tangent.2 hq)), ⟨⟨(q1, q2), hq2'.le⟩, rfl⟩⟩
  · obtain ⟨i, hi, rfl⟩ := (mem_niem_L2 h0).1 hV
    have hr := inv_nat_pos hi
    have hε : 0 < min (1 / (i : ℝ)) x.1.2 := lt_min hr h0
    obtain ⟨q1, q2, hq⟩ := rat_near x.1.1 x.1.2 _ hε
    have hq2 : (0 : ℝ) < q2 :=
      lower_pos h0 hε.le (min_le_right _ _) (by nlinarith [sq_nonneg ((q1 : ℝ) - x.1.1)])
    have hq2' : (0 : ℚ) < q2 := by exact_mod_cast hq2
    have hin : (q1 : ℝ) - x.1.1 = (q1 : ℝ) - x.1.1 := rfl
    refine ⟨⟨((q1 : ℝ), (q2 : ℝ)), Rat.cast_nonneg.2 hq2'.le⟩,
      hVU (mem_centred.2 ?_), ⟨⟨(q1, q2), hq2'.le⟩, rfl⟩⟩
    exact lt_of_lt_of_le hq (pow_le_pow_left₀ hε.le (min_le_left _ _) 2)

/-- Engelking 1.3.9. The Niemytzki plane is separable. -/
theorem separable_niemytzkiPlane : Engelking.Separable NiemytzkiPlane := by
  obtain ⟨D, hc, hd⟩ := niem_rat_dense
  exact Engelking.separable_iff.2 ⟨⟨D, hc, hd⟩⟩

/-! ### Example 1.1.8 -/

/-- Engelking 1.3.9 (Example 1.1.8). In the space of Example 1.1.8 (an infinite set with the
cofinite-at-a-point topology), the only accumulation point is the distinguished point `x₀`. -/
theorem derived_univ_cofiniteAtPoint {X : Type u} [Infinite X] (x₀ : X) :
    @Engelking.derived X (cofiniteAtPoint x₀) univ = {x₀} := by
  ext x
  have hinf : (univ \ {x} : Set X).Infinite := Set.infinite_univ.sdiff (Set.finite_singleton x)
  rw [@mem_derived_iff X (cofiniteAtPoint x₀), cofiniteAtPoint_closure_of_infinite x₀ hinf]
  simp

/-- Engelking 1.3.9 (Example 1.1.8). In the space of Example 1.1.8, every point other than `x₀`
is isolated. -/
theorem isIsolatedPoint_cofiniteAtPoint_of_ne {X : Type u} [Infinite X] (x₀ x : X)
    (hx : x ≠ x₀) : @Engelking.IsIsolatedPoint X (cofiniteAtPoint x₀) x := by
  unfold Engelking.IsIsolatedPoint Engelking.IsIsolatedPointOf
  refine ⟨Set.mem_univ x, ?_⟩
  rw [derived_univ_cofiniteAtPoint x₀]
  exact fun h => hx (Set.mem_singleton_iff.1 h)

/-! ### Separability -/

/-- Engelking 1.3.9. The real line is separable. -/
theorem separable_real : Engelking.Separable ℝ :=
  Engelking.separable_iff.2 ⟨⟨ratSet, Set.countable_range _, dense_ratSet_real⟩⟩

/-- Engelking 1.3.9. The interval `I = [0,1]` is separable. -/
theorem separable_unitInterval : Engelking.Separable unitInterval :=
  Engelking.separable_iff.2 inferInstance

/-- Engelking 1.3.9. The Sorgenfrey line is separable. -/
theorem separable_sorgenfreyLine : Engelking.Separable SorgenfreyLine :=
  Engelking.separable_iff.2 ⟨⟨ratSet, Set.countable_range _, dense_ratSet_sorgenfrey⟩⟩

end Engelking

end I1_3_9

section I1_3_D_BS_replacements

open Set Topology
namespace Engelking

universe u

/-! Small set-theoretic helpers, used to pass between a set and its complement
relative to the whole space. -/

theorem univ_diff_univ_diff_bsrep {X : Type u} (A : Set X) : univ \ (univ \ A) = A := by
  ext x
  simp

theorem univ_diff_iInter_bsrep {X : Type u} (A : ℕ → Set X) :
    univ \ (⋂ i, univ \ A i) = ⋃ i, A i := by
  ext x
  simp

theorem univ_diff_iUnion_bsrep {X : Type u} (A : ℕ → Set X) :
    univ \ (⋃ i, univ \ A i) = ⋂ i, A i := by
  ext x
  simp

theorem isOpen_univ_diff_of_isClosed_bsrep {X : Type u} [TopologicalSpace X] {F : Set X}
    (hF : IsClosed F) : IsOpen (univ \ F) := by
  rw [← compl_eq_univ_sdiff]
  exact hF.isOpen_compl

theorem isClosed_univ_diff_of_isOpen_bsrep {X : Type u} [TopologicalSpace X] {U : Set X}
    (hU : IsOpen U) : IsClosed (univ \ U) := by
  rw [← compl_eq_univ_sdiff]
  exact hU.isClosed_compl

/-- Engelking 1.3.D.BS-replacements. Under the complement condition (BS2), the pair (BS1') and
(BS2) carries the same content as the pair (BS1) and (BS2): a family containing all closed sets
and closed under complements is exactly one containing all open sets and closed under complements. -/
theorem bs1'_and_bs2_iff_bs1_and_bs2 {X : Type u} [TopologicalSpace X] (S : Set (Set X)) :
    ((∀ F : Set X, IsClosed F → F ∈ S) ∧ (∀ A : Set X, A ∈ S → univ \ A ∈ S)) ↔
      ((∀ U : Set X, IsOpen U → U ∈ S) ∧ (∀ A : Set X, A ∈ S → univ \ A ∈ S)) := by
  constructor
  · rintro ⟨h1, h2⟩
    refine ⟨fun U hU => ?_, h2⟩
    have h3 := h2 _ (h1 _ (isClosed_univ_diff_of_isOpen_bsrep hU))
    rwa [univ_diff_univ_diff_bsrep] at h3
  · rintro ⟨h1, h2⟩
    refine ⟨fun F hF => ?_, h2⟩
    have h3 := h2 _ (h1 _ (isOpen_univ_diff_of_isClosed_bsrep hF))
    rwa [univ_diff_univ_diff_bsrep] at h3

/-- Engelking 1.3.D.BS-replacements. Under the complement condition (BS2), the pair (BS2) and
(BS3') carries the same content as the pair (BS2) and (BS3): a family closed under complements
is closed under countable intersections exactly when it is closed under countable unions. -/
theorem bs2_and_bs3'_iff_bs2_and_bs3 {X : Type u} [TopologicalSpace X] (S : Set (Set X)) :
    ((∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋂ i, A i) ∈ S)) ↔
      ((∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋃ i, A i) ∈ S)) := by
  constructor
  · rintro ⟨h2, h3⟩
    refine ⟨h2, fun A hA => ?_⟩
    have h4 : univ \ (⋂ i, univ \ A i) ∈ S :=
      h2 _ (h3 (fun i => univ \ A i) (fun i => h2 _ (hA i)))
    rwa [univ_diff_iInter_bsrep] at h4
  · rintro ⟨h2, h3⟩
    refine ⟨h2, fun A hA => ?_⟩
    have h4 : univ \ (⋃ i, univ \ A i) ∈ S :=
      h2 _ (h3 (fun i => univ \ A i) (fun i => h2 _ (hA i)))
    rwa [univ_diff_iUnion_bsrep] at h4

/-- Engelking 1.3.D.BS-replacements. The family of Borel sets does not change if (BS1) is replaced
by (BS1'): it is the intersection of all families that contain the closed sets, are closed under
complements and under countable unions. -/
theorem borelSets_eq_sInter_of_bs1' {X : Type u} [TopologicalSpace X] :
    borelSets X =
      ⋂₀ {S : Set (Set X) | (∀ F : Set X, IsClosed F → F ∈ S) ∧
        (∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋃ i, A i) ∈ S)} := by
  refine Set.Subset.antisymm ?_ ?_
  · refine Set.subset_sInter fun S hS => ?_
    obtain ⟨h1, h2, h3⟩ := hS
    have hS' : BSConditions S :=
      ⟨((bs1'_and_bs2_iff_bs1_and_bs2 S).1 ⟨h1, h2⟩).1, h2, h3⟩
    exact borelSets_subset hS'
  · refine Set.sInter_subset_of_mem ?_
    rw [Set.mem_ofPred_eq]
    have hB := (bs1'_and_bs2_iff_bs1_and_bs2 (borelSets X)).2
      ⟨bsConditions_borelSets.bs1, bsConditions_borelSets.bs2⟩
    exact ⟨hB.1, hB.2, bsConditions_borelSets.bs3⟩

/-- Engelking 1.3.D.BS-replacements. The family of Borel sets does not change if (BS3) is replaced
by (BS3'): it is the intersection of all families that contain the open sets, are closed under
complements and under countable intersections. -/
theorem borelSets_eq_sInter_of_bs3' {X : Type u} [TopologicalSpace X] :
    borelSets X =
      ⋂₀ {S : Set (Set X) | (∀ U : Set X, IsOpen U → U ∈ S) ∧
        (∀ A : Set X, A ∈ S → univ \ A ∈ S) ∧
        (∀ A : ℕ → Set X, (∀ i, A i ∈ S) → (⋂ i, A i) ∈ S)} := by
  refine Set.Subset.antisymm ?_ ?_
  · refine Set.subset_sInter fun S hS => ?_
    obtain ⟨h1, h2, h3⟩ := hS
    have hS' : BSConditions S :=
      ⟨h1, h2, ((bs2_and_bs3'_iff_bs2_and_bs3 S).1 ⟨h2, h3⟩).2⟩
    exact borelSets_subset hS'
  · refine Set.sInter_subset_of_mem ?_
    rw [Set.mem_ofPred_eq]
    have hB := (bs2_and_bs3'_iff_bs2_and_bs3 (borelSets X)).2
      ⟨bsConditions_borelSets.bs2, bsConditions_borelSets.bs3⟩
    exact ⟨bsConditions_borelSets.bs1, hB.1, hB.2⟩

end Engelking

end I1_3_D_BS_replacements

section I1_3_D_F_sigma_intersection

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.F-sigma-intersection. The intersection of two `F_σ`-sets is again an
`F_σ`-set. -/
theorem isFsigma_inter {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsFsigma A) (hB : IsFsigma B) : IsFsigma (A ∩ B) := by
  -- Write `A = ⋃ E i` and `B = ⋃ F j` with closed pieces. Then `A ∩ B` is the union over all
  -- pairs `(i, j)` of the closed sets `E i ∩ F j`; pairs are coded by `ℕ` via `Nat.unpair`.
  obtain ⟨E, hE, rfl⟩ := hA
  obtain ⟨F, hF, rfl⟩ := hB
  refine ⟨fun n => E n.unpair.1 ∩ F n.unpair.2, fun n => (hE _).inter (hF _), ?_⟩
  ext x
  simp only [mem_iUnion, mem_inter_iff]
  constructor
  · rintro ⟨⟨i, hi⟩, ⟨j, hj⟩⟩
    exact ⟨Nat.pair i j, by simpa using hi, by simpa using hj⟩
  · rintro ⟨n, h1, h2⟩
    exact ⟨⟨_, h1⟩, ⟨_, h2⟩⟩

end Engelking

end I1_3_D_F_sigma_intersection

section I1_3_D_G_delta_union

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.G-delta-union. The union of two `G_δ`-sets is again a `G_δ`-set. -/
theorem isGδ_union_of_isGδ {X : Type u} [TopologicalSpace X] {A B : Set X}
    (hA : IsGδ A) (hB : IsGδ B) : IsGδ (A ∪ B) :=
  -- Mathlib's `IsGδ.union`: if A = ⋂ U_n and B = ⋂ V_m, then A ∪ B = ⋂ (n, m) (U_n ∪ V_m).
  hA.union hB

end Engelking

end I1_3_D_G_delta_union

section I1_3_D_borel_well_defined

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.borel-well-defined. The family of all subsets of a space satisfies (BS1)-(BS3). -/
theorem univ_bsConditions {X : Type u} [TopologicalSpace X] :
    BSConditions (univ : Set (Set X)) := by
  -- every condition only asks for membership in the family of all subsets, which is trivial
  exact ⟨fun _ _ => mem_univ _, fun _ _ => mem_univ _, fun _ _ => mem_univ _⟩

/-- Engelking 1.3.D.borel-well-defined. The common part of any collection of families satisfying
(BS1)-(BS3) again satisfies (BS1)-(BS3). -/
theorem bsConditions_sInter_of_forall {X : Type u} [TopologicalSpace X]
    (𝒞 : Set (Set (Set X))) (h𝒞 : ∀ S ∈ 𝒞, BSConditions S) :
    BSConditions (⋂₀ 𝒞) := by
  -- membership in an intersection means membership in each member, and each member satisfies
  -- the conditions, so we check them one family at a time
  refine ⟨fun U hU => mem_sInter.2 fun S hS => (h𝒞 S hS).bs1 U hU,
    fun A hA => mem_sInter.2 fun S hS => (h𝒞 S hS).bs2 A (mem_sInter.1 hA S hS),
    fun A hA => mem_sInter.2 fun S hS => (h𝒞 S hS).bs3 A fun i => mem_sInter.1 (hA i) S hS⟩

/-- Engelking 1.3.D.borel-well-defined. There exists a smallest family of subsets of a space
satisfying (BS1)-(BS3). -/
theorem exists_smallest_bsConditions {X : Type u} [TopologicalSpace X] :
    ∃ S : Set (Set X), BSConditions S ∧ ∀ T : Set (Set X), BSConditions T → S ⊆ T := by
  -- take the common part of all such families
  refine ⟨⋂₀ {S : Set (Set X) | BSConditions S}, ?_, fun T hT => sInter_subset_of_mem hT⟩
  exact bsConditions_sInter_of_forall _ fun S hS => hS

/-- Engelking 1.3.D.borel-well-defined. The common part of all families satisfying (BS1)-(BS3)
itself satisfies (BS1)-(BS3). -/
theorem bsConditions_sInter_all {X : Type u} [TopologicalSpace X] :
    BSConditions (⋂₀ {S : Set (Set X) | BSConditions S}) :=
  bsConditions_sInter_of_forall _ fun _S hS => hS

/-- Engelking 1.3.D.borel-well-defined. The common part of all families satisfying (BS1)-(BS3)
is contained in every family satisfying (BS1)-(BS3), so it is the smallest such family. -/
theorem sInter_bsConditions_subset {X : Type u} [TopologicalSpace X]
    (T : Set (Set X)) (hT : BSConditions T) :
    ⋂₀ {S : Set (Set X) | BSConditions S} ⊆ T :=
  sInter_subset_of_mem hT

/-- Engelking 1.3.D.borel-well-defined. The family of Borel sets of a space may be defined as the
common part of all families satisfying (BS1)-(BS3). -/
theorem borelSets_eq_sInter_bsConditions {X : Type u} [TopologicalSpace X] :
    borelSets X = ⋂₀ {S : Set (Set X) | BSConditions S} :=
  rfl

end Engelking

end I1_3_D_borel_well_defined

section I1_3_D_complement_F_G

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.complement-F-G. The complement of an F_σ-set is a G_δ-set. -/
theorem isGδ_compl_of_isFsigma {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsFsigma A) : IsGδ Aᶜ :=
  -- A = ⋃ Fₙ with Fₙ closed gives Aᶜ = ⋂ Fₙᶜ with each Fₙᶜ open.
  isFsigma_iff_isGδ_compl.1 hA

/-- Engelking 1.3.D.complement-F-G. The complement of a G_δ-set is an F_σ-set. -/
theorem isFsigma_compl_of_isGδ {X : Type u} [TopologicalSpace X] {A : Set X}
    (hA : IsGδ A) : IsFsigma Aᶜ :=
  -- A = ⋂ Uₙ with Uₙ open gives Aᶜ = ⋃ Uₙᶜ with each Uₙᶜ closed.
  isGδ_iff_isFsigma_compl.1 hA

end Engelking

end I1_3_D_complement_F_G

section I1_3_D_countable_intersection_union_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.countable-intersection-union-remark. Countable intersections of open sets
need not be open: there is a space with a sequence of open sets whose intersection is not open. -/
theorem exists_countable_intersection_not_isOpen :
    ∃ (X : Type u) (τ : TopologicalSpace X) (U : ℕ → Set X),
      (∀ n, IsOpen[τ] (U n)) ∧ ¬ IsOpen[τ] (⋂ n, U n) := by
  -- Use the real line (lifted to `Type u`); the open intervals (-1/(n+1), 1/(n+1)) shrink to {0}.
  refine ⟨ULift.{u} ℝ, inferInstance,
    fun n => ULift.down ⁻¹' Ioo (-(1 / ((n : ℝ) + 1))) (1 / ((n : ℝ) + 1)), ?_, ?_⟩
  · intro n
    exact isOpen_Ioo.preimage continuous_uliftDown
  · -- The intersection is the preimage of {0}, which is not open since ℝ has no isolated points.
    have hint : (⋂ n : ℕ, ULift.down ⁻¹' Ioo (-(1 / ((n : ℝ) + 1))) (1 / ((n : ℝ) + 1)))
        = ULift.down ⁻¹' ({0} : Set ℝ) := by
      rw [← preimage_iInter]
      congr 1
      ext x
      simp only [mem_iInter, mem_Ioo, mem_singleton_iff]
      constructor
      · intro h
        by_contra hx
        have hpos : 0 < |x| := abs_pos.mpr hx
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hpos
        have h1 := h n
        have h2 : |x| < 1 / ((n : ℝ) + 1) := by
          rw [abs_lt]; exact h1
        linarith
      · rintro rfl n
        have hp : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
        exact ⟨by linarith, by linarith⟩
    rw [hint]
    intro hopen
    have hopen' : IsOpen ({0} : Set ℝ) := by
      exact Homeomorph.ulift.isOpen_preimage.mp hopen
    exact not_isOpen_singleton (0 : ℝ) hopen'

/-- Engelking 1.3.D.countable-intersection-union-remark. Countable unions of closed sets
need not be closed: there is a space with a sequence of closed sets whose union is not closed. -/
theorem exists_countable_union_not_isClosed :
    ∃ (X : Type u) (τ : TopologicalSpace X) (F : ℕ → Set X),
      (∀ n, IsClosed[τ] (F n)) ∧ ¬ IsClosed[τ] (⋃ n, F n) := by
  obtain ⟨X, τ, U, hU, hnot⟩ := exists_countable_intersection_not_isOpen.{u}
  refine ⟨X, τ, fun n => (U n)ᶜ, fun n => (hU n).isClosed_compl, ?_⟩
  rw [← compl_iInter, isClosed_compl_iff]
  exact hnot

end Engelking

end I1_3_D_countable_intersection_union_remark

section I1_3_D_countable_unions

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.countable-unions. A countable union of `F_σ`-sets is again an `F_σ`-set.
Countable families are indexed by `ℕ`, as in the glossary's definition of `F_σ`. -/
theorem isFsigma_iUnion_of_isFsigma {X : Type u} [TopologicalSpace X] {A : ℕ → Set X}
    (hA : ∀ n, IsFsigma (A n)) : IsFsigma (⋃ n, A n) := by
  -- Write each `A n` as a countable union `⋃ k, F n k` of closed sets. The union of all `A n`
  -- is then the union over the pairs `(n, k)`, which we index by `ℕ` via `Nat.unpair`.
  have h : ∀ n, ∃ F : ℕ → Set X, (∀ k, IsClosed (F k)) ∧ A n = ⋃ k, F k := hA
  choose F hF hA' using h
  refine ⟨fun m => F m.unpair.1 m.unpair.2, fun m => hF _ _, ?_⟩
  ext x
  simp only [mem_iUnion]
  constructor
  · rintro ⟨n, hx⟩
    rw [hA' n] at hx
    obtain ⟨k, hk⟩ := mem_iUnion.1 hx
    exact ⟨Nat.pair n k, by simpa [Nat.unpair_pair] using hk⟩
  · rintro ⟨m, hm⟩
    exact ⟨m.unpair.1, by rw [hA' m.unpair.1]; exact mem_iUnion.2 ⟨m.unpair.2, hm⟩⟩

/-- Engelking 1.3.D.countable-unions. A countable intersection of `G_δ`-sets is again a
`G_δ`-set. Countable families are indexed by `ℕ`. -/
theorem isGδ_iInter_of_isGδ {X : Type u} [TopologicalSpace X] {A : ℕ → Set X}
    (hA : ∀ n, IsGδ (A n)) : IsGδ (⋂ n, A n) := by
  -- Countable intersections of `G_δ`-sets are `G_δ`: Mathlib's `IsGδ.iInter` over `ℕ`.
  exact IsGδ.iInter hA

end Engelking

end I1_3_D_countable_unions

section I1_3_D_discrete_borel_remark

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.discrete-borel-remark. In a discrete space every subset is a Borel set. -/
theorem isBorel_of_discreteTopology {X : Type u} [TopologicalSpace X] [DiscreteTopology X]
    (A : Set X) : IsBorel A := by
  -- every subset is open in a discrete space, and open sets are Borel by (BS1)
  exact bsConditions_borelSets.bs1 A (isOpen_discrete A)

/-- Engelking 1.3.D.discrete-borel-remark. Borel sets need not be all subsets: there is some
topological space containing a set that is not a Borel set (see Exercise 1.3.G). -/
theorem exists_not_isBorel :
    ∃ (Y : Type u) (_ : TopologicalSpace Y), ∃ A : Set Y, ¬ IsBorel A := by
  -- Take the two-point indiscrete space. Its only open sets are ∅ and the whole space, and the
  -- family {∅, Y} already satisfies (BS1)-(BS3), so every Borel set is ∅ or Y. The set
  -- {true} is neither.
  let I : TopologicalSpace (ULift.{u} Bool) := ⊤
  refine ⟨ULift.{u} Bool, I, {x | x.down = true}, fun h => ?_⟩
  have hS : BSConditions {U : Set (ULift.{u} Bool) | U = ∅ ∨ U = univ} := by
    refine ⟨fun U hU => ?_, fun A hA => ?_, fun A hA => ?_⟩
    · exact (TopologicalSpace.isOpen_top_iff U).1 hU
    · rcases hA with rfl | rfl <;> simp
    · by_cases hex : ∃ i, A i = univ
      · obtain ⟨i, hi⟩ := hex
        exact Or.inr (eq_univ_of_univ_subset (hi ▸ subset_iUnion A i))
      · push Not at hex
        refine Or.inl ?_
        ext x
        simp only [mem_iUnion, mem_empty_iff_false, iff_false, not_exists]
        intro i
        have := (hA i).resolve_right (hex i)
        simp [this]
  rcases borelSets_subset hS h with h' | h'
  · have hmem : (ULift.up true : ULift.{u} Bool) ∈ ({x | x.down = true} : Set (ULift.{u} Bool)) :=
      rfl
    rw [h'] at hmem
    exact hmem
  · have hmem : (ULift.up false : ULift.{u} Bool) ∈ (univ : Set (ULift.{u} Bool)) :=
      mem_univ _
    rw [← h'] at hmem
    simp at hmem

end Engelking

end I1_3_D_discrete_borel_remark

section I1_3_D_isolated_point_space

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.3.D.isolated-point-space. Intermediate step: a one-point set is open exactly when
it equals the complement of the closure of the complement of that point. -/
theorem isOpen_singleton_iff_eq_compl_closure_compl {X : Type u} [TopologicalSpace X] (x : X) :
    IsOpen ({x} : Set X) ↔ ({x} : Set X) = univ \ closure (univ \ {x}) := by
  -- Complements turn `univ \ closure (univ \ {x})` into `(closure {x}ᶜ)ᶜ`, which is the interior
  -- of `{x}`; a set equals its interior exactly when it is open.
  have h : univ \ closure (univ \ {x}) = interior ({x} : Set X) := by
    simp only [← compl_eq_univ_sdiff, closure_compl, compl_compl]
  rw [h]
  exact (eq_comm.trans interior_eq_iff_isOpen).symm

/-- Engelking 1.3.D.isolated-point-space. A point of a space is an isolated point of that space
if and only if the one-point set containing it is open. -/
theorem isolatedPoint_space_iff_isOpen_singleton {X : Type u} [TopologicalSpace X] (x : X) :
    IsIsolatedPoint x ↔ IsOpen ({x} : Set X) := by
  -- Glossary bridge: `x` is isolated in the space iff `x ∉ closure (X \ {x})`, which is exactly
  -- the condition `{x} = X \ closure (X \ {x})` of the previous result.
  exact isIsolatedPoint_iff_isOpen_singleton

end Engelking

end I1_3_D_isolated_point_space

section I1_3_D_rationals_F_sigma

open Set Topology
namespace Engelking

/-- Engelking 1.3.D.rationals-F-sigma. The set of rational numbers, viewed as a subset of the
real line, is a countable union of closed sets, i.e. an `F_σ`-set. -/
theorem isFsigma_range_rat : IsFsigma (Set.range ((↑) : ℚ → ℝ)) := by
  -- The rationals are countable, so they can be listed as `f 0, f 1, ...`; the set is then the
  -- union of the singletons `{f n}`, and each singleton is closed in `ℝ`.
  obtain ⟨f, hf⟩ := exists_surjective_nat ℚ
  refine ⟨fun n => {((f n : ℚ) : ℝ)}, fun n => isClosed_singleton, ?_⟩
  ext x
  constructor
  · rintro ⟨q, rfl⟩
    obtain ⟨n, hn⟩ := hf q
    exact mem_iUnion.2 ⟨n, by simp [hn]⟩
  · intro hx
    obtain ⟨n, hn⟩ := mem_iUnion.1 hx
    exact ⟨f n, Eq.symm hn⟩

/-- Engelking 1.3.D.rationals-F-sigma (cited from Exercise 3.9.B(a), not proved here). The set of
rational numbers is not a `G_δ`-set in the real line. -/
def Cited.rationals_not_isGδ : Prop := ¬ IsGδ (Set.range ((↑) : ℚ → ℝ))

end Engelking

end I1_3_D_rationals_F_sigma

section I1_3_ex_G

open Set Topology

namespace Engelking

/-- Engelking 1.3.ex.G (local). An ordinal is *odd* if it has the form `l + (2k + 1)` where `l` is
zero or a limit ordinal and `k` is a natural number. Every positive ordinal is then either odd or
even, and limit ordinals are even. -/
-- LOCAL DEF
def IsOddOrdinal (α : Ordinal.{0}) : Prop :=
  ∃ l : Ordinal.{0}, (l = 0 ∨ Order.IsSuccLimit l) ∧
    ∃ k : ℕ, α = l + ((2 * k + 1 : ℕ) : Ordinal.{0})

open scoped Classical in
/-- Engelking 1.3.ex.G (local). The transfinite family `𝓕_α` of the book: `𝓕_0` is the family of
closed sets; for odd `α > 0` it consists of the countable unions of sets from `⋃_{ξ<α} 𝓕_ξ`, and
for even `α > 0` of the countable intersections of such sets. Defined by well-founded recursion
on the ordinal. -/
-- LOCAL DEF
noncomputable def borelHierarchy (α : Ordinal.{0}) : Set (Set ℝ) :=
  WellFounded.fix (C := fun _ => Set (Set ℝ)) (wellFounded_lt (α := Ordinal.{0}))
    (fun β ih =>
      let below : Set (Set ℝ) := ⋃ (ξ : Ordinal.{0}) (h : ξ < β), ih ξ h
      if β = 0 then {A : Set ℝ | IsClosed A}
      else if IsOddOrdinal β then
        {A : Set ℝ | ∃ S : ℕ → Set ℝ, (∀ n, S n ∈ below) ∧ A = ⋃ n, S n}
      else
        {A : Set ℝ | ∃ S : ℕ → Set ℝ, (∀ n, S n ∈ below) ∧ A = ⋂ n, S n})
    α

/-- Engelking 1.3.ex.G. Every open subset of the real line is an F_σ-set. -/
theorem isFsigma_of_isOpen_real {U : Set ℝ} (hU : IsOpen U) : Engelking.IsFsigma U := by
  -- the complement of an open set is closed, hence G_delta; take complements.
  rw [isFsigma_iff_isGδ_compl]
  exact hU.isClosed_compl.isGδ

/-! ### Unfolding the hierarchy -/

theorem ebh_odd_ne_zero {β : Ordinal.{0}} (h : IsOddOrdinal β) : β ≠ 0 := by
  unfold IsOddOrdinal at h
  obtain ⟨l, _, k, rfl⟩ := h
  intro h0
  have h1 : (0 : Ordinal.{0}) < ((2 * k + 1 : ℕ) : Ordinal.{0}) := by
    exact_mod_cast Nat.succ_pos _
  have h2 : ((2 * k + 1 : ℕ) : Ordinal.{0}) ≤ l + ((2 * k + 1 : ℕ) : Ordinal.{0}) :=
    le_add_left (le_refl _)
  rw [h0] at h2
  exact absurd h2 (not_le.2 h1)

theorem ebh_zero : borelHierarchy 0 = {A : Set ℝ | IsClosed A} := by
  rw [borelHierarchy, WellFounded.fix_eq]
  simp

theorem ebh_odd {β : Ordinal.{0}} (hβ : IsOddOrdinal β) :
    borelHierarchy β = {A : Set ℝ | ∃ S : ℕ → Set ℝ,
      (∀ n, S n ∈ ⋃ (ξ : Ordinal.{0}) (_ : ξ < β), borelHierarchy ξ) ∧ A = ⋃ n, S n} := by
  rw [borelHierarchy, WellFounded.fix_eq]
  dsimp only
  rw [ite_eq_right (ebh_odd_ne_zero hβ), ite_eq_left hβ]
  rfl

theorem ebh_even {β : Ordinal.{0}} (hβ : β ≠ 0) (hodd : ¬ IsOddOrdinal β) :
    borelHierarchy β = {A : Set ℝ | ∃ S : ℕ → Set ℝ,
      (∀ n, S n ∈ ⋃ (ξ : Ordinal.{0}) (_ : ξ < β), borelHierarchy ξ) ∧ A = ⋂ n, S n} := by
  rw [borelHierarchy, WellFounded.fix_eq]
  dsimp only
  rw [ite_eq_right hβ, ite_eq_right hodd]
  rfl

theorem ebh_mem_odd {β : Ordinal.{0}} (hβ : IsOddOrdinal β) {A : Set ℝ} :
    A ∈ borelHierarchy β ↔ ∃ S : ℕ → Set ℝ,
      (∀ n, ∃ ξ, ξ < β ∧ S n ∈ borelHierarchy ξ) ∧ A = ⋃ n, S n := by
  rw [ebh_odd hβ]
  simp only [Set.mem_ofPred_eq, Set.mem_iUnion, exists_prop]

theorem ebh_mem_even {β : Ordinal.{0}} (hβ : β ≠ 0) (hodd : ¬ IsOddOrdinal β) {A : Set ℝ} :
    A ∈ borelHierarchy β ↔ ∃ S : ℕ → Set ℝ,
      (∀ n, ∃ ξ, ξ < β ∧ S n ∈ borelHierarchy ξ) ∧ A = ⋂ n, S n := by
  rw [ebh_even hβ hodd]
  simp only [Set.mem_ofPred_eq, Set.mem_iUnion, exists_prop]

theorem ebh_closed_mem (α : Ordinal.{0}) {F : Set ℝ} (hF : IsClosed F) :
    F ∈ borelHierarchy α := by
  have hF0 : F ∈ borelHierarchy 0 := by
    rw [ebh_zero]
    exact hF
  rcases eq_or_ne α 0 with rfl | hα
  · exact hF0
  · by_cases hodd : IsOddOrdinal α
    · rw [ebh_mem_odd hodd]
      exact ⟨fun _ => F, fun _ => ⟨0, pos_iff_ne_zero.2 hα, hF0⟩, (iUnion_const F).symm⟩
    · rw [ebh_mem_even hα hodd]
      exact ⟨fun _ => F, fun _ => ⟨0, pos_iff_ne_zero.2 hα, hF0⟩, (iInter_const F).symm⟩

/-! ### Ordinal bookkeeping below ω₁ -/

theorem ebh_odd_one : IsOddOrdinal (1 : Ordinal.{0}) :=
  ⟨0, Or.inl rfl, 0, by simp⟩

theorem ebh_add_lt {x y : Ordinal.{0}} (hx : x < Ordinal.omega 1) (hy : y < Ordinal.omega 1) :
    x + y < Ordinal.omega 1 := by
  rw [← Cardinal.ord_aleph] at hx hy ⊢
  exact Ordinal.isPrincipal_add_ord (Cardinal.aleph0_le_aleph 1) hx hy

theorem ebh_one_lt : (1 : Ordinal.{0}) < Ordinal.omega 1 :=
  Ordinal.one_lt_omega0.trans Ordinal.omega0_lt_omega_one

theorem ebh_bound (f : ℕ → Ordinal.{0}) (hf : ∀ n, f n < Ordinal.omega 1) :
    ∃ s : Ordinal.{0}, s < Ordinal.omega 1 ∧ ∀ n, f n ≤ s :=
  ⟨⨆ n, f n, Ordinal.iSup_lt_omega_one hf, fun n => le_ciSup (Ordinal.bddAbove_of_small (s := Set.range f)) n⟩

theorem ebh_odd_bound (f : ℕ → Ordinal.{0}) (hf : ∀ n, f n < Ordinal.omega 1) :
    ∃ β : Ordinal.{0}, β < Ordinal.omega 1 ∧ IsOddOrdinal β ∧ ∀ n, f n < β := by
  obtain ⟨s, hs, hle⟩ := ebh_bound f hf
  refine ⟨(s + Ordinal.omega0) + 1, ebh_add_lt (ebh_add_lt hs Ordinal.omega0_lt_omega_one) ebh_one_lt,
    ⟨s + Ordinal.omega0, Or.inr (Ordinal.isSuccLimit_add s Ordinal.isSuccLimit_omega0), 0, by simp⟩,
    fun n => ?_⟩
  exact lt_trans (lt_of_le_of_lt (hle n) (lt_add_of_pos_right s Ordinal.omega0_pos))
    (lt_add_one _)

theorem ebh_even_bound (f : ℕ → Ordinal.{0}) (hf : ∀ n, f n < Ordinal.omega 1) :
    ∃ β : Ordinal.{0}, β < Ordinal.omega 1 ∧ β ≠ 0 ∧ ¬ IsOddOrdinal β ∧ ∀ n, f n < β := by
  obtain ⟨s, hs, hle⟩ := ebh_bound f hf
  have hpos : (0 : Ordinal.{0}) < s + Ordinal.omega0 :=
    lt_of_le_of_lt (zero_le : (0 : Ordinal.{0}) ≤ s) (lt_add_of_pos_right s Ordinal.omega0_pos)
  refine ⟨s + Ordinal.omega0, ebh_add_lt hs Ordinal.omega0_lt_omega_one, hpos.ne', ?_, fun n => ?_⟩
  · rintro ⟨l, _, k, hk⟩
    have hlim : Order.IsSuccLimit (s + Ordinal.omega0) := Ordinal.isSuccLimit_add s Ordinal.isSuccLimit_omega0
    rw [hk] at hlim
    have hsucc : Order.succ (l + ((2 * k : ℕ) : Ordinal.{0})) = l + ((2 * k + 1 : ℕ) : Ordinal.{0}) := by
      rw [Order.succ_eq_add_one, add_assoc]
      norm_cast
    rw [← hsucc] at hlim
    exact Order.not_isSuccLimit_succ _ hlim
  · exact lt_of_le_of_lt (hle n) (lt_add_of_pos_right s Ordinal.omega0_pos)

theorem ebh_union_mem (S : ℕ → Set ℝ)
    (hS : ∀ n, ∃ α, α < Ordinal.omega 1 ∧ S n ∈ borelHierarchy α) :
    ∃ α, α < Ordinal.omega 1 ∧ (⋃ n, S n) ∈ borelHierarchy α := by
  choose f hf1 hf2 using hS
  obtain ⟨β, hβ1, hβodd, hβ2⟩ := ebh_odd_bound f hf1
  exact ⟨β, hβ1, (ebh_mem_odd hβodd).2 ⟨S, fun n => ⟨f n, hβ2 n, hf2 n⟩, rfl⟩⟩

theorem ebh_inter_mem (S : ℕ → Set ℝ)
    (hS : ∀ n, ∃ α, α < Ordinal.omega 1 ∧ S n ∈ borelHierarchy α) :
    ∃ α, α < Ordinal.omega 1 ∧ (⋂ n, S n) ∈ borelHierarchy α := by
  choose f hf1 hf2 using hS
  obtain ⟨β, hβ1, hβ0, hβodd, hβ2⟩ := ebh_even_bound f hf1
  exact ⟨β, hβ1, (ebh_mem_even hβ0 hβodd).2 ⟨S, fun n => ⟨f n, hβ2 n, hf2 n⟩, rfl⟩⟩

/-! ### Every hierarchy set is Borel; the hierarchy is closed under complements below ω₁ -/

theorem ebh_isBorel (α : Ordinal.{0}) : ∀ A : Set ℝ, A ∈ borelHierarchy α → IsBorel A := by
  refine WellFoundedLT.induction (motive := fun α => ∀ A : Set ℝ, A ∈ borelHierarchy α → IsBorel A) α ?_
  intro α ih A hA
  rcases eq_or_ne α 0 with rfl | hα0
  · have hA' : IsClosed A := by
      rw [ebh_zero] at hA
      exact hA
    exact (IsClosed.isFsigma hA').isBorel
  · by_cases hodd : IsOddOrdinal α
    · rw [ebh_mem_odd hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      exact bsConditions_borelSets.bs3 S fun n => by
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ _ hmem
    · rw [ebh_mem_even hα0 hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      exact bsConditions'_borelSets.bs3' S fun n => by
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ _ hmem

theorem ebh_open_mem {U : Set ℝ} (hU : IsOpen U) :
    ∃ α, α < Ordinal.omega 1 ∧ U ∈ borelHierarchy α := by
  obtain ⟨F, hF, rfl⟩ := isFsigma_of_isOpen_real hU
  exact ⟨1, ebh_one_lt, (ebh_mem_odd ebh_odd_one).2
    ⟨F, fun n => ⟨0, zero_lt_one, ebh_closed_mem 0 (hF n)⟩, rfl⟩⟩

theorem ebh_compl_aux (α : Ordinal.{0}) : α < Ordinal.omega 1 → ∀ A : Set ℝ,
    A ∈ borelHierarchy α → ∃ β, β < Ordinal.omega 1 ∧ univ \ A ∈ borelHierarchy β := by
  refine WellFoundedLT.induction
    (motive := fun α => α < Ordinal.omega 1 → ∀ A : Set ℝ, A ∈ borelHierarchy α →
      ∃ β, β < Ordinal.omega 1 ∧ univ \ A ∈ borelHierarchy β) α ?_
  intro α ih hα A hA
  rcases eq_or_ne α 0 with rfl | hα0
  · have hA' : IsClosed A := by
      rw [ebh_zero] at hA
      exact hA
    have hopen : IsOpen (univ \ A) := by
      rw [← compl_eq_univ_sdiff]
      exact hA'.isOpen_compl
    exact ebh_open_mem hopen
  · by_cases hodd : IsOddOrdinal α
    · rw [ebh_mem_odd hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      have hS' : ∀ n, ∃ β, β < Ordinal.omega 1 ∧ univ \ S n ∈ borelHierarchy β := by
        intro n
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ (lt_trans hξ hα) (S n) hmem
      have key : univ \ ⋃ n, S n = ⋂ n, (univ \ S n) := by
        ext x
        simp
      rw [key]
      exact ebh_inter_mem _ hS'
    · rw [ebh_mem_even hα0 hodd] at hA
      obtain ⟨S, hS, rfl⟩ := hA
      have hS' : ∀ n, ∃ β, β < Ordinal.omega 1 ∧ univ \ S n ∈ borelHierarchy β := by
        intro n
        obtain ⟨ξ, hξ, hmem⟩ := hS n
        exact ih ξ hξ (lt_trans hξ hα) (S n) hmem
      have key : univ \ ⋂ n, S n = ⋃ n, (univ \ S n) := by
        ext x
        simp
      rw [key]
      exact ebh_union_mem _ hS'

/-- The union of the hierarchy below ω₁ satisfies (BS1)-(BS3). -/
theorem ebh_bsConditions :
    BSConditions (⋃ (α : Ordinal.{0}) (_ : α < Ordinal.omega 1), borelHierarchy α) := by
  refine ⟨fun U hU => ?_, fun A hA => ?_, fun S hS => ?_⟩
  · obtain ⟨α, hα, hmem⟩ := ebh_open_mem hU
    exact Set.mem_iUnion₂.2 ⟨α, hα, hmem⟩
  · obtain ⟨α, hα, hmem⟩ := Set.mem_iUnion₂.1 hA
    obtain ⟨β, hβ, hmem'⟩ := ebh_compl_aux α hα A hmem
    exact Set.mem_iUnion₂.2 ⟨β, hβ, hmem'⟩
  · have hS' : ∀ n, ∃ α, α < Ordinal.omega 1 ∧ S n ∈ borelHierarchy α := by
      intro n
      obtain ⟨α, hα, hmem⟩ := Set.mem_iUnion₂.1 (hS n)
      exact ⟨α, hα, hmem⟩
    obtain ⟨α, hα, hmem⟩ := ebh_union_mem S hS'
    exact Set.mem_iUnion₂.2 ⟨α, hα, hmem⟩

/-! ### Cardinality helpers -/

theorem ebh_closed_singleton_mem (α : Ordinal.{0}) (x : ℝ) : ({x} : Set ℝ) ∈ borelHierarchy α :=
  ebh_closed_mem α isClosed_singleton

theorem ebh_card_isBorel_le : Cardinal.mk {A : Set ℝ | IsBorel A} ≤ Cardinal.continuum := by
  have hbasis : (TopologicalSpace.countableBasis ℝ).Countable := TopologicalSpace.countable_countableBasis ℝ
  have hgen : borel ℝ = MeasurableSpace.generateFrom (TopologicalSpace.countableBasis ℝ) :=
    (TopologicalSpace.isBasis_countableBasis ℝ).borel_eq_generateFrom
  have hset : {A : Set ℝ | IsBorel A} =
      {t | @MeasurableSet ℝ (MeasurableSpace.generateFrom (TopologicalSpace.countableBasis ℝ)) t} := by
    ext A
    rw [Set.mem_ofPred_eq, Set.mem_ofPred_eq, isBorel_iff_measurableSet, hgen]
  rw [hset]
  apply MeasurableSpace.cardinal_measurableSet_le_continuum
  exact (Cardinal.mk_le_aleph0_iff.2 hbasis.to_subtype).trans Cardinal.aleph0_le_continuum

/-- Engelking 1.3.ex.G. The Borel sets of the real line are exactly the union of the families
`𝓕_α` over the countable ordinals `α < ω₁`. -/
theorem borelSets_real_eq_iUnion_borelHierarchy :
    (⋃ (α : Ordinal.{0}) (_ : α < Ordinal.omega 1), borelHierarchy α) = Engelking.borelSets ℝ := by
  apply Set.Subset.antisymm
  · exact Set.iUnion₂_subset fun α _ => fun A hA => ebh_isBorel α A hA
  · exact borelSets_subset ebh_bsConditions

/-- Engelking 1.3.ex.G. For every countable ordinal `α`, the family `𝓕_α` has cardinality `𝔠`. -/
theorem card_borelHierarchy_eq_continuum {α : Ordinal.{0}} (_hα : α < Ordinal.omega 1) :
    Cardinal.mk (borelHierarchy α) = Cardinal.continuum := by
  apply le_antisymm
  · calc Cardinal.mk (borelHierarchy α) ≤ Cardinal.mk {A : Set ℝ | IsBorel A} :=
          Cardinal.mk_le_mk_of_subset (fun A hA => ebh_isBorel α A hA)
      _ ≤ Cardinal.continuum := ebh_card_isBorel_le
  · rw [← Cardinal.mk_real]
    have hinj : Function.Injective
        (fun x : ℝ => (⟨{x}, ebh_closed_singleton_mem α x⟩ : borelHierarchy α)) := by
      intro x y h
      exact Set.singleton_injective (congrArg Subtype.val h)
    exact Cardinal.mk_le_of_injective hinj

/-- Engelking 1.3.ex.G. The real line has a subset that is not a Borel set. -/
theorem exists_not_isBorel_real : ∃ A : Set ℝ, ¬ Engelking.IsBorel A := by
  by_contra h
  have hall : ∀ A : Set ℝ, IsBorel A := fun A => by
    by_contra hA
    exact h ⟨A, hA⟩
  have hsub : (univ : Set (Set ℝ)) ⊆ {A | IsBorel A} := fun A _ => hall A
  have h1 : Cardinal.mk (Set ℝ) ≤ Cardinal.continuum := by
    have := Cardinal.mk_le_mk_of_subset hsub
    rw [Cardinal.mk_univ] at this
    exact this.trans ebh_card_isBorel_le
  rw [Cardinal.mk_set, Cardinal.mk_real] at h1
  exact absurd h1 (not_le.2 (Cardinal.cantor _))

end Engelking

end I1_3_ex_G

section I1_4_1

open Set Topology
namespace Engelking

universe u v

/-- The family of all open sets of a space is a subbase for it (finite intersections of open sets
are open, and every open set is its own one-fold intersection). -/
private theorem isSubbase_setOf_isOpen {Y : Type v} [TopologicalSpace Y] :
    IsSubbase {U : Set Y | IsOpen U} := by
  refine ⟨fun U hU => hU, ?_⟩
  have h : finiteIntersections {U : Set Y | IsOpen U} = {U : Set Y | IsOpen U} := by
    ext V
    constructor
    · rintro ⟨F, -, hF, rfl⟩
      exact F.finite_toSet.isOpen_sInter fun t ht => hF ht
    · intro hV
      exact ⟨{V}, Finset.singleton_nonempty V, by simpa using hV, by simp⟩
  rw [h]
  exact isBase_isOpen

/-- Engelking 1.4.1 (i) iff (ii). A map `f` between topological spaces is continuous exactly when
the preimage of every member of every subbase of the target is open. -/
theorem continuous_iff_forall_subbase_preimage_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ P : Set (Set Y), IsSubbase P → ∀ V ∈ P, IsOpen (f ⁻¹' V) := by
  constructor
  · intro hf P hP V hV
    exact (hP.1 V hV).preimage hf
  · intro h
    refine continuous_def.2 fun U hU => ?_
    exact h _ isSubbase_setOf_isOpen U hU

/-- Engelking 1.4.1 (i) iff (ii'). A map `f` between topological spaces is continuous exactly when
the preimage of every member of every base of the target is open. -/
theorem continuous_iff_forall_base_preimage_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ B : Set (Set Y), IsBase B → ∀ V ∈ B, IsOpen (f ⁻¹' V) := by
  constructor
  · intro hf B hB V hV
    exact (hB.1 V hV).preimage hf
  · intro h
    refine continuous_def.2 fun U hU => ?_
    exact h _ isBase_isOpen U hU

/-- Engelking 1.4.1 (i) iff (iii). A map `f` is continuous exactly when there are neighbourhood
systems on the source and the target such that every neighbourhood of `f x` pulls back, under
`f`, to a set containing a neighbourhood of `x` in the source. -/
theorem continuous_iff_exists_nbhdSystems_image_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∃ (B : X → Set (Set X)) (D : Y → Set (Set Y)),
      IsNbhdSystem B ∧ IsNbhdSystem D ∧
        ∀ x : X, ∀ V ∈ D (f x), ∃ U ∈ B x, f '' U ⊆ V := by
  constructor
  · intro hf
    refine ⟨fun x => {U | IsNbhd x U}, fun y => {V | IsNbhd y V}, fun x => isBaseAt_isNbhd x,
      fun y => isBaseAt_isNbhd y, ?_⟩
    intro x V hV
    exact ⟨f ⁻¹' V, ⟨hf.isOpen_preimage V hV.1, hV.2⟩, image_preimage_subset f V⟩
  · rintro ⟨B, D, hB, hD, h⟩
    refine continuous_def.2 fun V hV => ?_
    rw [isOpen_iff_forall_mem_open]
    intro x hx
    obtain ⟨W, hW, hxW, hWV⟩ := (hD (f x)).2 V ⟨hV, hx⟩
    obtain ⟨U, hU, hfU⟩ := h x W hW
    refine ⟨U, fun y hy => hWV (hfU ⟨y, hy, rfl⟩), ((hB x).1 U hU).1, ((hB x).1 U hU).2⟩

/-- Engelking 1.4.1 (i) iff (iv). A map `f` is continuous exactly when preimages of closed sets
are closed. -/
theorem continuous_iff_forall_closed_preimage_isClosed {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ F : Set Y, IsClosed F → IsClosed (f ⁻¹' F) :=
  continuous_iff_isClosed

/-- Engelking 1.4.1 (i) iff (v). A map `f` is continuous exactly when it sends the closure of
every set into the closure of the image of that set. -/
theorem continuous_iff_forall_image_closure_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ A : Set X, f '' closure A ⊆ closure (f '' A) := by
  constructor
  · intro hf A
    exact image_closure_subset_closure_image hf
  · intro h
    rw [continuous_iff_isClosed]
    intro F hF
    have h1 := h (f ⁻¹' F)
    have h2 : closure (f '' (f ⁻¹' F)) ⊆ F := closure_minimal (image_preimage_subset f F) hF
    have h3 : closure (f ⁻¹' F) ⊆ f ⁻¹' F := fun x hx => h2 (h1 ⟨x, hx, rfl⟩)
    exact isClosed_of_closure_subset h3

/-- Engelking 1.4.1 (i) iff (v'). A map `f` is continuous exactly when the closure of the preimage
of every set is contained in the preimage of its closure. This is the inclusion used in the
book's own proof of the equivalence, not the reverse inclusion. -/
theorem continuous_iff_forall_closure_preimage_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ B : Set Y, closure (f ⁻¹' B) ⊆ f ⁻¹' closure B := by
  constructor
  · intro hf B
    exact hf.closure_preimage_subset B
  · intro h
    rw [continuous_iff_isClosed]
    intro F hF
    refine isClosed_of_closure_subset fun x hx => ?_
    have := h F hx
    rw [hF.closure_eq] at this
    exact this

/-- Engelking 1.4.1 (i) iff (vi). A map `f` is continuous exactly when the preimage of the interior
of every set is contained in the interior of the preimage of that set. -/
theorem continuous_iff_forall_preimage_interior_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} :
    Continuous f ↔ ∀ B : Set Y, f ⁻¹' interior B ⊆ interior (f ⁻¹' B) := by
  constructor
  · intro hf B
    exact preimage_interior_subset_interior_preimage hf
  · intro h
    refine continuous_def.2 fun U hU => ?_
    have h1 : f ⁻¹' U ⊆ interior (f ⁻¹' U) := by
      have := h U
      rwa [hU.interior_eq] at this
    have h2 : interior (f ⁻¹' U) = f ⁻¹' U := Subset.antisymm interior_subset h1
    rw [← h2]
    exact isOpen_interior

end Engelking

end I1_4_1

section I1_4_10

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.10. The density of the codomain of a continuous surjection is at most
the density of its domain. -/
theorem density_le_density_of_continuous_surjection {X Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) (hsurj : Function.Surjective f) :
    density Y ≤ density X := by
  -- Take a dense set `A` of `X` with `|A| = d(X)`.
  obtain ⟨A, hA, hcard⟩ := exists_dense_mk_eq_density (X := X)
  -- The image `f '' A` is dense in `Y`: every point of `Y` is `f x` for some `x`, and `f x`
  -- lies in `f '' closure A ⊆ closure (f '' A)`.
  have hfA : Dense (f '' A) := by
    intro y
    obtain ⟨x, rfl⟩ := hsurj y
    apply image_closure_subset_closure_image hf
    exact ⟨x, hA x, rfl⟩
  -- Hence `d(Y) ≤ |f '' A| ≤ |A| = d(X)`.
  rw [← hcard]
  exact (density_le_mk hfA).trans Cardinal.mk_image_le

end Engelking

end I1_4_10

section I1_4_11

open Set Topology

namespace Engelking

universe u

/-- Engelking 1.4.11. If `Y` is a continuous image of a separable space `X`, then `Y` is
separable. -/
theorem separable_of_isContinuousImage {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]
    (hXY : IsContinuousImage X Y) (hX : Separable X) : Separable Y := by
  -- Unpack the continuous surjection `f : X → Y`.
  obtain ⟨f, hf, hsurj⟩ := hXY
  -- By 1.4.10, `d(Y) ≤ d(X)`.
  have hdens := density_le_density_of_continuous_surjection f hf hsurj
  -- Separability means `d(·) ≤ ℵ₀`, so this bound transfers from `X` to `Y`.
  unfold Separable at hX ⊢
  exact hdens.trans hX

end Engelking

end I1_4_11

section I1_4_12

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.4.12. A continuous mapping is closed exactly when, for every set `B` in the
codomain and every open set `A` in the domain containing the preimage of `B`, some open set
`C` containing `B` has preimage inside `A`. -/
theorem isClosedMapping_iff_forall_open_preimage_subset
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) :
    IsClosedMapping f ↔
      ∀ B : Set Y, ∀ A : Set X, IsOpen A → f ⁻¹' B ⊆ A →
        ∃ C : Set Y, IsOpen C ∧ B ⊆ C ∧ f ⁻¹' C ⊆ A := by
  constructor
  · intro hfc B A hA hBA
    have hcl : ∀ Z : Set X, IsClosed Z → IsClosed (f '' Z) := hfc.2
    have hAc : IsClosed Aᶜ := isClosed_compl_iff.mpr hA
    -- the candidate `C` is the complement of the image of the complement of `A`
    refine ⟨(f '' Aᶜ)ᶜ, isOpen_compl_iff.mpr (hcl _ hAc), ?_, ?_⟩
    · intro y hyB hyimg
      obtain ⟨x, hxA, hxy⟩ := hyimg
      have hxB : x ∈ f ⁻¹' B := by
        show f x ∈ B
        rw [hxy]; exact hyB
      exact hxA (hBA hxB)
    · intro x hx
      by_contra hxA
      exact hx ⟨x, hxA, rfl⟩
  · intro h
    refine ⟨hf, ?_⟩
    intro F hF
    rw [← isOpen_compl_iff]
    obtain ⟨C, hCo, hBC, hpre⟩ :=
      h (f '' F)ᶜ Fᶜ hF.isOpen_compl (by
        intro x hx hxF
        exact hx ⟨x, hxF, rfl⟩)
    have heq : (f '' F)ᶜ = C := by
      apply Set.Subset.antisymm hBC
      intro y hyC hyimg
      obtain ⟨x, hxF, rfl⟩ := hyimg
      have hxC : x ∈ f ⁻¹' C := hyC
      exact hpre hxC hxF
    rw [heq]
    exact hCo

/-- Engelking 1.4.12. A continuous mapping is open exactly when, for every set `B` in the
codomain and every closed set `A` in the domain containing the preimage of `B`, some closed
set `C` containing `B` has preimage inside `A`. -/
theorem isOpenMapping_iff_forall_closed_preimage_subset
    {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]
    (f : X → Y) (hf : Continuous f) :
    IsOpenMapping f ↔
      ∀ B : Set Y, ∀ A : Set X, IsClosed A → f ⁻¹' B ⊆ A →
        ∃ C : Set Y, IsClosed C ∧ B ⊆ C ∧ f ⁻¹' C ⊆ A := by
  constructor
  · intro hfo B A hA hBA
    have ho : ∀ Z : Set X, IsOpen Z → IsOpen (f '' Z) := hfo.2
    have hAo : IsOpen Aᶜ := hA.isOpen_compl
    -- the candidate `C` is the complement of the image of the complement of `A`
    refine ⟨(f '' Aᶜ)ᶜ, isClosed_compl_iff.mpr (ho _ hAo), ?_, ?_⟩
    · intro y hyB hyimg
      obtain ⟨x, hxA, hxy⟩ := hyimg
      have hxB : x ∈ f ⁻¹' B := by
        show f x ∈ B
        rw [hxy]; exact hyB
      exact hxA (hBA hxB)
    · intro x hx
      by_contra hxA
      exact hx ⟨x, hxA, rfl⟩
  · intro h
    refine ⟨hf, ?_⟩
    intro U hU
    have hF : IsClosed Uᶜ := hU.isClosed_compl
    obtain ⟨C, hCc, hBC, hpre⟩ :=
      h (f '' U)ᶜ Uᶜ hF (by
        intro x hx hxU
        exact hx ⟨x, hxU, rfl⟩)
    have heq : f '' U = Cᶜ := by
      apply Set.Subset.antisymm
      · rintro y ⟨x, hxU, rfl⟩ hyC
        have hxF : x ∈ f ⁻¹' C := hyC
        exact hpre hxF hxU
      · intro y hyC
        by_contra hyimg
        exact hyC (hBC hyimg)
    rw [heq]
    exact hCc.isOpen_compl

end Engelking

end I1_4_12

section I1_4_13

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.4.13. A continuous mapping `f : X → Y` is closed exactly when, for every point `y`
of `Y` and every open set `U` of `X` containing the fibre `f⁻¹(y)`, some neighbourhood `V` of `y`
has preimage `f⁻¹(V)` contained in `U`. -/
theorem isClosedMapping_iff_forall_nbhd_preimage_subset {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsClosedMapping f ↔
      ∀ (y : Y) (U : Set X), IsOpen U → f ⁻¹' {y} ⊆ U →
        ∃ V : Set Y, IsNbhd y V ∧ f ⁻¹' V ⊆ U := by
  constructor
  · intro hcm y U hU hsub
    -- apply the criterion of 1.4.12 to the one-point set `{y}`
    obtain ⟨C, hCo, hyC, hpre⟩ :=
      (isClosedMapping_iff_forall_open_preimage_subset f hf).mp hcm {y} U hU hsub
    exact ⟨C, ⟨hCo, singleton_subset_iff.mp hyC⟩, hpre⟩
  · intro h
    refine (isClosedMapping_iff_forall_open_preimage_subset f hf).mpr ?_
    intro B A hA hBA
    -- for each point of `Y` choose a neighbourhood whose preimage lies in `A`, when the point is in `B`
    have hloc : ∀ y : Y, ∃ V : Set Y, y ∈ B → (IsNbhd y V ∧ f ⁻¹' V ⊆ A) := by
      intro y
      by_cases hy : y ∈ B
      · have hfib : f ⁻¹' {y} ⊆ A := fun x hx => hBA (by
          show f x ∈ B
          have : f x = y := hx
          rw [this]; exact hy)
        obtain ⟨V, hV, hVA⟩ := h y A hA hfib
        exact ⟨V, fun _ => ⟨hV, hVA⟩⟩
      · exact ⟨∅, fun h' => absurd h' hy⟩
    choose V hV using hloc
    refine ⟨⋃ y ∈ B, V y, isOpen_biUnion fun y hy => (hV y hy).1.1, ?_, ?_⟩
    · -- every point of `B` lies in its own neighbourhood
      intro y hyB
      exact mem_biUnion hyB (hV y hyB).1.2
    · -- a point of the preimage of the union lies in some `V y` with `y ∈ B`
      intro x hx
      obtain ⟨y, hyB, hxy⟩ := mem_iUnion₂.mp hx
      exact (hV y hyB).2 hxy

end Engelking

end I1_4_13

section I1_4_14

open Set Topology
namespace Engelking

universe u v

/-- Engelking 1.4.14. A continuous mapping is open exactly when some base of the domain is sent,
member by member, to open sets of the target. -/
theorem isOpenMapping_iff_exists_base_image_isOpen {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : Continuous f) :
    IsOpenMapping f ↔
      ∃ B : Set (Set X), IsBase B ∧ ∀ U ∈ B, IsOpen (f '' U) := by
  constructor
  · -- Forward: the family of all open sets is a base, and open mappings send it to open sets.
    intro h
    obtain ⟨_, h2⟩ := h
    exact ⟨{U : Set X | IsOpen U}, isBase_isOpen, fun U hU => h2 U hU⟩
  · -- Backward: a base is a topological basis, and for those the open-map condition reduces to
    -- its members, so Mathlib's basis criterion gives that `f` is an open map.
    rintro ⟨B, hB, himg⟩
    refine ⟨hf, ?_⟩
    intro A hA
    exact ((isBase_iff_isTopologicalBasis.1 hB).isOpenMap_iff.2 himg) A hA

end Engelking

end I1_4_14

section I1_4_15

open Set Topology
namespace Engelking

-- LOCAL DEF: the clamping map `ℝ → I` of 1.4.15, `x ↦ min(max(x, 0), 1)`, realised as
-- Mathlib's `projIcc` onto `[0, 1]`, which is the underlying set of `unitInterval`.
/-- Engelking 1.4.15. The clamping map `r : ℝ → I` onto the unit interval. -/
noncomputable def unitClamp (x : ℝ) : unitInterval :=
  Set.projIcc (0 : ℝ) 1 zero_le_one x

-- LOCAL DEF: the two-point discrete space `D = {0, 1}` of 1.4.15 (carries the discrete topology).
/-- Engelking 1.4.15. The two-point discrete space `D = {0, 1}`. -/
abbrev TwoPointDiscrete : Type := Fin 2

/-- Engelking 1.4.15. The two-point space `D = {0, 1}` carries the discrete topology. -/
instance : TopologicalSpace TwoPointDiscrete := ⊥

/-- Engelking 1.4.15. The mapping `g : K → D` of the Sorgenfrey line onto the two-point discrete
space, sending the reals below `0` to `0` and the reals at least `0` to `1`. -/
noncomputable def sorgenfreySign (x : SorgenfreyLine) : TwoPointDiscrete :=
  if (show ℝ from x) < 0 then (0 : Fin 2) else 1

/-- Engelking 1.4.15. The first-coordinate projection of the Niemytzki plane. -/
def niemytzkiFst (z : NiemytzkiPlane) : ℝ := z.1.1

/-- Engelking 1.4.15. The clamping map `r` agrees with the book's formula: it is `0` on `(-∞, 0]`,
the identity on `[0, 1]`, and `1` on `[1, ∞)`. -/
theorem unitClamp_formula :
    (∀ x : ℝ, x ≤ 0 → ((unitClamp x : unitInterval) : ℝ) = 0) ∧
    (∀ x : ℝ, 0 ≤ x → x ≤ 1 → ((unitClamp x : unitInterval) : ℝ) = x) ∧
    (∀ x : ℝ, 1 ≤ x → ((unitClamp x : unitInterval) : ℝ) = 1) := by
  refine ⟨fun x hx => ?_, fun x hx0 hx1 => ?_, fun x hx => ?_⟩
  · unfold unitClamp
    rw [Set.projIcc_of_le_left _ hx]
  · unfold unitClamp
    rw [Set.projIcc_of_mem _ ⟨hx0, hx1⟩]
  · unfold unitClamp
    rw [Set.projIcc_of_right_le _ hx]

theorem continuous_unitClamp : Continuous unitClamp :=
  continuous_projIcc (h := zero_le_one)

/-- Engelking 1.4.15. The clamping map `r : ℝ → I` is a closed mapping. -/
theorem isClosedMapping_unitClamp : IsClosedMapping unitClamp := by
  refine ⟨continuous_unitClamp, fun A hA => ?_⟩
  have hA' : A = (A ∩ Icc 0 1) ∪ (A ∩ Iic 0) ∪ (A ∩ Ici 1) := by
    ext x
    simp only [mem_union, mem_inter_iff, mem_Icc, mem_Iic, mem_Ici]
    constructor
    · intro hx
      rcases le_total x 0 with h | h
      · exact Or.inl (Or.inr ⟨hx, h⟩)
      · rcases le_total x 1 with h' | h'
        · exact Or.inl (Or.inl ⟨hx, h, h'⟩)
        · exact Or.inr ⟨hx, h'⟩
    · rintro ((⟨hx, -⟩ | ⟨hx, -⟩) | ⟨hx, -⟩) <;> exact hx
  rw [hA', image_union, image_union]
  refine IsClosed.union (IsClosed.union ?_ ?_) ?_
  · -- the part of `A` inside `[0, 1]` maps identically, hence is compact and closed
    exact ((isCompact_Icc.inter_left hA).image continuous_unitClamp).isClosed
  · refine Set.Subsingleton.isClosed ?_
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact Subtype.ext ((unitClamp_formula.1 x hx.2).trans (unitClamp_formula.1 y hy.2).symm)
  · refine Set.Subsingleton.isClosed ?_
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    exact Subtype.ext ((unitClamp_formula.2.2 x hx.2).trans (unitClamp_formula.2.2 y hy.2).symm)


/-- Engelking 1.4.15. The clamping map `r : ℝ → I` is not an open mapping. -/
theorem not_isOpenMapping_unitClamp : ¬ IsOpenMapping unitClamp := by
  rintro ⟨_, hop⟩
  have himg : unitClamp '' Iio 0 = {0} := by
    ext y
    constructor
    · rintro ⟨x, hx, rfl⟩
      rw [Set.mem_singleton_iff]
      exact Subtype.ext (unitClamp_formula.1 x hx.le)
    · intro hy
      rw [Set.mem_singleton_iff] at hy
      subst hy
      exact ⟨-1, by norm_num, Subtype.ext (by rw [unitClamp_formula.1 (-1) (by norm_num)]; rfl)⟩
  have h := hop (Iio 0) isOpen_Iio
  rw [himg] at h
  obtain ⟨t', ht', hpre⟩ := isOpen_induced_iff.1 h
  have h0t : ((0 : unitInterval) : ℝ) ∈ t' := by
    have : (0 : unitInterval) ∈ (Subtype.val ⁻¹' t' : Set unitInterval) := by
      rw [hpre]
      rfl
    exact this
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 ht' _ h0t
  have hy0 : (0 : ℝ) < min (ε / 2) 1 := lt_min (half_pos hε) one_pos
  have hy1 : min (ε / 2) 1 ≤ 1 := min_le_right _ _
  have hyε : min (ε / 2) 1 < ε := lt_of_le_of_lt (min_le_left _ _) (half_lt_self hε)
  have hmem : (⟨min (ε / 2) 1, hy0.le, hy1⟩ : unitInterval) ∈
      (Subtype.val ⁻¹' t' : Set unitInterval) := by
    show (min (ε / 2) 1 : ℝ) ∈ t'
    apply hball
    show |min (ε / 2) 1 - 0| < ε
    rw [sub_zero, abs_of_pos hy0]
    exact hyε
  rw [hpre, Set.mem_singleton_iff] at hmem
  have h2 : min (ε / 2) 1 = 0 := congrArg Subtype.val hmem
  exact hy0.ne' h2

/-- Local copy of the index lemma from 1.2.4 (kept here so this file depends only on the statements
it needs). -/
theorem niem15_nonneg (z : NiemytzkiPlane) : 0 ≤ z.1.2 := z.2

/-- Some index `i > 0` makes `1/i` smaller than a given positive number. -/
theorem niem15_exists_index_small {ε : ℝ} (hε : 0 < ε) :
    ∃ i : ℕ, 0 < i ∧ 1 / (i : ℝ) < ε := by
  obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
  exact ⟨n + 1, Nat.succ_pos n, by push_cast; exact hn⟩

/-- If `a² + b² < s²` with `s ≥ 0`, then `|a| < s` and `|b| < s`. -/
theorem niem15_abs_lt_of_sq {a b s : ℝ} (hs : 0 ≤ s) (h : a ^ 2 + b ^ 2 < s ^ 2) :
    |a| < s ∧ |b| < s :=
  ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg b]) hs,
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg a]) hs⟩

/-- A set in the Niemytzki plane is open as soon as each of its points has a basic
neighbourhood inside it. -/
theorem niem_isOpen_of_nbhd {U : Set NiemytzkiPlane}
    (h : ∀ z ∈ U, ∃ V ∈ niemytzkiNbhd z, V ⊆ U) : IsOpen U := by
  refine niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.2
    ⟨{V | V ∈ ⋃ x, niemytzkiNbhd x ∧ V ⊆ U}, fun V hV => hV.1, ?_⟩
  apply Set.Subset.antisymm
  · intro z hz
    obtain ⟨V, hVB, hVU⟩ := h z hz
    exact mem_sUnion.2 ⟨V, ⟨mem_iUnion.2 ⟨z, hVB⟩, hVU⟩,
      niemytzkiNbhd_nbhdSystemAxioms.mem z V hVB⟩
  · intro z hz
    obtain ⟨V, hV, hzV⟩ := hz
    exact hV.2 hzV

/-- Every point of an open set of the Niemytzki plane has a basic neighbourhood inside the set. -/
theorem niem_nbhd_of_isOpen {U : Set NiemytzkiPlane} (hU : IsOpen U) {z : NiemytzkiPlane}
    (hz : z ∈ U) : ∃ V ∈ niemytzkiNbhd z, V ⊆ U := by
  obtain ⟨A, hA, hUA⟩ := niemytzkiNbhd_nbhdSystemAxioms.isOpen_topologyOfNbhdSystem_iff.1 hU
  have hz' : z ∈ ⋃₀ A := by rw [← hUA]; exact hz
  obtain ⟨V, hVA, hzV⟩ := mem_sUnion.1 hz'
  obtain ⟨x, hxV⟩ := mem_iUnion.1 (hA hVA)
  have hVU : V ⊆ U := by
    rw [hUA]
    exact subset_sUnion_of_mem hVA
  obtain ⟨W, hWx, hWV⟩ := niemytzkiNbhd_nbhdSystemAxioms.trans z x V hzV hxV
  exact ⟨W, hWx, hWV.trans hVU⟩

/-- Around a point `z`, a basic neighbourhood `V` of `z` can be chosen so that all its points are
within `ε` of `z` in both coordinates. -/
theorem niem_eps_nbhd (z : NiemytzkiPlane) {ε : ℝ} (hε : 0 < ε) :
    ∃ V ∈ niemytzkiNbhd z, ∀ w ∈ V, |w.1.1 - z.1.1| < ε ∧ |w.1.2 - z.1.2| < ε := by
  by_cases hz : z.1.2 = 0
  · obtain ⟨i, hi, hsmall⟩ := niem15_exists_index_small (half_pos hε)
    refine ⟨tangentDisc z.1.1 (1 / (i : ℝ)) ∪ {z}, Or.inl ⟨hz, i, hi, rfl⟩, ?_⟩
    intro w hw
    rcases hw with hw | hw
    · have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2 := hw
      obtain ⟨h1, h2⟩ := niem15_abs_lt_of_sq (by positivity) hw'
      have h2' := (abs_lt.1 h2).2
      refine ⟨by linarith, ?_⟩
      rw [hz, sub_zero, abs_of_nonneg (niem15_nonneg w)]
      linarith
    · rw [mem_singleton_iff] at hw
      rw [hw]
      simp [hε]
  · have hpos : 0 < z.1.2 := lt_of_le_of_ne (niem15_nonneg z) (Ne.symm hz)
    obtain ⟨i, hi, hsmall⟩ := niem15_exists_index_small hε
    refine ⟨centredDisc z (1 / (i : ℝ)), Or.inr ⟨hpos, i, hi, rfl⟩, ?_⟩
    intro w hw
    have hw' : (w.1.1 - z.1.1) ^ 2 + (w.1.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2 := hw
    obtain ⟨h1, h2⟩ := niem15_abs_lt_of_sq (by positivity) hw'
    exact ⟨lt_trans h1 hsmall, lt_trans h2 hsmall⟩

/-- Projection of a basic neighbourhood: the first coordinates of its points cover an interval
around `z.1.1`. -/
theorem niem_nbhd_proj (z : NiemytzkiPlane) {V : Set NiemytzkiPlane} (hV : V ∈ niemytzkiNbhd z) :
    ∃ ε > 0, ∀ s : ℝ, |s - z.1.1| < ε → ∃ w ∈ V, w.1.1 = s := by
  rcases hV with ⟨hz, i, hi, rfl⟩ | ⟨hpos, i, hi, rfl⟩
  · have hi' : (0 : ℝ) < i := by exact_mod_cast hi
    have hnn : (0 : ℝ) ≤ 1 / (i : ℝ) := by positivity
    refine ⟨1 / (i : ℝ), one_div_pos.2 hi', fun s hs => ?_⟩
    refine ⟨⟨(s, 1 / (i : ℝ)), hnn⟩, Or.inl ?_, rfl⟩
    have hsq : (s - z.1.1) ^ 2 < (1 / (i : ℝ)) ^ 2 := sq_lt_sq' (abs_lt.1 hs).1 (abs_lt.1 hs).2
    have h0 : (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 = 0 := by ring
    show (s - z.1.1) ^ 2 + (1 / (i : ℝ) - 1 / (i : ℝ)) ^ 2 < (1 / (i : ℝ)) ^ 2
    rw [h0]
    linarith
  · have hi' : (0 : ℝ) < i := by exact_mod_cast hi
    refine ⟨1 / (i : ℝ), one_div_pos.2 hi', fun s hs => ?_⟩
    refine ⟨⟨(s, z.1.2), le_of_lt hpos⟩, ?_, rfl⟩
    have hsq : (s - z.1.1) ^ 2 < (1 / (i : ℝ)) ^ 2 := sq_lt_sq' (abs_lt.1 hs).1 (abs_lt.1 hs).2
    have h0 : (z.1.2 - z.1.2) ^ 2 = 0 := by ring
    show (s - z.1.1) ^ 2 + (z.1.2 - z.1.2) ^ 2 < (1 / (i : ℝ)) ^ 2
    rw [h0]
    linarith

/-- A real function on the Niemytzki plane that is locally controlled by the basic neighbourhoods
is continuous. -/
theorem niem_continuous_of_eps (f : NiemytzkiPlane → ℝ)
    (h : ∀ z : NiemytzkiPlane, ∀ ε > 0, ∃ V ∈ niemytzkiNbhd z, ∀ w ∈ V, |f w - f z| < ε) :
    Continuous f := by
  refine continuous_def.2 fun W hW => niem_isOpen_of_nbhd ?_
  intro z hz
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hW (f z) hz
  obtain ⟨V, hV, hVf⟩ := h z ε hε
  refine ⟨V, hV, fun w hw => hball ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  exact hVf w hw

theorem niem_continuous_fst : Continuous (fun z : NiemytzkiPlane => z.1.1) :=
  niem_continuous_of_eps _ fun z ε hε => by
    obtain ⟨V, hV, hVe⟩ := niem_eps_nbhd z hε
    exact ⟨V, hV, fun w hw => (hVe w hw).1⟩

theorem niem_continuous_snd : Continuous (fun z : NiemytzkiPlane => z.1.2) :=
  niem_continuous_of_eps _ fun z ε hε => by
    obtain ⟨V, hV, hVe⟩ := niem_eps_nbhd z hε
    exact ⟨V, hV, fun w hw => (hVe w hw).2⟩

/-- Engelking 1.4.15. The first-coordinate map `f : L → ℝ` of the Niemytzki plane is an open
mapping. -/
theorem isOpenMapping_niemytzkiFst : IsOpenMapping niemytzkiFst := by
  refine ⟨niem_continuous_fst, fun U hU => ?_⟩
  refine Metric.isOpen_iff.2 ?_
  rintro t ⟨z, hzU, rfl⟩
  obtain ⟨V, hV, hVU⟩ := niem_nbhd_of_isOpen hU hzU
  obtain ⟨ε, hε, hproj⟩ := niem_nbhd_proj z hV
  refine ⟨ε, hε, ?_⟩
  intro s hs
  rw [Metric.mem_ball, Real.dist_eq] at hs
  obtain ⟨w, hwV, hws⟩ := hproj s hs
  exact ⟨w, hVU hwV, hws⟩

/-- Engelking 1.4.15. The first-coordinate map `f : L → ℝ` of the Niemytzki plane is not a closed
mapping. -/
theorem not_isClosedMapping_niemytzkiFst : ¬ IsClosedMapping niemytzkiFst := by
  rintro ⟨_, hcl⟩
  -- The closed set `A = {(x, y) ∈ L : y ≥ 1, x y = 1}` projects onto `(0, 1]`.
  have hAc : IsClosed {z : NiemytzkiPlane | 1 ≤ z.1.2 ∧ z.1.1 * z.1.2 = 1} :=
    (isClosed_le continuous_const niem_continuous_snd).inter
      (isClosed_eq (niem_continuous_fst.mul niem_continuous_snd) continuous_const)
  have hcl0 : (0 : ℝ) ∈ closure (niemytzkiFst '' {z : NiemytzkiPlane | 1 ≤ z.1.2 ∧ z.1.1 * z.1.2 = 1}) := by
    rw [Metric.mem_closure_iff]
    intro ε hε
    obtain ⟨b, hb0, hb1, hbε⟩ : ∃ b : ℝ, 0 < b ∧ b ≤ 1 ∧ b < ε :=
      ⟨min 1 (ε / 2), lt_min one_pos (half_pos hε), min_le_left _ _,
        lt_of_le_of_lt (min_le_right _ _) (half_lt_self hε)⟩
    have hnn : (0 : ℝ) ≤ 1 / b := by positivity
    refine ⟨b, ⟨⟨(b, 1 / b), hnn⟩, ⟨one_le_one_div hb0 hb1, mul_one_div_cancel hb0.ne'⟩, rfl⟩, ?_⟩
    rw [Real.dist_eq, zero_sub, abs_neg, abs_of_pos hb0]
    exact hbε
  rw [(hcl _ hAc).closure_eq] at hcl0
  obtain ⟨z, ⟨_, hz2⟩, hz0⟩ := hcl0
  have hz1 : z.1.1 = 0 := hz0
  rw [hz1, zero_mul] at hz2
  exact zero_ne_one hz2

/-- The two-point space `D` is discrete. -/
theorem twoPointDiscrete_discrete : DiscreteTopology TwoPointDiscrete := ⟨rfl⟩

theorem sorgenfreySign_eq_zero_iff (x : SorgenfreyLine) :
    sorgenfreySign x = 0 ↔ (show ℝ from x) < 0 := by
  unfold sorgenfreySign
  split_ifs with h
  · exact ⟨fun _ => h, fun _ => rfl⟩
  · exact ⟨fun h' => absurd h' (by decide), fun h' => absurd h' h⟩

theorem sorgenfreySign_eq_one_iff (x : SorgenfreyLine) :
    sorgenfreySign x = 1 ↔ 0 ≤ (show ℝ from x) := by
  unfold sorgenfreySign
  split_ifs with h
  · exact ⟨fun h' => absurd h' (by decide), fun h' => absurd h' (not_le.2 h)⟩
  · exact ⟨fun _ => not_lt.1 h, fun _ => rfl⟩

/-- A subset of the Sorgenfrey line is open once each of its points `x` has some `[x, q[`
inside it. -/
theorem sorg_isOpen_of_forall (U : Set SorgenfreyLine)
    (h : ∀ x ∈ U, ∃ q : ℚ, (show ℝ from x) < q ∧
      ∀ y : ℝ, (show ℝ from x) ≤ y → y < q → (show SorgenfreyLine from y) ∈ U) :
    IsOpen U := by
  rw [isOpen_sorgenfreyLine_iff]
  refine ⟨{S | S ∈ sorgenfreyBase ∧ S ⊆ (U : Set ℝ)}, fun S hS => hS.1, ?_⟩
  apply Set.Subset.antisymm
  · intro x hx
    obtain ⟨q, hxq, hsub⟩ := h x hx
    exact mem_sUnion.2 ⟨(Set.Ico (show ℝ from x : ℝ) (q : ℝ) : Set ℝ),
      ⟨⟨(show ℝ from x : ℝ), q, hxq, rfl⟩, fun y hy => hsub y hy.1 hy.2⟩, le_rfl, hxq⟩
  · apply sUnion_subset
    intro S hS
    exact hS.2

theorem sorgenfreySign_continuous : Continuous sorgenfreySign := by
  have := twoPointDiscrete_discrete
  refine continuous_discrete_rng.2 (Fin.forall_fin_two.2 ⟨?_, ?_⟩)
  · refine sorg_isOpen_of_forall _ fun x hx => ?_
    have hx0 : (show ℝ from x) < 0 := (sorgenfreySign_eq_zero_iff x).1 hx
    refine ⟨0, by simpa using hx0, fun y _ hy => ?_⟩
    show sorgenfreySign _ = 0
    exact (sorgenfreySign_eq_zero_iff _).2 (by simpa using hy)
  · refine sorg_isOpen_of_forall _ fun x hx => ?_
    have hx0 : 0 ≤ (show ℝ from x) := (sorgenfreySign_eq_one_iff x).1 hx
    obtain ⟨q, hq⟩ := exists_rat_gt (show ℝ from x)
    refine ⟨q, hq, fun y hy1 _ => ?_⟩
    show sorgenfreySign _ = 1
    exact (sorgenfreySign_eq_one_iff _).2 (le_trans hx0 hy1)

/-- Engelking 1.4.15. The mapping `g : K → D` of the Sorgenfrey line onto the two-point discrete
space is a closed-and-open mapping. -/
theorem isClosedAndOpenMapping_sorgenfreySign : IsClosedAndOpenMapping sorgenfreySign := by
  have := twoPointDiscrete_discrete
  have hc := sorgenfreySign_continuous
  exact ⟨⟨hc, fun A _ => isClosed_discrete _⟩, hc, fun A _ => isOpen_discrete _⟩

end Engelking

end I1_4_15

section I1_4_16

open Set Topology
namespace Engelking

universe u

/-- Engelking 1.4.16. For an open mapping `f`, the character of the image of a point is at most
the character of the point. -/
theorem charAt_image_le_charAt_of_isOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f) :
    ∀ x : X, charAt (f x) ≤ charAt x := by
  obtain ⟨hcont, hopen⟩ := hf
  intro x
  -- images of a base at `x` form a base at `f x`
  obtain ⟨B, hB, hcard⟩ := exists_isBaseAt_mk_eq_charAt x
  have hB' : IsBaseAt (f x) ((fun U => f '' U) '' B) := by
    refine ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact ⟨hopen U (hB.1 U hU).1, mem_image_of_mem f (hB.1 U hU).2⟩
    · intro V hV
      have hpre : IsNbhd x (f ⁻¹' V) := ⟨hcont.isOpen_preimage V hV.1, hV.2⟩
      obtain ⟨U, hU, hxU, hUV⟩ := hB.2 (f ⁻¹' V) hpre
      exact ⟨f '' U, ⟨U, hU, rfl⟩, mem_image_of_mem f hxU, image_subset_iff.2 hUV⟩
  have hle : Cardinal.mk ((fun U => f '' U) '' B) ≤ Cardinal.mk B := Cardinal.mk_image_le
  exact (charAt_le_iff.2 ⟨_, hB', hle⟩).trans hcard.le

/-- Engelking 1.4.16. If an open mapping `f` maps `X` onto `Y`, then the weight of `Y` is at most
the weight of `X`. -/
theorem weight_le_weight_of_surjective_isOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f)
    (hfs : Function.Surjective f) :
    weight Y ≤ weight X := by
  obtain ⟨hcont, hopen⟩ := hf
  -- images of a base for `X` form a base for `Y`
  obtain ⟨B, hB, hcard⟩ := exists_isBase_mk_eq_weight (X := X)
  have hBn := isBase_iff_forall_isNbhd.1 hB
  have hB' : IsBase ((fun U => f '' U) '' B) := by
    refine isBase_iff_forall_isNbhd.2 ⟨?_, ?_⟩
    · rintro _ ⟨U, hU, rfl⟩
      exact hopen U (hBn.1 U hU)
    · intro y V hV
      obtain ⟨x, rfl⟩ := hfs y
      have hpre : IsNbhd x (f ⁻¹' V) := ⟨hcont.isOpen_preimage V hV.1, hV.2⟩
      obtain ⟨U, hU, hxU, hUV⟩ := hBn.2 x (f ⁻¹' V) hpre
      exact ⟨f '' U, ⟨U, hU, rfl⟩, mem_image_of_mem f hxU, image_subset_iff.2 hUV⟩
  have hle : Cardinal.mk ((fun U => f '' U) '' B) ≤ Cardinal.mk B := Cardinal.mk_image_le
  rw [← hcard]
  exact (weight_le_mk hB').trans hle

/-- Engelking 1.4.16. If an open mapping `f` maps `X` onto `Y`, then the character of `Y` is at
most the character of `X`. -/
theorem character_le_character_of_surjective_isOpenMapping {X : Type u} {Y : Type u}
    [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} (hf : IsOpenMapping f)
    (hfs : Function.Surjective f) :
    character Y ≤ character X := by
  rw [character_le_iff]
  intro y
  obtain ⟨x, rfl⟩ := hfs y
  exact (charAt_image_le_charAt_of_isOpenMapping hf x).trans (charAt_le_character x)

end Engelking

end I1_4_16
