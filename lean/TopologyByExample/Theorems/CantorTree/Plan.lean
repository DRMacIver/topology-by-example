/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompleteBiconnectedPart03

/-!
# Carrier hypotheses for a complete metric biconnected space

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section
open Set Topology
namespace TopologyByExample.MetricZFC
open MillerPlane Conj5Carrier

/-- The carrier data used by the metric amalgam. -/
structure Plan where
  /-- Countable dense transversal. -/
  D : Core
  /-- The carrier in the continuum. -/
  points : Set carrier
  /-- The carrier contains its core. -/
  sub : D.points ⊆ points
  /-- Every nonconstant colouring after a finite deletion fails on a Cantor piece. -/
  witness : ∀ c : Coloring D.points, ∃ C : CantorPiece D.points,
    C.points ⊆ points ∧ Disjoint C.points c.deleted ∧ ColorWitness c C.points
  /-- Every two nontrivial connected subsets meet in the core. -/
  meet : ∀ S T : Set points, IsPreconnected S → IsPreconnected T →
    ¬S.Subsingleton → ¬T.Subsingleton →
    (S ∩ T ∩ ((Subtype.val : points → carrier) ⁻¹' D.points)).Nonempty

end TopologyByExample.MetricZFC
