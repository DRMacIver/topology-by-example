/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Spaces.CWFrameBar
public import TopologyByExample.Spaces.CWFrameSphereY

/-!
# Identifying two of the five sphere classes

In the double cylinder the last two classes are both identified with the
class at the right end. The first, second and fourth classes form a basis
in the quotient. The third is minus the sum of the first two and twice
the fourth. These formulas hold over any commutative coefficient ring.

This file was written by Codex (OpenAI's AI model) working under the direction of David R. MacIver.
-/

public noncomputable section

namespace TopologyByExample.CWFrame

open FinitePoset.DoubleCylinder CWSquare.CylinderMV Function CategoryTheory

/-- The targets are simply connected, and their cylinders have connected overlap. -/
theorem simpleZ : SimplyConnectedSpace Z := by
  have := simpleS
  have := simpleY
  have := simpleA
  exact simplyConnected_doubleCylinder intoY fold

variable (R : Type) [CommRing R]

private theorem intoY_pair (x y : SingularHomology R S 2) :
    secondY R (singularHomologyMap R (continuousMap intoY) 2 (secondA R (x, y))) =
      Pi.single (3 : Fin 4) x + fun _ ↦ -y := by
  have h := pair_second R (edge (3 : Fin 4).castSucc) (edge 4) (by rfl) x y
  change singularHomologyMap R (continuousMap intoY) 2 (secondA R (x, y)) = _ at h
  rw [h, map_add, secondY_last, secondY_edge]

private theorem fold_pair (x y : SingularHomology R S 2) :
    singularHomologyMap R (continuousMap fold) 2 (secondA R (x, y)) = x + y := by
  rw [fold, pair_second, show continuousMap (OrderHom.id : S →o S) = ContinuousMap.id S from rfl,
    singularHomologyMap_id]
  rfl

private theorem intoY_injective (n : ℕ) :
    Injective (singularHomologyMap R (continuousMap intoY) n) := by
  by_cases h : n = 0
  · subst n
    have := simpleA
    exact injective_zero R _
  by_cases k : n = 2
  · subst n
    rw [injective_iff_map_eq_zero]
    intro a ha
    obtain ⟨⟨x, y⟩, rfl⟩ := (secondA R).surjective a
    have eq := intoY_pair R x y
    rw [ha, map_zero] at eq
    have hy : y = 0 := by simpa [Pi.single_apply] using congrFun eq 0
    have hx : x = 0 := by simpa [Pi.single_apply, hy, eq_comm] using congrFun eq 3
    rw [hx, hy]
    exact map_zero (secondA R)
  · have := vanishA R n (by omega) k
    exact injective_of_subsingleton _

/-- Injectivity on the overlap precludes an additional group in degree three. -/
theorem vanishZ (n : ℕ) (hn : 1 ≤ n) (hne : n ≠ 2) :
    Subsingleton (SingularHomology R Z n) := by
  cases n with
  | zero => omega
  | succ k =>
    have := vanishA R (k + 1) hn hne
    have := vanishY R (k + 1) hn hne
    have := vanishS R (k + 1) hn hne
    exact (cylinderSum intoY fold R k (intoY_injective R k)).symm.toEquiv.subsingleton

private def reduce (p : Fin 4 → SingularHomology R S 2) (c : SingularHomology R S 2) :
    Fin 3 → SingularHomology R S 2 :=
  ![p 0 - p 2, p 1 - p 2, p 3 + c - p 2 - p 2]

private theorem reduce_zero (a : SingularHomology R Y 2) (c : SingularHomology R S 2) :
    singularHomologyMap R (atLeft intoY fold) 2 a +
      singularHomologyMap R (atRight intoY fold) 2 c = 0 ↔ reduce R (secondY R a) c = 0 := by
  rw [exact_ends]
  constructor
  · rintro ⟨z, rfl, rfl⟩
    obtain ⟨⟨x, y⟩, rfl⟩ := (secondA R).surjective z
    rw [intoY_pair, fold_pair]
    funext i
    fin_cases i <;> simp [reduce]
    abel
  · intro h
    let p := secondY R a
    have h₀ : p 0 = p 2 := sub_eq_zero.mp (congrFun h 0)
    have h₁ : p 1 = p 2 := sub_eq_zero.mp (congrFun h 1)
    have h₂ : p 3 + c - p 2 - p 2 = 0 := congrFun h 2
    refine ⟨secondA R (p 3 - p 2, -p 2), (secondY R).injective ?_, ?_⟩
    · rw [intoY_pair]
      change _ = p
      funext i
      fin_cases i <;> simp [h₀, h₁]
    · rw [fold_pair]
      calc
        _ = c - (p 3 + c - p 2 - p 2) := by abel
        _ = c := by rw [h₂, sub_zero]

private def place :
    (Fin 3 → SingularHomology R S 2) →ₗ[R] (Fin 4 → SingularHomology R S 2) where
  toFun x := ![x 0, x 1, 0, x 2]
  map_add' x y := by funext i; fin_cases i <;> simp
  map_smul' a x := by funext i; fin_cases i <;> simp

private theorem reduce_place (x : Fin 3 → SingularHomology R S 2) :
    reduce R (place R x) 0 = x := by
  funext i
  fin_cases i <;> simp [reduce, place]

private def includeThree : (Fin 3 → SingularHomology R S 2) →ₗ[R] SingularHomology R Z 2 :=
  (singularHomologyMap R (atLeft intoY fold) 2).hom.comp
    ((secondY R).symm.toLinearMap.comp (place R))

private theorem includeThree_injective : Injective (includeThree R) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  have eq := (reduce_zero R ((secondY R).symm (place R x)) 0).mp (by
    rw [map_zero, add_zero]
    exact hx)
  rwa [LinearEquiv.apply_symm_apply, reduce_place] at eq

private theorem includeThree_reduce (a : SingularHomology R Y 2) (c : SingularHomology R S 2) :
    includeThree R (reduce R (secondY R a) c) = singularHomologyMap R (atLeft intoY fold) 2 a +
      singularHomologyMap R (atRight intoY fold) 2 c := by
  let b := (secondY R).symm (place R (reduce R (secondY R a) c))
  have h : reduce R (secondY R (b - a)) (-c) = 0 := by
    rw [map_sub, show secondY R b = _ from (secondY R).apply_symm_apply _]
    funext i
    fin_cases i <;> simp [reduce, place]
    abel
  have eq := (reduce_zero R (b - a) (-c)).mpr h
  rw [map_sub, map_neg, ← sub_eq_add_neg, ← sub_add_eq_sub_sub, sub_eq_zero] at eq
  exact eq

private theorem includeThree_surjective : Surjective (includeThree R) := by
  intro z
  obtain ⟨a, c, rfl⟩ := generated R intoY fold 1 (intoY_injective R 1) z
  exact ⟨_, includeThree_reduce R a c⟩

/-- Three independent sphere coordinates on the double cylinder. -/
def secondZ : SingularHomology R Z 2 ≃ₗ[R] (Fin 3 → SingularHomology R S 2) :=
  (LinearEquiv.ofBijective (includeThree R)
    ⟨includeThree_injective R, includeThree_surjective R⟩).symm

private theorem secondZ_v (i : Fin 4) (x : SingularHomology R S 2) :
    secondZ R (singularHomologyMap R (continuousMap (v i)) 2 x) =
      reduce R (Pi.single i x) 0 := by
  apply (secondZ R).symm.injective
  rw [LinearEquiv.symm_apply_apply]
  have eq := includeThree_reduce R (singularHomologyMap R (continuousMap (edge i.castSucc)) 2 x) 0
  rw [secondY_edge, map_zero, add_zero, push] at eq
  exact eq.symm

theorem secondZ_v0 (x : SingularHomology R S 2) :
    secondZ R (singularHomologyMap R (continuousMap (v 0)) 2 x) = Pi.single 0 x := by
  rw [secondZ_v]
  funext i
  fin_cases i <;> simp [reduce]

theorem secondZ_v1 (x : SingularHomology R S 2) :
    secondZ R (singularHomologyMap R (continuousMap (v 1)) 2 x) = Pi.single 1 x := by
  rw [secondZ_v]
  funext i
  fin_cases i <;> simp [reduce]

/-- The dependent class has weight minus two on the last coordinate. -/
theorem secondZ_v2 (x : SingularHomology R S 2) :
    secondZ R (singularHomologyMap R (continuousMap (v 2)) 2 x) = ![-x, -x, -x - x] := by
  rw [secondZ_v]
  funext i
  fin_cases i <;> simp [reduce]

theorem secondZ_v3 (x : SingularHomology R S 2) :
    secondZ R (singularHomologyMap R (continuousMap (v 3)) 2 x) = Pi.single 2 x := by
  rw [secondZ_v]
  funext i
  fin_cases i <;> simp [reduce]

end TopologyByExample.CWFrame
