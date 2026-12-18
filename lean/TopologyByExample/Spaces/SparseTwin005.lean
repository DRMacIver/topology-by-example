/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
public import Mathlib.Topology.Algebra.Indicator
public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.MetricSpace.Polish
public import TopologyByExample.Theorems.GridProperties
import Mathlib.Tactic.TypeStar

/-!
# `TopologyByExample.Spaces.SparseTwin005`

Sparse DAG bundle of 5 module(s) preserving tree sparsity for parallel builds.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: TopologyByExample.Spaces.CompactComplement
section _Consolidated_001

/-!
# The compact complement topology

The *compact complement topology* on `ℝ` has as open sets `∅` and the complements of the sets
that are compact in the Euclidean topology. Its closed sets are `ℝ` and the Euclidean compact sets.
It is coarser than the Euclidean topology.

A filter on which the real coordinate tends to infinity (leaves every Euclidean compact set)
converges to every point. This makes every nonempty open set `U` path connected: a point `x ∈ U`
is joined to a large real number `N` by the path that is `x` at time `0` and `N - 1 + 1 / t` at
times `t > 0`; all these numbers lie outside the bounded complement of `U`.

## Main definitions

* `TopologyByExample.CompactComplement`: a type synonym for `ℝ`, carrying the compact complement
  topology.
* `TopologyByExample.CompactComplement.toReal`, `.ofReal`: the identity maps to and from `ℝ`.

## Main statements

* `TopologyByExample.CompactComplement.isOpen_iff`, `.isClosed_iff`: the open and closed sets.
* `TopologyByExample.CompactComplement.continuous_ofReal`: the topology is coarser than the
  Euclidean one.
* `TopologyByExample.CompactComplement.tendsto_nhds_of_tendsto_cocompact`,
  `.tendsto_atTop_nhds_of_tendsto_cocompact`: a filter (a sequence) leaving every Euclidean compact
  set converges to every point.
* `TopologyByExample.CompactComplement.instT1Space`, `.instCompactSpace`,
  `.instPreirreducibleSpace`, `.instSecondCountableTopology`, `.instLocallyPathConnectedSpace`,
  `.not_ultraconnectedSpace`, `.not_not_isMeagre_univ`.

## Tags

compact complement topology, hyperconnected, T₁, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology unitInterval

namespace TopologyByExample

/-- The real line with the *compact complement topology*, whose open sets are `∅` and the
complements of the Euclidean compact sets. -/
def CompactComplement : Type := ℝ

namespace CompactComplement

/-- The identity map from the compact complement topology to `ℝ`. -/
def toReal : CompactComplement ≃ ℝ := Equiv.refl ℝ

/-- The point of the compact complement topology with real coordinate `r`. -/
def ofReal (r : ℝ) : CompactComplement := toReal.symm r

/-- The real coordinate of `ofReal r` is `r`. -/
@[simp] theorem toReal_ofReal (r : ℝ) : toReal (ofReal r) = r := rfl

/-- The point with the real coordinate of `x` is `x`. -/
@[simp] theorem ofReal_toReal (x : CompactComplement) : ofReal (toReal x) = x := rfl

/-- Every point has a real coordinate. -/
theorem ofReal_surjective : Function.Surjective ofReal := fun x ↦ ⟨toReal x, rfl⟩

/-- The compact complement topology is nonempty. -/
instance : Nonempty CompactComplement := ⟨ofReal 0⟩

/-- The compact complement topology: a set is open if it is empty or its complement is compact in
the Euclidean topology. -/
instance : TopologicalSpace CompactComplement where
  IsOpen s := s = ∅ ∨ IsCompact (ofReal ⁻¹' sᶜ)
  isOpen_univ := Or.inr (by simp only [compl_univ, preimage_empty, finite_empty, Finite.isCompact])
  isOpen_inter s t hs ht := by
    rcases hs with rfl | hs
    · exact Or.inl (empty_inter t)
    rcases ht with rfl | ht
    · exact Or.inl (inter_empty s)
    refine Or.inr ?_
    rw [compl_inter, preimage_union]
    exact hs.union ht
  isOpen_sUnion S hS := by
    by_cases h : ∀ s ∈ S, s = ∅
    · exact Or.inl (sUnion_eq_empty.2 h)
    obtain ⟨s, hsS, hs⟩ := not_forall₂.1 h
    refine Or.inr ?_
    have hsc : IsCompact (ofReal ⁻¹' sᶜ) := (hS s hsS).resolve_left hs
    refine hsc.of_isClosed_subset ?_
      (preimage_mono (compl_subset_compl.2 (subset_sUnion_of_mem hsS)))
    rw [preimage_compl, isClosed_compl_iff, preimage_sUnion]
    refine isOpen_biUnion fun t ht ↦ ?_
    rcases hS t ht with rfl | htc
    · simp only [preimage_empty, isOpen_empty]
    · have := htc.isClosed.isOpen_compl
      rwa [← preimage_compl, compl_compl] at this

/-- A set is open in the compact complement topology if and only if it is empty or its complement
is compact in the Euclidean topology. -/
theorem isOpen_iff {s : Set CompactComplement} : IsOpen s ↔ s = ∅ ∨ IsCompact (ofReal ⁻¹' sᶜ) :=
  Iff.rfl

/-- A set is closed in the compact complement topology if and only if it is the whole space or it
is compact in the Euclidean topology. -/
theorem isClosed_iff {s : Set CompactComplement} :
    IsClosed s ↔ s = univ ∨ IsCompact (ofReal ⁻¹' s) := by
  rw [← isOpen_compl_iff, isOpen_iff, compl_compl, compl_empty_iff]

/-- The compact complement topology is coarser than the Euclidean topology. -/
theorem continuous_ofReal : Continuous ofReal := by
  refine continuous_def.2 fun s hs ↦ ?_
  rcases isOpen_iff.1 hs with rfl | hs
  · simp only [preimage_empty, isOpen_empty]
  · have := hs.isClosed.isOpen_compl
    rwa [← preimage_compl, compl_compl] at this

/-- The complement of a nonempty open set is compact in the Euclidean topology. -/
theorem isCompact_compl_of_isOpen {s : Set CompactComplement} (hs : IsOpen s) (hne : s.Nonempty) :
    IsCompact (ofReal ⁻¹' sᶜ) :=
  (isOpen_iff.1 hs).resolve_left hne.ne_empty

/-- The compact complement topology is T₁: a point is compact in the Euclidean topology. -/
instance instT1Space : T1Space CompactComplement :=
  ⟨fun x ↦ isClosed_iff.2 (Or.inr (show IsCompact ({toReal x} : Set ℝ) from isCompact_singleton))⟩

/-- The compact complement topology is compact: the member of an open cover containing `0` misses
only a Euclidean compact set, which is compact in the coarser topology too, so finitely many
members cover it. -/
instance instCompactSpace : CompactSpace CompactComplement := by
  classical
  refine ⟨isCompact_of_finite_subcover fun U hU hcover ↦ ?_⟩
  obtain ⟨i, hi⟩ := mem_iUnion.1 (hcover (mem_univ (ofReal 0)))
  have hK : IsCompact (U i)ᶜ := by
    have := (isCompact_compl_of_isOpen (hU i) ⟨_, hi⟩).image continuous_ofReal
    rwa [image_preimage_eq _ ofReal_surjective] at this
  obtain ⟨t, ht⟩ := hK.elim_finite_subcover U hU fun x _ ↦ hcover (mem_univ x)
  refine ⟨insert i t, fun x _ ↦ ?_⟩
  by_cases hx : x ∈ U i
  · exact mem_iUnion₂.2 ⟨i, Finset.mem_insert_self i t, hx⟩
  · obtain ⟨j, hj, hxj⟩ := mem_iUnion₂.1 (ht hx)
    exact mem_iUnion₂.2 ⟨j, Finset.mem_insert_of_mem hj, hxj⟩

/-- The compact complement topology is hyperconnected: the complements of two nonempty open sets
are Euclidean compact, so their union is not all of `ℝ`. -/
instance instPreirreducibleSpace : PreirreducibleSpace CompactComplement :=
  ⟨fun u v hu hv ⟨x, _, hxu⟩ ⟨y, _, hyv⟩ ↦ by
    have hK := (isCompact_compl_of_isOpen hu ⟨x, hxu⟩).union
      (isCompact_compl_of_isOpen hv ⟨y, hyv⟩)
    obtain ⟨r, hr⟩ := (ne_univ_iff_exists_notMem _).1 hK.ne_univ
    simp only [mem_union, mem_preimage, mem_compl_iff, not_or, not_not] at hr
    exact ⟨ofReal r, trivial, hr.1, hr.2⟩⟩

/-- The basic open set `ℝ \ ([-n, p] ∪ [q, n])`. -/
def basicSet (p q : ℚ) (n : ℕ) : Set CompactComplement :=
  {x | toReal x ∉ Icc (-n : ℝ) p ∪ Icc (q : ℝ) n}

/-- The basic sets are open: their complements are compact intervals. -/
theorem isOpen_basicSet (p q : ℚ) (n : ℕ) : IsOpen (basicSet p q n) := by
  refine isOpen_iff.2 (Or.inr ?_)
  have : ofReal ⁻¹' (basicSet p q n)ᶜ = Icc (-n : ℝ) p ∪ Icc (q : ℝ) n := by
    ext r
    simp only [basicSet, mem_preimage, mem_compl_iff, mem_ofPred_eq, not_not, toReal_ofReal]
  rw [this]
  exact isCompact_Icc.union isCompact_Icc

/-- The sets `ℝ \ ([-n, p] ∪ [q, n])`, with `p` and `q` rational, form a base of the compact
complement topology. -/
theorem isTopologicalBasis_basicSet :
    IsTopologicalBasis (range fun a : ℚ × ℚ × ℕ ↦ basicSet a.1 a.2.1 a.2.2) := by
  refine isTopologicalBasis_of_isOpen_of_nhds ?_ fun x u hxu hu ↦ ?_
  · rintro _ ⟨a, rfl⟩
    exact isOpen_basicSet _ _ _
  set K := ofReal ⁻¹' uᶜ with hKdef
  have hK : IsCompact K := isCompact_compl_of_isOpen hu ⟨x, hxu⟩
  have hxK : toReal x ∈ Kᶜ := by simpa only [hKdef, preimage_compl, compl_compl, mem_preimage,
      ofReal_toReal] using hxu
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 hK.isClosed.isOpen_compl (toReal x) hxK
  obtain ⟨lo, hlo⟩ := hK.bddBelow
  obtain ⟨hi, hhi⟩ := hK.bddAbove
  obtain ⟨n, hn⟩ := exists_nat_ge (max (-lo) hi)
  obtain ⟨p, hp₁, hp₂⟩ := exists_rat_btwn (show toReal x - ε < toReal x by linarith)
  obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (show toReal x < toReal x + ε by linarith)
  refine ⟨basicSet p q n, ⟨(p, q, n), rfl⟩, ?_, fun y hy ↦ ?_⟩
  · simp only [basicSet, mem_ofPred_eq, mem_union, mem_Icc, not_or, not_and, not_le]
    exact ⟨fun _ ↦ hp₂, fun h ↦ absurd h (not_le.2 hq₁)⟩
  · by_contra hyu
    have hyK : toReal y ∈ K := by simpa only [hKdef, preimage_compl, mem_compl_iff, mem_preimage,
        ofReal_toReal] using hyu
    have hyb : toReal y ∉ Metric.ball (toReal x) ε := fun h ↦ hball h hyK
    rw [Metric.mem_ball, Real.dist_eq, not_lt] at hyb
    have h₁ := hlo hyK
    have h₂ := hhi hyK
    have hn₁ : -lo ≤ n := (le_max_left _ _).trans hn
    have hn₂ : hi ≤ n := (le_max_right _ _).trans hn
    apply hy
    rcases le_or_gt (toReal y) (toReal x) with h | h
    · rw [abs_of_nonpos (by linarith)] at hyb
      exact Or.inl ⟨by linarith, by linarith⟩
    · rw [abs_of_pos (by linarith)] at hyb
      exact Or.inr ⟨by linarith, by linarith⟩

/-- The compact complement topology is second countable. -/
instance instSecondCountableTopology : SecondCountableTopology CompactComplement :=
  isTopologicalBasis_basicSet.secondCountableTopology (countable_range _)

/-- In the compact complement topology, a filter along which the real coordinate leaves every
Euclidean compact set converges to every point. -/
theorem tendsto_nhds_of_tendsto_cocompact {α : Type*} {l : Filter α} {f : α → CompactComplement}
    (h : Tendsto (fun a ↦ toReal (f a)) l (cocompact ℝ)) (x : CompactComplement) :
    Tendsto f l (𝓝 x) := by
  refine tendsto_nhds.2 fun s hs hxs ↦ ?_
  filter_upwards [h (isCompact_compl_of_isOpen hs ⟨x, hxs⟩).compl_mem_cocompact] with a ha
  simpa only [mem_preimage, preimage_compl, compl_compl, ofReal_toReal] using ha

/-- In the compact complement topology, a sequence that eventually leaves every Euclidean compact
set converges to every point. -/
theorem tendsto_atTop_nhds_of_tendsto_cocompact {u : ℕ → CompactComplement}
    (h : Tendsto (fun n ↦ toReal (u n)) atTop (cocompact ℝ)) (x : CompactComplement) :
    Tendsto u atTop (𝓝 x) :=
  tendsto_nhds_of_tendsto_cocompact h x

/-- In the compact complement topology, a point `x` of a set `U` containing every real number
`r ≥ N` is joined to `N` by a path in `U`: the path is `x` at time `0` and `N - 1 + 1 / t` at
times `t > 0`. -/
theorem joinedIn_of_forall_ge {U : Set CompactComplement} {x : CompactComplement} (hx : x ∈ U)
    {N : ℝ} (hN : ∀ r, N ≤ r → ofReal r ∈ U) : JoinedIn U x (ofReal N) := by
  let g : ℝ → CompactComplement := fun s ↦ if s ≤ 0 then x else ofReal (N - 1 + s⁻¹)
  have hg : Continuous g := by
    refine continuous_iff_continuousAt.2 fun s ↦ ?_
    rcases lt_trichotomy s 0 with hs | rfl | hs
    · have : g =ᶠ[𝓝 s] fun _ ↦ x := by
        filter_upwards [Iio_mem_nhds hs] with r hr
        simp only [(mem_Iio.1 hr).le, ↓reduceIte, g]
      exact continuousAt_const.congr this.symm
    · change Tendsto g (𝓝 0) (𝓝 (g 0))
      rw [← nhdsLE_sup_nhdsGT, tendsto_sup]
      have hg0 : g 0 = x := by simp only [Std.le_refl, ↓reduceIte, g]
      rw [hg0]
      constructor
      · have : g =ᶠ[𝓝[≤] 0] fun _ ↦ x := by
          filter_upwards [self_mem_nhdsWithin] with r hr
          simp only [mem_Iic.1 hr, ↓reduceIte, g]
        exact tendsto_const_nhds.congr' this.symm
      · refine tendsto_nhds_of_tendsto_cocompact ?_ x
        refine Tendsto.mono_right ?_ atTop_le_cocompact
        refine (tendsto_atTop_add_const_left _ (N - 1) tendsto_inv_nhdsGT_zero).congr' ?_
        filter_upwards [self_mem_nhdsWithin] with r hr
        simp only [not_le.2 (mem_Ioi.1 hr), ↓reduceIte, toReal_ofReal, g]
    · have : (fun r ↦ ofReal (N - 1 + r⁻¹)) =ᶠ[𝓝 s] g := by
        filter_upwards [Ioi_mem_nhds hs] with r hr
        simp only [not_le.2 (mem_Ioi.1 hr), ↓reduceIte, g]
      refine ContinuousAt.congr ?_ this
      exact continuous_ofReal.continuousAt.comp
        (continuousAt_const.add (continuousAt_inv₀ hs.ne'))
  refine ⟨⟨⟨fun t ↦ g t, hg.comp continuous_subtypeVal⟩, by simp [g], by simp [g]⟩,
    fun t ↦ ?_⟩
  change g t ∈ U
  by_cases ht : (t : ℝ) ≤ 0
  · simpa [g, ht] using hx
  · have hgt : g t = ofReal (N - 1 + (t : ℝ)⁻¹) := by simp [g, ht]
    rw [hgt]
    refine hN _ ?_
    have : 1 ≤ (t : ℝ)⁻¹ := (one_le_inv₀ (lt_of_not_ge ht)).2 t.property.2
    linarith

/-- In the compact complement topology every nonempty open set is path connected: its points are
all joined to a large real number. -/
theorem isPathConnected_of_isOpen {U : Set CompactComplement} (hU : IsOpen U) (hne : U.Nonempty) :
    IsPathConnected U := by
  obtain ⟨b, hb⟩ := (isCompact_compl_of_isOpen hU hne).bddAbove
  have hN (r : ℝ) (hr : b + 1 ≤ r) : ofReal r ∈ U := by
    by_contra h
    have := hb (show r ∈ ofReal ⁻¹' Uᶜ from h)
    linarith
  exact ⟨ofReal (b + 1), hN _ le_rfl, fun {_} hy ↦ (joinedIn_of_forall_ge hy hN).symm⟩

/-- The compact complement topology is locally path connected: its open sets are path
connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace CompactComplement :=
  .of_bases (fun x ↦ nhds_basis_opens x) fun _ _ h ↦ isPathConnected_of_isOpen h.2 ⟨_, h.1⟩

/-- The compact complement topology is not ultraconnected: the closures of the points `0` and `1`
are the singletons themselves. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace CompactComplement := fun h ↦ by
  obtain ⟨z, hz₀, hz₁⟩ := h.closure_inter_closure_nonempty (ofReal 0) (ofReal 1)
  rw [closure_singleton, mem_singleton_iff] at hz₀ hz₁
  have := congrArg toReal (hz₀.symm.trans hz₁)
  simp only [toReal_ofReal, zero_ne_one] at this

/-- The compact complement topology is meagre in itself: it is the union of the closed sets
`[-n, n]`, which have empty interior since a nonempty open set contains all large numbers. -/
theorem isMeagre_univ : IsMeagre (univ : Set CompactComplement) := by
  have hcover : (univ : Set CompactComplement) ⊆ ⋃ n : ℕ, toReal ⁻¹' Icc (-n : ℝ) n := by
    intro x _
    obtain ⟨n, hn⟩ := exists_nat_ge |toReal x|
    exact mem_iUnion.2 ⟨n, abs_le.1 hn⟩
  refine (isMeagre_iUnion fun n ↦ ?_).mono hcover
  refine IsNowhereDense.isMeagre ?_
  have hC : IsClosed (toReal ⁻¹' Icc (-n : ℝ) n) :=
    isClosed_iff.2 (Or.inr (show IsCompact (Icc (-n : ℝ) n) from isCompact_Icc))
  rw [hC.isNowhereDense_iff]
  refine eq_empty_of_forall_notMem fun x hx ↦ ?_
  obtain ⟨b, hb⟩ := (isCompact_compl_of_isOpen isOpen_interior ⟨x, hx⟩).bddAbove
  have hr : ofReal (max b n + 1) ∉ interior (toReal ⁻¹' Icc (-n : ℝ) n) := fun h ↦ by
    have := (interior_subset h).2
    simp only [toReal_ofReal] at this
    linarith [le_max_right b (n : ℝ)]
  have := hb (show max b n + 1 ∈ ofReal ⁻¹' (interior (toReal ⁻¹' Icc (-n : ℝ) n))ᶜ from hr)
  linarith [le_max_left b (n : ℝ)]

/-- The compact complement topology is not of second category. -/
theorem not_not_isMeagre_univ : ¬¬IsMeagre (univ : Set CompactComplement) :=
  fun h ↦ h isMeagre_univ

end CompactComplement

end TopologyByExample

end
end _Consolidated_001

-- Source: TopologyByExample.Spaces.OverlappingInterval
section _Consolidated_002

/-!
# The overlapping interval topology

The *overlapping interval topology* on `[-1, 1]` is generated by the intervals `[-1, b)` with
`b > 0` and `(a, 1]` with `a < 0`. Every subbasic set contains `0`, so every nonempty open set
contains `0`; more precisely every open set is *star-shaped about `0`*: with a point `x` it
contains every `t * x`, `0 ≤ t ≤ 1`.

Consequences: any two nonempty open sets meet (the space is hyperconnected), a set containing
`0` is dense (the space is Baire), every open set is path connected along straight segments
(the space is locally path connected), and `0` lies in the closure of every point, which gives
a T₀ space that is not R₀. The topology is coarser than the Euclidean topology of `[-1, 1]`,
so the space is compact. The points `-1` and `1` have disjoint closures (the space is not
ultraconnected), and the rational subbasic sets generate the same topology (the space is second
countable). The underlying set is uncountable.

## Main definitions

* `TopologyByExample.OverlappingInterval`: a type synonym for `Set.Icc (-1 : ℝ) 1`, carrying the
  overlapping interval topology.
* `TopologyByExample.OverlappingInterval.toIcc`: the identity equivalence with `Set.Icc (-1) 1`.
* `TopologyByExample.OverlappingInterval.scale`: the point `t * x`.

## Main statements

* `TopologyByExample.OverlappingInterval.scale_mem`: open sets are star-shaped about `0`.
* `TopologyByExample.OverlappingInterval.zero_mem_of_isOpen`: every nonempty open set
  contains `0`.
* `TopologyByExample.OverlappingInterval.continuous_ofIcc`: the topology is coarser than the
  Euclidean one.
* `TopologyByExample.OverlappingInterval.instT0Space`, `.not_r0Space`, `.instCompactSpace`,
  `.instPreirreducibleSpace`, `.instSecondCountableTopology`, `.instLocallyPathConnectedSpace`,
  `.not_ultraconnectedSpace`, `.not_countable`, `.instBaireSpace`.

## Tags

overlapping interval topology, hyperconnected, T₀, not R₀, counterexample

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

open Set Filter TopologicalSpace
open scoped Topology unitInterval

namespace TopologyByExample

/-- The interval `[-1, 1]` with the *overlapping interval topology*, generated by the intervals
`[-1, b)` with `b > 0` and `(a, 1]` with `a < 0`. -/
def OverlappingInterval : Type := Icc (-1 : ℝ) 1

namespace OverlappingInterval

/-- The identity equivalence between the overlapping interval and `Set.Icc (-1 : ℝ) 1`. -/
def toIcc : OverlappingInterval ≃ Icc (-1 : ℝ) 1 := Equiv.refl _

/-- The real number underlying a point of the overlapping interval. -/
def toReal (x : OverlappingInterval) : ℝ := (toIcc x : ℝ)

/-- The real coordinate of a point lies in `[-1, 1]`. -/
theorem toReal_mem (x : OverlappingInterval) : toReal x ∈ Icc (-1 : ℝ) 1 := (toIcc x).property

/-- A point is determined by its real coordinate. -/
theorem toReal_injective : Function.Injective toReal :=
  Subtype.val_injective.comp toIcc.injective

/-- The subbasis of the overlapping interval topology: the sets `[-1, b)` with `b > 0` and
`(a, 1]` with `a < 0`. -/
def subbasis : Set (Set OverlappingInterval) :=
  {s | ∃ b : ℝ, 0 < b ∧ s = {x | toReal x < b}} ∪ {s | ∃ a : ℝ, a < 0 ∧ s = {x | a < toReal x}}

/-- The overlapping interval topology. -/
instance : TopologicalSpace OverlappingInterval := generateFrom subbasis

/-- The subbasic sets `[-1, b)`, `b > 0`, are open. -/
theorem isOpen_lt {b : ℝ} (hb : 0 < b) : IsOpen {x : OverlappingInterval | toReal x < b} :=
  isOpen_generateFrom_of_mem (.inl ⟨b, hb, rfl⟩)

/-- The subbasic sets `(a, 1]`, `a < 0`, are open. -/
theorem isOpen_gt {a : ℝ} (ha : a < 0) : IsOpen {x : OverlappingInterval | a < toReal x} :=
  isOpen_generateFrom_of_mem (.inr ⟨a, ha, rfl⟩)

/-- The point with real coordinate `r ∈ [-1, 1]`. -/
def mk (r : ℝ) (h : r ∈ Icc (-1 : ℝ) 1) : OverlappingInterval := toIcc.symm ⟨r, h⟩

/-- The real coordinate of `mk r h` is `r`. -/
@[simp] theorem toReal_mk (r : ℝ) (h : r ∈ Icc (-1 : ℝ) 1) : toReal (mk r h) = r := rfl

/-- The point `0`. -/
def zero : OverlappingInterval := mk 0 ⟨by norm_num, by norm_num⟩

/-- The overlapping interval is nonempty. -/
instance : Nonempty OverlappingInterval := ⟨zero⟩

/-- The point `t * x`, for `t ∈ [0, 1]`. -/
def scale (t : I) (x : OverlappingInterval) : OverlappingInterval :=
  mk (t * toReal x) <| by
    obtain ⟨h₁, h₂⟩ := toReal_mem x
    obtain ⟨ht₀, ht₁⟩ := t.property
    constructor <;> nlinarith

/-- The real coordinate of `t * x`. -/
@[simp] theorem toReal_scale (t : I) (x : OverlappingInterval) :
    toReal (scale t x) = t * toReal x := rfl

/-- Scaling by `0` gives the point `0`. -/
theorem scale_zero (x : OverlappingInterval) : scale 0 x = zero :=
  toReal_injective (by simp [zero])

/-- Scaling by `1` is the identity. -/
theorem scale_one (x : OverlappingInterval) : scale 1 x = x :=
  toReal_injective (by simp)

/-- Every open set of the overlapping interval topology is star-shaped about `0`: with a point
`x` it contains `t * x` for every `t ∈ [0, 1]`. -/
theorem scale_mem {U : Set OverlappingInterval} (hU : IsOpen U) {x : OverlappingInterval}
    (hx : x ∈ U) (t : I) : scale t x ∈ U := by
  have hU' : GenerateOpen subbasis U := hU
  clear hU
  induction hU' generalizing x with
  | basic s hs =>
    obtain ⟨ht₀, ht₁⟩ := t.property
    rcases hs with ⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩
    · change toReal x < b at hx
      change (t : ℝ) * toReal x < b
      rcases le_or_gt 0 (toReal x) with h | h <;> nlinarith
    · change a < toReal x at hx
      change a < (t : ℝ) * toReal x
      rcases le_or_gt 0 (toReal x) with h | h <;> nlinarith
  | univ => trivial
  | inter s u _ _ ihs ihu => exact ⟨ihs hx.1, ihu hx.2⟩
  | sUnion S _ ih =>
    obtain ⟨s, hs, hxs⟩ := hx
    exact ⟨s, hs, ih s hs hxs⟩

/-- Every nonempty open set of the overlapping interval topology contains `0`. -/
theorem zero_mem_of_isOpen {U : Set OverlappingInterval} (hU : IsOpen U) (hne : U.Nonempty) :
    zero ∈ U := by
  obtain ⟨x, hx⟩ := hne
  simpa only [scale_zero] using scale_mem hU hx 0

/-- The overlapping interval topology is coarser than the Euclidean topology on `[-1, 1]`: the
identity from the Euclidean interval is continuous. -/
theorem continuous_ofIcc : Continuous (toIcc.symm : Icc (-1 : ℝ) 1 → OverlappingInterval) := by
  refine continuous_generateFrom_iff.2 ?_
  rintro s (⟨b, -, rfl⟩ | ⟨a, -, rfl⟩)
  · exact _root_.isOpen_lt continuous_subtypeVal continuous_const
  · exact _root_.isOpen_lt continuous_const continuous_subtypeVal

/-- The overlapping interval topology is T₀: of two distinct points, one lies in a subbasic set
that misses the other. -/
instance instT0Space : T0Space OverlappingInterval := by
  refine (t0Space_iff_inseparable _).2 fun x y h ↦ toReal_injective ?_
  have key (s : Set OverlappingInterval) (hs : IsOpen s) : x ∈ s ↔ y ∈ s :=
    inseparable_iff_forall_isOpen.1 h s hs
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hlt
  · by_cases hx : toReal x < 0
    · exact lt_irrefl (toReal x) ((key _ (isOpen_gt hx)).2 hlt)
    · exact lt_irrefl (toReal y) ((key _ (isOpen_lt (b := toReal y) (by linarith))).1 hlt)
  · by_cases hy : toReal y < 0
    · exact lt_irrefl (toReal y) ((key _ (isOpen_gt hy)).1 hlt)
    · exact lt_irrefl (toReal x) ((key _ (isOpen_lt (b := toReal x) (by linarith))).2 hlt)

/-- The point `1`. -/
def one : OverlappingInterval := mk 1 ⟨by norm_num, by norm_num⟩

/-- The point `-1`. -/
def negOne : OverlappingInterval := mk (-1) ⟨by norm_num, by norm_num⟩

/-- The overlapping interval topology is not R₀: `1` lies in the closure of `{0}` (every open set
containing `1` contains `0`), but `0` does not lie in the closure of `{1}`. -/
theorem not_r0Space : ¬R0Space OverlappingInterval := by
  intro h
  have h₁ : zero ⤳ one :=
    specializes_iff_forall_open.2 fun s hs hone ↦ zero_mem_of_isOpen hs ⟨one, hone⟩
  have h₂ : one ⤳ zero := h₁.symm
  have := specializes_iff_forall_open.1 h₂ _ (isOpen_lt (b := 1 / 2) (by norm_num))
    (by simp [zero])
  simp only [one_div, one, mem_ofPred_eq, toReal_mk] at this
  norm_num at this

/-- The overlapping interval is compact, being a continuous image of the Euclidean `[-1, 1]`. -/
instance instCompactSpace : CompactSpace OverlappingInterval :=
  have : CompactSpace (Icc (-1 : ℝ) 1) := isCompact_iff_compactSpace.1 isCompact_Icc
  Function.Surjective.compactSpace continuous_ofIcc toIcc.symm.surjective

/-- The overlapping interval topology is hyperconnected: any two nonempty open sets contain `0`. -/
instance instPreirreducibleSpace : PreirreducibleSpace OverlappingInterval :=
  ⟨fun _ _ hU hV ⟨x, _, hxU⟩ ⟨y, _, hyV⟩ ↦
    ⟨zero, trivial, zero_mem_of_isOpen hU ⟨x, hxU⟩, zero_mem_of_isOpen hV ⟨y, hyV⟩⟩⟩

/-- The subbasic sets with rational endpoints. -/
def ratSubbasis : Set (Set OverlappingInterval) :=
  {s | ∃ q : ℚ, 0 < q ∧ s = {x | toReal x < q}} ∪ {s | ∃ q : ℚ, q < 0 ∧ s = {x | q < toReal x}}

/-- There are countably many rational subbasic sets. -/
theorem countable_ratSubbasis : ratSubbasis.Countable := by
  refine ((countable_range fun q : ℚ ↦ {x : OverlappingInterval | toReal x < q}).union
    (countable_range fun q : ℚ ↦ {x : OverlappingInterval | q < toReal x})).mono ?_
  rintro s (⟨q, -, rfl⟩ | ⟨q, -, rfl⟩)
  · exact Or.inl ⟨q, rfl⟩
  · exact Or.inr ⟨q, rfl⟩

/-- The rational subbasic sets generate the overlapping interval topology. -/
theorem generateFrom_ratSubbasis :
    generateFrom ratSubbasis = (inferInstance : TopologicalSpace OverlappingInterval) := by
  refine le_antisymm ?_ ?_
  · refine le_generateFrom_iff_subset_isOpen.2 ?_
    rintro s (⟨b, hb, rfl⟩ | ⟨a, ha, rfl⟩)
    · have : {x : OverlappingInterval | toReal x < b} =
          ⋃ q ∈ {q : ℚ | 0 < q ∧ (q : ℝ) < b}, {x | toReal x < q} := by
        ext x
        simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
        refine ⟨fun hx ↦ ?_, fun ⟨q, ⟨_, hqb⟩, hxq⟩ ↦ hxq.trans hqb⟩
        obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (max_lt hx hb)
        exact ⟨q, ⟨by exact_mod_cast (le_max_right _ _).trans_lt hq₁, hq₂⟩,
          (le_max_left _ _).trans_lt hq₁⟩
      rw [this]
      let : TopologicalSpace OverlappingInterval := generateFrom ratSubbasis
      exact isOpen_biUnion fun q hq ↦ isOpen_generateFrom_of_mem (Or.inl ⟨q, hq.1, rfl⟩)
    · have : {x : OverlappingInterval | a < toReal x} =
          ⋃ q ∈ {q : ℚ | q < 0 ∧ a < (q : ℝ)}, {x | (q : ℝ) < toReal x} := by
        ext x
        simp only [mem_ofPred_eq, mem_iUnion, exists_prop]
        refine ⟨fun hx ↦ ?_, fun ⟨q, ⟨_, haq⟩, hqx⟩ ↦ haq.trans hqx⟩
        obtain ⟨q, hq₁, hq₂⟩ := exists_rat_btwn (lt_min hx ha)
        exact ⟨q, ⟨by exact_mod_cast hq₂.trans_le (min_le_right _ _), hq₁⟩,
          hq₂.trans_le (min_le_left _ _)⟩
      rw [this]
      let : TopologicalSpace OverlappingInterval := generateFrom ratSubbasis
      exact isOpen_biUnion fun q hq ↦ isOpen_generateFrom_of_mem (Or.inr ⟨q, hq.1, rfl⟩)
  · refine le_generateFrom_iff_subset_isOpen.2 ?_
    rintro s (⟨q, hq, rfl⟩ | ⟨q, hq, rfl⟩)
    · exact isOpen_lt (by exact_mod_cast hq)
    · exact isOpen_gt (by exact_mod_cast hq)

/-- The overlapping interval is second countable: the subbasic sets with rational endpoints
generate its topology. -/
instance instSecondCountableTopology : SecondCountableTopology OverlappingInterval :=
  ⟨⟨ratSubbasis, countable_ratSubbasis, generateFrom_ratSubbasis.symm⟩⟩

/-- In the overlapping interval topology every nonempty open set is path connected: the straight
segment from `0` to a point of the set stays in it. -/
theorem isPathConnected_of_isOpen {U : Set OverlappingInterval} (hU : IsOpen U)
    (hne : U.Nonempty) : IsPathConnected U := by
  refine ⟨zero, zero_mem_of_isOpen hU hne, fun {y} hy ↦ ?_⟩
  have hc : Continuous fun t : I ↦ scale t y := by
    refine continuous_ofIcc.comp ?_
    exact (continuous_subtypeVal.mul continuous_const).subtype_mk _
  exact ⟨⟨⟨fun t ↦ scale t y, hc⟩, scale_zero y, scale_one y⟩, fun t ↦ scale_mem hU hy t⟩

/-- The overlapping interval is locally path connected: its open sets are path connected. -/
instance instLocallyPathConnectedSpace : LocallyPathConnectedSpace OverlappingInterval :=
  .of_bases (fun x ↦ nhds_basis_opens x) fun _ _ h ↦ isPathConnected_of_isOpen h.2 ⟨_, h.1⟩

/-- The overlapping interval topology is not ultraconnected: the closures of `{-1}` and `{1}` lie
in the disjoint closed sets `[-1, -1/2]` and `[1/2, 1]`. -/
theorem not_ultraconnectedSpace : ¬UltraconnectedSpace OverlappingInterval := by
  intro h
  obtain ⟨z, hz₁, hz₂⟩ := h.closure_inter_closure_nonempty negOne one
  have h₁ : closure {negOne} ⊆ {x | -1 / 2 < toReal x}ᶜ := by
    refine closure_minimal ?_ (isOpen_gt (a := -1 / 2) (by norm_num)).isClosed_compl
    simp only [singleton_subset_iff, mem_compl_iff, mem_ofPred_eq, negOne, toReal_mk]
    norm_num
  have h₂ : closure {one} ⊆ {x | toReal x < 1 / 2}ᶜ := by
    refine closure_minimal ?_ (isOpen_lt (b := 1 / 2) (by norm_num)).isClosed_compl
    simp only [singleton_subset_iff, mem_compl_iff, mem_ofPred_eq, one, toReal_mk]
    norm_num
  have h₃ := h₁ hz₁
  have h₄ := h₂ hz₂
  simp only [mem_compl_iff, mem_ofPred_eq, not_lt] at h₃ h₄
  linarith

/-- The overlapping interval is uncountable. -/
theorem not_countable : ¬Countable OverlappingInterval := by
  intro h
  have : Countable (Icc (-1 : ℝ) 1) := h
  have h₁ := Cardinal.mk_le_aleph0 (α := Icc (-1 : ℝ) 1)
  rw [Cardinal.mk_Icc_real (by norm_num)] at h₁
  exact Cardinal.aleph0_lt_continuum.not_ge h₁

/-- In the overlapping interval, a set containing `0` is dense. -/
theorem dense_of_zero_mem {s : Set OverlappingInterval} (hs : zero ∈ s) : Dense s :=
  dense_iff_inter_open.2 fun _ hU hne ↦ ⟨zero, zero_mem_of_isOpen hU hne, hs⟩

/-- The overlapping interval is a Baire space: dense open sets contain `0`, so their intersection
contains `0` and is dense. -/
instance instBaireSpace : BaireSpace OverlappingInterval where
  baire_property _ hf hd := dense_of_zero_mem <| mem_iInter.2 fun n ↦
    zero_mem_of_isOpen (hf n) (hd n).nonempty

end OverlappingInterval

end TopologyByExample

end
end _Consolidated_002

-- Source: TopologyByExample.Spaces.SineCurves
section _Consolidated_003

/-!
# The topologist's sine curves and the Warsaw circle

Let `G = {(x, sin x⁻¹) : 0 < x ≤ 1}` be the graph of `sin x⁻¹` over `(0, 1]`, a subset of the plane
`ℝ × ℝ`. This file studies four subspaces of the plane built from it:

* the *topologist's sine curve* `G ∪ {(0, 0)}`;
* the *closed topologist's sine curve* `G ∪ {0} × [-1, 1]`, the closure of `G`;
* the *extended topologist's sine curve*, the closed curve together with the top segment
  `[0, 1] × {1}`;
* the *Warsaw circle*, the closed curve closed up by an arc: the closed curve together with
  `{0} × [-2, 1]`, `[0, 1] × {-2}` and `{1} × [-2, sin 1]`.

The graph oscillates between the heights `-1` and `1` on every interval `(0, a]`. Two consequences
carry the file. First, along a path in a set whose points to the right of the vertical axis lie on
`G` (and which has no point to the left of it), the set of times at which the path is on the axis is
open as well as closed: near such a time the second coordinate moves by less than `1`, while if the
first coordinate became positive it would sweep an interval `[0, a]` and the second coordinate would
take both values `1` and `-1`. So no path joins a point of the axis to a point of `G`. Second, near
`(0, 0)` such sets are not locally connected: a connected neighbourhood of `(0, 0)` inside the box
`x < 1 / 2`, `|y| < 1 / 2` would project onto an interval `[0, x₀]` of first coordinates, but over
some `x₁ ∈ (0, x₀)` the only point is `(x₁, 1)`, outside the box.

## Main definitions

* `TopologyByExample.SineCurves.graph`, `TopologyByExample.SineCurves.limitSegment`, and the four
  sets `sineCurve`, `closedSineCurve`, `extendedSineCurve`, `warsawCircle`.
* `TopologyByExample.TopologistsSineCurve`, `TopologyByExample.ClosedTopologistsSineCurve`,
  `TopologyByExample.ExtendedTopologistsSineCurve`, `TopologyByExample.WarsawCircle`: the four
  spaces, as subtypes of the plane.

## Main statements

* `TopologyByExample.SineCurves.fst_eq_zero_iff_of_joinedIn`: in a set whose points satisfy
  `0 ≤ x` and, if `0 < x`, `y = sin x⁻¹`, a path cannot join a point of the vertical axis to a point
  off it.
* `TopologyByExample.SineCurves.not_locallyConnectedSpace_of_subset`: a subset of the plane
  containing `(0, 0)` and `G`, and meeting the box `0 < x < 1 / 2`, `|y| < 1 / 2` only in `G`, is
  not locally connected.
* `TopologyByExample.SineCurves.closure_graph`: the closure of `G` is the closed sine curve.
* `TopologyByExample.TopologistsSineCurve.joined_iff`,
  `TopologyByExample.ClosedTopologistsSineCurve.joined_iff`: two points are joined by a path if and
  only if both lie on the vertical axis or both lie off it.
* The values of the four spaces: compactness, complete metrizability, σ-compactness, connectedness,
  path connectedness, local connectedness, weak local compactness and total path disconnectedness.

## Tags

topologist's sine curve, Warsaw circle, connected, path connected, locally connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Filter Set Topology TopologicalSpace Real

namespace TopologyByExample

namespace SineCurves

/-! ### The sets -/

/-- The graph `{(x, sin x⁻¹) : 0 < x ≤ 1}` of `sin x⁻¹` over `(0, 1]`. -/
noncomputable def graph : Set (ℝ × ℝ) := (fun x : ℝ ↦ (x, sin x⁻¹)) '' Ioc 0 1

/-- The limit segment `{0} × [-1, 1]` of the graph. -/
def limitSegment : Set (ℝ × ℝ) := {0} ×ˢ Icc (-1) 1

/-- The top segment `[0, 1] × {1}` of the extended sine curve. -/
def topSegment : Set (ℝ × ℝ) := Icc 0 1 ×ˢ {1}

/-- The arc closing up the Warsaw circle: `{0} × [-2, 1]`, `[0, 1] × {-2}` and
`{1} × [-2, sin 1]`. -/
noncomputable def warsawArc : Set (ℝ × ℝ) :=
  {0} ×ˢ Icc (-2) 1 ∪ Icc 0 1 ×ˢ {-2} ∪ {1} ×ˢ Icc (-2) (sin 1)

/-- The topologist's sine curve `G ∪ {(0, 0)}`. -/
noncomputable def sineCurve : Set (ℝ × ℝ) := insert (0, 0) graph

/-- The closed topologist's sine curve `G ∪ {0} × [-1, 1]`. -/
noncomputable def closedSineCurve : Set (ℝ × ℝ) := graph ∪ limitSegment

/-- The extended topologist's sine curve: the closed sine curve and the top segment
`[0, 1] × {1}`. -/
noncomputable def extendedSineCurve : Set (ℝ × ℝ) := closedSineCurve ∪ topSegment

/-- The Warsaw circle: the closed sine curve closed up by the arc `warsawArc`. -/
noncomputable def warsawCircle : Set (ℝ × ℝ) := closedSineCurve ∪ warsawArc

/-! ### The graph -/

/-- The map `x ↦ (x, sin x⁻¹)` is continuous on the positive reals. -/
theorem continuousOn_graphMap :
    ContinuousOn (fun x : ℝ ↦ (x, sin x⁻¹)) (Ioi 0) :=
  continuousOn_id.prodMk (continuous_sin.comp_continuousOn
    (continuousOn_inv₀.mono fun _ hx ↦ (mem_Ioi.1 hx).ne'))

/-- A point `(x, sin x⁻¹)` with `0 < x ≤ 1` lies on the graph. -/
theorem mk_mem_graph {x : ℝ} (hx : x ∈ Ioc 0 1) : (x, sin x⁻¹) ∈ graph := ⟨x, hx, rfl⟩

/-- A point of the graph has first coordinate in `(0, 1]` and second coordinate `sin x⁻¹`. -/
theorem of_mem_graph {p : ℝ × ℝ} (hp : p ∈ graph) : p.1 ∈ Ioc 0 1 ∧ p.2 = sin p.1⁻¹ := by
  obtain ⟨x, hx, rfl⟩ := hp
  exact ⟨hx, rfl⟩

/-- The graph is path connected: it is a continuous image of `(0, 1]`. -/
theorem isPathConnected_graph : IsPathConnected graph :=
  ((convex_Ioc 0 1).isPathConnected ⟨1, by norm_num⟩).image'
    (continuousOn_graphMap.mono Ioc_subset_Ioi_self)

/-- The function `sin x⁻¹` takes every value in `[-1, 1]` on every interval `(0, a]`. -/
theorem exists_mem_Ioc_sin_inv_eq {y : ℝ} (hy : y ∈ Icc (-1 : ℝ) 1) {a : ℝ} (ha : 0 < a) :
    ∃ x ∈ Ioc 0 a, sin x⁻¹ = y := by
  obtain ⟨n, hn⟩ := exists_nat_gt a⁻¹
  have h1 := neg_pi_div_two_le_arcsin y
  have hpi := two_le_pi
  have hn0 : (0 : ℝ) < n := (inv_pos.2 ha).trans hn
  have hn1 : (1 : ℝ) ≤ n := by
    have : 0 < n := by exact_mod_cast hn0
    exact_mod_cast this
  set z := arcsin y + n * (2 * π) with hz_def
  have hz : a⁻¹ < z := by nlinarith [mul_le_mul_of_nonneg_right hn1 pi_pos.le]
  have hz0 : 0 < z := (inv_pos.2 ha).trans hz
  refine ⟨z⁻¹, ⟨inv_pos.2 hz0, (inv_le_comm₀ hz0 ha).2 hz.le⟩, ?_⟩
  rw [inv_inv, hz_def, sin_add_nat_mul_two_pi, sin_arcsin' hy]

/-! ### Paths cannot leave the vertical axis -/

/-- **The sine curve is not path connected.** Along a path in a set `X` of the plane whose points
have `0 ≤ x`, and whose points with `0 < x` lie on the graph of `sin x⁻¹`, a path starting on the
vertical axis stays on it. -/
theorem fst_eq_zero_of_joinedIn {X : Set (ℝ × ℝ)} (hX0 : ∀ p ∈ X, 0 ≤ p.1)
    (hX : ∀ p ∈ X, 0 < p.1 → p.2 = sin p.1⁻¹) {x y : ℝ × ℝ} (h : JoinedIn X x y)
    (hx : x.1 = 0) : y.1 = 0 := by
  set γ := h.somePath
  set g : ℝ → ℝ × ℝ := fun t ↦ γ.extend t with hg_def
  have hg : Continuous g := γ.continuous_extend
  have hgX : ∀ t, g t ∈ X := fun t ↦ h.somePath_mem _
  have hg1 : Continuous fun t ↦ (g t).1 := continuous_fst.comp hg
  have hclosed : IsClosed {t | (g t).1 = 0} := isClosed_eq hg1 continuous_const
  have hopen : IsOpen {t | (g t).1 = 0} := by
    rw [Metric.isOpen_iff]
    intro t ht
    have ht' : (g t).1 = 0 := ht
    obtain ⟨δ, hδ, hball⟩ := Metric.continuous_iff.1 hg t 1 one_pos
    refine ⟨δ, hδ, fun s hs ↦ ?_⟩
    have hs' : dist s t < δ := hs
    by_contra hne
    have hpos : 0 < (g s).1 := (hX0 _ (hgX s)).lt_of_ne' hne
    have key : ∀ v ∈ Icc (-1 : ℝ) 1, ∃ u, dist u t < δ ∧ (g u).2 = v := by
      intro v hv
      obtain ⟨x', hx', hsin⟩ := exists_mem_Ioc_sin_inv_eq hv hpos
      have hmem : x' ∈ uIcc (g t).1 (g s).1 := by
        rw [ht']
        exact Icc_subset_uIcc ⟨hx'.1.le, hx'.2⟩
      obtain ⟨u, hu, hux⟩ := intermediate_value_uIcc hg1.continuousOn hmem
      refine ⟨u, ?_, ?_⟩
      · rw [dist_comm]
        exact (Real.dist_left_le_of_mem_uIcc hu).trans_lt (by rwa [dist_comm])
      · have hux' : (g u).1 = x' := hux
        rw [hX _ (hgX u) (hux' ▸ hx'.1), hux', hsin]
    obtain ⟨u, hu, hu1⟩ := key 1 ⟨by norm_num, le_rfl⟩
    obtain ⟨v, hv, hv1⟩ := key (-1) ⟨le_rfl, by norm_num⟩
    have h2 : dist (g u) (g v) < 2 := by
      have := dist_triangle_right (g u) (g v) (g t)
      linarith [hball u hu, hball v hv]
    have h3 : dist (g u).2 (g v).2 ≤ dist (g u) (g v) := by
      rw [Prod.dist_eq]
      exact le_max_right _ _
    rw [hu1, hv1, Real.dist_eq] at h3
    norm_num at h3
    linarith
  have h0 : (0 : ℝ) ∈ {t | (g t).1 = 0} := by
    change (γ.extend 0).1 = 0
    rw [Path.extend_zero]
    exact hx
  have huniv := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨0, h0⟩
  have h1 : (g 1).1 = 0 := (huniv.symm ▸ mem_univ (1 : ℝ) :)
  simpa only [hg_def, mem_Icc, zero_le_one, Std.le_refl, and_self, Path.extend_apply, Icc.mk_one,
      Path.target] using h1

/-- In a set `X` of the plane whose points have `0 ≤ x`, and whose points with `0 < x` lie on the
graph of `sin x⁻¹`, two points joined by a path are both on the vertical axis or both off it. -/
theorem fst_eq_zero_iff_of_joinedIn {X : Set (ℝ × ℝ)} (hX0 : ∀ p ∈ X, 0 ≤ p.1)
    (hX : ∀ p ∈ X, 0 < p.1 → p.2 = sin p.1⁻¹) {x y : ℝ × ℝ} (h : JoinedIn X x y) :
    x.1 = 0 ↔ y.1 = 0 :=
  ⟨fst_eq_zero_of_joinedIn hX0 hX h, fst_eq_zero_of_joinedIn hX0 hX h.symm⟩

/-! ### Not locally connected -/

/-- A subset `X` of the plane containing `(0, 0)` and the graph `G`, whose points in the box
`0 < x < 1 / 2`, `|y| < 1 / 2` all lie on `G`, is not locally connected: `(0, 0)` has no connected
neighbourhood inside the box. -/
theorem not_locallyConnectedSpace_of_subset {X : Set (ℝ × ℝ)} (h0 : ((0 : ℝ), (0 : ℝ)) ∈ X)
    (hgraph : graph ⊆ X)
    (hX : ∀ p ∈ X, 0 < p.1 → p.1 < 1 / 2 → |p.2| < 1 / 2 → p.2 = sin p.1⁻¹) :
    ¬LocallyConnectedSpace X := by
  intro hlc
  set p : X := ⟨(0, 0), h0⟩
  set U : Set X := {q | (q : ℝ × ℝ).1 < 1 / 2 ∧ |(q : ℝ × ℝ).2| < 1 / 2} with hU_def
  have hUo : IsOpen U :=
    (isOpen_lt (continuous_fst.comp continuous_subtypeVal) continuous_const).inter
      (isOpen_lt (continuous_abs.comp (continuous_snd.comp continuous_subtypeVal))
        continuous_const)
  have hU : U ∈ 𝓝 p := hUo.mem_nhds (by simp [hU_def, p])
  obtain ⟨V, hV, hVc, hVU⟩ := locallyConnectedSpace_iff_connected_subsets.1 hlc p U hU
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hV
  obtain ⟨x₀, hx₀, hsin₀⟩ := exists_mem_Ioc_sin_inv_eq (y := 0) (by norm_num)
    (lt_min (half_pos hε) one_pos)
  have hq : ((x₀, sin x₀⁻¹) : ℝ × ℝ) ∈ X :=
    hgraph (mk_mem_graph ⟨hx₀.1, hx₀.2.trans (min_le_right _ _)⟩)
  have hqV : (⟨_, hq⟩ : X) ∈ V := by
    apply hball
    rw [Metric.mem_ball, Subtype.dist_eq]
    change max (dist x₀ 0) (dist (sin x₀⁻¹) 0) < ε
    rw [hsin₀, dist_self, Real.dist_eq, sub_zero, abs_of_pos hx₀.1, max_eq_left hx₀.1.le]
    exact hx₀.2.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε))
  have hpre : IsPreconnected ((fun q : X ↦ (q : ℝ × ℝ).1) '' V) :=
    hVc.image _ (continuous_fst.comp continuous_subtypeVal).continuousOn
  obtain ⟨x₁, hx₁, hsin₁⟩ := exists_mem_Ioc_sin_inv_eq (y := 1) ⟨by norm_num, le_rfl⟩ hx₀.1
  obtain ⟨r, hrV, hr⟩ := hpre.Icc_subset (mem_image_of_mem _ (mem_of_mem_nhds hV))
    (mem_image_of_mem _ hqV) (show x₁ ∈ Icc 0 x₀ from ⟨hx₁.1.le, hx₁.2⟩)
  obtain ⟨hr1, hr2⟩ := hVU hrV
  have hr' : (r : ℝ × ℝ).1 = x₁ := hr
  have := hX _ r.property (hr' ▸ hx₁.1) hr1 hr2
  rw [this, hr', hsin₁] at hr2
  norm_num at hr2

/-! ### The closed sine curve as a closed set -/

/-- The set of points with `x ≤ 0` or `y = sin x⁻¹` is closed. -/
theorem isClosed_setOf_le_or_eq :
    IsClosed {p : ℝ × ℝ | p.1 ≤ 0 ∨ p.2 = sin p.1⁻¹} := by
  have hc : ContinuousOn (fun p : ℝ × ℝ ↦ p.2 - sin p.1⁻¹) {p | 0 < p.1} := fun p hp ↦
    (continuous_snd.continuousAt.sub (continuous_sin.continuousAt.comp
      (continuousAt_fst.inv₀ (ne_of_gt hp)))).continuousWithinAt
  have ho := hc.isOpen_inter_preimage (isOpen_lt continuous_const continuous_fst)
    (isOpen_compl_singleton (x := (0 : ℝ)))
  rw [← isOpen_compl_iff]
  convert ho using 1
  ext p
  simp only [mem_compl_iff, mem_ofPred_eq, not_or, not_le, preimage_compl, mem_inter_iff,
      mem_preimage, mem_singleton_iff, sub_eq_zero]

/-- The closed sine curve is the set of points of the rectangle `[0, 1] × [-1, 1]` with `x ≤ 0`
or `y = sin x⁻¹`. -/
theorem closedSineCurve_eq :
    closedSineCurve = Icc 0 1 ×ˢ Icc (-1) 1 ∩ {p | p.1 ≤ 0 ∨ p.2 = sin p.1⁻¹} := by
  ext ⟨x, y⟩
  constructor
  · rintro (⟨t, ht, h⟩ | ⟨hx, hy⟩)
    · obtain ⟨rfl, rfl⟩ := Prod.mk.inj h
      exact ⟨⟨⟨ht.1.le, ht.2⟩, neg_one_le_sin _, sin_le_one _⟩, Or.inr rfl⟩
    · obtain rfl : x = 0 := hx
      exact ⟨⟨⟨le_rfl, zero_le_one⟩, hy⟩, Or.inl le_rfl⟩
  · rintro ⟨⟨⟨hx0, hx1⟩, hy⟩, h | h⟩
    · exact Or.inr ⟨le_antisymm h hx0, hy⟩
    · rcases hx0.eq_or_lt with rfl | hx0
      · exact Or.inr ⟨rfl, hy⟩
      · refine Or.inl ⟨x, ⟨hx0, hx1⟩, ?_⟩
        simp only at h
        rw [h]

/-- The closed sine curve is compact. -/
theorem isCompact_closedSineCurve : IsCompact closedSineCurve := by
  rw [closedSineCurve_eq]
  exact (isCompact_Icc.prod isCompact_Icc).inter_right isClosed_setOf_le_or_eq

/-- The closed sine curve is closed. -/
theorem isClosed_closedSineCurve : IsClosed closedSineCurve :=
  isCompact_closedSineCurve.isClosed

/-- The limit segment lies in the closure of the graph. -/
theorem limitSegment_subset_closure_graph : limitSegment ⊆ closure graph := by
  rintro ⟨x, y⟩ ⟨hx, hy⟩
  obtain rfl : x = 0 := hx
  rw [Metric.mem_closure_iff]
  intro ε hε
  obtain ⟨t, ht, hsin⟩ := exists_mem_Ioc_sin_inv_eq hy (lt_min (half_pos hε) one_pos)
  have hts := ht.2
  simp only [le_min_iff] at hts
  refine ⟨(t, sin t⁻¹), mk_mem_graph ⟨ht.1, hts.2⟩, ?_⟩
  rw [Prod.dist_eq, hsin]
  simp only [Real.dist_eq, zero_sub, abs_neg, sub_self, abs_zero]
  rw [abs_of_pos ht.1, max_eq_left ht.1.le]
  linarith

/-- The closure of the graph `G` is the closed sine curve `G ∪ {0} × [-1, 1]`. -/
theorem closure_graph : closure graph = closedSineCurve :=
  (closure_minimal subset_union_left isClosed_closedSineCurve).antisymm
    (union_subset subset_closure limitSegment_subset_closure_graph)

/-- The origin lies on the limit segment. -/
theorem zero_mem_limitSegment : ((0 : ℝ), (0 : ℝ)) ∈ limitSegment :=
  ⟨rfl, by norm_num, by norm_num⟩

/-- The closure of the topologist's sine curve `G ∪ {(0, 0)}` is the closed sine curve. -/
theorem closure_sineCurve : closure sineCurve = closedSineCurve := by
  refine (closure_minimal (insert_subset (Or.inr zero_mem_limitSegment) subset_union_left)
    isClosed_closedSineCurve).antisymm ?_
  exact closure_graph.symm.subset.trans (closure_mono (subset_insert _ _))

/-- A space containing the graph `G` is not totally path disconnected: the distinct points
`(1, sin 1)` and `(1 / 2, sin 2)` of `G` are joined by a path in `G`. -/
theorem not_totallyPathDisconnectedSpace_of_subset {X : Set (ℝ × ℝ)} (hgraph : graph ⊆ X) :
    ¬TotallyPathDisconnectedSpace X := by
  intro h
  have ha : ((1 : ℝ), sin (1 : ℝ)⁻¹) ∈ graph := mk_mem_graph ⟨one_pos, le_rfl⟩
  have hb : ((1 / 2 : ℝ), sin (1 / 2 : ℝ)⁻¹) ∈ graph := mk_mem_graph ⟨by norm_num, by norm_num⟩
  have hj := ((isPathConnected_graph.joinedIn _ ha _ hb).mono hgraph).joined_subtype
  have := congrArg (fun q : X ↦ (q : ℝ × ℝ).1) (h.eq_of_joined _ _ hj)
  norm_num at this

end SineCurves

open SineCurves

/-- The topologist's sine curve `G ∪ {(0, 0)}`, where `G` is the graph of `sin x⁻¹` over
`(0, 1]`, as a subspace of the plane. -/
abbrev TopologistsSineCurve : Type := SineCurves.sineCurve

/-- The closed topologist's sine curve `G ∪ {0} × [-1, 1]`, as a subspace of the plane. -/
abbrev ClosedTopologistsSineCurve : Type := SineCurves.closedSineCurve

/-- The extended topologist's sine curve, the closed sine curve together with `[0, 1] × {1}`, as a
subspace of the plane. -/
abbrev ExtendedTopologistsSineCurve : Type := SineCurves.extendedSineCurve

/-- The Warsaw circle, the closed sine curve closed up by an arc through `(0, -2)` and `(1, -2)`,
as a subspace of the plane. -/
abbrev WarsawCircle : Type := SineCurves.warsawCircle

namespace TopologistsSineCurve

/-- The origin, as a point of the topologist's sine curve. -/
def origin : TopologistsSineCurve := ⟨(0, 0), mem_insert _ _⟩

/-- The topologist's sine curve is nonempty. -/
instance : Nonempty TopologistsSineCurve := ⟨origin⟩

/-- The points of the topologist's sine curve have `0 ≤ x`. -/
theorem fst_nonneg {p : ℝ × ℝ} (hp : p ∈ sineCurve) : 0 ≤ p.1 := by
  rcases hp with rfl | hp
  · exact le_rfl
  · exact (of_mem_graph hp).1.1.le

/-- The points of the topologist's sine curve with `0 < x` lie on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ sineCurve) (hx : 0 < p.1) : p ∈ graph := by
  rcases hp with rfl | hp
  · exact absurd hx (lt_irrefl 0)
  · exact hp

/-- The topologist's sine curve is the set of points of the closed sine curve with `x ≠ 0` or
`y = 0`. -/
theorem sineCurve_eq :
    sineCurve = closedSineCurve ∩ ({p | p.1 ≠ 0} ∪ {p | p.2 = 0}) := by
  ext p
  constructor
  · rintro (rfl | hp)
    · exact ⟨Or.inr zero_mem_limitSegment, Or.inr rfl⟩
    · exact ⟨Or.inl hp, Or.inl (of_mem_graph hp).1.1.ne'⟩
  · rintro ⟨hp | ⟨hx, -⟩, h | h⟩
    · exact Or.inr hp
    · exact Or.inr hp
    · exact absurd hx h
    · exact Or.inl (Prod.ext hx h)

/-- The topologist's sine curve is completely metrizable: it is a Gδ subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace TopologistsSineCurve := by
  have h : IsGδ sineCurve := by
    rw [sineCurve_eq]
    exact isClosed_closedSineCurve.isGδ.inter
      ((isOpen_ne_fun continuous_fst continuous_const).isGδ.union
        (isClosed_eq continuous_snd continuous_const).isGδ)
  exact h.isCompletelyMetrizableSpace

/-- The topologist's sine curve is σ-compact: it is the union of the compact sets made of the
origin and the part of the graph over `[1 / (n + 1), 1]`. -/
theorem sigmaCompactSpace : SigmaCompactSpace TopologistsSineCurve := by
  refine isSigmaCompact_iff_sigmaCompactSpace.1
    ⟨fun n : ℕ ↦ insert (0, 0) ((fun x : ℝ ↦ (x, sin x⁻¹)) '' Icc (1 / ((n : ℝ) + 1)) 1),
      fun n ↦ ?_, ?_⟩
  · refine (isCompact_Icc.image_of_continuousOn (continuousOn_graphMap.mono ?_)).insert _
    exact fun x hx ↦ (lt_of_lt_of_le (by positivity) hx.1 : (0 : ℝ) < x)
  · apply Subset.antisymm
    · refine iUnion_subset fun n ↦ insert_subset_insert (image_mono ?_)
      exact fun x hx ↦ ⟨lt_of_lt_of_le (by positivity) hx.1, hx.2⟩
    · rintro p (rfl | ⟨x, hx, rfl⟩)
      · exact mem_iUnion.2 ⟨0, mem_insert _ _⟩
      · obtain ⟨n, hn⟩ := exists_nat_one_div_lt hx.1
        exact mem_iUnion.2 ⟨n, Or.inr ⟨x, ⟨hn.le, hx.2⟩, rfl⟩⟩

/-- The topologist's sine curve is a connected subset of the plane: it lies between the connected
graph and its closure. -/
theorem isConnected_sineCurve : IsConnected sineCurve :=
  ⟨⟨_, mem_insert _ _⟩, isPathConnected_graph.isConnected.isPreconnected.subset_closure
    (subset_insert _ _) (closure_graph ▸ insert_subset (Or.inr zero_mem_limitSegment)
      (subset_closure.trans closure_graph.subset))⟩

/-- The topologist's sine curve is connected. -/
instance instConnectedSpace : ConnectedSpace TopologistsSineCurve :=
  isConnected_iff_connectedSpace.1 isConnected_sineCurve

/-- The topologist's sine curve is preconnected (the study's statement of connectedness). -/
theorem preconnectedSpace : PreconnectedSpace TopologistsSineCurve := inferInstance

/-- Two points of the topologist's sine curve are joined by a path if and only if both lie on the
vertical axis or both lie off it: the path components are the graph and the origin. -/
theorem joined_iff (p q : TopologistsSineCurve) :
    Joined p q ↔ ((p : ℝ × ℝ).1 = 0 ↔ (q : ℝ × ℝ).1 = 0) := by
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  rw [← joinedIn_iff_joined hp hq]
  refine ⟨fst_eq_zero_iff_of_joinedIn (fun _ ↦ fst_nonneg)
    (fun r hr hr0 ↦ (of_mem_graph (mem_graph_of_pos hr hr0)).2), fun h ↦ ?_⟩
  rcases (fst_nonneg hp).eq_or_lt with hp0 | hp0
  · have hq0 := h.1 hp0.symm
    have hp' : p = (0, 0) := by
      rcases hp with rfl | hp
      · rfl
      · exact absurd hp0.symm (of_mem_graph hp).1.1.ne'
    have hq' : q = (0, 0) := by
      rcases hq with rfl | hq
      · rfl
      · exact absurd hq0 (of_mem_graph hq).1.1.ne'
    subst hp' hq'
    exact JoinedIn.refl hp
  · have hq0 : 0 < q.1 := (fst_nonneg hq).lt_of_ne' fun h' ↦ hp0.ne' (h.2 h')
    exact (isPathConnected_graph.joinedIn _ (mem_graph_of_pos hp hp0) _
      (mem_graph_of_pos hq hq0)).mono (subset_insert _ _)

/-- The point `(1, sin 1)` of the graph, as a point of the topologist's sine curve. -/
noncomputable def one : TopologistsSineCurve :=
  ⟨(1, sin (1 : ℝ)⁻¹), Or.inr (mk_mem_graph ⟨one_pos, le_rfl⟩)⟩

/-- The topologist's sine curve is not path connected: no path joins the origin to `(1, sin 1)`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace TopologistsSineCurve := fun h ↦ by
  have := (joined_iff origin one).1 (h.joined _ _)
  norm_num [origin, one] at this

/-- The topologist's sine curve is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace TopologistsSineCurve :=
  not_locallyConnectedSpace_of_subset (mem_insert _ _) (subset_insert _ _)
    fun _ hp hx _ _ ↦ (of_mem_graph (mem_graph_of_pos hp hx)).2

/-- The topologist's sine curve is not weakly locally compact: the origin has no compact
neighbourhood. A neighbourhood of the origin contains points `(x, y)` of the graph with a fixed
small `y > 0` and `x` arbitrarily small; a compact neighbourhood is closed in the plane, so it would
contain `(0, y)`, which is not in the space. -/
theorem not_weaklyLocallyCompactSpace : ¬WeaklyLocallyCompactSpace TopologistsSineCurve := by
  intro h
  obtain ⟨K, hK, hKn⟩ := h.exists_compact_mem_nhds origin
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hKn
  set y := min (ε / 2) (1 / 2) with hy_def
  have hy0 : 0 < y := lt_min (half_pos hε) one_half_pos
  have hyε : y < ε := (min_le_left _ _).trans_lt (half_lt_self hε)
  have hy1 : y ∈ Icc (-1 : ℝ) 1 :=
    ⟨by linarith, (min_le_right _ _).trans (by norm_num)⟩
  have hK' : IsClosed ((↑) '' K : Set (ℝ × ℝ)) := (hK.image continuous_subtypeVal).isClosed
  have hmem : ((0 : ℝ), y) ∈ (↑) '' K := by
    refine hK'.closure_subset (Metric.mem_closure_iff.2 fun δ hδ ↦ ?_)
    obtain ⟨t, ht, hsin⟩ :=
      exists_mem_Ioc_sin_inv_eq hy1 (lt_min (half_pos hδ) (lt_min (half_pos hε) one_pos))
    have hts := ht.2
    simp only [le_min_iff] at hts
    refine ⟨(t, sin t⁻¹), ⟨⟨_, Or.inr (mk_mem_graph ⟨ht.1, hts.2.2⟩)⟩, hball ?_, rfl⟩, ?_⟩
    · rw [Metric.mem_ball, Subtype.dist_eq]
      change max (dist t 0) (dist (sin t⁻¹) 0) < ε
      rw [hsin, Real.dist_eq, Real.dist_eq, sub_zero, sub_zero, abs_of_pos ht.1, abs_of_pos hy0]
      exact max_lt (by linarith) hyε
    · rw [Prod.dist_eq, hsin]
      simp only [Real.dist_eq, zero_sub, abs_neg, sub_self, abs_zero]
      rw [abs_of_pos ht.1, max_eq_left ht.1.le]
      linarith
  obtain ⟨⟨q, hq⟩, -, hq'⟩ := hmem
  subst hq'
  rcases hq with h | h
  · exact hy0.ne' (congrArg Prod.snd h)
  · exact (lt_irrefl _) (of_mem_graph h).1.1

/-- The topologist's sine curve is not totally path disconnected: it contains the graph, which is
path connected. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace TopologistsSineCurve :=
  not_totallyPathDisconnectedSpace_of_subset (subset_insert _ _)

end TopologistsSineCurve

namespace ClosedTopologistsSineCurve

/-- The origin, as a point of the closed sine curve. -/
def origin : ClosedTopologistsSineCurve := ⟨(0, 0), Or.inr zero_mem_limitSegment⟩

/-- The closed sine curve is nonempty. -/
instance : Nonempty ClosedTopologistsSineCurve := ⟨origin⟩

/-- The closed sine curve is compact. -/
instance instCompactSpace : CompactSpace ClosedTopologistsSineCurve :=
  isCompact_iff_compactSpace.1 isCompact_closedSineCurve

/-- The closed sine curve is completely metrizable: it is a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace ClosedTopologistsSineCurve :=
  isClosed_closedSineCurve.isCompletelyMetrizableSpace

/-- The closed sine curve is a connected subset of the plane: it is the closure of the connected
graph. -/
theorem isConnected_closedSineCurve : IsConnected closedSineCurve :=
  closure_graph ▸ isPathConnected_graph.isConnected.closure

/-- The closed sine curve is connected. -/
instance instConnectedSpace : ConnectedSpace ClosedTopologistsSineCurve :=
  isConnected_iff_connectedSpace.1 isConnected_closedSineCurve

/-- The closed sine curve is preconnected (the study's statement of connectedness). -/
theorem preconnectedSpace : PreconnectedSpace ClosedTopologistsSineCurve := inferInstance

/-- The points of the closed sine curve have `0 ≤ x`. -/
theorem fst_nonneg {p : ℝ × ℝ} (hp : p ∈ closedSineCurve) : 0 ≤ p.1 := by
  rcases hp with hp | ⟨hp, -⟩
  · exact (of_mem_graph hp).1.1.le
  · exact (mem_singleton_iff.1 hp).ge

/-- The points of the closed sine curve with `0 < x` lie on the graph. -/
theorem mem_graph_of_pos {p : ℝ × ℝ} (hp : p ∈ closedSineCurve) (hx : 0 < p.1) : p ∈ graph := by
  rcases hp with hp | ⟨hp, -⟩
  · exact hp
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'

/-- Two points of the closed sine curve are joined by a path if and only if both lie on the
vertical axis or both lie off it: the path components are the limit segment and the graph. -/
theorem joined_iff (p q : ClosedTopologistsSineCurve) :
    Joined p q ↔ ((p : ℝ × ℝ).1 = 0 ↔ (q : ℝ × ℝ).1 = 0) := by
  obtain ⟨p, hp⟩ := p
  obtain ⟨q, hq⟩ := q
  rw [← joinedIn_iff_joined hp hq]
  refine ⟨fst_eq_zero_iff_of_joinedIn (fun _ ↦ fst_nonneg)
    (fun r hr hr0 ↦ (of_mem_graph (mem_graph_of_pos hr hr0)).2), fun h ↦ ?_⟩
  rcases (fst_nonneg hp).eq_or_lt with hp0 | hp0
  · have hq0 := h.1 hp0.symm
    have hseg : ∀ r ∈ closedSineCurve, r.1 = 0 → r ∈ limitSegment := by
      intro r hr hr0
      rcases hr with hr | hr
      · exact absurd hr0 (of_mem_graph hr).1.1.ne'
      · exact hr
    exact JoinedIn.mono (joinedIn_of_convex ((convex_singleton _).prod (convex_Icc _ _))
      (subset_refl _) (hseg p hp hp0.symm) (hseg q hq hq0)) subset_union_right
  · have hq0 : 0 < q.1 := (fst_nonneg hq).lt_of_ne' fun h' ↦ hp0.ne' (h.2 h')
    exact (isPathConnected_graph.joinedIn _ (mem_graph_of_pos hp hp0) _
      (mem_graph_of_pos hq hq0)).mono subset_union_left

/-- The point `(1, sin 1)` of the graph, as a point of the closed sine curve. -/
noncomputable def one : ClosedTopologistsSineCurve :=
  ⟨(1, sin (1 : ℝ)⁻¹), Or.inl (mk_mem_graph ⟨one_pos, le_rfl⟩)⟩

/-- The closed sine curve is not path connected: no path joins the origin to `(1, sin 1)`. -/
theorem not_pathPreconnectedSpace : ¬PathPreconnectedSpace ClosedTopologistsSineCurve := fun h ↦ by
  have := (joined_iff origin one).1 (h.joined _ _)
  norm_num [origin, one] at this

/-- The closed sine curve is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ClosedTopologistsSineCurve :=
  not_locallyConnectedSpace_of_subset (Or.inr zero_mem_limitSegment) subset_union_left
    fun _ hp hx _ _ ↦ (of_mem_graph (mem_graph_of_pos hp hx)).2

/-- The closed sine curve is not totally path disconnected: it contains the graph, which is path
connected. -/
theorem not_totallyPathDisconnectedSpace :
    ¬TotallyPathDisconnectedSpace ClosedTopologistsSineCurve :=
  not_totallyPathDisconnectedSpace_of_subset subset_union_left

end ClosedTopologistsSineCurve

namespace ExtendedTopologistsSineCurve

/-- The extended sine curve is a compact subset of the plane. -/
theorem isCompact_extendedSineCurve : IsCompact extendedSineCurve :=
  isCompact_closedSineCurve.union (isCompact_Icc.prod isCompact_singleton)

/-- The extended sine curve is compact. -/
instance instCompactSpace : CompactSpace ExtendedTopologistsSineCurve :=
  isCompact_iff_compactSpace.1 isCompact_extendedSineCurve

/-- The extended sine curve is completely metrizable: it is a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace ExtendedTopologistsSineCurve :=
  isCompact_extendedSineCurve.isClosed.isCompletelyMetrizableSpace

/-- The extended sine curve is a path connected subset of the plane: the limit segment and the top
segment are convex and meet at `(0, 1)`, and the graph meets the top segment at `(2 / π, 1)`. -/
theorem isPathConnected_extendedSineCurve : IsPathConnected extendedSineCurve := by
  have hseg : IsPathConnected (limitSegment ∪ topSegment) :=
    (((convex_singleton _).prod (convex_Icc _ _)).isPathConnected
      ⟨_, zero_mem_limitSegment⟩).union
      (((convex_Icc _ _).prod (convex_singleton _)).isPathConnected ⟨(0, 1), by
        simp [topSegment]⟩)
      ⟨(0, 1), ⟨rfl, by norm_num, le_rfl⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩
  have hpi : 2 / π ∈ Ioc (0 : ℝ) 1 :=
    ⟨by positivity, (div_le_one pi_pos).2 two_le_pi⟩
  have hsin : sin (2 / π)⁻¹ = 1 := by
    rw [inv_div, sin_pi_div_two]
  have h := isPathConnected_graph.union hseg ⟨(2 / π, 1), hsin ▸ mk_mem_graph hpi,
    Or.inr ⟨⟨hpi.1.le, hpi.2⟩, rfl⟩⟩
  rwa [← union_assoc] at h

/-- The extended sine curve is path connected (in Mathlib's sense, which includes nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace ExtendedTopologistsSineCurve :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_extendedSineCurve

/-- The extended sine curve is nonempty. -/
instance : Nonempty ExtendedTopologistsSineCurve := inferInstance

/-- Any two points of the extended sine curve are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace ExtendedTopologistsSineCurve :=
  inferInstance

/-- The extended sine curve is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace ExtendedTopologistsSineCurve := by
  refine not_locallyConnectedSpace_of_subset (Or.inl (Or.inr zero_mem_limitSegment))
    (subset_union_left.trans subset_union_left) fun p hp hx _ hy ↦ ?_
  rcases hp with (hp | ⟨hp, -⟩) | ⟨-, hp⟩
  · exact (of_mem_graph hp).2
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · rw [mem_singleton_iff.1 hp] at hy
    norm_num at hy

end ExtendedTopologistsSineCurve

namespace WarsawCircle

/-- The Warsaw circle is the graph together with the arc `warsawArc`, which contains the limit
segment. -/
theorem warsawCircle_eq : warsawCircle = graph ∪ warsawArc := by
  have h : limitSegment ⊆ warsawArc := fun p ⟨hp1, hp2⟩ ↦
    Or.inl (Or.inl ⟨hp1, by linarith [hp2.1], hp2.2⟩)
  rw [warsawCircle, closedSineCurve, union_assoc, union_eq_right.2 h]

/-- The Warsaw circle is a compact subset of the plane. -/
theorem isCompact_warsawCircle : IsCompact warsawCircle :=
  isCompact_closedSineCurve.union
    (((isCompact_singleton.prod isCompact_Icc).union (isCompact_Icc.prod isCompact_singleton)).union
      (isCompact_singleton.prod isCompact_Icc))

/-- The Warsaw circle is compact. -/
instance instCompactSpace : CompactSpace WarsawCircle :=
  isCompact_iff_compactSpace.1 isCompact_warsawCircle

/-- The Warsaw circle is completely metrizable: it is a closed subset of the plane. -/
theorem isCompletelyMetrizableSpace : IsCompletelyMetrizableSpace WarsawCircle :=
  isCompact_warsawCircle.isClosed.isCompletelyMetrizableSpace

/-- The Warsaw circle is a path connected subset of the plane: the three segments of the arc are
convex and meet at `(0, -2)` and `(1, -2)`, and the graph meets the arc at `(1, sin 1)`. -/
theorem isPathConnected_warsawCircle : IsPathConnected warsawCircle := by
  have hsin : (-2 : ℝ) ≤ sin 1 := by linarith [neg_one_le_sin 1]
  have h1 : IsPathConnected ({0} ×ˢ Icc (-2) 1 : Set (ℝ × ℝ)) :=
    ((convex_singleton _).prod (convex_Icc _ _)).isPathConnected
      ⟨(0, -2), rfl, le_rfl, by norm_num⟩
  have h2 : IsPathConnected (Icc 0 1 ×ˢ {-2} : Set (ℝ × ℝ)) :=
    ((convex_Icc _ _).prod (convex_singleton _)).isPathConnected
      ⟨(0, -2), ⟨le_rfl, zero_le_one⟩, rfl⟩
  have h3 : IsPathConnected ({1} ×ˢ Icc (-2) (sin 1) : Set (ℝ × ℝ)) :=
    ((convex_singleton _).prod (convex_Icc _ _)).isPathConnected ⟨(1, -2), rfl, le_rfl, hsin⟩
  have harc : IsPathConnected warsawArc :=
    (h1.union h2 ⟨(0, -2), ⟨rfl, le_rfl, by norm_num⟩, ⟨le_rfl, zero_le_one⟩, rfl⟩).union h3
      ⟨(1, -2), Or.inr ⟨⟨zero_le_one, le_rfl⟩, rfl⟩, rfl, le_rfl, hsin⟩
  rw [warsawCircle_eq]
  exact isPathConnected_graph.union harc ⟨(1, sin (1 : ℝ)⁻¹), mk_mem_graph ⟨one_pos, le_rfl⟩,
    Or.inr ⟨rfl, by rw [inv_one]; exact hsin, by rw [inv_one]⟩⟩

/-- The Warsaw circle is path connected (in Mathlib's sense, which includes nonemptiness). -/
instance instPathConnectedSpace : PathConnectedSpace WarsawCircle :=
  isPathConnected_iff_pathConnectedSpace.1 isPathConnected_warsawCircle

/-- The Warsaw circle is nonempty. -/
instance : Nonempty WarsawCircle := inferInstance

/-- Any two points of the Warsaw circle are joined by a path. -/
theorem pathPreconnectedSpace : PathPreconnectedSpace WarsawCircle := inferInstance

/-- The Warsaw circle is not locally connected (at the origin). -/
theorem not_locallyConnectedSpace : ¬LocallyConnectedSpace WarsawCircle := by
  refine not_locallyConnectedSpace_of_subset (Or.inl (Or.inr zero_mem_limitSegment))
    (subset_union_left.trans subset_union_left) fun p hp hx hx2 hy ↦ ?_
  rcases hp with (hp | ⟨hp, -⟩) | ((⟨hp, -⟩ | ⟨-, hp⟩) | ⟨hp, -⟩)
  · exact (of_mem_graph hp).2
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · exact absurd (mem_singleton_iff.1 hp) hx.ne'
  · rw [mem_singleton_iff.1 hp] at hy
    norm_num at hy
  · rw [mem_singleton_iff.1 hp] at hx2
    norm_num at hx2

end WarsawCircle

end TopologyByExample

end
end _Consolidated_003

-- Source: TopologyByExample.Spaces.SolomonTopology
section _Consolidated_004

/-!
# The three-layer topology used in Solomon's example

An almost-disjoint family of supports converging to real levels gives a discrete
extension. An apex is adjoined using final intervals of levels.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample

/-- The isolated carrier of Solomon's construction. -/
abbrev SolomonInterval := Ioo (0 : ℝ) 1

/-- The support data for a three-layer space with a final-level apex. -/
structure SolomonSystem where
  /-- Labels of the middle-layer points. -/
  Middle : Type
  /-- The level of each middle point. -/
  level : Middle → SolomonInterval
  /-- Its isolated support. -/
  support : Middle → Set SolomonInterval
  /-- Different supports have finite intersection. -/
  finite_inter : ∀ a b, a ≠ b → (support a ∩ support b).Finite
  /-- Each support converges cofinitely to its level in the usual real topology. -/
  converges : ∀ a U, IsOpen U → (level a : ℝ) ∈ U →
    (support a \ (fun x : SolomonInterval ↦ (x : ℝ)) ⁻¹' U).Finite
  /-- Every support stays a positive distance below the apex level. -/
  bounded : ∀ a, ∃ t : ℝ, t < 1 ∧ ∀ x ∈ support a, (x : ℝ) ≤ t

namespace SolomonSystem

/-- The three strata: isolated interval points, support points and an apex. -/
inductive Space (d : SolomonSystem)
  /-- An isolated point. -/
  | isolated (x : SolomonInterval)
  /-- A middle point. -/
  | middle (a : d.Middle)
  /-- The final point. -/
  | apex

namespace Space

variable {d : SolomonSystem}

/-- The apex always supplies a point. -/
instance : Nonempty (Space d) := ⟨apex⟩

/-- The isolated midpoint and the apex are distinct. -/
instance : Nontrivial (Space d) :=
  ⟨⟨isolated ⟨1 / 2, by norm_num⟩, apex, by simp⟩⟩

/-- The real coordinate on all three strata. -/
def height : Space d → ℝ
  | isolated x => x
  | middle a => d.level a
  | apex => 1

/-- Every point has level at most one. -/
theorem height_le_one (x : Space d) : height x ≤ 1 := by
  cases x with
  | isolated x => exact x.property.2.le
  | middle a => exact (d.level a).property.2.le
  | apex => exact le_rfl

/-- Every point other than the apex has level strictly below one. -/
theorem height_lt_one {x : Space d} (hx : x ≠ apex) : height x < 1 := by
  cases x with
  | isolated x => exact x.property.2
  | middle a => exact (d.level a).property.2
  | apex => exact (hx rfl).elim

/-- Openness consists of cofinite support tails and a final interval at the apex. -/
instance : TopologicalSpace (Space d) where
  IsOpen U := (∀ a, middle a ∈ U → (d.support a \ isolated ⁻¹' U).Finite) ∧
    (apex ∈ U → ∃ t : ℝ, t < 1 ∧ ∀ x, t < height x → x ∈ U)
  isOpen_univ := ⟨by simp, fun _ ↦ ⟨0, zero_lt_one, by simp⟩⟩
  isOpen_inter U V hU hV := by
    constructor
    · intro a ha
      simpa only [preimage_inter, sdiff_inter] using (hU.1 a ha.1).union (hV.1 a ha.2)
    · intro ha
      obtain ⟨t, ht, hUt⟩ := hU.2 ha.1
      obtain ⟨s, hs, hVs⟩ := hV.2 ha.2
      exact ⟨max t s, max_lt ht hs, fun x hx ↦
        ⟨hUt x (lt_of_le_of_lt (le_max_left _ _) hx),
         hVs x (lt_of_le_of_lt (le_max_right _ _) hx)⟩⟩
  isOpen_sUnion S hS := by
    constructor
    · intro a ha
      obtain ⟨U, hUS, haU⟩ := ha
      apply (hS U hUS).1 a haU |>.subset
      intro x hx
      exact ⟨hx.1, fun h ↦ hx.2 ⟨U, hUS, h⟩⟩
    · rintro ⟨U, hUS, haU⟩
      obtain ⟨t, ht, hUt⟩ := (hS U hUS).2 haU
      exact ⟨t, ht, fun x hx ↦ ⟨U, hUS, hUt x hx⟩⟩

/-- Isolated points have open singletons. -/
theorem isOpen_singleton_isolated (x : SolomonInterval) :
    IsOpen ({isolated x} : Set (Space d)) := by
  constructor <;> simp

/-- A support neighbourhood with finitely many isolated points removed. -/
def basic (a : d.Middle) (F : Finset SolomonInterval) : Set (Space d) :=
  {middle a} ∪ isolated '' (d.support a \ (F : Set SolomonInterval))

/-- The middle point lies in its basic neighbourhood. -/
theorem mem_basic (a : d.Middle) (F : Finset SolomonInterval) : middle a ∈ basic a F :=
  Or.inl rfl

/-- Middle-point membership in a basic set. -/
@[simp] theorem middle_mem_basic {a b : d.Middle} {F : Finset SolomonInterval} :
    middle b ∈ basic a F ↔ b = a := by simp only [basic, singleton_union, mem_insert_iff,
        middle.injEq, mem_image, Set.mem_sdiff, SetLike.mem_coe, reduceCtorEq, and_false,
        exists_false, or_false]

/-- Isolated-point membership in a basic set. -/
@[simp] theorem isolated_mem_basic {a : d.Middle} {F : Finset SolomonInterval}
    {x : SolomonInterval} : isolated x ∈ basic a F ↔ x ∈ d.support a ∧ x ∉ F := by
  simp only [basic, singleton_union, mem_insert_iff, reduceCtorEq, mem_image, Set.mem_sdiff,
      SetLike.mem_coe, isolated.injEq, exists_eq_right, false_or]

/-- No basic middle neighbourhood contains the apex. -/
@[simp] theorem apex_notMem_basic {a : d.Middle} {F : Finset SolomonInterval} :
    apex ∉ basic a F := by simp only [basic, singleton_union, mem_insert_iff, reduceCtorEq,
        mem_image, Set.mem_sdiff, SetLike.mem_coe, and_false, exists_false, or_self,
        not_false_eq_true]

/-- Every basic middle neighbourhood is open. -/
theorem isOpen_basic (a : d.Middle) (F : Finset SolomonInterval) : IsOpen (basic a F) := by
  constructor
  · intro b hb
    have hba := middle_mem_basic.mp hb
    subst b
    apply F.finite_toSet.subset
    intro x hx
    by_contra hxF
    exact hx.2 (isolated_mem_basic.mpr ⟨hx.1, hxF⟩)
  · exact fun h ↦ (apex_notMem_basic h).elim

/-- Every open neighbourhood of a middle point contains a basic one. -/
theorem exists_basic_subset {a : d.Middle} {U : Set (Space d)}
    (hU : IsOpen U) (ha : middle a ∈ U) : ∃ F, basic a F ⊆ U := by
  classical
  let F := (hU.1 a ha).toFinset
  refine ⟨F, ?_⟩
  rintro x (hx | ⟨y, hy, rfl⟩)
  · simpa only [mem_singleton_iff.mp hx] using ha
  · by_contra hyU
    exact hy.2 (by simpa [F] using (show y ∈ d.support a \ isolated ⁻¹' U from ⟨hy.1, hyU⟩))

/-- Every singleton is closed. -/
instance t1Space : T1Space (Space d) := by
  constructor
  intro x
  apply isOpen_compl_iff.mp
  constructor
  · intro a ha
    cases x with
    | isolated y =>
      apply (finite_singleton y).subset
      intro z hz
      simpa only [mem_singleton_iff, isolated.injEq] using not_not.mp hz.2
    | middle b =>
      convert (finite_empty : (∅ : Set SolomonInterval).Finite) using 1
      ext z
      simp only [preimage_compl, _root_.sdiff_compl, mem_inter_iff, mem_preimage,
          mem_singleton_iff, reduceCtorEq, and_false, mem_empty_iff_false]
    | apex =>
      convert (finite_empty : (∅ : Set SolomonInterval).Finite) using 1
      ext z
      simp only [preimage_compl, _root_.sdiff_compl, mem_inter_iff, mem_preimage,
          mem_singleton_iff, reduceCtorEq, and_false, mem_empty_iff_false]
  · intro hx
    have hx' : x ≠ apex := by simpa only [ne_eq, mem_compl_iff, mem_singleton_iff, eq_comm] using hx
    refine ⟨height x, height_lt_one hx', ?_⟩
    intro y hy
    simpa only [mem_compl_iff, mem_singleton_iff] using
      (fun h : y = x ↦ by simp only [h, lt_self_iff_false] at hy)

/-- Basic middle neighbourhoods are clopen. -/
theorem isClopen_basic (a : d.Middle) (F : Finset SolomonInterval) : IsClopen (basic a F) := by
  refine ⟨isOpen_compl_iff.mp ?_, isOpen_basic a F⟩
  constructor
  · intro b hb
    have hba : b ≠ a := by simpa only [ne_eq, mem_compl_iff, middle_mem_basic] using hb
    apply (d.finite_inter b a hba).subset
    intro x hx
    have hx' : isolated x ∈ basic a F := not_not.mp hx.2
    exact ⟨hx.1, (isolated_mem_basic.mp hx').1⟩
  · intro _
    obtain ⟨t, ht, hts⟩ := d.bounded a
    refine ⟨max t (d.level a : ℝ), max_lt ht (d.level a).property.2, ?_⟩
    intro x hx hxb
    cases x with
    | isolated x =>
      exact (not_lt_of_ge (le_trans (hts x (isolated_mem_basic.mp hxb).1)
        (le_max_left _ _))) hx
    | middle b =>
      have hba := middle_mem_basic.mp hxb
      subst b
      exact (not_lt_of_ge (le_max_right _ _)) hx
    | apex => exact apex_notMem_basic hxb

/-- Every non-apex point has a clopen neighbourhood inside any given open neighbourhood. -/
theorem exists_clopen_subset {x : Space d} (hx : x ≠ apex)
    {U : Set (Space d)} (hU : IsOpen U) (hxU : x ∈ U) :
    ∃ V, IsClopen V ∧ x ∈ V ∧ V ⊆ U := by
  cases x with
  | isolated x =>
    exact ⟨{isolated x}, ⟨isClosed_singleton, isOpen_singleton_isolated x⟩,
      rfl, singleton_subset_iff.mpr hxU⟩
  | middle a =>
    obtain ⟨F, hF⟩ := exists_basic_subset hU hxU
    exact ⟨basic a F, isClopen_basic a F, mem_basic a F, hF⟩
  | apex => exact (hx rfl).elim

/-- Distinct points can be separated by a clopen set. -/
instance totallySeparatedSpace : TotallySeparatedSpace (Space d) := by
  rw [totallySeparatedSpace_iff_exists_isClopen]
  intro x y hxy
  by_cases hx : x = apex
  · obtain ⟨V, hV, hyV, hVx⟩ := exists_clopen_subset
      (U := ({x} : Set (Space d))ᶜ)
      (show y ≠ apex by simpa only [ne_eq, hx] using hxy.symm)
      isClosed_singleton.isOpen_compl (by simpa [eq_comm] using hxy)
    exact ⟨Vᶜ, hV.compl, fun h ↦ hVx h rfl, by simpa only [compl_compl] using hyV⟩
  · obtain ⟨V, hV, hxV, hVy⟩ := exists_clopen_subset hx
      isClosed_singleton.isOpen_compl (by simpa using hxy)
    exact ⟨V, hV, hxV, fun h ↦ hVy h rfl⟩

/-- Three strata suffice to isolate a point in every nonempty subset. -/
instance scatteredSpace : ScatteredSpace (Space d) := by
  refine ⟨fun s hs ↦ eq_empty_iff_forall_notMem.mpr fun z hz ↦ ?_⟩
  have hi (x : SolomonInterval) (hx : isolated x ∈ s) : False := by
    obtain ⟨y, ⟨hy, _⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hx) _
      ((isOpen_singleton_isolated x).mem_nhds rfl)
    exact hne hy
  have hm (a : d.Middle) (ha : middle a ∈ s) : False := by
    obtain ⟨y, ⟨hy, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ ha) _
      ((isOpen_basic a ∅).mem_nhds (mem_basic a ∅))
    cases y with
    | isolated x => exact hi x hys
    | middle b => exact hne (congrArg middle (middle_mem_basic.mp hy))
    | apex => exact apex_notMem_basic hy
  cases z with
  | isolated x => exact hi x hz
  | middle a => exact hm a hz
  | apex =>
    obtain ⟨y, ⟨_, hys⟩, hne⟩ := accPt_iff_nhds.mp (hs _ hz) _ (univ_mem : univ ∈ 𝓝 apex)
    cases y with
    | isolated x => exact hi x hys
    | middle a => exact hm a hys
    | apex => exact hne rfl

/-- The coordinate extends continuously across both the middle layer and the apex. -/
theorem continuous_height : Continuous (height : Space d → ℝ) := by
  rw [continuous_def]
  intro U hU
  constructor
  · intro a ha
    exact d.converges a U hU ha
  · intro ha
    obtain ⟨ε, hε, hεU⟩ := Metric.isOpen_iff.mp hU 1 ha
    refine ⟨1 - ε, by linarith, ?_⟩
    intro x hx
    apply hεU
    rw [Metric.mem_ball, Real.dist_eq, abs_of_nonpos (sub_nonpos.mpr (height_le_one x))]
    linarith

/-- The continuous level and the off-apex clopen bases give complete regularity. -/
instance completelyRegularSpace : CompletelyRegularSpace (Space d) := by
  classical
  rw [completelyRegularSpace_iff_isOpen]
  intro x U hU hxU
  by_cases hx : x = apex
  · subst x
    obtain ⟨t, ht, htU⟩ := hU.2 hxU
    let g : Space d → unitInterval := fun y ↦ projIcc 0 1 zero_le_one ((1 - height y) / (1 - t))
    have hden : 0 < 1 - t := sub_pos.mpr ht
    refine ⟨g, continuous_projIcc.comp ((continuous_const.sub continuous_height).div_const _),
      ?_, ?_⟩
    · simp only [height, sub_self, zero_div, projIcc_left, Icc.mk_zero, g]
    · intro y hy
      have hyt : height y ≤ t := le_of_not_gt (fun h ↦ hy (htU y h))
      have hfrac : 1 ≤ (1 - height y) / (1 - t) :=
        (le_div_iff₀ hden).mpr (by linarith)
      exact projIcc_of_right_le _ hfrac
  · obtain ⟨V, hV, hxV, hVU⟩ := exists_clopen_subset hx hU hxU
    refine ⟨Vᶜ.indicator (fun _ ↦ (1 : unitInterval)),
      IsClopen.continuous_indicator hV.compl continuous_const, ?_, ?_⟩
    · simp only [mem_compl_iff, hxV, not_true_eq_false, not_false_eq_true, indicator_of_notMem]
    · intro y hy
      exact indicator_of_mem (show y ∈ Vᶜ from fun h ↦ hy (hVU h)) _

/-- A bounded collection of middle points is closed. -/
theorem isClosed_middle_image {A : Set d.Middle}
    (hA : ∃ t : ℝ, t < 1 ∧ ∀ a ∈ A, (d.level a : ℝ) ≤ t) :
    IsClosed (middle '' A : Set (Space d)) := by
  apply isOpen_compl_iff.mp
  constructor
  · intro a _
    convert (finite_empty : (∅ : Set SolomonInterval).Finite) using 1
    ext x
    simp only [preimage_compl, _root_.sdiff_compl, mem_inter_iff, mem_preimage, mem_image,
        reduceCtorEq, and_false, exists_false, mem_empty_iff_false]
  · intro _
    obtain ⟨t, ht, hAt⟩ := hA
    refine ⟨t, ht, ?_⟩
    rintro x hx ⟨a, ha, rfl⟩
    exact (not_lt_of_ge (hAt a ha)) hx

end Space
end SolomonSystem
end TopologyByExample

end
end _Consolidated_004

-- Source: TopologyByExample.Spaces.SolomonFamilies
section _Consolidated_005

/-!
# Maximal sequence families for Solomon's scattered space

At each level, Zorn's lemma chooses a maximal almost-disjoint family of increasing
sequence ranges. Reflection across the level supplies each middle point's support.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology Filter

namespace TopologyByExample

/-- A prescribed class of infinite subsets admits a maximal almost-disjoint subfamily. -/
theorem exists_restricted_maximal_almostDisjoint {α : Type*} (P : Set α → Prop)
    (hP : ∀ s, P s → s.Infinite) :
    ∃ A : Set (Set α), (∀ s ∈ A, P s) ∧ A.Pairwise (fun s t ↦ (s ∩ t).Finite) ∧
      ∀ t, P t → ∃ s ∈ A, (s ∩ t).Infinite := by
  classical
  let Q : Set (Set α) → Prop := fun A ↦
    (∀ s ∈ A, P s) ∧ A.Pairwise (fun s t ↦ (s ∩ t).Finite)
  have hbound : ∀ c ⊆ {A | Q A}, IsChain (· ⊆ ·) c → c.Nonempty →
      ∃ ub ∈ {A | Q A}, ∀ s ∈ c, s ⊆ ub := by
    intro c hc hchain _
    refine ⟨⋃₀ c, ⟨?_, ?_⟩, fun s hs ↦ subset_sUnion_of_mem hs⟩
    · rintro s ⟨A, hA, hs⟩
      exact (hc hA).1 s hs
    · rintro s ⟨A, hA, hs⟩ t ⟨B, hB, ht⟩ hst
      rcases hchain.total hA hB with hAB | hBA
      · exact (hc hB).2 (hAB hs) ht hst
      · exact (hc hA).2 hs (hBA ht) hst
  obtain ⟨A, _, hmax⟩ := zorn_subset_nonempty {A | Q A} hbound ∅ (by simp [Q])
  refine ⟨A, hmax.1.1, hmax.1.2, ?_⟩
  intro t ht
  by_contra hn
  have hfin : ∀ s ∈ A, (s ∩ t).Finite := by
    intro s hs
    exact not_infinite.mp (fun h ↦ hn ⟨s, hs, h⟩)
  have hins : Q (insert t A) := by
    constructor
    · intro s hs
      rcases hs with rfl | hs
      · exact ht
      · exact hmax.1.1 s hs
    · intro s hs u hu hsu
      rcases hs with rfl | hs <;> rcases hu with rfl | hu
      · exact (hsu rfl).elim
      · simpa only [inter_comm] using hfin u hu
      · exact hfin s hs
      · exact hmax.1.2 hs hu hsu
  have htA := hmax.2 hins (subset_insert t A) (mem_insert t A)
  exact hP t ht (by simpa only [Std.le_refl, inf_of_le_left] using hfin t htA)

namespace Solomon

/-- The permitted increasing sequence ranges below a level. -/
def LeftSequence (r : SolomonInterval) (s : Set ℝ) : Prop :=
  ∃ u : ℕ → ℝ, StrictMono u ∧
    (∀ n, u n ∈ Ioo ((r : ℝ) - min (r : ℝ) (1 - r)) r) ∧
    Tendsto u atTop (𝓝 (r : ℝ)) ∧ range u = s

/-- Each permitted range is infinite. -/
theorem LeftSequence.infinite {r : SolomonInterval} {s : Set ℝ} (hs : LeftSequence r s) :
    s.Infinite := by
  obtain ⟨u, hu, _, _, rfl⟩ := hs
  exact infinite_range_of_injective hu.injective

/-- A maximal almost-disjoint permitted family exists at every level. -/
theorem exists_family (r : SolomonInterval) :
    ∃ A : Set (Set ℝ), (∀ s ∈ A, LeftSequence r s) ∧
      A.Pairwise (fun s t ↦ (s ∩ t).Finite) ∧
      ∀ t, LeftSequence r t → ∃ s ∈ A, (s ∩ t).Infinite :=
  exists_restricted_maximal_almostDisjoint (LeftSequence r) fun _ hs ↦ hs.infinite

/-- A fixed maximal family at a level. -/
noncomputable def family (r : SolomonInterval) : Set (Set ℝ) := (exists_family r).choose

/-- Members of the fixed family are permitted sequence ranges. -/
theorem family_leftSequence {r : SolomonInterval} {s : Set ℝ} (hs : s ∈ family r) :
    LeftSequence r s := (exists_family r).choose_spec.1 s hs

/-- Distinct members of the fixed family have finite intersection. -/
theorem family_finite_inter (r : SolomonInterval) :
    (family r).Pairwise (fun s t ↦ (s ∩ t).Finite) := (exists_family r).choose_spec.2.1

/-- Every permitted sequence meets some chosen sequence infinitely often. -/
theorem family_meets {r : SolomonInterval} {t : Set ℝ} (ht : LeftSequence r t) :
    ∃ s ∈ family r, (s ∩ t).Infinite := (exists_family r).choose_spec.2.2 t ht

/-- Reflection about a real level. -/
def reflect (r x : ℝ) : ℝ := 2 * r - x

/-- Reflection is injective. -/
theorem reflect_injective (r : ℝ) : Function.Injective (reflect r) := by
  intro x y hxy
  dsimp only [reflect] at hxy
  linarith

/-- A sequence range together with its reflection. -/
def realSupport (r : ℝ) (s : Set ℝ) : Set ℝ := s ∪ reflect r '' s

/-- Outside every neighbourhood of its limit, a convergent sequence has finite range. -/
theorem finite_range_diff_of_tendsto {u : ℕ → ℝ} {r : ℝ}
    (hu : Tendsto u atTop (𝓝 r)) {U : Set ℝ} (hU : U ∈ 𝓝 r) :
    (range u \ U).Finite := by
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hu hU)
  apply ((finite_Iio N).image u).subset
  rintro x ⟨⟨n, rfl⟩, hnU⟩
  exact ⟨n, lt_of_not_ge (fun hn ↦ hnU (hN n hn)), rfl⟩

/-- Reflected supports converge cofinitely to the common real level. -/
theorem LeftSequence.support_converges {r : SolomonInterval} {s : Set ℝ}
    (hs : LeftSequence r s) {U : Set ℝ} (hU : IsOpen U) (hrU : (r : ℝ) ∈ U) :
    (realSupport r s \ U).Finite := by
  obtain ⟨u, _, _, hu, rfl⟩ := hs
  have href : Tendsto (fun n ↦ reflect r (u n)) atTop (𝓝 (r : ℝ)) := by
    simpa only [reflect, show 2 * (r : ℝ) - r = r by ring] using (tendsto_const_nhds.sub hu :
      Tendsto (fun n ↦ 2 * (r : ℝ) - u n) atTop (𝓝 (2 * r - r)))
  rw [realSupport, union_sdiff_distrib, ← range_comp]
  exact (finite_range_diff_of_tendsto hu (hU.mem_nhds hrU)).union
    (finite_range_diff_of_tendsto href (hU.mem_nhds hrU))

/-- Every support lies in the isolated interval and is bounded strictly below one. -/
theorem LeftSequence.support_bounds {r : SolomonInterval} {s : Set ℝ}
    (hs : LeftSequence r s) :
    realSupport r s ⊆ Ioo 0 1 ∧ ∃ t : ℝ, t < 1 ∧ ∀ x ∈ realSupport r s, x ≤ t := by
  obtain ⟨u, hu, hmem, _, rfl⟩ := hs
  let t : ℝ := max r (2 * r - u 0)
  have ht : t < 1 := by
    have h0 := (hmem 0).1
    have hmin := min_le_right (r : ℝ) (1 - r)
    exact max_lt r.property.2 (by linarith)
  have hbound : ∀ x ∈ realSupport r (range u), 0 < x ∧ x ≤ t := by
    intro x hx
    rcases hx with ⟨n, rfl⟩ | ⟨_, ⟨n, rfl⟩, rfl⟩
    · have hn := (hmem n).1
      have hmin := min_le_left (r : ℝ) (1 - r)
      exact ⟨by linarith, (hmem n).2.le.trans (le_max_left _ _)⟩
    · have hn := (hmem n).2
      have hmono := hu.monotone (Nat.zero_le n)
      exact ⟨by dsimp only [reflect]; linarith [r.property.1],
        (show reflect r (u n) ≤ 2 * r - u 0 by dsimp only [reflect]; linarith).trans
          (le_max_right _ _)⟩
  exact ⟨fun x hx ↦ ⟨(hbound x hx).1, (hbound x hx).2.trans_lt ht⟩,
    t, ht, fun x hx ↦ (hbound x hx).2⟩

/-- Supports at distinct real levels have finite intersection. -/
theorem finite_inter_of_ne_level {r q : SolomonInterval} {s t : Set ℝ}
    (hs : LeftSequence r s) (ht : LeftSequence q t) (hrq : r ≠ q) :
    (realSupport r s ∩ realSupport q t).Finite := by
  have hrq' : (r : ℝ) ≠ q := fun h ↦ hrq (Subtype.ext h)
  obtain ⟨U, V, hU, hV, hrU, hqV, hUV⟩ := t2_separation hrq'
  apply ((hs.support_converges hU hrU).union (ht.support_converges hV hqV)).subset
  intro x hx
  by_cases hxU : x ∈ U
  · exact Or.inr ⟨hx.2, fun hxV ↦ hUV.le_bot ⟨hxU, hxV⟩⟩
  · exact Or.inl ⟨hx.1, hxU⟩

/-- At one level, finite intersections remain finite after reflection. -/
theorem finite_inter_same_level {r : SolomonInterval} {s t : Set ℝ}
    (hs : LeftSequence r s) (ht : LeftSequence r t) (hst : (s ∩ t).Finite) :
    (realSupport r s ∩ realSupport r t).Finite := by
  have hleft : ∀ a ∈ s, a < (r : ℝ) := by
    obtain ⟨u, _, hu, _, rfl⟩ := hs
    rintro a ⟨n, rfl⟩
    exact (hu n).2
  have hleft' : ∀ a ∈ t, a < (r : ℝ) := by
    obtain ⟨u, _, hu, _, rfl⟩ := ht
    rintro a ⟨n, rfl⟩
    exact (hu n).2
  apply (hst.union (hst.image (reflect r))).subset
  rintro x ⟨hx, hy⟩
  rcases hx with hx | ⟨a, ha, rfl⟩ <;> rcases hy with hy | ⟨b, hb, hab⟩
  · exact Or.inl ⟨hx, hy⟩
  · have h1 := hleft x hx
    have h2 := hleft' b hb
    dsimp only [reflect] at hab
    linarith
  · have h1 := hleft a ha
    have h2 := hleft' _ hy
    dsimp only [reflect] at h2
    linarith
  · have hba := reflect_injective r hab
    subst b
    exact Or.inr ⟨a, ⟨ha, hb⟩, rfl⟩

/-- Labels of Solomon's middle layer. -/
def Middle := Σ r : SolomonInterval, family r

/-- The concrete support system selected by the maximal families. -/
noncomputable def system : SolomonSystem where
  Middle := Middle
  level a := a.1
  support a := (fun x : SolomonInterval ↦ (x : ℝ)) ⁻¹' realSupport a.1 a.2
  finite_inter := by
    intro a b hab
    have hfin : (realSupport a.1 a.2 ∩ realSupport b.1 b.2).Finite := by
      by_cases hr : a.1 = b.1
      · obtain ⟨r, s⟩ := a
        obtain ⟨q, t⟩ := b
        dsimp only at hr
        subst q
        have hst : s.val ≠ t.val := by
          intro h
          exact hab (by congr 1; exact Subtype.ext h)
        exact finite_inter_same_level (family_leftSequence s.property)
          (family_leftSequence t.property) (family_finite_inter r s.property t.property hst)
      · exact finite_inter_of_ne_level (family_leftSequence a.2.property)
          (family_leftSequence b.2.property) hr
    exact hfin.preimage Subtype.val_injective.injOn
  converges := by
    intro a U hU haU
    exact ((family_leftSequence a.2.property).support_converges hU haU).preimage
      Subtype.val_injective.injOn
  bounded := by
    intro a
    obtain ⟨t, ht, hbound⟩ := (family_leftSequence a.2.property).support_bounds.2
    exact ⟨t, ht, fun x hx ↦ hbound x hx⟩

end Solomon

/-- Solomon's scattered space from maximal reflected sequence families. -/
abbrev SolomonScattered := SolomonSystem.Space Solomon.system

end TopologyByExample

end
end _Consolidated_005
