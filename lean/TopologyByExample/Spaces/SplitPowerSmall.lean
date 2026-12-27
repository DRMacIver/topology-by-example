/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerCopies
public import TopologyByExample.Spaces.SplitPowerSize
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.GridProperties

/-!
# Local size obstructions

Every neighbourhood contains a copy of the full power, so the
nonmetrizability and size persist locally.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open Cardinal

variable {X : Type} [TopologicalSpace X]

theorem HasCopies.embeds (h : HasCopies X) {U : Set X} {x : X} (hu : U ∈ 𝓝 x) :
    ∃ g : X → U, IsEmbedding g := by
  obtain ⟨V, hv, ho, hx⟩ := mem_nhds_iff.mp hu
  obtain ⟨f, hf, hs⟩ := h V ho ⟨x, hx⟩
  exact ⟨_, hf.isEmbedding.codRestrict U (fun y ↦ hv (hs (mem_range_self y)))⟩

namespace SplitSet

variable (A : SplitSet) (I : Type) [Nonempty I]

theorem no_metric_patch {U : Set (I → A.Point)} {x : I → A.Point} (hu : U ∈ 𝓝 x) :
    ¬MetrizableSpace U := by
  intro _
  obtain ⟨_, hg⟩ := (A.copies I).embeds hu
  exact A.not_metric I hg.metrizableSpace

theorem not_local_metric : ¬LocallyMetrizableSpace (I → A.Point) := by
  intro h
  obtain ⟨U, hu, hm⟩ := h.out (fun _ ↦ OpenProblems.Solutions.TbeOp0149.mk (fun _ ↦ false) false)
  exact A.no_metric_patch I hu hm

theorem crowded : ¬HasIsolatedPoint (I → A.Point) := by
  rintro ⟨x, hx⟩
  exact A.no_metric_patch I (hx.mem_nhds rfl) inferInstance

theorem open_card [Countable I] {U : Set (I → A.Point)} (ho : IsOpen U) (hn : U.Nonempty) :
    #U = 𝔠 := by
  obtain ⟨x, hx⟩ := hn
  obtain ⟨_, he⟩ := (A.copies I).embeds (ho.mem_nhds hx)
  exact ((mk_set_le _).trans_eq (A.card I)).antisymm
    ((A.card I).ge.trans (mk_le_of_injective he.injective))

end SplitSet

end TopologyByExample.SplitPower
