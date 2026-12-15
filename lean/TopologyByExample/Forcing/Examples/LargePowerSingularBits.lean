/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.LargePowerSingularWith

/-!
# A name for the one-bits of the generic

An index z contributes its check name below every condition setting
that bit. In any generic filter containing a condition with a prescribed
bit, the relation gives precisely the prescribed value.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.Singular

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A name for the set of indices carrying value one. -/
def bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun w ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
    w = ZFSet.pair (check P.one z) p) (ZFSet.prod (dom (check P.one Z)) P.P)

theorem bitsName_mem (P : ForcingPoset M) {Z : ZFSet.{u}} (hz : Z ∈ M) :
    bitsName P Z ∈ M := by
  have ht := TransitiveModel.trans (M := M)
  have he := TransitiveModel.nonempty (M := M)
  have h1 : zfNat.{u} 1 ∈ M := ht TransitiveModel.omega_mem (zfNat_mem_omega 1)
  have hD : DefinablePred M (fun ρ ↦ ∃ z ∈ Z, ∃ p ∈ P.P, ZFSet.pair z (zfNat 1) ∈ p ∧
      ∃ c ∈ M, c = check P.one z ∧ ρ 0 = ZFSet.pair c p) :=
    DefinablePred.bex_const ht hz (DefinablePred.bex_const ht P.P_mem
      (((Delta0Pred.pair_mem ht he 2 0 1).spec h1).toDefinable.and
        (DefinablePred.ex (((definable2_check P.one_mem).reindex
          (fun | 0 => 2 | 1 => 0 | i => i)).and (Delta0Pred.isPair ht he 0 1 3).toDefinable))))
  refine TransitiveModel.sep_mem_of_definable (hD.of_iff fun ρ _ ↦ ?_)
    (TransitiveModel.prod_mem (dom_mem (check_mem P.one_mem hz)) P.P_mem)
  constructor
  · rintro ⟨z, h, p, hp, hzp, _, _, rfl, hw⟩
    exact ⟨z, h, p, hp, hzp, hw⟩
  · rintro ⟨z, h, p, hp, hzp, hw⟩
    exact ⟨z, h, p, hp, hzp, _, check_mem P.one_mem (ht hz h), rfl, hw⟩

theorem isName_bitsName (P : ForcingPoset M) (Z : ZFSet.{u}) :
    IsName P.P (bitsName P Z) := by
  rw [isName_iff]
  intro w hw
  obtain ⟨_, z, _, p, hp, _, rfl⟩ := ZFSet.mem_sep.mp hw
  exact ⟨_, p, rfl, hp, isName_check P.one_mem_P z⟩

theorem mem_bitsName {P : ForcingPoset M} {G : Set ZFSet.{u}} (hg : IsGeneric P G)
    {Z z : ZFSet.{u}} (hz : z ∈ Z) :
    z ∈ val G (bitsName P Z) ↔ ∃ p ∈ G, ZFSet.pair z (zfNat 1) ∈ p := by
  rw [mem_val]
  constructor
  · rintro ⟨τ, p, h, hp, rfl⟩
    obtain ⟨_, x, _, q, _, hq, he⟩ := ZFSet.mem_sep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    rw [val_check hg.one_mem]
    exact ⟨_, hp, hq⟩
  · rintro ⟨p, hp, h⟩
    have hd : check P.one z ∈ dom (check P.one Z) :=
      mem_dom.mpr ⟨P.one, mem_check.mpr ⟨z, hz, rfl⟩⟩
    exact ⟨_, p, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hd, hg.subset hp⟩, z, hz,
      p, hg.subset hp, h, rfl⟩, hp, val_check hg.one_mem z⟩

theorem mem_bitsName_iff {A : ZFSet.{u}} {ha : A ∈ M} {G : Set ZFSet.{u}}
    (hg : IsGeneric (addOmega1Poset M A ha) G) {p z b : ZFSet.{u}}
    (hp : p ∈ G) (h : ZFSet.pair z b ∈ p) :
    z ∈ val G (bitsName (addOmega1Poset M A ha) (ZFSet.prod A (aleph1In M))) ↔
    b = zfNat 1 := by
  have hz := (ZFSet.pair_mem_prod.mp
    (((mem_addOmega1Poset_P ha).mp (hg.subset hp)).2.1 h)).1
  rw [mem_bitsName hg hz]
  constructor
  · rintro ⟨q, hq, hq1⟩
    obtain ⟨t, ht, htp, htq⟩ := hg.directed hp hq
    exact ((mem_addOmega1Poset_P ha).mp (hg.subset ht)).2.2.1.2 _ _ _
      (((addOmega1Poset_le_iff ha).mp htp).2.2 h)
      (((addOmega1Poset_le_iff ha).mp htq).2.2 hq1)
  · rintro rfl
    exact ⟨_, hp, h⟩

end TopologyByExample.Forcing.Singular
