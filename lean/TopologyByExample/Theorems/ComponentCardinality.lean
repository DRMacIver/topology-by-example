/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.TinyBundle041
public import Mathlib.LinearAlgebra.Dimension.Constructions
import TopologyByExample.Theorems.SparseTwin022
import TopologyByExample.Theorems.FiniteComponentRange

/-!
# Counting path components and degree-zero generators

In a second countable T₀ space, continuum many connected components
already force continuum many path components. The same argument works
for every space whose cardinality is bounded by that of its component
set. It calculates the rank of zeroth singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public section

open Cardinal TopologicalSpace Function

namespace TopologyByExample

variable {X : Type} [TopologicalSpace X]

/-- Zeroth singular homology has one free generator per path component. -/
theorem rank_singularHomology_zero (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R X 0) = #(ZerothHomotopy X) :=
  (singularHomologyZeroEquivFinsupp R X).rank_eq.trans (rank_finsupp_self' R)

/-- Squeezing path components between points and components. -/
theorem mk_zerothHomotopy_eq_of_bounds {κ : Cardinal}
    (hu : #X ≤ κ) (hl : κ ≤ #(ConnectedComponents X)) :
    #(ZerothHomotopy X) = κ :=
  le_antisymm ((mk_le_of_surjective ZerothHomotopy.mk_surjective).trans hu)
    (hl.trans (mk_le_of_surjective ZerothHomotopy.toConnectedComponents_surjective))

/-- Infinitely many components obstruct finite generation of homology
without any separation or countability assumptions. -/
theorem not_fgHomology_of_infinite_connectedComponents [Infinite (ConnectedComponents X)] :
    ¬FinitelyGeneratedHomologySpace X := by
  intro h
  have := FiniteComponentRange.finite_of_finiteH0 ℤ (h.fg 0)
  have : Finite (ConnectedComponents X) :=
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  exact not_finite (ConnectedComponents X)

/-- The same obstruction applies to Euler characteristic zero. -/
theorem not_euler_of_infinite_connectedComponents [Infinite (ConnectedComponents X)] :
    ¬EulerCharacteristicZeroSpace X := by
  rintro ⟨_, _, h, _⟩
  have := FiniteComponentRange.finite_of_finiteH0 ℚ (h 0)
  have : Finite (ConnectedComponents X) :=
    Finite.of_surjective _ ZerothHomotopy.toConnectedComponents_surjective
  exact not_finite (ConnectedComponents X)

variable [SecondCountableTopology X] [T0Space X]

/-- In second countable T₀ spaces the presence of continuum many
different components determines the number of path components. -/
theorem mk_zerothHomotopy_of_cantor_components {e : (ℕ → Bool) → ConnectedComponents X}
    (he : Injective e) : #(ZerothHomotopy X) = 𝔠 := by
  apply mk_zerothHomotopy_eq_of_bounds cardinal_mk_le_continuum_of_secondCountable_t0
  simpa only [mk_arrow, lift_id, mk_bool, mk_nat, two_power_aleph0] using mk_le_of_injective he

/-- In this case degree-zero homology has rank continuum. -/
theorem rank_singularHomology_zero_of_cantor_components {e : (ℕ → Bool) → ConnectedComponents X}
    (he : Injective e) (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R X 0) = 𝔠 :=
  (rank_singularHomology_zero R).trans (mk_zerothHomotopy_of_cantor_components he)

/-- Surjecting continuously onto Cantor space forces continuum many
path components, without a choice of an embedded Cantor set. -/
theorem mk_zerothHomotopy_of_surjective_cantor {f : X → ℕ → Bool}
    (hf : Continuous f) (hs : Surjective f) : #(ZerothHomotopy X) = 𝔠 := by
  have hl : Surjective hf.connectedComponentsLift := by
    intro a
    obtain ⟨x, rfl⟩ := hs a
    exact ⟨ConnectedComponents.mk x, hf.connectedComponentsLift_apply_coe x⟩
  exact mk_zerothHomotopy_of_cantor_components (injective_surjInv hl)

/-- A map as above makes zeroth homology free of rank continuum. -/
theorem rank_singularHomology_zero_of_surjective_cantor {f : X → ℕ → Bool}
    (hf : Continuous f) (hs : Surjective f) (R : Type) [CommRing R] [Nontrivial R] :
    Module.rank R (SingularHomology R X 0) = 𝔠 :=
  (rank_singularHomology_zero R).trans (mk_zerothHomotopy_of_surjective_cantor hf hs)

end TopologyByExample
