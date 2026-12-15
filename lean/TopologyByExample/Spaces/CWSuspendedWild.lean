/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWSuspendedPlane
public import TopologyByExample.Spaces.CWWildAttach
public import TopologyByExample.Spaces.CWCompactLandmarks

/-!
# A suspended projective plane with infinitely many orbits

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public noncomputable section
open Set Topology
open scoped unitInterval
namespace TopologyByExample
open CWManifolds CWComplexes CWSuspension
namespace Wild

open GraphStick

attribute [local instance] RealProjectivePlane.compactSpace RealProjectivePlane.t2Space
  RealProjectivePlane.nontrivial SuspendedPlane.simply SuspendedPlane.cwComplexSpace

local instance : PathConnectedSpace RealProjectivePlane :=
  realProjectivePlane_rationallyAcyclic.pathConnected

local instance : Nontrivial SuspendedPlane := by
  let a := Classical.arbitrary RealProjectivePlane
  exact ⟨q (a,0),q (a,1), fun h ↦ (show (0 : I) ≠ 1 from zero_ne_one)
    (congrArg (CWSuspension.ht (X := RealProjectivePlane)) h)⟩

private theorem punctured (z : SuspendedPlane) : IsPreconnected ({z}ᶜ : Set SuspendedPlane) := by
  obtain ⟨⟨x,t⟩,rfl⟩ := onto z
  by_cases h : t = 0 ∨ t = 1
  · have he : ({q (x,t)}ᶜ : Set SuspendedPlane) = away t := by
      ext z
      obtain ⟨⟨y,s⟩,rfl⟩ := onto z
      change q (y,s) ≠ q (x,t) ↔ s ≠ t
      simp only [ne_eq, eq_iff]
      grind
    rw [he]
    have : ContractibleSpace (away (X := RealProjectivePlane) t) := by
      rcases h with rfl | rfl
      · exact upper_contractible
      · exact lower_contractible
    exact isPreconnected_iff_preconnectedSpace.mpr inferInstance
  have he : q ⁻¹' ({q (x,t)}ᶜ : Set SuspendedPlane) = {(x,t)}ᶜ := by
    ext ⟨y,s⟩
    simp only [mem_preimage, mem_compl_iff, mem_singleton_iff, eq_iff, Prod.mk.injEq]
    grind
  rw [← image_preimage_eq ({q (x,t)}ᶜ : Set SuspendedPlane) onto, he]
  have : ContractibleSpace I := (convex_Icc (0 : ℝ) 1).contractibleSpace
    (nonempty_Icc.mpr zero_le_one)
  exact (prod_compl_singleton_isPreconnected x t).image _ continuous_q.continuousOn

/-- Attach the oscillating cylinder at a vertex of the suspended projective plane. -/
abbrev WSuspendedPlane := Attach (point SuspendedPlane)

namespace WSuspendedPlane

theorem nonempty : Nonempty WSuspendedPlane := inferInstance
theorem compact : CompactSpace WSuspendedPlane := attach_compact
theorem cw : CWComplexSpace WSuspendedPlane := attach_cw
theorem orbits : ¬FinitelyManyOrbitsSpace WSuspendedPlane := attach_infinite punctured

theorem simply : SimplyConnectedSpace WSuspendedPlane := by
  rw [(attachEquiv _).simplyConnectedSpace_iff]
  exact SuspendedPlane.simply

theorem torsion : ¬TorsionFreeHomologySpace WSuspendedPlane := by
  rw [torsionFreeHomologySpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SuspendedPlane.torsion

theorem rational : RationallyAcyclicSpace WSuspendedPlane := by
  rw [rationallyAcyclicSpace_iff_of_homotopyEquiv (attachEquiv _)]
  exact SuspendedPlane.rational

end WSuspendedPlane
end Wild
end TopologyByExample
