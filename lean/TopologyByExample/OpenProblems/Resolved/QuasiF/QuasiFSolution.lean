/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.Resolved.QuasiF.QuasiFRelation
import Mathlib.Topology.Maps.Proper.Basic

/-!
# Projectivity of quasi-F-spaces

A continuous lift between z-irreducible maps is automatically z-irreducible.
For regular zero sets the required bijection is determined by the two bijections
to the common codomain. This finishes the projectivity argument.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology Function
open Cardinal hiding univ
open TopologicalSpace

namespace TopologyByExample.OpenProblems.Resolved.QuasiFLift

open SourceVariants

variable {X Y Z : Type} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]
    {g : X → Z} {f : Y → Z} {h : X → Y}

/-- The lifted map agrees on regular zero sets with the bijection through the base. -/
private theorem agree (hf : IsZIrreducible f) (hg : IsZIrreducible g)
    (hh : IsPerfectMap h) (he : f ∘ h = g) {A : Set X} {B : Set Y}
    (ha : A ∈ regularZeroSets X) (hb : B ∈ regularZeroSets Y)
    (eq : g '' A = f '' B) : h '' A = B := by
  apply Subset.antisymm
  · apply image_subset_iff.mpr
    apply compare_rz hg ha ((closed_rz hb).preimage hh.1)
    rw [eq, ← he, image_comp, image_preimage_eq _ hh.2.2.1]
  · apply compare_rz hf hb (hh.2.1 _ (closed_rz ha))
    rw [← image_comp, he, eq]

/-- Any continuous lift in the category of z-irreducible maps is z-irreducible. -/
theorem irreducible [T2Space Y] (hf : IsZIrreducible f) (hg : IsZIrreducible g)
    (hc : Continuous h) (he : f ∘ h = g) : IsZIrreducible h := by
  have hp : IsProperMap h := by
    apply isProperMap_of_comp_of_t2 hc hf.1.1
    rw [he, isProperMap_iff_isClosedMap_and_compact_fibers]
    exact ⟨hg.1.1, hg.1.2.1, hg.1.2.2.2⟩
  have hs : Surjective h := by
    apply range_eq_univ.mp
    apply hf.2.2.1 _ hp.isClosedMap.isClosed_range
    rw [← range_comp, he, range_eq_univ.mpr hg.2.1]
  have hh : IsPerfectMap h :=
    ⟨hc, hp.isClosedMap, hs, fun _ ↦ hp.isCompact_preimage isCompact_singleton⟩
  refine ⟨hh, hs, ?_, ?_, ?_, ?_⟩
  · intro A ha hA
    apply hg.2.2.1 A ha
    rw [← he, image_comp, hA, image_univ, range_eq_univ.mpr hf.2.1]
  · intro A ha
    obtain ⟨B, hb, hB⟩ := hf.2.2.2.surjOn (hg.2.2.2.mapsTo ha)
    change h '' A ∈ regularZeroSets Y
    rwa [agree hf hg hh he ha hb hB.symm]
  · intro A ha B hb e
    apply hg.2.2.2.injOn ha hb
    change h '' A = h '' B at e
    change g '' A = g '' B
    rw [← he, image_comp, image_comp, e]
  · intro B hb
    obtain ⟨A, ha, hA⟩ := hg.2.2.2.surjOn (hf.2.2.2.mapsTo hb)
    exact ⟨A, ha, agree hf hg hh he ha hb hA⟩

/-- Quasi-F-spaces are projective for z-irreducible maps (TBE-OP-11749). -/
theorem op11749 : QuasiFSpaceProjectiveInZIrreducibleCategory := by
  intro X _ _ hq Y Z _ _ _ _ f g hf hg
  obtain ⟨h, hc, he⟩ := lift_exists hq hf hg
  exact ⟨h, irreducible hf hg hc he, he⟩

end TopologyByExample.OpenProblems.Resolved.QuasiFLift
