/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.AlexandrovDiscrete
public import TopologyByExample.Theorems.CompactHausdorffProperties

/-!
# Radial products with an Alexandrov space

Project over the smallest neighbourhood of the second coordinate, then lift
a convergent well-ordered net from the first factor.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

open Filter Set Topology TopologicalSpace

namespace TopologyByExample

universe u v

/-- An Alexandrov right factor preserves radiality. -/
theorem radial_prod_alexandrov_right {X : Type u} {Y : Type v}
    [TopologicalSpace X] [TopologicalSpace Y] [RadialSpace X] [AlexandrovDiscrete Y] :
    RadialSpace (X × Y) := by
  apply RadialSpace.of_net.{max u v, u}
  rintro A ⟨x, y⟩ hx
  have hc : x ∈ closure {a : X | ∃ b ∈ nhdsKer {y}, (a, b) ∈ A} := by
    refine mem_closure_iff.mpr fun U ho hu ↦ ?_
    obtain ⟨⟨a, b⟩, ⟨ha, hb⟩, hab⟩ := mem_closure_iff.mp hx _
      (ho.prod isOpen_nhdsKer) ⟨hu, subset_nhdsKer (mem_singleton y)⟩
    exact ⟨a, ha, b, hb, hab⟩
  obtain ⟨S, hn, hl, hw, hS, ht⟩ := RadialSpace.out _ _ hc
  choose f hf ha using (show ∀ a : S, ∃ b ∈ nhdsKer {y}, (a.val, b) ∈ A from
    fun a ↦ hS a.property)
  have hy : Tendsto f atTop (𝓝 y) :=
    tendsto_def.mpr fun _ hu ↦ Eventually.of_forall fun a ↦
      nhdsKer_singleton_subset_iff_mem_nhds.mpr hu (hf a)
  exact ⟨S, hn, hl, hw, fun a ↦ (a.val, f a), ha, ht.prodMk_nhds hy⟩

end TopologyByExample
