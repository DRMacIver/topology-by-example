/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CWComplexProperties
import TopologyByExample.Theorems.CWComplexExclusionsBase
import TopologyByExample.Theorems.SingularHomologyBase
import Mathlib.RingTheory.Noetherian.Basic
import TopologyByExample.Crosswalk.AssertDecl

/-!
# A homology obstruction from countably many retracts

The image of a torsion class under a constant map is zero. Projections onto
the individual retracts therefore separate the images of a torsion class,
forcing a strictly increasing chain of submodules in one degree.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver.
-/

public section

open Set Function CategoryTheory

namespace TopologyByExample.PilotPolyhedra

variable {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]

/-- A constant map factors through a point, whose homology is torsion-free. -/
private theorem const_kills_torsion (z : X) (d : ℕ) (x : SingularHomology ℤ X d)
    (k : ℕ) (hk : k ≠ 0) (hx : k • x = 0) :
    (singularHomologyMap ℤ (ContinuousMap.const X z) d).hom x = 0 := by
  let f := ContinuousMap.const X ()
  let g := ContinuousMap.const Unit z
  have hf : (singularHomologyMap ℤ f d).hom x = 0 :=
    (CWComplexes.subsingleton_torsionFreeHomology (X := Unit)).out d _ k hk
      (by rw [← map_nsmul, hx, map_zero])
  have he : ContinuousMap.const X z = g.comp f := rfl
  rw [he, singularHomologyMap_comp]
  change (singularHomologyMap ℤ g d).hom ((singularHomologyMap ℤ f d).hom x) = 0
  rw [hf, map_zero]

/-- If each projection retracts its own copy and collapses all others to points,
a nonzero torsion class in one copy prevents finite generation of total homology. -/
theorem not_finitelyGeneratedHomology_of_retracts
    (ht : ¬TorsionFreeHomologySpace X) (i : ℕ → C(X, Y)) (p : ℕ → C(Y, X))
    (hi : ∀ n, LeftInverse (p n) (i n))
    (hp : ∀ n m, n ≠ m → ∃ z : X, ∀ x, p n (i m x) = z) :
    ¬FinitelyGeneratedHomologySpace Y := by
  intro h
  apply ht
  refine ⟨fun d x k hk hx ↦ ?_⟩
  have := h.fg d
  let v : ℕ → SingularHomology ℤ Y d := fun m ↦ singularHomologyMap ℤ (i m) d x
  let S : ℕ →o Submodule ℤ (SingularHomology ℤ Y d) :=
    ⟨fun n ↦ Submodule.span ℤ (v '' Iio n),
      fun _ _ hle ↦ Submodule.span_mono (image_mono (Iio_subset_Iio hle))⟩
  obtain ⟨n, hn⟩ := monotone_stabilizes_iff_noetherian.mpr inferInstance S
  have hv : v n ∈ S n := by
    rw [hn (n + 1) (Nat.le_succ n)]
    exact Submodule.subset_span ⟨n, Nat.lt_succ_self n, rfl⟩
  have hle : S n ≤ LinearMap.ker (singularHomologyMap ℤ (p n) d).hom := by
    apply Submodule.span_le.mpr
    rintro _ ⟨m, hm, rfl⟩
    obtain ⟨z, hz⟩ := hp n m (ne_of_gt hm)
    have he : (p n).comp (i m) = ContinuousMap.const X z := ContinuousMap.ext hz
    change (singularHomologyMap ℤ (i m) d ≫ singularHomologyMap ℤ (p n) d) x = 0
    rw [← singularHomologyMap_comp, he]
    exact const_kills_torsion z d x k hk hx
  have hz := hle hv
  have he : (p n).comp (i n) = ContinuousMap.id X := ContinuousMap.ext (hi n)
  change (singularHomologyMap ℤ (i n) d ≫ singularHomologyMap ℤ (p n) d) x = 0 at hz
  rw [← singularHomologyMap_comp, he, singularHomologyMap_id] at hz
  exact hz

assert_standard_axioms not_finitelyGeneratedHomology_of_retracts

end TopologyByExample.PilotPolyhedra
