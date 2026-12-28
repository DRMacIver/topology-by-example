/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.DeltaSetSpaceCompact
public import TopologyByExample.Theorems.DeltaSetSpaceCover
public import TopologyByExample.Theorems.DiscreteCoversPower
import Mathlib.Tactic.TypeStar

/-!
# Cantor space and countable powers of Δ-spaces

Cantor space is countably compact and perfect. Continuous injections
therefore rule out the Δ property in nontrivial countable powers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.DeltaSetSpace
variable {X : Type*} [TopologicalSpace X]

/-- The Cantor set is not a Δ-space. -/
theorem not_cantor : ¬ DeltaSetSpace (ℕ → Bool) :=
  fun h ↦ ContainsCantorSet.not_scattered_cantor h.scattered

/-- A Δ-space contains no Cantor copy. -/
theorem not_containsCantorSet (h : DeltaSetSpace X) : ¬ ContainsCantorSet X := by
  rintro ⟨f, hf⟩
  exact not_cantor (of_injective hf.continuous hf.injective h)

/-- The only countable powers with the Δ property are subsingletons. -/
theorem power_iff : DeltaSetSpace (ℕ → X) ↔ Subsingleton X := by
  refine ⟨fun h ↦ ?_, fun h ↦ (EverySubsetGDelta.power_iff.mpr h).deltaSet⟩
  by_contra! hn
  obtain ⟨f, hf, hi⟩ := exists_cantor_injection_power (X := X)
  exact not_cantor (of_injective hf hi h)

end TopologyByExample.DeltaSetSpace
