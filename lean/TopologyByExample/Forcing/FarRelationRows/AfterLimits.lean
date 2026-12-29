/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FarRelationRows.Joint
public import TopologyByExample.Forcing.MillerModels.IterationGrouping
import TopologyByExample.Forcing.FarRelationRows.NoTree
import TopologyByExample.Forcing.NoNewReals.Sequences
import TopologyByExample.Forcing.NoNewReals.Total
import TopologyByExample.Forcing.ProperModels.TreeIterand

/-!
# The first real after a joint stage

In the iteration with a joint iterand at the limit stages, the poset
destroying Souslin trees at the odd stages and a fixed partner at the
remaining stages, every limit is followed two steps later by a partner
stage with the same sequences of reals. This allows the partner to supply
Miller grouping and simultaneous approximation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FarRelationRows

open TransitiveModel ProperIteration StageReflect RowHitting

variable {M : CTM.{u}} {S J A : CSIterSpec M (aleph2In M.carrier)} {G : Set ZFSet.{u}}

private theorem sequences_succ (hG : IsGeneric (full S) G)
    {β : ZFSet.{u}} (hβ : β ∈ aleph2In M.carrier) (hs : insert β β ∈ aleph2In M.carrier)
    (ht : TotallyProper (stage hG hβ).carrier ((csIterStageQ M S hβ).eval (generic_upTo hG hβ))) :
    (stage hG hβ).carrier ⊆ (stage hG hs).carrier ∧
      powersetIn (stage hG hs).carrier ZFSet.omega = powersetIn (stage hG hβ).carrier ZFSet.omega ∧
      ∀ X ∈ (stage hG hβ).carrier, funsIn (stage hG hs).carrier ZFSet.omega X =
        funsIn (stage hG hβ).carrier ZFSet.omega X := by
  obtain ⟨H, hH, he⟩ := exists_split_upTo hG hβ hs
  rw [CTM.eq_of_carrier_eq he]
  have hsub : (stage hG hβ).carrier ⊆ ((stage hG hβ).extend _ hH).carrier :=
    subset_genericExtension _ hH.one_mem
  refine ⟨hsub, ht.hasMasters.noNew.reals hH, fun X hX ↦ ?_⟩
  ext f
  rw [mem_funsIn omega_mem (hsub hX), mem_funsIn omega_mem hX]
  exact ⟨fun ⟨h, h'⟩ ↦ ⟨ht.hasMasters.sequence_mem hH hX h h', h'⟩,
    fun ⟨h, h'⟩ ↦ ⟨hsub h, h'⟩⟩

/-- The first partner after the limit works over the reals and sequences of the limit. -/
theorem JointIterand.afterLimits {Ψ : CTM.{u} → Prop} (hJ : JointIterand M J Ψ)
    (hG : IsGeneric (full (withJoint J A)) G)
    {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop} (hA : Supplies A Φ) :
    AfterLimits hG Φ := by
  intro α hα hl
  have h₁ := isLimitOrdinal_aleph2In.2.2 _ hα
  have h₂ := isLimitOrdinal_aleph2In.2.2 _ h₁
  have hodd : insert α α ∉ evens (aleph2In M.carrier) := fun h ↦
    (succ_mem_evens hα h₁).mp h (mem_evens_of_isLimitOrdinal hα hl)
  have heven := (succ_mem_evens h₁ h₂).mpr hodd
  have hn : insert (insert α α) (insert α α) ∉ ProperIteration.limits (aleph2In M.carrier) :=
    fun h ↦ ZFSet.mem_irrefl _ ((ZFSet.mem_sep.mp h).2.2.2 _ (ZFSet.mem_insert _ _))
  obtain ⟨hs, hr, hf⟩ := sequences_succ hG hα h₁
    ((agreesAtLimits_alternate _ _ hα hl).stage hJ.totallyProper hα (generic_upTo hG hα))
  obtain ⟨hs', hr', hf'⟩ := sequences_succ hG h₁ h₂
    (mix_of_notMem (evens_mem A.κ_mem) (supplies_treePoset_totallyProper A.κ_mem A.κ_ord)
      h₁ hodd (generic_upTo hG h₁))
  refine ⟨_, h₂, hs.trans hs', (hf' _ omega_mem).trans (hf _ omega_mem), ?_, fun _ hK ↦
    SameStage.stage (.trans (.mix_left (evens_mem A.κ_mem) heven)
      (.mix_right (ProperIteration.limits_mem A.κ_mem) hn)) hA h₂ hK⟩
  rw [hr', hr, hf' _ (hs (powersetIn_mem omega_mem)), hf _ (powersetIn_mem omega_mem)]

end TopologyByExample.Forcing.FarRelationRows
