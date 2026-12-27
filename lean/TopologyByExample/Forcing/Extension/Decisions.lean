/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Extension.Model
public import TopologyByExample.Forcing.Forces.AtomicDefinable
public import TopologyByExample.Forcing.Forces.Truth

/-!
# Deciding membership of ground model elements

Let `Y` be a set of a generic extension `M[G]` and let `Z ∈ M`. Then there is a relation `E ∈ M`
between conditions and members of `Z` such that a member `z` of `Z` belongs to `Y` if and only if
some condition in `G` is related to `z`; conditions which extend a condition related to `z` are
related to `z`. The relation says that the condition forces `ž` to belong to a name for `Y`. For
many applications it is enough to work with this relation in place of the name.

This file was written by Claude (Anthropic's AI model) and Gemini (Google's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Definability of "`p` forces `x̌ ∈ τ`" for a fixed name `τ`. -/
theorem definable2_forcesCheckMem {M : Set ZFSet.{u}} [TransitiveModel M] (poset : ForcingPoset M)
    {τ : ZFSet.{u}} (hτM : τ ∈ M) :
    Definable2 M (fun q y => ForcesMem poset q (check poset.one y) τ) := by
  have hf := ((definable3_forcesMem poset).reindex (fun | 0 => 1 | 1 => 2 | _ => 0)).spec hτM
  refine (DefinablePred.ex (((definable2_check poset.one_mem).reindex
    (fun | 0 => 2 | _ => 0)).and (hf.reindex (fun | 0 => 1 | _ => 0)))).of_iff fun ρ hρ ↦ ?_
  change (∃ c ∈ M, c = check poset.one (ρ 1) ∧ ForcesMem poset (ρ 0) c τ) ↔ _
  exact ⟨fun ⟨_, _, rfl, hf⟩ ↦ hf, fun h ↦ ⟨_, check_mem poset.one_mem (hρ 1), rfl, h⟩⟩

/-- Definability of "`x ∈ X` and `p` forces `x̌ ∈ τ`". -/
theorem definable3_forcesMem_check (M : CTM.{u}) (P : ForcingPoset M.carrier)
    {X : ZFSet.{u}} (hXM : X ∈ M.carrier) :
    Definable3 M.carrier (fun p τ x => x ∈ X ∧ ForcesMem P p (check P.one x) τ) := by
  have : TransitiveModel M.carrier := M.model
  have hTrans := TransitiveModel.trans (M := M.carrier)
  refine ((Delta0Pred.mem_const hXM 2).toDefinable.and
    (DefinablePred.bex_const hTrans (dom_mem (check_mem P.one_mem hXM))
      (((definable2_check P.one_mem).reindex (fun | 0 => 3 | 1 => 0 | n => n)).and
        ((definable3_forcesMem P).reindex (fun | 0 => 1 | 1 => 0 | 2 => 2 | n => n))))).of_iff
    fun ρ _ => ?_
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  refine and_congr_right fun hxX => ?_
  exact ⟨fun ⟨_, _, hEq, hF⟩ => hEq ▸ hF,
    fun hF => ⟨check P.one (ρ 2), mem_dom_check_iff.mpr ⟨ρ 2, hxX, rfl⟩, rfl, hF⟩⟩

/-- Membership of the elements of `Z` in a set of a generic extension is decided by a relation
between conditions and elements of `Z` which belongs to the ground model. -/
theorem exists_decisions (M : CTM.{u}) (P : ForcingPoset M.carrier) {G : Set ZFSet.{u}}
    (hG : IsGeneric P G) {Y Z : ZFSet.{u}} (hY : Y ∈ (M.extend P hG).carrier)
    (hZ : Z ∈ M.carrier) :
    ∃ E ∈ M.carrier,
      (∀ p q z, P.Le q p → ZFSet.pair p z ∈ E → ZFSet.pair q z ∈ E) ∧
      ∀ z ∈ Z, z ∈ Y ↔ ∃ p ∈ G, ZFSet.pair p z ∈ E := by
  obtain ⟨σ, hσ, hσn, rfl⟩ := hY
  let R (p z : ZFSet.{u}) := z ∈ Z ∧ ForcesMem P p (check P.one z) σ
  have hR : Definable2 M.carrier R :=
    (((definable3_forcesMem_check M P hZ).reindex
      (fun | 0 => 1 | 1 => 0 | n => n)).spec hσ).of_iff fun _ _ ↦ Iff.rfl
  have hmem (p z : ZFSet.{u}) :
      ZFSet.pair p z ∈ ZFSet.pairSep R P.P Z ↔ p ∈ P.P ∧ z ∈ Z ∧ R p z := by
    rw [ZFSet.mem_pairSep]
    exact ⟨fun ⟨a, ha, b, hb, he, h⟩ ↦ by
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨ha, hb, h⟩, fun ⟨ha, hb, h⟩ ↦ ⟨p, ha, z, hb, rfl, h⟩⟩
  refine ⟨ZFSet.pairSep R P.P Z, pairSep_mem hR P.P_mem hZ, fun p q z hqp h ↦ ?_,
    fun z hz ↦ ?_⟩
  · obtain ⟨-, hz, -, h⟩ := (hmem p z).mp h
    exact (hmem q z).mpr ⟨hqp.mem_left, hz, hz, h.mono hqp⟩
  · have ht := truth_mem hG (check_mem P.one_mem (M.model.trans hZ hz)) hσ
      (isName_check P.one_mem_P z) hσn
    rw [val_check hG.one_mem] at ht
    exact ht.trans ⟨fun ⟨p, hp, h⟩ ↦ ⟨p, hp, (hmem p z).mpr ⟨hG.subset hp, hz, hz, h⟩⟩,
      fun ⟨p, hp, h⟩ ↦ ⟨p, hp, ((hmem p z).mp h).2.2.2⟩⟩

end TopologyByExample.Forcing
