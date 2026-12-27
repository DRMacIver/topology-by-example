/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DendriteCombs.Order
public import TopologyByExample.Theorems.DendriteCombs.Directions

/-!
# Dense displays of suborders in a dendrite

A display needs cut density only beyond its own positions. This
weaker condition passes to upper subsets and still forces the placement
to preserve meets.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace
open TopologyByExample.DendriteTheory TopologyByExample.DendriteC2

open TopologyByExample.MonotoneDendrites

namespace TopologyByExample.DendriteCombs

variable {X : Type} [TopologicalSpace X] {r p x y : X}
  {J : Type} [PartialOrder J] {f : J → X}

/-- A placement dense on every interval above one of its points. -/
structure Display (r : X) (f : J → X) : Prop where
  /-- The map preserves and reflects comparisons. -/
  placed : Placed r f
  /-- An interval with some earlier position contains a position. -/
  dense : ∀ (i : J) (x y : X), Under r (f i) x → Strict r x y →
    ∃ j, Strict r x (f j) ∧ Strict r (f j) y

namespace Display

/-- Every dense system of cuts is a display. -/
theorem of_cuts (h : Cuts r f) : Display r f :=
  ⟨h.placed, fun _ x y _ ↦ h.dense x y⟩

variable [DendriteC2.Tree X]

/-- A displayed greatest common predecessor is the actual common predecessor. -/
theorem meet (h : Display r f) {i j k : J}
    (hg : ∀ u, u ≤ k ↔ u ≤ i ∧ u ≤ j) : median r (f i) (f j) = f k := by
  have he := (hg _).mp le_rfl
  have hu := under_median.mpr ⟨(h.placed _ _).mp he.1, (h.placed _ _).mp he.2⟩
  by_contra hn
  obtain ⟨v, hv, hv'⟩ := h.dense k _ _ (.refl _ _) ⟨hu, Ne.symm hn⟩
  obtain ⟨ha, hb⟩ := under_median.mp hv'.le
  exact hv.not_ge ((h.placed _ _).mp
    ((hg _).mpr ⟨(h.placed _ _).mpr ha, (h.placed _ _).mpr hb⟩))

/-- In a display, an upper suborder is itself displayed. -/
theorem upper (h : Display r f) {K : Type} [PartialOrder K] (e : K ↪o J)
    (hu : ∀ i j, e i ≤ j → ∃ k, j = e k) : Display r (f ∘ e) := by
  refine ⟨h.placed.comp e, fun i x y hi hy ↦ ?_⟩
  obtain ⟨j, hj, hj'⟩ := h.dense (e i) _ _ hi hy
  obtain ⟨k, rfl⟩ := hu i j ((h.placed _ _).mpr (hi.trans hj.le))
  exact ⟨k, hj, hj'⟩

/-- Every direction above a displayed point has displayed witnesses. -/
theorem witness (h : Display r f) {i : J} (hi : Under r (f i) p) (hx : Strict r p x) :
    ∃ j, Strict r p (f j) ∧ f j ∈ side p x := by
  obtain ⟨j, hj, hj'⟩ := h.dense i _ _ hi hx
  exact ⟨j, hj, side_swap (forward (via hj hj'.le) hj.ne.symm)⟩

/-- At a branch above some displayed point there are two incomparable
positions whose meet is the branch. -/
theorem split (h : Display r f) {k : J} (hk : Under r (f k) p) (hp : p ∈ branches X) :
    ∃ i j, ¬ i ≤ j ∧ ¬ j ≤ i ∧ p = median r (f i) (f j) := by
  obtain ⟨a, b, ha, hb, hab, hpa, hpb⟩ := two_away hp r
  obtain ⟨i, hi, hi'⟩ := h.witness hk (show Strict r p a from ⟨hpa, ha.symm⟩)
  obtain ⟨j, hj, hj'⟩ := h.witness hk (show Strict r p b from ⟨hpb, hb.symm⟩)
  have he : p ∈ arcHull (f i) (f j) := by
    rw [arcHull_comm]
    exact separates (by rw [arcHull_comm]; exact separates hab hj') hi'
  have hm := eq_median hi.le hj.le he
  refine ⟨i, j, ?_, ?_, hm⟩
  · intro hij
    exact hi.not_ge (show Under r (f i) p by
      rw [hm]
      exact under_median.mpr ⟨.refl _ _, (h.placed _ _).mp hij⟩)
  intro hji
  exact hj.not_ge (show Under r (f j) p by
    rw [hm]
    exact under_median.mpr ⟨(h.placed _ _).mp hji, .refl _ _⟩)

variable {I : Type} [LinearOrder I] {T : I → Tooth} {i j k : I}

/-- A side order in a displayed comb is itself displayed. -/
theorem off {e : Comb T → X} (h : Display r e) (i : I) :
    Display r (fun x : T i ↦ e (.off i x)) :=
  h.upper (OrderEmbedding.ofMapLEIff (Comb.off (T := T) i)
    (fun _ _ ↦ Comb.off_le_off)) (fun _ _ ↦ Comb.above_off)

end Display

end TopologyByExample.DendriteCombs
