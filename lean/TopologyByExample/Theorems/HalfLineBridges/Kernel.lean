/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HalfLineBridges.RegularPoints

/-!
# The intersection of regular open neighbourhoods

A point belonging to the regular open neighbourhood kernel of
another cannot have a closed neighbourhood missing that point.
Within any Hausdorff open subspace the kernel is a singleton.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.HalfLineBridges

namespace Invariance

open Circles Bands

variable {Y : Type*} [TopologicalSpace Y]

/-- The intersection of all regular open neighbourhoods of a point.
One can use arbitrary neighbourhoods in the test since their
interiors are still neighbourhoods. -/
def kernel (y : Y) : Set Y := {z | ∀ U ∈ 𝓝 y, closure U ∈ 𝓝 z}

theorem invariant (e : Y ≃ₜ Y) {y z : Y} (h : z ∈ kernel y) :
    e z ∈ kernel (e y) := by
  intro U hu
  have hv := h _ (e.continuous.continuousAt.preimage_mem_nhds hu)
  have hs : e ⁻¹' closure U ∈ 𝓝 z :=
    mem_of_superset hv (e.continuous.closure_preimage_subset U)
  exact (e.isOpenEmbedding.map_nhds_eq z) ▸ (show closure U ∈ map e (𝓝 z) from hs)

theorem meet {y z : Y} (h : z ∈ kernel y) {U V : Set Y} (hu : U ∈ 𝓝 y)
    (hv : V ∈ 𝓝 z) : (V ∩ U).Nonempty :=
  mem_closure_iff_nhds.mp (mem_of_mem_nhds (h U hu)) V hv

theorem regular_eq [T1Space Y] {y z : Y} (h : z ∈ kernel y) (hr : RegularPoint z) :
    z = y := by
  by_contra hn
  obtain ⟨V, hv, hc, hs⟩ := hr {y}ᶜ (isOpen_compl_singleton.mem_nhds hn)
  obtain ⟨w, hw, hw'⟩ := meet h (hc.isOpen_compl.mem_nhds
    (show y ∈ Vᶜ from fun hy ↦ hs hy rfl)) hv
  exact hw' hw

theorem hausdorff {Z : Type*} [TopologicalSpace Z] [T2Space Z] {f : Z → Y}
    (hf : IsOpenEmbedding f) {a b : Z} (h : f b ∈ kernel (f a)) : b = a := by
  by_contra hn
  obtain ⟨U, V, hu, hv, ha, hb, hd⟩ := t2_separation (Ne.symm hn)
  obtain ⟨_, ⟨v, hv', rfl⟩, u, hu', he⟩ := meet h
    (hf.image_mem_nhds.mpr (hu.mem_nhds ha)) (hf.image_mem_nhds.mpr (hv.mem_nhds hb))
  exact disjoint_left.mp hd hu' ((hf.injective he).symm ▸ hv')

end Invariance

end TopologyByExample.HalfLineBridges
