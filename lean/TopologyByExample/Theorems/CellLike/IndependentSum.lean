/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.SimpleTransfer
public import TopologyByExample.Theorems.CellLike.Split
public import Mathlib.LinearAlgebra.Basis.VectorSpace

/-!
# Combining independent families

Join two independent families when their spans are disjoint
in each degree. We also record the reverse transport of the
basis assertion to a product of square-free families.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

open Finset

theorem basis_sum_zero {V I : Type*} [AddCommGroup V] [Module F V]
    (B : Module.Basis I F V) {s : Finset I} (h : ∑ i ∈ s, B i = 0) : s = ∅ := by
  classical
  by_contra he
  obtain ⟨i, hi⟩ := ne_empty_iff_nonempty.mp he
  have hv := congrArg (B.coord i) h
  rw [map_sum, map_zero, sum_eq_single_of_mem i hi] at hv
  · simp [Module.Basis.coord_apply] at hv
  · intro j _ hj
    simp [Module.Basis.coord_apply, hj]

namespace Family

variable {X : SSet.{0}} {I J : Type*} {p : ℕ}
  (U : Family X I) (V : Family X J)

theorem span_joint (p : ℕ) : (U.joint V).span p = U.span p ⊔ V.span p := by
  apply le_antisymm
  · apply span_le
    rintro (i | j) h
    · exact (le_sup_left : U.span p ≤ U.span p ⊔ V.span p) (U.val_mem_of h)
    · exact (le_sup_right : V.span p ≤ U.span p ⊔ V.span p) (V.val_mem_of h)
  · exact sup_le (span_le fun i hi ↦ (U.joint V).val_mem_of (i := .inl i) hi)
      (span_le fun j hj ↦ (U.joint V).val_mem_of (i := .inr j) hj)

theorem joint_independent (hu : U.Independent p) (hv : V.Independent p)
    (he : Disjoint (U.span p) (V.span p)) : (U.joint V).Independent p := by
  intro s hs h
  obtain ⟨⟨t, u⟩, rfl⟩ := (splitFinset I J).surjective s
  change (U.joint V).At p (t.disjSum u) at hs
  have ht : U.At p t := fun i hi ↦ hs (.inl i) (inl_mem_disjSum.mpr hi)
  have hu' : V.At p u := fun i hi ↦ hs (.inr i) (inr_mem_disjSum.mpr hi)
  have e : U.total t + V.total u = 0 :=
    (sum_disjSum t u (U.joint V).val).symm.trans h
  have eq := eq_of_sum_zero e
  have hz := (Submodule.disjoint_def.mp he) _ (⟨t, ht, rfl⟩ : U.total t ∈ U.span p)
    (⟨u, hu', eq.symm⟩ : U.total t ∈ V.span p)
  rw [hu ht hz, hv hu' (eq.symm.trans hz)]
  rfl

theorem simple_of_joint (h : (U.joint V).simple.Basis) : (U.simple.times V.simple).Basis :=
  h.transport (splitFinset _ _) (U.split_degree V) (U.split_val V)

end Family

end TopologyByExample.CellLike
