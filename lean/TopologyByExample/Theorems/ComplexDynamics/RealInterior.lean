/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PlaneTopology.ReflectedHulls
public import Mathlib.Topology.Connected.LocallyConnected
import TopologyByExample.Theorems.CompactConnections
import Mathlib.Analysis.LocallyConvex.WithSeminorms

/-!
# Real traces of interior components

Inside a full plane set invariant under conjugation, two real
points can be joined in the interior precisely when the straight
segment works. This test requires no local connectedness at the
boundary.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function TauCeti
open scoped ComplexConjugate

namespace TopologyByExample

variable {K : Set ℂ} {a b : ℝ}

/-- Test for membership in the same interior component by the straight
segment between real points. -/
theorem mem_connectedComponentIn_interior_ofReal_iff (hf : filledHull K ⊆ K)
    (hr : MapsTo conj K K) (hab : a ≤ b) :
    (b : ℂ) ∈ connectedComponentIn (interior K) (a : ℂ) ↔
      MapsTo Complex.ofReal (Icc a b) (interior K) := by
  constructor
  · intro hb
    let U := connectedComponentIn (interior K) (a : ℂ)
    have ho : IsOpen U := isOpen_interior.connectedComponentIn
    have : LocallyCompactSpace U := ho.locallyCompactSpace
    have : LocallyConnectedSpace U := ho.locallyConnectedSpace
    have ha : (a : ℂ) ∈ U := mem_connectedComponentIn
      (connectedComponentIn_nonempty_iff.mp ⟨b, hb⟩)
    obtain ⟨S, hs, hk, hc, ha', hb'⟩ := exists_compact_connected_subset_of_isPreconnected
      isPreconnected_connectedComponentIn ha hb
    have hsub : S ⊆ interior K := hs.trans (connectedComponentIn_subset _ _)
    have hsk := hsub.trans interior_subset
    intro t ht
    have hm : (t : ℂ) ∈ K :=
      hf (filledHull_mono (union_subset hsk (image_subset_iff.mpr (hr.mono_left hsk)))
        (real_mem_filledHull_union_conj hk hc.isPreconnected ha' hb' ht))
    by_contra hn
    exact hn (hsub (real_frontier_mem_of_isCompact_isPreconnected hf hr hk hc.isPreconnected
      hsk ha' hb' ht ⟨subset_closure hm, hn⟩))
  · intro h
    have hi : IsPreconnected (Complex.ofReal '' Icc a b) :=
      isPreconnected_Icc.image _ Complex.continuous_ofReal.continuousOn
    exact hi.subset_connectedComponentIn (mem_image_of_mem _ (left_mem_Icc.mpr hab))
      (mapsTo_iff_image_subset.mp h) (mem_image_of_mem _ (right_mem_Icc.mpr hab))

/-- A sequence of interior points separated pairwise by missing points
of the real interior trace witnesses infinitely many components. -/
theorem infinite_connectedComponents_interior_of_real (hf : filledHull K ⊆ K)
    (hr : MapsTo conj K K) {x : ℕ → ℝ} (hx : ∀ n, (x n : ℂ) ∈ interior K)
    (hs : ∀ i j, i < j → ∃ t ∈ Icc (x i) (x j), (t : ℂ) ∉ interior K) :
    Infinite (ConnectedComponents (interior K)) := by
  let y (n : ℕ) : interior K := ⟨x n, hx n⟩
  let f (n : ℕ) := ConnectedComponents.mk (y n)
  have hne (i j : ℕ) (hij : i < j) : f i ≠ f j := by
    intro he
    have hm : (x j : ℂ) ∈ connectedComponentIn (interior K) (x i : ℂ) := by
      rw [connectedComponentIn_eq_image (y i).property]
      exact ⟨y j, ConnectedComponents.coe_eq_coe'.mp he.symm, rfl⟩
    obtain ⟨t, ht, hn⟩ := hs i j hij
    exact hn ((mem_connectedComponentIn_interior_ofReal_iff hf hr (ht.1.trans ht.2)).mp hm ht)
  refine Infinite.of_injective f fun i j he ↦ ?_
  exact le_antisymm (le_of_not_gt fun h ↦ hne _ _ h he.symm)
    (le_of_not_gt fun h ↦ hne _ _ h he)

end TopologyByExample
