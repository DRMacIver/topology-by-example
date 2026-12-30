/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConeSquare.Direction
public import TopologyByExample.Spaces.ConeSquare.Consequences
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Two homeomorphism orbits of the cone

The punctured cone is covered by open subsets on which its ambient
homeomorphisms act transitively. Connectedness makes this a single
orbit. Since the cone is not homogeneous, every homeomorphism fixes the
apex.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Topology
open scoped unitInterval

namespace TopologyByExample.ConeSquare

open Filter

/-- Local equivalence away from the apex of a cone on a connected base
gives a single orbit off the apex. -/
theorem ConeMap.move {X K : Type*} [TopologicalSpace X] [TopologicalSpace K]
    [PreconnectedSpace K] {v : X} (c : ConeMap K v)
    (h : ∀ x, x ≠ v → ∀ᶠ y in 𝓝 x, ∃ e : X ≃ₜ X, e x = y) {x y : X}
    (hx : x ≠ v) (hy : y ≠ v) : ∃ e : X ≃ₜ X, e x = y := by
  have : PreconnectedSpace (Ioi (0 : I)) :=
    isPreconnected_iff_preconnectedSpace.mp isPreconnected_Ioi
  let f := fun z : Ioi (0 : I) × K ↦ c.point (z.1.val, z.2)
  have hf : Continuous f := c.continuous.comp (continuous_fst.subtypeVal.prodMk continuous_snd)
  have he (z : Ioi (0 : I) × K) : ∀ᶠ w in 𝓝 z, ∃ e : X ≃ₜ X, e (f z) = f w :=
    (hf.tendsto z).eventually (h _ (fun hz ↦
      (show (0 : I) < z.1.val from z.1.property).ne' ((c.apex _).mp hz)))
  let A := {z | ∃ e : X ≃ₜ X, e x = f z}
  have ho : IsOpen A := by
    refine isOpen_iff_mem_nhds.mpr fun z ⟨e, hz⟩ ↦ ?_
    filter_upwards [he z] with w hw
    obtain ⟨g, hg⟩ := hw
    exact ⟨e.trans g, (congrArg g hz).trans hg⟩
  have hc : IsClosed A := by
    refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun z hz ↦ ?_)
    filter_upwards [he z] with w hw
    obtain ⟨g, hg⟩ := hw
    rintro ⟨e, he'⟩
    exact hz ⟨e.trans g.symm, g.symm_apply_eq.mpr (he'.trans hg.symm)⟩
  have hs (u : X) (hu : u ≠ v) : ∃ z, f z = u := by
    obtain ⟨z, rfl⟩ := c.onto u
    have hn : z.1 ≠ 0 := mt (c.apex z).mpr hu
    have ht : (0 : I) < z.1 := lt_of_le_of_ne (unitInterval.nonneg _) hn.symm
    exact ⟨(⟨z.1, ht⟩, z.2), rfl⟩
  obtain ⟨z, hz⟩ := hs x hx
  obtain ⟨w, rfl⟩ := hs y hy
  have hall := (show IsClopen A from ⟨hc, ho⟩).eq_univ ⟨z, Homeomorph.refl X, hz.symm⟩
  exact show w ∈ A from hall.symm ▸ mem_univ w

namespace Higman

open FinitePoset.Pi1Cert.Examples

/-- Any two points other than the cone vertex are equivalent by a
homeomorphism of the cone. -/
theorem move {x y : Space} (hx : x ≠ vertex) (hy : y ≠ vertex) :
    ∃ e : Space ≃ₜ Space, e x = y := by
  have := acyclic84_pathConnectedSpace
  have := FiniteT0.orderRealization_pathConnected acyclic84Code.Space
  exact (FiniteModel.presentation acyclic84Code.Space).move
    (@OrderCone.orbit_neighbourhood _ (specializationOrder _) (Fintype.ofFinite _)) hx hy

/-- The cone vertex is a common fixed point of all homeomorphisms. -/
theorem fixed_vertex (g : Space ≃ₜ Space) : g vertex = vertex := by
  by_contra hg
  have hs (x : Space) : ∃ d : Space ≃ₜ Space, d vertex = x := by
    by_cases h : x = vertex
    · exact ⟨Homeomorph.refl _, h.symm⟩
    obtain ⟨d, hd⟩ := move hg h
    exact ⟨g.trans d, hd⟩
  refine not_homogeneous ⟨fun x y ↦ ?_⟩
  obtain ⟨e, he⟩ := hs x
  obtain ⟨d, hd⟩ := hs y
  exact ⟨e.symm.trans d, (congrArg d (e.symm_apply_eq.mpr he.symm)).trans hd⟩

/-- There are precisely two homeomorphism orbits, the vertex and its
complement. -/
theorem same_orbit (x y : Space) :
    (∃ e : Space ≃ₜ Space, e x = y) ↔ (x = vertex ↔ y = vertex) := by
  constructor
  · rintro ⟨e, rfl⟩
    exact ⟨fun h ↦ (congrArg e h).trans (fixed_vertex e), fun h ↦
      e.injective (h.trans (fixed_vertex e).symm)⟩
  · intro h
    by_cases hx : x = vertex
    · exact ⟨Homeomorph.refl _, hx.trans (h.mp hx).symm⟩
    · exact move hx (mt h.mpr hx)

/-- One point of positive height and the vertex meet all orbits. -/
theorem finitely_many_orbits : FinitelyManyOrbitsSpace Space := by
  have := nontrivial
  obtain ⟨z, hz⟩ := exists_ne vertex
  refine finitelyManyOrbitsSpace_iff_exists_finite_set.mpr
    ⟨{vertex, z}, (finite_singleton _).insert _, fun x ↦ ?_⟩
  by_cases hx : x = vertex
  · exact ⟨vertex, mem_insert _ _, Homeomorph.refl _, hx.symm⟩
  · exact ⟨z, mem_insert_of_mem _ (mem_singleton _), move hz hx⟩

end Higman

end TopologyByExample.ConeSquare
