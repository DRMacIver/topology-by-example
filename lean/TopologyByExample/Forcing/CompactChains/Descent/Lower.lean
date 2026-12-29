/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Use

/-!
# A lower bound in each extension

The table of all genuine responses belongs to the larger auxiliary
model in the ground. Using this table on the descent supplies the
two hypotheses of the lower bound theorem. The resulting condition
has a preimage in the coded copy.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Presentation

open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals PointProduct.Single

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}}
variable {C θ K β N J W : ZFSet.{u}} {r : ℕ → ZFSet.{u}}

private theorem one_chain {V : Set ZFSet.{u}} [TransitiveModel V]
    (hK : Model V θ K) (h0 : ∅ ∈ K) : IsChain V θ {K} := by
  refine ⟨singleton_mem hK.elem.1, isCountableIn_singleton hK.elem.1,
    fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hK, fun _ h _ h' ↦
      .inr (.inl ((ZFSet.mem_singleton.mp h).trans (ZFSet.mem_singleton.mp h').symm)), ?_⟩
  intro L hL
  obtain rfl := ZFSet.mem_singleton.mp hL
  have he : ({L} : ZFSet.{u}) ∩ L = ∅ := (ZFSet.eq_empty _).mpr fun _ h ↦ by
    obtain ⟨h, hm⟩ := ZFSet.mem_inter.mp h
    exact ZFSet.mem_irrefl L (ZFSet.mem_singleton.mp h ▸ hm)
  rwa [he]

theorem lower (hn : NoNew P) (hK : Base P C θ K) (hN : Base P C β N) (hJ : Base P C β J)
    (hKN : K ∈ N) (hKJ : K ∈ J) (hNJ : N ∈ J) (hG : IsGeneric P G)
    (hk : GenFor P K G) (hng : GenFor P N G) (hj : GenFor P J G)
    (h1 : aleph1In (M.extend P hG).carrier = aleph1In M.carrier)
    {Q : ForcingPoset (M.extend P hG).carrier} (U : Presentation Q)
    (hP : Q.P ∈ genericSubmodel P K G)
    (hW : W ∈ M.carrier) (hs : W ⊆ names P K) (hr : ∀ x, x ∈ W ↔ ∃ n, x = r n)
    (h : U.Descent (genericSubmodel P K G) (names P K) N J (val G) r) :
    ∃ q ∈ Q.P, ∀ x ∈ W, Q.Le q (val G x) := by
  have hm := lift_model hK hG hk h1
  have hp := U.params hm hP
  obtain ⟨T, ht, he⟩ := hp.ground_table hn hK hN hJ hKJ hNJ hG hj h1
  have hdec (n) := U.coding.map_model hm hP (h.good n) (evaluated hG (h.mem n))
  have hf : U.Full (genericSubmodel P K G) (names P K) N T (val G) := by
    refine ⟨he, fun A hA hu a ha hreq ↦ hp.ground_answer hn hK hN hKN hG hng h1 U.S
      U.ready.points U.ready.levels U.ready.noFree U.ready.pointed U.ready.close
      (h.condition 0) (hdec 0) hA ?_ hu.2 ha hreq⟩
    rw [← lift_height hK hG hk h1]
    exact hu.1
  obtain ⟨ha, hs'⟩ := h.fulfills hm hP (fun _ h ↦ evaluated hG h)
    (fun _ h ↦ named hG h) ht hf
  obtain ⟨R, hR, he⟩ := decoded_range hN hKN hG U.coding hW hs hr h.good
  obtain ⟨q, hq, -⟩ := Chains.exists_lower U.S (one_chain hm hp.zero)
    (P := U.decoded (val G) r) h.condition
    (fun n ↦ ZFSet.mem_sUnion.mpr ⟨_, ZFSet.mem_singleton.mpr rfl, hdec n⟩)
    (fun _ _ h' ↦ h.mono h') hR he ha hs'
  obtain ⟨p, hp, rfl⟩ := U.coding.copy.onto q (hq 0).mem_left
  refine ⟨p, hp, fun x hx ↦ ?_⟩
  obtain ⟨n, rfl⟩ := (hr x).mp hx
  exact (U.coding.copy.le_iff _ hp _ (h.good n)).mpr (hq n)

end TopologyByExample.Forcing.CompactPoints.Cells.Presentation
