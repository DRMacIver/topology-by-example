/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.LTheory.Part01
public import HSFormal.LTheory.Part02
public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part04
public import HSFormal.LTheory.Part05
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.CategoryTheory.Idempotents.Biproducts
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.LinearAlgebra.Matrix.Notation
public import Mathlib.Tactic.NoncommRing

/-!
# `HSFormal.LTheory.Part07`

Consolidated from 14 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.Wall
section _Consolidated_001

@[expose] public section

/-!
# The symmetric Wall trick under `NegK` (lower L-theory model, module 21)

`blueprint/lower-L-construction.md` §3.2 "H5 from NegK", §4 row 21; `blueprint/negK.md` §1.

Under `NegK B` (in fact under the weaker `NegKStablyFree B`), every strictly symmetric Poincaré
complex `P` over `Kar (C_ℤ^{∘k} B)`, `k ≥ 1`, has the same `Lconc` class as a **free** one: a
complex whose Kar idempotent is `1` in every degree of `[0, N]` (the convention of
`LiftComplex.exists_quotPoincare`).

* `Wall.KarIso e e'`: a Kar isomorphism `(X, e) ≅ (Y, e')`; `refl`, `trans`, `congr`, `zero`,
  `sum` (along arbitrary bicones), `ofStablyFree`, `absorb` (`(M, e) ⊕ F` free if
  `(M, e) ⊕ F ≅ F'`), `absorbSum` (the same for `(M, e) ⊕ (F ⊕ F'')`).
* `Wall.elemComplex F s`: `F` in every degree with `d_{s, s-1} = 1`; `elemIdem` cuts it to the
  elementary contractible Kar complex `F → F` in degrees `(s, s-1)`, contracted by `elemHomotopy`.
  `Wall.ofNullHomotopic`: `(C, p, 0)` with `p ≃ 0` is Poincaré.
* `Wall.isometric_sum_of_φ_eq_zero`: `P ≃ P ⊕ E` whenever `E.φ = 0` (then `E.p ≃ 0`).
* `Wall.strictTransport`: the strict transport of `P` along degreewise Kar isomorphisms
  `(C_r, p_r) ≅ (X_r, q_r)` (chain level: `transportComplex`, `transportHom`, `transportInv`);
  `strictTransportIsometry`.
* `Wall.exists_isometric_free` (`1 ≤ N`): `P` is homotopy isometric to a free complex
  (add the elementary pieces on `F_r` in degrees `(r, r-1)`, resp. `(1, 0)` for `r = 0`).
* `Wall.exists_cls_free_dim_zero` (`N = 0`): no elementary piece fits in `[0, 0]`; instead add the
  algebraic boundary `∂(F[1], 0)` (`SymComplex.boundary`, hyperbolic on `F ⊕ F`), which is
  null-cobordant (`nullCobordant_boundary`).  Here `P` is in general **not** isometric to a free
  complex (its degree-0 object is only stably free).
* **Relative version** (Kar complexes and pairs, via `Transport.lean`): `karHtpyEquivSumElem`
  (`(D, p) ≃ (D ⊕ E, p ⊕ e)`), `transportKarHtpyEquiv`, `exists_karHtpyEquiv_free` (a Kar
  complex in `[0, M]`, `M ≥ 1`, is Kar homotopy equivalent to a free one), `exists_free_pair`
  (`SymPair.transportD`: same boundary, free interior, `N ≥ 0`), `exists_free_nullCobordism`.
* Main results: `NegKStablyFree.exists_isometric_free`, `.exists_cls_free`,
  `.exists_free_of_lconc`, `.exists_free_pair`, `.exists_free_nullCobordism`, and the `NegK`
  versions.

**Blueprint check.**  The suggested proof is correct for `N ≥ 1` with one bookkeeping fix: the
elementary piece for `r = 0` must sit in degrees `(1, 0)` (not `(0, -1)`), as `negK.md` §1 says.
It is formalized degree by degree: after the step for degree `m`, every degree `< m` stays
Kar-free since `free ⊕ F` and `free ⊕ 0` are free.  Instead of "`E` null-cobordant + additivity"
we use that `P ⊂ P ⊕ E` is a homotopy isometry (`E.φ = 0` forces `E.p ≃ 0`), which gives
`P ≃ free`, not only equal classes.  For `N = 0` the blueprint argument does not
apply (no contractible piece lives in `[0, 0]`); the boundary trick above repairs it.  For
`N < 0` everything is `0`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v u

namespace Wall

variable {V : Type u} [Category.{v} V] [Preadditive V]

/-! ### Kar isomorphisms -/

/-- A Kar isomorphism `(X, e) ≅ (Y, e')`: Kar morphisms `hom`, `inv` with `hom inv = e` and
`inv hom = e'` (idempotence of `e`, `e'` follows). -/
structure KarIso {X Y : V} (e : X ⟶ X) (e' : Y ⟶ Y) where
  hom : X ⟶ Y
  inv : Y ⟶ X
  e_hom : e ≫ hom = hom
  hom_e : hom ≫ e' = hom
  e_inv : e' ≫ inv = inv
  inv_e : inv ≫ e = inv
  hom_inv : hom ≫ inv = e
  inv_hom : inv ≫ hom = e'

namespace KarIso

attribute [reassoc (attr := simp)] e_hom hom_e e_inv inv_e hom_inv inv_hom

variable {X Y Z : V} {e : X ⟶ X} {e' : Y ⟶ Y} {e'' : Z ⟶ Z}

/-- The identity of `(X, e)`. -/
@[simps]
def refl (he : e ≫ e = e) : KarIso e e :=
  ⟨e, e, he, he, he, he, he, he⟩

lemma inv_eq_zero (α : KarIso e e') (h : e = 0) : α.inv = 0 := by
  subst h; simpa using α.inv_e.symm

/-- Composition. -/
@[simps]
def trans (α : KarIso e e') (β : KarIso e' e'') : KarIso e e'' where
  hom := α.hom ≫ β.hom
  inv := β.inv ≫ α.inv
  e_hom := by simp
  hom_e := by simp
  e_inv := by simp
  inv_e := by simp
  hom_inv := by rw [assoc, β.hom_inv_assoc, α.hom_e_assoc, α.hom_inv]
  inv_hom := by rw [assoc, α.inv_hom_assoc, β.e_hom, β.inv_hom]

/-- Rewrite the idempotents. -/
@[simps]
def congr {f : X ⟶ X} {f' : Y ⟶ Y} (α : KarIso e e') (h : e = f) (h' : e' = f') : KarIso f f' :=
  ⟨α.hom, α.inv, h ▸ α.e_hom, h' ▸ α.hom_e, h' ▸ α.e_inv, h ▸ α.inv_e, h ▸ α.hom_inv,
    h' ▸ α.inv_hom⟩

/-- `(X, 0) ≅ (Y, 0)`. -/
@[simps]
def zero : KarIso (0 : X ⟶ X) (0 : Y ⟶ Y) :=
  ⟨0, 0, by simp, by simp, by simp, by simp, by simp, by simp⟩

/-- Direct sums of Kar isomorphisms along arbitrary bicones. -/
@[simps]
def sum {X' Y' : V} {f : X' ⟶ X'} {f' : Y' ⟶ Y'} (α : KarIso e e') (β : KarIso f f')
    (b : BinaryBicone X X') (c : BinaryBicone Y Y') :
    KarIso (b.fst ≫ e ≫ b.inl + b.snd ≫ f ≫ b.inr) (c.fst ≫ e' ≫ c.inl + c.snd ≫ f' ≫ c.inr) where
  hom := b.fst ≫ α.hom ≫ c.inl + b.snd ≫ β.hom ≫ c.inr
  inv := c.fst ≫ α.inv ≫ b.inl + c.snd ≫ β.inv ≫ b.inr
  e_hom := by simp [add_comp, comp_add]
  hom_e := by simp [add_comp, comp_add]
  e_inv := by simp [add_comp, comp_add]
  inv_e := by simp [add_comp, comp_add]
  hom_inv := by simp [add_comp, comp_add]
  inv_hom := by simp [add_comp, comp_add]

/-- `(X, e) ⊕ (X', 0) ≅ (Y, e')`. -/
@[simps]
def sumZero {X' : V} (α : KarIso e e') (b : BinaryBicone X X') :
    KarIso (b.fst ≫ e ≫ b.inl + b.snd ≫ 0 ≫ b.inr) e' where
  hom := b.fst ≫ α.hom
  inv := α.inv ≫ b.inl
  e_hom := by simp
  hom_e := by simp
  e_inv := by simp
  inv_e := by simp
  hom_inv := by simp
  inv_hom := by simp

variable [HasBinaryBiproducts V]

/-- A witness of `KarStablyFree e F F'` as a Kar isomorphism `(M ⊞ F, e ⊞ 1) ≅ (F', 1)`. -/
@[simps]
def ofStablyFree {M F F' : V} {e : M ⟶ M} {u : M ⊞ F ⟶ F'} {v : F' ⟶ M ⊞ F}
    (huv : u ≫ v = biprod.map e (𝟙 F)) (hvu : v ≫ u = 𝟙 F') :
    KarIso (biprod.map e (𝟙 F)) (𝟙 F') where
  hom := u
  inv := v
  e_hom := by rw [← huv, assoc, hvu, comp_id]
  hom_e := comp_id u
  e_inv := id_comp v
  inv_e := by rw [← huv, ← assoc, hvu, id_comp]
  hom_inv := huv
  inv_hom := hvu

/-- **Absorption**: if `(M, e) ⊕ F ≅ F'`, then `(M, e) ⊕_b F` is free for any bicone `b`. -/
def absorb {M F F' : V} {e : M ⟶ M} (he : e ≫ e = e) {u : M ⊞ F ⟶ F'} {v : F' ⟶ M ⊞ F}
    (huv : u ≫ v = biprod.map e (𝟙 F)) (hvu : v ≫ u = 𝟙 F') (b : BinaryBicone M F) :
    KarIso (b.fst ≫ e ≫ b.inl + b.snd ≫ b.inr) (𝟙 F') :=
  ((sum (refl he) (refl (id_comp (𝟙 F))) b (BinaryBiproduct.bicone M F)).congr
    (by simp) (by simp [biprod.map_eq])).trans (ofStablyFree huv hvu)

/-- **Absorption into a sum**: if `(M, e) ⊕ F ≅ F'` and `G = F ⊕ F''` (bicone `c`), then
`(M, e) ⊕_b G ≅ F' ⊞ F''` is free. -/
def absorbSum {M F F' F'' : V} {e : M ⟶ M} (he : e ≫ e = e) {u : M ⊞ F ⟶ F'}
    {v : F' ⟶ M ⊞ F} (huv : u ≫ v = biprod.map e (𝟙 F)) (hvu : v ≫ u = 𝟙 F')
    (c : BinaryBicone F F'') (hc : c.fst ≫ c.inl + c.snd ≫ c.inr = 𝟙 c.pt)
    (b : BinaryBicone M c.pt) :
    KarIso (b.fst ≫ e ≫ b.inl + b.snd ≫ b.inr) (𝟙 (F' ⊞ F'')) := by
  have hb : b.snd ≫ b.inr = b.snd ≫ c.fst ≫ c.inl ≫ b.inr + b.snd ≫ c.snd ≫ c.inr ≫ b.inr := by
    rw [← comp_add, ← assoc c.fst, ← assoc c.snd, ← add_comp, hc, id_comp]
  have he' {T : V} (h : M ⟶ T) : e ≫ e ≫ h = e ≫ h := by rw [← assoc, he]
  have huv' {T : V} (h : M ⊞ F ⟶ T) : u ≫ v ≫ h = biprod.map e (𝟙 F) ≫ h := by
    rw [← assoc, huv]
  have hv' {T : V} (h : M ⊞ F ⟶ T) :
      v ≫ biprod.fst ≫ e ≫ biprod.inl ≫ h + v ≫ biprod.snd ≫ biprod.inr ≫ h = v ≫ h := by
    have hv : v ≫ biprod.map e (𝟙 F) = v := (ofStablyFree huv hvu).inv_e
    conv_rhs => rw [← hv]
    simp [biprod.map_eq, add_comp, comp_add]
  refine
    { hom := (b.fst ≫ e ≫ biprod.inl + b.snd ≫ c.fst ≫ biprod.inr) ≫ u ≫ biprod.inl +
        b.snd ≫ c.snd ≫ biprod.inr
      inv := biprod.fst ≫ v ≫ (biprod.fst ≫ e ≫ b.inl + biprod.snd ≫ c.inl ≫ b.inr) +
        biprod.snd ≫ c.inr ≫ b.inr
      e_hom := ?_
      hom_e := by simp
      e_inv := by simp
      inv_e := ?_
      hom_inv := ?_
      inv_hom := ?_ }
  · simp [add_comp, comp_add, he']
  · simp [add_comp, comp_add, he', add_assoc]
  · simp only [add_comp, comp_add, assoc, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
      BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc, zero_comp, comp_zero, add_zero,
      zero_add, huv', biprod.map_eq, he', id_comp]
    rw [hb]; abel
  · apply biprod.hom_ext'
    · simp only [add_comp, comp_add, assoc, BinaryBicone.inl_fst_assoc,
        BinaryBicone.inl_snd_assoc, BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc,
        zero_comp, comp_zero, add_zero, zero_add, he', comp_id]
      rw [hv', reassoc_of% hvu]
    · simp [add_comp, comp_add]

end KarIso

/-! ### Elementary contractible complexes -/

/-- `F` in every degree, with `d_{s, s-1} = 1` and all other differentials `0`. -/
@[simps, implicit_reducible]
def elemComplex (F : V) (s : ℤ) : ChainComplex V ℤ where
  X _ := F
  d i j := if i = s ∧ j = s - 1 then 𝟙 F else 0
  shape i j h := by
    rw [ite_eq_right]
    rintro ⟨rfl, rfl⟩
    exact h (by simp)
  d_comp_d' i j k _ _ := by
    split_ifs with h₁ h₂
    · exfalso; omega
    all_goals simp

/-- The chain idempotent `1` in degrees `s`, `s - 1`: the elementary Kar complex `F → F`. -/
@[simps]
def elemIdem (F : V) (s : ℤ) : elemComplex F s ⟶ elemComplex F s where
  f i := if i = s ∨ i = s - 1 then 𝟙 F else 0
  comm' i j hij := by
    simp only [ComplexShape.down_Rel] at hij
    simp only [elemComplex_d]
    split_ifs <;> first | (exfalso; omega) | simp

lemma elemIdem_idem (F : V) (s : ℤ) : elemIdem F s ≫ elemIdem F s = elemIdem F s := by
  ext i
  simp only [comp_f, elemIdem_f]
  split_ifs <;> simp

lemma elemIdem_support (F : V) {s lo hi : ℤ} (h₁ : lo ≤ s - 1) (h₂ : s ≤ hi) :
    SupportedIn (elemIdem F s) lo hi := fun r hr ↦ by
  rw [elemIdem_f, ite_eq_right (by omega)]

/-- The contraction `h_{s-1 → s} = 1` of the elementary complex. -/
@[simps]
def elemHomotopy (F : V) (s : ℤ) : Homotopy (elemIdem F s) 0 where
  hom i j := if i = s - 1 ∧ j = s then 𝟙 F else 0
  zero i j hij := by
    rw [ite_eq_right]
    rintro ⟨rfl, rfl⟩
    exact hij (by simp)
  comm i := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp)]
    simp only [elemComplex_d, elemIdem_f, zero_f, add_zero]
    split_ifs <;> first | (exfalso; omega) | simp

/-! ### Degreewise bookkeeping of one step -/

/-- The degree-`r` object `(C_r, p_r)` of a Kar complex is Kar-isomorphic to a free object. -/
def KarFree {C : ChainComplex V ℤ} (p : C ⟶ C) (r : ℤ) : Prop :=
  ∃ F : V, Nonempty (KarIso (p.f r) (𝟙 F))

lemma f_idem {C : ChainComplex V ℤ} {p : C ⟶ C} (hp : p ≫ p = p) (r : ℤ) :
    p.f r ≫ p.f r = p.f r := by
  rw [← comp_f, hp]

/-- Off the absorbing degree: `free ⊕ (F, elemIdem_r)` is free (`free ⊕ F` or `free ⊕ 0`). -/
lemma karFree_sumElem_of_karFree [HasBinaryBiproducts V] {X F G : V} {e : X ⟶ X}
    (α : KarIso e (𝟙 G)) (s r : ℤ) (b : BinaryBicone X F) :
    ∃ G' : V, Nonempty (KarIso (b.fst ≫ e ≫ b.inl + b.snd ≫ (elemIdem F s).f r ≫ b.inr) (𝟙 G')) := by
  by_cases hr : r = s ∨ r = s - 1
  · refine ⟨G ⊞ F, ⟨(KarIso.sum α (KarIso.refl (id_comp (𝟙 F))) b
      (BinaryBiproduct.bicone G F)).congr ?_ ?_⟩⟩
    · rw [elemIdem_f, ite_eq_left hr]
    · simp [biprod.total]
  · refine ⟨G, ⟨(KarIso.sumZero α b).congr ?_ rfl⟩⟩
    rw [elemIdem_f, ite_eq_right hr]

/-- At the absorbing degree: `(X, e) ⊕ (F, 1)` is free if `(X, e) ⊕ F ≅ F'`. -/
lemma karFree_sumElem_self [HasBinaryBiproducts V] {X F F' : V} {e : X ⟶ X} (he : e ≫ e = e)
    (h : KarStablyFree e F F') {s m : ℤ} (hms : m = s ∨ m = s - 1) (b : BinaryBicone X F) :
    ∃ G' : V, Nonempty (KarIso (b.fst ≫ e ≫ b.inl + b.snd ≫ (elemIdem F s).f m ≫ b.inr) (𝟙 G')) := by
  obtain ⟨u, v, huv, hvu⟩ := h
  refine ⟨F', ⟨(KarIso.absorb he huv hvu b).congr ?_ rfl⟩⟩
  rw [elemIdem_f, ite_eq_left hms, id_comp]

/-- The elementary piece sits in degrees `(s, s - 1) ⊂ [0, M]` and covers degree `m ∈ [0, M]`. -/
lemma exists_elem_degree {M m : ℤ} (hM : 1 ≤ M) (hm₀ : 0 ≤ m) (hmM : m ≤ M) :
    ∃ s : ℤ, 1 ≤ s ∧ s ≤ M ∧ (m = s ∨ m = s - 1) := by
  by_cases h : m = 0
  · exact ⟨1, le_rfl, hM, Or.inr (by omega)⟩
  · exact ⟨m, by omega, hmM, Or.inl rfl⟩

/-! ### Symmetric complexes with zero structure -/

variable {J : StrictInvolution V} {N : ℤ}

/-- `(C, p, 0)` is Poincaré when `p ≃ 0` (a contractible Kar complex with zero structure). -/
@[simps, implicit_reducible]
def ofNullHomotopic (C : ChainComplex V ℤ) (p : C ⟶ C) (hp : p ≫ p = p)
    (hs : SupportedIn p 0 N) (H : Homotopy p 0) : SymPoincare J N where
  C := C
  p := p
  p_idem := hp
  support := hs
  φ := 0
  φ_kar := by simp
  symm := by simp [IsStrictSymm, transposeHom_zero]
  poincare := ⟨0, by simp, ⟨homotopyCongr H.symm (by simp) rfl⟩,
    ⟨homotopyCongr (dualHomotopy J N H).symm (by simp [dualHom_zero]) rfl⟩⟩

/-- The elementary piece `F → F` in degrees `(s, s - 1)`, `1 ≤ s ≤ N`, with zero structure. -/
abbrev elem (F : V) {s : ℤ} (h₁ : 1 ≤ s) (h₂ : s ≤ N) : SymPoincare J N :=
  ofNullHomotopic (elemComplex F s) (elemIdem F s) (elemIdem_idem F s)
    (elemIdem_support F (by omega) h₂) (elemHomotopy F s)

lemma sum_p_f (P Q : SymPoincare J N) (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r)) (r : ℤ) :
    (P.sum Q b).p.f r = (b r).fst ≫ P.p.f r ≫ (b r).inl + (b r).snd ≫ Q.p.f r ≫ (b r).inr := by
  simp

/-- **Adding a summand with zero structure** does not change the homotopy isometry class: if
`E.φ = 0`, Poincaré duality forces `E.p ≃ 0`, and `P ⊂ P ⊕ E` is a homotopy isometry. -/
theorem isometric_sum_of_φ_eq_zero (P E : SymPoincare J N) (hE : E.φ = 0)
    (b : ∀ r, BinaryBicone (P.C.X r) (E.C.X r)) : P.Isometric (P.sum E b) := by
  obtain ⟨ψ, -, ⟨H⟩, -⟩ := E.poincare
  have H' : Homotopy 0 E.p := homotopyCongr H (by simp [hE]) rfl
  exact ⟨⟨P.p ≫ sumInl b, sumFst b ≫ P.p, by simp, by simp, .ofEq (by simp),
    homotopyCongr ((Homotopy.refl (sumFst b ≫ P.p ≫ sumInl b)).add
      ((H'.compLeft (sumSnd b)).compRight (sumInr b))) (by simp) (by simp),
    .ofEq (by simp [hE])⟩⟩

/-! ### Strict transport along degreewise Kar isomorphisms -/

section Transport

variable {C : ChainComplex V ℤ} (p : C ⟶ C) {X : ℤ → V} {q : ∀ r, X r ⟶ X r}
  (α : ∀ r, KarIso (p.f r) (q r))

/-- The complex `(X_r, α_r⁻¹ d α_{r-1})`. -/
@[simps, implicit_reducible]
def transportComplex : ChainComplex V ℤ where
  X := X
  d i j := (α i).inv ≫ C.d i j ≫ (α j).hom
  shape i j h := by simp [C.shape i j h]
  d_comp_d' i j k _ _ := by
    simp only [assoc, KarIso.hom_inv_assoc]
    rw [← p.comm_assoc, C.d_comp_d_assoc, zero_comp, comp_zero, comp_zero]

/-- `α` as a chain map. -/
@[simps]
def transportHom : C ⟶ transportComplex p α where
  f r := (α r).hom
  comm' i j _ := by
    simp only [transportComplex_d, KarIso.hom_inv_assoc]
    rw [p.comm_assoc, KarIso.e_hom]

/-- `α⁻¹` as a chain map. -/
@[simps]
def transportInv : transportComplex p α ⟶ C where
  f r := (α r).inv
  comm' i j _ := by
    simp only [transportComplex_d, assoc, KarIso.hom_inv]
    rw [← p.comm, KarIso.inv_e_assoc]

@[reassoc (attr := simp)]
lemma transportHom_transportInv : transportHom p α ≫ transportInv p α = p := by
  ext r; simp

@[reassoc (attr := simp)]
lemma p_transportHom : p ≫ transportHom p α = transportHom p α := by
  ext r; simp

@[reassoc (attr := simp)]
lemma transportInv_p : transportInv p α ≫ p = transportInv p α := by
  ext r; simp

/-- The transported idempotent `α⁻¹ α`, which is `q` degreewise. -/
abbrev transportIdem : transportComplex p α ⟶ transportComplex p α :=
  transportInv p α ≫ transportHom p α

lemma transportIdem_f (r : ℤ) : (transportIdem p α).f r = q r := by
  simp

lemma transportIdem_idem : transportIdem p α ≫ transportIdem p α = transportIdem p α := by
  simp

lemma transportIdem_support {lo hi : ℤ} (hs : SupportedIn p lo hi) :
    SupportedIn (transportIdem p α) lo hi := fun r hr ↦ by
  simp [(α r).inv_eq_zero (hs r hr)]

@[reassoc (attr := simp)]
lemma dualHom_transportInv_dualHom_transportHom :
    dualHom J N (transportInv p α) ≫ dualHom J N (transportHom p α) = dualHom J N p := by
  rw [← dualHom_comp, transportHom_transportInv]

@[reassoc (attr := simp)]
lemma dualHom_p_dualHom_transportInv :
    dualHom J N p ≫ dualHom J N (transportInv p α) = dualHom J N (transportInv p α) := by
  rw [← dualHom_comp, transportInv_p]

variable (P : SymPoincare J N) (β : ∀ r, KarIso (P.p.f r) (q r))

/-- **Strict transport** of a Poincaré complex: `(X, q, β φ β^*)`, where
`(C_r, p_r) ≅ (X_r, q_r)` by `β_r`. -/
@[simps, implicit_reducible]
def strictTransport : SymPoincare J N where
  C := transportComplex P.p β
  p := transportIdem P.p β
  p_idem := transportIdem_idem P.p β
  support := transportIdem_support P.p β P.support
  φ := dualHom J N (transportHom P.p β) ≫ P.φ ≫ transportHom P.p β
  φ_kar := by simp
  symm := P.symm.conj _
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    have hψ' : P.p ≫ ψ = ψ := by rw [← hψ]; simp
    refine ⟨transportInv P.p β ≫ ψ ≫ dualHom J N (transportInv P.p β), ?_,
      ⟨homotopyCongr ((H₁.compLeft (transportInv P.p β)).compRight (transportHom P.p β))
        (by simp) (by simp)⟩,
      ⟨homotopyCongr ((H₂.compLeft (dualHom J N (transportHom P.p β))).compRight
        (dualHom J N (transportInv P.p β))) (by simp [reassoc_of% hψ']) (by simp)⟩⟩
    simp only [dualHom_comp, assoc, transportHom_transportInv_assoc, transportInv_p_assoc,
      dualHom_transportInv_dualHom_transportHom_assoc, dualHom_p_dualHom_transportInv]

lemma strictTransport_p_f (r : ℤ) : (strictTransport P β).p.f r = q r :=
  transportIdem_f P.p β r

/-- The strict isometry `P ≃ strictTransport P β`. -/
def strictTransportIsometry : P.HomotopyIsometry (strictTransport P β) :=
  .ofEq (transportHom P.p β) (transportInv P.p β) (by simp) (by simp) (by simp) rfl rfl

end Transport

/-! ### The Wall trick in dimensions `N ≥ 1` -/

section Main

variable [HasBinaryBiproducts V]

/-- Every object of `Kar V` is stably free: `(M, e) ⊕ F ≅ F'` with `F`, `F'` free
(`NegKStablyFree` at one level). -/
def StablyFreeObjects (V : Type u) [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V] :
    Prop :=
  ∀ (M : V) (e : M ⟶ M), e ≫ e = e → ∃ F F' : V, KarStablyFree e F F'

/-- **One step of the Wall trick.**  Adding the elementary piece on `F` in degrees `(s, s - 1)`
(`s = m`, or `s = 1` if `m = 0`), where `(C_m, p_m) ⊕ F ≅ F'`, makes degree `m` free and keeps
every Kar-free degree Kar-free. -/
theorem exists_step (hK : StablyFreeObjects V) (hN : 1 ≤ N) (Q : SymPoincare J N) {m : ℤ}
    (hm₀ : 0 ≤ m) (hmN : m ≤ N) :
    ∃ Q' : SymPoincare J N, Q.Isometric Q' ∧ KarFree Q'.p m ∧
      ∀ r, KarFree Q.p r → KarFree Q'.p r := by
  obtain ⟨F, F', hF⟩ := hK (Q.C.X m) (Q.p.f m) (f_idem Q.p_idem m)
  obtain ⟨s, hs₁, hsN, hms⟩ := exists_elem_degree hN hm₀ hmN
  let E : SymPoincare J N := elem F hs₁ hsN
  let b : ∀ r, BinaryBicone (Q.C.X r) (E.C.X r) := fun r ↦ BinaryBiproduct.bicone _ _
  refine ⟨Q.sum E b, isometric_sum_of_φ_eq_zero Q E rfl b, ?_, ?_⟩
  · simp only [KarFree]
    exact karFree_sumElem_self (f_idem Q.p_idem m) hF hms (b m)
  · rintro r ⟨G, ⟨α⟩⟩
    simp only [KarFree]
    exact karFree_sumElem_of_karFree α s r (b r)

/-- **The Wall trick, Kar form** (`N ≥ 1`): `P` is homotopy isometric to a complex whose chain
objects in degrees `[0, N]` are all Kar-isomorphic to free objects. -/
theorem exists_isometric_karFree (hK : StablyFreeObjects V) (hN : 1 ≤ N) (P : SymPoincare J N) :
    ∃ Q : SymPoincare J N, P.Isometric Q ∧ ∀ r, 0 ≤ r → r ≤ N → KarFree Q.p r := by
  have key : ∀ m : ℕ, (m : ℤ) ≤ N + 1 → ∃ Q : SymPoincare J N, P.Isometric Q ∧
      ∀ r : ℤ, 0 ≤ r → r < m → KarFree Q.p r := by
    intro m
    induction m with
    | zero => exact fun _ ↦ ⟨P, ⟨.refl P⟩, fun r h₀ h₁ ↦ by omega⟩
    | succ m ih =>
      intro hm
      obtain ⟨Q, hPQ, hQ⟩ := ih (by omega)
      obtain ⟨Q', hQQ', hm', hfree⟩ := exists_step hK hN Q (m := m) (by omega) (by omega)
      refine ⟨Q', SymPoincare.isometric_equivalence.trans hPQ hQQ', fun r h₀ h₁ ↦ ?_⟩
      rcases lt_or_eq_of_le (show r ≤ m by omega) with h | rfl
      · exact hfree r (hQ r h₀ h)
      · exact hm'
  obtain ⟨Q, hPQ, hQ⟩ := key (N + 1).toNat (by omega)
  exact ⟨Q, hPQ, fun r h₀ h₁ ↦ hQ r h₀ (by omega)⟩

omit [HasBinaryBiproducts V] in
/-- Kar targets: free objects on `[lo, hi]`, `(C_r, 0)` elsewhere. -/
lemma exists_karIso_targets {C : ChainComplex V ℤ} (p : C ⟶ C) {lo hi : ℤ}
    (hs : SupportedIn p lo hi) (hP : ∀ r, lo ≤ r → r ≤ hi → KarFree p r) (r : ℤ) :
    ∃ (X : V) (q : X ⟶ X), Nonempty (KarIso (p.f r) q) ∧ (lo ≤ r → r ≤ hi → q = 𝟙 X) := by
  by_cases hr : lo ≤ r ∧ r ≤ hi
  · obtain ⟨F, hF⟩ := hP r hr.1 hr.2
    exact ⟨F, 𝟙 F, hF, fun _ _ ↦ rfl⟩
  · exact ⟨C.X r, 0, ⟨(KarIso.zero (X := C.X r) (Y := C.X r)).congr
      (hs r (by omega)).symm rfl⟩, fun h₀ h₁ ↦ absurd ⟨h₀, h₁⟩ hr⟩

omit [HasBinaryBiproducts V] in
/-- A complex that is Kar-free in every degree of `[0, N]` is strictly isometric to a free one
(idempotent `1` on `[0, N]`). -/
theorem exists_isometric_free_of_karFree (P : SymPoincare J N)
    (hP : ∀ r, 0 ≤ r → r ≤ N → KarFree P.p r) :
    ∃ Q : SymPoincare J N, P.Isometric Q ∧ ∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _ := by
  choose X q hα hq using exists_karIso_targets P.p P.support hP
  exact ⟨strictTransport P (fun r ↦ (hα r).some), ⟨strictTransportIsometry P _⟩,
    fun r h₀ h₁ ↦ by rw [strictTransport_p_f]; exact hq r h₀ h₁⟩

/-- **The symmetric Wall trick** (`N ≥ 1`): if every object of `Kar V` is stably free, every
`N`-dimensional Poincaré complex is homotopy isometric to a free one. -/
theorem exists_isometric_free (hK : StablyFreeObjects V) (hN : 1 ≤ N) (P : SymPoincare J N) :
    ∃ Q : SymPoincare J N, P.Isometric Q ∧ ∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _ := by
  obtain ⟨Q, hPQ, hQ⟩ := exists_isometric_karFree hK hN P
  obtain ⟨Q', hQQ', hQ'⟩ := exists_isometric_free_of_karFree Q hQ
  exact ⟨Q', SymPoincare.isometric_equivalence.trans hPQ hQQ', hQ'⟩

end Main

/-! ### Dimension `0`: the boundary trick -/

section DimZero

variable [HasBinaryBiproducts V]

/-- `F` in every degree, with zero differential. -/
@[simps, implicit_reducible]
def constComplex (F : V) : ChainComplex V ℤ where
  X _ := F
  d _ _ := 0

/-- The chain idempotent `1` in degree `s` only. -/
@[simps]
def singleIdem (F : V) (s : ℤ) : constComplex F ⟶ constComplex F where
  f i := if i = s then 𝟙 F else 0

variable (J) in
/-- The `1`-dimensional symmetric complex `(F[1], 0)` (not Poincaré). -/
@[simps, implicit_reducible]
def shiftedZero (F : V) : SymComplex J (0 + 1) where
  C := constComplex F
  p := singleIdem F 1
  p_idem := by
    ext i
    simp only [comp_f, singleIdem_f]
    split_ifs <;> simp
  φ := 0
  φ_kar := by simp
  symm := by simp [IsStrictSymm, transposeHom_zero]

omit [HasBinaryBiproducts V] in
lemma shiftedZero_support (F : V) : SupportedIn (shiftedZero J F).p 1 (0 + 1) := fun r hr ↦ by
  simp only [shiftedZero_p, singleIdem_f]
  rw [ite_eq_right (by omega)]

variable (J) in
/-- `∂(F[1], 0)`: a `0`-dimensional Poincaré complex on `F ⊕ F` (hyperbolic), null-cobordant by
`SymComplex.nullCobordant_boundary`. -/
abbrev hypBoundary (F : V) : SymPoincare J 0 :=
  (shiftedZero J F).boundary (shiftedZero_support F)

lemma hypBoundary_p_f_zero (F : V) : (hypBoundary J F).p.f 0 = 𝟙 _ := by
  simp only [SymComplex.boundary_p, desuspMap_f]
  rw [coneMap_f _ (0 + 1) 0 (by simp), dualHom_f, shiftedZero_p, singleIdem_f, singleIdem_f,
    ite_eq_left (by norm_num), ite_eq_left (by norm_num)]
  erw [J.star_id, id_comp, id_comp]
  exact (cone.id_X _ (0 + 1) 0 _).symm

variable (J) in
/-- `∂C_0 = C^1 ⊕ C_1 = F ⊕ F`: the summands `fstX`, `sndX` of `Cone(0)_1`. -/
@[simps]
def hypBicone (F : V) : BinaryBicone F F where
  pt := (hypBoundary J F).C.X 0
  fst := homotopyCofiber.fstX (shiftedZero J F).φ (0 + 1) 0 (by simp)
  snd := homotopyCofiber.sndX (shiftedZero J F).φ (0 + 1)
  inl := homotopyCofiber.inlX (shiftedZero J F).φ 0 (0 + 1) (by simp)
  inr := homotopyCofiber.inrX (shiftedZero J F).φ (0 + 1)
  inl_fst := homotopyCofiber.inlX_fstX _ _ _ _
  inl_snd := homotopyCofiber.inlX_sndX _ _ _ _
  inr_fst := homotopyCofiber.inrX_fstX _ _ _ _
  inr_snd := homotopyCofiber.inrX_sndX _ _

lemma hypBicone_total (F : V) :
    (hypBicone J F).fst ≫ (hypBicone J F).inl + (hypBicone J F).snd ≫ (hypBicone J F).inr =
      𝟙 _ :=
  (cone.id_X _ (0 + 1) 0 _).symm

/-- **Dimension `0`.**  If `(C_0, p_0) ⊕ F ≅ F'`, then `P ⊕ ∂(F[1], 0)` is Kar-free in
degree `0`: `(C_0, p_0) ⊕ (F ⊕ F) ≅ F' ⊕ F`. -/
theorem exists_karFree_sum_hypBoundary (hK : StablyFreeObjects V) (P : SymPoincare J 0) :
    ∃ (F : V) (b : ∀ r, BinaryBicone (P.C.X r) ((hypBoundary J F).C.X r)),
      KarFree (P.sum (hypBoundary J F) b).p 0 := by
  obtain ⟨F, F', u, v, huv, hvu⟩ := hK (P.C.X 0) (P.p.f 0) (f_idem P.p_idem 0)
  let b : ∀ r, BinaryBicone (P.C.X r) ((hypBoundary J F).C.X r) :=
    fun r ↦ BinaryBiproduct.bicone _ _
  refine ⟨F, b, F' ⊞ F, ⟨(KarIso.absorbSum (f_idem P.p_idem 0) huv hvu (hypBicone J F)
    (hypBicone_total F) (b 0)).congr ?_ rfl⟩⟩
  rw [sum_p_f, hypBoundary_p_f_zero]
  erw [id_comp]; rfl

end DimZero

/-! ### Classes in `Lconc` -/

/-- **Dimension `0`**: `[P] = [P ⊕ ∂(F[1], 0)]` is the class of a free complex.  (`P` itself
need not be isometric to a free complex: `(C_0, p_0)` is only stably free.) -/
theorem exists_cls_free_dim_zero {A : InvCat} (hK : StablyFreeObjects A)
    (P : SymPoincare A.inv 0) :
    ∃ Q : SymPoincare A.inv 0, Q.p.f 0 = 𝟙 _ ∧ Lconc.cls Q = Lconc.cls P := by
  obtain ⟨F, b, hb⟩ := exists_karFree_sum_hypBoundary hK P
  obtain ⟨Q, hQ, hQf⟩ := exists_isometric_free_of_karFree (P.sum _ b) fun r h₀ h₁ ↦ by
    obtain rfl : r = 0 := by omega
    exact hb
  refine ⟨Q, hQf 0 le_rfl le_rfl, ?_⟩
  rw [← Lconc.cls_eq_of_isometric hQ, Lconc.cls_sum,
    Lconc.cls_eq_zero (SymComplex.nullCobordant_boundary _ _), add_zero]

/-- **The symmetric Wall trick, all dimensions**: if every object of `Kar A` is stably free,
every class of `Lconc A N` is represented by a free complex. -/
theorem exists_cls_free {A : InvCat} (hK : StablyFreeObjects A) {N : ℤ}
    (P : SymPoincare A.inv N) :
    ∃ Q : SymPoincare A.inv N, (∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _) ∧
      Lconc.cls Q = Lconc.cls P := by
  rcases lt_trichotomy N 0 with hN | rfl | hN
  · exact ⟨P, fun r h₀ h₁ ↦ absurd (h₀.trans h₁) (by omega), rfl⟩
  · obtain ⟨Q, hQ, hcls⟩ := exists_cls_free_dim_zero hK P
    exact ⟨Q, fun r h₀ h₁ ↦ by obtain rfl : r = 0 := by omega
                               exact hQ, hcls⟩
  · obtain ⟨Q, hPQ, hQ⟩ := exists_isometric_free hK (by omega) P
    exact ⟨Q, hQ, (Lconc.cls_eq_of_isometric hPQ).symm⟩

/-! ### Kar complexes and pairs: the relative Wall trick -/

section Pairs

/-- The idempotent `p ⊕ e` of `D ⊕ E`, `E` the elementary piece on `F` in degrees `(s, s - 1)`. -/
abbrev sumElemIdem {D : ChainComplex V ℤ} (pD : D ⟶ D) (F : V) (s : ℤ)
    (b : ∀ r, BinaryBicone (D.X r) ((elemComplex F s).X r)) : sumComplex b ⟶ sumComplex b :=
  sumFst b ≫ pD ≫ sumInl b + sumSnd b ≫ elemIdem F s ≫ sumInr b

section SumElem

variable {D : ChainComplex V ℤ} {pD : D ⟶ D} (hpD : pD ≫ pD = pD) (F : V) (s : ℤ)
  (b : ∀ r, BinaryBicone (D.X r) ((elemComplex F s).X r))
include hpD

lemma sumElemIdem_idem :
    sumElemIdem pD F s b ≫ sumElemIdem pD F s b = sumElemIdem pD F s b := by
  simp [add_comp, comp_add, reassoc_of% hpD, reassoc_of% (elemIdem_idem F s)]

omit hpD in
lemma sumElemIdem_f (r : ℤ) : (sumElemIdem pD F s b).f r =
    (b r).fst ≫ pD.f r ≫ (b r).inl + (b r).snd ≫ (elemIdem F s).f r ≫ (b r).inr := by
  simp

omit hpD in
lemma sumElemIdem_support {M : ℤ} (hs : SupportedIn pD 0 M) (h₁ : 1 ≤ s) (h₂ : s ≤ M) :
    SupportedIn (sumElemIdem pD F s b) 0 M := fun r hr ↦ by
  rw [sumElemIdem_f, hs r hr, elemIdem_support F (by omega) h₂ r hr]
  simp

/-- `(D, p) ≃ (D ⊕ E, p ⊕ e)` in `Kar`: the elementary piece is contractible. -/
def karHtpyEquivSumElem : KarHtpyEquiv pD (sumElemIdem pD F s b) where
  f := pD ≫ sumInl b
  g := sumFst b ≫ pD
  pf := by rw [reassoc_of% hpD]
  fp := by simp [comp_add, reassoc_of% hpD]
  pg := by simp [add_comp, hpD]
  gp := by rw [assoc, hpD]
  fg := .ofEq (by simp [hpD])
  gf := homotopyCongr ((Homotopy.refl (sumFst b ≫ pD ≫ sumInl b)).add
      (((elemHomotopy F s).symm.compLeft (sumSnd b)).compRight (sumInr b)))
    (by simp [reassoc_of% hpD]) (by simp)

end SumElem

section KarTransport

variable {C : ChainComplex V ℤ} (p : C ⟶ C) {X : ℤ → V} {q : ∀ r, X r ⟶ X r}
  (α : ∀ r, KarIso (p.f r) (q r))

/-- The strict transport as a Kar homotopy equivalence `(C, p) ≃ (X, q)`. -/
@[simps]
def transportKarHtpyEquiv : KarHtpyEquiv p (transportIdem p α) where
  f := transportHom p α
  g := transportInv p α
  pf := p_transportHom p α
  fp := by simp
  pg := by simp
  gp := transportInv_p p α
  fg := .ofEq (transportHom_transportInv p α)
  gf := Homotopy.refl _

end KarTransport

variable [HasBinaryBiproducts V] {D : ChainComplex V ℤ} {pD : D ⟶ D}

/-- **One step for a Kar complex** (no structure): add an elementary piece absorbing degree `m`. -/
theorem exists_karStep (hK : StablyFreeObjects V) {M : ℤ} (hM : 1 ≤ M) (hpD : pD ≫ pD = pD)
    (hs : SupportedIn pD 0 M) {m : ℤ} (hm₀ : 0 ≤ m) (hmM : m ≤ M) :
    ∃ (D' : ChainComplex V ℤ) (pD' : D' ⟶ D'), pD' ≫ pD' = pD' ∧ SupportedIn pD' 0 M ∧
      Nonempty (KarHtpyEquiv pD pD') ∧ KarFree pD' m ∧ ∀ r, KarFree pD r → KarFree pD' r := by
  obtain ⟨F, F', hF⟩ := hK (D.X m) (pD.f m) (f_idem hpD m)
  obtain ⟨s, hs₁, hsM, hms⟩ := exists_elem_degree hM hm₀ hmM
  let b : ∀ r, BinaryBicone (D.X r) ((elemComplex F s).X r) := fun r ↦ BinaryBiproduct.bicone _ _
  refine ⟨_, sumElemIdem pD F s b, sumElemIdem_idem hpD F s b,
    sumElemIdem_support F s b hs hs₁ hsM, ⟨karHtpyEquivSumElem hpD F s b⟩, ?_, ?_⟩
  · simp only [KarFree, sumElemIdem_f]
    exact karFree_sumElem_self (f_idem hpD m) hF hms (b m)
  · rintro r ⟨G, ⟨α⟩⟩
    simp only [KarFree, sumElemIdem_f]
    exact karFree_sumElem_of_karFree α s r (b r)

/-- **The Wall trick for Kar complexes** (`M ≥ 1`): a Kar complex supported in `[0, M]` is Kar
homotopy equivalent to one, supported in `[0, M]`, with every degree Kar-free. -/
theorem exists_karHtpyEquiv_karFree (hK : StablyFreeObjects V) {M : ℤ} (hM : 1 ≤ M)
    (hpD : pD ≫ pD = pD) (hs : SupportedIn pD 0 M) :
    ∃ (D' : ChainComplex V ℤ) (pD' : D' ⟶ D'), pD' ≫ pD' = pD' ∧ SupportedIn pD' 0 M ∧
      Nonempty (KarHtpyEquiv pD pD') ∧ ∀ r, 0 ≤ r → r ≤ M → KarFree pD' r := by
  have key : ∀ m : ℕ, (m : ℤ) ≤ M + 1 → ∃ (D' : ChainComplex V ℤ) (pD' : D' ⟶ D'),
      pD' ≫ pD' = pD' ∧ SupportedIn pD' 0 M ∧ Nonempty (KarHtpyEquiv pD pD') ∧
        ∀ r : ℤ, 0 ≤ r → r < m → KarFree pD' r := by
    intro m
    induction m with
    | zero => exact fun _ ↦ ⟨D, pD, hpD, hs, ⟨.refl hpD⟩, fun r h₀ h₁ ↦ by omega⟩
    | succ m ih =>
      intro hm
      obtain ⟨D₁, p₁, hp₁, hs₁, ⟨e₁⟩, hfree₁⟩ := ih (by omega)
      obtain ⟨D₂, p₂, hp₂, hs₂, ⟨e₂⟩, hm₂, hfree₂⟩ :=
        exists_karStep hK hM hp₁ hs₁ (m := m) (by omega) (by omega)
      refine ⟨D₂, p₂, hp₂, hs₂, ⟨e₁.trans e₂⟩, fun r h₀ h₁ ↦ ?_⟩
      rcases lt_or_eq_of_le (show r ≤ m by omega) with h | rfl
      · exact hfree₂ r (hfree₁ r h₀ h)
      · exact hm₂
  obtain ⟨D', pD', hpD', hs', e, hfree⟩ := key (M + 1).toNat (by omega)
  exact ⟨D', pD', hpD', hs', e, fun r h₀ h₁ ↦ hfree r h₀ (by omega)⟩

/-- **The Wall trick for Kar complexes, free form** (`M ≥ 1`): a Kar complex supported in
`[0, M]` is Kar homotopy equivalent to a free one (idempotent `1` on `[0, M]`). -/
theorem exists_karHtpyEquiv_free (hK : StablyFreeObjects V) {M : ℤ} (hM : 1 ≤ M)
    (hpD : pD ≫ pD = pD) (hs : SupportedIn pD 0 M) :
    ∃ (D' : ChainComplex V ℤ) (pD' : D' ⟶ D'), pD' ≫ pD' = pD' ∧ SupportedIn pD' 0 M ∧
      Nonempty (KarHtpyEquiv pD pD') ∧ ∀ r, 0 ≤ r → r ≤ M → pD'.f r = 𝟙 _ := by
  obtain ⟨D', pD', -, hs', ⟨e⟩, hfree⟩ := exists_karHtpyEquiv_karFree hK hM hpD hs
  choose X q hα hq using exists_karIso_targets pD' hs' hfree
  let α : ∀ r, KarIso (pD'.f r) (q r) := fun r ↦ (hα r).some
  exact ⟨_, transportIdem pD' α, transportIdem_idem pD' α, transportIdem_support pD' α hs',
    ⟨e.trans (transportKarHtpyEquiv pD' α)⟩,
    fun r h₀ h₁ ↦ by rw [transportIdem_f]; exact hq r h₀ h₁⟩

variable [HasFiniteBiproducts V]

/-- **The relative Wall trick** (`N ≥ 0`): every `(N+1)`-dimensional Poincaré pair can be
replaced by one with the **same boundary** and a free interior (idempotent `1` on `[0, N+1]`),
by `SymPair.transportD` along `exists_karHtpyEquiv_free`. -/
theorem exists_free_pair (hK : StablyFreeObjects V) (hN : 0 ≤ N) (X : SymPair J N) :
    ∃ X' : SymPair J N, X'.bd = X.bd ∧ ∀ r, 0 ≤ r → r ≤ N + 1 → X'.pD.f r = 𝟙 _ := by
  obtain ⟨D', pD', hpD', hs', ⟨e⟩, hfree⟩ :=
    exists_karHtpyEquiv_free hK (M := N + 1) (by omega) X.pD_idem X.support
  exact ⟨X.transportD e hpD' hs', rfl, hfree⟩

/-- A null-cobordant `P` (`N ≥ 0`) bounds a pair with free interior. -/
theorem exists_free_nullCobordism (hK : StablyFreeObjects V) (hN : 0 ≤ N)
    {P : SymPoincare J N} (hP : NullCobordant P) :
    ∃ X : SymPair J N, X.bd = P ∧ ∀ r, 0 ≤ r → r ≤ N + 1 → X.pD.f r = 𝟙 _ := by
  obtain ⟨X, rfl⟩ := hP
  exact exists_free_pair hK hN X

end Pairs

end Wall

/-! ### Under `NegK` -/

namespace NegKStablyFree

variable {B : InvCat} (hK : NegKStablyFree B) {k : ℕ} (hk : 1 ≤ k)
include hK hk

lemma stablyFreeObjects : Wall.StablyFreeObjects (B.czIter k) :=
  hK k hk

/-- **Symmetric Wall trick** (lower-L module 21, `N ≥ 1`): every `N`-dimensional Poincaré complex
over `Kar (C_ℤ^{∘k} B)`, `k ≥ 1`, is homotopy isometric to a free one. -/
theorem exists_isometric_free {N : ℤ} (hN : 1 ≤ N) (P : SymPoincare (B.czIter k).inv N) :
    ∃ Q : SymPoincare (B.czIter k).inv N, P.Isometric Q ∧ ∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _ :=
  Wall.exists_isometric_free (hK.stablyFreeObjects hk) hN P

/-- **Symmetric Wall trick** (lower-L module 21): every Poincaré complex over
`Kar (C_ℤ^{∘k} B)`, `k ≥ 1`, has the same `Lconc` class as a free one. -/
theorem exists_cls_free {N : ℤ} (P : SymPoincare (B.czIter k).inv N) :
    ∃ Q : SymPoincare (B.czIter k).inv N, (∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _) ∧
      Lconc.cls Q = Lconc.cls P :=
  Wall.exists_cls_free (hK.stablyFreeObjects hk) P

/-- Every element of `Lconc (C_ℤ^{∘k} B) N`, `k ≥ 1`, is the class of a free complex. -/
theorem exists_free_of_lconc {N : ℤ} (x : Lconc (B.czIter k) N) :
    ∃ Q : SymPoincare (B.czIter k).inv N, (∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _) ∧
      Lconc.cls Q = x := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  exact hK.exists_cls_free hk P

/-- **Relative symmetric Wall trick** (`N ≥ 0`): every `(N+1)`-dimensional Poincaré pair over
`Kar (C_ℤ^{∘k} B)`, `k ≥ 1`, can be replaced by one with the same boundary and free interior. -/
theorem exists_free_pair {N : ℤ} (hN : 0 ≤ N) (X : SymPair (B.czIter k).inv N) :
    ∃ X' : SymPair (B.czIter k).inv N, X'.bd = X.bd ∧
      ∀ r, 0 ≤ r → r ≤ N + 1 → X'.pD.f r = 𝟙 _ :=
  Wall.exists_free_pair (hK.stablyFreeObjects hk) hN X

/-- A null-cobordant complex over `Kar (C_ℤ^{∘k} B)`, `k ≥ 1`, bounds a pair with free
interior. -/
theorem exists_free_nullCobordism {N : ℤ} (hN : 0 ≤ N) {P : SymPoincare (B.czIter k).inv N}
    (hP : NullCobordant P) :
    ∃ X : SymPair (B.czIter k).inv N, X.bd = P ∧ ∀ r, 0 ≤ r → r ≤ N + 1 → X.pD.f r = 𝟙 _ :=
  Wall.exists_free_nullCobordism (hK.stablyFreeObjects hk) hN hP

end NegKStablyFree

namespace NegK

variable {B : InvCat} (hK : NegK B) {k : ℕ} (hk : 1 ≤ k)
include hK hk

/-- **Symmetric Wall trick under `NegK`** (`N ≥ 1`): homotopy isometric to a free complex. -/
theorem exists_isometric_free {N : ℤ} (hN : 1 ≤ N) (P : SymPoincare (B.czIter k).inv N) :
    ∃ Q : SymPoincare (B.czIter k).inv N, P.Isometric Q ∧ ∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _ :=
  hK.stablyFree.exists_isometric_free hk hN P

/-- **Symmetric Wall trick under `NegK`**: same `Lconc` class as a free complex. -/
theorem exists_cls_free {N : ℤ} (P : SymPoincare (B.czIter k).inv N) :
    ∃ Q : SymPoincare (B.czIter k).inv N, (∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _) ∧
      Lconc.cls Q = Lconc.cls P :=
  hK.stablyFree.exists_cls_free hk P

/-- Under `NegK`, every element of `Lconc (C_ℤ^{∘k} B) N`, `k ≥ 1`, is the class of a free
complex. -/
theorem exists_free_of_lconc {N : ℤ} (x : Lconc (B.czIter k) N) :
    ∃ Q : SymPoincare (B.czIter k).inv N, (∀ r, 0 ≤ r → r ≤ N → Q.p.f r = 𝟙 _) ∧
      Lconc.cls Q = x :=
  hK.stablyFree.exists_free_of_lconc hk x

/-- **Relative symmetric Wall trick under `NegK`** (`N ≥ 0`): same boundary, free interior. -/
theorem exists_free_pair {N : ℤ} (hN : 0 ≤ N) (X : SymPair (B.czIter k).inv N) :
    ∃ X' : SymPair (B.czIter k).inv N, X'.bd = X.bd ∧
      ∀ r, 0 ≤ r → r ≤ N + 1 → X'.pD.f r = 𝟙 _ :=
  hK.stablyFree.exists_free_pair hk hN X

/-- Under `NegK`, a null-cobordant complex bounds a pair with free interior. -/
theorem exists_free_nullCobordism {N : ℤ} (hN : 0 ≤ N) {P : SymPoincare (B.czIter k).inv N}
    (hP : NullCobordant P) :
    ∃ X : SymPair (B.czIter k).inv N, X.bd = P ∧ ∀ r, 0 ≤ r → r ≤ N + 1 → X.pD.f r = 𝟙 _ :=
  hK.stablyFree.exists_free_nullCobordism hk hN hP

end NegK

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.NegK.KarSwindle
section _Consolidated_002

@[expose] public section

/-!
# Swindle absorption of diagonal Kar objects (NegK, module 6)

`blueprint/negK-proof.md` §1 "Lemma D" and §5 row 6.

* `KarStablyFree.ofKarIso`, `KarStablyFree.karIso`: `KarStablyFree e F F'` is a Kar isomorphism
  `(M ⊞ F, e ⊞ 1) ≅ (F', 1)`; `KarStablyFree.of_karIso` transports it along Kar isomorphisms
  `(M, e) ≅ (N, e')` (`Wall.KarIso`).
* `KarStablyFree.map`: additive functors preserve `KarStablyFree`.
* `karAbsorbs_of_swindle` (pure category theory): if `N = M ⊕ N` (inclusions `i₀`, `i₁` with
  dual projections) compatibly with idempotents `e` on `M` and `E` on `N`, then
  `(M, e) ⊕ N ≅ N`.  The proof adds the complement `(N, 1 - E)`:
  `(M, e) ⊕ N = (M, e) ⊕ (N, E) ⊕ (N, 1 - E) ≅ (N, E) ⊕ (N, 1 - E) = N`, so the absorbing object
  `N` is free.
* `InvCat.Swindle.karAbsorbs`: for any Eilenberg swindle `s` on `A` and any idempotent `e` on
  `M`, `KarAbsorbs e (Σ M)` with `Σ = s.sum`.
* `karAbsorbs_of_splitting`: absorption is additive along a splitting `Q = E ⊕ U` commuting
  with the idempotent.
* **Lemma D** `CZ.karAbsorbs_diag`: for every `InvCat` `B` and every diagonal idempotent
  `diag d` (`d v` idempotent) on `Q : C_ℤ(B)`, i.e. every object of `C_ℤ(Kar B)` viewed in
  `Kar C_ℤ(B)`, there is a free `F` with `(Q, diag d) ⊕ F ≅ F`.  Cut `Q` at `0` (`CZ.cut`), absorb
  the halves by the half-line swindles `CZ.posSwindle`, `CZ.negSwindle`, push forward along the
  inclusions `C_{ℤ≷}(B) ⊂ C_ℤ(B)`, and take `F = Σ₊ Q₊ ⊞ Σ₋ Q₋`.
* `CZ.karAbsorbs_of_karIso_diag`: the same for every idempotent Kar-isomorphic to a diagonal
  one (the form in which Theorem A, `KarDiagStatement`, delivers it; `CZ.karIsoOfFactor` builds
  the Kar isomorphism from `α ≫ β = p`, `β ≫ α = diag d` alone).  `CZ.KarDiagonalizable B`
  (every idempotent on `C_ℤ(B)` is Kar-isomorphic to a diagonal one) implies level `1` of
  `NegK B` (`CZ.karAbsorbs_of_karDiagonalizable`; `negKOne_of_karDiagonalizable` in
  `LevelOne.lean`).
* `karAbsorbs_of_karStablyFree`, `CZ.exists_karAbsorbs_of_karStablyFree`: in `C_ℤ(B)` every
  stably free Kar object (`(M, e) ⊕ F ≅ F'`) is absorbed by a free object, because free objects
  are (Lemma D with `d = 1`).  This gives `NegK B ↔ NegKStablyFree B` (`LevelOne.lean`).

Everything here holds for an arbitrary `InvCat` `B`; nothing about `finSuppFreeQG` is used.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.Compression

noncomputable section

universe v u v' u'

/-! ### Kar isomorphisms and `KarStablyFree` -/

section General

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]

/-- A Kar isomorphism `(M ⊞ F, e ⊞ 1) ≅ (F', 1)` is a witness of `KarStablyFree e F F'`. -/
lemma KarStablyFree.ofKarIso {M F F' : V} {e : M ⟶ M}
    (γ : Wall.KarIso (biprod.map e (𝟙 F)) (𝟙 F')) : KarStablyFree e F F' :=
  ⟨γ.hom, γ.inv, γ.hom_inv, γ.inv_hom⟩

/-- The Kar isomorphism `(M ⊞ F, e ⊞ 1) ≅ (F', 1)` of a witness of `KarStablyFree e F F'`. -/
lemma KarStablyFree.karIso {M F F' : V} {e : M ⟶ M} (h : KarStablyFree e F F') :
    Nonempty (Wall.KarIso (biprod.map e (𝟙 F)) (𝟙 F')) :=
  let ⟨_, _, huv, hvu⟩ := h
  ⟨Wall.KarIso.ofStablyFree huv hvu⟩

/-- `KarStablyFree` is invariant under Kar isomorphisms `(M, e) ≅ (N, e')`. -/
lemma KarStablyFree.of_karIso {M N F F' : V} {e : M ⟶ M} {e' : N ⟶ N} (α : Wall.KarIso e e')
    (h : KarStablyFree e' F F') : KarStablyFree e F F' := by
  obtain ⟨γ⟩ := h.karIso
  exact .ofKarIso <| ((Wall.KarIso.sum α (Wall.KarIso.refl (id_comp (𝟙 F)))
    (BinaryBiproduct.bicone M F) (BinaryBiproduct.bicone N F)).congr
      (by simp [biprod.map_eq]) (by simp [biprod.map_eq])).trans γ

/-- `KarAbsorbs` is invariant under Kar isomorphisms `(M, e) ≅ (N, e')`. -/
lemma KarAbsorbs.of_karIso {M N F : V} {e : M ⟶ M} {e' : N ⟶ N} (α : Wall.KarIso e e')
    (h : KarAbsorbs e' F) : KarAbsorbs e F :=
  KarStablyFree.of_karIso α h

/-- Additive functors preserve `KarStablyFree`. -/
lemma KarStablyFree.map {W : Type u'} [Category.{v'} W] [Preadditive W] [HasBinaryBiproducts W]
    (Φ : V ⥤ W) [Φ.Additive] {M F F' : V} {e : M ⟶ M} (h : KarStablyFree e F F') :
    KarStablyFree (Φ.map e) (Φ.obj F) (Φ.obj F') := by
  obtain ⟨u, v, huv, hvu⟩ := h
  refine ⟨biprod.desc (Φ.map biprod.inl) (Φ.map biprod.inr) ≫ Φ.map u,
    Φ.map v ≫ biprod.lift (Φ.map biprod.fst) (Φ.map biprod.snd), ?_, ?_⟩
  · have h' : Φ.map u ≫ Φ.map v = Φ.map (biprod.map e (𝟙 F)) := by rw [← Φ.map_comp, huv]
    apply biprod.hom_ext' <;> apply biprod.hom_ext <;>
      simp only [assoc, biprod.inl_desc_assoc, biprod.inr_desc_assoc, reassoc_of% h',
        biprod.lift_fst, biprod.lift_snd, ← Φ.map_comp] <;> simp
  · have h' : Φ.map biprod.fst ≫ Φ.map biprod.inl + Φ.map biprod.snd ≫ Φ.map biprod.inr =
        𝟙 (Φ.obj (M ⊞ F)) := by
      rw [← Φ.map_comp, ← Φ.map_comp, ← Φ.map_add, biprod.total, Φ.map_id]
    simp only [assoc, biprod.lift_desc_assoc, reassoc_of% h']
    rw [← Φ.map_comp, hvu, Φ.map_id]

/-- Additive functors preserve `KarAbsorbs`. -/
lemma KarAbsorbs.map {W : Type u'} [Category.{v'} W] [Preadditive W] [HasBinaryBiproducts W]
    (Φ : V ⥤ W) [Φ.Additive] {M F : V} {e : M ⟶ M} (h : KarAbsorbs e F) :
    KarAbsorbs (Φ.map e) (Φ.obj F) :=
  KarStablyFree.map Φ h

end General

/-! ### The abstract swindle -/

section Swindle

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]

/-- **Abstract swindle.**  Let `N = M ⊕ N` be a biproduct decomposition (inclusions `i₀ : M → N`,
`i₁ : N → N`, projections `p₀`, `p₁`), compatible with idempotents `e` on `M` and `E` on `N`
(`i₀ E = e i₀`, `i₁ E = E i₁`, i.e. `(N, E) ≅ (M, e) ⊕ (N, E)`).  Then `(M, e) ⊕ N ≅ N`:
`(M, e) ⊕ N = (M, e) ⊕ (N, E) ⊕ (N, 1 - E) ≅ (N, E) ⊕ (N, 1 - E) = N`. -/
theorem karAbsorbs_of_swindle {M N : V} {e : M ⟶ M} {E : N ⟶ N} (he : e ≫ e = e)
    (hE : E ≫ E = E) (i₀ : M ⟶ N) (p₀ : N ⟶ M) (i₁ p₁ : N ⟶ N) (h₀₀ : i₀ ≫ p₀ = 𝟙 M)
    (h₁₁ : i₁ ≫ p₁ = 𝟙 N) (h₀₁ : i₀ ≫ p₁ = 0) (h₁₀ : i₁ ≫ p₀ = 0)
    (htot : p₀ ≫ i₀ + p₁ ≫ i₁ = 𝟙 N) (hi₀ : i₀ ≫ E = e ≫ i₀) (hi₁ : i₁ ≫ E = E ≫ i₁) :
    KarAbsorbs e N := by
  -- the projections commute with the idempotents
  have hp₀ : p₀ ≫ e = E ≫ p₀ := by
    have : E ≫ p₀ = (p₀ ≫ i₀ + p₁ ≫ i₁) ≫ E ≫ p₀ := by rw [htot, id_comp]
    rw [this, add_comp, assoc, assoc, reassoc_of% hi₀, reassoc_of% hi₁, h₀₀, h₁₀, comp_id,
      comp_zero, comp_zero, add_zero]
  have hp₁ : p₁ ≫ E = E ≫ p₁ := by
    have : E ≫ p₁ = (p₀ ≫ i₀ + p₁ ≫ i₁) ≫ E ≫ p₁ := by rw [htot, id_comp]
    rw [this, add_comp, assoc, assoc, reassoc_of% hi₀, reassoc_of% hi₁, h₀₁, h₁₁, comp_id,
      comp_zero, comp_zero, zero_add]
  have he' {Z : V} (g : M ⟶ Z) : e ≫ e ≫ g = e ≫ g := by rw [← assoc, he]
  have hE' {Z : V} (g : N ⟶ Z) : E ≫ E ≫ g = E ≫ g := by rw [← assoc, hE]
  have hi₀' {Z : V} (g : N ⟶ Z) : i₀ ≫ E ≫ g = e ≫ i₀ ≫ g := by rw [← assoc, hi₀, assoc]
  have hi₁' {Z : V} (g : N ⟶ Z) : i₁ ≫ E ≫ g = E ≫ i₁ ≫ g := by rw [← assoc, hi₁, assoc]
  have hp₀' {Z : V} (g : M ⟶ Z) : p₀ ≫ e ≫ g = E ≫ p₀ ≫ g := by rw [← assoc, hp₀, assoc]
  have hp₁' {Z : V} (g : N ⟶ Z) : p₁ ≫ E ≫ g = E ≫ p₁ ≫ g := by rw [← assoc, hp₁, assoc]
  have htot' : E ≫ p₁ ≫ i₁ = E - E ≫ p₀ ≫ i₀ := by
    rw [eq_sub_iff_add_eq, ← comp_add, add_comm, htot, comp_id]
  refine ⟨biprod.desc (e ≫ i₀) (E ≫ i₁ + (𝟙 N - E)),
    biprod.lift (E ≫ p₀) (E ≫ p₁ + (𝟙 N - E)), ?_, ?_⟩
  · ext <;> simp [hi₀, hi₀', hi₁, hi₁', he, he', hE, hE', h₀₀, h₁₁, h₀₁, h₁₀, comp_sub, sub_comp]
  · simp only [biprod.lift_desc, add_comp, comp_add, sub_comp, comp_sub, assoc, id_comp,
      comp_id, hp₀', hE', hp₁, hp₁', hE, htot']
    abel

end Swindle

/-! ### Swindles absorb every Kar object -/

namespace InvCat.Swindle

variable {A : InvCat}

/-- **Swindle absorption** (`blueprint/negK-proof.md` §1, Lemma D, generic step): for an
Eilenberg swindle `s` on `A` (`Σ ≅ 𝟙 ⊕ Σ ≫ S`, `Σ ≫ S ≅ Σ`), every Kar object `(M, e)` is absorbed
by the free object `Σ M`: `(M, e) ⊕ Σ M ≅ Σ M`. -/
theorem karAbsorbs (s : A.Swindle) {M : A} {e : M ⟶ M} (he : e ≫ e = e) :
    KarAbsorbs e (s.sum.F.obj M) := by
  let φ₀ : InvCat.UnitaryIso (s.summand false) (𝟙 A) := s.summandIsoId
  let φ₁ : InvCat.UnitaryIso (s.summand true) s.sum := s.summandIsoShift.trans s.sumShiftIso
  let ι₀ := (s.isFinSum.inc false).app M
  let ι₁ := (s.isFinSum.inc true).app M
  let i₀ : M ⟶ s.sum.F.obj M := φ₀.iso.inv.app M ≫ ι₀
  let i₁ : s.sum.F.obj M ⟶ s.sum.F.obj M := φ₁.iso.inv.app M ≫ ι₁
  have hs₀ : A.inv.star i₀ = A.inv.star ι₀ ≫ φ₀.iso.hom.app M := by
    erw [A.inv.star_comp, φ₀.star_inv]
    rfl
  have hs₁ : A.inv.star i₁ = A.inv.star ι₁ ≫ φ₁.iso.hom.app M := by
    rw [A.inv.star_comp, φ₁.star_inv]
  refine karAbsorbs_of_swindle he (by rw [← s.sum.F.map_comp, he]) i₀ (A.inv.star i₀) i₁
    (A.inv.star i₁) ?_ ?_ ?_ ?_ ?_ ?_ ?_
  · erw [hs₀, assoc, ← assoc ι₀, s.isFinSum.inc_star_self false M, id_comp]
    exact φ₀.iso.inv_hom_id_app M
  · rw [hs₁, assoc, ← assoc ι₁, s.isFinSum.inc_star_self true M, id_comp]
    exact φ₁.iso.inv_hom_id_app M
  · erw [hs₁, assoc, ← assoc ι₀, s.isFinSum.inc_star_ne false true (by simp) M, zero_comp,
      comp_zero]
  · erw [hs₀, assoc, ← assoc ι₁, s.isFinSum.inc_star_ne true false (by simp) M, zero_comp,
      comp_zero]
  · erw [hs₀, hs₁, assoc, assoc, φ₀.iso.hom_inv_id_app_assoc, φ₁.iso.hom_inv_id_app_assoc,
      ← s.isFinSum.total M, Fintype.sum_bool, add_comm]
  · have h := φ₀.iso.inv.naturality_assoc e ι₀
    change (φ₀.iso.inv.app M ≫ ι₀) ≫ s.sum.F.map e = e ≫ φ₀.iso.inv.app M ≫ ι₀
    rw [assoc, ← (s.isFinSum.inc false).naturality]
    exact h.symm
  · change (φ₁.iso.inv.app M ≫ ι₁) ≫ s.sum.F.map e = s.sum.F.map e ≫ φ₁.iso.inv.app M ≫ ι₁
    rw [assoc, ← (s.isFinSum.inc true).naturality, φ₁.iso.inv.naturality_assoc]

end InvCat.Swindle

/-! ### Absorption along splittings -/

section Splitting

variable {V : Type u} [Category.{v} V] [Preadditive V]

/-- The idempotent of a splitting is idempotent. -/
lemma SplitKar.idem_idem {Q : V} (σ : Splitting Q) : σ.idem ≫ σ.idem = σ.idem := by
  rw [Splitting.idem, assoc, ← assoc σ.ιE, σ.ιE_πE, id_comp]

/-- The complementary idempotent of a splitting is `1 - idem`. -/
lemma SplitKar.πU_ιU {Q : V} (σ : Splitting Q) : σ.πU ≫ σ.ιU = 𝟙 Q - σ.idem := by
  rw [← σ.total, Splitting.idem, add_sub_cancel_left]

/-- The part `ιE q πE` of an idempotent `q` commuting with a splitting is idempotent. -/
lemma SplitKar.idem_E {Q : V} (σ : Splitting Q) {q : Q ⟶ Q} (hq : q ≫ q = q)
    (hc : q ≫ σ.idem = σ.idem ≫ q) : (σ.ιE ≫ q ≫ σ.πE) ≫ σ.ιE ≫ q ≫ σ.πE = σ.ιE ≫ q ≫ σ.πE := by
  have : q ≫ σ.πE ≫ σ.ιE ≫ q = σ.πE ≫ σ.ιE ≫ q := by
    rw [← assoc σ.πE, ← Splitting.idem, ← assoc, hc, assoc, hq]
  rw [assoc, assoc, reassoc_of% this, ← assoc σ.ιE, σ.ιE_πE, id_comp]

/-- The part `ιU q πU` of an idempotent `q` commuting with a splitting is idempotent. -/
lemma SplitKar.idem_U {Q : V} (σ : Splitting Q) {q : Q ⟶ Q} (hq : q ≫ q = q)
    (hc : q ≫ σ.idem = σ.idem ≫ q) : (σ.ιU ≫ q ≫ σ.πU) ≫ σ.ιU ≫ q ≫ σ.πU = σ.ιU ≫ q ≫ σ.πU := by
  have : q ≫ σ.πU ≫ σ.ιU ≫ q = σ.πU ≫ σ.ιU ≫ q := by
    have h : q ≫ σ.idem ≫ q = σ.idem ≫ q := by rw [← assoc, hc, assoc, hq]
    rw [← assoc σ.πU, SplitKar.πU_ιU σ, sub_comp, id_comp, comp_sub, hq, h]
  rw [assoc, assoc, reassoc_of% this, ← assoc σ.ιU, σ.ιU_πU, id_comp]

/-- An idempotent commuting with a splitting is the sum of its two parts. -/
lemma SplitKar.eq_add_of_comm {Q : V} (σ : Splitting Q) {q : Q ⟶ Q}
    (hc : q ≫ σ.idem = σ.idem ≫ q) :
    q = σ.πE ≫ σ.ιE ≫ q ≫ σ.πE ≫ σ.ιE + σ.πU ≫ σ.ιU ≫ q ≫ σ.πU ≫ σ.ιU := by
  have h₁ : σ.πE ≫ σ.ιE ≫ q ≫ σ.πE ≫ σ.ιE = σ.idem ≫ q ≫ σ.idem := by
    simp only [Splitting.idem, assoc]
  have h₂ : σ.πU ≫ σ.ιU ≫ q ≫ σ.πU ≫ σ.ιU = (𝟙 Q - σ.idem) ≫ q ≫ (𝟙 Q - σ.idem) := by
    rw [← SplitKar.πU_ιU σ]; simp only [assoc]
  have hI' {Z : V} (g : Q ⟶ Z) : σ.idem ≫ σ.idem ≫ g = σ.idem ≫ g := by
    rw [← assoc, SplitKar.idem_idem σ]
  rw [h₁, h₂]
  simp only [comp_sub, sub_comp, comp_id, id_comp, hc, hI']
  abel

variable [HasBinaryBiproducts V]

/-- **Absorption along a splitting.**  If the idempotent `q` on `Q` commutes with a splitting
`Q = E ⊕ U`, and its parts `(E, ιE q πE)`, `(U, ιU q πU)` are absorbed by free objects `F₁`,
`F₂`, then `(Q, q)` is absorbed by `F₁ ⊞ F₂`. -/
theorem karAbsorbs_of_splitting {Q : V} (σ : Splitting Q) {q : Q ⟶ Q}
    (hc : q ≫ σ.idem = σ.idem ≫ q) {F₁ F₂ : V} (h₁ : KarAbsorbs (σ.ιE ≫ q ≫ σ.πE) F₁)
    (h₂ : KarAbsorbs (σ.ιU ≫ q ≫ σ.πU) F₂) : KarAbsorbs q (F₁ ⊞ F₂) := by
  obtain ⟨α⟩ := KarStablyFree.karIso h₁
  obtain ⟨β⟩ := KarStablyFree.karIso h₂
  let b : BinaryBicone (σ.E ⊞ F₁) (σ.U ⊞ F₂) :=
    { pt := Q ⊞ (F₁ ⊞ F₂)
      fst := biprod.map σ.πE biprod.fst
      snd := biprod.map σ.πU biprod.snd
      inl := biprod.map σ.ιE biprod.inl
      inr := biprod.map σ.ιU biprod.inr
      inl_fst := by ext <;> simp [σ.ιE_πE]
      inl_snd := by ext <;> simp [σ.ιE_πU]
      inr_fst := by ext <;> simp [σ.ιU_πE]
      inr_snd := by ext <;> simp [σ.ιU_πU] }
  refine .ofKarIso <| (Wall.KarIso.sum α β b (BinaryBiproduct.bicone F₁ F₂)).congr ?_ ?_
  · have hq' := SplitKar.eq_add_of_comm σ hc
    ext <;> first | (simp [b]; done) | simpa [b] using hq'.symm
  · simp

end Splitting

/-! ### Stably free objects are absorbed once free objects are -/

section StablyFree

open Idempotents

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]
  [HasFiniteBiproducts V]

/-- If `(M, e) ⊕ F ≅ F'` and the free objects `F`, `F'` are absorbed by `G`, `G'`, then `(M, e)`
is absorbed by `G ⊞ G'`: `P ⊕ G ⊕ G' ≅ P ⊕ F ⊕ G ⊕ G' ≅ F' ⊕ G ⊕ G' ≅ G ⊕ G'`
(`blueprint/negK-proof.md` §1, "Absorbing vs. stably free"). -/
theorem karAbsorbs_of_karStablyFree {M F F' G G' : V} {e : M ⟶ M} (he : e ≫ e = e)
    (h : KarStablyFree e F F') (hG : KarAbsorbs (𝟙 F) G) (hG' : KarAbsorbs (𝟙 F') G') :
    KarAbsorbs e (G ⊞ G') := by
  let : HasBinaryBiproducts (Karoubi V) := hasBinaryBiproducts_of_finite_biproducts _
  have := preservesBinaryBiproducts_of_preservesBiproducts (toKaroubi V)
  let P : Karoubi V := ⟨M, e, he⟩
  let t := toKaroubi V
  obtain ⟨i₁⟩ := (karStablyFree_iff P F F').mp h
  obtain ⟨i₂⟩ := (karStablyFree_iff (t.obj F) G G).mp hG
  obtain ⟨i₃⟩ := (karStablyFree_iff (t.obj F') G' G').mp hG'
  let j := t.mapBiprod G G'
  refine (karStablyFree_iff P _ _).mpr ⟨?_⟩
  exact biprod.mapIso (Iso.refl P) j ≪≫
    biprod.mapIso (Iso.refl P) (biprod.mapIso i₂.symm (Iso.refl _)) ≪≫
    biprod.mapIso (Iso.refl P) (biprod.associator _ _ _) ≪≫ (biprod.associator _ _ _).symm ≪≫
    biprod.mapIso i₁ (Iso.refl _) ≪≫ (biprod.associator _ _ _).symm ≪≫
    biprod.mapIso (biprod.braiding _ _) (Iso.refl _) ≪≫ biprod.associator _ _ _ ≪≫
    biprod.mapIso (Iso.refl _) i₃ ≪≫ j.symm

end StablyFree

/-! ### Lemma D: diagonal Kar objects of `C_ℤ(B)` are absorbed -/

namespace CZ

variable {B : InvCat}

/-- Diagonal endomorphisms commute with the cut idempotents. -/
lemma diag_comm_cut_idem {Q : B.cz} (d : ∀ v, Q.obj v ⟶ Q.obj v) (p : ℤ → Prop)
    [DecidablePred p] : diag d ≫ (cut Q p).idem = (cut Q p).idem ≫ diag d := by
  rw [cut_idem, diag_comp_diag, diag_comp_diag]
  exact diag_ext fun v ↦ by split_ifs <;> simp

/-- **Lemma D** (`blueprint/negK-proof.md` §1): for every `InvCat` `B`, every diagonal Kar object
`(Q, diag d)` of `C_ℤ(B)` (`d v` idempotent, i.e. an object of `C_ℤ(Kar B)`) is absorbed by a
free object: `(Q, diag d) ⊕ F ≅ F` with `F = Σ₊ Q₊ ⊞ Σ₋ Q₋`, where `Q = Q₊ ⊕ Q₋` is the cut at
`0` and `Σ₊`, `Σ₋` are the half-line swindles. -/
theorem karAbsorbs_diag {Q : B.cz} (d : ∀ v, Q.obj v ⟶ Q.obj v) (hd : ∀ v, d v ≫ d v = d v) :
    ∃ F : B.cz, KarAbsorbs (diag d) F := by
  let σ := cut Q (fun v ↦ 0 ≤ v)
  have hq : diag d ≫ diag d = diag d := by rw [diag_comp_diag]; exact diag_ext hd
  have hc := diag_comm_cut_idem d (fun v ↦ 0 ≤ v)
  let Qp : B.czPos := ⟨σ.E, 0, fun v hv ↦ isZero_cut_E Q _ (by omega)⟩
  let Qn : B.czNeg := ⟨σ.U, -1, fun v hv ↦ isZero_cut_U Q _ (by omega)⟩
  let qp : Qp ⟶ Qp := ObjectProperty.homMk (σ.ιE ≫ diag d ≫ σ.πE)
  let qn : Qn ⟶ Qn := ObjectProperty.homMk (σ.ιU ≫ diag d ≫ σ.πU)
  have hqp : qp ≫ qp = qp := ObjectProperty.hom_ext _ (SplitKar.idem_E σ hq hc)
  have hqn : qn ≫ qn = qn := ObjectProperty.hom_ext _ (SplitKar.idem_U σ hq hc)
  have hpos := ((posSwindle B).karAbsorbs hqp).map (B.cz.subIncl (posHalf B)).F
  have hneg := ((negSwindle B).karAbsorbs hqn).map (B.cz.subIncl (negHalf B)).F
  exact ⟨_, karAbsorbs_of_splitting σ hc hpos hneg⟩

/-- Free objects of `C_ℤ(B)` are absorbed by free objects (Lemma D for `d = 1`). -/
theorem karAbsorbs_id (X : B.cz) : ∃ G : B.cz, KarAbsorbs (𝟙 X) G :=
  karAbsorbs_diag (fun v ↦ 𝟙 (X.obj v)) fun _ ↦ id_comp _

/-- **Stably free implies absorbed** in `C_ℤ(B)`: `(M, e) ⊕ F ≅ F'` gives `(M, e) ⊕ H ≅ H` for
a free `H`. -/
theorem exists_karAbsorbs_of_karStablyFree {M F F' : B.cz} {e : M ⟶ M} (he : e ≫ e = e)
    (h : KarStablyFree e F F') : ∃ H : B.cz, KarAbsorbs e H :=
  let ⟨_, hG⟩ := karAbsorbs_id F
  let ⟨_, hG'⟩ := karAbsorbs_id F'
  ⟨_, karAbsorbs_of_karStablyFree he h hG hG'⟩

/-- Lemma D for every idempotent Kar-isomorphic to a diagonal one. -/
theorem karAbsorbs_of_karIso_diag {X Q : B.cz} {p : X ⟶ X} {d : ∀ v, Q.obj v ⟶ Q.obj v}
    (hd : ∀ v, d v ≫ d v = d v) (α : Wall.KarIso p (diag d)) : ∃ F : B.cz, KarAbsorbs p F :=
  let ⟨F, hF⟩ := karAbsorbs_diag d hd
  ⟨F, hF.of_karIso α⟩

/-- `α ≫ β = p`, `β ≫ α = q` with `p`, `q` idempotent give a Kar isomorphism `(X, p) ≅ (Q, q)`
(`hom = p α = α q`, `inv = β p = q β`). -/
def karIsoOfFactor {V : Type u} [Category.{v} V] {X Q : V} {p : X ⟶ X} {q : Q ⟶ Q}
    (hp : p ≫ p = p) (hq : q ≫ q = q) (α : X ⟶ Q) (β : Q ⟶ X) (hαβ : α ≫ β = p)
    (hβα : β ≫ α = q) : Wall.KarIso p q where
  hom := α ≫ q
  inv := q ≫ β
  e_hom := by rw [← hαβ]; simp only [assoc]; rw [reassoc_of% hβα, hq]
  hom_e := by rw [assoc, hq]
  e_inv := by rw [← assoc, hq]
  inv_e := by rw [assoc, ← hαβ, reassoc_of% hβα, reassoc_of% hq]
  hom_inv := by
    simp only [assoc]
    rw [reassoc_of% hq, ← hβα]
    simp only [assoc]
    rw [reassoc_of% hαβ, hαβ, hp]
  inv_hom := by
    simp only [assoc]
    rw [reassoc_of% hβα, reassoc_of% hq, hq]

/-- `B` is **Kar-diagonalizable** (the conclusion of Theorem A, `blueprint/negK-proof.md` §2.4):
every idempotent on an object of `C_ℤ(B)` is Kar-isomorphic to a diagonal idempotent, i.e.
`Kar C_ℤ(B)` is generated by `C_ℤ(Kar B)`. -/
def KarDiagonalizable (B : InvCat) : Prop :=
  ∀ (X : B.cz) (p : X ⟶ X), p ≫ p = p → ∃ (Q : B.cz) (d : ∀ v, Q.obj v ⟶ Q.obj v),
    (∀ v, d v ≫ d v = d v) ∧ Nonempty (Wall.KarIso p (diag d))

/-- **Level `1` of `NegK` from Theorem A**: if `B` is Kar-diagonalizable, every Kar object of
`C_ℤ(B)` is absorbed by a free object. -/
theorem karAbsorbs_of_karDiagonalizable (hB : KarDiagonalizable B) (X : B.cz) (p : X ⟶ X)
    (hp : p ≫ p = p) : ∃ F : B.cz, KarAbsorbs p F :=
  let ⟨_, _, hd, ⟨α⟩⟩ := hB X p hp
  karAbsorbs_of_karIso_diag hd α

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.NegK.High.StablyIso
section _Consolidated_003

@[expose] public section

/-!
# Stable isomorphism of Kar objects (NegKHigh, module N2)

`blueprint/negK-high.md` §2 "Stable isomorphism", §7 row N2.

For an additive category `V` (preadditive with finite biproducts) and `P Q : Karoubi V`,
`StablyIso P Q` means `P ⊞ F ≅ Q ⊞ F'` for objects `F, F'` of `V` ("free" Kar objects
`toKaroubi V`).  This is equality of classes in `K₀(Kar V) / im K₀(V)`.

* `StablyIso` is an equivalence relation (`refl`, `symm`, `trans`), compatible with `⊞`
  (`StablyIso.biprod`), implied by isomorphisms (`of_iso`) and by Kar isomorphisms of raw
  idempotents (`of_karIso`, `Wall.KarIso`), and preserved by additive functors
  (`StablyIso.map`, along `karoubiMap Φ : Karoubi V ⥤ Karoubi W`).
* Free objects are stably zero (`toKaroubi_stablyIso_zero`) and may be added or cancelled
  (`biprod_free`, `stablyIso_biprod_free_iff`).
* `stablyIso_zero_iff`: `P ∼ 0` iff `KarStablyFree P.p F F'` for some `F, F'` (`NegK.lean`);
  absorbed objects (`KarAbsorbs`) are `∼ 0` (`of_karAbsorbs`).
* `karoubiBiconeIso`: for any bicone `b` on `X, Y`, the Kar object
  `(b.pt, b.fst p b.inl + b.snd q b.inr)` (`biconeKar`) is the Karoubi biproduct of `(X, p)` and
  `(Y, q)`; in particular a splitting decomposes Kar objects commuting with it
  (`Splitting.bicone`).
* `StablyIso.of_biprod_complement`: `P ⊞ (Q.X, 1 - Q.p) ∼ 0` implies `P ∼ Q`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

universe v u v' u'

section

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasFiniteBiproducts V]

/-- Binary biproducts in `Karoubi V`. -/
instance karoubi_hasBinaryBiproducts : HasBinaryBiproducts (Karoubi V) :=
  hasBinaryBiproducts_of_finite_biproducts _

attribute [local instance] hasBinaryBiproducts_of_finite_biproducts

open ZeroObject

/-- **Stable isomorphism** of Kar objects: `P ⊞ F ≅ Q ⊞ F'` in `Karoubi V` for objects `F, F'` of
`V`. -/
def StablyIso (P Q : Karoubi V) : Prop :=
  ∃ F F' : V, Nonempty (P ⊞ (toKaroubi V).obj F ≅ Q ⊞ (toKaroubi V).obj F')

/-- `toKaroubi` preserves binary biproducts. -/
def toKaroubiBiprodIso (F G : V) :
    (toKaroubi V).obj (F ⊞ G) ≅ (toKaroubi V).obj F ⊞ (toKaroubi V).obj G :=
  have := preservesBinaryBiproducts_of_preservesBiproducts (toKaroubi V)
  (toKaroubi V).mapBiprod F G

lemma isZero_toKaroubi_zero : IsZero ((toKaroubi V).obj 0) :=
  (toKaroubi V).map_isZero (isZero_zero V)

/-- `(A ⊞ B) ⊞ C ≅ (A ⊞ C) ⊞ B`. -/
def biprodSwap {C : Type*} [Category C] [Preadditive C] [HasBinaryBiproducts C] (A B E : C) :
    (A ⊞ B) ⊞ E ≅ (A ⊞ E) ⊞ B :=
  biprod.associator A B E ≪≫ biprod.mapIso (Iso.refl A) (biprod.braiding B E) ≪≫
    (biprod.associator A E B).symm

namespace StablyIso

variable {P Q R P' Q' : Karoubi V}

lemma of_iso (e : P ≅ Q) : StablyIso P Q :=
  ⟨0, 0, ⟨biprod.mapIso e (Iso.refl _)⟩⟩

@[refl]
lemma refl (P : Karoubi V) : StablyIso P P := of_iso (Iso.refl P)

@[symm]
lemma symm (h : StablyIso P Q) : StablyIso Q P :=
  let ⟨F, F', ⟨e⟩⟩ := h
  ⟨F', F, ⟨e.symm⟩⟩

@[trans]
lemma trans (h₁ : StablyIso P Q) (h₂ : StablyIso Q R) : StablyIso P R := by
  obtain ⟨F, F', ⟨e₁⟩⟩ := h₁
  obtain ⟨G, G', ⟨e₂⟩⟩ := h₂
  refine ⟨F ⊞ G, G' ⊞ F', ⟨?_⟩⟩
  exact biprod.mapIso (Iso.refl P) (toKaroubiBiprodIso F G) ≪≫
    (biprod.associator _ _ _).symm ≪≫ biprod.mapIso e₁ (Iso.refl _) ≪≫
    biprodSwap _ _ _ ≪≫ biprod.mapIso e₂ (Iso.refl _) ≪≫ biprod.associator _ _ _ ≪≫
    biprod.mapIso (Iso.refl R) (toKaroubiBiprodIso G' F').symm

lemma biprod_right (h : StablyIso P Q) (R : Karoubi V) : StablyIso (P ⊞ R) (Q ⊞ R) := by
  obtain ⟨F, F', ⟨e⟩⟩ := h
  exact ⟨F, F', ⟨biprodSwap _ _ _ ≪≫ biprod.mapIso e (Iso.refl R) ≪≫ biprodSwap _ _ _⟩⟩

lemma biprod_left (R : Karoubi V) (h : StablyIso P Q) : StablyIso (R ⊞ P) (R ⊞ Q) :=
  ((of_iso (biprod.braiding R P)).trans (h.biprod_right R)).trans
    (of_iso (biprod.braiding Q R))

/-- `∼` is compatible with `⊞`. -/
lemma biprod (h₁ : StablyIso P Q) (h₂ : StablyIso P' Q') : StablyIso (P ⊞ P') (Q ⊞ Q') :=
  (h₁.biprod_right P').trans (biprod_left Q h₂)

lemma biprod_comm (P Q : Karoubi V) : StablyIso (P ⊞ Q) (Q ⊞ P) :=
  of_iso (biprod.braiding P Q)

lemma biprod_assoc (P Q R : Karoubi V) : StablyIso ((P ⊞ Q) ⊞ R) (P ⊞ (Q ⊞ R)) :=
  of_iso (biprod.associator P Q R)

/-- Adding a free summand does not change the stable class. -/
lemma biprod_free (P : Karoubi V) (F : V) : StablyIso (P ⊞ (toKaroubi V).obj F) P :=
  ⟨0, F, ⟨(isoBiprodZero isZero_toKaroubi_zero).symm⟩⟩

lemma zero_biprod (P : Karoubi V) : StablyIso (0 ⊞ P) P :=
  of_iso (isoZeroBiprod (isZero_zero _)).symm

lemma biprod_zero (P : Karoubi V) : StablyIso (P ⊞ 0) P :=
  of_iso (isoBiprodZero (isZero_zero _)).symm

lemma stablyIso_biprod_free_iff (F : V) :
    StablyIso (P ⊞ (toKaroubi V).obj F) Q ↔ StablyIso P Q :=
  ⟨fun h ↦ (biprod_free P F).symm.trans h, fun h ↦ (biprod_free P F).trans h⟩

lemma of_isZero {P Q : Karoubi V} (hP : IsZero P) (hQ : IsZero Q) : StablyIso P Q :=
  of_iso (hP.iso hQ)

end StablyIso

/-- Free objects are stably zero. -/
lemma toKaroubi_stablyIso_zero (F : V) : StablyIso ((toKaroubi V).obj F) 0 :=
  (StablyIso.zero_biprod _).symm.trans (StablyIso.biprod_free 0 F)

/-- **Stably zero = stably free** (`KarStablyFree`, `NegK.lean`). -/
theorem stablyIso_zero_iff (P : Karoubi V) :
    StablyIso P 0 ↔ ∃ F F' : V, KarStablyFree P.p F F' := by
  constructor
  · rintro ⟨F, F', ⟨e⟩⟩
    exact ⟨F, F', (karStablyFree_iff P F F').mpr ⟨e ≪≫ (isoZeroBiprod (isZero_zero _)).symm⟩⟩
  · rintro ⟨F, F', h⟩
    obtain ⟨e⟩ := (karStablyFree_iff P F F').mp h
    exact ⟨F, F', ⟨e ≪≫ isoZeroBiprod (isZero_zero _)⟩⟩

/-- Absorbed Kar objects are stably zero. -/
lemma StablyIso.of_karAbsorbs {P : Karoubi V} {F : V} (h : KarAbsorbs P.p F) : StablyIso P 0 :=
  (stablyIso_zero_iff P).mpr ⟨F, F, h⟩

/-- Stably zero objects are stably isomorphic to every free object. -/
lemma stablyIso_zero_iff_free (P : Karoubi V) (F : V) :
    StablyIso P 0 ↔ StablyIso P ((toKaroubi V).obj F) :=
  ⟨fun h ↦ h.trans (toKaroubi_stablyIso_zero F).symm,
    fun h ↦ h.trans (toKaroubi_stablyIso_zero F)⟩

/-! ### Kar isomorphisms and bicones -/

/-- A Kar isomorphism of raw idempotents is an isomorphism in `Karoubi V`. -/
@[simps]
def karoubiIsoOfKarIso {X Y : V} {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p) (hq : q ≫ q = q)
    (α : Wall.KarIso p q) : (⟨X, p, hp⟩ : Karoubi V) ≅ ⟨Y, q, hq⟩ where
  hom := ⟨α.hom, by simp⟩
  inv := ⟨α.inv, by simp⟩
  hom_inv_id := by ext; exact α.hom_inv
  inv_hom_id := by ext; exact α.inv_hom

lemma StablyIso.of_karIso {X Y : V} {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p) (hq : q ≫ q = q)
    (α : Wall.KarIso p q) : StablyIso ⟨X, p, hp⟩ ⟨Y, q, hq⟩ :=
  of_iso (karoubiIsoOfKarIso hp hq α)

section Bicone

variable {X Y : V} (b : BinaryBicone X Y) {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p)
  (hq : q ≫ q = q)

omit [HasFiniteBiproducts V] in
include hp hq in
lemma bicone_idem : (b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr) ≫
    (b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr) = b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr := by
  simp [add_comp, comp_add, reassoc_of% hp, reassoc_of% hq]

/-- The Kar object `(b.pt, b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr)` of a bicone. -/
@[simps, implicit_reducible]
def biconeKar : Karoubi V := ⟨b.pt, _, bicone_idem b hp hq⟩

/-- The bicone in `Karoubi V` exhibiting `biconeKar` as a sum of `(X, p)` and `(Y, q)`. -/
@[simps]
def biconeKarBicone : BinaryBicone (⟨X, p, hp⟩ : Karoubi V) ⟨Y, q, hq⟩ where
  pt := biconeKar b hp hq
  fst := ⟨b.fst ≫ p, by rw [biconeKar_p]; simp [add_comp, hp]⟩
  snd := ⟨b.snd ≫ q, by rw [biconeKar_p]; simp [add_comp, hq]⟩
  inl := ⟨p ≫ b.inl, by rw [biconeKar_p]; simp [comp_add, reassoc_of% hp]⟩
  inr := ⟨q ≫ b.inr, by rw [biconeKar_p]; simp [comp_add, reassoc_of% hq]⟩
  inl_fst := by ext; simp [hp]
  inl_snd := by ext; simp
  inr_fst := by ext; simp
  inr_snd := by ext; simp [hq]

omit [HasFiniteBiproducts V] in
lemma biconeKarBicone_total :
    (biconeKarBicone b hp hq).fst ≫ (biconeKarBicone b hp hq).inl +
      (biconeKarBicone b hp hq).snd ≫ (biconeKarBicone b hp hq).inr = 𝟙 _ := by
  ext
  change (b.fst ≫ p) ≫ (p ≫ b.inl) + (b.snd ≫ q) ≫ (q ≫ b.inr) = b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr
  simp [reassoc_of% hp, reassoc_of% hq]

/-- **Sums along bicones**: `(b.pt, b.fst p b.inl + b.snd q b.inr) ≅ (X, p) ⊞ (Y, q)` in
`Karoubi V`, for any bicone `b` (no totality is needed: the idempotent cuts out the sum). -/
def karoubiBiconeIso : biconeKar b hp hq ≅ (⟨X, p, hp⟩ : Karoubi V) ⊞ ⟨Y, q, hq⟩ :=
  biprod.uniqueUpToIso _ _ (isBinaryBilimitOfTotal _ (biconeKarBicone_total b hp hq))

lemma StablyIso.biconeKar_iff {P : Karoubi V} :
    StablyIso (biconeKar b hp hq) P ↔ StablyIso ((⟨X, p, hp⟩ : Karoubi V) ⊞ ⟨Y, q, hq⟩) P :=
  ⟨(of_iso (karoubiBiconeIso b hp hq)).symm.trans, (of_iso (karoubiBiconeIso b hp hq)).trans⟩

end Bicone

/-- The bicone of a splitting `Q = E ⊕ U` (`pt = Q`). -/
@[simps]
def _root_.HSFormal.Splitting.bicone {Q : V} (σ : Splitting Q) : BinaryBicone σ.E σ.U where
  pt := Q
  fst := σ.πE
  snd := σ.πU
  inl := σ.ιE
  inr := σ.ιU
  inl_fst := σ.ιE_πE
  inl_snd := σ.ιE_πU
  inr_fst := σ.ιU_πE
  inr_snd := σ.ιU_πU

/-- `(X, p) ⊞ (X, 1 - p) ≅ X`, so `P ⊞ P.complement` is free. -/
lemma StablyIso.biprod_complement (P : Karoubi V) :
    StablyIso (P ⊞ P.complement) ((toKaroubi V).obj P.X) :=
  of_iso P.decomposition

/-- **Cancellation**: if `P ⊞ (Q.X, 1 - Q.p)` is stably zero, then `P ∼ Q`. -/
lemma StablyIso.of_biprod_complement {P Q : Karoubi V} (h : StablyIso (P ⊞ Q.complement) 0) :
    StablyIso P Q :=
  ((((((biprod_free P Q.X).symm.trans (biprod_left P (biprod_complement Q).symm)).trans
    (biprod_left P (biprod_comm Q Q.complement))).trans
      (biprod_assoc P Q.complement Q).symm).trans (h.biprod_right Q)).trans (zero_biprod Q))

/-! ### Additive functors -/

section Map

variable {W : Type u'} [Category.{v'} W] [Preadditive W] [HasFiniteBiproducts W]

/-- The extension `Kar Φ : Karoubi V ⥤ Karoubi W` of a functor `Φ : V ⥤ W`. -/
@[simps, implicit_reducible]
def karoubiMap (Φ : V ⥤ W) : Karoubi V ⥤ Karoubi W where
  obj P := ⟨Φ.obj P.X, Φ.map P.p, by rw [← Φ.map_comp, P.idem]⟩
  map {P Q} f := ⟨Φ.map f.f, by
    change Φ.map P.p ≫ Φ.map f.f ≫ Φ.map Q.p = _
    rw [← Φ.map_comp, ← Φ.map_comp, f.comm]⟩
  map_id P := by ext; simp
  map_comp f g := by ext; simp

instance (Φ : V ⥤ W) [Φ.Additive] : (karoubiMap Φ).Additive where
  map_add {_ _ f g} := by ext; exact Φ.map_add

/-- `Kar Φ` maps free objects to free objects. -/
def karoubiMapToKaroubiIso (Φ : V ⥤ W) (F : V) :
    (karoubiMap Φ).obj ((toKaroubi V).obj F) ≅ (toKaroubi W).obj (Φ.obj F) where
  hom := ⟨𝟙 _, by change Φ.map (𝟙 F) ≫ 𝟙 _ ≫ 𝟙 _ = _; simp⟩
  inv := ⟨𝟙 _, by change 𝟙 _ ≫ 𝟙 _ ≫ Φ.map (𝟙 F) = _; simp⟩
  hom_inv_id := by ext; change 𝟙 _ ≫ 𝟙 _ = Φ.map (𝟙 F); simp
  inv_hom_id := by ext; simp

/-- **Additive functors preserve stable isomorphism.** -/
lemma StablyIso.map (Φ : V ⥤ W) [Φ.Additive] {P Q : Karoubi V} (h : StablyIso P Q) :
    StablyIso ((karoubiMap Φ).obj P) ((karoubiMap Φ).obj Q) := by
  have := preservesBinaryBiproducts_of_preservesBiproducts (karoubiMap Φ)
  obtain ⟨F, F', ⟨e⟩⟩ := h
  exact ⟨Φ.obj F, Φ.obj F', ⟨biprod.mapIso (Iso.refl _) (karoubiMapToKaroubiIso Φ F).symm ≪≫
    ((karoubiMap Φ).mapBiprod _ _).symm ≪≫ (karoubiMap Φ).mapIso e ≪≫ (karoubiMap Φ).mapBiprod _ _ ≪≫
    biprod.mapIso (Iso.refl _) (karoubiMapToKaroubiIso Φ F')⟩⟩

/-- A functor isomorphic to the identity preserves stable classes (e.g. reindexings of `C_ℤ`
at bounded distance, lifted by `Lpow.mapNatIso`). -/
lemma StablyIso.karoubiMap_of_iso {Φ : V ⥤ V} (η : Φ ≅ 𝟭 V) (P : Karoubi V) :
    StablyIso ((karoubiMap Φ).obj P) P := by
  have hΦ : Φ.map P.p ≫ Φ.map P.p = Φ.map P.p := by rw [← Φ.map_comp, P.idem]
  have nat : Φ.map P.p ≫ η.hom.app P.X = η.hom.app P.X ≫ P.p := η.hom.naturality P.p
  refine StablyIso.of_karIso (X := Φ.obj P.X) hΦ P.idem (CZ.karIsoOfFactor hΦ P.idem
    (η.hom.app P.X ≫ P.p) (P.p ≫ η.inv.app P.X) ?_ ?_)
  · rw [assoc, P.idem_assoc, ← reassoc_of% nat, Iso.hom_inv_id_app, comp_id]
  · rw [assoc, Iso.inv_hom_id_app_assoc, P.idem]

/-- `StablyIso.map` for raw idempotents. -/
lemma StablyIso.map' (Φ : V ⥤ W) [Φ.Additive] {X Y : V} {p : X ⟶ X} {q : Y ⟶ Y}
    (hp : p ≫ p = p) (hq : q ≫ q = q) (h : StablyIso ⟨X, p, hp⟩ ⟨Y, q, hq⟩) :
    StablyIso (⟨Φ.obj X, Φ.map p, by rw [← Φ.map_comp, hp]⟩ : Karoubi W)
      ⟨Φ.obj Y, Φ.map q, by rw [← Φ.map_comp, hq]⟩ :=
  h.map Φ

end Map

end

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.NegK.High.LaurentCZ
section _Consolidated_004

@[expose] public section

/-!
# Supports and half-line absorption in `L^l(C_ℤ Y)` (NegKHigh, module N3)

`blueprint/negK-high.md` §2 "Bounded categories", §3.6 (Lemma H), §7 row N3.

Throughout, `Y` is an `InvCat`, `𝒞 = C_ℤ(Y)` and morphisms live in `L^l 𝒞 = Lpow l Y.cz`.  Objects
of `L^l 𝒞` are objects of `𝒞` (`Lpow_carrier`), so cuts and half-line conditions apply verbatim.

* `PropLE' f b`: every coefficient of `f` has propagation `≤ b` (`exists_propLE'`, `PropLE'.comp`,
  `PropLE'.add`, ...).
* `chi X p = ι (cut X p).idem`: the degree-`0` cut idempotents (`chi_idem`, `chi_comp_chi`,
  `chi_comp_eq`, `comp_chi_eq`: a map of propagation `b` moves supports by at most `b`).
* `SuppIn p f`: `chi p ≫ f ≫ chi p = f` (support in `p × p`); stable under `+`, `-`, enlarging
  `p`, and composition with bounded maps after thickening (`SuppIn.comp_right`, `comp_left`).
  `LeftSupp f` (some `(-∞, c]`) and `RightSupp f` (some `[c, ∞)`) are two-sided ideals
  (`LeftSupp.comp_right`, ...).
* `extend_chi`, `PropLE'.extend`, `SuppIn.extend`, `LeftSupp.extend`, `RightSupp.extend`: these
  notions are compatible with the old-variable inclusion `L^l 𝒞 ⥤ L^{l+1} 𝒞` (`Lpow.extend`), and
  `w` has propagation `0` (`PropLE'.w`).
* **Lemma H.**  `InvCat.Swindle.karAbsorbs_lpow`: an Eilenberg swindle on `A` makes every Kar
  object of `L^l A` absorbed by a free object; hence every Kar object of `L^l 𝒞` supported in a
  half-line is absorbed (`karAbsorbs_lpow_of_negHalf`, `karAbsorbs_lpow_of_posHalf`), and so is
  every left- or right-supported idempotent (`karAbsorbs_of_leftSupp`,
  `karAbsorbs_of_rightSupp`).  Free objects of `L^l 𝒞` are absorbed (`karAbsorbs_lpow_id`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

/-! ### The swindle in Laurent extensions (Lemma H, generic part) -/

namespace InvCat.Swindle

variable {A : InvCat}

/-- **Lemma H (generic).**  For an Eilenberg swindle `s` on `A`, every Kar object `(M, e)` of
`L^l A` is absorbed by the free object `Σ M`: the swindle data are the degree-`0` images of those
of `A` (`InvCat.Swindle.karAbsorbs`), natural for `L^l Σ` by `Lpow.mapNatTrans`. -/
theorem karAbsorbs_lpow (s : A.Swindle) (l : ℕ) {M : Lpow l (A : AddCat)}
    {e : (Lpow l (A : AddCat)).Mor M M} (he : e ≫ e = e) :
    KarAbsorbs e ((Lpow.map l s.sum.F).obj M) := by
  let φ₀ : InvCat.UnitaryIso (s.summand false) (𝟙 A) := s.summandIsoId
  let φ₁ : InvCat.UnitaryIso (s.summand true) s.sum := s.summandIsoShift.trans s.sumShiftIso
  let η₀ : 𝟭 A.carrier ⟶ s.sum.F := φ₀.iso.inv ≫ s.isFinSum.inc false
  let η₁ : s.sum.F ⟶ s.sum.F := φ₁.iso.inv ≫ s.isFinSum.inc true
  -- the base identities, as in `InvCat.Swindle.karAbsorbs`
  have hs₀ : A.inv.star (η₀.app M) = A.inv.star ((s.isFinSum.inc false).app M) ≫
      φ₀.iso.hom.app M := by
    erw [A.inv.star_comp, φ₀.star_inv]
    rfl
  have hs₁ : A.inv.star (η₁.app M) = A.inv.star ((s.isFinSum.inc true).app M) ≫
      φ₁.iso.hom.app M := by
    erw [A.inv.star_comp, φ₁.star_inv]
  have h₀₀ : η₀.app M ≫ A.inv.star (η₀.app M) = 𝟙 _ := by
    erw [hs₀, assoc, ← assoc ((s.isFinSum.inc false).app M), s.isFinSum.inc_star_self false M,
      id_comp]
    exact φ₀.iso.inv_hom_id_app M
  have h₁₁ : η₁.app M ≫ A.inv.star (η₁.app M) = 𝟙 _ := by
    erw [hs₁, assoc, ← assoc ((s.isFinSum.inc true).app M), s.isFinSum.inc_star_self true M,
      id_comp]
    exact φ₁.iso.inv_hom_id_app M
  have h₀₁ : η₀.app M ≫ A.inv.star (η₁.app M) = 0 := by
    erw [hs₁, assoc, ← assoc ((s.isFinSum.inc false).app M),
      s.isFinSum.inc_star_ne false true (by simp) M, zero_comp, comp_zero]
  have h₁₀ : η₁.app M ≫ A.inv.star (η₀.app M) = 0 := by
    erw [hs₀, assoc, ← assoc ((s.isFinSum.inc true).app M),
      s.isFinSum.inc_star_ne true false (by simp) M, zero_comp, comp_zero]
  have htot : A.inv.star (η₀.app M) ≫ η₀.app M + A.inv.star (η₁.app M) ≫ η₁.app M = 𝟙 _ := by
    erw [hs₀, hs₁, assoc, assoc, φ₀.iso.hom_inv_id_app_assoc, φ₁.iso.hom_inv_id_app_assoc,
      ← s.isFinSum.total M, Fintype.sum_bool, add_comm]
  -- lift them along the degree-`0` inclusion
  have hn₀ := (Lpow.mapNatTrans l η₀).naturality e
  rw [Lpow.map_id_map] at hn₀
  have hn₁ := (Lpow.mapNatTrans l η₁).naturality e
  simp only [Lpow.mapNatTrans_app] at hn₀ hn₁
  refine karAbsorbs_of_swindle he (by rw [← Functor.map_comp, he])
    ((Lpow.incl (A : AddCat) l).map (η₀.app M))
    ((Lpow.incl (A : AddCat) l).map (A.inv.star (η₀.app M)))
    ((Lpow.incl (A : AddCat) l).map (η₁.app M))
    ((Lpow.incl (A : AddCat) l).map (A.inv.star (η₁.app M))) ?_ ?_ ?_ ?_ ?_ hn₀.symm hn₁.symm
  · rw [← Functor.map_comp, h₀₀]; exact (Lpow.incl (A : AddCat) l).map_id _
  · rw [← Functor.map_comp, h₁₁]; exact (Lpow.incl (A : AddCat) l).map_id _
  · rw [← Functor.map_comp, h₀₁, Functor.map_zero]
  · rw [← Functor.map_comp, h₁₀, Functor.map_zero]
  · rw [← Functor.map_comp, ← Functor.map_comp, ← Functor.map_add, htot]
    exact (Lpow.incl (A : AddCat) l).map_id _

end InvCat.Swindle

namespace CZ.Lpow

variable {Y : InvCat} {l : ℕ}

/-! ### Propagation -/

/-- `f : X ⟶ Z` in `L^l(C_ℤ Y)` has propagation `≤ b`: every coefficient does. -/
def PropLE' {X Z : Lpow l (Y.cz : AddCat)} (f : (Lpow l (Y.cz : AddCat)).Mor X Z) (b : ℕ) :
    Prop :=
  ∀ γ, CZ.PropLE (Lpow.coeff γ f).1 b

variable {X Z T : Lpow l (Y.cz : AddCat)}

/-- Propagation-`≤ (b + c)` morphisms, as an additive submonoid of `Hom_𝒞(X, Z)`. -/
def propLESubmonoid (X Z : Y.cz) (b : ℕ) : AddSubmonoid (X ⟶ Z) where
  carrier := {f | CZ.PropLE f.1 b}
  zero_mem' := CZ.PropLE.zero b
  add_mem' {_ _} hf hg := (max_self b) ▸ CZ.PropLE.add hf hg

lemma PropLE'.mono {f : (Lpow l (Y.cz : AddCat)).Mor X Z} {b c : ℕ} (hf : PropLE' f b)
    (h : b ≤ c) : PropLE' f c := fun γ ↦ (hf γ).mono h

/-- Every morphism of `L^l(C_ℤ Y)` has finite propagation (finitely many coefficients). -/
lemma exists_propLE' (f : (Lpow l (Y.cz : AddCat)).Mor X Z) : ∃ b, PropLE' f b :=
  Lpow.exists_bound_coeff (D := (Y.cz : AddCat))
    (fun b (g : (Y.cz : AddCat).Mor X Z) ↦ CZ.PropLE (Subtype.val g) b) (fun h hg ↦ hg.mono h)
    (fun b ↦ CZ.PropLE.zero b) (fun g ↦ g.2) f

lemma PropLE'.add {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} {b c : ℕ} (hf : PropLE' f b)
    (hg : PropLE' g c) : PropLE' (f + g) (max b c) := fun γ ↦ by
  rw [Lpow.coeff_add]
  exact (hf γ).add (hg γ)

lemma PropLE'.neg {f : (Lpow l (Y.cz : AddCat)).Mor X Z} {b : ℕ} (hf : PropLE' f b) :
    PropLE' (-f) b := fun γ ↦ by
  rw [Lpow.coeff_neg]
  exact fun w v h ↦ by rw [CZ.neg_apply, hf γ w v h, neg_zero]

lemma PropLE'.sub {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} {b c : ℕ} (hf : PropLE' f b)
    (hg : PropLE' g c) : PropLE' (f - g) (max b c) := by
  rw [sub_eq_add_neg]
  exact hf.add hg.neg

lemma PropLE'.comp {f : (Lpow l (Y.cz : AddCat)).Mor X Z} {g : (Lpow l (Y.cz : AddCat)).Mor Z T}
    {b c : ℕ} (hf : PropLE' f b) (hg : PropLE' g c) : PropLE' (f ≫ g) (b + c) :=
  Lpow.coeff_comp_mem f g (propLESubmonoid X T (b + c)) fun α β ↦ (hf α).matComp (hg β)

lemma propLE'_incl {X Z : Y.cz} (a : X ⟶ Z) {b : ℕ} (ha : CZ.PropLE a.1 b) :
    PropLE' ((Lpow.incl (Y.cz : AddCat) l).map a) b := fun γ ↦ by
  rw [Lpow.coeff_incl]
  split_ifs
  · exact ha
  · exact CZ.PropLE.zero b

/-! ### Degree-`0` cut idempotents -/

/-- The degree-`0` cut idempotent `χ_p = ι (cut X p).idem` on `X`. -/
def chi (X : Lpow l (Y.cz : AddCat)) (p : ℤ → Prop) [DecidablePred p] :
    (Lpow l (Y.cz : AddCat)).Mor X X :=
  (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X p).idem

variable (p p' : ℤ → Prop) [DecidablePred p] [DecidablePred p']

lemma cut_idem_idem (X : Y.cz) : (CZ.cut X p).idem ≫ (CZ.cut X p).idem = (CZ.cut X p).idem :=
  SplitKar.idem_idem _

lemma chi_idem (X : Lpow l (Y.cz : AddCat)) : chi X p ≫ chi X p = chi X p := by
  rw [chi, ← Functor.map_comp, cut_idem_idem]

variable {p p'}

lemma chi_comp_chi_of_le (X : Lpow l (Y.cz : AddCat)) (h : ∀ v, p v → p' v) :
    chi X p ≫ chi X p' = chi X p := by
  rw [chi, chi, ← Functor.map_comp, (CZ.idemLE_cut X h).1]

lemma chi_comp_chi_of_le' (X : Lpow l (Y.cz : AddCat)) (h : ∀ v, p v → p' v) :
    chi X p' ≫ chi X p = chi X p := by
  rw [chi, chi, ← Functor.map_comp, (CZ.idemLE_cut X h).2]

/-- In `𝒞`: a map of propagation `b` out of `X|_p` lands in `p'` if `p'` contains the
`b`-thickening of `p`. -/
lemma cut_comp_eq_base {X Z : Y.cz} (g : X ⟶ Z) {b : ℕ} (hg : CZ.PropLE g.1 b)
    (h : ∀ v w, p v → |w - v| ≤ b → p' w) :
    (CZ.cut X p).idem ≫ g ≫ (CZ.cut Z p').idem = (CZ.cut X p).idem ≫ g := by
  rw [← assoc]
  refine CZ.comp_cut_idem _ p' fun w v hw ↦ ?_
  rw [CZ.cut_idem, CZ.diag_comp_apply]
  by_cases hv : p v
  · rw [ite_eq_left hv, id_comp]
    exact hg w v (lt_of_not_ge fun hle ↦ hw (h v w hv hle))
  · rw [ite_eq_right hv, zero_comp]

/-- In `𝒞`: a map of propagation `b` into `Z|_p` comes from `p'` if `p'` contains the
`b`-thickening of `p`. -/
lemma comp_cut_eq_base {X Z : Y.cz} (g : X ⟶ Z) {b : ℕ} (hg : CZ.PropLE g.1 b)
    (h : ∀ v w, p v → |w - v| ≤ b → p' w) :
    (CZ.cut X p').idem ≫ g ≫ (CZ.cut Z p).idem = g ≫ (CZ.cut Z p).idem := by
  refine CZ.cut_idem_comp _ p' fun w v hv ↦ ?_
  rw [CZ.cut_idem, CZ.comp_diag_apply]
  by_cases hw : p w
  · rw [ite_eq_left hw, comp_id]
    refine hg w v (lt_of_not_ge fun hle ↦ hv (h w v hw ?_))
    rwa [abs_sub_comm]
  · rw [ite_eq_right hw, comp_zero]

/-- A map of propagation `b` out of `X|_p` lands in `p'` (`p' ⊇` the `b`-thickening of `p`). -/
lemma chi_comp_eq {g : (Lpow l (Y.cz : AddCat)).Mor X Z} {b : ℕ} (hg : PropLE' g b)
    (h : ∀ v w, p v → |w - v| ≤ b → p' w) : chi X p ≫ g ≫ chi Z p' = chi X p ≫ g :=
  Lpow.ext fun γ ↦ by
    rw [chi, chi, Lpow.coeff_incl_comp, Lpow.coeff_comp_incl, Lpow.coeff_incl_comp,
      cut_comp_eq_base _ (hg γ) h]

/-- A map of propagation `b` into `Z|_p` comes from `p'` (`p' ⊇` the `b`-thickening of `p`). -/
lemma comp_chi_eq {g : (Lpow l (Y.cz : AddCat)).Mor X Z} {b : ℕ} (hg : PropLE' g b)
    (h : ∀ v w, p v → |w - v| ≤ b → p' w) : chi X p' ≫ g ≫ chi Z p = g ≫ chi Z p :=
  Lpow.ext fun γ ↦ by
    rw [chi, chi, Lpow.coeff_incl_comp, Lpow.coeff_comp_incl, comp_cut_eq_base _ (hg γ) h]

/-! ### Supports -/

variable (p) in
/-- `f` is supported in `p × p`: `χ_p ≫ f ≫ χ_p = f`. -/
def SuppIn (f : (Lpow l (Y.cz : AddCat)).Mor X Z) : Prop := chi X p ≫ f ≫ chi Z p = f

lemma SuppIn.comp_chi {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f) :
    f ≫ chi Z p = f := by
  rw [← hf]; simp only [assoc, chi_idem]

lemma SuppIn.chi_comp {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f) :
    chi X p ≫ f = f := by
  rw [← hf, ← assoc, chi_idem]

lemma SuppIn.mono {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f)
    (h : ∀ v, p v → p' v) : SuppIn p' f := by
  have h₁ : chi X p' ≫ f = f := by
    rw [← hf.chi_comp, ← assoc, chi_comp_chi_of_le' X h]
  have h₂ : f ≫ chi Z p' = f := by
    rw [← hf.comp_chi, assoc, chi_comp_chi_of_le Z h]
  rw [SuppIn, h₂, h₁]

lemma SuppIn.zero : SuppIn p (0 : (Lpow l (Y.cz : AddCat)).Mor X Z) := by
  simp [SuppIn]

lemma SuppIn.add {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f) (hg : SuppIn p g) :
    SuppIn p (f + g) := by
  rw [SuppIn, add_comp, comp_add, hf, hg]

lemma SuppIn.neg {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f) : SuppIn p (-f) := by
  rw [SuppIn, neg_comp, comp_neg, hf]

lemma SuppIn.sub {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f) (hg : SuppIn p g) :
    SuppIn p (f - g) := by
  rw [sub_eq_add_neg]; exact hf.add hg.neg

/-- `SuppIn p f` and `g` of propagation `b`: `f ≫ g` is supported in any `p' ⊇ p` containing the
`b`-thickening of `p`. -/
lemma SuppIn.comp_right {f : (Lpow l (Y.cz : AddCat)).Mor X Z}
    {g : (Lpow l (Y.cz : AddCat)).Mor Z T} (hf : SuppIn p f) {b : ℕ} (hg : PropLE' g b)
    (hpp' : ∀ v, p v → p' v) (h : ∀ v w, p v → |w - v| ≤ b → p' w) : SuppIn p' (f ≫ g) := by
  have h₁ : chi X p' ≫ f = f := by
    rw [← hf.chi_comp, ← assoc, chi_comp_chi_of_le' X hpp']
  have h₂ : f ≫ g ≫ chi T p' = f ≫ g := by
    conv_lhs => rw [← hf.comp_chi]
    rw [assoc, chi_comp_eq hg h, ← assoc, hf.comp_chi]
  rw [SuppIn, assoc, ← assoc (chi X p'), h₁, h₂]

/-- `SuppIn p f` and `g` of propagation `b`: `g ≫ f` is supported in any `p' ⊇ p` containing the
`b`-thickening of `p`. -/
lemma SuppIn.comp_left {f : (Lpow l (Y.cz : AddCat)).Mor Z T}
    {g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : SuppIn p f) {b : ℕ} (hg : PropLE' g b)
    (hpp' : ∀ v, p v → p' v) (h : ∀ v w, p v → |w - v| ≤ b → p' w) : SuppIn p' (g ≫ f) := by
  have h₁ : f ≫ chi T p' = f := by
    rw [← hf.comp_chi, assoc, chi_comp_chi_of_le T hpp']
  have h₂ : chi X p' ≫ g ≫ f = g ≫ f := by
    conv_lhs => rw [← hf.chi_comp]
    rw [← assoc g, ← assoc, comp_chi_eq hg h, assoc, hf.chi_comp]
  rw [SuppIn, assoc, h₁, h₂]

/-! ### Left- and right-supported maps -/

/-- `f` is **left-supported**: supported in `(-∞, c]²` for some `c`. -/
def LeftSupp (f : (Lpow l (Y.cz : AddCat)).Mor X Z) : Prop := ∃ c : ℤ, SuppIn (· ≤ c) f

/-- `f` is **right-supported**: supported in `[c, ∞)²` for some `c`. -/
def RightSupp (f : (Lpow l (Y.cz : AddCat)).Mor X Z) : Prop := ∃ c : ℤ, SuppIn (c ≤ ·) f

namespace LeftSupp

lemma zero : LeftSupp (0 : (Lpow l (Y.cz : AddCat)).Mor X Z) := ⟨0, SuppIn.zero⟩

lemma add {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : LeftSupp f) (hg : LeftSupp g) :
    LeftSupp (f + g) := by
  obtain ⟨c, hc⟩ := hf
  obtain ⟨d, hd⟩ := hg
  exact ⟨max c d, (hc.mono fun v hv ↦ le_max_of_le_left hv).add
    (hd.mono fun v hv ↦ le_max_of_le_right hv)⟩

lemma neg {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : LeftSupp f) : LeftSupp (-f) :=
  let ⟨c, hc⟩ := hf; ⟨c, hc.neg⟩

lemma sub {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : LeftSupp f) (hg : LeftSupp g) :
    LeftSupp (f - g) := by
  rw [sub_eq_add_neg]; exact hf.add hg.neg

/-- Left-supported maps form a right ideal. -/
lemma comp_right {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : LeftSupp f)
    (g : (Lpow l (Y.cz : AddCat)).Mor Z T) : LeftSupp (f ≫ g) := by
  obtain ⟨c, hc⟩ := hf
  obtain ⟨b, hb⟩ := exists_propLE' g
  exact ⟨c + b, hc.comp_right hb (fun v hv ↦ by omega) fun v w hv hw ↦ by
    have := (abs_le.mp hw).2; omega⟩

/-- Left-supported maps form a left ideal. -/
lemma comp_left {f : (Lpow l (Y.cz : AddCat)).Mor Z T} (hf : LeftSupp f)
    (g : (Lpow l (Y.cz : AddCat)).Mor X Z) : LeftSupp (g ≫ f) := by
  obtain ⟨c, hc⟩ := hf
  obtain ⟨b, hb⟩ := exists_propLE' g
  exact ⟨c + b, hc.comp_left hb (fun v hv ↦ by omega) fun v w hv hw ↦ by
    have := (abs_le.mp hw).2; omega⟩

end LeftSupp

namespace RightSupp

lemma zero : RightSupp (0 : (Lpow l (Y.cz : AddCat)).Mor X Z) := ⟨0, SuppIn.zero⟩

lemma add {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : RightSupp f) (hg : RightSupp g) :
    RightSupp (f + g) := by
  obtain ⟨c, hc⟩ := hf
  obtain ⟨d, hd⟩ := hg
  exact ⟨min c d, (hc.mono fun v hv ↦ min_le_of_left_le hv).add
    (hd.mono fun v hv ↦ min_le_of_right_le hv)⟩

lemma neg {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : RightSupp f) : RightSupp (-f) :=
  let ⟨c, hc⟩ := hf; ⟨c, hc.neg⟩

lemma sub {f g : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : RightSupp f) (hg : RightSupp g) :
    RightSupp (f - g) := by
  rw [sub_eq_add_neg]; exact hf.add hg.neg

/-- Right-supported maps form a right ideal. -/
lemma comp_right {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : RightSupp f)
    (g : (Lpow l (Y.cz : AddCat)).Mor Z T) : RightSupp (f ≫ g) := by
  obtain ⟨c, hc⟩ := hf
  obtain ⟨b, hb⟩ := exists_propLE' g
  exact ⟨c - b, hc.comp_right hb (fun v hv ↦ by omega) fun v w hv hw ↦ by
    have := (abs_le.mp hw).1; omega⟩

/-- Right-supported maps form a left ideal. -/
lemma comp_left {f : (Lpow l (Y.cz : AddCat)).Mor Z T} (hf : RightSupp f)
    (g : (Lpow l (Y.cz : AddCat)).Mor X Z) : RightSupp (g ≫ f) := by
  obtain ⟨c, hc⟩ := hf
  obtain ⟨b, hb⟩ := exists_propLE' g
  exact ⟨c - b, hc.comp_left hb (fun v hv ↦ by omega) fun v w hv hw ↦ by
    have := (abs_le.mp hw).1; omega⟩

end RightSupp

/-! ### Transfer to `L^{l+1}(C_ℤ Y)` along the old variables -/

lemma extend_chi (X : Lpow l (Y.cz : AddCat)) (p : ℤ → Prop) [DecidablePred p] :
    (Lpow.extend (Y.cz : AddCat) l).map (chi X p) = chi (l := l + 1) X p :=
  Lpow.extend_incl l _

lemma PropLE'.extend {f : (Lpow l (Y.cz : AddCat)).Mor X Z} {b : ℕ} (hf : PropLE' f b) :
    PropLE' (l := l + 1) ((Lpow.extend (Y.cz : AddCat) l).map f) b := fun γ ↦ by
  rw [← Fin.cons_self_tail γ, Lpow.coeff_extend]
  split_ifs
  · exact hf _
  · exact CZ.PropLE.zero b

lemma SuppIn.extend {p : ℤ → Prop} [DecidablePred p] {f : (Lpow l (Y.cz : AddCat)).Mor X Z}
    (hf : SuppIn p f) : SuppIn (l := l + 1) p ((Lpow.extend (Y.cz : AddCat) l).map f) := by
  change chi (l := l + 1) X p ≫ (Lpow.extend _ l).map f ≫ chi (l := l + 1) Z p = _
  rw [← extend_chi X p, ← extend_chi Z p, ← Functor.map_comp, ← Functor.map_comp, hf]

lemma LeftSupp.extend {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : LeftSupp f) :
    LeftSupp (l := l + 1) ((Lpow.extend (Y.cz : AddCat) l).map f) :=
  let ⟨c, hc⟩ := hf; ⟨c, hc.extend⟩

lemma RightSupp.extend {f : (Lpow l (Y.cz : AddCat)).Mor X Z} (hf : RightSupp f) :
    RightSupp (l := l + 1) ((Lpow.extend (Y.cz : AddCat) l).map f) :=
  let ⟨c, hc⟩ := hf; ⟨c, hc.extend⟩

lemma PropLE'.w (n : ℤ) (X : Lpow (l + 1) (Y.cz : AddCat)) :
    PropLE' (Lpow.w l n X) 0 := fun γ ↦ by
  rw [← Fin.cons_self_tail γ, Lpow.coeff_cons, Lpow.w, Lpow.coeff_incl]
  split_ifs
  · rw [Laurent.T, Laurent.coeff_single]
    split_ifs
    · exact CZ.propLE_diagMat _
    · exact CZ.PropLE.zero 0
  · rw [Laurent.coeff_zero]; exact CZ.PropLE.zero 0

/-! ### Lemma H: half-line absorption -/

variable (l) in
/-- **Lemma H** (negative half-line): every Kar object of `L^l 𝒞` on an object supported in a
half-line `(-∞, c]` is absorbed by a free object. -/
theorem karAbsorbs_lpow_of_negHalf {M : Lpow l (Y.cz : AddCat)} (hM : CZ.negHalf Y M)
    {e : (Lpow l (Y.cz : AddCat)).Mor M M} (he : e ≫ e = e) :
    ∃ F : Lpow l (Y.cz : AddCat), KarAbsorbs e F := by
  let ι : (Y.cz.sub (CZ.negHalf Y) : AddCat).carrier ⥤ (Y.cz : AddCat).carrier :=
    (Y.cz.subIncl (CZ.negHalf Y)).F
  let hFF : (Lpow.map l ι).FullyFaithful :=
    Lpow.fullyFaithfulMap l (F := ι) (ObjectProperty.fullyFaithfulι (CZ.negHalf Y))
  let M' : Lpow l (Y.czNeg : AddCat) := (⟨M, hM⟩ : (CZ.negHalf Y).FullSubcategory)
  let e' : (Lpow l (Y.czNeg : AddCat)).Mor M' M' := hFF.preimage e
  have he' : e' ≫ e' = e' := hFF.map_injective (by simp [e', he])
  have h := ((CZ.negSwindle Y).karAbsorbs_lpow l he').map (Lpow.map l ι)
  rw [hFF.map_preimage] at h
  exact ⟨_, h⟩

variable (l) in
/-- **Lemma H** (positive half-line). -/
theorem karAbsorbs_lpow_of_posHalf {M : Lpow l (Y.cz : AddCat)} (hM : CZ.posHalf Y M)
    {e : (Lpow l (Y.cz : AddCat)).Mor M M} (he : e ≫ e = e) :
    ∃ F : Lpow l (Y.cz : AddCat), KarAbsorbs e F := by
  let ι : (Y.cz.sub (CZ.posHalf Y) : AddCat).carrier ⥤ (Y.cz : AddCat).carrier :=
    (Y.cz.subIncl (CZ.posHalf Y)).F
  let hFF : (Lpow.map l ι).FullyFaithful :=
    Lpow.fullyFaithfulMap l (F := ι) (ObjectProperty.fullyFaithfulι (CZ.posHalf Y))
  let M' : Lpow l (Y.czPos : AddCat) := (⟨M, hM⟩ : (CZ.posHalf Y).FullSubcategory)
  let e' : (Lpow l (Y.czPos : AddCat)).Mor M' M' := hFF.preimage e
  have he' : e' ≫ e' = e' := hFF.map_injective (by simp [e', he])
  have h := ((CZ.posSwindle Y).karAbsorbs_lpow l he').map (Lpow.map l ι)
  rw [hFF.map_preimage] at h
  exact ⟨_, h⟩

/-- Free objects of `L^l 𝒞` are absorbed by free objects (Lemma D for `d = 1`, in degree `0`). -/
theorem karAbsorbs_lpow_id (X : Lpow l (Y.cz : AddCat)) :
    ∃ G : Lpow l (Y.cz : AddCat), KarAbsorbs (𝟙 X) G := by
  obtain ⟨G, hG⟩ := CZ.karAbsorbs_id (B := Y) X
  have h := hG.map (Lpow.incl (Y.cz : AddCat) l)
  rw [CategoryTheory.Functor.map_id] at h
  exact ⟨_, h⟩

/-- The restriction `ιE e πE` of an idempotent supported in `p × p` to the cut `X|_p` is
idempotent. -/
lemma cut_restrict_idem {M : Lpow l (Y.cz : AddCat)} {e : (Lpow l (Y.cz : AddCat)).Mor M M}
    (he : e ≫ e = e) (hs : SuppIn p e) :
    ((Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE ≫ e ≫
      (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE) ≫
    ((Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE ≫ e ≫
      (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE) =
    (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE ≫ e ≫
      (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE := by
  have hχ : (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE ≫
      (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE = chi M p := by
    rw [← Functor.map_comp]; rfl
  simp only [assoc]
  rw [reassoc_of% hχ, ← assoc (chi M p), hs.chi_comp, reassoc_of% he]

/-- An idempotent supported in `p × p` is Kar-isomorphic to its restriction to the cut
`X|_p`. -/
def karIsoCut {M : Lpow l (Y.cz : AddCat)} {e : (Lpow l (Y.cz : AddCat)).Mor M M}
    (he : e ≫ e = e) (hs : SuppIn p e) :
    Wall.KarIso e ((Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE ≫ e ≫
      (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE) := by
  have hχ : (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE ≫
      (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE = chi M p := by
    rw [← Functor.map_comp]; rfl
  refine CZ.karIsoOfFactor he (cut_restrict_idem he hs)
    (e ≫ (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).πE)
    ((Lpow.incl (Y.cz : AddCat) l).map (CZ.cut M p).ιE ≫ e) ?_ ?_
  · simp only [assoc]
    rw [reassoc_of% hχ, hs.chi_comp, he]
  · simp only [assoc]
    rw [reassoc_of% he]

/-- **Left-supported idempotents are absorbed** (`blueprint/negK-high.md` §3.6, corollary). -/
theorem karAbsorbs_of_leftSupp {M : Lpow l (Y.cz : AddCat)} {e : (Lpow l (Y.cz : AddCat)).Mor M M}
    (he : e ≫ e = e) (hs : LeftSupp e) : ∃ F : Lpow l (Y.cz : AddCat), KarAbsorbs e F := by
  obtain ⟨c, hc⟩ := hs
  obtain ⟨F, hF⟩ := karAbsorbs_lpow_of_negHalf l (M := (CZ.cut M (· ≤ c)).E)
    ⟨c, fun v hv ↦ CZ.isZero_cut_E M _ (by omega)⟩ (cut_restrict_idem he hc)
  exact ⟨F, hF.of_karIso (karIsoCut he hc)⟩

/-- **Right-supported idempotents are absorbed.** -/
theorem karAbsorbs_of_rightSupp {M : Lpow l (Y.cz : AddCat)}
    {e : (Lpow l (Y.cz : AddCat)).Mor M M} (he : e ≫ e = e) (hs : RightSupp e) :
    ∃ F : Lpow l (Y.cz : AddCat), KarAbsorbs e F := by
  obtain ⟨c, hc⟩ := hs
  obtain ⟨F, hF⟩ := karAbsorbs_lpow_of_posHalf l (M := (CZ.cut M (c ≤ ·)).E)
    ⟨c, fun v hv ↦ CZ.isZero_cut_E M _ (by omega)⟩ (cut_restrict_idem he hc)
  exact ⟨F, hF.of_karIso (karIsoCut he hc)⟩

open ZeroObject

/-- Left-supported idempotents are stably zero. -/
theorem stablyIso_zero_of_leftSupp {M : Lpow l (Y.cz : AddCat)}
    {e : (Lpow l (Y.cz : AddCat)).Mor M M} (he : e ≫ e = e) (hs : LeftSupp e) :
    StablyIso (⟨M, e, he⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 :=
  let ⟨_, hF⟩ := karAbsorbs_of_leftSupp he hs
  StablyIso.of_karAbsorbs (P := ⟨M, e, he⟩) hF

/-- Right-supported idempotents are stably zero. -/
theorem stablyIso_zero_of_rightSupp {M : Lpow l (Y.cz : AddCat)}
    {e : (Lpow l (Y.cz : AddCat)).Mor M M} (he : e ≫ e = e) (hs : RightSupp e) :
    StablyIso (⟨M, e, he⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 :=
  let ⟨_, hF⟩ := karAbsorbs_of_rightSupp he hs
  StablyIso.of_karAbsorbs (P := ⟨M, e, he⟩) hF

end CZ.Lpow

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.NegK.High.Germ
section _Consolidated_005

@[expose] public section

/-!
# The germ lemma (NegKHigh, module N4)

`blueprint/negK-high.md` §3.2 (Lemma G), §7 row N4; review `negK-high-review.md` GAP G1.

**Lemma G** (`germ_left`, `germ_right`).  Let `T` be an object of `L^l(C_ℤ Y)` and `P₁, P₂`
idempotents on `T` with `P₁ - P₂` left-supported (resp. right-supported).  Then
`(T, P₁) ∼ (T, P₂)` (`StablyIso` in `Karoubi (L^l(C_ℤ Y))`).

*Proof* (blueprint §3.2, with the review's fix G1).
1. `u = P₁P₂`, `v = P₂P₁` (operator order).  The Whitehead matrix `w` on `T ⊕ T` and its explicit
   inverse are written in the ring `Matrix (Fin 2) (Fin 2) (Operator T)` (`whitehead`,
   `whiteheadInv`) and transported to `Operator (T ⊕ T)` by the ring hom `matHom` of a bicone.
2. `w·diag(P₂, 1 - P₁) - diag(1, 0)·w = Δ` with `Δ = [[0, P₁DP₁], [-P₂DP₂, 0]]`, `D = P₁ - P₂`
   (`whitehead_mul_diag_sub`).  Hence `E := w diag(P₂, 1 - P₁) w⁻¹` satisfies `E - E₀ = Δ w⁻¹`
   with `E₀ = diag(1, 0)`: its entries are left-supported, so `E - E₀` is supported in some
   `(-∞, c]²` on `T ⊕ T` (pointwise bicone, `chi_biconeOf`).
3. **G1.**  `E` and `E₀` commute with the cut `σ` of `T ⊕ T` at `c` and have the same `U`-part;
   their `E`-parts live on a negative half-line and are absorbed (Lemma H).  So
   `(T ⊕ T, E) ∼ (T ⊕ T, E₀)` by `stablyIso_of_eq_U`, which rests on `karIso_sum_of_comm` (the
   Kar decomposition `(Q, q) ≅ (σ.E, q_E) ⊕ (σ.U, q_U)` extracted from the proof of
   `karAbsorbs_of_splitting`, reproved here).
4. `(T, P₂) ⊕ (T, 1 - P₁) ≅ (T ⊕ T, E) ∼ (T ⊕ T, E₀) ≅ (T, 1) ⊕ (T, 0) ∼ 0`, and cancellation of
   the complement (`StablyIso.of_biprod_complement`) gives `(T, P₂) ∼ (T, P₁)`.

The core (`germ_core`) is stated for an arbitrary support predicate `p`; `germ_left`/`germ_right`
instantiate it with half-lines.  **Lemma G′** (`germ_left'`, `germ_right'`): for idempotents on
different objects `Z, Z'`, retracts of a common object `T`, whose transports to `T` differ by a
left- (right-) supported map; the construction of `T` is left to the application (N8).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

universe v u

/-! ### Kar decomposition along a splitting (review fix G1) -/

section Splitting

variable {V : Type u} [Category.{v} V] [Preadditive V]

/-- The parts `q_E = ιE q πE`, `q_U = ιU q πU` of an endomorphism along a splitting. -/
abbrev _root_.HSFormal.Splitting.partE {Q : V} (σ : Splitting Q) (q : Q ⟶ Q) : σ.E ⟶ σ.E := σ.ιE ≫ q ≫ σ.πE

/-- The `U`-part of an endomorphism along a splitting. -/
abbrev _root_.HSFormal.Splitting.partU {Q : V} (σ : Splitting Q) (q : Q ⟶ Q) : σ.U ⟶ σ.U := σ.ιU ≫ q ≫ σ.πU

/-- **`karIso_sum_of_comm`** (extracted from `karAbsorbs_of_splitting`): an idempotent `q`
commuting with a splitting `Q = E ⊕ U` is the sum of its parts along the splitting bicone, so
`(Q, q) ≅ (E, q_E) ⊕ (U, q_U)` as raw Kar objects. -/
def karIso_sum_of_comm {Q : V} (σ : Splitting Q) {q : Q ⟶ Q} (hq : q ≫ q = q)
    (hc : q ≫ σ.idem = σ.idem ≫ q) :
    Wall.KarIso q (σ.bicone.fst ≫ σ.partE q ≫ σ.bicone.inl +
      σ.bicone.snd ≫ σ.partU q ≫ σ.bicone.inr) :=
  (Wall.KarIso.refl hq).congr rfl (by
    show q = σ.πE ≫ (σ.ιE ≫ q ≫ σ.πE) ≫ σ.ιE + σ.πU ≫ (σ.ιU ≫ q ≫ σ.πU) ≫ σ.ιU
    simp only [assoc]
    exact SplitKar.eq_add_of_comm σ hc)

variable [HasFiniteBiproducts V]

/-- `karIso_sum_of_comm` in `Karoubi V`: `(Q, q) ≅ (E, q_E) ⊞ (U, q_U)`. -/
def karoubiIsoSumOfComm {Q : V} (σ : Splitting Q) {q : Q ⟶ Q} (hq : q ≫ q = q)
    (hc : q ≫ σ.idem = σ.idem ≫ q) :
    (⟨Q, q, hq⟩ : Karoubi V) ≅ (⟨σ.E, σ.partE q, SplitKar.idem_E σ hq hc⟩ : Karoubi V) ⊞
      ⟨σ.U, σ.partU q, SplitKar.idem_U σ hq hc⟩ :=
  karoubiIsoOfKarIso hq _ (karIso_sum_of_comm σ hq hc) ≪≫
    karoubiBiconeIso σ.bicone (SplitKar.idem_E σ hq hc) (SplitKar.idem_U σ hq hc)

open ZeroObject in
/-- **`stablyIso_of_eq_U`** (review fix G1): two idempotents commuting with a splitting, with the
same `U`-part and stably zero `E`-parts, are stably isomorphic. -/
theorem stablyIso_of_eq_U {Q : V} (σ : Splitting Q) {q q' : Q ⟶ Q} (hq : q ≫ q = q)
    (hq' : q' ≫ q' = q') (hc : q ≫ σ.idem = σ.idem ≫ q) (hc' : q' ≫ σ.idem = σ.idem ≫ q')
    (hU : σ.partU q = σ.partU q')
    (hE : StablyIso (⟨σ.E, σ.partE q, SplitKar.idem_E σ hq hc⟩ : Karoubi V) 0)
    (hE' : StablyIso (⟨σ.E, σ.partE q', SplitKar.idem_E σ hq' hc'⟩ : Karoubi V) 0) :
    StablyIso (⟨Q, q, hq⟩ : Karoubi V) ⟨Q, q', hq'⟩ := by
  have h₁ := (StablyIso.of_iso (karoubiIsoSumOfComm σ hq hc)).trans
    ((hE.biprod_right _).trans (StablyIso.zero_biprod _))
  have h₂ := (StablyIso.of_iso (karoubiIsoSumOfComm σ hq' hc')).trans
    ((hE'.biprod_right _).trans (StablyIso.zero_biprod _))
  have hUU : (⟨σ.U, σ.partU q, SplitKar.idem_U σ hq hc⟩ : Karoubi V) =
      ⟨σ.U, σ.partU q', SplitKar.idem_U σ hq' hc'⟩ := by
    simp only [hU]
  rw [hUU] at h₁
  exact h₁.trans h₂.symm

/-- The image of a splitting under an additive functor. -/
@[simps]
def _root_.HSFormal.Splitting.map {W : Type*} [Category W] [Preadditive W] (F : V ⥤ W) [F.Additive] {Q : V}
    (σ : Splitting Q) : Splitting (F.obj Q) where
  E := F.obj σ.E
  U := F.obj σ.U
  ιE := F.map σ.ιE
  πE := F.map σ.πE
  ιU := F.map σ.ιU
  πU := F.map σ.πU
  ιE_πE := by rw [← F.map_comp, σ.ιE_πE, F.map_id]
  ιU_πU := by rw [← F.map_comp, σ.ιU_πU, F.map_id]
  ιE_πU := by rw [← F.map_comp, σ.ιE_πU, F.map_zero]
  ιU_πE := by rw [← F.map_comp, σ.ιU_πE, F.map_zero]
  total := by rw [← F.map_comp, ← F.map_comp, ← F.map_add, σ.total, F.map_id]

omit [HasFiniteBiproducts V] in
lemma _root_.HSFormal.Splitting.map_idem {W : Type*} [Category W] [Preadditive W] (F : V ⥤ W) [F.Additive]
    {Q : V} (σ : Splitting Q) : (σ.map F).idem = F.map σ.idem := by
  rw [Splitting.idem, Splitting.idem, F.map_comp]; rfl

end Splitting

/- An endomorphism written as a hom in the formulae for the Whitehead matrix.
Multiplication follows operator order. -/
section Operator

variable {C : Type u} [Category.{v} C]

/-- Endomorphisms sharing their underlying type with the hom space. -/
@[implicit_reducible] def Operator (X : C) := X ⟶ X

variable {X : C}

instance : Monoid (Operator X) where
  mul f g := g ≫ f
  one := 𝟙 X
  one_mul f := Category.comp_id (show X ⟶ X from f)
  mul_one f := Category.id_comp (show X ⟶ X from f)
  mul_assoc f g h := (Category.assoc (show X ⟶ X from h) g f).symm

theorem Operator.one_def : (1 : Operator X) = 𝟙 X := rfl

variable [Preadditive C]

instance : AddCommGroup (Operator X) := inferInstanceAs (AddCommGroup (X ⟶ X))

instance : Ring (Operator X) where
  zero_mul f := comp_zero
  mul_zero f := zero_comp
  left_distrib f g h := add_comp _ _ _ g h f
  right_distrib f g h := comp_add _ _ _ h f g

end Operator

/-! ### `2 × 2` matrices over a bicone -/

section Matrix

variable {V : Type u} [Category.{v} V] [Preadditive V] {T : V} (b : BinaryBicone T T)

/-- The projections of a bicone on `T ⊕ T`, indexed by `Fin 2`. -/
def bproj : Fin 2 → (b.pt ⟶ T) := ![b.fst, b.snd]

/-- The inclusions of a bicone on `T ⊕ T`, indexed by `Fin 2`. -/
def binc : Fin 2 → (T ⟶ b.pt) := ![b.inl, b.inr]

lemma binc_bproj (i j : Fin 2) :
    binc b i ≫ bproj b j = if i = j then 𝟙 T else 0 := by
  fin_cases i <;> fin_cases j <;> simp [binc, bproj]

/-- The endomorphism of `b.pt = T ⊕ T` with matrix `m` (operator convention: `m i j` maps the
`j`-th summand to the `i`-th; products in `Operator` are `x * y = y ≫ x`). -/
def mat (m : Matrix (Fin 2) (Fin 2) (Operator T)) : Operator b.pt :=
  ∑ i, ∑ j, bproj b j ≫ m i j ≫ binc b i

lemma end_mul_eq {X : V} (x y : Operator X) : x * y = y ≫ x := rfl

lemma end_add_comp {X Z : V} (x y : Operator X) (g : X ⟶ Z) : (x + y) ≫ g = x ≫ g + y ≫ g :=
  Preadditive.add_comp _ _ _ _ _ _

lemma comp_end_add {X Z : V} (g : Z ⟶ X) (x y : Operator X) : g ≫ (x + y) = g ≫ x + g ≫ y :=
  Preadditive.comp_add _ _ _ _ _ _

lemma end_neg_comp {X Z : V} (x : Operator X) (g : X ⟶ Z) : (-x) ≫ g = -(x ≫ g) :=
  Preadditive.neg_comp _ _

lemma comp_end_neg {X Z : V} (g : Z ⟶ X) (x : Operator X) : g ≫ (-x) = -(g ≫ x) :=
  Preadditive.comp_neg _ _

lemma end_sub_comp {X Z : V} (x y : Operator X) (g : X ⟶ Z) : (x - y) ≫ g = x ≫ g - y ≫ g :=
  Preadditive.sub_comp _ _ _

lemma comp_end_sub {X Z : V} (g : Z ⟶ X) (x y : Operator X) : g ≫ (x - y) = g ≫ x - g ≫ y :=
  Preadditive.comp_sub _ _ _

lemma end_zero_comp {X Z : V} (g : X ⟶ Z) : (0 : Operator X) ≫ g = 0 := zero_comp

lemma comp_end_zero {X Z : V} (g : Z ⟶ X) : g ≫ (0 : Operator X) = 0 := comp_zero

lemma mat_add (m n : Matrix (Fin 2) (Fin 2) (Operator T)) : mat b (m + n) = mat b m + mat b n := by
  simp only [mat, Matrix.add_apply, ← Finset.sum_add_distrib]
  exact Finset.sum_congr rfl fun i _ ↦ Finset.sum_congr rfl fun j _ ↦ by
    rw [end_add_comp, comp_add]

lemma mat_zero : mat b 0 = 0 := by
  simp only [mat, Matrix.zero_apply]
  exact Finset.sum_eq_zero fun i _ ↦ Finset.sum_eq_zero fun j _ ↦ by
    rw [end_zero_comp, comp_zero]

lemma mat_mul (m n : Matrix (Fin 2) (Fin 2) (Operator T)) : mat b (m * n) = mat b m * mat b n := by
  rw [end_mul_eq]
  simp only [mat, Fin.sum_univ_two, Matrix.mul_apply, end_mul_eq, end_add_comp, comp_end_add,
    comp_add, assoc, bproj, binc, Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_fin_one, BinaryBicone.inl_fst_assoc, BinaryBicone.inl_snd_assoc,
    BinaryBicone.inr_fst_assoc, BinaryBicone.inr_snd_assoc, zero_comp, comp_zero, add_zero,
    zero_add]
  abel

lemma mat_one (hb : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) : mat b 1 = 1 := by
  rw [Matrix.one_fin_two]
  simp only [mat, Fin.sum_univ_two, bproj, binc, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one,
    end_zero_comp, comp_zero, add_zero, zero_add, Operator.one_def, id_comp]
  exact hb

/-- `mat` as a ring hom `M₂(Operator T) →+* Operator (T ⊕ T)`. -/
def matHom (hb : b.fst ≫ b.inl + b.snd ≫ b.inr = 𝟙 b.pt) :
    Matrix (Fin 2) (Fin 2) (Operator T) →+* Operator b.pt where
  toFun := mat b
  map_one' := mat_one b hb
  map_mul' := mat_mul b
  map_zero' := mat_zero b
  map_add' := mat_add b

lemma mat_fin_two (a₁₁ a₁₂ a₂₁ a₂₂ : Operator T) :
    mat b !![a₁₁, a₁₂; a₂₁, a₂₂] = b.fst ≫ a₁₁ ≫ b.inl + b.snd ≫ a₁₂ ≫ b.inl +
      (b.fst ≫ a₂₁ ≫ b.inr + b.snd ≫ a₂₂ ≫ b.inr) := by
  simp only [mat, Fin.sum_univ_two, bproj, binc, Matrix.of_apply, Matrix.cons_val',
    Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.empty_val', Matrix.cons_val_fin_one]

lemma mat_diag (p q : Operator T) :
    mat b !![p, 0; 0, q] = b.fst ≫ p ≫ b.inl + b.snd ≫ q ≫ b.inr := by
  rw [mat_fin_two, end_zero_comp, end_zero_comp, comp_zero, comp_zero, add_zero, zero_add]

end Matrix

/-! ### The Whitehead matrix -/

section Whitehead

variable {R : Type*} [Ring R]

/-- The Whitehead matrix `E₁₂(u) E₂₁(-v) E₁₂(u) R = [[2u - uvu, uv - 1], [1 - vu, v]]`. -/
def whitehead (u v : R) : Matrix (Fin 2) (Fin 2) R := !![2 * u - u * v * u, u * v - 1; 1 - v * u, v]

/-- Its inverse `[[v, 1 - vu], [uv - 1, 2u - uvu]]`. -/
def whiteheadInv (u v : R) : Matrix (Fin 2) (Fin 2) R :=
  !![v, 1 - v * u; u * v - 1, 2 * u - u * v * u]

lemma whitehead_mul_inv (u v : R) : whitehead u v * whiteheadInv u v = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [whitehead, whiteheadInv, Matrix.mul_apply, Fin.sum_univ_two] <;> noncomm_ring

lemma whitehead_inv_mul (u v : R) : whiteheadInv u v * whitehead u v = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [whitehead, whiteheadInv, Matrix.mul_apply, Fin.sum_univ_two] <;> noncomm_ring

omit [Ring R] in
lemma fin_two_congr {S : Type*} {a b c d a' b' c' d' : S} (h₁ : a = a') (h₂ : b = b')
    (h₃ : c = c') (h₄ : d = d') : !![a, b; c, d] = !![a', b'; c', d'] := by
  rw [h₁, h₂, h₃, h₄]

lemma fin_two_sub (a b c d a' b' c' d' : R) :
    !![a, b; c, d] - !![a', b'; c', d'] = !![a - a', b - b'; c - c', d - d'] := by
  ext i j; fin_cases i <;> fin_cases j <;> rfl

variable {p₁ p₂ : R} (hp₁ : p₁ * p₁ = p₁) (hp₂ : p₂ * p₂ = p₂)

include hp₁ hp₂ in
/-- **The Whitehead identity** (`blueprint/negK-high.md` §3.2, step 2): with `u = p₁p₂`,
`v = p₂p₁`, `w·diag(p₂, 1 - p₁) - diag(1, 0)·w = [[0, p₁dp₁], [-p₂dp₂, 0]]`, `d = p₁ - p₂`. -/
lemma whitehead_mul_diag_sub :
    whitehead (p₁ * p₂) (p₂ * p₁) * !![p₂, 0; 0, 1 - p₁] -
      !![1, 0; 0, 0] * whitehead (p₁ * p₂) (p₂ * p₁) =
      !![0, p₁ * (p₁ - p₂) * p₁; -(p₂ * (p₁ - p₂) * p₂), 0] := by
  have h₁ : ∀ x, p₁ * (p₁ * x) = p₁ * x := fun x ↦ by rw [← mul_assoc, hp₁]
  have h₂ : ∀ x, p₂ * (p₂ * x) = p₂ * x := fun x ↦ by rw [← mul_assoc, hp₂]
  rw [whitehead, Matrix.mul_fin_two, Matrix.mul_fin_two, fin_two_sub]
  refine fin_two_congr ?_ ?_ ?_ ?_ <;>
    simp only [mul_sub, sub_mul, mul_one, one_mul, mul_zero, zero_mul, add_zero, zero_add,
      mul_assoc, two_mul, add_mul, mul_add, hp₁, hp₂, h₁, h₂, neg_sub, sub_self, sub_zero]
  abel

end Whitehead

/-! ### The germ lemma in `L^l(C_ℤ Y)` -/

lemma karoubi_congr {V : Type u} [Category.{v} V] {X : V} {p p' : X ⟶ X} (h : p = p')
    (hp : p ≫ p = p) (hp' : p' ≫ p' = p') : (⟨X, p, hp⟩ : Karoubi V) = ⟨X, p', hp'⟩ := by
  subst h; rfl

namespace CZ.Lpow

variable {Y : InvCat} {l : ℕ}

/-- The pointwise bicone `T ⊕ T` in `C_ℤ Y` (all structure maps diagonal). -/
abbrev baseBicone (T : Y.cz) : BinaryBicone T T :=
  CZ.biconeOf fun v ↦ BinaryBiproduct.bicone (T.obj v) (T.obj v)

lemma baseBicone_total (T : Y.cz) :
    (baseBicone T).fst ≫ (baseBicone T).inl + (baseBicone T).snd ≫ (baseBicone T).inr = 𝟙 _ :=
  IsBilimit.binary_total (CZ.biconeOfIsBilimit fun _ ↦ BinaryBiproduct.isBilimit _ _)

/-- Cuts of the pointwise sum are the sums of the cuts. -/
lemma cut_baseBicone (T : Y.cz) (p : ℤ → Prop) [DecidablePred p] :
    (CZ.cut (baseBicone T).pt p).idem = (baseBicone T).fst ≫ (CZ.cut T p).idem ≫
      (baseBicone T).inl + (baseBicone T).snd ≫ (CZ.cut T p).idem ≫ (baseBicone T).inr := by
  rw [CZ.cut_idem, CZ.cut_idem, CZ.biconeOf_fst, CZ.biconeOf_inl, CZ.biconeOf_snd,
    CZ.biconeOf_inr]
  erw [CZ.diag_comp_diag, CZ.diag_comp_diag, CZ.diag_comp_diag, CZ.diag_comp_diag,
    ← CZ.diag_add]
  refine CZ.diag_ext fun v ↦ ?_
  by_cases hv : p v
  · rw [ite_eq_left hv, ite_eq_left hv]
    change 𝟙 (T.obj v ⊞ T.obj v) = biprod.fst ≫ 𝟙 _ ≫ biprod.inl + biprod.snd ≫ 𝟙 _ ≫ biprod.inr
    rw [id_comp, id_comp]
    exact biprod.total.symm
  · rw [ite_eq_right hv, ite_eq_right hv]
    change (0 : T.obj v ⊞ T.obj v ⟶ _) = biprod.fst ≫ 0 ≫ biprod.inl + biprod.snd ≫ 0 ≫ biprod.inr
    rw [zero_comp, comp_zero, zero_comp, comp_zero]
    exact (add_zero _).symm

/-- The bicone `T ⊕ T` in `L^l(C_ℤ Y)`: the degree-`0` image of the pointwise one. -/
abbrev lBicone (T : Lpow l (Y.cz : AddCat)) : BinaryBicone T T where
  pt := (baseBicone T).pt
  fst := (Lpow.incl (Y.cz : AddCat) l).map (baseBicone T).fst
  snd := (Lpow.incl (Y.cz : AddCat) l).map (baseBicone T).snd
  inl := (Lpow.incl (Y.cz : AddCat) l).map (baseBicone T).inl
  inr := (Lpow.incl (Y.cz : AddCat) l).map (baseBicone T).inr
  inl_fst := by rw [← Functor.map_comp, BinaryBicone.inl_fst]; exact CategoryTheory.Functor.map_id _ _
  inl_snd := by rw [← Functor.map_comp, BinaryBicone.inl_snd]; exact CategoryTheory.Functor.map_zero _ _ _
  inr_fst := by rw [← Functor.map_comp, BinaryBicone.inr_fst]; exact CategoryTheory.Functor.map_zero _ _ _
  inr_snd := by rw [← Functor.map_comp, BinaryBicone.inr_snd]; exact CategoryTheory.Functor.map_id _ _

lemma lBicone_total (T : Lpow l (Y.cz : AddCat)) :
    (lBicone T).fst ≫ (lBicone T).inl + (lBicone T).snd ≫ (lBicone T).inr = 𝟙 _ := by
  rw [← Functor.map_comp, ← Functor.map_comp, ← Functor.map_add, baseBicone_total]
  exact CategoryTheory.Functor.map_id _ _

lemma chi_lBicone (T : Lpow l (Y.cz : AddCat)) (p : ℤ → Prop) [DecidablePred p] :
    chi (lBicone T).pt p = mat (lBicone T) !![chi T p, 0; 0, chi T p] := by
  rw [mat_diag, chi, chi, ← Functor.map_comp, ← Functor.map_comp, ← Functor.map_comp,
    ← Functor.map_comp, ← Functor.map_add, ← cut_baseBicone]

/-- A matrix with entries supported in `p × p` gives a map supported in `p × p`. -/
lemma suppIn_mat {T : Lpow l (Y.cz : AddCat)} {p : ℤ → Prop} [DecidablePred p]
    {m : Matrix (Fin 2) (Fin 2) (Operator T)} (hm : ∀ i j, SuppIn p (m i j)) :
    SuppIn p (mat (lBicone T) m) := by
  let χ : Operator T := chi T p
  have hχ : ∀ i j, χ * m i j * χ = m i j := fun i j ↦ hm i j
  have hm' : !![χ, 0; 0, χ] * m * !![χ, 0; 0, χ] = m := by
    rw [Matrix.eta_fin_two m, Matrix.mul_fin_two, Matrix.mul_fin_two]
    refine fin_two_congr ?_ ?_ ?_ ?_ <;> simpa using hχ _ _
  change chi _ p ≫ mat (lBicone T) m ≫ chi _ p = _
  rw [chi_lBicone]
  have h := congrArg (mat (lBicone T)) hm'
  rw [mat_mul, mat_mul] at h
  exact h

variable {T : Lpow l (Y.cz : AddCat)} {P₁ P₂ : Operator T} (h₁ : P₁ ≫ P₁ = P₁) (h₂ : P₂ ≫ P₂ = P₂)

/-- The matrix `Δ = [[0, P₁dP₁], [-P₂dP₂, 0]]`, `d = P₁ - P₂`. -/
def deltaMat (P₁ P₂ : Operator T) : Matrix (Fin 2) (Fin 2) (Operator T) :=
  !![0, P₁ * (P₁ - P₂) * P₁; -(P₂ * (P₁ - P₂) * P₂), 0]

open ZeroObject in
include h₁ h₂ in
/-- **Germ lemma, core**: if all entries of `Δ w⁻¹` are supported in `p × p` and every Kar object
on the cut `(T ⊕ T)|_p` is stably zero, then `(T, P₁) ∼ (T, P₂)`. -/
theorem germ_core (p : ℤ → Prop) [DecidablePred p]
    (hsupp : ∀ i j, SuppIn p ((deltaMat P₁ P₂ * whiteheadInv (P₁ * P₂) (P₂ * P₁)) i j))
    (habs : ∀ (e : (Lpow l (Y.cz : AddCat)).Mor (CZ.cut (baseBicone T).pt p).E
      (CZ.cut (baseBicone T).pt p).E) (he : e ≫ e = e),
      StablyIso (⟨_, e, he⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0) :
    StablyIso (⟨T, P₁, h₁⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) ⟨T, P₂, h₂⟩ := by
  -- the ring-level data
  have hp₁ : P₁ * P₁ = P₁ := h₁
  have hp₂ : P₂ * P₂ = P₂ := h₂
  set W := whitehead (P₁ * P₂) (P₂ * P₁) with hW
  set Wi := whiteheadInv (P₁ * P₂) (P₂ * P₁) with hWi
  set D₂ : Matrix (Fin 2) (Fin 2) (Operator T) := !![P₂, 0; 0, 1 - P₁] with hD₂
  set E₀ : Matrix (Fin 2) (Fin 2) (Operator T) := !![1, 0; 0, 0] with hE₀
  have hWWi : W * Wi = 1 := whitehead_mul_inv _ _
  have hWiW : Wi * W = 1 := whitehead_inv_mul _ _
  have hD₂D₂ : D₂ * D₂ = D₂ := by
    rw [hD₂, Matrix.mul_fin_two]
    refine fin_two_congr ?_ ?_ ?_ ?_ <;> simp [hp₂, mul_sub, sub_mul, hp₁]
  have hE₀E₀ : E₀ * E₀ = E₀ := by
    rw [hE₀, Matrix.mul_fin_two]
    refine fin_two_congr ?_ ?_ ?_ ?_ <;> simp
  have hEE : (W * D₂ * Wi) * (W * D₂ * Wi) = W * D₂ * Wi := by
    calc (W * D₂ * Wi) * (W * D₂ * Wi) = W * D₂ * (Wi * W) * D₂ * Wi := by noncomm_ring
      _ = W * D₂ * Wi := by rw [hWiW, mul_one, mul_assoc W D₂ D₂, hD₂D₂]
  have hsub : W * D₂ * Wi - E₀ = deltaMat P₁ P₂ * Wi := by
    have := whitehead_mul_diag_sub hp₁ hp₂
    rw [← hW, ← hD₂, ← hE₀] at this
    rw [deltaMat, ← this, sub_mul, mul_assoc E₀, hWWi, mul_one]
  -- transport to `Operator (T ⊕ T)`
  set b := lBicone T with hb
  let φ := matHom b (lBicone_total T)
  have hφ : ∀ m, φ m = mat b m := fun _ ↦ rfl
  set e := φ (W * D₂ * Wi) with he_def
  set e₀ := φ E₀ with he₀_def
  set g := φ (deltaMat P₁ P₂ * Wi) with hg_def
  have he : e ≫ e = e := by
    change e * e = e; rw [he_def, ← map_mul, hEE]
  have he₀ : e₀ ≫ e₀ = e₀ := by
    change e₀ * e₀ = e₀; rw [he₀_def, ← map_mul, hE₀E₀]
  have heg : e = e₀ + g := by
    rw [he_def, he₀_def, hg_def, ← map_add, ← hsub, add_sub_cancel]
  have hg : SuppIn p g := suppIn_mat hsupp
  -- the cut of `T ⊕ T`
  let σ := (CZ.cut (baseBicone T).pt p).map (Lpow.incl (Y.cz : AddCat) l)
  have hσ : σ.idem = chi b.pt p := by
    rw [Splitting.map_idem]; rfl
  have hχE₀ : e₀ ≫ chi b.pt p = chi b.pt p ≫ e₀ := by
    rw [chi_lBicone, he₀_def, hφ, ← end_mul_eq, ← end_mul_eq, ← mat_mul, ← mat_mul, hE₀,
      Matrix.mul_fin_two, Matrix.mul_fin_two]
    congr 1
    refine fin_two_congr ?_ ?_ ?_ ?_ <;> simp
  have hcomm : e ≫ σ.idem = σ.idem ≫ e := by
    rw [hσ, heg, add_comp, comp_add, hχE₀, hg.comp_chi, hg.chi_comp]
  have hcomm₀ : e₀ ≫ σ.idem = σ.idem ≫ e₀ := by rw [hσ, hχE₀]
  have hU : σ.partU e = σ.partU e₀ := by
    have h0 : σ.ιU ≫ g = 0 := by
      rw [← hg.chi_comp, ← hσ, Splitting.idem]
      simp only [← assoc, σ.ιU_πE, zero_comp]
    simp only [Splitting.partU]
    rw [heg, add_comp, comp_add, reassoc_of% h0, zero_comp, add_zero]
  have hEU := stablyIso_of_eq_U σ he he₀ hcomm hcomm₀ hU (habs _ _) (habs _ _)
  -- `(T ⊕ T, e) ≅ (T, P₂) ⊞ (T, 1 - P₁)`
  have hq : ((1 : Operator T) - P₁) ≫ ((1 : Operator T) - P₁) = (1 : Operator T) - P₁ := by
    change (1 - P₁) * (1 - P₁) = 1 - P₁
    rw [mul_sub, sub_mul, sub_mul, hp₁, one_mul, mul_one, one_mul, sub_self, sub_zero]
  have hD₂mat : φ D₂ = b.fst ≫ P₂ ≫ b.inl + b.snd ≫ (1 - P₁) ≫ b.inr := mat_diag b P₂ (1 - P₁)
  have hD₂idem : φ D₂ ≫ φ D₂ = φ D₂ := by
    change φ D₂ * φ D₂ = φ D₂; rw [← map_mul, hD₂D₂]
  have hiso₁ : StablyIso (⟨b.pt, e, he⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier)
      ⟨b.pt, φ D₂, hD₂idem⟩ := by
    refine StablyIso.of_karIso he hD₂idem (CZ.karIsoOfFactor he hD₂idem (φ (D₂ * Wi))
      (φ (W * D₂)) ?_ ?_)
    · change φ (W * D₂) * φ (D₂ * Wi) = e
      rw [← map_mul, he_def]; congr 1
      calc W * D₂ * (D₂ * Wi) = W * (D₂ * D₂) * Wi := by noncomm_ring
        _ = W * D₂ * Wi := by rw [hD₂D₂]
    · change φ (D₂ * Wi) * φ (W * D₂) = φ D₂
      rw [← map_mul]; congr 1
      calc D₂ * Wi * (W * D₂) = D₂ * (Wi * W) * D₂ := by noncomm_ring
        _ = D₂ := by rw [hWiW, mul_one, hD₂D₂]
  have hiso₂ : StablyIso (⟨b.pt, φ D₂, hD₂idem⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier)
      ((⟨T, P₂, h₂⟩ : Karoubi _) ⊞ (⟨T, P₁, h₁⟩ : Karoubi _).complement) := by
    rw [karoubi_congr hD₂mat hD₂idem (bicone_idem b h₂ hq)]
    exact StablyIso.of_iso (karoubiBiconeIso b h₂ hq)
  -- `(T ⊕ T, e₀) ∼ 0`
  have h1 : (1 : Operator T) ≫ (1 : Operator T) = (1 : Operator T) := by
    change (1 : Operator T) * 1 = 1; rw [mul_one]
  have h0 : (0 : Operator T) ≫ (0 : Operator T) = (0 : Operator T) := by
    change (0 : Operator T) * 0 = 0; rw [mul_zero]
  have hE₀mat : e₀ = b.fst ≫ (1 : Operator T) ≫ b.inl + b.snd ≫ (0 : Operator T) ≫ b.inr :=
    mat_diag b 1 0
  have hzero : StablyIso (⟨b.pt, e₀, he₀⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 := by
    rw [karoubi_congr hE₀mat he₀ (bicone_idem b h1 h0)]
    refine (StablyIso.of_iso (karoubiBiconeIso b h1 h0)).trans ?_
    have hfree : StablyIso (⟨T, (1 : Operator T), h1⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 :=
      toKaroubi_stablyIso_zero T
    have hz : StablyIso (⟨T, (0 : Operator T), h0⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 :=
      StablyIso.of_isZero (by
        rw [IsZero.iff_id_eq_zero]; ext; exact rfl) (isZero_zero _)
    exact (hfree.biprod hz).trans (StablyIso.zero_biprod 0)
  -- conclude by cancelling the complement
  have key : StablyIso ((⟨T, P₂, h₂⟩ : Karoubi _) ⊞ (⟨T, P₁, h₁⟩ : Karoubi _).complement) 0 :=
    (hiso₂.symm.trans hiso₁.symm).trans (hEU.trans hzero)
  exact (StablyIso.of_biprod_complement key).symm

omit h₁ h₂ in
lemma LeftSupp.mul_right {x : Operator T} (hx : LeftSupp x) (y : Operator T) : LeftSupp (x * y) :=
  hx.comp_left y

omit h₁ h₂ in
lemma LeftSupp.mul_left (y : Operator T) {x : Operator T} (hx : LeftSupp x) : LeftSupp (y * x) :=
  hx.comp_right y

omit h₁ h₂ in
lemma RightSupp.mul_right {x : Operator T} (hx : RightSupp x) (y : Operator T) : RightSupp (x * y) :=
  hx.comp_left y

omit h₁ h₂ in
lemma RightSupp.mul_left (y : Operator T) {x : Operator T} (hx : RightSupp x) : RightSupp (y * x) :=
  hx.comp_right y

omit h₁ h₂ in
lemma leftSupp_deltaMat_mul (hD : LeftSupp (P₁ - P₂)) (M : Matrix (Fin 2) (Fin 2) (Operator T))
    (i j : Fin 2) : LeftSupp ((deltaMat P₁ P₂ * M) i j) := by
  have hΔ : ∀ i k, LeftSupp (deltaMat P₁ P₂ i k) := by
    intro i k
    fin_cases i <;> fin_cases k
    · exact LeftSupp.zero
    · exact (LeftSupp.mul_left P₁ hD).mul_right P₁
    · exact ((LeftSupp.mul_left P₂ hD).mul_right P₂).neg
    · exact LeftSupp.zero
  rw [Matrix.mul_apply, Fin.sum_univ_two]
  exact ((hΔ i 0).mul_right _).add ((hΔ i 1).mul_right _)

omit h₁ h₂ in
lemma rightSupp_deltaMat_mul (hD : RightSupp (P₁ - P₂)) (M : Matrix (Fin 2) (Fin 2) (Operator T))
    (i j : Fin 2) : RightSupp ((deltaMat P₁ P₂ * M) i j) := by
  have hΔ : ∀ i k, RightSupp (deltaMat P₁ P₂ i k) := by
    intro i k
    fin_cases i <;> fin_cases k
    · exact RightSupp.zero
    · exact (RightSupp.mul_left P₁ hD).mul_right P₁
    · exact ((RightSupp.mul_left P₂ hD).mul_right P₂).neg
    · exact RightSupp.zero
  rw [Matrix.mul_apply, Fin.sum_univ_two]
  exact ((hΔ i 0).mul_right _).add ((hΔ i 1).mul_right _)

end CZ.Lpow

namespace CZ.Lpow

variable {Y : InvCat} {l : ℕ}

/-- **Lemma G (germ lemma, left)** (`blueprint/negK-high.md` §3.2): idempotents `P₁, P₂` on `T`
in `L^l(C_ℤ Y)` whose difference is left-supported define stably isomorphic Kar objects. -/
theorem germ_left {T : Lpow l (Y.cz : AddCat)} {P₁ P₂ : (Lpow l (Y.cz : AddCat)).Mor T T}
    (h₁ : P₁ ≫ P₁ = P₁) (h₂ : P₂ ≫ P₂ = P₂) (hD : LeftSupp (P₁ - P₂)) :
    StablyIso (⟨T, P₁, h₁⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) ⟨T, P₂, h₂⟩ := by
  let Q₁ : Operator T := P₁
  let Q₂ : Operator T := P₂
  have hent := leftSupp_deltaMat_mul (P₁ := Q₁) (P₂ := Q₂) hD (whiteheadInv (Q₁ * Q₂) (Q₂ * Q₁))
  obtain ⟨c, hc⟩ : ∃ c : ℤ, ∀ i j, SuppIn (· ≤ c)
      ((deltaMat Q₁ Q₂ * whiteheadInv (Q₁ * Q₂) (Q₂ * Q₁)) i j) := by
    obtain ⟨c₀₀, h₀₀⟩ := hent 0 0
    obtain ⟨c₀₁, h₀₁⟩ := hent 0 1
    obtain ⟨c₁₀, h₁₀⟩ := hent 1 0
    obtain ⟨c₁₁, h₁₁⟩ := hent 1 1
    refine ⟨max (max c₀₀ c₀₁) (max c₁₀ c₁₁), fun i j ↦ ?_⟩
    fin_cases i <;> fin_cases j
    · exact h₀₀.mono fun v hv ↦ hv.trans ((le_max_left _ _).trans (le_max_left _ _))
    · exact h₀₁.mono fun v hv ↦ hv.trans ((le_max_right _ _).trans (le_max_left _ _))
    · exact h₁₀.mono fun v hv ↦ hv.trans ((le_max_left _ _).trans (le_max_right _ _))
    · exact h₁₁.mono fun v hv ↦ hv.trans ((le_max_right _ _).trans (le_max_right _ _))
  refine germ_core (P₁ := Q₁) (P₂ := Q₂) h₁ h₂ (· ≤ c) hc fun e he ↦ ?_
  obtain ⟨F, hF⟩ := karAbsorbs_lpow_of_negHalf l (M := (CZ.cut (baseBicone T).pt (· ≤ c)).E)
    ⟨c, fun v hv ↦ CZ.isZero_cut_E _ _ (by omega)⟩ he
  exact StablyIso.of_karAbsorbs (P := ⟨_, e, he⟩) hF

/-- **Lemma G (germ lemma, right)**: idempotents `P₁, P₂` on `T` in `L^l(C_ℤ Y)` whose difference
is right-supported define stably isomorphic Kar objects. -/
theorem germ_right {T : Lpow l (Y.cz : AddCat)} {P₁ P₂ : (Lpow l (Y.cz : AddCat)).Mor T T}
    (h₁ : P₁ ≫ P₁ = P₁) (h₂ : P₂ ≫ P₂ = P₂) (hD : RightSupp (P₁ - P₂)) :
    StablyIso (⟨T, P₁, h₁⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) ⟨T, P₂, h₂⟩ := by
  let Q₁ : Operator T := P₁
  let Q₂ : Operator T := P₂
  have hent := rightSupp_deltaMat_mul (P₁ := Q₁) (P₂ := Q₂) hD (whiteheadInv (Q₁ * Q₂) (Q₂ * Q₁))
  obtain ⟨c, hc⟩ : ∃ c : ℤ, ∀ i j, SuppIn (c ≤ ·)
      ((deltaMat Q₁ Q₂ * whiteheadInv (Q₁ * Q₂) (Q₂ * Q₁)) i j) := by
    obtain ⟨c₀₀, h₀₀⟩ := hent 0 0
    obtain ⟨c₀₁, h₀₁⟩ := hent 0 1
    obtain ⟨c₁₀, h₁₀⟩ := hent 1 0
    obtain ⟨c₁₁, h₁₁⟩ := hent 1 1
    refine ⟨min (min c₀₀ c₀₁) (min c₁₀ c₁₁), fun i j ↦ ?_⟩
    fin_cases i <;> fin_cases j
    · exact h₀₀.mono fun v hv ↦ ((min_le_left _ _).trans (min_le_left _ _)).trans hv
    · exact h₀₁.mono fun v hv ↦ ((min_le_left _ _).trans (min_le_right _ _)).trans hv
    · exact h₁₀.mono fun v hv ↦ ((min_le_right _ _).trans (min_le_left _ _)).trans hv
    · exact h₁₁.mono fun v hv ↦ ((min_le_right _ _).trans (min_le_right _ _)).trans hv
  refine germ_core (P₁ := Q₁) (P₂ := Q₂) h₁ h₂ (c ≤ ·) hc fun e he ↦ ?_
  obtain ⟨F, hF⟩ := karAbsorbs_lpow_of_posHalf l (M := (CZ.cut (baseBicone T).pt (c ≤ ·)).E)
    ⟨c, fun v hv ↦ CZ.isZero_cut_E _ _ (by omega)⟩ he
  exact StablyIso.of_karAbsorbs (P := ⟨_, e, he⟩) hF

/-! ### Lemma G′: different objects -/

/-- A Kar object transported along a retraction `i ≫ r = 𝟙`: `(T, r P i) ≅ (Z, P)`. -/
lemma stablyIso_retract {Z T : Lpow l (Y.cz : AddCat)} (i : (Lpow l (Y.cz : AddCat)).Mor Z T)
    (r : (Lpow l (Y.cz : AddCat)).Mor T Z) (hir : i ≫ r = 𝟙 Z)
    {P : (Lpow l (Y.cz : AddCat)).Mor Z Z} (hP : P ≫ P = P) (hQ : (r ≫ P ≫ i) ≫ (r ≫ P ≫ i) =
      r ≫ P ≫ i) :
    StablyIso (⟨T, r ≫ P ≫ i, hQ⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) ⟨Z, P, hP⟩ :=
  StablyIso.of_karIso hQ hP (CZ.karIsoOfFactor hQ hP (r ≫ P) (P ≫ i)
    (by simp only [assoc]; rw [reassoc_of% hP])
    (by simp only [assoc]; rw [reassoc_of% hir, hP]))

lemma retract_idem {Z T : Lpow l (Y.cz : AddCat)} (i : (Lpow l (Y.cz : AddCat)).Mor Z T)
    (r : (Lpow l (Y.cz : AddCat)).Mor T Z) (hir : i ≫ r = 𝟙 Z)
    {P : (Lpow l (Y.cz : AddCat)).Mor Z Z} (hP : P ≫ P = P) :
    (r ≫ P ≫ i) ≫ (r ≫ P ≫ i) = r ≫ P ≫ i := by
  simp only [assoc]; rw [reassoc_of% hir, reassoc_of% hP]

/-- **Lemma G′ (left)** (`blueprint/negK-high.md` §3.2): let `Z, Z'` be retracts of a common
object `T` (`i ≫ r = 𝟙`, `i' ≫ r' = 𝟙`), and `P, P'` idempotents on `Z, Z'` whose transports
`r P i`, `r' P' i'` to `T` differ by a left-supported map.  Then `(Z, P) ∼ (Z', P')`. -/
theorem germ_left' {Z Z' T : Lpow l (Y.cz : AddCat)} (i : (Lpow l (Y.cz : AddCat)).Mor Z T)
    (r : (Lpow l (Y.cz : AddCat)).Mor T Z) (hir : i ≫ r = 𝟙 Z)
    (i' : (Lpow l (Y.cz : AddCat)).Mor Z' T) (r' : (Lpow l (Y.cz : AddCat)).Mor T Z')
    (hir' : i' ≫ r' = 𝟙 Z') {P : (Lpow l (Y.cz : AddCat)).Mor Z Z}
    {P' : (Lpow l (Y.cz : AddCat)).Mor Z' Z'} (hP : P ≫ P = P) (hP' : P' ≫ P' = P')
    (hD : LeftSupp (r ≫ P ≫ i - r' ≫ P' ≫ i')) :
    StablyIso (⟨Z, P, hP⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) ⟨Z', P', hP'⟩ :=
  ((stablyIso_retract i r hir hP (retract_idem i r hir hP)).symm.trans
    (germ_left (retract_idem i r hir hP) (retract_idem i' r' hir' hP') hD)).trans
    (stablyIso_retract i' r' hir' hP' (retract_idem i' r' hir' hP'))

/-- **Lemma G′ (right)**: as `germ_left'`, with a right-supported difference. -/
theorem germ_right' {Z Z' T : Lpow l (Y.cz : AddCat)} (i : (Lpow l (Y.cz : AddCat)).Mor Z T)
    (r : (Lpow l (Y.cz : AddCat)).Mor T Z) (hir : i ≫ r = 𝟙 Z)
    (i' : (Lpow l (Y.cz : AddCat)).Mor Z' T) (r' : (Lpow l (Y.cz : AddCat)).Mor T Z')
    (hir' : i' ≫ r' = 𝟙 Z') {P : (Lpow l (Y.cz : AddCat)).Mor Z Z}
    {P' : (Lpow l (Y.cz : AddCat)).Mor Z' Z'} (hP : P ≫ P = P) (hP' : P' ≫ P' = P')
    (hD : RightSupp (r ≫ P ≫ i - r' ≫ P' ≫ i')) :
    StablyIso (⟨Z, P, hP⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) ⟨Z', P', hP'⟩ :=
  ((stablyIso_retract i r hir hP (retract_idem i r hir hP)).symm.trans
    (germ_right (retract_idem i r hir hP) (retract_idem i' r' hir' hP') hD)).trans
    (stablyIso_retract i' r' hir' hP' (retract_idem i' r' hir' hP'))

end CZ.Lpow

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.NegK.High.Periodize
section _Consolidated_006

@[expose] public section

/-!
# Periodization and Lemma F (NegKHigh, module N5)

`blueprint/negK-high.md` §2 "Periodization", §3.5 (Lemma F), §7 row N5.

* `CZ.periodize Y : L Y ⥤ C_ℤ Y` (`Π_Y`): `M ↦` the constant object `(M)_r`, and
  `(Π f)_{r', r} = coeff_{r' - r} f` (`periodize_map_apply`, `rfl`).  It is additive and faithful,
  and `Π f` has propagation `≤ degBound f` (`propLE_periodize`).  Its `Lpow` lift
  `Lpow.map l (CZ.periodize Y) : L^{l+1} Y ⥤ L^l(C_ℤ Y)` needs no new definition
  (`L^{l+1} Y = L^l (L Y)` is `rfl`).
* **Lemma F** (`CZ.Lpow.stablyIso_zero_periodize_pos`, `karAbsorbs_periodize_pos`): for every Kar
  object `(M, e)` of `L^l(L⁺ Y)`, the periodized face `Π(ι⁺ e)` is stably zero, indeed absorbed
  by a free object of `L^l(C_ℤ Y)`.

*Proof of Lemma F* (a variant of the blueprint's triangular conjugation).  `P = Π(ι⁺ e)` has no
entries from `r ≥ 0` to `r' < 0` (`chi_comp_periodize_comp_chi`).  So `P = P' + c` with
`P' = χ P χ + χ' P χ'` (`χ` the cut at `r ≥ 0`, `χ' = 1 - χ`) idempotent and `c = χ' P χ`
supported near `0`, in particular left-supported.  The germ lemma gives `(M, P) ∼ (M, P')`, and
`P'` is diagonal for the cut, with halves on the two half-lines, absorbed by Lemma H
(`karAbsorbs_of_splitting`).  No explicit conjugation is needed.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

/-! ### The periodization functor `Π_Y : L Y ⥤ C_ℤ Y` -/

namespace CZ

variable (Y : InvCat)

/-- The constant object `(M)_{r ∈ ℤ}` of `C_ℤ Y`. -/
@[instance_reducible]
def periodObj (M : Y) : Y.cz := ⟨fun _ ↦ M⟩

variable {Y}

/-- A bound for the absolute degrees of the monomials of a Laurent morphism. -/
def degBound {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N) : ℕ :=
  (Laurent.support f).sup Int.natAbs

lemma coeff_eq_zero_of_degBound_lt {M N : Laurent (Y : AddCat)}
    {f : (Laurent (Y : AddCat)).Mor M N} {n : ℤ} (h : (degBound f : ℤ) < |n|) :
    Laurent.coeff n f = 0 := by
  by_contra hne
  have h₁ := Finset.le_sup (f := Int.natAbs) (Laurent.mem_support_iff.mpr hne)
  have h₂ : ((n.natAbs : ℕ) : ℤ) = |n| := Int.natCast_natAbs n
  have h₃ : ((n.natAbs : ℕ) : ℤ) ≤ (degBound f : ℤ) := by exact_mod_cast h₁
  omega

lemma support_subset_Icc {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N) :
    Laurent.support f ⊆ Finset.Icc (-(degBound f : ℤ)) (degBound f) := fun n hn ↦ by
  have h₁ := Finset.le_sup (f := Int.natAbs) hn
  have h₂ : ((n.natAbs : ℕ) : ℤ) = |n| := Int.natCast_natAbs n
  have h₃ : ((n.natAbs : ℕ) : ℤ) ≤ (degBound f : ℤ) := by exact_mod_cast h₁
  rw [Finset.mem_Icc]
  constructor <;> [have := neg_abs_le n; have := le_abs_self n] <;> omega

/-- The matrix `(Π f)_{r', r} = coeff_{r' - r} f`. -/
def periodizeMat {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N) :
    Mat (periodObj Y M) (periodObj Y N) :=
  fun r' r ↦ Laurent.coeff (r' - r) f

lemma propLE_periodizeMat {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N) :
    PropLE (periodizeMat f) (degBound f) := fun _ _ h ↦ coeff_eq_zero_of_degBound_lt h

/-- `Π f` as a morphism of `C_ℤ Y`. -/
def periodizeHom {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N) :
    periodObj Y M ⟶ periodObj Y N :=
  ⟨periodizeMat f, degBound f, propLE_periodizeMat f⟩

variable (Y) in
/-- **The periodization `Π_Y : L Y ⥤ C_ℤ Y`**: `M ↦ (M)_r`, `(Π f)_{r', r} = coeff_{r' - r} f`. -/
@[instance_reducible]
def periodize : (Laurent (Y : AddCat)).carrier ⥤ (Y.cz : AddCat).carrier where
  obj M := periodObj Y M
  map f := periodizeHom f
  map_id M := hom_ext fun w v ↦ by
    change Laurent.coeff (w - v) (𝟙 M) = _
    rw [Laurent.coeff_id]
    by_cases h : v = w
    · subst h; rw [ite_eq_left (by ring), id_apply_self]; rfl
    · rw [ite_eq_right (by omega), id_apply_ne _ h]
  map_comp {L M N} f g := hom_ext fun u v ↦ by
    change Laurent.coeff (u - v) (f ≫ g) = (periodizeHom f ≫ periodizeHom g).1 u v
    rw [Laurent.coeff_comp f g _ _ (support_subset_Icc f),
      comp_apply_left (periodizeHom f) (propLE_periodizeMat f)]
    refine Finset.sum_nbij' (fun i ↦ i + v) (fun w ↦ w - v) (fun i hi ↦ ?_) (fun w hw ↦ ?_)
      (fun i _ ↦ by ring) (fun w _ ↦ by ring) (fun i _ ↦ ?_)
    · simp only [Finset.mem_Icc, window] at hi ⊢; omega
    · simp only [Finset.mem_Icc, window] at hw ⊢; omega
    · change Laurent.coeff i f ≫ Laurent.coeff (u - v - i) g =
        Laurent.coeff (i + v - v) f ≫ Laurent.coeff (u - (i + v)) g
      rw [show i + v - v = i by ring, show u - (i + v) = u - v - i by ring]

@[simp] lemma periodize_obj (M : Laurent (Y : AddCat)) : (periodize Y).obj M = periodObj Y M := rfl

lemma periodize_map_apply {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N)
    (r' r : ℤ) : ((periodize Y).map f).1 r' r = Laurent.coeff (r' - r) f := rfl

lemma propLE_periodize {M N : Laurent (Y : AddCat)} (f : (Laurent (Y : AddCat)).Mor M N) :
    PropLE ((periodize Y).map f).1 (degBound f) :=
  propLE_periodizeMat f

instance : (periodize Y).Additive where
  map_add {_ _ f g} := hom_ext fun _ _ ↦ Laurent.coeff_add _ f g

instance : (periodize Y).Faithful where
  map_injective {M N f g} h := Laurent.ext fun n ↦ by
    have := congrArg (fun φ : periodObj Y M ⟶ periodObj Y N ↦ φ.1 n 0) h
    simpa [periodize_map_apply] using this

/-- **No entries from `r ≥ 0` to `r' < 0`** for `Π g`, `g` without negative coefficients. -/
lemma cut_comp_periodize_comp_cut {M N : Laurent (Y : AddCat)}
    (g : (Laurent (Y : AddCat)).Mor M N) (hg : ∀ n < 0, Laurent.coeff n g = 0) :
    (cut (periodObj Y M) (0 ≤ ·)).idem ≫ (periodize Y).map g ≫
      (cut (periodObj Y N) (· < 0)).idem = 0 := by
  rw [← assoc]
  refine hom_ext fun w v ↦ ?_
  rw [cut_idem, cut_idem, comp_diag_apply, diag_comp_apply, zero_apply]
  by_cases hv : 0 ≤ v
  · by_cases hw : w < 0
    · rw [periodize_map_apply, hg _ (by omega), comp_zero, zero_comp]
    · rw [ite_eq_right hw, comp_zero]
  · rw [ite_eq_right hv, zero_comp, zero_comp]

lemma cut_add_cut (X : Y.cz) :
    (cut X (0 ≤ ·)).idem + (cut X (· < 0)).idem = 𝟙 X := by
  rw [cut_idem, cut_idem, ← diag_add, ← diag_id]
  exact diag_ext fun v ↦ by by_cases h : 0 ≤ v <;> simp [h, not_lt.mpr, lt_of_not_ge]

lemma cut_comp_cut (X : Y.cz) :
    (cut X (0 ≤ ·)).idem ≫ (cut X (· < 0)).idem = 0 := by
  rw [cut_idem, cut_idem, diag_comp_diag, ← diag_zero]
  exact diag_ext fun v ↦ by by_cases h : 0 ≤ v <;> simp [h, not_lt.mpr, lt_of_not_ge]

end CZ

/-! ### Lemma F -/

namespace CZ.Lpow

variable {Y : InvCat} {l : ℕ}

/-- `Π(ι⁺ e)` in `L^l(C_ℤ Y)`, for `e` in `L^l(L⁺ Y)`. -/
abbrev periodizePos {M N : Lpow l (LaurentPos (Y : AddCat))}
    (e : (Lpow l (LaurentPos (Y : AddCat))).Mor M N) : (Lpow l (Y.cz : AddCat)).Mor
      ((CZ.periodize Y).obj M) ((CZ.periodize Y).obj N) :=
  (Lpow.map l (CZ.periodize Y)).map ((Lpow.map l (LaurentPos.incl (Y : AddCat))).map e)

lemma chi_comp_periodizePos_comp_chi {M N : Lpow l (LaurentPos (Y : AddCat))}
    (e : (Lpow l (LaurentPos (Y : AddCat))).Mor M N) :
    chi ((CZ.periodize Y).obj M) (0 ≤ ·) ≫ periodizePos e ≫
      chi ((CZ.periodize Y).obj N) (· < 0) = 0 :=
  Lpow.ext fun γ ↦ by
    unfold periodizePos
    rw [chi, chi, Lpow.coeff_incl_comp, Lpow.coeff_comp_incl, Lpow.coeff_map (CZ.periodize Y),
      Lpow.coeff_map (LaurentPos.incl (Y : AddCat)), Lpow.coeff_zero]
    exact CZ.cut_comp_periodize_comp_cut _ fun n hn ↦ LaurentPos.coeff_incl_map_neg _ hn

open ZeroObject in
/-- **Lemma F** (`blueprint/negK-high.md` §3.5): for every Kar object `(M, e)` of `L^l(L⁺ Y)`, the
periodized face `Π(ι⁺ e)` is stably zero in `Karoubi (L^l(C_ℤ Y))`. -/
theorem stablyIso_zero_periodize_pos {M : Lpow l (LaurentPos (Y : AddCat))}
    {e : (Lpow l (LaurentPos (Y : AddCat))).Mor M M} (he : e ≫ e = e) :
    StablyIso (⟨_, periodizePos e, by rw [← Functor.map_comp, ← Functor.map_comp, he]⟩ :
      Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 := by
  set X : Lpow l (Y.cz : AddCat) := (CZ.periodize Y).obj M with hX
  set P : Operator X := periodizePos e with hP_def
  have hP : P ≫ P = P := by rw [hP_def, ← Functor.map_comp, ← Functor.map_comp, he]
  let ι := Lpow.incl (Y.cz : AddCat) l
  -- the cut idempotents, in `Operator X`
  set x : Operator X := chi X (0 ≤ ·) with hx_def
  set y : Operator X := chi X (· < 0) with hy_def
  have hy : y = 1 - x := by
    rw [eq_sub_iff_add_eq, add_comm, hx_def, hy_def, chi, chi, ← Functor.map_add, CZ.cut_add_cut]
    exact ι.map_id _
  have hxx : x * x = x := chi_idem _ X
  have htri : (1 - x) * P * x = 0 := by
    rw [← hy]
    exact chi_comp_periodizePos_comp_chi e
  have hPP : P * P = P := hP
  -- `P' = xPx + (1-x)P(1-x)`
  set P' : Operator X := x * P * x + (1 - x) * P * (1 - x) with hP'_def
  have hA : x * P * x * (x * P * x) = x * P * x := by
    calc x * P * x * (x * P * x) = x * P * (x * x) * P * x := by noncomm_ring
      _ = x * P * x * P * x := by rw [hxx]
      _ = x * (P * P) * x - x * P * ((1 - x) * P * x) := by noncomm_ring
      _ = x * P * x := by rw [htri, hPP, mul_zero, sub_zero]
  have hDd : (1 - x) * P * (1 - x) * ((1 - x) * P * (1 - x)) = (1 - x) * P * (1 - x) := by
    calc (1 - x) * P * (1 - x) * ((1 - x) * P * (1 - x))
        = (1 - x) * (P * P) * (1 - x) - (1 - x) * P * ((x - x * x) * P) * (1 - x) -
            ((1 - x) * P * x) * P * (1 - x) := by noncomm_ring
      _ = (1 - x) * P * (1 - x) := by
          simp only [htri, hPP, hxx, sub_self, zero_mul, mul_zero, sub_zero]
  have hAD : x * P * x * ((1 - x) * P * (1 - x)) = 0 := by
    calc x * P * x * ((1 - x) * P * (1 - x)) = x * P * (x - x * x) * P * (1 - x) := by
          noncomm_ring
      _ = 0 := by rw [hxx, sub_self, mul_zero, zero_mul, zero_mul]
  have hDA : (1 - x) * P * (1 - x) * (x * P * x) = 0 := by
    calc (1 - x) * P * (1 - x) * (x * P * x) = (1 - x) * P * (x - x * x) * P * x := by
          noncomm_ring
      _ = 0 := by rw [hxx, sub_self, mul_zero, zero_mul, zero_mul]
  have hP'P' : P' * P' = P' := by
    rw [hP'_def, mul_add, add_mul, add_mul, hA, hDd, hAD, hDA, add_zero, zero_add]
  have hP'i : P' ≫ P' = P' := hP'P'
  -- `P - P' = x P (1 - x)` is left-supported
  have hdiff : P - P' = x * P * (1 - x) := by
    have h : P = (x + (1 - x)) * P * (x + (1 - x)) := by noncomm_ring
    conv_lhs => rw [h]
    rw [hP'_def]
    calc (x + (1 - x)) * P * (x + (1 - x)) - (x * P * x + (1 - x) * P * (1 - x))
        = x * P * (1 - x) + (1 - x) * P * x := by noncomm_ring
      _ = x * P * (1 - x) := by rw [htri, add_zero]
  have hleft : LeftSupp (P - P') := by
    rw [hdiff]
    have h1 : LeftSupp ((1 : Operator X) - x) := by
      rw [← hy]
      exact ⟨-1, (by rw [SuppIn, chi_idem, chi_idem] :
        SuppIn (· < 0) (chi X (· < 0))).mono fun v hv ↦ by omega⟩
    exact h1.comp_right (P ≫ x)
  have hstep := germ_left hP hP'i hleft
  -- `(X, P')` is absorbed: it is diagonal for the cut at `0`
  let σ := (CZ.cut X (0 ≤ ·)).map ι
  have hσ : σ.idem = x := by rw [Splitting.map_idem]; rfl
  have hxP' : x * P' = x * P * x := by
    rw [hP'_def]
    calc x * (x * P * x + (1 - x) * P * (1 - x))
        = (x * x) * P * x + (x - x * x) * P * (1 - x) := by noncomm_ring
      _ = x * P * x := by rw [hxx, sub_self, zero_mul, zero_mul, add_zero]
  have hP'x : P' * x = x * P * x := by
    rw [hP'_def]
    calc (x * P * x + (1 - x) * P * (1 - x)) * x
        = x * P * (x * x) + (1 - x) * P * (x - x * x) := by noncomm_ring
      _ = x * P * x := by rw [hxx, sub_self, mul_zero, add_zero]
  have hc : P' ≫ σ.idem = σ.idem ≫ P' := by
    rw [hσ]
    change x * P' = P' * x
    rw [hxP', hP'x]
  obtain ⟨F₁, hF₁⟩ := karAbsorbs_lpow_of_posHalf l (M := (CZ.cut X (0 ≤ ·)).E)
    ⟨0, fun v hv ↦ CZ.isZero_cut_E _ _ (by omega)⟩ (SplitKar.idem_E σ hP'i hc)
  obtain ⟨F₂, hF₂⟩ := karAbsorbs_lpow_of_negHalf l (M := (CZ.cut X (0 ≤ ·)).U)
    ⟨-1, fun v hv ↦ CZ.isZero_cut_U _ _ (by omega)⟩ (SplitKar.idem_U σ hP'i hc)
  exact hstep.trans (StablyIso.of_karAbsorbs (P := ⟨X, P', hP'i⟩)
    (karAbsorbs_of_splitting σ hc hF₁ hF₂))

/-- **Lemma F, absorbing form**: `Π(ι⁺ e)` is absorbed by a free object of `L^l(C_ℤ Y)`. -/
theorem karAbsorbs_periodize_pos {M : Lpow l (LaurentPos (Y : AddCat))}
    {e : (Lpow l (LaurentPos (Y : AddCat))).Mor M M} (he : e ≫ e = e) :
    ∃ F : Lpow l (Y.cz : AddCat), KarAbsorbs (periodizePos e) F := by
  have hP : periodizePos e ≫ periodizePos e = periodizePos e := by
    rw [← Functor.map_comp, ← Functor.map_comp, he]
  obtain ⟨F, F', h⟩ := (stablyIso_zero_iff _).mp (stablyIso_zero_periodize_pos he)
  obtain ⟨G, hG⟩ := karAbsorbs_lpow_id F
  obtain ⟨G', hG'⟩ := karAbsorbs_lpow_id F'
  exact ⟨_, karAbsorbs_of_karStablyFree hP h hG hG'⟩

end CZ.Lpow

end

end HSFormal.LTheory

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.NegK.High.BassStatement
section _Consolidated_007

@[expose] public section

/-!
# Theorem B: the statement (NegKHigh, controlled Bass splitting)

`blueprint/negK-high.md` §3.1.

**Theorem B.**  Let `Y` be an `InvCat`, `l ≥ 0`, `X` an object of `L^l(C_ℤ Y)` and `p` an
idempotent on `X`.  Then there is a Kar object `E` of `L^{l+1} Y = L^l(L Y)` with
`(X, p) ∼ Π(E)` in `Karoubi (L^l(C_ℤ Y))`, where `Π = L^l(Π_Y)` periodizes the newest Laurent
variable into the `C_ℤ` coordinate (`CZ.periodize`).

The witness of the proof is the blueprint's explicit symbol: with `h = χ_{s ≥ 0}`, `q = 1 - p`,
`b` a propagation bound of `p` and `W = [-2b, 2b]`,
`E = (X_W, χ_W (h + (w - 1)·phq + (w⁻¹ - 1)·qhp) χ_W)` (collapsed along `W`).  The statement
records only its existence, which is all the induction (`V(m, l) ⇐ V(m - 1, l + 1)`, §5) uses.

`stablyIso_zero_of_theoremB`: with Theorem B, stable freeness in `L^{l+1} Y` gives stable freeness
in `L^l(C_ℤ Y)` (the induction step).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

/-- **Theorem B (controlled Bass splitting)**, `blueprint/negK-high.md` §3.1: every Kar object
`(X, p)` of `L^l(C_ℤ Y)` is stably isomorphic to the periodization `Π(E)` of a Kar object `E` of
`L^{l+1} Y`. -/
def TheoremBStatement : Prop :=
  ∀ (Y : InvCat) (l : ℕ) (X : Lpow l (Y.cz : AddCat)) (p : (Lpow l (Y.cz : AddCat)).Mor X X)
    (hp : p ≫ p = p), ∃ E : Karoubi (Lpow (l + 1) (Y : AddCat)).carrier,
      StablyIso (⟨X, p, hp⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier)
        ((karoubiMap (Lpow.map l (CZ.periodize Y))).obj E)

open ZeroObject in
/-- `Π` maps stably zero Kar objects to stably zero ones. -/
lemma stablyIso_zero_periodize {Y : InvCat} {l : ℕ}
    {E : Karoubi (Lpow (l + 1) (Y : AddCat)).carrier} (hE : StablyIso E 0) :
    StablyIso ((karoubiMap (Lpow.map l (CZ.periodize Y))).obj E) 0 :=
  (hE.map (Lpow.map l (CZ.periodize Y))).trans
    (StablyIso.of_isZero (Functor.map_isZero _ (isZero_zero _)) (isZero_zero _))

open ZeroObject in
/-- **The induction step** (`blueprint/negK-high.md` §5): under Theorem B, if every Kar object of
`L^{l+1} Y` produced by Theorem B is stably zero, so is `(X, p)`. -/
lemma stablyIso_zero_of_theoremB (hB : TheoremBStatement) {Y : InvCat} {l : ℕ}
    (hV : ∀ E : Karoubi (Lpow (l + 1) (Y : AddCat)).carrier, StablyIso E 0)
    {X : Lpow l (Y.cz : AddCat)} (p : (Lpow l (Y.cz : AddCat)).Mor X X) (hp : p ≫ p = p) :
    StablyIso (⟨X, p, hp⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier) 0 :=
  let ⟨E, hE⟩ := hB Y l X p hp
  hE.trans (stablyIso_zero_periodize (hV E))

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.NegK.High.CornerPZ
section _Consolidated_008

@[expose] public section

/-!
# Theorem B, part 1: the window corner (NegKHigh)

`blueprint/negK-high.md` §3.1 (Theorem B), the one-dimensional `P_Z` variant of
`blueprint/negK-high-review.md` (replacing N6 `Corner` / N7 `Regroup`).

For a bounded object `Z` of `C_ℤ Y` (`Y.czBdd`) with window sum `ΣZ = ⊕_u Z_u`
(`CZ.Window.pt`), let `C = (ΣZ)_{r ∈ ℤ}` be the constant object (`CZ.periodObj`).

* `CZ.Corner.U Z j : C ⟶ Z` reads the copy of `ΣZ` at `r = j` and unfolds it along `Z`
  (entries `[v = j] π_w`); `CZ.Corner.Us Z j : Z ⟶ C` is its dual (entries `[w = j] ι_v`).
  `Us j ≫ U k = [j = k]`, and the cuts of `C` act on them by `[j ∈ cut]`.
* **Periodic maps.**  For `M : C ⟶ C` with entries `M_{w v} = Σ(g_{w - v})` for a finitely
  supported family `g : ℤ → (Z ⟶ Z)` (e.g. `M = Π(Σ ĝ)` for a Laurent morphism `ĝ` of
  `L(C_ℤ^{bdd} Y)`): `M ≫ U j = ∑ₙ U (j - n) ≫ gₙ`, `Us j ≫ M = ∑ₙ gₙ ≫ Us (j + n)`, and, for
  `g` supported in `{-1, 0, 1}`, the corners of `M` across the cut at `1/2` are
  `U 1 ≫ g₋₁ ≫ Us 0` and `U 0 ≫ g₁ ≫ Us 1`.
* **Lift to `L^l`** (`perSum_comp_U`, `Us_comp_perSum`, `chi_comp_perSum_comp_chi_pos_neg/neg_pos`):
  the same relations for `Π(Σ P) = perSum P` (`P` in `L^{l+1}(C_ℤ^{bdd} Y)`), in terms of the
  `w`-coefficients `Fₙ` of `P` (`coeff (n :: α) P = coeff α Fₙ`).
* **Symbols** `symb f₀ f₁ f₋₁ = f₀ + f₁ w + f₋₁ w⁻¹` in `L^{l+1}(C_ℤ Y)` (`ext` = old variables),
  their coefficients and products; the window `[-a, a]` (`win`, `winObj`), the restriction
  `winRes` and its lift `bddRes` to `L^{l+1}(C_ℤ^{bdd} Y)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

universe v u

namespace Lpow

variable {D : AddCat.{v, u}}

/-- The coefficients of `ext f ≫ wᵐ` in `L^{l+1} D`. -/
lemma coeff_extend_comp_w {l : ℕ} {X Z : Lpow l D} (n m : ℤ) (α : Fin l → ℤ)
    (f : (Lpow l D).Mor X Z) :
    coeff (Fin.cons n α : Fin (l + 1) → ℤ) ((extend D l).map f ≫ w l m Z) =
      if m = n then coeff α f else 0 := by
  rw [coeff_cons, w, coeff_comp_incl (D := Laurent D), coeff_map,
    ← Laurent.single_eq_incl_comp_T, Laurent.coeff_single]

end Lpow

namespace CZ.Corner

open CZ.Window

variable {Y : InvCat} (Z : Y.czBdd)

/-- The propagation bound of the column maps `U j`. -/
def ubound (j : ℤ) : ℕ := (hi Z - j).toNat + (j - lo Z).toNat

lemma abs_le_ubound {j w : ℤ} (hw : lo Z ≤ w ∧ w ≤ hi Z) : |w - j| ≤ (ubound Z j : ℤ) := by
  rw [abs_le]; unfold ubound; constructor <;> omega

/-- The matrix of `U j`: `[v = j] π_w`. -/
def Umat (j : ℤ) : Mat (periodObj Y (pt Z)) Z.obj := fun w v ↦ if v = j then π Z w else 0

lemma propLE_Umat (j : ℤ) : PropLE (Umat Z j) (ubound Z j) := fun w v h ↦ by
  unfold Umat
  split_ifs with hv
  · subst hv
    by_cases hw : lo Z ≤ w ∧ w ≤ hi Z
    · exact absurd h (not_lt.mpr (abs_le_ubound Z hw))
    · exact (isZero_of_not_mem Z hw).eq_of_tgt _ _
  · rfl

/-- `U j : C ⟶ Z`: the copy of `ΣZ` at `r = j`, unfolded along `Z`. -/
def U (j : ℤ) : periodObj Y (pt Z) ⟶ Z.obj := homMk (Umat Z j) _ (propLE_Umat Z j)

lemma U_apply (j w v : ℤ) : (U Z j).1 w v = if v = j then π Z w else 0 := rfl

/-- The matrix of `Us j`: `[w = j] ι_v`. -/
def Usmat (j : ℤ) : Mat Z.obj (periodObj Y (pt Z)) := fun w v ↦ if w = j then ι Z v else 0

lemma propLE_Usmat (j : ℤ) : PropLE (Usmat Z j) (ubound Z j) := fun w v h ↦ by
  unfold Usmat
  split_ifs with hw
  · subst hw
    by_cases hv : lo Z ≤ v ∧ v ≤ hi Z
    · exact absurd h (not_lt.mpr (by rw [abs_sub_comm]; exact abs_le_ubound Z hv))
    · exact (isZero_of_not_mem Z hv).eq_of_src _ _
  · rfl

/-- `Us j : Z ⟶ C`: `Z` folded into the copy of `ΣZ` at `r = j`. -/
def Us (j : ℤ) : Z.obj ⟶ periodObj Y (pt Z) := homMk (Usmat Z j) _ (propLE_Usmat Z j)

lemma Us_apply (j w v : ℤ) : (Us Z j).1 w v = if w = j then ι Z v else 0 := rfl

/-! ### Entries of composites -/

lemma comp_U_apply {T : Y.cz} (f : T ⟶ periodObj Y (pt Z)) (j w v : ℤ) :
    (f ≫ U Z j).1 w v = f.1 j v ≫ π Z w := by
  rw [CZ.comp_apply, finsum_eq_single _ j fun x hx ↦ by rw [U_apply, ite_eq_right hx, comp_zero],
    U_apply, ite_eq_left rfl]

lemma Us_comp_apply {T : Y.cz} (f : periodObj Y (pt Z) ⟶ T) (j w v : ℤ) :
    (Us Z j ≫ f).1 w v = ι Z v ≫ f.1 w j := by
  rw [CZ.comp_apply, finsum_eq_single _ j fun x hx ↦ by rw [Us_apply, ite_eq_right hx, zero_comp],
    Us_apply, ite_eq_left rfl]

lemma U_comp_apply {T : Y.cz} (φ : Z.obj ⟶ T) (j w v : ℤ) :
    (U Z j ≫ φ).1 w v = if v = j then ∑ x ∈ supp Z, π Z x ≫ φ.1 w x else 0 := by
  rw [CZ.comp_apply]
  split_ifs with hv
  · rw [finsum_eq_sum_of_support_subset _ (s := supp Z) fun x hx ↦ Finset.mem_coe.2
      (by_contra fun hx' ↦ (Function.mem_support.1 hx) (by
        rw [U_apply, ite_eq_left hv, (isZero_of_not_mem_supp Z hx').eq_of_tgt (π Z x) 0,
          zero_comp]))]
    exact Finset.sum_congr rfl fun x _ ↦ by rw [U_apply, ite_eq_left hv]
  · exact finsum_eq_zero_of_forall_eq_zero fun x ↦ by rw [U_apply, ite_eq_right hv, zero_comp]

lemma comp_Us_apply {T : Y.cz} (φ : T ⟶ Z.obj) (j w v : ℤ) :
    (φ ≫ Us Z j).1 w v = if w = j then ∑ y ∈ supp Z, φ.1 y v ≫ ι Z y else 0 := by
  rw [CZ.comp_apply]
  split_ifs with hw
  · rw [finsum_eq_sum_of_support_subset _ (s := supp Z) fun y hy ↦ Finset.mem_coe.2
      (by_contra fun hy' ↦ (Function.mem_support.1 hy) (by
        rw [Us_apply, ite_eq_left hw, (isZero_of_not_mem_supp Z hy').eq_of_src (ι Z y) 0,
          comp_zero]))]
    exact Finset.sum_congr rfl fun y _ ↦ by rw [Us_apply, ite_eq_left hw]
  · exact finsum_eq_zero_of_forall_eq_zero fun y ↦ by rw [Us_apply, ite_eq_right hw, comp_zero]

lemma U_comp_comp_Us_apply {g : Z ⟶ Z} {φ : Z.obj ⟶ Z.obj} (hgφ : g.hom = φ) (j k w v : ℤ) :
    (U Z j ≫ φ ≫ Us Z k).1 w v = if v = j ∧ w = k then sumHom g else 0 := by
  rw [U_comp_apply]
  by_cases hv : v = j
  · rw [ite_eq_left hv]
    by_cases hw : w = k
    · rw [ite_eq_left (show v = j ∧ w = k from ⟨hv, hw⟩), sumHom, hgφ]
      refine Finset.sum_congr rfl fun x _ ↦ ?_
      rw [comp_Us_apply, ite_eq_left hw, comp_sum]
    · rw [ite_eq_right (show ¬(v = j ∧ w = k) from fun h ↦ hw h.2)]
      exact Finset.sum_eq_zero fun x _ ↦ by rw [comp_Us_apply, ite_eq_right hw, comp_zero]
  · rw [ite_eq_right hv, ite_eq_right (show ¬(v = j ∧ w = k) from fun h ↦ hv h.1)]

/-! ### Relations -/

lemma Us_comp_U (j k : ℤ) : Us Z j ≫ U Z k = if j = k then 𝟙 Z.obj else 0 := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [Us_comp_apply, U_apply]
  by_cases hjk : j = k
  · rw [ite_eq_left hjk, ite_eq_left hjk]
    by_cases hvw : v = w
    · subst hvw; rw [ι_π_self, id_apply_self]
    · rw [ι_π_ne Z hvw, id_apply_ne _ hvw]
  · rw [ite_eq_right hjk, ite_eq_right hjk, comp_zero]; rfl

lemma Us_comp_U_self (j : ℤ) : Us Z j ≫ U Z j = 𝟙 Z.obj := by
  rw [Us_comp_U, ite_eq_left rfl]

lemma cut_comp_U (P : ℤ → Prop) [DecidablePred P] (k : ℤ) :
    (cut (periodObj Y (pt Z)) P).idem ≫ U Z k = if P k then U Z k else 0 := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [cut_idem, diag_comp_apply, U_apply]
  by_cases hv : v = k
  · subst hv
    by_cases hP : P v
    · rw [ite_eq_left hP, ite_eq_left hP, ite_eq_left rfl, id_comp, U_apply, ite_eq_left rfl]
    · rw [ite_eq_right hP, ite_eq_right hP, zero_comp]; rfl
  · rw [ite_eq_right hv, comp_zero]
    split_ifs
    · rw [U_apply, ite_eq_right hv]
    · rfl

lemma Us_comp_cut (P : ℤ → Prop) [DecidablePred P] (k : ℤ) :
    Us Z k ≫ (cut (periodObj Y (pt Z)) P).idem = if P k then Us Z k else 0 := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [cut_idem, comp_diag_apply, Us_apply]
  by_cases hw : w = k
  · subst hw
    by_cases hP : P w
    · rw [ite_eq_left hP, ite_eq_left hP, ite_eq_left rfl, comp_id, Us_apply, ite_eq_left rfl]
    · rw [ite_eq_right hP, ite_eq_right hP, comp_zero]; rfl
  · rw [ite_eq_right hw, zero_comp]
    split_ifs
    · rw [Us_apply, ite_eq_right hw]
    · rfl

/-! ### Periodic maps -/

lemma sumHom_zero' : sumHom (0 : Z ⟶ Z) = 0 := (sumF Y).F.map_zero Z Z

section Periodic

variable {Z} {M : periodObj Y (pt Z) ⟶ periodObj Y (pt Z)} {g : ℤ → (Z ⟶ Z)}
  {φ : ℤ → (Z.obj ⟶ Z.obj)} (hM : ∀ w v, M.1 w v = sumHom (g (w - v)))
  (hgφ : ∀ n, (g n).hom = φ n)
include hM hgφ

/-- `M ≫ U j = ∑ₙ U (j - n) ≫ φₙ`. -/
lemma comp_U_eq (S : Finset ℤ) (hS : ∀ n ∉ S, g n = 0) (j : ℤ) :
    M ≫ U Z j = ∑ n ∈ S, U Z (j - n) ≫ φ n := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [comp_U_apply, hM, CZ.sum_apply]
  refine Eq.trans ?_ (Finset.sum_congr rfl fun n _ ↦ (U_comp_apply Z (φ n) (j - n) w v).symm)
  by_cases hn : j - v ∈ S
  · rw [Finset.sum_eq_single (j - v) (fun n _ hne ↦ ite_eq_right (by omega))
      (fun h ↦ absurd hn h), ite_eq_left (show v = j - (j - v) by ring), sumHom_π, hgφ]
  · rw [hS _ hn, sumHom_zero', zero_comp]
    refine (Finset.sum_eq_zero fun n hnS ↦ ite_eq_right fun h ↦ hn ?_).symm
    rwa [h, sub_sub_cancel]

/-- `Us j ≫ M = ∑ₙ φₙ ≫ Us (j + n)`. -/
lemma Us_comp_eq (S : Finset ℤ) (hS : ∀ n ∉ S, g n = 0) (j : ℤ) :
    Us Z j ≫ M = ∑ n ∈ S, φ n ≫ Us Z (j + n) := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [Us_comp_apply, hM, CZ.sum_apply]
  refine Eq.trans ?_ (Finset.sum_congr rfl fun n _ ↦ (comp_Us_apply Z (φ n) (j + n) w v).symm)
  by_cases hn : w - j ∈ S
  · rw [Finset.sum_eq_single (w - j) (fun n _ hne ↦ ite_eq_right (by omega))
      (fun h ↦ absurd hn h), ite_eq_left (show w = j + (w - j) by ring), ι_sumHom, hgφ]
  · rw [hS _ hn, sumHom_zero', comp_zero]
    refine (Finset.sum_eq_zero fun n hnS ↦ ite_eq_right fun h ↦ hn ?_).symm
    rwa [h, add_sub_cancel_left]

variable (hg : ∀ n, n < -1 ∨ 1 < n → g n = 0)
include hg

/-- The corner of `M` from `r ≥ 1` to `r ≤ 0`: `U 1 ≫ φ₋₁ ≫ Us 0`. -/
lemma cut_comp_comp_cut_pos_neg :
    (cut (periodObj Y (pt Z)) (1 ≤ ·)).idem ≫ M ≫ (cut (periodObj Y (pt Z)) (· ≤ 0)).idem =
      U Z 1 ≫ φ (-1) ≫ Us Z 0 := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [U_comp_comp_Us_apply Z (hgφ (-1)), cut_idem, cut_idem, diag_comp_apply, comp_diag_apply,
    hM]
  by_cases h : v = 1 ∧ w = 0
  · rw [ite_eq_left h, h.1, h.2, ite_eq_left (show (1 : ℤ) ≤ 1 by omega),
      ite_eq_left (show (0 : ℤ) ≤ 0 by omega), id_comp, comp_id]
    rfl
  · rw [ite_eq_right h]
    by_cases hv : 1 ≤ v
    · by_cases hw : w ≤ 0
      · rw [ite_eq_left hv, ite_eq_left hw, id_comp, comp_id, hg (w - v) (by omega),
          sumHom_zero']
      · rw [ite_eq_right hw, comp_zero, comp_zero]
    · rw [ite_eq_right hv, zero_comp]

/-- The corner of `M` from `r ≤ 0` to `r ≥ 1`: `U 0 ≫ φ₁ ≫ Us 1`. -/
lemma cut_comp_comp_cut_neg_pos :
    (cut (periodObj Y (pt Z)) (· ≤ 0)).idem ≫ M ≫ (cut (periodObj Y (pt Z)) (1 ≤ ·)).idem =
      U Z 0 ≫ φ 1 ≫ Us Z 1 := by
  refine CZ.hom_ext fun w v ↦ ?_
  rw [U_comp_comp_Us_apply Z (hgφ 1), cut_idem, cut_idem, diag_comp_apply, comp_diag_apply, hM]
  by_cases h : v = 0 ∧ w = 1
  · rw [ite_eq_left h, h.1, h.2, ite_eq_left (show (1 : ℤ) ≤ 1 by omega),
      ite_eq_left (show (0 : ℤ) ≤ 0 by omega), id_comp, comp_id]
    rfl
  · rw [ite_eq_right h]
    by_cases hv : v ≤ 0
    · by_cases hw : 1 ≤ w
      · rw [ite_eq_left hv, ite_eq_left hw, id_comp, comp_id, hg (w - v) (by omega),
          sumHom_zero']
      · rw [ite_eq_right hw, comp_zero, comp_zero]
    · rw [ite_eq_right hv, zero_comp]

end Periodic

/-! ### The lift to `L^l` -/

/-- The inclusion `C_ℤ^{bdd} Y ⥤ C_ℤ Y`, on `AddCat` carriers. -/
abbrev bddIncl (Y : InvCat) : (Y.czBdd : AddCat).carrier ⥤ (Y.cz : AddCat).carrier :=
  (Y.cz.subIncl (CZ.bdd Y)).F

/-- The window sum `Σ : C_ℤ^{bdd} Y ⥤ Y`, on `AddCat` carriers. -/
abbrev sumFun (Y : InvCat) : (Y.czBdd : AddCat).carrier ⥤ (Y : AddCat).carrier :=
  (sumF Y).F

variable {l : ℕ}

/-- `Π(Σ P)` in `L^l(C_ℤ Y)`, for `P` in `L^{l+1}(C_ℤ^{bdd} Y)`. -/
abbrev perSum {Z : Y.czBdd} (P : (Lpow (l + 1) (Y.czBdd : AddCat)).Mor Z Z) :
    (Lpow l (Y.cz : AddCat)).Mor (periodObj Y (pt Z)) (periodObj Y (pt Z)) :=
  (Lpow.map l (CZ.periodize Y)).map ((Lpow.map (l + 1) (sumFun Y)).map P)

lemma perSum_coeff_apply {Z : Y.czBdd} (P : (Lpow (l + 1) (Y.czBdd : AddCat)).Mor Z Z)
    (α : Fin l → ℤ) (w v : ℤ) :
    (Lpow.coeff α (perSum P)).1 w v = sumHom (Lpow.coeff (Fin.cons (w - v) α) P) := by
  rw [Lpow.coeff_cons, Lpow.coeff_map (CZ.periodize Y), periodize_map_apply]
  change Laurent.coeff (w - v)
    (Lpow.coeff α ((Lpow.map l (Laurent.map (sumFun Y))).map P)) = _
  rw [Lpow.coeff_map]
  exact Laurent.coeff_map (sumFun Y) (w - v) _

lemma coeff_hom {k : ℕ} {Z Z' : Y.czBdd} (P : (Lpow k (Y.czBdd : AddCat)).Mor Z Z')
    (γ : Fin k → ℤ) :
    (Lpow.coeff γ P).hom = Lpow.coeff γ ((Lpow.map k (bddIncl Y)).map P) := by
  rw [Lpow.coeff_map]; rfl

section Lift

variable {Z : Y.czBdd} {P : (Lpow (l + 1) (Y.czBdd : AddCat)).Mor Z Z}
  {F : ℤ → (Lpow l (Y.cz : AddCat)).Mor Z.obj Z.obj}
  (hF : ∀ n α, Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ)
    ((Lpow.map (l + 1) (bddIncl Y)).map P) = Lpow.coeff α (F n))
include hF

lemma coeff_hom_eq (n : ℤ) (α : Fin l → ℤ) :
    (Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) P).hom = Lpow.coeff α (F n) := by
  rw [coeff_hom, hF]

lemma coeff_eq_zero {n : ℤ} (hn : F n = 0) (α : Fin l → ℤ) :
    Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) P = 0 :=
  ObjectProperty.hom_ext _ (by rw [coeff_hom_eq hF, hn, Lpow.coeff_zero]; rfl)

/-- `Π(Σ P) ≫ U j = ∑ₙ U (j - n) ≫ Fₙ`, for `P` with `w`-coefficients `Fₙ`. -/
@[reassoc]
lemma perSum_comp_U (S : Finset ℤ) (hS : ∀ n ∉ S, F n = 0) (j : ℤ) :
    perSum P ≫ (Lpow.incl (Y.cz : AddCat) l).map (U Z j) =
      ∑ n ∈ S, (Lpow.incl (Y.cz : AddCat) l).map (U Z (j - n)) ≫ F n :=
  Lpow.ext fun α ↦ by
    rw [Lpow.coeff_comp_incl, Lpow.coeff_sum]
    refine (comp_U_eq (M := Lpow.coeff α (perSum P))
      (g := fun n ↦ Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) P)
      (φ := fun n ↦ Lpow.coeff α (F n)) (perSum_coeff_apply P α) (fun n ↦ coeff_hom_eq hF n α)
      S (fun n hn ↦ coeff_eq_zero hF (hS n hn) α) j).trans ?_
    exact Finset.sum_congr rfl fun n _ ↦
      (Lpow.coeff_incl_comp (D := (Y.cz : AddCat)) α (U Z (j - n)) (F n)).symm

/-- `Us j ≫ Π(Σ P) = ∑ₙ Fₙ ≫ Us (j + n)`. -/
lemma Us_comp_perSum (S : Finset ℤ) (hS : ∀ n ∉ S, F n = 0) (j : ℤ) :
    (Lpow.incl (Y.cz : AddCat) l).map (Us Z j) ≫ perSum P =
      ∑ n ∈ S, F n ≫ (Lpow.incl (Y.cz : AddCat) l).map (Us Z (j + n)) :=
  Lpow.ext fun α ↦ by
    rw [Lpow.coeff_incl_comp, Lpow.coeff_sum]
    refine (Us_comp_eq (M := Lpow.coeff α (perSum P))
      (g := fun n ↦ Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) P)
      (φ := fun n ↦ Lpow.coeff α (F n)) (perSum_coeff_apply P α) (fun n ↦ coeff_hom_eq hF n α)
      S (fun n hn ↦ coeff_eq_zero hF (hS n hn) α) j).trans ?_
    exact Finset.sum_congr rfl fun n _ ↦
      (Lpow.coeff_comp_incl (D := (Y.cz : AddCat)) α (F n) (Us Z (j + n))).symm

variable (hF3 : ∀ n, n < -1 ∨ 1 < n → F n = 0)
include hF3

/-- The corner of `Π(Σ P)` from `r ≥ 1` to `r ≤ 0`. -/
lemma chi_comp_perSum_comp_chi_pos_neg :
    Lpow.chi (periodObj Y (pt Z)) (1 ≤ ·) ≫ perSum P ≫ Lpow.chi (periodObj Y (pt Z)) (· ≤ 0) =
      (Lpow.incl (Y.cz : AddCat) l).map (U Z 1) ≫ F (-1) ≫
        (Lpow.incl (Y.cz : AddCat) l).map (Us Z 0) :=
  Lpow.ext fun α ↦ by
    rw [Lpow.chi, Lpow.chi, Lpow.coeff_incl_comp, Lpow.coeff_comp_incl, Lpow.coeff_incl_comp,
      Lpow.coeff_comp_incl]
    exact cut_comp_comp_cut_pos_neg (M := Lpow.coeff α (perSum P))
      (g := fun n ↦ Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) P)
      (φ := fun n ↦ Lpow.coeff α (F n)) (perSum_coeff_apply P α) (fun n ↦ coeff_hom_eq hF n α)
      (fun n hn ↦ coeff_eq_zero hF (hF3 n hn) α)

/-- The corner of `Π(Σ P)` from `r ≤ 0` to `r ≥ 1`. -/
lemma chi_comp_perSum_comp_chi_neg_pos :
    Lpow.chi (periodObj Y (pt Z)) (· ≤ 0) ≫ perSum P ≫ Lpow.chi (periodObj Y (pt Z)) (1 ≤ ·) =
      (Lpow.incl (Y.cz : AddCat) l).map (U Z 0) ≫ F 1 ≫
        (Lpow.incl (Y.cz : AddCat) l).map (Us Z 1) :=
  Lpow.ext fun α ↦ by
    rw [Lpow.chi, Lpow.chi, Lpow.coeff_incl_comp, Lpow.coeff_comp_incl, Lpow.coeff_incl_comp,
      Lpow.coeff_comp_incl]
    exact cut_comp_comp_cut_neg_pos (M := Lpow.coeff α (perSum P))
      (g := fun n ↦ Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) P)
      (φ := fun n ↦ Lpow.coeff α (F n)) (perSum_coeff_apply P α) (fun n ↦ coeff_hom_eq hF n α)
      (fun n hn ↦ coeff_eq_zero hF (hF3 n hn) α)

end Lift

/-! ### The symbol `f₀ + f₁ w + f₋₁ w⁻¹` -/

section Symbol

variable {X : Lpow l (Y.cz : AddCat)}

/-- The old variables `L^l(C_ℤ Y) ⥤ L^{l+1}(C_ℤ Y)` on endomorphisms of `X` (`Lpow.extend`, with
the objects written as `X`). -/
def ext (f : (Lpow l (Y.cz : AddCat)).Mor X X) : (Lpow (l + 1) (Y.cz : AddCat)).Mor X X :=
  (Lpow.extend _ l).map f

lemma ext_comp (f g : (Lpow l (Y.cz : AddCat)).Mor X X) : ext (f ≫ g) = ext f ≫ ext g :=
  (Lpow.extend _ l).map_comp f g

lemma ext_add (f g : (Lpow l (Y.cz : AddCat)).Mor X X) : ext (f + g) = ext f + ext g :=
  (Lpow.extend _ l).map_add

lemma ext_zero : ext (0 : (Lpow l (Y.cz : AddCat)).Mor X X) = 0 :=
  (Lpow.extend _ l).map_zero _ _

lemma ext_chi (P : ℤ → Prop) [DecidablePred P] :
    ext (Lpow.chi X P) = Lpow.chi (l := l + 1) X P :=
  Lpow.extend_chi X P

lemma w_comp_ext (n : ℤ) (f : (Lpow l (Y.cz : AddCat)).Mor X X) :
    Lpow.w l n X ≫ ext f = ext f ≫ Lpow.w l n X :=
  Lpow.w_comm_extend l n f

lemma w_comp_ext_assoc (n : ℤ) (f : (Lpow l (Y.cz : AddCat)).Mor X X)
    (k : (Lpow (l + 1) (Y.cz : AddCat)).Mor X X) :
    Lpow.w l n X ≫ ext f ≫ k = ext f ≫ Lpow.w l n X ≫ k := by
  rw [← assoc, w_comp_ext, assoc]

/-- The symbol `f₀ + f₁ w + f₋₁ w⁻¹` in `L^{l+1}(C_ℤ Y)`, for `fᵢ` in `L^l(C_ℤ Y)`. -/
def symb (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) : (Lpow (l + 1) (Y.cz : AddCat)).Mor X X :=
  ext f₀ + ext f₁ ≫ Lpow.w l 1 X + ext f₂ ≫ Lpow.w l (-1) X

/-- The `wⁿ`-coefficient of `symb f₀ f₁ f₂`. -/
def symbCoeff (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) (n : ℤ) :
    (Lpow l (Y.cz : AddCat)).Mor X X :=
  if n = 0 then f₀ else if n = 1 then f₁ else if n = -1 then f₂ else 0

lemma coeff_symb (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) (n : ℤ) (α : Fin l → ℤ) :
    Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) (symb f₀ f₁ f₂) =
      Lpow.coeff α (symbCoeff f₀ f₁ f₂ n) := by
  rw [symb, Lpow.coeff_add, Lpow.coeff_add, ext, ext, ext, Lpow.coeff_extend,
    Lpow.coeff_extend_comp_w, Lpow.coeff_extend_comp_w, symbCoeff]
  by_cases h0 : n = 0
  · subst h0; simp
  · by_cases h1 : n = 1
    · subst h1; simp
    · by_cases h2 : n = -1
      · subst h2; simp
      · simp [h0, h1, h2, Ne.symm h0, Ne.symm h1, Ne.symm h2]

@[simp] lemma symbCoeff_zero (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) :
    symbCoeff f₀ f₁ f₂ 0 = f₀ := by simp [symbCoeff]

@[simp] lemma symbCoeff_one (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) :
    symbCoeff f₀ f₁ f₂ 1 = f₁ := by simp [symbCoeff]

@[simp] lemma symbCoeff_neg_one (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) :
    symbCoeff f₀ f₁ f₂ (-1) = f₂ := by simp [symbCoeff]

lemma symbCoeff_eq_zero (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) {n : ℤ}
    (hn : n < -1 ∨ 1 < n) : symbCoeff f₀ f₁ f₂ n = 0 := by
  rw [symbCoeff, ite_eq_right (by omega), ite_eq_right (by omega), ite_eq_right (by omega)]

/-- Products of symbols. -/
lemma symb_comp_symb (f₀ f₁ f₂ g₀ g₁ g₂ : (Lpow l (Y.cz : AddCat)).Mor X X) :
    symb f₀ f₁ f₂ ≫ symb g₀ g₁ g₂ =
      symb (f₀ ≫ g₀ + f₁ ≫ g₂ + f₂ ≫ g₁) (f₀ ≫ g₁ + f₁ ≫ g₀) (f₀ ≫ g₂ + f₂ ≫ g₀) +
        ext (f₁ ≫ g₁) ≫ Lpow.w l 2 X + ext (f₂ ≫ g₂) ≫ Lpow.w l (-2) X := by
  simp only [symb, add_comp, comp_add, assoc, ext_add, ext_comp, w_comp_ext_assoc, w_comp_ext,
    Lpow.w_comp_w]
  rw [show (1 : ℤ) + 1 = 2 by norm_num, show (1 : ℤ) + -1 = 0 by norm_num,
    show (-1 : ℤ) + 1 = 0 by norm_num, show (-1 : ℤ) + -1 = -2 by norm_num, Lpow.w_zero,
    comp_id, comp_id]
  abel

/-- A symbol followed by an old-variable map. -/
lemma symb_comp_ext (f₀ f₁ f₂ g : (Lpow l (Y.cz : AddCat)).Mor X X) :
    symb f₀ f₁ f₂ ≫ ext g = symb (f₀ ≫ g) (f₁ ≫ g) (f₂ ≫ g) := by
  simp only [symb, add_comp, assoc, ext_comp, w_comp_ext]

/-- An old-variable map followed by a symbol. -/
lemma ext_comp_symb (f₀ f₁ f₂ g : (Lpow l (Y.cz : AddCat)).Mor X X) :
    ext g ≫ symb f₀ f₁ f₂ = symb (g ≫ f₀) (g ≫ f₁) (g ≫ f₂) := by
  simp only [symb, comp_add, ext_comp, assoc]

end Symbol

/-! ### The window `[-a, a]` and the restriction to it -/

/-- The window `[-a, a]`. -/
def win (a : ℕ) (v : ℤ) : Prop := -(a : ℤ) ≤ v ∧ v ≤ a

instance (a : ℕ) : DecidablePred (win a) := fun v ↦
  inferInstanceAs (Decidable (-(a : ℤ) ≤ v ∧ v ≤ a))

/-- `X|_{[-a, a]}`, a bounded object. -/
abbrev winObj (X : Y.cz) (a : ℕ) : Y.czBdd :=
  ⟨(cut X (win a)).E, bdd_iff.2 ⟨-a, a, fun v hv ↦ isZero_cut_E X _ (by unfold win; omega)⟩⟩

section Window

variable {k : ℕ} {X : Lpow k (Y.cz : AddCat)} (a : ℕ)

/-- The restriction `ι_E s π_E` of `s` to the window. -/
abbrev winRes (s : (Lpow k (Y.cz : AddCat)).Mor X X) :
    (Lpow k (Y.cz : AddCat)).Mor (cut X (win a)).E (cut X (win a)).E :=
  (Lpow.incl (Y.cz : AddCat) k).map (cut X (win a)).ιE ≫ s ≫
    (Lpow.incl (Y.cz : AddCat) k).map (cut X (win a)).πE

variable (k) in
/-- `L^k` of the inclusion `C_ℤ^{bdd} Y ⊂ C_ℤ Y` is fully faithful. -/
def bddFF : (Lpow.map k (bddIncl Y)).FullyFaithful :=
  Lpow.fullyFaithfulMap k (F := bddIncl Y) (ObjectProperty.fullyFaithfulι (CZ.bdd Y))

/-- The window restriction, as a morphism of `L^k(C_ℤ^{bdd} Y)`. -/
def bddRes (s : (Lpow k (Y.cz : AddCat)).Mor X X) :
    (Lpow k (Y.czBdd : AddCat)).Mor (winObj X a) (winObj X a) :=
  (bddFF (Y := Y) k).preimage (winRes a s)

lemma map_bddRes (s : (Lpow k (Y.cz : AddCat)).Mor X X) :
    (Lpow.map k (bddIncl Y)).map (bddRes a s) = winRes a s :=
  (bddFF k).map_preimage _

lemma bddRes_idem {s : (Lpow k (Y.cz : AddCat)).Mor X X}
    (hs : winRes a s ≫ winRes a s = winRes a s) : bddRes a s ≫ bddRes a s = bddRes a s :=
  (bddFF k).map_injective (by rw [Functor.map_comp, map_bddRes]; exact hs)

end Window

lemma coeff_bddRes_symb {X : Lpow l (Y.cz : AddCat)} (a : ℕ)
    (f₀ f₁ f₂ : (Lpow l (Y.cz : AddCat)).Mor X X) (n : ℤ) (α : Fin l → ℤ) :
    Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ)
      ((Lpow.map (l + 1) (bddIncl Y)).map (bddRes a (symb f₀ f₁ f₂))) =
      Lpow.coeff α (winRes a (symbCoeff f₀ f₁ f₂ n)) := by
  rw [map_bddRes]
  change Lpow.coeff (l := l + 1) (D := (Y.cz : AddCat)) (X := (cut X (win a)).E)
    (Y := (cut X (win a)).E) _ (winRes a (symb f₀ f₁ f₂)) = _
  rw [Lpow.coeff_incl_comp, Lpow.coeff_comp_incl, coeff_symb, Lpow.coeff_incl_comp,
    Lpow.coeff_comp_incl]

end CZ.Corner

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Model.NegK.High.BassSplitting
section _Consolidated_009

@[expose] public section

/-!
# Theorem B, part 2: the controlled Bass splitting (NegKHigh, N8)

`blueprint/negK-high.md` §3.1, via the one-dimensional `P_Z` variant of
`blueprint/negK-high-review.md` (replacing N6 `Corner` / N7 `Regroup`).

Let `(X, p)` be a Kar object of `L^l(C_ℤ Y)`, `b` a propagation bound of `p`, `h = χ_{r ≥ 0}`,
`q = 1 - p`, and (operator notation, `x * y = y ≫ x`)

  `P₀ = php + qhq`, `P₁ = phq`, `P₋₁ = qhp`  (so `h = P₀ + P₁ + P₋₁`).

`φ = hp - ph` is supported in `[-b, b]`, so `P₋₁ = φp` and `P₁ = -pφ` are supported in the
window `W = [-2b, 2b]`.  The **symbol** `P(w) = P₀ + P₁ w + P₋₁ w⁻¹` (`= h + (w - 1) phq +
(w⁻¹ - 1) qhp`) is an idempotent of `L^{l+1}(C_ℤ Y)` commuting with `χ_W`; its restriction to
`X_W`, collapsed along `W` (`CZ.Window.sumF`), is the Kar object `E = (ΣX_W, ē)` of `L^{l+1} Y`.

Write `C = (ΣX_W)_{r ∈ ℤ}` for the object of `Π(E)` and `Π = Π(ē)`.  With `u_k = U_k ι_E : C → X`
(the copy `r = k`, unfolded) and `us_k = π_E Us_k`, `ζ₊ = χ^C_{r ≥ 1}`, `ζ₋ = χ^C_{r ≤ 0}`,
`χ' = χ_{r > 2b}` and `K = p + qhq`, the idempotent `Q` of `T = X ⊕ C` is

  `Q = [[K - χ', u₁ ≫ P₋₁], [P₁ ≫ us₁, ζ₊ Π ζ₊]]`.

`Q - (p ⊕ 0)` is right-supported and `Q - (0 ⊕ Π)` is left-supported, so the germ lemma
(`germ_right'`, `germ_left'`) gives `(X, p) ∼ (T, Q) ∼ (C, Π) = Π(E)`.

**Theorem B** (`theoremB : TheoremBStatement`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Idempotents

noncomputable section

namespace BassPZ

/-! ### Ring identities -/

section Ring

variable {R : Type*} [Ring R] {p h : R} (hp : p * p = p) (hh : h * h = h)
include hp hh

lemma ring_KK : (p + (1 - p) * h * (1 - p)) * (p + (1 - p) * h * (1 - p)) +
    (1 - p) * h * p * (p * h * (1 - p)) = p + (1 - p) * h * (1 - p) := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_KPm : (p + (1 - p) * h * (1 - p)) * ((1 - p) * h * p) +
    (1 - p) * h * p * (p * h * p + (1 - p) * h * (1 - p)) = (1 - p) * h * p := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_P1K : p * h * (1 - p) * (p + (1 - p) * h * (1 - p)) +
    (p * h * p + (1 - p) * h * (1 - p)) * (p * h * (1 - p)) = p * h * (1 - p) := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_P0P0 : (p * h * p + (1 - p) * h * (1 - p)) * (p * h * p + (1 - p) * h * (1 - p)) +
    (1 - p) * h * p * (p * h * (1 - p)) + p * h * (1 - p) * ((1 - p) * h * p) =
      p * h * p + (1 - p) * h * (1 - p) := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_P0P1 : p * h * (1 - p) * (p * h * p + (1 - p) * h * (1 - p)) +
    (p * h * p + (1 - p) * h * (1 - p)) * (p * h * (1 - p)) = p * h * (1 - p) := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_P0Pm : (1 - p) * h * p * (p * h * p + (1 - p) * h * (1 - p)) +
    (p * h * p + (1 - p) * h * (1 - p)) * ((1 - p) * h * p) = (1 - p) * h * p := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_PmPm : (1 - p) * h * p * ((1 - p) * h * p) = 0 := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

lemma ring_P1P1 : p * h * (1 - p) * (p * h * (1 - p)) = 0 := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have hh' : ∀ x, h * (h * x) = h * x := fun x ↦ by rw [← mul_assoc, hh]
  noncomm_ring [hp, hp', hh, hh']

omit hh in
lemma ring_Pm_eq : (1 - p) * h * p = (h * p - p * h) * p := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  noncomm_ring [hp, hp']

omit hh in
lemma ring_P1_eq : p * h * (1 - p) = -(p * (h * p - p * h)) := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  noncomm_ring [hp, hp']

omit hp hh in
lemma ring_P0_eq : p * h * p + (1 - p) * h * (1 - p) =
    h - p * h * (1 - p) - (1 - p) * h * p := by
  noncomm_ring

omit hh in
/-- `K χ' = χ'` from `h' χ' = 0`, `h' p χ' = 0` (`h' = 1 - h`). -/
lemma ring_K_tail {t h' : R} (hh' : h + h' = 1) (h1 : h' * t = 0) (h2 : h' * (p * t) = 0) :
    (p + (1 - p) * h * (1 - p)) * t = t := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have e : h = 1 - h' := eq_sub_of_add_eq hh'
  subst e
  have e2 : (p + (1 - p) * (1 - h') * (1 - p)) * t =
      t - (1 - p) * (h' * t) + (1 - p) * (h' * (p * t)) := by
    noncomm_ring [hp, hp']
  rw [e2, h1, h2, mul_zero, sub_zero, add_zero]

omit hh in
/-- `χ' K = χ'` from `χ' h' = 0`, `χ' p h' = 0`. -/
lemma ring_tail_K {t h' : R} (hh' : h + h' = 1) (h1 : t * h' = 0) (h2 : t * (p * h') = 0) :
    t * (p + (1 - p) * h * (1 - p)) = t := by
  have hp' : ∀ x, p * (p * x) = p * x := fun x ↦ by rw [← mul_assoc, hp]
  have e : h = 1 - h' := eq_sub_of_add_eq hh'
  subst e
  have e2 : t * (p + (1 - p) * (1 - h') * (1 - p)) =
      t - (t * h') * (1 - p) + (t * (p * h')) * (1 - p) := by
    noncomm_ring [hp, hp']
  rw [e2, h1, h2, zero_mul, sub_zero, add_zero]

end Ring

/-! ### Cut idempotents in `L^l(C_ℤ Y)` -/

section Chi

variable {Y : InvCat} {l : ℕ} (X : Lpow l (Y.cz : AddCat))

open CZ.Lpow

lemma chi_comp_chi (P P' : ℤ → Prop) [DecidablePred P] [DecidablePred P'] :
    chi X P ≫ chi X P' = chi X (fun v ↦ P v ∧ P' v) := by
  rw [chi, chi, chi, ← Functor.map_comp, CZ.cut_idem, CZ.cut_idem, CZ.cut_idem,
    CZ.diag_comp_diag]
  congr 1
  exact CZ.diag_ext fun v ↦ by by_cases h : P v <;> by_cases h' : P' v <;> simp [h, h']

lemma chi_comm (P P' : ℤ → Prop) [DecidablePred P] [DecidablePred P'] :
    chi X P ≫ chi X P' = chi X P' ≫ chi X P := by
  rw [chi_comp_chi, chi_comp_chi]
  congr 1
  funext v
  exact propext and_comm

lemma chi_comp_chi_eq_zero {P P' : ℤ → Prop} [DecidablePred P] [DecidablePred P']
    (h : ∀ v, P v → P' v → False) : chi X P ≫ chi X P' = 0 := by
  rw [chi, chi, ← Functor.map_comp, CZ.cut_idem, CZ.cut_idem, CZ.diag_comp_diag,
    ← Functor.map_zero (Lpow.incl (Y.cz : AddCat) l) X X]
  congr 1
  rw [← CZ.diag_zero]
  exact CZ.diag_ext fun v ↦ by
    by_cases hP : P v
    · by_cases hP' : P' v
      · exact absurd (h v hP hP') id
      · simp [hP, hP']
    · simp [hP]

lemma chi_add_chi {P P' : ℤ → Prop} [DecidablePred P] [DecidablePred P']
    (h : ∀ v, P' v ↔ ¬ P v) : chi X P + chi X P' = 𝟙 X := by
  rw [chi, chi, ← Functor.map_add, CZ.cut_idem, CZ.cut_idem, ← CZ.diag_add]
  refine Eq.trans (congrArg _ (CZ.diag_ext (d' := fun v ↦ 𝟙 _) fun v ↦ ?_))
    ((Lpow.incl (Y.cz : AddCat) l).map_id X)
  by_cases hP : P v <;> simp [hP, h v]

lemma suppIn_chi (P : ℤ → Prop) [DecidablePred P] : SuppIn P (chi X P) := by
  rw [SuppIn, chi_idem, chi_idem]

variable {X}

/-- Supports from vanishing entries. -/
lemma suppIn_of_coeff {Z : Lpow l (Y.cz : AddCat)} {f : (Lpow l (Y.cz : AddCat)).Mor X Z}
    {P : ℤ → Prop} [DecidablePred P]
    (hf : ∀ γ w v, ¬(P w ∧ P v) → (Lpow.coeff γ f).1 w v = 0) : SuppIn P f :=
  Lpow.ext fun γ ↦ by
    rw [chi, chi, Lpow.coeff_incl_comp, Lpow.coeff_comp_incl]
    refine CZ.hom_ext fun w v ↦ ?_
    rw [CZ.cut_idem, CZ.cut_idem, CZ.diag_comp_apply, CZ.comp_diag_apply]
    by_cases hv : P v
    · by_cases hw : P w
      · rw [ite_eq_left hv, ite_eq_left hw, id_comp, comp_id]
      · rw [ite_eq_right hw, comp_zero, comp_zero, hf γ w v (fun h ↦ hw h.1)]
    · rw [ite_eq_right hv, zero_comp, hf γ w v (fun h ↦ hv h.2)]

/-- **The commutator `[h, p]` is supported in `[-b, b]`.** -/
lemma suppIn_comm {p : (Lpow l (Y.cz : AddCat)).Mor X X} {b : ℕ} (hb : PropLE' p b) :
    SuppIn (CZ.Corner.win b) (p ≫ chi X (0 ≤ ·) - chi X (0 ≤ ·) ≫ p) :=
  suppIn_of_coeff fun γ w v hwv ↦ by
    unfold CZ.Corner.win at hwv
    rw [Lpow.coeff_sub, CZ.sub_apply, chi, Lpow.coeff_comp_incl, Lpow.coeff_incl_comp,
      CZ.cut_idem, CZ.comp_diag_apply, CZ.diag_comp_apply]
    have hz : ((0 : ℤ) ≤ w ↔ (0 : ℤ) ≤ v) ∨ (Lpow.coeff γ p).1 w v = 0 := by
      by_cases hw : (0 : ℤ) ≤ w <;> by_cases hv : (0 : ℤ) ≤ v
      · exact Or.inl (iff_of_true hw hv)
      · exact Or.inr (hb γ w v (by rw [lt_abs]; omega))
      · exact Or.inr (hb γ w v (by rw [lt_abs]; omega))
      · exact Or.inl (iff_of_false hw hv)
    rcases hz with hz | hz
    · by_cases hw : (0 : ℤ) ≤ w
      · rw [ite_eq_left hw, ite_eq_left (hz.mp hw), comp_id, id_comp, sub_self]
      · rw [ite_eq_right hw, ite_eq_right (fun h ↦ hw (hz.mpr h)), comp_zero, zero_comp,
          sub_self]
    · rw [hz, zero_comp, comp_zero, sub_self]

end Chi

/-! ### The data of the splitting -/

section Data

variable {Y : InvCat} {l : ℕ} (X : Lpow l (Y.cz : AddCat))

open CZ.Lpow CZ.Corner CZ.Window

/-- `h = χ_{r ≥ 0}`. -/
abbrev hE : Operator X := chi X (0 ≤ ·)

/-- `1 - h = χ_{r < 0}`. -/
abbrev hE' : Operator X := chi X (· < 0)

/-- `χ' = χ_{r ≥ 2b + 1}`. -/
abbrev tl (b : ℕ) : Operator X := chi X ((((2 * b : ℕ) : ℤ) + 1) ≤ ·)

/-- `1 - χ' = χ_{r ≤ 2b}`. -/
abbrev hd (b : ℕ) : Operator X := chi X (· ≤ ((2 * b : ℕ) : ℤ))

/-- `χ_W`, `W = [-2b, 2b]`. -/
abbrev χW (b : ℕ) : Operator X := chi X (win (2 * b))

/-- `X_W` as a bounded object. -/
abbrev ZW (b : ℕ) : Y.czBdd := winObj X (2 * b)

/-- `C = (ΣX_W)_{r ∈ ℤ}`. -/
abbrev CC (b : ℕ) : Lpow l (Y.cz : AddCat) := CZ.periodObj Y (pt (ZW X b))

/-- `u_k : C → X`, the copy `r = k` of `ΣX_W`, unfolded into `X_W ⊂ X`. -/
def uu (b : ℕ) (k : ℤ) : (Lpow l (Y.cz : AddCat)).Mor (CC X b) X :=
  (Lpow.incl (Y.cz : AddCat) l).map (U (ZW X b) k) ≫
    (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).ιE

/-- `us_k : X → C`, `X_W` folded into the copy `r = k`. -/
def us (b : ℕ) (k : ℤ) : (Lpow l (Y.cz : AddCat)).Mor X (CC X b) :=
  (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).πE ≫
    (Lpow.incl (Y.cz : AddCat) l).map (Us (ZW X b) k)

/-- `ζ₊ = χ^C_{r ≥ 1}`. -/
abbrev zp (b : ℕ) : Operator (CC X b) := chi (CC X b) (1 ≤ ·)

/-- `ζ₋ = χ^C_{r ≤ 0}`. -/
abbrev zm (b : ℕ) : Operator (CC X b) := chi (CC X b) (· ≤ 0)

variable {X}

/-- `P₀ = php + qhq`. -/
def P0 (p : Operator X) : Operator X := p * hE X * p + (1 - p) * hE X * (1 - p)

/-- `P₁ = phq`. -/
def P1 (p : Operator X) : Operator X := p * hE X * (1 - p)

/-- `P₋₁ = qhp`. -/
def Pm (p : Operator X) : Operator X := (1 - p) * hE X * p

/-- `K = p + qhq`. -/
def KK (p : Operator X) : Operator X := p + (1 - p) * hE X * (1 - p)

/-- The corner `A = K - χ'`. -/
def AA (p : Operator X) (b : ℕ) : Operator X := KK p - tl X b

/-- The symbol `P(w) = P₀ + P₁ w + P₋₁ w⁻¹` in `L^{l+1}(C_ℤ Y)`. -/
def sy (p : Operator X) : (Lpow (l + 1) (Y.cz : AddCat)).Mor X X := symb (P0 p) (P1 p) (Pm p)

/-- `P(w)` restricted to the window, in `L^{l+1}(C_ℤ^{bdd} Y)`. -/
def Pt (p : Operator X) (b : ℕ) : (Lpow (l + 1) (Y.czBdd : AddCat)).Mor (ZW X b) (ZW X b) :=
  bddRes (2 * b) (sy p)

/-- `Π = Π(Σ P_W(w))` on `C`. -/
def Pi (p : Operator X) (b : ℕ) : Operator (CC X b) := perSum (Pt p b)

/-- The corner `S = ζ₊ Π ζ₊`. -/
def SS (p : Operator X) (b : ℕ) : Operator (CC X b) := zp X b ≫ Pi p b ≫ zp X b

/-- The corner `B = u₁ P₋₁ : C → X`. -/
def BB (p : Operator X) (b : ℕ) : (Lpow l (Y.cz : AddCat)).Mor (CC X b) X := uu X b 1 ≫ Pm p

/-- The corner `Γ = P₁ us₁ : X → C`. -/
def GG (p : Operator X) (b : ℕ) : (Lpow l (Y.cz : AddCat)).Mor X (CC X b) := P1 p ≫ us X b 1

end Data

/-! ### Algebra and supports on `X` -/

section FactsX

variable {Y : InvCat} {l : ℕ} {X : Lpow l (Y.cz : AddCat)} {p : Operator X} {b : ℕ}

open CZ.Lpow CZ.Corner

lemma hE_idem : hE X * hE X = hE X := chi_idem _ X

lemma hE_add : hE X + hE' X = 1 := chi_add_chi X fun _ ↦ not_le.symm

lemma hd_add : hd X b + tl X b = 1 := chi_add_chi X fun v ↦ by
  constructor <;> intro h <;> omega

variable (hp : p ≫ p = p)
include hp

lemma P0_P0 : P0 p ≫ P0 p + P1 p ≫ Pm p + Pm p ≫ P1 p = P0 p := ring_P0P0 hp hE_idem
lemma P0_P1 : P0 p ≫ P1 p + P1 p ≫ P0 p = P1 p := ring_P0P1 hp hE_idem
lemma P0_Pm : P0 p ≫ Pm p + Pm p ≫ P0 p = Pm p := ring_P0Pm hp hE_idem

@[reassoc]
lemma P1_P1 : P1 p ≫ P1 p = 0 := ring_P1P1 hp hE_idem

@[reassoc]
lemma Pm_Pm : Pm p ≫ Pm p = 0 := ring_PmPm hp hE_idem

variable (hb : PropLE' p b)
include hb

/-- `P₋₁ = φ p` is supported in `W = [-2b, 2b]`. -/
lemma suppIn_Pm : SuppIn (win (2 * b)) (Pm p) := by
  have e : Pm p = p ≫ (p ≫ hE X - hE X ≫ p) := ring_Pm_eq (h := hE X) hp
  rw [e]
  exact (suppIn_comm hb).comp_left hb (fun v hv ↦ by unfold win at *; omega)
    (fun v w hv hw ↦ by unfold win at *; rw [abs_le] at hw; omega)

/-- `P₁ = -p φ` is supported in `W = [-2b, 2b]`. -/
lemma suppIn_P1 : SuppIn (win (2 * b)) (P1 p) := by
  have e : P1 p = -((p ≫ hE X - hE X ≫ p) ≫ p) := ring_P1_eq (h := hE X) hp
  rw [e]
  exact ((suppIn_comm hb).comp_right hb (fun v hv ↦ by unfold win at *; omega)
    (fun v w hv hw ↦ by unfold win at *; rw [abs_le] at hw; omega)).neg

@[reassoc]
lemma Pm_χW : Pm p ≫ χW X b = Pm p := (suppIn_Pm hp hb).comp_chi

@[reassoc]
lemma χW_Pm : χW X b ≫ Pm p = Pm p := (suppIn_Pm hp hb).chi_comp

@[reassoc]
lemma P1_χW : P1 p ≫ χW X b = P1 p := (suppIn_P1 hp hb).comp_chi

@[reassoc]
lemma χW_P1 : χW X b ≫ P1 p = P1 p := (suppIn_P1 hp hb).chi_comp

omit hp hb in
lemma χW_tl : χW X b ≫ tl X b = 0 :=
  chi_comp_chi_eq_zero X fun v h1 h2 ↦ by unfold win at h1; omega

omit hp hb in
lemma tl_χW : tl X b ≫ χW X b = 0 :=
  chi_comp_chi_eq_zero X fun v h1 h2 ↦ by unfold win at h2; omega

lemma Pm_tl : Pm p ≫ tl X b = 0 := by
  rw [← Pm_χW hp hb, assoc, χW_tl, comp_zero]

lemma tl_P1 : tl X b ≫ P1 p = 0 := by
  rw [← χW_P1 hp hb, ← assoc, tl_χW, zero_comp]

omit hp in
lemma tl_p_hE' : tl X b ≫ p ≫ hE' X = 0 := by
  have h1 : tl X b ≫ p ≫ chi X ((b : ℤ) < ·) = tl X b ≫ p :=
    chi_comp_eq hb fun v w hv hw ↦ by rw [abs_le] at hw; omega
  calc tl X b ≫ p ≫ hE' X = (tl X b ≫ p ≫ chi X ((b : ℤ) < ·)) ≫ hE' X := by
        rw [h1, assoc]
    _ = tl X b ≫ p ≫ (chi X ((b : ℤ) < ·) ≫ hE' X) := by simp only [assoc]
    _ = 0 := by
        rw [chi_comp_chi_eq_zero X (P := ((b : ℤ) < ·)) (P' := (· < 0)) fun v h1 h2 ↦ by omega,
          comp_zero, comp_zero]

omit hp in
lemma hE'_p_tl : hE' X ≫ p ≫ tl X b = 0 := by
  have h1 : chi X ((b : ℤ) < ·) ≫ p ≫ tl X b = p ≫ tl X b :=
    comp_chi_eq hb fun v w hv hw ↦ by rw [abs_le] at hw; omega
  calc hE' X ≫ p ≫ tl X b = hE' X ≫ chi X ((b : ℤ) < ·) ≫ p ≫ tl X b := by rw [h1]
    _ = (hE' X ≫ chi X ((b : ℤ) < ·)) ≫ p ≫ tl X b := by rw [assoc]
    _ = 0 := by
        rw [chi_comp_chi_eq_zero X (P := (· < 0)) (P' := ((b : ℤ) < ·)) fun v h1 h2 ↦ by omega,
          zero_comp]

/-- `K χ' = χ'` (operator order; `χ' ≫ K = χ'`). -/
lemma tl_KK : tl X b ≫ KK p = tl X b :=
  ring_K_tail (h := hE X) hp hE_add
    (chi_comp_chi_eq_zero X fun v h1 h2 ↦ by omega)
    ((assoc (tl X b) p (hE' X)).trans (tl_p_hE' hb))

/-- `χ' K = χ'` (operator order; `K ≫ χ' = χ'`). -/
lemma KK_tl : KK p ≫ tl X b = tl X b :=
  ring_tail_K (h := hE X) hp hE_add
    (chi_comp_chi_eq_zero X fun v h1 h2 ↦ by omega)
    ((assoc (hE' X) p (tl X b)).trans (hE'_p_tl hb))

omit hp hb in
lemma tl_tl : tl X b ≫ tl X b = tl X b := chi_idem _ X

/-- `A = K χ_{≤ 2b}`. -/
lemma AA_eq : AA p b = KK p ≫ hd X b := by
  have e : hd X b = 1 - tl X b := eq_sub_of_add_eq hd_add
  have htK : tl X b * KK p = tl X b := KK_tl hp hb
  change KK p - tl X b = hd X b * KK p
  rw [e, sub_mul, one_mul, htK]

/-- Block identity `(1)`: `A ≫ A + P₁ ≫ P₋₁ = A`. -/
lemma AA_AA : AA p b ≫ AA p b + P1 p ≫ Pm p = AA p b := by
  have hKK : KK p * KK p = KK p - Pm p * P1 p := eq_sub_of_add_eq (ring_KK hp hE_idem)
  have hKt : KK p * tl X b = tl X b := tl_KK hp hb
  have htK : tl X b * KK p = tl X b := KK_tl hp hb
  have htt : tl X b * tl X b = tl X b := tl_tl
  change AA p b * AA p b + Pm p * P1 p = AA p b
  rw [AA]
  noncomm_ring [hKK, hKt, htK, htt]

/-- Block identity `(2)`: `P₋₁ ≫ A + P₀ ≫ P₋₁ = P₋₁`. -/
lemma Pm_AA : Pm p ≫ AA p b + P0 p ≫ Pm p = Pm p := by
  have hKPm : KK p * Pm p = Pm p - Pm p * P0 p := eq_sub_of_add_eq (ring_KPm hp hE_idem)
  have htPm : tl X b * Pm p = 0 := Pm_tl hp hb
  change AA p b * Pm p + Pm p * P0 p = Pm p
  rw [AA]
  noncomm_ring [hKPm, htPm]

/-- Block identity `(3)`: `A ≫ P₁ + P₁ ≫ P₀ = P₁`. -/
lemma AA_P1 : AA p b ≫ P1 p + P1 p ≫ P0 p = P1 p := by
  have hP1K : P1 p * KK p = P1 p - P0 p * P1 p := eq_sub_of_add_eq (ring_P1K hp hE_idem)
  have hP1t : P1 p * tl X b = 0 := tl_P1 hp hb
  change P1 p * AA p b + P0 p * P1 p = P1 p
  rw [AA]
  noncomm_ring [hP1K, hP1t]

/-- `P₀` commutes with `χ_W`. -/
lemma P0_χW : P0 p ≫ χW X b = χW X b ≫ P0 p := by
  have e : P0 p = hE X - P1 p - Pm p := ring_P0_eq
  rw [e, sub_comp, sub_comp, comp_sub, comp_sub, P1_χW hp hb, Pm_χW hp hb, χW_P1 hp hb,
    χW_Pm hp hb, chi_comm]

end FactsX

/-! ### The maps `u_k`, `us_k` and the periodic idempotent `Π` -/

section FactsC

variable {Y : InvCat} {l : ℕ} {X : Lpow l (Y.cz : AddCat)} {p : Operator X} {b : ℕ}

open CZ.Lpow CZ.Corner CZ.Window

@[reassoc]
lemma πE_ιE : (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).πE ≫
    (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).ιE = χW X b := by
  rw [← Functor.map_comp]; rfl

lemma ιE_χW : (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).ιE ≫ χW X b =
    (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).ιE := by
  rw [χW, chi, ← Functor.map_comp, Splitting.idem, ← assoc, Splitting.ιE_πE, id_comp]

lemma χW_πE : χW X b ≫ (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).πE =
    (Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).πE := by
  rw [χW, chi, ← Functor.map_comp, Splitting.idem, assoc, Splitting.ιE_πE, comp_id]

@[reassoc]
lemma uu_χW (k : ℤ) : uu X b k ≫ χW X b = uu X b k := by
  rw [uu, assoc, ιE_χW]

@[reassoc]
lemma χW_us (k : ℤ) : χW X b ≫ us X b k = us X b k := by
  rw [us, ← assoc, χW_πE]

@[reassoc]
lemma us_uu_self (k : ℤ) : us X b k ≫ uu X b k = χW X b := by
  have e : (Lpow.incl (Y.cz : AddCat) l).map (Us (ZW X b) k) ≫
      (Lpow.incl (Y.cz : AddCat) l).map (U (ZW X b) k) = 𝟙 _ := by
    rw [← Functor.map_comp, Us_comp_U_self, CategoryTheory.Functor.map_id]
  rw [us, uu, assoc, reassoc_of% e, πE_ιE]

@[reassoc]
lemma us_uu_ne {j k : ℤ} (h : j ≠ k) : us X b j ≫ uu X b k = 0 := by
  have e : (Lpow.incl (Y.cz : AddCat) l).map (Us (ZW X b) j) ≫
      (Lpow.incl (Y.cz : AddCat) l).map (U (ZW X b) k) = 0 := by
    rw [← Functor.map_comp, Us_comp_U, ite_eq_right h, Functor.map_zero]
  rw [us, uu, assoc, reassoc_of% e, zero_comp, comp_zero]

@[reassoc]
lemma chi_uu {P : ℤ → Prop} [DecidablePred P] {k : ℤ} (h : P k) :
    chi (CC X b) P ≫ uu X b k = uu X b k := by
  have e : chi (CC X b) P ≫ (Lpow.incl (Y.cz : AddCat) l).map (U (ZW X b) k) =
      (Lpow.incl (Y.cz : AddCat) l).map (U (ZW X b) k) := by
    rw [chi, ← Functor.map_comp, cut_comp_U, ite_eq_left h]
  rw [uu, reassoc_of% e]

@[reassoc]
lemma chi_uu_zero {P : ℤ → Prop} [DecidablePred P] {k : ℤ} (h : ¬P k) :
    chi (CC X b) P ≫ uu X b k = 0 := by
  have e : chi (CC X b) P ≫ (Lpow.incl (Y.cz : AddCat) l).map (U (ZW X b) k) = 0 := by
    rw [chi, ← Functor.map_comp, cut_comp_U, ite_eq_right h, Functor.map_zero]
  rw [uu, reassoc_of% e, zero_comp]

@[reassoc]
lemma us_chi {P : ℤ → Prop} [DecidablePred P] {k : ℤ} (h : P k) :
    us X b k ≫ chi (CC X b) P = us X b k := by
  have e : (Lpow.incl (Y.cz : AddCat) l).map (Us (ZW X b) k) ≫ chi (CC X b) P =
      (Lpow.incl (Y.cz : AddCat) l).map (Us (ZW X b) k) := by
    rw [chi, ← Functor.map_comp, Us_comp_cut, ite_eq_left h]
  rw [us, assoc, e]

@[reassoc]
lemma us_chi_zero {P : ℤ → Prop} [DecidablePred P] {k : ℤ} (h : ¬P k) :
    us X b k ≫ chi (CC X b) P = 0 := by
  have e : (Lpow.incl (Y.cz : AddCat) l).map (Us (ZW X b) k) ≫ chi (CC X b) P = 0 := by
    rw [chi, ← Functor.map_comp, Us_comp_cut, ite_eq_right h, Functor.map_zero]
  rw [us, assoc, e, comp_zero]

/-- The `w`-coefficients of `P_W(w)`. -/
abbrev FF (p : Operator X) (b : ℕ) (n : ℤ) :
    (Lpow l (Y.cz : AddCat)).Mor (ZW X b).obj (ZW X b).obj :=
  winRes (2 * b) (symbCoeff (P0 p) (P1 p) (Pm p) n)

lemma FF_eq_zero {n : ℤ} (hn : n < -1 ∨ 1 < n) : FF p b n = 0 := by
  simp only [FF, winRes, symbCoeff_eq_zero _ _ _ hn, zero_comp, comp_zero]

lemma FF_eq_zero' (n : ℤ) (hn : n ∉ ({-1, 0, 1} : Finset ℤ)) : FF p b n = 0 :=
  FF_eq_zero (by simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hn; omega)

lemma coeff_Pt (n : ℤ) (α : Fin l → ℤ) :
    Lpow.coeff (Fin.cons n α : Fin (l + 1) → ℤ) ((Lpow.map (l + 1) (bddIncl Y)).map (Pt p b)) =
      Lpow.coeff α (FF p b n) :=
  coeff_bddRes_symb (2 * b) (P0 p) (P1 p) (Pm p) n α

/-- `Π u₁ = u₂ P₋₁ χ_W + u₁ P₀ χ_W + u₀ P₁ χ_W` (Lean order). -/
@[reassoc]
lemma Pi_uu1 : Pi p b ≫ uu X b 1 =
    uu X b 2 ≫ Pm p ≫ χW X b + uu X b 1 ≫ P0 p ≫ χW X b + uu X b 0 ≫ P1 p ≫ χW X b := by
  have h := perSum_comp_U_assoc (P := Pt p b) (F := FF p b) coeff_Pt {-1, 0, 1} FF_eq_zero' 1
    ((Lpow.incl (Y.cz : AddCat) l).map (CZ.cut X (win (2 * b))).ιE)
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton,
    show (1 : ℤ) - -1 = 2 by norm_num, sub_zero, sub_self] at h
  simp only [FF, symbCoeff_neg_one, symbCoeff_zero, symbCoeff_one, add_comp, assoc,
    πE_ιE] at h
  rw [Pi, uu, h]
  simp only [uu, assoc]
  abel

/-- `us₁ Π = χ_W P₋₁ us₀ + χ_W P₀ us₁ + χ_W P₁ us₂` (Lean order). -/
@[reassoc]
lemma us1_Pi : us X b 1 ≫ Pi p b =
    χW X b ≫ Pm p ≫ us X b 0 + χW X b ≫ P0 p ≫ us X b 1 + χW X b ≫ P1 p ≫ us X b 2 := by
  have h := Us_comp_perSum (P := Pt p b) (F := FF p b) coeff_Pt {-1, 0, 1} FF_eq_zero' 1
  rw [Finset.sum_insert (by decide), Finset.sum_insert (by decide), Finset.sum_singleton,
    show (1 : ℤ) + -1 = 0 by norm_num, add_zero, show (1 : ℤ) + 1 = 2 by norm_num] at h
  simp only [FF, symbCoeff_neg_one, symbCoeff_zero, symbCoeff_one, assoc] at h
  rw [Pi, us, assoc, h]
  simp only [us, comp_add, πE_ιE_assoc]
  abel

/-- The corner `ζ₊ Π ζ₋ = u₁ P₋₁ us₀`. -/
@[reassoc]
lemma zp_Pi_zm : zp X b ≫ Pi p b ≫ zm X b = uu X b 1 ≫ Pm p ≫ us X b 0 := by
  have h := chi_comp_perSum_comp_chi_pos_neg (P := Pt p b) (F := FF p b) coeff_Pt
    fun n hn ↦ FF_eq_zero hn
  simp only [FF, symbCoeff_neg_one, assoc] at h
  rw [Pi, h]
  simp only [uu, us, assoc]

/-- The corner `ζ₋ Π ζ₊ = u₀ P₁ us₁`. -/
@[reassoc]
lemma zm_Pi_zp : zm X b ≫ Pi p b ≫ zp X b = uu X b 0 ≫ P1 p ≫ us X b 1 := by
  have h := chi_comp_perSum_comp_chi_neg_pos (P := Pt p b) (F := FF p b) coeff_Pt
    fun n hn ↦ FF_eq_zero hn
  simp only [FF, symbCoeff_one, assoc] at h
  rw [Pi, h]
  simp only [uu, us, assoc]

end FactsC

/-! ### Idempotence of the symbol and of `Π` -/

section Idem

variable {Y : InvCat} {l : ℕ} {X : Lpow l (Y.cz : AddCat)} {p : Operator X} {b : ℕ}
  (hp : p ≫ p = p)
include hp

open CZ.Lpow CZ.Corner

lemma sy_idem : sy p ≫ sy p = sy p := by
  rw [sy, symb_comp_symb, P0_P0 hp, P0_P1 hp, P0_Pm hp, P1_P1 hp, Pm_Pm hp, ext_zero, zero_comp,
    zero_comp, add_zero, add_zero]

variable (hb : PropLE' p b)
include hb

lemma sy_χW : sy p ≫ ext (χW X b) = ext (χW X b) ≫ sy p := by
  rw [sy, symb_comp_ext, ext_comp_symb, P0_χW hp hb, P1_χW hp hb, χW_P1 hp hb, Pm_χW hp hb,
    χW_Pm hp hb]

lemma winRes_sy_idem :
    winRes (2 * b) (sy p) ≫ winRes (2 * b) (sy p) = winRes (2 * b) (sy p) := by
  have e : (Lpow.incl (Y.cz : AddCat) (l + 1)).map (CZ.cut X (win (2 * b))).πE ≫
      (Lpow.incl (Y.cz : AddCat) (l + 1)).map (CZ.cut X (win (2 * b))).ιE = ext (χW X b) := by
    rw [← Functor.map_comp, ext_chi]; rfl
  have e2 : (Lpow.incl (Y.cz : AddCat) (l + 1)).map (CZ.cut X (win (2 * b))).ιE ≫
      ext (χW X b) = (Lpow.incl (Y.cz : AddCat) (l + 1)).map (CZ.cut X (win (2 * b))).ιE := by
    rw [← e, ← assoc, ← Functor.map_comp, Splitting.ιE_πE, CategoryTheory.Functor.map_id,
      id_comp]
  simp only [winRes, assoc]
  rw [reassoc_of% e, reassoc_of% (sy_χW hp hb), reassoc_of% e2, reassoc_of% (sy_idem hp)]

lemma Pt_idem : Pt p b ≫ Pt p b = Pt p b := bddRes_idem (2 * b) (winRes_sy_idem hp hb)

lemma Pi_idem : Pi p b ≫ Pi p b = Pi p b := by
  simp only [Pi, perSum, ← Functor.map_comp, Pt_idem hp hb]

end Idem

/-! ### The idempotent `Q` on `X ⊕ C` -/

section Blocks

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V] {X C : V}

/-- Products of `2 × 2` block matrices on `X ⊞ C`. -/
lemma blocks_comp (A A' : X ⟶ X) (B B' : C ⟶ X) (G G' : X ⟶ C) (S S' : C ⟶ C) :
    (biprod.fst ≫ A ≫ biprod.inl + biprod.snd ≫ B ≫ biprod.inl + biprod.fst ≫ G ≫ biprod.inr +
      biprod.snd ≫ S ≫ biprod.inr) ≫
    (biprod.fst ≫ A' ≫ biprod.inl + biprod.snd ≫ B' ≫ biprod.inl + biprod.fst ≫ G' ≫ biprod.inr +
      biprod.snd ≫ S' ≫ biprod.inr) =
    biprod.fst ≫ (A ≫ A' + G ≫ B') ≫ biprod.inl + biprod.snd ≫ (B ≫ A' + S ≫ B') ≫ biprod.inl +
      biprod.fst ≫ (A ≫ G' + G ≫ S') ≫ biprod.inr +
      biprod.snd ≫ (B ≫ G' + S ≫ S') ≫ biprod.inr := by
  simp only [add_comp, comp_add, assoc, biprod.inl_fst_assoc, biprod.inl_snd_assoc,
    biprod.inr_fst_assoc, biprod.inr_snd_assoc, zero_comp, comp_zero, add_zero, zero_add]
  abel

end Blocks

section Q

variable {Y : InvCat} {l : ℕ} {X : Lpow l (Y.cz : AddCat)} {p : Operator X} {b : ℕ}

open CZ.Lpow CZ.Corner

variable (p b) in
/-- **The idempotent `Q = [[K - χ', u₁ P₋₁], [P₁ us₁, ζ₊ Π ζ₊]]` on `T = X ⊕ C`.** -/
def QQ : Operator (X ⊞ CC X b) :=
  biprod.fst ≫ AA p b ≫ biprod.inl + biprod.snd ≫ BB p b ≫ biprod.inl +
    biprod.fst ≫ GG p b ≫ biprod.inr + biprod.snd ≫ SS p b ≫ biprod.inr

variable (hp : p ≫ p = p) (hb : PropLE' p b)
include hp hb

lemma block1 : AA p b ≫ AA p b + GG p b ≫ BB p b = AA p b := by
  rw [GG, BB, assoc, us_uu_self_assoc, χW_Pm hp hb, AA_AA hp hb]

lemma block2 : BB p b ≫ AA p b + SS p b ≫ BB p b = BB p b := by
  have e : SS p b ≫ BB p b = uu X b 1 ≫ P0 p ≫ Pm p := by
    rw [SS, BB, assoc, assoc, chi_uu_assoc (P := ((1 : ℤ) ≤ ·)) (k := 1) le_rfl, Pi_uu1_assoc]
    simp only [add_comp, comp_add, assoc,
      chi_uu_assoc (P := ((1 : ℤ) ≤ ·)) (k := 1) le_rfl,
      chi_uu_zero_assoc (P := ((1 : ℤ) ≤ ·)) (k := 0) (by norm_num), χW_Pm hp hb,
      Pm_Pm hp, comp_zero, zero_comp, zero_add, add_zero]
  rw [e, BB, assoc, ← comp_add, Pm_AA hp hb]

lemma block3 : AA p b ≫ GG p b + GG p b ≫ SS p b = GG p b := by
  have e : GG p b ≫ SS p b = P1 p ≫ P0 p ≫ us X b 1 := by
    rw [GG, SS, assoc, us_chi_assoc (P := ((1 : ℤ) ≤ ·)) (k := 1) le_rfl, us1_Pi_assoc]
    simp only [add_comp, comp_add, assoc,
      us_chi (P := ((1 : ℤ) ≤ ·)) (k := 2) (by norm_num),
      us_chi (P := ((1 : ℤ) ≤ ·)) (k := 1) le_rfl,
      us_chi_zero (P := ((1 : ℤ) ≤ ·)) (k := 0) (by norm_num), P1_χW_assoc hp hb,
      P1_P1_assoc hp, comp_zero, zero_comp, add_zero, zero_add]
  rw [e, GG, ← assoc, ← assoc, ← add_comp, AA_P1 hp hb]

lemma block4 : BB p b ≫ GG p b + SS p b ≫ SS p b = SS p b := by
  have hzz : zp X b ≫ zp X b = zp X b := chi_idem _ _
  have hmm : zm X b ≫ zm X b = zm X b := chi_idem _ _
  have hsum : chi (CC X b) ((1 : ℤ) ≤ ·) + chi (CC X b) (· ≤ (0 : ℤ)) = 𝟙 _ :=
    chi_add_chi (CC X b) fun v ↦ by constructor <;> intro h <;> omega
  have hBG : BB p b ≫ GG p b = (zp X b ≫ Pi p b ≫ zm X b) ≫ (zm X b ≫ Pi p b ≫ zp X b) := by
    rw [zp_Pi_zm, zm_Pi_zp, BB, GG]
    simp only [assoc, us_uu_self_assoc, χW_P1_assoc hp hb]
  have key : SS p b ≫ SS p b + (zp X b ≫ Pi p b ≫ zm X b) ≫ (zm X b ≫ Pi p b ≫ zp X b) =
      zp X b ≫ Pi p b ≫ zp X b := by
    calc SS p b ≫ SS p b + (zp X b ≫ Pi p b ≫ zm X b) ≫ (zm X b ≫ Pi p b ≫ zp X b)
        = zp X b ≫ Pi p b ≫ zp X b ≫ Pi p b ≫ zp X b +
            zp X b ≫ Pi p b ≫ zm X b ≫ Pi p b ≫ zp X b := by
          simp only [SS, assoc, reassoc_of% hzz, reassoc_of% hmm]
      _ = zp X b ≫ Pi p b ≫ (chi (CC X b) ((1 : ℤ) ≤ ·) + chi (CC X b) (· ≤ (0 : ℤ))) ≫
            Pi p b ≫ zp X b := by
          simp only [add_comp, comp_add]
      _ = zp X b ≫ Pi p b ≫ zp X b := by
          rw [hsum, id_comp, reassoc_of% (Pi_idem hp hb)]
  rw [hBG, add_comm, key]
  rfl

lemma QQ_idem : QQ p b ≫ QQ p b = QQ p b := by
  rw [QQ, blocks_comp, block1 hp hb, block2 hp hb, block3 hp hb, block4 hp hb]

end Q

/-! ### Supports and the germ lemma -/

section Supports

variable {Y : InvCat} {l : ℕ} {X : Lpow l (Y.cz : AddCat)} {p : Operator X} {b : ℕ}

open CZ.Lpow CZ.Corner

lemma rightSupp_hE : RightSupp (hE X) := ⟨0, suppIn_chi X _⟩

lemma rightSupp_tl : RightSupp (tl X b) := ⟨_, suppIn_chi X _⟩

lemma leftSupp_hd : LeftSupp (hd X b) := ⟨_, suppIn_chi X _⟩

lemma rightSupp_zp : RightSupp (zp X b) := ⟨1, suppIn_chi _ _⟩

lemma leftSupp_zm : LeftSupp (zm X b) := ⟨0, suppIn_chi _ _⟩

lemma rightSupp_Pm : RightSupp (Pm p) := by
  change RightSupp (p ≫ hE X ≫ (1 - p))
  exact (rightSupp_hE.comp_right _).comp_left _

lemma rightSupp_P1 : RightSupp (P1 p) := by
  change RightSupp ((1 - p) ≫ hE X ≫ p)
  exact (rightSupp_hE.comp_right _).comp_left _

variable (hp : p ≫ p = p) (hb : PropLE' p b)
include hp hb

lemma leftSupp_Pm : LeftSupp (Pm p) :=
  ⟨_, (suppIn_Pm hp hb).mono fun _ hv ↦ hv.2⟩

lemma leftSupp_P1 : LeftSupp (P1 p) :=
  ⟨_, (suppIn_P1 hp hb).mono fun _ hv ↦ hv.2⟩

lemma leftSupp_AA : LeftSupp (AA p b) := by
  rw [AA_eq hp hb]
  exact leftSupp_hd.comp_left _

omit hp hb in
lemma rightSupp_p_sub_AA : RightSupp (p - AA p b) := by
  have e : p - AA p b = tl X b - (1 - p) * hE X * (1 - p) := by
    rw [AA, KK]; abel
  rw [e]
  exact rightSupp_tl.sub ((rightSupp_hE.comp_right _).comp_left _)

omit hp hb in
lemma rightSupp_BB : RightSupp (BB p b) := by
  rw [BB]; exact rightSupp_Pm.comp_left _

omit hp hb in
lemma rightSupp_GG : RightSupp (GG p b) := by
  rw [GG]; exact rightSupp_P1.comp_right _

omit hp hb in
lemma rightSupp_SS : RightSupp (SS p b) := by
  change RightSupp (zp X b ≫ Pi p b ≫ zp X b)
  exact (rightSupp_zp.comp_left _).comp_left _

lemma leftSupp_BB : LeftSupp (BB p b) := by
  rw [BB]; exact (leftSupp_Pm hp hb).comp_left _

lemma leftSupp_GG : LeftSupp (GG p b) := by
  rw [GG]; exact (leftSupp_P1 hp hb).comp_right _

omit hp hb in
/-- `Q - (p ⊕ 0)` is right-supported. -/
lemma rightSupp_diff₁ :
    RightSupp (biprod.fst ≫ p ≫ biprod.inl - 𝟙 _ ≫ QQ p b ≫ 𝟙 (X ⊞ CC X b)) := by
  rw [id_comp, comp_id, QQ]
  have h1 : RightSupp (biprod.fst (X := X) (Y := CC X b) ≫ p ≫ biprod.inl (X := X) (Y := CC X b) -
      biprod.fst ≫ AA p b ≫ biprod.inl) := by
    rw [← comp_sub, ← sub_comp]
    exact ((rightSupp_p_sub_AA (p := p) (b := b)).comp_right _).comp_left _
  have e : biprod.fst ≫ p ≫ biprod.inl - (biprod.fst ≫ AA p b ≫ biprod.inl +
      biprod.snd ≫ BB p b ≫ biprod.inl + biprod.fst ≫ GG p b ≫ biprod.inr +
      biprod.snd ≫ SS p b ≫ biprod.inr) =
      (biprod.fst ≫ p ≫ biprod.inl - biprod.fst ≫ AA p b ≫ biprod.inl) -
        biprod.snd ≫ BB p b ≫ biprod.inl - biprod.fst ≫ GG p b ≫ biprod.inr -
        biprod.snd ≫ SS p b ≫ biprod.inr := by abel
  rw [e]
  exact ((h1.sub (((rightSupp_BB (p := p) (b := b)).comp_right _).comp_left _)).sub
    (((rightSupp_GG (p := p) (b := b)).comp_right _).comp_left _)).sub
    ((rightSupp_SS.comp_right _).comp_left _)

/-- `Q - (0 ⊕ Π)` is left-supported. -/
lemma leftSupp_diff₂ :
    LeftSupp (𝟙 (X ⊞ CC X b) ≫ QQ p b ≫ 𝟙 _ - biprod.snd ≫ Pi p b ≫ biprod.inr) := by
  rw [id_comp, comp_id, QQ]
  have hsum : chi (CC X b) ((1 : ℤ) ≤ ·) + chi (CC X b) (· ≤ (0 : ℤ)) = 𝟙 _ :=
    chi_add_chi (CC X b) fun v ↦ by constructor <;> intro h <;> omega
  have e1 : Pi p b = (chi (CC X b) ((1 : ℤ) ≤ ·) + chi (CC X b) (· ≤ (0 : ℤ))) ≫ Pi p b ≫
      (chi (CC X b) ((1 : ℤ) ≤ ·) + chi (CC X b) (· ≤ (0 : ℤ))) := by
    rw [hsum, id_comp, comp_id]
  have h4 : LeftSupp (biprod.snd (X := X) (Y := CC X b) ≫ SS p b ≫ biprod.inr -
      biprod.snd ≫ Pi p b ≫ biprod.inr (X := X) (Y := CC X b)) := by
    have e : biprod.snd (X := X) (Y := CC X b) ≫ SS p b ≫ biprod.inr -
        biprod.snd ≫ Pi p b ≫ biprod.inr (X := X) (Y := CC X b) =
        -(biprod.snd ≫ chi (CC X b) ((1 : ℤ) ≤ ·) ≫ Pi p b ≫ chi (CC X b) (· ≤ (0 : ℤ)) ≫
          biprod.inr) -
        (biprod.snd ≫ chi (CC X b) (· ≤ (0 : ℤ)) ≫ Pi p b ≫ chi (CC X b) ((1 : ℤ) ≤ ·) ≫
          biprod.inr +
         biprod.snd ≫ chi (CC X b) (· ≤ (0 : ℤ)) ≫ Pi p b ≫ chi (CC X b) (· ≤ (0 : ℤ)) ≫
          biprod.inr) := by
      conv_lhs => rw [e1]
      simp only [SS, zp, add_comp, comp_add, assoc]
      abel
    rw [e]
    exact ((((leftSupp_zm.comp_right _).comp_left _).comp_left _).comp_left _).neg.sub
      (((leftSupp_zm.comp_right _).comp_left _).add ((leftSupp_zm.comp_right _).comp_left _))
  have e : biprod.fst ≫ AA p b ≫ biprod.inl + biprod.snd ≫ BB p b ≫ biprod.inl +
      biprod.fst ≫ GG p b ≫ biprod.inr + biprod.snd ≫ SS p b ≫ biprod.inr -
      biprod.snd ≫ Pi p b ≫ biprod.inr =
      biprod.fst ≫ AA p b ≫ biprod.inl + biprod.snd ≫ BB p b ≫ biprod.inl +
        biprod.fst ≫ GG p b ≫ biprod.inr +
        (biprod.snd ≫ SS p b ≫ biprod.inr - biprod.snd ≫ Pi p b ≫ biprod.inr) := by abel
  rw [e]
  exact (((((leftSupp_AA hp hb).comp_right _).comp_left _).add
    (((leftSupp_BB hp hb).comp_right _).comp_left _)).add
    (((leftSupp_GG hp hb).comp_right _).comp_left _)).add h4

/-- **`(X, p) ∼ (C, Π)`**: the controlled Bass splitting, before identifying `Π = Π(E)`. -/
theorem stablyIso_Pi :
    StablyIso (⟨X, p, hp⟩ : Karoubi (Lpow l (Y.cz : AddCat)).carrier)
      ⟨CC X b, Pi p b, Pi_idem hp hb⟩ :=
  (germ_right' (Z := X) (Z' := X ⊞ CC X b) (T := X ⊞ CC X b) biprod.inl biprod.fst
    biprod.inl_fst (𝟙 _) (𝟙 _) (id_comp _) hp (QQ_idem hp hb) rightSupp_diff₁).trans
  (germ_left' (Z := X ⊞ CC X b) (Z' := CC X b) (T := X ⊞ CC X b) (𝟙 _) (𝟙 _) (id_comp _)
    biprod.inr biprod.snd biprod.inr_snd (QQ_idem hp hb) (Pi_idem hp hb) (leftSupp_diff₂ hp hb))

end Supports

end BassPZ

open BassPZ CZ.Corner in
/-- **Theorem B (controlled Bass splitting)**, `blueprint/negK-high.md` §3.1: every Kar object
`(X, p)` of `L^l(C_ℤ Y)` is stably isomorphic to `Π(E)` for the Kar object
`E = (ΣX_W, Σ(χ_W (h + (w - 1) phq + (w⁻¹ - 1) qhp) χ_W))` of `L^{l+1} Y`. -/
theorem theoremB : TheoremBStatement := by
  intro Y l X p hp
  obtain ⟨b, hb⟩ := CZ.Lpow.exists_propLE' p
  refine ⟨⟨CZ.Window.pt (ZW X b), (Lpow.map (l + 1) (sumFun Y)).map (Pt p b), ?_⟩, ?_⟩
  · rw [← Functor.map_comp, Pt_idem hp hb]
  · exact stablyIso_Pi hp hb

end

end HSFormal.LTheory

end

end _Consolidated_009

-- Source: HSFormal.LTheory.Model.NegK.High.RegKarFib
section _Consolidated_010

@[expose] public section

/-!
# Theorem R, Karoubi form: fibrewise matrices (NegKHigh module N13, helper `RegKarFib`)

`blueprint/negK-high.md` §4 "Kar form (dictionary)".

A **fibrewise matrix representation** `FibMat D rank R` of a bundled additive category `D` sends
each morphism `f : X ⟶ Y` to matrices `mat f i : Matrix (Fin (rank X i)) (Fin (rank Y i)) (R i)`,
additively, with `f ≫ g ↦ mat f i * mat g i` (the `vecMul` convention of `FreeQGMat`), jointly
faithfully and fully, objects having finite support.

* `FibMat.laurent`: `Laurent D` has fibre matrices over `R i [T;T⁻¹]`
  (`coeff_lmat`: coefficients of the matrix entries are the matrices of the coefficients).
* `FibMat.lpow l`: `Lpow l D` has fibre matrices over `lpRing l (R i)` (same recursion, newest
  variable innermost), with the coefficient formula `lpCoeff_lpow_mat` (`lpCoeff` the coefficients
  of `lpRing`, `lpRing_ext`, `lpCoeff_lpRingMap`).
* `FibMat.pos`: `LaurentPos D` has fibre matrices over `R i [X]`, and **the faces functor**
  `ι⁺ = Lpow.map l (LaurentPos.incl D)` acts on fibre matrices by `lpRingMap l toLaurent`
  (`lpow_mat_incl`), i.e. by `faceMap` of `RegLocal`.
* `MatKarIso.split`: a Karoubi isomorphism `e ⊕ f ≅ g` of matrices in components.
* **`FibMat.exists_karoubi_iso`** (assembly): if the matrix form of Theorem R holds at every
  fibre (`hR`) and objects of smaller support can be formed (`hmk`), then every Kar object `E` of
  `L^{l+1} D` satisfies `E ⊞ ι⁺Q₁ ≅ ι⁺Q₀` in `Karoubi`, for Kar objects `Q₀, Q₁` of `L^l(L⁺ D)`.
  Fibres where `E` vanishes get `Q₀ = Q₁ = 0`, so `Q_j` have finite support inside that of `E`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.Reg

open CategoryTheory Limits Preadditive

noncomputable section

universe w v u

/-- **Fibrewise matrix representation** of a bundled additive category `D`: every morphism
`f : X ⟶ Y` is a family of matrices `mat f i : Matrix (Fin (rank X i)) (Fin (rank Y i)) (R i)`,
additively, with composition `f ≫ g ↦ mat f i * mat g i` (the `vecMul` convention of
`FreeQGMat`), jointly faithfully and fully, and objects have finite support. -/
structure FibMat (D : AddCat.{v, u}) (rank : D.carrier → ℕ → ℕ) (R : ℕ → RingCat.{w}) where
  /-- The fibre matrices. -/
  mat : ∀ {X Y : D.carrier}, D.Mor X Y → ∀ i, Matrix (Fin (rank X i)) (Fin (rank Y i)) (R i)
  mat_add : ∀ {X Y : D.carrier} (f g : D.Mor X Y) (i : ℕ), mat (f + g) i = mat f i + mat g i
  mat_comp : ∀ {X Y Z : D.carrier} (f : D.Mor X Y) (g : D.Mor Y Z) (i : ℕ),
    mat (f ≫ g) i = mat f i * mat g i
  mat_id : ∀ (X : D.carrier) (i : ℕ), mat (D.idMor X) i = 1
  ext : ∀ {X Y : D.carrier} {f g : D.Mor X Y}, (∀ i, mat f i = mat g i) → f = g
  full : ∀ {X Y : D.carrier} (A : ∀ i, Matrix (Fin (rank X i)) (Fin (rank Y i)) (R i)),
    ∃ f : D.Mor X Y, ∀ i, mat f i = A i
  finite : ∀ X : D.carrier, {i | rank X i ≠ 0}.Finite

namespace FibMat

variable {D : AddCat.{v, u}} {rank : D.carrier → ℕ → ℕ} {R : ℕ → RingCat.{w}}
  (M : FibMat D rank R)

lemma mat_zero {X Y : D.carrier} (i : ℕ) : M.mat (0 : D.Mor X Y) i = 0 := by
  have h := M.mat_add (0 : D.Mor X Y) 0 i
  rw [add_zero] at h
  exact (left_eq_add.mp h)

/-- `mat` at fibre `i` as an additive map. -/
def matHom {X Y : D.carrier} (i : ℕ) :
    D.Mor X Y →+ Matrix (Fin (rank X i)) (Fin (rank Y i)) (R i) where
  toFun f := M.mat f i
  map_zero' := M.mat_zero i
  map_add' f g := M.mat_add f g i

lemma mat_sum {X Y : D.carrier} {ι : Type*} (s : Finset ι) (f : ι → D.Mor X Y) (i : ℕ) :
    M.mat (∑ j ∈ s, f j) i = ∑ j ∈ s, M.mat (f j) i :=
  map_sum (M.matHom (X := X) (Y := Y) i) f s

lemma mat_neg {X Y : D.carrier} (f : D.Mor X Y) (i : ℕ) : M.mat (-f) i = -M.mat f i :=
  map_neg (M.matHom (X := X) (Y := Y) i) f

lemma mat_sub {X Y : D.carrier} (f g : D.Mor X Y) (i : ℕ) :
    M.mat (f - g) i = M.mat f i - M.mat g i :=
  map_sub (M.matHom (X := X) (Y := Y) i) f g

lemma eq_zero_of_mat {X Y : D.carrier} {f : D.Mor X Y} (h : ∀ i, M.mat f i = 0) : f = 0 :=
  M.ext fun i ↦ by rw [h, M.mat_zero]

end FibMat

/-! ### The Laurent extension -/

namespace FibMat

open LaurentPolynomial

variable {D : AddCat.{v, u}} {rank : D.carrier → ℕ → ℕ} {R : ℕ → RingCat.{w}}
  (M : FibMat D rank R)

/-- The Laurent ring of the fibre ring. -/
abbrev lRing (R : ℕ → RingCat.{w}) (i : ℕ) : RingCat.{w} := RingCat.of (LaurentPolynomial (R i))

/-- The matrix of a Laurent morphism: `∑ₙ (mat (coeff n f)) Tⁿ`. -/
def lmat {X Y : D.carrier} (f : (Laurent D).Mor X Y) (i : ℕ) :
    Matrix (Fin (rank X i)) (Fin (rank Y i)) (lRing R i) :=
  (Laurent.toFinsupp f).sum fun n a ↦ (M.mat a i).map (fun r ↦ (AddMonoidAlgebra.single n r :
    LaurentPolynomial (R i)))

lemma lmat_add {X Y : D.carrier} (f g : (Laurent D).Mor X Y) (i : ℕ) :
    M.lmat (f + g) i = M.lmat f i + M.lmat g i := by
  unfold lmat
  rw [map_add]
  refine Finsupp.sum_add_index' (fun n ↦ ?_) (fun n a b ↦ ?_)
  · ext; simp [M.mat_zero]
  · ext
    simp only [M.mat_add, Matrix.map_apply, Matrix.add_apply, AddMonoidAlgebra.single_add]

lemma lmat_single {X Y : D.carrier} (n : ℤ) (a : D.Mor X Y) (i : ℕ) :
    M.lmat (Laurent.single n a) i =
      (M.mat a i).map (fun r ↦ (AddMonoidAlgebra.single n r : LaurentPolynomial (R i))) := by
  unfold lmat Laurent.single
  rw [AddEquiv.apply_symm_apply, Finsupp.sum_single_index]
  ext; simp [M.mat_zero]

lemma lmat_zero {X Y : D.carrier} (i : ℕ) : M.lmat (0 : (Laurent D).Mor X Y) i = 0 := by
  unfold lmat
  simp

lemma coeff_lmat {X Y : D.carrier} (f : (Laurent D).Mor X Y) (i : ℕ) (a : Fin (rank X i))
    (b : Fin (rank Y i)) (n : ℤ) :
    (M.lmat f i a b).coeff n = M.mat (Laurent.coeff n f) i a b := by
  induction f using Laurent.induction_linear with
  | zero => simp [lmat_zero, M.mat_zero]
  | add f g hf hg =>
    rw [lmat_add, Matrix.add_apply, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hf, hg,
      Laurent.coeff_add, M.mat_add, Matrix.add_apply]
  | single m c =>
    rw [lmat_single, Matrix.map_apply, AddMonoidAlgebra.coeff_single, Finsupp.single_apply,
      Laurent.coeff_single]
    split_ifs <;> simp [M.mat_zero]


lemma map_single_mul_map_single {S : Type w} [Ring S] {α β γ : Type*} [Fintype β]
    (A : Matrix α β S) (B : Matrix β γ S) (m n : ℤ) :
    A.map (fun r ↦ (AddMonoidAlgebra.single m r : LaurentPolynomial S)) *
      B.map (fun r ↦ (AddMonoidAlgebra.single n r : LaurentPolynomial S)) =
      (A * B).map (fun r ↦ (AddMonoidAlgebra.single (m + n) r : LaurentPolynomial S)) := by
  refine Matrix.ext fun x y ↦ ?_
  simp only [Matrix.mul_apply, Matrix.map_apply, AddMonoidAlgebra.single_mul_single]
  exact (map_sum (AddMonoidAlgebra.singleAddHom (R := S) (m + n)) _ _).symm

lemma lmat_comp {X Y Z : D.carrier} (f : (Laurent D).Mor X Y) (g : (Laurent D).Mor Y Z)
    (i : ℕ) : M.lmat (f ≫ g) i = M.lmat f i * M.lmat g i := by
  induction f using Laurent.induction_linear with
  | zero => rw [zero_comp, lmat_zero, lmat_zero, Matrix.zero_mul]
  | add f f' hf hf' => rw [add_comp, lmat_add, lmat_add, hf, hf', Matrix.add_mul]
  | single m a =>
    induction g using Laurent.induction_linear with
    | zero => rw [comp_zero, lmat_zero, lmat_zero, Matrix.mul_zero]
    | add g g' hg hg' => rw [comp_add, lmat_add, lmat_add, hg, hg', Matrix.mul_add]
    | single n b =>
      rw [Laurent.single_comp_single, lmat_single, lmat_single, lmat_single, M.mat_comp,
        map_single_mul_map_single]

lemma lmat_id (X : D.carrier) (i : ℕ) : M.lmat ((Laurent D).idMor X) i = 1 := by
  change M.lmat (Laurent.single 0 (D.idMor X)) i = 1
  rw [lmat_single, M.mat_id]
  exact Matrix.map_one _ (by simp) rfl

lemma lmat_ext {X Y : D.carrier} {f g : (Laurent D).Mor X Y} (h : ∀ i, M.lmat f i = M.lmat g i) :
    f = g :=
  Laurent.ext fun n ↦ M.ext fun i ↦ by
    ext a b
    rw [← coeff_lmat, ← coeff_lmat, h]

lemma lmat_full {X Y : D.carrier} (A : ∀ i, Matrix (Fin (rank X i)) (Fin (rank Y i)) (lRing R i)) :
    ∃ f : (Laurent D).Mor X Y, ∀ i, M.lmat f i = A i := by
  classical
  choose a ha using fun n : ℤ ↦ M.full (X := X) (Y := Y) fun i ↦ (A i).map fun p ↦ p.coeff n
  let I := (M.finite X).toFinset
  let N : Finset ℤ := I.biUnion fun i ↦ Finset.univ.biUnion fun x ↦ Finset.univ.biUnion
    fun y ↦ (A i x y).coeff.support
  refine ⟨∑ n ∈ N, Laurent.single n (a n), fun i ↦ ?_⟩
  ext x y m
  rw [coeff_lmat, Laurent.coeff_sum]
  simp only [Laurent.coeff_single]
  rw [Finset.sum_ite_eq']
  split_ifs with hm
  · rw [ha, Matrix.map_apply]
  · rw [M.mat_zero, Matrix.zero_apply]
    have hi : i ∈ I := by
      rw [Set.Finite.mem_toFinset, Set.mem_ofPred_eq]
      intro h0
      exact absurd x.2 (by omega)
    symm
    by_contra hne
    exact hm (Finset.mem_biUnion.mpr ⟨i, hi, Finset.mem_biUnion.mpr ⟨x, Finset.mem_univ _,
      Finset.mem_biUnion.mpr ⟨y, Finset.mem_univ _, Finsupp.mem_support_iff.mpr hne⟩⟩⟩)

/-- **The Laurent extension** of a fibrewise matrix representation: matrices over `R i [T;T⁻¹]`. -/
def laurent : FibMat (Laurent D) rank (lRing R) where
  mat f i := M.lmat f i
  mat_add f g i := M.lmat_add f g i
  mat_comp f g i := M.lmat_comp f g i
  mat_id X i := M.lmat_id X i
  ext h := M.lmat_ext h
  full A := M.lmat_full A
  finite := M.finite

lemma laurent_mat {X Y : D.carrier} (f : (Laurent D).Mor X Y) (i : ℕ) :
    M.laurent.mat f i = M.lmat f i := rfl


/-! ### Iterated Laurent extensions -/

/-- **The `l`-fold Laurent extension** of a fibrewise matrix representation: `Lpow l D` has
fibre matrices over `lpRing l (R i)` (both recursions put the newest variable innermost). -/
def lpow : ∀ (l : ℕ) {D : AddCat.{v, u}} {rank : D.carrier → ℕ → ℕ} {R : ℕ → RingCat.{w}},
    FibMat D rank R → FibMat (Lpow l D) rank (fun i ↦ lpRing l (R i))
  | 0, _, _, _, M => M
  | l + 1, _, _, _, M => lpow l M.laurent

end FibMat

/-- The coefficient `lpRing 1 R → R` of `Tⁿ`. -/
def laurentCoeffHom {S : Type w} [Ring S] (n : ℤ) : LaurentPolynomial S →+ S where
  toFun p := p.coeff n
  map_zero' := rfl
  map_add' _ _ := rfl

/-- **Coefficients in `lpRing l R`**, `γ : Fin l → ℤ` (`γ 0` the innermost variable): the
recursion of `Lpow.coeff`. -/
def lpCoeff : ∀ (l : ℕ) {R : RingCat.{w}}, (Fin l → ℤ) → (lpRing l R →+ R)
  | 0, _, _ => AddMonoidHom.id _
  | l + 1, R, γ => (laurentCoeffHom (S := R) (γ 0)).comp
      (lpCoeff l (R := RingCat.of (LaurentPolynomial R)) (Fin.tail γ))

/-- Elements of `lpRing l R` are determined by their coefficients. -/
lemma lpRing_ext : ∀ (l : ℕ) {R : RingCat.{w}} {x y : lpRing l R},
    (∀ γ, lpCoeff l γ x = lpCoeff l γ y) → x = y
  | 0, _, _, _, h => h Fin.elim0
  | l + 1, R, x, y, h => lpRing_ext l (R := RingCat.of (LaurentPolynomial R)) fun α ↦
      LaurentPolynomial.ext fun n ↦ by
        have := h (Fin.cons n α)
        exact this

/-- Coefficients commute with coefficientwise ring homomorphisms. -/
lemma lpCoeff_lpRingMap : ∀ (l : ℕ) {R R' : RingCat.{w}} (φ : R →+* R') (γ : Fin l → ℤ)
    (x : lpRing l R), lpCoeff l γ (lpRingMap l φ x) = φ (lpCoeff l γ x)
  | 0, _, _, _, _, _ => rfl
  | l + 1, R, R', φ, γ, x => by
    have h := lpCoeff_lpRingMap l (R := RingCat.of (LaurentPolynomial R))
      (R' := RingCat.of (LaurentPolynomial R')) (laurentMap φ) (Fin.tail γ) x
    change (lpCoeff l (R := RingCat.of (LaurentPolynomial R')) (Fin.tail γ)
      (lpRingMap l (R := RingCat.of (LaurentPolynomial R))
        (R' := RingCat.of (LaurentPolynomial R')) (laurentMap φ) x) : LaurentPolynomial R').coeff
        (γ 0) = φ ((lpCoeff l (R := RingCat.of (LaurentPolynomial R)) (Fin.tail γ) x :
          LaurentPolynomial R).coeff (γ 0))
    rw [h]
    exact coeff_laurentMap φ _ _

namespace FibMat

/-- **Coefficient formula**: the `γ`-coefficient of the fibre matrix of a morphism of `Lpow l D`
is the fibre matrix of its `γ`-coefficient (`Lpow.coeff`). -/
lemma lpCoeff_lpow_mat : ∀ (l : ℕ) {D : AddCat.{v, u}} {rank : D.carrier → ℕ → ℕ}
    {R : ℕ → RingCat.{w}} (M : FibMat D rank R) {X Y : D.carrier} (f : (Lpow l D).Mor X Y)
    (i : ℕ) (a : Fin (rank X i)) (b : Fin (rank Y i)) (γ : Fin l → ℤ),
    lpCoeff l γ ((M.lpow l).mat f i a b) = M.mat (Lpow.coeff γ f) i a b
  | 0, _, _, _, _, _, _, _, _, _, _, _ => rfl
  | l + 1, D, _, R, M, _, _, f, i, a, b, γ => by
    change ((lpCoeff l (Fin.tail γ)) ((M.laurent.lpow l).mat f i a b)).coeff (γ 0) = _
    rw [lpCoeff_lpow_mat l M.laurent f i a b (Fin.tail γ), laurent_mat, coeff_lmat,
      Lpow.coeff_succ_eq]


end FibMat

/-! ### The polynomial part `L⁺ D` -/

section Pos

open LaurentPolynomial

variable {S : Type w} [Ring S]

lemma coeff_C_mul_T' (a : S) (m n : ℤ) :
    (C a * T m : LaurentPolynomial S).coeff n = if m = n then a else 0 := by
  rw [← single_eq_C_mul_T, AddMonoidAlgebra.coeff_single, Finsupp.single_apply]

lemma coeff_toLaurent_trunc (p : LaurentPolynomial S) (n : ℤ) :
    (Polynomial.toLaurent (trunc p)).coeff n = if 0 ≤ n then p.coeff n else 0 := by
  induction p using LaurentPolynomial.induction_on' with
  | add p q hp hq =>
    rw [map_add, map_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hp, hq,
      AddMonoidAlgebra.coeff_add, Finsupp.add_apply]
    split_ifs <;> simp
  | C_mul_T m a =>
    rw [trunc_C_mul_T, coeff_C_mul_T']
    by_cases hm : 0 ≤ m
    · obtain ⟨k, rfl⟩ := Int.eq_ofNat_of_zero_le hm
      rw [ite_eq_left (show 0 ≤ (k : ℤ) from hm), Int.toNat_natCast, Polynomial.toLaurent_C_mul_T,
        coeff_C_mul_T']
      by_cases hn : 0 ≤ n
      · rw [ite_eq_left hn]
      · rw [ite_eq_right hn, ite_eq_right (by omega)]
    · rw [ite_eq_right hm, map_zero]
      by_cases hn : 0 ≤ n
      · rw [ite_eq_left hn, ite_eq_right (by omega)]
        rfl
      · rw [ite_eq_right hn]
        rfl

lemma toLaurent_trunc_of_nonneg {p : LaurentPolynomial S} (hp : ∀ n < 0, p.coeff n = 0) :
    Polynomial.toLaurent (trunc p) = p :=
  LaurentPolynomial.ext fun n ↦ by
    rw [coeff_toLaurent_trunc]
    split_ifs with h
    · rfl
    · exact (hp n (by omega)).symm

lemma coeff_toLaurent_neg (q : Polynomial S) {n : ℤ} (hn : n < 0) :
    (Polynomial.toLaurent q).coeff n = 0 := by
  induction q using Polynomial.induction_on' with
  | add p q hp hq => rw [map_add, AddMonoidAlgebra.coeff_add, Finsupp.add_apply, hp, hq, add_zero]
  | monomial k r =>
    rw [Polynomial.toLaurent_C_mul_T, coeff_C_mul_T', ite_eq_right (by omega)]

end Pos

namespace FibMat

open LaurentPolynomial

variable {D : AddCat.{v, u}} {rank : D.carrier → ℕ → ℕ} {R : ℕ → RingCat.{w}}
  (M : FibMat D rank R)

/-- The polynomial ring of the fibre ring. -/
abbrev pRing (R : ℕ → RingCat.{w}) (i : ℕ) : RingCat.{w} := RingCat.of (Polynomial (R i))

/-- The matrix of a morphism of `L⁺ D`: the truncation of its Laurent matrix. -/
def pmat {X Y : D.carrier} (f : (LaurentPos D).Mor X Y) (i : ℕ) :
    Matrix (Fin (rank X i)) (Fin (rank Y i)) (pRing R i) :=
  (M.lmat (LaurentPos.toLaurent f) i).map trunc

lemma pmat_map_toLaurent {X Y : D.carrier} (f : (LaurentPos D).Mor X Y) (i : ℕ) :
    (M.pmat f i).map Polynomial.toLaurent = M.lmat (LaurentPos.toLaurent f) i := by
  ext a b : 1
  rw [pmat, Matrix.map_apply, Matrix.map_apply]
  refine toLaurent_trunc_of_nonneg fun n hn ↦ ?_
  rw [coeff_lmat, LaurentPos.toLaurent_mem f n hn, M.mat_zero, Matrix.zero_apply]

lemma pmat_injective {X Y : D.carrier} (i : ℕ) :
    Function.Injective fun A : Matrix (Fin (rank X i)) (Fin (rank Y i)) (pRing R i) ↦
      A.map (Polynomial.toLaurent : Polynomial (R i) →+* LaurentPolynomial (R i)) :=
  Matrix.map_injective Polynomial.toLaurent_injective

/-- **The polynomial part**: fibre matrices over `R i [X]`. -/
def pos : FibMat (LaurentPos D) rank (pRing R) where
  mat f i := M.pmat f i
  mat_add f g i := by
    simp only [pmat, map_add, M.lmat_add]
    exact Matrix.map_add _ (map_add _) _ _
  mat_comp f g i := pmat_injective i <| by
    change (M.pmat (f ≫ g) i).map Polynomial.toLaurent =
      (M.pmat f i * M.pmat g i).map Polynomial.toLaurent
    rw [Matrix.map_mul, pmat_map_toLaurent, pmat_map_toLaurent, pmat_map_toLaurent,
      LaurentPos.toLaurent_comp, M.lmat_comp]
  mat_id X i := pmat_injective i <| by
    change (M.pmat ((LaurentPos D).idMor X) i).map Polynomial.toLaurent =
      (1 : Matrix (Fin (rank X i)) (Fin (rank X i)) (pRing R i)).map Polynomial.toLaurent
    rw [pmat_map_toLaurent, LaurentPos.toLaurent_id, M.lmat_id]
    exact (Matrix.map_one _ (map_zero _) (map_one _)).symm
  ext {X Y f g} h := LaurentPos.toLaurent_injective <| M.lmat_ext fun i ↦ by
    rw [← pmat_map_toLaurent, ← pmat_map_toLaurent, h i]
  full {X Y} A := by
    obtain ⟨F, hF⟩ := M.lmat_full (X := X) (Y := Y) fun i ↦ (A i).map Polynomial.toLaurent
    have hneg : ∀ n < 0, Laurent.coeff n F = 0 := fun n hn ↦ M.eq_zero_of_mat fun i ↦ by
      ext a b
      rw [← coeff_lmat, hF, Matrix.map_apply, coeff_toLaurent_neg _ hn, Matrix.zero_apply]
    refine ⟨LaurentPos.ofLaurent F hneg, fun i ↦ pmat_injective i ?_⟩
    change (M.pmat (LaurentPos.ofLaurent F hneg) i).map Polynomial.toLaurent = _
    rw [pmat_map_toLaurent, LaurentPos.toLaurent_ofLaurent, hF]
  finite := M.finite

lemma pos_mat {X Y : D.carrier} (f : (LaurentPos D).Mor X Y) (i : ℕ) :
    M.pos.mat f i = M.pmat f i := rfl

/-- **The faces map**: the fibre matrices of `ι⁺ = L^l(L⁺ D ⥤ L D)` are obtained by the ring
homomorphism `lpRingMap l toLaurent : lpRing l (R i [X]) → lpRing l (R i [T;T⁻¹])`. -/
lemma lpow_mat_incl (l : ℕ) {X Y : D.carrier} (f : (Lpow l (LaurentPos D)).Mor X Y) (i : ℕ) :
    (M.laurent.lpow l).mat ((Lpow.map l (LaurentPos.incl D)).map f) i =
      ((M.pos.lpow l).mat f i).map
        (lpRingMap l (R := pRing R i) (R' := lRing R i) Polynomial.toLaurent) := by
  ext a b : 1
  refine lpRing_ext l fun γ ↦ ?_
  rw [Matrix.map_apply, lpCoeff_lpRingMap, lpCoeff_lpow_mat, lpCoeff_lpow_mat, Lpow.coeff_map,
    laurent_mat, pos_mat, LaurentPos.incl_map]
  exact (congrArg (fun A ↦ A a b) (M.pmat_map_toLaurent _ i)).symm

end FibMat


/-! ### Splitting a Karoubi isomorphism out of a block sum -/

section Split

open Matrix

variable {S : Type w} [Ring S] {α β γ : Type*} [Fintype α] [Fintype β] [Fintype γ]

/-- A Karoubi isomorphism `(e ⊕ f) ≅ g` in components. -/
lemma MatKarIso.split {e : Matrix α α S} {f : Matrix β β S} {g : Matrix γ γ S}
    (h : MatKarIso (Matrix.fromBlocks e 0 0 f) g) :
    ∃ (U₁ : Matrix α γ S) (U₂ : Matrix β γ S) (V₁ : Matrix γ α S) (V₂ : Matrix γ β S),
      e * U₁ * g = U₁ ∧ f * U₂ * g = U₂ ∧ g * V₁ * e = V₁ ∧ g * V₂ * f = V₂ ∧
      U₁ * V₁ = e ∧ U₁ * V₂ = 0 ∧ U₂ * V₁ = 0 ∧ U₂ * V₂ = f ∧ V₁ * U₁ + V₂ * U₂ = g := by
  obtain ⟨U, V, h1, h2, h3, h4⟩ := h
  have hU := Matrix.fromRows_toRows U
  have hV := Matrix.fromCols_toCols V
  rw [← hU] at h1 h3 h4
  rw [← hV] at h2 h3 h4
  refine ⟨U.toRows₁, U.toRows₂, V.toCols₁, V.toCols₂, ?_⟩
  rw [Matrix.fromBlocks_mul_fromRows, Matrix.fromRows_mul, Matrix.fromRows_ext_iff] at h1
  rw [Matrix.mul_fromCols, Matrix.fromCols_mul_fromBlocks, Matrix.fromCols_ext_iff] at h2
  rw [Matrix.fromRows_mul_fromCols, Matrix.fromBlocks_inj] at h3
  rw [Matrix.fromCols_mul_fromRows] at h4
  simp only [Matrix.zero_mul, Matrix.mul_zero, add_zero, zero_add] at h1 h2
  exact ⟨h1.1, h1.2, h2.1, h2.2, h3.1, h3.2.1, h3.2.2.1, h3.2.2.2, h4⟩


end Split

/-! ### Assembly: Theorem R fibrewise ⇒ Theorem R in Karoubi form -/

namespace FibMat

open Matrix Idempotents

variable {D : AddCat.{v, u}} {rank : D.carrier → ℕ → ℕ} {R : ℕ → RingCat.{w}}
  (M : FibMat D rank R)

/-- The face map at fibre `i`: `lpRing l (R i [X]) → lpRing l (R i [T;T⁻¹]) = lpRing (l+1) (R i)`. -/
abbrev fibFace (l : ℕ) (R : ℕ → RingCat.{w}) (i : ℕ) :
    lpRing l (pRing R i) →+* lpRing (l + 1) (R i) :=
  lpRingMap l (R := pRing R i) (R' := lRing R i) Polynomial.toLaurent

include M in
/-- **Assembly.** If the matrix form of Theorem R holds at every fibre and objects with smaller
support can be formed, then every Kar object `E` of `L^{l+1} D` satisfies
`E ⊞ ι⁺Q₁ ≅ ι⁺Q₀` for Kar objects `Q₀, Q₁` of `L^l(L⁺ D)` (an isomorphism in `Karoubi`). -/
theorem exists_karoubi_iso (l : ℕ)
    (hR : ∀ (i : ℕ) {n : ℕ} (e : Matrix (Fin n) (Fin n) (lpRing (l + 1) (R i))), e * e = e →
      ∃ (r₀ r₁ : ℕ) (e₀ : Matrix (Fin r₀) (Fin r₀) (lpRing l (pRing R i)))
        (e₁ : Matrix (Fin r₁) (Fin r₁) (lpRing l (pRing R i))),
        e₀ * e₀ = e₀ ∧ e₁ * e₁ = e₁ ∧
          MatKarIso (fromBlocks e 0 0 (e₁.map (fibFace l R i))) (e₀.map (fibFace l R i)))
    (hmk : ∀ (X : D.carrier) (r : ℕ → ℕ), (∀ i, rank X i = 0 → r i = 0) →
      ∃ Q : D.carrier, rank Q = r)
    (E : Karoubi (Lpow (l + 1) D).carrier) :
    ∃ Q₀ Q₁ : Karoubi (Lpow l (LaurentPos D)).carrier,
      Nonempty (E ⊞ (karoubiMap (Lpow.map l (LaurentPos.incl D))).obj Q₁ ≅
        (karoubiMap (Lpow.map l (LaurentPos.incl D))).obj Q₀) := by
  classical
  obtain ⟨X, e, he⟩ := E
  let MF := M.laurent.lpow l
  let MP := M.pos.lpow l
  let F := Lpow.map l (LaurentPos.incl D)
  have hei : ∀ i, MF.mat e i * MF.mat e i = MF.mat e i := fun i ↦ by
    rw [← MF.mat_comp, he]
  have key : ∀ i, ∃ (r₀ r₁ : ℕ) (e₀ : Matrix (Fin r₀) (Fin r₀) (lpRing l (pRing R i)))
      (e₁ : Matrix (Fin r₁) (Fin r₁) (lpRing l (pRing R i))),
      e₀ * e₀ = e₀ ∧ e₁ * e₁ = e₁ ∧
        MatKarIso (fromBlocks (MF.mat e i) 0 0 (e₁.map (fibFace l R i))) (e₀.map (fibFace l R i))
        ∧ (rank X i = 0 → r₀ = 0 ∧ r₁ = 0) := by
    intro i
    by_cases h0 : rank X i = 0
    · refine ⟨0, 0, 0, 0, by simp, by simp, ?_, fun _ ↦ ⟨rfl, rfl⟩⟩
      have : IsEmpty (Fin (rank X i) ⊕ Fin 0) :=
        ⟨fun a ↦ by rcases a with a | a; exact absurd a.2 (by omega); exact a.elim0⟩
      exact ⟨0, 0, Subsingleton.elim _ _, Subsingleton.elim _ _, Subsingleton.elim _ _,
        Subsingleton.elim _ _⟩
    · obtain ⟨r₀, r₁, e₀, e₁, h₀, h₁, hiso⟩ := hR i (MF.mat e i) (hei i)
      exact ⟨r₀, r₁, e₀, e₁, h₀, h₁, hiso, fun h ↦ absurd h h0⟩
  choose r₀ r₁ e₀ e₁ he₀ he₁ hiso hz using key
  obtain ⟨Q₀, hQ₀⟩ := hmk X r₀ fun i h ↦ (hz i h).1
  obtain ⟨Q₁, hQ₁⟩ := hmk X r₁ fun i h ↦ (hz i h).2
  subst hQ₀ hQ₁
  obtain ⟨q₀, hq₀⟩ := MP.full (X := Q₀) (Y := Q₀) e₀
  obtain ⟨q₁, hq₁⟩ := MP.full (X := Q₁) (Y := Q₁) e₁
  have hq₀i : q₀ ≫ q₀ = q₀ := MP.ext fun i ↦ by rw [MP.mat_comp, hq₀, he₀]
  have hq₁i : q₁ ≫ q₁ = q₁ := MP.ext fun i ↦ by rw [MP.mat_comp, hq₁, he₁]
  have hp₀ : ∀ i, MF.mat (F.map q₀) i = (e₀ i).map (fibFace l R i) := fun i ↦ by
    rw [M.lpow_mat_incl l q₀ i]
    exact congrArg (fun A ↦ A.map (fibFace l R i)) (hq₀ i)
  have hp₁ : ∀ i, MF.mat (F.map q₁) i = (e₁ i).map (fibFace l R i) := fun i ↦ by
    rw [M.lpow_mat_incl l q₁ i]
    exact congrArg (fun A ↦ A.map (fibFace l R i)) (hq₁ i)
  choose U₁ U₂ V₁ V₂ h1 h2 h3 h4 h5 h6 h7 h8 h9 using fun i ↦ (hiso i).split
  obtain ⟨u₁, hu₁⟩ := MF.full (X := X) (Y := Q₀) U₁
  obtain ⟨u₂, hu₂⟩ := MF.full (X := Q₁) (Y := Q₀) U₂
  obtain ⟨v₁, hv₁⟩ := MF.full (X := Q₀) (Y := X) V₁
  obtain ⟨v₂, hv₂⟩ := MF.full (X := Q₀) (Y := Q₁) V₂
  have c1 : e ≫ u₁ ≫ F.map q₀ = u₁ := MF.ext fun i ↦ by
    rw [MF.mat_comp, MF.mat_comp, hu₁, hp₀]
    exact (Matrix.mul_assoc _ _ _).symm.trans (h1 i)
  have c2 : F.map q₁ ≫ u₂ ≫ F.map q₀ = u₂ := MF.ext fun i ↦ by
    rw [MF.mat_comp, MF.mat_comp, hu₂, hp₀, hp₁]
    exact (Matrix.mul_assoc _ _ _).symm.trans (h2 i)
  have c3 : F.map q₀ ≫ v₁ ≫ e = v₁ := MF.ext fun i ↦ by
    rw [MF.mat_comp, MF.mat_comp, hv₁, hp₀]
    exact (Matrix.mul_assoc _ _ _).symm.trans (h3 i)
  have c4 : F.map q₀ ≫ v₂ ≫ F.map q₁ = v₂ := MF.ext fun i ↦ by
    rw [MF.mat_comp, MF.mat_comp, hv₂, hp₀, hp₁]
    exact (Matrix.mul_assoc _ _ _).symm.trans (h4 i)
  have c5 : u₁ ≫ v₁ = e := MF.ext fun i ↦ by rw [MF.mat_comp, hu₁, hv₁, h5]
  have c6 : u₁ ≫ v₂ = 0 := MF.ext fun i ↦ by rw [MF.mat_comp, hu₁, hv₂, h6, MF.mat_zero]
  have c7 : u₂ ≫ v₁ = 0 := MF.ext fun i ↦ by rw [MF.mat_comp, hu₂, hv₁, h7, MF.mat_zero]
  have c8 : u₂ ≫ v₂ = F.map q₁ := MF.ext fun i ↦ by
    rw [MF.mat_comp, hu₂, hv₂, h8]
    exact (hp₁ i).symm
  have c9 : v₁ ≫ u₁ + v₂ ≫ u₂ = F.map q₀ := MF.ext fun i ↦ by
    rw [MF.mat_add, MF.mat_comp, MF.mat_comp, hu₁, hu₂, hv₁, hv₂, h9]
    exact (hp₀ i).symm
  let E' : Karoubi (Lpow (l + 1) D).carrier := ⟨X, e, he⟩
  let P₀ := (karoubiMap F).obj ⟨Q₀, q₀, hq₀i⟩
  let P₁ := (karoubiMap F).obj ⟨Q₁, q₁, hq₁i⟩
  let a₁ : E' ⟶ P₀ := ⟨u₁, c1⟩
  let a₂ : P₁ ⟶ P₀ := ⟨u₂, c2⟩
  let b₁ : P₀ ⟶ E' := ⟨v₁, c3⟩
  let b₂ : P₀ ⟶ P₁ := ⟨v₂, c4⟩
  have k11 : a₁ ≫ b₁ = 𝟙 E' := Karoubi.hom_ext _ _ c5
  have k12 : a₁ ≫ b₂ = 0 := Karoubi.hom_ext _ _ c6
  have k21 : a₂ ≫ b₁ = 0 := Karoubi.hom_ext _ _ c7
  have k22 : a₂ ≫ b₂ = 𝟙 P₁ := Karoubi.hom_ext _ _ c8
  have k0 : b₁ ≫ a₁ + b₂ ≫ a₂ = 𝟙 P₀ := Karoubi.hom_ext _ _ c9
  refine ⟨⟨Q₀, q₀, hq₀i⟩, ⟨Q₁, q₁, hq₁i⟩, ⟨
    { hom := biprod.desc a₁ a₂
      inv := biprod.lift b₁ b₂
      hom_inv_id := ?_
      inv_hom_id := by rw [biprod.lift_desc, k0] }⟩⟩
  apply biprod.hom_ext' <;> apply biprod.hom_ext <;>
    simp only [Category.assoc, biprod.lift_fst, biprod.lift_snd, biprod.inl_desc_assoc,
      biprod.inr_desc_assoc, Category.comp_id, biprod.inl_fst, biprod.inl_snd, biprod.inr_fst,
      biprod.inr_snd, k11, k12, k21, k22] <;> rfl

end FibMat

end

end HSFormal.LTheory.Reg

end

end _Consolidated_010

-- Source: HSFormal.LTheory.Model.NegK.High.RegKarStatement
section _Consolidated_011

@[expose] public section

/-!
# Theorem R, Karoubi form: the statement (NegKHigh module N13, `RegKarStatement`)

`blueprint/negK-high.md` §4 "Kar form (dictionary)", §5 (base `m = 1`, step 2), §7 (`reg_faces`).

For `B = finSuppFreeQG G T` (any `G`, any `T ⊆ ℕ`, possibly infinite) and every `l`, every Kar
object `E` of `L^{l+1} B = L^l (L B)` satisfies `E ⊞ ι⁺Q₁ ∼ ι⁺Q₀` for Kar objects `Q₀, Q₁` of the
faces category `L^l (L⁺ B)`, where `ι⁺ = L^l (LaurentPos.incl B) : L^l (L⁺ B) ⥤ L^l (L B)`
extends the inclusion `L⁺ B ⥤ L B` in the **innermost** variable (the variable that Theorem B's
`Π` periodizes and Lemma F kills).

The proof (`RegKar.lean`) identifies hom-sets fibrewise with matrices over
`lpRing (l + 1) (ℚ[Gᵢ])` (resp. `lpRing l (ℚ[Gᵢ][X])` for the faces, with `ι⁺ ↦ faceMap`) and
transfers `theoremR_matrix` (`RegMatrix.lean`); it gives in fact a Karoubi isomorphism.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Limits Idempotents

/-- **Theorem R, Karoubi form** (`reg_faces` of the blueprint): for every `G`, `T`, `l` and every
Kar object `E` of `L^{l+1} B`, `B = finSuppFreeQG G T`, there are Kar objects `Q₀, Q₁` of
`L^l (L⁺ B)` with `E ⊞ ι⁺ Q₁ ∼ ι⁺ Q₀` (`StablyIso`), `ι⁺ = Lpow.map l (LaurentPos.incl B)`. -/
def RegKarStatement : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) (l : ℕ)
    (E : Karoubi (Lpow (l + 1) (finSuppFreeQG G T : AddCat)).carrier),
    ∃ Q₀ Q₁ : Karoubi (Lpow l (LaurentPos (finSuppFreeQG G T : AddCat))).carrier,
      StablyIso (E ⊞ (karoubiMap (Lpow.map l (LaurentPos.incl (finSuppFreeQG G T : AddCat)))).obj Q₁)
        ((karoubiMap (Lpow.map l (LaurentPos.incl (finSuppFreeQG G T : AddCat)))).obj Q₀)

end HSFormal.LTheory

end

end _Consolidated_011

-- Source: HSFormal.LTheory.Model.NegK.High.RegKar
section _Consolidated_012

@[expose] public section

/-!
# Theorem R, Karoubi form (NegKHigh module N13, `RegKar`)

`blueprint/negK-high.md` §4 "Kar form (dictionary)", §5 (base `m = 1`, step 2).

**`regKarStatement : RegKarStatement`**: for every `G`, every `T ⊆ ℕ` (possibly infinite) and
every `l`, every Kar object `E` of `L^{l+1}(finSuppFreeQG G T)` satisfies `E ⊞ ι⁺Q₁ ∼ ι⁺Q₀` for
Kar objects `Q₀, Q₁` of `L^l(L⁺(finSuppFreeQG G T))`; in fact `E ⊞ ι⁺Q₁ ≅ ι⁺Q₀` (`regKar_iso`).

*Proof.*  `qgFibMat T`: morphisms of `finSuppFreeQG G T` are, fibrewise, matrices over `ℚ[Gᵢ]`
acting by `x ↦ x ᵥ* A` (`FreeQGMat.lin`, `repMat`, `ofLin`); this is a fibrewise matrix
representation (`FibMat`, `RegKarFib`), so `L^{l+1}` has fibre matrices over
`lpRing (l + 1) (ℚ[Gᵢ]) = FullRing ℚ Gᵢ l`, the faces `L^l(L⁺ ·)` over
`lpRing l (ℚ[Gᵢ][X]) = FaceRing ℚ Gᵢ l`, and `ι⁺` acts by `faceMap`.  At each fibre where `E` is
nonzero apply `theoremR_matrix` (`RegMatrix`); objects `Q₀, Q₁` with the resulting ranks have
finite support inside that of `E`, hence lie in `finSuppFreeQG G T`
(`qg_exists_obj`), and `FibMat.exists_karoubi_iso` assembles the fibrewise Karoubi isomorphisms.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory.Reg

open CategoryTheory Limits Matrix Idempotents

noncomputable section

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ)

variable (G) in
/-- The fibre rings `ℚ[Gᵢ]`. -/
abbrev qgRing (i : ℕ) : RingCat.{0} := RingCat.of (MonoidAlgebra ℚ (G i))

/-- The fibre ranks of an object of `finSuppFreeQG G T`. -/
abbrev qgRank : (finSuppFreeQG G T : AddCat).carrier → ℕ → ℕ := fun X i ↦ X.obj.rank i

lemma repMat_comp {Γ : Type} [Group Γ] {m n k : ℕ}
    (L : (Fin m → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] (Fin n → MonoidAlgebra ℚ Γ))
    (L' : (Fin n → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] (Fin k → MonoidAlgebra ℚ Γ)) :
    FreeQGMat.repMat (L'.comp L) = FreeQGMat.repMat L * FreeQGMat.repMat L' :=
  eq_of_vecMul_eq fun x ↦ by
    rw [← FreeQGMat.linearMap_eq_vecMul, ← vecMul_vecMul, ← FreeQGMat.linearMap_eq_vecMul,
      ← FreeQGMat.linearMap_eq_vecMul]
    rfl

lemma repMat_id {Γ : Type} [Group Γ] {m : ℕ} :
    FreeQGMat.repMat (LinearMap.id : (Fin m → MonoidAlgebra ℚ Γ) →ₗ[MonoidAlgebra ℚ Γ] _) = 1 :=
  eq_of_vecMul_eq fun x ↦ by rw [← FreeQGMat.linearMap_eq_vecMul, vecMul_one]; rfl

lemma repMat_vecMulLin {Γ : Type} [Group Γ] {m n : ℕ}
    (A : Matrix (Fin m) (Fin n) (MonoidAlgebra ℚ Γ)) : FreeQGMat.repMat (vecMulLin A) = A :=
  eq_of_vecMul_eq fun x ↦ by rw [← FreeQGMat.linearMap_eq_vecMul, vecMulLin_apply]

/-- **The fibrewise matrices of `finSuppFreeQG G T`**: `f ↦ (repMat (lin f i))ᵢ`, matrices over
`ℚ[Gᵢ]` acting by `x ↦ x ᵥ* A` (`FreeQGMat`). -/
def qgFibMat : FibMat (finSuppFreeQG G T : AddCat) (qgRank T) (qgRing G) where
  mat f i := FreeQGMat.repMat (FreeQGMat.lin f i)
  mat_add f g i := by
    rw [FreeQGMat.lin_add]
    rfl
  mat_comp f g i := by
    rw [FreeQGMat.lin_comp]
    exact repMat_comp _ _
  mat_id X i := by
    rw [AddCat.idMor, FreeQGMat.lin_id]
    exact repMat_id
  ext {X Y f g} h := FreeQGMat.lin_ext fun i ↦ LinearMap.ext fun x ↦ by
    rw [FreeQGMat.linearMap_eq_vecMul, FreeQGMat.linearMap_eq_vecMul (FreeQGMat.lin g i)]
    exact congrArg (x ᵥ* ·) (h i)
  full {X Y} A := ⟨FreeQGMat.ofLin fun i ↦ vecMulLin (A i), fun i ↦ by
    rw [FreeQGMat.lin_ofLin]
    exact repMat_vecMulLin (A i)⟩
  finite X := X.property.1

/-- Objects of `finSuppFreeQG G T` with ranks dominated by those of a given object. -/
lemma qg_exists_obj (X : (finSuppFreeQG G T : AddCat).carrier) (r : ℕ → ℕ)
    (hr : ∀ i, qgRank T X i = 0 → r i = 0) :
    ∃ Q : (finSuppFreeQG G T : AddCat).carrier, qgRank T Q = r :=
  ⟨⟨⟨r, fun _ _ ↦ PUnit.unit⟩, X.property.1.subset fun i hi h0 ↦ hi (hr i h0),
    fun i hi ↦ hr i (X.property.2 i hi)⟩, rfl⟩


/-- **Theorem R, Karoubi form, isomorphism version**: for every Kar object `E` of
`L^{l+1}(finSuppFreeQG G T)` there are Kar objects `Q₀, Q₁` of `L^l(L⁺(finSuppFreeQG G T))` with
`E ⊞ ι⁺Q₁ ≅ ι⁺Q₀` in `Karoubi`. -/
theorem regKar_iso (l : ℕ) (E : Karoubi (Lpow (l + 1) (finSuppFreeQG G T : AddCat)).carrier) :
    ∃ Q₀ Q₁ : Karoubi (Lpow l (LaurentPos (finSuppFreeQG G T : AddCat))).carrier,
      Nonempty (E ⊞ (karoubiMap (Lpow.map l (LaurentPos.incl (finSuppFreeQG G T : AddCat)))).obj Q₁ ≅
        (karoubiMap (Lpow.map l (LaurentPos.incl (finSuppFreeQG G T : AddCat)))).obj Q₀) :=
  (qgFibMat T).exists_karoubi_iso l (fun i _ e he ↦ theoremR_matrix ℚ (G i) l e he)
    (qg_exists_obj T) E

end

/-- **Theorem R, Karoubi form** (`RegKarStatement`, the base case input of the induction). -/
theorem regKarStatement : RegKarStatement := fun _ _ _ T l E ↦
  let ⟨Q₀, Q₁, ⟨φ⟩⟩ := regKar_iso T l E
  ⟨Q₀, Q₁, StablyIso.of_iso φ⟩

end HSFormal.LTheory.Reg

end

end _Consolidated_012

-- Source: HSFormal.LTheory.Model.NegK.LevelOne
section _Consolidated_013

@[expose] public section

/-!
# `NegK` at level `1`, and the split `NegK = NegKHigh + level 1` (NegK, module 7)

`blueprint/negK-proof.md` §2.4 "Corollary (k = 1)", §5 row 7 and §8 "Decision".

* `NegKOne B`: level `k = 1` of `NegK B` (every object of `Kar C_ℤ(B)` is absorbed by a free
  object).  `NegKHigh B`: the same statement as `NegK B` restricted to `k ≥ 2`.
* `NegK.of_high : NegKHigh B → NegKOne B → NegK B` (and `NegK.iff_high`); `NegKStablyFree.of_high`
  is the form consumed by the Wall trick (`Model/Wall.lean`).
* `NegK.iff_stablyFree`, `negKHigh_iff_stablyFree`: for every `InvCat` `B`, the absorbing and
  the stably-free forms are equivalent at every level `k ≥ 1`.
* `negKOne_of_karDiagonalizable`: level `1` holds for every `InvCat` `B` whose idempotents on
  `C_ℤ(B)` are Kar-isomorphic to diagonal ones (`CZ.KarDiagonalizable`, Lemma D of
  `KarSwindle.lean`).
* **`negK_levelOne`**: under Theorem A (`KarDiagStatement`, `Model/NegK/KarDiagStatement.lean`),
  `NegKOne (finSuppFreeQG G T)` for all `G`, `T` (including infinite `T`).
* `negK_of_high`, `negKAll_of_high`: `NegK (finSuppFreeQG G T)` from Theorem A and `NegKHigh`.

**Stably free vs. absorbing.**  `NegKHighStablyFree B` (`(M, e) ⊕ F ≅ F'`, `k ≥ 2`) is equivalent
to `NegKHigh B` (`negKHigh_iff_stablyFree`, from `karAbsorbs_of_karStablyFree`: free objects of
`C_ℤ(A)` are absorbed by Lemma D, so `P ⊕ F ≅ F'` gives `P ⊕ (G ⊞ G') ≅ G ⊞ G'` for
`F ⊕ G ≅ G`, `F' ⊕ G' ≅ G'`).  So the remaining trusted input may be taken in the weaker
stably-free form, which is `K₋ₖ(B) = 0` for `k ≥ 2` literally (`[P] = [F'] - [F]` with
`[F] = [F'] = 0` by the swindle).

**Downstream wiring (module 22, `DecBij`).**  `lowerLModel` (`Model/Instance.lean`) takes
`hD : DecBijModel`; module 22 is to prove `DecBijModel` from `NegKAll`, i.e.
`∀ G T, NegK (finSuppFreeQG G T)`, through the Wall trick (`NegK.stablyFree`,
`NegKStablyFree.stablyFreeObjects`).  With this file it suffices to assume
`NegKHighAll := ∀ G T, NegKHigh (finSuppFreeQG G T)` (or the equivalent
`NegKHighStablyFreeAll`, `negKHighAll_iff_stablyFree`) together with Theorem A
(`KarDiagStatement`, being proved in `Model/NegK/KarDiag.lean`):
`negKAll_of_high : KarDiagStatement → NegKHighAll → NegKAll`.  Once
`KarDiagStatement` is proved, the hypothesis of `lowerLModel` becomes
`hK : NegKHighAll` (`blueprint/negK-proof.md` §8, step 2), i.e. "`K₋ₖ(ℚGᵢ) = 0` for `k ≥ 2` in
iterated bounded form".

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive

noncomputable section

/-! ### Splitting `NegK` by level -/

/-- Level `k = 1` of `NegK B`: every object `(M, e)` of `Kar C_ℤ(B)` is absorbed by a free
object, `(M, e) ⊕ F ≅ F`. -/
def NegKOne (B : InvCat) : Prop :=
  ∀ (M : B.czIter 1) (e : M ⟶ M), e ≫ e = e → ∃ F : B.czIter 1, KarAbsorbs e F

/-- **`NegKHigh`**: the statement of `NegK B` restricted to the levels `k ≥ 2`,
`K₋ₖ(B) = K₀(Kar C_ℤ^{∘k} B) = 0` for `k ≥ 2`. -/
def NegKHigh (B : InvCat) : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ (M : B.czIter k) (e : M ⟶ M), e ≫ e = e →
    ∃ F : B.czIter k, KarAbsorbs e F

/-- The stably-free form of `NegKHigh` (`(M, e) ⊕ F ≅ F'`), equivalent to it
(`negKHigh_iff_stablyFree`). -/
def NegKHighStablyFree (B : InvCat) : Prop :=
  ∀ k : ℕ, 2 ≤ k → ∀ (M : B.czIter k) (e : M ⟶ M), e ≫ e = e →
    ∃ F F' : B.czIter k, KarStablyFree e F F'

/-- `NegK` from its levels `k ≥ 2` and its level `1`. -/
theorem NegK.of_high {B : InvCat} (hH : NegKHigh B) (h₁ : NegKOne B) : NegK B := fun k hk ↦ by
  rcases Nat.lt_or_ge k 2 with h | h
  · obtain rfl : k = 1 := by omega
    exact h₁
  · exact hH k h

/-- `NegK B` is exactly `NegKHigh B` together with level `1`. -/
theorem NegK.iff_high {B : InvCat} : NegK B ↔ NegKHigh B ∧ NegKOne B :=
  ⟨fun h ↦ ⟨fun k hk ↦ h k (by omega), h 1 le_rfl⟩, fun h ↦ NegK.of_high h.1 h.2⟩

/-- The form consumed by the Wall trick (`NegKStablyFree.stablyFreeObjects`). -/
theorem NegKStablyFree.of_high {B : InvCat} (hH : NegKHigh B) (h₁ : NegKOne B) :
    NegKStablyFree B :=
  (NegK.of_high hH h₁).stablyFree

/-! ### Stably free vs. absorbing -/

/-- At every level `k ≥ 1`, stably free Kar objects are absorbed: `(M, e) ⊕ F ≅ F'` gives
`(M, e) ⊕ H ≅ H` for a free `H` (Lemma D for free objects, `KarSwindle.lean`). -/
theorem exists_karAbsorbs_of_karStablyFree_czIter {B : InvCat} {k : ℕ} (hk : 1 ≤ k)
    {M F F' : B.czIter k} {e : M ⟶ M} (he : e ≫ e = e) (h : KarStablyFree e F F') :
    ∃ H : B.czIter k, KarAbsorbs e H := by
  obtain ⟨k, rfl⟩ : ∃ k', k = k' + 1 := ⟨k - 1, by omega⟩
  exact CZ.exists_karAbsorbs_of_karStablyFree (B := B.czIter k) he h

/-- **`NegK` is equivalent to its stably-free form** (the equivalence stated in `NegK.lean`). -/
theorem NegK.iff_stablyFree {B : InvCat} : NegK B ↔ NegKStablyFree B :=
  ⟨NegK.stablyFree, fun h k hk M e he ↦
    let ⟨_, _, hF⟩ := h k hk M e he
    exists_karAbsorbs_of_karStablyFree_czIter hk he hF⟩

/-- `NegKHigh` is equivalent to its stably-free form. -/
theorem negKHigh_iff_stablyFree {B : InvCat} : NegKHigh B ↔ NegKHighStablyFree B :=
  ⟨fun h k hk M e he ↦ let ⟨F, hF⟩ := h k hk M e he; ⟨F, F, hF⟩, fun h k hk M e he ↦
    let ⟨_, _, hF⟩ := h k hk M e he
    exists_karAbsorbs_of_karStablyFree_czIter (by omega) he hF⟩

/-! ### Level `1` from Theorem A -/

/-- Level `1` for every Kar-diagonalizable `B` (Lemma D, `KarSwindle.lean`). -/
theorem negKOne_of_karDiagonalizable {B : InvCat} (hB : CZ.KarDiagonalizable B) : NegKOne B :=
  fun M e he ↦ CZ.karAbsorbs_of_karDiagonalizable hB M e he

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]

/-- Theorem A makes `finSuppFreeQG G T` Kar-diagonalizable: `(α, β)` is the Kar isomorphism. -/
theorem CZ.karDiagonalizable_of_karDiagStatement (hA : KarDiagStatement) (T : Set ℕ) :
    CZ.KarDiagonalizable (finSuppFreeQG G T) := fun X p hp ↦ by
  obtain ⟨b, hb⟩ := CZ.exists_propLE p
  obtain ⟨Q, d, α, β, hd, hαβ, hβα, hpα, hαd, hdβ, hβp, -, -⟩ := hA G T X p hp b hb
  exact ⟨Q, d, hd, ⟨⟨α, β, hpα, hαd, hdβ, hβp, hαβ, hβα⟩⟩⟩

/-- **`NegK` at level `1`** (`blueprint/negK-proof.md` §2.4, Corollary): under Theorem A, every
object of `Kar C_ℤ(finSuppFreeQG G T)` is absorbed by a free object, for all `G` and all
`T ⊆ ℕ`. -/
theorem negK_levelOne (hA : KarDiagStatement) (T : Set ℕ) : NegKOne (finSuppFreeQG G T) :=
  negKOne_of_karDiagonalizable (CZ.karDiagonalizable_of_karDiagStatement hA T)

/-- `NegK (finSuppFreeQG G T)` from Theorem A and the levels `k ≥ 2`. -/
theorem negK_of_high (hA : KarDiagStatement) {T : Set ℕ} (hH : NegKHigh (finSuppFreeQG G T)) :
    NegK (finSuppFreeQG G T) :=
  NegK.of_high hH (negK_levelOne hA T)

/-! ### Downstream wiring (module 22) -/

/-- The `NegK` input of module 22 (`DecBij`): `NegK (finSuppFreeQG G T)` for all `G`, `T`. -/
def NegKAll : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ),
    NegK (finSuppFreeQG G T)

/-- **What module 22 needs** once Theorem A is proved: `NegKHigh (finSuppFreeQG G T)` for all
`G`, `T` (`blueprint/negK-proof.md` §8, step 2: `lowerLModel` takes
`hK : ∀ G T, NegKHigh (finSuppFreeQG G T)`). -/
def NegKHighAll : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ),
    NegKHigh (finSuppFreeQG G T)

/-- **The reduction of the `NegK` input to `k ≥ 2`**: Theorem A and `NegKHighAll` give the
full `NegKAll` consumed by module 22. -/
theorem negKAll_of_high (hA : KarDiagStatement) (hH : NegKHighAll) : NegKAll :=
  fun G _ _ T ↦ negK_of_high hA (hH G T)

/-- `NegKHighAll` in the (equivalent, a priori weaker) stably-free form. -/
def NegKHighStablyFreeAll : Prop :=
  ∀ (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ),
    NegKHighStablyFree (finSuppFreeQG G T)

lemma negKHighAll_iff_stablyFree : NegKHighAll ↔ NegKHighStablyFreeAll :=
  ⟨fun h G _ _ T ↦ negKHigh_iff_stablyFree.mp (h G T),
    fun h G _ _ T ↦ negKHigh_iff_stablyFree.mpr (h G T)⟩

/-- The reduction with the stably-free form of the input. -/
theorem negKAll_of_highStablyFree (hA : KarDiagStatement) (hH : NegKHighStablyFreeAll) :
    NegKAll :=
  negKAll_of_high hA (negKHighAll_iff_stablyFree.mpr hH)

/-- The stably-free form consumed by the Wall trick, for all `G`, `T`. -/
theorem negKStablyFreeAll_of_high (hA : KarDiagStatement) (hH : NegKHighAll)
    (G : ℕ → Type) [∀ i, Group (G i)] [∀ i, Fintype (G i)] (T : Set ℕ) :
    NegKStablyFree (finSuppFreeQG G T) :=
  (negKAll_of_high hA hH G T).stablyFree

end

end HSFormal.LTheory

end

end _Consolidated_013

-- Source: HSFormal.LTheory.Model.NegK.Final
section _Consolidated_014

@[expose] public section

/-!
# `NegK` at level `1`, unconditionally

Theorem A (`KarDiag.karDiag`, the two-flag bounded splitting over the semisimple rings `ℚ[Gᵢ]`)
discharges the hypothesis of `negK_levelOne`. The remaining classical input is `NegKHighAll`
(`K₋ₖ(ℚ[G]) = 0` for `k ≥ 2`, in the iterated bounded form; [Bass68], [PW85], [Ran92, 11.2]).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]

theorem negKOne_finSuppFreeQG (T : Set ℕ) : NegKOne (finSuppFreeQG G T) :=
  negK_levelOne KarDiag.karDiag T

theorem negKAll_of_negKHighAll (hH : NegKHighAll) : NegKAll :=
  negKAll_of_high KarDiag.karDiag hH

end HSFormal.LTheory

end

end _Consolidated_014
