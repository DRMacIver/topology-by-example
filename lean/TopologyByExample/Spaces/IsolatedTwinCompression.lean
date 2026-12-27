/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.IsolatedTwinCollapse
public import TopologyByExample.Spaces.TwinPatchCompression
public import TopologyByExample.Theorems.MoreCompressions

/-!
# When the surviving pairs allow a metric compression

The number of double fibres is the exact threshold for selective
subspaces. A countable exceptional set can be encoded by clopen
singletons.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedTwins.Data

open Set Topology TopologicalSpace TwinPatches Cardinal

variable (D : Data)

theorem compression (h : D.extra.Countable) : SeparableCompression D.Space := by
  let S := D.code ⁻¹' D.extra
  have : Countable S := (D.countable_preimage h).to_subtype
  let f (x : D.Space) (a : S) := ({a.val} : Set D.Space).boolIndicator x
  have hf : Continuous f :=
    continuous_pi fun a ↦ (continuous_boolIndicator_iff_isClopen _).mpr
      ⟨isClosed_singleton, D.isolated _ a.property⟩
  apply SeparableCompression.of_injection (D.continuous_code.prodMk hf)
  intro x y hxy
  have he := (Prod.mk.inj hxy).1
  by_cases hs : x ∈ S
  · have ha : f x ⟨x, hs⟩ = true := (mem_iff_boolIndicator _ _).mp (mem_singleton x)
    have hb : f y ⟨x, hs⟩ = true := (congrFun (congrArg Prod.snd hxy) ⟨x, hs⟩).symm.trans ha
    exact (show y = x from (mem_iff_boolIndicator _ _).mpr hb).symm
  exact D.unique he hs

theorem of_compression (h : D.Selective) (hc : SeparableCompression D.Space) :
    D.extra.Countable := by
  obtain ⟨t, ht, hm, he⟩ := hc.exists_topology
  have hu := @System.second_countable D.Space t hm he
  have ht' : @T25Space D.Space t := by
    let _ := t
    infer_instance
  exact @countable_of_injection D h D.Space t hu ht' id (continuous_id_of_le ht)
    Function.injective_id

theorem compression_iff (h : D.Selective) :
    SeparableCompression D.Space ↔ D.extra.Countable :=
  ⟨D.of_compression h, D.compression⟩

theorem submetrizable (h : D.extra.Countable) : SubmetrizableSpace D.Space := by
  constructor
  obtain ⟨t, ht, hm, -⟩ := (D.compression h).exists_topology
  exact ⟨t, ht, hm⟩

theorem submetrizable_iff (h : D.Selective) :
    SubmetrizableSpace D.Space ↔ D.extra.Countable := by
  refine ⟨fun _ ↦ D.of_compression h (SeparableCompression.of_no_closed_discrete_continuum ?_),
    D.submetrizable⟩
  rintro ⟨A, hc, hd, he⟩
  exact aleph0_lt_continuum.not_ge
    (he.trans (countableExtent_iff.mp (D.extent h) A hc hd).le_aleph0)

end TopologyByExample.IsolatedTwins.Data
