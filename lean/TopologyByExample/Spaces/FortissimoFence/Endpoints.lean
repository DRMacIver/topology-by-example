/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.FortissimoFence.Selection
public import TopologyByExample.Theorems.FortissimoFence.Contraction
public import TopologyByExample.Theorems.FortissimoFence.Paracompact
public import TopologyByExample.Theorems.Subspaces.Selection
public import TopologyByExample.ForbiddenTriples.GamesCompact

/-!
# The closed Fortissimo endpoint set survives the Kolmogorov quotient

Adapted from the supplied Lean argument for O007 by Codex (OpenAI's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.FortissimoFence

noncomputable section

open SeparationQuotient

variable {A : Type*}

/-- Identifying indistinguishable points does not identify any pair of endpoints. -/
theorem endpoint_embedding :
    IsClosedEmbedding (SeparationQuotient.mk ∘ (tip (A := A))) := by
  refine IsClosedEmbedding.of_continuous_injective_isClosedMap
    (continuous_mk.comp emb.continuous) ?_ (isClosedMap_mk.comp emb.isClosedMap)
  intro i j e
  have h := SeparationQuotient.mk_eq_mk.mp (show mk (tip i) = mk (tip j) from e)
  exact (emb.isEmbedding.isInducing.inseparable_iff.mp h).eq

/-- A nontrivial quotient already contains distinct endpoints. -/
theorem nontrivial [Nonempty A] : Nontrivial (SeparationQuotient (Space A)) := by
  obtain ⟨a⟩ := ‹Nonempty A›
  have : Nontrivial (Fortissimo A) :=
    ⟨Fortissimo.some a, Fortissimo.point, fun h ↦ by cases h⟩
  exact (endpoint_embedding (A := A)).injective.nontrivial

theorem no_markov [Uncountable A] :
    ¬CoverGames.Wins .point .one .current (Space A) :=
  fun h ↦ ForbiddenTriples.k10_1 (Fortissimo A) inferInstance
    (CoverGames.Wins.of_closedEmbedding emb h) Fortissimo.not_countable

theorem not_t0 [Nonempty A] : ¬T0Space (Space A) := by
  intro h
  obtain ⟨a⟩ := ‹Nonempty A›
  let x : Space A := (Fortissimo.point, some z)
  let y : Space A := (Fortissimo.some a, some z)
  have e : Inseparable x y :=
    inseparable_iff_forall_isOpen.mpr fun U hu ↦
      ⟨(op.mp hu).1 _ _, (op.mp hu).1 _ _⟩
  have he := congrArg (fun u : Space A ↦ u.1) e.eq
  cases he

theorem raw_nontrivial [Nonempty A] : Nontrivial (Space A) := by
  have := nontrivial (A := A)
  exact SeparationQuotient.surjective_mk.nontrivial

end

end TopologyByExample.FortissimoFence
