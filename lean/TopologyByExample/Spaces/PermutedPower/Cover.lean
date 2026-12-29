/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PermutedPower.Action
public import TopologyByExample.Spaces.PermutedPower.Base
public import TopologyByExample.Theorems.FlatBundle.Tower
import all TopologyByExample.Theorems.CWTorus
import TopologyByExample.Crosswalk.AssertDecl

/-!
# The universal covering of the permuted power bundle

The coordinatewise covering of the fibre combines with the base
covering through the semidirect product action. The resulting covering
space is Euclidean.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.TriangleGroups.PermutedPower

open Letters (Gamma)

local notation "U" => PairedPlanes.Cover
local notation "M" => PairedPlanes.Space

open SemidirectProduct

/-- The covering projection onto the total space. -/
def project (z : Universal) : Space := bundle (z.1, PairedPlanes.project ∘ z.2)

theorem covering : IsQuotientCoveringMap project G := by
  refine FlatBundle.extensionCover PairedPlanes.covering
    (CWComplexes.pi_cover PairedPlanes.covering 17)
    inl (rightHom (φ := φ)) rightHom_surjective range_inl_eq_ker_rightHom ?_ ?_
  · intro g z
    exact Prod.ext rfl (funext fun i ↦ PairedPlanes.covering.map_smul (g.left i))
  intro a z
  rw [action_apply, right_inl, left_inl, map_one, inv_one, one_smul]
  rfl

/-- The seventy-two real coordinates on the universal covering space. -/
def coordinates : Universal ≃ₜ (Fin 72 → ℝ) :=
  let f : (Fin 17 → U) ≃ₜ (Fin 68 → ℝ) :=
    (Homeomorph.piCongrRight fun _ ↦ PairedPlanes.coordinates).trans
      (Homeomorph.piCurry.symm.trans
        (Homeomorph.piCongrLeft (Y := fun _ ↦ ℝ) finProdFinEquiv))
  (PairedPlanes.coordinates.prodCongr f).trans (Fin.appendHomeomorph 4 68)

theorem contractible : ContractibleSpace Universal := coordinates.contractibleSpace

theorem locallyPathConnected : LocallyPathConnectedSpace Universal :=
  coordinates.symm.locallyPathConnectedSpace

/-- The covering space is contractible and homeomorphic to real
seventy-two-space. -/
theorem universal : IsQuotientCoveringMap project G ∧ ContractibleSpace Universal ∧
    Nonempty (Universal ≃ₜ (Fin 72 → ℝ)) := ⟨covering, contractible, ⟨coordinates⟩⟩

theorem pathConnected : PathConnectedSpace Space := by
  have := contractible
  exact covering.surjective.pathConnectedSpace covering.continuous

theorem nonempty : Nonempty Space := pathConnected.nonempty

theorem connected : ConnectedSpace Space := by
  have := pathConnected
  infer_instance

theorem preconnected : PreconnectedSpace Space := connected.toPreconnectedSpace

theorem aspherical : AsphericalSpace Space :=
  LabelCover.aspherical_of_cover covering contractible

/-- The fundamental group at any point is the semidirect product. -/
def fundamentalGroup (x : Space) : G ≃* FundamentalGroup Space x :=
  (LabelCover.group_of_cover covering contractible x).some

assert_standard_axioms universal
assert_standard_axioms aspherical

end TopologyByExample.TriangleGroups.PermutedPower
