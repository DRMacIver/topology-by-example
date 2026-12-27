/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Forcing.Mathias.Souslin

/-!
# Souslin preservation by the individual tree forcing

Mathias forcing preserves the Souslin trees of the ground model.

This file was written by GPT-6.3 Astra (OpenAI's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.TightIteration

open TransitiveModel

variable {M : CTM.{u}} {T : ZFSet.{u}} {G : Set ZFSet.{u}}

/-- Mathias forcing preserves a ground-model binary Souslin tree. -/
theorem mathias_tree (ht : T ∈ M.carrier) (hs : IsBinarySouslinTreeIn M.carrier T)
    (hg : IsGeneric (mathiasPoset M.carrier) G) :
    IsBinarySouslinTreeIn (M.extend _ hg).carrier T :=
  PartitionForcing.preservesSouslin_mathias M _ hg T ht hs

end TopologyByExample.Forcing.TightIteration
