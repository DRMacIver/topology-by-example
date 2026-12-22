/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
import TopologyByExample.Forcing.Internal.ElementarySeparation
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Unbounded tables in a two-step extension

For each threshold take the dense set of first and second coordinates
witnessing a larger index. Its quotient is dense, giving unboundedness
of the whole quotient table.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.LaverHitting.Successor

open TransitiveModel PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {θ N A F m : ZFSet.{u}}

private theorem tail_mem (h : Model V θ N) (ha : A ∈ N) (hf : F ∈ N)
    (hm : m ∈ ZFSet.omega) :
    ZFSet.sep (fun x ↦ ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair x i ∈ F) A ∈ N := by
  have hw := elemSubmodel_omega_mem h.mem h.regular h.omega h.elem.2.2 ⟨_, ha⟩
  have hm' := elemSubmodel_omega_subset h.mem h.regular h.omega h.elem.2.2 ⟨_, ha⟩ hm
  refine elemSubmodel_sep_mem_of_pureDelta0 h.mem h.regular h.omega h.elem ha
    (PureDelta0.bex 1 ((PureDelta0.mem 3 0).and (PureDelta0.pair_mem 1 0 4)))
    [ZFSet.omega, m, F] ?_ fun _ _ ↦ Iff.rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl | rfl) <;> assumption

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)

/-- Evaluating the swapped table gives a table in the generic submodel.
Each entry comes from a two-step condition with first coordinate in the generic. -/
theorem quotient (h : Model M.carrier θ N) (ho : P.one ∈ N) (ha : twoStepP M P Q ∈ N)
    (hf : F ∈ N) (hs : F ⊆ ZFSet.prod (twoStepP M P Q) ZFSet.omega)
    (hu : UnboundedTable (twoStepPoset M P Q) F)
    {K : Set ZFSet.{u}} (hk : IsGeneric P K) :
    ∃ E ∈ genericSubmodel P N K, UnboundedTable (Q.eval hk) E ∧
      ∀ a i, ZFSet.pair a i ∈ E →
        ∃ p ∈ K, ∃ b, ZFSet.pair (ZFSet.pair p b) i ∈ F ∧ val K b = a := by
  obtain ⟨Y, hy, hyi⟩ := swap_mem h hf ho fun x hx ↦ by
    obtain ⟨z, hz, i, -, rfl⟩ := ZFSet.mem_prod.mp (hs hx)
    obtain ⟨p, -, b, -, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
    exact ⟨p, b, i, rfl⟩
  have hn : IsName P.P Y := isName_iff.mpr fun z hz ↦ by
    obtain ⟨p, b, i, hfi, rfl⟩ := (hyi z).mp hz
    obtain ⟨hp, hb, -⟩ := mem_twoStepP.mp (ZFSet.pair_mem_prod.mp (hs hfi)).1
    exact ⟨_, p, rfl, hp, isName_opairName P.one_mem_P (Q.B_names _ hb)
      (isName_check P.one_mem_P _)⟩
  refine ⟨val K Y, (mem_genericSubmodel_iff P hk.one_mem).mpr ⟨Y, hy, hn, rfl⟩, ?_, ?_⟩
  · intro R hr m hm
    let D := ZFSet.sep (fun x ↦ ∃ i ∈ ZFSet.omega, m ∈ i ∧ ZFSet.pair x i ∈ F)
      (twoStepP M P Q)
    have hd : D ∈ N := tail_mem h ha hf hm
    have hden : (twoStepPoset M P Q).IsDense D := by
      intro u hu'
      obtain ⟨i, hi, hmi, v, hv, hvu, he⟩ := hu u hu' m hm
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, i, hi, hmi, he⟩, hvu⟩
    obtain ⟨d, -, -, -, -, hd', hdq⟩ :=
      twoStep_swapDense_name M P Q h.mem h.regular h.omega h.elem hd ZFSet.sep_subset hden
    obtain ⟨a, ha', har⟩ := (hdq K hk).2 R hr
    obtain ⟨b, p, hbp, hp, rfl⟩ := mem_val.mp ha'
    obtain ⟨_, _, hz, he⟩ := (hd' _).mp hbp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, i, hi, hmi, hfi⟩ := ZFSet.mem_sep.mp hz
    refine ⟨i, hi, hmi, _, har.mem_left, har, mem_val.mpr ⟨_, _, (hyi _).mpr
      ⟨_, _, i, hfi, rfl⟩, hp, ?_⟩⟩
    rw [val_opairName hk.one_mem, val_check hk.one_mem]
  intro a i hai
  obtain ⟨t, p, htp, hp, he⟩ := mem_val.mp hai
  obtain ⟨_, b, j, hfi, hz⟩ := (hyi _).mp htp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
  rw [val_opairName hk.one_mem, val_check hk.one_mem] at he
  obtain ⟨hba, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, hp, b, hfi, hba⟩

end TopologyByExample.Forcing.LaverHitting.Successor
