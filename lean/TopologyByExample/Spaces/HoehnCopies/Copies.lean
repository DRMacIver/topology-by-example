/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.HoehnCopies.Embedding
public import TopologyByExample.Spaces.Hoehn.Tree

/-!
# Disjoint planar copies of a tree-like inverse limit

The planar product embedding gives one copy for each binary sequence.
All finite tree refinements are obtained by descent to the star.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology

namespace TopologyByExample.HoehnCopies

open Hoehn TreeLike

/-- The tree-like property is independent of the fold parameters. -/
theorem tree_refinements (a : ℕ → ℕ) : HasTreeRefinements (Model a) :=
  hasTreeRefinements_limit (X := fun _ ↦ T) (bonds a) (fun n ↦ fold_surjective (a n))
    (fun _ ↦ CoordinateStar.tree_covers _)

/-- The plane contains disjoint copies indexed by Cantor space. -/
theorem disjoint_copies :
    ∃ a : ℕ → ℕ, ∃ e : (ℕ → Bool) → Model a → Plane,
      (∀ i, IsEmbedding (e i)) ∧ Pairwise (fun i j ↦ Disjoint (range (e i)) (range (e j))) := by
  obtain ⟨a, f, hf⟩ := product_embedding
  refine ⟨a, fun i x ↦ f (i, x), fun i ↦ ?_, fun i j hij ↦ ?_⟩
  · have hc : Continuous (fun x : Model a ↦ f (i, x)) :=
      hf.continuous.comp (continuous_const.prodMk continuous_id)
    exact (hc.isClosedEmbedding (fun _ _ h ↦ congrArg Prod.snd (hf.injective h))).isEmbedding
  · apply Set.disjoint_left.mpr
    rintro _ ⟨x, rfl⟩ ⟨y, h⟩
    exact hij (congrArg Prod.fst (hf.injective h.symm))

end TopologyByExample.HoehnCopies
