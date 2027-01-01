/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaTree.Encoding
public import TopologyByExample.Theorems.AlphaTree.Fillers
import all TopologyByExample.Theorems.AlphaAnalyticTests

/-!
# Universal obstructions to convergence

A tree detecting well-foundedness gives simultaneous reductions to the
two ways of coding convergence. Every coanalytic set of sequences over
a countable discrete alphabet is a trace on an embedded copy of the
input space. The reduction to ordinary sequences uses distinct points.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Filter Topology MeasureTheory TallIdeal

namespace TopologyByExample.Alpha.Obstruction

variable {X Y : Type*} [TopologicalSpace X] {x : X} {f : ℕ → X} {i : Edge → ℕ}

private theorem embedding_bitImage (hi : Injective i) : IsEmbedding (bitImage i) := by
  refine ((continuous_bitImage hi).isClosedEmbedding ?_).isEmbedding
  intro z w he
  funext e
  apply Bool.eq_iff_iff.mpr
  have hm : bitImage i z (i e) = true ↔ bitImage i w (i e) = true := by rw [he]
  simpa only [bitImage_true_iff, hi.eq_iff, exists_eq_left] using hm

/-- Both types of convergence contain every coanalytic set of sequences
as the trace on an embedded copy of its ambient space. -/
theorem ReadsTrees.universal (h : ReadsTrees x (f ∘ i)) (hi : Injective (f ∘ i))
    [Countable Y] [TopologicalSpace Y] [DiscreteTopology Y]
    {A : Set (ℕ → Y)} (ha : AnalyticSet A) :
    ∃ (g : (ℕ → Y) → ℕ → Bool) (u : (ℕ → Y) → ℕ → ℕ),
      IsEmbedding g ∧ IsEmbedding u ∧ (∀ z, Injective (f ∘ u z)) ∧
      Aᶜ = g ⁻¹' codes (convergingFamily x f) ∧
      Aᶜ = u ⁻¹' convergentSequences x f := by
  obtain ⟨b, H, hb, hh, he, hs⟩ := encode ha
  obtain ⟨v, hv, hv', hl⟩ := h.sequence hi
  have hi' : Injective i := fun _ _ e ↦ hi (congr_arg f e)
  have hr (z) : z ∉ A ↔ Converges x ((f ∘ i) '' {e | b z e = true}) := by
    rw [h.change_first (V := active (H z)) (hs z), h _ (hh z), he]
  refine ⟨bitImage i ∘ b, v ∘ b, (embedding_bitImage hi').comp hb, hv.comp hb,
    fun z ↦ hv' (b z), ?_, ?_⟩
  · ext z
    change z ∉ A ↔ Converges x (f '' decode (bitImage i (b z)))
    rw [decode_bitImage, image_image]
    exact hr z
  ext z
  exact (hr z).trans (hl (b z)).symm

/-- The existence of this tree alone, with no definability assumptions
on X, rules out analytic convergence in both senses. -/
theorem ReadsTrees.not_analytic (h : ReadsTrees x (f ∘ i)) (hi : Injective (f ∘ i)) :
    ¬ AnalyticSet (codes (convergingFamily x f)) ∧
    ¬ AnalyticSet (convergentSequences x f) := by
  obtain ⟨A, ha, hn⟩ := analytic_not_coanalytic
  obtain ⟨g, u, hg, hu, -, he, he'⟩ := h.universal hi ha
  exact ⟨fun h ↦ hn (he.symm ▸ h.preimage hg.continuous),
    fun h ↦ hn (he'.symm ▸ h.preimage hu.continuous)⟩

end TopologyByExample.Alpha.Obstruction
