/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
public import Mathlib.Geometry.Manifold.Instances.Sphere
public import Mathlib.Topology.Covering.Basic
import TopologyByExample.Theorems.CompactGroup.Dimensions
import TopologyByExample.Theorems.CompactGroup.Faithful
import TopologyByExample.Theorems.CompactGroup.KernelCharacter
import TopologyByExample.Theorems.SevenSphere.Lie
import TopologyByExample.Theorems.CompactGroup.Split

/-!
# The circle times a seven-manifold with compact simply connected cover

If the product admitted a compatible group structure, the first projection
would give a character with a section. The kernel has dimension seven by
local comparison, yet has no nontrivial complex characters.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

open Function Topology Module
open scoped Matrix.Norms.Frobenius

namespace TopologyByExample.CompactGroup

open MaltsevCompact.Lie

local notation "E₁" => EuclideanSpace ℝ (Fin 1)
local notation "E₇" => EuclideanSpace ℝ (Fin 7)

private theorem kernel_finrank {K X : Type} [TopologicalSpace K] [Group K] [CompactSpace K]
    [TopologicalSpace X] [ChartedSpace E₇ X] {ι : Type} [Fintype ι] [DecidableEq ι]
    (R : Model K ι) (e : Circle × K ≃ₜ Circle × X) : finrank ℝ R.group.alg = 7 := by
  let x := e (1, 1)
  let c := e.toOpenPartialHomeomorph.trans ((chartAt E₁ x.1).prod (chartAt E₇ x.2))
  have hc : (1, 1) ∈ c.source := ⟨Set.mem_univ _, mem_chart_source E₁ x.1,
    mem_chart_source E₇ x.2⟩
  have h := R.finrank_eq_of_prod_chart _ (mem_chart_source E₁ (1 : Circle)) c hc
  rw [finrank_prod, finrank_euclideanSpace_fin, finrank_euclideanSpace_fin] at h
  exact Nat.add_left_cancel h

/-- The circle times a Hausdorff space with compact simply connected
seven-manifold cover cannot be a topological group if the product has
finite covering dimension. -/
public theorem not_group_circle_of_seven_cover {X Y : Type}
    [TopologicalSpace X] [T2Space X] [TopologicalSpace Y] [CompactSpace Y]
    [SimplyConnectedSpace Y] [ChartedSpace E₇ Y] [FiniteDimensionalSpace (Circle × X)]
    {q : Y → X} (hq : IsCoveringMap q) (hs : Surjective q) :
    ¬AdmitsTopologicalGroupStructure (Circle × X) := by
  have : LocallyPathConnectedSpace Y := ChartedSpace.locallyPathConnectedSpace E₇ Y
  let _ : ChartedSpace E₇ X := hq.isLocalHomeomorph.chartedSpace hs
  have : CompactSpace X := hs.compactSpace hq.continuous
  have : ConnectedSpace X := hs.connectedSpace hq.continuous
  have : LocallyConnectedSpace X := ChartedSpace.locallyConnectedSpace E₇ X
  have : LocallyConnectedSpace Circle := ChartedSpace.locallyConnectedSpace E₁ Circle
  rintro ⟨_, _⟩
  let e := Homeomorph.refl (Circle × X)
  obtain ⟨χ, b, E, hχ, -, hE⟩ := circle_split_of_prod e
  have hr : Surjective (fun g ↦ (E g).2) := fun k ↦ ⟨k.val, congrArg Prod.snd (hE k)⟩
  have : CompactSpace χ.ker := hr.compactSpace E.continuous.snd
  have : ConnectedSpace χ.ker := hr.connectedSpace E.continuous.snd
  obtain ⟨ι, _, _, ⟨R⟩⟩ := faithful_model (G := Circle × X)
  let S : Model χ.ker ι :=
    ⟨R.ρ.comp χ.ker.subtype, R.cont.comp continuous_subtypeVal,
      R.inj.comp Subtype.val_injective, fun k ↦ R.unitary k.val⟩
  exact S.finrank_ne_seven (kernel_character_trivial hq hs e b hχ E hE)
    (kernel_finrank S E.symm)

end TopologyByExample.CompactGroup
