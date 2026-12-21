/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PairCone
public import TopologyByExample.Spaces.ThreePointPairs
public import TopologyByExample.Theorems.PiBases
import all TopologyByExample.Spaces.PairCone
import Mathlib.Topology.Baire.LocallyCompactRegular
import Mathlib.Topology.MetricSpace.ProperSpace

/-!
# Baire spaces and countable π-bases from the open configuration spaces

The anchored pairs and the cone contain dense open copies of the unordered
and ordered pair spaces, respectively. In the three-point extension, any
nonempty open set disjoint from the original copy contains an isolated
point. These points can be included in a countable π-base and belong to
every dense set.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample

section

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
  [BaireSpace X] [SecondCountableTopology X] {j : X → Y}

private theorem of_open_copy (hj : IsOpenEmbedding j) {D : Set Y} (hc : D.Countable)
    (h : ∀ U : Set Y, IsOpen U → U.Nonempty →
      (j ⁻¹' U).Nonempty ∨ ∃ y ∈ D, y ∈ U ∧ IsOpen {y}) :
    BaireSpace Y ∧ CountablePiWeight Y := by
  constructor
  · refine ⟨fun V ho hd ↦ dense_iff_inter_open.mpr fun U hU hn ↦ ?_⟩
    rcases h U hU hn with hne | ⟨y, _, hy, hyo⟩
    · have hV := BaireSpace.baire_property (fun n ↦ j ⁻¹' V n)
        (fun n ↦ (ho n).preimage hj.continuous) (fun n ↦ (hd n).preimage hj.isOpenMap)
      rw [← preimage_iInter] at hV
      obtain ⟨x, hx, hxU⟩ := hV.exists_mem_open (hU.preimage hj.continuous) hne
      exact ⟨j x, hxU, hx⟩
    · exact ⟨y, hy, mem_iInter.mpr fun n ↦ (hd n).mem_of_isOpen_singleton hyo⟩
  · obtain ⟨B, ⟨hb, hr⟩, hcount⟩ := (CountablePiWeight.of_second (X := X)).out
    have hp : {y ∈ D | IsOpen ({y} : Set Y)}.Countable := hc.mono fun _ hy ↦ hy.1
    refine ⟨_, ⟨?_, ?_⟩,
      (hcount.image (Set.image j)).union (hp.image (fun y ↦ ({y} : Set Y)))⟩
    · rintro _ (⟨b, hbb, rfl⟩ | ⟨y, ⟨_, hy⟩, rfl⟩)
      · exact ⟨hj.isOpenMap _ (hb _ hbb).1, (hb _ hbb).2.image j⟩
      · exact ⟨hy, singleton_nonempty y⟩
    · intro U hU hn
      rcases h U hU hn with hne | ⟨y, hyD, hy, hyo⟩
      · obtain ⟨b, hbb, hbU⟩ := hr _ (hU.preimage hj.continuous) hne
        exact ⟨_, .inl (mem_image_of_mem _ hbb), image_subset_iff.mpr hbU⟩
      · exact ⟨_, .inr ⟨y, ⟨hyD, hyo⟩, rfl⟩, singleton_subset_iff.mpr hy⟩

private theorem of_dense_copy (hj : IsOpenEmbedding j) (h : ∀ y, ∃ x, j x ⤳ y) :
    BaireSpace Y ∧ CountablePiWeight Y := by
  refine of_open_copy hj countable_empty ?_
  rintro U hU ⟨y, hy⟩
  obtain ⟨x, hx⟩ := h y
  exact .inl ⟨x, hx.mem_open hU hy⟩

end

attribute [local instance] HilbertPairs.hausdorff HilbertPairs.locallyCompact
  HilbertPairs.secondCountable

namespace AnchoredPairs

private theorem from_pairs : BaireSpace Space ∧ CountablePiWeight Space :=
  of_dense_copy (Anchor.old_embedding anchor) fun y ↦ ⟨_, Anchor.specializes anchor y⟩

/-- The original unordered pairs form a dense open Baire subspace. -/
theorem baire : BaireSpace Space := from_pairs.1

/-- A countable base on the original copy refines every nonempty open set. -/
theorem countablePiWeight : CountablePiWeight Space := from_pairs.2

end AnchoredPairs

namespace PairCone

open HilbertPairs

/-- Local sections supply preimages even at the added points. -/
theorem forget_surjective : Function.Surjective forget := by
  intro x
  obtain ⟨U, _, hx, s, hs⟩ := Anchor.push_sections ⟨project, quotient_covering.continuous⟩
    point project_countable project_closed (project_sections point) x
  exact ⟨s ⟨x, hx⟩, hs ⟨x, hx⟩⟩

private theorem from_ordered : BaireSpace Space ∧ CountablePiWeight Space := by
  have ho : IsOpen {p : Cube × Cube | p.1 ≠ p.2} := isOpen_ne_fun continuous_fst continuous_snd
  have : LocallyCompactSpace Total := ho.locallyCompactSpace
  have : SecondCountableTopology Total :=
    secondCountableTopology_induced Total (Cube × Cube) Subtype.val
  have hb := PatchCone.bridge_embedding forget
  refine of_dense_copy (hb.comp (Anchor.old_embedding point)) fun y ↦ ?_
  have hit : ∃ e, PatchCone.bridge forget e ⤳ y := by
    rcases y with _ | (x | e)
    · exact ⟨_, PatchCone.bridge_apex forget (Anchor.old point point)⟩
    · obtain ⟨z, rfl⟩ := forget_surjective x
      exact ⟨_, PatchCone.bridge_base forget z⟩
    · exact ⟨e, specializes_rfl⟩
  obtain ⟨e, he⟩ := hit
  exact ⟨_, ((Anchor.specializes point e).map hb.continuous).trans he⟩

/-- The bridge contains a dense open copy of the ordered pairs. -/
theorem baire : BaireSpace Space := from_ordered.1

/-- A base for the ordered pairs gives a π-base for the cone. -/
theorem countablePiWeight : CountablePiWeight Space := from_ordered.2

end PairCone

namespace ThreePointPairs

private theorem from_finite_remainder : BaireSpace Space ∧ CountablePiWeight Space := by
  have ht := finite_range (ThreeTips.tip height)
  refine of_open_copy (ThreeTips.old_embedding height) ht.countable fun U hU hn ↦ ?_
  by_cases h : (ThreeTips.old height ⁻¹' U).Nonempty
  · exact .inl h
  have hs : U ⊆ range (ThreeTips.tip height) := by
    rintro (x | b) hx
    · exact (h ⟨x, hx⟩).elim
    · exact ⟨b, rfl⟩
  obtain ⟨x, hx, ho⟩ := exists_isOpen_singleton_of_isOpen_finite (ht.subset hs) hn hU
  exact .inr ⟨x, hs hx, hx, ho⟩

/-- A nonempty open set missing the old copy contains an isolated point. -/
theorem baire : BaireSpace Space := from_finite_remainder.1

/-- At most three singletons need be added to the base of the old copy. -/
theorem countablePiWeight : CountablePiWeight Space := from_finite_remainder.2

end ThreePointPairs

end TopologyByExample
