/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.NoNewReals.UniformStage

/-!
# Common names for varying orders

A stage can use a second auxiliary model. For the ordinary criterion
this is the same model, whereas at limit coordinates it can be a larger
model containing the first. The order may also vary between extensions.
It suffices to have a name for it in the base model.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.NoNewReals

open TransitiveModel CSIter PPointLimit TreePoset

variable {M : CTM.{u}} {κ : ZFSet.{u}} {S : CSIterSpec M κ} {o c : ZFSet.{u}}

section Evaluation

variable {P : ForcingPoset M.carrier} {G : Set ZFSet.{u}} {C β K N : ZFSet.{u}}

/-- The graph of the valuation of all names of the base model. -/
theorem eval_table (hN : Base P C β N) (hKN : K ∈ N) (hG : IsGeneric P G) :
    ∃ E ∈ genericSubmodel P N G, IsFunction E ∧
      ∀ c ∈ names P K, ∀ q, ZFSet.pair c q ∈ E ↔ val G c = q := by
  obtain ⟨E, hE, hEn, hEv⟩ := exists_evalName hN.model hN.one_mem (names_mem hN hKN)
    fun x hx ↦ (mem_names.mp hx).2
  refine ⟨val G E, (mem_genericSubmodel_iff P hG.one_mem).mpr ⟨E, hE, hEn, rfl⟩,
    ⟨fun p hp ↦ ?_, fun a b c hb hc ↦ ?_⟩, fun c hc q ↦ ?_⟩
  · obtain ⟨x, _, rfl⟩ := (hEv G hG p).mp hp
    exact ⟨_, _, rfl⟩
  · obtain ⟨x, _, hx⟩ := (hEv G hG _).mp hb
    obtain ⟨y, _, hy⟩ := (hEv G hG _).mp hc
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hx
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hy
    rfl
  rw [hEv G hG]
  constructor
  · rintro ⟨x, _, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h
    rfl
  · rintro rfl
    exact ⟨c, hc, rfl⟩

end Evaluation

/-- In one suitable extension meet the dense sets with names that admit
a common lower bound in every suitable extension. Here `R` specifies the
relation between the two auxiliary models. -/
@[expose] def CommonNamesWith (P : ForcingPoset M.carrier)
    (Q : ∀ G (hG : IsGeneric P G), ForcingPoset (M.extend P hG).carrier)
    (R : ZFSet.{u} → ZFSet.{u} → Prop) (B : ZFSet.{u} → Prop := fun _ ↦ True) : Prop :=
  ∀ {C L θ θ' K N J g G₀ σ}, B K → NoNew P → IsName P.P C → (∀ G hG, val G C = (Q G hG).P) →
    L ∈ names P K → (∀ G hG, val G L = (Q G hG).le) →
    Base P C θ K → Base P C θ' N → Base P C θ' J → K ∈ N → K ∈ J → R N J →
    powersetIn M.carrier (ZFSet.prod K (finSubsetsIn M.carrier
      (ZFSet.prod K (binPairs M.carrier)))) ∈ N → MeetsDense P K g →
    ∀ h₀ : Suits P K N g G₀, GenFor P J G₀ → σ ∈ names P K → val G₀ σ ∈ (Q G₀ h₀.generic).P →
      ∃ W ∈ M.carrier, W ⊆ names P K ∧ σ ∈ W ∧
        (∀ x ∈ W, val G₀ x ∈ (Q G₀ h₀.generic).P) ∧
        (∀ D ∈ genericSubmodel P K G₀, D ⊆ (Q G₀ h₀.generic).P →
          (Q G₀ h₀.generic).IsDense D → ∃ x ∈ W, val G₀ x ∈ D) ∧
        ∀ G (hG : Suits P K N g G), GenFor P J G → ∃ ρ ∈ (Q G hG.generic).P,
          ∀ x ∈ W, (Q G hG.generic).Le ρ (val G x)

/-- Absolute comparison with one auxiliary model implies the general
criterion, regardless of the choice of second model. -/
theorem UniformStage.commonNamesWith {L : ZFSet.{u} → ZFSet.{u} → Prop}
    (hS : UniformStage S o c L) (hc : c ∈ κ) (R : ZFSet.{u} → ZFSet.{u} → Prop) :
    CommonNamesWith (before S hc) (fun _ hG ↦ (csIterStageQ M S hc).eval hG) R := by
  intro C A θ θ' K N J g G₀ σ _ hnn hCn hCv _ _ hK hN _ hKN _ _ hU hg h₀ _ hσ hv
  obtain ⟨W, hW, hs, hσW, hw, hd, hl⟩ := hS.common hc hnn hCn hCv hK hN hKN hU hg h₀ hσ hv
  refine ⟨W, hW, hs, hσW, hw, hd, fun G hG _ ↦ ?_⟩
  obtain ⟨r, hr, h⟩ := hl G hG
  refine ⟨r, hr, fun x hx ↦ (hS.le hc G hG.generic _ _).mpr ⟨hr, ?_, h x hx⟩⟩
  have hC : C ∈ names (before S hc) K := mem_names.mpr ⟨hK.name_mem, hCn⟩
  have hiff : val G₀ x ∈ val G₀ C ↔ val G x ∈ val G C :=
    hK.transfer h₀.generic hG.generic (h₀.agree hG hg) (PureDelta0.mem 0 1)
      [x, C] (by simp [hs hx, hC])
  rw [hCv G₀ h₀.generic, hCv G hG.generic] at hiff
  exact hiff.mp (hw x hx)

end TopologyByExample.Forcing.NoNewReals
