/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Iteration.Iterand.Uniform

/-!
# Names for relations between the conditions of two iterands

Use the two given sets of names for conditions. The relation, given by
a uniform formula, has a name definable from the preceding forcing.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.Iterand

open TransitiveModel

variable {M : CTM.{u}} (I J : Iterand M) (F : OrderFormula M.carrier)
  {β P L z : ZFSet.{u}}

/-- Name for the relation specified by `F` on the two sets of names. -/
@[expose] def relationName (β P L : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.pairSep (fun z p ↦ ∃ σ ∈ I.names P L, ∃ τ ∈ J.names P L,
    z = opairName ∅ σ τ ∧ F.ForcesLe ∅ β P L p σ τ) (pairN (I.names P L) (J.names P L)) P

theorem mem_relationName : z ∈ I.relationName J F β P L ↔
    ∃ σ ∈ I.names P L, ∃ τ ∈ J.names P L, ∃ p ∈ P,
      z = ZFSet.pair (opairName ∅ σ τ) p ∧ F.ForcesLe ∅ β P L p σ τ := by
  rw [relationName, ZFSet.mem_pairSep]
  constructor
  · rintro ⟨_, -, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩
    exact ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
  · rintro ⟨σ, hσ, τ, hτ, p, hp, rfl, h⟩
    exact ⟨_, mem_pairN.mpr ⟨σ, hσ, τ, hτ, rfl⟩, p, hp, rfl, σ, hσ, τ, hτ, rfl, h⟩

theorem relationName_mem (hβ : β ∈ M.carrier) (hP : P ∈ M.carrier) (hL : L ∈ M.carrier) :
    I.relationName J F β P L ∈ M.carrier := by
  have hA := I.names_mem hP hL
  have hB := J.names_mem hP hL
  have hd := (F.definable_forcesLe (empty_mem M.carrier)).reindex
    (fun | 0 => 0 | 1 => 1 | 2 => 2 | 3 => 6 | 4 => 4 | _ => 3)
  refine pairSep_mem ?_ (pairN_mem hA hB) hP
  exact DefinablePred.bex_const trans hA (DefinablePred.bex_const trans hB
    (((definable3_opairName (empty_mem M.carrier)).reindex
      (fun | 0 => 1 | 1 => 0 | _ => 2)).and (((hd.spec hβ).spec hP).spec hL)))

theorem definable_relationName :
    DefinablePred M.carrier fun ρ ↦ ρ 3 = I.relationName J F (ρ 0) (ρ 1) (ρ 2) := by
  apply eq_value (I.relationName_mem J F)
  have hA := I.definable_names.reindex (fun | 0 => 3 | 1 => 4 | _ => 0)
  have hB := J.definable_names.reindex (fun | 0 => 4 | 1 => 5 | _ => 0)
  have hd := (F.definable_forcesLe (empty_mem M.carrier)).reindex
    (fun | 0 => 6 | 1 => 7 | 2 => 8 | 3 => 0 | 4 => 2 | _ => 1)
  refine (DefinablePred.ex (hA.and (.ex (hB.and (DefinablePred.bex trans 1
    (DefinablePred.bex trans 1 (DefinablePred.bex trans 6
      ((DefinablePred.pairOpairName 5 2 1 0).and hd)))))))).of_iff fun ρ hρ ↦ ?_
  rw [mem_relationName]
  simp only [Function.comp_apply, envCons_zero, envCons_succ]
  exact ⟨fun ⟨_, _, ha, _, _, hb, h⟩ ↦ ha ▸ hb ▸ h, fun h ↦
    ⟨_, I.names_mem (hρ 2) (hρ 3), rfl, _, J.names_mem (hρ 2) (hρ 3), rfl, h⟩⟩

variable (R : ForcingPoset M.carrier) (ho : R.one = ∅)

include ho in
theorem isName_relationName : IsName R.P (I.relationName J F β R.P R.le) := by
  refine isName_iff.mpr fun z hz ↦ ?_
  obtain ⟨σ, hσ, τ, hτ, p, hp, rfl, -⟩ := (I.mem_relationName J F).mp hz
  exact ⟨_, p, rfl, hp, isName_opairName (ho ▸ R.one_mem_P)
    (I.isName_names R ho _ hσ) (J.isName_names R ho _ hτ)⟩

theorem val_relationName (hβ : β ∈ M.carrier) {G : Set ZFSet.{u}} (hG : IsGeneric R G)
    {A : ZFSet.{u} → ZFSet.{u} → Prop}
    (hform : ∀ x ∈ (M.extend R hG).carrier, ∀ y ∈ (M.extend R hG).carrier,
      F.form (M.extend R hG).carrier (assign F.par (PartitionForcing.entry ∅ β)
        (genericSet R G) x y) ↔ x ∈ (I.poset hβ R ho hG).P ∧ y ∈ (J.poset hβ R ho hG).P ∧ A x y) :
    val G (I.relationName J F β R.P R.le) =
      ZFSet.pairSep A (I.poset hβ R ho hG).P (J.poset hβ R ho hG).P := by
  have he : (∅ : ZFSet.{u}) ∈ G := ho ▸ hG.one_mem
  have ht (σ) (hσ : σ ∈ I.names R.P R.le) (τ) (hτ : τ ∈ J.names R.P R.le) :=
    (F.forcesLe_iff (empty_mem _) hβ R ho hG (trans (I.names_mem R.P_mem R.le_mem) hσ)
      (I.isName_names R ho _ hσ) (trans (J.names_mem R.P_mem R.le_mem) hτ)
      (J.isName_names R ho _ hτ)).trans (hform _ ⟨_, trans (I.names_mem R.P_mem R.le_mem) hσ,
        I.isName_names R ho _ hσ, rfl⟩ _ ⟨_, trans (J.names_mem R.P_mem R.le_mem) hτ,
          J.isName_names R ho _ hτ, rfl⟩)
  ext z
  rw [mem_val]
  constructor
  · rintro ⟨_, p, hp, hg, rfl⟩
    obtain ⟨σ, hσ, τ, hτ, q, -, h, hf⟩ := (I.mem_relationName J F).mp hp
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rw [val_opairName he]
    exact pair_mem_pairSep.mpr ((ht σ hσ τ hτ).mp ⟨p, hg, hf⟩)
  · rw [ZFSet.mem_pairSep]
    rintro ⟨x, hx, y, hy, rfl, ha⟩
    obtain ⟨σ, hσ, rfl⟩ := I.exists_val_eq R ho hβ hG hx
    obtain ⟨τ, hτ, rfl⟩ := J.exists_val_eq R ho hβ hG hy
    obtain ⟨p, hg, hf⟩ := (ht σ hσ τ hτ).mpr ⟨hx, hy, ha⟩
    exact ⟨_, p, (I.mem_relationName J F).mpr ⟨σ, hσ, τ, hτ, p, hG.subset hg, rfl, hf⟩, hg,
      val_opairName he⟩

end TopologyByExample.Forcing.Iterand
