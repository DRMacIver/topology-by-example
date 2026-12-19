/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.MengerCategory
public import TopologyByExample.Theorems.ParacompactRelative
import all TopologyByExample.Theorems.MengerCategory
import TopologyByExample.Theorems.LeafBundle006
import Mathlib.Tactic.TypeStar

/-!
# Compact neighbourhoods in open orbits

An open orbit is clopen, so it inherits a winning Menger strategy by
retraction. In the Baire paracompact case a compact set in that orbit
has nonempty interior. Translate to get compact neighbourhoods everywhere.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace Filter

namespace TopologyByExample.CoverGames

variable {X : Type*} [TopologicalSpace X]

private theorem wins_on_clopen {O : Set X} (ho : IsOpen O) (hc : IsClosed O)
    (p : O) (hm : Wins .point .fin .history X) : Wins .point .fin .history O := by
  classical
  let r (x : X) : O := if h : x ∈ O then ⟨x, h⟩ else p
  have hr (x : O) : r x = x := by simp [r]
  have hcont : Continuous r := by
    rw [continuous_def]
    intro U hu
    have hi := ho.isOpenMap_subtypeVal _ hu
    by_cases hp : p ∈ U
    · have he : r ⁻¹' U = Subtype.val '' U ∪ Oᶜ := by
        ext x
        by_cases hx : x ∈ O
        · simp [r, hx, Set.mem_image]
        simp [r, hx, hp]
      exact he.symm ▸ hi.union hc.isOpen_compl
    have he : r ⁻¹' U = Subtype.val '' U := by
      ext x
      by_cases hx : x ∈ O
      · simp [r, hx, Set.mem_image]
      simp [r, hx, hp, Set.mem_image]
    exact he.symm ▸ hi
  exact SatX3.wins_of_surjective hcont (fun x ↦ ⟨x.val, hr x⟩) hm

/-- A Baire countably paracompact strategically Menger space with open
orbits has open neighbourhoods with compact closure at every point. -/
theorem locallyRelative_of_openOrbits_menger [OpenOrbitsSpace X] [BaireSpace X]
    [CountablyParacompactSpace X] (hm : Wins .point .fin .history X) :
    LocallyRelativelyCompactSpace X := by
  have : LindelofSpace X := menger_lindelof hm.selection
  have : ParacompactSpace X := paracompactSpace_of_lindelofSpace_of_countablyParacompactSpace
  constructor
  intro x
  let O := {y | ∃ g : X ≃ₜ X, g x = y}
  have ho : IsOpen O := OpenOrbitsSpace.out x
  have hc : IsClosed O := by
    rw [← isOpen_compl_iff, isOpen_iff_mem_nhds]
    intro y hy
    refine mem_of_superset ((OpenOrbitsSpace.out y).mem_nhds ⟨Homeomorph.refl X, rfl⟩) ?_
    rintro z ⟨g, rfl⟩ ⟨f, hf⟩
    exact hy ⟨f.trans g.symm, by simp [hf]⟩
  let p : O := ⟨x, Homeomorph.refl X, rfl⟩
  have : Nonempty O := ⟨p⟩
  have : BaireSpace O := ho.baireSpace
  have : ParacompactSpace O := hc.isClosedEmbedding_subtypeVal.paracompactSpace
  obtain ⟨F, hw, play, n, hp, y, hy⟩ :=
    SatE.exists_interior_kset (wins_on_clopen ho hc p hm) not_isMeagre_univ_of_baireSpace
  obtain ⟨g, hg⟩ := y.property
  let K := SatE.kset F play n
  have hk : IsCompact K := SatE.isCompact_kset_of_paracompact hw hp
  have hkc := hc.isClosedMap_subtypeVal _ (SatE.isClosed_kset F play n)
  let U := g.symm '' (Subtype.val '' interior K)
  have hu : IsOpen U := g.symm.isOpenMap _ (ho.isOpenMap_subtypeVal _ isOpen_interior)
  refine ⟨U, hu, ⟨y.val, mem_image_of_mem _ hy, g.symm_apply_eq.mpr hg.symm⟩, ?_⟩
  exact ((hk.image continuous_subtypeVal).image g.symm.continuous).of_isClosed_subset
    isClosed_closure (closure_minimal (image_mono (image_mono interior_subset))
      (g.symm.isClosedMap _ hkc))

end TopologyByExample.CoverGames
