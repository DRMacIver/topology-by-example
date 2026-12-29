/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Answers
public import TopologyByExample.Forcing.VariableLadders.Bounds

/-!
# The negative answer to a projected test

Suppose some later condition were compatible with an original
request at the height. Their union, with a sufficiently large
countable bound, would give the forbidden projected request.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {M : CTM.{u}} {D : Edges.{u}}
variable {B a b r w T s x i j m t u z K θ q p n : ZFSet.{u}}

theorem Covers.mono (hc : Covers V a r u s) (hp : u ⊆ p) : Covers V a r p s := by
  intro y hy k hk h
  obtain ⟨v, hv, hu, h'⟩ := hc _ hy _ hk h
  exact ⟨_, hv, hp hu, h'⟩

namespace Run

variable {h : Run M D B}

theorem Refuses.lift (hg : h.Refuses K a q (h.projected a b r w T) s)
    (hK : Model M.carrier θ K) (hs : s ∈ beginnings M.carrier (Model.height M.carrier K))
    (hk : key a b r w T ∈ h.keys) (hq : q ⊆ entries M.carrier a)
    (hp : p ∈ h.order.P) (hb : p ⊆ entries M.carrier b) (hqp : q ⊆ p) (hr : r ⊆ p)
    (hc : b = insert a a → Says B a q (Model.height M.carrier K) w ∧ Covers M.carrier a r p s) :
    h.Refuses K b p T s := by
  intro j hj l hl t ht ht' htb hf
  have hu := (h.legal.mp hp).union (h.legal.mp ht) hf
  have hu' := h.legal.mpr hu
  have ha := (h.mem_keys.mp hk).1.1.1
  obtain ⟨m, hm, hlm, hm'⟩ := h.bound_above hu' hl
  have hqu : q ⊆ part M.carrier (p ∪ t) a :=
    section_sub hq (fun _ hx ↦ left_union _ _ (hqp hx))
  have hR : h.Response a b r w T s (Model.height M.carrier K) j m t (p ∪ t) := by
    refine ⟨ht, hu', union_inside hb htb, fun _ hx ↦ left_union _ _ (hr hx), right_union _ _,
      ⟨l, hl, hlm, ht'⟩, fun he ↦ ?_⟩
    obtain ⟨hw, hcov⟩ := hc he
    exact ⟨hw.mono hqu, hcov.mono (left_union _ _), fun _ _ _ _ hx ↦
      (ZFSet.pair_mem_prod.mp (ZFSet.pair_mem_prod.mp (hm' hx)).1).2⟩
  have ht'' := hR.gives hk (mem_requestsIn.mpr
    ⟨beginnings_mono hK.height_mem hs, ⟨hK.height_mem, hj⟩, hm⟩)
  have hv := h.part_legal ha hu'
  exact hg j hj m hm _ (h.part_mem_order ha hu') ht'' hv.sub
    (sub_function hv.fn (union_inside hqu (fun _ hx ↦ hx)))

/-- For each task either choose a witness in K or settle the task by
covering the finite history in any suitable extension. -/
theorem Projects.trial (hc : h.Projects K) (hK : Model M.carrier θ K)
    (he : Model.height M.carrier K ∈ D.E)
    (ha : a ∈ stages M.carrier) (haK : a ∈ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K)
    (hr : r ∈ h.order.P) (hrK : r ∈ K) (hw : w ∈ ZFSet.omega)
    (hT : T ∈ h.tests) (hTK : T ∈ K) (hg : h.Good K a q) (hq : q ⊆ entries M.carrier a)
    (hn : n ∈ ZFSet.omega) :
    let e := Model.height M.carrier K
    ∃ i ∈ ZFSet.omega, n ∈ i ∧
      ((∀ u, r ⊆ u → (b = insert a a → Says B a q e w ∧ Covers M.carrier a r u (D.past e i)) →
        h.Settled K b q u T n) ∨
        ∃ u, h.Won K a b q r w T i (D.past e i) u ∧ h.Settled K b q u T n) := by
  have hs := hc.slips_mem hK ha haK hb hbK hr hrK hw hT hTK
  obtain ⟨i, hi, hni, hh⟩ := hg.occurs he (projected_test hK hs) (domain_mem hK hs) hn
  have hm := h.valid.past_mem he hi
  refine ⟨i, hi, hni, ?_⟩
  rcases hh with hh | hh
  · left
    intro u hru hmore
    refine ⟨i, hi, hni, _, hm, h.valid.past_image he hi, fun p hp hpb hqp hup ↦ .inl ?_⟩
    exact hh.lift hK hm (h.mem_keys.mpr ⟨⟨⟨ha, hb⟩, hr⟩, hw, hT⟩) hq hp hpb hqp
      (fun _ hx ↦ hup (hru hx)) fun he' ↦ (hmore he').imp_right (·.mono hup)
  obtain ⟨u, hu⟩ := hh.win hK hs he hi (beginning_in_model hK hrK hm)
  exact .inr ⟨u, hu, hu.settled hm hi hni rfl he⟩

end Run

end TopologyByExample.Forcing.VariableLadders
