/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CantorPatches
public import TopologyByExample.Spaces.Mandelbrot.MarkedComponents
import TopologyByExample.Theorems.CountablePerfectClosure

/-!
# The exterior part of a marked parameter locus

A point outside the Mandelbrot set has a basis of clopen Cantor
neighbourhoods in any perfect part of an entire marked parameter
locus. This applies both to the locus and to its frontier.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Topology

namespace TopologyByExample

variable {g : ℂ → ℂ} {S : Set ℂ} {x : S} {V : Set S}

/-- Every subspace of a marked locus is locally totally disconnected
outside the Mandelbrot set. -/
theorem exists_open_totallyDisconnected_of_subset_quadraticSectionLocus
    (hg : Differentiable ℂ g) (hs : S ⊆ quadraticSectionLocus g) (hx : x.val ∉ mandelbrotSet) :
    ∃ U : Set S, IsOpen U ∧ x ∈ U ∧ IsTotallyDisconnected U := by
  obtain ⟨U, ho, hx, ht⟩ := exists_totallyDisconnected_patch_quadraticSectionLocus hg hx
  refine ⟨Subtype.val ⁻¹' U, ho.preimage continuous_subtypeVal, hx, ?_⟩
  apply IsEmbedding.subtypeVal.isTotallyDisconnected
  rw [image_preimage_eq_inter_range, Subtype.range_val]
  exact fun A h ↦ ht A (h.trans (inter_subset_inter_right _ hs))

/-- Small Cantor neighbourhoods in perfect parts of a marked locus. -/
theorem exists_isClopen_cantor_of_subset_quadraticSectionLocus (hg : Differentiable ℂ g)
    (hs : S ⊆ quadraticSectionLocus g) (hp : Perfect S) (hx : x.val ∉ mandelbrotSet)
    (hv : V ∈ 𝓝 x) :
    ∃ W : Set S, IsClopen W ∧ x ∈ W ∧ W ⊆ V ∧ Nonempty (W ≃ₜ (ℕ → Bool)) := by
  have : LocallyCompactSpace S := hp.isClosed.locallyCompactSpace
  obtain ⟨U, ho, hu, ht⟩ :=
    exists_open_totallyDisconnected_of_subset_quadraticSectionLocus hg hs hx
  obtain ⟨W, hw, hwx, hs, he⟩ := exists_isClopen_cantor_of_open_totallyDisconnected
    ho ht hu hv fun y _ ↦ not_isOpen_singleton_of_preperfect hp.preperfect y
  exact ⟨W, hw, hwx, hs.trans inter_subset_right, he⟩

/-- There is no connected neighbourhood basis at an exterior point
of any preperfect subset of the marked locus. -/
theorem not_hasConnectedBasisAt_of_subset_quadraticSectionLocus
    (hg : Differentiable ℂ g) (hs : S ⊆ quadraticSectionLocus g) (hp : Preperfect S)
    (hx : x.val ∉ mandelbrotSet) : ¬HasConnectedBasisAt x := by
  obtain ⟨U, ho, hu, ht⟩ :=
    exists_open_totallyDisconnected_of_subset_quadraticSectionLocus hg hs hx
  exact not_hasConnectedBasisAt_of_totallyDisconnected_nhds ht (ho.mem_nhds hu)
    (not_isOpen_singleton_of_preperfect hp x)

/-- A locally connected preperfect subspace of a marked parameter
set must lie in the Mandelbrot set. -/
theorem subset_mandelbrotSet_of_locallyConnectedSpace_of_quadraticSectionLocus
    (hg : Differentiable ℂ g) (hs : S ⊆ quadraticSectionLocus g) (hp : Preperfect S)
    (hl : LocallyConnectedSpace S) : S ⊆ mandelbrotSet := by
  intro c hc
  by_contra hn
  exact not_hasConnectedBasisAt_of_subset_quadraticSectionLocus hg hs hp
    (x := ⟨c, hc⟩) hn (locallyConnectedSpace_iff_hasConnectedBasisAt.mp hl _)

/-- A connected preperfect subspace of a marked parameter set
lies in the Mandelbrot set. -/
theorem subset_mandelbrotSet_of_isConnected_of_quadraticSectionLocus
    (hg : Differentiable ℂ g) (hs : S ⊆ quadraticSectionLocus g) (hp : Preperfect S)
    (hc : IsConnected S) : S ⊆ mandelbrotSet := by
  obtain ⟨a, ha⟩ := hc.nonempty
  obtain ⟨b, ⟨-, hb⟩, hn⟩ := preperfect_iff_nhds.mp hp a ha univ Filter.univ_mem
  exact subset_mandelbrotSet_of_quadraticSectionLocus hg hc.isPreconnected
    ⟨b, hb, a, ha, hn⟩ hs

end TopologyByExample
