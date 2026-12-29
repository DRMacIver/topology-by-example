/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CreatureQSet.Params
public import TopologyByExample.Forcing.FiniteNorm.Iterand
public import TopologyByExample.Forcing.FiniteNorm.Poset
import TopologyByExample.Forcing.Cardinals.FiniteSequences
import TopologyByExample.Forcing.FiniteNorm.Localize
import TopologyByExample.Forcing.FiniteNorm.Real
import TopologyByExample.Forcing.FiniteNorm.Souslin

/-!
# The canonical iteration of forcing with good families

The same description of the iterand works for all the preservation and guessing
arguments. The lemma `supplies_fk` transfers any further property of the poset
to this iteration.

This file was written by Claude (Anthropic's AI model) and Codex (OpenAI's AI model) working
under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.FiniteNorm

open TransitiveModel PartitionForcing PartitionForcing.Different ProperIteration
open CreatureQSet

/-- At every stage use the good-families forcing of that extension. -/
noncomputable def unsplitIteration (M : CTM.{u}) :
    UnsplitIteration M (widths M.carrier) (CreatureQSet.Bound M.carrier) := by
  have hω : ZFSet.omega.{u} ∈ M.carrier := omega_mem
  exact .ofDescribed (fkDescribed M.carrier) (fun t ht ↦ small_trans
    (finSeqs_mem_heredCardLtIn aleph2In_mem aleph2_regular omega_mem_aleph2 omega_small) ht)
    (hasInjectionIn_trans (finSeqs_mem_of_mem hω) hω aleph1In_mem isCountableIn_finSeqs_omega
      (hasInjectionIn_of_subset hω (omega_subset_alephNatIn 1)))
    fun N hN _ _ _ _ ↦ ⟨fkPoset_isPicIn, fkPoset_almostBounding, fkPoset_souslin N,
      fkPoset_localizes hN, fkPoset_addsUnsplit N⟩

/-- Uniform properties of the iterand hold at every stage. -/
theorem supplies_fk {M : CTM.{u}} {Φ : ∀ N : CTM.{u}, ForcingPoset N.carrier → Prop}
    (h : ∀ N : CTM.{u}, Φ N (fkPoset N.carrier)) : Supplies (unsplitIteration M).T Φ :=
  (fkDescribed M.carrier).supplies_spec (empty_mem _) fun N _ _ _ _ _ ↦ h N

end TopologyByExample.Forcing.FiniteNorm
