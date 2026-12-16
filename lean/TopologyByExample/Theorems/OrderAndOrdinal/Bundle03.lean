/-
Copyright (c) 2026 David R. MacIver, Evgenii Pavlov, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Evgenii Pavlov, Deklan Webster
-/
module

public import Mathlib.Analysis.Real.Cardinality
import Mathlib.SetTheory.Cardinal.Cofinality.Club
import Mathlib.SetTheory.Cardinal.Pigeonhole
public import Mathlib.Topology.Instances.Nat
public import Mathlib.Topology.Order.DenselyOrdered
public import Mathlib.Topology.Order.LowerUpperTopology
public import Mathlib.Topology.Order.OrderClosed
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.UnitInterval
public import TopologyByExample.Spaces.SorgenfreyLine
public import TopologyByExample.Spaces.OrderAndOrdinal.Bundle04
public import TopologyByExample.Theorems.ArcConnectedness
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.General.Bundle04

/-!
# `TopologyByExample.Theorems.OrderAndOrdinal.Bundle03`

Consolidated from 4 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Theorems.SorgenfreyNonOrderable
section _Consolidated_001

/-!
# The Sorgenfrey line is not linearly orderable

Suppose a linear order `≺` on the real line induces the Sorgenfrey topology. Every point that is a
limit from both sides in the order `≺` has an order interval `(d, f)` with rational ends (a
countable dense set) inside `[x, x + 1)`, which makes `x` the real minimum of that interval, so
there are only countably many such points. The remaining points are the least and greatest points
and the points with an immediate predecessor or successor. Counting the latter uses an
approximation argument for jumps: each jump `a ≺ y` is recorded by a rational `d ≺ a` and a
scale `n`, and two jumps with the same record would lie in one convex set of small real diameter.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.SatV1

/-- The properties of the Sorgenfrey topology, relative to a bijection `e` with the real line,
used in the argument: the sets `[e y, e y + ε)` form a base of neighbourhoods of `y`. -/
structure SorgenfreyLike {Y : Type*} [TopologicalSpace Y] (e : Y ≃ ℝ) : Prop where
  /-- Half-open windows are neighbourhoods. -/
  window_mem : ∀ y (ε : ℝ), 0 < ε → {z | e y ≤ e z ∧ e z < e y + ε} ∈ 𝓝 y
  /-- Every neighbourhood contains a half-open window. -/
  window_sub : ∀ y (U : Set Y), U ∈ 𝓝 y → ∃ ε : ℝ, 0 < ε ∧ {z | e y ≤ e z ∧ e z < e y + ε} ⊆ U

section

variable {Y : Type*} [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] {e : Y ≃ ℝ}

omit [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] in
/-- A countable set of points with rational coordinates. -/
def ratPoints (e : Y ≃ ℝ) : Set Y := range fun q : ℚ => e.symm q

omit [TopologicalSpace Y] [LinearOrder Y] [OrderTopology Y] in
theorem countable_ratPoints : (ratPoints e).Countable := countable_range _

omit [LinearOrder Y] [OrderTopology Y] in
/-- Every nonempty open set of a Sorgenfrey-like space meets the rational points. -/
theorem exists_ratPoint_mem (h : SorgenfreyLike e) {U : Set Y} (hU : IsOpen U)
    (hne : U.Nonempty) : ∃ d ∈ ratPoints e, d ∈ U := by
  obtain ⟨y, hy⟩ := hne
  obtain ⟨ε, hε, hsub⟩ := h.window_sub y U (hU.mem_nhds hy)
  obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn (show e y < e y + ε by linarith)
  exact ⟨e.symm q, ⟨q, rfl⟩, hsub ⟨by simpa using hq1.le, by simpa using hq2⟩⟩

omit [LinearOrder Y] [OrderTopology Y] in
theorem not_isOpen_singleton (h : SorgenfreyLike e) (z : Y) : ¬IsOpen ({z} : Set Y) := by
  intro ho
  obtain ⟨ε, hε, hsub⟩ := h.window_sub z {z} (ho.mem_nhds rfl)
  have hw : e.symm (e z + ε / 2) ∈ ({z} : Set Y) :=
    hsub ⟨by simp; linarith, by simp; linarith⟩
  have : e.symm (e z + ε / 2) = z := hw
  have h2 := congrArg e this
  simp at h2
  linarith

/-- The set of points with a window-sized convex neighbourhood on each side is countable:
two-sided limits of the order. -/
theorem countable_twoSided (h : SorgenfreyLike e) :
    {x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧ (∀ a, a < x → (Ioo a x).Nonempty) ∧
      ∀ b, x < b → (Ioo x b).Nonempty}.Countable := by
  set S := {x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧ (∀ a, a < x → (Ioo a x).Nonempty) ∧
      ∀ b, x < b → (Ioo x b).Nonempty} with hS
  have hex : ∀ x ∈ S, ∃ p : Y × Y, p.1 ∈ ratPoints e ∧ p.2 ∈ ratPoints e ∧ x ∈ Ioo p.1 p.2 ∧
      Ioo p.1 p.2 ⊆ {z | e x ≤ e z ∧ e z < e x + 1} := by
    rintro x ⟨hl, hu, hlim, hlim'⟩
    obtain ⟨l, u, hxlu, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset' hl hu).1
      (h.window_mem x 1 one_pos)
    obtain ⟨d, hd, hdl⟩ := exists_ratPoint_mem h isOpen_Ioo (hlim l hxlu.1)
    obtain ⟨f, hf, hfu⟩ := exists_ratPoint_mem h isOpen_Ioo (hlim' u hxlu.2)
    exact ⟨(d, f), hd, hf, ⟨hdl.2, hfu.1⟩,
      (Ioo_subset_Ioo hdl.1.le hfu.2.le).trans hsub⟩
  choose! Φ hΦ using hex
  refine MapsTo.countable_of_injOn (f := Φ) (t := ratPoints e ×ˢ ratPoints e) (fun x hx => ?_)
    (fun x hx x' hx' hxx' => ?_) (countable_ratPoints.prod countable_ratPoints)
  · exact ⟨(hΦ x hx).1, (hΦ x hx).2.1⟩
  · have h1 := (hΦ x hx).2.2.2 (by rw [hxx']; exact (hΦ x' hx').2.2.1)
    have h2 := (hΦ x' hx').2.2.2 (by rw [← hxx']; exact (hΦ x hx).2.2.1)
    exact e.injective (le_antisymm h1.1 h2.1)

/-- A point with an immediate predecessor. -/
def HasPred (y : Y) : Prop := ∃ a, a < y ∧ ∀ z, a < z → ¬z < y

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem pair_aux (n : ℕ) (d : Y) {y a a' : Y} {C' : Set Y}
    (hay : a < y) (hmin : ∀ z, a < z → ¬z < y) (hr : 1 / ((n : ℝ) + 1) < |e y - e a|)
    (hda : d < a) (ha' : a' ∈ C') (hd' : d ∈ C') (hC' : C'.OrdConnected)
    (hdiam : ∀ z ∈ C', ∀ w ∈ C', |e z - e w| < 1 / ((n : ℝ) + 1)) (haa' : a < a') :
    False := by
  have hya' : y ≤ a' := by
    by_contra hlt
    exact hmin a' haa' (not_le.1 hlt)
  have hmemA : a ∈ C' := hC'.out hd' ha' ⟨hda.le, haa'.le⟩
  have hmemY : y ∈ C' := hC'.out hd' ha' ⟨(hda.trans hay).le, hya'⟩
  have := hdiam y hmemY a hmemA
  linarith

theorem countable_hasPred (h : SorgenfreyLike e) : {y : Y | HasPred y}.Countable := by
  set S := {y : Y | HasPred y} with hS
  have hex : ∀ y ∈ S, ∃ (n : ℕ) (d a : Y) (C : Set Y), a < y ∧ (∀ z, a < z → ¬z < y) ∧
      1 / ((n : ℝ) + 1) < |e y - e a| ∧ a ∈ C ∧ d ∈ C ∧ d < a ∧ d ∈ ratPoints e ∧
      C.OrdConnected ∧ ∀ z ∈ C, ∀ w ∈ C, |e z - e w| < 1 / ((n : ℝ) + 1) := by
    rintro y ⟨a, hay, hmin⟩
    have hne : e y ≠ e a := fun hh => (ne_of_gt hay) (e.injective hh)
    have hr : 0 < |e y - e a| := abs_pos.2 (sub_ne_zero.2 hne)
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    have hδ : (0 : ℝ) < 1 / ((n : ℝ) + 1) := by positivity
    -- `a` is not the least point, and has no immediate predecessor
    have hnotmin : ∃ l, l < a := by
      by_contra hno
      push Not at hno
      have : ({a} : Set Y) = Iio y := by
        ext z
        simp only [mem_singleton_iff, mem_Iio]
        constructor
        · rintro rfl; exact hay
        · intro hz
          rcases lt_trichotomy z a with h1 | h1 | h1
          · exact absurd h1 (not_lt.2 (hno z))
          · exact h1
          · exact absurd hz (hmin z h1)
      exact not_isOpen_singleton h a (this ▸ isOpen_Iio)
    have hnopred : ∀ l, l < a → (Ioo l a).Nonempty := by
      intro l hl
      by_contra hemp
      have hemp' : ∀ z, ¬(l < z ∧ z < a) := fun z hz => hemp ⟨z, hz⟩
      have : ({a} : Set Y) = Ioo l y := by
        ext z
        simp only [mem_singleton_iff, mem_Ioo]
        constructor
        · rintro rfl; exact ⟨hl, hay⟩
        · rintro ⟨hz1, hz2⟩
          rcases lt_trichotomy z a with h1 | h1 | h1
          · exact absurd ⟨hz1, h1⟩ (hemp' z)
          · exact h1
          · exact absurd hz2 (hmin z h1)
      exact not_isOpen_singleton h a (this ▸ isOpen_Ioo)
    obtain ⟨l, u, hmem, hsub⟩ := (mem_nhds_iff_exists_Ioo_subset' hnotmin ⟨y, hay⟩).1
      (h.window_mem a _ hδ)
    obtain ⟨d, hd, hdl⟩ := exists_ratPoint_mem h isOpen_Ioo (hnopred l hmem.1)
    refine ⟨n, d, a, Ioo l u, hay, hmin, hn, hmem, ⟨hdl.1, hdl.2.trans hmem.2⟩, hdl.2, hd,
      ordConnected_Ioo, fun z hz w hw => ?_⟩
    have hz' := hsub hz
    have hw' := hsub hw
    rw [abs_lt]
    constructor <;> linarith [hz'.1, hz'.2, hw'.1, hw'.2]
  choose! n d a C hay hmin hr haC hdC hda hdr hCo hdiam using hex
  refine MapsTo.countable_of_injOn (f := fun y => (n y, d y)) (t := univ ×ˢ ratPoints e)
    (fun y hy => ⟨trivial, hdr y hy⟩) (fun y hy y' hy' hyy' => ?_)
    (countable_univ.prod countable_ratPoints)
  have hn : n y = n y' := congrArg Prod.fst hyy'
  have hd : d y = d y' := congrArg Prod.snd hyy'
  rcases lt_trichotomy (a y) (a y') with hlt | heq | hgt
  · exfalso
    refine pair_aux (n y') (d y) (hay y hy) (hmin y hy) (hn ▸ hr y hy) (hda y hy)
      (haC y' hy') (hd ▸ hdC y' hy') (hCo y' hy') (hdiam y' hy') hlt
  · have h1 : ¬y' < y := hmin y hy y' (by rw [heq]; exact hay y' hy')
    have h2 : ¬y < y' := hmin y' hy' y (by rw [← heq]; exact hay y hy)
    exact (lt_trichotomy y y').resolve_left h2 |>.resolve_right h1
  · exfalso
    refine pair_aux (n y) (d y') (hay y' hy') (hmin y' hy') (hn ▸ hr y' hy') (hda y' hy')
      (haC y hy) (hd ▸ hdC y hy) (hCo y hy) (hdiam y hy) hgt

/-- A point with an immediate successor. -/
def HasSucc (y : Y) : Prop := ∃ b, y < b ∧ ∀ z, y < z → ¬z < b

/-- The dual statement of `countable_hasPred`, for points with an immediate successor. -/
theorem countable_hasSucc (h : SorgenfreyLike e) : {y : Y | HasSucc y}.Countable := by
  have h' : SorgenfreyLike (Equiv.trans OrderDual.ofDual e : Yᵒᵈ ≃ ℝ) :=
    ⟨fun y ε hε => h.window_mem (OrderDual.ofDual y) ε hε,
      fun y U hU => h.window_sub (OrderDual.ofDual y) U hU⟩
  refine ((countable_hasPred h').image OrderDual.ofDual).mono fun y hy => ?_
  obtain ⟨b, hb, hmin⟩ := hy
  exact ⟨OrderDual.toDual y, ⟨OrderDual.toDual b, hb, fun z hz hzz => hmin (OrderDual.ofDual z) hzz
    hz⟩, rfl⟩

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem subsingleton_least : {x : Y | ∀ a, ¬a < x}.Subsingleton := by
  intro x hx x' hx'
  rcases lt_trichotomy x x' with h | h | h
  · exact absurd h (hx' x)
  · exact h
  · exact absurd h (hx x')

omit [TopologicalSpace Y] [OrderTopology Y] in
theorem subsingleton_greatest : {x : Y | ∀ b, ¬x < b}.Subsingleton := by
  intro x hx x' hx'
  rcases lt_trichotomy x x' with h | h | h
  · exact absurd h (hx x')
  · exact h
  · exact absurd h (hx' x)

/-- A linear order cannot induce a Sorgenfrey-like topology: the space would be countable. -/
theorem false_of_sorgenfreyLike (h : SorgenfreyLike e) : False := by
  have hcov : (univ : Set Y) ⊆ ({x : Y | (∃ a, a < x) ∧ (∃ b, x < b) ∧
        (∀ a, a < x → (Ioo a x).Nonempty) ∧ ∀ b, x < b → (Ioo x b).Nonempty} ∪
      {x : Y | ∀ a, ¬a < x} ∪ {x : Y | ∀ b, ¬x < b} ∪ {y : Y | HasPred y}) ∪
      {y : Y | HasSucc y} := by
    intro x _
    by_cases h1 : ∃ a, a < x
    · by_cases h2 : ∃ b, x < b
      · by_cases h3 : ∀ a, a < x → (Ioo a x).Nonempty
        · by_cases h4 : ∀ b, x < b → (Ioo x b).Nonempty
          · exact Or.inl (Or.inl (Or.inl (Or.inl ⟨h1, h2, h3, h4⟩)))
          · push Not at h4
            obtain ⟨b, hb, hemp⟩ := h4
            exact Or.inr ⟨b, hb, fun z hz hzb => by
              have : z ∈ Ioo x b := ⟨hz, hzb⟩
              rw [hemp] at this; exact this⟩
        · push Not at h3
          obtain ⟨a, ha, hemp⟩ := h3
          exact Or.inl (Or.inr ⟨a, ha, fun z hz hzx => by
            have : z ∈ Ioo a x := ⟨hz, hzx⟩
            rw [hemp] at this; exact this⟩)
      · push Not at h2
        exact Or.inl (Or.inl (Or.inr fun b => not_lt.2 (h2 b)))
    · push Not at h1
      exact Or.inl (Or.inl (Or.inl (Or.inr fun a => not_lt.2 (h1 a))))
  have hc : (univ : Set Y).Countable :=
    (((((countable_twoSided h).union subsingleton_least.finite.countable).union
      subsingleton_greatest.finite.countable).union (countable_hasPred h)).union
      (countable_hasSucc h)).mono hcov
  have : (univ : Set ℝ).Countable := by
    have := hc.image e
    rwa [image_univ_of_surjective e.surjective] at this
  exact Cardinal.not_countable_real this

end

open SorgenfreyLine in
/-- The Sorgenfrey line is sorgenfrey-like for its own bijection with the real line. -/
theorem sorgenfreyLike_sorgenfreyLine : SorgenfreyLike (toReal.toEquiv : ℝₗ ≃ ℝ) where
  window_mem y ε hε := by
    have hlt : y < toReal.symm (toReal y + ε) := by
      rw [← toReal_lt_toReal]; simpa using hε
    refine Filter.mem_of_superset ((isOpen_Ico y (toReal.symm (toReal y + ε))).mem_nhds
      ⟨le_rfl, hlt⟩) fun z hz => ?_
    refine ⟨toReal_le_toReal.2 hz.1, ?_⟩
    have := toReal_lt_toReal.2 hz.2
    simpa using this
  window_sub y U hU := by
    obtain ⟨b, hb, hsub⟩ := (nhds_basis_Ico y).mem_iff.1 hU
    refine ⟨toReal b - toReal y, by have := toReal_lt_toReal.2 hb; linarith,
      fun z hz => hsub ⟨?_, ?_⟩⟩
    · exact toReal_le_toReal.1 hz.1
    · rw [← toReal_lt_toReal]; have := hz.2; simp at this ⊢; linarith

/-- The Sorgenfrey line is not linearly orderable: no linear order induces its topology. -/
theorem sorgenfreyLine_not_linearlyOrderable :
    ¬∃ o : LinearOrder SorgenfreyLine, @OrderTopology SorgenfreyLine _ o.toPreorder := by
  rintro ⟨o, ho⟩
  let _ := o
  exact false_of_sorgenfreyLike sorgenfreyLike_sorgenfreyLine

end TopologyByExample.SatV1

end

end _Consolidated_001

-- Source: TopologyByExample.Theorems.StationaryOrdinal
section _Consolidated_002

/-!
# Stationary colour classes on a successor cardinal

Ulam's matrix partitions the ordinals of a prescribed cofinality into stationary sets.
Below any one index, the first member of a short enumeration bounding a point is
locally constant from the left at the represented levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Ordinal Cardinal Order
namespace TopologyByExample.StationaryOrdinal

/-- The regular cardinal immediately above the continuum. -/
abbrev width := succ continuum.{0}
/-- The successor of the prescribed cofinality. -/
abbrev height := succ width
/-- The well-ordered set of levels below the initial ordinal of the height cardinal. -/
abbrev Index := height.ord.ToType
/-- The index type of the columns in Ulam’s matrix. -/
abbrev Column := width.ord.ToType

private theorem width_reg : width.IsRegular := isRegular_succ aleph0_le_continuum
private theorem height_reg : height.IsRegular := isRegular_succ width_reg.aleph0_le

instance : Nonempty Index := Cardinal.nonempty_ord_toType height_reg.ne_zero

private theorem cof_index : Order.cof Index = height :=
  (Ordinal.cof_toType _).trans height_reg.cof_ord
private theorem mk_index : #Index = height := by simp [Index]
private theorem mk_column : #Column = width := by simp [Column]
private theorem big : ℵ₀ < Order.cof Index := by
  rw [cof_index]
  exact width_reg.aleph0_le.trans_lt (lt_succ _)

instance : IsRegularCardinalOrder Index where
  type_lt_le_ord_cof := by rw [cof_index, Ordinal.type_toType]

private theorem below_size (b : Index) : #(Iio b) ≤ width := by
  have h := Cardinal.mk_Iio_lt b (by rw [mk_index, Ordinal.type_toType])
  rw [mk_index] at h
  exact lt_succ_iff.mp h

/-- Ordinals of the prescribed cofinality below its successor cardinal. -/
def levels : Set Index := {x | Order.cof (Iio x) = width}

private theorem stationary_levels : IsStationary levels := by
  classical
  intro C hC
  have ht : width.ord < typeLT Index := by
    rw [Ordinal.type_toType]
    exact ord_strictMono (lt_succ _)
  let x : Index := Ordinal.enum (α := Index) (· < ·) ⟨width.ord, ht⟩
  have hx : Order.cof (Iio x) = width := by
    rw [Order.cof_Iio, Ordinal.typein_enum, width_reg.cof_ord]
  let f := Subtype.val ∘ Order.enum C hC.isCofinal
  have hf := hC.isNormal_enum
  have hn : Nonempty (Iio x) := by
    by_contra! he
    have : IsEmpty (Iio x) := he
    have hzero : Order.cof (Iio x) = 0 := by simp
    exact width_reg.aleph0_le.not_gt (by rw [← hx, hzero]; exact aleph0_pos)
  have hsup : IsLUB (Iio x) x := by
    refine ⟨fun a ha ↦ ha.le, fun a ha ↦ le_of_not_gt fun hax ↦ ?_⟩
    have top : IsTop (⟨a, hax⟩ : Iio x) := fun z ↦ ha z.property
    have hc : Order.cof (Iio x) = 1 := Order.cof_eq_one_iff.mpr ⟨_, top⟩
    exact width_reg.aleph0_le.not_gt (by rw [← hx, hc]; exact one_lt_aleph0)
  let g : Iio x → Iio (f x) := fun z ↦ ⟨f z, hf.strictMono z.property⟩
  have hg : StrictMono g := fun _ _ h ↦ hf.strictMono h
  have hcof : IsCofinal (range g) := by
    intro z
    obtain ⟨_, ⟨a, ha, rfl⟩, hz, _⟩ :=
      (hf.leftOrdContinuous (Set.nonempty_coe_sort.mp hn) hsup).exists_between z.property
    exact ⟨g ⟨a, ha⟩, mem_range_self _, hz.le⟩
  exact ⟨f x, (Order.cof_congr_of_strictMono hg hcof).symm.trans hx,
    (Order.enum C hC.isCofinal x).property⟩


private instance : NoMaxOrder Index where
  exists_gt a := by
    by_contra! h
    have hc : Order.cof Index = 1 := Order.cof_eq_one_iff.mpr ⟨a, h⟩
    exact (big.trans_le (by rw [hc]; exact one_le_aleph0)).false

private def code (b : Index) : Iio b ↪ Column :=
  ((Cardinal.le_def _ _).mp ((below_size b).trans_eq mk_column.symm)).some

private def cell (a : Index) (i : Column) : Set Index :=
  {b | b ∈ levels ∧ ∃ h : a < b, code b ⟨a, h⟩ = i}

private theorem stationary_column (a : Index) : ∃ i, IsStationary (cell a i) := by
  apply (isStationary_iUnion_iff big.ne' (by
    simpa only [Cardinal.lift_id, mk_column, cof_index] using lt_succ width)).mp
  intro C hC
  obtain ⟨b, hb, hbc, hab⟩ := stationary_levels (hC.inter_Ioi a)
  exact ⟨b, mem_iUnion.mpr ⟨_, hb, hab, rfl⟩, hbc⟩

private theorem disjoint_colors :
    ∃ s : unitInterval → Set Index, (∀ t, IsStationary (s t)) ∧
      (∀ t, s t ⊆ levels) ∧ ∀ t u b, b ∈ s t → b ∈ s u → t = u := by
  classical
  choose i hi using stationary_column
  obtain ⟨j, hj⟩ := Cardinal.infinite_pigeonhole i
    (by rw [mk_index]; exact height_reg.aleph0_le)
    (by rw [mk_index, mk_column, height_reg.cof_ord]; exact lt_succ _)
  have hle : #unitInterval ≤ #(i ⁻¹' {j}) := by
    rw [hj, mk_index, Cardinal.mk_unitInterval]
    exact (le_succ _).trans (le_succ _)
  let e := ((Cardinal.le_def _ _).mp hle).some
  refine ⟨fun t ↦ cell (e t).val j, fun t ↦ ?_, fun _ _ h ↦ h.1, ?_⟩
  · have h : i (e t).val = j := (e t).property
    simpa only [← h] using hi (e t).val
  · rintro t u b ⟨_, h, hh⟩ ⟨_, k, hk⟩
    apply e.injective
    apply Subtype.ext
    exact congrArg (fun v : Iio b ↦ v.val) ((code b).injective (hh.trans hk.symm))

private theorem coloring :
    ∃ f : levels → unitInterval, ∀ t, IsStationary {b | ∃ h : b ∈ levels, f ⟨b, h⟩ = t} := by
  classical
  obtain ⟨s, hs, hsub, hu⟩ := disjoint_colors
  let f (b : levels) : unitInterval := if h : ∃ t, b.val ∈ s t then h.choose else 0
  refine ⟨f, fun t ↦ (hs t).mono fun b hb ↦ ⟨hsub t hb, ?_⟩⟩
  have h : ∃ u, b ∈ s u := ⟨t, hb⟩
  exact (dite_eq_left h).trans (hu _ _ b h.choose_spec hb)

private theorem pressing (f : levels → unitInterval)
    (hf : ∀ t, IsStationary {b | ∃ h : b ∈ levels, f ⟨b, h⟩ = t})
    (t : unitInterval) (cut : levels → Index) (label : levels → ℕ)
    (hc : ∀ x, f x = t → cut x < x.val) :
    ∃ l n, ∀ a : Index, ∃ x : levels,
      a < x.val ∧ f x = t ∧ cut x = l ∧ label x = n := by
  classical
  let part (n : ℕ) : Set Index := {b | ∃ h : b ∈ levels, f ⟨b, h⟩ = t ∧ label ⟨b, h⟩ = n}
  have hp : IsStationary (⋃ n, part n) := (hf t).mono fun b ⟨h, ht⟩ ↦
    mem_iUnion.mpr ⟨_, h, ht, rfl⟩
  obtain ⟨n, hn⟩ := (isStationary_iUnion_iff_of_countable big.ne').mp hp
  let g (b : Index) := if h : b ∈ levels then cut ⟨b, h⟩ else b
  obtain ⟨l, hl⟩ := exists_isStationary_preimage_singleton (f := g) big.ne' hn (by
    rintro b ⟨h, ht, _⟩
    simpa only [g, dite_eq_left h] using hc ⟨b, h⟩ ht)
  refine ⟨l, n, fun a ↦ ?_⟩
  obtain ⟨a', ha'⟩ := exists_gt a
  obtain ⟨b, ⟨⟨h, ht, hj⟩, hbl⟩, hab⟩ := hl.isCofinal a'
  refine ⟨⟨b, h⟩, ha'.trans_le hab, ht, ?_, hj⟩
  simpa only [mem_preimage, mem_singleton_iff, g, dite_eq_left h] using hbl

private theorem lower (x : levels) : ∃ a : Index, a < x.val := by
  by_contra! h
  have : IsEmpty (Iio x.val) := ⟨fun z ↦ (h z.val).not_gt z.property⟩
  have hz : Order.cof (Iio x.val) = 0 := by simp
  exact width_reg.aleph0_le.not_gt (by rw [← x.property, hz]; exact aleph0_pos)

private theorem bounded_blocks (b : Index) : ∃ c : levels → Index,
    (∀ x, x.val < b → x.val ≤ c x ∧ c x < b) ∧
    ∀ x, x.val < b → ∃ l < x.val, ∀ y, l < y.val → y.val ≤ x.val → c y = c x := by
  classical
  by_cases h : Nonempty (Iio b)
  · let g : Column → Iio b := Function.invFun (code b)
    have hg : Function.Surjective g := Function.invFun_surjective (code b).injective
    have minBound (x : Iio b) : ∃ i : Column, x ≤ g i ∧ ∀ j, x ≤ g j → i ≤ j := by
      obtain ⟨k, hk⟩ := hg x
      obtain ⟨m, hm, hmin⟩ :=
        (wellFounded_lt : WellFounded ((· < ·) : Column → Column → Prop)).has_min {i | x ≤ g i}
        ⟨k, hk.ge⟩
      exact ⟨m, hm, fun j hj ↦ le_of_not_gt (hmin j hj)⟩
    choose idx hlarge hfirst using minBound
    let c (x : levels) := if hx : x.val < b then (g (idx ⟨x.val, hx⟩)).val else b
    refine ⟨c, fun x hx ↦ ?_, fun x hx ↦ ?_⟩
    · simp only [c, dite_eq_left hx]
      exact And.intro (hlarge ⟨x.val, hx⟩) (g (idx ⟨x.val, hx⟩)).property
    · let z : Iio b := ⟨x.val, hx⟩
      let k := idx z
      have he (j : Iio k) : (g j.val).val < x.val :=
        lt_of_not_ge fun hj ↦ j.property.not_ge (hfirst z j.val hj)
      let prev (j : Iio k) : Iio x.val := ⟨(g j.val).val, he j⟩
      have small : #(Iio k) < width := (Cardinal.mk_Iio_lt k (by
        rw [mk_column, Ordinal.type_toType])).trans_eq mk_column
      have hn : ¬IsCofinal (range prev) := fun hh ↦
        (Order.cof_le hh).not_gt ((Cardinal.mk_range_le.trans_lt small).trans_eq x.property.symm)
      obtain ⟨l, hl⟩ := not_isCofinal_iff.mp hn
      refine ⟨l.val, l.property, fun y hly hyx ↦ ?_⟩
      let w : Iio b := ⟨y.val, hyx.trans_lt hx⟩
      have hidx : idx w = k := le_antisymm
        (hfirst w k (le_trans (show w ≤ z from hyx) (hlarge z)))
        (le_of_not_gt fun hj ↦ by
          have hp := hl (prev ⟨idx w, hj⟩) (mem_range_self _)
          exact hly.not_ge ((show (g (idx w)).val < l.val from hp).le.trans' (hlarge w)))
      simp only [c, dite_eq_left hx, dite_eq_left (hyx.trans_lt hx)]
      exact congrArg (fun j ↦ (g j).val) hidx
  · have hn (x : levels) : ¬x.val < b := fun hx ↦ h ⟨⟨_, hx⟩⟩
    exact ⟨fun _ ↦ b, fun x hx ↦ (hn x hx).elim, fun x hx ↦ (hn x hx).elim⟩

/-- The stationary graph frame on the successor of the successor of the continuum. -/
def frame : StationaryGraph.Frame Index where
  levels := levels
  color := coloring.choose
  below := lower
  press := pressing _ coloring.choose_spec
  blocks := bounded_blocks

end TopologyByExample.StationaryOrdinal

end

end _Consolidated_002

-- Source: TopologyByExample.Theorems.TreeTranslations
section _Consolidated_003

/-!
# Continuous families of translations in the tree topology

Suppose a compact Hausdorff parameter space gives a family of translations,
locally constant in each coordinate, with supports contained in a fixed
finite union of branches. On the ambient product the action is continuous
coordinatewise. For a proper closed set F, project the inverse image of F
over a closed neighbourhood of the parameter. The projection is still closed
in the product and its supports are still limited to finitely many branches.

Along any branch, translation in the successive coordinates therefore extends
jointly continuously to the identity at infinity.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.Spaces.Incidence.BoundedAxes

open Axes

variable (M : ℕ → Model) {Z : Type} [TopologicalSpace Z] [CompactSpace Z] [T2Space Z]

private def act (g : Z → GroupOf M) (p : Z × E M) : E M :=
  fun i ↦ ⟨(g p.1).val i * (p.2 i).val⟩

private theorem parametric (g : Z → GroupOf M) (hg : Limited (range g))
    (hl : ∀ i z, ∀ᶠ w in 𝓝 z, (g w).val i = (g z).val i) :
    Continuous (fun p : Z × GroupOf M ↦ g p.1 * p.2) := by
  have ha : Continuous (act M g) := by
    apply continuous_pi
    intro i
    rw [continuous_iff_continuousAt]
    intro p
    have hc : Continuous (fun w : Z × E M ↦
        left (M i).S ((g p.1).val i) (w.2 i)) :=
      (left _ _).continuous.comp ((continuous_apply i).comp continuous_snd)
    apply hc.continuousAt.congr
    filter_upwards [continuousAt_fst.eventually (hl i p.1)] with w hw
    change (⟨(g p.1).val i * (w.2 i).val⟩ : (M i).X) =
      ⟨(g w.1).val i * (w.2 i).val⟩
    rw [hw]
  apply continuous_def.mpr
  intro U hu
  apply isOpen_prod_iff.mpr
  intro z x hx
  change g z * x ∈ U at hx
  obtain ⟨hs, hc⟩ := hu ⟨_, hx⟩
  have hmem : (z, embed M x) ∈ act M g ⁻¹' (embed M '' Uᶜ)ᶜ := by
    rintro ⟨y, hy, he⟩
    change embed M y = embed M (g z * x) at he
    exact hy ((embed_injective M he).symm ▸ hx)
  obtain ⟨P, V, hp, _, hz, hv, hsub⟩ :=
    isOpen_prod_iff.mp (hc.isOpen_compl.preimage ha) _ _ hmem
  obtain ⟨C, hcz, hcc, hcp⟩ := exists_mem_nhds_isClosed_subset (hp.mem_nhds hz)
  let B := {y : GroupOf M | ∃ t ∈ C, g t * y ∉ U}
  have hb : Limited B := by
    obtain ⟨S, hS, hs⟩ := hs
    obtain ⟨T, hT, ht⟩ := hg
    refine ⟨S ∪ T, hS.union hT, ?_⟩
    rintro y ⟨t, _, hy⟩ i hi
    have he : (g t).val i * y.val i = 1 := hs _ hy i (fun h ↦ hi (.inl h))
    rwa [ht _ (mem_range_self t) i (fun h ↦ hi (.inr h)), one_mul] at he
  have hB : IsClosed B := by
    apply closed_of_limited M hb
    have he : embed M '' B =
        Prod.snd '' ((Prod.fst ⁻¹' C) ∩ act M g ⁻¹' (embed M '' Uᶜ)) := by
      ext y
      constructor
      · rintro ⟨b, ⟨t, ht, hh⟩, rfl⟩
        exact ⟨(t, embed M b), ⟨ht, _, hh, rfl⟩, rfl⟩
      rintro ⟨⟨t, y⟩, ⟨ht, b, hb, he⟩, rfl⟩
      have heq : embed M ((g t)⁻¹ * b) = y := by
        funext i
        apply Point.ext
        have hi : b.val i = (g t).val i * (y i).val := congrArg Point.val (congrFun he i)
        change ((g t).val i)⁻¹ * b.val i = (y i).val
        rw [hi, inv_mul_cancel_left]
      exact ⟨_, ⟨t, ht, by rwa [mul_inv_cancel_left]⟩, heq⟩
    rw [he]
    exact isClosedMap_snd_of_compactSpace _ ((hcc.preimage continuous_fst).inter (hc.preimage ha))
  refine ⟨interior C, Bᶜ, isOpen_interior, hB.isOpen_compl, mem_interior_iff_mem_nhds.mpr hcz,
    ?_, ?_⟩
  · rintro ⟨t, ht, hh⟩
    exact hsub (show (t, embed M x) ∈ P ×ˢ V from ⟨hcp ht, hv⟩) ⟨_, hh, rfl⟩
  rintro ⟨t, y⟩ ⟨ht, hy⟩
  exact by_contra fun hn ↦ hy ⟨t, interior_subset ht, hn⟩

/-- Translation by any fixed element is continuous. -/
theorem cont (a : GroupOf M) : Continuous (fun x ↦ a * x) := by
  have h : Limited (range fun _ : Unit ↦ a) := by
    simpa only [range_const] using limited_singleton a
  exact (parametric M _ h (fun _ _ ↦ Eventually.of_forall fun _ ↦ rfl)).comp
    (continuous_const (y := ()) |>.prodMk continuous_id)

/-- Left translations for the topology supported on paths. -/
def translate (a : GroupOf M) : GroupOf M ≃ₜ GroupOf M where
  toFun x := a * x
  invFun x := a⁻¹ * x
  left_inv := inv_mul_cancel_left a
  right_inv := mul_inv_cancel_left a
  continuous_toFun := cont M a
  continuous_invFun := cont M a⁻¹

/-- A translation in one successive coordinate on a branch tends to the
identity, jointly with its argument. -/
theorem path_continuous (a : ∀ i, (M i).G) (p : Tree.Path) :
    Continuous (fun t : OnePoint ℕ × GroupOf M ↦
      (t.1.elim (Homeomorph.refl _) (fun n ↦
        translate M (put (Tree.node p n) (a (Tree.node p n))))) t.2) := by
  let g := fun z : OnePoint ℕ ↦ z.elim (1 : GroupOf M)
    (fun n ↦ put (Tree.node p n) (a (Tree.node p n)))
  have hg : Limited (range g) := by
    refine ⟨range (Tree.node p), Tree.small_path p, ?_⟩
    rintro _ ⟨z, rfl⟩ i hi
    cases z with
    | infty => rfl
    | coe n => exact put_other (fun he ↦ hi ⟨n, he.symm⟩) _
  apply (parametric M g hg ?_).congr
  · rintro ⟨z, x⟩
    cases z with
    | infty => exact one_mul x
    | coe n => rfl
  intro i z
  cases z with
  | coe n =>
    have ho : IsOpen ({(n : OnePoint ℕ)} : Set (OnePoint ℕ)) := by
      simpa using (OnePoint.isOpen_image_coe.mpr (isOpen_discrete ({n} : Set ℕ)))
    filter_upwards [ho.mem_nhds (mem_singleton _)] with w hw
    rw [mem_singleton_iff.mp hw]
  | infty =>
    let S := (Tree.node p) ⁻¹' {i}
    have hs : S.Finite := (finite_singleton i).preimage (Tree.inj p).injOn
    have ho : IsOpen (((↑) '' S : Set (OnePoint ℕ))ᶜ) := (hs.image _).isClosed.isOpen_compl
    filter_upwards [ho.mem_nhds OnePoint.infty_notMem_image_coe] with w hw
    cases w with
    | infty => rfl
    | coe n => exact put_other (fun he ↦ hw ⟨n, he.symm, rfl⟩) _

end TopologyByExample.Spaces.Incidence.BoundedAxes

end

end _Consolidated_003

-- Source: TopologyByExample.Theorems.UpperRayLinearOrder
section _Consolidated_004

/-!
# The upper topology of a linear order

For a linear order carrying its upper topology (generated by the open rays `(a, →)`):

* `TopologyByExample.UpperRay.radialSpace`: the space is radial; a point in the closure of
  `A` is the limit of a well-ordered cofinal subset of `A`.
* `TopologyByExample.UpperRay.locallyArcConnectedSpace`: if above every point there is an
  injective continuous copy of the real line, every open set is arc connected.
* `TopologyByExample.UpperRay.notSequentialSpace`: a point whose lower ray has uncountable
  cofinality witnesses that the space is not sequential.

The declarations are in the namespace `TopologyByExample.UpperRay`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology Function

namespace TopologyByExample.UpperRay

variable {T : Type*} [LinearOrder T] [TopologicalSpace T] [Topology.IsUpper T]

/-- Open rays are open in the upper topology. -/
theorem isOpenIoi (a : T) : IsOpen (Ioi a) := by
  simpa [compl_Iic] using (isClosed_Iic (a := a)).isOpen_compl

/-- The upper topology of a linear order is radial. -/
theorem radialSpace : RadialSpace T := by
  refine ⟨fun A x hx => ?_⟩
  classical
  have hwf : WellFounded (WellOrderingRel (α := T)) := WellOrderingRel.isWellOrder.wf
  let S : Set T := {a | a ∈ A ∧ ∀ b ∈ A, WellOrderingRel b a → b < a}
  have cof : ∀ a ∈ A, ∃ s ∈ S, a ≤ s := by
    intro a ha
    have hne : {b | b ∈ A ∧ a ≤ b}.Nonempty := ⟨a, ha, le_rfl⟩
    have hs := hwf.min_mem _ hne
    refine ⟨hwf.min _ hne, ⟨hs.1, fun b hb hbs => ?_⟩, hs.2⟩
    by_contra hlt
    exact hwf.not_lt_min _
      (show b ∈ {b | b ∈ A ∧ a ≤ b} from ⟨hb, hs.2.trans (not_lt.1 hlt)⟩) hbs
  have hAne : A.Nonempty := closure_nonempty_iff.1 ⟨x, hx⟩
  obtain ⟨a0, ha0⟩ := hAne
  obtain ⟨s0, hs0, -⟩ := cof a0 ha0
  have hwfS : WellFoundedLT S := by
    have hw : WellFounded (fun a b : S => a < b) :=
      (InvImage.wf (fun a : S => a.val) hwf).mono fun a b hab => ?_
    · exact hw
    by_contra hn
    have h2 : ¬ WellOrderingRel b.val a.val := fun h =>
      (not_lt.2 hab.le) (a.property.2 b.val b.property.1 h)
    exact (ne_of_lt hab) (Subtype.ext (WellOrderingRel.isWellOrder.trichotomous a.val b.val hn h2))
  refine ⟨S, ⟨⟨s0, hs0⟩⟩, inferInstance, hwfS, fun a ha => ha.1, ?_⟩
  have : Nonempty S := ⟨⟨s0, hs0⟩⟩
  refine Topology.IsUpper.tendsto_nhds_iff_lt.2 fun y hy => ?_
  obtain ⟨a, hay, ha⟩ := mem_closure_iff.1 hx (Ioi y) (isOpenIoi y) hy
  obtain ⟨s, hs, has⟩ := cof a ha
  exact Filter.eventually_atTop.2 ⟨⟨s, hs⟩, fun t ht => lt_of_lt_of_le hay (has.trans ht)⟩

/-- In the upper topology of a linear order with injective continuous real lines above every
point, every upper set is arc connected. -/
theorem arcConnectedSpaceOfIsUpperSet
    (harc : ∀ m : T, ∃ g : ℝ → T, Continuous g ∧ Injective g ∧ ∀ r, m < g r)
    {U : Set T} (hU : IsUpperSet U) : InjectivelyPathConnectedSpace U := by
  classical
  refine ⟨fun p q hpq => ?_⟩
  obtain ⟨g, hg, hgi, hgm⟩ := harc (max p.val q.val)
  have hpg : ∀ r, p.val < g r := fun r => (le_max_left _ _).trans_lt (hgm r)
  have hqg : ∀ r, q.val < g r := fun r => (le_max_right _ _).trans_lt (hgm r)
  have hpq' : p.val ≠ q.val := fun h => hpq (Subtype.ext h)
  let f : unitInterval → T := fun t =>
    if (t : ℝ) = 0 then p.val else if (t : ℝ) = 1 then q.val else g t
  have hfU : ∀ t, f t ∈ U := by
    intro t
    simp only [f]
    split_ifs
    · exact p.property
    · exact q.property
    · exact hU (hpg _).le p.property
  have hfc : Continuous f := by
    refine continuous_iff_continuousAt.2 fun t => ?_
    refine Topology.IsUpper.tendsto_nhds_iff_lt.2 fun y hy => ?_
    have hval : Tendsto (fun s : unitInterval => (s : ℝ)) (𝓝 t) (𝓝 (t : ℝ)) :=
      continuous_subtypeVal.tendsto t
    by_cases h0 : (t : ℝ) = 0
    · have hy' : y < p.val := by dsimp only [f] at hy; rwa [ite_eq_left h0] at hy
      have h1 : ∀ᶠ s : unitInterval in 𝓝 t, (s : ℝ) < 1 :=
        hval.eventually_lt_const (by rw [h0]; norm_num)
      filter_upwards [h1] with s hs
      dsimp only [f]
      rw [ite_eq_right hs.ne]
      split_ifs
      · exact hy'
      · exact hy'.trans (hpg _)
    by_cases h1 : (t : ℝ) = 1
    · have hy' : y < q.val := by dsimp only [f] at hy; rwa [ite_eq_right h0, ite_eq_left h1] at hy
      have h0' : ∀ᶠ s : unitInterval in 𝓝 t, (0 : ℝ) < s :=
        hval.eventually_const_lt (by rw [h1]; norm_num)
      filter_upwards [h0'] with s hs
      dsimp only [f]
      rw [ite_eq_right hs.ne']
      split_ifs
      · exact hy'
      · exact hy'.trans (hqg _)
    · have hy' : y < g t := by dsimp only [f] at hy; rwa [ite_eq_right h0, ite_eq_right h1] at hy
      have hlt0 : (0 : ℝ) < t := lt_of_le_of_ne t.property.1 (Ne.symm h0)
      have hlt1 : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 h1
      have e0 : ∀ᶠ s : unitInterval in 𝓝 t, (0 : ℝ) < s := hval.eventually_const_lt hlt0
      have e1 : ∀ᶠ s : unitInterval in 𝓝 t, (s : ℝ) < 1 := hval.eventually_lt_const hlt1
      have eg : ∀ᶠ s : unitInterval in 𝓝 t, y < g s :=
        Topology.IsUpper.tendsto_nhds_iff_lt.1 ((hg.tendsto _).comp hval) y hy'
      filter_upwards [e0, e1, eg] with s hs0 hs1 hsg
      dsimp only [f]
      rwa [ite_eq_right hs0.ne', ite_eq_right hs1.ne]
  have hinj : Injective f := by
    intro a b hab
    apply Subtype.ext
    dsimp only [f] at hab
    by_cases ha0 : (a : ℝ) = 0
    · rw [ite_eq_left ha0] at hab
      by_cases hb0 : (b : ℝ) = 0
      · rw [ha0, hb0]
      rw [ite_eq_right hb0] at hab
      by_cases hb1 : (b : ℝ) = 1
      · rw [ite_eq_left hb1] at hab; exact absurd hab hpq'
      rw [ite_eq_right hb1] at hab; exact absurd hab (hpg _).ne
    rw [ite_eq_right ha0] at hab
    by_cases ha1 : (a : ℝ) = 1
    · rw [ite_eq_left ha1] at hab
      by_cases hb0 : (b : ℝ) = 0
      · rw [ite_eq_left hb0] at hab; exact absurd hab.symm hpq'
      rw [ite_eq_right hb0] at hab
      by_cases hb1 : (b : ℝ) = 1
      · rw [ha1, hb1]
      rw [ite_eq_right hb1] at hab; exact absurd hab (hqg _).ne
    rw [ite_eq_right ha1] at hab
    by_cases hb0 : (b : ℝ) = 0
    · rw [ite_eq_left hb0] at hab; exact absurd hab.symm (hpg _).ne
    rw [ite_eq_right hb0] at hab
    by_cases hb1 : (b : ℝ) = 1
    · rw [ite_eq_left hb1] at hab; exact absurd hab.symm (hqg _).ne
    rw [ite_eq_right hb1] at hab
    exact hgi hab
  refine ⟨⟨⟨fun t => ⟨f t, hfU t⟩, hfc.subtype_mk _⟩, ?_, ?_⟩, ?_⟩
  · exact Subtype.ext (by simp [f])
  · exact Subtype.ext (by simp [f])
  · intro a b hab
    exact hinj (congrArg Subtype.val hab)

/-- The upper topology of a linear order with injective continuous real lines above every point
is locally arc connected. -/
theorem locallyArcConnectedSpace
    (harc : ∀ m : T, ∃ g : ℝ → T, Continuous g ∧ Injective g ∧ ∀ r, m < g r) :
    LocallyInjectivelyPathConnectedSpace T :=
  ⟨fun _ U hU hx => ⟨U, hU, hx, subset_rfl,
    arcConnectedSpaceOfIsUpperSet harc (Topology.IsUpper.isUpperSet_of_isOpen hU)⟩⟩

/-- The upper topology of a linear order is not sequential at a point of uncountable cofinality
from below. -/
theorem notSequentialSpace (x : T)
    (hb : ∀ u : ℕ → T, (∀ n, u n < x) → ∃ b < x, ∀ n, u n ≤ b)
    (hd : ∀ a < x, ∃ z, a < z ∧ z < x) (hne : ∃ y, y < x) : ¬ SequentialSpace T := by
  intro _
  have hsc : IsSeqClosed (Iio x) := by
    intro u z hu hlim
    by_contra hz
    obtain ⟨b, hbx, hub⟩ := hb u hu
    have hev := Topology.IsUpper.tendsto_nhds_iff_lt.1 hlim b (hbx.trans_le (not_lt.1 hz))
    obtain ⟨n, hn⟩ := hev.exists
    exact hn.not_ge (hub n)
  have hop : IsOpen (Ici x) := by simpa [compl_Iio] using hsc.isClosed.isOpen_compl
  obtain ⟨B, hB, hxB, hBs⟩ :=
    Topology.IsUpper.isTopologicalBasis_insert_univ_subbasis.exists_subset_of_mem_open
      (mem_Ici.2 le_rfl) hop
  rcases hB with rfl | ⟨a, rfl⟩
  · obtain ⟨y, hy⟩ := hne
    exact (hBs (mem_univ y)).not_gt hy
  · obtain ⟨z, haz, hzx⟩ := hd a (not_le.1 hxB)
    exact (hBs (show z ∈ (Iic a)ᶜ from not_le.2 haz)).not_gt hzx

end TopologyByExample.UpperRay

end

end _Consolidated_004
