/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Octagon.BridgeMiddle
public import TopologyByExample.Spaces.Octagon.Incompressible
public import TopologyByExample.Theorems.AsphericalAmalgam
import TopologyByExample.Theorems.DoubleAspherical
import TopologyByExample.Theorems.CWCompact1D

/-!
# Aspherical double mapping cylinders

With connected attaching space, the van Kampen theorem supplies injectivity
of the end inclusions. For disconnected attaching spaces we can instead
check injectivity of those inclusions directly, for example by retractions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.CWOctagon

open CWComplexes AsphericalCW AsphericalUnion

variable {A X Y : Type} [TopologicalSpace A] [TopologicalSpace X] [TopologicalSpace Y]

theorem Incompressible.of_equiv {f : C(X, Y)} (e : A ≃ₕ X)
    (h : Incompressible (f.comp e.toFun)) : Incompressible f := by
  have hm : (f.comp e.toFun).comp e.invFun |>.Homotopic f :=
    ContinuousMap.Homotopic.comp (.refl f) e.right_inv
  exact (h.comp (.equiv e.symm)).homotopic hm

namespace Bridge

variable {f : C(A, X)} {g : C(A, Y)}

theorem overlap_first (hf : Incompressible f) :
    Incompressible (mvInclUVToU (U f g) (V f g)) := by
  apply Incompressible.of_comp (g := (equivU f g).toFun)
  apply (hf.comp (.equiv (middle f g))).congr
  rintro ⟨z, h⟩
  cases z with
  | left x => exact (lt_irrefl (0 : I) h.2).elim
  | right y => exact (lt_irrefl (1 : I) h.1).elim
  | mid t a =>
    change f (middle f g ⟨mid t a, h⟩) = _
    rw [middle_mid]
    rfl

theorem overlap_last (hg : Incompressible g) :
    Incompressible (mvInclUVToV (U f g) (V f g)) := by
  apply Incompressible.of_comp (g := (equivV f g).toFun)
  apply (hg.comp (.equiv (middle f g))).congr
  rintro ⟨z, h⟩
  cases z with
  | left x => exact (lt_irrefl (0 : I) h.2).elim
  | right y => exact (lt_irrefl (1 : I) h.1).elim
  | mid t a =>
    change g (middle f g ⟨mid t a, h⟩) = equivV f g ⟨mid t a, h.2⟩
    rw [middle_mid, equivV_mid]

variable [CompactSpace (Bridge f g)] [CWComplexSpace (Bridge f g)]
  [AsphericalSpace X] [AsphericalSpace Y] [AsphericalSpace A]

theorem amalgam [PathConnectedSpace X] [PathConnectedSpace Y] [PathConnectedSpace A]
    (hf : Incompressible f) (hg : Incompressible g) :
    AsphericalSpace (Bridge f g) ∧ Incompressible (first f g) ∧ Incompressible (last f g) := by
  have := cw_locallyPathConnected (X := Bridge f g)
  have := asphericalSpace_of_homotopyEquiv (equivU f g)
  have := asphericalSpace_of_homotopyEquiv (equivV f g)
  have := asphericalSpace_of_homotopyEquiv (middle f g)
  have := pathConnectedSpace_of_homotopyEquiv (equivU f g)
  have := pathConnectedSpace_of_homotopyEquiv (equivV f g)
  have := pathConnectedSpace_of_homotopyEquiv (middle f g)
  obtain ⟨hs, hl, hr⟩ := asphericalSpace_of_amalgam (cw_semilocal _)
    (openU f g) (openV f g) (cover f g) (overlap_first hf) (overlap_last hg)
  exact ⟨hs, (show Incompressible (mvInclUToX (U f g)) from hl).comp (.equiv (equivU f g).symm),
    (show Incompressible (mvInclVToX (V f g)) from hr).comp (.equiv (equivV f g).symm)⟩

theorem aspherical (hf : Incompressible f) (hl : Incompressible (first f g))
    (hr : Incompressible (last f g)) : AsphericalSpace (Bridge f g) := by
  have := cw_locallyPathConnected (X := Bridge f g)
  have := asphericalSpace_of_homotopyEquiv (equivU f g)
  have := asphericalSpace_of_homotopyEquiv (equivV f g)
  have := asphericalSpace_of_homotopyEquiv (middle f g)
  have hU : Incompressible (mvInclUToX (U f g)) := .of_equiv (equivU f g).symm hl
  have hV : Incompressible (mvInclVToX (V f g)) := .of_equiv (equivV f g).symm hr
  refine asphericalSpace_of_semilocal (cw_semilocal _) (openU f g) (openV f g) (cover f g)
    (piOneInjective_of_injectiveProjection (.id _) hU)
    (piOneInjective_of_injectiveProjection (.id _) hV)
    (piOneInjective_of_injectiveProjection (.id _) ?_)
  exact hU.comp (overlap_first hf)

end Bridge

end TopologyByExample.CWOctagon
