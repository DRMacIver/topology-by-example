/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.VariableLadders.Combine

/-!
# Good extensions at all stages

Induct on the target stage, allowing an arbitrary good prefix.
Starting with the empty prefix gives a good condition extending
any prescribed condition in a suitable countable model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.VariableLadders

open TransitiveModel LadderPoset

open PPointLimit

variable {M : CTM.{u}} {D : Edges.{u}} {B b K θ p d w π F : ZFSet.{u}}

namespace Run

variable {h : Run M D B}

theorem Prepared.limit (hc : h.Prepared θ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K)
    (hl : IsLimitOrdinal b) (ih : ∀ c ∈ b, c ∈ K → h.Lifts K c) : h.Lifts K b := by
  intro a ha haK hab q hq hg r hrK hr hrq
  rcases ((stage_ord ha).subset_iff_eq_or_mem (stage_ord hb)).mp hab with rfl | ha'
  · exact extend_same hq hg hr hrq
  obtain ⟨η, H, ho, hqh⟩ := h.outer hc.model hq.mem
  have hs : h.State K H b a q r := ⟨ha', haK, hqh, hq, hg, hrK, hr, hrq⟩
  obtain ⟨_, _, _, _, hm⟩ := hc.march ho hb hbK hl ih hs
  exact hm.finish hc ho hb

theorem Prepared.lifts (hc : h.Prepared θ K) (hb : b ∈ stages M.carrier) (hbK : b ∈ K) :
    h.Lifts K b := by
  induction b using ZFSet.inductionOn with
  | h b ih =>
  have hprior (c) (hcb : c ∈ b) (hcK : c ∈ K) := ih _ hcb (earlier_stage hb hcb) hcK
  by_cases h0 : b = ∅
  · intro a ha _ hab q hq hg r _ hr hrq
    have he := (ZFSet.eq_empty a).mpr fun x hx ↦ ZFSet.notMem_empty _ (h0 ▸ hab hx)
    obtain rfl := he.trans h0.symm
    exact extend_same hq hg hr hrq
  by_cases hsucc : ∃ c ∈ b, b = insert c c
  · obtain ⟨c, hcb, he⟩ := hsucc
    have hcK : c ∈ K := by
      have hmem := hc.model.sUnion_mem hbK
      rwa [he, sUnion_insert_self ((stage_ord hb).mem hcb)] at hmem
    exact hc.successor hb hbK he (hprior c hcb hcK)
  exact hc.limit hb hbK ⟨stage_ord hb, h0, fun c hcb ↦ Classical.byContradiction fun hn ↦
    hsucc ⟨c, hcb, (eq_succ_of_notMem (stage_ord hb) hcb hn).symm⟩⟩ hprior

end Run

theorem Decoded.good_extension (hD : Decoded M.carrier d w π F D)
    (hg : Guide M.carrier d w π) (h : Run M D B) (hp : p ∈ h.order.P)
    (xs : List ZFSet.{u}) (hxs : ∀ x ∈ xs, x ∈ M.carrier) :
    ∃ θ K, Model M.carrier θ K ∧ (∀ x ∈ xs, x ∈ K) ∧ Model.height M.carrier K ∈ D.E ∧
      ∃ q ∈ h.order.P, p ⊆ q ∧ h.Good K (aleph2In M.carrier) q := by
  obtain ⟨z, hz, hc⟩ := h.projects.and (h.bounded.and h.fills)
  have hp' := h.legal.mp hp
  have ha := aleph2In_mem (M := M.carrier)
  obtain ⟨θ, K, hK, hk, he, h0⟩ := hD.exists_good h hg (z :: p :: aleph2In M.carrier :: xs)
    (by simpa [hz, hp'.mem, ha] using hxs)
  simp only [List.forall_mem_cons] at hk
  obtain ⟨hzK, hpK, haK, hl⟩ := hk
  obtain ⟨ht, hb, hf⟩ := hc θ K hK hzK
  have hm : h.Prepared θ K := ⟨hK, he, ht, hb, hf⟩
  have hsub : (∅ : ZFSet.{u}) ⊆ aleph2In M.carrier := fun _ hx ↦ (ZFSet.notMem_empty _ hx).elim
  have hstage := under_stage last_stage ZFSet.isOrdinal_empty hsub
  have h0K := (ZFSet.mem_inter.mp (height_positive hK hpK)).1
  have hpart := empty_of_zero (h.part_legal hstage hp).sub
  obtain ⟨q, hq, hq', _, hs⟩ := hm.lifts last_stage haK _ hstage h0K hsub _
    Edges.Legal.empty h0 _ hpK hp' (by rw [hpart])
  exact ⟨θ, K, hK, hl, he, q, h.legal.mpr hq, hs, hq'⟩

end TopologyByExample.Forcing.VariableLadders
