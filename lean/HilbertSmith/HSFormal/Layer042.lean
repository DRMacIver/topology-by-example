/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer022
public import HSFormal.Layer035
public import HSFormal.Layer036
public import HSFormal.Layer037

/-!
# `HSFormal.Layer042`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.IntegrationDuality
section _Consolidated_001

@[expose] public section

/-!
# Duality-preserving structure of the asymptotic categories

Glue between `AsymptoticCategory`, `AsymptoticSupport`, `AsymptoticRelabel`, `GraphType`,
`TensorTriviality` (strict involutions on `𝒜_G(X)`, `𝒜_S(X)`, `ℬ_Z(X)`, `𝒜_A/𝒜_Y`, with
transpose-closure of `I_S`) and `LTheory.KaroubiFiltration` (`InvCat`s, where the same involutions
appear definitionally: `asymptoticInvolution_eq`, `exteriorInvCat_inv`).

* Lifts of additive and linear functors through quotients; zero objects and biproducts of
  quotients; the quotient of an `InvCat`.  `𝒜_A/𝒜_Y` has finite biproducts and is an `InvCat`
  (`supportQuotientInvCat`).
* The free-sheet functor `ℬ_{1,Z}(X) → ℬ_{G,Z}(X)` (l.849) is additive, `ℚ`-linear and strictly
  duality-preserving (`ExteriorCategory.freeSheetInv`); it is induced by a map of support
  filtrations (`freeSheetFiltrationHom`).
* Lemma 2.2(ii) (`excisionInv`, `excisionInvCatHom`) and Lemma 2.4 (`relabelInv`) are additive,
  `ℚ`-linear and strictly duality-preserving; uniformly continuous push-forward too
  (`pushTailInv`).
* `𝒜_S(X)` is replete (`supportProperty_of_iso`, from `IsAdditiveSub` in `KaroubiFiltration`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric LTheory Compression
open scoped Classical ENNReal Topology Pointwise

universe u v

/-! ### Generic quotients -/

namespace QuotientLift

variable {C : Type*} [Category C] [Preadditive C] {D : Type*} [Category D] [Preadditive D]
  {r : HomRel C} [Preadditive (CategoryTheory.Quotient r)]
  [(Quotient.functor r).Additive]

theorem additive (F : C ⥤ D) [F.Additive] (h : ∀ (x y : C) (f₁ f₂ : x ⟶ y), r f₁ f₂ →
    F.map f₁ = F.map f₂) : (CategoryTheory.Quotient.lift r F h).Additive where
  map_add {_ _ φ ψ} := by
    obtain ⟨f, rfl⟩ := (Quotient.functor r).map_surjective φ
    obtain ⟨g, rfl⟩ := (Quotient.functor r).map_surjective ψ
    rw [← Functor.map_add, Quotient.lift_map_functor_map, Quotient.lift_map_functor_map,
      Quotient.lift_map_functor_map, F.map_add]

omit [(Quotient.functor r).Additive] in
theorem linear (R : Type*) [Semiring R] [Linear R C] [Linear R D]
    [Linear R (CategoryTheory.Quotient r)]
    [(Quotient.functor r).Linear R] (F : C ⥤ D) [F.Linear R]
    (h : ∀ (x y : C) (f₁ f₂ : x ⟶ y), r f₁ f₂ → F.map f₁ = F.map f₂) :
    (CategoryTheory.Quotient.lift r F h).Linear R where
  map_smul {_ _} φ c := by
    obtain ⟨f, rfl⟩ := (Quotient.functor r).map_surjective φ
    rw [← Functor.map_smul, Quotient.lift_map_functor_map, Quotient.lift_map_functor_map,
      F.map_smul]

theorem hasZeroObject [HasZeroObject C] : HasZeroObject (CategoryTheory.Quotient r) :=
  ⟨⟨_, (Quotient.functor r).map_isZero (isZero_zero C)⟩⟩

theorem hasBinaryBiproducts [HasBinaryBiproducts C] :
    HasBinaryBiproducts (CategoryTheory.Quotient r) :=
  ⟨fun X Y ↦ HasBinaryBiproduct.mk ⟨(Quotient.functor r).mapBinaryBicone
    (BinaryBiproduct.bicone X.as Y.as), isBilimitMap _ (BinaryBiproduct.isBilimit _ _)⟩⟩

theorem hasFiniteBiproducts [HasZeroObject C] [HasBinaryBiproducts C] :
    HasFiniteBiproducts (CategoryTheory.Quotient r) :=
  haveI := hasZeroObject (r := r)
  haveI := hasBinaryBiproducts (r := r)
  hasFiniteBiproducts_of_binary

/-- The involution of `C/r` induced by a strict involution of `C` preserving `r`. -/
def involution [Congruence r] (J : StrictInvolution C)
    (hJ : ∀ ⦃X Y : C⦄ (f g : X ⟶ Y), r f g → r (J.star f) (J.star g)) :
    StrictInvolution (CategoryTheory.Quotient r) where
  star φ := Quot.liftOn φ (fun f ↦ (Quotient.functor r).map (J.star f)) fun f g h ↦ by
    rw [HomRel.compClosure_eq_self] at h
    exact CategoryTheory.Quotient.sound _ (hJ f g h)
  star_comp := by
    rintro _ _ _ ⟨f⟩ ⟨g⟩
    exact congrArg (Quotient.functor r).map (J.star_comp f g)
  star_id X := congrArg (Quotient.functor r).map (J.star_id X.as)
  star_add {_ _} φ ψ := by
    obtain ⟨f, rfl⟩ := (Quotient.functor r).map_surjective φ
    obtain ⟨g, rfl⟩ := (Quotient.functor r).map_surjective ψ
    rw [← Functor.map_add]
    exact (congrArg (Quotient.functor r).map (J.star_add f g)).trans (Functor.map_add _)
  star_star := by
    rintro _ _ ⟨f⟩
    exact congrArg (Quotient.functor r).map (J.star_star f)

/-- The quotient of an `InvCat` by a congruence compatible with `+`, `•` and duality. -/
def invCat (A : InvCat) (r : HomRel A) [Congruence r]
    (hadd : ∀ ⦃X Y : A⦄ (f₁ f₂ g₁ g₂ : X ⟶ Y), r f₁ f₂ → r g₁ g₂ → r (f₁ + g₁) (f₂ + g₂))
    (hsmul : ∀ (c : ℚ) ⦃X Y : A⦄ (f₁ f₂ : X ⟶ Y), r f₁ f₂ → r (c • f₁) (c • f₂))
    (hstar : ∀ ⦃X Y : A⦄ (f g : X ⟶ Y), r f g → r (A.inv.star f) (A.inv.star g)) : InvCat :=
  letI := Quotient.preadditive r hadd
  haveI : (Quotient.functor r).Additive := Quotient.functor_additive r hadd
  letI := Quotient.linear ℚ r hsmul
  haveI := hasFiniteBiproducts (r := r)
  { carrier := CategoryTheory.Quotient r
    inv := involution A.inv hstar
    unitary X Y := by
      obtain ⟨b⟩ := A.unitary X.as Y.as
      exact ⟨{ toBinaryBicone := (Quotient.functor r).mapBinaryBicone b.toBinaryBicone
               isBilimit := isBilimitMap _ b.isBilimit
               star_inl := congrArg (Quotient.functor r).map b.star_inl
               star_inr := congrArg (Quotient.functor r).map b.star_inr }⟩ }

end QuotientLift

/-! ### Exterior quotients: `ℚ`-linearity and the `InvCat` structure -/

namespace ExteriorCategory

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X] {Z : Set X}

instance functor_linear : (functor (π := π) (Z := Z)).Linear ℚ :=
  Quotient.linear_functor ℚ _ fun c _ _ _ _ h ↦ by
    simpa only [AsymptoticCategory.idealRel, ← smul_sub] using h.smul c

end ExteriorCategory

theorem asymptoticInvolution_eq {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]
    [∀ i, Fintype (G i)] (π : ∀ i, G i →* H) (X : Type) [MulAction H X] [PseudoEMetricSpace X] :
    asymptoticInvolution π X = AsymptoticCategory.involution π X :=
  rfl

theorem exteriorInvCat_inv {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]
    [∀ i, Fintype (G i)] (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X]
    (Z : Set X) : (exteriorInvCat π Z).inv = ExteriorCategory.involution π Z :=
  rfl

theorem supportKaroubiFiltration_sub_inv {H : Type*} [Group H] {G : ℕ → Type}
    [∀ i, Group (G i)] [∀ i, Fintype (G i)] (π : ∀ i, G i →* H) {X : Type} [MulAction H X]
    [PseudoEMetricSpace X] (S : Set X) :
    (supportKaroubiFiltration π S).sub.inv = AsymptoticCategory.supportInvolution π S :=
  rfl

/-! ### The free-sheet functor `ℬ_{1,Z}(X) → ℬ_{G,Z}(X)` (l.849) -/

section FreeSheet

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]

namespace AsymptoticObject

instance freeSheet_additive : (freeSheet (X := X) π).Additive where
  map_add {_ _ f g} := hom_ext fun i ↦ by
    change sheet (1 : G i) (scalarMatrix π (f + g).1 i) =
      sheet (1 : G i) (scalarMatrix π f.1 i) + sheet (1 : G i) (scalarMatrix π g.1 i)
    rw [← sheet_add]
    rfl

instance freeSheet_linear : (freeSheet (X := X) π).Linear ℚ where
  map_smul f c := hom_ext fun i ↦ by
    change sheet (1 : G i) (scalarMatrix π (c • f).1 i) = c • sheet (1 : G i) (scalarMatrix π f.1 i)
    rw [← sheet_smul]
    rfl

end AsymptoticObject

namespace AsymptoticCategory

instance freeSheet_linear : (freeSheet (X := X) π).Linear ℚ :=
  QuotientLift.linear ℚ _ _

/-- The free-sheet functor `𝒜_1(X) → 𝒜_G(X)` is strictly duality-preserving. -/
def freeSheetInv : InvFunctor (involution (scalarHom H) X) (involution π X) where
  F := freeSheet π
  map_star := freeSheet_map_transpose

end AsymptoticCategory

namespace ExteriorCategory

variable {Z : Set X} (hZ : ∀ h : H, h • Z = Z)

instance freeSheet_additive : (freeSheet π hZ).Additive :=
  QuotientLift.additive _ _

instance freeSheet_linear : (freeSheet π hZ).Linear ℚ :=
  QuotientLift.linear ℚ _ _

theorem freeSheet_map_functor_map {A B : AsymptoticCategory (scalarHom H) X} (φ : A ⟶ B) :
    (freeSheet π hZ).map (functor.map φ) = functor.map ((AsymptoticCategory.freeSheet π).map φ) :=
  rfl

/-- The free-sheet functor commutes strictly with transpose duality. -/
theorem freeSheet_map_transpose {A B : ExteriorCategory (scalarHom H) Z} (φ : A ⟶ B) :
    (freeSheet π hZ).map (transpose φ) = transpose ((freeSheet π hZ).map φ) := by
  obtain ⟨f, rfl⟩ := functor.map_surjective φ
  exact congrArg functor.map (AsymptoticCategory.freeSheet_map_transpose f)

/-- **Free sheets** `ℬ_{1,Z}(X) → ℬ_{G,Z}(X)` as a strictly duality-preserving additive functor;
it transports chain complexes, homotopies and Poincaré complexes (`InvFunctor.mapC`, …). -/
def freeSheetInv : InvFunctor (involution (scalarHom H) Z) (involution π Z) where
  F := freeSheet π hZ
  map_star := freeSheet_map_transpose hZ

end ExteriorCategory

end FreeSheet

section FreeSheetFiltration

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {Z : Set X}

/-- Free sheets as a map of support filtrations `(𝒜_{1,Z} ⊂ 𝒜_1) → (𝒜_{G,Z} ⊂ 𝒜_G)`. -/
def freeSheetFiltrationHom (hZ : ∀ h : H, h • Z = Z) :
    FiltrationHom (supportKaroubiFiltration (scalarHom H) Z) (supportKaroubiFiltration π Z) :=
  ⟨AsymptoticCategory.freeSheetInv, fun _ hA ↦
    (AsymptoticObject.isSupported_freeSheetObj_iff hZ).mpr hA⟩

/-- The induced map of exterior quotients is `ExteriorCategory.freeSheet`. -/
theorem freeSheetFiltrationHom_quot (hZ : ∀ h : H, h • Z = Z) :
    (freeSheetFiltrationHom (π := π) hZ).quot.F = ExteriorCategory.freeSheet π hZ :=
  rfl

end FreeSheetFiltration

/-! ### Duality and additivity of push-forward, relabeling (Lemma 2.4), `𝒜_A/𝒜_Y` and excision
(Lemma 2.2) -/

section Relabel

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]
  {Y : Type v} [MulAction H Y] [PseudoEMetricSpace Y] {j : Y → X}
  (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)

instance AsymptoticObject.pushFunctor_additive (hj : UniformContinuous j) :
    (AsymptoticObject.pushFunctor (π := π) hjeq hj).Additive where
  map_add := rfl

instance AsymptoticObject.pushFunctor_linear (hj : UniformContinuous j) :
    (AsymptoticObject.pushFunctor (π := π) hjeq hj).Linear ℚ where
  map_smul _ _ := rfl

namespace AsymptoticCategory

instance pushTail_additive (hj : UniformContinuous j) : (pushTail (π := π) hjeq hj).Additive :=
  QuotientLift.additive _ _

instance pushTail_linear (hj : UniformContinuous j) : (pushTail (π := π) hjeq hj).Linear ℚ :=
  QuotientLift.linear ℚ _ _

/-- Uniformly continuous equivariant push-forward preserves duality (l.70). -/
def pushTailInv (hj : UniformContinuous j) : InvFunctor (involution π Y) (involution π X) where
  F := pushTail hjeq hj
  map_star := pushTail_transpose hjeq hj

variable (hj : Isometry j) {T : Set X} (hT : Set.range j = T)

instance relabelFunctor_additive : (relabelFunctor (π := π) hjeq hj hT).Additive where
  map_add := by
    intros
    ext1
    exact (pushTail hjeq hj.uniformContinuous).map_add

instance relabelFunctor_linear : (relabelFunctor (π := π) hjeq hj hT).Linear ℚ where
  map_smul _ _ := by
    ext1
    exact (pushTail hjeq hj.uniformContinuous).map_smul _ _

/-- **Lemma 2.4** is duality-preserving: `𝒜_G(Y) → 𝒜_{j(Y)}(X)` as an `InvFunctor`. -/
def relabelInv : InvFunctor (involution π Y) (supportInvolution π T) where
  F := relabelFunctor hjeq hj hT
  map_star f := by
    ext1
    exact pushTail_transpose hjeq hj.uniformContinuous f

end AsymptoticCategory

end Relabel

section SupportQuotient

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticCategory

variable {S A Y B : Set X}

/-- `𝒜_S(X)` is replete: membership is closed under isomorphisms of `𝒜(X)`. -/
theorem supportProperty_of_iso {P Q : AsymptoticCategory π X} (e : P ≅ Q)
    (hP : supportProperty S P) : supportProperty S Q :=
  (supportProperty S).prop_of_iso e hP

example : (supportProperty (π := π) S).IsClosedUnderIsomorphisms := inferInstance

instance SupportQuotient.hasZeroObject : HasZeroObject (SupportQuotient π A Y) :=
  QuotientLift.hasZeroObject

instance SupportQuotient.hasBinaryBiproducts : HasBinaryBiproducts (SupportQuotient π A Y) :=
  QuotientLift.hasBinaryBiproducts

instance SupportQuotient.hasFiniteBiproducts : HasFiniteBiproducts (SupportQuotient π A Y) :=
  QuotientLift.hasFiniteBiproducts

variable (π A Y) in
/-- `𝒜_A/𝒜_Y` as an `InvCat`: the quotient of the `InvCat` `𝒜_A(X)` by `I_Y`. -/
def supportQuotientInvCat : InvCat :=
  haveI : Congruence (C := (supportKaroubiFiltration π A).sub) (subIdealRel π A Y) :=
    subIdealRel_congruence A Y
  QuotientLift.invCat (supportKaroubiFiltration π A).sub (subIdealRel π A Y) subIdealRel_add
    subIdealRel_smul fun _ _ _ _ h ↦
      (congrArg (InIdeal Y) (transpose_sub _ _)).mp (inIdeal_transpose h)

theorem supportQuotientInvCat_carrier :
    (supportQuotientInvCat π A Y).carrier = SupportQuotient π A Y :=
  rfl

theorem supportQuotientInvCat_inv :
    (supportQuotientInvCat π A Y).inv = SupportQuotient.involution π A Y :=
  rfl

instance excisionFunctor_additive : (excisionFunctor (π := π) A B).Additive :=
  QuotientLift.additive _ _

instance excisionFunctor_linear : (excisionFunctor (π := π) A B).Linear ℚ :=
  QuotientLift.linear ℚ _ _

variable (A B) in
/-- **Lemma 2.2(ii)** is duality-preserving: `𝒜_A/𝒜_{A ∩ B} → 𝒜(X)/𝒜_B` as an `InvFunctor`. -/
def excisionInv :
    InvFunctor (SupportQuotient.involution π A (A ∩ B)) (ExteriorCategory.involution π B) where
  F := excisionFunctor A B
  map_star φ := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    rfl

variable (π A B) in
/-- Excision as a morphism of `InvCat`s `𝒜_A/𝒜_{A ∩ B} → ℬ_B(X)`. -/
def excisionInvCatHom : supportQuotientInvCat π A (A ∩ B) ⟶ exteriorInvCat π B :=
  excisionInv A B

end AsymptoticCategory

end SupportQuotient

/-! ### Duality-preserving equivalences -/

namespace UnitaryInverse

variable {V : Type*} [Category V] [Preadditive V] {W : Type*} [Category W] [Preadditive W]
  {J : StrictInvolution V} {J' : StrictInvolution W} (Φ : InvFunctor J J')

/-- Every object is unitarily isomorphic to an image of `Φ`. -/
def UnitarilyEssSurj : Prop :=
  ∀ Y : W, ∃ (X : V) (e : Φ.F.obj X ≅ Y), J'.star e.hom = e.inv

variable {Φ} (h : UnitarilyEssSurj Φ)

/-- The chosen preimage. -/
def obj (Y : W) : V := (h Y).choose

/-- The chosen unitary isomorphism. -/
def iso (Y : W) : Φ.F.obj (obj h Y) ≅ Y := (h Y).choose_spec.choose

theorem star_iso_hom (Y : W) : J'.star (iso h Y).hom = (iso h Y).inv :=
  (h Y).choose_spec.choose_spec

theorem star_iso_inv (Y : W) : J'.star (iso h Y).inv = (iso h Y).hom := by
  rw [← star_iso_hom, J'.star_star]

variable [Φ.F.Full] [Φ.F.Faithful]

/-- The inverse functor of a fully faithful, unitarily essentially surjective `Φ`. -/
@[reducible]
def functor : W ⥤ V where
  obj := obj h
  map g := Φ.F.preimage ((iso h _).hom ≫ g ≫ (iso h _).inv)
  map_id _ := Φ.F.map_injective (by simp)
  map_comp _ _ := Φ.F.map_injective (by simp)

theorem map_functor_map {Y Y' : W} (g : Y ⟶ Y') :
    Φ.F.map ((functor h).map g) = (iso h Y).hom ≫ g ≫ (iso h Y').inv :=
  Φ.F.map_preimage _

/-- The strictly duality-preserving inverse. -/
def inv : InvFunctor J' J where
  F := functor h
  additive := ⟨fun {_ _ _ _} ↦ Φ.F.map_injective (by
    simp only [Φ.F.map_add, Functor.map_preimage, Preadditive.add_comp,
      Preadditive.comp_add])⟩
  map_star g := Φ.F.map_injective (by
    rw [Φ.map_star, map_functor_map, map_functor_map, J'.star_comp, J'.star_comp, star_iso_hom,
      star_iso_inv, Category.assoc])

/-- `Ψ ⋙ Φ ≅ 𝟭`. -/
def counitIso : functor h ⋙ Φ.F ≅ 𝟭 W :=
  NatIso.ofComponents (iso h) fun g ↦ by simp only [Functor.comp_obj, Functor.id_obj,
      Functor.comp_map, Functor.map_preimage, Category.assoc, Iso.inv_hom_id, Category.comp_id,
      Functor.id_map]

theorem counitIso_star (Y : W) : J'.star ((counitIso h).hom.app Y) = (counitIso h).inv.app Y :=
  star_iso_hom h Y

/-- `Φ ⋙ Ψ ≅ 𝟭`. -/
def unitIso : Φ.F ⋙ functor h ≅ 𝟭 V :=
  NatIso.ofComponents (fun X ↦ Φ.F.preimageIso (iso h (Φ.F.obj X))) fun f ↦
    Φ.F.map_injective (by simp)

theorem unitIso_star (X : V) : J.star ((unitIso h).hom.app X) = (unitIso h).inv.app X :=
  Φ.F.map_injective (by simp [unitIso, Φ.map_star, star_iso_hom])

/-- In `InvCat`: a fully faithful, unitarily essentially surjective morphism is an equivalence
up to unitary natural isomorphisms (so it induces isomorphisms on `L`-groups). -/
theorem invCat_equiv {A B : InvCat} {Φ : InvFunctor A.inv B.inv} [Φ.F.Full] [Φ.F.Faithful]
    (h : UnitarilyEssSurj Φ) :
    ∃ Ψ : B ⟶ A, Nonempty (InvCat.UnitaryIso ((Φ : A ⟶ B) ≫ Ψ) (𝟙 A)) ∧
      Nonempty (InvCat.UnitaryIso (Ψ ≫ (Φ : A ⟶ B)) (𝟙 B)) :=
  ⟨inv h, ⟨⟨unitIso h, unitIso_star h⟩⟩, ⟨⟨counitIso h, counitIso_star h⟩⟩⟩

end UnitaryInverse

section Equivalences

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

open AsymptoticObject

namespace AsymptoticCategory

variable {A B : Set X}

/-- The splitting of Lemma 2.2(ii) is unitary. -/
theorem excisionInv_unitarilyEssSurj (hAinv : ∀ h : H, h • A = A) (hcover : A ∪ B = Set.univ) :
    UnitaryInverse.UnitarilyEssSurj (excisionInv (π := π) A B) := fun T ↦ by
  set N := T.as.as
  let P : ∀ i, Fin (N.rank i) → Prop := fun i k ↦ N.label i k ∈ A
  have hsupp : supportProperty A (functor.obj (N.restrict P)) :=
    tendsto_zero_of_forall_eq_zero fun i ↦
    le_antisymm (iSup_le fun b ↦ (infEDist_zero_of_mem ((smul_mem_iff_of_invariant hAinv _ _).mpr
      ((N.mem_range_restrictEmb P i _).mp ⟨b.1, rfl⟩))).le) bot_le
  let E := ExteriorCategory.functor (π := π) (Z := B)
  refine ⟨⟨⟨functor.obj (N.restrict P), hsupp⟩⟩,
    { hom := E.map (functor.map (N.restrictEmb P).incl)
      inv := E.map (functor.map (N.restrictEmb P).proj)
      hom_inv_id := ?_
      inv_hom_id := ?_ }, rfl⟩
  · erw [← Functor.map_comp, ← Functor.map_comp, OrbitEmbedding.incl_proj]
    rfl
  erw [← Functor.map_comp, ← Functor.map_comp, restrict_proj_incl]
  change E.map _ = E.map (functor.map (𝟙 N))
  rw [ExteriorCategory.functor_map_eq_iff, ← Functor.map_sub, inIdeal_map_iff]
  refine tendsto_zero_of_forall_eq_zero fun i ↦
    le_antisymm (endpointDist_le_iff.mpr fun c a hca ↦ ?_) bot_le
  have hc : c = a ∧ ¬ P i a.1 := by
    by_cases hca' : c = a
    · subst hca'
      by_cases hP : P i c.1
      · simp only [sub_val, diagProj_val, id_val, Matrix.sub_apply, diagonal_apply_eq, hP,
          ↓reduceIte, one_apply_eq, sub_self, ne_eq, not_true_eq_false] at hca
      · exact ⟨rfl, hP⟩
    · simp only [sub_val, diagProj_val, id_val, Matrix.sub_apply, diagonal_apply_ne _ hca',
        one_apply_ne hca', sub_self, ne_eq, not_true_eq_false] at hca
  obtain ⟨rfl, hP⟩ := hc
  have hB' : N.fullLabel i c ∈ B := by
    have hx : N.fullLabel i c ∈ A ∪ B := hcover ▸ Set.mem_univ _
    exact hx.resolve_left fun hxA ↦ hP ((smul_mem_iff_of_invariant hAinv _ _).mp hxA)
  exact ⟨(infEDist_zero_of_mem hB').le, (infEDist_zero_of_mem hB').le⟩

/-- **Lemma 2.2(ii) with duality**: excision has a duality-preserving inverse up to unitary
natural isomorphisms. -/
theorem excisionInvCatHom_equiv [CompactSpace X] (hA : IsClosed A) (hB : IsClosed B)
    (hAinv : ∀ h : H, h • A = A) (hcover : A ∪ B = Set.univ) :
    ∃ Ψ : exteriorInvCat π B ⟶ supportQuotientInvCat π A (A ∩ B),
      Nonempty (InvCat.UnitaryIso (excisionInvCatHom π A B ≫ Ψ) (𝟙 _)) ∧
        Nonempty (InvCat.UnitaryIso (Ψ ≫ excisionInvCatHom π A B) (𝟙 _)) :=
  haveI := excisionFunctor_isEquivalence (π := π) hA hB hAinv hcover
  haveI hFull : (excisionInv (π := π) A B).F.Full := inferInstanceAs (excisionFunctor A B).Full
  haveI hFaith : (excisionInv (π := π) A B).F.Faithful :=
    inferInstanceAs (excisionFunctor A B).Faithful
  @UnitaryInverse.invCat_equiv (supportQuotientInvCat π A (A ∩ B)) (exteriorInvCat π B)
    (excisionInv A B) hFull hFaith (excisionInv_unitarilyEssSurj hAinv hcover)

variable {Y : Type} [MulAction H Y] [PseudoEMetricSpace Y] {j : Y → X}
  (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y) (hj : Isometry j) {T : Set X}
  (hT : Set.range j = T)

/-- The relabeling of Lemma 2.4 is unitary. -/
theorem relabelInv_unitarilyEssSurj [IsIsometricSMul H X] [CompactSpace Y] [Nonempty Y] :
    UnitaryInverse.UnitarilyEssSurj (relabelInv (π := π) hjeq hj hT) := by
  subst hT
  intro O
  set N := O.obj.as
  have hK : IsCompact (Set.range j) := isCompact_range hj.continuous
  choose z hz hzeq using fun x : X ↦ hK.exists_infEDist_eq_edist (Set.range_nonempty j) x
  choose y hy using hz
  let M : AsymptoticObject π Y := ⟨N.rank, fun i k ↦ y (N.label i k)⟩
  have hbound : ∀ i (b : Fin (N.rank i) × G i),
      edist (N.fullLabel i b) ((M.push j).fullLabel i b) ≤ N.supportDist (Set.range j) i := by
    intro i b
    have : (M.push j).fullLabel i b = π i b.2 • j (y (N.label i b.1)) := rfl
    rw [this, fullLabel, edist_smul_left, hy, ← hzeq, ← fullLabel_one N i b.1]
    exact infEDist_le_supportDist i _
  let u : M.push j ⟶ N := ⟨fun i ↦ (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ),
    ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_le O.property fun i ↦
      prop_one_le _ _ fun b ↦ hbound i b⟩⟩
  let w : N ⟶ M.push j := ⟨fun i ↦ (1 : Matrix (Fin (N.rank i) × G i) (Fin (N.rank i) × G i) ℚ),
    ⟨fun _ ↦ IsEquivariant.one, tendsto_zero_of_le O.property fun i ↦
      prop_one_le _ _ fun b ↦ (edist_comm _ _).trans_le (hbound i b)⟩⟩
  refine ⟨functor.obj M, ObjectProperty.isoMk _ (functor.mapIso
    { hom := u, inv := w, hom_inv_id := ?_, inv_hom_id := ?_ }), ?_⟩
  · exact hom_ext fun i ↦ Matrix.one_mul 1
  · exact hom_ext fun i ↦ Matrix.one_mul 1
  · ext1
    exact congrArg functor.map (hom_ext fun _ ↦ Matrix.transpose_one)

/-- Lemma 2.4 as a morphism of `InvCat`s `𝒜_G(Y) → 𝒜_{j(Y)}(X)`. -/
def relabelInvCatHom : asymptoticInvCat π Y ⟶ (supportKaroubiFiltration π T).sub :=
  relabelInv hjeq hj hT

/-- **Lemma 2.4 with duality**: relabeling has a duality-preserving inverse up to unitary
natural isomorphisms. -/
theorem relabelInvCatHom_equiv [IsIsometricSMul H X] [CompactSpace Y] [Nonempty Y] :
    ∃ Ψ : (supportKaroubiFiltration π T).sub ⟶ asymptoticInvCat π Y,
      Nonempty (InvCat.UnitaryIso (relabelInvCatHom hjeq hj hT ≫ Ψ) (𝟙 _)) ∧
        Nonempty (InvCat.UnitaryIso (Ψ ≫ relabelInvCatHom hjeq hj hT) (𝟙 _)) :=
  haveI := relabelFunctor_isEquivalence (π := π) hjeq hj hT
  haveI hFull : (relabelInv (π := π) hjeq hj hT).F.Full :=
    inferInstanceAs (relabelFunctor hjeq hj hT).Full
  haveI hFaith : (relabelInv (π := π) hjeq hj hT).F.Faithful :=
    inferInstanceAs (relabelFunctor hjeq hj hT).Faithful
  @UnitaryInverse.invCat_equiv (asymptoticInvCat π Y) (supportKaroubiFiltration π T).sub
    (relabelInv hjeq hj hT) hFull hFaith (relabelInv_unitarilyEssSurj hjeq hj hT)

end AsymptoticCategory

end Equivalences

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Cylinder
section _Consolidated_002

@[expose] public section

/-!
# The algebraic cylinder (L-theory module M2)

For a homotopy isometry `e = (f, g) : (C, φ) ≃ (C', φ')`, the pair
`j = (f, 1) : C ⊕ C' ⟶ C'` with boundary `(C, φ) ⊕ (C', -φ')` and relative structure the
symmetrized Kar homotopy `δφ : f φ f^* ≃ φ'` is a Poincaré pair [Ran89, 3.10]: on the
boundary summand `ι`, `Ψ ι = -φ f` (`bdInc_comp_relDuality`), and `ι p_C^*` is a Kar homotopy
inverse of
`λ = (-1)^r inlX^* k^*` for the kernel inclusion `k = (p, -f) : C ⟶ C ⊕ C'`, the cone homotopy
being `h(x, c) = (0, x)`.  Hence homotopy-isometric complexes are cobordant and `P ⊕ -P` is
null-cobordant.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v u

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

section KarSymm

variable {C : ChainComplex V ℤ}

/-- Ranicki's `T` commutes with Kar compression: `T(q^* h q) = q^* (T h) q`. -/
lemma transposeHomFamily_conj (q : C ⟶ C) (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    transposeHomFamily J N (fun i k ↦ (dualHom J N q).f i ≫ h i k ≫ q.f k) =
      fun i k ↦ (dualHom J N q).f i ≫ transposeHomFamily J N h i k ≫ q.f k := by
  funext r r'
  simp only [transposeHomFamily, dualHom_f, J.star_comp, J.star_star, bidual_hom_f,
    Linear.units_smul_comp, Linear.comp_units_smul, assoc, f_comp_eqToHom q (sub_sub_cancel N r')]

variable [Linear ℚ V]

/-- Symmetrizing a Kar homotopy gives a Kar homotopy. -/
lemma kar_symmHomotopy_hom {q : C ⟶ C} (hq : q ≫ q = q) {φ φ' : dualComplex J N C ⟶ C}
    (hφ : IsStrictSymm J N φ) (hφ' : IsStrictSymm J N φ') (H : Homotopy φ φ')
    (hH : ∀ r r', (dualHom J N q).f r ≫ H.hom r r' ≫ q.f r' = H.hom r r') (r r' : ℤ) :
    (dualHom J N q).f r ≫ (symmHomotopy hφ hφ' H).hom r r' ≫ q.f r' =
      (symmHomotopy hφ hφ' H).hom r r' := by
  have e : H.hom = fun i k ↦ (dualHom J N q).f i ≫ H.hom i k ≫ q.f k :=
    funext₂ fun i k ↦ (hH i k).symm
  have hq' (i : ℤ) : q.f i ≫ q.f i = q.f i := by rw [← comp_f, hq]
  have hq'' (i : ℤ) : (dualHom J N q).f i ≫ (dualHom J N q).f i = (dualHom J N q).f i := by
    rw [← comp_f, ← dualHom_comp, hq]
  rw [symmHomotopy_hom, e, transposeHomFamily_conj]
  simp only [Pi.smul_apply, Pi.add_apply, Linear.comp_smul, Linear.smul_comp, comp_add, add_comp,
    assoc, hq', reassoc_of% (hq'' r)]

end KarSymm

namespace SymPoincare.HomotopyIsometry

variable {P Q : SymPoincare J N} (e : HomotopyIsometry P Q)
  (b : ∀ r, BinaryBicone (P.C.X r) (Q.C.X r))

/-- The boundary map `j = (f, 1) : C ⊕ C' ⟶ C'` of the cylinder. -/
def cylJ : (P.sum Q.neg b).C ⟶ Q.C := sumFst b ≫ e.f + sumSnd b ≫ Q.p

@[reassoc (attr := simp)]
lemma sumInl_cylJ : sumInl b ≫ e.cylJ b = e.f := by simp only [cylJ, comp_add, sumInl_sumFst_assoc,
    sumInl_sumSnd_assoc, zero_comp, add_zero]

@[reassoc (attr := simp)]
lemma sumInr_cylJ : sumInr b ≫ e.cylJ b = Q.p := by simp only [cylJ, comp_add, sumInr_sumFst_assoc,
    zero_comp, sumInr_sumSnd_assoc, zero_add]

lemma cylJ_kar : (P.sum Q.neg b).p ≫ e.cylJ b ≫ Q.p = e.cylJ b := by
  simp only [neg_C, cylJ, add_comp, assoc, f_comp_p, p_idem, comp_add, sumInl_sumFst_assoc,
      p_comp_f, sumInr_sumFst_assoc, zero_comp, comp_zero, add_zero, sumInl_sumSnd_assoc,
      sumInr_sumSnd_assoc, zero_add]

@[reassoc (attr := simp)]
lemma dualHom_cylJ_dualHom_sumInl :
    dualHom J N (e.cylJ b) ≫ dualHom J N (sumInl b) = dualHom J N e.f := by
  rw [← dualHom_comp, sumInl_cylJ]

@[reassoc (attr := simp)]
lemma dualHom_cylJ_dualHom_sumInr :
    dualHom J N (e.cylJ b) ≫ dualHom J N (sumInr b) = dualHom J N Q.p := by
  rw [← dualHom_comp, sumInr_cylJ]

lemma dualHom_cylJ_conj : dualHom J N (e.cylJ b) ≫ (P.sum Q.neg b).φ ≫ e.cylJ b =
    dualHom J N e.f ≫ P.φ ≫ e.f + -Q.φ := by
  simp only [neg_C, neg_comp, comp_neg, add_comp, assoc, sumInl_cylJ, sumInr_cylJ, φ_comp_p,
      comp_add, dualHom_cylJ_dualHom_sumInl_assoc, dualHom_cylJ_dualHom_sumInr_assoc,
      dualHom_p_comp_φ]

/-- The kernel inclusion `k = (p, -f) : C ⟶ C ⊕ C'` of `j = (f, 1)`. -/
def cylKer : P.C ⟶ (P.sum Q.neg b).C := P.p ≫ sumInl b - e.f ≫ sumInr b

@[reassoc (attr := simp)]
lemma cylKer_cylJ : e.cylKer b ≫ e.cylJ b = 0 := by simp only [neg_C, cylKer, sub_comp, assoc,
    sumInl_cylJ, p_comp_f, sumInr_cylJ, f_comp_p, sub_self]

@[reassoc (attr := simp)]
lemma dualHom_sumFst_p_dualHom_sumInl :
    dualHom J N (sumFst b ≫ P.p) ≫ dualHom J N (sumInl b) = dualHom J N P.p := by
  rw [← dualHom_comp, sumInl_sumFst_assoc]

@[reassoc (attr := simp)]
lemma dualHom_sumFst_p_dualHom_sumInr :
    dualHom J N (sumFst b ≫ P.p) ≫ dualHom J N (sumInr b) = 0 := by
  rw [← dualHom_comp, sumInr_sumFst_assoc, zero_comp, dualHom_zero]

variable [Linear ℚ V]

/-- The symmetrized Kar homotopy `f φ f^* ≃ φ'`. -/
def cylHomotopy : Homotopy (dualHom J N e.f ≫ P.φ ≫ e.f) Q.φ :=
  symmHomotopy (P.symm.conj e.f) Q.symm (karHomotopy (p := dualHom J N Q.p) (q := Q.p) e.conj
    (by simp only [assoc, e.f_comp_p]; rw [← assoc, ← dualHom_comp, e.f_comp_p]) Q.φ_kar)

lemma cylHomotopy_kar (r r' : ℤ) :
    (dualHom J N Q.p).f r ≫ e.cylHomotopy.hom r r' ≫ Q.p.f r' = e.cylHomotopy.hom r r' := by
  refine kar_symmHomotopy_hom Q.p_idem _ _ _ (fun r r' ↦ ?_) r r'
  have h₁ (i : ℤ) : Q.p.f i ≫ Q.p.f i = Q.p.f i := by rw [← comp_f, Q.p_idem]
  have h₂ : J.star (Q.p.f (N - r)) ≫ J.star (Q.p.f (N - r)) = J.star (Q.p.f (N - r)) := by
    rw [← J.star_comp, h₁]
  simp only [dualComplex_X, dualHom_f, karHomotopy_hom, assoc, h₁, reassoc_of% h₂]

/-- The relative structure `δφ` of the cylinder: `j (φ ⊕ -φ') j^* = f φ f^* - φ' ≃ 0`. -/
def cylδφ : Homotopy (dualHom J N (e.cylJ b) ≫ (P.sum Q.neg b).φ ≫ e.cylJ b) 0 :=
  homotopyCongr (e.cylHomotopy.add (Homotopy.refl (-Q.φ))) (e.dualHom_cylJ_conj b).symm (by simp)

@[simp]
lemma cylδφ_hom (r r' : ℤ) : (e.cylδφ b).hom r r' = e.cylHomotopy.hom r r' := by
  simp only [dualComplex_X, neg_C, sum_φ, neg_φ, cylδφ, homotopyCongr_hom, Homotopy.add_hom,
      Homotopy.refl_hom, add_zero]

lemma dualHom_pD_comp_cylδφ_hom (r r' : ℤ) :
    (dualHom J N Q.p).f r ≫ (e.cylδφ b).hom r r' = (e.cylδφ b).hom r r' := by
  rw [cylδφ_hom]
  conv_lhs => rw [← e.cylHomotopy_kar r r']
  rw [← assoc, ← comp_f, ← dualHom_comp, Q.p_idem, e.cylHomotopy_kar]

variable [HasBinaryBiproducts V]

lemma cyl_poincare (h : (P.sum Q.neg b).p ≫ e.cylJ b = e.cylJ b ≫ Q.p) :
    IsKarEquiv (dualHom J (N + 1) (coneMap _ _ h)) Q.p (relDuality (e.cylδφ b)) := by
  have hpP : dualHom J N P.p ≫ dualHom J N P.p = dualHom J N P.p := by
    rw [← dualHom_comp, P.p_idem]
  have hpJ : dualHom J (N + 1) (coneMap _ _ h) ≫ dualHom J (N + 1) (coneMap _ _ h) =
      dualHom J (N + 1) (coneMap _ _ h) := by
    rw [← dualHom_comp, coneMap_idem h (P.sum Q.neg b).p_idem Q.p_idem]
  have hH := coneHomotopy (Q.p ≫ sumInr b) h
    (by simp [cylKer] : ((sumFst b ≫ P.p) ≫ e.cylKer b) ≫ e.cylJ b = e.cylJ b ≫ 0)
    (by simp [cylKer, cylJ, comp_sub]; abel) (by simp)
  have hs : dualHom J N P.p ≫
      (dualHom J N (sumFst b ≫ P.p) ≫ bdInc (J := J) (N := N) (e.cylJ b)) ≫
        dualHom J (N + 1) (coneMap _ _ h) = dualHom J N (sumFst b ≫ P.p) ≫ bdInc (e.cylJ b) := by
    simp only [assoc]
    rw [bdInc_comp_dualHom_coneMap]
    simp only [← assoc, ← dualHom_comp]
    congr 2
    simp only [assoc, add_comp, sumInl_sumFst, comp_id, sumInr_sumFst, comp_zero, add_zero, p_idem]
  have hπ : IsKarEquiv (dualHom J (N + 1) (coneMap _ _ h)) (dualHom J N P.p)
      (coneDualFst (e.cylJ b) (e.cylKer b) (e.cylKer_cylJ b)) := by
    refine ⟨_, hs, ⟨Homotopy.ofEq ?_⟩, ⟨homotopyCongr (dualHomotopy J (N + 1) hH).symm
      (coneDualFst_comp_bdInc _ _ _ _).symm rfl⟩⟩
    rw [assoc, bdInc_comp_coneDualFst, ← dualHom_comp]
    simp only [cylKer, sub_comp, assoc, sumInl_sumFst_assoc, p_idem, sumInr_sumFst_assoc,
        zero_comp, comp_zero, sub_zero]
  have hP : IsKarEquiv (dualHom J N P.p) P.p P.φ := P.poincare
  have hφf : IsKarEquiv (dualHom J N P.p) Q.p (P.φ ≫ e.f) :=
    hP.comp ⟨e.g, e.g_kar, ⟨e.gf⟩, ⟨e.fg⟩⟩ hpP P.p_idem Q.p_idem
  refine (hπ.comp hφf.neg hpJ hpP Q.p_idem).of_homotopy ?_
  have hsΨ : (dualHom J N (sumFst b ≫ P.p) ≫ bdInc (e.cylJ b)) ≫ relDuality (e.cylδφ b) =
      -(P.φ ≫ e.f) := by
    simp only [neg_C, dualHom_comp, assoc, sum_φ, neg_φ, bdInc_comp_relDuality, neg_comp, comp_neg,
        add_comp, sumInl_cylJ, sumInr_cylJ, φ_comp_p, neg_add_rev, _root_.neg_neg, comp_add,
        dualHom_sumFst_dualHom_sumInr_assoc, zero_comp, dualHom_sumFst_dualHom_sumInl_assoc,
        zero_add, dualHom_p_comp_φ_assoc]
  rw [← hsΨ]
  exact homotopyCongr (((homotopyCongr (dualHomotopy J (N + 1) hH) rfl
    (coneDualFst_comp_bdInc _ _ (e.cylKer_cylJ b) _).symm).symm.compRight
      (relDuality (e.cylδφ b))))
    (by simp only [assoc]) (dualHom_coneMap_comp_relDuality h _ (P.sum Q.neg b).dualHom_p_comp_φ
      (e.dualHom_pD_comp_cylδφ_hom b))

omit [HasBinaryBiproducts V] in
lemma isSymmHomotopy_cylδφ : IsSymmHomotopy J N (e.cylδφ b) := by
  have hs : IsSymmHomotopy J N e.cylHomotopy := isSymmHomotopy_symmHomotopy _ _ _
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
  rwa [show (e.cylδφ b).hom = e.cylHomotopy.hom from funext₂ (e.cylδφ_hom b)]

/-- The algebraic cylinder of a homotopy isometry `e = (f, g) : P ≃ Q`: the Poincaré pair
`((f, 1) : P ⊕ -Q ⟶ Q, (δφ, φ ⊕ -φ'))` with `δφ : f φ f^* ≃ φ'` [Ran89, 3.10]. -/
@[simps]
def cylinder : SymPair J N where
  bd := P.sum Q.neg b
  D := Q.C
  pD := Q.p
  pD_idem := Q.p_idem
  support := Q.support.mono le_rfl (by omega)
  j := e.cylJ b
  j_kar := e.cylJ_kar b
  δφ := e.cylδφ b
  δφ_kar r r' := by rw [cylδφ_hom, e.cylHomotopy_kar]
  symm := e.isSymmHomotopy_cylδφ b
  poincare := e.cyl_poincare b _

include e in
/-- Homotopy-isometric complexes are cobordant: `P ⊕ -Q` bounds the cylinder. -/
theorem nullCobordant_sum_neg : NullCobordant (P.sum Q.neg b) :=
  ⟨e.cylinder b, rfl⟩

include e in
theorem cobordant (b : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r)) : Cobordant P Q :=
  ⟨b, e.nullCobordant_sum_neg _⟩

end SymPoincare.HomotopyIsometry

namespace SymPoincare

variable [Linear ℚ V] [HasBinaryBiproducts V]

/-- `P ⊕ -P` is null-cobordant (the cylinder of the identity). -/
theorem nullCobordant_sum_neg_self (P : SymPoincare J N)
    (b : ∀ r, BinaryBicone (P.C.X r) (P.C.X r)) :
    NullCobordant (P.sum P.neg b) :=
  (HomotopyIsometry.refl P).nullCobordant_sum_neg b

/-- `P` is cobordant to itself. -/
theorem cobordant_refl (P : SymPoincare J N) (b : ∀ r, UnitaryBicone J (P.C.X r) (P.C.X r)) :
    Cobordant P P :=
  (HomotopyIsometry.refl P).cobordant b

theorem Isometric.cobordant {P Q : SymPoincare J N} (h : Isometric P Q)
    (b : ∀ r, UnitaryBicone J (P.C.X r) (Q.C.X r)) : Cobordant P Q :=
  h.some.cobordant b

end SymPoincare

end

end HSFormal.LTheory

end

end _Consolidated_002
