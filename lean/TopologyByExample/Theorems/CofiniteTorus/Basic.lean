/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.Topology.Maps.Proper.Basic
public import Mathlib.Topology.Separation.Basic
public import Mathlib.Topology.Homeomorph.Defs

/-!
# The mapping torus with cofinite height

Replace the interval in a mapping torus by a cofinite space with two
marked points. The quotient map is closed and finite-to-one. This works
for any homeomorphism of any space.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Filter Topology TopologicalSpace Function

namespace TopologyByExample.CofiniteTorus

universe u v

/-- Two marked heights and an arbitrary set of intermediate heights. -/
abbrev Height (ι : Type v) := _root_.CofiniteTopology (Option (Option ι))

variable {X : Type u} [TopologicalSpace X] (g : X ≃ₜ X) {ι : Type v}

/-- The height at which the copy of the base starts. -/
def start : Height ι := _root_.CofiniteTopology.of none

/-- The second marked height. -/
def stop : Height ι := _root_.CofiniteTopology.of (some none)

/-- An unmarked height. -/
def middle (i : ι) : Height ι := _root_.CofiniteTopology.of (some (some i))

/-- Decompose the set of heights into the two marked points and the rest. -/
theorem height_cases (t : Height ι) :
    t = start ∨ t = stop ∨ ∃ i, t = middle i := by
  obtain ⟨_ | (_ | i), rfl⟩ := _root_.CofiniteTopology.of.surjective t
  exacts [Or.inl rfl, Or.inr (Or.inl rfl), Or.inr (Or.inr ⟨i, rfl⟩)]

/-- Keep the unmarked heights. Glue the two marked copies of the base by the
specified homeomorphism. -/
inductive Space (g : X ≃ₜ X) (ι : Type v)
  /-- A point of the common marked copy. -/
  | vertex (x : X)
  /-- An unmarked point. -/
  | edge (x : X) (i : ι)

variable (ι)

/-- Identify the stop point over x with the start point over g x. -/
def fold (p : X × Height ι) : Space g ι :=
  match _root_.CofiniteTopology.of.symm p.2 with
  | none => .vertex p.1
  | some none => .vertex (g p.1)
  | some (some i) => .edge p.1 i

@[simp]
theorem fold_start (x : X) : fold g ι (x, start) = .vertex x := rfl

@[simp]
theorem fold_stop (x : X) : fold g ι (x, stop) = .vertex (g x) := rfl

@[simp]
theorem fold_middle (x : X) (i : ι) : fold g ι (x, middle i) = .edge x i := rfl

instance : TopologicalSpace (Space g ι) := .coinduced (fold g ι) inferInstance

/-- The folding map is surjective. -/
theorem surjective_fold : Surjective (fold g ι) := by
  rintro (x | ⟨x, i⟩)
  exacts [⟨(x, start), rfl⟩, ⟨(x, middle i), rfl⟩]

/-- The folding map is quotient by construction. -/
theorem quotient_fold : IsQuotientMap (fold g ι) := ⟨⟨rfl⟩, surjective_fold g ι⟩

/-- The only identifications in the quotient are the announced ones. -/
theorem fold_eq (p z : X × Height ι) :
    fold g ι p = fold g ι z ↔ p = z ∨
      (p.2 = start ∧ (g.symm p.1, stop) = z) ∨ (p.2 = stop ∧ (g p.1, start) = z) := by
  obtain ⟨x, t⟩ := p
  obtain ⟨y, s⟩ := z
  rcases height_cases t with rfl | rfl | ⟨i, rfl⟩ <;>
    rcases height_cases s with rfl | rfl | ⟨j, rfl⟩ <;>
    simp only [fold_start, fold_stop, fold_middle] <;>
    simp [start, stop, middle, g.symm_apply_eq]

/-- The folding map is closed. The saturation of a closed set adds two closed
sets lying at the marked heights. -/
theorem closed_fold : IsClosedMap (fold g ι) := by
  intro A ha
  rw [← (quotient_fold g ι).isClosed_preimage]
  have he : fold g ι ⁻¹' (fold g ι '' A) = A ∪
      ((Prod.snd ⁻¹' {start}) ∩ {p | (g.symm p.1, stop) ∈ A}) ∪
      ((Prod.snd ⁻¹' {stop}) ∩ {p | (g p.1, start) ∈ A}) := by
    ext p
    simp only [mem_preimage, mem_image, eq_comm (b := fold g ι p), fold_eq,
      mem_union, mem_inter_iff, mem_ofPred_eq, mem_singleton_iff]
    constructor
    · rintro ⟨z, hz, rfl | ⟨hs, rfl⟩ | ⟨hs, rfl⟩⟩
      exacts [Or.inl (Or.inl hz), Or.inl (Or.inr ⟨hs, hz⟩), Or.inr ⟨hs, hz⟩]
    · rintro ((hp | ⟨hs, h⟩) | ⟨hs, h⟩)
      exacts [⟨_, hp, Or.inl rfl⟩, ⟨_, h, Or.inr (Or.inl ⟨hs, rfl⟩)⟩,
        ⟨_, h, Or.inr (Or.inr ⟨hs, rfl⟩)⟩]
  rw [he]
  exact (ha.union ((isClosed_singleton.preimage continuous_snd).inter
    (ha.preimage ((g.symm.continuous.comp continuous_fst).prodMk continuous_const)))).union
      ((isClosed_singleton.preimage continuous_snd).inter
        (ha.preimage ((g.continuous.comp continuous_fst).prodMk continuous_const)))

/-- Each fibre of the folding map is finite. -/
theorem finite_fibre (y : Space g ι) : (fold g ι ⁻¹' {y}).Finite := by
  obtain ⟨p, rfl⟩ := surjective_fold g ι y
  refine (((Set.finite_singleton (g p.1, start)).insert (g.symm p.1, stop)).insert p).subset ?_
  intro z hz
  have he : fold g ι z = fold g ι p := hz
  rcases (fold_eq g ι p z).mp he.symm with rfl | ⟨_, rfl⟩ | ⟨_, rfl⟩ <;> simp

/-- The folding map is proper even when the base fails to be Hausdorff. -/
theorem proper_fold : IsProperMap (fold g ι) :=
  isProperMap_iff_isClosedMap_and_compact_fibers.mpr
    ⟨(quotient_fold g ι).continuous, closed_fold g ι, fun y ↦ (finite_fibre g ι y).isCompact⟩

end TopologyByExample.CofiniteTorus
