/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Rows.Iterand
public import TopologyByExample.Forcing.LaverHitting.SuccessorSwap
import TopologyByExample.Forcing.Internal.ElementarySeparation
import all TopologyByExample.Forcing.Iteration.CountableSupport

/-!
# Row tables in a two-step extension

For each row take the dense set of first and second coordinates witnessing
an index in that row. Its quotient is dense, so the quotient table meets
every row of the relation named on the first coordinate.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

universe u

namespace TopologyByExample.Forcing.IndexedRows.Successor

open TransitiveModel PPointLimit
open LaverHitting.Successor (swap_mem)

variable {M : CTM.{u}} {P : ForcingPoset M.carrier} (Q : ForcedPosetData M P)
  {J θ N E F ε u : ZFSet.{u}}

/-- The first coordinate of a two-step condition enters i in row m. -/
def PairRow (P : ForcingPoset M.carrier) (E u m i : ZFSet.{u}) : Prop :=
  ∃ p b, u = ZFSet.pair p b ∧ InRow P E p m i

/-- Below each two-step condition F has an index in each row named by E. -/
def TwoTable (J : ZFSet.{u}) (E F : ZFSet.{u}) : Prop :=
  ∀ u ∈ twoStepP M P Q, ∀ m ∈ J, ∃ i ∈ ZFSet.omega, ∃ v ∈ twoStepP M P Q,
    (twoStepPoset M P Q).Le v u ∧ PairRow P E v m i ∧ ZFSet.pair v i ∈ F

private theorem row_mem {m : ZFSet.{u}} (hE : E ∈ M.carrier) (hf : F ∈ M.carrier)
    (hm : m ∈ M.carrier) :
    ZFSet.sep (fun x ↦ ∃ i ∈ ZFSet.omega, PairRow P E x m i ∧ ZFSet.pair x i ∈ F)
      (twoStepP M P Q) ∈ M.carrier := by
  have hP := P.P_mem
  have hl := P.le_mem
  have hw : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  refine sep_mem_of_definable (((PureDelta0.bex 1 ((PureDelta0.bex_pair 1 (PureDelta0.bex 7
      ((PureDelta0.pair_mem 2 0 9).and (pureDelta0_triple 0 6 3 10)))).and
        (PureDelta0.pair_mem 1 0 4))).toDefinable1
    [ZFSet.omega, m, F, P.P, P.le, E] ?_).of_iff fun _ _ ↦ Iff.rfl) (twoStepPoset M P Q).P_mem
  simp only [List.mem_cons, List.not_mem_nil, or_false]
  rintro _ (rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption

/-- The second coordinates of a dense set of two-step conditions whose first coordinates belong
to the generic filter are dense. -/
private theorem swap_dense {D : ZFSet.{u}} (hd : D ∈ M.carrier) (hs : D ⊆ twoStepP M P Q)
    (hden : (twoStepPoset M P Q).IsDense D) :
    ∃ d, (∀ z, z ∈ d ↔ ∃ a b, ZFSet.pair a b ∈ D ∧ z = ZFSet.pair b a) ∧
      ∀ G (hG : IsGeneric P G), (Q.eval hG).IsDense (val G d) := by
  obtain ⟨θ, hθ, hr, hl, hh⟩ :=
    exists_regular_uncountable_cardinal_with (singleton_mem hd)
  have tr := heredCardLtIn_isTransitive hθ hr.1
  obtain ⟨N, -, hn, he⟩ := exists_countable_elemSubmodel (heredCardLtIn_mem hθ) (singleton_mem hd)
    (fun _ hi ↦ tr _ hh hi) (isCountableIn_singleton hd)
  obtain ⟨d, -, -, -, -, hd', hdq⟩ := twoStep_swapDense_name M P Q hθ hr
    (hr.1.1.isTransitive.mem_trans omega_mem_aleph1In hl) he (hn (ZFSet.mem_singleton.mpr rfl))
    hs hden
  exact ⟨d, hd', fun G hG ↦ (hdq G hG).2⟩

/-- Evaluating the swapped table gives a table in the generic submodel.
Each entry comes from a two-step condition with first coordinate in the generic. -/
theorem quotient (h : Model M.carrier θ N) (ho : P.one ∈ N) (hj : J ∈ M.carrier)
    (hE : E ∈ M.carrier)
    (hf : F ∈ N) (hs : F ⊆ ZFSet.prod (twoStepP M P Q) ZFSet.omega) (hu : TwoTable Q J E F)
    {K : Set ZFSet.{u}} (hk : IsGeneric P K)
    (hε : ∀ m ∈ J, ∀ i ∈ ZFSet.omega, ZFSet.pair m i ∈ val K ε ↔
      ∃ c ∈ K, ZFSet.pair c (ZFSet.pair m i) ∈ E) :
    ∃ Z ∈ genericSubmodel P N K, SetTable J (Q.eval hk) (val K ε) Z ∧
      ∀ a i, ZFSet.pair a i ∈ Z →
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
    let D := ZFSet.sep (fun x ↦ ∃ i ∈ ZFSet.omega, PairRow P E x m i ∧ ZFSet.pair x i ∈ F)
      (twoStepP M P Q)
    have hd : D ∈ M.carrier := row_mem Q hE (h.trans hf) (M.model.trans hj hm)
    have hden : (twoStepPoset M P Q).IsDense D := by
      intro u hu'
      obtain ⟨i, hi, v, hv, hvu, hrow, he⟩ := hu u hu' m hm
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, i, hi, hrow, he⟩, hvu⟩
    obtain ⟨d, hd', hdq⟩ := swap_dense Q hd ZFSet.sep_subset hden
    obtain ⟨a, ha', har⟩ := hdq K hk R hr
    obtain ⟨b, p, hbp, hp, rfl⟩ := mem_val.mp ha'
    obtain ⟨_, _, hz, he⟩ := (hd' _).mp hbp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨-, i, hi, ⟨_, _, he', c, hc, hpc, hce⟩, hfi⟩ := ZFSet.mem_sep.mp hz
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he'
    refine ⟨i, hi, (hε m hm i hi).mpr ⟨c, hk.upward hp hc hpc, hce⟩, _, har.mem_left, har,
      mem_val.mpr ⟨_, _, (hyi _).mpr ⟨_, _, i, hfi, rfl⟩, hp, ?_⟩⟩
    rw [val_opairName hk.one_mem, val_check hk.one_mem]
  intro a i hai
  obtain ⟨t, p, htp, hp, he⟩ := mem_val.mp hai
  obtain ⟨_, b, j, hfi, hz⟩ := (hyi _).mp htp
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hz
  rw [val_opairName hk.one_mem, val_check hk.one_mem] at he
  obtain ⟨hba, rfl⟩ := ZFSet.pair_inj.mp he
  exact ⟨_, hp, b, hfi, hba⟩

end TopologyByExample.Forcing.IndexedRows.Successor
