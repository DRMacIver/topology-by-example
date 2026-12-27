/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GateRigid.Align

/-!
# Path connectivity of the thickened parameter space

At fixed parameter each fibre coordinate admits small paths to its
central value. Only finitely many such choices need control. After
adjusting these coordinates, the interpolation of parameters stays
in the prescribed neighbourhood for all nearby starting points.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.GateRigid

/-- The thickened parameter space is path connected. -/
theorem pathConnectedSpace : PathConnectedSpace B := by
  refine ⟨inferInstance, fun b b' ↦ ?_⟩
  have hb : b ∈ block univ ∅ (fun _ ↦ univ) := ⟨mem_univ _, fun _ h ↦ h.elim⟩
  exact (joined_block (b' := b') hb (fun _ ↦ mem_univ _) (fun _ h ↦ h.elim)).joined

/-- The thickened parameter space has a basis of path connected neighbourhoods. -/
theorem locallyPathConnectedSpace : LocallyPathConnectedSpace B := by
  refine locallyPathConnectedSpace_iff_pathComponentIn_mem_nhds.mpr fun b U ho hb ↦ ?_
  obtain ⟨V, J, D, hv, hJ, hd, hs⟩ := block_of_mem (ho.mem_nhds hb)
  have h : ∀ᶠ b' in 𝓝 b, ∀ j ∈ J, JoinedIn (D j ∩ fibre j (projection b'))
      (coordinate j b') (coordinate j b) := by
    refine (eventually_all_finite hJ).mpr fun j _ ↦ ?_
    filter_upwards [((coordinate j).continuous.tendsto b).eventually (near_fibre (hd j))]
      with b' h'
    exact h' _ _ (b'.property j)
  filter_upwards [h, (projection.continuous.tendsto b).eventually (near_interpolate hv)]
    with b' hj hh
  have hc : b ∈ block V J D := ⟨mem_of_mem_nhds hv, fun j _ ↦ mem_of_mem_nhds (hd j)⟩
  exact (joined_block hc hh hj).mono hs

end TopologyByExample.GateRigid
