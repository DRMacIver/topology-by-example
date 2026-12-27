/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.SpokedCircleRadial
public import TopologyByExample.Theorems.SimplexMaps
import TopologyByExample.Theorems.SingularHomologyMayerVietoris
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Singular homology of the spoked circle

Radial contraction is continuous on each prism over a singular simplex.
The resulting homotopy invariance shows that the core inclusion and
the angular projection induce inverse maps on singular homology.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory Topology
open scoped unitInterval

namespace TopologyByExample.SpokedCircle

variable (R : Type) [CommRing R]

/-- Angular projection followed by the core inclusion acts as the identity
on every singular homology group. -/
theorem singularHomologyMap_core_project (n : ℕ) :
    singularHomologyMap R (core.comp project) n = 𝟙 _ := by
  have hp : ContinuousGeneratedBy SimplexMaps.Simplex (radial 0) := by
    intro m c
    let _ := SimplexMaps.locallyPathConnected m
    exact (continuous_radial c.continuous).comp (continuous_const.prodMk continuous_id)
  have hc (m : ℕ) (c : C(SimplexMaps.Simplex m, Space)) :
      Continuous (fun p : I × SimplexMaps.Simplex m ↦ radial p.1 (c p.2)) := by
    let _ := SimplexMaps.locallyPathConnected m
    exact continuous_radial c.continuous
  have hi := SimplexMaps.homologyMap_homotopy R hp ContinuousGeneratedBy.id
    (fun p ↦ radial p.1 p.2) hc (fun _ ↦ rfl) radial_one n
  have he := SimplexMaps.homologyMap_homotopy R hp
    (core.comp project).continuous.continuousGeneratedBy
    (fun p ↦ core (project (radial p.1 p.2)))
    (fun m c ↦ (core.comp project).continuous.comp (hc m c)) radial_zero
    (fun x ↦ by rw [radial_one]; rfl) n
  exact he.symm.trans (hi.trans (SimplexMaps.homologyMap_id R n))

/-- The core inclusion and angular projection induce inverse maps on all
singular homology groups, with arbitrary commutative ring coefficients. -/
theorem singularHomologyMap_inverses (n : ℕ) :
    singularHomologyMap R core n ≫ singularHomologyMap R project n = 𝟙 _ ∧
      singularHomologyMap R project n ≫ singularHomologyMap R core n = 𝟙 _ := by
  rw [← singularHomologyMap_comp, ← singularHomologyMap_comp]
  exact ⟨singularHomologyMap_id R n, singularHomologyMap_core_project R n⟩

/-- The homology equivalence induced by the core inclusion. -/
def homologyEquiv (n : ℕ) : SingularHomology R A n ≃ₗ[R] SingularHomology R Space n :=
  (show SingularHomology R A n ≅ SingularHomology R Space n from
    ⟨singularHomologyMap R core n, singularHomologyMap R project n,
      (singularHomologyMap_inverses R n).1, (singularHomologyMap_inverses R n).2⟩).toLinearEquiv

/-- The homology is a copy of the coefficient ring in degrees zero and
one, and vanishes in all higher degrees. -/
theorem singularHomology :
    Nonempty (SingularHomology R Space 0 ≃ₗ[R] R) ∧
    Nonempty (SingularHomology R Space 1 ≃ₗ[R] R) ∧
    ∀ n : ℕ, 2 ≤ n → Subsingleton (SingularHomology R Space n) := by
  let e (n : ℕ) := (homologyEquiv R n).symm.trans
    (homotopyEquivSingularHomologyEquiv R
      (AddCircle.homeomorphCircle one_ne_zero).toHomotopyEquiv n)
  have ec := singularHomologyCircleEquiv R
  refine ⟨⟨(e 0).trans ec.1⟩, ⟨(e 1).trans ec.2.1⟩, fun n hn ↦ ?_⟩
  have := ec.2.2 n hn
  exact (e n).toEquiv.subsingleton

end TopologyByExample.SpokedCircle
