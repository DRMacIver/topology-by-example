/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PPoint.LimitReflect
public import TopologyByExample.Forcing.PPoint.LimitRelations

/-!
# The four relations reflected into the elementary submodel

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.PPointLimit

variable {V : Set ZFSet.{u}} [TransitiveModel V]
  {W D U β : ZFSet.{u}}

/-- The prefixes which admit a single diagonal set. -/
def First (Q : ForcingPoset V) (W D U k l r u : ZFSet.{u}) : Prop :=
  u = restrict u k ∧ ∃ Y ∈ U, CofinalCuts Q W D k l r u Y

/-- The prefixes which either realize a cutoff or miss the base condition. -/
def Second (Q : ForcingPoset V) (W D k l r u Y n t : ZFSet.{u}) : Prop :=
  t = restrict t k ∧ (¬ Q.Compat t u ∨ Q.Le t u ∧ Cutoff Q W D k l r t Y n)

/-- The four operations for finding prefixes and the associated witnesses. -/
structure Closed (N : ZFSet.{u}) (Q : ForcingPoset V) (β W D U : ZFSet.{u}) : Prop where
  first : ClosedSections N Q.P [β, β, Q.P] fun ρ ↦
    First Q W D U (ρ 1) (ρ 2) (ρ 3) (ρ 0)
  witness : ClosedSections N U [β, β, Q.P, Q.P] fun ρ ↦
    CofinalCuts Q W D (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0)
  second : ClosedSections N Q.P [β, β, Q.P, Q.P, U, ZFSet.omega] fun ρ ↦
    Second Q W D (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0)
  candidate : ClosedSections N Q.P [β, β, Q.P, Q.P, W, U, ZFSet.omega] fun ρ ↦
    Candidate Q D (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6 \ ρ 7) (ρ 0)

/-- A single parameter guarantees that all operations are available. -/
theorem exists_code (Q : ForcingPoset V) (hβ : β ∈ V) (hW : W ∈ V)
    (hD : D ∈ V) (hu : U ∈ V) :
    ∃ T ∈ V, ∀ θ N, Model V θ N → T ∈ N → Closed N Q β W D U := by
  have ht := TransitiveModel.trans (M := V)
  have he := TransitiveModel.nonempty (M := V)
  have hw : ZFSet.omega.{u} ∈ V := TransitiveModel.omega_mem
  have hp := Q.P_mem
  have hres := (Delta0Pred.isRestrict ht he 0 1 0).toDefinable
  have h₁ : DefinablePred V (fun ρ ↦ First Q W D U (ρ 1) (ρ 2) (ρ 3) (ρ 0)) :=
    hres.and (DefinablePred.bex_const ht hu ((def_cofinal Q hW hD).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 1 | _ => 0)))
  have h₂ : DefinablePred V (fun ρ ↦ CofinalCuts Q W D (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 0)) :=
    (def_cofinal Q hW hD).reindex (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 4 | _ => 0)
  have h₃ : DefinablePred V (fun ρ ↦
      Second Q W D (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6) (ρ 0)) :=
    hres.and ((Q.delta0_compat 0 4).toDefinable.not.or
      ((Q.delta0_le 0 4).toDefinable.and ((def_cutoff Q hW hD).reindex
        (fun | 0 => 1 | 1 => 2 | 2 => 3 | 3 => 0 | 4 => 5 | _ => 6))))
  have h₄ : DefinablePred V (fun ρ ↦
      Candidate Q D (ρ 1) (ρ 2) (ρ 3) (ρ 4) (ρ 5) (ρ 6 \ ρ 7) (ρ 0)) :=
    def_sdiff ((def_candidate Q hD).reindex
      (fun | 0 => 2 | 1 => 3 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 0 | _ => 1)) 6 7
  obtain ⟨T₁, ht₁, hc₁⟩ := code_sections hp (domains := [β, β, Q.P])
    (by simp only [List.mem_cons, List.not_mem_nil]; grind) h₁
  obtain ⟨T₂, ht₂, hc₂⟩ := code_sections hu (domains := [β, β, Q.P, Q.P])
    (by simp only [List.mem_cons, List.not_mem_nil]; grind) h₂
  obtain ⟨T₃, ht₃, hc₃⟩ := code_sections hp (domains := [β, β, Q.P, Q.P, U, ZFSet.omega])
    (by simp only [List.mem_cons, List.not_mem_nil]; grind) h₃
  obtain ⟨T₄, ht₄, hc₄⟩ := code_sections hp (domains := [β, β, Q.P, Q.P, W, U, ZFSet.omega])
    (by simp only [List.mem_cons, List.not_mem_nil]; grind) h₄
  refine ⟨_, TransitiveModel.pair_mem (TransitiveModel.pair_mem ht₁ ht₂)
    (TransitiveModel.pair_mem ht₃ ht₄), fun θ N hm h ↦ ?_⟩
  obtain ⟨h₁, h₂⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h
  obtain ⟨ha, hb⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h₁
  obtain ⟨hc, hd⟩ := elemSubmodel_pair_proj_mem hm.mem hm.regular hm.elem.2.2 h₂
  exact ⟨hc₁ _ _ hm ha, hc₂ _ _ hm hb, hc₃ _ _ hm hc, hc₄ _ _ hm hd⟩

end TopologyByExample.Forcing.PPointLimit
