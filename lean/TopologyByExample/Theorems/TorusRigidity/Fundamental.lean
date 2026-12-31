/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TorusRigidity.Conjugates
public import TopologyByExample.Theorems.TorusRigidity.Centre
public import TopologyByExample.Theorems.CWTorsion
import TopologyByExample.Theorems.CWCompactTheorems

/-!
# Fundamental groups under compact transitive actions

The fundamental group of a connected compact CW complex admitting a transitive action
of a compact group has centre of finite index. If the space is aspherical, its
fundamental group is torsion-free and hence abelian.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open Set Function

namespace TopologyByExample.CWComplexes

open TorusRigidity

variable {X : Type*} [TopologicalSpace X] [CWComplexSpace X] [CompactSpace X]
    [PreconnectedSpace X] (G : Type*) [TopologicalSpace G] [Group G] [IsTopologicalGroup G]
    [CompactSpace G] [MulAction G X] [ContinuousSMul G X] [MulAction.IsPretransitive G X]

include G

/-- Under a transitive compact group action on a connected compact CW complex the centre
of the fundamental group has finite index at every point. -/
theorem centre_finite_index_of_compact_transitive (x : X) :
    (Subgroup.center (FundamentalGroup X x)).FiniteIndex := by
  have : Nonempty X := ⟨x⟩
  have : T2Space X := cw_t2
  have := cw_locallyPathConnected (X := X)
  have := cw_connected_nonempty_pathConnected (X := X)
  have := (cw_compact_finitelyGeneratedFundamentalGroup (X := X)).out x
  have hp := PathCover.quotientCover (x := x) cw_compact_semilocallySimple
  apply centre_finite_index
  intro s
  have h := finite_conjugates G hp (MulOpposite.op s)
  apply (h.image MulOpposite.unop).subset
  rintro _ ⟨k, rfl⟩
  exact ⟨_, mem_range_self (MulOpposite.op k⁻¹), by simp [mul_assoc]⟩

/-- For a connected compact aspherical CW complex, a transitive compact group of
symmetries forces the fundamental group to be abelian. -/
theorem abelian_of_compact_transitive [AsphericalSpace X] :
    AbelianFundamentalGroupSpace X := by
  refine ⟨fun x a b ↦ ?_⟩
  have := centre_finite_index_of_compact_transitive G x
  exact commutative_of_centre_finite_index
    ((cw_compact_connected_aspherical_torsionFree (X := X)).out x) a b

end TopologyByExample.CWComplexes
