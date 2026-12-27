/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Reading.NiceName
import TopologyByExample.Forcing.Cardinals.Hessenberg
import TopologyByExample.Forcing.Cardinals.Regular

/-!
# Cardinal bounds for nice names

If both the set of labels and all antichains have size at most an
infinite cardinal, the relation of a nice name has the same bound.
This estimate is in the ground model and applies to every such name.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.ForcingPoset.NiceName

open TransitiveModel

variable {V : Set ZFSet.{u}} [TransitiveModel V] {P : ForcingPoset V}
  {μ X : ZFSet.{u}}

/-- Bound all the conditions used in a nice name at once. -/
theorem support_bound (a : P.NiceName X) (hm : μ ∈ V) (hc : IsCardinalIn V μ)
    (hw : ZFSet.omega ⊆ μ) (hcc : ∀ A ∈ V, P.IsAntichain A → HasInjectionIn V A μ)
    (hx : HasInjectionIn V X μ) :
    HasInjectionIn V (ZFSet.sUnion (ran a.table)) μ :=
  hasInjectionIn_sUnion_of_indexed_card hm hc hw a.index hx a.mem
    (isFunction_of_isFunc a.func) (dom_eq_of_isFunc a.func) fun _ h ↦
      hcc _ (apply_mem a.mem (trans a.index h)) (a.antichain h)

/-- The entire incidence relation of the nice name has the same bound. -/
theorem relation_bound (a : P.NiceName X) (hm : μ ∈ V) (hc : IsCardinalIn V μ)
    (hw : ZFSet.omega ⊆ μ) (hcc : ∀ A ∈ V, P.IsAntichain A → HasInjectionIn V A μ)
    (hx : HasInjectionIn V X μ) :
    HasInjectionIn V a.relation μ := by
  have hu := sUnion_mem (ran_mem a.mem)
  refine hasInjectionIn_trans a.relation_mem (prod_mem hu a.index) hm
    (hasInjectionIn_of_subset a.relation_mem ?_)
    (hasInjectionIn_prod_of_bounds hm hc hw hu a.index (a.support_bound hm hc hw hcc hx) hx)
  intro z hz
  obtain ⟨p, -, x, h, rfl, A, -, he, hp⟩ := ZFSet.mem_pairSep.mp hz
  exact ZFSet.pair_mem_prod.mpr ⟨ZFSet.mem_sUnion.mpr ⟨A, mem_ran.mpr ⟨x, he⟩, hp⟩, h⟩

end TopologyByExample.Forcing.ForcingPoset.NiceName
