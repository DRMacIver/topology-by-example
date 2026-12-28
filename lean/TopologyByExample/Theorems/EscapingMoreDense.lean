/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.PolishSpacesProperties
public import TopologyByExample.Theorems.HomeomorphismGroupProperties

/-!
# Dense isolated points and homogeneity

An orbit of a nonisolated point misses all isolated points.
Adjoining a nonisolated point to a countable dense set of isolated
points obstructs countable dense homogeneity.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

namespace TopologyByExample.IsolatedSequences

open Set

variable {Y : Type*} [TopologicalSpace Y] {D : Set Y}

theorem not_open_orbits (hd : Dense D) (ho : ∀ x ∈ D, IsOpen {x})
    (hn : ¬ DiscreteTopology Y) : ¬ OpenOrbitsSpace Y := by
  intro h
  apply hn
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨y, ⟨f, rfl⟩, hy⟩ := mem_closure_iff.mp (hd x) _ (h.out x)
    ⟨Homeomorph.refl _, rfl⟩
  simpa only [image_singleton, Homeomorph.symm_apply_apply] using
    f.symm.isOpenMap _ (ho _ hy)

theorem not_cdh (hd : Dense D) (ho : ∀ x ∈ D, IsOpen {x}) (hc : D.Countable)
    (hn : ¬ DiscreteTopology Y) : ¬ CountableDenseHomogeneousSpace Y := by
  intro h
  apply hn
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨f, hf⟩ := h.out D (insert x D) hc hd (hc.insert x) (hd.mono (subset_insert _ _))
  obtain ⟨y, hy, rfl⟩ := show x ∈ f '' D from hf.symm ▸ mem_insert x D
  simpa only [image_singleton] using f.isOpenMap _ (ho y hy)

end TopologyByExample.IsolatedSequences
