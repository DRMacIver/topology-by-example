/-
Copyright (c) 2027 Vinicius de Oliveira Rodrigues. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Vinicius de Oliveira Rodrigues
-/
module

public import TopologyByExample.Forcing.CompactLSpaces.ApproximationMeets
public import TopologyByExample.Forcing.LadderRows.Souslin
import TopologyByExample.Crosswalk.AssertDecl
import TopologyByExample.Forcing.LadderRows.Stationary

/-!
# Preserving tight systems by ladder uniformisation

At heights outside the index set, the ladder poset meets dense subsets of the countable
submodel. A stationary set of such heights suffices for preservation of tight approximation
systems.

This file was written by Codex (OpenAI's AI model) working under the direction of
Vinicius de Oliveira Rodrigues.
-/

public section

universe u

namespace TopologyByExample.Forcing.LadderPoset

open TransitiveModel ProperIteration PPointLimit Approximation

variable {M : CTM.{u}} {E L T κ : ZFSet.{u}}

/-- The ladder forcing preserves tight approximation systems when the index set is disjoint
from a stationary set. -/
theorem System.keepsTight (S : System M.carrier E L) (hT : IsStationaryIn M.carrier T)
    (hTE : ∀ δ ∈ T, δ ∉ E) :
    KeepsTight M (ladderPoset M.carrier (param (aleph1In M.carrier) E L)) := by
  intro J O C l r h hf G hG
  refine isTight_of_meeting (fun xs hxs ↦ ?_) h hf hG
    (proper_preserves_aleph1 M _ (S.totallyProper (Set.Subset.rfl)).isProperIn hG)
  obtain ⟨a, ha, hf, he⟩ := exists_isFiniteIn_of_finite (M := M.carrier) (K := {x | x ∈ xs})
    (List.finite_toSet xs) hxs
  obtain ⟨θ, hθ, hr, hθ1, hH⟩ := exists_regular_uncountable_cardinal_with ha
  obtain ⟨K, hK, haK, hKT⟩ := exists_model_height hθ hr hθ1 ha
    (heredCardLtIn_isTransitive hθ hr.1 _ hH) (isCountableIn_of_isFiniteIn ha hf) hT
  exact ⟨θ, K, hK, fun x hx ↦ haK ((he x).mpr hx), S.meetingAt hK (hTE _ hKT)⟩

/-- The ladder iterand preserves tight systems as long as the first uncountable ordinal is
unchanged and a fixed set disjoint from the ladder indices is stationary. -/
theorem System.supplies_keepsTight (S : System M.carrier E L)
    (hκ : κ ∈ M.carrier) (ho : ZFSet.IsOrdinal κ) (hTE : ∀ δ ∈ T, δ ∉ E) :
    Supplies (S.spec hκ ho) fun N Q ↦ aleph1In N.carrier = aleph1In M.carrier →
      IsStationaryIn N.carrier T → KeepsTight N Q :=
  S.supplies hκ ho fun _ hMN h1 hT ↦ by
    rw [← h1]
    exact (S.up hMN h1).keepsTight hT hTE

assert_standard_axioms System.supplies_keepsTight

end TopologyByExample.Forcing.LadderPoset
