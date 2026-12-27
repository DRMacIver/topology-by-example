/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SplitPowerQuiet
import Mathlib.Data.Set.Countable

/-!
# Assigning times to all the split coordinates

For a countable set of bases, its cuts and the digits require
only countably many tests. The remaining cuts are scheduled by
closed sets disjoint from the chosen bases.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

@[expose] public section

open Set Function Filter Topology TopologicalSpace

namespace TopologyByExample.SplitPower

open OpenProblems.Solutions.TbeOp0149

variable {Y C : Set Cantor}

theorem list_small (Y : Set Cantor) (hc : C.Countable) :
    ∃ u : ℕ → Coord Y, (∀ i, Sum.inl i ∈ range u) ∧
      ∀ v : Y, v.val ∈ C → Sum.inr v ∈ range u := by
  let A := range (Sum.inl : ℕ → Coord Y)
  let B : Set Y := Subtype.val ⁻¹' C
  have hb : B.Countable := hc.preimage Subtype.val_injective
  have h : (A ∪ Sum.inr '' B).Countable := (countable_range _).union (hb.image _)
  obtain ⟨u, hu⟩ := h.exists_eq_range ⟨_, Or.inl (mem_range_self 0)⟩
  refine ⟨u, fun i ↦ ?_, fun v hv ↦ ?_⟩
  · rw [← hu]
    exact Or.inl (mem_range_self i)
  rw [← hu]
  exact Or.inr (mem_image_of_mem _ hv)

theorem times (hl : LambdaPrime Y) (hc : C.Countable) :
    ∃ t : Coord Y → ℕ, ∀ p : Space Y, base p ∈ C → ∀ n : ℕ,
      ∀ᶠ q in 𝓝 p, ∀ j, t j ≤ n → q.val j = p.val j := by
  obtain ⟨F, hf, hd, hy⟩ := hl C hc
  obtain ⟨u, hu, hu'⟩ := list_small Y hc
  have ht (j : Coord Y) : ∃ m, j = u m ∨ ∃ v : Y, j = Sum.inr v ∧ v.val ∈ F m := by
    rcases j with i | v
    · obtain ⟨m, he⟩ := hu i
      exact ⟨m, Or.inl he.symm⟩
    by_cases hv : v.val ∈ C
    · obtain ⟨m, he⟩ := hu' v hv
      exact ⟨m, Or.inl he.symm⟩
    obtain ⟨m, hm⟩ := hy _ v.property hv
    exact ⟨m, Or.inr ⟨v, rfl, hm⟩⟩
  choose t ht using ht
  refine ⟨t, fun p hp n ↦ ?_⟩
  have h₁ := fixed_small ((finite_Iic n).image u) p
  have h₂ : ∀ᶠ q in 𝓝 p, ∀ m ∈ Iic n, ∀ v : Y, v.val ∈ F m → coord q v = coord p v :=
    (finite_Iic n).eventually_all.mpr fun m _ ↦
      fixed_cuts (hf m) (fun hm ↦ disjoint_left.mp (hd m) hm hp)
  filter_upwards [h₁, h₂] with q hq hq' j hj
  rcases ht j with he | ⟨v, he, hv⟩
  · exact hq j ⟨t j, hj, he.symm⟩
  rw [he]
  exact hq' _ hj v hv

end TopologyByExample.SplitPower
