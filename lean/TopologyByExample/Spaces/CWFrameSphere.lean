/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameBase

/-!
# The six-point sphere

Apply the sphere product splitting with the second factor a singleton.
The copy of the coefficient ring in degree zero shifts to degree two.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset FinitePoset.Pi1Cert.Examples

/-- The six-point sphere is simply connected. -/
public theorem simpleS : SimplyConnectedSpace S :=
  sphere_pi1Values.simplyConnected.mpr rfl

variable (R : Type) [CommRing R]

private def spherePoint (n : ℕ) :
    SingularHomology R S n ≃ₗ[R] SingularHomology R (S × Unit) n :=
  Homeomorph.singularHomologyEquiv R (Homeomorph.prodUnique S Unit).symm n

private theorem point_zero (n : ℕ) (hn : 1 ≤ n) :
    Subsingleton (SingularHomology R Unit n) :=
  contractible_singularHomology_subsingleton R hn

private def shift (n : ℕ) :
    SingularHomology R S (n + 2) ≃ₗ[R] SingularHomology R Unit n := by
  have := point_zero R (n + 2) (by omega)
  let : Unique (SingularHomology R Unit (n + 2)) := uniqueOfSubsingleton 0
  exact ((spherePoint R _).trans (SphereProduct.higher R Unit n)).trans LinearEquiv.uniqueProd

/-- A choice of generator for second homology. -/
public def secondS : SingularHomology R S 2 ≃ₗ[R] R :=
  (shift R 0).trans (pathConnectedSingularHomologyZeroEquiv R)

/-- The other positive homology groups vanish. -/
public theorem vanishS (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) :
    Subsingleton (SingularHomology R S n) := by
  match n with
  | 0 => omega
  | 1 =>
    have := point_zero R 1 le_rfl
    exact ((spherePoint R _).trans (SphereProduct.one R Unit)).toEquiv.subsingleton
  | k + 2 =>
    have := point_zero R k (by omega)
    exact (shift R k).toEquiv.subsingleton

end TopologyByExample.CWFrame
