/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ScottCliqueTests
public import TopologyByExample.Spaces.ScottIncidenceOrder
public import TopologyByExample.Spaces.ScottIncidenceCovers

/-!
# The clique incidence space

A test consists of a finite word and a countable clique of binary sequences.
Although each test sees only countably many branches, no choice of a tail
in each branch keeps all overlaps finite.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open TopologicalSpace

namespace TopologyByExample

/-- The incidence space tested by pairs of finite words and cliques. -/
abbrev ScottCliqueIncidence := ScottIncidence.Point ScottClique.pattern

namespace ScottCliqueIncidence

open ScottClique

/-- The compact open cones complete the incidence basis. -/
theorem prespectralSpace : PrespectralSpace ScottCliqueIncidence :=
  pattern.prespectral

/-- Sobriety follows from sobriety of the clique test space. -/
theorem soberSpace : SoberSpace ScottCliqueIncidence :=
  pattern.sober

/-- The topology is the Scott topology of the specialisation order. -/
theorem scottTopologySpace : ScottTopologySpace ScottCliqueIncidence :=
  pattern.scott

/-- Distinct branches have only finitely many common prefixes. -/
theorem coherentSpace : CoherentSpace ScottCliqueIncidence :=
  pattern.coherent compact_tails compact_tail_inter

/-- Every open neighbourhood of the root contains the dense core. -/
theorem weaklyLindelofSpace : WeaklyLindelofSpace ScottCliqueIncidence :=
  pattern.weaklyLindelof

/-- Raising the threshold on all branches eventually excludes any fixed test. -/
theorem submetacompactSpace : SubmetacompactSpace ScottCliqueIncidence :=
  pattern.submetacompact

/-- The countability of each clique gives point-countable refinements. -/
theorem metaLindelofSpace : MetaLindelofSpace ScottCliqueIncidence :=
  pattern.metaLindelof countable_branches

/-- An infinite clique in a common prefix class precludes point-finite refinements. -/
theorem not_metacompactSpace : ¬MetacompactSpace ScottCliqueIncidence :=
  pattern.not_metacompact infinite_overlap

end ScottCliqueIncidence

end TopologyByExample
