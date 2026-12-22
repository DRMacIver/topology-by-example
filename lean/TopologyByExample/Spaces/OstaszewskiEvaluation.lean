/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OstaszewskiColumns
public import TopologyByExample.Theorems.SplitColumns
public import TopologyByExample.Theorems.OpenDouble
import TopologyByExample.Theorems.SmallWeightPseudo
import TopologyByExample.Theorems.LeafBundle013

/-!
# Doubling a split Ostaszewski compactification

The gluing locus over Ostaszewski's space is noncompact. Every compact Hausdorff
image has closed trace on it because an image projecting onto a tail would have
to map onto the non-Hausdorff compactification of the rationals in some column.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Function Topology TopologicalSpace
open scoped OnePoint

namespace TopologyByExample.OstaszewskiEvaluation

open OrdinalCombinatorics Ostaszewski

variable (d : Diamond)

/-- The chosen family of columns. -/
def data : Columns d := Classical.choice (exists_columns d)

/-- Split the compactification at the exceptional points of these columns. -/
def split : SplitColumns.Layout (K d) V I where
  z := (data d).z
  inj := (data d).inj
  h := (data d).h
  stable := (data d).stable
  finite := (data d).finite

/-- The split space. -/
abbrev B := (split d).Space

/-- The locus over Ostaszewski's space. -/
def shared : Set (B d) := (split d).proj ⁻¹' range (OnePoint.some : O d → K d)

/-- The double, with only the point at infinity duplicated. -/
abbrev Space := EvaluationGlue.Double (shared d)

instance : Nontrivial (B d) := (split d).surjective_proj.nontrivial

private theorem labels_weak : WeakHausdorffSpace V := by
  have : KCSpace (OnePoint ℚ) := OnePoint.kcSpace_of_t2_of_firstCountable
  exact weakHausdorff_of_kc

private theorem split_weak : WeakHausdorffSpace (B d) := by
  have := labels_weak
  exact (split d).weak

private theorem shared_open : IsOpen (shared d) :=
  OnePoint.isOpenEmbedding_coe.isOpen_range.preimage (split d).continuous_proj

/-- The shared set projects onto the noncompact original space. -/
theorem shared_noncompact : ¬IsCompact (shared d) := by
  intro hc
  apply not_compactSpace_ostaszewskiSpace d
  apply isCompact_univ_iff.mp
  rw [OnePoint.isOpenEmbedding_coe.isEmbedding.isCompact_iff, image_univ]
  have hi := hc.image (split d).continuous_proj
  rwa [shared, image_preimage_eq_inter_range, (split d).surjective_proj.range_eq, inter_univ] at hi

private theorem compact_projection {L : Type} [TopologicalSpace L] [CompactSpace L] [T2Space L]
    (f : L → B d) (hf : Continuous f) :
    IsCompact (OnePoint.some ⁻¹' range ((split d).proj ∘ f)) := by
  have hc := (isCompact_range ((split d).continuous_proj.comp hf)).isClosed
  by_contra hn
  obtain ⟨i, hi⟩ := large d (hc.preimage OnePoint.continuous_coe) hn
  have hs : Surjective ((split d).coord i ∘ f) := by
    intro v
    obtain ⟨x, hx, hne, he⟩ := (data d).hits i v
    obtain ⟨l, hl⟩ := hi hx
    change (split d).proj (f l) = (x : K d) at hl
    have h : (split d).proj (f l) ≠ (split d).z i := hl.symm ▸ hne
    refine ⟨l, ((f l).property i h).trans ?_⟩
    exact (congrArg ((split d).h i) hl).trans he
  have := labels_weak
  have ht := CompactTests.hausdorff_image (((split d).continuous_coord i).comp hf)
  rw [hs.range_eq] at ht
  have : T2Space (OnePoint ℚ) := (_root_.Homeomorph.Set.univ V).t2Space
  exact Rationals.not_weaklyLocallyCompactSpace weaklyLocallyCompactSpace_of_t2Space_onePoint

/-- Compact Hausdorff images have closed trace on the shared set. -/
theorem shared_trace {L : Type} [TopologicalSpace L] [CompactSpace L] [T2Space L]
    (f : L → B d) (hf : Continuous f) : IsClosed (range f ∩ shared d) := by
  have := split_weak d
  have hc := ((compact_projection d f hf).image OnePoint.continuous_coe).isClosed
  rw [image_preimage_eq_inter_range] at hc
  have he : range f ∩ shared d = range f ∩ (split d).proj ⁻¹'
      (range ((split d).proj ∘ f) ∩ range OnePoint.some) := by
    ext x
    exact ⟨fun h ↦ ⟨h.1, by obtain ⟨l, rfl⟩ := h.1; exact mem_range_self l, h.2⟩,
      fun h ↦ ⟨h.1, h.2.2⟩⟩
  rw [he]
  exact (WeakHausdorffSpace.isClosed_range hf).inter (hc.preimage (split d).continuous_proj)

/-- The double is weak Hausdorff. -/
theorem weak : WeakHausdorffSpace (Space d) := by
  have := split_weak d
  exact EvaluationGlue.glued_weak_of_closed _ (fun _ _ _ _ ↦ shared_trace d)

/-- Compact Hausdorff sources have closed coincidence sets. -/
theorem two : CompactTests.KTwoHausdorff (Space d) := by
  have := weak d
  exact EvaluationGlue.k_two

/-- Both copies are compact. -/
theorem compact : CompactSpace (Space d) := by
  have := (split d).compact
  exact EvaluationGlue.compact _

/-- The two compact copies meet in the noncompact shared locus. -/
theorem not_coherent : ¬CoherentSpace (Space d) := by
  have := weak d
  have := (split d).compact
  exact EvaluationGlue.not_coherent _ (shared_noncompact d)

/-- Countable tightness passes through the splitting and the open gluing. -/
theorem tight : CountablyTightSpace (Space d) := by
  have : CountablyTightSpace (K d) := countablyTightSpace_ostaszewskiCompact d
  have : FrechetUrysohnSpace V := OpcRationals.frechet
  have : CountablyTightSpace (B d) := (split d).tight fun i ↦ generated d _ ((data d).avoids i)
  exact EvaluationGlue.tight _ (shared_open d)

/-- Every closure point over the original space is a sequential limit. -/
theorem seq {A : Set (B d)} {x : B d} (hx : x ∈ closure A)
    (hp : (split d).proj x ≠ ∞) : ∃ u : ℕ → B d, (∀ n, u n ∈ A) ∧ Tendsto u atTop (𝓝 x) := by
  have : FrechetUrysohnSpace V := OpcRationals.frechet
  exact (split d).seq hx (generated d _ hp)

/-- Pseudoradiality passes through both constructions. -/
theorem pseudo : RadialMore.Pseudo (Space d) := by
  have : WeightAtMostContinuum (K d) := weightAtMostContinuum_ostaszewskiCompact d
  have : SeqCompactSpace (K d) := seqCompactSpace_ostaszewskiCompact d
  have : RadialMore.Pseudo (K d) :=
    RadialMore.pseudo_of_small_weight_ch d.continuum_hypothesis
  have : FrechetUrysohnSpace V := OpcRationals.frechet
  have : RadialMore.Pseudo (B d) :=
    (split d).pseudo ∞ (data d).avoids (generated d)
  exact EvaluationGlue.pseudo _

end TopologyByExample.OstaszewskiEvaluation
