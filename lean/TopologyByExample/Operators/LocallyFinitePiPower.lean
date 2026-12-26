/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Operators.LocallyFinitePiProducts
import Mathlib.Data.Fintype.Pi
import Mathlib.Tactic.TypeStar

/-!
# Sigma-locally finite π-bases in countable powers

For each finite set of coordinates and assignment of a layer at each
coordinate the associated cylinders form a locally finite family. There
are only countably many such assignments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Filter Topology TopologicalSpace

namespace TopologyByExample.SigmaLocallyFinitePiBase

variable {X : Type*} [TopologicalSpace X]

private theorem locallyFinite_inter {I : Type*} [Finite I] {ι : I → Type*}
    {F : ∀ i, ι i → Set X} (hl : ∀ i, LocallyFinite (F i)) :
    LocallyFinite (fun g : ∀ i, ι i ↦ ⋂ i, F i (g i)) := by
  intro x
  choose U hu hf using fun i ↦ hl i x
  refine ⟨_, iInter_mem.mpr hu, (Set.Finite.pi' hf).subset ?_⟩
  rintro g ⟨y, hy, h⟩ i
  exact ⟨y, mem_iInter.mp hy i, mem_iInter.mp h i⟩

/-- A countable power of a space with a sigma-locally finite π-base has such a π-base. -/
theorem power (h : SigmaLocallyFinitePiBase X) : SigmaLocallyFinitePiBase (ℕ → X) := by
  classical
  obtain ⟨B, hb, hl⟩ := h
  let J := Σ I : Finset ℕ, I → ℕ
  have : Nonempty J := ⟨⟨∅, fun _ ↦ 0⟩⟩
  let F (p : J) (g : ∀ i, B (p.2 i)) : Set (ℕ → X) :=
    ⋂ i, Function.eval i.val ⁻¹' (g i).val
  have hf (p : J) : LocallyFinite (F p) :=
    locallyFinite_inter (X := ℕ → X) (I := p.1) (ι := fun i ↦ B (p.2 i))
      (F := fun i b ↦ (fun x : ℕ → X ↦ x i.val) ⁻¹' b.val)
      fun i ↦ (hl (p.2 i)).preimage_continuous (continuous_apply i.val)
  refine of_levels (F := F) (fun p g ↦ isOpen_iInter_of_finite fun i ↦ ?_) hf ?_
  · exact (hb.1 _ (mem_iUnion.mpr ⟨_, (g i).property⟩)).1.preimage (continuous_apply _)
  rintro U hu ⟨x, hx⟩
  have hu' := hu.mem_nhds hx
  rw [nhds_pi, Filter.mem_pi] at hu'
  obtain ⟨I, hi, V, hv, hs⟩ := hu'
  let S := hi.toFinset
  have hex (i : S) : ∃ (n : ℕ) (b : B n), (b : Set X).Nonempty ∧ (b : Set X) ⊆ V i.val := by
    obtain ⟨A, ha, hva⟩ := hb.2 (interior (V i.val)) isOpen_interior
      ⟨x i, mem_interior_iff_mem_nhds.mpr (hv i)⟩
    obtain ⟨n, hn⟩ := mem_iUnion.mp ha
    exact ⟨n, ⟨A, hn⟩, (hb.1 _ ha).2, hva.trans interior_subset⟩
  choose n b hn ht using hex
  refine ⟨⟨S, n⟩, b, ?_, fun y hy ↦ hs fun i hI ↦ ?_⟩
  · choose a ha using hn
    refine ⟨fun i ↦ if hi : i ∈ S then a ⟨i, hi⟩ else x i, mem_iInter.mpr fun i ↦ ?_⟩
    change (if hi : i.val ∈ S then a ⟨i, hi⟩ else x i) ∈ (b i).val
    rw [dite_eq_left i.property]
    exact ha i
  let j : S := ⟨i, hi.mem_toFinset.mpr hI⟩
  exact ht j (mem_iInter.mp hy j)

end TopologyByExample.SigmaLocallyFinitePiBase
