/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CopyResolution

/-!
# An ascending sequence of subgroups with commuting conjugates

At each stage there are two conjugations in the next stage, one to a
disjoint commuting copy and one to the diagonal.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

namespace TopologyByExample.Copies

/-- An ascending sequence of subgroups with specified conjugating elements. -/
structure Stages (G : Type*) [Group G] where
  /-- The subgroups. -/
  H : ℕ → Subgroup G
  /-- Each subgroup contains the preceding ones. -/
  mono : Monotone H
  /-- Conjugate to a commuting copy. -/
  a : ℕ → G
  /-- Conjugate to the diagonal. -/
  b : ℕ → G
  /-- The first conjugator belongs to the next subgroup. -/
  ha : ∀ i, a i ∈ H (i + 1)
  /-- The second conjugator belongs to the next subgroup. -/
  hb : ∀ i, b i ∈ H (i + 1)
  /-- The two copies commute elementwise. -/
  comm : ∀ i h, h ∈ H i → ∀ k, k ∈ H i → Commute h (a i * k * (a i)⁻¹)
  /-- The two copies intersect trivially. -/
  disj : ∀ i h, h ∈ H i → a i * h * (a i)⁻¹ ∈ H i → h = 1
  /-- Conjugation to the diagonal. -/
  diag : ∀ i h, h ∈ H i → b i * h * (b i)⁻¹ = h * (a i * h * (a i)⁻¹)

/-- A cyclic extension whose kernel is an ascending union of these subgroups. -/
structure ShiftExtension (G : Type*) [Group G] extends Stages G where
  /-- Projection onto the infinite cyclic group. -/
  p : G →* Multiplicative ℤ
  /-- A lift of its generator. -/
  s : G
  /-- The lift projects to the positive generator. -/
  step : p s = Multiplicative.ofAdd 1
  /-- The stages exhaust the kernel. -/
  exhaust : ∀ g, g ∈ p.ker ↔ ∃ i, g ∈ H i

end TopologyByExample.Copies
