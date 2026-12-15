/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Networks
public import TopologyByExample.Theorems.PiBases

/-!
# Networks, π-bases and pseudocharacter

Networks pass to continuous images. For π-bases and local π-bases we also
require the map to be open. The resulting inequalities give invariance
under homeomorphisms.

Every point admits an isolating family of open sets exactly when the space
is T₁. We use that hypothesis for the characterization of pseudocharacter by
bounds on the size of such families.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Set Cardinal

namespace TopologyByExample.Cardinals

universe u

variable {X Y : Type u} [TopologicalSpace X] [TopologicalSpace Y]

/-! ### Networks -/

/-- A continuous surjection cannot increase network weight. -/
theorem networkWeight_le_of_surjective {f : X → Y} (hc : Continuous f)
    (hs : Function.Surjective f) : networkWeight Y ≤ networkWeight X := by
  rw [networkWeight_le_iff (aleph0_le_networkWeight X)]
  obtain ⟨N, hN, hcard⟩ := exists_network_mk_le_networkWeight X
  refine ⟨Set.image f '' N, ?_, mk_image_le.trans hcard⟩
  intro y V hV hy
  obtain ⟨x, rfl⟩ := hs y
  obtain ⟨U, hU, hx, hsub⟩ := hN x _ (hV.preimage hc) hy
  exact ⟨_, mem_image_of_mem _ hU, mem_image_of_mem _ hx, image_subset_iff.mpr hsub⟩

/-- Network weight is invariant under homeomorphisms. -/
theorem networkWeight_homeomorph (e : X ≃ₜ Y) : networkWeight X = networkWeight Y :=
  le_antisymm (networkWeight_le_of_surjective e.symm.continuous e.symm.surjective)
    (networkWeight_le_of_surjective e.continuous e.surjective)

/-- The floored network weight is ℵ₀ exactly when there is a countable network. -/
theorem networkWeight_eq_aleph0_iff : networkWeight X = ℵ₀ ↔ CountableNetwork X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_networkWeight X)]
  refine ⟨fun h ↦ ?_, fun _ ↦ CountableNetwork.weight⟩
  obtain ⟨N, hN, hc⟩ := (networkWeight_le_iff le_rfl).mp h
  exact ⟨N, le_aleph0_iff_set_countable.mp hc, hN⟩

/-! ### π-bases -/

/-- An open continuous surjection cannot increase π-weight. -/
theorem piWeight_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) : piWeight Y ≤ piWeight X := by
  rw [piWeight_le_iff (aleph0_le_piWeight X)]
  obtain ⟨B, ⟨hb, hr⟩, hcard⟩ := exists_piBase_mk_le_piWeight X
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · rintro V hV ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) ⟨x, hy⟩
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- π-weight is invariant under homeomorphisms. -/
theorem piWeight_homeomorph (e : X ≃ₜ Y) : piWeight X = piWeight Y :=
  le_antisymm (piWeight_le_of_isOpenMap e.symm.isOpenMap e.symm.continuous e.symm.surjective)
    (piWeight_le_of_isOpenMap e.isOpenMap e.continuous e.surjective)

/-- The floored π-weight is ℵ₀ exactly when there is a countable π-base. -/
theorem piWeight_eq_aleph0_iff : piWeight X = ℵ₀ ↔ CountablePiWeight X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_piWeight X), CountablePiWeight.iff]

/-! ### Local π-bases -/

open Sapirovskii

/-- An open continuous map cannot increase the π-character at a point. -/
theorem localPiCharacter_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (x : X) : localPiCharacter Y (f x) ≤ localPiCharacter X x := by
  rw [localPiCharacter_eq_topPiCharacterAt, topPiCharacterAt_le_iff]
  obtain ⟨B, ⟨hb, hr⟩, hcard⟩ := exists_isLocalPiBase_mk_eq x
  refine ⟨Set.image f '' B, ⟨?_, ?_⟩, mk_image_le.trans_eq hcard⟩
  · rintro _ ⟨U, hU, rfl⟩
    exact ⟨ho _ (hb U hU).1, (hb U hU).2.image f⟩
  · intro V hV hx
    obtain ⟨U, hU, hsub⟩ := hr _ (hV.preimage hc) hx
    exact ⟨_, mem_image_of_mem _ hU, image_subset_iff.mpr hsub⟩

/-- Local π-character is invariant under homeomorphisms. -/
theorem localPiCharacter_homeomorph (e : X ≃ₜ Y) (x : X) :
    localPiCharacter X x = localPiCharacter Y (e x) := by
  refine le_antisymm ?_ (localPiCharacter_le_of_isOpenMap e.isOpenMap e.continuous x)
  simpa using localPiCharacter_le_of_isOpenMap e.symm.isOpenMap e.symm.continuous (e x)

/-- An open continuous surjection cannot increase π-character. -/
theorem piCharacter_le_of_isOpenMap {f : X → Y} (ho : IsOpenMap f) (hc : Continuous f)
    (hs : Function.Surjective f) : piCharacter Y ≤ piCharacter X := by
  unfold piCharacter
  rw [← hs.iSup_comp (localPiCharacter Y)]
  exact max_le_max_left _ (ciSup_mono bddAbove_of_small
    (localPiCharacter_le_of_isOpenMap ho hc))

/-- π-character is invariant under homeomorphisms. -/
theorem piCharacter_homeomorph (e : X ≃ₜ Y) : piCharacter X = piCharacter Y :=
  congrArg (max ℵ₀) ((iSup_congr (localPiCharacter_homeomorph e)).trans
    (e.surjective.iSup_comp (localPiCharacter Y)))

/-- Bounding π-character by an infinite cardinal amounts to bounding the size
of a local π-base at every point. -/
theorem piCharacter_le_iff {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    piCharacter X ≤ κ ↔ ∀ x : X, ∃ B : Set (Set X), IsLocalPiBase x B ∧ #B ≤ κ := by
  simp only [piCharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small,
    localPiCharacter_eq_topPiCharacterAt, topPiCharacterAt_le_iff]

/-- The floored π-character is ℵ₀ exactly when every point has a countable local π-base. -/
theorem piCharacter_eq_aleph0_iff : piCharacter X = ℵ₀ ↔ CountablePiCharacter X := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_piCharacter X), piCharacter_le_iff le_rfl]
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun h ↦ ⟨h⟩, fun h ↦ h.out⟩

/-! ### Pseudocharacter -/

/-- Every singleton is an intersection of open sets exactly in T₁ spaces. -/
theorem t1Space_iff_exists_sInter_eq_singleton :
    T1Space X ↔ ∀ x : X, ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} := by
  constructor
  · intro h x
    refine ⟨{u | IsOpen u ∧ x ∈ u}, fun _ hu ↦ hu.1, ?_⟩
    ext y
    rw [mem_sInter, mem_singleton_iff]
    constructor
    · intro hy
      by_contra hne
      exact hy {y}ᶜ ⟨isClosed_singleton.isOpen_compl, Ne.symm hne⟩ rfl
    · rintro rfl _ hu
      exact hu.2
  · intro h
    refine t1Space_iff_exists_open.mpr fun x y hxy ↦ ?_
    obtain ⟨U, ho, hi⟩ := h x
    have hx : x ∈ ⋂₀ U := hi.symm ▸ mem_singleton x
    have hy : y ∉ ⋂₀ U := by rw [hi]; exact Ne.symm hxy
    simp only [mem_sInter, not_forall] at hy
    obtain ⟨u, hu, hu'⟩ := hy
    exact ⟨u, ho u hu, mem_sInter.mp hx u hu, hu'⟩

private theorem pullback_isolating_family (e : X ≃ₜ Y) (x : X) (κ : Cardinal.{u})
    (h : ∃ U : Set (Set Y), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {e x} ∧ #U = κ) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = κ := by
  obtain ⟨U, ho, hi, rfl⟩ := h
  refine ⟨Set.preimage e '' U, ?_, ?_, mk_image_eq (preimage_injective.mpr e.surjective)⟩
  · rintro _ ⟨u, hu, rfl⟩
    exact (ho u hu).preimage e.continuous
  · rw [sInter_image, ← preimage_sInter, hi]
    ext y
    exact e.injective.eq_iff

/-- Local pseudocharacter is invariant under homeomorphisms. Transporting
the full set of possible sizes also covers the case of no isolating family. -/
theorem localPseudocharacter_homeomorph (e : X ≃ₜ Y) (x : X) :
    localPseudocharacter X x = localPseudocharacter Y (e x) := by
  apply congrArg sInf
  ext κ
  refine ⟨fun h ↦ pullback_isolating_family e.symm (e x) κ ?_,
    pullback_isolating_family e x κ⟩
  simpa only [mem_ofPred_eq, e.symm_apply_apply] using h

/-- Pseudocharacter is invariant under homeomorphisms. -/
theorem pseudocharacter_homeomorph (e : X ≃ₜ Y) :
    pseudocharacter X = pseudocharacter Y :=
  congrArg (max ℵ₀) ((iSup_congr (localPseudocharacter_homeomorph e)).trans
    (e.surjective.iSup_comp (localPseudocharacter Y)))

/-- A least-size family of open sets isolating a given point in a T₁ space. -/
theorem exists_sInter_eq_singleton_mk_eq_localPseudocharacter [T1Space X] (x : X) :
    ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U = localPseudocharacter X x := by
  obtain ⟨U, ho, hi⟩ := t1Space_iff_exists_sInter_eq_singleton.mp (inferInstanceAs (T1Space X)) x
  exact csInf_mem (s := {κ : Cardinal.{u} | ∃ V : Set (Set X),
    (∀ v ∈ V, IsOpen v) ∧ ⋂₀ V = {x} ∧ #V = κ}) ⟨#U, U, ho, hi, rfl⟩

/-- Bounding pseudocharacter by an infinite cardinal amounts to isolating
each point by an intersection of at most that many opens. -/
theorem pseudocharacter_le_iff [T1Space X] {κ : Cardinal.{u}} (hκ : ℵ₀ ≤ κ) :
    pseudocharacter X ≤ κ ↔
      ∀ x : X, ∃ U : Set (Set X), (∀ u ∈ U, IsOpen u) ∧ ⋂₀ U = {x} ∧ #U ≤ κ := by
  rw [pseudocharacter, max_le_iff, and_iff_right hκ, ciSup_le_iff' bddAbove_of_small]
  refine forall_congr' fun x ↦ ⟨fun h ↦ ?_, ?_⟩
  · obtain ⟨U, ho, hi, hcard⟩ := exists_sInter_eq_singleton_mk_eq_localPseudocharacter x
    exact ⟨U, ho, hi, hcard.trans_le h⟩
  · rintro ⟨U, ho, hi, hcard⟩
    exact le_trans (b := #U) (csInf_le (OrderBot.bddBelow _) ⟨U, ho, hi, rfl⟩) hcard

/-- A T₁ space has countable pseudocharacter exactly when its points are Gδ sets. -/
theorem pseudocharacter_eq_aleph0_iff [T1Space X] :
    pseudocharacter X = ℵ₀ ↔ ∀ x : X, IsGδ ({x} : Set X) := by
  rw [le_antisymm_iff, and_iff_left (aleph0_le_pseudocharacter X), pseudocharacter_le_iff le_rfl]
  refine forall_congr' fun x ↦ ?_
  simp only [le_aleph0_iff_set_countable]
  exact ⟨fun ⟨U, ho, hi, hc⟩ ↦ ⟨U, ho, hc, hi.symm⟩,
    fun ⟨U, ho, hc, hi⟩ ↦ ⟨U, ho, hi.symm, hc⟩⟩

end TopologyByExample.Cardinals
