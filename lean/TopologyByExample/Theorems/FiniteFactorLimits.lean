/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.RadialMore

/-!
# Limits in products with a finite factor

A point in the closure of a subset of the product lies, up to a specialisation in the
finite factor, in the closure of one of finitely many sections. So pseudoradiality and
countable tightness pass to products with finite spaces.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology

namespace TopologyByExample.RadialMore

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A closure point of a subset of a product with a finite factor lies over a closure point
of some section. -/
theorem _root_.TopologyByExample.exists_mem_closure_section [Finite Y] {A : Set (X × Y)} {x : X}
    {y : Y} (hx : (x, y) ∈ closure A) : ∃ z, x ∈ closure {w : X | (w, z) ∈ A} ∧ z ⤳ y := by
  have hc : (x, y) ∈ closure (⋃ z, {w : X | (w, z) ∈ A} ×ˢ {z}) := by
    refine closure_mono (fun q hq ↦ ?_) hx
    exact mem_iUnion.mpr ⟨q.2, show q ∈ {w : X | (w, q.2) ∈ A} ×ˢ {q.2} from ⟨hq, rfl⟩⟩
  rw [closure_iUnion_of_finite] at hc
  obtain ⟨z, hz⟩ := mem_iUnion.mp hc
  rw [closure_prod_eq] at hz
  exact ⟨z, hz.1, specializes_iff_mem_closure.mpr hz.2⟩

/-- The product of a pseudoradial space with a finite space is pseudoradial. -/
theorem pseudo_prod_finite [h : Pseudo X] [Finite Y] : Pseudo (X × Y) := by
  refine ⟨fun A ha ↦ closure_subset_iff_isClosed.mp ?_⟩
  rintro ⟨x, y⟩ hx
  obtain ⟨z, hz, hs⟩ := exists_mem_closure_section hx
  have hc : IsClosed {w : X | (w, z) ∈ A} :=
    h.out _ (ha.preimage (f := fun w ↦ (w, z)) (by fun_prop))
  rw [hc.closure_eq] at hz
  exact ha.mem (f := fun _ : ℕ ↦ (x, z)) (fun _ ↦ hz)
    (tendsto_const_nhds.prodMk_nhds (tendsto_const_pure.mono_right (specializes_iff_pure.mp hs)))

/-- The product of a finite space with a pseudoradial space is pseudoradial. -/
theorem pseudo_finite_prod [Finite X] [Pseudo Y] : Pseudo (X × Y) :=
  (pseudo_iff (Homeomorph.prodComm X Y)).mpr pseudo_prod_finite

/-- The product of a countably tight space with a finite space is countably tight. -/
theorem _root_.TopologyByExample.countablyTight_prod_finite [h : CountablyTightSpace X]
    [Finite Y] : CountablyTightSpace (X × Y) := by
  refine ⟨fun A ⟨x, y⟩ hx ↦ ?_⟩
  obtain ⟨z, hz, hs⟩ := exists_mem_closure_section hx
  obtain ⟨C, hC, hc, hm⟩ := h.out _ x hz
  refine ⟨(fun w ↦ (w, z)) '' C, image_subset_iff.mpr hC, hc.image _, ?_⟩
  exact ((specializes_rfl (x := x)).prod hs).mem_closed isClosed_closure
    (image_closure_subset_closure_image (by fun_prop) (mem_image_of_mem _ hm))

/-- The product of a finite space with a countably tight space is countably tight. -/
theorem _root_.TopologyByExample.countablyTight_finite_prod [Finite X] [CountablyTightSpace Y] :
    CountablyTightSpace (X × Y) :=
  (Homeomorph.countablyTightSpace_iff (Homeomorph.prodComm X Y)).mpr countablyTight_prod_finite

end TopologyByExample.RadialMore
