/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitTower.Padding
public import TopologyByExample.Forcing.OrbitPair.Cohen
import TopologyByExample.Forcing.Orbit.ProductStep
import TopologyByExample.Forcing.FilledTowers.Keep
import TopologyByExample.Forcing.Preservation.SouslinProduct
import TopologyByExample.Forcing.Preservation.ProductCCC
import TopologyByExample.Forcing.CoherentTree.Iteration

/-!
# Preserving a second tree through the mixed iteration

The initial tree has ccc product with the reserved tree. At an ordinary
stage the product test holds even for an arbitrary ccc auxiliary forcing.
At a tower stage use the compatibility argument for normal conditions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitTower

open TransitiveModel Orbit Orbit.Plan

variable {M : CTM.{u}} {p : Plan M} {D : MixedTower.Code.{u}} {B : Book M}
  {α S : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

namespace Padded

variable (r : Padded p D B) {T : ForcingPoset M.carrier}
  (hi : HasCCC M.carrier (prodPoset (OrbitPair.first p.layout.start) T))

include r hi in
private theorem step (hα : α ∈ κ) (hd : α ∉ D.T)
    (hp : HasCCC M.carrier (prodPoset (B.poset (B.index_lt hα)) T))
    (hg : IsGeneric (B.poset (B.index_lt hα)) G)
    (Q : ForcingPoset (M.extend _ hg).carrier) (hq : Q.P = W) (hl : Q.le = B.rel hα G) :
    HasCCC (M.extend _ hg).carrier
      (prodPoset Q (T.lift (subset_genericExtension _ hg.one_mem))) := by
  by_cases hn : α = ∅
  · subst α
    exact start_product (h₀ := hα) hg hi Q hq (hl.trans (r.core.first.eq hα G hg))
  have hc := lift_hasCCC_of_prod (B.hasCCC (B.index_lt hα)) hp hg
  by_cases hk : apply p.k α ∈ zfNat 3
  · exact (r.core.small _ hα hk).ordinary_product hg (r.core.action _) hn hk hc Q hq hl
  exact full_product (hα := hα) hg hc Q hq (hl.trans (r.rest α hα hd hn hk G hg))

include r hi in
theorem product (s : Setup p D) (hc : HasCCC M.carrier T) :
    HasCCC M.carrier (prodPoset (B.poset B.index_top) T) := by
  refine MixedTower.prod_hasCCC_of_free T hc s.ok r.tower ?_ B.index_top
  intro β hβ hd hp
  refine CoherentTree.stageCCC_of_prod (fsFrame M.carrier) B.mem B.func hβ fun _ _ hg ↦ ?_
  exact r.step hi hβ hd hp hg _ rfl rfl

include r in
theorem keeps_tree (s : Setup p D) (hm : S ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier S)
    (hp : HasCCC M.carrier
      (prodPoset (OrbitPair.first p.layout.start) (souslinTreePoset S hm hs)))
    (hg : IsGeneric (B.poset B.index_top) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier S :=
  prod_souslinTreePoset_hasCCC_preserves_binarySouslinTree M _ hm hs
    (r.product hp s (souslinTreePoset_hasCCC S hm hs)) hg

end Padded

end TopologyByExample.Forcing.OrbitTower
