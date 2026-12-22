/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.FiniteNorm.AlternateTrees
import TopologyByExample.Forcing.CreatureTower.Assembly
import TopologyByExample.Forcing.FiniteNorm.Bounding
import TopologyByExample.Forcing.FiniteNorm.Localize
import TopologyByExample.Forcing.FiniteNorm.Proper
import TopologyByExample.Forcing.FiniteNorm.Real
import TopologyByExample.Forcing.FiniteNorm.Souslin

/-!
# Unsplit reals and `Q`-sets

The forcing with good families is proper and almost bounding, preserves Souslin trees, localizes
functions and adds an unsplit real. We iterate it alternately with the posets of trees. This gives
models of `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with an uncountable `Q`-set, with and without Souslin trees.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different BoundedQSet ProperIteration
open CreatureTower CreatureQSet

/-- Over each countable transitive model there is an iteration whose iterands add unsplit reals and
localize functions. -/
theorem nonempty_unsplitIteration (M : CTM.{u}) :
    Nonempty (UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier)) := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  exact ⟨.ofDescribed (fkDescribed M.carrier) (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    fun N hN _ _ _ _ ↦ ⟨fkPoset_isPicIn, fkPoset_almostBounding, fkPoset_souslin N,
      fkPoset_localizes hN, fkPoset_addsUnsplit N⟩⟩

/-- It is consistent that `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there are an uncountable
`Q`-set and a Souslin tree. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit :
    (UniverseProfile.withQSet false false true false true false false false).Realised.{u} :=
  UniverseProfile.realised_qSet_unsplit_of_iterands fun M _ ↦ nonempty_unsplitIteration M

/-- It is consistent that `𝔟 = cov(ℳ) = ℵ₁ < 𝔰` with `2^ℵ₁ = 𝔠`, and that there is an uncountable
`Q`-set and there are no Souslin trees. -/
theorem _root_.TopologyByExample.Forcing.UniverseProfile.realised_qSet_unsplit_noSouslin :
    (UniverseProfile.withQSet false false true false true false false true).Realised.{u} :=
  UniverseProfile.realised_qSet_unsplit_noSouslin_of_iterands fun M _ ↦ nonempty_unsplitIteration M

end TopologyByExample.Forcing.FiniteNorm
