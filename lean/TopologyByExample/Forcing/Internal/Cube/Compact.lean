/-
Copyright (c) 2027 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Internal.Cube.Topology
public import TopologyByExample.Forcing.Internal.Compacta.Maximal
import TopologyByExample.Forcing.FormulaMeta.InModel

/-!
# Compactness of the binary cube inside a transitive model

For every maximal family `J` of internal subsets without a finite subcover, choose the bit
at each coordinate that is constant outside finitely many members of `J`. The resulting
point belongs to the model by separation. Outside finitely many members of `J` all points
agree with it on any given finite list of coordinates. So no neighbourhood of it can
belong to `J`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.InternalCube

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M] {I J : ZFSet.{u}}

/-- Coordinates whose zero side lies in some member of `J`. -/
private def pt (M : Set ZFSet.{u}) [TransitiveModel M] (I J : ZFSet.{u}) : ZFSet.{u} :=
  ZFSet.sep (fun i ↦ ∃ U ∈ J, ∀ z ∈ powersetIn M I, i ∉ z → z ∈ U) I

private theorem pt_mem (hI : I ∈ M) (hJ : J ∈ M) : pt M I J ∈ powersetIn M I := by
  unfold pt
  exact (mem_powersetIn hI).mpr ⟨by in_model, ZFSet.sep_subset⟩

private theorem outside_bit (hI : I ∈ M)
    (hj : FiniteCover.Maximal M (powersetIn M I) (powersetIn M (powersetIn M I)) J)
    (i : ZFSet.{u}) (hi : i ∈ I) :
    Internal.Outside M (powersetIn M I) J (fun z ↦ i ∈ z ↔ i ∈ pt M I J) := by
  have hp := powersetIn_mem hI
  by_cases hy : i ∈ pt M I J
  · obtain ⟨U, hU, hu⟩ := (ZFSet.mem_sep.mp hy).2
    refine ⟨{U}, singleton_mem_finSubsetsIn (powersetIn_mem hp) (hj.sub hU),
      fun _ h ↦ ZFSet.mem_singleton.mp h ▸ hU, fun z hz he ↦ iff_of_true ?_ hy⟩
    exact Classical.byContradiction fun hn ↦ he U (ZFSet.mem_singleton.mpr rfl) (hu z hz hn)
  · let U := ZFSet.sep (fun z ↦ i ∉ z) (powersetIn M I)
    have hU : U ∈ powersetIn M (powersetIn M I) :=
      (mem_powersetIn hp).mpr ⟨by unfold U; in_model, ZFSet.sep_subset⟩
    have hn : U ∉ J := fun hu ↦ hy (ZFSet.mem_sep.mpr
      ⟨hi, U, hu, fun z hz hn ↦ ZFSet.mem_sep.mpr ⟨hz, hn⟩⟩)
    obtain ⟨F, hF, hFs, hf⟩ := hj.covers U hU hn
    refine ⟨F, hF, hFs, fun z hz he ↦ iff_of_false (fun hiz ↦ ?_) hy⟩
    obtain ⟨W, hW, hzW⟩ := hf z hz fun h ↦ (ZFSet.mem_sep.mp h).2 hiz
    exact he W hW hzW

/-- Compactness of the internal binary cube for every index set of the model. -/
theorem compact (hI : I ∈ M) : Internal.Compact M (powersetIn M I) (opens M I) := by
  have hp := powersetIn_mem hI
  apply Internal.compact_of_maximal hp (opens_mem hI) (fun _ hU ↦ (isTopology hI).subset hU)
  intro J hj
  refine ⟨_, pt_mem hI hj.mem, fun U hU hy ↦ ?_⟩
  obtain ⟨F, hF, he⟩ := ((mem_opens hI).mp hU).2 _ hy
  have ho := Internal.outside_finite (P := fun i z ↦ i ∈ z ↔ i ∈ pt M I J)
    hp (finite_of_mem_finSubsetsIn hI hF) fun i hi ↦
      outside_bit hI hj i (subset_of_mem_finSubsetsIn hI hF hi)
  exact ho.not_mem hp hj he

end TopologyByExample.Forcing.InternalCube
