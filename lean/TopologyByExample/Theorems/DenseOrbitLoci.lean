/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.HomeomorphismGroupProperties
public import TopologyByExample.Theorems.DenseSets
public import TopologyByExample.Theorems.LocalProperties

/-!
# Dense sets and open homeomorphism orbits

When every orbit is open, every point can be moved into any dense set.
This transfers local information at the isolated points of one factor
to the entire product.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Topology TopologicalSpace

namespace TopologyByExample.OpenOrbitsSpace

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- Each open orbit meets every dense set. -/
theorem move_to_dense [h : OpenOrbitsSpace X] {D : Set X} (hd : Dense D) (x : X) :
    ∃ e : X ≃ₜ X, e x ∈ D := by
  obtain ⟨y, ⟨e, he⟩, hy⟩ := hd.inter_open_nonempty _ (h.out x)
    ⟨x, Homeomorph.refl _, rfl⟩
  exact ⟨e, he.symm ▸ hy⟩

/-- Dense isolated points and open orbits force discreteness. -/
theorem discrete [OpenOrbitsSpace X] (hd : DenseIsolatedPoints X) : DiscreteTopology X := by
  refine discreteTopology_iff_isOpen_singleton.mpr fun x ↦ ?_
  obtain ⟨e, he⟩ := move_to_dense hd x
  have h : IsOpen ({e x} : Set X) := he
  simpa only [image_singleton, Homeomorph.symm_apply_apply] using e.symm.isOpenMap _ h

/-- If points with countable neighbourhoods are dense, they fill the space. -/
theorem locallyCountable [OpenOrbitsSpace X] {D : Set X} (hd : Dense D)
    (hl : ∀ x ∈ D, ∃ s ∈ 𝓝 x, s.Countable) : LocallyCountableSpace X := by
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨e, he⟩ := move_to_dense hd x
  obtain ⟨s, hs, hc⟩ := hl _ he
  exact ⟨e ⁻¹' s, e.continuous.continuousAt.preimage_mem_nhds hs, hc.preimage e.injective⟩

/-- In a product with open orbits, if the first factor has dense isolated points
and the second is nonempty and locally countable, the first is locally countable. -/
theorem locallyCountable_fst [Nonempty Y] (hd : DenseIsolatedPoints X)
    [hy : LocallyCountableSpace Y] [OpenOrbitsSpace (X × Y)] : LocallyCountableSpace X := by
  have hp : LocallyCountableSpace (X × Y) := locallyCountable
    (hd.prod (dense_univ : Dense (univ : Set Y))) fun ⟨x, y⟩ h ↦ by
      obtain ⟨s, hs, hc⟩ := hy.out y
      have hx : IsOpen ({x} : Set X) := h.1
      exact ⟨{x} ×ˢ s, prod_mem_nhds (hx.mem_nhds rfl) hs, (countable_singleton x).prod hc⟩
  obtain ⟨y⟩ := ‹Nonempty Y›
  refine ⟨fun x ↦ ?_⟩
  obtain ⟨s, hs, hc⟩ := hp.out (x, y)
  have h : Continuous (fun x : X ↦ (x, y)) := continuous_id.prodMk continuous_const
  exact ⟨_, (h.continuousAt (x := x)).preimage_mem_nhds hs,
    hc.preimage (fun _ _ he ↦ congrArg Prod.fst he)⟩

end TopologyByExample.OpenOrbitsSpace
