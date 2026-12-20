/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ProjectionGroupConnected
public import TopologyByExample.Theorems.ProjectionGroupOrbits
import all TopologyByExample.Theorems.ProjectionGroupConnected
import all TopologyByExample.Theorems.ProjectionGroups
import Mathlib.Tactic.TypeStar

/-!
# Group properties when either summand is connected

A compact-open test at a single point of a connected summand ensures that
the summand is invariant. Thus group operations near the identity reduce
to the two factors. We collect the symmetric forms of the five transfers.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.IndependentProjection

open HomeoGroups

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

section CompactOpen

attribute [local instance] compactOpenHomeoTopology

variable [PreconnectedSpace X] {I : Type*} {l : Filter I}

/-- Close enough to the identity, maps preserve both summands. -/
theorem eventually_preserves_of_connected {f : I → ((X ⊕ Y) ≃ₜ (X ⊕ Y))}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    ∀ᶠ i in l, ∀ z, f i z ∈ range Sum.inl ↔ z ∈ range Sum.inl := by
  rcases isEmpty_or_nonempty X with hx | hx
  · have he : range (Sum.inl : X → X ⊕ Y) = ∅ := by simp [hx]
    exact Eventually.of_forall fun _ ↦ by simp [he]
  obtain ⟨x⟩ := hx
  filter_upwards [tendsto_iff.mp hf {Sum.inl x} isCompact_singleton _
    isClopen_range_inl.isOpen (mapsTo_singleton.mpr (mem_range_self x))] with i hi
  exact preserves_of_inter isClopen_range_inl (left_preconnected X Y) (f i)
    (mem_range_self x) (hi (mem_singleton _))

private theorem factors_of_connected {f : I → ((X ⊕ Y) ≃ₜ (X ⊕ Y))}
    (hf : Tendsto f l (𝓝 (Homeomorph.refl (X ⊕ Y)))) :
    ∃ (p : I → (X ≃ₜ X)) (q : I → (Y ≃ₜ Y)),
      Tendsto p l (𝓝 (Homeomorph.refl X)) ∧ Tendsto q l (𝓝 (Homeomorph.refl Y)) ∧
      ∀ᶠ i in l, (p i).sumCongr (q i) = f i := by
  choose p q e using fun i ↦ sumCongr_on_same_side (f i)
  have he := eventually_preserves_of_connected hf
  refine ⟨p, q, tendsto_iff.mpr ?_, tendsto_iff.mpr ?_, ?_⟩
  · intro K hK U hU hKU
    filter_upwards [he, tendsto_iff.mp hf _ (hK.image continuous_inl) _
      (isOpenMap_inl _ hU) (image_mono (show K ⊆ U from hKU))] with i h hi x hx
    have hm := hi (mem_image_of_mem Sum.inl hx)
    rw [← e i _ (h _)] at hm
    exact (Sum.inl_injective.mem_set_image).mp hm
  · intro K hK U hU hKU
    filter_upwards [he, tendsto_iff.mp hf _ (hK.image continuous_inr) _
      (isOpenMap_inr _ hU) (image_mono (show K ⊆ U from hKU))] with i h hi x hx
    have hm := hi (mem_image_of_mem Sum.inr hx)
    rw [← e i _ (h _)] at hm
    exact (Sum.inr_injective.mem_set_image).mp hm
  filter_upwards [he] with i hi
  exact Homeomorph.ext fun z ↦ e i z (hi z)

/-- For a preconnected first summand the compact-open topology is a group topology
if and only if it is a group topology on both summand groups. -/
theorem compactOpenHomeoGroup_sum_iff_of_connected_left (X Y : Type*)
    [TopologicalSpace X] [TopologicalSpace Y] [PreconnectedSpace X] :
    CompactOpenHomeoGroup (X ⊕ Y) ↔ CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  constructor
  · intro _
    exact ⟨sum_compactOpenHomeoGroup_reflects_left (Y := Y),
      sum_compactOpenHomeoGroup_reflects_right (X := X)⟩
  rintro ⟨_, _⟩
  apply compactOpenHomeoGroup_of_tendsto_id
  · intro I l f g hf hg
    obtain ⟨p, q, hp, hq, ep⟩ := factors_of_connected hf
    obtain ⟨r, s, hr, hs, er⟩ := factors_of_connected hg
    apply (sum_tendsto (tendsto_comp_id hp hr) (tendsto_comp_id hq hs)).congr'
    filter_upwards [ep, er] with i ei ej
    rw [← ei, ← ej, Homeomorph.sumCongr_trans]
  intro I l f hf
  obtain ⟨p, q, hp, hq, ep⟩ := factors_of_connected hf
  apply (sum_tendsto (tendsto_symm_id hp) (tendsto_symm_id hq)).congr'
  filter_upwards [ep] with i ei
  rw [← ei]
  rfl

end CompactOpen

/-- A connected summand suffices for finiteness to pass in both directions. -/
theorem finiteHomeomorphismGroup_sum_iff_of_connected
    (hc : PreconnectedSpace X ∨ PreconnectedSpace Y) :
    FiniteHomeomorphismGroup (X ⊕ Y) ↔ FiniteHomeomorphismGroup X ∧ FiniteHomeomorphismGroup Y := by
  rcases hc with _ | _
  · exact finiteHomeomorphismGroup_sum_iff_of_connected_left X Y
  rw [Homeomorph.finiteHomeomorphismGroup_iff (Homeomorph.sumComm X Y),
    finiteHomeomorphismGroup_sum_iff_of_connected_left, and_comm]

/-- A connected summand suffices for countability to pass in both directions. -/
theorem countableHomeomorphismGroup_sum_iff_of_connected
    (hc : PreconnectedSpace X ∨ PreconnectedSpace Y) :
    CountableHomeomorphismGroup (X ⊕ Y) ↔
      CountableHomeomorphismGroup X ∧ CountableHomeomorphismGroup Y := by
  rcases hc with _ | _
  · exact countableHomeomorphismGroup_sum_iff_of_connected_left X Y
  rw [Homeomorph.countableHomeomorphismGroup_iff (Homeomorph.sumComm X Y),
    countableHomeomorphismGroup_sum_iff_of_connected_left, and_comm]

/-- A connected summand suffices for torsion to pass in both directions. -/
theorem torsionHomeomorphismGroup_sum_iff_of_connected
    (hc : PreconnectedSpace X ∨ PreconnectedSpace Y) :
    TorsionHomeomorphismGroup (X ⊕ Y) ↔
      TorsionHomeomorphismGroup X ∧ TorsionHomeomorphismGroup Y := by
  rcases hc with _ | _
  · exact torsionHomeomorphismGroup_sum_iff_of_connected_left X Y
  rw [Homeomorph.torsionHomeomorphismGroup_iff (Homeomorph.sumComm X Y),
    torsionHomeomorphismGroup_sum_iff_of_connected_left, and_comm]

/-- A connected summand suffices for finiteness of the orbit set to pass
in both directions. -/
theorem finitelyManyOrbits_sum_iff_of_connected
    (hc : PreconnectedSpace X ∨ PreconnectedSpace Y) :
    FinitelyManyOrbitsSpace (X ⊕ Y) ↔ FinitelyManyOrbitsSpace X ∧ FinitelyManyOrbitsSpace Y := by
  rcases hc with _ | _
  · exact finitelyManyOrbits_sum_iff_of_connected_left X Y
  rw [Homeomorph.finitelyManyOrbitsSpace_iff (Homeomorph.sumComm X Y),
    finitelyManyOrbits_sum_iff_of_connected_left, and_comm]

/-- A connected summand suffices for continuous compact-open group operations
to pass in both directions. -/
theorem compactOpenHomeoGroup_sum_iff_of_connected
    (hc : PreconnectedSpace X ∨ PreconnectedSpace Y) :
    CompactOpenHomeoGroup (X ⊕ Y) ↔ CompactOpenHomeoGroup X ∧ CompactOpenHomeoGroup Y := by
  rcases hc with _ | _
  · exact compactOpenHomeoGroup_sum_iff_of_connected_left X Y
  rw [Homeomorph.compactOpenHomeoGroup_iff (Homeomorph.sumComm X Y),
    compactOpenHomeoGroup_sum_iff_of_connected_left, and_comm]

end TopologyByExample.IndependentProjection
