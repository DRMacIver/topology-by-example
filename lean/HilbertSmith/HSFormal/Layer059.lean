/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer053
public import Mathlib.CategoryTheory.Idempotents.Biproducts

/-!
# `HSFormal.Layer059`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.Model.BoundaryConstruction
section _Consolidated_001

@[expose] public section

/-!
# The boundary construction ([Ran80I, Prop. 3.4], absolute case; L-model module 9)

For an `(N+1)`-dimensional strictly symmetric complex `X = (C, p, φ)` in `Kar V` which is **not**
assumed Poincaré (`SymComplex`; in the paper's use `φ` is only an equivalence modulo `U`):

* `bdC = ∂C := Σ⁻¹ Cone(φ)` (mathlib's `homotopyCofiber`, `desusp` of `BoundaryPoincare`):
  `(∂C)_r = C^{N+1-r} ⊞ C_{r+1}` (`fstX`/`sndX` of `Cone(φ)_{r+1}`), `d(x, c) = (δx, -φx - dc)`,
  with Kar idempotent `bdP = p^* ⊕ p`.
* `bdφ = ∂φ₀ p_∂`, where `∂φ₀ = bdSwap` is, in the dual coordinates `(α, β) ∈ C_{r+1} ⊕ C^{N+1-r}`
  of `(∂C)^{N-r}` (`α = inlX^*`, `β = inrX^*`), the swap `∂φ₀(α, β) = ((-1)^{N+r} β, (-1)^{rN} α)`.
  Since `Tφ = φ` the structure is strictly symmetric with Ranicki's `φ_1 = 0`, so `∂φ_s = 0` for
  `s ≥ 1`.  `∂φ₀` is a chain **isomorphism** (`IsIso bdSwap`), hence `bdφ_poincare`.
* `bdJ = j : ∂C ⟶ C^{N+1-*}`, `(x, c) ↦ p^* x`, with `j ∂φ j^* = 0` strictly, so the relative
  boundary is `bdRel = 0`; `boundaryPair` is the `(N+1)`-dimensional Poincaré pair
  `(j : ∂C ⟶ C^{N+1-*}, (0, ∂φ))`: its relative duality map is `Ψ = (-1)^{N+1} (p ι)^*`
  (`relDuality_bdRel`) for `ι : C ⟶ Cone(j)`, `c ↦ ((0, c), 0)`, which has the strict left
  inverse `π((x, c), e) = c - φe` with `π ι ≃ 1` via `h((x, c), e) = ((e, 0), 0)`.
* Naturality: `mapBdIso : F(∂C) ≅ ∂(FC)` intertwines `p_∂`, `∂φ` and `j`; `boundaryMap` is the
  resulting strict isometry `F(∂X) ≃ ∂(FX)`.

**Sign conventions** (all checked by the identities, not cited).  Dual complex
`δ_r = (-1)^r d^*` and `(Tφ)_r = (-1)^{r(N-r)} φ_{N-r}^*` as in `SymmetricComplex`; mathlib cone
`d(x, c) = (-dx, φx + dc)`, `Σ⁻¹`: `d ↦ -d`.  Writing `∂φ₀(α, β) = (b_r β, a_r α)`, the chain map
condition forces `b_r = -b_{r-1}`, `a_r = (-1)^N a_{r-1}` and (with `Tφ = φ`)
`b_r = (-1)^{r + r(N+1-r)} a_{r-1}`; strict symmetry forces `b_r = (-1)^{r(N-r)} a_{N-r}`.  The
only free choice is the global sign `a_0`; we take `a_0 = 1`, i.e. `a_r = (-1)^{rN}`,
`b_r = (-1)^{N+r}`.  Under `diag(1, (-1)^r)` on `C^{n-r} ⊕ C_{r+1}` (`n = N + 1`), which converts
Ranicki's `d_{∂C} = [[d, (-)^r φ₀], [0, (-)^r d^*]]` into ours, this becomes the entries `1` on
`C^{n-r}` and `(-1)^{r(n-r-1)}` on `C_{r+1}` of Ranicki's `∂φ₀` (with `φ_1 = 0`).

**Support.**  `∂C_r` lives in `[-1, N+1]` (`∂C_{-1} = C_0`, `∂C_{N+1} = C^0`), as for Ranicki
(whose `∂C` is `N`-dimensional only for connected `C`).  `SymPoincare`/`SymPair` require
`[0, N]`, so `boundary`/`boundaryPair` assume `SupportedIn p 1 (N + 1)`; all raw statements
(`bdφ_poincare`, `isKarEquiv_relDuality`, …) hold without support hypotheses.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

universe v v' u u'

variable {V : Type u} [Category.{v} V] [Preadditive V] (J : StrictInvolution V) (N : ℤ)

/-- An `N`-dimensional strictly symmetric complex in `Kar V`, **not** necessarily Poincaré:
the data of `SymPoincare` without `support` and `poincare`. -/
structure SymComplex where
  C : ChainComplex V ℤ
  p : C ⟶ C
  p_idem : p ≫ p = p
  φ : dualComplex J N C ⟶ C
  φ_kar : dualHom J N p ≫ φ ≫ p = φ
  symm : IsStrictSymm J N φ

/-- Closes `u = v` for products and negations of `Int.negOnePow`s by parity. -/
macro "bd_sign_tac" : tactic =>
  `(tactic| (simp only [← Int.negOnePow_add, ← Int.negOnePow_succ, neg_neg]
             rw [Int.negOnePow_eq_iff]
             simp [parity_simps, ← Int.not_even_iff_odd]
             try tauto))

namespace SymComplex

variable {J N} (X : SymComplex J N)

attribute [reassoc (attr := simp)] p_idem

@[reassoc (attr := simp)]
lemma φ_comp_p : X.φ ≫ X.p = X.φ := by
  rw [← X.φ_kar]; simp only [assoc, p_idem]

@[reassoc (attr := simp)]
lemma dualHom_p_comp_φ : dualHom J N X.p ≫ X.φ = X.φ := by
  conv_lhs => rw [← X.φ_kar]
  rw [← assoc, ← dualHom_comp, X.p_idem, X.φ_kar]

lemma comm : dualHom J N X.p ≫ X.φ = X.φ ≫ X.p := by simp only [dualHom_p_comp_φ, φ_comp_p]

@[reassoc (attr := simp)]
lemma star_p_f_comp_φ_f (k : ℤ) : J.star (X.p.f (N - k)) ≫ X.φ.f k = X.φ.f k := by
  rw [← dualHom_f, ← comp_f, X.dualHom_p_comp_φ]

@[reassoc (attr := simp)]
lemma star_p_f_idem (k : ℤ) : J.star (X.p.f k) ≫ J.star (X.p.f k) = J.star (X.p.f k) := by
  rw [← J.star_comp, ← comp_f, X.p_idem]

@[reassoc (attr := simp)]
lemma φ_f_comp_p_f (k : ℤ) : X.φ.f k ≫ X.p.f k = X.φ.f k := by
  rw [← comp_f, X.φ_comp_p]

@[reassoc (attr := simp)]
lemma dualHom_p_idem : dualHom J N X.p ≫ dualHom J N X.p = dualHom J N X.p := by
  rw [← dualHom_comp, X.p_idem]

end SymComplex

/-- A Poincaré complex is in particular a symmetric complex. -/
@[simps]
def SymPoincare.toSymComplex {J : StrictInvolution V} {N : ℤ} (P : SymPoincare J N) :
    SymComplex J N :=
  ⟨P.C, P.p, P.p_idem, P.φ, P.φ_kar, P.symm⟩

namespace BoundaryConstruction

/-! Generic helpers (casts, stars of cone structure maps). -/

variable {J N} in
lemma dualComplex_XIsoOfEq_hom (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    ((dualComplex J N K).XIsoOfEq h).hom = (K.XIsoOfEq (by omega : N - a = N - b)).hom := by
  subst h; simp only [dualComplex_X, XIsoOfEq_rfl, Iso.refl_hom]

variable {J} in
@[simp]
lemma star_XIsoOfEq_hom (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    J.star (K.XIsoOfEq h).hom = (K.XIsoOfEq h.symm).hom := by
  subst h; simp only [XIsoOfEq_rfl, Iso.refl_hom, StrictInvolution.star_id]

variable {J} in
@[reassoc (attr := simp)]
lemma XIsoOfEq_hom_star_d (K : ChainComplex V ℤ) {b b' : ℤ} (h : b = b') (a : ℤ) :
    (K.XIsoOfEq h).hom ≫ J.star (K.d a b') = J.star (K.d a b) := by
  subst h; simp only [XIsoOfEq_rfl, Iso.refl_hom, id_comp]

@[reassoc (attr := simp)]
lemma XIsoOfEq_comp_f_comp_XIsoOfEq {K L : ChainComplex V ℤ} (f : K ⟶ L) {n n' : ℤ} (h : n = n')
    (h' : n' = n) : (K.XIsoOfEq h).hom ≫ f.f n' ≫ (L.XIsoOfEq h').hom = f.f n := by
  subst h; simp only [XIsoOfEq_rfl, Iso.refl_hom, comp_id, id_comp]

section ConeStar

variable {J} [HasBinaryBiproducts V] {A B : ChainComplex V ℤ} (f : A ⟶ B)

@[reassoc (attr := simp)]
lemma star_d_star_inrX (i j : ℤ) :
    J.star (homotopyCofiber.d f i j) ≫ J.star (inrX f i) =
      J.star (inrX f j) ≫ J.star (B.d i j) := by
  rw [← J.star_comp, ← J.star_comp, inrX_d]

@[reassoc]
lemma star_d_star_inlX (i j k : ℤ) (hij : (ComplexShape.down ℤ).Rel i j)
    (hjk : (ComplexShape.down ℤ).Rel j k) :
    J.star (homotopyCofiber.d f i j) ≫ J.star (inlX f j i hij) =
      -(J.star (inlX f k j hjk) ≫ J.star (A.d j k)) + J.star (inrX f j) ≫ J.star (f.f j) := by
  rw [← J.star_comp, inlX_d f i j k hij hjk, J.star_add, J.star_neg, J.star_comp, J.star_comp]

@[reassoc (attr := simp)]
lemma eqToHom_desusp_fstX {a b : ℤ} (h : a = b) (k : ℤ) (hk : (ComplexShape.down ℤ).Rel (b + 1) k) :
    eqToHom (congrArg (desusp (cone f)).X h) ≫ fstX f (b + 1) k hk =
      fstX f (a + 1) k (by simp only [ComplexShape.down_Rel, add_left_inj] at hk ⊢; omega) := by
  subst h; simp only [desusp_X, homotopyCofiber_X, eqToHom_refl, id_comp]

@[reassoc (attr := simp)]
lemma eqToHom_desusp_sndX {a b : ℤ} (h : a = b) :
    eqToHom (congrArg (desusp (cone f)).X h) ≫ sndX f (b + 1) =
      sndX f (a + 1) ≫ (B.XIsoOfEq (by rw [h])).hom := by
  subst h; simp only [desusp_X, homotopyCofiber_X, eqToHom_refl, id_comp, XIsoOfEq_rfl,
      Iso.refl_hom, comp_id]

@[reassoc (attr := simp)]
lemma inlX_fstX_of_rel {a b c : ℤ} (h : (ComplexShape.down ℤ).Rel c a)
    (h' : (ComplexShape.down ℤ).Rel c b) :
    inlX f a c h ≫ fstX f c b h' = (A.XIsoOfEq (by simp at h h'; omega : a = b)).hom := by
  obtain rfl : b = a := by simp only [ComplexShape.down_Rel] at h h'; omega
  simp only [inlX_fstX, XIsoOfEq_rfl, Iso.refl_hom]

variable {B' D' : ChainComplex V ℤ} {j : A ⟶ B} {j' : D' ⟶ B'} {m : A ⟶ D'} {n : B ⟶ B'}
  (hmn : m ≫ j' = j ≫ n)

@[reassoc (attr := simp)]
lemma star_fstX_star_coneMap (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    J.star (fstX j' i k hk) ≫ J.star ((coneMap m n hmn).f i) =
      J.star (m.f k) ≫ J.star (fstX j i k hk) := by
  rw [← J.star_comp, ← J.star_comp, coneMap_f_fstX]

@[reassoc (attr := simp)]
lemma star_sndX_star_coneMap (i : ℤ) :
    J.star (sndX j' i) ≫ J.star ((coneMap m n hmn).f i) = J.star (n.f i) ≫ J.star (sndX j i) := by
  rw [← J.star_comp, ← J.star_comp, coneMap_f_sndX]

end ConeStar

end BoundaryConstruction

open BoundaryConstruction

variable {J N} in
/-- A chain isomorphism `φ : C^{N-*} ≅ C` commuting with an idempotent `p` gives the Kar
equivalence `φ p : (C^{N-*}, p^*) ⟶ (C, p)`, with inverse `p φ⁻¹ p^*`. -/
lemma isPoincare_comp_of_isIso {C : ChainComplex V ℤ} {p : C ⟶ C} (hp : p ≫ p = p)
    (φ : dualComplex J N C ⟶ C) [IsIso φ] (h : dualHom J N p ≫ φ = φ ≫ p) :
    IsPoincare J N p (φ ≫ p) := by
  have hp' : dualHom J N p ≫ dualHom J N p = dualHom J N p := by rw [← dualHom_comp, hp]
  have hi : p ≫ inv φ = inv φ ≫ dualHom J N p := by
    rw [← cancel_epi φ, IsIso.hom_inv_id_assoc, ← reassoc_of% h, IsIso.hom_inv_id, comp_id]
  refine ⟨p ≫ inv φ ≫ dualHom J N p, by simp only [assoc, hp', reassoc_of% hp], ⟨Homotopy.ofEq ?_⟩,
    ⟨Homotopy.ofEq ?_⟩⟩
  · simp only [assoc, reassoc_of% h, hp, IsIso.inv_hom_id_assoc]
  · rw [assoc, reassoc_of% hp, reassoc_of% hi, IsIso.hom_inv_id_assoc, hp']

namespace SymComplex

variable {J N} [HasBinaryBiproducts V] (X : SymComplex J (N + 1))

/-- `∂C = Σ⁻¹ Cone(φ₀)`: `(∂C)_r = C^{N+1-r} ⊞ C_{r+1}` (`fstX`- and `sndX`-summand of
`Cone(φ)_{r+1}`), `d(x, c) = (δx, -φx - dc)`. -/
abbrev bdC : ChainComplex V ℤ := desusp (cone X.φ)

/-- The Kar idempotent `p^* ⊕ p` of `∂C`. -/
abbrev bdP : X.bdC ⟶ X.bdC := desuspMap (coneMap (dualHom J (N + 1) X.p) X.p X.comm)

lemma bdP_idem : X.bdP ≫ X.bdP = X.bdP := by
  rw [← desuspMap_comp, coneMap_idem _ X.dualHom_p_idem X.p_idem]

/-- The components of the uncompressed structure `∂φ₀ : ∂C^{N-*} ⟶ ∂C`: in the dual coordinates
`(α, β) ∈ C_{r+1} ⊕ C^{N+1-r}` of `∂C^{N-r}`, `∂φ₀(α, β) = ((-1)^{N+r} β, (-1)^{rN} α)`. -/
def swapF (r : ℤ) : (dualComplex J N X.bdC).X r ⟶ X.bdC.X r :=
  (r * N).negOnePow • (J.star (inlX X.φ (N - r) (N - r + 1) (down_rel_succ _)) ≫
      (X.C.XIsoOfEq (by omega : N + 1 - (N - r) = r + 1)).hom ≫ inrX X.φ (r + 1)) +
    (N + r).negOnePow • (J.star (inrX X.φ (N - r + 1)) ≫
      (X.C.XIsoOfEq (by omega : N - r + 1 = N + 1 - r)).hom ≫
        inlX X.φ r (r + 1) (down_rel_succ r))

@[reassoc]
lemma star_fstX_swapF (r b : ℤ) (h : (ComplexShape.down ℤ).Rel (N - r + 1) b) :
    J.star (fstX X.φ (N - r + 1) b h) ≫ X.swapF r = (r * N).negOnePow •
      ((X.C.XIsoOfEq (by simp at h; omega : N + 1 - b = r + 1)).hom ≫ inrX X.φ (r + 1)) := by
  obtain rfl : b = N - r := by simp only [ComplexShape.down_Rel, add_left_inj] at h; omega
  simp only [dualComplex_X, desusp_X, homotopyCofiber_X, swapF, comp_add, Linear.comp_units_smul,
      cone.star_fstX_inlX_assoc, cone.star_fstX_inrX_assoc, zero_comp, smul_zero, add_zero]

@[reassoc]
lemma star_sndX_swapF (r : ℤ) :
    J.star (sndX X.φ (N - r + 1)) ≫ X.swapF r = (N + r).negOnePow •
      ((X.C.XIsoOfEq (by omega : N - r + 1 = N + 1 - r)).hom ≫
        inlX X.φ r (r + 1) (down_rel_succ r)) := by
  simp only [desusp_X, homotopyCofiber_X, swapF, dualComplex_X, comp_add, Linear.comp_units_smul,
      cone.star_sndX_inlX_assoc, zero_comp, smul_zero, cone.star_sndX_inrX_assoc, zero_add]

@[reassoc]
lemma swapF_fstX (r c : ℤ) (h : (ComplexShape.down ℤ).Rel (r + 1) c) :
    X.swapF r ≫ fstX X.φ (r + 1) c h = (N + r).negOnePow •
      (J.star (inrX X.φ (N - r + 1)) ≫
        (X.C.XIsoOfEq (by simp at h; omega : N - r + 1 = N + 1 - c)).hom) := by
  obtain rfl : c = r := by simp only [ComplexShape.down_Rel, add_left_inj] at h; omega
  simp only [dualComplex_X, desusp_X, homotopyCofiber_X, swapF, add_comp, Linear.units_smul_comp,
      assoc, inrX_fstX, comp_zero, smul_zero, inlX_fstX, comp_id, zero_add]

@[reassoc]
lemma swapF_sndX (r b : ℤ) (h : (ComplexShape.down ℤ).Rel (N - r + 1) b) :
    X.swapF r ≫ sndX X.φ (r + 1) = (r * N).negOnePow •
      (J.star (inlX X.φ b (N - r + 1) h) ≫
        (X.C.XIsoOfEq (by simp at h; omega : N + 1 - b = r + 1)).hom) := by
  obtain rfl : b = N - r := by simp only [ComplexShape.down_Rel, add_left_inj] at h; omega
  simp only [dualComplex_X, desusp_X, homotopyCofiber_X, swapF, add_comp, Linear.units_smul_comp,
      assoc, inrX_sndX, comp_id, inlX_sndX, comp_zero, smul_zero, add_zero]

omit [HasBinaryBiproducts V] in
/-- Strict symmetry `Tφ = φ` in components: `φ_a^* = (-1)^{s(N+1-s)} φ_s` for `a + s = N + 1`. -/
@[reassoc]
lemma star_φ_f_XIsoOfEq (a s : ℤ) (h : N + 1 - a = s) :
    J.star (X.φ.f a) ≫ (X.C.XIsoOfEq h).hom = (s * (N + 1 - s)).negOnePow •
      ((X.C.XIsoOfEq (by omega : a = N + 1 - s)).hom ≫ X.φ.f s) := by
  have hs := congrArg (fun f ↦ f.f s) X.symm
  simp only [transposeHom_f] at hs
  obtain rfl : a = N + 1 - s := by omega
  rw [← hs]
  simp only [dualComplex_X, XIsoOfEq, eqToIso.hom, eqToIso_refl, Iso.refl_hom,
      Linear.comp_units_smul, id_comp, smul_smul, Int.units_mul_self, one_smul]

lemma star_swapF (r : ℤ) :
    J.star (X.swapF r) = (r * N).negOnePow • (J.star (inrX X.φ (r + 1)) ≫
      (X.C.XIsoOfEq (by omega : r + 1 = N + 1 - (N - r))).hom ≫
        inlX X.φ (N - r) (N - r + 1) (down_rel_succ _)) +
    (N + r).negOnePow • (J.star (inlX X.φ r (r + 1) (down_rel_succ r)) ≫
      (X.C.XIsoOfEq (by omega : N + 1 - r = N - r + 1)).hom ≫ inrX X.φ (N - r + 1)) := by
  simp only [desusp_X, homotopyCofiber_X, dualComplex_X, swapF, J.star_add,
      StrictInvolution.star_units_smul, J.star_comp, star_XIsoOfEq_hom, StrictInvolution.star_star,
      assoc]

/-- `∂φ₀` is a chain map. -/
def bdSwap : dualComplex J N X.bdC ⟶ X.bdC where
  f := X.swapF
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply ext_to_X X.φ (r' + 1) r' (down_rel_succ r')
    · simp [d_fstX X.φ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _), swapF_fstX,
        swapF_fstX_assoc, star_d_XIsoOfEq]
      simp only [smul_smul, ← Units.neg_smul]
      congr 1
      bd_sign_tac
    · simp [d_sndX X.φ (r' + 1 + 1) (r' + 1) (down_rel_succ _), swapF_fstX_assoc,
        swapF_sndX_assoc X (r' + 1) (N - (r' + 1)) (down_rel_succ _),
        swapF_sndX X r' (N - (r' + 1) + 1) (by simp; omega),
        star_d_star_inlX_assoc X.φ (N - r' + 1) (N - (r' + 1) + 1) (N - (r' + 1)) (by simp; omega)
          (down_rel_succ _), star_φ_f_XIsoOfEq, smul_smul]
      simp only [← Units.neg_smul]
      refine Eq.trans (add_comm _ _) ?_
      congr 1 <;> congr 1 <;> bd_sign_tac

@[simp]
lemma bdSwap_f (r : ℤ) : X.bdSwap.f r = X.swapF r := rfl

/-- `∂φ₀` is strictly symmetric: `T ∂φ₀ = ∂φ₀`. -/
lemma bdSwap_symm : IsStrictSymm J N X.bdSwap := by
  ext r
  apply ext_to_X X.φ (r + 1) r (down_rel_succ r)
  · apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
    · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, transposeHom_f, bdSwap_f, star_swapF,
        add_comp, Linear.units_smul_comp, assoc, sub_sub_cancel, eqToHom_naturality, smul_add,
        eqToHom_desusp_fstX, inlX_fstX_of_rel, inrX_fstX, comp_zero, smul_zero, add_zero,
        Linear.comp_units_smul, cone.star_fstX_inrX_assoc, zero_comp, swapF_fstX]
    · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, transposeHom_f, bdSwap_f, star_swapF,
        add_comp, Linear.units_smul_comp, assoc, sub_sub_cancel, eqToHom_naturality, smul_add,
        smul_smul, eqToHom_desusp_fstX, inlX_fstX_of_rel, inrX_fstX, comp_zero, smul_zero,
        add_zero, Linear.comp_units_smul, cone.star_sndX_inrX_assoc, swapF_fstX]
      simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans]
      congr 1
      bd_sign_tac
  · apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
    · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, transposeHom_f, bdSwap_f, star_swapF,
        add_comp, Linear.units_smul_comp, assoc, sub_sub_cancel, eqToHom_naturality, smul_add,
        smul_smul, eqToHom_desusp_sndX, inlX_sndX_assoc, zero_comp, comp_zero, smul_zero,
        inrX_sndX, comp_id, zero_add, Linear.comp_units_smul, cone.star_fstX_inlX_assoc,
        swapF_sndX X r (N - r) (down_rel_succ _)]
      simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans]
      congr 1
      bd_sign_tac
    · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, transposeHom_f, bdSwap_f, star_swapF,
        add_comp, Linear.units_smul_comp, assoc, sub_sub_cancel, eqToHom_naturality, smul_add,
        eqToHom_desusp_sndX, inlX_sndX_assoc, zero_comp, comp_zero, smul_zero, inrX_sndX, comp_id,
        zero_add, Linear.comp_units_smul, cone.star_sndX_inlX_assoc,
        swapF_sndX X r (N - r) (down_rel_succ _)]

/-- `∂φ₀` commutes with the Kar idempotents: `p_∂^* ∂φ₀ = ∂φ₀ p_∂`. -/
lemma dualHom_bdP_comp_bdSwap : dualHom J N X.bdP ≫ X.bdSwap = X.bdSwap ≫ X.bdP := by
  ext r
  apply ext_to_X X.φ (r + 1) r (down_rel_succ r) <;>
    apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
  · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, comp_f, dualHom_f, desuspMap_f,
      bdSwap_f, assoc, swapF_fstX, Linear.comp_units_smul, star_fstX_star_coneMap_assoc,
      StrictInvolution.star_star, cone.star_fstX_inrX_assoc, zero_comp, comp_zero, smul_zero,
      coneMap_f_fstX, star_fstX_swapF_assoc, Linear.units_smul_comp, inrX_fstX_assoc]
  · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, comp_f, dualHom_f, desuspMap_f,
      bdSwap_f, assoc, swapF_fstX, Linear.comp_units_smul, star_sndX_star_coneMap_assoc,
      cone.star_sndX_inrX_assoc, star_f_XIsoOfEq, coneMap_f_fstX, star_sndX_swapF_assoc,
      Linear.units_smul_comp, inlX_fstX_assoc]
  · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, comp_f, dualHom_f, desuspMap_f,
      bdSwap_f, assoc, swapF_sndX X r (N - r) (down_rel_succ _), Linear.comp_units_smul,
      star_fstX_star_coneMap_assoc, StrictInvolution.star_star, cone.star_fstX_inlX_assoc,
      XIsoOfEq_hom_naturality, coneMap_f_sndX, star_fstX_swapF_assoc, Linear.units_smul_comp,
      inrX_sndX_assoc]
  · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, comp_f, dualHom_f, desuspMap_f,
      bdSwap_f, assoc, swapF_sndX X r (N - r) (down_rel_succ _), Linear.comp_units_smul,
      star_sndX_star_coneMap_assoc, cone.star_sndX_inlX_assoc, zero_comp, comp_zero, smul_zero,
      coneMap_f_sndX, star_sndX_swapF_assoc, Linear.units_smul_comp, inlX_sndX_assoc]

/-- The inverse components `(x, c) ↦ (α, β) = ((-1)^{rN} c, (-1)^{N+r} x)`. -/
def swapInvF (r : ℤ) : X.bdC.X r ⟶ (dualComplex J N X.bdC).X r :=
  (r * N).negOnePow • (sndX X.φ (r + 1) ≫
      (X.C.XIsoOfEq (by omega : r + 1 = N + 1 - (N - r))).hom ≫
        J.star (fstX X.φ (N - r + 1) (N - r) (down_rel_succ _))) +
    (N + r).negOnePow • (fstX X.φ (r + 1) r (down_rel_succ r) ≫
      (X.C.XIsoOfEq (by omega : N + 1 - r = N - r + 1)).hom ≫ J.star (sndX X.φ (N - r + 1)))

instance : IsIso X.bdSwap := by
  have (r : ℤ) : IsIso (X.bdSwap.f r) := by
    refine ⟨X.swapInvF r, ?_, ?_⟩
    · apply cone.ext_star (J := J) X.φ (N - r + 1) (N - r) (down_rel_succ _)
      · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, bdSwap_f, swapInvF, comp_add,
          Linear.comp_units_smul, star_fstX_swapF_assoc, Linear.units_smul_comp, assoc,
          inrX_sndX_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, XIsoOfEq_rfl, Iso.refl_hom,
          id_comp, smul_smul, Int.units_mul_self, one_smul, inrX_fstX_assoc, zero_comp, comp_zero,
          smul_zero, add_zero, comp_id]
      · simp only [dualComplex_X, desusp_X, homotopyCofiber_X, bdSwap_f, swapInvF, comp_add,
          Linear.comp_units_smul, star_sndX_swapF_assoc, Linear.units_smul_comp, assoc,
          inlX_sndX_assoc, zero_comp, comp_zero, smul_zero, inlX_fstX_assoc,
          XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, XIsoOfEq_rfl, Iso.refl_hom, id_comp, smul_smul,
          Int.units_mul_self, one_smul, zero_add, comp_id]
    · apply ext_to_X X.φ (r + 1) r (down_rel_succ r)
      · simp only [desusp_X, homotopyCofiber_X, dualComplex_X, swapInvF, bdSwap_f, add_comp,
          Linear.units_smul_comp, assoc, swapF_fstX, Linear.comp_units_smul,
          cone.star_fstX_inrX_assoc, zero_comp, smul_zero, comp_zero, cone.star_sndX_inrX_assoc,
          XIsoOfEq_hom_comp_XIsoOfEq_hom, XIsoOfEq_rfl, Iso.refl_hom, comp_id, smul_smul,
          Int.units_mul_self, one_smul, zero_add, id_comp]
      · simp only [desusp_X, homotopyCofiber_X, dualComplex_X, swapInvF, bdSwap_f, add_comp,
          Linear.units_smul_comp, assoc, swapF_sndX X r (N - r) (down_rel_succ _),
          Linear.comp_units_smul, cone.star_fstX_inlX_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom,
          XIsoOfEq_rfl, Iso.refl_hom, comp_id, smul_smul, Int.units_mul_self, one_smul,
          cone.star_sndX_inlX_assoc, zero_comp, smul_zero, comp_zero, add_zero, id_comp]
  exact Hom.isIso_of_components _

/-- **The boundary structure** `∂φ = ∂φ₀ p_∂ : (∂C^{N-*}, p_∂^*) ⟶ (∂C, p_∂)` (`φ_1 = 0` since `φ`
is strictly symmetric, so `∂φ` is Ranicki's `∂φ₀` and `∂φ_s = 0` for `s ≥ 1`). -/
@[implicit_reducible] def bdφ : dualComplex J N X.bdC ⟶ X.bdC := X.bdSwap ≫ X.bdP

lemma bdφ_kar : dualHom J N X.bdP ≫ X.bdφ ≫ X.bdP = X.bdφ := by
  rw [bdφ, assoc, reassoc_of% X.dualHom_bdP_comp_bdSwap, X.bdP_idem, X.bdP_idem]

lemma bdφ_symm : IsStrictSymm J N X.bdφ := by
  have h := transposeHom_comp (J := J) (N := N) (𝟙 X.bdC) X.bdSwap X.bdP
  simp only [dualHom_id, id_comp, comp_id] at h
  rw [IsStrictSymm, bdφ, h, X.bdSwap_symm, X.dualHom_bdP_comp_bdSwap]

/-- **∂C is Poincaré** ([Ran80I, Prop. 3.4]): `∂φ₀` is even a chain isomorphism. -/
lemma bdφ_poincare : IsPoincare J N X.bdP X.bdφ :=
  isPoincare_comp_of_isIso X.bdP_idem X.bdSwap X.dualHom_bdP_comp_bdSwap

/-- `p_∂` is compatible with the projection `∂C = Σ⁻¹Cone(φ) ⟶ C^{N+1-*}`. -/
@[reassoc]
lemma bdP_comp_coneFst : X.bdP ≫ coneFst X.φ = coneFst X.φ ≫ dualHom J (N + 1) X.p := by
  ext n; simp only [desusp_X, homotopyCofiber_X, dualComplex_X, comp_f, desuspMap_f, coneFst_f,
      coneMap_f_fstX, dualHom_f]

/-- The relative boundary vanishes strictly: `i ∂φ₀ i^* = 0` for the projection `i`. -/
lemma dualHom_coneFst_comp_bdSwap_comp_coneFst :
    dualHom J N (coneFst X.φ) ≫ X.bdSwap ≫ coneFst X.φ = 0 := by
  ext r
  simp only [dualComplex_X, comp_f, desusp_X, homotopyCofiber_X, dualHom_f, coneFst_f, bdSwap_f,
      star_fstX_swapF_assoc, Linear.units_smul_comp, assoc, inrX_fstX, comp_zero, smul_zero, zero_f]

/-- **The boundary map** `j = i p^* : ∂C ⟶ C^{N+1-*}`, `(x, c) ↦ p^* x`. -/
def bdJ : X.bdC ⟶ dualComplex J (N + 1) X.C := coneFst X.φ ≫ dualHom J (N + 1) X.p

@[simp]
lemma bdJ_f (n : ℤ) :
    X.bdJ.f n = fstX X.φ (n + 1) n (down_rel_succ n) ≫ (dualHom J (N + 1) X.p).f n := rfl

lemma bdJ_kar : X.bdP ≫ X.bdJ ≫ dualHom J (N + 1) X.p = X.bdJ := by
  simp only [bdJ, assoc, dualHom_p_idem, X.bdP_comp_coneFst_assoc]

lemma bdJ_rel : dualHom J N X.bdJ ≫ X.bdφ ≫ X.bdJ = 0 := by
  rw [bdJ, bdφ, dualHom_comp]
  simp only [assoc, X.bdP_comp_coneFst_assoc,
    reassoc_of% X.dualHom_coneFst_comp_bdSwap_comp_coneFst, zero_comp, comp_zero]

/-- The relative boundary `δ∂φ = 0` (a pair `(0, ∂φ)` as in [Ran80I, Prop. 3.4]). -/
def bdRel : Homotopy (dualHom J N X.bdJ ≫ X.bdφ ≫ X.bdJ) 0 := Homotopy.ofEq X.bdJ_rel

/-- `ι : C ⟶ Cone(j)`, `c ↦ ((0, c), 0)`. -/
def coneι : X.C ⟶ cone X.bdJ where
  f s := (X.C.XIsoOfEq (by omega : s = s - 1 + 1)).hom ≫ inrX X.φ (s - 1 + 1) ≫
    inlX X.bdJ (s - 1) s (down_rel_pred s)
  comm' s s' h := by
    obtain rfl : s' = s - 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply ext_to_X X.bdJ (s - 1) (s - 1 - 1) (down_rel_pred _)
    · simp only [desusp_X, homotopyCofiber_X, homotopyCofiber_d, assoc,
        inlX_d_assoc X.bdJ s (s - 1) (s - 1 - 1) (down_rel_pred s) (down_rel_pred _), neg_comp,
        neg_neg, dualComplex_X, bdJ_f, dualHom_f, add_comp, inlX_fstX, comp_id, inrX_fstX,
        comp_zero, add_zero, inrX_d, XIsoOfEq_hom_comp_d_assoc, d_comp_XIsoOfEq_hom_assoc]
    · simp only [dualComplex_X, homotopyCofiber_X, homotopyCofiber_d, assoc,
        d_sndX X.bdJ s (s - 1) (down_rel_pred s), desusp_X, bdJ_f, dualHom_f,
        Linear.comp_units_smul, comp_add, inlX_fstX_assoc, inlX_sndX_assoc, zero_comp, smul_zero,
        add_zero, inrX_fstX_assoc, comp_zero, d_comp_XIsoOfEq_hom_assoc, inlX_sndX]

/-- `π : Cone(j) ⟶ C`, `((x, c), e) ↦ c - φ e`. -/
def coneπ : cone X.bdJ ⟶ X.C where
  f s := fstX X.bdJ s (s - 1) (down_rel_pred s) ≫ sndX X.φ (s - 1 + 1) ≫
      (X.C.XIsoOfEq (by omega : s - 1 + 1 = s)).hom - sndX X.bdJ s ≫ X.φ.f s
  comm' s s' h := by
    obtain rfl : s' = s - 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply ext_from_X X.bdJ (s - 1) s (down_rel_pred s)
    · apply ext_from_X X.φ (s - 1) (s - 1 + 1) (down_rel_succ _)
      · simp [inlX_d_assoc X.bdJ s (s - 1) (s - 1 - 1) (down_rel_pred s) (down_rel_pred _),
          d_sndX_assoc X.φ (s - 1 + 1) (s - 1 - 1 + 1) (by simp)]
      · simp [inlX_d_assoc X.bdJ s (s - 1) (s - 1 - 1) (down_rel_pred s) (down_rel_pred _),
          d_sndX_assoc X.φ (s - 1 + 1) (s - 1 - 1 + 1) (by simp)]
    · simp only [dualComplex_X, homotopyCofiber_X, desusp_X, sub_comp, assoc, XIsoOfEq_hom_comp_d,
        Hom.comm, Linear.units_smul_comp, Linear.comp_units_smul, comp_sub, inrX_fstX_assoc,
        zero_comp, inrX_sndX_assoc, zero_sub, homotopyCofiber_d, inrX_d_assoc, comp_zero]

@[simp]
lemma coneι_f (s : ℤ) : X.coneι.f s = (X.C.XIsoOfEq (by omega : s = s - 1 + 1)).hom ≫
    inrX X.φ (s - 1 + 1) ≫ inlX X.bdJ (s - 1) s (down_rel_pred s) := rfl

@[simp]
lemma coneπ_f (s : ℤ) : X.coneπ.f s = fstX X.bdJ s (s - 1) (down_rel_pred s) ≫
    sndX X.φ (s - 1 + 1) ≫ (X.C.XIsoOfEq (by omega : s - 1 + 1 = s)).hom -
      sndX X.bdJ s ≫ X.φ.f s := rfl

@[reassoc (attr := simp)]
lemma coneι_coneπ : X.coneι ≫ X.coneπ = 𝟙 X.C := by
  ext s; simp only [comp_f, homotopyCofiber_X, coneι_f, coneπ_f, desusp_X, dualComplex_X, comp_sub,
      assoc, inlX_fstX_assoc, inrX_sndX_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom, XIsoOfEq_rfl,
      Iso.refl_hom, inlX_sndX_assoc, zero_comp, comp_zero, sub_zero, id_f]

lemma bdP_comp_bdJ : X.bdP ≫ X.bdJ = X.bdJ ≫ dualHom J (N + 1) X.p := by
  simp only [bdJ, X.bdP_comp_coneFst_assoc, dualHom_p_idem, assoc]

/-- The Kar idempotent `p_∂ ⊕ p^*` of `Cone(j)`. -/
abbrev coneIdem : cone X.bdJ ⟶ cone X.bdJ := coneMap X.bdP (dualHom J (N + 1) X.p) X.bdP_comp_bdJ

lemma coneIdem_comp_coneπ : X.coneIdem ≫ X.coneπ = X.coneπ ≫ X.p := by
  ext n
  apply ext_from_X X.bdJ (n - 1) n (down_rel_pred n)
  · apply ext_from_X X.φ (n - 1) (n - 1 + 1) (down_rel_succ _) <;>
      simp [XIsoOfEq_hom_naturality]
  · simp only [dualComplex_X, comp_f, homotopyCofiber_X, coneπ_f, desusp_X, comp_sub,
      coneMap_f_fstX_assoc, desuspMap_f, coneMap_f_sndX_assoc, dualHom_f, star_p_f_comp_φ_f,
      inrX_fstX_assoc, zero_comp, inrX_sndX_assoc, zero_sub, sub_comp, assoc, φ_f_comp_p_f]

set_option linter.unusedSimpArgs false in
/-- `coneIdem ≃ coneIdem π ι` via `h((x, c), e) = ((e, 0), 0)`. -/
def coneHomotopy : Homotopy X.coneIdem (X.coneIdem ≫ X.coneπ ≫ X.coneι) :=
  homotopyCongr ((Homotopy.nullHomotopy' (C := cone X.bdJ) (D := cone X.bdJ) fun a b h ↦
    sndX X.bdJ a ≫ inlX X.φ a (a + 1) (down_rel_succ a) ≫ inlX X.bdJ a b h).add
      (Homotopy.refl (X.coneIdem ≫ X.coneπ ≫ X.coneι))) (by
    ext n
    rw [add_f_apply, Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
    have h₁ := d_sndX X.bdJ n (n - 1) (down_rel_pred n)
    have h₂ := inlX_d X.bdJ (n + 1) n (n - 1) (down_rel_succ n) (down_rel_pred n)
    have h₃ := d_fstX X.φ (n + 1) (n - 1 + 1) (n - 1) (by simp) (down_rel_succ _)
    have h₄ := d_sndX X.φ (n + 1) (n - 1 + 1) (by simp only [sub_add_cancel, ComplexShape.down_Rel])
    apply ext_from_X X.bdJ (n - 1) n (down_rel_pred n)
    · apply ext_from_X X.φ (n - 1) (n - 1 + 1) (down_rel_succ _) <;>
        apply ext_to_X X.bdJ n (n - 1) (down_rel_pred n) <;>
        (try apply ext_to_X X.φ (n - 1 + 1) (n - 1) (down_rel_succ _)) <;>
        simp [reassoc_of% h₁, reassoc_of% h₂, reassoc_of% h₃, reassoc_of% h₄,
          XIsoOfEq_hom_naturality]
    · apply ext_to_X X.bdJ n (n - 1) (down_rel_pred n) <;>
        (try apply ext_to_X X.φ (n - 1 + 1) (n - 1) (down_rel_succ _)) <;>
        simp [h₁, h₂, h₃, h₄, reassoc_of% h₁, reassoc_of% h₂, reassoc_of% h₃, reassoc_of% h₄,
          XIsoOfEq_hom_naturality, dualComplex_XIsoOfEq_hom]) (zero_add _)

@[simp]
lemma relTop_bdRel (r : ℤ) : relTop X.bdRel r = 0 := by
  simp only [dualComplex_X, relTop, bdRel, Homotopy.ofEq, Pi.zero_apply, comp_zero]

@[reassoc]
lemma star_fstX_star_coneι (s k : ℤ) (h : (ComplexShape.down ℤ).Rel s k) :
    J.star (fstX X.bdJ s k h) ≫ J.star (X.coneι.f s) =
      J.star (inrX X.φ (k + 1)) ≫ (X.C.XIsoOfEq (by simp at h; omega : k + 1 = s)).hom := by
  obtain rfl : k = s - 1 := by simp only [ComplexShape.down_Rel] at h; omega
  simp only [desusp_X, homotopyCofiber_X, coneι_f, ← J.star_comp, assoc, inlX_fstX, comp_id]
  simp only [J.star_comp, star_XIsoOfEq_hom]

@[reassoc]
lemma star_sndX_star_coneι (s : ℤ) : J.star (sndX X.bdJ s) ≫ J.star (X.coneι.f s) = 0 := by
  simp only [dualComplex_X, coneι_f, ← J.star_comp, assoc, inlX_sndX, comp_zero,
      StrictInvolution.star_zero]

/-- The relative duality map of the boundary pair is `(-1)^{N+1} (p ι)^*`. -/
lemma relDuality_bdRel :
    relDuality X.bdRel = (N + 1).negOnePow • dualHom J (N + 1) (X.p ≫ X.coneι) := by
  ext r
  apply cone.ext_star (J := J) X.bdJ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp only [desusp_X, homotopyCofiber_X, dualComplex_X, bdφ, relDuality_f, relTop_bdRel,
      comp_zero, comp_f, bdSwap_f, desuspMap_f, bdJ_f, dualHom_f, assoc, coneMap_f_fstX_assoc,
      star_p_f_idem, swapF_fstX_assoc, Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      zero_add, cone.star_fstX_inlX_assoc, dualHom_comp, units_smul_f_apply,
      star_fstX_star_coneι_assoc]
    congr 1
    bd_sign_tac
  · simp only [dualComplex_X, bdφ, relDuality_f, relTop_bdRel, comp_zero, desusp_X,
      homotopyCofiber_X, comp_f, bdSwap_f, desuspMap_f, bdJ_f, dualHom_f, assoc,
      coneMap_f_fstX_assoc, star_p_f_idem, zero_add, Linear.comp_units_smul,
      cone.star_sndX_inlX_assoc, zero_comp, smul_zero, dualHom_comp, units_smul_f_apply,
      star_sndX_star_coneι_assoc]

/-- **The boundary pair is Poincaré** ([Ran80I, Prop. 3.4]): `Ψ = ±(p ι)^*` is a Kar equivalence,
with inverse `±(π p)^*`, since `ι π = 1` and `π ι ≃ 1` on `(Cone(j), p_∂ ⊕ p^*)`. -/
theorem isKarEquiv_relDuality :
    IsKarEquiv (dualHom J (N + 1) X.coneIdem) (dualHom J (N + 1) X.p) (relDuality X.bdRel) := by
  rw [relDuality_bdRel]
  suffices h : IsKarEquiv (dualHom J (N + 1) X.coneIdem) (dualHom J (N + 1) X.p)
      (dualHom J (N + 1) (X.p ≫ X.coneι)) by
    rcases Int.units_eq_one_or (N + 1).negOnePow with e | e <;> rw [e]
    · simpa only [dualHom_comp, one_smul] using h
    · simpa only [dualHom_comp, Units.neg_smul, one_smul] using h.neg
  refine ⟨dualHom J (N + 1) (X.coneπ ≫ X.p), ?_, ⟨Homotopy.ofEq ?_⟩, ⟨homotopyCongr
    (dualHomotopy J (N + 1) X.coneHomotopy.symm) ?_ rfl⟩⟩
  · simp only [← dualHom_comp, assoc, reassoc_of% X.coneIdem_comp_coneπ, X.p_idem]
  · simp only [← dualHom_comp, assoc, X.coneι_coneπ_assoc, X.p_idem]
  · simp only [← dualHom_comp, assoc, reassoc_of% X.coneIdem_comp_coneπ, X.p_idem_assoc]

/-- Support: if `(C, p)` is concentrated in `[1, N+1]`, then `∂C` is concentrated in `[0, N]`.
(In general `∂C_r = C^{N+1-r} ⊕ C_{r+1}` lives in `[-1, N+1]`; Ranicki's `∂C` is
`(N)`-dimensional only up to the ends `C_0`, `C^0`.) -/
lemma bdP_support (h : SupportedIn X.p 1 (N + 1)) : SupportedIn X.bdP 0 N := by
  intro r hr
  rw [desuspMap_f, coneMap_f _ (r + 1) r (down_rel_succ r)]
  simp only [desusp_X, homotopyCofiber_X, dualComplex_X, dualHom_f, h (N + 1 - r) (by omega),
      StrictInvolution.star_zero, zero_comp, comp_zero, h (r + 1) (by omega), add_zero]

@[reassoc (attr := simp)]
lemma star_fstX_bdφ_f_fstX (r : ℤ) :
    J.star (fstX X.φ (N - r + 1) (N - r) (down_rel_succ _)) ≫ X.bdφ.f r ≫
      fstX X.φ (r + 1) r (down_rel_succ r) = 0 := by
  simp only [dualComplex_X, desusp_X, homotopyCofiber_X, bdφ, comp_f, bdSwap_f, desuspMap_f, assoc,
      coneMap_f_fstX, dualHom_f, star_fstX_swapF_assoc, Linear.units_smul_comp, inrX_fstX_assoc,
      zero_comp, comp_zero, smul_zero]

@[reassoc (attr := simp)]
lemma star_fstX_bdφ_f_sndX (r : ℤ) :
    J.star (fstX X.φ (N - r + 1) (N - r) (down_rel_succ _)) ≫ X.bdφ.f r ≫ sndX X.φ (r + 1) =
      (r * N).negOnePow • ((X.C.XIsoOfEq (by omega : N + 1 - (N - r) = r + 1)).hom ≫
        X.p.f (r + 1)) := by
  simp only [dualComplex_X, desusp_X, homotopyCofiber_X, bdφ, comp_f, bdSwap_f, desuspMap_f, assoc,
      coneMap_f_sndX, star_fstX_swapF_assoc, Linear.units_smul_comp, inrX_sndX_assoc]

@[reassoc (attr := simp)]
lemma star_sndX_bdφ_f_fstX (r : ℤ) :
    J.star (sndX X.φ (N - r + 1)) ≫ X.bdφ.f r ≫ fstX X.φ (r + 1) r (down_rel_succ r) =
      (N + r).negOnePow • ((X.C.XIsoOfEq (by omega : N - r + 1 = N + 1 - r)).hom ≫
        J.star (X.p.f (N + 1 - r))) := by
  simp only [dualComplex_X, desusp_X, homotopyCofiber_X, bdφ, comp_f, bdSwap_f, desuspMap_f, assoc,
      coneMap_f_fstX, dualHom_f, star_sndX_swapF_assoc, Linear.units_smul_comp, inlX_fstX_assoc]

@[reassoc (attr := simp)]
lemma star_sndX_bdφ_f_sndX (r : ℤ) :
    J.star (sndX X.φ (N - r + 1)) ≫ X.bdφ.f r ≫ sndX X.φ (r + 1) = 0 := by
  simp only [desusp_X, homotopyCofiber_X, bdφ, comp_f, dualComplex_X, bdSwap_f, desuspMap_f, assoc,
      coneMap_f_sndX, star_sndX_swapF_assoc, Linear.units_smul_comp, inlX_sndX_assoc, zero_comp,
      comp_zero, smul_zero]

/-- **The boundary** `∂(C, φ) = (∂C, p_∂, ∂φ)` ([Ran80I, Prop. 3.4]): an `N`-dimensional
strictly symmetric Poincaré complex (no Poincaré hypothesis on `φ`). -/
@[simps]
def boundary (h : SupportedIn X.p 1 (N + 1)) : SymPoincare J N where
  C := X.bdC
  p := X.bdP
  p_idem := X.bdP_idem
  support := X.bdP_support h
  φ := X.bdφ
  φ_kar := X.bdφ_kar
  symm := X.bdφ_symm
  poincare := X.bdφ_poincare

/-- **The boundary pair** `(j : ∂C ⟶ C^{N+1-*}, (0, ∂φ))` ([Ran80I, Prop. 3.4]): an
`(N+1)`-dimensional strictly symmetric Poincaré pair with boundary `∂(C, φ)`. -/
@[simps]
def boundaryPair (h : SupportedIn X.p 1 (N + 1)) : SymPair J N where
  bd := X.boundary h
  D := dualComplex J (N + 1) X.C
  pD := dualHom J (N + 1) X.p
  pD_idem := X.dualHom_p_idem
  support := (h.dualHom (J := J) (N := N + 1)).mono (by omega) (by omega)
  j := X.bdJ
  j_kar := X.bdJ_kar
  δφ := X.bdRel
  δφ_kar r r' := by simp only [dualComplex_X, dualHom_f, StrictInvolution.star_star, bdRel,
      Homotopy.ofEq, Pi.zero_apply, zero_comp, comp_zero]
  symm := by
    unfold IsSymmHomotopy
    erw [transposeHomotopy_hom]
    funext r r'
    simp only [dualComplex_X, transposeHomFamily, bdRel, Homotopy.ofEq, Pi.zero_apply,
        StrictInvolution.star_zero, bidual_hom_f, Linear.comp_units_smul, zero_comp, smul_zero]
  poincare := X.isKarEquiv_relDuality

/-- `∂(C, φ)` is null-cobordant. -/
theorem nullCobordant_boundary (h : SupportedIn X.p 1 (N + 1)) :
    NullCobordant (X.boundary h) :=
  ⟨X.boundaryPair h, rfl⟩

end SymComplex

section Map

variable {J N} {W : Type u'} [Category.{v'} W] [Preadditive W] {J' : StrictInvolution W}
  (Φ : InvFunctor J J')

/-- The image `F(C, p, φ)` of a symmetric complex under a duality-preserving functor. -/
@[simps C p, implicit_reducible]
def SymComplex.map (X : SymComplex J N) : SymComplex J' N where
  C := Φ.mapC X.C
  p := Φ.mapH X.p
  p_idem := by rw [← Functor.map_comp, X.p_idem]
  φ := Φ.mapDual X.φ
  φ_kar := by
    rw [Φ.mapDual_eq, Φ.dualHom_mapH]
    simp only [assoc, Iso.hom_inv_id_assoc, ← Functor.map_comp, X.φ_kar]
  symm := by rw [IsStrictSymm, Φ.transposeHom_mapDual, X.symm]

lemma SymComplex.map_φ (X : SymComplex J N) : (X.map Φ).φ = Φ.mapDual X.φ := rfl

@[simp]
lemma SymComplex.map_φ_f (X : SymComplex J N) (r : ℤ) : (X.map Φ).φ.f r = Φ.F.map (X.φ.f r) := rfl

lemma SymPoincare.toSymComplex_map (P : SymPoincare J N) :
    (P.map Φ).toSymComplex = P.toSymComplex.map Φ := rfl

namespace BoundaryConstruction

lemma supportedIn_map {C : ChainComplex V ℤ} {p : C ⟶ C} {lo hi : ℤ} (h : SupportedIn p lo hi) :
    SupportedIn (Φ.mapH p) lo hi :=
  fun r hr ↦ by simp only [Functor.mapHomologicalComplex_obj_X,
      Functor.mapHomologicalComplex_map_f, h r hr, Functor.map_zero]

@[simp]
lemma map_XIsoOfEq_hom (K : ChainComplex V ℤ) {a b : ℤ} (h : a = b) :
    Φ.F.map (K.XIsoOfEq h).hom = ((Φ.mapC K).XIsoOfEq h).hom := by
  subst h; simp only [XIsoOfEq_rfl, Iso.refl_hom, CategoryTheory.Functor.map_id,
      Functor.mapHomologicalComplex_obj_X]

@[simp]
lemma map_units_smul {A B : V} (u : ℤˣ) (f : A ⟶ B) :
    Φ.F.map (u • f) = u • Φ.F.map f := by
  rw [Units.smul_def, Functor.map_zsmul, ← Units.smul_def]

variable [HasBinaryBiproducts V] {A B : ChainComplex V ℤ} (f : A ⟶ B)

@[reassoc (attr := simp)]
lemma map_inlX_fstX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    Φ.F.map (inlX f k i h) ≫ Φ.F.map (fstX f i k h) = 𝟙 _ := by
  rw [← Φ.F.map_comp, inlX_fstX, Φ.F.map_id]

@[reassoc (attr := simp)]
lemma map_inlX_sndX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    Φ.F.map (inlX f k i h) ≫ Φ.F.map (sndX f i) = 0 := by
  rw [← Φ.F.map_comp, inlX_sndX, Φ.F.map_zero]

@[reassoc (attr := simp)]
lemma map_inrX_fstX (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) :
    Φ.F.map (inrX f i) ≫ Φ.F.map (fstX f i k h) = 0 := by
  rw [← Φ.F.map_comp, inrX_fstX, Φ.F.map_zero]

@[reassoc (attr := simp)]
lemma map_inrX_sndX (i : ℤ) : Φ.F.map (inrX f i) ≫ Φ.F.map (sndX f i) = 𝟙 _ := by
  rw [← Φ.F.map_comp, inrX_sndX, Φ.F.map_id]

lemma map_cone_ext_from (i k : ℤ) (h : (ComplexShape.down ℤ).Rel i k) {T : W}
    {a b : Φ.F.obj ((cone f).X i) ⟶ T}
    (h₁ : Φ.F.map (inlX f k i h) ≫ a = Φ.F.map (inlX f k i h) ≫ b)
    (h₂ : Φ.F.map (inrX f i) ≫ a = Φ.F.map (inrX f i) ≫ b) : a = b := by
  have e : 𝟙 (Φ.F.obj ((cone f).X i)) = Φ.F.map (fstX f i k h) ≫ Φ.F.map (inlX f k i h) +
      Φ.F.map (sndX f i) ≫ Φ.F.map (inrX f i) := by
    rw [← Φ.F.map_comp, ← Φ.F.map_comp, ← Φ.F.map_add, ← cone.id_X]
    exact (Φ.F.map_id _).symm
  rw [← id_comp a, ← id_comp b, e]
  simp only [add_comp, assoc, h₁, h₂]

end BoundaryConstruction

variable [HasBinaryBiproducts V]

variable [HasBinaryBiproducts W]

namespace SymComplex

variable (X : SymComplex J (N + 1))

/-- Components of the comparison `F(∂C) ≅ ∂(FC)`. -/
def mapBdIsoX (r : ℤ) : (Φ.mapC X.bdC).X r ≅ (X.map Φ).bdC.X r where
  hom := Φ.F.map (fstX X.φ (r + 1) r (down_rel_succ r)) ≫
      inlX (X.map Φ).φ r (r + 1) (down_rel_succ r) +
    Φ.F.map (sndX X.φ (r + 1)) ≫ inrX (X.map Φ).φ (r + 1)
  inv := fstX (X.map Φ).φ (r + 1) r (down_rel_succ r) ≫
      Φ.F.map (inlX X.φ r (r + 1) (down_rel_succ r)) +
    sndX (X.map Φ).φ (r + 1) ≫ Φ.F.map (inrX X.φ (r + 1))
  hom_inv_id := by
    apply map_cone_ext_from Φ X.φ (r + 1) r (down_rel_succ r) <;> simp
  inv_hom_id := by
    apply ext_from_X (X.map Φ).φ r (r + 1) (down_rel_succ r) <;> simp

@[reassoc (attr := simp)]
lemma map_inlX_mapBdIsoX (r : ℤ) : Φ.F.map (inlX X.φ r (r + 1) (down_rel_succ r)) ≫
    (X.mapBdIsoX Φ r).hom = inlX (X.map Φ).φ r (r + 1) (down_rel_succ r) := by
  simp only [dualComplex_X, desusp_X, map_C, homotopyCofiber_X,
      Functor.mapHomologicalComplex_obj_X, mapBdIsoX, comp_add, map_inlX_fstX_assoc,
      map_inlX_sndX_assoc, zero_comp, add_zero]

@[reassoc (attr := simp)]
lemma map_inrX_mapBdIsoX (r : ℤ) :
    Φ.F.map (inrX X.φ (r + 1)) ≫ (X.mapBdIsoX Φ r).hom = inrX (X.map Φ).φ (r + 1) := by
  simp only [desusp_X, map_C, homotopyCofiber_X, Functor.mapHomologicalComplex_obj_X, mapBdIsoX,
      dualComplex_X, comp_add, map_inrX_fstX_assoc, zero_comp, map_inrX_sndX_assoc, zero_add]

@[reassoc (attr := simp)]
lemma mapBdIsoX_fstX (r : ℤ) : (X.mapBdIsoX Φ r).hom ≫ fstX (X.map Φ).φ (r + 1) r
    (down_rel_succ r) = Φ.F.map (fstX X.φ (r + 1) r (down_rel_succ r)) := by
  simp only [Functor.mapHomologicalComplex_obj_X, desusp_X, homotopyCofiber_X, map_C,
      dualComplex_X, mapBdIsoX, add_comp, assoc, inlX_fstX, comp_id, inrX_fstX, comp_zero, add_zero]

@[reassoc (attr := simp)]
lemma mapBdIsoX_sndX (r : ℤ) :
    (X.mapBdIsoX Φ r).hom ≫ sndX (X.map Φ).φ (r + 1) = Φ.F.map (sndX X.φ (r + 1)) := by
  simp only [Functor.mapHomologicalComplex_obj_X, desusp_X, homotopyCofiber_X, map_C, mapBdIsoX,
      dualComplex_X, add_comp, assoc, inlX_sndX, comp_zero, inrX_sndX, comp_id, zero_add]

/-- **Naturality**: `F(∂C) ≅ ∂(FC)`. -/
def mapBdIso : Φ.mapC X.bdC ≅ (X.map Φ).bdC :=
  Hom.isoOfComponents (X.mapBdIsoX Φ) (fun r r' h ↦ by
    obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    have h₁ := inlX_d (X.map Φ).φ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)
    have h₂ := inlX_d X.φ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)
    have h₃ := d_sndX (X.map Φ).φ (r' + 1 + 1) (r' + 1) (down_rel_succ _)
    have h₄ := d_sndX X.φ (r' + 1 + 1) (r' + 1) (down_rel_succ _)
    apply map_cone_ext_from Φ X.φ (r' + 1 + 1) (r' + 1) (down_rel_succ _) <;>
      apply ext_to_X (X.map Φ).φ (r' + 1) r' (down_rel_succ _) <;>
      simp <;> simp only [← Functor.map_comp] <;>
      simp [reassoc_of% h₁, reassoc_of% h₂, h₃, h₄, Φ.map_star])

@[simp]
lemma mapBdIso_hom_f (r : ℤ) : (X.mapBdIso Φ).hom.f r = (X.mapBdIsoX Φ r).hom := rfl

@[simp]
lemma mapBdIso_inv_f (r : ℤ) : (X.mapBdIso Φ).inv.f r = (X.mapBdIsoX Φ r).inv := rfl

@[reassoc (attr := simp)]
lemma star_fstX_star_mapBdIsoX (s : ℤ) :
    J'.star (fstX (X.map Φ).φ (s + 1) s (down_rel_succ s)) ≫ J'.star (X.mapBdIsoX Φ s).hom =
      Φ.F.map (J.star (fstX X.φ (s + 1) s (down_rel_succ s))) := by
  rw [← J'.star_comp, Φ.map_star]; congr 1; simp only [Functor.mapHomologicalComplex_obj_X,
      desusp_X, homotopyCofiber_X, map_C, dualComplex_X, mapBdIsoX_fstX]

@[reassoc (attr := simp)]
lemma star_sndX_star_mapBdIsoX (s : ℤ) :
    J'.star (sndX (X.map Φ).φ (s + 1)) ≫ J'.star (X.mapBdIsoX Φ s).hom =
      Φ.F.map (J.star (sndX X.φ (s + 1))) := by
  rw [← J'.star_comp, Φ.map_star]; congr 1; simp only [Functor.mapHomologicalComplex_obj_X,
      desusp_X, homotopyCofiber_X, map_C, mapBdIsoX_sndX]

lemma mapBdIso_hom_comp_bdP :
    (X.mapBdIso Φ).hom ≫ (X.map Φ).bdP = Φ.mapH X.bdP ≫ (X.mapBdIso Φ).hom := by
  ext r
  apply map_cone_ext_from Φ X.φ (r + 1) r (down_rel_succ r) <;>
    apply ext_to_X (X.map Φ).φ (r + 1) r (down_rel_succ r) <;>
    simp <;> simp only [← Functor.map_comp] <;> simp [Φ.map_star]

lemma mapBdIso_bdφ :
    dualHom J' N (X.mapBdIso Φ).hom ≫ Φ.mapDual X.bdφ ≫ (X.mapBdIso Φ).hom = (X.map Φ).bdφ := by
  ext r
  apply ext_to_X (X.map Φ).φ (r + 1) r (down_rel_succ r) <;>
    apply cone.ext_star (J := J') (X.map Φ).φ (N - r + 1) (N - r) (down_rel_succ _)
  all_goals simp
  all_goals simp only [← Functor.map_comp]
  all_goals simp [Φ.map_star]

/-- The boundary maps correspond: `F(j) = j_{FC}` under `F(∂C) ≅ ∂(FC)`. -/
lemma mapBdIso_hom_comp_bdJ :
    (X.mapBdIso Φ).hom ≫ (X.map Φ).bdJ = Φ.mapH X.bdJ ≫ (Φ.mapDualIso (N + 1) X.C).hom := by
  ext r
  simp only [Functor.mapHomologicalComplex_obj_X, desusp_X, homotopyCofiber_X, map_C,
      dualComplex_X, comp_f, mapBdIso_hom_f, bdJ_f, map_p, dualHom_f,
      Functor.mapHomologicalComplex_map_f, mapBdIsoX_fstX_assoc, Functor.map_comp, Φ.map_star,
      InvFunctor.mapDualIso_hom_f, comp_id]

/-- **Naturality of the boundary** under duality-preserving functors: `F(∂C, ∂φ)` and
`∂(FC, Fφ)` are (strictly) isometric. -/
def boundaryMap (h : SupportedIn X.p 1 (N + 1)) :
    SymPoincare.HomotopyIsometry ((X.boundary h).map Φ)
      ((X.map Φ).boundary (supportedIn_map Φ h)) :=
  .ofIso (X.mapBdIso Φ) (X.mapBdIso_hom_comp_bdP Φ) (X.mapBdIso_bdφ Φ)

lemma boundary_map_isometric (h : SupportedIn X.p 1 (N + 1)) :
    SymPoincare.Isometric ((X.boundary h).map Φ) ((X.map Φ).boundary (supportedIn_map Φ h)) :=
  ⟨X.boundaryMap Φ h⟩

@[simp]
lemma boundaryPair_map_bd (h : SupportedIn X.p 1 (N + 1)) :
    ((X.boundaryPair h).map Φ).bd = (X.boundary h).map Φ := rfl

end SymComplex

end Map

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.GlueKar
section _Consolidated_002

@[expose] public section

/-!
# Two-out-of-three in the middle, and Kar complexes as complexes in `Karoubi V`

Support for `Model/Glue.lean` (gluing Poincaré pairs).

* `DegreewiseSplit.contractionMiddle`, `homotopyEquivMiddle`: **R2, middle** — for a strictly
  commuting ladder of degreewise split sequences whose outer maps are homotopy equivalences, the
  middle map is one (the cones form a degreewise split sequence with contractible ends).
* `karCx`, `karMap`: a Kar complex `(X, e)` (a chain idempotent `e`) as a complex in
  `Karoubi V`; `isKarEquiv_iff`: `IsKarEquiv e e' f` iff `karMap f` is a homotopy equivalence.
* `KarSplit`: degreewise split sequences of Kar complexes; `isKarEquiv_middle`: **R2, middle,
  in `Kar V`** (by transport to `Karoubi V`), and its dual `KarSplit.dual`.
* `IsKarEquiv.dualHom`, `IsKarEquiv.transposeHom`: duals and transposes of Kar equivalences.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V]

section Middle

variable [HasBinaryBiproducts V] {K M Q : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q}
  (S : DegreewiseSplit i q)

/-- **Two-out-of-three, middle**: an extension of contractible complexes along a degreewise split
sequence is contractible; with `θ = s d t`, the contraction is
`t h_K i + q h_Q s - q h_Q θ h_K i`. -/
def DegreewiseSplit.contractionMiddle (hK : Homotopy (𝟙 K) 0) (hQ : Homotopy (𝟙 Q) 0) :
    Homotopy (𝟙 M) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' fun a b _ ↦ S.t a ≫ hK.hom a b ≫ i.f b +
    q.f a ≫ hQ.hom a b ≫ S.s b -
      q.f a ≫ hQ.hom a b ≫ S.s b ≫ M.d b a ≫ S.t a ≫ hK.hom a b ≫ i.f b) (by
      ext n
      rw [Homotopy.nullHomotopicMap'_f (down_rel_succ n) (down_rel_pred n)]
      have cK := contraction_comm hK n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n)
      have cQ := contraction_comm hQ n (n - 1) (n + 1) (down_rel_pred n) (down_rel_succ n)
      have e₁ := S.d_t n (n - 1)
      have e₄ := S.s_d (n + 1) n
      have e₇ := S.s_d_t_d (n + 1) n (n - 1)
      have e₃ : M.d n (n - 1) ≫ q.f (n - 1) = q.f n ≫ Q.d n (n - 1) := (q.comm _ _).symm
      have e₂ : i.f (n + 1) ≫ M.d (n + 1) n = K.d (n + 1) n ≫ i.f n := i.comm _ _
      have eK : hK.hom n (n + 1) ≫ K.d (n + 1) n ≫ i.f n =
          i.f n - K.d n (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n := by
        have := congrArg (· ≫ i.f n) cK
        simp only [id_comp, add_comp, assoc] at this
        exact eq_sub_of_add_eq' this.symm
      have tK : S.t n ≫ i.f n = S.t n ≫ K.d n (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
          S.t n ≫ hK.hom n (n + 1) ≫ K.d (n + 1) n ≫ i.f n := by
        have := congrArg (fun x ↦ S.t n ≫ x ≫ i.f n) cK
        simpa only [id_comp, add_comp, comp_add, assoc] using this
      have sQ : q.f n ≫ S.s n = q.f n ≫ Q.d n (n - 1) ≫ hQ.hom (n - 1) n ≫ S.s n +
          q.f n ≫ hQ.hom n (n + 1) ≫ Q.d (n + 1) n ≫ S.s n := by
        have := congrArg (fun x ↦ q.f n ≫ x ≫ S.s n) cQ
        simpa only [id_comp, add_comp, comp_add, assoc] using this
      have θQ (Z : V) (x : Q.X n ⟶ Z) : x = Q.d n (n - 1) ≫ hQ.hom (n - 1) n ≫ x +
          hQ.hom n (n + 1) ≫ Q.d (n + 1) n ≫ x := by
        conv_lhs => rw [← id_comp x, cQ]
        simp only [add_comp, assoc]
      have eA : M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
          S.t n ≫ hK.hom n (n + 1) ≫ i.f (n + 1) ≫ M.d (n + 1) n =
          S.t n ≫ i.f n + q.f n ≫ S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫
            i.f n := by
        conv_lhs => rw [← assoc (M.d n (n - 1)), e₁, e₂]
        rw [tK]
        simp only [add_comp, assoc]
        abel
      have eB : M.d n (n - 1) ≫ q.f (n - 1) ≫ hQ.hom (n - 1) n ≫ S.s n +
          q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n =
          q.f n ≫ S.s n + q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫
            i.f n := by
        conv_lhs => rw [← assoc (M.d n (n - 1)), e₃, e₄]
        rw [sQ]
        simp only [comp_add, assoc]
        abel
      have eC : M.d n (n - 1) ≫ q.f (n - 1) ≫ hQ.hom (n - 1) n ≫ S.s n ≫ M.d n (n - 1) ≫
          S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
          q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫ hK.hom n (n + 1) ≫
            i.f (n + 1) ≫ M.d (n + 1) n =
          q.f n ≫ S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n +
            q.f n ≫ hQ.hom n (n + 1) ≫ S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫ i.f n := by
        have e₇' : S.s (n + 1) ≫ M.d (n + 1) n ≫ S.t n ≫ K.d n (n - 1) ≫ hK.hom (n - 1) n ≫
            i.f n = -(Q.d (n + 1) n ≫ S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫
            i.f n) := by
          simp only [← assoc] at e₇ ⊢
          rw [e₇, neg_comp, neg_comp]
        conv_lhs => rw [← assoc (M.d n (n - 1)), e₃, e₂, eK]
        conv_rhs => rw [θQ _ (S.s n ≫ M.d n (n - 1) ≫ S.t (n - 1) ≫ hK.hom (n - 1) n ≫ i.f n)]
        simp only [comp_sub, comp_add, assoc, e₇', comp_neg]
        abel
      have hsum := sub_eq_zero.mpr (congr_arg₂ (fun x y => x - y) (congr_arg₂ (· + ·) eA eB) eC)
      beta_reduce at hsum
      simp only [comp_add, comp_sub, add_comp, sub_comp, assoc, id_f]
      rw [← S.total n, ← sub_eq_zero]
      refine Eq.trans ?_ hsum
      abel) (by simp only)

variable {K' M' Q' : ChainComplex V ℤ} {i' : K' ⟶ M'} {q' : M' ⟶ Q'} (S' : DegreewiseSplit i' q')

/-- **Two-out-of-three (R2), middle**: for a strictly commuting ladder of degreewise split
sequences whose outer maps are homotopy equivalences, the middle map `m` is one. -/
def homotopyEquivMiddle (el : HomotopyEquiv K K') (er : HomotopyEquiv Q Q') (m : M ⟶ M')
    (h₁ : i ≫ m = el.hom ≫ i') (h₂ : q ≫ er.hom = m ≫ q') : HomotopyEquiv M M' :=
  homotopyEquivOfCone ((S.cone S' h₁ h₂).contractionMiddle (coneContraction el)
    (coneContraction er))

@[simp]
lemma homotopyEquivMiddle_hom (el : HomotopyEquiv K K') (er : HomotopyEquiv Q Q') (m : M ⟶ M')
    (h₁ : i ≫ m = el.hom ≫ i') (h₂ : q ≫ er.hom = m ≫ q') :
    (homotopyEquivMiddle S S' el er m h₁ h₂).hom = m := rfl

end Middle

/-! ### Kar complexes as complexes in `Karoubi V` -/

section Kar

open Idempotents

variable {X Y Z : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {e'' : Z ⟶ Z}

@[reassoc (attr := simp)]
lemma idem_f (he : e ≫ e = e) (r : ℤ) : e.f r ≫ e.f r = e.f r := by rw [← comp_f, he]

lemma kar_left {f : X ⟶ Y} (he : e ≫ e = e) (hf : e ≫ f ≫ e' = f) : e ≫ f = f :=
  calc e ≫ f = e ≫ e ≫ f ≫ e' := by rw [hf]
  _ = e ≫ f ≫ e' := by rw [← assoc, he]
  _ = f := hf

lemma kar_right {f : X ⟶ Y} (he' : e' ≫ e' = e') (hf : e ≫ f ≫ e' = f) : f ≫ e' = f :=
  calc f ≫ e' = (e ≫ f ≫ e') ≫ e' := by rw [hf]
  _ = e ≫ f ≫ e' := by simp only [assoc, he']
  _ = f := hf

@[reassoc]
lemma kar_left_f {f : X ⟶ Y} (he : e ≫ e = e) (hf : e ≫ f ≫ e' = f) (r : ℤ) :
    e.f r ≫ f.f r = f.f r := by
  rw [← comp_f, kar_left he hf]

@[reassoc]
lemma kar_right_f {f : X ⟶ Y} (he' : e' ≫ e' = e') (hf : e ≫ f ≫ e' = f) (r : ℤ) :
    f.f r ≫ e'.f r = f.f r := by
  rw [← comp_f, kar_right he' hf]

lemma kar_f {f : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (r : ℤ) : e.f r ≫ f.f r ≫ e'.f r = f.f r := by
  rw [← comp_f, ← comp_f, hf]

variable (e) in
/-- The Kar complex `(X, e)` as a complex in `Karoubi V`: `(X_r, e_r)` with differential
`e_r d = d e_{r-1}`. -/
@[reducible] def karCx (he : e ≫ e = e) : ChainComplex (Karoubi V) ℤ where
  X r := ⟨X.X r, e.f r, idem_f he r⟩
  d r r' := ⟨e.f r ≫ X.d r r', by simp [e.comm_assoc, he]⟩
  shape r r' h := by ext; simp only [X.shape r r' h, comp_zero, zero_def]
  d_comp_d' r r' r'' _ _ := by ext; simp only [Hom.comm, Karoubi.comp_f, assoc, e.comm_assoc,
      d_comp_d_assoc, zero_comp, zero_def]

@[simp]
lemma karCx_X_p (he : e ≫ e = e) (r : ℤ) : ((karCx e he).X r).p = e.f r := rfl

@[simp]
lemma karCx_d_f (he : e ≫ e = e) (r r' : ℤ) : ((karCx e he).d r r').f = e.f r ≫ X.d r r' := rfl

/-- A Kar chain map `f : (X, e) ⟶ (Y, e')` (`e f e' = f`) as a chain map in `Karoubi V`. -/
def karMap (he : e ≫ e = e) (he' : e' ≫ e' = e') (f : X ⟶ Y) (hf : e ≫ f ≫ e' = f) :
    karCx e he ⟶ karCx e' he' where
  f r := ⟨f.f r, kar_f hf r⟩
  comm' r r' _ := by
    ext
    simp only [Karoubi.comp_f, assoc]
    rw [← Hom.comm, kar_left_f_assoc he hf, kar_right_f_assoc he' hf]

@[simp]
lemma karMap_f_f (he : e ≫ e = e) (he' : e' ≫ e' = e') (f : X ⟶ Y) (hf : e ≫ f ≫ e' = f)
    (r : ℤ) : ((karMap he he' f hf).f r).f = f.f r := rfl

lemma kar_comp (he : e ≫ e = e) (he'' : e'' ≫ e'' = e'') {f : X ⟶ Y} (hf : e ≫ f ≫ e' = f) {g : Y ⟶ Z} (hg : e' ≫ g ≫ e'' = g) :
    e ≫ (f ≫ g) ≫ e'' = f ≫ g := by
  rw [assoc, kar_right he'' hg, ← assoc, kar_left he hf]

variable (he : e ≫ e = e) (he' : e' ≫ e' = e') (he'' : e'' ≫ e'' = e'')

lemma karMap_comp (f : X ⟶ Y) (hf : e ≫ f ≫ e' = f) (g : Y ⟶ Z) (hg : e' ≫ g ≫ e'' = g) :
    karMap he he' f hf ≫ karMap he' he'' g hg = karMap he he'' (f ≫ g) (kar_comp he he'' hf hg) := by
  ext; rfl

lemma karMap_id : karMap he he e (by simp only [he]) = 𝟙 _ := by
  ext; rfl

lemma karMap_congr {f g : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (hg : e ≫ g ≫ e' = g) (h : f = g) :
    karMap he he' f hf = karMap he he' g hg := by
  subst h; rfl

/-- The underlying chain map in `V` of a chain map in `Karoubi V`. -/
def ofKar (g : karCx e he ⟶ karCx e' he') : X ⟶ Y where
  f r := (g.f r).f
  comm' r r' _ := by
    have := congrArg Karoubi.Hom.f (g.comm r r')
    simp only [Karoubi.comp_f, assoc] at this
    have h₁ : e.f r ≫ X.d r r' ≫ (g.f r').f = X.d r r' ≫ (g.f r').f := by
      rw [← assoc, Hom.comm, assoc]
      congr 1
      exact Karoubi.p_comp (g.f r')
    have h₂ : (g.f r).f ≫ e'.f r = (g.f r).f := Karoubi.comp_p (g.f r)
    rw [← h₁, ← this, reassoc_of% h₂]

@[simp]
lemma ofKar_f (g : karCx e he ⟶ karCx e' he') (r : ℤ) : (ofKar he he' g).f r = (g.f r).f := rfl

lemma ofKar_kar (g : karCx e he ⟶ karCx e' he') : e ≫ ofKar he he' g ≫ e' = ofKar he he' g := by
  ext r
  exact (g.f r).comm

lemma karMap_ofKar (g : karCx e he ⟶ karCx e' he') :
    karMap he he' (ofKar he he' g) (ofKar_kar he he' g) = g := by
  ext; rfl

/-- A homotopy of Kar chain maps in `V` gives a homotopy in `Karoubi V`. -/
def karHomotopy' {f g : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (hg : e ≫ g ≫ e' = g) (H : Homotopy f g) :
    Homotopy (karMap he he' f hf) (karMap he he' g hg) where
  hom i j := ⟨e.f i ≫ H.hom i j ≫ e'.f j, by simp [he, he']⟩
  zero i j h := by ext; simp only [H.zero i j h, zero_comp, comp_zero, zero_def]
  comm i := by
    have h := H.comm i
    rw [dNext_eq _ (down_rel_pred i), prevD_eq _ (down_rel_succ i)] at h ⊢
    ext
    have h' := congrArg (fun x ↦ e.f i ≫ x ≫ e'.f i) h
    simp only [comp_add, add_comp, assoc, kar_f hf, kar_f hg] at h'
    simp only [karMap_f_f, add_def, Karoubi.comp_f, assoc]
    rw [h', ← Hom.comm_assoc e, idem_f_assoc he, ← Hom.comm e', idem_f_assoc he']

/-- A homotopy in `Karoubi V` gives a homotopy of the underlying chain maps in `V`. -/
def homotopyOfKar {f g : X ⟶ Y} (hf : e ≫ f ≫ e' = f) (hg : e ≫ g ≫ e' = g)
    (H : Homotopy (karMap he he' f hf) (karMap he he' g hg)) : Homotopy f g where
  hom i j := (H.hom i j).f
  zero i j h := by rw [H.zero i j h]; rfl
  comm i := by
    have h := congrArg Karoubi.Hom.f (H.comm i)
    rw [dNext_eq _ (down_rel_pred i), prevD_eq _ (down_rel_succ i)] at h ⊢
    simp only [karMap_f_f, add_def, Karoubi.comp_f, assoc] at h
    have h₁ : e.f (i - 1) ≫ (H.hom (i - 1) i).f = (H.hom (i - 1) i).f :=
      Karoubi.p_comp (H.hom (i - 1) i)
    have h₂ : (H.hom i (i + 1)).f ≫ e'.f (i + 1) = (H.hom i (i + 1)).f :=
      Karoubi.comp_p (H.hom i (i + 1))
    rw [h, Hom.comm_assoc, h₁, reassoc_of% h₂]

/-- **Kar equivalences are homotopy equivalences in `Karoubi V`.** -/
theorem isKarEquiv_iff {f : X ⟶ Y} (hf : e ≫ f ≫ e' = f) :
    IsKarEquiv e e' f ↔ ∃ E : HomotopyEquiv (karCx e he) (karCx e' he'), E.hom = karMap he he' f hf := by
  constructor
  · rintro ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩
    refine ⟨⟨karMap he he' f hf, karMap he' he g hg,
      homotopyCongr (karHomotopy' he he (kar_comp he he hf hg) (by simp only [he]) H₂)
        (karMap_comp he he' he _ _ _ _).symm (karMap_id he),
      homotopyCongr (karHomotopy' he' he' (kar_comp he' he' hg hf) (by simp only [he']) H₁)
        (karMap_comp he' he he' _ _ _ _).symm (karMap_id he')⟩, rfl⟩
  · rintro ⟨E, hE⟩
    have hinv := karMap_ofKar he' he E.inv
    refine ⟨ofKar he' he E.inv, ofKar_kar he' he E.inv, ⟨homotopyOfKar he' he'
      (kar_comp he' he' (ofKar_kar he' he E.inv) hf) (by simp only [he']) (homotopyCongr
        E.homotopyInvHomId ?_ (karMap_id he').symm)⟩, ⟨homotopyOfKar he he
      (kar_comp he he hf (ofKar_kar he' he E.inv)) (by simp only [he]) (homotopyCongr
        E.homotopyHomInvId ?_ (karMap_id he).symm)⟩⟩
    · rw [hE]
      conv_lhs => rw [← hinv]
      exact karMap_comp he' he he' _ _ _ _
    · rw [hE]
      conv_lhs => rw [← hinv]
      exact karMap_comp he he' he _ _ _ _

end Kar

/-! ### Degreewise split sequences of Kar complexes and R2 in `Kar V` -/

section KarSplit

variable {K M Q K' M' Q' : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q}
  {eK' : K' ⟶ K'} {eM' : M' ⟶ M'} {eQ' : Q' ⟶ Q'}

variable (eK eM eQ) in
/-- A degreewise split short exact sequence `0 ⟶ (K, e_K) ⟶ (M, e_M) ⟶ (Q, e_Q) ⟶ 0` of Kar
complexes: Kar chain maps `i`, `q` with a degreewise Kar retraction `t` of `i` and Kar section
`s` of `q`, `ti + qs = e_M`. -/
structure KarSplit (i : K ⟶ M) (q : M ⟶ Q) where
  t : ∀ n, M.X n ⟶ K.X n
  s : ∀ n, Q.X n ⟶ M.X n
  t_kar : ∀ n, eM.f n ≫ t n ≫ eK.f n = t n
  s_kar : ∀ n, eQ.f n ≫ s n ≫ eM.f n = s n
  it : ∀ n, i.f n ≫ t n = eK.f n
  sq : ∀ n, s n ≫ q.f n = eQ.f n
  total : ∀ n, t n ≫ i.f n + q.f n ≫ s n = eM.f n

variable {i : K ⟶ M} {q : M ⟶ Q} {i' : K' ⟶ M'} {q' : M' ⟶ Q'}

open Idempotents in
/-- A Kar degreewise split sequence is a degreewise split sequence in `Karoubi V`. -/
def KarSplit.toKaroubi (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q) :
    DegreewiseSplit (karMap heK heM i hi) (karMap heM heQ q hq) where
  t n := ⟨S.t n, S.t_kar n⟩
  s n := ⟨S.s n, S.s_kar n⟩
  it n := by ext; exact S.it n
  sq n := by ext; exact S.sq n
  total n := by ext; exact S.total n

variable [HasFiniteBiproducts V]

/-- **R2, middle, in `Kar V`**: for a strictly commuting ladder of Kar degreewise split
sequences whose outer maps are Kar equivalences, the middle map is a Kar equivalence. -/
theorem isKarEquiv_middle (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM) (heQ : eQ ≫ eQ = eQ)
    (heK' : eK' ≫ eK' = eK') (heM' : eM' ≫ eM' = eM') (heQ' : eQ' ≫ eQ' = eQ')
    (hi : eK ≫ i ≫ eM = i) (hq : eM ≫ q ≫ eQ = q) (hi' : eK' ≫ i' ≫ eM' = i')
    (hq' : eM' ≫ q' ≫ eQ' = q') (S : KarSplit eK eM eQ i q) (S' : KarSplit eK' eM' eQ' i' q')
    {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'} (hl : eK ≫ l ≫ eK' = l) (hm : eM ≫ m ≫ eM' = m)
    (hr : eQ ≫ r ≫ eQ' = r) (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q')
    (el : IsKarEquiv eK eK' l) (er : IsKarEquiv eQ eQ' r) : IsKarEquiv eM eM' m := by
  have : HasBinaryBiproducts (Idempotents.Karoubi V) := hasBinaryBiproducts_of_finite_biproducts _
  obtain ⟨El, hEl⟩ := (isKarEquiv_iff heK heK' hl).1 el
  obtain ⟨Er, hEr⟩ := (isKarEquiv_iff heQ heQ' hr).1 er
  refine (isKarEquiv_iff heM heM' hm).2 ⟨homotopyEquivMiddle (S.toKaroubi heK heM heQ hi hq)
    (S'.toKaroubi heK' heM' heQ' hi' hq') El Er (karMap heM heM' m hm) ?_ ?_, rfl⟩
  · rw [hEl, karMap_comp, karMap_comp]
    exact karMap_congr _ _ _ _ h₁
  · rw [hEr, karMap_comp, karMap_comp]
    exact karMap_congr _ _ _ _ h₂

end KarSplit

/-! ### Duals -/

section Dual

variable (J : StrictInvolution V) (N : ℤ)

variable {K M Q : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q} {i : K ⟶ M}
  {q : M ⟶ Q}

/-- The `N`-dual of a Kar degreewise split sequence. -/
def KarSplit.dual (S : KarSplit eK eM eQ i q) :
    KarSplit (dualHom J N eQ) (dualHom J N eM) (dualHom J N eK) (dualHom J N q)
      (dualHom J N i) where
  t n := J.star (S.s (N - n))
  s n := J.star (S.t (N - n))
  t_kar n := by simp only [dualHom_f, ← J.star_comp, assoc, S.s_kar]
  s_kar n := by simp only [dualHom_f, ← J.star_comp, assoc, S.t_kar]
  it n := by simp only [dualHom_f, ← J.star_comp, S.sq]
  sq n := by simp only [dualHom_f, ← J.star_comp, S.it]
  total n := by
    simp only [dualHom_f, ← J.star_comp, ← J.star_add]
    rw [add_comm, S.total]

variable {J N}

lemma dualHom_idem {X : ChainComplex V ℤ} {e : X ⟶ X} (he : e ≫ e = e) :
    dualHom J N e ≫ dualHom J N e = dualHom J N e := by
  rw [← dualHom_comp, he]

lemma dualHom_kar {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (hf : e ≫ f ≫ e' = f) : dualHom J N e' ≫ dualHom J N f ≫ dualHom J N e = dualHom J N f := by
  rw [← dualHom_comp, ← dualHom_comp, assoc, hf]

/-- The dual of a Kar equivalence is a Kar equivalence. -/
lemma IsKarEquiv.dualHom {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (h : IsKarEquiv e e' f) :
    IsKarEquiv (HSFormal.Compression.dualHom J N e') (HSFormal.Compression.dualHom J N e)
      (HSFormal.Compression.dualHom J N f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨HSFormal.Compression.dualHom J N g, dualHom_kar hg,
    ⟨homotopyCongr (dualHomotopy J N H₂) (dualHom_comp _ _ _ _) rfl⟩,
    ⟨homotopyCongr (dualHomotopy J N H₁) (dualHom_comp _ _ _ _) rfl⟩⟩

/-- The bidual isomorphism is a Kar equivalence `(C^{**}, e^{**}) ⟶ (C, e)`. -/
lemma isKarEquiv_bidual {X : ChainComplex V ℤ} {e : X ⟶ X} (he : e ≫ e = e) :
    IsKarEquiv (HSFormal.Compression.dualHom J N (HSFormal.Compression.dualHom J N e)) e
      (bidual J N X).hom := by
  refine ⟨e ≫ (bidual J N X).inv, ?_, ⟨Homotopy.ofEq ?_⟩, ⟨Homotopy.ofEq ?_⟩⟩
  · rw [← cancel_mono (bidual J N X).hom]
    simp only [assoc, dualHom_dualHom_comp_bidual_hom, Iso.inv_hom_id_assoc, he, Iso.inv_hom_id,
        comp_id]
  · simp only [assoc, Iso.inv_hom_id, comp_id]
  · rw [← assoc, ← dualHom_dualHom_comp_bidual_hom, assoc, Iso.hom_inv_id, comp_id]

/-- The transpose of a Kar equivalence `φ : (C^{N-*}, e^*) ⟶ (D, e')` is a Kar equivalence
`Tφ : (D^{N-*}, e'^*) ⟶ (C, e)`. -/
lemma IsKarEquiv.transposeHom {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y}
    {f : dualComplex J N X ⟶ Y} (he : e ≫ e = e) (he' : e' ≫ e' = e')
    (h : IsKarEquiv (HSFormal.Compression.dualHom J N e) e' f) :
    IsKarEquiv (HSFormal.Compression.dualHom J N e') e (HSFormal.LTheory.transposeHom J N f) :=
  h.dualHom.comp (isKarEquiv_bidual he) (dualHom_idem he') (dualHom_idem (dualHom_idem he)) he

end Dual


end

end HSFormal.LTheory

end

end _Consolidated_002
