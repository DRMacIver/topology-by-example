/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Instances.Irrational
public import TopologyByExample.Theorems.PolishSpacesZeroDimChar
public import TopologyByExample.Theorems.PolishSpacesOrderDim

/-!
# Dense codense Gδ subsets of the real line

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.BoxNormality

open Set Topology TopologicalSpace

/-- No compact subset of a dense codense subspace of a Hausdorff
space contains a relatively open set. -/
theorem nowhere_compact {X : Type*} [TopologicalSpace X] [T2Space X]
    {D : Set X} (hd : Dense D) (hc : Dense Dᶜ) :
    NowhereLocallyCompactSpace D := by
  refine ⟨fun K hk ↦ eq_empty_of_forall_notMem fun x hx ↦ ?_⟩
  obtain ⟨V, hv, he⟩ := isOpen_induced_iff.mp (isOpen_interior (s := K))
  obtain ⟨y, hy, hn⟩ := hc.inter_open_nonempty V hv
    ⟨x.val, show x ∈ Subtype.val ⁻¹' V by rw [he]; exact hx⟩
  have hsub : V ∩ D ⊆ Subtype.val '' K := by
    rintro z ⟨hz, hz'⟩
    refine ⟨⟨z, hz'⟩, interior_subset ?_, rfl⟩
    rw [← he]
    exact hz
  obtain ⟨z, _, rfl⟩ := closure_minimal hsub (hk.image continuous_subtypeVal).isClosed
    (hd.open_subset_closure_inter hv hy)
  exact hn z.property

/-- Every dense codense Gδ subspace of the line is a copy of Baire space. -/
theorem baire_of_dense_codense {D : Set ℝ} (hd : Dense D) (hc : Dense Dᶜ) (hg : IsGδ D) :
    Nonempty (D ≃ₜ (ℕ → ℕ)) := by
  have : Nonempty D := hd.nonempty.to_subtype
  have : NowhereLocallyCompactSpace D := nowhere_compact hd hc
  have : PolishSpace D := hg.polishSpace
  have : EmbeddableInRealLine D := ⟨Subtype.val, IsEmbedding.subtypeVal⟩
  have : ZeroDimensionalSpace D :=
    PolishSpaces.embeddableInRealLine_nowhereLocallyCompact_zeroDimensional
  exact PolishSpaces.nonempty_homeomorph_baireSpace_of_nowhereLocallyCompact_zeroDimensional_polish

/-- The ordinary countable power of the natural numbers can be realised
by the entire subspace of irrationals. -/
theorem irrationals : Nonempty ({x : ℝ // Irrational x} ≃ₜ (ℕ → ℕ)) := by
  apply baire_of_dense_codense dense_irrational _ IsGδ.setOfPred_irrational
  exact Rat.denseRange_cast.mono (fun x hx h ↦ h hx)

end TopologyByExample.BoxNormality
