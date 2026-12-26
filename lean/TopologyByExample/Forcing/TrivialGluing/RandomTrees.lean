/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.TrivialGluing.Linked
public import TopologyByExample.Forcing.Examples.RandomModel
import TopologyByExample.Forcing.ProperIteration.Iterands
import TopologyByExample.Forcing.PartitionForcing.Width
import TopologyByExample.Forcing.TrivialGluing.RandomReal
import TopologyByExample.Forcing.TrivialGluing.Embedding
import all TopologyByExample.Forcing.Examples.RandomModel
import all TopologyByExample.Forcing.RandomSouslin.RandomMeasure

/-!
# The poset of binary trees of positive measure

Random forcing for one real is presented as the set of the pruned binary trees of positive measure,
ordered by inclusion. This poset is equivalent to the poset `randomPoset` for the index set `ω`, in
which a condition is a tree together with an enumeration of indices. Hence it is separable. So it is
`σ`-linked, preserves the rows used for escaping pairs, and satisfies the isomorphism condition.

* `randomTrees`: the poset.
* `separable_randomTrees`, `keepsEscape_randomTrees`, `isPicIn_randomTrees`: the properties.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

open Set

namespace TopologyByExample.TrivialGluing

open Forcing Forcing.TransitiveModel Forcing.FilterMiller Forcing.ProperIteration
open Forcing.TrivialInPowerRows MeasureTheory

section Poset

variable (N : Set ZFSet.{u}) [TransitiveModel N]

/-- The pruned binary trees of positive measure in the model. -/
noncomputable def randomTreesP : ZFSet.{u} :=
  ZFSet.sep (fun T ↦ ZFSet.pair (idFunc ZFSet.omega) T ∈ rndPosetP N ZFSet.omega)
    (powersetIn N rndBinSeqs)

theorem randomTreesP_mem : randomTreesP N ∈ N := by
  have h1 : rndPosetP N ZFSet.omega.{u} ∈ N := rndPosetP_mem omega_mem
  have h2 : idFunc ZFSet.omega.{u} ∈ N := idFunc_mem omega_mem
  exact sep_mem_of_definable (by zfdef) (powersetIn_mem rndBinSeqs_mem)

private theorem idFunc_injection :
    IsInjection ZFSet.omega ZFSet.omega (idFunc ZFSet.omega.{u}) :=
  rnd_idFunc_isInjection fun _ h ↦ h

variable {N}

private theorem mem_randomTreesP {T : ZFSet.{u}} :
    T ∈ randomTreesP N ↔ T ∈ N ∧ rndIsPrunedTree T ∧ 0 < rndMeas T := by
  rw [randomTreesP, ZFSet.mem_sep, mem_powersetIn rndBinSeqs_mem, mem_rndPosetP omega_mem]
  constructor
  · rintro ⟨⟨h1, -⟩, e, -, T', -, he, -, -, h2, h3⟩
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨h1, h2, h3⟩
  · rintro ⟨h1, h2, h3⟩
    exact ⟨⟨h1, h2.1.1⟩, _, (mem_funsIn omega_mem omega_mem).mpr
      ⟨idFunc_mem omega_mem, idFunc_injection.1⟩, T, (mem_powersetIn rndBinSeqs_mem).mpr
        ⟨h1, h2.1.1⟩, rfl, idFunc_injection, fun i h ↦
          mem_ran.mpr ⟨i, pair_mem_idFunc.mpr ⟨h, rfl⟩⟩, h2, h3⟩

/-- Conditions are sets of finite binary sequences. -/
theorem randomTreesP_subset {T : ZFSet.{u}} (h : T ∈ randomTreesP N) : T ⊆ rndBinSeqs :=
  (mem_randomTreesP.mp h).2.1.1.1

private theorem full_mem : rndBinSeqs.{u} ∈ randomTreesP N :=
  mem_randomTreesP.mpr ⟨rndBinSeqs_mem, rndBinSeqs_isPrunedTree, by
    rw [rndMeas_rndBinSeqs]
    norm_num⟩

variable (N)

/-- **Random forcing for one real**: the pruned binary trees of positive measure, ordered by
inclusion. -/
noncomputable def randomTrees : ForcingPoset N where
  P := randomTreesP N
  le := ZFSet.pairSep (fun S T ↦ S ⊆ T) (randomTreesP N) (randomTreesP N)
  one := rndBinSeqs
  P_mem := randomTreesP_mem N
  le_mem := pairSep_mem (by zfdef) (randomTreesP_mem N) (randomTreesP_mem N)
  one_mem := rndBinSeqs_mem
  one_mem_P := full_mem
  le_subset := fun z hz ↦ by
    obtain ⟨S, hS, T, hT, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨hS, hT⟩
  le_refl := fun T hT ↦ ZFSet.mem_pairSep.mpr ⟨T, hT, T, hT, rfl, fun _ h ↦ h⟩
  le_trans := fun _ _ _ h h' ↦ by
    obtain ⟨S, hS, T, -, he, h1⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    obtain ⟨T', -, R, hR, he, h2⟩ := ZFSet.mem_pairSep.mp h'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ZFSet.mem_pairSep.mpr ⟨_, hS, _, hR, rfl, fun _ h ↦ h2 (h1 h)⟩
  le_one := fun T hT ↦ ZFSet.mem_pairSep.mpr ⟨T, hT, _, full_mem, rfl, randomTreesP_subset hT⟩

/-- The order is inclusion. -/
theorem randomTrees_le {S T : ZFSet.{u}} :
    (randomTrees N).Le S T ↔ S ∈ randomTreesP N ∧ T ∈ randomTreesP N ∧ S ⊆ T := by
  constructor
  · intro h
    obtain ⟨S', hS, T', hT, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hS, hT, h⟩
  · exact fun ⟨hS, hT, h⟩ ↦ ZFSet.mem_pairSep.mpr ⟨S, hS, T, hT, rfl, h⟩

end Poset

/-! ### Separability -/

/-- The trees with the identical enumeration of indices are dense in random forcing. -/
private theorem denseEmbedding (N : Set ZFSet.{u}) [TransitiveModel N] :
    DenseEmbedding (randomTrees N) (randomPoset N ZFSet.omega omega_mem fun _ h ↦ h)
      (ZFSet.pairSep (fun T c ↦ c = ZFSet.pair (idFunc ZFSet.omega) T) (randomTreesP N)
        (rndPosetP N ZFSet.omega)) := by
  have hid := idFunc_injection.{u}
  have hidN : idFunc ZFSet.omega.{u} ∈ N := idFunc_mem omega_mem
  have hP (T : ZFSet.{u}) (hT : T ∈ randomTreesP N) :
      ZFSet.pair (idFunc ZFSet.omega) T ∈ rndPosetP N ZFSet.omega := (ZFSet.mem_sep.mp hT).2
  have hm {T c : ZFSet.{u}} (h : ZFSet.pair T c ∈ ZFSet.pairSep
      (fun T c ↦ c = ZFSet.pair (idFunc ZFSet.omega) T) (randomTreesP N)
        (rndPosetP N ZFSet.omega)) : T ∈ randomTreesP N ∧
          c = ZFSet.pair (idFunc ZFSet.omega) T := by
    obtain ⟨T', hT, c', -, he, h⟩ := ZFSet.mem_pairSep.mp h
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    exact ⟨hT, h⟩
  refine ⟨pairSep_mem (by zfdef) (randomTreesP_mem N) (rndPosetP_mem omega_mem), fun T c h ↦ ?_,
    fun T hT ↦ ⟨_, ZFSet.mem_pairSep.mpr ⟨T, hT, _, hP T hT, rfl, rfl⟩⟩, fun c hc ↦ ?_,
    fun S c T d h h' ↦ ?_⟩
  · obtain ⟨hT, rfl⟩ := hm h
    exact ⟨hT, hP T hT⟩
  · obtain ⟨e, he, T, hT, rfl, hi, -, hTp, hTm⟩ := (mem_rndPosetP omega_mem).mp hc
    have hr : ran e ⊆ ran (idFunc ZFSet.omega.{u}) := fun x hx ↦ by
      obtain ⟨i, h⟩ := mem_ran.mp hx
      exact mem_ran.mpr ⟨x, pair_mem_idFunc.mpr ⟨(ZFSet.pair_mem_prod.mp (hi.1.1 h)).2, rfl⟩⟩
    have hT' := (mem_powersetIn rndBinSeqs_mem).mp hT
    have hpr := rndPullbackTree_isPrunedTree hi hid hTp
    have hpos : 0 < rndMeas (rndPullbackTree e (idFunc ZFSet.omega) T) := by
      rwa [← coinMeasure_branches (place_injective hid) hpr.1,
        branches_pullback hi hid hr hT'.2, coinMeasure_branches (place_injective hi) hTp.1]
    have hS : rndPullbackTree e (idFunc ZFSet.omega) T ∈ randomTreesP N :=
      mem_randomTreesP.mpr ⟨rndPullbackTree_mem ((mem_funsIn omega_mem omega_mem).mp he).1 hidN
        hT'.1, hpr, hpos⟩
    exact ⟨_, _, ZFSet.mem_pairSep.mpr ⟨_, hS, _, hP _ hS, rfl, rfl⟩,
      (mem_rndPosetLe omega_mem).mpr ⟨hP _ hS, hc, hr, fun _ h ↦ h⟩⟩
  · obtain ⟨hS, rfl⟩ := hm h
    obtain ⟨hT, rfl⟩ := hm h'
    rw [randomTrees_le, and_iff_right hS, and_iff_right hT]
    refine .symm ((mem_rndPosetLe (M := N) omega_mem).trans ?_)
    rw [rndPullbackTree_self hid (mem_randomTreesP.mp hT).2.1]
    exact ⟨fun h ↦ h.2.2.2, fun h ↦ ⟨hP S hS, hP T hT, fun _ h ↦ h, h⟩⟩

/-- **The poset of trees of positive measure is separable.** -/
theorem separable_randomTrees (W : CTM.{u}) : letI := W.model
    Separable W (randomTrees W.carrier) :=
  letI := W.model
  (separable_randomPoset W).of_embedding (denseEmbedding W.carrier)

/-- Random forcing preserves the rows used for escaping pairs. -/
theorem keepsEscape_randomTrees (W : CTM.{u}) : letI := W.model
    KeepsEscape W.carrier (randomTrees W.carrier) :=
  letI := W.model
  (separable_randomTrees W).sigmaLinkedIn.keepsEscape

/-- Random forcing satisfies the isomorphism condition. -/
theorem isPicIn_randomTrees (W : CTM.{u}) : letI := W.model
    IsPicIn W.carrier (randomTrees W.carrier) :=
  letI := W.model
  isPicIn_of_finSeqs (separable_randomTrees W).sigmaLinkedIn.isProperIn fun _ hp _ h ↦
    rndBinSeqs_subset_finSeqs (randomTreesP_subset hp h)

end TopologyByExample.TrivialGluing
