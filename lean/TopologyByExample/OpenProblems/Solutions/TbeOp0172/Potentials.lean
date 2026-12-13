/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.SpecialFunctions.Complex.Circle
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Sheets
public import TopologyByExample.OpenProblems.Solutions.TbeOp0172.Star

/-!
# Circle maps from oriented edges of a finite test graph

For a fixed vertex the intersections of its image with all other vertex images
are disjoint compact sets. We can therefore prescribe an angle of one full turn
on the intersections with selected neighbors and zero on the rest. The angles
give a continuous function on the thread space, whose exponential descends to
the adjacency quotient. The resulting jumps across edges can be chosen
independently in the two orientations.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0172

open Real

namespace CoverTower

variable {T : Tower} (C : CoverTower T) {B : Graph} {n : ℕ} (f : CEpi (T.obj n) B)
  {X : Type} (q : C.seq.Point → X)

/-- The test vertex belonging to a given thread. -/
def label (x : C.seq.Point) : B.V := f (C.r n (x.val n))

theorem sheet_two (hT : T.Generic) (he : ∀ x y, q x = q y ↔ C.seq.Adj x y)
    {i j k : B.V} {p : X} (hi : p ∈ q '' C.sheet f i) (hj : p ∈ q '' C.sheet f j)
    (hk : p ∈ q '' C.sheet f k) : j = i ∨ k = i ∨ j = k := by
  obtain ⟨x, hx, rfl⟩ := hi
  obtain ⟨y, hy, hyx⟩ := hj
  obtain ⟨z, hz, hzx⟩ := hk
  have a : T.seq.Adj (C.proj x) (C.proj y) :=
    fun n ↦ (C.r n).hom (((he x y).mp hyx.symm) n)
  have b : T.seq.Adj (C.proj x) (C.proj z) :=
    fun n ↦ (C.r n).hom (((he x z).mp hzx.symm) n)
  let L (w : T.seq.Point) := f (w.val n)
  change L (C.proj x) = i at hx
  change L (C.proj y) = j at hy
  change L (C.proj z) = k at hz
  rw [← hx, ← hy, ← hz]
  exact (hT.two a b).imp (congrArg L) (Or.imp (congrArg L) (congrArg L))

variable [TopologicalSpace X] [T2Space X] [NormalSpace X]

open Classical in
/-- Real angles in one vertex image with prescribed values on all overlaps. -/
theorem local_angles (hT : T.Generic) (hq : Continuous q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (R : B.V → B.V → Prop) (i : B.V) :
    ∃ g : C(X, ℝ), ∀ j, j ≠ i → ∀ p ∈ q '' C.sheet f i, p ∈ q '' C.sheet f j →
      g p = if R i j then 2 * π else 0 := by
  let P (j : B.V) := q '' C.sheet f j
  have hc (j : B.V) : IsClosed (P j) :=
    ((C.sheet_clopen f j).isClosed.isCompact.image hq).isClosed
  let K (a : Prop) := ⋃ j : {j // j ≠ i ∧ (R i j ↔ a)}, P i ∩ P j.val
  have hk (a : Prop) : IsClosed (K a) :=
    isClosed_iUnion_of_finite (fun _ ↦ (hc i).inter (hc _))
  have hd : Disjoint (K False) (K True) := by
    apply disjoint_left.mpr
    intro p hp hp'
    obtain ⟨⟨j, hji, hj⟩, hi, hj'⟩ := mem_iUnion.mp hp
    obtain ⟨⟨k, hki, hk'⟩, -, hkp⟩ := mem_iUnion.mp hp'
    rcases C.sheet_two f q hT he hi hj' hkp with h | h | h
    · exact hji h
    · exact hki h
    · change j = k at h
      exact hj.mp (h.symm ▸ hk'.mpr trivial)
  obtain ⟨g, hg, hg', -⟩ := exists_continuous_zero_one_of_isClosed (hk False) (hk True) hd
  refine ⟨⟨fun p ↦ g p * (2 * π), g.continuous.mul continuous_const⟩, ?_⟩
  intro j hji p hi hj
  change g p * _ = _
  by_cases hr : R i j
  · have h : g p = 1 := hg' (mem_iUnion.mpr ⟨⟨j, hji, iff_true_intro hr⟩, hi, hj⟩)
    simp [h, hr]
  · have h : g p = 0 := hg (mem_iUnion.mpr ⟨⟨j, hji, iff_false_intro hr⟩, hi, hj⟩)
    simp [h, hr]

open Classical in
/-- The exponential descends, although the assigned angles can jump by a full turn. -/
theorem edge_angles (hT : T.Generic) (hq : IsQuotientMap q)
    (he : ∀ x y, q x = q y ↔ C.seq.Adj x y) (R : B.V → B.V → Prop) :
    ∃ (u : C.seq.Point → ℝ) (g : X → Circle), Continuous u ∧ Continuous g ∧
      (∀ x, g (q x) = Circle.exp (u x)) ∧
      (∀ x y, C.seq.Adj x y → C.label f x = C.label f y → u x = u y) ∧
      ∀ x y, C.seq.Adj x y → C.label f x ≠ C.label f y →
        u x = if R (C.label f x) (C.label f y) then 2 * π else 0 := by
  choose a ha using C.local_angles f q hT hq.continuous he R
  let u (x : C.seq.Point) := a (C.label f x) (q x)
  have hu : Continuous u := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply ((a (C.label f x)).continuous.comp hq.continuous).continuousAt.congr_of_eventuallyEq
    filter_upwards [(C.sheet_clopen f (C.label f x)).isOpen.mem_nhds (show x ∈ _ from rfl)]
      with y hy
    change C.label f y = C.label f x at hy
    simp [u, hy]
  have hsame (x y : C.seq.Point) (h : C.seq.Adj x y) (hl : C.label f x = C.label f y) :
      u x = u y := by simp [u, hl, (he x y).mpr h]
  have hdiff (x y : C.seq.Point) (h : C.seq.Adj x y) (hl : C.label f x ≠ C.label f y) :
      u x = if R (C.label f x) (C.label f y) then 2 * π else 0 :=
    ha _ _ hl.symm _ ⟨x, rfl, rfl⟩ ⟨y, rfl, ((he x y).mpr h).symm⟩
  have hexp (x y : C.seq.Point) (h : q x = q y) : Circle.exp (u x) = Circle.exp (u y) := by
    by_cases hl : C.label f x = C.label f y
    · rw [hsame x y ((he x y).mp h) hl]
    rw [hdiff x y ((he x y).mp h) hl, hdiff y x ((he y x).mp h.symm) (Ne.symm hl)]
    split_ifs <;> simp
  obtain ⟨s, hs⟩ := hq.surjective.hasRightInverse
  let g (p : X) := Circle.exp (u (s p))
  have hg (x : C.seq.Point) : g (q x) = Circle.exp (u x) := hexp _ _ (hs (q x))
  refine ⟨u, g, hu, hq.continuous_iff.mpr ?_, hg, hsame, hdiff⟩
  rw [show g ∘ q = Circle.exp ∘ u from funext hg]
  exact Circle.exp.continuous.comp hu

end CoverTower

end TopologyByExample.OpenProblems.Solutions.TbeOp0172
