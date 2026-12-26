/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ConvergenceModels.Internal
public import TopologyByExample.Forcing.TightnessKept.Iterate
public import TopologyByExample.Forcing.Universe.Realised
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.PartitionForcing.Definability
import TopologyByExample.Forcing.QSetIteration.Model
import TopologyByExample.Forcing.QSetColumns.Tests
import all TopologyByExample.Forcing.TightnessKept.QSets
import all TopologyByExample.Forcing.Universe.Realised

/-!
# Splitting columns in the models with a small nonmeagre set and a `Q`-set

The finite support iterations which make the reals of a ground model of size `ℵ₁` into a `Q`-set
also satisfy the splitting columns condition. This gives joint models for this condition and the
two profiles with `𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)` and an uncountable `Q`-set, with and without a
Souslin tree. The same iteration data also give inseparable steps in those two extensions.

This file was written by Claude (Anthropic's AI model) and extended by Codex
(OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.SplittingColumns

open TransitiveModel UniverseProfile

/-- The set of questions is infinite. -/
private theorem hasInjectionIn_omega_prod {M₀ M : Set ZFSet.{u}} [TransitiveModel M₀]
    [TransitiveModel M] {F : ZFSet.{u}} (hω₀ : ZFSet.omega.{u} ∈ M₀)
    (hF : F = b3FinSubsetsIn M₀ ZFSet.omega) (hM : M₀ ⊆ M) (hI : ZFSet.prod rndBinSeqs.{u} F ∈ M) :
    HasInjectionIn M ZFSet.omega (ZFSet.prod rndBinSeqs.{u} F) := by
  have hω := hM hω₀
  have h0 := empty_mem M
  have hFM : F ∈ M := hM (hF ▸ b3FinSubsetsIn_mem hω₀)
  have hD : Definable2 M (fun n y ↦ ∃ a ∈ F, y = ZFSet.pair ∅ a ∧ n ∈ a ∧ ∀ m ∈ a, m = n) := by
    zfdef
  obtain ⟨f, hf, hff, hfs⟩ := exists_selector_of_definable hω hI hD fun n hn ↦ by
    have ha : insert n ∅ ∈ F := hF ▸ (mem_finSubsetsIn_iff hω₀).mpr
      ⟨fun x hx ↦ (ZFSet.mem_insert_iff.mp hx).elim (fun h ↦ h ▸ hn)
        fun h ↦ (ZFSet.notMem_empty _ h).elim, finite_insert (by simp)⟩
    exact ⟨_, ZFSet.pair_mem_prod.mpr ⟨empty_mem_rndBinSeqs, ha⟩, _, ha, rfl,
      ZFSet.mem_insert _ _, fun m hm ↦ (ZFSet.mem_insert_iff.mp hm).elim id
        fun h ↦ (ZFSet.notMem_empty _ h).elim⟩
  refine ⟨f, hf, hff, fun m hm n hn y _ h1 h2 ↦ ?_⟩
  obtain ⟨a, -, ha, hma, -⟩ := hfs m hm
  obtain ⟨b, -, hb, -, hnb⟩ := hfs n hn
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) h1] at ha
  rw [apply_eq_of_mem (isFunction_of_isFunc hff) h2] at hb
  exact hnb m ((ZFSet.pair_inj.mp (ha.symm.trans hb)).2 ▸ hma)

/-- The last model of the iteration satisfies the splitting columns condition. -/
private theorem splittingColumnsIn_of_ready {M₀ M : CTM.{u}} {d : EscapeData.{u}} {B : Book M}
    {s : Prop} {G : Set ZFSet.{u}} {hG : IsGeneric (B.poset B.index_top) G}
    (h : M₀.carrier ⊆ M.carrier ∧ GCHIn M.carrier ∧ d.Z = powersetIn M₀.carrier ZFSet.omega ∧
      d.F = b3FinSubsetsIn M₀.carrier ZFSet.omega ∧ (∃ j ∈ M.carrier, IsJoin d j) ∧
      B.Ready d (ZFSet.prod rndBinSeqs d.F) s ∧ B.Tame d (ZFSet.prod rndBinSeqs d.F))
    (hc : ContinuumEqAleph2In (M.extend _ hG).carrier)
    (hp : PowerAleph1EqContinuumIn (M.extend _ hG).carrier) :
    SplittingColumnsIn (M.extend _ hG).carrier := by
  obtain ⟨hsub, hGCH, hZ, hF, ⟨j, hj, hJ⟩, hr, hTame⟩ := h
  exact (splittingColumnsIn_iff hc).mpr ⟨hp, hr.smallTestsIn hGCH hTame
    (hasInjectionIn_omega_prod omega_mem hF hsub hr.questions) hj hJ hG hsub hZ hF⟩

private theorem qset_holds {N : CTM.{u}} (h : ContinuumEqAleph2In N.carrier)
    (hp : PowerAleph1EqContinuumIn N.carrier) (hQ : ExistsQSetIn N.carrier)
    (hc : ¬ MeagreCoveringEqAleph1In N.carrier) (hn : MeagreUniformityEqAleph1In N.carrier)
    (sh : Bool) (hT : sh ↔ ¬ ExistsBinarySouslinTreeIn N.carrier) :
    (withQSet true false true true false false false sh).Holds N.carrier := by
  have hs := meagreUniformityEqAleph1In_implies_splittingNumberEqAleph1In hn
  refine holds_of_cell ?_ hT (by simp [withQSet, hQ])
    (splittingNumberEqAleph1In_implies_towerNumberEqAleph1In hs) rfl rfl
  have h0 := continuumEqAleph2In_implies_not_chIn h
  have hb := meagreUniformityEqAleph1In_implies_boundingNumberEqAleph1In hn
  have hd := mt dominatingNumberEqAleph1In_implies_meagreCoveringEqAleph1In hc
  have hB := not_borelIn_of_not_meagreCoveringEqAleph1In hc
  have hP := not_closedPartitionIn_of_not_dominatingNumberEqAleph1In hd
  constructor <;> simp [withQSet, withTree, *]

/-- Splitting columns and inseparable steps hold together in the two Q-set iterations. -/
theorem realised_qset_columns_steps (sh : Bool) :
    ∃ N : CTM.{u}, (withQSet true false true true false false false sh).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier ∧
      InseparableStepsIn N.carrier := by
  obtain ⟨M₀, hGCH, T, hT, hST, -⟩ := exists_ctm_gch_souslinPair.{u}
  obtain ⟨M, d, B, G, hG, hd, h, hp, hQ, hc, hn, hno, hkeep⟩ :=
    exists_qset_iteration sh M₀ hGCH
  refine ⟨_, qset_holds h hp hQ hc hn sh ⟨hno, ?_⟩, h, splittingColumnsIn_of_ready hd h hp,
    inseparableStepsIn_of_ready hd⟩
  intro ha
  by_contra hs
  exact ha ⟨T, subset_genericExtension _ hG.one_mem (hd.1 hT), hkeep hs T hT hST⟩

/-- The splitting columns condition is consistent with `𝔠 = ℵ₂` and the profile
`𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)` with an uncountable `Q`-set and a Souslin tree. -/
theorem realised_qset_tree_splittingColumns :
    ∃ N : CTM.{u}, (withQSet true false true true false false false false).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨N, hp, h, hs, -⟩ := realised_qset_columns_steps.{u} false
  exact ⟨N, hp, h, hs⟩

/-- The splitting columns condition is consistent with `𝔠 = ℵ₂` and the profile
`𝔰 = 𝔟 = non(ℳ) = ℵ₁ < cov(ℳ)` with an uncountable `Q`-set and no Souslin trees. -/
theorem realised_qset_noTree_splittingColumns :
    ∃ N : CTM.{u}, (withQSet true false true true false false false true).Holds N.carrier ∧
      ContinuumEqAleph2In N.carrier ∧ SplittingColumnsIn N.carrier := by
  obtain ⟨N, hp, h, hs, -⟩ := realised_qset_columns_steps.{u} true
  exact ⟨N, hp, h, hs⟩

end TopologyByExample.Forcing.SplittingColumns

assert_standard_axioms TopologyByExample.Forcing.SplittingColumns.realised_qset_columns_steps
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_qset_tree_splittingColumns
assert_standard_axioms
  TopologyByExample.Forcing.SplittingColumns.realised_qset_noTree_splittingColumns
