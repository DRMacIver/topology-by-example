/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.NegativeSplit.Chain
public import TopologyByExample.Spaces.NegativeSplit.Convergence
public import TopologyByExample.Spaces.UpperChain.Tagged
public import TopologyByExample.Spaces.IncidenceTags

/-!
# Putting a Scott chain above a well-ordered incidence space

The comparison relation makes the lower part rigid. Compact generation
and pseudoradiality can be carried independently through the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology TopologicalSpace Cardinal

namespace TopologyByExample.ComparisonChain

/-- Choose a well-order of least order type. -/
abbrev order (K : Type) : LinearOrder K := (exists_ord_eq_type_lt K).choose

/-- The lower part with the incidence tags. -/
abbrev Lower (K : Type) := IncidenceTags.Point K (order K)

/-- The space with the Scott chain above the tags. -/
abbrev Space (K : Type) := UpperChain.Point (Lower K)

variable {K : Type} [TopologicalSpace K]

/-- Both layers preserve the separation of distinct points. -/
theorem t0 [T0Space K] : T0Space (Space K) := by
  have : T0Space (Lower K) := IncidenceTags.t0 (o := order K)
  exact UpperChain.t0

/-- Irreducible closed sets retain generic points. -/
theorem quasiSober (h : QuasiSober K) : QuasiSober (Space K) := by
  have : QuasiSober (Lower K) := IncidenceTags.sober (o := order K) h
  exact UpperChain.quasiSober

/-- Both layers preserve compactness of intersections of compact saturated sets. -/
theorem coherent (h : CoherentSpace K) : CoherentSpace (Space K) :=
  UpperChain.coherent_of_lower (IncidenceTags.coherent (o := order K) h)

/-- The lower space is invariant since no point of it is comparable with
every other point, and is rigid by the well-order of the left tags. -/
theorem group [T0Space K] [Nontrivial K] : CompactOpenHomeoGroup (Space K) := by
  have : RigidSpace (Lower K) :=
    @IncidenceTags.rigid K (order K) _ (exists_ord_eq_type_lt K).choose_spec.choose _
  exact UpperChain.compactOpen_of_rigid (IncidenceTags.incomparable (o := order K))

omit [TopologicalSpace K] in
/-- Tags require at most a square and the upper layer is countable. -/
theorem size (h : #K ≤ 2 ^ continuum) : #(Space K) ≤ 2 ^ continuum :=
  UpperChain.cardinal (IncidenceTags.size (o := order K) h)

/-- The original space is open in the closed lower space. -/
theorem not_pseudo (h : ¬RadialMore.Pseudo K) : ¬RadialMore.Pseudo (Space K) :=
  UpperChain.not_pseudo fun g ↦
    h (RadialMore.Pseudo.of_openEmbedding (IncidenceTags.oldEmbedding (o := order K)) g)

/-- Transfinite limits detect both layers and the original topology. -/
theorem pseudo (h : RadialMore.Pseudo K) : RadialMore.Pseudo (Space K) :=
  UpperChain.pseudoradial (IncidenceTags.pseudo (o := order K) h)

/-- Compact Hausdorff tests still detect the topology. -/
theorem generated (h : CompactlyGeneratedSpace K) : CompactlyGeneratedSpace (Space K) :=
  UpperChain.generated_of_lower (IncidenceTags.generated (o := order K) h)

/-- Countable tightness passes through the tags and the countable chain. -/
theorem tight (h : CountablyTightSpace K) : CountablyTightSpace (Space K) :=
  UpperChain.tight_of_lower (IncidenceTags.tight (o := order K) h)

/-- The tags preserve α₁, and the chain preserves α₃. -/
theorem alpha (h : Alpha.Space .one K) : Alpha.Space .three (Space K) :=
  UpperChain.alphaThree (Alpha.two_three (Alpha.one_two (IncidenceTags.alpha (o := order K) h)))

/-- The new points form finitely many discrete layers and the countable chain. -/
theorem dimension (h : CountableDimensionalSpace K) : CountableDimensionalSpace (Space K) :=
  UpperChain.countableDimensional_of_lower (IncidenceTags.dimension (o := order K) h)

end TopologyByExample.ComparisonChain
