/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Prepare

/-!
# Meeting a single task at a successor stage

Choose a position high enough for both the previous assignments and
the requested interval. A positive answer gives the extension up to
a bounded filling. For a negative answer it suffices to protect the
history and fill that interval.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open Filter PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B a b q r p K β θ T n w k : ZFSet.{u}}
variable (h : Run M D B)

/-- A model closed under the three operations required by the induction. -/
structure Prepared (θ K : ZFSet.{u}) : Prop where
  /-- The elementary model. -/
  model : Model M.carrier θ K
  /-- Its height carries a ladder. -/
  edge : Model.height M.carrier K ∈ D.E
  /-- Tests can be projected. -/
  projects : h.Projects K
  /-- Every condition is bounded. -/
  bounded : h.Bounded K
  /-- Bounded intervals on a strip can be filled. -/
  fills : h.Fills K

/-- The change required by a task on the new strip. -/
def Advances (K a b q T n β r p : ZFSet.{u}) : Prop :=
  r ⊆ p ∧ D.Safe B a (Model.height M.carrier K) q r p ∧ Filled p a β ∧
    h.Settled K b q p T n

variable {h}

theorem Settled.weaken (hs : h.Settled K b q p T k)
    (hn : ∀ i ∈ ZFSet.omega, k ∈ i → n ∈ i) : h.Settled K b q p T n := by
  obtain ⟨i, hi, hki, hh⟩ := hs
  exact ⟨i, hi, hn _ hi hki, hh⟩

theorem Prepared.advance (hc : h.Prepared θ K)
    (ha : a ∈ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K) (hab : b = insert a a)
    (hq : q ⊆ entries M.carrier a) (hg : h.Good K a q) (hw : w ∈ ZFSet.omega)
    (hs : Says B a q (Model.height M.carrier K) w)
    (hr : r ∈ h.order.P) (hrK : r ∈ K) (hrb : r ⊆ entries M.carrier b)
    (hrq : part M.carrier r a ⊆ q)
    (hT : T ∈ h.tests) (hTK : T ∈ K) (hn : n ∈ ZFSet.omega)
    (hβ : β ∈ Model.height M.carrier K) :
    ∃ p ∈ h.order.P, p ∈ K ∧ p ⊆ entries M.carrier b ∧ part M.carrier p a ⊆ q ∧
      h.Advances K a b q T n β r p := by
  have hK := hc.model
  have he := hc.edge
  let e := Model.height M.carrier K
  have ho := isOrdinal_aleph1In.mem hK.height_mem
  have hab' : a ∈ b := hab ▸ ZFSet.mem_insert _ _
  obtain ⟨γ, hγ, hl⟩ := hc.bounded _ hr hrK
  have hlt : ∀ᶠ i in atTop, n ∈ zfNat i := by
    obtain ⟨n, rfl⟩ := mem_omega_iff.mp hn
    exact (eventually_gt_atTop n).mono fun _ hi ↦ zfNat_mem_iff.mpr hi
  obtain ⟨k, hk, hbig⟩ := (eventually_nat
    (P := fun i ↦ n ∈ i ∧ β ∈ D.tip e i ∧ γ ∈ D.tip e i)).mpr
    (hlt.and ((h.valid.cofinal he hβ).and (h.valid.cofinal he hγ)))
  obtain ⟨i, hi, hki, hh⟩ := hc.projects.trial hK he (earlier_stage hb hab') ha hb hbK
    hr hrK hw hT hTK hg hq hk
  have hni := fun j hj hkj ↦ (hbig j hj hkj).1
  have htip := h.valid.tip_lt he hi
  obtain ⟨hβ', hγ'⟩ := (hbig _ hi hki).2
  have hsub := (ho.mem htip).subset_of_mem hβ'
  rcases hh with hh | ⟨u, hu, ht⟩
  · obtain ⟨v, hvK, hv, hvb, hrv, hvr, hf, hp⟩ := hc.fills.prepare hK he hb hab' ha htip
      hr hrK hrb fun c y z hx ↦ (ho.mem htip).subset_of_mem hγ' (hl c y z hx)
    have ht := hh v hrv (fun _ ↦ ⟨hs, hp.history h.valid he hi hf⟩)
    refine ⟨_, hv, hvK, hvb, fun _ hx ↦ hrq (hvr hx), hrv, ?_,
      fun _ hy ↦ hf _ (hsub hy), ht.weaken hni⟩
    exact fun _ hj _ hx hy ↦ (hp _ (ZFSet.mem_singleton.mpr rfl) _ hj _ hx hy).imp_right Or.inl
  · obtain ⟨huK, hu, hub, hru, huq, _, hmore⟩ := hu
    obtain ⟨m, hm, hx⟩ := hmore hab
    obtain ⟨v, hvK, hv, huv, hnear, hf⟩ := hc.fills _ (stage_sub hb hab') ha _ htip _ hu huK
    exact ⟨v, hv, hvK, hnear.on_stage hub hab' (ZFSet.mem_inter.mp htip).2,
      fun _ hz ↦ huq (hnear.before hz), fun _ hz ↦ huv (hru hz),
      hx.safe h.valid he hi hm hs huq (h.legal.mp hv).fn huv hnear,
      fun _ hy ↦ hf _ (hsub hy), (ht.more huv).weaken hni⟩

end Run

end TopologyByExample.Forcing.VariableLadders
