/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComponentHomology
public import TopologyByExample.Theorems.DendriteComponents
public import TopologyByExample.Theorems.DispersionHomotopy
public import TopologyByExample.Theorems.TinyBundle010

/-!
# Homotopy and homology in subspaces of biconnected spaces

Every path component of the smaller space is contractible. This controls
the homotopy groups and singular homology even for disconnected subspaces
and without separation assumptions.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Topology

namespace TopologyByExample.Subspaces

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [BiconnectedSpace X]
  {f : Y → X}

/-- A preconnected subspace of a biconnected space is biconnected. -/
theorem biconnected_of_preconnected [PreconnectedSpace Y] (hf : IsEmbedding f) :
    BiconnectedSpace Y :=
  (Homeomorph.biconnectedSpace_iff hf.toHomeomorph).mpr
    (biconnectedSpace_of_isPreconnected (isPreconnected_range hf.continuous))

/-- Each path component of any subspace of a biconnected space contracts. -/
theorem contractible_pathComponent_of_biconnected (hf : IsEmbedding f) (y : Y) :
    ContractibleSpace (pathComponent y) := by
  have : PathConnectedSpace (pathComponent y) :=
    isPathConnected_iff_pathConnectedSpace.mp isPathConnected_pathComponent
  have := biconnected_of_preconnected
    (hf.comp (IsEmbedding.subtypeVal (p := fun z ↦ z ∈ pathComponent y)))
  exact BiconnectedSpace.contractible

/-- All positive homotopy groups vanish, since a based cube of positive
dimension takes values in one path component. -/
theorem homotopy_of_biconnected (hf : IsEmbedding f) (y : Y) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n Y y) := by
  have := contractible_pathComponent_of_biconnected hf y
  exact LocalHomotopy.subsingleton_homotopyGroup_of_weak_pathComponent
    LocalHomotopy.weakContractible_of_contractible n hn

/-- In particular, the fundamental group of a subspace at each basepoint is trivial. -/
theorem fundamentalGroup_of_biconnected (hf : IsEmbedding f) (y : Y) :
    Subsingleton (FundamentalGroup Y y) := by
  have := homotopy_of_biconnected hf y 1 one_pos
  exact (HomotopyGroup.pi1EquivFundamentalGroup (x := y)).symm.injective.subsingleton

/-- The homotopy and homology consequences for the same subspace. -/
theorem homotopyProperties_of_biconnected (hf : IsEmbedding f) :
    AbelianFundamentalGroupSpace Y ∧ FiniteFundamentalGroupSpace Y ∧
      FinitelyGeneratedFundamentalGroupSpace Y ∧ TorsionFreeFundamentalGroupSpace Y ∧
      AsphericalSpace Y ∧ LocalHomotopy.SemiSimple Y ∧ TrivialFirstHomologySpace Y ∧
      TorsionFreeHomologySpace Y := by
  have h := fundamentalGroup_of_biconnected hf
  have hfin : FiniteFundamentalGroupSpace Y := ⟨fun y ↦ by have := h y; infer_instance⟩
  have ht : TorsionFreeFundamentalGroupSpace Y := ⟨fun y _ _ _ _ ↦ (h y).elim _ _⟩
  have ha : AsphericalSpace Y := ⟨fun y n hn ↦ homotopy_of_biconnected hf y n (by omega)⟩
  exact ⟨⟨fun y _ _ ↦ (h y).elim _ _⟩, hfin, ⟨fun y ↦ by have := h y; infer_instance⟩,
    ht, ha, LocalHomotopy.semiSimple_of_finite_torsionFree,
    ComponentHomology.trivialFirst, ComponentHomology.torsionFree⟩

end TopologyByExample.Subspaces
