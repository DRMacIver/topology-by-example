/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Real.Lemmas
public import Mathlib.Topology.Order.IntermediateValue

/-!
# Cutting an interval at finitely many points

The intervals between successive cuts are disjoint and cover all
uncut points. A closed set whose interior frontier points are cuts is
constant on each such interval.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology

namespace TopologyByExample.FixedPointIndex

/-- A finite collection of cuts including both endpoints. -/
structure Grid where
  /-- Cut parameters. -/
  cuts : Set ℝ
  /-- There are only finitely many cuts. -/
  finite : cuts.Finite
  /-- The left endpoint is cut. -/
  zero : 0 ∈ cuts
  /-- The right endpoint is cut. -/
  one : 1 ∈ cuts

namespace Grid

/-- The gap between successive cut points of the closed unit interval. -/
structure Gap (D : Grid) where
  /-- Left endpoint. -/
  l : ℝ
  /-- Right endpoint. -/
  r : ℝ
  /-- The left endpoint is a cut. -/
  left : l ∈ D.cuts
  /-- The right endpoint is a cut. -/
  right : r ∈ D.cuts
  /-- The gap has positive length. -/
  lt : l < r
  /-- The left endpoint is nonnegative. -/
  nonneg : 0 ≤ l
  /-- The right endpoint is at most one. -/
  le : r ≤ 1
  /-- There are no cuts inside. -/
  free : Disjoint (Ioo l r) D.cuts

variable {D : Grid}

namespace Gap

/-- The open interval of uncut points. -/
def region (J : D.Gap) := Ioo J.l J.r

theorem subset (J : D.Gap) : J.region ⊆ Ioo (0 : ℝ) 1 :=
  fun _ h ↦ ⟨J.nonneg.trans_lt h.1, h.2.trans_le J.le⟩

theorem ext {J K : D.Gap} (hl : J.l = K.l) (hr : J.r = K.r) : J = K := by
  cases J
  cases K
  congr

instance : Finite D.Gap := by
  have := D.finite.to_subtype
  let f (J : D.Gap) : D.cuts × D.cuts := (⟨J.l, J.left⟩, ⟨J.r, J.right⟩)
  exact Finite.of_injective f (fun _ _ h ↦ ext (congrArg (fun z ↦ z.1.val) h)
    (congrArg (fun z ↦ z.2.val) h))

theorem unique {J K : D.Gap} {x : ℝ} (hx : x ∈ J.region) (hy : x ∈ K.region) : J = K := by
  apply ext
  · apply le_antisymm
    · exact le_of_not_gt fun h ↦ disjoint_left.mp K.free ⟨h, hx.1.trans hy.2⟩ J.left
    exact le_of_not_gt fun h ↦ disjoint_left.mp J.free ⟨h, hy.1.trans hx.2⟩ K.left
  apply le_antisymm
  · exact le_of_not_gt fun h ↦ disjoint_left.mp J.free ⟨hx.1.trans hy.2, h⟩ K.right
  exact le_of_not_gt fun h ↦ disjoint_left.mp K.free ⟨hy.1.trans hx.2, h⟩ J.right

theorem dichotomy (J : D.Gap) {S : Set ℝ} (hs : IsClosed S)
    (h : Ioo 0 1 ∩ frontier S ⊆ D.cuts) :
    J.region ⊆ S ∨ Disjoint J.region S := by
  have hc : J.region ⊆ interior S ∪ Sᶜ := by
    intro x hx
    by_cases he : x ∈ S
    · exact Or.inl (by
        by_contra hn
        exact disjoint_left.mp J.free hx (h ⟨J.subset hx, subset_closure he, hn⟩))
    exact Or.inr he
  rcases isPreconnected_Ioo.subset_or_subset isOpen_interior hs.isOpen_compl
      (disjoint_compl_right.mono_left interior_subset) hc with h | h
  · exact Or.inl (h.trans interior_subset)
  exact Or.inr (disjoint_left.mpr fun _ hx ↦ h hx)

end Gap

theorem cover (D : Grid) {x : ℝ} (hx : x ∈ Ioo (0 : ℝ) 1) (hn : x ∉ D.cuts) :
    ∃ J : D.Gap, x ∈ J.region := by
  obtain ⟨l, ⟨hl, hl'⟩, hmax⟩ := (D.finite.inter_of_left (Iio x)).isCompact.exists_isMaxOn
    ⟨0, D.zero, hx.1⟩ continuous_id.continuousOn
  obtain ⟨r, ⟨hr, hr'⟩, hmin⟩ := (D.finite.inter_of_left (Ioi x)).isCompact.exists_isMinOn
    ⟨1, D.one, hx.2⟩ continuous_id.continuousOn
  have hlx : l < x := hl'
  have hxr : x < r := hr'
  refine ⟨⟨l, r, hl, hr, hlx.trans hxr, hmax ⟨D.zero, hx.1⟩, hmin ⟨D.one, hx.2⟩, ?_⟩, hlx, hxr⟩
  apply disjoint_left.mpr
  intro t ht hc
  rcases lt_trichotomy t x with h | rfl | h
  · exact ht.1.not_ge (hmax ⟨hc, h⟩)
  · exact hn hc
  exact ht.2.not_ge (hmin ⟨hc, h⟩)

theorem finite_of_finite_gaps (D : Grid) {S : Set ℝ} (hs : S ⊆ Ioo (0 : ℝ) 1)
    (h : ∀ J : D.Gap, (J.region ∩ S).Finite) : S.Finite := by
  refine (D.finite.union (finite_iUnion h)).subset ?_
  intro x hx
  by_cases he : x ∈ D.cuts
  · exact Or.inl he
  obtain ⟨J, hj⟩ := D.cover (hs hx) he
  exact Or.inr (mem_iUnion.mpr ⟨J, hj, hx⟩)

end Grid

end TopologyByExample.FixedPointIndex
