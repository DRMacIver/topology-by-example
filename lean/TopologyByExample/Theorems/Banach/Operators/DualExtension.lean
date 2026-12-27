/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Operators.Factorization
public import TopologyByExample.Theorems.Banach.OpenSplitting
public import Mathlib.Analysis.Normed.Operator.Banach
import Mathlib.Topology.EMetricSpace.Paracompact

/-!
# The dual of a Banach space extension

Dualizing a Banach quotient q gives an isomorphism from the dual of
the quotient onto the kernel of restriction to ker q. Over the reals
this gives a topological product splitting for the dual space, even
if the original quotient has no bounded linear section.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Function TopologicalSpace Set

namespace TopologyByExample.Banach

section

variable {𝕜 E F : Type*} [RCLike 𝕜] [NormedAddCommGroup E] [NormedSpace 𝕜 E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace 𝕜 F] [CompleteSpace F] (q : E →L[𝕜] F)

/-- Duality for a Banach quotient. The kernel of restriction to the original
kernel is isomorphic to the dual of the quotient. -/
def transposeKerEquiv (hq : Surjective q) :
    StrongDual 𝕜 F ≃L[𝕜] (transpose q.ker.subtypeL).ker := by
  let A := (transpose q.ker.subtypeL).ker
  have hm (f : StrongDual 𝕜 F) : transpose q f ∈ A := by
    change transpose q.ker.subtypeL (transpose q f) = 0
    refine ContinuousLinearMap.ext fun x ↦ ?_
    change f (q x) = 0
    rw [show q x = 0 from x.property, map_zero]
  let u := (transpose q).codRestrict A hm
  have hi : Injective u := fun _ _ h ↦
    (isClosedEmbedding_transpose_of_surjective hq).injective (congrArg Subtype.val h)
  have hs : Surjective u := by
    intro g
    have hg : (g : StrongDual 𝕜 E) ∈ range (transpose q) := by
      rw [range_transpose_of_isClosed_range (hq.range_eq.symm ▸ isClosed_univ)]
      intro x hx
      change g.val x = 0
      exact DFunLike.congr_fun (show transpose q.ker.subtypeL g.val = 0 from g.property)
        (⟨x, hx⟩ : q.ker)
    obtain ⟨f, hf⟩ := hg
    exact ⟨f, Subtype.ext hf⟩
  exact ContinuousLinearEquiv.ofBijective u (LinearMap.ker_eq_bot.mpr hi)
    (LinearMap.range_eq_top.mpr hs)

/-- The equivalence is the transpose followed by corestriction. -/
@[simp] theorem transposeKerEquiv_apply (hq : Surjective q) (f : StrongDual 𝕜 F) :
    (transposeKerEquiv q hq f).val = transpose q f := rfl

end

variable {E F : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [CompleteSpace E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {q : E →L[ℝ] F}

/-- A topological splitting of the dual respecting the canonical restriction map. -/
theorem exists_dualProdHomeomorph (hq : Surjective q) :
    ∃ e : StrongDual ℝ E ≃ₜ StrongDual ℝ F × StrongDual ℝ q.ker,
      (∀ f, (e f).2 = transpose q.ker.subtypeL f) ∧ ∀ g, e (transpose q g) = (g, 0) := by
  let r := transpose q.ker.subtypeL
  have hr : Surjective r := surjective_transpose_of_isEmbedding q.ker.isEmbedding_subtypeL
  obtain ⟨a, ha, hk⟩ := exists_kernelProdHomeomorph_of_open r (r.isOpenMap hr) hr
  let b := (transposeKerEquiv q hq).symm.toHomeomorph
  refine ⟨a.trans (b.prodCongr (Homeomorph.refl _)), ha, fun g ↦ ?_⟩
  change (b.prodCongr (Homeomorph.refl _)) (a (transposeKerEquiv q hq g).val) = _
  rw [hk]
  exact Prod.ext ((transposeKerEquiv q hq).symm_apply_apply g) rfl

/-- Separable dual is a three-space property. -/
theorem separableSpace_dual_of_surjective (hq : Surjective q)
    [SeparableSpace (StrongDual ℝ q.ker)] [SeparableSpace (StrongDual ℝ F)] :
    SeparableSpace (StrongDual ℝ E) := by
  obtain ⟨e, -⟩ := exists_dualProdHomeomorph hq
  exact e.isEmbedding.separableSpace

end TopologyByExample.Banach
