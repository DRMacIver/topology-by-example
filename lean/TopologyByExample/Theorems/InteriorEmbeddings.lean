/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
public import Mathlib.Analysis.Complex.Basic
public import TopologyByExample.Theorems.PolishSpacesProperties
import TopologyByExample.Theorems.PolishSpacesBrouwerDim

/-!
# Embedding compacta in a set with nonempty interior

A compact subspace of a real normed space can be placed inside
any set with nonempty interior. In particular, the presence of
interior in a plane set precludes covering dimension at most one.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Set Function Metric Topology OpenPartialHomeomorph

namespace TopologyByExample

/-- A compactum which embeds into a normed space occurs as a closed
subspace of every subset of that space with nonempty interior. -/
theorem exists_closedEmbedding_of_nonempty_interior
    {X E : Type*} [TopologicalSpace X] [CompactSpace X] [NormedAddCommGroup E]
    [NormedSpace ℝ E] {S : Set E} (hs : (interior S).Nonempty)
    {f : X → E} (hf : Continuous f) (hi : Injective f) :
    ∃ g : X → S, IsClosedEmbedding g := by
  obtain ⟨x, hx⟩ := hs
  obtain ⟨r, hr, hb⟩ := Metric.mem_nhds_iff.mp (mem_interior_iff_mem_nhds.mp hx)
  have hmem (z : E) : z ∈ (univBall x r).source := by rw [univBall_source]; trivial
  have hg (z : E) : univBall x r z ∈ S := by
    apply hb
    rw [← univBall_target x hr]
    exact (univBall x r).map_source (hmem z)
  refine ⟨fun z ↦ ⟨univBall x r (f z), hg _⟩,
    (((continuous_univBall x r).comp hf).subtype_mk _).isClosedEmbedding ?_⟩
  intro a b he
  exact hi ((univBall x r).injOn (hmem _) (hmem _) (congrArg Subtype.val he))

/-- A plane set with nonempty interior contains a closed square. -/
theorem exists_closedEmbedding_square_of_nonempty_interior {K : Set ℂ}
    (hk : (interior K).Nonempty) :
    ∃ g : unitInterval × unitInterval → K, IsClosedEmbedding g := by
  let f : unitInterval × unitInterval → ℝ × ℝ := fun x ↦ (x.1, x.2)
  have hf : Continuous f := (continuous_subtypeVal.comp continuous_fst).prodMk
    (continuous_subtypeVal.comp continuous_snd)
  have hi : Injective f := fun _ _ h ↦
    Prod.ext (Subtype.ext (congrArg Prod.fst h)) (Subtype.ext (congrArg Prod.snd h))
  exact exists_closedEmbedding_of_nonempty_interior hk
    (Complex.equivRealProdCLM.symm.continuous.comp hf)
    (Complex.equivRealProdCLM.symm.injective.comp hi)

/-- A plane set with nonempty interior does not have covering
dimension at most one. Compactness of the set is unnecessary. -/
theorem not_dimAtMostOneSpace_of_nonempty_interior {K : Set ℂ}
    (hk : (interior K).Nonempty) : ¬DimAtMostOneSpace K := by
  intro h
  obtain ⟨_, he⟩ := exists_closedEmbedding_square_of_nonempty_interior hk
  exact PolishSpaces.not_dimAtMostOneSpace_unitInterval_sq
    (PolishSpaces.dimAtMostOneSpace_of_isClosedEmbedding he)

end TopologyByExample
