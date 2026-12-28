/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module


public import TopologyByExample.OpenProblems.Resolved.DiscreteParacompact
import TopologyByExample.Theorems.TinyBundle011
import TopologyByExample.Theorems.Consolidated.Dimension
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Two questions of Tkachuk on discretely Lindelöf function spaces

The normality and Lindelöfness questions are equivalent. Use the idea
of Tkachuk's theorem that normal Cₚ spaces are countably paracompact.
Split off the value at a point. The remaining factor has normal product
with the real line and inherits discrete Lindelöfness as a closed
subspace. By the preceding argument it is Lindelöf.

This file was written by Codex (OpenAI's GPT-6 model) working under the
direction of Evgenii Pavlov.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.DiscreteCp

variable {X : Type} [TopologicalSpace X]

private abbrev F (X : Type) [TopologicalSpace X] := {f : X → ℝ // Continuous f}
private abbrev Z (a : X) := {f : F X // f.val a = 0}

private noncomputable def splitAt (a : X) : Z a × ℝ ≃ₜ F X where
  toFun p := ⟨fun x ↦ p.1.val.val x + p.2, p.1.val.property.add continuous_const⟩
  invFun f := (⟨⟨fun x ↦ f.val x - f.val a, f.property.sub continuous_const⟩,
    sub_self _⟩, f.val a)
  left_inv := by
    rintro ⟨⟨f, hf⟩, t⟩
    apply Prod.ext
    · apply Subtype.ext
      apply Subtype.ext
      funext x
      change f.val x + t - (f.val a + t) = f.val x
      simp [hf]
    · change f.val a + t = t
      rw [hf, zero_add]
  right_inv := by
    intro f
    apply Subtype.ext
    funext x
    exact sub_add_cancel _ _
  continuous_toFun := by
    apply Continuous.subtype_mk
    refine continuous_pi fun x ↦ ?_
    exact ((continuous_apply x).comp
      (continuous_subtypeVal.comp (continuous_subtypeVal.comp continuous_fst))).add continuous_snd
  continuous_invFun := by
    have ev (x : X) : Continuous (fun f : F X ↦ f.val x) :=
      (continuous_apply x).comp continuous_subtypeVal
    refine Continuous.prodMk ?_ (ev a)
    apply Continuous.subtype_mk
    apply Continuous.subtype_mk
    exact continuous_pi fun x ↦ (ev x).sub (ev a)

private theorem closed_inherit {Y : Type} [TopologicalSpace Y] {i : Y → X}
    (hi : IsClosedEmbedding i) (hd : ∀ S : Set X, IsDiscrete S → LindelofSpace (closure S))
    (S : Set Y) (hs : IsDiscrete S) : IsLindelof (closure S) := by
  rw [hi.isInducing.isLindelof_iff, ← hi.closure_image_eq]
  exact isLindelof_iff_lindelofSpace.mpr (hd _ (hs.image hi.isInducing))

private theorem cp_lindelof [NormalSpace (F X)]
    (hd : ∀ S : Set (F X), IsDiscrete S → LindelofSpace (closure S)) :
    LindelofSpace (F X) := by
  cases isEmpty_or_nonempty X with
  | inl h => infer_instance
  | inr h =>
    let a : X := Classical.arbitrary X
    have : NormalSpace (Z a × ℝ) := (splitAt a).isClosedEmbedding.normalSpace
    have : CountablyParacompactSpace (Z a) :=
      countablyParacompactSpace_of_normalSpace_prod_of_tendsto
        (fun n ↦ by positivity) (tendsto_one_div_add_atTop_nhds_zero_nat (𝕜 := ℝ))
    have he : IsClosedEmbedding (fun p : Z a ↦ p.val) :=
      (isClosed_eq ((continuous_apply a).comp continuous_subtypeVal)
        continuous_const).isClosedEmbedding_subtypeVal
    have : LindelofSpace (Z a) := lindelof (closed_inherit he hd)
    have : LindelofSpace (Z a × ℝ) := Dimension.lindelofSpace_prod_of_sigmaCompactSpace
    exact (splitAt a).symm.isClosedEmbedding.LindelofSpace

/-- Tkachuk's Problems 99 and 95 have the same answer. -/
public theorem op3125_iff_op1432 :
    QagtPartQ2.TkachukDiscretelyLindelofCpIsNormal ↔
      QagtPartQ2.TkachukDiscretelyLindelofCpIsLindelof := by
  constructor
  · intro h Y _ ht hd
    have : NormalSpace (F Y) := h Y ht hd
    exact cp_lindelof hd
  · intro h Y _ ht hd
    have : LindelofSpace (F Y) := h Y ht hd
    have : ParacompactSpace (F Y) := paracompactSpace_of_regularSpace_of_lindelofSpace
    exact normalSpace_of_paracompactSpace_of_t2Space (X := F Y)

end TopologyByExample.OpenProblems.Resolved.DiscreteCp
