/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.WeaklySigmaDiscrete
public import Mathlib.Topology.Compactification.OnePoint.Basic
import Mathlib.Tactic.TypeStar

/-!
# Discrete covers of one-point compactifications

Putting infinity first in the decomposition preserves closedness of all
finite initial segments.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

open Set Topology

namespace TopologyByExample

variable {X : Type*} [TopologicalSpace X]

private def addInfinity (D : ℕ → Set X) : ℕ → Set (OnePoint X)
  | 0 => {OnePoint.infty}
  | n + 1 => OnePoint.some '' D n

private theorem discrete_addInfinity {D : ℕ → Set X} (h : ∀ n, IsDiscrete (D n)) :
    ∀ n, IsDiscrete (addInfinity D n)
  | 0 => subsingleton_singleton.isDiscrete
  | n + 1 => (h n).image OnePoint.isOpenEmbedding_coe.isEmbedding.isInducing

omit [TopologicalSpace X] in
private theorem cover_addInfinity {D : ℕ → Set X} (h : (⋃ n, D n) = univ) :
    (⋃ n, addInfinity D n) = univ := by
  refine eq_univ_of_forall ?_
  rintro (_ | x)
  · exact mem_iUnion.mpr ⟨0, rfl⟩
  obtain ⟨n, hn⟩ := mem_iUnion.mp (h.symm ▸ mem_univ x : x ∈ ⋃ n, D n)
  exact mem_iUnion.mpr ⟨n + 1, mem_image_of_mem _ hn⟩

omit [TopologicalSpace X] in
private theorem initial_addInfinity (D : ℕ → Set X) (n : ℕ) :
    (⋃ i < n + 1, addInfinity D i) =
      insert OnePoint.infty (OnePoint.some '' (⋃ i < n, D i)) := by
  induction n with
  | zero => simp [addInfinity]
  | succ n ih =>
    rw [biUnion_lt_succ, ih, biUnion_lt_succ, image_union, insert_union]
    rfl

/-- A decomposition into countably many discrete pieces extends across infinity. -/
theorem SigmaDiscreteSpace.onePoint_iff :
    SigmaDiscreteSpace (OnePoint X) ↔ SigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ of_injective OnePoint.continuous_coe OnePoint.coe_injective, fun h ↦ ?_⟩
  obtain ⟨D, he, hd⟩ := h.out
  exact ⟨addInfinity D, cover_addInfinity he, discrete_addInfinity hd⟩

/-- Weak σ-discreteness is preserved and reflected by the one-point compactification. -/
theorem WeaklySigmaDiscreteSpace.onePoint_iff :
    WeaklySigmaDiscreteSpace (OnePoint X) ↔ WeaklySigmaDiscreteSpace X := by
  refine ⟨fun _ ↦ of_injective OnePoint.continuous_coe OnePoint.coe_injective, fun h ↦ ?_⟩
  obtain ⟨D, hd, hc, he⟩ := h.out
  refine ⟨addInfinity D, discrete_addInfinity hd, ?_, cover_addInfinity he⟩
  rintro (_ | n)
  · simp
  rw [initial_addInfinity, OnePoint.isClosed_iff_of_mem (mem_insert _ _)]
  rw [← singleton_union, preimage_union, preimage_image_eq _ OnePoint.coe_injective,
    preimage_eq_empty_iff.mpr (disjoint_left.mpr fun _ hx ⟨y, hy⟩ ↦
      OnePoint.coe_ne_infty y (hy.trans hx)), empty_union]
  exact hc n

end TopologyByExample
