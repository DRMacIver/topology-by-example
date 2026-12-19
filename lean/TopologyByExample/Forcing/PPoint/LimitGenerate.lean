/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitColour

/-!
# Ultrafilter generation from dense decisions

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V] {Q : ForcingPoset V}
  {τ D E U i q : ZFSet.{u}}

private theorem decisions_of_name (Q : ForcingPoset V) (hτ : τ ∈ V) :
    ∃ D E, Decisions Q D E ∧ ∀ p i, ZFSet.pair p i ∈ D ↔
      i ∈ ZFSet.omega ∧ ForcesMem Q p (check Q.one i) τ := by
  have ht := TransitiveModel.trans (M := V)
  have hw : ZFSet.omega.{u} ∈ V := TransitiveModel.omega_mem
  let Y (p i) := ForcesMem Q p (check Q.one i) τ
  let N (p i) := ∀ q ∈ Q.P, Q.Le q p → ¬ Y q i
  have hf := ((definable3_forcesMem Q).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hτ
  have hY : Definable2 V Y := by
    refine (DefinablePred.ex (((definable2_check Q.one_mem).reindex
      (fun | 0 => 2 | _ => 0)).and (hf.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
    change (∃ c ∈ V, c = check Q.one (ρ 1) ∧ ForcesMem Q (ρ 0) c τ) ↔ _
    exact ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf, fun h ↦ ⟨_, check_mem Q.one_mem (hρ 1), rfl, h⟩⟩
  have hN : Definable2 V N := DefinablePred.ball_const ht Q.P_mem
    ((Q.delta0_le 0 1).toDefinable.imp (hY.reindex (fun | 0 => 0 | _ => 2)).not)
  have hiff (R : ZFSet.{u} → ZFSet.{u} → Prop) (p i) :
      ZFSet.pair p i ∈ ZFSet.pairSep R Q.P ZFSet.omega ↔ p ∈ Q.P ∧ i ∈ ZFSet.omega ∧ R p i := by
    constructor
    · intro h
      obtain ⟨_, hp, _, hi, he, h⟩ := ZFSet.mem_pairSep.mp h
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨hp, hi, h⟩
    exact fun ⟨hp, hi, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hp, _, hi, rfl, h⟩
  refine ⟨_, _, ⟨⟨TransitiveModel.pairSep_mem hY Q.P_mem hw, ?_⟩,
    ⟨TransitiveModel.pairSep_mem hN Q.P_mem hw, ?_⟩, ?_, ?_⟩, ?_⟩
  · intro p r i hpr h
    obtain ⟨-, hi, hf⟩ := (hiff Y _ _).mp h
    exact (hiff Y _ _).mpr ⟨hpr.mem_left, hi, ForcesMem.mono hf hpr⟩
  · intro p r i hpr h
    obtain ⟨-, hi, hn⟩ := (hiff N _ _).mp h
    exact (hiff N _ _).mpr ⟨hpr.mem_left, hi, fun _ hq h ↦ hn _ hq (h.trans hpr)⟩
  · intro r i hy hn
    obtain ⟨hr, -, hf⟩ := (hiff Y _ _).mp hy
    exact ((hiff N _ _).mp hn).2.2 r hr (Q.le_refl _ hr) hf
  · intro r i hr hi
    by_cases h : N r i
    · exact ⟨r, Q.le_refl _ hr, .inr ((hiff N _ _).mpr ⟨hr, hi, h⟩)⟩
    unfold N at h
    push Not at h
    obtain ⟨q, hq, hqr, hf⟩ := h
    exact ⟨q, hqr, .inl ((hiff Y _ _).mpr ⟨hq, hi, hf⟩)⟩
  intro p i
  rw [hiff]
  exact ⟨And.right, fun h ↦ ⟨h.2.mem_P, h⟩⟩

private def DenseOn (Q : ForcingPoset V) (D q A : ZFSet.{u}) :=
  ∀ i ∈ A, ∀ v ∈ Q.P, Q.Le v q → ∃ w ∈ Q.P, Q.Le w v ∧ ZFSet.pair w i ∈ D

private theorem definable_denseOn (Q : ForcingPoset V) (hD : D ∈ V) :
    Definable2 V (DenseOn Q D) := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  exact (Delta0Pred.ball ht 1 (Delta0Pred.ball_const ht Q.P_mem
    ((Q.delta0_le 0 2).imp (Delta0Pred.bex_const ht Q.P_mem
      ((Q.delta0_le 0 1).and (Delta0Pred.pair_mem_const ht he hD 0 2)))))).toDefinable

private theorem DenseOn.meets {G : Set ZFSet.{u}} {A : ZFSet.{u}}
    (h : DenseOn Q D q A) (hD : D ∈ V) (hA : A ⊆ ZFSet.omega)
    (hG : IsGeneric Q G) (hq : q ∈ G) (hi : i ∈ A) : ∃ w ∈ G, ZFSet.pair w i ∈ D := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hd : Definable1 V (fun w ↦ ZFSet.pair w i ∈ D) :=
    ((Delta0Pred.pair_mem_const ht he hD 1 0).spec
      (ht TransitiveModel.omega_mem (hA hi))).toDefinable
  obtain ⟨w, hw, hd, -⟩ := hG.meets_definable_denseBelow hq hd (h i hi)
  exact ⟨w, hw, hd⟩

/-- To preserve a ground ultrafilter, it suffices to find below each condition
a refinement deciding a filter member homogeneously, bit by bit. -/
theorem generates_of_decisions {M : CTM.{u}} {Q : ForcingPoset M.carrier}
    {U : ZFSet.{u}} (hu : IsPPointIn M.carrier U)
    (hd : ∀ D E, Decisions Q D E → ∀ r ∈ Q.P, ∃ q, Q.Le q r ∧ ∃ A ∈ U,
      (∀ i ∈ A, ∀ v, Q.Le v q → ∃ w, Q.Le w v ∧ ZFSet.pair w i ∈ D) ∨
      (∀ i ∈ A, ∀ v, Q.Le v q → ∃ w, Q.Le w v ∧ ZFSet.pair w i ∈ E))
    {G : Set ZFSet.{u}} (hG : IsGeneric Q G) : Generates (M.extend _ hG).carrier U := by
  rintro _ ⟨τ, hτ, hn, rfl⟩ _
  obtain ⟨D, E, hh, he⟩ := decisions_of_name Q hτ
  have ht := M.model.trans
  let R (q) := ∃ A ∈ U, DenseOn Q D q A ∨ DenseOn Q E q A
  have hR : Definable1 M.carrier R := DefinablePred.bex_const ht hu.mem
    (((definable_denseOn Q hh.yes.mem).or (definable_denseOn Q hh.no.mem)).reindex
      (fun | 0 => 1 | _ => 0))
  obtain ⟨q, hq, ⟨A, ha, h⟩, -⟩ := hG.meets_definable_denseBelow hG.one_mem hR
    fun r hr _ ↦ by
      obtain ⟨q, hqr, A, ha, h⟩ := hd D E hh r hr
      refine ⟨q, hqr.mem_left, hqr, A, ha, ?_⟩
      rcases h with h | h
      · refine .inl fun i hi v _ hv ↦ ?_
        obtain ⟨w, hw, h⟩ := h i hi v hv
        exact ⟨w, hw.mem_left, hw, h⟩
      refine .inr fun i hi v _ hv ↦ ?_
      obtain ⟨w, hw, h⟩ := h i hi v hv
      exact ⟨w, hw.mem_left, hw, h⟩
  have hiff (i) (hi : i ∈ A) : i ∈ val G τ ↔ ∃ w ∈ G, ZFSet.pair w i ∈ D := by
    have hiw := hu.subset ha hi
    have h := truth_mem hG (check_mem Q.one_mem (ht TransitiveModel.omega_mem hiw)) hτ
      (isName_check Q.one_mem_P _) hn
    rw [val_check hG.one_mem] at h
    exact h.trans (exists_congr fun w ↦ and_congr_right fun _ ↦ by
      rw [he, and_iff_right hiw])
  refine ⟨A, ha, ?_⟩
  rcases h with h | h
  · exact .inl fun i hi ↦ (hiff _ hi).mpr (h.meets hh.yes.mem (hu.subset ha) hG hq hi)
  right
  ext i
  rw [ZFSet.mem_inter, iff_false_intro (ZFSet.notMem_empty i), iff_false]
  rintro ⟨hi, hx⟩
  obtain ⟨s, hs, hsD⟩ := (hiff _ hi).mp hx
  obtain ⟨t, ht, htE⟩ := h.meets hh.no.mem (hu.subset ha) hG hq hi
  obtain ⟨_, _, hws, hwt⟩ := hG.directed hs ht
  exact hh.disjoint (hh.yes.mono hws hsD) (hh.no.mono hwt htE)

end TopologyByExample.Forcing.PPointLimit
