/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.PointwisePermWindows
public import Mathlib.Topology.Algebra.Group.Basic

/-!
# Topological group structure and convergence

The values needed to compute a product or an inverse at one point
are determined on open cylinders.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.PointwisePerm

open Equiv

namespace Data

variable (d : Data)

theorem continuous_iff {X : Type*} [TopologicalSpace X] {f : X → d.Space} :
    Continuous f ↔ ∀ x y, IsOpen {a | d.act (f a) x = y} := by
  refine ⟨fun h x y ↦ (d.window_clopen x y).2.preimage h, ?_⟩
  intro h
  apply continuous_def.mpr
  intro U hu
  apply isOpen_iff_mem_nhds.mpr
  intro a ha
  obtain ⟨F, hf⟩ := d.refine (hu.mem_nhds (show f a ∈ U from ha))
  have ho : IsOpen (f ⁻¹' d.cyl (f a) F) := by
    simp only [cyl_eq, preimage_iInter]
    apply isOpen_biInter_finset
    intro i _
    exact h i _
  exact mem_of_superset (ho.mem_nhds (show f a ∈ d.cyl (f a) F from d.mem_cyl _ _))
    (preimage_mono hf)

instance : IsTopologicalGroup d.Space where
  continuous_mul := by
    apply d.continuous_iff.mpr
    intro x y
    have he : {a : d.Space × d.Space | d.act (a.1 * a.2) x = y} =
        ⋃ z, (d.window z y) ×ˢ (d.window x z) := by
      ext a
      rw [mem_iUnion]
      exact ⟨fun h ↦ ⟨_, h, rfl⟩, by
        rintro ⟨z, hz, h⟩
        change d.act a.2 x = z at h
        subst z
        exact hz⟩
    rw [he]
    exact isOpen_iUnion fun z ↦ (d.window_clopen z y).2.prod (d.window_clopen x z).2
  continuous_inv := by
    apply d.continuous_iff.mpr
    intro x y
    have he : {a : d.Space | d.act a⁻¹ x = y} = d.window y x := by
      ext a
      change (d.act a).symm x = y ↔ d.act a y = x
      rw [Equiv.symm_apply_eq, eq_comm]
    rw [he]
    exact (d.window_clopen y x).2

theorem tendsto_iff {X : Type*} {l : Filter X} {f : X → d.Space} {g : d.Space} :
    Tendsto f l (𝓝 g) ↔ ∀ x, ∀ᶠ a in l, d.act (f a) x = d.act g x := by
  constructor
  · intro h x
    exact h ((d.window_clopen x (d.act g x)).2.mem_nhds (show g ∈ d.window x _ from rfl))
  intro h
  apply tendsto_def.mpr
  intro U hu
  obtain ⟨F, hf⟩ := d.refine hu
  have he : ∀ᶠ a in l, ∀ x ∈ F, d.act (f a) x = d.act g x :=
    (eventually_all_finset F).mpr fun x _ ↦ h x
  exact he.mono fun _ ha ↦ hf ha

end Data

end TopologyByExample.PointwisePerm
