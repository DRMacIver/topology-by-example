/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Prediction
public import TopologyByExample.Forcing.VariableLadders.Run

/-!
# Tests of a condition along a ladder

A test lists requests with supporting conditions. At arbitrarily late
positions we ask for one of two outcomes. Either every request at the
height with the current history is incompatible, or a request succeeds
at the current tip and threshold with its bound below the next tip.
The second outcome also supplies a supporting condition in the model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B θ K T i n a p q r s : ZFSet.{u}}
variable (h : Run M D B)

/-- All sets of requests with supporting conditions. -/
def tests := powersetIn M.carrier (ZFSet.prod (requestsIn M.carrier) h.order.P)

theorem tests_mem : h.tests ∈ M.carrier :=
  powersetIn_mem (prod_mem requestsIn_mem h.order.P_mem)

/-- No compatible request at the height, using the given history. -/
def Refuses (K a q T s : ZFSet.{u}) : Prop :=
  ∀ j ∈ ZFSet.omega, ∀ m ∈ aleph1In M.carrier, ∀ t ∈ h.order.P,
    ticket s (Model.height M.carrier K) j m t ∈ T → t ⊆ entries M.carrier a →
      ¬ IsFunction (q ∪ t)

/-- A request at the tip supported by a condition of the model. -/
def Grants (K a q T i s : ZFSet.{u}) : Prop :=
  let e := Model.height M.carrier K
  ∃ m ∈ D.tip e (insert i i), ∃ t ∈ h.order.P, t ∈ K ∧
    ticket s (D.tip e i) (D.cut e i) m t ∈ T ∧ t ⊆ entries M.carrier a ∧ t ⊆ q

/-- Every test in K receives an answer arbitrarily late. -/
def Good (K a q : ZFSet.{u}) : Prop :=
  let e := Model.height M.carrier K
  ∀ T ∈ h.tests, T ∈ K → ∀ n ∈ ZFSet.omega, ∃ i ∈ ZFSet.omega, n ∈ i ∧
    ∃ s ∈ beginnings M.carrier e, ImageOf (fun j ↦ ZFSet.pair (D.tip e j) (D.cut e j)) i s ∧
      (h.Refuses K a q T s ∨ h.Grants K a q T i s)

variable {h}

theorem Refuses.mono (hg : h.Refuses K a q T s) (hr : q ⊆ r) : h.Refuses K a r T s :=
  fun _ hj _ hm _ ht hw hs hf ↦ hg _ hj _ hm _ ht hw hs (sub_function hf fun _ hu ↦
    ZFSet.mem_union.mpr ((ZFSet.mem_union.mp hu).imp_left (hr ·)))

theorem Grants.mono (hg : h.Grants K a q T i s) (hr : q ⊆ r) : h.Grants K a r T i s := by
  obtain ⟨m, hm, t, ht, hk, hw, hs, hq⟩ := hg
  exact ⟨m, hm, t, ht, hk, hw, hs, fun _ hz ↦ hr (hq hz)⟩

theorem Good.mono (hg : h.Good K a q) (hr : q ⊆ r) : h.Good K a r := by
  intro T ht hk n hn
  obtain ⟨i, hi, hni, s, hs, he, ho⟩ := hg _ ht hk _ hn
  exact ⟨i, hi, hni, s, hs, he, ho.imp (·.mono hr) (·.mono hr)⟩

theorem Good.occurs (hg : h.Good K a q) (he : Model.height M.carrier K ∈ D.E)
    (ht : T ∈ h.tests) (hk : T ∈ K) (hn : n ∈ ZFSet.omega) :
    ∃ i ∈ ZFSet.omega, n ∈ i ∧ (h.Refuses K a q T (D.past (Model.height M.carrier K) i) ∨
      h.Grants K a q T i (D.past (Model.height M.carrier K) i)) := by
  obtain ⟨i, hi, hni, s, _, hi', ho⟩ := hg _ ht hk _ hn
  obtain rfl := hi'.unique (h.valid.past_image he hi)
  exact ⟨i, hi, hni, ho⟩

end Run

end TopologyByExample.Forcing.VariableLadders
