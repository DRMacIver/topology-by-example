/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1772.Images
public import TopologyByExample.OpenProblems.Solutions.TbeOp1772.Parameters
public import TopologyByExample.Operators.CountablePower
public import TopologyByExample.OpenProblems.SpmAndArxivSurveys

/-!
# A totally imperfect Hurewicz set mapping onto Cantor space under CH

Szewczak, Weiss and Zdomskyy, “Small Hurewicz and Menger sets which have large continuous
images”, arXiv:2406.12609v2, Theorem 2.1(1), (3), (4), prove this under the weaker condition
cov(N) = 𝔟 = 𝔠. The present proof specializes to CH. It enumerates open covers directly and
uses a uniform estimate on their vertical sections to obtain the Hurewicz property. The
projection is onto because the recursion visits every fiber. Omitting a point of every
uncountable closed subset rules out embedded Cantor copies.

This file was written by Codex (OpenAI’s GPT-6) under the direction of Evgenii Pavlov.
-/

@[expose] public section

open Set Filter MeasureTheory Function Topology
open TopologyByExample.CardinalCharacteristics TopologyByExample.OpenProblems
open scoped Cardinal
namespace TopologyByExample.OpenProblems.Solutions.TbeOp1772

/-- Under CH there is a totally imperfect Hurewicz subset of the real line mapping
continuously onto Cantor space. -/
theorem ch_hurewicz_onto_cantor : SpmAndArxivSurveys.SpmChTotallyImperfectHurewiczOntoCantor := by
  classical
  intro hCH
  obtain ⟨μ, hprob, hatom⟩ := Parameters.exists_measure
  let : IsProbabilityMeasure μ := hprob
  let : NullSingletonClass μ := hatom
  obtain ⟨V, hV⟩ := LuzinGeneric.exists_openSequences_enumeration (Y := Z) hCH
  obtain ⟨x, hx⟩ := Parameters.exists_points hCH
  obtain ⟨H, hu, hH⟩ := Parameters.exists_closed hCH
  obtain ⟨X, hsur, hmiss, hcap⟩ := select_set μ (fun a ↦ normalize (V a)) x H hu
  have hb (f : X → ℕ → ℕ) (hc : Continuous f) : IsEventuallyBounded (range f) :=
    bounded_images (fun W ↦ by obtain ⟨a, rfl⟩ := hV W; exact hcap a) f hc
  obtain ⟨b⟩ := Parameters.square_homeo
  let j : X → ℝ :=
    (Subtype.val : cantorSet → ℝ) ∘ cantorSetHomeomorphNatToBool.symm ∘ b ∘ Subtype.val
  have hj : IsEmbedding j := IsEmbedding.subtypeVal.comp
    (cantorSetHomeomorphNatToBool.symm.isEmbedding.comp (b.isEmbedding.comp IsEmbedding.subtypeVal))
  let S := range j
  let e : X ≃ₜ S := hj.toHomeomorph
  let : ZeroDimensionalSpace C := (zeroDimensionalSpace_pi_nat_iff (X := Bool)).mpr inferInstance
  let : ZeroDimensionalSpace S := zeroDimensionalSpace_of_isInducing
    (b.isInducing.comp (IsInducing.subtypeVal.comp e.symm.isInducing))
  refine ⟨S, ?_, image_hurewicz e hb, (fun s ↦ (e.symm s).val.1), ?_, ?_⟩
  · rintro ⟨f, hf⟩
    let t : C → Z := Subtype.val ∘ e.symm ∘ f
    have ht : IsEmbedding t := IsEmbedding.subtypeVal.comp (e.symm.isEmbedding.comp hf)
    have hunc : ¬ (range t).Countable := by
      intro hc
      have hcnt := hc.preimage ht.injective
      rw [preimage_range] at hcnt
      exact Parameters.not_countable_C (countable_univ_iff.mp hcnt)
    obtain ⟨a, ha⟩ := hH (range t) (isCompact_range ht.continuous).isClosed hunc
    apply hmiss a
    rw [ha]
    rintro _ ⟨z, rfl⟩
    exact (e.symm (f z)).property
  · exact continuous_fst.comp (continuous_subtypeVal.comp e.symm.continuous)
  · intro c
    obtain ⟨a, rfl⟩ := hx c
    obtain ⟨y, hy⟩ := hsur a
    exact ⟨e ⟨(x a, y), hy⟩, by simp⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1772
