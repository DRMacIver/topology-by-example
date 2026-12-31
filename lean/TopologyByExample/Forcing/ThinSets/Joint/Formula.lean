/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ThinSets.Joint.Combine
public import TopologyByExample.Forcing.FreePoints.LimitStages
public import TopologyByExample.Forcing.Iteration.Iterand.Choice
import TopologyByExample.Forcing.FarRelationRows.FreeForm
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.PartitionForcing.SmallSets
import TopologyByExample.Forcing.ThinSets.Formula
import TopologyByExample.Forcing.ThinSets.Sentence

/-!
# Choosing a joint stage by a uniform formula

Specify the effects of the forcing on the relations in the current model.
The choice of a stage can then be made in the ground model. The only
parameter besides the order is the fixed family of reals.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

universe u

namespace TopologyByExample.Forcing.ThinSets.Joint

open TransitiveModel TreePoset ProperIteration RowHitting NamedOrder FarRelationRows
open FarRelationRows.Joint

private def ThinF (V : Set ZFSet.{u}) (x : ZFSet.{u}) : Prop :=
  ∃ X ∈ V, ∃ R ∈ V, x = ZFSet.pair X R ∧ Witness V ZFSet.omega X X R

private theorem uniform_thinF : Uniform.{u} fun V _ ρ ↦ ThinF V (ρ 0) := by
  unfold ThinF Witness
  uform_auto

private def ForcesThin : Set ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → ZFSet.{u} → Prop :=
  ForcedF uniform_thinF.{u}.choose

private theorem uniform_forcesThin : Uniform.{u} fun V _ ρ ↦ ForcesThin V (ρ 0) (ρ 1) (ρ 2) := by
  obtain ⟨φ, hφ, h⟩ := modelFormula_forcedF.{u} uniform_thinF.{u}.choose 0 1 2
  exact (Uniform.of_pure hφ).of_iff h

private theorem forcesThin_iff {N : CTM.{u}} {P : ForcingPoset N.carrier} (ho : P.one = ∅)
    {X R : ZFSet.{u}} (hX : X ∈ N.carrier) (hR : R ∈ N.carrier)
    (hr : R ⊆ ZFSet.prod X X) (ha : Admits N.carrier X R) :
    ForcesThin N.carrier P.P P.le (ZFSet.pair X R) ↔
      ∀ H (hH : IsGeneric P H), HasThinSet (N.extend P hH).carrier X R := by
  refine (forcedF_iff (Θ := ThinF) (θ := uniform_thinF.{u}.choose)
    (fun V _ ↦ uniform_thinF.choose_spec V) N P ho (pair_mem hX hR)).trans ?_
  refine forall₂_congr fun H hH ↦ ?_
  have hsub : N.carrier ⊆ (N.extend _ hH).carrier := subset_genericExtension _ hH.one_mem
  rw [← witness_iff (hsub hX) (p := X) (q := X) subset_rfl hr ha.self]
  constructor
  · rintro ⟨X', -, R', -, he, h⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact h
  · exact fun h ↦ ⟨X, hsub hX, R, hsub hR, rfl, h⟩

private def Fits (T : Test.{u}) (V : Set ZFSet.{u}) [TransitiveModel V] (P l X : ZFSet.{u}) :
    Prop :=
  PicF V P l ∧ TotF V P l ∧ (CHIn V → X ⊆ realsIn V → ¬ IsCountableIn V X →
    (∀ R ∈ V, R ⊆ ZFSet.prod (realsIn V) (realsIn V) → T.holds V R →
      ForcesFree V P l (ZFSet.pair (ZFSet.pair (aleph1In V) (realsIn V)) R)) ∧
    (∀ R ∈ V, R ⊆ ZFSet.prod X X → Admits V X R → ForcesThin V P l (ZFSet.pair X R)) ∧
    PointProduct.FreeCopy.Frees V l)

private theorem uniform_fits (T : Test.{u}) :
    Uniform.{u} fun V _ ρ ↦ Fits T V (ρ 0) (ρ 1) (ρ 2) := by
  refine .and (.of_pure (pure_picF 0 1)) (.and (.of_pure (pure_totF 0 1)) ?_)
  have hfree := Uniform.of_pure (pure_forcesFree.{u} 0 1 2)
  have hpoints := Uniform.of_pure (PointProduct.FreeCopy.pure_frees.{u} 0)
  have ht := T.uniform
  unfold realsIn
  uform_auto [ht, hfree, hpoints, uniform_admits, uniform_forcesThin]

private theorem exists_fits {T : Test.{u}} (h : T.HasStage) (N : CTM.{u}) {X : ZFSet.{u}}
    (hX : X ∈ N.carrier) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ Fits T N.carrier Q.P Q.le X := by
  by_cases hc : CHIn N.carrier ∧ X ⊆ realsIn N.carrier ∧ ¬ IsCountableIn N.carrier X
  · obtain ⟨Q, ho, hp, ht, hf, ha, hq⟩ := exists_stage_of_free h N hc.1 hX hc.2.1 hc.2.2
    refine ⟨Q, ho, (picF_iff Q).mpr hp, (totF_iff Q).mpr ht, fun _ _ _ ↦ ⟨?_, ?_, hq⟩⟩
    · exact fun R hR hr ha ↦ (forcesFree_iff ho (Set.Subset.refl _) hR).mpr (hf R hR hr ha)
    · exact fun R hR hr hd ↦ (forcesThin_iff ho hX hR hr hd).mpr (ha R hR hr hd)
  obtain ⟨Q, ho, hp, ht⟩ := exists_trivial_pic N.carrier
  exact ⟨Q, ho, (picF_iff Q).mpr hp, (totF_iff Q).mpr ht,
    fun h₁ h₂ h₃ ↦ (hc ⟨h₁, h₂, h₃⟩).elim⟩

/-- The joint iterand at the limit stages. Its effects are required when CH holds
and the first uncountable ordinal is still that of the ground model. -/
theorem exists_spec {T : Test.{u}} (h : T.HasStage) {M : CTM.{u}}
    (hC : HasDefinableChoice M.carrier) {X : ZFSet.{u}} (hX : X ∈ M.carrier)
    (hs : X ⊆ realsIn M.carrier) (hi : HasBijectionIn M.carrier (aleph1In M.carrier) X) :
    ∃ J : CSIterSpec M (aleph2In M.carrier), Supplies J fun N Q ↦
      IsPicIn N.carrier Q ∧ TotallyProper N.carrier Q ∧
        (CHIn N.carrier → aleph1In N.carrier = aleph1In M.carrier →
          T.Frees N Q ∧ AddsThinSets X N Q ∧ AddsFreeSets N Q) := by
  obtain ⟨J, hJ⟩ := Iterand.exists_spec_of_property (M := M) aleph2In_mem isOrdinal_aleph2In hC
    (uniform_fits T) (fun _ _ _ _ ↦ check ∅ X)
    (fun _ ↦ .const (check_mem (empty_mem _) hX))
    (fun _ _ P ho _ ↦ isName_check (ho ▸ P.one_mem_P) X) fun _ _ P ho G hG ↦ by
      change ∃ Q : ForcingPoset (M.extend P hG).carrier, Q.one = ∅ ∧
        Fits T (M.extend P hG).carrier Q.P Q.le (val G (check ∅ X))
      rw [val_check (ho ▸ hG.one_mem)]
      exact exists_fits h _ (subset_genericExtension _ hG.one_mem hX)
  refine ⟨J, fun β hβ P ho Q hq hr ht G hG ↦ ?_⟩
  obtain ⟨hoq, hq⟩ := hJ β hβ P ho Q hq hr ht G hG
  change Fits T (M.extend P hG).carrier (Q.eval hG).P (Q.eval hG).le (val G (check ∅ X)) at hq
  rw [val_check (ho ▸ hG.one_mem)] at hq
  refine ⟨(picF_iff _).mp hq.1, (totF_iff _).mp hq.2.1, fun hc h1 ↦ ?_⟩
  have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
  have hu : ¬ IsCountableIn (M.extend P hG).carrier X := by
    obtain ⟨e, he, hei, -⟩ := hi
    exact fun ht ↦ not_isCountableIn_aleph1In
      (hasInjectionIn_trans aleph1In_mem (hsub hX) omega_mem ⟨e, hsub he, by rwa [h1]⟩ ht)
  obtain ⟨hf, ha, hpt⟩ := hq.2.2 hc (hs.trans (PartitionForcing.realsIn_mono hsub)) hu
  exact ⟨fun R hR hr hd ↦ (forcesFree_iff hoq (Set.Subset.refl _) hR).mp (hf R hR hr hd),
    fun R hR hr hd ↦ (forcesThin_iff hoq (hsub hX) hR hr hd).mp (ha R hR hr hd),
    fun _ ↦ ((PointProduct.FreeCopy.frees_iff hoq).mp hpt).2⟩

end TopologyByExample.Forcing.ThinSets.Joint
