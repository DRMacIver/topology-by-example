/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.Topology.Algebra.Group.Neighborhood
public import Mathlib.Topology.Separation.Hausdorff

/-!
# An openness criterion for homomorphisms of topological groups

Let `φ : G →* H` be a continuous homomorphism of topological groups with `H` Hausdorff. If the
image of some compact set `D ⊆ G` is a neighbourhood of `1` in `H`, then `φ` is an open map.

Proof: let `U` be an open neighbourhood of `1` in `G`. The saturation `φ⁻¹(φ(U))` is open, so
`D \ φ⁻¹(φ(U))` is compact, and so is its image, which is closed in `H` and misses `1`. Removing
it from `φ(D)` leaves a neighbourhood of `1` contained in `φ(U)`. Translating gives openness at
every point. This is a standard argument, written out here for use in the total-minimality proof
of the plane motion group.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion

open Topology Filter Set

variable {G H : Type*} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [Group H] [TopologicalSpace H] [IsTopologicalGroup H]

/-- A homomorphism of topological groups is open as soon as it maps neighbourhoods of `1` to
neighbourhoods of `1`. -/
theorem isOpenMap_of_image_mem_nhds_one (φ : G →* H)
    (h : ∀ U ∈ 𝓝 (1 : G), φ '' U ∈ 𝓝 (1 : H)) : IsOpenMap φ := by
  refine isOpenMap_iff_nhds_le.2 fun a ↦ ?_
  intro S hS
  rw [mem_map] at hS
  have h1 : (fun x ↦ a * x) ⁻¹' (φ ⁻¹' S) ∈ 𝓝 (1 : G) := by
    rw [← map_mul_left_nhds_one a] at hS
    exact hS
  have h2 := h _ h1
  rw [← map_mul_left_nhds_one (φ a)]
  refine mem_map.2 (mem_of_superset h2 ?_)
  rintro _ ⟨x, hx, rfl⟩
  simpa [map_mul] using hx

/-- **Openness criterion.** A continuous homomorphism of topological groups into a Hausdorff group
is open if the image of some compact set is a neighbourhood of `1`. -/
theorem isOpenMap_of_isCompact_image_mem_nhds [T2Space H] (φ : G →* H) (hφ : Continuous φ)
    {D : Set G} (hD : IsCompact D) (hDn : φ '' D ∈ 𝓝 (1 : H)) : IsOpenMap φ := by
  refine isOpenMap_of_image_mem_nhds_one φ fun U hU ↦ ?_
  obtain ⟨U₀, hU₀U, hU₀o, h1U₀⟩ := mem_nhds_iff.1 hU
  -- the saturation of `U₀` is open
  have hsat : IsOpen (φ ⁻¹' (φ '' U₀)) := by
    refine isOpen_iff_mem_nhds.2 fun g hg ↦ ?_
    obtain ⟨u, hu, hgu⟩ := hg
    have hc : Continuous fun x : G ↦ x * g⁻¹ * u := by fun_prop
    have hmem : (fun x : G ↦ x * g⁻¹ * u) ⁻¹' U₀ ∈ 𝓝 g :=
      (hU₀o.preimage hc).mem_nhds (by simpa using hu)
    refine mem_of_superset hmem fun x hx ↦ ⟨x * g⁻¹ * u, hx, ?_⟩
    simp [map_mul, map_inv, hgu]
  have hC : IsCompact (φ '' (D \ φ ⁻¹' (φ '' U₀))) := (hD.diff hsat).image hφ
  have hnot : (1 : H) ∉ φ '' (D \ φ ⁻¹' (φ '' U₀)) := by
    rintro ⟨d, ⟨-, hd⟩, hd1⟩
    exact hd ⟨1, h1U₀, by simp [hd1]⟩
  have hO : φ '' D ∩ (φ '' (D \ φ ⁻¹' (φ '' U₀)))ᶜ ∈ 𝓝 (1 : H) :=
    inter_mem hDn (hC.isClosed.isOpen_compl.mem_nhds hnot)
  refine mem_of_superset hO ?_
  rintro _ ⟨⟨d, hdD, rfl⟩, hnd⟩
  have : d ∈ φ ⁻¹' (φ '' U₀) := by
    by_contra hd
    exact hnd ⟨d, ⟨hdD, hd⟩, rfl⟩
  obtain ⟨u, hu, hud⟩ := this
  exact ⟨u, hU₀U hu, hud⟩

end TopologyByExample.OpenProblems.Solutions.TbeOp1173.PlaneMotion
