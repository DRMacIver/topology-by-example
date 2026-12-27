/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CoreBase.Data
public import Mathlib.Topology.Order.UpperLowerSetTopology
public import Mathlib.Topology.Homotopy.Contractible
import TopologyByExample.Theorems.SpecializationContractions
import Mathlib.Tactic.NormNum
public import Mathlib.Topology.Algebra.Order.Archimedean

/-!
# Dense sets of times and homeomorphisms of the base

Ordinary points can be approximated in their own fixed vertex and tag
by points over any dense set of times. We take all points with rational
time as attachment points. Even though the base need not be Hausdorff,
these approximations show that a homeomorphism fixing all attachment
points must fix the entire base.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology TopologicalSpace ContinuousMap

namespace TopologyByExample.CoreBase

/-! ## A contractible grid with branching specializations

In the down-set topology on the integer grid, either coordinate can be
increased indefinitely. Clipping the first coordinate from above will
also give a convenient way to avoid a prescribed point.
-/

section

open Topology.WithLowerSet

/-- The integer grid with the product order and all lower sets open. -/
abbrev Grid := WithLowerSet (ℤ × ℤ)

namespace Grid

/-- Specializations increase both coordinates. -/
theorem spec {x y : Grid} : x ⤳ y ↔
    (ofLowerSet x).1 ≤ (ofLowerSet y).1 ∧ (ofLowerSet x).2 ≤ (ofLowerSet y).2 :=
  ofLowerSet_le_ofLowerSet.symm

instance : Countable Grid := Countable.of_equiv (ℤ × ℤ) toLowerSet

instance : T0Space Grid :=
  (t0Space_iff_inseparable _).mpr fun _ _ h ↦ ofLowerSet.injective
    (le_antisymm (spec.mp h.specializes) (spec.mp h.symm.specializes))

/-- The origin of the grid. -/
def origin : Grid := toLowerSet (0, 0)

/-- Push negative coordinates to zero. -/
def raise : C(Grid, Grid) := WithLowerSet.map
  ⟨fun p ↦ (max p.1 0, max p.2 0),
    fun _ _ h ↦ ⟨max_le_max h.1 le_rfl, max_le_max h.2 le_rfl⟩⟩

/-- The push increases both coordinates weakly. -/
theorem spec_raise (x : Grid) : x ⤳ raise x :=
  spec.mpr ⟨le_max_left _ _, le_max_left _ _⟩

/-- All pushed points are above the origin. -/
theorem origin_raise (x : Grid) : origin ⤳ raise x :=
  spec.mpr ⟨le_max_right _ _, le_max_right _ _⟩

instance : ContractibleSpace Grid := by
  refine (contractible_iff_id_nullhomotopic Grid).mpr ⟨origin, ?_⟩
  exact (SpecializationContractions.homotopic_of_specializes
    (g := raise) spec_raise).trans
    (SpecializationContractions.homotopic_of_specializes
      (f := ContinuousMap.const Grid origin) origin_raise).symm

/-- Clip the first coordinate strictly below that of a given point. -/
def cap (x : Grid) : C(Grid, Grid) := WithLowerSet.map
  ⟨fun p ↦ (min p.1 ((ofLowerSet x).1 - 1), p.2),
    fun _ _ h ↦ ⟨min_le_min h.1 le_rfl, h.2⟩⟩

/-- Clipping can only decrease the coordinates. -/
theorem cap_spec (x y : Grid) : cap x y ⤳ y :=
  spec.mpr ⟨min_le_left _ _, le_rfl⟩

/-- The chosen point is outside the clipped image. -/
theorem cap_ne (x y : Grid) : cap x y ≠ x := by
  have h : (ofLowerSet (cap x y)).1 < (ofLowerSet x).1 :=
    (min_le_right _ _).trans_lt (sub_lt_self _ one_pos)
  exact fun e ↦ h.ne (congrArg (fun z : Grid ↦ (ofLowerSet z).1) e)

/-- Every grid point starts an infinite chain of strict specializations. -/
theorem live (x : Grid) : Live x := by
  obtain ⟨⟨i, j⟩, rfl⟩ := toLowerSet.surjective x
  refine ⟨fun n ↦ toLowerSet (i + n, j), by simp, fun n ↦ ?_⟩
  simp only [toLowerSet_specializes_toLowerSet, Prod.mk_le_mk, ne_eq, toLowerSet_inj,
    Prod.mk.injEq]
  omega

/-- Each grid point has incomparable successors starting infinite chains. -/
theorem rich (x : Grid) : Rich x := by
  obtain ⟨⟨i, j⟩, rfl⟩ := toLowerSet.surjective x
  refine ⟨toLowerSet (i + 1, j), toLowerSet (i, j + 1),
    ?_, ?_, ?_, ?_, live _, live _⟩ <;>
    simp only [toLowerSet_specializes_toLowerSet, Prod.mk_le_mk] <;> omega

/-- Every point has infinitely many predecessors. -/
theorem lower (x : Grid) : ∃ f : ℕ → Grid, Injective f ∧ ∀ n, f n ⤳ x := by
  obtain ⟨⟨i, j⟩, rfl⟩ := toLowerSet.surjective x
  refine ⟨fun n ↦ toLowerSet (i - n, j), ?_, ?_⟩
  · intro m n h
    simp only [toLowerSet_inj, Prod.mk.injEq] at h
    omega
  · intro n
    simp only [toLowerSet_specializes_toLowerSet, Prod.mk_le_mk]
    omega

end Grid

end

/-! ## The underlying space and its coordinates

Start with the nonnegative real axis, truncated at four when requested.
Attach a copy of the vertex space at each time. Beyond three the copy may
be reduced to one vertex. An optional second copy over zero is open,
with each of its points specializing to the corresponding ordinary point.
We use the Sierpiński topology on propositions for this last construction.
-/

section

/-- Times available under the pseudocompactness choice. -/
def Allowed (P : Bool) (t : ℝ) : Prop := 0 ≤ t ∧ (P = true → t ≤ 4)

/-- The ordinary part has tag `False`. Points with tag `True` lie over zero. -/
abbrev Space {F : Type} (v : F × Grid) (P C Q : Bool) :=
  {p : ℝ × (F × Grid) × Prop // Allowed P p.1 ∧
    (Q = true → 3 < p.1 → p.2.1 = v) ∧ (p.2.2 → C = false ∧ p.1 = 0)}

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool}

/-- Real coordinate. -/
def time (x : Space v P C Q) : ℝ := x.val.1

/-- Vertex of the copy at the given time. -/
def vertex (x : Space v P C Q) : F × Grid := x.val.2.1

/-- Membership in the extra open copy over zero. -/
def tag (x : Space v P C Q) : Prop := x.val.2.2

/-- The three coordinates determine a point. -/
theorem eq_of_coords {x y : Space v P C Q} (ht : x.time = y.time)
    (hv : x.vertex = y.vertex) (he : x.tag = y.tag) : x = y :=
  Subtype.ext (Prod.ext ht (Prod.ext hv he))

/-- Every point has admissible time. -/
theorem allowed (x : Space v P C Q) : Allowed P x.time := x.property.1

/-- When requested, all times beyond three have a single vertex. -/
theorem whisker (x : Space v P C Q) (h : Q = true) (ht : 3 < x.time) : x.vertex = v :=
  x.property.2.1 h ht

/-- A second copy occurs only at zero, and only when requested. -/
theorem extra (x : Space v P C Q) (h : x.tag) : C = false ∧ x.time = 0 :=
  x.property.2.2 h

/-- Positive times admit ordinary points only. -/
theorem ordinary_tag (x : Space v P C Q) (h : x.time ≠ 0) : x.tag = False :=
  eq_false fun hx ↦ h (x.extra hx).2

/-- Construct an ordinary point with the prescribed vertex. -/
def ordinary (t : ℝ) (w : F × Grid) (ht : Allowed P t)
    (hw : Q = true → 3 < t → w = v) : Space v P C Q :=
  ⟨(t, w, False), ht, hw, False.elim⟩

/-- The point on the distinguished axis at any admissible time. -/
def axis (v : F × Grid) (C Q : Bool) (t : ℝ) (ht : Allowed P t) : Space v P C Q :=
  ordinary t v ht fun _ _ ↦ rfl

/-- The distinguished axis is a section of the time projection. -/
@[simp] theorem axis_time (t : ℝ) (ht : Allowed P t) :
    (axis v C Q t ht).time = t := rfl

/-- Time zero is always available. -/
theorem zero_allowed : Allowed P 0 := ⟨le_rfl, fun _ ↦ by norm_num⟩

instance : Nonempty (Space v P C Q) := ⟨axis v C Q 0 zero_allowed⟩

/-- Project a real number to the available time interval. -/
def clamp (P : Bool) (t : ℝ) : ℝ := if P then max 0 (min t 4) else max 0 t

/-- Clamping gives an available time. -/
theorem clamp_allowed (P : Bool) (t : ℝ) : Allowed P (clamp P t) := by
  cases P <;> simp [clamp, Allowed]

/-- Available times are fixed by clamping. -/
theorem clamp_eq {t : ℝ} (ht : Allowed P t) : clamp P t = t := by
  unfold clamp
  split
  · next h => rw [min_eq_left (ht.2 h), max_eq_right ht.1]
  · exact max_eq_right ht.1

variable [TopologicalSpace F]

/-- Continuity of the real projection. -/
@[fun_prop] theorem continuous_time : Continuous (time : Space v P C Q → ℝ) :=
  continuous_subtypeVal.fst

/-- Continuity of the vertex projection. -/
@[fun_prop] theorem continuous_vertex :
    Continuous (vertex : Space v P C Q → F × Grid) :=
  continuous_subtypeVal.snd.fst

/-- Continuity of the tag projection. -/
@[fun_prop] theorem continuous_tag : Continuous (tag : Space v P C Q → Prop) :=
  continuous_subtypeVal.snd.snd

/-- Specializations preserve time. -/
theorem spec_time {x y : Space v P C Q} (h : x ⤳ y) : x.time = y.time :=
  specializes_iff_eq.mp (h.map continuous_time)

/-- Coordinatewise characterization of specialization in the base. -/
theorem spec {x y : Space v P C Q} :
    x ⤳ y ↔ x.time = y.time ∧ x.vertex ⤳ y.vertex ∧ (y.tag → x.tag) := by
  rw [subtype_specializes_iff]
  change (x.time, x.vertex, x.tag) ⤳ (y.time, y.vertex, y.tag) ↔ _
  rw [specializes_prod, specializes_prod, specializes_iff_eq,
    Topology.IsUpperSet.specializes_iff_le (a := x.tag)]
  rfl

/-- A continuous section of time on its image, extended to the whole real line. -/
def line (v : F × Grid) (P C Q : Bool) : C(ℝ, Space v P C Q) where
  toFun t := axis v C Q (clamp P t) (clamp_allowed P t)
  continuous_toFun := by
    have h : Continuous (clamp P) := by unfold clamp; split_ifs <;> fun_prop
    exact (h.prodMk continuous_const).subtype_mk _

/-- The extended section recovers each admissible time. -/
theorem line_time {t : ℝ} (ht : Allowed P t) : (line v P C Q t).time = t := clamp_eq ht

/-- The section uses the distinguished vertex. -/
theorem line_vertex (t : ℝ) : (line v P C Q t).vertex = v := rfl

/-- The section takes ordinary values. -/
theorem line_tag (t : ℝ) : (line v P C Q t).tag = False := rfl

end Space

end

namespace Space

variable {F : Type} {v : F × Grid} {P C Q : Bool}

/-- The attachment set consists of all fibres at rational times. -/
def marks (v : F × Grid) (P C Q : Bool) : Set (Space v P C Q) :=
  {x | x.time ∈ range (Rat.cast : ℚ → ℝ)}

/-- A countable underlying space gives countably many marks. -/
theorem countable_marks [Countable F] : (marks v P C Q).Countable := by
  have h := (countable_range (Rat.cast : ℚ → ℝ)).prod
    (countable_univ : (univ : Set ((F × Grid) × Prop)).Countable)
  refine (h.preimage (f := fun x : Space v P C Q ↦ x.val) Subtype.val_injective).mono ?_
  intro x hx
  exact ⟨hx, mem_univ _⟩

variable [TopologicalSpace F]

/-- Approximation at the same vertex and tag, over a dense set of times.
At a point of the extra copy, the set of times has to contain zero. -/
theorem nearby {U : Set (Space v P C Q)} {x : Space v P C Q} (hU : IsOpen U) (hx : x ∈ U)
    {S : Set ℝ} (hS : Dense S) (h0 : x.tag → 0 ∈ S) :
    ∃ y ∈ U, y.time ∈ S ∧ y.val.2 = x.val.2 := by
  by_cases htag : x.tag
  · exact ⟨x, hx, by rw [(x.extra htag).2]; exact h0 htag, rfl⟩
  obtain ⟨W, hW, rfl⟩ := isOpen_induced_iff.mp hU
  let I := (fun t : ℝ ↦ (t, x.val.2)) ⁻¹' W
  have hi : IsOpen I := hW.preimage (continuous_id.prodMk continuous_const)
  have hm : x.time ∈ closure (Ioo 0 (max 3 x.time)) := by
    rw [closure_Ioo (ne_of_lt (lt_max_of_lt_left (by norm_num : (0 : ℝ) < 3)))]
    exact ⟨x.allowed.1, le_max_right _ _⟩
  have hne := mem_closure_iff.mp hm I hi hx
  obtain ⟨t, ⟨ht, hpos, hmax⟩, htS⟩ := hS.inter_open_nonempty _ (hi.inter isOpen_Ioo) hne
  have ha : Allowed P t := ⟨hpos.le, fun hP ↦ hmax.le.trans
    (max_le (by norm_num) (x.allowed.2 hP))⟩
  have hw : Q = true → 3 < t → x.vertex = v := fun hQ h3 ↦
    x.whisker hQ ((lt_max_iff.mp hmax).resolve_left (not_lt.mpr h3.le) |>.trans' h3)
  exact ⟨⟨(t, x.val.2), ha, hw, fun e ↦ (htag e).elim⟩, ht, htS, rfl⟩

/-- Every nonempty open set contains a mark. -/
theorem dense_marks : Dense (marks v P C Q) := by
  refine dense_iff_inter_open.mpr ?_
  rintro U hU ⟨x, hx⟩
  obtain ⟨y, hy, hr, _⟩ := nearby hU hx Rat.denseRange_cast fun _ ↦ ⟨0, Rat.cast_zero⟩
  exact ⟨y, hy, hr⟩

/-- All points above a mark are marked. -/
theorem above_mark {x y : Space v P C Q} (hx : x ∈ marks v P C Q) (h : x ⤳ y) :
    y ∈ marks v P C Q := by
  change y.time ∈ range (Rat.cast : ℚ → ℝ)
  rw [← spec_time h]
  exact hx

private theorem fixes_specializes (e : Space v P C Q ≃ₜ Space v P C Q)
    (he : ∀ x ∈ marks v P C Q, e x = x) (x : Space v P C Q) : x ⤳ e x := by
  have ht : time (e x) = time x := dense_marks.induction
    (P := fun z ↦ time (e z) = time z) (fun z hz ↦ congrArg time (he z hz))
    (isClosed_eq (continuous_time.comp e.continuous) continuous_time) x
  rw [subtype_specializes_iff]
  apply Specializes.prod (specializes_iff_eq.mpr ht.symm)
  refine specializes_iff_forall_open.mpr ?_
  intro U hU heU
  obtain ⟨y, hy, hr, hyx⟩ := nearby
    (hU.preimage (continuous_subtypeVal.comp e.continuous).snd)
    heU Rat.denseRange_cast fun _ ↦ ⟨0, Rat.cast_zero⟩
  change (e y).val.2 ∈ U at hy
  rwa [he y hr, hyx] at hy

/-- The pointwise stabilizer of the marks is trivial. -/
theorem rigid [T0Space F] (e : Space v P C Q ≃ₜ Space v P C Q)
    (he : ∀ x ∈ marks v P C Q, e x = x) : e = Homeomorph.refl _ := by
  apply Homeomorph.ext
  intro x
  have hs : ∀ y ∈ marks v P C Q, e.symm y = y :=
    fun y hy ↦ e.symm_apply_eq.mpr (he y hy).symm
  have h := fixes_specializes e.symm hs (e x)
  rw [e.symm_apply_apply] at h
  exact (inseparable_iff_specializes_and.mpr ⟨h, fixes_specializes e he x⟩).eq

end Space

end TopologyByExample.CoreBase
