/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.AcyclicChains
import all TopologyByExample.Theorems.CompactHomologySupport

/-!
# Projection away from an acyclic factor

If Y is path connected with vanishing positive singular homology over R,
then projection from X × Y to X induces an isomorphism in every degree.
The inverse is induced by inclusion at any point of Y.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public noncomputable section

open CategoryTheory Function

namespace TopologyByExample.AcyclicFactor

universe u

variable (R : Type) [CommRing R] (X : Type u) [TopologicalSpace X]
  {Y : Type u} [TopologicalSpace Y]

private theorem cycle (n : ℕ) (z : (concreteSingularChainComplex R X).cycles n) :
    Cycle n ((concreteSingularChainComplex R X).iCycles n z) := by
  cases n with
  | zero => trivial
  | succ m =>
    have he := (concreteSingularChainComplex R X).iCycles_d (m + 1) m
    rw [concreteSingularChainComplex_d_succ] at he
    exact congrArg (fun g ↦ g z) he

private theorem projection_section (y : Y) (n : ℕ) :
    RightInverse (singularHomologyMap R (incl X y) n).hom
      (singularHomologyMap R (ContinuousMap.fst : C(X × Y, X)) n).hom := by
  intro x
  change (singularHomologyMap R (incl X y) n ≫ singularHomologyMap R ContinuousMap.fst n) x = x
  rw [← singularHomologyMap_comp, show ContinuousMap.fst.comp (incl X y) =
    ContinuousMap.id X from rfl, singularHomologyMap_id]
  rfl

variable [PathConnectedSpace Y]
  (h : ∀ n : ℕ, 1 ≤ n → Subsingleton (SingularHomology R Y n))

include h

open CompactHomologySupport in
private theorem zero_of_projection (y : Y) (n : ℕ) (v : SingularHomology R (X × Y) n)
    (hv : singularHomologyMap R ContinuousMap.fst n v = 0) : v = 0 := by
  obtain ⟨z, hz⟩ :=
    (ModuleCat.epi_iff_surjective ((concreteSingularChainComplex R (X × Y)).homologyπ n)).mp
      inferInstance ((singularHomologyIsoConcrete R (X × Y) n).hom v)
  obtain ⟨c, hc⟩ := (map_zero_iff ContinuousMap.fst n v z hz).mp hv
  obtain ⟨P, -, hP⟩ := correction y h n
  let w := (concreteSingularChainComplex R (X × Y)).iCycles n z
  have he : concreteBoundary R (X × Y) n (P X w) =
      w - concreteMapChain R ((incl X y).comp ContinuousMap.fst) n w :=
    hP X w (cycle R _ n z)
  apply (ModuleCat.mono_iff_injective (singularHomologyIsoConcrete R (X × Y) n).hom).mp
    inferInstance
  rw [map_zero, ← hz, class_zero_iff]
  refine ⟨P X w + concreteMapChain R (incl X y) (n + 1) c, ?_⟩
  rw [map_add, he, boundary_map, hc, map_map, sub_add_cancel]

/-- Projection away from an acyclic factor induces a bijection in every degree. -/
theorem bijective (n : ℕ) :
    Bijective (singularHomologyMap R (ContinuousMap.fst : C(X × Y, X)) n) := by
  obtain ⟨y⟩ := (inferInstance : Nonempty Y)
  refine ⟨fun v w hv ↦ sub_eq_zero.mp (zero_of_projection R X h y n (v - w) ?_),
    (projection_section R X y n).surjective⟩
  rw [map_sub, hv, sub_self]

/-- The homology equivalence induced by the first projection. -/
def equiv (n : ℕ) : SingularHomology R (X × Y) n ≃ₗ[R] SingularHomology R X n :=
  LinearEquiv.ofBijective (singularHomologyMap R ContinuousMap.fst n).hom (bijective R X h n)

/-- The inverse is induced by the section at any point of the second factor. -/
theorem equiv_symm_apply (n : ℕ) (y : Y) (v : SingularHomology R X n) :
    (equiv R X h n).symm v = singularHomologyMap R (incl X y) n v := by
  apply (equiv R X h n).injective
  rw [LinearEquiv.apply_symm_apply]
  exact (projection_section R X y n v).symm

end TopologyByExample.AcyclicFactor
