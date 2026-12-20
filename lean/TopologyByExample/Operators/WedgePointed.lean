/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.WedgeContraction

/-!
# Wedges with summands admitting pointed contractions

On the unit interval, the square and the Hilbert cube, linear interpolation with the
basepoint in each coordinate gives a contraction fixing that point. Such a contraction
on either summand of a wedge extends by the identity on the other summand. We can then
finish contracting the wedge by any contraction of the remaining summand.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set ContinuousMap unitInterval

namespace TopologyByExample

/-- The unit interval contracts to each point relative to that point. -/
theorem unitInterval_pointed_contraction (x : I) :
    HomotopicRel (ContinuousMap.id I) (ContinuousMap.const I x) {x} := by
  refine ⟨{ toFun := fun p ↦ Icc.convexComb p.2 x p.1
            continuous_toFun := Icc.continuous_convexComb_prod.comp
              (continuous_snd.prodMk (continuous_const.prodMk continuous_fst))
            map_zero_left := fun y ↦ Icc.convexComb_zero y x
            map_one_left := fun y ↦ Icc.convexComb_one y x
            prop' := ?_ }⟩
  rintro t y (rfl : y = x)
  exact Icc.convexComb_eq _ _

/-- The closed square contracts to each point relative to that point. -/
theorem closedSquare_pointed_contraction (x : I × I) :
    HomotopicRel (ContinuousMap.id (I × I)) (ContinuousMap.const (I × I) x) {x} := by
  obtain ⟨F⟩ := unitInterval_pointed_contraction x.1
  obtain ⟨G⟩ := unitInterval_pointed_contraction x.2
  refine ⟨{ toFun := fun p ↦ (F (p.1, p.2.1), G (p.1, p.2.2))
            continuous_toFun := by fun_prop
            map_zero_left := by intro y; simp
            map_one_left := by intro y; simp
            prop' := ?_ }⟩
  rintro t y (rfl : y = x)
  exact Prod.ext (F.eq_fst t (mem_singleton _)) (G.eq_fst t (mem_singleton _))

/-- Every power of the interval contracts to each point relative to that point. -/
theorem intervalPower_pointed_contraction {ι : Type*} (x : ι → I) :
    HomotopicRel (ContinuousMap.id (ι → I)) (ContinuousMap.const (ι → I) x) {x} := by
  let F := fun i ↦ (unitInterval_pointed_contraction (x i)).some
  refine ⟨{ toFun := fun p i ↦ F i (p.1, p.2 i)
            continuous_toFun := continuous_pi fun i ↦ (F i).continuous.comp
              (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd))
            map_zero_left := by intro y; funext i; simp
            map_one_left := by intro y; funext i; simp
            prop' := ?_ }⟩
  rintro t y (rfl : y = x)
  exact funext fun i ↦ (F i).eq_fst t (mem_singleton _)

/-- The Hilbert cube contracts to each point relative to that point. -/
theorem hilbertCube_pointed_contraction (x : ℕ → I) :
    HomotopicRel (ContinuousMap.id (ℕ → I)) (ContinuousMap.const (ℕ → I) x) {x} :=
  intervalPower_pointed_contraction x

namespace ClosedPointWedge

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
  [HasClosedPoint X] [HasClosedPoint Y]

/-- A pointed contraction of the right summand allows an arbitrary contraction of the left. -/
theorem contractible_of_pointed_right [ContractibleSpace X]
    (h : ∀ y : Y, HomotopicRel (ContinuousMap.id Y) (ContinuousMap.const Y y) {y}) :
    ContractibleSpace (ClosedPointWedge X Y) :=
  (equivWedgeAt (X := X) (Y := Y)).contractibleSpace_iff.mpr
    (WedgeAt.contractible_of_homotopicRel_const (h _))

/-- A pointed contraction of the left summand allows an arbitrary contraction of the right. -/
theorem contractible_of_pointed_left [ContractibleSpace Y]
    (h : ∀ x : X, HomotopicRel (ContinuousMap.id X) (ContinuousMap.const X x) {x}) :
    ContractibleSpace (ClosedPointWedge X Y) :=
  ((equivWedgeAt (X := X) (Y := Y)).trans WedgeAt.swapHomeomorph).contractibleSpace_iff.mpr
    (WedgeAt.contractible_of_homotopicRel_const (h _))

end ClosedPointWedge

end TopologyByExample
