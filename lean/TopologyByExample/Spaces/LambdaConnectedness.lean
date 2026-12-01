/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GillmanJerisonLambda
public import TopologyByExample.Theorems.RealLineBiconnectedObstruction
public import TopologyByExample.Theorems.Disconnectedness

/-!
# Connectedness obstructions from the real subspace of Λ

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section
namespace TopologyByExample.GillmanJerisonLambda

/-- The embedded real line prevents Λ from being biconnected. -/
theorem not_biconnectedSpace : ¬BiconnectedSpace GillmanJerisonLambda :=
  not_biconnected_of_continuous_injective_real real continuous_real isEmbedding_real.injective

/-- Λ has no dispersion point. -/
theorem not_hasDispersionPoint : ¬HasDispersionPoint GillmanJerisonLambda := by
  intro h
  let := h
  exact not_biconnectedSpace inferInstance

/-- The embedded real line supplies nonconstant paths in Λ. -/
theorem not_totallyPathDisconnectedSpace : ¬TotallyPathDisconnectedSpace GillmanJerisonLambda := by
  intro h
  let := h
  let : TotallyPathDisconnectedSpace ℝ :=
    TotallyPathDisconnectedSpace.of_injective isEmbedding_real.injective continuous_real
  have hs : Subsingleton ℝ := TotallyPathDisconnectedSpace.subsingleton
  exact zero_ne_one (hs.elim 0 1)

end TopologyByExample.GillmanJerisonLambda
