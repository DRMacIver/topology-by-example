/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer038
public import HSFormal.Layer043
public import HSFormal.Layer046
public import HSFormal.Layer048

/-!
# `HSFormal.Layer053`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.LTheory.BoundaryPoincare
section _Consolidated_001

@[expose] public section

/-!
# The boundary of a Poincaré pair is Poincaré (R1)

[Ran80I, Prop. 3.4] for pairs `(j : C ⟶ D, (δφ, φ))` with `j` degreewise split (the case of
the cubical route: inclusions of based subcomplexes), proved by R2 on the strict ladder

  `0 ⟶ R^{N-*} ⟶ D^{N-*} ⟶ C^{N-*} ⟶ 0`  (dual of `0 ⟶ C ⟶ D ⟶ R ⟶ 0`)
  `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ C ⟶ 0`

with vertical maps `Σ⁻¹(Ψ q^*)`, `Σ⁻¹(TΨ)` and `-φ` (desuspension avoids index casts on `C`;
the squares commute strictly by `Tφ = φ` and `T δφ = δφ`).

* `boundaryHomotopyEquiv`, `isPoincare_of_degreewiseSplit`: R1.
* `SymPair.ofSplit`: based pairs (identity idempotents) whose relative duality map is an
  equivalence are `SymPair`s, the boundary being Poincaré by R1 (l. 1084).
* `isKarEquiv_relDuality_of_split`: `Ψ` is an equivalence iff the relative cap `Ψ q^*` is.
* `isKarEquiv_left`/`isKarEquiv_right`: R2 in `IsKarEquiv` form.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V]

section Desusp

variable {K L : ChainComplex V ℤ}

/-- The desuspension `Σ⁻¹K`: `(Σ⁻¹K)_n = K_{n+1}`, `d = -d`. -/
@[simps, reducible]
def desusp (K : ChainComplex V ℤ) : ChainComplex V ℤ where
  X n := K.X (n + 1)
  d n n' := -K.d (n + 1) (n' + 1)
  shape n n' h := by
    rw [K.shape, neg_zero]
    simp only [ComplexShape.down_Rel] at h ⊢
    omega
  d_comp_d' n n' n'' _ _ := by simp only [comp_neg, neg_comp, d_comp_d, neg_zero]

/-- The desuspension of a chain map. -/
@[simps]
def desuspMap (f : K ⟶ L) : desusp K ⟶ desusp L where
  f n := f.f (n + 1)

@[simp]
lemma desuspMap_comp {M : ChainComplex V ℤ} (f : K ⟶ L) (g : L ⟶ M) :
    desuspMap (f ≫ g) = desuspMap f ≫ desuspMap g := rfl

@[simp]
lemma desuspMap_id (K : ChainComplex V ℤ) : desuspMap (𝟙 K) = 𝟙 _ := rfl

/-- The desuspension of a homotopy. -/
def desuspHomotopy {f g : K ⟶ L} (H : Homotopy f g) : Homotopy (desuspMap f) (desuspMap g) where
  hom n m := -H.hom (n + 1) (m + 1)
  zero n m h := by
    rw [H.zero, neg_zero]
    simp only [ComplexShape.down_Rel] at h ⊢
    omega
  comm n := by
    rw [dNext_eq _ (down_rel_pred n), prevD_eq _ (down_rel_succ n)]
    have h := homotopy_comm H (n + 1) (n - 1 + 1) (n + 1 + 1) (by simp) (by simp)
    simp only [desuspMap_f, neg_comp, comp_neg, neg_neg, h]

/-- The desuspension of a homotopy equivalence. -/
@[simps]
def desuspHomotopyEquiv (e : HomotopyEquiv K L) : HomotopyEquiv (desusp K) (desusp L) where
  hom := desuspMap e.hom
  inv := desuspMap e.inv
  homotopyHomInvId := homotopyCongr (desuspHomotopy e.homotopyHomInvId) rfl rfl
  homotopyInvHomId := homotopyCongr (desuspHomotopy e.homotopyInvHomId) rfl rfl

/-- The sign change `f ↦ -f` of a homotopy equivalence. -/
@[simps]
def HomotopyEquiv.negHom {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y) : HomotopyEquiv X Y where
  hom := -e.hom
  inv := -e.inv
  homotopyHomInvId := homotopyCongr e.homotopyHomInvId (by simp) rfl
  homotopyInvHomId := homotopyCongr e.homotopyInvHomId (by simp) rfl

/-- A homotopy equivalence whose underlying map is replaced by a homotopic one. -/
@[simps]
def HomotopyEquiv.ofHomotopy {X Y : ChainComplex V ℤ} (e : HomotopyEquiv X Y) {f : X ⟶ Y}
    (H : Homotopy e.hom f) : HomotopyEquiv X Y where
  hom := f
  inv := e.inv
  homotopyHomInvId := (H.symm.compRight e.inv).trans e.homotopyHomInvId
  homotopyInvHomId := (H.symm.compLeft e.inv).trans e.homotopyInvHomId

variable (J : StrictInvolution V) (N : ℤ)

/-- `K^{N-*} ≅ Σ⁻¹ K^{N+1-*}`. -/
def dualDesuspIso (K : ChainComplex V ℤ) : dualComplex J N K ≅ desusp (dualComplex J (N + 1) K) :=
  Hom.isoOfComponents (fun n ↦ K.XIsoOfEq (by omega : N - n = N + 1 - (n + 1))) (fun n n' h ↦ by
    simp only [ComplexShape.down_Rel] at h
    simp only [Linear.units_smul_comp, Linear.comp_units_smul,
      Int.negOnePow_succ, Units.neg_smul, neg_neg]
    congr 1
    exact XIsoOfEq_star_d K (by omega) (by omega))

@[simp]
lemma dualDesuspIso_hom_f (K : ChainComplex V ℤ) (n : ℤ) :
    (dualDesuspIso J N K).hom.f n = (K.XIsoOfEq (by omega : N - n = N + 1 - (n + 1))).hom := rfl

@[reassoc]
lemma dualHom_comp_dualDesuspIso_hom (f : K ⟶ L) :
    dualHom J N f ≫ (dualDesuspIso J N K).hom =
      (dualDesuspIso J N L).hom ≫ desuspMap (dualHom J (N + 1) f) := by
  ext n
  simp only [comp_f, dualHom_f, dualDesuspIso_hom_f, desuspMap_f]
  exact star_f_XIsoOfEq f (by omega)

end Desusp

section BottomRow

variable [HasBinaryBiproducts V] {C D : ChainComplex V ℤ} (j : C ⟶ D)

/-- `Σ⁻¹Cone(j) ⟶ C`, `(x, c) ↦ c`. -/
@[simps]
def coneFst : desusp (cone j) ⟶ C where
  f n := fstX j (n + 1) n (down_rel_succ n)
  comm' n n' h := by
    obtain rfl : n = n' + 1 := by simp only [ComplexShape.down_Rel] at h; omega
    simp only [desusp_X, homotopyCofiber_X, homotopyCofiber_d, neg_comp,
        d_fstX j (n' + 1 + 1) (n' + 1) n' (down_rel_succ _) (down_rel_succ _), neg_neg]

/-- The degreewise split sequence `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ C ⟶ 0`. -/
@[simps]
def coneSplit : DegreewiseSplit (desuspMap (inr j)) (coneFst j) where
  t n := sndX j (n + 1)
  s n := inlX j n (n + 1) (down_rel_succ n)
  it n := by simp only [desusp_X, homotopyCofiber_X, desuspMap_f, inr_f, inrX_sndX]
  sq n := by simp only [desusp_X, homotopyCofiber_X, coneFst_f, inlX_fstX]
  total n := by
    dsimp only [desusp_X, homotopyCofiber_X]
    exact (add_comm _ _).trans (cone.id_X j (n + 1) n (down_rel_succ n)).symm

variable {j}

lemma inrX_eqToHom_fstX {a b k : ℤ} (h : a = b) (h' : (cone j).X a = (cone j).X b)
    (hb : (ComplexShape.down ℤ).Rel b k) :
    inrX j a ≫ eqToHom h' ≫ fstX j b k hb = 0 := by
  subst h; simp only [homotopyCofiber_X, eqToHom_refl, id_comp, inrX_fstX]

lemma inlX_eqToHom_fstX {c a b k : ℤ} (hc : (ComplexShape.down ℤ).Rel a c) (h : a = b)
    (h' : (cone j).X a = (cone j).X b) (hb : (ComplexShape.down ℤ).Rel b k) :
    inlX j c a hc ≫ eqToHom h' ≫ fstX j b k hb =
      eqToHom (congrArg C.X (by simp only [ComplexShape.down_Rel] at hc hb; omega : c = k)) := by
  subst h
  obtain rfl : c = k := by simp only [ComplexShape.down_Rel] at hc hb; omega
  simp only [homotopyCofiber_X, eqToHom_refl, id_comp, inlX_fstX]

end BottomRow

section R1

variable [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ} {C D R : ChainComplex V ℤ}
  {j : C ⟶ D} {q : D ⟶ R} (S : DegreewiseSplit j q) {φ : dualComplex J N C ⟶ C}
  (δφ : Homotopy (dualHom J N j ≫ φ ≫ j) 0)

omit [HasBinaryBiproducts V] in
include S in
@[reassoc (attr := simp)]
lemma star_q_star_j (n : ℤ) : J.star (q.f n) ≫ J.star (j.f n) = 0 := by
  rw [← J.star_comp, S.i_q, J.star_zero]

/-- The left square of the ladder, in dimension `N + 1`: `q^* ∘ TΨ = inr ∘ Ψ ∘ (Cone(j) ⟶ R)^*`. -/
lemma dualHom_comp_transposeHom_relDuality (hδφ : IsSymmHomotopy J N δφ) :
    dualHom J (N + 1) q ≫ transposeHom J (N + 1) (relDuality δφ) =
      dualHom J (N + 1) (coneToCoker S) ≫ relDuality δφ ≫ inr j := by
  ext n
  simp only [dualComplex_X, homotopyCofiber_X, comp_f, dualHom_f, transposeHom_f, relDuality_f,
      J.star_add, J.star_comp, StrictInvolution.star_star, StrictInvolution.star_units_smul, assoc,
      add_comp, sub_sub_cancel, eqToHom_naturality, Linear.units_smul_comp, smul_add, comp_add,
      Linear.comp_units_smul, star_q_star_j_assoc S, zero_comp, smul_zero, add_zero, coneToCoker_f,
      inr_f, cone.star_sndX_inrX_assoc, cone.star_sndX_inlX_assoc, comp_zero]
  rw [← relTop_transpose δφ hδφ n]
  simp only [Linear.units_smul_comp, assoc, Linear.comp_units_smul]

omit [HasBinaryBiproducts V] in
lemma XIsoOfEq_star_star_eqToHom {a b n : ℤ} (h : a = b) (h₁ : C.X (N - b) = C.X n)
    (h₂ : C.X (N - a) = C.X n) :
    (D.XIsoOfEq h).hom ≫ J.star (j.f b) ≫ J.star (φ.f b) ≫ eqToHom h₁ =
      J.star (j.f a) ≫ J.star (φ.f a) ≫ eqToHom h₂ := by
  subst h; simp only [XIsoOfEq_rfl, Iso.refl_hom, dualComplex_X, id_comp]

/-- The right square of the ladder: `Σ⁻¹(TΨ)` followed by `Σ⁻¹Cone(j) ⟶ C` is `-φ j^*`. -/
lemma dualDesuspIso_comp_transposeHom_relDuality (hφ : IsStrictSymm J N φ) :
    (dualDesuspIso J N D).hom ≫ desuspMap (transposeHom J (N + 1) (relDuality δφ)) ≫ coneFst j =
      dualHom J N j ≫ (-φ) := by
  ext n
  have hφn := congrArg (fun f ↦ f.f n) hφ
  simp only [transposeHom_f] at hφn
  simp only [dualComplex_X, comp_f, dualDesuspIso_hom_f, desusp_X, homotopyCofiber_X, desuspMap_f,
      transposeHom_f, add_sub_add_right_eq_sub, relDuality_f, J.star_add, J.star_comp,
      StrictInvolution.star_star, StrictInvolution.star_units_smul, assoc, add_comp,
      Linear.units_smul_comp, smul_add, coneFst_f, comp_add, Linear.comp_units_smul, comp_neg,
      neg_f_apply, dualHom_f]
  rw [inrX_eqToHom_fstX (by omega), inlX_eqToHom_fstX _ (by omega), ← hφn, comp_zero, comp_zero,
    smul_zero, zero_add, XIsoOfEq_star_star_eqToHom (h₂ := congrArg C.X (by omega)), smul_smul,
    ← Int.negOnePow_add,
    negOnePow_eq_of_eq (N - n)
      (show (n + 1) * (N - n) + (N - n + 1) = n * (N - n) + 1 + 2 * (N - n) by ring),
    Int.negOnePow_succ]
  simp only [dualComplex_X, Units.neg_smul, Linear.comp_units_smul]

/-- **R1** ([Ran80I, Prop. 3.4], degreewise split case): for a pair `(j : C ⟶ D, (δφ, φ))`
with `j` degreewise split (cokernel `R`), if the relative duality map
`Ψ : Cone(j)^{N+1-*} ⟶ D` is a homotopy equivalence, then so is the boundary
`φ : C^{N-*} ⟶ C`.  Proof: two-out-of-three (`homotopyEquivRight`) on the strict ladder from
`0 ⟶ R^{N-*} ⟶ D^{N-*} ⟶ C^{N-*} ⟶ 0` to `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ C ⟶ 0` with vertical maps
`Σ⁻¹(Ψ ∘ (Cone(j) ⟶ R)^*)`, `Σ⁻¹(TΨ)` and `-φ`. -/
def boundaryHomotopyEquiv (hφ : IsStrictSymm J N φ) (hδφ : IsSymmHomotopy J N δφ)
    (eΨ : HomotopyEquiv (dualComplex J (N + 1) (cone j)) D) (heΨ : eΨ.hom = relDuality δφ) :
    HomotopyEquiv (dualComplex J N C) C :=
  HomotopyEquiv.negHom <| homotopyEquivRight (S.dual J N) (coneSplit j)
    ((HomotopyEquiv.ofIso (dualDesuspIso J N R)).trans (desuspHomotopyEquiv
      ((dualHomotopyEquiv J (N + 1) (coneToCokerEquiv S)).trans eΨ)))
    ((HomotopyEquiv.ofIso (dualDesuspIso J N D)).trans (desuspHomotopyEquiv
      ((dualHomotopyEquiv J (N + 1) eΨ).trans (HomotopyEquiv.ofIso (bidual J (N + 1) (cone j))))))
    (-φ) (by
      dsimp only [HomotopyEquiv.trans, HomotopyEquiv.ofIso]
      simp only [desuspHomotopyEquiv_hom, dualHomotopyEquiv_hom]
      simp only [heΨ, dualHom_comp_dualDesuspIso_hom_assoc, assoc, ← desuspMap_comp]
      congr 2
      exact dualHom_comp_transposeHom_relDuality S δφ hδφ) (by
      dsimp only [HomotopyEquiv.trans, HomotopyEquiv.ofIso]
      simp only [desuspHomotopyEquiv_hom, dualHomotopyEquiv_hom]
      simp only [heΨ, assoc]
      exact (dualDesuspIso_comp_transposeHom_relDuality δφ hφ).symm)

@[simp]
lemma boundaryHomotopyEquiv_hom (hφ : IsStrictSymm J N φ) (hδφ : IsSymmHomotopy J N δφ)
    (eΨ : HomotopyEquiv (dualComplex J (N + 1) (cone j)) D) (heΨ : eΨ.hom = relDuality δφ) :
    (boundaryHomotopyEquiv S δφ hφ hδφ eΨ heΨ).hom = φ := by
  simp only [boundaryHomotopyEquiv, HomotopyEquiv.negHom_hom, homotopyEquivRight_hom, neg_neg]

omit [HasBinaryBiproducts V] in
/-- With identity idempotents, a Kar equivalence is a homotopy equivalence. -/
lemma isKarEquiv_id_iff {X Y : ChainComplex V ℤ} (f : X ⟶ Y) :
    IsKarEquiv (𝟙 X) (𝟙 Y) f ↔ ∃ e : HomotopyEquiv X Y, e.hom = f :=
  ⟨fun ⟨g, _, ⟨H₁⟩, ⟨H₂⟩⟩ ↦ ⟨⟨f, g, H₂, H₁⟩, rfl⟩,
    fun ⟨e, he⟩ ↦ he ▸ ⟨e.inv, by simp, ⟨e.homotopyInvHomId⟩, ⟨e.homotopyHomInvId⟩⟩⟩

include S in
/-- **R1**, `IsPoincare` form: the boundary of a degreewise split pair with identity idempotents
whose relative duality map is an equivalence is Poincaré. -/
theorem isPoincare_of_degreewiseSplit (hφ : IsStrictSymm J N φ) (hδφ : IsSymmHomotopy J N δφ)
    (hΨ : IsKarEquiv (𝟙 _) (𝟙 D) (relDuality δφ)) : IsPoincare J N (𝟙 C) φ := by
  obtain ⟨eΨ, he⟩ := (isKarEquiv_id_iff _).mp hΨ
  rw [isPoincare_iff, dualHom_id]
  exact (isKarEquiv_id_iff _).mpr ⟨_, boundaryHomotopyEquiv_hom S δφ hφ hδφ eΨ he⟩

include S in
/-- For degreewise split `j`, the relative duality map `Ψ` is an equivalence as soon as the
relative cap `Ψ q^* : R^{N+1-*} ⟶ D` is (l. 1015: "`Ψq^*` is precisely cap from relative
cochains to absolute chains"). -/
theorem isKarEquiv_relDuality_of_split
    (h : IsKarEquiv (𝟙 _) (𝟙 D) (dualHom J (N + 1) (coneToCoker S) ≫ relDuality δφ)) :
    IsKarEquiv (𝟙 _) (𝟙 D) (relDuality δφ) := by
  obtain ⟨e, he⟩ := (isKarEquiv_id_iff _).mp h
  let e' := (dualHomotopyEquiv J (N + 1) (coneToCokerEquiv S)).symm.trans e
  have H : Homotopy e'.hom (relDuality δφ) := by
    refine homotopyCongr (((dualHomotopy J (N + 1)
      (coneToCokerEquiv S).homotopyHomInvId).compRight (relDuality δφ))) ?_ (by simp)
    simp only [coneToCokerEquiv, ComplexShape.down_Rel, dualHom_comp, assoc, HomotopyEquiv.trans,
        HomotopyEquiv.symm, dualHomotopyEquiv_homotopyInvHomId, dualHomotopyEquiv_homotopyHomInvId,
        dualHomotopyEquiv_inv, he, e']
  exact (isKarEquiv_id_iff _).mpr ⟨HomotopyEquiv.ofHomotopy e' H, rfl⟩

end R1

section TwoOutOfThree

variable [HasBinaryBiproducts V] {K M Q K' M' Q' : ChainComplex V ℤ} {i : K ⟶ M} {q : M ⟶ Q}
  {i' : K' ⟶ M'} {q' : M' ⟶ Q'} (S : DegreewiseSplit i q) (S' : DegreewiseSplit i' q')
  {l : K ⟶ K'} {m : M ⟶ M'} {r : Q ⟶ Q'}

include S S' in
/-- **R2** in `IsKarEquiv` form (identity idempotents), left. -/
theorem isKarEquiv_left (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q')
    (hm : IsKarEquiv (𝟙 M) (𝟙 M') m) (hr : IsKarEquiv (𝟙 Q) (𝟙 Q') r) :
    IsKarEquiv (𝟙 K) (𝟙 K') l := by
  obtain ⟨em, rfl⟩ := (isKarEquiv_id_iff _).mp hm
  obtain ⟨er, rfl⟩ := (isKarEquiv_id_iff _).mp hr
  exact (isKarEquiv_id_iff _).mpr ⟨homotopyEquivLeft S S' em er l h₁ h₂, rfl⟩

include S S' in
/-- **R2** in `IsKarEquiv` form (identity idempotents), right. -/
theorem isKarEquiv_right (h₁ : i ≫ m = l ≫ i') (h₂ : q ≫ r = m ≫ q')
    (hl : IsKarEquiv (𝟙 K) (𝟙 K') l) (hm : IsKarEquiv (𝟙 M) (𝟙 M') m) :
    IsKarEquiv (𝟙 Q) (𝟙 Q') r := by
  obtain ⟨el, rfl⟩ := (isKarEquiv_id_iff _).mp hl
  obtain ⟨em, rfl⟩ := (isKarEquiv_id_iff _).mp hm
  exact (isKarEquiv_id_iff _).mpr ⟨homotopyEquivRight S S' el em r h₁ h₂, rfl⟩

end TwoOutOfThree

section OfSplit

variable [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ}

lemma coneMap_id {B D : ChainComplex V ℤ} (j : B ⟶ D) :
    coneMap (j := j) (j' := j) (𝟙 B) (𝟙 D) (by simp only [id_comp, comp_id]) = 𝟙 _ := by
  ext i
  apply ext_from_X j (i - 1) i (down_rel_pred i) <;> simp

/-- **Based Poincaré pairs (R1)**: a strictly symmetric pair `(j : C ⟶ D, (δφ, φ))` of complexes
with identity idempotents, `j` degreewise split, whose relative duality map `Ψ` is a homotopy
equivalence.  The boundary `(C, φ)` is Poincaré by `isPoincare_of_degreewiseSplit` (l. 1084:
"a closed controlled duality on each interface"), so this is a `SymPair`. -/
@[simps]
def SymPair.ofSplit {C D R : ChainComplex V ℤ} (hC : SupportedIn (𝟙 C) 0 N)
    (hD : SupportedIn (𝟙 D) 0 (N + 1)) (φ : dualComplex J N C ⟶ C) (hφ : IsStrictSymm J N φ)
    {j : C ⟶ D} {q : D ⟶ R} (S : DegreewiseSplit j q)
    (δφ : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (hδφ : IsSymmHomotopy J N δφ)
    (hΨ : IsKarEquiv (𝟙 _) (𝟙 D) (relDuality δφ)) : SymPair J N where
  bd :=
    { C := C
      p := 𝟙 C
      p_idem := by simp only [comp_id]
      support := hC
      φ := φ
      φ_kar := by simp only [dualHom_id, comp_id, id_comp]
      symm := hφ
      poincare := isPoincare_of_degreewiseSplit S δφ hφ hδφ hΨ }
  D := D
  pD := 𝟙 D
  pD_idem := by simp only [comp_id]
  support := hD
  j := j
  j_kar := by simp only [comp_id, id_comp]
  δφ := δφ
  δφ_kar r r' := by simp only [dualComplex_X, dualHom_id, id_f, comp_id, id_comp]
  symm := hδφ
  poincare := by
    rw [coneMap_id, dualHom_id J (N + 1) (cone j)]
    exact hΨ

end OfSplit

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.SignatureCobordism
section _Consolidated_002

@[expose] public section

/-!
# Cobordism invariance of `Sign_G` (L-theory module M9b)

`PermRep G S` has unitary biproducts (block sums, `PermRep.unitaryBicone`), so it is an `InvCat`
(`PermRep.invCat`; `Free(ℚ[G])` for `S = G`).

For an `(N+1)`-dimensional Poincaré pair `X = (j : C ⟶ D, (δφ, φ))` over `PermRep G S` with
`m = N - m`, the image `L` of `j^* : H^m(D, p_D) → H^m(C, p)` (`SymPair.lagrangian`) is a
`G`-invariant Lagrangian of the middle form of `∂X` ("half lives, half dies", issue I5):
* `L` is isotropic: `⟨j^* y, φ j^* y'⟩ = ⟨y, j φ j^* y'⟩` and `j φ j^* = dδφ + δφδ`;
* `L^⊥ ⊆ L` (`SymPair.mem_lagrangian_of_forall`): for `x ⊥ L`, `j φ x = dw` by Kronecker duality
  over `ℚ`; `ι x = (x, 0)` is a cocycle of `Cone(j)^{N+1-*}` with `Ψ ι x = -dw`, so the homotopy
  inverse of `Ψ` makes `ι p^* x` a coboundary of the cone, and exactness of
  `H^m(D) → H^m(C) → H^{m+1}(D, C)` on cochains (`PermRep.exists_of_bdInc_eq_d`) gives
  `p^* x = j^* β + δα`.

Hence `L = L^⊥`, `2 dim L = dim H^m(C, p)` (`SymPair.two_mul_finrank_lagrangian`) and
`Sign_G(∂X) = 0` for even `m` (`SymPair.sign_bd`).  Only `X.poincare` is used (no separate duality
statement for the pair).  `PermRep.signHom` is `Sign_G` on `Lconc (invCat G S) N` (`sign₄Hom` for
`N = 4`); its value at `1` is the ordinary signature (`signHom_cls_one`) and is unchanged by the
functor `PermRep.forget` to the trivial group, the identity on matrices
(`signHom_map_forget_one`; no factor `1 / |G|`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
open LinearMap (BilinForm)
open scoped Matrix

noncomputable section

namespace PermRep

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S]

section Biprod

@[simp] lemma add_val {X Y : PermRep G S} (f g : X ⟶ Y) : (f + g).1 = f.1 + g.1 := rfl

/-- The morphism sending the basis vector `(i, s)` to `(e i, s)`. -/
def ofFin {X Y : PermRep G S} (e : Fin X.rank → Fin Y.rank) : X ⟶ Y :=
  ⟨Matrix.of fun y x ↦ if y = (e x.1, x.2) then 1 else 0, fun g i s j t ↦ by
    simp only [Prod.ext_iff, Matrix.of_apply, smul_left_cancel_iff]⟩

lemma ofFin_val {X Y : PermRep G S} (e : Fin X.rank → Fin Y.rank) (y : Y.Idx) (x : X.Idx) :
    (ofFin e).1 y x = if y = (e x.1, x.2) then 1 else 0 := rfl

lemma ofFin_comp_star_self {X Y : PermRep G S} {e : Fin X.rank → Fin Y.rank}
    (he : Function.Injective e) : ofFin e ≫ (inv G S).star (ofFin e) = 𝟙 X := by
  ext x x'
  simp only [comp_val, star_val, id_val, Matrix.mul_apply, Matrix.transpose_apply, ofFin_val,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true, Matrix.one_apply]
  simp only [Prod.ext_iff, he.eq_iff]

lemma ofFin_comp_star_eq_zero {X Y Z : PermRep G S} {e : Fin X.rank → Fin Z.rank}
    {e' : Fin Y.rank → Fin Z.rank} (h : ∀ i i', e i ≠ e' i') :
    ofFin e ≫ (inv G S).star (ofFin e') = 0 := by
  ext x x'
  simp only [comp_val, star_val, Matrix.mul_apply, Matrix.transpose_apply, ofFin_val,
    ite_mul, one_mul, zero_mul, Finset.sum_ite_eq', Finset.mem_univ, ite_true]
  simp only [Prod.ext_iff, Ne.symm (h _ _), false_and, ↓reduceIte, ZeroMemClass.coe_zero,
      Matrix.zero_apply]

lemma sum_ofFin_val {X Y : PermRep G S} {e : Fin X.rank → Fin Y.rank} (he : Function.Injective e)
    (i : Fin X.rank) (s : S) (z : Y.Idx) :
    ∑ x : X.Idx, (ofFin e).1 (e i, s) x * (ofFin e).1 z x = if z = (e i, s) then 1 else 0 := by
  have h (x : X.Idx) : ((e i, s) = (e x.1, x.2)) ↔ (i, s) = x := by simp only [Prod.ext_iff,
      he.eq_iff]
  simp only [ofFin_val, h, ite_mul, one_mul, zero_mul, Finset.sum_ite_eq, Finset.mem_univ, ite_true]

lemma sum_ofFin_val_eq_zero {X Y : PermRep G S} {e : Fin X.rank → Fin Y.rank} {k : Fin Y.rank}
    (hk : ∀ i, e i ≠ k) (s : S) (z : Y.Idx) :
    ∑ x : X.Idx, (ofFin e).1 (k, s) x * (ofFin e).1 z x = 0 :=
  Finset.sum_eq_zero fun x _ ↦ by simp only [ofFin_val, Prod.ext_iff, Ne.symm (hk _), false_and,
      ↓reduceIte, mul_ite, mul_one, mul_zero, ite_self]

lemma castAdd_ne_natAdd {a b : ℕ} (i : Fin a) (j : Fin b) : Fin.castAdd b i ≠ Fin.natAdd a j :=
  fun h ↦ by have := congrArg Fin.val h; simp only [Fin.val_castAdd, Fin.val_natAdd] at this; omega

variable (X Y : PermRep G S)

/-- The block sum `ℚ^{(a + b) × S}`. -/
abbrev blockSum : PermRep G S := ⟨X.rank + Y.rank⟩

lemma total : (inv G S).star (ofFin (Y := X.blockSum Y) (Fin.castAdd Y.rank)) ≫
      ofFin (Fin.castAdd Y.rank) + (inv G S).star (ofFin (Y := X.blockSum Y) (Fin.natAdd X.rank)) ≫
      ofFin (Fin.natAdd X.rank) = 𝟙 _ := by
  ext ⟨k, s⟩ z
  simp only [add_val, comp_val, star_val, id_val, Matrix.one_apply, Matrix.add_apply,
    Matrix.mul_apply, Matrix.transpose_apply]
  induction k using Fin.addCases with
  | left i =>
    rw [sum_ofFin_val (Fin.castAdd_injective _ _), sum_ofFin_val_eq_zero fun _ ↦
      (castAdd_ne_natAdd _ _).symm, add_zero]
    simp only [eq_comm]
  | right i =>
    rw [sum_ofFin_val (Fin.natAdd_injective _ _), sum_ofFin_val_eq_zero fun _ ↦
      castAdd_ne_natAdd _ _, zero_add]
    simp only [eq_comm]

/-- The block sum with the basis inclusions and their transposes: a unitary bicone. -/
def unitaryBicone : UnitaryBicone (inv G S) X Y where
  pt := X.blockSum Y
  fst := (inv G S).star (ofFin (Fin.castAdd Y.rank))
  snd := (inv G S).star (ofFin (Fin.natAdd X.rank))
  inl := ofFin (Fin.castAdd Y.rank)
  inr := ofFin (Fin.natAdd X.rank)
  inl_fst := ofFin_comp_star_self (Fin.castAdd_injective _ _)
  inl_snd := ofFin_comp_star_eq_zero castAdd_ne_natAdd
  inr_fst := ofFin_comp_star_eq_zero fun _ _ ↦ (castAdd_ne_natAdd _ _).symm
  inr_snd := ofFin_comp_star_self (Fin.natAdd_injective _ _)
  isBilimit := isBinaryBilimitOfTotal _ (total X Y)
  star_inl := rfl
  star_inr := rfl

instance : HasZeroObject (PermRep G S) :=
  ⟨⟨⟨0⟩, (IsZero.iff_id_eq_zero _).mpr (hom_ext (Matrix.ext fun i _ ↦ i.1.elim0))⟩⟩

instance : HasBinaryBiproducts (PermRep G S) :=
  ⟨fun X Y ↦ .mk ⟨_, (unitaryBicone X Y).isBilimit⟩⟩

instance : HasFiniteBiproducts (PermRep G S) := hasFiniteBiproducts_of_binary

end Biprod

variable (G S) in
/-- `PermRep G S` as a category with involution; for `S = G` this is `Free(ℚ[G])`. -/
@[reducible] def invCat : InvCat where
  carrier := PermRep G S
  inv := inv G S
  unitary X Y := ⟨unitaryBicone X Y⟩

section Exactness

open homotopyCofiber

variable {N : ℤ} {C D : ChainComplex (PermRep G S) ℤ} (j : C ⟶ D)

/-- The restriction `Cone(j)^{N+1-*} ⟶ D^{N+1-*}`, dual to `D ⟶ Cone(j)`. -/
abbrev coneRes : dualComplex (inv G S) (N + 1) (cone j) ⟶ dualComplex (inv G S) (N + 1) D :=
  dualHom (inv G S) (N + 1) (inr j)

/-- A degreewise retraction of `bdInc`. -/
def bdRet (r : ℤ) :
    (dualComplex (inv G S) (N + 1) (cone j)).X r ⟶ (dualComplex (inv G S) N C).X r :=
  r.negOnePow • (inv G S).star (inlX j (N - r) (N + 1 - r) (down_rel_sub N r))

/-- A degreewise section of `coneRes`. -/
def coneSec (r : ℤ) :
    (dualComplex (inv G S) (N + 1) D).X r ⟶ (dualComplex (inv G S) (N + 1) (cone j)).X r :=
  (inv G S).star (sndX j (N + 1 - r))

lemma bdInc_f_comp_bdRet (r : ℤ) : (bdInc j).f r ≫ bdRet (N := N) j r = 𝟙 _ := by
  simp only [dualComplex_X, homotopyCofiber_X, bdInc_f, bdRet, Linear.comp_units_smul,
      Linear.units_smul_comp, cone.star_fstX_inlX, smul_smul, Int.units_mul_self, one_smul]

lemma bdInc_comp_coneRes : bdInc (J := inv G S) (N := N) j ≫ coneRes j = 0 := by
  ext r
  simp only [dualComplex_X, comp_f, homotopyCofiber_X, bdInc_f, dualHom_f, inr_f,
      Linear.units_smul_comp, cone.star_fstX_inrX, smul_zero, ZeroMemClass.coe_zero,
      Matrix.zero_apply, zero_f]

lemma bdRet_comp_bdInc_add (r : ℤ) :
    bdRet (N := N) j r ≫ (bdInc j).f r + (coneRes j).f r ≫ coneSec j r = 𝟙 _ := by
  simp only [bdRet, coneSec, bdInc_f, dualHom_f, inr_f, Linear.units_smul_comp,
    Linear.comp_units_smul, smul_smul, Int.units_mul_self, one_smul]
  rw [← (inv G S).star_comp, ← (inv G S).star_comp, ← (inv G S).star_add,
    ← cone.id_X j _ _ (down_rel_sub N r)]
  exact (inv G S).star_id _

variable (N D) in
/-- The identification `(D^{N+1-*})_{m+1} = (D^{N-*})_m`. -/
def shiftIso (m : ℤ) :
    (dualComplex (inv G S) (N + 1) D).X (m + 1) ⟶ (dualComplex (inv G S) N D).X m :=
  (D.XIsoOfEq (by omega : N + 1 - (m + 1) = N - m)).hom

lemma shiftIso_comp_d (m : ℤ) :
    shiftIso N D m ≫ (dualComplex (inv G S) N D).d m (m - 1) =
      (dualComplex (inv G S) (N + 1) D).d (m + 1) m ≫
        (-(D.XIsoOfEq (by omega : N + 1 - m = N - (m - 1))).hom) := by
  simp [shiftIso, XIsoOfEq_star_d D (by omega : N + 1 - m = N - (m - 1))
    (by omega : N + 1 - (m + 1) = N - m), Int.negOnePow_succ]

lemma coneSec_d_bdRet (m : ℤ) :
    coneSec j (m + 1) ≫ (dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m ≫ bdRet j m =
      -(shiftIso N D m ≫ (dualHom (inv G S) N j).f m) := by
  have h₀ : N + 1 - (m + 1) = N - m := by omega
  have hi : (ComplexShape.down ℤ).Rel (N + 1 - m) (N + 1 - (m + 1)) := by simp; omega
  simp only [coneSec, bdRet, Linear.units_smul_comp, Linear.comp_units_smul,
    cone.star_sndX_d_assoc j _ _ hi, add_comp, assoc, cone.star_fstX_inlX' j hi (down_rel_sub N m),
    cone.star_sndX_inlX, comp_zero, add_zero, star_f_XIsoOfEq, dualHom_f, smul_smul]
  rw [Int.negOnePow_succ, mul_neg, Int.units_mul_self, Units.neg_smul, one_smul]
  rfl

/-- Exactness of `H^m(D) → H^m(C) → H^{m+1}(D, C)` on cochains: if `ι x` is a coboundary in
`Cone(j)^{N+1-*}`, then `x = j^* β + δ α` for a cocycle `β` of `D^{N-*}`. -/
lemma exists_of_bdInc_eq_d (m : ℤ) {x : ((dualComplex (inv G S) N C).X m).Sp}
    {z : ((dualComplex (inv G S) (N + 1) (cone j)).X (m + 1)).Sp}
    (h : toLin ((bdInc j).f m) x =
      toLin ((dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m) z) :
    ∃ β ∈ cycles (dualComplex (inv G S) N D) m, ∃ α, x =
      toLin ((dualHom (inv G S) N j).f m) β +
        toLin ((dualComplex (inv G S) N C).d (m + 1) m) α := by
  have hz : z = toLin ((bdInc j).f (m + 1)) (toLin (bdRet j (m + 1)) z) +
      toLin (coneSec j (m + 1)) (toLin ((coneRes j).f (m + 1)) z) := by
    rw [← toLin_comp, ← toLin_comp, ← toLin_add, bdRet_comp_bdInc_add, toLin_id]
  have hb : toLin ((dualComplex (inv G S) (N + 1) D).d (m + 1) m)
      (toLin ((coneRes j).f (m + 1)) z) = 0 := by
    rw [← toLin_comp, (coneRes j).comm, toLin_comp, ← h, ← toLin_comp, ← comp_f,
      bdInc_comp_coneRes, zero_f, toLin_zero]
  refine ⟨-toLin (shiftIso N D m) (toLin ((coneRes j).f (m + 1)) z), neg_mem ?_,
    toLin (bdRet j (m + 1)) z, ?_⟩
  · rw [cycles, LinearMap.mem_ker, ← toLin_comp, shiftIso_comp_d, toLin_comp, hb, map_zero]
  · have e₁ (a) : toLin (bdRet j m) (toLin ((dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m)
        (toLin ((bdInc j).f (m + 1)) a)) = toLin ((dualComplex (inv G S) N C).d (m + 1) m) a := by
      rw [toLin_comp_eq ((bdInc j).comm (m + 1) m), ← toLin_comp, bdInc_f_comp_bdRet, toLin_id]
    have e₂ (b) : toLin (bdRet j m) (toLin ((dualComplex (inv G S) (N + 1) (cone j)).d (m + 1) m)
        (toLin (coneSec j (m + 1)) b)) =
          -toLin ((dualHom (inv G S) N j).f m) (toLin (shiftIso N D m) b) := by
      rw [← toLin_comp, ← toLin_comp, coneSec_d_bdRet, toLin_neg, toLin_comp]
    have hx := congrArg (toLin (bdRet j m)) h
    rw [← toLin_comp, bdInc_f_comp_bdRet, toLin_id, hz, map_add, map_add, e₁, e₂] at hx
    rw [hx, map_neg, add_comm]

end Exactness

end PermRep

open PermRep

namespace SymPair

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}
  (X : SymPair (inv G S) N) (m : ℤ)

/-- The restriction `j^* : H^m(D, p_D) → H^m(C, p)` to the boundary. -/
def restrict :
    karHomology (dualComplex (inv G S) N X.D) (dualHom (inv G S) N X.pD) m →ₗ[ℚ] X.bd.middle m :=
  karMap m (dualHom (inv G S) N X.j)
    (by rw [← dualHom_comp, ← dualHom_comp, X.j_comp_pD, X.p_comp_j])

/-- The Lagrangian `L = im(j^*) ⊆ H^m(C, p)`. -/
def lagrangian : Submodule ℚ (X.bd.middle m) :=
  LinearMap.range (X.restrict m)

lemma lagrangian_le_comap (g : G) :
    X.lagrangian m ≤ (X.lagrangian m).comap (X.bd.middleRep m g) := by
  rintro _ ⟨y, rfl⟩
  exact ⟨karRep _ _ m g y, karMap_karRep m _ _ g y⟩

variable (hm : m = N - m)

/-- `L` is isotropic: `⟨j^* y, φ j^* y'⟩ = ⟨y, j φ j^* y'⟩` and `j φ j^* = dδφ + δφδ`. -/
theorem lagrangian_isotropic :
    ∀ u ∈ X.lagrangian m, ∀ v ∈ X.lagrangian m, X.bd.middleForm m hm u v = 0 := by
  rintro _ ⟨u, rfl⟩ _ ⟨v, rfl⟩
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y', rfl⟩ := Submodule.Quotient.mk_surjective _ v
  change pairing m hm X.bd.φ (toLin ((dualHom (inv G S) N X.j).f m) y.1)
    (toLin ((dualHom (inv G S) N X.j).f m) y'.1) = 0
  rw [← pairing_conj, pairing_homotopy m hm X.δφ y.2 y'.2, pairing_apply, zero_f, toLin_zero,
    dotProduct_zero]

/-- The cocycle `x` of `C^{N-*}` pairing trivially with `j^*` of all cocycles of `D^{N-*}` is
`j^*` of a cocycle modulo `karBoundaries`: `j φ x` is then a boundary `dw` (Kronecker duality), so
`(x, 0)` is a cocycle of `Cone(j)^{N+1-*}` with `Ψ(x, 0) = -dw`, hence `p^* x` is a coboundary
of the cone (`Ψ` is a Kar homotopy equivalence), and exactness gives `p^* x = j^* β + δα`. -/
theorem exists_sub_mem_karBoundaries {x : ((dualComplex (inv G S) N X.bd.C).X m).Sp}
    (hx : x ∈ cycles (dualComplex (inv G S) N X.bd.C) m)
    (h : ∀ y ∈ cycles (dualComplex (inv G S) N X.D) m,
      pairing m hm X.bd.φ (toLin ((dualHom (inv G S) N X.j).f m) y) x = 0) :
    ∃ y ∈ cycles (dualComplex (inv G S) N X.D) m, x - toLin ((dualHom (inv G S) N X.j).f m) y ∈
      karBoundaries (dualComplex (inv G S) N X.bd.C) (dualHom (inv G S) N X.bd.p) m := by
  obtain ⟨w, hw⟩ : ∃ w, toLin ((X.bd.φ ≫ X.j).f m) x = toLin (X.D.d (m + 1) m) w := by
    have key : ∀ u, (X.D.d (N - (m - 1)) (N - m)).1ᵀ *ᵥ u = 0 →
        toLin (eqToHom (congrArg X.D.X hm)) (toLin ((X.bd.φ ≫ X.j).f m) x) ⬝ᵥ u = 0 := by
      intro u hu
      have hy : u ∈ cycles (dualComplex (inv G S) N X.D) m := by
        rw [PermRep.cycles, LinearMap.mem_ker, dualComplex_d]
        erw [toLin_units_smul, toLin_apply, star_val, hu, smul_zero]
      have := h u hy
      simp only [pairing_apply, dualHom_f, toLin_star_dotProduct, ← toLin_comp] at this
      erw [assoc, ← comp_f, ← f_comp_eqToHom (X.bd.φ ≫ X.j) hm, toLin_comp] at this
      rwa [dotProduct_comm]
    obtain ⟨w, hw⟩ := exists_transpose_mulVec_eq _ key
    refine ⟨toLin (eqToHom (congrArg X.D.X (show N - (m - 1) = m + 1 by omega))) w, ?_⟩
    rw [Matrix.transpose_transpose, ← toLin_apply] at hw
    rw [← toLin_comp_eq (eqToHom_naturality₂ X.D.d (by omega) hm.symm), hw, toLin_eqToHom_trans,
      eqToHom_refl, toLin_id]
  obtain ⟨g, -, -, ⟨K⟩⟩ := X.poincare
  have hv : toLin ((dualComplex (inv G S) (N + 1) (cone X.j)).d m (m - 1))
      (toLin ((bdInc X.j).f m) x) = 0 := by
    rw [← toLin_comp, (bdInc X.j).comm, toLin_comp, LinearMap.mem_ker.mp hx, map_zero]
  have hΨ : toLin (X.Ψ.f m) (toLin ((bdInc X.j).f m) x) = -toLin (X.D.d (m + 1) m) w := by
    rw [← toLin_comp, ← comp_f, X.bdInc_comp_Ψ, neg_f_apply, toLin_neg, hw]
  have hc := congrArg (fun f ↦ toLin f (toLin ((bdInc X.j).f m) x)) (K.comm m)
  rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel m (m - 1) by simp),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel (m + 1) m by simp)] at hc
  simp only [comp_f, toLin_add, toLin_comp, hv, map_zero, zero_add, hΨ, map_neg] at hc
  rw [← toLin_comp_eq (g.comm (m + 1) m)] at hc
  have hz : toLin ((bdInc X.j).f m) (toLin ((dualHom (inv G S) N X.bd.p).f m) x) =
      toLin ((dualComplex (inv G S) (N + 1) (cone X.j)).d (m + 1) m)
        (-toLin (g.f (m + 1)) w - toLin (K.hom m (m + 1)) (toLin ((bdInc X.j).f m) x)) := by
    rw [← toLin_comp, ← comp_f,
      ← bdInc_comp_dualHom_coneMap (comm_of_kar X.bd.p_idem X.pD_idem X.j_kar), comp_f,
      toLin_comp, map_sub, map_neg, hc]
    abel
  obtain ⟨β, hβ, α, hα⟩ := exists_of_bdInc_eq_d X.j m hz
  refine ⟨β, hβ, ?_⟩
  have e : x - toLin ((dualHom (inv G S) N X.j).f m) β =
      (x - toLin ((dualHom (inv G S) N X.bd.p).f m) x) +
        toLin ((dualComplex (inv G S) N X.bd.C).d (m + 1) m) α := by
    rw [hα]
    abel
  rw [e]
  refine add_mem (Submodule.mem_sup_right ?_) (Submodule.mem_sup_left ⟨α, rfl⟩)
  rw [LinearMap.mem_ker, map_sub, ← toLin_comp, ← comp_f, ← dualHom_comp, X.bd.p_idem, sub_self]

/-- Half lives, half dies: `L^⊥ ⊆ L`. -/
theorem mem_lagrangian_of_forall (u : X.bd.middle m)
    (h : ∀ v ∈ X.lagrangian m, X.bd.middleForm m hm v u = 0) : u ∈ X.lagrangian m := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, hy, hxy⟩ := X.exists_sub_mem_karBoundaries m hm x.2 fun y hy ↦
    h _ ⟨Submodule.Quotient.mk ⟨y, hy⟩, rfl⟩
  refine ⟨Submodule.Quotient.mk ⟨y, hy⟩, (Submodule.Quotient.eq _).mpr ?_⟩
  rw [Submodule.mem_comap, ← neg_sub]
  exact neg_mem hxy

/-- `L = L^⊥` for the middle form of the boundary. -/
theorem orthogonal_lagrangian :
    (X.bd.middleForm m hm).orthogonal (X.lagrangian m) = X.lagrangian m :=
  le_antisymm (fun u hu ↦ X.mem_lagrangian_of_forall m hm u hu)
    fun u hu v hv ↦ X.lagrangian_isotropic m hm v hv u hu

include hm in
/-- `2 · dim L = dim H^m(C, p)`. -/
theorem two_mul_finrank_lagrangian :
    2 * Module.finrank ℚ (X.lagrangian m) = Module.finrank ℚ (X.bd.middle m) := by
  have h₁ := LinearMap.BilinForm.finrank_orthogonal (X.bd.middleForm_nondegenerate m hm)
    (X.lagrangian m)
  have h₂ := Submodule.finrank_le (X.lagrangian m)
  rw [X.orthogonal_lagrangian m hm] at h₁
  omega

/-- The boundary of a Poincaré pair has `Sign_G = 0`. -/
theorem sign_bd [Finite G] (he : Even m) : X.bd.sign m hm = 0 :=
  ratEquivariantSignature_eq_zero_of_isotropic (X.bd.isInvariantForm_middleForm m hm he)
    (X.lagrangian_le_comap m) (X.lagrangian_isotropic m hm) (X.two_mul_finrank_lagrangian m hm)

end SymPair

namespace SymPoincare

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] [Finite G] {N : ℤ}
  (m : ℤ) (hm : m = N - m)

/-- A null-cobordant complex has `Sign_G = 0`. -/
theorem sign_eq_zero_of_nullCobordant {P : SymPoincare (inv G S) N} (hP : NullCobordant P)
    (he : Even m) : P.sign m hm = 0 := by
  obtain ⟨X, rfl⟩ := hP
  exact X.sign_bd m hm he

/-- Cobordism invariance of `Sign_G`. -/
theorem sign_eq_of_cobordant {P Q : SymPoincare (inv G S) N} (h : Cobordant P Q) (he : Even m) :
    P.sign m hm = Q.sign m hm := by
  obtain ⟨b, hb⟩ := h
  have := sign_eq_zero_of_nullCobordant m hm hb he
  rwa [sign_sum _ _ m hm _ he, sign_neg _ m hm he, add_neg_eq_zero] at this

end SymPoincare

section RatSign

variable {V₁ V₂ : Type*} [AddCommGroup V₁] [Module ℚ V₁] [FiniteDimensional ℚ V₁]
  [AddCommGroup V₂] [Module ℚ V₂] [FiniteDimensional ℚ V₂] {b₁ : BilinForm ℚ V₁}
  {b₂ : BilinForm ℚ V₂}

/-- The rational signature is an isometry invariant. -/
theorem ratSignature_congr (hb₁ : b₁.IsSymm) (hnd₁ : b₁.Nondegenerate) (hb₂ : b₂.IsSymm)
    (hnd₂ : b₂.Nondegenerate) (e : V₁ ≃ₗ[ℚ] V₂) (he : ∀ v w, b₂ (e v) (e w) = b₁ v w) :
    ratSignature b₂ = ratSignature b₁ := by
  have h := ratEquivariantSignature_congr (G := Unit) (ρ₁ := 1) (ρ₂ := 1)
    ⟨hb₁, hnd₁, fun _ _ _ ↦ rfl⟩ e (fun _ _ ↦ rfl) he
  have h₁ := ratEquivariantSignature_one (G := Unit) (ρ := 1) hb₁ hnd₁ fun _ _ _ ↦ rfl
  have h₂ := ratEquivariantSignature_one (G := Unit) (ρ := 1) hb₂ hnd₂ fun _ _ _ ↦ rfl
  exact_mod_cast h₂.symm.trans ((congrFun h 1).trans h₁)

end RatSign

namespace PermRep

variable {G S : Type} [Group G] [MulAction G S] [Fintype S] [DecidableEq S] {N : ℤ}

variable (G S) in
/-- Forgetting the group: `PermRep G S → PermRep 1 S`, the identity on matrices. -/
@[simps]
def forget : invCat G S ⟶ invCat Unit S where
  F :=
    { obj X := ⟨X.rank⟩
      map f := ⟨f.1, fun _ _ _ _ _ ↦ rfl⟩
      map_id _ := rfl
      map_comp _ _ := rfl }
  additive := ⟨rfl⟩
  map_star _ := rfl

lemma toLin_eqToHom_map_forget (P : SymPoincare (inv G S) N) {a b : ℤ} (h : a = b)
    (v : ((dualComplex (inv G S) N P.C).X a).Sp) :
    toLin (eqToHom (congrArg (dualComplex (inv Unit S) N (P.map (forget G S)).C).X h)) v =
      toLin (eqToHom (congrArg (dualComplex (inv G S) N P.C).X h)) v := by
  subst h
  simp only [SymPoincare.map_C, dualComplex_X, Functor.mapHomologicalComplex_obj_X, eqToHom_refl,
      toLin_id]
  erw [toLin_id]

/-- Forgetting the group is the identity on `H^m(C, p)`. -/
def middleForget (P : SymPoincare (inv G S) N) (m : ℤ) :
    (P.map (forget G S)).middle m ≃ₗ[ℚ] P.middle m :=
  LinearEquiv.refl ℚ (P.middle m)

lemma middleForm_middleForget (P : SymPoincare (inv G S) N) (m : ℤ) (hm : m = N - m)
    (u v : (P.map (forget G S)).middle m) :
    P.middleForm m hm (middleForget P m u) (middleForget P m v) =
      (P.map (forget G S)).middleForm m hm u v := by
  obtain ⟨x, rfl⟩ := Submodule.Quotient.mk_surjective _ u
  obtain ⟨y, rfl⟩ := Submodule.Quotient.mk_surjective _ v
  change pairing m hm P.φ x.1 y.1 = pairing m hm (P.map (forget G S)).φ x.1 y.1
  erw [pairing_apply, pairing_apply, toLin_eqToHom_map_forget P hm]
  rfl

variable [Finite G]

/-- Forgetting the group does not change the signature at `1` (no factor `1 / |G|`). -/
theorem sign_map_forget_one (m : ℤ) (hm : m = N - m) (he : Even m)
    (P : SymPoincare (inv G S) N) : (P.map (forget G S)).sign m hm 1 = P.sign m hm 1 := by
  rw [SymPoincare.sign_one _ m hm he]
  erw [SymPoincare.sign_one _ m hm he]
  have h₁ := P.isInvariantForm_middleForm m hm he
  have h₂ := (P.map (forget G S)).isInvariantForm_middleForm m hm he
  exact congrArg _ (ratSignature_congr h₂.isSymm h₂.nondegenerate h₁.isSymm h₁.nondegenerate
    (middleForget P m) (middleForm_middleForget P m hm)).symm

/-- `Sign_G` descends to the concrete L-group (manuscript (3.1) on `L_N`, issue I5). -/
def signHom (m : ℤ) (hm : m = N - m) (he : Even m) : Lconc (invCat G S) N →+ (G → ℂ) :=
  Lconc.lift (fun P ↦ SymPoincare.sign P m hm) (fun P Q _ ↦ P.sign_sum Q m hm _ he)
    fun _ hP ↦ SymPoincare.sign_eq_zero_of_nullCobordant m hm hP he

@[simp]
lemma signHom_cls (m : ℤ) (hm : m = N - m) (he : Even m) (P : SymPoincare (invCat G S).inv N) :
    signHom m hm he (Lconc.cls P) = P.sign m hm :=
  Lconc.lift_cls _ _ _ P

/-- The value at `1` is the ordinary signature of the middle form. -/
theorem signHom_cls_one (m : ℤ) (hm : m = N - m) (he : Even m)
    (P : SymPoincare (invCat G S).inv N) :
    signHom m hm he (Lconc.cls P) 1 = ratSignature (P.middleForm m hm) := by
  rw [signHom_cls, P.sign_one m hm he]

/-- Naturality at `1` under forgetting the group: `Sign_1(U_* α)(1) = Sign_G(α)(1)`. -/
theorem signHom_map_forget_one (m : ℤ) (hm : m = N - m) (he : Even m)
    (x : Lconc (invCat G S) N) :
    signHom m hm he (Lconc.map (forget G S) x) 1 = signHom m hm he x 1 := by
  obtain ⟨P, rfl⟩ := Lconc.cls_surjective x
  rw [Lconc.map_cls, signHom_cls, signHom_cls]
  exact sign_map_forget_one m hm he P

/-- `Sign_G` on `L_4`, read off `H^2` (manuscript (3.1)). -/
abbrev sign₄Hom : Lconc (invCat G S) 4 →+ (G → ℂ) :=
  signHom 2 (by norm_num) even_two

end PermRep

end

end HSFormal.LTheory

end

end _Consolidated_002
