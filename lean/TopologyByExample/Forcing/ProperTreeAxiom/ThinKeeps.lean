/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Preservation.SouslinProduct
public import TopologyByExample.Forcing.SouslinExtension.Cardinals
public import TopologyByExample.Forcing.CoherentTree.ProductChain
public import TopologyByExample.Forcing.OpenColouring.PointPoset

/-!
# Posets which are thin in larger models keep Souslin trees

Forcing with a Souslin tree `W` keeps `ω₁` and adds no countable sets of elements of the ground
model. So a poset which is thin in all larger models with these properties has no uncountable
antichain in the extension by `W`. Its product with `W` is ccc, and `W` stays a Souslin tree in the
extensions by the poset.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- A poset which is thin in larger models keeps every Souslin tree. -/
theorem ThinOver.isBinarySouslinTreeIn {N : CTM.{u}} {X W : ZFSet.{u}}
    {Q : ForcingPoset N.carrier} (h : ThinOver X Q) (hX : X ∈ N.carrier) (hW : W ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier W) {H : Set ZFSet.{u}} (hH : IsGeneric Q H) :
    IsBinarySouslinTreeIn (N.extend Q hH).carrier W := by
  refine prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree N Q hW hT
    (prod_hasCCC_of_thinIn (souslinTreePoset_hasCCC W hW hT) fun K hK ↦ ?_) hH
  have hs := subset_genericExtension (souslinTreePoset W hW hT) hK.one_mem
  have := (N.extend _ hK).model
  have hF : finSeqs X ∈ N.carrier := finSeqs_mem_of_mem hX
  refine h (N.extend _ hK).carrier (N.extend _ hK).model hs (souslinTree_aleph1In_eq N hW hT hK)
    fun Z hZ ↦ ?_
  obtain ⟨hZK, hZX, hZc⟩ :=
    (mem_cntSubsetsIn (M := (N.extend _ hK).carrier) (hs hF)).mp hZ
  obtain ⟨hZN, hc⟩ := souslinTree_countable_mem N hW hT hK hF hZK hZc hZX
  exact (mem_cntSubsetsIn hF).mpr ⟨hZN, hZX, hc⟩

end TopologyByExample.Forcing
