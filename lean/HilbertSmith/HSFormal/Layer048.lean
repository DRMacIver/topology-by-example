/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer027
public import HSFormal.Layer037
public import HSFormal.Layer042

/-!
# `HSFormal.Layer048`

DAG-level consolidated bundle of 2 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.Integration
section _Consolidated_001

@[expose] public section

/-!
# Integration: forgetting the action, push-forward, and the functor `U`

* Forgetting the action (l.70, l.129): `𝒜_G(X) → 𝒜_1(X)`, reindexing `Fin n × G_i` as the scalar
  basis `Fin (n |G_i|)`, with no factor `1/|G|`; additive, `ℚ`-linear, duality-preserving, and
  compatible with supports: on `𝒜`, `𝒜_S`, `ℬ_Z`, `𝒜_A/𝒜_Y` (commuting with excision), and as a
  map of support filtrations.  Restriction to the subgroups `P_i` is not used by the manuscript
  (l.444–454 only evaluate characters), so it is not formalized.
* Uniformly continuous equivariant push-forward on `𝒜_S` and `ℬ_Z` (l.70).
* `FixedData.U` (l.873): forget the group and `T`, `ℬ_{G,Z}(T × Sⁿ) → ℬ_{1,Z₀}(Sⁿ)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric LTheory Compression
open scoped Classical ENNReal Topology Pointwise

universe u v

/-! ### Forgetting the action, `𝒜_G(X) → 𝒜_1(X)` (l.70, l.129) -/

theorem prop_submatrix_equiv {A B A' B' Y : Type*} [PseudoEMetricSpace Y] (u : Matrix B A ℚ)
    (source : A → Y) (target : B → Y) (e : A' ≃ A) (e' : B' ≃ B) :
    prop (u.submatrix e' e) (source ∘ e) (target ∘ e') = prop u source target := by
  refine le_antisymm (prop_submatrix_le _ _) (prop_le_iff.mpr fun b a h ↦ ?_)
  simpa using edist_le_prop (u := u.submatrix e' e) (source := source ∘ e)
    (target := target ∘ e') (b := e'.symm b) (a := e.symm a) (by simpa using h)

section Forget

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticObject

/-- Forgetting the action: the free basis `Fin n × G_i`, reindexed as the scalar basis
`Fin (n |G_i|)`, each basis vector keeping its label. -/
@[reducible]
def forgetObj (M : AsymptoticObject π X) : AsymptoticObject (scalarHom H) X where
  rank i := M.rank i * Fintype.card (G i)
  label i r := M.fullLabel i ((tensorIdx (G i) (M.rank i)).symm r)

/-- The scalar basis of the forgotten object is the free basis `Fin n × G_i`. -/
def forgetCoord (M : AsymptoticObject π X) (i : ℕ) :
    Fin ((forgetObj M).rank i) × Unit ≃ Fin (M.rank i) × G i :=
  (Equiv.prodPUnit _).trans (tensorIdx (G i) (M.rank i)).symm

omit [PseudoEMetricSpace X] in
theorem fullLabel_forgetObj (M : AsymptoticObject π X) (i : ℕ)
    (b : Fin ((forgetObj M).rank i) × Unit) :
    (forgetObj M).fullLabel i b = M.fullLabel i (forgetCoord M i b) := by
  simp only [fullLabel, forgetObj, MonoidHom.one_apply, one_smul, forgetCoord, Equiv.trans_apply,
      Equiv.prodPUnit_apply]

omit [PseudoEMetricSpace X] in
theorem fullLabel_forgetObj_comp (M : AsymptoticObject π X) (i : ℕ) :
    (forgetObj M).fullLabel i = M.fullLabel i ∘ forgetCoord M i :=
  funext (fullLabel_forgetObj M i)

theorem supportDist_forgetObj (S : Set X) (M : AsymptoticObject π X) (i : ℕ) :
    (forgetObj M).supportDist S i = M.supportDist S i := by
  simp only [supportDist, fullLabel_forgetObj]
  exact (forgetCoord M i).iSup_comp (g := fun b ↦ infEDist (M.fullLabel i b) S)

theorem isSupported_forgetObj_iff {S : Set X} {M : AsymptoticObject π X} :
    (forgetObj M).IsSupported S ↔ M.IsSupported S := by
  simp only [IsSupported, funext (supportDist_forgetObj S M)]

variable {M N P : AsymptoticObject π X}

/-- The matrices of a family, read in the forgotten scalar bases. -/
def forgetMatrix (f : Family M N) : Family (forgetObj M) (forgetObj N) :=
  fun i ↦ (f i).submatrix (forgetCoord N i) (forgetCoord M i)

theorem propSeq_forgetMatrix (f : Family M N) (i : ℕ) :
    propSeq (forgetObj M) (forgetObj N) (forgetMatrix f) i = propSeq M N f i := by
  simp only [propSeq, forgetMatrix, fullLabel_forgetObj_comp]
  exact prop_submatrix_equiv _ _ _ _ _

/-- The forgotten morphism. -/
def forgetHom (f : M ⟶ N) : forgetObj M ⟶ forgetObj N :=
  ⟨forgetMatrix f.1, (⟨fun _ _ _ _ ↦ rfl, (tendsto_propSeq f).congr fun i ↦
    (propSeq_forgetMatrix f.1 i).symm⟩ :
      IsControlled (forgetObj M) (forgetObj N) (forgetMatrix f.1))⟩

@[simp]
theorem forgetHom_val (f : M ⟶ N) (i : ℕ) :
    (forgetHom f).1 i = (f.1 i).submatrix (forgetCoord N i) (forgetCoord M i) :=
  rfl

variable (π X) in
/-- **Forgetting the action** on controlled families. -/
@[simps obj]
def forgetFunctor : AsymptoticObject π X ⥤ AsymptoticObject (scalarHom H) X where
  obj := forgetObj
  map := forgetHom
  map_id M := hom_ext fun i ↦ by
    ext a b
    simp only [forgetHom_val, id_val, submatrix_apply, Matrix.one_apply, EmbeddingLike.apply_eq_iff_eq]
    congr
  map_comp f g := hom_ext fun i ↦ (submatrix_mul_equiv _ _ _ _ _).symm

instance forgetFunctor_additive : (forgetFunctor π X).Additive where
  map_add := rfl

instance forgetFunctor_linear : (forgetFunctor π X).Linear ℚ where
  map_smul _ _ := rfl

/-- Forgetting preserves duality, with no factor `1/|G|` (l.129). -/
theorem forgetHom_transpose (f : M ⟶ N) :
    forgetHom (transpose f) = transpose (forgetHom f) :=
  hom_ext fun _ ↦ (transpose_submatrix _ _ _).symm

end AsymptoticObject

open AsymptoticObject

namespace AsymptoticCategory

variable (π X) in
/-- **Forgetting the action** `𝒜_G(X) → 𝒜_1(X)`. -/
def forget : AsymptoticCategory π X ⥤ AsymptoticCategory (scalarHom H) X :=
  CategoryTheory.Quotient.lift _ (forgetFunctor π X ⋙ functor) fun _ _ _ _ h ↦
    (functor_map_eq_iff _ _).mpr <| h.mono fun i hi ↦ by
      change (forgetHom _).1 i = (forgetHom _).1 i
      simp only [forgetHom_val, hi]

theorem forget_obj (A : AsymptoticCategory π X) :
    (forget π X).obj A = functor.obj (forgetObj A.as) :=
  rfl

theorem forget_map_functor_map {M N : AsymptoticObject π X} (f : M ⟶ N) :
    (forget π X).map (functor.map f) = functor.map (forgetHom f) :=
  rfl

instance forget_additive : (forget π X).Additive :=
  QuotientLift.additive _ _

instance forget_linear : (forget π X).Linear ℚ :=
  QuotientLift.linear ℚ _ _

theorem forget_map_transpose {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    (forget π X).map (transpose φ) = transpose ((forget π X).map φ) := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  exact congrArg functor.map (forgetHom_transpose f)

/-- Forgetting the action as a strictly duality-preserving functor. -/
def forgetInv : InvFunctor (involution π X) (involution (scalarHom H) X) where
  F := forget π X
  map_star := forget_map_transpose

variable {S : Set X}

theorem supportProperty_forget_obj_iff {A : AsymptoticCategory π X} :
    supportProperty S ((forget π X).obj A) ↔ supportProperty S A :=
  isSupported_forgetObj_iff

/-- Forgetting the action preserves the ideal `I_S`. -/
theorem InIdeal.forget_map {A B : AsymptoticCategory π X} {φ : A ⟶ B} (h : InIdeal S φ) :
    InIdeal S ((forget π X).map φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨(forget π X).obj W, supportProperty_forget_obj_iff.mpr hW, (forget π X).map u,
    (forget π X).map v, by simp⟩

variable (π S) in
/-- Forgetting the action on support categories, `𝒜_{G,S}(X) → 𝒜_{1,S}(X)`. -/
def supportForget : SupportCategory π S ⥤ SupportCategory (scalarHom H) S :=
  (supportProperty S).lift ((supportProperty S).ι ⋙ forget π X) fun A ↦
    supportProperty_forget_obj_iff.mpr A.property

@[simp]
theorem supportForget_map_hom {A B : SupportCategory π S} (f : A ⟶ B) :
    ((supportForget π S).map f).hom = (forget π X).map f.hom :=
  rfl

instance supportForget_additive : (supportForget π S).Additive where
  map_add := by intros; ext1; exact (forget π X).map_add

instance supportForget_linear : (supportForget π S).Linear ℚ where
  map_smul _ _ := by ext1; exact (forget π X).map_smul _ _

/-- Forgetting the action on `𝒜_S(X)`, duality-preserving. -/
def supportForgetInv : InvFunctor (supportInvolution π S) (supportInvolution (scalarHom H) S) where
  F := supportForget π S
  map_star f := by ext1; exact forget_map_transpose f.hom

theorem supportForget_comp_ι :
    supportForget π S ⋙ (supportProperty S).ι = (supportProperty S).ι ⋙ forget π X :=
  rfl

end AsymptoticCategory

namespace ExteriorCategory

variable (π) in
/-- Forgetting the action on exterior quotients, `ℬ_{G,Z}(X) → ℬ_{1,Z}(X)`. -/
def forget (Z : Set X) : ExteriorCategory π Z ⥤ ExteriorCategory (scalarHom H) Z :=
  CategoryTheory.Quotient.lift _ (AsymptoticCategory.forget π X ⋙ functor) fun _ _ _ _ h ↦
    (functor_map_eq_iff _ _).mpr (by rw [← Functor.map_sub]; exact h.forget_map)

variable {Z : Set X}

theorem forget_map_functor_map {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    (forget π Z).map (functor.map φ) = functor.map ((AsymptoticCategory.forget π X).map φ) :=
  rfl

theorem functor_comp_forget :
    functor ⋙ forget π Z = AsymptoticCategory.forget π X ⋙ functor :=
  CategoryTheory.Quotient.lift_spec _ _ _

instance forget_additive : (forget π Z).Additive :=
  QuotientLift.additive _ _

instance forget_linear : (forget π Z).Linear ℚ :=
  QuotientLift.linear ℚ _ _

theorem forget_map_transpose {A B : ExteriorCategory π Z} (φ : A ⟶ B) :
    (forget π Z).map (transpose φ) = transpose ((forget π Z).map φ) := by
  obtain ⟨f, rfl⟩ := functor.map_surjective φ
  exact congrArg functor.map (AsymptoticCategory.forget_map_transpose f)

/-- Forgetting the action on `ℬ_Z(X)`, duality-preserving. -/
def forgetInv : InvFunctor (involution π Z) (involution (scalarHom H) Z) where
  F := forget π Z
  map_star := forget_map_transpose

end ExteriorCategory

end Forget

section ForgetFiltration

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

variable (π) in
/-- Forgetting the action as a map of support filtrations `(𝒜_{G,S} ⊂ 𝒜_G) → (𝒜_{1,S} ⊂ 𝒜_1)`. -/
def forgetFiltrationHom (S : Set X) :
    FiltrationHom (supportKaroubiFiltration π S) (supportKaroubiFiltration (scalarHom H) S) :=
  ⟨AsymptoticCategory.forgetInv, fun _ hA ↦
    AsymptoticCategory.supportProperty_forget_obj_iff.mpr hA⟩

theorem forgetFiltrationHom_quot (Z : Set X) :
    (forgetFiltrationHom π Z).quot.F = ExteriorCategory.forget π Z :=
  rfl

end ForgetFiltration

/-! ### Forgetting the action on `𝒜_A/𝒜_Y`, compatible with excision -/

section ForgetQuotient

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticCategory

variable (π) in
/-- Forgetting the action on `𝒜_A/𝒜_Y`. -/
def SupportQuotient.forget (A Y : Set X) :
    SupportQuotient π A Y ⥤ SupportQuotient (scalarHom H) A Y :=
  CategoryTheory.Quotient.lift _ (supportForget π A ⋙ SupportQuotient.functor) fun _ _ _ _ h ↦
    CategoryTheory.Quotient.sound _ <| by
      have := h.forget_map
      rw [Functor.map_sub] at this
      exact this

variable {A Y B : Set X}

theorem SupportQuotient.functor_comp_forget :
    SupportQuotient.functor ⋙ SupportQuotient.forget π A Y =
      supportForget π A ⋙ SupportQuotient.functor :=
  CategoryTheory.Quotient.lift_spec _ _ _

instance SupportQuotient.forget_additive : (SupportQuotient.forget π A Y).Additive :=
  QuotientLift.additive _ _

instance SupportQuotient.forget_linear : (SupportQuotient.forget π A Y).Linear ℚ :=
  QuotientLift.linear ℚ _ _

/-- Forgetting the action on `𝒜_A/𝒜_Y`, duality-preserving. -/
def SupportQuotient.forgetInv :
    InvFunctor (SupportQuotient.involution π A Y) (SupportQuotient.involution (scalarHom H) A Y)
    where
  F := SupportQuotient.forget π A Y
  map_star φ := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    exact congrArg SupportQuotient.functor.map ((supportForgetInv (π := π) (S := A)).map_star f)

/-- Forgetting the action commutes with the excision functor of Lemma 2.2. -/
theorem excisionFunctor_comp_forget :
    excisionFunctor A B ⋙ ExteriorCategory.forget π B =
      SupportQuotient.forget π A (A ∩ B) ⋙ excisionFunctor A B := by
  refine CategoryTheory.Quotient.lift_unique' _ _ _ ?_
  rw [← Functor.assoc, ← Functor.assoc, functor_comp_excisionFunctor,
    SupportQuotient.functor_comp_forget, Functor.assoc, Functor.assoc,
    ExteriorCategory.functor_comp_forget, functor_comp_excisionFunctor, ← Functor.assoc,
    ← Functor.assoc, supportForget_comp_ι]

end AsymptoticCategory

end ForgetQuotient

/-! ### Push-forward on support and exterior categories -/

section Push

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]
  {Y : Type v} [MulAction H Y] [PseudoEMetricSpace Y] {j : Y → X}
  (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)

omit [MulAction H X] [MulAction H Y] in
theorem exists_infEDist_lt_of_uniformContinuous (hj : UniformContinuous j) {Z : Set Y}
    {Z' : Set X} (hZ : Set.MapsTo j Z Z') {ε : ℝ≥0∞} (hε : 0 < ε) :
    ∃ δ > 0, ∀ y, infEDist y Z < δ → infEDist (j y) Z' < ε := by
  obtain ⟨δ, hδ, h⟩ := EMetric.uniformContinuous_iff.mp hj ε hε
  refine ⟨δ, hδ, fun y hy ↦ ?_⟩
  obtain ⟨z, hz, hyz⟩ := infEDist_lt_iff.mp hy
  exact (infEDist_le_edist_of_mem (hZ hz)).trans_lt (h hyz)

omit [∀ i, Fintype (G i)] in
include hjeq in
/-- Uniformly continuous push-forward with `j(Z) ⊆ Z'` maps `𝒜_Z(Y)` into `𝒜_{Z'}(X)`. -/
theorem AsymptoticObject.IsSupported.push (hj : UniformContinuous j) {Z : Set Y} {Z' : Set X}
    (hZ : Set.MapsTo j Z Z') {M : AsymptoticObject π Y} (hM : M.IsSupported Z) :
    (M.push j).IsSupported Z' := by
  refine ENNReal.tendsto_nhds_zero.mpr fun ε hε ↦ ?_
  obtain ⟨δ, hδ, h⟩ := exists_infEDist_lt_of_uniformContinuous hj hZ hε
  filter_upwards [(tendsto_order.1 hM).2 δ hδ] with i hi
  refine iSup_le fun b ↦ ?_
  rw [AsymptoticObject.fullLabel_push hjeq]
  exact (h _ ((AsymptoticObject.infEDist_le_supportDist (M := M) i b).trans_lt hi)).le

namespace AsymptoticCategory

variable (hj : UniformContinuous j) {Z : Set Y} {Z' : Set X} (hZ : Set.MapsTo j Z Z')
include hZ

theorem supportProperty_pushTail_obj {A : AsymptoticCategory π Y} (hA : supportProperty Z A) :
    supportProperty Z' ((pushTail hjeq hj).obj A) :=
  AsymptoticObject.IsSupported.push hjeq hj hZ hA

theorem InIdeal.pushTail_map {A B : AsymptoticCategory π Y} {φ : A ⟶ B} (h : InIdeal Z φ) :
    InIdeal Z' ((pushTail hjeq hj).map φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨(pushTail hjeq hj).obj W, supportProperty_pushTail_obj hjeq hj hZ hW,
    (pushTail hjeq hj).map u, (pushTail hjeq hj).map v, by simp⟩

end AsymptoticCategory

namespace ExteriorCategory

variable (hj : UniformContinuous j) {Z : Set Y} {Z' : Set X} (hZ : Set.MapsTo j Z Z')

/-- Push-forward `ℬ_Z(Y) → ℬ_{Z'}(X)` along a uniformly continuous equivariant `j` with
`j(Z) ⊆ Z'`. -/
def push : ExteriorCategory π Z ⥤ ExteriorCategory π Z' :=
  CategoryTheory.Quotient.lift _ (AsymptoticCategory.pushTail hjeq hj ⋙ functor)
    fun _ _ _ _ h ↦ (functor_map_eq_iff _ _).mpr (by
      rw [← Functor.map_sub]; exact AsymptoticCategory.InIdeal.pushTail_map hjeq hj hZ h)

instance push_additive : (push (π := π) hjeq hj hZ).Additive :=
  QuotientLift.additive _ _

instance push_linear : (push (π := π) hjeq hj hZ).Linear ℚ :=
  QuotientLift.linear ℚ _ _

theorem push_map_transpose {A B : ExteriorCategory π Z} (φ : A ⟶ B) :
    (push hjeq hj hZ).map (transpose φ) = transpose ((push hjeq hj hZ).map φ) := by
  obtain ⟨f, rfl⟩ := functor.map_surjective φ
  exact congrArg functor.map (AsymptoticCategory.pushTail_transpose hjeq hj f)

/-- Push-forward of exterior quotients, duality-preserving (l.70). -/
def pushInv : InvFunctor (involution π Z) (involution π Z') where
  F := push hjeq hj hZ
  map_star := push_map_transpose hjeq hj hZ

end ExteriorCategory

variable (π X) in
/-- Forget the action and push to a point, `𝒜_G(X) → 𝒜_1(pt)` (l.1121): the functor behind
`σ_tail(α) = σ_tail(U_*α)`. -/
def AsymptoticCategory.toPointInv :
    InvFunctor (AsymptoticCategory.involution π X)
      (AsymptoticCategory.involution (scalarHom H) Unit) :=
  AsymptoticCategory.forgetInv.comp
    (AsymptoticCategory.pushTailInv (j := fun _ : X ↦ ()) (fun _ _ ↦ rfl) uniformContinuous_const)

end Push

section PushFiltration

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]
  {Y : Type} [MulAction H Y] [PseudoEMetricSpace Y] {j : Y → X}

/-- Push-forward as a map of support filtrations `(𝒜_Z(Y) ⊂ 𝒜(Y)) → (𝒜_{Z'}(X) ⊂ 𝒜(X))`. -/
def pushFiltrationHom (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y) (hj : UniformContinuous j)
    {Z : Set Y} {Z' : Set X} (hZ : Set.MapsTo j Z Z') :
    FiltrationHom (supportKaroubiFiltration π Z) (supportKaroubiFiltration π Z') :=
  ⟨AsymptoticCategory.pushTailInv hjeq hj, fun _ hA ↦
    AsymptoticCategory.supportProperty_pushTail_obj hjeq hj hZ hA⟩

end PushFiltration

/-! ### The functor `U` of l.873 -/

namespace FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M) {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* d.Cp)

/-- **The functor `U`** (l.873): forget the group and `T`, retaining the sphere coordinate,
`ℬ_{G,Z}(T × Sⁿ) → ℬ_{1,Z₀}(Sⁿ)`; strictly duality-preserving. -/
def U : InvFunctor (ExteriorCategory.involution π d.ZS)
    (ExteriorCategory.involution (scalarHom d.Cp) d.Z₀S) :=
  (ExteriorCategory.forgetInv (π := π) (Z := d.ZS)).comp
    (ExteriorCategory.pushInv (j := Prod.snd) (fun _ _ ↦ rfl) uniformContinuous_snd
      fun _ hx ↦ hx.2)

/-- `U` as the composite of the maps of support filtrations; it is induced on `ℬ` by
`InvCat`-morphisms of `𝒜`. -/
theorem U_eq : (d.U π).F = ((forgetFiltrationHom π d.ZS).comp (pushFiltrationHom
    (j := Prod.snd) (fun _ _ ↦ rfl) uniformContinuous_snd fun _ hx ↦ hx.2)).quot.F := by
  rw [FiltrationHom.comp_quot]
  rfl

end FixedData

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.LTheory.Union
section _Consolidated_002

@[expose] public section

/-!
# Pairs with boundary in `U` become closed in `A/U`; excision (L-theory module M3)

* `SymPair.closedOfIsZero`: a Poincaré pair whose boundary objects vanish is a closed
  `(N+1)`-dimensional Poincaré complex `(D, p_D, δφ)`; `relTop_transpose` is `T δφ = δφ` in
  dimension `N + 1`.
* `SymPair.toClosed Φ`: the same after a duality-preserving functor `Φ` killing the boundary;
  `SymPair.toQuot F` for `Φ = A ⟶ A/U` ("a pair with boundary in `U` becomes closed in `A/U`",
  l. 217–237, the representative of H2) and `SymPair.bdLift F` (the boundary in `U`), with
  naturality under maps of filtrations (`toQuot_map`, `bdLift_map`).
* **R3** `isometric_toClosed`/`isometric_toQuot`(`_of_split`): a map `D ⟶ P` from the top of a
  pair into a closed complex which is an equivalence modulo `U` and preserves the structure
  modulo `U` is a homotopy isometry in `A/U`.

**Decision on unions.** The union `𝒰 = V_A ∪_P V_B` of l. 1045–1071 and its collapse
comparison l. 1059–1080 are *not* formalized: on the cubical route (simplicial-design F29, C8)
Lemma 4.1 is applied to the closed manifold complex `W` itself, whose image in `𝒬/𝒜_B` is
identified with the `A`-pair representative by R3, after which H2 computes the boundary.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

universe v v' u u'

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

section RelTopSymm

variable {B D : ChainComplex V ℤ} {j : B ⟶ D} {φ : dualComplex J N B ⟶ B}

@[reassoc]
lemma eqToHom_comp_star_homotopy_hom {X Y : ChainComplex V ℤ} {f g : X ⟶ Y} (H : Homotopy f g)
    (a b b' : ℤ) (h : b = b') :
    eqToHom (congrArg Y.X h) ≫ J.star (H.hom a b') = J.star (H.hom a b) := by
  subst h; simp only [eqToHom_refl, id_comp]

/-- A symmetric relative boundary gives a strictly symmetric top structure in dimension `N + 1`:
`T δφ = δφ` (Ranicki's `T` in dimension `N + 1`). -/
lemma relTop_transpose (H : Homotopy (dualHom J N j ≫ φ ≫ j) 0) (hH : IsSymmHomotopy J N H)
    (r : ℤ) : (r * (N + 1 - r)).negOnePow •
      (J.star (relTop H (N + 1 - r)) ≫ eqToHom (congrArg D.X (sub_sub_cancel (N + 1) r))) =
      relTop H r := by
  rw [IsSymmHomotopy, transposeHomotopy_hom] at hH
  have h := congrFun (congrFun hH (r - 1)) r
  rw [relTop_eq H (N - r) (N + 1 - r) (by omega), relTop, ← h]
  simp only [transposeHomFamily, bidual_hom_f, J.star_comp, XIsoOfEq, eqToIso.hom, star_eqToHom,
    Linear.comp_units_smul, smul_smul, assoc, eqToHom_trans]
  rw [eqToHom_comp_star_homotopy_hom_assoc H _ _ _ (by omega : N + 1 - r = N - (r - 1)),
    ← Int.negOnePow_add]
  congr 1
  exact negOnePow_eq_of_eq 0 (by ring)

end RelTopSymm

namespace SymPair

open homotopyCofiber

variable [HasBinaryBiproducts V] (X : SymPair J N)

section IsZero

variable (hZ : ∀ r, IsZero (X.bd.C.X r))
include hZ

lemma j_f_eq_zero (r : ℤ) : X.j.f r = 0 := (hZ r).eq_of_src _ _

/-- With vanishing boundary, the relative top `δφ` is a chain map `D^{N+1-*} ⟶ D` (l. 966). -/
@[simps]
def topHom : dualComplex J (N + 1) X.D ⟶ X.D where
  f r := X.top r
  comm' r r' h := by simp only [dualComplex_X, X.top_comm r r' h, Linear.units_smul_comp, comp_f,
      dualHom_f, X.j_f_eq_zero hZ, StrictInvolution.star_zero, comp_zero, add_zero]

/-- With vanishing boundary, the projection `Cone(j) ⟶ D` is a chain map. -/
@[simps]
def coneSnd : cone X.j ⟶ X.D where
  f i := sndX X.j i
  comm' i i' h := by simp only [homotopyCofiber_X, homotopyCofiber_d, d_sndX X.j i i' h,
      X.j_f_eq_zero hZ, comp_zero, zero_add]

/-- With vanishing boundary, `inr : D ⟶ Cone(j)` is an isomorphism. -/
@[simps]
def coneIso : cone X.j ≅ X.D where
  hom := X.coneSnd hZ
  inv := inr X.j
  hom_inv_id := by
    ext i
    have h : fstX X.j i (i - 1) (by simp) = 0 := (hZ _).eq_of_tgt _ _
    rw [comp_f, id_f, cone.id_X X.j i (i - 1) (by simp), h]
    simp only [homotopyCofiber_X, coneSnd_f, inr_f, zero_comp, zero_add]
  inv_hom_id := by ext; simp only [comp_f, homotopyCofiber_X, inr_f, coneSnd_f, inrX_sndX, id_f]

lemma relDuality_eq_of_isZero : relDuality X.δφ = dualHom J (N + 1) (inr X.j) ≫ X.topHom hZ := by
  ext r
  simp only [dualComplex_X, homotopyCofiber_X, relDuality_f, X.j_f_eq_zero hZ, comp_zero,
      smul_zero, add_zero, comp_f, dualHom_f, inr_f, topHom_f]

lemma inr_comp_coneIdem_comp_coneSnd :
    inr X.j ≫ X.coneIdem ≫ X.coneSnd hZ = X.pD := by
  ext; simp only [comp_f, homotopyCofiber_X, inr_f, coneSnd_f, coneMap_f_sndX, inrX_sndX_assoc]

/-- **A pair whose boundary vanishes is closed**: the top `(D, p_D, δφ)` is an
`(N+1)`-dimensional strictly symmetric Poincaré complex, since `Ψ = δφ ∘ inr^*` with
`inr : D ≅ Cone(j)`. -/
@[simps]
def closedOfIsZero : SymPoincare J (N + 1) where
  C := X.D
  p := X.pD
  p_idem := X.pD_idem
  support := X.support
  φ := X.topHom hZ
  φ_kar := by
    ext r
    simp only [comp_f, dualHom_f, topHom_f, top]
    rw [← assoc, star_comp_relTop X.δφ X.dualHom_pD_comp_δφ_hom, relTop, assoc,
      X.δφ_hom_comp_pD]
  symm := by
    ext r
    rw [transposeHom_f]
    exact relTop_transpose X.δφ X.symm r
  poincare := by
    have h := X.poincare.conjIso (dualIso J (N + 1) (X.coneIso hZ)).symm
    simp only [Iso.symm_inv, Iso.symm_hom, dualIso_hom, dualIso_inv, coneIso_hom, coneIso_inv,
      ← dualHom_comp, assoc, X.inr_comp_coneIdem_comp_coneSnd hZ] at h
    rw [isPoincare_iff]
    convert h using 1
    rw [relDuality_eq_of_isZero X hZ, ← assoc, ← dualHom_comp, ← X.coneIso_inv hZ,
      ← X.coneIso_hom hZ, Iso.inv_hom_id, dualHom_id, id_comp]

end IsZero

end SymPair

/-- Poincaré complexes with the same underlying Kar complex and structure are equal. -/
lemma SymPoincare.ext_of_φ {P Q : SymPoincare J N} (hC : P.C = Q.C) (hp : HEq P.p Q.p)
    (hφ : HEq P.φ Q.φ) : P = Q := by
  cases P; cases Q; cases hC; cases hp; cases hφ; rfl

/-- An isomorphism is a Kar equivalence between the identity idempotents. -/
lemma IsKarEquiv.of_isIso {X Y : ChainComplex V ℤ} (f : X ⟶ Y) [IsIso f] :
    IsKarEquiv (𝟙 X) (𝟙 Y) f :=
  ⟨inv f, by simp, ⟨Homotopy.ofEq (by simp)⟩, ⟨Homotopy.ofEq (by simp)⟩⟩

section ToClosed

variable [HasBinaryBiproducts V] {W : Type u'} [Category.{v'} W] [Preadditive W]
  [HasBinaryBiproducts W] {J' : StrictInvolution W}

namespace SymPair

variable (X : SymPair J N) (Φ : InvFunctor J J') (hZ : ∀ r, IsZero (Φ.F.obj (X.bd.C.X r)))

/-- **A pair whose boundary is killed by `Φ` becomes closed** (l. 230: "P has become zero"):
the image `(Φ D, Φ p_D, Φ δφ)` of the top is an `(N+1)`-dimensional Poincaré complex. -/
abbrev toClosed : SymPoincare J' (N + 1) := (X.map Φ).closedOfIsZero hZ

@[simp]
lemma map_top (r : ℤ) : (X.map Φ).top r = Φ.F.map (X.top r) :=
  InvFunctor.relTop_mapRel Φ X.δφ r

include hZ in
lemma toClosed_φ_f (r : ℤ) : (X.toClosed Φ hZ).φ.f r = Φ.F.map (X.top r) :=
  X.map_top Φ r

/-- `toClosed` is natural in the functor. -/
theorem toClosed_map {W' : Type*} [Category W'] [Preadditive W'] [HasBinaryBiproducts W']
    {J'' : StrictInvolution W'} (Ψ : InvFunctor J' J'')
    (hZ' : ∀ r, IsZero ((Φ.comp Ψ).F.obj (X.bd.C.X r))) :
    (X.toClosed Φ hZ).map Ψ = X.toClosed (Φ.comp Ψ) hZ' := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  simp only [InvFunctor.mapDual_f, toClosed_φ_f]
  rfl

/-- `toClosed` of a composite functor. -/
theorem toClosed_comp {W' : Type*} [Category W'] [Preadditive W'] [HasBinaryBiproducts W']
    {J'' : StrictInvolution W'} (Ψ : InvFunctor J' J'')
    (hZ' : ∀ r, IsZero ((Φ.comp Ψ).F.obj (X.bd.C.X r))) :
    X.toClosed (Φ.comp Ψ) hZ' = (X.map Φ).toClosed Ψ hZ' := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  erw [toClosed_φ_f, toClosed_φ_f, map_top]
  rfl

/-- **Excision isometry (R3)**, replacing the union of l. 1045–1080: if `i : D ⟶ P` from the
top of a pair into a closed complex becomes a Kar homotopy equivalence after `Φ`, and its cap
defect `i δφ i^* - φ_P` is killed by `Φ`, then `Φ P` is homotopy isometric to the closed complex
`X.toClosed Φ` (on the cubical route: `D_A ⟶ D_W` in `Q/𝒜_B`). -/
theorem isometric_toClosed (P : SymPoincare J (N + 1)) (i : X.D ⟶ P.C)
    (hi : X.pD ≫ i ≫ P.p = i) (hiso : IsKarEquiv (Φ.mapH X.pD) (Φ.mapH P.p) (Φ.mapH i))
    (hcap : ∀ r, Φ.F.map ((dualHom J (N + 1) i).f r ≫ X.top r ≫ i.f r) = Φ.F.map (P.φ.f r)) :
    SymPoincare.Isometric (X.toClosed Φ hZ) (P.map Φ) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := hiso
  refine ⟨⟨Φ.mapH i, g, ?_, hg, H₂, H₁, Homotopy.ofEq ?_⟩⟩
  · change Φ.mapH X.pD ≫ Φ.mapH i ≫ Φ.mapH P.p = Φ.mapH i
    simp only [← Functor.map_comp, hi]
  · ext r
    simp only [SymPoincare.map_C, dualComplex_X, Functor.mapHomologicalComplex_obj_X, comp_f,
        InvFunctor.mapDual_f, ← hcap, dualHom_f, Functor.map_comp, Φ.map_star]
    erw [HomologicalComplex.comp_f, toClosed_φ_f]
    rfl

end SymPair

end ToClosed

section Lift

variable (U : ObjectProperty V)

/-- A complex with objects in `U`, as a complex in the full subcategory. -/
@[simps]
def liftComplex (C : ChainComplex V ℤ) (h : ∀ r, U (C.X r)) :
    ChainComplex U.FullSubcategory ℤ where
  X r := ⟨C.X r, h r⟩
  d r r' := ObjectProperty.homMk (C.d r r')
  shape r r' hr := ObjectProperty.hom_ext _ (C.shape r r' hr)
  d_comp_d' r r' r'' _ _ := ObjectProperty.hom_ext _ (C.d_comp_d r r' r'')

variable {U}

@[simp]
lemma ObjectProperty.units_smul_hom {X Y : U.FullSubcategory} (u : ℤˣ) (f : X ⟶ Y) :
    (u • f).hom = u • f.hom := rfl

omit [Preadditive V] in
lemma ObjectProperty.eqToHom_hom {X Y : U.FullSubcategory} (h : X = Y) :
    (eqToHom h).hom = eqToHom (congrArg ObjectProperty.FullSubcategory.obj h) := by
  subst h; rfl

/-- Lift a family of maps between complexes in `U` to a chain map. -/
@[simps]
def liftHom {K L : ChainComplex U.FullSubcategory ℤ}
    (f : (U.ι.mapHomologicalComplex _).obj K ⟶ (U.ι.mapHomologicalComplex _).obj L) : K ⟶ L where
  f r := ObjectProperty.homMk (f.f r)
  comm' r r' _ := ObjectProperty.hom_ext _ (f.comm r r')

/-- The inclusion of `U` reflects homotopies. -/
def liftHomotopy {K L : ChainComplex U.FullSubcategory ℤ} {f g : K ⟶ L}
    (H : Homotopy ((U.ι.mapHomologicalComplex _).map f) ((U.ι.mapHomologicalComplex _).map g)) :
    Homotopy f g where
  hom i j := ObjectProperty.homMk (H.hom i j)
  zero i j h := ObjectProperty.hom_ext _ (H.zero i j h)
  comm i := ObjectProperty.hom_ext _ (by
    have h := H.comm i
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp)] at h ⊢
    exact h)

variable (J U) in
/-- The restricted involution on `U` is the involution of `A.sub U`. -/
abbrev subInv : StrictInvolution U.FullSubcategory := subInvolution J U

/-- Lift a Poincaré complex with objects in `U` to the full subcategory `U`. -/
def SymPoincare.lift (P : SymPoincare J N) (h : ∀ r, U (P.C.X r)) : SymPoincare (subInv J U) N where
  C := liftComplex U P.C h
  p := liftHom P.p
  p_idem := by ext r; exact congrArg (fun f ↦ f.f r) P.p_idem
  support r hr := ObjectProperty.hom_ext _ (P.support r hr)
  φ := liftHom (L := liftComplex U P.C h) P.φ
  φ_kar := by ext r; exact congrArg (fun f ↦ f.f r) P.φ_kar
  symm := by
    ext r
    have h' := congrArg (fun f ↦ f.f r) P.symm
    simp only [transposeHom_f] at h' ⊢
    simp only [subInvolution_star, ObjectProperty.units_smul_hom,
        ObjectProperty.FullSubcategory.comp_hom, ObjectProperty.homMk_hom,
        CategoryTheory.ObjectProperty.eqToHom_hom]
    exact h'
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    exact ⟨liftHom (K := liftComplex U P.C h) ψ, by ext r; exact congrArg (fun f ↦ f.f r) hψ,
      ⟨liftHomotopy H₁⟩, ⟨liftHomotopy H₂⟩⟩

/-- Including the lift recovers the complex. -/
@[simp]
lemma SymPoincare.map_lift (P : SymPoincare J N) (h : ∀ r, U (P.C.X r)) :
    (P.lift h).map ⟨U.ι, fun _ ↦ rfl⟩ = P := rfl

end Lift

section Quot

variable {A : InvCat} (F : KaroubiFiltration A)

/-- Objects of `U` vanish in `A/U`. -/
lemma KaroubiFiltration.isZero_proj_obj {Y : A} (hY : F.U Y) : IsZero (F.proj.F.obj Y) := by
  rw [IsZero.iff_id_eq_zero, ← F.proj.F.map_id, ← F.proj.F.map_zero]
  exact (F.proj_map_eq_iff _ _).mpr (by simpa using FactorsThrough.of_mem hY (𝟙 Y) (𝟙 Y))

/-- A split mono whose complement lies in `U` becomes an isomorphism in `A/U`. -/
lemma KaroubiFiltration.isIso_proj_map {Y Z : A} (f : Y ⟶ Z) (t : Z ⟶ Y) (h₁ : f ≫ t = 𝟙 Y)
    (h₂ : FactorsThrough F.U (𝟙 Z - t ≫ f)) : IsIso (F.proj.F.map f) :=
  ⟨F.proj.F.map t, by rw [← F.proj.F.map_comp, h₁, F.proj.F.map_id],
    by rw [← F.proj.F.map_comp, ← F.proj.F.map_id]; exact ((F.proj_map_eq_iff _ _).mpr h₂).symm⟩

namespace SymPair

variable (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r))

/-- **`P.toQuot`** (design §3, H2): a Poincaré pair whose boundary lies in `U` represents the
closed `(N+1)`-dimensional complex `(D, p_D, δφ)` in `A/U` (l. 217–237, [CP95, proof of
Thm. 4.1]). -/
abbrev toQuot : SymPoincare F.quot.inv (N + 1) :=
  X.toClosed F.proj fun r ↦ F.isZero_proj_obj (hU r)

/-- **`P.bdLift`** (design §3, H2): the boundary of a pair with boundary in `U`, as a
Poincaré complex in `U`. -/
abbrev bdLift : SymPoincare F.sub.inv N := X.bd.lift hU

@[simp]
lemma map_incl_bdLift : (X.bdLift F hU).map F.incl = X.bd := rfl

/-- **Excision isometry (R3)** in `A/U`: a map `i : D ⟶ P` into a closed complex which is a
Kar equivalence in `A/U` and whose cap defect `i δφ i^* - φ_P` factors through `U` (on the
cubical route: `D_A ⟶ D_W`, with cokernel and defect `B`-supported) identifies `[P]` with the
pair representative `X.toQuot` in `A/U`. -/
theorem isometric_toQuot (P : SymPoincare A.inv (N + 1)) (i : X.D ⟶ P.C)
    (hi : X.pD ≫ i ≫ P.p = i)
    (hiso : IsKarEquiv (F.proj.mapH X.pD) (F.proj.mapH P.p) (F.proj.mapH i))
    (hcap : ∀ r, FactorsThrough F.U ((dualHom A.inv (N + 1) i).f r ≫ X.top r ≫ i.f r - P.φ.f r)) :
    SymPoincare.Isometric (X.toQuot F hU) (P.map F.proj) :=
  X.isometric_toClosed _ _ P i hi hiso fun r ↦ (F.proj_map_eq_iff _ _).mpr (hcap r)

/-- **R3 for based complexes**: with identity idempotents, `i : D ⟶ P` degreewise split by
`t` with complement in `U` (`1 - t i` factors through `U`) and cap defect in `U`. -/
theorem isometric_toQuot_of_split (P : SymPoincare A.inv (N + 1)) (i : X.D ⟶ P.C)
    (hpD : X.pD = 𝟙 _) (hp : P.p = 𝟙 _) (t : ∀ r, P.C.X r ⟶ X.D.X r)
    (ht : ∀ r, i.f r ≫ t r = 𝟙 _) (hc : ∀ r, FactorsThrough F.U (𝟙 _ - t r ≫ i.f r))
    (hcap : ∀ r, FactorsThrough F.U ((dualHom A.inv (N + 1) i).f r ≫ X.top r ≫ i.f r - P.φ.f r)) :
    SymPoincare.Isometric (X.toQuot F hU) (P.map F.proj) := by
  refine X.isometric_toQuot F hU P i (by simp [hpD, hp]) ?_ hcap
  have : ∀ r, IsIso ((F.proj.mapH i).f r) := fun r ↦ F.isIso_proj_map _ (t r) (ht r) (hc r)
  have := Hom.isIso_of_components (F.proj.mapH i)
  rw [hpD, hp, InvFunctor.mapH, CategoryTheory.Functor.map_id, InvFunctor.mapH,
    CategoryTheory.Functor.map_id]
  exact IsKarEquiv.of_isIso _

variable {B : InvCat} {F' : KaroubiFiltration B} (Φ : FiltrationHom F F')

/-- Naturality of the pair representative under maps of filtrations (with H1's
`bdry_natural`, this is how Lemma 4.1 passes through the excision (4.3)). -/
theorem toQuot_map (hU' : ∀ r, F'.U ((X.map Φ.toHom).bd.C.X r)) :
    (X.toQuot F hU).map Φ.quot = (X.map Φ.toHom).toQuot F' hU' :=
  (toClosed_map X F.proj _ Φ.quot fun r ↦ F'.isZero_proj_obj (hU' r)).trans
    (toClosed_comp X Φ.toHom F'.proj fun r ↦ F'.isZero_proj_obj (hU' r))

/-- Naturality of the boundary lift under maps of filtrations. -/
theorem bdLift_map (hU' : ∀ r, F'.U ((X.map Φ.toHom).bd.C.X r)) :
    (X.bdLift F hU).map Φ.sub = (X.map Φ.toHom).bdLift F' hU' := rfl

end SymPair

end Quot

end

end HSFormal.LTheory

end

end _Consolidated_002
