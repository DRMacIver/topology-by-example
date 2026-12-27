/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.NiceNames
public import TopologyByExample.Forcing.Preservation.ProductCCC
public import TopologyByExample.Forcing.Souslin.Poset
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# Posets which preserve Souslin trees

A Souslin tree with the reverse order is a ccc poset. If its product with a poset `P` is ccc, then
the tree remains a Souslin tree in the extensions by `P`
(`prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree`). In particular this holds if `P` has
property (K) (`HasPropertyKIn.preserves_binarySouslinTree`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- If the product of a poset with the poset of a Souslin tree `T` is ccc, then `T` remains a
Souslin tree in the extensions. -/
theorem prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree (M : CTM.{u})
    (poset : ForcingPoset M.carrier) {T : ZFSet.{u}} (hTM : T ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier T)
    (hProdCCC : HasCCC M.carrier (prodPoset poset (souslinTreePoset T hTM hST)))
    {G : Set ZFSet.{u}} (hG : IsGeneric poset G) :
    IsBinarySouslinTreeIn (M.extend poset hG).carrier T := by
  have hc := hasCCC_of_prod hProdCCC
  exact isBinarySouslinTreeIn_of_hasCCC (N := (M.extend poset hG).carrier) _
    (ccc_aleph1In_eq M poset hc hG) hTM hST (lift_hasCCC_of_prod hc hProdCCC hG)

/-- A poset with property (K) preserves Souslin trees. -/
theorem HasPropertyKIn.preserves_binarySouslinTree (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasPropertyKIn M.carrier P) {T : ZFSet.{u}} (hT : T ∈ M.carrier)
    (hST : IsBinarySouslinTreeIn M.carrier T) {G : Set ZFSet.{u}} (hG : IsGeneric P G) :
    IsBinarySouslinTreeIn (M.extend P hG).carrier T :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M P hT hST
    (hP.prod_hasCCC (souslinTreePoset_hasCCC T hT hST)) hG

end TopologyByExample.Forcing
