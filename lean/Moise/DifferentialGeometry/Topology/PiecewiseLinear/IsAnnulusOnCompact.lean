/-
Adapted from DifferentialGeometry v1.0.0 for Topology by Example.
Updated for Lean and Mathlib v4.37.0-rc1 by Codex (OpenAI) under the direction of David R. MacIver.
-/
/-
Copyright (c) 2026 Bennett Chow. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Bennett Chow
-/
module

public import DifferentialGeometry.Topology.PiecewiseLinear.Frame

public section

open Set

namespace DifferentialGeometry.Topology.PiecewiseLinear

variable {X : Type*} [TopologicalSpace X] {A A₀ A₁ : Set X}

theorem IsAnnulusOn.isCompact (hann : IsAnnulusOn A A₀ A₁) : IsCompact A := by
  obtain ⟨φ, -, -⟩ := hann
  have : CompactSpace A := φ.compactSpace
  exact isCompact_iff_compactSpace.mpr inferInstance

theorem IsAnnulusOn.isCompact_first (hann : IsAnnulusOn A A₀ A₁) : IsCompact A₀ := by
  obtain ⟨φ, h₀, -⟩ := hann
  rw [h₀]
  apply IsCompact.image _ continuous_subtypeVal
  apply IsCompact.image _ φ.continuous
  exact (isClosed_eq continuous_snd.subtypeVal continuous_const).isCompact

theorem IsAnnulusOn.isCompact_second (hann : IsAnnulusOn A A₀ A₁) : IsCompact A₁ := by
  obtain ⟨φ, -, h₁⟩ := hann
  rw [h₁]
  apply IsCompact.image _ continuous_subtypeVal
  apply IsCompact.image _ φ.continuous
  exact (isClosed_eq continuous_snd.subtypeVal continuous_const).isCompact

end DifferentialGeometry.Topology.PiecewiseLinear
