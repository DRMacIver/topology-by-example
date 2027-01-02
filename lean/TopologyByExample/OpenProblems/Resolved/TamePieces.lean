/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.FrontierMined.MonographQuestions
public import TopologyByExample.OpenProblems.FrontierMined.RankedTriples02
import TopologyByExample.Spaces.TamePieces.TwoCopies

/-!
# Spaces whose homeomorphisms are piecewise translations

The punctured Cantor group with a coarse topology and the sum of two copies of it answer three
questions. The spaces are studied in `Spaces.TamePieces`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the
direction of Deklan Webster.

Reorganised as a thin adapter to the library by Claude (Anthropic's AI model) working under the
direction of David R. MacIver.
-/

namespace TopologyByExample.OpenProblems.Resolved.TamePieces

open TopologyByExample.TamePieces

/-- **TBE-OP-11649.** There is a strongly locally homogeneous T₀ space with periodic
homeomorphisms that is not Hausdorff. -/
public theorem op11649 : FrontierMined.HomeomorphismObstructionRowMUA11649 :=
  ⟨W, inferInstance, inferInstance, inferInstance, inferInstance, not_t2⟩

/-- **TBE-OP-11410.** There is a strongly locally homogeneous space with periodic homeomorphisms
that is not completely regular. -/
public theorem op11410 : FrontierMined.RankedTriple0650 :=
  ⟨W, inferInstance, fun _ ↦ not_t2 inferInstance, inferInstance, inferInstance⟩

/-- **TBE-OP-11654.** There is a homogeneous and strongly locally homogeneous T₀ space with
periodic homeomorphisms that is not doubly transitive. -/
public theorem op11654 : FrontierMined.HomeomorphismObstructionRowMUA11654 :=
  ⟨S, inferInstance, inferInstance, inferInstance, inferInstance, not_two_S, inferInstance⟩

end TopologyByExample.OpenProblems.Resolved.TamePieces
