/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Orbit.Future
import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.Preservation.ProductCCC

/-!
# Products with an auxiliary ccc forcing at the ordinary stages

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Orbit

open TransitiveModel OrbitProduct

variable {M : CTM.{u}} {B : Book M} {α : ZFSet.{u}} {G : Set ZFSet.{u}}
  {p : Plan M} {hα : α ∈ aleph2In M.carrier}

local notation "W" => aleph1In M.carrier
local notation "κ" => aleph2In M.carrier

namespace Plan

theorem start_product {h₀ : ∅ ∈ κ} (hg : IsGeneric (B.poset (B.index_lt h₀)) G)
    {D T : ForcingPoset M.carrier} (hc : HasCCC M.carrier (prodPoset D T))
    (Q : ForcingPoset (M.extend _ hg).carrier) (hq : Q.P = D.P) (hl : Q.le = D.le) :
    HasCCC (M.extend _ hg).carrier
      (prodPoset Q (T.lift (subset_genericExtension _ hg.one_mem))) := by
  intro A ha hat
  have ht : (prodPoset D T).IsAntichain A := by
    simp only [ForcingPoset.IsAntichain, ForcingPoset.Incompat, ForcingPoset.Compat,
      ForcingPoset.Le, prodPoset, hq, hl] at hat
    exact hat
  exact (hc A (Book.no_new_zero hg (prodPoset D T).P_mem ha ht.1) ht).in_larger_model
    (B.subset_ext _ hg)

variable (hg : IsGeneric (B.poset (B.index_lt hα)) G)

local notation "V" => CTM.carrier (CTM.extend M _ hg)
local notation "Hv" => subset_genericExtension _ hg.one_mem

theorem At.ordinary_product (s : p.At B hα) (a : Action (B.poset (B.index_lt hα)) W p.A)
    (hn : α ≠ ∅) (hk : apply p.k α ∈ zfNat 3)
    {T : ForcingPoset V} (hc : HasCCC V T)
    (Q : ForcingPoset V) (hq : Q.P = W) (hl : Q.le = B.rel hα G) :
    HasCCC V (prodPoset Q T) := by
  have he := hl.trans (s.product hn hg)
  refine prod_hasCCC_of_thinIn hc fun H hH A ha hs hat ↦ ?_
  have hw := (ccc_aleph1In_eq _ _ hc hH).trans (B.aleph1_stage _ hg)
  have hh := proposed_up (hα := hα) hg p a
    (N := ((M.extend _ hg).extend _ hH).carrier) (subset_genericExtension _ hH.one_mem)
    hw (fun _ _ h3 ↦ (ZFSet.mem_irrefl _ (h3 ▸ hk)).elim)
  have h := hh.countable A ha
  unfold proposed at h
  rw [hw, ← he, ← hq] at h
  exact h hs hat

theorem full_product {T : ForcingPoset V} (hc : HasCCC V T)
    (Q : ForcingPoset V) (hq : Q.P = W) (hl : Q.le = ZFSet.prod W W) :
    HasCCC V (prodPoset Q T) := by
  refine prod_hasCCC_of_thinIn hc fun H hH A ha hs hat ↦ ?_
  have hw := (ccc_aleph1In_eq _ _ hc hH).trans (B.aleph1_stage _ hg)
  have h := Book.isCccOrder_full (N := ((M.extend _ hg).extend _ hH).carrier)
  rw [hw, ← hl, ← hq] at h
  exact h.ccc A ha hs hat

end Plan

end TopologyByExample.Forcing.Orbit
