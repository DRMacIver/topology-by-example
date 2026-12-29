/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Support
public import TopologyByExample.Forcing.OrbitReserve.Action
import TopologyByExample.Forcing.CoherentTree.Iteration
import TopologyByExample.Forcing.MixedIteration.CccOrder
import TopologyByExample.Forcing.QSetIteration.NoNew
import TopologyByExample.Forcing.Preservation.ProductCCC

/-!
# The product invariant for the iteration

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel

variable {M : CTM.{u}} {B : Book M} {α β g h ξ : ZFSet.{u}} {G : Set ZFSet.{u}}

local notation "W" => aleph1In M.carrier
local notation "Γ" => finSubsetsIn M.carrier W
local notation "κ" => aleph2In M.carrier

open Orbit.Plan OrbitProduct

namespace Scheme

variable {p : Orbit.Plan M} {q : Scheme p} {hα : α ∈ aleph2In M.carrier}

local notation "P" => B.poset (B.index_lt hα)

variable {U : ForcingPoset M.carrier}

private theorem start_product {h₀ : ∅ ∈ κ} (hg : IsGeneric (B.poset (B.index_lt h₀)) G)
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

private theorem Runs.ordinary (s : q.Runs B) (hn : α ≠ ∅) (hk : apply p.k α ∈ zfNat 3)
    {T : ForcingPoset V} (hc : HasCCC V T)
    (Q : ForcingPoset V) (hq : Q.P = W) (hl : Q.le = B.rel hα G) :
    HasCCC V (prodPoset Q T) := by
  have he := hl.trans ((s.first hα (.inr hk)).product hn hg)
  refine prod_hasCCC_of_thinIn hc fun H hH A ha hs hat ↦ ?_
  have hw := (ccc_aleph1In_eq _ _ hc hH).trans (B.aleph1_stage _ hg)
  have hh := proposed_up (hα := hα) hg p (s.action _)
    (N := ((M.extend _ hg).extend _ hH).carrier) (subset_genericExtension _ hH.one_mem)
    hw (fun _ _ h3 ↦ (ZFSet.mem_irrefl _ (h3 ▸ hk)).elim)
  have h := hh.countable A ha
  unfold proposed at h
  rw [hw, ← he, ← hq] at h
  exact h hs hat

private theorem full_product {T : ForcingPoset V} (hc : HasCCC V T)
    (Q : ForcingPoset V) (hq : Q.P = W) (hl : Q.le = ZFSet.prod W W) :
    HasCCC V (prodPoset Q T) := by
  refine prod_hasCCC_of_thinIn hc fun H hH A ha hs hat ↦ ?_
  have hw := (ccc_aleph1In_eq _ _ hc hH).trans (B.aleph1_stage _ hg)
  have h := Book.isCccOrder_full (N := ((M.extend _ hg).extend _ hH).carrier)
  rw [hw, ← hl, ← hq] at h
  exact h.ccc A ha hs hat

/-- The product test propagates along the schedule, including the stages
reserved for particular preorders. -/
theorem Runs.step (s : q.Runs B) (h : q.Support U)
    (hc : ∀ i, HasCCC V ((q.target U i).lift Hv))
    (Q : ForcingPoset V) (hq : Q.P = W) (hl : Q.le = B.rel hα G) (i) :
    HasCCC V (prodPoset Q ((q.target U i).lift Hv)) := by
  by_cases hn : α = ∅
  · subst α
    exact start_product (h₀ := hα) hg (h.initial i) Q hq (hl.trans (s.anchor.eq hα G hg))
  have hv : M.carrier ⊆ V := B.subset_ext _ hg
  by_cases hk : apply p.k α ∈ zfNat 4
  · rcases ZFSet.mem_insert_iff.mp hk with he | he
    · rcases s.free (hα := hα) hn he hg with ⟨ha, hr⟩ | ⟨-, hr⟩
      · refine h.allowed hv (B.aleph1_stage _ hg) Q hq ?_ i
        rwa [hl, hr]
      exact full_product (hα := hα) hg (hc i) Q hq (hl.trans hr)
    exact s.ordinary (hα := hα) hg hn he (hc i) Q hq hl
  exact h.combine hv hc Q hq (q.visits _ hα) (hl.trans (s.reserved (hα := hα) hn hk hg)) i

/-- The iteration preserves all the required products simultaneously. -/
theorem Runs.product (s : q.Runs B) (h : q.Support U) {δ} (hd : B.Index δ) (i) :
    HasCCC M.carrier (prodPoset (B.poset hd) (q.target U i)) := by
  refine CoherentTree.prod_hasCCC_of_step (fsFrame M.carrier) B.mem B.func
    (T := q.target U) h.base ?_ δ hd i
  intro β hβ hp K hK Q hq hl j
  exact s.step (hα := hβ) hK h (fun k ↦ lift_hasCCC_of_prod (hasCCC_of_prod (hp k))
    (hp k) hK) Q hq hl j

end Scheme

end TopologyByExample.Forcing.OrbitReserve
