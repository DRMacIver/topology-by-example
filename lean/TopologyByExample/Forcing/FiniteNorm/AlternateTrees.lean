/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureModel.Instance
public import TopologyByExample.Forcing.FiniteNorm.AlternateModel
import TopologyByExample.Forcing.CreatureTower.Facts

/-!
# Posets of trees and iterands which add unsplit reals

The posets of trees split the graphs of a family of functions and localize functions for explicit
classes of widths and bounds. If over each model of GCH there is an iteration for these classes
whose iterands add unsplit reals, then `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` is consistent with an uncountable
`Q`-set, both with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureTower CreatureQSet CreatureModel

private theorem exists_pair (hU : ∀ M : CTM.{u}, GCHIn M.carrier →
    Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier))) (M : CTM.{u})
    (hGCH : GCHIn M.carrier) : ∃ F : SplittingPoset M, Nonempty (UnsplitIteration M F.𝒲 F.𝓑) := by
  obtain ⟨D⟩ := exists_params (gchIn_implies_chIn hGCH)
  obtain ⟨F, h1, h2⟩ := exists_splittingPoset (treeFacts D)
  exact ⟨F, h1 ▸ h2 ▸ hU M hGCH⟩

/-- If iterands which add unsplit reals exist over models of GCH, then it is consistent that
`𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there are an uncountable `Q`-set and a Souslin
tree. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_of_iterands
    (hU : ∀ M : CTM.{u}, GCHIn M.carrier →
      Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier))) :
    (UniverseProfile.withQSet false false true false true false false false).Realised.{u} :=
  UniverseProfile.realised_qSet_unsplit_of (exists_pair hU)

/-- If iterands which add unsplit reals exist over models of GCH, then it is consistent that
`𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there is an uncountable `Q`-set and there are no
Souslin trees. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_noSouslin_of_iterands
    (hU : ∀ M : CTM.{u}, GCHIn M.carrier →
      Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier))) :
    (UniverseProfile.withQSet false false true false true false false true).Realised.{u} :=
  UniverseProfile.realised_qSet_unsplit_noSouslin_of (exists_pair hU)

end TopologyByExample.Forcing.FiniteNorm
