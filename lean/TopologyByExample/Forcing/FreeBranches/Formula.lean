/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FreeBranches.Requirement
import TopologyByExample.Forcing.FreeBranches.TestFormula
import TopologyByExample.Forcing.FreeBranches.Preservation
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

open TransitiveModel TreePoset ProperIteration NamedOrder FarRelationRows ProperPreservation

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

private def Family (V : Set ZFSet.{u}) [TransitiveModel V] (P l D e r : ZFSet.{u}) : Prop :=
  PicF V P l ∧ GlobalTests V P l e r ∧ ∀ S ∈ D, Forces V P l (ZFSet.pair (aleph1In V) S)

private theorem uniform_family :
    Uniform.{u} fun V _ ρ ↦ Family V (ρ 0) (ρ 1) (ρ 2) (ρ 3) (ρ 4) := by
  refine .and (.of_pure (pure_picF 0 1)) ?_
  uform_auto [uniform_globalTests, uniform_forces]

/-- A formula for the second order, with the old family of relations as parameter. -/
theorem exists_family_formula :
    ∃ φ : ZFFormula, ∀ (N : CTM.{u}) (P : ForcingPoset N.carrier), P.one = ∅ →
      ∀ D ∈ N.carrier, ∀ e ∈ N.carrier, ∀ r ∈ N.carrier, Realize N.carrier φ
        (envCons P.P (envCons P.le (envCons D (envCons e fun _ ↦ r)))) ↔
        IsPicIn N.carrier P ∧ HasTests N.carrier P e r ∧ ∀ S ∈ D, ∀ G (hg : IsGeneric P G),
          ∃ A ∈ (N.extend _ hg).carrier, A ⊆ aleph1In N.carrier ∧
            IsCofinalAleph1In N.carrier A ∧
              ∀ α ∈ A, ∀ β ∈ A, α ∈ β → ZFSet.pair α β ∉ S := by
  refine ⟨uniform_family.choose, fun N P ho D hD e he r hr ↦ ?_⟩
  refine (uniform_family.choose_spec N.carrier _ (by
    rintro (_ | _ | _ | _ | i) <;>
      [exact P.P_mem; exact P.le_mem; exact hD; exact he; exact hr])).trans ?_
  exact and_congr (picF_iff P) (and_congr (globalTests_iff P e r)
    (forall₂_congr fun _ hS ↦ forces_one_iff ho (trans hD hS)))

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

private def Stage (V : Set ZFSet.{u}) [TransitiveModel V] (P l e r : ZFSet.{u}) : Prop :=
  PicF V P l ∧ (TotF V P l ∨ LocalTests V P l e r) ∧ (CHIn V → ∀ S ∈ V, FreePoset.Thin V S →
    Forces V P l (ZFSet.pair (aleph1In V) S))

private theorem uniform_stage : Uniform.{u} fun V _ ρ ↦ Stage V (ρ 0) (ρ 1) (ρ 2) (ρ 3) := by
  refine .and (.of_pure (pure_picF 0 1)) (.and (.or (.of_pure (pure_totF 0 1))
    uniform_localTests) ?_)
  uform_auto [FreePoset.uniform_thin, uniform_forces]

private theorem exists_stage (step : HasStep.{u}) (N : CTM.{u}) {e r : ZFSet.{u}}
    (he : e ∈ N.carrier) (hr : r ∈ N.carrier) (ha : Admissible N.carrier e r) :
    ∃ P : ForcingPoset N.carrier, P.one = ∅ ∧ Stage N.carrier P.P P.le e r := by
  by_cases hc : CHIn N.carrier
  · obtain ⟨P, ho, hp, ht, hf⟩ := step N hc e he r hr ha
    exact ⟨P, ho, (picF_iff P).mpr hp, .inr ht, fun _ ↦ (forces_iff ho).mpr hf⟩
  obtain ⟨P, ho, hp, ht⟩ := exists_trivial_pic N.carrier
  exact ⟨P, ho, (picF_iff P).mpr hp, .inl ((totF_iff P).mpr ht), fun h ↦ (hc h).elim⟩

/-- Select an order preserving the given rows at every stage and adding free sets under CH. -/
theorem exists_spec (step : HasStep.{u}) {M : CTM.{u}} (hC : HasDefinableChoice M.carrier)
    {e r : ZFSet.{u}} (he : e ∈ M.carrier) (hr : r ∈ M.carrier) (ha : Admissible M.carrier e r) :
    ∃ S : CSIterSpec M (aleph2In M.carrier), Supplies S (fun N Q ↦ IsPicIn N.carrier Q) ∧
      Supplies S (fun N Q ↦ CHIn N.carrier → AddsFree N Q) ∧
        Supplies S (fun N Q ↦ RowPreservingOn N.carrier Q e r) := by
  let c := envCons e fun _ ↦ r
  have hc (n : ℕ) : c n ∈ M.carrier := by cases n <;> [exact he; exact hr]
  obtain ⟨S, hS⟩ := Iterand.exists_spec_of_property (M := M) aleph2In_mem isOrdinal_aleph2In hC
    uniform_stage (fun _ _ _ n ↦ check ∅ (c n))
    (fun n ↦ .const (check_mem (empty_mem _) (hc n)))
    (fun _ _ P ho _ ↦ isName_check (ho ▸ P.one_mem_P) _) fun _ _ P ho G hG ↦ by
      change ∃ Q : ForcingPoset (M.extend P hG).carrier, Q.one = ∅ ∧
        Stage (M.extend P hG).carrier Q.P Q.le (val G (check ∅ e)) (val G (check ∅ r))
      rw [val_check (ho ▸ hG.one_mem), val_check (ho ▸ hG.one_mem)]
      have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
      exact exists_stage step _ (hs he) (hs hr) (ha.mono hs)
  have hall : Supplies S (fun N Q ↦ IsPicIn N.carrier Q ∧ (CHIn N.carrier → AddsFree N Q) ∧
      RowPreservingOn N.carrier Q e r) := by
    intro β hβ P ho Q hq hl ht G hG
    obtain ⟨hoq, h⟩ := hS β hβ P ho Q hq hl ht G hG
    change Stage (M.extend P hG).carrier (Q.eval hG).P (Q.eval hG).le
      (val G (check ∅ e)) (val G (check ∅ r)) at h
    rw [val_check (ho ▸ hG.one_mem), val_check (ho ▸ hG.one_mem)] at h
    have hp := (picF_iff _).mp h.1
    refine ⟨hp, fun hc ↦ (forces_iff hoq).mp (h.2.2 hc), ?_⟩
    have hs : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
    rcases h.2.1 with htot | hloc
    · exact RowHitting.RowPreservingFor.on (((totF_iff _).mp htot).rowPreserving _)
    exact hloc.rowPreservingOn hp.proper (hs he) (hs hr)
  exact ⟨S, hall.mono fun _ _ h ↦ h.1, hall.mono fun _ _ h ↦ h.2.1,
    hall.mono fun _ _ h ↦ h.2.2⟩

end TopologyByExample.Forcing.FreeBranches
