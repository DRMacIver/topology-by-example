/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Algebra.CharP.Defs
import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Data.Set.Card
public import Mathlib.NumberTheory.Real.Irrational
public import Mathlib.Tactic.DeriveCountable
public import Mathlib.Topology.Baire.CompleteMetrizable
public import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Topology.Instances.Nat
import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.MetricSpace.HausdorffAlexandroff
import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Metrizable.Basic
public import Mathlib.Topology.NoetherianSpace
public import TopologyByExample.Spaces.ManyChainsTop.Basic
import all TopologyByExample.Spaces.ManyChainsTop.Basic
public import TopologyByExample.Spaces.NiemytzkiPlane
public import TopologyByExample.Spaces.Polish.Bundle02
import all TopologyByExample.Spaces.Polish.Bundle02
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.DispersionPoint
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.General.Bundle02`

Consolidated from 12 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.HalfDisc
section _Consolidated_001

/-!
# The half-disc topology

In this file we define `TopologyByExample.HalfDisc`, the half-disc topology: the closed upper
half-plane `{(x, y) | 0 ≤ y}`, in which a point with `y > 0` has its Euclidean neighbourhoods and a
point `(x, 0)` of the `x`-axis has the neighbourhoods `{(x, 0)} ∪ D`, where `D` is the part in the
open upper half-plane of an open disc centred at `(x, 0)`.

The type is a synonym of `{p : ℝ × ℝ // 0 ≤ p.2}` (`HalfDisc.toPlane` is the underlying point of the
plane), and the topology is `TopologicalSpace.mkOfNhds` of the filters `HalfDisc.nhdsFilter`. The
open half-disc of radius `r` at `(x, 0)` is `HalfDisc.disc x r`, the set of points `(a, b)` with
`(a - x) ^ 2 + b ^ 2 < r ^ 2` and `b > 0`. The development follows that of the Niemytzki plane
(`TopologyByExample.Spaces.NiemytzkiPlane`), with half-discs in place of tangent discs.

The topology is finer than the Euclidean one, so the space is submetrizable, hence Hausdorff. The
open upper half-plane is an open dense subspace with its Euclidean topology, so the space is
separable and a Baire space; the half-discs of radius `1 / (n + 1)` show that it is first
countable; vertical segments from the `x`-axis show that it is path connected and locally path
connected. The `x`-axis is a closed discrete subset of cardinality `𝔠`. The closure of a basic
neighbourhood of `(x, 0)` contains the whole diameter of its half-disc, so the space is not
semiregular, and the first coordinate is an unbounded continuous function, so it is not
pseudocompact.

## Main definitions

* `TopologyByExample.HalfDisc`: the half-disc topology.
* `TopologyByExample.HalfDisc.disc`: the open half-disc at a point of the `x`-axis.
* `TopologyByExample.HalfDisc.axis`: the `x`-axis.

## Main statements

* `TopologyByExample.HalfDisc.hasBasis_nhds_axisPt`: the neighbourhoods of a point of the axis.
* `TopologyByExample.HalfDisc.continuous_toPlane`: the topology is finer than the Euclidean one.
* `TopologyByExample.HalfDisc.isOpenEmbedding_ofUpper`: the open upper half-plane is an open
  subspace with its Euclidean topology.
* `TopologyByExample.HalfDisc.isClosed_discreteTopology_mk_axis`: the `x`-axis is a closed
  discrete subset of cardinality `𝔠`.
* The values: `separableSpace`, `firstCountableTopology`, `submetrizableSpace`, `baireSpace`,
  `pathPreconnectedSpace`, `locallyPathConnectedSpace`, `exists_closed_discrete_continuum_le`,
  `not_semiregularSpace`, `not_pseudocompactSpace`.

## References

* L. A. Steen and J. A. Seebach, *Counterexamples in Topology*, 2nd ed., Example 78.

## Tags

half-disc topology, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-- The half-disc topology: the closed upper half-plane `{(x, y) | 0 ≤ y}`, in which a point with
`y > 0` has its Euclidean neighbourhoods, and a point `(x, 0)` has the neighbourhoods
`{(x, 0)} ∪ D`, `D` the part in the open upper half-plane of an open disc centred at `(x, 0)`. -/
def HalfDisc : Type := {p : ℝ × ℝ // 0 ≤ p.2}

namespace HalfDisc

/-! ### Points -/

/-- The point of the plane `ℝ × ℝ` underlying a point of the half-disc space. -/
def toPlane (p : HalfDisc) : ℝ × ℝ := Subtype.val p

/-- Distinct points of the half-disc space lie over distinct points of the plane. -/
theorem toPlane_injective : Injective toPlane := Subtype.val_injective

/-- Every point of the half-disc space has nonnegative second coordinate. -/
theorem snd_nonneg (p : HalfDisc) : 0 ≤ p.toPlane.2 := Subtype.property p

/-- The point of the half-disc space over `(q.1, max q.2 0)`. -/
def ofPlane (q : ℝ × ℝ) : HalfDisc := ⟨(q.1, max q.2 0), le_max_right _ _⟩

/-- `ofPlane` is a right inverse of `toPlane` on the closed upper half-plane. -/
theorem toPlane_ofPlane {q : ℝ × ℝ} (hq : 0 ≤ q.2) : toPlane (ofPlane q) = q := by
  simp [toPlane, ofPlane, max_eq_left hq]

/-- `ofPlane` is a left inverse of `toPlane`. -/
@[simp]
theorem ofPlane_toPlane (p : HalfDisc) : ofPlane (toPlane p) = p :=
  toPlane_injective (toPlane_ofPlane p.snd_nonneg)

/-- The point `(x, 0)` of the `x`-axis. -/
def axisPt (x : ℝ) : HalfDisc := ofPlane (x, 0)

/-- The point `(x, 0)` lies over `(x, 0)`. -/
@[simp]
theorem toPlane_axisPt (x : ℝ) : toPlane (axisPt x) = (x, 0) := toPlane_ofPlane le_rfl

/-- The half-disc space is nonempty. -/
instance : Nonempty HalfDisc := ⟨axisPt 0⟩

/-- The `x`-axis `{(x, 0) | x ∈ ℝ}`. -/
def axis : Set HalfDisc := {p | p.toPlane.2 = 0}

/-- A point of the `x`-axis is `axisPt` of its first coordinate. -/
theorem eq_axisPt {p : HalfDisc} (hp : p.toPlane.2 = 0) : p = axisPt p.toPlane.1 :=
  toPlane_injective (by rw [toPlane_axisPt]; exact Prod.ext rfl hp)

/-- The open half-disc of radius `r` at `(x, 0)`: the points `(a, b)` with
`(a - x) ^ 2 + b ^ 2 < r ^ 2` and `b > 0`. -/
def disc (x r : ℝ) : Set HalfDisc :=
  {p | (p.toPlane.1 - x) ^ 2 + p.toPlane.2 ^ 2 < r ^ 2 ∧ 0 < p.toPlane.2}

/-- The same half-disc as a subset of the plane `ℝ × ℝ`. -/
def planeDisc (x r : ℝ) : Set (ℝ × ℝ) := {q | (q.1 - x) ^ 2 + q.2 ^ 2 < r ^ 2 ∧ 0 < q.2}

/-- The half-disc is the preimage of the half-disc in the plane. -/
theorem disc_eq_preimage (x r : ℝ) : disc x r = toPlane ⁻¹' planeDisc x r := rfl

/-- The half-disc in the plane is open. -/
theorem isOpen_planeDisc (x r : ℝ) : IsOpen (planeDisc x r) :=
  (isOpen_lt (f := fun q : ℝ × ℝ ↦ (q.1 - x) ^ 2 + q.2 ^ 2) (by fun_prop) continuous_const).inter
    (isOpen_lt continuous_const continuous_snd)

/-- Points of a half-disc lie in the open upper half-plane. -/
theorem pos_of_mem_disc {x r : ℝ} {p : HalfDisc} (hp : p ∈ disc x r) : 0 < p.toPlane.2 := hp.2

/-- No point of the `x`-axis lies in a half-disc. -/
theorem notMem_disc_of_mem_axis {x r : ℝ} {p : HalfDisc} (hp : p ∈ axis) : p ∉ disc x r :=
  fun h ↦ (pos_of_mem_disc h).ne' hp

/-- Half-discs at the same point increase with the radius. -/
theorem disc_mono {x r s : ℝ} (hr : 0 ≤ r) (h : r ≤ s) : disc x r ⊆ disc x s := fun p hp ↦ by
  refine ⟨?_, hp.2⟩
  have := hp.1
  nlinarith

/-- The point `(x, t)` lies in the half-disc of radius `r` at `(x, 0)` when `0 < t < r`. -/
theorem ofPlane_mem_disc {x r t : ℝ} (ht : 0 < t) (htr : t < r) :
    ofPlane (x, t) ∈ disc x r := by
  simp only [disc, mem_ofPred_eq, toPlane_ofPlane (show 0 ≤ (x, t).2 from ht.le)]
  exact ⟨by nlinarith, ht⟩

/-- A point `(a, b)` of the half-disc of radius `r` at `(x, 0)` has `b < r` and `|a - x| < r`. -/
theorem lt_of_mem_planeDisc {x r : ℝ} {q : ℝ × ℝ} (hq : q ∈ planeDisc x r) (hr : 0 ≤ r) :
    q.2 < r ∧ |q.1 - x| < r := by
  obtain ⟨h, hb⟩ := hq
  exact ⟨abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg (q.1 - x)]) hr |>.trans_le' (le_abs_self _),
    abs_lt_of_sq_lt_sq (by nlinarith [sq_nonneg q.2]) hr⟩

/-! ### The topology -/

/-- The neighbourhood filter of a point of the half-disc space: the Euclidean neighbourhoods for a
point off the `x`-axis, and the sets containing `{p} ∪ disc x r` for some `r > 0` for a point
`p = (x, 0)` of the `x`-axis. -/
def nhdsFilter (p : HalfDisc) : Filter HalfDisc :=
  if p.toPlane.2 = 0 then ⨅ r ∈ Ioi (0 : ℝ), 𝓟 (insert p (disc p.toPlane.1 r))
  else comap toPlane (𝓝 p.toPlane)

/-- The neighbourhood basis at a point of the `x`-axis. -/
theorem hasBasis_nhdsFilter_axis {p : HalfDisc} (hp : p.toPlane.2 = 0) :
    (nhdsFilter p).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ insert p (disc p.toPlane.1 r) := by
  simp only [nhdsFilter, hp, ↓reduceIte]
  refine hasBasis_biInf_principal ?_ ⟨1, one_pos⟩
  intro r hr s hs
  refine ⟨min r s, lt_min hr hs, ?_, ?_⟩ <;>
    exact insert_subset_insert (disc_mono (le_min hr.le hs.le) (by simp))

/-- If `V` is an open set of the plane contained in the open upper half-plane, its preimage is a
neighbourhood (in `nhdsFilter`) of each of its points. -/
theorem preimage_mem_nhdsFilter {V : Set (ℝ × ℝ)} (hV : IsOpen V) (hVpos : ∀ q ∈ V, 0 < q.2)
    {p : HalfDisc} (hp : p.toPlane ∈ V) : toPlane ⁻¹' V ∈ nhdsFilter p := by
  simp only [nhdsFilter, (hVpos _ hp).ne', ↓reduceIte]
  exact preimage_mem_comap (hV.mem_nhds hp)

/-- The half-disc topology: its neighbourhood filters are the filters `nhdsFilter`. -/
instance : TopologicalSpace HalfDisc := .mkOfNhds nhdsFilter

/-- The neighbourhood filters of the half-disc space are the filters `nhdsFilter`. -/
theorem nhds_eq (p : HalfDisc) : 𝓝 p = nhdsFilter p := by
  refine nhds_mkOfNhds _ _ (fun a ↦ ?_) fun a s hs ↦ ?_
  · by_cases ha : a.toPlane.2 = 0
    · exact (hasBasis_nhdsFilter_axis ha).ge_iff.2 fun _ _ ↦ mem_insert _ _
    · simp only [nhdsFilter, ha, ↓reduceIte]
      exact pure_le_iff.2 fun s hs ↦ by
        obtain ⟨t, ht, hts⟩ := mem_comap.1 hs
        exact hts (show a.toPlane ∈ t from mem_of_mem_nhds ht)
  · by_cases ha : a.toPlane.2 = 0
    · obtain ⟨r, hr, hrs⟩ := (hasBasis_nhdsFilter_axis ha).mem_iff.1 hs
      refine mem_of_superset ((hasBasis_nhdsFilter_axis ha).mem_of_mem hr) fun y hy ↦ ?_
      rcases hy with rfl | hy
      · exact hs
      · refine mem_of_superset (preimage_mem_nhdsFilter (isOpen_planeDisc _ r)
          (fun q hq ↦ hq.2) hy) fun z hz ↦ hrs (Or.inr hz)
    · have hpos : 0 < a.toPlane.2 := lt_of_le_of_ne a.snd_nonneg (Ne.symm ha)
      simp only [nhdsFilter, ha, ↓reduceIte] at hs ⊢
      obtain ⟨t, ht, hts⟩ := mem_comap.1 hs
      set V := interior t ∩ {q : ℝ × ℝ | 0 < q.2}
      have hV : IsOpen V := isOpen_interior.inter (isOpen_lt continuous_const continuous_snd)
      have haV : a.toPlane ∈ V := ⟨mem_interior_iff_mem_nhds.2 ht, hpos⟩
      filter_upwards [preimage_mem_comap (hV.mem_nhds haV)] with y hy
      exact mem_of_superset (preimage_mem_nhdsFilter hV (fun q hq ↦ hq.2) hy)
        fun z hz ↦ hts (show z.toPlane ∈ t from interior_subset hz.1)

/-- At a point off the `x`-axis the neighbourhoods are the Euclidean ones. -/
theorem nhds_of_ne_zero {p : HalfDisc} (hp : p.toPlane.2 ≠ 0) :
    𝓝 p = comap toPlane (𝓝 p.toPlane) := by
  simp only [nhds_eq, nhdsFilter, hp, ↓reduceIte]

/-- At a point off the `x`-axis the neighbourhoods are the Euclidean ones. -/
theorem nhds_of_pos {p : HalfDisc} (hp : 0 < p.toPlane.2) :
    𝓝 p = comap toPlane (𝓝 p.toPlane) :=
  nhds_of_ne_zero hp.ne'

/-- The neighbourhood basis at a point `(x, 0)` of the `x`-axis: the sets `{(x, 0)} ∪ disc x r`,
`r > 0`. -/
theorem hasBasis_nhds_axisPt (x : ℝ) :
    (𝓝 (axisPt x)).HasBasis (fun r : ℝ ↦ 0 < r) fun r ↦ insert (axisPt x) (disc x r) := by
  rw [nhds_eq]
  simpa using hasBasis_nhdsFilter_axis (p := axisPt x) (by simp)

/-- The preimage of an open set of the plane contained in the open upper half-plane is open. -/
theorem isOpen_preimage_toPlane {V : Set (ℝ × ℝ)} (hV : IsOpen V) (hVpos : ∀ q ∈ V, 0 < q.2) :
    IsOpen (toPlane ⁻¹' V) :=
  isOpen_iff_mem_nhds.2 fun _ hp ↦ (nhds_eq _).symm ▸ preimage_mem_nhdsFilter hV hVpos hp

/-- Every half-disc is open. -/
theorem isOpen_disc (x r : ℝ) : IsOpen (disc x r) :=
  isOpen_preimage_toPlane (isOpen_planeDisc x r) fun _ hq ↦ hq.2

/-- A half-disc of positive radius together with its centre is open. -/
theorem isOpen_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    IsOpen (insert (axisPt x) (disc x r)) := by
  refine isOpen_iff_mem_nhds.2 fun p hp ↦ ?_
  rcases hp with rfl | hp
  · exact (hasBasis_nhds_axisPt x).mem_of_mem hr
  · exact mem_of_superset ((isOpen_disc x r).mem_nhds hp) (subset_insert _ _)

/-- The open upper half-plane is open. -/
theorem isOpen_compl_axis : IsOpen axisᶜ := by
  convert isOpen_preimage_toPlane (isOpen_lt continuous_const continuous_snd)
    fun (q : ℝ × ℝ) (hq : 0 < q.2) ↦ hq using 1
  ext p
  simp [axis, lt_iff_le_and_ne, p.snd_nonneg, eq_comm]

/-- The `x`-axis is closed. -/
theorem isClosed_axis : IsClosed axis := isOpen_compl_iff.1 isOpen_compl_axis

/-- **The topology is finer than the Euclidean one**: the map to the plane is continuous. -/
theorem continuous_toPlane : Continuous toPlane := by
  refine continuous_iff_continuousAt.2 fun p ↦ ?_
  by_cases hp : p.toPlane.2 = 0
  · rw [eq_axisPt hp]
    refine ((hasBasis_nhds_axisPt _).tendsto_iff Metric.nhds_basis_ball).2 fun ε hε ↦
      ⟨ε, hε, fun q hq ↦ ?_⟩
    rcases hq with rfl | hq
    · exact Metric.mem_ball_self hε
    · obtain ⟨h1, h2⟩ := lt_of_mem_planeDisc hq hε.le
      have h0 := q.snd_nonneg
      rw [Metric.mem_ball, toPlane_axisPt, Prod.dist_eq, Real.dist_eq, Real.dist_eq, sub_zero,
        abs_of_nonneg h0]
      exact max_lt h2 h1
  · rw [ContinuousAt, nhds_of_ne_zero hp]
    exact tendsto_comap

/-- `ofPlane` is continuous at every point of the open upper half-plane. -/
theorem continuousAt_ofPlane {q : ℝ × ℝ} (hq : 0 < q.2) : ContinuousAt ofPlane q := by
  have h : (ofPlane q).toPlane.2 ≠ 0 := by rw [toPlane_ofPlane hq.le]; exact hq.ne'
  rw [ContinuousAt, nhds_of_ne_zero h, tendsto_comap_iff, toPlane_ofPlane hq.le]
  have hc : Continuous fun q : ℝ × ℝ ↦ (q.1, max q.2 0) := by fun_prop
  simpa [Function.comp_def, toPlane, ofPlane, max_eq_left hq.le] using hc.tendsto q

/-- The half-disc space is Hausdorff, since its topology is finer than the Euclidean one. -/
instance t2Space : T2Space HalfDisc :=
  .of_injective_continuous toPlane_injective continuous_toPlane

/-- **The half-disc topology is submetrizable**: it is finer than the Euclidean topology of the
closed upper half-plane. -/
theorem submetrizableSpace : SubmetrizableSpace HalfDisc :=
  @SubmetrizableSpace.of_le HalfDisc _ (instTopologicalSpaceSubtype : TopologicalSpace
    {p : ℝ × ℝ // 0 ≤ p.2}) (continuous_id_iff_le.1 (continuous_toPlane.subtype_mk _))
    (inferInstanceAs (SubmetrizableSpace {p : ℝ × ℝ // 0 ≤ p.2}))

/-- `ofPlane q` lies in a half-disc iff `q` lies in the corresponding half-disc of the plane. -/
theorem ofPlane_mem_disc_iff {x r : ℝ} {q : ℝ × ℝ} (hq : 0 ≤ q.2) :
    ofPlane q ∈ disc x r ↔ q ∈ planeDisc x r := by
  rw [disc_eq_preimage, mem_preimage, toPlane_ofPlane hq]

/-- `ofPlane` is continuous on the open upper half-plane. -/
theorem continuousOn_ofPlane {V : Set (ℝ × ℝ)} (hV : ∀ q ∈ V, 0 < q.2) : ContinuousOn ofPlane V :=
  fun q hq ↦ (continuousAt_ofPlane (hV q hq)).continuousWithinAt

/-- The vertical line `t ↦ (x, max t 0)` is continuous: as `t` decreases to `0`, the point
`(x, t)` enters every half-disc at `(x, 0)`. -/
theorem continuous_ofPlane_vertical (x : ℝ) : Continuous fun t : ℝ ↦ ofPlane (x, t) := by
  refine continuous_iff_continuousAt.2 fun t ↦ ?_
  rcases lt_trichotomy t 0 with ht | rfl | ht
  · refine continuousAt_const.congr (f := fun _ ↦ axisPt x) ?_
    filter_upwards [Iio_mem_nhds ht] with u hu
    exact toPlane_injective (by simp [toPlane, ofPlane, axisPt, max_eq_right hu.le])
  · refine ((hasBasis_nhds_axisPt x).tendsto_right_iff).2 fun r hr ↦ ?_
    filter_upwards [Iio_mem_nhds hr] with u hu
    rcases le_or_gt u 0 with hu0 | hu0
    · left
      exact toPlane_injective (by simp [toPlane, ofPlane, axisPt, max_eq_right hu0])
    · exact Or.inr (ofPlane_mem_disc hu0 hu)
  · exact (continuousAt_ofPlane (q := (x, t)) ht).comp (by fun_prop)

/-! ### The open upper half-plane -/

/-- The inclusion of the open upper half-plane `{q : ℝ × ℝ | 0 < q.2}`, with its Euclidean
topology, into the half-disc space. -/
def ofUpper (q : {q : ℝ × ℝ // 0 < q.2}) : HalfDisc := ofPlane q.val

/-- The inclusion of the open upper half-plane lies over the identity. -/
@[simp]
theorem toPlane_ofUpper (q : {q : ℝ × ℝ // 0 < q.2}) : toPlane (ofUpper q) = q.val :=
  toPlane_ofPlane q.property.le

/-- The image of the open upper half-plane is the complement of the `x`-axis. -/
theorem range_ofUpper : range ofUpper = axisᶜ := by
  ext p
  constructor
  · rintro ⟨q, rfl⟩
    simp [axis, q.property.ne']
  · intro hp
    exact ⟨⟨p.toPlane, lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)⟩, by simp [ofUpper]⟩

/-- **The open upper half-plane is an open Euclidean subspace**: the inclusion of the open upper
half-plane, with its Euclidean topology, is an open embedding. -/
theorem isOpenEmbedding_ofUpper : IsOpenEmbedding ofUpper := by
  refine .of_continuous_injective_isOpenMap ?_ ?_ ?_
  · exact continuous_iff_continuousAt.2 fun q ↦
      (continuousAt_ofPlane q.property).comp continuous_subtypeVal.continuousAt
  · intro a b h
    exact Subtype.ext (by simpa using congrArg toPlane h)
  · intro U hU
    obtain ⟨V, hV, rfl⟩ := isOpen_induced_iff.1 hU
    convert isOpen_preimage_toPlane (hV.inter (isOpen_lt continuous_const continuous_snd))
      fun q hq ↦ hq.2 using 1
    ext p
    constructor
    · rintro ⟨q, hq, rfl⟩
      exact ⟨by simpa using hq, by simp⟩
    · rintro ⟨h1, h2⟩
      exact ⟨⟨p.toPlane, h2⟩, h1, by simp [ofUpper]⟩

/-- The open upper half-plane is dense. -/
theorem denseRange_ofUpper : DenseRange ofUpper := by
  refine fun p ↦ ?_
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    refine (mem_closure_iff_nhds_basis' (hasBasis_nhds_axisPt x)).2 fun r hr ↦ ?_
    refine ⟨ofPlane (x, r / 2), Or.inr (ofPlane_mem_disc (half_pos hr) (by linarith)), ?_⟩
    rw [range_ofUpper]
    simp [axis, toPlane_ofPlane (show 0 ≤ (x, r / 2).2 from (half_pos hr).le), hr.ne']
  · exact subset_closure (range_ofUpper ▸ hp)

/-! ### Separability and first countability -/

/-- **The half-disc topology is separable**: the open upper half-plane is dense, and separable. -/
theorem separableSpace : SeparableSpace HalfDisc :=
  denseRange_ofUpper.separableSpace isOpenEmbedding_ofUpper.continuous

/-- **The half-disc topology is first countable**: the half-discs of radius `1 / (n + 1)` at a
point of the `x`-axis form a neighbourhood basis there. -/
theorem firstCountableTopology : FirstCountableTopology HalfDisc := by
  refine ⟨fun p ↦ ?_⟩
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    refine ((hasBasis_nhds_axisPt x).to_hasBasis (p' := fun _ : ℕ ↦ True)
      (s' := fun n ↦ insert (axisPt x) (disc x (1 / (n + 1)))) ?_ ?_).isCountablyGenerated
    · intro r hr
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      exact ⟨n, trivial, insert_subset_insert (disc_mono (by positivity) hn.le)⟩
    · exact fun n _ ↦ ⟨1 / (n + 1), Nat.one_div_pos_of_nat, subset_rfl⟩
  · rw [nhds_of_ne_zero hp]
    infer_instance

/-! ### Path connectedness -/

/-- A half-disc in the plane is star-convex about the point `(x, r / 2)`. -/
theorem starConvex_planeDisc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    StarConvex ℝ (x, r / 2) (planeDisc x r) := by
  intro q hq a b ha hb hab
  obtain rfl : a = 1 - b := by linarith
  obtain ⟨hq, hq2⟩ := hq
  have hc : (x - x) ^ 2 + (r / 2) ^ 2 ≤ r ^ 2 := by nlinarith
  simp only [planeDisc, mem_ofPred_eq, Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd,
    smul_eq_mul]
  refine ⟨?_, ?_⟩
  · rcases hb.eq_or_lt with rfl | hb'
    · simp only [sub_zero, one_mul, zero_mul, add_zero]
      nlinarith
    · nlinarith [mul_nonneg (mul_nonneg ha hb) (sq_nonneg (q.1 - x)),
        mul_nonneg (mul_nonneg ha hb) (sq_nonneg (q.2 - r / 2)), sq_nonneg (r / 2)]
  · rcases ha.eq_or_lt with h | h
    · have : b = 1 := by linarith
      subst this
      simpa using hq2
    · exact add_pos_of_pos_of_nonneg (mul_pos h (half_pos hr)) (mul_nonneg hb hq2.le)

/-- Every half-disc of positive radius is path connected. -/
theorem isPathConnected_disc (x : ℝ) {r : ℝ} (hr : 0 < r) : IsPathConnected (disc x r) := by
  have hc : (x, r / 2) ∈ planeDisc x r := ⟨by simp only [sub_self]; nlinarith, half_pos hr⟩
  convert ((starConvex_planeDisc x hr).isPathConnected hc).image'
    (continuousOn_ofPlane fun q hq ↦ hq.2)
  ext p
  constructor
  · intro hp
    exact ⟨p.toPlane, hp, ofPlane_toPlane p⟩
  · rintro ⟨q, hq, rfl⟩
    exact (ofPlane_mem_disc_iff hq.2.le).2 hq

/-- A half-disc of positive radius together with its centre is path connected: the vertical
segment from `(x, 0)` to `(x, r / 2)` lies in it. -/
theorem isPathConnected_insert_disc (x : ℝ) {r : ℝ} (hr : 0 < r) :
    IsPathConnected (insert (axisPt x) (disc x r)) := by
  have hc : ofPlane (x, r / 2) ∈ disc x r := ofPlane_mem_disc (half_pos hr) (by linarith)
  refine ⟨ofPlane (x, r / 2), mem_insert_of_mem _ hc, fun {y} hy ↦ ?_⟩
  rcases hy with rfl | hy
  · let γ : Path (axisPt x) (ofPlane (x, r / 2)) :=
      { toFun := fun t ↦ ofPlane (x, r / 2 * t)
        continuous_toFun := (continuous_ofPlane_vertical x).comp (by fun_prop)
        source' := by simp [axisPt]
        target' := by simp }
    refine JoinedIn.symm ⟨γ, fun t ↦ ?_⟩
    change ofPlane (x, r / 2 * (t : ℝ)) ∈ insert (axisPt x) (disc x r)
    rcases (unitInterval.nonneg t).eq_or_lt with ht | ht
    · left
      rw [← ht, mul_zero]
      rfl
    · right
      exact ofPlane_mem_disc (by positivity) (by nlinarith [unitInterval.le_one t])
  · exact ((isPathConnected_disc x hr).joinedIn _ hc _ hy).mono (subset_insert _ _)

/-- The open upper half-plane is path connected. -/
theorem isPathConnected_compl_axis : IsPathConnected (ofPlane '' {q : ℝ × ℝ | 0 < q.2}) := by
  have hconv : Convex ℝ {q : ℝ × ℝ | 0 < q.2} := by
    intro a ha b hb s t hs ht hst
    simp only [mem_ofPred_eq, Prod.snd_add, Prod.smul_snd, smul_eq_mul] at ha hb ⊢
    rcases hs.eq_or_lt with rfl | hs
    · simp only [zero_add] at hst
      simp [hst, hb]
    · positivity
  exact (hconv.isPathConnected ⟨(0, 1), by simp⟩).image' (continuousOn_ofPlane fun _ h ↦ h)

/-- **The half-disc topology is path connected.** -/
theorem pathPreconnectedSpace : PathPreconnectedSpace HalfDisc := by
  have key : ∀ p : HalfDisc, Joined p (ofPlane (0, 1)) := by
    have h01 : ofPlane (0, 1) ∈ ofPlane '' {q : ℝ × ℝ | 0 < q.2} := ⟨(0, 1), by simp, rfl⟩
    have hup : ∀ q : ℝ × ℝ, 0 < q.2 → Joined (ofPlane q) (ofPlane (0, 1)) := fun q hq ↦
      (isPathConnected_compl_axis.joinedIn _ ⟨q, hq, rfl⟩ _ h01).joined
    intro p
    by_cases hp : p.toPlane.2 = 0
    · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
      exact ((isPathConnected_insert_disc x one_pos).joinedIn _ (mem_insert _ _) _
        (mem_insert_of_mem _ (ofPlane_mem_disc (by norm_num : (0 : ℝ) < 1 / 2)
          (by norm_num)))).joined.trans (hup (x, 1 / 2) (by norm_num))
    · rw [← ofPlane_toPlane p]
      exact hup _ (lt_of_le_of_ne p.snd_nonneg (Ne.symm hp))
  exact ⟨fun p q ↦ (key p).trans (key q).symm⟩

/-- **The half-disc topology is locally path connected**: the sets `{(x, 0)} ∪ disc x r` at a point
of the `x`-axis, and small Euclidean balls elsewhere, are path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace HalfDisc := by
  refine ⟨fun p ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨t, ⟨ht, _⟩, hts⟩ ↦ mem_of_superset ht hts⟩⟩⟩
  by_cases hp : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
    obtain ⟨r, hr, hrs⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 hs
    exact ⟨_, ⟨(hasBasis_nhds_axisPt x).mem_of_mem hr, isPathConnected_insert_disc x hr⟩, hrs⟩
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm hp)
    have hs' : s ∈ comap toPlane (𝓝 p.toPlane) := nhds_of_ne_zero hp ▸ hs
    obtain ⟨t, ht, hts⟩ := mem_comap.1 hs'
    obtain ⟨ε, hε, hεt⟩ := Metric.mem_nhds_iff.1 ht
    set δ := min ε p.toPlane.2
    have hδ : 0 < δ := lt_min hε hpos
    have hBpos : ∀ q ∈ Metric.ball p.toPlane δ, 0 < q.2 := fun q hq ↦ by
      rw [Metric.mem_ball, Prod.dist_eq, Real.dist_eq, Real.dist_eq] at hq
      have := abs_sub_lt_iff.1 ((le_max_right _ _).trans_lt hq)
      linarith [min_le_right ε p.toPlane.2]
    refine ⟨ofPlane '' Metric.ball p.toPlane δ, ⟨?_, ?_⟩, ?_⟩
    · rw [nhds_of_ne_zero hp]
      exact mem_of_superset (preimage_mem_comap (Metric.ball_mem_nhds _ hδ))
        fun z hz ↦ ⟨z.toPlane, hz, ofPlane_toPlane z⟩
    · exact ((convex_ball _ _).isPathConnected ⟨_, Metric.mem_ball_self hδ⟩).image'
        (continuousOn_ofPlane hBpos)
    · rintro _ ⟨q, hq, rfl⟩
      refine hts (show toPlane (ofPlane q) ∈ t from ?_)
      rw [toPlane_ofPlane (hBpos q hq).le]
      exact hεt (Metric.ball_subset_ball (min_le_left _ _) hq)

/-! ### The Baire property -/

/-- The closed upper half-plane, with its Euclidean topology, is a Baire space: it is a closed
subset of the complete metric space `ℝ × ℝ`. -/
theorem baireSpace_closedHalfPlane : BaireSpace {q : ℝ × ℝ // 0 ≤ q.2} := by
  have : CompleteSpace {q : ℝ × ℝ // 0 ≤ q.2} :=
    (isClosed_le continuous_const continuous_snd : IsClosed {q : ℝ × ℝ | 0 ≤ q.2}).completeSpace_coe
  infer_instance

/-- **The half-disc topology is a Baire space**: the identity onto the closed upper half-plane with
its Euclidean topology is continuous, and every nonempty open set contains a nonempty Euclidean
open set. -/
theorem baireSpace : BaireSpace HalfDisc := by
  have := baireSpace_closedHalfPlane
  refine baireSpace_of_continuous_of_surjective
    (f := fun p : HalfDisc ↦ (⟨p.toPlane, p.snd_nonneg⟩ : {q : ℝ × ℝ // 0 ≤ q.2}))
    (continuous_toPlane.subtype_mk _) (fun q ↦ ⟨show HalfDisc from q, rfl⟩) fun U hU hne ↦ ?_
  obtain ⟨v, hvU, hv⟩ : ∃ v ∈ U, 0 < v.toPlane.2 := by
    obtain ⟨u, hu⟩ := hne
    by_cases h : u.toPlane.2 = 0
    · obtain ⟨x, rfl⟩ : ∃ x, u = axisPt x := ⟨_, eq_axisPt h⟩
      obtain ⟨r, hr, hrU⟩ := (hasBasis_nhds_axisPt x).mem_iff.1 (hU.mem_nhds hu)
      refine ⟨ofPlane (x, r / 2), hrU (Or.inr (ofPlane_mem_disc (half_pos hr) (by linarith))), ?_⟩
      rw [toPlane_ofPlane (show 0 ≤ (x, r / 2).2 from (half_pos hr).le)]
      exact half_pos hr
    · exact ⟨u, hu, lt_of_le_of_ne u.snd_nonneg (Ne.symm h)⟩
  have hU' : U ∈ comap toPlane (𝓝 v.toPlane) := nhds_of_pos hv ▸ hU.mem_nhds hvU
  obtain ⟨t, ht, hts⟩ := mem_comap.1 hU'
  refine ⟨Subtype.val ⁻¹' interior t, isOpen_interior.preimage continuous_subtypeVal,
    ⟨⟨v.toPlane, v.snd_nonneg⟩, mem_interior_iff_mem_nhds.2 ht⟩, fun p hp ↦ hts ?_⟩
  exact interior_subset (s := t) hp

/-! ### The `x`-axis -/

/-- **The `x`-axis is discrete**: as a subspace, the `x`-axis is discrete, since
`{(x, 0)} ∪ disc x 1` meets it only in `(x, 0)`. -/
theorem discreteTopology_axis : DiscreteTopology axis := by
  refine discreteTopology_iff_isOpen_singleton.2 fun ⟨p, hp⟩ ↦ ?_
  obtain ⟨x, rfl⟩ : ∃ x, p = axisPt x := ⟨_, eq_axisPt hp⟩
  refine isOpen_induced_iff.2 ⟨_, isOpen_insert_disc x one_pos, ?_⟩
  ext ⟨q, hq⟩
  simp only [mem_preimage, mem_insert_iff, mem_singleton_iff, Subtype.mk.injEq]
  exact or_iff_left (notMem_disc_of_mem_axis hq)

/-- **The `x`-axis has the cardinality of the continuum.** -/
theorem cardinal_axis : #axis = 𝔠 := by
  rw [← Cardinal.mk_real]
  refine Equiv.cardinal_eq ⟨fun p ↦ p.val.toPlane.1, fun x ↦ ⟨axisPt x, by simp [axis]⟩, ?_, ?_⟩
  · rintro ⟨p, hp⟩
    exact Subtype.ext (eq_axisPt hp).symm
  · intro x
    simp

/-- **The `x`-axis is a closed discrete subset of cardinality `𝔠`.** -/
theorem isClosed_discreteTopology_mk_axis : IsClosed axis ∧ DiscreteTopology axis ∧ #axis = 𝔠 :=
  ⟨isClosed_axis, discreteTopology_axis, cardinal_axis⟩

/-- **Some closed discrete subset has cardinality at least `𝔠`**: the `x`-axis. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set HalfDisc, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨axis, isClosed_axis, isDiscrete_iff_discreteTopology.2 discreteTopology_axis, cardinal_axis.ge⟩

/-! ### Negative properties -/

/-- **The half-disc topology is not pseudocompact**: the first coordinate is a continuous unbounded
function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace HalfDisc := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range
    ⟨fun p ↦ p.toPlane.1, continuous_fst.comp continuous_toPlane⟩
  have := hM (mem_range_self (axisPt (M + 1)))
  simp only [ContinuousMap.coe_mk, toPlane_axisPt] at this
  linarith

/-- **The closure of a basic neighbourhood of a point of the axis contains the diameter of its
half-disc**, and indeed a basic neighbourhood of each point of it: for `|a - x| < r`, the point
`(a, 0)` is the limit of the points `(a, t)` of `disc x r`, and a small half-disc at `(a, 0)` lies
inside `disc x r`. -/
theorem insert_disc_subset_closure {x r a : ℝ} (ha : |a - x| < r) :
    ∃ s > 0, insert (axisPt a) (disc a s) ⊆ closure (insert (axisPt x) (disc x r)) := by
  have hr : 0 < r := (abs_nonneg _).trans_lt ha
  set s := (r - |a - x|) / 2
  have hs : 0 < s := by simp only [s]; linarith
  have hsub : disc a s ⊆ disc x r := by
    intro p hp
    refine ⟨?_, hp.2⟩
    obtain ⟨h, hb⟩ := hp
    have h1 : |p.toPlane.1 - a| < s := abs_lt_of_sq_lt_sq (by nlinarith) hs.le
    have h2 : p.toPlane.2 < s := abs_lt_of_sq_lt_sq (by nlinarith) hs.le |>.trans_le'
      (le_abs_self _)
    have h3 : |p.toPlane.1 - x| < (r + |a - x|) / 2 := by
      calc |p.toPlane.1 - x| = |(p.toPlane.1 - a) + (a - x)| := by ring_nf
        _ ≤ |p.toPlane.1 - a| + |a - x| := abs_add_le _ _
        _ < (r + |a - x|) / 2 := by simp only [s] at h1; linarith
    have h4 : (p.toPlane.1 - x) ^ 2 < ((r + |a - x|) / 2) ^ 2 := by
      rw [← sq_abs]; exact pow_lt_pow_left₀ h3 (abs_nonneg _) two_ne_zero
    have h5 : p.toPlane.2 ^ 2 < s ^ 2 := pow_lt_pow_left₀ h2 hb.le two_ne_zero
    have h6 : |a - x| ^ 2 < r ^ 2 := pow_lt_pow_left₀ ha (abs_nonneg _) two_ne_zero
    simp only [s] at h5
    nlinarith [sq_abs (a - x)]
  refine ⟨s, hs, insert_subset ?_ ((hsub.trans (subset_insert _ _)).trans subset_closure)⟩
  -- `(a, 0)` is the limit of the points `(a, t)`, `t → 0⁺`, of `disc a s`
  have hc := (continuous_ofPlane_vertical a).tendsto 0
  have h0 : ofPlane (a, 0) = axisPt a := rfl
  rw [← h0]
  refine mem_closure_of_tendsto (hc.mono_left (nhdsWithin_le_nhds (s := Ioi 0))) ?_
  filter_upwards [Ioo_mem_nhdsGT hs] with t ht
  exact Or.inr (hsub (ofPlane_mem_disc ht.1 ht.2))

/-- **The half-disc topology is not semiregular.** A regular open set containing `(0, 0)` contains
a basic neighbourhood `{(0, 0)} ∪ disc 0 r`, hence the interior of its closure, which contains the
point `(r / 2, 0)`; so it does not lie in `{(0, 0)} ∪ disc 0 1`. -/
theorem not_semiregularSpace : ¬SemiregularSpace HalfDisc := by
  intro h
  obtain ⟨V, hVreg, hpV, hVW⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    (mem_insert (axisPt 0) (disc 0 1)) (isOpen_insert_disc 0 one_pos)
  have hVreg' : interior (closure V) = V := hVreg
  have hVo : IsOpen V := hVreg' ▸ isOpen_interior
  obtain ⟨r, hr, hrV⟩ := (hasBasis_nhds_axisPt 0).mem_iff.1 (hVo.mem_nhds hpV)
  set a := min (r / 2) (1 / 2)
  have ha : 0 < a := lt_min (half_pos hr) one_half_pos
  have har : |a - 0| < r := by
    rw [sub_zero, abs_of_pos ha]; linarith [min_le_left (r / 2) (1 / 2)]
  obtain ⟨s, hs, hsub⟩ := insert_disc_subset_closure har
  have hmem : axisPt a ∈ V := by
    rw [← hVreg']
    exact interior_maximal (hsub.trans (closure_mono hrV)) (isOpen_insert_disc a hs)
      (mem_insert _ _)
  rcases hVW hmem with h | h
  · have := congrArg (fun p ↦ p.toPlane.1) h
    simp only [toPlane_axisPt] at this
    exact ha.ne' this
  · exact notMem_disc_of_mem_axis (by simp [axis]) h

end HalfDisc

end TopologyByExample

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.HartInfiniteLibrary
section _Consolidated_002

/-!
# Hart (2025): an Infinite Library

This file formalizes Klaas Pieter Hart, *An Infinite Library* (arXiv:2508.13325, August 2025):
a regular ($T_3$) space `HartLibrary` that is **not** completely regular, yet in which:

* every closed set is a $G_\delta$-set (`isGδ_of_isClosed`), and
* every singleton is a zero-set (`exists_continuous_zeroSet_singleton`).

## Construction

Starting from `RawL = {none} ⊔ (Niemytzki × ℕ × ℕ)`, where `none` is the point at infinity `∞` with
basic neighbourhoods `V_k = {none} ∪ {pt p m n | k ≤ m ∧ k ≤ n}`, we glue each column (book) `m`
alternately along the rational and irrational points of the `x`-axis of the Niemytzki plane `N`:

* for even `n` and rational `x`, `pt (axisPt x) m n ~ pt (axisPt x) m (n + 1)`;
* for odd `n` and irrational `x`, `pt (axisPt x) m n ~ pt (axisPt x) m (n + 1)`.

The quotient `HartLibrary` by this equivalence relation has closed quotient map `π`.

## Main results

* `HartLibrary.t1Space`, `HartLibrary.regularSpace`: `HartLibrary` is $T_1$ and regular ($T_3$).
* `HartLibrary.not_completelyRegularSpace`: `HartLibrary` is not completely regular.
* `HartLibrary.isGδ_of_isClosed`: every closed subset of `HartLibrary` is a $G_\delta$-set.
* `HartLibrary.exists_continuous_zeroSet_singleton`: every singleton `{x}` in `HartLibrary` is the
  zero-set `f ⁻¹' {0}` of a continuous real-valued function `f : C(HartLibrary, ℝ)`.

This file was written by Gemini (Google's AI model) working under the direction of David R.
MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Topology

namespace TopologyByExample.HartInfiniteLibrary

/-! ### Section 1: Niemytzki plane lemmas (Hart §1 and Lemma 2.2) -/

/-- In a Baire space, a countable intersection of dense `G_δ` sets is dense. -/
private theorem dense_iInter_of_isGδ_countable {X ι : Type*} [TopologicalSpace X] [BaireSpace X]
    [Countable ι] {G : ι → Set X} (hgd : ∀ i, IsGδ (G i)) (hdense : ∀ i, Dense (G i)) :
    Dense (⋂ i, G i) := by
  have hrep : ∀ i, ∃ U : ℕ → Set X, (∀ k, IsOpen (U k)) ∧ G i = ⋂ k, U k := by
    intro i
    obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hgd i
    by_cases hSe : 𝒮 = ∅
    · subst hSe
      exact ⟨fun _ ↦ univ, fun _ ↦ isOpen_univ, by simpa using h𝒮eq⟩
    · obtain ⟨e, he⟩ := h𝒮cnt.exists_eq_range (ne_empty_iff_nonempty.mp hSe)
      refine ⟨e, fun k ↦ h𝒮o (e k) (he ▸ mem_range_self k), ?_⟩
      rw [h𝒮eq, he, sInter_range]
  choose U hUo hUeq using hrep
  have hEq : (⋂ i, G i) = ⋂ p : ι × ℕ, U p.1 p.2 := by
    ext x
    simp only [mem_iInter, Prod.forall]
    exact ⟨fun h i k ↦ mem_iInter.mp (hUeq i ▸ h i) k,
      fun h i ↦ hUeq i ▸ mem_iInter.mpr (h i)⟩
  rw [hEq]
  refine dense_iInter_of_isOpen (fun p ↦ hUo p.1 p.2) fun p ↦ ?_
  exact (hdense p.1).mono (hUeq p.1 ▸ iInter_subset (U p.1) p.2)

/-- Every subset of the `x`-axis in the Niemytzki plane is closed. -/
theorem isClosed_of_subset_axis {S : Set Niemytzki} (hS : S ⊆ Niemytzki.axis) : IsClosed S := by
  rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
  intro p hp
  by_cases h0 : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
    rw [(Niemytzki.hasBasis_nhds_axisPt x).mem_iff]
    refine ⟨1, zero_lt_one, fun q hq hqS ↦ ?_⟩
    rcases hq with rfl | hq
    · exact hp hqS
    · have hpos := Niemytzki.pos_of_mem_disc hq
      have hzero : q.toPlane.2 = 0 := hS hqS
      linarith
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
    have hopen : IsOpen {q : Niemytzki | 0 < q.toPlane.2} :=
      (isOpen_lt continuous_const continuous_snd).preimage Niemytzki.continuous_toPlane
    refine Filter.mem_of_superset (hopen.mem_nhds hpos) fun q hq hqS ↦ ?_
    have hqpos : 0 < q.toPlane.2 := hq
    have hzero : q.toPlane.2 = 0 := hS hqS
    linarith

/-- Baire category on an open interval `(a, b)`: if a dense `G_δ` subset `G` of `ℝ` is covered by a
countable family `A : ι → Set ℝ`, then some `A i` is dense in a nonempty open subinterval
`(c, d) ⊆ (a, b)`. -/
theorem exists_subinterval_dense_of_countable_cover {ι : Type*} [Countable ι]
    {G : Set ℝ} (hG_gd : IsGδ G) (hG_dense : Dense G)
    {A : ι → Set ℝ} (hcov : G ⊆ ⋃ i, A i) {a b : ℝ} (hab : a < b) :
    ∃ i : ι, ∃ c d : ℝ, a ≤ c ∧ c < d ∧ d ≤ b ∧ Ioo c d ⊆ closure (A i ∩ Ioo c d) := by
  by_contra! hall
  have hno_int : ∀ i : ι, interior (closure (A i)) ∩ Ioo a b = ∅ := by
    intro i
    rw [eq_empty_iff_forall_notMem]
    rintro x ⟨hxint, hxab⟩
    have hopen : IsOpen (interior (closure (A i)) ∩ Ioo a b) := isOpen_interior.inter isOpen_Ioo
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hopen x ⟨hxint, hxab⟩
    refine (hall i (x - δ / 2) (x + δ / 2) ?_ (by linarith) ?_) ?_
    · have hmem : x - δ / 2 ∈ Ioo a b :=
        (hball (by
          rw [Metric.mem_ball, Real.dist_eq, sub_sub_cancel_left, abs_neg,
            abs_of_pos (by linarith)]
          linarith)).2
      exact hmem.1.le
    · have hmem : x + δ / 2 ∈ Ioo a b :=
        (hball (by
          rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
          linarith)).2
      exact hmem.2.le
    · intro y hy
      have hy_ball : y ∈ Metric.ball x δ := by
        rw [Metric.mem_ball, Real.dist_eq, abs_lt]
        exact ⟨by linarith [hy.1], by linarith [hy.2]⟩
      have hy_cl : y ∈ closure (A i) := interior_subset (hball hy_ball).1
      rw [mem_closure_iff] at hy_cl ⊢
      intro U hUo hyU
      obtain ⟨z, hzU, hzA⟩ := hy_cl (U ∩ Ioo (x - δ / 2) (x + δ / 2))
        (hUo.inter isOpen_Ioo) ⟨hyU, hy⟩
      exact ⟨z, hzU.1, hzA, hzU.2⟩
  let W : ι → Set ℝ := fun i ↦ (closure (A i) ∩ Icc a b)ᶜ
  have hW_open : ∀ i, IsOpen (W i) := fun i ↦ (isClosed_closure.inter isClosed_Icc).isOpen_compl
  have hW_dense : ∀ i, Dense (W i) := by
    intro i
    rw [dense_iff_inter_open]
    intro O hOo ⟨x, hxO⟩
    by_cases hsub : O ⊆ Icc a b
    · obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hOo x hxO
      have hx_ab : a ≤ x ∧ x ≤ b := hsub hxO
      have hne_oo : (O ∩ Ioo a b).Nonempty := by
        by_cases hxa : x = a
        · refine ⟨a + min (δ / 2) ((b - a) / 2), ?_, ?_, ?_⟩
          · exact hball (by
              rw [Metric.mem_ball, hxa, Real.dist_eq, add_sub_cancel_left,
                abs_of_pos (lt_min (by linarith) (by linarith))]
              linarith [min_le_left (δ / 2) ((b - a) / 2)])
          · linarith [lt_min (show 0 < δ / 2 by linarith) (show 0 < (b - a) / 2 by linarith)]
          · linarith [min_le_right (δ / 2) ((b - a) / 2)]
        · by_cases hxb : x = b
          · refine ⟨b - min (δ / 2) ((b - a) / 2), ?_, ?_, ?_⟩
            · exact hball (by
                rw [Metric.mem_ball, hxb, Real.dist_eq, sub_sub_cancel_left,
                  abs_neg, abs_of_pos (lt_min (by linarith) (by linarith))]
                linarith [min_le_left (δ / 2) ((b - a) / 2)])
            · linarith [min_le_right (δ / 2) ((b - a) / 2)]
            · linarith [lt_min (show 0 < δ / 2 by linarith) (show 0 < (b - a) / 2 by linarith)]
          · exact ⟨x, hxO, lt_of_le_of_ne hx_ab.1 (Ne.symm hxa), lt_of_le_of_ne hx_ab.2 hxb⟩
      by_contra! hdisj
      have hsub_cl : O ∩ Ioo a b ⊆ closure (A i) := by
        intro y hy
        by_contra hnot
        have : y ∈ O ∩ W i := ⟨hy.1, fun h ↦ hnot h.1⟩
        exact absurd this (by rw [hdisj]; exact notMem_empty y)
      obtain ⟨y, hy⟩ := hne_oo
      have hy_int : y ∈ interior (closure (A i)) ∩ Ioo a b :=
        ⟨mem_interior.mpr ⟨O ∩ Ioo a b, hsub_cl, hOo.inter isOpen_Ioo, hy⟩, hy.2⟩
      rw [hno_int i] at hy_int
      exact hy_int
    · rw [not_subset] at hsub
      obtain ⟨y, hyO, hyIcc⟩ := hsub
      exact ⟨y, hyO, fun h ↦ hyIcc h.2⟩
  have hW_gd : IsGδ (⋂ i, W i) := .iInter_of_isOpen hW_open
  have hW_inter_dense : Dense (⋂ i, W i) := dense_iInter_of_isOpen hW_open hW_dense
  have hres_dense : Dense (G ∩ ⋂ i, W i) := by
    have hEq : G ∩ ⋂ i, W i = ⋂ b : Bool, if b then G else ⋂ i, W i := by
      ext x; simp [Bool.forall_bool, and_comm]
    rw [hEq]
    refine dense_iInter_of_isGδ_countable (fun b ↦ by cases b <;> assumption)
      (fun b ↦ by cases b <;> assumption)
  obtain ⟨x, hxab, hxG, hxW⟩ :=
    (dense_iff_inter_open.mp hres_dense) (Ioo a b) isOpen_Ioo
      ⟨(a + b) / 2, by linarith, by linarith⟩
  obtain ⟨i, hxi⟩ := mem_iUnion.mp (hcov hxG)
  exact (mem_iInter.mp hxW i) ⟨subset_closure hxi, Ioo_subset_Icc_self hxab⟩

/-- Hart Lemma 1.1: if `a_k → a` in `ℝ`, then `disc a r ⊆ ⋃ k, disc (a_k) r`. -/
theorem disc_subset_iUnion_of_tendsto {a : ℝ} {u : ℕ → ℝ} (hu : Tendsto u atTop (𝓝 a))
    {r : ℝ} {p : Niemytzki} (hp : p ∈ Niemytzki.disc a r) :
    ∃ k : ℕ, p ∈ Niemytzki.disc (u k) r := by
  simp only [Niemytzki.disc, mem_ofPred_eq] at hp ⊢
  have hcont : Continuous (fun t : ℝ ↦ (p.toPlane.1 - t) ^ 2 + p.toPlane.2 ^ 2) := by fun_prop
  have hlt : Tendsto (fun k ↦ (p.toPlane.1 - u k) ^ 2 + p.toPlane.2 ^ 2) atTop
      (𝓝 ((p.toPlane.1 - a) ^ 2 + p.toPlane.2 ^ 2)) :=
    (hcont.tendsto a).comp hu
  exact (hlt.eventually (Iio_mem_nhds hp)).exists

/-- Hart Lemma 1.2: if `D ⊆ ℝ` is dense in `Ioo a b`, then
`⋃ x ∈ Ioo a b, disc x r ⊆ ⋃ d ∈ D ∩ Ioo a b, disc d r`. -/
theorem iUnion_disc_subset_of_dense {a b r : ℝ} {D : Set ℝ}
    (hD : Ioo a b ⊆ closure (D ∩ Ioo a b)) {x : ℝ} (hx : x ∈ Ioo a b)
    {p : Niemytzki} (hp : p ∈ Niemytzki.disc x r) :
    ∃ d ∈ D ∩ Ioo a b, p ∈ Niemytzki.disc d r := by
  obtain ⟨u, hu_mem, hu_tend⟩ := mem_closure_iff_seq_limit.mp (hD hx)
  obtain ⟨k, hk⟩ := disc_subset_iUnion_of_tendsto hu_tend hp
  exact ⟨u k, hu_mem k, hk⟩

/-- If `f : Niemytzki → ℝ` is continuous and `f q ≤ c` on `disc x r` (`r > 0`), then
`f (axisPt x) ≤ c`. -/
theorem le_of_forall_disc_le {f : Niemytzki → ℝ} (hf : Continuous f) {x r c : ℝ} (hr : 0 < r)
    (hle : ∀ q ∈ Niemytzki.disc x r, f q ≤ c) : f (Niemytzki.axisPt x) ≤ c := by
  have hcl : Niemytzki.axisPt x ∈ closure (Niemytzki.disc x r) := by
    rw [mem_closure_iff_nhds_basis (Niemytzki.hasBasis_nhds_axisPt x)]
    intro s hs
    let t := min r s
    have ht : 0 < t := lt_min hr hs
    have htp : (Niemytzki.ofPlane (x, t)).toPlane = (x, t) :=
      Niemytzki.toPlane_ofPlane (q := (x, t)) ht.le
    refine ⟨Niemytzki.ofPlane (x, t), ?_, Or.inr ?_⟩
    · simp only [Niemytzki.disc, mem_ofPred_eq, htp]
      have : t ≤ r := min_le_left r s
      nlinarith
    · simp only [Niemytzki.disc, mem_ofPred_eq, htp]
      have : t ≤ s := min_le_right r s
      nlinarith
  have hmem : f (Niemytzki.axisPt x) ∈ closure (Iic c) :=
    (hf.closure_preimage_subset (Iic c)) (closure_mono (fun q hq ↦ hle q hq) hcl)
  simpa [isClosed_Iic.closure_eq] using hmem

/-- If `f : Niemytzki → ℝ` is continuous and `c ≤ f q` on `disc x r` (`r > 0`), then
`c ≤ f (axisPt x)`. -/
theorem ge_of_forall_disc_ge {f : Niemytzki → ℝ} (hf : Continuous f) {x r c : ℝ} (hr : 0 < r)
    (hge : ∀ q ∈ Niemytzki.disc x r, c ≤ f q) : c ≤ f (Niemytzki.axisPt x) := by
  have h : -f (Niemytzki.axisPt x) ≤ -c :=
    le_of_forall_disc_le hf.neg hr (c := -c) (fun q hq ↦ neg_le_neg (hge q hq))
  linarith

/-- Hart Lemma 1.3 (`PtoQ`): if `f : Niemytzki → ℝ` is continuous and vanishes on a dense `G_δ`
subset `G` of `ℝ`, then for every nonempty open interval `(a, b)` and `ε > 0`, there is a rational
`q ∈ (a, b)` with `f (axisPt q) < ε`. -/
theorem lemma_PtoQ {f : Niemytzki → ℝ} (hf : Continuous f)
    {G : Set ℝ} (hG_gd : IsGδ G) (hG_dense : Dense G)
    (hG_zero : ∀ x ∈ G, f (Niemytzki.axisPt x) = 0)
    {a b : ℝ} (hab : a < b) {ε : ℝ} (hε : 0 < ε) :
    ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ f (Niemytzki.axisPt q) < ε := by
  let A : ℕ → Set ℝ := fun n ↦
    {x ∈ G | ∀ q ∈ Niemytzki.disc x (1 / ((n : ℝ) + 1)), f q < ε / 2}
  have hG_sub : G ⊆ ⋃ n : ℕ, A n := by
    intro x hxG
    have hnhds : f ⁻¹' Iio (ε / 2) ∈ 𝓝 (Niemytzki.axisPt x) :=
      hf.continuousAt.preimage_mem_nhds (Iio_mem_nhds (by rw [hG_zero x hxG]; linarith))
    obtain ⟨r, hr, hsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hnhds
    obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
    refine mem_iUnion.mpr ⟨n, hxG, fun q hq ↦ hsub (Or.inr ?_)⟩
    simp only [Niemytzki.disc, mem_ofPred_eq] at hq ⊢
    have hpos := Niemytzki.pos_of_mem_disc hq
    nlinarith
  obtain ⟨n, c, d, hac, hcd, hdb, hdense⟩ :=
    exists_subinterval_dense_of_countable_cover hG_gd hG_dense hG_sub hab
  obtain ⟨q, hqc, hqd⟩ := exists_rat_btwn hcd
  refine ⟨q, lt_of_le_of_lt hac hqc, lt_of_lt_of_le hqd hdb, ?_⟩
  have hle : f (Niemytzki.axisPt q) ≤ ε / 2 := by
    refine le_of_forall_disc_le hf (r := 1 / ((n : ℝ) + 1)) (by positivity) fun p hp ↦ ?_
    obtain ⟨x, ⟨hxA, _⟩, hpx⟩ := iUnion_disc_subset_of_dense hdense ⟨hqc, hqd⟩ hp
    exact (hxA.2 p hpx).le
  linarith

/-- Hart Lemma 1.4 (`QtoP`): if `f : Niemytzki → ℝ` is continuous, nonnegative, and for every
nonempty open interval `(a, b)` and `ε > 0` there is a rational `q ∈ (a, b)` with
`f (axisPt q) < ε`, then `{x : ℝ | f (axisPt x) = 0}` contains a dense `G_δ` subset of `ℝ`. -/
theorem lemma_QtoP {f : Niemytzki → ℝ} (hf : Continuous f) (hf0 : ∀ p, 0 ≤ f p)
    (hQ : ∀ a b : ℝ, a < b → ∀ ε > 0, ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ f (Niemytzki.axisPt q) < ε) :
    ∃ G : Set ℝ, IsGδ G ∧ Dense G ∧ ∀ x ∈ G, f (Niemytzki.axisPt x) = 0 := by
  let O : ℕ → Set ℝ := fun k ↦ interior {x : ℝ | f (Niemytzki.axisPt x) ≤ 1 / ((k : ℝ) + 1)}
  have hO_dense : ∀ k : ℕ, Dense (O k) := by
    intro k
    rw [dense_iff_inter_open]
    intro U hUo ⟨x₀, hx₀⟩
    obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hUo x₀ hx₀
    have hab : x₀ - δ < x₀ + δ := by linarith
    set ε : ℝ := 1 / (3 * ((k : ℝ) + 1)) with hε_def
    have hε : 0 < ε := by positivity
    let K : ℕ → Set ℝ := fun i ↦ Ioo (((i : ℝ) - 1) * ε) (((i : ℝ) + 1) * ε)
    let A : ℕ × ℕ → Set ℝ := fun in_ ↦
      {x : ℝ | ∀ p ∈ Niemytzki.disc x (1 / ((in_.2 : ℝ) + 1)), f p ∈ K in_.1}
    have hcov : (univ : Set ℝ) ⊆ ⋃ p : ℕ × ℕ, A p := by
      intro x _
      let i : ℕ := ⌊f (Niemytzki.axisPt x) / ε⌋₊
      have hi_mem : f (Niemytzki.axisPt x) ∈ K i := by
        have h1 : (i : ℝ) ≤ f (Niemytzki.axisPt x) / ε :=
          Nat.floor_le (div_nonneg (hf0 _) hε.le)
        have h2 : f (Niemytzki.axisPt x) / ε < (i : ℝ) + 1 := Nat.lt_floor_add_one _
        rw [le_div_iff₀ hε] at h1
        rw [div_lt_iff₀ hε] at h2
        exact ⟨by linarith, h2⟩
      have hnhds : f ⁻¹' K i ∈ 𝓝 (Niemytzki.axisPt x) :=
        hf.continuousAt.preimage_mem_nhds (isOpen_Ioo.mem_nhds hi_mem)
      obtain ⟨r, hr, hsub⟩ := (Niemytzki.hasBasis_nhds_axisPt x).mem_iff.mp hnhds
      obtain ⟨n, hn⟩ := exists_nat_one_div_lt hr
      refine mem_iUnion.mpr ⟨(i, n), fun p hp ↦ hsub (Or.inr ?_)⟩
      simp only [Niemytzki.disc, mem_ofPred_eq] at hp ⊢
      have hpos := Niemytzki.pos_of_mem_disc hp
      nlinarith
    obtain ⟨⟨i, n⟩, c, d, hac, hcd, hdb, hdense⟩ :=
      exists_subinterval_dense_of_countable_cover IsGδ.univ dense_univ hcov hab
    have hbounds : ∀ y ∈ Ioo c d,
        ((i : ℝ) - 1) * ε ≤ f (Niemytzki.axisPt y) ∧
        f (Niemytzki.axisPt y) ≤ ((i : ℝ) + 1) * ε := by
      intro y hy
      constructor
      · refine ge_of_forall_disc_ge hf (r := 1 / ((n : ℝ) + 1)) (by positivity) fun p hp ↦ ?_
        obtain ⟨x, ⟨hxA, _⟩, hpx⟩ := iUnion_disc_subset_of_dense hdense hy hp
        exact (hxA p hpx).1.le
      · refine le_of_forall_disc_le hf (r := 1 / ((n : ℝ) + 1)) (by positivity) fun p hp ↦ ?_
        obtain ⟨x, ⟨hxA, _⟩, hpx⟩ := iUnion_disc_subset_of_dense hdense hy hp
        exact (hxA p hpx).2.le
    obtain ⟨q, hqc, hqd, hqlt⟩ := hQ c d hcd ε hε
    have hqge : ((i : ℝ) - 1) * ε ≤ f (Niemytzki.axisPt q) := (hbounds q ⟨hqc, hqd⟩).1
    have hi_le : (i : ℝ) < 2 := by nlinarith
    have hsub_Ok : Ioo c d ⊆ {x : ℝ | f (Niemytzki.axisPt x) ≤ 1 / ((k : ℝ) + 1)} := by
      intro y hy
      have hle := (hbounds y hy).2
      have h3 : ((i : ℝ) + 1) * ε ≤ 3 * ε := by nlinarith
      have h3e : 3 * ε = 1 / ((k : ℝ) + 1) := by
        rw [hε_def]
        field_simp
      change f (Niemytzki.axisPt y) ≤ 1 / ((k : ℝ) + 1)
      linarith
    refine ⟨(c + d) / 2, ?_, ?_⟩
    · exact hball (by rw [Metric.mem_ball, Real.dist_eq, abs_lt]; constructor <;> linarith)
    · exact mem_interior.mpr ⟨Ioo c d, hsub_Ok, isOpen_Ioo, by linarith, by linarith⟩
  refine ⟨⋂ k : ℕ, O k, .iInter_of_isOpen fun _ ↦ isOpen_interior,
    dense_iInter_of_isOpen (fun _ ↦ isOpen_interior) hO_dense, fun x hx ↦ ?_⟩
  apply le_antisymm _ (hf0 _)
  by_contra! hpos
  obtain ⟨k, hk⟩ := exists_nat_one_div_lt hpos
  have hle : f (Niemytzki.axisPt x) ≤ 1 / ((k : ℝ) + 1) :=
    interior_subset (mem_iInter.mp hx k)
  linarith

/-- Hart Lemma 2.2 (Engelking Exercise 1.5.H): every closed subset of the Niemytzki plane is a
`G_δ`-set. -/
theorem isGδ_of_isClosed_niemytzki {F : Set Niemytzki} (hF : IsClosed F) : IsGδ F := by
  have hEq : F = (F ∩ Niemytzki.axis) ∪ (F ∩ Niemytzki.axisᶜ) := (inter_union_compl F _).symm
  rw [hEq]
  refine IsGδ.union ?_ ?_
  · let U : ℕ → Set Niemytzki := fun k ↦
      ⋃ x ∈ {x : ℝ | Niemytzki.axisPt x ∈ F},
        insert (Niemytzki.axisPt x) (Niemytzki.disc x (1 / ((k : ℝ) + 1)))
    have hUo : ∀ k, IsOpen (U k) := fun k ↦ isOpen_biUnion fun x _ ↦ by
      rw [isOpen_iff_mem_nhds]
      intro p hp
      rcases hp with rfl | hp
      · exact (Niemytzki.hasBasis_nhds_axisPt x).mem_of_mem (by positivity)
      · have hopen_disc : IsOpen (Niemytzki.disc x (1 / ((k : ℝ) + 1))) := by
          rw [Niemytzki.disc_eq_preimage]
          exact (Niemytzki.isOpen_planeDisc x _).preimage Niemytzki.continuous_toPlane
        exact Filter.mem_of_superset (hopen_disc.mem_nhds hp) (subset_insert _ _)
    have hF1_eq : F ∩ Niemytzki.axis = ⋂ k : ℕ, U k := by
      ext p
      constructor
      · rintro ⟨hpF, hpAx⟩
        obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt hpAx⟩
        exact mem_iInter.mpr fun k ↦ mem_biUnion hpF (Or.inl rfl)
      · intro hp
        by_cases h0 : p.toPlane.2 = 0
        · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
          obtain ⟨y, hyF, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hp 0)
          rcases hmem with hEq | hdisc
          · have hxy : x = y := by simpa using congrArg (fun q ↦ q.toPlane.1) hEq
            exact ⟨hxy ▸ hyF, by simp [Niemytzki.axis]⟩
          · have := Niemytzki.pos_of_mem_disc hdisc
            simp at this
        · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
          obtain ⟨k, hk⟩ := exists_nat_one_div_lt (show 0 < p.toPlane.2 / 2 by linarith)
          obtain ⟨y, _, hmem⟩ := mem_iUnion₂.mp (mem_iInter.mp hp k)
          rcases hmem with rfl | hdisc
          · simp at h0
          · simp only [Niemytzki.disc, mem_ofPred_eq] at hdisc
            nlinarith [sq_nonneg (p.toPlane.1 - y)]
    rw [hF1_eq]
    exact .iInter_of_isOpen hUo
  · have hcl : IsClosed (Niemytzki.ofUpper ⁻¹' F) :=
      hF.preimage Niemytzki.isOpenEmbedding_ofUpper.continuous
    have hgd : IsGδ (Niemytzki.ofUpper ⁻¹' F) := hcl.isGδ
    obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hgd
    have himg : F ∩ Niemytzki.axisᶜ =
        range Niemytzki.ofUpper ∩ ⋂ V ∈ 𝒮, Niemytzki.ofUpper '' V := by
      rw [← Niemytzki.range_ofUpper, ← image_preimage_eq_inter_range, h𝒮eq, sInter_eq_biInter]
      ext p
      constructor
      · rintro ⟨q, hq, rfl⟩
        exact ⟨⟨q, rfl⟩, mem_iInter₂.mpr fun V hV ↦ ⟨q, mem_iInter₂.mp hq V hV, rfl⟩⟩
      · rintro ⟨⟨q, rfl⟩, hp⟩
        refine ⟨q, mem_iInter₂.mpr fun V hV ↦ ?_, rfl⟩
        obtain ⟨q', hq'V, hEq⟩ := mem_iInter₂.mp hp V hV
        exact Niemytzki.isOpenEmbedding_ofUpper.injective hEq ▸ hq'V
    rw [himg]
    exact Niemytzki.isOpenEmbedding_ofUpper.isOpen_range.isGδ.inter
      (.biInter_of_isOpen h𝒮cnt fun V hV ↦
        Niemytzki.isOpenEmbedding_ofUpper.isOpenMap V (h𝒮o V hV))

/-! ### Section 2: The Infinite Library `HartLibrary` -/

/-- The pre-quotient space `RawL = {none} ⊔ (Niemytzki × ℕ × ℕ)` of Hart's Infinite Library:
`none` is `∞`, and `pt p m n` is point `p` on sheet `n` of book `m`. -/
inductive RawL : Type
  | none : RawL
  | pt (p : Niemytzki) (m n : ℕ) : RawL

namespace RawL

/-- Basic tail neighbourhood `V_k = {none} ∪ {pt p m n | k ≤ m ∧ k ≤ n}` of `∞` in `RawL`. -/
def tail (k : ℕ) : Set RawL :=
  {x | match x with
    | none => True
    | pt _ m n => k ≤ m ∧ k ≤ n}

/-- Topology on `RawL`: each sheet `N × {(m, n)}` is an open copy of `Niemytzki`, and the sets
`tail k` form a neighbourhood basis at `none` (`∞`). -/
instance instTopologicalSpace : TopologicalSpace RawL where
  IsOpen U :=
    (∀ m n : ℕ, IsOpen {p : Niemytzki | pt p m n ∈ U}) ∧
    (none ∈ U → ∃ k : ℕ, tail k ⊆ U)
  isOpen_univ := ⟨fun _ _ ↦ isOpen_univ, fun _ ↦ ⟨0, subset_univ _⟩⟩
  isOpen_inter U V hU hV := by
    refine ⟨fun m n ↦ (hU.1 m n).inter (hV.1 m n), fun ⟨hU0, hV0⟩ ↦ ?_⟩
    obtain ⟨k₁, hk₁⟩ := hU.2 hU0
    obtain ⟨k₂, hk₂⟩ := hV.2 hV0
    refine ⟨max k₁ k₂, fun x hx ↦ ⟨hk₁ ?_, hk₂ ?_⟩⟩
    · cases x with
      | none => trivial
      | pt p m n => exact ⟨(le_max_left k₁ k₂).trans hx.1, (le_max_left k₁ k₂).trans hx.2⟩
    · cases x with
      | none => trivial
      | pt p m n => exact ⟨(le_max_right k₁ k₂).trans hx.1, (le_max_right k₁ k₂).trans hx.2⟩
  isOpen_sUnion 𝒮 h𝒮 := by
    refine ⟨fun m n ↦ ?_, fun ⟨U, hU𝒮, hU0⟩ ↦ ?_⟩
    · have hEq : {p : Niemytzki | pt p m n ∈ ⋃₀ 𝒮} =
          ⋃ U ∈ 𝒮, {p : Niemytzki | pt p m n ∈ U} := by
        ext p; simp
      rw [hEq]
      exact isOpen_biUnion fun U hU ↦ (h𝒮 U hU).1 m n
    · obtain ⟨k, hk⟩ := (h𝒮 U hU𝒮).2 hU0
      exact ⟨k, hk.trans (subset_sUnion_of_mem hU𝒮)⟩

theorem isOpen_tail (k : ℕ) : IsOpen (tail k) := by
  refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨k, subset_rfl⟩⟩
  by_cases h : k ≤ m ∧ k ≤ n
  · have hEq : {p : Niemytzki | pt p m n ∈ tail k} = univ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_univ
  · have hEq : {p : Niemytzki | pt p m n ∈ tail k} = ∅ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_empty

theorem isClosed_tail (k : ℕ) : IsClosed (tail k) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun h ↦ absurd trivial h⟩
  by_cases h : k ≤ m ∧ k ≤ n
  · have hEq : {p : Niemytzki | pt p m n ∈ (tail k)ᶜ} = ∅ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_empty
  · have hEq : {p : Niemytzki | pt p m n ∈ (tail k)ᶜ} = univ := by ext p; simp [tail, h]
    rw [hEq]; exact isOpen_univ

theorem isClosed_sheet_image (m n : ℕ) {F : Set Niemytzki} (hF : IsClosed F) :
    IsClosed ((fun p : Niemytzki ↦ pt p m n) '' F) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m' n' ↦ ?_, fun _ ↦ ⟨max m n + 1, fun x hx hmem ↦ ?_⟩⟩
  · by_cases h : m = m' ∧ n = n'
    · rcases h with ⟨rfl, rfl⟩
      have hEq : {p : Niemytzki | pt p m n ∈ ((fun q ↦ pt q m n) '' F)ᶜ} = Fᶜ := by
        ext p; simp
      rw [hEq]; exact hF.isOpen_compl
    · have hEq : {p : Niemytzki | pt p m' n' ∈ ((fun q ↦ pt q m n) '' F)ᶜ} = univ := by
        ext p
        simp only [mem_ofPred_eq, mem_compl_iff, mem_image, mem_univ, iff_true, not_exists, not_and]
        intro q _ hEq'
        exact h ⟨(pt.inj hEq').2.1, (pt.inj hEq').2.2⟩
      rw [hEq]; exact isOpen_univ
  · rcases hmem with ⟨p, _, rfl⟩
    have h1 : max m n + 1 ≤ m := hx.1
    omega

theorem isClosed_singleton_none : IsClosed ({none} : Set RawL) := by
  rw [← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun h ↦ absurd rfl h⟩
  have hEq : {p : Niemytzki | pt p m n ∈ ({none} : Set RawL)ᶜ} = univ := by ext p; simp
  rw [hEq]; exact isOpen_univ

open Classical in
/-- Canonical gluing key on `RawL`: identifies `pt (axisPt x) m n` with `pt (axisPt x) m (n + 1)`
for even `n` when `x` is rational, and for odd `n` when `x` is irrational. -/
def glueKey : RawL → Option (Niemytzki × ℕ × ℕ)
  | none => Option.none
  | pt p m n =>
    if p.toPlane.2 = 0 then
      if Irrational p.toPlane.1 then Option.some (p, m, (n + 1) / 2)
      else Option.some (p, m, n / 2)
    else Option.some (p, m, n)

/-- The gluing equivalence relation on `RawL`. -/
def glueSetoid : Setoid RawL := Setoid.ker glueKey

theorem glue_none_iff (x : RawL) : glueSetoid.r none x ↔ x = none := by
  change glueKey none = glueKey x ↔ x = none
  cases x with
  | none => simp [glueKey]
  | pt p m n =>
    simp only [glueKey, reduceCtorEq, iff_false]
    split_ifs <;> simp

open Classical in
theorem glue_pt_iff (p p' : Niemytzki) (m m' n n' : ℕ) :
    glueSetoid.r (pt p m n) (pt p' m' n') ↔
      p = p' ∧ m = m' ∧
        (if p.toPlane.2 = 0 then
          (if Irrational p.toPlane.1 then (n + 1) / 2 = (n' + 1) / 2 else n / 2 = n' / 2)
        else n = n') := by
  change glueKey (pt p m n) = glueKey (pt p' m' n') ↔ _
  simp only [glueKey]
  constructor
  · intro h
    by_cases h0 : p.toPlane.2 = 0 <;> by_cases h0' : p'.toPlane.2 = 0
    · simp only [h0, h0', ↓reduceIte] at h
      by_cases hi : Irrational p.toPlane.1 <;> by_cases hi' : Irrational p'.toPlane.1
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact ⟨h.1, h.2.1, by simp [h0, hi, h.2.2]⟩
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact absurd (h.1 ▸ hi) hi'
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact absurd (h.1 ▸ hi') hi
      · simp only [hi, hi', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
        exact ⟨h.1, h.2.1, by simp [h0, hi, h.2.2]⟩
    · simp only [h0, h0', ↓reduceIte] at h
      split_ifs at h <;> simp only [Option.some.injEq, Prod.mk.injEq] at h <;>
        exact absurd (h.1 ▸ h0) h0'
    · simp only [h0, h0', ↓reduceIte] at h
      split_ifs at h <;> simp only [Option.some.injEq, Prod.mk.injEq] at h <;>
        exact absurd (h.1 ▸ h0') h0
    · simp only [h0, h0', ↓reduceIte, Option.some.injEq, Prod.mk.injEq] at h
      exact ⟨h.1, h.2.1, by simp [h0, h.2.2]⟩
  · rintro ⟨rfl, rfl, h⟩
    by_cases h0 : p.toPlane.2 = 0
    · simp only [h0, ↓reduceIte] at h ⊢
      by_cases hi : Irrational p.toPlane.1
      · simp only [hi, ↓reduceIte] at h ⊢; rw [h]
      · simp only [hi, ↓reduceIte] at h ⊢; rw [h]
    · simp only [h0, ↓reduceIte] at h ⊢; rw [h]

/-- Equivalent points in `RawL` have sheet indices differing by at most `1`. -/
theorem glue_sheet_dist {p p' : Niemytzki} {m m' n n' : ℕ}
    (h : glueSetoid.r (pt p m n) (pt p' m' n')) :
    p = p' ∧ m = m' ∧ n ≤ n' + 1 ∧ n' ≤ n + 1 := by
  obtain ⟨rfl, rfl, h3⟩ := (glue_pt_iff p p' m m' n n').mp h
  refine ⟨rfl, rfl, ?_⟩
  by_cases h0 : p.toPlane.2 = 0
  · simp only [h0, ↓reduceIte] at h3
    by_cases hi : Irrational p.toPlane.1
    · simp only [hi, ↓reduceIte] at h3; omega
    · simp only [hi, ↓reduceIte] at h3; omega
  · simp only [h0, ↓reduceIte] at h3; omega

end RawL

/-- **Hart's Infinite Library** `L`: the quotient of `RawL` by `RawL.glueSetoid`. -/
def HartLibrary : Type := Quotient RawL.glueSetoid

namespace HartLibrary

/-- The quotient topology on `HartLibrary`. -/
instance instTopologicalSpace : TopologicalSpace HartLibrary :=
  instTopologicalSpaceQuotient

/-- The quotient map `π : RawL → HartLibrary`. -/
def pi : RawL → HartLibrary := Quotient.mk RawL.glueSetoid

/-- The point at infinity `∞ ∈ HartLibrary`. -/
def infty : HartLibrary := pi RawL.none

theorem pi_surjective : Surjective pi := Quotient.mk_surjective

theorem isQuotientMap_pi : IsQuotientMap pi := isQuotientMap_quotient_mk'

theorem continuous_pi : Continuous pi := continuous_quotient_mk'

theorem pi_eq_pi_iff (x y : RawL) : pi x = pi y ↔ RawL.glueSetoid.r x y :=
  Quotient.eq (r := RawL.glueSetoid)

theorem pi_eq_infty_iff (x : RawL) : pi x = infty ↔ x = RawL.none := by
  rw [infty, pi_eq_pi_iff]
  exact ⟨fun h ↦ (RawL.glue_none_iff x).mp (RawL.glueSetoid.symm h),
    fun h ↦ RawL.glueSetoid.symm ((RawL.glue_none_iff x).mpr h)⟩

/-- Hart Lemma 2.1 (for the Library): the quotient map `π : RawL → HartLibrary` is a closed map. -/
theorem isClosedMap_pi : IsClosedMap pi := by
  intro F hF
  rw [← isQuotientMap_pi.isClosed_preimage, ← isOpen_compl_iff]
  refine ⟨fun m n ↦ ?_, fun hnone ↦ ?_⟩
  · have hEq : {p : Niemytzki | RawL.pt p m n ∈ (pi ⁻¹' (pi '' F))ᶜ} =
        ({p : Niemytzki | RawL.pt p m n ∈ F} ∪
         {p : Niemytzki | p ∈ Niemytzki.axis ∧ RawL.pt p m n ∈ pi ⁻¹' (pi '' F)})ᶜ := by
      ext p
      simp only [mem_ofPred_eq, mem_compl_iff, mem_preimage, mem_image, mem_union, not_or]
      constructor
      · intro h
        exact ⟨fun hpF ↦ h ⟨RawL.pt p m n, hpF, rfl⟩, fun ⟨_, hp⟩ ↦ h hp⟩
      · rintro ⟨hnotF, hnotAx⟩ ⟨y, hyF, hyEq⟩
        cases y with
        | none =>
          have h1 : RawL.pt p m n = RawL.none := (pi_eq_infty_iff _).mp hyEq.symm
          cases h1
        | pt p' m' n' =>
          obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff p' p m' m n' n).mp
            ((pi_eq_pi_iff _ _).mp hyEq)
          by_cases h0 : p'.toPlane.2 = 0
          · exact hnotAx ⟨h0, ⟨RawL.pt p' m' n', hyF, hyEq⟩⟩
          · simp only [h0, ↓reduceIte] at h3
            subst h3
            exact hnotF hyF
    rw [hEq, isOpen_compl_iff]
    have hFmn : IsClosed {p : Niemytzki | RawL.pt p m n ∈ F} := by
      have hFc := hF.isOpen_compl.1 m n
      rwa [← isOpen_compl_iff]
    exact hFmn.union (isClosed_of_subset_axis fun _ h ↦ h.1)
  · have hnoneF : RawL.none ∈ Fᶜ := fun h ↦ hnone ⟨RawL.none, h, rfl⟩
    obtain ⟨k, hk⟩ := hF.isOpen_compl.2 hnoneF
    refine ⟨k + 1, fun x hx ⟨y, hyF, hyEq⟩ ↦ ?_⟩
    cases x with
    | none =>
      have : y = RawL.none := (pi_eq_infty_iff y).mp hyEq
      subst this
      exact hnoneF hyF
    | pt p m n =>
      cases y with
      | none =>
        have : RawL.pt p m n = RawL.none := (pi_eq_infty_iff _).mp hyEq.symm
        cases this
      | pt p' m' n' =>
        obtain ⟨-, rfl, _, hn'⟩ := RawL.glue_sheet_dist ((pi_eq_pi_iff _ _).mp hyEq)
        have hm_ge : k + 1 ≤ m' := hx.1
        have hn_ge : k + 1 ≤ n := hx.2
        have hy_tail : RawL.pt p' m' n' ∈ RawL.tail k := ⟨by omega, by omega⟩
        exact hk hy_tail hyF

/-- Every singleton in `HartLibrary` is closed (`T1Space`). -/
instance t1Space : T1Space HartLibrary where
  t1 x := by
    obtain ⟨a, rfl⟩ := pi_surjective x
    rw [← image_singleton]
    refine isClosedMap_pi {a} ?_
    cases a with
    | none => exact RawL.isClosed_singleton_none
    | pt p m n =>
      have h := RawL.isClosed_sheet_image m n (isClosed_singleton (x := p))
      rwa [image_singleton] at h

/-- Saturated open neighbourhood `O_k` of `none` in `RawL` satisfying `tail (k + 1) ⊆ O_k ⊆ tail k`.
It removes from `tail k` only those axis points on sheet `n = k` that are glued to sheet `k - 1`. -/
private def satOpenTail (k : ℕ) : Set RawL :=
  RawL.tail k \ {x | ∃ (p : Niemytzki) (m : ℕ), x = RawL.pt p m k ∧ k ≥ 1 ∧
    RawL.glueSetoid.r (RawL.pt p m k) (RawL.pt p m (k - 1))}

private theorem isOpen_satOpenTail (k : ℕ) : IsOpen (satOpenTail k) := by
  refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨k + 1, fun x hx ↦ ?_⟩⟩
  · by_cases hmn : k ≤ m ∧ k ≤ n
    · by_cases hnk : n = k
      · subst hnk
        have hEq : {p : Niemytzki | RawL.pt p m n ∈ satOpenTail n} =
            {p : Niemytzki | n ≥ 1 ∧
              RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m (n - 1))}ᶜ := by
          ext p
          constructor
          · rintro ⟨_, hnot⟩ ⟨hn1, hr⟩
            exact hnot ⟨p, m, rfl, hn1, hr⟩
          · intro h
            refine ⟨hmn, ?_⟩
            rintro ⟨q, m', hEq', hn1, hr⟩
            obtain ⟨rfl, rfl, -⟩ := RawL.pt.inj hEq'
            exact h ⟨hn1, hr⟩
        rw [hEq, isOpen_compl_iff]
        refine isClosed_of_subset_axis fun p ⟨hn1, hr⟩ ↦ ?_
        obtain ⟨-, -, h3⟩ := (RawL.glue_pt_iff p p m m n (n - 1)).mp hr
        by_contra h0
        have h0' : p.toPlane.2 ≠ 0 := h0
        simp only [h0', ↓reduceIte] at h3
        omega
      · have hEq : {p : Niemytzki | RawL.pt p m n ∈ satOpenTail k} = univ := by
          ext p
          simp only [mem_ofPred_eq, mem_univ, iff_true]
          refine ⟨hmn, ?_⟩
          rintro ⟨q, m', hEq', _, _⟩
          exact hnk (RawL.pt.inj hEq').2.2
        rw [hEq]; exact isOpen_univ
    · have hEq : {p : Niemytzki | RawL.pt p m n ∈ satOpenTail k} = ∅ := by
        ext p; simp [satOpenTail, RawL.tail, hmn]
      rw [hEq]; exact isOpen_empty
  · refine ⟨?_, ?_⟩
    · cases x with
      | none => trivial
      | pt p m n =>
        have h1 : k + 1 ≤ m := hx.1
        have h2 : k + 1 ≤ n := hx.2
        exact ⟨by omega, by omega⟩
    · rintro ⟨p, m, rfl, -, -⟩
      have : k + 1 ≤ k := hx.2
      omega

private theorem satOpenTail_saturated (k : ℕ) :
    pi ⁻¹' (pi '' satOpenTail k) = satOpenTail k := by
  ext y
  constructor
  · rintro ⟨x, hx, hEq⟩
    cases x with
    | none =>
      have : y = RawL.none := (pi_eq_infty_iff y).mp hEq.symm
      subst this
      exact hx
    | pt p m n =>
      cases y with
      | none =>
        have : RawL.pt p m n = RawL.none := (pi_eq_infty_iff _).mp hEq
        cases this
      | pt p' m' n' =>
        have hr : RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p' m' n') :=
          (pi_eq_pi_iff _ _).mp hEq
        obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff p p' m m' n n').mp hr
        by_cases hnn' : n = n'
        · subst hnn'; exact hx
        · have h0 : p.toPlane.2 = 0 := by
            by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hnn' h3
          have hmk : k ≤ m := hx.1.1
          have hnk : k ≤ n := hx.1.2
          have hdist : n ≤ n' + 1 ∧ n' ≤ n + 1 := (RawL.glue_sheet_dist hr).2.2
          by_cases hn'k : n' < k
          · have hnk_eq : n = k := by omega
            have hn'k_eq : n' = k - 1 := by omega
            subst hnk_eq; subst hn'k_eq
            exact absurd ⟨p, m, rfl, by omega, hr⟩ hx.2
          · refine ⟨⟨hmk, by omega⟩, ?_⟩
            rintro ⟨q, m'', hEq', hk1, hr'⟩
            obtain ⟨rfl, rfl, rfl⟩ := RawL.pt.inj hEq'
            have htrans : RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m (n' - 1)) :=
              RawL.glueSetoid.trans hr hr'
            have := (RawL.glue_sheet_dist htrans).2.2.1
            omega
  · intro hy
    exact ⟨y, hy, rfl⟩

/-- **Hart Proposition 3.1 (part 1)**: `HartLibrary` is regular ($T_3$). -/
instance regularSpace : RegularSpace HartLibrary := by
  refine RegularSpace.of_exists_mem_nhds_isClosed_subset fun x U hU ↦ ?_
  obtain ⟨W, hWU, hWo, hxW⟩ := mem_nhds_iff.mp hU
  rw [← isQuotientMap_pi.isOpen_preimage] at hWo
  obtain ⟨a, rfl⟩ := pi_surjective x
  cases a with
  | none =>
    obtain ⟨k, hk⟩ := hWo.2 hxW
    refine ⟨pi '' RawL.tail (k + 1), ?_, ?_, ?_⟩
    · have hO_open : IsOpen (pi '' satOpenTail (k + 1)) := by
        rw [← isQuotientMap_pi.isOpen_preimage, satOpenTail_saturated]
        exact isOpen_satOpenTail (k + 1)
      have hO_sub : pi '' satOpenTail (k + 1) ⊆ pi '' RawL.tail (k + 1) :=
        image_mono sdiff_subset
      have hO_mem : pi RawL.none ∈ pi '' satOpenTail (k + 1) :=
        ⟨RawL.none, ⟨trivial, fun ⟨_, _, h, _, _⟩ ↦ by cases h⟩, rfl⟩
      exact Filter.mem_of_superset (hO_open.mem_nhds hO_mem) hO_sub
    · exact isClosedMap_pi _ (RawL.isClosed_tail (k + 1))
    · rintro _ ⟨y, hy, rfl⟩
      refine hWU (hk ?_)
      cases y with
      | none => trivial
      | pt p m n =>
        have h1 : k + 1 ≤ m := hy.1
        have h2 : k + 1 ≤ n := hy.2
        exact ⟨by omega, by omega⟩
  | pt p m n =>
    have hsheet : ∀ k : ℕ, RawL.pt p m k ∈ pi ⁻¹' W →
        ∃ V : Set Niemytzki, IsOpen V ∧ p ∈ V ∧
          closure V ⊆ {q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} ∧
          closure V ∩ Niemytzki.axis ⊆ {p} := by
      intro k hkW
      have hW_open : IsOpen ({q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} \
          (Niemytzki.axis \ {p})) :=
        (hWo.1 m k).sdiff (isClosed_of_subset_axis sdiff_subset)
      have hpW : p ∈ {q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} \ (Niemytzki.axis \ {p}) :=
        ⟨hkW, fun h ↦ h.2 rfl⟩
      obtain ⟨C, ⟨hC_nhds, hC_cl⟩, hC_sub⟩ :=
        (closed_nhds_basis p).mem_iff.mp (hW_open.mem_nhds hpW)
      obtain ⟨V, hVC, hVo, hpV⟩ := mem_nhds_iff.mp hC_nhds
      have hclV : closure V ⊆ {q : Niemytzki | RawL.pt q m k ∈ pi ⁻¹' W} \
          (Niemytzki.axis \ {p}) :=
        (closure_minimal hVC hC_cl).trans hC_sub
      refine ⟨V, hVo, hpV, fun q hq ↦ (hclV hq).1, fun q ⟨hqcl, hqAx⟩ ↦ ?_⟩
      by_contra hqp
      exact (hclV hqcl).2 ⟨hqAx, hqp⟩
    by_cases hpair : ∃ n' : ℕ, n' ≠ n ∧ RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m n')
    · obtain ⟨n', hn'n, hr⟩ := hpair
      have hn'W : RawL.pt p m n' ∈ pi ⁻¹' W := by
        have hEq : pi (RawL.pt p m n) = pi (RawL.pt p m n') := (pi_eq_pi_iff _ _).mpr hr
        change pi (RawL.pt p m n') ∈ W
        rw [← hEq]
        exact hxW
      obtain ⟨V₁, hV₁o, hpV₁, hclV₁, hAxV₁⟩ := hsheet n hxW
      obtain ⟨V₂, hV₂o, hpV₂, hclV₂, hAxV₂⟩ := hsheet n' hn'W
      let Vraw : Set RawL :=
        (fun q ↦ RawL.pt q m n) '' V₁ ∪ (fun q ↦ RawL.pt q m n') '' V₂
      let Craw : Set RawL :=
        (fun q ↦ RawL.pt q m n) '' closure V₁ ∪ (fun q ↦ RawL.pt q m n') '' closure V₂
      have hVraw_open : IsOpen Vraw := by
        refine ⟨fun m₀ n₀ ↦ ?_, fun h ↦ by rcases h with ⟨_, _, h⟩ | ⟨_, _, h⟩ <;> cases h⟩
        by_cases h1 : m = m₀ ∧ n = n₀
        · rcases h1 with ⟨rfl, rfl⟩
          have hEq : {q : Niemytzki | RawL.pt q m n ∈ Vraw} = V₁ := by
            ext q
            simp only [Vraw, mem_ofPred_eq, mem_union, mem_image]
            constructor
            · rintro (⟨r, hr, hEq'⟩ | ⟨r, _, hEq'⟩)
              · exact (RawL.pt.inj hEq').1 ▸ hr
              · exact absurd (RawL.pt.inj hEq').2.2 hn'n
            · intro hq; exact Or.inl ⟨q, hq, rfl⟩
          rw [hEq]; exact hV₁o
        · by_cases h2 : m = m₀ ∧ n' = n₀
          · rcases h2 with ⟨rfl, rfl⟩
            have hEq : {q : Niemytzki | RawL.pt q m n' ∈ Vraw} = V₂ := by
              ext q
              simp only [Vraw, mem_ofPred_eq, mem_union, mem_image]
              constructor
              · rintro (⟨r, _, hEq'⟩ | ⟨r, hr, hEq'⟩)
                · exact absurd (RawL.pt.inj hEq').2.2.symm hn'n
                · exact (RawL.pt.inj hEq').1 ▸ hr
              · intro hq; exact Or.inr ⟨q, hq, rfl⟩
            rw [hEq]; exact hV₂o
          · have hEq : {q : Niemytzki | RawL.pt q m₀ n₀ ∈ Vraw} = ∅ := by
              ext q
              simp only [Vraw, mem_ofPred_eq, mem_union, mem_image, mem_empty_iff_false, iff_false,
                not_or, not_exists, not_and]
              refine ⟨fun r _ hEq' ↦ ?_, fun r _ hEq' ↦ ?_⟩
              · exact h1 ⟨(RawL.pt.inj hEq').2.1, (RawL.pt.inj hEq').2.2⟩
              · exact h2 ⟨(RawL.pt.inj hEq').2.1, (RawL.pt.inj hEq').2.2⟩
            rw [hEq]; exact isOpen_empty
      have hVraw_sat : pi ⁻¹' (pi '' Vraw) = Vraw := by
        ext y
        constructor
        · rintro ⟨x, hx, hEq⟩
          have hcase : ∀ (k : ℕ) (V : Set Niemytzki),
              closure V ∩ Niemytzki.axis ⊆ {p} →
              (∀ q ∈ V, RawL.pt q m k ∈ Vraw) →
              k = n ∨ k = n' →
              ∀ q ∈ V, pi (RawL.pt q m k) = pi y → y ∈ Vraw := by
            intro k V hAx hVsub hk q hq hEq'
            cases y with
            | none =>
              have := (pi_eq_infty_iff _).mp hEq'; cases this
            | pt q' m'' n'' =>
              have hr' := (pi_eq_pi_iff _ _).mp hEq'
              obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff q q' m m'' k n'').mp hr'
              by_cases hkn'' : k = n''
              · subst hkn''; exact hVsub q hq
              · have h0 : q.toPlane.2 = 0 := by
                  by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hkn'' h3
                have hqp : q = p := hAx ⟨subset_closure hq, h0⟩
                subst hqp
                have hn''_in : n'' = n ∨ n'' = n' := by
                  have hr1 : RawL.glueSetoid.r (RawL.pt q m n) (RawL.pt q m n'') := by
                    rcases hk with rfl | rfl
                    · exact hr'
                    · exact RawL.glueSetoid.trans hr hr'
                  obtain ⟨-, -, h3a⟩ := (RawL.glue_pt_iff q q m m n n').mp hr
                  obtain ⟨-, -, h3b⟩ := (RawL.glue_pt_iff q q m m n n'').mp hr1
                  simp only [h0, ↓reduceIte] at h3a h3b
                  by_cases hi : Irrational q.toPlane.1
                  · simp only [hi, ↓reduceIte] at h3a h3b; omega
                  · simp only [hi, ↓reduceIte] at h3a h3b; omega
                rcases hn''_in with rfl | rfl
                · exact Or.inl ⟨q, hpV₁, rfl⟩
                · exact Or.inr ⟨q, hpV₂, rfl⟩
          rcases hx with ⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩
          · exact hcase n V₁ hAxV₁ (fun r hr' ↦ Or.inl ⟨r, hr', rfl⟩) (Or.inl rfl) q hq hEq
          · exact hcase n' V₂ hAxV₂ (fun r hr' ↦ Or.inr ⟨r, hr', rfl⟩) (Or.inr rfl) q hq hEq
        · intro hy; exact ⟨y, hy, rfl⟩
      refine ⟨pi '' Craw, ?_, ?_, ?_⟩
      · have hO_open : IsOpen (pi '' Vraw) := by
          rw [← isQuotientMap_pi.isOpen_preimage, hVraw_sat]
          exact hVraw_open
        have hO_sub : pi '' Vraw ⊆ pi '' Craw :=
          image_mono (union_subset_union (image_mono subset_closure) (image_mono subset_closure))
        exact Filter.mem_of_superset
          (hO_open.mem_nhds ⟨RawL.pt p m n, Or.inl ⟨p, hpV₁, rfl⟩, rfl⟩) hO_sub
      · exact isClosedMap_pi _
          ((RawL.isClosed_sheet_image m n isClosed_closure).union
            (RawL.isClosed_sheet_image m n' isClosed_closure))
      · rintro _ ⟨_, (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩), rfl⟩
        · exact hWU (hclV₁ hq)
        · exact hWU (hclV₂ hq)
    · push Not at hpair
      obtain ⟨V₁, hV₁o, hpV₁, hclV₁, hAxV₁⟩ := hsheet n hxW
      let Vraw : Set RawL := (fun q ↦ RawL.pt q m n) '' V₁
      let Craw : Set RawL := (fun q ↦ RawL.pt q m n) '' closure V₁
      have hVraw_open : IsOpen Vraw := by
        refine ⟨fun m₀ n₀ ↦ ?_, fun ⟨_, _, h⟩ ↦ by cases h⟩
        by_cases h1 : m = m₀ ∧ n = n₀
        · rcases h1 with ⟨rfl, rfl⟩
          have hEq : {q : Niemytzki | RawL.pt q m n ∈ Vraw} = V₁ := by ext q; simp [Vraw]
          rw [hEq]; exact hV₁o
        · have hEq : {q : Niemytzki | RawL.pt q m₀ n₀ ∈ Vraw} = ∅ := by
            ext q
            simp only [Vraw, mem_ofPred_eq, mem_image, mem_empty_iff_false, iff_false, not_exists,
              not_and]
            intro r _ hEq'
            exact h1 ⟨(RawL.pt.inj hEq').2.1, (RawL.pt.inj hEq').2.2⟩
          rw [hEq]; exact isOpen_empty
      have hVraw_sat : pi ⁻¹' (pi '' Vraw) = Vraw := by
        ext y
        constructor
        · rintro ⟨_, ⟨q, hq, rfl⟩, hEq⟩
          cases y with
          | none => have := (pi_eq_infty_iff _).mp hEq; cases this
          | pt q' m'' n'' =>
            have hr' := (pi_eq_pi_iff _ _).mp hEq
            obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff q q' m m'' n n'').mp hr'
            by_cases hnn'' : n = n''
            · subst hnn''; exact ⟨q, hq, rfl⟩
            · have h0 : q.toPlane.2 = 0 := by
                by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hnn'' h3
              have hqp : q = p := hAxV₁ ⟨subset_closure hq, h0⟩
              subst hqp
              exact absurd hr' (hpair n'' (Ne.symm hnn''))
        · intro hy; exact ⟨y, hy, rfl⟩
      refine ⟨pi '' Craw, ?_, ?_, ?_⟩
      · have hO_open : IsOpen (pi '' Vraw) := by
          rw [← isQuotientMap_pi.isOpen_preimage, hVraw_sat]
          exact hVraw_open
        exact Filter.mem_of_superset (hO_open.mem_nhds ⟨RawL.pt p m n, ⟨p, hpV₁, rfl⟩, rfl⟩)
          (image_mono (image_mono subset_closure))
      · exact isClosedMap_pi _ (RawL.isClosed_sheet_image m n isClosed_closure)
      · rintro _ ⟨_, ⟨q, hq, rfl⟩, rfl⟩
        exact hWU (hclV₁ hq)

/-- **Hart Proposition 3.1 (part 2)**: `HartLibrary` is NOT completely regular. -/
theorem not_completelyRegularSpace : ¬ CompletelyRegularSpace HartLibrary := by
  intro hCR
  let F₀ : Set RawL := {y | ∃ (x : ℝ) (m : ℕ), y = RawL.pt (Niemytzki.axisPt x) m 0}
  have hF₀_closed : IsClosed F₀ := by
    rw [← isOpen_compl_iff]
    refine ⟨fun m n ↦ ?_, fun _ ↦ ⟨1, fun y hy ⟨x, m', hEq⟩ ↦ ?_⟩⟩
    · by_cases hn : n = 0
      · subst hn
        have hEq : {p : Niemytzki | RawL.pt p m 0 ∈ F₀ᶜ} = Niemytzki.axisᶜ := by
          ext p
          simp only [F₀, mem_ofPred_eq, mem_compl_iff, not_exists]
          constructor
          · intro h h0
            exact h p.toPlane.1 m (by rw [← Niemytzki.eq_axisPt h0])
          · intro h x m' hEq'
            have hp : p = Niemytzki.axisPt x := (RawL.pt.inj hEq').1
            exact h (by simp [hp, Niemytzki.axis])
        rw [hEq, isOpen_compl_iff]
        exact isClosed_of_subset_axis subset_rfl
      · have hEq : {p : Niemytzki | RawL.pt p m n ∈ F₀ᶜ} = univ := by
          ext p
          simp only [F₀, mem_ofPred_eq, mem_compl_iff, mem_univ, iff_true, not_exists]
          intro x m' hEq'
          exact hn (RawL.pt.inj hEq').2.2
        rw [hEq]; exact isOpen_univ
    · subst hEq
      have : 1 ≤ 0 := hy.2
      omega
  have hF_closed : IsClosed (pi '' F₀) := isClosedMap_pi F₀ hF₀_closed
  have hinfty_not : infty ∉ pi '' F₀ := by
    rintro ⟨y, ⟨x, m, rfl⟩, hEq⟩
    have := (pi_eq_infty_iff _).mp hEq
    cases this
  obtain ⟨g, hg_cont, hg_infty, hg_F⟩ :=
    (completelyRegularSpace_iff_isOpen.mp hCR) infty (pi '' F₀)ᶜ hF_closed.isOpen_compl hinfty_not
  let f : HartLibrary → ℝ := fun y ↦ 1 - (g y : ℝ)
  have hf_cont : Continuous f := continuous_const.sub (continuous_subtypeVal.comp hg_cont)
  have hf_nonneg : ∀ y, 0 ≤ f y := fun y ↦ sub_nonneg.mpr (g y).property.2
  have hf_infty : f infty = 1 := by simp [f, hg_infty]
  have hf_zero : ∀ (x : ℝ) (m : ℕ), f (pi (RawL.pt (Niemytzki.axisPt x) m 0)) = 0 := by
    intro x m
    have hmem : pi (RawL.pt (Niemytzki.axisPt x) m 0) ∈ pi '' F₀ :=
      ⟨RawL.pt (Niemytzki.axisPt x) m 0, ⟨x, m, rfl⟩, rfl⟩
    have hg1 : g (pi (RawL.pt (Niemytzki.axisPt x) m 0)) = 1 := hg_F (not_not.mpr hmem)
    simp [f, hg1]
  let sheetF : ℕ → ℕ → Niemytzki → ℝ := fun m n p ↦ f (pi (RawL.pt p m n))
  have hsheetF_cont : ∀ m n, Continuous (sheetF m n) := fun m n ↦ by
    refine hf_cont.comp (continuous_pi.comp ?_)
    rw [continuous_def]
    intro U hUo
    exact hUo.1 m n
  have hglue_Q : ∀ (m k : ℕ) (q : ℚ),
      sheetF m (2 * k + 1) (Niemytzki.axisPt q) = sheetF m (2 * k) (Niemytzki.axisPt q) := by
    intro m k q
    dsimp only [sheetF]
    congr 1
    rw [pi_eq_pi_iff, RawL.glue_pt_iff]
    refine ⟨rfl, rfl, ?_⟩
    have hnotIrr : ¬ Irrational (q : ℝ) := by simp [Irrational]
    simp [Niemytzki.toPlane_axisPt, hnotIrr]
    omega
  have hglue_P : ∀ (m k : ℕ) (x : ℝ), Irrational x →
      sheetF m (2 * k + 2) (Niemytzki.axisPt x) = sheetF m (2 * k + 1) (Niemytzki.axisPt x) := by
    intro m k x hx
    dsimp only [sheetF]
    congr 1
    rw [pi_eq_pi_iff, RawL.glue_pt_iff]
    refine ⟨rfl, rfl, ?_⟩
    simp [Niemytzki.toPlane_axisPt, hx]
    omega
  have hind : ∀ (m k : ℕ),
      (∀ a b : ℝ, a < b → ∀ ε > 0,
        ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ sheetF m (2 * k) (Niemytzki.axisPt q) < ε) ∧
      (∃ G : Set ℝ, IsGδ G ∧ Dense G ∧
        ∀ x ∈ G, sheetF m (2 * k + 1) (Niemytzki.axisPt x) = 0) := by
    intro m k
    induction k with
    | zero =>
      have h0 : ∀ a b : ℝ, a < b → ∀ ε > 0,
          ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ sheetF m 0 (Niemytzki.axisPt q) < ε := by
        intro a b hab ε hε
        obtain ⟨q, hqa, hqb⟩ := exists_rat_btwn hab
        exact ⟨q, hqa, hqb, by simpa [sheetF, hf_zero] using hε⟩
      refine ⟨h0, lemma_QtoP (hsheetF_cont m 1) (fun _ ↦ hf_nonneg _) ?_⟩
      intro a b hab ε hε
      obtain ⟨q, hqa, hqb, hqlt⟩ := h0 a b hab ε hε
      exact ⟨q, hqa, hqb, by rw [hglue_Q m 0 q]; exact hqlt⟩
    | succ k ih =>
      obtain ⟨G, hG_gd, hG_dense, hG_zero⟩ := ih.2
      have hirr_gd : IsGδ {x : ℝ | Irrational x} := by
        have : {x : ℝ | Irrational x} = ⋂ q : ℚ, {(q : ℝ)}ᶜ := by
          ext x; simp [Irrational, eq_comm]
        rw [this]
        exact .iInter_of_isOpen fun q ↦ isClosed_singleton.isOpen_compl
      have hirr_dense : Dense {x : ℝ | Irrational x} := by
        have : {x : ℝ | Irrational x} = ⋂ q : ℚ, {(q : ℝ)}ᶜ := by
          ext x; simp [Irrational, eq_comm]
        rw [this]
        refine dense_iInter_of_isOpen (fun q ↦ isClosed_singleton.isOpen_compl) fun q ↦ ?_
        rw [dense_iff_inter_open]
        intro U hUo ⟨y, hy⟩
        obtain ⟨δ, hδ, hball⟩ := Metric.isOpen_iff.mp hUo y hy
        by_cases hyq : y = q
        · refine ⟨y + δ / 2, hball ?_, fun h ↦ by rw [mem_singleton_iff] at h; linarith⟩
          rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_of_pos (by linarith)]
          linarith
        · exact ⟨y, hy, hyq⟩
      have hG'_gd : IsGδ (G ∩ {x : ℝ | Irrational x}) := hG_gd.inter hirr_gd
      have hG'_dense : Dense (G ∩ {x : ℝ | Irrational x}) := by
        have hEq : G ∩ {x : ℝ | Irrational x} =
            ⋂ b : Bool, if b then G else {x : ℝ | Irrational x} := by
          ext x; simp [Bool.forall_bool, and_comm]
        rw [hEq]
        refine dense_iInter_of_isGδ_countable (fun b ↦ by cases b <;> assumption)
          (fun b ↦ by cases b <;> assumption)
      have h2k2 : ∀ a b : ℝ, a < b → ∀ ε > 0,
          ∃ q : ℚ, a < q ∧ (q : ℝ) < b ∧ sheetF m (2 * (k + 1)) (Niemytzki.axisPt q) < ε := by
        intro a b hab ε hε
        exact lemma_PtoQ (hsheetF_cont m (2 * k + 2)) hG'_gd hG'_dense
          (fun x ⟨hxG, hxIrr⟩ ↦ by rw [hglue_P m k x hxIrr]; exact hG_zero x hxG) hab hε
      refine ⟨h2k2, lemma_QtoP (hsheetF_cont m (2 * (k + 1) + 1)) (fun _ ↦ hf_nonneg _) ?_⟩
      intro a b hab ε hε
      obtain ⟨q, hqa, hqb, hqlt⟩ := h2k2 a b hab ε hε
      exact ⟨q, hqa, hqb, by rw [hglue_Q m (k + 1) q]; exact hqlt⟩
  choose G hG_gd hG_dense hG_zero using fun p : ℕ × ℕ ↦ (hind p.1 p.2).2
  have hInter_dense : Dense (⋂ p : ℕ × ℕ, G p) :=
    dense_iInter_of_isGδ_countable hG_gd hG_dense
  obtain ⟨x, hx⟩ := hInter_dense.nonempty
  have hopen : IsOpen (pi ⁻¹' (f ⁻¹' Ioi (1 / 2))) :=
    (isOpen_Ioi.preimage hf_cont).preimage continuous_pi
  have hmem : RawL.none ∈ pi ⁻¹' (f ⁻¹' Ioi (1 / 2)) := by
    change 1 / 2 < f infty
    rw [hf_infty]; norm_num
  obtain ⟨N, hN⟩ := hopen.2 hmem
  have hgt : 1 / 2 < sheetF N (2 * N + 1) (Niemytzki.axisPt x) :=
    hN (show RawL.pt (Niemytzki.axisPt x) N (2 * N + 1) ∈ RawL.tail N from ⟨le_rfl, by omega⟩)
  have hzero : sheetF N (2 * N + 1) (Niemytzki.axisPt x) = 0 :=
    hG_zero (N, N) x (mem_iInter.mp hx (N, N))
  linarith

/-- **Hart Theorem 3.3 (part 1)**: every closed subset of `HartLibrary` is a `G_δ`-set. -/
theorem isGδ_of_isClosed {F : Set HartLibrary} (hF : IsClosed F) : IsGδ F := by
  have hUo : IsOpen (pi ⁻¹' Fᶜ) := hF.isOpen_compl.preimage continuous_pi
  have hsheet_fsigma : ∀ m n : ℕ, ∃ C : ℕ → Set Niemytzki,
      (∀ k, IsClosed (C k)) ∧ {p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ} = ⋃ k, C k := by
    intro m n
    have hgd : IsGδ ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) :=
      isGδ_of_isClosed_niemytzki (hUo.1 m n).isClosed_compl
    obtain ⟨𝒮, h𝒮o, h𝒮cnt, h𝒮eq⟩ := hgd
    by_cases hSe : 𝒮 = ∅
    · subst hSe
      have hEq : {p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ} = ∅ := by
        have : ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) = univ := by simpa using h𝒮eq
        simpa using congrArg compl this
      exact ⟨fun _ ↦ ∅, fun _ ↦ isClosed_empty, by rw [hEq]; simp⟩
    · obtain ⟨e, he⟩ := h𝒮cnt.exists_eq_range (ne_empty_iff_nonempty.mp hSe)
      refine ⟨fun k ↦ (e k)ᶜ, fun k ↦ (h𝒮o (e k) (he ▸ mem_range_self k)).isClosed_compl, ?_⟩
      have : ({p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ}ᶜ) = ⋂ k, e k := by
        rw [h𝒮eq, he, sInter_range]
      simpa [compl_iInter] using congrArg compl this
  choose C hC_closed hC_eq using hsheet_fsigma
  classical
  let K : Option (ℕ × ℕ × ℕ) → Set HartLibrary
    | Option.none => if infty ∈ Fᶜ then {infty} else ∅
    | Option.some (m, n, k) => pi '' ((fun p : Niemytzki ↦ RawL.pt p m n) '' C m n k)
  have hK_closed : ∀ i, IsClosed (K i) := by
    intro i
    cases i with
    | none =>
      dsimp only [K]
      split_ifs
      · exact isClosed_singleton
      · exact isClosed_empty
    | some mnk =>
      rcases mnk with ⟨m, n, k⟩
      exact isClosedMap_pi _ (RawL.isClosed_sheet_image m n (hC_closed m n k))
  have hFc_eq : Fᶜ = ⋃ i : Option (ℕ × ℕ × ℕ), K i := by
    ext x
    constructor
    · intro hx
      obtain ⟨a, rfl⟩ := pi_surjective x
      cases a with
      | none =>
        refine mem_iUnion.mpr ⟨Option.none, ?_⟩
        simp [K, infty, hx]
      | pt p m n =>
        have hp : p ∈ ⋃ k, C m n k := hC_eq m n ▸ hx
        obtain ⟨k, hpk⟩ := mem_iUnion.mp hp
        exact mem_iUnion.mpr ⟨Option.some (m, n, k), ⟨RawL.pt p m n, ⟨p, hpk, rfl⟩, rfl⟩⟩
    · intro hx
      obtain ⟨i, hxi⟩ := mem_iUnion.mp hx
      cases i with
      | none =>
        dsimp only [K] at hxi
        split_ifs at hxi with h
        · rw [mem_singleton_iff.mp hxi]; exact h
        · exact False.elim hxi
      | some mnk =>
        rcases mnk with ⟨m, n, k⟩
        obtain ⟨_, ⟨p, hpk, rfl⟩, rfl⟩ := hxi
        have hp : p ∈ {p : Niemytzki | RawL.pt p m n ∈ pi ⁻¹' Fᶜ} := by
          rw [hC_eq m n]
          exact mem_iUnion.mpr ⟨k, hpk⟩
        exact hp
  have hF_eq : F = ⋂ i : Option (ℕ × ℕ × ℕ), (K i)ᶜ := by
    simpa [compl_iUnion] using congrArg compl hFc_eq
  rw [hF_eq]
  exact .iInter_of_isOpen fun i ↦ (hK_closed i).isOpen_compl

/-- Helper: every point `p` of the Niemytzki plane is the unique zero of a continuous function
`h : Niemytzki → ℝ` equal to `1` on `axis \ {p}`. -/
private theorem exists_niemytzki_zeroFun (p : Niemytzki) :
    ∃ h : Niemytzki → ℝ, Continuous h ∧ (∀ q, h q = 0 ↔ q = p) ∧
      (∀ q ∈ Niemytzki.axis, q ≠ p → h q = 1) := by
  by_cases h0 : p.toPlane.2 = 0
  · obtain ⟨x, rfl⟩ : ∃ x, p = Niemytzki.axisPt x := ⟨_, Niemytzki.eq_axisPt h0⟩
    refine ⟨Niemytzki.tangentFun x 1, Niemytzki.continuous_tangentFun x zero_lt_one, fun q ↦ ?_,
      fun q hqAx hqp ↦ ?_⟩
    · constructor
      · intro hq0
        by_contra hne
        by_cases hq2 : q.toPlane.2 = 0
        · have hqx : q.toPlane.1 ≠ x := fun h ↦ hne (by rw [Niemytzki.eq_axisPt hq2, h])
          simp [Niemytzki.tangentFun, hq2, hqx] at hq0
        · have hpos : 0 < q.toPlane.2 := lt_of_le_of_ne q.snd_nonneg (Ne.symm hq2)
          simp only [Niemytzki.tangentFun, hq2, ↓reduceIte] at hq0
          have hval_pos : 0 < ((q.toPlane.1 - x) ^ 2 + q.toPlane.2 ^ 2) /
              (2 * 1 * q.toPlane.2) := by positivity
          have : 0 < min (1 : ℝ) (((q.toPlane.1 - x) ^ 2 + q.toPlane.2 ^ 2) /
              (2 * 1 * q.toPlane.2)) := lt_min zero_lt_one hval_pos
          linarith
      · rintro rfl; exact Niemytzki.tangentFun_axisPt_self x 1
    · have hqx : q.toPlane.1 ≠ x := fun h ↦ hqp (by rw [Niemytzki.eq_axisPt hqAx, h])
      simp [Niemytzki.tangentFun, show q.toPlane.2 = 0 from hqAx, hqx]
  · have hpos : 0 < p.toPlane.2 := lt_of_le_of_ne p.snd_nonneg (Ne.symm h0)
    let h : Niemytzki → ℝ := fun q ↦ min 1 (dist q.toPlane p.toPlane / (p.toPlane.2 / 2))
    refine ⟨h, continuous_const.min
        ((Niemytzki.continuous_toPlane.dist continuous_const).div_const _),
      fun q ↦ ?_, fun q hqAx _ ↦ ?_⟩
    · constructor
      · intro hq0
        have h1 : dist q.toPlane p.toPlane / (p.toPlane.2 / 2) = 0 := by
          by_contra hne
          have hd : 0 ≤ dist q.toPlane p.toPlane / (p.toPlane.2 / 2) :=
            div_nonneg dist_nonneg (by linarith)
          have hlt : 0 < min (1 : ℝ) (dist q.toPlane p.toPlane / (p.toPlane.2 / 2)) :=
            lt_min zero_lt_one (lt_of_le_of_ne hd (Ne.symm hne))
          dsimp only [h] at hq0
          linarith
        have hd0 : dist q.toPlane p.toPlane = 0 :=
          (div_eq_zero_iff.mp h1).resolve_right (by linarith)
        exact Niemytzki.toPlane_injective (dist_eq_zero.mp hd0)
      · rintro rfl; simp [h]
    · refine min_eq_left ((one_le_div (by linarith)).mpr ?_)
      have hge : p.toPlane.2 ≤ dist q.toPlane p.toPlane := by
        have h2 : |q.toPlane.2 - p.toPlane.2| ≤ dist q.toPlane p.toPlane := by
          rw [← Real.dist_eq, Prod.dist_eq]
          exact le_max_right _ _
        have hq2 : q.toPlane.2 = 0 := hqAx
        rw [hq2, zero_sub, abs_neg, abs_of_pos hpos] at h2
        exact h2
      linarith

/-- **Hart Proposition 3.2**: every singleton `{x}` in `HartLibrary` is a zero-set, i.e.,
`f ⁻¹' {0} = {x}` for some continuous `f : C(HartLibrary, ℝ)`. -/
theorem exists_continuous_zeroSet_singleton (x : HartLibrary) :
    ∃ f : C(HartLibrary, ℝ), f ⁻¹' {0} = {x} := by
  obtain ⟨a, rfl⟩ := pi_surjective x
  cases a with
  | none =>
    let gRaw : RawL → ℝ
      | RawL.none => 0
      | RawL.pt _ m _ => (2 : ℝ)⁻¹ ^ m
    have hg_resp : ∀ a b : RawL, RawL.glueSetoid.r a b → gRaw a = gRaw b := by
      intro a b hr
      cases a with
      | none => rw [(RawL.glue_none_iff b).mp hr]
      | pt p m n =>
        cases b with
        | none =>
          have := (RawL.glue_none_iff _).mp (RawL.glueSetoid.symm hr); cases this
        | pt p' m' n' =>
          obtain ⟨-, rfl, -, -⟩ := RawL.glue_sheet_dist hr
          rfl
    let g : HartLibrary → ℝ := Quotient.lift gRaw hg_resp
    have hgpi : ∀ z : RawL, g (pi z) = gRaw z := fun _ ↦ rfl
    have hg_cont : Continuous g := by
      rw [isQuotientMap_pi.continuous_iff]
      rw [continuous_def]
      intro U hUo
      refine ⟨fun m n ↦ ?_, fun h0 ↦ ?_⟩
      · by_cases hm : (2 : ℝ)⁻¹ ^ m ∈ U
        · have hEq : {p : Niemytzki | RawL.pt p m n ∈ (g ∘ pi) ⁻¹' U} = univ := by
            ext p
            simp only [mem_ofPred_eq, mem_preimage, Function.comp_apply, hgpi, gRaw, mem_univ,
              iff_true]
            exact hm
          rw [hEq]; exact isOpen_univ
        · have hEq : {p : Niemytzki | RawL.pt p m n ∈ (g ∘ pi) ⁻¹' U} = ∅ := by
            ext p
            simp only [mem_ofPred_eq, mem_preimage, Function.comp_apply, hgpi, gRaw,
              mem_empty_iff_false, iff_false]
            exact hm
          rw [hEq]; exact isOpen_empty
      · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hUo 0 h0
        obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (show (2 : ℝ)⁻¹ < 1 by norm_num)
        refine ⟨k, fun y hy ↦ ?_⟩
        cases y with
        | none => exact h0
        | pt p m n =>
          refine hball ?_
          change dist ((2 : ℝ)⁻¹ ^ m) 0 < ε
          rw [Real.dist_eq, sub_zero]
          have hpos : (0 : ℝ) < (2 : ℝ)⁻¹ ^ m := by positivity
          rw [abs_of_pos hpos]
          exact (pow_le_pow_of_le_one (by positivity) (by norm_num) hy.1).trans_lt hk
    refine ⟨⟨g, hg_cont⟩, ?_⟩
    ext y
    obtain ⟨b, rfl⟩ := pi_surjective y
    cases b with
    | none => simp [hgpi, gRaw]
    | pt p m n =>
      change gRaw (RawL.pt p m n) = 0 ↔ pi (RawL.pt p m n) = pi RawL.none
      dsimp only [gRaw]
      constructor
      · intro h
        have hpos : (0 : ℝ) < (2 : ℝ)⁻¹ ^ m := by positivity
        linarith
      · intro h
        have := (pi_eq_infty_iff _).mp h
        cases this
  | pt p m n =>
    obtain ⟨h, hh_cont, hh_zero, hh_axis⟩ := exists_niemytzki_zeroFun p
    let active (k : ℕ) : Prop := RawL.glueSetoid.r (RawL.pt p m n) (RawL.pt p m k)
    classical
    let gRaw : RawL → ℝ
      | RawL.none => 1
      | RawL.pt q m' k => if m' = m ∧ active k then h q else 1
    have hg_resp : ∀ a b : RawL, RawL.glueSetoid.r a b → gRaw a = gRaw b := by
      intro a b hr
      cases a with
      | none => rw [(RawL.glue_none_iff b).mp hr]
      | pt q₁ m₁ k₁ =>
        cases b with
        | none =>
          have := (RawL.glue_none_iff _).mp (RawL.glueSetoid.symm hr); cases this
        | pt q₂ m₂ k₂ =>
          obtain ⟨rfl, rfl, h3⟩ := (RawL.glue_pt_iff q₁ q₂ m₁ m₂ k₁ k₂).mp hr
          by_cases hk : k₁ = k₂
          · subst hk; rfl
          · have hq0 : q₁.toPlane.2 = 0 := by
              by_contra h0; simp only [h0, ↓reduceIte] at h3; exact hk h3
            by_cases hqp : q₁ = p
            · subst hqp
              dsimp only [gRaw]
              by_cases hm : m₁ = m
              · subst hm
                have hiff : active k₁ ↔ active k₂ :=
                  ⟨fun h1 ↦ RawL.glueSetoid.trans h1 hr,
                   fun h2 ↦ RawL.glueSetoid.trans h2 (RawL.glueSetoid.symm hr)⟩
                simp [hiff]
              · simp [hm]
            · dsimp only [gRaw]
              have hh1 : h q₁ = 1 := hh_axis q₁ hq0 hqp
              split_ifs <;> simp [hh1]
    let g : HartLibrary → ℝ := Quotient.lift gRaw hg_resp
    have hgpi : ∀ z : RawL, g (pi z) = gRaw z := fun _ ↦ rfl
    have hg_cont : Continuous g := by
      rw [isQuotientMap_pi.continuous_iff]
      rw [continuous_def]
      intro U hUo
      refine ⟨fun m' k ↦ ?_, fun h1 ↦ ?_⟩
      · by_cases hmk : m' = m ∧ active k
        · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = h ⁻¹' U := by
            ext q; simp [Function.comp_apply, hgpi, gRaw, hmk]
          rw [hEq]; exact hh_cont.isOpen_preimage U hUo
        · by_cases h1U : (1 : ℝ) ∈ U
          · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = univ := by
              ext q; simp [Function.comp_apply, hgpi, gRaw, hmk, h1U]
            rw [hEq]; exact isOpen_univ
          · have hEq : {q : Niemytzki | RawL.pt q m' k ∈ (g ∘ pi) ⁻¹' U} = ∅ := by
              ext q; simp [Function.comp_apply, hgpi, gRaw, hmk, h1U]
            rw [hEq]; exact isOpen_empty
      · refine ⟨m + 1, fun y hy ↦ ?_⟩
        cases y with
        | none => exact h1
        | pt q m' k =>
          have hm' : m' ≠ m := by have := hy.1; omega
          change gRaw (RawL.pt q m' k) ∈ U
          have h1' : (1 : ℝ) ∈ U := h1
          simpa [gRaw, hm'] using h1'
    refine ⟨⟨g, hg_cont⟩, ?_⟩
    ext y
    obtain ⟨b, rfl⟩ := pi_surjective y
    cases b with
    | none =>
      change gRaw RawL.none = 0 ↔ pi RawL.none = pi (RawL.pt p m n)
      simp only [gRaw, one_ne_zero, false_iff]
      intro hEq
      have := (pi_eq_infty_iff _).mp hEq.symm
      cases this
    | pt q m' k =>
      change gRaw (RawL.pt q m' k) = 0 ↔ pi (RawL.pt q m' k) = pi (RawL.pt p m n)
      dsimp only [gRaw]
      constructor
      · intro h0
        split_ifs at h0 with hmk
        · obtain ⟨rfl, hact⟩ := hmk
          obtain rfl : q = p := (hh_zero q).mp h0
          exact (pi_eq_pi_iff _ _).mpr (RawL.glueSetoid.symm hact)
        · exact absurd h0 one_ne_zero
      · intro hEq
        have hr := (pi_eq_pi_iff _ _).mp hEq
        obtain ⟨rfl, rfl, -⟩ := RawL.glue_sheet_dist hr
        have hact : active k := RawL.glueSetoid.symm hr
        simp [hact, (hh_zero q).mpr rfl]

end HartLibrary

end TopologyByExample.HartInfiniteLibrary

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.HilbertCube
section _Consolidated_003

/-!
# The Hilbert cube

The Hilbert cube is the countable power `ℕ → unitInterval` of the unit interval. Its row of
properties follows from the transfer theorems of the countable power; this file proves the results
about it shown on its page:

* `TopologyByExample.HilbertCube.exists_continuous_surjective_cantor`: it is a continuous image of
  the Cantor set;
* `TopologyByExample.HilbertCube.exists_isEmbedding`: every separable metrizable space embeds in
  it (Urysohn's embedding theorem).

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Topology TopologicalSpace

namespace TopologyByExample

namespace HilbertCube

/-- The Hilbert cube is a continuous image of the Cantor set `ℕ → Bool`. -/
theorem exists_continuous_surjective_cantor :
    ∃ f : (ℕ → Bool) → (ℕ → unitInterval), Continuous f ∧ Function.Surjective f :=
  ⟨cantorToHilbert, cantorToHilbert_continuous, cantorToHilbert_surjective⟩

/-- Every separable metrizable space embeds in the Hilbert cube. -/
theorem exists_isEmbedding (X : Type*) [TopologicalSpace X] [MetrizableSpace X]
    [SeparableSpace X] : ∃ F : X → ℕ → unitInterval, IsEmbedding F := by
  let := metrizableSpaceMetric X
  exact Metric.PiNatEmbed.exists_embedding_to_hilbert_cube

end HilbertCube

end TopologyByExample

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.HyperfilterSpace
section _Consolidated_004

/-!
# A biconnected space that is not sober, of weight greater than `𝔠`

On a set `X` of cardinality `2 ^ 2 ^ 𝔠` take a free ultrafilter `F` and declare the open sets to
be the members of `F` and the empty set. The space is T₁ (cofinite sets lie in `F`) and any two
nonempty open sets meet, so the whole space is irreducible with no generic point: it is not
sober. It is connected. If it is split into two disjoint parts, one of them, say `s`, is not in
`F`; then each point `x` of `s` is isolated in `s`, since the open set `sᶜ ∪ {x}` meets `s` in
`{x}`, so a connected `s` has at most one point. A T₀ space with a base `B` has at most `2 ^ #B`
points, so every base has more than `𝔠` members.

The space is `TopologyByExample.HyperfilterSpace.Space`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
open scoped Cardinal

namespace TopologyByExample.HyperfilterSpace

/-- The set of families of sets of reals, to carry the ultrafilter topology of its
hyperfilter. -/
def Space : Type := Set (Set ℝ)

/-- The space is infinite. -/
instance : Infinite Space := by
  change Infinite (Set (Set ℝ))
  infer_instance

/-- The ultrafilter topology of the hyperfilter: the open sets are the members of the hyperfilter
and the empty set. -/
noncomputable instance : TopologicalSpace Space where
  IsOpen s := s ∈ hyperfilter Space ∨ s = ∅
  isOpen_univ := Or.inl univ_mem
  isOpen_inter s t hs ht := by
    rcases hs with hs | rfl
    · rcases ht with ht | rfl
      · exact Or.inl (inter_mem hs ht)
      · exact Or.inr (inter_empty s)
    · exact Or.inr (empty_inter t)
  isOpen_sUnion S hS := by
    by_cases h : ∃ s ∈ S, s ∈ hyperfilter Space
    · obtain ⟨s, hsS, hsF⟩ := h
      exact Or.inl (mem_of_superset hsF (subset_sUnion_of_mem hsS))
    · push Not at h
      refine Or.inr (sUnion_eq_empty.2 fun s hs ↦ ?_)
      exact (hS s hs).resolve_left (h s hs)

/-- The open sets are the members of the hyperfilter and the empty set. -/
theorem isOpen_iff {s : Set Space} : IsOpen s ↔ s ∈ hyperfilter Space ∨ s = ∅ := Iff.rfl

/-- The space has cardinality `2 ^ 2 ^ 𝔠`. -/
theorem mk_space : #Space = (2 : Cardinal) ^ (2 : Cardinal) ^ 𝔠 := by
  change #(Set (Set ℝ)) = _
  rw [Cardinal.mk_set, Cardinal.mk_set, Cardinal.mk_real]

/-- The hyperfilter topology is T₁. -/
instance : T1Space Space := by
  refine ⟨fun x ↦ ?_⟩
  rw [← isOpen_compl_iff]
  exact Or.inl (compl_mem_hyperfilter_of_finite (finite_singleton x))

/-- Any two nonempty open sets meet. -/
theorem nonempty_inter {s t : Set Space} (hs : IsOpen s) (ht : IsOpen t)
    (hsn : s.Nonempty) (htn : t.Nonempty) : (s ∩ t).Nonempty := by
  rcases hs with hs | rfl
  · rcases ht with ht | rfl
    · exact Ultrafilter.nonempty_of_mem (inter_mem hs ht)
    · exact absurd htn not_nonempty_empty
  · exact absurd hsn not_nonempty_empty

/-- The whole space is irreducible. -/
theorem isIrreducible_univ : IsIrreducible (univ : Set Space) :=
  ⟨univ_nonempty, fun u v hu hv ⟨x, _, hx⟩ ⟨y, _, hy⟩ ↦ by
    simpa using nonempty_inter hu hv ⟨x, hx⟩ ⟨y, hy⟩⟩

/-- The hyperfilter topology is not sober: the whole space has no generic point. -/
theorem not_soberSpace : ¬SoberSpace Space := by
  intro h
  obtain ⟨x, hx⟩ := QuasiSober.sober isIrreducible_univ isClosed_univ
  have hcl : closure {x} = (univ : Set Space) := hx
  rw [closure_singleton] at hcl
  obtain ⟨y, hy⟩ := exists_ne x
  exact hy ((hcl ▸ mem_univ y : y ∈ ({x} : Set Space)))

/-- A preconnected set outside the ultrafilter has at most one point. -/
theorem subsingleton_of_notMem {s : Set Space} (hs : s ∉ hyperfilter Space)
    (hpc : IsPreconnected s) : s.Subsingleton := by
  intro x hx y hy
  by_contra hxy
  have hc : sᶜ ∈ hyperfilter Space := (Ultrafilter.mem_or_compl_mem _ s).resolve_left hs
  have hU : IsOpen (sᶜ ∪ {x}) := Or.inl (mem_of_superset hc subset_union_left)
  have hV : IsOpen ({x}ᶜ) := Or.inl (compl_mem_hyperfilter_of_finite (finite_singleton x))
  obtain ⟨z, hzs, hzU, hzV⟩ := hpc _ _ hU hV (fun w _ ↦ by
      by_cases hw : w = x
      · exact Or.inl (Or.inr hw)
      · exact Or.inr hw) ⟨x, hx, Or.inr rfl⟩ ⟨y, hy, fun h ↦ hxy h.symm⟩
  rcases hzU with hz | hz
  · exact hz hzs
  · exact hzV hz

/-- The hyperfilter topology is connected. -/
instance : PreconnectedSpace Space := ⟨isIrreducible_univ.isPreirreducible.isPreconnected⟩

/-- The hyperfilter topology is biconnected. -/
theorem biconnectedSpace : BiconnectedSpace Space := by
  refine ⟨fun s t hs ht hst hu ↦ ?_⟩
  · have hts : t = sᶜ := by
      ext z
      constructor
      · exact fun hz hzs ↦ hst.ne_of_mem hzs hz rfl
      · intro hz
        rcases (hu ▸ mem_univ z : z ∈ s ∪ t) with h | h
        · exact absurd h hz
        · exact h
    rcases Ultrafilter.mem_or_compl_mem (hyperfilter Space) s with h | h
    · right
      refine subsingleton_of_notMem ?_ ht
      rw [hts]
      exact fun h' ↦ Ultrafilter.compl_notMem_iff.2 h h'
    · left
      exact subsingleton_of_notMem (fun h' ↦ Ultrafilter.compl_notMem_iff.2 h' h) hs

/-- The hyperfilter topology on `Set (Set ℝ)` has no base of cardinality at most `𝔠`. -/
theorem not_weightAtMostContinuum : ¬WeightAtMostContinuum Space := by
  rintro ⟨B, hB, hcard⟩
  let e : Space → Set B := fun x ↦ {b | x ∈ (b : Set Space)}
  have key : ∀ x y : Space, e x = e y → ∀ s, IsOpen s → x ∈ s → y ∈ s := by
    intro x y hxy s hs hxs
    obtain ⟨b, hbB, hxb, hbs⟩ := hB.exists_subset_of_mem_open hxs hs
    have : (⟨b, hbB⟩ : B) ∈ e x := hxb
    rw [hxy] at this
    exact hbs this
  have he : Function.Injective e := fun x y hxy ↦ Inseparable.eq
    (inseparable_iff_forall_isOpen.2 fun s hs ↦ ⟨key x y hxy s hs, key y x hxy.symm s hs⟩)
  have h2 : #Space ≤ 2 ^ #B := (Cardinal.mk_le_of_injective he).trans_eq Cardinal.mk_set
  have h4 : (2 : Cardinal) ^ #B ≤ 2 ^ 𝔠 := Cardinal.power_le_power_left two_ne_zero hcard
  rw [mk_space] at h2
  exact absurd (h2.trans h4) (not_le.2 (Cardinal.cantor _))

end HyperfilterSpace

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.IncidenceLabels
section _Consolidated_005

/-!
# Distinct multiplicities for differences

In a countably infinite group, choose an infinite set in which each nonidentity
difference occurs finitely often. The number of occurrences identifies the difference
up to inversion. At each finite stage add fresh pairs far from all previous points
with respect to the differences already processed. By choosing between two
multiplicities at each step, we can encode any binary sequence in their range.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G]

/-- Starting points of pairs with prescribed right difference. -/
def pairs (S : Set G) (d : G) := {x ∈ S | x * d ∈ S}

/-- Finite multiplicities identify nontrivial differences up to inversion. -/
structure Labels (S : Set G) : Prop where
  /-- There are infinitely many points. -/
  infinite : S.Infinite
  /-- Each nonidentity difference occurs only finitely often. -/
  finite : ∀ d : G, d ≠ 1 → (pairs S d).Finite
  /-- Equal counts identify the same inverse class. -/
  distinguish : ∀ d : G, d ≠ 1 → ∀ e : G, e ≠ 1 → (pairs S d).ncard = (pairs S e).ncard →
    d = e ∨ d = e⁻¹

private theorem inv_count (s : Set G) (d : G) :
    (pairs s d⁻¹).ncard = (pairs s d).ncard := by
  have h : pairs s d⁻¹ = (fun x ↦ x * d) '' pairs s d := by
    ext x
    constructor
    · intro hx
      exact ⟨x * d⁻¹, ⟨hx.2, by simpa using hx.1⟩, by simp⟩
    · rintro ⟨y, hy, rfl⟩
      exact ⟨hy.2, by simpa using hy.1⟩
  rw [h, ncard_image_of_injective _ (fun _ _ ↦ mul_right_cancel)]

variable [Infinite G]

omit [Infinite G] in
private theorem outside {s : Set G} (hs : s.Finite) (g : G) :
    ∀ᶠ x in cofinite, x * g ∉ s := by
  have hi : Function.Injective (fun x ↦ x * g) := fun _ _ ↦ mul_right_cancel
  apply hi.tendsto_cofinite.eventually (p := fun x ↦ x ∉ s)
  simpa [eventually_cofinite] using hs

private theorem grow {s P F : Set G} (hs : s.Finite) (hp : P.Finite) (hf : F.Finite)
    (h₁ : 1 ∉ P) (hd : Disjoint s F) (d : G) (h : d ∉ P) (hi : d⁻¹ ∉ P) :
    ∃ t : Set G, t.Finite ∧ s ⊆ t ∧ Disjoint t F ∧ (∀ e ∈ P, pairs t e = pairs s e) ∧
      (pairs s d).ncard < (pairs t d).ncard := by
  have hev : ∀ᶠ u in cofinite, ∀ e ∈ P, u * e ∉ s ∧ u * d * e ∉ s ∧
      u * e⁻¹ ∉ s ∧ u * d * e⁻¹ ∉ s := by
    refine (eventually_all_finite hp).mpr fun e _ ↦ ?_
    simpa only [mul_assoc] using (outside hs e).and ((outside hs (d * e)).and
      ((outside hs e⁻¹).and (outside hs (d * e⁻¹))))
  obtain ⟨u, hu, hu₁, hu₂, hu₃⟩ := (hev.and ((outside hs 1).and
    ((outside hf 1).and (outside hf d)))).exists
  rw [mul_one] at hu₁ hu₂
  let t := insert u (insert (u * d) s)
  have hst : s ⊆ t := fun _ hx ↦ Or.inr (Or.inr hx)
  have ht : t.Finite := (hs.insert _).insert _
  refine ⟨t, ht, hst, disjoint_left.mpr ?_, ?_, ?_⟩
  · rintro x (rfl | rfl | hx) hx'
    · exact hu₂ hx'
    · exact hu₃ hx'
    · exact disjoint_left.mp hd hx hx'
  · intro e he
    obtain ⟨ha, hb, hc, hd'⟩ := hu e he
    have ne : e ≠ 1 := by rintro rfl; contradiction
    have ne' : e ≠ d := by rintro rfl; contradiction
    have ne'' : e ≠ d⁻¹ := by rintro rfl; contradiction
    ext x
    refine ⟨?_, fun hx ↦ ⟨hst hx.1, hst hx.2⟩⟩
    rintro ⟨hx, hx'⟩
    rcases hx with rfl | rfl | hx
    · simp [t, ne, ne', ha] at hx'
    · rcases hx' with hh | hh | hh
      · exact (ne'' (mul_left_cancel (a := u * d) (by simpa using hh))).elim
      · exact (ne (mul_left_cancel (a := u * d) (by simpa using hh))).elim
      · exact (hb hh).elim
    · rcases hx' with hh | hh | hh
      · exact (hc (by rwa [← hh, mul_inv_cancel_right])).elim
      · exact (hd' (by rwa [← hh, mul_inv_cancel_right])).elim
      · exact ⟨hx, hh⟩
  · refine ncard_lt_ncard ?_ (ht.subset fun _ hx ↦ hx.1)
    exact ⟨fun _ hx ↦ ⟨hst hx.1, hst hx.2⟩, fun hsub ↦ hu₁
      (hsub (show u ∈ pairs t d from ⟨Or.inl rfl, Or.inr (Or.inl rfl)⟩)).1⟩

private theorem grow_many {P F : Set G} (hp : P.Finite) (hf : F.Finite)
    (h₁ : 1 ∉ P) (d : G) (h : d ∉ P) (hi : d⁻¹ ∉ P) (s : Set G) (hs : s.Finite)
    (hd : Disjoint s F) (n : ℕ) :
    ∃ t : Set G, t.Finite ∧ s ⊆ t ∧ Disjoint t F ∧ (∀ e ∈ P, pairs t e = pairs s e) ∧
      n ≤ (pairs t d).ncard := by
  induction n with
  | zero => exact ⟨s, hs, Subset.rfl, hd, fun _ _ ↦ rfl, Nat.zero_le _⟩
  | succ n ih =>
    obtain ⟨u, hu, hsu, hd', he, hn⟩ := ih
    obtain ⟨t, ht, hut, hd'', he', hn'⟩ := grow hu hp hf h₁ hd' d h hi
    exact ⟨t, ht, hsu.trans hut, hd'', fun e hee ↦ (he' e hee).trans (he e hee), by omega⟩

private structure Stage (F : Set G) where
  s : Set G
  P : Set G
  hs : s.Finite
  hp : P.Finite
  hd : Disjoint s F
  one : 1 ∉ P
  inv : ∀ d ∈ P, d⁻¹ ∈ P
  pos : ∀ d ∈ P, (pairs s d).Nonempty
  diff : ∀ d ∈ P, ∀ e ∈ P, (pairs s d).ncard = (pairs s e).ncard → d = e ∨ d = e⁻¹

variable {F : Set G}

private def Extends (a b : Stage F) : Prop :=
  a.s ⊆ b.s ∧ a.P ⊆ b.P ∧ ∀ e ∈ a.P, pairs b.s e = pairs a.s e

private theorem fresh_successor (hf : F.Finite) (a : Stage F) (d : G)
    (hm : d ≠ 1 ∧ d ∉ a.P) (k : ℕ) :
    ∃ b : Stage F, Extends a b ∧ d ∈ b.P ∧ a.s.ncard + k < (pairs b.s d).ncard ∧
      ∀ e ∈ b.P, e ∉ a.P → (pairs b.s e).ncard = (pairs b.s d).ncard := by
  have hi : d⁻¹ ∉ a.P := fun h ↦ hm.2 (by simpa using a.inv _ h)
  obtain ⟨s, hs, hsub, hd, he, hn⟩ := grow_many a.hp hf a.one d hm.2 hi a.s a.hs a.hd
    (a.s.ncard + k + 1)
  let P := insert d (insert d⁻¹ a.P)
  have large (e : G) (he' : e ∈ a.P) : (pairs s e).ncard < (pairs s d).ncard := by
    rw [he _ he']
    exact lt_of_le_of_lt (ncard_le_ncard (fun _ hx ↦ hx.1) a.hs) (by omega)
  have positive (e : G) (he' : e ∈ P) : (pairs s e).Nonempty := by
    rcases he' with rfl | rfl | h
    · exact (ncard_pos (hs.subset fun _ (hx : _ ∈ pairs s e) ↦ hx.1)).mp (by omega)
    · rw [← ncard_pos (hs.subset fun _ (hx : _ ∈ pairs s d⁻¹) ↦ hx.1), inv_count]; omega
    · rw [he e h]; exact a.pos e h
  refine ⟨⟨s, P, hs, (a.hp.insert _).insert _, hd, ?_, ?_, positive, ?_⟩,
    ⟨hsub, fun _ h ↦ Or.inr (Or.inr h), he⟩, Or.inl rfl, hn, ?_⟩
  · simp [P, a.one, Ne.symm hm.1, hm.1]
  · rintro e (rfl | rfl | h)
    · exact Or.inr (Or.inl rfl)
    · exact Or.inl (inv_inv _)
    · exact Or.inr (Or.inr (a.inv e h))
  · rintro e (rfl | rfl | h) f (rfl | rfl | k) heq
    · exact Or.inl rfl
    · exact Or.inr (inv_inv _).symm
    · exact ((large f k).ne heq.symm).elim
    · exact Or.inr rfl
    · exact Or.inl rfl
    · rw [inv_count] at heq; exact ((large f k).ne heq.symm).elim
    · exact ((large e h).ne heq).elim
    · rw [inv_count] at heq; exact ((large e h).ne heq).elim
    · rw [he e h, he f k] at heq
      exact a.diff e h f k heq
  · rintro e (rfl | rfl | h) h'
    · rfl
    · exact inv_count _ _
    · contradiction

omit [Infinite G] in
private theorem count_le (a : Stage F) (d : G) : (pairs a.s d).ncard ≤ a.s.ncard :=
  ncard_le_ncard (fun _ hx ↦ hx.1) a.hs

/-- At either child, process the requested difference or a fresh one if unnecessary.
The lower child's new count lies in a gap in the upper child's counts. -/
private theorem fork (hf : F.Finite) (a : Stage F) (e : G) :
    ∃ t : Bool → Stage F,
      (∀ i, Extends a (t i) ∧ (e ≠ 1 → e ∈ (t i).P) ∧
        ∀ f ∈ (t i).P, f ∉ a.P → a.s.ncard < (pairs (t i).s f).ncard) ∧
      ∃ d ∈ (t false).P, a.s.ncard < (pairs (t false).s d).ncard ∧
        (pairs (t false).s d).ncard < (t true).s.ncard ∧
        ∀ f ∈ (t true).P, f ∉ a.P → (pairs (t false).s d).ncard < (pairs (t true).s f).ncard := by
  obtain ⟨d, hd, he⟩ : ∃ d : G, (d ≠ 1 ∧ d ∉ a.P) ∧ (e ≠ 1 → e ∉ a.P → e = d) := by
    by_cases h : e ≠ 1 ∧ e ∉ a.P
    · exact ⟨e, h, fun _ _ ↦ rfl⟩
    obtain ⟨d, hd⟩ := (a.hp.insert 1).exists_notMem
    exact ⟨d, by simpa using hd, fun hn hp ↦ (h ⟨hn, hp⟩).elim⟩
  obtain ⟨b, hb, hbd, hbl, hbe⟩ := fresh_successor hf a d hd 0
  obtain ⟨c, hc, hcd, hcl, hce⟩ := fresh_successor hf a d hd b.s.ncard
  have hlt : (pairs b.s d).ncard < (pairs c.s d).ncard :=
    lt_of_le_of_lt (count_le b d) (by omega)
  have mem (z : Stage F) (hz : Extends a z) (hzd : d ∈ z.P) (hne : e ≠ 1) : e ∈ z.P := by
    by_cases h : e ∈ a.P
    · exact hz.2.1 h
    · rwa [he hne h]
  refine ⟨fun i ↦ if i then c else b, ?_, d, hbd, hbl,
    hlt.trans_le (count_le c d), fun f hf' hfa ↦ ?_⟩
  · rintro (_ | _)
    · exact ⟨hb, mem b hb hbd, fun f hf' ha ↦ (hbe f hf' ha).symm ▸
        (show a.s.ncard < (pairs b.s d).ncard from hbl)⟩
    · exact ⟨hc, mem c hc hcd, fun f hf' ha ↦ (hce f hf' ha).symm ▸
        (show a.s.ncard < (pairs c.s d).ncard by omega)⟩
  · exact hlt.trans_eq (hce f hf' hfa).symm

private theorem limit_labels (b : ℕ → Stage F)
    (hmono : ∀ i j : ℕ, i ≤ j → Extends (b i) (b j))
    (hall : ∀ d : G, d ≠ 1 → ∃ i, d ∈ (b i).P) :
    ∃ S : Set G, Labels S ∧ (b 0).s ⊆ S ∧ Disjoint S F ∧
      ∀ i, ∀ e ∈ (b i).P, pairs S e = pairs (b i).s e := by
  let S := ⋃ n, (b n).s
  have hsub (n) : (b n).s ⊆ S := subset_iUnion (fun n ↦ (b n).s) n
  have he (n) (d : G) (hd : d ∈ (b n).P) : pairs S d = pairs (b n).s d := by
    ext x
    refine ⟨fun hx ↦ ?_, fun hx ↦ ⟨hsub n hx.1, hsub n hx.2⟩⟩
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx.1
    obtain ⟨j, hj⟩ := mem_iUnion.mp hx.2
    let k := max n (max i j)
    rw [← (hmono n k (le_max_left _ _)).2.2 d hd]
    exact ⟨(hmono i k (by dsimp [k]; omega)).1 hi, (hmono j k (by dsimp [k]; omega)).1 hj⟩
  refine ⟨S, ⟨?_, ?_, ?_⟩, hsub 0, ?_, he⟩
  · intro hs
    apply (infinite_univ (α := G))
    apply (((hs.prod hs).image (fun p ↦ p.1⁻¹ * p.2)).insert 1).subset
    intro d _
    by_cases hd : d = 1
    · exact Or.inl hd
    obtain ⟨n, hn⟩ := hall d hd
    obtain ⟨x, hx⟩ := (b n).pos d hn
    exact Or.inr ⟨(x, x*d), ⟨hsub n hx.1, hsub n hx.2⟩, by simp⟩
  · intro d hd
    obtain ⟨n, hn⟩ := hall d hd
    rw [he n d hn]
    exact (b n).hs.subset (fun _ h ↦ h.1)
  · intro d hd e he' h
    obtain ⟨i, hi⟩ := hall d hd
    obtain ⟨j, hj⟩ := hall e he'
    have hi' := (hmono i (max i j) (le_max_left _ _)).2.1 hi
    have hj' := (hmono j (max i j) (le_max_right _ _)).2.1 hj
    rw [he _ _ hi', he _ _ hj'] at h
    exact (b _).diff _ hi' _ hj' h
  · apply disjoint_left.mpr
    intro x hx
    obtain ⟨i, hi⟩ := mem_iUnion.mp hx
    exact disjoint_left.mp (b i).hd hi

private theorem family (hf : F.Finite) (a : Stage F) [Countable G] :
    ∃ S : (ℕ → Bool) → Set G,
      (∀ x, Labels (S x) ∧ a.s ⊆ S x ∧ Disjoint (S x) F ∧
        ∀ e ∈ a.P, pairs (S x) e = pairs a.s e) ∧
      Function.Injective (fun x ↦ {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs (S x) d).ncard = k}) := by
  obtain ⟨f, hsurj⟩ := exists_surjective_nat G
  choose g hg hgap using fork hf
  let b (x : ℕ → Bool) : ℕ → Stage F := Nat.rec a (fun i s ↦ g s (f i) (x i))
  have step (x : ℕ → Bool) (i : ℕ) : Extends (b x i) (b x (i + 1)) ∧
      (f i ≠ 1 → f i ∈ (b x (i + 1)).P) ∧
      ∀ e ∈ (b x (i + 1)).P, e ∉ (b x i).P →
        (b x i).s.ncard < (pairs (b x (i + 1)).s e).ncard :=
    hg (b x i) (f i) (x i)
  have hmono (x : ℕ → Bool) (i j : ℕ) (hij : i ≤ j) : Extends (b x i) (b x j) := by
    induction j, hij using Nat.le_induction with
    | base => exact ⟨Subset.rfl, Subset.rfl, fun _ _ ↦ rfl⟩
    | succ j hj ih =>
      have he := (step x j).1
      exact ⟨ih.1.trans he.1, ih.2.1.trans he.2.1, fun e h ↦
        (he.2.2 e (ih.2.1 h)).trans (ih.2.2 e h)⟩
  have hall (x : ℕ → Bool) (d : G) (hd : d ≠ 1) : ∃ i, d ∈ (b x i).P := by
    obtain ⟨i, rfl⟩ := hsurj d
    exact ⟨i+1, (step x i).2.1 hd⟩
  choose S hS hs hd he using fun x ↦ limit_labels (b x) (hmono x) (hall x)
  refine ⟨S, fun x ↦ ⟨hS x, hs x, hd x, he x 0⟩, ?_⟩
  -- A multiplicity bounded by the size of the current stage is already fixed there.
  have early (x : ℕ → Bool) (i : ℕ) (e : G) (hne : e ≠ 1)
      (hle : (pairs (S x) e).ncard ≤ (b x i).s.ncard) : e ∈ (b x i).P := by
    obtain ⟨j, hj⟩ := hall x e hne
    rcases le_total j i with h | h
    · exact (hmono x j i h).2.1 hj
    induction j, h using Nat.le_induction with
    | base => exact hj
    | succ j hj' ih =>
      apply ih
      by_contra hn
      have hl := (step x j).2.2 e hj hn
      rw [← he x (j+1) e hj] at hl
      exact hl.not_ge (hle.trans (ncard_le_ncard (hmono x i j hj').1 (b x j).hs))
  let R (x : ℕ → Bool) := {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs (S x) d).ncard = k}
  have split (x y : ℕ → Bool) (i : ℕ) (h : b x i = b y i) (hx : x i = false)
      (hy : y i = true) (hr : R x = R y) : False := by
    have ex : b x (i+1) = g (b y i) (f i) false := by
      change g (b x i) (f i) (x i) = _
      rw [h, hx]
    have ey : b y (i+1) = g (b y i) (f i) true := by
      change g (b y i) (f i) (y i) = _
      rw [hy]
    have gap := hgap (b y i) (f i)
    rw [← ex, ← ey] at gap
    obtain ⟨d, hd', hl, hu, hmiss⟩ := gap
    have hm : (pairs (b x (i+1)).s d).ncard ∈ R x :=
      ⟨d, fun heq ↦ (b x (i+1)).one (heq ▸ hd'), by rw [he x (i+1) d hd']⟩
    rw [hr] at hm
    obtain ⟨e, hne, hc⟩ := hm
    have hem := early y (i+1) e hne (hc.le.trans hu.le)
    by_cases hp : e ∈ (b y i).P
    · rw [he y i e hp] at hc
      exact hl.not_ge (hc.ge.trans (count_le (b y i) e))
    · rw [he y (i+1) e hem] at hc
      exact (hmiss e hem hp).ne hc.symm
  intro x y hr
  have bit (i : ℕ) (h : b x i = b y i) : x i = y i := by
    cases hx : x i <;> cases hy : y i
    · rfl
    · exact (split x y i h hx hy hr).elim
    · exact (split y x i h.symm hy hx hr.symm).elim
    · rfl
  funext i
  apply bit
  induction i with
  | zero => rfl
  | succ i ih =>
    change g (b x i) (f i) (x i) = g (b y i) (f i) (y i)
    rw [bit i ih, ih]

private theorem realize (hf : F.Finite) (a : Stage F) [Countable G] :
    ∃ S : Set G, Labels S ∧ a.s ⊆ S ∧ Disjoint S F ∧ ∀ e ∈ a.P, pairs S e = pairs a.s e := by
  obtain ⟨S, hS, -⟩ := family hf a
  exact ⟨_, hS (fun _ ↦ false)⟩

/-- Continuum many sets of labels with distinct ranges of multiplicities. -/
theorem exists_many_labels (G : Type*) [Group G] [Infinite G] [Countable G] :
    ∃ S : (ℕ → Bool) → Set G, (∀ x, Labels (S x)) ∧
      Function.Injective (fun x ↦ {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs (S x) d).ncard = k}) := by
  let a : Stage (∅ : Set G) := ⟨∅, ∅, finite_empty, finite_empty, by simp, by simp,
    by simp, by simp, by simp⟩
  obtain ⟨S, hS, hi⟩ := family finite_empty a
  exact ⟨S, fun x ↦ (hS x).1, hi⟩

/-- Every countably infinite group admits a set with distinguishing multiplicities. -/
theorem exists_labels (G : Type*) [Group G] [Infinite G] [Countable G] :
    ∃ S : Set G, Labels S := by
  let a : Stage (∅ : Set G) := ⟨∅, ∅, finite_empty, finite_empty, by simp, by simp,
    by simp, by simp, by simp⟩
  obtain ⟨S, hS, -⟩ := realize finite_empty a
  exact ⟨S, hS⟩

/-- Starting with one isolated difference and omitting one point prevents
inversion from taking the set to a left translate. -/
theorem exists_asymmetric [Countable G] (p q : G) (hp : p ≠ 1) (hp₂ : p * p ≠ 1)
    (hq : q ≠ 1) (hqp : q ≠ p) (hqp₂ : q ≠ p * p) (h₁ : q * p ≠ 1) (h₂ : q * q ≠ p) :
    ∃ S : Set G, Labels S ∧ ∀ a : G, ∃ x ∈ S, a * x⁻¹ ∉ S := by
  let s := ({1, p, q} : Set G)
  let P := ({p, p⁻¹} : Set G)
  let B := ({p * q⁻¹} : Set G)
  have he : pairs s p = {1} := by
    ext x
    constructor
    · rintro ⟨(rfl | rfl | rfl), h⟩
      · rfl
      · simp [s, hp₂, hp, Ne.symm hqp₂] at h
      · simp [s, h₁, hp, hq] at h
    · rintro rfl
      simp [s, pairs]
  have hd : Disjoint s B := by
    rw [disjoint_iff_inter_eq_empty]
    have hn : p * q⁻¹ ∉ s := by
      rintro (h | h | h)
      · exact hqp (by simpa using (congrArg (· * q) h).symm)
      · exact hq (by simpa using (mul_left_cancel (a := p)
          (show p * q⁻¹ = p * 1 by simpa using h)))
      · exact h₂ (by simpa using (congrArg (· * q) h).symm)
    simpa [B] using hn
  have hpos : ∀ e ∈ P, (pairs s e).Nonempty := by
    rintro e (rfl | rfl)
    · rw [he]; exact singleton_nonempty _
    · exact ⟨p, by simp [pairs, s]⟩
  let a : Stage B := ⟨s, P, by simp [s], by simp [P], hd, by simp [P, hp, Ne.symm hp],
    by rintro e (rfl | rfl) <;> simp [P], hpos, by
      rintro d (rfl | rfl) e (rfl | rfl) _ <;> simp⟩
  obtain ⟨S, hS, hs, hB, hfix⟩ := realize (F := B) (finite_singleton _) a
  refine ⟨S, hS, fun b ↦ ?_⟩
  by_contra! h
  have hb : b ∈ S := by simpa using h 1 (hs (by simp [a, s]))
  have hu : b * p⁻¹ ∈ pairs S p :=
    ⟨h p (hs (by simp [a, s])), by simpa using hb⟩
  rw [hfix p (show p ∈ P by simp [P]), show pairs a.s p = {1} from he] at hu
  have hbp : b = p := by simpa using congrArg (· * p) (mem_singleton_iff.mp hu)
  subst b
  exact disjoint_left.mp hB (h q (hs (by simp [a, s]))) rfl

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.IncidenceTopology
section _Consolidated_006

/-!
# A Noetherian topology from a family of translates

The blocks are left translates of a set in a group. A nonempty open set contains
everything outside finitely many blocks and finitely many points. On each block
the open set is either empty or cofinite. Every subset is compact. When distinct
blocks meet finitely and each is infinite, a homeomorphism carries each block
onto a block. Thus the number of blocks through a pair of distinct points,
and the spectrum of all such numbers, are topological invariants.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence

variable {G : Type*} [Group G] {S : Set G}

/-- A group point in the incidence topology of a set of labels. -/
@[ext] structure Point (S : Set G) where
  /-- Underlying group element. -/
  val : G

instance [Countable G] : Countable (Point S) :=
  Function.Injective.countable (f := Point.val) fun _ _ ↦ Point.ext

instance [Infinite G] : Infinite (Point S) :=
  Infinite.of_injective (fun g : G ↦ (⟨g⟩ : Point S)) fun _ _ ↦ congrArg Point.val

/-- A block is a left translate of the label set. -/
def block (S : Set G) (g : G) := {x : Point S | g⁻¹ * x.val ∈ S}

/-- Covered by finitely many blocks and finitely many points. -/
def Small (A : Set (Point S)) : Prop :=
  ∃ I : Set G, I.Finite ∧ (A \ ⋃ i ∈ I, block S i).Finite

private theorem small_finite {A : Set (Point S)} (ha : A.Finite) : Small A :=
  ⟨∅, finite_empty, ha.subset sdiff_subset⟩

private theorem Small.subset {A B : Set (Point S)} (ha : Small A) (h : B ⊆ A) : Small B := by
  obtain ⟨I, hI, hf⟩ := ha
  exact ⟨I, hI, hf.subset fun _ hx ↦ ⟨h hx.1, hx.2⟩⟩

private theorem Small.union {A B : Set (Point S)} (ha : Small A) (hb : Small B) :
    Small (A ∪ B) := by
  obtain ⟨I, hI, hf⟩ := ha
  obtain ⟨J, hJ, hg⟩ := hb
  refine ⟨I ∪ J, hI.union hJ, (hf.union hg).subset ?_⟩
  intro x hx
  rcases hx.1 with h | h
  · exact Or.inl ⟨h, fun he ↦ hx.2 (biUnion_mono subset_union_left (fun _ _ ↦ Subset.rfl) he)⟩
  · exact Or.inr ⟨h, fun he ↦ hx.2 (biUnion_mono subset_union_right (fun _ _ ↦ Subset.rfl) he)⟩

instance : TopologicalSpace (Point S) where
  IsOpen U := (U.Nonempty → Small Uᶜ) ∧
    ∀ i : G, ∀ x ∈ U, x ∈ block S i → (block S i \ U).Finite
  isOpen_univ := by simp [small_finite]
  isOpen_inter A B ha hb := by
    constructor
    · rintro ⟨x, hx, hy⟩
      rw [compl_inter]
      exact (ha.1 ⟨x, hx⟩).union (hb.1 ⟨x, hy⟩)
    · rintro i x ⟨hx, hy⟩ h
      rw [sdiff_inter]
      exact (ha.2 i x hx h).union (hb.2 i x hy h)
  isOpen_sUnion s hs := by
    constructor
    · rintro ⟨x, U, hu, hx⟩
      exact ((hs U hu).1 ⟨x, hx⟩).subset (compl_subset_compl.mpr (subset_sUnion_of_mem hu))
    · rintro i x ⟨U, hu, hx⟩ h
      exact ((hs U hu).2 i x hx h).subset
        (sdiff_subset_sdiff_right (subset_sUnion_of_mem hu))

/-- Opens have small complement unless empty, and leave finite remainders in blocks they meet. -/
theorem isOpen_iff {U : Set (Point S)} :
    IsOpen U ↔ (U.Nonempty → Small Uᶜ) ∧
      ∀ i : G, ∀ x ∈ U, x ∈ block S i → (block S i \ U).Finite := Iff.rfl

instance : T1Space (Point S) where
  t1 x := by
    apply isOpen_compl_iff.mp
    rw [isOpen_iff, compl_compl]
    exact ⟨fun _ ↦ small_finite (finite_singleton _), fun _ _ _ _ ↦ by
      rw [sdiff_compl]; exact (finite_singleton _).subset inter_subset_right⟩

private theorem compact_of_punctures (A : Set (Point S))
    (h : ∀ x ∈ A, ∀ U : Set (Point S), IsOpen U → x ∈ U → IsCompact (A \ U)) :
    IsCompact A := by
  classical
  rcases A.eq_empty_or_nonempty with rfl | ⟨x, hx⟩
  · exact isCompact_empty
  apply isCompact_of_finite_subcover
  intro ι U ho hcov
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hcov hx)
  obtain ⟨s, hs⟩ := (h x hx _ (ho i) hi).elim_finite_subcover U ho (sdiff_subset.trans hcov)
  refine ⟨insert i s, fun y hy ↦ ?_⟩
  by_cases h : y ∈ U i
  · exact mem_iUnion₂.mpr ⟨i, Finset.mem_insert_self _ _, h⟩
  obtain ⟨j, hj, h'⟩ := mem_iUnion₂.mp (hs ⟨hy, h⟩)
  exact mem_iUnion₂.mpr ⟨j, Finset.mem_insert_of_mem hj, h'⟩

private theorem compact_small {A : Set (Point S)} (h : Small A) : IsCompact A := by
  obtain ⟨I, hI, hf⟩ := h
  have hu : IsCompact (⋃ i ∈ I, A ∩ block S i) := by
    refine hI.isCompact_biUnion fun i _ ↦ compact_of_punctures _ ?_
    rintro x ⟨-, hx⟩ U ho hu
    apply Set.Finite.isCompact
    exact ((isOpen_iff.mp ho).2 i x hu hx).subset (fun _ h ↦ ⟨h.1.2, h.2⟩)
  convert hf.isCompact.union hu using 1
  rw [← inter_iUnion₂]
  exact (sdiff_union_inter _ _).symm

/-- Every subset of an incidence space is compact. -/
theorem noetherian : NoetherianSpace (Point S) := by
  refine noetherianSpace_iff_isCompact.mpr fun A ↦ compact_of_punctures A ?_
  intro x hx U ho hu
  exact compact_small (((isOpen_iff.mp ho).1 ⟨x, hu⟩).subset (fun _ h ↦ h.2))

private theorem Small.finite_of_inter {A B : Set (Point S)} (ha : Small A)
    (h : ∀ i, (B ∩ block S i).Finite) : (B ∩ A).Finite := by
  obtain ⟨I, hI, hf⟩ := ha
  refine (hf.union (hI.biUnion (fun i _ ↦ h i))).subset ?_
  rintro x ⟨hx, hx'⟩
  by_cases h : x ∈ ⋃ i ∈ I, block S i
  · obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp h
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩)
  exact Or.inl ⟨hx', h⟩

/-- Every conjugacy class in the group is finite. -/
def FC (G : Type*) [Group G] : Prop := ∀ g : G, (range fun x : G ↦ x⁻¹ * g * x).Finite

/-- In a commutative group all conjugacy classes are singletons. -/
theorem fc_comm (G : Type*) [CommGroup G] : FC G := by
  intro g
  refine (finite_singleton g).subset ?_
  rintro _ ⟨x, rfl⟩
  simp [mul_comm _ g, mul_assoc]

private theorem block_inf (h : Labels S) (i : G) : (block S i).Infinite := by
  intro hf
  apply h.infinite
  exact (hf.image (fun x ↦ i⁻¹ * x.val)).subset fun x hx ↦
    ⟨⟨i * x⟩, by simpa [block] using hx, by simp⟩

private theorem block_inter (h : Labels S) (hc : FC G) {i j : G} (hne : i ≠ j) :
    (block S i ∩ block S j).Finite := by
  let d := j⁻¹ * i
  have hd : d ≠ 1 := by simp [d, inv_mul_eq_one, Ne.symm hne]
  have hf : (⋃ e ∈ range (fun x : G ↦ x⁻¹ * d * x), pairs S e).Finite := by
    apply (hc d).biUnion
    rintro _ ⟨x, rfl⟩
    apply h.finite
    intro he
    apply hd
    have := congrArg (fun t ↦ x * t * x⁻¹) he
    simpa [mul_assoc] using this
  apply (hf.image (fun x ↦ (⟨i * x⟩ : Point S))).subset
  rintro x ⟨hi, hj⟩
  let u := i⁻¹ * x.val
  refine ⟨u, mem_iUnion₂.mpr ⟨u⁻¹ * d * u, mem_range_self u, hi, ?_⟩, ?_⟩
  · change j⁻¹ * x.val ∈ S at hj
    rw [← mul_assoc, mul_inv_cancel_left]
    simpa [u, d, mul_assoc] using hj
  · simp [u]

variable [Infinite G]

private theorem not_small (h : Labels S) (hc : FC G) : ¬ Small (univ : Set (Point S)) := by
  rintro ⟨I, hI, hf⟩
  obtain ⟨g, hg⟩ := hI.exists_notMem
  apply block_inf h g
  have hi : (⋃ i ∈ I, block S g ∩ block S i).Finite :=
    hI.biUnion fun i hi ↦ block_inter h hc (fun he ↦ hg (he.symm ▸ hi))
  apply (hf.union hi).subset
  intro x hx
  by_cases hm : x ∈ ⋃ i ∈ I, block S i
  · obtain ⟨i, hi, hh⟩ := mem_iUnion₂.mp hm
    exact Or.inr (mem_iUnion₂.mpr ⟨i, hi, hx, hh⟩)
  exact Or.inl ⟨trivial, hm⟩

/-- Nonempty opens intersect because the whole group cannot be covered by
finitely many blocks and points. -/
theorem hyperconnected (h : Labels S) (hc : FC G) : PreirreducibleSpace (Point S) where
  isPreirreducible_univ := by
    rintro U V hu hv ⟨x, -, hx⟩ ⟨y, -, hy⟩
    by_contra hn
    apply not_small h hc
    refine (((isOpen_iff.mp hu).1 ⟨x, hx⟩).union ((isOpen_iff.mp hv).1 ⟨y, hy⟩)).subset ?_
    intro z _
    by_cases hz : z ∈ U
    · exact Or.inr (fun hv ↦ hn ⟨z, trivial, hz, hv⟩)
    exact Or.inl hz

omit [Infinite G] in
private theorem block_small (i : G) : Small (block S i) := by
  refine ⟨{i}, finite_singleton _, ?_⟩
  simp

omit [Infinite G] in
private theorem block_closed (h : Labels S) (hc : FC G) (i : G) :
    IsClosed (block S i) := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_compl]
  refine ⟨fun _ ↦ block_small _, fun j x hx hx' ↦ ?_⟩
  rw [sdiff_compl]
  exact block_inter h hc (by rintro rfl; exact hx hx')

omit [Infinite G] in
private theorem whole {A : Set (Point S)} (ha : IsClosed A) {i : G}
    (hi : (A ∩ block S i).Infinite) : block S i ⊆ A := by
  intro x hx
  by_contra he
  apply hi
  have ht := (isOpen_iff.mp ha.isOpen_compl).2 i x he hx
  rwa [sdiff_compl, inter_comm] at ht

variable {T : Set G}

/-- A homeomorphism between incidence spaces carries each block onto a block. -/
theorem map_block_between (h : Labels S) (ht : Labels T) (hc : FC G)
    (f : Point S ≃ₜ Point T) (i : G) : ∃ j : G, f '' block S i = block T j := by
  let A := f '' block S i
  have ha : IsClosed A := f.isClosedMap _ (block_closed h hc i)
  have hi : A.Infinite := (block_inf h i).image f.injective.injOn
  have hn : Aᶜ.Nonempty := by
    rw [nonempty_compl]
    intro he
    have hs : block S i = univ := by
      apply eq_univ_of_forall
      intro x
      obtain ⟨y, hy, hy'⟩ := (show f x ∈ A from he.symm ▸ trivial)
      exact f.injective hy' ▸ hy
    exact not_small h hc (hs ▸ block_small i)
  have hs : Small A := by simpa using (isOpen_iff.mp ha.isOpen_compl).1 hn
  have hex : ∃ j, (A ∩ block T j).Infinite := by
    by_contra! hh
    exact hi (by simpa using hs.finite_of_inter (B := A) hh)
  obtain ⟨j, hj⟩ := hex
  have hsub := whole ha hj
  refine ⟨j, Subset.antisymm ?_ hsub⟩
  apply image_subset_iff.mpr
  apply whole ((block_closed ht hc j).preimage f.continuous)
  intro hfin
  apply hj
  refine (hfin.image f).subset ?_
  rintro y ⟨⟨z, hz, rfl⟩, hy⟩
  exact ⟨z, ⟨hy, hz⟩, rfl⟩

/-- Homeomorphisms permute the blocks. -/
theorem map_block (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S) (i : G) :
    ∃ j : G, f '' block S i = block S j :=
  map_block_between h h hc f i

omit [Infinite G] in
/-- Different blocks are indexed by different elements. -/
theorem block_injective (h : Labels S) (hc : FC G) : Function.Injective (block S) := by
  intro i j he
  by_contra hn
  apply block_inf h i
  simpa [← he] using block_inter h hc hn

omit [Infinite G] in
/-- Left multiplication preserves incidence opens. -/
theorem continuous_left (a : G) :
    Continuous (fun x : Point S ↦ (⟨a * x.val⟩ : Point S)) := by
  let f := fun x : Point S ↦ (⟨a * x.val⟩ : Point S)
  have hf : Function.Injective f := fun _ _ he ↦ Point.ext (mul_left_cancel (congrArg Point.val he))
  have he (x : Point S) (i : G) : f x ∈ block S (a * i) ↔ x ∈ block S i := by
    simp [f, block, mul_assoc]
  refine continuous_def.mpr fun U hu ↦ isOpen_iff.mpr ⟨?_, ?_⟩
  · rintro ⟨x, hx⟩
    obtain ⟨I, hI, hfin⟩ := (isOpen_iff.mp hu).1 ⟨f x, hx⟩
    refine ⟨(fun i ↦ a⁻¹ * i) '' I, hI.image _, (hfin.preimage hf.injOn).subset ?_⟩
    rintro y ⟨hy, hy'⟩
    refine ⟨hy, fun h ↦ hy' ?_⟩
    obtain ⟨i, hi, h⟩ := mem_iUnion₂.mp h
    exact mem_iUnion₂.mpr ⟨_, mem_image_of_mem _ hi, (he _ _).mp (by simpa using h)⟩
  · intro i x hx hi
    have hfin := (isOpen_iff.mp hu).2 (a * i) (f x) hx ((he x i).mpr hi)
    exact (hfin.preimage hf.injOn).subset fun y hy ↦ ⟨(he y i).mpr hy.1, hy.2⟩

/-- Left multiplication by any group element is a homeomorphism. -/
def left (S : Set G) (a : G) : Point S ≃ₜ Point S where
  toFun x := ⟨a * x.val⟩
  invFun x := ⟨a⁻¹ * x.val⟩
  left_inv x := by simp
  right_inv x := by simp
  continuous_toFun := continuous_left _
  continuous_invFun := continuous_left _

omit [Infinite G] in
/-- Left translations act transitively. -/
theorem homogeneous : HomogeneousSpace (Point S) where
  out x y := ⟨left S (y.val * x.val⁻¹), Point.ext (by simp [left, mul_assoc])⟩

private def shared (x y : Point S) := {i | x ∈ block S i ∧ y ∈ block S i}

omit [Infinite G] in
private theorem shared_count (x y : Point S) :
    (shared x y).ncard = (pairs S (x.val⁻¹ * y.val)).ncard := by
  refine ncard_congr (fun i _ ↦ i⁻¹ * x.val) (fun i hi ↦ ⟨hi.1, ?_⟩) ?_ ?_
  · simpa [mul_assoc] using (show i⁻¹ * y.val ∈ S from hi.2)
  · intro i j _ _ h
    exact inv_injective (mul_right_cancel h)
  · intro u hu
    refine ⟨x.val * u⁻¹, ⟨?_, ?_⟩, ?_⟩
    · simpa [block, mul_assoc] using hu.1
    · simpa [block, mul_assoc] using hu.2
    · simp [mul_assoc]

/-- The multiplicity of a difference counts the blocks through the corresponding pair
of points. It is preserved even when the two label sets differ. -/
theorem pair_count_eq (h : Labels S) (ht : Labels T) (hc : FC G)
    (f : Point S ≃ₜ Point T) (x y : Point S) :
    (pairs S (x.val⁻¹ * y.val)).ncard = (pairs T ((f x).val⁻¹ * (f y).val)).ncard := by
  rw [← shared_count, ← shared_count]
  choose p hp using map_block_between h ht hc f
  have mem (i) (x) : f x ∈ block T (p i) ↔ x ∈ block S i := by
    rw [← hp]; simp
  refine ncard_congr (fun i _ ↦ p i) (fun i hi ↦
    ⟨(mem i x).mpr hi.1, (mem i y).mpr hi.2⟩) ?_ ?_
  · intro i j _ _ he
    apply block_injective h hc
    exact f.injective.image_injective (by rw [hp, hp, he])
  · intro j hj
    obtain ⟨i, hi⟩ := map_block_between ht h hc f.symm j
    have he : p i = j := by
      apply block_injective ht hc
      rw [← hp, ← hi, image_image]
      simp
    subst j
    exact ⟨i, ⟨(mem i x).mp hj.1, (mem i y).mp hj.2⟩, rfl⟩

private theorem spectrum_subset (hs : Labels S) (ht : Labels T) (hc : FC G)
    (e : Point S ≃ₜ Point T) :
    {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs S d).ncard = k} ⊆
      {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs T d).ncard = k} := by
  rintro k ⟨d, hd, rfl⟩
  refine ⟨(e ⟨1⟩).val⁻¹ * (e ⟨d⟩).val, ?_, ?_⟩
  · intro he
    exact hd (congrArg Point.val (e.injective (Point.ext (inv_mul_eq_one.mp he))).symm)
  · simpa using (pair_count_eq hs ht hc e ⟨1⟩ ⟨d⟩).symm

/-- The spectrum of label multiplicities of nonidentity differences is a topological
invariant of the incidence space. -/
theorem spectrum_eq (hs : Labels S) (ht : Labels T) (hc : FC G)
    (e : Point S ≃ₜ Point T) :
    {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs S d).ncard = k} =
      {k : ℕ | ∃ d : G, d ≠ 1 ∧ (pairs T d).ncard = k} :=
  Subset.antisymm (spectrum_subset hs ht hc e) (spectrum_subset ht hs hc e.symm)

/-- A homeomorphism preserves right differences up to inversion. -/
theorem preserves (h : Labels S) (hc : FC G) (f : Point S ≃ₜ Point S) (x y : Point S) :
    (f x).val⁻¹ * (f y).val = x.val⁻¹ * y.val ∨
      (f x).val⁻¹ * (f y).val = (x.val⁻¹ * y.val)⁻¹ := by
  by_cases he : x = y
  · simp [he]
  have hn : (f x).val ≠ (f y).val := fun h ↦ he (f.injective (Point.ext h))
  have hn' : x.val ≠ y.val := fun h ↦ he (Point.ext h)
  apply h.distinguish _ (by simp [inv_mul_eq_one, hn]) _ (by simp [inv_mul_eq_one, hn'])
  exact (pair_count_eq h h hc f x y).symm

end TopologyByExample.Spaces.Incidence

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.InterlaceCompact
section _Consolidated_007

/-!
# Compact neighbourhoods in the interlaced intervals

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.PolishInterlace

/-- A compact neighbourhood at zero would give a last point in a nonempty
union of open blocks bounded above by a closed block. -/
theorem not_weaklyLocallyCompact : ¬ WeaklyLocallyCompactSpace Space := by
  intro h
  let o : Space := ⟨0, hneg (by simp)⟩
  obtain ⟨C, hc, hn⟩ := h.exists_compact_mem_nhds o
  obtain ⟨ε, he, hb⟩ := Metric.mem_nhds_iff.mp hn
  have hm : ∀ t ∈ S, t ∈ Ioo 0 ε → t ∈ Subtype.val '' C := by
    intro t ht he'
    refine ⟨⟨t, ht⟩, hb ?_, rfl⟩
    rw [Metric.mem_ball, Subtype.dist_eq, Real.dist_eq]
    change |t - 0| < ε
    simpa only [sub_zero, abs_of_pos he'.1] using he'.2
  obtain ⟨b, hbk, hbe⟩ := hk ε he
  obtain ⟨a, ha, hab, hna⟩ := hq b hbe.1
  have hf : a ∈ F := interior_subset (ha.resolve_left hna).1
  have hc' := ((hc.image continuous_subtypeVal).inter_right compact_F.isClosed).inter_right
    (isClosed_Icc (a := a) (b := b))
  obtain ⟨x, ⟨⟨hx, hxf⟩, hax, hxb⟩, hmax⟩ := hc'.exists_isMaxOn
    ⟨a, ⟨hm a ha ⟨hab.1, hab.2.trans hbe.2⟩, hf⟩, le_rfl, hab.2.le⟩ continuousOn_id
  have hxS : x ∈ S := by
    obtain ⟨z, _, rfl⟩ := hx
    exact z.property
  have hpos := hab.1.trans_le hax
  have hxk : x ∉ K := fun e ↦ separate e hpos hxf
  have hlt : x < b := lt_of_le_of_ne hxb (fun e ↦ hxk (e.symm ▸ hbk))
  have hne : interior F ∩ Ioi 0 ∈ 𝓝 x := open_part.mem_nhds (hxS.resolve_left hxk)
  obtain ⟨l, r, ⟨hl, hr'⟩, hs⟩ := mem_nhds_iff_exists_Ioo_subset.mp hne
  obtain ⟨y, hxy, hy⟩ := exists_between (lt_min hr' hlt)
  have hyb := hy.trans_le (min_le_right _ _)
  have hyF := hs (show y ∈ Ioo l r from ⟨hl.trans hxy, hy.trans_le (min_le_left _ _)⟩)
  exact hxy.not_ge (hmax (show y ∈ (Subtype.val '' C ∩ F) ∩ Icc a b from
    ⟨⟨hm y (.inr hyF) ⟨hpos.trans hxy, hyb.trans hbe.2⟩, interior_subset hyF.1⟩,
      hax.trans hxy.le, hyb.le⟩))

end TopologyByExample.PolishInterlace

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.LeafChain
section _Consolidated_008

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
    simp [missing]⟩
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

end _Consolidated_008

-- Source: TopologyByExample.Spaces.ListDispersion
section _Consolidated_009

/-!
# A countable dispersion point space with a fixed-point-free map

The points are finite lists of words and an extra point. The map deletes the first word,
interchanging the empty list and the extra point. Basic neighbourhoods prescribe finite
pieces of the codes of successive iterates, skipping visits to the empty list. Every finite
prescription can be met by building a list backwards. This makes adjacent levels meet in
the sense that every open set meeting a positive level has closure meeting the preceding
one. Hence the space is connected, although codes separate points off the empty list.

For separable metric examples see A. Gutek, *Topology Appl.* **30** (1988), 101–105,
and J. J. Dijkstra, *Topology Appl.* **153** (2006), 2948–2951.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Function Set TopologicalSpace
open scoped Topology

namespace TopologyByExample.ListDispersion

/-- The finite lists of words, together with a point paired with the empty list. -/
inductive Space where
  | node (t : List (List ℕ))
  | extra
  deriving DecidableEq, Countable

open Space

/-- The empty list, which is the dispersion point. -/
def p : Space := node []

instance : Nontrivial Space := ⟨p, extra, by simp [p]⟩

/-- Delete the first word, alternating between the two exceptional points at the end. -/
def shift : Space → Space
  | node [] => extra
  | node (_ :: t) => node t
  | extra => p

/-- Each positive list length decreases strictly, and the terminal orbit has period two. -/
theorem shift_ne (x : Space) : shift x ≠ x := by
  match x with
  | extra | node [] => simp [shift, p]
  | node (w :: t) =>
    intro h
    have he : t = w :: t := node.inj h
    simpa using congrArg List.length he

private theorem shift_eq_extra {x : Space} (h : shift x = extra) : x = p := by
  match x with
  | extra | node (_ :: _) => simp [shift, p] at h
  | node [] => rfl

/-- The label read before the next deletion, empty at either terminal point. -/
def firstWord : Space → List ℕ
  | node (w :: _) => w
  | _ => []

/-- The first word, extended by a constant tail uniquely identifying the point. -/
noncomputable def code (x : Space) (j : ℕ) : ℕ :=
  if h : j < (firstWord x).length then (firstWord x)[j]
  else (Countable.exists_injective_nat Space).choose x

/-- Distinct constant tails distinguish any two points. -/
theorem code_injective : Injective code := by
  intro x y h
  let j := max (firstWord x).length (firstWord y).length
  have hx : ¬j < (firstWord x).length := not_lt.mpr (le_max_left _ _)
  have hy : ¬j < (firstWord y).length := not_lt.mpr (le_max_right _ _)
  apply (Countable.exists_injective_nat Space).choose_spec
  simpa [code, hx, hy] using congrFun h j

/-- A basic neighbourhood. At each of the first `m` iterates outside `p`, require the same
initial `m` digits and again a point outside `p`. -/
def window (x : Space) (m : ℕ) : Set Space :=
  {y | ∀ i < m, shift^[i] x ≠ p →
    shift^[i] y ≠ p ∧ ∀ j < m, code (shift^[i] y) j = code (shift^[i] x) j}

private theorem mem_window (x : Space) (m : ℕ) : x ∈ window x m :=
  fun _ _ hi ↦ ⟨hi, fun _ _ ↦ rfl⟩

private theorem window_anti (x : Space) {m n : ℕ} (hmn : m ≤ n) :
    window x n ⊆ window x m := by
  intro y hy i hi hx
  obtain ⟨hne, hc⟩ := hy i (hi.trans_le hmn) hx
  exact ⟨hne, fun j hj ↦ hc j (hj.trans_le hmn)⟩

instance : TopologicalSpace Space where
  IsOpen U := ∀ x ∈ U, ∃ m, window x m ⊆ U
  isOpen_univ x _ := ⟨0, subset_univ _⟩
  isOpen_inter U V hU hV x hx := by
    obtain ⟨m, hm⟩ := hU x hx.1
    obtain ⟨n, hn⟩ := hV x hx.2
    exact ⟨max m n, subset_inter ((window_anti x (le_max_left _ _)).trans hm)
      ((window_anti x (le_max_right _ _)).trans hn)⟩
  isOpen_sUnion S hS x hx := by
    obtain ⟨U, hu, hx⟩ := hx
    obtain ⟨m, hm⟩ := hS U hu x hx
    exact ⟨m, hm.trans (subset_sUnion_of_mem hu)⟩

private theorem isOpen_iff {U : Set Space} :
    IsOpen U ↔ ∀ x ∈ U, ∃ m, window x m ⊆ U := Iff.rfl

/-- Windows are open by transitivity of finite agreement. -/
theorem isOpen_window (x : Space) (m : ℕ) : IsOpen (window x m) := by
  refine isOpen_iff.mpr fun y hy ↦ ⟨m, ?_⟩
  intro z hz i hi hx
  obtain ⟨hne, hc⟩ := hy i hi hx
  obtain ⟨hne', hc'⟩ := hz i hi hne
  exact ⟨hne', fun j hj ↦ (hc' j hj).trans (hc j hj)⟩

instance : SecondCountableTopology Space := by
  let B : Space × ℕ → Set Space := fun a ↦ window a.1 a.2
  refine IsTopologicalBasis.secondCountableTopology ?_ (countable_range B)
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ ?_
  · rintro _ ⟨⟨x, m⟩, rfl⟩
    exact isOpen_window x m
  · intro x U hx hU
    obtain ⟨m, hm⟩ := isOpen_iff.mp hU x hx
    exact ⟨window x m, ⟨(x, m), rfl⟩, mem_window x m, hm⟩

/-- Adding one time to the observation window proves continuity of deletion. -/
theorem continuous_shift : Continuous shift := by
  rw [continuous_def]
  intro U hU
  refine isOpen_iff.mpr fun x hx ↦ ?_
  obtain ⟨m, hm⟩ := isOpen_iff.mp hU (shift x) hx
  refine ⟨m + 1, fun y hy ↦ hm ?_⟩
  intro i hi hx'
  obtain ⟨hne, hc⟩ := hy (i + 1) (Nat.succ_lt_succ hi) hx'
  exact ⟨hne, fun j hj ↦ hc j (Nat.lt_succ_of_lt hj)⟩

/-- The continuous deletion map has no fixed point. -/
theorem not_fixedPointProperty : ¬FixedPointProperty Space := by
  intro h
  obtain ⟨x, hx⟩ := h.out shift continuous_shift
  exact shift_ne x hx

private theorem isOpen_digit (j : ℕ) (P : ℕ → Prop) :
    IsOpen {x | x ≠ p ∧ P (code x j)} := by
  refine isOpen_iff.mpr fun x hx ↦ ⟨j + 1, ?_⟩
  intro y hy
  obtain ⟨hne, hc⟩ := hy 0 (Nat.succ_pos _) hx.1
  exact ⟨hne, (hc j (Nat.lt_succ_self j)).symm ▸ hx.2⟩

private theorem exists_open_of_ne_p {x y : Space} (hx : x ≠ p) (h : x ≠ y) :
    ∃ U : Set Space, IsOpen U ∧ x ∈ U ∧ y ∉ U := by
  obtain ⟨j, hj⟩ := Function.ne_iff.mp (code_injective.ne h)
  exact ⟨_, isOpen_digit j (· = code x j), ⟨hx, rfl⟩, fun hy ↦ hj hy.2.symm⟩

instance : T1Space Space := by
  refine t1Space_iff_exists_open.mpr fun x y h ↦ ?_
  by_cases hx : x = p
  · subst x
    have hne : shift p ≠ shift y := fun he ↦ h (shift_eq_extra he.symm).symm
    obtain ⟨U, ho, hu, hv⟩ := exists_open_of_ne_p (shift_ne p) hne
    exact ⟨shift ⁻¹' U, ho.preimage continuous_shift, hu, hv⟩
  exact exists_open_of_ne_p hx h

/-- Off the empty list the digits separate any two points by a relative clopen. -/
theorem isTotallyDisconnected_compl_p : IsTotallyDisconnected ({p}ᶜ : Set Space) := by
  intro s hs hconn x hx y hy
  apply code_injective
  funext j
  by_contra h
  have hcov : s ⊆ {z | z ≠ p ∧ code z j = code x j} ∪ {z | z ≠ p ∧ code z j ≠ code x j} :=
    fun z hz ↦ (eq_or_ne (code z j) (code x j)).imp (And.intro (hs hz)) (And.intro (hs hz))
  obtain ⟨_, _, hu, hv⟩ := hconn _ _ (isOpen_digit j (· = code x j))
    (isOpen_digit j (· ≠ code x j)) hcov ⟨x, hx, hs hx, rfl⟩ ⟨y, hy, hs hy, Ne.symm h⟩
  exact hv.2 hu.2

/-- Prescribe finite words for finitely many consecutive times by prepending them to
the terminal list, in reverse order. -/
private theorem realize (n m : ℕ) (a : ℕ → Space) :
    ∃ t : List (List ℕ), shift^[n] (node t) = p ∧
      ∀ i < n, shift^[i] (node t) ≠ p ∧
        ∀ j < m, code (shift^[i] (node t)) j = code (a i) j := by
  induction n generalizing a with
  | zero => exact ⟨[], rfl, fun _ hi ↦ (Nat.not_lt_zero _ hi).elim⟩
  | succ n ih =>
    obtain ⟨t, ht, hc⟩ := ih (fun i ↦ a (i + 1))
    let w := List.ofFn fun j : Fin m ↦ code (a 0) j
    refine ⟨w :: t, ht, ?_⟩
    rintro (_ | i) hi
    · refine ⟨by simp [p], fun j hj ↦ ?_⟩
      simp [code, firstWord, w, hj]
    · exact hc i (Nat.lt_of_succ_lt_succ hi)

/-- From consecutive visits to `p` onwards the two orbits take turns visiting `p`. -/
private theorem alternate {x y : Space} {n : ℕ} (hx : shift^[n + 1] x = p)
    (hy : shift^[n] y = p) {i : ℕ} (hi : n ≤ i) :
    shift^[i] x = p ∨ shift^[i] y = p := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hi
  clear hi
  induction k using Nat.twoStepInduction with
  | zero => exact Or.inr hy
  | one => exact Or.inl hx
  | more k ih _ =>
    rw [show n + (k + 2) = 2 + (n + k) by omega]
    rw [iterate_add_apply shift 2 (n + k) x, iterate_add_apply shift 2 (n + k) y]
    exact ih.imp (fun h ↦ by rw [h]; rfl) (fun h ↦ by rw [h]; rfl)

/-- Every open set meeting the `(n+1)`-st inverse image of `p` has closure meeting the
`n`-th. We match the first `n` code prefixes, then alternate the missing tests. -/
theorem exists_mem_closure_level {U : Set Space} (hU : IsOpen U) {x : Space} (hx : x ∈ U)
    {n : ℕ} (hn : shift^[n + 1] x = p) :
    ∃ y ∈ closure U, shift^[n] y = p := by
  obtain ⟨m, hm⟩ := isOpen_iff.mp hU x hx
  obtain ⟨t, ht, hc⟩ := realize n m (fun i ↦ shift^[i] x)
  let y := node t
  refine ⟨y, mem_closure_iff.mpr ?_, ht⟩
  intro V hV hy
  obtain ⟨k, hk⟩ := isOpen_iff.mp hV y hy
  let a := fun i : ℕ ↦ if shift^[i] y = p then shift^[i] x else shift^[i] y
  obtain ⟨s, _, hs⟩ := realize (max k m) (max k m) a
  refine ⟨node s, hk ?_, hm ?_⟩
  · intro i hi hi'
    obtain ⟨hne, he⟩ := hs i (hi.trans_le (le_max_left _ _))
    refine ⟨hne, fun j hj ↦ ?_⟩
    simpa [a, hi'] using he j (hj.trans_le (le_max_left _ _))
  · intro i hi hi'
    obtain ⟨hne, he⟩ := hs i (hi.trans_le (le_max_right _ _))
    refine ⟨hne, fun j hj ↦ (he j (hj.trans_le (le_max_right _ _))).trans ?_⟩
    by_cases hy' : shift^[i] y = p
    · simp [a, hy']
    have hin : i < n := lt_of_not_ge fun h ↦ hy' ((alternate hn ht h).resolve_left hi')
    simpa [a, hy'] using (hc i hin).2 j hj

private theorem exists_shift_eq_p (x : Space) : ∃ n : ℕ, shift^[n] x = p := by
  cases x with
  | extra => exact ⟨1, rfl⟩
  | node t =>
    induction t with
    | nil => exact ⟨0, rfl⟩
    | cons w t ih =>
      obtain ⟨n, hn⟩ := ih
      exact ⟨n + 1, hn⟩

/-- Every continuous map to a Hausdorff space takes the same value at all points. -/
theorem continuous_constant {Y : Type*} [TopologicalSpace Y] [T2Space Y]
    {g : Space → Y} (hg : Continuous g) (x y : Space) : g x = g y := by
  suffices ∀ z : Space, g z = g p from (this x).trans (this y).symm
  intro z
  obtain ⟨n, hn⟩ := exists_shift_eq_p z
  induction n generalizing z with
  | zero => exact congrArg g hn
  | succ n ih =>
    by_contra h
    obtain ⟨U, V, hU, hV, hu, hv, hd⟩ := t2_separation h
    obtain ⟨w, hw, he⟩ := exists_mem_closure_level (hU.preimage hg) (x := z) hu hn
    have hw' : g w ∈ V := (ih w he).symm ▸ hv
    obtain ⟨v, hv', hu'⟩ := mem_closure_iff.mp hw _ (hV.preimage hg) hw'
    exact disjoint_left.mp hd hu' hv'

instance : StronglyConnectedSpace Space where
  apply_eq_apply f := continuous_constant f.continuous

instance : PreconnectedSpace Space :=
  preconnectedSpace_of_forall_constant fun _ hg ↦ continuous_constant hg

instance : HasDispersionPoint Space where
  exists_point := ⟨p, isTotallyDisconnected_compl_p⟩

/-- Hausdorff separation would force the identity map to be constant. -/
theorem not_t2Space : ¬T2Space Space := by
  intro h
  exact shift_ne p (continuous_constant continuous_id (shift p) p)

/-- The fibre over `p` sees every first digit. Any open neighbourhood of any member of the
fibre meets every neighbourhood of `p`, obstructing a locally finite refinement. -/
theorem not_countablyParacompactSpace : ¬CountablyParacompactSpace Space := by
  intro h
  let U (n : ℕ) := {x | shift x ≠ p} ∪ {x | x ≠ p ∧ code x 0 = n}
  have ho (n : ℕ) : IsOpen (U n) :=
    (isClosed_singleton.isOpen_compl.preimage continuous_shift).union (isOpen_digit 0 (· = n))
  have hcov : ⋃₀ range U = univ := by
    rw [sUnion_range]
    refine eq_univ_of_forall fun x ↦ mem_iUnion.mpr ⟨code x 0, ?_⟩
    by_cases hx : x = p
    · exact Or.inl (hx ▸ shift_ne p)
    exact Or.inr ⟨hx, rfl⟩
  obtain ⟨V, hVo, hV, hlf, hsub⟩ :=
    h.locallyFinite_refinement (range U) (countable_range _) (forall_mem_range.mpr ho) hcov
  have sub (v : V) : ∃ n, v.val ⊆ U n := by
    obtain ⟨_, ⟨n, rfl⟩, hs⟩ := hsub _ v.property
    exact ⟨n, hs⟩
  choose idx hidx using sub
  obtain ⟨A, hA, hfin⟩ := hlf p
  obtain ⟨n, hn⟩ := (hfin.image idx).exists_notMem
  let x := node [[n]]
  obtain ⟨v, hv, hx⟩ := mem_sUnion.mp (show x ∈ ⋃₀ V by rw [hV]; trivial)
  have he : idx ⟨v, hv⟩ = n := by
    have hd := ((hidx ⟨v, hv⟩ hx).resolve_left (fun hne ↦ hne rfl)).2
    exact hd.symm
  apply hn
  refine ⟨⟨v, hv⟩, ?_, he⟩
  obtain ⟨y, hy, hy'⟩ := exists_mem_closure_level (hVo v hv) hx (n := 0) rfl
  change y = p at hy'
  subst y
  obtain ⟨z, hz, hz'⟩ := mem_closure_iff_nhds.mp hy A hA
  exact ⟨z, hz', hz⟩

end TopologyByExample.ListDispersion

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.ManyChainsTop
section _Consolidated_010

/-!
# Countably many chains below a common top

Further properties of the space in Lucas Wiman's solution to TBE-OP-5131.
The topology, Scott property and failure of core compactness come from that
solution. Compact subspaces meet finitely many chains, each hereditarily
compact. A proper irreducible closed subset has a greatest element.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace

namespace TopologyByExample

/-- Any part of an increasing sequence in the specialisation order is compact. -/
theorem compact_inter_range_of_specLE {X : Type*} [TopologicalSpace X] (K : Set X) (a : ℕ → X)
    (ha : ∀ i j, i ≤ j → SpecLE (a i) (a j)) : IsCompact (K ∩ range a) := by
  classical
  rcases (K ∩ range a).eq_empty_or_nonempty with h | ⟨_, hx, n, rfl⟩
  · rw [h]
    exact isCompact_empty
  have h : ∃ i, a i ∈ K := ⟨n, hx⟩
  apply isCompact_of_finite_subcover
  intro ι U ho hc
  obtain ⟨i, hi⟩ := mem_iUnion.mp (hc ⟨Nat.find_spec h, mem_range_self _⟩)
  refine ⟨{i}, ?_⟩
  rintro _ ⟨hk, j, rfl⟩
  exact mem_iUnion₂.mpr ⟨i, Finset.mem_singleton_self _,
    specLE_iff_forall_isOpen.mp (ha _ _ (Nat.find_min' h hk)) _ (ho i) hi⟩

namespace OpenProblems.Solutions.TbeOp5131.ManyChainsTop

/-- The common top and any point of a chain are distinct. -/
instance : Nontrivial ManyChainsTop := ⟨top, pt 0 0, fun h ↦ Option.some_ne_none _ h.symm⟩

/-- The common top witnesses hyperconnectedness. -/
theorem hyperconnected : PreirreducibleSpace ManyChainsTop := by
  constructor
  intro U V ho hv hu hw
  obtain ⟨x, _, hx⟩ := hu
  obtain ⟨y, _, hy⟩ := hw
  exact ⟨top, trivial, ho.1 x hx _ trivial, hv.1 y hy _ trivial⟩

/-- The dense singleton consisting of the common top is Baire. -/
theorem baire : BaireSpace ManyChainsTop :=
  baireSpace_of_dense (D := {top}) fun _ ↦ specLE_iff.mpr trivial

/-- A compact set cannot meet every chain. -/
theorem not_compact : ¬CompactSpace ManyChainsTop := by
  intro h
  apply Set.infinite_univ (α := ℕ)
  exact (finite_chains_of_isCompact isCompact_univ).subset fun m _ ↦ ⟨0, trivial⟩

/-- Every subset of a compact subspace is compact, giving coherence. -/
theorem coherent : CoherentSpace ManyChainsTop where
  isCompact_inter K L hk _ _ _ := by
    let S := {m : ℕ | ∃ k, pt m k ∈ K}
    have hf : S.Finite := finite_chains_of_isCompact hk
    let A := K ∩ L
    have he : A = (A ∩ {top}) ∪ ⋃ m ∈ S, A ∩ range (pt m) := by
      refine Subset.antisymm ?_ (union_subset inter_subset_left
        (iUnion₂_subset fun _ _ ↦ inter_subset_left))
      intro x hx
      rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
      · exact Or.inl ⟨hx, rfl⟩
      exact Or.inr (mem_iUnion₂.mpr ⟨m, ⟨k, hx.1⟩, hx, k, rfl⟩)
    change IsCompact A
    rw [he]
    exact ((finite_singleton top).inter_of_right A).isCompact.union
      (hf.isCompact_biUnion fun m _ ↦ compact_inter_range_of_specLE A (pt m)
        (fun _ _ h ↦ specLE_iff.mpr ⟨rfl, h⟩))

/-- A proper irreducible closed subset lies in a single bounded chain. -/
theorem sober : SoberSpace ManyChainsTop where
  toT0Space := inferInstance
  sober {F} hi hc := by
    have low {x y} (hy : y ∈ F) (hxy : mle x y) : x ∈ F :=
      closure_minimal (singleton_subset_iff.mpr hy) hc (specLE_iff.mpr hxy)
    by_cases h : top ∈ F
    · exact ⟨top, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr h) hc)
        (fun _ _ ↦ specLE_iff.mpr trivial)⟩
    obtain ⟨x, hx⟩ := hi.nonempty
    rcases pt_or_top x with rfl | ⟨m, k, rfl⟩
    · exact (h hx).elim
    obtain ⟨n, hn⟩ := hc.isOpen_compl.2 h m
    let S := {j | pt m j ∈ F}
    have hf : S.Finite := (finite_lt_nat n).subset fun j hj ↦
      lt_of_not_ge fun hnj ↦ hn (low hj ⟨rfl, hnj⟩)
    obtain ⟨l, hl, hmax⟩ := hf.exists_maximal ⟨k, hx⟩
    have hclosed : IsClosed (F \ {pt m l}) := by
      rw [← isOpen_compl_iff]
      refine ⟨fun a ha b hab ⟨hb, hne⟩ ↦ ha ⟨low hb hab, ?_⟩,
        fun _ j ↦ ?_⟩
      · rintro rfl
        rcases pt_or_top b with rfl | ⟨u, v, rfl⟩
        · exact h hb
        obtain ⟨rfl, hlv⟩ := hab
        exact hne (congrArg (pt m) (le_antisymm (hmax hb hlv) hlv))
      · obtain ⟨i, hi⟩ := hc.isOpen_compl.2 h j
        exact ⟨i, fun he ↦ hi he.1⟩
    refine ⟨pt m l, Subset.antisymm (closure_minimal (singleton_subset_iff.mpr hl) hc) ?_⟩
    refine ((isPreirreducible_iff_isClosed_union_isClosed.mp hi.isPreirreducible) _ _
      isClosed_closure hclosed ?_).resolve_right (fun hs ↦ (hs hl).2 rfl)
    intro y hy
    by_cases he : y = pt m l
    · exact Or.inl (he.symm ▸ subset_closure (mem_singleton _))
    exact Or.inr ⟨hy, he⟩

end OpenProblems.Solutions.TbeOp5131.ManyChainsTop

end TopologyByExample

end

end _Consolidated_010

-- Source: TopologyByExample.Spaces.NestedAngles
section _Consolidated_011

/-!
# Nested angles

For `n ≥ 1` let `Sₙ` be the segment in the plane from `a = (0, 1)` to `(n, 1 / (n + 1))`, the set
of points `(x, 1 - x / (n + 1))` with `0 ≤ x ≤ n`, and let `Hₙ` be the horizontal half-line of
points `(x, 1 / (n + 1))` with `x ≤ n`. The *nested angles* space is the union of all the `Sₙ` and
`Hₙ` with the horizontal axis, with the subspace topology of the plane. In this file the angles are
indexed from `0`: `segment m` is `S_{m + 1}` and `halfLine m` is `H_{m + 1}`.

The segments `Sₙ` all pass through `a`, and as `n` grows they approach the horizontal ray
`y = 1`, `x > 0`, which is not part of the space. So the space is not closed in the plane; it is
the intersection of a closed set (the space together with that ray) with a `Gδ` set, hence
completely metrizable. At `a` it is not weakly locally compact: a compact neighbourhood of `a` would
contain the limits `(x, 1)` of the points `(x, 1 - x / (n + 1))`. The union of the angles `Sₙ ∪ Hₙ`
is path connected, and its closure contains the axis, so the space is connected. In the region
`y (x + 2) < 1`, which contains the axis and meets no segment, the ordinates of points of the space
lie in the countable set of the numbers `0` and `1 / (n + 1)`, so a connected set there has
constant ordinate; hence no path leaves the axis and the space is not locally connected at the
origin.

## Main definitions

* `TopologyByExample.NestedAngles.nestedAngles`, `TopologyByExample.NestedAngles`: the space.

## Main statements

* `TopologyByExample.NestedAngles.isGδ_nestedAngles`: the space is a `Gδ` subset of the plane.
* `TopologyByExample.NestedAngles.not_isCompact_of_mem_nhds_apex`: the point `(0, 1)` has no
  compact neighbourhood.
* `TopologyByExample.NestedAngles.isCompletelyMetrizableSpace`,
  `TopologyByExample.NestedAngles.sigmaCompactSpace`,
  `TopologyByExample.NestedAngles.preconnectedSpace`,
  `TopologyByExample.NestedAngles.not_pathPreconnectedSpace`,
  `TopologyByExample.NestedAngles.not_locallyConnectedSpace`,
  `TopologyByExample.NestedAngles.not_weaklyLocallyCompactSpace`,
  `TopologyByExample.NestedAngles.not_totallyPathDisconnectedSpace`.

## Tags

nested angles, locally compact, locally connected, path connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Metric

namespace TopologyByExample

namespace NestedAngles

/-- The segment `S_{m + 1}` from `(0, 1)` to `(m + 1, 1 / (m + 2))`. -/
def segment (m : ℕ) : Set (ℝ × ℝ) :=
  {p | 0 ≤ p.1 ∧ p.1 ≤ (m : ℝ) + 1 ∧ p.2 = 1 - p.1 / ((m : ℝ) + 2)}

/-- The half-line `H_{m + 1}`: the points `(x, 1 / (m + 2))` with `x ≤ m + 1`. -/
def halfLine (m : ℕ) : Set (ℝ × ℝ) := {p | p.1 ≤ (m : ℝ) + 1 ∧ p.2 = 1 / ((m : ℝ) + 2)}

/-- The nested angles: the segments, the half-lines and the horizontal axis. -/
def nestedAngles : Set (ℝ × ℝ) := (⋃ m, segment m ∪ halfLine m) ∪ {p | p.2 = 0}

/-- The ordinates `0` and `1 / (m + 2)`, which are also the slopes (up to sign) of the segments
and of the ray `y = 1`. -/
noncomputable def heights : Set ℝ := insert 0 (range fun m : ℕ ↦ 1 / ((m : ℝ) + 2))

theorem tendsto_one_div_add_two :
    Tendsto (fun m : ℕ ↦ 1 / ((m : ℝ) + 2)) atTop (𝓝 0) := by
  have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
  refine this.congr fun n ↦ ?_
  simp only [Function.comp_apply, Nat.cast_add, Nat.cast_one]; ring

theorem isCompact_heights : IsCompact heights := tendsto_one_div_add_two.isCompact_insert_range

theorem countable_heights : heights.Countable := (countable_range _).insert 0

/-- The apex `(0, 1)` lies on every segment. -/
theorem apex_mem_segment (m : ℕ) : ((0, 1) : ℝ × ℝ) ∈ segment m :=
  ⟨le_rfl, by positivity, by simp⟩

/-- The apex lies in the space. -/
theorem apex_mem : ((0, 1) : ℝ × ℝ) ∈ nestedAngles :=
  Or.inl (mem_iUnion.2 ⟨0, Or.inl (apex_mem_segment 0)⟩)

/-- The inequality `x s + s ≤ 1` for the slope `s = 1 / (m + 2)` says `x ≤ m + 1`. -/
theorem mul_add_le_one_iff (m : ℕ) (x : ℝ) :
    x * (1 / ((m : ℝ) + 2)) + 1 / ((m : ℝ) + 2) ≤ 1 ↔ x ≤ (m : ℝ) + 1 := by
  have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
  rw [show x * (1 / ((m : ℝ) + 2)) + 1 / ((m : ℝ) + 2) = (x + 1) / ((m : ℝ) + 2) by ring,
    div_le_one hm]
  constructor <;> intro h <;> linarith

/-- The closed set made of the segments and the ray `y = 1`, `x ≥ 0`. -/
def segmentsAndRay : Set (ℝ × ℝ) :=
  {p | ∃ s ∈ heights, 0 ≤ p.1 ∧ p.2 = 1 - p.1 * s ∧ p.1 * s + s ≤ 1}

/-- The closed set made of the half-lines and the axis. -/
def halfLinesAndAxis : Set (ℝ × ℝ) := {p | p.2 ∈ heights ∧ p.1 * p.2 + p.2 ≤ 1}

theorem isClosed_segmentsAndRay : IsClosed segmentsAndRay := by
  have : CompactSpace heights := isCompact_iff_compactSpace.1 isCompact_heights
  set F : Set ((ℝ × ℝ) × heights) :=
    {q | 0 ≤ q.1.1 ∧ q.1.2 = 1 - q.1.1 * q.2 ∧ q.1.1 * q.2 + q.2 ≤ 1}
  have hs : Continuous fun q : (ℝ × ℝ) × heights ↦ (q.2 : ℝ) :=
    continuous_subtypeVal.comp continuous_snd
  have hx : Continuous fun q : (ℝ × ℝ) × heights ↦ q.1.1 := continuous_fst.comp continuous_fst
  have hy : Continuous fun q : (ℝ × ℝ) × heights ↦ q.1.2 := continuous_snd.comp continuous_fst
  have hF : IsClosed F :=
    (isClosed_le (continuous_const : Continuous fun _ : (ℝ × ℝ) × heights ↦ (0 : ℝ)) hx).inter
      ((isClosed_eq hy (continuous_const.sub (hx.mul hs))).inter
        (isClosed_le ((hx.mul hs).add hs) continuous_const))
  convert isClosedMap_fst_of_compactSpace F hF using 1
  ext p
  constructor
  · rintro ⟨s, hs, h⟩
    exact ⟨(p, ⟨s, hs⟩), h, rfl⟩
  · rintro ⟨⟨q, s⟩, h, rfl⟩
    exact ⟨s, s.property, h⟩

theorem isClosed_halfLinesAndAxis : IsClosed halfLinesAndAxis :=
  (isCompact_heights.isClosed.preimage continuous_snd).inter
    (isClosed_le ((continuous_fst.mul continuous_snd).add continuous_snd) continuous_const)

/-- The nested angles are the points of the two closed sets above that are not on the ray
`y = 1`, `x > 0`. -/
theorem nestedAngles_eq : nestedAngles =
    (segmentsAndRay ∪ halfLinesAndAxis) ∩ ({p | p.1 ≤ 0} ∪ {p | p.2 ≠ 1}) := by
  ext ⟨x, y⟩
  simp only [nestedAngles, segment, halfLine, segmentsAndRay, halfLinesAndAxis, heights,
    mem_union, mem_iUnion, mem_inter_iff, mem_ofPred_eq, mem_insert_iff, mem_range,
    exists_eq_or_imp, exists_exists_eq_and]
  constructor
  · rintro (⟨m, ⟨h0, h1, h2⟩ | ⟨h1, h2⟩⟩ | h)
    · have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
      refine ⟨Or.inl (Or.inr ⟨m, h0, by rw [h2]; ring, (mul_add_le_one_iff m x).2 h1⟩), ?_⟩
      · rcases h0.lt_or_eq with h0 | h0
        · right; rw [h2]; intro h; have := div_pos h0 hm; linarith
        · left; exact h0.symm.le
    · have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
      refine ⟨Or.inr ⟨Or.inr ⟨m, h2.symm⟩, ?_⟩, Or.inr ?_⟩
      · rw [h2]; exact (mul_add_le_one_iff m x).2 h1
      · rw [h2]; intro h
        rw [div_eq_one_iff_eq hm.ne'] at h
        linarith [m.cast_nonneg' (α := ℝ)]
    · exact ⟨Or.inr ⟨Or.inl h, by rw [h]; norm_num⟩, Or.inr (by rw [h]; norm_num)⟩
  · rintro ⟨(⟨⟨h0, h1, -⟩ | ⟨m, h0, h1, h2⟩⟩ | ⟨h1 | ⟨m, h1⟩, h2⟩), h3⟩
    · have hx : x = 0 := le_antisymm (h3.resolve_right (by simp [h1])) h0
      subst hx
      exact Or.inl ⟨0, Or.inl ⟨le_rfl, by positivity, by simp [h1]⟩⟩
    · exact Or.inl ⟨m, Or.inl ⟨h0, (mul_add_le_one_iff m x).1 h2, by rw [h1]; ring⟩⟩
    · exact Or.inr h1
    · rw [← h1] at h2
      exact Or.inl ⟨m, Or.inr ⟨(mul_add_le_one_iff m x).1 h2, h1.symm⟩⟩

/-- The nested angles form a `Gδ` subset of the plane. -/
theorem isGδ_nestedAngles : IsGδ nestedAngles := by
  rw [nestedAngles_eq]
  exact (isClosed_segmentsAndRay.union isClosed_halfLinesAndAxis).isGδ.inter
    ((isClosed_le continuous_fst continuous_const).isGδ.union
      (isOpen_ne_fun continuous_snd continuous_const).isGδ)

/-- Each segment is the image of an interval. -/
theorem segment_eq_image (m : ℕ) :
    segment m = (fun x : ℝ ↦ (x, 1 - x / ((m : ℝ) + 2))) '' Icc 0 ((m : ℝ) + 1) := by
  ext ⟨x, y⟩
  simp only [segment, mem_ofPred_eq, mem_image, mem_Icc, Prod.mk.injEq]
  constructor
  · rintro ⟨h0, h1, h2⟩; exact ⟨x, ⟨h0, h1⟩, rfl, h2.symm⟩
  · rintro ⟨t, ⟨h0, h1⟩, rfl, rfl⟩; exact ⟨h0, h1, rfl⟩

/-- Each segment is compact. -/
theorem isCompact_segment (m : ℕ) : IsCompact (segment m) :=
  segment_eq_image m ▸ isCompact_Icc.image (by fun_prop)

/-- Each segment is path connected. -/
theorem isPathConnected_segment (m : ℕ) : IsPathConnected (segment m) :=
  segment_eq_image m ▸ ((convex_Icc _ _).isPathConnected (nonempty_Icc.2 (by positivity))).image
    (by fun_prop)

/-- Each half-line is path connected. -/
theorem isPathConnected_halfLine (m : ℕ) : IsPathConnected (halfLine m) := by
  have h : halfLine m = Iic ((m : ℝ) + 1) ×ˢ {1 / ((m : ℝ) + 2)} := by
    ext p; simp [halfLine]
  rw [h]
  exact ((convex_Iic _).prod (convex_singleton _)).isPathConnected
    ⟨(0, _), show (0 : ℝ) ≤ (m : ℝ) + 1 by positivity, rfl⟩

/-- The corner `(m + 1, 1 / (m + 2))` where a segment meets its half-line. -/
theorem corner_mem (m : ℕ) :
    (((m : ℝ) + 1, 1 / ((m : ℝ) + 2)) : ℝ × ℝ) ∈ segment m ∩ halfLine m := by
  refine ⟨⟨by positivity, le_rfl, ?_⟩, le_rfl, rfl⟩
  field_simp; ring

/-- The angles: the union of the segments and the half-lines. -/
def angles : Set (ℝ × ℝ) := ⋃ m, segment m ∪ halfLine m

/-- The union of the angles is preconnected: each angle is, and they all contain `(0, 1)`. -/
theorem isPreconnected_angles : IsPreconnected angles :=
  isPreconnected_iUnion ⟨(0, 1), mem_iInter.2 fun m ↦ Or.inl (apex_mem_segment m)⟩ fun m ↦
    IsPreconnected.union _ (corner_mem m).1 (corner_mem m).2
      (isPathConnected_segment m).isConnected.isPreconnected
      (isPathConnected_halfLine m).isConnected.isPreconnected

/-- The axis lies in the closure of the half-lines. -/
theorem axis_subset_closure : {p : ℝ × ℝ | p.2 = 0} ⊆ closure angles := by
  rintro ⟨x, y⟩ (hy : y = 0)
  subst hy
  refine mem_closure_of_tendsto (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_two) ?_
  filter_upwards [eventually_ge_atTop ⌈x⌉₊] with m hm
  refine mem_iUnion.2 ⟨m, Or.inr ⟨?_, rfl⟩⟩
  have : x ≤ (m : ℝ) := (Nat.le_ceil x).trans (by exact_mod_cast hm)
  linarith

/-- The nested angles form a connected subset of the plane. -/
theorem isPreconnected_nestedAngles : IsPreconnected nestedAngles :=
  isPreconnected_angles.subset_closure subset_union_left
    (union_subset subset_closure axis_subset_closure)

/-- The region `y (x + 2) < 1`, which contains the axis and meets no segment. -/
def region : Set (ℝ × ℝ) := {p | p.2 * (p.1 + 2) < 1}

theorem isOpen_region : IsOpen region :=
  isOpen_lt (continuous_snd.mul (continuous_fst.add continuous_const)) continuous_const

/-- In the region `y (x + 2) < 1`, the ordinates of points of the space are `0` or `1 / (m + 2)`. -/
theorem snd_mem_heights {p : ℝ × ℝ} (hp : p ∈ nestedAngles) (hr : p ∈ region) :
    p.2 ∈ heights := by
  rcases hp with hp | hp
  · obtain ⟨m, ⟨h0, h1, h2⟩ | ⟨-, h2⟩⟩ := mem_iUnion.1 hp
    · exfalso
      have hm : (0 : ℝ) < (m : ℝ) + 2 := by positivity
      have hr' : p.2 * (p.1 + 2) < 1 := hr
      rw [h2] at hr'
      have key : (1 - p.1 / ((m : ℝ) + 2)) * (p.1 + 2) * ((m : ℝ) + 2) =
          ((m : ℝ) + 2 - p.1) * (p.1 + 2) := by field_simp
      have h3 : (1 - p.1 / ((m : ℝ) + 2)) * (p.1 + 2) * ((m : ℝ) + 2) < (m : ℝ) + 2 := by
        nlinarith
      rw [key] at h3
      nlinarith
    · exact h2 ▸ mem_insert_of_mem _ (mem_range_self m)
  · exact (hp : p.2 = 0) ▸ mem_insert _ _

/-- The axis lies in the region. -/
theorem mem_region_of_snd_eq_zero {p : ℝ × ℝ} (hp : p.2 = 0) : p ∈ region := by
  change p.2 * (p.1 + 2) < 1
  rw [hp]; norm_num

/-- A preconnected subset of the space inside the region has constant ordinate. -/
theorem snd_eq_of_isPreconnected {s : Set (ℝ × ℝ)} (hs : IsPreconnected s)
    (hsub : s ⊆ nestedAngles ∩ region) {p q : ℝ × ℝ} (hp : p ∈ s) (hq : q ∈ s) : p.2 = q.2 :=
  countable_heights.isTotallyDisconnected _
    (by rintro _ ⟨r, hr, rfl⟩; exact snd_mem_heights (hsub hr).1 (hsub hr).2)
    (hs.image _ continuous_snd.continuousOn) (mem_image_of_mem _ hp) (mem_image_of_mem _ hq)

end NestedAngles

open NestedAngles

/-- The nested angles: the subspace `NestedAngles.nestedAngles` of the plane. -/
abbrev NestedAngles : Type := NestedAngles.nestedAngles

namespace NestedAngles

/-- The apex `(0, 1)`. -/
def apex : NestedAngles := ⟨(0, 1), apex_mem⟩

/-- The origin, on the axis. -/
def origin : NestedAngles := ⟨(0, 0), Or.inr rfl⟩

/-- The space is nonempty. -/
instance : Nonempty NestedAngles := ⟨apex⟩

/-- The nested angles are completely metrizable: a `Gδ` subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace NestedAngles :=
  isGδ_nestedAngles.isCompletelyMetrizableSpace

/-- The nested angles are σ-compact: the union of the countably many compact segments and the
closed set of the half-lines and the axis. -/
theorem sigmaCompactSpace : SigmaCompactSpace NestedAngles := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1 ?_
  have hH : {p : ℝ × ℝ | p.2 ∈ heights ∧ p.1 * p.2 + p.2 ≤ 1} ⊆ nestedAngles := by
    intro p hp
    rw [nestedAngles_eq]
    refine ⟨Or.inr hp, Or.inr ?_⟩
    change p.2 ≠ 1
    rcases hp.1 with h | ⟨m, h⟩
    · rw [h]; norm_num
    · rw [← h]; intro h1
      rw [div_eq_one_iff_eq (by positivity)] at h1
      linarith [m.cast_nonneg' (α := ℝ)]
  have heq : nestedAngles = (⋃ m, segment m) ∪ halfLinesAndAxis := by
    refine Subset.antisymm ?_ (union_subset (iUnion_subset fun m ↦ ?_) hH)
    · intro p hp
      rw [nestedAngles_eq] at hp
      rcases hp with ⟨hp | hp, h3⟩
      · obtain ⟨s, hs, h0, h1, h2⟩ := hp
        rcases hs with rfl | ⟨m, rfl⟩
        · have hx : p.1 = 0 := le_antisymm (h3.resolve_right (by simp [h1])) h0
          left
          exact mem_iUnion.2 ⟨0, ⟨h0, by rw [hx]; positivity, by rw [h1, hx]; simp⟩⟩
        · left
          exact mem_iUnion.2 ⟨m, h0, (mul_add_le_one_iff m _).1 h2, by rw [h1]; ring⟩
      · exact Or.inr hp
    · exact fun p hp ↦ Or.inl (mem_iUnion.2 ⟨m, Or.inl hp⟩)
  rw [heq, ← sUnion_pair]
  refine isSigmaCompact_sUnion _ ((countable_singleton _).insert _) ?_
  rintro ⟨s, rfl | rfl⟩
  · exact isSigmaCompact_iUnion_of_isCompact _ isCompact_segment
  · exact isSigmaCompact_univ.of_isClosed_subset isClosed_halfLinesAndAxis (subset_univ _)

/-- The nested angles are connected. -/
theorem preconnectedSpace : PreconnectedSpace NestedAngles :=
  Subtype.preconnectedSpace isPreconnected_nestedAngles

/-- No path joins the origin to the apex. Along a path starting at the origin, the set of times at
which it lies on the axis is closed, and also open, since near such a time the path stays in the
region `y (x + 2) < 1`, where a connected set has constant ordinate. -/
theorem not_joined_origin_apex : ¬Joined origin apex := by
  rintro ⟨γ⟩
  set g : ℝ → ℝ × ℝ := fun t ↦ (γ.extend t : ℝ × ℝ) with hg_def
  have hg : Continuous g := continuous_subtypeVal.comp γ.continuous_extend
  have hmem : ∀ t, g t ∈ nestedAngles := fun t ↦ (γ.extend t).property
  have hclosed : IsClosed {t | (g t).2 = 0} := isClosed_eq (continuous_snd.comp hg) continuous_const
  have hopen : IsOpen {t | (g t).2 = 0} := by
    rw [Metric.isOpen_iff]
    intro t (ht : (g t).2 = 0)
    have hU : g ⁻¹' region ∈ 𝓝 t :=
      hg.continuousAt.preimage_mem_nhds (isOpen_region.mem_nhds (mem_region_of_snd_eq_zero ht))
    obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
    refine ⟨ε, hε, fun s hs ↦ ?_⟩
    have := snd_eq_of_isPreconnected
      ((Real.ball_eq_Ioo t ε ▸ isPreconnected_Ioo).image g hg.continuousOn)
      (by rintro _ ⟨r, hr, rfl⟩; exact ⟨hmem r, hball hr⟩)
      (mem_image_of_mem g hs) (mem_image_of_mem g (Metric.mem_ball_self hε))
    exact this.trans ht
  have hzero : g 0 = (0, 0) := by simp only [hg_def, Path.extend_zero]; rfl
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, by simp [hzero]⟩
  have h1 : (1 : ℝ) ∈ {t | (g t).2 = 0} := huniv.symm ▸ mem_univ _
  have hone : g 1 = (0, 1) := by simp only [hg_def, Path.extend_one]; rfl
  simp [hone] at h1

/-- The nested angles are not path connected. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace NestedAngles := fun h ↦
  not_joined_origin_apex (h.joined origin apex)

/-- The nested angles are not locally connected, at the origin: a connected neighbourhood of the
origin inside the region `y (x + 2) < 1` would lie on the axis, but contains points
`(0, 1 / (m + 2))` of the half-lines. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace NestedAngles := by
  intro h
  have hU : {p : NestedAngles | (p : ℝ × ℝ) ∈ region} ∈ 𝓝 origin :=
    (isOpen_region.preimage continuous_subtypeVal).mem_nhds (mem_region_of_snd_eq_zero rfl)
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h origin _ hU
  have hpt : ∀ m : ℕ, ((0 : ℝ), 1 / ((m : ℝ) + 2)) ∈ nestedAngles := fun m ↦
    Or.inl (mem_iUnion.2 ⟨m, Or.inr ⟨by positivity, rfl⟩⟩)
  have hq : Tendsto (fun m : ℕ ↦ (⟨_, hpt m⟩ : NestedAngles)) atTop (𝓝 origin) :=
    tendsto_subtype_rng.2 (tendsto_const_nhds.prodMk_nhds tendsto_one_div_add_two)
  obtain ⟨m, hm⟩ := (hq.eventually hV).exists
  have := snd_eq_of_isPreconnected (hVc.image _ continuous_subtypeVal.continuousOn)
    (by rintro _ ⟨p, hp, rfl⟩; exact ⟨p.property, hVU hp⟩)
    (mem_image_of_mem _ hm) (mem_image_of_mem _ (mem_of_mem_nhds hV))
  simp only [origin] at this
  exact (by positivity : (1 : ℝ) / ((m : ℝ) + 2) ≠ 0) this

/-- The apex `(0, 1)` has no compact neighbourhood in the plane's subspace: such a neighbourhood
would contain the points `(x, 1 - x / (m + 2))` for some small `x > 0` and all `m`, and, being
closed in the plane, also their limit `(x, 1)`, which is not in the space. -/
theorem not_isCompact_of_mem_nhds_apex {K : Set NestedAngles} (hKn : K ∈ 𝓝 apex) :
    ¬IsCompact K := by
  intro hK
  obtain ⟨u, hu, huK⟩ := (mem_nhds_subtype _ _ _).1 hKn
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hu
  set x : ℝ := min (ε / 2) 1 with hx
  have hx0 : 0 < x := lt_min (half_pos hε) one_pos
  have hxε : x < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hx1 : x ≤ 1 := min_le_right _ _
  have hK' : IsClosed (((↑) : NestedAngles → ℝ × ℝ) '' K) :=
    (hK.image continuous_subtypeVal).isClosed
  have hpt : ∀ m : ℕ, (x, 1 - x / ((m : ℝ) + 2)) ∈ nestedAngles := fun m ↦
    Or.inl (mem_iUnion.2 ⟨m, Or.inl ⟨hx0.le, by linarith [m.cast_nonneg' (α := ℝ)], rfl⟩⟩)
  have hin : ∀ m : ℕ, (x, 1 - x / ((m : ℝ) + 2)) ∈ ((↑) : NestedAngles → ℝ × ℝ) '' K := by
    intro m
    refine ⟨⟨_, hpt m⟩, huK (hball ?_), rfl⟩
    have hm : (2 : ℝ) ≤ (m : ℝ) + 2 := by linarith [m.cast_nonneg' (α := ℝ)]
    have h1 : 0 < x / ((m : ℝ) + 2) := by positivity
    have h2 : x / ((m : ℝ) + 2) ≤ x := div_le_self hx0.le (by linarith)
    simp only [apex, mem_ball, Prod.dist_eq, Real.dist_eq, sub_zero]
    rw [abs_of_pos hx0, show 1 - x / ((m : ℝ) + 2) - 1 = -(x / ((m : ℝ) + 2)) by ring, abs_neg,
      abs_of_pos h1]
    exact max_lt hxε (h2.trans_lt hxε)
  have hlim : Tendsto (fun m : ℕ ↦ (x, 1 - x / ((m : ℝ) + 2))) atTop (𝓝 (x, 1)) := by
    refine tendsto_const_nhds.prodMk_nhds ?_
    have := (tendsto_one_div_add_two.const_mul x).const_sub 1
    simp only [mul_zero, sub_zero] at this
    refine this.congr fun m ↦ ?_
    ring
  obtain ⟨p, -, hp⟩ := hK'.mem_of_tendsto hlim (Eventually.of_forall hin)
  have hpb := p.property
  rw [hp, nestedAngles_eq] at hpb
  exact hpb.2.elim (fun (h : x ≤ 0) ↦ by linarith) fun h ↦ h rfl

/-- The nested angles are not weakly locally compact: the apex has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace NestedAngles := fun h ↦
  let ⟨_, hK, hKn⟩ := h.exists_compact_mem_nhds apex
  not_isCompact_of_mem_nhds_apex hKn hK

/-- The nested angles are not totally path disconnected: the first segment joins the apex to the
corner `(1, 1 / 2)`. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace NestedAngles := by
  intro h
  have hc : (((0 : ℕ) : ℝ) + 1, 1 / (((0 : ℕ) : ℝ) + 2)) ∈ nestedAngles :=
    Or.inl (mem_iUnion.2 ⟨0, Or.inl (corner_mem 0).1⟩)
  have hj : Joined apex ⟨_, hc⟩ :=
    (((isPathConnected_segment 0).joinedIn _ (apex_mem_segment 0) _ (corner_mem 0).1).mono
      fun p hp ↦ Or.inl (mem_iUnion.2 ⟨0, Or.inl hp⟩)).joined_subtype
  have := congrArg (fun p : NestedAngles ↦ (p : ℝ × ℝ).1) (h.eq_of_joined _ _ hj)
  norm_num [apex] at this

end NestedAngles

end TopologyByExample

end

end _Consolidated_011

-- Source: TopologyByExample.Spaces.NestedRectangles
section _Consolidated_012

/-!
# Nested rectangles

For `k ≥ 1` let `Rₖ` be the boundary of the rectangle centred at the origin of width
`2k / (k + 1)` and height `2k`: the points `(x, y)` of the plane with `|x| = k / (k + 1)` and
`|y| ≤ k`, or with `|y| = k` and `|x| ≤ k / (k + 1)`. The *nested rectangles* space is the union of
the rectangles `Rₖ` with the two lines `x = 1` and `x = -1`, with the subspace topology of the
plane. In this file the rectangles are indexed from `0`: `rect n` is `R_{n + 1}`.

The vertical sides of the rectangles accumulate only on the two lines, and the horizontal sides
escape to infinity, so the space is a closed subset of the plane. Hence it is completely
metrizable, σ-compact and locally compact. It is not compact, being unbounded, and not connected:
the first rectangle is open and closed in it. It is not locally connected at `(1, 0)`: near that
point the abscissae of its points lie in the countable set of the numbers `1` and
`(n + 1) / (n + 2)`, so a connected neighbourhood of `(1, 0)` would lie on the line `x = 1`, but
the vertical sides `x = (n + 1) / (n + 2)` come arbitrarily close.

## Main definitions

* `TopologyByExample.NestedRectangles.nestedRectangles`, `TopologyByExample.NestedRectangles`:
  the space.

## Main statements

* `TopologyByExample.NestedRectangles.isClosed_nestedRectangles`: the space is a closed subset of
  the plane.
* `TopologyByExample.NestedRectangles.isCompletelyMetrizableSpace`,
  `TopologyByExample.NestedRectangles.sigmaCompactSpace`,
  `TopologyByExample.NestedRectangles.weaklyLocallyCompactSpace`,
  `TopologyByExample.NestedRectangles.not_compactSpace`,
  `TopologyByExample.NestedRectangles.not_preconnectedSpace`,
  `TopologyByExample.NestedRectangles.not_locallyConnectedSpace`,
  `TopologyByExample.NestedRectangles.not_totallyPathDisconnectedSpace`.

## Tags

nested rectangles, locally connected, closed subset of the plane

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

namespace NestedRectangles

/-- The half-width `(n + 1) / (n + 2)` of the `n`-th rectangle (the rectangle `R_{n + 1}`). -/
noncomputable def halfWidth (n : ℕ) : ℝ := ((n : ℝ) + 1) / ((n : ℝ) + 2)

/-- The boundary of the `n`-th rectangle, `R_{n + 1}`: half-width `(n + 1) / (n + 2)`, half-height
`n + 1`. -/
noncomputable def rect (n : ℕ) : Set (ℝ × ℝ) :=
  {p | (|p.1| = halfWidth n ∧ |p.2| ≤ (n : ℝ) + 1) ∨ (|p.2| = (n : ℝ) + 1 ∧ |p.1| ≤ halfWidth n)}

/-- The nested rectangles: the lines `x = ±1` together with all the rectangles. -/
noncomputable def nestedRectangles : Set (ℝ × ℝ) := {p | |p.1| = 1} ∪ ⋃ n, rect n

theorem halfWidth_pos (n : ℕ) : 0 < halfWidth n := by unfold halfWidth; positivity

theorem halfWidth_lt_one (n : ℕ) : halfWidth n < 1 := by
  unfold halfWidth; rw [div_lt_one (by positivity)]; linarith

theorem one_sub_halfWidth (n : ℕ) : 1 - halfWidth n = 1 / ((n : ℝ) + 2) := by
  unfold halfWidth; field_simp; ring

/-- The half-widths, `n ≥ 1`, are at least `2 / 3`. -/
theorem two_thirds_le_halfWidth {n : ℕ} (hn : n ≠ 0) : 2 / 3 ≤ halfWidth n := by
  have : (1 : ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hn
  unfold halfWidth; rw [div_le_div_iff₀ (by norm_num) (by positivity)]; linarith

theorem halfWidth_zero : halfWidth 0 = 1 / 2 := by norm_num [halfWidth]

/-- The half-widths converge to `1`. -/
theorem tendsto_halfWidth : Tendsto halfWidth atTop (𝓝 1) := by
  have h : halfWidth = fun n : ℕ ↦ 1 - 1 / ((n : ℝ) + 2) := by
    ext n; rw [← one_sub_halfWidth]; ring
  rw [h]
  have h2 : Tendsto (fun n : ℕ ↦ 1 / ((n : ℝ) + 2)) atTop (𝓝 0) := by
    have := (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)).comp (tendsto_add_atTop_nat 1)
    refine this.congr fun n ↦ ?_
    simp only [Function.comp_apply, Nat.cast_add, Nat.cast_one]; ring
  simpa using h2.const_sub 1

/-- The possible absolute values of abscissae of points on vertical sides or lines. -/
noncomputable def widths : Set ℝ := insert 1 (range halfWidth)

theorem isClosed_widths : IsClosed widths := tendsto_halfWidth.isCompact_insert_range.isClosed

theorem countable_widths : widths.Countable := (countable_range _).insert 1

theorem isClosed_range_succ : IsClosed (range fun n : ℕ ↦ (n : ℝ) + 1) := by
  have h : (range fun n : ℕ ↦ (n : ℝ) + 1) = (fun x : ℝ ↦ x + 1) '' range ((↑) : ℕ → ℝ) := by
    rw [← range_comp]; rfl
  rw [h]
  exact (Homeomorph.addRight (1 : ℝ)).isClosedMap _ Nat.isClosedEmbedding_coe_real.isClosed_range

/-- The nested rectangles as the union of the "vertical" part (the lines and the vertical sides)
and the "horizontal" part (the horizontal sides), each described by closed conditions. -/
theorem nestedRectangles_eq : nestedRectangles =
    {p : ℝ × ℝ | |p.1| ∈ widths ∧ |p.2| * (1 - |p.1|) ≤ |p.1|} ∪
    {p : ℝ × ℝ | |p.2| ∈ range (fun n : ℕ ↦ (n : ℝ) + 1) ∧ |p.1| * (|p.2| + 1) ≤ |p.2|} := by
  ext p
  simp only [nestedRectangles, rect, widths, mem_union, mem_ofPred_eq, mem_iUnion, mem_insert_iff,
    mem_range]
  constructor
  · rintro (h | ⟨n, ⟨h1, h2⟩ | ⟨h1, h2⟩⟩)
    · exact Or.inl ⟨Or.inl h, by rw [h]; simp⟩
    · refine Or.inl ⟨Or.inr ⟨n, h1.symm⟩, ?_⟩
      rw [h1, one_sub_halfWidth]
      have : |p.2| * (1 / ((n : ℝ) + 2)) ≤ ((n : ℝ) + 1) * (1 / ((n : ℝ) + 2)) :=
        mul_le_mul_of_nonneg_right h2 (by positivity)
      simpa [halfWidth, div_eq_mul_one_div ((n : ℝ) + 1)] using this
    · refine Or.inr ⟨⟨n, h1.symm⟩, ?_⟩
      rw [h1]
      have h3 : |p.1| * ((n : ℝ) + 2) ≤ halfWidth n * ((n : ℝ) + 2) :=
        mul_le_mul_of_nonneg_right h2 (by positivity)
      have h4 : halfWidth n * ((n : ℝ) + 2) = (n : ℝ) + 1 := by
        unfold halfWidth; field_simp
      linarith
  · rintro (⟨h1 | ⟨n, hn⟩, h2⟩ | ⟨⟨n, hn⟩, h2⟩)
    · exact Or.inl h1
    · refine Or.inr ⟨n, Or.inl ⟨hn.symm, ?_⟩⟩
      rw [← hn, one_sub_halfWidth] at h2
      have h3 : |p.2| * (1 / ((n : ℝ) + 2)) * ((n : ℝ) + 2) ≤
          halfWidth n * ((n : ℝ) + 2) := mul_le_mul_of_nonneg_right h2 (by positivity)
      have h4 : halfWidth n * ((n : ℝ) + 2) = (n : ℝ) + 1 := by
        unfold halfWidth; field_simp
      have h5 : |p.2| * (1 / ((n : ℝ) + 2)) * ((n : ℝ) + 2) = |p.2| := by field_simp
      linarith
    · refine Or.inr ⟨n, Or.inr ⟨hn.symm, ?_⟩⟩
      rw [← hn] at h2
      unfold halfWidth
      rw [le_div_iff₀ (by positivity)]
      linarith

/-- The nested rectangles form a closed subset of the plane. -/
theorem isClosed_nestedRectangles : IsClosed nestedRectangles := by
  rw [nestedRectangles_eq]
  have ha1 : Continuous fun p : ℝ × ℝ ↦ |p.1| := continuous_fst.abs
  have ha2 : Continuous fun p : ℝ × ℝ ↦ |p.2| := continuous_snd.abs
  refine IsClosed.union ?_ ?_
  · exact (isClosed_widths.preimage ha1).inter
      (isClosed_le (ha2.mul (continuous_const.sub ha1)) ha1)
  · exact (isClosed_range_succ.preimage ha2).inter
      (isClosed_le (ha1.mul (ha2.add continuous_const)) ha2)

end NestedRectangles

open NestedRectangles

/-- The nested rectangles: the subspace `NestedRectangles.nestedRectangles` of the plane. -/
abbrev NestedRectangles : Type := NestedRectangles.nestedRectangles

namespace NestedRectangles

/-- The point `(x, 0)` for `|x| = 1` or `|x|` a half-width. -/
theorem mk_mem_of_abs_mem {x : ℝ} (hx : |x| = 1) : ((x, 0) : ℝ × ℝ) ∈ nestedRectangles :=
  Or.inl hx

/-- The point `(halfWidth n, 0)` on the right side of the `n`-th rectangle. -/
theorem side_mem (n : ℕ) : ((halfWidth n, 0) : ℝ × ℝ) ∈ nestedRectangles :=
  Or.inr (mem_iUnion.2 ⟨n, Or.inl ⟨abs_of_pos (halfWidth_pos n), by rw [abs_zero]; positivity⟩⟩)

/-- The point `(1, 0)` of the space. -/
def one : NestedRectangles := ⟨(1, 0), Or.inl (by simp)⟩

/-- The space is nonempty. -/
instance : Nonempty NestedRectangles := ⟨one⟩

/-- The nested rectangles are completely metrizable: a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace NestedRectangles :=
  isClosed_nestedRectangles.isCompletelyMetrizableSpace

/-- The nested rectangles are σ-compact: a closed subset of the plane. -/
theorem sigmaCompactSpace : SigmaCompactSpace NestedRectangles :=
  isClosed_nestedRectangles.sigmaCompactSpace

/-- The nested rectangles are weakly locally compact: a closed subset of the plane is locally
compact. -/
theorem weaklyLocallyCompactSpace : WeaklyLocallyCompactSpace NestedRectangles :=
  have := isClosed_nestedRectangles.locallyCompactSpace
  inferInstance

/-- The nested rectangles are not compact: they contain the points `(0, n + 1)`. -/
theorem not_compactSpace : ¬CompactSpace NestedRectangles := by
  intro h
  have hK : IsCompact nestedRectangles := isCompact_iff_compactSpace.2 h
  obtain ⟨b, hb⟩ := (hK.image continuous_snd).bddAbove
  obtain ⟨n, hn⟩ := exists_nat_gt b
  have hmem : ((0, (n : ℝ) + 1) : ℝ × ℝ) ∈ nestedRectangles :=
    Or.inr (mem_iUnion.2 ⟨n, Or.inr ⟨by rw [abs_of_pos (by positivity)],
      by rw [abs_zero]; exact (halfWidth_pos n).le⟩⟩)
  have := hb (mem_image_of_mem _ hmem)
  simp only at this
  linarith

/-- In the nested rectangles, the first rectangle is the set of points with `|x| < 2 / 3` and
`|y| < 2`, and also the set of points with `|x| ≤ 1 / 2` and `|y| ≤ 1`. -/
theorem abs_le_of_abs_lt {p : ℝ × ℝ} (hp : p ∈ nestedRectangles) (h1 : |p.1| < 2 / 3)
    (h2 : |p.2| < 2) : |p.1| ≤ 1 / 2 ∧ |p.2| ≤ 1 := by
  rcases hp with hp | hp
  · simp only [mem_ofPred_eq] at hp; linarith
  obtain ⟨n, hn⟩ := mem_iUnion.1 hp
  have hn0 : n = 0 := by
    by_contra hne
    rcases hn with ⟨h3, -⟩ | ⟨h3, -⟩
    · linarith [two_thirds_le_halfWidth hne]
    · have : (1 : ℝ) ≤ n := by exact_mod_cast Nat.one_le_iff_ne_zero.2 hne
      linarith
  subst hn0
  rcases hn with ⟨h3, h4⟩ | ⟨h3, h4⟩
  · rw [halfWidth_zero] at h3; simp only [CharP.cast_eq_zero, zero_add] at h4
    exact ⟨h3.le, h4⟩
  · rw [halfWidth_zero] at h4; simp only [CharP.cast_eq_zero, zero_add] at h3
    exact ⟨h4, h3.le⟩

/-- The nested rectangles are not connected: the first rectangle is open and closed. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace NestedRectangles := by
  intro h
  let s : Set NestedRectangles := {p | |(p : ℝ × ℝ).1| < 2 / 3 ∧ |(p : ℝ × ℝ).2| < 2}
  have hs : s = {p : NestedRectangles | |(p : ℝ × ℝ).1| ≤ 1 / 2 ∧ |(p : ℝ × ℝ).2| ≤ 1} := by
    ext ⟨p, hp⟩
    constructor
    · rintro ⟨h1, h2⟩; exact abs_le_of_abs_lt hp h1 h2
    · rintro ⟨h1, h2⟩; exact ⟨by linarith, by linarith⟩
  have ha1 : Continuous fun p : NestedRectangles ↦ |(p : ℝ × ℝ).1| :=
    (continuous_fst.comp continuous_subtypeVal).abs
  have ha2 : Continuous fun p : NestedRectangles ↦ |(p : ℝ × ℝ).2| :=
    (continuous_snd.comp continuous_subtypeVal).abs
  have hopen : IsOpen s :=
    (isOpen_lt ha1 continuous_const).inter (isOpen_lt ha2 continuous_const)
  have hclosed : IsClosed s := by
    rw [hs]; exact (isClosed_le ha1 continuous_const).inter (isClosed_le ha2 continuous_const)
  rcases isClopen_iff.1 ⟨hclosed, hopen⟩ with he | hu
  · have hmem : (⟨(halfWidth 0, 0), side_mem 0⟩ : NestedRectangles) ∈ s := by
      simp only [s, mem_ofPred_eq, halfWidth_zero, abs_zero]; norm_num
    rw [he] at hmem; exact hmem
  · have hmem : one ∈ s := hu ▸ mem_univ _
    simp only [s, one, mem_ofPred_eq, abs_one] at hmem
    norm_num at hmem

/-- The nested rectangles are not locally connected, at `(1, 0)`. Near that point the abscissae of
the points of the space lie in the countable set of the numbers `1` and `(n + 1) / (n + 2)`, so a
connected neighbourhood would lie on the line `x = 1`; but the points `((n + 1) / (n + 2), 0)`
converge to `(1, 0)`. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace NestedRectangles := by
  intro h
  set U : Set NestedRectangles := {p | 3 / 4 < (p : ℝ × ℝ).1 ∧ |(p : ℝ × ℝ).2| < 1 / 2}
  have hU : U ∈ 𝓝 one :=
    ((isOpen_lt continuous_const (continuous_fst.comp continuous_subtypeVal)).inter
      (isOpen_lt (continuous_snd.comp continuous_subtypeVal).abs continuous_const)).mem_nhds
      (by norm_num [U, one])
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 h one U hU
  -- the abscissae of points of `U` lie in `widths`
  have hw : ∀ p ∈ U, (p : ℝ × ℝ).1 ∈ widths := by
    rintro ⟨p, hp⟩ ⟨h1, h2⟩
    simp only at h1 h2 ⊢
    have hpos : 0 < p.1 := by linarith
    rcases hp with hp | hp
    · simp only [mem_ofPred_eq, abs_of_pos hpos] at hp
      exact hp ▸ mem_insert _ _
    obtain ⟨n, hn⟩ := mem_iUnion.1 hp
    rcases hn with ⟨h3, -⟩ | ⟨h3, -⟩
    · rw [abs_of_pos hpos] at h3; exact h3 ▸ mem_insert_of_mem _ (mem_range_self n)
    · have : (1 : ℝ) ≤ (n : ℝ) + 1 := by linarith [n.cast_nonneg' (α := ℝ)]
      linarith
  have hconst : ∀ p ∈ V, (p : ℝ × ℝ).1 = 1 := by
    intro p hp
    have himg : (fun q : NestedRectangles ↦ (q : ℝ × ℝ).1) '' V ⊆ widths := by
      rintro _ ⟨q, hq, rfl⟩; exact hw q (hVU hq)
    exact countable_widths.isTotallyDisconnected _ himg
      (hVc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn)
      (mem_image_of_mem _ hp) (mem_image_of_mem _ (mem_of_mem_nhds hV))
  have hq : Tendsto (fun n : ℕ ↦ (⟨_, side_mem n⟩ : NestedRectangles)) atTop (𝓝 one) :=
    tendsto_subtype_rng.2 (tendsto_halfWidth.prodMk_nhds tendsto_const_nhds)
  obtain ⟨n, hn⟩ := (hq.eventually hV).exists
  exact (halfWidth_lt_one n).ne (hconst _ hn)

/-- The nested rectangles are not totally path disconnected: the line `x = 1` contains distinct
points joined by a path. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace NestedRectangles := by
  intro h
  have hS : IsPathConnected (({1} : Set ℝ) ×ˢ (univ : Set ℝ)) :=
    ((convex_singleton (1 : ℝ)).prod convex_univ).isPathConnected
      ⟨(1, 0), rfl, mem_univ _⟩
  have hsub : ({1} : Set ℝ) ×ˢ (univ : Set ℝ) ⊆ nestedRectangles := by
    rintro p ⟨hp, -⟩
    exact Or.inl (show |p.1| = 1 by rw [mem_singleton_iff.1 hp, abs_one])
  have hj := ((hS.joinedIn (1, 0) ⟨rfl, mem_univ _⟩ (1, 1) ⟨rfl, mem_univ _⟩).mono
    hsub).joined_subtype
  have := congrArg (fun p : NestedRectangles ↦ (p : ℝ × ℝ).2) (h.eq_of_joined _ _ hj)
  norm_num at this

end NestedRectangles

end TopologyByExample

end

end _Consolidated_012
