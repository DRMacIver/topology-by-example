/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import Mathlib.CategoryTheory.Groupoid.FreeGroupoidOfCategory
public import Mathlib.CategoryTheory.Groupoid.VertexGroup
public import Mathlib.CategoryTheory.SingleObj
public import Mathlib.CategoryTheory.Category.Preorder
public import Mathlib.GroupTheory.FinitelyPresentedGroup
public import Mathlib.GroupTheory.FreeGroup.Reduce
public import Mathlib.Tactic.DeriveFintype

/-!
# Every finitely presented group is a vertex group of the free groupoid of a finite poset

Given words `w r` (for `r : R`) in the letters `S × Bool`, we build a finite poset `Pt w`, the
*presentation model*, and show that the vertex group at its base point of the free groupoid
`CategoryTheory.FreeGroupoid (Pt w)` is the group presented by the generators `S` and the
relators `w r`, provided every word is nonempty. The model is

* a *bouquet* of pseudocircles: a minimal base point `base`, and for each generator `s` a minimal
  point `low s` and two maximal points `up true s`, `up false s`, each above `base` and `low s`;
* for each relator `r` of length `L`, a cycle of `4 L` points `cyc r j k` (`j < L`, `k < 4`,
  even `k` minimal and odd `k` maximal), mapped monotonically onto the bouquet so that the
  stretch over the `j`-th letter runs once around the pseudocircle of that letter in its
  direction, with the non-Hausdorff mapping cylinder order (a cycle point lies below a bouquet
  point when its image does);
* for each relator `r`, a cone point `cone r` above every point of the cycle of `r`.

Lifting labels of the relations (a functor to the presented group) gives a homomorphism from the
vertex group to the presented group; the loops around the pseudocircles give a homomorphism
back, well defined because each relator loop contracts through its cone point. The two are
inverse to each other.

## Main results

* `PresentationModel.vertexGroupMulEquiv`: the vertex group at the base point is the presented
  group;
* `PresentationModel.nonempty_hom`: the free groupoid of the model is connected;
* `exists_finite_poset_vertexGroup_presentedGroup`: the same for a finite set of relators on
  finitely many generators;
* `exists_finite_poset_vertexGroup`: every finitely presented group is, up to isomorphism, the
  vertex group of the free groupoid of a finite poset at a point from which every point is
  reached.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

namespace TopologyByExample.FinitePoset.PresentationModel

open CategoryTheory

universe u

variable {S R : Type u}

/-- The points of the bouquet of pseudocircles. -/
inductive Bouquet (S : Type u) : Type u
  | base
  | low (s : S)
  | up (e : Bool) (s : S)
  deriving Fintype

namespace Bouquet

/-- The order of the bouquet. -/
protected def Le : Bouquet S → Bouquet S → Prop
  | base, base => True
  | base, low _ => False
  | base, up _ _ => True
  | low _, base => False
  | low s, low t => s = t
  | low s, up _ t => s = t
  | up _ _, base => False
  | up _ _, low _ => False
  | up e s, up e' t => e = e' ∧ s = t

/-- The bouquet of pseudocircles: `base` and the `low s` are minimal, the `up e s` maximal. -/
instance : PartialOrder (Bouquet S) where
  le := Bouquet.Le
  le_refl x := by cases x <;> simp [Bouquet.Le]
  le_trans x y z := by
    cases x <;> cases y <;> cases z <;> simp +contextual [Bouquet.Le]
  le_antisymm x y := by
    cases x <;> cases y <;> simp +contextual [Bouquet.Le]

/-- The order of the bouquet, unfolded. -/
lemma le_def {x y : Bouquet S} : x ≤ y ↔ Bouquet.Le x y := Iff.rfl

end Bouquet

/-- The image in the bouquet of the four points of the cylinder over one letter `(s, ε)`. -/
def img (a : S × Bool) : Fin 4 → Bouquet S
  | 0 => .base
  | 1 => .up a.2 a.1
  | 2 => .low a.1
  | 3 => .up (!a.2) a.1

/-- The order on the cycle of `4 n` points: `(j, k) ≤ (j', k')`. -/
def CycLe (n j : ℕ) (k : Fin 4) (j' : ℕ) (k' : Fin 4) : Prop :=
  (j = j' ∧ k = k') ∨ (j = j' ∧ k = 0 ∧ k' = 1) ∨ (j = j' ∧ k = 2 ∧ k' = 1) ∨
    (j = j' ∧ k = 2 ∧ k' = 3) ∨ ((j' + 1) % n = j ∧ k = 0 ∧ k' = 3)

namespace CycLe

variable {n j j' j'' : ℕ} {k k' k'' : Fin 4}

/-- The cycle relation is reflexive. -/
lemma refl : CycLe n j k j k := Or.inl ⟨rfl, rfl⟩

/-- A strict relation of the cycle ends at an odd index. -/
lemma odd_of_ne (h : CycLe n j k j' k') (hne : ¬(j = j' ∧ k = k')) : k' = 1 ∨ k' = 3 := by
  rcases h with h | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩ | ⟨-, -, rfl⟩
  exacts [absurd h hne, .inl rfl, .inl rfl, .inr rfl, .inr rfl]

/-- A strict relation of the cycle starts at an even index. -/
lemma even_of_ne (h : CycLe n j k j' k') (hne : ¬(j = j' ∧ k = k')) : k = 0 ∨ k = 2 := by
  rcases h with h | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩ | ⟨-, rfl, -⟩
  exacts [absurd h hne, .inl rfl, .inr rfl, .inr rfl, .inl rfl]

/-- The cycle relation is transitive: there are no chains of two strict relations. -/
lemma trans (h₁ : CycLe n j k j' k') (h₂ : CycLe n j' k' j'' k'') : CycLe n j k j'' k'' := by
  by_cases e₁ : j = j' ∧ k = k'
  · obtain ⟨rfl, rfl⟩ := e₁; exact h₂
  by_cases e₂ : j' = j'' ∧ k' = k''
  · obtain ⟨rfl, rfl⟩ := e₂; exact h₁
  rcases h₁.odd_of_ne e₁ with rfl | rfl <;> rcases h₂.even_of_ne e₂ with h | h <;>
    exact absurd h (by decide)

/-- The cycle relation is antisymmetric. -/
lemma antisymm (h₁ : CycLe n j k j' k') (h₂ : CycLe n j' k' j k) : j = j' ∧ k = k' := by
  by_contra e₁
  have e₂ : ¬(j' = j ∧ k' = k) := fun h ↦ e₁ ⟨h.1.symm, h.2.symm⟩
  rcases h₁.odd_of_ne e₁ with rfl | rfl <;> rcases h₂.even_of_ne e₂ with h | h <;>
    exact absurd h (by decide)

end CycLe

variable (w : R → List (S × Bool))

/-- The points of the presentation model of the words `w`. -/
inductive Pt : Type u
  | ofB (x : Bouquet S)
  | cyc (r : R) (j : Fin (w r).length) (k : Fin 4)
  | cone (r : R)
  deriving Fintype

namespace Pt

variable {w}

/-- The order of the presentation model. -/
protected def Le : Pt w → Pt w → Prop
  | ofB x, ofB y => x ≤ y
  | ofB _, cyc .. => False
  | ofB _, cone _ => False
  | cyc r j k, ofB y => img (w r)[j] k ≤ y
  | cyc r j k, cyc r' j' k' => r = r' ∧ CycLe (w r).length j k j' k'
  | cyc r _ _, cone r' => r = r'
  | cone _, ofB _ => False
  | cone _, cyc .. => False
  | cone r, cone r' => r = r'

/-- The map from a cycle to the bouquet is monotone. -/
lemma img_mono {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') : img (w r)[j] k ≤ img (w r)[j'] k' := by
  rcases h with ⟨h1, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ |
    ⟨-, rfl, rfl⟩
  · rw [Fin.ext h1]
  all_goals try rw [Fin.ext h1]
  all_goals simp [img, Bouquet.le_def, Bouquet.Le]

/-- The presentation model is a partially ordered set. -/
instance : PartialOrder (Pt w) where
  le := Pt.Le
  le_refl x := by
    cases x <;> simp [Pt.Le, CycLe]
  le_trans x y z h₁ h₂ := by
    cases x <;> cases y <;> cases z <;> (try exact (h₁ : False).elim) <;>
      (try exact (h₂ : False).elim)
    case ofB.ofB.ofB => exact le_trans (α := Bouquet S) h₁ h₂
    case cyc.ofB.ofB => exact le_trans (α := Bouquet S) h₁ h₂
    case cyc.cyc.ofB =>
      obtain ⟨rfl, h₁⟩ := h₁
      exact (img_mono h₁).trans h₂
    case cyc.cyc.cyc =>
      obtain ⟨rfl, h₁⟩ := h₁
      obtain ⟨rfl, h₂⟩ := h₂
      exact ⟨rfl, h₁.trans h₂⟩
    case cyc.cyc.cone => exact h₁.1.trans h₂
    case cyc.cone.cone => exact h₁.trans h₂
    case cone.cone.cone => exact h₁.trans h₂
  le_antisymm x y h₁ h₂ := by
    cases x <;> cases y <;> (try exact (h₁ : False).elim) <;> (try exact (h₂ : False).elim)
    case ofB.ofB => rw [le_antisymm (α := Bouquet S) h₁ h₂]
    case cyc.cyc =>
      obtain ⟨rfl, h₁⟩ := h₁
      obtain ⟨h, rfl⟩ := h₁.antisymm h₂.2
      rw [Fin.ext h]
    case cone.cone => rw [(h₁ : _ = _)]

/-- The point of the bouquet under a point of the model (the cone points go to the base). -/
def toB : Pt w → Bouquet S
  | ofB x => x
  | cyc r j k => img (w r)[j] k
  | cone _ => .base

/-- Every point other than a cone point lies below its image in the bouquet. -/
lemma le_ofB_toB : ∀ {u : Pt w}, (∀ r, u ≠ cone r) → u ≤ ofB (toB u)
  | ofB x, _ => le_refl (ofB x)
  | cyc r j k, _ => le_refl (img (w r)[j] k)
  | cone r, h => (h r rfl).elim

/-- Only cone points lie below cone points. -/
lemma ne_cone_of_le : ∀ {u v : Pt w}, u ≤ v → (∀ r, v ≠ cone r) → ∀ r, u ≠ cone r
  | cone _, ofB _, h, _ => (h : False).elim
  | cone _, cyc .., h, _ => (h : False).elim
  | cone _, cone _, _, hv => (hv _ rfl).elim
  | ofB _, _, _, _ => fun _ ↦ nofun
  | cyc .., _, _, _ => fun _ ↦ nofun

/-- The retraction onto the bouquet is monotone away from the cone points. -/
lemma toB_mono {u v : Pt w} (h : u ≤ v) (hv : ∀ r, v ≠ cone r) : toB u ≤ toB v := by
  cases u <;> cases v
  case ofB.ofB => exact h
  case cyc.ofB => exact h
  case cyc.cyc => obtain ⟨rfl, h⟩ := h; exact img_mono h
  all_goals first | exact (h : False).elim | exact (hv _ rfl).elim

end Pt

/-! ### Labels -/

namespace Bouquet

/-- The labels of the relations of the bouquet: the relation `low s ≤ up false s` is labelled
`(of s)⁻¹` and every other relation `1`. -/
def lab : Bouquet S → Bouquet S → FreeGroup S
  | low s, up false _ => (FreeGroup.of s)⁻¹
  | _, _ => 1

/-- The label of a reflexive relation is trivial. -/
@[simp] lemma lab_self (x : Bouquet S) : lab x x = 1 := by cases x <;> rfl

/-- The relations from the base point are labelled `1`. -/
@[simp] lemma lab_base (x : Bouquet S) : lab base x = 1 := rfl

/-- The relation `low s ≤ up true s` is labelled `1`. -/
@[simp] lemma lab_low_up_true (s t : S) : lab (low s) (up true t) = 1 := rfl

/-- The relation `low s ≤ up false s` is labelled `(of s)⁻¹`. -/
@[simp] lemma lab_low_up_false (s t : S) : lab (low s) (up false t) = (FreeGroup.of s)⁻¹ := rfl

/-- The labels are functorial (for the composition order of `SingleObj`). -/
lemma lab_trans {x y z : Bouquet S} (h₁ : x ≤ y) (h₂ : y ≤ z) :
    lab x z = lab y z * lab x y := by
  cases x <;> cases y <;> cases z <;> simp_all [le_def, Bouquet.Le, lab]

/-- The letter `a` is the label of `low ≤ up a.2` divided by that of `low ≤ up (!a.2)`. -/
lemma lab_letter (a : S × Bool) :
    lab (low a.1) (up a.2 a.1) = FreeGroup.mk [a] * lab (low a.1) (up (!a.2) a.1) := by
  obtain ⟨s, _ | _⟩ := a
  · change (FreeGroup.of s)⁻¹ = FreeGroup.mk [(s, false)] * 1
    rw [mul_one, FreeGroup.of, FreeGroup.inv_mk]
    rfl
  · change (1 : FreeGroup S) = FreeGroup.of s * (FreeGroup.of s)⁻¹
    rw [mul_inv_cancel]

end Bouquet

variable (w : R → List (S × Bool))

/-- The relators of the presentation: the words `w r`. -/
def rels : Set (FreeGroup S) := Set.range fun r ↦ FreeGroup.mk (w r)

/-- The image in the presented group of the first `m` letters of the word `w r`. -/
def pre (r : R) (m : ℕ) : PresentedGroup (rels w) :=
  PresentedGroup.mk _ (FreeGroup.mk ((w r).take m))

variable {w}

/-- The empty prefix is trivial. -/
@[simp] lemma pre_zero (r : R) : pre w r 0 = 1 := by
  simp [pre, ← FreeGroup.one_eq_mk]

/-- Prefixes grow by one letter at a time, and the whole relator is trivial. -/
lemma pre_succ_mod (r : R) (j : Fin (w r).length) :
    pre w r ((j + 1) % (w r).length) =
      pre w r j * PresentedGroup.mk _ (FreeGroup.mk [(w r)[j]]) := by
  have key : pre w r j * PresentedGroup.mk _ (FreeGroup.mk [(w r)[j]]) = pre w r (j + 1) := by
    rw [pre, pre, ← map_mul, FreeGroup.mul_mk, List.take_add_one,
      List.getElem?_eq_getElem j.isLt]
    rfl
  rw [key]
  rcases Nat.lt_or_ge (j + 1) (w r).length with h | h
  · rw [Nat.mod_eq_of_lt h]
  · have e : (j : ℕ) + 1 = (w r).length := le_antisymm j.isLt h
    rw [e, Nat.mod_self, pre_zero, pre, List.take_length]
    exact (PresentedGroup.one_of_mem
      (Set.mem_range_self (f := fun r ↦ FreeGroup.mk (w r)) r)).symm

variable (w) in
/-- The label of the relation from the cycle point `(j, k)` of `r` to the cone point of `r`. -/
def mu (r : R) (j : Fin (w r).length) : Fin 4 → PresentedGroup (rels w)
  | 0 => pre w r j
  | 1 => pre w r j
  | 2 => pre w r j * PresentedGroup.mk _
      (Bouquet.lab (.low (w r)[j].1) (.up (w r)[j].2 (w r)[j].1))
  | 3 => pre w r ((j + 1) % (w r).length)

namespace Pt

/-- The labels of the relations of the model, in the presented group. -/
def glab : Pt w → Pt w → PresentedGroup (rels w)
  | cyc r j k, cone _ => mu w r j k
  | ofB _, cone _ => 1
  | cone _, _ => 1
  | u, v => PresentedGroup.mk _ (Bouquet.lab (toB u) (toB v))

/-- Away from the cone points the labels are those of the bouquet. -/
lemma glab_of_ne_cone {u v : Pt w} (hv : ∀ r, v ≠ cone r) :
    glab u v = PresentedGroup.mk _ (Bouquet.lab (toB u) (toB v)) := by
  cases u <;> cases v <;> first | rfl | exact (hv _ rfl).elim

/-- The cone labels are compatible with the labels of the cycle. -/
lemma mu_cond {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') :
    mu w r j k = mu w r j' k' *
      PresentedGroup.mk _ (Bouquet.lab (img (w r)[j] k) (img (w r)[j'] k')) := by
  rcases h with ⟨h1, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ | ⟨h1, rfl, rfl⟩ |
    ⟨h1, rfl, rfl⟩
  · rw [Fin.ext h1]; simp
  · rw [Fin.ext h1]; simp [mu, img]
  · rw [Fin.ext h1]; simp [mu, img]
  · rw [Fin.ext h1]
    simp only [mu, img]
    rw [pre_succ_mod r j', mul_assoc, ← map_mul, ← Bouquet.lab_letter]
  · simp only [mu, img, Bouquet.lab_base, map_one, mul_one]
    rw [← h1]

/-- The label of a reflexive relation is trivial. -/
@[simp] lemma glab_self (u : Pt w) : glab u u = 1 := by
  cases u <;> simp [glab, toB]

/-- The labels are functorial (for the composition order of `SingleObj`). -/
lemma glab_trans {u v z : Pt w} (h₁ : u ≤ v) (h₂ : v ≤ z) :
    glab u z = glab v z * glab u v := by
  by_cases hz : ∀ r, z ≠ cone r
  · have hv := ne_cone_of_le h₂ hz
    rw [glab_of_ne_cone hz, glab_of_ne_cone hz, glab_of_ne_cone hv, ← map_mul,
      Bouquet.lab_trans (toB_mono h₁ hv) (toB_mono h₂ hz)]
  push Not at hz
  obtain ⟨r, rfl⟩ := hz
  cases v <;> cases u <;> try first | exact (h₁ : False).elim | exact (h₂ : False).elim
  case cyc.cyc =>
    obtain ⟨rfl, h₁⟩ := h₁
    exact mu_cond h₁
  all_goals simp [glab]

variable (w) in
/-- The labels as a functor from the model to the presented group. -/
def labFunctor : Pt w ⥤ SingleObj (PresentedGroup (rels w)) where
  obj _ := SingleObj.star _
  map {u v} _ := glab u v
  map_id u := (glab_self u).trans (SingleObj.id_as_one (PresentedGroup (rels w)) _).symm
  map_comp {u v z} f g := by
    rw [SingleObj.comp_as_mul]
    exact glab_trans (leOfHom f) (leOfHom g)

/-- The bouquet is a subposet of the model. -/
@[simp] lemma ofB_le_ofB {x y : Bouquet S} : (ofB x : Pt w) ≤ ofB y ↔ x ≤ y := Iff.rfl

/-- The base point lies below every maximal point of the bouquet. -/
lemma base_le_up (e : Bool) (s : S) : (ofB .base : Pt w) ≤ ofB (.up e s) := trivial

/-- The point `low s` lies below both maximal points of the `s`-th pseudocircle. -/
lemma low_le_up (e : Bool) (s : S) : (ofB (.low s) : Pt w) ≤ ofB (.up e s) := rfl

/-- A cycle point lies below its image in the bouquet. -/
lemma cyc_le_ofB (r : R) (j : Fin (w r).length) (k : Fin 4) :
    cyc r j k ≤ ofB (img (w r)[j] k) := le_refl (img (w r)[j] k)

/-- A cycle point lies below its cone point. -/
lemma cyc_le_cone (r : R) (j : Fin (w r).length) (k : Fin 4) : cyc r j k ≤ cone r := rfl

end Pt

/-! ### Paths in the free groupoid -/

open FreeGroupoid

/-- The arrow of the free groupoid given by a relation of the model. -/
abbrev arr {u v : Pt w} (h : u ≤ v) : FreeGroupoid.mk u ⟶ FreeGroupoid.mk v := homMk (homOfLE h)

/-- Composition of arrows of relations. -/
lemma arr_comp {u v z : Pt w} (h₁ : u ≤ v) (h₂ : v ≤ z) :
    arr h₁ ≫ arr h₂ = arr (h₁.trans h₂) :=
  ((of _).map_comp _ _).symm

/-- The arrow of a reflexive relation is the identity. -/
@[simp] lemma arr_refl (u : Pt w) : arr (le_refl u) = 𝟙 _ := (of _).map_id u

/-- The base point of the model. -/
abbrev bp : Pt w := .ofB .base

/-- The chosen paths from the base point to the points of the bouquet. -/
def tauB : (x : Bouquet S) → (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk (Pt.ofB x : Pt w))
  | .base => 𝟙 _
  | .up e s => arr (Pt.base_le_up e s)
  | .low s => arr (Pt.base_le_up true s) ≫ inv (arr (Pt.low_le_up true s))

variable (w) in
/-- The loop of the generator `s`: once around the `s`-th pseudocircle. -/
def loop (s : S) : FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp :=
  tauB (.low s) ≫ arr (Pt.low_le_up false s) ≫ inv (arr (Pt.base_le_up false s))

variable (w) in
/-- The homomorphism from the free group sending each generator to its loop. -/
def psi0 : FreeGroup S →* (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) :=
  FreeGroup.lift (loop w)

/-- The key identity on the bouquet: the loop through a relation is the image of the inverse
of its label. -/
lemma psi0_inv_lab {x y : Bouquet S} (h : x ≤ y) :
    psi0 w (Bouquet.lab x y)⁻¹ =
      tauB x ≫ arr (Pt.ofB_le_ofB.2 h : (Pt.ofB x : Pt w) ≤ .ofB y) ≫ inv (tauB y) := by
  cases x <;> cases y <;> try exact (h : False).elim
  case low.low s t => obtain rfl : s = t := h; simp
  case low.up s e t =>
    obtain rfl : s = t := h
    cases e
    · simp [psi0, loop, tauB]
    · simp [tauB]
  case up.up e s e' t =>
    obtain ⟨rfl, rfl⟩ : e = e' ∧ s = t := h
    simp
  all_goals simp [tauB]


section Paths

variable (hw : ∀ r, w r ≠ [])

/-- The first index of the (nonempty) word `w r`. -/
def first (r : R) : Fin (w r).length := ⟨0, List.length_pos_iff.2 (hw r)⟩

/-- The chosen path from the base point to a cycle point. -/
def tauCyc (r : R) (j : Fin (w r).length) (k : Fin 4) :
    FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk (.cyc r j k) :=
  tauB (img (w r)[j] k) ≫ inv (arr (Pt.cyc_le_ofB r j k))

/-- The chosen paths from the base point to the points of the model. -/
def tau : (u : Pt w) → (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk u)
  | .ofB x => tauB x
  | .cyc r j k => tauCyc r j k
  | .cone r => tauCyc r (first hw r) 0 ≫ arr (Pt.cyc_le_cone r _ 0)

/-- The chosen path to the base point is trivial. -/
@[simp] lemma tau_bp : tau hw (bp : Pt w) = 𝟙 _ := rfl

/-- Away from the cone points the chosen paths go through the bouquet. -/
lemma tau_of_ne_cone {u : Pt w} (hu : ∀ r, u ≠ .cone r) :
    tau hw u = tauB (Pt.toB u) ≫ inv (arr (Pt.le_ofB_toB hu)) := by
  cases u
  case ofB x => simp [tau, Pt.toB]
  case cyc r j k => rfl
  case cone r => exact (hu r rfl).elim

end Paths

/-- The chosen path from the base point to a point that is not a cone point. -/
def tauNC (u : Pt w) (hu : ∀ r, u ≠ .cone r) :
    FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk u :=
  tauB (Pt.toB u) ≫ inv (arr (Pt.le_ofB_toB hu))

/-- The chosen paths agree with `tauNC` away from the cone points. -/
lemma tau_eq_tauNC (hw : ∀ r, w r ≠ []) {u : Pt w} (hu : ∀ r, u ≠ .cone r) :
    tau hw u = tauNC u hu :=
  tau_of_ne_cone hw hu

/-- The key identity: away from the cone points, the loop through a relation is the image of
the inverse of its label. -/
lemma psi0_inv_lab_eq {u v : Pt w} (h : u ≤ v) (hv : ∀ r, v ≠ .cone r) :
    psi0 w (Bouquet.lab (Pt.toB u) (Pt.toB v))⁻¹ =
      tauNC u (Pt.ne_cone_of_le h hv) ≫ arr h ≫ inv (tauNC v hv) := by
  have hu := Pt.ne_cone_of_le h hv
  rw [tauNC, tauNC, psi0_inv_lab (Pt.toB_mono h hv)]
  have e : arr h ≫ arr (Pt.le_ofB_toB hv) =
      arr (Pt.le_ofB_toB hu) ≫ arr (Pt.ofB_le_ofB.2 (Pt.toB_mono h hv)) := by
    rw [arr_comp, arr_comp]
  simp only [Category.assoc, IsIso.inv_comp, IsIso.inv_inv, reassoc_of% e,
    IsIso.inv_hom_id_assoc]

/-- The chosen path from the base point through a cycle point to the cone point. -/
def sig (r : R) (j : Fin (w r).length) (k : Fin 4) :
    FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk (.cone r) :=
  tauCyc r j k ≫ arr (Pt.cyc_le_cone r j k)

/-- The key identity on a cycle, with the paths through its cone point. -/
lemma psi0_inv_lab_cyc {r : R} {j j' : Fin (w r).length} {k k' : Fin 4}
    (h : CycLe (w r).length j k j' k') :
    psi0 w (Bouquet.lab (img (w r)[j] k) (img (w r)[j'] k'))⁻¹ =
      sig r j k ≫ inv (sig r j' k') := by
  have h' : (Pt.cyc r j k : Pt w) ≤ .cyc r j' k' := ⟨rfl, h⟩
  refine (psi0_inv_lab_eq h' (fun _ ↦ nofun)).trans ?_
  rw [sig, sig, ← arr_comp h' (Pt.cyc_le_cone r j' k')]
  simp [tauNC, tauCyc, Pt.toB]

/-- The next index along a cycle. -/
def next {n : ℕ} (j : Fin n) : Fin n := ⟨(j + 1) % n, Nat.mod_lt _ (j.pos)⟩

/-- Two arrows `f, g` with `f ≫ inv g = 𝟙` are equal. -/
lemma eq_of_one_eq_comp_inv {C : Type*} [Category C] {X Y : C} {f g : X ⟶ Y} [IsIso g]
    (h : 𝟙 X = f ≫ inv g) : f = g := by
  rw [← Category.comp_id f, ← IsIso.inv_hom_id g, ← Category.assoc, ← h, Category.id_comp]

/-- The paths through the cycle points `(j, 0)` and `(j, 1)` agree. -/
lemma sig_one (r : R) (j : Fin (w r).length) : sig r j 1 = sig r j 0 := by
  have e := psi0_inv_lab_cyc (r := r) (j := j) (j' := j) (k := 0) (k' := 1)
    (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))
  simp only [img, Bouquet.lab_base, inv_one, map_one, Groupoid.vertexGroup_one] at e
  exact (eq_of_one_eq_comp_inv e).symm

/-- The paths through the cycle points `(j, 3)` and `(j + 1, 0)` agree. -/
lemma sig_three (r : R) (j : Fin (w r).length) : sig r j 3 = sig r (next j) 0 := by
  have e := psi0_inv_lab_cyc (r := r) (j := next j) (j' := j) (k := 0) (k' := 3)
    (Or.inr (Or.inr (Or.inr (Or.inr ⟨rfl, rfl, rfl⟩))))
  simp only [img, Bouquet.lab_base, inv_one, map_one, Groupoid.vertexGroup_one] at e
  exact (eq_of_one_eq_comp_inv e).symm

/-- The label of `(j, 2) ≤ (j, 1)`, as a loop through the cone point. -/
lemma psi0_lab_two (r : R) (j : Fin (w r).length) :
    psi0 w (Bouquet.lab (.low (w r)[j].1) (.up (w r)[j].2 (w r)[j].1)) =
      sig r j 0 ≫ inv (sig r j 2) := by
  have e := psi0_inv_lab_cyc (r := r) (j := j) (j' := j) (k := 2) (k' := 1)
    (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩)))
  simp only [img] at e
  rw [← inv_inv (psi0 w _), ← map_inv, e, sig_one]
  simp [Groupoid.inv_eq_inv]

/-- The label of `(j, 2) ≤ (j, 3)`, as a loop through the cone point. -/
lemma psi0_lab_two' (r : R) (j : Fin (w r).length) :
    psi0 w (Bouquet.lab (.low (w r)[j].1) (.up (!(w r)[j].2) (w r)[j].1)) =
      sig r (next j) 0 ≫ inv (sig r j 2) := by
  have e := psi0_inv_lab_cyc (r := r) (j := j) (j' := j) (k := 2) (k' := 3)
    (Or.inr (Or.inr (Or.inr (Or.inl ⟨rfl, rfl, rfl⟩))))
  simp only [img] at e
  rw [← inv_inv (psi0 w _), ← map_inv, e, sig_three]
  simp [Groupoid.inv_eq_inv]

/-- Running once along the stretch of the cycle over one letter gives the loop of the letter. -/
lemma psi0_letter (r : R) (j : Fin (w r).length) :
    psi0 w (FreeGroup.mk [(w r)[j]]) = sig r j 0 ≫ inv (sig r (next j) 0) := by
  have hl := Bouquet.lab_letter (w r)[j]
  rw [eq_mul_inv_iff_mul_eq.2 hl.symm, map_mul, map_inv, psi0_lab_two, psi0_lab_two']
  simp [Groupoid.inv_eq_inv]

/-- The index `m mod n` along the cycle of `r`. -/
def modIdx (r : R) (hr : 0 < (w r).length) (m : ℕ) : Fin (w r).length :=
  ⟨m % (w r).length, Nat.mod_lt _ hr⟩

/-- Running along the cycle over the first `m` letters gives the loop of their product. -/
lemma psi0_take (r : R) (hr : 0 < (w r).length) :
    ∀ m ≤ (w r).length, psi0 w (FreeGroup.mk ((w r).take m)) =
      sig r (modIdx r hr 0) 0 ≫ inv (sig r (modIdx r hr m) 0)
  | 0, _ => by simp [← FreeGroup.one_eq_mk]
  | m + 1, hm => by
    have hm' : m < (w r).length := hm
    rw [List.take_add_one, List.getElem?_eq_getElem hm', Option.toList_some, ← FreeGroup.mul_mk,
      map_mul, psi0_take r hr m hm'.le]
    have hj : modIdx r hr m = ⟨m, hm'⟩ := Fin.ext (Nat.mod_eq_of_lt hm')
    have hn : modIdx r hr (m + 1) = next ⟨m, hm'⟩ := rfl
    rw [hj, hn, show psi0 w (FreeGroup.mk [(w r)[m]]) = _ from psi0_letter r ⟨m, hm'⟩]
    simp [Groupoid.vertexGroup_mul]

/-- Each relator maps to the trivial loop. -/
lemma psi0_rel (hw : ∀ r, w r ≠ []) (r : R) : psi0 w (FreeGroup.mk (w r)) = 1 := by
  have hr := List.length_pos_iff.2 (hw r)
  have := psi0_take r hr (w r).length le_rfl
  rw [List.take_length] at this
  rw [this]
  have : modIdx r hr (w r).length = modIdx r hr 0 := Fin.ext (by simp [modIdx])
  simp [this]


/-! ### The two homomorphisms -/

section Iso

variable (hw : ∀ r, w r ≠ [])

/-- The homomorphism from the presented group to the vertex group at the base point. -/
def psi : PresentedGroup (rels w) →* (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) :=
  PresentedGroup.toGroup (f := loop w) (by rintro _ ⟨r, rfl⟩; exact psi0_rel hw r)

/-- `psi` extends `psi0`. -/
lemma psi_mk (x : FreeGroup S) : psi hw (PresentedGroup.mk _ x) = psi0 w x := rfl

/-- The index `0 mod n` is the first index. -/
lemma modIdx_zero (r : R) (hr : 0 < (w r).length) : modIdx r hr 0 = first hw r :=
  Fin.ext (Nat.zero_mod _)

/-- The loop of a prefix of a relator runs through the cone point of the relator. -/
lemma psi_pre (r : R) (j : Fin (w r).length) :
    psi hw (pre w r j) = sig r (first hw r) 0 ≫ inv (sig r j 0) := by
  have hr := List.length_pos_iff.2 (hw r)
  rw [pre, psi_mk, psi0_take r hr j j.isLt.le, modIdx_zero hw]
  congr 3
  exact Fin.ext (Nat.mod_eq_of_lt j.isLt)

/-- The loops of the cone labels. -/
lemma psi_mu (r : R) (j : Fin (w r).length) (k : Fin 4) :
    psi hw (mu w r j k) = sig r (first hw r) 0 ≫ inv (sig r j k) := by
  match k with
  | 0 => exact psi_pre hw r j
  | 1 => rw [sig_one]; exact psi_pre hw r j
  | 2 =>
    simp only [mu]
    rw [map_mul, psi_pre, psi_mk, psi0_lab_two]
    simp
  | 3 =>
    simp only [mu]
    rw [sig_three]
    have hr := List.length_pos_iff.2 (hw r)
    rw [pre, psi_mk, psi0_take r hr _ (Nat.mod_lt _ hr).le, modIdx_zero hw]
    congr 3
    exact Fin.ext (Nat.mod_mod _ _)

/-- The second key identity: the loop through any relation is the image of the inverse of its
label in the presented group. -/
lemma psi_inv_glab {u v : Pt w} (h : u ≤ v) :
    psi hw (Pt.glab u v)⁻¹ = tau hw u ≫ arr h ≫ inv (tau hw v) := by
  by_cases hv : ∀ r, v ≠ .cone r
  · rw [Pt.glab_of_ne_cone hv, ← map_inv, psi_mk, psi0_inv_lab_eq h hv,
      tau_eq_tauNC hw hv, tau_eq_tauNC hw (Pt.ne_cone_of_le h hv)]
  push Not at hv
  obtain ⟨r, rfl⟩ := hv
  cases u
  case ofB => exact (h : False).elim
  case cone r' =>
    obtain rfl : r' = r := h
    simp [Pt.glab]
  case cyc r' j k =>
    obtain rfl : r' = r := h
    change psi hw (mu w r' j k)⁻¹ = _
    rw [map_inv, psi_mu]
    simp [tau, sig, Groupoid.inv_eq_inv]

/-- A morphism of `SingleObj G`, as an element of `G`. -/
abbrev elem {G : Type u} [Group G] {a b : SingleObj G} (g : a ⟶ b) : G := g

/-- The chosen paths, indexed by the objects of the free groupoid. -/
def tauF (x : FreeGroupoid (Pt w)) : FreeGroupoid.mk (bp : Pt w) ⟶ x := tau hw x.as.as

/-- `psi` inverts the labels on every arrow of the free groupoid, up to the chosen paths. -/
lemma psi_inv_lift_map {x y : FreeGroupoid (Pt w)} (f : x ⟶ y) :
    psi hw (elem ((lift (Pt.labFunctor w)).map f))⁻¹ = tauF hw x ≫ f ≫ inv (tauF hw y) := by
  induction f using FreeGroupoid.hom_rec with
  | homMk f =>
    rw [elem, lift_map_homMk]
    exact psi_inv_glab hw (leOfHom f)
  | inv f hf =>
    rw [Functor.map_inv, SingleObj.inv_as_inv, elem, inv_inv, ← inv_inv (psi hw _), ← map_inv]
    rw [hf]
    simp [Groupoid.inv_eq_inv]
  | comp f g hf hg =>
    rw [Functor.map_comp, SingleObj.comp_as_mul, elem, mul_inv_rev, map_mul]
    rw [hf, hg]
    simp

/-- The homomorphism from the vertex group at the base point to the presented group, read off
from the labels. -/
def chi : (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) →* PresentedGroup (rels w) where
  toFun f := (elem ((lift (Pt.labFunctor w)).map f))⁻¹
  map_one' := by
    rw [Groupoid.vertexGroup_one, CategoryTheory.Functor.map_id, elem, SingleObj.id_as_one,
      inv_one]
  map_mul' f g := by
    rw [Groupoid.vertexGroup_mul, Functor.map_comp, elem, SingleObj.comp_as_mul, mul_inv_rev]

/-- `psi` is a left inverse of `chi`. -/
lemma psi_chi (f : FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) : psi hw (chi f) = f := by
  change psi hw (elem ((lift (Pt.labFunctor w)).map f))⁻¹ = f
  rw [psi_inv_lift_map]
  change tau hw bp ≫ f ≫ inv (tau hw bp) = f
  simp

/-- The labels functor on arrows. -/
@[simp] lemma labFunctor_map {u v : Pt w} (f : u ⟶ v) :
    (Pt.labFunctor w).map f = Pt.glab u v := rfl

/-- The labels of the bouquet relations in the presented group. -/
@[simp] lemma glab_ofB (x y : Bouquet S) :
    Pt.glab (Pt.ofB x : Pt w) (.ofB y) = PresentedGroup.mk _ (Bouquet.lab x y) := rfl

/-- `chi` sends the loop of a generator to the generator. -/
lemma chi_loop (s : S) : chi (loop w s) = PresentedGroup.of s := by
  change (elem ((lift (Pt.labFunctor w)).map (loop w s)))⁻¹ = _
  simp only [loop, tauB, Functor.map_comp, Functor.map_inv, lift_map_homMk, labFunctor_map,
    glab_ofB, elem, SingleObj.comp_as_mul, SingleObj.inv_as_inv]
  rw [Bouquet.lab_base, Bouquet.lab_base, Bouquet.lab_low_up_true, Bouquet.lab_low_up_false]
  simp only [map_one, map_inv, inv_one]
  rfl

/-- `chi` is a left inverse of `psi`. -/
lemma chi_psi (g : PresentedGroup (rels w)) : chi (psi hw g) = g := by
  have : (chi (w := w)).comp (psi hw) = MonoidHom.id _ :=
    PresentedGroup.ext fun s ↦ by simp [psi, chi_loop]
  exact DFunLike.congr_fun this g

/-- **The presentation model.** The vertex group at the base point of the free groupoid of the
model is the group presented by the words `w`. -/
def vertexGroupMulEquiv :
    (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk bp) ≃* PresentedGroup (rels w) where
  toFun := chi
  invFun := psi hw
  left_inv := psi_chi hw
  right_inv := chi_psi hw
  map_mul' := map_mul chi

include hw in
/-- The free groupoid of the model is connected. -/
lemma nonempty_hom (u : Pt w) : Nonempty (FreeGroupoid.mk (bp : Pt w) ⟶ FreeGroupoid.mk u) :=
  ⟨tau hw u⟩

end Iso

end TopologyByExample.FinitePoset.PresentationModel

namespace TopologyByExample.FinitePoset

open CategoryTheory PresentationModel

universe u

/-- Removing the trivial relator does not change a presented group. -/
def presentedGroupDiffOneMulEquiv {α : Type*} (rels : Set (FreeGroup α)) :
    PresentedGroup (rels \ {1}) ≃* PresentedGroup rels :=
  QuotientGroup.quotientMulEquivOfEq <| le_antisymm
    (Subgroup.normalClosure_mono Set.sdiff_subset)
    (Subgroup.normalClosure_le_normal fun x hx ↦ by
      by_cases h : x = 1
      · rw [h]; exact one_mem _
      · exact Subgroup.subset_normalClosure ⟨hx, h⟩)

/-- The group presented by finitely many relators on finitely many generators is the vertex
group of the free groupoid of a finite poset, at a point from which every point is reached. -/
theorem exists_finite_poset_vertexGroup_presentedGroup {α : Type u} [Finite α]
    (rels : Set (FreeGroup α)) (hrels : rels.Finite) :
    ∃ (P : Type u) (_ : PartialOrder P) (_ : Fintype P) (x : P),
      (∀ y : P, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) ∧
      Nonempty ((FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* PresentedGroup rels) := by
  classical
  have := Fintype.ofFinite α
  have := (hrels.sdiff (t := {1})).fintype
  let w : ↥(rels \ {1}) → List (α × Bool) := fun r ↦ r.val.toWord
  have hw : ∀ r, w r ≠ [] := fun r h ↦ r.property.2 (FreeGroup.toWord_eq_nil_iff.1 h)
  have hrw : PresentationModel.rels w = rels \ {1} := by
    ext x
    simp [PresentationModel.rels, w, FreeGroup.mk_toWord]
  refine ⟨Pt w, inferInstance, inferInstance, bp, nonempty_hom hw, ⟨?_⟩⟩
  exact (vertexGroupMulEquiv hw).trans <| (QuotientGroup.quotientMulEquivOfEq (by rw [hrw])).trans
    (presentedGroupDiffOneMulEquiv rels)

/-- **Every finitely presented group is the vertex group of the free groupoid of a finite
poset**, at a point from which every point is reached. -/
theorem exists_finite_poset_vertexGroup (G : Type) [Group G] [Group.IsFinitelyPresented G] :
    ∃ (P : Type) (_ : PartialOrder P) (_ : Fintype P) (x : P),
      (∀ y : P, Nonempty (FreeGroupoid.mk x ⟶ FreeGroupoid.mk y)) ∧
      Nonempty ((FreeGroupoid.mk x ⟶ FreeGroupoid.mk x) ≃* G) := by
  obtain ⟨n, rels, hrels, ⟨e⟩⟩ :=
    Group.IsFinitelyPresented.exists_mulEquiv_presentedGroup (G := G)
  obtain ⟨P, hP, hF, x, hx, ⟨e'⟩⟩ :=
    exists_finite_poset_vertexGroup_presentedGroup rels hrels
  exact ⟨P, hP, hF, x, hx, ⟨e'.trans e.symm⟩⟩

end TopologyByExample.FinitePoset
