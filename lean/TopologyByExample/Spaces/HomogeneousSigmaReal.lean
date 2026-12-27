/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HomogeneousSigmaCompact
public import TopologyByExample.Theorems.UniversalSpaces
public import TopologyByExample.Theorems.PointGames

/-!
# Embedding a Σ-product of second countable factors in a W-group

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.HomogeneousSigma

variable {A X : Type} [TopologicalSpace X] [CompletelyRegularSpace X]
  [T0Space X] [SecondCountableTopology X] {b : A → X}

/-- Subtracting the image of the base restricts support to countably
many countable blocks of real coordinates. -/
theorem real_embedding (b : A → X) :
    ∃ f : sigmaSet b → A × ℕ → ℝ, IsEmbedding f ∧
      ∀ x, {i | f x i ≠ 0}.Countable := by
  obtain ⟨g, hg⟩ := UniversalSpaces.exists_isEmbedding_hilbertCube (X := X)
  let q (x : X) (n : ℕ) : ℝ := g x n
  have hq : IsEmbedding q :=
    (IsEmbedding.piMap fun _ ↦ IsEmbedding.subtypeVal).comp hg
  let f : (A → X) → A × ℕ → ℝ := fun u i ↦ q (u i.1) i.2
  have hf : IsEmbedding f :=
    Homeomorph.piCurry.symm.isEmbedding.comp (IsEmbedding.piMap fun _ ↦ hq)
  refine ⟨_, (Homeomorph.addRight (-(f b))).isEmbedding.comp
    (hf.comp (IsEmbedding.subtypeVal (p := fun x ↦ x ∈ sigmaSet b))), fun x ↦ ?_⟩
  have hs : (support b x.val).Countable := x.property
  refine (hs.prod (countable_univ : (univ : Set ℕ).Countable)).mono ?_
  intro i hi
  refine ⟨?_, trivial⟩
  intro he
  apply hi
  change q (x.val i.1) i.2 + -q (b i.1) i.2 = 0
  rw [he, add_neg_cancel]

/-- The real Σ-product is a topological W-group. -/
theorem embeds : EmbedsInWGroup (sigmaSet b) := by
  obtain ⟨f, hf, hs⟩ := real_embedding b
  obtain ⟨g, hg⟩ := PointGames.lift_sigma hf hs
  have := PointGames.sigma_wgroup (Γ := A × ℕ)
  exact EmbedsInWGroup.of_embedding hg

/-- In the sequentially compact case the image in the real Σ-product
is closed, so its proximal strategy restricts. -/
theorem proximal [SeqCompactSpace X] : ProximalSpace (sigmaSet b) := by
  obtain ⟨f, hf, hs⟩ := real_embedding b
  have : SeqCompactSpace (sigmaSet b) := seqCompact
  exact (PointGames.seq_sigma hf hs).1

end TopologyByExample.HomogeneousSigma
