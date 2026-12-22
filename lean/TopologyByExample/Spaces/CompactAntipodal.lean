/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.AntipodalSequences
public import TopologyByExample.Spaces.EnvelopeCompact
public import TopologyByExample.Spaces.EnvelopePaths
public import TopologyByExample.Theorems.PathPieces

/-!
# A compact aspherical space with torsion in the fundamental group

The antipodal quotient of the punctured sequence space remains a path
component of its compact extension. The other component contracts to a point.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.CompactAntipodal

open TopologicalSpace

/-- The ultrafilter extension of the antipodal quotient. -/
abbrev Space := Envelope AntipodalSequences.Space

/-- The new tip belongs to the space. -/
theorem nonempty : Nonempty Space := ⟨.tip⟩

attribute [local instance] AntipodalSequences.hausdorff AntipodalSequences.second_countable
  AntipodalSequences.aspherical

/-- The ultrafilter extension is compact. -/
theorem compact : CompactSpace Space := Envelope.compact

/-- Both path components have trivial homotopy groups in degrees at least two. -/
theorem aspherical : AsphericalSpace Space := by
  let : ContractibleSpace ((Set.range Envelope.old)ᶜ : Set Space) :=
    Envelope.contractible (X := AntipodalSequences.Space)
  exact PathPieces.aspherical Envelope.old_embedding.isEmbedding
    (fun _ _ ↦ Envelope.path_mem)

/-- A nontrivial loop of order two in the old component keeps its order. -/
theorem not_torsionFreeFundamentalGroup : ¬TorsionFreeFundamentalGroupSpace Space := by
  intro h
  exact AntipodalSequences.not_torsionFreeFundamentalGroup
    (PathPieces.torsionFree Envelope.old_embedding.isEmbedding (fun _ _ ↦ Envelope.path_mem))

end TopologyByExample.CompactAntipodal
