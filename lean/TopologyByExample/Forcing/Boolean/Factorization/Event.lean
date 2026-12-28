/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Boolean.Factorization.Generators
public import TopologyByExample.Forcing.Boolean.Quotient.Evaluation

/-!
# Boolean event of a pair over the ground model

The pair `(p,σ)` describes one event in the completion of `Q`. It holds
when the pullback contains `p` and the reading of `σ` there belongs to
the original generic.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CompleteEmbedding

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {P Q : ForcingPoset M}
  (i : CompleteEmbedding P Q)

/-- Evaluate a pair as a Boolean value over the large forcing. -/
def factorValue (s : ZFSet.{u}) : Q.completion :=
  ⟨Q.generatedValue (i.factorGenerators s), Q.generatedValue_mem (i.factorGenerators_mem s)⟩

/-- The actual ground code of the Boolean event. -/
def factorCode (s : ZFSet.{u}) : ZFSet.{u} := Q.openCode (i.factorValue s).val

theorem factorCode_eq (s : ZFSet.{u}) :
    i.factorCode s = Q.hull (i.factorGenerators s) :=
  Q.openCode_generatedValue _

private theorem definable_generators :
    Definable2 M (fun s t ↦ t = i.factorGenerators s) := by
  have hm := i.definable_mem_factorGenerators.reindex (fun | 0 => 1 | _ => 0)
  have h₁ := DefinablePred.ball trans 1 hm
  have h₂ := DefinablePred.ball_const trans Q.P_mem (hm.imp (DefinablePred.mem nonempty 0 2))
  refine (h₁.and h₂).of_iff fun ρ _ ↦ ?_
  change (ρ 1 ⊆ i.factorGenerators (ρ 0) ∧
    ∀ w ∈ Q.P, w ∈ i.factorGenerators (ρ 0) → w ∈ ρ 1) ↔ ρ 1 = i.factorGenerators (ρ 0)
  constructor
  · rintro ⟨h, h'⟩
    exact ZFSet.ext fun w ↦ ⟨fun hw ↦ h hw, fun hw ↦ h' w (ZFSet.sep_subset hw) hw⟩
  · intro h
    rw [h]
    exact ⟨fun _ hw ↦ hw, fun _ _ hw ↦ hw⟩

theorem factorCode_definable : Definable2 M (fun s c ↦ c = i.factorCode s) := by
  have hd := i.definable_generators.reindex (fun | 0 => 1 | _ => 0)
  refine (DefinablePred.ex (hd.and (Q.delta0_eq_hull 2 0).toDefinable)).of_iff fun ρ _ ↦ ?_
  change (∃ t ∈ M, t = i.factorGenerators (ρ 0) ∧ ρ 1 = Q.hull t) ↔ ρ 1 = i.factorCode (ρ 0)
  rw [factorCode_eq]
  exact ⟨fun ⟨_, _, ht, h⟩ ↦ h.trans (congrArg Q.hull ht),
    fun h ↦ ⟨_, i.factorGenerators_mem _, rfl, h⟩⟩

theorem point_factorValue {H : Set ZFSet.{u}} (hH : IsGeneric Q H)
    {p σ : ZFSet.{u}} (hσ : σ ∈ M) (hn : IsName P.P σ) :
    hH.point (i.factorValue (ZFSet.pair p σ)) ↔
      p ∈ i.preimage H ∧ val (i.preimage H) σ ∈ H := by
  have hG := i.preimage_isGeneric hH
  refine (hH.hits_generated (i.factorGenerators_mem _)).trans ?_
  constructor
  · rintro ⟨w, hw, h⟩
    obtain ⟨r, hr, q, hq, hf, hwq, hwr⟩ := (i.mem_factorGenerators hσ).mp h
    have hrG : r ∈ i.preimage H := ⟨hr.mem_left, hH.upward hw hwr.mem_right hwr⟩
    have he := (truth_eq hG hσ (check_mem P.one_mem (trans Q.P_mem hq)) hn
      (isName_check P.one_mem_P q)).mpr ⟨r, hrG, hf⟩
    rw [he, val_check hG.one_mem]
    exact ⟨hG.upward hrG hr.mem_right hr, hH.upward hw hq hwq⟩
  · rintro ⟨hp, hq⟩
    have he := (truth_eq hG hσ (check_mem P.one_mem (trans Q.P_mem (hH.subset hq))) hn
      (isName_check P.one_mem_P _)).mp
    obtain ⟨t, ht, hf⟩ := he (val_check hG.one_mem _).symm
    obtain ⟨r, hr, hrp, hrt⟩ := hG.directed hp ht
    obtain ⟨w, hw, hwq, hwr⟩ := hH.directed hq hr.2
    exact ⟨w, hw, (i.mem_factorGenerators hσ).mpr
      ⟨r, hrp, _, hH.subset hq, hf.mono hrt, hwq, hwr⟩⟩

end TopologyByExample.Forcing.CompleteEmbedding
