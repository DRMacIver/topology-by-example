/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PfaCharacter.Local
import TopologyByExample.Theorems.PfaCharacter.Singleton
import TopologyByExample.Theorems.CompactHausdorffDyadicTheorems

/-!
# Small closed Gδ subspaces

The proof using the game takes place in the universe of the axiom. For an arbitrary
compact Hausdorff space we apply it to a closed Gδ set inside the closure of a countable
set. C-closedness bounds the cardinality of this closure by the continuum.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.CompactHausdorff

open Set Topology TopologicalSpace Filter
open Cardinal hiding univ

universe u

variable {X : Type u} [TopologicalSpace X] [CompactSpace X] [T2Space X] [CountablyTightSpace X]

private theorem singleton_of_pfa_small [Small.{0} X] [Nonempty X] (hp : SetTheory.PFA) :
    ∃ x : X, IsGδ ({x} : Set X) := by
  let e := (equivShrink.{0} X).symm
  let : TopologicalSpace (Shrink.{0} X) := TopologicalSpace.induced e inferInstance
  let f := e.toHomeomorphOfIsInducing ⟨rfl⟩
  have : Nonempty (Shrink.{0} X) := ⟨f.symm (Classical.arbitrary X)⟩
  have : CompactSpace (Shrink.{0} X) := f.symm.compactSpace
  have : T2Space (Shrink.{0} X) := f.isEmbedding.t2Space
  have : CountablyTightSpace (Shrink.{0} X) := countablyTight_of_isEmbedding f.isEmbedding
  obtain ⟨y, hy⟩ := PfaCharacter.singleton_of_pfa (X := Shrink.{0} X) hp
  refine ⟨f y, ?_⟩
  simpa only [← f.image_eq_preimage_symm, image_singleton] using hy.preimage f.symm.continuous

open OpenProblems.Solutions.TbeOp0080

/-- Under PFA a nonempty compact Hausdorff space of countable tightness has a point
of countable character. -/
theorem exists_countable_character_of_pfa [Nonempty X] (hp : SetTheory.PFA) :
    ∃ x : X, (𝓝 x).IsCountablyGenerated := by
  obtain ⟨H, hc, hg, hn, D, hd, hs⟩ := exists_isClosed_isGδ_subset_closure_countable (X := X)
  have hsize := (mk_le_mk_of_subset hs).trans
    (ismail_nyikos_card_closure_countable_le_continuum (isCClosed_of_pfa hp) hd)
  have : Small.{0} H := small_of_lift_mk_le_lift (c := 𝔠) (by simpa using hsize)
  have : Nonempty H := hn.to_subtype
  have : CompactSpace H := isCompact_iff_compactSpace.mp hc.isCompact
  have : CountablyTightSpace H := countablyTight_of_isEmbedding IsEmbedding.subtypeVal
  obtain ⟨x, hx⟩ := singleton_of_pfa_small (X := H) hp
  let y : ({x} : Set H) := ⟨x, rfl⟩
  have : DiscreteTopology ({x} : Set H) := inferInstance
  exact ⟨x.val, countable_character_of_isGδ hg
    (countable_character_of_isGδ hx (x := y) inferInstance)⟩

end TopologyByExample.CompactHausdorff
