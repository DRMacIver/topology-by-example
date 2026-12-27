/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.Forcing.Random.ChainCondition

/-!
# Random forcing preserves Souslin trees

Random forcing has property (K), so it preserves the Souslin trees of the ground model.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Random forcing preserves the Souslin trees of the ground model. -/
theorem randomPoset_preserves_binarySouslinTree (M : CTM.{u}) {κ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) (hωκ : ZFSet.omega.{u} ⊆ κ)
    {G : Set ZFSet.{u}} (hG : IsGeneric (randomPoset M.carrier κ hκM hωκ) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend (randomPoset M.carrier κ hκM hωκ) hG).carrier T :=
  (randomPoset_hasPropertyK hκM hωκ).preserves_binarySouslinTree M _ hTM hST hG

end TopologyByExample.Forcing
