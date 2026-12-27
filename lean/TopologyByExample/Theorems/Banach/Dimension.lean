/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Finsupp.LinearCombination
public import Mathlib.Basic.Real.Basic

/-!
# Finite-dimensional tests for real vector spaces

These criteria convert between spanning by finite sets, parametrization
by finitely many real scalars, and finite samples with arbitrary assigned
values. They also apply to subspaces without a completeness assumption.

This file was written by Codex (OpenAI's AI model) working under the direction
of David R. MacIver.
-/

public section

open Set Function Module

namespace TopologyByExample.Banach

variable {E : Type*} [AddCommGroup E] [Module ℝ E]

/-- A finite-dimensional space is exactly a linear image of a finite power
of the line. -/
theorem finiteDimensional_iff_real_image :
    FiniteDimensional ℝ E ↔ ∃ n : ℕ, ∃ f : (Fin n → ℝ) → E,
      (∀ x y, f (x + y) = f x + f y) ∧ (∀ (r : ℝ) x, f (r • x) = r • f x) ∧ Surjective f := by
  constructor
  · intro h
    let e := (Module.finBasis ℝ E).equivFun.symm
    exact ⟨_, e, map_add e, map_smul e, e.surjective⟩
  rintro ⟨n, f, ha, hs, hf⟩
  let g : (Fin n → ℝ) →ₗ[ℝ] E := ⟨⟨f, ha⟩, hs⟩
  exact FiniteDimensional.of_surjective g hf

/-- A finite-dimensional space has a finite spanning family and conversely. -/
theorem finiteDimensional_iff_spanning_family :
    FiniteDimensional ℝ E ↔ ∃ (n : ℕ) (v : Fin n → E),
      ∀ x : E, ∃ c : Fin n → ℝ, x = ∑ i, c i • v i := by
  constructor
  · intro h
    let b := Module.finBasis ℝ E
    exact ⟨_, b, fun x ↦ ⟨b.equivFun x, (b.sum_repr x).symm⟩⟩
  rintro ⟨n, v, hv⟩
  have h : Submodule.span ℝ (range v) = ⊤ := by
    refine Submodule.eq_top_iff'.mpr fun x ↦ ?_
    obtain ⟨c, hc⟩ := hv x
    exact (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨c, hc.symm⟩
  exact Module.Finite.of_fg_top ⟨(finite_range v).toFinset, by simpa using h⟩

/-- A version without an enumeration of the finite set. -/
theorem infiniteDimensional_iff_outside_finset :
    (¬ FiniteDimensional ℝ E) ↔ ∀ F : Finset E,
      ∃ y : E, ∀ c : F → ℝ, y ≠ ∑ v : F, c v • v.val := by
  classical
  constructor
  · intro hi F
    by_contra! h
    apply hi
    refine Module.Finite.of_fg_top ⟨F, Submodule.eq_top_iff'.mpr fun y ↦ ?_⟩
    rw [← Subtype.range_val (s := (F : Set E))]
    obtain ⟨c, hc⟩ := h y
    exact (Submodule.mem_span_range_iff_exists_fun ℝ).mpr ⟨c, hc.symm⟩
  intro h hi
  obtain ⟨F, hF⟩ := Module.Finite.fg_top (R := ℝ) (M := E)
  obtain ⟨y, hy⟩ := h F
  have hm : y ∈ Submodule.span ℝ (range (fun x : F ↦ x.val)) := by
    simp [hF]
  obtain ⟨c, hc⟩ := (Submodule.mem_span_range_iff_exists_fun ℝ).mp hm
  exact hy c hc.symm

/-- Independent prescription of any finite list of observations forces
infinite dimension. -/
theorem infiniteDimensional_of_surjective_pi
    (h : ∀ n : ℕ, ∃ f : E →ₗ[ℝ] (Fin n → ℝ), Surjective f) : ¬ FiniteDimensional ℝ E := by
  intro hf
  obtain ⟨f, hsurj⟩ := h (finrank ℝ E + 1)
  have := LinearMap.finrank_le_finrank_of_surjective (f := f) hsurj
  simp at this

end TopologyByExample.Banach
