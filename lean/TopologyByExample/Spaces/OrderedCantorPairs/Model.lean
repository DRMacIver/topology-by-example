/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.OrderedCantorPairs.Patch
public import TopologyByExample.Theorems.OrderedCantorPairs.Projections
public import TopologyByExample.Theorems.LocalProperties
public import TopologyByExample.Theorems.DimensionPairs
import TopologyByExample.Theorems.PolishSpacesZeroDimChar
import Mathlib.Topology.ClopenBox
import Mathlib.Topology.Connected.Separation

/-!
# An open Cantor chart around every point

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.OrderedCantorPairs

open Extension

/-- The Cantor base. -/
abbrev Cantor := ℕ → Bool

/-- The space obtained by adding points for all ordered pairs of
distinct Cantor points. -/
abbrev Model := Extension Cantor

theorem punctured (x : Cantor) : (𝓝[≠] x).NeBot := by
  classical
  refine nhdsWithin_neBot.mpr fun U hu ↦ ?_
  obtain ⟨F, h⟩ := cylinder hu
  obtain ⟨n, hn⟩ := F.finite_toSet.exists_notMem
  let y := update x n (!x n)
  refine ⟨y, h y (fun i hi ↦ update_of_ne (fun he : i = n ↦ hn (he ▸ hi)) _ _), ?_⟩
  intro he
  have ha : y n = x n := congrFun (show y = x from he) n
  simp [y] at ha

theorem model_crowded : ¬HasIsolatedPoint Model := by
  have := punctured
  rintro ⟨⟨z, ho⟩⟩
  obtain ⟨_, hx, y, rfl⟩ := dense_iff_inter_open.mp (Extension.dense (X := Cantor))
    _ ho (singleton_nonempty _)
  obtain rfl : base y = z := hx
  have hy := (ho.preimage embedding.continuous).mem_nhds (show y ∈ _ from rfl)
  obtain ⟨w, hw, hne⟩ := nhdsWithin_neBot.mp (punctured y) hy
  exact hne (base_injective hw)

private theorem patch_second (e : Edge Cantor) : SecondCountableTopology (patch e) := by
  have := patch_separated e
  have := isCompact_iff_compactSpace.mp (patch_compact e)
  apply Clopens.countable_iff_secondCountable.mp
  have : Countable (Clopens Cantor) := Clopens.countable_iff_secondCountable.mpr inferInstance
  let f : Cantor → patch e := fun x ↦
    ⟨collapse e x, by rw [← collapse_range]; exact mem_range_self _⟩
  have hf : Continuous f := (collapse_continuous e).subtype_mk _
  have hs : Surjective f := by
    intro z
    obtain ⟨x, hx⟩ := show z.val ∈ range (collapse e) from (collapse_range e).symm ▸ z.property
    exact ⟨x, Subtype.ext hx⟩
  let g : Clopens (patch e) → Clopens Cantor := fun V ↦
    ⟨f ⁻¹' V, V.isClopen.preimage hf⟩
  have hi : Injective g := by
    intro A B he
    ext z
    obtain ⟨x, rfl⟩ := hs z
    exact show x ∈ g A ↔ x ∈ g B by rw [he]
  exact hi.countable

/-- Each chart is a copy of the Cantor space. -/
theorem charts (z : Model) : ∃ U : Set Model, IsOpen U ∧ z ∈ U ∧ Nonempty (U ≃ₜ Cantor) := by
  rcases z with x | e
  · exact ⟨range base, embedding.isOpen_range, mem_range_self x,
      ⟨embedding.isEmbedding.toHomeomorph.symm⟩⟩
  refine ⟨patch e, patch_open e, mem_insert _ _, ?_⟩
  have : Nonempty (patch e) := ⟨⟨tip e, mem_insert _ _⟩⟩
  have := patch_separated e
  have := patch_second e
  have := isCompact_iff_compactSpace.mp (patch_compact e)
  apply PolishSpaces.nonempty_homeomorph_cantorSet_of_compact_zeroDimensional_noIsolatedPoint
  rintro ⟨⟨w, hw⟩⟩
  have ho := (patch_open e).isOpenMap_subtypeVal _ hw
  rw [image_singleton] at ho
  exact model_crowded ⟨⟨_, ho⟩⟩

theorem model_separable : SeparableSpace Model := by
  have := punctured
  exact Extension.dense.separableSpace embedding.continuous

theorem model_locally_metrizable : LocallyMetrizableSpace Model := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := charts x
  exact ⟨U, ho.mem_nhds hx, e.isEmbedding.metrizableSpace⟩

theorem model_locally_compact : LocallyCompactSpace Model := by
  refine ⟨fun x V hv ↦ ?_⟩
  obtain ⟨U, ho, hx, ⟨e⟩⟩ := charts x
  have := e.isEmbedding.t2Space
  have := e.symm.compactSpace
  let z : U := ⟨x, hx⟩
  obtain ⟨K, hk, hs, hc⟩ := LocallyCompactSpace.local_compact_nhds z _
    (continuous_subtypeVal.continuousAt.preimage_mem_nhds hv)
  exact ⟨_, ho.isOpenMap_subtypeVal.image_mem_nhds hk, image_subset_iff.mpr hs,
    hc.image continuous_subtypeVal⟩

theorem model_choquet : StronglyChoquetSpace Model := by
  have := model_locally_metrizable
  have : LocallyHausdorffSpace Model := LocallyMetrizableSpace.locally_hausdorff
  have := model_locally_compact
  exact StronglyChoquetSpace.of_locallyHausdorff

end TopologyByExample.OrderedCantorPairs
