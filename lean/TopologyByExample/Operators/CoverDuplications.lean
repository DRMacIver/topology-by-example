/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.StarCoverImages
public import TopologyByExample.Theorems.PracompactnessMaps
public import TopologyByExample.Theorems.CompactBoundedMaps
public import TopologyByExample.Operators.IndiscreteBlowUps
import TopologyByExample.Operators.ProductTransfers

/-!
# Star covers and compactness under indiscrete duplications

Indiscrete products and replacements of a point by indistinguishable
copies have inducing surjections onto the original space. Twelve
selection and compactness conditions pass in both directions.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.CoverDuplications

open StarCover

universe u v

variable {X : Type u} {Y : Type v} [TopologicalSpace X] [TopologicalSpace Y]

/-- Compact closure of every countable subset passes both ways. -/
theorem omegaBounded_iff {f : X → Y} (hf : IsInducing f) (hs : Function.Surjective f) :
    (∀ s : Set X, s.Countable → IsCompact (closure s)) ↔
      ∀ t : Set Y, t.Countable → IsCompact (closure t) := by
  have h (s : Set X) : IsCompact (closure s) ↔ IsCompact (closure (f '' s)) := by
    rw [hf.isCompact_iff, hf.closure_eq_preimage_closure_image, image_preimage_eq _ hs]
  constructor
  · intro hx t ht
    obtain ⟨g, hg⟩ := hs.hasRightInverse
    have hc := (h _).mp (hx _ (ht.image g))
    rwa [image_image, show (fun y ↦ f (g y)) = id from funext hg, image_id] at hc
  exact fun hy s hs ↦ (h s).mpr (hy _ (hs.image f))

/-- Agreement on the star conditions and weaker compactness properties. -/
def Agree (X : Type u) [TopologicalSpace X] (Y : Type v) [TopologicalSpace Y] : Prop :=
  (StronglyStarCompact X → StronglyStarCompact Y) ∧
  (StronglyStarCompact Y → StronglyStarCompact X) ∧
  (StarCompact X → StarCompact Y) ∧
  (StarCompact Y → StarCompact X) ∧
  (StronglyStarLindelof X → StronglyStarLindelof Y) ∧
  (StronglyStarLindelof Y → StronglyStarLindelof X) ∧
  (StarLindelof X → StarLindelof Y) ∧
  (StarLindelof Y → StarLindelof X) ∧
  (CompactBoundedSpace X → CompactBoundedSpace Y) ∧
  (CompactBoundedSpace Y → CompactBoundedSpace X) ∧
  (WeaklyCompactBoundedSpace X → WeaklyCompactBoundedSpace Y) ∧
  (WeaklyCompactBoundedSpace Y → WeaklyCompactBoundedSpace X) ∧
  (CountablyPracompactSpace X → CountablyPracompactSpace Y) ∧
  (CountablyPracompactSpace Y → CountablyPracompactSpace X) ∧
  (SelectivelyPseudocompactSpace X → SelectivelyPseudocompactSpace Y) ∧
  (SelectivelyPseudocompactSpace Y → SelectivelyPseudocompactSpace X) ∧
  (SequentiallyPseudocompactSpace X → SequentiallyPseudocompactSpace Y) ∧
  (SequentiallyPseudocompactSpace Y → SequentiallyPseudocompactSpace X) ∧
  (SelectivelySequentiallyPseudocompactSpace X → SelectivelySequentiallyPseudocompactSpace Y) ∧
  (SelectivelySequentiallyPseudocompactSpace Y → SelectivelySequentiallyPseudocompactSpace X) ∧
  (TotallyCountablyCompactSpace X → TotallyCountablyCompactSpace Y) ∧
  (TotallyCountablyCompactSpace Y → TotallyCountablyCompactSpace X) ∧
  ((∀ s : Set X, s.Countable → IsCompact (closure s)) →
    ∀ s : Set Y, s.Countable → IsCompact (closure s)) ∧
  ((∀ s : Set Y, s.Countable → IsCompact (closure s)) →
    ∀ s : Set X, s.Countable → IsCompact (closure s))

/-- The conditions only depend on the topology up to indistinguishability. -/
theorem agree {f : X → Y} (hf : IsInducing f) (hs : Function.Surjective f) : Agree X Y := by
  simp only [Agree, StronglyStarCompact, StronglyStarLindelof, StarCompact, StarLindelof,
    PointStar.induced_iff hf hs, FamilyStar.induced_iff hf hs,
    CompactBoundedSpace.induced_iff hf hs,
    WeaklyCompactBoundedSpace.induced_iff hf hs, CountablyPracompactSpace.induced_iff hf hs,
    SelectivelyPseudocompactSpace.induced_iff hf hs,
    SequentiallyPseudocompactSpace.induced_iff hf hs,
    SelectivelySequentiallyPseudocompactSpace.induced_iff hf hs,
    TotallyCountablyCompactSpace.induced_iff hf hs, omegaBounded_iff hf hs, imp_self, and_self]

/-- Products with nonempty indiscrete factors. -/
theorem prod {I : Type v} [TopologicalSpace I] [IndiscreteTopology I] [Nonempty I] :
    Agree (X × I) X :=
  agree isInducing_fst_of_indiscreteTopology Prod.fst_surjective

/-- Replacing one point by an indiscrete pair. -/
theorem single : Agree (SinglePointBlowUp X) X :=
  agree SinglePointBlowUp.isInducing_retract SinglePointBlowUp.retract_surjective

/-- Duplicating a single point arbitrarily many times. -/
theorem single_by {I : Type u} : Agree (SinglePointBlowUpBy X I) X :=
  agree SinglePointBlowUpBy.isInducing_retract SinglePointBlowUpBy.retract_surjective

end TopologyByExample.CoverDuplications
