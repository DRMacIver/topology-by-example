/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CurveTestsPower

/-!
# Testing homotopy groups on compact subsets

A loop and a nullhomotopy of its power have compact combined image.
The power test packages them into one map on a compact domain, which
factors through any subspace containing its image.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set

namespace TopologyByExample

universe u

private theorem factors {X : Type u} [TopologicalSpace X]
    {P : ∀ Y : Type u, TopologicalSpace Y → Prop}
    (h : ∀ K : Set X, IsCompact K → ∃ S : Set X, K ⊆ S ∧ P S inferInstance) :
    CurveTests.Factors P X := by
  intro A _ _ _ _ _ f
  obtain ⟨S, hs, ht⟩ := h (range f) (isCompact_range f.continuous)
  have hm (a : A) : f a ∈ S := hs (mem_range_self a)
  let g : C(A, S) := ⟨fun a ↦ ⟨f a, hm a⟩, f.continuous.subtype_mk hm⟩
  exact ⟨S, inferInstance, ht, g, ContinuousMap.subtypeVal S, .refl f⟩

/-- A higher homotopy class can be tested in a subspace containing a compact image. -/
theorem aspherical_of_compact_support {X : Type*} [TopologicalSpace X]
    (h : ∀ K : Set X, IsCompact K → ∃ S : Set X, K ⊆ S ∧ AsphericalSpace S) :
    AsphericalSpace X := by
  have hf : CurveTests.Factors @AsphericalSpace X := factors (P := @AsphericalSpace) h
  refine ⟨fun x n hn ↦ ?_⟩
  obtain ⟨j, rfl⟩ := Nat.exists_eq_succ_of_ne_zero (show n ≠ 0 by omega)
  exact hf.homotopy j (fun _ _ ht y ↦ ht.out y _ hn) x

/-- The fundamental groups are torsion-free if every compact subset lies
in a subspace whose fundamental groups are torsion-free. -/
theorem torsionFree_of_compact_support {X : Type*} [TopologicalSpace X]
    (h : ∀ K : Set X, IsCompact K → ∃ S : Set X, K ⊆ S ∧ TorsionFreeFundamentalGroupSpace S) :
    TorsionFreeFundamentalGroupSpace X := by
  have hf : CurveTests.Factors @TorsionFreeFundamentalGroupSpace X :=
    factors (P := @TorsionFreeFundamentalGroupSpace) h
  exact ⟨fun x a n hn ↦ hf.power n hn (fun _ _ ht y b ↦ ht.out y b n hn) x a⟩

end TopologyByExample
