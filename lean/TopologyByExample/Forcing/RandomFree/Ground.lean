/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.ColumnModels.RandomContinuumRows
public import TopologyByExample.Forcing.RandomFree.Selection
public import TopologyByExample.Forcing.RandomFree.Martin
public import TopologyByExample.Forcing.RandomSouslin.Bounding.Models
import TopologyByExample.Forcing.CanjarIteration.Ground

/-!
# A ground model for the random extension

Iterate over a scale from a constructible ground. The same family
witnesses the small bounding number and controls the restricted axiom.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.RandomFree

open TransitiveModel CanjarIteration

/-- An intermediate model with good sets for sparse arrays, a small bounding
number and the cardinal bounds for the subsequent random forcing. -/
theorem exists_ground :
    ∃ N : CTM.{u}, HasGoodSets N.carrier ∧
      (∃ B ∈ N.carrier, Increasing (aleph1In N.carrier) B ∧
        Unbounded N.carrier (aleph1In N.carrier) B ∧ KeepingMartinAxiomIn N.carrier B) ∧
      BoundingNumberEqAleph1In N.carrier ∧ ¬ MeagreCoveringEqAleph1In N.carrier ∧
      SuccessorBase N.carrier ∧ PowerAleph1EqContinuumIn N.carrier := by
  obtain ⟨M, -, hg, -⟩ := exists_ctm_constructible.{u}
  obtain ⟨A, ha, hu, hi, hd, s, hs, hsf, hsa⟩ := exists_family (gchIn_implies_chIn hg)
  obtain ⟨B, h⟩ := exists_schedule hg ha hi hu
  obtain ⟨G, hG, -⟩ := exists_generic M (B.poset B.index_top) (B.poset B.index_top).one_mem_P
  have hc := fsIter_hasCCC M B.mem B.func _ B.index_top
  obtain ⟨hax, hb, hcov, hcont, hp⟩ := keepingProfile_of_extension M hg hc
    hasInjectionIn_fsDomain_aleph2 hG ha hi (h.unbounded ha hi hu hG) (h.martin hG) hs hsf hsa
  exact ⟨M.extend _ hG, h.selection (gchIn_implies_chIn hg) ha hi hu hd hG, hax, hb, hcov,
    SuccessorBase.of_ccc hg _ hc hasInjectionIn_fsDomain_aleph2 hG hcont,
    (power_iff_of_continuum hcont).mp hp⟩

end TopologyByExample.Forcing.RandomFree
