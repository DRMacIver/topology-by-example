/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

import Mathlib.Algebra.Polynomial.Degree.SmallDegree
import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Convex.PathConnected
import Mathlib.Analysis.Normed.Field.Basic
import Mathlib.Analysis.Normed.Group.Continuity
public import Mathlib.Analysis.Normed.Module.Convex
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.NumberTheory.Real.Irrational
import Mathlib.Order.Interval.Set.Infinite
public import Mathlib.Tactic.NormNum
import Mathlib.Topology.Algebra.Module.LocallyConvex
public import Mathlib.Topology.Algebra.Order.Archimedean
public import Mathlib.Topology.Bases
public import Mathlib.Topology.Compactness.Lindelof
public import Mathlib.Topology.Connected.LocallyConnected
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.DiscreteSubset
public import Mathlib.Topology.EMetricSpace.Lipschitz
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Metrizable.CompletelyMetrizable
import Mathlib.Topology.Sequences
public import TopologyByExample.Spaces.SetTheoretic.Bundle01
public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.CompactHausdorffProperties
public import TopologyByExample.Theorems.Connectedness
public import TopologyByExample.Theorems.CountableDispersionSet
public import TopologyByExample.Theorems.DomainTheoryProperties
public import TopologyByExample.Theorems.General.Bundle01
public import TopologyByExample.Theorems.General.Bundle03
public import TopologyByExample.Theorems.General.Bundle04
public import TopologyByExample.Theorems.GridProperties
public import TopologyByExample.Theorems.HomeomorphInvariance
public import TopologyByExample.Theorems.MetricAndDimension.Bundle01
public import TopologyByExample.Theorems.Polish.Bundle01
public import TopologyByExample.Theorems.Submetrizable

/-!
# `TopologyByExample.Spaces.RealAndMetric.Bundle04`

Consolidated from 10 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: TopologyByExample.Spaces.DiscreteReals
section _Consolidated_001

/-!
# The real numbers with the discrete topology are not Lindelöf

`WithDiscreteTopology ℝ` is a copy of `ℝ` carrying the discrete topology. It is uncountable
(`TopologyByExample.DiscreteReals.not_countable`). A discrete Lindelöf space is countable, so this
space is not Lindelöf.

Its metrizability is found by instance search (every discrete space is metrizable).

The space is not connected (`TopologyByExample.DiscreteReals.not_preconnectedSpace`): it is
nontrivial and totally disconnected.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.DiscreteReals

/-- The real numbers with the discrete topology are uncountable. -/
theorem not_countable : ¬Countable (WithDiscreteTopology ℝ) := fun _ ↦ by
  have : Countable ℝ := Function.Injective.countable (f := WithTopology.toTopology ⊥)
    fun _ _ h ↦ by cases h; rfl
  exact Cardinal.not_countable_real (Set.countable_univ_iff.2 this)

/-- The real numbers with the discrete topology do not form a Lindelöf space. -/
theorem not_lindelofSpace : ¬LindelofSpace (WithDiscreteTopology ℝ) := fun _ ↦
  not_countable countable_of_Lindelof_of_discrete

/-- The discrete space `ℝ` is not connected. -/
theorem not_preconnectedSpace : ¬PreconnectedSpace (WithDiscreteTopology ℝ) :=
  not_preconnectedSpace_of_nontrivial

end TopologyByExample.DiscreteReals

end

end _Consolidated_001

-- Source: TopologyByExample.Spaces.EverywhereDoubledLine
section _Consolidated_002

/-!
# The everywhere doubled line

The everywhere doubled line is `ℝ × {0, 1}`, a lower line `A = ℝ × {0}` and an upper line
`B = ℝ × {1}`, in which a basic neighbourhood of a point `(x, i)` is `(x, i)` together with the
points `(t, 0)` of the lower line with `0 < |t - x| < ε`. Every point is a twin of the point above
or below it.

We take the topology to be the final topology of the *charts*: for each point `q` with first
coordinate `x`, the map `chart q : ℝ → EverywhereDoubledLine` sending `x` to `q` and `t ≠ x` to
`(t, 0)`. Each chart is an open embedding.

It is T₁, separable, first countable, path connected, locally path connected, locally compact and
a Baire space; the upper line is a closed discrete set of cardinality `𝔠`; it is not pseudocompact,
not locally relatively compact and not semiregular.

## Main statements

* `TopologyByExample.EverywhereDoubledLine.isOpenEmbedding_chart`: each chart is an open
  embedding.
* `TopologyByExample.EverywhereDoubledLine.t1Space`, `.separableSpace`, `.firstCountableTopology`,
  `.pathPreconnectedSpace`, `.locallyPathConnectedSpace`, `.locallyCompactSpace`, `.baireSpace`,
  `.exists_closed_discrete_continuum_le`, `.not_pseudocompactSpace`,
  `.not_locallyRelativelyCompactSpace`, `.not_semiregularSpace`: its values and facts.

## Tags

everywhere doubled line, non-Hausdorff manifold

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A set lying between an open set `V` and `V` minus finitely many points is open, in a T₁
space. -/
theorem isOpen_of_subset_of_finite_diff {X : Type*} [TopologicalSpace X] [T1Space X]
    {V W : Set X} (hV : IsOpen V) (hWV : W ⊆ V) (hfin : (V \ W).Finite) : IsOpen W := by
  have : W = V \ (V \ W) := by
    rw [sdiff_sdiff_right_self]
    exact (inter_eq_right.2 hWV).symm
  rw [this]
  exact hV.sdiff hfin.isClosed

/-- The *everywhere doubled line*: `ℝ × {0, 1}`, in which every point `(x, i)` has as basic
neighbourhoods itself together with the points `(t, 0)` with `0 < |t - x| < ε`. -/
def EverywhereDoubledLine : Type :=
  ℝ × Bool

namespace EverywhereDoubledLine

/-- The identification of the everywhere doubled line with `ℝ × Bool`. -/
def toProd : EverywhereDoubledLine ≃ ℝ × Bool :=
  Equiv.refl _

/-- The point `(x, i)`; `i = false` is the lower line, `i = true` the upper one. -/
def pt (x : ℝ) (i : Bool) : EverywhereDoubledLine :=
  toProd.symm (x, i)

/-- The everywhere doubled line is nonempty. -/
instance : Nonempty EverywhereDoubledLine :=
  ⟨pt 0 false⟩

/-- The coordinate of a point. -/
def coord (q : EverywhereDoubledLine) : ℝ :=
  (toProd q).1

@[simp] theorem coord_pt (x : ℝ) (i : Bool) : coord (pt x i) = x := rfl

theorem pt_coord (q : EverywhereDoubledLine) : pt (coord q) (toProd q).2 = q := rfl

theorem pt_injective {x y : ℝ} {i j : Bool} : pt x i = pt y j ↔ x = y ∧ i = j := by
  simp [pt, Prod.ext_iff]

/-- The chart through `q`: it sends the coordinate of `q` to `q` and every other `t` to the point
`(t, 0)` of the lower line. -/
noncomputable def chart (q : EverywhereDoubledLine) (t : ℝ) : EverywhereDoubledLine :=
  open Classical in if t = coord q then q else pt t false

@[simp] theorem chart_coord (q : EverywhereDoubledLine) : chart q (coord q) = q := by
  simp [chart]

theorem chart_of_ne {q : EverywhereDoubledLine} {t : ℝ} (h : t ≠ coord q) :
    chart q t = pt t false := by
  simp [chart, h]

@[simp] theorem coord_chart (q : EverywhereDoubledLine) (t : ℝ) : coord (chart q t) = t := by
  by_cases h : t = coord q
  · rw [h, chart_coord]
  · rw [chart_of_ne h, coord_pt]

theorem chart_injective (q : EverywhereDoubledLine) : Function.Injective (chart q) :=
  fun s t h ↦ by simpa using congrArg coord h

/-- The lower line, the chart through any of its points. -/
theorem chart_pt_false (x t : ℝ) : chart (pt x false) t = pt t false := by
  by_cases h : t = x
  · subst h
    exact chart_coord _
  · exact chart_of_ne h

/-- The topology of the everywhere doubled line: the finest making every chart continuous. -/
noncomputable instance : TopologicalSpace EverywhereDoubledLine :=
  ⨆ q : EverywhereDoubledLine, coinduced (chart q) inferInstance

theorem isOpen_iff {s : Set EverywhereDoubledLine} :
    IsOpen s ↔ ∀ q, IsOpen (chart q ⁻¹' s) := by
  simp only [isOpen_iSup_iff, isOpen_coinduced]

theorem isClosed_iff {s : Set EverywhereDoubledLine} :
    IsClosed s ↔ ∀ q, IsClosed (chart q ⁻¹' s) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

theorem continuous_chart (q : EverywhereDoubledLine) : Continuous (chart q) :=
  continuous_def.2 fun _ hs ↦ isOpen_iff.1 hs q

/-- A map out of the everywhere doubled line is continuous if and only if its composite with every
chart is. -/
theorem continuous_iff {Y : Type*} [TopologicalSpace Y] {f : EverywhereDoubledLine → Y} :
    Continuous f ↔ ∀ q, Continuous (f ∘ chart q) :=
  continuous_iSup_dom.trans (forall_congr' fun _ ↦ continuous_coinduced_dom)

theorem continuous_coord : Continuous coord :=
  continuous_iff.2 fun q ↦ by
    have : coord ∘ chart q = id := funext fun t ↦ coord_chart _ t
    rw [this]
    exact continuous_id

/-- Each chart is an open map. -/
theorem isOpenMap_chart (q : EverywhereDoubledLine) : IsOpenMap (chart q) := by
  intro V hV
  refine isOpen_iff.2 fun q' ↦ isOpen_of_subset_of_finite_diff hV ?_
    ((finite_singleton (coord q)).insert (coord q') |>.subset ?_)
  · rintro t ⟨s, hs, hst⟩
    have : s = t := by simpa using congrArg coord hst
    exact this ▸ hs
  · rintro t ⟨htV, ht⟩
    by_contra h
    simp only [mem_insert_iff, mem_singleton_iff, not_or] at h
    refine ht ⟨t, htV, ?_⟩
    rw [chart_of_ne h.2, chart_of_ne h.1]

/-- Each chart is an open embedding. -/
theorem isOpenEmbedding_chart (q : EverywhereDoubledLine) : IsOpenEmbedding (chart q) :=
  .of_continuous_injective_isOpenMap (continuous_chart q) (chart_injective q) (isOpenMap_chart q)

/-- The neighbourhoods of `q` are the images of those of its coordinate under its chart. -/
theorem nhds_eq (q : EverywhereDoubledLine) : 𝓝 q = map (chart q) (𝓝 (coord q)) := by
  rw [(isOpenEmbedding_chart q).map_nhds_eq, chart_coord]

/-- The punctured neighbourhoods of `q` are the images of those of its coordinate. -/
theorem nhdsNE_eq (q : EverywhereDoubledLine) : 𝓝[≠] q = map (chart q) (𝓝[≠] (coord q)) := by
  rw [nhdsWithin, nhds_eq, ← map_inf_principal_preimage, nhdsWithin]
  congr 3
  ext t
  simp only [mem_preimage, mem_compl_iff, mem_singleton_iff]
  constructor
  · intro h ht
    exact h (by rw [ht, chart_coord])
  · intro h hq
    exact h (by simpa using congrArg coord hq)

/-! ### Values -/

/-- The everywhere doubled line is T₁. -/
theorem t1Space : T1Space EverywhereDoubledLine := by
  refine ⟨fun q ↦ isClosed_iff.2 fun q' ↦ Set.Subsingleton.isClosed ?_⟩
  intro s hs t ht
  simpa using (congrArg coord hs).trans (congrArg coord ht).symm

/-- The everywhere doubled line is first countable. -/
theorem firstCountableTopology : FirstCountableTopology EverywhereDoubledLine :=
  ⟨fun q ↦ by rw [nhds_eq]; infer_instance⟩

/-- The everywhere doubled line is locally compact. -/
theorem locallyCompactSpace : LocallyCompactSpace EverywhereDoubledLine := by
  refine ⟨fun q n hn ↦ ?_⟩
  rw [nhds_eq] at hn ⊢
  obtain ⟨s, hs, hsn, hsc⟩ := local_compact_nhds (X := ℝ) hn
  exact ⟨chart q '' s, image_mem_map hs, image_subset_iff.2 hsn,
    hsc.image (continuous_chart q)⟩

/-- The everywhere doubled line is locally path connected. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace EverywhereDoubledLine := by
  refine LocallyPathConnectedSpace.of_bases
    (p := fun q (s : Set ℝ) ↦ s ∈ 𝓝 (coord q) ∧ IsPathConnected s)
    (s := fun q s ↦ chart q '' s) (fun q ↦ ?_) fun q s hs ↦ hs.2.image (continuous_chart q)
  rw [nhds_eq]
  exact (LocallyPathConnectedSpace.path_connected_basis (coord q)).map (chart q)

/-- The lower line, `t ↦ (t, 0)`. -/
def lower (t : ℝ) : EverywhereDoubledLine :=
  pt t false

theorem lower_eq_chart : lower = chart (pt 0 false) :=
  funext fun t ↦ (chart_pt_false 0 t).symm

theorem continuous_lower : Continuous lower :=
  lower_eq_chart ▸ continuous_chart _

/-- Every neighbourhood of a point `q` contains the points `(t, 0)` for `t` in some interval
`(coord q, u)`. -/
theorem exists_Ioo_subset_of_mem_nhds {q : EverywhereDoubledLine} {U : Set EverywhereDoubledLine}
    (hU : U ∈ 𝓝 q) : ∃ u, coord q < u ∧ ∀ t ∈ Ioo (coord q) u, lower t ∈ U := by
  rw [nhds_eq, mem_map] at hU
  obtain ⟨u, hu, hsub⟩ := exists_Ico_subset_of_mem_nhds hU ⟨coord q + 1, lt_add_one _⟩
  refine ⟨u, hu, fun t ht ↦ ?_⟩
  have := hsub ⟨ht.1.le, ht.2⟩
  rwa [mem_preimage, chart_of_ne ht.1.ne'] at this

/-- The everywhere doubled line is separable: the points `(r, 0)`, `r` rational, are dense. -/
theorem separableSpace : SeparableSpace EverywhereDoubledLine := by
  refine ⟨⟨range fun r : ℚ ↦ lower r, countable_range _, fun q ↦ mem_closure_iff_nhds.2
    fun U hU ↦ ?_⟩⟩
  obtain ⟨u, hu, hsub⟩ := exists_Ioo_subset_of_mem_nhds hU
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hu
  exact ⟨_, hsub r ⟨hr1, hr2⟩, r, rfl⟩

/-- The lower line is dense. -/
theorem dense_range_lower : Dense (range lower) := fun q ↦ mem_closure_iff_nhds.2 fun U hU ↦ by
  obtain ⟨u, hu, hsub⟩ := exists_Ioo_subset_of_mem_nhds hU
  obtain ⟨t, ht⟩ := nonempty_Ioo.2 hu
  exact ⟨_, hsub t ht, t, rfl⟩

/-- The everywhere doubled line is path connected: each point is joined to the lower line by its
chart, and the lower line is a path connected set. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace EverywhereDoubledLine := by
  have hlow : ∀ s t : ℝ, Joined (lower s) (lower t) := fun s t ↦
    (PathConnectedSpace.joined s t).map continuous_lower
  have hq : ∀ q, Joined q (lower (coord q + 1)) := fun q ↦ by
    have := (PathConnectedSpace.joined (coord q) (coord q + 1)).map (continuous_chart q)
    rwa [chart_coord, chart_of_ne (by simp)] at this
  exact ⟨fun q r ↦ ((hq q).trans (hlow _ _)).trans (hq r).symm⟩

/-- The everywhere doubled line is a Baire space: the lower line is a dense open copy of the real
line. -/
theorem baireSpace : BaireSpace EverywhereDoubledLine := by
  have : BaireSpace (range (chart (pt 0 false))) :=
    (isOpenEmbedding_chart _).isEmbedding.toHomeomorph.baireSpace
  have hd := dense_range_lower
  rw [lower_eq_chart] at hd
  exact baireSpace_of_isOpen_of_dense (isOpenEmbedding_chart _).isOpen_range hd

/-- The upper line `ℝ × {1}`. -/
def upper : Set EverywhereDoubledLine :=
  range fun x ↦ pt x true

theorem isClosed_upper : IsClosed upper := by
  refine isClosed_iff.2 fun q ↦ Set.Subsingleton.isClosed ?_
  rintro s ⟨x, hx⟩ t ⟨y, hy⟩
  by_contra hst
  rcases ne_or_eq s (coord q) with hs | hs
  · rw [chart_of_ne hs, pt_injective] at hx
    exact Bool.false_ne_true hx.2.symm
  · rcases ne_or_eq t (coord q) with ht | ht
    · rw [chart_of_ne ht, pt_injective] at hy
      exact Bool.false_ne_true hy.2.symm
    · exact hst (hs.trans ht.symm)

theorem isDiscrete_upper : IsDiscrete upper := by
  refine isDiscrete_iff_forall_mem_exists_isOpen.2 ?_
  rintro _ ⟨x, rfl⟩
  refine ⟨range (chart (pt x true)), (isOpenEmbedding_chart _).isOpen_range, ?_⟩
  ext q
  simp only [mem_inter_iff, mem_range, mem_singleton_iff, upper]
  constructor
  · rintro ⟨⟨t, rfl⟩, y, hy⟩
    rcases eq_or_ne t x with rfl | ht
    · exact chart_coord _
    · rw [chart_of_ne (by simpa using ht), pt_injective] at hy
      exact absurd hy.2 (by decide)
  · rintro rfl
    exact ⟨⟨x, chart_coord _⟩, x, rfl⟩

/-- The everywhere doubled line has a closed discrete subset of cardinality `𝔠`: the upper
line. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set EverywhereDoubledLine, IsClosed s ∧ IsDiscrete s ∧
      Cardinal.continuum ≤ Cardinal.mk s := by
  refine ⟨upper, isClosed_upper, isDiscrete_upper, ?_⟩
  rw [← Cardinal.mk_real]
  refine Cardinal.mk_le_of_injective (f := fun x : ℝ ↦ (⟨pt x true, x, rfl⟩ : upper)) ?_
  intro x y h
  have := congrArg (fun q : upper ↦ coord q) h
  simpa using this

/-- The everywhere doubled line is not pseudocompact: the coordinate is unbounded. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace EverywhereDoubledLine := by
  intro ⟨h⟩
  obtain ⟨⟨b, hb⟩, -⟩ := h ⟨coord, continuous_coord⟩
  have : b + 1 ≤ b := hb ⟨pt (b + 1) false, rfl⟩
  linarith

/-- The everywhere doubled line is not locally relatively compact: the closure of a neighbourhood
of a point contains infinitely many points of the closed discrete upper line. -/
theorem not_locallyRelativelyCompactSpace :
    ¬LocallyRelativelyCompactSpace EverywhereDoubledLine := by
  intro ⟨h⟩
  obtain ⟨U, hU, hqU, hc⟩ := h (lower 0)
  obtain ⟨u, hu, hsub⟩ := exists_Ioo_subset_of_mem_nhds (hU.mem_nhds hqU)
  simp only [lower, coord_pt] at hu hsub
  have hfin : (closure U ∩ upper).Finite :=
    (hc.inter_right isClosed_upper).finite (isDiscrete_upper.mono inter_subset_right)
  refine (Ioo_infinite hu).image (f := fun x ↦ pt x true) (fun x _ y _ h ↦ ?_) |>.mono ?_ hfin
  · simpa using (pt_injective.1 h).1
  · rintro _ ⟨t, ht, rfl⟩
    refine ⟨mem_closure_iff_nhds.2 fun V hV ↦ ?_, t, rfl⟩
    obtain ⟨v, hv, hvsub⟩ := exists_Ioo_subset_of_mem_nhds hV
    simp only [coord_pt] at hv hvsub
    obtain ⟨s, hs⟩ := nonempty_Ioo.2 (lt_min hv ht.2)
    exact ⟨lower s, hvsub s ⟨hs.1, hs.2.trans_le (min_le_left _ _)⟩,
      hsub s ⟨ht.1.trans hs.1, hs.2.trans_le (min_le_right _ _)⟩⟩

/-- The two points over `x` have the same punctured neighbourhoods. -/
theorem nhdsNE_pt (x : ℝ) (i j : Bool) : 𝓝[≠] (pt x i) = 𝓝[≠] (pt x j) := by
  rw [nhdsNE_eq, nhdsNE_eq, coord_pt, coord_pt]
  refine map_congr (eventually_nhdsWithin_of_forall fun t ht ↦ ?_)
  rw [chart_of_ne (by simpa using ht), chart_of_ne (by simpa using ht)]

/-- No point of the everywhere doubled line is isolated. -/
instance (q : EverywhereDoubledLine) : (𝓝[≠] q).NeBot := by
  rw [nhdsNE_eq]
  infer_instance

/-- The closure of every neighbourhood of `(x, 0)` is a neighbourhood of `(x, 1)`. -/
theorem closure_mem_nhds_pt (x : ℝ) :
    ∀ U ∈ 𝓝 (pt x false), closure U ∈ 𝓝 (pt x true) :=
  closure_mem_nhds_of_nhdsNE_eq (nhdsNE_pt x false true)

/-- The everywhere doubled line is not semiregular. -/
theorem not_semiregularSpace : ¬SemiregularSpace EverywhereDoubledLine :=
  have := t1Space
  not_semiregularSpace_of_closure_mem_nhds_of_ne (closure_mem_nhds_pt 0)
    (by simp [pt_injective])

end EverywhereDoubledLine

end TopologyByExample

end

end _Consolidated_002

-- Source: TopologyByExample.Spaces.IntervalTwoPoints
section _Consolidated_003

/-!
# A closed interval and two isolated points

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.IntervalTwoPoints

/-- The common sum presentation of the two displayed subsets. -/
abbrev Space := unitInterval ⊕ Bool

/-- The first arrangement, with one isolated point on each side. -/
def firstSet : Set ℝ := {0} ∪ Icc 1 2 ∪ {3}

/-- The second arrangement, with both isolated points on the right. -/
def secondSet : Set ℝ := Icc 0 1 ∪ {2} ∪ {3}

/-- Parametrize the first arrangement. -/
def firstMap : Space → ℝ := Sum.elim (fun x ↦ (x : ℝ) + 1) (fun b ↦ if b then 3 else 0)

/-- Parametrize the second arrangement. -/
def secondMap : Space → ℝ := Sum.elim (fun x ↦ (x : ℝ)) (fun b ↦ if b then 3 else 2)

/-- Both maps are continuous. -/
theorem continuous_firstMap : Continuous firstMap :=
  continuous_sum_dom.mpr ⟨continuous_subtypeVal.add_const 1, continuous_of_discreteTopology⟩

/-- The second map is continuous. -/
theorem continuous_secondMap : Continuous secondMap :=
  continuous_sum_dom.mpr ⟨continuous_subtypeVal, continuous_of_discreteTopology⟩

/-- The first parametrization is injective. -/
theorem firstMap_injective : Function.Injective firstMap := by
  intro x y h
  cases x with
  | inl x =>
    cases y with
    | inl y => exact congrArg Sum.inl (Subtype.ext (add_right_cancel h))
    | inr y => cases y <;> simp only [firstMap, Sum.elim_inl, Sum.elim_inr, Bool.false_eq_true,
        ↓reduceIte] at h <;> linarith [x.property.1, x.property.2]
  | inr x =>
    cases y with
    | inl y => cases x <;> simp only [firstMap, Sum.elim_inl, Sum.elim_inr, Bool.false_eq_true,
        ↓reduceIte] at h <;> linarith [y.property.1, y.property.2]
    | inr y => cases x <;> cases y <;> simp_all [firstMap]

/-- The second parametrization is injective. -/
theorem secondMap_injective : Function.Injective secondMap := by
  intro x y h
  cases x with
  | inl x =>
    cases y with
    | inl y => exact congrArg Sum.inl (Subtype.ext h)
    | inr y => cases y <;> simp only [secondMap, Sum.elim_inl, Sum.elim_inr, Bool.false_eq_true,
        ↓reduceIte] at h <;> linarith [x.property.1, x.property.2]
  | inr x =>
    cases y with
    | inl y => cases x <;> simp only [secondMap, Sum.elim_inl, Sum.elim_inr, Bool.false_eq_true,
        ↓reduceIte] at h <;> linarith [y.property.1, y.property.2]
    | inr y => cases x <;> cases y <;> simp_all [secondMap]

/-- The first image is exactly the displayed subset. -/
theorem range_firstMap : range firstMap = firstSet := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    cases y with
    | inl y => exact Or.inl (Or.inr ⟨by change 1 ≤ (y : ℝ) + 1; linarith [y.property.1],
        by change (y : ℝ) + 1 ≤ 2; linarith [y.property.2]⟩)
    | inr b => cases b <;> simp [firstMap, firstSet]
  · rintro ((hx | hx) | hx)
    · exact ⟨Sum.inr false, by simpa [firstMap] using hx.symm⟩
    · exact ⟨Sum.inl ⟨x - 1, by constructor <;> linarith [hx.1, hx.2]⟩, by simp [firstMap]⟩
    · exact ⟨Sum.inr true, by simpa [firstMap] using hx.symm⟩

/-- The second image is exactly the displayed subset. -/
theorem range_secondMap : range secondMap = secondSet := by
  ext x
  constructor
  · rintro ⟨y, rfl⟩
    cases y with
    | inl y => exact Or.inl (Or.inl y.property)
    | inr b => cases b <;> simp [secondMap, secondSet]
  · rintro ((hx | hx) | hx)
    · exact ⟨Sum.inl ⟨x, hx⟩, rfl⟩
    · exact ⟨Sum.inr false, by simpa [secondMap] using hx.symm⟩
    · exact ⟨Sum.inr true, by simpa [secondMap] using hx.symm⟩

/-- The first displayed subset is a closed interval with two isolated points. -/
def firstHomeomorph : Space ≃ₜ firstSet :=
  (continuous_firstMap.subtype_mk (fun x ↦ mem_range_self x)).homeoOfEquivCompactToT2
    (f := Equiv.ofInjective firstMap firstMap_injective) |>.trans
      (Homeomorph.setCongr range_firstMap)

/-- The second displayed subset has the same sum presentation. -/
def secondHomeomorph : Space ≃ₜ secondSet :=
  (continuous_secondMap.subtype_mk (fun x ↦ mem_range_self x)).homeoOfEquivCompactToT2
    (f := Equiv.ofInjective secondMap secondMap_injective) |>.trans
      (Homeomorph.setCongr range_secondMap)

/-- The two arrangements are homeomorphic as subspaces. -/
def arrangementsHomeomorph : firstSet ≃ₜ secondSet := firstHomeomorph.symm.trans secondHomeomorph

end TopologyByExample.IntervalTwoPoints

end

end _Consolidated_003

-- Source: TopologyByExample.Spaces.IrrationalSlope
section _Consolidated_004

/-!
# The irrational slope topology

Bing's countable connected Hausdorff space. Its points are the rational points `(x, y)` of the
closed upper half-plane, `y ≥ 0`. Fix the irrational slope `θ = √3`. Each point `p = (x, y)` has
two *projections* on the horizontal axis, the points `x - y / θ` and `x + y / θ` where the lines
through `p` of slopes `θ` and `-θ` meet the axis (both are `x` when `y = 0`). A basic
neighbourhood of `p` consists of `p` together with the rational points of the axis within `ε` of
one of its projections.

## Main definitions

* `TopologyByExample.slope`: the slope `θ = √3`.
* `TopologyByExample.IrrationalSlope`: the space.
* `TopologyByExample.IrrationalSlope.proj`: the two projections of a point.
* `TopologyByExample.IrrationalSlope.nhd`: the basic neighbourhoods.

## Main statements

* `TopologyByExample.IrrationalSlope.hasBasis_nhds`: the basic neighbourhoods form a
  neighbourhood base.
* Instances: `Countable`, `SecondCountableTopology`, `T2Space` (distinct points have distinct
  projections, since `θ` is irrational), `PreconnectedSpace`.
* `TopologyByExample.IrrationalSlope.closure_inter_closure_nonempty`: the closures of any two
  nonempty open sets meet.
* `TopologyByExample.IrrationalSlope.not_t25Space`: the space is not Urysohn.
* `TopologyByExample.IrrationalSlope.not_locallyConnectedSpace`,
  `TopologyByExample.IrrationalSlope.not_semiregularSpace`: the space is neither locally connected
  nor semiregular.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- The slope of the irrational slope topology, `θ = √3`. -/
noncomputable def slope : ℝ := √3

theorem slope_pos : 0 < slope := Real.sqrt_pos.2 (by norm_num)

theorem irrational_slope : Irrational slope := by
  simpa [slope] using Nat.prime_three.irrational_sqrt

/-- If `a = b / θ` for rationals `a` and `b`, then `a = b = 0`. -/
theorem eq_zero_of_eq_div_slope {a b : ℚ} (h : (a : ℝ) = b / slope) : a = 0 ∧ b = 0 := by
  have hs := slope_pos.ne'
  by_cases hb : b = 0
  · subst hb
    simpa using h
  · have ha : a ≠ 0 := by
      rintro rfl
      have h' : (b : ℝ) = 0 ∨ slope = 0 := by simpa using h.symm
      rcases h' with h' | h'
      · exact hb (by exact_mod_cast h')
      · exact hs h'
    exfalso
    refine irrational_slope ⟨b / a, ?_⟩
    push_cast
    rw [h]
    field_simp

/-- The points of the irrational slope topology: the rational points of the closed upper
half-plane. -/
def IrrationalSlope : Type := {p : ℚ × ℚ // 0 ≤ p.2}

namespace IrrationalSlope

/-- The first coordinate. -/
def x (p : IrrationalSlope) : ℚ := p.val.1

/-- The second coordinate. -/
def y (p : IrrationalSlope) : ℚ := p.val.2

theorem y_nonneg (p : IrrationalSlope) : 0 ≤ p.y := p.property

/-- The point with coordinates `a` and `b ≥ 0`. -/
def mk (a b : ℚ) (hb : 0 ≤ b) : IrrationalSlope := ⟨(a, b), hb⟩

@[simp] theorem x_mk (a b : ℚ) (hb : 0 ≤ b) : (mk a b hb).x = a := rfl

@[simp] theorem y_mk (a b : ℚ) (hb : 0 ≤ b) : (mk a b hb).y = b := rfl

theorem ext {p q : IrrationalSlope} (hx : p.x = q.x) (hy : p.y = q.y) : p = q :=
  Subtype.ext (Prod.ext hx hy)

/-- The space is countable. -/
instance : Countable IrrationalSlope := inferInstanceAs (Countable {p : ℚ × ℚ // 0 ≤ p.2})

/-- The point `(0, 1)`. -/
def top : IrrationalSlope := mk 0 1 zero_le_one

/-- The space is nonempty. -/
instance : Nonempty IrrationalSlope := ⟨top⟩

/-- The two projections of a point on the axis: `x - y / θ` (for `false`) and `x + y / θ` (for
`true`). -/
noncomputable def proj (p : IrrationalSlope) : Bool → ℝ
  | false => p.x - p.y / slope
  | true => p.x + p.y / slope

theorem proj_of_y_eq_zero {p : IrrationalSlope} (hp : p.y = 0) (i : Bool) : p.proj i = p.x := by
  cases i <;> simp [proj, hp]

theorem proj_false_le_proj_true (p : IrrationalSlope) : p.proj false ≤ p.proj true := by
  have := div_nonneg (Rat.cast_nonneg.2 p.y_nonneg) slope_pos.le
  simp only [proj]
  linarith

/-- Distinct points have distinct projections: if a projection of `p` equals one of `q`, then
`p = q`. -/
theorem eq_of_proj_eq {p q : IrrationalSlope} {i j : Bool} (h : p.proj i = q.proj j) : p = q := by
  have hp := p.y_nonneg
  have hq := q.y_nonneg
  cases i <;> cases j <;> simp only [proj] at h
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := p.x - q.x) (b := p.y - q.y)
      (by push_cast; rw [sub_div]; linarith)
    exact ext (by linarith) (by linarith)
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := p.x - q.x) (b := p.y + q.y)
      (by push_cast; rw [add_div]; linarith)
    exact ext (by linarith) (by linarith)
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := q.x - p.x) (b := p.y + q.y)
      (by push_cast; rw [add_div]; linarith)
    exact ext (by linarith) (by linarith)
  · obtain ⟨h1, h2⟩ := eq_zero_of_eq_div_slope (a := q.x - p.x) (b := p.y - q.y)
      (by push_cast; rw [sub_div]; linarith)
    exact ext (by linarith) (by linarith)

/-- The basic neighbourhood of `p` of radius `ε`: the point `p` together with the points of the
axis within `ε` of a projection of `p`. -/
def nhd (p : IrrationalSlope) (ε : ℝ) : Set IrrationalSlope :=
  {q | q = p ∨ q.y = 0 ∧ ∃ i, |(q.x : ℝ) - p.proj i| < ε}

theorem mem_nhd_self (p : IrrationalSlope) (ε : ℝ) : p ∈ nhd p ε := Or.inl rfl

theorem nhd_mono {p : IrrationalSlope} {ε δ : ℝ} (h : ε ≤ δ) : nhd p ε ⊆ nhd p δ := by
  rintro q (rfl | ⟨hq, i, hi⟩)
  · exact Or.inl rfl
  · exact Or.inr ⟨hq, i, hi.trans_le h⟩

/-- An axis point within `ε` of a projection of `p` lies in `nhd p ε`. -/
theorem mem_nhd_of_y_eq_zero {p q : IrrationalSlope} {ε : ℝ} (hq : q.y = 0) {i : Bool}
    (h : |(q.x : ℝ) - p.proj i| < ε) : q ∈ nhd p ε :=
  Or.inr ⟨hq, i, h⟩

/-- A set is open if it contains a basic neighbourhood of each of its points. -/
instance instTopologicalSpace : TopologicalSpace IrrationalSlope where
  IsOpen U := ∀ p ∈ U, ∃ ε > 0, nhd p ε ⊆ U
  isOpen_univ p _ := ⟨1, one_pos, subset_univ _⟩
  isOpen_inter s t hs ht p hp := by
    obtain ⟨ε, hε, hεs⟩ := hs p hp.1
    obtain ⟨δ, hδ, hδt⟩ := ht p hp.2
    exact ⟨min ε δ, lt_min hε hδ, fun q hq ↦
      ⟨hεs (nhd_mono (min_le_left _ _) hq), hδt (nhd_mono (min_le_right _ _) hq)⟩⟩
  isOpen_sUnion S hS p := by
    rintro ⟨t, ht, hp⟩
    obtain ⟨ε, hε, hεt⟩ := hS t ht p hp
    exact ⟨ε, hε, hεt.trans (subset_sUnion_of_mem ht)⟩

theorem isOpen_iff {U : Set IrrationalSlope} : IsOpen U ↔ ∀ p ∈ U, ∃ ε > 0, nhd p ε ⊆ U :=
  Iff.rfl

/-- For an axis point `q`, `nhd q δ` is the set of axis points within `δ` of `q`. -/
theorem nhd_of_y_eq_zero {q : IrrationalSlope} (hq : q.y = 0) (δ : ℝ) (hδ : 0 < δ) :
    nhd q δ = {r | r.y = 0 ∧ |(r.x : ℝ) - q.x| < δ} := by
  ext r
  simp only [nhd, mem_ofPred_eq, proj_of_y_eq_zero hq, exists_const]
  constructor
  · rintro (rfl | h)
    · exact ⟨hq, by simpa using hδ⟩
    · exact h
  · exact Or.inr

/-- The basic neighbourhoods are open. -/
theorem isOpen_nhd (p : IrrationalSlope) {ε : ℝ} (hε : 0 < ε) : IsOpen (nhd p ε) := by
  rintro q (rfl | ⟨hq, i, hi⟩)
  · exact ⟨ε, hε, subset_rfl⟩
  · refine ⟨ε - |(q.x : ℝ) - q.proj i - (p.proj i - q.proj i)|, ?_, ?_⟩
    · rw [proj_of_y_eq_zero hq]; simpa using hi
    · rw [nhd_of_y_eq_zero hq _ (by rw [proj_of_y_eq_zero hq]; simpa using hi)]
      rintro r ⟨hr, hrq⟩
      refine mem_nhd_of_y_eq_zero hr (i := i) ?_
      rw [proj_of_y_eq_zero hq] at hrq
      simp only [sub_sub_sub_cancel_right] at hrq
      calc |(r.x : ℝ) - p.proj i| ≤ |(r.x : ℝ) - q.x| + |(q.x : ℝ) - p.proj i| :=
            abs_sub_le _ _ _
        _ < ε := by linarith

/-- The basic neighbourhoods of `p` form a neighbourhood base at `p`. -/
theorem hasBasis_nhds (p : IrrationalSlope) : (𝓝 p).HasBasis (fun ε : ℝ ↦ 0 < ε) (nhd p) := by
  refine ⟨fun t ↦ ⟨fun ht ↦ ?_, fun ⟨ε, hε, hεt⟩ ↦
    mem_of_superset ((isOpen_nhd p hε).mem_nhds (mem_nhd_self p ε)) hεt⟩⟩
  obtain ⟨U, hUt, hU, hpU⟩ := mem_nhds_iff.1 ht
  obtain ⟨ε, hε, hεU⟩ := hU p hpU
  exact ⟨ε, hε, hεU.trans hUt⟩

/-- The space is first countable. -/
instance : FirstCountableTopology IrrationalSlope := by
  refine ⟨fun p ↦ ?_⟩
  have h : (𝓝 p).HasBasis (fun _ : ℕ ↦ True) (fun n ↦ nhd p (1 / ((n : ℝ) + 1))) :=
    (hasBasis_nhds p).to_hasBasis (fun ε hε ↦ by
        obtain ⟨n, hn⟩ := exists_nat_one_div_lt hε
        exact ⟨n, trivial, nhd_mono hn.le⟩)
      fun n _ ↦ ⟨1 / ((n : ℝ) + 1), Nat.one_div_pos_of_nat, subset_rfl⟩
  exact h.isCountablyGenerated

/-- The space is second countable. -/
instance : SecondCountableTopology IrrationalSlope := inferInstance

/-- Distinct points have disjoint basic neighbourhoods: those of radius half the least distance
between a projection of one and a projection of the other. -/
instance : T2Space IrrationalSlope := by
  refine ⟨fun p q hpq ↦ ?_⟩
  have hpos : ∀ i j, 0 < |p.proj i - q.proj j| := fun i j ↦
    abs_pos.2 (sub_ne_zero.2 fun h ↦ hpq (eq_of_proj_eq h))
  set D := min (min |p.proj false - q.proj false| |p.proj false - q.proj true|)
    (min |p.proj true - q.proj false| |p.proj true - q.proj true|)
  have hD : 0 < D := lt_min (lt_min (hpos _ _) (hpos _ _)) (lt_min (hpos _ _) (hpos _ _))
  have hle : ∀ i j, D ≤ |p.proj i - q.proj j| := by
    intro i j
    cases i <;> cases j
    · exact (min_le_left _ _).trans (min_le_left _ _)
    · exact (min_le_left _ _).trans (min_le_right _ _)
    · exact (min_le_right _ _).trans (min_le_left _ _)
    · exact (min_le_right _ _).trans (min_le_right _ _)
  refine ⟨nhd p (D / 2), nhd q (D / 2), isOpen_nhd p (by positivity),
    isOpen_nhd q (by positivity), mem_nhd_self _ _, mem_nhd_self _ _, ?_⟩
  refine disjoint_left.2 fun r hrp hrq ↦ ?_
  -- In each case some projection of `p` is within `D` of some projection of `q`.
  obtain ⟨i, j, hij⟩ : ∃ i j, |p.proj i - q.proj j| < D := by
    rcases hrp with rfl | ⟨hr, i, hi⟩ <;> rcases hrq with h | ⟨hr', j, hj⟩
    · exact absurd h hpq
    · refine ⟨false, j, ?_⟩
      rw [proj_of_y_eq_zero hr']
      linarith
    · subst h
      refine ⟨i, false, ?_⟩
      rw [proj_of_y_eq_zero hr, abs_sub_comm]
      linarith
    · refine ⟨i, j, ?_⟩
      calc |p.proj i - q.proj j| ≤ |p.proj i - r.x| + |(r.x : ℝ) - q.proj j| := abs_sub_le _ _ _
        _ < D := by rw [abs_sub_comm] at hi; linarith
  exact (hle i j).not_gt hij

/-! ### Closures -/

/-- A point one of whose projections is within `ε` of a projection of `p` lies in the closure of
`nhd p ε`. -/
theorem mem_closure_nhd {p q : IrrationalSlope} {ε : ℝ} {i j : Bool}
    (h : |q.proj j - p.proj i| < ε) : q ∈ closure (nhd p ε) := by
  refine (mem_closure_iff_nhds_basis' (hasBasis_nhds q)).2 fun δ hδ ↦ ?_
  have hlo : max (q.proj j - δ) (p.proj i - ε) < min (q.proj j + δ) (p.proj i + ε) := by
    rw [abs_lt] at h
    refine max_lt (lt_min ?_ ?_) (lt_min ?_ ?_) <;> linarith
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hlo
  refine ⟨mk r 0 le_rfl, mem_nhd_of_y_eq_zero rfl (i := j) ?_,
    mem_nhd_of_y_eq_zero rfl (i := i) ?_⟩
  · rw [abs_lt]; simp only [x_mk]
    constructor <;> linarith [le_max_left (q.proj j - δ) (p.proj i - ε),
      min_le_left (q.proj j + δ) (p.proj i + ε)]
  · rw [abs_lt]; simp only [x_mk]
    constructor <;> linarith [le_max_right (q.proj j - δ) (p.proj i - ε),
      min_le_right (q.proj j + δ) (p.proj i + ε)]

/-- For reals `α ≤ β` and `η > 0` there is a point whose projections are within `η` of `α` and
`β`. -/
theorem exists_proj_near {α β η : ℝ} (hαβ : α ≤ β) (hη : 0 < η) :
    ∃ q : IrrationalSlope, |q.proj false - α| < η ∧ |q.proj true - β| < η := by
  have hs := slope_pos
  obtain ⟨v, hv1, hv2⟩ := exists_rat_btwn
    (show slope * (β - α) / 2 < slope * (β - α) / 2 + slope * η / 2 by
      have : 0 < slope * η / 2 := by positivity
      linarith)
  obtain ⟨u, hu1, hu2⟩ := exists_rat_btwn
    (show (α + β) / 2 - η / 2 < (α + β) / 2 + η / 2 by linarith)
  have hv0 : (0 : ℝ) ≤ v := le_of_lt (lt_of_le_of_lt (by
    have : 0 ≤ β - α := by linarith
    positivity) hv1)
  refine ⟨mk u v (by exact_mod_cast hv0), ?_, ?_⟩
  · -- `v / θ` is within `η / 2` of `(β - α) / 2`.
    have h1 : (β - α) / 2 < v / slope := by
      rw [lt_div_iff₀ hs]; linarith
    have h2 : (v : ℝ) / slope < (β - α) / 2 + η / 2 := by
      rw [div_lt_iff₀ hs]; linarith
    simp only [proj, x_mk, y_mk]
    rw [abs_lt]; constructor <;> linarith
  · have h1 : (β - α) / 2 < v / slope := by
      rw [lt_div_iff₀ hs]; linarith
    have h2 : (v : ℝ) / slope < (β - α) / 2 + η / 2 := by
      rw [div_lt_iff₀ hs]; linarith
    simp only [proj, x_mk, y_mk]
    rw [abs_lt]; constructor <;> linarith

/-- The closures of any two nonempty open sets meet. -/
theorem closure_inter_closure_nonempty (U V : Set IrrationalSlope) (hU : IsOpen U)
    (hV : IsOpen V) (hU' : U.Nonempty) (hV' : V.Nonempty) : (closure U ∩ closure V).Nonempty := by
  obtain ⟨p, hp⟩ := hU'
  obtain ⟨p', hp'⟩ := hV'
  obtain ⟨ε, hε, hεU⟩ := hU p hp
  obtain ⟨δ, hδ, hδV⟩ := hV p' hp'
  have hU2 : closure (nhd p (min ε δ)) ⊆ closure U :=
    closure_mono ((nhd_mono (min_le_left _ _)).trans hεU)
  have hV2 : closure (nhd p' (min ε δ)) ⊆ closure V :=
    closure_mono ((nhd_mono (min_le_right _ _)).trans hδV)
  rcases le_total (p.proj false) (p'.proj false) with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_proj_near h (lt_min hε hδ)
    exact ⟨q, hU2 (mem_closure_nhd hq1), hV2 (mem_closure_nhd hq2)⟩
  · obtain ⟨q, hq1, hq2⟩ := exists_proj_near h (lt_min hε hδ)
    exact ⟨q, hU2 (mem_closure_nhd hq2), hV2 (mem_closure_nhd hq1)⟩

/-- The space is preconnected. -/
instance : PreconnectedSpace IrrationalSlope :=
  (preconnectedSpace_and_not_t25_of_closure_inter_closure closure_inter_closure_nonempty).1

/-- The space is not Urysohn. -/
theorem not_t25Space : ¬T25Space IrrationalSlope := fun h ↦ by
  have := (preconnectedSpace_and_not_t25_of_closure_inter_closure
    closure_inter_closure_nonempty).2.2 h
  have h' := Subsingleton.elim top (mk 0 0 le_rfl)
  have := congrArg y h'
  simp [top] at this

/-- Every basic neighbourhood of `p` contains a point other than `p`. -/
theorem exists_ne_mem_nhd (p : IrrationalSlope) {ε : ℝ} (hε : 0 < ε) :
    ∃ q ∈ nhd p ε, q ≠ p := by
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn (show p.proj false < p.proj false + ε by linarith)
  refine ⟨mk r 0 le_rfl, mem_nhd_of_y_eq_zero rfl (i := false) ?_, fun h ↦ ?_⟩
  · rw [abs_lt]; simp only [x_mk]; constructor <;> linarith
  · have hy : p.y = 0 := by rw [← h]; rfl
    have hx : p.x = r := by rw [← h]; rfl
    rw [proj_of_y_eq_zero hy, hx] at hr1
    exact lt_irrefl _ hr1

/-- No point is isolated. -/
theorem not_hasIsolatedPoint : ¬HasIsolatedPoint IrrationalSlope := by
  rintro ⟨p, hp⟩
  obtain ⟨ε, hε, hεp⟩ := hp p rfl
  obtain ⟨q, hq, hqp⟩ := exists_ne_mem_nhd p hε
  exact hqp (hεp hq)

/-! ### Local connectedness and semiregularity -/

theorem top_y : top.y = 1 := rfl

/-- The points of `nhd top ε` other than `top` lie on the axis. -/
theorem y_eq_zero_of_mem_nhd_top {q : IrrationalSlope} {ε : ℝ} (hq : q ∈ nhd top ε)
    (hne : q ≠ top) : q.y = 0 := by
  rcases hq with rfl | ⟨hq, -⟩
  · exact absurd rfl hne
  · exact hq

/-- The space is not locally connected: an open set `V` with `top ∈ V ⊆ nhd top 1` splits at an
irrational number just below the left projection of `top` into the axis points of `V` to the left
of it, and the rest. -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace IrrationalSlope := by
  intro hlc
  obtain ⟨V, hVW, hVo, htV, hVc⟩ :=
    (locallyConnectedSpace_iff_subsets_isOpen_isConnected.1 hlc) top (nhd top 1)
      ((isOpen_nhd top one_pos).mem_nhds (mem_nhd_self _ _))
  obtain ⟨δ, hδ, hδV⟩ := hVo top htV
  set a := top.proj false
  obtain ⟨c, hc, hc1, hc2⟩ := exists_irrational_btwn (show a - δ < a by linarith)
  have hxc : ∀ q : IrrationalSlope, (q.x : ℝ) ≠ c := fun q h ↦ hc ⟨q.x, h⟩
  -- The two open sets.
  set u : Set IrrationalSlope := {q | q.y = 0 ∧ (q.x : ℝ) < c}
  set v : Set IrrationalSlope := {q | q = top ∨ q.y = 0 ∧ c < (q.x : ℝ)}
  have hu : IsOpen u := by
    rintro q ⟨hq, hqc⟩
    refine ⟨c - q.x, by linarith, ?_⟩
    rw [nhd_of_y_eq_zero hq _ (by linarith)]
    rintro r ⟨hr, hrq⟩
    exact ⟨hr, by rw [abs_lt] at hrq; linarith⟩
  have hv : IsOpen v := by
    rintro q (rfl | ⟨hq, hqc⟩)
    · refine ⟨a - c, by linarith, ?_⟩
      rintro r (rfl | ⟨hr, i, hi⟩)
      · exact Or.inl rfl
      · refine Or.inr ⟨hr, ?_⟩
        have hle : a ≤ top.proj i := by cases i <;> simp [a, top.proj_false_le_proj_true]
        rw [abs_lt] at hi
        linarith
    · refine ⟨q.x - c, by linarith, ?_⟩
      rw [nhd_of_y_eq_zero hq _ (by linarith)]
      rintro r ⟨hr, hrq⟩
      exact Or.inr ⟨hr, by rw [abs_lt] at hrq; linarith⟩
  have hsub : V ⊆ u ∪ v := by
    intro q hq
    by_cases hqt : q = top
    · exact Or.inr (Or.inl hqt)
    · have hy := y_eq_zero_of_mem_nhd_top (hVW hq) hqt
      rcases lt_or_gt_of_ne (hxc q) with h | h
      · exact Or.inl ⟨hy, h⟩
      · exact Or.inr (Or.inr ⟨hy, h⟩)
  obtain ⟨r, hr1, hr2⟩ := exists_rat_btwn hc1
  have hru : (mk r 0 le_rfl) ∈ V ∩ u := by
    refine ⟨hδV (mem_nhd_of_y_eq_zero rfl (i := false) ?_), rfl, hr2⟩
    rw [abs_lt]; simp only [x_mk]; constructor <;> linarith
  obtain ⟨w, -, hwu, hwv⟩ := hVc.isPreconnected u v hu hv hsub ⟨_, hru⟩ ⟨top, htV, Or.inl rfl⟩
  rcases hwv with rfl | ⟨-, hwc⟩
  · exact absurd hwu.1 (by simp [top_y])
  · exact absurd hwu.2 (not_lt.2 hwc.le)

/-- The point `(η, 1)`. -/
def shifted (η : ℚ) : IrrationalSlope := mk η 1 zero_le_one

theorem proj_shifted (η : ℚ) (i : Bool) : (shifted η).proj i = top.proj i + η := by
  cases i <;> simp [proj, shifted, top] <;> ring

/-- The space is not semiregular: a regular open set `V` with `top ∈ V ⊆ nhd top 1` contains a
basic neighbourhood `nhd top δ`, and the interior of the closure of `nhd top δ` contains the point
`(η, 1)` for small `η > 0`, which is not in `nhd top 1`. -/
theorem not_semiregularSpace : ¬SemiregularSpace IrrationalSlope := by
  intro h
  rw [semiregularSpace_iff_isRegularOpen] at h
  obtain ⟨V, hV, htV, hVW⟩ :=
    h.exists_subset_of_mem_open (mem_nhd_self top 1) (isOpen_nhd top one_pos)
  obtain ⟨δ, hδ, hδV⟩ := hV.isOpen top htV
  obtain ⟨η, hη1, hη2⟩ := exists_rat_btwn (show (0 : ℝ) < δ / 2 by positivity)
  have hsub : nhd (shifted η) (δ / 2) ⊆ closure (nhd top δ) := by
    rintro q (rfl | ⟨hq, i, hi⟩)
    · refine mem_closure_nhd (i := false) (j := false) ?_
      rw [proj_shifted, add_sub_cancel_left, abs_of_pos hη1]
      linarith
    · refine subset_closure (mem_nhd_of_y_eq_zero hq (i := i) ?_)
      rw [proj_shifted] at hi
      calc |(q.x : ℝ) - top.proj i| ≤ |(q.x : ℝ) - (top.proj i + η)| + |(η : ℝ)| := by
            have e : (q.x : ℝ) - top.proj i = ((q.x : ℝ) - (top.proj i + η)) + η := by ring
            rw [e]
            exact abs_add_le _ _
        _ < δ := by rw [abs_of_pos hη1]; linarith
  have hmem : shifted η ∈ V := by
    rw [← isRegularOpen_iff.1 hV]
    refine interior_maximal (hsub.trans (closure_mono hδV)) (isOpen_nhd _ (by positivity))
      (mem_nhd_self _ _)
  have hne : shifted η ≠ top := by
    intro he
    have hx : η = 0 := congrArg x he
    exact hη1.ne' (by exact_mod_cast hx)
  have := y_eq_zero_of_mem_nhd_top (hVW hmem) hne
  simp [shifted] at this

end IrrationalSlope

end TopologyByExample

end

end _Consolidated_004

-- Source: TopologyByExample.Spaces.LineTwoTops
section _Consolidated_005

/-!
# The real line with two indistinguishable points added

Add to the real line two points `a` and `b` whose only neighbourhood is the whole space. The
line is an open subspace. The two new points are topologically indistinguishable, so the space
is not `T₀`, hence not sober. Removing the rationals and the two new points leaves the
irrationals, which are totally disconnected. Every point of the line has small open intervals as
arc connected neighbourhoods; the whole space is arc connected, since a path that runs along the
line on an open subset of the unit interval and sits at a new point elsewhere is continuous.

The declarations are in the namespace `TopologyByExample.LineTwoTops`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter Function

namespace TopologyByExample.LineTwoTops

open TopologyByExample.CountableExceptionHedgehog (injectivelyPathConnectedSpace_of)

/-- The real line with two extra points. -/
def Sp : Type := ℝ ⊕ Bool

/-- A point of the line. -/
def pt (r : ℝ) : Sp := Sum.inl r

/-- An extra point. -/
def top (b : Bool) : Sp := Sum.inr b

/-- Open sets: open trace on the line, and the whole space as soon as an extra point is in. -/
def IsOpenSet (U : Set Sp) : Prop :=
  IsOpen (pt ⁻¹' U) ∧ ((∃ b, top b ∈ U) → U = univ)

/-- The topology. -/
instance : TopologicalSpace Sp where
  IsOpen := IsOpenSet
  isOpen_univ := ⟨isOpen_univ, fun _ ↦ rfl⟩
  isOpen_inter s t hs ht := by
    refine ⟨hs.1.inter ht.1, fun ⟨b, hb⟩ ↦ ?_⟩
    rw [hs.2 ⟨b, hb.1⟩, ht.2 ⟨b, hb.2⟩, univ_inter]
  isOpen_sUnion S hS := by
    refine ⟨?_, fun ⟨b, hb⟩ ↦ ?_⟩
    · rw [preimage_sUnion]; exact isOpen_biUnion fun s hs ↦ (hS s hs).1
    · obtain ⟨s, hsS, hbs⟩ := hb
      exact eq_univ_of_univ_subset ((hS s hsS).2 ⟨b, hbs⟩ ▸ subset_sUnion_of_mem hsS)

/-- Every point is on the line or an extra point. -/
theorem eqPtOrTop (z : Sp) : (∃ r, z = pt r) ∨ ∃ b, z = top b := by
  rcases z with r | b
  · exact Or.inl ⟨r, rfl⟩
  · exact Or.inr ⟨b, rfl⟩

/-- The line is continuously embedded. -/
theorem continuousPt : Continuous pt := continuous_def.2 fun _ hU ↦ hU.1

/-- Points of the line are determined by their coordinate. -/
theorem injectivePt : Injective pt := fun _ _ h ↦ Sum.inl_injective h

/-- The line is an open subspace. -/
theorem isOpenMapPt : IsOpenMap pt := by
  intro V hV
  refine ⟨?_, fun ⟨b, r, _, hr⟩ ↦ absurd hr Sum.inl_ne_inr⟩
  rwa [preimage_image_eq _ injectivePt]

/-- The line is embedded. -/
theorem isEmbeddingPt : IsEmbedding pt :=
  (IsOpenEmbedding.of_continuous_injective_isOpenMap continuousPt injectivePt
    isOpenMapPt).isEmbedding

/-- A map from the unit interval that runs along the line on an open set and sits at extra points
elsewhere is continuous. -/
theorem continuousOfLine {f : unitInterval → Sp} {g : unitInterval → ℝ} (hg : Continuous g)
    {O : Set unitInterval} (hO : IsOpen O) (hfO : ∀ t ∈ O, f t = pt (g t))
    (hfc : ∀ t ∉ O, ∃ b, f t = top b) : Continuous f := by
  refine continuous_def.2 fun U hU ↦ ?_
  by_cases htop : ∃ b, top b ∈ U
  · rw [hU.2 htop, preimage_univ]; exact isOpen_univ
  · have : f ⁻¹' U = O ∩ g ⁻¹' (pt ⁻¹' U) := by
      ext t
      simp only [mem_preimage, mem_inter_iff]
      by_cases ht : t ∈ O
      · rw [hfO t ht]; exact ⟨fun h ↦ ⟨ht, h⟩, fun h ↦ h.2⟩
      · obtain ⟨b, hb⟩ := hfc t ht
        rw [hb]
        exact ⟨fun h ↦ absurd ⟨b, h⟩ htop, fun h ↦ absurd h.1 ht⟩
    rw [this]
    exact hO.inter (hU.1.preimage hg)

/-- The arc from a point of the line to an extra point. -/
noncomputable def ptTop (r : ℝ) (b : Bool) : Path (pt r) (top b) where
  toFun t := if (t : ℝ) < 1 then pt (r + t) else top b
  continuous_toFun := by
    refine continuousOfLine (g := fun t : unitInterval ↦ r + t) (by fun_prop)
      (O := {t | (t : ℝ) < 1}) (isOpen_lt continuous_subtypeVal continuous_const)
      (fun t ht ↦ by
        have ht' : (t : ℝ) < 1 := ht
        change (if (t : ℝ) < 1 then pt (r + t) else top b) = _
        simp only [ht', ite_true])
      (fun t ht ↦ ⟨b, by
        have ht' : ¬ (t : ℝ) < 1 := ht
        change (if (t : ℝ) < 1 then pt (r + t) else top b) = _
        simp only [ht', ite_false]⟩)
  source' := by simp
  target' := by simp

/-- The arc from a point of the line to an extra point is injective. -/
theorem injectivePtTop (r : ℝ) (b : Bool) : Injective (ptTop r b) := by
  let θ : Sp → ℝ := fun z ↦ Sum.elim (fun x ↦ x - r) (fun _ ↦ 1) z
  have hθ : ∀ u, θ (ptTop r b u) = u := by
    intro u
    change θ (if (u : ℝ) < 1 then pt (r + u) else top b) = u
    split_ifs with h
    · change r + (u : ℝ) - r = u; ring
    · change (1 : ℝ) = u; linarith [u.property.2, not_lt.1 h]
  intro s t hst
  exact Subtype.ext ((hθ s).symm.trans ((congrArg θ hst).trans (hθ t)))

/-- The arc between the two extra points. -/
noncomputable def topTop (b c : Bool) : Path (top b) (top c) where
  toFun t := if (t : ℝ) = 0 then top b else if (t : ℝ) < 1 then pt t else top c
  continuous_toFun := by
    refine continuousOfLine (g := fun t : unitInterval ↦ (t : ℝ)) continuous_subtypeVal
      (O := {t | 0 < (t : ℝ) ∧ (t : ℝ) < 1})
      ((isOpen_lt continuous_const continuous_subtypeVal).inter
        (isOpen_lt continuous_subtypeVal continuous_const))
      (fun t ht ↦ by simp [ht.1.ne', ht.2]) (fun t ht ↦ ?_)
    by_cases h0 : (t : ℝ) = 0
    · exact ⟨b, by simp [h0]⟩
    · have h1 : ¬ (t : ℝ) < 1 := fun h1 ↦ ht ⟨lt_of_le_of_ne t.property.1 (Ne.symm h0), h1⟩
      exact ⟨c, by simp [h0, h1]⟩
  source' := by simp
  target' := by simp

/-- The arc between two distinct extra points is injective. -/
theorem injectiveTopTop {b c : Bool} (hbc : b ≠ c) : Injective (topTop b c) := by
  classical
  let θ : Sp → ℝ := fun z ↦ Sum.elim (fun x ↦ x) (fun x ↦ if x = b then 0 else 1) z
  have hθ : ∀ u, θ (topTop b c u) = u := by
    intro u
    change θ (if (u : ℝ) = 0 then top b else if (u : ℝ) < 1 then pt u else top c) = u
    split_ifs with h0 h1
    · change (if b = b then (0 : ℝ) else 1) = u; simp [h0]
    · rfl
    · change (if c = b then (0 : ℝ) else 1) = u
      simp only [Ne.symm hbc, ite_false]
      linarith [u.property.2, not_lt.1 h1]
  intro s t hst
  exact Subtype.ext ((hθ s).symm.trans ((congrArg θ hst).trans (hθ t)))

/-- The segment of the line between two points. -/
noncomputable def seg (r s : ℝ) : Path (pt r) (pt s) where
  toFun u := pt (r + (u : ℝ) * (s - r))
  continuous_toFun := continuousPt.comp (by fun_prop)
  source' := by simp
  target' := by simp

/-- A segment between distinct points is injective. -/
theorem injectiveSeg {r s : ℝ} (h : r ≠ s) : Injective (seg r s) := by
  intro u v huv
  have : r + (u : ℝ) * (s - r) = r + (v : ℝ) * (s - r) := Sum.inl_injective huv
  exact Subtype.ext (mul_right_cancel₀ (sub_ne_zero.2 h.symm) (by linarith))

/-- The whole space is injectively path connected. -/
theorem arcConnectedSpaceUniv : InjectivelyPathConnectedSpace (univ : Set Sp) := by
  refine injectivelyPathConnectedSpace_of fun x _ y _ hxy ↦ ?_
  rcases eqPtOrTop x with ⟨r, rfl⟩ | ⟨b, rfl⟩ <;> rcases eqPtOrTop y with ⟨s, rfl⟩ | ⟨c, rfl⟩
  · exact ⟨seg r s, injectiveSeg fun h ↦ hxy (h ▸ rfl), fun _ ↦ mem_univ _⟩
  · exact ⟨ptTop r c, injectivePtTop r c, fun _ ↦ mem_univ _⟩
  · exact ⟨(ptTop s b).symm, (injectivePtTop s b).comp unitInterval.symm_bijective.injective,
      fun _ ↦ mem_univ _⟩
  · exact ⟨topTop b c, injectiveTopTop fun h ↦ hxy (h ▸ rfl), fun _ ↦ mem_univ _⟩

/-- The space is locally injectively path connected. -/
theorem locallyArcConnectedSpace : LocallyInjectivelyPathConnectedSpace Sp := by
  refine ⟨fun x U hU hx ↦ ?_⟩
  rcases eqPtOrTop x with ⟨r, rfl⟩ | ⟨b, rfl⟩
  · obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU.1 r hx
    refine ⟨pt '' Ioo (r - ε) (r + ε), isOpenMapPt _ isOpen_Ioo,
      ⟨r, ⟨by linarith, by linarith⟩, rfl⟩, ?_, ?_⟩
    · rintro _ ⟨s, hs, rfl⟩
      exact hball (by rw [Real.ball_eq_Ioo]; exact hs)
    · refine injectivelyPathConnectedSpace_of fun x hx y hy hxy ↦ ?_
      obtain ⟨a, ha, rfl⟩ := hx
      obtain ⟨c, hc, rfl⟩ := hy
      refine ⟨seg a c, injectiveSeg fun h ↦ hxy (h ▸ rfl), fun u ↦ ⟨_, ?_, rfl⟩⟩
      simpa [smul_eq_mul] using (convex_Ioo (r - ε) (r + ε)).add_smul_sub_mem ha hc u.property
  · rw [hU.2 ⟨b, hx⟩]
    exact ⟨univ, isOpen_univ, mem_univ _, subset_rfl, arcConnectedSpaceUniv⟩

/-- The two extra points are indistinguishable, so the space is not `T₀`. -/
theorem notT0Space : ¬ T0Space Sp := by
  intro h
  have : Inseparable (top false) (top true) := by
    refine inseparable_iff_forall_isOpen.2 fun U hU ↦ ⟨fun h ↦ ?_, fun h ↦ ?_⟩
    · rw [hU.2 ⟨_, h⟩]; exact mem_univ _
    · rw [hU.2 ⟨_, h⟩]; exact mem_univ _
  exact Bool.false_ne_true (Sum.inr_injective this.eq)

/-- The space has a countable dispersion set. -/
theorem hasCountableDispersionSet : HasCountableDispersionSet Sp := by
  refine ⟨⟨range (fun q : ℚ ↦ pt q) ∪ range top, (countable_range _).union (countable_range _),
    fun t ht htc ↦ ?_⟩⟩
  have hsub : t ⊆ range pt := by
    intro z hz
    rcases eqPtOrTop z with ⟨r, rfl⟩ | ⟨b, rfl⟩
    · exact ⟨r, rfl⟩
    · exact absurd (Or.inr ⟨b, rfl⟩) (ht hz)
  have himage : pt '' (pt ⁻¹' t) = t := image_preimage_eq_of_subset hsub
  have hpre : IsPreconnected (pt ⁻¹' t) := by
    rw [← isEmbeddingPt.isInducing.isPreconnected_image, himage]
    exact htc
  rw [← himage]
  refine Subsingleton.image ?_ _
  intro r hr s hs
  by_contra hne
  rcases lt_or_gt_of_ne hne with h | h
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    exact ht (hpre.Icc_subset hr hs ⟨hq1.le, hq2.le⟩) (Or.inl ⟨q, rfl⟩)
  · obtain ⟨q, hq1, hq2⟩ := exists_rat_btwn h
    exact ht (hpre.Icc_subset hs hr ⟨hq1.le, hq2.le⟩) (Or.inl ⟨q, rfl⟩)

end TopologyByExample.LineTwoTops

end

end _Consolidated_005

-- Source: TopologyByExample.Spaces.PuncturedInterval
section _Consolidated_006

/-!
# The open unit interval with its midpoint removed

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section
open Set Topology
namespace TopologyByExample.PuncturedInterval

/-- The exact subset in Example 32, item 5. -/
def subset : Set ℝ := Ioo 0 (1 / 2) ∪ Ioo (1 / 2) 1

/-- The punctured interval is the sum of two real lines. -/
def homeomorph : subset ≃ₜ ℝ ⊕ ℝ :=
  (SeparatedRealSubsets.cutHomeomorph (Ioo 0 (1 / 2)) (Ioo (1 / 2) 1) (1 / 2)
    (fun _ h ↦ h.2) (fun _ h ↦ h.1)).trans
      ((SeparatedRealSubsets.intervalReal 0 (1 / 2) (by norm_num)).sumCongr
        (SeparatedRealSubsets.intervalReal (1 / 2) 1 (by norm_num)))

end TopologyByExample.PuncturedInterval

end

end _Consolidated_006

-- Source: TopologyByExample.Spaces.RadialInterval
section _Consolidated_007

/-!
# The radial interval topology

The plane, here the complex numbers, in which a set is open when it meets every line through the
origin in a set open in that line (with its usual topology). Equivalently, the topology generated
by the open intervals of lines through the origin that miss the origin, together with the unions
over all lines through the origin of an open interval of each line about the origin.

We show that it is the *wedge of `𝔠` lines*: the space obtained from `ℝ × D`, where `D` is the
set of lines through the origin with the discrete topology, by collapsing `{0} × D` to a point.
The values of the space then follow from the theorems on collapsing a closed set
(`TopologyByExample.Theorems.CollapseQuotient`).

## Main definitions

* `TopologyByExample.RadialInterval`: the space.
* `TopologyByExample.RadialInterval.lineMap u`: the map `t ↦ t u` onto the line through the origin
  in direction `u`.
* `TopologyByExample.RadialInterval.Slope`: the lines through the origin, as a discrete space
  (named by their slopes, and the vertical line).
* `TopologyByExample.RadialInterval.Wedge`: the wedge of these lines.

## Main statements

* `TopologyByExample.RadialInterval.homeomorphWedge`: the space is homeomorphic to the wedge.
* Instances: `T1Space`, `PerfectlyNormalSpace`, `ParacompactSpace`, `BaireSpace`,
  `LocallyPathConnectedSpace`, `PathPreconnectedSpace`.
* `TopologyByExample.RadialInterval.not_firstCountableTopology`: the origin has no countable
  neighbourhood base.
* `TopologyByExample.RadialInterval.exists_closed_discrete_continuum_le`: the vertical line through
  `1` is closed and discrete.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal Complex

namespace TopologyByExample

/-- The **radial interval topology** on the plane `ℂ`. -/
def RadialInterval : Type := ℂ

namespace RadialInterval

/-- The identification of the plane with the space. -/
def toRI : ℂ ≃ RadialInterval := Equiv.refl ℂ

/-- The space is nonempty. -/
instance : Nonempty RadialInterval := ⟨toRI 0⟩

@[simp] theorem toRI_symm_toRI (z : ℂ) : toRI.symm (toRI z) = z := rfl

/-- The map `t ↦ t u` from the real line onto the line through the origin in direction `u`. -/
def lineMap (u : ℂ) (t : ℝ) : RadialInterval := toRI (t * u)

/-- The radial interval topology: the finest topology making each map `t ↦ t u`, `u ≠ 0`,
continuous. A set is open exactly when it meets every line through the origin in an open set of
the line. -/
instance : TopologicalSpace RadialInterval :=
  ⨆ u : {u : ℂ // u ≠ 0}, coinduced (lineMap u) inferInstance

theorem isOpen_iff {s : Set RadialInterval} :
    IsOpen s ↔ ∀ u : ℂ, u ≠ 0 → IsOpen (lineMap u ⁻¹' s) := by
  change IsOpen[⨆ u : {u : ℂ // u ≠ 0}, coinduced (lineMap u) inferInstance] s ↔ _
  rw [isOpen_iSup_iff]
  simp only [isOpen_coinduced, Subtype.forall]

theorem continuous_lineMap {u : ℂ} (hu : u ≠ 0) : Continuous (lineMap u) :=
  continuous_iff_coinduced_le.2 (le_iSup (fun u : {u : ℂ // u ≠ 0} ↦
    coinduced (lineMap u) inferInstance) ⟨u, hu⟩)

/-- A map out of the space is continuous when its composite with each `t ↦ t u` is. -/
theorem continuous_of_lineMap {Y : Type*} [TopologicalSpace Y] {g : RadialInterval → Y}
    (h : ∀ u : ℂ, u ≠ 0 → Continuous (g ∘ lineMap u)) : Continuous g :=
  continuous_iSup_dom.2 fun u ↦ continuous_coinduced_dom.2 (h u u.property)

/-! ### Lines through the origin -/

/-- The lines through the origin: the line of slope `s`, and the vertical line. -/
inductive Slope : Type
  /-- The vertical line. -/
  | vertical : Slope
  /-- The line of slope `s`. -/
  | slope (s : ℝ) : Slope

/-- The lines through the origin form a discrete space. -/
instance : TopologicalSpace Slope := ⊥

instance : DiscreteTopology Slope := ⟨rfl⟩

theorem injective_slope : Function.Injective Slope.slope := fun _ _ h ↦ Slope.slope.inj h

/-- A discrete space is locally path connected. -/
instance : LocallyPathConnectedSpace Slope :=
  LocallyPathConnectedSpace.of_bases (fun x ↦ (nhds_discrete Slope).symm ▸ hasBasis_pure x)
    fun _ _ _ ↦ isPathConnected_singleton _

instance : Infinite Slope := Infinite.of_injective _ injective_slope

/-- A direction vector of each line through the origin. -/
def dir : Slope → ℂ
  | .vertical => I
  | .slope s => 1 + s * I

theorem dir_ne_zero : ∀ d : Slope, dir d ≠ 0
  | .vertical => I_ne_zero
  | .slope s => fun h ↦ by
    have := congrArg Complex.re h
    simp [dir] at this

/-- The set `{0} × D` of `ℝ × D` collapsed in the wedge. -/
def zeroSet : Set (ℝ × Slope) := {p | p.1 = 0}

@[simp] theorem mem_zeroSet {p : ℝ × Slope} : p ∈ zeroSet ↔ p.1 = 0 := Iff.rfl

theorem zeroSet_eq : zeroSet = {0} ×ˢ (Set.univ : Set Slope) := by
  ext p
  simp

theorem isClosed_zeroSet : IsClosed zeroSet := by
  rw [zeroSet_eq]
  exact isClosed_singleton.prod isClosed_univ

theorem interior_zeroSet : interior zeroSet = ∅ := by
  rw [zeroSet_eq, interior_prod_eq, interior_singleton, Set.empty_prod]

theorem infinite_zeroSet : zeroSet.Infinite := by
  have : Function.Injective fun d : Slope ↦ ((0 : ℝ), d) := fun _ _ h ↦ (Prod.mk.inj h).2
  refine (infinite_range_of_injective this).mono ?_
  rintro _ ⟨d, rfl⟩
  rfl

theorem isDiscrete_zeroSet : IsDiscrete zeroSet := by
  rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
  rintro ⟨⟨t, d⟩, ht⟩
  rw [mem_zeroSet] at ht
  refine isOpen_induced_iff.2 ⟨Set.univ ×ˢ {d}, isOpen_univ.prod (isOpen_discrete _), ?_⟩
  ext ⟨⟨t', d'⟩, ht'⟩
  rw [mem_zeroSet] at ht'
  simp only [mem_preimage, mem_prod, mem_univ, mem_singleton_iff, true_and, Subtype.mk.injEq,
    Prod.mk.injEq]
  dsimp only at ht ht'
  rw [ht, ht']
  simp

/-- The **wedge of `𝔠` lines**: `ℝ × D`, `D` the discrete space of lines through the origin, with
`{0} × D` collapsed to a point. -/
abbrev Wedge : Type := Collapse zeroSet

/-- The map `ℝ × D → ℂ`, `(t, d) ↦ t · dir d`. -/
def toPlane (p : ℝ × Slope) : RadialInterval := lineMap (dir p.2) p.1

theorem continuous_toPlane : Continuous toPlane :=
  continuous_prod_of_discrete_right.2 fun d ↦ continuous_lineMap (dir_ne_zero d)

/-- The map from the wedge to the plane. -/
def fromWedge : Wedge → RadialInterval :=
  Quotient.lift toPlane fun p q h ↦ by
    rcases h with rfl | ⟨hp, hq⟩
    · rfl
    · rw [mem_zeroSet] at hp hq
      simp [toPlane, lineMap, hp, hq]

/-- The map from the plane to the wedge. -/
noncomputable def toWedge (z : RadialInterval) : Wedge := by
  classical
  exact if (toRI.symm z).re = 0 then Collapse.mk zeroSet ((toRI.symm z).im, .vertical)
    else Collapse.mk zeroSet ((toRI.symm z).re, .slope ((toRI.symm z).im / (toRI.symm z).re))

theorem fromWedge_mk (p : ℝ × Slope) : fromWedge (Collapse.mk zeroSet p) = toPlane p := rfl

theorem toWedge_toRI (z : ℂ) : toWedge (toRI z) = if z.re = 0 then
    Collapse.mk zeroSet (z.im, .vertical) else Collapse.mk zeroSet (z.re, .slope (z.im / z.re)) :=
  rfl

theorem toWedge_lineMap {u : ℂ} (t : ℝ) :
    toWedge (lineMap u t) = if u.re = 0 then Collapse.mk zeroSet (t * u.im, .vertical)
      else Collapse.mk zeroSet (t * u.re, .slope (u.im / u.re)) := by
  have h0 : ∀ d, Collapse.mk zeroSet ((0 : ℝ), Slope.vertical) = Collapse.mk zeroSet (0, d) :=
    fun d ↦ Collapse.mk_eq_mk_of_mem rfl rfl
  rw [lineMap, toWedge_toRI, re_ofReal_mul, im_ofReal_mul]
  by_cases hre : u.re = 0
  · simp [hre]
  · simp only [hre, ite_false]
    by_cases ht : t = 0
    · subst ht
      simpa using h0 _
    · simp only [mul_eq_zero, ht, hre, or_self, ite_false]
      congr 3
      field_simp

/-- The radial interval topology is homeomorphic to the wedge of `𝔠` lines. -/
noncomputable def homeomorphWedge : RadialInterval ≃ₜ Wedge where
  toFun := toWedge
  invFun := fromWedge
  left_inv z := by
    obtain ⟨z, rfl⟩ := toRI.surjective z
    rw [toWedge_toRI]
    split_ifs with h
    · rw [fromWedge_mk, toPlane, lineMap]
      congr 1
      apply Complex.ext <;> simp [dir, h]
    · rw [fromWedge_mk, toPlane, lineMap]
      congr 1
      apply Complex.ext <;> simp [dir]
      field_simp
  right_inv q := by
    obtain ⟨⟨t, d⟩, rfl⟩ := Collapse.surjective_mk q
    rw [fromWedge_mk, toPlane, toWedge_lineMap]
    cases d with
    | vertical => simp [dir]
    | slope s => simp [dir]
  continuous_toFun := by
    refine continuous_of_lineMap fun u hu ↦ ?_
    have : toWedge ∘ lineMap u = fun t ↦ if u.re = 0 then
        Collapse.mk zeroSet (t * u.im, .vertical)
        else Collapse.mk zeroSet (t * u.re, .slope (u.im / u.re)) :=
      funext toWedge_lineMap
    rw [this]
    split_ifs
    · exact Collapse.continuous_mk.comp (by fun_prop)
    · exact Collapse.continuous_mk.comp (by fun_prop)
  continuous_invFun := Collapse.isQuotientMap_mk.continuous_iff.2 continuous_toPlane

/-- The radial interval topology is homeomorphic to the wedge of the lines through the origin. -/
theorem nonempty_homeomorph_wedge : Nonempty (RadialInterval ≃ₜ Wedge) := ⟨homeomorphWedge⟩

/-! ### The wedge -/

instance : MetrizableSpace (ℝ × Slope) := inferInstance

theorem wedge_props :
    T1Space Wedge ∧ PerfectlyNormalSpace Wedge ∧ ParacompactSpace Wedge :=
  Collapse.metrizable_collapse isClosed_zeroSet

/-! ### Values -/

/-- The space is T₁. -/
instance : T1Space RadialInterval :=
  (Homeomorph.t1Space_iff homeomorphWedge).2 wedge_props.1

/-- The space is perfectly normal. -/
instance : PerfectlyNormalSpace RadialInterval :=
  (Homeomorph.perfectlyNormalSpace_iff homeomorphWedge).2 wedge_props.2.1

/-- The space is paracompact. -/
instance : ParacompactSpace RadialInterval :=
  (Homeomorph.paracompactSpace_iff homeomorphWedge).2 wedge_props.2.2

/-- The space is a Baire space. -/
instance : BaireSpace RadialInterval :=
  (Homeomorph.baireSpace_iff homeomorphWedge).2
    (Collapse.baireSpace isClosed_zeroSet interior_zeroSet)

/-- The space is locally path connected. -/
instance : LocallyPathConnectedSpace RadialInterval :=
  have : LocallyPathConnectedSpace ℝ :=
    LocallyPathConnectedSpace.of_bases (fun _ ↦ Metric.nhds_basis_ball)
      fun x _ hr ↦ (convex_ball x _).isPathConnected (Metric.nonempty_ball.2 hr)
  (Homeomorph.locallyPathConnectedSpace_iff homeomorphWedge).2
    (inferInstanceAs (LocallyPathConnectedSpace (Quotient (collapseSetoid zeroSet))))

/-- The space is path connected: each point is joined to the origin along its line. -/
instance : PathPreconnectedSpace RadialInterval := by
  have h : ∀ z : RadialInterval, Joined z (toRI 0) := fun z ↦ by
    obtain ⟨z, rfl⟩ := toRI.surjective z
    by_cases hz : z = 0
    · rw [hz]
    · let γ : Path (toRI 0) (toRI z) :=
        { toFun := fun t ↦ lineMap z t
          continuous_toFun := (continuous_lineMap hz).comp continuous_subtypeVal
          source' := by simp [lineMap]
          target' := by simp [lineMap] }
      exact ⟨γ.symm⟩
  exact ⟨fun x y ↦ (h x).trans (h y).symm⟩

/-- The origin has no countable neighbourhood base. -/
theorem not_firstCountableTopology : ¬FirstCountableTopology RadialInterval := fun h ↦
  Collapse.not_firstCountableTopology isClosed_zeroSet subset_rfl infinite_zeroSet
    isClosed_zeroSet isDiscrete_zeroSet (by rw [interior_zeroSet]; exact disjoint_empty _)
    ((Homeomorph.firstCountableTopology_iff homeomorphWedge).1 h)

/-- A set meeting every line through the origin in at most one point is closed. -/
theorem isClosed_of_subsingleton {s : Set RadialInterval}
    (hs : ∀ u : ℂ, u ≠ 0 → (lineMap u ⁻¹' s).Subsingleton) : IsClosed s := by
  rw [← isOpen_compl_iff, isOpen_iff]
  intro u hu
  rw [preimage_compl, isOpen_compl_iff]
  exact (hs u hu).isClosed

/-- The vertical line through `1` meets every line through the origin in at most one point. -/
theorem subsingleton_preimage_line {u : ℂ} (hu : u ≠ 0) :
    (lineMap u ⁻¹' range fun t : ℝ ↦ toRI (1 + t * I)).Subsingleton := by
  have := hu
  rintro s ⟨a, ha⟩ t ⟨b, hb⟩
  have ha' := congrArg Complex.re (toRI.injective ha)
  have hb' := congrArg Complex.re (toRI.injective hb)
  simp only [add_re, one_re, mul_re, ofReal_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
    sub_self, add_zero] at ha' hb'
  have hre : u.re ≠ 0 := by
    intro h
    rw [h] at hb'
    linarith
  exact mul_right_cancel₀ hre (by linarith)

/-- The vertical line through `1` is a closed discrete set of cardinality `𝔠`. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set RadialInterval, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s := by
  set s := range fun t : ℝ ↦ toRI (1 + t * I)
  have hsub : ∀ t ⊆ s, IsClosed t := fun t hts ↦
    isClosed_of_subsingleton fun u hu ↦ (subsingleton_preimage_line hu).anti
      (preimage_mono hts)
  refine ⟨s, hsub s subset_rfl, ?_, ?_⟩
  · rw [isDiscrete_iff_discreteTopology, discreteTopology_iff_isOpen_singleton]
    intro p
    refine isOpen_induced_iff.2 ⟨(s \ {p.val})ᶜ, (hsub _ sdiff_subset).isOpen_compl, ?_⟩
    ext q
    simp [Subtype.ext_iff]
  · have hinj : Function.Injective fun t : ℝ ↦ toRI (1 + t * I) := fun a b h ↦ by
      simpa using congrArg Complex.im (toRI.injective h)
    rw [mk_range_eq _ hinj, mk_real]

end RadialInterval

end TopologyByExample

end

end _Consolidated_007

-- Source: TopologyByExample.Spaces.RadialMetric
section _Consolidated_008

/-!
# The radial metric

The plane, here the complex numbers, with the *radial metric*: the distance between two points on
a common line through the origin is their Euclidean distance, and between any other two points it
is the sum of their distances from the origin. Every journey runs along lines through the origin.

## Main definitions

* `TopologyByExample.RadialMetric.Coll`: two points lie on a common line through the origin.
* `TopologyByExample.RadialMetric`: the space, with its metric.
* `TopologyByExample.RadialMetric.toRad`: the identification of `ℂ` with the space.

## Main statements

* `TopologyByExample.RadialMetric.instCompleteSpace`: the metric is complete.
* `TopologyByExample.RadialMetric.isPathConnected_ball`: every ball is path connected; so the
  space is path connected and locally path connected.
* `TopologyByExample.RadialMetric.exists_closed_discrete_continuum_le`: the vertical line through
  `1` is closed and discrete.
* `TopologyByExample.RadialMetric.not_weaklyLocallyCompactSpace`: the origin has no compact
  neighbourhood.
* `TopologyByExample.RadialMetric.isometry_line`: each line through the origin carries the
  Euclidean metric.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal Complex

namespace TopologyByExample

/-- The **radial metric** space: the plane `ℂ` with the radial metric. -/
def RadialMetric : Type := ℂ

namespace RadialMetric

/-- The identification of the plane with the radial metric space. -/
def toRad : ℂ ≃ RadialMetric := Equiv.refl ℂ

/-- The space is nonempty. -/
instance : Nonempty RadialMetric := ⟨toRad 0⟩

/-- The points `x` and `y` lie on a common line through the origin. -/
def Coll (x y : ℂ) : Prop := x.re * y.im = x.im * y.re

theorem coll_comm {x y : ℂ} : Coll x y ↔ Coll y x := by
  unfold Coll
  constructor <;> intro h <;> linarith

theorem coll_self (x : ℂ) : Coll x x := by
  unfold Coll
  ring

theorem coll_zero_right (x : ℂ) : Coll x 0 := by simp [Coll]

theorem coll_zero_left (x : ℂ) : Coll 0 x := by simp [Coll]

/-- Collinearity with the origin is transitive through a point other than the origin. -/
theorem Coll.trans {x y z : ℂ} (hxy : Coll x y) (hyz : Coll y z) (hy : y ≠ 0) : Coll x z := by
  unfold Coll at *
  have h1 : y.re * (x.re * z.im - x.im * z.re) = 0 := by
    linear_combination x.re * hyz + z.re * hxy
  have h2 : y.im * (x.re * z.im - x.im * z.re) = 0 := by
    linear_combination z.im * hxy + x.im * hyz
  by_cases hre : y.re = 0
  · have him : y.im ≠ 0 := fun him ↦ hy (Complex.ext hre him)
    have := (mul_eq_zero.1 h2).resolve_left him
    linarith
  · have := (mul_eq_zero.1 h1).resolve_left hre
    linarith

/-- The points of a segment between two points on a common line through the origin lie on that
line. -/
theorem coll_segment {a b : ℂ} (h : Coll a b) (s t : ℝ) :
    Coll (a + s * (b - a)) (a + t * (b - a)) := by
  unfold Coll at *
  simp only [add_re, mul_re, ofReal_re, sub_re, ofReal_im, sub_im, zero_mul, sub_zero, add_im,
    mul_im]
  linear_combination (t - s) * h

/-- The radial distance on the plane. -/
noncomputable def rdist (x y : ℂ) : ℝ := by
  classical exact if Coll x y then ‖x - y‖ else ‖x‖ + ‖y‖

theorem rdist_of_coll {x y : ℂ} (h : Coll x y) : rdist x y = ‖x - y‖ := by simp [rdist, h]

theorem rdist_of_not_coll {x y : ℂ} (h : ¬Coll x y) : rdist x y = ‖x‖ + ‖y‖ := by
  simp [rdist, h]

theorem norm_sub_le_rdist (x y : ℂ) : ‖x - y‖ ≤ rdist x y := by
  by_cases h : Coll x y
  · rw [rdist_of_coll h]
  · rw [rdist_of_not_coll h]
    exact norm_sub_le x y

theorem rdist_le_norm_add (x y : ℂ) : rdist x y ≤ ‖x‖ + ‖y‖ := by
  by_cases h : Coll x y
  · rw [rdist_of_coll h]
    exact norm_sub_le x y
  · rw [rdist_of_not_coll h]

theorem rdist_comm (x y : ℂ) : rdist x y = rdist y x := by
  by_cases h : Coll x y
  · rw [rdist_of_coll h, rdist_of_coll (coll_comm.1 h), norm_sub_rev]
  · rw [rdist_of_not_coll h, rdist_of_not_coll (fun h' ↦ h (coll_comm.1 h')), add_comm]

theorem rdist_zero_right (x : ℂ) : rdist x 0 = ‖x‖ := by
  rw [rdist_of_coll (coll_zero_right x), sub_zero]

theorem rdist_triangle (x y z : ℂ) : rdist x z ≤ rdist x y + rdist y z := by
  by_cases hxz : Coll x z
  · rw [rdist_of_coll hxz]
    calc ‖x - z‖ ≤ ‖x - y‖ + ‖y - z‖ := norm_sub_le_norm_sub_add_norm_sub x y z
      _ ≤ rdist x y + rdist y z := add_le_add (norm_sub_le_rdist x y) (norm_sub_le_rdist y z)
  · rw [rdist_of_not_coll hxz]
    by_cases hxy : Coll x y
    · by_cases hyz : Coll y z
      · have hy : y = 0 := by
          by_contra hy
          exact hxz (hxy.trans hyz hy)
        subst hy
        rw [rdist_zero_right, rdist_comm, rdist_zero_right]
      · rw [rdist_of_not_coll hyz]
        have := norm_sub_le_rdist x y
        have := norm_sub_norm_le x y
        linarith [norm_sub_le_rdist x y, norm_nonneg y]
    · rw [rdist_of_not_coll hxy]
      have h1 := norm_sub_le_rdist y z
      have h2 := norm_sub_norm_le z y
      rw [norm_sub_rev] at h2
      linarith

/-- The radial metric. -/
noncomputable instance : MetricSpace RadialMetric where
  dist x y := rdist (toRad.symm x) (toRad.symm y)
  dist_self x := by simp [rdist_of_coll (coll_self _)]
  dist_comm x y := rdist_comm _ _
  dist_triangle x y z := rdist_triangle _ _ _
  eq_of_dist_eq_zero {x y} h := by
    have h' : ‖toRad.symm x - toRad.symm y‖ = 0 :=
      le_antisymm ((norm_sub_le_rdist _ _).trans_eq h) (norm_nonneg _)
    exact toRad.symm.injective (sub_eq_zero.1 (norm_eq_zero.1 h'))

theorem dist_eq (x y : ℂ) : dist (toRad x) (toRad y) = rdist x y := rfl

theorem dist_zero (x : ℂ) : dist (toRad x) (toRad 0) = ‖x‖ := rdist_zero_right x

/-- The identification with the Euclidean plane is continuous (indeed `1`-Lipschitz). -/
theorem continuous_symm_toRad : Continuous toRad.symm :=
  LipschitzWith.continuous (K := 1) <| LipschitzWith.of_dist_le_mul fun x y ↦ by
    simp only [NNReal.coe_one, one_mul, dist_eq_norm]
    exact norm_sub_le_rdist (toRad.symm x) (toRad.symm y)

/-! ### Completeness -/

/-- The radial metric is complete. -/
instance instCompleteSpace : CompleteSpace RadialMetric := by
  refine Metric.complete_of_cauchySeq_tendsto fun u hu ↦ ?_
  set v : ℕ → ℂ := fun n ↦ toRad.symm (u n)
  have hv : CauchySeq v := by
    refine Metric.cauchySeq_iff.2 fun ε hε ↦ ?_
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.1 hu ε hε
    exact ⟨N, fun m hm n hn ↦ (dist_eq_norm _ _).trans_lt
      ((norm_sub_le_rdist _ _).trans_lt (hN m hm n hn))⟩
  obtain ⟨a, ha⟩ := cauchySeq_tendsto_of_complete hv
  refine ⟨toRad a, ?_⟩
  by_cases ha0 : a = 0
  · subst ha0
    rw [tendsto_iff_dist_tendsto_zero]
    have : (fun n ↦ dist (u n) (toRad 0)) = fun n ↦ ‖v n‖ := funext fun n ↦ dist_zero (v n)
    rw [this]
    simpa using ha.norm
  · have hpos : 0 < ‖a‖ / 2 := by positivity
    obtain ⟨N₁, hN₁⟩ := Metric.cauchySeq_iff.1 hu _ hpos
    have hnorm : ∀ᶠ n in atTop, ‖a‖ / 2 < ‖v n‖ :=
      (continuous_norm.tendsto a).comp ha |>.eventually (lt_mem_nhds (by linarith))
    obtain ⟨N₂, hN₂⟩ := eventually_atTop.1 hnorm
    set N := max N₁ N₂
    have hcoll : ∀ n ≥ N, Coll (v N) (v n) := by
      intro n hn
      by_contra h
      have := hN₁ N (le_max_left _ _) n (le_trans (le_max_left _ _) hn)
      change rdist _ _ < _ at this
      rw [rdist_of_not_coll h] at this
      linarith [hN₂ N (le_max_right _ _), hN₂ n (le_trans (le_max_right _ _) hn)]
    have hvN : v N ≠ 0 := by
      intro h
      have := hN₂ N (le_max_right _ _)
      rw [h, norm_zero] at this
      linarith
    have haN : Coll (v N) a := by
      have hclosed : IsClosed {z : ℂ | Coll (v N) z} :=
        isClosed_eq (by fun_prop) (by fun_prop)
      exact hclosed.mem_of_tendsto ha (eventually_atTop.2 ⟨N, hcoll⟩)
    have hcoll' : ∀ n ≥ N, Coll (v n) a := fun n hn ↦
      (coll_comm.1 (hcoll n hn)).trans haN hvN
    rw [tendsto_iff_dist_tendsto_zero]
    have hsub : Tendsto (fun n ↦ ‖v n - a‖) atTop (𝓝 0) := by
      simpa using (ha.sub_const a).norm
    refine hsub.congr' (eventually_atTop.2 ⟨N, fun n hn ↦ ?_⟩)
    change ‖v n - a‖ = rdist (v n) a
    rw [rdist_of_coll (hcoll' n hn)]

/-! ### Segments and paths -/

/-- The point `a + t (b - a)` of the line through `a` and `b`. -/
def seg (a b : ℂ) (t : ℝ) : ℂ := a + t * (b - a)

theorem dist_seg {a b : ℂ} (h : Coll a b) (s t : ℝ) :
    dist (toRad (seg a b s)) (toRad (seg a b t)) = |s - t| * ‖b - a‖ := by
  unfold seg
  rw [dist_eq, rdist_of_coll (coll_segment h s t)]
  rw [show a + s * (b - a) - (a + t * (b - a)) = ((s - t : ℝ) : ℂ) * (b - a) by push_cast; ring,
    norm_mul, norm_real, Real.norm_eq_abs]

/-- A segment between two points on a common line through the origin is continuous for the radial
metric. -/
theorem continuous_seg {a b : ℂ} (h : Coll a b) : Continuous fun t ↦ toRad (seg a b t) :=
  LipschitzWith.continuous (K := ‖b - a‖₊) <| LipschitzWith.of_dist_le_mul fun s t ↦ by
    rw [dist_seg h, Real.dist_eq, coe_nnNorm, mul_comm]

/-- The path along the segment from `a` to `b`, for points on a common line through the
origin. -/
noncomputable def segPath {a b : ℂ} (h : Coll a b) : Path (toRad a) (toRad b) where
  toFun t := toRad (seg a b t)
  continuous_toFun := (continuous_seg h).comp continuous_subtypeVal
  source' := by simp [seg]
  target' := by simp [seg]

theorem segPath_apply {a b : ℂ} (h : Coll a b) (t : unitInterval) :
    segPath h t = toRad (seg a b t) := rfl

/-- Every ball is path connected: each of its points is joined to the centre inside it, directly
or through the origin. -/
theorem isPathConnected_ball (x : RadialMetric) {r : ℝ} (hr : 0 < r) :
    IsPathConnected (Metric.ball x r) := by
  obtain ⟨c, rfl⟩ := toRad.surjective x
  refine ⟨toRad c, Metric.mem_ball_self hr, fun {y} hy ↦ ?_⟩
  obtain ⟨y, rfl⟩ := toRad.surjective y
  rw [Metric.mem_ball, dist_comm, dist_eq] at hy
  have hcy : ∀ t : unitInterval, (t : ℝ) * ‖y - c‖ ≤ ‖y - c‖ := fun t ↦
    mul_le_of_le_one_left (norm_nonneg _) t.property.2
  by_cases h : Coll c y
  · refine ⟨segPath h, fun t ↦ ?_⟩
    rw [segPath_apply, Metric.mem_ball, dist_comm, show toRad c = toRad (seg c y 0) by simp [seg],
      dist_seg h, zero_sub, abs_neg, abs_of_nonneg t.property.1]
    rw [rdist_of_coll h, norm_sub_rev] at hy
    exact (hcy t).trans_lt hy
  · rw [rdist_of_not_coll h] at hy
    have h1 : JoinedIn (Metric.ball (toRad c) r) (toRad c) (toRad 0) := by
      refine ⟨segPath (coll_zero_right c), fun t ↦ ?_⟩
      rw [segPath_apply, Metric.mem_ball, dist_comm,
        show toRad c = toRad (seg c 0 0) by simp [seg], dist_seg (coll_zero_right c), zero_sub,
        abs_neg, abs_of_nonneg t.property.1, zero_sub, norm_neg]
      have := mul_le_of_le_one_left (norm_nonneg c) t.property.2
      linarith [norm_nonneg y]
    have h2 : JoinedIn (Metric.ball (toRad c) r) (toRad 0) (toRad y) := by
      refine ⟨segPath (coll_zero_left y), fun t ↦ ?_⟩
      rw [segPath_apply, Metric.mem_ball, dist_comm, dist_eq]
      refine (rdist_le_norm_add _ _).trans_lt ?_
      rw [seg, zero_add, sub_zero, norm_mul, norm_real, Real.norm_eq_abs,
        abs_of_nonneg t.property.1]
      have := mul_le_of_le_one_left (norm_nonneg y) t.property.2
      linarith
    exact h1.trans h2

/-- The space is locally path connected. -/
instance : LocallyPathConnectedSpace RadialMetric :=
  LocallyPathConnectedSpace.of_bases (fun _ ↦ Metric.nhds_basis_ball)
    fun x _ hr ↦ isPathConnected_ball x hr

/-- The space is path connected: every point is joined to the origin along a segment. -/
instance : PathPreconnectedSpace RadialMetric := by
  have h : ∀ x : RadialMetric, Joined x (toRad 0) := fun x ↦ by
    obtain ⟨x, rfl⟩ := toRad.surjective x
    exact ⟨segPath (coll_zero_right x)⟩
  exact ⟨fun x y ↦ (h x).trans (h y).symm⟩

/-! ### Closed discrete sets and local compactness -/

/-- The points `1 + s i` and `1 + t i`, for `s ≠ t`, are not on a common line through the
origin. -/
theorem not_coll_line {s t : ℝ} (h : s ≠ t) : ¬Coll (1 + s * I) (1 + t * I) := by
  simp only [Coll, add_re, one_re, mul_re, ofReal_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
    sub_self, add_zero, add_im, one_im, mul_im, zero_add, one_mul]
  intro h'
  exact h h'.symm

/-- The vertical line through `1` is a closed discrete set of cardinality `𝔠`: its points are at
distance at least `2` from each other. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set RadialMetric, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  exists_closed_discrete_continuum_le_of_pairwise_le_dist two_pos
    (f := fun t : ℝ ↦ toRad (1 + t * I)) (toRad.injective.comp injective_one_add_mul_I)
    fun s t h ↦ by
      rw [dist_eq, rdist_of_not_coll (not_coll_line h)]
      linarith [one_le_norm_one_add_mul_I s, one_le_norm_one_add_mul_I t]

/-- The origin has no compact neighbourhood. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace RadialMetric := by
  intro h
  obtain ⟨K, hK, hK0⟩ := h.exists_compact_mem_nhds (toRad 0)
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hK0
  set c : ℝ := ε / 4 with hcε
  have hc : 0 < c := by positivity
  let f : ℕ → RadialMetric := fun n ↦ toRad ((c : ℂ) + (c / (n + 1) : ℝ) * I)
  have hf : Function.Injective f := toRad.injective.comp (injective_seq hc)
  refine not_subset_isCompact_of_pairwise_le_dist (s := range f) (ε := 2 * c) (by positivity)
    ?_ (infinite_range_of_injective hf) hK ?_
  · rintro _ ⟨m, rfl⟩ _ ⟨n, rfl⟩ hmn
    have hne : (m : ℝ) ≠ n := fun h ↦ hmn (by rw [Nat.cast_injective h])
    have hnc : ¬Coll ((c : ℂ) + (c / (m + 1) : ℝ) * I) ((c : ℂ) + (c / (n + 1) : ℝ) * I) := by
      simp only [Coll, add_re, ofReal_re, mul_re, I_re, mul_zero, ofReal_im, I_im, mul_one,
        sub_self, add_zero, add_im, mul_im, zero_add]
      intro h'
      have h'' : c * (c / (n + 1)) = c * (c / (m + 1)) := by linarith
      have := mul_left_cancel₀ hc.ne' h''
      rw [div_eq_div_iff (by positivity) (by positivity)] at this
      have h3 : c * ((n : ℝ) + 1 - (m + 1)) = 0 := by linarith
      rcases mul_eq_zero.1 h3 with h4 | h4
      · exact hc.ne' h4
      · exact hne (by linarith)
    change 2 * c ≤ dist (toRad ((c : ℂ) + (c / (m + 1) : ℝ) * I))
      (toRad ((c : ℂ) + (c / (n + 1) : ℝ) * I))
    rw [dist_eq, rdist_of_not_coll hnc]
    linarith [(norm_bounds_seq hc m).1, (norm_bounds_seq hc n).1]
  · rintro _ ⟨n, rfl⟩
    refine hball ?_
    rw [Metric.mem_ball, dist_zero]
    linarith [(norm_bounds_seq hc n).2]

/-! ### Lines through the origin -/

/-- Each line through the origin carries the Euclidean metric: for a unit vector `u`, the map
`t ↦ t u` from the real line is an isometry. -/
theorem isometry_line {u : ℂ} (hu : ‖u‖ = 1) : Isometry fun t : ℝ ↦ toRad (t * u) := by
  refine Isometry.of_dist_eq fun s t ↦ ?_
  have h := dist_seg (coll_zero_left u) s t
  simp only [seg, zero_add, sub_zero, hu, mul_one] at h
  rw [h, Real.dist_eq]

end RadialMetric

end TopologyByExample

end

end _Consolidated_008

-- Source: TopologyByExample.Spaces.RadialPlane
section _Consolidated_009

/-!
# The radial plane

In this file we define `TopologyByExample.RadialPlane`, the plane with the *radial* (or *core*)
topology: a set `U` is open if it meets every line `L` in a set open in `L` with its Euclidean
topology; equivalently, every point of `U` lies, on each line through it, in an open segment
contained in `U`. It is the finest topology for which every map `t ↦ p + t • v` from `ℝ` is
continuous, and we define it as such: the supremum of the topologies coinduced by these maps.

## Main results

* `TopologyByExample.RadialPlane.continuous_line`: every line is continuous.
* `TopologyByExample.RadialPlane.continuous_toPlane`: the topology is finer than the Euclidean one,
  so the space is submetrizable, hence Hausdorff.
* `TopologyByExample.RadialPlane.baireSpace`: the radial plane is a Baire space, by
  `TopologyByExample.baireSpace_of_continuous_horizontal_vertical`.
* `TopologyByExample.RadialPlane.isClosed_isDiscrete_of_finite_line`: a set meeting every line in a
  finite set is closed and discrete; so the unit circle is a closed discrete set of cardinality `𝔠`.
* `TopologyByExample.RadialPlane.dense_image_prod`: a product of dense sets of reals is dense; so
  the space is separable.
* `TopologyByExample.RadialPlane.not_frechetUrysohnSpace`: the origin is in the closure of the dense
  set of points `(a, √2 + r)`, `a, r` rational, `a ≠ 0`, but is not the limit of a sequence of them:
  each line through the origin contains at most one of them, so the range of a sequence of them
  tending to the origin in the Euclidean plane is closed.
* `TopologyByExample.RadialPlane.not_semiregularSpace`: by the Baire category theorem for the
  slopes of the lines through the origin, the closure of an open set containing the origin contains
  an open sector at the origin; but a sequence of points tending to the origin along distinct lines
  with a dense set of slopes is closed and meets every such sector.
* Path connectedness and local path connectedness, through segments.

## References

* π-Base, space S000175 (Radial plane).

## Tags

radial plane, radial topology, core topology, Baire space, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter Topology Function TopologicalSpace
open scoped Cardinal

namespace TopologyByExample

/-- The radial topology on the plane: the finest topology in which every map `t ↦ p + t • v` from
`ℝ` is continuous. A set is open in it iff it meets every line in a relatively open set. -/
@[instance_reducible]
def radialTopology : TopologicalSpace (ℝ × ℝ) :=
  ⨆ (p : ℝ × ℝ) (v : ℝ × ℝ), coinduced (fun t : ℝ ↦ p + t • v) inferInstance

/-- The radial plane: the plane with the radial topology, in which a set is open iff it meets
every line in a set open in that line. -/
def RadialPlane : Type := ℝ × ℝ

namespace RadialPlane

/-- The radial topology. -/
instance : TopologicalSpace RadialPlane := radialTopology

/-- The point of the plane under a point of the radial plane. -/
def toPlane (p : RadialPlane) : ℝ × ℝ := p

/-- The point of the radial plane over a point of the plane. -/
def ofPlane (q : ℝ × ℝ) : RadialPlane := q

/-- `toPlane` is a left inverse of `ofPlane`. -/
@[simp]
theorem toPlane_ofPlane (q : ℝ × ℝ) : toPlane (ofPlane q) = q := rfl

/-- `ofPlane` is a left inverse of `toPlane`. -/
@[simp]
theorem ofPlane_toPlane (p : RadialPlane) : ofPlane (toPlane p) = p := rfl

/-- `ofPlane` is injective. -/
theorem ofPlane_injective : Injective ofPlane := fun _ _ h ↦ h

/-- The radial plane is nonempty. -/
instance : Nonempty RadialPlane := ⟨ofPlane 0⟩

/-- The line through `p` in the direction `v`, as a map from `ℝ` into the radial plane. -/
def line (p v : ℝ × ℝ) (t : ℝ) : RadialPlane := ofPlane (p + t • v)

/-- The point of the plane under a point of a line. -/
@[simp]
theorem toPlane_line (p v : ℝ × ℝ) (t : ℝ) : toPlane (line p v t) = p + t • v := rfl

/-- **A set is open iff it meets every line in an open set.** -/
theorem isOpen_iff {U : Set RadialPlane} : IsOpen U ↔ ∀ p v : ℝ × ℝ, IsOpen (line p v ⁻¹' U) := by
  exact isOpen_iSup_iff.trans (forall_congr' fun _ ↦ isOpen_iSup_iff.trans
    (forall_congr' fun _ ↦ isOpen_coinduced))

/-- A set is closed iff it meets every line in a closed set. -/
theorem isClosed_iff {F : Set RadialPlane} :
    IsClosed F ↔ ∀ p v : ℝ × ℝ, IsClosed (line p v ⁻¹' F) := by
  simp only [← isOpen_compl_iff, isOpen_iff, preimage_compl]

/-- **Every line is continuous**: `t ↦ p + t • v` is continuous into the radial plane. -/
theorem continuous_line (p v : ℝ × ℝ) : Continuous (line p v) :=
  continuous_iSup_rng (i := p) (continuous_iSup_rng (i := v) continuous_coinduced_rng)

/-- The radial topology is finer than the Euclidean one. -/
theorem le_euclidean : radialTopology ≤ (instTopologicalSpaceProd : TopologicalSpace (ℝ × ℝ)) :=
  iSup_le fun _ ↦ iSup_le fun _ ↦ continuous_iff_coinduced_le.1 (by fun_prop)

/-- **The topology is finer than the Euclidean one**: the map to the Euclidean plane is
continuous. -/
theorem continuous_toPlane : Continuous toPlane := by
  have h := (continuous_id_iff_le (t := radialTopology) (t' := instTopologicalSpaceProd)).2
    le_euclidean
  exact h

/-- The preimage of a Euclidean open set is open. -/
theorem isOpen_preimage_toPlane {V : Set (ℝ × ℝ)} (hV : IsOpen V) : IsOpen (toPlane ⁻¹' V) :=
  hV.preimage continuous_toPlane

/-- The radial plane is Hausdorff. -/
instance : T2Space RadialPlane :=
  .of_injective_continuous (f := toPlane) (fun _ _ h ↦ h) continuous_toPlane

/-- **The radial plane is submetrizable**: its topology is finer than the Euclidean one. -/
theorem submetrizableSpace : SubmetrizableSpace RadialPlane :=
  @SubmetrizableSpace.of_le RadialPlane radialTopology instTopologicalSpaceProd le_euclidean
    (inferInstanceAs (SubmetrizableSpace (ℝ × ℝ)))

/-- The horizontal line at height `b` is continuous. -/
theorem continuous_horizontal (b : ℝ) : Continuous fun a : ℝ ↦ ofPlane (a, b) :=
  (continuous_line (0, b) (1, 0)).congr fun a ↦ by
    simp only [line]
    congr 1
    ext <;> simp

/-- The vertical line at abscissa `a` is continuous. -/
theorem continuous_vertical (a : ℝ) : Continuous fun b : ℝ ↦ ofPlane (a, b) :=
  (continuous_line (a, 0) (0, 1)).congr fun b ↦ by
    simp only [line]
    congr 1
    ext <;> simp

/-- **The radial plane is a Baire space**: its topology is finer than the Euclidean one, and every
horizontal and vertical line is continuous. -/
theorem baireSpace : BaireSpace RadialPlane :=
  baireSpace_of_continuous_horizontal_vertical ⟨ofPlane, toPlane, fun _ ↦ rfl, fun _ ↦ rfl⟩
    continuous_toPlane continuous_horizontal continuous_vertical

/-- **The radial plane is not pseudocompact**: the first coordinate is an unbounded continuous
function. -/
theorem not_pseudocompactSpace : ¬PseudocompactSpace RadialPlane := by
  intro h
  obtain ⟨⟨M, hM⟩, -⟩ := h.bddAbove_and_bddBelow_range
    ⟨fun p ↦ (toPlane p).1, continuous_fst.comp continuous_toPlane⟩
  have := hM (mem_range_self (ofPlane (M + 1, 0)))
  simp only [ContinuousMap.coe_mk, toPlane_ofPlane] at this
  linarith

/-! ### Path connectedness -/

/-- Two points are joined by the segment between them. -/
theorem joined (p q : ℝ × ℝ) : Joined (ofPlane p) (ofPlane q) :=
  (JoinedIn.ofLine (F := univ) (f := line p (q - p)) (continuous_line _ _).continuousOn
    (by simp [line]) (by simp [line]) (subset_univ _)).joined

/-- **The radial plane is path connected**: any two points are joined by a segment. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace RadialPlane :=
  ⟨fun p q ↦ joined (toPlane p) (toPlane q)⟩

/-- The path component of a point in an open set is open: on each line through a point of it, the
open set contains a segment about the point, and each point of that segment is joined to it by a
segment inside the open set. -/
theorem isOpen_pathComponentIn {U : Set RadialPlane} (hU : IsOpen U) (x : RadialPlane) :
    IsOpen (pathComponentIn U x) := by
  refine isOpen_iff.2 fun p v ↦ Metric.isOpen_iff.2 fun t₀ ht₀ ↦ ?_
  have hU₀ : line p v t₀ ∈ U := pathComponentIn_subset ht₀
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hU p v) t₀ hU₀
  refine ⟨ε, hε, fun t ht ↦ ?_⟩
  refine JoinedIn.trans ht₀ (JoinedIn.ofLine (f := fun u ↦ line p v (t₀ + u * (t - t₀)))
    ((continuous_line p v).comp (by fun_prop)).continuousOn (by simp) (by simp) ?_)
  rintro _ ⟨u, ⟨hu0, hu1⟩, rfl⟩
  refine hball ?_
  rw [Metric.mem_ball, Real.dist_eq, add_sub_cancel_left, abs_mul, abs_of_nonneg hu0]
  rw [Metric.mem_ball, Real.dist_eq] at ht
  nlinarith [abs_nonneg (t - t₀)]

/-- **The radial plane is locally path connected**: the path component of a point in an open set is
an open path connected neighbourhood of it. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace RadialPlane := by
  refine ⟨fun x ↦ ⟨fun s ↦ ⟨fun hs ↦ ?_, fun ⟨t, ⟨ht, _⟩, hts⟩ ↦ mem_of_superset ht hts⟩⟩⟩
  have hx : x ∈ interior s := mem_interior_iff_mem_nhds.2 hs
  refine ⟨pathComponentIn (interior s) x, ⟨?_, isPathConnected_pathComponentIn hx⟩,
    pathComponentIn_subset.trans interior_subset⟩
  exact (isOpen_pathComponentIn isOpen_interior x).mem_nhds (mem_pathComponentIn_self hx)

/-! ### Closed sets meeting lines in few points -/

/-- **A set meeting every line in finitely many points is closed.** -/
theorem isClosed_of_finite_line {T : Set RadialPlane}
    (h : ∀ p v : ℝ × ℝ, v ≠ 0 → (line p v ⁻¹' T).Finite) : IsClosed T := by
  refine isClosed_iff.2 fun p v ↦ ?_
  rcases eq_or_ne v 0 with rfl | hv
  · by_cases hp : ofPlane p ∈ T
    · convert isClosed_univ
      exact eq_univ_of_forall fun t ↦ by simpa [line] using hp
    · convert isClosed_empty
      exact eq_empty_of_forall_notMem fun t ht ↦ hp (by simpa [line] using ht)
  · exact (h p v hv).isClosed

/-- **A set meeting every line in finitely many points is closed and discrete**: each of its subsets
meets every line in finitely many points, so is closed. -/
theorem isClosed_isDiscrete_of_finite_line {T : Set RadialPlane}
    (h : ∀ p v : ℝ × ℝ, v ≠ 0 → (line p v ⁻¹' T).Finite) : IsClosed T ∧ IsDiscrete T :=
  ⟨isClosed_of_finite_line h, isDiscrete_iff_forall_mem_exists_isClosed.2 fun s hs ↦
    ⟨s, isClosed_of_finite_line fun p v hv ↦ (h p v hv).subset (preimage_mono hs),
      inter_eq_left.2 hs⟩⟩

/-- The unit circle. -/
def circle : Set RadialPlane := {z | (toPlane z).1 ^ 2 + (toPlane z).2 ^ 2 = 1}

/-- Every line meets the unit circle in finitely many points: their parameters are roots of a
nonzero quadratic polynomial. -/
theorem finite_line_preimage_circle (p v : ℝ × ℝ) (hv : v ≠ 0) : (line p v ⁻¹' circle).Finite := by
  open Polynomial in
  set P : ℝ[X] := C (v.1 ^ 2 + v.2 ^ 2) * X ^ 2 + C (2 * (p.1 * v.1 + p.2 * v.2)) * X +
    C (p.1 ^ 2 + p.2 ^ 2 - 1)
  have hvv : v.1 ^ 2 + v.2 ^ 2 ≠ 0 := by
    intro h0
    refine hv (Prod.ext ?_ ?_)
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg v.1, sq_nonneg v.2])
    · exact pow_eq_zero_iff two_ne_zero |>.1 (by nlinarith [sq_nonneg v.1, sq_nonneg v.2])
  have hP : P ≠ 0 := fun h0 ↦ hvv (by
    rw [← Polynomial.leadingCoeff_quadratic hvv (b := 2 * (p.1 * v.1 + p.2 * v.2))
      (c := p.1 ^ 2 + p.2 ^ 2 - 1)]
    simp only [P] at h0
    rw [h0, Polynomial.leadingCoeff_zero])
  refine (Polynomial.finite_setOfPred_isRoot hP).subset fun t ht ↦ ?_
  simp only [mem_preimage, circle, mem_ofPred_eq, toPlane_line, Prod.fst_add, Prod.smul_fst,
    smul_eq_mul, Prod.snd_add, Prod.smul_snd] at ht
  simp only [mem_ofPred_eq, Polynomial.IsRoot, P, Polynomial.eval_add, Polynomial.eval_mul,
    Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X]
  linear_combination ht

/-- **The unit circle is closed, discrete and of cardinality `𝔠`**: every line meets it in at most
finitely many points. -/
theorem isClosed_isDiscrete_mk_circle : IsClosed circle ∧ IsDiscrete circle ∧ 𝔠 ≤ #circle := by
  refine ⟨(isClosed_isDiscrete_of_finite_line finite_line_preimage_circle).1,
    (isClosed_isDiscrete_of_finite_line finite_line_preimage_circle).2, ?_⟩
  rw [← Cardinal.mk_Ioo_real (by norm_num : (-1 : ℝ) < 1)]
  refine Cardinal.mk_le_of_injective (f := fun x : Ioo (-1 : ℝ) 1 ↦
    (⟨ofPlane (x, √(1 - x ^ 2)), ?_⟩ : circle)) fun x y hxy ↦ Subtype.ext ?_
  · have hx := x.property
    have : 0 ≤ 1 - (x : ℝ) ^ 2 := by nlinarith [hx.1, hx.2]
    simp only [circle, mem_ofPred_eq, toPlane_ofPlane, Real.sq_sqrt this]
    ring
  · have := congrArg (fun z : circle ↦ (toPlane z.val).1) hxy
    simpa using this

/-- **Some closed discrete subset has cardinality at least `𝔠`**: the unit circle. -/
theorem exists_closed_discrete_continuum_le :
    ∃ s : Set RadialPlane, IsClosed s ∧ IsDiscrete s ∧ 𝔠 ≤ #s :=
  ⟨circle, isClosed_isDiscrete_mk_circle⟩

/-- **A criterion for a set to be closed**: if the set `S ∪ {x}` is
closed in the Euclidean plane, and every line through `x` meets `S` in at most one point, then `S`
is closed. A line through `x` meets it in a closed set, having at most one point; a line missing `x`
meets it where it meets `S ∪ {x}`, a closed set. -/
theorem isClosed_of_subsingleton_line {S : Set RadialPlane} {x : ℝ × ℝ}
    (hcl : IsClosed (insert x (toPlane '' S))) (hline : ∀ v, (line x v ⁻¹' S).Subsingleton) :
    IsClosed S := by
  refine isClosed_iff.2 fun p v ↦ ?_
  by_cases hpass : ∃ t₀ : ℝ, p + t₀ • v = x
  · obtain ⟨t₀, ht₀⟩ := hpass
    have : line p v ⁻¹' S = (fun t ↦ t - t₀) ⁻¹' (line x v ⁻¹' S) := by
      ext t
      simp only [mem_preimage, line, ← ht₀, sub_smul, add_assoc, add_sub_cancel]
    rw [this]
    exact ((hline v).preimage (sub_left_injective)).finite.isClosed
  · push Not at hpass
    have : line p v ⁻¹' S = (fun t : ℝ ↦ p + t • v) ⁻¹' insert x (toPlane '' S) := by
      ext t
      simp only [mem_preimage, mem_insert_iff, hpass t, false_or]
      exact ⟨fun h ↦ ⟨_, h, rfl⟩, fun ⟨z, hz, hzt⟩ ↦ by
        change ofPlane (p + t • v) ∈ S
        rw [← hzt]
        exact hz⟩
    rw [this]
    exact hcl.preimage (by fun_prop)

/-! ### Density, separability, and the failure of the Fréchet–Urysohn property -/

/-- **A product of dense sets of reals is dense**: its closure contains every horizontal line at a
height in the second set, as the closure of the first set is everything, and then every vertical
line. -/
theorem dense_image_prod {D₁ D₂ : Set ℝ} (h₁ : Dense D₁) (h₂ : Dense D₂) :
    Dense (ofPlane '' (D₁ ×ˢ D₂)) := by
  have hrow : ∀ y ∈ D₂, ∀ x : ℝ, ofPlane (x, y) ∈ closure (ofPlane '' (D₁ ×ˢ D₂)) :=
    fun y hy x ↦ map_mem_closure (f := fun a ↦ ofPlane (a, y)) (x := x) (continuous_horizontal y)
      (h₁ x) fun x' hx' ↦ ⟨(x', y), ⟨hx', hy⟩, rfl⟩
  intro z
  have := map_mem_closure (f := fun b ↦ ofPlane ((toPlane z).1, b)) (x := (toPlane z).2)
    (continuous_vertical (toPlane z).1) (h₂ (toPlane z).2) fun y hy ↦ hrow y hy (toPlane z).1
  rwa [closure_closure] at this

/-- **The radial plane is separable**: the points with rational coordinates are dense. -/
theorem separableSpace : SeparableSpace RadialPlane :=
  ⟨⟨_, ((countable_range ((↑) : ℚ → ℝ)).prod (countable_range ((↑) : ℚ → ℝ))).image ofPlane,
    dense_image_prod Rat.denseRange_cast Rat.denseRange_cast⟩⟩

/-- The points `(a, √2 + r)` with `a, r` rational and `a ≠ 0`. -/
def sqrtTwoSet : Set RadialPlane :=
  ofPlane '' ({x | ∃ a : ℚ, a ≠ 0 ∧ (a : ℝ) = x} ×ˢ range fun r : ℚ ↦ √2 + r)

/-- The points `(a, √2 + r)` are dense. -/
theorem dense_sqrtTwoSet : Dense sqrtTwoSet := by
  refine dense_image_prod ?_ ?_
  · refine (Rat.denseRange_cast.inter_of_isOpen_right (dense_compl_singleton (0 : ℝ))
      isOpen_compl_singleton).mono ?_
    rintro _ ⟨⟨a, rfl⟩, ha⟩
    exact ⟨a, by simpa using ha, rfl⟩
  · exact (Homeomorph.addLeft (√2)).surjective.denseRange.comp Rat.denseRange_cast
      (Homeomorph.addLeft (√2)).continuous

/-- The origin is not one of the points `(a, √2 + r)`, since `√2 + r ≠ 0`. -/
theorem zero_notMem_sqrtTwoSet : ofPlane 0 ∉ sqrtTwoSet := by
  rintro ⟨z, ⟨-, r, hr⟩, hz⟩
  have h2 : z.2 = 0 := congrArg Prod.snd hz
  rw [← hr] at h2
  exact (irrational_sqrt_two.add_ratCast r).ne_rat 0 (by simpa using h2)

/-- **Each line through the origin contains at most one of the points `(a, √2 + r)`**: two of them,
`(a₁, √2 + r₁)` and `(a₂, √2 + r₂)`, on one line through the origin satisfy
`a₁ (√2 + r₂) = a₂ (√2 + r₁)`, so `a₁ = a₂` since `√2` is irrational. -/
theorem subsingleton_line_sqrtTwoSet (v : ℝ × ℝ) : (line 0 v ⁻¹' sqrtTwoSet).Subsingleton := by
  rintro t₁ ⟨z₁, ⟨⟨a₁, ha₁, h₁⟩, r₁, hr₁⟩, hz₁⟩ t₂ ⟨z₂, ⟨⟨a₂, ha₂, h₂⟩, r₂, hr₂⟩, hz₂⟩
  have e₁ : z₁ = t₁ • v := by simpa [line] using congrArg toPlane hz₁
  have e₂ : z₂ = t₂ • v := by simpa [line] using congrArg toPlane hz₂
  simp only at hr₁ hr₂
  have x₁ : t₁ * v.1 = a₁ := by rw [h₁, e₁]; rfl
  have y₁ : t₁ * v.2 = √2 + r₁ := by rw [hr₁, e₁]; rfl
  have x₂ : t₂ * v.1 = a₂ := by rw [h₂, e₂]; rfl
  have y₂ : t₂ * v.2 = √2 + r₂ := by rw [hr₂, e₂]; rfl
  have hcross : (a₁ : ℝ) * (√2 + r₂) = a₂ * (√2 + r₁) := by
    rw [← x₁, ← y₂, ← x₂, ← y₁]; ring
  have ha : a₁ = a₂ := by
    by_contra hne
    have hq : ((a₁ - a₂ : ℚ) : ℝ) * √2 = ((a₂ * r₁ - a₁ * r₂ : ℚ) : ℝ) := by
      push_cast; linear_combination hcross
    exact (irrational_sqrt_two.ratCast_mul (sub_ne_zero.2 hne)).ne_rat _ hq
  have hv : v.1 ≠ 0 := fun h ↦ ha₁ (by
    have : (a₁ : ℝ) = 0 := by rw [← x₁, h, mul_zero]
    exact_mod_cast this)
  have : t₁ * v.1 = t₂ * v.1 := by rw [x₁, x₂, ha]
  exact mul_right_cancel₀ hv this

/-- **The radial plane is not Fréchet–Urysohn**: the origin lies in the closure of the dense set of
points `(a, √2 + r)`, but no sequence of them tends to it. If one did, its range, together with the
origin, would be closed in the Euclidean plane, and each line through the origin meets the range in
at most one point, so the range would be closed and contain the origin. -/
theorem not_frechetUrysohnSpace : ¬FrechetUrysohnSpace RadialPlane := by
  intro h
  obtain ⟨u, huA, hu⟩ := h.closure_subset_seqClosure sqrtTwoSet
    (dense_sqrtTwoSet.closure_eq ▸ mem_univ (ofPlane 0))
  have hcl : IsClosed (insert 0 (toPlane '' range u)) := by
    rw [← range_comp]
    exact ((continuous_toPlane.tendsto _).comp hu).isCompact_insert_range.isClosed
  have hS : IsClosed (range u) :=
    isClosed_of_subsingleton_line (x := 0) hcl
      fun v ↦ (subsingleton_line_sqrtTwoSet v).anti (preimage_mono (by
        rintro _ ⟨n, rfl⟩; exact huA n))
  obtain ⟨n, hn⟩ := hS.mem_of_tendsto hu (Eventually.of_forall fun n ↦ mem_range_self n)
  exact zero_notMem_sqrtTwoSet (hn ▸ huA n)

/-! ### Semiregularity -/

/-- The `j`-th slope: an enumeration of the rationals. -/
def slope (j : ℕ) : ℝ := ((Denumerable.eqv ℚ).symm j : ℚ)

/-- The abscissa of the `j`-th point of the pencil sequence. -/
def pencilAbscissa (j : ℕ) : ℝ := 1 / ((j + 1) * (1 + |slope j|))

/-- The `j`-th point of the pencil sequence: on the line through the origin of slope `slope j`, at
abscissa `pencilAbscissa j`. -/
def pencilPt (j : ℕ) : ℝ × ℝ := (pencilAbscissa j, slope j * pencilAbscissa j)

theorem pencilAbscissa_pos (j : ℕ) : 0 < pencilAbscissa j := by
  unfold pencilAbscissa; positivity

theorem pencilAbscissa_le (j : ℕ) : pencilAbscissa j ≤ 1 / (j + 1) := by
  unfold pencilAbscissa
  exact one_div_le_one_div_of_le (by positivity) (le_mul_of_one_le_right (by positivity)
    (le_add_of_nonneg_right (abs_nonneg _)))

theorem abs_slope_mul_le (j : ℕ) : |slope j * pencilAbscissa j| ≤ 1 / (j + 1) := by
  rw [abs_mul, abs_of_pos (pencilAbscissa_pos j)]
  unfold pencilAbscissa
  rw [mul_one_div, div_le_div_iff₀ (by positivity) (by positivity)]
  nlinarith [abs_nonneg (slope j)]

/-- The pencil sequence tends to the origin. -/
theorem tendsto_pencilPt : Tendsto pencilPt atTop (𝓝 0) := by
  have h := tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ)
  refine Tendsto.prodMk_nhds ?_ ?_
  · exact squeeze_zero_norm (fun j ↦ by
      rw [Real.norm_eq_abs, abs_of_pos (pencilAbscissa_pos j)]; exact pencilAbscissa_le j) h
  · exact squeeze_zero_norm (fun j ↦ by rw [Real.norm_eq_abs]; exact abs_slope_mul_le j) h

/-- The points of the pencil sequence, in the radial plane. -/
def pencilSet : Set RadialPlane := ofPlane '' range pencilPt

/-- Each line through the origin contains at most one point of the pencil sequence, since the
slopes are distinct. -/
theorem subsingleton_line_pencilSet (v : ℝ × ℝ) : (line 0 v ⁻¹' pencilSet).Subsingleton := by
  rintro t₁ ⟨_, ⟨i, rfl⟩, h₁⟩ t₂ ⟨_, ⟨j, rfl⟩, h₂⟩
  have e₁ : pencilPt i = t₁ • v := by simpa [line] using congrArg toPlane h₁
  have e₂ : pencilPt j = t₂ • v := by simpa [line] using congrArg toPlane h₂
  have x₁ : t₁ * v.1 = pencilAbscissa i := (congrArg Prod.fst e₁).symm
  have y₁ : t₁ * v.2 = slope i * pencilAbscissa i := (congrArg Prod.snd e₁).symm
  have x₂ : t₂ * v.1 = pencilAbscissa j := (congrArg Prod.fst e₂).symm
  have y₂ : t₂ * v.2 = slope j * pencilAbscissa j := (congrArg Prod.snd e₂).symm
  have hcross : pencilAbscissa i * pencilAbscissa j * (slope j - slope i) = 0 := by
    have : (t₁ * v.1) * (t₂ * v.2) = (t₂ * v.1) * (t₁ * v.2) := by ring
    rw [x₁, y₂, x₂, y₁] at this
    linear_combination this
  have hs : slope i = slope j := by
    have := (mul_eq_zero.1 hcross).resolve_left
      (mul_pos (pencilAbscissa_pos i) (pencilAbscissa_pos j)).ne'
    linarith
  have hij : i = j := by
    have : ((Denumerable.eqv ℚ).symm i : ℚ) = (Denumerable.eqv ℚ).symm j :=
      Rat.cast_injective (α := ℝ) hs
    exact (Denumerable.eqv ℚ).symm.injective this
  subst hij
  have hv : v.1 ≠ 0 := fun h ↦ (pencilAbscissa_pos i).ne' (by rw [← x₁, h, mul_zero])
  exact mul_right_cancel₀ hv (x₁.trans x₂.symm)

/-- The pencil sequence is closed. -/
theorem isClosed_pencilSet : IsClosed pencilSet := by
  refine isClosed_of_subsingleton_line (x := 0) ?_ subsingleton_line_pencilSet
  have : toPlane '' pencilSet = range pencilPt := by
    ext z; exact ⟨fun ⟨_, ⟨w, hw, rfl⟩, h⟩ ↦ h ▸ hw, fun hz ↦ ⟨_, ⟨z, hz, rfl⟩, rfl⟩⟩
  rw [this]
  exact tendsto_pencilPt.isCompact_insert_range.isClosed

/-- The origin is not a point of the pencil sequence. -/
theorem zero_notMem_pencilSet : ofPlane 0 ∉ pencilSet := by
  rintro ⟨_, ⟨j, rfl⟩, h⟩
  exact (pencilAbscissa_pos j).ne' (congrArg Prod.fst h)

/-- Between any two rationals there are slopes of arbitrarily large index. -/
theorem exists_slope_mem {c d : ℚ} (hcd : c < d) (k : ℕ) :
    ∃ j, k < j ∧ (c : ℝ) < slope j ∧ slope j < d := by
  have hinf : ((Denumerable.eqv ℚ) '' Ioo c d).Infinite :=
    (Set.Ioo_infinite hcd).image (Denumerable.eqv ℚ).injective.injOn
  obtain ⟨j, ⟨q, hq, rfl⟩, hj⟩ := hinf.exists_gt k
  refine ⟨_, hj, ?_, ?_⟩ <;> simp only [slope, Equiv.symm_apply_apply]
  · exact_mod_cast hq.1
  · exact_mod_cast hq.2

/-- **The radial plane is not semiregular.** Let `V` be a regular open set containing the origin and
missing the closed pencil sequence. For each slope `m`, the line through the origin of slope `m`
meets `V` in a segment of some length `1 / (k + 1)`; by the Baire category theorem, the slopes with
one `k` are dense in an interval `(c, d)`. Then the closure of `V` contains the open sector of the
points `(x, y)` with `0 < x < 1 / (k + 1)` and `c x < y < d x` (along vertical lines), so `V`, being
the interior of its closure, contains it, and so a point of the pencil sequence. -/
theorem not_semiregularSpace : ¬SemiregularSpace RadialPlane := by
  intro h
  obtain ⟨V, hVreg, h0V, hVW⟩ := h.isTopologicalBasis.exists_subset_of_mem_open
    zero_notMem_pencilSet isClosed_pencilSet.isOpen_compl
  have hVreg' : interior (closure V) = V := hVreg
  have hVo : IsOpen V := hVreg' ▸ isOpen_interior
  have hM : ∀ m : ℝ, ∃ k : ℕ, ∀ t : ℝ, |t| < 1 / ((k : ℝ) + 1) → ofPlane (t, m * t) ∈ V := by
    intro m
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 (isOpen_iff.1 hVo 0 (1, m)) 0
      (by simpa [line] using h0V)
    obtain ⟨k, hk⟩ := exists_nat_one_div_lt hε
    refine ⟨k, fun t ht ↦ ?_⟩
    have := hball (show t ∈ Metric.ball 0 ε by
      rw [Metric.mem_ball, Real.dist_eq, sub_zero]; linarith)
    have e : line 0 (1, m) t = ofPlane (t, m * t) := by
      simp only [line]; congr 1; ext <;> simp [mul_comm]
    rwa [mem_preimage, e] at this
  choose K hK using hM
  obtain ⟨k, W, hW, hWne, hWM⟩ := exists_subset_of_isOpen_subset_iUnion isOpen_univ univ_nonempty
    (C := fun k : ℕ ↦ closure {m | K m = k}) (fun _ ↦ isClosed_closure)
    fun m _ ↦ mem_iUnion.2 ⟨K m, subset_closure rfl⟩
  obtain ⟨c, d, hcd, hcdW⟩ := exists_rat_Ioo_subset hW hWne
  set ρ : ℝ := 1 / ((k : ℝ) + 1)
  set S' : Set (ℝ × ℝ) := {z | 0 < z.1 ∧ z.1 < ρ ∧ c * z.1 < z.2 ∧ z.2 < d * z.1}
  have hS'o : IsOpen S' :=
    (isOpen_lt continuous_const continuous_fst).inter ((isOpen_lt continuous_fst
      continuous_const).inter ((isOpen_lt (by fun_prop) continuous_snd).inter
        (isOpen_lt continuous_snd (by fun_prop))))
  have hS'cl : toPlane ⁻¹' S' ⊆ closure V := by
    intro w ⟨hz0, hzρ, hzc, hzd⟩
    set z := toPlane w
    have hm0 : z.2 / z.1 ∈ closure {m | K m = k} :=
      hWM (hcdW ⟨(lt_div_iff₀ hz0).2 hzc, (div_lt_iff₀ hz0).2 hzd⟩)
    have := map_mem_closure (f := fun m : ℝ ↦ line (z.1, 0) (0, z.1) m) (x := z.2 / z.1)
      (t := V) (continuous_line _ _) hm0 fun m hm ↦ by
        have := hK m z.1 (by rw [show K m = k from hm, abs_of_pos hz0]; exact hzρ)
        convert this using 1
        simp only [line]; congr 1; ext <;> simp
    convert this using 1
    change toPlane w = (z.1, 0) + (z.2 / z.1) • ((0 : ℝ), z.1)
    have hne : z.1 ≠ 0 := hz0.ne'
    refine Prod.ext ?_ ?_
    · simp [z]
    · simp [div_mul_cancel₀ _ hne, z]
  have hS'int : toPlane ⁻¹' S' ⊆ V :=
    hVreg' ▸ interior_maximal hS'cl (isOpen_preimage_toPlane hS'o)
  obtain ⟨j, hkj, hcj, hjd⟩ := exists_slope_mem hcd k
  have hr := pencilAbscissa_pos j
  have hjρ : pencilAbscissa j < ρ := (pencilAbscissa_le j).trans_lt
    (one_div_lt_one_div_of_lt (by positivity) (by exact_mod_cast Nat.succ_lt_succ hkj))
  have hjS : ofPlane (pencilPt j) ∈ toPlane ⁻¹' S' :=
    ⟨hr, hjρ, by simp only [toPlane_ofPlane, pencilPt]; nlinarith,
      by simp only [toPlane_ofPlane, pencilPt]; nlinarith⟩
  exact hVW (hS'int hjS) ⟨_, mem_range_self j, rfl⟩

end RadialPlane

end TopologyByExample

end

end _Consolidated_009

-- Source: TopologyByExample.Spaces.ThinDeletedReal
section _Consolidated_010

/-!
# The real line with thin sets removable

Call a set `C ⊆ ℝ` *thin* if `C` and its closure are countable. We refine the topology of `ℝ` by
taking as a basis the sets `U \ C` with `U` open and `C` thin. In the resulting space:

* no injective sequence converges: it would converge in `ℝ`, and the set of its values other than
  the limit is thin, so its complement is a neighbourhood of the limit;
* compact sets are finite: an infinite compact set has an accumulation point `x` in `ℝ`, and a
  sequence of its points converging to `x` gives an infinite thin set `S`, which is closed and
  discrete in the new topology, while lying inside the compact set;
* hence the space, being uncountable, is not σ-compact;
* every subspace `A` is separable: for each rational interval `I`, take all of `A ∩ I` if it is
  countable and otherwise a countable subset dense in `A ∩ I` for the usual topology; a basic set
  `U \ C` meeting `A` cannot miss the union, since an uncountable `A ∩ I` is not covered by the
  countable closure of the thin set `C`.

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Topology Filter TopologicalSpace

namespace TopologyByExample.ThinDeletedReal

/-- The underlying set of the space: the real numbers. -/
def Space : Type := ℝ

/-- The identification of the space with `ℝ`. -/
def toReal : Space ≃ ℝ := Equiv.refl ℝ

/-- A set of reals is thin if it and its closure are countable. -/
def Thin (C : Set ℝ) : Prop := C.Countable ∧ (closure C).Countable

/-- Subsets of thin sets are thin. -/
theorem Thin.mono {C D : Set ℝ} (hC : Thin C) (h : D ⊆ C) : Thin D :=
  ⟨hC.1.mono h, hC.2.mono (closure_mono h)⟩

/-- Unions of two thin sets are thin. -/
theorem Thin.union {C D : Set ℝ} (hC : Thin C) (hD : Thin D) : Thin (C ∪ D) :=
  ⟨hC.1.union hD.1, by rw [closure_union]; exact hC.2.union hD.2⟩

/-- The empty set is thin. -/
theorem thin_empty : Thin ∅ := ⟨countable_empty, by simp⟩

/-- The values of a convergent sequence form a thin set. -/
theorem thin_of_tendsto {u : ℕ → ℝ} {x : ℝ} (hu : Tendsto u atTop (𝓝 x)) {S : Set ℝ}
    (hS : S ⊆ range u) : Thin S :=
  ⟨(countable_range u).mono hS, ((countable_range u).insert x).mono
    ((closure_mono hS).trans
      (hu.isCompact_insert_range.isClosed.closure_subset_iff.2 (subset_insert _ _)))⟩

/-- The basic open sets `U \ C`, `U` open and `C` thin. -/
def basis : Set (Set Space) :=
  {V | ∃ U C : Set ℝ, IsOpen U ∧ Thin C ∧ V = toReal ⁻¹' (U \ C)}

/-- The topology of the space. -/
instance : TopologicalSpace Space := generateFrom basis

/-- The basic sets form a basis. -/
theorem isTopologicalBasis : IsTopologicalBasis basis where
  exists_subset_inter := by
    rintro _ ⟨U, C, hU, hC, rfl⟩ _ ⟨U', C', hU', hC', rfl⟩ x hx
    refine ⟨toReal ⁻¹' ((U ∩ U') \ (C ∪ C')), ⟨_, _, hU.inter hU', hC.union hC', rfl⟩, ?_, ?_⟩
    · simp only [mem_inter_iff, mem_preimage, Set.mem_sdiff, mem_union] at hx ⊢; tauto
    · intro y hy; simp only [mem_inter_iff, mem_preimage, Set.mem_sdiff, mem_union] at hy ⊢; tauto
  sUnion_eq := eq_univ_of_forall fun _ ↦
    ⟨univ, ⟨univ, ∅, isOpen_univ, thin_empty, by simp⟩, mem_univ _⟩
  eq_generateFrom := rfl

/-- Basic sets are open. -/
theorem isOpen_basic {U C : Set ℝ} (hU : IsOpen U) (hC : Thin C) :
    IsOpen (toReal ⁻¹' (U \ C)) :=
  isOpen_generateFrom_of_mem ⟨U, C, hU, hC, rfl⟩

/-- The identification with `ℝ` is continuous. -/
theorem continuous_toReal : Continuous toReal :=
  continuous_def.2 fun U hU ↦ by simpa using isOpen_basic hU thin_empty

/-- A thin set is closed in the space. -/
theorem isClosed_thin {S : Set ℝ} (hS : Thin S) : IsClosed (toReal ⁻¹' S) := by
  rw [← isOpen_compl_iff]
  convert isOpen_basic isOpen_univ hS using 1
  ext; simp

/-- No injective sequence converges. -/
theorem not_hasNontrivialConvergentSequence :
    ¬ TopologyByExample.HasNontrivialConvergentSequence Space := by
  rintro ⟨f, y, hinj, hf⟩
  have hr : Tendsto (toReal ∘ f) atTop (𝓝 (toReal y)) := (continuous_toReal.tendsto y).comp hf
  set S : Set ℝ := range (toReal ∘ f) \ {toReal y} with hSdef
  have hopen : IsOpen (toReal ⁻¹' (univ \ S)) :=
    isOpen_basic isOpen_univ (thin_of_tendsto hr sdiff_subset)
  have hy : y ∈ toReal ⁻¹' (univ \ S) := by simp [S]
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hf (hopen.mem_nhds hy))
  have key : ∀ n, N ≤ n → f n = y := fun n hn ↦ by
    by_contra h
    exact (hN n hn).2 ⟨⟨n, rfl⟩, fun h' ↦ h (toReal.injective h')⟩
  exact absurd (hinj ((key N le_rfl).trans (key (N + 1) (by omega)).symm)) (by omega)

/-- Compact subsets of the space are finite. -/
theorem finite_of_isCompact {K : Set Space} (hK : IsCompact K) : K.Finite := by
  by_contra hinf
  set s : Set ℝ := toReal '' K
  have hs : s.Infinite := (Set.infinite_coe_iff.1 (Set.infinite_coe_iff.2 hinf)).image
    toReal.injective.injOn
  obtain ⟨x, -, hx⟩ := hs.exists_accPt_of_subset_isCompact (hK.image continuous_toReal) subset_rfl
  have : (𝓝[≠] x ⊓ 𝓟 s).NeBot := hx
  obtain ⟨u, hu⟩ := exists_seq_tendsto (𝓝[≠] x ⊓ 𝓟 s)
  set S : Set ℝ := {r | r ∈ s ∧ r ≠ x ∧ r ∈ range u}
  have hux : Tendsto u atTop (𝓝 x) := hu.mono_right (inf_le_left.trans nhdsWithin_le_nhds)
  have hev : ∀ᶠ n in atTop, u n ∈ S := by
    have h1 : ∀ᶠ n in atTop, u n ∈ s := hu.mono_right inf_le_right (mem_principal_self s)
    have h2 : ∀ᶠ n in atTop, u n ∈ ({x}ᶜ : Set ℝ) :=
      hu.mono_right inf_le_left self_mem_nhdsWithin
    filter_upwards [h1, h2] with n h1 h2 using ⟨h1, h2, n, rfl⟩
  have hSthin : Thin S := thin_of_tendsto hux fun r hr ↦ hr.2.2
  have hSinf : S.Infinite := by
    intro hfin
    have : ∀ᶠ n in atTop, u n ∉ S :=
      hux (hfin.isClosed.isOpen_compl.mem_nhds fun h ↦ h.2.1 rfl)
    obtain ⟨n, h1, h2⟩ := (hev.and this).exists
    exact h2 h1
  have hT : IsCompact (K ∩ toReal ⁻¹' S) := hK.inter_right (isClosed_thin hSthin)
  let W : S → Set Space := fun r ↦ toReal ⁻¹' (univ \ (S \ {r.val}))
  have hWo : ∀ r, IsOpen (W r) := fun r ↦ isOpen_basic isOpen_univ (hSthin.mono sdiff_subset)
  have hcov : K ∩ toReal ⁻¹' S ⊆ ⋃ r, W r := fun p hp ↦
    mem_iUnion.2 ⟨⟨toReal p, hp.2⟩, by simp [W]⟩
  obtain ⟨F, hF⟩ := hT.elim_finite_subcover W hWo hcov
  apply hSinf
  refine ((F.finite_toSet.image fun r : S ↦ r.val)).subset ?_
  intro r hr
  obtain ⟨p, hpK, rfl⟩ := hr.1
  have := hF ⟨hpK, hr⟩
  simp only [mem_iUnion, W, mem_preimage, Set.mem_sdiff, mem_univ, mem_singleton_iff, true_and,
    not_and, not_not, exists_prop] at this
  obtain ⟨i, hiF, hi⟩ := this
  exact ⟨i, hiF, (hi hr).symm⟩

/-- The space is not σ-compact. -/
theorem not_sigmaCompactSpace : ¬ SigmaCompactSpace Space := by
  intro _
  have h : (univ : Set Space).Countable := by
    rw [← iUnion_compactCovering]
    exact countable_iUnion fun n ↦
      (finite_of_isCompact (isCompact_compactCovering Space n)).countable
  apply Cardinal.not_countable_real
  have := h.image toReal
  rwa [image_univ, toReal.surjective.range_eq] at this

/-- Every subspace of the space is separable. -/
theorem hereditarilySeparable : TopologyByExample.HereditarilySeparableSpace Space := by
  refine ⟨fun S ↦ ?_⟩
  set s : Set ℝ := toReal '' S
  let I : ℚ × ℚ → Set ℝ := fun q ↦ Ioo (q.1 : ℝ) q.2
  have hsep : ∀ q, ∃ T ⊆ s ∩ I q, T.Countable ∧ s ∩ I q ⊆ closure T ∧
      ((s ∩ I q).Countable → T = s ∩ I q) := by
    intro q
    by_cases hc : (s ∩ I q).Countable
    · exact ⟨_, subset_rfl, hc, subset_closure, fun _ ↦ rfl⟩
    · obtain ⟨T, hTs, hTc, hT⟩ :=
        (IsSeparable.of_separableSpace (s ∩ I q)).exists_countable_dense_subset
      exact ⟨T, hTs, hTc, hT, fun h ↦ absurd h hc⟩
  choose T hTs hTc hTcl hTeq using hsep
  set D0 : Set Space := toReal ⁻¹' (⋃ q, T q)
  have hD0S : D0 ⊆ S := by
    intro y hy
    obtain ⟨q, hq⟩ := mem_iUnion.1 hy
    obtain ⟨z, hz, hzy⟩ := ((hTs q) hq).1
    rwa [← toReal.injective hzy]
  have hD0c : D0.Countable := (countable_iUnion hTc).preimage toReal.injective
  have hdense : S ⊆ closure D0 := by
    intro y hy
    rw [isTopologicalBasis.mem_closure_iff]
    rintro _ ⟨U, C, hU, hC, rfl⟩ hyV
    obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hU _ hyV.1
    obtain ⟨a, ha1, ha2⟩ := exists_rat_btwn (show toReal y - ε < toReal y by linarith)
    obtain ⟨b, hb1, hb2⟩ := exists_rat_btwn (show toReal y < toReal y + ε by linarith)
    have hIU : I (a, b) ⊆ U := fun r hr ↦ hball (by
      rw [Real.ball_eq_Ioo]; exact ⟨by linarith [hr.1], by linarith [hr.2]⟩)
    have hyI : toReal y ∈ s ∩ I (a, b) := ⟨⟨y, hy, rfl⟩, ha2, hb1⟩
    by_cases hc : (s ∩ I (a, b)).Countable
    · refine ⟨y, hyV, ?_⟩
      exact mem_iUnion.2 ⟨(a, b), (hTeq (a, b) hc).symm ▸ hyI⟩
    · by_contra hne
      apply hc
      refine hC.2.mono ((hTcl (a, b)).trans (closure_mono ?_))
      intro r hr
      by_contra hrC
      apply hne
      refine ⟨toReal.symm r, ⟨?_, ?_⟩, ?_⟩
      · simpa using hIU (hTs (a, b) hr).2
      · simpa using hrC
      · change toReal (toReal.symm r) ∈ ⋃ q, T q
        rw [Equiv.apply_symm_apply]
        exact mem_iUnion.2 ⟨(a, b), hr⟩
  refine ⟨⟨Subtype.val ⁻¹' D0, hD0c.preimage Subtype.val_injective, ?_⟩⟩
  rw [dense_iff_closure_eq, IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    image_preimage_eq_inter_range, Subtype.range_coe, inter_eq_left.2 hD0S]
  exact eq_univ_of_forall fun p ↦ hdense p.property

end TopologyByExample.ThinDeletedReal

end

end _Consolidated_010
