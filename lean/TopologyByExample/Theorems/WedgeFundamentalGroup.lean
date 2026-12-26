/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WedgeHomology
public import TopologyByExample.Theorems.FundamentalGroupMaps
import all TopologyByExample.Theorems.ContractibleAttachmentPiOne

/-!
# The fundamental group of a wedge with a simply connected summand

Enlarge each summand by an open neighbourhood of the joining point in the
other summand. If each neighbourhood contracts relative to the joining
point, the two open sets have contractible intersection. When the left
summand is simply connected, inclusion of the right summand therefore
induces an isomorphism at every basepoint, even on separate components.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.WedgeAt

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

variable [T1Space X] [T1Space Y] [SimplyConnectedSpace X]
  {x : X} {y : Y} {A : Set X} {B : Set Y}

/-- Attaching a simply connected summand at points with open neighbourhoods
contracting to those points preserves the fundamental group. The isomorphism
is induced by inclusion of the other summand. -/
theorem bijective_fundamentalGroup_map_inr
    (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B))
    (w : Y) :
    Bijective (FundamentalGroup.map (⟨inr, continuous_inr⟩ : C(Y, WedgeAt X Y x y)) w) := by
  let U := wedgeRegion x y univ B
  let V := wedgeRegion x y A univ
  have hU : IsOpen U := isOpen_univ.inter (hB.preimage continuous_retractRight)
  have hV : IsOpen V := (hA.preimage continuous_retractLeft).inter isOpen_univ
  have hcov : V ∪ U = univ := (union_comm _ _).trans (region_cover hx hy)
  have : ContractibleSpace (V ∩ U : Set (WedgeAt X Y x y)) := by
    rw [inter_comm, region_inter]
    exact regionContractible hx hy cA cB
  have : SimplyConnectedSpace U :=
    (regionHomotopyEquivLeft (x := x) hy cB).simplyConnectedSpace_iff.mpr inferInstance
  let e : ContinuousMap.HomotopyEquiv Y V :=
    (regionSwap.toHomotopyEquiv.trans (regionHomotopyEquivLeft (x := y) hx cA)).symm
  let i : C(V, WedgeAt X Y x y) := ⟨Subtype.val, continuous_subtypeVal⟩
  have h : (⟨inr, continuous_inr⟩ : C(Y, WedgeAt X Y x y)) = i.comp e.toFun :=
    ContinuousMap.ext fun t ↦ (swap_inl t).symm
  rw [h, fundamentalGroup_map_comp]
  have hi : Bijective (FundamentalGroup.map i (e w)) :=
    (ContractibleAttachmentPiOne.equiv hV hU hcov (e w)).bijective
  exact hi.comp (bijective_fundamentalGroup_map_of_homotopyEquiv e w)

/-- The fundamental group isomorphism induced by the right inclusion. -/
def fundamentalGroupEquivInr
    (hA : IsOpen A) (hB : IsOpen B) (hx : x ∈ A) (hy : y ∈ B)
    (cA : PointedContraction (⟨x, hx⟩ : A)) (cB : PointedContraction (⟨y, hy⟩ : B))
    (w : Y) : FundamentalGroup Y w ≃* FundamentalGroup (WedgeAt X Y x y) (inr w) :=
  MulEquiv.ofBijective _ (bijective_fundamentalGroup_map_inr hA hB hx hy cA cB w)

end TopologyByExample.WedgeAt
