/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.MichaelScaleSeparation
public import TopologyByExample.Theorems.Collectionwise

/-!
# The one-coordinate members

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace

namespace TopologyByExample.MichaelScale

open MichaelModification

namespace Scale

variable (s : Scale) (I : Type) [Nonempty I] [Subsingleton I]

/-- A single-coordinate power is homeomorphic to the original modification. -/
def one : s.Power I ≃ₜ s.Space := by
  letI : Unique I := uniqueOfSubsingleton (Classical.arbitrary I)
  exact Homeomorph.funUnique I s.Space

theorem monotonically_normal : MonotonicallyNormalSpace (s.Power I) := by
  have : MonotonicallyNormalSpace (ℕ → Bool) := monotoneNormal_of_metrizable
  have : MonotonicallyNormalSpace s.Space := monotonicallyNormal
  exact monotoneNormal_of_embedding (s.one I).isEmbedding

theorem hereditarily_paracompact : HereditarilyParacompactSpace (s.Power I) := by
  have : HereditarilyParacompactSpace (ℕ → Bool) :=
    CompactHausdorff.metrizable_hereditarilyParacompact
  have h : HereditarilyParacompactSpace s.Space := hereditarilyParacompact
  refine ⟨fun A ↦ ?_⟩
  have he := (s.one I).isEmbedding.comp (IsEmbedding.subtypeVal (p := (· ∈ A)))
  exact (Homeomorph.paracompactSpace_iff he.toHomeomorph).mpr (h.out _)

end Scale

end TopologyByExample.MichaelScale
