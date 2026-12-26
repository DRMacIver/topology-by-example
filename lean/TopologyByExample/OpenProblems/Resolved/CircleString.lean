/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.HoustonAndNadlerContinua
import Mathlib.Topology.MetricSpace.HausdorffDistance

/-!
# Strings of circles

Let `C` be a closed subset of `[-1, 1]` that contains the end points. The string of circles over
`C` is the set of all points `(x, y)` of the plane with `-1 ≤ x ≤ 1` such that `|y|` is the
distance of `x` from `C`. It is a locally connected continuum, and its true cyclic elements are the
circles over the closures of the components of the complement of `C`, so they are finite graphs.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.OpenProblems.Resolved.CircleString

open HoustonAndNadlerContinua

/-- The string of circles over `C`. -/
def Str (C : Set ℝ) : Type :=
  {p : ℝ × ℝ // p.1 ∈ Icc (-1 : ℝ) 1 ∧ |p.2| = Metric.infDist p.1 C}

instance (C : Set ℝ) : MetricSpace (Str C) := inferInstanceAs (MetricSpace (Subtype _))

variable {C : Set ℝ}

/-- The first coordinate. -/
def ht (x : Str C) : ℝ := x.val.1

/-- The second coordinate. -/
def sd (x : Str C) : ℝ := x.val.2

theorem continuous_ht : Continuous (ht : Str C → ℝ) :=
  continuous_fst.comp continuous_subtypeVal

theorem continuous_sd : Continuous (sd : Str C → ℝ) :=
  continuous_snd.comp continuous_subtypeVal

theorem ht_mem (x : Str C) : ht x ∈ Icc (-1 : ℝ) 1 := x.property.1

theorem abs_sd (x : Str C) : |sd x| = Metric.infDist (ht x) C := x.property.2

theorem ext_str {x y : Str C} (h : ht x = ht y) (h' : sd x = sd y) : x = y :=
  Subtype.ext (Prod.ext h h')

/-- The sign belonging to a Boolean. -/
def sgn (s : Bool) : ℝ := if s then 1 else -1

theorem sgn_mul_self (s : Bool) : sgn s * sgn s = 1 := by cases s <;> simp [sgn]

theorem abs_sgn (s : Bool) : |sgn s| = 1 := by cases s <;> simp [sgn]

theorem eq_or_eq_not (s t : Bool) : s = t ∨ s = !t := by cases s <;> cases t <;> simp

/-- The two arcs of which the string consists. -/
noncomputable def arc (C : Set ℝ) (s : Bool) (t : ℝ) : Str C :=
  ⟨((projIcc (-1 : ℝ) 1 (by norm_num) t : ℝ),
    sgn s * Metric.infDist (projIcc (-1 : ℝ) 1 (by norm_num) t : ℝ) C),
    (projIcc (-1 : ℝ) 1 (by norm_num) t).property, by
      rw [abs_mul, abs_sgn, one_mul, abs_of_nonneg Metric.infDist_nonneg]⟩

theorem continuous_arc (s : Bool) : Continuous (arc C s) := by
  have h : Continuous fun t : ℝ ↦ (projIcc (-1 : ℝ) 1 (by norm_num) t : ℝ) :=
    continuous_subtypeVal.comp continuous_projIcc
  exact Continuous.subtype_mk
    (h.prodMk (continuous_const.mul ((Metric.continuous_infDist_pt C).comp h))) _

theorem ht_arc {s : Bool} {t : ℝ} (ht' : t ∈ Icc (-1 : ℝ) 1) : ht (arc C s t) = t := by
  change (projIcc (-1 : ℝ) 1 (by norm_num) t : ℝ) = t
  rw [projIcc_of_mem _ ht']

theorem sd_arc {s : Bool} {t : ℝ} (ht' : t ∈ Icc (-1 : ℝ) 1) :
    sd (arc C s t) = sgn s * Metric.infDist t C := by
  change sgn s * Metric.infDist (projIcc (-1 : ℝ) 1 (by norm_num) t : ℝ) C = _
  rw [projIcc_of_mem _ ht']

theorem exists_eq_arc (x : Str C) : ∃ s, x = arc C s (ht x) := by
  rcases le_total 0 (sd x) with h | h
  · refine ⟨true, ext_str (ht_arc (ht_mem x)).symm ?_⟩
    rw [sd_arc (ht_mem x), ← abs_sd, abs_of_nonneg h, sgn, ite_eq_left rfl, one_mul]
  · refine ⟨false, ext_str (ht_arc (ht_mem x)).symm ?_⟩
    rw [sd_arc (ht_mem x), ← abs_sd, abs_of_nonpos h]
    simp [sgn]

theorem arc_eq_of_mem {t : ℝ} (ht' : t ∈ Icc (-1 : ℝ) 1) (hC : t ∈ C) (s s' : Bool) :
    arc C s t = arc C s' t := by
  refine ext_str (by rw [ht_arc ht', ht_arc ht']) ?_
  rw [sd_arc ht', sd_arc ht', Metric.infDist_zero_of_mem hC, mul_zero, mul_zero]

theorem eq_arc_of_mem {x : Str C} (hC : ht x ∈ C) (s : Bool) : x = arc C s (ht x) := by
  obtain ⟨s', hs⟩ := exists_eq_arc x
  exact hs.trans (arc_eq_of_mem (ht_mem x) hC s' s)

theorem union_range : range (arc C true) ∪ range (arc C false) = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  obtain ⟨s, hs⟩ := exists_eq_arc x
  cases s
  · exact .inr ⟨_, hs.symm⟩
  · exact .inl ⟨_, hs.symm⟩

theorem isMetricContinuum (h1 : (1 : ℝ) ∈ C) : IsMetricContinuum (Str C) := by
  have hI1 : (1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by simp
  have hI0 : (-1 : ℝ) ∈ Icc (-1 : ℝ) 1 := by simp
  refine ⟨⟨⟨arc C true (-1), arc C true 1, fun h ↦ ?_⟩, ?_, ?_, inferInstance⟩, inferInstance⟩
  · have := congrArg ht h
    rw [ht_arc hI0, ht_arc hI1] at this
    norm_num at this
  · refine ⟨?_⟩
    have h : (univ : Set (Str C)) = arc C true '' Icc (-1) 1 ∪ arc C false '' Icc (-1) 1 := by
      refine (eq_univ_of_forall fun x ↦ ?_).symm
      obtain ⟨s, hs⟩ := exists_eq_arc x
      cases s
      · exact .inr ⟨_, ht_mem x, hs.symm⟩
      · exact .inl ⟨_, ht_mem x, hs.symm⟩
    rw [h]
    exact (isCompact_Icc.image (continuous_arc _)).union (isCompact_Icc.image (continuous_arc _))
  · rw [connectedSpace_iff_univ, ← union_range]
    exact (isConnected_range (continuous_arc _)).union
      ⟨arc C true 1, ⟨1, rfl⟩, 1, arc_eq_of_mem hI1 h1 _ _⟩ (isConnected_range (continuous_arc _))

theorem locallyConnectedSpace (h1 : (1 : ℝ) ∈ C) : LocallyConnectedSpace (Str C) := by
  have := (isMetricContinuum h1).1.2.1
  let q : Icc (-1 : ℝ) 1 ⊕ Icc (-1 : ℝ) 1 → Str C :=
    Sum.elim (fun t ↦ arc C true t) fun t ↦ arc C false t
  have hq : Continuous q := continuous_sumElim.2
    ⟨(continuous_arc _).comp continuous_subtypeVal, (continuous_arc _).comp continuous_subtypeVal⟩
  have hs : Function.Surjective q := by
    intro x
    obtain ⟨s, hs⟩ := exists_eq_arc x
    cases s
    · exact ⟨.inr ⟨ht x, ht_mem x⟩, hs.symm⟩
    · exact ⟨.inl ⟨ht x, ht_mem x⟩, hs.symm⟩
  have : LocallyConnectedSpace (Icc (-1 : ℝ) 1) :=
    (isQuotientMap_projIcc (h := by norm_num)).isCoinducing.locallyConnectedSpace
  have hqm : IsQuotientMap q := hq.isClosedMap.isQuotientMap hq hs
  exact hqm.isCoinducing.locallyConnectedSpace

/-- The part of the string over an interval. -/
def part (C : Set ℝ) (a b : ℝ) : Set (Str C) := {x | ht x ∈ Icc a b}

theorem mem_arc_image {a b : ℝ} {x : Str C} (hx : ht x ∈ Icc a b) :
    ∃ s, x ∈ arc C s '' Icc a b := by
  obtain ⟨s, hs⟩ := exists_eq_arc x
  exact ⟨s, _, hx, hs.symm⟩

/-- A circle stays connected when a point is removed. -/
theorem isConnected_part_sdiff (hC : IsClosed C) {a b : ℝ} (hab : a < b) (ha : -1 ≤ a)
    (hb : b ≤ 1) (haC : a ∈ C) (hbC : b ∈ C) (hgap : ∀ t ∈ Ioo a b, t ∉ C) (x : Str C) :
    IsConnected (part C a b \ {x}) := by
  have hI : Icc a b ⊆ Icc (-1 : ℝ) 1 := Icc_subset_Icc ha hb
  have haI : a ∈ Icc (-1 : ℝ) 1 := hI (left_mem_Icc.2 hab.le)
  have hbI : b ∈ Icc (-1 : ℝ) 1 := hI (right_mem_Icc.2 hab.le)
  have hconn : ∀ (s : Bool) (J : Set ℝ), J.OrdConnected → J.Nonempty →
      IsConnected (arc C s '' J) := fun s J hJ hJn ↦
    IsConnected.image ⟨hJn, hJ.isPreconnected⟩ _ (continuous_arc s).continuousOn
  have hsub : ∀ (s : Bool) (J : Set ℝ), J ⊆ Icc a b → ht x ∉ J →
      arc C s '' J ⊆ part C a b \ {x} := by
    rintro s J hJ hx _ ⟨t, ht', rfl⟩
    refine ⟨?_, fun h ↦ hx ?_⟩
    · change ht (arc C s t) ∈ Icc a b
      rw [ht_arc (hI (hJ ht'))]
      exact hJ ht'
    · rw [← mem_singleton_iff.1 h, ht_arc (hI (hJ ht'))]
      exact ht'
  by_cases hxa : ht x = a
  · have h : part C a b \ {x} = arc C true '' Ioc a b ∪ arc C false '' Ioc a b := by
      refine Subset.antisymm ?_ (union_subset (hsub _ _ Ioc_subset_Icc_self (by simp [hxa]))
        (hsub _ _ Ioc_subset_Icc_self (by simp [hxa])))
      rintro y ⟨hy, hyx⟩
      have hya : ht y ≠ a := by
        intro h
        refine hyx ((eq_arc_of_mem (h ▸ haC) true).trans ?_)
        rw [h, ← hxa]
        exact (eq_arc_of_mem (hxa ▸ haC) true).symm
      obtain ⟨s, hs⟩ := exists_eq_arc y
      have : y ∈ arc C s '' Ioc a b := ⟨_, ⟨lt_of_le_of_ne hy.1 hya.symm, hy.2⟩, hs.symm⟩
      cases s
      · exact .inr this
      · exact .inl this
    rw [h]
    exact (hconn _ _ ordConnected_Ioc ⟨b, hab, le_rfl⟩).union
      ⟨arc C true b, ⟨b, ⟨hab, le_rfl⟩, rfl⟩, b, ⟨hab, le_rfl⟩, arc_eq_of_mem hbI hbC _ _⟩
      (hconn _ _ ordConnected_Ioc ⟨b, hab, le_rfl⟩)
  by_cases hxb : ht x = b
  · have h : part C a b \ {x} = arc C true '' Ico a b ∪ arc C false '' Ico a b := by
      refine Subset.antisymm ?_ (union_subset (hsub _ _ Ico_subset_Icc_self (by simp [hxb]))
        (hsub _ _ Ico_subset_Icc_self (by simp [hxb])))
      rintro y ⟨hy, hyx⟩
      have hya : ht y ≠ b := by
        intro h
        refine hyx ((eq_arc_of_mem (h ▸ hbC) true).trans ?_)
        rw [h, ← hxb]
        exact (eq_arc_of_mem (hxb ▸ hbC) true).symm
      obtain ⟨s, hs⟩ := exists_eq_arc y
      have : y ∈ arc C s '' Ico a b := ⟨_, ⟨hy.1, lt_of_le_of_ne hy.2 hya⟩, hs.symm⟩
      cases s
      · exact .inr this
      · exact .inl this
    rw [h]
    exact (hconn _ _ ordConnected_Ico ⟨a, le_rfl, hab⟩).union
      ⟨arc C true a, ⟨a, ⟨le_rfl, hab⟩, rfl⟩, a, ⟨le_rfl, hab⟩, arc_eq_of_mem haI haC _ _⟩
      (hconn _ _ ordConnected_Ico ⟨a, le_rfl, hab⟩)
  obtain ⟨s, hs⟩ := exists_eq_arc x
  -- the circle is the union of the other arc and the two pieces of this arc
  have hy : ∀ y ∈ part C a b \ {x}, y ∈ (arc C (!s) '' Icc a b \ {x}) ∪
      (arc C s '' (Icc a b ∩ Iio (ht x)) ∪ arc C s '' (Icc a b ∩ Ioi (ht x))) := by
    rintro y ⟨hy, hyx⟩
    obtain ⟨s', hs'⟩ := exists_eq_arc y
    rcases eq_or_eq_not s' s with rfl | rfl
    · right
      rcases lt_trichotomy (ht y) (ht x) with h | h | h
      · exact .inl ⟨_, ⟨hy, h⟩, hs'.symm⟩
      · exact absurd (hs'.trans (h ▸ hs.symm)) hyx
      · exact .inr ⟨_, ⟨hy, h⟩, hs'.symm⟩
    · exact .inl ⟨⟨_, hy, hs'.symm⟩, hyx⟩
  by_cases hx : ht x ∈ Icc a b
  swap
  · have : part C a b \ {x} = arc C true '' Icc a b ∪ arc C false '' Icc a b := by
      refine Subset.antisymm ?_ (union_subset (hsub _ _ subset_rfl hx) (hsub _ _ subset_rfl hx))
      rintro y ⟨hy, -⟩
      obtain ⟨s, hs⟩ := mem_arc_image hy
      cases s
      · exact .inr hs
      · exact .inl hs
    rw [this]
    exact (hconn _ _ ordConnected_Icc ⟨a, le_rfl, hab.le⟩).union
      ⟨arc C true a, ⟨a, ⟨le_rfl, hab.le⟩, rfl⟩, a, ⟨le_rfl, hab.le⟩, arc_eq_of_mem haI haC _ _⟩
      (hconn _ _ ordConnected_Icc ⟨a, le_rfl, hab.le⟩)
  have hax : a < ht x := lt_of_le_of_ne hx.1 (Ne.symm hxa)
  have hxb' : ht x < b := lt_of_le_of_ne hx.2 hxb
  by_cases hxC : x ∈ arc C (!s) '' Icc a b
  · exfalso
    obtain ⟨t, ht', h⟩ := hxC
    have h1 := congrArg ht h
    rw [ht_arc (hI ht')] at h1
    have h2 := congrArg sd (h.trans hs)
    rw [sd_arc (hI ht'), sd_arc (ht_mem x), h1] at h2
    have h3 := (hC.notMem_iff_infDist_pos ⟨a, haC⟩).1 (hgap _ ⟨hax, hxb'⟩)
    cases s <;> simp [sgn] at h2 <;> linarith
  · have hO : arc C (!s) '' Icc a b ⊆ part C a b \ {x} := by
      rintro _ ⟨t, ht', rfl⟩
      refine ⟨?_, fun h ↦ hxC ⟨t, ht', h⟩⟩
      change ht (arc C (!s) t) ∈ Icc a b
      rwa [ht_arc (hI ht')]
    have h : part C a b \ {x} = arc C (!s) '' Icc a b ∪ arc C s '' (Icc a b ∩ Iio (ht x)) ∪
        arc C s '' (Icc a b ∩ Ioi (ht x)) := by
      refine Subset.antisymm (fun y hy' ↦ ?_) (union_subset (union_subset hO
        (hsub _ _ inter_subset_left (by simp))) (hsub _ _ inter_subset_left (by simp)))
      rcases hy y hy' with h | h | h
      · exact .inl (.inl h.1)
      · exact .inl (.inr h)
      · exact .inr h
    rw [h]
    have ha' : a ∈ Icc a b ∩ Iio (ht x) := ⟨⟨le_rfl, hab.le⟩, hax⟩
    have hb' : b ∈ Icc a b ∩ Ioi (ht x) := ⟨⟨hab.le, le_rfl⟩, hxb'⟩
    refine IsConnected.union ⟨arc C s b, .inl ⟨b, hb'.1, arc_eq_of_mem hbI hbC _ _⟩, b, hb', rfl⟩
      (IsConnected.union ⟨arc C s a, ⟨a, ha'.1, arc_eq_of_mem haI haC _ _⟩, a, ha', rfl⟩
        (hconn _ _ ordConnected_Icc ⟨a, ha'.1⟩)
        (hconn _ _ (ordConnected_Icc.inter ordConnected_Iio) ⟨a, ha'⟩))
        (hconn _ _ (ordConnected_Icc.inter ordConnected_Ioi) ⟨b, hb'⟩)

theorem isConnected_part {a b : ℝ} (hab : a < b) (ha : -1 ≤ a) (hb : b ≤ 1) (haC : a ∈ C) :
    IsConnected (part C a b) := by
  have hI : Icc a b ⊆ Icc (-1 : ℝ) 1 := Icc_subset_Icc ha hb
  have h : part C a b = arc C true '' Icc a b ∪ arc C false '' Icc a b := by
    refine Subset.antisymm (fun y hy ↦ ?_) (union_subset ?_ ?_)
    · obtain ⟨s, hs⟩ := mem_arc_image hy
      cases s
      · exact .inr hs
      · exact .inl hs
    all_goals
      rintro _ ⟨t, ht', rfl⟩
      change ht (arc C _ t) ∈ Icc a b
      rwa [ht_arc (hI ht')]
  have hconn : ∀ s : Bool, IsConnected (arc C s '' Icc a b) := fun s ↦
    IsConnected.image (isConnected_Icc hab.le) _ (continuous_arc s).continuousOn
  rw [h]
  exact (hconn _).union ⟨arc C true a, ⟨a, ⟨le_rfl, hab.le⟩, rfl⟩, a, ⟨le_rfl, hab.le⟩,
    arc_eq_of_mem (hI ⟨le_rfl, hab.le⟩) haC _ _⟩ (hconn _)

/-- The circles are finite graphs. -/
theorem isFiniteGraph_part (hC : IsClosed C) {a b : ℝ} (hab : a < b) (ha : -1 ≤ a) (hb : b ≤ 1)
    (haC : a ∈ C) (h1 : (1 : ℝ) ∈ C) (hgap : ∀ t ∈ Ioo a b, t ∉ C) :
    IsFiniteGraph (part C a b) := by
  have hI : Icc a b ⊆ Icc (-1 : ℝ) 1 := Icc_subset_Icc ha hb
  have hcpt : CompactSpace (Str C) := (isMetricContinuum h1).1.2.1
  have hcl : IsClosed (part C a b) := isClosed_Icc.preimage continuous_ht
  -- the affine parametrisation of the interval
  let l : unitInterval → ℝ := fun t ↦ a + (b - a) * (t : ℝ)
  have hl : Continuous l := by fun_prop
  have hlI : ∀ t, l t ∈ Icc a b := by
    intro t
    have h0 : (0 : ℝ) ≤ (t : ℝ) := t.property.1
    have h1 : (t : ℝ) ≤ 1 := t.property.2
    constructor <;> simp only [l] <;> nlinarith
  have hlinj : Function.Injective l := by
    intro s t h
    simp only [l] at h
    exact Subtype.ext (mul_left_cancel₀ (sub_pos.2 hab).ne' (add_left_cancel h))
  have hlsurj : ∀ x ∈ Icc a b, ∃ t, l t = x := by
    intro x hx
    have hp := sub_pos.2 hab
    refine ⟨⟨(x - a) / (b - a), div_nonneg (sub_nonneg.2 hx.1) hp.le,
      (div_le_one hp).2 (by linarith [hx.2])⟩, ?_⟩
    simp only [l]
    field_simp
    ring
  let e : Bool → unitInterval → part C a b := fun s t ↦ ⟨arc C s (l t), by
    change ht (arc C s (l t)) ∈ Icc a b
    rw [ht_arc (hI (hlI t))]
    exact hlI t⟩
  have hhe : ∀ s t, ht (e s t).val = l t := fun s t ↦ ht_arc (hI (hlI t))
  have hec : ∀ s, Continuous (e s) := fun s ↦ Continuous.subtype_mk ((continuous_arc s).comp hl) _
  have heemb : ∀ s, IsEmbedding (e s) := fun s ↦ by
    refine ((hec s).isClosedEmbedding fun t t' h ↦ hlinj ?_).isEmbedding
    rw [← hhe s t, ← hhe s t', h]
  have hends : ∀ s s' t t', s ≠ s' → e s t = e s' t' → (t = 0 ∨ t = 1) ∧ (t' = 0 ∨ t' = 1) := by
    intro s s' t t' hs h
    have h1 : l t = l t' := by rw [← hhe s t, ← hhe s' t', h]
    obtain rfl := hlinj h1
    rw [and_self]
    have h2 : sgn s * Metric.infDist (l t) C = sgn s' * Metric.infDist (l t) C := by
      rw [← sd_arc (hI (hlI t)), ← sd_arc (hI (hlI t))]
      exact congrArg (fun x ↦ sd x.val) h
    have h3 : Metric.infDist (l t) C = 0 := by
      cases s <;> cases s' <;> simp [sgn] at h2 hs <;> linarith
    have h4 : l t ∈ C := (hC.mem_iff_infDist_zero ⟨a, haC⟩).2 h3
    by_cases h5 : l t = a
    · refine .inl (hlinj ?_)
      rw [h5]
      simp [l]
    by_cases h6 : l t = b
    · refine .inr (hlinj ?_)
      rw [h6]
      simp [l]
    exact absurd h4 (hgap _ ⟨lt_of_le_of_ne (hlI t).1 (Ne.symm h5), lt_of_le_of_ne (hlI t).2 h6⟩)
  have hcon := isConnected_part hab ha hb haC
  refine ⟨⟨⟨⟨e true 0, e true 1, fun h ↦ zero_ne_one ((heemb true).injective h)⟩,
    isCompact_iff_compactSpace.1 hcl.isCompact, isConnected_iff_connectedSpace.1 hcon,
    inferInstance⟩, inferInstance⟩, 2, fun k ↦ e (k = 0), fun k ↦ heemb _, ?_, ?_⟩
  · refine eq_univ_of_forall fun x ↦ ?_
    obtain ⟨s, hs⟩ := exists_eq_arc x.val
    obtain ⟨t, ht'⟩ := hlsurj _ x.property
    have : x = e s t := Subtype.ext (by rw [hs]; exact congrArg (arc C s) ht'.symm)
    cases s
    · exact mem_iUnion.2 ⟨1, t, by simp [this]⟩
    · exact mem_iUnion.2 ⟨0, t, by simp [this]⟩
  · intro i j hij s t h
    refine hends _ _ s t ?_ h
    fin_cases i <;> fin_cases j <;> simp at hij ⊢

/-- A set without cut points lies over the closure of a component of the complement of `C`. -/
theorem subset_part {D : Set (Str C)} (hcut : ∀ x ∈ D, IsConnected (D \ {x}))
    (hD : IsConnected D) {x y : Str C} (hx : x ∈ D) (hy : y ∈ D) {c : ℝ} (hc : c ∈ C)
    (hxc : ht x < c) : ht y ≤ c := by
  by_contra! hcy
  have hord : (ht '' D).OrdConnected :=
    (hD.isPreconnected.image _ continuous_ht.continuousOn).ordConnected
  obtain ⟨z, hz, hzc⟩ := hord.out ⟨x, hx, rfl⟩ ⟨y, hy, rfl⟩ ⟨hxc.le, hcy.le⟩
  have h2 : ((ht : Str C → ℝ) '' (D \ {z})).OrdConnected :=
    ((hcut z hz).isPreconnected.image _ continuous_ht.continuousOn).ordConnected
  obtain ⟨w, hw, hwc⟩ := h2.out ⟨x, ⟨hx, fun h ↦ hxc.ne (by rw [mem_singleton_iff.1 h, hzc])⟩, rfl⟩
    ⟨y, ⟨hy, fun h ↦ hcy.ne' (by rw [mem_singleton_iff.1 h, hzc])⟩, rfl⟩ ⟨hxc.le, hcy.le⟩
  refine hw.2 ?_
  have h3 := eq_arc_of_mem (hwc ▸ hc) true
  have h4 := eq_arc_of_mem (hzc ▸ hc) true
  rw [hwc] at h3
  rw [hzc] at h4
  exact h3.trans h4.symm

/-- The true cyclic elements of a string of circles are finite graphs. -/
theorem isFiniteGraph_of_isTrueCyclicElement (hC : IsClosed C) (h0 : (-1 : ℝ) ∈ C)
    (h1 : (1 : ℝ) ∈ C) {D : Set (Str C)} (hD : IsTrueCyclicElement D) : IsFiniteGraph D := by
  obtain ⟨hconn, hnt, hcut, hmax⟩ := hD
  obtain ⟨x, hx, y, hy, hxy, m, hmC, hm⟩ :
      ∃ x ∈ D, ∃ y ∈ D, x ≠ y ∧ ∃ m, m ∉ C ∧ m ∈ Icc (ht x) (ht y) := by
    obtain ⟨x, hx, y, hy, hxy⟩ := hnt
    wlog hle : ht x ≤ ht y generalizing x y
    · exact this y hy x hx hxy.symm (le_of_not_ge hle)
    refine ⟨x, hx, y, hy, hxy, ?_⟩
    by_contra! hall
    rcases hle.eq_or_lt with h | h
    · have hxC : ht x ∈ C := by_contra fun h' ↦ hall _ h' ⟨le_rfl, h.le⟩
      refine hxy ((eq_arc_of_mem hxC true).trans ?_)
      rw [h]
      exact (eq_arc_of_mem (h ▸ hxC) true).symm
    · obtain ⟨c, hc⟩ := exists_between h
      obtain ⟨m, hm⟩ := exists_between hc.1
      have hcC : c ∈ C := by_contra fun h' ↦ hall _ h' ⟨hc.1.le, hc.2.le⟩
      exact absurd (subset_part hcut hconn hx hy hcC hc.1) (not_le.2 hc.2)
  have hmI : m ∈ Icc (-1 : ℝ) 1 := ⟨(ht_mem x).1.trans hm.1, hm.2.trans (ht_mem y).2⟩
  obtain ⟨a, ⟨haC, haI⟩, hamax⟩ :=
    ((isCompact_Icc (a := (-1 : ℝ)) (b := m)).inter_left hC).exists_isGreatest
      ⟨-1, h0, le_rfl, hmI.1⟩
  obtain ⟨b, ⟨hbC, hbI⟩, hbmin⟩ :=
    ((isCompact_Icc (a := m) (b := (1 : ℝ))).inter_left hC).exists_isLeast
      ⟨1, h1, hmI.2, le_rfl⟩
  have ham : a < m := lt_of_le_of_ne haI.2 fun h ↦ hmC (h ▸ haC)
  have hmb : m < b := lt_of_le_of_ne hbI.1 fun h ↦ hmC (h ▸ hbC)
  have hgap : ∀ t ∈ Ioo a b, t ∉ C := by
    intro t ht' htC
    rcases le_total t m with h | h
    · exact absurd (hamax ⟨htC, haI.1.trans ht'.1.le, h⟩) (not_le.2 ht'.1)
    · exact absurd (hbmin ⟨htC, h, ht'.2.le.trans hbI.2⟩) (not_le.2 ht'.2)
  have hsub : D ⊆ part C a b := by
    intro z hz
    refine ⟨?_, ?_⟩
    · by_contra! h
      exact absurd ((subset_part hcut hconn hz hy haC h).trans_lt ham) (not_lt.2 hm.2)
    · by_contra! h
      exact absurd (subset_part hcut hconn hx hz hbC (hm.1.trans_lt hmb)) (not_le.2 h)
  have hab := ham.trans hmb
  have h := hmax (part C a b) (isConnected_part hab haI.1 hbI.2 haC) hsub fun z _ ↦
    isConnected_part_sdiff hC hab haI.1 hbI.2 haC hbC hgap z
  rw [← h]
  exact isFiniteGraph_part hC hab haI.1 hbI.2 haC h1 hgap

end TopologyByExample.OpenProblems.Resolved.CircleString
