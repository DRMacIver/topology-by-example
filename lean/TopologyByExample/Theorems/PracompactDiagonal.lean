/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Pracompactness
public import TopologyByExample.Cardinals.Basic
public import TopologyByExample.Theorems.UncountablePairColour

/-!
# Density of countably pracompact spaces with a Gδ diagonal

Colour a pair by a diagonal neighbourhood that misses it. A homogeneous
sequence of distinct points cannot have a cluster point, which bounds
the size of a set witnessing countable pracompactness.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology
open Cardinal hiding univ

namespace TopologyByExample.CountablyPracompactSpace

variable {X : Type*} [TopologicalSpace X]

/-- Bound all sets whose sequences cluster in the ambient space. -/
theorem clusterSet_le_continuum (hg : IsGδ (diagonal X)) {D : Set X}
    (hd : ∀ u : ℕ → X, (∀ n, u n ∈ D) → ∃ x, MapClusterPt x atTop u) :
    #D ≤ 𝔠 := by
  by_contra! hx
  obtain ⟨W, hw, he⟩ := hg.eq_iInter_nat
  have step (x y : D) : ∃ n, x ≠ y → (x.val, y.val) ∉ W n := by
    by_cases h : x = y
    · exact ⟨0, fun hn ↦ (hn h).elim⟩
    have hn : (x.val, y.val) ∉ ⋂ n, W n := he ▸ fun e ↦ h (Subtype.ext e)
    obtain ⟨n, hh⟩ := not_forall.mp (mt mem_iInter.mpr hn)
    exact ⟨n, fun _ ↦ hh⟩
  choose c hc using step
  obtain ⟨A, ha, n, hp⟩ := CardinalFunctions.uncountable_pair_colour c hx
  let f := Set.Infinite.natEmbedding A (fun h ↦ ha h.countable)
  obtain ⟨x, h⟩ := hd (fun i ↦ (f i).val.val) fun i ↦ (f i).val.property
  obtain ⟨U, V, hu, hv, hxu, hxv, hs⟩ := isOpen_prod_iff.mp (hw n) x x
    (mem_iInter.mp (he.subset (show (x, x) ∈ diagonal X from rfl)) n)
  have hf := mapClusterPt_iff_frequently.mp h _ ((hu.inter hv).mem_nhds ⟨hxu, hxv⟩)
  obtain ⟨i, hi⟩ := hf.exists
  obtain ⟨j, hj, hij⟩ := (hf.and_eventually (eventually_gt_atTop i)).exists
  have hn : (f i).val ≠ (f j).val := fun e ↦ hij.ne (f.injective (Subtype.ext e))
  rcases hp _ (f i).property _ (f j).property hn with h | h
  · exact hc _ _ hn (h.symm ▸ hs ⟨hi.1, hj.2⟩)
  exact hc _ _ hn.symm (h.symm ▸ hs ⟨hj.1, hi.2⟩)

/-- Countably pracompact spaces with Gδ diagonal have density at most continuum. -/
theorem density_of_gdeltaDiagonal (hp : CountablyPracompactSpace X) (hg : IsGδ (diagonal X)) :
    Cardinals.density X ≤ 𝔠 := by
  obtain ⟨D, hd, h⟩ := hp
  exact (Cardinals.density_le_iff aleph0_le_continuum).mpr ⟨D, hd, clusterSet_le_continuum hg h⟩

end TopologyByExample.CountablyPracompactSpace
