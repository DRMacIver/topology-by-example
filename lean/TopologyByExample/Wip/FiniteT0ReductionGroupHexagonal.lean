/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Index
public import Mathlib.Data.ZMod.Basic
public import TopologyByExample.Slices.FiniteT0.Pi1CertificatesPart01
import Mathlib.Tactic.Group

/-!
# The group of a finite-space sample with a hexagonal action

In sample `4aba8e28`, let `x = b`, `y = a b a⁻¹` and `z = a y a⁻¹`.
Its two relators give `x z = y = z x`. Consequently `x` commutes with `y`
and conjugation by `a` takes the pair `(x, y)` to `(y, x⁻¹ y)`.
The resulting semidirect product of `ℤ²` by `ℤ` is torsion-free and
contains `ℤ³`.

This file was written by Codex (OpenAI's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

namespace TopologyByExample.GroupCert.Examples

open Multiplicative

/-- The exact two-relator recipe presentation used for sample `4aba8e28`. -/
def sample4aba8e28 : Pres := ⟨2, [[3, 1, 2, 0, 0, 2, 1], [0, 3, 0, 2, 1, 1, 2]]⟩

namespace Hexagonal

/-- The rank-two free abelian group, written multiplicatively. -/
abbrev Lattice := Multiplicative (ℤ × ℤ)

/-- The integral rotation with columns `(0, 1)` and `(-1, 1)`. -/
def rot : MulAut Lattice :=
  AddEquiv.toMultiplicative
    { toFun := fun p => (-p.2, p.1 + p.2)
      invFun := fun p => (p.1 + p.2, -p.1)
      left_inv := fun p => Prod.ext (by simp) (by simp)
      right_inv := fun p => Prod.ext (by simp) (by simp)
      map_add' := fun p q => Prod.ext (by simp; omega) (by simp; omega) }

/-- The action of the infinite cyclic group by powers of the rotation. -/
def action : Multiplicative ℤ →* MulAut Lattice :=
  zpowersHom (MulAut Lattice) rot

/-- The semidirect product model of the sample presentation. -/
abbrev Model := Lattice ⋊[action] Multiplicative ℤ

private def e₁ : Lattice := ofAdd (1, 0)
private def e₂ : Lattice := ofAdd (0, 1)
private def A : Model := SemidirectProduct.inr (ofAdd (1 : ℤ))
private def X : Model := SemidirectProduct.inl e₁
private def Y : Model := SemidirectProduct.inl e₂

private theorem model_conj₁ : A * X * A⁻¹ = Y := by
  rw [A, X, Y, ← map_inv (SemidirectProduct.inr (φ := action)),
    ← SemidirectProduct.inl_aut]
  rfl

private theorem model_conj₂ : A * Y * A⁻¹ = X⁻¹ * Y := by
  rw [A, X, Y, ← map_inv (SemidirectProduct.inr (φ := action)),
    ← SemidirectProduct.inl_aut, ← map_inv, ← map_mul]
  rfl

private theorem model_commute : Commute X Y :=
  (Commute.all e₁ e₂).map SemidirectProduct.inl

private theorem relation₁ {G : Type*} [Group G] (a x : G)
    (h : x * (a * (a * x * a⁻¹) * a⁻¹) = a * x * a⁻¹) :
    x⁻¹ * a⁻¹ * x * a * a * x * a⁻¹ = 1 := by
  have he : a * (x⁻¹ * a⁻¹ * x * a * a * x * a⁻¹) * a⁻¹ =
      (a * x * a⁻¹)⁻¹ * (x * (a * (a * x * a⁻¹) * a⁻¹)) := by group
  rw [h, inv_mul_cancel] at he
  exact (mul_left_cancel (a := a) (by
    have := congrArg (· * a) he
    simpa only [mul_assoc, inv_mul_cancel, mul_one, one_mul] using this))

private theorem relation₂ {G : Type*} [Group G] (a x : G)
    (h : (a * (a * x * a⁻¹) * a⁻¹) * x = a * x * a⁻¹) :
    a * x⁻¹ * a * x * a⁻¹ * a⁻¹ * x = 1 := by
  calc
    _ = (a * x * a⁻¹)⁻¹ * ((a * (a * x * a⁻¹) * a⁻¹) * x) := by group
    _ = 1 := by rw [h, inv_mul_cancel]

private def modelGens : Fin 2 → Model := ![A, X]

private theorem model_rel (r : List ℕ) (hr : r ∈ sample4aba8e28.rels) :
    FreeGroup.lift modelGens (evalWord 2 r) = 1 := by
  change r ∈ [[3, 1, 2, 0, 0, 2, 1], [0, 3, 0, 2, 1, 1, 2]] at hr
  have l0 : letter 2 0 = FreeGroup.of (0 : Fin 2) := rfl
  have l1 : letter 2 1 = (FreeGroup.of (0 : Fin 2))⁻¹ := rfl
  have l2 : letter 2 2 = FreeGroup.of (1 : Fin 2) := rfl
  have l3 : letter 2 3 = (FreeGroup.of (1 : Fin 2))⁻¹ := rfl
  simp only [List.mem_cons, List.not_mem_nil, or_false] at hr
  rcases hr with rfl | rfl <;>
    simp only [evalWord_cons, evalWord_nil, l0, l1, l2, l3, map_mul, map_inv,
      FreeGroup.lift_apply_of, modelGens, Matrix.cons_val_zero, Matrix.cons_val_one, mul_one,
      ← mul_assoc]
  · apply relation₁
    rw [model_conj₁, model_conj₂, mul_inv_cancel_left]
  · apply relation₂
    rw [model_conj₁, model_conj₂, mul_assoc, ← model_commute.eq, inv_mul_cancel_left]

private def toModel : sample4aba8e28.Group →* Model :=
  PresentedGroup.toGroup (f := modelGens) (by
    rintro _ ⟨r, hr, rfl⟩
    exact model_rel r hr)

private def a : sample4aba8e28.Group := PresentedGroup.of (0 : Fin 2)
private def x : sample4aba8e28.Group := PresentedGroup.of (1 : Fin 2)
private def y : sample4aba8e28.Group := a * x * a⁻¹

private theorem to_a : toModel a = A := PresentedGroup.toGroup.of _
private theorem to_x : toModel x = X := PresentedGroup.toGroup.of _
private theorem to_y : toModel y = Y := by
  simp only [y, map_mul, map_inv, to_a, to_x, model_conj₁]

private theorem source_rel₁ : x⁻¹ * a⁻¹ * x * a * a * x * a⁻¹ = 1 := by
  have hr : sample4aba8e28.elem [3, 1, 2, 0, 0, 2, 1] = 1 :=
    PresentedGroup.one_of_mem ⟨_, by decide, rfl⟩
  change sample4aba8e28.elem ([3] ++ [1] ++ [2] ++ [0] ++ [0] ++ [2] ++ [1]) = 1 at hr
  simp only [Pres.elem_append] at hr
  rw [show sample4aba8e28.elem [0] = a from sample4aba8e28.elem_gen (s := 0) (by decide),
    show sample4aba8e28.elem [1] = a⁻¹ from sample4aba8e28.elem_gen_inv (s := 0) (by decide),
    show sample4aba8e28.elem [2] = x from sample4aba8e28.elem_gen (s := 1) (by decide),
    show sample4aba8e28.elem [3] = x⁻¹ from sample4aba8e28.elem_gen_inv (s := 1)
      (by decide)] at hr
  exact hr

private theorem source_rel₂ : a * x⁻¹ * a * x * a⁻¹ * a⁻¹ * x = 1 := by
  have hr : sample4aba8e28.elem [0, 3, 0, 2, 1, 1, 2] = 1 :=
    PresentedGroup.one_of_mem ⟨_, by decide, rfl⟩
  change sample4aba8e28.elem ([0] ++ [3] ++ [0] ++ [2] ++ [1] ++ [1] ++ [2]) = 1 at hr
  simp only [Pres.elem_append] at hr
  rw [show sample4aba8e28.elem [0] = a from sample4aba8e28.elem_gen (s := 0) (by decide),
    show sample4aba8e28.elem [1] = a⁻¹ from sample4aba8e28.elem_gen_inv (s := 0) (by decide),
    show sample4aba8e28.elem [2] = x from sample4aba8e28.elem_gen (s := 1) (by decide),
    show sample4aba8e28.elem [3] = x⁻¹ from sample4aba8e28.elem_gen_inv (s := 1)
      (by decide)] at hr
  exact hr

private theorem source_eq₁ : x * (a * y * a⁻¹) = y := by
  have h : y⁻¹ * (x * (a * y * a⁻¹)) = 1 := calc
    _ = a * (x⁻¹ * a⁻¹ * x * a * a * x * a⁻¹) * a⁻¹ := by unfold y; group
    _ = 1 := by rw [source_rel₁, mul_one, mul_inv_cancel]
  exact (inv_mul_eq_one.mp h).symm

private theorem source_eq₂ : (a * y * a⁻¹) * x = y := by
  have h : y⁻¹ * ((a * y * a⁻¹) * x) = 1 := calc
    _ = a * x⁻¹ * a * x * a⁻¹ * a⁻¹ * x := by unfold y; group
    _ = 1 := source_rel₂
  exact (inv_mul_eq_one.mp h).symm

private theorem source_commute : Commute x y := by
  change x * y = y * x
  calc
    _ = x * ((a * y * a⁻¹) * x) := by rw [source_eq₂]
    _ = _ := by rw [← mul_assoc, source_eq₁]

private theorem source_conj₂ : a * y * a⁻¹ = x⁻¹ * y := by
  calc
    _ = x⁻¹ * (x * (a * y * a⁻¹)) := by group
    _ = _ := by rw [source_eq₁]

private theorem source_inv_conj₁ : a⁻¹ * x * a = x * y⁻¹ := by
  have h : x = y * (a * y * a⁻¹)⁻¹ := calc
    _ = (x * (a * y * a⁻¹)) * (a * y * a⁻¹)⁻¹ := by group
    _ = _ := by rw [source_eq₁]
  calc
    _ = a⁻¹ * (y * (a * y * a⁻¹)⁻¹) * a := by rw [← h]
    _ = _ := by unfold y; group

private theorem source_inv_conj₂ : a⁻¹ * y * a = x := by unfold y; group

private theorem form_x (p q r : ℤ) :
    x * (x ^ p * y ^ q * a ^ r) = x ^ (1 + p) * y ^ q * a ^ r := by
  rw [zpow_add, zpow_one]
  group

private theorem form_inv_x (p q r : ℤ) :
    x⁻¹ * (x ^ p * y ^ q * a ^ r) = x ^ (-1 + p) * y ^ q * a ^ r := by
  rw [zpow_add, zpow_neg_one]
  group

private theorem form_a (p q r : ℤ) :
    a * (x ^ p * y ^ q * a ^ r) = x ^ (-q) * y ^ (p + q) * a ^ (1 + r) := by
  calc
    _ = (a * x * a⁻¹) ^ p * (a * y * a⁻¹) ^ q * a ^ (1 + r) := by
      rw [conj_zpow, conj_zpow, zpow_add, zpow_one]; group
    _ = _ := by
      change y ^ p * (a * y * a⁻¹) ^ q * a ^ (1 + r) = _
      rw [source_conj₂, source_commute.inv_left.mul_zpow, inv_zpow, ← zpow_neg]
      rw [show y ^ p * (x ^ (-q) * y ^ q) = x ^ (-q) * (y ^ p * y ^ q) by
        rw [← mul_assoc, (source_commute.zpow_zpow (-q) p).eq.symm, mul_assoc], ← zpow_add]

private theorem form_inv_a (p q r : ℤ) :
    a⁻¹ * (x ^ p * y ^ q * a ^ r) = x ^ (p + q) * y ^ (-p) * a ^ (-1 + r) := by
  calc
    _ = (a⁻¹ * x * a) ^ p * (a⁻¹ * y * a) ^ q * a ^ (-1 + r) := by
      rw [show a⁻¹ * x * a = a⁻¹ * x * (a⁻¹)⁻¹ by simp,
        show a⁻¹ * y * a = a⁻¹ * y * (a⁻¹)⁻¹ by simp, conj_zpow, conj_zpow,
        zpow_add, zpow_neg_one]
      group
    _ = _ := by
      rw [source_inv_conj₁, source_inv_conj₂, source_commute.inv_right.mul_zpow,
        inv_zpow, ← zpow_neg]
      rw [show (x ^ p * y ^ (-p)) * x ^ q = (x ^ p * x ^ q) * y ^ (-p) by
        rw [mul_assoc, (source_commute.zpow_zpow q (-p)).eq.symm, ← mul_assoc], ← zpow_add]

private theorem normalForm (g : sample4aba8e28.Group) :
    ∃ p q r : ℤ, g = x ^ p * y ^ q * a ^ r := by
  obtain ⟨w, rfl⟩ := sample4aba8e28.elem_surjective g
  refine sample4aba8e28.elem_induction (Q := fun g => ∃ p q r : ℤ, g = x ^ p * y ^ q * a ^ r)
    ⟨0, 0, 0, by simp⟩ ?_ w
  intro l w ⟨p, q, r, hw⟩
  rw [hw]
  rcases sample4aba8e28.elem_letter l with ⟨i, hi | hi⟩ | hi <;> rw [hi]
  · fin_cases i
    · exact ⟨-q, p + q, 1 + r, form_a p q r⟩
    · exact ⟨1 + p, q, r, form_x p q r⟩
  · fin_cases i
    · exact ⟨p + q, -p, -1 + r, form_inv_a p q r⟩
    · exact ⟨-1 + p, q, r, form_inv_x p q r⟩
  · exact ⟨p, q, r, one_mul _⟩

private theorem image_form (p q r : ℤ) :
    toModel (x ^ p * y ^ q * a ^ r) = ⟨ofAdd (p, q), ofAdd r⟩ := by
  simp only [map_mul, map_zpow, to_x, to_y, to_a, X, Y, A]
  rw [← map_zpow, ← map_zpow, ← map_zpow, ← map_mul]
  have hleft : e₁ ^ p * e₂ ^ q = ofAdd (p, q) := by
    apply toAdd.injective
    simp [e₁, e₂, ← ofAdd_zsmul]
  have hright : (ofAdd (1 : ℤ)) ^ r = ofAdd r := by
    rw [← ofAdd_zsmul, zsmul_eq_mul, mul_one]
    rfl
  rw [hleft, hright, ← SemidirectProduct.mk_eq_inl_mul_inr]

private noncomputable def modelEquiv : sample4aba8e28.Group ≃* Model :=
  MulEquiv.ofBijective toModel ⟨by
    intro g h hg
    obtain ⟨p, q, r, rfl⟩ := normalForm g
    obtain ⟨p', q', r', rfl⟩ := normalForm h
    rw [image_form, image_form] at hg
    have hleft : (p, q) = (p', q') :=
      ofAdd.injective (congrArg SemidirectProduct.left hg)
    have hright : r = r' := ofAdd.injective (congrArg SemidirectProduct.right hg)
    have hp : p = p' := congrArg Prod.fst hleft
    have hq : q = q' := congrArg Prod.snd hleft
    rw [hp, hq, hright], by
    rintro ⟨l, r⟩
    exact ⟨x ^ l.toAdd.1 * y ^ l.toAdd.2 * a ^ r.toAdd,
      image_form l.toAdd.1 l.toAdd.2 r.toAdd⟩⟩

/-- The exact recipe presentation is isomorphic to the rotation semidirect product. -/
theorem nonempty_modelEquiv : Nonempty (sample4aba8e28.Group ≃* Model) := ⟨modelEquiv⟩

/-- The semidirect product model is torsion-free. -/
theorem model_torsionFree : TorsionFree Model := by
  intro m n hn hm
  have hr : m.right ^ n = 1 := by
    simpa only [map_pow, map_one, SemidirectProduct.rightHom_eq_right] using
      congrArg (SemidirectProduct.rightHom (φ := action)) hm
  have hright : m.right = 1 := (pow_eq_one_iff_left hn).mp hr
  have hrep : SemidirectProduct.inl m.left = m := by
    have h := SemidirectProduct.inl_left_mul_inr_right m
    rwa [hright, map_one, mul_one] at h
  have hl : m.left ^ n = 1 := by
    apply (SemidirectProduct.inl_injective (φ := action))
    rw [map_pow, map_one, hrep, hm]
  rw [← hrep, (pow_eq_one_iff_left hn).mp hl, map_one]

/-- The exact recipe presentation is torsion-free. -/
theorem torsionFree : TorsionFree sample4aba8e28.Group :=
  TorsionFree.of_mulEquiv modelEquiv model_torsionFree

/-- Six iterations of the rotation act trivially. -/
theorem rot_pow_six : rot ^ (6 : ℕ) = 1 := by
  apply MulEquiv.ext
  intro p
  change rot (rot (rot (rot (rot (rot p))))) = p
  apply toAdd.injective
  apply Prod.ext <;> simp [rot, AddEquiv.toMultiplicative]

private theorem action_six (k : ℤ) : action (ofAdd (6 * k)) = 1 := by
  change rot ^ (6 * k) = 1
  rw [zpow_mul, show rot ^ (6 : ℤ) = 1 by
    change rot ^ ((6 : ℕ) : ℤ) = 1
    rw [zpow_natCast]
    exact rot_pow_six, one_zpow]

/-- The rank-three free abelian subgroup, given by multiples of six in the
infinite-cyclic coordinate of the semidirect product. -/
def latticeHom : Lattice × Multiplicative ℤ →* Model where
  toFun p := ⟨p.1, ofAdd (6 * p.2.toAdd)⟩
  map_one' := by
    apply SemidirectProduct.ext
    · rfl
    · rfl
  map_mul' p q := by
    apply SemidirectProduct.ext
    · change p.1 * q.1 = p.1 * action (ofAdd (6 * p.2.toAdd)) q.1
      rw [action_six]
      rfl
    · change ofAdd (6 * (p.2.toAdd + q.2.toAdd)) =
        ofAdd (6 * p.2.toAdd + 6 * q.2.toAdd)
      rw [mul_add]

/-- The explicit lattice map is injective. -/
theorem latticeHom_injective : Function.Injective latticeHom := by
  intro p q h
  apply Prod.ext
  · exact congrArg SemidirectProduct.left h
  · apply toAdd.injective
    have hp : (6 : ℤ) * p.2.toAdd = 6 * q.2.toAdd :=
      ofAdd.injective (congrArg SemidirectProduct.right h)
    omega

/-- The exact recipe presentation contains a free abelian subgroup of rank three. -/
theorem exists_lattice_embedding :
    ∃ f : Lattice × Multiplicative ℤ →* sample4aba8e28.Group, Function.Injective f :=
  ⟨modelEquiv.symm.toMonoidHom.comp latticeHom,
    modelEquiv.symm.injective.comp latticeHom_injective⟩

private def modSix : Multiplicative ℤ →* Multiplicative (ZMod 6) :=
  AddMonoidHom.toMultiplicative (Int.castAddHom (ZMod 6))

private def modelModSix : Model →* Multiplicative (ZMod 6) :=
  modSix.comp SemidirectProduct.rightHom

private theorem modelModSix_surjective : Function.Surjective modelModSix := by
  intro q
  obtain ⟨r, hr⟩ := ZMod.intCast_surjective q.toAdd
  refine ⟨SemidirectProduct.inr (ofAdd r), ?_⟩
  change ofAdd (r : ZMod 6) = q
  exact toAdd.injective hr

private theorem lattice_range_eq_ker : latticeHom.range = modelModSix.ker := by
  ext m
  constructor
  · rintro ⟨p, rfl⟩
    rw [MonoidHom.mem_ker]
    change ofAdd ((((6 : ℤ) * p.2.toAdd) : ℤ) : ZMod 6) = 1
    have h := (ZMod.intCast_zmod_eq_zero_iff_dvd (6 * p.2.toAdd) 6).mpr
      ⟨p.2.toAdd, rfl⟩
    apply toAdd.injective
    exact h
  · intro hm
    have he : (m.right.toAdd : ZMod 6) = 0 :=
      ofAdd.injective (MonoidHom.mem_ker.mp hm)
    obtain ⟨k, hk⟩ := (ZMod.intCast_zmod_eq_zero_iff_dvd m.right.toAdd 6).mp he
    refine ⟨(m.left, ofAdd k), SemidirectProduct.ext rfl ?_⟩
    exact toAdd.injective hk.symm

/-- The image of the embedded lattice has index six in the model. -/
theorem lattice_index : latticeHom.range.index = 6 := by
  rw [lattice_range_eq_ker]
  change Nat.card (Model ⧸ modelModSix.ker) = 6
  rw [Nat.card_congr (QuotientGroup.quotientKerEquivOfSurjective modelModSix
    modelModSix_surjective).toEquiv]
  exact Nat.card_zmod 6

/-- The exact recipe presentation contains the rank-three free abelian group as a
subgroup of index six. -/
theorem exists_lattice_embedding_index_six :
    ∃ f : Lattice × Multiplicative ℤ →* sample4aba8e28.Group,
      Function.Injective f ∧ f.range.index = 6 := by
  refine ⟨modelEquiv.symm.toMonoidHom.comp latticeHom,
    modelEquiv.symm.injective.comp latticeHom_injective, ?_⟩
  rw [MonoidHom.range_comp]
  exact (latticeHom.range.index_map_equiv modelEquiv.symm).trans lattice_index

end Hexagonal

end TopologyByExample.GroupCert.Examples
