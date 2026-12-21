/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.LeafBundle003
import TopologyByExample.Spaces.CWManifoldBase

/-!
# The fundamental group of infinite real projective space

The antipodal covering has contractible total space. Lifting loops
identifies the fundamental group at any basepoint with the group of signs.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

namespace TopologyByExample.InfiniteRealProjectiveSpace

/-- The two possible endpoints of a lifted loop correspond to the two
elements of the cyclic group of order two. -/
theorem fundamentalGroup (x : InfiniteRealProjectiveSpace) :
    Nonempty (FundamentalGroup InfiniteRealProjectiveSpace x ≃* Multiplicative (ZMod 2)) := by
  have : SimplyConnectedSpace InfiniteSphere := SimplyConnectedSpace.ofContractible _
  obtain ⟨v, hv⟩ := isQuotientCoveringMap_mk.surjective x
  exact ⟨(isQuotientCoveringMap_mk.fundamentalGroupEquiv (x := x) ⟨v, hv⟩).trans
    MulOpposite.opMulEquiv.symm⟩

local instance : PathConnectedSpace InfiniteRealProjectiveSpace :=
  isQuotientCoveringMap_mk.surjective.pathConnectedSpace isQuotientCoveringMap_mk.continuous

/-- Every fundamental group is finite. -/
theorem finiteFundamentalGroup : FiniteFundamentalGroupSpace InfiniteRealProjectiveSpace :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.1

/-- Every fundamental group is abelian. -/
theorem abelianFundamentalGroup : AbelianFundamentalGroupSpace InfiniteRealProjectiveSpace :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.1

/-- A loop lifting to a path between antipodes represents a class of order two. -/
theorem not_torsionFreeFundamentalGroup :
    ¬ TorsionFreeFundamentalGroupSpace InfiniteRealProjectiveSpace :=
  (CWManifolds.pi1_zmod2_properties fundamentalGroup).2.2.2.2.1

end TopologyByExample.InfiniteRealProjectiveSpace
