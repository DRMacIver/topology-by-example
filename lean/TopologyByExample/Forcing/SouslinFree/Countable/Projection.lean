/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.SouslinFree.Countable.Iteration
import TopologyByExample.Forcing.Internal.ElementarySeparation

/-!
# Projecting a row table to a prefix

Below the restriction of a continuation r, the possible indices witnessed
by extensions of r form a row table. A master condition allows the
continuation witnessing the selected index to be chosen in the elementary
submodel.

The argument adapts the proof for the hitting sets of the Laver model written by Codex
(OpenAI's AI model) under the direction of David R. MacIver.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.IndexedRows

open PPointLimit TransitiveModel
open LaverHitting (reflect_relation)

variable {M : CTM.{u}} {J κ k l β θ N E A D X r s t q i : ZFSet.{u}} {S : CSIterSpec M κ}
  {hβ : β ∈ insert κ κ} {hk : k ∈ insert κ κ} {hl : l ∈ insert κ κ}

/-- Conditions at stage k which guarantee that a given continuation
can still be extended to witness i in D. -/
def projection (S : CSIterSpec M κ) {k β : ZFSet.{u}} (hk : k ∈ insert κ κ)
    (hβ : β ∈ insert κ κ) (r D : ZFSet.{u}) :=
  ZFSet.pairSep (fun t i ↦ ∃ u ∈ (P S hβ).P, (P S hβ).Le u r ∧ ZFSet.pair u i ∈ D ∧
    (P S hk).Le t (restrict u k)) (P S hk).P ZFSet.omega

theorem pair_projection :
    ZFSet.pair t i ∈ projection S hk hβ r D ↔
      t ∈ (P S hk).P ∧ i ∈ ZFSet.omega ∧ ∃ u ∈ (P S hβ).P, (P S hβ).Le u r ∧
        ZFSet.pair u i ∈ D ∧ (P S hk).Le t (restrict u k) := by
  constructor
  · intro h
    obtain ⟨_, ht, _, hi, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨ht, hi, h⟩
  exact fun ⟨ht, hi, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, ht, _, hi, rfl, h⟩

theorem projection_mem (hm : Model M.carrier θ N) (hkN : k ∈ N)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hK : (P S hk).P ∈ N) (hKl : (P S hk).le ∈ N) (hr : r ∈ N) (hd : D ∈ N) :
    projection S hk hβ r D ∈ N := by
  let Q := P S hβ
  let K := P S hk
  have hω := elemSubmodel_omega_mem hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩
  have hdef : Definable2 M.carrier (fun t i ↦ ∃ u ∈ Q.P, Q.Le u r ∧ ZFSet.pair u i ∈ D ∧
      K.Le t (restrict u k)) :=
    DefinablePred.bex_const M.model.trans Q.P_mem
      ((((Q.delta0_le 1 0).spec (hm.trans hr)).toDefinable).and
        ((Delta0Pred.pair_mem_const M.model.trans nonempty (hm.trans hd) 0 2).toDefinable.and
          (((definable_le_res K).reindex (fun | 0 => 2 | 1 => 1 | _ => 0)).spec (hm.trans hkN))))
  let ρ : ℕ → ZFSet.{u} := fun
    | 0 => Q.P | 1 => Q.le | 2 => K.P | 3 => K.le | 4 => r | 5 => D | _ => k
  have hρ (j) : ρ j ∈ N := by
    rcases j with _ | _ | _ | _ | _ | _ | _ <;> assumption
  refine reflect_relation hm.mem hm.regular hm.omega hm.elem.2.2 hK hω hdef
    (PureDelta0.bex 2 ((PureDelta0.pair_mem 0 7 4).and ((PureDelta0.pair_mem 0 1 8).and
      (PureDelta0.bex 5 ((pureDelta0_isRestrict 0 1 10).and
        (PureDelta0.pair_mem 3 0 7)))))).toPureFormula hρ ?_
  intro t _ i _
  refine exists_congr fun u ↦ and_congr_right fun hu ↦ and_congr Iff.rfl
    (and_congr Iff.rfl ?_)
  exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, res_mem hk hu, rfl, h⟩⟩

theorem projection_meets (hE : Rows J S hk N E) (hkb : k ⊆ β) (hr : r ∈ (P S hβ).P)
    (hu : RowTable J (P S hβ) E D) (ht : (P S hk).Le t (restrict r k)) :
    ¬ MissesAt J (P S hk) E (projection S hk hβ r D) t := by
  rintro ⟨m, hm, h⟩
  obtain ⟨hv, he, hvr, _⟩ := csIterConcat_props S hk hβ hkb ht.mem_left hr ht
  obtain ⟨i, hi, u, hu', huv, hrow, hd⟩ := hu _ hv m hm
  have hle := csIter_le_restrict S hk hβ huv
  rw [he] at hle
  exact h i hi _ hle.mem_left hle (hE.proj hβ hrow)
    (pair_projection.mpr ⟨hle.mem_left, hi, u, hu', huv.trans hvr, hd, .refl hle.mem_left⟩)

private theorem internal_column {Q : ForcingPoset M.carrier} (hm : Model M.carrier θ N)
    (hp : Q.P ∈ N) (hl : Q.le ∈ N) (hd : D ∈ N) (hi : i ∈ ZFSet.omega)
    (hg : IsNGenericIn M.carrier Q N q) (ht : Q.Le t q)
    (hmono : ∀ v, Q.Le v t → ZFSet.pair v i ∈ D) :
    ∃ a ∈ N, ZFSet.pair a i ∈ D ∧ Q.Compat t a := by
  let A := ZFSet.sep (fun a ↦ ZFSet.pair a i ∈ D ∨
    ∀ v ∈ Q.P, Q.Le v a → ZFSet.pair v i ∉ D) Q.P
  have hi' := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hp⟩ hi
  have ha : A ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hp
      ((PureDelta0.pair_mem 0 1 2).or
      (PureDelta0.ball 3 ((PureDelta0.pair_mem 0 1 5).imp
        (PureDelta0.pair_mem 0 2 3).not))) [i,D,Q.P,Q.le] ?_ fun _ _ ↦ Iff.rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false]
    rintro _ (rfl | rfl | rfl | rfl) <;> assumption
  have hu : Q.IsDense A := by
    intro a hpa
    by_cases he : ∃ v ∈ Q.P, Q.Le v a ∧ ZFSet.pair v i ∈ D
    · obtain ⟨v, hv, hva, hd'⟩ := he
      exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, .inl hd'⟩, hva⟩
    exact ⟨a, ZFSet.mem_sep.mpr ⟨hpa, .inr fun v hv hl' hd' ↦ he ⟨v, hv, hl', hd'⟩⟩, .refl hpa⟩
  obtain ⟨a, ha', v, hv, hvt, hva⟩ := hg.2 A ha ZFSet.sep_subset hu t ht
  obtain ⟨ha', haN⟩ := ZFSet.mem_inter.mp ha'
  refine ⟨a, haN, (ZFSet.mem_sep.mp ha').2.resolve_right ?_, v, hv, hvt, hva⟩
  exact fun hbad ↦ hbad v hv hva (hmono v hvt)

private theorem internal_label (hm : Model M.carrier θ N) (hkN : k ∈ N)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hK : (P S hk).P ∈ N) (hKl : (P S hk).le ∈ N) (hr : r ∈ N) (hd : D ∈ N)
    (ht : t ∈ N) (hh : ZFSet.pair t i ∈ projection S hk hβ r D) :
    ∃ s ∈ N, (P S hβ).Le s r ∧ ZFSet.pair s i ∈ D ∧ (P S hk).Le t (restrict s k) := by
  obtain ⟨_, hi, u, hu, hu'⟩ := pair_projection.mp hh
  have hi' := elemSubmodel_omega_subset hm.mem hm.regular hm.omega hm.elem.2.2 ⟨_, hP⟩ hi
  let Q := P S hβ
  let K := P S hk
  let A := ZFSet.sep (fun s ↦ Q.Le s r ∧ ZFSet.pair s i ∈ D ∧ K.Le t (restrict s k)) Q.P
  have ha : A ∈ N := by
    refine elemSubmodel_sep_mem_of_pureDelta0 hm.mem hm.regular hm.omega hm.elem hP
      ((PureDelta0.pair_mem 0 1 2).and
      ((PureDelta0.pair_mem 0 3 4).and (PureDelta0.bex 5
        ((pureDelta0_isRestrict 0 1 7).and (PureDelta0.pair_mem 8 0 9)))))
      [r,Q.le,i,D,K.P,k,t,K.le] ?_ ?_
    · simp only [List.mem_cons, List.not_mem_nil, or_false]
      rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl) <;> assumption
    intro s hs
    refine and_congr Iff.rfl (and_congr Iff.rfl ?_)
    exact ⟨fun ⟨_, _, he, h⟩ ↦ he ▸ h, fun h ↦ ⟨_, res_mem hk hs, rfl, h⟩⟩
  obtain ⟨s, hs, hh⟩ := hm.pick ha ⟨u, ZFSet.mem_sep.mpr ⟨hu, hu'⟩⟩
  exact ⟨s, hs, (ZFSet.mem_sep.mp hh).2⟩

/-- A prefix and a continuation jointly address the given requirement. -/
def Useful (J : ZFSet.{u}) {V : Set ZFSet.{u}} [TransitiveModel V] (Q : ForcingPoset V)
    (E X D t s : ZFSet.{u}) : Prop :=
  RowTable J Q E D → ∃ b ∈ Q.P, ∃ i ∈ ZFSet.omega, Q.Le t b ∧
    ZFSet.pair s i ∈ D ∧ ZFSet.pair b i ∈ X

theorem projected_choice (hm : Model M.carrier θ N) (hkb : k ⊆ β) (hkN : k ∈ N)
    (hP : (P S hβ).P ∈ N) (hL : (P S hβ).le ∈ N)
    (hK : (P S hk).P ∈ N) (hKl : (P S hk).le ∈ N) (hr : r ∈ N) (hd : D ∈ N)
    (hr' : r ∈ (P S hβ).P) (hg : IsNGenericIn M.carrier (P S hk) N q)
    (hE : Rows J S hk N E)
    (hguard : Guard J (P S hk) N E X q) (ht : (P S hk).Le t q)
    (htr : (P S hk).Le t (restrict r k)) :
    ∃ w, (P S hk).Le w t ∧ ∃ s ∈ N, (P S hβ).Le s r ∧
      (P S hk).Le w (restrict s k) ∧ Useful J (P S hβ) E X D w s := by
  by_cases hu : RowTable J (P S hβ) E D
  · let K := P S hk
    let Z := projection S hk hβ r D
    have he : Z ∈ N := projection_mem hm hkN hP hL hK hKl hr hd
    have hc := complete_submodel hm hE.index hK hKl hE.mem he
    obtain ⟨v, -, hvt, a, _, b, -, i, hi, hva, hvb, ha, hbx⟩ :=
      hguard _ hc (rowTable_complete hE.full Z) t ht.mem_left ht
    have hav : ZFSet.pair a i ∈ Z := (pair_complete.mp ha).2.2.resolve_right (by
      rintro ⟨m, hmw, h⟩
      exact projection_meets hE hkb hr' hu (hvt.trans htr) ⟨m, hmw,
        fun j hj x hx hxv ↦ h j hj x hx (hxv.trans hva)⟩)
    obtain ⟨_, _, u, hu', hur, hui, hau⟩ := pair_projection.mp hav
    have hmono (y) (hy : K.Le y v) : ZFSet.pair y i ∈ Z :=
      pair_projection.mpr ⟨hy.mem_left, hi, u, hu', hur, hui, (hy.trans hva).trans hau⟩
    obtain ⟨d, hdn, hdi, w, _, hwv, hwd⟩ := internal_column hm hK hKl he hi hg
      (hvt.trans ht) hmono
    obtain ⟨s, hs, hsr, hsi, hds⟩ := internal_label hm hkN hP hL hK hKl hr hd hdn hdi
    have hwb := lift_le hβ hkb (hwv.trans hvb)
    exact ⟨w, hwv.trans hvt, s, hs, hsr, hwd.trans hds, fun _ ↦
      ⟨b, hwb.mem_right, i, hi, hwb, hsi, hbx⟩⟩
  exact ⟨t, .refl ht.mem_left, r, hr, .refl hr', htr, fun h ↦ (hu h).elim⟩

end TopologyByExample.Forcing.IndexedRows
