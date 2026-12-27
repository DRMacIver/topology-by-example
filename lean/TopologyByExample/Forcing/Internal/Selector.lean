/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Model.Functions

/-!
# Internal selectors for definable relations

Select a witness of least index in an internal enumeration of the target.
The selector argument adapts the proof for countable compatibility in
Laver forcing written by Gemini (Google's AI model) under the direction
of David R. MacIver.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- A definable total relation between two sets of the model has an internal selector. -/
theorem exists_selector_of_definable {I B : ZFSet.{u}} {P : ZFSet.{u} → ZFSet.{u} → Prop}
    (hi : I ∈ M) (hb : B ∈ M) (hp : Definable2 M P) (h : ∀ i ∈ I, ∃ b ∈ B, P i b) :
    ∃ F ∈ M, ZFSet.IsFunc I B F ∧ ∀ i ∈ I, P i (apply F i) := by
  obtain ⟨γ, hγ, ho, e, he, hf, hs⟩ := TransitiveModel.choice hb
  have ht := TransitiveModel.trans (M := M)
  let Q (i b : ZFSet.{u}) := P i b ∧ ∃ ξ ∈ γ, ZFSet.pair ξ b ∈ e ∧
    ∀ η ∈ ξ, ∀ c ∈ B, ZFSet.pair η c ∈ e → ¬ P i c
  have hQ : Definable2 M Q := by
    refine (hp.and (DefinablePred.bex_const ht hγ
      ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty he 0 2).toDefinable.and
        (DefinablePred.ball ht 0 (DefinablePred.ball_const ht hb
          ((Delta0Pred.pair_mem_const ht TransitiveModel.nonempty he 1 0).toDefinable.imp
            (hp.reindex (fun | 0 => 3 | _ => 0)).not)))))).of_iff fun _ _ ↦ ?_
    simp only [Q, Function.comp_apply, envCons_zero, envCons_succ]
  let F := ZFSet.pairSep Q I B
  have hF (i b : ZFSet.{u}) : ZFSet.pair i b ∈ F ↔ i ∈ I ∧ b ∈ B ∧ Q i b := by
    constructor
    · intro hx
      obtain ⟨i', hi', b', hb', heq, hq⟩ := ZFSet.mem_pairSep.mp hx
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
      exact ⟨hi', hb', hq⟩
    exact fun ⟨hi', hb', hq⟩ ↦ ZFSet.mem_pairSep.mpr ⟨_, hi', _, hb', rfl, hq⟩
  have hfn : ZFSet.IsFunc I B F := by
    refine ⟨fun p hP ↦ ?_, fun i hi' ↦ ?_⟩
    · obtain ⟨i, hi', b, hb', rfl, -⟩ := ZFSet.mem_pairSep.mp hP
      exact ZFSet.pair_mem_prod.mpr ⟨hi', hb'⟩
    obtain ⟨b, hb', hpb⟩ := h i hi'
    obtain ⟨ξ, hξ, hξb⟩ := hs b hb'
    let A : Set Ordinal.{u} :=
      {r | ∃ α ∈ γ, r = α.rank ∧ ∃ x ∈ B, ZFSet.pair α x ∈ e ∧ P i x}
    obtain ⟨α, hα, hr, x, hx, hαx, hpx⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) A
        ⟨ξ.rank, ξ, hξ, rfl, b, hb', hξb, hpb⟩
    have hmin (η) (hη : η ∈ α) (c) (hc : c ∈ B) (hec : ZFSet.pair η c ∈ e) : ¬ P i c :=
      fun hpc ↦ WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) A
        ⟨η, ho.isTransitive _ hα hη, rfl, c, hc, hec, hpc⟩ (hr ▸ ZFSet.rank_lt_of_mem hη)
    refine ⟨x, (hF _ _).mpr ⟨hi', hx, hpx, α, hα, hαx, hmin⟩, fun y hy ↦ ?_⟩
    obtain ⟨-, hy', hpy, β, hβ, hβy, hmin'⟩ := (hF _ _).mp hy
    rcases (ho.mem hβ).mem_trichotomous (ho.mem hα) with hlt | rfl | hgt
    · exact (hmin β hlt y hy' hβy hpy).elim
    · exact (isFunction_of_isFunc hf).2 _ _ _ hβy hαx
    exact (hmin' α hgt x hx hαx hpx).elim
  refine ⟨F, TransitiveModel.pairSep_mem hQ hi hb, hfn, fun i hi' ↦ ?_⟩
  exact ((hF _ _).mp (pair_apply_mem (isFunction_of_isFunc hfn)
    ((dom_eq_of_isFunc hfn).symm ▸ hi'))).2.2.1

end TopologyByExample.Forcing
