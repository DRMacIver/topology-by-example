/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.FiveLetters.Bundle
public import TopologyByExample.Spaces.FiveLetters.PowerCover

/-!
# The universal cover of the surface bundle

Both the octagon and the surface have contractible path covers.
Their product, using one copy of the second cover for each triple,
is a contractible regular cover of the total space. This computes
the fundamental group and gives asphericity.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Function Topology
open scoped unitInterval ContinuousMap

namespace TopologyByExample.FiveLetters

open CWComplexes CWOctagon

theorem power_contractible (ι Y : Type) [TopologicalSpace Y] [ContractibleSpace Y] :
    ContractibleSpace (ι → Y) := by
  obtain ⟨z, ⟨h⟩⟩ := id_nullhomotopic Y
  apply (contractible_iff_id_nullhomotopic _).mpr
  refine ⟨fun _ ↦ z, ⟨⟨⟨fun x i ↦ h (x.1, x.2 i), ?_⟩, ?_, ?_⟩⟩⟩
  · exact continuous_pi fun i ↦ h.continuous.comp
      (continuous_fst.prodMk ((continuous_apply i).comp continuous_snd))
  · intro x
    exact funext fun i ↦ h.apply_zero (x i)
  intro x
  exact funext fun i ↦ h.apply_one (x i)

attribute [local instance] Octagon.cw Octagon.aspherical Surface.cw Surface.aspherical

theorem base_cover : IsQuotientCoveringMap (PathCover.proj (x := base)) BaseGroup := by
  have := cw_locallyPathConnected (X := Octagon)
  exact PathCover.quotientCover cw_compact_semilocallySimple

theorem fibre_cover : IsQuotientCoveringMap fibreProj Kernel := by
  have := cw_locallyPathConnected (X := Surface)
  have hp : IsQuotientCoveringMap
      (PathCover.proj (x := (Bridge.left (Bridge.left ()) : Surface))) SurfaceGroup :=
    PathCover.quotientCover cw_compact_semilocallySimple
  exact FlatBundle.powerCover Triple hp

instance : MulAction Deck (PathCover base × Tower) :=
  FlatBundle.extensionAction compatible

/-- The map from the contractible covering space to the bundle. -/
def universal : PathCover base × Tower → Space :=
  FlatBundle.projectCover BaseGroup fibreProj

theorem universal_cover : IsQuotientCoveringMap universal Deck :=
  FlatBundle.splitExtensionCover compatible base_cover fibre_cover project_equivariant

theorem upstairs : ContractibleSpace (PathCover base × Tower) := by
  have := contractible_pathCover base
  have : ContractibleSpace Plane := contractible_pathCover polePoint
  have := power_contractible Triple Plane
  infer_instance

/-- The orbit of constant paths in all factors. -/
def point : Space := universal (⟨base, .refl base⟩, fun _ ↦ ⟨polePoint, .refl polePoint⟩)

/-- The fundamental group is the split extension by the ten surface groups. -/
def fundamental : Deck ≃* FundamentalGroup Space point := by
  have := upstairs
  let x : PathCover base × Tower := (⟨base, .refl base⟩, fun _ ↦ ⟨polePoint, .refl polePoint⟩)
  exact ((universal_cover.fundamentalGroupEquiv (x := point) ⟨x, rfl⟩).trans
    (MulEquiv.inv' _).symm).symm

theorem path_connected : PathConnectedSpace Space := by
  have := upstairs
  exact universal_cover.surjective.pathConnectedSpace universal_cover.continuous

theorem aspherical : AsphericalSpace Space := by
  have := upstairs
  have := contractible_aspherical (X := PathCover base × Tower)
  exact isCoveringMap_aspherical_of_aspherical universal_cover.isCoveringMap
    universal_cover.surjective

end TopologyByExample.FiveLetters
