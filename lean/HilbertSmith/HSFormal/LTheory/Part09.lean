/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part02
public import HSFormal.Core.Part04
public import HSFormal.LTheory.Part02
public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part04
public import HSFormal.LTheory.Part05
public import HSFormal.LTheory.Part06
public import HSFormal.LTheory.Part07

/-!
# `HSFormal.LTheory.Part09`

Consolidated from 11 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Localization
section _Consolidated_001

@[expose] public section

/-!
# Localization sequences, Mayer–Vietoris and boundary cuts (L-theory module M7, general part)

Consequences of the hypotheses H1, H2, H4 of `LowerLTheory` over arbitrary `InvCat`s
(manuscript §4, l.181–240); the support categories are instantiated in
`LTheory.LocalizationSupport`.

* Degrees (design I7): `castDeg`, `bdryOf` (the boundary from a degree `m = n + 1`), and
  `iterDown`, composites `L (C n) (n + d) → ⋯ → L (C 0) d` defined by recursion on `n : ℕ`, with
  `iterDown_natural`.
* `isLES`, `isLES_iso`: the localization sequence (H1), also with `F.sub` replaced by an
  isomorphic `InvCat`.
* `IsUnitaryEquiv` (equivalence up to unitary natural isomorphisms) and the induced `equivOf` on
  `L`, natural by `equivOf_symm_natural`; criteria `FiltrationHom.isUnitaryEquiv_quot`,
  `isUnitaryEquiv_comp_proj`.
* Restrictions to full subcategories (`InvCat.subMap`, `InvCat.subRestrict`,
  `KaroubiFiltration.restrictMap`, `restrictTo`, `restrictEndo`) with excision criteria
  `isUnitaryEquiv_restrictMap`, `isUnitaryEquiv_restrictTo`, `isUnitaryEquiv_subMap_proj`.  All
  identifications between objects of different subcategories are proved here, for abstract
  object properties (for concrete support conditions the kernel unfolds them expensively).
* Mayer–Vietoris through Barratt–Whitehead: `isLES_mayerVietoris`, and for restrictions
  `isLES_mayerVietoris_restrict` (`U ⊂ V`, `U' ⊂ V'`) and `isLES_mayerVietoris_restrictTo`
  (`U ⊂ V`, `U' ⊂ A`); boundaries commute with endomorphisms preserving the data, including the
  excision (`mvBdryOf_restrict_comm`) and with maps of ladders (`mvBdry_natural`).
* Lemma 4.1 (`bdry_symm_cls`, `bdry_symm_proj_cls`, `mvBdryOf_cls`): `∂` of a closed complex
  which modulo `U'` is isometric to the image of a pair with boundary in `U` is `bsign` times the
  class of that boundary (H2 with `SymPair.toQuot_map`).
* `projSepOf` (separated projections) and `cutOf`, `∂ ∘ e⁻¹ ∘ q`, natural by `cutOf_natural`
  (the squares of (11.2)).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HSFormal.MVNilpotence

noncomputable section

variable {A B C : InvCat}

/-- `Φ` is an equivalence up to unitary natural isomorphisms. -/
def IsUnitaryEquiv (Φ : A ⟶ B) : Prop :=
  ∃ Ψ : B ⟶ A, Nonempty (InvCat.UnitaryIso (Φ ≫ Ψ) (𝟙 A)) ∧
    Nonempty (InvCat.UnitaryIso (Ψ ≫ Φ) (𝟙 B))

theorem IsUnitaryEquiv.of_iso (u : A ≅ B) : IsUnitaryEquiv u.hom :=
  ⟨u.inv, ⟨u.hom_inv_id ▸ InvCat.UnitaryIso.refl _⟩, ⟨u.inv_hom_id ▸ InvCat.UnitaryIso.refl _⟩⟩

/-! ### Naturality of the Mayer–Vietoris boundary -/

section MVNatural

variable {A₁ C₁ C₁' B₁' A₂ C₂ C₂' B₂' : ℤ → Type*} [∀ n, AddCommGroup (A₁ n)]
  [∀ n, AddCommGroup (C₁ n)] [∀ n, AddCommGroup (C₁' n)] [∀ n, AddCommGroup (B₁' n)]
  [∀ n, AddCommGroup (A₂ n)] [∀ n, AddCommGroup (C₂ n)] [∀ n, AddCommGroup (C₂' n)]
  [∀ n, AddCommGroup (B₂' n)]
  {δ₁ : ∀ n, C₁ (n + 1) →+ A₁ n} {j₁ : ∀ n, B₁' n →+ C₁' n} {h₁ : ∀ n, C₁ n ≃+ C₁' n}
  {δ₂ : ∀ n, C₂ (n + 1) →+ A₂ n} {j₂ : ∀ n, B₂' n →+ C₂' n} {h₂ : ∀ n, C₂ n ≃+ C₂' n}

/-- The Mayer–Vietoris boundary `δ ∘ h⁻¹ ∘ j` is natural for maps of the three pieces. -/
theorem mvBdry_natural {n : ℤ} (a : A₁ n →+ A₂ n) (c : C₁ (n + 1) →+ C₂ (n + 1))
    (c' : C₁' (n + 1) →+ C₂' (n + 1)) (b : B₁' (n + 1) →+ B₂' (n + 1))
    (hδ : a.comp (δ₁ n) = (δ₂ n).comp c)
    (hh : (h₂ (n + 1)).toAddMonoidHom.comp c = c'.comp (h₁ (n + 1)).toAddMonoidHom)
    (hj : (j₂ (n + 1)).comp b = c'.comp (j₁ (n + 1))) :
    a.comp (mvBdry δ₁ j₁ h₁ n) = (mvBdry δ₂ j₂ h₂ n).comp b := by
  ext x
  simp only [AddMonoidHom.comp_apply, mvBdry_apply]
  have e₂ : (h₂ (n + 1)).symm (c' (j₁ (n + 1) x)) = c ((h₁ (n + 1)).symm (j₁ (n + 1) x)) := by
    rw [AddEquiv.symm_apply_eq]
    simpa using (DFunLike.congr_fun hh ((h₁ (n + 1)).symm (j₁ (n + 1) x))).symm
  rw [show j₂ (n + 1) (b x) = c' (j₁ (n + 1) x) from DFunLike.congr_fun hj x, e₂]
  exact DFunLike.congr_fun hδ _

end MVNatural

namespace LowerLTheory

variable (𝕃 : LowerLTheory)

/-! ### Degree transport (design I7) -/

section Degree

/-- Transport of `L A` along an equality of degrees. -/
def castDeg (A : InvCat) {m n : ℤ} (h : m = n) : 𝕃.L A m ≃+ 𝕃.L A n :=
  h ▸ AddEquiv.refl _

@[simp]
theorem castDeg_rfl (A : InvCat) (n : ℤ) : 𝕃.castDeg A (rfl : n = n) = AddEquiv.refl _ := rfl

@[simp]
theorem castDeg_symm (A : InvCat) {m n : ℤ} (h : m = n) :
    (𝕃.castDeg A h).symm = 𝕃.castDeg A h.symm := by
  subst h
  rfl

@[simp]
theorem castDeg_trans (A : InvCat) {l m n : ℤ} (h : l = m) (h' : m = n) (x : 𝕃.L A l) :
    𝕃.castDeg A h' (𝕃.castDeg A h x) = 𝕃.castDeg A (h.trans h') x := by
  subst h h'
  rfl

theorem map_castDeg (Φ : A ⟶ B) {m n : ℤ} (h : m = n) (x : 𝕃.L A m) :
    𝕃.map Φ n (𝕃.castDeg A h x) = 𝕃.castDeg B h (𝕃.map Φ m x) := by
  subst h
  rfl

theorem natDeg_succ (k : ℕ) (d : ℤ) : ((k + 1 : ℕ) : ℤ) + d = (k : ℤ) + d + 1 := by
  push_cast
  ring

/-- The localization boundary from a degree `m = n + 1` (H1). -/
def bdryOf (F : KaroubiFiltration A) {m n : ℤ} (h : m = n + 1) : 𝕃.L F.quot m →+ 𝕃.L F.sub n :=
  (𝕃.bdry F n).comp (𝕃.castDeg F.quot h).toAddMonoidHom

@[simp]
theorem bdryOf_rfl (F : KaroubiFiltration A) (n : ℤ) :
    𝕃.bdryOf F (rfl : n + 1 = n + 1) = 𝕃.bdry F n :=
  rfl

theorem bdryOf_natural {F : KaroubiFiltration A} {F' : KaroubiFiltration B} (Φ : FiltrationHom F F')
    {m n : ℤ} (h : m = n + 1) :
    (𝕃.bdryOf F' h).comp (𝕃.map Φ.quot m) = (𝕃.map Φ.sub n).comp (𝕃.bdryOf F h) := by
  subst h
  exact 𝕃.bdry_natural Φ n

/-- The composite `L (C n) (n + d) → ⋯ → L (C 0) d` of degree-lowering maps
`f k : L (C (k + 1)) (k + d + 1) → L (C k) (k + d)`, by recursion on `n : ℕ` (e.g. `Δ_T` of
(11.1) with `d = 4`). -/
def iterDown (C : ℕ → InvCat) (d : ℤ)
    (f : ∀ k : ℕ, 𝕃.L (C (k + 1)) ((k : ℤ) + d + 1) →+ 𝕃.L (C k) ((k : ℤ) + d)) :
    ∀ n : ℕ, 𝕃.L (C n) ((n : ℤ) + d) →+ 𝕃.L (C 0) d
  | 0 => (𝕃.castDeg (C 0) (by simp)).toAddMonoidHom
  | n + 1 => (iterDown C d f n).comp ((f n).comp (𝕃.castDeg _ (natDeg_succ n d)).toAddMonoidHom)

/-- Naturality of iterated boundaries (the squares of (11.2)). -/
theorem iterDown_natural {C C' : ℕ → InvCat} (Φ : ∀ k, C k ⟶ C' k) (d : ℤ)
    {f : ∀ k : ℕ, 𝕃.L (C (k + 1)) ((k : ℤ) + d + 1) →+ 𝕃.L (C k) ((k : ℤ) + d)}
    {f' : ∀ k : ℕ, 𝕃.L (C' (k + 1)) ((k : ℤ) + d + 1) →+ 𝕃.L (C' k) ((k : ℤ) + d)}
    (hf : ∀ k, (𝕃.map (Φ k) _).comp (f k) = (f' k).comp (𝕃.map (Φ (k + 1)) _)) (n : ℕ) :
    (𝕃.map (Φ 0) d).comp (𝕃.iterDown C d f n) = (𝕃.iterDown C' d f' n).comp (𝕃.map (Φ n) _) := by
  induction n with
  | zero => ext x; exact 𝕃.map_castDeg _ _ x
  | succ n ih =>
    ext x
    simp only [iterDown, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
    rw [← AddMonoidHom.comp_apply (𝕃.map (Φ 0) d), ih, AddMonoidHom.comp_apply,
      ← AddMonoidHom.comp_apply (𝕃.map (Φ n) _), hf, AddMonoidHom.comp_apply, map_castDeg]

end Degree

/-! ### Localization sequences -/

section LES

/-- **H1** as a long exact sequence. -/
theorem isLES (F : KaroubiFiltration A) :
    IsLES (fun n ↦ 𝕃.map F.incl n) (fun n ↦ 𝕃.map F.proj n) (𝕃.bdry F) :=
  ⟨𝕃.exact_A F, 𝕃.exact_Q F, 𝕃.exact_U F⟩

/-- The endomorphism of `L_n(A)` induced by an endomorphism of `A`. -/
abbrev mapEnd (Φ : A ⟶ A) (n : ℤ) : AddMonoid.End (𝕃.L A n) := 𝕃.map Φ n

/-- A strict isomorphism of `InvCat`s induces an isomorphism of L-groups. -/
@[simps]
def mapIso (u : A ≅ B) (n : ℤ) : 𝕃.L A n ≃+ 𝕃.L B n where
  toFun := 𝕃.map u.hom n
  invFun := 𝕃.map u.inv n
  left_inv x := by rw [← AddMonoidHom.comp_apply, ← 𝕃.map_comp, u.hom_inv_id, 𝕃.map_id]; rfl
  right_inv x := by rw [← AddMonoidHom.comp_apply, ← 𝕃.map_comp, u.inv_hom_id, 𝕃.map_id]; rfl
  map_add' := map_add _

theorem map_comp_apply (Φ : A ⟶ B) (Ψ : B ⟶ C) (n : ℤ) (x : 𝕃.L A n) :
    𝕃.map Ψ n (𝕃.map Φ n x) = 𝕃.map (Φ ≫ Ψ) n x := by
  rw [𝕃.map_comp]
  rfl

theorem map_comp_eq {B' : InvCat} {Φ : A ⟶ B} {Ψ : B ⟶ C} {Φ' : A ⟶ B'} {Ψ' : B' ⟶ C}
    (h : Φ ≫ Ψ = Φ' ≫ Ψ') (n : ℤ) :
    (𝕃.map Ψ n).comp (𝕃.map Φ n) = (𝕃.map Ψ' n).comp (𝕃.map Φ' n) := by
  rw [← 𝕃.map_comp, ← 𝕃.map_comp, h]

/-- The localization sequence of `F` with `F.sub` replaced along an isomorphism `u`. -/
theorem isLES_iso (F : KaroubiFiltration A) {C : InvCat} (u : F.sub ≅ C) (ι : C ⟶ A)
    (h : u.hom ≫ ι = F.incl) :
    IsLES (fun n ↦ 𝕃.map ι n) (fun n ↦ 𝕃.map F.proj n)
      (fun n ↦ (𝕃.map u.hom n).comp (𝕃.bdry F n)) where
  exact_ij n := Function.Exact.of_ladder_addEquiv_of_exact (𝕃.mapIso u n) (AddEquiv.refl _)
    (AddEquiv.refl _) (by ext x; exact (𝕃.map_comp_apply _ _ _ x).trans (by rw [h]; rfl))
    rfl (𝕃.exact_A F n)
  exact_jδ n := Function.Exact.of_ladder_addEquiv_of_exact (AddEquiv.refl _) (AddEquiv.refl _)
    (𝕃.mapIso u n) rfl rfl (𝕃.exact_Q F n)
  exact_δi n := Function.Exact.of_ladder_addEquiv_of_exact (AddEquiv.refl _) (𝕃.mapIso u n)
    (AddEquiv.refl _) rfl
    (by ext x; exact (𝕃.map_comp_apply _ _ _ x).trans (by rw [h]; rfl)) (𝕃.exact_U F n)

end LES

/-! ### Unitary equivalences -/

section Equiv

theorem map_bijective {Φ : A ⟶ B} (hΦ : IsUnitaryEquiv Φ) (n : ℤ) :
    Function.Bijective (𝕃.map Φ n) := by
  obtain ⟨Ψ, ⟨h₁⟩, ⟨h₂⟩⟩ := hΦ
  exact (𝕃.mapAddEquiv Φ Ψ h₁ h₂ n).bijective

/-- The isomorphism of L-groups induced by a unitary equivalence. -/
def equivOf {Φ : A ⟶ B} (hΦ : IsUnitaryEquiv Φ) (n : ℤ) : 𝕃.L A n ≃+ 𝕃.L B n :=
  AddEquiv.ofBijective (𝕃.map Φ n) (𝕃.map_bijective hΦ n)

@[simp]
theorem equivOf_apply {Φ : A ⟶ B} (hΦ : IsUnitaryEquiv Φ) (n : ℤ) (x : 𝕃.L A n) :
    𝕃.equivOf hΦ n x = 𝕃.map Φ n x :=
  rfl

theorem equivOf_symm_map {Φ : A ⟶ B} (hΦ : IsUnitaryEquiv Φ) (n : ℤ) (x : 𝕃.L A n) :
    (𝕃.equivOf hΦ n).symm (𝕃.map Φ n x) = x :=
  (𝕃.equivOf hΦ n).symm_apply_apply x

/-- Inverses of induced isomorphisms are natural. -/
theorem equivOf_symm_natural {A₂ B₂ : InvCat} {Φ : A ⟶ B} {Φ₂ : A₂ ⟶ B₂} (hΦ : IsUnitaryEquiv Φ)
    (hΦ₂ : IsUnitaryEquiv Φ₂) (a : A ⟶ A₂) (b : B ⟶ B₂) (h : Φ ≫ b = a ≫ Φ₂) (n : ℤ)
    (y : 𝕃.L B n) :
    (𝕃.equivOf hΦ₂ n).symm (𝕃.map b n y) = 𝕃.map a n ((𝕃.equivOf hΦ n).symm y) := by
  rw [AddEquiv.symm_apply_eq, equivOf_apply, map_comp_apply, ← h, ← map_comp_apply,
    ← equivOf_apply 𝕃 hΦ, AddEquiv.apply_symm_apply]

end Equiv

end LowerLTheory

/-! ### Criteria for unitary equivalences of quotients -/

section Criteria

variable {F : KaroubiFiltration A} {F' : KaroubiFiltration B}

/-- A map of filtrations induces a unitary equivalence of quotients if it is full, reflects the
ideals, and every object of `B` is unitarily isomorphic modulo `U'` to an image. -/
theorem FiltrationHom.isUnitaryEquiv_quot (Φ : FiltrationHom F F') [Φ.toHom.F.Full]
    (hrefl : ∀ {X Y : A} (f : X ⟶ Y), FactorsThrough F'.U (Φ.toHom.F.map f) → FactorsThrough F.U f)
    (hess : ∀ Y : B, ∃ (X : A) (u : Φ.toHom.F.obj X ⟶ Y) (v : Y ⟶ Φ.toHom.F.obj X),
      B.inv.star u = v ∧ FactorsThrough F'.U (u ≫ v - 𝟙 _) ∧
        FactorsThrough F'.U (v ≫ u - 𝟙 _)) :
    IsUnitaryEquiv Φ.quot := by
  have : Φ.quot.F.Full := ⟨fun {X Y} g ↦ by
    obtain ⟨g, rfl⟩ := (Quotient.functor (factorRel F'.U)).map_surjective g
    exact ⟨(Quotient.functor _).map (Φ.toHom.F.preimage g), by
      change (Quotient.functor _).map (Φ.toHom.F.map _) = _
      rw [Functor.map_preimage]⟩⟩
  have : Φ.quot.F.Faithful := ⟨fun {X Y} f g hfg ↦ by
    obtain ⟨f, rfl⟩ := (Quotient.functor (factorRel F.U)).map_surjective f
    obtain ⟨g, rfl⟩ := (Quotient.functor (factorRel F.U)).map_surjective g
    change (Quotient.functor _).map (Φ.toHom.F.map f) =
      (Quotient.functor _).map (Φ.toHom.F.map g) at hfg
    rw [quot_map_eq_iff, ← Functor.map_sub] at hfg
    exact (quot_map_eq_iff _ _).mpr (hrefl _ hfg)⟩
  refine UnitaryInverse.invCat_equiv (A := F.quot) (B := F'.quot) (Φ := Φ.quot) fun Y ↦ ?_
  obtain ⟨X, u, v, huv, h₁, h₂⟩ := hess Y.as
  refine ⟨⟨X⟩, ⟨(Quotient.functor _).map u, (Quotient.functor _).map v, ?_, ?_⟩, ?_⟩
  · erw [← Functor.map_comp]
    exact ((quot_map_eq_iff _ (𝟙 _)).mpr h₁).trans ((Quotient.functor _).map_id _)
  · erw [← Functor.map_comp]
    exact (quot_map_eq_iff _ _).mpr h₂
  · change (Quotient.functor _).map (B.inv.star u) = _
    rw [huv]

/-- `ι ≫ F'.proj : V → B/U'` is a unitary equivalence if `ι` is full, `I_{U'}` meets `V` only in
`0`, and every object of `B` is unitarily isomorphic modulo `U'` to an image. -/
theorem isUnitaryEquiv_comp_proj {V : InvCat} (ι : V ⟶ B) [ι.F.Full]
    (hrefl : ∀ {X Y : V} (f : X ⟶ Y), FactorsThrough F'.U (ι.F.map f) → f = 0)
    (hess : ∀ Y : B, ∃ (X : V) (u : ι.F.obj X ⟶ Y) (v : Y ⟶ ι.F.obj X),
      B.inv.star u = v ∧ FactorsThrough F'.U (u ≫ v - 𝟙 _) ∧
        FactorsThrough F'.U (v ≫ u - 𝟙 _)) :
    IsUnitaryEquiv (ι ≫ F'.proj) := by
  have : (ι ≫ F'.proj).F.Full := ⟨fun {X Y} g ↦ by
    obtain ⟨g, rfl⟩ := (Quotient.functor (factorRel F'.U)).map_surjective g
    exact ⟨ι.F.preimage g, by
      change (Quotient.functor _).map (ι.F.map _) = _
      rw [Functor.map_preimage]⟩⟩
  have : (ι ≫ F'.proj).F.Faithful := ⟨fun {X Y} f g hfg ↦ by
    change (Quotient.functor _).map (ι.F.map f) = (Quotient.functor _).map (ι.F.map g) at hfg
    rw [quot_map_eq_iff, ← Functor.map_sub] at hfg
    exact sub_eq_zero.mp (hrefl _ hfg)⟩
  refine UnitaryInverse.invCat_equiv (A := V) (B := F'.quot) (Φ := ι ≫ F'.proj) fun Y ↦ ?_
  obtain ⟨X, u, v, huv, h₁, h₂⟩ := hess Y.as
  refine ⟨X, ⟨(Quotient.functor _).map u, (Quotient.functor _).map v, ?_, ?_⟩, ?_⟩
  · erw [← Functor.map_comp]
    exact ((quot_map_eq_iff _ (𝟙 _)).mpr h₁).trans ((Quotient.functor _).map_id _)
  · erw [← Functor.map_comp]
    exact (quot_map_eq_iff _ _).mpr h₂
  · change (Quotient.functor _).map (B.inv.star u) = _
    rw [huv]

end Criteria

/-! ### Restrictions to subcategories

Everything comparing objects of different full subcategories is proved here for abstract object
properties; instantiating it with support categories avoids costly definitional unfolding of
the concrete support conditions. -/

namespace InvCat

variable (A)

/-- The inclusion `A.sub V → A.sub V'` for `V ≤ V'`. -/
def subMap {V V' : ObjectProperty A} [IsAdditiveSub V] [IsAdditiveSub V'] (h : ∀ X, V X → V' X) :
    A.sub V ⟶ A.sub V' where
  F := ObjectProperty.ιOfLE h
  additive := ⟨ObjectProperty.hom_ext _ rfl⟩
  map_star _ := rfl

instance {V V' : ObjectProperty A} [IsAdditiveSub V] [IsAdditiveSub V'] (h : ∀ X, V X → V' X) :
    (A.subMap h).F.Full :=
  inferInstanceAs (ObjectProperty.ιOfLE h).Full

/-- The restriction to `A.sub V` of an endomorphism `T` preserving `V`. -/
def subRestrict (T : A ⟶ A) {V : ObjectProperty A} [IsAdditiveSub V]
    (hT : ∀ X, V X → V (T.F.obj X)) : A.sub V ⟶ A.sub V where
  F := V.lift (V.ι ⋙ T.F) fun X ↦ hT _ X.2
  additive := ⟨ObjectProperty.hom_ext _ T.F.map_add⟩
  map_star f := ObjectProperty.hom_ext _ (T.map_star f.hom)

variable {A}

theorem subRestrict_comp_subMap (T : A ⟶ A) {V V' : ObjectProperty A} [IsAdditiveSub V]
    [IsAdditiveSub V'] (hT : ∀ X, V X → V (T.F.obj X)) (hT' : ∀ X, V' X → V' (T.F.obj X))
    (h : ∀ X, V X → V' X) : A.subRestrict T hT ≫ A.subMap h = A.subMap h ≫ A.subRestrict T hT' :=
  rfl

/-- `A.sub V ≅ A` if every object lies in `V`. -/
def subTopIso (V : ObjectProperty A) [IsAdditiveSub V] (hV : ∀ X, V X) : A.sub V ≅ A where
  hom := A.subIncl V
  inv :=
    { F := V.lift (𝟭 A) hV
      additive := ⟨ObjectProperty.hom_ext _ rfl⟩
      map_star _ := rfl }
  hom_inv_id := rfl
  inv_hom_id := rfl

theorem subTopIso_hom_comp (T : A ⟶ A) (V : ObjectProperty A) [IsAdditiveSub V] (hV : ∀ X, V X) :
    A.subRestrict T (fun X _ ↦ hV (T.F.obj X)) ≫ (subTopIso V hV).hom = (subTopIso V hV).hom ≫ T :=
  rfl

end InvCat

theorem factorsThrough_sub_of_eq {U : ObjectProperty A} [IsAdditiveSub U] {X Y : A}
    {f g : X ⟶ Y} (h : f = g) : FactorsThrough U (f - g) := by
  rw [h, sub_self]
  exact FactorsThrough.zero

namespace KaroubiFiltration

variable (F F' : KaroubiFiltration A) {V V' : ObjectProperty A} [IsAdditiveSub V]
  [V.IsStableUnderRetracts] [IsAdditiveSub V'] [V'.IsStableUnderRetracts]

theorem factorsThrough_restrict_iff (hFV : ∀ X, F.U X → V X) {X Y : A.sub V} (f : X ⟶ Y) :
    FactorsThrough (F.restrict V).U f ↔ FactorsThrough F.U f.hom := by
  constructor
  · rintro ⟨W, hW, u, v, rfl⟩
    exact ⟨W.obj, hW, u.hom, v.hom, rfl⟩
  · rintro ⟨W, hW, u, v, h⟩
    exact ⟨⟨W, hFV _ hW⟩, hW, ObjectProperty.homMk u, ObjectProperty.homMk v,
      ObjectProperty.hom_ext _ h⟩

/-- The map of restricted filtrations `(U ∩ V ⊂ V) → (U' ∩ V' ⊂ V')` for `U ≤ U'`, `V ≤ V'`. -/
def restrictMap (hU : ∀ X, F.U X → F'.U X) (hV : ∀ X, V X → V' X) :
    FiltrationHom (F.restrict V) (F'.restrict V') :=
  ⟨A.subMap hV, fun _ h ↦ hU _ h⟩

/-- The map of filtrations `(U ∩ V ⊂ V) → (U' ⊂ A)` for `U ≤ U'`. -/
def restrictTo (hU : ∀ X, F.U X → F'.U X) : FiltrationHom (F.restrict V) F' :=
  ⟨A.subIncl V, fun _ h ↦ hU _ h⟩

instance : (A.subIncl V).F.Full := inferInstanceAs V.ι.Full

/-- The restriction of an endomorphism preserving `U` and `V`, as a map of filtrations. -/
def restrictEndo (T : A ⟶ A) (hTU : ∀ X, F.U X → F.U (T.F.obj X))
    (hTV : ∀ X, V X → V (T.F.obj X)) : FiltrationHom (F.restrict V) (F.restrict V) :=
  ⟨A.subRestrict T hTV, fun _ h ↦ hTU _ h⟩

variable {F F'}

theorem restrictSubIso_hom_comp (hFV : ∀ X, F.U X → V X) :
    (F.restrictSubIso V hFV).hom ≫ A.subMap hFV = (F.restrict V).incl :=
  rfl

theorem restrictTo_sub_comp (hU : ∀ X, F.U X → F'.U X) (hFV : ∀ X, F.U X → V X) :
    (F.restrictTo F' (V := V) hU).sub ≫ (Iso.refl F'.sub).hom =
      (F.restrictSubIso V hFV).hom ≫ A.subMap hU :=
  rfl

theorem restrictMap_sub_comp (hU : ∀ X, F.U X → F'.U X) (hV : ∀ X, V X → V' X)
    (hFV : ∀ X, F.U X → V X) (hF'V' : ∀ X, F'.U X → V' X) :
    (F.restrictMap F' hU hV).sub ≫ (F'.restrictSubIso V' hF'V').hom =
      (F.restrictSubIso V hFV).hom ≫ A.subMap hU :=
  rfl

theorem restrictEndo_sub_comp (T : A ⟶ A) (hTU : ∀ X, F.U X → F.U (T.F.obj X))
    (hTV : ∀ X, V X → V (T.F.obj X)) (hFV : ∀ X, F.U X → V X) :
    (F.restrictEndo T hTU hTV).sub ≫ (F.restrictSubIso V hFV).hom =
      (F.restrictSubIso V hFV).hom ≫ A.subRestrict T hTU :=
  rfl

theorem restrictEndo_comp_restrictMap (T : A ⟶ A) (hU : ∀ X, F.U X → F'.U X)
    (hV : ∀ X, V X → V' X) (hTU : ∀ X, F.U X → F.U (T.F.obj X))
    (hTV : ∀ X, V X → V (T.F.obj X)) (hTU' : ∀ X, F'.U X → F'.U (T.F.obj X))
    (hTV' : ∀ X, V' X → V' (T.F.obj X)) :
    (F.restrictEndo T hTU hTV).comp (F.restrictMap F' hU hV) =
      (F.restrictMap F' hU hV).comp (F'.restrictEndo T hTU' hTV') :=
  rfl

/-- Boundary lifts to `U ∩ V` and to `U' ∩ V'` agree in `U'`. -/
theorem bdLift_map_restrictSubIso (hU : ∀ X, F.U X → F'.U X) (hFV : ∀ X, F.U X → V X)
    (hF'V : ∀ X, F'.U X → V X) {N : ℤ} (X : SymPair (A.sub V).inv N)
    (hY : ∀ r, (F.restrict V).U (X.bd.C.X r)) :
    ((X.bdLift (F.restrict V) hY).map (F.restrictSubIso V hFV).hom).map (A.subMap hU) =
      (X.bdLift (F'.restrict V) fun r ↦ hU _ (hY r)).map (F'.restrictSubIso V hF'V).hom :=
  rfl

/-- Excision criterion for `restrictMap`: it reflects the ideals on `V`, and every object of `V'`
splits unitarily, modulo `U'`, off an object of `V`. -/
theorem isUnitaryEquiv_restrictMap (hU : ∀ X, F.U X → F'.U X) (hV : ∀ X, V X → V' X)
    (hFV : ∀ X, F.U X → V X) (hF'V' : ∀ X, F'.U X → V' X)
    (hrefl : ∀ {X Y : A} (f : X ⟶ Y), V X → V Y → FactorsThrough F'.U f → FactorsThrough F.U f)
    (hess : ∀ Y : A, V' Y → ∃ (X : A) (_ : V X) (u : X ⟶ Y) (v : Y ⟶ X),
      A.inv.star u = v ∧ u ≫ v = 𝟙 X ∧ FactorsThrough F'.U (v ≫ u - 𝟙 Y)) :
    IsUnitaryEquiv (F.restrictMap F' hU hV).quot := by
  have : (F.restrictMap F' hU hV).toHom.F.Full := inferInstanceAs (A.subMap hV).F.Full
  refine FiltrationHom.isUnitaryEquiv_quot _ (fun {X Y} f hf ↦ ?_) fun Y ↦ ?_
  · rw [factorsThrough_restrict_iff F' hF'V'] at hf
    exact (factorsThrough_restrict_iff F hFV f).mpr (hrefl f.hom X.2 Y.2 hf)
  · obtain ⟨X, hX, u, v, huv, h₁, h₂⟩ := hess Y.obj Y.2
    refine ⟨⟨X, hX⟩, ObjectProperty.homMk u, ObjectProperty.homMk v,
      ObjectProperty.hom_ext _ huv, ?_, (factorsThrough_restrict_iff F' hF'V' _).mpr h₂⟩
    exact factorsThrough_sub_of_eq (ObjectProperty.hom_ext _ h₁)

/-- Excision criterion for `restrictTo`. -/
theorem isUnitaryEquiv_restrictTo (hU : ∀ X, F.U X → F'.U X) (hFV : ∀ X, F.U X → V X)
    (hrefl : ∀ {X Y : A} (f : X ⟶ Y), V X → V Y → FactorsThrough F'.U f → FactorsThrough F.U f)
    (hess : ∀ Y : A, ∃ (X : A) (_ : V X) (u : X ⟶ Y) (v : Y ⟶ X),
      A.inv.star u = v ∧ u ≫ v = 𝟙 X ∧ FactorsThrough F'.U (v ≫ u - 𝟙 Y)) :
    IsUnitaryEquiv (F.restrictTo F' (V := V) hU).quot := by
  have : (F.restrictTo F' (V := V) hU).toHom.F.Full := inferInstanceAs (A.subIncl V).F.Full
  refine FiltrationHom.isUnitaryEquiv_quot _ (fun {X Y} f hf ↦ ?_) fun Y ↦ ?_
  · exact (factorsThrough_restrict_iff F hFV f).mpr (hrefl f.hom X.2 Y.2 hf)
  · obtain ⟨X, hX, u, v, huv, h₁, h₂⟩ := hess Y
    refine ⟨⟨X, hX⟩, u, v, huv, ?_, h₂⟩
    exact factorsThrough_sub_of_eq h₁

omit [V.IsStableUnderRetracts] in
/-- Separation criterion: `V → V' → V'/(U' ∩ V')` is a unitary equivalence if `I_{U'}` meets
`V` only in `0` and every object of `V'` splits unitarily, modulo `U'`, off an object of `V`. -/
theorem isUnitaryEquiv_subMap_proj (hV : ∀ X, V X → V' X) (hF'V' : ∀ X, F'.U X → V' X)
    (hrefl : ∀ {X Y : A} (f : X ⟶ Y), V X → V Y → FactorsThrough F'.U f → f = 0)
    (hess : ∀ Y : A, V' Y → ∃ (X : A) (_ : V X) (u : X ⟶ Y) (v : Y ⟶ X),
      A.inv.star u = v ∧ u ≫ v = 𝟙 X ∧ FactorsThrough F'.U (v ≫ u - 𝟙 Y)) :
    IsUnitaryEquiv (A.subMap hV ≫ (F'.restrict V').proj) := by
  refine isUnitaryEquiv_comp_proj _ (fun {X Y} f hf ↦ ?_) fun Y ↦ ?_
  · rw [factorsThrough_restrict_iff F' hF'V'] at hf
    exact ObjectProperty.hom_ext _ (hrefl f.hom X.2 Y.2 hf)
  · obtain ⟨X, hX, u, v, huv, h₁, h₂⟩ := hess Y.obj Y.2
    refine ⟨⟨X, hX⟩, ObjectProperty.homMk u, ObjectProperty.homMk v,
      ObjectProperty.hom_ext _ huv, ?_, (factorsThrough_restrict_iff F' hF'V' _).mpr h₂⟩
    exact factorsThrough_sub_of_eq (ObjectProperty.hom_ext _ h₁)

end KaroubiFiltration

namespace LowerLTheory

variable (𝕃 : LowerLTheory)

/-! ### Mayer–Vietoris -/

section MayerVietoris

variable {F : KaroubiFiltration A} {F' : KaroubiFiltration B} (Φ : FiltrationHom F F')
  (hΦ : IsUnitaryEquiv Φ.quot) {C₁ C₂ : InvCat} (u₁ : F.sub ≅ C₁) (u₂ : F'.sub ≅ C₂)
  (ι₁ : C₁ ⟶ A) (ι₂ : C₂ ⟶ B) (k : C₁ ⟶ C₂)

/-- The Mayer–Vietoris boundary `L_{n+1}(B) → L_{n+1}(B/U') ≅ L_{n+1}(A/U) → L_n(U) ≅ L_n(C₁)`,
(4.1). -/
def mvBdryOf (n : ℤ) : 𝕃.L B (n + 1) →+ 𝕃.L C₁ n :=
  mvBdry (fun n ↦ (𝕃.map u₁.hom n).comp (𝕃.bdry F n)) (fun n ↦ 𝕃.map F'.proj n)
    (𝕃.equivOf hΦ) n

/-- **Mayer–Vietoris** (§4, l.215): the localization sequences of `U ⊂ A` and `U' ⊂ B`, a map
of filtrations `Φ` inducing a unitary equivalence of quotients (excision), and identifications
`U ≅ C₁`, `U' ≅ C₂` compatible with `ι₁, ι₂, k` give the exact sequence
`L_n(C₁) → L_n(A) × L_n(C₂) → L_n(B) → L_{n-1}(C₁)`. -/
theorem isLES_mayerVietoris (h₁ : u₁.hom ≫ ι₁ = F.incl) (h₂ : u₂.hom ≫ ι₂ = F'.incl)
    (hk : Φ.sub ≫ u₂.hom = u₁.hom ≫ k) :
    IsLES (mvIn (fun n ↦ 𝕃.map ι₁ n) (fun n ↦ 𝕃.map k n))
      (mvOut (fun n ↦ 𝕃.map ι₂ n) (fun n ↦ 𝕃.map Φ.toHom n)) (𝕃.mvBdryOf Φ hΦ u₁) := by
  have hι : ι₁ ≫ Φ.toHom = k ≫ ι₂ := by
    rw [← cancel_epi u₁.hom, ← assoc, h₁, Φ.incl_comp, ← h₂, ← assoc, hk, assoc]
  refine IsLES.mayerVietoris (𝕃.isLES_iso F u₁ ι₁ h₁) (𝕃.isLES_iso F' u₂ ι₂ h₂)
    (fun n ↦ 𝕃.map_comp_eq hι n) (fun n ↦ 𝕃.map_comp_eq Φ.comp_proj n) fun n ↦ ?_
  ext x
  change 𝕃.map k n (𝕃.map u₁.hom n (𝕃.bdry F n x)) =
    𝕃.map u₂.hom n (𝕃.bdry F' n (𝕃.map Φ.quot (n + 1) x))
  rw [← AddMonoidHom.comp_apply (𝕃.bdry F' n), 𝕃.bdry_natural, AddMonoidHom.comp_apply,
    map_comp_apply, map_comp_apply, hk]

end MayerVietoris

/-! ### Lemma 4.1: boundary representatives -/

section Representatives

variable {F : KaroubiFiltration A} {F' : KaroubiFiltration B} (Φ : FiltrationHom F F')

/-- **Lemma 4.1** (l.217–237), relative form: let `X` be a pair over `A` with boundary in `U`
and `Q` a closed complex over `B/U'` isometric to the image of `X` (for a union `X ∪_∂ X'` with
`X'` in `U'`, by `SymPair.isometric_toQuot`).  If `e` is the map induced by `Φ` on quotients,
then `∂ e⁻¹ [Q] = bsign · [∂X]`. -/
theorem bdry_symm_cls (e : ∀ n, 𝕃.L F.quot n ≃+ 𝕃.L F'.quot n)
    (he : ∀ n x, e n x = 𝕃.map Φ.quot n x) {N : ℤ} (X : SymPair A.inv N)
    (hU : ∀ r, F.U (X.bd.C.X r)) (Q : SymPoincare F'.quot.inv (N + 1))
    (hQ : SymPoincare.Isometric ((X.map Φ.toHom).toQuot F' fun r ↦ Φ.map_mem _ (hU r)) Q) :
    𝕃.bdry F N ((e (N + 1)).symm (𝕃.cls F'.quot (N + 1) (Lconc.cls Q))) =
      𝕃.bsign N • 𝕃.cls F.sub N (Lconc.cls (X.bdLift F hU)) := by
  have : 𝕃.cls F'.quot (N + 1) (Lconc.cls Q) =
      e (N + 1) (𝕃.cls F.quot (N + 1) (Lconc.cls (X.toQuot F hU))) := by
    rw [he, ← 𝕃.cls_map, Lconc.map_cls, SymPair.toQuot_map F X hU Φ fun r ↦ Φ.map_mem _ (hU r),
      Lconc.cls_eq_of_isometric hQ]
  rw [this, AddEquiv.symm_apply_apply, 𝕃.bdry_pair]

/-- **Lemma 4.1** (l.217–237): as `bdry_symm_cls`, for a closed complex `P` over `B` whose image
modulo `U'` is isometric to the image of `X`. -/
theorem bdry_symm_proj_cls (e : ∀ n, 𝕃.L F.quot n ≃+ 𝕃.L F'.quot n)
    (he : ∀ n x, e n x = 𝕃.map Φ.quot n x) {N : ℤ} (X : SymPair A.inv N)
    (hU : ∀ r, F.U (X.bd.C.X r)) (P : SymPoincare B.inv (N + 1))
    (hP : SymPoincare.Isometric ((X.map Φ.toHom).toQuot F' fun r ↦ Φ.map_mem _ (hU r))
      (P.map F'.proj)) :
    𝕃.bdry F N ((e (N + 1)).symm (𝕃.map F'.proj (N + 1) (𝕃.cls B (N + 1) (Lconc.cls P)))) =
      𝕃.bsign N • 𝕃.cls F.sub N (Lconc.cls (X.bdLift F hU)) := by
  rw [← 𝕃.cls_map, Lconc.map_cls, 𝕃.bdry_symm_cls Φ e he X hU _ hP]

variable (hΦ : IsUnitaryEquiv Φ.quot) {C₁ : InvCat} (u₁ : F.sub ≅ C₁)

/-- **Lemma 4.1** for the Mayer–Vietoris boundary (4.1): `∂_{A,B} [V_A ∪_P V_B] = bsign · [P]`. -/
theorem mvBdryOf_cls {N : ℤ} (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r))
    (P : SymPoincare B.inv (N + 1))
    (hP : SymPoincare.Isometric ((X.map Φ.toHom).toQuot F' fun r ↦ Φ.map_mem _ (hU r))
      (P.map F'.proj)) :
    𝕃.mvBdryOf Φ hΦ u₁ N (𝕃.cls B (N + 1) (Lconc.cls P)) =
      𝕃.bsign N • 𝕃.cls C₁ N (Lconc.cls ((X.bdLift F hU).map u₁.hom)) := by
  change 𝕃.map u₁.hom N (𝕃.bdry F N ((𝕃.equivOf hΦ (N + 1)).symm
    (𝕃.map F'.proj (N + 1) (𝕃.cls B (N + 1) (Lconc.cls P))))) = _
  rw [𝕃.bdry_symm_proj_cls Φ _ (fun _ _ ↦ rfl) X hU P hP, Units.smul_def, Units.smul_def,
    map_zsmul, ← 𝕃.cls_map, Lconc.map_cls]

end Representatives

/-! ### Mayer–Vietoris for restrictions, natural endomorphisms, separated projections -/

section Restrict

variable {F F' : KaroubiFiltration A} {V V' : ObjectProperty A} [IsAdditiveSub V]
  [V.IsStableUnderRetracts] [IsAdditiveSub V'] [V'.IsStableUnderRetracts]
  (hU : ∀ X, F.U X → F'.U X) (hV : ∀ X, V X → V' X) (hFV : ∀ X, F.U X → V X)
  (hF'V' : ∀ X, F'.U X → V' X) (hΦ : IsUnitaryEquiv (F.restrictMap F' hU hV).quot)

/-- **Mayer–Vietoris** for `U ⊂ V`, `U' ⊂ V'` with `U ≤ U'`, `V ≤ V'` and excision `hΦ`:
`L_n(U) → L_n(V) × L_n(U') → L_n(V') → L_{n-1}(U)`. -/
theorem isLES_mayerVietoris_restrict :
    IsLES (mvIn (fun n ↦ 𝕃.map (A.subMap hFV) n) (fun n ↦ 𝕃.map (A.subMap hU) n))
      (mvOut (fun n ↦ 𝕃.map (A.subMap hF'V') n) (fun n ↦ 𝕃.map (A.subMap hV) n))
      (𝕃.mvBdryOf (F.restrictMap F' hU hV) hΦ (F.restrictSubIso V hFV)) :=
  𝕃.isLES_mayerVietoris _ hΦ _ (F'.restrictSubIso V' hF'V') _ _ _
    (KaroubiFiltration.restrictSubIso_hom_comp hFV)
    (KaroubiFiltration.restrictSubIso_hom_comp hF'V')
    (KaroubiFiltration.restrictMap_sub_comp hU hV hFV hF'V')

/-- **Mayer–Vietoris (4.1)** for a cover `A ∪ B = X`: excision `V/(U ∩ V) ≃ A/U'` gives
`L_n(U) → L_n(V) × L_n(U') → L_n(A) → L_{n-1}(U)`. -/
theorem isLES_mayerVietoris_restrictTo
    (hΦ : IsUnitaryEquiv (F.restrictTo F' (V := V) hU).quot) :
    IsLES (mvIn (fun n ↦ 𝕃.map (A.subMap hFV) n) (fun n ↦ 𝕃.map (A.subMap hU) n))
      (mvOut (fun n ↦ 𝕃.map F'.incl n) (fun n ↦ 𝕃.map (A.subIncl V) n))
      (𝕃.mvBdryOf (F.restrictTo F' hU) hΦ (F.restrictSubIso V hFV)) :=
  𝕃.isLES_mayerVietoris _ hΦ _ (Iso.refl F'.sub) _ _ _
    (KaroubiFiltration.restrictSubIso_hom_comp hFV) (Category.id_comp _)
    (KaroubiFiltration.restrictTo_sub_comp hU hFV)

/-- The Mayer–Vietoris boundary commutes with an endomorphism preserving `U, V, U', V'`
(l.239; for `τ ⊗ −` this includes commuting with the excision `hΦ`). -/
theorem mvBdryOf_restrict_comm (T : A ⟶ A) (hTU : ∀ X, F.U X → F.U (T.F.obj X))
    (hTV : ∀ X, V X → V (T.F.obj X)) (hTU' : ∀ X, F'.U X → F'.U (T.F.obj X))
    (hTV' : ∀ X, V' X → V' (T.F.obj X)) (n : ℤ) (x : 𝕃.L (A.sub V') (n + 1)) :
    𝕃.mvBdryOf (F.restrictMap F' hU hV) hΦ (F.restrictSubIso V hFV) n
        (𝕃.map (A.subRestrict T hTV') (n + 1) x) =
      𝕃.map (A.subRestrict T hTU) n
        (𝕃.mvBdryOf (F.restrictMap F' hU hV) hΦ (F.restrictSubIso V hFV) n x) := by
  refine mvBdry_comm (νC := 𝕃.map (F.restrictEndo T hTU hTV).quot (n + 1))
    (νC' := 𝕃.map (F'.restrictEndo T hTU' hTV').quot (n + 1)) (fun c ↦ ?_) (fun c ↦ ?_)
    (fun b ↦ ?_) x
  · change 𝕃.map _ n (𝕃.bdry _ n (𝕃.map _ (n + 1) c)) = 𝕃.map _ n (𝕃.map _ n (𝕃.bdry _ n c))
    rw [← AddMonoidHom.comp_apply (𝕃.bdry _ n), 𝕃.bdry_natural, AddMonoidHom.comp_apply,
      map_comp_apply, map_comp_apply, KaroubiFiltration.restrictEndo_sub_comp T hTU hTV hFV]
  · change 𝕃.map _ (n + 1) (𝕃.map _ (n + 1) c) = 𝕃.map _ (n + 1) (𝕃.map _ (n + 1) c)
    rw [map_comp_apply, map_comp_apply, ← FiltrationHom.comp_quot, ← FiltrationHom.comp_quot,
      KaroubiFiltration.restrictEndo_comp_restrictMap T hU hV hTU hTV hTU' hTV']
  · rw [map_comp_apply, map_comp_apply]
    exact congrArg (fun Θ ↦ 𝕃.map Θ (n + 1) b) (F'.restrictEndo T hTU' hTV').comp_proj

omit [V.IsStableUnderRetracts] in
/-- The separated projection `L(V') → L(V'/(U' ∩ V')) ≅ L(V)`. -/
def projSepOf (hS : IsUnitaryEquiv (A.subMap hV ≫ (F'.restrict V').proj)) (n : ℤ) :
    𝕃.L (A.sub V') n →+ 𝕃.L (A.sub V) n :=
  (𝕃.equivOf hS n).symm.toAddMonoidHom.comp (𝕃.map (F'.restrict V').proj n)

omit [V.IsStableUnderRetracts] in
theorem projSepOf_subMap (hS : IsUnitaryEquiv (A.subMap hV ≫ (F'.restrict V').proj)) (n : ℤ)
    (x : 𝕃.L (A.sub V) n) : 𝕃.projSepOf hV hS n (𝕃.map (A.subMap hV) n x) = x := by
  simp only [projSepOf, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom, map_comp_apply]
  exact 𝕃.equivOf_symm_map hS n x

end Restrict

/-! ### Cut boundaries and their naturality (the squares of (11.2)) -/

section Cut

variable {F : KaroubiFiltration A} {F' : KaroubiFiltration B} {Φ : FiltrationHom F F'}

theorem _root_.HSFormal.LTheory.FiltrationHom.ext' {Ψ₁ Ψ₂ : FiltrationHom F F'}
    (h : Ψ₁.toHom = Ψ₂.toHom) : Ψ₁ = Ψ₂ := by
  cases Ψ₁
  cases Ψ₂
  cases h
  rfl

/-- A cut boundary `L_{n+1}(Q₀) → L_{n+1}(B/U') ≅ L_{n+1}(A/U) → L_n(U)`, `∂ ∘ e⁻¹ ∘ q`, for an
excision `Φ` (the shape of (4.1) and (4.2)). -/
def cutOf (hΦ : IsUnitaryEquiv Φ.quot) {Q₀ : InvCat} (q : Q₀ ⟶ F'.quot) (n : ℤ) :
    𝕃.L Q₀ (n + 1) →+ 𝕃.L F.sub n :=
  (𝕃.bdry F n).comp ((𝕃.equivOf hΦ (n + 1)).symm.toAddMonoidHom.comp (𝕃.map q (n + 1)))

/-- **Naturality of cut boundaries** (l.239): maps of filtrations `α : F → F₂`, `β : F' → F₂'`
compatible with the excisions and with `q`, `q₂` give `α_* ∘ ∂ = ∂₂ ∘ γ_*`. -/
theorem cutOf_natural {A₂ B₂ : InvCat} {F₂ : KaroubiFiltration A₂} {F₂' : KaroubiFiltration B₂}
    {Φ₂ : FiltrationHom F₂ F₂'} (hΦ : IsUnitaryEquiv Φ.quot) (hΦ₂ : IsUnitaryEquiv Φ₂.quot)
    {Q₀ Q₂ : InvCat} (q : Q₀ ⟶ F'.quot) (q₂ : Q₂ ⟶ F₂'.quot) (α : FiltrationHom F F₂)
    (β : FiltrationHom F' F₂') (γ : Q₀ ⟶ Q₂) (hαβ : Φ.toHom ≫ β.toHom = α.toHom ≫ Φ₂.toHom)
    (hq : q ≫ β.quot = γ ≫ q₂) (n : ℤ) :
    (𝕃.map α.sub n).comp (𝕃.cutOf hΦ q n) = (𝕃.cutOf hΦ₂ q₂ n).comp (𝕃.map γ (n + 1)) := by
  have hquot : Φ.quot ≫ β.quot = α.quot ≫ Φ₂.quot := by
    rw [← FiltrationHom.comp_quot, ← FiltrationHom.comp_quot,
      FiltrationHom.ext' (Ψ₁ := Φ.comp β) (Ψ₂ := α.comp Φ₂) hαβ]
  ext x
  simp only [cutOf, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
  rw [map_comp_apply, ← hq, ← map_comp_apply,
    𝕃.equivOf_symm_natural hΦ hΦ₂ α.quot β.quot hquot, ← AddMonoidHom.comp_apply (𝕃.map α.sub n),
    ← 𝕃.bdry_natural, AddMonoidHom.comp_apply]

end Cut

end LowerLTheory

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.LocalizationSupport
section _Consolidated_002

@[expose] public section

/-!
# Localization for support categories: excision, exterior cuts, Mayer–Vietoris, Lemma 6.2

L-theory module M7, concrete part (manuscript §4, l.181–240, and §6, l.398–455).  `X` is a
compact space with an isometric action of `H`; supports are closed invariant sets.

* `exists_split`: an `(A ∪ B)`-supported object splits unitarily into its orbits nearer to `A`
  and those nearer to `B`; with `inIdeal_inter` this gives excision
  `𝒜_A/𝒜_{A∩B} ≃ 𝒜_{A∪B}/𝒜_B` (`isUnitaryEquiv_excision`, Lemma 2.2 inside `A ∪ B`), and for
  `A ∪ B = X` also `𝒜_A/𝒜_{A∩B} ≃ ℬ_B(X)` (`isUnitaryEquiv_exteriorExcision`).
* `isLES_support`: the localization sequence of `𝒜_Y ⊂ 𝒜_A`; `bdry41`, `isLES_bdry41`:
  Mayer–Vietoris (4.1) on `L(𝒜(X))` for a cover `X = A ∪ B` (`A ∩ B` may be empty);
  `relabelEquiv`: Lemma 2.4 on `L`.
* `projSep`: `L(𝒜_S) → L(𝒜_S/𝒜_Z) ≅ L(𝒜_Y)` for `S = Y ⊔ Z` disjoint.
* `cutBdry` (4.2): `L_{n+1}(ℬ_Z) → L_{n+1}(ℬ_{B∪Z}) ≅ L_{n+1}(𝒜_A/𝒜_{A∩(B∪Z)}) → L_n(𝒜_{A∩(B∪Z)})
  → L_n(𝒜_{A∩B})`: only the excision with `B' = B ∪ Z` is used, no (4.3); Lemma 4.1 for it is
  `cutBdry_cls`.
* `mvSystem`: Mayer–Vietoris for `L_n(𝒜_S(X))` over all pairs of closed invariant sets, with
  Lemma 4.1 `mvSystem_bdry_cls`.
* `tensorNatEnd`: `τ ⊗ −` commutes with inclusions and Mayer–Vietoris boundaries;
  `map_supportTensorHom_tau` is Lemma 6.1 on `L`, and `lemma_6_2` gives `(p - τ ⊗ −) ^ s = 0`
  on `L_n(𝒜_G(X))` for a cover by `s` trivializing pieces.

Comparisons between objects of different support subcategories are only made through the
abstract lemmas of `LTheory.Localization` (kernel reduction of the concrete support conditions
is expensive).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Filter Topology Metric HSFormal.MVNilpotence
  AsymptoticCategory AsymptoticObject
open scoped ENNReal Pointwise

noncomputable section

variable {H : Type} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

/-! ### Supports -/

section Support

variable (H) in
/-- `S` is closed and `H`-invariant. -/
def IsClosedInv (S : Set X) : Prop := IsClosed S ∧ ∀ h : H, h • S = S

theorem IsClosedInv.union {S T : Set X} (hS : IsClosedInv H S) (hT : IsClosedInv H T) :
    IsClosedInv H (S ∪ T) :=
  ⟨hS.1.union hT.1, fun h ↦ by rw [Set.smul_set_union, hS.2, hT.2]⟩

theorem IsClosedInv.inter {S T : Set X} (hS : IsClosedInv H S) (hT : IsClosedInv H T) :
    IsClosedInv H (S ∩ T) :=
  ⟨hS.1.inter hT.1, fun h ↦ by rw [Set.smul_set_inter, hS.2, hT.2]⟩

/-- The inclusion `𝒜_S ⊂ 𝒜_T` for `S ⊆ T`. -/
abbrev supportIncl {S T : Set X} (h : S ⊆ T) :
    (supportKaroubiFiltration π S).sub ⟶ (supportKaroubiFiltration π T).sub :=
  (asymptoticInvCat π X).subMap fun _ hP ↦ IsSupported.mono h hP

/-- Morphisms between objects of `𝒜_A` lying in `I_B` lie in `I_{A ∩ B}` (Lemma 2.2). -/
theorem inIdeal_inter [CompactSpace X] {A B : Set X} (hA : IsClosed A) (hB : IsClosed B)
    {P Q : AsymptoticCategory π X} (hP : supportProperty A P) (hQ : supportProperty A Q)
    {f : P ⟶ Q} (h : InIdeal B f) : InIdeal (A ∩ B) f := by
  obtain ⟨f, rfl⟩ := exists_rep f
  rw [inIdeal_map_iff] at h ⊢
  exact tendsto_endpointDist_inter hA hB f.1
    (tendsto_zero_of_le (by simpa using hQ.max hP) (endpointDist_le_of_supported f.1)) h

theorem eq_zero_of_inIdeal_empty {P Q : AsymptoticCategory π X} {f : P ⟶ Q}
    (h : InIdeal (∅ : Set X) f) : f = 0 := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  have hz : IsZero W := isZero_of_isSupported_empty hW
  rw [hz.eq_of_tgt u 0, zero_comp]

/-- Splitting an `(A ∪ B)`-supported object into its orbits nearer to `A` and those nearer to
`B` (the unitary essential surjectivity in Lemma 2.2). -/
theorem exists_split [IsIsometricSMul H X] {A B : Set X} (hAinv : ∀ h : H, h • A = A)
    (hBinv : ∀ h : H, h • B = B) (P : AsymptoticCategory π X) (hP : supportProperty (A ∪ B) P) :
    ∃ (M : AsymptoticCategory π X) (_ : supportProperty A M) (u : M ⟶ P) (v : P ⟶ M),
      transpose u = v ∧ u ≫ v = 𝟙 M ∧ InIdeal B (v ≫ u - 𝟙 P) := by
  classical
  set N := P.as
  have hinv {S : Set X} (hS : ∀ h : H, h • S = S) (i : ℕ) (b : Fin (N.rank i) × G i) :
      infEDist (N.fullLabel i b) S = infEDist (N.label i b.1) S := by
    conv_lhs => rw [← hS (π i b.2)]
    exact infEDist_smul _ _ _
  have hmin (i : ℕ) (b : Fin (N.rank i) × G i) :
      min (infEDist (N.label i b.1) A) (infEDist (N.label i b.1) B) ≤ N.supportDist (A ∪ B) i := by
    rw [← infEDist_union, ← hinv (fun h ↦ by rw [Set.smul_set_union, hAinv, hBinv]) i b]
    exact infEDist_le_supportDist i b
  let Pr : ∀ i, Fin (N.rank i) → Prop := fun i k ↦
    infEDist (N.label i k) A ≤ infEDist (N.label i k) B
  refine ⟨functor.obj (N.restrict Pr), ?_, functor.map (N.restrictEmb Pr).incl,
    functor.map (N.restrictEmb Pr).proj, ?_, ?_, ?_⟩
  · refine tendsto_zero_of_le hP fun i ↦ iSup_le fun b ↦ ?_
    set k := (N.restrictEmb Pr).toFun i b.1
    have hk : Pr i k := (N.mem_range_restrictEmb Pr i k).mp ⟨b.1, rfl⟩
    have h := hmin i (k, b.2)
    rw [min_eq_left hk, ← hinv hAinv i (k, b.2)] at h
    exact h
  · rw [transpose_map, OrbitEmbedding.transpose_incl]
  · rw [← Functor.map_comp, OrbitEmbedding.incl_proj]
    rfl
  · rw [← Functor.map_comp, restrict_proj_incl]
    change InIdeal B (functor.map _ - functor.map (𝟙 N))
    rw [← Functor.map_sub, inIdeal_map_iff]
    refine tendsto_zero_of_le hP fun i ↦ endpointDist_le_iff.mpr fun c a hca ↦ ?_
    have hc : c = a ∧ ¬ Pr i a.1 := by
      by_cases hca' : c = a
      · subst hca'
        by_cases hPr : Pr i c.1
        · simp [hPr] at hca
        · exact ⟨rfl, hPr⟩
      · simp [Matrix.diagonal_apply_ne _ hca', Matrix.one_apply_ne hca'] at hca
    obtain ⟨rfl, hPr⟩ := hc
    have h := hmin i c
    rw [min_eq_right (not_le.mp hPr).le, ← hinv hBinv i c] at h
    exact ⟨h, h⟩

theorem isSupported_univ (P : AsymptoticCategory π X) : supportProperty Set.univ P :=
  tendsto_zero_of_forall_eq_zero fun _ ↦
    le_antisymm (iSup_le fun _ ↦ (infEDist_zero_of_mem (Set.mem_univ _)).le) bot_le

theorem isSupported_of_union_eq_univ {A B : Set X} (hcover : A ∪ B = Set.univ)
    (P : AsymptoticCategory π X) : supportProperty (A ∪ B) P :=
  hcover ▸ isSupported_univ P

end Support

/-! ### Excision (Lemma 2.2) and separated projections -/

section Excision

variable [CompactSpace X] [IsIsometricSMul H X] {A B : Set X}

variable (π A B) in
/-- The inclusion `(𝒜_{A∩B} ⊂ 𝒜_A) → (𝒜_B ⊂ 𝒜_{A∪B})`. -/
abbrev excisionHom :
    FiltrationHom (supportRestrictFiltration π (A ∩ B) A) (supportRestrictFiltration π B (A ∪ B)) :=
  (supportKaroubiFiltration π (A ∩ B)).restrictMap (supportKaroubiFiltration π B)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_right h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_left h)

/-- **Lemma 2.2 inside `A ∪ B`**: `𝒜_A/𝒜_{A∩B} → 𝒜_{A∪B}/𝒜_B` is a unitary equivalence. -/
theorem isUnitaryEquiv_excision (hA : IsClosedInv H A) (hB : IsClosedInv H B) :
    IsUnitaryEquiv (excisionHom π A B).quot :=
  KaroubiFiltration.isUnitaryEquiv_restrictMap _ _
    (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_right h)
    (fun _ hP hQ hf ↦ inIdeal_inter hA.1 hB.1 hP hQ hf) fun Y hY ↦ exists_split hA.2 hB.2 Y hY

variable (π A B) in
/-- The inclusion `(𝒜_{A∩B} ⊂ 𝒜_A) → (𝒜_B ⊂ 𝒜(X))`. -/
abbrev exteriorExcisionHom :
    FiltrationHom (supportRestrictFiltration π (A ∩ B) A) (supportKaroubiFiltration π B) :=
  (supportKaroubiFiltration π (A ∩ B)).restrictTo (V := (supportKaroubiFiltration π A).U)
    (supportKaroubiFiltration π B) fun _ h ↦ IsSupported.mono Set.inter_subset_right h

/-- **Lemma 2.2** with duality: for `A ∪ B = X`, `𝒜_A/𝒜_{A∩B} → ℬ_B(X)` is a unitary
equivalence. -/
theorem isUnitaryEquiv_exteriorExcision (hA : IsClosedInv H A) (hB : IsClosedInv H B)
    (hcover : A ∪ B = Set.univ) : IsUnitaryEquiv (exteriorExcisionHom π A B).quot :=
  KaroubiFiltration.isUnitaryEquiv_restrictTo _ (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (fun _ hP hQ hf ↦ inIdeal_inter hA.1 hB.1 hP hQ hf)
    fun Y ↦ exists_split hA.2 hB.2 Y (isSupported_of_union_eq_univ hcover Y)

variable {S Y Z : Set X}

/-- For `S = Y ⊔ Z`, `𝒜_Y → 𝒜_S → 𝒜_S/𝒜_Z` is a unitary equivalence. -/
theorem isUnitaryEquiv_sep (hY : IsClosedInv H Y) (hZ : IsClosedInv H Z) (hYS : Y ⊆ S)
    (hZS : Z ⊆ S) (hS : S ⊆ Y ∪ Z) (hYZ : Disjoint Y Z) :
    IsUnitaryEquiv (supportIncl (π := π) hYS ≫ (supportRestrictFiltration π Z S).proj) :=
  KaroubiFiltration.isUnitaryEquiv_subMap_proj _ (fun _ h ↦ IsSupported.mono hZS h)
    (fun _ hP hQ hf ↦ eq_zero_of_inIdeal_empty (hYZ.inter_eq ▸ inIdeal_inter hY.1 hZ.1 hP hQ hf))
    fun P hP ↦ exists_split hY.2 hZ.2 P (IsSupported.mono hS hP)

/-- The separated projection `L(𝒜_S) → L(𝒜_S/𝒜_Z) ≅ L(𝒜_Y)` for `S = Y ⊔ Z`. -/
def projSep (𝕃 : LowerLTheory) (hY : IsClosedInv H Y) (hZ : IsClosedInv H Z) (hYS : Y ⊆ S)
    (hZS : Z ⊆ S) (hS : S ⊆ Y ∪ Z) (hYZ : Disjoint Y Z) (n : ℤ) :
    𝕃.L (supportKaroubiFiltration π S).sub n →+ 𝕃.L (supportKaroubiFiltration π Y).sub n :=
  𝕃.projSepOf _ (isUnitaryEquiv_sep hY hZ hYS hZS hS hYZ) n

theorem projSep_incl (𝕃 : LowerLTheory) (hY : IsClosedInv H Y) (hZ : IsClosedInv H Z)
    (hYS : Y ⊆ S) (hZS : Z ⊆ S) (hS : S ⊆ Y ∪ Z) (hYZ : Disjoint Y Z) (n : ℤ)
    (x : 𝕃.L (supportKaroubiFiltration π Y).sub n) :
    projSep 𝕃 hY hZ hYS hZS hS hYZ n (𝕃.map (supportIncl hYS) n x) = x :=
  𝕃.projSepOf_subMap _ _ n x

omit [CompactSpace X] [IsIsometricSMul H X] in
variable (π) in
/-- The localization sequence of `𝒜_Y ⊂ 𝒜_A` (Lemma 2.1, H1), on `L(𝒜_Y)` itself. -/
theorem isLES_support (𝕃 : LowerLTheory) (hYA : Y ⊆ A) :
    IsLES (fun n ↦ 𝕃.map (supportIncl (π := π) hYA) n)
      (fun n ↦ 𝕃.map (supportRestrictFiltration π Y A).proj n)
      (fun n ↦ (𝕃.map (supportRestrictSubIso (π := π) hYA).hom n).comp
        (𝕃.bdry (supportRestrictFiltration π Y A) n)) :=
  𝕃.isLES_iso _ _ _ (KaroubiFiltration.restrictSubIso_hom_comp _)

variable (π) in
/-- The Mayer–Vietoris boundary (4.1) `∂_{A,B} : L_{n+1}(𝒜(X)) → L_n(𝒜_{A∩B}(X))` for a closed
invariant cover `X = A ∪ B`. -/
def bdry41 (𝕃 : LowerLTheory) (hA : IsClosedInv H A) (hB : IsClosedInv H B)
    (hcover : A ∪ B = Set.univ) (n : ℤ) :
    𝕃.L (asymptoticInvCat π X) (n + 1) →+ 𝕃.L (supportKaroubiFiltration π (A ∩ B)).sub n :=
  𝕃.mvBdryOf (exteriorExcisionHom π A B) (isUnitaryEquiv_exteriorExcision hA hB hcover)
    (supportRestrictSubIso (π := π) (Set.inter_subset_left : A ∩ B ⊆ A)) n

/-- **Mayer–Vietoris (4.1)** for a closed invariant cover `X = A ∪ B` (Y = A ∩ B may be empty):
`L_n(𝒜_{A∩B}) → L_n(𝒜_A) × L_n(𝒜_B) → L_n(𝒜(X)) → L_{n-1}(𝒜_{A∩B})`. -/
theorem isLES_bdry41 (𝕃 : LowerLTheory) (hA : IsClosedInv H A) (hB : IsClosedInv H B)
    (hcover : A ∪ B = Set.univ) :
    IsLES (mvIn (fun n ↦ 𝕃.map (supportIncl (π := π) (Set.inter_subset_left : A ∩ B ⊆ A)) n)
        (fun n ↦ 𝕃.map (supportIncl (π := π) (Set.inter_subset_right : A ∩ B ⊆ B)) n))
      (mvOut (fun n ↦ 𝕃.map (supportKaroubiFiltration π B).incl n)
        (fun n ↦ 𝕃.map (supportKaroubiFiltration π A).incl n))
      (bdry41 π 𝕃 hA hB hcover) :=
  𝕃.isLES_mayerVietoris_restrictTo (F := supportKaroubiFiltration π (A ∩ B))
    (F' := supportKaroubiFiltration π B) (V := (supportKaroubiFiltration π A).U)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_right h)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (isUnitaryEquiv_exteriorExcision hA hB hcover)

variable (π) in
/-- **Lemma 2.4** on `L`: relabeling `L_n(𝒜_G(S)) ≅ L_n(𝒜_S(X))` for a closed invariant
nonempty `S`. -/
def relabelEquiv (𝕃 : LowerLTheory) (S : SubMulAction H X) (hS : IsClosed (S : Set X))
    [Nonempty S] (n : ℤ) :
    𝕃.L (asymptoticInvCat π S) n ≃+ 𝕃.L (supportKaroubiFiltration π (S : Set X)).sub n :=
  haveI : CompactSpace S := isCompact_iff_compactSpace.mp hS.isCompact
  𝕃.equivOf (relabelInvCatHom_equiv (π := π) (j := ((↑) : S → X))
    (fun h y ↦ SubMulAction.val_smul h y) (fun _ _ ↦ rfl) Subtype.range_coe) n

end Excision

/-! ### The exterior cut (4.2) -/

/-- Boundary lifts to `𝒜_Y` and `𝒜_{Y'}` agree in `𝒜_{Y'}`. -/
theorem bdLift_map_supportRestrictSubIso {Y Y' A : Set X} (hYY' : Y ⊆ Y') (hYA : Y ⊆ A)
    (hY'A : Y' ⊆ A) {N : ℤ} (V : SymPair (supportKaroubiFiltration π A).sub.inv N)
    (hY : ∀ r, (supportRestrictFiltration π Y A).U (V.bd.C.X r)) :
    ((V.bdLift _ hY).map (supportRestrictSubIso (π := π) hYA).hom).map (supportIncl hYY') =
      (V.bdLift (supportRestrictFiltration π Y' A) fun r ↦ IsSupported.mono hYY' (hY r)).map
        (supportRestrictSubIso (π := π) hY'A).hom :=
  KaroubiFiltration.bdLift_map_restrictSubIso _ _ _ V hY

section Cut

variable [CompactSpace X] [IsIsometricSMul H X] {A B Z : Set X} (𝕃 : LowerLTheory)
  (hA : IsClosedInv H A) (hB : IsClosedInv H B) (hZ : IsClosedInv H Z)
  (hcover : A ∪ B = Set.univ) (hZA : Z ⊆ A) (hZB : Disjoint Z B)

/-- **The exterior cut (4.2)** `∂_{A,B} : L_{n+1}(ℬ_Z(X)) → L_n(𝒜_{A∩B}(X))` for `Z ⊆ A`,
`Z ∩ B = ∅`, `A ∪ B = X`: the quotient map to `ℬ_{B∪Z}`, inverse excision for the cover
`X = A ∪ (B ∪ Z)`, the localization boundary of `𝒜_{A∩(B∪Z)} ⊂ 𝒜_A`, and the separated
projection onto `𝒜_{A∩B}` (`A ∩ (B ∪ Z) = (A ∩ B) ⊔ Z`). -/
def cutBdry (n : ℤ) :
    𝕃.L (exteriorInvCat π Z) (n + 1) →+ 𝕃.L (supportKaroubiFiltration π (A ∩ B)).sub n :=
  (projSep 𝕃 (hA.inter hB) hZ (Set.inter_subset_inter_right A Set.subset_union_left)
    (Set.subset_inter hZA Set.subset_union_right)
    (fun _ ⟨hxA, hx⟩ ↦ hx.elim (fun hxB ↦ Or.inl ⟨hxA, hxB⟩) Or.inr)
    (hZB.symm.mono_left Set.inter_subset_right) n).comp
  ((𝕃.map (supportRestrictSubIso (π := π) (Set.inter_subset_left : A ∩ (B ∪ Z) ⊆ A)).hom n).comp
  (𝕃.cutOf (isUnitaryEquiv_exteriorExcision hA (hB.union hZ)
    (by rw [← Set.union_assoc, hcover, Set.univ_union]))
    (supportFiltrationHom (π := π) (Set.subset_union_right : Z ⊆ B ∪ Z)).quot n))

/-- **Lemma 4.1 for (4.2)**: if `Q` over `ℬ_Z` becomes, in `ℬ_{B∪Z}`, isometric to the image of a
pair `X` over `𝒜_A` with boundary in `𝒜_{A∩B}` (a union `X ∪_∂ X'` with `X'` on `B`), then
`∂_{A,B} [Q] = bsign · [∂X]`. -/
theorem cutBdry_cls {N : ℤ} (X : SymPair (supportKaroubiFiltration π A).sub.inv N)
    (hY : ∀ r, (supportRestrictFiltration π (A ∩ B) A).U (X.bd.C.X r))
    (Q : SymPoincare (exteriorInvCat π Z).inv (N + 1))
    (hQ : SymPoincare.Isometric ((X.map (exteriorExcisionHom π A (B ∪ Z)).toHom).toQuot
      (supportKaroubiFiltration π (B ∪ Z)) fun r ↦ IsSupported.mono
        (Set.inter_subset_right.trans Set.subset_union_left) (hY r))
      (Q.map (supportFiltrationHom (π := π) (Set.subset_union_right : Z ⊆ B ∪ Z)).quot)) :
    cutBdry 𝕃 hA hB hZ hcover hZA hZB N (𝕃.cls _ (N + 1) (Lconc.cls Q)) =
      𝕃.bsign N • 𝕃.cls _ N (Lconc.cls ((X.bdLift (supportRestrictFiltration π (A ∩ B) A) hY).map
        (supportRestrictSubIso (π := π) (Set.inter_subset_left : A ∩ B ⊆ A)).hom)) := by
  have hYS : A ∩ B ⊆ A ∩ (B ∪ Z) := Set.inter_subset_inter_right A Set.subset_union_left
  have hU₁ : ∀ r, (supportRestrictFiltration π (A ∩ (B ∪ Z)) A).U (X.bd.C.X r) :=
    fun r ↦ IsSupported.mono hYS (hY r)
  simp only [cutBdry, LowerLTheory.cutOf, AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom]
  erw [← 𝕃.cls_map, Lconc.map_cls,
    𝕃.bdry_symm_cls (exteriorExcisionHom π A (B ∪ Z)) _ (fun _ _ ↦ rfl) X hU₁ _ hQ,
    Units.smul_def, map_zsmul, map_zsmul, Units.smul_def, ← 𝕃.cls_map, Lconc.map_cls,
    ← bdLift_map_supportRestrictSubIso hYS Set.inter_subset_left Set.inter_subset_left X hY,
    ← Lconc.map_cls, 𝕃.cls_map, projSep_incl]

end Cut

/-! ### Mayer–Vietoris over closed invariant supports -/

section MV

variable [CompactSpace X] [IsIsometricSMul H X]

variable (H X) in
/-- The lattice of closed `H`-invariant subsets of `X`. -/
def ClosedInvariant : Type := {S : Set X // IsClosedInv H S}

instance : Lattice (ClosedInvariant H X) :=
  Subtype.lattice (fun _ _ hS hT ↦ hS.union hT) fun _ _ hS hT ↦ hS.inter hT

variable (π) in
/-- **Mayer–Vietoris** (§4, l.215) for the support categories `𝒜_S(X)` of all closed invariant
`S`: for every pair `A, B` (any intersection, any union), the localization sequences of
`𝒜_{A∩B} ⊂ 𝒜_A` and `𝒜_B ⊂ 𝒜_{A∪B}` and excision give
`L_n(𝒜_{A∩B}) → L_n(𝒜_A) × L_n(𝒜_B) → L_n(𝒜_{A∪B}) → L_{n-1}(𝒜_{A∩B})`. -/
def mvSystem (𝕃 : LowerLTheory) : MVSystem (ClosedInvariant H X) where
  L S n := 𝕃.L (supportKaroubiFiltration π S.1).sub n
  incl h n := 𝕃.map (supportIncl h) n
  bdry A B n := 𝕃.mvBdryOf (excisionHom π A.1 B.1) (isUnitaryEquiv_excision A.2 B.2)
    (supportRestrictSubIso (π := π) (Set.inter_subset_left : A.1 ∩ B.1 ⊆ A.1)) n
  isLES A B := 𝕃.isLES_mayerVietoris_restrict (F := supportKaroubiFiltration π (A.1 ∩ B.1))
    (F' := supportKaroubiFiltration π B.1) (V := (supportKaroubiFiltration π A.1).U)
    (V' := (supportKaroubiFiltration π (A.1 ∪ B.1)).U)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_right h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_left h)
    (fun _ h ↦ IsSupported.mono Set.inter_subset_left h)
    (fun _ h ↦ IsSupported.mono Set.subset_union_right h) (isUnitaryEquiv_excision A.2 B.2)

/-- **Lemma 4.1** for the Mayer–Vietoris boundary of `mvSystem`: `∂_{A,B} [V ∪_∂ V'] = bsign · [∂V]`
for a pair `V` over `𝒜_A` with boundary on `A ∩ B` (and `V'` on `B`). -/
theorem mvSystem_bdry_cls (𝕃 : LowerLTheory) (A B : ClosedInvariant H X) {N : ℤ}
    (V : SymPair (supportKaroubiFiltration π A.1).sub.inv N)
    (hY : ∀ r, (supportRestrictFiltration π (A.1 ∩ B.1) A.1).U (V.bd.C.X r))
    (P : SymPoincare (supportKaroubiFiltration π (A.1 ∪ B.1)).sub.inv (N + 1))
    (hP : SymPoincare.Isometric ((V.map (excisionHom π A.1 B.1).toHom).toQuot
      (supportRestrictFiltration π B.1 (A.1 ∪ B.1)) fun r ↦
        (excisionHom π A.1 B.1).map_mem _ (hY r))
      (P.map (supportRestrictFiltration π B.1 (A.1 ∪ B.1)).proj)) :
    (mvSystem π 𝕃).bdry A B N (𝕃.cls _ (N + 1) (Lconc.cls P)) =
      𝕃.bsign N • 𝕃.cls _ N (Lconc.cls ((V.bdLift _ hY).map
        (supportRestrictSubIso (π := π) (Set.inter_subset_left : A.1 ∩ B.1 ⊆ A.1)).hom)) :=
  𝕃.mvBdryOf_cls _ _ _ V hY P hP

end MV

/-! ### `τ ⊗ −` and Lemmas 6.1, 6.2 -/

section Tensor

variable [CompactSpace X] [IsIsometricSMul H X] {Q : Type*} [Fintype Q] (ρ : H →* Equiv.Perm Q)

variable (π X) in
/-- `ℚ[Q] ⊗ −` on `𝒜_G(X)` as an endomorphism of `InvCat`s. -/
def tensorHom : asymptoticInvCat π X ⟶ asymptoticInvCat π X :=
  tensorInv ρ

/-- `ℚ[Q] ⊗ −` on `𝒜_S(X)`. -/
abbrev supportTensorHom (S : Set X) :
    (supportKaroubiFiltration π S).sub ⟶ (supportKaroubiFiltration π S).sub :=
  (asymptoticInvCat π X).subRestrict (tensorHom π X ρ) fun _ h ↦ IsSupported.tensorObj h

variable (π) in
/-- `τ ⊗ −` commutes with the inclusions and Mayer–Vietoris boundaries (l.239), including the
excision equivalences. -/
def tensorNatEnd (𝕃 : LowerLTheory) : (mvSystem (H := H) (X := X) π 𝕃).NatEnd where
  app S n := 𝕃.map (supportTensorHom ρ S.1) n
  incl_comm {S T} h n x := by
    change 𝕃.map _ n (𝕃.map _ n x) = 𝕃.map _ n (𝕃.map _ n x)
    refine (𝕃.map_comp_apply (supportTensorHom ρ S.1) (supportIncl (π := π) h) n x).trans ?_
    refine Eq.trans ?_ (𝕃.map_comp_apply (supportIncl (π := π) h) (supportTensorHom ρ T.1) n x).symm
    exact congrArg (𝕃.map · n x) (InvCat.subRestrict_comp_subMap _ _ _ _)
  bdry_comm A B n x := 𝕃.mvBdryOf_restrict_comm (F := supportKaroubiFiltration π (A.1 ∩ B.1))
    (F' := supportKaroubiFiltration π B.1) (V := (supportKaroubiFiltration π A.1).U)
    (V' := (supportKaroubiFiltration π (A.1 ∪ B.1)).U) _ _ _ _ (tensorHom π X ρ)
    (fun _ h ↦ IsSupported.tensorObj h) (fun _ h ↦ IsSupported.tensorObj h)
    (fun _ h ↦ IsSupported.tensorObj h) (fun _ h ↦ IsSupported.tensorObj h) n x

variable [Fintype H]

/-- `ℚ[H]^{triv} ⊗ −` is the `|H|`-fold unitary sum of the identity. -/
def isFinSum_trivial (S : Set X) :
    InvCat.IsFinSum (fun _ : H ↦ 𝟙 (supportKaroubiFiltration π S).sub)
      (supportTensorHom (1 : H →* Equiv.Perm H) S) where
  inc q := sumIncl S q
  inc_star_self q P := (sumIncl_sumProj S q q P).trans (ite_eq_left rfl)
  inc_star_ne q q' h P := (sumIncl_sumProj S q q' P).trans (ite_eq_right h)
  total P := sum_sumProj_sumIncl S P

omit [CompactSpace X] [IsIsometricSMul H X] in
/-- **Lemma 6.1** on `L`: on a support category inside a compact subset of the lift of a
trivializing open set, `τ ⊗ −` acts on `L_n` as multiplication by `p = |H|`. -/
theorem map_supportTensorHom_tau [ContinuousConstSMul H X] (𝕃 : LowerLTheory) {W₀ K S : Set X}
    (hW₀ : IsOpen W₀) (hdisj : ∀ h : H, h ≠ 1 → Disjoint (h • W₀) W₀) (hK : IsCompact K)
    (hKW : K ⊆ ⋃ h : H, h • W₀) (hSK : S ⊆ K) (n : ℤ) :
    𝕃.map (supportTensorHom (π := π) (tauAction H) S) n =
      (Fintype.card H : AddMonoid.End (𝕃.L (supportKaroubiFiltration π S).sub n)) := by
  obtain ⟨e, he⟩ := exists_unitary_localTriv (π := π) hW₀ hdisj hK hKW hSK
  refine (𝕃.map_unitaryIso (Φ := supportTensorHom (tauAction H) S)
    (Ψ := supportTensorHom (1 : H →* Equiv.Perm H) S) ⟨e, he⟩ n).trans
    ((𝕃.map_finSum (isFinSum_trivial S) n).trans (AddMonoidHom.ext fun x ↦ ?_))
  erw [AddMonoid.End.natCast_apply]
  simp [𝕃.map_id]

omit [CompactSpace X] [IsIsometricSMul H X] [Fintype H] in
theorem pow_eq_zero_of_semiconj {M N : Type*} [AddCommGroup M] [AddCommGroup N] (E : M ≃+ N)
    {f : AddMonoid.End M} {g : AddMonoid.End N} (h : ∀ x, g (E x) = E (f x)) {s : ℕ}
    (hf : f ^ s = 0) : g ^ s = 0 := by
  have hsc : Function.Semiconj E f g := fun x ↦ (h x).symm
  refine AddMonoidHom.ext fun y ↦ ?_
  obtain ⟨x, rfl⟩ := E.surjective y
  have := hsc.iterate_right s x
  rw [← AddMonoid.End.coe_pow, ← AddMonoid.End.coe_pow, hf] at this
  exact this.symm.trans (map_zero E)

omit [CompactSpace X] [IsIsometricSMul H X] [Fintype H] in
theorem natSub_semiconj {M N : Type*} [AddCommGroup M] [AddCommGroup N] (E : M ≃+ N) (p : ℕ)
    {f : AddMonoid.End M} {g : AddMonoid.End N} (h : ∀ x, g (E x) = E (f x)) (x : M) :
    ((p : AddMonoid.End N) - g) (E x) = E (((p : AddMonoid.End M) - f) x) := by
  change p • E x - g (E x) = E (p • x - f x)
  rw [map_sub, map_nsmul, h]

variable (π) in
/-- **Lemma 6.2** (l.437–441) on `L`: if `X` is covered by `s` closed invariant pieces `T a`,
each in a compact subset of the lift `⋃ h, h • W₀ a` of a trivializing open set (the translates
of the open sheet `W₀ a` are disjoint), then `(p - τ ⊗ −) ^ s = 0` on `L_n(𝒜_G(X))`. -/
theorem lemma_6_2 [ContinuousConstSMul H X] (𝕃 : LowerLTheory) {s : ℕ} (hs : 0 < s)
    (T : Fin s → Set X) (hT : ∀ a, IsClosedInv H (T a)) (hcover : ⋃ a, T a = Set.univ)
    (W₀ : Fin s → Set X) (hW₀ : ∀ a, IsOpen (W₀ a))
    (hdisj : ∀ a, ∀ h : H, h ≠ 1 → Disjoint (h • W₀ a) (W₀ a))
    (hTW : ∀ a, T a ⊆ ⋃ h : H, h • W₀ a) (n : ℤ) :
    ((Fintype.card H : AddMonoid.End (𝕃.L (asymptoticInvCat π X) n)) -
      𝕃.mapEnd (tensorHom π X (tauAction H)) n) ^ s = 0 := by
  let top : ClosedInvariant H X := ⟨Set.univ, isClosed_univ, fun _ ↦ Set.smul_set_univ⟩
  have hX : IsLUB (Set.range fun a ↦ (⟨T a, hT a⟩ : ClosedInvariant H X)) top := by
    refine ⟨?_, fun U hU x _ ↦ ?_⟩
    · rintro _ ⟨a, rfl⟩
      exact Set.subset_univ (T a)
    · obtain ⟨a, ha⟩ := Set.mem_iUnion.mp (hcover.symm ▸ Set.mem_univ x : x ∈ ⋃ a, T a)
      exact hU ⟨a, rfl⟩ ha
  have h := (tensorNatEnd π (tauAction H) 𝕃).natSub_pow_eq_zero (Fintype.card H) hs _ hX
    (fun a S hS n ↦ map_supportTensorHom_tau 𝕃 (hW₀ a) (hdisj a) (hT a).1.isCompact (hTW a) hS n) n
  refine pow_eq_zero_of_semiconj (𝕃.mapIso (InvCat.subTopIso _ isSupported_univ) n)
    (natSub_semiconj _ _ fun x ↦ ?_) h
  change 𝕃.map _ n (𝕃.map _ n x) = 𝕃.map _ n (𝕃.map _ n x)
  erw [LowerLTheory.map_comp_apply, LowerLTheory.map_comp_apply, ← InvCat.subTopIso_hom_comp]

end Tensor

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.Domination
section _Consolidated_003

@[expose] public section

/-!
# Domination and Kar(U) models (lower L-theory model, module 14)

`blueprint/lower-L-construction.md` §3.2 (L1-iv), (L1-v) and §4 row 14, for a Karoubi filtration
`F : U ⊂ A`.

* `KaroubiFiltration.ContractibleMod p`: the Kar complex `(D, p)` of `A` is contractible in
  `Kar(A/U)`, i.e. `p ≃ e` for a Kar chain map `e` with components in `I_U`.  It follows from a
  null-homotopy of `[p]` in `A/U` (`contractibleMod_of_homotopy`).
* **Domination** (L1-iv): `exists_domination`.  If `(D, p)` (concentrated in `[lo, hi]`) is
  contractible modulo `U`, then it is `U`-dominated (`Domination`): there are a complex `K` with
  objects in `U`, a strict idempotent `q` of `K` concentrated in `[lo, hi]` and Kar maps
  `i : (D, p) ⟶ (K, q)`, `r : (K, q) ⟶ (D, p)` with `i r ≃ p`.  Here `K` is the `E`-part
  subcomplex of a cascade (`exists_cascade_absorb`) of the compressed complex `(D, p d)`
  absorbing `e`, `i = e` and `r = ι_K`.  The honest bounded case is
  `exists_domination_of_isZero`.
* **Kar(U) model** (L1-v): `Domination.nonempty_subModel`, `exists_subModel`.  BS01 in `U`
  (`KarSplitting.exists_splitting` in `F.sub`) splits the homotopy idempotent `r i` of `(K, q)`:
  `(D, p)` is Kar-homotopy equivalent to the image of a Kar complex `(X, e)` of `U`, `e` strict and
  concentrated in `[lo, hi]` (`SubModel`).
* **Symmetric version**: `SymPoincare.exists_sub`.  A Poincaré complex of `A` contractible modulo
  `U` is homotopy isometric to the image of a Poincaré complex of `F.sub` (transport along the
  Kar(U) model, `SymPoincare.transport`, and `FFLift.preimPoincare`).
* **Boundaries**: `contractibleMod_desusp_cone`, `contractibleMod_bd`.  The desuspended cone of a
  Kar map which is an equivalence in `Kar(A/U)` is contractible modulo `U` (five lemma
  `isKarEquiv_coneMap` against the cone of an identity, and `mapConeInv : Cone(Φj) ≅ Φ(Cone j)`).
  In particular for `∂C = Σ⁻¹Cone(φ)` of a complex whose `φ` is Poincaré modulo `U`:
  `SymComplex.exists_sub_boundary` gives the Kar(U) model of the boundary of the lifting pair.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

/-! ### Lifting along fully faithful functors -/

namespace FFLift

variable {V W : Type*} [Category V] [Preadditive V] [Category W] [Preadditive W]
  {Φ : V ⥤ W} [Φ.Additive] (hΦ : Φ.FullyFaithful) {X Y : ChainComplex V ℤ}

/-- The preimage of a chain map between images. -/
@[simps, implicit_reducible]
def preimH (g : (Φ.mapHomologicalComplex _).obj X ⟶ (Φ.mapHomologicalComplex _).obj Y) :
    X ⟶ Y where
  f n := hΦ.preimage (g.f n)
  comm' i j _ := hΦ.map_injective (by simpa using g.comm i j)

@[simp]
lemma map_preimH (g : (Φ.mapHomologicalComplex _).obj X ⟶ (Φ.mapHomologicalComplex _).obj Y) :
    (Φ.mapHomologicalComplex _).map (preimH hΦ g) = g := by
  ext n; simp

include hΦ in
lemma mapH_injective {f f' : X ⟶ Y}
    (h : (Φ.mapHomologicalComplex _).map f = (Φ.mapHomologicalComplex _).map f') : f = f' := by
  ext n; exact hΦ.map_injective (congrArg (fun x ↦ x.f n) h)

/-- The preimage of a homotopy between images. -/
def preimHomotopy {f f' : X ⟶ Y} (H : Homotopy ((Φ.mapHomologicalComplex _).map f)
    ((Φ.mapHomologicalComplex _).map f')) : Homotopy f f' where
  hom i j := hΦ.preimage (H.hom i j)
  zero i j h := hΦ.map_injective (by rw [hΦ.map_preimage, H.zero i j h, Φ.map_zero])
  comm i := hΦ.map_injective (by
    have := homotopy_comm H i (i - 1) (i + 1) (down_rel_pred i) (down_rel_succ i)
    rw [dNext_eq _ (down_rel_pred i), prevD_eq _ (down_rel_succ i)]
    simpa using this)

section Inv

variable {J : StrictInvolution V} {J' : StrictInvolution W} (Ψ : InvFunctor J J')
  (hΨ : Ψ.F.FullyFaithful) {N : ℤ}

@[simp]
lemma mapH_preimH {X Y : ChainComplex V ℤ} (g : Ψ.mapC X ⟶ Ψ.mapC Y) :
    Ψ.mapH (preimH hΨ g) = g :=
  map_preimH hΨ g

include hΨ in
lemma mapDual_injective {C D : ChainComplex V ℤ} {φ φ' : dualComplex J N C ⟶ D}
    (h : Ψ.mapDual φ = Ψ.mapDual φ') : φ = φ' := by
  ext r; exact hΨ.map_injective (by simpa using congrArg (fun x ↦ x.f r) h)

variable (X : ChainComplex V ℤ) (e : X ⟶ X)

@[reassoc]
lemma mapH_dualHom_comp_hom :
    Ψ.mapH (dualHom J N e) ≫ (Ψ.mapDualIso N X).hom =
      (Ψ.mapDualIso N X).hom ≫ dualHom J' N (Ψ.mapH e) := by
  rw [Ψ.dualHom_mapH]; simp

@[reassoc]
lemma inv_comp_mapH_dualHom :
    (Ψ.mapDualIso N X).inv ≫ Ψ.mapH (dualHom J N e) =
      dualHom J' N (Ψ.mapH e) ≫ (Ψ.mapDualIso N X).inv := by
  rw [Ψ.dualHom_mapH]; simp

variable {X} (φ : dualComplex J' N (Ψ.mapC X) ⟶ Ψ.mapC X)

/-- The preimage `Ψ⁻¹ φ : X^{N-*} ⟶ X` of a structure on the image. -/
abbrev preimDual : dualComplex J N X ⟶ X := preimH hΨ ((Ψ.mapDualIso N X).hom ≫ φ)

@[simp]
lemma mapDual_preimDual : Ψ.mapDual (preimDual Ψ hΨ φ) = φ := by
  rw [Ψ.mapDual_eq, preimDual, mapH_preimH, Iso.inv_hom_id_assoc]

/-- **The preimage of a Poincaré structure** on the image `Ψ(X, e)` of a Kar complex of `V` under
a fully faithful duality-preserving functor. -/
@[simps]
def preimPoincare (he : e ≫ e = e) (hs : SupportedIn e 0 N)
    (hkar : dualHom J' N (Ψ.mapH e) ≫ φ ≫ Ψ.mapH e = φ) (hsymm : IsStrictSymm J' N φ)
    (hP : IsPoincare J' N (Ψ.mapH e) φ) : SymPoincare J N where
  C := X
  p := e
  p_idem := he
  support := hs
  φ := preimDual Ψ hΨ φ
  φ_kar := mapH_injective hΨ (by
    simp only [Functor.map_comp, map_preimH, assoc, mapH_dualHom_comp_hom_assoc, hkar])
  symm := mapDual_injective Ψ hΨ (by
    rw [← Ψ.transposeHom_mapDual, mapDual_preimDual]; exact hsymm)
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := hP
    refine ⟨preimH hΨ (ψ ≫ (Ψ.mapDualIso N X).inv), mapH_injective hΨ ?_,
      ⟨preimHomotopy hΨ (homotopyCongr H₁ ?_ rfl)⟩,
      ⟨preimHomotopy hΨ (homotopyCongr ((H₂.compRight (Ψ.mapDualIso N X).inv).compLeft
        (Ψ.mapDualIso N X).hom) ?_ ?_)⟩⟩
    · simp only [Functor.map_comp, map_preimH, assoc, inv_comp_mapH_dualHom]
      rw [← assoc (Ψ.mapH e), ← assoc (Ψ.mapH e ≫ ψ), assoc (Ψ.mapH e), hψ]
    · simp
    · simp
    · rw [Ψ.dualHom_mapH]; simp

lemma map_preimPoincare_φ (he : e ≫ e = e) (hs : SupportedIn e 0 N)
    (hkar : dualHom J' N (Ψ.mapH e) ≫ φ ≫ Ψ.mapH e = φ) (hsymm : IsStrictSymm J' N φ)
    (hP : IsPoincare J' N (Ψ.mapH e) φ) :
    ((preimPoincare Ψ hΨ e φ he hs hkar hsymm hP).map Ψ).φ = φ := by
  simp only [preimPoincare_φ]
  exact mapDual_preimDual (Ψ := Ψ) (hΨ := hΨ) (φ := φ)

end Inv

end FFLift

/-! ### The cone of the image of a chain map -/

section MapCone

open homotopyCofiber

variable {V W : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V] [Category W]
  [Preadditive W] [HasBinaryBiproducts W] (Φ : V ⥤ W) [Φ.Additive] {B D B' D' : ChainComplex V ℤ}
  (j : B ⟶ D)

/-- The comparison `Cone(Φ j) ⟶ Φ(Cone j)` (an isomorphism, `isIso_mapConeInv`). -/
def mapConeInv : cone ((Φ.mapHomologicalComplex _).map j) ⟶
    (Φ.mapHomologicalComplex _).obj (cone j) :=
  desc _ ((Φ.mapHomologicalComplex _).map (inr j))
    (homotopyCongr (Φ.mapHomotopy (inrCompHomotopy j down_exists_rel)) (Functor.map_comp _ _ _)
      (Functor.map_zero _ _ _))

@[reassoc (attr := simp)]
lemma inlX_mapConeInv (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX ((Φ.mapHomologicalComplex _).map j) k i hk ≫ (mapConeInv Φ j).f i =
      Φ.map (inlX j k i hk) := by
  simp [mapConeInv, homotopyCongr, inrCompHomotopy_hom _ _ _ _ hk]

@[reassoc (attr := simp)]
lemma inrX_mapConeInv (i : ℤ) :
    inrX ((Φ.mapHomologicalComplex _).map j) i ≫ (mapConeInv Φ j).f i = Φ.map (inrX j i) := by
  simp [mapConeInv]

/-- The inverse components of `mapConeInv`. -/
def mapConeX (i : ℤ) : Φ.obj ((cone j).X i) ⟶ (cone ((Φ.mapHomologicalComplex _).map j)).X i :=
  Φ.map (fstX j i (i - 1) (down_rel_pred i)) ≫
      inlX ((Φ.mapHomologicalComplex _).map j) (i - 1) i (down_rel_pred i) +
    Φ.map (sndX j i) ≫ inrX ((Φ.mapHomologicalComplex _).map j) i

instance (i : ℤ) : IsIso ((mapConeInv Φ j).f i) := by
  refine ⟨mapConeX Φ j i, ?_, ?_⟩
  · apply ext_from_X ((Φ.mapHomologicalComplex _).map j) (i - 1) i (down_rel_pred i) <;>
      simp [mapConeX, ← Functor.map_comp_assoc]
  · simp only [mapConeX, add_comp, assoc, inlX_mapConeInv, inrX_mapConeInv,
      ← Functor.map_comp]
    rw [← Functor.map_add, ← cone.id_X j i (i - 1) (down_rel_pred i)]
    exact Φ.map_id _

instance isIso_mapConeInv : IsIso (mapConeInv Φ j) := Hom.isIso_of_components _

variable {j} {j' : B' ⟶ D'}

lemma coneMap_comp_mapConeInv {m : B ⟶ B'} {n : D ⟶ D'} (h : m ≫ j' = j ≫ n) :
    coneMap ((Φ.mapHomologicalComplex _).map m) ((Φ.mapHomologicalComplex _).map n)
        (by simp only [← Functor.map_comp, h]) ≫ mapConeInv Φ j' =
      mapConeInv Φ j ≫ (Φ.mapHomologicalComplex _).map (coneMap m n h) := by
  ext i
  apply ext_from_X ((Φ.mapHomologicalComplex _).map j) (i - 1) i (down_rel_pred i)
  · simp only [comp_f, inlX_coneMap_f_assoc, inlX_mapConeInv_assoc,
      Functor.mapHomologicalComplex_map_f, inlX_mapConeInv, ← Functor.map_comp, inlX_coneMap_f]
  · simp only [comp_f, inrX_coneMap_f_assoc, inrX_mapConeInv_assoc,
      Functor.mapHomologicalComplex_map_f, inrX_mapConeInv, ← Functor.map_comp, inrX_coneMap_f]

end MapCone

/-! ### Kar lemmas -/

section KarLemmas

variable {V : Type*} [Category V] [Preadditive V]

lemma coneMap_congr' [HasBinaryBiproducts V] {B D B' D' : ChainComplex V ℤ} {j : B ⟶ D}
    {j' : B' ⟶ D'} {m m' : B ⟶ B'} {n n' : D ⟶ D'} (h : m ≫ j' = j ≫ n) (h' : m' ≫ j' = j ≫ n')
    (hm : m = m') (hn : n = n') : coneMap m n h = coneMap m' n' h' := by
  subst hm hn; rfl

/-- A Kar complex Kar-equivalent to a contractible one is contractible. -/
lemma homotopy_zero_of_isKarEquiv {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y}
    {f : X ⟶ Y} (h : IsKarEquiv e e' f) (H : Homotopy e' 0) : Nonempty (Homotopy e 0) := by
  obtain ⟨g, hg, -, ⟨H₂⟩⟩ := h
  exact ⟨H₂.symm.trans (homotopyCongr ((Homotopy.refl f).comp (H.comp (Homotopy.refl (g ≫ e))))
    (by rw [hg]) (by simp))⟩

/-- Contractibility transfers along a strict isomorphism conjugating the idempotents. -/
def homotopyZeroOfIso {X Y : ChainComplex V ℤ} (a : X ⟶ Y) [IsIso a] {u : X ⟶ X} {v : Y ⟶ Y}
    (h : u ≫ a = a ≫ v) (H : Homotopy u 0) : Homotopy v 0 :=
  homotopyCongr ((Homotopy.refl (inv a)).comp (H.comp (Homotopy.refl a)))
    (by rw [h, IsIso.inv_hom_id_assoc]) (by simp)

/-- The cone of the identity of a Kar complex is contractible. -/
def coneIdHomotopy [HasBinaryBiproducts V] {C : ChainComplex V ℤ} {p : C ⟶ C} (hp : p ≫ p = p)
    (h : p ≫ p = p ≫ p) : Homotopy (coneMap (j := p) (j' := p) p p h) 0 :=
  homotopyCongr (coneNullHomotopy p p p) (coneMap_congr' _ _ hp hp) rfl

end KarLemmas

/-! ### Compressed complexes and indicator idempotents -/

section Compress

variable {V : Type*} [Category V] [Preadditive V] {D : ChainComplex V ℤ} (p : D ⟶ D)

/-- `(D, p d)`: the objects of `D` with the differential compressed by the chain map `p`. -/
@[simps, implicit_reducible]
def compressC : ChainComplex V ℤ where
  X := D.X
  d i j := p.f i ≫ D.d i j
  shape i j h := by rw [D.shape i j h, comp_zero]
  d_comp_d' i j k _ _ := by
    simp only [assoc]
    rw [← p.comm_assoc]
    simp

/-- `p d` vanishes unless both degrees lie in the support of `p`. -/
lemma p_f_comp_d_eq_zero {p : D ⟶ D} {lo hi : ℤ} (hs : SupportedIn p lo hi) {i j : ℤ}
    (h : ¬ (lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi)) : p.f i ≫ D.d i j = 0 := by
  by_cases hi' : lo ≤ i ∧ i ≤ hi
  · rw [p.comm, hs j (by omega), comp_zero]
  · rw [hs i (by omega), zero_comp]

/-- The idempotent `𝟙` in degrees `[lo, hi]` and `0` outside, for a complex whose differential
vanishes unless both degrees lie in `[lo, hi]`. -/
@[simps]
def degIndicator (K : ChainComplex V ℤ) (lo hi : ℤ)
    (hK : ∀ i j, ¬ (lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi) → K.d i j = 0) : K ⟶ K where
  f n := if lo ≤ n ∧ n ≤ hi then 𝟙 _ else 0
  comm' i j _ := by
    by_cases h : lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi
    · rw [ite_eq_left ⟨h.1, h.2.1⟩, ite_eq_left ⟨h.2.2.1, h.2.2.2⟩, id_comp, comp_id]
    · rw [hK i j h, comp_zero, zero_comp]

@[reassoc]
lemma degIndicator_idem (K : ChainComplex V ℤ) (lo hi : ℤ)
    (hK : ∀ i j, ¬ (lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi) → K.d i j = 0) :
    degIndicator K lo hi hK ≫ degIndicator K lo hi hK = degIndicator K lo hi hK := by
  ext n; simp only [comp_f, degIndicator_f]; split_ifs <;> simp

lemma supportedIn_degIndicator (K : ChainComplex V ℤ) (lo hi : ℤ)
    (hK : ∀ i j, ¬ (lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi) → K.d i j = 0) :
    SupportedIn (degIndicator K lo hi hK) lo hi := fun r hr ↦ by
  rw [degIndicator_f, ite_eq_right (by omega)]

variable {p} (hp : p ≫ p = p)
include hp

/-- `p : D ⟶ (D, p d)`. -/
@[simps]
def toCompress : D ⟶ compressC p where
  f n := p.f n
  comm' i j _ := by rw [compressC_d, idem_f_assoc hp, p.comm]

/-- `p : (D, p d) ⟶ D`. -/
@[simps]
def fromCompress : compressC p ⟶ D where
  f n := p.f n
  comm' i j _ := by simp only [compressC_d, assoc, ← p.comm, idem_f_assoc hp]

@[reassoc (attr := simp)]
lemma p_comp_toCompress : p ≫ toCompress hp = toCompress hp := by ext n; simp [idem_f hp]

@[reassoc (attr := simp)]
lemma fromCompress_comp_p : fromCompress hp ≫ p = fromCompress hp := by ext n; simp [idem_f hp]

@[reassoc (attr := simp)]
lemma toCompress_comp_fromCompress : toCompress hp ≫ fromCompress hp = p := by
  ext n; simp [idem_f hp]

end Compress

/-! ### Contractibility modulo `U` and domination -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A)

/-- The inclusion `U → A` as a duality-preserving functor. -/
abbrev inclI : InvFunctor F.sub.inv A.inv := F.incl

/-- The projection `A → A/U` as a duality-preserving functor. -/
abbrev projI : InvFunctor A.inv F.quot.inv := F.proj

/-- The inclusion `U → A` is fully faithful. -/
def inclI_ff : F.inclI.F.FullyFaithful := F.U.fullyFaithfulι

/-- The Kar complex `(D, p)` of `A` is **contractible modulo `U`** (contractible in `Kar(A/U)`):
`p` is homotopic to a Kar chain map `e = p e p` with components in `I_U`. -/
def ContractibleMod {D : ChainComplex A ℤ} (p : D ⟶ D) : Prop :=
  ∃ e : D ⟶ D, p ≫ e ≫ p = e ∧ (∀ r, FactorsThrough F.U (e.f r)) ∧ Nonempty (Homotopy e p)

variable {F}

/-- A null-homotopy of `[p]` in `A/U` makes `(D, p)` contractible modulo `U`: lift the
null-homotopy `h̄` to `h̃`; then `p - (dh̃ + h̃d)` has components in `I_U`. -/
theorem contractibleMod_of_homotopy {D : ChainComplex A ℤ} {p : D ⟶ D} (hp : p ≫ p = p)
    (H : Homotopy (F.projI.mapH p) 0) : F.ContractibleMod p := by
  let h : ∀ i j, D.X i ⟶ D.X j := fun i j ↦ F.liftQuotHom (H.hom i j)
  have hz : ∀ i j, ¬ (ComplexShape.down ℤ).Rel j i → h i j = 0 :=
    fun i j hij ↦ F.liftQuotHom_zero (H.zero i j hij)
  let e₀ := p - Homotopy.nullHomotopicMap h
  have H₀ : Homotopy e₀ p := (Homotopy.equivSubZero.symm (homotopyCongr
    (Homotopy.nullHomotopy h hz) (sub_sub_cancel _ _).symm rfl)).symm
  have hU : ∀ r, FactorsThrough F.U (e₀.f r) := fun r ↦ by
    have h₁ := homotopy_comm H r (r - 1) (r + 1) (down_rel_pred r) (down_rel_succ r)
    have h₂ := Homotopy.nullHomotopicMap_f (down_rel_succ r) (down_rel_pred r) h
    simp only [Functor.mapHomologicalComplex_map_f, Functor.mapHomologicalComplex_obj_d,
      zero_f, add_zero] at h₁
    have key : F.proj.F.map (p.f r) = F.proj.F.map ((Homotopy.nullHomotopicMap h).f r) := by
      rw [h₂, Functor.map_add, Functor.map_comp, Functor.map_comp, map_liftQuotHom,
        map_liftQuotHom]
      exact h₁
    simpa [e₀] using (F.proj_map_eq_iff _ _).mp key
  refine ⟨p ≫ e₀ ≫ p, by simp only [assoc, hp, reassoc_of% hp], fun r ↦ ?_,
    ⟨homotopyCongr ((H₀.compRight p).compLeft p) rfl (by simp [hp])⟩⟩
  rw [comp_f, comp_f, ← assoc]
  exact ((hU r).comp_left _).comp_right _

/-- Contractibility modulo `U` is preserved by desuspension. -/
lemma ContractibleMod.desusp {D : ChainComplex A ℤ} {p : D ⟶ D} (h : F.ContractibleMod p) :
    F.ContractibleMod (desuspMap p) := by
  obtain ⟨e, he, hU, ⟨H⟩⟩ := h
  exact ⟨desuspMap e, by rw [← desuspMap_comp, ← desuspMap_comp, he], fun r ↦ hU (r + 1),
    ⟨homotopyCongr (desuspHomotopy H) rfl rfl⟩⟩

variable (F)

/-- A **`U`-domination** of the Kar complex `(D, p)` in degrees `[lo, hi]`: a complex `K` with
objects in `U`, a strict idempotent `q` of `K` concentrated in `[lo, hi]` and Kar maps
`i : (D, p) ⟶ (K, q)`, `r : (K, q) ⟶ (D, p)` with `i r ≃ p`. -/
structure Domination {D : ChainComplex A ℤ} (p : D ⟶ D) (lo hi : ℤ) where
  K : ChainComplex A ℤ
  mem : ∀ n, F.U (K.X n)
  q : K ⟶ K
  q_idem : q ≫ q = q
  support : SupportedIn q lo hi
  i : D ⟶ K
  r : K ⟶ D
  i_kar : p ≫ i ≫ q = i
  r_kar : q ≫ r ≫ p = r
  ir : Homotopy (i ≫ r) p

variable {F}

/-- **Domination** (plan (L1-iv)): a Kar complex concentrated in `[lo, hi]` which is contractible
modulo `U` is `U`-dominated.  With `p ≃ e`, `e ∈ I_U`, a downward cascade of the compressed
complex `(D, p d)` (bounded above by `hi`) gives the `U`-subcomplex `K` absorbing `e`
(`exists_cascade_absorb`); `i = e` (through `K`), `r = ι_K`, so `i r = e ≃ p`. -/
theorem exists_domination {D : ChainComplex A ℤ} {p : D ⟶ D} (hp : p ≫ p = p) {lo hi : ℤ}
    (hs : SupportedIn p lo hi) (hc : F.ContractibleMod p) : Nonempty (F.Domination p lo hi) := by
  obtain ⟨e, he, heU, ⟨H⟩⟩ := hc
  have hpe : p ≫ e = e := kar_left hp he
  let ec : compressC p ⟶ compressC p := fromCompress hp ≫ e ≫ toCompress hp
  have hec : ∀ n, ec.f n = e.f n := fun n ↦ by
    have := congrArg (fun x ↦ x.f n) he
    simp only [HomologicalComplex.comp_f] at this
    exact this
  obtain ⟨c, hc⟩ := F.exists_cascade_absorb hi
    (fun i j h ↦ by simp [hs i (Or.inr h)]) ec (fun r ↦ by rw [hec]; exact heU r)
  have hK : ∀ i j, ¬ (lo ≤ i ∧ i ≤ hi ∧ lo ≤ j ∧ j ≤ hi) → c.ePart.d i j = 0 :=
    fun i j h ↦ by simp [p_f_comp_d_eq_zero hs h]
  let q := degIndicator c.ePart lo hi hK
  have hq : q ≫ q = q := degIndicator_idem _ _ _ _
  have hfq : c.factor ec hc ≫ q = c.factor ec hc := by
    ext n
    simp only [comp_f, degIndicator_f, q]
    split_ifs with h
    · rw [comp_id]
    · rw [comp_zero, Cascade.factor_f, hec, ← hpe, comp_f, hs n (by omega), zero_comp,
        zero_comp]
  have hir : (toCompress hp ≫ c.factor ec hc) ≫ q ≫ c.ι ≫ fromCompress hp = e := by
    simp only [assoc]
    rw [reassoc_of% hfq, Cascade.factor_ι_assoc]
    simp [ec, he]
  exact ⟨{ K := c.ePart
           mem := c.ePart_mem
           q := q
           q_idem := hq
           support := supportedIn_degIndicator _ _ _ _
           i := toCompress hp ≫ c.factor ec hc
           r := q ≫ c.ι ≫ fromCompress hp
           i_kar := by rw [assoc, hfq, p_comp_toCompress_assoc]
           r_kar := by simp only [assoc, fromCompress_comp_p, reassoc_of% hq]
           ir := (Homotopy.ofEq hir).trans H }⟩

/-- **Domination of an honest bounded complex** (plan (L1-iv)): if `D` vanishes outside
`[lo, hi]` and its identity is null-homotopic in `A/U`, there are a complex `K` of `U`-objects
(with an idempotent concentrated in `[lo, hi]`) and chain maps `D ⟶ K ⟶ D` composing to a map
homotopic to `𝟙`. -/
theorem exists_domination_of_isZero {D : ChainComplex A ℤ} {lo hi : ℤ}
    (hD : ∀ r, r < lo ∨ hi < r → IsZero (D.X r)) (H : Homotopy (𝟙 (F.projI.mapC D)) 0) :
    Nonempty (F.Domination (𝟙 D) lo hi) :=
  exists_domination (by simp) (fun r hr ↦ (hD r hr).eq_of_src _ _)
    (contractibleMod_of_homotopy (by simp)
      (homotopyCongr H ((F.projI.F.mapHomologicalComplex _).map_id D).symm rfl))

/-! ### The Kar(U) model -/

/-- A complex with objects in `U` as a complex of `U`. -/
@[simps, implicit_reducible]
def liftSubC (K : ChainComplex A ℤ) (h : ∀ n, F.U (K.X n)) : ChainComplex F.sub ℤ where
  X n := ⟨K.X n, h n⟩
  d i j := ObjectProperty.homMk (K.d i j)
  shape i j hij := F.U.fullyFaithfulι.map_injective (by
    rw [Functor.map_zero]; simp [K.shape i j hij])
  d_comp_d' i j k _ _ := F.U.fullyFaithfulι.map_injective (by
    rw [Functor.map_zero, Functor.map_comp]; simp)

variable (F) in
/-- A **Kar(U) model** of the Kar complex `(D, p)`: a complex `X` of `U` with a strict idempotent
`e` concentrated in `[lo, hi]`, and a Kar homotopy equivalence `(D, p) ≃ (X, e)` in `A`. -/
structure SubModel {D : ChainComplex A ℤ} (p : D ⟶ D) (lo hi : ℤ) where
  X : ChainComplex F.sub ℤ
  e : X ⟶ X
  e_idem : e ≫ e = e
  support : SupportedIn e lo hi
  equiv : KarHtpyEquiv p (F.inclI.mapH e)

/-- **Kar(U) model** (plan (L1-v)): BS01 in `F.sub` (`KarSplitting.exists_splitting`) splits the
homotopy idempotent `r i` of the dominating complex `(K, q)` through a Kar complex `(X, e)` of
`U` with `e` strict; then `(D, p) ≃ (X, e)` via `i ρ`, `ι r`. -/
theorem Domination.nonempty_subModel {D : ChainComplex A ℤ} {p : D ⟶ D} (hp : p ≫ p = p)
    {lo hi : ℤ} (dom : F.Domination p lo hi) : Nonempty (F.SubModel p lo hi) := by
  have hΦ := F.inclI_ff
  let K' := liftSubC dom.K dom.mem
  let q' : K' ⟶ K' := FFLift.preimH hΦ dom.q
  let E' : K' ⟶ K' := FFLift.preimH hΦ (dom.r ≫ dom.i)
  have hpi : p ≫ dom.i = dom.i := kar_left hp dom.i_kar
  have hiq : dom.i ≫ dom.q = dom.i := kar_right dom.q_idem dom.i_kar
  have hqr : dom.q ≫ dom.r = dom.r := kar_left dom.q_idem dom.r_kar
  have hrp : dom.r ≫ p = dom.r := kar_right hp dom.r_kar
  have hq' : q' ≫ q' = q' := FFLift.mapH_injective hΦ (by simp [q', dom.q_idem])
  have hE' : q' ≫ E' ≫ q' = E' := FFLift.mapH_injective hΦ (by
    simp only [Functor.map_comp, FFLift.map_preimH, q', E', assoc, hiq, reassoc_of% hqr])
  have idem' : Homotopy (E' ≫ E') E' := FFLift.preimHomotopy hΦ (homotopyCongr
    ((Homotopy.refl dom.r).comp (dom.ir.comp (Homotopy.refl dom.i)))
    (by simp [E']) (by simp [E', reassoc_of% hrp]))
  have hs' : SupportedIn q' lo hi := fun r hr ↦ hΦ.map_injective (by
    rw [Functor.map_zero]; exact (hΦ.map_preimage (X := K'.X r) (Y := K'.X r) (dom.q.f r)).trans
      (dom.support r hr))
  obtain ⟨S, hS⟩ := KarSplitting.exists_splitting hq' hE' idem' hs'
  have hmE : F.inclI.mapH E' = dom.r ≫ dom.i := FFLift.map_preimH hΦ _
  let T : Homotopy (S.ι ≫ E' ≫ S.r) S.e :=
    ((Homotopy.refl S.ι).comp (S.rι.symm.comp (Homotopy.refl S.r))).trans
      (homotopyCongr (S.ιr.comp S.ιr) (by simp) S.e_idem)
  exact ⟨{ X := S.D
           e := S.e
           e_idem := S.e_idem
           support := hS
           equiv :=
            { f := dom.i ≫ F.inclI.mapH S.r
              g := F.inclI.mapH S.ι ≫ dom.r
              pf := by rw [reassoc_of% hpi]
              fp := by rw [assoc, ← Functor.map_comp, S.r_e]
              pg := by rw [← assoc, ← Functor.map_comp, S.e_ι]
              gp := by rw [assoc, hrp]
              fg := homotopyCongr (((Homotopy.refl dom.i).comp
                  ((F.inclI.F.mapHomotopy S.rι).comp (Homotopy.refl dom.r))).trans
                  (homotopyCongr (dom.ir.comp dom.ir) (by simp [hmE]) hp))
                (by simp) rfl
              gf := homotopyCongr (F.inclI.F.mapHomotopy T) (by simp [hmE]) rfl } }⟩

/-- **Kar(U) model** of a Kar complex contractible modulo `U` (plan (L1-iv)+(L1-v)). -/
theorem exists_subModel {D : ChainComplex A ℤ} {p : D ⟶ D} (hp : p ≫ p = p) {lo hi : ℤ}
    (hs : SupportedIn p lo hi) (hc : F.ContractibleMod p) : Nonempty (F.SubModel p lo hi) :=
  (exists_domination hp hs hc).elim fun dom ↦ dom.nonempty_subModel hp

/-! ### The symmetric version -/

variable {N : ℤ}

/-- **Transport to Kar(U)**: a Poincaré complex `P` of `A` which is contractible modulo `U` is
homotopy isometric to the image of a Poincaré complex `Q` of `U`.  `Q` is the transport of `P`
along its Kar(U) model (`SymPoincare.transport`), pulled back along the fully faithful
inclusion (`FFLift.preimPoincare`). -/
theorem _root_.HSFormal.LTheory.SymPoincare.exists_sub (P : SymPoincare A.inv N)
    (hc : F.ContractibleMod P.p) :
    ∃ Q : SymPoincare F.sub.inv N, Nonempty (SymPoincare.HomotopyIsometry P (Q.map F.inclI)) := by
  obtain ⟨M⟩ := KaroubiFiltration.exists_subModel P.p_idem P.support hc
  have hp' : F.inclI.mapH M.e ≫ F.inclI.mapH M.e = F.inclI.mapH M.e := by
    rw [← Functor.map_comp, M.e_idem]
  have hs' : SupportedIn (F.inclI.mapH M.e) 0 N := fun r hr ↦ by
    change F.inclI.F.map (M.e.f r) = 0
    rw [M.support r hr, Functor.map_zero]
  let P' := P.transport hp' hs' M.equiv
  refine ⟨FFLift.preimPoincare F.inclI F.inclI_ff M.e P'.φ M.e_idem M.support P'.φ_kar P'.symm
    P'.poincare, ⟨(P.transportIsometry hp' hs' M.equiv).trans
      (SymPoincare.HomotopyIsometry.ofIso (Iso.refl _)
        ((Category.id_comp _).trans (Category.comp_id _).symm) ?_)⟩⟩
  rw [FFLift.map_preimPoincare_φ]
  simp [P']
  erw [dualHom_id, Category.id_comp, Category.comp_id]

/-! ### Boundaries: cones of equivalences modulo `U` -/

/-- **The cone of an equivalence modulo `U` is contractible modulo `U`.**  If the Kar map
`j : (B, p_B) ⟶ (D, p_D)` becomes a Kar homotopy equivalence in `A/U`, then
`Σ⁻¹Cone(j)` (with idempotent `Σ⁻¹(p_B ⊕ p_D)`) is contractible modulo `U`: in `Kar(A/U)` the
five lemma (`isKarEquiv_coneMap`) compares `Cone(j)` with the contractible `Cone(p_D)`. -/
theorem contractibleMod_desusp_cone {B D : ChainComplex A ℤ} {j : B ⟶ D} {pB : B ⟶ B}
    {pD : D ⟶ D} (hB : pB ≫ pB = pB) (hD : pD ≫ pD = pD) (hj : pB ≫ j ≫ pD = j)
    (h : IsKarEquiv (F.projI.mapH pB) (F.projI.mapH pD) (F.projI.mapH j)) :
    F.ContractibleMod (desuspMap (coneMap pB pD (comm_of_kar hB hD hj))) := by
  have hB' : F.projI.mapH pB ≫ F.projI.mapH pB = F.projI.mapH pB := by
    rw [← Functor.map_comp, hB]
  have hD' : F.projI.mapH pD ≫ F.projI.mapH pD = F.projI.mapH pD := by
    rw [← Functor.map_comp, hD]
  have hj' : F.projI.mapH pB ≫ F.projI.mapH j ≫ F.projI.mapH pD = F.projI.mapH j := by
    rw [← Functor.map_comp, ← Functor.map_comp, hj]
  have hDD : F.projI.mapH pD ≫ F.projI.mapH pD ≫ F.projI.mapH pD = F.projI.mapH pD := by
    rw [hD', hD']
  have en : IsKarEquiv (F.projI.mapH pD) (F.projI.mapH pD) (F.projI.mapH pD) :=
    ⟨F.projI.mapH pD, hDD, ⟨Homotopy.ofEq hD'⟩, ⟨Homotopy.ofEq hD'⟩⟩
  have K := isKarEquiv_coneMap hB' hD' hD' hD' hj' hDD hj' hDD rfl h en
  obtain ⟨H⟩ := homotopy_zero_of_isKarEquiv K (coneIdHomotopy hD' _)
  have hc := coneMap_comp_mapConeInv F.proj.F (j := j) (j' := j) (m := pB) (n := pD)
    (comm_of_kar hB hD hj)
  have H' : Homotopy (F.projI.mapH (coneMap pB pD (comm_of_kar hB hD hj))) 0 :=
    homotopyZeroOfIso (mapConeInv F.proj.F j) hc H
  exact (contractibleMod_of_homotopy (coneMap_idem (comm_of_kar hB hD hj) hB hD) H').desusp

/-- `φ : C^{N+1-*} ⟶ C` Poincaré in `Kar(A/U)` as a Kar equivalence of images. -/
lemma isKarEquiv_mapH_of_isPoincare {C : ChainComplex A ℤ} {p : C ⟶ C}
    {φ : dualComplex A.inv N C ⟶ C}
    (h : IsPoincare F.quot.inv N (F.projI.mapH p) (F.projI.mapDual φ)) :
    IsKarEquiv (F.projI.mapH (dualHom A.inv N p)) (F.projI.mapH p) (F.projI.mapH φ) := by
  have h' := (isPoincare_iff.mp h).conjIso (F.projI.mapDualIso N C).symm
  have e₁ : (F.projI.mapDualIso N C).symm.inv ≫ dualHom F.quot.inv N (F.projI.mapH p) ≫
      (F.projI.mapDualIso N C).symm.hom = F.projI.mapH (dualHom A.inv N p) := by
    rw [F.projI.dualHom_mapH]; simp
  have e₂ : (F.projI.mapDualIso N C).symm.inv ≫ F.projI.mapDual φ = F.projI.mapH φ := by
    rw [F.projI.mapDual_eq]; simp
  rwa [e₁, e₂] at h'

/-- **The boundary `∂C = Σ⁻¹Cone(φ)` is contractible modulo `U`** if `φ : (C^{N+1-*}, p^*) ⟶
(C, p)` is Poincaré in `Kar(A/U)` (plan (L1-iii)); the idempotent is `SymComplex.bdP`. -/
theorem contractibleMod_bd {C : ChainComplex A ℤ} {p : C ⟶ C} (hp : p ≫ p = p)
    {φ : dualComplex A.inv (N + 1) C ⟶ C} (hφ : dualHom A.inv (N + 1) p ≫ φ ≫ p = φ)
    (hc : dualHom A.inv (N + 1) p ≫ φ = φ ≫ p)
    (h : IsPoincare F.quot.inv (N + 1) (F.projI.mapH p) (F.projI.mapDual φ)) :
    F.ContractibleMod (desuspMap (coneMap (dualHom A.inv (N + 1) p) p hc)) :=
  contractibleMod_desusp_cone (dualHom_idem hp) hp hφ (isKarEquiv_mapH_of_isPoincare h)

/-- **The boundary of the lifting pair lies in `Kar(U)`** (plan §3 (L1-iii)–(L1-v): "domination
plus BS01 puts the boundary in Kar(U)").  Let `(C, p, φ)` be an `(N+1)`-dimensional strictly
symmetric complex of `A` (`p` in `[1, N+1]`) whose `φ` is Poincaré in `Kar(A/U)`.  Then its
boundary `∂C = Σ⁻¹Cone(φ)` (`SymComplex.boundary`) is homotopy isometric to the image of an
`N`-dimensional Poincaré complex of `U`. -/
theorem _root_.HSFormal.LTheory.SymComplex.exists_sub_boundary (X : SymComplex A.inv (N + 1))
    (h : SupportedIn X.p 1 (N + 1))
    (hX : IsPoincare F.quot.inv (N + 1) (F.projI.mapH X.p) (F.projI.mapDual X.φ)) :
    ∃ Q : SymPoincare F.sub.inv N,
      Nonempty (SymPoincare.HomotopyIsometry (X.boundary h) (Q.map F.inclI)) :=
  SymPoincare.exists_sub _ (KaroubiFiltration.contractibleMod_bd X.p_idem X.φ_kar X.comm hX)

end KaroubiFiltration

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.CutBoundary
section _Consolidated_004

@[expose] public section

/-!
# The lower cut pair of a free Poincaré complex over `C_ℤ(A)`, with window boundary

Lower L-theory model, module 22 (`DecBij`), part 4: algebraic transversality for honest free
complexes, the half that does not need the line complex or triads.

Let `P = (C, 1, φ)` be an `(N+1)`-dimensional Poincaré complex over `C_ℤ(A)` with identity Kar
idempotent (so `C` vanishes outside `[0, N+1]`), and `D` cut data (`CZ.CutData`: propagation bound
`b`, thresholds `t_{r-1} + b ≤ t_r`).  Let `T = C|_{(-∞, t_*)}` be the lower Thom complex with
`θ = q^* φ q` (`CutData.thom`).

* **Connectivity at the ends** (`SymComplex.bdSec`, `SymComplex.bdRet`).  If
  `σ₁ θ_0 + σ₂ d = 1` on `T_0` (a splitting of `(θ_0, d) : T^{N+1} ⊕ T_1 ⟶ T_0`), then
  `ρ = -(σ₁, σ₂)` is a section of `d : ∂T_0 ⟶ ∂T_{-1}` (`bdSec_d`); transporting its dual
  along the chain isomorphism `∂φ₀ = bdSwap` gives a retraction of `d : ∂T_{N+1} ⟶ ∂T_N`
  (`d_bdRet`).  For the Thom complex, `σ₁ = ι_E ψ_0 π_E`, `σ₂ = -ι_E H_{0,1} π_E` come from the
  Poincaré inverse `ψ` of `P` and a homotopy `H : ψ φ ≃ 1` (`CutData.Sec`), using that `ψ_0` and
  `H_{0,1}` have propagation `≤ b` and `t_0 + b ≤ t_1, t_{N+1}` (`CutData.sec_eq`).
* **The truncated boundary** (`CutData.truncIdem`): cancelling these two elementary pairs
  (`KarCancel`) turns the boundary idempotent `p_∂ = 1` of `∂T` (supported in `[-1, N+1]`) into a
  Kar homotopy equivalent idempotent supported in `[0, N]` (`truncIdem_support`).
* **The lower pair** `CutData.lowerPair`: Ranicki's boundary pair `(∂T ⟶ T^{N+1-*}, (0, ∂φ))`
  transported along this truncation (`SymComplex.boundaryPairOf`), an `(N+1)`-dimensional
  Poincaré pair over `C_ℤ(A)` all of whose chain objects (interior and boundary) lie in the
  negative half-line (`lowerPair_D_negHalf`, `lowerPair_bd_negHalf`).
* **Window boundary** (`CutData.exists_lowerPair_window`): the boundary of the lower pair is
  homotopy isometric to the image of an `N`-dimensional Poincaré complex over the bounded
  category `C_ℤ^{bdd}(A)` (equivalently over `A`, `Lconc.czBddEquiv`): `∂T` is contractible modulo
  bounded objects because `θ` is Poincaré modulo bounded objects (`thom_isPoincare_mod`), so
  domination plus the Balmer–Schlichting splitting (`SymPoincare.exists_sub`) give a Kar model.
* `CZ.exists_lowerPair`: the unconditional statement for every honest free `P` (bounds and
  thresholds `t_r = r b` are chosen).

**Blueprint check.** The blueprint's "common boundary `∂P` concentrated in a bounded window
(hence a complex over `B`)" is only correct for *Kar* (projective) complexes: the boundary of a
cut of a free complex is Kar homotopy equivalent to a window complex whose projective class is
the image of the torsion of `φ` in `K₀(Kar A)` (nonzero in general at level `0`), so it cannot
in general be taken free.  This is harmless since `Lconc A N` is `L^p`.  Moreover, Ranicki's
boundary of a Thom complex in `[0, N+1]` lives in `[-1, N+1]`; the truncation above (which uses
the Poincaré inverse of `P`) is needed even to state it as a `SymPoincare`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] CZ.cut CZ.diagSplitting

/-! ### Sections at the two ends of the boundary -/

namespace SymComplex

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {J : StrictInvolution V} {N : ℤ} (X : SymComplex J (N + 1))

/-- The section `ρ = -(σ₁, σ₂) : ∂C_{-1} = C_0 ⟶ ∂C_0 = C^{N+1} ⊕ C_1` of `d`, from a splitting
`σ₁ φ_0 + σ₂ d = 1` of `(φ_0, d)`. -/
def bdSec (σ₁ : X.C.X 0 ⟶ (dualComplex J (N + 1) X.C).X 0) (σ₂ : X.C.X 0 ⟶ X.C.X 1) :
    X.bdC.X (-1) ⟶ X.bdC.X 0 :=
  -(sndX X.φ 0 ≫ (σ₁ ≫ inlX X.φ 0 1 (by simp) + σ₂ ≫ inrX X.φ 1))

lemma bdSec_d {σ₁ : X.C.X 0 ⟶ (dualComplex J (N + 1) X.C).X 0} {σ₂ : X.C.X 0 ⟶ X.C.X 1}
    (hσ : σ₁ ≫ X.φ.f 0 + σ₂ ≫ X.C.d 1 0 = 𝟙 _)
    (hz : IsZero ((dualComplex J (N + 1) X.C).X (-1))) :
    X.bdSec σ₁ σ₂ ≫ X.bdC.d 0 (-1) = 𝟙 _ := by
  change (-(sndX X.φ 0 ≫ (σ₁ ≫ inlX X.φ 0 1 (by simp) + σ₂ ≫ inrX X.φ 1))) ≫
    (-(cone X.φ).d 1 0) = 𝟙 ((cone X.φ).X 0)
  have hl : inlX X.φ (-1) 0 (by simp) = 0 := hz.eq_of_src _ _
  rw [Preadditive.neg_comp_neg, cone.id_X X.φ 0 (-1) (by simp), hl, comp_zero]
  simp only [homotopyCofiber_d, assoc, add_comp, comp_add,
    inlX_d X.φ 1 0 (-1) (by simp) (by simp), inrX_d, hl, comp_zero, neg_zero, zero_add]
  rw [← comp_add, ← assoc σ₁, ← assoc σ₂, ← add_comp, hσ, id_comp]

/-- The retraction `τ : ∂C_N ⟶ ∂C_{N+1}` of `d`: the dual of a section `ρ` of
`d : ∂C_0 ⟶ ∂C_{-1}`, transported along the chain isomorphism `∂φ₀ : ∂C^{N-*} ≅ ∂C`. -/
def bdRet (ρ : X.bdC.X (-1) ⟶ X.bdC.X 0) : X.bdC.X N ⟶ X.bdC.X (N + 1) :=
  (inv X.bdSwap).f N ≫ ((N + 1).negOnePow • J.star
    ((X.bdC.XIsoOfEq (by omega : N - (N + 1) = -1)).hom ≫ ρ ≫
      (X.bdC.XIsoOfEq (by omega : 0 = N - N)).hom)) ≫ X.bdSwap.f (N + 1)

lemma d_bdRet {ρ : X.bdC.X (-1) ⟶ X.bdC.X 0} (hρ : ρ ≫ X.bdC.d 0 (-1) = 𝟙 _) :
    X.bdC.d (N + 1) N ≫ X.bdRet ρ = 𝟙 _ := by
  have hρ' : ((X.bdC.XIsoOfEq (by omega : N - (N + 1) = -1)).hom ≫ ρ ≫
      (X.bdC.XIsoOfEq (by omega : 0 = N - N)).hom) ≫ X.bdC.d (N - N) (N - (N + 1)) = 𝟙 _ := by
    rw [assoc, assoc, HomologicalComplex.XIsoOfEq_hom_comp_d,
      ← HomologicalComplex.d_comp_XIsoOfEq_hom X.bdC (show (-1 : ℤ) = N - (N + 1) by omega),
      reassoc_of% hρ]
    simp
  have h₁ : X.bdC.d (N + 1) N ≫ (inv X.bdSwap).f N =
      (inv X.bdSwap).f (N + 1) ≫ (dualComplex J N X.bdC).d (N + 1) N :=
    ((inv X.bdSwap).comm (N + 1) N).symm
  rw [bdRet, ← assoc, h₁, assoc, ← assoc ((dualComplex J N X.bdC).d (N + 1) N), dualComplex_d,
    Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, Int.units_mul_self, one_smul,
    ← J.star_comp, hρ', J.star_id]
  erw [id_comp]
  rw [← comp_f, IsIso.inv_hom_id, id_f]

end SymComplex

/-! ### Contractibility modulo `U` passes to smaller idempotents -/

lemma KaroubiFiltration.contractibleMod_of_le {A' : InvCat} {F : KaroubiFiltration A'}
    {D : ChainComplex A' ℤ} {p q : D ⟶ D} (h : F.ContractibleMod p) (hq : q ≫ q = q)
    (hqp : q ≫ p = q) : F.ContractibleMod q := by
  obtain ⟨e, -, heU, ⟨H⟩⟩ := h
  refine ⟨q ≫ e ≫ q, by simp only [assoc, hq, reassoc_of% hq], fun r ↦ ?_,
    ⟨homotopyCongr ((H.compRight q).compLeft q) rfl (by rw [reassoc_of% hqp, hq])⟩⟩
  rw [comp_f, comp_f, ← assoc]
  exact ((heU r).comp_left _).comp_right _

/-! ### Honest free complexes and their lower Thom complexes -/

namespace CZ

variable {A : InvCat} {N : ℤ}

lemma isZero_obj_of_isZero {X : A.cz} (h : IsZero X) (v : ℤ) : IsZero (X.obj v) := by
  rw [IsZero.iff_id_eq_zero, ← id_apply_self, h.eq_of_src (𝟙 X) 0, zero_apply]

lemma isZero_cut_E_of_isZero {X : A.cz} (h : IsZero X) (p : ℤ → Prop) [DecidablePred p] :
    IsZero (cut X p).E :=
  isZero_of_forall fun v ↦ by
    change IsZero (if p v then splitE (X.obj v) else splitU (X.obj v)).E
    split_ifs
    · exact isZero_obj_of_isZero h v
    · exact isZero_zero A

/-- A Poincaré complex with identity Kar idempotent vanishes outside `[0, N+1]`. -/
lemma isZero_X_of_p_eq_id {P : SymPoincare A.cz.inv (N + 1)} (hp : P.p = 𝟙 _) {r : ℤ}
    (hr : r < 0 ∨ N + 1 < r) : IsZero (P.C.X r) := by
  rw [IsZero.iff_id_eq_zero, ← HomologicalComplex.id_f, ← hp]
  exact P.support r hr

/-- Propagation bounds for a family of morphisms vanishing outside a finite set. -/
lemma exists_bound_family {X Y : ℤ → A.cz} (f : ∀ r, X r ⟶ Y r) (S : Finset ℤ)
    (h : ∀ r ∉ S, f r = 0) : ∃ b : ℕ, ∀ r, PropLE (f r).1 b := by
  refine ⟨S.sup fun r ↦ Classical.choose (exists_propLE (f r)), fun r ↦ ?_⟩
  by_cases hr : r ∈ S
  · exact (Classical.choose_spec (exists_propLE (f r))).mono
      (Finset.le_sup (f := fun r ↦ Classical.choose (exists_propLE (f r))) hr)
  · rw [h r hr]
    exact PropLE.zero _

namespace CutData

variable {P : SymPoincare A.cz.inv (N + 1)} (D : CutData P)

lemma isZero_thomC (hp : P.p = 𝟙 _) {r : ℤ} (hr : r < 0 ∨ N + 1 < r) : IsZero (D.thomC.X r) :=
  isZero_cut_E_of_isZero (isZero_X_of_p_eq_id hp hr) _

lemma pT_eq_id (hp : P.p = 𝟙 _) : D.pT = 𝟙 _ := by
  ext r : 1
  rw [pT_f, hp, id_f, id_comp, Splitting.ιE_πE]
  rfl

lemma bdP_eq_id (hp : P.p = 𝟙 _) : D.thom.bdP = 𝟙 _ := by
  ext r : 1
  change (coneMap (dualHom A.cz.inv (N + 1) D.pT) D.pT D.thom.comm).f (r + 1) = 𝟙 _
  apply ext_from_X D.thom.φ r (r + 1) (by simp)
  · rw [inlX_coneMap_f, dualHom_f, D.pT_eq_id hp, id_f]
    erw [A.cz.inv.star_id, id_comp, comp_id]
  · rw [inrX_coneMap_f, D.pT_eq_id hp, id_f]
    erw [id_comp, comp_id]

/-- A map out of the lower part of degree `r` with propagation `≤ b` lands in the lower part of
any target cut at a threshold `≥ t_r + b`. -/
lemma ιE_comp_idem {r : ℤ} {Y : A.cz} (g : P.C.X r ⟶ Y) (hg : PropLE g.1 D.b) (s : ℤ)
    (hs : D.t r + D.b ≤ s) :
    (D.σ r).ιE ≫ g ≫ (cut Y (fun v ↦ v < s)).idem = (D.σ r).ιE ≫ g := by
  rw [← assoc]
  refine comp_cut_idem _ _ fun w v hw ↦ ?_
  rw [cut_ιE_eq_diag, diag_comp_apply]
  by_cases hv : v < D.t r
  · rw [hg w v (by rw [lt_abs]; omega), comp_zero]
  · exact (isZero_cut_E (P.C.X r) (fun x ↦ x < D.t r) hv).eq_of_src _ _

/-- **Degree-`0` Poincaré data adapted to the cut**: a Poincaré inverse `ψ` of `P` and a homotopy
`H : ψ φ ≃ p` whose relevant components have propagation `≤ b`, with `t_0 + b ≤ t_{N+1}`. -/
structure Sec where
  ψ : P.C ⟶ dualComplex A.cz.inv (N + 1) P.C
  H : Homotopy (ψ ≫ P.φ) P.p
  hψ : PropLE (ψ.f 0).1 D.b
  hH : PropLE (H.hom 0 1).1 D.b
  ht : D.t 0 + D.b ≤ D.t (N + 1 - 0)

variable {D}

namespace Sec

variable (S : D.Sec)

/-- `σ₁ = ι_E ψ_0 π_E : T_0 ⟶ T^{N+1}`. -/
def σ₁ : D.thomC.X 0 ⟶ (dualComplex A.cz.inv (N + 1) D.thomC).X 0 :=
  (D.σ 0).ιE ≫ S.ψ.f 0 ≫ (D.σ (N + 1 - 0)).πE

/-- `σ₂ = -ι_E H_{0,1} π_E : T_0 ⟶ T_1`. -/
def σ₂ : D.thomC.X 0 ⟶ D.thomC.X 1 := -((D.σ 0).ιE ≫ S.H.hom 0 1 ≫ (D.σ 1).πE)

/-- **The degree-`0` splitting** `σ₁ θ_0 + σ₂ d = 1` of the lower Thom complex. -/
lemma sec_eq (hp : P.p = 𝟙 _) : S.σ₁ ≫ D.θ.f 0 + S.σ₂ ≫ D.thomC.d 1 0 = 𝟙 _ := by
  have hc := S.H.comm 0
  rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel 0 (-1) by simp),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel 1 0 by simp)] at hc
  have h0 : P.C.d 0 (-1) = 0 := (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
  have hp0 : P.p.f 0 = 𝟙 _ := by rw [hp, id_f]
  rw [h0, zero_comp, zero_add, hp0, comp_f] at hc
  have ht1 : D.t 0 + D.b ≤ D.t 1 := by simpa using D.ht 1
  have e₁ : S.σ₁ ≫ D.θ.f 0 = (D.σ 0).ιE ≫ (S.ψ.f 0 ≫ P.φ.f 0) ≫ (D.σ 0).πE := by
    simp only [σ₁, θ, comp_f, dualHom_f, SplitCx.toQuot_f, assoc]
    erw [star_cut_πE]
    change (D.σ 0).ιE ≫ S.ψ.f 0 ≫ (D.σ (N + 1 - 0)).πE ≫ (D.σ (N + 1 - 0)).ιE ≫ P.φ.f 0 ≫
      (D.σ 0).πE = _
    rw [← assoc (D.σ (N + 1 - 0)).πE, ← Splitting.idem]
    rw [← assoc (S.ψ.f 0), ← assoc (D.σ 0).ιE,
      D.ιE_comp_idem (Y := P.C.X (N + 1 - 0)) (S.ψ.f 0) S.hψ _ S.ht]
    simp only [assoc]
  have e₂ : S.σ₂ ≫ D.thomC.d 1 0 = -((D.σ 0).ιE ≫ (S.H.hom 0 1 ≫ P.C.d 1 0) ≫ (D.σ 0).πE) := by
    simp only [σ₂, SplitCx.quot_d, Preadditive.neg_comp, assoc]
    rw [← assoc (D.σ 1).πE, ← Splitting.idem, ← assoc (S.H.hom 0 1), ← assoc (D.σ 0).ιE,
      D.ιE_comp_idem (S.H.hom 0 1) S.hH _ ht1]
    simp only [assoc]
  rw [e₁, e₂, hc, add_comp, comp_add, id_comp, Splitting.ιE_πE]
  abel

end Sec

variable (S : D.Sec) (hp : P.p = 𝟙 _)

/-- The section `ρ` of `d : ∂T_0 ⟶ ∂T_{-1}`. -/
def ρ : D.thom.bdC.X (-1) ⟶ D.thom.bdC.X 0 := D.thom.bdSec S.σ₁ S.σ₂

include hp in
lemma ρ_d : ρ S ≫ D.thom.bdC.d 0 (-1) = 𝟙 _ :=
  D.thom.bdSec_d (S.sec_eq hp) (D.isZero_thomC hp (by omega))

/-! ### The truncated boundary -/

include hp in
lemma ρ_h₁ : ρ S ≫ D.thom.bdC.d 0 (-1) ≫ ρ S = ρ S := by
  rw [reassoc_of% (ρ_d S hp)]

lemma ρ_h₂ : HomologicalComplex.Hom.f (𝟙 D.thom.bdC) (-1) ≫ ρ S = ρ S := by
  rw [id_f, id_comp]

lemma ρ_h₃ : ρ S ≫ HomologicalComplex.Hom.f (𝟙 D.thom.bdC) 0 = ρ S := by rw [id_f, comp_id]

/-- The first cancellation: `∂T_{-1}` against part of `∂T_0`. -/
def p₁ : D.thom.bdC ⟶ D.thom.bdC :=
  KarCancel.cancel (𝟙 _) (show (-1 : ℤ) + 1 = 0 by norm_num) (ρ S)

include hp in
lemma p₁_idem : p₁ S ≫ p₁ S = p₁ S :=
  KarCancel.cancel_idem (ρ_h₁ S hp) (ρ_h₂ S) (ρ_h₃ S) (id_comp _)

lemma p₁_f_of_ne {r : ℤ} (h : r ≠ -1) (h' : r ≠ 0) : (p₁ S).f r = 𝟙 _ := by
  rw [p₁, KarCancel.cancel_f_of_ne h h', id_f]

/-- The retraction of `d : ∂T_{N+1} ⟶ ∂T_N`. -/
def τ : D.thom.bdC.X N ⟶ D.thom.bdC.X (N + 1) := D.thom.bdRet (ρ S)

/-- The data of the second cancellation, `ρ₂ = p₁ τ`. -/
def ρ₂ : D.thom.bdC.X N ⟶ D.thom.bdC.X (N + 1) := (p₁ S).f N ≫ τ S

variable (hN : 0 ≤ N)

include hp hN in
lemma d_ρ₂ : D.thom.bdC.d (N + 1) N ≫ ρ₂ S = 𝟙 _ := by
  rw [ρ₂, ← assoc, ← (p₁ S).comm (N + 1) N, p₁_f_of_ne S (by omega) (by omega), id_comp]
  exact D.thom.d_bdRet (ρ_d S hp)

include hp hN in
lemma ρ₂_h₁ : ρ₂ S ≫ D.thom.bdC.d (N + 1) N ≫ ρ₂ S = ρ₂ S := by
  rw [d_ρ₂ S hp hN, comp_id]

include hp in
lemma ρ₂_h₂ : (p₁ S).f N ≫ ρ₂ S = ρ₂ S := by
  rw [ρ₂, ← assoc, idem_f (p₁_idem S hp)]

include hN in
lemma ρ₂_h₃ : ρ₂ S ≫ (p₁ S).f (N + 1) = ρ₂ S := by
  rw [p₁_f_of_ne S (by omega) (by omega), comp_id]

/-- **The truncation idempotent** of `∂T`: the second cancellation, `∂T_{N+1}` against part of
`∂T_N`. -/
def truncIdem : D.thom.bdC ⟶ D.thom.bdC :=
  KarCancel.cancel (p₁ S) (show N + 1 = N + 1 from rfl) (ρ₂ S)

include hp hN in
lemma truncIdem_idem : truncIdem S ≫ truncIdem S = truncIdem S :=
  KarCancel.cancel_idem (ρ₂_h₁ S hp hN) (ρ₂_h₂ S hp) (ρ₂_h₃ S hN) (p₁_idem S hp)

include hp hN in
/-- `(∂T, 1) ≃ (∂T, truncIdem)` in `Kar`. -/
def truncEquivId : KarHtpyEquiv (𝟙 D.thom.bdC) (truncIdem S) :=
  (KarCancel.cancelEquiv (ρ_h₁ S hp) (ρ_h₂ S) (ρ_h₃ S) (id_comp _)).trans
    (KarCancel.cancelEquiv (ρ₂_h₁ S hp hN) (ρ₂_h₂ S hp) (ρ₂_h₃ S hN) (p₁_idem S hp))

include hp hN in
/-- `(∂T, p_∂) ≃ (∂T, truncIdem)` in `Kar` (`p_∂ = 1` for honest free `P`). -/
def truncEquiv : KarHtpyEquiv D.thom.bdP (truncIdem S) :=
  (D.bdP_eq_id hp).symm ▸ truncEquivId S hp hN

include hp in
lemma isZero_bdC {r : ℤ} (hr : r < -1 ∨ N + 1 < r) : IsZero (D.thom.bdC.X r) :=
  FreeLine.isZero_cone_X D.thom.φ (r + 1) (D.isZero_thomC hp (by omega))
    (D.isZero_thomC hp (by omega))

include hp hN in
/-- **The truncated boundary idempotent is concentrated in `[0, N]`.** -/
lemma truncIdem_support : SupportedIn (truncIdem S) 0 N := by
  intro r hr
  by_cases h₁ : r = -1
  · subst h₁
    rw [truncIdem, KarCancel.cancel_f_of_ne (by omega) (by omega), p₁, KarCancel.cancel_f_self,
      id_f, ρ_d S hp, sub_self]
  · by_cases h₂ : r = N + 1
    · subst h₂
      rw [truncIdem, KarCancel.cancel_f_succ, d_ρ₂ S hp hN, p₁_f_of_ne S (by omega) (by omega),
        sub_self]
    · exact (isZero_bdC (D := D) hp (by omega)).eq_of_src _ _

/-! ### The lower pair -/

/-- **The lower cut pair** of an honest free `P`: Ranicki's boundary pair
`(∂T ⟶ T^{N+1-*}, (0, ∂φ))` of the lower Thom complex, transported along the truncation of the
boundary to `[0, N]`. -/
def lowerPair : SymPair A.cz.inv N :=
  D.thom.boundaryPairOf D.pT_support (truncEquiv S hp hN) (truncIdem_idem S hp hN)
    (truncIdem_support S hp hN)

@[simp]
lemma lowerPair_D : (lowerPair S hp hN).D = dualComplex A.cz.inv (N + 1) D.thomC := rfl

@[simp]
lemma lowerPair_bd_C : (lowerPair S hp hN).bd.C = D.thom.bdC := rfl

@[simp]
lemma lowerPair_bd_p : (lowerPair S hp hN).bd.p = truncIdem S := rfl

/-- The interior of the lower pair lies in the negative half-line. -/
lemma lowerPair_D_negHalf (r : ℤ) : negHalf A ((lowerPair S hp hN).D.X r) :=
  D.thomC_negHalf (N + 1 - r)

/-- The boundary of the lower pair lies in the negative half-line. -/
lemma lowerPair_bd_negHalf (r : ℤ) : negHalf A ((lowerPair S hp hN).bd.C.X r) :=
  (negHalf A).prop_of_iso (homotopyCofiber.XIsoBiprod D.thom.φ (r + 1) r (by simp)).symm
    (IsAdditiveSub.biprod_mem (BinaryBiproduct.bicone _ _) (BinaryBiproduct.isBilimit _ _)
      (D.thomC_negHalf (N + 1 - r)) (D.thomC_negHalf (r + 1)))

/-- **The boundary of the lower pair has a window model**: it is homotopy isometric to the image
of an `N`-dimensional Poincaré complex over the bounded category `C_ℤ^{bdd}(A)`. -/
theorem exists_lowerPair_window :
    ∃ Q : SymPoincare A.czBdd.inv N,
      Nonempty ((lowerPair S hp hN).bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A)))) := by
  have h0 : (bddFiltration A).ContractibleMod D.thom.bdP :=
    KaroubiFiltration.contractibleMod_bd D.thom.p_idem D.thom.φ_kar D.thom.comm
      D.thom_isPoincare_mod
  have h1 : (bddFiltration A).ContractibleMod (lowerPair S hp hN).bd.p :=
    KaroubiFiltration.contractibleMod_of_le h0 (truncIdem_idem S hp hN)
      (by rw [lowerPair_bd_p, D.bdP_eq_id hp]; exact comp_id _)
  exact SymPoincare.exists_sub _ h1

end CutData

/-- **Algebraic transversality, lower half** (unconditional form): every `(N+1)`-dimensional
Poincaré complex `P` over `C_ℤ(A)` with identity Kar idempotent (`N ≥ 0`) admits, for suitable
thresholds (`t_r = r b`), an `(N+1)`-dimensional Poincaré pair `X` over `C_ℤ(A)` whose interior
and boundary have all chain objects in the negative half-line, and whose boundary is homotopy
isometric to the image of an `N`-dimensional Poincaré complex over the bounded category
(the lower cut pair `CutData.lowerPair`; window model `CutData.exists_lowerPair_window`). -/
theorem exists_lowerPair (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    ∃ (X : SymPair A.cz.inv N) (Q : SymPoincare A.czBdd.inv N),
      (∀ r, negHalf A (X.D.X r)) ∧ (∀ r, negHalf A (X.bd.C.X r)) ∧
      Nonempty (X.bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A)))) := by
  obtain ⟨ψ, -, ⟨H⟩, -⟩ := P.poincare
  obtain ⟨b₁, hb₁⟩ := exists_bound_family (X := fun r ↦ P.C.X r) (Y := fun r ↦ P.C.X (r - 1))
    (fun r ↦ P.C.d r (r - 1)) (Finset.Icc 1 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      rcases hr with hr | hr
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_src _ _
  obtain ⟨b₂, hb₂⟩ := exists_bound_family
    (X := fun r ↦ (dualComplex A.cz.inv (N + 1) P.C).X r) (Y := fun r ↦ P.C.X r)
    (fun r ↦ P.φ.f r) (Finset.Icc 0 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
  obtain ⟨b₃, hb₃⟩ := exists_propLE (ψ.f 0)
  obtain ⟨b₄, hb₄⟩ := exists_propLE (H.hom 0 1)
  set b := b₁ + b₂ + b₃ + b₄ with hb
  let D : CutData P :=
    { b := b
      t := fun r ↦ r * b
      hd := fun r ↦ (hb₁ r).mono (by omega)
      hφ := fun r ↦ (hb₂ r).mono (by omega)
      ht := fun r ↦ le_of_eq (by ring)
      hp := fun r ↦ Or.inl (by rw [hp, id_f]) }
  let S : D.Sec :=
    { ψ := ψ
      H := H
      hψ := hb₃.mono (show b₃ ≤ b by omega)
      hH := hb₄.mono (show b₄ ≤ b by omega)
      ht := by
        change 0 * (b : ℤ) + b ≤ (N + 1 - 0) * b
        nlinarith [(Nat.cast_nonneg b : (0 : ℤ) ≤ b)] }
  obtain ⟨Q, hQ⟩ := CutData.exists_lowerPair_window S hp hN
  exact ⟨_, Q, CutData.lowerPair_D_negHalf S hp hN, CutData.lowerPair_bd_negHalf S hp hN, hQ⟩

/-- **Algebraic transversality, lower half, at the level of classes**: the boundary of the lower
cut pair of an honest free `P` has the class of a complex over `A` placed at position `0`:
`[∂X] = [Q at 0] ∈ Lconc (C_ℤ A) N` for some `Q : SymPoincare A.inv N` (the window model summed
by `Window.sumF`). -/
theorem exists_lowerPair_cls (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    ∃ (X : SymPair A.cz.inv N) (Q : SymPoincare A.inv N),
      (∀ r, negHalf A (X.D.X r)) ∧ (∀ r, negHalf A (X.bd.C.X r)) ∧
      Lconc.cls X.bd = Lconc.cls (Q.map (atZero A)) := by
  obtain ⟨X, Q, h₁, h₂, ⟨e⟩⟩ := exists_lowerPair hN P hp
  refine ⟨X, Q.map (Window.sumF A), h₁, h₂, ?_⟩
  have key : Lconc.map (Window.sumF A ≫ atZero A) (Lconc.cls Q) =
      Lconc.cls (Q.map (A.cz.subIncl (bdd A))) := by
    rw [atZero, ← Category.assoc, Lconc.map_comp, AddMonoidHom.comp_apply,
      Lconc.map_eq_of_unitaryIso (Window.sumOfBaseIso A), Lconc.map_id, AddMonoidHom.id_apply,
      Lconc.map_cls]
  rw [Lconc.cls_eq_of_isometry e, ← key, Lconc.map_comp, AddMonoidHom.comp_apply, Lconc.map_cls,
    Lconc.map_cls]

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.CutComplement
section _Consolidated_005

@[expose] public section

/-!
# The complement of the lower cut pair: chain level (lower L-theory model, module 22, part 5)

For an honest free `(N+1)`-dimensional Poincaré complex `P = (C, 1, φ)` over `C_ℤ(A)` and cut
data `D`, the lower cut pair is Ranicki's boundary pair `(j⁻ : ∂T ⟶ T^{N+1-*})` of the lower
Thom complex `T = C/S`, where `S = C|_{[t_*, ∞)}` is the upper subcomplex
(`CutData.subC`, all chain objects in the positive half-line).  This file constructs and checks
the chain-level data of the *complementary* pair over the positive half-line, with the **same**
boundary `∂T = Σ⁻¹Cone(θ)`:

* `CutData.jPlus : ∂T ⟶ S`, `(α, c) ↦ ι_E φ π_U α + ι_E d π_U c` (on
  `∂T_r = T^{N+1-r} ⊕ T_{r+1}`), **a chain map** (`jPlus`, checked against the cone conventions
  of `BoundaryConstruction`: `d(α, c) = (δα, -θα - dc)`).  The two identities behind it are
  `A d_S = δ A - θ x` (`compA_d`) and `x d_S = -d_T x` (`cross_d`) for `A = ι_E φ π_U` and the
  crossing `x = ι_E d π_U` (the extension class of `0 ⟶ S ⟶ C ⟶ T ⟶ 0`).
* `CutData.glueHomotopy`: `j⁺ ι_S ≃ j⁻ q^* φ` as chain maps `∂T ⟶ C`, by the homotopy
  `(α, c) ↦ ι_E c`.  This is the datum making `Cone((j⁺, j⁻) : ∂T ⟶ S ⊕ T^{N+1-*}) ⟶ C` a chain
  map, i.e. the comparison `X⁺ ∪_{∂T} X⁻ ⟶ P` of the union (`PairOn.union`) with `P`.

## Remaining steps for `DecBij` (module 22)

Notation: `A = C^{∘k} B`, `N = n + k ≥ 0`, `P = (C, 1, φ)` free `(N+1)`-dimensional Poincaré over
`C_ℤ(A)` (by `Wall` under `NegK`; for `N = 0` only up to class, with the hyperbolic correction),
`D = CutData` with the `Sec` data of `CZ.exists_lowerPair`, `X⁻ = lowerPair S hp hN : SymPair N`
(boundary `∂ = ` the truncation of `(∂T, 1, ∂θ)` along `e = truncEquiv S hp hN`, interior
`T^{N+1-*}`), `Q` the window model of `∂` (`exists_lowerPair_window`), `L = tensorLine`.

**(a) Without `LineComplex` / `Triads`** (only `Transport`, `GlueKar`, `Glue`, `Union`, `Swindle`):
1. *Relative structure of the complement.* `δφ⁺ : Homotopy (dualHom (j⁺) ≫ (-∂θ) ≫ j⁺) 0` with
   `relTop δφ⁺ = ± ι_U^* φ π_U` (the restriction of `φ` to `S`; `π_U^* = ι_U` by self-duality of
   the cut, cf. `star_cut_πE`), symmetric because `Tφ = φ`; the cycle identity
   `δφ_r d = δ δφ_{r-1} + j φ j^*` (`SymPair.top_comm`) is proved like `compA_d` from
   `φ d = δ φ` and `π_U ι_U = 1 - π_E ι_E` (`πU_ιU`).  The boundary structure is `-∂θ`
   because `PairOn.union X Y` takes `X : PairOn B`, `Y : PairOn B.neg`; we glue
   `X⁻.toPairOn.union X⁺` with `X⁺ : PairOn X⁻.bd.neg`.
2. *Same truncated boundary.* Package `(j⁺, δφ⁺)` as a `RawPair` on `(∂T, 1, -∂θ)` and apply
   `RawPair.transportBd` along the **same** `e`; its `bd` must be *equal* to `X⁻.bd.neg`
   (`SymPoincare` ext + `Preadditive.comp_neg`), since `PairOn` fixes the boundary on the nose.
   Support of `S` in `[0, N+1]` holds because `P.p = 1`.
3. *Comparison `X⁻ ∪ X⁺ ≃ P`.* `homotopyCofiber.desc` of `α = (q^* φ, -ι_S) : T^{N+1-*} ⊞ S ⟶ C`
   along `Glue.u = (j⁻, j⁺)`, with null-homotopy of `u ≫ α` given by `glueHomotopy` (composed
   with `e`).  It is a homotopy equivalence by `homotopyEquivMiddle`/`isKarEquiv_middle` on the
   ladder `S ⟶ X⁻ ∪ X⁺ ⟶ Cone(j⁻)` over `S ⟶ C ⟶ T` (outer maps `𝟙_S` and the equivalence
   `Cone(j⁻) ≃ T` of `BoundaryConstruction.coneπ`; the right square must be made to commute
   strictly, e.g. by adding the boundary term `-φ e` of `coneπ` to `α`), and an isometry for
   the symmetrized union structure `δφZ` of `Glue` (`relDualityδφZHomotopy`).
4. *Poincaré-ness of `X⁺`.* The relative duality `Ψ⁺ : Cone(j⁺)^{N+1-*} ⟶ S` is the **outer**
   map of a ladder whose middle (`φ`, via 3) and other outer map (`Ψ⁻ = ±(pι)^*`,
   `relDuality_bdRel`) are Kar equivalences.  The repo only has the *middle* two-out-of-three
   (`GlueKar`); the outer version needs "a degreewise split sequence with contractible middle and
   quotient has contractible kernel" (a variant of `DegreewiseSplit.contractionMiddle`).
5. *Half-line placement.* `X⁻` has all objects in `negHalf` (`lowerPair_D_negHalf`,
   `lowerPair_bd_negHalf`) and `S` in `posHalf` (`subC_posHalf`), but the boundary objects of
   both pairs are those of `∂T` (negative half-line only).  Transport both pairs once more
   along the boundary Kar equivalence `(∂, p') ≃ Q.map incl` (`HomotopyIsometry.toKarHtpyEquiv`
   of `exists_lowerPair_window`; `SymPair.transportBd` allows a different target complex).
   Then every chain object of `X⁺`, resp. `X⁻`, and of the unions in step 7 lies in `posHalf`,
   resp. `negHalf` (window objects are in both), so the unions are `SymPoincare.lift` (`Union`)
   of complexes over `A.czPos`/`A.czNeg` mapped by `subIncl`, and their classes vanish by
   `czPos_eq_zero`/`czNeg_eq_zero` (`Swindle`) and naturality of `Lconc.cls`.

**(b) Needing `Triads` (gluing cobordisms):**
6. *Relation (R)*: for pairs `Y, Y'` on `B` and `Z, Z'` on `B.neg` (`PairOn`),
   `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ Y'.neg]` and `[Y ∪ Z] - [Y ∪ Z'] = [Z'.neg ∪ Z]` in `Lconc`
   (`(Y ∪ Z) ⊔ -(Y' ∪ Z)` and `Y ∪ Y'.neg` are cobordant through the union with the cylinder
   on `Z`; this needs gluing of triads along a face, recorded in the blueprint §6 as not
   formalized).
7. *Surjectivity of `L`*: with `L⁻, L⁺` the two cut pairs of `L Q` (step 9; boundary `∂_Q`,
   identified with `∂` through `Q` by step 5; `Q` replaced by `-Q` if step 9 gives the sign `-1`),
   `[P] - [L Q] = [X⁻ ∪ X⁺] - [L⁻ ∪ L⁺] = [X⁻ ∪ L⁻.neg] + [L⁺.neg ∪ X⁺]`; the first union lies
   over `negHalf`, the second over `posHalf` (after step 5), so both vanish by
   `czNeg_eq_zero`/`czPos_eq_zero` (`Swindle`).
8. *Injectivity of `L`*: if `L Q` bounds a free `W` over `C_ℤ(A)` (`Wall`), cut `W` relative to
   its boundary: relative Thom complex and relative boundary construction
   (`BoundaryConstructionRel`, a triad), whose window face is a null-cobordism of the cut of
   `L Q`, i.e. of `±Q`.

**(c) Needing `LineComplex`:**
9. *Cut of a line complex*: for a Kar `Q` over `A` (the window model is only Kar), `L Q` is
   Kar; replace it by its free model `L.freeSym Q` (`FreeLine`, `freeSymIsometry`; identity
   idempotent, propagation `1`), cut it at thresholds `t_r = 0`, and show that the boundary of
   its lower Thom complex is homotopy isometric to `Q` placed at `0` up to the sign
   `(-1)^N · s`: `(-1)^N` is the boundary-pair sign (as in `LiftingPair.bdPair_isometric(_neg)`)
   and `s` the sign of `φ_ℝ` (`bsign`).  This is where the projective class of `Q` reappears
   (the e-trick `Δp s - 1` of `freeCx` cut at `0` has boundary `(Q, p)`).  The two cut pairs of
   `L.freeSym Q` are the `L⁻, L⁺` of step 7 (no reflection is used, so they share `∂`).
10. *`dec_bij`*: steps 7–9 give that each transition `Lconc (C^{∘k}B) (n+k) ⟶
    Lconc (C^{∘k+1}B) (n+k+1)` is bijective for `n ≥ 0`, hence `cls` is bijective.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace CZ

namespace CutData

variable {A : InvCat} {N : ℤ} {P : SymPoincare A.cz.inv (N + 1)} (D : CutData P)

/-- The upper subcomplex `S = C|_{[t_*, ∞)}`. -/
abbrev subC : ChainComplex A.cz ℤ := SplitCx.sub D.isSubU

/-- The inclusion `S ⟶ C`. -/
abbrev inclS : D.subC ⟶ P.C := SplitCx.fromSub D.isSubU

/-- The crossing `x = ι_E d π_U : T_r ⟶ S_{r'}`. -/
abbrev cross (r r' : ℤ) : D.thomC.X r ⟶ D.subC.X r' := SplitCx.cross (C := P.C) (σ := D.σ) r r'

/-- All chain objects of the upper subcomplex lie in the positive half-line. -/
lemma subC_posHalf (r : ℤ) : posHalf A (D.subC.X r) :=
  ⟨D.t r, fun _ hv ↦ isZero_cut_U (P.C.X r) (fun x ↦ x < D.t r) hv⟩

/-- The `α`-component `A_r = ι_E φ_r π_U : T^{N+1-r} ⟶ S_r` of `j⁺`. -/
def compA (r : ℤ) : (dualComplex A.cz.inv (N + 1) D.thomC).X r ⟶ D.subC.X r :=
  (D.σ (N + 1 - r)).ιE ≫ P.φ.f r ≫ (D.σ r).πU

lemma πU_ιU (r : ℤ) : (D.σ r).πU ≫ (D.σ r).ιU = 𝟙 _ - (D.σ r).πE ≫ (D.σ r).ιE := by
  rw [← (D.σ r).total]; abel

/-- `x d_S = -d_T x`. -/
lemma cross_d (r r' r'' : ℤ) :
    D.cross r r' ≫ D.subC.d r' r'' = -(D.thomC.d r r' ≫ D.cross r' r'') := by
  simp only [cross, SplitCx.cross, SplitCx.sub_d, SplitCx.quot_d, assoc]
  rw [← assoc (D.σ r').πU, πU_ιU, sub_comp, id_comp, comp_sub, comp_sub, P.C.d_comp_d_assoc,
    zero_comp, comp_zero, zero_sub]
  simp only [assoc]

/-- `A d_S = δ A - θ x`. -/
lemma compA_d (r : ℤ) :
    D.compA (r + 1) ≫ D.subC.d (r + 1) r =
      (dualComplex A.cz.inv (N + 1) D.thomC).d (r + 1) r ≫ D.compA r -
        D.θ.f (r + 1) ≫ D.cross (r + 1) r := by
  have hq : (dualComplex A.cz.inv (N + 1) D.thomC).d (r + 1) r ≫ (D.σ (N + 1 - r)).ιE =
      (D.σ (N + 1 - (r + 1))).ιE ≫ (dualComplex A.cz.inv (N + 1) P.C).d (r + 1) r := by
    have := (dualHom A.cz.inv (N + 1) D.q).comm (r + 1) r
    simp only [dualHom_f, SplitCx.toQuot_f] at this
    erw [star_cut_πE, star_cut_πE] at this
    exact this.symm
  have hφ := P.φ.comm (r + 1) r
  simp only [compA, cross, SplitCx.cross, SplitCx.sub_d, θ, comp_f, dualHom_f,
    SplitCx.toQuot_f, assoc]
  erw [star_cut_πE]
  rw [← assoc (D.σ (r + 1)).πU, πU_ιU, sub_comp, id_comp, comp_sub, comp_sub,
    reassoc_of% hq, ← reassoc_of% hφ]
  simp only [assoc]

/-- The components of `j⁺` on `∂T_r = T^{N+1-r} ⊕ T_{r+1}`. -/
def jPlusF (r : ℤ) : D.thom.bdC.X r ⟶ D.subC.X r :=
  fstX D.thom.φ (r + 1) r (by simp) ≫ D.compA r + sndX D.thom.φ (r + 1) ≫ D.cross (r + 1) r

/-- **The complement boundary map** `j⁺ : ∂T ⟶ S`, `(α, c) ↦ ι_E φ π_U α + ι_E d π_U c`, a chain
map. -/
def jPlus : D.thom.bdC ⟶ D.subC where
  f := D.jPlusF
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    apply ext_from_X D.thom.φ (r' + 1) (r' + 1 + 1) (by simp)
    · change inlX D.thom.φ (r' + 1) (r' + 1 + 1) _ ≫ D.jPlusF (r' + 1) ≫ D.subC.d (r' + 1) r' =
        inlX D.thom.φ (r' + 1) (r' + 1 + 1) _ ≫ (-(cone D.thom.φ).d (r' + 1 + 1) (r' + 1)) ≫
          D.jPlusF r'
      rw [Preadditive.neg_comp, Preadditive.comp_neg, homotopyCofiber_d,
        inlX_d_assoc D.thom.φ (r' + 1 + 1) (r' + 1) r' (by simp) (by simp)]
      simp only [jPlusF, comp_add, add_comp, assoc, inlX_fstX_assoc, inlX_sndX_assoc,
        inrX_fstX_assoc, inrX_sndX_assoc, zero_comp, add_zero, comp_zero,
        Preadditive.neg_comp, neg_add_rev, neg_neg]
      rw [D.compA_d]
      change _ = -(D.θ.f (r' + 1) ≫ D.cross (r' + 1) r') +
        (dualComplex A.cz.inv (N + 1) D.thomC).d (r' + 1) r' ≫ D.compA r'
      abel
    · change inrX D.thom.φ (r' + 1 + 1) ≫ D.jPlusF (r' + 1) ≫ D.subC.d (r' + 1) r' =
        inrX D.thom.φ (r' + 1 + 1) ≫ (-(cone D.thom.φ).d (r' + 1 + 1) (r' + 1)) ≫ D.jPlusF r'
      rw [Preadditive.neg_comp, Preadditive.comp_neg, homotopyCofiber_d, inrX_d_assoc]
      simp only [jPlusF, comp_add, add_comp, assoc, inrX_fstX_assoc, inrX_sndX_assoc,
        zero_comp, zero_add]
      rw [D.cross_d]
      rfl

@[simp] lemma jPlus_f (r : ℤ) : D.jPlus.f r = D.jPlusF r := rfl

/-- The degree `+1` homotopy data `(α, c) ↦ ι_E c : ∂T_a ⟶ C_{a+1}`. -/
def glueHom (a b : ℤ) (hab : (ComplexShape.down ℤ).Rel b a) : D.thom.bdC.X a ⟶ P.C.X b :=
  sndX D.thom.φ (a + 1) ≫ (D.σ (a + 1)).ιE ≫
    (P.C.XIsoOfEq (by simp only [ComplexShape.down_Rel] at hab; omega : a + 1 = b)).hom

lemma glueHom_succ (a : ℤ) (h : (ComplexShape.down ℤ).Rel (a + 1) a) :
    D.glueHom a (a + 1) h = sndX D.thom.φ (a + 1) ≫ (D.σ (a + 1)).ιE := by
  simp [glueHom]

lemma d_glueHom_aux (i m : ℤ) (hm : m = i) :
    homotopyCofiber.d D.thom.φ (i + 1) m ≫ sndX D.thom.φ m ≫ (D.σ m).ιE ≫
      (P.C.XIsoOfEq hm).hom =
    homotopyCofiber.d D.thom.φ (i + 1) i ≫ sndX D.thom.φ i ≫ (D.σ i).ιE := by
  subst hm; simp

/-- **The gluing homotopy** `j⁺ ι_S ≃ j₀ q^* φ : ∂T ⟶ C` (`j₀ = coneFst`, the projection to
`T^{N+1-*}`), by `(α, c) ↦ ι_E c`.  It makes `Cone((j⁺, j₀))` map to `C`, the comparison of the
union `X⁺ ∪_{∂T} X⁻` with `P`. -/
def glueHomotopy :
    Homotopy (D.jPlus ≫ D.inclS) (coneFst D.thom.φ ≫ dualHom A.cz.inv (N + 1) D.q ≫ P.φ) :=
  homotopyCongr ((Homotopy.nullHomotopy' D.glueHom).add
    (Homotopy.refl (coneFst D.thom.φ ≫ dualHom A.cz.inv (N + 1) D.q ≫ P.φ))) (by
      ext i : 1
      rw [add_f_apply, Homotopy.nullHomotopicMap'_f (k₂ := i + 1) (k₁ := i) (k₀ := i - 1)
        (by simp) (by simp), glueHom_succ]
      have e₁ : D.thom.bdC.d i (i - 1) ≫ D.glueHom (i - 1) i (by simp) =
          -(homotopyCofiber.d D.thom.φ (i + 1) i ≫ sndX D.thom.φ i ≫ (D.σ i).ιE) := by
        rw [← D.d_glueHom_aux i (i - 1 + 1) (by omega)]
        simp [glueHom]
      rw [e₁]
      apply ext_from_X D.thom.φ i (i + 1) (by simp)
      · simp only [comp_f, jPlus_f, jPlusF, SplitCx.fromSub_f, comp_add, add_comp, assoc,
          inlX_fstX_assoc, inlX_sndX_assoc, zero_comp, add_zero, Preadditive.comp_neg]
        rw [inlX_d_assoc D.thom.φ (i + 1) i (i - 1) (by simp) (by simp)]
        simp only [Preadditive.neg_comp, add_comp, assoc, inlX_sndX_assoc, inrX_sndX_assoc,
          zero_comp, comp_zero, neg_zero, zero_add, coneFst_f, dualHom_f, SplitCx.toQuot_f,
          inlX_fstX_assoc]
        change -(D.θ.f i ≫ (D.σ i).ιE) + _ = _
        simp only [compA, θ, comp_f, dualHom_f, SplitCx.toQuot_f, assoc]
        erw [star_cut_πE]
        rw [D.πU_ιU, comp_sub, comp_sub, comp_id, neg_add_eq_sub]
      · simp only [comp_f, jPlus_f, jPlusF, SplitCx.fromSub_f, coneFst_f, comp_add, add_comp,
          assoc, Preadditive.comp_neg, inrX_fstX_assoc, inrX_sndX_assoc, zero_comp, add_zero,
          zero_add]
        rw [inrX_d_assoc]
        simp only [inrX_sndX_assoc, cross, SplitCx.cross, assoc]
        rw [D.πU_ιU, comp_sub, comp_sub, comp_id, neg_add_eq_sub]
        congr 1
        change ((D.σ (i + 1)).ιE ≫ P.C.d (i + 1) i ≫ (D.σ i).πE) ≫ (D.σ i).ιE = _
        simp only [assoc]) (zero_add _)

end CutData

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.CutUpper
section _Consolidated_006

@[expose] public section

/-!
# The upper cut pair (lower L-theory model, module 22, part 6)

For an honest free `(N+1)`-dimensional Poincaré complex `P = (C, 1, φ)` over `C_ℤ(A)` and cut
data `D`, the complement of the lower cut pair is the pair `(j⁺ : ∂T ⟶ S)` over the upper
subcomplex `S = C|_{[t_*, ∞)}` (`CutData.jPlus`, `Model/CutComplement.lean`).  This file makes it
a Poincaré pair with boundary `-∂`, so that it glues with the lower pair:

* **Relative structure.** `CutData.deltaPlus : Homotopy (j⁺^* (-∂θ) j⁺) 0` with components
  `(-1)^N ι_U φ π_U : S^{N-i} ⟶ S_{i+1}` (`topPlus`; the restriction of `φ` to `S`),
  `deltaPlus_eq` (the defining identity), `deltaPlus_symm` (symmetric), and
  `relTop_deltaPlus : relTop δφ⁺ = (-1)^N ι_U φ π_U`.
* **Poincaré duality** (`isKarEquiv_relDualityPlus`): `Ψ⁺ : Cone(j⁺)^{N+1-*} ⟶ S` is a homotopy
  equivalence.  Proof: `coneComp : Cone(j⁺) ≅ Cone(φ q^*)`, `(α, c; s) ↦ (α; ι_E c + ι_U s)`
  (a chain map by construction, `homotopyCofiber.desc` of `ι_S inr` with the gluing homotopy
  `glueHomotopy`; an isomorphism degreewise), and the identity
  `TΨ⁺ ≫ coneComp = (-1)^N (cokerToCone ≫ coneMap 1 φ)` (`TΨ_comp_coneComp`), where
  `cokerToCone : S^{N+1-*} ⟶ Cone(q^* : T^{N+1-*} ⟶ C^{N+1-*})` is the inverse of the
  equivalence `coneToCokerEquiv` of the dual split sequence `split₁` and `coneMap 1 φ` is an
  equivalence by the five lemma for cones (`isKarEquiv_coneMap`).  So `TΨ⁺`, hence `Ψ⁺`
  (`transposeHom_transposeHom`), is an equivalence.
* **The upper pair** `upperPair S hp hN`: the raw pair `rawUpperPair` transported along the
  **same** truncation `truncEquiv` as the lower pair, with `upperPair_bd :
  (upperPair S hp hN).bd = (lowerPair S hp hN).bd.neg` (an equality, by `ext_of_φ`), interior `S`
  in the positive half-line (`upperPair_D_posHalf`), and `cutUnion = X⁻ ∪_∂ X⁺`
  (`SymPair.union`), a closed `(N+1)`-dimensional Poincaré complex.

**Signs** (all checked by the proofs).  In the dual coordinates of `BoundaryConstruction`,
`j⁺^* ∂φ₀ j⁺ = (-1)^{N+i} A x^* + (-1)^{iN} x A^*` on `S^{N-i}` (`A = ι_E φ π_U`,
`x = ι_E d π_U`); by `Tφ = φ` both terms carry the sign `(-1)^N` and equal `-d h - h d` for
`h = ι_U φ π_U` (`φ d = δ φ` and `π_U ι_U = 1 - π_E ι_E` absorb the rest).  Hence the null-homotopy
of `j⁺^* (-∂θ) j⁺` is `(-1)^N h`, and the boundary structure of the upper pair must be `-∂θ`
(`PairOn.union X Y` takes `Y` on `B.neg`).  `h` is symmetric because the transposition sign
`(-1)^{(i+1) + (i+1)(N-i-1)}` (`transposeHomFamily`, `bidual`) cancels the symmetry sign
`(-1)^{(i+1)(N-i)}` of `φ`.  In `TΨ_comp_coneComp` the three components carry
`(-1)^{r(N+1-r) + (N+2-r) + (N+1-r)N + 1} = (-1)^{N+r+1}` (the `T^{N+1-*}` part, against
`-(-1)^r` from `cokerToCone`), `-(-1)^{(N+2-r) + (2N+1-r)} = (-1)^N` (the `T` part) and
`(-1)^N` (the `S` part, from `relTop_deltaPlus`), i.e. `(-1)^N` throughout.

The comparison `cutUnion ≃ ±P` (homotopy isometry) is **not** proved here; see
`Model/CutHalf.lean` for the status of `DecBij`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace CZ

lemma star_cut_πU {B : InvCat} (X : B.cz) (p : ℤ → Prop) [DecidablePred p] :
    B.cz.inv.star (cut X p).πU = (cut X p).ιU := by
  rw [← star_cut_ιU, B.cz.inv.star_star]

variable {A : InvCat} {N : ℤ}

/-- `φ` reindexed as an `N`-dual chain map `C^{N-*} ⟶ Σ⁻¹C`. -/
abbrev φN (P : SymPoincare A.cz.inv (N + 1)) : dualComplex A.cz.inv N P.C ⟶ desusp P.C :=
  (dualDesuspIso A.cz.inv N P.C).hom ≫ desuspMap P.φ

lemma φN_f (P : SymPoincare A.cz.inv (N + 1)) (i : ℤ) : (φN P).f i =
    (P.C.XIsoOfEq (by omega : N - i = N + 1 - (i + 1))).hom ≫ P.φ.f (i + 1) := rfl

/-- `Tφ = φ` in components, for `P`. -/
@[reassoc]
lemma star_φ_cast (P : SymPoincare A.cz.inv (N + 1)) (a s : ℤ) (h : N + 1 - a = s) :
    A.cz.inv.star (P.φ.f a) ≫ (P.C.XIsoOfEq h).hom = (s * (N + 1 - s)).negOnePow •
      ((P.C.XIsoOfEq (by omega : a = N + 1 - s)).hom ≫ P.φ.f s) :=
  P.toSymComplex.star_φ_f_XIsoOfEq a s h

/-- The chain map condition of `φ` with the casts of the `N`-dual indexing. -/
@[reassoc]
lemma φ_d_comm (P : SymPoincare A.cz.inv (N + 1)) (i : ℤ) :
    (P.C.XIsoOfEq (by omega : N - i = N + 1 - (i + 1))).hom ≫ P.φ.f (i + 1) ≫ P.C.d (i + 1) i =
      -(i.negOnePow • A.cz.inv.star (P.C.d (N - (i - 1)) (N - i)) ≫
        (P.C.XIsoOfEq (by omega : N - (i - 1) = N + 1 - (i - 1 + 1))).hom ≫
          P.φ.f (i - 1 + 1) ≫ (P.C.XIsoOfEq (by omega : i - 1 + 1 = i)).hom) := by
  have h := (φN P).comm i (i - 1)
  simp only [comp_f, dualDesuspIso_hom_f, desuspMap_f, Preadditive.comp_neg, Linear.units_smul_comp, assoc] at h
  have h' := congrArg (· ≫ (P.C.XIsoOfEq (by omega : i - 1 + 1 = i)).hom) h
  simp only [Preadditive.neg_comp, assoc, d_comp_XIsoOfEq_hom, Linear.units_smul_comp] at h'
  rw [← h', neg_neg]

namespace CutData

variable {P : SymPoincare A.cz.inv (N + 1)} (D : CutData P)

@[simp] lemma star_σ_πU (r : ℤ) : (CZ.involution (A := A)).star (D.σ r).πU = (D.σ r).ιU :=
  star_cut_πU _ _

@[simp] lemma star_σ_ιU (r : ℤ) : (CZ.involution (A := A)).star (D.σ r).ιU = (D.σ r).πU :=
  star_cut_ιU _ _

@[simp] lemma star_σ_πE (r : ℤ) : (CZ.involution (A := A)).star (D.σ r).πE = (D.σ r).ιE :=
  star_cut_πE _ _

@[simp] lemma star_σ_ιE (r : ℤ) : (CZ.involution (A := A)).star (D.σ r).ιE = (D.σ r).πE :=
  star_cut_ιE _ _

@[reassoc]
lemma πU_ιU' (r : ℤ) {Z : A.cz} (Y : P.C.X r ⟶ Z) :
    (D.σ r).πU ≫ (D.σ r).ιU ≫ Y = Y - (D.σ r).πE ≫ (D.σ r).ιE ≫ Y := by
  rw [← assoc, D.πU_ιU, sub_comp, id_comp, assoc]

/-- Moving a cast of `T` through `π_E ⋯ ι_E` (cast on the right). -/
lemma πE_thomIso_ιE {a b : ℤ} (h : a = b) {Z : A.cz} (Y : P.C.X b ⟶ Z) :
    (D.σ a).πE ≫ (D.thom.C.XIsoOfEq h).hom ≫ (D.σ b).ιE ≫ Y =
      (D.σ a).πE ≫ (D.σ a).ιE ≫ (P.C.XIsoOfEq h).hom ≫ Y := by
  subst h; simp

/-- Moving a cast of `T` through `π_E ⋯ ι_E` (cast on the left). -/
lemma πE_thomIso_ιE' {a b : ℤ} (h : a = b) {Z : A.cz} (Y : P.C.X b ⟶ Z) :
    (D.σ a).πE ≫ (D.thom.C.XIsoOfEq h).hom ≫ (D.σ b).ιE ≫ Y =
      (P.C.XIsoOfEq h).hom ≫ (D.σ b).πE ≫ (D.σ b).ιE ≫ Y := by
  subst h; simp

lemma star_d_E_cast {i a a' m : ℤ} (b : ℤ) (h : a' = a) (hm : m = i) (h₁ : a' = N + 1 - m)
    (h₂ : m = i) (h₃ : a = N + 1 - i) {Z : A.cz} (Y : P.C.X i ⟶ Z) :
    A.cz.inv.star (P.C.d a' b) ≫ (D.σ a').πE ≫ (D.σ a').ιE ≫ (P.C.XIsoOfEq h₁).hom ≫
      P.φ.f m ≫ (P.C.XIsoOfEq h₂).hom ≫ Y =
    A.cz.inv.star (P.C.d a b) ≫ (D.σ a).πE ≫ (D.σ a).ιE ≫ (P.C.XIsoOfEq h₃).hom ≫
      P.φ.f i ≫ Y := by
  subst h hm; simp

/-! ### The relative structure `δφ⁺` -/

/-- The components `ε ι_U φ π_U : S^{N-i} ⟶ S_{i+1}` of the relative structure. -/
def topPlus (ε : ℤˣ) (i j : ℤ) (hij : (ComplexShape.down ℤ).Rel j i) :
    (dualComplex A.cz.inv N D.subC).X i ⟶ D.subC.X j :=
  ε • ((D.σ (N - i)).ιU ≫ (φN P).f i ≫
    (P.C.XIsoOfEq (by simp only [ComplexShape.down_Rel] at hij; omega : i + 1 = j)).hom ≫
      (D.σ j).πU)

lemma topPlus_succ (ε : ℤˣ) (i : ℤ) (h : (ComplexShape.down ℤ).Rel (i + 1) i) :
    D.topPlus ε i (i + 1) h = ε • ((D.σ (N - i)).ιU ≫ (φN P).f i ≫ (D.σ (i + 1)).πU) := by
  simp [topPlus]

lemma deltaPlus_eq (hp : P.p = 𝟙 _) :
    dualHom A.cz.inv N D.jPlus ≫ (-D.thom.bdφ) ≫ D.jPlus =
      Homotopy.nullHomotopicMap' (D.topPlus N.negOnePow) := by
  ext i : 1
  rw [Homotopy.nullHomotopicMap'_f (k₂ := i + 1) (k₁ := i) (k₀ := i - 1) (by simp) (by simp),
    topPlus_succ]
  simp only [SymComplex.bdφ, D.bdP_eq_id hp, comp_id, Preadditive.neg_comp, Preadditive.comp_neg,
    neg_f_apply, comp_f, dualHom_f, jPlus_f, jPlusF, SymComplex.bdSwap_f,
    StrictInvolution.star_add, StrictInvolution.star_comp, add_comp, comp_add, assoc,
    SymComplex.star_fstX_swapF_assoc, SymComplex.star_sndX_swapF_assoc, Linear.units_smul_comp,
    Linear.comp_units_smul, inrX_fstX_assoc, inrX_sndX_assoc, inlX_fstX_assoc, inlX_sndX_assoc,
    zero_comp, comp_zero, add_zero, zero_add, smul_zero, compA, cross, SplitCx.cross,
    SplitCx.sub_d, topPlus, star_σ_πU, star_σ_ιU, star_σ_ιE,
    πU_ιU'_assoc, dualDesuspIso_hom_f, desuspMap_f, comp_sub, smul_sub, sub_comp]
  rw [D.πE_thomIso_ιE, D.πE_thomIso_ιE', star_φ_cast_assoc,
    D.star_d_E_cast (N - i) (show N - (i - 1) = N - i + 1 by omega) (show i - 1 + 1 = i by omega)
      (h₃ := by omega),
    φ_d_comm_assoc]
  have e₂ : (i * N).negOnePow * ((i + 1) * (N + 1 - (i + 1))).negOnePow = N.negOnePow := by
    rw [← Int.negOnePow_add, Int.negOnePow_eq_iff,
      show i * N + (i + 1) * (N + 1 - (i + 1)) - N = 2 * (i * N) - i * (i + 1) by ring]
    exact (even_two_mul _).sub (Int.even_mul_succ_self i)
  simp only [Preadditive.neg_comp, Preadditive.comp_neg, Linear.comp_units_smul,
    Linear.units_smul_comp, assoc, smul_smul, smul_neg, e₂, Int.negOnePow_add]
  abel

/-- **The relative structure of the upper pair** `δφ⁺ : j⁺^* (-∂θ) j⁺ ≃ 0`, with components
`(-1)^N ι_U φ π_U` (the restriction of `φ` to `S`). -/
def deltaPlus (hp : P.p = 𝟙 _) :
    Homotopy (dualHom A.cz.inv N D.jPlus ≫ (-D.thom.bdφ) ≫ D.jPlus) 0 :=
  homotopyCongr (Homotopy.nullHomotopy' (D.topPlus N.negOnePow)) (D.deltaPlus_eq hp).symm rfl

lemma deltaPlus_hom_of_rel (hp : P.p = 𝟙 _) {i j : ℤ} (h : (ComplexShape.down ℤ).Rel j i) :
    (D.deltaPlus hp).hom i j = D.topPlus N.negOnePow i j h := dite_eq_left h

lemma deltaPlus_hom_of_not_rel (hp : P.p = 𝟙 _) {i j : ℤ} (h : ¬ (ComplexShape.down ℤ).Rel j i) :
    (D.deltaPlus hp).hom i j = 0 := dite_eq_right h

lemma πU_eqToHom {a b : ℤ} (h : a = b) :
    (D.σ a).πU ≫ eqToHom (congrArg D.subC.X h) = (P.C.XIsoOfEq h).hom ≫ (D.σ b).πU := by
  subst h; simp

/-- `δφ⁺` is symmetric. -/
lemma deltaPlus_symm (hp : P.p = 𝟙 _) : IsSymmHomotopy A.cz.inv N (D.deltaPlus hp) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom]
  funext r r'
  simp only [transposeHomFamily]
  by_cases h : (ComplexShape.down ℤ).Rel r' r
  · have h' : (ComplexShape.down ℤ).Rel (N - r) (N - r') := by
      simp only [ComplexShape.down_Rel] at h ⊢; omega
    rw [D.deltaPlus_hom_of_rel hp h', D.deltaPlus_hom_of_rel hp h]
    obtain rfl : r' = r + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    simp only [topPlus, bidual_hom_f, StrictInvolution.star_units_smul, StrictInvolution.star_comp,
      star_σ_πU, star_σ_ιU, φN_f, BoundaryConstruction.star_XIsoOfEq_hom, Linear.units_smul_comp,
      Linear.comp_units_smul, assoc, smul_smul]
    erw [D.πU_eqToHom (sub_sub_cancel N (r + 1))]
    rw [XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, star_φ_cast_assoc P (N - (r + 1) + 1) (r + 1)]
    simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul,
      XIsoOfEq_rfl, Iso.refl_hom, id_comp]
    simp only [assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc]
    congr 1
    rw [← Int.negOnePow_add, ← Int.negOnePow_add, ← Int.negOnePow_add, Int.negOnePow_eq_iff]
    exact ⟨(r + 1) * (N - r), by ring⟩
  · have h' : ¬ (ComplexShape.down ℤ).Rel (N - r) (N - r') := by
      simp only [ComplexShape.down_Rel] at h ⊢; omega
    rw [D.deltaPlus_hom_of_not_rel hp h', D.deltaPlus_hom_of_not_rel hp h]
    simp



/-- The degreewise split sequence `0 ⟶ S ⟶ C ⟶ T ⟶ 0`. -/
@[simps]
def split₀ : DegreewiseSplit D.inclS D.q where
  t r := (D.σ r).πU
  s r := (D.σ r).ιE
  it r := (D.σ r).ιU_πU
  sq r := (D.σ r).ιE_πE
  total r := (add_comm _ _).trans (D.σ r).total

lemma glueHomotopy_hom {i j : ℤ} (h : (ComplexShape.down ℤ).Rel j i) :
    D.glueHomotopy.hom i j = D.glueHom i j h := by
  change (Homotopy.nullHomotopy' D.glueHom).hom i j + 0 = _
  rw [add_zero]
  exact dite_eq_left h

/-- `φ q^* : T^{N+1-*} ⟶ C`. -/
abbrev φq : dualComplex A.cz.inv (N + 1) D.thomC ⟶ P.C := dualHom A.cz.inv (N + 1) D.q ≫ P.φ

/-- The null-homotopy of `j⁺ ι_S inr : ∂T ⟶ Cone(φ q^*)`: the gluing homotopy followed by the
cone's null-homotopy of `φ q^* inr`. -/
def coneH : Homotopy (D.jPlus ≫ D.inclS ≫ inr D.φq) 0 :=
  (homotopyCongr (f' := D.jPlus ≫ D.inclS ≫ inr D.φq)
      (g' := coneFst D.thom.φ ≫ D.φq ≫ inr D.φq) (D.glueHomotopy.compRight (inr D.φq))
      (by simp only [assoc]) (by simp only [assoc])).trans
    (homotopyCongr (g' := 0) ((inrCompHomotopy D.φq down_exists_rel).compLeft (coneFst D.thom.φ))
      rfl (by simp))

/-- **`Cone(j⁺) ≅ Cone(φ q^*)`**, `(α, c; s) ↦ (α; ι_E c + ι_U s)` (here only the map). -/
def coneComp : cone D.jPlus ⟶ cone D.φq := desc D.jPlus (D.inclS ≫ inr D.φq) D.coneH

lemma inrX_coneComp (r : ℤ) :
    inrX D.jPlus r ≫ D.coneComp.f r = (D.σ r).ιU ≫ inrX D.φq r := by
  simp [coneComp]

lemma inlX_coneComp (r : ℤ) :
    inlX D.jPlus (r - 1) r (by simp) ≫ D.coneComp.f r =
      fstX D.thom.φ (r - 1 + 1) (r - 1) (by simp) ≫ inlX D.φq (r - 1) r (by simp) +
        sndX D.thom.φ (r - 1 + 1) ≫ (D.σ (r - 1 + 1)).ιE ≫
          (P.C.XIsoOfEq (by omega : r - 1 + 1 = r)).hom ≫ inrX D.φq r := by
  rw [coneComp, inlX_desc_f]
  simp only [coneH, Homotopy.trans_hom, homotopyCongr, Homotopy.compRight_hom,
    Homotopy.compLeft_hom]
  rw [D.glueHomotopy_hom (by simp), inrCompHomotopy_hom _ _ _ _ (by simp),
    add_comm (D.glueHom (r - 1) r _ ≫ _)]
  simp [glueHom]

/-- The degreewise inverse of `coneComp`: `(α; c) ↦ (α, π_E c; π_U c)`. -/
def coneCompInvF (r : ℤ) : (cone D.φq).X r ⟶ (cone D.jPlus).X r :=
  fstX D.φq r (r - 1) (by simp) ≫ inlX D.thom.φ (r - 1) (r - 1 + 1) (by simp) ≫
      inlX D.jPlus (r - 1) r (by simp) +
    sndX D.φq r ≫ ((D.σ r).πE ≫ (D.thomC.XIsoOfEq (by omega : r = r - 1 + 1)).hom ≫
      inrX D.thom.φ (r - 1 + 1) ≫ inlX D.jPlus (r - 1) r (by simp) + (D.σ r).πU ≫ inrX D.jPlus r)

@[reassoc (attr := simp)] lemma σ_ιU_πE (r : ℤ) : (D.σ r).ιU ≫ (D.σ r).πE = 0 := (D.σ r).ιU_πE
@[reassoc (attr := simp)] lemma σ_ιU_πU (r : ℤ) : (D.σ r).ιU ≫ (D.σ r).πU = 𝟙 _ := (D.σ r).ιU_πU
@[reassoc (attr := simp)] lemma σ_ιE_πE (r : ℤ) : (D.σ r).ιE ≫ (D.σ r).πE = 𝟙 _ := (D.σ r).ιE_πE
@[reassoc (attr := simp)] lemma σ_ιE_πU (r : ℤ) : (D.σ r).ιE ≫ (D.σ r).πU = 0 := (D.σ r).ιE_πU

@[reassoc]
lemma ιE_cast_πE {a b : ℤ} (h : a = b) :
    (D.σ a).ιE ≫ (P.C.XIsoOfEq h).hom ≫ (D.σ b).πE ≫ (D.thomC.XIsoOfEq h.symm).hom = 𝟙 _ := by
  subst h; simp [Splitting.ιE_πE]

@[reassoc]
lemma ιE_cast_πU {a b : ℤ} (h : a = b) :
    (D.σ a).ιE ≫ (P.C.XIsoOfEq h).hom ≫ (D.σ b).πU = 0 := by
  subst h; simp [Splitting.ιE_πU]

@[reassoc]
lemma πE_cast_ιE {a b : ℤ} (h : a = b) :
    (D.σ a).πE ≫ (D.thomC.XIsoOfEq h).hom ≫ (D.σ b).ιE ≫ (P.C.XIsoOfEq h.symm).hom =
      (D.σ a).πE ≫ (D.σ a).ιE := by
  subst h; simp

lemma coneComp_inv (r : ℤ) : D.coneComp.f r ≫ D.coneCompInvF r = 𝟙 _ := by
  apply ext_from_X D.jPlus (r - 1) r (by simp)
  · rw [reassoc_of% D.inlX_coneComp]
    erw [comp_id]
    apply ext_from_X D.thom.φ (r - 1) (r - 1 + 1) (by simp)
    · simp [coneCompInvF]
    · simp [coneCompInvF, D.ιE_cast_πU_assoc, D.ιE_cast_πE_assoc]
  · rw [reassoc_of% D.inrX_coneComp]
    erw [comp_id]
    simp [coneCompInvF]

lemma inv_coneComp (r : ℤ) : D.coneCompInvF r ≫ D.coneComp.f r = 𝟙 _ := by
  apply ext_from_X D.φq (r - 1) r (by simp)
  · simp [coneCompInvF, D.inlX_coneComp]
  · simp [coneCompInvF, D.inlX_coneComp, D.inrX_coneComp, D.πE_cast_ιE_assoc]
    simp only [← assoc, ← add_comp, Splitting.total, id_comp]

@[reassoc]
lemma coneComp_fstX (r : ℤ) :
    D.coneComp.f r ≫ fstX D.φq r (r - 1) (by simp) =
      fstX D.jPlus r (r - 1) (by simp) ≫ fstX D.thom.φ (r - 1 + 1) (r - 1) (by simp) := by
  apply ext_from_X D.jPlus (r - 1) r (by simp)
  · simp [reassoc_of% D.inlX_coneComp]
  · simp [reassoc_of% D.inrX_coneComp]

@[reassoc]
lemma coneComp_sndX (r : ℤ) :
    D.coneComp.f r ≫ sndX D.φq r =
      fstX D.jPlus r (r - 1) (by simp) ≫ sndX D.thom.φ (r - 1 + 1) ≫ (D.σ (r - 1 + 1)).ιE ≫
        (P.C.XIsoOfEq (by omega : r - 1 + 1 = r)).hom + sndX D.jPlus r ≫ (D.σ r).ιU := by
  apply ext_from_X D.jPlus (r - 1) r (by simp)
  · simp [reassoc_of% D.inlX_coneComp]
  · simp [reassoc_of% D.inrX_coneComp]

section Casts

variable {K L : ChainComplex A.cz ℤ} (f : K ⟶ L)

@[reassoc]
lemma cone_inrX_eqToHom {i i' : ℤ} (h : i = i') :
    inrX f i ≫ eqToHom (congrArg (homotopyCofiber f).X h) = (L.XIsoOfEq h).hom ≫ inrX f i' := by
  subst h; simp

@[reassoc]
lemma cone_inlX_eqToHom {k i i' : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) (h : i = i') :
    inlX f k i hk ≫ eqToHom (congrArg (homotopyCofiber f).X h) =
      (K.XIsoOfEq (show k = i' - 1 by simp only [ComplexShape.down_Rel] at hk; omega)).hom ≫
        inlX f (i' - 1) i' (by simp) := by
  subst h
  obtain rfl : k = i - 1 := by simp only [ComplexShape.down_Rel] at hk; omega
  simp

/-- The components of the transposed relative duality map `TΨ : D^{N+1-*} ⟶ Cone(j)`. -/
lemma transposeHom_relDuality_f {B : ChainComplex A.cz ℤ} {j : B ⟶ L}
    {φ : dualComplex A.cz.inv N B ⟶ B} (H : Homotopy (dualHom A.cz.inv N j ≫ φ ≫ j) 0) (r : ℤ) :
    (transposeHom A.cz.inv (N + 1) (relDuality H)).f r = (r * (N + 1 - r)).negOnePow •
      (A.cz.inv.star (relTop H (N + 1 - r)) ≫
          (L.XIsoOfEq (by omega : N + 1 - (N + 1 - r) = r)).hom ≫ inrX j r +
        (N + 1 - r + 1).negOnePow • A.cz.inv.star (j.f (N + 1 - r)) ≫
          A.cz.inv.star (φ.f (N + 1 - r)) ≫
            (B.XIsoOfEq (by omega : N - (N + 1 - r) = r - 1)).hom ≫
              inlX j (r - 1) r (by simp)) := by
  rw [transposeHom_f, relDuality_f]
  simp only [StrictInvolution.star_add, StrictInvolution.star_comp,
    StrictInvolution.star_units_smul, StrictInvolution.star_star, add_comp, assoc,
    Linear.units_smul_comp]
  rw [cone_inrX_eqToHom (h := by omega), cone_inlX_eqToHom (h := by omega)]

end Casts

@[reassoc]
lemma bdC_cast_fstX {a b : ℤ} (h : a = b) :
    (D.thom.bdC.XIsoOfEq h).hom ≫ fstX D.thom.φ (b + 1) b (by simp) =
      fstX D.thom.φ (a + 1) a (by simp) ≫
        ((dualComplex A.cz.inv (N + 1) D.thomC).XIsoOfEq h).hom := by
  subst h; simp

@[reassoc]
lemma bdC_cast_sndX {a b : ℤ} (h : a = b) :
    (D.thom.bdC.XIsoOfEq h).hom ≫ sndX D.thom.φ (b + 1) =
      sndX D.thom.φ (a + 1) ≫ (D.thomC.XIsoOfEq (by omega : a + 1 = b + 1)).hom := by
  subst h; simp

@[reassoc]
lemma star_d_πE_cast {a m : ℤ} (h : a = m) (b : ℤ) :
    A.cz.inv.star (P.C.d a b) ≫ (D.σ a).πE ≫ (D.thomC.XIsoOfEq h).hom =
      A.cz.inv.star (P.C.d m b) ≫ (D.σ m).πE := by
  subst h; simp

lemma star_d_πE_cast₂ {a m c : ℤ} (h : a = c) (h' : c = m) (b : ℤ) :
    A.cz.inv.star (P.C.d a b) ≫ (D.σ a).πE ≫ (D.thom.C.XIsoOfEq h).hom ≫
        (D.thomC.XIsoOfEq h').hom = A.cz.inv.star (P.C.d m b) ≫ (D.σ m).πE := by
  subst h h'; simp

@[reassoc]
lemma πE_cast_ιE_cast {a b c : ℤ} (h : a = b) (h' : b = c) :
    (D.σ a).πE ≫ (D.thomC.XIsoOfEq h).hom ≫ (D.σ b).ιE ≫ (P.C.XIsoOfEq h').hom =
      (P.C.XIsoOfEq (h.trans h')).hom ≫ (D.σ c).πE ≫ (D.σ c).ιE := by
  subst h h'; simp

@[reassoc]
lemma πU_cast {a b : ℤ} (h : a = b) :
    (D.σ a).πU ≫ (D.subC.XIsoOfEq h).hom = (P.C.XIsoOfEq h).hom ≫ (D.σ b).πU := by
  subst h; simp

lemma relTop_deltaPlus_aux {k m a : ℤ} (hm : m = k) (ha : a = N + 1 - k) (h₀ : N + 1 - k = a)
    (h₁ : a = N + 1 - m) (h₂ : m = k) :
    (D.subC.XIsoOfEq h₀).hom ≫ (D.σ a).ιU ≫ (P.C.XIsoOfEq h₁).hom ≫ P.φ.f m ≫
      (P.C.XIsoOfEq h₂).hom ≫ (D.σ k).πU = (D.σ (N + 1 - k)).ιU ≫ P.φ.f k ≫ (D.σ k).πU := by
  subst hm ha; simp

/-- The relative top structure of the upper pair is `(-1)^N ι_U φ π_U`. -/
lemma relTop_deltaPlus (hp : P.p = 𝟙 _) (k : ℤ) :
    relTop (D.deltaPlus hp) k = N.negOnePow • ((D.σ (N + 1 - k)).ιU ≫ P.φ.f k ≫ (D.σ k).πU) := by
  rw [relTop, D.deltaPlus_hom_of_rel hp (by simp), topPlus, Linear.comp_units_smul, φN_f]
  simp only [assoc]
  rw [D.relTop_deltaPlus_aux (by omega) (by omega)]

@[reassoc]
lemma πE_cast₂_ιE_cast {a b b' c : ℤ} (h : a = b) (h₀ : b = b') (h' : b' = c) :
    (D.σ a).πE ≫ (D.thom.C.XIsoOfEq h).hom ≫ (D.thomC.XIsoOfEq h₀).hom ≫ (D.σ b').ιE ≫
      (P.C.XIsoOfEq h').hom = (P.C.XIsoOfEq (h.trans (h₀.trans h'))).hom ≫ (D.σ c).πE ≫
        (D.σ c).ιE := by
  subst h h₀ h'; simp

/-- The dual degreewise split sequence `0 ⟶ T^{N+1-*} ⟶ C^{N+1-*} ⟶ S^{N+1-*} ⟶ 0`. -/
abbrev split₁ := D.split₀.dual A.cz.inv (N + 1)

/-- `Cone(q^*) ⟶ Cone(φ q^*)`, induced by `φ`. -/
abbrev coneφ : cone (dualHom A.cz.inv (N + 1) D.q) ⟶ cone D.φq :=
  coneMap (j := dualHom A.cz.inv (N + 1) D.q) (j' := D.φq) (𝟙 _) P.φ (by simp [φq])

lemma TΨ_comp_coneComp (hp : P.p = 𝟙 _) :
    transposeHom A.cz.inv (N + 1) (relDuality (D.deltaPlus hp)) ≫ D.coneComp =
      N.negOnePow • (cokerToCone D.split₁ ≫ D.coneφ) := by
  ext r : 1
  apply ext_to_X D.φq r (r - 1) (by simp)
  · rw [comp_f, assoc, D.coneComp_fstX, transposeHom_relDuality_f]
    simp only [comp_f, assoc, Linear.units_smul_comp, Linear.comp_units_smul, StrictInvolution.star_add,
      StrictInvolution.star_comp, add_comp, comp_add, HomologicalComplex.units_smul_f_apply, cokerToCone_f, coneMap_f_fstX,
      sub_comp, inrX_fstX_assoc,
      inlX_fstX_assoc, zero_comp, comp_zero, zero_add, add_zero,
      neg_f_apply, SymComplex.bdφ, comp_f, D.bdP_eq_id hp, id_f, comp_id, StrictInvolution.star_neg,
      Preadditive.neg_comp, Preadditive.comp_neg, SymComplex.bdSwap_f, SymComplex.star_swapF,
      jPlus_f, jPlusF, cone.star_fstX_inrX_assoc, cone.star_sndX_inrX_assoc,
      cone.star_fstX_inlX_assoc, cone.star_sndX_inlX_assoc]
    rw [D.bdC_cast_fstX]
    simp only [inlX_fstX_assoc, inrX_fstX_assoc, inlX_fstX, inrX_fstX, zero_comp, comp_zero,
      smul_zero, add_zero, comp_id, zero_sub, smul_neg, DegreewiseSplit.dual_s, DegreewiseSplit.dual_t, split₀_s, split₀_t,
      star_σ_πU, star_σ_ιE, cross, SplitCx.cross, StrictInvolution.star_comp, assoc,
      BoundaryConstruction.dualComplex_XIsoOfEq_hom]
    rw [D.star_d_πE_cast₂, smul_smul, smul_smul, smul_smul, neg_inj]
    congr 1
    rw [← Int.negOnePow_add, ← Int.negOnePow_add, ← Int.negOnePow_add, Int.negOnePow_eq_iff]
    have key : Even (2 * ((N + 1 - r) * r - r + 1) + (N + 1 - r) * (N + 1 - r - 1)) :=
      (even_two_mul _).add (Int.even_mul_pred_self _)
    convert key using 1
    ring
  · rw [comp_f, assoc, D.coneComp_sndX, transposeHom_relDuality_f]
    simp only [comp_add, Linear.units_smul_comp, add_comp, assoc, inrX_fstX_assoc,
      inrX_sndX_assoc, inlX_fstX_assoc, inlX_sndX_assoc, zero_comp, comp_zero, smul_zero,
      add_zero, zero_add, D.bdC_cast_sndX_assoc, neg_f_apply, SymComplex.bdφ, comp_f,
      D.bdP_eq_id hp, comp_id, StrictInvolution.star_neg, Preadditive.neg_comp,
      Preadditive.comp_neg, SymComplex.bdSwap_f, SymComplex.star_swapF, jPlus_f, jPlusF,
      StrictInvolution.star_add, StrictInvolution.star_comp, StrictInvolution.star_units_smul,
      cone.star_fstX_inrX_assoc, cone.star_sndX_inrX_assoc, cone.star_fstX_inlX_assoc,
      cone.star_sndX_inlX_assoc, Linear.comp_units_smul, D.relTop_deltaPlus hp, compA,
      star_σ_πU, star_σ_ιU, star_σ_ιE, D.πU_cast_assoc,
      HomologicalComplex.units_smul_f_apply, cokerToCone_f, coneMap_f_sndX, sub_comp,
      DegreewiseSplit.dual_s, split₀_t, smul_neg]
    rw [D.πE_cast₂_ιE_cast]
    simp only [neg_zero, add_zero, sub_zero]
    rw [star_φ_cast_assoc, star_φ_cast_assoc]
    simp only [XIsoOfEq_rfl, Iso.refl_hom, id_comp, Linear.units_smul_comp,
      Linear.comp_units_smul, smul_smul]
    have c₁ : (r * (N + 1 - r)).negOnePow * ((N + 1 - r + 1).negOnePow *
        ((N + (N + 1 - r)).negOnePow * (r * (N + 1 - r)).negOnePow)) = -N.negOnePow := by
      rw [← Int.negOnePow_succ, ← Int.negOnePow_add, ← Int.negOnePow_add, ← Int.negOnePow_add,
        Int.negOnePow_eq_iff]
      exact ⟨r * (N + 1 - r) + (N + 1 - r), by ring⟩
    have c₂ : (r * (N + 1 - r)).negOnePow * (N.negOnePow * (r * (N + 1 - r)).negOnePow) =
        N.negOnePow := by
      rw [← Int.negOnePow_add, ← Int.negOnePow_add, Int.negOnePow_eq_iff]
      exact ⟨r * (N + 1 - r), by ring⟩
    rw [c₁, c₂, Units.neg_smul, neg_neg, ← smul_add, ← Preadditive.comp_add, ← Preadditive.comp_add,
      (D.σ r).total, comp_id]

instance (r : ℤ) : IsIso (D.coneComp.f r) :=
  ⟨⟨D.coneCompInvF r, D.coneComp_inv r, D.inv_coneComp r⟩⟩

instance : IsIso D.coneComp := HomologicalComplex.Hom.isIso_of_components _

/-- `φ` is an honest homotopy equivalence `C^{N+1-*} ≃ C` (`P.p = 1`). -/
lemma isKarEquiv_φ (hp : P.p = 𝟙 _) : IsKarEquiv (𝟙 _) (𝟙 _) P.φ := by
  have h := P.poincare
  rw [isPoincare_iff, hp, dualHom_id] at h
  exact h

lemma isKarEquiv_coneφ (hp : P.p = 𝟙 _) : IsKarEquiv (𝟙 _) (𝟙 _) D.coneφ := by
  have h := isKarEquiv_coneMap (B := dualComplex A.cz.inv (N + 1) D.thomC)
    (pB := 𝟙 _) (pD := 𝟙 _) (pB' := 𝟙 _) (pD' := 𝟙 _) (j := dualHom A.cz.inv (N + 1) D.q)
    (j' := D.φq) (by simp) (by simp) (by simp) (by simp) (by simp) (by simp)
    (m := 𝟙 _) (n := P.φ) (by simp) (by simp) (by simp [φq])
    ⟨𝟙 _, by simp, ⟨Homotopy.ofEq (by simp)⟩, ⟨Homotopy.ofEq (by simp)⟩⟩ (isKarEquiv_φ hp)
  rwa [coneMap_id, coneMap_id] at h

/-- The transposed relative duality map of the upper pair is a homotopy equivalence. -/
lemma isKarEquiv_TΨ (hp : P.p = 𝟙 _) :
    IsKarEquiv (𝟙 _) (𝟙 _) (transposeHom A.cz.inv (N + 1) (relDuality (D.deltaPlus hp))) := by
  obtain ⟨E₂, hE₂⟩ := (isKarEquiv_id_iff _).mp (D.isKarEquiv_coneφ hp)
  let E : HomotopyEquiv (dualComplex A.cz.inv (N + 1) D.subC) (cone D.jPlus) :=
    ((coneToCokerEquiv D.split₁).symm.trans E₂).trans (HomotopyEquiv.ofIso (asIso D.coneComp).symm)
  have hE : E.hom = (cokerToCone D.split₁ ≫ D.coneφ) ≫ inv D.coneComp := by
    simp [E, HomotopyEquiv.trans, HomotopyEquiv.symm, coneToCokerEquiv, hE₂, HomotopyEquiv.ofIso]
  have key : transposeHom A.cz.inv (N + 1) (relDuality (D.deltaPlus hp)) =
      N.negOnePow • E.hom := by
    rw [hE, ← Linear.units_smul_comp, ← D.TΨ_comp_coneComp hp, assoc, IsIso.hom_inv_id, comp_id]
  apply (isKarEquiv_id_iff _).mpr
  rcases Int.units_eq_one_or N.negOnePow with h | h
  · exact ⟨E, by rw [key, h, one_smul]⟩
  · exact ⟨HomotopyEquiv.negHom E, by rw [key, h, Units.neg_smul, one_smul]; rfl⟩

/-- **The upper pair is Poincaré**: its relative duality map `Ψ⁺ : Cone(j⁺)^{N+1-*} ⟶ S` is a
homotopy equivalence. -/
theorem isKarEquiv_relDualityPlus (hp : P.p = 𝟙 _) :
    IsKarEquiv (𝟙 _) (𝟙 _) (relDuality (D.deltaPlus hp)) := by
  have h := (D.isKarEquiv_TΨ hp)
  rw [← dualHom_id A.cz.inv (N + 1)] at h
  have h' := h.transposeHom (by simp) (by simp)
  rwa [transposeHom_transposeHom, dualHom_id] at h'


/-! ### The raw upper pair and its truncation -/

include D in
lemma isZero_subC (hp : P.p = 𝟙 _) {r : ℤ} (hr : r < 0 ∨ N + 1 < r) : IsZero (D.subC.X r) := by
  have h := isZero_X_of_p_eq_id hp hr
  rw [IsZero.iff_id_eq_zero]
  change 𝟙 (D.σ r).U = 0
  rw [← (D.σ r).ιU_πU, h.eq_of_src (D.σ r).πU 0, comp_zero]

/-- **The raw upper pair** `(j⁺ : ∂T ⟶ S, (δφ⁺, -∂θ))`, a Poincaré pair whose boundary lives in
`[-1, N+1]`. -/
def rawUpperPair (hp : P.p = 𝟙 _) : RawPair A.cz.inv N where
  C := D.thom.bdC
  p := D.thom.bdP
  p_idem := D.thom.bdP_idem
  φ := -D.thom.bdφ
  φ_kar := by simp [D.thom.bdφ_kar]
  φ_symm := D.thom.bdφ_symm.neg
  φ_poincare := D.thom.bdφ_poincare.neg
  D := D.subC
  pD := 𝟙 _
  pD_idem := by simp
  support r hr := (D.isZero_subC hp hr).eq_of_src _ _
  j := D.jPlus
  j_kar := by rw [D.bdP_eq_id hp]; simp
  δφ := D.deltaPlus hp
  δφ_kar r r' := by simp
  symm := D.deltaPlus_symm hp
  poincare := by
    have key : ∀ h : D.thom.bdP ≫ D.jPlus = D.jPlus ≫ 𝟙 D.subC,
        coneMap (j := D.jPlus) (j' := D.jPlus) D.thom.bdP (𝟙 D.subC) h = 𝟙 _ := by
      rw [D.bdP_eq_id hp]; intro h; exact coneMap_id _
    rw [key, dualHom_id]
    exact D.isKarEquiv_relDualityPlus hp

variable {D} (S : D.Sec) (hp : P.p = 𝟙 _) (hN : 0 ≤ N)

/-- **The upper cut pair** `X⁺`: the raw upper pair transported along the **same** boundary
truncation as the lower pair, an `(N+1)`-dimensional Poincaré pair over `C_ℤ(A)` with interior
`S` in the positive half-line and boundary `-∂` (`upperPair_bd`). -/
def upperPair : SymPair A.cz.inv N :=
  (D.rawUpperPair hp).transportBd (truncEquiv S hp hN) (truncIdem_idem S hp hN)
    (truncIdem_support S hp hN)

lemma upperPair_D : (upperPair S hp hN).D = D.subC := rfl

lemma upperPair_j : (upperPair S hp hN).j = (truncEquiv S hp hN).g ≫ D.jPlus := rfl

/-- **The upper and lower cut pairs have opposite boundaries**: `∂X⁺ = -∂X⁻`, so they glue
(`SymPair.union`). -/
theorem upperPair_bd : (upperPair S hp hN).bd = (lowerPair S hp hN).bd.neg :=
  SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq (by
    simp [upperPair, lowerPair, rawUpperPair, RawPair.transportBd, RawPair.bdTransport]
    rfl))

lemma upperPair_D_posHalf (r : ℤ) : posHalf A ((upperPair S hp hN).D.X r) := D.subC_posHalf r

/-- **The cut union** `X⁻ ∪_∂ X⁺`, a closed `(N+1)`-dimensional Poincaré complex over
`C_ℤ(A)`. -/
def cutUnion : SymPoincare A.cz.inv (N + 1) :=
  SymPair.union (lowerPair S hp hN) (upperPair S hp hN) (upperPair_bd S hp hN)

end CutData

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_006

-- Source: HSFormal.LTheory.Model.CutHalf
section _Consolidated_007

@[expose] public section

/-!
# The two cut pairs with a common window boundary, and half-line vanishing
(lower L-theory model, module 22, part 7)

For an honest free `(N+1)`-dimensional Poincaré complex `P` over `C_ℤ(A)` (`N ≥ 0`):

* `CZ.exists_cutPairs`: there are `(N+1)`-dimensional Poincaré pairs `X⁻`, `X⁺` over `C_ℤ(A)`
  with **opposite boundaries** `∂X⁺ = -∂X⁻` (so `SymPair.union X⁻ X⁺` is defined), the interior
  of `X⁻` in the negative half-line, the interior of `X⁺` in the positive half-line, and the
  common boundary on **bounded** (window) objects, homotopy isometric to a complex over
  `C_ℤ^{bdd}(A)`.  They are the lower and upper cut pairs (`lowerPair`, `upperPair`) transported
  once more along the window equivalence of `exists_lowerPair_window` (`SymPair.transportBd`
  allows a different boundary complex): `lowerPairW`, `upperPairW`, `upperPairW_bd`.
* `CZ.cls_union_eq_zero_of_negHalf`/`_of_posHalf`: the union of two pairs all of whose chain
  objects (interiors and common boundary) lie in the negative (positive) half-line has class `0`
  in `Lconc (C_ℤ A) (N+1)`: it is the image of a complex over `C_{ℤ≤}(A)` (`SymPoincare.lift`),
  and `Lconc (C_{ℤ≤} A) = 0` by the Eilenberg swindle (`Lconc.czNeg_eq_zero`).  Window objects
  lie in both half-lines, so after the window transport the unions `X⁻ ∪ Z` with `Z` over the
  negative half-line (e.g. a reflected half of a line complex) vanish.

## Status of `DecBij` (module 22) after this file

Done (compiled): window category `≃ A` (`CutWindow`); threshold cuts, Thom complex Poincaré mod
bounded (`CutComplex`); truncation of raw boundaries (`CutTrunc`); lower pair with window
boundary (`CutBoundary`); complement chain map `j⁺` and gluing homotopy (`CutComplement`);
upper pair `X⁺` with relative structure `(-1)^N ι_U φ π_U`, Poincaré duality, boundary exactly
`-∂X⁻`, and `cutUnion = X⁻ ∪ X⁺` (`CutUpper`); window transports and half-line vanishing (this
file); outer two-out-of-three for Kar ladders (`KarTwoOutOfThree`).

Remaining, in order:
1. *`cutUnion ≃ ±P` (homotopy isometry).*  The comparison is `g = desc u α (e.g H)` on
   `Cone(u)`, `u = (j⁻, j⁺)` truncated by `c = truncIdem`, with `α = (φ q^*, -ι_S)` and `H` the
   gluing homotopy (`glueHomotopy`); it is a Kar equivalence by `isKarEquiv_middle` on the ladder
   `S ⟶ Cone(u) ⟶ Cone(j⁻)` over `S ⟶ C ⟶ T` (right map `coneπ ∘ coneMap c 1`).  For the
   structure, replace `δφZ` by `Hns` (`relTopDiffHomotopy`, as in `relDualityδφZHomotopy`) and
   push `relTop Hns = ι_W δφ⁻ ι_W^* + (K'^*(-φ_B)β' + c'^*φ_B K') + ι_Y δφ⁺ ι_Y^*` along `g`:
   `g ι_W = φ q^*`, `g ι_Y = -ι_S`, `g K' = c H`.  Before truncation the three terms give the
   `E⊗E`, mixed and `U⊗U` blocks of `φ` (the `U⊗U` block is `(-1)^N π_U ι_U φ π_U ι_U`, so the
   expected answer is `cutUnion ≃ (-1)^N P`); the truncation contributes the terms of
   `W : c^* ∂φ c ≃ ∂φ` (`RawPair.bdW`) in `δφ⁻ = j⁻ W j⁻^*`, `δφ⁺ + j⁺ W j⁺^*` and
   `φ_B = c^* ∂φ c`, which cancel up to the homotopy `W` conjugated by `H`, `j⁻`, `j⁺`.
   (Not done: the components of `W`, built from `cancelHomotopy` of the two `KarCancel` steps,
   make this a long but finite computation.)
2. *Relation (R)* `[Y ∪ Z] - [Y' ∪ Z] = [Y ∪ Y'.neg]` (needs gluing a triad along a face;
   `Triads` has `TriadOn`, faces, `cylinder`, `ofRel`, `RelCobordant`, but no gluing).
3. *Line cut* (needs `LineComplex`/`FreeLine`): cut `L.freeSym Q` at `t_r = r`; its lower
   boundary is homotopy isometric to `±(Q at 0)`; the sign is the boundary-pair sign `(-1)^N`
   (`LiftingPair.bdPair_isometric`) times the line signs (`s_N = +1` for `X ⊗ ℝ`, `t_N = -1` for
   its quotient, `LineNatural.pair_toQuot`); not computed.
4. With 1–3: surjectivity `[P] = ±[L Q]` via `[P] - [L Q] = [X⁻ ∪ L⁻.neg] + [L⁺.neg ∪ X⁺]` and
   `cls_union_eq_zero_of_negHalf/_of_posHalf`; injectivity by the relative cut of a free
   null-cobordism (`BoundaryConstructionRel` + triads); then `dec_bij`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

namespace CZ

variable {A : InvCat} {N : ℤ}

/-! ### Objects of cones, sums and unions in an additive subcategory -/

section Objects

variable (U : ObjectProperty A.cz) [IsAdditiveSub U]

lemma cone_X_mem {K L : ChainComplex A.cz ℤ} (f : K ⟶ L) (hK : ∀ r, U (K.X r))
    (hL : ∀ r, U (L.X r)) (r : ℤ) : U ((cone f).X r) :=
  U.prop_of_iso (XIsoBiprod f r (r - 1) (by simp)).symm
    (IsAdditiveSub.biprod_mem _ (BinaryBiproduct.isBilimit _ _) (hK _) (hL _))

lemma sumComplex_X_mem {K L : ChainComplex A.cz ℤ} (b : ∀ r, BinaryBicone (K.X r) (L.X r))
    (hb : ∀ r, (b r).IsBilimit) (hK : ∀ r, U (K.X r)) (hL : ∀ r, U (L.X r)) (r : ℤ) :
    U ((sumComplex b).X r) :=
  IsAdditiveSub.biprod_mem _ (hb r) (hK r) (hL r)

lemma PairOn.cast_D {J : StrictInvolution A.cz} {P Q : SymPoincare J N} (h : P = Q)
    (T : PairOn P) : (h ▸ T).D = T.D := by
  subst h; rfl

/-- The chain objects of a union lie in `U` if those of both interiors and of the boundary do. -/
lemma union_X_mem (X Y : SymPair A.cz.inv N) (h : Y.bd = X.bd.neg)
    (hX : ∀ r, U (X.D.X r)) (hY : ∀ r, U (Y.D.X r)) (hB : ∀ r, U (X.bd.C.X r)) (r : ℤ) :
    U ((SymPair.union X Y h).C.X r) := by
  refine cone_X_mem U _ hB (fun r ↦ sumComplex_X_mem U _ (fun _ ↦ BinaryBiproduct.isBilimit _ _)
    hX (fun r ↦ ?_) r) r
  change U ((h ▸ Y.toPairOn).D.X r)
  rw [PairOn.cast_D]
  exact hY r

end Objects

/-- A closed complex over `C_ℤ(A)` with all chain objects in the negative half-line has class
`0` (Eilenberg swindle on `C_{ℤ≤}(A)`). -/
theorem cls_eq_zero_of_negHalf {M : ℤ} (P : SymPoincare A.cz.inv M)
    (h : ∀ r, negHalf A (P.C.X r)) : Lconc.cls P = 0 := by
  have e : P = (P.lift h).map (A.cz.subIncl (negHalf A)) := rfl
  have h0 : (Lconc.cls (P.lift h) : Lconc A.czNeg M) = 0 := Lconc.czNeg_eq_zero A _
  rw [e, ← Lconc.map_cls, h0, map_zero]

/-- A closed complex over `C_ℤ(A)` with all chain objects in the positive half-line has class
`0`. -/
theorem cls_eq_zero_of_posHalf {M : ℤ} (P : SymPoincare A.cz.inv M)
    (h : ∀ r, posHalf A (P.C.X r)) : Lconc.cls P = 0 := by
  have e : P = (P.lift h).map (A.cz.subIncl (posHalf A)) := rfl
  have h0 : (Lconc.cls (P.lift h) : Lconc A.czPos M) = 0 := Lconc.czPos_eq_zero A _
  rw [e, ← Lconc.map_cls, h0, map_zero]

/-- **Half-line vanishing for unions**: the union of two pairs whose interiors and common
boundary lie in the negative half-line is `0` in `Lconc (C_ℤ A) (N+1)`. -/
theorem cls_union_eq_zero_of_negHalf (X Y : SymPair A.cz.inv N) (h : Y.bd = X.bd.neg)
    (hX : ∀ r, negHalf A (X.D.X r)) (hY : ∀ r, negHalf A (Y.D.X r))
    (hB : ∀ r, negHalf A (X.bd.C.X r)) : Lconc.cls (SymPair.union X Y h) = 0 :=
  cls_eq_zero_of_negHalf _ (union_X_mem _ X Y h hX hY hB)

/-- **Half-line vanishing for unions**, positive half-line. -/
theorem cls_union_eq_zero_of_posHalf (X Y : SymPair A.cz.inv N) (h : Y.bd = X.bd.neg)
    (hX : ∀ r, posHalf A (X.D.X r)) (hY : ∀ r, posHalf A (Y.D.X r))
    (hB : ∀ r, posHalf A (X.bd.C.X r)) : Lconc.cls (SymPair.union X Y h) = 0 :=
  cls_eq_zero_of_posHalf _ (union_X_mem _ X Y h hX hY hB)

/-! ### The two cut pairs over a common window boundary -/

namespace CutData

variable {P : SymPoincare A.cz.inv (N + 1)} {D : CutData P} (S : D.Sec) (hp : P.p = 𝟙 _)
  (hN : 0 ≤ N) {Q : SymPoincare A.czBdd.inv N}
  (e : (lowerPair S hp hN).bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A))))

/-- The lower cut pair with its boundary transported to the window complex. -/
def lowerPairW : SymPair A.cz.inv N :=
  (lowerPair S hp hN).transportBd e.toKarHtpyEquiv (Q.map (A.cz.subIncl (bdd A))).p_idem
    (Q.map (A.cz.subIncl (bdd A))).support

/-- The upper cut pair with its boundary transported to the window complex (along the same
equivalence). -/
def upperPairW : SymPair A.cz.inv N :=
  (upperPair S hp hN).transportBd e.toKarHtpyEquiv (Q.map (A.cz.subIncl (bdd A))).p_idem
    (Q.map (A.cz.subIncl (bdd A))).support

theorem upperPairW_bd : (upperPairW S hp hN e).bd = (lowerPairW S hp hN e).bd.neg :=
  SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq (by
    simp [upperPairW, lowerPairW, SymPair.transportBd, SymPoincare.transport, upperPair,
      lowerPair, rawUpperPair, RawPair.transportBd, RawPair.bdTransport]
    rfl))

lemma lowerPairW_D_negHalf (r : ℤ) : negHalf A ((lowerPairW S hp hN e).D.X r) :=
  lowerPair_D_negHalf S hp hN r

lemma upperPairW_D_posHalf (r : ℤ) : posHalf A ((upperPairW S hp hN e).D.X r) :=
  upperPair_D_posHalf S hp hN r

lemma lowerPairW_bd_bdd (r : ℤ) : bdd A ((lowerPairW S hp hN e).bd.C.X r) :=
  (Q.C.X r).property

/-- The window boundary is homotopy isometric to `Q`. -/
def lowerPairW_bdIsometry :
    (lowerPairW S hp hN e).bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A))) :=
  ((lowerPair S hp hN).bd.transportIsometry _ _ e.toKarHtpyEquiv).symm.trans e

end CutData

/-- **Algebraic transversality for honest free complexes over `C_ℤ(A)`** (the half of the
`DecBij` input that needs neither the line complex nor triads): every honest free
`(N+1)`-dimensional Poincaré complex `P` over `C_ℤ(A)` (`N ≥ 0`) admits `(N+1)`-dimensional
Poincaré pairs `X⁻`, `X⁺` with **opposite boundaries** `∂X⁺ = -∂X⁻`, interiors in the negative
resp. positive half-line, and common boundary on bounded objects, homotopy isometric to a
complex over `C_ℤ^{bdd}(A)` (`≃ A`, `Lconc.czBddEquiv`).  (The cut pairs; that `P` is homotopy
isometric to `X⁻ ∪ X⁺` is not proved here.) -/
theorem exists_cutPairs (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    ∃ (X Y : SymPair A.cz.inv N) (_ : Y.bd = X.bd.neg) (Q : SymPoincare A.czBdd.inv N),
      (∀ r, negHalf A (X.D.X r)) ∧ (∀ r, posHalf A (Y.D.X r)) ∧ (∀ r, bdd A (X.bd.C.X r)) ∧
      Nonempty (X.bd.HomotopyIsometry (Q.map (A.cz.subIncl (bdd A)))) := by
  obtain ⟨ψ, -, ⟨H⟩, -⟩ := P.poincare
  obtain ⟨b₁, hb₁⟩ := exists_bound_family (X := fun r ↦ P.C.X r) (Y := fun r ↦ P.C.X (r - 1))
    (fun r ↦ P.C.d r (r - 1)) (Finset.Icc 1 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      rcases hr with hr | hr
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_src _ _
  obtain ⟨b₂, hb₂⟩ := exists_bound_family
    (X := fun r ↦ (dualComplex A.cz.inv (N + 1) P.C).X r) (Y := fun r ↦ P.C.X r)
    (fun r ↦ P.φ.f r) (Finset.Icc 0 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
  obtain ⟨b₃, hb₃⟩ := exists_propLE (ψ.f 0)
  obtain ⟨b₄, hb₄⟩ := exists_propLE (H.hom 0 1)
  set b := b₁ + b₂ + b₃ + b₄ with hb
  let D : CutData P :=
    { b := b
      t := fun r ↦ r * b
      hd := fun r ↦ (hb₁ r).mono (by omega)
      hφ := fun r ↦ (hb₂ r).mono (by omega)
      ht := fun r ↦ le_of_eq (by ring)
      hp := fun r ↦ Or.inl (by rw [hp, id_f]) }
  let S : D.Sec :=
    { ψ := ψ
      H := H
      hψ := hb₃.mono (show b₃ ≤ b by omega)
      hH := hb₄.mono (show b₄ ≤ b by omega)
      ht := by
        change 0 * (b : ℤ) + b ≤ (N + 1 - 0) * b
        nlinarith [(Nat.cast_nonneg b : (0 : ℤ) ≤ b)] }
  obtain ⟨Q, ⟨e⟩⟩ := CutData.exists_lowerPair_window S hp hN
  exact ⟨_, _, CutData.upperPairW_bd S hp hN e, Q, CutData.lowerPairW_D_negHalf S hp hN e,
    CutData.upperPairW_D_posHalf S hp hN e, CutData.lowerPairW_bd_bdd S hp hN e,
    ⟨CutData.lowerPairW_bdIsometry S hp hN e⟩⟩

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_007

-- Source: HSFormal.LTheory.Model.CutIso
section _Consolidated_008

@[expose] public section

/-!
# The cut union is homotopy isometric to `(-1)^N P` (lower L-theory model, module 22)

For an honest free `(N+1)`-dimensional Poincaré complex `P = (C, 1, φ)` over `C_ℤ(A)` and cut
data with `Sec` data, the lower and upper cut pairs `X⁻ = lowerPair`, `X⁺ = upperPair`
(`Model/CutBoundary.lean`, `Model/CutUpper.lean`) glue to `cutUnion = X⁻ ∪ X⁺`.  This file
proves `cutUnion ≃ (-1)^N P`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] CZ.CutData.lowerPair CZ.CutData.upperPair
  CZ.CutData.rawUpperPair PairOn.union PairOn.glue PairOn.toPair SymPair.closedOfIsZero
  SymPair.toPairOn CZ.cut CZ.diagSplitting

lemma homotopyCongr_heq {V : Type*} [Category V] [Preadditive V] {C D : ChainComplex V ℤ}
    {f g f' g' : C ⟶ D} (H : Homotopy f g) (hf : f = f') (hg : g = g') :
    HEq (homotopyCongr H hf hg) H := by
  subst hf hg; rfl

/-- A cast of `SymPair.toPairOn` along an equality of boundaries is a given `PairOn` with the
same fields. -/
lemma cast_toPairOn_eq {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
    {J : StrictInvolution V} {N : ℤ} (T : SymPair J N) {Q : SymPoincare J N} (h : T.bd = Q)
    (T' : PairOn Q) (hD : T'.D = T.D) (hpD : HEq T'.pD T.pD) (hj : HEq T'.j T.j)
    (hδ : HEq T'.δφ T.δφ) : h ▸ T.toPairOn = T' := by
  cases T
  subst h
  cases T'
  dsimp only at hD hpD hj hδ
  subst hD
  cases hpD
  cases hj
  cases hδ
  rfl

lemma bicone_total' {C : Type*} [Category C] [Preadditive C] [HasBinaryBiproducts C] (X Y : C) :
    (BinaryBiproduct.bicone X Y).snd ≫ (BinaryBiproduct.bicone X Y).inr +
      (BinaryBiproduct.bicone X Y).fst ≫ (BinaryBiproduct.bicone X Y).inl = 𝟙 _ := by
  rw [add_comm]; exact biprod.total

namespace CZ

namespace CutData

variable {A : InvCat} {N : ℤ} {P : SymPoincare A.cz.inv (N + 1)} {D : CutData P}

/-! ### The upper pair as a pair on `-∂` -/

section Upper

variable (S : D.Sec) (hp : P.p = 𝟙 _) (hN : 0 ≤ N)

/-- The common boundary `∂` of the cut pairs. -/
abbrev cutBd : SymPoincare A.cz.inv N := (lowerPair S hp hN).bd

lemma cutBd_φ : (cutBd S hp hN).φ = dualHom A.cz.inv N (truncEquiv S hp hN).f ≫ D.thom.bdφ ≫
    (truncEquiv S hp hN).f := rfl

lemma cutBd_p : (cutBd S hp hN).p = truncIdem S := rfl

lemma upperPair_bd_φ : (upperPair S hp hN).bd.φ = dualHom A.cz.inv N (truncEquiv S hp hN).f ≫
    (-D.thom.bdφ) ≫ (truncEquiv S hp hN).f := rfl

lemma upperPair_δφ_eq : dualHom A.cz.inv N ((truncEquiv S hp hN).g ≫ D.jPlus) ≫
    (dualHom A.cz.inv N (truncEquiv S hp hN).f ≫ (-D.thom.bdφ) ≫ (truncEquiv S hp hN).f) ≫
      (truncEquiv S hp hN).g ≫ D.jPlus =
    dualHom A.cz.inv N ((truncEquiv S hp hN).g ≫ D.jPlus) ≫ (cutBd S hp hN).neg.φ ≫
      (truncEquiv S hp hN).g ≫ D.jPlus := by
  simp [SymPoincare.neg, cutBd_φ]

/-- The relative structure of the upper pair, as a relative structure on `-∂`. -/
def upperOnδφ : Homotopy (dualHom A.cz.inv N ((truncEquiv S hp hN).g ≫ D.jPlus) ≫
    (cutBd S hp hN).neg.φ ≫ (truncEquiv S hp hN).g ≫ D.jPlus) 0 :=
  homotopyCongr (upperPair S hp hN).δφ (upperPair_δφ_eq S hp hN) rfl

lemma relDuality_upperOnδφ :
    relDuality (upperOnδφ S hp hN) = relDuality (upperPair S hp hN).δφ := by
  ext r : 1
  simp only [relDuality_f]
  have h₁ : relTop (upperOnδφ S hp hN) r = relTop (upperPair S hp hN).δφ r := rfl
  have h₂ : (cutBd S hp hN).neg.φ.f r = (upperPair S hp hN).bd.φ.f r := by
    simp [SymPoincare.neg, cutBd_φ, upperPair_bd_φ]
  rw [h₁, h₂]
  rfl

/-- **The upper cut pair as a pair on `-∂`** (no cast: all fields explicit). -/
@[implicit_reducible]
def upperOn : PairOn (cutBd S hp hN).neg where
  D := D.subC
  pD := 𝟙 _
  pD_idem := by simp
  support := (upperPair S hp hN).support
  j := (truncEquiv S hp hN).g ≫ D.jPlus
  j_kar := (upperPair S hp hN).j_kar
  δφ := upperOnδφ S hp hN
  δφ_kar := (upperPair S hp hN).δφ_kar
  symm := (upperPair S hp hN).symm
  poincare := by
    rw [relDuality_upperOnδφ]
    exact (upperPair S hp hN).poincare

/-- The cut union, with the upper pair given by `upperOn`. -/
abbrev cutUnion' : SymPoincare A.cz.inv (N + 1) :=
  (lowerPair S hp hN).toPairOn.union (upperOn S hp hN)

lemma cutUnion_eq : cutUnion S hp hN = cutUnion' S hp hN := by
  rw [cutUnion, SymPair.union, cast_toPairOn_eq (upperPair S hp hN) (upperPair_bd S hp hN)
    (upperOn S hp hN) rfl HEq.rfl HEq.rfl (homotopyCongr_heq _ (upperPair_δφ_eq S hp hN) rfl)]

end Upper

/-! ### The comparison map `X⁻ ∪ X⁺ ⟶ P` -/

section Comparison

variable (S : D.Sec) (hp : P.p = 𝟙 _) (hN : 0 ≤ N)

include hp in
lemma bdJ_φq : D.thom.bdJ ≫ D.φq = coneFst D.thom.φ ≫ D.φq := by
  rw [SymComplex.bdJ, assoc]
  congr 1
  change dualHom A.cz.inv (N + 1) D.pT ≫ D.φq = D.φq
  rw [D.pT_eq_id hp, dualHom_id, id_comp]

/-- The raw gluing null-homotopy `j⁻ φq - j⁺ ι_S ≃ 0` (`glueHomotopy`). -/
def glueHd : Homotopy (D.thom.bdJ ≫ D.φq + D.jPlus ≫ (-D.inclS)) 0 :=
  homotopyCongr (Homotopy.equivSubZero D.glueHomotopy.symm)
    (by rw [bdJ_φq hp, Preadditive.comp_neg, ← sub_eq_add_neg]) rfl

lemma glueHd_hom (i k : ℤ) : (glueHd hp).hom i k = -D.glueHomotopy.hom i k := rfl

/-- The two inclusions `T^{N+1-*} ⊕ S ⟶ C`, `(x, s) ↦ φ q^* x - ι_S s`. -/
def cmpα : Glue.S (lowerPair S hp hN).toPairOn (upperOn S hp hN) ⟶ P.C :=
  sumFst _ ≫ D.φq + sumSnd _ ≫ (-D.inclS)

lemma u_cmpα : Glue.u (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN) ≫ cmpα S hp hN =
    (truncEquiv S hp hN).g ≫ (D.thom.bdJ ≫ D.φq + D.jPlus ≫ (-D.inclS)) := by
  simp only [Glue.u, Glue.β, Glue.jY, cmpα, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero,
    add_zero, zero_add]
  change truncIdem S ≫ ((truncEquiv S hp hN).g ≫ D.thom.bdJ) ≫ D.φq +
    ((truncEquiv S hp hN).g ≫ D.jPlus) ≫ (-D.inclS) = _
  rw [assoc, (truncEquiv S hp hN).pg_assoc]
  simp only [assoc]

/-- The null-homotopy of `u α` on the truncated boundary. -/
def cmpHd : Homotopy (Glue.u (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN) ≫
    cmpα S hp hN) 0 :=
  homotopyCongr ((glueHd hp).compLeft (truncEquiv S hp hN).g) (u_cmpα S hp hN).symm (by simp)

/-- **The comparison map** `X⁻ ∪ X⁺ ⟶ P`: `φ q^*` on `T^{N+1-*}`, `-ι_S` on `S`, the gluing
homotopy on the cone coordinate. -/
def cutCmp : Glue.U (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN) ⟶ P.C :=
  desc _ (cmpα S hp hN) (cmpHd S hp hN)

/-- The truncation homotopy `W : g ∂ g^* ≃ ∂φ` on the raw boundary. -/
def cutW : Homotopy (dualHom A.cz.inv N (truncEquiv S hp hN).g ≫ (cutBd S hp hN).φ ≫
    (truncEquiv S hp hN).g) D.thom.bdφ :=
  homotopyCongr ((D.thom.rawBoundaryPair D.pT_support).bdW (truncEquiv S hp hN))
    (by simp [cutBd_φ]) rfl

lemma cutW_hom (i k : ℤ) : (cutW S hp hN).hom i k =
    ((D.thom.rawBoundaryPair D.pT_support).bdW (truncEquiv S hp hN)).hom i k := rfl

lemma upper_bdW_hom (i k : ℤ) : ((D.rawUpperPair hp).bdW (truncEquiv S hp hN)).hom i k =
    -((D.thom.rawBoundaryPair D.pT_support).bdW (truncEquiv S hp hN)).hom i k := by
  simp only [RawPair.bdW, symmHomotopy_hom, RawPair.bdW₀, transposeHomFamily, Pi.smul_apply,
    Pi.add_apply, karHomotopy_hom, homotopyCongr, conjHomotopy_refl_hom]
  simp [rawUpperPair, StrictInvolution.star_add, StrictInvolution.star_neg, smul_add, smul_neg]
  abel

end Comparison

/-! ### The structure is carried to `(-1)^N φ` -/

section Conj

variable (S : D.Sec) (hp : P.p = 𝟙 _) (hN : 0 ≤ N)

lemma claimA_t1 {a b c d : ℤ} (h₁ : a = b) (h₂ : b = c) (h₃ : c = d) {Z : A.cz}
    (Y : P.C.X d ⟶ Z) :
    (P.C.XIsoOfEq h₁).hom ≫ (P.C.XIsoOfEq h₂).hom ≫ (D.σ c).πE ≫ (D.thom.C.XIsoOfEq h₃).hom ≫
      (D.σ d).ιE ≫ Y = (P.C.XIsoOfEq (h₁.trans (h₂.trans h₃))).hom ≫ (D.σ d).πE ≫
        (D.σ d).ιE ≫ Y := by
  subst h₁ h₂ h₃; simp

lemma πE_castT_ιE_cast {b z w : ℤ} (h₂ : b = z) (h₃ : z = w) :
    (D.σ b).πE ≫ (D.thom.C.XIsoOfEq h₂).hom ≫ (D.σ z).ιE ≫ (P.C.XIsoOfEq h₃).hom =
      (P.C.XIsoOfEq (h₂.trans h₃)).hom ≫ (D.σ w).πE ≫ (D.σ w).ιE := by
  subst h₂ h₃; simp

lemma claimA_t2 {a x z w : ℤ} (h₁ : a = x) (h₂ : N + 1 - x = z) (h₃ : z = w) :
    (P.C.XIsoOfEq h₁).hom ≫ (D.σ x).πU ≫ (D.σ x).ιU ≫ A.cz.inv.star (P.φ.f x) ≫
      (D.σ (N + 1 - x)).πE ≫ (D.thom.C.XIsoOfEq h₂).hom ≫ (D.σ z).ιE ≫ (P.C.XIsoOfEq h₃).hom =
    (w * (N + 1 - w)).negOnePow • ((D.σ a).πU ≫ (D.σ a).ιU ≫
      (P.C.XIsoOfEq (by omega : a = N + 1 - w)).hom ≫ P.φ.f w ≫ (D.σ w).πE ≫ (D.σ w).ιE) := by
  rw [πE_castT_ιE_cast h₂ h₃, star_φ_cast_assoc P x w (h₂.trans h₃)]
  subst h₁
  simp

lemma claimA_t3 {a x m w : ℤ} (h₁ : a = x) (h₂ : x = N + 1 - m) (h₃ : m = w) {Z : A.cz}
    (Y : P.C.X w ⟶ Z) :
    (P.C.XIsoOfEq h₁).hom ≫ (D.σ x).πU ≫ (D.σ x).ιU ≫ (P.C.XIsoOfEq h₂).hom ≫ P.φ.f m ≫
      (P.C.XIsoOfEq h₃).hom ≫ Y = (D.σ a).πU ≫ (D.σ a).ιU ≫
        (P.C.XIsoOfEq (by omega : a = N + 1 - w)).hom ≫ P.φ.f w ≫ Y := by
  subst h₁ h₃; simp

/-- **The raw union family of the cut is `(-1)^N φ`**: the three terms are the `E`-columns, the
`(U, E)`-block and the `(U, U)`-block of `φ`. -/
lemma cut_rawFam (r : ℤ) : (N.negOnePow • P.φ).f r =
    (P.C.XIsoOfEq (by omega : N + 1 - r = N - (r - 1))).hom ≫
      rawFam D.thom.bdφ D.thom.bdJ D.jPlus D.φq (-D.inclS) D.thom.bdRel.hom
        (D.deltaPlus hp).hom (glueHd hp) (r - 1) r := by
  simp only [rawFam, glueHd_hom, dualHomotopy_hom, SymComplex.bdRel, Homotopy.ofEq,
    Pi.zero_apply, zero_comp, comp_zero, add_zero]
  rw [D.glueHomotopy_hom (by simp; omega), D.glueHomotopy_hom (by simp),
    D.deltaPlus_hom_of_rel hp (by simp)]
  have hφ : D.thom.bdφ = D.thom.bdSwap := by
    rw [SymComplex.bdφ, D.bdP_eq_id hp, comp_id]
  have hJ : D.thom.bdJ = coneFst D.thom.φ := by
    rw [SymComplex.bdJ, D.thom_p, D.pT_eq_id hp]
    exact (congrArg _ (dualHom_id _ _ _)).trans (comp_id _)
  rw [hφ, hJ]
  simp only [glueHom, topPlus, comp_f, neg_f_apply, dualHom_f, SymComplex.bdSwap_f, jPlus_f, jPlusF,
    SplitCx.fromSub_f, coneFst_f, StrictInvolution.star_neg, StrictInvolution.star_comp,
    StrictInvolution.star_add, Preadditive.neg_comp,
    Preadditive.comp_neg, add_comp, comp_add, assoc, Linear.units_smul_comp,
    Linear.comp_units_smul, neg_neg, star_σ_πU, star_σ_ιU, star_σ_πE, star_σ_ιE,
    SymComplex.star_sndX_swapF_assoc, SymComplex.star_fstX_swapF_assoc, compA, cross,
    SplitCx.cross, BoundaryConstruction.star_XIsoOfEq_hom, inlX_fstX_assoc, inrX_sndX_assoc,
    inlX_sndX_assoc, zero_comp, comp_zero, smul_zero, add_zero, SplitCx.toQuot_f, dualDesuspIso_hom_f, desuspMap_f]
  rw [claimA_t1, claimA_t2 _ _ _ (w := r), claimA_t3]
  simp only [XIsoOfEq_rfl, Iso.refl_hom, id_comp, HomologicalComplex.units_smul_f_apply]
  have hs₁ : (r - 1 + 1).negOnePow * (N + r).negOnePow = N.negOnePow := by
    rw [← Int.negOnePow_add, Int.negOnePow_eq_iff]
    exact ⟨r, by ring⟩
  have hs₂ : ((r - 1) * N).negOnePow * (r * (N + 1 - r)).negOnePow = N.negOnePow := by
    rw [← Int.negOnePow_add, Int.negOnePow_eq_iff]
    have e : (r - 1) * N + r * (N + 1 - r) - N = 2 * (r * N - N) - r * (r - 1) := by ring
    rw [e]
    exact (even_two_mul _).sub (Int.even_mul_pred_self r)
  have tot (x : ℤ) : (D.σ x).πE ≫ (D.σ x).ιE + (D.σ x).πU ≫ (D.σ x).ιU = 𝟙 _ := (D.σ x).total
  simp only [smul_neg, neg_neg, smul_smul, hs₁, hs₂, ← smul_add]
  congr 1
  have key : (D.σ (N + 1 - r)).πU ≫ (D.σ (N + 1 - r)).ιU ≫ P.φ.f r ≫ (D.σ r).πE ≫ (D.σ r).ιE +
      (D.σ (N + 1 - r)).πU ≫ (D.σ (N + 1 - r)).ιU ≫ P.φ.f r ≫ (D.σ r).πU ≫ (D.σ r).ιU =
      (D.σ (N + 1 - r)).πU ≫ (D.σ (N + 1 - r)).ιU ≫ P.φ.f r := by
    simp only [← comp_add, tot, comp_id]
  rw [add_assoc, key]
  simp only [← assoc, ← add_comp, tot, id_comp]

/-- **The comparison map carries the union structure to `(-1)^N φ`.** -/
def cutConj : Homotopy (dualHom A.cz.inv (N + 1) (cutCmp S hp hN) ≫
    unionφ (lowerPair S hp hN).toPairOn (upperOn S hp hN) ≫ cutCmp S hp hN) (N.negOnePow • P.φ) :=
  pushHomotopy (cutCmp S hp hN) (truncEquiv S hp hN).g (cutW S hp hN) D.thom.bdJ D.jPlus D.φq
    (-D.inclS) D.thom.bdRel.hom (D.deltaPlus hp).hom (glueHd hp)
    (truncEquiv S hp hN).pg rfl rfl (fun _ _ ↦ rfl)
    (fun i k ↦ by
      change ((dualHom A.cz.inv N D.jPlus).f i ≫
        ((D.rawUpperPair hp).bdW (truncEquiv S hp hN)).hom i k ≫ D.jPlus.f k) +
          (D.deltaPlus hp).hom i k = _
      rw [upper_bdW_hom, cutW_hom]
      simp)
    (by simp only [Glue.ιW, cutCmp, assoc]; erw [homotopyCofiber.inr_desc]; simp [cmpα])
    (by simp only [Glue.ιY, cutCmp, assoc]; erw [homotopyCofiber.inr_desc]; simp [cmpα])
    (fun i k ↦ by
      rw [Glue.K'_hom, cutCmp, inrCompHomotopy_hom_desc_hom]
      rfl)
    _ (cut_rawFam hp)

end Conj

/-! ### The comparison map is a Kar equivalence -/

section KarEquiv

variable (S : D.Sec) (hp : P.p = 𝟙 _) (hN : 0 ≤ N)

/-- `D_⁻ ⊕ D_⁺` with its two inclusions. -/
abbrev cutS : ChainComplex A.cz ℤ := Glue.S (lowerPair S hp hN).toPairOn (upperOn S hp hN)

/-- The raw (untruncated) union map `u = (j⁻, j⁺) : ∂T ⟶ T^{N+1-*} ⊕ S`. -/
abbrev rawU : D.thom.bdC ⟶ cutS S hp hN := D.thom.bdJ ≫ sumInl _ + D.jPlus ≫ sumInr _

lemma rawU_cmpα : rawU S hp hN ≫ cmpα S hp hN = D.thom.bdJ ≫ D.φq + D.jPlus ≫ (-D.inclS) := by
  simp [cmpα, add_comp, comp_add]

/-- The raw comparison map `Cone(u) ⟶ C`. -/
def rawCmp : cone (rawU S hp hN) ⟶ P.C :=
  desc _ (cmpα S hp hN) (homotopyCongr (glueHd hp) (rawU_cmpα S hp hN).symm rfl)

lemma g_rawU : (truncEquiv S hp hN).g ≫ rawU S hp hN =
    Glue.u (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN) ≫ 𝟙 _ := by
  rw [comp_id]
  simp only [Glue.u, Glue.β, Glue.jY, comp_add]
  change _ = (truncIdem S ≫ (truncEquiv S hp hN).g ≫ D.thom.bdJ) ≫ _ + _
  rw [(truncEquiv S hp hN).pg_assoc,
    show (upperOn S hp hN).j = (truncEquiv S hp hN).g ≫ D.jPlus from rfl]
  simp only [assoc]

lemma cutCmp_eq : cutCmp S hp hN =
    coneMap (truncEquiv S hp hN).g (𝟙 _) (g_rawU S hp hN) ≫ rawCmp S hp hN := by
  ext n : 1
  apply ext_from_X (Glue.u (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN)) (n - 1) n
    (by simp)
  · simp [cutCmp, rawCmp, cmpHd]
  · simp [cutCmp, rawCmp]

lemma lowerPair_pD : (lowerPair S hp hN).pD = 𝟙 _ := by
  change dualHom A.cz.inv (N + 1) D.thom.p = 𝟙 _
  rw [D.thom_p, D.pT_eq_id hp]
  exact dualHom_id _ _ _

lemma cut_pS : Glue.pS (lowerPair S hp hN).toPairOn (upperOn S hp hN) = 𝟙 _ := by
  ext r : 1
  change (sumFst _ ≫ (lowerPair S hp hN).pD ≫ sumInl _ + sumSnd _ ≫ 𝟙 _ ≫ sumInr _).f r = _
  rw [lowerPair_pD]
  simp only [Glue.bS, add_f_apply, comp_f, sumFst_f, sumInl_f, sumSnd_f, sumInr_f, id_f,
    BinaryBiproduct.bicone_fst, BinaryBiproduct.bicone_inl, BinaryBiproduct.bicone_snd,
    BinaryBiproduct.bicone_inr, id_comp]
  exact biprod.total

lemma isKarEquiv_coneMap_g : IsKarEquiv (cutUnion' S hp hN).p (𝟙 _)
    (coneMap (truncEquiv S hp hN).g (𝟙 _) (g_rawU S hp hN)) := by
  have hpS := cut_pS S hp hN
  have em : IsKarEquiv (truncIdem S) (𝟙 _) (truncEquiv S hp hN).g := by
    have h := (truncEquiv S hp hN).symm.isKarEquiv
    change IsKarEquiv _ _ (truncEquiv S hp hN).g at h
    have key : ∀ (q g : D.thom.bdC ⟶ D.thom.bdC), q = 𝟙 _ → IsKarEquiv (truncIdem S) q g →
        IsKarEquiv (truncIdem S) (𝟙 _) g := fun _ _ hq h ↦ hq ▸ h
    exact key _ _ (D.bdP_eq_id hp) h
  have h := isKarEquiv_coneMap (j := Glue.u (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN))
    (j' := rawU S hp hN) (pB := truncIdem S)
    (pD := Glue.pS (lowerPair S hp hN).toPairOn (upperOn S hp hN)) (pB' := 𝟙 _) (pD' := 𝟙 _)
    (truncIdem_idem S hp hN) (Glue.pS_idem _ _) (by simp) (by simp)
    (by
      have := Glue.u_pS (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN)
      rw [hpS, comp_id] at this ⊢
      exact this) (by simp)
    (by simp) (by rw [hpS]; simp) (g_rawU S hp hN) em (by rw [hpS]; exact
      (KarHtpyEquiv.refl (Category.comp_id _)).isKarEquiv)
  rwa [coneMap_id] at h

/-- `ι_S : S ⟶ Cone(u)`. -/
abbrev rawI : D.subC ⟶ cone (rawU S hp hN) :=
  sumInr (Glue.bS (lowerPair S hp hN).toPairOn (upperOn S hp hN)) ≫ inr (rawU S hp hN)

lemma rawU_sumFst : rawU S hp hN ≫ sumFst _ = D.thom.bdJ := by
  simp [rawU, add_comp]

/-- `Cone(u) ⟶ Cone(j⁻)`, forgetting `S`. -/
abbrev rawN : cone (rawU S hp hN) ⟶ cone D.thom.bdJ :=
  coneMap (𝟙 _) (sumFst _) (by rw [id_comp, rawU_sumFst])

/-- The degreewise split sequence `S ⟶ Cone(u) ⟶ Cone(j⁻)`. -/
def rawSplit : DegreewiseSplit (rawI S hp hN) (rawN S hp hN) where
  t n := sndX (rawU S hp hN) n ≫ (sumSnd _).f n
  s n := fstX D.thom.bdJ n (n - 1) (by simp) ≫ inlX (rawU S hp hN) (n - 1) n (by simp) +
    sndX D.thom.bdJ n ≫ (sumInl _).f n ≫ inrX (rawU S hp hN) n
  it n := by simp [Glue.bS]
  sq n := by
    apply ext_from_X D.thom.bdJ (n - 1) n (by simp)
    · simp [inlX_coneMap_f]
    · simp [Glue.bS]
  total n := by
    apply ext_from_X (rawU S hp hN) (n - 1) n (by simp)
    · simp
    · simp only [Glue.bS, comp_add, inrX_sndX_assoc, comp_f, sumInr_f, inr_f, assoc,
        inrX_coneMap_f_assoc, sumFst_f, inrX_fstX_assoc, zero_comp, inrX_sndX_assoc, comp_zero,
        zero_add, sumSnd_f, sumInl_f]
      rw [← assoc, ← assoc, ← add_comp]
      erw [bicone_total']
      exact (id_comp _).trans (comp_id _).symm

/-- The degreewise split sequence `S ⟶ C ⟶ T` (with `-ι_S`). -/
def cutSplitNeg : DegreewiseSplit (-D.inclS) D.q where
  t n := -(D.σ n).πU
  s n := (D.σ n).ιE
  it n := by
    simp only [neg_f_apply, Preadditive.neg_comp_neg, SplitCx.fromSub_f]
    exact (D.σ n).ιU_πU
  sq n := (D.σ n).ιE_πE
  total n := by
    simp only [neg_f_apply, Preadditive.neg_comp_neg, SplitCx.fromSub_f, SplitCx.toQuot_f]
    exact (add_comm _ _).trans (D.σ n).total

include hp in
lemma thom_coneIdem : D.thom.coneIdem = 𝟙 _ := by
  ext n : 1
  apply ext_from_X D.thom.bdJ (n - 1) n (by simp)
  · simp [inlX_coneMap_f, D.bdP_eq_id hp]
  · simp [D.pT_eq_id hp]

/-- `Cone(j⁻) ≃ T` via `-π`. -/
def coneπEquiv : HomotopyEquiv (cone D.thom.bdJ) D.thomC where
  hom := -D.thom.coneπ
  inv := -D.thom.coneι
  homotopyHomInvId := homotopyCongr D.thom.coneHomotopy.symm
    (by rw [thom_coneIdem hp, id_comp, Preadditive.neg_comp_neg]) (thom_coneIdem hp)
  homotopyInvHomId := Homotopy.ofEq (by rw [Preadditive.neg_comp_neg, SymComplex.coneι_coneπ]; rfl)

@[reassoc]
lemma ιE_cast_πE' {a b : ℤ} (h : a = b) :
    (D.σ a).ιE ≫ (P.C.XIsoOfEq h).hom ≫ (D.σ b).πE = (D.thomC.XIsoOfEq h).hom := by
  subst h; simp [Splitting.ιE_πE]

lemma rawN_coneπ : rawN S hp hN ≫ (coneπEquiv hp).hom = rawCmp S hp hN ≫ D.q := by
  ext n : 1
  apply ext_from_X (rawU S hp hN) (n - 1) n (by simp)
  · simp [coneπEquiv, rawCmp, glueHd_hom,
      D.glueHomotopy_hom (by simp : (ComplexShape.down ℤ).Rel n (n - 1)), glueHom]
    rw [ιE_cast_πE']
  · have := (D.σ n).ιU_πE
    simp [coneπEquiv, rawCmp, cmpα, Glue.bS]
    erw [this, comp_zero]

/-- The raw comparison `Cone(u) ⟶ C` is a homotopy equivalence (two-out-of-three on the ladder
`S ⟶ Cone(u) ⟶ Cone(j⁻)` over `S ⟶ C ⟶ T`). -/
def rawCmpEquiv : HomotopyEquiv (cone (rawU S hp hN)) P.C :=
  homotopyEquivMiddle (rawSplit S hp hN) cutSplitNeg (HomotopyEquiv.refl _) (coneπEquiv hp)
    (rawCmp S hp hN) (by simp [rawCmp, cmpα, HomotopyEquiv.refl]) (rawN_coneπ S hp hN)

lemma isKarEquiv_rawCmp : IsKarEquiv (𝟙 _) (𝟙 _) (rawCmp S hp hN) :=
  (isKarEquiv_id_iff _).mpr ⟨rawCmpEquiv S hp hN, rfl⟩

/-- **The comparison map is a Kar equivalence** `(X⁻ ∪ X⁺, p_∪) ≃ (C, 1)`. -/
lemma isKarEquiv_cutCmp : IsKarEquiv (cutUnion' S hp hN).p P.p (cutCmp S hp hN) := by
  rw [cutCmp_eq, hp]
  exact (isKarEquiv_coneMap_g S hp hN).comp (isKarEquiv_rawCmp S hp hN)
    (cutUnion' S hp hN).p_idem (by simp) (by simp)

lemma cutCmp_kar : (cutUnion' S hp hN).p ≫ cutCmp S hp hN ≫ P.p = cutCmp S hp hN := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := isKarEquiv_cutCmp S hp hN
  rw [hp, comp_id]
  change Glue.pU (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN) ≫ cutCmp S hp hN = _
  rw [cutCmp_eq, ← assoc]
  congr 1
  ext n : 1
  apply ext_from_X (Glue.u (σU _) (lowerPair S hp hN).toPairOn (upperOn S hp hN)) (n - 1) n
    (by simp)
  · have e : (truncIdem S).f (n - 1) ≫ (truncEquiv S hp hN).g.f (n - 1) =
        (truncEquiv S hp hN).g.f (n - 1) := by rw [← comp_f, (truncEquiv S hp hN).pg]
    simp [inlX_coneMap_f, reassoc_of% e]
  · simp [cut_pS S hp hN]

end KarEquiv

/-! ### The cut union is homotopy isometric to `(-1)^N P` -/

section Main

variable (S : D.Sec) (hp : P.p = 𝟙 _) (hN : 0 ≤ N)

lemma nonempty_isometry_of_conj {M : ℤ} {Q R : SymPoincare A.cz.inv M} (f : Q.C ⟶ R.C)
    (hf : Q.p ≫ f ≫ R.p = f) (he : IsKarEquiv Q.p R.p f)
    (H : Homotopy (dualHom A.cz.inv M f ≫ Q.φ ≫ f) R.φ) : Nonempty (Q.HomotopyIsometry R) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := he
  exact ⟨⟨f, g, hf, hg, H₂, H₁, H⟩⟩

/-- **`cutUnion ≃ (-1)^N P`**, even case. -/
theorem nonempty_cutUnion_isometry_of_even (h : Even N) :
    Nonempty ((cutUnion S hp hN).HomotopyIsometry P) := by
  rw [cutUnion_eq]
  refine nonempty_isometry_of_conj (cutCmp S hp hN) (cutCmp_kar S hp hN)
    (isKarEquiv_cutCmp S hp hN) (homotopyCongr (cutConj S hp hN) rfl ?_)
  rw [Int.negOnePow_even N h, one_smul]

/-- **`cutUnion ≃ (-1)^N P`**, odd case. -/
theorem nonempty_cutUnion_isometry_of_odd (h : Odd N) :
    Nonempty ((cutUnion S hp hN).HomotopyIsometry P.neg) := by
  rw [cutUnion_eq]
  refine nonempty_isometry_of_conj (cutCmp S hp hN) (cutCmp_kar S hp hN)
    (isKarEquiv_cutCmp S hp hN) (homotopyCongr (cutConj S hp hN) rfl ?_)
  rw [Int.negOnePow_odd N h, Units.neg_smul, one_smul]

/-- **The class of the cut union**: `[X⁻ ∪ X⁺] = (-1)^N [P]` in `Lconc (C_ℤ A) (N + 1)`. -/
theorem cls_cutUnion :
    Lconc.cls (cutUnion S hp hN) = ((N.negOnePow : ℤˣ) : ℤ) • Lconc.cls P := by
  rcases Int.even_or_odd N with h | h
  · obtain ⟨e⟩ := nonempty_cutUnion_isometry_of_even S hp hN h
    rw [Lconc.cls_eq_of_isometry e, Int.negOnePow_even N h]
    simp
  · obtain ⟨e⟩ := nonempty_cutUnion_isometry_of_odd S hp hN h
    rw [Lconc.cls_eq_of_isometry e, Int.negOnePow_odd N h, Lconc.cls_neg]
    simp

end Main

end CutData

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_008

-- Source: HSFormal.LTheory.Model.CutSurj
section _Consolidated_009

@[expose] public section

/-!
# Surjectivity of the line transitions from relation (R) (lower L-theory model, module 22)

Assembly of the surjectivity half of `DecBij`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber CZ

noncomputable section

/-! ### Consequences of relation (R) for unions over a window boundary -/

section UnionRelChain

variable {A : InvCat} {N : ℤ}

lemma bdd_neg_neg (B : SymPoincare A.cz.inv N) : B.neg = B.neg.neg.neg := by
  rw [SymPoincare.neg_neg]

/-- **Unions over a window boundary depend only on the boundary** (from relation (R) and the
half-line swindles): for pairs `X, L` on `B` with interiors in the negative half-line and pairs
`X', L'` on `-B` with interiors in the positive half-line, `B` bounded,
`[X ∪ X'] = [L ∪ L']`. -/
theorem cls_union_eq_of_unionRel (hR : UnionRel A.cz N) {B : SymPoincare A.cz.inv N}
    (hB : ∀ r, bdd A (B.C.X r)) (X L : PairOn B) (X' L' : PairOn B.neg)
    (hX : ∀ r, negHalf A (X.D.X r)) (hL : ∀ r, negHalf A (L.D.X r))
    (hX' : ∀ r, CZ.posHalf A (X'.D.X r)) (hL' : ∀ r, CZ.posHalf A (L'.D.X r)) :
    Lconc.cls (X.union X') = Lconc.cls (L.union L') := by
  have h₁ := hR X.toPair L.toPair X'.toPair rfl rfl rfl
  have v₁ : Lconc.cls (SymPair.union X.toPair L.toPair.neg rfl) = 0 :=
    cls_union_eq_zero_of_negHalf X.toPair L.toPair.neg rfl hX hL (fun r ↦ (hB r).2)
  have h₂ := hR X'.toPair.neg L.toPair X'.toPair (bdd_neg_neg B) rfl (bdd_neg_neg B)
  have v₂ : Lconc.cls (SymPair.union X'.toPair.neg X'.toPair (bdd_neg_neg B)) = 0 :=
    cls_union_eq_zero_of_posHalf X'.toPair.neg X'.toPair _ hX' hX' (fun r ↦ (hB r).1)
  have h₃ := hR L'.toPair.neg L.toPair L'.toPair (bdd_neg_neg B) rfl (bdd_neg_neg B)
  have v₃ : Lconc.cls (SymPair.union L'.toPair.neg L'.toPair (bdd_neg_neg B)) = 0 :=
    cls_union_eq_zero_of_posHalf L'.toPair.neg L'.toPair _ hL' hL' (fun r ↦ (hB r).1)
  have h₄ := hR X'.toPair.neg L'.toPair.neg L.toPair.neg (bdd_neg_neg B) (bdd_neg_neg B) rfl
  have v₄ : Lconc.cls (SymPair.union X'.toPair.neg L'.toPair.neg.neg rfl) = 0 :=
    cls_union_eq_zero_of_posHalf X'.toPair.neg L'.toPair.neg.neg rfl hX' hL' (fun r ↦ (hB r).1)
  change Lconc.cls (SymPair.union X.toPair X'.toPair rfl) =
    Lconc.cls (SymPair.union L.toPair L'.toPair rfl)
  rw [v₁] at h₁
  rw [v₂] at h₂
  rw [v₃] at h₃
  rw [v₄] at h₄
  have e₁ := sub_eq_zero.mp h₁
  have e₄ := sub_eq_zero.mp h₄
  rw [zero_sub] at h₂ h₃
  rw [e₄, ← h₃] at h₂
  rw [e₁]
  exact neg_injective h₂

end UnionRelChain

/-! ### Cut data and window boundaries -/

namespace CZ

variable {A : InvCat} {N : ℤ}

/-- Every honest free `(N+1)`-dimensional Poincaré complex over `C_ℤ(A)` (`N ≥ 0`) has cut data
with `Sec` data (thresholds `t_r = r b`; as in `CZ.exists_cutPairs`). -/
theorem exists_cutData_sec (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    ∃ D : CutData P, Nonempty D.Sec := by
  obtain ⟨ψ, -, ⟨H⟩, -⟩ := P.poincare
  obtain ⟨b₁, hb₁⟩ := exists_bound_family (X := fun r ↦ P.C.X r) (Y := fun r ↦ P.C.X (r - 1))
    (fun r ↦ P.C.d r (r - 1)) (Finset.Icc 1 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      rcases hr with hr | hr
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
      · exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_src _ _
  obtain ⟨b₂, hb₂⟩ := exists_bound_family
    (X := fun r ↦ (dualComplex A.cz.inv (N + 1) P.C).X r) (Y := fun r ↦ P.C.X r)
    (fun r ↦ P.φ.f r) (Finset.Icc 0 (N + 1)) fun r hr ↦ by
      simp only [Finset.mem_Icc, not_and_or, not_le] at hr
      exact (isZero_X_of_p_eq_id hp (by omega)).eq_of_tgt _ _
  obtain ⟨b₃, hb₃⟩ := exists_propLE (ψ.f 0)
  obtain ⟨b₄, hb₄⟩ := exists_propLE (H.hom 0 1)
  set b := b₁ + b₂ + b₃ + b₄ with hb
  let D : CutData P :=
    { b := b
      t := fun r ↦ r * b
      hd := fun r ↦ (hb₁ r).mono (by omega)
      hφ := fun r ↦ (hb₂ r).mono (by omega)
      ht := fun r ↦ le_of_eq (by ring)
      hp := fun r ↦ Or.inl (by rw [hp, id_f]) }
  let S : D.Sec :=
    { ψ := ψ
      H := H
      hψ := hb₃.mono (show b₃ ≤ b by omega)
      hH := hb₄.mono (show b₄ ≤ b by omega)
      ht := by
        change 0 * (b : ℤ) + b ≤ (N + 1 - 0) * b
        nlinarith [(Nat.cast_nonneg b : (0 : ℤ) ≤ b)] }
  exact ⟨D, ⟨S⟩⟩

/-- A window complex is homotopy isometric to its sum placed at `0`:
`Q.map incl ≃ (Q.map Σ).map atZero` (`Window.sumOfBaseIso`). -/
theorem nonempty_window_isometry (Q : SymPoincare A.czBdd.inv N) :
    Nonempty ((Q.map (A.cz.subIncl (bdd A))).HomotopyIsometry
      ((Q.map (Window.sumF A)).map (atZero A))) := by
  let e := Window.sumOfBaseIso A
  have hι : ∀ X, e.iso.inv.app X ≫ A.czBdd.inv.star (e.iso.inv.app X) = 𝟙 _ :=
    fun X ↦ by erw [e.star_inv]; exact e.iso.inv_hom_id_app X
  have hr : ∀ i, (retractIdem e.iso.inv Q).f i = 𝟙 _ := fun i ↦ by
    change A.czBdd.inv.star (e.iso.inv.app (Q.C.X i)) ≫ e.iso.inv.app (Q.C.X i) = 𝟙 _
    erw [e.star_inv]
    exact e.iso.hom_inv_id_app _
  have hcut : (Q.map (Window.sumF A ≫ Window.ofBase A)).p ≫ retractIdem e.iso.inv Q =
      (Q.map (Window.sumF A ≫ Window.ofBase A)).p := by
    ext i
    rw [comp_f, hr, comp_id]
  have e₁ := ((Q.map (Window.sumF A ≫ Window.ofBase A)).cutIsometry
    (isReducing_retractIdem Q hι) hcut).trans (retractIsometry Q hι)
  exact ⟨e₁.symm.map (A.cz.subIncl (bdd A))⟩

end CZ

/-! ### The half-line splitting of the line complex -/

/-- **Half-line splitting** of `Q ⊗ ℝ` (the line input of `DecBij` surjectivity): for every
honest free `N`-dimensional Poincaré complex `Q` over `A`, there are an `(N+1)`-dimensional
Poincaré pair `Y` on `Q` placed at `0` (`Q.map (atZero A)`) with interior in the negative
half-line and a pair `Z` on `-(Q at 0)` with interior in the positive half-line whose union has
the class `±[Q ⊗ ℝ] = ±tensorLine [Q]` (geometrically: `Q × (-∞, 0]` and `Q × [0, ∞)`). -/
def HalfLineSplit (A : InvCat) (N : ℤ) : Prop :=
  ∀ Q : SymPoincare A.inv N, Q.p = 𝟙 _ →
    ∃ (Y : PairOn (Q.map (CZ.atZero A))) (Z : PairOn (Q.map (CZ.atZero A)).neg),
      (∀ r, CZ.negHalf A (Y.D.X r)) ∧ (∀ r, CZ.posHalf A (Z.D.X r)) ∧
      (Lconc.cls (Y.union Z) = Lconc.tensorLine A N (Lconc.cls Q) ∨
        Lconc.cls (Y.union Z) = -Lconc.tensorLine A N (Lconc.cls Q))

/-- `HalfLineSplit` for all (Kar) `N`-dimensional Poincaré complexes over `A`, without the
freeness hypothesis (needed at level `k = 0`, where `NegK` gives no free models over `A`). -/
def HalfLineSplitKar (A : InvCat) (N : ℤ) : Prop :=
  ∀ Q : SymPoincare A.inv N,
    ∃ (Y : PairOn (Q.map (CZ.atZero A))) (Z : PairOn (Q.map (CZ.atZero A)).neg),
      (∀ r, CZ.negHalf A (Y.D.X r)) ∧ (∀ r, CZ.posHalf A (Z.D.X r)) ∧
      (Lconc.cls (Y.union Z) = Lconc.tensorLine A N (Lconc.cls Q) ∨
        Lconc.cls (Y.union Z) = -Lconc.tensorLine A N (Lconc.cls Q))

/-- The line input in the form of the task statement: pairs `L⁻` (negative half-line) and `L⁺`
(positive half-line) with `∂L⁺ = -∂L⁻`, `∂L⁻ ≃ Q` placed at `0`, and `[L⁻ ∪ L⁺] = ±[Q ⊗ ℝ]`. -/
def LineCutIso (A : InvCat) (N : ℤ) : Prop :=
  ∀ Q : SymPoincare A.inv N, Q.p = 𝟙 _ →
    ∃ (L₁ L₂ : SymPair A.cz.inv N) (h : L₂.bd = L₁.bd.neg),
      (∀ r, CZ.negHalf A (L₁.D.X r)) ∧ (∀ r, CZ.posHalf A (L₂.D.X r)) ∧
      Nonempty (L₁.bd.HomotopyIsometry (Q.map (CZ.atZero A))) ∧
      (Lconc.cls (SymPair.union L₁ L₂ h) = Lconc.tensorLine A N (Lconc.cls Q) ∨
        Lconc.cls (SymPair.union L₁ L₂ h) = -Lconc.tensorLine A N (Lconc.cls Q))

/-- The task-statement form of the line input implies `HalfLineSplit` (retarget both pairs to
`Q` at `0` along the boundary isometry, `nonempty_union_retargetIso`). -/
theorem LineCutIso.halfLineSplit {A : InvCat} {N : ℤ} (h : LineCutIso A N) :
    HalfLineSplit A N := by
  intro Q hQ
  obtain ⟨L₁, L₂, hb, h₁, h₂, ⟨e⟩, hc⟩ := h Q hQ
  obtain ⟨eU⟩ := nonempty_union_retargetIso e L₁.toPairOn (hb ▸ L₂.toPairOn)
  refine ⟨L₁.toPairOn.retargetIso e, (hb ▸ L₂.toPairOn).retargetIsoNeg e, h₁, fun r ↦ ?_, ?_⟩
  · change CZ.posHalf A ((hb ▸ L₂.toPairOn).D.X r)
    rw [CZ.PairOn.cast_D]
    exact h₂ r
  · rw [Lconc.cls_eq_of_isometry eU]
    exact hc

namespace CZ

variable {A : InvCat} {N : ℤ}

lemma bdd_atZero_X (Q : SymPoincare A.inv N) (r : ℤ) : bdd A ((Q.map (atZero A)).C.X r) :=
  ((Q.map (Window.ofBase A)).C.X r).property

/-- **Surjectivity onto free classes, given (R) and the half-line splitting**: every honest free
`(N+1)`-dimensional Poincaré complex `P` over `C_ℤ(A)` (`N ≥ 0`) has class `±tensorLine [Q]`,
provided every `N`-dimensional Poincaré complex over `A` is homotopy isometric to a free one.
Proof: cut `P` (`cls_cutUnion`), retarget the two cut pairs to the free model `Q` of the window
boundary placed at `0` (`nonempty_union_retargetIso`), and compare with the half-line pairs of
`Q ⊗ ℝ` by (R) (`cls_union_eq_of_unionRel`). -/
theorem cls_mem_range_tensorLine (hR : UnionRel A.cz N) (hL : HalfLineSplit A N)
    (hfree : ∀ Q : SymPoincare A.inv N, ∃ Q' : SymPoincare A.inv N, Q'.p = 𝟙 _ ∧
      Nonempty (Q.HomotopyIsometry Q'))
    (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    Lconc.cls P ∈ Set.range (Lconc.tensorLine A N) := by
  obtain ⟨D, ⟨S⟩⟩ := exists_cutData_sec hN P hp
  obtain ⟨Qw, ⟨ew⟩⟩ := CutData.exists_lowerPair_window S hp hN
  obtain ⟨e₁⟩ := nonempty_window_isometry Qw
  obtain ⟨Q, hQ, ⟨e₂⟩⟩ := hfree (Qw.map (Window.sumF A))
  let e : (CutData.cutBd S hp hN).HomotopyIsometry (Q.map (atZero A)) :=
    ew.trans (e₁.trans (e₂.map (atZero A)))
  obtain ⟨Y, Z, hY, hZ, hYZ⟩ := hL Q hQ
  have hU := cls_union_eq_of_unionRel hR (bdd_atZero_X Q)
    ((CutData.lowerPair S hp hN).toPairOn.retargetIso e) Y
    ((CutData.upperOn S hp hN).retargetIsoNeg e) Z
    (CutData.lowerPair_D_negHalf S hp hN) hY (D.subC_posHalf) hZ
  obtain ⟨eU⟩ := nonempty_union_retargetIso e (CutData.lowerPair S hp hN).toPairOn
    (CutData.upperOn S hp hN)
  rw [Lconc.cls_eq_of_isometry eU, show (CutData.lowerPair S hp hN).toPairOn.union
    (CutData.upperOn S hp hN) = CutData.cutUnion S hp hN from (CutData.cutUnion_eq S hp hN).symm,
    CutData.cls_cutUnion] at hU
  rcases Int.units_eq_one_or N.negOnePow with hε | hε <;> rw [hε] at hU <;>
    rcases hYZ with h | h <;> rw [h] at hU <;>
    simp only [Units.val_neg, Units.val_one, neg_smul, one_smul, neg_inj] at hU
  all_goals first
    | exact ⟨Lconc.cls Q, hU.symm⟩
    | (refine ⟨-Lconc.cls Q, ?_⟩; rw [map_neg, ← hU, neg_neg])
    | (refine ⟨-Lconc.cls Q, ?_⟩; rw [map_neg, hU, neg_neg])
    | (refine ⟨-Lconc.cls Q, ?_⟩; rw [map_neg, ← hU])

/-- `cls_mem_range_tensorLine` with the Kar half-line splitting (no free models needed). -/
theorem cls_mem_range_tensorLine_kar (hR : UnionRel A.cz N) (hL : HalfLineSplitKar A N)
    (hN : 0 ≤ N) (P : SymPoincare A.cz.inv (N + 1)) (hp : P.p = 𝟙 _) :
    Lconc.cls P ∈ Set.range (Lconc.tensorLine A N) := by
  obtain ⟨D, ⟨S⟩⟩ := exists_cutData_sec hN P hp
  obtain ⟨Qw, ⟨ew⟩⟩ := CutData.exists_lowerPair_window S hp hN
  obtain ⟨e₁⟩ := nonempty_window_isometry Qw
  let Q := Qw.map (Window.sumF A)
  let e : (CutData.cutBd S hp hN).HomotopyIsometry (Q.map (atZero A)) := ew.trans e₁
  obtain ⟨Y, Z, hY, hZ, hYZ⟩ := hL Q
  have hU := cls_union_eq_of_unionRel hR (bdd_atZero_X Q)
    ((CutData.lowerPair S hp hN).toPairOn.retargetIso e) Y
    ((CutData.upperOn S hp hN).retargetIsoNeg e) Z
    (CutData.lowerPair_D_negHalf S hp hN) hY (D.subC_posHalf) hZ
  obtain ⟨eU⟩ := nonempty_union_retargetIso e (CutData.lowerPair S hp hN).toPairOn
    (CutData.upperOn S hp hN)
  rw [Lconc.cls_eq_of_isometry eU, show (CutData.lowerPair S hp hN).toPairOn.union
    (CutData.upperOn S hp hN) = CutData.cutUnion S hp hN from (CutData.cutUnion_eq S hp hN).symm,
    CutData.cls_cutUnion] at hU
  rcases Int.units_eq_one_or N.negOnePow with hε | hε <;> rw [hε] at hU <;>
    rcases hYZ with h | h <;> rw [h] at hU <;>
    simp only [Units.val_neg, Units.val_one, neg_smul, one_smul, neg_inj] at hU
  all_goals first
    | exact ⟨Lconc.cls Q, hU.symm⟩
    | (refine ⟨-Lconc.cls Q, ?_⟩; rw [map_neg, ← hU, neg_neg])
    | (refine ⟨-Lconc.cls Q, ?_⟩; rw [map_neg, hU, neg_neg])
    | (refine ⟨-Lconc.cls Q, ?_⟩; rw [map_neg, ← hU])

end CZ


/-! ### Free complexes with identity idempotent -/

section FreeId

open FreeLine

/-- A complex whose idempotent is the identity in its support range `[0, M]` is homotopy
isometric to one with identity idempotent (zero-truncation, `FreeLine.cutEquiv`). -/
theorem SymPoincare.exists_p_eq_id {A : InvCat} {M : ℤ} (P : SymPoincare A.inv M)
    (h : ∀ r, 0 ≤ r → r ≤ M → P.p.f r = 𝟙 _) :
    ∃ P' : SymPoincare A.inv M, P'.p = 𝟙 _ ∧ Nonempty (P.HomotopyIsometry P') := by
  refine ⟨P.transport (cutP_idem P.support P.p_idem) (supportedIn_cutP P.support)
    (cutEquiv P.support P.p_idem), ?_, ⟨P.transportIsometry _ _ _⟩⟩
  ext r : 1
  change (cutP P.support).f r = 𝟙 _
  by_cases hr : 0 ≤ r ∧ r ≤ M
  · rw [cutP_f, h r hr.1 hr.2, id_comp, cutOut_cutIn]
    rfl
  · exact (isZero_cutX hr).eq_of_src _ _

end FreeId

/-! ### Surjectivity of the transitions under `NegK` -/

/-- **Surjectivity of the line transitions from relation (R)** (the surjectivity half of
`DecBij`, lower L-theory module 22): under `NegK B`, for `k ≥ 1` and `N ≥ 1`, if relation (R)
holds over `C_ℤ^{∘k+1}(B)` in dimension `N` and the line complexes of free complexes over
`C_ℤ^{∘k}(B)` split into half-lines (`HalfLineSplit`), then
`tensorLine : Lconc (C_ℤ^{∘k} B) N → Lconc (C_ℤ^{∘k+1} B) (N + 1)` is surjective. -/
theorem NegK.tensorLine_surjective {B : InvCat} (hK : NegK B) {k : ℕ} (hk : 1 ≤ k) {N : ℤ}
    (hN : 1 ≤ N) (hR : UnionRel (B.czIter k).cz N) (hL : HalfLineSplit (B.czIter k) N) :
    Function.Surjective (Lconc.tensorLine (B.czIter k) N) := by
  intro x
  obtain ⟨P, hP, rfl⟩ := hK.exists_free_of_lconc (k := k + 1) (by omega) x
  obtain ⟨P', hP', ⟨e⟩⟩ := P.exists_p_eq_id hP
  rw [Lconc.cls_eq_of_isometry e]
  refine CZ.cls_mem_range_tensorLine hR hL (fun Q ↦ ?_) (by omega) P' hP'
  obtain ⟨Q₁, ⟨e₁⟩, hQ₁⟩ := hK.exists_isometric_free hk hN Q
  obtain ⟨Q₂, hQ₂, ⟨e₂⟩⟩ := Q₁.exists_p_eq_id hQ₁
  exact ⟨Q₂, hQ₂, ⟨e₁.trans e₂⟩⟩

/-- `NegK.tensorLine_surjective` with the line input in the task-statement form `LineCutIso`. -/
theorem NegK.tensorLine_surjective_of_lineCutIso {B : InvCat} (hK : NegK B) {k : ℕ} (hk : 1 ≤ k)
    {N : ℤ} (hN : 1 ≤ N) (hR : UnionRel (B.czIter k).cz N) (hL : LineCutIso (B.czIter k) N) :
    Function.Surjective (Lconc.tensorLine (B.czIter k) N) :=
  hK.tensorLine_surjective hk hN hR hL.halfLineSplit

/-- **Surjectivity of all line transitions in degrees `N ≥ 0`** (the surjectivity half of
`dec_bij` for every level `k ≥ 0`), from relation (R) and the Kar half-line splitting. -/
theorem NegK.tensorLine_surjective_kar {B : InvCat} (hK : NegK B) (k : ℕ) {N : ℤ} (hN : 0 ≤ N)
    (hR : UnionRel (B.czIter k).cz N) (hL : HalfLineSplitKar (B.czIter k) N) :
    Function.Surjective (Lconc.tensorLine (B.czIter k) N) := by
  intro x
  obtain ⟨P, hP, rfl⟩ := hK.exists_free_of_lconc (k := k + 1) (by omega) x
  obtain ⟨P', hP', ⟨e⟩⟩ := P.exists_p_eq_id hP
  rw [Lconc.cls_eq_of_isometry e]
  exact CZ.cls_mem_range_tensorLine_kar hR hL hN P' hP'

end

end HSFormal.LTheory

end

end _Consolidated_009

-- Source: HSFormal.LTheory.Model.HalfLineUnion
section _Consolidated_010

@[expose] public section

/-!
# The union of the two half-line pairs is the line complex (half-line splitting, part 5)

For `Q : SymPoincare A.inv N`, the negative half-line pair `Y = (CZ.negLine A).pair Q` (on
`Q` placed at `0`) and the negative of the positive half-line pair
`Z = -(CZ.posLine A).pair Q` (on `-(Q at 0)`) glue to `Y ∪ Z ≃ Q ⊗ ℝ = (CZ.lineData A).sym Q`.

* `HalfLineData.aMap`: an embedding `(κE, κV)` of half-line data into line data gives a chain map
  `H.cx C ⟶ L.cx C`; `T_conj` computes the conjugate of the half-line duality `T` by it.
* For `C_ℤ(A)`: `aY = (κ_{≤-1}, κ_{≤0})`, `aZ = (κ_{≥0}, -κ_{≥0})`, and the **partition
  identity** `θ_{1/2,1/2} = aY^* T_Y aY - aZ^* T_Z aZ` (`θs_partition`): on dual vertices
  `(s⁻¹ + 1)/2` splits over the edges `(-∞, -1]`, `[0, ∞)`, on dual edges `(1 + s)/2` likewise.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero CZ.lineData InvFunctor.comp HalfLineData.pair

namespace HalfLineData

/-! ### Embeddings of half-line data into line data -/

section Conj

variable {A B : InvCat} (H : HalfLineData A B) (L : LineData A B) (κE : H.E.F ⟶ L.Δ.F)
  (κV : H.V.F ⟶ L.Δ.F)
  (hκ : ∀ X, κE.app X ≫ L.s.iso.hom.app X - κE.app X = (H.u.app X - H.w.app X) ≫ κV.app X)

include hκ in
lemma aMap_comm (C : ChainComplex A ℤ) :
    (NatTrans.mapHomologicalComplex κE _).app C ≫ L.g C =
      H.g C ≫ (NatTrans.mapHomologicalComplex κV _).app C := by
  ext i
  simp [comp_sub, hκ]

/-- The chain map `H.cx C ⟶ L.cx C` of an embedding `(κE, κV)`. -/
def aMap (C : ChainComplex A ℤ) : H.cx C ⟶ L.cx C :=
  coneMap _ _ (H.aMap_comm L κE κV hκ C)

variable {H L κE κV}

@[reassoc (attr := simp)]
lemma inlX_aMap (C : ChainComplex A ℤ) (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    inlX (H.g C) k i hk ≫ (H.aMap L κE κV hκ C).f i = κE.app (C.X k) ≫ inlX (L.g C) k i hk := by
  simp [aMap]

@[reassoc (attr := simp)]
lemma inrX_aMap (C : ChainComplex A ℤ) (i : ℤ) :
    inrX (H.g C) i ≫ (H.aMap L κE κV hκ C).f i = κV.app (C.X i) ≫ inrX (L.g C) i := by
  simp [aMap]

@[reassoc (attr := simp)]
lemma aMap_fstX (C : ChainComplex A ℤ) (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    (H.aMap L κE κV hκ C).f i ≫ fstX (L.g C) i k hk = fstX (H.g C) i k hk ≫ κE.app (C.X k) := by
  simp [aMap]

@[reassoc (attr := simp)]
lemma aMap_sndX (C : ChainComplex A ℤ) (i : ℤ) :
    (H.aMap L κE κV hκ C).f i ≫ sndX (L.g C) i = sndX (H.g C) i ≫ κV.app (C.X i) := by
  simp [aMap]

@[reassoc]
lemma star_fstX_star_aMap (C : ChainComplex A ℤ) {i k : ℤ} (hk : (ComplexShape.down ℤ).Rel i k) :
    B.inv.star (fstX (L.g C) i k hk) ≫ B.inv.star ((H.aMap L κE κV hκ C).f i) =
      B.inv.star (κE.app (C.X k)) ≫ B.inv.star (fstX (H.g C) i k hk) := by
  rw [← B.inv.star_comp, aMap_fstX, B.inv.star_comp]

@[reassoc]
lemma star_sndX_star_aMap (C : ChainComplex A ℤ) (i : ℤ) :
    B.inv.star (sndX (L.g C) i) ≫ B.inv.star ((H.aMap L κE κV hκ C).f i) =
      B.inv.star (κV.app (C.X i)) ≫ B.inv.star (sndX (H.g C) i) := by
  rw [← B.inv.star_comp, aMap_sndX, B.inv.star_comp]

/-- Naturality of `aMap`. -/
lemma aMap_natural {C D : ChainComplex A ℤ} (f : C ⟶ D) :
    H.map f ≫ H.aMap L κE κV hκ D = H.aMap L κE κV hκ C ≫ L.map f := by
  ext i
  apply ext_from_X (H.g C) (i - 1) i (by simp)
  all_goals simp [InvNat.app_map_assoc, -NatTrans.naturality, -NatTrans.naturality_assoc]

variable (a b : ℚ) (M : ℤ)

/-- **The conjugate of `T` by an embedding**: `a^* T a` has components
`κV^* (a u^* + b w^*) κE` (dual vertices) and `κE^* (a w + b u) κV` (dual edges). -/
lemma T_conj (C : ChainComplex A ℤ) (r : ℤ) :
    B.inv.star ((H.aMap L κE κV hκ C).f (M + 1 - r)) ≫ H.T a b M C r ≫
        (H.aMap L κE κV hκ (dualComplex A.inv M C)).f r =
      B.inv.star (inrX (L.g C) (M + 1 - r)) ≫
        ((L.Δ.mapC C).XIsoOfEq (show M + 1 - r = M - (r - 1) by omega)).hom ≫
          (B.inv.star (κV.app _) ≫ H.cf' a b (C.X (M - (r - 1))) ≫ κE.app _) ≫
            inlX (L.g (dualComplex A.inv M C)) (r - 1) r (by simp) +
      r.negOnePow • (B.inv.star (inlX (L.g C) (M - r) (M + 1 - r) (down_rel_sub M r)) ≫
        (B.inv.star (κE.app _) ≫ H.cf a b (C.X (M - r)) ≫ κV.app _) ≫
          inrX (L.g (dualComplex A.inv M C)) r) := by
  apply cone.ext_star (J := B.inv) (L.g C) _ _ (down_rel_sub M r)
  all_goals apply ext_to_X (L.g (dualComplex A.inv M C)) r (r - 1) (by simp)
  all_goals simp only [T, star_fstX_star_aMap_assoc, star_sndX_star_aMap_assoc]
  all_goals half_simp
  all_goals simp only [aMap_fstX, aMap_sndX]
  all_goals half_simp

/-- The conjugate of the half-line relative structure `δH ≫ H(φ)` by an embedding, in terms
of `T`. -/
lemma conj_δH (hab : a + b = 1) (C : ChainComplex A ℤ) (φ : dualComplex A.inv M C ⟶ C) (r : ℤ) :
    ((L.cx C).XIsoOfEq (by omega : M + 1 - r = M - (r - 1))).hom ≫
        (dualHom B.inv M (H.aMap L κE κV hκ C)).f (r - 1) ≫ (H.δH a b M hab C).hom (r - 1) r ≫
          (H.map φ).f r ≫ (H.aMap L κE κV hκ C).f r =
      B.inv.star ((H.aMap L κE κV hκ C).f (M + 1 - r)) ≫ H.T a b M C r ≫
        (H.aMap L κE κV hκ (dualComplex A.inv M C)).f r ≫ (L.map φ).f r := by
  have e : ((H.cx C).XIsoOfEq (by omega : M + 1 - r = M - (r - 1))).hom ≫
      (H.δH a b M hab C).hom (r - 1) r = H.T a b M C r := H.relTopH_δH a b M hab C r
  rw [dualHom_f, ← star_f_XIsoOfEq_assoc, reassoc_of% e, ← comp_f, aMap_natural, comp_f]

end Conj

end HalfLineData

/-! ### The two half-lines inside the line of `C_ℤ(A)` -/

namespace CZ

variable (A : InvCat)

@[simp] lemma negLine_u_app (X : A) : (negLine A).u.app X =
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ sh X ≫
      (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE := rfl

@[simp] lemma negLine_w_app (X : A) : (negLine A).w.app X =
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫
      (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE := rfl

@[simp] lemma posLine_u_app (X : A) : (posLine A).u.app X = 𝟙 _ := rfl

@[simp] lemma posLine_w_app (X : A) : (posLine A).w.app X =
    (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫
      (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE := rfl

variable {A} in
/-- A compression followed by the inclusion is the inclusion followed by the matrix. -/
lemma cutNat_κ (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (M : ∀ X : A, (Δc A).F.obj X ⟶ (Δc A).F.obj X) (X : A)
    (h : χ X p ≫ M X ≫ χ X q = χ X p ≫ M X) :
    ((cut ((Δc A).F.obj X) p).ιE ≫ M X ≫ (cut ((Δc A).F.obj X) q).πE) ≫
        (cut ((Δc A).F.obj X) q).ιE = (cut ((Δc A).F.obj X) p).ιE ≫ M X := by
  rw [assoc, assoc, πE_ιE, ← ιE_idem_assoc p, h, ιE_idem_assoc]

/-- The edge inclusion of `(-∞, 0]`. -/
abbrev κYE : (negLine A).E.F ⟶ (lineData A).Δ.F := κ A (fun v ↦ v ≤ -1)
/-- The vertex inclusion of `(-∞, 0]`. -/
abbrev κYV : (negLine A).V.F ⟶ (lineData A).Δ.F := κ A (fun v ↦ v ≤ 0)
/-- The edge inclusion of `[0, ∞)`. -/
abbrev κZE : (posLine A).E.F ⟶ (lineData A).Δ.F := κ A (fun v ↦ 0 ≤ v)
/-- The vertex inclusion of `[0, ∞)`, with the sign of the reversed orientation. -/
abbrev κZV : (posLine A).V.F ⟶ (lineData A).Δ.F := -κ A (fun v ↦ 0 ≤ v)

lemma hκY (X : A) : (κYE A).app X ≫ (lineData A).s.iso.hom.app X - (κYE A).app X =
    ((negLine A).u.app X - (negLine A).w.app X) ≫ (κYV A).app X := by
  rw [sub_comp, negLine_u_app, negLine_w_app]
  simp only [κYE, κYV, κ_app]
  rw [cutNat_κ _ _ (fun X ↦ sh X) X (idem_sh_idem X _ _ (fun v hv ↦ by
      omega)),
    cutNat_κ _ _ (fun X ↦ 𝟙 _) X (by
      simp only [id_comp, comp_id]
      rw [idem_idem X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega)]), comp_id]

lemma hκZ (X : A) : (κZE A).app X ≫ (lineData A).s.iso.hom.app X - (κZE A).app X =
    ((posLine A).u.app X - (posLine A).w.app X) ≫ (κZV A).app X := by
  rw [sub_comp, posLine_u_app, posLine_w_app]
  simp only [κZE, κZV, NatTrans.app_neg, κ_app, comp_neg, id_comp, sub_neg_eq_add]
  rw [cutNat_κ _ _ (fun X ↦ sh X) X (idem_sh_idem X _ _ (fun v hv ↦ by
      omega))]
  exact sub_eq_neg_add _ _

/-! #### Sandwiches of the embeddings -/

section Sandwich

variable {A} (X : A)

lemma starκ (p : ℤ → Prop) [DecidablePred p] :
    (involution : StrictInvolution (Obj A)).star ((κ A p).app X) =
      (cut ((Δc A).F.obj X) p).πE := star_cut_ιE _ p

lemma star_cutMat (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q]
    (M : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    (involution : StrictInvolution (Obj A)).star
        ((cut ((Δc A).F.obj X) p).ιE ≫ M ≫ (cut ((Δc A).F.obj X) q).πE) =
      (cut ((Δc A).F.obj X) q).ιE ≫ (involution : StrictInvolution (Obj A)).star M ≫
        (cut ((Δc A).F.obj X) p).πE := by
  rw [StrictInvolution.star_comp, StrictInvolution.star_comp, star_ιE', star_πE', assoc]

lemma star_cutMat0 (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q] :
    (involution : StrictInvolution (Obj A)).star
        ((cut ((Δc A).F.obj X) p).ιE ≫ (cut ((Δc A).F.obj X) q).πE) =
      (cut ((Δc A).F.obj X) q).ιE ≫ (cut ((Δc A).F.obj X) p).πE := by
  rw [StrictInvolution.star_comp, star_ιE', star_πE']

lemma sand2 (r q : ℤ → Prop) [DecidablePred r] [DecidablePred q] (a b : ℚ)
    (M M' : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    (cut ((Δc A).F.obj X) r).πE ≫ (a • ((cut ((Δc A).F.obj X) r).ιE ≫ M ≫
      (cut ((Δc A).F.obj X) q).πE) + b • ((cut ((Δc A).F.obj X) r).ιE ≫ M' ≫
      (cut ((Δc A).F.obj X) q).πE)) ≫ (cut ((Δc A).F.obj X) q).ιE =
      a • (χ X r ≫ M ≫ χ X q) + b • (χ X r ≫ M' ≫ χ X q) := by
  simp only [add_comp, comp_add, Linear.smul_comp, Linear.comp_smul, assoc, πE_ιE_assoc]
  rw [πE_ιE]

lemma sand2' (r : ℤ → Prop) [DecidablePred r] (a b : ℚ)
    (M' : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    (cut ((Δc A).F.obj X) r).πE ≫ (a • 𝟙 _ + b • ((cut ((Δc A).F.obj X) r).ιE ≫ M' ≫
      (cut ((Δc A).F.obj X) r).πE)) ≫ (cut ((Δc A).F.obj X) r).ιE =
      a • χ X r + b • (χ X r ≫ M' ≫ χ X r) := by
  simp only [add_comp, comp_add, Linear.smul_comp, Linear.comp_smul, assoc, πE_ιE_assoc, id_comp]
  rw [πE_ιE]

lemma sand2'' (r : ℤ → Prop) [DecidablePred r] (a b : ℚ)
    (M' : (Δc A).F.obj X ⟶ (Δc A).F.obj X) :
    (cut ((Δc A).F.obj X) r).πE ≫ (a • ((cut ((Δc A).F.obj X) r).ιE ≫ M' ≫
      (cut ((Δc A).F.obj X) r).πE) + b • 𝟙 _) ≫ (cut ((Δc A).F.obj X) r).ιE =
      a • (χ X r ≫ M' ≫ χ X r) + b • χ X r := by
  simp only [add_comp, comp_add, Linear.smul_comp, Linear.comp_smul, assoc, πE_ιE_assoc, id_comp]
  rw [πE_ιE]

lemma idem_le_add_idem_ge (c : ℤ) :
    χ X (fun v ↦ v ≤ c) + χ X (fun v ↦ c + 1 ≤ v) = 𝟙 _ := by
  rw [idem_add_idem X _ _ (fun _ ↦ True) (fun v ↦ by simp only [iff_true]; omega)
    (fun v ↦ by omega), idem_eq_id X _ (fun _ ↦ trivial)]

/-- The vertex partition `(s⁻¹ + 1)/2 = κ_{≤0}^* (u^* + w^*)/2 κ_{≤-1} + κ_{≥0}^* (1
+ w'^*)/2 κ_{≥0}`,
in explicit coordinates. -/
lemma V1' : (lineData A).cf' (1 / 2) (1 / 2) X =
    A.cz.inv.star (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE ≫
      ((1 / 2 : ℚ) • A.cz.inv.star ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ sh X ≫
          (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) +
        (1 / 2 : ℚ) • A.cz.inv.star ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫
          (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE)) ≫
      (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE -
    A.cz.inv.star (-(cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE) ≫
      ((1 / 2 : ℚ) • A.cz.inv.star (𝟙 _) +
        (1 / 2 : ℚ) • A.cz.inv.star ((cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫
          (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE)) ≫
      (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE := by
  simp only [StrictInvolution.star_comp, StrictInvolution.star_neg, StrictInvolution.star_id,
    star_ιE', star_πE', star_sh, assoc, neg_comp]
  rw [sand2, sand2']
  rw [idem_shi_idem X _ _ (fun v hv ↦ by omega), id_comp,
    idem_idem X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega),
    shi_idem, idem_idem_assoc X _ _ (fun v ↦ 0 + 1 ≤ v) (fun v ↦ by omega)]
  have e : shi X = χ X (fun v ↦ v ≤ 0) ≫ shi X + χ X (fun v ↦ 0 + 1 ≤ v) ≫ shi X := by
    rw [← add_comp, idem_le_add_idem_ge, id_comp]
  show (1/2 : ℚ) • shi X + (1/2 : ℚ) • 𝟙 _ = _
  conv_lhs => rw [← idem_le_add_idem_ge X (-1), e]
  simp only [smul_add, sub_neg_eq_add, show (-1 : ℤ) + 1 = 0 from rfl]
  abel

/-- The edge partition `(1 + s)/2 = κ_{≤-1}^* (w + u)/2 κ_{≤0} - κ_{≥0}^* (w' + 1)/2 (-κ_{≥0})`,
in explicit coordinates. -/
lemma E1' : (lineData A).cf (1 / 2) (1 / 2) X =
    A.cz.inv.star (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫
      ((1 / 2 : ℚ) • ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ 𝟙 _ ≫
          (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE) +
        (1 / 2 : ℚ) • ((cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ sh X ≫
          (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE)) ≫
      (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE -
    A.cz.inv.star (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫
      ((1 / 2 : ℚ) • ((cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE ≫ sh X ≫
          (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE) + (1 / 2 : ℚ) • 𝟙 _) ≫
      (-(cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE) := by
  simp only [star_ιE', comp_neg]
  rw [sand2, sand2'']
  rw [idem_sh_idem X _ _ (fun v hv ↦ by omega), id_comp,
    idem_idem X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega),
    idem_sh_idem X _ _ (fun v hv ↦ by omega)]
  have e : sh X = χ X (fun v ↦ v ≤ -1) ≫ sh X + χ X (fun v ↦ -1 + 1 ≤ v) ≫ sh X := by
    rw [← add_comp, idem_le_add_idem_ge, id_comp]
  show (1/2 : ℚ) • 𝟙 _ + (1/2 : ℚ) • sh X = _
  conv_lhs => rw [← idem_le_add_idem_ge X (-1), e]
  simp only [smul_add, sub_neg_eq_add, show (-1 : ℤ) + 1 = 0 from rfl]
  abel

/-- The vertex partition, in the form of `T_conj`. -/
lemma V1 : (lineData A).cf' (1 / 2) (1 / 2) X =
    A.cz.inv.star ((κYV A).app X) ≫ (negLine A).cf' (1 / 2) (1 / 2) X ≫ (κYE A).app X -
      A.cz.inv.star ((κZV A).app X) ≫ (posLine A).cf' (1 / 2) (1 / 2) X ≫ (κZE A).app X :=
  V1' X

/-- The edge partition, in the form of `T_conj`. -/
lemma E1 : (lineData A).cf (1 / 2) (1 / 2) X =
    A.cz.inv.star ((κYE A).app X) ≫ (negLine A).cf (1 / 2) (1 / 2) X ≫ (κYV A).app X -
      A.cz.inv.star ((κZE A).app X) ≫ (posLine A).cf (1 / 2) (1 / 2) X ≫ (κZV A).app X :=
  E1' X

end Sandwich

/-- The embedding of the negative half-line `(-∞, 0]` into the line. -/
abbrev aY (C : ChainComplex A ℤ) : (negLine A).cx C ⟶ (lineData A).cx C :=
  (negLine A).aMap (lineData A) (κYE A) (κYV A) (hκY A) C

/-- The embedding of the positive half-line `[0, ∞)` into the line (reversed orientation). -/
abbrev aZ (C : ChainComplex A ℤ) : (posLine A).cx C ⟶ (lineData A).cx C :=
  (posLine A).aMap (lineData A) (κZE A) (κZV A) (hκZ A) C

/-- **The partition identity** `θ_{1/2,1/2} = aY^* T_Y aY - aZ^* T_Z aZ`. -/
lemma θs_partition (M : ℤ) (C : ChainComplex A ℤ) (r : ℤ) :
    ((lineData A).θ (1 / 2) (1 / 2) M C).f r =
      A.cz.inv.star ((aY A C).f (M + 1 - r)) ≫ (negLine A).T (1 / 2) (1 / 2) M C r ≫
          (aY A (dualComplex A.inv M C)).f r -
        A.cz.inv.star ((aZ A C).f (M + 1 - r)) ≫ (posLine A).T (1 / 2) (1 / 2) M C r ≫
          (aZ A (dualComplex A.inv M C)).f r := by
  rw [HalfLineData.T_conj, HalfLineData.T_conj, LineData.θ_f, V1, E1]
  simp only [comp_sub, sub_comp, smul_sub, assoc]
  abel


end CZ

namespace CZ

variable (A : InvCat)

/-! ### The comparison map `Y ∪ Z ⟶ L(Q)` -/

lemma β_κ (p : ℤ → Prop) [DecidablePred p] (hp : p 0) (X : A) :
    (βNat A p).app X ≫ (κ A p).app X = (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE := by
  rw [βNat_app, κ_app, cutNat_κ _ _ (fun X ↦ 𝟙 _) X (by
    simp only [id_comp, comp_id]
    exact idem_idem X _ _ (fun v ↦ v = 0) (fun v ↦ ⟨fun h ↦ h.1, fun h ↦ ⟨h,
        by rw [h]; exact hp⟩⟩)),
    comp_id]

/-- The two boundary vertices cancel in the line: `j_Y aY + j_Z aZ = 0`. -/
lemma jC_aY_add (C : ChainComplex A ℤ) :
    (negLine A).jC C ≫ aY A C + (posLine A).jC C ≫ aZ A C = 0 := by
  ext i : 1
  have e : (βNat A (fun v ↦ v ≤ 0)).app (C.X i) ≫ (κYV A).app (C.X i) +
      (βNat A (fun v ↦ 0 ≤ v)).app (C.X i) ≫ (κZV A).app (C.X i) = 0 := by
    simp only [κYV, κZV, NatTrans.app_neg, comp_neg]
    rw [β_κ A (fun v ↦ v ≤ 0) (le_refl 0), β_κ A (fun v ↦ 0 ≤ v) (le_refl 0), add_neg_cancel]
  rw [add_f_apply, comp_f, comp_f, HalfLineData.jC_f, HalfLineData.jC_f, assoc, assoc,
    HalfLineData.inrX_aMap, HalfLineData.inrX_aMap, zero_f]
  exact (by rw [← assoc, ← assoc, ← add_comp]; exact (congrArg (· ≫ _) e).trans (zero_comp))

variable {A} {N : ℤ} (Q : SymPoincare A.inv N)

/-- The negative half-line pair `Y` on `Q` placed at `0`. -/
abbrev pairY : PairOn (Q.map (atZero A)) := (negLine A).pair Q

/-- The positive half-line pair with reversed orientation: `Z` on `-(Q at 0)`. -/
abbrev pairZ : PairOn (Q.map (atZero A)).neg := ((posLine A).pair Q).toPair.neg.toPairOn

lemma pairZ_δφ_hom (r r' : ℤ) :
    (pairZ Q).δφ.hom r r' = -(((posLine A).pair Q).δφ.hom r r') := by
  change (-1 : ℤ) • _ = _
  rw [neg_one_zsmul]
  rfl

/-- The splitting `Q ≅ 0 ⊕ Q` of the union. -/
abbrev σQ : BdSplit (Q.map (atZero A)) zeroP (Q.map (atZero A)) := σU (Q.map (atZero A))

lemma pair_j_aY_add : (pairY Q).j ≫ aY A Q.C + Glue.jY (pairZ Q) ≫ aZ A Q.C = 0 := by
  change ((negLine A).jC Q.C ≫ (negLine A).map Q.p) ≫ aY A Q.C +
    ((posLine A).jC Q.C ≫ (posLine A).map Q.p) ≫ aZ A Q.C = 0
  rw [assoc, assoc, HalfLineData.aMap_natural, HalfLineData.aMap_natural, ← assoc, ← assoc,
    ← add_comp, jC_aY_add, zero_comp]

/-- `α = (aY, aZ) : D_Y ⊕ D_Z ⟶ L(Q)`. -/
def unionα : Glue.S (pairY Q) (pairZ Q) ⟶ (lineData A).cx Q.C :=
  sumFst _ ≫ aY A Q.C + sumSnd _ ≫ aZ A Q.C

lemma u_unionα : Glue.u (σQ Q) (pairY Q) (pairZ Q) ≫ unionα Q = 0 := by
  simp only [Glue.u, Glue.β, Glue.jY, unionα, add_comp, comp_add, assoc, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero,
    zero_add]
  change (Q.map (atZero A)).p ≫ (pairY Q).j ≫ aY A Q.C + _ = 0
  rw [← assoc, Glue.p_comp_W_j]
  exact pair_j_aY_add Q

/-- **The comparison map** `F : Y ∪ Z ⟶ L(Q)`: `aY` on `D_Y`, `aZ` on `D_Z`, `0` on the cone
coordinate `Σ(Q at 0)`. -/
def unionF : Glue.U (σQ Q) (pairY Q) (pairZ Q) ⟶ (lineData A).cx Q.C :=
  desc _ (unionα Q) (Homotopy.ofEq (u_unionα Q))

/-- **`F` carries the union structure to `θ_{1/2,1/2} ≫ L(φ)`** (`pushHomotopy` with the
partition identity `θs_partition`). -/
def unionConj : Homotopy (dualHom A.cz.inv (N + 1) (unionF Q) ≫ unionφ (pairY Q) (pairZ Q) ≫
    unionF Q) ((lineData A).sym Q).φ :=
  pushHomotopy (unionF Q) (Q.map (atZero A)).p (Homotopy.ofEq (Q.map (atZero A)).φ_kar)
    (pairY Q).j (pairZ Q).j (aY A Q.C) (aZ A Q.C) (pairY Q).δφ.hom (pairZ Q).δφ.hom
    (Homotopy.ofEq (pair_j_aY_add Q))
    (Q.map (atZero A)).p_idem (Glue.p_comp_W_j (pairY Q)).symm (Glue.p_comp_Y_j (pairZ Q)).symm
    (fun i k ↦ by simp [Homotopy.ofEq]) (fun i k ↦ by simp [Homotopy.ofEq])
    (by simp [Glue.ιW, unionF, unionα]) (by simp [Glue.ιY, unionF, unionα])
    (fun i k ↦ by
      rw [Glue.K'_hom, unionF, inrCompHomotopy_hom_desc_hom]
      simp [Homotopy.ofEq])
    _ (fun r ↦ by
      simp only [rawFam, dualHomotopy_hom, Homotopy.ofEq, Pi.zero_apply,
        StrictInvolution.star_zero, smul_zero, zero_comp, comp_zero, neg_zero, zero_add, comp_add,
        pairZ_δφ_hom, HalfLineData.pair_δφ_hom, neg_comp, comp_neg, assoc]
      rw [HalfLineData.conj_δH, HalfLineData.conj_δH, LineData.sym_φ, comp_f, θs_partition]
      simp only [sub_comp, assoc]
      abel)

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_010

-- Source: HSFormal.LTheory.Model.HalfLineSplit
section _Consolidated_011

@[expose] public section

/-!
# The half-line splitting (half-line splitting, part 6)

For `Q : SymPoincare A.inv N`, the negative half-line pair `Y = (CZ.negLine A).pair Q` on
`Q` placed at `0` and the reversed positive half-line pair `Z` on `-(Q at 0)`
(`Model/HalfLineUnion.lean`) glue to `Y ∪ Z ≃ (CZ.lineData A).sym Q = Q ⊗ ℝ`:

* `splitYZ`: the honest sequence `0 ⟶ Q at 0 ⟶ Y ⊕ Z ⟶ L(Q) ⟶ 0` (`u = (j_Y, j_Z)`,
  `α = (aY, aZ)`) is degreewise split, so `Cone(u) ⟶ L(Q)` is a homotopy equivalence
  (`coneToCokerEquiv`);
* `isKarEquiv_of_homotopyEquiv`: an honest homotopy equivalence commuting with idempotents is a
  Kar equivalence; the union `Y ∪ Z = Cone(p u)` is strictly Kar isomorphic to `Cone(u)`
  (`isKarEquiv_unionΦ`), so `p_∪ F : Y ∪ Z ⟶ L(Q)` is a Kar equivalence (`isKarEquiv_unionF`);
* with `unionConj` (pushforward of the union structure along `F` is `θ_{1/2,1/2} ≫ L(φ)`), this
  gives `nonempty_union_isometry`, hence `[Y ∪ Z] = tensorLine [Q]` and **`halfLineSplitKar`**.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero CZ.lineData InvFunctor.comp HalfLineData.pair

namespace CZ

/-! ### Cut identities -/

section SplitRel
variable {A : InvCat} (X : A)

@[reassoc]
lemma cut_ιE_πE (Y : A.cz) (p : ℤ → Prop) [DecidablePred p] :
    (cut Y p).ιE ≫ (cut Y p).πE = 𝟙 _ := (cut Y p).ιE_πE

/-- `ι_p π_q = 0` for disjoint `p`, `q`. -/
@[reassoc]
lemma ιπ_eq_zero (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q] (h : ∀ v, ¬ (p v ∧ q v)) :
    (cut ((Δc A).F.obj X) p).ιE ≫ (cut ((Δc A).F.obj X) q).πE = 0 := by
  apply cut_ext
  simp only [assoc, πE_ιE_assoc, comp_zero, zero_comp]
  rw [πE_ιE, idem_idem X p q (fun _ ↦ False) (fun v ↦ ⟨fun h' ↦ h v h', False.elim⟩),
    idem_eq_zero X _ (fun _ h ↦ h)]

/-- `ι_p π_q ι_q = ι_p` for `p ⊆ q`. -/
@[reassoc]
lemma ιπι_of_le (p q : ℤ → Prop) [DecidablePred p] [DecidablePred q] (h : ∀ v, p v → q v) :
    (cut ((Δc A).F.obj X) p).ιE ≫ (cut ((Δc A).F.obj X) q).πE ≫ (cut ((Δc A).F.obj X) q).ιE =
      (cut ((Δc A).F.obj X) p).ιE := by
  rw [πE_ιE, ← ιE_idem_assoc p, idem_idem X p q p (fun v ↦ ⟨fun h' ↦ h'.1, fun h' ↦ ⟨h', h v h'⟩⟩),
    ιE_idem]

lemma cut_zero_le_zero : (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE ≫
        (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).πE = 𝟙 _ := by
  rw [ιπι_of_le_assoc X _ _ (fun v h ↦ by omega), Splitting.ιE_πE]

@[reassoc]
lemma cut_ge_eq_sub_le : (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE ≫
    (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).ιE =
    𝟙 _ - (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).πE ≫
        (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE := by
  rw [πE_ιE, πE_ιE, ← idem_le_add_idem_ge X (-1)]
  abel

@[reassoc]
lemma cut_le_zero_split : (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).πE ≫
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ -1)).ιE ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE =
    𝟙 _ - (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE ≫ (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).πE ≫
      (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).πE := by
  apply cut_ext
  simp only [assoc, πE_ιE_assoc, comp_sub, sub_comp, id_comp]
  rw [πE_ιE]
  rw [idem_idem_assoc X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ v ≤ -1) (fun v ↦ by omega),
    idem_idem_assoc X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ v = 0) (fun v ↦ by omega)]
  rw [eq_sub_iff_add_eq, idem_add_idem X (fun v ↦ v ≤ -1) (fun v ↦ v = 0) (fun v ↦ v ≤ 0)
    (fun v ↦ by omega) (fun v ↦ by omega)]

@[reassoc]
lemma cut_le_ge_via_zero : (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE ≫
    (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE =
    (cut ((Δc A).F.obj X) (fun v ↦ v ≤ 0)).ιE ≫ (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).πE ≫
      (cut ((Δc A).F.obj X) (fun v ↦ v = 0)).ιE ≫ (cut ((Δc A).F.obj X) (fun v ↦ 0 ≤ v)).πE := by
  apply cut_ext
  simp only [assoc, πE_ιE_assoc]
  rw [πE_ιE]
  rw [idem_idem X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_idem_assoc X _ _ (fun v ↦ v = 0) (fun v ↦ by omega),
    idem_idem X _ _ (fun v ↦ v = 0) (fun v ↦ by omega)]

end SplitRel

section Honest

lemma _root_.HSFormal.LTheory.HalfLineData.aMap_f' {A B : InvCat} {H : HalfLineData A B}
    {L : LineData A B} {κE : H.E.F ⟶ L.Δ.F} {κV : H.V.F ⟶ L.Δ.F}
    (hκ : ∀ X, κE.app X ≫ L.s.iso.hom.app X - κE.app X = (H.u.app X - H.w.app X) ≫ κV.app X)
    (C : ChainComplex A ℤ) (i : ℤ) :
    (H.aMap L κE κV hκ C).f i = fstX (H.g C) i (i - 1) (by simp) ≫ κE.app (C.X (i - 1)) ≫
      inlX (L.g C) (i - 1) i (by simp) + sndX (H.g C) i ≫ κV.app (C.X i) ≫ inrX (L.g C) i := by
  apply ext_from_X (H.g C) (i - 1) i (by simp) <;> simp

variable {A : InvCat} {N : ℤ} (Q : SymPoincare A.inv N)

/-- The honest union map `u = (j_Y, j_Z) : C at 0 ⟶ Y(C) ⊕ Z(C)`. -/
def uh : (Q.map (atZero A)).C ⟶ Glue.S (pairY Q) (pairZ Q) :=
  (negLine A).jC Q.C ≫ sumInl _ + (posLine A).jC Q.C ≫ sumInr _

/-- **The half-lines cover the line**: `0 ⟶ C at 0 ⟶ Y(C) ⊕ Z(C) ⟶ L(C) ⟶ 0` is degreewise
split. -/
def splitYZ : DegreewiseSplit (uh Q) (unionα Q) where
  t n := (sumFst (Glue.bS (pairY Q) (pairZ Q))).f n ≫ sndX ((negLine A).g Q.C) n ≫
    (cut ((Δc A).F.obj (Q.C.X n)) (fun v ↦ v ≤ 0)).ιE ≫
        (cut ((Δc A).F.obj (Q.C.X n)) (fun v ↦ v = 0)).πE
  s n := fstX ((lineData A).g Q.C) n (n - 1) (by simp) ≫
      ((cut ((Δc A).F.obj (Q.C.X (n - 1))) (fun v ↦ v ≤ -1)).πE ≫
          inlX ((negLine A).g Q.C) (n - 1) n (by simp) ≫
              (sumInl (Glue.bS (pairY Q) (pairZ Q))).f n +
        (cut ((Δc A).F.obj (Q.C.X (n - 1))) (fun v ↦ 0 ≤ v)).πE ≫
          inlX ((posLine A).g Q.C) (n - 1) n (by simp) ≫
              (sumInr (Glue.bS (pairY Q) (pairZ Q))).f n) +
    sndX ((lineData A).g Q.C) n ≫
      ((cut ((Δc A).F.obj (Q.C.X n)) (fun v ↦ v ≤ -1)).πE ≫
          (cut ((Δc A).F.obj (Q.C.X n)) (fun v ↦ v ≤ -1)).ιE ≫
          (cut ((Δc A).F.obj (Q.C.X n)) (fun v ↦ v ≤ 0)).πE ≫
          inrX ((negLine A).g Q.C) n ≫ (sumInl (Glue.bS (pairY Q) (pairZ Q))).f n -
        (cut ((Δc A).F.obj (Q.C.X n)) (fun v ↦ 0 ≤ v)).πE ≫ inrX ((posLine A).g Q.C) n ≫
          (sumInr (Glue.bS (pairY Q) (pairZ Q))).f n)
  it n := by
    simp only [uh, add_f_apply, comp_f, add_comp, assoc, sumInl_f_sumFst_f_assoc,
      sumInr_f_sumFst_f_assoc, zero_comp, comp_zero, add_zero, HalfLineData.jC_f, inrX_sndX_assoc]
    simp only [βNat_app, id_comp, assoc]
    exact cut_zero_le_zero _
  sq n := by
    rw [unionα, add_f_apply, comp_f, comp_f, HalfLineData.aMap_f', HalfLineData.aMap_f']
    simp only [comp_add, add_comp, comp_sub, sub_comp, assoc, sumInl_f_sumFst_f_assoc,
      sumInr_f_sumFst_f_assoc, sumInl_f_sumSnd_f_assoc, sumInr_f_sumSnd_f_assoc, zero_comp,
      comp_zero, add_zero, zero_add, sub_zero, zero_sub, inlX_fstX_assoc, inlX_sndX_assoc,
      inrX_fstX_assoc, inrX_sndX_assoc, κ_app, NatTrans.app_neg, neg_comp, comp_neg, neg_neg]
    rw [cut_ge_eq_sub_le_assoc, cut_ge_eq_sub_le_assoc,
        ιπι_of_le_assoc (Q.C.X n) (fun v ↦ v ≤ -1) (fun v ↦ v ≤ 0)
      (fun v h ↦ by omega)]
    simp only [sub_comp, comp_sub, id_comp, assoc]
    rw [cone.id_X _ n (n - 1) (by simp)]
    abel
  total n := by
    have h3 : (sumFst (Glue.bS (pairY Q) (pairZ Q))).f n ≫
        (sumInl (Glue.bS (pairY Q) (pairZ Q))).f n +
        (sumSnd (Glue.bS (pairY Q) (pairZ Q))).f n ≫
            (sumInr (Glue.bS (pairY Q) (pairZ Q))).f n = 𝟙 _ := by
      simp only [sumFst_f, sumInl_f, sumSnd_f, sumInr_f]
      rw [add_comm]; exact bicone_total' _ _
    have h1 : 𝟙 ((pairY Q).D.X n) = fstX ((negLine A).g Q.C) n (n - 1) (by simp) ≫
        inlX ((negLine A).g Q.C) (n - 1) n (by simp) + sndX ((negLine A).g Q.C) n ≫
          inrX ((negLine A).g Q.C) n := cone.id_X _ n (n - 1) (by simp)
    have h2 : 𝟙 ((pairZ Q).D.X n) = fstX ((posLine A).g Q.C) n (n - 1) (by simp) ≫
        inlX ((posLine A).g Q.C) (n - 1) n (by simp) + sndX ((posLine A).g Q.C) n ≫
          inrX ((posLine A).g Q.C) n := cone.id_X _ n (n - 1) (by simp)
    conv_rhs => rw [← h3, ← id_comp ((sumInl (Glue.bS (pairY Q) (pairZ Q))).f n),
      ← id_comp ((sumInr (Glue.bS (pairY Q) (pairZ Q))).f n), h1, h2]
    rw [uh, unionα, add_f_apply, add_f_apply, comp_f, comp_f, comp_f, comp_f, HalfLineData.aMap_f',
      HalfLineData.aMap_f', HalfLineData.jC_f, HalfLineData.jC_f]
    simp only [comp_add, add_comp, comp_sub, sub_comp, assoc,
      zero_comp,
      comp_zero, add_zero, zero_add, inlX_fstX_assoc, inlX_sndX_assoc,
      inrX_fstX_assoc, inrX_sndX_assoc, κ_app, βNat_app, NatTrans.app_neg, neg_comp, comp_neg,
      id_comp, cut_ιE_πE_assoc,
      ιπ_eq_zero_assoc _ (fun v ↦ 0 ≤ v) (fun v ↦ v ≤ -1) (fun v ↦ by omega),
      ιπ_eq_zero_assoc _ (fun v ↦ v ≤ -1) (fun v ↦ 0 ≤ v) (fun v ↦ by omega),
      cut_le_zero_split_assoc, cut_le_ge_via_zero_assoc, neg_zero]
    abel

end Honest

/-! ### Transfer of honest equivalences to Kar equivalences -/

lemma isKarEquiv_of_homotopyEquiv {V : Type*} [Category V] [Preadditive V]
    {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y) {p : X ⟶ X} {q : Y ⟶ Y} (hp : p ≫ p = p)
    (hq : q ≫ q = q) (h : p ≫ e.hom = e.hom ≫ q) : IsKarEquiv p q (p ≫ e.hom) := by
  refine ⟨q ≫ e.inv ≫ p, by simp [reassoc_of% hq, hp], ⟨?_⟩, ⟨?_⟩⟩
  · refine homotopyCongr ((e.homotopyInvHomId.compRight q).compLeft q) ?_ (by simp [hq])
    simp only [assoc, reassoc_of% h, h, hq]
  · refine homotopyCongr ((e.homotopyHomInvId.compRight p).compLeft p) ?_ (by simp [hp])
    simp only [assoc, ← reassoc_of% h, reassoc_of% hp]

/-! ### The comparison map is a Kar equivalence -/

section KarUnion

variable {A : InvCat} {N : ℤ} (Q : SymPoincare A.inv N)

lemma u_eq_uh : Glue.u (σQ Q) (pairY Q) (pairZ Q) = uh Q ≫ Glue.pS (pairY Q) (pairZ Q) := by
  have hY : (σQ Q).ιB ≫ (pairY Q).j = (negLine A).jC Q.C ≫ (pairY Q).pD :=
    Glue.p_comp_W_j (pairY Q)
  have hZ : Glue.jY (pairZ Q) = (posLine A).jC Q.C ≫ (pairZ Q).pD := rfl
  rw [Glue.u, Glue.β, hY, hZ, uh, Glue.pS]
  simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add]

lemma p_uh : (Q.map (atZero A)).p ≫ uh Q = uh Q ≫ Glue.pS (pairY Q) (pairZ Q) := by
  have h₁ : (Q.map (atZero A)).p ≫ (negLine A).jC Q.C = (negLine A).jC Q.C ≫ (pairY Q).pD :=
    (negLine A).jC_natural Q.p
  have h₂ : (Q.map (atZero A)).p ≫ (posLine A).jC Q.C = (posLine A).jC Q.C ≫ (pairZ Q).pD :=
    (posLine A).jC_natural Q.p
  rw [uh, Glue.pS]
  simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add,
    reassoc_of% h₁, reassoc_of% h₂]

lemma pS_unionα : Glue.pS (pairY Q) (pairZ Q) ≫ unionα Q = unionα Q ≫ (lineData A).map Q.p := by
  have h₁ : (pairY Q).pD ≫ aY A Q.C = aY A Q.C ≫ (lineData A).map Q.p :=
    HalfLineData.aMap_natural _ _
  have h₂ : (pairZ Q).pD ≫ aZ A Q.C = aZ A Q.C ≫ (lineData A).map Q.p :=
    HalfLineData.aMap_natural _ _
  rw [unionα, Glue.pS]
  simp only [comp_add, add_comp, assoc, sumInl_sumFst_assoc, sumInl_sumSnd_assoc,
    sumInr_sumFst_assoc, sumInr_sumSnd_assoc, zero_comp, comp_zero, add_zero, zero_add, h₁, h₂]

/-- The idempotent of the honest union `Cone(u_h)`. -/
abbrev ph : cone (uh Q) ⟶ cone (uh Q) :=
  coneMap (Q.map (atZero A)).p (Glue.pS (pairY Q) (pairZ Q)) (p_uh Q)

lemma ph_idem : ph Q ≫ ph Q = ph Q :=
  coneMap_idem _ (Q.map (atZero A)).p_idem (Glue.pS_idem _ _)

/-- `Y ∪ Z ⟶ Cone(u_h)`. -/
abbrev unionΦ : Glue.U (σQ Q) (pairY Q) (pairZ Q) ⟶ cone (uh Q) :=
  coneMap (Q.map (atZero A)).p (Glue.pS (pairY Q) (pairZ Q))
    (by rw [u_eq_uh, assoc, Glue.pS_idem, p_uh])

/-- `Cone(u_h) ⟶ Y ∪ Z`. -/
abbrev unionΨ : cone (uh Q) ⟶ Glue.U (σQ Q) (pairY Q) (pairZ Q) :=
  coneMap (Q.map (atZero A)).p (Glue.pS (pairY Q) (pairZ Q))
    (by rw [u_eq_uh, ← assoc, p_uh, assoc, Glue.pS_idem])

lemma isKarEquiv_unionΦ :
    IsKarEquiv (Glue.pU (σQ Q) (pairY Q) (pairZ Q)) (ph Q) (unionΦ Q) :=
  ⟨unionΨ Q, by simp only [coneMap_comp, (Q.map (atZero A)).p_idem, Glue.pS_idem],
    ⟨Homotopy.ofEq (by simp only [coneMap_comp, (Q.map (atZero A)).p_idem, Glue.pS_idem])⟩,
    ⟨Homotopy.ofEq (by simp only [coneMap_comp, (Q.map (atZero A)).p_idem, Glue.pS_idem])⟩⟩

lemma ph_coneToCoker : ph Q ≫ coneToCoker (splitYZ Q) =
    coneToCoker (splitYZ Q) ≫ (lineData A).map Q.p := by
  ext n : 1
  apply ext_from_X (uh Q) (n - 1) n (by simp)
  · simp
  · have := congrArg (fun f ↦ f.f n) (pS_unionα Q)
    simp only [comp_f] at this
    simp [this]

lemma unionΦ_coneToCoker : unionΦ Q ≫ ph Q ≫ coneToCoker (splitYZ Q) =
    Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫ unionF Q := by
  ext n : 1
  apply ext_from_X (Glue.u (σQ Q) (pairY Q) (pairZ Q)) (n - 1) n (by simp)
  · simp [unionF, Homotopy.ofEq]
  · have := congrArg (fun f ↦ f.f n) (Glue.pS_idem (pairY Q) (pairZ Q))
    simp only [comp_f] at this
    simp [unionF, reassoc_of% this]

lemma isKarEquiv_unionF :
    IsKarEquiv (Glue.pU (σQ Q) (pairY Q) (pairZ Q)) ((lineData A).map Q.p)
      (Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫ unionF Q) := by
  rw [← unionΦ_coneToCoker]
  exact (isKarEquiv_unionΦ Q).comp (isKarEquiv_of_homotopyEquiv (coneToCokerEquiv (splitYZ Q))
    (ph_idem Q) ((lineData A).sym Q).p_idem (ph_coneToCoker Q)) (Glue.pU_idem _ _ _) (ph_idem Q)
    ((lineData A).sym Q).p_idem

lemma pU_unionΦ : Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫ unionΦ Q = unionΦ Q := by
  simp only [coneMap_comp, (Q.map (atZero A)).p_idem, Glue.pS_idem]

lemma unionF_kar : Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫
    (Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫ unionF Q) ≫ (lineData A).map Q.p =
      Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫ unionF Q := by
  rw [← unionΦ_coneToCoker]
  simp only [assoc]
  rw [← ph_coneToCoker, reassoc_of% (ph_idem Q), reassoc_of% (pU_unionΦ Q)]

/-- The union structure pushed forward along `p_∪ ≫ F` is homotopic to `θ_{1/2,1/2} ≫ L(φ)`. -/
def unionConjKar : Homotopy (dualHom A.cz.inv (N + 1) (Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫
    unionF Q) ≫ ((pairY Q).union (pairZ Q)).φ ≫ (Glue.pU (σQ Q) (pairY Q) (pairZ Q) ≫ unionF Q))
      ((lineData A).sym Q).φ :=
  homotopyCongr (unionConj Q) (by
    have hk : dualHom A.cz.inv (N + 1) (Glue.pU (σQ Q) (pairY Q) (pairZ Q)) ≫
        unionφ (pairY Q) (pairZ Q) ≫ Glue.pU (σQ Q) (pairY Q) (pairZ Q) =
          unionφ (pairY Q) (pairZ Q) := ((pairY Q).union (pairZ Q)).φ_kar
    rw [dualHom_comp]
    simp only [assoc]
    rw [reassoc_of% hk]) rfl

end KarUnion

/-! ### The half-line splitting -/

section Main

variable {A : InvCat} {N : ℤ} (Q : SymPoincare A.inv N)

/-- **`Y ∪ Z ≃ Q ⊗ ℝ`**: the union of the two half-line pairs is homotopy isometric to the line
complex `(lineData A).sym Q`. -/
theorem nonempty_union_isometry :
    Nonempty (((pairY Q).union (pairZ Q)).HomotopyIsometry ((lineData A).sym Q)) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := isKarEquiv_unionF Q
  exact ⟨⟨_, g, unionF_kar Q, hg, H₂, H₁, unionConjKar Q⟩⟩

theorem cls_union_pairY_pairZ :
    Lconc.cls ((pairY Q).union (pairZ Q)) = Lconc.tensorLine A N (Lconc.cls Q) := by
  obtain ⟨e⟩ := nonempty_union_isometry Q
  rw [Lconc.cls_eq_of_isometry e, Lconc.tensorLine_cls]

lemma negHalf_pairY (r : ℤ) : negHalf A ((pairY Q).D.X r) :=
  cone_X_mem (negHalf A) ((negLine A).g Q.C)
    (fun _ ↦ Exists.intro (-1) fun _ hv ↦ isZero_cut_E _ _ (by omega))
    (fun _ ↦ Exists.intro 0 fun _ hv ↦ isZero_cut_E _ _ (by omega)) r

lemma posHalf_pairZ (r : ℤ) : posHalf A ((pairZ Q).D.X r) :=
  cone_X_mem (posHalf A) ((posLine A).g Q.C)
    (fun _ ↦ Exists.intro 0 fun _ hv ↦ isZero_cut_E _ _ (by omega))
    (fun _ ↦ Exists.intro 0 fun _ hv ↦ isZero_cut_E _ _ (by omega)) r

end Main

end CZ

/-- **The half-line splitting** (Kar form): every `N`-dimensional Poincaré complex `Q` over `A`
splits, placed at `0`, into a negative half-line pair `Y` and a positive half-line pair `Z` on
`-Q` with `[Y ∪ Z] = [Q ⊗ ℝ]`. -/
theorem halfLineSplitKar (A : InvCat) (N : ℤ) : HalfLineSplitKar A N := fun Q ↦
  ⟨CZ.pairY Q, CZ.pairZ Q, CZ.negHalf_pairY Q, CZ.posHalf_pairZ Q,
    Or.inl (CZ.cls_union_pairY_pairZ Q)⟩

/-- **The half-line splitting** (free form). -/
theorem halfLineSplit (A : InvCat) (N : ℤ) : HalfLineSplit A N := fun Q _ ↦
  halfLineSplitKar A N Q

end

end HSFormal.LTheory

end

end _Consolidated_011
