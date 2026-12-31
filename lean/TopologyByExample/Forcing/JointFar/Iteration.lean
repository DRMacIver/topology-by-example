/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.JointRows
import TopologyByExample.Forcing.FarRelationRows.FreeForm
import TopologyByExample.Forcing.FarRelationRows.SmallCopy
import TopologyByExample.Forcing.FormulaMeta.Tactic
import TopologyByExample.Forcing.Iteration.Iterand.Choice
import TopologyByExample.Forcing.JointFar.Stage
import TopologyByExample.Forcing.JointProfiles.GroundChoice

/-!
# Iterating the joint free-sequence construction

At each limit stage we want a totally proper poset satisfying the isomorphism condition
and adding a free sequence for each splitting relation of being far in the intermediate
model. The construction under CH is enough. Without CH we may choose the trivial poset,
since the iteration theorem only needs the free sequences at stages where CH holds.

The definability requirement applies to these three properties of the order. The
construction of its conditions, including the choice of an ultrafilter, plays no role
in the recursion defining the iteration.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel TreePoset ProperIteration NamedOrder

namespace Joint

private def Stage (V : Set ZFSet.{u}) [TransitiveModel V] (P l : ZFSet.{u}) : Prop :=
  PicF V P l ∧ TotF V P l ∧ (CHIn V → ∀ R ∈ V,
    R ⊆ ZFSet.prod (powersetIn V ZFSet.omega) (powersetIn V ZFSet.omega) →
    IsFarOn ZFSet.omega (powersetIn V ZFSet.omega) R →
    IsSplittingFarOn ZFSet.omega (powersetIn V ZFSet.omega) R →
      ForcesFree V P l (ZFSet.pair (ZFSet.pair (aleph1In V) (powersetIn V ZFSet.omega)) R))

private theorem uniform_stage : Uniform.{u} fun V _ ρ ↦ Stage V (ρ 0) (ρ 1) := by
  refine .and (.of_pure (pure_picF 0 1)) (.and (.of_pure (pure_totF 0 1)) ?_)
  have hfar := Uniform.bounded (isFarOn_def.{u} 0 1 2)
  have hfree := Uniform.of_pure (pure_forcesFree.{u} 0 1 2)
  unfold IsSplittingFarOn
  uform_auto [hfar, hfree]

private theorem exists_stage (N : CTM.{u}) :
    ∃ Q : ForcingPoset N.carrier, Q.one = ∅ ∧ Stage N.carrier Q.P Q.le := by
  by_cases hc : CHIn N.carrier
  · obtain ⟨Q, ho, hp, ht, hf⟩ := exists_stagePoset N hc
    exact ⟨Q, ho, (picF_iff Q).mpr hp, (totF_iff Q).mpr ht, fun _ R hR hs h h' ↦
      (forcesFree_iff ho (Set.Subset.refl _) hR).mpr (hf R hR hs h h')⟩
  obtain ⟨Q, ho, hp, ht⟩ := exists_trivial_pic N.carrier
  exact ⟨Q, ho, (picF_iff Q).mpr hp, (totF_iff Q).mpr ht, fun h ↦ (hc h).elim⟩

end Joint

/-- In all the joint iterations without Souslin trees we may arrange that every
splitting relation of being far has a free sequence of length `ω₁`. -/
theorem hasJointIterands_splittingFar :
    HasJointIterands fun N : CTM.{u} ↦ SplittingFarHasFreeSequenceIn N.carrier := by
  obtain ⟨M, hM, hc⟩ := exists_isGround_choice.{u}
  obtain ⟨S, hS⟩ := Iterand.exists_supplies (M := M) aleph2In_mem isOrdinal_aleph2In hc
    (Φ := Joint.Stage) Joint.uniform_stage Joint.exists_stage
  refine hasJointIterands_of_frees ⟨M, hM, S, hS.mono fun _ Q h ↦ (picF_iff Q).mp h.2.1,
    hS.mono fun _ Q h ↦ (totF_iff Q).mp h.2.2.1, hS.mono ?_⟩
  intro N Q h hCH _ _ R hR hs hf hsp
  exact (forcesFree_iff h.1 (Set.Subset.refl _) hR).mp (h.2.2.2 hCH R hR hs hf hsp)

end TopologyByExample.Forcing.FarRelationRows
