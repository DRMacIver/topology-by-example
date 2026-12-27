/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.ComplexDynamics.EscapeLoops
public import TopologyByExample.Theorems.IndependentHomology
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.GroupTheory.Finiteness

/-!
# First homology of the escaping pairs

The circle sections exhibit a free summand of countably infinite rank,
for arbitrary nonzero commutative coefficients. In particular both the
integral and rational first homology fail to be finitely generated.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Function

namespace TopologyByExample

/-- Independent circles split off a countable free summand in first homology. -/
theorem split_first_homology_escape (R : Type) [CommRing R] :
    ∃ u : (ℕ →₀ R) →ₗ[R] SingularHomology R ↥(quadraticFilledJuliaGraphᶜ) 1,
    ∃ v : SingularHomology R ↥(quadraticFilledJuliaGraphᶜ) 1 →ₗ[R] (ℕ →₀ R),
      LeftInverse v u :=
  IndependentHomology.split R escapeWinding escapeWindingSection escapeWinding_homotopic_id
    escapeWinding_nullhomotopic eventually_escapeWinding_nullhomotopic le_rfl
    (singularHomologyCircleEquiv R).2.1

/-- First homology is infinitely generated over every nonzero commutative ring. -/
theorem not_finite_first_homology_escape (R : Type) [CommRing R] [Nontrivial R] :
    ¬ Module.Finite R (SingularHomology R ↥(quadraticFilledJuliaGraphᶜ) 1) := by
  obtain ⟨_, v, h⟩ := split_first_homology_escape R
  intro hf
  have hm := Module.Finite.of_surjective v h.surjective
  have : Finite ℕ := (Module.finite_finsupp_self_iff.mp hm).resolve_left (not_subsingleton R)
  exact not_finite ℕ

/-- None of the fundamental groups is finitely generated. -/
theorem not_fg_fundamental_group_escape (x : ↥(quadraticFilledJuliaGraphᶜ)) :
    ¬ Group.FG (FundamentalGroup _ x) := by
  intro hf
  obtain ⟨q, hq⟩ := escapeWinding_surjective x
  have hg := Group.fg_of_surjective (f := q) hq
  have hm : Module.Finite ℤ (ℕ →₀ ℤ) :=
    Module.Finite.iff_addGroup_fg.mpr (AddGroup.fg_iff_mul_fg.mpr hg)
  have : Finite ℕ := (Module.finite_finsupp_self_iff.mp hm).resolve_left (not_subsingleton ℤ)
  exact not_finite ℕ

end TopologyByExample
