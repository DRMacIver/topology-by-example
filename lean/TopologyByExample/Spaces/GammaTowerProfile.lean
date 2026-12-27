/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.GammaTowerClopens
public import TopologyByExample.Spaces.GammaTowerGroup
public import TopologyByExample.Spaces.GammaTowerPseudo
public import TopologyByExample.Spaces.CompactTraceExamples

/-!
# The ordinary ordinal profile of a chain space

Every chain uses the usual countable ordinals as remainder. Its
covering properties therefore follow from the ordinary case of
the ordinal trace criteria.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.GammaTowers.Chain

open Set Filter Topology TopologicalSpace Cardinal CompactTraces


variable (C : Chain)

theorem normal : NormalSpace C.Space := C.marked.normal

theorem countably_paracompact : CountablyParacompactSpace C.Space :=
  C.marked.countably_paracompact

theorem countable_extent :
    ∀ S : Set C.Space, ¬ S.Countable → ∃ p, AccPt p (𝓟 S) :=
  C.system.extent_iff.mpr usual_catches

theorem not_gdelta : ¬GDeltaSpace C.Space :=
  C.system.not_gdelta (large_usual rfl)

theorem not_diagonal : ¬IsGδ (diagonal C.Space) :=
  fun he ↦ C.system.large_unlabelled (large_usual rfl) (C.system.diagonal_iff.mp he)

theorem cardinality : #C.Space = ℵ₁ := C.system.cardinality

theorem weight : ∃ B : Set (Set C.Space), IsTopologicalBasis B ∧ #B ≤ ℵ₁ :=
  C.system.weight

theorem nonempty : Nonempty C.Space := ⟨C.marked.added 0⟩

theorem ordinal_profile :
    T2Space C.Space ∧ FirstCountableTopology C.Space ∧ LocallyCompactSpace C.Space ∧
      SeparableSpace C.Space ∧ ScatteredSpace C.Space ∧ LocallyCountableSpace C.Space ∧
      PrespectralSpace C.Space ∧ ZeroDimensionalSpace C.Space :=
  C.system.profile

end TopologyByExample.GammaTowers.Chain
