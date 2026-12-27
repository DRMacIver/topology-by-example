/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.FiberDiagram
public import Mathlib.Topology.Connected.Clopen

/-!
# Descent of zero-dimensionality

Compact fibers with dense singleton-fiber images and a closed discrete
off-diagonal relation preserve zero-dimensionality under quotients onto
Hausdorff Fréchet–Urysohn spaces.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.ConnectedCuts

open TopologicalSpace
open scoped Function

namespace SmallFibers

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] [ZeroDimensionalSpace X]
  [T2Space Y] [FrechetUrysohnSpace Y] {q : X → Y}

theorem clopen_image (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y}))
    (hs : Dense (simple q)) {C : Set X} (hc : IsClopen C)
    (h : ∀ x ∈ core q, ∀ z ∈ core q, q x = q z → x ∈ C → z ∈ C) :
    IsClopen (q '' (core q ∩ C)) := by
  refine ⟨core_image_closed hq hf hc.isClosed, ?_⟩
  have he : (q '' (core q ∩ C))ᶜ = q '' (core q ∩ Cᶜ) := by
    ext y
    constructor
    · intro hy
      obtain ⟨x, hx, rfl⟩ := (show y ∈ q '' core q from
        (core_onto hq hf hs).symm ▸ mem_univ y)
      exact ⟨x, ⟨hx, fun hm ↦ hy ⟨x, ⟨hx, hm⟩, rfl⟩⟩, rfl⟩
    · rintro ⟨z, ⟨hz, hn⟩, rfl⟩ ⟨x, ⟨hx, hm⟩, he⟩
      exact hn (h x hx z hz he hm)
  rw [← isClosed_compl_iff, he]
  exact core_image_closed hq hf hc.compl.isClosed

theorem zeroDimensional_quotient (hq : IsQuotientMap q) (hf : ∀ y, IsCompact (q ⁻¹' {y}))
    (hs : Dense (simple q)) (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) :
    ZeroDimensionalSpace Y := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  apply isTopologicalBasis_of_isOpen_of_nhds (s := {U : Set Y | IsClopen U})
    (fun _ h ↦ IsClopen.isOpen h)
  intro y G hy hG
  obtain ⟨V, hv, hm, ht⟩ := exceptional_neighborhood hq (hf y) hc hd
  have hs' : q ⁻¹' {y} ⊆ q ⁻¹' (V ∩ G) :=
    preimage_mono (singleton_subset_iff.mpr ⟨hm, hy⟩)
  obtain ⟨C, hC, h₁, h₂⟩ := compact_clopen (hf y) ((hv.inter hG).preimage hq.continuous) hs'
  obtain ⟨w, hw, e⟩ := (show y ∈ q '' core q from (core_onto hq hf hs).symm ▸ mem_univ y)
  refine ⟨_, clopen_image hq hf hs hC ?_, ⟨w, ⟨hw, h₁ e⟩, e⟩, ?_⟩
  · intro x hx z hz he hxc
    by_cases he' : x = z
    · exact he' ▸ hxc
    have hm' : q x ∈ exceptional q := ⟨x, ⟨hx, rfl⟩, z, ⟨hz, he.symm⟩, he'⟩
    exact h₁ (he.symm.trans (ht _ (h₂ hxc).1 hm'))
  · rintro _ ⟨x, ⟨_, hxc⟩, rfl⟩
    exact (h₂ hxc).2

theorem not_preconnected [Nontrivial Y] (hq : IsQuotientMap q)
    (hf : ∀ y, IsCompact (q ⁻¹' {y})) (hs : Dense (simple q))
    (hc : IsClosed (pairs q)) (hd : IsDiscrete (pairs q)) : ¬ PreconnectedSpace Y := by
  have := zeroDimensional_quotient hq hf hs hc hd
  intro h
  obtain ⟨y, z, hn⟩ := exists_pair_ne Y
  obtain ⟨C, hC, hy, hsub⟩ :=
    exists_isClopen_mem_of_isOpen (isClosed_singleton (x := z)).isOpen_compl (show y ≠ z from hn)
  exact hsub (show z ∈ C by rw [hC.eq_univ ⟨y, hy⟩]; exact mem_univ _) rfl

end SmallFibers

end TopologyByExample.ConnectedCuts
