/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Convex.PathConnected
public import Mathlib.Analysis.Real.Cardinality
public import Mathlib.Topology.Connected.LocallyPathConnected
public import Mathlib.Topology.Order.T5
public import TopologyByExample.Spaces.LexicographicSquare

/-!
# Local connectedness and paths in the lexicographic square

A densely ordered, conditionally complete linear order is locally connected in its order topology:
every neighbourhood of a point contains an order-convex neighbourhood of it, and order-convex sets
are connected. In particular the lexicographic square is locally connected.

Paths in the lexicographic square never leave a vertical fibre `{x} × [0, 1]`. If a path joined
two points with first coordinates `x < y`, its image would be connected, hence would contain
every point between them, and in particular the open vertical segments `{z} × (0, 1)` for
`x < z < y`. Their preimages would then be uncountably many pairwise disjoint nonempty open
subsets of `[0, 1]`, which is impossible because `[0, 1]` is separable. Conversely each fibre is
a copy of `[0, 1]`, so two points are joined by a path exactly when they lie in the same fibre.
Hence the lexicographic square, although connected, is neither path connected nor locally path
connected.

## Main statements

* `TopologyByExample.locallyConnectedSpace_of_orderTopology`: a densely ordered conditionally
  complete linear order with the order topology is locally connected.
* `TopologyByExample.LexicographicSquare.instLocallyConnectedSpace`: the lexicographic square is
  locally connected.
* `TopologyByExample.LexicographicSquare.fst_eq_of_joined`: points joined by a path have the same
  first coordinate.
* `TopologyByExample.LexicographicSquare.joined_iff`: two points are joined by a path if and only
  if they have the same first coordinate.
* `TopologyByExample.LexicographicSquare.not_pathConnectedSpace`: the lexicographic square is not
  path connected.
* `TopologyByExample.LexicographicSquare.not_locallyPathConnectedSpace`: the lexicographic square
  is not locally path connected.

## Tags

lexicographic order, order topology, locally connected, path connected

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample

/-- A densely ordered conditionally complete linear order is locally connected in its order
topology: every neighbourhood of a point contains the order-connected component of the point in
it, which is again a neighbourhood and is connected. -/
theorem locallyConnectedSpace_of_orderTopology {α : Type*} [ConditionallyCompleteLinearOrder α]
    [TopologicalSpace α] [OrderTopology α] [DenselyOrdered α] : LocallyConnectedSpace α :=
  locallyConnectedSpace_iff_connected_subsets.2 fun _ _ hU ↦
    ⟨ordConnectedComponent _ _, ordConnectedComponent_mem_nhds.2 hU,
      Set.OrdConnected.isPreconnected inferInstance, ordConnectedComponent_subset⟩

/-- A nonempty open interval of `[0, 1]` is uncountable. -/
theorem unitInterval.not_countable_Ioo {x y : unitInterval} (h : x < y) :
    ¬(Ioo x y).Countable := by
  intro hc
  have hsub : Ioo (x : ℝ) y ⊆ Subtype.val '' Ioo x y := fun r hr ↦
    ⟨⟨r, (unitInterval.nonneg x).trans hr.1.le, hr.2.le.trans (unitInterval.le_one y)⟩, hr, rfl⟩
  have hcr := (hc.image Subtype.val).mono hsub
  have := Cardinal.mk_Ioo_real (show (x : ℝ) < y from h)
  rw [← Cardinal.le_aleph0_iff_set_countable] at hcr
  exact (this ▸ hcr).not_gt Cardinal.aleph0_lt_continuum

namespace LexicographicSquare

/-- The lexicographic square is locally connected. -/
instance instLocallyConnectedSpace : LocallyConnectedSpace LexicographicSquare :=
  locallyConnectedSpace_of_orderTopology

/-- If the first coordinate of `a` is smaller than that of `b`, then no path joins `a` to `b`:
the preimages of the vertical open segments between them would be uncountably many pairwise
disjoint nonempty open subsets of `[0, 1]`. -/
theorem not_joined_of_fst_lt {a b : LexicographicSquare} (h : (ofLex a).1 < (ofLex b).1) :
    ¬Joined a b := by
  rintro ⟨γ⟩
  have hsub : Icc a b ⊆ range γ :=
    (isPreconnected_range γ.continuous).Icc_subset ⟨0, γ.source⟩ ⟨1, γ.target⟩
  let f : unitInterval → Set unitInterval := fun z ↦ γ ⁻¹' Ioo (toLex (z, 0)) (toLex (z, 1))
  have hhalf : (0 : unitInterval) < ⟨1 / 2, by norm_num, by norm_num⟩ ∧
      (⟨1 / 2, by norm_num, by norm_num⟩ : unitInterval) < 1 :=
    ⟨show (0 : ℝ) < 1 / 2 by norm_num, show (1 / 2 : ℝ) < 1 by norm_num⟩
  refine unitInterval.not_countable_Ioo h (PairwiseDisjoint.countable_of_isOpen (s := f) ?_
    (fun z _ ↦ isOpen_Ioo.preimage γ.continuous) fun z hz ↦ ?_)
  · intro z _ w _ hzw
    exact (Set.disjoint_left.2 fun p hpz hpw ↦ hzw
      ((ProdLex.fst_eq_of_mem_Ioo hpz).symm.trans (ProdLex.fst_eq_of_mem_Ioo hpw))).preimage γ
  · set m : LexicographicSquare := toLex (z, ⟨1 / 2, by norm_num, by norm_num⟩)
    have hm : m ∈ Icc a b :=
      ⟨(Prod.Lex.lt_iff.2 (Or.inl hz.1)).le, (Prod.Lex.lt_iff.2 (Or.inl hz.2)).le⟩
    obtain ⟨s, hs⟩ := hsub hm
    refine ⟨s, ?_⟩
    simp only [f, mem_preimage, hs]
    exact ⟨Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hhalf.1⟩),
      Prod.Lex.toLex_lt_toLex.2 (Or.inr ⟨rfl, hhalf.2⟩)⟩

/-- Two points of the lexicographic square joined by a path have the same first coordinate:
every path stays in one vertical fibre. -/
theorem fst_eq_of_joined {a b : LexicographicSquare} (h : Joined a b) :
    (ofLex a).1 = (ofLex b).1 := by
  rcases lt_trichotomy (ofLex a).1 (ofLex b).1 with hab | hab | hab
  · exact absurd h (not_joined_of_fst_lt hab)
  · exact hab
  · exact absurd h.symm (not_joined_of_fst_lt hab)

/-- The map `t ↦ (x, t)` from `[0, 1]` onto the vertical fibre over `x` is continuous. -/
theorem continuous_toLex_mk (x : unitInterval) :
    Continuous fun t : unitInterval ↦ (toLex (x, t) : LexicographicSquare) := by
  let J : Set LexicographicSquare := Icc (toLex (x, 0)) (toLex (x, 1))
  have hmem (t : unitInterval) : toLex (x, t) ∈ J :=
    ⟨Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, unitInterval.nonneg'⟩),
      Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, unitInterval.le_one'⟩)⟩
  let g : unitInterval → J := fun t ↦ ⟨toLex (x, t), hmem t⟩
  have hmono : Monotone g := fun s t hst ↦
    Subtype.mk_le_mk.2 (Prod.Lex.toLex_le_toLex.2 (Or.inr ⟨rfl, hst⟩))
  have hsurj : Function.Surjective g := by
    rintro ⟨p, hp1, hp2⟩
    have hfst : (ofLex p).1 = x :=
      le_antisymm (Prod.Lex.monotone_fst _ _ hp2) (Prod.Lex.monotone_fst _ _ hp1)
    refine ⟨(ofLex p).2, Subtype.ext ?_⟩
    change toLex (x, (ofLex p).2) = p
    rw [← hfst]
    rfl
  exact continuous_subtypeVal.comp (hmono.continuous_of_surjective hsurj)

/-- Two points of the lexicographic square are joined by a path if and only if they have the same
first coordinate: the path components are the vertical fibres. -/
theorem joined_iff {a b : LexicographicSquare} : Joined a b ↔ (ofLex a).1 = (ofLex b).1 := by
  refine ⟨fst_eq_of_joined, fun h ↦ ?_⟩
  have : PathConnectedSpace unitInterval := isPathConnected_iff_pathConnectedSpace.1 <| by
    simpa using Convex.isPathConnected (convex_Icc (0 : ℝ) 1) (nonempty_Icc.2 zero_le_one)
  obtain ⟨γ⟩ : Joined (ofLex a).2 (ofLex b).2 := PathConnectedSpace.joined _ _
  refine ⟨⟨⟨fun t ↦ toLex ((ofLex a).1, γ t),
    (continuous_toLex_mk _).comp γ.continuous⟩, ?_, ?_⟩⟩
  · simp
  · simp only [Path.target]
    rw [h]
    rfl

/-- The lexicographic square is not path connected: no path joins its least element `(0, 0)` to
its greatest element `(1, 1)`. -/
theorem not_pathConnectedSpace : ¬PathConnectedSpace LexicographicSquare := fun h ↦
  zero_ne_one (α := unitInterval)
    (fst_eq_of_joined (h.joined (toLex (0, 0)) (toLex (1, 1))))

/-- The lexicographic square is not locally path connected: a connected, locally path connected
space is path connected. -/
theorem not_locallyPathConnectedSpace : ¬LocallyPathConnectedSpace LexicographicSquare :=
  fun _ ↦ not_pathConnectedSpace (pathConnectedSpace_iff_connectedSpace.2 inferInstance)

end LexicographicSquare

end TopologyByExample
