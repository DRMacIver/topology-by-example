/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.OrbitReserve.Schedule
public import TopologyByExample.Forcing.OrbitCombine.Product
public import TopologyByExample.Forcing.OrbitPair.Cohen
import TopologyByExample.Forcing.Poset.Inclusion

/-!
# Products with the reserved preorders

Keep the chain condition of each reserved order times an auxiliary
forcing. In one case this is a point, in the other a Souslin tree.
One order in the family covers every pair, so repeating one of them
preserves all these products.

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

variable {U : ForcingPoset M.carrier}

/-- The order at an index of the reserved family. -/
abbrev orderAt (q : Scheme p) (i : {R // R ∈ q.X}) : ForcingPoset M.carrier :=
  pos aleph1In_mem (trans q.mem i.property) (q.pre i.val i.property)

/-- The products whose chain condition will be preserved. -/
abbrev target (q : Scheme p) (U : ForcingPoset M.carrier) (i : {R // R ∈ q.X}) :=
  prodPoset (q.orderAt i) U

/-- Ground hypotheses on the reserved orders. -/
structure Support (q : Scheme p) (U : ForcingPoset M.carrier) : Prop where
  point : q.t = ∅ → ∀ u ∈ U.P, u = U.one
  initial : ∀ i, HasCCC M.carrier (prodPoset (OrbitPair.first p.layout.start) (q.target U i))
  pair : ∀ R ∈ q.X, ∀ S ∈ q.X, ∃ T ∈ q.X, ∃ e ∈ M.carrier,
    ZFSet.IsFunc W (ZFSet.prod W W) e ∧
      (∀ i ∈ W, ∀ j ∈ W, ∃ k ∈ W, apply e k = ZFSet.pair i j) ∧
      ∀ i ∈ W, ∀ j ∈ W, ∀ a b a' b', apply e i = ZFSet.pair a b →
        apply e j = ZFSet.pair a' b' → ZFSet.pair i j ∈ T →
        ZFSet.pair a a' ∈ R ∧ ZFSet.pair b b' ∈ S

theorem Support.base (h : q.Support U) (i) : HasCCC M.carrier (q.target U i) :=
  hasCCC_of_prod (CoherentTree.prod_hasCCC_comm (h.initial i))

variable {V : Set ZFSet.{u}} [TransitiveModel V]

theorem Support.combine (h : q.Support U) (hv : M.carrier ⊆ V)
    (hc : ∀ i, HasCCC V ((q.target U i).lift hv)) (Q : ForcingPoset V)
    (hQ : Q.P = W) {R} (hr : R ∈ q.X) (hl : Q.le = copy W q.w R) (i) :
    HasCCC V (prodPoset Q ((q.target U i).lift hv)) := by
  obtain ⟨T, ht, e, he, hf, ho, hec⟩ := h.pair _ hr _ i.property
  refine OrbitCombine.combine (Q := (q.orderAt i).lift hv) (T := (q.orderAt ⟨T, ht⟩).lift hv)
    (U := U.lift hv) (R := R) hQ rfl rfl (hv q.values) q.labels.func q.labels.onto
    (fun a ha b hb ↦ ?_) (hv he) hf ho hec (hc ⟨T, ht⟩)
  rw [hl, pair_copy, and_iff_right ha, and_iff_right hb]

theorem Support.allowed (h : q.Support U) (hv : M.carrier ⊆ V) (hw : aleph1In V = W)
    (Q : ForcingPoset V) (hQ : Q.P = W) (ha : Allowed V W q.t q.X Q.le) (i) :
    HasCCC V (prodPoset Q ((q.target U i).lift hv)) := by
  have hh : Linked V (aleph1In V) Q.le i.val := by
    rw [hw]
    exact ha.2 _ i.property
  refine OrbitCombine.point (P := Q) (Q := (q.orderAt i).lift hv) (U := U.lift hv)
    ?_ (h.point ha.1)
  exact Linked.ccc (P := Q) (Q := (q.orderAt i).lift hv) hh (hQ.trans hw.symm) hw.symm

end Scheme

end TopologyByExample.Forcing.OrbitReserve
