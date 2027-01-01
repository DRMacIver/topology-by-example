/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.OpenSubobjects
public import Mathlib.Topology.Sets.Closeds
public import Mathlib.Topology.UnitInterval
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Intrinsic and ambient joins of closed subobjects

Closed subsets on the realisation give an order embedding into all condensed
subobjects. In the unit interval the closed join of the reciprocal integers
contains zero, whereas even the subobject of their set-theoretic union omits
zero. The closed join therefore differs from the ambient join. Meeting with
the singleton at zero also witnesses failure of the frame law for closed sets.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

open CategoryTheory TopologicalSpace Set Filter Topology unitInterval

universe u v

namespace TopologyByExample.CondensedTopology.Ordinary

/-- Closed subsets of the realisation as subobjects, ordered by inclusion. -/
def closedSubobject (X : CondensedSet.{u}) :
    Closeds (condensedSetToTopCat.obj X) ↪o Subobject X :=
  OrderEmbedding.ofMapLEIff
    (fun U : Closeds (condensedSetToTopCat.obj X) ↦ pointSubobject U.carrier)
    fun U V ↦ pointSubobject_le_iff U.carrier V.carrier

variable {A : Type u} [TopologicalSpace A]

/-- For a compactly generated space, the closed subobjects given by the point test
are exactly condensations of closed subspaces. -/
theorem range_closedSubobject_obj [CompactlyGeneratedSpace A] :
    Set.range (closedSubobject (obj A)) = Set.range (fun U : Closeds A ↦ subspace U.carrier) := by
  let e := (recovery A).trans (Kelleyfication.homeo A)
  ext S
  constructor
  · rintro ⟨U, rfl⟩
    exact ⟨⟨e.symm ⁻¹' U.carrier, U.isClosed.preimage e.symm.continuous⟩,
      (pointSubobject_obj U.carrier).symm⟩
  · rintro ⟨U, rfl⟩
    refine ⟨⟨e ⁻¹' U.carrier, U.isClosed.preimage e.continuous⟩, ?_⟩
    change pointSubobject (e ⁻¹' U.carrier) = _
    rw [pointSubobject_obj]
    rfl

/-- If an intrinsic join adds a point to the union, it cannot be the least upper bound in
the full subobject order. -/
theorem not_isLUB_subspace_of_mem_iSup {ι : Type v} (U : ι → Closeds A)
    {x : A} (hx : x ∈ ⨆ i, U i) (h : ∀ i, x ∉ U i) :
    ¬ IsLUB (Set.range fun i ↦ subspace (U i).carrier) (subspace (iSup U).carrier) := by
  intro he
  have hle : subspace (iSup U).carrier ≤ subspace (⋃ i, (U i).carrier) := by
    apply he.2
    rintro _ ⟨i, rfl⟩
    exact (subspace_le_iff _ _).mpr (subset_iUnion (fun i ↦ (U i).carrier) i)
  obtain ⟨i, hi⟩ := mem_iUnion.mp ((subspace_le_iff _ _).mp hle hx)
  exact h i hi

/-- In a T₁ space, a point added by a closed join witnesses failure of the frame law. -/
theorem inf_iSup_ne_of_mem_iSup [T1Space A] {ι : Type v} (U : ι → Closeds A)
    {x : A} (hx : x ∈ ⨆ i, U i) (h : ∀ i, x ∉ U i) :
    {x} ⊓ (⨆ i, U i) ≠ ⨆ i, ({x} : Closeds A) ⊓ U i := by
  have hb : (⨆ i, ({x} : Closeds A) ⊓ U i) ≤ ⊥ := by
    apply iSup_le
    intro i y hy
    have hyx : y = x := hy.1
    exact (h i (hyx ▸ hy.2)).elim
  intro he
  exact (show x ∉ (⊥ : Closeds A) from id)
    ((he.le.trans hb) (show x ∈ ({x} : Closeds A) ⊓ iSup U from ⟨rfl, hx⟩))

/-- The sequence of positive reciprocals in the interval. -/
def reciprocal (n : ℕ) : I :=
  ⟨1 / (n + 1 : ℝ), Nat.one_div_pos_of_nat.le,
    div_le_self zero_le_one (le_add_of_nonneg_left (Nat.cast_nonneg n))⟩

/-- The closed singleton at the `n`th positive reciprocal, starting with `1`. -/
def reciprocalSingleton (n : ℕ) : Closeds I := {reciprocal n}

/-- Zero belongs to the closed join of these singletons. -/
theorem zero_mem_iSup_reciprocal : (0 : I) ∈ ⨆ n, reciprocalSingleton n := by
  have ht : Tendsto reciprocal atTop (𝓝 0) :=
    tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat
  apply (iSup reciprocalSingleton).isClosed.mem_of_tendsto ht
  exact Eventually.of_forall fun n ↦
    le_iSup reciprocalSingleton n (show reciprocal n ∈ reciprocalSingleton n from rfl)

/-- No one of the reciprocal singletons contains zero. -/
theorem zero_notMem_reciprocal (n : ℕ) : (0 : I) ∉ reciprocalSingleton n := by
  intro h
  have he : (0 : I) = reciprocal n := h
  exact (Nat.one_div_pos_of_nat (α := ℝ) (n := n)).ne (congrArg Subtype.val he)

/-- The closed join of these singletons fails the ambient least-upper-bound property. -/
theorem not_isLUB_subspace_reciprocal :
    ¬ IsLUB (Set.range fun n ↦ subspace (reciprocalSingleton n).carrier)
      (subspace (iSup reciprocalSingleton).carrier) :=
  not_isLUB_subspace_of_mem_iSup _ zero_mem_iSup_reciprocal zero_notMem_reciprocal

/-- Intersection with zero does not distribute over this countable join of closed sets. -/
theorem inf_iSup_ne_reciprocal :
    {(0 : I)} ⊓ (⨆ n, reciprocalSingleton n) ≠
      ⨆ n, ({(0 : I)} : Closeds I) ⊓ reciprocalSingleton n :=
  inf_iSup_ne_of_mem_iSup _ zero_mem_iSup_reciprocal zero_notMem_reciprocal

end TopologyByExample.CondensedTopology.Ordinary
