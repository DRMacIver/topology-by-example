/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.SplitLuzin.Consequences

/-!
# Projection into the split line on finite powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.SplitLuzin

variable {S : Set ℝ} (h : IsLuzinSet S)

include h

/-- A projectively Hurewicz space has countable image under every
continuous map to the split refinement of a Luzin set. -/
theorem small_image {X : Type*} [TopologicalSpace X] (hp : ProjectivelyHurewicz X)
    {f : X → Twin S} (hf : Continuous f) : (range f).Countable := by
  exact countable_projective h _ (hp.image hf.rangeFactorization rangeFactorization_surjective)

/-- Every finite power retains the obstruction on uncountable
projectively Hurewicz subspaces. -/
theorem small_powers {ι : Type*} [Finite ι] (A : Set (ι → Twin S))
    (hp : ProjectivelyHurewicz A) : A.Countable := by
  let p (i : ι) (x : A) := x.val i
  have hc (i : ι) : Countable (range (p i)) :=
    (small_image h hp ((continuous_apply i).comp continuous_subtypeVal)).to_subtype
  let e : A → ∀ i, range (p i) := fun x i ↦ ⟨x.val i, x, rfl⟩
  exact countable_coe_iff.mp (Injective.countable (f := e) fun _ _ h ↦
    Subtype.ext (funext fun i ↦ congrArg Subtype.val (congrFun h i)))

end TopologyByExample.SplitLuzin
