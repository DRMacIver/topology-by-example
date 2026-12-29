/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitProduct.Generic
public import TopologyByExample.Forcing.HechlerSplitting.Matched
import TopologyByExample.Forcing.HechlerSplitting.Shift
import TopologyByExample.Forcing.SouslinFree.Ground

/-!
# The distinguished factor in an orbit product

The generic filter on the product at a stage of the iteration projects to
a generic filter on its factor indexed by the empty set of flips.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.OrbitCardinals

open TransitiveModel OrbitProduct

variable {M : CTM.{u}} {B : Book M} {e A : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- The final extension contains a generic filter on the distinguished factor
over the intermediate model. -/
theorem first_generic (he : Codes M.carrier e) (hg : IsGeneric (B.poset B.index_top) G)
    {α : ZFSet.{u}} (hα : α ∈ aleph2In M.carrier) (hgood : B.Good α)
    (hk : IsGeneric (B.poset (B.index_lt hα)) (B.res G α))
    (hr : B.rel hα (B.res G α) = order (aleph1In (M.extend _ hk).carrier)
      (finSubsetsIn (M.extend _ hk).carrier (aleph1In (M.extend _ hk).carrier)) e A)
    (hp : ∀ d ∈ finSubsetsIn (M.extend _ hk).carrier (aleph1In (M.extend _ hk).carrier),
      Hechler.IsPre (aleph1In (M.extend _ hk).carrier) (apply A d)) :
    ∃ H ∈ (M.extend _ hg).carrier, Hechler.IsGenericSet (M.extend _ hk).carrier
      (aleph1In (M.extend _ hk).carrier) (apply A ∅) H := by
  have ho := B.aleph1_stage (B.index_lt hα) hk
  have hc := he.up (V' := (M.extend _ hk).carrier) (subset_genericExtension _ hk.one_mem) ho
  have hf : Hechler.IsGenericSet (M.extend _ hk).carrier (aleph1In (M.extend _ hk).carrier)
      (B.rel hα (B.res G α)) (B.coord G α) := by
    rw [ho]
    exact Book.coord_generic B.index_top hg hα hgood
  rw [hr] at hf
  refine ⟨_, ?_, hc.generic hp (empty_mem_finSubsetsIn aleph1In_mem) hf⟩
  have hs : M.carrier ⊆ (M.extend _ hg).carrier := subset_genericExtension _ hg.one_mem
  rw [ho]
  exact proj_mem (hs aleph1In_mem) (hs he.mem) (empty_mem _)
    (Book.coord_mem_ext B.index_top hg hα)

end TopologyByExample.Forcing.OrbitCardinals
