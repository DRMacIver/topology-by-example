/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.Theorems.Condensed.OpenJoins
public import TopologyByExample.Theorems.Condensed.ClosedJoins
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# The ambient join of the reciprocal singletons

For a union of relatively open pieces the same join formula holds as for
open subobjects. In a Hausdorff space, a converging sequence missing its limit
has each term relatively open in its range. Its singleton subobjects thus join
to the condensation of that range.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

public section

open CategoryTheory TopologicalSpace Set Filter Topology unitInterval

universe u v

namespace TopologyByExample.CondensedTopology.Ordinary

/-- A family of subsets open in their union also gives an ambient subobject join. -/
theorem isLUB_pointSubobject_of_relative {X : CondensedSet.{u}} {ι : Type v}
    (U : ι → Set (condensedSetToTopCat.obj X))
    (hU : ∀ i, ∃ V, IsOpen V ∧ V ∩ (⋃ j, U j) = U i) :
    IsLUB (Set.range fun i ↦ pointSubobject (U i)) (pointSubobject (⋃ i, U i)) := by
  constructor
  · rintro _ ⟨i, rfl⟩
    exact (pointSubobject_le_iff _ _).mpr (subset_iUnion U i)
  · intro S hS
    let P := pointSubobject (⋃ i, U i)
    let f := condensedSetToTopCat.map P.arrow
    have hf (x) : f x ∈ ⋃ i, U i :=
      (factors_pointSubobject_iff _ P.arrow).mp (Subobject.factors_self P) x
    have ho (i) : IsOpen (f ⁻¹' U i) := by
      obtain ⟨V, hV, h⟩ := hU i
      rw [← h]
      have e : f ⁻¹' (V ∩ ⋃ i, U i) = f ⁻¹' V :=
        Set.ext fun x ↦ ⟨fun hx ↦ hx.1, fun hx ↦ ⟨hx, hf x⟩⟩
      rw [e]
      exact hV.preimage f.hom.continuous
    have he : (⋃ i, f ⁻¹' U i) = univ := by
      rw [← preimage_iUnion]
      exact eq_univ_of_forall hf
    have ht : (Subobject.pullback P.arrow).obj S = ⊤ := by
      apply top_unique
      rw [← pointSubobject_univ, ← he]
      apply (isLUB_pointSubobject_iUnion _ ho).2
      rintro _ ⟨i, rfl⟩
      dsimp only [f]
      rw [← pullback_pointSubobject]
      exact leOfHom ((Subobject.pullback P.arrow).map (homOfLE (hS (mem_range_self i))))
    apply Subobject.le_of_factors
    rw [← Category.id_comp P.arrow, ← factors_pullback_iff, ht]
    exact Subobject.top_factors _

variable {A : Type u} [TopologicalSpace A] [T2Space A]

/-- A sequence avoiding its limit has isolated values, even when values repeat. -/
theorem exists_open_inter_range_singleton {a : A} {x : ℕ → A}
    (hx : Tendsto x atTop (𝓝 a)) (h : ∀ n, a ≠ x n) (n : ℕ) :
    ∃ V, IsOpen V ∧ V ∩ Set.range x = {x n} := by
  obtain ⟨U, V, hU, hV, ha, hn, hd⟩ := t2_separation (h n)
  obtain ⟨N, hN⟩ := eventually_atTop.mp (hx.eventually (hU.mem_nhds ha))
  let s := (x '' Set.Iio N) \ {x n}
  have hs : s.Finite := ((Set.finite_Iio N).image x).sdiff
  refine ⟨V \ s, hV.sdiff hs.isClosed, Set.ext fun y ↦ ?_⟩
  constructor
  · rintro ⟨⟨hy, hs'⟩, m, rfl⟩
    have hm : m < N := lt_of_not_ge fun hm ↦ disjoint_left.mp hd (hN m hm) hy
    exact by_contra fun he ↦ hs' ⟨⟨m, hm, rfl⟩, he⟩
  · rintro rfl
    exact ⟨⟨hn, fun hs' ↦ hs'.2 rfl⟩, mem_range_self n⟩

/-- The least upper bound in all condensed subobjects is the range subspace, with
no extra limit point. -/
theorem isLUB_subspace_range {a : A} {x : ℕ → A}
    (hx : Tendsto x atTop (𝓝 a)) (h : ∀ n, a ≠ x n) :
    IsLUB (Set.range fun n ↦ subspace ({x n} : Set A)) (subspace (Set.range x)) := by
  let f : condensedSetToTopCat.obj (obj A) → A := (pointEquiv A).symm
  have hf : Continuous f := Kelleyfication.continuous_equiv.comp (recovery A).continuous
  let U (n : ℕ) := f ⁻¹' {x n}
  have he : (⋃ n, U n) = f ⁻¹' Set.range x := by
    rw [range_eq_iUnion x, preimage_iUnion]
  have e (W : Set A) : pointSubobject (f ⁻¹' W) = subspace W := by
    rw [pointSubobject_obj]
    rfl
  have ho (n) : ∃ V, IsOpen V ∧ V ∩ (⋃ i, U i) = U n := by
    obtain ⟨V, hV, hv⟩ := exists_open_inter_range_singleton hx h n
    refine ⟨f ⁻¹' V, hV.preimage hf, ?_⟩
    rw [he, ← preimage_inter, hv]
  have hl := isLUB_pointSubobject_of_relative U ho
  rw [he, e] at hl
  simpa only [U, e] using hl

/-- For the reciprocal singletons, the full subobject join omits zero. -/
theorem isLUB_subspace_reciprocal :
    IsLUB (Set.range fun n ↦ subspace (reciprocalSingleton n).carrier)
      (subspace (Set.range reciprocal)) :=
  isLUB_subspace_range (x := reciprocal) (a := 0)
    (tendsto_subtype_rng.mpr tendsto_one_div_add_atTop_nhds_zero_nat)
    zero_notMem_reciprocal

end TopologyByExample.CondensedTopology.Ordinary
