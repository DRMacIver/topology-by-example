/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Whitehead
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Action
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Universal
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.PathLocal
public import TopologyByExample.OpenProblems.Solutions.AsphericalCW.Descent
public import TopologyByExample.Spaces.CWManifoldLandmarks

/-!
# Torsion in deck groups of contractible covers

A nontrivial finite cyclic subgroup of the deck group would give a finite family
of equivariant labels, at least one locally constant near each point.
The cochain obstruction for a contractible space rules this out. Apply
this to the path-class covering of an aspherical compact CW complex.

This file was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

@[expose] public noncomputable section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.AsphericalCW

variable {X : Type*} [TopologicalSpace X] [CompactSpace X]

/-- A group acting freely by deck transformations on a contractible covering of
a locally path-connected compact space has no nontrivial elements of finite order. -/
theorem free_action_torsionFree [LocallyPathConnectedSpace X]
    {E G : Type*} [TopologicalSpace E] [ContractibleSpace E] [Group G] [MulAction G E]
    [IsCancelSMul G E] [ContinuousConstSMul G E] {q : E → X} (hq : IsCoveringMap q)
    (h : ∀ (k : G) (e : E), q (k • e) = q e)
    (g : G) (n : ℕ) (hn : n ≠ 0) (hg : g ^ n = 1) : g = 1 := by
  classical
  by_contra hne
  have hpos := Nat.pos_of_dvd_of_pos (orderOf_dvd_of_pow_eq_one hg) (Nat.pos_of_ne_zero hn)
  have hgt : 1 < orderOf g :=
    lt_of_le_of_ne hpos (fun he ↦ hne (orderOf_eq_one_iff.mp he.symm))
  refine with_cyclic_action h g hgt ?_
  intro p _ _ _ _ hp hov
  obtain ⟨ι, hι, c, he, hl⟩ := exists_colors hq hov
  let := Fintype.ofFinite ι
  refine Cyclic.no_colors hp (Finset.univ.toList.map c) ?_ ?_
  · intro d hd
    obtain ⟨i, _, rfl⟩ := List.mem_map.mp hd
    exact he i
  · intro e
    obtain ⟨i, hi⟩ := hl e
    exact ⟨c i, List.mem_map.mpr ⟨i, by simp, rfl⟩, hi⟩

/-- At each base point of an aspherical compact CW complex the path-class covering
is contractible. -/
theorem contractible_pathCover [CWComplexSpace X] [AsphericalSpace X] (x : X) :
    ContractibleSpace (PathCover x) := by
  have : LocallyPathConnectedSpace X := CWComplexes.cw_locallyPathConnected
  have hc := PathCover.covering (cw_semilocal X) x
  have := PathCover.simplyConnected_of_covering hc
  have := CWManifolds.aspherical_of_isCoveringMap_aspherical hc
  exact contractible_cover hc

/-- The fundamental group of an aspherical compact CW complex is torsion-free. -/
theorem torsionFree [CWComplexSpace X] [AsphericalSpace X] :
    TorsionFreeFundamentalGroupSpace X := by
  have : LocallyPathConnectedSpace X := CWComplexes.cw_locallyPathConnected
  refine ⟨fun x ↦ ?_⟩
  have := contractible_pathCover x
  exact free_action_torsionFree (PathCover.covering (cw_semilocal X) x) PathCover.proj_smul

end TopologyByExample.AsphericalCW
