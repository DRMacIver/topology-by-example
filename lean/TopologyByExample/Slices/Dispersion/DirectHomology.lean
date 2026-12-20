/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.Dispersion.Direct
public import TopologyByExample.Slices.Dispersion.BridgeHomology
import all TopologyByExample.Slices.Dispersion.BridgeHomology

/-!
# Homology of direct wedges at marked points

The two enlarged summands retract by deformation to the original factors.
Since their intersection is contractible, Mayer–Vietoris gives a surjection
on integral homology in all degrees, including degree zero.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Topology Function

namespace TopologyByExample.PilotDirect

open WedgeAt ContinuousMap

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y] {x : X} {y : Y}
  {A : Set X} {B : Set Y}

/-- Projection of a wedge to its first summand. -/
@[expose] def left (x : X) (y : Y) : C(WedgeAt X Y x y, X) :=
  ⟨retractLeft, continuous_retractLeft⟩

/-- Projection of a wedge to its second summand. -/
@[expose] def right (x : X) (y : Y) : C(WedgeAt X Y x y, Y) :=
  ⟨retractRight, continuous_retractRight⟩

/-- The first projection splits the inclusion. -/
theorem left_inverse (x : X) (y : Y) :
    LeftInverse (left x y) (⟨inl, WedgeAt.continuous_inl⟩ : C(X, WedgeAt X Y x y)) :=
  retractLeft_inl

/-- The second projection splits the inclusion. -/
theorem right_inverse (x : X) (y : Y) :
    LeftInverse (right x y) (⟨inr, WedgeAt.continuous_inr⟩ : C(Y, WedgeAt X Y x y)) :=
  retractRight_inr

variable [T1Space X] [T1Space Y]

/-- The region enlarged by the left neighbourhood retracts by deformation
to the right summand. -/
def rightEquiv (y : Y) (hx : x ∈ A) (ha : PointedContraction (⟨x, hx⟩ : A)) :
    ↥(wedgeRegion x y A univ) ≃ₕ Y :=
  regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx ha)

/-- Its forward map agrees with the second projection. -/
theorem rightEquiv_apply (y : Y) (hx : x ∈ A) (ha : PointedContraction (⟨x, hx⟩ : A))
    (u : wedgeRegion x y A univ) : rightEquiv y hx ha u = right x y u := by
  rcases u with ⟨(_ | z | z), h⟩ <;> rfl

attribute [local instance high] Prod.instModule

private theorem surjection (hx : Good x) (hy : Good y) (n : ℕ) :
    ∃ f : SingularHomology ℤ X n × SingularHomology ℤ Y n →ₗ[ℤ]
      SingularHomology ℤ (WedgeAt X Y x y) n, Surjective f := by
  obtain ⟨A, ho, ha, ⟨ca⟩⟩ := hx
  obtain ⟨B, hp, hb, ⟨cb⟩⟩ := hy
  let e := (homotopyEquivSingularHomologyEquiv ℤ (regionHomotopyEquivLeft (x := x) hb cb) n).symm
  let d := (homotopyEquivSingularHomologyEquiv ℤ (rightEquiv y ha ca) n).symm
  let f := mayerVietorisOut ℤ (wedgeRegion x y univ B) (wedgeRegion x y A univ) n
  have := contractible_inter ha hb ca cb
  have hf : Surjective f := PilotBridge.mv_surj (open_region x y isOpen_univ hp)
    (open_region x y ho isOpen_univ) (cover ha hb) n
  exact ⟨f.comp (e.prodCongr d).toLinearMap, hf.comp (e.prodCongr d).surjective⟩

/-- The wedge has trivial first homology exactly when both factors do. -/
theorem trivialFirstHomology_iff (hx : Good x) (hy : Good y) :
    TrivialFirstHomologySpace (WedgeAt X Y x y) ↔
      TrivialFirstHomologySpace X ∧ TrivialFirstHomologySpace Y := by
  constructor
  · intro h
    have := h.out
    exact ⟨⟨(PilotBridge.retract_surj _ _ (left_inverse x y) 1).subsingleton⟩,
      ⟨(PilotBridge.retract_surj _ _ (right_inverse x y) 1).subsingleton⟩⟩
  rintro ⟨hl, hr⟩
  have := hl.out
  have := hr.out
  obtain ⟨_, hf⟩ := surjection hx hy 1
  exact ⟨hf.subsingleton⟩

/-- Finite generation of total integral homology passes both ways. -/
theorem finitelyGeneratedHomology_iff (hx : Good x) (hy : Good y) :
    FinitelyGeneratedHomologySpace (WedgeAt X Y x y) ↔
      FinitelyGeneratedHomologySpace X ∧ FinitelyGeneratedHomologySpace Y := by
  constructor
  · intro h
    exact ⟨PilotBridge.retract_fg _ _ (left_inverse x y) h,
      PilotBridge.retract_fg _ _ (right_inverse x y) h⟩
  rintro ⟨hl, hr⟩
  obtain ⟨m, hm⟩ := hl.bounded
  obtain ⟨k, hk⟩ := hr.bounded
  refine ⟨⟨max m k, fun n hn ↦ ?_⟩, fun n ↦ ?_⟩
  · obtain ⟨_, hf⟩ := surjection hx hy n
    have := hm n ((le_max_left _ _).trans hn)
    have := hk n ((le_max_right _ _).trans hn)
    exact hf.subsingleton
  obtain ⟨f, hf⟩ := surjection hx hy n
  have := hl.fg n
  have := hr.fg n
  exact Module.Finite.of_surjective f hf

end TopologyByExample.PilotDirect
