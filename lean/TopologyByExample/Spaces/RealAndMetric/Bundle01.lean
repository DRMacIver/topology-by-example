/-
Copyright (c) 2026 David R. MacIver, Deklan Webster, Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster, Evgenii Pavlov
-/
module

public import Mathlib.Analysis.Convex.Contractible
import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Normed.Lp.lpSpace
public import Mathlib.Analysis.Normed.Module.Connected
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Analysis.SpecificLimits.Basic
public import Mathlib.Data.Finset.Basic
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Order.Zorn
public import Mathlib.Topology.Algebra.Module.Cardinality
public import Mathlib.Topology.Compactification.StoneCech
public import Mathlib.Topology.Compactness.SigmaCompact
public import Mathlib.Topology.GDelta.Basic
public import Mathlib.Topology.Homotopy.Contractible
public import Mathlib.Topology.Instances.RatLemmas
public import Mathlib.Topology.Instances.Real.Lemmas
import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.MetricSpace.Pseudo.Real
public import Mathlib.Topology.Order.Real
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Separation.Regular
public import Mathlib.Topology.Sequences
public import Mathlib.Topology.Spectral.Prespectral
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.Paracompactness
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle01`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.ArensPlane
section _Consolidated_001

/-!
# The Arens plane topology

In this file we define `TopologyByExample.ArensPlane`, the plane `ℝ × ℝ` with a topology from
which the Arens square and its variants are cut out as subspaces. The points fall into four
kinds, by their coordinates `x` and `y`:

* a point with `y = 0` and `x < 1/2` (a *left corner*) has the basic neighbourhoods consisting of
  itself and the points with `x < 1/4` and `|y| < ε`;
* a point with `y = 0` and `1/2 ≤ x` (a *right corner*) has the basic neighbourhoods consisting of
  itself and the points with `3/4 < x` and `|y| < ε`;
* a point with `y ≠ 0` and `x = 1/2` (a *middle point*) has the horizontal strips
  `1/4 < x < 3/4`, `|y - y₀| < ε` (off the axis) as basic neighbourhoods;
* every other point (an *ordinary point*) has its Euclidean neighbourhoods, off the axis and off
  the line `x = 1/2`.

The plane itself is not Hausdorff (two left corners cannot be separated), but the subspaces we
need meet the axis only in `(0, 0)` and `(1, 0)`. A set `A` with the properties recorded in
`TopologyByExample.ArensPlane.IsArensSet` (it contains the two corners, its other points lie in
the open unit square, its ordinary points are dense there, and no ordinary point of `A` has the
height of a middle point of `A`) gives a Hausdorff subspace that is semiregular, totally
disconnected if `A` is countable, and so on.

## Main definitions

* `TopologyByExample.ArensPlane`: the plane with the Arens topology.
* `TopologyByExample.ArensPlane.basic`: the basic neighbourhoods.
* `TopologyByExample.ArensPlane.IsArensSet`: the hypotheses on a subspace.

## Main statements

* `TopologyByExample.ArensPlane.hasBasis_nhds`: the basic neighbourhoods form neighbourhood bases.
* `TopologyByExample.ArensPlane.continuous_y`: the height is continuous.
* `TopologyByExample.ArensPlane.IsArensSet.t2Space`,
  `TopologyByExample.ArensPlane.IsArensSet.semiregularSpace`,
  `TopologyByExample.ArensPlane.IsArensSet.totallyDisconnectedSpace`,
  `TopologyByExample.ArensPlane.IsArensSet.not_hasIsolatedPoint`,
  `TopologyByExample.ArensPlane.IsArensSet.not_pseudocompactSpace`: properties of the subspaces.

## Tags

Arens square, semiregular, Hausdorff, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The plane `ℝ × ℝ`, to be given the Arens topology. -/
def ArensPlane : Type := ℝ × ℝ

namespace ArensPlane

/-- The point of the Arens plane with the given coordinates. -/
def mk (a b : ℝ) : ArensPlane := (a, b)

/-- The point of the Euclidean plane underlying a point of the Arens plane. -/
def toPlane (z : ArensPlane) : ℝ × ℝ := z

/-- The horizontal coordinate. -/
def x (z : ArensPlane) : ℝ := (toPlane z).1

/-- The vertical coordinate, the *height*. -/
def y (z : ArensPlane) : ℝ := (toPlane z).2

@[simp] theorem x_mk (a b : ℝ) : (mk a b).x = a := rfl

@[simp] theorem y_mk (a b : ℝ) : (mk a b).y = b := rfl

/-- Two points of the Arens plane with the same coordinates are equal. -/
theorem ext {z w : ArensPlane} (hx : z.x = w.x) (hy : z.y = w.y) : z = w :=
  Prod.ext (α := ℝ) (β := ℝ) hx hy

/-- Two points of the Arens plane are equal if and only if their coordinates are. -/
theorem ext_iff {z w : ArensPlane} : z = w ↔ z.x = w.x ∧ z.y = w.y :=
  ⟨fun h ↦ h ▸ ⟨rfl, rfl⟩, fun h ↦ ext h.1 h.2⟩

/-- The basic neighbourhood of radius `ε` of a point, according to its kind. -/
noncomputable def basic (z : ArensPlane) (ε : ℝ) : Set ArensPlane :=
  if z.y = 0 then
    if z.x < 1 / 2 then insert z {q | q.x < 1 / 4 ∧ |q.y| < ε}
    else insert z {q | 3 / 4 < q.x ∧ |q.y| < ε}
  else if z.x = 1 / 2 then {q | 1 / 4 < q.x ∧ q.x < 3 / 4 ∧ q.y ≠ 0 ∧ |q.y - z.y| < ε}
  else {q | |q.x - z.x| < ε ∧ |q.y - z.y| < ε ∧ q.y ≠ 0 ∧ q.x ≠ 1 / 2}

/-- The basic neighbourhoods of a left corner. -/
theorem basic_left {z : ArensPlane} (h0 : z.y = 0) (h : z.x < 1 / 2) (ε : ℝ) :
    basic z ε = insert z {q | q.x < 1 / 4 ∧ |q.y| < ε} := by
  simp only [basic, h0, h, ↓reduceIte]

/-- The basic neighbourhoods of a right corner. -/
theorem basic_right {z : ArensPlane} (h0 : z.y = 0) (h : ¬z.x < 1 / 2) (ε : ℝ) :
    basic z ε = insert z {q | 3 / 4 < q.x ∧ |q.y| < ε} := by
  simp only [basic, h0, h, ↓reduceIte]

/-- The basic neighbourhoods of a middle point. -/
theorem basic_mid {z : ArensPlane} (h0 : z.y ≠ 0) (h : z.x = 1 / 2) (ε : ℝ) :
    basic z ε = {q | 1 / 4 < q.x ∧ q.x < 3 / 4 ∧ q.y ≠ 0 ∧ |q.y - z.y| < ε} := by
  simp only [basic, h0, h, ↓reduceIte]

/-- The basic neighbourhoods of an ordinary point. -/
theorem basic_ord {z : ArensPlane} (h0 : z.y ≠ 0) (h : z.x ≠ 1 / 2) (ε : ℝ) :
    basic z ε = {q | |q.x - z.x| < ε ∧ |q.y - z.y| < ε ∧ q.y ≠ 0 ∧ q.x ≠ 1 / 2} := by
  simp only [basic, h0, h, ↓reduceIte]

/-- A point lies in each of its basic neighbourhoods of positive radius. -/
theorem mem_basic_self (z : ArensPlane) {ε : ℝ} (hε : 0 < ε) : z ∈ basic z ε := by
  by_cases h0 : z.y = 0
  · by_cases h : z.x < 1 / 2
    · rw [basic_left h0 h]; exact mem_insert _ _
    · rw [basic_right h0 h]; exact mem_insert _ _
  · by_cases h : z.x = 1 / 2
    · rw [basic_mid h0 h]; exact ⟨by rw [h]; norm_num, by rw [h]; norm_num, h0, by simpa⟩
    · rw [basic_ord h0 h]; exact ⟨by simpa, by simpa, h0, h⟩

/-- The basic neighbourhoods shrink with the radius. -/
theorem basic_mono (z : ArensPlane) {δ ε : ℝ} (h : δ ≤ ε) : basic z δ ⊆ basic z ε := by
  by_cases h0 : z.y = 0
  · by_cases hx : z.x < 1 / 2
    · rw [basic_left h0 hx, basic_left h0 hx]
      exact insert_subset_insert fun q hq ↦ ⟨hq.1, hq.2.trans_le h⟩
    · rw [basic_right h0 hx, basic_right h0 hx]
      exact insert_subset_insert fun q hq ↦ ⟨hq.1, hq.2.trans_le h⟩
  · by_cases hx : z.x = 1 / 2
    · rw [basic_mid h0 hx, basic_mid h0 hx]
      exact fun q hq ↦ ⟨hq.1, hq.2.1, hq.2.2.1, hq.2.2.2.trans_le h⟩
    · rw [basic_ord h0 hx, basic_ord h0 hx]
      exact fun q hq ↦ ⟨hq.1.trans_le h, hq.2.1.trans_le h, hq.2.2⟩

/-- Every point of a basic neighbourhood of positive radius has a basic neighbourhood inside
it. -/
theorem exists_basic_subset {z : ArensPlane} {ε : ℝ} (hε : 0 < ε) {q : ArensPlane}
    (hq : q ∈ basic z ε) : ∃ δ > 0, basic q δ ⊆ basic z ε := by
  -- The case of an ordinary point `q` lying in an open box inside the neighbourhood.
  have hord : ∀ (T : Set ArensPlane) (a b c d : ℝ), q.y ≠ 0 → q.x ≠ 1 / 2 → a < q.x → q.x < b →
      c < q.y → q.y < d →
      ({r : ArensPlane | a < r.x ∧ r.x < b ∧ c < r.y ∧ r.y < d ∧ r.y ≠ 0 ∧ r.x ≠ 1 / 2} ⊆ T) →
      ∃ δ > 0, basic q δ ⊆ T := by
    intro T a b c d hq0 hqx ha hb hc hd hsub
    refine ⟨min (min (q.x - a) (b - q.x)) (min (q.y - c) (d - q.y)), by
      simp only [lt_min_iff]; exact ⟨⟨by linarith, by linarith⟩, by linarith, by linarith⟩,
      fun r hr ↦ hsub ?_⟩
    rw [basic_ord hq0 hqx] at hr
    obtain ⟨h1, h2, h3, h4⟩ := hr
    simp only [lt_min_iff, abs_lt] at h1 h2
    exact ⟨by linarith, by linarith, by linarith, by linarith, h3, h4⟩
  by_cases h0 : z.y = 0
  · by_cases hx : z.x < 1 / 2
    · rw [basic_left h0 hx] at hq ⊢
      rcases hq with rfl | ⟨hq1, hq2⟩
      · exact ⟨ε, hε, (basic_left h0 hx ε).subset⟩
      by_cases hq0 : q.y = 0
      · refine ⟨ε, hε, ?_⟩
        rw [basic_left hq0 (by linarith)]
        exact insert_subset (.inr ⟨hq1, hq2⟩) (subset_insert _ _)
      · rw [abs_lt] at hq2
        refine hord _ (q.x - 1) (1 / 4) (-ε) ε hq0 (by intro h; linarith) (by linarith) hq1
          hq2.1 hq2.2 fun r hr ↦ .inr ⟨hr.2.1, abs_lt.2 ⟨hr.2.2.1, hr.2.2.2.1⟩⟩
    · rw [basic_right h0 hx] at hq ⊢
      rcases hq with rfl | ⟨hq1, hq2⟩
      · exact ⟨ε, hε, (basic_right h0 hx ε).subset⟩
      by_cases hq0 : q.y = 0
      · refine ⟨ε, hε, ?_⟩
        rw [basic_right hq0 (by linarith)]
        exact insert_subset (.inr ⟨hq1, hq2⟩) (subset_insert _ _)
      · rw [abs_lt] at hq2
        refine hord _ (3 / 4) (q.x + 1) (-ε) ε hq0 (by intro h; linarith) hq1 (by linarith)
          hq2.1 hq2.2 fun r hr ↦ .inr ⟨hr.1, abs_lt.2 ⟨hr.2.2.1, hr.2.2.2.1⟩⟩
  · by_cases hx : z.x = 1 / 2
    · rw [basic_mid h0 hx] at hq ⊢
      obtain ⟨hq1, hq2, hq0, hq3⟩ := hq
      by_cases hqx : q.x = 1 / 2
      · refine ⟨ε - |q.y - z.y|, by linarith, fun r hr ↦ ?_⟩
        rw [basic_mid hq0 hqx] at hr
        obtain ⟨hr1, hr2, hr0, hr3⟩ := hr
        refine ⟨hr1, hr2, hr0, ?_⟩
        calc |r.y - z.y| = |(r.y - q.y) + (q.y - z.y)| := by ring_nf
          _ ≤ |r.y - q.y| + |q.y - z.y| := abs_add_le _ _
          _ < ε := by linarith
      · rw [abs_lt] at hq3
        exact hord _ (1 / 4) (3 / 4) (z.y - ε) (z.y + ε) hq0 hqx hq1 hq2 (by linarith)
          (by linarith) fun r hr ↦
            ⟨hr.1, hr.2.1, hr.2.2.2.2.1,
              abs_lt.2 ⟨by linarith [hr.2.2.1], by linarith [hr.2.2.2.1]⟩⟩
    · rw [basic_ord h0 hx] at hq ⊢
      obtain ⟨hq1, hq2, hq0, hqx⟩ := hq
      rw [abs_lt] at hq1 hq2
      exact hord _ (z.x - ε) (z.x + ε) (z.y - ε) (z.y + ε) hq0 hqx (by linarith) (by linarith)
        (by linarith) (by linarith) fun r hr ↦
          ⟨abs_lt.2 ⟨by linarith [hr.1], by linarith [hr.2.1]⟩,
            abs_lt.2 ⟨by linarith [hr.2.2.1], by linarith [hr.2.2.2.1]⟩, hr.2.2.2.2⟩

/-- The Arens topology: a set is open if it contains a basic neighbourhood of each of its
points. -/
instance : TopologicalSpace ArensPlane where
  IsOpen U := ∀ z ∈ U, ∃ ε > 0, basic z ε ⊆ U
  isOpen_univ _ _ := ⟨1, one_pos, subset_univ _⟩
  isOpen_inter s t hs ht z hz := by
    obtain ⟨ε, hε, h⟩ := hs z hz.1
    obtain ⟨δ, hδ, h'⟩ := ht z hz.2
    exact ⟨min ε δ, lt_min hε hδ, subset_inter ((basic_mono z (min_le_left _ _)).trans h)
      ((basic_mono z (min_le_right _ _)).trans h')⟩
  isOpen_sUnion S hS := by
    rintro z ⟨t, ht, hz⟩
    obtain ⟨ε, hε, h⟩ := hS t ht z hz
    exact ⟨ε, hε, h.trans (subset_sUnion_of_mem ht)⟩

/-- The open sets of the Arens plane, by definition. -/
theorem isOpen_iff {U : Set ArensPlane} : IsOpen U ↔ ∀ z ∈ U, ∃ ε > 0, basic z ε ⊆ U :=
  Iff.rfl

/-- The basic neighbourhoods of positive radius are open. -/
theorem isOpen_basic (z : ArensPlane) {ε : ℝ} (hε : 0 < ε) : IsOpen (basic z ε) :=
  fun _ hq ↦ exists_basic_subset hε hq

/-- The basic neighbourhoods of positive radius form a base of neighbourhoods of each point. -/
theorem hasBasis_nhds (z : ArensPlane) : (𝓝 z).HasBasis (fun ε : ℝ ↦ 0 < ε) (basic z) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨ε, hε, h⟩ ↦
    mem_of_superset ((isOpen_basic z hε).mem_nhds (mem_basic_self z hε)) h⟩⟩
  obtain ⟨V, hVt, hV, hzV⟩ := mem_nhds_iff.1 ht
  obtain ⟨ε, hε, h⟩ := hV z hzV
  exact ⟨ε, hε, h.trans hVt⟩

/-- The basic neighbourhoods of radius `1 / (n + 1)` form a base of neighbourhoods of each
point. -/
theorem hasBasis_nhds_nat (z : ArensPlane) :
    (𝓝 z).HasBasis (fun _ : ℕ ↦ True) fun n ↦ basic z (1 / (n + 1)) :=
  (hasBasis_nhds z).to_hasBasis
    (fun _ hε ↦ let ⟨n, hn⟩ := exists_nat_one_div_lt hε; ⟨n, trivial, basic_mono z hn.le⟩)
    fun n _ ↦ ⟨1 / (n + 1), Nat.one_div_pos_of_nat, subset_rfl⟩

/-- The Arens plane is first countable. -/
instance : FirstCountableTopology ArensPlane :=
  ⟨fun z ↦ (hasBasis_nhds_nat z).isCountablyGenerated⟩

/-- The height is continuous on the Arens plane: every basic neighbourhood of radius `ε` lies
within `ε` of the height of its centre. -/
theorem continuous_y : Continuous y := by
  refine continuous_iff_continuousAt.2 fun z ↦
    ((hasBasis_nhds z).tendsto_iff Metric.nhds_basis_ball).2 fun ε hε ↦ ⟨ε, hε, fun q hq ↦ ?_⟩
  rw [Metric.mem_ball, Real.dist_eq]
  by_cases h0 : z.y = 0
  · by_cases hx : z.x < 1 / 2
    · rw [basic_left h0 hx] at hq
      rcases hq with rfl | ⟨-, hq⟩
      · simpa
      · simpa [h0] using hq
    · rw [basic_right h0 hx] at hq
      rcases hq with rfl | ⟨-, hq⟩
      · simpa
      · simpa [h0] using hq
  · by_cases hx : z.x = 1 / 2
    · rw [basic_mid h0 hx] at hq
      exact hq.2.2.2
    · rw [basic_ord h0 hx] at hq
      exact hq.2.1

/-- At an ordinary point the horizontal coordinate is continuous. -/
theorem continuousAt_x {z : ArensPlane} (h0 : z.y ≠ 0) (hx : z.x ≠ 1 / 2) : ContinuousAt x z :=
  ((hasBasis_nhds z).tendsto_iff Metric.nhds_basis_ball).2 fun ε hε ↦ ⟨ε, hε, fun q hq ↦ by
    rw [basic_ord h0 hx] at hq
    rw [Metric.mem_ball, Real.dist_eq]
    exact hq.1⟩

/-! ### Subspaces -/

/-- The hypotheses on a subset `A` of the Arens plane under which the subspace `A` behaves like the
Arens square: it contains the corners `(0, 0)` and `(1, 0)`, its other points lie in the open unit
square, its points off the line `x = 1/2` are dense in the open unit square, and no point of `A`
off the line `x = 1/2` has the height of a point of `A` on it. -/
structure IsArensSet (A : Set ArensPlane) : Prop where
  /-- The left corner `(0, 0)` is a point of `A`. -/
  left_mem : mk 0 0 ∈ A
  /-- The right corner `(1, 0)` is a point of `A`. -/
  right_mem : mk 1 0 ∈ A
  /-- The other points of `A` lie in the open unit square. -/
  mem : ∀ z ∈ A, z = mk 0 0 ∨ z = mk 1 0 ∨ (0 < z.x ∧ z.x < 1 ∧ 0 < z.y ∧ z.y < 1)
  /-- Every open box in the unit square contains a point of `A` off the line `x = 1/2`. -/
  dense : ∀ a b c d : ℝ, 0 ≤ a → a < b → b ≤ 1 → 0 ≤ c → c < d → d ≤ 1 →
    ∃ z ∈ A, a < z.x ∧ z.x < b ∧ c < z.y ∧ z.y < d ∧ z.x ≠ 1 / 2
  /-- A point of `A` off the line `x = 1/2` and a point of `A` on it have different heights. -/
  y_ne : ∀ z ∈ A, ∀ w ∈ A, z.x ≠ 1 / 2 → w.x = 1 / 2 → z.y ≠ w.y

namespace IsArensSet

variable {A : Set ArensPlane}

/-- The basic neighbourhoods, pulled back to a subspace, form neighbourhood bases. -/
theorem hasBasis_nhds_sub (z : A) :
    (𝓝 z).HasBasis (fun ε : ℝ ↦ 0 < ε) fun ε ↦ Subtype.val ⁻¹' basic z ε := by
  rw [nhds_subtype]
  exact (hasBasis_nhds z.val).comap _

/-- The height is continuous on a subspace. -/
theorem continuous_y_sub : Continuous fun z : A ↦ z.val.y :=
  continuous_y.comp continuous_subtypeVal

variable (hA : IsArensSet A)
include hA

/-- A box in the unit square contains a point of `A` off the axis and off the line `x = 1/2`. -/
theorem exists_pick {a b c d : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) (hc : 0 ≤ c)
    (hcd : c < d) (hd : d ≤ 1) :
    ∃ u : A, a < u.val.x ∧ u.val.x < b ∧ c < u.val.y ∧ u.val.y < d ∧ u.val.x ≠ 1 / 2 ∧
      u.val.y ≠ 0 := by
  obtain ⟨u, hu, h1, h2, h3, h4, h5⟩ := hA.dense a b c d ha hab hb hc hcd hd
  exact ⟨⟨u, hu⟩, h1, h2, h3, h4, h5, by intro h; simp only [h] at h3; linarith⟩

/-- For `1/4 ≤ t ≤ 1/2` or `3/4 ≤ t ≤ 1`, the points of `A` with `x < t` form an open set. -/
theorem isOpen_x_lt {t : ℝ} (h1 : 1 / 4 ≤ t) (h2 : t ≤ 1 / 2 ∨ 3 / 4 ≤ t) (h3 : t ≤ 1) :
    IsOpen {z : A | z.val.x < t} := by
  refine isOpen_iff_mem_nhds.2 fun z hz ↦ (hasBasis_nhds_sub z).mem_iff.2 ?_
  simp only [mem_ofPred_eq] at hz
  rcases hA.mem z.val z.property with h | h | ⟨hx0, hx1, hy0, hy1⟩
  · refine ⟨1, one_pos, fun r hr ↦ ?_⟩
    rw [h, basic_left (by simp) (by simp)] at hr
    rcases hr with hr | hr
    · simp only [mem_ofPred_eq, hr, x_mk]; linarith
    · exact hr.1.trans_le h1
  · simp [h] at hz; linarith
  · by_cases hx : z.val.x = 1 / 2
    · refine ⟨1, one_pos, fun r hr ↦ ?_⟩
      rw [mem_preimage, basic_mid hy0.ne' hx] at hr
      rcases h2 with h2 | h2
      · linarith
      · exact hr.2.1.trans_le h2
    · refine ⟨t - z.val.x, by linarith, fun r hr ↦ ?_⟩
      rw [mem_preimage, basic_ord hy0.ne' hx] at hr
      have := (abs_lt.1 hr.1).2
      simp only [mem_ofPred_eq]; linarith

/-- For `0 ≤ t ≤ 1/4` or `1/2 ≤ t ≤ 3/4`, the points of `A` with `t < x` form an open set. -/
theorem isOpen_lt_x {t : ℝ} (h1 : t ≤ 3 / 4) (h2 : 1 / 2 ≤ t ∨ t ≤ 1 / 4) (h3 : 0 ≤ t) :
    IsOpen {z : A | t < z.val.x} := by
  refine isOpen_iff_mem_nhds.2 fun z hz ↦ (hasBasis_nhds_sub z).mem_iff.2 ?_
  simp only [mem_ofPred_eq] at hz
  rcases hA.mem z.val z.property with h | h | ⟨hx0, hx1, hy0, hy1⟩
  · simp [h] at hz; linarith
  · refine ⟨1, one_pos, fun r hr ↦ ?_⟩
    rw [h, basic_right (by simp) (by simp; norm_num)] at hr
    rcases hr with hr | hr
    · simp only [mem_ofPred_eq, hr, x_mk]; linarith
    · exact h1.trans_lt hr.1
  · by_cases hx : z.val.x = 1 / 2
    · refine ⟨1, one_pos, fun r hr ↦ ?_⟩
      rw [mem_preimage, basic_mid hy0.ne' hx] at hr
      rcases h2 with h2 | h2
      · rw [hx] at hz; linarith
      · exact h2.trans_lt hr.1
    · refine ⟨z.val.x - t, by linarith, fun r hr ↦ ?_⟩
      rw [mem_preimage, basic_ord hy0.ne' hx] at hr
      have := (abs_lt.1 hr.1).1
      simp only [mem_ofPred_eq]; linarith

/-- **The subspace is Hausdorff.** Points of different heights are separated by the height;
the two corners by the sets `x < 1/2` and `1/2 < x`; two points off the axis at the same height
are both off the line `x = 1/2`, and are separated by basic neighbourhoods. -/
theorem t2Space : T2Space A := by
  refine ⟨fun z w hzw ↦ ?_⟩
  by_cases hy : z.val.y = w.val.y
  · have hx : z.val.x ≠ w.val.x := fun hx ↦ hzw (Subtype.ext (ext hx hy))
    -- Points on opposite sides of the line `x = 1/2`, off it.
    have hside : ∀ z w : A, z.val.x < 1 / 2 → 1 / 2 < w.val.x → ∃ u v : Set A, IsOpen u ∧ IsOpen v ∧
        z ∈ u ∧ w ∈ v ∧ Disjoint u v := fun z w hz hw ↦
      ⟨_, _, hA.isOpen_x_lt (t := 1 / 2) (by norm_num) (.inl le_rfl) (by norm_num),
        hA.isOpen_lt_x (t := 1 / 2) (by norm_num) (.inl le_rfl) (by norm_num), hz, hw,
        disjoint_left.2 fun q hq hq' ↦ by simp only [mem_ofPred_eq] at hq hq'; linarith⟩
    by_cases h0 : z.val.y = 0
    · have hz := hA.mem z.val z.property
      have hw := hA.mem w.val w.property
      have hw0 : w.val.y = 0 := hy ▸ h0
      rcases hz with hz | hz | hz
      · rcases hw with hw | hw | hw
        · exact absurd (hz.trans hw.symm) (fun h ↦ hzw (Subtype.ext h))
        · exact hside z w (by norm_num [hz]) (by norm_num [hw])
        · linarith [hw.2.2.1]
      · rcases hw with hw | hw | hw
        · obtain ⟨u, v, hu, hv, hzu, hwv, huv⟩ := hside w z (by norm_num [hw]) (by norm_num [hz])
          exact ⟨v, u, hv, hu, hwv, hzu, huv.symm⟩
        · exact absurd (hz.trans hw.symm) (fun h ↦ hzw (Subtype.ext h))
        · linarith [hw.2.2.1]
      · linarith [hz.2.2.1]
    · have hzx : z.val.x ≠ 1 / 2 := by
        intro hzx
        by_cases hwx : w.val.x = 1 / 2
        · exact hx (hzx.trans hwx.symm)
        · exact hA.y_ne w.val w.property z.val z.property hwx hzx hy.symm
      have hwx : w.val.x ≠ 1 / 2 := fun hwx ↦ hA.y_ne z.val z.property w.val w.property hzx hwx hy
      have hw0 : w.val.y ≠ 0 := hy ▸ h0
      have hr : 0 < |z.val.x - w.val.x| / 2 := half_pos (abs_pos.2 (sub_ne_zero.2 hx))
      refine ⟨_, _, (isOpen_basic z.val hr).preimage continuous_subtypeVal,
        (isOpen_basic w.val hr).preimage continuous_subtypeVal, mem_basic_self z.val hr,
        mem_basic_self w.val hr, disjoint_left.2 fun q hq hq' ↦ ?_⟩
      rw [mem_preimage, basic_ord h0 hzx] at hq
      rw [mem_preimage, basic_ord hw0 hwx] at hq'
      have := abs_sub_le z.val.x q.val.x w.val.x
      rw [abs_sub_comm z.val.x q.val.x] at this
      linarith [hq.1, hq'.1]
  · obtain ⟨u, v, hu, hv, hzu, hwv, huv⟩ := t2_separation hy
    exact ⟨_, _, hu.preimage continuous_y_sub, hv.preimage continuous_y_sub, hzu, hwv,
      huv.preimage _⟩

/-- **A countable subspace is totally disconnected.** A preconnected set has countably many
heights, so only one; at height `0` it lies in the two corners, which `x < 1/2` and `1/2 < x`
separate; at another height it contains no point on the line `x = 1/2` unless it is that point,
and otherwise the horizontal coordinate, continuous at its points, takes countably many values on
it, so only one. -/
theorem totallyDisconnectedSpace (hc : A.Countable) : TotallyDisconnectedSpace A := by
  refine (totallyDisconnectedSpace_iff _).2 fun t _ ht z hz w hw ↦ ?_
  -- All points of `t` have the same height.
  have hyt : ∀ q ∈ t, q.val.y = z.val.y := by
    have hsub : (fun q : A ↦ q.val.y) '' t ⊆ y '' A := by
      rintro _ ⟨q, -, rfl⟩
      exact ⟨q.val, q.property, rfl⟩
    have := (hc.image y).isTotallyDisconnected _ hsub
      (ht.image _ continuous_y_sub.continuousOn)
    exact fun q hq ↦ this ⟨q, hq, rfl⟩ ⟨z, hz, rfl⟩
  by_contra hzw
  have hx : z.val.x ≠ w.val.x := fun hx ↦ hzw (Subtype.ext (ext hx (hyt w hw).symm))
  by_cases h0 : z.val.y = 0
  · -- Two distinct corners: separate them by `x < 1/2` and `1/2 < x`.
    have hcorner : ∀ q ∈ t, q.val = ArensPlane.mk 0 0 ∨ q.val = ArensPlane.mk 1 0 := by
      intro q hq
      rcases hA.mem q.val q.property with h | h | h
      · exact .inl h
      · exact .inr h
      · linarith [hyt q hq, h.2.2.1]
    have hside : ∀ q ∈ t, q.val.x < 1 / 2 ∨ 1 / 2 < q.val.x := by
      intro q hq
      rcases hcorner q hq with h | h
      · left; rw [h]; norm_num
      · right; rw [h]; norm_num
    have key : ∀ z w : A, z ∈ t → w ∈ t → z.val.x < 1 / 2 → 1 / 2 < w.val.x → False := by
      intro z w hz hw hzx hwx
      obtain ⟨q, -, hq1, hq2⟩ := ht _ _ (hA.isOpen_x_lt (t := 1 / 2) (by norm_num) (.inl le_rfl)
        (by norm_num)) (hA.isOpen_lt_x (t := 1 / 2) (by norm_num) (.inl le_rfl) (by norm_num))
        (fun q hq ↦ hside q hq) ⟨z, hz, hzx⟩ ⟨w, hw, hwx⟩
      simp only [mem_ofPred_eq] at hq1 hq2
      linarith
    rcases hcorner z hz with h | h <;> rcases hcorner w hw with h' | h'
    · exact hx (by rw [h, h'])
    · exact key z w hz hw (by rw [h]; norm_num) (by rw [h']; norm_num)
    · exact key w z hw hz (by rw [h']; norm_num) (by rw [h]; norm_num)
    · exact hx (by rw [h, h'])
  · -- No point of `t` lies on the line `x = 1/2`, unless `z` or `w` does.
    have hzx : z.val.x ≠ 1 / 2 := by
      intro hzx
      by_cases hwx : w.val.x = 1 / 2
      · exact hx (hzx.trans hwx.symm)
      · exact hA.y_ne w.val w.property z.val z.property hwx hzx (hyt w hw)
    have htx : ∀ q ∈ t, q.val.x ≠ 1 / 2 := fun q hq hqx ↦
      hA.y_ne z.val z.property q.val q.property hzx hqx (hyt q hq).symm
    have hcont : ContinuousOn (fun q : A ↦ q.val.x) t := fun q hq ↦
      ((continuousAt_x (by rw [hyt q hq]; exact h0) (htx q hq)).comp
        continuous_subtypeVal.continuousAt).continuousWithinAt
    have hsub : (fun q : A ↦ q.val.x) '' t ⊆ x '' A := by
      rintro _ ⟨q, -, rfl⟩
      exact ⟨q.val, q.property, rfl⟩
    exact hx ((hc.image x).isTotallyDisconnected _ hsub (ht.image _ hcont) ⟨z, hz, rfl⟩
      ⟨w, hw, rfl⟩)

/-- **The subspace has no isolated point**: every basic neighbourhood of a point contains another
point of `A`. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint A := by
  rintro ⟨z, hz⟩
  obtain ⟨ε, hε, hsub⟩ := (hasBasis_nhds_sub z).mem_iff.1 (hz.mem_nhds rfl)
  -- It suffices to find a point of `A` in `basic z ε` other than `z`.
  suffices ∃ u : A, u.val ∈ basic z.val ε ∧ u ≠ z by
    obtain ⟨u, hu, huz⟩ := this
    exact huz (hsub hu)
  rcases hA.mem z.val z.property with h | h | ⟨hx0, hx1, hy0, hy1⟩
  · obtain ⟨u, h1, h2, h3, h4, -, -⟩ := hA.exists_pick (a := 0) (b := 1 / 4) (c := 0)
      (d := min ε 1) le_rfl (by norm_num) (by norm_num) le_rfl (lt_min hε one_pos)
      (min_le_right _ _)
    refine ⟨u, ?_, fun hu ↦ ?_⟩
    · rw [h, basic_left (by simp) (by simp)]
      exact .inr ⟨h2, by rw [abs_lt]; constructor <;> linarith [min_le_left ε 1]⟩
    · rw [hu, h] at h3; simp at h3
  · obtain ⟨u, h1, h2, h3, h4, -, -⟩ := hA.exists_pick (a := 3 / 4) (b := 1) (c := 0)
      (d := min ε 1) (by norm_num) (by norm_num) le_rfl le_rfl (lt_min hε one_pos)
      (min_le_right _ _)
    refine ⟨u, ?_, fun hu ↦ ?_⟩
    · rw [h, basic_right (by simp) (by simp; norm_num)]
      exact .inr ⟨h1, by rw [abs_lt]; constructor <;> linarith [min_le_left ε 1]⟩
    · rw [hu, h] at h3; simp at h3
  · by_cases hx : z.val.x = 1 / 2
    · obtain ⟨u, h1, h2, h3, h4, -, hu0⟩ := hA.exists_pick (a := 1 / 4) (b := 1 / 2)
        (c := max 0 (z.val.y - ε)) (d := min 1 (z.val.y + ε)) (by norm_num) (by norm_num)
        (by norm_num) (le_max_left _ _)
        (max_lt (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith)))
        (min_le_left _ _)
      refine ⟨u, ?_, fun hu ↦ ?_⟩
      · rw [basic_mid hy0.ne' hx]
        exact ⟨h1, by linarith, hu0, by
          rw [abs_lt]; constructor <;> linarith [le_max_right 0 (z.val.y - ε),
            min_le_right 1 (z.val.y + ε)]⟩
      · rw [hu, hx] at h2; linarith
    · obtain ⟨u, h1, h2, h3, h4, hux, hu0⟩ := hA.exists_pick (a := z.val.x)
        (b := min 1 (z.val.x + ε)) (c := max 0 (z.val.y - ε)) (d := min 1 (z.val.y + ε)) hx0.le
        (lt_min hx1 (by linarith)) (min_le_left _ _) (le_max_left _ _)
        (max_lt (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith)))
        (min_le_left _ _)
      refine ⟨u, ?_, fun hu ↦ ?_⟩
      · rw [basic_ord hy0.ne' hx]
        refine ⟨?_, ?_, hu0, hux⟩ <;> rw [abs_lt] <;> constructor <;>
          linarith [le_max_right 0 (z.val.y - ε), min_le_right 1 (z.val.y + ε),
            min_le_right 1 (z.val.x + ε)]
      · rw [hu] at h1; exact lt_irrefl _ h1

/-- **A countable subspace is not pseudocompact.** The heights of its points are countably many,
so some `s ∈ (0, 1)` is not among them, but heights of points of `A` come arbitrarily close to `s`
from above; so `1 / (y - s)` is a continuous unbounded function. -/
theorem not_pseudocompactSpace (hc : A.Countable) : ¬PseudocompactSpace A := by
  intro hP
  obtain ⟨s, ⟨hs0, hs1⟩, hsA⟩ : (Ioo (0 : ℝ) 1 \ y '' A).Nonempty := by
    by_contra h
    rw [not_nonempty_iff_eq_empty, sdiff_eq_empty] at h
    exact absurd ((hc.image y).mono h) (by simp)
  have hne : ∀ q : A, q.val.y - s ≠ 0 := fun q h ↦
    hsA ⟨q.val, q.property, by linarith [sub_eq_zero.1 h]⟩
  let f : C(A, ℝ) := ⟨fun q ↦ 1 / (q.val.y - s),
    continuous_const.div (continuous_y_sub.sub continuous_const) hne⟩
  obtain ⟨C, hC⟩ := (hP.bddAbove_and_bddBelow_range f).1
  set C' := max C 0 + 1
  obtain ⟨u, -, -, h3, h4, -, -⟩ := hA.exists_pick (a := 0) (b := 1) (c := s)
    (d := min 1 (s + 1 / C')) le_rfl one_pos le_rfl hs0.le
    (lt_min hs1 (lt_add_of_pos_right s (by positivity))) (min_le_left _ _)
  have hfu : f u ≤ C := hC ⟨u, rfl⟩
  have hpos : 0 < u.val.y - s := by linarith
  have hlt : u.val.y - s < 1 / C' := by linarith [min_le_right 1 (s + 1 / C')]
  have : C' < f u := by
    change C' < 1 / (u.val.y - s)
    rw [lt_one_div (by positivity) hpos]
    exact hlt
  linarith [le_max_left C 0]

/-! ### Semiregularity -/

/-- The points of a subspace have nonnegative heights. -/
theorem y_nonneg (z : A) : 0 ≤ z.val.y := by
  rcases hA.mem z.val z.property with h | h | h
  · simp [h]
  · simp [h]
  · exact h.2.2.1.le

omit hA in
/-- The closure of a set of points in a closed horizontal band lies in the band. -/
theorem closure_subset_band {S : Set A} {c r : ℝ} (h : ∀ q ∈ S, |q.val.y - c| ≤ r) :
    ∀ q ∈ closure S, |q.val.y - c| ≤ r :=
  fun _ hq ↦ closure_minimal (show S ⊆ {q : A | |q.val.y - c| ≤ r} from h)
    (isClosed_le ((continuous_y_sub.sub continuous_const).abs) continuous_const) hq

/-- The points of `A` with `x ≤ 1/4` form a closed set. -/
theorem isClosed_x_le_quarter : IsClosed {q : A | q.val.x ≤ 1 / 4} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_lt_x (t := 1 / 4) (by norm_num) (.inr le_rfl) (by norm_num) using 1
  ext; simp [not_le]

/-- The points of `A` with `3/4 ≤ x` form a closed set. -/
theorem isClosed_le_x_three_quarters : IsClosed {q : A | 3 / 4 ≤ q.val.x} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_x_lt (t := 3 / 4) (by norm_num) (.inr le_rfl) (by norm_num) using 1
  ext; simp [not_le]

/-- The points of `A` with `1/4 ≤ x` form a closed set. -/
theorem isClosed_quarter_le_x : IsClosed {q : A | 1 / 4 ≤ q.val.x} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_x_lt (t := 1 / 4) le_rfl (.inl (by norm_num)) (by norm_num) using 1
  ext; simp [not_le]

/-- The points of `A` with `x ≤ 3/4` form a closed set. -/
theorem isClosed_x_le_three_quarters : IsClosed {q : A | q.val.x ≤ 3 / 4} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_lt_x (t := 3 / 4) le_rfl (.inl (by norm_num)) (by norm_num) using 1
  ext; simp [not_le]

omit hA in
/-- Near an ordinary point `z`, the points of `A` within `r` of the height of `z` that lie on the
line `x = 1/2` or within `r` of `z` horizontally form a closed set, if `r < z.y`. -/
theorem isClosed_ordBox (z : ArensPlane) {r : ℝ} (hr : r < z.y) :
    IsClosed {q : A | |q.val.y - z.y| ≤ r ∧ (q.val.x = 1 / 2 ∨ |q.val.x - z.x| ≤ r)} := by
  rw [← isOpen_compl_iff]
  refine isOpen_iff_mem_nhds.2 fun q hq ↦ ?_
  by_cases hq1 : r < |q.val.y - z.y|
  · refine mem_of_superset ((isOpen_lt continuous_const
      ((continuous_y_sub.sub continuous_const).abs)).mem_nhds hq1) fun p hp hpC ↦ ?_
    exact (not_le.2 hp) hpC.1
  · have hq' : ¬(q.val.x = 1 / 2 ∨ |q.val.x - z.x| ≤ r) := fun h ↦ hq ⟨not_lt.1 hq1, h⟩
    push Not at hq'
    obtain ⟨hqx, hqx'⟩ := hq'
    have hq0 : q.val.y ≠ 0 := by
      intro h
      rw [h, zero_sub, abs_neg] at hq1
      exact hq1 (hr.trans_le (le_abs_self _))
    refine (hasBasis_nhds_sub q).mem_iff.2 ⟨|q.val.x - z.x| - r, by linarith, fun p hp hpC ↦ ?_⟩
    rw [mem_preimage, basic_ord hq0 hqx] at hp
    obtain ⟨hp1, -, -, hp4⟩ := hp
    rcases hpC.2 with h | h
    · exact hp4 h
    · have := abs_sub_le q.val.x p.val.x z.x
      rw [abs_sub_comm q.val.x p.val.x] at this
      linarith

/-- Points of `A` near an ordinary point of `A`, in a given range of horizontal coordinates. -/
theorem exists_mem_basic_ord (w : A) (hw0 : 0 < w.val.y) (hw1 : w.val.y < 1)
    (hwx : w.val.x ≠ 1 / 2) {δ : ℝ} (hδ : 0 < δ) {a b : ℝ} (ha : 0 ≤ a) (hab : a < b)
    (hb : b ≤ 1) (ha' : w.val.x - δ ≤ a) (hb' : b ≤ w.val.x + δ) :
    ∃ u : A, u.val ∈ basic w.val δ ∧ a < u.val.x ∧ u.val.x < b := by
  obtain ⟨u, h1, h2, h3, h4, hux, hu0⟩ := hA.exists_pick (a := a) (b := b)
    (c := max 0 (w.val.y - δ)) (d := min 1 (w.val.y + δ)) ha hab hb (le_max_left _ _)
    (max_lt (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith)))
    (min_le_left _ _)
  refine ⟨u, ?_, h1, h2⟩
  rw [basic_ord hw0.ne' hwx]
  refine ⟨abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨?_, ?_⟩, hu0, hux⟩
  · linarith [le_max_right 0 (w.val.y - δ)]
  · linarith [min_le_right 1 (w.val.y + δ)]

/-- Points of `A` near a point of `A` on the line `x = 1/2`, in a given range of horizontal
coordinates. -/
theorem exists_mem_basic_mid (w : A) (hw0 : 0 < w.val.y) (hw1 : w.val.y < 1)
    (hwx : w.val.x = 1 / 2) {δ : ℝ} (hδ : 0 < δ) {a b : ℝ} (ha : 1 / 4 ≤ a) (hab : a < b)
    (hb : b ≤ 3 / 4) :
    ∃ u : A, u.val ∈ basic w.val δ ∧ a < u.val.x ∧ u.val.x < b ∧ u.val.x ≠ 1 / 2 := by
  obtain ⟨u, h1, h2, h3, h4, hux, hu0⟩ := hA.exists_pick (a := a) (b := b)
    (c := max 0 (w.val.y - δ)) (d := min 1 (w.val.y + δ)) (by linarith) hab (by linarith)
    (le_max_left _ _)
    (max_lt (lt_min (by linarith) (by linarith)) (lt_min (by linarith) (by linarith)))
    (min_le_left _ _)
  refine ⟨u, ?_, h1, h2, hux⟩
  rw [basic_mid hw0.ne' hwx]
  refine ⟨by linarith, by linarith, hu0, abs_lt.2 ⟨?_, ?_⟩⟩
  · linarith [le_max_right 0 (w.val.y - δ)]
  · linarith [min_le_right 1 (w.val.y + δ)]

/-- Points of `A` near the left corner, below a given height. -/
theorem exists_mem_basic_left {δ d : ℝ} (hd : 0 < d) (hdδ : d ≤ δ) (hd1 : d ≤ 1) :
    ∃ u : A, u.val ∈ basic (ArensPlane.mk 0 0) δ ∧ u.val.y < d := by
  obtain ⟨u, -, h2, h3, h4, -, -⟩ := hA.exists_pick (a := 0) (b := 1 / 4) (c := 0) (d := d)
    le_rfl (by norm_num) (by norm_num) le_rfl hd hd1
  refine ⟨u, ?_, h4⟩
  rw [basic_left (by simp) (by simp)]
  exact .inr ⟨h2, abs_lt.2 ⟨by linarith, by linarith⟩⟩

/-- Points of `A` near the right corner, below a given height. -/
theorem exists_mem_basic_right {δ d : ℝ} (hd : 0 < d) (hdδ : d ≤ δ) (hd1 : d ≤ 1) :
    ∃ u : A, u.val ∈ basic (ArensPlane.mk 1 0) δ ∧ u.val.y < d := by
  obtain ⟨u, h1, -, h3, h4, -, -⟩ := hA.exists_pick (a := 3 / 4) (b := 1) (c := 0) (d := d)
    (by norm_num) (by norm_num) le_rfl le_rfl hd hd1
  refine ⟨u, ?_, h4⟩
  rw [basic_right (by simp) (by simp; norm_num)]
  exact .inr ⟨h1, abs_lt.2 ⟨by linarith, by linarith⟩⟩

/-- The interior of the closure of the basic neighbourhood of radius `ε / 2` lies in the basic
neighbourhood of radius `ε`, for `ε ≤ 1/8`, and, at an ordinary point, `ε` below its height. -/
theorem interior_closure_basic_subset (z : A) {ε : ℝ} (hε : 0 < ε) (h8 : ε ≤ 1 / 8)
    (hord : z.val.y ≠ 0 → ε < z.val.y) :
    interior (closure (((↑) : A → ArensPlane) ⁻¹' basic z.val (ε / 2))) ⊆
      ((↑) : A → ArensPlane) ⁻¹' basic z.val ε := by
  intro w hw
  obtain ⟨δ, hδ, hwδ⟩ := (hasBasis_nhds_sub w).mem_iff.1 (mem_interior_iff_mem_nhds.1 hw)
  have hwc := interior_subset hw
  set B := Subtype.val ⁻¹' basic z.val (ε / 2)
  have hu : ∀ u : A, u.val ∈ basic w.val δ → u ∈ closure B := fun u h ↦ hwδ h
  rcases hA.mem z.val z.property with hz | hz | ⟨hzx0, hzx1, hzy0, hzy1⟩
  · -- The left corner.
    have hB : ∀ q ∈ closure B, q.val.x ≤ 1 / 4 := fun q hq ↦ closure_minimal (fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [hz, basic_left (by simp) (by simp)] at hp
      rcases hp with hp | hp
      · simp [hp]
      · exact hp.1.le) hA.isClosed_x_le_quarter hq
    have hBy := closure_subset_band (S := B) (c := 0) (r := ε / 2) fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [hz, basic_left (by simp) (by simp)] at hp
      rcases hp with hp | hp
      · rw [hp, y_mk, sub_zero, abs_zero]; positivity
      · simpa using hp.2.le
    rcases hA.mem w.val w.property with hw' | hw' | ⟨hwx0, hwx1, hwy0, hwy1⟩
    · change w.val ∈ basic z.val ε
      rw [hw', hz]; exact mem_basic_self _ hε
    · have := hB w hwc; simp [hw'] at this; linarith
    · have hx := hB w hwc
      have hwx : w.val.x ≠ 1 / 2 := by intro h; linarith
      have hlt : w.val.x < 1 / 4 := by
        refine lt_of_le_of_ne hx fun h ↦ ?_
        obtain ⟨u, hu1, hu2, -⟩ := hA.exists_mem_basic_ord w hwy0 hwy1 hwx hδ (a := 1 / 4)
          (b := min 1 (1 / 4 + δ)) (by norm_num) (lt_min (by norm_num) (by linarith))
          (min_le_left _ _) (by linarith) (by linarith [min_le_right 1 (1 / 4 + δ)])
        linarith [hB u (hu u hu1)]
      change w.val ∈ basic z.val ε
      rw [hz, basic_left (by simp) (by simp)]
      have := hBy w hwc
      exact .inr ⟨hlt, by rw [sub_zero] at this; linarith⟩
  · -- The right corner.
    have hB : ∀ q ∈ closure B, 3 / 4 ≤ q.val.x := fun q hq ↦ closure_minimal (fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [hz, basic_right (by simp) (by simp; norm_num)] at hp
      rcases hp with hp | hp
      · simp [hp]; norm_num
      · exact hp.1.le) hA.isClosed_le_x_three_quarters hq
    have hBy := closure_subset_band (S := B) (c := 0) (r := ε / 2) fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [hz, basic_right (by simp) (by simp; norm_num)] at hp
      rcases hp with hp | hp
      · rw [hp, y_mk, sub_zero, abs_zero]; positivity
      · simpa using hp.2.le
    rcases hA.mem w.val w.property with hw' | hw' | ⟨hwx0, hwx1, hwy0, hwy1⟩
    · have := hB w hwc; simp [hw'] at this; linarith
    · change w.val ∈ basic z.val ε
      rw [hw', hz]; exact mem_basic_self _ hε
    · have hx := hB w hwc
      have hwx : w.val.x ≠ 1 / 2 := by intro h; linarith
      have hlt : 3 / 4 < w.val.x := by
        refine lt_of_le_of_ne hx fun h ↦ ?_
        obtain ⟨u, hu1, -, hu3⟩ := hA.exists_mem_basic_ord w hwy0 hwy1 hwx hδ
          (a := max 0 (3 / 4 - δ)) (b := 3 / 4) (le_max_left _ _)
          (max_lt (by norm_num) (by linarith)) (by norm_num)
          (by linarith [le_max_right 0 (3 / 4 - δ)]) (by linarith)
        linarith [hB u (hu u hu1)]
      change w.val ∈ basic z.val ε
      rw [hz, basic_right (by simp) (by simp; norm_num)]
      have := hBy w hwc
      exact .inr ⟨hlt, by rw [sub_zero] at this; linarith⟩
  by_cases hzx : z.val.x = 1 / 2
  · -- A point on the line `x = 1/2`.
    have hB1 : ∀ q ∈ closure B, 1 / 4 ≤ q.val.x := fun q hq ↦ closure_minimal (fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [basic_mid hzy0.ne' hzx] at hp
      exact hp.1.le) hA.isClosed_quarter_le_x hq
    have hB2 : ∀ q ∈ closure B, q.val.x ≤ 3 / 4 := fun q hq ↦ closure_minimal (fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [basic_mid hzy0.ne' hzx] at hp
      exact hp.2.1.le) hA.isClosed_x_le_three_quarters hq
    have hBy := closure_subset_band (S := B) (c := z.val.y) (r := ε / 2) fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [basic_mid hzy0.ne' hzx] at hp
      exact hp.2.2.2.le
    rcases hA.mem w.val w.property with hw' | hw' | ⟨hwx0, hwx1, hwy0, hwy1⟩
    · have := hB1 w hwc; simp [hw'] at this; linarith
    · have := hB2 w hwc; simp [hw'] at this; linarith
    · have hy := hBy w hwc
      change w.val ∈ basic z.val ε
      rw [basic_mid hzy0.ne' hzx]
      by_cases hwx : w.val.x = 1 / 2
      · exact ⟨by rw [hwx]; norm_num, by rw [hwx]; norm_num, hwy0.ne', by linarith⟩
      · have h1 : 1 / 4 < w.val.x := by
          refine lt_of_le_of_ne (hB1 w hwc) fun h ↦ ?_
          obtain ⟨u, hu1, -, hu3⟩ := hA.exists_mem_basic_ord w hwy0 hwy1 hwx hδ
            (a := max 0 (1 / 4 - δ)) (b := 1 / 4) (le_max_left _ _)
            (max_lt (by norm_num) (by linarith)) (by norm_num)
            (by linarith [le_max_right 0 (1 / 4 - δ)]) (by linarith)
          linarith [hB1 u (hu u hu1)]
        have h2 : w.val.x < 3 / 4 := by
          refine lt_of_le_of_ne (hB2 w hwc) fun h ↦ ?_
          obtain ⟨u, hu1, hu2, -⟩ := hA.exists_mem_basic_ord w hwy0 hwy1 hwx hδ (a := 3 / 4)
            (b := min 1 (3 / 4 + δ)) (by norm_num) (lt_min (by norm_num) (by linarith))
            (min_le_left _ _) (by linarith) (by linarith [min_le_right 1 (3 / 4 + δ)])
          linarith [hB2 u (hu u hu1)]
        exact ⟨h1, h2, hwy0.ne', by linarith⟩
  · -- An ordinary point.
    have hεz := hord hzy0.ne'
    have hB : ∀ q ∈ closure B, |q.val.y - z.val.y| ≤ ε / 2 ∧
        (q.val.x = 1 / 2 ∨ |q.val.x - z.val.x| ≤ ε / 2) := fun q hq ↦
      closure_minimal (fun p hp ↦ by
        change p.val ∈ basic z.val (ε / 2) at hp
        rw [basic_ord hzy0.ne' hzx] at hp
        exact ⟨hp.2.1.le, .inr hp.1.le⟩) (isClosed_ordBox z.val (by linarith)) hq
    rcases hA.mem w.val w.property with hw' | hw' | ⟨hwx0, hwx1, hwy0, hwy1⟩
    · obtain ⟨u, hu1, hu2⟩ := hA.exists_mem_basic_left (δ := δ)
        (d := min (min δ 1) (z.val.y - ε / 2)) (lt_min (lt_min hδ one_pos) (by linarith))
        ((min_le_left _ _).trans (min_le_left _ _)) ((min_le_left _ _).trans (min_le_right _ _))
      rw [← hw'] at hu1
      have := (hB u (hu u hu1)).1
      rw [abs_le] at this
      linarith [min_le_right (min δ 1) (z.val.y - ε / 2)]
    · obtain ⟨u, hu1, hu2⟩ := hA.exists_mem_basic_right (δ := δ)
        (d := min (min δ 1) (z.val.y - ε / 2)) (lt_min (lt_min hδ one_pos) (by linarith))
        ((min_le_left _ _).trans (min_le_left _ _)) ((min_le_left _ _).trans (min_le_right _ _))
      rw [← hw'] at hu1
      have := (hB u (hu u hu1)).1
      rw [abs_le] at this
      linarith [min_le_right (min δ 1) (z.val.y - ε / 2)]
    · by_cases hwx : w.val.x = 1 / 2
      · -- Points of the strip far from `z` horizontally.
        have hfar : ∃ u : A, u.val ∈ basic w.val δ ∧ u.val.x ≠ 1 / 2 ∧
            ε / 2 < |u.val.x - z.val.x| := by
          by_cases hz2 : z.val.x ≤ 1 / 2
          · obtain ⟨u, hu1, hu2, hu3, hux⟩ := hA.exists_mem_basic_mid w hwy0 hwy1 hwx hδ
              (a := 5 / 8) (b := 3 / 4) (by norm_num) (by norm_num) le_rfl
            exact ⟨u, hu1, hux, lt_of_lt_of_le (by linarith) (le_abs_self _)⟩
          · obtain ⟨u, hu1, hu2, hu3, hux⟩ := hA.exists_mem_basic_mid w hwy0 hwy1 hwx hδ
              (a := 1 / 4) (b := 3 / 8) le_rfl (by norm_num) (by norm_num)
            refine ⟨u, hu1, hux, ?_⟩
            rw [abs_sub_comm]
            exact lt_of_lt_of_le (by linarith) (le_abs_self _)
        obtain ⟨u, hu1, hux, hfar⟩ := hfar
        rcases (hB u (hu u hu1)).2 with h | h
        · exact absurd h hux
        · linarith
      · obtain ⟨hy, hx⟩ := hB w hwc
        change w.val ∈ basic z.val ε
        rw [basic_ord hzy0.ne' hzx]
        rcases hx with hx | hx
        · exact absurd hx hwx
        · exact ⟨by linarith, by linarith, hwy0.ne', hwx⟩

/-- **The subspace is semiregular**: the interior of the closure of a small basic neighbourhood is
a regular open set inside a larger one. -/
theorem semiregularSpace : SemiregularSpace A := by
  rw [semiregularSpace_iff_isRegularOpen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ hs ↦ hs.isOpen) fun z U hz hU ↦ ?_
  obtain ⟨ε₀, hε₀, hsub⟩ := (hasBasis_nhds_sub z).mem_iff.1 (hU.mem_nhds hz)
  obtain ⟨ε, hε, hεε₀, h8, hord⟩ : ∃ ε : ℝ, 0 < ε ∧ ε ≤ ε₀ ∧ ε ≤ 1 / 8 ∧
      (z.val.y ≠ 0 → ε < z.val.y) := by
    by_cases hz0 : z.val.y = 0
    · exact ⟨min ε₀ (1 / 8), lt_min hε₀ (by norm_num), min_le_left _ _, min_le_right _ _,
        fun h ↦ absurd hz0 h⟩
    · have hzpos : 0 < z.val.y := lt_of_le_of_ne (hA.y_nonneg z) (Ne.symm hz0)
      exact ⟨min (min ε₀ (1 / 8)) (z.val.y / 2), lt_min (lt_min hε₀ (by norm_num)) (by linarith),
        (min_le_left _ _).trans (min_le_left _ _), (min_le_left _ _).trans (min_le_right _ _),
        fun _ ↦ (min_le_right _ _).trans_lt (by linarith)⟩
  refine ⟨interior (closure (Subtype.val ⁻¹' basic z.val (ε / 2))),
    isRegularOpen_interior_closure _, ?_, ?_⟩
  · exact ((isOpen_basic z.val (half_pos hε)).preimage
      continuous_subtypeVal).subset_interior_closure (mem_basic_self z.val (half_pos hε))
  · exact (hA.interior_closure_basic_subset z hε h8 hord).trans
      ((preimage_mono (basic_mono _ hεε₀)).trans hsub)

/-! ### Closures of basic neighbourhoods -/

/-- Points of `A` near an ordinary point of `A`, in a given box. -/
theorem exists_mem_basic_ord_box (w : A) (hw0 : w.val.y ≠ 0) (hwx : w.val.x ≠ 1 / 2) {δ : ℝ}
    {a b c d : ℝ} (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 1) (hc : 0 ≤ c) (hcd : c < d) (hd : d ≤ 1)
    (ha' : w.val.x - δ ≤ a) (hb' : b ≤ w.val.x + δ) (hc' : w.val.y - δ ≤ c)
    (hd' : d ≤ w.val.y + δ) :
    ∃ u : A, u.val ∈ basic w.val δ ∧ a < u.val.x ∧ u.val.x < b ∧ c < u.val.y ∧ u.val.y < d := by
  obtain ⟨u, h1, h2, h3, h4, hux, hu0⟩ := hA.exists_pick ha hab hb hc hcd hd
  refine ⟨u, ?_, h1, h2, h3, h4⟩
  rw [basic_ord hw0 hwx]
  exact ⟨abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by linarith, by linarith⟩, hu0, hux⟩

/-- A point of `A` on the line `x = 1/4`, below height `δ`, lies in the closure of the basic
neighbourhood of radius `δ` of the left corner. -/
theorem mem_closure_basic_left (u : A) (hux : u.val.x = 1 / 4) (hu0 : 0 < u.val.y)
    {δ : ℝ} (huδ : u.val.y < δ) :
    u ∈ closure (((↑) : A → ArensPlane) ⁻¹' basic (ArensPlane.mk 0 0) δ) := by
  have hu1 : u.val.y < 1 := by
    rcases hA.mem u.val u.property with h | h | h
    · norm_num [h] at hux
    · norm_num [h] at hux
    · exact h.2.2.2
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_sub u)).2 fun η hη ↦ ?_
  obtain ⟨v, hv, h1, h2, h3, h4⟩ := hA.exists_mem_basic_ord_box u hu0.ne'
    (by rw [hux]; norm_num) (a := max 0 (1 / 4 - η)) (b := 1 / 4)
    (c := max 0 (u.val.y - η)) (d := min δ (min 1 (u.val.y + η))) (le_max_left _ _)
    (max_lt (by norm_num) (by linarith)) (by norm_num) (le_max_left _ _)
    (max_lt (lt_min (by linarith) (lt_min one_pos (by linarith)))
      (lt_min (by linarith) (lt_min (by linarith) (by linarith))))
    ((min_le_right _ _).trans (min_le_left _ _))
    (by rw [hux]; exact le_max_right _ _) (by rw [hux]; linarith) (le_max_right _ _)
    ((min_le_right _ _).trans (min_le_right _ _))
  refine ⟨v, hv, ?_⟩
  change v.val ∈ basic (ArensPlane.mk 0 0) δ
  rw [basic_left (by simp) (by simp)]
  exact .inr ⟨h2, abs_lt.2 ⟨by linarith [le_max_left 0 (u.val.y - η)],
    h4.trans_le (min_le_left _ _)⟩⟩

/-- A point of `A` on the line `x = 3/4`, below height `δ`, lies in the closure of the basic
neighbourhood of radius `δ` of the right corner. -/
theorem mem_closure_basic_right (u : A) (hux : u.val.x = 3 / 4) (hu0 : 0 < u.val.y)
    {δ : ℝ} (huδ : u.val.y < δ) :
    u ∈ closure (((↑) : A → ArensPlane) ⁻¹' basic (ArensPlane.mk 1 0) δ) := by
  have hu1 : u.val.y < 1 := by
    rcases hA.mem u.val u.property with h | h | h
    · norm_num [h] at hux
    · norm_num [h] at hux
    · exact h.2.2.2
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_sub u)).2 fun η hη ↦ ?_
  obtain ⟨v, hv, h1, h2, h3, h4⟩ := hA.exists_mem_basic_ord_box u hu0.ne'
    (by rw [hux]; norm_num) (a := 3 / 4) (b := min 1 (3 / 4 + η))
    (c := max 0 (u.val.y - η)) (d := min δ (min 1 (u.val.y + η))) (by norm_num)
    (lt_min (by norm_num) (by linarith)) (min_le_left _ _) (le_max_left _ _)
    (max_lt (lt_min (by linarith) (lt_min one_pos (by linarith)))
      (lt_min (by linarith) (lt_min (by linarith) (by linarith))))
    ((min_le_right _ _).trans (min_le_left _ _))
    (by rw [hux]; linarith) (by rw [hux]; exact min_le_right _ _) (le_max_right _ _)
    ((min_le_right _ _).trans (min_le_right _ _))
  refine ⟨v, hv, ?_⟩
  change v.val ∈ basic (ArensPlane.mk 1 0) δ
  rw [basic_right (by simp) (by simp; norm_num)]
  exact .inr ⟨h1, abs_lt.2 ⟨by linarith [le_max_left 0 (u.val.y - η)],
    h4.trans_le (min_le_left _ _)⟩⟩

/-- An ordinary point `u` of `A` with `1/4 ≤ x ≤ 3/4` lies in the closure of the basic
neighbourhood of radius `δ` of a point `m` on the line `x = 1/2` whose height is within `δ` of
its own. -/
theorem mem_closure_basic_mid (u : A) (hu0 : 0 < u.val.y) (hux : u.val.x ≠ 1 / 2)
    (hux1 : 1 / 4 ≤ u.val.x) (hux2 : u.val.x ≤ 3 / 4) {m : ArensPlane} (hm0 : m.y ≠ 0)
    (hmx : m.x = 1 / 2) {δ : ℝ} (hδ : |u.val.y - m.y| < δ) :
    u ∈ closure (((↑) : A → ArensPlane) ⁻¹' basic m δ) := by
  have hu1 : u.val.y < 1 := by
    rcases hA.mem u.val u.property with h | h | h
    · simp [h] at hu0
    · simp [h] at hu0
    · exact h.2.2.2
  rw [abs_lt] at hδ
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_sub u)).2 fun η hη ↦ ?_
  -- A horizontal range inside `(1/4, 3/4)` within `η` of `u`.
  obtain ⟨a, b, ha, hab, hb, ha', hb'⟩ : ∃ a b : ℝ, 1 / 4 ≤ a ∧ a < b ∧ b ≤ 3 / 4 ∧
      u.val.x - η ≤ a ∧ b ≤ u.val.x + η := by
    by_cases h : u.val.x < 1 / 2
    · exact ⟨u.val.x, min (3 / 4) (u.val.x + η), hux1, lt_min (by linarith) (by linarith),
        min_le_left _ _, by linarith, min_le_right _ _⟩
    · exact ⟨max (1 / 4) (u.val.x - η), u.val.x, le_max_left _ _,
        max_lt (by linarith) (by linarith), hux2, le_max_right _ _, by linarith⟩
  obtain ⟨v, hv, h1, h2, h3, h4⟩ := hA.exists_mem_basic_ord_box u hu0.ne' hux (δ := η)
    (a := a) (b := b) (c := max 0 (max (u.val.y - η) (m.y - δ)))
    (d := min 1 (min (u.val.y + η) (m.y + δ))) (by linarith) hab (by linarith) (le_max_left _ _)
    (max_lt (lt_min (by linarith) (lt_min (by linarith) (by linarith)))
      (max_lt (lt_min (by linarith) (lt_min (by linarith) (by linarith)))
        (lt_min (by linarith) (lt_min (by linarith) (by linarith)))))
    (min_le_left _ _) ha' hb' ((le_max_left _ _).trans (le_max_right _ _))
    ((min_le_right _ _).trans (min_le_left _ _))
  refine ⟨v, hv, ?_⟩
  change v.val ∈ basic m δ
  rw [basic_mid hm0 hmx]
  refine ⟨by linarith, by linarith, by linarith [le_max_left 0 (max (u.val.y - η) (m.y - δ))],
    abs_lt.2 ⟨?_, ?_⟩⟩
  · linarith [le_max_right (u.val.y - η) (m.y - δ), le_max_right 0 (max (u.val.y - η) (m.y - δ))]
  · linarith [min_le_right (u.val.y + η) (m.y + δ), min_le_right 1 (min (u.val.y + η) (m.y + δ))]

/-- A point `m` of `A` on the line `x = 1/2` lies in the closure of the basic neighbourhood of
radius `ε` of an ordinary point `p` of `A` with `1/4 < x < 3/4`, if their heights differ by less
than `ε`: every horizontal strip around `m` crosses the square around `p`. -/
theorem mid_mem_closure_basic_ord (m : A) (hmx : m.val.x = 1 / 2) (hm0 : 0 < m.val.y)
    (hm1 : m.val.y < 1) {p : ArensPlane} (hp0 : 0 < p.y) (hpx : p.x ≠ 1 / 2)
    (hpx1 : 1 / 4 < p.x) (hpx2 : p.x < 3 / 4) {ε : ℝ} (hε : |m.val.y - p.y| < ε) :
    m ∈ closure (((↑) : A → ArensPlane) ⁻¹' basic p ε) := by
  rw [abs_lt] at hε
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_sub m)).2 fun δ hδ ↦ ?_
  obtain ⟨v, h1, h2, h3, h4, hvx, hv0⟩ := hA.exists_pick
    (a := max (1 / 4) (p.x - ε)) (b := min (3 / 4) (p.x + ε))
    (c := max 0 (max (p.y - ε) (m.val.y - δ))) (d := min 1 (min (p.y + ε) (m.val.y + δ)))
    ((le_max_left _ _).trans' (by norm_num))
    (max_lt (lt_min (by norm_num) (by linarith)) (lt_min (by linarith) (by linarith)))
    ((min_le_left _ _).trans (by norm_num)) (le_max_left _ _)
    (max_lt (lt_min one_pos (lt_min (by linarith) (by linarith)))
      (max_lt (lt_min (by linarith) (lt_min (by linarith) (by linarith)))
        (lt_min (by linarith) (lt_min (by linarith) (by linarith)))))
    (min_le_left _ _)
  have hc1 := le_max_right (p.y - ε) (m.val.y - δ)
  have hc2 := le_max_left (p.y - ε) (m.val.y - δ)
  have hc := le_max_right 0 (max (p.y - ε) (m.val.y - δ))
  have hd1 := min_le_right (p.y + ε) (m.val.y + δ)
  have hd2 := min_le_left (p.y + ε) (m.val.y + δ)
  have hd := min_le_right 1 (min (p.y + ε) (m.val.y + δ))
  have ha1 := le_max_left (1 / 4 : ℝ) (p.x - ε)
  have ha2 := le_max_right (1 / 4 : ℝ) (p.x - ε)
  have hb1 := min_le_left (3 / 4 : ℝ) (p.x + ε)
  have hb2 := min_le_right (3 / 4 : ℝ) (p.x + ε)
  refine ⟨v, ?_, ?_⟩
  · change v.val ∈ basic m.val δ
    rw [basic_mid hm0.ne' hmx]
    exact ⟨by linarith, by linarith, hv0, abs_lt.2 ⟨by linarith, by linarith⟩⟩
  · change v.val ∈ basic p ε
    rw [basic_ord hp0.ne' hpx]
    exact ⟨abs_lt.2 ⟨by linarith, by linarith⟩, abs_lt.2 ⟨by linarith, by linarith⟩, hv0, hvx⟩

/-- **Continuous real functions identify the two corners**, if `A` has points on the lines
`x = 1/4` and `x = 3/4` at heights dense in `(0, 1)`, and points on the line `x = 1/2`
arbitrarily close to the axis. Write `a` and `b` for the values at the corners and `ε` for a
fifth of `|a - b|`. A point `m` on the line `x = 1/2`, low enough, has a neighbourhood on which
`f` is within `ε` of `f m`; a point `u` on the line `x = 1/4` near the height of `m` lies in the
closures of that neighbourhood and of a neighbourhood of the left corner on which `f` is within
`ε` of `a`, so `|a - f m| ≤ 2 ε`; likewise `|b - f m| ≤ 2 ε`, which is impossible. -/
theorem eq_of_continuous_corners
    (h14 : ∀ c d : ℝ, 0 ≤ c → c < d → d ≤ 1 → ∃ u ∈ A, u.x = 1 / 4 ∧ c < u.y ∧ u.y < d)
    (h34 : ∀ c d : ℝ, 0 ≤ c → c < d → d ≤ 1 → ∃ u ∈ A, u.x = 3 / 4 ∧ c < u.y ∧ u.y < d)
    (hm : ∀ η : ℝ, 0 < η → ∃ m ∈ A, m.x = 1 / 2 ∧ 0 < m.y ∧ m.y < η)
    {f : A → ℝ} (hf : Continuous f) :
    f ⟨ArensPlane.mk 0 0, hA.left_mem⟩ = f ⟨ArensPlane.mk 1 0, hA.right_mem⟩ := by
  set L : A := ⟨ArensPlane.mk 0 0, hA.left_mem⟩
  set R : A := ⟨ArensPlane.mk 1 0, hA.right_mem⟩
  by_contra hne
  set ε := |f L - f R| / 5
  have hε : 0 < ε := div_pos (abs_pos.2 (sub_ne_zero.2 hne)) (by norm_num)
  -- Neighbourhoods on which `f` is within `ε` of its value.
  have hnhds : ∀ z : A, ∃ δ > 0, ∀ q : A, q.val ∈ basic z.val δ → |f q - f z| < ε := by
    intro z
    obtain ⟨δ, hδ, h⟩ := (hasBasis_nhds_sub z).mem_iff.1
      (hf.continuousAt.preimage_mem_nhds (Metric.ball_mem_nhds (f z) hε))
    exact ⟨δ, hδ, fun q hq ↦ by simpa [Real.dist_eq] using h hq⟩
  -- A point of a closure of a set on which `f` is within `ε` of `c` has `f` within `ε` of `c`.
  have hcl : ∀ (S : Set A) (c : ℝ), (∀ q ∈ S, |f q - c| < ε) → ∀ q ∈ closure S,
      |f q - c| ≤ ε := fun S c h q hq ↦ closure_minimal (fun p hp ↦ (h p hp).le)
    (isClosed_le ((hf.sub continuous_const).abs) continuous_const) hq
  obtain ⟨δL, hδL, hL⟩ := hnhds L
  obtain ⟨δR, hδR, hR⟩ := hnhds R
  obtain ⟨m, hmA, hmx, hm0, hmδ⟩ := hm (min (min δL δR) 1)
    (lt_min (lt_min hδL hδR) one_pos)
  obtain ⟨δm, hδm, hM⟩ := hnhds ⟨m, hmA⟩
  -- The point on the line `x = 1/4`.
  obtain ⟨u, huA, hux, hu1, hu2⟩ := h14 (max 0 (m.y - δm)) (min (min δL 1) (m.y + δm))
    (le_max_left _ _) (max_lt (lt_min (lt_min hδL one_pos) (by linarith))
      (lt_min (lt_min (by linarith [min_le_left (min δL δR) 1, min_le_left δL δR])
        (by linarith [min_le_right (min δL δR) 1])) (by linarith)))
    ((min_le_left _ _).trans (min_le_right _ _))
  have hu0 : 0 < u.y := lt_of_le_of_lt (le_max_left _ _) hu1
  have hua : |f ⟨u, huA⟩ - f L| ≤ ε := hcl _ _ (fun q hq ↦ hL q hq) _
    (hA.mem_closure_basic_left ⟨u, huA⟩ hux hu0
      (hu2.trans_le ((min_le_left _ _).trans (min_le_left _ _))))
  have hum : |f ⟨u, huA⟩ - f ⟨m, hmA⟩| ≤ ε := hcl _ _ (fun q hq ↦ hM q hq) _
    (hA.mem_closure_basic_mid ⟨u, huA⟩ hu0 (by rw [hux]; norm_num) (by rw [hux])
      (by rw [hux]; norm_num) hm0.ne' hmx (abs_lt.2 ⟨by linarith [le_max_right 0 (m.y - δm)],
        by linarith [min_le_right (min δL 1) (m.y + δm)]⟩))
  -- The point on the line `x = 3/4`.
  obtain ⟨u', huA', hux', hu1', hu2'⟩ := h34 (max 0 (m.y - δm)) (min (min δR 1) (m.y + δm))
    (le_max_left _ _) (max_lt (lt_min (lt_min hδR one_pos) (by linarith))
      (lt_min (lt_min (by linarith [min_le_left (min δL δR) 1, min_le_right δL δR])
        (by linarith [min_le_right (min δL δR) 1])) (by linarith)))
    ((min_le_left _ _).trans (min_le_right _ _))
  have hu0' : 0 < u'.y := lt_of_le_of_lt (le_max_left _ _) hu1'
  have hub : |f ⟨u', huA'⟩ - f R| ≤ ε := hcl _ _ (fun q hq ↦ hR q hq) _
    (hA.mem_closure_basic_right ⟨u', huA'⟩ hux' hu0'
      (hu2'.trans_le ((min_le_left _ _).trans (min_le_left _ _))))
  have hum' : |f ⟨u', huA'⟩ - f ⟨m, hmA⟩| ≤ ε := hcl _ _ (fun q hq ↦ hM q hq) _
    (hA.mem_closure_basic_mid ⟨u', huA'⟩ hu0' (by rw [hux']; norm_num) (by rw [hux']; norm_num)
      (by rw [hux']) hm0.ne' hmx (abs_lt.2 ⟨by linarith [le_max_right 0 (m.y - δm)],
        by linarith [min_le_right (min δR 1) (m.y + δm)]⟩))
  have e1 := abs_sub_le (f L) (f ⟨u, huA⟩) (f ⟨m, hmA⟩)
  have e2 := abs_sub_le (f L) (f ⟨m, hmA⟩) (f ⟨u', huA'⟩)
  have e3 := abs_sub_le (f L) (f ⟨u', huA'⟩) (f R)
  have c1 : |f L - f ⟨u, huA⟩| = |f ⟨u, huA⟩ - f L| := abs_sub_comm _ _
  have c2 : |f ⟨m, hmA⟩ - f ⟨u', huA'⟩| = |f ⟨u', huA'⟩ - f ⟨m, hmA⟩| := abs_sub_comm _ _
  have key : |f L - f R| ≤ 4 * ε := by linarith
  have h5 : |f L - f R| = 5 * ε := by rw [show ε = |f L - f R| / 5 from rfl]; ring
  linarith

/-! ### The Urysohn property -/

omit hA in
/-- A space is Urysohn if any two distinct points have neighbourhoods with disjoint closures. -/
theorem _root_.TopologyByExample.t25Space_of_exists_closure {X : Type*} [TopologicalSpace X]
    (h : ∀ ⦃a b : X⦄, a ≠ b → ∃ U ∈ 𝓝 a, ∃ V ∈ 𝓝 b, Disjoint (closure U) (closure V)) :
    T25Space X := by
  refine ⟨fun a b hab ↦ ?_⟩
  obtain ⟨U, hU, V, hV, hUV⟩ := h hab
  exact Filter.disjoint_iff.2 ⟨_, mem_lift' hU, _, mem_lift' hV, hUV⟩

omit hA in
/-- Points of `A` at different heights have neighbourhoods with disjoint closures. -/
theorem exists_closure_disjoint_of_y_ne {z w : A} (h : z.val.y ≠ w.val.y) :
    ∃ U ∈ 𝓝 z, ∃ V ∈ 𝓝 w, Disjoint (closure U) (closure V) := by
  set r := |z.val.y - w.val.y| / 3
  have hr : 0 < r := div_pos (abs_pos.2 (sub_ne_zero.2 h)) (by norm_num)
  refine ⟨{q | |q.val.y - z.val.y| < r}, (isOpen_lt ((continuous_y_sub.sub continuous_const).abs)
    continuous_const).mem_nhds (by simpa using hr), {q | |q.val.y - w.val.y| < r},
    (isOpen_lt ((continuous_y_sub.sub continuous_const).abs) continuous_const).mem_nhds
      (by simpa using hr), disjoint_left.2 fun q hq hq' ↦ ?_⟩
  have h1 := closure_subset_band (fun p (hp : |p.val.y - z.val.y| < r) ↦ hp.le) q hq
  have h2 := closure_subset_band (fun p (hp : |p.val.y - w.val.y| < r) ↦ hp.le) q hq'
  have := abs_sub_le z.val.y q.val.y w.val.y
  rw [abs_sub_comm z.val.y q.val.y] at this
  have : |z.val.y - w.val.y| = 3 * r := by ring
  linarith

/-- The two corners have neighbourhoods with disjoint closures: `x ≤ 1/4` on the closure of a
basic neighbourhood of the left corner and `3/4 ≤ x` on that of the right one. -/
theorem exists_closure_disjoint_corners :
    ∃ U ∈ 𝓝 (⟨ArensPlane.mk 0 0, hA.left_mem⟩ : A), ∃ V ∈ 𝓝 (⟨ArensPlane.mk 1 0, hA.right_mem⟩ : A),
      Disjoint (closure U) (closure V) := by
  refine ⟨_, (hasBasis_nhds_sub _).mem_of_mem one_pos, _, (hasBasis_nhds_sub _).mem_of_mem one_pos,
    disjoint_left.2 fun q hq hq' ↦ ?_⟩
  have h1 := closure_minimal (fun p hp ↦ by
    change p.val ∈ basic (ArensPlane.mk 0 0) 1 at hp
    rw [basic_left (by simp) (by simp)] at hp
    rcases hp with hp | hp
    · change p.val.x ≤ 1 / 4; rw [hp]; norm_num
    · exact hp.1.le) hA.isClosed_x_le_quarter hq
  have h2 := closure_minimal (fun p hp ↦ by
    change p.val ∈ basic (ArensPlane.mk 1 0) 1 at hp
    rw [basic_right (by simp) (by simp; norm_num)] at hp
    rcases hp with hp | hp
    · change 3 / 4 ≤ p.val.x; rw [hp]; norm_num
    · exact hp.1.le) hA.isClosed_le_x_three_quarters hq'
  change q.val.x ≤ 1 / 4 at h1
  change 3 / 4 ≤ q.val.x at h2
  linarith

/-- **The subspace is Urysohn** if distinct points of `A` off the axis have different heights. -/
theorem t25Space (hy : ∀ z ∈ A, ∀ w ∈ A, z.y = w.y → z.y ≠ 0 → z = w) : T25Space A := by
  refine t25Space_of_exists_closure fun z w hzw ↦ ?_
  by_cases h : z.val.y = w.val.y
  · by_cases h0 : z.val.y = 0
    · have hz : z.val = ArensPlane.mk 0 0 ∨ z.val = ArensPlane.mk 1 0 := by
        rcases hA.mem z.val z.property with h' | h' | h'
        · exact .inl h'
        · exact .inr h'
        · linarith [h'.2.2.1]
      have hw : w.val = ArensPlane.mk 0 0 ∨ w.val = ArensPlane.mk 1 0 := by
        rcases hA.mem w.val w.property with h' | h' | h'
        · exact .inl h'
        · exact .inr h'
        · linarith [h'.2.2.1, h ▸ h0]
      obtain ⟨U, hU, V, hV, hUV⟩ := hA.exists_closure_disjoint_corners
      rcases hz with hz | hz <;> rcases hw with hw | hw
      · exact absurd (Subtype.ext (hz.trans hw.symm)) hzw
      · obtain rfl : z = ⟨_, hA.left_mem⟩ := Subtype.ext hz
        obtain rfl : w = ⟨_, hA.right_mem⟩ := Subtype.ext hw
        exact ⟨U, hU, V, hV, hUV⟩
      · obtain rfl : z = ⟨_, hA.right_mem⟩ := Subtype.ext hz
        obtain rfl : w = ⟨_, hA.left_mem⟩ := Subtype.ext hw
        exact ⟨V, hV, U, hU, hUV.symm⟩
      · exact absurd (Subtype.ext (hz.trans hw.symm)) hzw
    · exact absurd (Subtype.ext (hy z.val z.property w.val w.property h h0)) hzw
  · exact exists_closure_disjoint_of_y_ne h

end IsArensSet

end ArensPlane

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.ArensSquare
section _Consolidated_002

/-!
# The Arens square

In this file we define `TopologyByExample.ArensSquare`, the Arens square, as a subspace of the
Arens plane `TopologyByExample.ArensPlane`. Its points are

* the corners `(0, 0)` and `(1, 0)`;
* the points `(a, b)` of the open unit square with rational coordinates and `a ≠ 1/2`;
* the points `(1/2, r √2)` with `r` rational and `0 < r √2 < 1`.

The rational points have their Euclidean neighbourhoods; a basic neighbourhood of `(0, 0)` is the
corner together with the rational points with `x < 1/4` and `y < ε`, and similarly for `(1, 0)`
with `3/4 < x`; a basic neighbourhood of `(1/2, r √2)` is the set of points with `1/4 < x < 3/4` and
height within `ε` of `r √2`.

The space is Hausdorff, but it is not Urysohn: the closures of any neighbourhoods of the rational
points `(1/3, 1/2)` and `(2/3, 1/2)` both contain the points `(1/2, r √2)` with `r √2` near `1/2`.
Continuous real functions take the same value at the two corners. The space is countable,
second countable, semiregular and totally disconnected, has no isolated point, and is not
pseudocompact.

## Main definitions

* `TopologyByExample.arensSet`: the points of the Arens square in the Arens plane.
* `TopologyByExample.ArensSquare`: the Arens square.

## Main statements

* `TopologyByExample.ArensSquare.isArensSet`: the set satisfies the hypotheses of
  `TopologyByExample.ArensPlane.IsArensSet`.
* Instances: `Countable`, `SecondCountableTopology`, `T2Space`, `SemiregularSpace`,
  `TotallyDisconnectedSpace`.
* `TopologyByExample.ArensSquare.mid_mem_closure_inter`: the points `(1/2, r √2)` near height
  `1/2` lie in the closures of neighbourhoods of `(1/3, 1/2)` and `(2/3, 1/2)`.
* `TopologyByExample.ArensSquare.not_t25Space`: the Arens square is not Urysohn.
* `TopologyByExample.ArensSquare.eq_of_continuous`: continuous real functions agree at the corners.
* `TopologyByExample.ArensSquare.not_hasIsolatedPoint`,
  `TopologyByExample.ArensSquare.not_pseudocompactSpace`.

## Tags

Arens square, Urysohn space, T₂½, semiregular, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

open ArensPlane

/-- The points of the Arens square in the Arens plane: the two corners, the rational points of the
open unit square off the line `x = 1/2`, and the points `(1/2, r √2)` with `r` rational and
`0 < r √2 < 1`. -/
def arensSet : Set ArensPlane :=
  {z | z = ArensPlane.mk 0 0 ∨ z = ArensPlane.mk 1 0 ∨
    (∃ a b : ℚ, z = ArensPlane.mk a b ∧ 0 < (a : ℝ) ∧ (a : ℝ) < 1 ∧ 0 < (b : ℝ) ∧ (b : ℝ) < 1 ∧
      (a : ℝ) ≠ 1 / 2) ∨
    ∃ r : ℚ, z = ArensPlane.mk (1 / 2) (r * √2) ∧ 0 < r * √2 ∧ r * √2 < 1}

/-- The Arens square. -/
def ArensSquare : Type := ↥arensSet

namespace ArensSquare

/-- The Arens square carries the subspace topology of the Arens plane. -/
instance : TopologicalSpace ArensSquare := inferInstanceAs (TopologicalSpace arensSet)

/-- The set of points of the Arens square is countable. -/
theorem countable_arensSet : arensSet.Countable := by
  refine (((countable_singleton (ArensPlane.mk 0 0)).union
    (countable_singleton (ArensPlane.mk 1 0))).union
    ((countable_range fun p : ℚ × ℚ ↦ ArensPlane.mk p.1 p.2).union
      (countable_range fun r : ℚ ↦ ArensPlane.mk (1 / 2) (r * √2)))).mono ?_
  rintro z (h | h | ⟨a, b, h, -⟩ | ⟨r, h, -⟩)
  · exact .inl (.inl h)
  · exact .inl (.inr h)
  · exact .inr (.inl ⟨(a, b), h.symm⟩)
  · exact .inr (.inr ⟨r, h.symm⟩)

/-- A rational multiple `r √2` is never a rational number other than `0`. -/
theorem ratCast_ne_mul_sqrt_two {b r : ℚ} (h : 0 < r * √2) : (b : ℝ) ≠ r * √2 := by
  have hr : r ≠ 0 := by rintro rfl; simp at h
  exact fun hb ↦ (irrational_sqrt_two.ratCast_mul hr).ne_rat b hb.symm

/-- **The Arens square satisfies the hypotheses on subspaces of the Arens plane**: its rational
points are dense, and no rational height is a rational multiple of `√2`. -/
theorem isArensSet : ArensPlane.IsArensSet arensSet where
  left_mem := .inl rfl
  right_mem := .inr (.inl rfl)
  mem := by
    rintro z (h | h | ⟨a, b, rfl, h1, h2, h3, h4, -⟩ | ⟨r, rfl, h1, h2⟩)
    · exact .inl h
    · exact .inr (.inl h)
    · exact .inr (.inr ⟨h1, h2, h3, h4⟩)
    · exact .inr (.inr ⟨by norm_num, by norm_num, h1, h2⟩)
  dense := by
    intro a b c d ha hab hb hc hcd hd
    obtain ⟨q₁, hq₁a, hq₁b⟩ := exists_rat_btwn hab
    obtain ⟨q₂, hq₂a, hq₂b⟩ := exists_rat_btwn hq₁b
    obtain ⟨r, hrc, hrd⟩ := exists_rat_btwn hcd
    obtain ⟨q, hqa, hqb, hq⟩ : ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ (q : ℝ) ≠ 1 / 2 := by
      by_cases h : (q₁ : ℝ) = 1 / 2
      · exact ⟨q₂, hq₁a.trans hq₂a, hq₂b, by linarith⟩
      · exact ⟨q₁, hq₁a, hq₁b, h⟩
    exact ⟨ArensPlane.mk q r, .inr (.inr (.inl ⟨q, r, rfl, by linarith, by linarith, by linarith,
      by linarith, hq⟩)), hqa, hqb, hrc, hrd, hq⟩
  y_ne := by
    rintro z hz w (h | h | ⟨a, b, rfl, -, -, -, -, hab⟩ | ⟨r, rfl, hr, -⟩) hzx hwx
    · simp [h] at hwx
    · norm_num [h] at hwx
    · exact absurd hwx hab
    rcases hz with h | h | ⟨a, b, rfl, -, -, -, -, -⟩ | ⟨r', rfl, -, -⟩
    · simp only [h, y_mk]; exact hr.ne
    · simp only [h, y_mk]; exact hr.ne
    · exact ratCast_ne_mul_sqrt_two hr
    · exact absurd rfl hzx

/-- The Arens square is countable. -/
instance : Countable ArensSquare := countable_arensSet.to_subtype

/-- The Arens square is first countable, as a subspace of the first countable Arens plane. -/
instance : FirstCountableTopology ArensSquare :=
  inferInstanceAs (FirstCountableTopology arensSet)

/-- **The Arens square is second countable**: it is countable and first countable. -/
instance : SecondCountableTopology ArensSquare := inferInstance

/-- **The Arens square is Hausdorff.** -/
instance : T2Space ArensSquare := isArensSet.t2Space

/-- **The Arens square is semiregular.** -/
instance instSemiregularSpace : SemiregularSpace ArensSquare := isArensSet.semiregularSpace

/-- **The Arens square is totally disconnected.** -/
instance instTotallyDisconnectedSpace : TotallyDisconnectedSpace ArensSquare :=
  isArensSet.totallyDisconnectedSpace countable_arensSet

/-- **The Arens square has no isolated point.** -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint ArensSquare := isArensSet.not_hasIsolatedPoint

/-- **The Arens square is not pseudocompact.** -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace ArensSquare :=
  isArensSet.not_pseudocompactSpace countable_arensSet

/-- The rational point `(1/3, 1/2)`. -/
noncomputable def p₁ : ArensSquare :=
  ⟨ArensPlane.mk (1 / 3) (1 / 2), .inr (.inr (.inl ⟨1 / 3, 1 / 2, by push_cast; rfl,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩))⟩

/-- The rational point `(2/3, 1/2)`. -/
noncomputable def p₂ : ArensSquare :=
  ⟨ArensPlane.mk (2 / 3) (1 / 2), .inr (.inr (.inl ⟨2 / 3, 1 / 2, by push_cast; rfl,
    by norm_num, by norm_num, by norm_num, by norm_num, by norm_num⟩))⟩

/-- Every neighbourhood of `(1/3, 1/2)` or of `(2/3, 1/2)` contains a basic neighbourhood of radius
at most `1/8`. -/
theorem exists_basic_subset_of_mem_nhds {p : ArensSquare} {s : Set ArensSquare} (hs : s ∈ 𝓝 p) :
    ∃ ε > 0, ε ≤ 1 / 8 ∧ ((↑) : arensSet → ArensPlane) ⁻¹' basic p.val ε ⊆ s := by
  obtain ⟨ε, hε, h⟩ := (IsArensSet.hasBasis_nhds_sub (A := arensSet) p).mem_iff.1 hs
  exact ⟨min ε (1 / 8), lt_min hε (by norm_num), min_le_right _ _,
    (preimage_mono (basic_mono _ (min_le_left _ _))).trans h⟩

/-- **The closures of any neighbourhoods of `(1/3, 1/2)` and `(2/3, 1/2)` meet**: for small `ε`,
the points `(1/2, r √2)` with `|r √2 - 1/2| < ε` lie in the closures of the basic neighbourhoods
of radius `ε` of both. -/
theorem closure_inter_closure_nonempty {s t : Set ArensSquare} (hs : s ∈ 𝓝 p₁) (ht : t ∈ 𝓝 p₂) :
    (closure s ∩ closure t).Nonempty := by
  obtain ⟨ε, hε, hε8, hεs⟩ := exists_basic_subset_of_mem_nhds hs
  obtain ⟨δ, hδ, hδ8, hδt⟩ := exists_basic_subset_of_mem_nhds ht
  set η := min ε δ
  have hη : 0 < η := lt_min hε hδ
  have hη8 : η ≤ 1 / 8 := (min_le_left _ _).trans hε8
  have hs2 : (0 : ℝ) < √2 := by positivity
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (div_lt_div_of_pos_right
    (show (1 / 2 : ℝ) - η < 1 / 2 + η by linarith) hs2)
  rw [div_lt_iff₀ hs2] at hr1
  rw [lt_div_iff₀ hs2] at hr2
  have hm : ArensPlane.mk (1 / 2) (r * √2) ∈ arensSet :=
    .inr (.inr (.inr ⟨r, rfl, by linarith, by linarith⟩))
  set m : ArensSquare := ⟨_, hm⟩
  have hmy : |m.val.y - 1 / 2| < η := abs_lt.2 ⟨by simp [m]; linarith, by simp [m]; linarith⟩
  refine ⟨m, closure_mono hεs ?_, closure_mono hδt ?_⟩
  · exact isArensSet.mid_mem_closure_basic_ord m rfl
      (show (0 : ℝ) < r * √2 by linarith) (show (r : ℝ) * √2 < 1 by linarith)
      (p := ArensPlane.mk (1 / 3) (1 / 2)) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by simpa using hmy.trans_le (min_le_left _ _))
  · exact isArensSet.mid_mem_closure_basic_ord m rfl
      (show (0 : ℝ) < r * √2 by linarith) (show (r : ℝ) * √2 < 1 by linarith)
      (p := ArensPlane.mk (2 / 3) (1 / 2)) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num) (by simpa using hmy.trans_le (min_le_right _ _))

/-- **The Arens square is not Urysohn**: the points `(1/3, 1/2)` and `(2/3, 1/2)` have no
neighbourhoods with disjoint closures. -/
theorem not_t25Space : ¬T25Space ArensSquare := fun _ ↦ by
  have hne : p₁ ≠ p₂ := fun h ↦ by
    have := congrArg (fun p : ArensSquare ↦ p.val.x) h
    simp [p₁, p₂] at this
    norm_num at this
  obtain ⟨s, hs, t, ht, hst⟩ := exists_nhds_disjoint_closure hne
  exact (closure_inter_closure_nonempty hs ht).ne_empty hst.inter_eq

/-- **Continuous real functions on the Arens square take the same value at the two corners.** -/
theorem eq_of_continuous {f : ArensSquare → ℝ} (hf : Continuous f) :
    f ⟨ArensPlane.mk 0 0, isArensSet.left_mem⟩ = f ⟨ArensPlane.mk 1 0, isArensSet.right_mem⟩ := by
  refine isArensSet.eq_of_continuous_corners ?_ ?_ ?_ hf
  · intro c d hc hcd hd
    obtain ⟨r, hrc, hrd⟩ := exists_rat_btwn hcd
    exact ⟨ArensPlane.mk (1 / 4) r, .inr (.inr (.inl ⟨1 / 4, r, by push_cast; rfl, by norm_num,
      by norm_num, by linarith, by linarith, by norm_num⟩)), rfl, hrc, hrd⟩
  · intro c d hc hcd hd
    obtain ⟨r, hrc, hrd⟩ := exists_rat_btwn hcd
    exact ⟨ArensPlane.mk (3 / 4) r, .inr (.inr (.inl ⟨3 / 4, r, by push_cast; rfl, by norm_num,
      by norm_num, by linarith, by linarith, by norm_num⟩)), rfl, hrc, hrd⟩
  · intro η hη
    have hs2 : (0 : ℝ) < √2 := by positivity
    obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (div_pos (lt_min hη one_pos) hs2)
    rw [lt_div_iff₀ hs2] at hr2
    have hr0 : 0 < (r : ℝ) * √2 := mul_pos hr1 hs2
    exact ⟨_, .inr (.inr (.inr ⟨r, rfl, hr0, by linarith [min_le_right η 1]⟩)), rfl, hr0,
      show (r : ℝ) * √2 < η by linarith [min_le_left η 1]⟩

end ArensSquare

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.ArrowPointRealLine
section _Consolidated_003

/-!
# The arrow-point real line

The arrow-point real line adjoins two points `c⁺` and `c⁻` to each real number `c ∈ ℝ`, equipped
with the topology generated by the sets
`K_{a, b} = {a⁺} ∪ E((a, b)) ∪ {b⁻}` for `a < b`, where `E(S)` denotes the full preimage of
`S ⊆ ℝ` under the natural projection to `ℝ`.

Each basic open set `K_{a, b}` is compact, so the space has a compact open basis. The projection
onto `ℝ` is an unbounded continuous retraction that is homotopic to the identity, making the space
contractible and not pseudocompact. It is `T₀` without isolated points, and not `T₁`.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace
open scoped unitInterval

namespace TopologyByExample.ArrowPointRealLine

/-- The points of the arrow-point real line: each real number `x`, together with a right-arrow
point `plus x` and a left-arrow point `minus x`. -/
inductive Space where
  /-- A real point `x`. -/
  | real (x : ℝ)
  /-- The right-arrow point `x⁺`. -/
  | plus (x : ℝ)
  /-- The left-arrow point `x⁻`. -/
  | minus (x : ℝ)

instance : Nonempty Space := ⟨.real 0⟩

instance : Nontrivial Space := ⟨⟨.real 0, .plus 0, fun h ↦ by cases h⟩⟩

/-- The projection from the arrow-point real line onto `ℝ`. -/
def proj : Space → ℝ
  | .real x => x
  | .plus x => x
  | .minus x => x

@[simp] theorem proj_real (x : ℝ) : proj (.real x) = x := rfl
@[simp] theorem proj_plus (x : ℝ) : proj (.plus x) = x := rfl
@[simp] theorem proj_minus (x : ℝ) : proj (.minus x) = x := rfl

/-- The basic open set `K_{a, b} = {a⁺} ∪ proj⁻¹((a, b)) ∪ {b⁻}` for `a < b` (and empty when
`b ≤ a`). -/
def basicSet (a b : ℝ) : Set Space :=
  {z | match z with
    | .real x => a < x ∧ x < b
    | .plus x => a ≤ x ∧ x < b
    | .minus x => a < x ∧ x ≤ b}

@[simp] theorem mem_basicSet_real {a b x : ℝ} :
    Space.real x ∈ basicSet a b ↔ a < x ∧ x < b := Iff.rfl

@[simp] theorem mem_basicSet_plus {a b x : ℝ} :
    Space.plus x ∈ basicSet a b ↔ a ≤ x ∧ x < b := Iff.rfl

@[simp] theorem mem_basicSet_minus {a b x : ℝ} :
    Space.minus x ∈ basicSet a b ↔ a < x ∧ x ≤ b := Iff.rfl

theorem mem_basicSet_of_Ioo {a b : ℝ} {z : Space} (ha : a < proj z) (hb : proj z < b) :
    z ∈ basicSet a b := by
  cases z with
  | real x => exact ⟨ha, hb⟩
  | plus x => exact ⟨ha.le, hb⟩
  | minus x => exact ⟨ha, hb.le⟩

theorem proj_mem_Icc_of_mem_basicSet {a b : ℝ} {z : Space} (hz : z ∈ basicSet a b) :
    a ≤ proj z ∧ proj z ≤ b := by
  cases z with
  | real x => exact ⟨hz.1.le, hz.2.le⟩
  | plus x => exact ⟨hz.1, hz.2.le⟩
  | minus x => exact ⟨hz.1.le, hz.2⟩

theorem basicSet_eq_empty_of_le {a b : ℝ} (h : b ≤ a) : basicSet a b = ∅ := by
  ext z
  simp only [mem_empty_iff_false, iff_false]
  cases z with
  | real x => rintro ⟨h1, h2⟩; linarith
  | plus x => rintro ⟨h1, h2⟩; linarith
  | minus x => rintro ⟨h1, h2⟩; linarith

theorem basicSet_inter (a b c d : ℝ) :
    basicSet a b ∩ basicSet c d = basicSet (max a c) (min b d) := by
  ext z
  cases z with
  | real x =>
    simp only [mem_inter_iff, mem_basicSet_real, max_lt_iff, lt_min_iff]
    tauto
  | plus x =>
    simp only [mem_inter_iff, mem_basicSet_plus, max_le_iff, lt_min_iff]
    tauto
  | minus x =>
    simp only [mem_inter_iff, mem_basicSet_minus, max_lt_iff, le_min_iff]
    tauto

/-- The family of all `basicSet a b`. -/
def basicSets : Set (Set Space) :=
  {s | ∃ a b : ℝ, s = basicSet a b}

instance : TopologicalSpace Space :=
  TopologicalSpace.generateFrom basicSets

theorem isOpen_basicSet (a b : ℝ) : IsOpen (basicSet a b) :=
  TopologicalSpace.isOpen_generateFrom_of_mem ⟨a, b, rfl⟩

/-- The family `basicSets` is a topological basis for `Space`. -/
theorem isTopologicalBasis_basicSets : IsTopologicalBasis basicSets := by
  refine ⟨?_, ?_, rfl⟩
  · rintro _ ⟨a, b, rfl⟩ _ ⟨c, d, rfl⟩ z ⟨hz1, hz2⟩
    refine ⟨basicSet (max a c) (min b d), ⟨max a c, min b d, rfl⟩, ?_, ?_⟩
    · rw [← basicSet_inter]; exact ⟨hz1, hz2⟩
    · rw [← basicSet_inter]
  · ext z
    simp only [mem_sUnion, mem_univ, iff_true]
    exact ⟨basicSet (proj z - 1) (proj z + 1), ⟨proj z - 1, proj z + 1, rfl⟩,
      mem_basicSet_of_Ioo (by linarith) (by linarith)⟩

theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ z ∈ U, ∃ a b : ℝ, z ∈ basicSet a b ∧ basicSet a b ⊆ U := by
  rw [isTopologicalBasis_basicSets.isOpen_iff]
  constructor
  · intro h z hz
    obtain ⟨s, ⟨a, b, rfl⟩, hzs, hsU⟩ := h z hz
    exact ⟨a, b, hzs, hsU⟩
  · intro h z hz
    obtain ⟨a, b, hzb, hbU⟩ := h z hz
    exact ⟨basicSet a b, ⟨a, b, rfl⟩, hzb, hbU⟩

/-- Every basic open set `basicSet a b` is compact. -/
theorem isCompact_basicSet (a b : ℝ) : IsCompact (basicSet a b) := by
  by_cases hab : b ≤ a
  · rw [basicSet_eq_empty_of_le hab]
    exact isCompact_empty
  push Not at hab
  rw [isCompact_iff_finite_subcover]
  intro ι U hUo hUcov
  have hplus_mem : Space.plus a ∈ ⋃ i, U i := hUcov ⟨le_rfl, hab⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.mp hplus_mem
  obtain ⟨a₀, b₀, hplus_b₀, hb₀_sub⟩ := isOpen_iff.mp (hUo i₀) _ hi₀
  have hminus_mem : Space.minus b ∈ ⋃ i, U i := hUcov ⟨hab, le_rfl⟩
  obtain ⟨i₁, hi₁⟩ := mem_iUnion.mp hminus_mem
  obtain ⟨a₁, b₁, hminus_b₁, hb₁_sub⟩ := isOpen_iff.mp (hUo i₁) _ hi₁
  have hb₀_gt : a < b₀ := hplus_b₀.2
  have ha₁_lt : a₁ < b := hminus_b₁.1
  let ε : ℝ := min ((b - a) / 3) (min (b₀ - a) (b - a₁)) / 2
  have hε_pos : 0 < ε := by
    have h1 : 0 < (b - a) / 3 := by linarith
    have h2 : 0 < b₀ - a := by linarith
    have h3 : 0 < b - a₁ := by linarith
    positivity
  have hε_ba : ε ≤ (b - a) / 6 := by
    have : min ((b - a) / 3) (min (b₀ - a) (b - a₁)) ≤ (b - a) / 3 := min_le_left _ _
    dsimp only [ε]; linarith
  have hε_b₀ : a + ε < b₀ := by
    have h1 : min ((b - a) / 3) (min (b₀ - a) (b - a₁)) ≤ min (b₀ - a) (b - a₁) := min_le_right _ _
    have h2 : min (b₀ - a) (b - a₁) ≤ b₀ - a := min_le_left _ _
    have h3 : 0 < b₀ - a := by linarith
    dsimp only [ε]; linarith
  have hε_a₁ : a₁ < b - ε := by
    have h1 : min ((b - a) / 3) (min (b₀ - a) (b - a₁)) ≤ min (b₀ - a) (b - a₁) := min_le_right _ _
    have h2 : min (b₀ - a) (b - a₁) ≤ b - a₁ := min_le_right _ _
    have h3 : 0 < b - a₁ := by linarith
    dsimp only [ε]; linarith
  let W : ι → Set ℝ := fun i ↦ {x : ℝ | ∃ u v : ℝ, u < x ∧ x < v ∧ basicSet u v ⊆ U i}
  have hWo : ∀ i, IsOpen (W i) := by
    intro i
    rw [Metric.isOpen_iff]
    rintro x ⟨u, v, hux, hxv, huv⟩
    refine ⟨min (x - u) (v - x), lt_min (by linarith) (by linarith), fun y hy ↦ ?_⟩
    rw [Metric.mem_ball, Real.dist_eq, abs_lt] at hy
    have h1 : min (x - u) (v - x) ≤ x - u := min_le_left _ _
    have h2 : min (x - u) (v - x) ≤ v - x := min_le_right _ _
    exact ⟨u, v, by linarith, by linarith, huv⟩
  have hWcov : Icc (a + ε) (b - ε) ⊆ ⋃ i, W i := by
    intro x hx
    have hreal : Space.real x ∈ basicSet a b := ⟨by linarith [hx.1], by linarith [hx.2]⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp (hUcov hreal)
    obtain ⟨u, v, huv_mem, huv_sub⟩ := isOpen_iff.mp (hUo i) _ hi
    exact mem_iUnion.mpr ⟨i, u, v, huv_mem.1, huv_mem.2, huv_sub⟩
  obtain ⟨t, ht⟩ := isCompact_Icc.elim_finite_subcover W hWo hWcov
  classical
  refine ⟨insert i₀ (insert i₁ t), fun z hz ↦ ?_⟩
  by_cases hleft : proj z < a + ε
  · refine mem_iUnion₂.mpr ⟨i₀, Finset.mem_insert_self _ _, hb₀_sub ?_⟩
    cases z with
    | real x => exact ⟨lt_of_le_of_lt hplus_b₀.1 hz.1, lt_trans hleft hε_b₀⟩
    | plus x => exact ⟨le_trans hplus_b₀.1 hz.1, lt_trans hleft hε_b₀⟩
    | minus x => exact ⟨lt_of_le_of_lt hplus_b₀.1 hz.1, (lt_trans hleft hε_b₀).le⟩
  · by_cases hright : b - ε < proj z
    · refine mem_iUnion₂.mpr ⟨i₁, Finset.mem_insert_of_mem (Finset.mem_insert_self _ _), hb₁_sub ?_⟩
      cases z with
      | real x => exact ⟨lt_trans hε_a₁ hright, lt_of_lt_of_le hz.2 hminus_b₁.2⟩
      | plus x => exact ⟨(lt_trans hε_a₁ hright).le, lt_of_lt_of_le hz.2 hminus_b₁.2⟩
      | minus x => exact ⟨lt_trans hε_a₁ hright, le_trans hz.2 hminus_b₁.2⟩
    · push Not at hleft hright
      obtain ⟨i, hi_t, u, v, hux, hxv, huv_sub⟩ := mem_iUnion₂.mp (ht ⟨hleft, hright⟩)
      exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_of_mem (Finset.mem_insert_of_mem hi_t),
        huv_sub (mem_basicSet_of_Ioo hux hxv)⟩

/-- The arrow-point real line has a basis of compact open sets. -/
theorem prespectralSpace : PrespectralSpace Space where
  isTopologicalBasis := by
    have hsub : basicSets ⊆ {U : Set Space | IsOpen U ∧ IsCompact U} := by
      rintro _ ⟨a, b, rfl⟩
      exact ⟨isOpen_basicSet a b, isCompact_basicSet a b⟩
    refine ⟨?_, ?_, ?_⟩
    · rintro U ⟨hUo, -⟩ V ⟨hVo, -⟩ z ⟨hzU, hzV⟩
      obtain ⟨a, b, hzb, hbsub⟩ := isOpen_iff.mp (hUo.inter hVo) z ⟨hzU, hzV⟩
      exact ⟨basicSet a b, ⟨isOpen_basicSet a b, isCompact_basicSet a b⟩, hzb, hbsub⟩
    · rw [eq_univ_iff_forall]
      intro z
      exact mem_sUnion.mpr ⟨basicSet (proj z - 1) (proj z + 1),
        ⟨isOpen_basicSet _ _, isCompact_basicSet _ _⟩,
        mem_basicSet_of_Ioo (by linarith) (by linarith)⟩
    · apply le_antisymm
      · exact le_generateFrom fun _ h ↦ h.1
      · exact isTopologicalBasis_basicSets.eq_generateFrom ▸
          TopologicalSpace.generateFrom_anti hsub

/-- The projection `proj : Space → ℝ` is continuous. -/
theorem continuous_proj : Continuous proj := by
  rw [continuous_def]
  intro U hUo
  rw [isOpen_iff]
  intro z hz
  obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hUo (proj z) hz
  refine ⟨proj z - δ / 2, proj z + δ / 2, mem_basicSet_of_Ioo (by linarith) (by linarith), ?_⟩
  intro w hw
  have ⟨h1, h2⟩ := proj_mem_Icc_of_mem_basicSet hw
  apply hball
  rw [Metric.mem_ball, Real.dist_eq, abs_lt]
  constructor <;> linarith

/-- The inclusion `Space.real : ℝ → Space` is continuous. -/
theorem continuous_real : Continuous Space.real := by
  rw [continuous_generateFrom_iff]
  rintro _ ⟨a, b, rfl⟩
  change IsOpen {x : ℝ | a < x ∧ x < b}
  exact isOpen_Ioo

/-- The homotopy contracting `Space` onto its real subspace `ℝ`. -/
noncomputable def retractHomotopy : ContinuousMap.Homotopy (ContinuousMap.id Space)
    ⟨Space.real ∘ proj, continuous_real.comp continuous_proj⟩ where
  toFun p := if p.1 = 1 then Space.real (proj p.2) else p.2
  continuous_toFun := by
    rw [continuous_generateFrom_iff]
    rintro _ ⟨a, b, rfl⟩
    have hpre : (fun p : I × Space ↦ if p.1 = 1 then Space.real (proj p.2) else p.2) ⁻¹'
        basicSet a b =
        (Iio (1 : I) ×ˢ basicSet a b) ∪ (univ ×ˢ (proj ⁻¹' Ioo a b)) := by
      ext ⟨t, z⟩
      simp only [mem_preimage, mem_union, mem_prod, mem_Iio, mem_univ, true_and, mem_Ioo]
      by_cases ht : t = 1
      · simp [ht]
      · have hlt : t < 1 := lt_of_le_of_ne t.property.2 ht
        simp only [ht, ↓reduceIte, hlt, true_and]
        exact ⟨Or.inl, fun h ↦ h.elim id fun ⟨h1, h2⟩ ↦ mem_basicSet_of_Ioo h1 h2⟩
    rw [hpre]
    exact (isOpen_Iio.prod (isOpen_basicSet a b)).union
      (isOpen_univ.prod (isOpen_Ioo.preimage continuous_proj))
  map_zero_left z := by
    have : (0 : I) ≠ 1 := zero_ne_one
    simp [this]
  map_one_left z := by simp

/-- The arrow-point real line is homotopy equivalent to `ℝ`. -/
noncomputable def homotopyEquivReal : ContinuousMap.HomotopyEquiv Space ℝ where
  toFun := ⟨proj, continuous_proj⟩
  invFun := ⟨Space.real, continuous_real⟩
  left_inv := ⟨retractHomotopy.symm⟩
  right_inv := ContinuousMap.Homotopic.refl _

/-- The arrow-point real line is contractible. -/
theorem contractibleSpace : ContractibleSpace Space :=
  homotopyEquivReal.contractibleSpace

/-- The arrow-point real line is not pseudocompact, since `proj` is unbounded. -/
theorem not_pseudocompactSpace : ¬ PseudocompactSpace Space := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range ⟨proj, continuous_proj⟩
  have hle : M + 1 ≤ M := hM ⟨Space.real (M + 1), rfl⟩
  linarith

/-- The arrow-point real line is `T₀`. -/
theorem t0Space : T0Space Space := by
  rw [t0Space_iff_inseparable]
  intro z₁ z₂ h
  have hproj : proj z₁ = proj z₂ := by
    by_contra hne
    let ε : ℝ := |proj z₁ - proj z₂| / 2
    have hpos : 0 < |proj z₁ - proj z₂| := abs_pos.mpr (sub_ne_zero.mpr hne)
    have hε : 0 < ε := by dsimp only [ε]; linarith
    have hmem₁ : z₁ ∈ basicSet (proj z₁ - ε) (proj z₁ + ε) :=
      mem_basicSet_of_Ioo (by linarith) (by linarith)
    have hmem₂ : z₂ ∈ basicSet (proj z₁ - ε) (proj z₁ + ε) :=
      (h.mem_open_iff (isOpen_basicSet _ _)).mp hmem₁
    have ⟨h1, h2⟩ := proj_mem_Icc_of_mem_basicSet hmem₂
    have habs : |proj z₁ - proj z₂| ≤ ε := by
      rw [abs_le]
      constructor <;> linarith
    dsimp only [ε] at habs
    linarith
  cases z₁ with
  | real x =>
    cases z₂ with
    | real y => exact congrArg Space.real hproj
    | plus y =>
      have hxy : x = y := hproj
      rw [hxy] at h
      have hmem : Space.real y ∈ basicSet y (y + 1) :=
        (h.mem_open_iff (isOpen_basicSet y (y + 1))).mpr ⟨le_rfl, by linarith⟩
      exact absurd hmem.1 (lt_irrefl y)
    | minus y =>
      have hxy : x = y := hproj
      rw [hxy] at h
      have hmem : Space.real y ∈ basicSet (y - 1) y :=
        (h.mem_open_iff (isOpen_basicSet (y - 1) y)).mpr ⟨by linarith, le_rfl⟩
      exact absurd hmem.2 (lt_irrefl y)
  | plus x =>
    cases z₂ with
    | real y =>
      have hxy : x = y := hproj
      rw [hxy] at h
      have hmem : Space.real y ∈ basicSet y (y + 1) :=
        (h.mem_open_iff (isOpen_basicSet y (y + 1))).mp ⟨le_rfl, by linarith⟩
      exact absurd hmem.1 (lt_irrefl y)
    | plus y => exact congrArg Space.plus hproj
    | minus y =>
      have hxy : x = y := hproj
      rw [hxy] at h
      have hmem : Space.minus y ∈ basicSet y (y + 1) :=
        (h.mem_open_iff (isOpen_basicSet y (y + 1))).mp ⟨le_rfl, by linarith⟩
      exact absurd hmem.1 (lt_irrefl y)
  | minus x =>
    cases z₂ with
    | real y =>
      have hxy : x = y := hproj
      rw [hxy] at h
      have hmem : Space.real y ∈ basicSet (y - 1) y :=
        (h.mem_open_iff (isOpen_basicSet (y - 1) y)).mp ⟨by linarith, le_rfl⟩
      exact absurd hmem.2 (lt_irrefl y)
    | plus y =>
      have hxy : x = y := hproj
      rw [hxy] at h
      have hmem : Space.plus y ∈ basicSet (y - 1) y :=
        (h.mem_open_iff (isOpen_basicSet (y - 1) y)).mp ⟨by linarith, le_rfl⟩
      exact absurd hmem.2 (lt_irrefl y)
    | minus y => exact congrArg Space.minus hproj

/-- The arrow-point real line is not `T₁`: every open neighbourhood of `real 0` contains
`plus 0`. -/
theorem not_t1Space : ¬ T1Space Space := by
  intro h
  have hopen : IsOpen ({Space.plus 0}ᶜ : Set Space) := (isClosed_singleton).isOpen_compl
  have hmem : Space.real 0 ∈ ({Space.plus 0}ᶜ : Set Space) := by simp
  obtain ⟨a, b, hzb, hbsub⟩ := isOpen_iff.mp hopen _ hmem
  exact hbsub (show Space.plus 0 ∈ basicSet a b from ⟨hzb.1.le, hzb.2⟩) rfl

/-- The arrow-point real line has no isolated points. -/
theorem not_hasIsolatedPoint : ¬ HasIsolatedPoint Space := by
  rintro ⟨z, hzo⟩
  obtain ⟨a, b, hzb, hbsub⟩ := isOpen_iff.mp hzo z (mem_singleton z)
  have hab : a < b := by
    cases z with
    | real x => linarith [hzb.1, hzb.2]
    | plus x => linarith [hzb.1, hzb.2]
    | minus x => linarith [hzb.1, hzb.2]
  let m : ℝ := (a + b) / 2
  have hreal : Space.real m ∈ basicSet a b :=
    ⟨by dsimp only [m]; linarith, by dsimp only [m]; linarith⟩
  have hplus : Space.plus m ∈ basicSet a b :=
    ⟨by dsimp only [m]; linarith, by dsimp only [m]; linarith⟩
  have h1 : Space.real m = z := hbsub hreal
  have h2 : Space.plus m = z := hbsub hplus
  have : Space.real m = Space.plus m := h1.trans h2.symm
  cases this

end TopologyByExample.ArrowPointRealLine

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.BennettLutzerMooreSpace
section _Consolidated_004

/-!
# The Bennett–Lutzer Čech-complete non-Scott-domain-representable Moore space

We formalize the space `Z` of H. Bennett and D. Lutzer (2008), constructed to refute K. Martin's
conjecture that a Moore space is Scott-domain representable if and only if it is Čech-complete.

## Construction

Let `Cantor := ℕ → Bool`. The carrier `Space` is the disjoint union of:
- `limit y` for `y : Cantor`, and
- `iso k d S` for `k : ℕ`, `d : Fin k → Bool`, and `S : Finset Cantor` with `S.Nonempty`.

Each `iso k d S` is isolated, and a basic clopen neighborhood of `limit y` is
`basicNbhd y m := {limit y} ∪ {iso k d S | m ≤ k ∧ (∀ i : Fin k, d i = y i.val) ∧ y ∈ S}`.

## Main results

- `t35Space`, `regularSpace`, `t1Space`: `Space` is zero-dimensional `T₁`, hence Tychonoff.
- `devCover_isDevelopment`: the covers `devCover m` form a development, so `Space` is a Moore
  space.
- `isGDelta_range_stoneCechUnit`: `Space` is a `G_δ` subset of `StoneCech Space` (Čech-complete).
- `not_cocompact_base`: `Space` admits no open neighborhood assignment `y ↦ (B_y, C_y)` with
  `y ∈ B_y ⊆ C_y ⊆ basicNbhd y 0` whose family `{C_y}` satisfies the finite intersection property
  compactness principle, which rules out Scott-domain representability.

## References

* H. Bennett, D. Lutzer, *Scott-representability of some spaces of Tall and Miškin*,
  Applied General Topology 9(2) (2008), 281–292, Lemma 2.3, Corollary 2.4, §3(d).
* H. Bennett, D. Lutzer, G. M. Reed, *Domain representability and the Choquet game in Moore
  and BCO-spaces*, Topology Appl. 155 (2008), 445–458.

This file was written by Gemini (Google's AI model) working under the direction of David R. MacIver,
who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.BennettLutzerMooreSpace

/-- Points of the Cantor cube `2^ω`. -/
abbrev Cantor : Type := ℕ → Bool

/-- Carrier of the Bennett–Lutzer Moore space: limit points `limit y` (`y ∈ 2^ω`) together with
isolated points `iso k d S` indexed by a length `k : ℕ`, a finite binary prefix `d : Fin k → Bool`,
and a nonempty finite subset `S ⊆ 2^ω`. -/
inductive Space : Type
  | limit (y : Cantor) : Space
  | iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) : Space

/-- Basic clopen neighborhood of `limit y` at level `m`. -/
def basicNbhd (y : Cantor) (m : ℕ) : Set Space :=
  {z | z = Space.limit y ∨ ∃ k d S, z = Space.iso k d S ∧ m ≤ k ∧
    (∀ i : Fin k, d i = y i.val) ∧ y ∈ S}

theorem limit_mem_basicNbhd (y : Cantor) (m : ℕ) : Space.limit y ∈ basicNbhd y m :=
  Or.inl rfl

theorem basicNbhd_anti (y : Cantor) {m n : ℕ} (h : m ≤ n) :
    basicNbhd y n ⊆ basicNbhd y m := by
  rintro z (rfl | ⟨k, d, S, rfl, hk, hd, hS⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨k, d, S, rfl, h.trans hk, hd, hS⟩

/-- Topology on `Space`: a set `U` is open iff every `limit y ∈ U` has some `basicNbhd y m ⊆ U`. -/
instance instTopologicalSpace : TopologicalSpace Space where
  IsOpen U := ∀ y : Cantor, Space.limit y ∈ U → ∃ m : ℕ, basicNbhd y m ⊆ U
  isOpen_univ _ _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV y hy := by
    obtain ⟨m₁, hm₁⟩ := hU y hy.1
    obtain ⟨m₂, hm₂⟩ := hV y hy.2
    exact ⟨max m₁ m₂, fun z hz =>
      ⟨hm₁ (basicNbhd_anti y (le_max_left m₁ m₂) hz),
       hm₂ (basicNbhd_anti y (le_max_right m₁ m₂) hz)⟩⟩
  isOpen_sUnion 𝒮 h𝒮 y hy := by
    obtain ⟨U, hU, hyU⟩ := hy
    obtain ⟨m, hm⟩ := h𝒮 U hU y hyU
    exact ⟨m, hm.trans (subset_sUnion_of_mem hU)⟩

theorem isOpen_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    IsOpen ({Space.iso k d S} : Set Space) := by
  intro y hy
  exact absurd hy (by simp)

theorem isClosed_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    IsClosed ({Space.iso k d S} : Set Space) := by
  rw [← isOpen_compl_iff]
  intro y _
  refine ⟨k + 1, fun z hz hEq => ?_⟩
  rcases hz with rfl | ⟨k', d', S', rfl, hk', -, -⟩
  · exact Space.noConfusion hEq
  · cases hEq
    omega

theorem isClopen_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    IsClopen ({Space.iso k d S} : Set Space) :=
  ⟨isClosed_singleton_iso k d S, isOpen_singleton_iso k d S⟩

theorem isOpen_basicNbhd (y : Cantor) (m : ℕ) : IsOpen (basicNbhd y m) := by
  intro y' hy'
  rcases hy' with hEq | ⟨_, _, _, hEq, -, -, -⟩
  · cases hEq
    exact ⟨m, Subset.rfl⟩
  · exact Space.noConfusion hEq

theorem isClosed_basicNbhd (y : Cantor) (m : ℕ) : IsClosed (basicNbhd y m) := by
  rw [← isOpen_compl_iff]
  intro y' hy'
  have hne : y' ≠ y := fun h => hy' (h ▸ limit_mem_basicNbhd y m)
  have hex : ∃ j : ℕ, y' j ≠ y j := by
    by_contra h
    push Not at h
    exact hne (funext h)
  obtain ⟨j, hj⟩ := hex
  refine ⟨j + 1, fun z hz hzm => ?_⟩
  rcases hz with rfl | ⟨k, d, S, rfl, hk, hd', -⟩
  · rcases hzm with hEq | ⟨_, _, _, hEq, -, -, -⟩
    · cases hEq; exact hne rfl
    · exact Space.noConfusion hEq
  · rcases hzm with hEq | ⟨k', d', S', hEq, -, hd, -⟩
    · exact Space.noConfusion hEq
    · cases hEq
      have h1 := hd' ⟨j, by omega⟩
      have h2 := hd ⟨j, by omega⟩
      exact hj (h1.symm.trans h2)

theorem isClopen_basicNbhd (y : Cantor) (m : ℕ) : IsClopen (basicNbhd y m) :=
  ⟨isClosed_basicNbhd y m, isOpen_basicNbhd y m⟩

instance instT1Space : T1Space Space := ⟨by
  rintro (y | ⟨k, d, S⟩)
  · rw [← isOpen_compl_iff]
    intro y' hy'
    have hne : y' ≠ y := fun h => hy' (h ▸ rfl)
    refine ⟨0, fun z hz hEq => ?_⟩
    rcases hz with rfl | ⟨_, _, _, rfl, -, -, -⟩
    · exact hne (Space.limit.inj hEq)
    · exact Space.noConfusion hEq
  · exact isClosed_singleton_iso k d S⟩

private theorem continuous_if_clopen {A : Set Space} [DecidablePred (· ∈ A)] (hA : IsClopen A) :
    Continuous (fun z : Space => if z ∈ A then (0 : unitInterval) else 1) := by
  classical
  rw [continuous_def]
  intro U _
  have h1 : (fun z : Space => if z ∈ A then (0 : unitInterval) else 1) ⁻¹' U =
      (if (0 : unitInterval) ∈ U then A else ∅) ∪
      (if (1 : unitInterval) ∈ U then Aᶜ else ∅) := by
    ext z
    by_cases hz : z ∈ A <;> simp [hz]
  rw [h1]
  refine IsOpen.union ?_ ?_
  · split_ifs
    · exact hA.2
    · exact isOpen_empty
  · split_ifs
    · exact hA.1.isOpen_compl
    · exact isOpen_empty

instance instCompletelyRegularSpace : CompletelyRegularSpace Space := by
  refine ⟨fun x s hs hxs => ?_⟩
  cases x with
  | limit y =>
    obtain ⟨m, hm⟩ := hs.isOpen_compl y hxs
    classical
    refine ⟨fun z => if z ∈ basicNbhd y m then 0 else 1,
      continuous_if_clopen (isClopen_basicNbhd y m), ?_, ?_⟩
    · simp [limit_mem_basicNbhd]
    · intro z hz
      have hnot : z ∉ basicNbhd y m := fun h => hm h hz
      simp [hnot]
  | iso k d S =>
    classical
    refine ⟨fun z => if z = Space.iso k d S then 0 else 1,
      continuous_if_clopen (isClopen_singleton_iso k d S), ?_, ?_⟩
    · simp
    · intro z hz
      have hne : z ≠ Space.iso k d S := fun h => hxs (h ▸ hz)
      simp [hne]

instance instT35Space : T35Space Space := ⟨⟩

/-! ### Development (Moore space structure) -/

/-- The `m`-th cover in the development of `Space`. -/
def devCover (m : ℕ) : Set (Set Space) :=
  (range fun y : Cantor => basicNbhd y m) ∪
  (range fun p : Σ k : ℕ, (Fin k → Bool) × Finset Cantor => {Space.iso p.1 p.2.1 p.2.2})

theorem devCover_isOpen (m : ℕ) : ∀ U ∈ devCover m, IsOpen U := by
  rintro U (⟨y, rfl⟩ | ⟨⟨k, d, S⟩, rfl⟩)
  · exact isOpen_basicNbhd y m
  · exact isOpen_singleton_iso k d S

theorem devCover_sUnion (m : ℕ) : ⋃₀ devCover m = univ := by
  ext z
  simp only [mem_sUnion, mem_univ, iff_true]
  cases z with
  | limit y =>
    exact ⟨basicNbhd y m, Or.inl ⟨y, rfl⟩, limit_mem_basicNbhd y m⟩
  | iso k d S =>
    exact ⟨{Space.iso k d S}, Or.inr ⟨⟨k, d, S⟩, rfl⟩, rfl⟩

theorem devCover_star_subset (z : Space) (U : Set Space) (hU : IsOpen U) (hzU : z ∈ U) :
    ∃ m : ℕ, (⋃ V ∈ {V ∈ devCover m | z ∈ V}, V) ⊆ U := by
  cases z with
  | limit y =>
    obtain ⟨m, hm⟩ := hU y hzU
    refine ⟨m, ?_⟩
    rintro w ⟨_, ⟨V, rfl⟩, _, ⟨⟨hVm, hyV⟩, rfl⟩, hwV⟩
    rcases hVm with ⟨y', rfl⟩ | ⟨⟨k, d, S⟩, rfl⟩
    · rcases hyV with hEq | ⟨_, _, _, hEq, -, -, -⟩
      · cases hEq
        exact hm hwV
      · exact Space.noConfusion hEq
    · exact Space.noConfusion hyV
  | iso k d S =>
    refine ⟨k + 1, ?_⟩
    rintro w ⟨_, ⟨V, rfl⟩, _, ⟨⟨hVm, hzV⟩, rfl⟩, hwV⟩
    rcases hVm with ⟨y', rfl⟩ | ⟨⟨k', d', S'⟩, rfl⟩
    · rcases hzV with hEq | ⟨k'', d'', S'', hEq, hk'', -, -⟩
      · exact Space.noConfusion hEq
      · cases hEq
        omega
    · rw [mem_singleton_iff] at hzV hwV
      rw [hwV, ← hzV]
      exact hzU

/-! ### Čech-completeness (`IsGδ (range stoneCechUnit)`) -/

/-- Continuous indicator map of a clopen subset `A ⊆ Space` into `Bool`. -/
def clopenIndicator (A : Set Space) : Space → Bool :=
  letI := Classical.decPred (· ∈ A)
  fun z => if z ∈ A then true else false

theorem continuous_clopenIndicator {A : Set Space} (hA : IsClopen A) :
    Continuous (clopenIndicator A) := by
  rw [continuous_discrete_rng]
  intro b
  cases b
  · convert hA.1.isOpen_compl using 1
    ext z
    simp [clopenIndicator]
  · convert hA.2 using 1
    ext z
    simp [clopenIndicator]

/-- The clopen extension of a clopen subset `A ⊆ Space` to `StoneCech Space`. -/
def clopenExt (A : Set Space) (hA : IsClopen A) : Set (StoneCech Space) :=
  stoneCechExtend (continuous_clopenIndicator hA) ⁻¹' {true}

theorem isOpen_clopenExt {A : Set Space} (hA : IsClopen A) :
    IsOpen (clopenExt A hA) :=
  (continuous_stoneCechExtend (continuous_clopenIndicator hA)).isOpen_preimage {true} trivial

theorem isClosed_clopenExt {A : Set Space} (hA : IsClopen A) :
    IsClosed (clopenExt A hA) :=
  (isClosed_discrete (s := ({true} : Set Bool))).preimage
    (continuous_stoneCechExtend (continuous_clopenIndicator hA))

theorem stoneCechUnit_mem_clopenExt_iff {A : Set Space} (hA : IsClopen A) (z : Space) :
    stoneCechUnit z ∈ clopenExt A hA ↔ z ∈ A := by
  simp only [clopenExt, mem_preimage, mem_singleton_iff]
  have h := congrFun (stoneCechExtend_extends (continuous_clopenIndicator hA)) z
  simp only [Function.comp_apply] at h
  rw [h]
  classical
  simp [clopenIndicator]

theorem clopenExt_singleton_iso (k : ℕ) (d : Fin k → Bool) (S : Finset Cantor) :
    clopenExt {Space.iso k d S} (isClopen_singleton_iso k d S) =
      {stoneCechUnit (Space.iso k d S)} := by
  apply Subset.antisymm
  · intro p hp
    by_contra hne
    have hopen : IsOpen (clopenExt {Space.iso k d S} (isClopen_singleton_iso k d S) \
        {stoneCechUnit (Space.iso k d S)}) :=
      (isOpen_clopenExt _).sdiff isClosed_singleton
    obtain ⟨z, hz⟩ := denseRange_stoneCechUnit.exists_mem_open hopen ⟨p, hp, hne⟩
    have hz' : z = Space.iso k d S :=
      (stoneCechUnit_mem_clopenExt_iff (isClopen_singleton_iso k d S) z).1 hz.1
    exact hz.2 (congrArg stoneCechUnit hz')
  · rintro _ rfl
    exact (stoneCechUnit_mem_clopenExt_iff (isClopen_singleton_iso k d S) _).2 rfl

/-- `Space` is a `G_δ` subset of its Stone–Čech compactification. -/
theorem isGDelta_range_stoneCechUnit :
    IsGδ (range (stoneCechUnit : Space → StoneCech Space)) := by
  let U : ℕ → Set (StoneCech Space) := fun m =>
    (⋃ y : Cantor, clopenExt (basicNbhd y m) (isClopen_basicNbhd y m)) ∪
    (⋃ p : Σ k : ℕ, (Fin k → Bool) × Finset Cantor,
      clopenExt {Space.iso p.1 p.2.1 p.2.2} (isClopen_singleton_iso p.1 p.2.1 p.2.2))
  have hUopen : ∀ m, IsOpen (U m) := fun m =>
    (isOpen_iUnion fun y => isOpen_clopenExt _).union
      (isOpen_iUnion fun p => isOpen_clopenExt _)
  have heq : range (stoneCechUnit : Space → StoneCech Space) = ⋂ m : ℕ, U m := by
    apply Subset.antisymm
    · rintro _ ⟨z, rfl⟩
      rw [mem_iInter]
      intro m
      cases z with
      | limit y =>
        exact Or.inl (mem_iUnion.2 ⟨y,
          (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd y m) _).2 (limit_mem_basicNbhd y m)⟩)
      | iso k d S =>
        exact Or.inr (mem_iUnion.2 ⟨⟨k, d, S⟩,
          (stoneCechUnit_mem_clopenExt_iff (isClopen_singleton_iso k d S) _).2 rfl⟩)
    · intro p hp
      rw [mem_iInter] at hp
      by_cases hiso : ∃ m : ℕ, ∃ q : Σ k : ℕ, (Fin k → Bool) × Finset Cantor,
          p ∈ clopenExt {Space.iso q.1 q.2.1 q.2.2} (isClopen_singleton_iso q.1 q.2.1 q.2.2)
      · obtain ⟨_, ⟨k, d, S⟩, hpq⟩ := hiso
        rw [clopenExt_singleton_iso] at hpq
        exact ⟨Space.iso k d S, hpq.symm⟩
      · have hlim : ∀ m : ℕ, ∃ y : Cantor,
            p ∈ clopenExt (basicNbhd y m) (isClopen_basicNbhd y m) := by
          intro m
          rcases hp m with h1 | h2
          · exact mem_iUnion.1 h1
          · obtain ⟨q, hq⟩ := mem_iUnion.1 h2
            exact absurd ⟨m, q, hq⟩ hiso
        choose y hy using hlim
        have hy_const : ∀ m : ℕ, y m = y 0 := by
          intro m
          by_contra hne
          have hex : ∃ j : ℕ, y m j ≠ y 0 j := by
            by_contra h
            push Not at h
            exact hne (funext h)
          obtain ⟨j, hj⟩ := hex
          let M := max m (j + 1)
          have hopen : IsOpen (clopenExt (basicNbhd (y m) m) (isClopen_basicNbhd (y m) m) ∩
              clopenExt (basicNbhd (y 0) 0) (isClopen_basicNbhd (y 0) 0) ∩
              clopenExt (basicNbhd (y M) M) (isClopen_basicNbhd (y M) M)) :=
            ((isOpen_clopenExt _).inter (isOpen_clopenExt _)).inter (isOpen_clopenExt _)
          obtain ⟨z, ⟨hz1, hz2⟩, hz3⟩ := denseRange_stoneCechUnit.exists_mem_open hopen
            ⟨p, ⟨hy m, hy 0⟩, hy M⟩
          have hzm : z ∈ basicNbhd (y m) m :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y m) m) z).1 hz1
          have hz0 : z ∈ basicNbhd (y 0) 0 :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y 0) 0) z).1 hz2
          have hzM : z ∈ basicNbhd (y M) M :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y M) M) z).1 hz3
          cases z with
          | limit w =>
            rcases hzm with h1 | ⟨_, _, _, h1, -, -, -⟩
            · rcases hz0 with h2 | ⟨_, _, _, h2, -, -, -⟩
              · exact hne ((Space.limit.inj h1).symm.trans (Space.limit.inj h2))
              · exact Space.noConfusion h2
            · exact Space.noConfusion h1
          | iso k d S =>
            rcases hzm with h1 | ⟨_, _, _, h1, -, hdm, -⟩
            · exact Space.noConfusion h1
            · cases h1
              rcases hz0 with h2 | ⟨_, _, _, h2, -, hd0, -⟩
              · exact Space.noConfusion h2
              · cases h2
                rcases hzM with h3 | ⟨_, _, _, h3, hkM, -, -⟩
                · exact Space.noConfusion h3
                · cases h3
                  have hjk : j < k := lt_of_lt_of_le (Nat.lt_succ_self j)
                    ((le_max_right m (j + 1)).trans hkM)
                  exact hj ((hdm ⟨j, hjk⟩).symm.trans (hd0 ⟨j, hjk⟩))
        have hpeq : p = stoneCechUnit (Space.limit (y 0)) := by
          by_contra hne
          obtain ⟨V, W, hVo, hWo, hpV, hyW, hdisj⟩ := t2_separation hne
          have hpre : IsOpen (stoneCechUnit ⁻¹' W) := hWo.preimage continuous_stoneCechUnit
          obtain ⟨m, hm⟩ := hpre (y 0) hyW
          have hp_cl : p ∈ clopenExt (basicNbhd (y 0) m) (isClopen_basicNbhd (y 0) m) := by
            have hcongr : ∀ a b : Cantor, a = b →
                clopenExt (basicNbhd a m) (isClopen_basicNbhd a m) =
                clopenExt (basicNbhd b m) (isClopen_basicNbhd b m) := by
              rintro a _ rfl; rfl
            rw [← hcongr (y m) (y 0) (hy_const m)]
            exact hy m
          obtain ⟨z, hzV, hzB⟩ := denseRange_stoneCechUnit.exists_mem_open
            (hVo.inter (isOpen_clopenExt _)) ⟨p, hpV, hp_cl⟩
          have hzB' : z ∈ basicNbhd (y 0) m :=
            (stoneCechUnit_mem_clopenExt_iff (isClopen_basicNbhd (y 0) m) z).1 hzB
          exact Set.disjoint_left.1 hdisj hzV (hm hzB')
        exact ⟨Space.limit (y 0), hpeq.symm⟩
  rw [heq]
  exact IsGδ.iInter_of_isOpen hUopen

/-! ### Non-cocompactness obstruction against Scott-domain representability -/

/-- `Space` fails the finite-intersection-property compactness principle for any choice of sets
`B y ⊆ C y ⊆ basicNbhd y 0` with `B y` open containing `limit y`. -/
theorem not_fip_intersection_basicNbhd
    (B C : Cantor → Set Space)
    (hBo : ∀ y, IsOpen (B y))
    (hyB : ∀ y, Space.limit y ∈ B y)
    (hBC : ∀ y, B y ⊆ C y)
    (hCN : ∀ y, C y ⊆ basicNbhd y 0) :
    ∃ I : Set Cantor,
      (∀ F : Finset Cantor, F.Nonempty → (↑F : Set Cantor) ⊆ I →
        (⋂ y ∈ F, C y).Nonempty) ∧
      (⋂ y ∈ I, C y) = ∅ := by
  have hpick : ∀ y : Cantor, ∃ m : ℕ, basicNbhd y m ⊆ B y := fun y => hBo y y (hyB y)
  choose m hm using hpick
  -- Pigeonhole on `(m y, y |_{Fin (m y)})` over the uncountable set `Cantor`.
  let key : Cantor → Σ k : ℕ, Fin k → Bool := fun y => ⟨m y, fun i => y i.val⟩
  have hkey_count : Countable (Σ k : ℕ, Fin k → Bool) := inferInstance
  have hcantor_uncount : ¬ (univ : Set Cantor).Countable := by
    intro h
    have : Countable Cantor := (countable_univ_iff).1 h
    obtain ⟨f, hf⟩ := exists_surjective_nat Cantor
    obtain ⟨n, hn⟩ := hf fun k => !(f k k)
    have := congrFun hn n
    cases h' : f n n <;> simp [h'] at this
  have hinf : ∃ p : Σ k : ℕ, Fin k → Bool, (key ⁻¹' {p}).Infinite := by
    by_contra h
    push Not at h
    have huniv : (univ : Set Cantor) = ⋃ p : Σ k : ℕ, Fin k → Bool, key ⁻¹' {p} := by
      ext y
      simp
    rw [huniv] at hcantor_uncount
    exact hcantor_uncount (countable_iUnion fun p => (h p).countable)
  obtain ⟨⟨k, d⟩, hIinf⟩ := hinf
  refine ⟨key ⁻¹' {⟨k, d⟩}, ?_, ?_⟩
  · intro F hFne hFI
    refine ⟨Space.iso k d F, ?_⟩
    rw [mem_iInter₂]
    intro y hyF
    have hyI : key y = ⟨k, d⟩ := hFI hyF
    have hmy : m y = k := congrArg Sigma.fst hyI
    have hdy : ∀ i : Fin k, d i = y i.val := by
      intro i
      have h2 : (fun j : Fin (m y) => y j.val) ≍ d := (Sigma.mk.inj_iff.1 hyI).2
      have h3 : (fun j : Fin k => y j.val) = d := eq_of_heq (by subst hmy; exact h2)
      exact (congrFun h3 i).symm
    apply hBC y
    apply hm y
    rw [hmy]
    exact Or.inr ⟨k, d, F, rfl, le_rfl, hdy, hyF⟩
  · rw [eq_empty_iff_forall_notMem]
    intro z hz
    rw [mem_iInter₂] at hz
    cases z with
    | limit w =>
      obtain ⟨y₁, hy₁, y₂, hy₂, hne⟩ := hIinf.nontrivial
      have h1 := hCN y₁ (hz y₁ hy₁)
      have h2 := hCN y₂ (hz y₂ hy₂)
      rcases h1 with h1 | ⟨_, _, _, h1, -, -, -⟩
      · rcases h2 with h2 | ⟨_, _, _, h2, -, -, -⟩
        · cases h1; cases h2; exact hne rfl
        · exact Space.noConfusion h2
      · exact Space.noConfusion h1
    | iso k' d' S =>
      have hsub : key ⁻¹' {⟨k, d⟩} ⊆ (S : Set Cantor) := by
        intro y hy
        rcases hCN y (hz y hy) with h1 | ⟨_, _, _, h1, -, -, hyS⟩
        · exact Space.noConfusion h1
        · cases h1
          exact hyS
      exact hIinf (S.finite_toSet.subset hsub)

end TopologyByExample.BennettLutzerMooreSpace

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.CocompactRationals
section _Consolidated_005

/-!
# The cocompact topology on the rationals

The space `TopologyByExample.CocompactRationals`.

On the rationals, declare a set open if it is empty or its complement is compact in the usual
topology. Call the resulting space `CocompactRationals`.

* It is compact: one member of an open cover leaves a usually compact remainder, which finitely
  many members cover, because every open set of `CocompactRat` is usually open.
* Translations of `ℚ` preserve usual compactness, so they are homeomorphisms of `CocompactRat`,
  which is therefore homogeneous; being compact, it is locally relatively compact.
* A compact subset `K` of `CocompactRat` is usually closed: if `c n ∈ K` converge usually to
  `z ∉ K`, the sets complementary to `{z} ∪ {c n | n ≥ m}` are open, increase with `m` and cover
  `K`, but none contains `K`.
* It is not locally compact: a compact neighbourhood of `0` missing `1` would be usually closed,
  and its usual open complement, which contains `1`, would lie in the usually compact complement of
  an open set; but compact subsets of `ℚ` have empty interior.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The rationals, to be given the cocompact topology. -/
def CocompactRationals : Type := ℚ

namespace CocompactRationals

/-- The identification of the rationals with `CocompactRationals`. -/
def ofRat : ℚ ≃ CocompactRationals := Equiv.refl ℚ

/-- If every member of `S` is empty or has usually compact complement, then the complement of the
union of `S` is usually closed. -/
theorem isClosed_preimage_compl_sUnion (S : Set (Set CocompactRationals))
    (h : ∀ U ∈ S, U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ)) :
    IsClosed (ofRat ⁻¹' (⋃₀ S)ᶜ) := by
  rw [compl_sUnion, preimage_sInter]
  refine isClosed_biInter fun V hV ↦ ?_
  obtain ⟨U, hU, rfl⟩ := hV
  rcases h U hU with rfl | hc
  · simp
  · exact hc.isClosed

/-- The open sets are the empty set and the sets whose complement is compact in the usual
topology of `ℚ`. -/
instance : TopologicalSpace CocompactRationals where
  IsOpen U := U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ)
  isOpen_univ := Or.inr (by simp)
  isOpen_inter U V hU hV := by
    rcases hU with rfl | hU
    · exact Or.inl (empty_inter V)
    rcases hV with rfl | hV
    · exact Or.inl (inter_empty U)
    refine Or.inr ?_
    rw [compl_inter, preimage_union]
    exact hU.union hV
  isOpen_sUnion S h := by
    by_cases hS : ∀ U ∈ S, U = ∅
    · exact Or.inl (sUnion_eq_empty.2 hS)
    obtain ⟨U, hU, hne⟩ : ∃ U ∈ S, U ≠ ∅ := by
      by_contra hc
      exact hS fun U hU ↦ by_contra fun hne ↦ hc ⟨U, hU, hne⟩
    refine Or.inr ((h U hU).resolve_left hne |>.of_isClosed_subset
      (isClosed_preimage_compl_sUnion S h) ?_)
    exact preimage_mono (compl_subset_compl.2 (subset_sUnion_of_mem hU))

/-- The open sets of `CocompactRationals`. -/
theorem isOpen_iff {U : Set CocompactRationals} : IsOpen U ↔ U = ∅ ∨ IsCompact (ofRat ⁻¹' Uᶜ) :=
  Iff.rfl

/-- A set whose complement is compact in the usual topology is open. -/
theorem isOpen_of_isCompact {U : Set CocompactRationals} (h : IsCompact (ofRat ⁻¹' Uᶜ)) :
    IsOpen U :=
  Or.inr h

/-- Every open set of `CocompactRationals` is open in the usual topology. -/
theorem continuous_ofRat : Continuous ofRat := by
  refine continuous_def.2 fun U hU ↦ ?_
  rcases hU with rfl | hU
  · simp
  · rw [← isClosed_compl_iff, ← preimage_compl]
    exact hU.isClosed

/-- A homeomorphism of `ℚ` induces a homeomorphism of `CocompactRationals`. -/
def homeomorph (h : ℚ ≃ₜ ℚ) : CocompactRationals ≃ₜ CocompactRationals :=
  have key : ∀ h : ℚ ≃ₜ ℚ, Continuous (ofRat ∘ h ∘ ofRat.symm) := fun h ↦ by
    refine continuous_def.2 fun U hU ↦ ?_
    rcases hU with rfl | hU
    · exact Or.inl (preimage_empty)
    refine Or.inr ?_
    have : ofRat ⁻¹' (ofRat ∘ h ∘ ofRat.symm ⁻¹' U)ᶜ = h ⁻¹' (ofRat ⁻¹' Uᶜ) := rfl
    rw [this]
    exact h.isCompact_preimage.2 hU
  { toEquiv := (ofRat.symm.trans h.toEquiv).trans ofRat
    continuous_toFun := key h
    continuous_invFun := key h.symm }

/-- `CocompactRationals` is compact. -/
instance : CompactSpace CocompactRationals := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hUo hcov ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcov (mem_univ (ofRat 0)))
  have hK : IsCompact (ofRat '' (ofRat ⁻¹' (U i)ᶜ)) :=
    ((hUo i).resolve_left (ne_of_mem_of_not_mem' hi (notMem_empty _))).image continuous_ofRat
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hUo fun x hx ↦ hcov (mem_univ x)
  refine ⟨insert i t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self _ _, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht ⟨ofRat.symm x, hx, ofRat.apply_symm_apply x⟩)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- `CocompactRationals` is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace CocompactRationals :=
  ⟨fun x y ↦ ⟨homeomorph (Homeomorph.addRight (ofRat.symm y - ofRat.symm x)), by
    change ofRat (ofRat.symm x + (ofRat.symm y - ofRat.symm x)) = y
    rw [add_sub_cancel, Equiv.apply_symm_apply]⟩⟩

/-- `CocompactRationals` is locally relatively compact. -/
theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace CocompactRationals :=
  ⟨fun _ ↦ ⟨univ, isOpen_univ, mem_univ _, isCompact_univ.of_isClosed_subset isClosed_closure
    (subset_univ _)⟩⟩

/-- A compact subset of `CocompactRationals` is closed in the usual topology of `ℚ`. -/
theorem isClosed_preimage_of_isCompact {K : Set CocompactRationals} (hK : IsCompact K) :
    IsClosed (ofRat ⁻¹' K) := by
  refine closure_subset_iff_isClosed.1 fun z hz ↦ ?_
  by_contra hzK
  obtain ⟨c, hcK, hc⟩ := mem_closure_iff_seq_limit.1 hz
  let T : ℕ → Set ℚ := fun m ↦ insert z (range fun n ↦ c (n + m))
  have hT : ∀ m, IsCompact (T m) := fun m ↦
    (hc.comp (tendsto_add_atTop_nat m)).isCompact_insert_range
  let V : ℕ → Set CocompactRationals := fun m ↦ (ofRat '' T m)ᶜ
  have hVo : ∀ m, IsOpen (V m) := fun m ↦ isOpen_of_isCompact (by
    rw [compl_compl, ofRat.preimage_image]; exact hT m)
  have hcov : K ⊆ ⋃ m, V m := by
    intro k hk
    have hkz : ofRat.symm k ≠ z := fun h ↦ hzK (by
      change ofRat z ∈ K; rw [← h, Equiv.apply_symm_apply]; exact hk)
    obtain ⟨N, hN⟩ := eventually_atTop.1 (hc.eventually_ne hkz.symm)
    refine mem_iUnion.2 ⟨N, fun ⟨q, hq, hqk⟩ ↦ ?_⟩
    have hq' : q = ofRat.symm k := by rw [← hqk, Equiv.symm_apply_apply]
    rcases hq with hq | ⟨n, hn⟩
    · exact hkz (hq' ▸ hq)
    · exact hN (n + N) (Nat.le_add_left N n) (hn.trans hq')
  have hdir : Directed (· ⊆ ·) V := by
    refine Monotone.directed_le fun m m' hmm' ↦ compl_subset_compl.2 (image_mono ?_)
    rintro q (hq | ⟨n, rfl⟩)
    · exact Or.inl hq
    · exact Or.inr ⟨n + (m' - m), by simp only; congr 1; omega⟩
  obtain ⟨M, hM⟩ := hK.elim_directed_cover V hVo hcov hdir
  exact hM (hcK M) ⟨c M, Or.inr ⟨0, by simp⟩, rfl⟩

/-- `CocompactRationals` is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CocompactRationals := by
  intro h
  have hn : ({ofRat 1}ᶜ : Set CocompactRationals) ∈ 𝓝 (ofRat 0) := by
    refine (isOpen_of_isCompact ?_).mem_nhds
      (mem_compl_singleton_iff.2 (ofRat.injective.ne (by norm_num)))
    rw [compl_compl, ← image_singleton, ofRat.preimage_image]
    exact isCompact_singleton
  obtain ⟨s, hs, hsn, hsc⟩ := h.local_compact_nhds _ _ hn
  obtain ⟨V, hVs, hVo, hV0⟩ := mem_nhds_iff.1 hs
  have hK : IsCompact (ofRat ⁻¹' Vᶜ) :=
    hVo.resolve_left (ne_of_mem_of_not_mem' hV0 (notMem_empty _))
  have h1 : (1 : ℚ) ∈ interior (ofRat ⁻¹' Vᶜ) := by
    refine mem_interior.2 ⟨(ofRat ⁻¹' s)ᶜ, fun q hq hqV ↦ hq (hVs hqV),
      (isClosed_preimage_of_isCompact hsc).isOpen_compl, fun h ↦ hsn h rfl⟩
  rw [Rat.interior_compact_eq_empty hK] at h1
  exact h1

end CocompactRationals

end TopologyByExample

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.CompactComplementRationals
section _Consolidated_006

/-!
# A compact homogeneous space that is not locally compact

The witness is the set of rational numbers with the topology whose nonempty open sets are the
usual open sets with compact complement. Every homeomorphism of the rationals, in particular
every translation, is a homeomorphism of this topology, so the space is homogeneous. It is
compact: a nonempty member of an open cover leaves only a compact set of rationals to cover, and
the other members are open in the usual sense.

It is not locally compact at `0`. A neighbourhood of `0` contains a nonempty open set `V` whose
complement is a compact set of rationals, hence has empty interior, so `1` is a limit of a sequence
`q` in `V`. If a compact neighbourhood `s` of `0` avoided `1`, the sequence would have a cluster
point `y ≠ 1` in `s`; but a tail of the sequence together with `1` is a compact set of rationals
avoiding `y`, and its complement is an open neighbourhood of `y` missing that tail.

The declarations are in the namespace `TopologyByExample.CompactComplementRationals`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample.CompactComplementRationals

/-- The openness condition of the witness: empty, or open with compact complement in the usual
topology of the rationals. -/
def IsCoOpen (U : Set ℚ) : Prop := U = ∅ ∨ (IsOpen U ∧ IsCompact Uᶜ)

/-- A union of sets satisfying `IsCoOpen` satisfies `IsCoOpen`. -/
theorem isCoOpen_sUnion (S : Set (Set ℚ)) (hS : ∀ s ∈ S, IsCoOpen s) : IsCoOpen (⋃₀ S) := by
  have ho : IsOpen (⋃₀ S) := isOpen_sUnion fun t ht ↦ by
    rcases hS t ht with h | h
    · rw [h]; exact isOpen_empty
    · exact h.1
  by_cases h : ∃ s ∈ S, s ≠ ∅
  · obtain ⟨s, hs, hne⟩ := h
    exact Or.inr ⟨ho, ((hS s hs).resolve_left hne).2.of_isClosed_subset ho.isClosed_compl
      (compl_subset_compl.2 (subset_sUnion_of_mem hs))⟩
  · push Not at h
    exact Or.inl (sUnion_eq_empty.2 h)

/-- The topology on the rationals whose nonempty open sets are the usual open sets with compact
complement. -/
@[instance_reducible]
def coTop : TopologicalSpace ℚ where
  IsOpen := IsCoOpen
  isOpen_univ := Or.inr ⟨isOpen_univ, by simp⟩
  isOpen_inter U V hU hV := by
    rcases hU with hU | hU
    · exact Or.inl (by simp [hU])
    rcases hV with hV | hV
    · exact Or.inl (by simp [hV])
    exact Or.inr ⟨hU.1.inter hV.1, by rw [compl_inter]; exact hU.2.union hV.2⟩
  isOpen_sUnion := isCoOpen_sUnion

/-- The carrier of the witness: a copy of the rational numbers. -/
structure CQ : Type where
  /-- A rational number as a point of the witness. -/
  toCQ ::
  /-- The rational number underlying a point of the witness. -/
  val : ℚ

open CQ

/-- The topology of the witness, transported from `coTop`. -/
instance : TopologicalSpace CQ := coTop.coinduced toCQ

/-- Openness in the witness unfolds to its defining condition. -/
theorem isOpen_iff (U : Set CQ) : IsOpen U ↔ IsCoOpen (toCQ ⁻¹' U) := Iff.rfl

/-- Open sets of the witness are open in the usual topology. -/
theorem isOpen_usual {U : Set CQ} (hU : IsOpen U) : IsOpen (toCQ ⁻¹' U) := by
  rcases hU with h | h
  · rw [h]; exact isOpen_empty
  · exact h.1

/-- Preimages under homeomorphisms of the rationals preserve `IsCoOpen`. -/
theorem isCoOpen_preimage (h : ℚ ≃ₜ ℚ) {W : Set ℚ} (hW : IsCoOpen W) : IsCoOpen (h ⁻¹' W) := by
  rcases hW with hW | hW
  · exact Or.inl (by simp [hW])
  · refine Or.inr ⟨hW.1.preimage h.continuous, ?_⟩
    rw [← preimage_compl, h.isCompact_preimage]
    exact hW.2

/-- Every homeomorphism of the rationals is continuous for the witness topology. -/
theorem continuous_of_homeomorph (h : ℚ ≃ₜ ℚ) : Continuous (fun x : CQ ↦ toCQ (h x.val)) :=
  ⟨fun _ hU ↦ isCoOpen_preimage h hU⟩

/-- A homeomorphism of the rationals as a homeomorphism of the witness. -/
def lift (h : ℚ ≃ₜ ℚ) : CQ ≃ₜ CQ where
  toFun x := toCQ (h x.val)
  invFun x := toCQ (h.symm x.val)
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_of_homeomorph h
  continuous_invFun := continuous_of_homeomorph h.symm

/-- The witness is homogeneous. -/
theorem homogeneousSpace : HomogeneousSpace CQ :=
  ⟨fun x y ↦ ⟨lift (Homeomorph.addRight (y.val - x.val)), by
    change toCQ (x.val + (y.val - x.val)) = y
    simp⟩⟩

/-- The witness is compact. -/
instance : CompactSpace CQ := by
  classical
  refine ⟨isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_⟩
  obtain ⟨i₀, hi₀⟩ := mem_iUnion.1 (hcov (mem_univ (toCQ 0)))
  have hne : toCQ ⁻¹' U i₀ ≠ ∅ := ne_of_mem_of_not_mem' (show (0 : ℚ) ∈ toCQ ⁻¹' U i₀ from hi₀)
    (notMem_empty _)
  have h₀ := (hU i₀).resolve_left hne
  obtain ⟨t, ht⟩ := h₀.2.elim_finite_subcover (fun i ↦ toCQ ⁻¹' U i) (fun i ↦ isOpen_usual (hU i))
    (fun x _ ↦ by simpa using hcov (mem_univ (toCQ x)))
  refine ⟨insert i₀ t, fun x _ ↦ ?_⟩
  by_cases hx : x.val ∈ toCQ ⁻¹' U i₀
  · exact mem_biUnion (Finset.mem_insert_self _ _) hx
  · obtain ⟨i, hi, hxi⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_biUnion (Finset.mem_insert_of_mem hi) hxi

/-- The witness is not locally compact. -/
theorem not_locallyCompactSpace : ¬ LocallyCompactSpace CQ := by
  intro hlc
  have hn : ({toCQ 1}ᶜ : Set CQ) ∈ 𝓝 (toCQ 0) := by
    refine IsOpen.mem_nhds (Or.inr ⟨?_, ?_⟩) (by simp)
    · have : toCQ ⁻¹' ({toCQ 1}ᶜ : Set CQ) = {(1 : ℚ)}ᶜ := by ext; simp
      rw [this]; exact isOpen_compl_singleton
    · have : (toCQ ⁻¹' ({toCQ 1}ᶜ : Set CQ))ᶜ = {(1 : ℚ)} := by ext; simp
      rw [this]; exact isCompact_singleton
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds hn
  obtain ⟨V, hVs, hVo, hV0⟩ := mem_nhds_iff.1 hs
  have hVne : toCQ ⁻¹' V ≠ ∅ :=
    ne_of_mem_of_not_mem' (show (0 : ℚ) ∈ toCQ ⁻¹' V from hV0) (notMem_empty _)
  have hK := (hVo.resolve_left hVne).2
  -- `1` lies in the usual closure of `V`
  have h1 : (1 : ℚ) ∈ closure (toCQ ⁻¹' V) := by
    by_contra h
    have : (1 : ℚ) ∈ interior (toCQ ⁻¹' V)ᶜ := by rw [interior_compl]; exact h
    rw [Rat.interior_compact_eq_empty hK] at this
    exact this
  obtain ⟨q, hqV, hq1⟩ := mem_closure_iff_seq_limit.1 h1
  have hqs : ∀ n, toCQ (q n) ∈ s := fun n ↦ hVs (hqV n)
  obtain ⟨y, hys, hy⟩ := hsc (f := map (fun n ↦ toCQ (q n)) atTop)
    (le_principal_iff.2 (mem_map.2 (Eventually.of_forall hqs)))
  have hy1 : y.val ≠ 1 := fun h ↦ hsn hys (by cases y; simp_all)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hq1.eventually (isOpen_compl_singleton.mem_nhds hy1.symm))
  have hT : Tendsto (fun n ↦ q (n + N)) atTop (𝓝 1) :=
    hq1.comp (tendsto_add_atTop_nat N)
  set C : Set ℚ := insert 1 (range fun n ↦ q (n + N))
  have hC : IsCompact C := hT.isCompact_insert_range
  have hW : IsOpen (toCQ '' C)ᶜ := by
    have : toCQ ⁻¹' (toCQ '' C)ᶜ = Cᶜ := by ext; simp
    exact Or.inr ⟨this ▸ hC.isClosed.isOpen_compl, by rw [this, compl_compl]; exact hC⟩
  have hyW : y ∈ (toCQ '' C)ᶜ := by
    rintro ⟨x, (h | ⟨n, rfl⟩), rfl⟩
    · exact hy1 h
    · exact hN (n + N) (Nat.le_add_left N n) rfl
  obtain ⟨z, hzW, n, hn, rfl⟩ := clusterPt_iff_nonempty.1 hy (hW.mem_nhds hyW)
    (mem_map.2 (eventually_atTop.2 ⟨N, fun n hn ↦ ⟨n, hn, rfl⟩⟩) :
      (fun n ↦ toCQ (q n)) '' Ici N ∈ map (fun n ↦ toCQ (q n)) atTop)
  refine hzW ⟨q n, Or.inr ⟨n - N, ?_⟩, rfl⟩
  simp only [Nat.sub_add_cancel (mem_Ici.1 hn)]

end TopologyByExample.CompactComplementRationals

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.CountableClosureLine
section _Consolidated_007

/-!
# The real line with sets of countable closure deleted

`RefinedLine` is the real line with the topology whose open sets `W` are those such that each
`x ∈ W` has a neighbourhood `U \ D ⊆ W` with `U` open in the usual topology, `x ∉ D`, and the
usual closure of `D` countable. It refines the usual topology.

* It is sequentially discrete: if `u n → x`, the set `R` of terms different from `x` has
  countable usual closure (it lies in the compact set `{x} ∪ range u`), so `Rᶜ` is a
  neighbourhood of `x`.
* It is hereditarily separable: in a subset `S`, the points having a usual neighbourhood that
  meets `S` in a countable set form a countable set `S₀`; let `E` be a countable usually-dense
  subset of `S \ S₀`. If a basic set `U \ D` around `x ∈ S \ S₀` missed `E`, then `(S \ S₀) ∩ U`
  would lie in the usual closure of `E ∩ U ⊆ D`, which is countable, and `S ∩ U` would be
  countable.
* It is connected: for a clopen set `W`, the unions of the usual open sets `U` with `U \ D ⊆ W`
  (respectively `⊆ Wᶜ`) are disjoint, since a nonempty open set of reals is not countable; they
  are usual open sets covering the line, so one of them is empty.

The declarations are in the namespace `TopologyByExample.CountableClosureLine`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CountableClosureLine

/-- The real line, to be given the refined topology `RefinedLine.instTopologicalSpace`. -/
def RefinedLine : Type := ℝ

namespace RefinedLine

/-- The identity map from the refined line to the real line. -/
def toReal : RefinedLine → ℝ := id

/-- A neighbourhood condition: `U \ D` is a refined basic neighbourhood of `x` inside `W`. -/
def Basic (x : ℝ) (W : Set ℝ) : Prop :=
  ∃ U D : Set ℝ, IsOpen U ∧ (closure D).Countable ∧ x ∈ U ∧ x ∉ D ∧ U \ D ⊆ W

/-- The refined topology. -/
instance instTopologicalSpace : TopologicalSpace RefinedLine where
  IsOpen W := ∀ x ∈ W, Basic x W
  isOpen_univ x _ := ⟨univ, ∅, isOpen_univ, by simp, mem_univ x, notMem_empty x,
    subset_univ _⟩
  isOpen_inter W₁ W₂ h₁ h₂ x hx := by
    obtain ⟨U₁, D₁, hU₁, hD₁, hxU₁, hxD₁, hs₁⟩ := h₁ x hx.1
    obtain ⟨U₂, D₂, hU₂, hD₂, hxU₂, hxD₂, hs₂⟩ := h₂ x hx.2
    refine ⟨U₁ ∩ U₂, D₁ ∪ D₂, hU₁.inter hU₂, by rw [closure_union]; exact hD₁.union hD₂,
      ⟨hxU₁, hxU₂⟩, fun h ↦ h.elim hxD₁ hxD₂, fun y hy ↦ ⟨hs₁ ⟨hy.1.1, fun h ↦ hy.2 (Or.inl h)⟩,
        hs₂ ⟨hy.1.2, fun h ↦ hy.2 (Or.inr h)⟩⟩⟩
  isOpen_sUnion S hS x := by
    rintro ⟨W, hWS, hxW⟩
    obtain ⟨U, D, hU, hD, hxU, hxD, hs⟩ := hS W hWS x hxW
    exact ⟨U, D, hU, hD, hxU, hxD, hs.trans (subset_sUnion_of_mem hWS)⟩

/-- The open sets of the refined line. -/
theorem isOpen_iff {W : Set RefinedLine} : IsOpen W ↔ ∀ x ∈ W, Basic x W := Iff.rfl

/-- Usual open sets are open in the refined line. -/
theorem isOpen_of_isOpen {U : Set ℝ} (hU : IsOpen U) : IsOpen (toReal ⁻¹' U) :=
  fun x hx ↦ ⟨U, ∅, hU, by simp, hx, notMem_empty x, sdiff_subset⟩

/-- The complement of a set of countable usual closure is open in the refined line. -/
theorem isOpen_compl {D : Set ℝ} (hD : (closure D).Countable) :
    IsOpen (toReal ⁻¹' Dᶜ) :=
  fun x hx ↦ ⟨univ, D, isOpen_univ, hD, mem_univ x, hx, fun _ hy ↦ hy.2⟩

/-- The identity from the refined line to the real line is continuous. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun _ hU ↦ isOpen_of_isOpen hU

/-- The refined line has the cardinality of the continuum. -/
theorem mk_eq : Cardinal.mk RefinedLine = Cardinal.continuum := Cardinal.mk_real

/-- The refined line is sequentially discrete. -/
theorem sequentiallyDiscreteSpace : SequentiallyDiscreteSpace RefinedLine := by
  refine ⟨fun u x hux ↦ ?_⟩
  have hux' : Tendsto (fun n ↦ toReal (u n)) atTop (𝓝 (toReal x)) :=
    (continuous_toReal.tendsto x).comp hux
  let R : Set ℝ := range (fun n ↦ toReal (u n)) \ {toReal x}
  have hR : (closure R).Countable := by
    have hK : IsClosed (insert (toReal x) (range fun n ↦ toReal (u n))) :=
      hux'.isCompact_insert_range.isClosed
    refine ((countable_range fun n ↦ toReal (u n)).insert (toReal x)).mono ?_
    exact closure_minimal (sdiff_subset.trans (subset_insert _ _)) hK
  have hxR : toReal x ∉ R := fun h ↦ h.2 rfl
  filter_upwards [hux ((isOpen_compl hR).mem_nhds hxR)] with n hn
  by_contra hne
  exact hn ⟨⟨n, rfl⟩, hne⟩

/-- A nonempty usual open set of reals is not contained in a countable set. -/
theorem not_subset_of_countable {U D : Set ℝ} (hU : IsOpen U) (hne : U.Nonempty)
    (hD : D.Countable) : ¬ U ⊆ D := fun h ↦ by
  obtain ⟨y, hyU, hyD⟩ := (hD.dense_compl ℝ).inter_open_nonempty U hU hne
  exact hyD (h hyU)

/-- Every subset of the refined line contains a countable subset whose refined closure contains
it. -/
theorem exists_countable_subset_closure (S : Set RefinedLine) :
    ∃ C ⊆ S, C.Countable ∧ S ⊆ closure C := by
  classical
  obtain ⟨b, hbc, -, hb⟩ := exists_countable_basis ℝ
  let S₀ : Set ℝ := {x | x ∈ S ∧ ∃ U : Set ℝ, IsOpen U ∧ x ∈ U ∧ (U ∩ S).Countable}
  have hS₀ : S₀.Countable := by
    refine ((hbc.mono (sep_subset b fun V ↦ (V ∩ S).Countable)).biUnion
      fun V hV ↦ hV.2).mono ?_
    rintro x ⟨hxS, U, hU, hxU, hUS⟩
    obtain ⟨V, hVb, hxV, hVU⟩ := hb.exists_subset_of_mem_open hxU hU
    have hVS : (V ∩ S).Countable := hUS.mono (inter_subset_inter_left _ hVU)
    exact mem_biUnion (x := V) ⟨hVb, hVS⟩ ⟨hxV, hxS⟩
  let K : Set ℝ := (S : Set ℝ) \ S₀
  obtain ⟨E, hEK, hEc, hKE⟩ :=
    (IsSeparable.of_separableSpace K).exists_countable_dense_subset
  refine ⟨S₀ ∪ E, union_subset (fun x hx ↦ hx.1) fun x hx ↦ (hEK hx).1, hS₀.union hEc,
    fun x hxS ↦ ?_⟩
  rw [mem_closure_iff]
  intro W hW hxW
  by_cases hx₀ : (x : ℝ) ∈ S₀
  · exact ⟨x, hxW, Or.inl hx₀⟩
  obtain ⟨U, D, hU, hD, hxU, hxD, hUW⟩ := hW x hxW
  by_contra hempty
  have hEUD : E ∩ U ⊆ closure D := by
    intro e he
    by_contra heD
    exact hempty ⟨e, hUW ⟨he.2, fun h ↦ heD (subset_closure h)⟩, Or.inr he.1⟩
  have hKU : K ∩ U ⊆ closure D := by
    intro k hk
    have : k ∈ closure (E ∩ U) := by
      rw [inter_comm]
      exact hU.inter_closure ⟨hk.2, hKE hk.1⟩
    exact closure_minimal hEUD isClosed_closure this
  exact hx₀ ⟨hxS, U, hU, hxU, (hS₀.union hD).mono fun y hy ↦ by
    by_cases hy₀ : y ∈ S₀
    · exact Or.inl hy₀
    · exact Or.inr (hKU ⟨⟨hy.2, hy₀⟩, hy.1⟩)⟩

/-- The refined line is hereditarily separable. -/
theorem hereditarilySeparableSpace : HereditarilySeparableSpace RefinedLine := by
  refine ⟨fun S ↦ ?_⟩
  obtain ⟨C, hCS, hCc, hSC⟩ := exists_countable_subset_closure S
  refine ⟨⟨Subtype.val ⁻¹' C, hCc.preimage Subtype.val_injective, ?_⟩⟩
  rw [Subtype.dense_iff]
  refine hSC.trans (closure_mono fun y hy ↦ ⟨⟨y, hCS hy⟩, hy, rfl⟩)

/-- The refined line is countably tight. -/
theorem countablyTightSpace : CountablyTightSpace RefinedLine := by
  refine ⟨fun A x hx ↦ ?_⟩
  obtain ⟨C, hCA, hCc, hAC⟩ := exists_countable_subset_closure A
  exact ⟨C, hCA, hCc, closure_minimal hAC isClosed_closure hx⟩

/-- The refined line is connected. -/
theorem preconnectedSpace : PreconnectedSpace RefinedLine := by
  refine preconnectedSpace_iff_clopen.2 fun W hW ↦ ?_
  let E₁ : Set ℝ := ⋃₀ {U | IsOpen U ∧ ∃ D : Set ℝ, (closure D).Countable ∧ U \ D ⊆ W}
  let E₂ : Set ℝ := ⋃₀ {U | IsOpen U ∧ ∃ D : Set ℝ, (closure D).Countable ∧ U \ D ⊆ Wᶜ}
  have hE₁ : IsOpen E₁ := isOpen_sUnion fun U hU ↦ hU.1
  have hE₂ : IsOpen E₂ := isOpen_sUnion fun U hU ↦ hU.1
  have hW₁ : (W : Set ℝ) ⊆ E₁ := fun x hx ↦ by
    obtain ⟨U, D, hU, hD, hxU, -, hs⟩ := hW.2 x hx
    exact ⟨U, ⟨hU, D, hD, hs⟩, hxU⟩
  have hW₂ : (Wᶜ : Set ℝ) ⊆ E₂ := fun x hx ↦ by
    obtain ⟨U, D, hU, hD, hxU, -, hs⟩ := hW.1.isOpen_compl x hx
    exact ⟨U, ⟨hU, D, hD, hs⟩, hxU⟩
  have hdisj : E₁ ∩ E₂ = ∅ := by
    refine eq_empty_of_forall_notMem fun y ⟨⟨U₁, ⟨hU₁, D₁, hD₁, hs₁⟩, hy₁⟩,
      ⟨U₂, ⟨hU₂, D₂, hD₂, hs₂⟩, hy₂⟩⟩ ↦ ?_
    refine not_subset_of_countable (hU₁.inter hU₂) ⟨y, hy₁, hy₂⟩
      ((hD₁.union hD₂).mono (union_subset_union subset_closure subset_closure)) ?_
    intro z hz
    by_contra hzD
    have hz₁ : z ∈ W := hs₁ ⟨hz.1, fun h ↦ hzD (Or.inl h)⟩
    exact hs₂ ⟨hz.2, fun h ↦ hzD (Or.inr h)⟩ hz₁
  have hcov : E₁ ∪ E₂ = univ := eq_univ_of_forall fun x ↦ by
    by_cases hx : x ∈ (W : Set ℝ)
    · exact Or.inl (hW₁ hx)
    · exact Or.inr (hW₂ hx)
  have hclopen : IsClopen E₁ := by
    refine ⟨?_, hE₁⟩
    have : E₁ᶜ = E₂ := by
      ext x
      constructor
      · intro hx
        have : x ∈ E₁ ∪ E₂ := hcov ▸ mem_univ x
        exact this.resolve_left hx
      · intro hx h₁
        have : x ∈ E₁ ∩ E₂ := ⟨h₁, hx⟩
        rw [hdisj] at this
        exact this
    rw [← isOpen_compl_iff, this]
    exact hE₂
  rcases isClopen_iff.1 hclopen with h | h
  · left
    exact eq_empty_of_subset hW₁ h
  · right
    have hE₂e : E₂ = ∅ := by rw [h, univ_inter] at hdisj; exact hdisj
    exact compl_empty_iff.1 (eq_empty_of_subset hW₂ hE₂e)

end RefinedLine

end TopologyByExample.CountableClosureLine

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.CountableMetricHedgehog
section _Consolidated_008

/-!
# A noncompact locally connected Polish space with the fixed-point property

Take all positive coordinate unit segments in a countable sequence space.
They meet only at the origin. A ball about the origin is a union of intervals
through that point. Every point away from the origin has neighborhoods inside
a single interval. The endpoints on distinct axes have no cluster point.

If a continuous self-map moves the origin into a spine, restrict the map to that
spine and then project back to it. The interval fixed-point theorem gives a
positive fixed coordinate, which determines the entire image point. This is the
metric hedgehog example in V. L. Klee, Jr., *Some topological properties of
convex sets*, Trans. Amer. Math. Soc. 78 (1955), §2. We use the positive spines
and the norm of ℓ¹.

This file was written by Codex (OpenAI, GPT-6) under the direction of Evgenii Pavlov.
-/
public section

open Set Topology TopologicalSpace Function Metric Filter

namespace TopologyByExample.Spaces.CountableMetricHedgehog

/-- The Banach space `ℓ¹(ℕ)`. -/
public abbrev E := lp (fun _ : ℕ ↦ ℝ) 1

/-- The carrier set of the countable metric hedgehog inside `ℓ¹(ℕ)`. -/
public abbrev carrier : Set E :=
  {x | (∀ i, x i ∈ Icc (0 : ℝ) 1) ∧ ∀ i j, i ≠ j → x i = 0 ∨ x j = 0}

/-- The countable metric hedgehog with unit spines in `ℓ¹`. -/
public abbrev Hedgehog := ↥carrier

private theorem coordinate_continuous (i : ℕ) : Continuous (fun x : E ↦ x i) :=
  (lp.evalCLM ℝ (fun _ : ℕ ↦ ℝ) 1 i).continuous

/-- The carrier of the hedgehog is closed in `ℓ¹`. -/
public theorem closed_carrier : IsClosed carrier := by
  simp only [carrier, ofPred_and, ofPred_forall, ofPred_or]
  apply IsClosed.inter
  · exact isClosed_iInter (fun i ↦ isClosed_Icc.preimage (coordinate_continuous i))
  · exact isClosed_iInter fun i ↦ isClosed_iInter fun j ↦ isClosed_iInter fun _ : i ≠ j ↦
      (isClosed_eq (coordinate_continuous i) continuous_const).union
        (isClosed_eq (coordinate_continuous j) continuous_const)

private noncomputable def zero : Hedgehog :=
  ⟨0, fun _ ↦ ⟨le_rfl, zero_le_one⟩, fun _ _ _ ↦ Or.inl rfl⟩

private noncomputable def spine (i : ℕ) (t : unitInterval) : Hedgehog :=
  ⟨lp.single 1 i (t : ℝ), fun j ↦ by
    by_cases h : j = i
    · subst j; simp
    · rw [lp.single_apply_ne 1 i _ h]; exact ⟨le_rfl, zero_le_one⟩, fun j k hjk ↦ by
    by_cases hj : j = i
    · exact Or.inr (lp.single_apply_ne _ _ _ (hjk.symm.trans_eq hj))
    · exact Or.inl (lp.single_apply_ne _ _ _ hj)⟩

private def proj (i : ℕ) (x : Hedgehog) : unitInterval := ⟨x.val i, x.property.1 i⟩

private theorem continuous_proj (i : ℕ) : Continuous (proj i) :=
  ((coordinate_continuous i).comp continuous_subtypeVal).subtype_mk _

private theorem continuous_spine (i : ℕ) : Continuous (spine i) :=
  ((lp.isometry_single (E := fun _ : ℕ ↦ ℝ) (p := 1) i).continuous.comp
    continuous_subtypeVal).subtype_mk _

@[simp] private theorem proj_spine (i : ℕ) (t : unitInterval) : proj i (spine i t) = t :=
  Subtype.ext (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i _)

@[simp] private theorem spine_zero (i : ℕ) : spine i 0 = zero := Subtype.ext (lp.single_zero ..)

private theorem eq_spine {x : Hedgehog} {i : ℕ} (hi : proj i x ≠ 0) : x = spine i (proj i x) := by
  apply Subtype.ext
  ext j
  by_cases h : j = i
  · subst j; exact (lp.single_apply_self (E := fun _ : ℕ ↦ ℝ) 1 i _).symm
  · have hne : x.val i ≠ 0 := fun he ↦ hi (Subtype.ext he)
    exact ((x.property.2 j i h).resolve_right hne).trans
      (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i (x.val i) h).symm

private theorem exists_spine (x : Hedgehog) : ∃ i t, x = spine i t := by
  by_cases h : ∃ i, proj i x ≠ 0
  · obtain ⟨i, hi⟩ := h; exact ⟨i, _, eq_spine hi⟩
  · push Not at h
    refine ⟨0, 0, ?_⟩
    rw [spine_zero]; apply Subtype.ext; ext i; exact congrArg Subtype.val (h i)

private theorem radius (i : ℕ) (t : unitInterval) : dist (spine i t) zero = t := by
  change dist (lp.single (E := fun _ : ℕ ↦ ℝ) 1 i (t : ℝ)) 0 = _
  rw [dist_zero_right, lp.norm_single (by norm_num : (0 : ENNReal) < 1),
    Real.norm_eq_abs, abs_of_nonneg t.property.1]

private theorem cover_spines : (⋃ i, range (spine i)) = univ :=
  eq_univ_of_forall fun x ↦ by
    obtain ⟨i, t, rfl⟩ := exists_spine x
    exact mem_iUnion.2 ⟨i, mem_range_self t⟩

/-- The countable metric hedgehog is separable. -/
public theorem separable : SeparableSpace Hedgehog := by
  apply isSeparable_univ_iff.1
  rw [← cover_spines]
  exact IsSeparable.iUnion fun i ↦ isSeparable_range (continuous_spine i)

private theorem preconnected_center_ball {r : ℝ} (hr : 0 < r) :
    IsPreconnected (ball zero r) := by
  let J : Set unitInterval := {t | (t : ℝ) < r}
  have hJ : IsPreconnected J := Set.OrdConnected.isPreconnected
    ⟨fun _ _ b hb z hz ↦ lt_of_le_of_lt (show (z : ℝ) ≤ (b : ℝ) from hz.2) hb⟩
  have he : ball zero r = ⋃ i, spine i '' J := by
    ext x; constructor
    · intro hx
      obtain ⟨i, t, rfl⟩ := exists_spine x
      exact mem_iUnion.2 ⟨i, t, by simpa [J, mem_ball, radius] using hx, rfl⟩
    · intro hx
      obtain ⟨i, t, ht, rfl⟩ := mem_iUnion.1 hx
      rw [mem_ball, radius]; exact ht
  rw [he]
  exact isPreconnected_iUnion ⟨zero, mem_iInter.2 fun i ↦ ⟨0, hr, spine_zero i⟩⟩
    fun i ↦ hJ.image _ (continuous_spine i).continuousOn

/-- The countable metric hedgehog is locally connected. -/
public theorem locallyConnected : LocallyConnectedSpace Hedgehog := by
  apply locallyConnectedSpace_iff_connected_subsets.2
  intro x U hU
  by_cases hz : x = zero
  · subst x
    obtain ⟨r, hr, hsub⟩ := Metric.mem_nhds_iff.1 hU
    exact ⟨ball zero r, ball_mem_nhds _ hr, preconnected_center_ball hr, hsub⟩
  obtain ⟨i, t, rfl⟩ := exists_spine x
  have ht : 0 < t := bot_lt_iff_ne_bot.mpr fun he ↦ hz (he ▸ spine_zero i)
  have hW : spine i ⁻¹' U ∩ Ioi 0 ∈ 𝓝 t :=
    inter_mem ((continuous_spine i).continuousAt hU) (Ioi_mem_nhds ht)
  obtain ⟨J, hJ, hJc, hsub⟩ := locallyConnectedSpace_iff_connected_subsets.1
    (locallyConnectedSpace_of_orderTopology : LocallyConnectedSpace unitInterval) t _ hW
  refine ⟨spine i '' J, ?_, hJc.image _ (continuous_spine i).continuousOn,
    fun _ ⟨s, hs, he⟩ ↦ he ▸ (hsub hs).1⟩
  have hN : proj i ⁻¹' J ∈ 𝓝 (spine i t) :=
    (continuous_proj i).continuousAt (by simpa using hJ)
  refine mem_of_superset hN fun y hy ↦ ⟨proj i y, hy, (eq_spine ?_).symm⟩
  exact fun he ↦ (hsub hy).2.ne' (congrArg Subtype.val he)

/-- The countable metric hedgehog is not compact. -/
public theorem not_compact : ¬ CompactSpace Hedgehog := by
  intro h
  let U (i : ℕ) := ball zero 1 ∪ proj i ⁻¹' Ioi 0
  have ho (i) : IsOpen (U i) := isOpen_ball.union (isOpen_Ioi.preimage (continuous_proj i))
  have hcover : univ ⊆ ⋃ i, U i := by
    intro x _
    obtain ⟨i, t, rfl⟩ := exists_spine x
    apply mem_iUnion.2; use i
    by_cases ht : t = 0
    · subst t; exact Or.inl (by simp)
    · right; change 0 < proj i (spine i t); rw [proj_spine]; exact bot_lt_iff_ne_bot.mpr ht
  obtain ⟨s, hs⟩ := isCompact_univ.elim_finite_subcover U ho hcover
  obtain ⟨i, hi⟩ := s.finite_toSet.exists_notMem
  obtain ⟨j, hj⟩ := mem_iUnion.1 (hs (mem_univ (spine i 1)))
  obtain ⟨hjs, hjU⟩ := mem_iUnion.1 hj
  have hne : j ≠ i := fun he ↦ hi (he ▸ hjs)
  rcases hjU with hb | hp
  · simp [mem_ball, radius] at hb
  · have he : proj j (spine i 1) = 0 :=
      Subtype.ext (lp.single_apply_ne (E := fun _ : ℕ ↦ ℝ) 1 i _ hne)
    exact (lt_irrefl (0 : unitInterval)) (he ▸ hp)

/-- The countable metric hedgehog has the fixed-point property. -/
public theorem fpp : FixedPointProperty Hedgehog := by
  refine ⟨fun f hf ↦ ?_⟩
  by_cases hz : f zero = zero
  · exact ⟨zero, hz⟩
  obtain ⟨i, u, hu⟩ := exists_spine (f zero)
  have hne : u ≠ 0 := fun he ↦ hz (hu.trans (he ▸ spine_zero i))
  let g := proj i ∘ f ∘ spine i
  have hg : Continuous g := (continuous_proj i).comp (hf.comp (continuous_spine i))
  obtain ⟨t, ht⟩ := intermediate_value_univ₂ continuous_id hg
    (a := (0 : unitInterval)) (b := (1 : unitInterval)) bot_le le_top
  have ht0 : t ≠ 0 := by
    rintro rfl
    apply hne
    simpa [g, hu] using ht.symm
  have hproj : proj i (f (spine i t)) = t := ht.symm
  have hneproj : proj i (f (spine i t)) ≠ 0 := fun he ↦ ht0 (hproj.symm.trans he)
  exact ⟨spine i t, (eq_spine hneproj).trans (congrArg (spine i) hproj)⟩

/-- The countable metric hedgehog is completely metrizable. -/
public theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace Hedgehog := by
  have : CompleteSpace Hedgehog := closed_carrier.isComplete.completeSpace_coe
  infer_instance

/-- The countable metric hedgehog is σ-compact, as the countable union of its compact spines. -/
public theorem sigmaCompactSpace : SigmaCompactSpace Hedgehog :=
  ⟨fun i ↦ range (spine i), fun i ↦ isCompact_range (continuous_spine i), by
    ext x
    simp only [mem_iUnion, mem_range, mem_univ, iff_true]
    obtain ⟨i, u, rfl⟩ := exists_spine x
    exact ⟨i, u, rfl⟩⟩

end TopologyByExample.Spaces.CountableMetricHedgehog

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.DeletedSequenceOfIntervals
section _Consolidated_009

/-!
# The deleted sequence of intervals topology

Let `A = ⋃ₙ [1 / (2n + 1), 1 / (2n)]` (`n ≥ 1`), a union of closed intervals accumulating only
at `0`. The *deleted sequence of intervals topology* on `ℝ` is generated by the usual open sets
together with `ℝ \ A`. It agrees with the usual topology away from `0`, while the neighbourhoods
of `0` are the sets containing some `(-ε, ε) \ A`. It is the analogue of the K-topology in which
the points `1 / n` are replaced by intervals.

Indexing by `aₖ = 1 / (k + 1)` (so that the `n`-th interval is
`[a_{2n+2}, a_{2n+1}]` for `n : ℕ`), the gaps between consecutive intervals are
`(a_{2n+1}, a_{2n})`.

The topology is finer than the usual one, second countable and σ-compact; it is connected but not
locally connected at `0`, and not path connected: a path cannot leave `0` to the right, since every
interval `[0, p]` with `p > 0` meets `A`. Its regular open sets form a base (the sets `(-δ, δ) \ A`
are regular open), so it is semiregular, while the closed sets `A ∩ [0, a_{2n+1}]` show that it is
not countably paracompact.

## Main definitions

* `TopologyByExample.DeletedSequenceOfIntervals`: a type synonym for `ℝ` carrying the topology.
* `TopologyByExample.DeletedSequenceOfIntervals.aSet`: the set `A`.

## Main statements

* `TopologyByExample.DeletedSequenceOfIntervals.continuousAt_toReal_symm`: away from `0` the
  topology agrees with the usual one.
* The values of the grid: `instSecondCountableTopology`, `submetrizableSpace`,
  `instSigmaCompactSpace`, `baireSpace`, `preconnectedSpace`, `semiregularSpace`,
  `not_pathPreconnectedSpace`, `not_locallyConnectedSpace`, `not_countablyParacompactSpace`,
  `not_pseudocompactSpace`, `not_totallyPathDisconnectedSpace`.

## References

* D. Gao, answer to "Are submetrizable semiregular spaces regular?", Mathematics Stack Exchange
  question 4996886.

## Tags

deleted sequence of intervals, K-topology, semiregular, countably paracompact, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace Topology

namespace TopologyByExample

/-- The real line with the deleted sequence of intervals topology: the topology generated by the
usual open sets together with `ℝ \ A`, where `A = ⋃ₙ [1 / (2n + 1), 1 / (2n)]` (`n ≥ 1`) is
`TopologyByExample.DeletedSequenceOfIntervals.aSet`. -/
def DeletedSequenceOfIntervals : Type := ℝ

namespace DeletedSequenceOfIntervals

/-! ### The set `A` -/

/-- The points `aₖ = 1 / (k + 1)`. -/
def pt (k : ℕ) : ℝ := ((k : ℝ) + 1)⁻¹

theorem pt_pos (k : ℕ) : 0 < pt k := inv_pos.2 k.cast_add_one_pos

theorem pt_strictAnti : StrictAnti pt := fun m n hmn ↦ by
  unfold pt
  gcongr

theorem tendsto_pt : Tendsto pt atTop (𝓝 0) := by
  change Tendsto (fun n : ℕ ↦ ((n : ℝ) + 1)⁻¹) atTop (𝓝 0)
  simpa only [one_div] using tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)

/-- For every `ε > 0` there are arbitrarily late indices `k` with `aₖ < ε`. -/
theorem exists_pt_lt {ε : ℝ} (hε : 0 < ε) (N : ℕ) : ∃ k ≥ N, pt k < ε :=
  ((tendsto_pt.eventually (gt_mem_nhds hε)).and (eventually_ge_atTop N)).exists.imp
    fun _ h ↦ ⟨h.2, h.1⟩

/-- The `n`-th interval `[a_{2n+2}, a_{2n+1}]`. -/
def interval (n : ℕ) : Set ℝ := Icc (pt (2 * n + 2)) (pt (2 * n + 1))

/-- The set `A = ⋃ₙ [a_{2n+2}, a_{2n+1}] = ⋃_{n ≥ 1} [1 / (2n + 1), 1 / (2n)]`. -/
def aSet : Set ℝ := ⋃ n, interval n

theorem pos_of_mem_aSet {x : ℝ} (hx : x ∈ aSet) : 0 < x := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  exact (pt_pos _).trans_le hn.1

theorem zero_notMem_aSet : (0 : ℝ) ∉ aSet := fun h ↦ (pos_of_mem_aSet h).false

theorem pt_odd_mem_aSet (n : ℕ) : pt (2 * n + 1) ∈ aSet :=
  mem_iUnion.2 ⟨n, (pt_strictAnti (by omega : 2 * n + 1 < 2 * n + 2)).le, le_rfl⟩

/-- The gaps `(a_{2n+1}, a_{2n})` miss `A`. -/
theorem notMem_aSet_of_mem_gap {n : ℕ} {x : ℝ} (h₁ : pt (2 * n + 1) < x) (h₂ : x < pt (2 * n)) :
    x ∉ aSet := fun hx ↦ by
  obtain ⟨m, hm₁, hm₂⟩ := mem_iUnion.1 hx
  have h₃ : 2 * n < 2 * m + 2 := pt_strictAnti.lt_iff_gt.1 (hm₁.trans_lt h₂)
  have h₄ : 2 * m + 1 < 2 * n + 1 := pt_strictAnti.lt_iff_gt.1 (h₁.trans_le hm₂)
  omega

/-- The interior of each interval is a usual open set inside `A`. -/
theorem Ioo_subset_aSet (n : ℕ) : Ioo (pt (2 * n + 2)) (pt (2 * n + 1)) ⊆ aSet :=
  fun _ hx ↦ mem_iUnion.2 ⟨n, Ioo_subset_Icc_self hx⟩

/-- `A ∪ {0}` is closed in `ℝ`: it is the intersection over `N` of the closed sets
`[a_2, a_1] ∪ ⋯ ∪ [a_{2N}, a_{2N-1}] ∪ [0, a_{2N+1}]`. -/
theorem isClosed_insert_zero_aSet : IsClosed (insert 0 aSet) := by
  have : insert 0 aSet =
      ⋂ N : ℕ, ((⋃ n ∈ Finset.range N, interval n) ∪ Icc 0 (pt (2 * N + 1))) := by
    ext x
    simp only [mem_insert_iff, mem_iInter, mem_union, mem_iUnion, Finset.mem_range, exists_prop]
    constructor
    · rintro (rfl | hx) N
      · exact .inr ⟨le_rfl, (pt_pos _).le⟩
      · obtain ⟨n, hn⟩ := mem_iUnion.1 hx
        by_cases hnN : n < N
        · exact .inl ⟨n, hnN, hn⟩
        · exact .inr ⟨(pt_pos _).le.trans hn.1,
            hn.2.trans (pt_strictAnti.antitone (by omega))⟩
    · intro h
      by_cases hx : x ∈ aSet
      · exact .inr hx
      refine .inl (le_antisymm (le_of_forall_pos_le_add fun ε hε ↦ ?_) ?_)
      · obtain ⟨k, -, hk⟩ := exists_pt_lt hε 0
        rcases h k with ⟨n, -, hn⟩ | hk'
        · exact absurd (mem_iUnion.2 ⟨n, hn⟩) hx
        · linarith [hk'.2, pt_strictAnti.antitone (show k ≤ 2 * k + 1 by omega)]
      · rcases h 0 with ⟨n, hn, -⟩ | hk'
        · simp at hn
        · exact hk'.1
  rw [this]
  exact isClosed_iInter fun N ↦ (isClosed_biUnion_finset fun n _ ↦ isClosed_Icc).union isClosed_Icc

/-! ### The topology -/

/-- The identity map from the space to `ℝ`. -/
def toReal : DeletedSequenceOfIntervals ≃ ℝ := Equiv.refl ℝ

/-- The space is nonempty. -/
instance : Nonempty DeletedSequenceOfIntervals := ⟨toReal.symm 0⟩

/-- The deleted sequence of intervals topology: the coarsest topology finer than the usual one in
which `ℝ \ A` is open. -/
instance : TopologicalSpace DeletedSequenceOfIntervals :=
  induced toReal inferInstance ⊓ generateFrom {toReal ⁻¹' aSetᶜ}

/-- The topology is finer than the usual topology. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_iff_le_induced.2 inf_le_left

theorem isOpen_preimage_toReal {U : Set ℝ} (hU : IsOpen U) : IsOpen (toReal ⁻¹' U) :=
  hU.preimage continuous_toReal

theorem isOpen_compl_aSet : IsOpen (toReal ⁻¹' aSetᶜ) :=
  (inf_le_right : (inferInstance : TopologicalSpace DeletedSequenceOfIntervals) ≤ _) _
    (isOpen_generateFrom_of_mem rfl)

/-- `A` is closed. -/
theorem isClosed_aSet : IsClosed (toReal ⁻¹' aSet) :=
  isOpen_compl_iff.1 isOpen_compl_aSet

theorem nhds_eq_of_mem {x : DeletedSequenceOfIntervals} (hx : toReal x ∈ aSet) :
    𝓝 x = comap toReal (𝓝 (toReal x)) := by
  refine (nhds_inf (t₁ := induced toReal inferInstance) (t₂ := generateFrom _)).trans ?_
  rw [nhds_induced, nhds_generateFrom]
  simp [hx]

theorem nhds_eq_of_notMem {x : DeletedSequenceOfIntervals} (hx : toReal x ∉ aSet) :
    𝓝 x = comap toReal (𝓝[aSetᶜ] (toReal x)) := by
  refine (nhds_inf (t₁ := induced toReal inferInstance) (t₂ := generateFrom _)).trans ?_
  rw [nhds_induced, nhds_generateFrom, nhdsWithin, comap_inf, comap_principal]
  simp only [mem_ofPred_eq, mem_singleton_iff, and_comm (a := x ∈ _), iInf_and, iInf_iInf_eq_left]
  exact congrArg _ (iInf_pos hx)

/-- At a point outside `A`, a basic neighbourhood is a usual one minus `A`. -/
theorem nhds_basis_of_notMem {x : DeletedSequenceOfIntervals} (hx : toReal x ∉ aSet) :
    (𝓝 x).HasBasis (0 < ·) fun ε ↦ toReal ⁻¹' (Ioo (toReal x - ε) (toReal x + ε) \ aSet) := by
  rw [nhds_eq_of_notMem hx]
  exact (nhdsWithin_hasBasis (nhds_basis_Ioo_pos _) _).comap _

theorem toReal_symm_zero_notMem : toReal (toReal.symm 0) ∉ aSet := by
  simpa using zero_notMem_aSet

/-- The neighbourhoods of `0` are the sets containing some `(-ε, ε) \ A`. -/
theorem nhds_zero_basis :
    (𝓝 (toReal.symm 0)).HasBasis (0 < ·) fun ε ↦ toReal ⁻¹' (Ioo (-ε) ε \ aSet) := by
  simpa using nhds_basis_of_notMem toReal_symm_zero_notMem

/-- Away from `0`, the topology agrees with the usual topology: the identity from `ℝ` is
continuous at every `x ≠ 0`. -/
theorem continuousAt_toReal_symm {x : ℝ} (hx : x ≠ 0) : ContinuousAt toReal.symm x := by
  by_cases hA : x ∈ aSet
  · rw [ContinuousAt, nhds_eq_of_mem (by simpa using hA), tendsto_comap_iff]
    simp only [Function.comp_def, Equiv.apply_symm_apply]
    exact tendsto_id
  · rw [ContinuousAt, nhds_eq_of_notMem (by simpa using hA), tendsto_comap_iff]
    simp only [Function.comp_def, Equiv.apply_symm_apply]
    refine tendsto_nhdsWithin_iff.2 ⟨tendsto_id, ?_⟩
    filter_upwards [isClosed_insert_zero_aSet.isOpen_compl.mem_nhds (by simp [hx, hA])] with y hy
    exact fun h ↦ hy (.inr h)

/-- At a point `y ≠ 0`, every neighbourhood contains a usual neighbourhood. -/
theorem preimage_mem_nhds {y : ℝ} (hy : y ≠ 0) {s : Set DeletedSequenceOfIntervals}
    (hs : s ∈ 𝓝 (toReal.symm y)) : toReal.symm ⁻¹' s ∈ 𝓝 y :=
  continuousAt_toReal_symm hy hs

/-- Every neighbourhood of `0` contains a positive point outside `A`. -/
theorem exists_pos_mem_of_mem_nhds {V : Set DeletedSequenceOfIntervals}
    (hV : V ∈ 𝓝 (toReal.symm 0)) : ∃ p : ℝ, 0 < p ∧ p ∉ aSet ∧ toReal.symm p ∈ V := by
  obtain ⟨ε, hε, hεV⟩ := nhds_zero_basis.mem_iff.1 hV
  obtain ⟨k, -, hk⟩ := exists_pt_lt hε 0
  set p := (pt (2 * k + 1) + pt (2 * k)) / 2
  have h₁ : pt (2 * k + 1) < pt (2 * k) := pt_strictAnti (by omega)
  have h₂ : pt (2 * k) ≤ pt k := pt_strictAnti.antitone (by omega)
  have hp : p ∉ aSet :=
    notMem_aSet_of_mem_gap (n := k) (by simp only [p]; linarith) (by simp only [p]; linarith)
  have hp0 : 0 < p := by have := pt_pos (2 * k + 1); simp only [p]; linarith
  refine ⟨p, hp0, hp, hεV ?_⟩
  simp only [mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
  exact ⟨⟨by linarith, by simp only [p]; linarith⟩, hp⟩

/-! ### Values -/

/-- The space is second countable. -/
instance instSecondCountableTopology : SecondCountableTopology DeletedSequenceOfIntervals :=
  secondCountableTopology_inf (secondCountableTopology_induced _ ℝ toReal)
    (@SecondCountableTopology.mk _ (generateFrom _) ⟨_, countable_singleton _, rfl⟩)

/-- The space is Hausdorff, its topology being finer than the usual one. -/
instance instT2Space : T2Space DeletedSequenceOfIntervals :=
  .of_injective_continuous toReal.injective continuous_toReal

/-- The space is submetrizable: the usual topology of `ℝ`, carried over by the identity, is a
coarser metrizable topology. -/
theorem submetrizableSpace : SubmetrizableSpace DeletedSequenceOfIntervals := by
  refine ⟨⟨induced toReal inferInstance, continuous_iff_le_induced.1 continuous_toReal, ?_⟩⟩
  let _ : TopologicalSpace DeletedSequenceOfIntervals := induced toReal inferInstance
  exact (Topology.IsEmbedding.mk ⟨rfl⟩ toReal.injective).metrizableSpace

/-- A set that is compact in the usual topology and does not contain `0` is compact. -/
theorem isCompact_image_toReal_symm {C : Set ℝ} (hC : IsCompact C) (h0 : (0 : ℝ) ∉ C) :
    IsCompact (toReal.symm '' C) :=
  hC.image_of_continuousOn fun _ hx ↦
    (continuousAt_toReal_symm fun h ↦ h0 (h ▸ hx)).continuousWithinAt

/-- The space is σ-compact: it is the union of `{0}` and the sets
`{x | 1 / (m + 1) ≤ |x| ≤ n}`, which are compact. -/
instance instSigmaCompactSpace : SigmaCompactSpace DeletedSequenceOfIntervals := by
  refine .of_countable (insert {toReal.symm 0} (range fun p : ℕ × ℕ ↦
    toReal.symm '' {x : ℝ | ((p.1 : ℝ) + 1)⁻¹ ≤ |x| ∧ |x| ≤ p.2})) ((countable_range _).insert _)
    ?_ ?_
  · simp only [forall_mem_insert, isCompact_singleton, forall_mem_range, true_and]
    rintro ⟨m, n⟩
    refine isCompact_image_toReal_symm (isCompact_Icc.of_isClosed_subset
      ((isClosed_le continuous_const continuous_abs).inter
        (isClosed_le continuous_abs continuous_const)) fun x hx ↦ abs_le.1 hx.2) fun h ↦ ?_
    have := h.1
    rw [abs_zero] at this
    exact (inv_pos.2 m.cast_add_one_pos).not_ge this
  · refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : toReal x = 0
    · exact mem_sUnion_of_mem (by simp [← hx]) (mem_insert _ _)
    · obtain ⟨m, hm⟩ := exists_nat_one_div_lt (abs_pos.2 hx)
      obtain ⟨n, hn⟩ := exists_nat_ge |toReal x|
      refine mem_sUnion.2 ⟨_, mem_insert_of_mem _ ⟨(m, n), rfl⟩, toReal x, ⟨?_, hn⟩,
        toReal.symm_apply_apply x⟩
      rw [← one_div]
      exact hm.le

/-- The space is a Baire space: it is finer than the usual topology, and every nonempty open set
contains a nonempty usual open set (around a point other than `0`). -/
theorem baireSpace : BaireSpace DeletedSequenceOfIntervals := by
  refine baireSpace_of_continuous_of_surjective continuous_toReal toReal.surjective
    fun U hU ⟨x, hx⟩ ↦ ?_
  obtain ⟨y, hy0, hyU⟩ : ∃ y : ℝ, y ≠ 0 ∧ toReal.symm y ∈ U := by
    by_cases hx0 : toReal x = 0
    · obtain ⟨p, hp, -, hpU⟩ := exists_pos_mem_of_mem_nhds
        (by rw [← hx0, Equiv.symm_apply_apply]; exact hU.mem_nhds hx)
      exact ⟨p, hp.ne', hpU⟩
    · exact ⟨toReal x, hx0, by simpa using hx⟩
  have hnhds : toReal.symm ⁻¹' U ∈ 𝓝 y := continuousAt_toReal_symm hy0 (hU.mem_nhds hyU)
  refine ⟨interior (toReal.symm ⁻¹' U), isOpen_interior,
    ⟨y, mem_interior_iff_mem_nhds.2 hnhds⟩, fun z hz ↦ ?_⟩
  have hz' : toReal z ∈ toReal.symm ⁻¹' U := interior_subset (mem_preimage.1 hz)
  rwa [mem_preimage, Equiv.symm_apply_apply] at hz'

/-- The space is connected. The sets `(-∞, 0)` and `(0, ∞)` are connected, the topology agreeing
with the usual one away from `0`, and `0` lies in the closure of each. -/
theorem preconnectedSpace : PreconnectedSpace DeletedSequenceOfIntervals := by
  have hcont (s : Set ℝ) (hs : (0 : ℝ) ∉ s) : ContinuousOn toReal.symm s := fun x hx ↦
    (continuousAt_toReal_symm fun h ↦ hs (h ▸ hx)).continuousWithinAt
  have hpos : IsPreconnected (toReal.symm '' Ioi 0) :=
    isPreconnected_Ioi.image _ (hcont _ fun h ↦ lt_irrefl _ h)
  have hneg : IsPreconnected (toReal.symm '' Iio 0) :=
    isPreconnected_Iio.image _ (hcont _ fun h ↦ lt_irrefl _ h)
  have hpos' : toReal.symm 0 ∈ closure (toReal.symm '' Ioi 0) :=
    mem_closure_iff_nhds.2 fun V hV ↦ by
      obtain ⟨p, hp, -, hpV⟩ := exists_pos_mem_of_mem_nhds hV
      exact ⟨_, hpV, p, hp, rfl⟩
  have hneg' : toReal.symm 0 ∈ closure (toReal.symm '' Iio 0) := by
    refine (mem_closure_iff_nhds_basis nhds_zero_basis).2
      fun ε hε ↦ ⟨toReal.symm (-(ε / 2)), ⟨-(ε / 2), by simp only [mem_Iio]; linarith, rfl⟩, ?_⟩
    simp only [mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff]
    exact ⟨⟨by linarith, by linarith⟩, fun h ↦ by linarith [pos_of_mem_aSet h]⟩
  have h := (hneg.subset_closure (subset_insert _ _) (insert_subset hneg' subset_closure)).union
    (toReal.symm 0) (mem_insert _ _) (mem_insert _ _)
    (hpos.subset_closure (subset_insert _ _) (insert_subset hpos' subset_closure))
  refine ⟨?_⟩
  convert h using 1
  refine (eq_univ_of_forall fun x ↦ ?_).symm
  rcases lt_trichotomy (toReal x) 0 with hx | hx | hx
  · exact .inl (.inr ⟨toReal x, hx, by simp⟩)
  · exact .inl (.inl (by rw [← hx]; simp))
  · exact .inr (.inr ⟨toReal x, hx, by simp⟩)

/-- The space is not locally connected at `0`. A connected open set containing `0` and missing
`A` contains a positive point `p`; choosing `a_{2n+1} < p` in `A`, the open sets `(-∞, a_{2n+1})`
and `(a_{2n+1}, ∞)` would split it. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace DeletedSequenceOfIntervals := fun h ↦ by
  obtain ⟨V, hVU, hVo, h0V, hVc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 h
    (toReal.symm 0) _ (isOpen_compl_aSet.mem_nhds toReal_symm_zero_notMem)
  obtain ⟨p, hp, -, hpV⟩ := exists_pos_mem_of_mem_nhds (hVo.mem_nhds h0V)
  obtain ⟨k, -, hk⟩ := exists_pt_lt hp 0
  have hkn : pt (2 * k + 1) < p := (pt_strictAnti.antitone (by omega)).trans_lt hk
  have hA := pt_odd_mem_aSet k
  obtain ⟨z, -, hz₁, hz₂⟩ := hVc.isPreconnected _ _ (isOpen_preimage_toReal isOpen_Iio)
    (isOpen_preimage_toReal isOpen_Ioi) (fun x hx ↦ by
      rcases lt_trichotomy (toReal x) (pt (2 * k + 1)) with h | h | h
      · exact .inl h
      · exact absurd (h ▸ hA) (hVU hx)
      · exact .inr h)
    ⟨_, h0V, by simpa using pt_pos (2 * k + 1)⟩ ⟨toReal.symm p, hpV, by simpa using hkn⟩
  exact lt_asymm (show toReal z < _ from hz₁) hz₂

/-- The space is not path connected: no path joins `0` to `1`. Along a path, the set of times at
which the path is at a point `≤ 0` is closed, and it is open: near a time at which the path is at
`0` it stays in the neighbourhood `ℝ \ A` of `0`, and a connected set of reals containing `0` and a
positive point `p` contains `[0, p]`, which meets `A`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace DeletedSequenceOfIntervals := fun h ↦ by
  obtain ⟨γ⟩ := h.joined (toReal.symm 0) (toReal.symm 1)
  set g : ℝ → ℝ := fun t ↦ toReal (γ.extend t)
  have hg : Continuous g := continuous_toReal.comp γ.continuous_extend
  have hopen : IsOpen {t | g t ≤ 0} := by
    refine isOpen_iff_mem_nhds.2 fun t ht ↦ ?_
    rcases (show g t ≤ 0 from ht).lt_or_eq with hlt | heq
    · exact mem_of_superset ((isOpen_lt hg continuous_const).mem_nhds hlt) fun s hs ↦ le_of_lt hs
    · have hO : toReal ⁻¹' aSetᶜ ∈ 𝓝 (γ.extend t) :=
        isOpen_compl_aSet.mem_nhds (show g t ∉ aSet by rw [heq]; exact zero_notMem_aSet)
      obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 (γ.continuous_extend.continuousAt hO)
      refine Metric.mem_nhds_iff.2 ⟨ε, hε, fun s hs ↦ ?_⟩
      by_contra hpos
      have hpos : 0 < g s := lt_of_not_ge hpos
      obtain ⟨k, -, hk⟩ := exists_pt_lt hpos 0
      have hkn : pt (2 * k + 1) < g s := (pt_strictAnti.antitone (by omega)).trans_lt hk
      obtain ⟨u, hu, hgu⟩ := (isPreconnected_uIcc.image g hg.continuousOn).Icc_subset
        (mem_image_of_mem g left_mem_uIcc) (mem_image_of_mem g right_mem_uIcc)
        ⟨by rw [heq]; exact (pt_pos _).le, hkn.le⟩
      have hut : u ∈ Metric.ball t ε := by
        rw [Metric.mem_ball, Real.dist_eq]
        exact (abs_sub_left_of_mem_uIcc hu).trans_lt (by rwa [← Real.dist_eq])
      exact hball hut (show g u ∈ aSet from hgu ▸ pt_odd_mem_aSet k)
  have hclosed : IsClosed {t | g t ≤ 0} := isClosed_le hg continuous_const
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, by simp [g]⟩
  have h1 : g 1 ≤ 0 := show 1 ∈ {t | g t ≤ 0} from huniv ▸ mem_univ 1
  have h1' : g 1 = 1 := by simp [g]
  linarith

/-- The space is not countably paracompact. The closed sets `Fₙ = A ∩ [0, a_{2n+1}]` decrease
and have empty intersection, but every open set containing `Fₙ` contains, just to the right of
each `a_{2m+1}` with `m ≥ n`, points of the gap `(a_{2m+1}, a_{2m})`, which accumulate at `0`. -/
theorem not_countablyParacompactSpace :
    ¬CountablyParacompactSpace DeletedSequenceOfIntervals := fun _ ↦ by
  set F : ℕ → Set DeletedSequenceOfIntervals :=
    fun n ↦ toReal ⁻¹' (aSet ∩ Iic (pt (2 * n + 1)))
  have hFc (n : ℕ) : IsClosed (F n) :=
    isClosed_aSet.inter (isClosed_Iic.preimage continuous_toReal)
  have hFa : Antitone F := fun m n hmn x hx ↦
    ⟨hx.1, (show toReal x ≤ _ from hx.2).trans (pt_strictAnti.antitone (by omega))⟩
  have hF : ⋂ n, F n = ∅ := by
    refine eq_empty_of_forall_notMem fun x hx ↦ ?_
    have hpos := pos_of_mem_aSet (mem_iInter.1 hx 0).1
    obtain ⟨k, -, hk⟩ := exists_pt_lt hpos 0
    have := (mem_iInter.1 hx k).2
    have : pt (2 * k + 1) ≤ pt k := pt_strictAnti.antitone (by omega)
    simp only [mem_Iic] at *
    linarith
  obtain ⟨G, hGo, hFG, -, hG⟩ :=
    CountablyParacompactSpace.exists_open_iInter_closure_eq_empty hFc hFa hF
  have hmem : toReal.symm 0 ∈ ⋂ n, closure (G n) := mem_iInter.2 fun n ↦ by
    refine (mem_closure_iff_nhds_basis nhds_zero_basis).2 fun ε hε ↦ ?_
    obtain ⟨m, hmn, hm⟩ := exists_pt_lt hε (2 * n + 1)
    -- the point `a_{2m+1}`, with `m ≥ n` and `a_{2m+1} < ε`
    have hm' : pt (2 * m + 1) < ε := (pt_strictAnti.antitone (by omega)).trans_lt hm
    have hmF : toReal.symm (pt (2 * m + 1)) ∈ G n := hFG n
      ⟨by simpa using pt_odd_mem_aSet m, by simpa using pt_strictAnti.antitone (by omega)⟩
    obtain ⟨η, hη, hηG⟩ := Metric.mem_nhds_iff.1
      (preimage_mem_nhds (pt_pos _).ne' ((hGo n).mem_nhds hmF))
    set z := min (pt (2 * m + 1) + η / 2) ((pt (2 * m + 1) + min (pt (2 * m)) ε) / 2)
    have h₁ : pt (2 * m + 1) < pt (2 * m) := pt_strictAnti (by omega)
    have hz₁ : pt (2 * m + 1) < z := lt_min (by linarith) (by
      have := lt_min h₁ hm'; linarith)
    have hz₂ : z < pt (2 * m) := (min_le_right _ _).trans_lt (by
      have := min_le_left (pt (2 * m)) ε; have := lt_min h₁ hm'; linarith)
    have hz₃ : z < ε := (min_le_right _ _).trans_lt (by
      have := min_le_right (pt (2 * m)) ε; have := lt_min h₁ hm'; linarith)
    have hzA : z ∉ aSet := notMem_aSet_of_mem_gap hz₁ hz₂
    refine ⟨toReal.symm z, show z ∈ toReal.symm ⁻¹' G n from hηG ?_, ?_⟩
    rotate_left
    · simp only [mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
      exact ⟨⟨by linarith [pt_pos (2 * m + 1)], hz₃⟩, hzA⟩
    · rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      constructor <;> linarith [min_le_left (pt (2 * m + 1) + η / 2)
        ((pt (2 * m + 1) + min (pt (2 * m)) ε) / 2)]
  rw [hG] at hmem
  exact hmem

/-- The space is not pseudocompact: the identity to `ℝ` is an unbounded continuous real
function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DeletedSequenceOfIntervals := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨toReal, continuous_toReal⟩
  obtain ⟨x, hx⟩ := exists_gt b
  exact (hb ⟨toReal.symm x, by simp⟩).not_gt hx

/-- The space is not totally path disconnected: `t ↦ 1 + t` is a path from `1` to `2`, the
topology agreeing with the usual one away from `0`. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace DeletedSequenceOfIntervals := by
  intro ⟨h⟩
  have hcont : Continuous fun t : unitInterval ↦ toReal.symm (1 + (t : ℝ)) := by
    refine continuous_iff_continuousAt.2 fun t ↦ ?_
    have hne : (1 : ℝ) + t ≠ 0 := by have := t.property.1; linarith
    exact (continuousAt_toReal_symm hne).comp (f := fun t : unitInterval ↦ 1 + (t : ℝ))
      (continuous_const.add continuous_subtypeVal).continuousAt
  have hj : Joined (toReal.symm 1) (toReal.symm 2) :=
    ⟨{ toFun := fun t ↦ toReal.symm (1 + (t : ℝ))
       continuous_toFun := hcont
       source' := by simp
       target' := by norm_num }⟩
  have := congrArg toReal (h _ _ hj)
  norm_num at this

/-! ### Semiregularity -/

/-- If `b, c ≠ 0`, the interior of the closure of `(b, c)` lies in `(b, c)`: the closure lies in
`[b, c]`, and the endpoints have their usual neighbourhoods. -/
theorem interior_closure_Ioo_subset {b c : ℝ} (hb : b ≠ 0) (hc : c ≠ 0) :
    interior (closure (toReal ⁻¹' Ioo b c)) ⊆ toReal ⁻¹' Ioo b c := by
  have hcl : closure (toReal ⁻¹' Ioo b c) ⊆ toReal ⁻¹' Icc b c :=
    closure_minimal (preimage_mono Ioo_subset_Icc_self) (isClosed_Icc.preimage continuous_toReal)
  intro y hy
  have hy' := interior_mono hcl hy
  have hyIcc : toReal y ∈ Icc b c := mem_preimage.1 (interior_subset hy')
  have hmem : toReal ⁻¹' Icc b c ∈ 𝓝 (toReal.symm (toReal y)) := by
    rw [Equiv.symm_apply_apply]
    exact mem_interior_iff_mem_nhds.1 hy'
  refine ⟨lt_of_le_of_ne hyIcc.1 fun hby ↦ ?_, lt_of_le_of_ne hyIcc.2 fun hyc ↦ ?_⟩
  · rw [← hby] at hmem
    obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhds_iff.1 (preimage_mem_nhds hb hmem)
    have := (hεs (show b - ε / 2 ∈ Metric.ball b ε by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)).1
    simp only [Equiv.apply_symm_apply] at this
    linarith
  · rw [hyc] at hmem
    obtain ⟨ε, hε, hεs⟩ := Metric.mem_nhds_iff.1 (preimage_mem_nhds hc hmem)
    have := (hεs (show c + ε / 2 ∈ Metric.ball c ε by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)).2
    simp only [Equiv.apply_symm_apply] at this
    linarith

/-- For `b, c ≠ 0`, the interval `(b, c)` is regular open. -/
theorem interior_closure_Ioo {b c : ℝ} (hb : b ≠ 0) (hc : c ≠ 0) :
    interior (closure (toReal ⁻¹' Ioo b c)) = toReal ⁻¹' Ioo b c :=
  (interior_closure_Ioo_subset hb hc).antisymm
    (interior_maximal subset_closure (isOpen_preimage_toReal isOpen_Ioo))

/-- Every point of `A` lies in the closure of the interior of one of its intervals. -/
theorem exists_Ioo_of_mem_aSet {x : ℝ} (hx : x ∈ aSet) :
    ∃ n, x ∈ closure (Ioo (pt (2 * n + 2)) (pt (2 * n + 1))) := by
  obtain ⟨n, hn⟩ := mem_iUnion.1 hx
  exact ⟨n, by rwa [closure_Ioo (pt_strictAnti (by omega : 2 * n + 1 < 2 * n + 2)).ne]⟩

/-- For `δ > 0`, the set `(-δ, δ) \ A` is regular open. -/
theorem interior_closure_Ioo_diff {δ : ℝ} (hδ : 0 < δ) :
    interior (closure (toReal ⁻¹' (Ioo (-δ) δ \ aSet))) = toReal ⁻¹' (Ioo (-δ) δ \ aSet) := by
  set V := toReal ⁻¹' (Ioo (-δ) δ \ aSet)
  have hVo : IsOpen V := (isOpen_preimage_toReal isOpen_Ioo).inter isOpen_compl_aSet
  refine Subset.antisymm (fun y hy ↦ ?_) (interior_maximal subset_closure hVo)
  have hI : y ∈ toReal ⁻¹' Ioo (-δ) δ := interior_closure_Ioo_subset (by linarith) hδ.ne'
    (interior_mono (closure_mono (preimage_mono sdiff_subset)) hy)
  refine ⟨hI, fun hyA ↦ ?_⟩
  have hy0 : toReal y ≠ 0 := (pos_of_mem_aSet hyA).ne'
  obtain ⟨n, hn⟩ := exists_Ioo_of_mem_aSet hyA
  have hW : toReal.symm ⁻¹' interior (closure V) ∈ 𝓝 (toReal y) :=
    preimage_mem_nhds hy0 (by simpa using isOpen_interior.mem_nhds hy)
  obtain ⟨z, hzW, hzI⟩ := mem_closure_iff_nhds.1 hn _ hW
  have hz' : toReal.symm z ∈ closure V :=
    interior_subset (show toReal.symm z ∈ interior (closure V) from hzW)
  obtain ⟨w, hwO, hwV⟩ := mem_closure_iff.1 hz'
    (toReal ⁻¹' Ioo (pt (2 * n + 2)) (pt (2 * n + 1))) (isOpen_preimage_toReal isOpen_Ioo)
    (show toReal (toReal.symm z) ∈ _ by rw [Equiv.apply_symm_apply]; exact hzI)
  exact hwV.2 (Ioo_subset_aSet n hwO)

/-- The space is semiregular: the intervals `(b, c)` with `b, c ≠ 0` and the sets `(-δ, δ) \ A`
are regular open, and they form a base. -/
theorem semiregularSpace : SemiregularSpace DeletedSequenceOfIntervals := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun u (hu : interior (closure u) = u) ↦
    hu ▸ isOpen_interior) fun a u hau hu ↦ ?_⟩
  by_cases ha : toReal a = 0
  · have ha' : a = toReal.symm 0 := by rw [← ha]; simp
    subst ha'
    obtain ⟨ε, hε, hεu⟩ := nhds_zero_basis.mem_iff.1 (hu.mem_nhds hau)
    refine ⟨_, interior_closure_Ioo_diff hε, ?_, hεu⟩
    simp only [mem_preimage, Equiv.apply_symm_apply, Set.mem_sdiff, mem_Ioo]
    exact ⟨⟨by linarith, hε⟩, zero_notMem_aSet⟩
  · have hu' : toReal.symm ⁻¹' u ∈ 𝓝 (toReal a) :=
      preimage_mem_nhds ha (by rw [Equiv.symm_apply_apply]; exact hu.mem_nhds hau)
    obtain ⟨ε, hε, hεu⟩ := Metric.mem_nhds_iff.1 hu'
    set δ := min ε (|toReal a| / 2)
    have hpos : 0 < |toReal a| := abs_pos.2 ha
    have hδ : 0 < δ := lt_min hε (by linarith)
    have hδa : δ < |toReal a| := (min_le_right _ _).trans_lt (by linarith)
    have hb : toReal a - δ ≠ 0 := fun h ↦ by
      rcases abs_cases (toReal a) with ⟨h₁, -⟩ | ⟨h₁, -⟩ <;> linarith
    have hc : toReal a + δ ≠ 0 := fun h ↦ by
      rcases abs_cases (toReal a) with ⟨h₁, -⟩ | ⟨h₁, -⟩ <;> linarith
    refine ⟨_, interior_closure_Ioo hb hc, ⟨by linarith, by linarith⟩, fun y hy ↦ ?_⟩
    have : toReal y ∈ Metric.ball (toReal a) ε := by
      rw [Metric.mem_ball, Real.dist_eq, abs_lt]
      have := min_le_left ε (|toReal a| / 2)
      exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
    simpa using hεu this

end DeletedSequenceOfIntervals

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.DoubleOriginPlane
section _Consolidated_010

/-!
# The double origin plane

The double origin plane is the plane `ℝ²` with a second origin `0*`. Points other than the two
origins have their usual neighbourhoods; the origin `0` has as basic neighbourhoods `0` together
with an open upper half-disc `{(x, y) : x² + y² < r², y > 0}`, and `0*` has `0*` together with an
open lower half-disc.

We take the carrier `Option (ℝ × ℝ)`, `some z` the point `z` of the plane and `none` the second
origin `0*`, and the topology generated by the topology induced by the projection to the plane
(which sends `0*` to `0`) and the two sets `upper = {0} ∪ {y > 0}` and `lower = {0*} ∪ {y < 0}`.

It is Hausdorff, second countable, path connected, locally path connected, σ-compact,
semiregular and a Baire space; the closures of any neighbourhoods of the two origins meet, so it
is not Urysohn; and it is not pseudocompact.

## Main statements

* `TopologyByExample.DoubleOriginPlane.t2Space`, `.secondCountableTopology`,
  `.pathPreconnectedSpace`, `.locallyPathConnectedSpace`, `.sigmaCompactSpace`, `.baireSpace`,
  `.semiregularSpace`, `.not_t25Space`, `.not_pseudocompactSpace`: its values and facts.
* `TopologyByExample.DoubleOriginPlane.closure_inter_closure_nonempty`: the closures of any
  neighbourhood of `0` and any neighbourhood of `0*` meet.

## Tags

double origin topology, Hausdorff not Urysohn

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Metric

namespace TopologyByExample

/-- The *double origin plane*: the plane with a second origin `0*`, the two origins having the
upper and the lower half-discs as punctured neighbourhoods. -/
def DoubleOriginPlane : Type :=
  Option (ℝ × ℝ)

namespace DoubleOriginPlane

/-- The identification with `Option (ℝ × ℝ)`. -/
def toOption : DoubleOriginPlane ≃ Option (ℝ × ℝ) :=
  Equiv.refl _

/-- The point `z` of the plane; `pt 0` is the origin `0`. -/
def pt (z : ℝ × ℝ) : DoubleOriginPlane :=
  toOption.symm (some z)

/-- The double origin plane is nonempty. -/
instance : Nonempty DoubleOriginPlane :=
  ⟨pt 0⟩

/-- The second origin `0*`. -/
def origin' : DoubleOriginPlane :=
  toOption.symm none

/-- The projection to the plane, sending both origins to `0`. -/
def proj (q : DoubleOriginPlane) : ℝ × ℝ :=
  (toOption q).getD 0

@[simp] theorem proj_pt (z : ℝ × ℝ) : proj (pt z) = z := rfl

@[simp] theorem proj_origin' : proj origin' = 0 := rfl

theorem pt_injective : Function.Injective pt :=
  fun _ _ h ↦ by simpa using congrArg proj h

@[simp] theorem pt_ne_origin' (z : ℝ × ℝ) : pt z ≠ origin' :=
  fun h ↦ Option.some_ne_none z (toOption.symm.injective h)

/-- Every point is the second origin or a point of the plane. -/
theorem eq_origin'_or_eq_pt (q : DoubleOriginPlane) : q = origin' ∨ ∃ z, q = pt z := by
  rcases h : toOption q with _ | z
  · exact Or.inl (toOption.injective h)
  · exact Or.inr ⟨z, toOption.injective h⟩

/-- The open upper half-plane together with the origin `0`. -/
def upper : Set DoubleOriginPlane :=
  {q | ∃ z, q = pt z ∧ (z = 0 ∨ 0 < z.2)}

/-- The open lower half-plane together with the second origin `0*`. -/
def lower : Set DoubleOriginPlane :=
  {q | q = origin' ∨ ∃ z, q = pt z ∧ z.2 < 0}

@[simp] theorem pt_mem_upper {z : ℝ × ℝ} : pt z ∈ upper ↔ z = 0 ∨ 0 < z.2 := by
  constructor
  · rintro ⟨w, hw, h⟩
    rwa [pt_injective.eq_iff.1 hw]
  · exact fun h ↦ ⟨z, rfl, h⟩

@[simp] theorem pt_mem_lower {z : ℝ × ℝ} : pt z ∈ lower ↔ z.2 < 0 := by
  constructor
  · rintro (h | ⟨w, hw, h⟩)
    · exact absurd h (pt_ne_origin' z)
    · rwa [pt_injective.eq_iff.1 hw]
  · exact fun h ↦ Or.inr ⟨z, rfl, h⟩

@[simp] theorem origin'_mem_lower : origin' ∈ lower := Or.inl rfl

@[simp] theorem origin'_not_mem_upper : origin' ∉ upper := by
  rintro ⟨z, h, -⟩
  exact pt_ne_origin' z h.symm

theorem disjoint_upper_lower : Disjoint upper lower := by
  rw [disjoint_left]
  rintro q ⟨z, rfl, hz⟩ hq
  rw [pt_mem_lower] at hq
  rcases hz with rfl | hz
  · simp at hq
  · linarith

/-- The topology of the double origin plane: the coarsest finer than the one induced by the
projection to the plane in which `upper` and `lower` are open. -/
instance : TopologicalSpace DoubleOriginPlane :=
  induced proj inferInstance ⊓ generateFrom {upper, lower}

theorem continuous_proj : Continuous proj :=
  continuous_iff_le_induced.2 inf_le_left

theorem isOpen_upper : IsOpen upper :=
  (inf_le_right : (inferInstance : TopologicalSpace DoubleOriginPlane) ≤ _) _
    (isOpen_generateFrom_of_mem (by simp))

theorem isOpen_lower : IsOpen lower :=
  (inf_le_right : (inferInstance : TopologicalSpace DoubleOriginPlane) ≤ _) _
    (isOpen_generateFrom_of_mem (by simp))

/-- A map into the double origin plane is continuous if its projection to the plane is and the
preimages of `upper` and `lower` are open. -/
theorem continuous_of_proj {Y : Type*} [TopologicalSpace Y] {f : Y → DoubleOriginPlane}
    (hf : Continuous (proj ∘ f)) (hu : IsOpen (f ⁻¹' upper)) (hl : IsOpen (f ⁻¹' lower)) :
    Continuous f :=
  continuous_inf_rng.2 ⟨continuous_induced_rng.2 hf,
    continuous_generateFrom_iff.2 fun s hs ↦ by rcases hs with rfl | rfl <;> assumption⟩

theorem nhds_gen (q : DoubleOriginPlane) :
    @nhds DoubleOriginPlane (generateFrom {upper, lower}) q =
      ⨅ s ∈ {s | q ∈ s ∧ s ∈ ({upper, lower} : Set (Set DoubleOriginPlane))}, 𝓟 s :=
  nhds_generateFrom

theorem nhds_eq_inf (q : DoubleOriginPlane) :
    𝓝 q = comap proj (𝓝 (proj q)) ⊓
      @nhds DoubleOriginPlane (generateFrom {upper, lower}) q :=
  (nhds_inf (t₁ := induced proj inferInstance) (t₂ := generateFrom _)).trans
    (by rw [nhds_induced])

/-- Away from the origin, the neighbourhoods are the usual ones. -/
theorem nhds_pt {z : ℝ × ℝ} (hz : z ≠ 0) : 𝓝 (pt z) = comap proj (𝓝 z) := by
  refine le_antisymm (continuous_proj.tendsto (pt z)).le_comap ?_
  rw [nhds_eq_inf, proj_pt]
  refine le_inf le_rfl ?_
  rw [nhds_gen]
  refine le_iInf₂ fun s hs ↦ le_principal_iff.2 ?_
  obtain ⟨hs, hs'⟩ := hs
  rcases hs' with rfl | rfl
  · have hz2 : 0 < z.2 := (pt_mem_upper.1 hs).resolve_left hz
    refine mem_comap.2 ⟨{w | 0 < w.2}, (isOpen_lt continuous_const continuous_snd).mem_nhds hz2,
      fun q hq ↦ ?_⟩
    rcases eq_origin'_or_eq_pt q with rfl | ⟨w, rfl⟩
    · simp at hq
    · exact pt_mem_upper.2 (Or.inr hq)
  · have hz2 : z.2 < 0 := pt_mem_lower.1 hs
    refine mem_comap.2 ⟨{w | w.2 < 0}, (isOpen_lt continuous_snd continuous_const).mem_nhds hz2,
      fun q hq ↦ ?_⟩
    rcases eq_origin'_or_eq_pt q with rfl | ⟨w, rfl⟩
    · exact origin'_mem_lower
    · exact pt_mem_lower.2 hq

theorem nhds_origin : 𝓝 (pt 0) = comap proj (𝓝 0) ⊓ 𝓟 upper := by
  rw [nhds_eq_inf, proj_pt, nhds_gen]
  congr 1
  refine le_antisymm (iInf₂_le upper ⟨by simp, by simp⟩) (le_iInf₂ fun s hs ↦ ?_)
  obtain ⟨hs, hs'⟩ := hs
  rcases hs' with rfl | rfl
  · exact le_rfl
  · simp at hs

theorem nhds_origin' : 𝓝 origin' = comap proj (𝓝 0) ⊓ 𝓟 lower := by
  rw [nhds_eq_inf, proj_origin', nhds_gen]
  congr 1
  refine le_antisymm (iInf₂_le lower ⟨by simp, by simp⟩) (le_iInf₂ fun s hs ↦ ?_)
  obtain ⟨hs, hs'⟩ := hs
  rcases hs' with rfl | rfl
  · exact absurd hs origin'_not_mem_upper
  · exact le_rfl

/-- Neighbourhood bases: balls about the point, away from the origins; at the origins, half-balls
together with the origin. -/
theorem nhds_basis_pt {z : ℝ × ℝ} (hz : z ≠ 0) :
    (𝓝 (pt z)).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ proj ⁻¹' ball z r := by
  rw [nhds_pt hz]
  exact nhds_basis_ball.comap proj

theorem nhds_basis_origin :
    (𝓝 (pt 0)).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ proj ⁻¹' ball 0 r ∩ upper := by
  rw [nhds_origin]
  exact (nhds_basis_ball.comap proj).inf_principal upper

theorem nhds_basis_origin' :
    (𝓝 origin').HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ proj ⁻¹' ball 0 r ∩ lower := by
  rw [nhds_origin']
  exact (nhds_basis_ball.comap proj).inf_principal lower

/-! ### Maps from parts of the plane -/

/-- The plane without the origin. -/
def punctured : Set (ℝ × ℝ) := {z | z ≠ 0}

/-- The open upper half-plane with the origin. -/
def upperPlane : Set (ℝ × ℝ) := {z | z = 0 ∨ 0 < z.2}

/-- The open lower half-plane with the origin. -/
def lowerPlane : Set (ℝ × ℝ) := {z | z = 0 ∨ z.2 < 0}

/-- The map from the plane sending `0` to the second origin `0*`. -/
noncomputable def ptLower (z : ℝ × ℝ) : DoubleOriginPlane :=
  open Classical in if z = 0 then origin' else pt z

@[simp] theorem proj_ptLower (z : ℝ × ℝ) : proj (ptLower z) = z := by
  unfold ptLower
  split_ifs with h
  · simp [h]
  · rfl

theorem continuousOn_pt_punctured : ContinuousOn pt punctured := by
  rw [continuousOn_iff_continuous_domRestrict]
  refine continuous_of_proj (continuous_subtypeVal) ?_ ?_
  · have : punctured.domRestrict pt ⁻¹' upper = Subtype.val ⁻¹' {w : ℝ × ℝ | 0 < w.2} := by
      ext ⟨z, hz⟩
      simp only [mem_preimage, domRestrict_apply, pt_mem_upper, mem_ofPred_eq]
      exact or_iff_right hz
    rw [this]
    exact (isOpen_lt continuous_const continuous_snd).preimage continuous_subtypeVal
  · have : punctured.domRestrict pt ⁻¹' lower = Subtype.val ⁻¹' {w : ℝ × ℝ | w.2 < 0} := by
      ext ⟨z, hz⟩
      simp
    rw [this]
    exact (isOpen_lt continuous_snd continuous_const).preimage continuous_subtypeVal

theorem continuousOn_pt_upperPlane : ContinuousOn pt upperPlane := by
  rw [continuousOn_iff_continuous_domRestrict]
  refine continuous_of_proj (continuous_subtypeVal) ?_ ?_
  · convert isOpen_univ using 1
    ext ⟨z, hz⟩
    simp only [mem_preimage, domRestrict_apply, pt_mem_upper, mem_univ, iff_true]
    exact hz
  · convert isOpen_empty using 1
    ext ⟨z, hz⟩
    simp only [mem_preimage, domRestrict_apply, pt_mem_lower, mem_empty_iff_false, iff_false,
      not_lt]
    rcases hz with rfl | hz
    · simp
    · exact hz.le

theorem continuousOn_ptLower_lowerPlane : ContinuousOn ptLower lowerPlane := by
  rw [continuousOn_iff_continuous_domRestrict]
  refine continuous_of_proj ?_ ?_ ?_
  · convert continuous_subtypeVal using 1
    ext1 z
    simp
  · convert isOpen_empty using 1
    ext ⟨z, hz⟩
    simp only [mem_preimage, domRestrict_apply, mem_empty_iff_false, iff_false]
    unfold ptLower
    split_ifs with h
    · exact origin'_not_mem_upper
    · rw [pt_mem_upper]
      rintro (h' | h')
      · exact h h'
      · exact (lt_asymm h' (hz.resolve_left h))
  · convert isOpen_univ using 1
    ext ⟨z, hz⟩
    simp only [mem_preimage, domRestrict_apply, mem_univ, iff_true]
    unfold ptLower
    split_ifs with h
    · exact origin'_mem_lower
    · exact pt_mem_lower.2 (hz.resolve_left h)

theorem convex_upperPlane : Convex ℝ upperPlane := by
  intro a ha b hb s t hs ht hst
  rcases ha with rfl | ha <;> rcases hb with rfl | hb
  · left; simp
  · rcases ht.eq_or_lt with rfl | ht
    · left; simp
    · right; simp only [smul_zero, zero_add, Prod.smul_snd, smul_eq_mul]; positivity
  · rcases hs.eq_or_lt with rfl | hs
    · left; simp
    · right; simp only [smul_zero, add_zero, Prod.smul_snd, smul_eq_mul]; positivity
  · right
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    rcases hs.eq_or_lt with rfl | hs
    · simp only [zero_add] at hst; subst hst; simpa using hb
    · positivity

theorem convex_lowerPlane : Convex ℝ lowerPlane := by
  intro a ha b hb s t hs ht hst
  rcases ha with rfl | ha <;> rcases hb with rfl | hb
  · left; simp
  · rcases ht.eq_or_lt with rfl | ht
    · left; simp
    · right; simp only [smul_zero, zero_add, Prod.smul_snd, smul_eq_mul]
      exact mul_neg_of_pos_of_neg ht hb
  · rcases hs.eq_or_lt with rfl | hs
    · left; simp
    · right; simp only [smul_zero, add_zero, Prod.smul_snd, smul_eq_mul]
      exact mul_neg_of_pos_of_neg hs ha
  · right
    simp only [Prod.snd_add, Prod.smul_snd, smul_eq_mul]
    rcases hs.eq_or_lt with rfl | hs
    · simp only [zero_add] at hst; subst hst; simpa using hb
    · nlinarith [mul_neg_of_pos_of_neg hs ha]

theorem preimage_ball_eq_image {z : ℝ × ℝ} {r : ℝ} (h : (0 : ℝ × ℝ) ∉ ball z r) :
    proj ⁻¹' ball z r = pt '' ball z r := by
  ext q
  rcases eq_origin'_or_eq_pt q with rfl | ⟨w, rfl⟩
  · simp only [mem_preimage, proj_origin', mem_image, pt_ne_origin', and_false, exists_false,
      iff_false]
    exact h
  · simp [pt_injective.eq_iff]

theorem preimage_ball_inter_upper (r : ℝ) :
    proj ⁻¹' ball 0 r ∩ upper = pt '' (ball 0 r ∩ upperPlane) := by
  ext q
  rcases eq_origin'_or_eq_pt q with rfl | ⟨w, rfl⟩
  · simp
  · simp [pt_injective.eq_iff, upperPlane]

theorem preimage_ball_inter_lower (r : ℝ) :
    proj ⁻¹' ball 0 r ∩ lower = ptLower '' (ball 0 r ∩ lowerPlane) := by
  ext q
  constructor
  · rintro ⟨hq, hql⟩
    rcases eq_origin'_or_eq_pt q with rfl | ⟨w, rfl⟩
    · exact ⟨0, ⟨by simpa using hq, Or.inl rfl⟩, by simp [ptLower]⟩
    · refine ⟨w, ⟨hq, Or.inr (pt_mem_lower.1 hql)⟩, ?_⟩
      have : w ≠ 0 := by rintro rfl; simp at hql
      simp [ptLower, this]
  · rintro ⟨w, ⟨hw, hwl⟩, rfl⟩
    refine ⟨by simpa using hw, ?_⟩
    unfold ptLower
    split_ifs with h
    · exact origin'_mem_lower
    · exact pt_mem_lower.2 (hwl.resolve_left h)

/-! ### Values -/

/-- The double origin plane is Hausdorff. -/
theorem t2Space : T2Space DoubleOriginPlane := by
  refine ⟨fun q r hqr ↦ ?_⟩
  by_cases hp : proj q = proj r
  · have key : ∀ z, pt z = q → r = origin' → ∃ u v, IsOpen u ∧ IsOpen v ∧ q ∈ u ∧ r ∈ v ∧
        Disjoint u v := by
      rintro z rfl rfl
      have hz : z = 0 := by simpa using hp
      subst hz
      exact ⟨upper, lower, isOpen_upper, isOpen_lower, by simp, origin'_mem_lower,
        disjoint_upper_lower⟩
    rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩ <;>
      rcases eq_origin'_or_eq_pt r with rfl | ⟨w, rfl⟩
    · exact absurd rfl hqr
    · have hw : w = 0 := by simpa using hp.symm
      subst hw
      exact ⟨lower, upper, isOpen_lower, isOpen_upper, origin'_mem_lower, by simp,
        disjoint_upper_lower.symm⟩
    · exact key z rfl rfl
    · exact absurd (congrArg pt (by simpa using hp)) hqr
  · obtain ⟨u, v, hu, hv, hqu, hrv, huv⟩ := t2_separation hp
    exact ⟨proj ⁻¹' u, proj ⁻¹' v, hu.preimage continuous_proj, hv.preimage continuous_proj,
      hqu, hrv, huv.preimage proj⟩

/-- The double origin plane is second countable. -/
theorem secondCountableTopology : SecondCountableTopology DoubleOriginPlane :=
  secondCountableTopology_inf (secondCountableTopology_induced _ _ proj)
    (@SecondCountableTopology.mk _ (generateFrom _) ⟨_, toFinite _ |>.countable, rfl⟩)

/-- The double origin plane is not pseudocompact: the first coordinate is unbounded. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace DoubleOriginPlane := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨fun q ↦ (proj q).1, continuous_fst.comp continuous_proj⟩
  have : b + 1 ≤ b := hb ⟨pt (b + 1, 0), rfl⟩
  linarith

theorem punctured_eq : punctured = {0}ᶜ := by
  ext z
  simp [punctured]

theorem isOpen_punctured : IsOpen punctured :=
  punctured_eq ▸ isOpen_compl_singleton

theorem ball_subset_punctured {z : ℝ × ℝ} {r : ℝ} (h : (0 : ℝ × ℝ) ∉ ball z r) :
    ball z r ⊆ punctured := fun _ hw hw0 ↦ h (hw0 ▸ hw)

theorem zero_not_mem_ball {z : ℝ × ℝ} {r : ℝ} (hr : r ≤ ‖z‖) : (0 : ℝ × ℝ) ∉ ball z r := by
  rw [mem_ball, dist_comm, dist_zero_right, not_lt]
  exact hr

/-- The double origin plane is path connected: the points away from the origins form a path
connected set, and each origin is joined to it through its half-plane. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace DoubleOriginPlane := by
  have hrank : 1 < Module.rank ℝ (ℝ × ℝ) := by
    rw [rank_prod', Module.rank_self]
    norm_num
  have hP : IsPathConnected punctured :=
    punctured_eq ▸ isPathConnected_compl_singleton_of_one_lt_rank hrank 0
  have hpunct : ∀ z ∈ punctured, ∀ w ∈ punctured, Joined (pt z) (pt w) := fun z hz w hw ↦
    ((hP.joinedIn z hz w hw).map continuousOn_pt_punctured).joined
  have h1 : ((0 : ℝ), (1 : ℝ)) ∈ punctured := by simp [punctured]
  have h2 : ((0 : ℝ), (-1 : ℝ)) ∈ punctured := by simp [punctured]
  have hup : Joined (pt 0) (pt (0, 1)) :=
    ((convex_upperPlane.isPathConnected ⟨0, Or.inl rfl⟩).joinedIn 0 (Or.inl rfl) (0, 1)
      (Or.inr one_pos) |>.map continuousOn_pt_upperPlane).joined
  have hlow : Joined origin' (pt (0, -1)) := by
    have := ((convex_lowerPlane.isPathConnected ⟨0, Or.inl rfl⟩).joinedIn 0 (Or.inl rfl) (0, -1)
      (Or.inr (by norm_num)) |>.map continuousOn_ptLower_lowerPlane).joined
    simpa [ptLower] using this
  have hall : ∀ q, Joined q (pt (0, 1)) := fun q ↦ by
    rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
    · exact hlow.trans (hpunct _ h2 _ h1)
    · by_cases hz : z = 0
      · subst hz
        exact hup
      · exact hpunct z hz _ h1
  exact ⟨fun q r ↦ (hall q).trans (hall r).symm⟩

/-- The double origin plane is locally path connected: balls away from the origins and half-balls
at the origins are path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace DoubleOriginPlane := by
  refine ⟨fun q ↦ ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨s, hs, hst⟩ ↦ mem_of_superset hs.1 hst⟩⟩⟩
  rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
  · obtain ⟨r, hr, hrt⟩ := nhds_basis_origin'.mem_iff.1 ht
    refine ⟨_, ⟨nhds_basis_origin'.mem_of_mem hr, ?_⟩, hrt⟩
    rw [preimage_ball_inter_lower]
    exact ((convex_ball 0 r).inter convex_lowerPlane).isPathConnected
      ⟨0, mem_ball_self hr, Or.inl rfl⟩ |>.image'
      (continuousOn_ptLower_lowerPlane.mono inter_subset_right)
  · by_cases hz : z = 0
    · subst hz
      obtain ⟨r, hr, hrt⟩ := nhds_basis_origin.mem_iff.1 ht
      refine ⟨_, ⟨nhds_basis_origin.mem_of_mem hr, ?_⟩, hrt⟩
      rw [preimage_ball_inter_upper]
      exact ((convex_ball 0 r).inter convex_upperPlane).isPathConnected
        ⟨0, mem_ball_self hr, Or.inl rfl⟩ |>.image'
        (continuousOn_pt_upperPlane.mono inter_subset_right)
    · obtain ⟨r, hr, hrt⟩ := (nhds_basis_pt hz).mem_iff.1 ht
      have hρ : 0 < min r ‖z‖ := lt_min hr (norm_pos_iff.2 hz)
      have h0 := zero_not_mem_ball (z := z) (min_le_right r ‖z‖)
      refine ⟨proj ⁻¹' ball z (min r ‖z‖), ⟨(nhds_basis_pt hz).mem_of_mem hρ, ?_⟩,
        (preimage_mono (ball_subset_ball (min_le_left _ _))).trans hrt⟩
      rw [preimage_ball_eq_image h0]
      exact (convex_ball z _).isPathConnected (nonempty_ball.2 hρ) |>.image'
        (continuousOn_pt_punctured.mono (ball_subset_punctured h0))

/-- The double origin plane is σ-compact: it is covered by the images of the closed cones
`|x| ≤ y` and `|x| ≤ -y` and of the closed annuli about the origin. -/
theorem sigmaCompactSpace : SigmaCompactSpace DoubleOriginPlane := by
  set Cu : Set (ℝ × ℝ) := {z | |z.1| ≤ z.2}
  set Cl : Set (ℝ × ℝ) := {z | |z.1| ≤ -z.2}
  have hCu : IsClosed Cu := isClosed_le (continuous_abs.comp continuous_fst) continuous_snd
  have hCl : IsClosed Cl := isClosed_le (continuous_abs.comp continuous_fst) continuous_snd.neg
  have hCuP : Cu ⊆ upperPlane := fun z hz ↦ by
    rcases (abs_nonneg z.1).trans hz |>.eq_or_lt with h | h
    · left
      have : z.1 = 0 := abs_eq_zero.1 (le_antisymm (h ▸ hz) (abs_nonneg _))
      exact Prod.ext this h.symm
    · exact Or.inr h
  have hClP : Cl ⊆ lowerPlane := fun z hz ↦ by
    rcases (abs_nonneg z.1).trans hz |>.eq_or_lt with h | h
    · left
      have : z.1 = 0 := abs_eq_zero.1 (le_antisymm (h ▸ hz) (abs_nonneg _))
      exact Prod.ext this (neg_eq_zero.1 h.symm)
    · exact Or.inr (neg_pos.1 h)
  set A : ℕ → Set (ℝ × ℝ) := fun n ↦ closedBall 0 n ∩ {z | ((n : ℝ) + 1)⁻¹ ≤ ‖z‖}
  have hA : ∀ n, IsCompact (A n) := fun n ↦
    (isCompact_closedBall 0 _).inter_right (isClosed_le continuous_const continuous_norm)
  have hAP : ∀ n, A n ⊆ punctured := fun n z hz hz0 ↦ by
    have := hz.2
    rw [mem_ofPred_eq, hz0, norm_zero] at this
    exact (not_le.2 (by positivity)) this
  refine ⟨⟨fun n ↦ ptLower '' (Cl ∩ closedBall 0 n) ∪ pt '' (Cu ∩ closedBall 0 n) ∪
    pt '' A n, fun n ↦ ?_, ?_⟩⟩
  · refine (IsCompact.union ?_ ?_).union ?_
    · exact ((isCompact_closedBall 0 _).inter_left hCl).image_of_continuousOn
        (continuousOn_ptLower_lowerPlane.mono (inter_subset_left.trans hClP))
    · exact ((isCompact_closedBall 0 _).inter_left hCu).image_of_continuousOn
        (continuousOn_pt_upperPlane.mono (inter_subset_left.trans hCuP))
    · exact (hA n).image_of_continuousOn (continuousOn_pt_punctured.mono (hAP n))
  · refine eq_univ_of_forall fun q ↦ mem_iUnion.2 ?_
    rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
    · exact ⟨0, Or.inl (Or.inl ⟨0, ⟨by simp [Cl], by simp⟩, by simp [ptLower]⟩)⟩
    · by_cases hz : z = 0
      · subst hz
        exact ⟨0, Or.inl (Or.inr ⟨0, ⟨by simp [Cu], by simp⟩, rfl⟩)⟩
      · have hpos : 0 < ‖z‖ := norm_pos_iff.2 hz
        refine ⟨⌈max ‖z‖ ‖z‖⁻¹⌉₊, Or.inr ⟨z, ⟨?_, ?_⟩, rfl⟩⟩
        · rw [mem_closedBall, dist_zero_right]
          exact (le_max_left _ _).trans (Nat.le_ceil _)
        · rw [mem_ofPred_eq, inv_le_comm₀ (by positivity) hpos]
          exact (le_max_right _ _).trans
            ((Nat.le_ceil _).trans (le_add_of_nonneg_right zero_le_one))

/-- The points away from the origins, as a map from the punctured plane. -/
def away : punctured → DoubleOriginPlane :=
  punctured.domRestrict pt

theorem isOpenEmbedding_away : IsOpenEmbedding away := by
  refine .of_continuous_injective_isOpenMap
    (continuousOn_iff_continuous_domRestrict.1 continuousOn_pt_punctured)
    (fun z w h ↦ Subtype.ext (pt_injective h)) fun V hV ↦ ?_
  have hV' : IsOpen (((↑) : punctured → ℝ × ℝ) '' V) := isOpen_punctured.isOpenMap_subtypeVal V hV
  have : away '' V = proj ⁻¹' (((↑) : punctured → ℝ × ℝ) '' V) := by
    ext q
    constructor
    · rintro ⟨z, hz, rfl⟩
      exact ⟨z, hz, rfl⟩
    · rintro ⟨w, hw, hq⟩
      rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
      · exact absurd (hq.trans proj_origin') w.property
      · exact ⟨w, hw, by simp only [proj_pt] at hq; simp [away, hq]⟩
  rw [this]
  exact hV'.preimage continuous_proj

theorem dense_range_away : Dense (range away) := by
  refine dense_iff_closure_eq.2 (eq_univ_of_forall fun q ↦ ?_)
  rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
  · refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
    obtain ⟨r, hr, hrU⟩ := nhds_basis_origin'.mem_iff.1 hU
    have hw : ((0 : ℝ), -(r / 2)) ∈ punctured := by simp [punctured, hr.ne']
    refine ⟨pt (0, -(r / 2)), hrU ⟨?_, pt_mem_lower.2 (by simp; linarith)⟩, ⟨_, hw⟩, rfl⟩
    simp [Prod.norm_def, abs_of_pos hr]
    linarith
  · by_cases hz : z = 0
    · subst hz
      refine mem_closure_iff_nhds.2 fun U hU ↦ ?_
      obtain ⟨r, hr, hrU⟩ := nhds_basis_origin.mem_iff.1 hU
      have hw : ((0 : ℝ), r / 2) ∈ punctured := by simp [punctured, hr.ne']
      refine ⟨pt (0, r / 2), hrU ⟨?_, pt_mem_upper.2 (Or.inr (by simp; linarith))⟩, ⟨_, hw⟩, rfl⟩
      simp [Prod.norm_def, abs_of_pos hr]
      linarith
    · exact subset_closure ⟨⟨z, hz⟩, rfl⟩

/-- The double origin plane is a Baire space: the points away from the origins form a dense open
copy of the punctured plane. -/
theorem baireSpace : BaireSpace DoubleOriginPlane := by
  have := isOpen_punctured.locallyCompactSpace
  have : BaireSpace (range away) := isOpenEmbedding_away.isEmbedding.toHomeomorph.baireSpace
  exact baireSpace_of_isOpen_of_dense isOpenEmbedding_away.isOpen_range dense_range_away

/-- An open set `V` is regular open if it lies in a closed set `F` every interior point of which
lies in `V`. -/
theorem interior_closure_eq_of_subset_isClosed {X : Type*} [TopologicalSpace X] {V F : Set X}
    (hV : IsOpen V) (hF : IsClosed F) (hVF : V ⊆ F) (h : ∀ q, F ∈ 𝓝 q → q ∈ V) :
    interior (closure V) = V :=
  subset_antisymm (fun q hq ↦ h q (mem_of_superset (mem_interior_iff_mem_nhds.1 hq)
    (closure_minimal hVF hF))) (interior_maximal subset_closure hV)

/-- Away from the origins, a set that is a neighbourhood of `pt w` contains a neighbourhood of `w`
in the plane, through the projection. -/
theorem mem_nhds_of_preimage {w : ℝ × ℝ} (hw : w ≠ 0) {D : Set (ℝ × ℝ)} {F : Set DoubleOriginPlane}
    (hF : F ∈ 𝓝 (pt w)) (hFD : ∀ y, pt y ∈ F → y ∈ D) : D ∈ 𝓝 w := by
  rw [nhds_pt hw] at hF
  obtain ⟨t, ht, htF⟩ := mem_comap.1 hF
  exact mem_of_superset ht fun y hy ↦ hFD y (htF hy)

/-- A point of the plane with a neighbourhood in `{y ≥ 0}` lies in the open upper half-plane. -/
theorem snd_pos_of_mem_nhds {w : ℝ × ℝ} (h : {z : ℝ × ℝ | 0 ≤ z.2} ∈ 𝓝 w) : 0 < w.2 := by
  have : Ici (0 : ℝ) ∈ 𝓝 w.2 :=
    mem_of_superset (isOpenMap_snd.image_mem_nhds h) (by rintro _ ⟨z, hz, rfl⟩; exact hz)
  rw [← mem_interior_iff_mem_nhds, interior_Ici] at this
  exact this

/-- A point of the plane with a neighbourhood in `{y ≤ 0}` lies in the open lower half-plane. -/
theorem snd_neg_of_mem_nhds {w : ℝ × ℝ} (h : {z : ℝ × ℝ | z.2 ≤ 0} ∈ 𝓝 w) : w.2 < 0 := by
  have : Iic (0 : ℝ) ∈ 𝓝 w.2 :=
    mem_of_superset (isOpenMap_snd.image_mem_nhds h) (by rintro _ ⟨z, hz, rfl⟩; exact hz)
  rw [← mem_interior_iff_mem_nhds, interior_Iic] at this
  exact this

theorem mem_ball_of_mem_nhds {w z : ℝ × ℝ} {r : ℝ} (hr : r ≠ 0) (h : closedBall z r ∈ 𝓝 w) :
    w ∈ ball z r := by
  rw [← interior_closedBall z hr]
  exact mem_interior_iff_mem_nhds.2 h

/-- The double origin plane is semiregular: balls away from the origins and half-balls at the
origins are regular open. -/
theorem semiregularSpace : SemiregularSpace DoubleOriginPlane := by
  refine ⟨isTopologicalBasis_of_isOpen_of_nhds (fun u hu ↦ hu ▸ isOpen_interior)
    fun q u hqu hu ↦ ?_⟩
  rcases eq_origin'_or_eq_pt q with rfl | ⟨z, rfl⟩
  · obtain ⟨r, hr, hru⟩ := nhds_basis_origin'.mem_iff.1 (hu.mem_nhds hqu)
    refine ⟨_, ?_, nhds_basis_origin'.mem_of_mem hr |> mem_of_mem_nhds, hru⟩
    refine interior_closure_eq_of_subset_isClosed
      (F := proj ⁻¹' (closedBall 0 r ∩ {z | z.2 ≤ 0}) ∩ upperᶜ)
      ((isOpen_ball.preimage continuous_proj).inter isOpen_lower)
      (((isClosed_closedBall.inter (isClosed_le continuous_snd continuous_const)).preimage
        continuous_proj).inter isOpen_upper.isClosed_compl) ?_ fun q' hq' ↦ ?_
    · rintro q' ⟨hb, hl⟩
      refine ⟨⟨ball_subset_closedBall hb, ?_⟩, fun hu' ↦ disjoint_upper_lower.le_bot ⟨hu', hl⟩⟩
      rcases hl with rfl | ⟨w, rfl, hw⟩
      · simp
      · exact hw.le
    · have hq'F := mem_of_mem_nhds hq'
      rcases eq_origin'_or_eq_pt q' with rfl | ⟨w, rfl⟩
      · exact ⟨by simpa using hr, origin'_mem_lower⟩
      · have hw : w ≠ 0 := by rintro rfl; exact hq'F.2 (by simp)
        have hD := mem_nhds_of_preimage (D := closedBall 0 r ∩ {z | z.2 ≤ 0}) hw hq'
          fun y hy ↦ hy.1
        exact ⟨mem_ball_of_mem_nhds hr.ne' (mem_of_superset hD inter_subset_left),
          pt_mem_lower.2 (snd_neg_of_mem_nhds (mem_of_superset hD inter_subset_right))⟩
  · by_cases hz : z = 0
    · subst hz
      obtain ⟨r, hr, hru⟩ := nhds_basis_origin.mem_iff.1 (hu.mem_nhds hqu)
      refine ⟨_, ?_, nhds_basis_origin.mem_of_mem hr |> mem_of_mem_nhds, hru⟩
      refine interior_closure_eq_of_subset_isClosed
        (F := proj ⁻¹' (closedBall 0 r ∩ {z | 0 ≤ z.2}) ∩ lowerᶜ)
        ((isOpen_ball.preimage continuous_proj).inter isOpen_upper)
        (((isClosed_closedBall.inter (isClosed_le continuous_const continuous_snd)).preimage
          continuous_proj).inter isOpen_lower.isClosed_compl) ?_ fun q' hq' ↦ ?_
      · rintro q' ⟨hb, hl⟩
        refine ⟨⟨ball_subset_closedBall hb, ?_⟩, fun hl' ↦ disjoint_upper_lower.le_bot ⟨hl, hl'⟩⟩
        obtain ⟨w, rfl, hw⟩ := hl
        rcases hw with rfl | hw
        · simp
        · exact hw.le
      · have hq'F := mem_of_mem_nhds hq'
        rcases eq_origin'_or_eq_pt q' with rfl | ⟨w, rfl⟩
        · exact absurd origin'_mem_lower hq'F.2
        · by_cases hw : w = 0
          · subst hw
            exact ⟨by simpa using hr, by simp⟩
          · have hD := mem_nhds_of_preimage (D := closedBall 0 r ∩ {z | 0 ≤ z.2}) hw hq'
              fun y hy ↦ hy.1
            exact ⟨mem_ball_of_mem_nhds hr.ne' (mem_of_superset hD inter_subset_left),
              pt_mem_upper.2 (Or.inr (snd_pos_of_mem_nhds (mem_of_superset hD inter_subset_right)))⟩
    · obtain ⟨r, hr, hru⟩ := (nhds_basis_pt hz).mem_iff.1 (hu.mem_nhds hqu)
      set ρ := min r ‖z‖ / 2
      have hρ : 0 < ρ := by have := norm_pos_iff.2 hz; positivity
      have hρz : ρ < ‖z‖ := by
        have := norm_pos_iff.2 hz
        have := min_le_right r ‖z‖
        simp only [ρ]
        linarith
      have hρr : ρ < r := by
        have := min_le_left r ‖z‖
        simp only [ρ]
        linarith
      refine ⟨proj ⁻¹' ball z ρ, ?_, by simpa using hρ,
        (preimage_mono (ball_subset_ball hρr.le)).trans hru⟩
      refine interior_closure_eq_of_subset_isClosed (isOpen_ball.preimage continuous_proj)
        (isClosed_closedBall.preimage continuous_proj)
        (preimage_mono ball_subset_closedBall) fun q' hq' ↦ ?_
      have hq'F : proj q' ∈ closedBall z ρ :=
        (mem_of_mem_nhds hq' : q' ∈ proj ⁻¹' closedBall z ρ)
      have h0 : proj q' ≠ 0 := by
        rintro h
        rw [h, mem_closedBall, dist_comm, dist_zero_right] at hq'F
        linarith
      rcases eq_origin'_or_eq_pt q' with rfl | ⟨w, rfl⟩
      · simp at h0
      · rw [proj_pt] at h0
        exact mem_ball_of_mem_nhds hρ.ne' (mem_nhds_of_preimage h0 hq' fun y hy ↦ hy)

/-- The closures of any neighbourhood of `0` and any neighbourhood of `0*` meet: both contain
points `(ρ, 0)` of the `x`-axis close to the origin. -/
theorem closure_inter_closure_nonempty {U W : Set DoubleOriginPlane} (hU : U ∈ 𝓝 (pt 0))
    (hW : W ∈ 𝓝 origin') : (closure U ∩ closure W).Nonempty := by
  obtain ⟨r, hr, hrU⟩ := nhds_basis_origin.mem_iff.1 hU
  obtain ⟨s, hs, hsW⟩ := nhds_basis_origin'.mem_iff.1 hW
  set ρ := min r s / 2
  have hρ : 0 < ρ := by positivity
  have hρr : ρ < r := by have := min_le_left r s; simp only [ρ]; linarith
  have hρs : ρ < s := by have := min_le_right r s; simp only [ρ]; linarith
  have ha : ((ρ, 0) : ℝ × ℝ) ≠ 0 := by simp [Prod.ext_iff, hρ.ne']
  -- points `(ρ, ±ε)` with `ε` small lie in `U` and in `W` and near `(ρ, 0)`
  have key : ∀ (δ : ℝ), 0 < δ → ∀ t : ℝ, |t| = min δ ρ / 2 →
      ((ρ, t) : ℝ × ℝ) ∈ ball (ρ, 0) δ ∧ ‖((ρ, t) : ℝ × ℝ)‖ < min r s := by
    intro δ hδ t ht
    have hm : 0 < min δ ρ := lt_min hδ hρ
    have h1 : |t| < δ := by rw [ht]; linarith [min_le_left δ ρ]
    have h2 : |t| < ρ := by rw [ht]; linarith [min_le_right δ ρ]
    refine ⟨?_, ?_⟩
    · rw [mem_ball, Prod.dist_eq]
      simpa [Real.dist_eq] using h1
    · rw [Prod.norm_def]
      simp only [Real.norm_eq_abs, abs_of_pos hρ]
      refine max_lt ?_ ?_
      · simp only [ρ]; linarith [lt_min hr hs]
      · simp only [ρ] at h2 ⊢; linarith [lt_min hr hs]
  refine ⟨pt (ρ, 0), mem_closure_iff_nhds.2 fun N hN ↦ ?_, mem_closure_iff_nhds.2 fun N hN ↦ ?_⟩
  · obtain ⟨δ, hδ, hδN⟩ := (nhds_basis_pt ha).mem_iff.1 hN
    have hε : 0 < min δ ρ / 2 := by have := lt_min hδ hρ; positivity
    obtain ⟨h1, h2⟩ := key δ hδ (min δ ρ / 2) (abs_of_pos hε)
    refine ⟨pt (ρ, min δ ρ / 2), hδN h1, hrU ⟨?_, pt_mem_upper.2 (Or.inr hε)⟩⟩
    rw [mem_preimage, proj_pt, mem_ball, dist_zero_right]
    exact h2.trans_le (min_le_left _ _)
  · obtain ⟨δ, hδ, hδN⟩ := (nhds_basis_pt ha).mem_iff.1 hN
    have hε : 0 < min δ ρ / 2 := by have := lt_min hδ hρ; positivity
    obtain ⟨h1, h2⟩ := key δ hδ (-(min δ ρ / 2)) (by rw [abs_neg, abs_of_pos hε])
    refine ⟨pt (ρ, -(min δ ρ / 2)), hδN h1, hsW ⟨?_, pt_mem_lower.2 (by simpa using hε)⟩⟩
    rw [mem_preimage, proj_pt, mem_ball, dist_zero_right]
    exact h2.trans_le (min_le_right _ _)

/-- The double origin plane is not Urysohn: the two origins have no neighbourhoods with disjoint
closures. -/
theorem not_t25Space : ¬T25Space DoubleOriginPlane := by
  intro _
  have hd := disjoint_lift'_closure_nhds.2 (pt_ne_origin' 0)
  obtain ⟨U, hU, W, hW, hUW⟩ :=
    ((𝓝 (pt 0)).basis_sets.lift'_closure.disjoint_iff (𝓝 origin').basis_sets.lift'_closure).1 hd
  obtain ⟨x, hx⟩ := closure_inter_closure_nonempty hU hW
  exact hUW.le_bot hx

end DoubleOriginPlane

end TopologyByExample

end

end _Consolidated_010
