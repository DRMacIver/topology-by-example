/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ConnectedCuts.Corrections
public import TopologyByExample.Theorems.ConnectedCuts.CompactCodes
public import Mathlib.Topology.MetricSpace.Polish
import Mathlib.Topology.GDelta.MetrizableSpace
import Mathlib.Algebra.BigOperators.Fin

/-!
# Polish parameters for the infinite-subspace generators

Within the compact set of subspace indicators, requiring an infinite
subspace amounts to deleting the countable set of finitely supported
indicators. Every element of the subgroup is a finite sum from this
Polish parameter space.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open Set Function

namespace TopologyByExample.ConnectedCuts.Boolean

open Conj5PolishCutSubgroup

/-- Indicators of infinite subspaces on the punctured space. -/
def generators : Set Bits := range code \ corrections

theorem code_generator {L : Flat} (hL : (L : Set V).Infinite) : code L ∈ generators := by
  refine ⟨mem_range_self L, fun hf ↦ ?_⟩
  have hz := subgroup_correction_zero (code_mem_subgroup hL) hf
  apply hL
  refine (Set.finite_singleton (0 : V)).subset fun x hx ↦ ?_
  change x = 0
  by_contra hn
  have he := congrFun hz (⟨x, hn⟩ : Coordinate)
  rw [code_apply, ite_eq_left (show (⟨x, hn⟩ : Coordinate).val ∈ L from hx)] at he
  exact one_ne_zero he

theorem generators_subset : generators ⊆ subgroup := by
  rintro _ ⟨⟨L, rfl⟩, h⟩
  exact code_mem_subgroup fun hf ↦ h (code_correction hf)

theorem generators_isGδ : IsGδ generators :=
  code_compact.isClosed.isGδ.inter corrections_countable.isGδ_compl

theorem bits_polish : PolishSpace Bits := by
  classical
  have : Countable Coordinate := inferInstance
  have : PolishSpace Scalar := inferInstance
  constructor

theorem generators_polish : PolishSpace generators := by
  have := bits_polish
  exact generators_isGδ.polishSpace

/-- Finite sums of indicators with a fixed number of summands. -/
def total (n : ℕ) (g : Fin n → generators) : Bits := ∑ i, (g i).val

theorem subgroup_sum {f : Bits} : f ∈ subgroup ↔ ∃ n, f ∈ range (total n) := by
  constructor
  · rintro ⟨g, hg, rfl⟩
    unfold fullSubgroup at hg
    induction hg using Submodule.span_induction with
    | mem x hx =>
      obtain ⟨L, rfl⟩ := hx
      refine ⟨1, fun _ ↦ ⟨code L.val, code_generator L.property⟩, ?_⟩
      simp [total, code]
    | zero => exact ⟨0, Fin.elim0, by simp [total]⟩
    | add x y _ _ hx hy =>
      obtain ⟨n, u, hu⟩ := hx
      obtain ⟨m, v, hv⟩ := hy
      refine ⟨n + m, Fin.append u v, ?_⟩
      rw [map_add, ← hu, ← hv]
      simp only [total, Fin.sum_univ_add, Fin.append_left, Fin.append_right]
    | smul c x _ hx =>
      rcases bit_cases c with rfl | rfl
      · exact ⟨0, Fin.elim0, by simp [total]⟩
      · rwa [one_smul]
  · rintro ⟨n, g, rfl⟩
    exact Submodule.sum_mem _ fun i _ ↦ generators_subset (g i).property

theorem subgroup_eq_iUnion : (subgroup : Set Bits) = ⋃ n, range (total n) :=
  Set.ext fun _ ↦ subgroup_sum.trans mem_iUnion.symm

end TopologyByExample.ConnectedCuts.Boolean
