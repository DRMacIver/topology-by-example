/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle045
public import Mathlib.Topology.Homeomorph.Lemmas

/-!
# A closed Baire product inside each infinite power

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open Function

variable {X : Type*} [TopologicalSpace X] [T2Space X]

/-- Pulling back along a retraction of index sets gives a closed embedding
of the smaller power. -/
theorem reindex {I J : Type*} [Nonempty I] (e : I ↪ J) :
    ∃ f : (I → X) → (J → X), IsClosedEmbedding f := by
  let r := invFun e
  have hl : LeftInverse r e := leftInverse_invFun e.injective
  refine ⟨fun x j ↦ x (r j), LeftInverse.isClosedEmbedding
    (f := fun y i ↦ y (e i)) ?_ ?_ ?_⟩
  · intro x
    exact funext fun i ↦ congrArg x (hl i)
  · exact continuous_pi fun i ↦ continuous_apply (e i)
  · exact continuous_pi fun j ↦ continuous_apply (r j)

/-- Every infinite power of a non-countably compact Hausdorff space
contains a closed copy of its product with Baire space. -/
theorem closed_baire (I : Type*) [Infinite I] (h : ¬CountablyCompactSpace X) :
    ∃ f : ((ℕ → ℕ) × X) → (I → X), IsClosedEmbedding f := by
  obtain ⟨g, hg⟩ := exists_isClosedEmbedding_nat_of_not_countablyCompact h
  let e := (Encodable.encode' (α := ℕ ⊕ Unit)).trans (Infinite.natEmbedding I)
  obtain ⟨f, hf⟩ := reindex (X := X) e
  let homeo : (ℕ ⊕ Unit → X) ≃ₜ (ℕ → X) × X :=
    Homeomorph.sumArrowHomeomorphProdArrow.trans
      ((Homeomorph.refl _).prodCongr (Homeomorph.funUnique Unit X))
  exact ⟨_, hf.comp (homeo.symm.isClosedEmbedding.comp
    ((IsClosedEmbedding.piMap fun _ : ℕ ↦ hg).prodMap IsClosedEmbedding.id))⟩

end TopologyByExample.MichaelScale
