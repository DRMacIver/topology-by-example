/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Crosswalk.AssertDecl
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Group

/-!
# The group with two squared commutator relations

The presentation has generators `a, h` with relations saying that `a` commutes with `h²`
and `a²` commutes with `h`. The pairs `(a, h²)` and `(a², h)` generate the two
vertex groups, each a copy of `ℤ × ℤ`. The edge group identifies the subgroups with
basis `(a², h²)`. The resulting presentation is torsion-free, and both generators
have infinite order.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

public section

namespace TopologyByExample.GroupCert.SquaredCommutatorAmalgam

open Monoid Multiplicative

/-- The two commutators `[a,h²]` and `[a²,h]`. -/
@[expose] def presentation : Pres := ⟨2, [[0, 2, 2, 1, 3, 3], [0, 0, 2, 1, 1, 3]]⟩

/-- The first generator. -/
@[expose] def a : presentation.Group := PresentedGroup.of (0 : Fin 2)

/-- The second generator. -/
@[expose] def h : presentation.Group := PresentedGroup.of (1 : Fin 2)

private theorem commutator_iff {G : Type*} [Group G] {x y : G} :
    x * y * x⁻¹ * y⁻¹ = 1 ↔ Commute x y := by
  rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul]
  rfl

/-- Define a homomorphism by the images of the two generators. -/
@[expose] def lift {G : Type*} [Group G] (x y : G) (h₁ : Commute x (y ^ 2))
    (h₂ : Commute (x ^ 2) y) : presentation.Group →* G :=
  PresentedGroup.toGroup (f := ![x, y]) (by
    rintro _ ⟨r, hr, rfl⟩
    change r ∈ [[0, 2, 2, 1, 3, 3], [0, 0, 2, 1, 1, 3]] at hr
    change FreeGroup.lift ![x, y] (evalWord 2 r) = 1
    have l0 : letter 2 0 = FreeGroup.of (0 : Fin 2) := rfl
    have l1 : letter 2 1 = (FreeGroup.of (0 : Fin 2))⁻¹ := rfl
    have l2 : letter 2 2 = FreeGroup.of (1 : Fin 2) := rfl
    have l3 : letter 2 3 = (FreeGroup.of (1 : Fin 2))⁻¹ := rfl
    simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
    rcases hr with rfl | rfl <;>
      simp only [evalWord_cons, evalWord_nil, map_mul, map_inv, l0, l1, l2, l3,
        FreeGroup.lift_apply_of, Matrix.cons_val_zero, Matrix.cons_val_one, mul_one]
    · calc
        x * (y * (y * (x⁻¹ * (y⁻¹ * y⁻¹)))) =
          x * y ^ 2 * x⁻¹ * (y ^ 2)⁻¹ := by simp only [pow_two]; group
        _ = 1 := commutator_iff.mpr h₁
    · calc
        x * (x * (y * (x⁻¹ * (x⁻¹ * y⁻¹)))) =
          x ^ 2 * y * (x ^ 2)⁻¹ * y⁻¹ := by simp only [pow_two]; group
        _ = 1 := commutator_iff.mpr h₂)

/-- The lift sends the first generator to its specified image. -/
@[simp] theorem lift_a {G : Type*} [Group G] (x y : G) (h₁ : Commute x (y ^ 2))
    (h₂ : Commute (x ^ 2) y) : lift x y h₁ h₂ a = x :=
  PresentedGroup.toGroup.of _

/-- The lift sends the second generator to its specified image. -/
@[simp] theorem lift_h {G : Type*} [Group G] (x y : G) (h₁ : Commute x (y ^ 2))
    (h₂ : Commute (x ^ 2) y) : lift x y h₁ h₂ h = y :=
  PresentedGroup.toGroup.of _

private theorem elem0 : presentation.elem [0] = a :=
  presentation.elem_gen (s := 0) (by decide)

private theorem elem1 : presentation.elem [1] = a⁻¹ :=
  presentation.elem_gen_inv (s := 0) (by decide)

private theorem elem2 : presentation.elem [2] = h :=
  presentation.elem_gen (s := 1) (by decide)

private theorem elem3 : presentation.elem [3] = h⁻¹ :=
  presentation.elem_gen_inv (s := 1) (by decide)

/-- The first defining relation of the presentation. -/
theorem commute_a_h_sq : Commute a (h ^ 2) := by
  have hr : presentation.elem [0, 2, 2, 1, 3, 3] = 1 :=
    PresentedGroup.one_of_mem ⟨_, by decide, rfl⟩
  change presentation.elem ([0] ++ [2] ++ [2] ++ [1] ++ [3] ++ [3]) = 1 at hr
  simp only [Pres.elem_append, elem0, elem1, elem2, elem3] at hr
  apply commutator_iff.mp
  convert hr using 1
  simp only [pow_two]
  group

/-- The second defining relation of the presentation. -/
theorem commute_a_sq_h : Commute (a ^ 2) h := by
  have hr : presentation.elem [0, 0, 2, 1, 1, 3] = 1 :=
    PresentedGroup.one_of_mem ⟨_, by decide, rfl⟩
  change presentation.elem ([0] ++ [0] ++ [2] ++ [1] ++ [1] ++ [3]) = 1 at hr
  simp only [Pres.elem_append, elem0, elem1, elem2, elem3] at hr
  apply commutator_iff.mp
  convert hr using 1
  simp only [pow_two]
  group

/-- The rank-two free abelian group, written multiplicatively. -/
abbrev Lattice := Multiplicative (ℤ × ℤ)

/-- The two edge inclusions double the first or the second coordinate, respectively. -/
@[expose] def inclusions (i : Bool) : Lattice →* Lattice where
  toFun p := Multiplicative.ofAdd (if i then (p.toAdd.1, 2 * p.toAdd.2)
      else (2 * p.toAdd.1, p.toAdd.2))
  map_one' := by cases i <;> rfl
  map_mul' p q := by
    apply Multiplicative.toAdd.injective
    cases i
    · change (2 * (p.toAdd.1 + q.toAdd.1), p.toAdd.2 + q.toAdd.2) =
        (2 * p.toAdd.1 + 2 * q.toAdd.1, p.toAdd.2 + q.toAdd.2)
      rw [mul_add]
    · change (p.toAdd.1 + q.toAdd.1, 2 * (p.toAdd.2 + q.toAdd.2)) =
        (p.toAdd.1 + q.toAdd.1, 2 * p.toAdd.2 + 2 * q.toAdd.2)
      rw [mul_add]

/-- Both edge homomorphisms are injective. -/
theorem inclusions_injective (i : Bool) : Function.Injective (inclusions i) := by
  intro p q hpq
  apply Multiplicative.toAdd.injective
  have he := congrArg Multiplicative.toAdd hpq
  cases i
  · change (2 * p.toAdd.1, p.toAdd.2) = (2 * q.toAdd.1, q.toAdd.2) at he
    have hm := congrArg Prod.fst he
    have hn := congrArg Prod.snd he
    exact Prod.ext (by omega) hn
  · change (p.toAdd.1, 2 * p.toAdd.2) = (q.toAdd.1, 2 * q.toAdd.2) at he
    have hm := congrArg Prod.fst he
    have hn := congrArg Prod.snd he
    exact Prod.ext hm (by omega)

/-- The amalgam of two rank-two free abelian groups over their indicated subgroups. -/
abbrev Model := PushoutI (G := fun _ : Bool ↦ Lattice) inclusions

private abbrev ofLattice (i : Bool) : Lattice →* Model := PushoutI.of (φ := inclusions) i

private def e₁ : Lattice := Multiplicative.ofAdd (1, 0)
private def e₂ : Lattice := Multiplicative.ofAdd (0, 1)

private def A : Model := ofLattice false e₁
private def H : Model := ofLattice true e₂

private theorem of_true_e₁ : (ofLattice true e₁ : Model) = A ^ 2 := by
  rw [A, ← map_pow]
  change ofLattice true (inclusions true e₁) = ofLattice false (inclusions false e₁)
  rw [PushoutI.of_apply_eq_base, PushoutI.of_apply_eq_base]

private theorem of_false_e₂ : (ofLattice false e₂ : Model) = H ^ 2 := by
  rw [H, ← map_pow]
  change ofLattice false (inclusions false e₂) = ofLattice true (inclusions true e₂)
  rw [PushoutI.of_apply_eq_base, PushoutI.of_apply_eq_base]

private def toModel : presentation.Group →* Model :=
  lift A H
    (by rw [← of_false_e₂]; exact (Commute.all e₁ e₂).map (ofLattice false))
    (by rw [← of_true_e₁]; exact (Commute.all e₁ e₂).map (ofLattice true))

private def latticeHom {G : Type*} [Group G] {x y : G} (hx : Commute x y) : Lattice →* G where
  toFun p := x ^ p.toAdd.1 * y ^ p.toAdd.2
  map_one' := by change x ^ (0 : ℤ) * y ^ (0 : ℤ) = 1; simp
  map_mul' p q := by
    change x ^ (p.toAdd.1 + q.toAdd.1) * y ^ (p.toAdd.2 + q.toAdd.2) =
      (x ^ p.toAdd.1 * y ^ p.toAdd.2) * (x ^ q.toAdd.1 * y ^ q.toAdd.2)
    simp only [zpow_add, mul_assoc]
    rw [← mul_assoc (x ^ q.toAdd.1), (hx.zpow_zpow q.toAdd.1 p.toAdd.2).eq, mul_assoc]

private theorem latticeHom_e₁ {G : Type*} [Group G] {x y : G} (hx : Commute x y) :
    latticeHom hx e₁ = x := by
  change x ^ (1 : ℤ) * y ^ (0 : ℤ) = x
  simp

private theorem latticeHom_e₂ {G : Type*} [Group G] {x y : G} (hx : Commute x y) :
    latticeHom hx e₂ = y := by
  change x ^ (0 : ℤ) * y ^ (1 : ℤ) = y
  simp

private def fromFactors : Bool → Lattice →* presentation.Group
  | false => latticeHom commute_a_h_sq
  | true => latticeHom commute_a_sq_h

private theorem fromFactors_glue (i : Bool) :
    (fromFactors i).comp (inclusions i) = (fromFactors false).comp (inclusions false) := by
  cases i
  · rfl
  · apply MonoidHom.ext
    intro p
    change (a ^ (2 : ℕ)) ^ p.toAdd.1 * h ^ (2 * p.toAdd.2) =
      a ^ (2 * p.toAdd.1) * (h ^ (2 : ℕ)) ^ p.toAdd.2
    change (a ^ (2 : ℤ)) ^ p.toAdd.1 * h ^ (2 * p.toAdd.2) =
      a ^ (2 * p.toAdd.1) * (h ^ (2 : ℤ)) ^ p.toAdd.2
    rw [← zpow_mul, ← zpow_mul]

private def fromModel : Model →* presentation.Group :=
  PushoutI.lift fromFactors _ fromFactors_glue

private theorem to_a : toModel a = A := lift_a ..
private theorem to_h : toModel h = H := lift_h ..

private theorem from_a : fromModel A = a := by
  rw [A, fromModel, PushoutI.lift_of]
  exact latticeHom_e₁ commute_a_h_sq

private theorem from_h : fromModel H = h := by
  rw [H, fromModel, PushoutI.lift_of]
  exact latticeHom_e₂ commute_a_sq_h

private theorem lattice_decomp (p : Lattice) : p = e₁ ^ p.toAdd.1 * e₂ ^ p.toAdd.2 := by
  apply Multiplicative.toAdd.injective
  rw [e₁, e₂, ← ofAdd_zsmul, ← ofAdd_zsmul]
  change p.toAdd = p.toAdd.1 • (1, 0) + p.toAdd.2 • (0, 1)
  rcases p.toAdd with ⟨m, n⟩
  change (m, n) = (m • (1 : ℤ) + n • 0, m • (0 : ℤ) + n • 1)
  simp

private theorem left_inverse : Function.LeftInverse fromModel toModel := by
  have he : fromModel.comp toModel = MonoidHom.id _ := by
    apply PresentedGroup.ext
    intro i
    fin_cases i
    · change fromModel (toModel a) = a
      rw [to_a, from_a]
    · change fromModel (toModel h) = h
      rw [to_h, from_h]
  exact DFunLike.congr_fun he

private theorem right_inverse : Function.RightInverse fromModel toModel := by
  have he : toModel.comp fromModel = MonoidHom.id _ := by
    apply PushoutI.hom_ext_nonempty
    intro i
    apply MonoidHom.ext
    intro p
    change toModel (fromModel (ofLattice i p)) = ofLattice i p
    have hp := congrArg (ofLattice i) (lattice_decomp p)
    rw [map_mul, map_zpow, map_zpow] at hp
    rw [hp]
    simp only [map_mul, map_zpow]
    cases i
    · change toModel (fromModel A) ^ p.toAdd.1 *
          toModel (fromModel (ofLattice false e₂)) ^ p.toAdd.2 =
        A ^ p.toAdd.1 * (ofLattice false e₂) ^ p.toAdd.2
      rw [of_false_e₂, map_pow, map_pow, from_a, from_h, to_a, to_h]
    · change toModel (fromModel (ofLattice true e₁)) ^ p.toAdd.1 *
          toModel (fromModel H) ^ p.toAdd.2 =
        (ofLattice true e₁) ^ p.toAdd.1 * H ^ p.toAdd.2
      rw [of_true_e₁, map_pow, map_pow, from_a, from_h, to_a, to_h]
  exact DFunLike.congr_fun he

/-- The two-relator presentation is the indicated amalgam of lattices. -/
def amalgamEquiv : presentation.Group ≃* Model where
  toFun := toModel
  invFun := fromModel
  left_inv := left_inverse
  right_inv := right_inverse
  map_mul' := toModel.map_mul

private theorem model_torsionFree : IsMulTorsionFree Model :=
  TopologyByExample.GroupTheory.PushoutI.isMulTorsionFree inclusions_injective

/-- The two-relator presentation has no nontrivial elements of finite order. -/
theorem torsionFree : TorsionFree presentation.Group := by
  let _ := model_torsionFree
  exact TorsionFree.of_mulEquiv amalgamEquiv
    (fun g n hn hg => (pow_eq_one_iff_left hn).mp hg)

/-- The first generator is nontrivial. -/
theorem a_ne_one : a ≠ 1 := by
  intro ha
  have he := congrArg toModel ha
  rw [to_a, map_one] at he
  apply (show e₁ ≠ (1 : Lattice) by decide)
  exact PushoutI.of_injective inclusions_injective false
    (he.trans (map_one (PushoutI.of (φ := inclusions) false)).symm)

/-- The second generator is nontrivial. -/
theorem h_ne_one : h ≠ 1 := by
  intro hh
  have he := congrArg toModel hh
  rw [to_h, map_one] at he
  apply (show e₂ ≠ (1 : Lattice) by decide)
  exact PushoutI.of_injective inclusions_injective true
    (he.trans (map_one (PushoutI.of (φ := inclusions) true)).symm)

/-- The first generator generates an infinite cyclic subgroup. -/
theorem a_zpow_injective : Function.Injective (fun n : ℤ ↦ a ^ n) := by
  intro n m hnm
  let _ := model_torsionFree
  have hinj : Function.Injective (fun k : ℤ ↦ (amalgamEquiv a) ^ k) :=
    IsMulTorsionFree.zpow_right_injective_iff.mpr
      (fun he ↦ a_ne_one (amalgamEquiv.injective (he.trans (map_one amalgamEquiv).symm)))
  apply hinj
  simpa only [map_zpow] using congrArg amalgamEquiv hnm

/-- The second generator generates an infinite cyclic subgroup. -/
theorem h_zpow_injective : Function.Injective (fun n : ℤ ↦ h ^ n) := by
  intro n m hnm
  let _ := model_torsionFree
  have hinj : Function.Injective (fun k : ℤ ↦ (amalgamEquiv h) ^ k) :=
    IsMulTorsionFree.zpow_right_injective_iff.mpr
      (fun he ↦ h_ne_one (amalgamEquiv.injective (he.trans (map_one amalgamEquiv).symm)))
  apply hinj
  simpa only [map_zpow] using congrArg amalgamEquiv hnm

assert_standard_axioms amalgamEquiv
assert_standard_axioms torsionFree
assert_standard_axioms a_zpow_injective
assert_standard_axioms h_zpow_injective

end TopologyByExample.GroupCert.SquaredCommutatorAmalgam
