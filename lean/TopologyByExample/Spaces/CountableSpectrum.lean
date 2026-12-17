/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.Spaces.PeriodicSpectrum

/-!
# Countably many distinct Boolean incidence components

Restrict the Boolean spectrum to sequences supported at a single coordinate.
The chosen models are countable, compact, connected and pairwise nonhomeomorphic.
Every homeomorphism of the sum preserves each component and acts there by a
translation.

This file was written by Codex (OpenAI's AI model) working under the direction of Evgenii Pavlov.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.Spaces.Incidence.CountSpec

open Periodic

attribute [local instance] multCountable multInfinite

/-- Choose the binary sequence with its unique true bit in position n. -/
def code (n i : ℕ) := decide (n = i)

/-- A countably infinite restriction of the system of Boolean incidence models. -/
def S : Periodic.System where
  I := ℕ
  G _ := V 2
  S i := codes (code i)
  hyper i := spectrum.hyper (code i)
  sharp i := spectrum.sharp (code i)
  power i := spectrum.power (code i)
  distinct i j e := by
    have h := congrFun (spectrum.distinct (code i) (code j) e) j
    simpa [code] using h

/-- The topological sum of the selected components. -/
abbrev X := S.total

/-- The sum has countably many points. -/
theorem small : Countable X :=
  inferInstanceAs (Countable (Σ i : ℕ, Point (codes (code i))))

/-- Every connected component lies in one clopen summand, all of whose subsets
are compact. -/
theorem compact_component (y : X) : IsCompact (connectedComponent y) := by
  obtain ⟨i, x⟩ := y
  let u : S.piece i → X := Sigma.mk i
  have hs : connectedComponent (⟨i, x⟩ : X) ⊆ range u :=
    isClopen_range_sigmaMk.connectedComponent_subset ⟨x, rfl⟩
  have hc : IsCompact (u ⁻¹' connectedComponent (⟨i, x⟩ : X)) :=
    noetherianSpace_iff_isCompact.mp noetherian _
  simpa only [image_preimage_eq_of_subset hs] using hc.image (show Continuous u from
    continuous_sigmaMk)

end TopologyByExample.Spaces.Incidence.CountSpec
