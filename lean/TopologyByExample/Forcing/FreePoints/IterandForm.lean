/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.PointFamilies.Internal
public import TopologyByExample.Forcing.SequentialModels.ForcedFormula
public import TopologyByExample.Forcing.SequentialModels.LeastOrder
public import TopologyByExample.Forcing.FarRelationRows.CopyForm
import all TopologyByExample.Forcing.PointFamilies.Internal
import TopologyByExample.Forcing.CoherentTree.Truth

/-!
# A formula for orders which add free sets to all point families

One formula says that an order satisfies the isomorphism condition, is totally proper, and adds an
uncountable free set of points to each point family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.PointProduct.FreeCopy

open TransitiveModel ProperIteration CanjarIteration NamedOrder RowHitting
open FarRelationRows (FieldF pure_fieldF fieldF_iff TotF pure_totF totF_iff)

/-- Some uncountable subset of `x` is free. -/
@[expose] def HasFreeSubset (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ D ∈ T, D ⊆ x ∧ ¬ HasInjectionIn T D ZFSet.omega ∧ IsFreeIn D

private def HasFreeF (T : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ w ∈ T, w = ZFSet.omega ∧ ∃ D ∈ T, D ⊆ x ∧ ¬ HasInjectionIn T D w ∧ FreeAt w D

private theorem pure_hasFreeF : PureFormula fun T (ρ : ℕ → ZFSet.{u}) ↦ HasFreeF T (ρ 0) := by
  unfold HasFreeF
  exact pure_ex ((PureDelta0.isOmega 0).toPureFormula.and (pure_ex
    ((PureDelta0.subset 0 2).toPureFormula.and ((PureFormula.hasInjectionIn 0 1).not.and
      (freeAt_def 1 0).toPureFormula))))

private theorem hasFreeF_iff {T : Set ZFSet.{u}} [TransitiveModel T] {x : ZFSet.{u}} :
    HasFreeF T x ↔ HasFreeSubset T x :=
  ⟨fun ⟨_, _, rfl, h⟩ ↦ h, fun h ↦ ⟨_, omega_mem, rfl, h⟩⟩

/-- The formula which says that `x` has an uncountable free subset in each generic extension. -/
private noncomputable def freePsi : Set ZFSet.{u} → (ℕ → ZFSet.{u}) → Prop :=
  (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose

private theorem pure_freePsi : PureFormula (freePsi.{u}) :=
  (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose_spec.1

private theorem freePsi_iff (N : CTM.{u}) (P : ForcingPoset N.carrier) (ho : P.one = ∅)
    {x : ZFSet.{u}} (hx : x ∈ N.carrier) :
    freePsi N.carrier (envCons P.P (envCons P.le fun _ ↦ x)) ↔
      ∀ H (hH : IsGeneric P H), HasFreeSubset (N.extend P hH).carrier x := by
  have hs := (modelFormula_forcedF.{u} (pure_hasFreeF.{u}).exists_formula.choose 0 1 2).choose_spec
  refine ((hs.2 N.carrier N.model _ ?_).trans
    (forcedF_iff (fun T hT ↦ (pure_hasFreeF.{u}).exists_formula.choose_spec T hT.trans) N P ho
      hx)).trans (forall₂_congr fun _ _ ↦ hasFreeF_iff)
  rintro (_ | _ | i)
  exacts [P.P_mem, P.le_mem, hx]

/-- **The formula for the orders which add free sets.** The first variable is the order. -/
def FreeingForm (T : Set ZFSet.{u}) (ρ : ℕ → ZFSet.{u}) : Prop :=
  ∃ R ∈ T, (FieldF T (ρ 0) R ∧ PicF T R (ρ 0) ∧ TotF T R (ρ 0)) ∧ ∃ w ∈ T, w = ZFSet.omega ∧
    ∀ A ∈ T, ∀ F ∈ T, FamilyAt T w A F → freePsi T (envCons R (envCons (ρ 0) fun _ ↦ A))

theorem pure_freeingForm : PureFormula (FreeingForm.{u}) := by
  refine pure_ex (.and (.and (pure_fieldF 1 0) (.and (pure_picF 0 1) (pure_totF 0 1)))
    (pure_ex (.and (PureDelta0.isOmega 0).toPureFormula (pure_all (pure_all (.imp
      (familyAt_def 2 1 0) ?_))))))
  refine (pure_freePsi.reindex (fun | 0 => 3 | 1 => 4 | _ => 1)).of_iff fun T _ ρ _ ↦ ?_
  refine Iff.of_eq (congrArg _ ?_)
  funext i
  rcases i with _ | _ | i <;> rfl

/-- **The meaning of the formula.** -/
theorem freeingForm_iff (N : CTM.{u}) {X r a : ZFSet.{u}} {par : ℕ → ZFSet.{u}}
    (hX : X ∈ N.carrier) (hr : r ∈ N.carrier) (ho : IsOrderOn X r) :
    FreeingForm N.carrier (vars r a par) ↔
      (IsPicIn N.carrier (orderPoset hX hr ho) ∧ TotallyProper N.carrier (orderPoset hX hr ho)) ∧
        ∀ T ∈ N.carrier, ∀ F ∈ N.carrier, IsPointFamilyIn N.carrier T F →
          ∀ H (hH : IsGeneric (orderPoset hX hr ho) H),
            HasFreeSubset (N.extend _ hH).carrier T := by
  let Q := orderPoset hX hr ho
  have key {A F : ZFSet.{u}} (hA : A ∈ N.carrier) :
      (FamilyAt N.carrier ZFSet.omega A F → freePsi N.carrier (envCons Q.P
        (envCons r fun _ ↦ A))) ↔ (IsPointFamilyIn N.carrier A F →
          ∀ H (hH : IsGeneric Q H), HasFreeSubset (N.extend _ hH).carrier A) :=
    imp_congr familyAt_iff (freePsi_iff N Q rfl hA)
  unfold FreeingForm
  constructor
  · rintro ⟨R, hR, ⟨hf, h2, h3⟩, _, -, rfl, h⟩
    obtain rfl := (fieldF_iff hX hr ho hR).mp hf
    exact ⟨⟨(picF_iff Q).mp h2, (totF_iff Q).mp h3⟩, fun A hA F hF ↦ (key hA).mp (h A hA F hF)⟩
  · rintro ⟨⟨h2, h3⟩, h⟩
    exact ⟨Q.P, Q.P_mem, ⟨(fieldF_iff hX hr ho Q.P_mem).mpr rfl, (picF_iff Q).mpr h2,
      (totF_iff Q).mpr h3⟩, _, omega_mem, rfl, fun A hA F hF ↦ (key hA).mpr (h A hA F hF)⟩

end TopologyByExample.Forcing.PointProduct.FreeCopy
