/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.WeakProductDeformation
public import TopologyByExample.Theorems.LocalHomotopy
public import TopologyByExample.Theorems.ArtinianHomotopy
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# Semilocal obstructions and vanishing homotopy groups

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.WeakProduct

namespace Switch

open LocalHomotopy

section
variable {I G : Type} [One G] {L : Set I} [TopologicalSpace G] [Infinite I]

theorem components_not_open : ¬ OpenComponents (Mixed G L) := by
  intro h
  have ho := components_iff.mp h (centre G L)
  exact no_connected_neighbourhood (ho.mem_nhds mem_connectedComponent)
    isPreconnected_connectedComponent

theorem not_semi_contractible : ¬ SemiContractible (Mixed G L) := by
  intro h
  obtain ⟨U, hu, z, ⟨H⟩⟩ := h (centre G L)
  have hs : U ⊆ connectedComponent z := by
    intro y hy
    have hp : Joined y z := ⟨H.evalAt ⟨y, hy⟩⟩
    exact pathComponent_subset_component z hp.symm
  exact no_connected_neighbourhood (mem_of_superset hu hs) isPreconnected_connectedComponent

end

variable {I G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G] {L : Set I}
variable [ContractibleSpace G]

theorem weak_path_components (x : Mixed G L) : WeakContractible (pathComponent x) := by
  have := path_component_contractible x
  exact weakContractible_of_contractible

theorem trivial_homotopy (x : Mixed G L) (n : ℕ) (hn : 0 < n) :
    Subsingleton (HomotopyGroup.Pi n (Mixed G L) x) :=
  subsingleton_homotopyGroup_of_weak_pathComponent (weak_path_components x) n hn

theorem finite_fundamental : FiniteFundamentalGroupSpace (Mixed G L) :=
  finiteFundamentalGroup_of_weak_components weak_path_components

theorem torsion_free : TorsionFreeFundamentalGroupSpace (Mixed G L) :=
  torsionFreeFundamentalGroup_of_weak_components weak_path_components

theorem aspherical : AsphericalSpace (Mixed G L) :=
  aspherical_of_weak_components weak_path_components

theorem semisimply_connected : SemiSimple (Mixed G L) := by
  intro x
  refine ⟨univ, univ_mem, fun p _ ↦ ?_⟩
  have := component_contractible x
  have hr : range p ⊆ connectedComponent x :=
    (isPreconnected_range p.continuous).subset_connectedComponent ⟨0, p.source⟩
  let q := liftLoop p mem_connectedComponent (fun t ↦ hr (mem_range_self t))
  exact loop_map q p ⟨Subtype.val, continuous_subtypeVal⟩ rfl
    (SimplyConnectedSpace.paths_homotopic _ _) (fun _ ↦ rfl)

end Switch

end TopologyByExample.WeakProduct
