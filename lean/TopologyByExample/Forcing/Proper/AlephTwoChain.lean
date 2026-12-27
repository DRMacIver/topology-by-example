/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.Aleph2CC
public import TopologyByExample.Forcing.Proper.AlephOne

/-!
# Cardinals after proper forcing with the `ℵ₂`-chain condition

A proper poset with the `ℵ₂`-chain condition preserves every `ℵₙ` and `ℵ_ω`.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- A proper poset with the `ℵ₂`-chain condition preserves every `ℵₙ`. -/
theorem proper_and_aleph2CC_preserves_alephNat (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) (n : ℕ) :
    alephNatIn (M.extend poset hG).carrier n = alephNatIn M.carrier n :=
  aleph2CC_preserves_alephNat M poset hcc hG (proper_preserves_aleph1 M poset hProp hG) n

/-- A proper poset with the `ℵ₂`-chain condition preserves `ℵ_ω`. -/
theorem proper_and_aleph2CC_preserves_alephOmega (M : CTM.{u}) (poset : ForcingPoset M.carrier)
    (hProp : IsProperIn M.carrier poset) (hcc : HasAleph2CC M.carrier poset)
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    alephOmegaIn (M.extend poset hG).carrier = alephOmegaIn M.carrier :=
  aleph2CC_preserves_alephOmega M poset hcc hG (proper_preserves_aleph1 M poset hProp hG)

end TopologyByExample.Forcing
