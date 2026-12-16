/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
public import TopologyByExample.Theorems.AlgebraicTopology.AsphericalGroups
import Mathlib.Tactic.Group

/-!
# A Klein-bottle group with a square root adjoined

The presentation from finite-space sample `2f2da69a` has generators `a, b, c`
and relators `c⁻¹ b⁻¹ a⁻¹ c⁻¹ a⁻¹ b⁻¹` and `c⁻¹ a c⁻¹ a⁻¹`.
Putting `d = c b` gives the Klein-bottle relation `a c a⁻¹ = c⁻¹`
and the relation `d² = c² a⁻²`. The associated cyclic subgroups are infinite,
so torsion-freeness follows from the torsion theorem for amalgams.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

open Monoid

/-- The recipe presentation of finite-space sample `2f2da69a`. -/
def sample2f2da69a : Pres := ⟨3, [[5, 3, 1, 5, 1, 3], [5, 0, 5, 1]]⟩

namespace KleinAmalgam

/-- The second recipe relator is equivalent to the Klein-bottle relation. -/
theorem secondRel_iff {G : Type*} [Group G] (a c : G) :
    c⁻¹ * a * c⁻¹ * a⁻¹ = 1 ↔ a * c * a⁻¹ = c⁻¹ := by
  constructor
  · intro h
    have h' : a * c⁻¹ * a⁻¹ = c := calc
      _ = c * (c⁻¹ * a * c⁻¹ * a⁻¹) := by group
      _ = _ := by rw [h, mul_one]
    calc
      _ = (a * c⁻¹ * a⁻¹)⁻¹ := by group
      _ = _ := by rw [h']
  · intro h
    have h' : a * c⁻¹ * a⁻¹ = c := calc
      _ = (a * c * a⁻¹)⁻¹ := by group
      _ = _ := by rw [h, _root_.inv_inv]
    calc
      _ = c⁻¹ * (a * c⁻¹ * a⁻¹) := by group
      _ = _ := by rw [h', inv_mul_cancel]

/-- In the presence of the Klein-bottle relation, the first recipe relator is equivalent
to adjoining the square root `c * b` of `c² * a⁻²`. -/
theorem firstRel_iff {G : Type*} [Group G] (a b c : G)
    (h : a * c * a⁻¹ = c⁻¹) :
    c⁻¹ * b⁻¹ * a⁻¹ * c⁻¹ * a⁻¹ * b⁻¹ = 1 ↔
      (c * b) ^ 2 = c ^ 2 * (a ^ 2)⁻¹ := by
  have ha : a⁻¹ * c⁻¹ * a⁻¹ = c * (a ^ 2)⁻¹ := calc
    _ = a⁻¹ * (a * c * a⁻¹) * a⁻¹ := by rw [h]
    _ = _ := by group
  have hre : c⁻¹ * b⁻¹ * a⁻¹ * c⁻¹ * a⁻¹ * b⁻¹ =
      c⁻¹ * b⁻¹ * (c * (a ^ 2)⁻¹) * b⁻¹ := by
    calc
      _ = c⁻¹ * b⁻¹ * (a⁻¹ * c⁻¹ * a⁻¹) * b⁻¹ := by group
      _ = _ := by rw [ha]
  rw [hre]
  constructor
  · intro hw
    calc
      _ = c * (b * c * 1 * b) := by simp only [pow_two]; group
      _ = c * (b * c * (c⁻¹ * b⁻¹ * (c * (a ^ 2)⁻¹) * b⁻¹) * b) := by rw [hw]
      _ = _ := by simp only [pow_two]; group
  · intro hw
    have hw' : c * (a ^ 2)⁻¹ = b * c * b := calc
      _ = c⁻¹ * (c ^ 2 * (a ^ 2)⁻¹) := by group
      _ = _ := by rw [← hw, pow_two]; group
    rw [hw']; group

private def kC : klein.Group := PresentedGroup.of (0 : Fin 2)
private def kA : klein.Group := PresentedGroup.of (1 : Fin 2)
private def edgeWord : List ℕ := [0, 0, 3, 3]
private def kEdge : klein.Group := klein.elem edgeWord

private theorem edge_eq : kEdge = kC ^ 2 * (kA ^ 2)⁻¹ := by
  have h0 := klein.elem_gen (s := 0) (by decide)
  have h1 := klein.elem_gen_inv (s := 1) (by decide)
  change klein.elem ([0] ++ [0] ++ [3] ++ [3]) = _
  simp only [Pres.elem_append, show klein.elem [0] = kC from h0,
    show klein.elem [3] = kA⁻¹ from h1]
  simp only [pow_two]
  group

private theorem k_conj : kA * kC * kA⁻¹ = kC⁻¹ := klein_conj

private abbrev factors : Bool → Type
  | false => klein.Group
  | true => Multiplicative ℤ

private instance factorGroups : ∀ i : Bool, Group (factors i)
  | false => inferInstanceAs (Group klein.Group)
  | true => inferInstanceAs (Group (Multiplicative ℤ))

private def inclusions : ∀ i : Bool, Multiplicative ℤ →* factors i
  | false => zpowersHom klein.Group kEdge
  | true => zpowersHom (Multiplicative ℤ) (Multiplicative.ofAdd 2)

private theorem edges_injective : ∀ i, Function.Injective (inclusions i) := by
  intro i p q h
  cases i
  · have h' := congrArg (fun x => Multiplicative.toAdd (ZRep.hom kleinZ_check x)) h
    change Multiplicative.toAdd (ZRep.hom kleinZ_check (kEdge ^ p.toAdd)) =
      Multiplicative.toAdd (ZRep.hom kleinZ_check (kEdge ^ q.toAdd)) at h'
    simp only [map_zpow, kEdge, ZRep.hom_elem] at h'
    have hval : kleinZ.wordWeight edgeWord = -2 := by decide
    rw [hval, ← ofAdd_zsmul, ← ofAdd_zsmul, toAdd_ofAdd, toAdd_ofAdd,
      zsmul_eq_mul, zsmul_eq_mul] at h'
    exact Multiplicative.toAdd.injective
      (mul_right_cancel₀ (show (-2 : ℤ) ≠ 0 by decide) h')
  · change (Multiplicative.ofAdd (2 : ℤ)) ^ p.toAdd =
      (Multiplicative.ofAdd (2 : ℤ)) ^ q.toAdd at h
    have h' := congrArg Multiplicative.toAdd h
    rw [← ofAdd_zsmul, ← ofAdd_zsmul, toAdd_ofAdd, toAdd_ofAdd,
      zsmul_eq_mul, zsmul_eq_mul] at h'
    exact Multiplicative.toAdd.injective
      (mul_right_cancel₀ (show (2 : ℤ) ≠ 0 by decide) h')

/-- The amalgam of the Klein-bottle group with the infinite cyclic group
identifying `c² * a⁻²` with the square of the cyclic generator. -/
private abbrev Model := PushoutI inclusions

private def A : Model := PushoutI.of false kA
private def C : Model := PushoutI.of false kC
private def D : Model := PushoutI.of true (Multiplicative.ofAdd 1)
private def B : Model := C⁻¹ * D

private theorem model_klein : A * C * A⁻¹ = C⁻¹ := by
  exact (by simpa only [A, C, map_mul, map_inv] using
    congrArg (PushoutI.of (φ := inclusions) false) k_conj)

private theorem model_root : D ^ 2 = C ^ 2 * (A ^ 2)⁻¹ := by
  have hf := PushoutI.of_apply_eq_base inclusions false (Multiplicative.ofAdd 1)
  have ht := PushoutI.of_apply_eq_base inclusions true (Multiplicative.ofAdd 1)
  change PushoutI.of (φ := inclusions) false (kEdge ^ (1 : ℤ)) = _ at hf
  change PushoutI.of (φ := inclusions) true
    ((Multiplicative.ofAdd (2 : ℤ)) ^ (1 : ℤ)) = _ at ht
  rw [zpow_one, edge_eq, map_mul, map_inv, map_pow, map_pow] at hf
  rw [zpow_one] at ht
  rw [← ht] at hf
  change C ^ 2 * (A ^ 2)⁻¹ = PushoutI.of (φ := inclusions) true (Multiplicative.ofAdd 2) at hf
  rw [hf, D, ← map_pow]
  rfl

private def modelGens : Fin 3 → Model := ![A, B, C]

private theorem model_rel (r : List ℕ) (hr : r ∈ sample2f2da69a.rels) :
    FreeGroup.lift modelGens (evalWord 3 r) = 1 := by
  change r ∈ [[5, 3, 1, 5, 1, 3], [5, 0, 5, 1]] at hr
  have l0 : letter 3 0 = FreeGroup.of (0 : Fin 3) := rfl
  have l1 : letter 3 1 = (FreeGroup.of (0 : Fin 3))⁻¹ := rfl
  have l3 : letter 3 3 = (FreeGroup.of (1 : Fin 3))⁻¹ := rfl
  have l5 : letter 3 5 = (FreeGroup.of (2 : Fin 3))⁻¹ := rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl <;>
    simp only [evalWord_cons, evalWord_nil, map_mul, map_inv, l0, l1, l3, l5,
      FreeGroup.lift_apply_of, modelGens, Matrix.cons_val_zero, Matrix.cons_val_one,
      Matrix.cons_val_two, mul_one, ← mul_assoc]
  · apply (firstRel_iff A B C model_klein).mpr
    rw [B, mul_inv_cancel_left, model_root]
  · exact (secondRel_iff A C).mpr model_klein

private def toModel : sample2f2da69a.Group →* Model :=
  PresentedGroup.toGroup (f := modelGens) (by
    rintro _ ⟨r, hr, rfl⟩
    exact model_rel r hr)

private def sA : sample2f2da69a.Group := PresentedGroup.of (0 : Fin 3)
private def sB : sample2f2da69a.Group := PresentedGroup.of (1 : Fin 3)
private def sC : sample2f2da69a.Group := PresentedGroup.of (2 : Fin 3)

private theorem source_rel₁ : sC⁻¹ * sB⁻¹ * sA⁻¹ * sC⁻¹ * sA⁻¹ * sB⁻¹ = 1 := by
  have hr : sample2f2da69a.elem [5, 3, 1, 5, 1, 3] = 1 :=
    PresentedGroup.one_of_mem ⟨_, by decide, rfl⟩
  change sample2f2da69a.elem ([5] ++ [3] ++ [1] ++ [5] ++ [1] ++ [3]) = 1 at hr
  simp only [Pres.elem_append] at hr
  rw [show sample2f2da69a.elem [5] = sC⁻¹ from sample2f2da69a.elem_gen_inv (s := 2)
      (by decide),
    show sample2f2da69a.elem [3] = sB⁻¹ from sample2f2da69a.elem_gen_inv (s := 1) (by decide),
    show sample2f2da69a.elem [1] = sA⁻¹ from
      sample2f2da69a.elem_gen_inv (s := 0) (by decide)] at hr
  exact hr

private theorem source_klein : sA * sC * sA⁻¹ = sC⁻¹ := by
  have hr : sample2f2da69a.elem [5, 0, 5, 1] = 1 :=
    PresentedGroup.one_of_mem ⟨_, by decide, rfl⟩
  apply (secondRel_iff sA sC).mp
  change sample2f2da69a.elem ([5] ++ [0] ++ [5] ++ [1]) = 1 at hr
  rw [Pres.elem_append, Pres.elem_append, Pres.elem_append] at hr
  rw [show sample2f2da69a.elem [5] = sC⁻¹ from sample2f2da69a.elem_gen_inv (s := 2)
      (by decide),
    show sample2f2da69a.elem [0] = sA from sample2f2da69a.elem_gen (s := 0) (by decide),
    show sample2f2da69a.elem [1] = sA⁻¹ from
      sample2f2da69a.elem_gen_inv (s := 0) (by decide)] at hr
  exact hr

private theorem source_root : (sC * sB) ^ 2 = sC ^ 2 * (sA ^ 2)⁻¹ :=
  (firstRel_iff sA sB sC source_klein).mp source_rel₁

private def fromKleinGens : Fin 2 → sample2f2da69a.Group := ![sC, sA]

private def fromKlein : klein.Group →* sample2f2da69a.Group :=
  PresentedGroup.toGroup (f := fromKleinGens) (by
    rintro _ ⟨r, hr, rfl⟩
    change r ∈ [[2, 0, 3, 0]] at hr
    change FreeGroup.lift fromKleinGens (evalWord 2 r) = 1
    rw [List.mem_singleton.mp hr]
    have l0 : letter 2 0 = FreeGroup.of (0 : Fin 2) := rfl
    have l2 : letter 2 2 = FreeGroup.of (1 : Fin 2) := rfl
    have l3 : letter 2 3 = (FreeGroup.of (1 : Fin 2))⁻¹ := rfl
    simp only [evalWord_cons, evalWord_nil, map_mul, map_inv, l0, l2, l3,
      FreeGroup.lift_apply_of, fromKleinGens, Matrix.cons_val_zero, Matrix.cons_val_one,
      mul_one, ← mul_assoc, source_klein, inv_mul_cancel])

private theorem fromKlein_a : fromKlein kA = sA := PresentedGroup.toGroup.of _
private theorem fromKlein_c : fromKlein kC = sC := PresentedGroup.toGroup.of _

private def fromFactors : ∀ i : Bool, factors i →* sample2f2da69a.Group
  | false => fromKlein
  | true => zpowersHom sample2f2da69a.Group (sC * sB)

private theorem fromFactors_glue (i : Bool) :
    (fromFactors i).comp (inclusions i) =
      zpowersHom sample2f2da69a.Group ((sC * sB) ^ 2) := by
  apply MonoidHom.ext
  intro n
  cases i
  · change fromKlein (kEdge ^ n.toAdd) = ((sC * sB) ^ 2) ^ n.toAdd
    rw [map_zpow, edge_eq, map_mul, map_inv, map_pow, map_pow, fromKlein_a, fromKlein_c,
      source_root]
  · change (sC * sB) ^ (((Multiplicative.ofAdd (2 : ℤ)) ^ n.toAdd).toAdd) =
      ((sC * sB) ^ 2) ^ n.toAdd
    rw [← ofAdd_zsmul, toAdd_ofAdd, zsmul_eq_mul]
    rw [← zpow_natCast (sC * sB) 2, ← zpow_mul]
    exact congrArg (fun k : ℤ => (sC * sB) ^ k) (mul_comm _ _)

private def fromModel : Model →* sample2f2da69a.Group :=
  PushoutI.lift fromFactors _ fromFactors_glue

private theorem from_a : fromModel A = sA := by
  rw [A, fromModel, PushoutI.lift_of]
  exact fromKlein_a

private theorem from_c : fromModel C = sC := by
  rw [C, fromModel, PushoutI.lift_of]
  exact fromKlein_c

private theorem from_d : fromModel D = sC * sB := by
  rw [D, fromModel, PushoutI.lift_of]
  change (sC * sB) ^ (1 : ℤ) = sC * sB
  rw [zpow_one]

private theorem to_a : toModel sA = A := PresentedGroup.toGroup.of _
private theorem to_b : toModel sB = B := PresentedGroup.toGroup.of _
private theorem to_c : toModel sC = C := PresentedGroup.toGroup.of _

private theorem to_d : toModel (sC * sB) = D := by
  rw [map_mul, to_c, to_b, B, mul_inv_cancel_left]

private theorem leftInverse : Function.LeftInverse fromModel toModel := by
  have he : fromModel.comp toModel = MonoidHom.id _ := by
    apply PresentedGroup.ext
    intro i
    fin_cases i
    · change fromModel (toModel sA) = sA
      rw [to_a, from_a]
    · change fromModel (toModel sB) = sB
      rw [to_b, B, map_mul, map_inv, from_c, from_d, inv_mul_cancel_left]
    · change fromModel (toModel sC) = sC
      rw [to_c, from_c]
  exact DFunLike.congr_fun he

private theorem rightInverse : Function.RightInverse fromModel toModel := by
  have he : toModel.comp fromModel = MonoidHom.id _ := by
    apply PushoutI.hom_ext_nonempty
    intro i
    cases i
    · apply PresentedGroup.ext
      intro i
      fin_cases i
      · change toModel (fromModel C) = C
        rw [from_c, to_c]
      · change toModel (fromModel A) = A
        rw [from_a, to_a]
    · apply MonoidHom.ext
      intro n
      change toModel (fromModel (PushoutI.of (φ := inclusions) true n)) =
        PushoutI.of (φ := inclusions) true n
      have hpow : n = Multiplicative.ofAdd (1 : ℤ) ^ n.toAdd := by
        rw [← ofAdd_zsmul, zsmul_eq_mul, mul_one]
        rfl
      have hd : PushoutI.of (φ := inclusions) true n = D ^ n.toAdd := by
        change PushoutI.of (φ := inclusions) true n =
          (PushoutI.of (φ := inclusions) true (Multiplicative.ofAdd (1 : ℤ))) ^ n.toAdd
        rw [← map_zpow]
        exact congrArg (PushoutI.of (φ := inclusions) true) hpow
      rw [hd, map_zpow, map_zpow, from_d, to_d]
  exact DFunLike.congr_fun he

/-- The sample recipe presents the amalgam of the Klein-bottle group and the
infinite cyclic group identifying `c² * a⁻²` with a square. -/
private def amalgamEquiv : sample2f2da69a.Group ≃* Model where
  toFun := toModel
  invFun := fromModel
  left_inv := leftInverse
  right_inv := rightInverse
  map_mul' := toModel.map_mul

/-- The exact recipe presentation of sample `2f2da69a` is torsion-free. -/
theorem torsionFree : TorsionFree sample2f2da69a.Group := by
  let _ : ∀ i, IsMulTorsionFree (factors i) := fun i => by
    cases i
    · change IsMulTorsionFree klein.Group
      rw [isMulTorsionFree_iff_not_isOfFinOrder]
      intro g hne hfin
      obtain ⟨n, hn, hp⟩ := isOfFinOrder_iff_pow_eq_one.mp hfin
      exact hne (klein_torsionFree _ n hn.ne' hp)
    · infer_instance
  let _ : IsMulTorsionFree Model :=
    TopologyByExample.GroupTheory.PushoutI.isMulTorsionFree edges_injective
  exact TorsionFree.of_mulEquiv amalgamEquiv
    (fun g n hn hg => (pow_eq_one_iff_left hn).mp hg)

end KleinAmalgam

end TopologyByExample.GroupCert.Examples
