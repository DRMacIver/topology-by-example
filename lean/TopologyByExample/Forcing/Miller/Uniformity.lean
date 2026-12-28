/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CantorSpace.Basic
public import TopologyByExample.Forcing.CantorSpace.Category
public import TopologyByExample.Forcing.CantorSpace.CountableForcing
public import TopologyByExample.Forcing.Miller.Spec
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.SouslinFree.Countable.Meagre
import TopologyByExample.Forcing.SouslinFree.Countable.MillerStep

/-!
# The uniformity of the meagre ideal in the Miller model

Miller forcing preserves the property that the reals of a smaller model are not meagre in a form
which is kept by countable support iterations. So `non(ℳ) = ℵ₁` in the Miller model.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel ProperIteration RowHitting

/-- In the Miller model the uniformity of the meagre ideal is `ℵ₁`: the reals of the ground model
form a nonmeagre set. -/
theorem miller_meagreUniformityEqAleph1In (M : CTM.{u}) (hCH : CHIn M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (millerIterPoset M) G) :
    MeagreUniformityEqAleph1In (M.extend (millerIterPoset M) hG).carrier :=
  csIter_meagreUniformityEqAleph1In hCH isLimitOrdinal_aleph2In.2.2
    (supplies_miller.mono fun _ _ h ↦ h ▸ rowPreserving_miller).stage (ZFSet.mem_insert _ _) hG

end TopologyByExample.Forcing
