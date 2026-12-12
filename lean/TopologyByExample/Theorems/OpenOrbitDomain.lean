/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.Category
public import TopologyByExample.Theorems.HomeomorphismGroupCore
public import TopologyByExample.Theorems.DomainTheoryCore

/-!
# Open orbits in d-spaces and countable Baire spaces

Maximality in the specialisation order propagates along an orbit. In a
countable Baire space, each open orbit contains a point whose closure
has nonempty interior, which gives a least open neighbourhood at each point.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

open Set TopologicalSpace Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

/-- A d-space with open homeomorphism orbits is T₁. -/
theorem t1Space_of_dSpace_openOrbits [DSpace X] [OpenOrbitsSpace X] : T1Space X where
  t1 x := by
    have : T0Space X := DSpace.t0
    let := specializationPreorder X
    apply closure_subset_iff_isClosed.mp
    intro y hy
    have bound (c : Set X) (_ : c ⊆ Ici y) (hc : IsChain (· ≤ ·) c)
        (z : X) (hz : z ∈ c) : ∃ u, ∀ p ∈ c, p ≤ u := by
      have hd : DirectedOn SpecLE c := fun a ha b hb ↦ by
        obtain ⟨d, hd, had, hbd⟩ := hc.directedOn a ha b hb
        exact ⟨d, hd, specLE_iff_specializes.mpr had, specLE_iff_specializes.mpr hbd⟩
      obtain ⟨u, hu, -⟩ := DSpace.exists_lub_and_mem_closure c ⟨z, hz⟩ hd
      exact ⟨u, fun p hp ↦ specLE_iff_specializes.mp (hu.1 p hp)⟩
    obtain ⟨m, hym, hmax⟩ := zorn_le_nonempty_Ici₀ y bound y le_rfl
    obtain ⟨e, he⟩ := specializes_iff_forall_open.mp (show m ⤳ y from hym)
      _ (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
    have hexy := (specializes_iff_mem_closure.mpr hy).map e.continuous
    rw [he] at hexy
    have hrev : e y ⤳ e x := he.symm ▸ (show m ⤳ e x from hmax hexy)
    exact SpecLE.antisymm hy (specLE_iff_specializes.mpr
      (e.isEmbedding.isInducing.specializes_iff.mp hrev))

section Baire

variable [Countable X] [BaireSpace X] [OpenOrbitsSpace X]

private theorem interior_closure_contains (x : X) : x ∈ interior (closure {x}) := by
  let O := {y : X | ∃ e : X ≃ₜ X, e x = y}
  have hO : ¬IsMeagre O := not_isMeagre_of_isOpen (OpenOrbitsSpace.out x)
    ⟨x, Homeomorph.refl X, rfl⟩
  by_contra hn
  apply hO
  have hd (y : O) : IsNowhereDense ({y.val} : Set X) := by
    change interior (closure {y.val}) = ∅
    apply eq_empty_of_forall_notMem
    intro z hz
    have hy : y.val ∈ interior (closure {y.val}) :=
      specLE_iff_forall_isOpen.mp (interior_subset hz) _ isOpen_interior hz
    obtain ⟨e, he⟩ := y.property
    apply hn
    rw [← he] at hy
    exact interior_maximal (fun a ha ↦ specLE_iff_specializes.mpr
      (e.isEmbedding.isInducing.specializes_iff.mp
        (specLE_iff_specializes.mp (interior_subset ha))))
      (isOpen_interior.preimage e.continuous) hy
  exact (isMeagre_iUnion fun y : O ↦ (hd y).isMeagre).mono
    fun y hy ↦ mem_iUnion.mpr ⟨⟨y, hy⟩, rfl⟩

/-- A countable Baire space with open orbits has symmetric specialisation. -/
theorem r0Space_of_countable_baire_openOrbits : R0Space X := by
  refine ⟨⟨fun x y h ↦ specializes_iff_mem_closure.mpr (interior_subset ?_)⟩⟩
  exact specializes_iff_forall_open.mp h _ isOpen_interior (interior_closure_contains y)

/-- A countable Baire space with open orbits is Alexandrov. -/
theorem alexandrov_of_countable_baire_openOrbits : AlexandrovDiscrete X where
  isOpen_sInter S hS := by
    have : R0Space X := r0Space_of_countable_baire_openOrbits
    apply isOpen_iff_mem_nhds.mpr
    intro x hx
    apply Filter.mem_of_superset (mem_interior_iff_mem_nhds.mp (interior_closure_contains x))
    intro y hy
    exact mem_sInter.mpr fun U hu ↦ specializes_iff_forall_open.mp
      (specializes_iff_mem_closure.mpr hy).symm U (hS U hu) (mem_sInter.mp hx U hu)

end Baire

/-- In an Alexandrov R₀ space the least neighbourhoods are clopen. -/
theorem zeroDimensional_of_alexandrov_r0 [AlexandrovDiscrete X] [R0Space X] :
    ZeroDimensionalSpace X := by
  rw [zeroDimensionalSpace_iff_isTopologicalBasis_isClopen]
  refine isTopologicalBasis_of_isOpen_of_nhds (fun _ h ↦ h.2) fun x U hx ho ↦ ?_
  have he : nhdsKer {x} = closure {x} := by
    ext
    rw [mem_nhdsKer_singleton, ← specializes_iff_mem_closure]
    exact ⟨fun h ↦ h.symm, fun h ↦ h.symm⟩
  exact ⟨_, ⟨he.symm ▸ isClosed_closure, isOpen_nhdsKer⟩, mem_nhdsKer_singleton.mpr specializes_rfl,
    fun _ h ↦ specializes_iff_forall_open.mp (mem_nhdsKer_singleton.mp h) _ ho hx⟩

end TopologyByExample
