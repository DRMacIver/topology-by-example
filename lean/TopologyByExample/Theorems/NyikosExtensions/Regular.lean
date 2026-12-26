/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Data.List.TFAE
public import TopologyByExample.Theorems.NyikosExtensions.Adjoin
import Mathlib.Tactic.TFAE
import TopologyByExample.Theorems.NyikosExtensions.Bounding
import TopologyByExample.Theorems.NyikosExtensions.Splitting

/-!
# Regular and zero-dimensional countably compact extensions

Theorems 3.3 and 3.4 of Bardyla, Nyikos and Zdomskyy, *Countably compact
extensions and cardinal characteristics of the continuum*. The forward
implications use a common iteration with the option to require all pairs
of traces to be diagonal. The reverse implications need only embeddability
of the separable zero-dimensional examples.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace Cardinal

namespace TopologyByExample.Nyikos

open CardinalCharacteristics OpenProblems

/-- Embeddability as a dense subspace of a regular first countable
countably compact space. -/
def HasRegularExtension (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), T3Space Y ∧ FirstCountableTopology Y ∧
    CountablyCompactSpace Y ∧ ∃ e : X → Y, IsEmbedding e ∧ DenseRange e

/-- Embeddability as a dense subspace of a zero-dimensional Hausdorff
first countable countably compact space. -/
def HasZeroDimensionalExtension (X : Type) [TopologicalSpace X] : Prop :=
  ∃ (Y : Type) (_ : TopologicalSpace Y), T2Space Y ∧ ZeroDimensionalSpace Y ∧
    FirstCountableTopology Y ∧ CountablyCompactSpace Y ∧ ∃ e : X → Y, IsEmbedding e ∧ DenseRange e

/-- Under 𝔟 = 𝔰 = 𝔠 a regular first countable space of weight below the
continuum has a countably compact regular first countable dense extension.
Zero-dimensionality can also be preserved. -/
theorem exists_extension (hb : boundingNumber = 𝔠) (hs : splittingNumber = 𝔠)
    {X : Type} [TopologicalSpace X] [T3Space X] [FirstCountableTopology X]
    (h : topWeight X < 𝔠) {z : Prop} (hz : z → ZeroDimensionalSpace X) :
    ∃ (Y : Type) (_ : TopologicalSpace Y), T3Space Y ∧ FirstCountableTopology Y ∧
      CountablyCompactSpace Y ∧ (z → ZeroDimensionalSpace Y) ∧
      ∃ e : X → Y, IsEmbedding e ∧ DenseRange e := by
  rcases isEmpty_or_nonempty X with he | hx
  · exact ⟨X, inferInstance, inferInstance, inferInstance, inferInstance, hz, id,
      IsEmbedding.id, denseRange_id⟩
  have : Nonempty (Point X) := ⟨Point.base (Classical.choice hx)⟩
  obtain ⟨s, hgood, hc⟩ := Pairs.initial h hz
  obtain ⟨t, ht, hcomp⟩ := Iteration.complete Pairs.stable (Pairs.canAdvance hb hs)
    (fun _ h ↦ h.size) s hgood hc
  have := ht.regularSpace
  exact ⟨t.1, inferInstance, inferInstance, inferInstance, hcomp, ht.zeroDimensionalSpace,
    Point.includeBase ht.seed, Point.isEmbedding_includeBase ht.seed,
    Point.denseRange_includeBase ht.seed⟩

/-- For the necessity of both cardinal bounds it suffices to extend small
separable zero-dimensional spaces. Density is unnecessary here. -/
theorem bounds_of_embeddings
    (H : ∀ (X : Type) [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X]
      [FirstCountableTopology X] [SeparableSpace X], #X < 𝔠 →
      ∃ (Y : Type) (_ : TopologicalSpace Y), T3Space Y ∧ FirstCountableTopology Y ∧
        CountablyCompactSpace Y ∧ ∃ e : X → Y, IsEmbedding e) :
    boundingNumber = 𝔠 ∧ splittingNumber = 𝔠 := by
  constructor
  · refine boundingNumber_le_continuum.eq_of_not_lt fun h ↦ ?_
    obtain ⟨X, _, _, _, _, _, _, hx, hn⟩ := exists_bounding_counterexample
    obtain ⟨Y, _, _, _, _, e, he⟩ := H X (hx.trans_lt h)
    exact hn Y e he
  · refine splittingNumber_le_continuum.eq_of_not_lt fun h ↦ ?_
    obtain ⟨X, _, _, _, _, _, hx, hn⟩ := exists_splitting_counterexample
    obtain ⟨Y, _, _, _, _, e, he⟩ := H X (hx.trans_lt h)
    exact hn Y e he

/-- The regular extension equivalences, with the two size bounds. -/
theorem regular_tfae :
    List.TFAE [boundingNumber = 𝔠 ∧ splittingNumber = 𝔠,
      ∀ (X : Type) [TopologicalSpace X] [T3Space X] [FirstCountableTopology X],
        topWeight X < 𝔠 → HasRegularExtension X,
      ∀ (X : Type) [TopologicalSpace X] [T3Space X] [FirstCountableTopology X],
        #X < 𝔠 → HasRegularExtension X] := by
  tfae_have 1 → 2 := by
    rintro ⟨hb, hs⟩ X _ _ _ h
    obtain ⟨Y, t, h₁, h₂, h₃, -, he⟩ := exists_extension hb hs h (z := False) False.elim
    exact ⟨Y, t, h₁, h₂, h₃, he⟩
  tfae_have 2 → 3 := fun H X _ _ _ h ↦ H X (topWeight_lt_of_mk_lt h)
  tfae_have 3 → 1 := by
    intro H
    refine bounds_of_embeddings fun X _ _ _ _ _ h ↦ ?_
    obtain ⟨Y, t, h₁, h₂, h₃, e, he, -⟩ := H X h
    exact ⟨Y, t, h₁, h₂, h₃, e, he⟩
  tfae_finish

/-- The zero-dimensional Hausdorff extension equivalences, with the two size bounds. -/
theorem zeroDimensional_tfae :
    List.TFAE [boundingNumber = 𝔠 ∧ splittingNumber = 𝔠,
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X]
        [FirstCountableTopology X], topWeight X < 𝔠 → HasZeroDimensionalExtension X,
      ∀ (X : Type) [TopologicalSpace X] [T2Space X] [ZeroDimensionalSpace X]
        [FirstCountableTopology X], #X < 𝔠 → HasZeroDimensionalExtension X] := by
  tfae_have 1 → 2 := by
    rintro ⟨hb, hs⟩ X _ _ _ _ h
    obtain ⟨Y, t, _, h₁, h₂, hz, he⟩ := exists_extension hb hs h (z := True)
      (fun _ ↦ inferInstance)
    exact ⟨Y, t, inferInstance, hz trivial, h₁, h₂, he⟩
  tfae_have 2 → 3 := fun H X _ _ _ _ h ↦ H X (topWeight_lt_of_mk_lt h)
  tfae_have 3 → 1 := by
    intro H
    refine bounds_of_embeddings fun X _ _ _ _ _ h ↦ ?_
    obtain ⟨Y, t, _, _, h₁, h₂, e, he, -⟩ := H X h
    exact ⟨Y, t, inferInstance, h₁, h₂, e, he⟩
  tfae_finish

end TopologyByExample.Nyikos
