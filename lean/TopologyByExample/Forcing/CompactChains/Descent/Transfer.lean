/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CompactChains.Descent.Across

/-!
# Transferring the descent

A possible response on one side is a possible response on the
other, using the same names for the promise and the index. Thus
whenever a table is offered a request, the commitment it imposes
on the tail holds on both sides.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompactPoints.Cells.Across

open FarRelationRows TransitiveModel TreePoset PPointLimit NoNewReals PointProduct.Single

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} {G H : Set ZFSet.{u}}
variable {C θ K X N J T i a p A Y t : ZFSet.{u}}
variable {B : Bridge P C θ K G H}
variable {Q : ForcingPoset (M.extend P B.source).carrier}
variable {Q' : ForcingPoset (M.extend P B.target).carrier}
variable {U : Presentation Q} {D : Presentation Q'} (F : Across B U D)
variable {v v' : ZFSet.{u} → ZFSet.{u}} {r : ℕ → ZFSet.{u}}

include F

theorem response (hl : ∀ x ∈ X, Link P K G H (v x) (v' x))
    (hi : i ∈ X) (ha : a ∈ X) (hp : p ∈ X) (hiQ : v i ∈ Q.P) (hpQ : v p ∈ Q.P)
    (ht : t ∈ labels (M.extend P B.source).carrier (genericSubmodel P K G))
    (hr : U.Response (genericSubmodel P K G) X v T i a p A Y t) :
    ∃ t' ∈ labels (M.extend P B.target).carrier (genericSubmodel P K H),
      Link P K G H t t' ∧ D.Response (genericSubmodel P K H) X v' T i a p A Y t' := by
  obtain ⟨hs, hu, b, hb, c, hc, rfl, he, h⟩ := hr
  exact ⟨_, (F.alignment.carry_index (hl c hc) ht).1, hl c hc, hs,
    F.alignment.usable hu, b, hb, c, hc, rfl, he,
    F.request hiQ (hl i hi) hpQ (hl p hp) (hl a ha) (hl b hb) h⟩

theorem descent (hl : ∀ x ∈ X, Link P K G H (v x) (v' x))
    (h : U.Descent (genericSubmodel P K G) X N J v r) :
    D.Descent (genericSubmodel P K H) X N J v' r := by
  have hr (n) := hl (r n) (h.mem n)
  have he (n) := F.support_eq (h.good n) (hr n)
  have hv (n) := (B.mem_iff (hr n) F.carrier).mp (h.good n)
  refine ⟨h.mem, hv, fun n ↦ (B.mem_iff (B.pair (hr (n + 1)) (hr n)) F.order).mp (h.step n),
    fun T hT i a ha ↦ ?_⟩
  obtain ⟨j, hj, A, hA, ⟨hs, hu⟩, hres⟩ := h.commit T hT i a ha
  refine ⟨j, hj, A, hA, ⟨F.alignment.height ▸ hs, F.alignment.usable hu⟩, ?_⟩
  rintro ⟨Y, hY, s', hs', hr'⟩
  obtain ⟨s, hs, -, hr⟩ := F.symm.response (fun x hx ↦ (hl x hx).symm)
    (h.mem i) ha (h.mem j) (hv i) (hv j) hs' hr'
  obtain ⟨Z, hZ, t, ht, ht₁, ht₂⟩ := hres ⟨Y, hY, s, hs, hr⟩
  obtain ⟨t', ht', hlink, ht₃⟩ := F.response hl (h.mem i) ha (h.mem j)
    (h.good i) (h.good j) ht ht₁
  refine ⟨Z, hZ, t', ht', ht₃, fun m hjm y hy hn ↦ ?_⟩
  unfold Presentation.support at hy hn
  rw [← he] at hy hn
  exact F.alignment.cell hlink ht (ht₂ m hjm y hy hn)

end TopologyByExample.Forcing.CompactPoints.Cells.Across
