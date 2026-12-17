/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BiconnectedBridge
public import TopologyByExample.Theorems.BiconnectedBridgeTreeBasic

/-!
# The rim of a punctured Knaster–Kuratowski fan

Every nonempty clopen set meets an endpoint leg and thus contains its foot.
The complement of the feet is a nonempty open part of a Baire space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample.BiconnectedBridge

open KnasterKuratowski

/-- The feet of the endpoint legs. -/
def rim : Set Z := {z | z.val.2 = 0}

theorem closed_rim : IsClosed rim :=
  isClosed_singleton.preimage (continuous_snd.comp continuous_subtypeVal)

/-- Every nonempty clopen set contains a foot. -/
theorem clopen_hits_rim {V : Set Z} (hv : IsClopen V) (hn : V.Nonempty) :
    (V ∩ rim).Nonempty := by
  obtain ⟨z, hz⟩ := hn
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.mp hv.isOpen z hz
  obtain ⟨g, hc, he, hr, hg, hd⟩ := exists_near_mem (k := z.val)
    ⟨z.property.1, Ico_subset_Icc_self z.property.2.1⟩ True True hε
  let a : Z := ⟨g, hc, Ioo_subset_Ico_self hg, he.trans hr.symm⟩
  let b : Z := ⟨(g.1, 0), hc, ⟨le_rfl, by norm_num⟩,
    iff_of_true (he.mpr trivial) ⟨0, Rat.cast_zero⟩⟩
  exact ⟨b, mem_of_isClopen hv (a := a) rfl (hball hd), rfl⟩

/-- Removing all the feet leaves a nonmeagre set. -/
theorem second_rim : ¬IsMeagre (rimᶜ : Set Z) := by
  apply not_isMeagre_of_isOpen closed_rim.isOpen_compl
  exact ⟨q, by change ¬ (1 / 4 : ℝ) = 0; norm_num⟩

end TopologyByExample.BiconnectedBridge
