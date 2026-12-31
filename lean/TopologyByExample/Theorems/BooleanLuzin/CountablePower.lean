/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CompactHausdorffProperties
import Mathlib.Topology.Constructions
import Mathlib.Data.Finset.Range

/-!
# Hereditary separability of countable powers

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.BooleanLuzin

variable {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]

/-- A continuous image of a hereditarily separable space is hereditarily separable. -/
theorem hereditarilySeparable_image (h : HereditarilySeparableSpace X) {f : X → Y}
    (hc : Continuous f) (hs : Surjective f) : HereditarilySeparableSpace Y := by
  refine ⟨fun T ↦ ?_⟩
  have := h.out (f ⁻¹' T)
  let g := fun x : (f ⁻¹' T) ↦ (⟨f x, x.property⟩ : T)
  have hg : Continuous g := (hc.comp continuous_subtypeVal).subtype_mk _
  have hsurj : Surjective g := by
    rintro ⟨y, hy⟩
    obtain ⟨x, rfl⟩ := hs y
    exact ⟨⟨x, hy⟩, rfl⟩
  exact hsurj.denseRange.separableSpace hg

/-- Finite powers detect hereditary separability of the countable power. -/
theorem hereditarilySeparable_countable (h : ∀ n : ℕ, HereditarilySeparableSpace (Fin n → X)) :
    HereditarilySeparableSpace (ℕ → X) := by
  classical
  refine ⟨fun T ↦ ?_⟩
  let p (n : ℕ) (x : T) (i : Fin n) := x.val i.val
  have aux (n) := by
    have := (h n).out (range (p n))
    exact exists_countable_dense_subset (range (p n))
  choose D hc hs hd using aux
  choose d he using fun n (x : D n) ↦ hs n x.property
  have : ∀ n, Countable (D n) := fun n ↦ (hc n).to_subtype
  refine ⟨⟨_, countable_iUnion (fun n ↦ countable_range (d n)), fun t ↦ ?_⟩⟩
  rw [closure_subtype]
  refine _root_.mem_closure_iff.mpr fun U hu ht ↦ ?_
  obtain ⟨J, V, hv, hsub⟩ := isOpen_pi_iff.mp hu t.val ht
  obtain ⟨n, hn⟩ := J.exists_nat_subset_range
  let W := ⋂ j : J, (fun z : Fin n → X ↦ z ⟨j, Finset.mem_range.mp (hn j.property)⟩) ⁻¹' V j
  have hw : IsOpen W := isOpen_iInter_of_finite fun j ↦
    (hv j j.property).1.preimage (continuous_apply _)
  have hp : p n t ∈ W := mem_iInter.mpr fun j ↦ (hv j j.property).2
  obtain ⟨a, ha, hm⟩ := _root_.mem_closure_iff.mp (hd n (mem_range_self t)) W hw hp
  let x : D n := ⟨a, hm⟩
  have hx : p n (d n x) ∈ W := (he n x).symm ▸ ha
  exact ⟨_, hsub (fun j hj ↦ mem_iInter.mp hx ⟨j, hj⟩),
    mem_image_of_mem _ (mem_iUnion.mpr ⟨n, mem_range_self x⟩)⟩

end TopologyByExample.BooleanLuzin
