/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Cardinals.CoverDegrees
import all TopologyByExample.Theorems.CoverGames

/-!
# Maps and covering degrees

A continuous surjection lifts finite subsets. For the compact version we ask
for compact lifts, which are automatic in the presence of a continuous section.
Closed embeddings allow covers to be extended by the complement of the image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Cardinal hiding univ
open Function Set Topology

namespace TopologyByExample.Cardinals

open CoverGames

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y] {f : X → Y} {k : Kind}

private theorem map_target (hf : Continuous f) {s : Set X} (hs : k.target s) :
    k.target (f '' s) := by
  cases k with
  | point =>
    obtain ⟨x, rfl⟩ := (show ∃ x, s = {x} from hs)
    exact ⟨_, image_singleton⟩
  | omega => exact (show s.Finite from hs).image f
  | compact => exact (show IsCompact s from hs).image hf

private theorem degree_map (hf : Continuous f)
    (h : ∀ t : Set Y, k.target t → ∃ s : Set X, k.target s ∧ t ⊆ f '' s) :
    coverDegree k Y ≤ coverDegree k X := by
  have hκ := aleph0_le_coverDegree k X
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  have hcov : Covers k (Set.preimage f '' U) := by
    intro s hs
    obtain ⟨u, hm, hv⟩ := hu _ (map_target hf hs)
    exact ⟨_, mem_image_of_mem _ hm, image_subset_iff.mp hv⟩
  obtain ⟨V, hv, hm, hV⟩ := (coverDegree_le_iff hκ).mp le_rfl _ (by
    rintro _ ⟨u, hh, rfl⟩
    exact (ho _ hh).preimage hf) hcov
  obtain ⟨W, hw, he, rfl⟩ := lift_subfamily hv
  refine ⟨W, hw, he.trans hm, fun t ht ↦ ?_⟩
  obtain ⟨s, hs, hts⟩ := h t ht
  obtain ⟨_, ⟨u, hwu, rfl⟩, he⟩ := hV s hs
  exact ⟨u, hwu, hts.trans (image_subset_iff.mpr he)⟩

/-- The ω-Lindelöf degree cannot increase under a continuous surjection. -/
theorem omegaLindelofDegree_le_of_continuous_surjective (hf : Continuous f)
    (hs : Surjective f) : omegaLindelofDegree Y ≤ omegaLindelofDegree X := by
  obtain ⟨g, hg⟩ := hs.hasRightInverse
  exact degree_map hf (k := .omega) fun t ht ↦
    ⟨_, (show t.Finite from ht).image g, fun y hy ↦ ⟨_, mem_image_of_mem g hy, hg y⟩⟩

/-- Compact lifts suffice for the k-Lindelöf degree. -/
theorem kLindelofDegree_le_of_compactCovering (hf : Continuous f)
    (h : ∀ t : Set Y, IsCompact t → ∃ s : Set X, IsCompact s ∧ t ⊆ f '' s) :
    kLindelofDegree Y ≤ kLindelofDegree X :=
  degree_map (k := .compact) hf h

/-- A continuous section lifts each set used in the covering test. -/
theorem coverDegree_le_of_section {g : Y → X} (hf : Continuous f) (hg : Continuous g)
    (h : RightInverse g f) : coverDegree k Y ≤ coverDegree k X :=
  degree_map hf fun _ ht ↦
    ⟨_, map_target hg ht, fun y hy ↦ ⟨_, mem_image_of_mem g hy, h y⟩⟩

/-- The k-Lindelöf degree cannot increase on a retract. -/
theorem kLindelofDegree_le_of_section {g : Y → X} (hf : Continuous f) (hg : Continuous g)
    (h : RightInverse g f) : kLindelofDegree Y ≤ kLindelofDegree X :=
  coverDegree_le_of_section (k := .compact) hf hg h

private theorem degree_closed (hf : IsClosedEmbedding f)
    (hp : ∀ t : Set Y, k.target t → k.target (f ⁻¹' t)) :
    coverDegree k X ≤ coverDegree k Y := by
  have hκ := aleph0_le_coverDegree k Y
  refine (coverDegree_le_iff hκ).mpr fun U ho hu ↦ ?_
  let E (u : Set X) := (f '' uᶜ)ᶜ
  have hcov : Covers k (E '' U) := by
    intro t ht
    obtain ⟨u, hm, hs⟩ := hu _ (hp t ht)
    refine ⟨_, mem_image_of_mem E hm, ?_⟩
    rintro _ hy ⟨x, hx, rfl⟩
    exact hx (hs hy)
  obtain ⟨V, hv, hm, hV⟩ := (coverDegree_le_iff hκ).mp le_rfl _ (by
    rintro _ ⟨u, hh, rfl⟩
    exact (hf.isClosedMap _ (ho u hh).isClosed_compl).isOpen_compl) hcov
  obtain ⟨W, hw, he, rfl⟩ := lift_subfamily hv
  refine ⟨W, hw, he.trans hm, fun s hs ↦ ?_⟩
  obtain ⟨_, ⟨u, hum, rfl⟩, hv⟩ := hV _ (map_target hf.continuous hs)
  exact ⟨u, hum, fun _ hx ↦ Classical.byContradiction fun hh ↦
    hv (mem_image_of_mem f hx) (mem_image_of_mem f hh)⟩

/-- Extend an ω-cover of a closed subspace by adding its complement to each member. -/
theorem omegaLindelofDegree_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) :
    omegaLindelofDegree X ≤ omegaLindelofDegree Y :=
  degree_closed (k := .omega) hf fun t ht ↦ (show t.Finite from ht).preimage hf.injective.injOn

/-- Extend a k-cover of a closed subspace by adding its complement to each member. -/
theorem kLindelofDegree_le_of_isClosedEmbedding (hf : IsClosedEmbedding f) :
    kLindelofDegree X ≤ kLindelofDegree Y :=
  degree_closed (k := .compact) hf fun _ ht ↦ hf.isCompact_preimage ht

/-- Both covering degrees are topological invariants. -/
theorem coverDegree_homeomorph (e : X ≃ₜ Y) : coverDegree k X = coverDegree k Y :=
  le_antisymm (coverDegree_le_of_section e.symm.continuous e.continuous e.symm_apply_apply)
    (coverDegree_le_of_section e.continuous e.symm.continuous e.apply_symm_apply)

/-- Homeomorphism invariance of the ω-Lindelöf degree. -/
theorem omegaLindelofDegree_homeomorph (e : X ≃ₜ Y) :
    omegaLindelofDegree X = omegaLindelofDegree Y := coverDegree_homeomorph (k := .omega) e

/-- Homeomorphism invariance of the k-Lindelöf degree. -/
theorem kLindelofDegree_homeomorph (e : X ≃ₜ Y) :
    kLindelofDegree X = kLindelofDegree Y := coverDegree_homeomorph (k := .compact) e

end TopologyByExample.Cardinals
