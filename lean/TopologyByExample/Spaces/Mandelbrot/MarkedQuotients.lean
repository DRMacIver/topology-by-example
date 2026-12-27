/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.Mandelbrot.MarkedConnectivity
public import TopologyByExample.Spaces.Mandelbrot.MarkedReal
public import TopologyByExample.Theorems.PlaneTopology.FrontierComponents
public import TopologyByExample.Theorems.ComponentPatches

/-!
# Component spaces of marked Mandelbrot sets

The frontier of a marked locus gives the same component space.
For a nonzero mark it contains an open Cantor space of singleton
components. For a real mark the frontier is itself a Cantor space
at exactly the same threshold as the entire locus.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {z : ℂ} {x : ℝ}

/-- The frontier inclusion is a homeomorphism on component spaces. -/
theorem isHomeomorph_connectedComponentsMap_markedMandelbrotSet (z : ℂ) :
    IsHomeomorph (continuous_inclusion
      (isClosed_markedMandelbrotSet z).frontier_subset).connectedComponentsMap :=
  isHomeomorph_connectedComponentsMap_frontier (isCompact_markedMandelbrotSet z)
    (isConnected_compl_markedMandelbrotSet z)

/-- A marked set and its frontier are simultaneously totally disconnected. -/
theorem isTotallyDisconnected_frontier_markedMandelbrotSet_iff :
    IsTotallyDisconnected (frontier (markedMandelbrotSet z)) ↔
      IsTotallyDisconnected (markedMandelbrotSet z) :=
  isTotallyDisconnected_frontier_iff_of_isConnected_compl (isClosed_markedMandelbrotSet z)
    (isCompact_markedMandelbrotSet z).isBounded (isConnected_compl_markedMandelbrotSet z)

/-- For a nonzero mark one can choose a clopen Cantor family of
singleton components of the marked set. -/
theorem exists_isClopen_cantor_markedMandelbrotSet (hz : z ≠ 0) :
    ∃ W : Set (markedMandelbrotSet z), IsClopen W ∧
      (∀ c ∈ W, c.val ∉ mandelbrotSet) ∧ Nonempty (W ≃ₜ (ℕ → Bool)) := by
  obtain ⟨c, hc, hn⟩ := exists_exterior_frontier_markedMandelbrotSet hz
  let p : markedMandelbrotSet z := ⟨c, (isClosed_markedMandelbrotSet z).frontier_subset hc⟩
  have ho := (isClosed_markedMandelbrotSet 0).isOpen_compl.preimage
    (continuous_subtypeVal (p := fun a ↦ a ∈ markedMandelbrotSet z))
  obtain ⟨W, hw, -, hs, he⟩ := exists_isClopen_cantor_of_subset_quadraticSectionLocus
    (differentiable_const z) Subset.rfl (perfect_markedMandelbrotSet z) (x := p) hn
    (ho.mem_nhds hn)
  exact ⟨W, hw, fun _ h ↦ hs h, he⟩

/-- The component space for a nonzero mark contains an open copy of Cantor space. -/
theorem exists_isOpenEmbedding_connectedComponents_markedMandelbrotSet (hz : z ≠ 0) :
    ∃ e : (ℕ → Bool) → ConnectedComponents (markedMandelbrotSet z), IsOpenEmbedding e := by
  obtain ⟨W, hw, -, ⟨e⟩⟩ := exists_isClopen_cantor_markedMandelbrotSet hz
  have : LocallyCompactSpace (markedMandelbrotSet z) :=
    (isClosed_markedMandelbrotSet z).locallyCompactSpace
  have ht : IsTotallyDisconnected W :=
    totallyDisconnectedSpace_subtype_iff.mp e.symm.totallyDisconnectedSpace
  exact ⟨_, (isOpenEmbedding_connectedComponents_of_totallyDisconnected
    hw.isOpen ht).comp e.symm.isOpenEmbedding⟩

/-- Cantor topology of the frontier for a real marking has the same
sharp threshold as Cantor topology of the marked set. -/
theorem homeomorph_cantor_frontier_markedMandelbrotSet_ofReal_iff :
    Nonempty (frontier (markedMandelbrotSet x) ≃ₜ (ℕ → Bool)) ↔ 2 ≤ |x| := by
  refine ⟨?_, fun h ↦ ?_⟩
  · rintro ⟨e⟩
    by_contra! hn
    apply (nonempty_interior_markedMandelbrotSet_ofReal_iff.mpr hn).ne_empty
    apply interior_eq_empty_of_isTotallyDisconnected
    exact isTotallyDisconnected_frontier_markedMandelbrotSet_iff.mp
      (totallyDisconnectedSpace_subtype_iff.mp e.symm.totallyDisconnectedSpace)
  have ht := isTotallyDisconnected_markedMandelbrotSet (z := (x : ℂ)) (by simpa using h)
  rw [frontier, (isClosed_markedMandelbrotSet _).closure_eq,
    interior_eq_empty_of_isTotallyDisconnected ht, sdiff_empty]
  exact homeomorph_cantor_markedMandelbrotSet_ofReal_iff.mpr h

end TopologyByExample
