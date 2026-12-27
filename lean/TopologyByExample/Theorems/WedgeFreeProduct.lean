/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.VanKampen.Union
public import TopologyByExample.Theorems.FreeProductFundamentalGroup
public import TopologyByExample.Theorems.WedgeHomology
import TopologyByExample.Theorems.FundamentalGroupMaps

/-!
# The free product formula for a wedge

Enlarge either summand of a wedge by an open neighbourhood in the
other summand contracting to the common point relative to that point.
The two resulting open sets retract by deformation to the two original
summands and meet in a contractible space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set
open scoped Monoid.Coprod

namespace TopologyByExample.WedgeAt

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] [T1Space X] [T1Space Y]
    [PathConnectedSpace X] [PathConnectedSpace Y] {x : X} {y : Y} {A : Set X} {B : Set Y}
    (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B))

include hA hB hx hy cA cB

attribute [local instance] pathConnectedSpace_of_summands

/-- The fundamental group of the wedge is the free product of those of the summands. -/
theorem fundamentalGroup (w : WedgeAt X Y x y) :
    Nonempty (FundamentalGroup (WedgeAt X Y x y) w ≃*
      (FundamentalGroup X x ∗ FundamentalGroup Y y)) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hu : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hv : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have : ContractibleSpace (U ∩ V : Set (WedgeAt X Y x y)) :=
    region_inter (x := x) (y := y) (A := A) (B := B) ▸ regionContractible hx hy cA cB
  have hi : IsSimplyConnected (U ∩ V) := SimplyConnectedSpace.ofContractible _
  let e : ContinuousMap.HomotopyEquiv X U := (regionHomotopyEquivLeft (x := x) hy cB).symm
  let f : ContinuousMap.HomotopyEquiv Y V :=
    (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA)).symm
  have := pathConnectedSpace_of_homotopyEquiv e.symm
  have := pathConnectedSpace_of_homotopyEquiv f.symm
  obtain ⟨g⟩ := VanKampen.fundamentalGroup hu hv (region_cover hx hy) hi w (e x) (f y)
  let l := MulEquiv.ofBijective _ (bijective_fundamentalGroup_map_of_homotopyEquiv e x)
  let r := MulEquiv.ofBijective _ (bijective_fundamentalGroup_map_of_homotopyEquiv f y)
  exact ⟨g.trans (l.coprodCongr r).symm⟩

/-- Simple connectivity of a wedge at points with pointed contractions. -/
theorem simplyConnected_iff_of_contractions :
    SimplyConnectedSpace (WedgeAt X Y x y) ↔ SimplyConnectedSpace X ∧ SimplyConnectedSpace Y :=
  FreeProductGroup.simply (fundamentalGroup hA hB hx hy cA cB (inl x)).some

/-- Abelian fundamental groups on a wedge at points with pointed contractions. -/
theorem abelianFundamentalGroup_iff_of_contractions :
    AbelianFundamentalGroupSpace (WedgeAt X Y x y) ↔
      SimplyConnectedSpace X ∧ AbelianFundamentalGroupSpace Y ∨
      SimplyConnectedSpace Y ∧ AbelianFundamentalGroupSpace X :=
  FreeProductGroup.abelian (fundamentalGroup hA hB hx hy cA cB (inl x)).some

/-- Finite fundamental groups on a wedge at points with pointed contractions. -/
theorem finiteFundamentalGroup_iff_of_contractions :
    FiniteFundamentalGroupSpace (WedgeAt X Y x y) ↔
      SimplyConnectedSpace X ∧ FiniteFundamentalGroupSpace Y ∨
      SimplyConnectedSpace Y ∧ FiniteFundamentalGroupSpace X :=
  FreeProductGroup.finite (fundamentalGroup hA hB hx hy cA cB (inl x)).some

/-- Torsion-free fundamental groups on a wedge at points with pointed contractions. -/
theorem torsionFreeFundamentalGroup_iff_of_contractions :
    TorsionFreeFundamentalGroupSpace (WedgeAt X Y x y) ↔
      TorsionFreeFundamentalGroupSpace X ∧ TorsionFreeFundamentalGroupSpace Y :=
  FreeProductGroup.torsionFree (fundamentalGroup hA hB hx hy cA cB (inl x)).some

end TopologyByExample.WedgeAt
