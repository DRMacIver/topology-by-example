/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Bisequential.Compact
public import TopologyByExample.Theorems.Bisequential.Local
import TopologyByExample.Theorems.Bisequential.Capacity
import TopologyByExample.Theorems.Bisequential.Open

/-!
# Compact neighbourhoods and compact bounds under PFA

The ultrafilter tests first give compact bounds on countable samples
near each point. Applying the obstruction once more gives a compact
neighbourhood without any restriction on the sample size. The same
obstruction also gives compact bounds on relatively compact sets.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.Bisequential

universe u

open CoverGames

variable {X : Type u} [TopologicalSpace X]

/-- Countable fan tightness gives compact neighbourhoods under PFA for
k-Menger spaces satisfying either compact coherence or pseudoradiality. -/
theorem compact_neighbourhoods (h : Wins .compact .fin .sequence X)
    (hf : FanTightness .fin X) (hx : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X)
    (hp : SetTheory.PFAFor.{u}) : WeaklyLocallyCompactSpace X := by
  have := hf.countablyTight
  constructor
  intro p
  by_contra hn
  obtain ⟨q, pick, hc, hs, hK⟩ := samples h.countable p hn (local_countable hp h hf hx p)
  exact impossible hp h.countable q pick hK (open_tests h q pick hs) hc

/-- The compactly coherent case of the compact neighbourhood theorem. -/
theorem local_kOne [CompactlyCoherentSpace X] (h : Wins .compact .fin .sequence X)
    (hf : FanTightness .fin X) (hp : SetTheory.PFAFor.{u}) : WeaklyLocallyCompactSpace X :=
  compact_neighbourhoods h hf (.inl inferInstance) hp

/-- The pseudoradial case of the compact neighbourhood theorem. -/
theorem local_pseudoradial [RadialMore.Pseudo X] (h : Wins .compact .fin .sequence X)
    (hf : FanTightness .fin X) (hp : SetTheory.PFAFor.{u}) : WeaklyLocallyCompactSpace X :=
  compact_neighbourhoods h hf (.inr inferInstance) hp

/-- Relative compactness in a compactly coherent or pseudoradial
k-Menger space gives a compact bound under PFA. -/
theorem compact_bounds (h : Wins .compact .fin .sequence X)
    (hx : CompactlyCoherentSpace X ∨ RadialMore.Pseudo X) (hp : SetTheory.PFAFor.{u}) :
    CompactBounds X :=
  compactBounds_of_escape h.countable hx (escape hp h)

/-- Compactly coherent k-Menger spaces with a countable relatively
compact cover are σ-compact under PFA. -/
theorem sigma_kOne [CompactlyCoherentSpace X] [SigmaRelative X]
    (h : Wins .compact .fin .sequence X) (hp : SetTheory.PFAFor.{u}) :
    SigmaCompactSpace X :=
  (compact_bounds h (.inl inferInstance) hp).sigma

/-- Pseudoradial k-Menger spaces with a countable relatively compact
cover are σ-compact under PFA. -/
theorem sigma_pseudoradial [RadialMore.Pseudo X] [SigmaRelative X]
    (h : Wins .compact .fin .sequence X) (hp : SetTheory.PFAFor.{u}) :
    SigmaCompactSpace X :=
  (compact_bounds h (.inr inferInstance) hp).sigma

end TopologyByExample.Bisequential
