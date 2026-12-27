/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CarpetPolygon.Squares

/-!
# Interiors and neighbouring holes in perforated squares

A point of a finite domain sees only the holes whose closures contain it, hence
at most one. The criterion for being interior also tells us where a new closed
square can be placed.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.CarpetPolygon

open Metric CarpetPlane

variable {W D E : Square} {I J : Set Square} {x : P}

/-- A finite family of closed holes not through the point is avoided on some
neighbourhood. -/
theorem nearby (x : P) (hf : I.Finite) :
    ∀ᶠ z in 𝓝 x, ∀ D ∈ I, z ∈ D.disk → x ∈ D.disk := by
  rw [hf.eventually_all]
  intro D _
  by_cases hx : x ∈ D.disk
  · exact Eventually.of_forall fun _ _ ↦ hx
  filter_upwards [D.closed_disk.isOpen_compl.mem_nhds hx] with z hz
  exact fun h ↦ (hz h).elim

theorem interiors (hf : I.Finite) :
    x ∈ interior (domain W I) ↔ x ∈ W.hole ∧ ∀ D ∈ I, x ∉ D.disk := by
  constructor
  · intro h
    refine ⟨W.interior_disk ▸ interior_mono subset_disk h, ?_⟩
    intro D hd hx
    rw [← D.closure_hole] at hx
    obtain ⟨_, hz, hz'⟩ := mem_closure_iff.mp hx _ isOpen_interior h
    exact (interior_subset hz).2 D hd hz'
  · rintro ⟨hx, hx'⟩
    apply mem_interior_iff_mem_nhds.mpr
    filter_upwards [nearby x hf, W.open_hole.mem_nhds hx] with z hz hz'
    exact ⟨W.hole_subset hz', fun D hd h ↦ hx' D hd (hz D hd (D.hole_subset h))⟩

theorem misses_disk (hx : x ∈ interior (domain W I)) (hd : D ∈ I) : x ∉ D.disk := by
  intro h
  rw [← D.closure_hole] at h
  obtain ⟨_, hz, hz'⟩ := mem_closure_iff.mp h _ isOpen_interior hx
  exact (interior_subset hz).2 D hd hz'

namespace Configuration

variable (H : Configuration W I)

include H

theorem insert (h : D.disk ⊆ interior (domain W I)) : Configuration W (insert D I) := by
  have hn : D.disk ⊆ W.hole := by
    rw [← W.interior_disk]
    exact h.trans (interior_mono subset_disk)
  have hd (E : Square) (he : E ∈ I) : Disjoint D.disk E.disk :=
    disjoint_left.mpr fun _ hx ↦ misses_disk (h hx) he
  refine ⟨?_, ?_⟩
  · intro E he
    rcases Set.mem_insert_iff.mp he with rfl | he'
    · exact hn
    exact H.nested _ he'
  · intro E he F hf hne
    rcases Set.mem_insert_iff.mp he with rfl | he'
    · exact hd _ ((Set.mem_insert_iff.mp hf).resolve_left hne.symm)
    rcases Set.mem_insert_iff.mp hf with rfl | hf'
    · exact (hd _ he').symm
    exact H.disjoint he' hf' hne

theorem reserved_interior (hf : J.Finite) (hD : D ∈ I) (hj : J ⊆ I) (hne : D ∉ J) :
    D.disk ⊆ interior (domain W J) := by
  intro x hx
  refine (interiors hf).mpr ⟨H.nested D hD hx, ?_⟩
  intro E hE
  exact disjoint_left.mp (H.disjoint hD (hj hE) (fun h ↦ hne (h.symm ▸ hE))) hx

theorem near_outer (hf : I.Finite) (hx : x ∈ W.rim) :
    ∀ᶠ z in 𝓝 x, z ∈ domain W I ↔ z ∈ W.disk := by
  filter_upwards [nearby x hf] with z hz
  refine ⟨fun h ↦ h.1, fun h ↦ ⟨h, ?_⟩⟩
  intro D hd h
  have hx' : x ∈ W.disk \ W.hole := by rwa [W.disk_sdiff]
  exact hx'.2 (H.nested _ hd (hz _ hd (D.hole_subset h)))

theorem near_inner (hf : I.Finite) (hd : D ∈ I) (hx : x ∈ D.rim) :
    ∀ᶠ z in 𝓝 x, z ∈ domain W I ↔ z ∉ D.hole := by
  have hx' := D.rim_subset hx
  filter_upwards [nearby x hf, W.open_hole.mem_nhds (H.nested _ hd hx')] with z hz hz'
  refine ⟨fun h ↦ h.2 _ hd, fun h ↦ ⟨W.hole_subset hz', ?_⟩⟩
  intro E he he'
  by_cases heq : D = E
  · subst E
    exact h he'
  exact disjoint_left.mp (H.disjoint hd he heq) hx' (hz _ he (E.hole_subset he'))

end Configuration

end TopologyByExample.CarpetPolygon
