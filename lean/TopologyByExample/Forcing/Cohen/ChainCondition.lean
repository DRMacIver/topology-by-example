/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cohen.CCC
public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.Forcing.Sentences.Blocks

/-!
# Cohen forcing preserves the countable chain condition and Souslin trees

Cohen forcing has property (K). Hence the posets of the ground model which are ccc remain ccc in the
extension by Cohen reals, and Souslin trees remain Souslin trees.

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

/-- Cohen forcing preserves the countable chain condition of posets of the ground model. -/
theorem cohenPoset_preserves_hasCCC (M : CTM.{u}) {κ : ZFSet.{u}} (hκM : κ ∈ M.carrier)
    {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (Q : ForcingPoset M.carrier) (hQCCC : HasCCC M.carrier Q) :
    HasCCC (M.extend (cohenPoset M.carrier κ hκM) hG).carrier
      (Q.lift (subset_genericExtension _ hG.one_mem)) :=
  lift_hasCCC_of_prod (cohenPoset_hasCCC hκM) ((cohenPoset_hasPropertyK hκM).prod_hasCCC hQCCC) hG

/-- Cohen forcing preserves the Souslin trees of the ground model. -/
theorem cohenPoset_preserves_binarySouslinTree (M : CTM.{u}) {κ T : ZFSet.{u}}
    (hκM : κ ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric (cohenPoset M.carrier κ hκM) G)
    (hTM : T ∈ M.carrier) (hST : IsBinarySouslinTreeIn M.carrier T) :
    IsBinarySouslinTreeIn (M.extend (cohenPoset M.carrier κ hκM) hG).carrier T :=
  (cohenPoset_hasPropertyK hκM).preserves_binarySouslinTree M _ hTM hST hG

end TopologyByExample.Forcing
