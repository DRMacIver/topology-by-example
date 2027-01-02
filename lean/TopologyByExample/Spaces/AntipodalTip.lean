/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalRegular
public import TopologyByExample.Spaces.AntipodalMotion
public import TopologyByExample.Theorems.CountableTipDimension
public import TopologyByExample.Theorems.CountableTipPaths
public import TopologyByExample.Theorems.CountableTipOrbits
import all TopologyByExample.Theorems.LocalHomotopy

/-!
# An aspherical space of dimension at most one with torsion in its fundamental group

Adjoin a point with cocountable neighbourhoods to the antipodal quotient of
the punctured sequence space. This reduces the covering dimension without
creating paths to the new point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.AntipodalTip

/-- The antipodal quotient with a cocountable point. -/
abbrev Space := CountableTip.Space AntipodalSequences.Space

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.second_countable
  AntipodalSequences.regular AntipodalSequences.aspherical AntipodalSequences.homogeneous

/-- Singletons are closed in the extension. -/
theorem t1 : T1Space Space := inferInstance

/-- Keeping a cover member containing the new point leaves only countably many points. -/
theorem lindelof : LindelofSpace Space := inferInstance

/-- The projection of the punctured sequence space is normal, so the dimension bound applies. -/
theorem dimension : DimAtMostOneSpace Space := CountableTip.dimension

/-- Both path components have trivial higher homotopy groups. -/
theorem aspherical : AsphericalSpace Space := CountableTip.aspherical

open CountableTip Set in
/-- At an old point take a contractible neighbourhood. Every path from the tip is constant. -/
theorem semiSimple : LocalHomotopy.SemiSimple Space := by
  intro z
  by_cases hz : z ∈ range old
  · obtain ⟨x, rfl⟩ := hz
    obtain ⟨s, hs, hc⟩ := LocalHomotopy.weak_of_local AntipodalSequences.localContractible x
    have : ContractibleSpace (old '' s) :=
      (old_embedding.isEmbedding.homeomorphImage s).contractibleSpace_iff.mp hc
    refine ⟨old '' s, old_embedding.isOpenMap.image_mem_nhds hs, fun p hp ↦ ?_⟩
    let a : old '' s := ⟨old x, mem_image_of_mem _ (mem_of_mem_nhds hs)⟩
    let q : Path a a :=
      { toFun t := ⟨p t, hp t⟩
        continuous_toFun := p.continuous.subtype_mk _
        source' := Subtype.ext p.source
        target' := Subtype.ext p.target }
    exact (SimplyConnectedSpace.paths_homotopic q (Path.refl a)).map
      ⟨Subtype.val, continuous_subtypeVal⟩
  · have ht : z ∈ (range old)ᶜ := hz
    rw [compl_range_old, mem_singleton_iff] at ht
    subst z
    refine ⟨univ, Filter.univ_mem, fun p _ ↦ ?_⟩
    have he : p = Path.refl tip := by
      apply Path.ext
      funext t
      have hj : Joined (p t) tip := by
        simpa using (show Joined (p t) (p 0) from ⟨p.subpath t 0⟩)
      have h : p t ∈ (range old)ᶜ := by
        intro hm
        obtain ⟨x, hx⟩ := (path_mem hj).mp hm
        exact old_ne_tip x hx
      rw [compl_range_old] at h
      exact h
    rw [he]

/-- The original component retains its element of order two. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space :=
  fun _ ↦ AntipodalSequences.not_torsionFreeFundamentalGroup CountableTip.torsionFree

/-- The homeomorphisms fixing the new point act transitively on the old points. -/
theorem orbits : FinitelyManyOrbitsSpace Space := CountableTip.finitelyManyOrbits

end TopologyByExample.AntipodalTip
