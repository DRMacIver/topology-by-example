/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.TightModel.JointDiamond
public import TopologyByExample.OpenProblems.Resolved.TightModel.IdealCode
public import TopologyByExample.OpenProblems.Resolved.TightModel.PPI

/-!
# Assembly of the model requirements for the partition induction

The topology uses four inputs provided by the tree extension, two power
equalities, higher diamond, P₂₂ and the small-space principle. The latter
two sentences must hold in the very same extension.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal Order Function
open scoped TopologyByExample

namespace TopologyByExample.TightReflection

open CompactHausdorff OrdinalCombinatorics


open Forcing

/-- The internal assertions needed together in one countable transitive model. -/
def JointModel (M : CTM.{0}) : Prop :=
  Satisfies M.carrier arithmeticConsistent.sentence ∧
    StationaryIdeal.InModel M.carrier ∧ SmallCompact.InModel M.carrier ∧
      HighDiamond.HigherIn M.carrier

/-- Assemble the individual faithful sentences, given their joint realization. -/
def consistentOfJoint (h : ∃ M : CTM.{0}, JointModel M) :
    ConsistentWithZFC (TreeArithmetic ∧ Remainder) := by
  let M := h.choose
  have hm : JointModel M := h.choose_spec
  have h₁ : Satisfies M.carrier StationaryIdeal.sentence_exists.choose :=
    (StationaryIdeal.sentence_exists.choose_spec.2 _).mpr hm.2.1
  have h₂ : Satisfies M.carrier SmallCompact.sentence_exists.choose :=
    (SmallCompact.sentence_exists.choose_spec.2 _).mpr hm.2.2.1
  have h₃ : Satisfies M.carrier HighDiamond.consistent.sentence :=
    (HighDiamond.sentence_exists.choose_spec.2 _).mpr hm.2.2.2
  let p : ConsistentWithZFC P22 :=
    ⟨_, StationaryIdeal.sentence_exists.choose_spec.1, StationaryIdeal.faithful, M, h₁⟩
  let q : ConsistentWithZFC SmallPPI :=
    ⟨_, SmallCompact.sentence_exists.choose_spec.1, SmallCompact.faithful, M, h₂⟩
  let r := q.and HighDiamond.consistent ⟨M, h₂, h₃⟩
  let t := p.and r ⟨M, h₁, h₂, h₃⟩
  exact arithmeticConsistent.and t ⟨M, hm.1, h₁, h₂, h₃⟩

/-- Sufficient conditions immediately before and after the final tree. -/
theorem joint_of_tree (N : CTM.{0}) {S : ZFSet.{0}} (hS : S ∈ N.carrier)
    (hT : IsBinarySouslinTreeIn N.carrier S) {G : Set ZFSet.{0}}
    (hG : IsGeneric (b3SouslinTreePoset S hS hT) G)
    (hb : ¬ BoundingNumberEqAleph1In N.carrier)
    (hs : ¬ SplittingNumberEqAleph1In N.carrier)
    (hc : ContinuumEqAleph2In N.carrier) (hp : PowerAleph1EqContinuumIn N.carrier)
    (hd : HighDiamond.AboveTwo N.carrier)
    (h₁ : StationaryIdeal.InModel (N.extend _ hG).carrier)
    (h₂ : SmallCompact.InModel (N.extend _ hG).carrier) :
    JointModel (N.extend _ hG) :=
  ⟨satisfies_arithmetic N hS hT hG hb hs hc hp, h₁, h₂, (tree_aboveTwo N hS hT hG hd).restricted⟩

end TopologyByExample.TightReflection
