/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AlphaCompanion.Compact
public import TopologyByExample.Theorems.AlphaProductsCompactLimits
public import TopologyByExample.Theorems.AlphaProductsCompactFans
public import TopologyByExample.Theorems.AlphaArity.Uniform

/-!
# Sequentiality and selection in products of height-three compacta

For the representatives that fail Fréchet–Urysohn selection, every
nonempty product fails it. Sequentiality and countable strong fan
tightness both detect countability of the index set. This leaves room
for the α₄ spectrum to vary independently of those answers.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Topology
open Cardinal hiding univ

namespace TopologyByExample.Alpha.Companion

variable {I : Type} {K : I → Type} [∀ i, TopologicalSpace (K i)]

/-- These conclusions refer to products over an arbitrary index type,
including the empty one. -/
structure ProductFacts (I : Type) (Z : Type) [TopologicalSpace Z] : Prop where
  /-- Countability is exactly the threshold for sequentiality. -/
  sequential : SequentialSpace Z ↔ Countable I
  /-- The same threshold governs countable strong fan tightness. -/
  fan : FanTightness .one Z ↔ Countable I
  /-- Even a single coordinate precludes ordinary Fréchetness. -/
  frechet : FrechetUrysohnSpace Z ↔ IsEmpty I
  /-- The same holds for strong selection. -/
  strong : StronglyFrechetUrysohn Z ↔ IsEmpty I

/-- For nontrivial sequential compacta, sequentiality of the product
is exactly countability of the index set. -/
theorem sequential_iff [∀ i, CompactSpace (K i)] [∀ i, T2Space (K i)]
    [∀ i, Nontrivial (K i)] [∀ i, SequentialSpace (K i)] :
    SequentialSpace (∀ i, K i) ↔ Countable I :=
  ⟨fun _ ↦ Arity.Uniform.countable_of_tight (X := K)
    CompactHausdorff.sequential_countablyTight, fun _ ↦ CompactProducts.sequential_pi⟩

/-- Further common properties when every factor fails Fréchet selection. -/
theorem productFacts [∀ i, CompactSpace (K i)] [∀ i, T2Space (K i)]
    [∀ i, Nontrivial (K i)] [∀ i, SequentialSpace (K i)]
    (hn : ∀ i, ¬FrechetUrysohnSpace (K i)) : ProductFacts I (∀ i, K i) := by
  have he := sequential_iff (K := K)
  have hf (h : FrechetUrysohnSpace (∀ i, K i)) : IsEmpty I := by
    classical
    refine ⟨fun i ↦ hn i ?_⟩
    let e := Homeomorph.piSplitAt i K
    let z := Classical.arbitrary (∀ i, K i)
    exact (e.symm.isEmbedding.comp (isEmbedding_prodMkLeft (e z).2)).isInducing.frechetUrysohnSpace
  have hs (h : IsEmpty I) : StronglyFrechetUrysohn (∀ i, K i) :=
    StrictlyFrechetUrysohn.of_firstCountable.strong
  refine ⟨he, ⟨fun h ↦ Arity.Uniform.countable_of_tight (X := K)
    h.of_strong.countablyTight, fun hc ↦ ?_⟩, ⟨hf, fun h ↦ (hs h).frechet⟩,
    ⟨fun h ↦ hf h.frechet, hs⟩⟩
  have := he.mpr hc
  have : CountablyTightSpace (∀ i, K i) := CompactHausdorff.sequential_countablyTight
  exact CompactProducts.strong_fan CompactProducts.clusters_regular

/-- Sequentiality in any product of height-three compacta. -/
theorem HeightThree.sequential_iff (h : ∀ i, HeightThree (K i)) :
    SequentialSpace (∀ i, K i) ↔ Countable I := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hi (i) : Infinite (K i) := aleph0_le_mk_iff.mp
    ((h i).size.symm ▸ aleph0_le_continuum)
  have hs i := (h i).sequential
  exact Companion.sequential_iff

/-- The common answers to all four questions. -/
theorem HeightThree.products (h : ∀ i, HeightThree (K i))
    (hn : ∀ i, ¬FrechetUrysohnSpace (K i)) : ProductFacts I (∀ i, K i) := by
  have hc i := (h i).compact
  have ht i := (h i).hausdorff
  have hi (i) : Infinite (K i) := aleph0_le_mk_iff.mp
    ((h i).size.symm ▸ aleph0_le_continuum)
  have hs i := (h i).sequential
  exact productFacts hn

end TopologyByExample.Alpha.Companion
