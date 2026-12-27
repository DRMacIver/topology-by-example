/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.CellLike.IntegralExtension
public import TopologyByExample.Theorems.CellLike.TrianglePower

/-!
# The integral test on the local pieces of a resolution

Point inclusions in a simplex times a finite power of the
integral triangle classifier have the parametric extension
property. This conclusion also passes to retracts.
This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

open CategoryTheory CategoryTheory.ConcreteCategory Simplicial Function

namespace TopologyByExample.CellLike

open MonoidalCategory CartesianMonoidalCategory

namespace Adams.Tower

variable {m : ℕ} (T : Tower m) (hm : 2 ≤ m) {I : Type} [Finite I]

include hm

theorem triangle_power (x : Simplex 0 ⟶ KTwo (I → ℤ)) : Good T.target x := by
  rw [KTwo.unique x]
  exact KTwo.good_power (T.moves hm) (T.triangle_integral hm _) I

theorem triangle_product (n : ℕ) (x : Simplex 0 ⟶ Simplex n ⊗ KTwo (I → ℤ)) :
    Good T.target x := by
  have := point_mono x
  apply (joint_product _ _).charts.good (T.triangle_power hm (KTwo.pt _)) (T.moves hm)
  exact T.point_simplex hm _ _

theorem triangle_retract {n : ℕ} {Y : SSet.{0}}
    (i : Y ⟶ Simplex n ⊗ KTwo (I → ℤ)) (r : Simplex n ⊗ KTwo (I → ℤ) ⟶ Y)
    (hr : i ≫ r = 𝟙 _) (x : Simplex 0 ⟶ Y) : Good T.target x :=
  (T.triangle_product hm n (x ≫ i)).retract r hr

end Adams.Tower

end TopologyByExample.CellLike
