/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.UniverseProperties.Punctures.Projections
public import TopologyByExample.Theorems.UniverseProperties.Punctures.Filtration

/-!
# Separation from a decomposition of each punctured neighborhood

The decomposition is local at each point. The two parts may have
different partitions, provided that one part is relatively closed.
Trace tests and the scale argument then give simultaneous separation.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CoherentNormality.Punctures

open Set Filter Cardinal Topology

open CardinalCharacteristics (boundingNumber)

variable {X I Γ : Type} [TopologicalSpace X] {e : X → Γ → ℝ}

/-- The two parts of a puncture admit relatively clopen partitions into pieces
inside σ-compact sets missing the tip. -/
def Splits (t : X) (B : Set X) : Prop :=
  ∃ W ⊆ B \ {t}, IsClosed ((↑) ⁻¹' W : Set (↥(B \ {t}))) ∧
    Frame.Pieces t W ∧ Frame.Pieces t ((B \ {t}) \ W)

/-- First-countable separation transfers to closed discrete sets at which these
decompositions exist. -/
theorem separated_of_splits [T2Space X] [CompletelyNormalSpace X] [LocallyCompactSpace X]
    (hF : FirstCountableCwh) (hb : boundingNumber = ℵ₁) (he : IsEmbedding e)
    (hs : ∀ x, {i | e x i ≠ 0}.Countable) (V : OrdinalCombinatorics.OmegaOne → Set X)
    (hv : ∀ x, ∀ U ∈ 𝓝 x, ∃ a, V a ∈ 𝓝 x ∧ V a ⊆ U)
    {d : I → X} (hi : Function.Injective d) (hc : ∀ A, IsClosed (d '' A))
    (hcard : #I ≤ ℵ₁) (h : ∀ i B, d i ∈ B → IsCompact B → Splits (d i) B) :
    ∃ O : I → Set X, (∀ i, IsOpen (O i) ∧ d i ∈ O i) ∧
      Pairwise (fun i j ↦ Disjoint (O i) (O j)) := by
  have hk (i : I) : ∃ B ∈ 𝓝 (d i), IsCompact B ∧ ∀ j, i ≠ j → d j ∉ B := by
    have hn : d i ∈ (d '' {i}ᶜ)ᶜ := fun ⟨j, hj, heq⟩ ↦ hj (hi heq)
    obtain ⟨B, hB, hB', hs⟩ := exists_compact_subset (hc _).isOpen_compl hn
    exact ⟨B, mem_interior_iff_mem_nhds.mp hB', hB,
      fun j hij hj ↦ hs hj ⟨j, hij.symm, rfl⟩⟩
  choose B hn hk ha using hk
  choose W hw hcl h₀ h₁ using fun i ↦ h i _ (mem_of_mem_nhds (hn i)) (hk i)
  have hN (i : I) : NormalSpace ↥(B i \ {d i}) :=
    completelyNormalSpace_iff_forall_normalSpace.mp inferInstance _
  by_contra hno
  obtain ⟨T, ht⟩ := exists_meets he hs V hv hi hc hcard hk hn ha hN hno
  exact ht.no_split hF hb hN (A := W) ⟨hw, hcl⟩ h₀ h₁

end TopologyByExample.CoherentNormality.Punctures
