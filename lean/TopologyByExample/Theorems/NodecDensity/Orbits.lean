/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.NodecUniqueLimits

/-!
# Symmetric specialization and compact sets in nodec spaces with open orbits

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.NodecDensity

variable {X : Type*} [TopologicalSpace X] [OpenOrbitsSpace X]

/-- A nonclosed singleton has closure a neighbourhood of its point.
Open orbits make this force symmetry of specialization. -/
theorem symmetric (hn : NodecSpace X) : R0Space X := by
  refine ⟨⟨fun x y h ↦ ?_⟩⟩
  obtain ⟨e, he⟩ := h.mem_open (OpenOrbitsSpace.out y) ⟨Homeomorph.refl X, rfl⟩
  by_cases hy : IsClosed ({y} : Set X)
  · have hx : IsClosed ({x} : Set X) := by
      simpa only [image_singleton, he] using e.isClosedMap _ hy
    have h' := specializes_iff_mem_closure.mp h
    rw [hx.closure_eq] at h'
    exact (mem_singleton_iff.mp h').symm ▸ specializes_rfl
  have hm : closure ({y} : Set X) ∈ 𝓝 y := by
    by_contra hm
    exact hy (hn _ (isNowhereDense_iff_forall_notMem_nhds.mpr (by
      rintro _ rfl
      exact hm)))
  exact specializes_iff_mem_closure.mpr (mem_of_mem_nhds (h hm))

/-- Having an open orbit keeps the isolated part closed. -/
theorem closed_isolated : IsClosed {x : X | IsOpen ({x} : Set X)} := by
  refine isOpen_compl_iff.mp (isOpen_iff_mem_nhds.mpr fun x hx ↦ ?_)
  apply mem_of_superset ((OpenOrbitsSpace.out x).mem_nhds ⟨Homeomorph.refl X, rfl⟩)
  rintro y ⟨e, rfl⟩ he
  apply hx
  change IsOpen ({x} : Set X)
  simpa only [image_singleton, Homeomorph.symm_apply_apply] using e.symm.isOpenMap _
    (show IsOpen ({e x} : Set X) from he)

/-- Unique sequential limits suffice. No separation assumption
stronger than this is needed. -/
theorem anticompact [UniqueSequentialLimitsSpace X] (hn : NodecSpace X) :
    AnticompactSpace X := by
  constructor
  intro K hk
  let D := {x : X | IsOpen ({x} : Set X)}
  have hd : IsDiscrete (K ∩ D) := by
    apply isDiscrete_iff_forall_mem_exists_isOpen.mpr
    intro x hx
    exact ⟨{x}, hx.2, inter_eq_self_of_subset_left (singleton_subset_iff.mpr hx)⟩
  have hf : (K ∩ D).Finite := (hk.inter_right closed_isolated).finite hd
  have hs : (K \ D).Finite :=
    hn.finite_nonisolated_of_unique hk sdiff_subset fun _ hx ↦ hx.2
  exact (hf.union hs).subset fun x hx ↦
    (em (x ∈ D)).imp (fun h ↦ ⟨hx, h⟩) fun h ↦ ⟨hx, h⟩

end TopologyByExample.NodecDensity
