/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AsphericalUnion
public import TopologyByExample.Theorems.WedgeHomology
import TopologyByExample.Theorems.DoubleAspherical
import TopologyByExample.Theorems.FundamentalGroupMaps

/-!
# Asphericity of a wedge with contracting neighbourhoods

Enlarging either summand by the contracting neighbourhood from the other
produces a two-set open cover. Retraction to the corresponding summand
detects all loops in each open set, and the overlap is contractible.
Whitehead's union theorem then gives asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set

namespace TopologyByExample.WedgeAt

open CWComplexes AsphericalUnion

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [T1Space X] [T1Space Y] {x : X} {y : Y} {A : Set X} {B : Set Y}

/-- A wedge of two aspherical spaces is aspherical if it has the local
hypotheses of Whitehead's union theorem and each gluing point has an
open neighbourhood contracting to it relative to that point. -/
theorem aspherical_of_contractions [LocallyPathConnectedSpace (WedgeAt X Y x y)]
    (hs : AsphericalCW.Semilocal (WedgeAt X Y x y))
    (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B))
    (hX : AsphericalSpace X) (hY : AsphericalSpace Y) :
    AsphericalSpace (WedgeAt X Y x y) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  let e : ContinuousMap.HomotopyEquiv U X := regionHomotopyEquivLeft hy cB
  let f : ContinuousMap.HomotopyEquiv V Y :=
    regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft hx cA)
  have := (asphericalSpace_iff_of_homotopyEquiv e).mpr hX
  have := (asphericalSpace_iff_of_homotopyEquiv f).mpr hY
  have : AsphericalSpace (U ∩ V : Set (WedgeAt X Y x y)) := contractible_aspherical
  let r : C(WedgeAt X Y x y, X) := ⟨retractLeft, continuous_retractLeft⟩
  let s : C(WedgeAt X Y x y, Y) :=
    ⟨retractLeft ∘ swap, continuous_retractLeft.comp swapHomeomorph.continuous⟩
  refine asphericalSpace_of_semilocal hs hU hV (region_cover hx hy)
    (piOneInjective_of_injectiveProjection r fun z ↦ ?_)
    (piOneInjective_of_injectiveProjection s fun z ↦ ?_)
    (piOneInjective_of_injectiveProjection r fun z ↦ ?_)
  · exact (bijective_fundamentalGroup_map_of_homotopyEquiv e z).injective
  · exact (bijective_fundamentalGroup_map_of_homotopyEquiv f z).injective
  · exact Function.injective_of_subsingleton _

end TopologyByExample.WedgeAt
