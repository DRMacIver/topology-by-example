/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Run

/-!
# Simultaneous decisions in the generic filter

For any old countable family of dense requests, one member of the
filter meets all the requests at once. We also use that countable
families of old conditions are old and were countable.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

namespace Run

variable {M : CTM.{u}} {D : Edges.{u}} {B X p q r : ZFSet.{u}} {G : Set ZFSet.{u}}

theorem old (h : Run M D B) (hG : IsGeneric h.order G) (hx : X ∈ (M.extend _ hG).carrier)
    (hc : IsCountableIn (M.extend _ hG).carrier X) (hs : X ⊆ h.order.P) :
    X ∈ M.carrier ∧ IsCountableIn M.carrier X := by
  have hm := h.noNew _ hG _ h.order.P_mem _ hx hs hc
  obtain ⟨f, hf, hi⟩ := hc
  exact ⟨hm, f, h.noNew _ hG _ (prod_mem hm omega_mem) _ hf hi.1.1
    (isCountableIn_of_subset hf (prod_mem hx omega_mem) hi.1.1
      (isCountableIn_prod hx omega_mem ⟨f, hf, hi⟩ isCountableIn_omega)), hi⟩

theorem many (h : Run M D B) (hG : IsGeneric h.order G) (hX : X ∈ M.carrier)
    (hc : IsCountableIn M.carrier X) {R : ZFSet.{u} → ZFSet.{u} → Prop}
    (hr : Definable2 M.carrier R) (hm : ∀ x ∈ X, ∀ p q, p ⊆ q → R x p → R x q)
    (hd : ∀ x ∈ X, ∀ p ∈ h.order.P, ∃ q ∈ h.order.P, p ⊆ q ∧ R x q) :
    ∃ q ∈ G, ∀ x ∈ X, R x q := by
  let T := ZFSet.pairSep R X h.order.P
  have ht : T ∈ M.carrier := pairSep_mem hr hX h.order.P_mem
  have hp := h.order.P_mem
  apply hG.meets_of_refinements (by zfdef [hr])
  intro p hpg
  obtain ⟨θ, K, hK, hk, q, hqp, hq⟩ := h.masters _ (hG.subset hpg) [X, T, h.order.P]
    (by simp [hX, ht, hp])
  simp only [List.forall_mem_cons] at hk
  refine ⟨q, hqp.mem_left, hqp, fun x hx ↦ ?_⟩
  let A := ZFSet.sep (fun u ↦ ZFSet.pair x u ∈ T) h.order.P
  have ha : A ∈ K := hK.section_mem hk.2.2.1 hk.2.1 (hK.countable_subset hk.1 hc hx)
  have hd' : h.order.IsDense A := by
    intro r hr
    obtain ⟨s, hs, hsub, hR⟩ := hd x hx r hr
    exact ⟨s, ZFSet.mem_sep.mpr ⟨hs, ZFSet.mem_pairSep.mpr ⟨x, hx, s, hs, rfl, hR⟩⟩,
      h.le.mpr ⟨hs, hr, hsub⟩⟩
  obtain ⟨t, ht, hqt⟩ := hq A ha ZFSet.sep_subset hd'
  obtain ⟨_, _, _, _, he, hr⟩ := ZFSet.mem_pairSep.mp (ZFSet.mem_sep.mp ht).2
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
  exact hm x hx _ _ (h.le.mp hqt).2.2 hr

theorem combine (h : Run M D B) (hG : IsGeneric h.order G) (hp : p ∈ G) (hq : q ∈ G) :
    ∃ r ∈ G, p ⊆ r ∧ q ⊆ r := by
  obtain ⟨r, hr, hrp, hrq⟩ := hG.directed hp hq
  exact ⟨r, hr, (h.le.mp hrp).2.2, (h.le.mp hrq).2.2⟩

theorem generic_fn (h : Run M D B) (hG : IsGeneric h.order G) (hp : p ∈ G) (hq : q ∈ G) :
    IsFunction (p ∪ q) := by
  obtain ⟨r, hr, hrp, hrq⟩ := h.combine hG hp hq
  exact sub_function (h.legal.mp (hG.subset hr)).fn (union_inside hrp hrq)

end Run

end TopologyByExample.Forcing.VariableLadders
