/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.ModelSpaceSets
public import TopologyByExample.Forcing.Certificates.Basic
public import TopologyByExample.Forcing.Model.Countable
public import TopologyByExample.OpenProblems.Opit1SetTheoretic
import TopologyByExample.OpenProblems.Resolved.ModelSpaceUnbounded
import TopologyByExample.OpenProblems.Resolved.ModelSpaceExtension
import TopologyByExample.OpenProblems.Resolved.ModelSpaceEncode
import TopologyByExample.OpenProblems.Resolved.ModelSpaceDecode

/-!
# A first countable, initially `ω₁`-compact space that is not compact

It is consistent with ZFC that there is a first countable Hausdorff space that is not compact, and
in which every open cover with at most `ℵ₁` elements has a finite subcover. This is a theorem of
I. Juhász, P. Koszmider and L. Soukup, "A first countable, initially ω₁-compact but non-compact
space" (Topology and its Applications, 2009), after a forcing of M. Rabus. The poset used here has
finite conditions for the space together with countable side conditions.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.GenericSpace

open Forcing

/-- There are sets of points of an ordinal with the combinatorial properties `GoodIn`. -/
@[expose] def Hypothesis : Prop := HasGood Set.univ

theorem exists_model : ∃ M : CTM.{0}, HasGood M.carrier := by
  obtain ⟨P, K, _, _, E, T, hK, ho, hf⟩ := exists_frame
  obtain ⟨φ, hφ, h⟩ := exists_frame_sentence
  obtain ⟨M, hM⟩ : ∃ M : CTM.{0}, Satisfies M.carrier φ := by
    by_contra! hno
    have hu : Satisfies (Set.univ : Set ZFSet.{0}) φ := (h _).mpr (hasFrame_univ hf hK ho)
    exact satisfies_univ_of_forall_ctm (φ := .not φ) hφ hno hu
  exact exists_hasGood ((h _).mp hM)

/-- The hypothesis is consistent with ZFC. -/
noncomputable def hypothesisConsistent : ConsistentWithZFC Hypothesis where
  sentence := exists_good_sentence.choose
  isSentence := exists_good_sentence.choose_spec.1
  faithful := exists_good_sentence.choose_spec.2 Set.univ
  model := by
    obtain ⟨M, hM⟩ := exists_model
    exact ⟨M, (exists_good_sentence.choose_spec.2 _).mpr hM⟩

/-- There is a first countable Hausdorff space that is not compact and in which every open cover
with at most `ℵ₁` elements has a finite subcover. -/
theorem op0126 (h : Hypothesis) :
    Opit1SetTheoretic.VaughanDowFirstCountableInitiallyAlephOneCompactNoncompact := by
  obtain ⟨K, _, _, _, H, hH⟩ := exists_isGood h
  exact hH.exists_space

end TopologyByExample.OpenProblems.Resolved.GenericSpace
