/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.ColourGraph.Seed
public import TopologyByExample.Theorems.ColourGraph.Labels
public import TopologyByExample.Theorems.ColourGraph.Baire

/-!
# A Baire Hausdorff P-space with dense colours

The scheduled cuts give a clopen refinement for every countable
labelling of a nowhere dense set. The reserved original coordinates
keep each colour dense throughout the construction.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology

namespace TopologyByExample.ColourGraph

/-- The point set of countable supports with the final topology. -/
def Base := Seed

/-- The colour used as the second coordinate of the graph. -/
def paint : Base → unitInterval := colour

/-- Every colour is realized, so there are infinitely many points. -/
theorem seed_infinite : Infinite Seed := by
  have hs : Surjective colour := by
    intro t
    obtain ⟨x,hx,-⟩ := independent countable_empty countable_empty
      (fun _ ↦ false) (fun _ ↦ false) t
    exact ⟨x,hx⟩
  have : Infinite unitInterval := Cardinal.infinite_iff.mpr (by
    rw [Cardinal.mk_unitInterval]
    exact Cardinal.aleph0_le_continuum)
  exact Infinite.of_surjective colour hs

/-- All prescribed clopen cuts, scheduled cofinally often. -/
def construction : Plan Marker Stage Seed :=
  build initial raw (@ClopenRefinement.schedule Seed seed_infinite)

/-- The initial and reserved tests realize all countable prescriptions
with an arbitrarily prescribed colour. -/
theorem construction_independent : construction.Independent colour :=
  fun _ _ hf hg ↦ independent hf hg

instance : TopologicalSpace Base := construction.topology univ

instance : Infinite Base := seed_infinite

instance : T2Space Base :=
  stage_t2 initial construction.bit univ initial_injective

instance : PSpace Base := stage_pSpace initial construction.bit univ

instance : BaireSpace Base := construction_independent.baire isLowerSet_univ

/-- Every nonempty open set in the base realizes every colour. -/
theorem full_colours {U : Set Base} (ho : IsOpen U) (hu : U.Nonempty)
    (t : unitInterval) : ∃ x ∈ U, paint x = t :=
  construction_independent.colours isLowerSet_univ ho hu t

/-- Any nowhere dense set has a clopen neighbourhood in any prescribed
open neighbourhood in the base. -/
theorem base_clopen : ClopenOnNowhereDense Base := by
  have := seed_infinite
  have := ClopenRefinement.infinite_index Seed
  exact clopen_schedule initial raw (ClopenRefinement.bounded_index Seed)
    (ClopenRefinement.repeats_schedule Seed)

/-- Every countable labelling of a nowhere dense set on the base can be
refined by pairwise disjoint clopen sets with clopen union. -/
theorem base_labels {ι : Type*} [Countable ι] (E U : ι → Set Base)
    (hn : IsNowhereDense (⋃ i, E i)) (hd : Pairwise fun i j ↦ Disjoint (E i) (E j))
    (ho : ∀ i, IsOpen (U i)) (hs : ∀ i, E i ⊆ U i) :
    ∃ C : ι → Set Base, (∀ i, IsClopen (C i)) ∧ (∀ i, E i ⊆ C i) ∧
      (∀ i, C i ⊆ U i) ∧ (Pairwise fun i j ↦ Disjoint (C i) (C j)) ∧
      IsClopen (⋃ i, C i) :=
  base_clopen.labels E U hn hd ho hs

end TopologyByExample.ColourGraph
