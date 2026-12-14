/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard03
public import TopologyByExample.OpenProblems.FrontierMined.Curated100Shard04
public import TopologyByExample.Theorems.PSpacesCompactness
public import TopologyByExample.Theorems.AlexandrovSpaces
public import TopologyByExample.Theorems.Compactness
public import TopologyByExample.Theorems.CompactnessVariants
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Countable P-spaces are Alexandrov-discrete

In a countable P-space every intersection of open sets is a countable intersection, hence open:
the space is Alexandrov-discrete. Every point then has a smallest open neighbourhood, which is
compact and path connected. So a countable P-space is first countable (hence Fréchet–Urysohn,
sequential and second countable), locally compact (hence core compact and, being σ-compact,
weakly locally compact), and locally path connected (hence locally connected). This answers the
following questions of the catalogue negatively, with no set-theoretic hypothesis: TBE-OP-7959
(not Fréchet–Urysohn), 8053 (not second countable), 8135 (not σ-compact and weakly locally
compact), 8200 (not locally compact), 8279 (not sequential), 8302 (not locally connected), 8356
(not locally path connected) and 8537 (not core compact).

This file was written by Claude Opus 5.5 (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.OpenProblems.Solutions.CuratedRefutations.CountablePSpaces

open FrontierMined

/-- TBE-OP-7959. A countable P-space is Fréchet–Urysohn. -/
theorem disproved7959 : ¬ Curated100Frontier7959 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8053. A countable P-space is second countable. -/
theorem disproved8053 : ¬ Curated100Frontier8053 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8135. A countable P-space is σ-compact and weakly locally compact. -/
theorem disproved8135 : ¬ Curated100Frontier8135 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h ⟨sigmaCompactSpace_of_countable, weaklyLocallyCompactSpace_of_locallyCompactSpace⟩

/-- TBE-OP-8200. A countable P-space is locally compact. -/
theorem disproved8200 : ¬ Curated100Frontier8200 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8279. A countable P-space is sequential. -/
theorem disproved8279 : ¬ Curated100Frontier8279 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8302. A countable P-space is locally connected. -/
theorem disproved8302 : ¬ Curated100Frontier8302 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8356. A countable P-space is locally path connected. -/
theorem disproved8356 : ¬ Curated100Frontier8356 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h inferInstance

/-- TBE-OP-8537. A countable P-space is core compact. -/
theorem disproved8537 : ¬ Curated100Frontier8537 := by
  rintro ⟨X, _, _, _, h⟩
  have := PSpace.alexandrovDiscrete_of_countable (X := X)
  exact h coreCompactSpace_of_locallyCompactSpace

end TopologyByExample.OpenProblems.Solutions.CuratedRefutations.CountablePSpaces
