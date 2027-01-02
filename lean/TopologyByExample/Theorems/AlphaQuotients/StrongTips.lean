/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaQuotients.UniformTips
import all TopologyByExample.Theorems.AlphaQuotients.TipTails

/-!
# Strong Fréchet selection from pseudonormality of the puncture

Choose one point from each of the escaping tails inside a prescribed
set. The resulting sequence witnesses the nowhere maximal criterion.
This works for all subfamily compactifications at once.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.PsiPartitions.Data

open Alpha Alpha.Orthogonal

variable {I : Type} (A : Data I) {k : Kind} {S : Set I}


/-- With a pseudonormal puncture the compactification is Fréchet. -/
theorem frechet_of_pseudonormal (hp : PseudonormalSpace A.Space) :
    FrechetUrysohnSpace A.compactum := by
  apply (Psi.frechet_iff_nowhere A.almostDisjoint).mpr
  intro T ht
  let r := (show (Orthogonal.trace (range A.trace) T).Infinite from ht).natEmbedding _
  choose e he using fun n ↦ (r n).property.1
  have hi : Injective e := by
    intro i j h
    exact r.injective (Subtype.ext ((he i).symm.trans ((congrArg A.trace h).trans (he j))))
  obtain ⟨g, hg, hx⟩ := A.escaping_of_pseudonormal hp e hi
  have ht' (n) : (A.trace (e n) ∩ T).Infinite := by
    rw [he n]
    exact (r n).property.2
  choose w hw hw' using fun n ↦ (ht' n).exists_gt (g n)
  refine ⟨range w, range_subset_iff.mpr fun n ↦ (hw n).2, ?_, ?_⟩
  · intro hf
    obtain ⟨N, hN⟩ := hf.bddAbove
    exact (hw' N).not_ge ((hN (mem_range_self N)).trans (hg N))
  rintro _ ⟨i, rfl⟩
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hx i)
  refine ((finite_Iio N).image w).subset ?_
  rintro _ ⟨⟨n, rfl⟩, hn⟩
  exact ⟨n, lt_of_not_ge fun h ↦ hN n h _ (hw n).1 (hw' n) hn, rfl⟩

/-- Pseudonormality of the Ψ-space gives strong Fréchet selection
on the compactification of every subfamily. -/
theorem strong_subfamily_of_pseudonormal (hp : PseudonormalSpace A.Space) (S : Set I) :
    StronglyFrechetUrysohn (OnePoint (PsiSpace (A.trace '' S))) :=
  Psi.strong_subfamily A.almostDisjoint (A.frechet_of_pseudonormal hp) (image_subset_range _ _)

/-- In particular the second α-property on the compactification
then gives strict Fréchet selection on every subfamily. -/
theorem strict_subfamily_of_pseudonormal (hp : PseudonormalSpace A.Space)
    (h : Alpha.Space .two A.compactum) (S : Set I) :
    StrictlyFrechetUrysohn (OnePoint (PsiSpace (A.trace '' S))) := by
  have := (A.strong_subfamily_of_pseudonormal hp S).frechet
  have := A.alpha_subfamily_of_pseudonormal hp (.inl rfl) h S
  exact StrictlyFrechetUrysohn.of_alphaTwo

end TopologyByExample.PsiPartitions.Data
