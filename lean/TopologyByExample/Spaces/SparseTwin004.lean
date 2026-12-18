/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin004`

Sparse DAG bundle of 4 module(s) preserving tree sparsity for parallel builds.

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
      · simpa only [sub_self, abs_zero]
      · simpa only [h0, sub_zero] using hq
    · rw [basic_right h0 hx] at hq
      rcases hq with rfl | ⟨-, hq⟩
      · simpa only [sub_self, abs_zero]
      · simpa only [h0, sub_zero] using hq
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
    rw [h, basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)] at hr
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
    · rw [hu, h] at h3; simp only [y_mk, lt_self_iff_false] at h3
  · obtain ⟨u, h1, h2, h3, h4, -, -⟩ := hA.exists_pick (a := 3 / 4) (b := 1) (c := 0)
      (d := min ε 1) (by norm_num) (by norm_num) le_rfl le_rfl (lt_min hε one_pos)
      (min_le_right _ _)
    refine ⟨u, ?_, fun hu ↦ ?_⟩
    · rw [h, basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)]
      exact .inr ⟨h1, by rw [abs_lt]; constructor <;> linarith [min_le_left ε 1]⟩
    · rw [hu, h] at h3; simp only [y_mk, lt_self_iff_false] at h3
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
  · simp only [h, y_mk, Std.le_refl]
  · simp only [h, y_mk, Std.le_refl]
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
  ext; simp only [one_div, mem_compl_iff, mem_ofPred_eq, not_le]

/-- The points of `A` with `3/4 ≤ x` form a closed set. -/
theorem isClosed_le_x_three_quarters : IsClosed {q : A | 3 / 4 ≤ q.val.x} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_x_lt (t := 3 / 4) (by norm_num) (.inr le_rfl) (by norm_num) using 1
  ext; simp only [mem_compl_iff, mem_ofPred_eq, not_le]

/-- The points of `A` with `1/4 ≤ x` form a closed set. -/
theorem isClosed_quarter_le_x : IsClosed {q : A | 1 / 4 ≤ q.val.x} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_x_lt (t := 1 / 4) le_rfl (.inl (by norm_num)) (by norm_num) using 1
  ext; simp only [one_div, mem_compl_iff, mem_ofPred_eq, not_le]

/-- The points of `A` with `x ≤ 3/4` form a closed set. -/
theorem isClosed_x_le_three_quarters : IsClosed {q : A | q.val.x ≤ 3 / 4} := by
  rw [← isOpen_compl_iff]
  convert hA.isOpen_lt_x (t := 3 / 4) le_rfl (.inl (by norm_num)) (by norm_num) using 1
  ext; simp only [mem_compl_iff, mem_ofPred_eq, not_le]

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
  rw [basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)]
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
      · simp only [one_div, mem_ofPred_eq, hp, x_mk, inv_nonneg, Nat.ofNat_nonneg]
      · exact hp.1.le) hA.isClosed_x_le_quarter hq
    have hBy := closure_subset_band (S := B) (c := 0) (r := ε / 2) fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [hz, basic_left (by simp) (by simp)] at hp
      rcases hp with hp | hp
      · rw [hp, y_mk, sub_zero, abs_zero]; positivity
      · simpa only [sub_zero] using hp.2.le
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
      rw [hz, basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)] at hp
      rcases hp with hp | hp
      · simp only [mem_ofPred_eq, hp]; norm_num
      · exact hp.1.le) hA.isClosed_le_x_three_quarters hq
    have hBy := closure_subset_band (S := B) (c := 0) (r := ε / 2) fun p hp ↦ by
      change p.val ∈ basic z.val (ε / 2) at hp
      rw [hz, basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)] at hp
      rcases hp with hp | hp
      · rw [hp, y_mk, sub_zero, abs_zero]; positivity
      · simpa only [sub_zero] using hp.2.le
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
      rw [hz, basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)]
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
  rw [basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)]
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
    · simp only [h, y_mk, lt_self_iff_false] at hu0
    · simp only [h, y_mk, lt_self_iff_false] at hu0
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
    exact ⟨δ, hδ, fun q hq ↦ by simpa only [mem_preimage, Metric.mem_ball, Real.dist_eq] using h hq⟩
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
    rw [basic_right (by simp) (by simp only [one_div, not_lt]; norm_num)] at hp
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

-- Source: TopologyByExample.Spaces.EdgedPlank
section _Consolidated_002

/-!
# A deleted plank with edges

Start from the deleted product `(ℝ* × ℕ*) \ {(∞, ∞)}`, where `ℝ*` is the one-point
compactification of the discrete reals and `ℕ*` that of the discrete naturals. Its vertices are
`iso d n`, the column limits `top d = (d, ∞)` and the row ends `side n = (∞, n)`. Add isolated
*edge* points: `up (some d) n` joining `iso d n` to `iso d (n + 1)`, `up none n` joining `side n` to
`side (n + 1)`, and `link d` joining `iso d 0` to `side 0`. Every open set containing a vertex
must contain its incident edges.

* A continuous real function agrees at the two ends of each edge, and the column limits are
  limits of their columns; hence it is constant.
* The bounded row bands and the columns have compact closed neighbourhoods.
* The countable cover by the complement of the row ends and the row bands has no locally
  finite open refinement: the members through the row ends `side n` contain cofinitely many
  points of their rows, so some column `d` meets them all near `top d`.

The declarations are in the namespace `TopologyByExample.EdgedPlank`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.EdgedPlank

/-- The points of the space. -/
inductive P : Type where
  /-- An isolated vertex `(d, n)`. -/
  | iso (d : ℝ) (n : ℕ) : P
  /-- The column limit `(d, ∞)`. -/
  | top (d : ℝ) : P
  /-- The row end `(∞, n)`. -/
  | side (n : ℕ) : P
  /-- The vertical edge from level `n` to level `n + 1` (`none` for the column at infinity). -/
  | up (d : Option ℝ) (n : ℕ) : P
  /-- The edge from `iso d 0` to `side 0`. -/
  | link (d : ℝ) : P

/-- The requirement an open set `O` must meet at each of its points. -/
def Req (O : Set P) : P → Prop
  | .iso d n => P.up (some d) n ∈ O ∧ (∀ k, n = k + 1 → P.up (some d) k ∈ O) ∧
      (n = 0 → P.link d ∈ O)
  | .top d => ∃ k, ∀ m, k ≤ m → P.iso d m ∈ O
  | .side n => P.up none n ∈ O ∧ (∀ k, n = k + 1 → P.up none k ∈ O) ∧
      (n = 0 → ∀ d, P.link d ∈ O) ∧ ∃ G : Finset ℝ, ∀ d ∉ G, P.iso d n ∈ O
  | .up _ _ => True
  | .link _ => True

theorem reqMono {O O' : Set P} (h : O ⊆ O') {x : P} (hx : Req O x) : Req O' x := by
  cases x with
  | iso d n => exact ⟨h hx.1, fun k hk ↦ h (hx.2.1 k hk), fun hn ↦ h (hx.2.2 hn)⟩
  | top d =>
    obtain ⟨k, hk⟩ := hx
    exact ⟨k, fun m hm ↦ h (hk m hm)⟩
  | side n =>
    obtain ⟨h1, h2, h3, G, hG⟩ := hx
    exact ⟨h h1, fun k hk ↦ h (h2 k hk), fun hn d ↦ h (h3 hn d), G, fun d hd ↦ h (hG d hd)⟩
  | up _ _ => trivial
  | link _ => trivial

theorem reqInter {O₁ O₂ : Set P} {x : P} (h₁ : Req O₁ x) (h₂ : Req O₂ x) :
    Req (O₁ ∩ O₂) x := by
  cases x with
  | iso d n => exact ⟨⟨h₁.1, h₂.1⟩, fun k hk ↦ ⟨h₁.2.1 k hk, h₂.2.1 k hk⟩,
      fun hn ↦ ⟨h₁.2.2 hn, h₂.2.2 hn⟩⟩
  | top d =>
    obtain ⟨k₁, hk₁⟩ := h₁
    obtain ⟨k₂, hk₂⟩ := h₂
    exact ⟨max k₁ k₂, fun m hm ↦ ⟨hk₁ m (le_of_max_le_left hm), hk₂ m (le_of_max_le_right hm)⟩⟩
  | side n =>
    obtain ⟨a₁, b₁, c₁, G₁, hG₁⟩ := h₁
    obtain ⟨a₂, b₂, c₂, G₂, hG₂⟩ := h₂
    refine ⟨⟨a₁, a₂⟩, fun k hk ↦ ⟨b₁ k hk, b₂ k hk⟩, fun hn d ↦ ⟨c₁ hn d, c₂ hn d⟩,
      G₁ ∪ G₂, fun d hd ↦ ?_⟩
    rw [Finset.mem_union, not_or] at hd
    exact ⟨hG₁ d hd.1, hG₂ d hd.2⟩
  | up _ _ => trivial
  | link _ => trivial

instance : TopologicalSpace P where
  IsOpen O := ∀ x ∈ O, Req O x
  isOpen_univ x _ := by
    cases x with
    | iso d n => exact ⟨trivial, fun _ _ ↦ trivial, fun _ ↦ trivial⟩
    | top d => exact ⟨0, fun _ _ ↦ trivial⟩
    | side n => exact ⟨trivial, fun _ _ ↦ trivial, fun _ _ ↦ trivial, ∅, fun _ _ ↦ trivial⟩
    | up _ _ => trivial
    | link _ => trivial
  isOpen_inter O₁ O₂ h₁ h₂ x hx := reqInter (h₁ x hx.1) (h₂ x hx.2)
  isOpen_sUnion S hS x hx := by
    obtain ⟨O, hO, hxO⟩ := mem_sUnion.1 hx
    exact reqMono (subset_sUnion_of_mem hO) (hS O hO x hxO)

theorem isOpenIff (O : Set P) : IsOpen O ↔ ∀ x ∈ O, Req O x := Iff.rfl

theorem reqOfOpen {O : Set P} (hO : IsOpen O) {x : P} (hx : x ∈ O) : Req O x := hO x hx

/-! ### Strong connectedness -/

theorem eqOfForces (f : C(P, ℝ)) {u e : P} (h : ∀ O : Set P, IsOpen O → u ∈ O → e ∈ O) :
    f u = f e := by
  by_contra hne
  have hpos : 0 < dist (f e) (f u) := dist_pos.2 (Ne.symm hne)
  have := h _ (Metric.isOpen_ball.preimage f.continuous) (Metric.mem_ball_self hpos)
  exact lt_irrefl _ (Metric.mem_ball.1 this)

theorem tendstoTop (d : ℝ) : Tendsto (fun m ↦ P.iso d m) atTop (𝓝 (P.top d)) := by
  refine tendsto_nhds.2 fun O hO hx ↦ ?_
  obtain ⟨k, hk⟩ := reqOfOpen hO hx
  exact eventually_atTop.2 ⟨k, hk⟩

theorem sideUp (n : ℕ) (O : Set P) (hO : IsOpen O) (h : P.side n ∈ O) : P.up none n ∈ O :=
  (reqOfOpen (x := P.side n) hO h).1

theorem sideDown (k : ℕ) (O : Set P) (hO : IsOpen O) (h : P.side (k + 1) ∈ O) :
    P.up none k ∈ O :=
  (reqOfOpen (x := P.side (k + 1)) hO h).2.1 k rfl

theorem sideLink (d : ℝ) (O : Set P) (hO : IsOpen O) (h : P.side 0 ∈ O) : P.link d ∈ O :=
  (reqOfOpen (x := P.side 0) hO h).2.2.1 rfl d

theorem isoUp (d : ℝ) (n : ℕ) (O : Set P) (hO : IsOpen O) (h : P.iso d n ∈ O) :
    P.up (some d) n ∈ O :=
  (reqOfOpen (x := P.iso d n) hO h).1

theorem isoDown (d : ℝ) (k : ℕ) (O : Set P) (hO : IsOpen O) (h : P.iso d (k + 1) ∈ O) :
    P.up (some d) k ∈ O :=
  (reqOfOpen (x := P.iso d (k + 1)) hO h).2.1 k rfl

theorem isoLink (d : ℝ) (O : Set P) (hO : IsOpen O) (h : P.iso d 0 ∈ O) : P.link d ∈ O :=
  (reqOfOpen (x := P.iso d 0) hO h).2.2 rfl

theorem stronglyConnectedSpace : StronglyConnectedSpace P := by
  suffices h : ∀ f : C(P, ℝ), ∀ x, f x = f (P.side 0) from
    ⟨fun f x y ↦ (h f x).trans (h f y).symm⟩
  intro f
  have hside : ∀ n, f (P.side n) = f (P.side 0) := by
    intro n
    induction n with
    | zero => rfl
    | succ k ih => rw [eqOfForces f (sideDown k), ← eqOfForces f (sideUp k), ih]
  have hlink : ∀ d, f (P.link d) = f (P.side 0) := fun d ↦ (eqOfForces f (sideLink d)).symm
  have hiso : ∀ d n, f (P.iso d n) = f (P.side 0) := by
    intro d n
    induction n with
    | zero => rw [eqOfForces f (isoLink d), hlink]
    | succ k ih => rw [eqOfForces f (isoDown d k), ← eqOfForces f (isoUp d k), ih]
  intro x
  cases x with
  | iso d n => exact hiso d n
  | top d =>
    have h1 := (f.continuous.tendsto _).comp (tendstoTop d)
    have h2 : Tendsto (fun m ↦ f (P.iso d m)) atTop (𝓝 (f (P.side 0))) := by
      simp only [hiso]; exact tendsto_const_nhds
    exact tendsto_nhds_unique h1 h2
  | side n => exact hside n
  | up d n =>
    cases d with
    | none => rw [← eqOfForces f (sideUp n), hside]
    | some d => rw [← eqOfForces f (isoUp d n), hiso]
  | link d => exact hlink d

/-! ### Local compactness -/

/-- The band of the first `N + 2` rows. -/
def inBand (N : ℕ) : P → Prop
  | .iso _ n => n ≤ N + 1
  | .top _ => False
  | .side n => n ≤ N + 1
  | .up _ n => n ≤ N
  | .link _ => True

/-- The open row `n` with its incident edges. -/
def inRow (n : ℕ) : P → Prop
  | .iso _ m => m = n
  | .top _ => False
  | .side m => m = n
  | .up _ m => m = n ∨ m + 1 = n
  | .link _ => n = 0

theorem isOpenRow (n : ℕ) : IsOpen {x | inRow n x} := by
  intro x hx
  cases x with
  | iso d m =>
    change m = n at hx
    subst hx
    exact ⟨Or.inl rfl, fun k hk ↦ Or.inr hk.symm, fun hm ↦ hm⟩
  | top d => exact hx.elim
  | side m =>
    change m = n at hx
    subst hx
    exact ⟨Or.inl rfl, fun k hk ↦ Or.inr hk.symm, fun hm _ ↦ hm, ∅, fun _ _ ↦ rfl⟩
  | up _ _ => trivial
  | link _ => trivial

theorem rowSubBand (n : ℕ) : {x | inRow n x} ⊆ {x | inBand n x} := by
  intro x hx
  cases x with
  | iso d m => change m ≤ n + 1; change m = n at hx; omega
  | top d => exact hx.elim
  | side m => change m ≤ n + 1; change m = n at hx; omega
  | up _ m => change m ≤ n; change m = n ∨ m + 1 = n at hx; omega
  | link _ => trivial

theorem isClosedBand (N : ℕ) : IsClosed {x | inBand N x} := by
  rw [← isOpen_compl_iff]
  intro x hx
  change ¬ inBand N x at hx
  cases x with
  | iso d n =>
    change ¬ n ≤ N + 1 at hx
    refine ⟨fun h ↦ ?_, fun k hk h ↦ ?_, fun hn ↦ absurd hn (by omega)⟩
    · change n ≤ N at h; omega
    · change k ≤ N at h; omega
  | top d =>
    refine ⟨N + 2, fun m hm h ↦ ?_⟩
    change m ≤ N + 1 at h; omega
  | side n =>
    change ¬ n ≤ N + 1 at hx
    refine ⟨fun h ↦ ?_, fun k hk h ↦ ?_, fun hn ↦ absurd hn (by omega), ∅, fun d _ h ↦ ?_⟩
    · change n ≤ N at h; omega
    · change k ≤ N at h; omega
    · change n ≤ N + 1 at h; omega
  | up _ _ => trivial
  | link _ => trivial

theorem isCompactBand (N : ℕ) : IsCompact {x | inBand N x} := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hmem : ∀ x, inBand N x → ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx)
  have hI : ∀ n : Fin (N + 2), ∃ i, P.side n ∈ U i := fun n ↦
    hmem _ (show (n : ℕ) ≤ N + 1 from Nat.lt_succ_iff.1 n.isLt)
  choose I hI using hI
  have hG : ∀ n : Fin (N + 2), ∃ G : Finset ℝ, ∀ d ∉ G, P.iso d n ∈ U (I n) := fun n ↦
    (reqOfOpen (hU _) (hI n)).2.2.2
  choose G hG using hG
  have hJ : ∀ n : Fin (N + 2), ∀ d ∈ G n, ∃ i, P.iso d n ∈ U i := fun n d _ ↦
    hmem _ (show (n : ℕ) ≤ N + 1 from Nat.lt_succ_iff.1 n.isLt)
  choose J hJ using hJ
  refine ⟨Finset.univ.image I ∪ Finset.univ.biUnion fun n ↦ (G n).attach.image
    fun d ↦ J n d.val d.property, ?_⟩
  -- every point of the band in an iso position is covered
  have hiso : ∀ d n, n ≤ N + 1 → ∃ i ∈ Finset.univ.image I ∪ Finset.univ.biUnion fun n ↦
      (G n).attach.image fun d ↦ J n d.val d.property, P.iso d n ∈ U i := by
    intro d n hn
    let n' : Fin (N + 2) := ⟨n, Nat.lt_succ_iff.2 hn⟩
    by_cases hd : d ∈ G n'
    · exact ⟨J n' d hd, Finset.mem_union_right _ (Finset.mem_biUnion.2 ⟨n', Finset.mem_univ _,
        Finset.mem_image.2 ⟨⟨d, hd⟩, Finset.mem_attach _ _, rfl⟩⟩), hJ n' d hd⟩
    · exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
        hG n' d hd⟩
  intro x hx
  rw [mem_iUnion₂]
  cases x with
  | iso d n =>
    obtain ⟨i, hi, h⟩ := hiso d n hx
    exact ⟨i, hi, h⟩
  | top d => exact hx.elim
  | side n =>
    let n' : Fin (N + 2) := ⟨n, Nat.lt_succ_iff.2 hx⟩
    exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)), hI n'⟩
  | up d n =>
    change n ≤ N at hx
    cases d with
    | none =>
      let n' : Fin (N + 2) := ⟨n, by omega⟩
      exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
        (reqOfOpen (hU _) (hI n')).1⟩
    | some d =>
      obtain ⟨i, hi, hx⟩ := hiso d n (by omega)
      exact ⟨i, hi, (reqOfOpen (hU _) hx).1⟩
  | link d =>
    let n' : Fin (N + 2) := ⟨0, by omega⟩
    exact ⟨I n', Finset.mem_union_left _ (Finset.mem_image_of_mem _ (Finset.mem_univ _)),
      (reqOfOpen (hU _) (hI n')).2.2.1 rfl d⟩

/-- The closed column `d`. -/
def inCol (d : ℝ) : P → Prop
  | .iso d' _ => d' = d
  | .top d' => d' = d
  | .up (some d') _ => d' = d
  | _ => False

/-- The open column `d` without its bottom vertex. -/
def inColTail (d : ℝ) : P → Prop
  | .iso d' m => d' = d ∧ 1 ≤ m
  | .top d' => d' = d
  | .up (some d') _ => d' = d
  | _ => False

theorem isOpenColTail (d : ℝ) : IsOpen {x | inColTail d x} := by
  intro x hx
  cases x with
  | iso d' m =>
    obtain ⟨rfl, hm⟩ := hx
    exact ⟨rfl, fun _ _ ↦ rfl, fun h ↦ absurd h (by omega)⟩
  | top d' =>
    change d' = d at hx
    subst hx
    exact ⟨1, fun m hm ↦ ⟨rfl, hm⟩⟩
  | side _ => exact hx.elim
  | up _ _ => trivial
  | link _ => trivial

theorem colTailSubCol (d : ℝ) : {x | inColTail d x} ⊆ {x | inCol d x} := by
  intro x hx
  cases x with
  | iso d' m => exact hx.1
  | top d' => exact hx
  | side _ => exact hx.elim
  | up d' _ => cases d' with
    | none => exact hx.elim
    | some d' => exact hx
  | link _ => exact hx.elim

theorem isClosedCol (d : ℝ) : IsClosed {x | inCol d x} := by
  rw [← isOpen_compl_iff]
  intro x hx
  change ¬ inCol d x at hx
  cases x with
  | iso d' n =>
    change ¬ d' = d at hx
    exact ⟨hx, fun _ _ ↦ hx, fun _ h ↦ h⟩
  | top d' =>
    change ¬ d' = d at hx
    exact ⟨0, fun _ _ ↦ hx⟩
  | side n =>
    refine ⟨fun h ↦ h, fun _ _ h ↦ h, fun _ _ h ↦ h, {d}, fun d' hd' h ↦ ?_⟩
    exact hd' (Finset.mem_singleton.2 h)
  | up _ _ => trivial
  | link _ => trivial

theorem isCompactCol (d : ℝ) : IsCompact {x | inCol d x} := by
  classical
  refine isCompact_of_finite_subcover fun {ι} U hU hcov ↦ ?_
  have hmem : ∀ x, inCol d x → ∃ i, x ∈ U i := fun x hx ↦ mem_iUnion.1 (hcov hx)
  obtain ⟨i₀, hi₀⟩ := hmem (P.top d) rfl
  obtain ⟨k, hk⟩ := reqOfOpen (hU i₀) hi₀
  have hJ : ∀ m, ∃ i, P.iso d m ∈ U i := fun m ↦ hmem _ rfl
  choose J hJ using hJ
  refine ⟨insert i₀ ((Finset.range k).image J), ?_⟩
  have hiso : ∀ m, ∃ i ∈ insert i₀ ((Finset.range k).image J), P.iso d m ∈ U i := by
    intro m
    by_cases hm : m < k
    · exact ⟨J m, Finset.mem_insert_of_mem (Finset.mem_image_of_mem _ (Finset.mem_range.2 hm)),
        hJ m⟩
    · exact ⟨i₀, Finset.mem_insert_self _ _, hk m (not_lt.1 hm)⟩
  intro x hx
  rw [mem_iUnion₂]
  cases x with
  | iso d' m =>
    change d' = d at hx
    subst hx
    obtain ⟨i, hi, h⟩ := hiso m
    exact ⟨i, hi, h⟩
  | top d' =>
    change d' = d at hx
    subst hx
    exact ⟨i₀, Finset.mem_insert_self _ _, hi₀⟩
  | side _ => exact hx.elim
  | up d' m =>
    cases d' with
    | none => exact hx.elim
    | some d' =>
      change d' = d at hx
      subst hx
      obtain ⟨i, hi, hx⟩ := hiso m
      exact ⟨i, hi, (reqOfOpen (hU _) hx).1⟩
  | link _ => exact hx.elim

theorem locallyRelativelyCompactSpace : LocallyRelativelyCompactSpace P := by
  rw [locallyRelativelyCompactSpace_iff_closed]
  have hrow : ∀ n x, inRow n x → ∃ K ∈ 𝓝 x, IsClosed K ∧ IsCompact K := fun n x hx ↦
    ⟨_, mem_of_superset ((isOpenRow n).mem_nhds hx) (rowSubBand n), isClosedBand n,
      isCompactBand n⟩
  intro x
  cases x with
  | iso d n => exact hrow n _ rfl
  | top d => exact ⟨_, mem_of_superset ((isOpenColTail d).mem_nhds rfl) (colTailSubCol d),
      isClosedCol d, isCompactCol d⟩
  | side n => exact hrow n _ rfl
  | up d n => exact hrow n _ (Or.inl rfl)
  | link d => exact hrow 0 _ rfl

/-! ### Failure of countable paracompactness -/

/-- The complement of the row ends. -/
def offSide : Set P := {x | ∀ n, x ≠ P.side n}

/-- The row `n` with all edges. -/
def rowSet (n : ℕ) : Set P := {x | match x with
  | .iso _ m => m = n
  | .top _ => False
  | .side m => m = n
  | .up _ _ => True
  | .link _ => True}

theorem isOpenOffSide : IsOpen offSide := by
  intro x hx
  cases x with
  | iso d n => exact ⟨fun _ h ↦ P.noConfusion h, fun _ _ _ h ↦ P.noConfusion h,
      fun _ _ h ↦ P.noConfusion h⟩
  | top d => exact ⟨0, fun _ _ _ h ↦ P.noConfusion h⟩
  | side n => exact absurd rfl (hx n)
  | up _ _ => trivial
  | link _ => trivial

theorem isOpenRowSet (n : ℕ) : IsOpen (rowSet n) := by
  intro x hx
  cases x with
  | iso d m => exact ⟨trivial, fun _ _ ↦ trivial, fun _ ↦ trivial⟩
  | top d => exact hx.elim
  | side m =>
    change m = n at hx
    subst hx
    exact ⟨trivial, fun _ _ ↦ trivial, fun _ _ ↦ trivial, ∅, fun _ _ ↦ rfl⟩
  | up _ _ => trivial
  | link _ => trivial

theorem notCountablyParacompactSpace : ¬ CountablyParacompactSpace P := by
  rintro ⟨h⟩
  let 𝒰 : Set (Set P) := insert offSide (range rowSet)
  have hcov : ⋃₀ 𝒰 = univ := by
    refine eq_univ_of_forall fun x ↦ ?_
    by_cases hx : ∃ n, x = P.side n
    · obtain ⟨n, rfl⟩ := hx
      exact mem_sUnion.2 ⟨rowSet n, mem_insert_of_mem _ ⟨n, rfl⟩, rfl⟩
    · push Not at hx
      exact mem_sUnion.2 ⟨offSide, mem_insert _ _, hx⟩
  obtain ⟨V, hVo, hVcov, hlf, hVref⟩ := h 𝒰 ((countable_range _).insert _)
    (by
      rintro u (rfl | ⟨n, rfl⟩)
      · exact isOpenOffSide
      · exact isOpenRowSet n) hcov
  have hv : ∀ n, ∃ v ∈ V, P.side n ∈ v := fun n ↦ mem_sUnion.1 (hVcov ▸ mem_univ (P.side n))
  choose v hvV hsv using hv
  have hvrow : ∀ n, v n ⊆ rowSet n := by
    intro n
    obtain ⟨u, hu, hvu⟩ := hVref _ (hvV n)
    rcases hu with rfl | ⟨m, rfl⟩
    · exact absurd rfl (hvu (hsv n) n)
    · have hm : n = m := hvu (hsv n)
      subst hm
      exact hvu
  have hinj : Function.Injective fun n ↦ (⟨v n, hvV n⟩ : V) := by
    intro n m hnm
    have : P.side n ∈ v m := by
      have := congrArg Subtype.val hnm
      simp only at this
      rw [← this]
      exact hsv n
    exact hvrow m this
  have hG : ∀ n, ∃ G : Finset ℝ, ∀ d ∉ G, P.iso d n ∈ v n := fun n ↦
    (reqOfOpen (hVo _ (hvV n)) (hsv n)).2.2.2
  choose G hG using hG
  obtain ⟨d, hd⟩ : ∃ d : ℝ, ∀ n, d ∉ G n := by
    by_contra hcon
    push Not at hcon
    have : (univ : Set ℝ).Countable :=
      (countable_iUnion fun n ↦ (G n).countable_toSet).mono fun d _ ↦ by
        obtain ⟨n, hn⟩ := hcon d
        exact mem_iUnion.2 ⟨n, hn⟩
    exact Cardinal.not_countable_real this
  obtain ⟨t, ht, hfin⟩ := hlf (P.top d)
  obtain ⟨O, hOt, hO, hdO⟩ := mem_nhds_iff.1 ht
  obtain ⟨k, hk⟩ := reqOfOpen hO hdO
  have hsub : Ici k ⊆ (fun n ↦ (⟨v n, hvV n⟩ : V)) ⁻¹' {w : V | ((w : Set P) ∩ t).Nonempty} :=
    fun n hn ↦ ⟨P.iso d n, hG n d (hd n), hOt (hk n hn)⟩
  have hfin' := (hfin.preimage hinj.injOn).subset hsub
  exact (Set.Ici_infinite k) hfin'

end TopologyByExample.EdgedPlank

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.LeafChain
section _Consolidated_003

/-!
# A chain with uncountably many leaves above each later point

The points are a chain `c 0, c 1, c 2, …` and leaves `l n r` (`n ∈ ℕ`, `r ∈ ℝ`), the leaves
`l n r` hanging above the chain point `c (n + 1)`. A set `U` is open when

* its chain points form an initial segment,
* if `c (n + 1) ∈ U` then every leaf `l n r` lies in `U`, and
* if `U` meets the chain, then only countably many leaves lie outside `U`.

* Each `c n` specializes to `c (n + 1)` and each leaf `l n r` to `c (n + 1)`, so every continuous
  real function is constant.
* Two separated sets cannot both meet the chain, since a chain point lies in the closure of every
  earlier one. A set of leaves is open, so if `t` consists of leaves, then `t` and the complement
  of its closure separate `s` from `t`.
* A compact neighbourhood `K` of `c 0` lies, by compactness, below some chain point `c N` and
  contains uncountably many leaves above `c (N + 1)`. Removing countably many of them from a
  neighbourhood of the chain part gives an open cover of `K` with no finite subcover.

The space is completely normal and strongly connected but not weakly locally compact. The
declarations are in the namespace `TopologyByExample.LeafChain`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.LeafChain

/-- The points: a chain and leaves above its points. -/
inductive Pt : Type
  /-- The `n`-th point of the chain. -/
  | c (n : ℕ)
  /-- The leaf with label `r` above the chain point `c (n + 1)`. -/
  | l (n : ℕ) (r : ℝ)

open Pt

/-- The leaves outside a set, as a set of indices. -/
def missing (U : Set Pt) : Set (ℕ × ℝ) := {p | l p.1 p.2 ∉ U}

/-- The open sets. -/
def Good (U : Set Pt) : Prop :=
  (∀ m n, c n ∈ U → m ≤ n → c m ∈ U) ∧ (∀ n r, c (n + 1) ∈ U → l n r ∈ U) ∧
    ((∃ n, c n ∈ U) → (missing U).Countable)

/-- The topology whose open sets are the `Good` sets. -/
instance : TopologicalSpace Pt where
  IsOpen := Good
  isOpen_univ := ⟨fun _ _ _ _ ↦ mem_univ _, fun _ _ _ ↦ mem_univ _, fun _ ↦ by
    simp only [missing, mem_univ, not_true_eq_false, ofPred_false, countable_empty]⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun m n h hmn ↦ ⟨hU.1 m n h.1 hmn, hV.1 m n h.2 hmn⟩,
      fun n r h ↦ ⟨hU.2.1 n r h.1, hV.2.1 n r h.2⟩, fun ⟨n, hn⟩ ↦ ?_⟩
    refine ((hU.2.2 ⟨n, hn.1⟩).union (hV.2.2 ⟨n, hn.2⟩)).mono fun p hp ↦ ?_
    by_cases h : l p.1 p.2 ∈ U
    · exact Or.inr fun h' ↦ hp ⟨h, h'⟩
    · exact Or.inl h
  isOpen_sUnion S hS := by
    refine ⟨fun m n h hmn ↦ ?_, fun n r h ↦ ?_, fun ⟨n, hn⟩ ↦ ?_⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).1 m n hU hmn⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 h
      exact mem_sUnion.2 ⟨U, hUS, (hS U hUS).2.1 n r hU⟩
    · obtain ⟨U, hUS, hU⟩ := mem_sUnion.1 hn
      exact ((hS U hUS).2.2 ⟨n, hU⟩).mono fun p hp ↦
        show l p.1 p.2 ∉ U from fun hpU ↦ hp (mem_sUnion.2 ⟨U, hUS, hpU⟩)

theorem isOpen_iff {U : Set Pt} : IsOpen U ↔ Good U := Iff.rfl

theorem isOpen_of_leaves {U : Set Pt} (hU : ∀ x ∈ U, ∃ n r, x = l n r) : IsOpen U := by
  refine ⟨fun m n h _ ↦ ?_, fun n r h ↦ ?_, fun ⟨n, h⟩ ↦ ?_⟩ <;>
  · obtain ⟨_, _, he⟩ := hU _ h
    cases he

theorem c_specializes {m n : ℕ} (h : m ≤ n) : c m ⤳ c n :=
  specializes_iff_forall_open.2 fun _ hs hn ↦ hs.1 m n hn h

theorem l_specializes (n : ℕ) (r : ℝ) : l n r ⤳ c (n + 1) :=
  specializes_iff_forall_open.2 fun _ hs hn ↦ hs.2.1 n r hn

theorem stronglyConnectedSpace : StronglyConnectedSpace Pt := by
  refine ⟨fun f x y ↦ ?_⟩
  have hc (n : ℕ) : f (c n) = f (c 0) :=
    (((c_specializes (Nat.zero_le n)).map f.continuous).eq).symm
  have hx (x : Pt) : f x = f (c 0) := by
    cases x with
    | c n => exact hc n
    | l n r => exact (((l_specializes n r).map f.continuous).eq).trans (hc _)
  rw [hx x, hx y]

theorem completelyNormalSpace : CompletelyNormalSpace Pt := by
  refine ⟨fun s t h1 h2 ↦ ?_⟩
  have key (s t : Set Pt) (h2 : Disjoint s (closure t)) (ht : ∀ x ∈ t, ∃ n r, x = l n r) :
      Disjoint (𝓝ˢ s) (𝓝ˢ t) := by
    have hto : IsOpen t := isOpen_of_leaves ht
    refine disjoint_of_disjoint_of_mem (disjoint_compl_left.mono_right subset_closure)
      (isClosed_closure.isOpen_compl.mem_nhdsSet.2 fun x hx hxt ↦ h2.le_bot ⟨hx, hxt⟩)
      (hto.mem_nhdsSet.2 subset_rfl)
  by_cases ht : ∀ x ∈ t, ∃ n r, x = l n r
  · exact key s t h2 ht
  by_cases hs : ∀ x ∈ s, ∃ n r, x = l n r
  · exact (key t s h1.symm hs).symm
  exfalso
  push Not at hs ht
  obtain ⟨x, hxs, hx⟩ := hs
  obtain ⟨y, hyt, hy⟩ := ht
  cases x with
  | l n r => exact hx n r rfl
  | c a =>
    cases y with
    | l n r => exact hy n r rfl
    | c b =>
      rcases le_total a b with hab | hab
      · exact h1.le_bot ⟨specializes_iff_mem_closure.1 (c_specializes hab) |>
          closure_mono (singleton_subset_iff.2 hxs), hyt⟩
      · exact h2.le_bot ⟨hxs, specializes_iff_mem_closure.1 (c_specializes hab) |>
          closure_mono (singleton_subset_iff.2 hyt)⟩

/-- The chain points up to `N`, with all leaves. -/
def below (N : ℕ) : Set Pt := {x | ∀ n, x = c n → n ≤ N}

theorem isOpen_below (N : ℕ) : IsOpen (below N) := by
  refine ⟨fun m n h hmn m' he ↦ ?_, fun n r _ m' he ↦ ?_, fun _ ↦ ?_⟩
  · cases he
    exact hmn.trans (h n rfl)
  · cases he
  · refine countable_empty.mono fun p hp ↦ hp fun m' he ↦ ?_
    cases he

theorem not_weaklyLocallyCompactSpace : ¬ WeaklyLocallyCompactSpace Pt := by
  intro _
  obtain ⟨K, hK, hKn⟩ := exists_compact_mem_nhds (c 0)
  obtain ⟨U, hUK, hU, h0U⟩ := mem_nhds_iff.1 hKn
  obtain ⟨N, hN⟩ := hK.elim_directed_cover below isOpen_below
    (fun x _ ↦ by
      cases x with
      | c n => exact mem_iUnion.2 ⟨n, fun m he ↦ by cases he; exact le_rfl⟩
      | l n r => exact mem_iUnion.2 ⟨0, fun m he ↦ by cases he⟩)
    (Monotone.directed_le fun a b hab x hx n he ↦ (hx n he).trans hab)
  have hcount : (missing U).Countable := hU.2.2 ⟨0, h0U⟩
  set E : Set ℝ := {r | l N r ∈ U}
  have hE : E.Infinite := by
    intro hfin
    have h1 : (univ : Set ℝ) ⊆ E ∪ (fun p : ℕ × ℝ ↦ p.2) '' missing U := by
      intro r _
      by_cases hr : r ∈ E
      · exact Or.inl hr
      · exact Or.inr ⟨(N, r), hr, rfl⟩
    exact not_countable_univ ((hfin.countable.union (hcount.image _)).mono h1)
  let e := hE.natEmbedding E
  set S : Set ℝ := range fun k ↦ (e k : ℝ)
  have he : Function.Injective fun k ↦ (e k : ℝ) := fun a b h ↦ e.injective (Subtype.ext h)
  set V : Set Pt := {x | (∀ n, x = c n → n ≤ N) ∧ ∀ r ∈ S, x ≠ l N r}
  have hV : IsOpen V := by
    refine ⟨fun m n h hmn ↦ ⟨fun m' he ↦ ?_, fun r _ he ↦ ?_⟩, fun n r h ↦ ⟨fun m' he ↦ ?_,
      fun r' _ he ↦ ?_⟩, fun _ ↦ ?_⟩
    · cases he
      exact hmn.trans (h.1 n rfl)
    · cases he
    · cases he
    · cases he
      have := h.1 (N + 1) rfl
      omega
    · refine ((countable_range fun k ↦ (e k : ℝ)).image fun r ↦ (N, r)).mono fun p hp ↦ ?_
      obtain ⟨n, r⟩ := p
      have h1 : ∀ m, l n r = c m → m ≤ N := fun m he ↦ by cases he
      have h2 : ¬ ∀ r' ∈ S, l n r ≠ l N r' := fun h ↦ hp ⟨h1, h⟩
      push Not at h2
      obtain ⟨r', hr', he⟩ := h2
      obtain ⟨h3, h4⟩ := Pt.l.inj he
      exact ⟨r', hr', Prod.ext h3.symm h4.symm⟩
  let W : Option ℕ → Set Pt := fun o ↦ o.elim V fun k ↦ {l N (e k)}
  have hWo (o : Option ℕ) : IsOpen (W o) := by
    cases o with
    | none => exact hV
    | some k => exact isOpen_of_leaves fun x hx ↦ ⟨N, e k, hx⟩
  have hKW : K ⊆ ⋃ o, W o := by
    intro x hx
    by_cases hxV : x ∈ V
    · exact mem_iUnion.2 ⟨none, hxV⟩
    · cases x with
      | c m =>
        refine (hxV ⟨fun m' he ↦ ?_, fun r _ he ↦ ?_⟩).elim
        · cases he
          exact hN hx m rfl
        · cases he
      | l n r =>
        by_cases hS : n = N ∧ r ∈ S
        · obtain ⟨rfl, k, rfl⟩ := hS
          exact mem_iUnion.2 ⟨some k, rfl⟩
        · refine (hxV ⟨fun m he ↦ ?_, fun r' hr' he ↦ ?_⟩).elim
          · cases he
          · obtain ⟨h3, h4⟩ := Pt.l.inj he
            exact hS ⟨h3, h4 ▸ hr'⟩
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover W hWo hKW
  set k := t.sup (fun o ↦ o.elim 0 id) + 1
  have hk : l N (e k) ∈ K := hUK (e k).property
  obtain ⟨o, hot, ho⟩ := mem_iUnion₂.1 (ht hk)
  cases o with
  | none => exact ho.2 _ ⟨k, rfl⟩ rfl
  | some j =>
    have hjk : k = j := he (Pt.l.inj ho).2
    have : j ≤ t.sup (fun o ↦ o.elim 0 id) := Finset.le_sup (f := fun o ↦ o.elim 0 id) hot
    omega

end TopologyByExample.LeafChain

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.UltrafilterCantorSum
section _Consolidated_004

/-!
# An extremally disconnected, totally disconnected space with a convergent sequence

Fix a free ultrafilter `𝒰` on `ℕ`. The space is the disjoint union of `ℕ` and the Cantor space
`ℕ → Bool`. A set `U` is open when its trace on the Cantor space is open and, if that trace is
nonempty, its trace on `ℕ` belongs to `𝒰`.

* The points of `ℕ` are isolated, and also closed because `𝒰` is free.
* If the trace of an open set `U` on `ℕ` belongs to `𝒰`, the closure of `U` is `U` together with
  the whole Cantor space, an open set; otherwise `U` misses the Cantor space and is closed. So the
  space is extremally disconnected.
* A connected set containing a point of `ℕ` is that point. Two distinct points of the Cantor space
  are separated, inside any set missing `ℕ`, by the two open sets formed by `ℕ` together with
  complementary coordinate cylinders. So the space is totally disconnected.
* The inclusion of the Cantor space is continuous, so the nonconstant convergent sequence of
  indicator functions of points still converges, to the zero sequence.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology

namespace TopologyByExample.UltrafilterCantorSum

/-- The disjoint union of `ℕ` and the Cantor space, to carry the ultrafilter topology. -/
def Space : Type := ℕ ⊕ (ℕ → Bool)

/-- A point of `ℕ`. -/
def left (n : ℕ) : Space := Sum.inl n

/-- A point of the Cantor space. -/
def right (x : ℕ → Bool) : Space := Sum.inr x

/-- The topology: the trace on the Cantor space is open, and if it is nonempty the trace on `ℕ`
lies in `𝒰`. -/
instance : TopologicalSpace Space where
  IsOpen U := IsOpen (right ⁻¹' U) ∧ ((right ⁻¹' U).Nonempty → left ⁻¹' U ∈ hyperfilter ℕ)
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ univ_mem⟩
  isOpen_inter U V hU hV := by
    refine ⟨?_, fun h ↦ ?_⟩
    · rw [preimage_inter]
      exact hU.1.inter hV.1
    · rw [preimage_inter] at h ⊢
      exact inter_mem (hU.2 (h.mono inter_subset_left)) (hV.2 (h.mono inter_subset_right))
  isOpen_sUnion S hS := by
    refine ⟨?_, ?_⟩
    · rw [preimage_sUnion]
      exact isOpen_biUnion fun U hU ↦ (hS U hU).1
    · rintro ⟨x, U, hUS, hxU⟩
      exact mem_of_superset ((hS U hUS).2 ⟨x, hxU⟩) (preimage_mono (subset_sUnion_of_mem hUS))

/-- The open sets of `Space`. -/
theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ IsOpen (right ⁻¹' U) ∧ ((right ⁻¹' U).Nonempty → left ⁻¹' U ∈ hyperfilter ℕ) := by
  rfl

/-- The points of `ℕ` and of the Cantor space are distinct. -/
theorem left_ne_right (n : ℕ) (x : ℕ → Bool) : left n ≠ right x := Sum.inl_ne_inr

/-- The inclusion of `ℕ` is injective. -/
theorem left_injective : Function.Injective left := Sum.inl_injective

/-- The inclusion of the Cantor space is injective. -/
theorem right_injective : Function.Injective right := Sum.inr_injective

/-- Every point is in `ℕ` or in the Cantor space. -/
theorem left_or_right (z : Space) : (∃ n, z = left n) ∨ ∃ x, z = right x := by
  rcases z with n | x
  · exact Or.inl ⟨n, rfl⟩
  · exact Or.inr ⟨x, rfl⟩

/-- The inclusion of the Cantor space is continuous. -/
theorem continuous_right : Continuous right := continuous_def.2 fun _ hU ↦ hU.1

/-- The points of `ℕ` are clopen. -/
theorem isClopen_singleton_left (n : ℕ) : IsClopen ({left n} : Set Space) := by
  refine ⟨⟨isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩⟩, isOpen_iff.2 ⟨?_, fun h ↦ ?_⟩⟩
  · have : right ⁻¹' ({left n}ᶜ : Set Space) = univ :=
      eq_univ_of_forall fun x h ↦ left_ne_right n x h.symm
    rw [this]
    exact isOpen_univ
  · have : left ⁻¹' ({left n}ᶜ : Set Space) = {n}ᶜ := by
      ext m
      simp only [preimage_compl, mem_compl_iff, mem_preimage, mem_singleton_iff,
          left_injective.eq_iff]
    rw [this]
    exact compl_mem_hyperfilter_of_finite (finite_singleton n)
  · have : right ⁻¹' ({left n} : Set Space) = ∅ :=
      eq_empty_of_forall_notMem fun x h ↦ left_ne_right n x h.symm
    rw [this]
    exact isOpen_empty
  · obtain ⟨x, hx⟩ := h
    exact absurd hx.symm (left_ne_right n x)

/-- The space is extremally disconnected. -/
instance : ExtremallyDisconnected Space where
  open_closure U hU := by
    by_cases hA : left ⁻¹' U ∈ hyperfilter ℕ
    · let W : Set Space := U ∪ range right
      have hWopen : IsOpen W := by
        refine isOpen_iff.2 ⟨?_, fun _ ↦ mem_of_superset hA fun n hn ↦ Or.inl hn⟩
        have : right ⁻¹' W = univ := eq_univ_of_forall fun x ↦ Or.inr ⟨x, rfl⟩
        rw [this]
        exact isOpen_univ
      have hWclosed : IsClosed W := by
        refine ⟨isOpen_iff.2 ⟨?_, ?_⟩⟩
        · have : right ⁻¹' Wᶜ = ∅ :=
            eq_empty_of_forall_notMem fun x h ↦ h (Or.inr ⟨x, rfl⟩)
          rw [this]
          exact isOpen_empty
        · rintro ⟨x, hx⟩
          exact absurd (Or.inr ⟨x, rfl⟩) hx
      have hcl : closure U = W := by
        refine (closure_minimal subset_union_left hWclosed).antisymm
          (union_subset subset_closure ?_)
        rintro _ ⟨x, rfl⟩
        refine mem_closure_iff.2 fun o ho hxo ↦ ?_
        obtain ⟨n, hn⟩ := Filter.nonempty_of_mem (f := (hyperfilter ℕ : Filter ℕ))
          (inter_mem ((isOpen_iff.1 ho).2 ⟨x, hxo⟩) hA)
        exact ⟨left n, hn⟩
      rw [hcl]
      exact hWopen
    · have hR : right ⁻¹' U = ∅ :=
        not_nonempty_iff_eq_empty.1 fun h ↦ hA ((isOpen_iff.1 hU).2 h)
      have hUc : IsClosed U := by
        refine ⟨isOpen_iff.2 ⟨?_, fun _ ↦ ?_⟩⟩
        · have : right ⁻¹' Uᶜ = univ := by
            rw [preimage_compl, hR, compl_empty]
          rw [this]
          exact isOpen_univ
        · rw [preimage_compl]
          exact (Ultrafilter.compl_mem_iff_notMem).2 hA
      rw [hUc.closure_eq]
      exact hU

/-- The space is totally disconnected. -/
instance : TotallyDisconnectedSpace Space := by
  refine ⟨fun s _ hs p hp q hq ↦ ?_⟩
  by_cases hl : ∃ n, left n ∈ s
  · obtain ⟨n, hn⟩ := hl
    have hsub := hs.subset_isClopen (isClopen_singleton_left n) ⟨left n, hn, rfl⟩
    exact (hsub hp).trans (hsub hq).symm
  · push Not at hl
    by_contra hpq
    rcases left_or_right p with ⟨n, rfl⟩ | ⟨a, rfl⟩
    · exact hl n hp
    rcases left_or_right q with ⟨n, rfl⟩ | ⟨b, rfl⟩
    · exact hl n hq
    obtain ⟨k, hk⟩ : ∃ k, a k ≠ b k := by
      by_contra h
      push Not at h
      exact hpq (congrArg right (funext h))
    let u : Set Space := {z | ∀ c, z = right c → c k = a k}
    let v : Set Space := {z | ∀ c, z = right c → c k ≠ a k}
    have hleft : ∀ (w : Set Space), (∀ n, left n ∈ w) → left ⁻¹' w ∈ hyperfilter ℕ :=
      fun w hw ↦ univ_mem' hw
    have hu : IsOpen u := by
      refine isOpen_iff.2 ⟨?_, fun _ ↦ hleft u fun n c h ↦ absurd h (left_ne_right n c)⟩
      have : right ⁻¹' u = {c | c k = a k} := by
        ext c
        exact ⟨fun h ↦ h c rfl, fun h c' hc' ↦ right_injective hc' ▸ h⟩
      rw [this]
      exact (continuous_apply (A := fun _ : ℕ ↦ Bool) k).isOpen_preimage ({a k} : Set Bool)
        (isOpen_discrete _)
    have hv : IsOpen v := by
      refine isOpen_iff.2 ⟨?_, fun _ ↦ hleft v fun n c h ↦ absurd h (left_ne_right n c)⟩
      have : right ⁻¹' v = {c | c k ≠ a k} := by
        ext c
        exact ⟨fun h ↦ h c rfl, fun h c' hc' ↦ right_injective hc' ▸ h⟩
      rw [this]
      exact (continuous_apply (A := fun _ : ℕ ↦ Bool) k).isOpen_preimage ({a k} : Set Bool)ᶜ
        (isOpen_discrete _)
    have hcover : s ⊆ u ∪ v := by
      intro z _
      by_cases h : ∀ c, z = right c → c k = a k
      · exact Or.inl h
      · push Not at h
        obtain ⟨c, rfl, hc⟩ := h
        exact Or.inr fun c' hc' ↦ right_injective hc' ▸ hc
    obtain ⟨z, hzs, hzu, hzv⟩ := hs u v hu hv hcover
      ⟨right a, hp, fun c hc ↦ right_injective hc ▸ rfl⟩
      ⟨right b, hq, fun c hc ↦ right_injective hc ▸ fun h ↦ hk h.symm⟩
    rcases left_or_right z with ⟨n, rfl⟩ | ⟨c, rfl⟩
    · exact hl n hzs
    · exact hzv c rfl (hzu c rfl)

/-- The indicator function of a point of `ℕ`. -/
def indicator (n : ℕ) : ℕ → Bool := fun k ↦ decide (k = n)

/-- The indicator functions converge to the zero sequence in the Cantor space. -/
theorem tendsto_indicator : Tendsto indicator atTop (𝓝 fun _ ↦ false) := by
  refine tendsto_pi_nhds.2 fun k ↦ tendsto_const_nhds.congr' ?_
  filter_upwards [eventually_gt_atTop k] with n hn
  simp only [indicator, hn.ne, decide_false]

/-- The space is not sequentially discrete. -/
theorem not_sequentiallyDiscreteSpace : ¬ TopologyByExample.SequentiallyDiscreteSpace Space := by
  intro h
  have ht : Tendsto (fun n ↦ right (indicator n)) atTop (𝓝 (right fun _ ↦ false)) :=
    (continuous_right.tendsto _).comp tendsto_indicator
  obtain ⟨n, hn⟩ := (h.eventually_eq_of_tendsto _ _ ht).exists
  have := congrFun (right_injective hn) n
  simp only [indicator, decide_true, Bool.true_eq_false] at this

end TopologyByExample.UltrafilterCantorSum

end
end _Consolidated_004
