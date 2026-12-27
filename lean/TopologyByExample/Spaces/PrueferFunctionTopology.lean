/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PrueferFunctionBasic
public import TopologyByExample.Theorems.CpExtraCompression
public import TopologyByExample.Theorems.CpExtraVector
import TopologyByExample.Theorems.CpExtraDensity

/-!
# Topology of the real function groups on Prüfer domains

Restriction to a countable dense set controls cardinality and yields
a separable metrizable compression. Finite interpolation gives the
countable chain condition even without separability of the function space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PrueferFunction

open Cardinal

variable (A : Set ℝ)

theorem hausdorff : T2Space (Space A) := PointwiseFunctionSpace.t2Space inferInstance

theorem completelyRegular : CompletelyRegularSpace (Space A) :=
  PointwiseFunctionSpace.completelyRegularSpace inferInstance

theorem vector : RealVectorTopologySpace (Space A) :=
  PointwiseFunctionSpace.realVectorTopology ⟨inferInstance, inferInstance, inferInstance,
    inferInstance⟩

theorem compression : SeparableCompression (Space A) :=
  PointwiseFunctionSpace.separableCompression (Pruefer.separable A)
    ⟨_, le_rfl, inferInstance, inferInstance⟩

theorem ccc : ∀ S : Set (Set (Space A)), (∀ U ∈ S, IsOpen U ∧ U.Nonempty) →
    S.PairwiseDisjoint id → S.Countable :=
  PointwiseFunctionSpace.countableChainCondition inferInstance inferInstance
    inferInstance inferInstance

theorem cardinality : #(Space A) = 𝔠 := by
  have := Pruefer.separable A
  obtain ⟨D, hd, hD⟩ := exists_countable_dense (Domain A)
  let r (f : Space A) (x : D) := f.toFun x.val
  have hr : Function.Injective r := by
    intro f g he
    apply PointwiseFunctionSpace.isEmbedding_toFun.injective
    exact hD.denseRange_subtypeVal.equalizer f.toContinuousMap.continuous
      g.toContinuousMap.continuous he
  apply le_antisymm
  · refine (mk_le_of_injective hr).trans ?_
    rw [mk_arrow, lift_id, lift_id, mk_real]
    exact (power_le_power_left continuum_ne_zero hd.le_aleph0).trans_eq continuum_power_aleph0
  let e (x : ℝ) : Space A := ⟨ContinuousMap.const _ x⟩
  let p : Domain A := Classical.arbitrary _
  have he : Function.Injective e :=
    fun x y h ↦ congrArg (fun f : Space A ↦ f.toFun p) h
  exact mk_real.symm.trans_le (mk_le_of_injective he)

end TopologyByExample.PrueferFunction
