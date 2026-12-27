/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Banach.Asplund.Transfer
public import TopologyByExample.Theorems.BanachCK.Values
public import TopologyByExample.Theorems.BanachCK.Asplund
import TopologyByExample.Theorems.BanachCK.Quotient
import TopologyByExample.Theorems.BanachCK.PsiSplit
import TopologyByExample.Operators.OnePoint

/-!
# The Asplund criterion for functions vanishing at infinity

For nonempty locally compact Hausdorff X and a nonzero real normed
space E, C₀(X,E) is Asplund exactly when X is scattered and E is
Asplund. The one-point compactification reduces both directions to
the compact case.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Function
open scoped ZeroAtInfty

namespace TopologyByExample.Banach

open BanachCK

variable {X E : Type*} [TopologicalSpace X] [T2Space X]
  [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- Functions vanishing at infinity on a scattered Hausdorff
space with Asplund coefficients form an Asplund space. -/
theorem IsAsplund.zeroAtInfty [ScatteredSpace X] (h : IsAsplund E) :
    IsAsplund C₀(X, E) := by
  let i := C0.zeroExtension (𝕜 := ℝ) (X := X) (E := E)
  exact (h.continuousMap (K := OnePoint X)).of_isEmbedding
    (i := i.toContinuousLinearMap) i.isometry.isEmbedding

variable [WeaklyLocallyCompactSpace X]

/-- Evaluation splits off the coefficients as soon as the base space is nonempty. -/
theorem IsAsplund.of_zeroAtInfty [Nonempty X] (h : IsAsplund C₀(X, E)) : IsAsplund E := by
  obtain ⟨x⟩ := ‹Nonempty X›
  obtain ⟨i, -⟩ := C0.exists_eval_section (E := E) x
  exact h.of_isEmbedding (i := i.toContinuousLinearMap) i.isometry.isEmbedding

/-- Asplundness forces scatteredness of the base space for nonzero coefficients. -/
theorem IsAsplund.scatteredSpace_of_zeroAtInfty [Nontrivial E] (h : IsAsplund C₀(X, E)) :
    ScatteredSpace X := by
  obtain ⟨c⟩ := C0.hasComplementedEmbedding_scalar (X := X) E
  have hs := h.of_isEmbedding (i := c.embed)
    ((show LeftInverse c.proj c.embed from c.proj_embed).isEmbedding
      c.proj.continuous c.embed.continuous)
  have ho : IsAsplund C(OnePoint X, ℝ) :=
    ((isAsplund_of_separableDual ℝ).prod hs).of_equiv onePointEquiv
  exact scatteredSpace_onePoint_iff.mp ho.scatteredSpace

/-- The vector-valued criterion for C₀. -/
theorem isAsplund_zeroAtInfty_iff [Nonempty X] [Nontrivial E] :
    IsAsplund C₀(X, E) ↔ ScatteredSpace X ∧ IsAsplund E :=
  ⟨fun h ↦ ⟨h.scatteredSpace_of_zeroAtInfty, h.of_zeroAtInfty⟩,
    fun ⟨_, h⟩ ↦ h.zeroAtInfty⟩

/-- The scalar criterion, including the empty space. -/
theorem isAsplund_zeroAtInfty_real_iff : IsAsplund C₀(X, ℝ) ↔ ScatteredSpace X :=
  ⟨IsAsplund.scatteredSpace_of_zeroAtInfty, fun _ ↦ (isAsplund_of_separableDual ℝ).zeroAtInfty⟩

end TopologyByExample.Banach
