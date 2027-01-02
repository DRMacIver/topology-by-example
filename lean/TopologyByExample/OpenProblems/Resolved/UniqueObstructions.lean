/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.HomeomorphismObstructions
import TopologyByExample.Spaces.SharpGraphs.AdditiveGraphs
import TopologyByExample.Spaces.SharpGraphs.QuadraticGraphs
import TopologyByExample.Theorems.HomeomorphismGroupCore

/-!
# Periodic metrizable spaces with prescribed homeomorphism actions

The uniquely homogeneous graphs over the fields with two and three elements have periodic
homeomorphism groups and realise several combinations of properties of the homeomorphism group.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster. Reorganised as an adapter to the library by Claude (Anthropic's AI model) working
under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs

open SharpGraphs HomeoGroups FrontierMined

theorem op11507 : HomeomorphismObstructionRowMUA11507 :=
  ⟨QuadraticGraph F₂ Unit Unit Empty, inferInstance, inferInstance,
    QuadraticGraph.not_countableHomeo F₂ Unit Unit Empty,
    QuadraticGraph.torsion Unit Unit Empty F₂.exists_natCast_eq_zero,
    uniquelyHomogeneous_homogeneous,
    QuadraticGraph.not_admitsTopologicalGroup F₂ Unit Unit Empty, inferInstance⟩

theorem op11510 : HomeomorphismObstructionRowMUA11510 :=
  have := AdditiveGraph.uniquelyHomogeneous ℕ PUnit (r := false) (.inr F₂.eq_one)
  have := uniquelyHomogeneous_homogeneous (X := AdditiveGraph F₂ ℕ PUnit false)
  ⟨AdditiveGraph F₂ ℕ PUnit false, inferInstance, inferInstance,
    AdditiveGraph.not_countableHomeo F₂ ℕ PUnit false,
    AdditiveGraph.torsion ℕ PUnit (.inr F₂.eq_one) F₂.exists_natCast_eq_zero,
    homogeneous_openOrbits,
    cdh_of_not_separable (AdditiveGraph.not_separableSpace F₂ ℕ PUnit false), inferInstance⟩

theorem op11512 : HomeomorphismObstructionRowMUA11512 :=
  have := uniquelyHomogeneous_homogeneous (X := QuadraticGraph F₂ Unit ℕ Empty)
  ⟨QuadraticGraph F₂ Unit ℕ Empty, inferInstance, inferInstance,
    QuadraticGraph.torsion Unit ℕ Empty F₂.exists_natCast_eq_zero,
    QuadraticGraph.not_compactOpen F₂ Unit ℕ Empty, homogeneous_openOrbits, inferInstance⟩

theorem op11513 : HomeomorphismObstructionRowMUA11513 :=
  ⟨QuadraticGraph F₂ Unit ℕ Empty, inferInstance, inferInstance,
    QuadraticGraph.torsion Unit ℕ Empty F₂.exists_natCast_eq_zero,
    QuadraticGraph.not_compactOpen F₂ Unit ℕ Empty,
    QuadraticGraph.preconnectedSpace F₂ Unit ℕ Empty, inferInstance⟩

theorem op11566 : HomeomorphismObstructionRowMUA11566 :=
  ⟨AdditiveGraph F₃ ℕ PUnit true, inferInstance, inferInstance,
    AdditiveGraph.not_abelian ℕ PUnit rfl F₃.two_ne_zero,
    AdditiveGraph.torsion ℕ PUnit (.inl rfl) F₃.exists_natCast_eq_zero,
    AdditiveGraph.compactOpen ℕ PUnit (.inl rfl),
    AdditiveGraph.uniquelyHomogeneous ℕ PUnit (.inl rfl),
    cdh_of_not_separable (AdditiveGraph.not_separableSpace F₃ ℕ PUnit true), inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.UniquelyHomogeneousGraphs
