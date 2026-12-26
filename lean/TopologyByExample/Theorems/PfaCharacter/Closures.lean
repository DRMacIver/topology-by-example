/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Local
import TopologyByExample.Theorems.DeLaVega.GdeltaDensity
import TopologyByExample.Theorems.SequentiallyDiscreteAnticompact
import TopologyByExample.Cardinals.StandardCompact

/-!
# Testing character on closures of countable sets

In any nonempty open set, first pass to a nonempty closed Gδ set. Juhász's
free sequence argument supplies a further closed Gδ set lying in the closure
of a countable set. This reduces the character bound to a local weight bound.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

namespace TopologyByExample.CompactHausdorff

open CardinalCharacteristics

variable {X : Type} [TopologicalSpace X]

open OpenProblems.Solutions.TbeOp0080

variable [CompactSpace X] [T2Space X] [CountablyTightSpace X]

/-- In a compact Hausdorff space of countable tightness, if all closures of countable
sets have weight below the covering number of the meagre ideal, then the points of
countable character are dense. -/
theorem dense_countable_character_of_closure_weight_lt_covering
    (hw : ∀ D : Set X, D.Countable → Cardinals.weight (closure D) < meagreCoveringNumber) :
    Dense {x : X | CardinalFunctions.localCharacter x ≤ ℵ₀} := by
  refine dense_iff_inter_open.mpr ?_
  rintro O ho ⟨z, hz⟩
  obtain ⟨K, hk, hkg, hzk, hs⟩ := exists_isClosed_isGδ_mem_disjoint ho.isClosed_compl
    (show z ∉ Oᶜ from not_not.mpr hz)
  have : Nonempty K := ⟨⟨z, hzk⟩⟩
  have : CompactSpace K := isCompact_iff_compactSpace.mp hk.isCompact
  have : CountablyTightSpace K := CountablyTightSpace.subtype _
  obtain ⟨H, hh, hhg, hn, D, hd, hsub⟩ :=
    exists_isClosed_isGδ_subset_closure_countable (X := K)
  have : Nonempty H := hn.to_subtype
  have : CompactSpace H := isCompact_iff_compactSpace.mp hh.isCompact
  have : CountablyTightSpace H := CountablyTightSpace.subtype _
  have hmem (x : H) : x.val.val ∈ closure (Subtype.val '' D) :=
    image_closure_subset_closure_image continuous_subtypeVal ⟨x.val, hsub x.property, rfl⟩
  have he := (IsEmbedding.subtypeVal.comp IsEmbedding.subtypeVal).codRestrict _ hmem
  have hsize := (Cardinals.Standard.weight_le_of_embedding he).trans_lt
    (hw _ (hd.image Subtype.val))
  obtain ⟨x, hx⟩ := (dense_countable_character_of_compact (X := H)
    (by simpa using hsize)).nonempty
  have hchar := countable_character_of_isGδ hkg (countable_character_of_isGδ hhg
    ((localCharacter_le_aleph0_iff_isCountablyGenerated x).mp hx))
  exact ⟨x.val.val, not_not.mp (disjoint_left.mp hs x.val.property),
    (localCharacter_le_aleph0_iff_isCountablyGenerated _).mpr hchar⟩

/-- Under Martin's axiom at ℵ₁ the preceding conclusion applies whenever all
closures of countable sets have weight at most ℵ₁. -/
theorem dense_countable_character_of_ma_closure_weight
    (hma : SetTheory.MartinsAxiomKappa ℵ₁)
    (hw : ∀ D : Set X, D.Countable → Cardinals.weight (closure D) ≤ ℵ₁) :
    Dense {x : X | CardinalFunctions.localCharacter x ≤ ℵ₀} := by
  refine dense_countable_character_of_closure_weight_lt_covering fun D hd ↦
    (hw D hd).trans_lt ?_
  exact lt_of_le_of_ne aleph_one_le_meagreCoveringNumber
    (maAlephOne_implies_not_meagreCoveringNumber_eq_aleph_one hma).symm

end TopologyByExample.CompactHausdorff
