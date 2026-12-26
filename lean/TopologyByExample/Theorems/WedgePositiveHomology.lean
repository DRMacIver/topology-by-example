/-
Copyright (c) 2026 David R. MacIver, Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver, Deklan Webster
-/
module

public import TopologyByExample.Theorems.WedgeHomology
public import TopologyByExample.Theorems.MayerVietorisSplitting

/-!
# Homology of a wedge over a commutative ring

Suppose both basepoints are closed and each has an open neighbourhood
contracting to it relative to it. In each positive degree, the maps on
singular homology induced by the two inclusions exhibit a direct sum.
The proof generalises the Mayer–Vietoris arguments in `WedgeHomology`
and `TorsionOrderBases`.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample

universe u

variable (R : Type) [CommRing R] {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

namespace WedgeAt

variable [T1Space X] [T1Space Y] {x : X} {y : Y} {A : Set X} {B : Set Y}
  (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
  (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B))

/-- The inclusions of the two summands give an isomorphism in positive degrees. -/
@[expose] def positiveHomologyEquiv (n : ℕ) :
    (SingularHomology R X (n + 1) × SingularHomology R Y (n + 1)) ≃ₗ[R]
      SingularHomology R (WedgeAt X Y x y) (n + 1) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  let e : ContinuousMap.HomotopyEquiv X U := (regionHomotopyEquivLeft (x := x) hy cB).symm
  let f : ContinuousMap.HomotopyEquiv Y V :=
    (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA)).symm
  let i : C(X, WedgeAt X Y x y) := ⟨inl, continuous_inl⟩
  let j : C(Y, WedgeAt X Y x y) := ⟨inr, continuous_inr⟩
  refine LinearEquiv.ofBijective ((singularHomologyMap R i (n + 1)).hom.coprod
    (singularHomologyMap R j (n + 1)).hom) ?_
  have hm := mayerVietorisOut_bijective_of_contractible_inter R hU hV (region_cover hx hy) n
  have hi : i = (mvInclUToX U).comp e.toFun := rfl
  have hj : j = (mvInclVToX V).comp f.toFun := ContinuousMap.ext fun t ↦ (swap_inl t).symm
  exact bijective_coprod_homology_of_mayerVietorisOut R hm e f hi hj

/-- On a pair of classes the isomorphism is the sum of their images. -/
theorem positiveHomologyEquiv_apply (n : ℕ)
    (a : SingularHomology R X (n + 1)) (b : SingularHomology R Y (n + 1)) :
    positiveHomologyEquiv R hA hB hx hy cA cB n (a, b) =
      singularHomologyMap R (⟨inl, continuous_inl⟩ : C(X, WedgeAt X Y x y)) (n + 1) a +
      singularHomologyMap R (⟨inr, continuous_inr⟩ : C(Y, WedgeAt X Y x y)) (n + 1) b :=
  rfl

include hA hB hx hy cA cB

/-- The sum of the inclusion-induced maps is bijective in positive degree. -/
theorem bijective_positiveHomologySum (n : ℕ) :
    Function.Bijective (fun p : SingularHomology R X (n + 1) × SingularHomology R Y (n + 1) ↦
      singularHomologyMap R (⟨inl, continuous_inl⟩ : C(X, WedgeAt X Y x y)) (n + 1) p.1 +
      singularHomologyMap R (⟨inr, continuous_inr⟩ : C(Y, WedgeAt X Y x y)) (n + 1) p.2) :=
  (positiveHomologyEquiv R hA hB hx hy cA cB n).bijective

/-- The wedge has trivial first homology precisely when both summands do. -/
theorem trivialFirstHomology_iff_of_contractions :
    TrivialFirstHomologySpace (WedgeAt X Y x y) ↔
      TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace Y := by
  let e := positiveHomologyEquiv ℤ hA hB hx hy cA cB 0
  constructor
  · intro h
    have := h.out
    have hp := e.toEquiv.subsingleton
    exact ⟨⟨⟨fun a b ↦ congrArg Prod.fst (hp.elim (a, 0) (b, 0))⟩⟩,
      ⟨⟨fun a b ↦ congrArg Prod.snd (hp.elim (0, a) (0, b))⟩⟩⟩
  · rintro ⟨h, k⟩
    have := h.out
    have := k.out
    exact ⟨e.surjective.subsingleton⟩

/-- Integral homology is torsion-free on the wedge precisely when it is
torsion-free on each summand. -/
theorem torsionFreeHomology_iff_of_contractions :
    TorsionFreeHomologySpace (WedgeAt X Y x y) ↔
      TorsionFreeHomologySpace X ∧ TorsionFreeHomologySpace Y := by
  constructor
  · intro h
    exact ⟨torsionFreeHomology_of_retract ⟨inl, continuous_inl⟩
      ⟨retractLeft, continuous_retractLeft⟩ retractLeft_inl h,
      torsionFreeHomology_of_retract ⟨inr, continuous_inr⟩
      ⟨retractRight, continuous_retractRight⟩ retractRight_inr h⟩
  · rintro ⟨h, k⟩
    exact torsionFreeHomologySpace_of_contractions h k hA hB hx hy cA cB

end WedgeAt

end TopologyByExample
