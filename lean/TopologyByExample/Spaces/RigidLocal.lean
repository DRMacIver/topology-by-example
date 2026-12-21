/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.RigidBouquetPlane
import all TopologyByExample.Spaces.RigidBouquetPlane
import all TopologyByExample.Theorems.RigidRetraction
import TopologyByExample.Operators.Sum
import Mathlib.Tactic.TypeStar

/-!
# Local connectedness after attaching finite chains

Each node specialises to its attachment point. A closed set meeting the
inverse image of a subset of the base therefore meets the copy of that
subset in the extension. The nodes themselves have least open neighbourhoods.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

namespace RigidRetraction

open Space

variable {X : Type*} [TopologicalSpace X] [Nonempty X] [SeparableSpace X]

private theorem specializes_retract (z : Space X) : z ⤳ includeBase (retract z) := by
  cases z with
  | base _ => exact specializes_refl _
  | node n i => exact node_specializes_base n i

private theorem preconnected_preimage {S : Set X} (h : IsPreconnected S) :
    IsPreconnected (retract ⁻¹' S) := by
  apply isPreconnected_closed_iff.mpr
  rintro A B ha hb hcov ⟨a, has, ha'⟩ ⟨b, hbs, hb'⟩
  obtain ⟨x, hx, hxa, hxb⟩ := isPreconnected_closed_iff.mp h _ _
    (ha.preimage continuous_includeBase) (hb.preimage continuous_includeBase)
    (fun x hx ↦ hcov (show includeBase x ∈ retract ⁻¹' S from hx))
    ⟨retract a, has, (specializes_retract a).mem_closed ha ha'⟩
    ⟨retract b, hbs, (specializes_retract b).mem_closed hb hb'⟩
  exact ⟨includeBase x, hx, hxa, hxb⟩

/-- Connected neighbourhoods lift over the base, and at a node the upward
tail of its chain is a connected open neighbourhood. -/
theorem locallyConnectedSpace [LocallyConnectedSpace X] : LocallyConnectedSpace (Space X) := by
  apply locallyConnectedSpace_iff_connected_subsets.mpr
  intro z U hU
  obtain ⟨W, hWU, hW, hz⟩ := mem_nhds_iff.mp hU
  cases z with
  | base x =>
    obtain ⟨S, hSW, ho, hx, hc⟩ := locallyConnectedSpace_iff_subsets_isOpen_isConnected.mp
      (inferInstance : LocallyConnectedSpace X) x _ (hW.1.mem_nhds hz)
    exact ⟨retract ⁻¹' S, (ho.preimage continuous_retract).mem_nhds hx,
      preconnected_preimage hc.isPreconnected,
      fun a ha ↦ hWU ((specializes_retract a).mem_open hW (hSW ha))⟩
  | node n i =>
    have hi : node n i ∈ (node n : Fin (n + 1) → Space X) '' Ici i :=
      ⟨i, mem_Ici.mpr le_rfl, rfl⟩
    refine ⟨_, (open_tail n i).mem_nhds hi, isPreconnected_closed_iff.mpr ?_,
      fun _ h ↦ hWU ((specializes_node.mpr h).mem_open hW hz)⟩
    rintro A B ha hb _ ⟨a, ha', haA⟩ ⟨b, hb', hbB⟩
    exact ⟨node n i, hi, (specializes_node.mpr ha').mem_closed ha haA,
      (specializes_node.mpr hb').mem_closed hb hbB⟩

end RigidRetraction

/-- The countable bouquet of circles is a quotient of the real line. -/
theorem CountableBouquet.locallyConnectedSpace : LocallyConnectedSpace CountableBouquet :=
  Collapse.isQuotientMap_mk.isCoinducing.locallyConnectedSpace

/-- Both the figure-eight and the projective plane are locally connected. -/
theorem RigidBouquetPlane.locallyConnectedSpace :
    LocallyConnectedSpace RigidBouquetPlane.Space := by
  have := FigureEight.cwComplexSpace
  have := CWComplexes.cw_locallyConnected (X := FigureEight)
  have := RealProjectivePlane.locallyPathConnectedSpace
  have := RigidBouquetPlane.separable
  exact RigidRetraction.locallyConnectedSpace (X := RigidBouquetPlane.Base)

end TopologyByExample
