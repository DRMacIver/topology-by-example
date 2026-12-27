/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectiveVietoris
import Mathlib.Topology.Metrizable.Urysohn

/-!
# Projective covering properties of products with σ-compact spaces

Compact factors can be absorbed into a Vietoris hyperspace. The three
projective properties considered here are countably additive, so passing
to a countable cover by such products suffices.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function Topology TopologicalSpace

namespace TopologyByExample

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

namespace Projectively

variable {P : ∀ Y : Type, [TopologicalSpace Y] → Prop}

/-- If a property passes from a family of compacta to its union, the corresponding
projective property passes to products with compact spaces. -/
theorem prod_compact [CompactSpace Y] (h : Projectively P X)
    (hp : ∀ {Z : Type} [TopologicalSpace Z] (A : Set (Compacts Z)),
      P A → (∀ z, ∃ K : A, z ∈ K.val) → P Z) : Projectively P (X × Y) := by
  intro Z _ _ _ f hf hs
  let := metrizableSpaceMetric Z
  let e (x : X) : Compacts Z := ⟨range (fun y ↦ f (x, y)), isCompact_range
    (hf.comp (continuous_const.prodMk continuous_id))⟩
  have he : Continuous e := continuous_sections hf
  refine hp (range e) (h.range_image he) fun z ↦ ?_
  obtain ⟨⟨x, y⟩, rfl⟩ := hs z
  exact ⟨rangeFactorization e x, y, rfl⟩

/-- Use one product for each compact set in a countable cover. -/
theorem CountablyAdditive.prod_sigmaCompact [SigmaCompactSpace Y] (ha : CountablyAdditive P)
    (h : Projectively P X)
    (hp : ∀ {Z : Type} [TopologicalSpace Z] (A : Set (Compacts Z)),
      P A → (∀ z, ∃ K : A, z ∈ K.val) → P Z) : Projectively P (X × Y) := by
  have hK (i) : CompactSpace (compactCovering Y i) :=
    isCompact_iff_compactSpace.mp (isCompact_compactCovering Y i)
  refine ha.of_images (fun i (q : X × compactCovering Y i) ↦ (q.1, q.2.val))
    (fun _ ↦ continuous_fst.prodMk (continuous_subtypeVal.comp continuous_snd))
    (fun _ ↦ prod_compact h hp) ?_
  rintro ⟨x, y⟩
  obtain ⟨i, hi⟩ := exists_mem_compactCovering y
  exact ⟨i, (x, ⟨y, hi⟩), rfl⟩

end Projectively

open Projectively

/-- A σ-compact factor preserves projective σ-compactness. -/
theorem ProjectivelySigmaCompact.prod_sigmaCompact [SigmaCompactSpace Y]
    (h : ProjectivelySigmaCompact X) : ProjectivelySigmaCompact (X × Y) :=
  sigmaCompact_additive.prod_sigmaCompact h sigmaCompact_union

/-- A σ-compact factor preserves the projective Menger property. -/
theorem ProjectivelyMenger.prod_sigmaCompact [SigmaCompactSpace Y]
    (h : ProjectivelyMenger X) : ProjectivelyMenger (X × Y) :=
  menger_additive.prod_sigmaCompact h menger_union

/-- A σ-compact factor preserves the projective Hurewicz property. -/
theorem ProjectivelyHurewicz.prod_sigmaCompact [SigmaCompactSpace Y]
    (h : ProjectivelyHurewicz X) : ProjectivelyHurewicz (X × Y) :=
  hurewicz_additive.prod_sigmaCompact h hurewicz_union

end TopologyByExample
