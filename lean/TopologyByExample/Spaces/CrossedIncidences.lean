/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CrossedExtensionCovers
public import TopologyByExample.Spaces.ScottCliqueIncidence
public import TopologyByExample.Spaces.ScottIncidence

/-!
# Crossed extensions of incidence spaces

For each point of an incidence space, all sufficiently late refinements have
finite order there. Thus the finitely many relevant roots of any column can
be handled simultaneously.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public section

namespace TopologyByExample

/-- Crossed extensions of incidence spaces are submetacompact. -/
theorem ScottIncidence.Pattern.submetacompact_crossed {I T : Type} [TopologicalSpace T]
    (P : ScottIncidence.Pattern I T) :
    SubmetacompactSpace (CrossedExtension (ScottIncidence.Point P)) :=
  CrossedExtension.submetacompact P.eventually_finite

/-- Crossed extension of the space tested by finite binary words. -/
theorem ScottIncidence.submetacompact_crossed :
    SubmetacompactSpace (CrossedExtension ScottIncidence.Space) :=
  ScottIncidence.prefixes.submetacompact_crossed

/-- Crossed extension of the space tested by countable cliques. -/
theorem ScottCliqueIncidence.submetacompact_crossed :
    SubmetacompactSpace (CrossedExtension ScottCliqueIncidence) :=
  ScottClique.pattern.submetacompact_crossed

end TopologyByExample
