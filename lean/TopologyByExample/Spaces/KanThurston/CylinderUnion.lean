/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalUnion
public import TopologyByExample.Spaces.KanThurston.Detect
public import TopologyByExample.Theorems.DoubleAspherical

/-!
# Whitehead's union theorem for finite double cylinders

The two open cylinders retract onto the targets and meet in the common
domain. Thus to apply the union theorem we need only detect loop classes
from the original three orders.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open CategoryTheory Set Function

namespace TopologyByExample

variable {X Y R : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- Injectivity on the fundamental group is invariant under unbased homotopy. -/
theorem fundamentalGroup_injective_of_homotopic {f g : C(X, Y)} (h : f.Homotopic g)
    (x : X) (hg : Injective (FundamentalGroup.map g x)) :
    Injective (FundamentalGroup.map f x) := by
  let η := FundamentalGroupoidFunctor.homotopicMapsNatIso h.some
  intro p q hpq
  apply hg
  apply End.ext
  apply (cancel_epi (η.app (.mk x))).mp
  have he : (FundamentalGroupoid.map f).map p.asHom =
      (FundamentalGroupoid.map f).map q.asHom := congrArg End.asHom hpq
  exact (η.naturality p.asHom).symm.trans ((congrArg (· ≫ η.app _) he).trans
    (η.naturality q.asHom))

namespace AsphericalUnion

open Wedge Wedge.IsOpenWedge

/-- Detecting loops on a homotopy equivalent model detects the inclusion itself. -/
theorem piOneInjective_of_equiv {S : Set X} (e : ContinuousMap.HomotopyEquiv S Y)
    (h : ∀ y, Injective (FundamentalGroup.map ((incl S).comp e.invFun) y)) :
    PiOneInjective S := by
  apply piOneInjective_of_injectiveProjection (ContinuousMap.id X)
  intro x
  change Injective (FundamentalGroup.map (incl S) x)
  have hh : (incl S).Homotopic (((incl S).comp e.invFun).comp e.toFun) :=
    ContinuousMap.Homotopic.comp (.refl (incl S)) e.left_inv.symm
  apply fundamentalGroup_injective_of_homotopic hh
  rw [fundamentalGroup_map_comp]
  exact (h (e x)).comp (bijective_fundamentalGroup_map_of_homotopyEquiv e x).1

end AsphericalUnion

namespace KanThurston.Cylinder

open AsphericalUnion FinitePoset FinitePoset.DoubleCylinder CWComplexes

variable [TopologicalSpace R] [PartialOrder R] [Topology.IsUpperSet R]
  [PartialOrder X] [Topology.IsUpperSet X] [PartialOrder Y] [Topology.IsUpperSet Y]

/-- A double cylinder of three aspherical orders is aspherical when
the three inclusions detect loops. -/
theorem aspherical (f : R →o X) (g : R →o Y)
    [AsphericalSpace R] [AsphericalSpace X] [AsphericalSpace Y]
    (hl : Detects (left f g)) (hr : Detects (right f g)) (hm : Detects (mid f g)) :
    AsphericalSpace (DoubleCylinder f g) := by
  let e := (homeomorphOfOrderIso (overlap f g)).symm.toHomotopyEquiv
  have := (asphericalSpace_iff_of_homotopyEquiv (first f g).equiv).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv (second f g).equiv).mpr inferInstance
  have := (asphericalSpace_iff_of_homotopyEquiv e).mpr inferInstance
  exact asphericalSpace_of_upper (open_left f g) (open_right f g) (cover f g)
    (piOneInjective_of_equiv (first f g).equiv hl)
    (piOneInjective_of_equiv (second f g).equiv hr)
    (piOneInjective_of_equiv e hm)

end KanThurston.Cylinder

end TopologyByExample
