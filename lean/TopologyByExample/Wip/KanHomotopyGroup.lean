/-
Copyright (c) 2026 Joël Riou. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Joël Riou, David R. MacIver
-/
module

public import Mathlib.AlgebraicTopology.SimplicialSet.KanComplex.MulStruct

/-!
# Homotopy groups of Kan complexes

For a Kan complex `X`, a vertex `x` and `n : ℕ`, the relation `SSet.PtSimplex.RelStruct`
on `X.PtSimplex (n + 1) x` is an equivalence relation which does not depend on the index
(`SSet.PtSimplex.RelStruct.symm`, `SSet.PtSimplex.RelStruct.trans`,
`SSet.PtSimplex.RelStruct.relStruct₀`, `SSet.PtSimplex.RelStruct₀.relStruct`). The quotient
`TopologyByExample.KanHomotopy.π n X x` is the `n`-th homotopy group; for each index
`i : Fin (n + 1)` the multiplication given by `SSet.PtSimplex.MulStruct` at index `i` makes
`π (n + 1) X x` a group (`TopologyByExample.KanHomotopy.π.group'`), and the instance uses
`i = Fin.last n`.

## Provenance

The contents of this file are adapted from Joël Riou's Mathlib pull request
"homotopy groups of Kan complexes" (leanprover-community/mathlib4 #42435, branch
`sset-homotopy-group`, files `KanComplex/PtSimplexEquiv.lean` and
`KanComplex/HomotopyGroup.lean`, Apache-2.0), which is not part of our Mathlib pin. Changes:
the homotopy group is the quotient of `X.PtSimplex n x` by the relation
`SSet.PtSimplex.RelStruct₀` (generated equivalence relation) instead of the quotient by
homotopies `Δ[n] ⊗ Δ[1] ⟶ X`, so the material on such homotopies (which needs files that are
not in our pin) is omitted; the dimension-zero cases of symmetry and transitivity are omitted;
names live in the namespace `TopologyByExample.KanHomotopy`.

The adaptation was made by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

universe u

open CategoryTheory Simplicial

namespace SSet.PtSimplex

variable {X : SSet.{u}} {n : ℕ} {x : X _⦋0⦌}

namespace RelStruct

open MulStruct

variable [KanComplex X]

/-- The symmetry of `RelStruct` (in positive dimension). -/
noncomputable def symm {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 2)}
    (h : RelStruct p q i) : RelStruct q p i := by
  apply Nonempty.some
  obtain rfl | ⟨i, rfl⟩ := i.eq_zero_or_eq_succ
  · exact ⟨relStructCastSuccEquivMulStruct.symm
      (oneMulEqSymm ((relStructCastSuccEquivMulStruct (i := 0) h)))⟩
  · exact ⟨relStructSuccEquivMulStruct.symm
      (mulOneEqSymm (relStructSuccEquivMulStruct h))⟩

/-- The transitivity of `RelStruct` (in positive dimension). -/
noncomputable def trans {p q r : X.PtSimplex (n + 1) x} {i : Fin (n + 2)}
    (h : RelStruct p q i) (h' : RelStruct q r i) : RelStruct p r i := by
  apply Nonempty.some
  obtain rfl | ⟨i, rfl⟩ := i.eq_zero_or_eq_succ
  · exact ⟨relStructCastSuccEquivMulStruct.symm
      (oneMulEqTrans
      ((relStructCastSuccEquivMulStruct (i := 0) h))
      ((relStructCastSuccEquivMulStruct (i := 0) h')))⟩
  · exact ⟨relStructSuccEquivMulStruct.symm
      (mulOneEqTrans (relStructSuccEquivMulStruct h')
      (relStructSuccEquivMulStruct h))⟩

/-- A `RelStruct p q i.succ` structure deduced from a `RelStruct p q i.castSucc` structure. -/
noncomputable def succ {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : RelStruct p q i.castSucc) : RelStruct p q i.succ :=
  relStructSuccEquivMulStruct.symm
    (mulOneEqOfOneMulEq (relStructCastSuccEquivMulStruct h.symm))

/-- A `RelStruct p q i.castSucc` structure deduced from a `RelStruct p q i.succ` structure. -/
noncomputable def ofSucc {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : RelStruct p q i.succ) : RelStruct p q i.castSucc :=
  relStructCastSuccEquivMulStruct.symm
    ((oneMulEqOfMulOneEq (relStructSuccEquivMulStruct h.symm)))

/-- A `RelStruct₀ p q` structure deduced from a `RelStruct p q i` structure. -/
noncomputable def relStruct₀ {p q : X.PtSimplex (n + 1) x} {i : Fin (n + 2)}
    (h : RelStruct p q i) : RelStruct₀ p q := by
  induction i using Fin.induction with
  | zero => exact h
  | succ i hi => exact hi h.ofSucc

end RelStruct

namespace RelStruct₀

variable [KanComplex X]

/-- A `RelStruct p q i` structure deduced from a `RelStruct₀ p q` structure. -/
noncomputable def relStruct {p q : X.PtSimplex (n + 1) x}
    (h : RelStruct₀ p q) (i : Fin (n + 2)) : RelStruct p q i := by
  induction i using Fin.induction with
  | zero => exact h
  | succ i hi => exact hi.succ

end RelStruct₀

/-- Up to `RelStruct₀`, the product given by `MulStruct` is well defined. -/
noncomputable def MulStruct.unique
    [KanComplex X] {p₀₁ p₁₂ p₀₂ p₀₁' p₁₂' p₀₂' : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : MulStruct p₀₁ p₁₂ p₀₂ i)
    (h' : MulStruct p₀₁' p₁₂' p₀₂' i)
    (h₀₁ : RelStruct₀ p₀₁ p₀₁') (h₁₂ : RelStruct₀ p₁₂ p₁₂') :
    RelStruct₀ p₀₂ p₀₂' :=
  RelStruct.relStruct₀
    (relStructSuccEquivMulStruct.symm
      (MulStruct.assoc h' (relStructSuccEquivMulStruct (h₁₂.relStruct i.succ))
        (MulStruct.assoc (relStructSuccEquivMulStruct
          (RelStruct₀.relStruct (RelStruct.symm h₀₁) i.succ)) (MulStruct.oneMul p₁₂ i) h)))

/-- From a `MulStruct p₀₁ p₁₂ p₀₂ i` structure for a Kan complex, one may obtain
a `MulStruct p₀₁ p₁₂ p₀₂' i` structure when `p₀₂` and `p₀₂'` are related. -/
noncomputable def MulStruct.unique'
    [KanComplex X] {p₀₁ p₁₂ p₀₂ p₀₂' : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : MulStruct p₀₁ p₁₂ p₀₂ i) (h₀₂ : RelStruct₀ p₀₂ p₀₂') :
    MulStruct p₀₁ p₁₂ p₀₂' i :=
  MulStruct.assoc' h (MulStruct.mulOne p₁₂ i)
    (relStructSuccEquivMulStruct (RelStruct₀.relStruct (RelStruct.symm h₀₂) i.succ))

end SSet.PtSimplex

namespace TopologyByExample.KanHomotopy

open SSet

/-- The `n`-th homotopy group of a simplicial set `X` at a vertex `x`: the quotient of the
pointed `n`-simplices by the equivalence relation generated by `SSet.PtSimplex.RelStruct₀`.
(It is a group when `n ≥ 1` and `X` is a Kan complex.) -/
def π (n : ℕ) (X : SSet.{u}) (x : X _⦋0⦌) : Type u :=
  Quot (fun p q : X.PtSimplex n x ↦ Nonempty (p.RelStruct₀ q))

namespace π

variable {n : ℕ} {X : SSet.{u}} {x : X _⦋0⦌}

/-- The class of a pointed simplex. -/
def mk (f : X.PtSimplex n x) : π n X x := Quot.mk _ f

lemma mk_surjective : Function.Surjective (π.mk : _ → π n X x) :=
  Quot.mk_surjective

@[elab_as_elim, cases_eliminator, induction_eliminator]
lemma rec {motive : π n X x → Prop}
    (mk : ∀ (f : X.PtSimplex n x), motive (mk f)) (y : π n X x) : motive y := by
  obtain ⟨f, rfl⟩ := y.mk_surjective
  exact mk f

instance : One (π n X x) where
  one := mk .const

lemma one_eq : (1 : π n X x) = mk .const := rfl

variable [KanComplex X]

lemma mk_eq_mk_iff {p q : X.PtSimplex (n + 1) x} :
    mk p = mk q ↔ Nonempty (p.RelStruct₀ q) := by
  refine Quot.eq.trans ⟨fun r ↦ ?_, fun h ↦ Relation.EqvGen.rel _ _ h⟩
  induction r with
  | rel p q h => exact h
  | refl p => exact ⟨.refl _ _⟩
  | symm _ _ _ h => exact ⟨h.some.symm⟩
  | trans _ _ _ _ _ h₁ h₂ => exact ⟨h₁.some.trans h₂.some⟩

lemma mk_eq_mk_iff' {p q : X.PtSimplex (n + 1) x} (i : Fin (n + 2)) :
    mk p = mk q ↔ Nonempty (p.RelStruct q i) :=
  mk_eq_mk_iff.trans ⟨fun ⟨h⟩ ↦ ⟨h.relStruct i⟩, fun ⟨h⟩ ↦ ⟨h.relStruct₀⟩⟩

lemma mk_eq_one_iff (p : X.PtSimplex (n + 1) x) :
    mk p = 1 ↔ Nonempty (p.RelStruct₀ .const) :=
  mk_eq_mk_iff

namespace group

/-- Auxiliary definition for `group.mul`. -/
noncomputable def mul' (p q : X.PtSimplex (n + 1) x) (i : Fin (n + 1)) :
    X.PtSimplex (n + 1) x :=
  (PtSimplex.MulStruct.nonempty p q i).choose

/-- The chosen `MulStruct` structure for `mul'`. -/
noncomputable def mulStruct (p q : X.PtSimplex (n + 1) x) (i : Fin (n + 1)) :
    PtSimplex.MulStruct p q (mul' p q i) i :=
  (PtSimplex.MulStruct.nonempty p q i).choose_spec.some

/-- The multiplication on `π (n + 1) X x`, which depends a priori on `i : Fin (n + 1)`. -/
noncomputable def mul (i : Fin (n + 1)) (g₁ g₂ : π (n + 1) X x) : π (n + 1) X x := by
  refine Quot.lift₂ (fun p q ↦ mk (mul' p q i)) ?_ ?_ g₁ g₂
  · rintro p q q' ⟨h⟩
    rw [mk_eq_mk_iff]
    exact ⟨PtSimplex.MulStruct.unique (mulStruct p q i) (mulStruct p q' i)
      (.refl p 0) h⟩
  · rintro p p' q ⟨h⟩
    rw [mk_eq_mk_iff]
    exact ⟨PtSimplex.MulStruct.unique (mulStruct p q i) (mulStruct p' q i)
      h (.refl q 0)⟩

lemma mul_eq_of_mulStruct {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ i) : mul i (mk g₁) (mk g₂) = mk g₁₂ := by
  change mk _ = mk _
  rw [mk_eq_mk_iff]
  exact ⟨PtSimplex.MulStruct.unique (mulStruct g₁ g₂ i) h (.refl g₁ 0) (.refl g₂ 0)⟩

lemma mul_mk_eq_iff {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} {i : Fin (n + 1)} :
    mul i (mk g₁) (mk g₂) = mk g₁₂ ↔
      Nonempty (PtSimplex.MulStruct g₁ g₂ g₁₂ i) := by
  constructor
  · intro h
    change mk _ = mk _ at h
    rw [mk_eq_mk_iff] at h
    exact ⟨PtSimplex.MulStruct.unique' (mulStruct g₁ g₂ i) h.some⟩
  · rintro ⟨h⟩
    exact mul_eq_of_mulStruct h

lemma mul_assoc (i : Fin (n + 1)) (g₁ g₂ g₃ : π (n + 1) X x) :
    mul i (mul i g₁ g₂) g₃ = mul i g₁ (mul i g₂ g₃) := by
  induction g₁ with | mk p₁
  induction g₂ with | mk p₂
  induction g₃ with | mk p₃
  exact mul_eq_of_mulStruct
    (PtSimplex.MulStruct.assoc (mulStruct p₁ p₂ i) (mulStruct p₂ p₃ i)
      (mulStruct p₁ (mul' p₂ p₃ i) i))

lemma one_mul (i : Fin (n + 1)) (g : π (n + 1) X x) :
    mul i 1 g = g := by
  obtain ⟨p, rfl⟩ := g.mk_surjective
  exact mul_eq_of_mulStruct (PtSimplex.MulStruct.oneMul p i)

lemma mul_one (i : Fin (n + 1)) (g : π (n + 1) X x) :
    mul i g 1 = g := by
  obtain ⟨p, rfl⟩ := g.mk_surjective
  exact mul_eq_of_mulStruct (PtSimplex.MulStruct.mulOne p i)

lemma exists_left_inverse (i : Fin (n + 1)) (f : π (n + 1) X x) :
    ∃ g, mul i g f = 1 := by
  induction f with | mk p
  obtain ⟨q, ⟨h⟩⟩ := PtSimplex.MulStruct.exists_left_inverse p i
  exact ⟨_, mul_eq_of_mulStruct h⟩

/-- A choice of left inverse. -/
noncomputable def inv (i : Fin (n + 1)) (f : π (n + 1) X x) : π (n + 1) X x :=
  (exists_left_inverse i f).choose

lemma inv_mul (i : Fin (n + 1)) (f : π (n + 1) X x) :
    mul i (inv i f) f = 1 := (exists_left_inverse i f).choose_spec

end group

variable (x) in
/-- The group structure on `π (n + 1) X x` given by the products at the index
`i : Fin (n + 1)`. -/
@[implicit_reducible]
noncomputable def group' (i : Fin (n + 1)) : Group (π (n + 1) X x) where
  mul := group.mul i
  mul_assoc := group.mul_assoc i
  one_mul := group.one_mul i
  mul_one := group.mul_one i
  inv := group.inv i
  inv_mul_cancel _ := group.inv_mul _ _

lemma mul_eq_of_mulStruct' {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} {i : Fin (n + 1)}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ i) :
    letI := group' x i
    π.mk g₁ * π.mk g₂ = π.mk g₁₂ :=
  group.mul_eq_of_mulStruct h

noncomputable instance group : Group (π (n + 1) X x) := group' x (Fin.last n)

lemma mul_mk_eq_iff {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x} :
    mk g₁ * mk g₂ = mk g₁₂ ↔
      Nonempty (PtSimplex.MulStruct g₁ g₂ g₁₂ (Fin.last _)) :=
  group.mul_mk_eq_iff

lemma mul_eq_of_mulStruct {g₁ g₂ g₁₂ : X.PtSimplex (n + 1) x}
    (h : PtSimplex.MulStruct g₁ g₂ g₁₂ (Fin.last _)) :
    π.mk g₁ * π.mk g₂ = π.mk g₁₂ :=
  group.mul_eq_of_mulStruct h

end π

end TopologyByExample.KanHomotopy
