/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Basic
public import TopologyByExample.Forcing.Iteration.Iterand.Choice
public import TopologyByExample.Forcing.ProperIteration.Pic
import TopologyByExample.Forcing.FarRelationRows.FreeForm
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.FreeHechler.Presentation
import TopologyByExample.Forcing.LadderRows.Poset

/-!
# Choosing orders which add free sets

A formula for a relation and the ground model ordinal `ω₁` says that the extension
contains a cofinal free set. Thus a ground model with definable choice can select
orders adding such sets for every thin relation. We require this only at stages
satisfying CH.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FreeBranches

open TransitiveModel TreePoset ProperIteration NamedOrder FarRelationRows

private def Free (V : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ W ∈ V, ∃ S ∈ V, x = ZFSet.pair W S ∧ ∃ A ∈ V, A ⊆ W ∧
    (∀ γ ∈ W, ∃ α ∈ A, γ ∈ α) ∧ ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S

private theorem uniform_free : Uniform.{u} fun V _ ρ ↦ Free V (ρ 0) := by
  unfold Free
  uform_auto

private noncomputable def Forces : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop :=
  ForcedF uniform_free.{u}.choose

private theorem uniform_forces : Uniform.{u} fun V _ ρ ↦ Forces V (ρ 0) (ρ 1) (ρ 2) := by
  obtain ⟨_, hφ, h⟩ := modelFormula_forcedF.{u} uniform_free.{u}.choose 0 1 2
  exact (Uniform.of_pure hφ).of_iff h

private theorem forces_one_iff {N : CTM.{u}} {P : ForcingPoset N.carrier} (ho : P.one = ∅)
    {S : ZFSet.{u}} (hS : S ∈ N.carrier) :
    Forces N.carrier P.P P.le (ZFSet.pair (aleph1In N.carrier) S) ↔
      ∀ G (hg : IsGeneric P G), ∃ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier ∧
        IsCofinalAleph1In N.carrier A ∧
          ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  refine (forcedF_iff (Θ := Free) (θ := uniform_free.{u}.choose)
    (fun V _ ↦ uniform_free.choose_spec V) N P ho (pair_mem aleph1In_mem hS)).trans ?_
  refine forall₂_congr fun G hG ↦ ?_
  have hsub : N.carrier ⊆ (N.extend _ hG).carrier := subset_genericExtension _ hG.one_mem
  constructor
  · rintro ⟨W, -, S', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨_, hsub aleph1In_mem, S, hsub hS, rfl, h⟩

private theorem forces_iff {N : CTM.{u}} {P : ForcingPoset N.carrier} (ho : P.one = ∅) :
    (∀ S ∈ N.carrier, FreePoset.Thin N.carrier S →
      Forces N.carrier P.P P.le (ZFSet.pair (aleph1In N.carrier) S)) ↔ AddsFree N P := by
  exact forall₂_congr fun _ hS ↦ imp_congr_right fun _ ↦ forces_one_iff ho hS

private def Family (V : Set ZFSet.{u}) [TransitiveModel V] (P l D : ZFSet.{u}) : Prop :=
  PicF V P l ∧ ∀ S ∈ D, Forces V P l (ZFSet.pair (aleph1In V) S)

private theorem uniform_family : Uniform.{u} fun V _ ρ ↦ Family V (ρ 0) (ρ 1) (ρ 2) := by
  refine .and (.of_pure (pure_picF 0 1)) ?_
  uform_auto [uniform_forces]

/-- A formula for the second order, with the old family of relations as parameter. -/
theorem exists_family_formula :
    ∃ φ : ZFFormula, ∀ (N : CTM.{u}) (P : ForcingPoset N.carrier), P.one = ∅ →
      ∀ D ∈ N.carrier, Realize N.carrier φ (envCons P.P (envCons P.le fun _ ↦ D)) ↔
        IsPicIn N.carrier P ∧ ∀ S ∈ D, ∀ G (hg : IsGeneric P G),
          ∃ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier ∧
            IsCofinalAleph1In N.carrier A ∧
              ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  refine ⟨uniform_family.choose, fun N P ho D hD ↦ ?_⟩
  refine (uniform_family.choose_spec N.carrier _ (by
    rintro (_ | _ | i) <;> [exact P.P_mem; exact P.le_mem; exact hD])).trans ?_
  exact and_congr (picF_iff P) (forall₂_congr fun _ hS ↦ forces_one_iff ho (trans hD hS))

/-- The old thin relations form a set in the ground model. -/
theorem exists_relations (V : Set ZFSet.{u}) [TransitiveModel V] :
    ∃ D ∈ V, ∀ S, S ∈ D ↔ FreePoset.Thin V S := by
  have hw := aleph1In_mem (M := V)
  have ht : Definable1 V (FreePoset.Thin V) := FreePoset.uniform_thin.definablePred
  refine ⟨_, sep_mem_of_definable ht (powersetIn_mem (prod_mem hw hw)), fun S ↦ ?_⟩
  rw [ZFSet.mem_sep, mem_powersetIn (prod_mem hw hw)]
  refine and_iff_right_of_imp fun h ↦ ⟨h.mem, fun p hp ↦ ?_⟩
  obtain ⟨x, hx, y, hy, rfl, -⟩ := h.sub p hp
  exact ZFSet.pair_mem_prod.mpr ⟨hx, hy⟩

private def Stage (V : Set ZFSet.{u}) [TransitiveModel V] (P l : ZFSet.{u}) : Prop :=
  PicF V P l ∧ (CHIn V → ∀ S ∈ V, FreePoset.Thin V S →
    Forces V P l (ZFSet.pair (aleph1In V) S))

private theorem uniform_stage : Uniform.{u} fun V _ ρ ↦ Stage V (ρ 0) (ρ 1) := by
  refine .and (.of_pure (pure_picF 0 1)) ?_
  uform_auto [FreePoset.uniform_thin, uniform_forces]

/-- The order can be selected uniformly whenever it exists in every model of CH. -/
theorem exists_spec
    (step : ∀ N : CTM.{u}, CHIn N.carrier → ∃ P : ForcingPoset N.carrier, P.one = ∅ ∧
      IsPicIn N.carrier P ∧ AddsFree N P)
    {M : CTM.{u}} (hC : HasDefinableChoice M.carrier) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), Supplies S (fun N Q ↦ IsPicIn N.carrier Q) ∧
      Supplies S (fun N Q ↦ CHIn N.carrier → AddsFree N Q) := by
  obtain ⟨S, hS⟩ := Iterand.exists_supplies (M := M) aleph2In_mem isOrdinal_aleph2In hC
    (Φ := Stage) uniform_stage fun N ↦ by
      by_cases hc : CHIn N.carrier
      · obtain ⟨P, ho, hp, hf⟩ := step N hc
        exact ⟨P, ho, (picF_iff P).mpr hp, fun _ ↦ (forces_iff ho).mpr hf⟩
      obtain ⟨P, ho, hp, -⟩ := exists_trivial_pic N.carrier
      exact ⟨P, ho, (picF_iff P).mpr hp, fun h ↦ (hc h).elim⟩
  exact ⟨S, hS.mono fun _ Q h ↦ (picF_iff Q).mp h.2.1,
    hS.mono fun _ _ h hc ↦ (forces_iff h.1).mp (h.2.2 hc)⟩

end TopologyByExample.Forcing.FreeBranches
