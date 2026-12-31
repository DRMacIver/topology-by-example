/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Support
public import TopologyByExample.Forcing.OrbitShield.Guard
import TopologyByExample.Forcing.OrbitPool.Pool
import TopologyByExample.Forcing.OrbitTimetable.Result
import TopologyByExample.Forcing.OrbitSplit.Order

/-!
# Preparing the guarded orders

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.OrbitReserve

open TransitiveModel OrbitShield OrbitTree OrbitPair

variable {M : CTM.{u}} {G : Set ZFSet.{u}} {R D π X z j t c : ZFSet.{u}}

local notation "W" => aleph1In M.carrier

variable {V : Set ZFSet.{u}} [TransitiveModel V]

/-- Even the two empty demands give one of the orders. -/
private theorem nonempty (hv : V ⊆ M.carrier) (hw : W = aleph1In V) (hh : CHIn V)
    (hc : c ∈ M.carrier) {Y : ZFSet.{u}}
    (hs : ∀ Q : ForcingPoset M.carrier, Q.P = W → Q.one = ∅ → (Q.le ∈ Y ↔ Shield V c Q)) :
    ∅ ≠ Y := by
  obtain ⟨_, _, hu, ht, -, -, ha⟩ := OrbitSplit.exists_ideals (empty_mem V)
    (by simp) (empty_mem V) (by simp) (by simp)
  obtain ⟨_, _, h⟩ := OrbitSplit.exists_labels hh hu ht ha
  obtain ⟨Q, hq, ho, -, hQ⟩ := h.exists_order hv hc
  have hm := (hs Q (hq.trans hw.symm) ho).mpr hQ
  exact fun e ↦ ZFSet.notMem_empty _ (e.symm ▸ hm)

/-- Prepare an iteration serving all guarded orders. A point can be
used as the auxiliary forcing when the free stages are wanted. -/
theorem exists_scheme (hv : V ⊆ M.carrier) (hw : W = aleph1In V) (hh : CHIn V)
    (hc : c ∈ M.carrier) (hs : c ⊆ ZFSet.omega) (hg : GCHIn M.carrier)
    (h : Start M.carrier R D π X z j) (ht : t ∈ M.carrier)
    (U : ForcingPoset M.carrier) (hpt : t = ∅ → ∀ u ∈ U.P, u = U.one)
    (hi : ∀ Q : ForcingPoset M.carrier, Shield V c Q →
      HasCCC M.carrier (prodPoset Q (prodPoset (first h) U))) :
    ∃ p : Orbit.Plan M, p.D = D ∧ p.N = X ∧ p.z = z ∧
      ∃ q : Scheme p, q.t = t ∧ q.Support U ∧
        ∀ Q : ForcingPoset M.carrier, Q.P = W → Q.one = ∅ → Shield V c Q → Q.le ∈ q.X := by
  obtain ⟨Y, hy, hp, hm, hb⟩ := OrbitPool.exists_pool hv hw hc hs
  obtain ⟨p, hr, hd, hx, hz, hplain, w, hw', hl, hv', d, he, hvd, hlate⟩ :=
    OrbitTimetable.exists_plan h hg hy (nonempty hv hw hh hc hm) hp
  let q : Scheme p := ⟨t, Y, w, d, hplain, ht, hy, hw', he, hp, hl, hv', hvd, hlate⟩
  refine ⟨p, hd, hx, hz, q, rfl, ⟨hpt, ?_, hb⟩, fun Q hq ho ↦ (hm Q hq ho).mpr⟩
  intro i
  have hf : first p.layout.start = first h := ForcingPoset.ext rfl hr rfl
  rw [hf]
  exact OrbitCombine.rotate (hi (q.orderAt i) ((hm _ rfl rfl).mp i.property))

end TopologyByExample.Forcing.OrbitReserve
