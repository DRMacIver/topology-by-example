/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Core.Part01
public import HSFormal.Core.Part02
public import HSFormal.Core.Part03
public import HSFormal.LTheory.Part01
public import HSFormal.LTheory.Part02
public import HSFormal.LTheory.Part03
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.GroupTheory.PGroup
public import Mathlib.LinearAlgebra.Matrix.Kronecker

/-!
# `HSFormal.Core.Part04`

Consolidated from 7 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.CornerClass
section _Consolidated_001

@[expose] public section

/-!
# The corner class of a homotopy action (manuscript §5, Lemmas 5.1 and 5.2)

Karoubi-model version of the graph corner, over a preadditive category `V` with a strict
involution.  The normalizing scalar is a `CentralUnit` `q` (a central self-adjoint automorphism of
`V`): in the application it is multiplication by the sequence `(|G_i|)_i`; `CentralUnit.ofRat`
is a rational scalar.

* `KarSplitting p E`: a splitting (5.4) `(D, e) →ι (C, p) →r (D, e)`, `ιr ≃ 1 = e`, `rι ≃ E`, of
  a homotopy idempotent `E` of a Kar complex, with `e` a *strict* idempotent.
  `KarSplitting.exists_splitting`: Balmer–Schlichting strictification
  (`strictifiable_of_support`) followed by the truncation of l. 322 (blueprint N6) gives one with
  `(D, e)` in the degrees of `p`.  In the Karoubi model the truncation only changes the idempotent
  in the two boundary degrees (`truncBelow`, `truncAbove`); no boundedness of `C` is needed.
  `bs01` proves the interface hypothesis `BS01`.
* `HomotopyProjector W`: the hypotheses of Lemma 5.1 on a Poincaré complex `W = (𝒞, Π, Φ)`.
  `HomotopySplitting.corner q`: the normalized corner (5.5), `r^* Φ q⁻¹ r`, which is the corner
  `rawCorner` of the rescaled complex `W.scale q⁻¹`.  It is strictly symmetric because
  conjugation commutes with `T`, and Kar because `r = r e`; the strictified idempotent needs no
  compatibility with the duality.  It is Poincaré with inverse `ι q Ψ ι^*` (from `ΦE ≃ E^*Φ`),
  independent of the splitting (`cornerIsometry`), natural (`corner_map`) and invariant under
  strict isometries (`corner_transport`).
* `RowColumn π P q`: the data of Lemma 5.2, (5.6)–(5.7) — a row `u` and column `v` with
  `uv ≃ 1`, `vu ≃ E`, `uE ≃ u`, `uΦu^* ≃ qφ` — and `RowColumn.lemma_5_2`: every normalized corner
  is homotopy isometric to `P` via `w = uι`, `z = rv` (5.8).
* `KarAction G P`: a homotopy action of a fixed finite group (manuscript (5.1)) in the Karoubi
  model; `KarAction.rowColumn` instantiates the above on `graphPoincare G P = (⨁_G C, p ⊗ 1, φ ⊗ 1)`
  with the graph idempotent (5.2) and `q = |G|`, giving `KarAction.cornerClass ≃ P`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive Opposite HomologicalComplex HSFormal.Compression

noncomputable section

local notation "𝐊" => HomotopyCategory.quotient _ (ComplexShape.down ℤ)

/-! ### The corner algebra in an abstract category with duality -/

namespace CornerAlgebra

open GraphCorner

variable {𝒦 : Type*} [Category 𝒦] {𝔻 : 𝒦ᵒᵖ ⥤ 𝒦}
  {C D X : 𝒦} {Φ : 𝔻.obj (op C) ⟶ C} {E : C ⟶ C} {e : D ⟶ D} {ι : D ⟶ C} {r : C ⟶ D}

/-- Lemma 5.1: `b_D φ_D = 1` for a splitting `ιr = e`, `rι = E` with `ι` landing in the image of
`π = ΨΦ`. -/
theorem inv_comp_form {Ψ : C ⟶ 𝔻.obj (op C)} {π : C ⟶ C} (hΨ : Ψ ≫ Φ = π)
    (hΦ : Φ ≫ E = dualMap 𝔻 E ≫ Φ) (hιπ : ι ≫ π = ι) (hrι : r ≫ ι = E) (hιr : ι ≫ r = e)
    (he : e ≫ e = e) :
    (ι ≫ Ψ ≫ dualMap 𝔻 ι) ≫ (dualMap 𝔻 r ≫ Φ ≫ r) = e := by
  calc (ι ≫ Ψ ≫ dualMap 𝔻 ι) ≫ dualMap 𝔻 r ≫ Φ ≫ r
      = ι ≫ Ψ ≫ (dualMap 𝔻 (r ≫ ι) ≫ Φ) ≫ r := by simp
    _ = (ι ≫ (Ψ ≫ Φ)) ≫ (r ≫ ι) ≫ r := by rw [hrι, ← hΦ]; simp
    _ = e := by
      rw [hΨ, hιπ]
      simp only [assoc]
      rw [reassoc_of% hιr, hιr, he]

/-- Lemma 5.1: `φ_D b_D = 1`. -/
theorem form_comp_inv {Ψ : C ⟶ 𝔻.obj (op C)} {π : C ⟶ C} (hΨ : Φ ≫ Ψ = dualMap 𝔻 π)
    (hΦ : Φ ≫ E = dualMap 𝔻 E ≫ Φ) (hιπ : ι ≫ π = ι) (hrι : r ≫ ι = E) (hιr : ι ≫ r = e)
    (he : e ≫ e = e) :
    (dualMap 𝔻 r ≫ Φ ≫ r) ≫ (ι ≫ Ψ ≫ dualMap 𝔻 ι) = dualMap 𝔻 e := by
  calc (dualMap 𝔻 r ≫ Φ ≫ r) ≫ ι ≫ Ψ ≫ dualMap 𝔻 ι
      = dualMap 𝔻 r ≫ (Φ ≫ (r ≫ ι)) ≫ Ψ ≫ dualMap 𝔻 ι := by simp
    _ = dualMap 𝔻 r ≫ dualMap 𝔻 E ≫ (Φ ≫ Ψ) ≫ dualMap 𝔻 ι := by rw [hrι, hΦ]; simp
    _ = dualMap 𝔻 (ι ≫ π ≫ E ≫ r) := by rw [hΨ]; simp
    _ = dualMap 𝔻 e := by
      rw [← assoc, hιπ, ← hrι]
      simp only [assoc]
      rw [reassoc_of% hιr, hιr, he]

/-- Lemma 5.1, independence of the splitting: `r'ι` conjugates the corners. -/
theorem form_conj_splitting {D' : 𝒦} {ι' : D' ⟶ C} {r' : C ⟶ D'} {e' : D' ⟶ D'}
    (hrι : r ≫ ι = E) (hrι' : r' ≫ ι' = E) (hιr' : ι' ≫ r' = e') (hr' : r' ≫ e' = r') :
    dualMap 𝔻 (ι ≫ r') ≫ (dualMap 𝔻 r ≫ Φ ≫ r) ≫ (ι ≫ r') = dualMap 𝔻 r' ≫ Φ ≫ r' := by
  have h : r ≫ ι ≫ r' = r' := by rw [← assoc, hrι, ← hrι', assoc, hιr', hr']
  have h' : dualMap 𝔻 r' ≫ dualMap 𝔻 ι ≫ dualMap 𝔻 r = dualMap 𝔻 r' := by
    rw [← dualMap_comp, ← dualMap_comp, assoc, h]
  simp only [dualMap_comp, assoc, h, reassoc_of% h']

/-- Lemma 5.2, (5.8): `w φ_D w^* = uΦu^* = φ` for `w = uι`. -/
theorem form_conj_row {u : C ⟶ X} {φ : 𝔻.obj (op X) ⟶ X} (hrι : r ≫ ι = E) (hu : E ≫ u = u)
    (hΦu : dualMap 𝔻 u ≫ Φ ≫ u = φ) :
    dualMap 𝔻 (ι ≫ u) ≫ (dualMap 𝔻 r ≫ Φ ≫ r) ≫ (ι ≫ u) = φ := by
  have h : r ≫ ι ≫ u = u := by rw [← assoc, hrι, hu]
  have h' : dualMap 𝔻 u ≫ dualMap 𝔻 ι ≫ dualMap 𝔻 r = dualMap 𝔻 u := by
    rw [← dualMap_comp, ← dualMap_comp, assoc, h]
  simp only [dualMap_comp, assoc, h, reassoc_of% h', hΦu]

end CornerAlgebra

/-! ### Chain-level lemmas -/

variable {V : Type*} [Category V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}

lemma kmap_dualHom {C D : ChainComplex V ℤ} (f : C ⟶ D) :
    𝐊.map (dualHom J N f) = GraphCorner.dualMap (GraphCorner.homotopyDual J N) (𝐊.map f) := rfl

@[reassoc]
lemma dualHom_comp_dualHom {C D E : ChainComplex V ℤ} (f : C ⟶ D) (g : D ⟶ E) :
    dualHom J N g ≫ dualHom J N f = dualHom J N (f ≫ g) :=
  (dualHom_comp J N f g).symm

lemma dualHom_sum {C D : ChainComplex V ℤ} {ι : Type*} (s : Finset ι) (f : ι → (C ⟶ D)) :
    dualHom J N (∑ i ∈ s, f i) = ∑ i ∈ s, dualHom J N (f i) :=
  map_sum (AddMonoidHom.mk' (dualHom J N) (dualHom_add J N)) f s

lemma transposeHom_sum {C D : ChainComplex V ℤ} {ι : Type*} (s : Finset ι)
    (φ : ι → (dualComplex J N C ⟶ D)) :
    transposeHom J N (∑ i ∈ s, φ i) = ∑ i ∈ s, transposeHom J N (φ i) :=
  map_sum (AddMonoidHom.mk' (transposeHom J N) transposeHom_add) φ s

lemma IsStrictSymm.sum {C : ChainComplex V ℤ} {ι : Type*} (s : Finset ι)
    {φ : ι → (dualComplex J N C ⟶ C)} (h : ∀ i ∈ s, IsStrictSymm J N (φ i)) :
    IsStrictSymm J N (∑ i ∈ s, φ i) := by
  rw [IsStrictSymm, transposeHom_sum]
  exact Finset.sum_congr rfl h

lemma SupportedIn.map {C : ChainComplex V ℤ} {p : C ⟶ C} {lo hi : ℤ} (h : SupportedIn p lo hi)
    {V' : Type*} [Category V'] [Preadditive V'] {J' : StrictInvolution V'}
    (Φ : InvFunctor J J') : SupportedIn (Φ.mapH p) lo hi :=
  fun r hr ↦ by simp [h r hr]

/-! ### Central units -/

variable (J) in
/-- A central self-adjoint automorphism `q` of `V`: `q f = f q` for every morphism `f`, and
`q^* = q`.  In the application `q` is multiplication by the sequence `(|G_i|)_i` (l. 396). -/
structure CentralUnit where
  hom : ∀ X : V, X ⟶ X
  inv : ∀ X : V, X ⟶ X
  hom_inv : ∀ X, hom X ≫ inv X = 𝟙 X
  inv_hom : ∀ X, inv X ≫ hom X = 𝟙 X
  comm : ∀ {X Y : V} (f : X ⟶ Y), hom X ≫ f = f ≫ hom Y
  star_hom : ∀ X, J.star (hom X) = hom X

namespace CentralUnit

variable (q : CentralUnit J)

attribute [reassoc (attr := simp)] hom_inv inv_hom

lemma inv_comm {X Y : V} (f : X ⟶ Y) : q.inv X ≫ f = f ≫ q.inv Y :=
  calc q.inv X ≫ f = q.inv X ≫ (f ≫ q.hom Y) ≫ q.inv Y := by simp
    _ = f ≫ q.inv Y := by rw [← q.comm, assoc, q.inv_hom_assoc]

lemma star_inv (X : V) : J.star (q.inv X) = q.inv X :=
  calc J.star (q.inv X) = J.star (q.inv X) ≫ q.hom X ≫ q.inv X := by simp
    _ = q.inv X := by rw [← q.star_hom X, ← assoc, ← J.star_comp, q.hom_inv, J.star_id,
        id_comp]

/-- The inverse central unit. -/
@[simps]
def symm : CentralUnit J where
  hom := q.inv
  inv := q.hom
  hom_inv := q.inv_hom
  inv_hom := q.hom_inv
  comm := q.inv_comm
  star_hom := q.star_inv

/-- Multiplication by a nonzero rational. -/
@[simps]
def ofRat [Linear ℚ V] (c : ℚ) (hc : c ≠ 0) : CentralUnit J where
  hom X := c • 𝟙 X
  inv X := c⁻¹ • 𝟙 X
  hom_inv X := by rw [Linear.smul_comp, id_comp, smul_smul, mul_inv_cancel₀ hc, one_smul]
  inv_hom X := by rw [Linear.smul_comp, id_comp, smul_smul, inv_mul_cancel₀ hc, one_smul]
  comm f := by simp
  star_hom X := by rw [star_rat_smul, J.star_id]

/-- `q` on a chain complex. -/
@[simps]
def chain (C : ChainComplex V ℤ) : C ⟶ C where
  f r := q.hom (C.X r)
  comm' _ _ _ := q.comm _

@[reassoc]
lemma chain_comp {C D : ChainComplex V ℤ} (f : C ⟶ D) : q.chain C ≫ f = f ≫ q.chain D := by
  ext; simp [q.comm]

@[reassoc (attr := simp)]
lemma chain_symm_chain (C : ChainComplex V ℤ) : q.chain C ≫ q.symm.chain C = 𝟙 C := by
  ext; simp

@[reassoc (attr := simp)]
lemma symm_chain_chain (C : ChainComplex V ℤ) : q.symm.chain C ≫ q.chain C = 𝟙 C := by
  ext; simp

@[simp]
lemma dualHom_chain (C : ChainComplex V ℤ) : dualHom J N (q.chain C) = q.chain _ := by
  ext; simp [q.star_hom]

lemma ofRat_chain [Linear ℚ V] (c : ℚ) (hc : c ≠ 0) (C : ChainComplex V ℤ) :
    (ofRat (J := J) c hc).chain C = c • 𝟙 C := by
  ext; simp

end CentralUnit

/-- The rescaled Poincaré complex `(C, p, φ q)`. -/
@[simps, reducible]
def SymPoincare.scale (W : SymPoincare J N) (q : CentralUnit J) : SymPoincare J N where
  C := W.C
  p := W.p
  p_idem := W.p_idem
  support := W.support
  φ := W.φ ≫ q.chain W.C
  φ_kar := by rw [assoc, q.chain_comp]; simp
  symm := by
    have h := transposeHom_comp (𝟙 W.C) W.φ (q.chain W.C)
    rw [dualHom_id, id_comp, comp_id] at h
    rw [IsStrictSymm, h, W.transposeHom_φ, q.dualHom_chain, q.chain_comp]
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := W.poincare
    refine ⟨q.symm.chain W.C ≫ ψ, ?_, ⟨homotopyCongr ((H₁.compLeft (q.symm.chain W.C)).compRight
      (q.chain W.C)) (by simp) (by rw [q.symm.chain_comp]; simp)⟩,
      ⟨homotopyCongr H₂ (by simp) rfl⟩⟩
    rw [assoc, ← q.symm.chain_comp_assoc, hψ]

/-! ### Splittings of homotopy idempotents in the Karoubi model -/

/-- Manuscript (5.4): a splitting `(D, e) →ι (C, p) →r (D, e)` in `K(Kar V)` of a homotopy
idempotent `E` of the Kar complex `(C, p)`, by a Kar complex with a strict idempotent `e`:
`ιr ≃ 1_{(D, e)} = e` and `rι ≃ E`. -/
structure KarSplitting {C : ChainComplex V ℤ} (p E : C ⟶ C) where
  D : ChainComplex V ℤ
  e : D ⟶ D
  e_idem : e ≫ e = e
  ι : D ⟶ C
  r : C ⟶ D
  e_ι : e ≫ ι = ι
  ι_p : ι ≫ p = ι
  p_r : p ≫ r = r
  r_e : r ≫ e = r
  /-- `ιr ≃ 1`. -/
  ιr : Homotopy (ι ≫ r) e
  /-- `rι ≃ E`. -/
  rι : Homotopy (r ≫ ι) E

namespace KarSplitting

attribute [reassoc (attr := simp)] e_idem e_ι ι_p p_r r_e

variable {C : ChainComplex V ℤ} {p E : C ⟶ C} (S : KarSplitting p E)

lemma kmap_rι : 𝐊.map S.r ≫ 𝐊.map S.ι = 𝐊.map E := by
  rw [← Functor.map_comp]; exact HomotopyCategory.eq_of_homotopy _ _ S.rι

lemma kmap_ιr : 𝐊.map S.ι ≫ 𝐊.map S.r = 𝐊.map S.e := by
  rw [← Functor.map_comp]; exact HomotopyCategory.eq_of_homotopy _ _ S.ιr

lemma kmap_e_idem : 𝐊.map S.e ≫ 𝐊.map S.e = 𝐊.map S.e := by
  rw [← Functor.map_comp, S.e_idem]

/-- Restriction to a smaller idempotent `e' ≤ e` homotopic to `e`. -/
@[simps]
def restrict (e' : S.D ⟶ S.D) (h₁ : e' ≫ e' = e') (h₃ : e' ≫ S.e = e')
    (T : Homotopy S.e e') : KarSplitting p E where
  D := S.D
  e := e'
  e_idem := h₁
  ι := e' ≫ S.ι
  r := S.r ≫ e'
  e_ι := by rw [reassoc_of% h₁]
  ι_p := by simp
  p_r := by simp
  r_e := by rw [assoc, h₁]
  ιr := homotopyCongr ((S.ιr.compRight e').compLeft e') (by simp) (by rw [reassoc_of% h₃, h₁])
  rι := (homotopyCongr ((T.symm.compRight S.ι).compLeft S.r) (by simp [reassoc_of% h₁])
    (by simp)).trans S.rι

/-- The image under a duality-preserving functor. -/
@[simps]
def map {V' : Type*} [Category V'] [Preadditive V'] {J' : StrictInvolution V'}
    (Φ : InvFunctor J J') : KarSplitting (Φ.mapH p) (Φ.mapH E) where
  D := Φ.mapC S.D
  e := Φ.mapH S.e
  e_idem := by rw [← Functor.map_comp, S.e_idem]
  ι := Φ.mapH S.ι
  r := Φ.mapH S.r
  e_ι := by rw [← Functor.map_comp, S.e_ι]
  ι_p := by rw [← Functor.map_comp, S.ι_p]
  p_r := by rw [← Functor.map_comp, S.p_r]
  r_e := by rw [← Functor.map_comp, S.r_e]
  ιr := homotopyCongr (Φ.F.mapHomotopy S.ιr) (Functor.map_comp _ _ _) rfl
  rι := homotopyCongr (Φ.F.mapHomotopy S.rι) (Functor.map_comp _ _ _) rfl

/-- Transport along an isomorphism `θ : (C, p) ≅ (C', p')` conjugating `E` to `E'`. -/
@[simps]
def transport {C' : ChainComplex V ℤ} {p' E' : C' ⟶ C'} (θ : C ≅ C')
    (hp : θ.hom ≫ p' = p ≫ θ.hom) (hE : E' = θ.inv ≫ E ≫ θ.hom) : KarSplitting p' E' where
  D := S.D
  e := S.e
  e_idem := S.e_idem
  ι := S.ι ≫ θ.hom
  r := θ.inv ≫ S.r
  e_ι := by simp
  ι_p := by rw [assoc, hp, S.ι_p_assoc]
  p_r := by
    have : p' ≫ θ.inv = θ.inv ≫ p := by
      rw [← cancel_epi θ.hom, θ.hom_inv_id_assoc, reassoc_of% hp, θ.hom_inv_id, comp_id]
    rw [reassoc_of% this, S.p_r]
  r_e := by simp
  ιr := homotopyCongr S.ιr (by simp) rfl
  rι := homotopyCongr ((S.rι.compLeft θ.inv).compRight θ.hom) (by simp) (by rw [hE, assoc])

end KarSplitting

/-! ### Truncation (manuscript l. 322, blueprint N6) -/

section Truncation

open HomotopyIdempotent

variable {D : ChainComplex V ℤ} {e g : D ⟶ D} (H : Homotopy e g) (s : ℤ → Prop) [DecidablePred s]

/-- The homotopy `H` in the degrees `i` with `s i`. -/
def truncHom (i j : ℤ) : D.X i ⟶ D.X j := if s i then H.hom i j else 0

/-- `e - (dK + Kd)` for `K` the part of `H` in the degrees `s`. -/
def truncIdem : D ⟶ D := e - Homotopy.nullHomotopicMap (truncHom H s)

/-- `e ≃ truncIdem H s`. -/
def truncHomotopy : Homotopy e (truncIdem H s) :=
  Homotopy.equivSubZero.symm (homotopyCongr (Homotopy.nullHomotopy (truncHom H s)
    fun i j hij ↦ by rw [truncHom, H.zero i j hij, ite_self]) (sub_sub_cancel _ _).symm rfl)

lemma truncNull_f_succ (m : ℤ) :
    (Homotopy.nullHomotopicMap (truncHom H s)).f (m + 1) =
      (if s m then D.d (m + 1) m ≫ H.hom m (m + 1) else 0) +
        (if s (m + 1) then H.hom (m + 1) (m + 1 + 1) ≫ D.d (m + 1 + 1) (m + 1) else 0) := by
  rw [nullHomotopicMap_f_succ]
  simp only [truncHom]
  split_ifs <;> simp

variable {H s}

lemma truncNull_f_succ_of_both {m : ℤ} (h₁ : s m) (h₂ : s (m + 1)) (hg : g.f (m + 1) = 0) :
    (Homotopy.nullHomotopicMap (truncHom H s)).f (m + 1) = e.f (m + 1) := by
  rw [truncNull_f_succ, ite_eq_left h₁, ite_eq_left h₂, comm_succ H m, hg, add_zero]

lemma truncNull_f_succ_of_neither {m : ℤ} (h₁ : ¬s m) (h₂ : ¬s (m + 1)) :
    (Homotopy.nullHomotopicMap (truncHom H s)).f (m + 1) = 0 := by
  rw [truncNull_f_succ, ite_eq_right h₁, ite_eq_right h₂, add_zero]

variable (he : e ≫ e = e) (hl : ∀ i j, e.f i ≫ H.hom i j = H.hom i j)
  (hr : ∀ i j, H.hom i j ≫ e.f j = H.hom i j)
include he

lemma truncIdem_comp (hr : ∀ i j, H.hom i j ≫ e.f j = H.hom i j) :
    truncIdem H s ≫ e = truncIdem H s := by
  rw [truncIdem, sub_comp, he, Homotopy.nullHomotopicMap_comp]
  congr 3
  funext i j
  simp only [truncHom]
  split_ifs <;> simp [hr]

include hl hr

/-- Truncation below `lo` is idempotent if `g` vanishes below `lo`. -/
lemma truncIdem_lower_idem {lo : ℤ} (hg : ∀ k < lo, g.f k = 0) :
    truncIdem H (· < lo) ≫ truncIdem H (· < lo) = truncIdem H (· < lo) := by
  have he' : ∀ k, e.f k ≫ e.f k = e.f k := fun k ↦ by rw [← comp_f, he]
  ext k
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by ring⟩
  simp only [truncIdem, comp_f, sub_f_apply]
  rcases lt_trichotomy (m + 1) lo with h | rfl | h
  · rw [truncNull_f_succ_of_both (by omega) h (hg _ h)]
    simp
  · obtain ⟨n, rfl⟩ : ∃ n, m = n + 1 := ⟨m - 1, by ring⟩
    rw [truncNull_f_succ, ite_eq_left (by omega), ite_eq_right (lt_irrefl _), add_zero]
    have h₁ := comm_succ H n
    rw [hg _ (by omega), add_zero] at h₁
    have h₂ : H.hom (n + 1) (n + 1 + 1) ≫ D.d (n + 1 + 1) (n + 1) =
        e.f (n + 1) - D.d (n + 1) n ≫ H.hom n (n + 1) := by rw [h₁]; abel
    have hc : e.f (n + 1 + 1) ≫ D.d (n + 1 + 1) (n + 1) = D.d (n + 1 + 1) (n + 1) ≫ e.f (n + 1) :=
      e.comm _ _
    simp only [sub_comp, comp_sub, assoc, he', reassoc_of% hc, hl, hr, reassoc_of% h₂,
      d_comp_d_assoc, zero_comp, sub_zero]
    abel
  · rw [truncNull_f_succ_of_neither (by omega) (by omega)]
    simp [he']

/-- Truncation above `hi` is idempotent if `g` vanishes above `hi`. -/
lemma truncIdem_upper_idem {hi : ℤ} (hg : ∀ k, hi < k → g.f k = 0) :
    truncIdem H (hi ≤ ·) ≫ truncIdem H (hi ≤ ·) = truncIdem H (hi ≤ ·) := by
  have he' : ∀ k, e.f k ≫ e.f k = e.f k := fun k ↦ by rw [← comp_f, he]
  ext k
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by ring⟩
  simp only [truncIdem, comp_f, sub_f_apply]
  rcases lt_trichotomy hi (m + 1) with h | rfl | h
  · rw [truncNull_f_succ_of_both (by omega) (by omega) (hg _ h)]
    simp
  · rw [truncNull_f_succ, ite_eq_right (by omega), ite_eq_left le_rfl, zero_add]
    have h₁ := comm_succ H (m + 1)
    rw [hg _ (by omega), add_zero] at h₁
    have h₂ : D.d (m + 1 + 1) (m + 1) ≫ H.hom (m + 1) (m + 1 + 1) =
        e.f (m + 1 + 1) - H.hom (m + 1 + 1) (m + 1 + 1 + 1) ≫ D.d (m + 1 + 1 + 1) (m + 1 + 1) := by
      rw [h₁]; abel
    have hc : D.d (m + 1 + 1) (m + 1) ≫ e.f (m + 1) = e.f (m + 1 + 1) ≫ D.d (m + 1 + 1) (m + 1) :=
      (e.comm _ _).symm
    simp only [sub_comp, comp_sub, assoc, he', hc, reassoc_of% hl, reassoc_of% hr,
      reassoc_of% h₂, d_comp_d, comp_zero, sub_zero]
    abel
  · rw [truncNull_f_succ_of_neither (by omega) (by omega)]
    simp [he']

omit hl hr he in
lemma truncIdem_lower_f_eq_zero {lo : ℤ} (hg : ∀ k < lo, g.f k = 0) {k : ℤ} (hk : k < lo) :
    (truncIdem H (· < lo)).f k = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by ring⟩
  rw [truncIdem, sub_f_apply, truncNull_f_succ_of_both (by omega) hk (hg _ hk), sub_self]

omit hl hr he in
lemma truncIdem_upper_f_eq_zero {hi : ℤ} (hg : ∀ k, hi < k → g.f k = 0) {k : ℤ} (hk : hi < k) :
    (truncIdem H (hi ≤ ·)).f k = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, k = m + 1 := ⟨k - 1, by ring⟩
  rw [truncIdem, sub_f_apply, truncNull_f_succ_of_both (by omega) (by omega) (hg _ hk), sub_self]

end Truncation

namespace KarSplitting

variable {C : ChainComplex V ℤ} {p E : C ⟶ C} (S : KarSplitting p E)

/-- The homotopy `e ≃ ιr`, compressed by `e`. -/
def karHtpy : Homotopy S.e (S.ι ≫ S.r) :=
  karHomotopy S.ιr.symm (p := S.e) (q := S.e) (by simp) (by simp)

lemma karHtpy_left (i j : ℤ) : S.e.f i ≫ S.karHtpy.hom i j = S.karHtpy.hom i j := by
  simp [karHtpy]

lemma karHtpy_right (i j : ℤ) : S.karHtpy.hom i j ≫ S.e.f j = S.karHtpy.hom i j := by
  simp [karHtpy]

lemma ιr_f_eq_zero {k : ℤ} (hk : p.f k = 0) : (S.ι ≫ S.r).f k = 0 := by
  rw [comp_f, ← S.ι_p, comp_f, hk, comp_zero, zero_comp]

/-- Removal of the degrees below `lo` (manuscript l. 322). -/
def truncBelow (lo : ℤ) (hp : ∀ k < lo, p.f k = 0) : KarSplitting p E :=
  S.restrict (truncIdem S.karHtpy (· < lo))
    (truncIdem_lower_idem S.e_idem S.karHtpy_left S.karHtpy_right
      fun k hk ↦ S.ιr_f_eq_zero (hp k hk))
    (truncIdem_comp S.e_idem S.karHtpy_right)
    (truncHomotopy _ _)

/-- Removal of the degrees above `hi` (manuscript l. 322). -/
def truncAbove (hi : ℤ) (hp : ∀ k, hi < k → p.f k = 0) : KarSplitting p E :=
  S.restrict (truncIdem S.karHtpy (hi ≤ ·))
    (truncIdem_upper_idem S.e_idem S.karHtpy_left S.karHtpy_right
      fun k hk ↦ S.ιr_f_eq_zero (hp k hk))
    (truncIdem_comp S.e_idem S.karHtpy_right)
    (truncHomotopy _ _)

lemma truncBelow_e_f_eq_zero {lo : ℤ} (hp : ∀ k < lo, p.f k = 0) {k : ℤ} (hk : k < lo) :
    (S.truncBelow lo hp).e.f k = 0 :=
  truncIdem_lower_f_eq_zero (fun k hk ↦ S.ιr_f_eq_zero (hp k hk)) hk

lemma truncAbove_e_f_eq_zero {hi : ℤ} (hp : ∀ k, hi < k → p.f k = 0) {k : ℤ} (hk : hi < k) :
    (S.truncAbove hi hp).e.f k = 0 :=
  truncIdem_upper_f_eq_zero (fun k hk ↦ S.ιr_f_eq_zero (hp k hk)) hk

lemma truncAbove_e_f_eq_zero_of {hi : ℤ} (hp : ∀ k, hi < k → p.f k = 0) {k : ℤ}
    (hk : S.e.f k = 0) : (S.truncAbove hi hp).e.f k = 0 := by
  change (truncIdem S.karHtpy (hi ≤ ·)).f k = 0
  rw [← truncIdem_comp S.e_idem S.karHtpy_right, comp_f, hk, comp_zero]

/-- Truncation to the degrees `[lo, hi]` of `p`. -/
def truncate {lo hi : ℤ} (hp : SupportedIn p lo hi) : KarSplitting p E :=
  (S.truncBelow lo fun k hk ↦ hp k (.inl hk)).truncAbove hi fun k hk ↦ hp k (.inr hk)

lemma supportedIn_truncate {lo hi : ℤ} (hp : SupportedIn p lo hi) :
    SupportedIn (S.truncate hp).e lo hi := by
  intro k hk
  rcases hk with hk | hk
  · exact truncAbove_e_f_eq_zero_of _ _ (truncBelow_e_f_eq_zero _ _ hk)
  · exact truncAbove_e_f_eq_zero _ _ hk

/-- Manuscript Lemma 5.1, (5.4) with the truncation of l. 322: a homotopy idempotent `E` of a Kar
complex `(C, p)` concentrated in `[lo, hi]` splits through a Kar complex `(D, e)` with `e` a
strict idempotent concentrated in `[lo, hi]`.  The idempotent is made strict by the
Balmer–Schlichting dilation (`HomotopyIdempotent.strictifiable_of_support`). -/
theorem exists_splitting [HasBinaryBiproducts V] (hp : p ≫ p = p) (hE : p ≫ E ≫ p = E)
    (idem : Homotopy (E ≫ E) E) {lo hi : ℤ} (hsupp : SupportedIn p lo hi) :
    ∃ S : KarSplitting p E, SupportedIn S.e lo hi := by
  have hpE : p ≫ E = E := by rw [← hE, reassoc_of% hp]
  have hEp : E ≫ p = E := by rw [← hE]; simp [hp]
  let H := karHomotopy idem (p := p) (q := p) (by simp [reassoc_of% hpE, hEp]) hE
  have hH : ∀ i j, (i < lo ∨ lo + ((hi - lo + 1).toNat : ℕ) ≤ i) → H.hom i j = 0 := by
    intro i j hij
    have h := Int.self_le_toNat (hi - lo + 1)
    have : p.f i = 0 := hsupp i (by omega)
    simp [H, this]
  obtain ⟨X', ε, hε, -, φ, hφ⟩ := HomotopyIdempotent.strictifiable_of_support _ C E H lo hH
  obtain ⟨f, hf⟩ := (HomotopyCategory.quotient V (ComplexShape.down ℤ)).map_surjective φ.hom
  obtain ⟨g, hg⟩ := (HomotopyCategory.quotient V (ComplexShape.down ℤ)).map_surjective φ.inv
  have hεε : 𝐊.map ε ≫ 𝐊.map ε = 𝐊.map ε := by rw [← Functor.map_comp, hε]
  have hεf : 𝐊.map ε ≫ 𝐊.map f = 𝐊.map f ≫ 𝐊.map E := by rw [hf, hφ]
  have hgε : 𝐊.map g ≫ 𝐊.map ε = 𝐊.map E ≫ 𝐊.map g := by
    rw [hg, ← cancel_epi φ.hom, φ.hom_inv_id_assoc, ← reassoc_of% hφ, φ.hom_inv_id, comp_id]
  have hfg : 𝐊.map f ≫ 𝐊.map g = 𝟙 _ := by rw [hf, hg, φ.hom_inv_id]
  have hgf : 𝐊.map g ≫ 𝐊.map f = 𝟙 _ := by rw [hf, hg, φ.inv_hom_id]
  have hEp' : 𝐊.map E ≫ 𝐊.map p = 𝐊.map E := by rw [← Functor.map_comp, hEp]
  have hpE' : 𝐊.map p ≫ 𝐊.map E = 𝐊.map E := by rw [← Functor.map_comp, hpE]
  have hι : 𝐊.map (ε ≫ f ≫ p) = 𝐊.map ε ≫ 𝐊.map f := by
    rw [Functor.map_comp, Functor.map_comp, reassoc_of% hεf, hEp', hεf]
  have hr : 𝐊.map (p ≫ g ≫ ε) = 𝐊.map g ≫ 𝐊.map ε := by
    rw [Functor.map_comp, Functor.map_comp, hgε, reassoc_of% hpE']
  let S₀ : KarSplitting p E :=
    { D := X'
      e := ε
      e_idem := hε
      ι := ε ≫ f ≫ p
      r := p ≫ g ≫ ε
      e_ι := by rw [reassoc_of% hε]
      ι_p := by simp [hp]
      p_r := by rw [reassoc_of% hp]
      r_e := by simp [hε]
      ιr := HomotopyCategory.homotopyOfEq _ _ (by
        rw [Functor.map_comp, hι, hr, assoc, reassoc_of% hfg, hεε])
      rι := HomotopyCategory.homotopyOfEq _ _ (by
        rw [Functor.map_comp, hι, hr, assoc, reassoc_of% hεε, hεf, reassoc_of% hgf]) }
  exact ⟨S₀.truncate hsupp, S₀.supportedIn_truncate hsupp⟩

end KarSplitting

/-- The interface hypothesis `BS01` ([BS01, Theorem 2.8] for the split exact structure on
`Kar A`) holds. -/
theorem bs01 : BS01 := by
  intro A C lo hi hC e he
  obtain ⟨S, hS⟩ := KarSplitting.exists_splitting (p := 𝟙 C) (by simp) (by simp) he
    (lo := lo) (hi := hi) fun r hr ↦ (hC r hr).eq_of_src _ _
  exact ⟨S.D, S.e, lo, hi, S.ι, S.r, S.e_idem, hS, S.e_ι, S.r_e, ⟨S.rι⟩, ⟨S.ιr⟩⟩

/-! ### Lemma 5.1: the normalized corner -/

variable (J N) in
/-- The hypotheses of manuscript Lemma 5.1 in the Karoubi model: a Kar-endomorphism `E` of the
Poincaré complex `W = (𝒞, Π, Φ)` with specified homotopies `E² ≃ E` and `EΦ ≃ ΦE^*`
(diagrammatically `Φ ≫ E ≃ E^* ≫ Φ`). -/
structure HomotopyProjector (W : SymPoincare J N) where
  /-- The homotopy idempotent `E`. -/
  E : W.C ⟶ W.C
  E_kar : W.p ≫ E ≫ W.p = E
  /-- `E² ≃ E`. -/
  idem : Homotopy (E ≫ E) E
  /-- `EΦ ≃ ΦE^*`. -/
  adj : Homotopy (W.φ ≫ E) (dualHom J N E ≫ W.φ)

namespace HomotopyProjector

variable {W : SymPoincare J N} (π : HomotopyProjector J N W)

/-- The same projector on the rescaled complex `W.scale q`. -/
@[simps]
def scale (q : CentralUnit J) : HomotopyProjector J N (W.scale q) where
  E := π.E
  E_kar := π.E_kar
  idem := π.idem
  adj := homotopyCongr (π.adj.compRight (q.chain W.C)) (by simp [q.chain_comp]) (by simp)

/-- The image of a homotopy projector under a duality-preserving functor. -/
@[simps]
def map {V' : Type*} [Category V'] [Preadditive V'] {J' : StrictInvolution V'}
    (Φ : InvFunctor J J') : HomotopyProjector J' N (W.map Φ) where
  E := Φ.mapH π.E
  E_kar := by simp only [← Functor.map_comp, π.E_kar]
  idem := homotopyCongr (Φ.F.mapHomotopy π.idem) (Functor.map_comp _ _ _) rfl
  adj := homotopyCongr ((Φ.F.mapHomotopy π.adj).compLeft (Φ.mapDualIso N W.C).inv)
    (by rw [SymPoincare.map_φ, Φ.mapDual_eq, Functor.map_comp]; simp)
    (by rw [SymPoincare.map_φ, Φ.mapDual_eq, Φ.dualHom_mapH, Functor.map_comp]; simp)

/-- Manuscript Lemma 5.1, (5.4): a splitting with `(D, e)` in degrees `[0, N]`. -/
theorem exists_splitting [HasBinaryBiproducts V] :
    ∃ S : KarSplitting W.p π.E, SupportedIn S.e 0 N :=
  KarSplitting.exists_splitting W.p_idem π.E_kar π.idem W.support

end HomotopyProjector

/-- A splitting (5.4) of a homotopy projector. -/
abbrev HomotopySplitting {W : SymPoincare J N} (π : HomotopyProjector J N W) :=
  KarSplitting W.p π.E

namespace HomotopySplitting

variable {W : SymPoincare J N} {π : HomotopyProjector J N W} (S : HomotopySplitting π)

/-- The corner `r^* Φ r` of `W` (Lemma 5.1 for the form `Φ`). -/
@[simps, reducible]
def rawCorner (hS : SupportedIn S.e 0 N) : SymPoincare J N where
  C := S.D
  p := S.e
  p_idem := S.e_idem
  support := hS
  φ := dualHom J N S.r ≫ W.φ ≫ S.r
  φ_kar := by simp only [assoc, S.r_e, dualHom_comp_dualHom_assoc]
  symm := W.symm.conj S.r
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := W.poincare
    have hΦ := HomotopyCategory.eq_of_homotopy _ _ π.adj
    have h₁ := HomotopyCategory.eq_of_homotopy _ _ H₁
    have h₂ := HomotopyCategory.eq_of_homotopy _ _ H₂
    simp only [Functor.map_comp, kmap_dualHom] at hΦ h₁ h₂
    have hιp : 𝐊.map S.ι ≫ 𝐊.map W.p = 𝐊.map S.ι := by rw [← Functor.map_comp, S.ι_p]
    refine ⟨S.ι ≫ ψ ≫ dualHom J N S.ι, ?_, ⟨HomotopyCategory.homotopyOfEq _ _ ?_⟩,
      ⟨HomotopyCategory.homotopyOfEq _ _ ?_⟩⟩
    · simp only [assoc, S.e_ι_assoc, dualHom_comp_dualHom, S.e_ι]
    · simp only [Functor.map_comp, kmap_dualHom]
      exact CornerAlgebra.inv_comp_form (𝔻 := GraphCorner.homotopyDual J N) h₁ hΦ hιp
        S.kmap_rι S.kmap_ιr S.kmap_e_idem
    · simp only [Functor.map_comp, kmap_dualHom]
      exact CornerAlgebra.form_comp_inv (𝔻 := GraphCorner.homotopyDual J N) h₂ hΦ hιp
        S.kmap_rι S.kmap_ιr S.kmap_e_idem

/-- Manuscript (5.5): the normalized corner `(D, e, r^* Φ q⁻¹ r)`, the corner of `W.scale q⁻¹`;
its Poincaré inverse is `ι q Ψ ι^*`. -/
abbrev corner (q : CentralUnit J) (hS : SupportedIn S.e 0 N) : SymPoincare J N :=
  rawCorner (π := π.scale q.symm) S hS

lemma corner_φ (q : CentralUnit J) (hS : SupportedIn S.e 0 N) :
    (S.corner q hS).φ = dualHom J N S.r ≫ (W.φ ≫ q.symm.chain W.C) ≫ S.r := rfl

/-- Lemma 5.1, independence of the splitting: `r'ι` is a homotopy isometry between corners. -/
@[simps]
def rawCornerIsometry (S' : HomotopySplitting π) (hS : SupportedIn S.e 0 N)
    (hS' : SupportedIn S'.e 0 N) :
    SymPoincare.HomotopyIsometry (S.rawCorner hS) (S'.rawCorner hS') where
  f := S.ι ≫ S'.r
  g := S'.ι ≫ S.r
  f_kar := by simp
  g_kar := by simp
  fg := HomotopyCategory.homotopyOfEq _ _ (by
    simp only [Functor.map_comp, assoc]
    erw [reassoc_of% S'.kmap_rι, ← reassoc_of% S.kmap_rι, reassoc_of% S.kmap_ιr, S.kmap_ιr,
      S.kmap_e_idem])
  gf := HomotopyCategory.homotopyOfEq _ _ (by
    simp only [Functor.map_comp, assoc]
    erw [reassoc_of% S.kmap_rι, ← reassoc_of% S'.kmap_rι, reassoc_of% S'.kmap_ιr, S'.kmap_ιr,
      S'.kmap_e_idem])
  conj := HomotopyCategory.homotopyOfEq _ _ (by
    simp only [Functor.map_comp, kmap_dualHom]
    exact CornerAlgebra.form_conj_splitting (𝔻 := GraphCorner.homotopyDual J N) S.kmap_rι
      S'.kmap_rι S'.kmap_ιr (by rw [← Functor.map_comp, S'.r_e]))

/-- Lemma 5.1, independence of the splitting, for normalized corners. -/
def cornerIsometry (S' : HomotopySplitting π) (q : CentralUnit J) (hS : SupportedIn S.e 0 N)
    (hS' : SupportedIn S'.e 0 N) :
    SymPoincare.HomotopyIsometry (S.corner q hS) (S'.corner q hS') :=
  rawCornerIsometry (π := π.scale q.symm) S S' hS hS'

/-- Naturality of the corner: `F(D, φ_D) = (FD, φ_{FD})` when `F` carries `q` to `q'`. -/
theorem corner_map {V' : Type*} [Category V'] [Preadditive V'] {J' : StrictInvolution V'}
    (Φ : InvFunctor J J') (q : CentralUnit J) (q' : CentralUnit J')
    (hq : ∀ X, Φ.F.map (q.inv X) = q'.inv (Φ.F.obj X)) (hS : SupportedIn S.e 0 N) :
    (S.corner q hS).map Φ =
      HomotopySplitting.corner (π := π.map Φ) (S.map Φ) q' (hS.map Φ) := by
  simp only [SymPoincare.map, KarSplitting.map]
  congr 1
  ext r
  simp [Φ.map_star, hq]

/-- The normalized corner is unchanged under transport along a strict isometry of the ambient
Poincaré complexes. -/
theorem corner_transport {W' : SymPoincare J N} {π' : HomotopyProjector J N W'} (θ : W.C ≅ W'.C)
    (hp : θ.hom ≫ W'.p = W.p ≫ θ.hom) (hE : π'.E = θ.inv ≫ π.E ≫ θ.hom)
    (hφ : dualHom J N θ.hom ≫ W.φ ≫ θ.hom = W'.φ) (q : CentralUnit J)
    (hS : SupportedIn S.e 0 N) :
    HomotopySplitting.corner (π := π') (S.transport θ hp hE) q hS = S.corner q hS := by
  simp only [KarSplitting.transport, SymPoincare.mk.injEq, heq_eq_eq, true_and,
    ← hφ]
  erw [dualHom_comp]
  simp only [assoc]
  rw [q.symm.chain_comp_assoc θ.inv, θ.hom_inv_id_assoc, dualHom_comp_dualHom_assoc θ.hom θ.inv,
    θ.hom_inv_id, dualHom_id, id_comp]

end HomotopySplitting

/-! ### Lemma 5.2: comparison with the sheet -/

variable (J N) in
/-- The data of manuscript Lemma 5.2, (5.6)–(5.7), for a homotopy projector `π` on `W = (𝒞, Π, Φ)`
and a Poincaré complex `P = (C, p, φ)` (after forgetting the action): Kar-morphisms
`u : 𝒞 ⟶ C` (the row) and `v : C ⟶ 𝒞` (the column) with `uv ≃ 1`, `vu ≃ E`, `uE ≃ u` and
`uΦu^* ≃ qφ`, in the paper's order of composition. -/
structure RowColumn {W : SymPoincare J N} (π : HomotopyProjector J N W) (P : SymPoincare J N)
    (q : CentralUnit J) where
  u : W.C ⟶ P.C
  v : P.C ⟶ W.C
  u_kar : W.p ≫ u ≫ P.p = u
  v_kar : P.p ≫ v ≫ W.p = v
  /-- `uv ≃ 1`. -/
  uv : Homotopy (v ≫ u) P.p
  /-- `vu ≃ E`. -/
  vu : Homotopy (u ≫ v) π.E
  /-- `uE ≃ u`. -/
  uE : Homotopy (π.E ≫ u) u
  /-- (5.7): `uΦu^* ≃ qφ`. -/
  conj : Homotopy (dualHom J N u ≫ W.φ ≫ u) (P.φ ≫ q.chain P.C)

namespace RowColumn

variable {W P : SymPoincare J N} {π : HomotopyProjector J N W} {q : CentralUnit J}
  (R : RowColumn J N π P q)

@[reassoc (attr := simp)]
lemma u_comp_p : R.u ≫ P.p = R.u := by rw [← R.u_kar]; simp

@[reassoc (attr := simp)]
lemma p_comp_v : P.p ≫ R.v = R.v := by rw [← R.v_kar]; simp

/-- Manuscript Lemma 5.2 and (5.8): every normalized corner `(D, r^*Φq⁻¹r)` of `π` is homotopy
isometric to `P` via `w = uι`, with inverse `z = rv`: `wz ≃ uEv ≃ 1`, `zw ≃ rEι ≃ 1` and
`wφ_Dw^* ≃ q⁻¹uΦu^* ≃ φ`. -/
@[simps]
def lemma_5_2 (S : HomotopySplitting π) (hS : SupportedIn S.e 0 N) :
    SymPoincare.HomotopyIsometry (S.corner q hS) P where
  f := S.ι ≫ R.u
  g := R.v ≫ S.r
  f_kar := by simp
  g_kar := by simp
  fg := HomotopyCategory.homotopyOfEq _ _ (by
    have h := HomotopyCategory.eq_of_homotopy _ _ R.vu
    rw [Functor.map_comp] at h
    simp only [Functor.map_comp, assoc]
    erw [reassoc_of% h, ← reassoc_of% S.kmap_rι, reassoc_of% S.kmap_ιr, S.kmap_ιr, S.kmap_e_idem])
  gf := HomotopyCategory.homotopyOfEq _ _ (by
    have h₁ := HomotopyCategory.eq_of_homotopy _ _ R.uE
    have h₂ := HomotopyCategory.eq_of_homotopy _ _ R.uv
    rw [Functor.map_comp] at h₁ h₂
    simp only [Functor.map_comp, assoc]
    erw [reassoc_of% S.kmap_rι, h₁, h₂])
  conj := HomotopyCategory.homotopyOfEq _ _ (by
    have h₁ := HomotopyCategory.eq_of_homotopy _ _ R.uE
    have h₂ := HomotopyCategory.eq_of_homotopy _ _ R.conj
    rw [Functor.map_comp] at h₁
    have h₃ : dualHom J N R.u ≫ (W.φ ≫ q.symm.chain W.C) ≫ R.u =
        (dualHom J N R.u ≫ W.φ ≫ R.u) ≫ q.symm.chain P.C := by
      simp [q.symm.chain_comp]
    replace h₂ := congrArg (· ≫ 𝐊.map (q.symm.chain P.C)) h₂
    simp only [← Functor.map_comp, ← h₃, assoc, CentralUnit.chain_symm_chain, comp_id] at h₂
    simp only [Functor.map_comp, kmap_dualHom] at h₂ ⊢
    exact CornerAlgebra.form_conj_row (𝔻 := GraphCorner.homotopyDual J N) S.kmap_rι h₁
      (by erw [assoc]; exact h₂))

include R in
theorem isometric (S : HomotopySplitting π) (hS : SupportedIn S.e 0 N) :
    SymPoincare.Isometric (S.corner q hS) P :=
  ⟨R.lemma_5_2 S hS⟩

end RowColumn

/-! ### The graph corner of a homotopy action of a finite group -/

section Graph

open GraphCorner (sheetwise graphIdem graphRow graphCol graphForm chainDual order order_ne_zero)

variable {G : Type}

section Fintype

variable [Fintype G] {X : ChainComplex V ℤ} [HasBiproduct fun _ : G ↦ X]

lemma kmap_ext_to_graph {Y : ChainComplex V ℤ} {f f' : Y ⟶ ⨁ fun _ : G ↦ X}
    (h : ∀ a, 𝐊.map (f ≫ biproduct.π (fun _ : G ↦ X) a) =
      𝐊.map (f' ≫ biproduct.π (fun _ : G ↦ X) a)) :
    𝐊.map f = 𝐊.map f' := by
  have e (f : Y ⟶ ⨁ fun _ : G ↦ X) :
      f = ∑ a, (f ≫ biproduct.π (fun _ : G ↦ X) a) ≫ biproduct.ι (fun _ : G ↦ X) a := by
    simp only [assoc, ← comp_sum, biproduct.total, comp_id]
  have h' a := by simpa only [Functor.map_comp] using h a
  rw [e f, e f']
  simp only [Functor.map_sum, Functor.map_comp, h']

lemma kmap_ext_from_graph {Y : ChainComplex V ℤ} {f f' : (⨁ fun _ : G ↦ X) ⟶ Y}
    (h : ∀ b, 𝐊.map (biproduct.ι (fun _ : G ↦ X) b ≫ f) =
      𝐊.map (biproduct.ι (fun _ : G ↦ X) b ≫ f')) :
    𝐊.map f = 𝐊.map f' := by
  have e (f : (⨁ fun _ : G ↦ X) ⟶ Y) :
      f = ∑ b, biproduct.π (fun _ : G ↦ X) b ≫ biproduct.ι (fun _ : G ↦ X) b ≫ f := by
    simp only [← assoc, ← sum_comp, biproduct.total, id_comp]
  have h' b := by simpa only [Functor.map_comp] using h b
  rw [e f, e f']
  simp only [Functor.map_sum, Functor.map_comp, h']

lemma kmap_ext_from_dualGraph {Y : ChainComplex V ℤ}
    {f f' : dualComplex J N (⨁ fun _ : G ↦ X) ⟶ Y}
    (h : ∀ b, 𝐊.map (dualHom J N (biproduct.π (fun _ : G ↦ X) b) ≫ f) =
      𝐊.map (dualHom J N (biproduct.π (fun _ : G ↦ X) b) ≫ f')) :
    𝐊.map f = 𝐊.map f' := by
  have e (f : dualComplex J N (⨁ fun _ : G ↦ X) ⟶ Y) :
      f = ∑ b, dualHom J N (biproduct.ι (fun _ : G ↦ X) b) ≫
        dualHom J N (biproduct.π (fun _ : G ↦ X) b) ≫ f := by
    simp only [← assoc, ← sum_comp, dualHom_comp_dualHom, ← dualHom_sum, biproduct.total,
      dualHom_id, id_comp]
  have h' b := by simpa only [Functor.map_comp] using h b
  rw [e f, e f']
  simp only [Functor.map_sum, Functor.map_comp, h']

lemma graphForm_eq (φ : dualComplex J N X ⟶ X) :
    graphForm (G := G) (chainDual J N) φ =
      ∑ g, dualHom J N (biproduct.ι (fun _ : G ↦ X) g) ≫ φ ≫ biproduct.ι (fun _ : G ↦ X) g := rfl

@[reassoc]
lemma dualHom_π_graphForm (φ : dualComplex J N X ⟶ X) (b : G) :
    dualHom J N (biproduct.π (fun _ : G ↦ X) b) ≫ graphForm (chainDual J N) φ =
      φ ≫ biproduct.ι (fun _ : G ↦ X) b :=
  GraphCorner.dualMap_π_graphForm (chainDual J N) φ b

@[reassoc]
lemma graphForm_π_eq (φ : dualComplex J N X ⟶ X) (a : G) :
    graphForm (chainDual J N) φ ≫ biproduct.π (fun _ : G ↦ X) a =
      dualHom J N (biproduct.ι (fun _ : G ↦ X) a) ≫ φ :=
  GraphCorner.graphForm_π (chainDual J N) φ a

lemma sheetwise_eq_sum (f : X ⟶ X) :
    sheetwise (G := G) f =
      ∑ b, biproduct.π (fun _ : G ↦ X) b ≫ f ≫ biproduct.ι (fun _ : G ↦ X) b := by
  rw [← id_comp (sheetwise f), ← biproduct.total, sum_comp]
  simp [sheetwise]

variable (G) in
/-- The graph object `(⨁_G C, p ⊗ 1, φ ⊗ 1)` of manuscript (5.2): `|G|` copies of `P`. -/
@[simps, reducible]
def graphPoincare (P : SymPoincare J N) [HasBiproduct fun _ : G ↦ P.C] : SymPoincare J N where
  C := ⨁ fun _ : G ↦ P.C
  p := sheetwise P.p
  p_idem := biproduct.hom_ext' _ _ fun b ↦ biproduct.hom_ext _ _ fun a ↦ by simp [sheetwise]
  support r hr := by
    rw [sheetwise_eq_sum]
    change Hom.fAddMonoidHom r _ = 0
    rw [map_sum]
    refine Finset.sum_eq_zero fun b _ ↦ ?_
    rw [Hom.fAddMonoidHom_apply, comp_f, comp_f, P.support r hr, zero_comp, comp_zero]
  φ := graphForm (chainDual J N) P.φ
  φ_kar := by
    rw [graphForm_eq]
    simp only [comp_sum, sum_comp, assoc, sheetwise, biproduct.ι_map, dualHom_comp_dualHom_assoc]
    simp only [dualHom_comp, assoc, P.dualHom_p_comp_φ_assoc, P.φ_comp_p_assoc]
  symm := by
    rw [graphForm_eq]
    exact IsStrictSymm.sum _ fun g _ ↦ P.symm.conj _
  poincare := by
    obtain ⟨ψ, hψ, ⟨H₁⟩, ⟨H₂⟩⟩ := P.poincare
    have h₁ := HomotopyCategory.eq_of_homotopy _ _ H₁
    have h₂ := HomotopyCategory.eq_of_homotopy _ _ H₂
    rw [Functor.map_comp] at h₁ h₂
    refine ⟨∑ g, biproduct.π (fun _ : G ↦ P.C) g ≫ ψ ≫
      dualHom J N (biproduct.π (fun _ : G ↦ P.C) g), ?_,
      ⟨HomotopyCategory.homotopyOfEq _ _ ?_⟩, ⟨HomotopyCategory.homotopyOfEq _ _ ?_⟩⟩
    · simp only [sheetwise, comp_sum, sum_comp, assoc, biproduct.map_π_assoc,
        dualHom_comp_dualHom, biproduct.map_π]
      simp only [dualHom_comp, reassoc_of% hψ]
    · rw [sum_comp, sheetwise_eq_sum]
      simp only [assoc, dualHom_π_graphForm, Functor.map_sum, Functor.map_comp, reassoc_of% h₁]
    · rw [comp_sum, sheetwise_eq_sum, dualHom_sum]
      simp only [graphForm_π_eq_assoc, dualHom_comp, assoc, Functor.map_sum, Functor.map_comp,
        reassoc_of% h₂]

end Fintype

variable (G) in
/-- Manuscript (5.1) in the Karoubi model: a homotopy action of `G` on `P = (C, p, φ)` by homotopy
isometries, with specified homotopies — Kar-endomorphisms `A_g` with `A_1 = p`,
`A_gA_h ≃ A_{gh}` and `A_gφ ≃ φA_{g⁻¹}^*` (diagrammatically). -/
structure KarAction [Group G] (P : SymPoincare J N) where
  act : G → (P.C ⟶ P.C)
  act_kar : ∀ g, P.p ≫ act g ≫ P.p = act g
  act_one : act 1 = P.p
  mul : ∀ g h, Homotopy (act h ≫ act g) (act (g * h))
  isometry : ∀ g, Homotopy (P.φ ≫ act g) (dualHom J N (act g⁻¹) ≫ P.φ)

namespace KarAction

variable [Group G] {P : SymPoincare J N} (A : KarAction G P)

/-- A homotopy action in the sense of `GraphCornerChain` on a complex with `p = 1`. -/
@[simps]
def ofHomotopyIsometryAction (a : GraphCorner.HomotopyIsometryAction J N G P.C P.φ)
    (hp : P.p = 𝟙 _) : KarAction G P where
  act := a.act
  act_kar g := by rw [hp, id_comp, comp_id]
  act_one := a.act_one.trans hp.symm
  mul := a.mul
  isometry := a.isometry

@[reassoc (attr := simp)]
lemma p_comp_act (g : G) : P.p ≫ A.act g = A.act g := by rw [← A.act_kar]; simp

@[reassoc (attr := simp)]
lemma act_comp_p (g : G) : A.act g ≫ P.p = A.act g := by rw [← A.act_kar]; simp

variable [HasBiproduct fun _ : G ↦ P.C]

@[reassoc (attr := simp)]
lemma graphRow_comp_p : graphRow (fun g ↦ End.of (A.act g)) ≫ P.p = graphRow (fun g ↦ End.of (A.act g)) :=
  biproduct.hom_ext' _ _ fun b ↦ by simp

variable [Fintype G] [Linear ℚ V]

/-- `GraphCorner.graphCol_π`, with the scalar action of `P.C ⟶ P.C` rather than of `End P.C`. -/
@[reassoc (attr := simp)]
lemma graphCol_π (a : G) :
    graphCol (fun g ↦ End.of (A.act g)) ≫ biproduct.π (fun _ : G ↦ P.C) a = (order G)⁻¹ • A.act a⁻¹ :=
  GraphCorner.graphCol_π (fun g ↦ End.of (A.act g)) a

lemma ι_graphIdem_π (a b : G) :
    biproduct.ι (fun _ : G ↦ P.C) b ≫ graphIdem (fun g ↦ End.of (A.act g)) ≫ biproduct.π (fun _ : G ↦ P.C) a =
      (order G)⁻¹ • A.act (a⁻¹ * b) :=
  GraphCorner.ι_graphIdem_π (fun g ↦ End.of (A.act g)) a b

@[reassoc (attr := simp)]
lemma p_comp_graphCol : P.p ≫ graphCol (fun g ↦ End.of (A.act g)) = graphCol (fun g ↦ End.of (A.act g)) :=
  biproduct.hom_ext _ _ fun a ↦ by rw [assoc, A.graphCol_π, Linear.comp_smul, A.p_comp_act]

/-- (5.6), `vu ≃ E`. -/
@[reassoc]
lemma kmap_graphRow_comp_graphCol :
    𝐊.map (graphRow (fun g ↦ End.of (A.act g))) ≫ 𝐊.map (graphCol (fun g ↦ End.of (A.act g))) = 𝐊.map (graphIdem (fun g ↦ End.of (A.act g))) := by
  rw [← Functor.map_comp]
  refine kmap_ext_from_graph fun b ↦ kmap_ext_to_graph fun a ↦ ?_
  simp only [assoc, GraphCorner.ι_graphRow_assoc, A.graphCol_π, Linear.comp_smul,
    Functor.map_smul]
  rw [A.ι_graphIdem_π, Functor.map_smul,
    HomotopyCategory.eq_of_homotopy _ _ (A.mul a⁻¹ b)]

/-- (5.6), `uv ≃ 1`. -/
@[reassoc]
lemma kmap_graphCol_comp_graphRow :
    𝐊.map (graphCol (fun g ↦ End.of (A.act g))) ≫ 𝐊.map (graphRow (fun g ↦ End.of (A.act g))) = 𝐊.map P.p := by
  rw [← Functor.map_comp, GraphCorner.graphCol, GraphCorner.graphRow, Linear.smul_comp,
    biproduct.lift_desc, Functor.map_smul, Functor.map_sum,
    Finset.sum_congr rfl fun g _ ↦ HomotopyCategory.eq_of_homotopy _ _ (A.mul g g⁻¹)]
  simp only [mul_inv_cancel, A.act_one, Finset.sum_const, Finset.card_univ,
    ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, inv_mul_cancel₀ order_ne_zero, one_smul]

lemma kmap_graphForm_comp_graphRow :
    𝐊.map (graphForm (chainDual J N) P.φ ≫ graphRow (fun g ↦ End.of (A.act g))) =
      𝐊.map (order G • (dualHom J N (graphCol (fun g ↦ End.of (A.act g))) ≫ P.φ)) := by
  refine kmap_ext_from_dualGraph fun b ↦ ?_
  rw [dualHom_π_graphForm_assoc, GraphCorner.ι_graphRow, Linear.comp_smul,
    dualHom_comp_dualHom_assoc, A.graphCol_π, dualHom_smul, Linear.smul_comp, smul_smul,
    mul_inv_cancel₀ order_ne_zero, one_smul]
  exact HomotopyCategory.eq_of_homotopy _ _ (A.isometry b)

lemma kmap_dualHom_graphRow_comp_graphForm :
    𝐊.map (dualHom J N (graphRow (fun g ↦ End.of (A.act g))) ≫ graphForm (chainDual J N) P.φ) =
      𝐊.map (order G • (P.φ ≫ graphCol (fun g ↦ End.of (A.act g)))) := by
  refine kmap_ext_to_graph fun a ↦ ?_
  rw [assoc, graphForm_π_eq, dualHom_comp_dualHom_assoc, GraphCorner.ι_graphRow,
    Linear.smul_comp, assoc, A.graphCol_π, Linear.comp_smul, smul_smul,
    mul_inv_cancel₀ order_ne_zero, one_smul]
  have h := HomotopyCategory.eq_of_homotopy _ _ (A.isometry a⁻¹)
  rw [inv_inv] at h
  exact h.symm

/-- (5.3), `E² ≃ E`. -/
lemma kmap_graphIdem_idem :
    𝐊.map (graphIdem (fun g ↦ End.of (A.act g))) ≫ 𝐊.map (graphIdem (fun g ↦ End.of (A.act g))) = 𝐊.map (graphIdem (fun g ↦ End.of (A.act g))) := by
  rw [← A.kmap_graphRow_comp_graphCol, assoc, A.kmap_graphCol_comp_graphRow_assoc,
    ← Functor.map_comp_assoc, A.graphRow_comp_p]

/-- (5.6), `uE ≃ u`. -/
lemma kmap_graphIdem_comp_graphRow :
    𝐊.map (graphIdem (fun g ↦ End.of (A.act g))) ≫ 𝐊.map (graphRow (fun g ↦ End.of (A.act g))) = 𝐊.map (graphRow (fun g ↦ End.of (A.act g))) := by
  rw [← A.kmap_graphRow_comp_graphCol, assoc, A.kmap_graphCol_comp_graphRow,
    ← Functor.map_comp, A.graphRow_comp_p]

/-- (5.3), `EΦ ≃ ΦE^*`. -/
lemma kmap_graphForm_comp_graphIdem :
    𝐊.map (graphForm (chainDual J N) P.φ ≫ graphIdem (fun g ↦ End.of (A.act g))) =
      𝐊.map (dualHom J N (graphIdem (fun g ↦ End.of (A.act g))) ≫ graphForm (chainDual J N) P.φ) := by
  have h : 𝐊.map (dualHom J N (graphIdem (fun g ↦ End.of (A.act g)))) =
      𝐊.map (dualHom J N (graphCol (fun g ↦ End.of (A.act g)))) ≫ 𝐊.map (dualHom J N (graphRow (fun g ↦ End.of (A.act g)))) := by
    rw [kmap_dualHom, kmap_dualHom, kmap_dualHom, ← A.kmap_graphRow_comp_graphCol,
      GraphCorner.dualMap_comp]
    rfl
  rw [Functor.map_comp, ← A.kmap_graphRow_comp_graphCol, ← assoc, ← Functor.map_comp,
    A.kmap_graphForm_comp_graphRow, Functor.map_comp, h, assoc,
    ← Functor.map_comp (f := dualHom J N _), A.kmap_dualHom_graphRow_comp_graphForm]
  simp only [Functor.map_smul, Functor.map_comp, Linear.smul_comp, Linear.comp_smul, assoc]

/-- (5.7), `uΦu^* ≃ qφ`. -/
lemma kmap_graphRow_isometry :
    𝐊.map (dualHom J N (graphRow (fun g ↦ End.of (A.act g))) ≫ graphForm (chainDual J N) P.φ ≫ graphRow (fun g ↦ End.of (A.act g))) =
      𝐊.map (P.φ ≫ (CentralUnit.ofRat (J := J) (order G) order_ne_zero).chain P.C) := by
  rw [← assoc, Functor.map_comp, A.kmap_dualHom_graphRow_comp_graphForm,
    CentralUnit.ofRat_chain, Linear.comp_smul, comp_id, Functor.map_smul, Functor.map_smul,
    Functor.map_comp, Linear.smul_comp, assoc, A.kmap_graphCol_comp_graphRow,
    ← Functor.map_comp, P.φ_comp_p]

/-- The graph idempotent (5.2) `E = q⁻¹ Σ_g A_g ⊗ R_{g⁻¹}`, a homotopy projector on the graph
object with the homotopies (5.3). -/
@[simps]
def projector : HomotopyProjector J N (graphPoincare G P) where
  E := graphIdem (fun g ↦ End.of (A.act g))
  E_kar := biproduct.hom_ext' _ _ fun b ↦ biproduct.hom_ext _ _ fun a ↦ by
    have h := A.ι_graphIdem_π a b
    simp only [sheetwise, assoc, biproduct.ι_map_assoc, biproduct.map_π,
      reassoc_of% h, h, Linear.smul_comp, Linear.comp_smul, p_comp_act, act_comp_p]
  idem := HomotopyCategory.homotopyOfEq _ _ (by erw [Functor.map_comp, A.kmap_graphIdem_idem])
  adj := HomotopyCategory.homotopyOfEq _ _ A.kmap_graphForm_comp_graphIdem

/-- The graph row `u` and column `v` (5.6)–(5.7) of a homotopy action, with `q = |G|`. -/
@[simps]
def rowColumn :
    RowColumn J N A.projector P (CentralUnit.ofRat (J := J) (order G) order_ne_zero) where
  u := graphRow (fun g ↦ End.of (A.act g))
  v := graphCol (fun g ↦ End.of (A.act g))
  u_kar := biproduct.hom_ext' _ _ fun b ↦ by simp [sheetwise]
  v_kar := biproduct.hom_ext _ _ fun a ↦ by
    simp only [sheetwise, assoc, biproduct.map_π, A.graphCol_π_assoc,
      A.p_comp_graphCol_assoc, A.graphCol_π]
    erw [Linear.smul_comp, A.act_comp_p]
  uv := HomotopyCategory.homotopyOfEq _ _ (by erw [Functor.map_comp, A.kmap_graphCol_comp_graphRow])
  vu := HomotopyCategory.homotopyOfEq _ _ (by
    erw [Functor.map_comp, A.kmap_graphRow_comp_graphCol]; rfl)
  uE := HomotopyCategory.homotopyOfEq _ _ (by
    erw [Functor.map_comp]; exact A.kmap_graphIdem_comp_graphRow)
  conj := HomotopyCategory.homotopyOfEq _ _ A.kmap_graphRow_isometry

variable [HasBinaryBiproducts V]

/-- The corner class `𝔡` of a homotopy action (manuscript Lemma 5.1 for (5.2)): the normalized
corner of a truncated Balmer–Schlichting splitting of the graph idempotent. -/
def cornerClass : SymPoincare J N :=
  HomotopySplitting.corner (π := A.projector) A.projector.exists_splitting.choose
    (CentralUnit.ofRat (order G) order_ne_zero) A.projector.exists_splitting.choose_spec

/-- Manuscript Lemma 5.2 for a homotopy action of a finite group: `𝔡 ≃ P`. -/
theorem cornerClass_isometric : SymPoincare.Isometric A.cornerClass P :=
  A.rowColumn.isometric _ _

end KarAction

end Graph

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.TensorTriviality
section _Consolidated_002

@[expose] public section

/-!
# The functor `τ ⊗ −` and local tensor triviality (manuscript §6, Lemma 6.1)

For a finite set `Q` with an action `ρ : H →* Equiv.Perm Q`, `tensor ρ` is `ℚ[Q] ⊗ −` on
`𝒜_G(X)`: the basis `Q × B_i` with diagonal action (`G i` acting on `Q` through `π i`), each
basis vector keeping the label of its `B_i`-factor, and the orthonormal form on `ℚ[Q]`
(l.400–413).  Free orbits of the diagonal action are indexed by `Fin (rank i) × Q`.  The
manuscript's `τ_i = ℚ[G_i/P_i] = ℚ[C_p]` is `ρ = MulAction.toPermHom H H` (`H = C_p`, `π i`
with kernel `P_i`); the `|H|`-fold sum of the identity is the trivial action `ρ = 1`.

These are strictly duality-preserving `ℚ`-linear functors on `𝒜_G(X)`, on the support
categories `𝒜_S(X)`, on the exterior quotients `ℬ_Z(X)` and on `𝒜_A/𝒜_Y`; they commute with
the quotient, inclusion, excision (Lemma 2.2) and relabeling (Lemma 2.4) functors.  The
summand inclusions `A → ℚ[Q]^{triv} ⊗ A` are natural, unitary, and form a biproduct.

**Lemma 6.1** (`localTriv`, `exists_unitary_localTriv`): if `S` lies in a compact subset of
the lift `W` of a trivializing open set of `X/H` (a sheet function `c`, locally constant on
`W` with `c (h • x) = h * c x`), then on `𝒜_S(X)` the map (6.2) `e_b ⊗ m_x ↦ m_x` in copy
`c(x)⁻¹ b` is a natural isomorphism `τ ⊗ − ≅ ⨁_H 𝟭` whose inverse is its transpose.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology Kronecker Pointwise

universe u

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]

variable (Q : Type*) [Fintype Q]

/-- Orbit representatives of the tensor basis: `Fin n × Q ≃ Fin (n * |Q|)`. -/
def tensorIdx (n : ℕ) : Fin n × Q ≃ Fin (n * Fintype.card Q) :=
  (Equiv.prodCongr (Equiv.refl _) (Fintype.equivFin Q)).trans finProdFinEquiv

namespace AsymptoticObject

/-- `ℚ[Q] ⊗ M`: the orbit `(k, q)` carries the label of `k` (l.406, l.413). -/
@[reducible]
def tensorObj (M : AsymptoticObject π X) : AsymptoticObject π X where
  rank i := M.rank i * Fintype.card Q
  label i r := M.label i ((tensorIdx Q (M.rank i)).symm r).1

variable {Q} (ρ : H →* Equiv.Perm Q)

/-- The basis vector `(r, g)`, `r = (k, q)`, of `ℚ[Q] ⊗ M` is
`g • (e_q ⊗ m_k) = e_{ρ(π g) q} ⊗ m_{(k, g)}`. -/
def tensorCoord (M : AsymptoticObject π X) (i : ℕ) :
    Fin ((M.tensorObj Q).rank i) × G i ≃ Q × (Fin (M.rank i) × G i) where
  toFun b := (ρ (π i b.2) ((tensorIdx Q (M.rank i)).symm b.1).2,
    ((tensorIdx Q (M.rank i)).symm b.1).1, b.2)
  invFun a := (tensorIdx Q (M.rank i) (a.2.1, (ρ (π i a.2.2)).symm a.1), a.2.2)
  left_inv b := by simp
  right_inv a := by simp

omit [PseudoEMetricSpace X] in
theorem fullLabel_tensorObj (M : AsymptoticObject π X) (i : ℕ)
    (b : Fin ((M.tensorObj Q).rank i) × G i) :
    (M.tensorObj Q).fullLabel i b = M.fullLabel i (tensorCoord ρ M i b).2 := rfl

variable {M N P : AsymptoticObject π X}

/-- `1_{ℚ[Q]} ⊗ u` in the tensor basis. -/
def tensorMatrix (u : Family M N) : Family (M.tensorObj Q) (N.tensorObj Q) :=
  fun i ↦ ((1 : Matrix Q Q ℚ) ⊗ₖ u i).submatrix (tensorCoord ρ N i) (tensorCoord ρ M i)

omit [MulAction H X] [PseudoEMetricSpace X] in
theorem tensorMatrix_apply (u : Family M N) (i : ℕ) (b' b) :
    tensorMatrix ρ u i b' b = if (tensorCoord ρ N i b').1 = (tensorCoord ρ M i b).1 then
      u i (tensorCoord ρ N i b').2 (tensorCoord ρ M i b).2 else 0 := by
  simp [tensorMatrix, Matrix.one_apply]

omit [MulAction H X] [PseudoEMetricSpace X] in
theorem isEquivariant_tensorMatrix {u : Family M N} (hu : ∀ i, IsEquivariant (u i)) (i : ℕ) :
    IsEquivariant (tensorMatrix ρ u i) := by
  intro g b' b
  simp only [tensorMatrix_apply, tensorCoord, Equiv.coe_fn_mk, map_mul, Equiv.Perm.coe_mul,
    Function.comp_apply, (ρ (π i g)).injective.eq_iff]
  rw [hu i g (((tensorIdx Q (N.rank i)).symm b'.1).1, b'.2)
    (((tensorIdx Q (M.rank i)).symm b.1).1, b.2)]
  exact if_congr Iff.rfl rfl rfl

theorem propSeq_tensorMatrix_le (u : Family M N) (i : ℕ) :
    propSeq (M.tensorObj Q) (N.tensorObj Q) (tensorMatrix ρ u) i ≤ propSeq M N u i := by
  refine prop_le_iff.mpr fun b' b h ↦ ?_
  rw [tensorMatrix_apply] at h
  split_ifs at h with h'
  · rw [fullLabel_tensorObj ρ, fullLabel_tensorObj ρ]
    exact edist_le_prop h
  · exact (h rfl).elim

variable [∀ i, Fintype (G i)]

omit [MulAction H X] [PseudoEMetricSpace X] in
theorem tensorMatrix_mul (u : Family M N) (w : Family N P) (i : ℕ) :
    tensorMatrix ρ (fun i ↦ w i * u i) i = tensorMatrix ρ w i * tensorMatrix ρ u i := by
  simp only [tensorMatrix, submatrix_mul_equiv, ← mul_kronecker_mul, one_mul]

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem tensorMatrix_one (i : ℕ) : tensorMatrix ρ (fun _ ↦ 1 : Family M M) i = 1 := by
  simp only [tensorMatrix, one_kronecker_one, submatrix_one_equiv]

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem tensorMatrix_transpose (u : Family M N) (i : ℕ) :
    (tensorMatrix ρ u i)ᵀ = tensorMatrix ρ (fun i ↦ (u i)ᵀ) i := by
  simp only [tensorMatrix, transpose_submatrix, ← kroneckerMap_transpose, transpose_one]

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem tensorMatrix_add (u v : Family M N) (i : ℕ) :
    tensorMatrix ρ (u + v) i = tensorMatrix ρ u i + tensorMatrix ρ v i := by
  ext b' b
  simp only [tensorMatrix_apply, Pi.add_apply, Matrix.add_apply]
  split_ifs <;> simp

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem tensorMatrix_smul (c : ℚ) (u : Family M N) (i : ℕ) :
    tensorMatrix ρ (c • u) i = c • tensorMatrix ρ u i := by
  ext b' b
  simp only [tensorMatrix_apply, Pi.smul_apply, Matrix.smul_apply]
  split_ifs <;> simp

/-- `1 ⊗ f`; its propagation is at most that of `f`. -/
def tensorHom (f : M ⟶ N) : M.tensorObj Q ⟶ N.tensorObj Q :=
  ⟨tensorMatrix ρ f.1, (⟨isEquivariant_tensorMatrix ρ (equivariant f),
    tendsto_zero_of_le (tendsto_propSeq f) (propSeq_tensorMatrix_le ρ f.1)⟩ :
      IsControlled (M.tensorObj Q) (N.tensorObj Q) (tensorMatrix ρ f.1))⟩

@[simp]
theorem tensorHom_val (f : M ⟶ N) (i : ℕ) : (tensorHom ρ f).1 i = tensorMatrix ρ f.1 i := rfl

variable (Q) in
/-- `ℚ[Q] ⊗ −` on controlled families. -/
@[simps obj]
def tensorFunctor : AsymptoticObject π X ⥤ AsymptoticObject π X where
  obj := tensorObj Q
  map := tensorHom ρ
  map_id _ := hom_ext fun i ↦ tensorMatrix_one ρ i
  map_comp f g := hom_ext fun i ↦ tensorMatrix_mul ρ f.1 g.1 i

theorem tensorFunctor_map (f : M ⟶ N) : (tensorFunctor Q ρ).map f = tensorHom ρ f := rfl

theorem tensorHom_transpose (f : M ⟶ N) :
    tensorHom ρ (transpose f) = transpose (tensorHom ρ f) :=
  hom_ext fun i ↦ (tensorMatrix_transpose ρ f.1 i).symm

theorem tensorHom_add (f g : M ⟶ N) : tensorHom ρ (f + g) = tensorHom ρ f + tensorHom ρ g :=
  hom_ext fun i ↦ tensorMatrix_add ρ f.1 g.1 i

theorem tensorHom_smul (c : ℚ) (f : M ⟶ N) : tensorHom ρ (c • f) = c • tensorHom ρ f :=
  hom_ext fun i ↦ tensorMatrix_smul ρ c f.1 i

omit [∀ i, Fintype (G i)] in
theorem supportDist_tensorObj_le (S : Set X) (M : AsymptoticObject π X) (i : ℕ) :
    (M.tensorObj Q).supportDist S i ≤ M.supportDist S i :=
  iSup_le fun b ↦ by
    rw [fullLabel_tensorObj (1 : H →* Equiv.Perm Q)]
    exact infEDist_le_supportDist i _

omit [∀ i, Fintype (G i)] in
theorem IsSupported.tensorObj {S : Set X} (hM : M.IsSupported S) :
    (M.tensorObj Q).IsSupported S :=
  tendsto_zero_of_le hM (supportDist_tensorObj_le S M)

end AsymptoticObject

open AsymptoticObject Compression LTheory

variable [∀ i, Fintype (G i)] {Q} (ρ : H →* Equiv.Perm Q)

namespace AsymptoticCategory

variable (π X) in
/-- The transpose duality of `𝒜_G(X)` (§2: same labelled basis, transpose matrix). -/
@[implicit_reducible] def involution : StrictInvolution (AsymptoticCategory π X) where
  star := transpose
  star_comp := transpose_comp
  star_id := transpose_id
  star_add := transpose_add
  star_star := transpose_transpose

@[simp] theorem involution_star {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    (involution π X).star φ = transpose φ := rfl

/-- `ℚ[Q] ⊗ −` on `𝒜_G(X)`. -/
def tensor : AsymptoticCategory π X ⥤ AsymptoticCategory π X :=
  CategoryTheory.Quotient.lift _ (tensorFunctor Q ρ ⋙ functor) fun _ _ f g h ↦
    (functor_map_eq_iff _ _).mpr <| h.mono fun i hi ↦ by
      change tensorMatrix ρ f.1 i = tensorMatrix ρ g.1 i
      simp only [tensorMatrix, hi]

theorem tensor_obj (A : AsymptoticCategory π X) :
    (tensor ρ).obj A = functor.obj (A.as.tensorObj Q) := rfl

theorem tensor_map_functor_map {M N : AsymptoticObject π X} (f : M ⟶ N) :
    (tensor ρ).map (functor.map f) = functor.map (tensorHom ρ f) := rfl

theorem functor_comp_tensor :
    functor ⋙ tensor ρ = tensorFunctor Q ρ ⋙ functor (π := π) (X := X) :=
  CategoryTheory.Quotient.lift_spec _ _ _

instance tensor_additive : (tensor (π := π) (X := X) ρ).Additive where
  map_add {A B φ ψ} := by
    obtain ⟨f, rfl⟩ := exists_rep φ
    obtain ⟨g, rfl⟩ := exists_rep ψ
    rw [← Functor.map_add, tensor_map_functor_map, tensor_map_functor_map,
      tensor_map_functor_map, tensorHom_add, Functor.map_add]
    rfl

instance tensor_linear : (tensor (π := π) (X := X) ρ).Linear ℚ where
  map_smul {A B} φ c := by
    obtain ⟨f, rfl⟩ := exists_rep φ
    rw [← Functor.map_smul, tensor_map_functor_map, tensor_map_functor_map, tensorHom_smul,
      Functor.map_smul]
    rfl

/-- `τ ⊗ −` is strictly duality-preserving (orthonormal form on `ℚ[Q]`, l.413). -/
theorem tensor_map_transpose {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    (tensor ρ).map (transpose φ) = transpose ((tensor ρ).map φ) := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  rw [transpose_map, tensor_map_functor_map, tensor_map_functor_map]
  erw [transpose_map]
  rw [tensorHom_transpose]

/-- `ℚ[Q] ⊗ −` as a duality-preserving functor. -/
def tensorInv : InvFunctor (involution π X) (involution π X) where
  F := tensor ρ
  map_star := tensor_map_transpose ρ

/-! ### Support categories `𝒜_S(X)` -/

variable (S : Set X)

variable (π) in
/-- The transpose duality of `𝒜_S(X)`. -/
def supportInvolution : StrictInvolution (SupportCategory π S) where
  star f := ObjectProperty.homMk (transpose f.hom)
  star_comp _ _ := by ext1; exact transpose_comp _ _
  star_id _ := by ext1; exact transpose_id _
  star_add _ _ := by ext1; exact transpose_add _ _
  star_star _ := by ext1; exact transpose_transpose _

@[simp] theorem supportInvolution_star_hom {A B : SupportCategory π S} (f : A ⟶ B) :
    ((supportInvolution π S).star f).hom = transpose f.hom := rfl

/-- `ℚ[Q] ⊗ −` on `𝒜_S(X)`: labels are unchanged, so supports are preserved. -/
def supportTensor : SupportCategory π S ⥤ SupportCategory π S :=
  (supportProperty S).lift ((supportProperty S).ι ⋙ tensor ρ) fun A ↦
    IsSupported.tensorObj A.property

@[simp] theorem supportTensor_map_hom {A B : SupportCategory π S} (f : A ⟶ B) :
    ((supportTensor ρ S).map f).hom = (tensor ρ).map f.hom := rfl

instance supportTensor_additive : (supportTensor (π := π) ρ S).Additive where
  map_add := by intros; ext1; exact (tensor ρ).map_add

instance supportTensor_linear : (supportTensor (π := π) ρ S).Linear ℚ where
  map_smul _ _ := by ext1; exact (tensor ρ).map_smul _ _

/-- `ℚ[Q] ⊗ −` on `𝒜_S(X)` as a duality-preserving functor. -/
def supportTensorInv : InvFunctor (supportInvolution π S) (supportInvolution π S) where
  F := supportTensor ρ S
  map_star f := by ext1; exact tensor_map_transpose ρ f.hom

/-- `τ ⊗ −` commutes with the inclusion `𝒜_S(X) ⊂ 𝒜(X)`. -/
theorem supportTensor_comp_ι :
    supportTensor ρ S ⋙ (supportProperty (π := π) S).ι =
      (supportProperty S).ι ⋙ tensor ρ :=
  CategoryTheory.Functor.ext (fun _ ↦ rfl) fun _ _ _ ↦ by
    erw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id]; rfl

/-! ### Exterior quotients `ℬ_Z(X)` and `𝒜_A/𝒜_Y` -/

theorem transpose_sub {A B : AsymptoticCategory π X} (φ ψ : A ⟶ B) :
    transpose (φ - ψ) = transpose φ - transpose ψ :=
  (involution π X).star_sub φ ψ

variable {S}

theorem inIdeal_transpose {A B : AsymptoticCategory π X} {φ : A ⟶ B} (h : InIdeal S φ) :
    InIdeal S (transpose φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨W, hW, transpose v, transpose u, transpose_comp u v⟩

theorem inIdeal_tensor_map {A B : AsymptoticCategory π X} {φ : A ⟶ B} (h : InIdeal S φ) :
    InIdeal S ((tensor ρ).map φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨(tensor ρ).obj W, IsSupported.tensorObj hW, (tensor ρ).map u, (tensor ρ).map v,
    (tensor ρ).map_comp u v⟩

end AsymptoticCategory

namespace ExteriorCategory

variable {Z : Set X}

/-- The transpose duality of `ℬ_Z(X)`: `I_Z` is closed under transpose. -/
def transpose {A B : ExteriorCategory π Z} (φ : A ⟶ B) : B ⟶ A :=
  Quot.liftOn φ (fun f ↦ functor.map (AsymptoticCategory.transpose f)) fun f g h ↦ by
    rw [HomRel.compClosure_eq_self] at h
    exact (functor_map_eq_iff _ _).mpr (by
      simpa [AsymptoticCategory.transpose_sub] using AsymptoticCategory.inIdeal_transpose h)

@[simp]
theorem transpose_functor_map {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    transpose ((functor (Z := Z)).map φ) = functor.map (AsymptoticCategory.transpose φ) :=
  rfl

variable (π Z) in
/-- The transpose duality of `ℬ_Z(X)` as a strict involution. -/
def involution : StrictInvolution (ExteriorCategory π Z) where
  star := transpose
  star_comp φ ψ := by
    obtain ⟨f, rfl⟩ := functor.map_surjective φ
    obtain ⟨g, rfl⟩ := functor.map_surjective ψ
    rw [← Functor.map_comp, transpose_functor_map, transpose_functor_map,
      transpose_functor_map, AsymptoticCategory.transpose_comp, Functor.map_comp]
  star_id A := by
    change transpose ((functor (Z := Z)).map (𝟙 A.as)) = functor.map (𝟙 A.as)
    rw [transpose_functor_map, AsymptoticCategory.transpose_id]
  star_add φ ψ := by
    obtain ⟨f, rfl⟩ := functor.map_surjective φ
    obtain ⟨g, rfl⟩ := functor.map_surjective ψ
    rw [← Functor.map_add, transpose_functor_map, transpose_functor_map,
      transpose_functor_map, AsymptoticCategory.transpose_add, Functor.map_add]
  star_star φ := by
    obtain ⟨f, rfl⟩ := functor.map_surjective φ
    rw [transpose_functor_map, transpose_functor_map,
      AsymptoticCategory.transpose_transpose]

variable (Z) in
/-- `ℚ[Q] ⊗ −` on `ℬ_Z(X)`: it preserves `I_Z`. -/
def tensor : ExteriorCategory π Z ⥤ ExteriorCategory π Z :=
  CategoryTheory.Quotient.lift _ (AsymptoticCategory.tensor ρ ⋙ functor) fun _ _ _ _ h ↦
    (functor_map_eq_iff _ _).mpr (by
      rw [← Functor.map_sub]; exact AsymptoticCategory.inIdeal_tensor_map ρ h)

theorem tensor_map_functor_map {A B : AsymptoticCategory π X} (φ : A ⟶ B) :
    (tensor ρ Z).map (functor.map φ) = functor.map ((AsymptoticCategory.tensor ρ).map φ) := rfl

/-- `τ ⊗ −` commutes with `𝒜(X) → ℬ_Z(X)`. -/
theorem functor_comp_tensor :
    functor ⋙ tensor ρ Z = AsymptoticCategory.tensor (π := π) ρ ⋙ functor :=
  CategoryTheory.Quotient.lift_spec _ _ _

instance tensor_additive : (tensor (π := π) ρ Z).Additive where
  map_add {_ _ φ ψ} := by
    obtain ⟨f, rfl⟩ := functor.map_surjective φ
    obtain ⟨g, rfl⟩ := functor.map_surjective ψ
    rw [← Functor.map_add, tensor_map_functor_map, tensor_map_functor_map,
      tensor_map_functor_map, Functor.map_add, Functor.map_add]
    rfl

instance tensor_linear : (tensor (π := π) ρ Z).Linear ℚ where
  map_smul φ c := by
    obtain ⟨f, rfl⟩ := functor.map_surjective φ
    rw [← Functor.map_smul, tensor_map_functor_map, tensor_map_functor_map, Functor.map_smul,
      Functor.map_smul]
    rfl

theorem tensor_map_transpose {A B : ExteriorCategory π Z} (φ : A ⟶ B) :
    (tensor ρ Z).map (transpose φ) = transpose ((tensor ρ Z).map φ) := by
  obtain ⟨f, rfl⟩ := functor.map_surjective φ
  rw [transpose_functor_map, tensor_map_functor_map, tensor_map_functor_map]
  erw [transpose_functor_map]
  rw [AsymptoticCategory.tensor_map_transpose]

/-- `ℚ[Q] ⊗ −` on `ℬ_Z(X)` as a duality-preserving functor. -/
def tensorInv : InvFunctor (involution π Z) (involution π Z) where
  F := tensor ρ Z
  map_star := tensor_map_transpose ρ

end ExteriorCategory

namespace AsymptoticCategory

variable {A Y : Set X}

theorem subIdealRel_add ⦃P R : SupportCategory π A⦄ (f₁ f₂ g₁ g₂ : P ⟶ R)
    (h : subIdealRel π A Y f₁ f₂) (h' : subIdealRel π A Y g₁ g₂) :
    subIdealRel π A Y (f₁ + g₁) (f₂ + g₂) := by
  change InIdeal Y ((f₁.hom + g₁.hom) - (f₂.hom + g₂.hom))
  rw [add_sub_add_comm]
  exact h.add h'

theorem subIdealRel_smul (c : ℚ) ⦃P R : SupportCategory π A⦄ (f₁ f₂ : P ⟶ R)
    (h : subIdealRel π A Y f₁ f₂) : subIdealRel π A Y (c • f₁) (c • f₂) := by
  change InIdeal Y (c • f₁.hom - c • f₂.hom)
  rw [← smul_sub]
  exact h.smul c

instance SupportQuotient.preadditive : Preadditive (SupportQuotient π A Y) :=
  Quotient.preadditive _ subIdealRel_add

/-- The quotient functor `𝒜_A(X) → 𝒜_A/𝒜_Y`. -/
abbrev SupportQuotient.functor : SupportCategory π A ⥤ SupportQuotient π A Y :=
  CategoryTheory.Quotient.functor _

instance SupportQuotient.functor_additive :
    (SupportQuotient.functor (π := π) (A := A) (Y := Y)).Additive :=
  Quotient.functor_additive _ subIdealRel_add

instance SupportQuotient.linear : Linear ℚ (SupportQuotient π A Y) :=
  Quotient.linear ℚ _ subIdealRel_smul

instance SupportQuotient.functor_linear :
    (SupportQuotient.functor (π := π) (A := A) (Y := Y)).Linear ℚ :=
  Quotient.linear_functor ℚ _ subIdealRel_smul

/-- The transpose duality of `𝒜_A/𝒜_Y`. -/
def SupportQuotient.transpose {P R : SupportQuotient π A Y} (φ : P ⟶ R) : R ⟶ P :=
  Quot.liftOn φ (fun f ↦ functor.map ((supportInvolution π A).star f)) fun f g h ↦ by
    rw [HomRel.compClosure_eq_self] at h
    refine CategoryTheory.Quotient.sound _ ?_
    change InIdeal Y (AsymptoticCategory.transpose f.hom - AsymptoticCategory.transpose g.hom)
    rw [← transpose_sub]
    exact inIdeal_transpose h

@[simp]
theorem SupportQuotient.transpose_functor_map {P R : SupportCategory π A} (f : P ⟶ R) :
    SupportQuotient.transpose ((SupportQuotient.functor (Y := Y)).map f) =
      SupportQuotient.functor.map ((supportInvolution π A).star f) := rfl

variable (π A Y) in
/-- The transpose duality of `𝒜_A/𝒜_Y` as a strict involution. -/
def SupportQuotient.involution : StrictInvolution (SupportQuotient π A Y) where
  star := SupportQuotient.transpose
  star_comp φ ψ := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    obtain ⟨g, rfl⟩ := SupportQuotient.functor.map_surjective ψ
    rw [← Functor.map_comp, SupportQuotient.transpose_functor_map,
      SupportQuotient.transpose_functor_map, SupportQuotient.transpose_functor_map,
      StrictInvolution.star_comp, Functor.map_comp]
  star_id P := by
    change SupportQuotient.transpose ((SupportQuotient.functor (Y := Y)).map (𝟙 P.as)) =
      SupportQuotient.functor.map (𝟙 P.as)
    rw [SupportQuotient.transpose_functor_map, StrictInvolution.star_id]
  star_add φ ψ := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    obtain ⟨g, rfl⟩ := SupportQuotient.functor.map_surjective ψ
    rw [← Functor.map_add, SupportQuotient.transpose_functor_map,
      SupportQuotient.transpose_functor_map, SupportQuotient.transpose_functor_map,
      StrictInvolution.star_add, Functor.map_add]
  star_star φ := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    rw [SupportQuotient.transpose_functor_map, SupportQuotient.transpose_functor_map,
      StrictInvolution.star_star]

variable (A Y) in
/-- `ℚ[Q] ⊗ −` on `𝒜_A/𝒜_Y`. -/
def SupportQuotient.tensor : SupportQuotient π A Y ⥤ SupportQuotient π A Y :=
  CategoryTheory.Quotient.lift _ (supportTensor ρ A ⋙ SupportQuotient.functor) fun _ _ f g h ↦
    CategoryTheory.Quotient.sound _ <| by
      change InIdeal Y ((AsymptoticCategory.tensor ρ).map f.hom -
        (AsymptoticCategory.tensor ρ).map g.hom)
      rw [← Functor.map_sub]
      exact inIdeal_tensor_map ρ h

theorem SupportQuotient.tensor_map_functor_map {P R : SupportCategory π A} (f : P ⟶ R) :
    (SupportQuotient.tensor ρ A Y).map (SupportQuotient.functor.map f) =
      SupportQuotient.functor.map ((supportTensor ρ A).map f) := rfl

/-- `τ ⊗ −` commutes with `𝒜_A(X) → 𝒜_A/𝒜_Y`. -/
theorem SupportQuotient.functor_comp_tensor :
    SupportQuotient.functor ⋙ SupportQuotient.tensor ρ A Y =
      supportTensor (π := π) ρ A ⋙ SupportQuotient.functor :=
  CategoryTheory.Quotient.lift_spec _ _ _

instance SupportQuotient.tensor_additive :
    (SupportQuotient.tensor (π := π) ρ A Y).Additive where
  map_add {_ _ φ ψ} := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    obtain ⟨g, rfl⟩ := SupportQuotient.functor.map_surjective ψ
    rw [← Functor.map_add, SupportQuotient.tensor_map_functor_map,
      SupportQuotient.tensor_map_functor_map, SupportQuotient.tensor_map_functor_map,
      Functor.map_add, Functor.map_add]
    rfl

instance SupportQuotient.tensor_linear :
    (SupportQuotient.tensor (π := π) ρ A Y).Linear ℚ where
  map_smul φ c := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    rw [← Functor.map_smul, SupportQuotient.tensor_map_functor_map,
      SupportQuotient.tensor_map_functor_map, Functor.map_smul, Functor.map_smul]
    rfl

/-- `ℚ[Q] ⊗ −` on `𝒜_A/𝒜_Y` as a duality-preserving functor. -/
def SupportQuotient.tensorInv :
    InvFunctor (SupportQuotient.involution π A Y) (SupportQuotient.involution π A Y) where
  F := SupportQuotient.tensor ρ A Y
  map_star φ := by
    obtain ⟨f, rfl⟩ := SupportQuotient.functor.map_surjective φ
    change (SupportQuotient.tensor ρ A Y).map (SupportQuotient.transpose
      (SupportQuotient.functor.map f)) = SupportQuotient.transpose
        ((SupportQuotient.tensor ρ A Y).map (SupportQuotient.functor.map f))
    rw [SupportQuotient.transpose_functor_map, SupportQuotient.tensor_map_functor_map,
      SupportQuotient.tensor_map_functor_map]
    erw [SupportQuotient.transpose_functor_map]
    exact congrArg _ ((supportTensorInv ρ A).map_star f)

variable (A) {B : Set X}

theorem functor_comp_excisionFunctor :
    SupportQuotient.functor ⋙ excisionFunctor A B =
      (supportProperty (π := π) A).ι ⋙ ExteriorCategory.functor :=
  CategoryTheory.Quotient.lift_spec _ _ _

/-- `τ ⊗ −` commutes with the excision functor `𝒜_A/𝒜_{A ∩ B} → 𝒜(X)/𝒜_B` of
Lemma 2.2. -/
theorem excisionFunctor_comp_tensor :
    excisionFunctor A B ⋙ ExteriorCategory.tensor ρ B =
      SupportQuotient.tensor (π := π) ρ A (A ∩ B) ⋙ excisionFunctor A B := by
  refine CategoryTheory.Quotient.lift_unique' _ _ _ ?_
  rw [← Functor.assoc, ← Functor.assoc, functor_comp_excisionFunctor,
    SupportQuotient.functor_comp_tensor, Functor.assoc, Functor.assoc,
    ExteriorCategory.functor_comp_tensor, functor_comp_excisionFunctor, ← Functor.assoc,
    ← Functor.assoc, supportTensor_comp_ι]

end AsymptoticCategory

/-! ### Relabeling, Lemma 2.4 -/

section Relabel

variable {Y : Type*} [MulAction H Y] [PseudoEMetricSpace Y] {j : Y → X}
  (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)

theorem AsymptoticObject.pushFunctor_comp_tensorFunctor (hj : UniformContinuous j) :
    pushFunctor (π := π) hjeq hj ⋙ tensorFunctor Q ρ =
      tensorFunctor Q ρ ⋙ pushFunctor hjeq hj :=
  CategoryTheory.Functor.ext (fun _ ↦ rfl) fun _ _ _ ↦ by
    erw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id]; rfl

namespace AsymptoticCategory

/-- `τ ⊗ −` commutes with push-forward of labels. -/
theorem pushTail_comp_tensor (hj : UniformContinuous j) :
    pushTail (π := π) hjeq hj ⋙ tensor ρ = tensor ρ ⋙ pushTail hjeq hj := by
  have h1 : functor ⋙ pushTail (π := π) hjeq hj = pushFunctor hjeq hj ⋙ functor :=
    CategoryTheory.Quotient.lift_spec _ _ _
  refine CategoryTheory.Quotient.lift_unique' _ _ _ ?_
  rw [← Functor.assoc, h1, Functor.assoc, functor_comp_tensor, ← Functor.assoc,
    pushFunctor_comp_tensorFunctor, Functor.assoc, ← h1, ← Functor.assoc, ← Functor.assoc,
    functor_comp_tensor]

/-- `τ ⊗ −` commutes with the relabeling equivalence `𝒜_G(Y) ≌ 𝒜_{j(Y)}(X)` of
Lemma 2.4. -/
theorem relabelFunctor_comp_supportTensor (hj : Isometry j) {T : Set X}
    (hT : Set.range j = T) :
    relabelFunctor hjeq hj hT ⋙ supportTensor ρ T =
      tensor ρ ⋙ relabelFunctor (π := π) hjeq hj hT :=
  CategoryTheory.Functor.ext (fun _ ↦ rfl) fun _ _ _ ↦ by
    erw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id]
    ext1
    exact Functor.congr_hom (pushTail_comp_tensor ρ hjeq hj.uniformContinuous) _ |>.trans
      (by simp [relabelFunctor]; erw [eqToHom_refl, eqToHom_refl, Category.id_comp,
        Category.comp_id])

end AsymptoticCategory

end Relabel

/-! ### `ℚ[Q]^{triv} ⊗ −` is the `|Q|`-fold sum of the identity -/

namespace AsymptoticObject

variable {M N : AsymptoticObject π X}

/-- The summand `q` of `ℚ[Q]^{triv} ⊗ M = ⨁_{q ∈ Q} M`. -/
def sumEmb (M : AsymptoticObject π X) (q : Q) : OrbitEmbedding M (M.tensorObj Q) where
  toFun i k := tensorIdx Q (M.rank i) (k, q)
  injective _ _ _ h := congrArg Prod.fst ((tensorIdx Q _).injective h)
  label_toFun _ _ := by simp

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem mem_range_sumEmb (M : AsymptoticObject π X) (q : Q) (i : ℕ)
    (r : Fin ((M.tensorObj Q).rank i)) :
    r ∈ Set.range ((M.sumEmb q).toFun i) ↔ ((tensorIdx Q (M.rank i)).symm r).2 = q := by
  constructor
  · rintro ⟨k, rfl⟩
    simp [sumEmb]
  · intro h
    exact ⟨((tensorIdx Q (M.rank i)).symm r).1, by simp [sumEmb, ← h]⟩

omit [MulAction H X] [PseudoEMetricSpace X] [∀ i, Fintype (G i)] in
theorem exists_sumEmb_eq_iff (M : AsymptoticObject π X) (q : Q) (i : ℕ)
    (r : Fin ((M.tensorObj Q).rank i)) :
    (∃ k, (M.sumEmb q).toFun i k = r) ↔ ((tensorIdx Q (M.rank i)).symm r).2 = q :=
  mem_range_sumEmb M q i r

theorem sumEmb_incl_proj (M : AsymptoticObject π X) (q q' : Q) :
    (M.sumEmb q).incl ≫ (M.sumEmb q').proj = if q = q' then 𝟙 M else 0 := by
  split_ifs with h
  · subst h
    exact OrbitEmbedding.incl_proj _
  · refine OrbitEmbedding.incl_proj_eq_zero _ _ fun i k k' hkk' ↦ h ?_
    simpa [sumEmb] using congrArg Prod.snd ((tensorIdx Q _).injective hkk')

theorem sum_val {ι : Type*} (s : Finset ι) (f : ι → (M ⟶ N)) (i : ℕ) :
    (∑ q ∈ s, f q).1 i = ∑ q ∈ s, (f q).1 i :=
  map_sum (AddMonoidHom.mk' (fun f : M ⟶ N ↦ f.1 i) fun f g ↦ add_val f g i) _ _

theorem sum_sumEmb_proj_incl (M : AsymptoticObject π X) :
    ∑ q : Q, (M.sumEmb q).proj ≫ (M.sumEmb q).incl = 𝟙 (M.tensorObj Q) := by
  refine hom_ext fun i ↦ ?_
  simp only [OrbitEmbedding.proj_incl, sum_val]
  ext b' b
  simp [Matrix.sum_apply, diagonal_apply, Matrix.one_apply, exists_sumEmb_eq_iff]

theorem sumEmb_incl_tensorHom_proj (f : M ⟶ N) (q q' : Q) :
    (M.sumEmb q).incl ≫ tensorHom 1 f ≫ (N.sumEmb q').proj = if q = q' then f else 0 := by
  refine hom_ext fun i ↦ ?_
  rw [OrbitEmbedding.incl_comp, OrbitEmbedding.comp_proj, tensorHom_val, submatrix_submatrix,
    Function.comp_id, Function.id_comp]
  ext b' b
  split_ifs with h
  · subst h
    simp [tensorMatrix_apply, tensorCoord, OrbitEmbedding.basisMap, sumEmb]
  · simp [tensorMatrix_apply, tensorCoord, OrbitEmbedding.basisMap, sumEmb, Ne.symm h]

theorem tensorHom_comp_sumEmb_proj (f : M ⟶ N) (q : Q) :
    tensorHom 1 f ≫ (N.sumEmb q).proj = (M.sumEmb q).proj ≫ f := by
  calc tensorHom 1 f ≫ (N.sumEmb q).proj
      = (∑ q', (M.sumEmb q').proj ≫ (M.sumEmb q').incl) ≫ tensorHom 1 f ≫
          (N.sumEmb q).proj := by
        rw [sum_sumEmb_proj_incl, Category.id_comp]
    _ = ∑ q', (M.sumEmb q').proj ≫
          ((M.sumEmb q').incl ≫ tensorHom 1 f ≫ (N.sumEmb q).proj) := by
        simp only [Preadditive.sum_comp, Category.assoc]
    _ = (M.sumEmb q).proj ≫ f := by
        rw [Finset.sum_eq_single q (fun q' _ h ↦ by simp [sumEmb_incl_tensorHom_proj, h])
          (by simp)]
        simp [sumEmb_incl_tensorHom_proj]

theorem sumEmb_incl_comp_tensorHom (f : M ⟶ N) (q : Q) :
    (M.sumEmb q).incl ≫ tensorHom 1 f = f ≫ (N.sumEmb q).incl := by
  calc (M.sumEmb q).incl ≫ tensorHom 1 f
      = (M.sumEmb q).incl ≫ tensorHom 1 f ≫
          ∑ q', (N.sumEmb q').proj ≫ (N.sumEmb q').incl := by
        rw [sum_sumEmb_proj_incl, Category.comp_id]
    _ = ∑ q', ((M.sumEmb q).incl ≫ tensorHom 1 f ≫ (N.sumEmb q').proj) ≫
          (N.sumEmb q').incl := by
        simp only [Preadditive.comp_sum, Category.assoc]
    _ = f ≫ (N.sumEmb q).incl := by
        rw [Finset.sum_eq_single q (fun q' _ h ↦ by simp [sumEmb_incl_tensorHom_proj, Ne.symm h])
          (by simp)]
        simp [sumEmb_incl_tensorHom_proj]

end AsymptoticObject

namespace AsymptoticCategory

variable (S : Set X)

/-- The inclusion `A ⟶ ⨁_Q A` of the summand `q`, natural on `𝒜_S(X)`. -/
def sumIncl (q : Q) :
    𝟭 (SupportCategory π S) ⟶ supportTensor (1 : H →* Equiv.Perm Q) S where
  app A := ObjectProperty.homMk (functor.map (A.obj.as.sumEmb q).incl)
  naturality A B f := by
    ext1
    obtain ⟨u, hu⟩ := exists_rep f.hom
    change f.hom ≫ functor.map (B.obj.as.sumEmb q).incl =
      functor.map (A.obj.as.sumEmb q).incl ≫ (tensor _).map f.hom
    rw [← hu, tensor_map_functor_map]
    erw [← Functor.map_comp, ← Functor.map_comp]
    rw [sumEmb_incl_comp_tensorHom]

/-- The projection `⨁_Q A ⟶ A` onto the summand `q`, natural on `𝒜_S(X)`. -/
def sumProj (q : Q) :
    supportTensor (1 : H →* Equiv.Perm Q) S ⟶ 𝟭 (SupportCategory π S) where
  app A := ObjectProperty.homMk (functor.map (A.obj.as.sumEmb q).proj)
  naturality A B f := by
    ext1
    obtain ⟨u, hu⟩ := exists_rep f.hom
    change (tensor _).map f.hom ≫ functor.map (B.obj.as.sumEmb q).proj =
      functor.map (A.obj.as.sumEmb q).proj ≫ f.hom
    rw [← hu, tensor_map_functor_map]
    erw [← Functor.map_comp, ← Functor.map_comp]
    rw [tensorHom_comp_sumEmb_proj]

/-- The summand inclusions are unitary: their transposes are the projections. -/
theorem sumIncl_unitary (q : Q) (A : SupportCategory π S) :
    (supportInvolution π S).star ((sumIncl S q).app A) = (sumProj S q).app A := rfl

theorem sumIncl_sumProj (q q' : Q) (A : SupportCategory π S) :
    (sumIncl S q).app A ≫ (sumProj S q').app A = if q = q' then 𝟙 A else 0 := by
  ext1
  change functor.map ((A.obj.as.sumEmb q).incl ≫ (A.obj.as.sumEmb q').proj) = _
  rw [sumEmb_incl_proj]
  split_ifs <;> rfl

theorem sum_sumProj_sumIncl (A : SupportCategory π S) :
    ∑ q : Q, (sumProj S q).app A ≫ (sumIncl S q).app A = 𝟙 _ := by
  ext1
  rw [← (supportProperty S).ι_map, Functor.map_sum]
  change ∑ q : Q, functor.map (A.obj.as.sumEmb q).proj ≫ functor.map (A.obj.as.sumEmb q).incl =
    functor.map (𝟙 _)
  simp only [← Functor.map_comp, ← Functor.map_sum]
  exact congrArg _ (sum_sumEmb_proj_incl _)

/-- `ℚ[Q]^{triv} ⊗ A` is the biproduct `⨁_{q ∈ Q} A`, with unitary structure maps. -/
def sumBicone (A : SupportCategory π S) : Bicone fun _ : Q ↦ A where
  pt := (supportTensor (1 : H →* Equiv.Perm Q) S).obj A
  π q := (sumProj S q).app A
  ι q := (sumIncl S q).app A
  ι_π q q' := by
    rw [sumIncl_sumProj]
    split_ifs with h
    · subst h; rfl
    · rfl

def sumBicone_isBilimit (A : SupportCategory π S) : (sumBicone (Q := Q) S A).IsBilimit :=
  isBilimitOfTotal _ (sum_sumProj_sumIncl S A)

end AsymptoticCategory

/-! ### Sheet functions (l.417) -/

section Sheet

variable {S W K : Set X} {c : X → H}

/-- `c` is a sheet function near `S`: on a uniform neighbourhood of `S` it is equivariant,
`c (h • x) = h * c x`, and constant on balls of a fixed radius. -/
def IsUniformSheet (S : Set X) (c : X → H) : Prop :=
  ∃ δ > 0, ∀ x, infEDist x S < δ →
    (∀ y, edist x y < δ → c y = c x) ∧ ∀ h : H, c (h • x) = h * c x

theorem IsUniformSheet.mono {S' : Set X} (hSS' : S ⊆ S') (hc : IsUniformSheet S' c) :
    IsUniformSheet S c := by
  obtain ⟨δ, hδ, h⟩ := hc
  exact ⟨δ, hδ, fun x hx ↦ h x ((infEDist_anti hSS').trans_lt hx)⟩

/-- A sheet function on an open set `W`, the lift of a trivializing open set `V ⊆ X/H`: `c`
is locally constant on `W` with `c (h • x) = h * c x` (l.417). -/
structure IsSheetFunction (W : Set X) (c : X → H) : Prop where
  isOpen : IsOpen W
  eventually_eq : ∀ x ∈ W, ∀ᶠ y in 𝓝 x, c y = c x
  map_smul : ∀ (h : H), ∀ x ∈ W, c (h • x) = h * c x

/-- A sheet function on `W` is uniform near every compact `K ⊆ W` (Lebesgue number; this is
the positive separation of the sheet pieces over a compact set, l.417–425). -/
theorem IsSheetFunction.isUniformSheet (hc : IsSheetFunction W c) (hK : IsCompact K)
    (hKW : K ⊆ W) : IsUniformSheet K c := by
  obtain ⟨δ, hδ, hball⟩ : ∃ δ > 0, ∀ x ∈ K, ∃ y, eball x δ ⊆ {z | z ∈ W ∧ c z = c y} := by
    simpa only [eball, SetRel.ball, Set.mem_ofPred_eq, Set.preimage_ofPred_eq, edist_comm] using
      uniformity_basis_edist.lebesgue_number_lemma_nhds (U := fun x ↦ {y | y ∈ W ∧ c y = c x})
        hK fun x hx ↦
          Filter.Eventually.and (hc.isOpen.eventually_mem (hKW hx)) (hc.eventually_eq x (hKW hx))
  refine ⟨δ / 2, ENNReal.half_pos hδ.ne', fun x hx ↦ ?_⟩
  obtain ⟨s, hs, hxs⟩ := infEDist_lt_iff.mp hx
  obtain ⟨z, hz⟩ := hball s hs
  have hxz := hz (Metric.mem_eball.mpr (hxs.trans_le ENNReal.half_le_self))
  refine ⟨fun y hy ↦ ?_, fun h ↦ hc.map_smul h x hxz.1⟩
  have hys : edist y s < δ := by
    calc edist y s ≤ edist y x + edist x s := edist_triangle _ _ _
      _ < δ / 2 + δ / 2 := ENNReal.add_lt_add ((edist_comm x y) ▸ hy) hxs
      _ = δ := ENNReal.add_halves δ
  have hyz := hz (Metric.mem_eball.mpr hys)
  exact hyz.2.trans hxz.2.symm

omit [PseudoEMetricSpace X] in
theorem eq_of_mem_smul_of_disjoint {W₀ : Set X}
    (hdisj : ∀ h : H, h ≠ 1 → Disjoint (h • W₀) W₀) {x : X} {g g' : H} (hg : x ∈ g • W₀)
    (hg' : x ∈ g' • W₀) : g = g' := by
  by_contra hne
  have h1 : g'⁻¹ • x ∈ W₀ := Set.mem_smul_set_iff_inv_smul_mem.mp hg'
  have h2 : g'⁻¹ • x ∈ (g'⁻¹ * g) • W₀ := by
    rw [← smul_smul]
    exact Set.smul_mem_smul_set hg
  refine Set.disjoint_left.mp (hdisj (g'⁻¹ * g) ?_) h2 h1
  rw [Ne, inv_mul_eq_one]
  exact Ne.symm hne

/-- **Trivializing open sets.** If the translates `h • W₀` of an open sheet are pairwise
disjoint (`W₀` maps homeomorphically onto an evenly covered open `V ⊆ X/H`), then
`x ↦ h` for `x ∈ h • W₀` is a sheet function on the lift `⋃ h, h • W₀` of `V`. -/
theorem exists_isSheetFunction [ContinuousConstSMul H X] {W₀ : Set X} (hW₀ : IsOpen W₀)
    (hdisj : ∀ h : H, h ≠ 1 → Disjoint (h • W₀) W₀) :
    ∃ c : X → H, IsSheetFunction (⋃ h : H, h • W₀) c := by
  let c : X → H := fun x ↦ if hx : ∃ h : H, x ∈ h • W₀ then hx.choose else 1
  have hc : ∀ x g, x ∈ g • W₀ → c x = g := fun x g hx ↦ by
    have hex : ∃ h : H, x ∈ h • W₀ := ⟨g, hx⟩
    simp only [c, dite_eq_left hex]
    exact eq_of_mem_smul_of_disjoint hdisj hex.choose_spec hx
  refine ⟨c, isOpen_iUnion fun h ↦ hW₀.smul h, fun x hx ↦ ?_, fun h x hx ↦ ?_⟩
  · obtain ⟨g, hg⟩ := Set.mem_iUnion.mp hx
    filter_upwards [(hW₀.smul g).mem_nhds hg] with y hy
    rw [hc y g hy, hc x g hg]
  · obtain ⟨g, hg⟩ := Set.mem_iUnion.mp hx
    rw [hc x g hg, hc (h • x) (h * g) (by rw [← smul_smul]; exact Set.smul_mem_smul_set hg)]

/-- Sheet functions restrict along isometric equivariant maps, e.g. to the subspaces of the
induction in Lemma 6.2. -/
theorem IsUniformSheet.comp {Y : Type*} [MulAction H Y] [PseudoEMetricSpace Y] {j : Y → X}
    (hj : Isometry j) (hjeq : ∀ (h : H) (y : Y), j (h • y) = h • j y)
    (hc : IsUniformSheet S c) : IsUniformSheet (j ⁻¹' S) (c ∘ j) := by
  obtain ⟨δ, hδ, h⟩ := hc
  refine ⟨δ, hδ, fun y hy ↦ ?_⟩
  have hle : infEDist (j y) S ≤ infEDist y (j ⁻¹' S) := le_infEDist.mpr fun s' hs' ↦
    (infEDist_le_edist_of_mem (show j s' ∈ S from hs')).trans_eq (hj.edist_eq y s')
  have hjy : infEDist (j y) S < δ := hle.trans_lt hy
  refine ⟨fun y' hy' ↦ (h _ hjy).1 _ (by rwa [hj.edist_eq]), fun g ↦ ?_⟩
  simp only [Function.comp_apply, hjeq]
  exact (h _ hjy).2 g

theorem IsUniformSheet.eventually_sheet (hc : IsUniformSheet S c)
    {M N : AsymptoticObject π X} (hM : M.IsSupported S) (hN : N.IsSupported S) (f : M ⟶ N) :
    ∀ᶠ i in atTop, ∀ b' b, f.1 i b' b ≠ 0 →
      π i b'.2 * c (N.label i b'.1) = π i b.2 * c (M.label i b.1) := by
  obtain ⟨δ, hδ, h⟩ := hc
  filter_upwards [(tendsto_order.1 hM).2 δ hδ, (tendsto_order.1 hN).2 δ hδ,
    (tendsto_order.1 (tendsto_propSeq f)).2 δ hδ] with i hMi hNi hfi b' b hb
  have hx := (infEDist_le_supportDist (S := S) i b).trans_lt hMi
  have hxy : edist (M.fullLabel i b) (N.fullLabel i b') < δ := by
    rw [edist_comm]
    exact (edist_le_prop hb).trans_lt hfi
  have hM1 := (infEDist_le_supportDist (S := S) i (b.1, 1)).trans_lt hMi
  have hN1 := (infEDist_le_supportDist (S := S) i (b'.1, 1)).trans_lt hNi
  rw [fullLabel_one] at hM1 hN1
  rw [← (h _ hN1).2, ← (h _ hM1).2]
  exact ((h _ hx).1 _ hxy)

end Sheet

/-! ### Lemma 6.1: local tensor triviality -/

section LocalTriviality

variable [Fintype H]

variable (H) in
/-- `τ = ℚ[H]`, `H = C_p = G_i/P_i` acting by left multiplication (l.403). -/
abbrev tauAction : H →* Equiv.Perm H := MulAction.toPermHom H H

omit [Fintype H] in
theorem sheet_iff {a a' c c' q q' : H} (h : a' * c' = a * c) :
    a' * q' = a * q ↔ c'⁻¹ * q' = c⁻¹ * q := by
  have h2 : a'⁻¹ * a = c' * c⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, h, mul_inv_cancel_right]
  rw [← eq_inv_mul_iff_mul_eq, inv_mul_eq_iff_eq_mul, ← mul_assoc, h2, mul_assoc]

namespace AsymptoticObject

variable (c : X → H) (M : AsymptoticObject π X)

/-- The sheet permutation (6.2) of the orbits of `τ ⊗ M`: `(k, q) ↦ (k, c(ℓ k)⁻¹ q)`. -/
def sheetPerm (i : ℕ) : Equiv.Perm (Fin ((M.tensorObj H).rank i)) where
  toFun r := tensorIdx H (M.rank i) (((tensorIdx H (M.rank i)).symm r).1,
    (c (M.label i ((tensorIdx H (M.rank i)).symm r).1))⁻¹ * ((tensorIdx H (M.rank i)).symm r).2)
  invFun r := tensorIdx H (M.rank i) (((tensorIdx H (M.rank i)).symm r).1,
    c (M.label i ((tensorIdx H (M.rank i)).symm r).1) * ((tensorIdx H (M.rank i)).symm r).2)
  left_inv r := by simp
  right_inv r := by simp

/-- (6.2) as a label-preserving permutation of the orbits of `τ ⊗ M`. -/
def sheetEmb : OrbitEmbedding (M.tensorObj H) (M.tensorObj H) where
  toFun i := M.sheetPerm c i
  injective i := (M.sheetPerm c i).injective
  label_toFun i r := by simp [tensorObj, sheetPerm]

theorem sheetEmb_proj_incl : (M.sheetEmb c).proj ≫ (M.sheetEmb c).incl = 𝟙 _ := by
  rw [OrbitEmbedding.proj_incl, ← diagProj_true]
  congr 1
  funext i r
  exact propext (iff_true_intro ((M.sheetPerm c i).surjective r))

/-- The isometry (6.2) of `τ ⊗ M` with `⨁_H M`; its inverse is its transpose. -/
def sheetIso : M.tensorObj H ≅ M.tensorObj H where
  hom := (M.sheetEmb c).incl
  inv := (M.sheetEmb c).proj
  hom_inv_id := OrbitEmbedding.incl_proj _
  inv_hom_id := M.sheetEmb_proj_incl c

variable {M} {N : AsymptoticObject π X}

omit [∀ i, Fintype (G i)] [MulAction H X] [PseudoEMetricSpace X] in
theorem tensorMatrix_tau_eq (f : Family M N) (i : ℕ) (hf : ∀ b' b, f i b' b ≠ 0 →
    π i b'.2 * c (N.label i b'.1) = π i b.2 * c (M.label i b.1)) :
    tensorMatrix (tauAction H) f i = (tensorMatrix 1 f i).submatrix ((N.sheetEmb c).basisMap i)
      ((M.sheetEmb c).basisMap i) := by
  ext b' b
  simp only [submatrix_apply, tensorMatrix_apply, tensorCoord, OrbitEmbedding.basisMap, sheetEmb,
    sheetPerm]
  simp only [Equiv.coe_fn_mk, MulAction.toPermHom_apply, MulAction.toPerm_apply, smul_eq_mul,
    MonoidHom.one_apply, Equiv.Perm.coe_one, id_eq, Equiv.symm_apply_apply]
  by_cases h0 : f i (((tensorIdx H (N.rank i)).symm b'.1).1, b'.2)
    (((tensorIdx H (M.rank i)).symm b.1).1, b.2) = 0
  · simp only [h0, ite_self]
  · rw [sheet_iff (hf _ _ h0)]

/-- Over a uniform sheet function, `τ ⊗ f` is conjugate by (6.2) to `⨁_H f` in the tail. -/
theorem functor_map_tensorHom_tau {S : Set X} (hc : IsUniformSheet S c) (hM : M.IsSupported S)
    (hN : N.IsSupported S) (f : M ⟶ N) :
    AsymptoticCategory.functor.map (tensorHom (tauAction H) f) =
      AsymptoticCategory.functor.map
        ((M.sheetEmb c).incl ≫ tensorHom 1 f ≫ (N.sheetEmb c).proj) := by
  rw [AsymptoticCategory.functor_map_eq_iff]
  filter_upwards [hc.eventually_sheet hM hN f] with i hi
  rw [tensorHom_val, OrbitEmbedding.incl_comp, OrbitEmbedding.comp_proj, tensorHom_val,
    submatrix_submatrix, Function.comp_id, Function.id_comp]
  exact tensorMatrix_tau_eq c f.1 i hi

end AsymptoticObject

namespace AsymptoticCategory

variable {S : Set X} {c : X → H}

/-- **Lemma 6.1 (local triviality).** If `c` is a sheet function near `S` (e.g. `S` is
contained in a compact subset of the lift of a trivializing open set of `X/H`,
`IsSheetFunction.isUniformSheet`), the map (6.2) `e_b ⊗ m_x ↦ m_x` in copy `c(x)⁻¹ b` is a
natural isomorphism `τ ⊗ − ≅ ⨁_H 𝟭` of endofunctors of `𝒜_S(X)`. -/
def localTriv (hc : IsUniformSheet S c) :
    supportTensor (π := π) (tauAction H) S ≅ supportTensor (1 : H →* Equiv.Perm H) S :=
  NatIso.ofComponents (fun A ↦ ObjectProperty.isoMk _ (functor.mapIso (A.obj.as.sheetIso c)))
    fun {A B} f ↦ by
      ext1
      obtain ⟨u, hu⟩ := exists_rep f.hom
      change (tensor _).map f.hom ≫ functor.map (B.obj.as.sheetEmb c).incl =
        functor.map (A.obj.as.sheetEmb c).incl ≫ (tensor _).map f.hom
      rw [← hu, tensor_map_functor_map, tensor_map_functor_map,
        functor_map_tensorHom_tau c hc A.property B.property u]
      erw [← Functor.map_comp, ← Functor.map_comp]
      simp only [Category.assoc, sheetEmb_proj_incl, Category.comp_id]
      rfl

@[simp]
theorem localTriv_hom_app_hom (hc : IsUniformSheet S c) (A : SupportCategory π S) :
    ((localTriv hc).hom.app A).hom = functor.map (A.obj.as.sheetEmb c).incl := rfl

@[simp]
theorem localTriv_inv_app_hom (hc : IsUniformSheet S c) (A : SupportCategory π S) :
    ((localTriv hc).inv.app A).hom = functor.map (A.obj.as.sheetEmb c).proj := rfl

/-- **Lemma 6.1, unitarity:** the inverse of (6.2) is its transpose, so (6.2) is an isometry
for the forms `τ ⊗ φ` and `⨁_H φ`. -/
theorem localTriv_unitary (hc : IsUniformSheet S c) (A : SupportCategory π S) :
    (supportInvolution π S).star ((localTriv hc).hom.app A) = (localTriv hc).inv.app A := rfl

/-- **Lemma 6.1** as stated in the manuscript (l.415): let `W₀` be an open sheet whose
translates are pairwise disjoint, so that `⋃ h, h • W₀` is the lift of a trivializing open set
`V ⊆ X/H`, and let `S` lie in a compact subset of this lift (e.g. `S = T_U`, `U ⊆ V` compact).
Then on `𝒜_S(X)` there is a unitary natural isomorphism `τ ⊗ − ≅ ⨁_H 𝟭`. -/
theorem exists_unitary_localTriv [ContinuousConstSMul H X] {W₀ K : Set X} (hW₀ : IsOpen W₀)
    (hdisj : ∀ h : H, h ≠ 1 → Disjoint (h • W₀) W₀) (hK : IsCompact K)
    (hKW : K ⊆ ⋃ h : H, h • W₀) (hSK : S ⊆ K) :
    ∃ e : supportTensor (π := π) (tauAction H) S ≅ supportTensor (1 : H →* Equiv.Perm H) S,
      ∀ A, (supportInvolution π S).star (e.hom.app A) = e.inv.app A := by
  obtain ⟨c, hc⟩ := exists_isSheetFunction hW₀ hdisj
  have hcS := (hc.isUniformSheet hK hKW).mono hSK
  exact ⟨localTriv hcS, localTriv_unitary hcS⟩

end AsymptoticCategory

end LocalTriviality

end HSFormal

end
end

end _Consolidated_002

-- Source: HSFormal.IntegrationDuality
section _Consolidated_003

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
    simpa [AsymptoticCategory.idealRel, ← smul_sub] using h.smul c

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
  NatIso.ofComponents (iso h) fun g ↦ by simp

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
      · simp [hP] at hca
      · exact ⟨rfl, hP⟩
    · simp [diagonal_apply_ne _ hca', one_apply_ne hca'] at hca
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

end _Consolidated_003

-- Source: HSFormal.Integration
section _Consolidated_004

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
  simp [fullLabel, forgetObj, forgetCoord]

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

end _Consolidated_004

-- Source: HSFormal.Assembly
section _Consolidated_005

@[expose] public section

/-!
# Assembly: the top-down skeleton of the proof of `PadicExclusion`

* Part 1 (proved): the tail group `Tail = ℤ^ℕ/ℤ^(ℕ)` of (3.5) as `Filter.Germ atTop ℤ`,
  `divTail p = ∏ pℤ / ⊕ pℤ` of (12.2), sign tails (eventually `±1`, absorbing the boundary
  signs `bsign`), and the contradiction of §12 (`notMem_divTail_of_isSignTail`,
  `false_of_section12`).
* Part 2: `ControlData` (the data `T, C_p, Sⁿ, y, r, R` of §7 used by §§8–12), the categories
  `ℬ_{1,Z}(T × Sⁿ)`, `ℬ_{G,Z}(T × Sⁿ)`, `𝒜_1(Sⁿ)`, `ℬ_{1,Z₀}(Sⁿ)` with `Ind`, `Res`, `push`,
  `proj`, `TailGroups`, and `SheetData`, the hypotheses of the crux (★).
* Part 3: the remaining steps as `Prop`s; Part 4 (proved): `padicExclusion_of_steps`,
  `hilbertSmith_of_steps`.

L-theory enters through two interfaces, kept abstract so that nothing depends on the uncommitted
`LTheory.LowerLTheory`: `FibreSignature` (intended `σ_tail ∘ Δ_1 ∘ 𝕃.cls`) and `ManifoldGerm`
(intended: the class of the cubical torus model `Tⁿ ⊗ CPcell` of `W = Sⁿ × ℂP²`). All steps except
`ClassConstruction`, `ClassConstruction'` quantify over arbitrary control data with `p` prime,
which exist (`ControlData`, `TailGroups.const`), so they are not vacuous; `ClassConstruction` is
about the hypothetical action. Degenerate interfaces do not discharge all steps: `σ = 0` satisfies
`TransferDivisibility` and `CruxStar` (`transferDivisibility_zero`, `cruxStar_zero`) but not
`PinchSignature` (`not_pinchSignature_zero`), nor does the germ `0`
(`not_pinchSignature_zero_germ`).

| Step | Paper | assembly-plan steps / tasks |
|---|---|---|
| `ClassConstruction` (`ClassConstruction'`) | §§7–9, Prop. 9.2 | S1–S3 / 2, 7, then C5–C6 |
| `InducedClass` (`InducedClassWeak`) | Lemmas 5.1–5.2, (10.1)–(10.4) | S4–S6 / 3, 9 |
| `TransferDivisibility` | (11.2), (3.2), Prop. 3.2, Thm. 6.3 | S7–S9, S12b / 4, 5, 6, 8, 10 |
| `GermHomotopyInvariance` | Lemma 11.1, (11.3) | S10 / C7 |
| `PinchSignature` | Lemma 11.2, (11.4)–(11.5) | S11, S12a / C8, 4 |
| `FibreSignature`, `ManifoldGerm` | (11.1), (3.5); §8 | 6, 8; 7, C5 |

The glue uses the weak forms: `cruxStar_of_steps` and `padicExclusion_of_fine_steps` need only
`InducedClassWeak` (implied by `InducedClass`, `InducedClass.toWeak`), and
`padicExclusion_of_steps'` needs only `ClassConstruction'` (implied by `ClassConstruction`,
`classConstruction'_of`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter

/-! ### Part 1: the tail group and the contradiction of §12 -/

/-- The tail group `ℤ^ℕ/ℤ^(ℕ)` of (3.5): integer sequences modulo eventual equality. -/
abbrev Tail : Type := Germ (atTop : Filter ℕ) ℤ

/-- `∏ pℤ / ⊕ pℤ ⊆ ℤ^ℕ/ℤ^(ℕ)` of (12.2): tails divisible by `p` at every large index. -/
def divTail (p : ℕ) : AddSubgroup Tail where
  carrier := {s | s.LiftPred fun z ↦ (p : ℤ) ∣ z}
  zero_mem' := Germ.liftPred_coe.mpr (Eventually.of_forall fun _ ↦ dvd_zero _)
  add_mem' {a b} := Germ.inductionOn₂ a b fun _ _ hf hg ↦ Germ.liftPred_coe.mpr <|
    (Germ.liftPred_coe.mp hf).and (Germ.liftPred_coe.mp hg) |>.mono fun _ h ↦ dvd_add h.1 h.2
  neg_mem' {a} := Germ.inductionOn a fun _ hf ↦ Germ.liftPred_coe.mpr <|
    (Germ.liftPred_coe.mp hf).mono fun _ h ↦ (dvd_neg).mpr h

theorem coe_mem_divTail {p : ℕ} {s : ℕ → ℤ} :
    (s : Tail) ∈ divTail p ↔ ∀ᶠ i in atTop, (p : ℤ) ∣ s i :=
  Germ.liftPred_coe

/-- A sign tail: eventually `±1` (the value (11.5) up to the boundary signs `bsign`). -/
def IsSignTail (s : Tail) : Prop :=
  s.LiftPred IsUnit

theorem isSignTail_coe {s : ℕ → ℤ} : IsSignTail (s : Tail) ↔ ∀ᶠ i in atTop, IsUnit (s i) :=
  Germ.liftPred_coe

/-- **§12** (l.1124–1128): a tail that is eventually `±1` is not divisible by `p`. -/
theorem notMem_divTail_of_isSignTail {p : ℕ} (hp : p.Prime) {s : Tail} (hs : IsSignTail s) :
    s ∉ divTail p := by
  induction s using Germ.inductionOn with
  | h s =>
  intro hdiv
  refine tail_divisibility_excludes_eventual_one p hp (fun i ↦ s i * s i) ?_ ?_
  · filter_upwards [coe_mem_divTail.mp hdiv] with i hi using dvd_mul_of_dvd_left hi _
  · filter_upwards [isSignTail_coe.mp hs] with i hi
    rcases Int.isUnit_iff.mp hi with h | h <;> simp [h]

/-- **§12 in abstract form** (blueprint s10-11 T1): `U_*𝔡 = [𝔪]` (10.4), `U_*Δ_T = Δ_1U_*`
(11.2), the trace convention `σ_tail = σ_tail ∘ U_*` ((3.2), Prop. 3.2), a sign tail
`σ_tail(Δ_1[𝔪])` ((11.3)–(11.5)) and Theorem 6.3 are contradictory. -/
theorem false_of_section12 {Ld Ls LG L1 : Type*} [AddCommGroup Ld] [AddCommGroup Ls]
    [AddCommGroup LG] [AddCommGroup L1] {p : ℕ} (hp : p.Prime) (U : Ld →+ Ls) (ΔT : Ld →+ LG)
    (Δ1 : Ls →+ L1) (U4 : LG →+ L1) (σG : LG →+ Tail) (σ1 : L1 →+ Tail)
    (h11_2 : ∀ x, U4 (ΔT x) = Δ1 (U x)) (htrace : ∀ a, σG a = σ1 (U4 a)) (𝔡 : Ld) (𝔪 : Ls)
    (h10_4 : U 𝔡 = 𝔪) (h11_5 : IsSignTail (σ1 (Δ1 𝔪))) (h6_3 : ∀ a, σG a ∈ divTail p) :
    False :=
  notMem_divTail_of_isSignTail hp h11_5 <| by
    simpa [htrace, h11_2, h10_4] using h6_3 (ΔT 𝔡)

/-! ### Part 2: control data and categories -/

open CategoryTheory LTheory AsymptoticObject Compression
open scoped Pointwise

/-- The control data of §7 on which §§8–12 depend (l.517–527): `T = S^{2m-1} ⊆ ℂ^m` with the
free scalar action of a subgroup `C_p ⊆ S¹` of order `p`, the round sphere `Sⁿ`, `n ≥ 1`, with
`y` antipodal to `∞`, and radii `0 < r < R < 2`: the cut ball `B(y, r)` of §11 and the exterior
`Z₀ = {d(y, ·) ≥ R}` of (7.8). The field `y` is redundant: `d(y, ∞) = 2` forces `y = 0`, the
antipode of `∞` for the round metric (`RoundSphere.dist_zero_infty`); it is kept to match the
paper's notation. -/
structure ControlData (p : ℕ) where
  m : ℕ
  n : ℕ
  n_pos : 0 < n
  Cp : Subgroup Circle
  card_Cp : Nat.card Cp = p
  y : RoundSphere n
  dist_y_infty : dist y RoundSphere.infty = 2
  r : ℝ
  R : ℝ
  r_pos : 0 < r
  r_lt_R : r < R
  R_lt : R < 2

namespace ControlData

variable {p : ℕ} (cd : ControlData p)

/-- The dimension `N = n + 4` of `W = Sⁿ × ℂP²` (§8). -/
abbrev N : ℤ := cd.n + 4

/-- The label space `T × Sⁿ`. -/
abbrev X : Type := LabelSpace cd.m cd.n

/-- `Z₀ = {z : d(y, z) ≥ R}` (7.8). -/
def Z₀ : Set (RoundSphere cd.n) := {z | cd.R ≤ dist cd.y z}

/-- `Z = T × Z₀` (7.8). -/
@[implicit_reducible] def Z : Set cd.X := Set.univ ×ˢ cd.Z₀

theorem smul_Z (h : cd.Cp) : h • cd.Z = cd.Z :=
  smul_univ_prod h _

variable {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)] (π : ∀ i, G i →* cd.Cp)

/-- `ℬ_{1,Z}(T × Sⁿ)`. -/
abbrev B1 : InvCat := exteriorInvCat (scalarHom cd.Cp) cd.Z

/-- `ℬ_{G,Z}(T × Sⁿ)`. -/
abbrev BG : InvCat := exteriorInvCat π cd.Z

/-- `𝒜_1(Sⁿ)`. -/
abbrev A1S : InvCat := asymptoticInvCat (scalarHom cd.Cp) (RoundSphere cd.n)

/-- `ℬ_{1,Z₀}(Sⁿ)`. -/
abbrev B1S : InvCat := exteriorInvCat (scalarHom cd.Cp) cd.Z₀

/-- Free sheets `Ind : ℬ_{1,Z} → ℬ_{G,Z}` (l.849). -/
@[implicit_reducible] def ind : cd.B1 ⟶ cd.BG π :=
  (freeSheetFiltrationHom (π := π) (X := cd.X) fun h ↦ cd.smul_Z h).quot

/-- Forgetting the action `Res : ℬ_{G,Z} → ℬ_{1,Z}` (l.70, l.129). -/
@[implicit_reducible] def res : cd.BG π ⟶ cd.B1 :=
  (forgetFiltrationHom π cd.Z).quot

/-- Forgetting `T`, `ℬ_{1,Z}(T × Sⁿ) → ℬ_{1,Z₀}(Sⁿ)` (l.873). -/
@[implicit_reducible] def push : cd.B1 ⟶ cd.B1S :=
  (pushFiltrationHom (Z := cd.Z) (Z' := cd.Z₀) (j := Prod.snd) (fun _ _ ↦ rfl) uniformContinuous_snd
    fun _ hx ↦ hx.2).quot

/-- The exterior quotient `𝒜_1(Sⁿ) → ℬ_{1,Z₀}(Sⁿ)`. -/
def proj : cd.A1S ⟶ cd.B1S :=
  (supportKaroubiFiltration (scalarHom cd.Cp) cd.Z₀).proj

/-- `U = Res ≫ push` is the functor `U` of l.873. -/
theorem res_push_F : (cd.res π ≫ cd.push).F = ExteriorCategory.forget π cd.Z ⋙
    ExteriorCategory.push (j := Prod.snd) (fun _ _ ↦ rfl) uniformContinuous_snd
      fun _ hx ↦ hx.2 :=
  rfl

/-- The orbit representatives of the free-sheet object `Ind(A)` over a scalar object `A`. -/
abbrev sheetObj (A : cd.B1) : AsymptoticObject π cd.X :=
  freeSheetObj π A.as.as

/-- The sheet shift `u ⊗ R_{g⁻¹}` of a graph-type-`g` sequence as a morphism of `ℬ_{G,Z}`. -/
def shift {A A' : cd.B1} (g : ∀ i, G i) (u : ScalarFamily (cd.sheetObj π A) (cd.sheetObj π A'))
    (hu : IsGraphType g u) : (cd.ind π).F.obj A ⟶ (cd.ind π).F.obj A' :=
  ExteriorCategory.functor.map (AsymptoticCategory.functor.map
    (sheetHom (M := cd.sheetObj π A) (N := cd.sheetObj π A') g u hu))

/-- The scalar complex `(C, φ̂)` of the hypotheses of (★) with the chain maps `A_g` of (5.1),
(9.3): an honest (`p = 1`) Poincaré complex of `ℬ_{1,Z}(T × Sⁿ)` and, in each degree `r`, a
family `A_{g,i}` of matrices on the orbit representatives, of graph type `g` uniformly in
`g ∈ G_i` (§8, l.544–548), with `A_1 = 1` exactly, which after the sheet shift `s ↦ s g⁻¹`
commute with `d̂` in `ℬ_{G,Z}(T × Sⁿ)`, i.e. modulo actual exterior factorizations
((9.5), Lemma 9.1, l.746–749). Uniformity in `g` is the uniform graph type of the fixed family;
the equations are imposed for every sequence `g ∈ ∏ G_i`. -/
structure SheetAction where
  C : SymPoincare cd.B1.inv cd.N
  p_eq : C.p = 𝟙 C.C
  A : ∀ r : ℤ, GraphFamily G (cd.sheetObj π (C.C.X r)) (cd.sheetObj π (C.C.X r))
  hA : ∀ r, HasGraphType (fun _ ↦ id) (A r)
  A_one : ∀ r i, A r i 1 = 1
  comm : ∀ (g : ∀ i, G i) (r r' : ℤ),
    cd.shift π g (fun i ↦ A r i (g i)) ((hA r).apply g) ≫ ((cd.ind π).mapC C.C).d r r' =
      ((cd.ind π).mapC C.C).d r r' ≫ cd.shift π g (fun i ↦ A r' i (g i)) ((hA r').apply g)

namespace SheetAction

variable {cd π} (S : SheetAction cd π)

/-- `Ind C = C ⊗ ℚ[G]` with the sheet labels (10.1). -/
abbrev CG : ChainComplex (cd.BG π) ℤ := (cd.ind π).mapC S.C.C

/-- `Φ = φ̂ ⊗ 1` (10.2). -/
abbrev φG : dualComplex (cd.BG π).inv cd.N S.CG ⟶ S.CG := (cd.ind π).mapDual S.C.φ

/-- The chain map `A_g ⊗ R_{g⁻¹}` of `ℬ_{G,Z}(T × Sⁿ)`. -/
def act (g : ∀ i, G i) : S.CG ⟶ S.CG where
  f r := cd.shift π g (fun i ↦ S.A r i (g i)) ((S.hA r).apply g)
  comm' r r' _ := S.comm g r r'

end SheetAction

/-- **The hypotheses of (★)** (crux-review, end; Proposition 9.2, l.746–825): the scalar complex
and chain maps of `SheetAction`, with the first-order coherence of (5.1) in the form produced by
§§8–9: homotopies `B̂_{g,h} : A_g A_h ≃ A_{gh}` ((8.5), (9.4)) of graph type `gh` and
`V̂_g : A_g φ̂ ≃ φ̂ A_{g⁻¹}^*` (l.804–815) of graph type `g`, uniformly in `g, h ∈ G_i`, which
become homotopies of `ℬ_{G,Z}(T × Sⁿ)` after the sheet shift (actual exterior factorizations,
Lemma 9.1). No equivariance, no strict action and no control over `T` of the individual `A_g`
is assumed: they are morphisms over `T` only after the compensating sheet translation (l.548). -/
structure SheetData where
  toAction : SheetAction cd π
  B : ∀ r : ℤ, GraphFamily (fun i ↦ G i × G i) (cd.sheetObj π (toAction.C.C.X r))
    (cd.sheetObj π (toAction.C.C.X (r + 1)))
  hB : ∀ r, HasGraphType (fun _ gh ↦ gh.1 * gh.2) (B r)
  mul : ∀ g h : ∀ i, G i,
    ∃ H : Homotopy (toAction.act h ≫ toAction.act g) (toAction.act (g * h)),
      ∀ r, H.hom r (r + 1) =
        cd.shift π (g * h) (fun i ↦ B r i (g i, h i)) ((hB r).apply fun i ↦ (g i, h i))
  V : ∀ r : ℤ, GraphFamily G (cd.sheetObj π (toAction.C.C.X (cd.N - r)))
    (cd.sheetObj π (toAction.C.C.X (r + 1)))
  hV : ∀ r, HasGraphType (fun _ ↦ id) (V r)
  adj : ∀ g : ∀ i, G i,
    ∃ H : Homotopy (toAction.φG ≫ toAction.act g)
      (dualHom (cd.BG π).inv cd.N (toAction.act g⁻¹) ≫ toAction.φG),
      ∀ r, H.hom r (r + 1) = cd.shift π g (fun i ↦ V r i (g i)) ((hV r).apply g)

end ControlData

/-- The tail groups (l.45, (7.9)): finite cyclic `p`-groups `G_i = C_{p^{a_i}}` with
`π_i : G_i → C_p` onto, so that `P_i = ker π_i` has index `p`. -/
structure TailGroups (p : ℕ) (Cp : Subgroup Circle) where
  G : ℕ → Type
  [group : ∀ i, Group (G i)]
  [fintype : ∀ i, Fintype (G i)]
  π : ∀ i, G i →* Cp
  isCyclic : ∀ i, IsCyclic (G i)
  isPGroup : ∀ i, IsPGroup p (G i)
  surjective : ∀ i, Function.Surjective (π i)

attribute [instance] TailGroups.group TailGroups.fintype

/-! #### Non-vacuity of the generic steps -/

/-- The `p`-th roots of unity in `S¹`. -/
def circleRoots (p : ℕ) [NeZero p] : Subgroup Circle :=
  (ZMod.toCircle (N := p)).toMonoidHom.range

theorem card_circleRoots (p : ℕ) [NeZero p] : Nat.card (circleRoots p) = p := by
  rw [circleRoots, ← Nat.card_congr (MonoidHom.ofInjective
    (f := (ZMod.toCircle (N := p)).toMonoidHom) ZMod.injective_toCircle).toEquiv]
  exact (Nat.card_congr Multiplicative.toAdd).trans (Nat.card_zmod p)

instance (p : ℕ) [NeZero p] : Nonempty (ControlData p) :=
  ⟨{ m := 1, n := 1, n_pos := one_pos, Cp := circleRoots p, card_Cp := card_circleRoots p
     y := _, dist_y_infty := RoundSphere.dist_zero_infty (n := 1), r := 1 / 2, R := 1
     r_pos := by norm_num, r_lt_R := by norm_num, R_lt := by norm_num }⟩

/-- `G_i = C_p` with `π_i = id` are tail groups. -/
def TailGroups.const {p : ℕ} [hp : Fact p.Prime] {Cp : Subgroup Circle}
    (h : Nat.card Cp = p) : TailGroups p Cp :=
  haveI : Finite Cp := Nat.finite_of_card_ne_zero (h ▸ hp.out.ne_zero)
  haveI : Fintype Cp := Fintype.ofFinite _
  { G := fun _ ↦ Cp
    π := fun _ ↦ MonoidHom.id _
    isCyclic := fun _ ↦ isCyclic_of_prime_card h
    isPGroup := fun _ ↦ IsPGroup.of_card (n := 1) (by rw [h, pow_one])
    surjective := fun _ ↦ Function.surjective_id }

/-! ### The control data of an effective action -/

namespace ChartData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]

/-- The connected zero-dimensional case is immediate (l.456): in `ℝ⁰` the chart forces
`H_j` to fix the free point `x₀`. -/
theorem n_pos (c : ChartData p n M) : 0 < n := by
  refine Nat.pos_of_ne_zero fun hn ↦ ?_
  subst hn
  have hmem : (p : ℤ_[p]) ^ c.j ∈ padicPowerSubgroup p c.j :=
    show (p : ℤ_[p]) ^ c.j ∈ (Ideal.span {(p : ℤ_[p]) ^ c.j} : Ideal ℤ_[p]) from
      Ideal.mem_span_singleton_self _
  have hstab : (p : ℤ_[p]) ^ c.j ∈ AddAction.stabilizer ℤ_[p] c.x₀ :=
    c.φ.injOn (c.vadd_mem_source _ hmem _ c.x₀_mem_source (by simp [c.φ_x₀])) c.x₀_mem_source
      (Subsingleton.elim _ _)
  rw [c.stabilizer_x₀, AddSubgroup.mem_bot] at hstab
  exact pow_ne_zero _ (Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero) hstab

end ChartData

namespace FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-- The control data `(T, C_p, Sⁿ, y, r, R)` of the fixed data (l.517–527). -/
def control : ControlData p where
  m := d.m
  n := n
  n_pos := d.n_pos
  Cp := d.Cp
  card_Cp := d.card_Cp
  y := d.yS
  dist_y_infty := d.dist_yS_infty
  r := d.r
  R := d.R
  r_pos := d.r_pos
  r_lt_R := d.r_lt_R
  R_lt := d.R_lt_t.trans (d.t_lt_u.trans (d.u_lt.trans_eq d.roundDist_y_infty))

theorem control_Z₀ : d.control.Z₀ = d.Z₀S := rfl

theorem control_Z : d.control.Z = d.ZS := rfl

set_option maxHeartbeats 1200000 in
/-- The functor `U` of l.873 is `Res ≫ push`. -/
theorem U_eq_res_push {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
    (π : ∀ i, G i →* d.Cp) : (d.U π).F = (d.control.res π ≫ d.control.push).F := by
  rw [U_eq, FiltrationHom.comp_quot]
  rfl

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M]

/-- The compactified control map `f̂ : Sⁿ → Sⁿ` (7.5)–(7.6). -/
def fhatS : C(RoundSphere n, RoundSphere n) := d.fhat

/-- `f̂` has degree one: it is homotopic to the identity (7.6), via the pinch. -/
theorem fhatS_homotopic : d.fhatS.Homotopic (ContinuousMap.id _) :=
  d.fhat_homotopicRel_id.homotopic

end FixedData

/-! ### Part 3: the remaining steps -/

/-- **Interface: the fibre tail signature.** For control data `cd`, the homomorphism
`Lconc_N(ℬ_{1,Z₀}(Sⁿ)) → ℤ^ℕ/ℤ^(ℕ)`; intended: `σ_tail ∘ Δ_1 ∘ 𝕃.cls`, the decoration map
`𝕃.cls` of `LTheory.LowerLTheory` (H3), the `n` successive localization boundaries `Δ_1` of
(11.1) (l.885–905, scalar version), and `σ_tail` of (3.5) on `L_4(𝒜_1(pt))` (Prop. 3.2,
l.146–179). The cuts are the paper's balls `B(y, r)` or, in the cubical route, the cube
`Q_n = [−r_Q, r_Q]ⁿ ⊂ {d(0, ·) < R}` and its iterated top faces (blueprint
`simplicial-design.md` §2.5); here `y = 0` (see `ControlData`). Since `σ cd` sees only `cd`, these
cut sets are functions of `cd` alone: any choice depending on the action (such as `r_Q` through
the pinch radius) must be made through `cd`, and the same cuts define `Δ_T` in
`TransferDivisibility` ((11.2) needs identical cuts, l.900). -/
abbrev FibreSignature : Type :=
  ∀ ⦃p : ℕ⦄ (cd : ControlData p), Lconc cd.B1S cd.N →+ Tail

/-- **Interface: the manifold germ.** For control data `cd` and a control map `c : Sⁿ → Sⁿ`, the
class in `Lconc_N(𝒜_1(Sⁿ))` of the closed scalar Poincaré complex of the **cubical torus model**
`W_i = Tⁿ_{m_i} ⊗ CPcell` (blueprint `simplicial-design.md` §§1, 2.3; `cubical-review.md`),
which replaces the paper's fine triangulations `Y_i` of `Sⁿ × ℂP²` (l.542–584):
`Tⁿ_m = (C_m)^{⊗n}` is the cubical grid of mesh `η_i = 16/m_i → 0` on the torus
`(ℝ/16ℤ)ⁿ ⊃ [−8,8]ⁿ`, `CPcell = (ℚe₀ ⊕ ℚe₂ ⊕ ℚe₄, d = 0, φ = antidiagonal 1)` is the cellular
`ℂP²` of l.1093 (never subdivided, ignored by the control), and the duality is the torus Serre cap
tensored with that of `CPcell`. A cell `σ ⊗ e` is labelled by `(c ∘ q)(centre σ)`, where
`q : Tⁿ → Sⁿ` is a fixed continuous degree-one collapse equal to the chart lift `v ↦ v` on
`{‖v‖_∞ ≤ 4} ⊂ [−8,8]ⁿ`; so the labels are continuous for every `c`, as Lemma 11.1 on `Tⁿ`
(`GermHomotopyInvariance`) needs. If `q` maps `{‖v‖_∞ ≥ 4}` into `{‖w‖_∞ ≥ 4} ∪ {∞}`, then for
the control maps used (`f̂`, the pinch and the homotopies between them, all `∞` on `‖v‖_∞ ≥ 4`)
the label is `c(lift centre σ)`, as in `cubical-review.md`. `𝔪_f` (l.824) is the image in
`ℬ_{1,Z₀}(Sⁿ)` for `c = f̂`; only consistency within §§10–12 is needed, not equality with the
paper's triangulated germ (cubical-review Q2). -/
abbrev ManifoldGerm : Type :=
  ∀ ⦃p : ℕ⦄ (cd : ControlData p), C(RoundSphere cd.n, RoundSphere cd.n) → Lconc cd.A1S cd.N

/-- **S1–S3: realization (Proposition 9.2).** For the fixed data of an action on a manifold,
there are tail groups `G_i = H/K_i → C_p` ((7.9), l.531–539) and a scalar Poincaré complex with
coherent sheet action satisfying the hypotheses of (★), namely the compressed chain models
`(C_i, d̂_i, φ̂_i)` with `A_g = π a_g σ`, `B̂_{g,h}`, `V̂_g` of §§8–9 (Lemmas 8.1, 8.2, 9.1,
(9.3)–(9.8), l.540–825), whose image after forgetting `T` is the manifold germ `𝔪_f` of `f̂`
(last paragraph of the proof of Proposition 9.2, l.824). -/
def ClassConstruction (germ : ManifoldGerm) : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [LocallyCompactSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [ConnectedSpace M] [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] (d : FixedData p n M),
    ∃ (Γ : TailGroups p d.Cp) (S : d.control.SheetData Γ.π),
      Lconc.map d.control.push (Lconc.cls S.toAction.C) =
        Lconc.map d.control.proj (germ d.control d.fhatS)

/-- **S1–S3, existential form**: all that §12 uses of `ClassConstruction`. For the fixed data of an
action on a manifold, there are control data, tail groups, sheet data and a control map `c`
homotopic to the identity whose scalar class after forgetting `T` is the manifold germ of `c`;
neither `cd = d.control` nor `c = f̂` is required. -/
def ClassConstruction' (germ : ManifoldGerm) : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [LocallyCompactSpace M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [ConnectedSpace M] [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] (_d : FixedData p n M),
    ∃ (cd : ControlData p) (Γ : TailGroups p cd.Cp) (S : cd.SheetData Γ.π)
      (c : C(RoundSphere cd.n, RoundSphere cd.n)), c.Homotopic (ContinuousMap.id _) ∧
      Lconc.map cd.push (Lconc.cls S.toAction.C) = Lconc.map cd.proj (germ cd c)

theorem classConstruction'_of {germ : ManifoldGerm} (h : ClassConstruction germ) :
    ClassConstruction' germ := by
  intro p _ n M _ _ _ _ _ _ _ _ d
  obtain ⟨Γ, S, hS⟩ := h p n M d
  exact ⟨d.control, Γ, S, d.fhatS, d.fhatS_homotopic, hS⟩

/-- **S4–S6: the equivariant corner class and its scalar image** (Lemmas 5.1–5.2, (10.1)–(10.4),
l.274–398, 826–881). The averaged projector `E = q⁻¹ ∑_g A_g ⊗ R_{g⁻¹}` (10.2) on `Ind C` is a
homotopy idempotent compatible with `Φ` in `ℬ_{G,Z}(T × Sⁿ)`; its normalized corner
`(D, q⁻¹ r Φ r^*)` of the Balmer–Schlichting splitting is a class `𝔡` (10.3) with
`Res 𝔡 = [C]` already over `T × Sⁿ`, since the row and column maps `u_b = A_b`,
`v_a = q⁻¹ A_{a⁻¹}` are `T`-controlled after forgetting `G` (crux-review §0, R4). -/
def InducedClass : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (cd : ControlData p) (Γ : TailGroups p cd.Cp)
    (S : cd.SheetData Γ.π),
    ∃ 𝔡 : Lconc (cd.BG Γ.π) cd.N, Lconc.map (cd.res Γ.π) 𝔡 = Lconc.cls S.toAction.C

/-- **S4–S6, weak form** ((10.4), l.873–881): the scalar image `U_*𝔡 = [𝔪]` only after forgetting
`T`, which is all that (★) uses (`cruxStar_of_steps`); implied by `InducedClass`
(`InducedClass.toWeak`). -/
def InducedClassWeak : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (cd : ControlData p) (Γ : TailGroups p cd.Cp)
    (S : cd.SheetData Γ.π),
    ∃ 𝔡 : Lconc (cd.BG Γ.π) cd.N,
      Lconc.map (cd.res Γ.π ≫ cd.push) 𝔡 = Lconc.map cd.push (Lconc.cls S.toAction.C)

theorem InducedClass.toWeak (h : InducedClass) : InducedClassWeak := by
  intro p _ cd Γ S
  obtain ⟨𝔡, h𝔡⟩ := h p cd Γ S
  exact ⟨𝔡, by rw [Lconc.map_comp, AddMonoidHom.comp_apply, h𝔡]⟩

/-- **S7–S9, S12b: Theorem 6.3 on the sphere side.** For every class `x` over
`ℬ_{G,Z}(T × Sⁿ)`, the fibre tail signature of `U_* x` is divisible by `p`: by naturality
`U_*Δ_T = Δ_1U_*` (11.2) (l.885–912), the trace convention `σ_tail(α) = σ_tail(U_*α)`
((3.2), Prop. 3.2, l.119–131, 156) and Theorem 6.3 for `α = Δ_T x ∈ L_4(𝒜_G(T))` (Lemmas 6.1,
6.2, l.400–452), i.e. (12.2). -/
def TransferDivisibility (σ : FibreSignature) : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (cd : ControlData p) (Γ : TailGroups p cd.Cp)
    (x : Lconc (cd.BG Γ.π) cd.N), σ cd (Lconc.map (cd.res Γ.π ≫ cd.push) x) ∈ divTail p

/-- **(★)** (crux-review, end; R1): a scalar Poincaré complex over `T × Sⁿ` carrying a
first-order coherent graph-type homotopy action of cyclic `p`-groups `G_i → C_p`, with `T` a
free `C_p`-space, has fibre tail signature in `∏ pℤ / ⊕ pℤ`. -/
def CruxStar (σ : FibreSignature) : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (cd : ControlData p) (Γ : TailGroups p cd.Cp)
    (S : cd.SheetData Γ.π), σ cd (Lconc.map cd.push (Lconc.cls S.toAction.C)) ∈ divTail p

/-- **S10: Lemma 11.1 and (11.3)** (l.914–927): homotopic control maps give cobordant
manifold germs. -/
def GermHomotopyInvariance (germ : ManifoldGerm) : Prop :=
  ∀ ⦃p : ℕ⦄ [Fact p.Prime] (cd : ControlData p) (c₀ c₁ : C(RoundSphere cd.n, RoundSphere cd.n)),
    c₀.Homotopic c₁ → germ cd c₀ = germ cd c₁

/-- **S11–S12a: Lemma 11.2 and (11.5)** (l.932–1098): the iterated boundary of the germ of a
degree-one control map is `±[ℂP²]` at every index, and `σ(ℂP²) = 1`; the sign is the product of
the boundary signs (`bsign`). -/
def PinchSignature (σ : FibreSignature) (germ : ManifoldGerm) : Prop :=
  ∀ ⦃p : ℕ⦄ [Fact p.Prime] (cd : ControlData p),
    IsSignTail (σ cd (Lconc.map cd.proj (germ cd (ContinuousMap.id _))))

/-- **§§10–11: the scalar value** ((11.3)–(11.5), (12.1)): every control map homotopic to the
identity has fibre tail signature `±1`. -/
def ScalarSignatureOne (σ : FibreSignature) (germ : ManifoldGerm) : Prop :=
  ∀ ⦃p : ℕ⦄ [Fact p.Prime] (cd : ControlData p) (c : C(RoundSphere cd.n, RoundSphere cd.n)),
    c.Homotopic (ContinuousMap.id _) → IsSignTail (σ cd (Lconc.map cd.proj (germ cd c)))

/-! #### Degenerate interfaces do not discharge all steps -/

theorem not_isSignTail_zero : ¬ IsSignTail (0 : Tail) := fun h ↦ by
  obtain ⟨i, hi⟩ :=
    (isSignTail_coe.mp (show IsSignTail ((fun _ : ℕ ↦ (0 : ℤ)) : Tail) from h)).exists
  simp at hi

/-- The zero fibre signature satisfies the transfer step trivially. -/
theorem transferDivisibility_zero : TransferDivisibility 0 :=
  fun _ _ _ _ _ ↦ zero_mem _

/-- The zero fibre signature satisfies (★) trivially. -/
theorem cruxStar_zero : CruxStar 0 :=
  fun _ _ _ _ _ ↦ zero_mem _

/-- ... but not the pinch step, for any germ. -/
theorem not_pinchSignature_zero (germ : ManifoldGerm) : ¬ PinchSignature 0 germ := fun h ↦ by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨cd⟩ := (inferInstance : Nonempty (ControlData 2))
  exact not_isSignTail_zero (h cd)

/-- The zero germ fails the pinch step for every fibre signature. -/
theorem not_pinchSignature_zero_germ (σ : FibreSignature) : ¬ PinchSignature σ 0 := fun h ↦ by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨cd⟩ := (inferInstance : Nonempty (ControlData 2))
  exact not_isSignTail_zero (by simpa using h cd)

/-! ### Part 4: the glue -/

variable {σ : FibreSignature} {germ : ManifoldGerm}

/-- (★) from Lemma 5.2 and Theorem 6.3 (crux-review §0: `Δ_T^{sc}[C] ∈ Res L_4(𝒜_G(T))`). -/
theorem cruxStar_of_steps (h₁ : InducedClassWeak) (h₂ : TransferDivisibility σ) :
    CruxStar σ := by
  intro p _ cd Γ S
  obtain ⟨𝔡, h𝔡⟩ := h₁ p cd Γ S
  have := h₂ p cd Γ 𝔡
  rwa [h𝔡] at this

theorem scalarSignatureOne_of_steps (h₁ : GermHomotopyInvariance germ)
    (h₂ : PinchSignature σ germ) : ScalarSignatureOne σ germ := by
  intro p _ cd c hc
  rw [h₁ cd c _ hc]
  exact h₂ cd

/-- **§12** (l.1103–1128) for the fixed data of a hypothetical effective action. -/
theorem FixedData.false_of_steps (hcons : ClassConstruction germ) (hcrux : CruxStar σ)
    (hone : ScalarSignatureOne σ germ) {p : ℕ} [hp : Fact p.Prime] {n : ℕ} {M : Type}
    [TopologicalSpace M] [T2Space M] [SecondCountableTopology M] [LocallyCompactSpace M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M] [AddAction ℤ_[p] M]
    [ContinuousVAdd ℤ_[p] M] (d : FixedData p n M) : False := by
  obtain ⟨Γ, S, hS⟩ := hcons p n M d
  have hdiv := hcrux p d.control Γ S
  rw [hS] at hdiv
  exact notMem_divTail_of_isSignTail hp.out (hone d.control _ d.fhatS_homotopic) hdiv

/-- **The p-adic exclusion from the remaining steps**, given Montgomery's theorem (for the free
point of §7, l.456–466). -/
theorem padicExclusion_of_steps (hMon : PointwisePeriodicIsPeriodic) (σ : FibreSignature)
    (germ : ManifoldGerm) (hcons : ClassConstruction germ) (hcrux : CruxStar σ)
    (hone : ScalarSignatureOne σ germ) : PadicExclusion := by
  intro p _ n M _ _ _ _ _ _ _ _
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨d⟩ := exists_fixedData (p := p) (n := n) (M := M) hMon
  exact d.false_of_steps hcons hcrux hone

/-- **The p-adic exclusion from the existential class construction** `ClassConstruction'`. -/
theorem padicExclusion_of_steps' (hMon : PointwisePeriodicIsPeriodic) (σ : FibreSignature)
    (germ : ManifoldGerm) (hcons : ClassConstruction' germ) (hcrux : CruxStar σ)
    (hone : ScalarSignatureOne σ germ) : PadicExclusion := by
  intro p hp n M _ _ _ _ _ _ _ _
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨d⟩ := exists_fixedData (p := p) (n := n) (M := M) hMon
  obtain ⟨cd, Γ, S, c, hc, hS⟩ := hcons p n M d
  have hdiv := hcrux p cd Γ S
  rw [hS] at hdiv
  exact notMem_divTail_of_isSignTail hp.out (hone cd c hc) hdiv

/-- The same with (★) and the scalar value split into their paper steps (`InducedClass` enters
through `InducedClass.toWeak`). -/
theorem padicExclusion_of_fine_steps (hMon : PointwisePeriodicIsPeriodic) (σ : FibreSignature)
    (germ : ManifoldGerm) (hcons : ClassConstruction germ) (hind : InducedClassWeak)
    (htrans : TransferDivisibility σ) (hhtpy : GermHomotopyInvariance germ)
    (hpinch : PinchSignature σ germ) : PadicExclusion :=
  padicExclusion_of_steps hMon σ germ hcons (cruxStar_of_steps hind htrans)
    (scalarSignatureOne_of_steps hhtpy hpinch)

/-- **Hilbert–Smith from the remaining steps and the published inputs** (Montgomery's theorem is
derived from uniform Newman, `pointwisePeriodicIsPeriodic_of_uniformNewman`). -/
theorem hilbertSmith_of_steps (hNSS : NSSIsLie) (hLee : CompactNonLieContainsPadic)
    (hNew : UniformNewman) (σ : FibreSignature) (germ : ManifoldGerm)
    (hcons : ClassConstruction germ) (hcrux : CruxStar σ) (hone : ScalarSignatureOne σ germ) :
    HilbertSmith ∧ HilbertSmithWithBoundary ∧ PadicExclusionWithBoundary :=
  hilbertSmith_all_of_padicExclusion hNSS hLee hNew <|
    padicExclusion_of_steps (pointwisePeriodicIsPeriodic_of_uniformNewman hNew) σ germ hcons
      hcrux hone

end HSFormal

end
end

end _Consolidated_005

-- Source: HSFormal.InducedClassUniform
section _Consolidated_006

@[expose] public section

/-!
# Uniform sheet sums from sequencewise equations (manuscript §10, (10.1)–(10.4))

The hypotheses `SheetData` of (★) impose the equations of (5.1) after the sheet shift for every
*sequence* `g ∈ ∏ G_i` of a fixed uniform graph family.  The averaged projector (10.2) and its
homotopies are sums over *all* `g ∈ G_i` at index `i`.  This file supplies the passage:

* `tendsto_iSup_of_forall_seq` (**worst sequences**): if `f i (j i) → 0` along every sequence
  `j ∈ ∏ J_i` of finite nonempty sets, then `sup_{j ∈ J_i} f i j → 0`.
* `matEd`: the largest distance from `Z` of the endpoints of the nonzero entries of a labelled
  matrix; for an invariant `Z` it is unchanged by the sheet shift (`matEd_sheet`).
* `extM`: a controlled family as a morphism of `ℬ_Z(X)`, and `extM_eq_iff`: equations in
  `ℬ_Z(X)` are endpoint estimates of the defect (manuscript §2).
* `tendsto_iSup_matEd_of_seq`, `extM_eq_of_sum`: sequencewise equations of shifted matrices give
  uniform endpoint estimates, hence equations between the shifted sums.
* `seqScalar`, `seqUnit`: multiplication by a nonvanishing rational sequence, a central
  self-adjoint automorphism (the normalizing scalar `q = (|G_i|)_i` of (10.2)).
* `sheetIncl`, `sheetProj`: the inclusion and projection of the sheet `1` of `Res Ind M`; they are
  natural, adjoint, and cut out the `(1, 1)` block of a shifted sum.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped ENNReal Topology Pointwise

/-! ### Worst sequences -/

/-- **Worst sequences.** Uniform bounds over finite nonempty index sets follow from bounds along
every sequence: choose at each index a worst element. -/
theorem tendsto_iSup_of_forall_seq {J : ℕ → Type*} [∀ i, Finite (J i)] [∀ i, Nonempty (J i)]
    {f : ∀ i, J i → ℝ≥0∞} (h : ∀ j : ∀ i, J i, Tendsto (fun i ↦ f i (j i)) atTop (𝓝 0)) :
    Tendsto (fun i ↦ ⨆ j, f i j) atTop (𝓝 0) := by
  choose j hj using fun i ↦ exists_eq_ciSup_of_finite (f := f i)
  exact (h j).congr fun i ↦ hj i

/-! ### Endpoint distances of labelled matrices -/

section MatEd

variable {H X A B : Type*} [Group H] [MulAction H X] [PseudoEMetricSpace X] (Z : Set X)

/-- The largest distance from `Z` of the endpoints of the nonzero entries of `u`. -/
def matEd (u : Matrix B A ℚ) (source : A → X) (target : B → X) : ℝ≥0∞ :=
  ⨆ (b) (a) (_ : u b a ≠ 0), max (infEDist (target b) Z) (infEDist (source a) Z)

variable {Z} {u v : Matrix B A ℚ} {source : A → X} {target : B → X}

theorem matEd_le_iff {r : ℝ≥0∞} :
    matEd Z u source target ≤ r ↔
      ∀ b a, u b a ≠ 0 → infEDist (target b) Z ≤ r ∧ infEDist (source a) Z ≤ r := by
  simp only [matEd, iSup_le_iff, max_le_iff]

theorem infEDist_le_matEd {b : B} {a : A} (h : u b a ≠ 0) :
    infEDist (target b) Z ≤ matEd Z u source target ∧
      infEDist (source a) Z ≤ matEd Z u source target :=
  matEd_le_iff.mp le_rfl b a h

theorem matEd_smul_le (c : ℚ) : matEd Z (c • u) source target ≤ matEd Z u source target :=
  matEd_le_iff.mpr fun b a h ↦ infEDist_le_matEd (by
    rw [Matrix.smul_apply, smul_eq_mul] at h
    exact right_ne_zero_of_mul h)

theorem matEd_neg : matEd Z (-u) source target = matEd Z u source target := by
  simp [matEd]

theorem matEd_sum_le {ι : Type*} (s : Finset ι) (w : ι → Matrix B A ℚ) :
    matEd Z (∑ j ∈ s, w j) source target ≤ ⨆ j ∈ s, matEd Z (w j) source target := by
  refine matEd_le_iff.mpr fun b a hba ↦ ?_
  erw [Finset.sum_apply, Finset.sum_apply] at hba
  obtain ⟨j, hj, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hba
  have := infEDist_le_matEd (Z := Z) (source := source) (target := target) hne
  exact ⟨this.1.trans (le_iSup₂_of_le j hj le_rfl), this.2.trans (le_iSup₂_of_le j hj le_rfl)⟩

/-- For an invariant `Z`, the sheet shift does not change endpoint distances. -/
theorem matEd_sheet [IsIsometricSMul H X] {Γ : Type*} [Group Γ] (hZ : ∀ h : H, h • Z = Z) (ρ : Γ →* H) (g : Γ)
    (u : Matrix B A ℚ) :
    matEd Z (sheet g u) (sheetLabel ρ source) (sheetLabel ρ target) =
      matEd Z u source target := by
  refine le_antisymm (matEd_le_iff.mpr fun p q hpq ↦ ?_) (matEd_le_iff.mpr fun b a hba ↦ ?_)
  · obtain ⟨-, hu⟩ := sheet_apply_ne_zero hpq
    simpa [sheetLabel, infEDist_smul_of_invariant hZ] using infEDist_le_matEd (Z := Z)
      (source := source) (target := target) hu
  · have h : sheet g u (b, 1) (a, g) ≠ 0 := by simpa using hba
    simpa [sheetLabel, infEDist_smul_of_invariant hZ] using
      infEDist_le_matEd (Z := Z) (source := sheetLabel ρ source) (target := sheetLabel ρ target) h

end MatEd

/-! ### Controlled families as morphisms of `ℬ_Z(X)` -/

open LTheory AsymptoticObject AsymptoticCategory Compression

section Ext

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X] (Z : Set X)

/-- The object of `ℬ_Z(X)` of a based module. -/
abbrev extO (M : AsymptoticObject π X) : exteriorInvCat π Z :=
  ExteriorCategory.functor.obj (AsymptoticCategory.functor.obj M)

/-- A controlled family as a morphism of `ℬ_Z(X)`. -/
abbrev extM {M N : AsymptoticObject π X} (f : M ⟶ N) : extO Z M ⟶ extO Z N :=
  ExteriorCategory.functor.map (AsymptoticCategory.functor.map f)

variable {Z} {M N P : AsymptoticObject π X}

theorem extM_comp (f : M ⟶ N) (g : N ⟶ P) : extM Z f ≫ extM Z g = extM Z (f ≫ g) := by
  simp only [extM, Functor.map_comp]
  rfl

theorem extM_add (f g : M ⟶ N) : extM Z f + extM Z g = extM Z (f + g) := by
  simp only [extM, Functor.map_add]
  rfl

theorem extM_sub (f g : M ⟶ N) : extM Z f - extM Z g = extM Z (f - g) := by
  simp only [extM, Functor.map_sub]
  rfl

theorem extM_zsmul (n : ℤ) (f : M ⟶ N) : n • extM Z f = extM Z (n • f) := by
  simp only [extM, Functor.map_zsmul]
  rfl

theorem extM_units_smul (u : ℤˣ) (f : M ⟶ N) : u • extM Z f = extM Z ((u : ℤ) • f) := by
  rw [Units.smul_def, extM_zsmul]

theorem extM_units_smul_rat (u : ℤˣ) (f : M ⟶ N) :
    u • extM Z f = extM Z (((u : ℤ) : ℚ) • f) := by
  rw [extM_units_smul, Int.cast_smul_eq_zsmul]

theorem extM_id (M : AsymptoticObject π X) : extM Z (𝟙 M) = 𝟙 _ := by
  rw [extM, CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id]
  rfl

theorem extM_star (f : M ⟶ N) :
    (exteriorInvCat π Z).inv.star (extM Z f) = extM Z (AsymptoticObject.transpose f) :=
  rfl

/-- Manuscript §2: an equation in `ℬ_Z(X)` between controlled families is the vanishing of the
endpoint distances of the defect. -/
theorem extM_eq_iff (f g : M ⟶ N) :
    extM Z f = extM Z g ↔ Tendsto (endpointDist Z (f - g).1) atTop (𝓝 0) := by
  erw [extM, extM, ExteriorCategory.functor_map_eq_iff, ← Functor.map_sub, inIdeal_map_iff]

/-- Every morphism of `ℬ_Z(X)` has a controlled representative. -/
theorem exists_extM {A B : exteriorInvCat π Z} (φ : A ⟶ B) :
    ∃ f : A.as.as ⟶ B.as.as, extM Z f = φ := by
  obtain ⟨φ', rfl⟩ := (ExteriorCategory.functor (Z := Z)).map_surjective φ
  obtain ⟨f, rfl⟩ := AsymptoticCategory.exists_rep φ'
  exact ⟨f, rfl⟩

/-- A chosen controlled representative. -/
def repM {A B : exteriorInvCat π Z} (φ : A ⟶ B) : A.as.as ⟶ B.as.as :=
  (exists_extM φ).choose

@[simp]
theorem extM_repM {A B : exteriorInvCat π Z} (φ : A ⟶ B) : extM Z (repM φ) = φ :=
  (exists_extM φ).choose_spec

end Ext

/-! ### Uniformization -/

section Uniform

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {Z : Set X} (hZ : ∀ h : H, h • Z = Z) {M N : AsymptoticObject π X}

omit [IsIsometricSMul H X] [∀ i, Fintype (G i)] in
theorem endpointDist_eq_matEd (f : Family M N) (i : ℕ) :
    endpointDist Z f i = matEd Z (f i) (M.fullLabel i) (N.fullLabel i) :=
  rfl

include hZ in
/-- **A single shifted sequence**: an equation in `ℬ_Z(X)` whose defect is the shift of `R` gives
endpoint estimates for `R` on the orbit representatives. -/
theorem tendsto_matEd_of_extM_eq {f g : M ⟶ N} (h : extM Z f = extM Z g) (τ : ∀ i, G i)
    (R : ScalarFamily M N) (hR : ∀ i, f.1 i - g.1 i = sheet (τ i) (R i)) :
    Tendsto (fun i ↦ matEd Z (R i) (M.label i) (N.label i)) atTop (𝓝 0) := by
  refine ((extM_eq_iff f g).mp h).congr fun i ↦ ?_
  rw [endpointDist_eq_matEd, sub_val, hR, fullLabel_eq_sheetLabel, fullLabel_eq_sheetLabel,
    matEd_sheet hZ]

include hZ in
/-- **Uniform shifted sums**: if the defect of an equation is a sum of shifts of matrices with
uniformly small endpoint distances, the equation holds in `ℬ_Z(X)`, however many terms. -/
theorem extM_eq_of_sum {J : ℕ → Type*} [∀ i, Fintype (J i)] (τ : ∀ i, J i → G i)
    (R : GraphFamily J M N) {r : ℕ → ℝ≥0∞} (hr : Tendsto r atTop (𝓝 0))
    (hR : ∀ i p, matEd Z (R i p) (M.label i) (N.label i) ≤ r i) {f g : M ⟶ N}
    (hfg : ∀ i, f.1 i - g.1 i = ∑ p, sheet (τ i p) (R i p)) : extM Z f = extM Z g := by
  rw [extM_eq_iff]
  refine tendsto_zero_of_le hr fun i ↦ ?_
  rw [endpointDist_eq_matEd, sub_val, hfg]
  refine (matEd_sum_le _ _).trans (iSup₂_le fun p _ ↦ ?_)
  rw [fullLabel_eq_sheetLabel, fullLabel_eq_sheetLabel, matEd_sheet hZ]
  exact hR i p

include hZ in
/-- `extM_eq_of_sum` for rescaled families with a uniform endpoint estimate. -/
theorem extM_eq_of_sum_unif {J : ℕ → Type*} [∀ i, Fintype (J i)] (τ : ∀ i, J i → G i)
    (R : GraphFamily J M N) (c : ∀ i, J i → ℚ)
    (hR : Tendsto (fun i ↦ ⨆ p, matEd Z (R i p) (M.label i) (N.label i)) atTop (𝓝 0))
    {f g : M ⟶ N} (hfg : ∀ i, f.1 i - g.1 i = ∑ p, sheet (τ i p) (c i p • R i p)) :
    extM Z f = extM Z g :=
  extM_eq_of_sum hZ τ (fun i p ↦ c i p • R i p) hR
    (fun _ p ↦ (matEd_smul_le _).trans (le_iSup_of_le p le_rfl)) hfg

omit [IsIsometricSMul H X] in
/-- Equations between morphisms of forgotten objects, entrywise. -/
theorem extM_eq_of_forget_entries {f g : forgetObj M ⟶ forgetObj N} {r : ℕ → ℝ≥0∞}
    (hr : Tendsto r atTop (𝓝 0))
    (h : ∀ i x y, (f.1 i - g.1 i) x y ≠ 0 →
      infEDist (N.fullLabel i (forgetCoord N i x)) Z ≤ r i ∧
        infEDist (M.fullLabel i (forgetCoord M i y)) Z ≤ r i) :
    extM Z f = extM Z g := by
  rw [extM_eq_iff]
  refine tendsto_zero_of_le hr fun i ↦ endpointDist_le_iff.mpr fun x y hxy ↦ ?_
  rw [fullLabel_forgetObj, fullLabel_forgetObj]
  exact h i x y hxy

end Uniform

/-! ### Multiplication by a rational sequence -/

section Scalar

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X] (Z : Set X)

/-- Multiplication by the rational sequence `c`. -/
def seqScalar (c : ℕ → ℚ) (M : AsymptoticObject π X) : M ⟶ M :=
  ⟨fun i ↦ c i • (𝟙 M : M ⟶ M).1 i,
    ⟨fun i ↦ ((𝟙 M : M ⟶ M).2.equivariant i).smul _,
      tendsto_zero_of_le (tendsto_propSeq (𝟙 M)) fun _ ↦ prop_smul_le _⟩⟩

@[simp]
theorem seqScalar_val (c : ℕ → ℚ) (M : AsymptoticObject π X) (i : ℕ) :
    (seqScalar c M).1 i = c i • (𝟙 M : M ⟶ M).1 i :=
  rfl

variable {M N : AsymptoticObject π X}

theorem comp_seqScalar_val (c : ℕ → ℚ) (f : M ⟶ N) (i : ℕ) :
    (f ≫ seqScalar c N).1 i = c i • f.1 i := by
  rw [comp_val, seqScalar_val, Matrix.smul_mul, ← comp_val, Category.comp_id]

theorem seqScalar_comm (c : ℕ → ℚ) (f : M ⟶ N) : seqScalar c M ≫ f = f ≫ seqScalar c N :=
  hom_ext fun i ↦ by simp

theorem seqScalar_comp (c c' : ℕ → ℚ) (M : AsymptoticObject π X) :
    seqScalar c M ≫ seqScalar c' M = seqScalar (c * c') M :=
  hom_ext fun i ↦ by simp [smul_smul]

theorem seqScalar_one (M : AsymptoticObject π X) : seqScalar 1 M = 𝟙 M :=
  hom_ext fun i ↦ by simp

theorem transpose_seqScalar (c : ℕ → ℚ) (M : AsymptoticObject π X) :
    AsymptoticObject.transpose (seqScalar c M) = seqScalar c M :=
  hom_ext fun i ↦ by simp

theorem forgetHom_seqScalar (c : ℕ → ℚ) (M : AsymptoticObject π X) :
    forgetHom (seqScalar c M) = seqScalar c (forgetObj M) :=
  hom_ext fun i ↦ by
    have h : (𝟙 (forgetObj M) : forgetObj M ⟶ forgetObj M).1 i = (forgetHom (𝟙 M)).1 i :=
      congrArg (fun f ↦ f.1 i) ((forgetFunctor π X).map_id M).symm
    rw [forgetHom_val, seqScalar_val, seqScalar_val, h, forgetHom_val]
    rfl

/-- Multiplication by a nonvanishing rational sequence as a central self-adjoint automorphism
of `ℬ_Z(X)` (for `c = (|G_i|)_i`, the normalizing scalar `q` of (10.2)). -/
@[simps]
def seqUnit (c : ℕ → ℚ) (hc : ∀ i, c i ≠ 0) : CentralUnit (exteriorInvCat π Z).inv where
  hom A := extM Z (seqScalar c A.as.as)
  inv A := extM Z (seqScalar c⁻¹ A.as.as)
  hom_inv A := by
    erw [extM_comp, seqScalar_comp, show c * c⁻¹ = 1 from funext fun i ↦ mul_inv_cancel₀ (hc i),
      seqScalar_one, extM_id]
    rfl
  inv_hom A := by
    erw [extM_comp, seqScalar_comp, show c⁻¹ * c = 1 from funext fun i ↦ inv_mul_cancel₀ (hc i),
      seqScalar_one, extM_id]
    rfl
  comm φ := by
    obtain ⟨f, rfl⟩ := exists_extM φ
    erw [extM_comp, extM_comp, seqScalar_comm]
  star_hom A := by erw [extM_star, transpose_seqScalar]

end Scalar

/-! ### The sheet `1` of `Res Ind M` -/

section SheetOne

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

theorem isEquivariant_unit {m n : ℕ} (u : Matrix (Fin n × Unit) (Fin m × Unit) ℚ) :
    IsEquivariant u := by
  intro x b' b
  rfl

omit [∀ i, Fintype (G i)] in
theorem id_val_scalar_apply (M : AsymptoticObject (scalarHom H) X) (i : ℕ)
    (c b : Fin (M.rank i) × Unit) :
    (𝟙 M : M ⟶ M).1 i c b = (1 : Matrix (Fin (M.rank i)) (Fin (M.rank i)) ℚ) c.1 b.1 := by
  rw [id_val]
  rcases c with ⟨c, ⟨⟩⟩
  rcases b with ⟨b, ⟨⟩⟩
  by_cases h : c = b
  · subst h; simp
  · simp [h]

omit [PseudoEMetricSpace X] in
theorem sum_forgetCoord (M : AsymptoticObject π X) (i : ℕ) {β : Type*} [AddCommMonoid β]
    (F : Fin ((forgetObj M).rank i) × Unit → β) :
    ∑ x, F x = ∑ p, F ((forgetCoord M i).symm p) :=
  Fintype.sum_equiv (forgetCoord M i) _ _ fun x ↦ by simp

variable (π) in
open scoped Classical in
/-- The matrix of the inclusion of the sheet `1` of `Res Ind M`. -/
def sheetInclMat (M : AsymptoticObject (scalarHom H) X) (i : ℕ) :
    Matrix (Fin ((forgetObj (freeSheetObj π M)).rank i) × Unit) (Fin (M.rank i) × Unit) ℚ :=
  Matrix.of fun x a ↦ if forgetCoord (freeSheetObj π M) i x = (a.1, 1) then 1 else 0

omit [PseudoEMetricSpace X] in
theorem mul_sheetInclMat (M : AsymptoticObject (scalarHom H) X) (i : ℕ) {β : Type*} [Fintype β]
    (B : Matrix β (Fin ((forgetObj (freeSheetObj π M)).rank i) × Unit) ℚ) (y : β)
    (a : Fin (M.rank i) × Unit) :
    (B * sheetInclMat π M i) y a = B y ((forgetCoord (freeSheetObj π M) i).symm (a.1, 1)) := by
  classical
  rw [Matrix.mul_apply, sum_forgetCoord]
  simp [sheetInclMat]

omit [PseudoEMetricSpace X] in
theorem sheetInclMat_transpose_mul (M : AsymptoticObject (scalarHom H) X) (i : ℕ) {β : Type*}
    [Fintype β] (B : Matrix (Fin ((forgetObj (freeSheetObj π M)).rank i) × Unit) β ℚ) (y : β)
    (a : Fin (M.rank i) × Unit) :
    ((sheetInclMat π M i)ᵀ * B) a y = B ((forgetCoord (freeSheetObj π M) i).symm (a.1, 1)) y := by
  classical
  rw [Matrix.mul_apply, sum_forgetCoord]
  simp [sheetInclMat]

variable (π) in
/-- The inclusion of the sheet `1`, `M → Res Ind M`: the unit of `Ind ⊣ Res`. -/
def sheetIncl (M : AsymptoticObject (scalarHom H) X) : M ⟶ forgetObj (freeSheetObj π M) :=
  ⟨sheetInclMat π M, ⟨fun _ ↦ isEquivariant_unit _, tendsto_zero_of_forall_eq_zero fun i ↦
    le_antisymm (prop_le_iff.mpr fun x a hxa ↦ by
      have hx : forgetCoord (freeSheetObj π M) i x = (a.1, 1) := by
        by_contra h
        simp [sheetInclMat, h] at hxa
      rw [fullLabel_forgetObj, hx]
      simp [fullLabel, freeSheetObj]) bot_le⟩⟩

variable (π) in
/-- The projection onto the sheet `1`, `Res Ind M → M`. -/
def sheetProj (M : AsymptoticObject (scalarHom H) X) : forgetObj (freeSheetObj π M) ⟶ M :=
  AsymptoticObject.transpose (sheetIncl π M)

@[simp]
theorem sheetIncl_val (M : AsymptoticObject (scalarHom H) X) (i : ℕ) :
    (sheetIncl π M).1 i = sheetInclMat π M i :=
  rfl

@[simp]
theorem sheetProj_val (M : AsymptoticObject (scalarHom H) X) (i : ℕ) :
    (sheetProj π M).1 i = (sheetInclMat π M i)ᵀ :=
  rfl

theorem sheetIncl_comp_sheetProj (M : AsymptoticObject (scalarHom H) X) :
    sheetIncl π M ≫ sheetProj π M = 𝟙 M :=
  hom_ext fun i ↦ by
    classical
    ext a' a
    rw [comp_val, sheetIncl_val, sheetProj_val, sheetInclMat_transpose_mul]
    simp only [sheetInclMat, Matrix.of_apply, Equiv.apply_symm_apply, Prod.mk.injEq, and_true,
      id_val, Matrix.one_apply]
    rcases a' with ⟨a', ⟨⟩⟩
    rcases a with ⟨a, ⟨⟩⟩
    by_cases h : a' = a <;> simp [h]

theorem transpose_sheetProj (M : AsymptoticObject (scalarHom H) X) :
    AsymptoticObject.transpose (sheetProj π M) = sheetIncl π M :=
  AsymptoticObject.transpose_transpose _

variable [IsIsometricSMul H X]

/-- Naturality of the inclusion of the sheet `1`. -/
theorem sheetIncl_naturality {M N : AsymptoticObject (scalarHom H) X} (f : M ⟶ N) :
    sheetIncl π M ≫ forgetHom ((AsymptoticObject.freeSheet π).map f) = f ≫ sheetIncl π N :=
  hom_ext fun i ↦ by
    classical
    ext y ⟨a, ⟨⟩⟩
    erw [comp_val, comp_val, sheetIncl_val, sheetIncl_val, mul_sheetInclMat, forgetHom_val,
      Matrix.submatrix_apply, Equiv.apply_symm_apply, freeSheet_map, sheetHom_val,
      Matrix.mul_apply]
    obtain ⟨⟨k, s⟩, hy⟩ : ∃ p, forgetCoord (freeSheetObj π N) i y = p := ⟨_, rfl⟩
    have hy' : forgetCoord ((AsymptoticObject.freeSheet π).obj N) i y = (k, s) := hy
    rw [hy', Fintype.sum_prod_type]
    simp only [sheetInclMat, Matrix.of_apply, hy, sheet_apply, Pi.one_apply, mul_one,
      scalarMatrix, Prod.mk.injEq]
    by_cases hs : s = 1
    · subst hs; simp
    · simp [hs, Ne.symm hs]

/-- Naturality of the projection onto the sheet `1`. -/
theorem sheetProj_naturality {M N : AsymptoticObject (scalarHom H) X} (f : M ⟶ N) :
    forgetHom ((AsymptoticObject.freeSheet π).map f) ≫ sheetProj π N = sheetProj π M ≫ f := by
  have h := congrArg AsymptoticObject.transpose (sheetIncl_naturality (π := π)
    (AsymptoticObject.transpose f))
  erw [AsymptoticObject.transpose_comp, AsymptoticObject.transpose_comp,
    AsymptoticObject.transpose_transpose, ← forgetHom_transpose,
    ← AsymptoticObject.freeSheet_map_transpose, AsymptoticObject.transpose_transpose] at h
  exact h

/-- The `(1, 1)` block of a shifted sum of type `id` is the family at `1` (manuscript (5.3)). -/
theorem sheetIncl_graphSum_sheetProj {M N : AsymptoticObject (scalarHom H) X}
    (a : GraphFamily G (freeSheetObj π M) (freeSheetObj π N))
    (ha : HasGraphType (fun _ ↦ id) a) (i : ℕ) :
    (sheetIncl π M ≫ forgetHom (graphSum _ a ha) ≫ sheetProj π N).1 i =
      Matrix.of fun c b ↦ a i 1 c.1 b.1 := by
  ext c b
  rw [comp_val, comp_val, sheetProj_val, sheetIncl_val, mul_sheetInclMat,
    sheetInclMat_transpose_mul, forgetHom_val, Matrix.submatrix_apply, Equiv.apply_symm_apply,
    Equiv.apply_symm_apply, graphSum_id_apply]
  simp

end SheetOne

/-! ### Block matrices on `Res Ind M` -/

section Blocks

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X]

/-- The matrix of `Res` with the block `b s' s` from the sheet `s` to the sheet `s'`. -/
def blockMat {M N : AsymptoticObject π X} (b : ∀ i, G i → G i → Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ)
    (i : ℕ) : Matrix (Fin ((forgetObj N).rank i) × Unit) (Fin ((forgetObj M).rank i) × Unit) ℚ :=
  Matrix.of fun x y ↦ b i (forgetCoord N i x).2 (forgetCoord M i y).2 (forgetCoord N i x).1
    (forgetCoord M i y).1

variable {M N P : AsymptoticObject π X}

omit [PseudoEMetricSpace X] in
@[simp]
theorem blockMat_apply (b : ∀ i, G i → G i → Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ) (i : ℕ)
    (x y) : blockMat b i x y = b i (forgetCoord N i x).2 (forgetCoord M i y).2
      (forgetCoord N i x).1 (forgetCoord M i y).1 :=
  rfl

omit [PseudoEMetricSpace X] in
theorem blockMat_add (b b' : ∀ i, G i → G i → Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ)
    (i : ℕ) : blockMat b i + blockMat b' i = blockMat (fun i s' s ↦ b i s' s + b' i s' s) i := by
  ext; simp

omit [PseudoEMetricSpace X] in
theorem blockMat_sub (b b' : ∀ i, G i → G i → Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ)
    (i : ℕ) : blockMat b i - blockMat b' i = blockMat (fun i s' s ↦ b i s' s - b' i s' s) i := by
  ext; simp

/-- `Res` of a shifted sum of type `id` is the block matrix `(s', s) ↦ a_{s'⁻¹ s}` (5.3). -/
theorem forgetHom_graphSum [IsIsometricSMul H X] (a : GraphFamily G M N)
    (ha : HasGraphType (fun _ ↦ id) a) (i : ℕ) :
    (forgetHom (graphSum _ a ha)).1 i = blockMat (fun i s' s ↦ a i (s'⁻¹ * s)) i := by
  ext x y
  rw [forgetHom_val, Matrix.submatrix_apply, graphSum_id_apply, blockMat_apply]

omit [∀ i, Fintype (G i)] in
theorem edist_fullLabel_le [IsIsometricSMul H X] {M N : AsymptoticObject π X} (i : ℕ)
    (x : Fin (N.rank i) × G i) (y : Fin (M.rank i) × G i) (u : Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ)
    (h : u x.1 y.1 ≠ 0) :
    edist (N.fullLabel i x) (M.fullLabel i y) ≤
      graphProp (π i (x.2⁻¹ * y.2)) u (M.label i) (N.label i) := by
  have e : M.fullLabel i y = π i x.2 • (π i (x.2⁻¹ * y.2) • M.label i y.1) := by
    rw [smul_smul, ← map_mul, mul_inv_cancel_left]; rfl
  rw [e, fullLabel, edist_smul_left]
  exact edist_le_graphProp h

/-- A uniform family of types `(g, h) ↦ gh`, placed in the block `(g⁻¹, h)`, is controlled after
forgetting the action (the homotopy of (5.6), `vu ≃ E`). -/
theorem isControlled_blockMat [IsIsometricSMul H X] (b : GraphFamily (fun i ↦ G i × G i) M N)
    (hb : HasGraphType (fun _ p ↦ p.1 * p.2) b) (c : ℕ → ℚ) :
    IsControlled (forgetObj M) (forgetObj N)
      (blockMat (M := M) (N := N) fun i s' s ↦ c i • b i (s'⁻¹, s)) := by
  refine ⟨fun _ ↦ isEquivariant_unit _, tendsto_zero_of_le hb fun i ↦ prop_le_iff.mpr ?_⟩
  intro x y hxy
  have hb' : b i ((forgetCoord N i x).2⁻¹, (forgetCoord M i y).2) (forgetCoord N i x).1
      (forgetCoord M i y).1 ≠ 0 := by
    rw [blockMat_apply, Matrix.smul_apply, smul_eq_mul] at hxy
    exact right_ne_zero_of_mul hxy
  rw [fullLabel_forgetObj, fullLabel_forgetObj]
  exact (edist_fullLabel_le i _ _ _ hb').trans
    (graphProp_le_graphPropSeq (fun _ p ↦ p.1 * p.2) b i
      ((forgetCoord N i x).2⁻¹, (forgetCoord M i y).2))

/-- The block morphism of `isControlled_blockMat`. -/
def blockHom [IsIsometricSMul H X] (b : GraphFamily (fun i ↦ G i × G i) M N)
    (hb : HasGraphType (fun _ p ↦ p.1 * p.2) b) (c : ℕ → ℚ) : forgetObj M ⟶ forgetObj N :=
  ⟨blockMat (M := M) (N := N) fun i s' s ↦ c i • b i (s'⁻¹, s), isControlled_blockMat b hb c⟩

variable {M₀ N₀ P₀ : AsymptoticObject (scalarHom H) X} [IsIsometricSMul H X]

theorem blockMat_mul_freeSheet
    (b : ∀ i, G i → G i →
      Matrix (Fin ((freeSheetObj π P₀).rank i)) (Fin ((freeSheetObj π N₀).rank i)) ℚ)
    (f : M₀ ⟶ N₀) (i : ℕ) :
    blockMat (M := freeSheetObj π N₀) (N := freeSheetObj π P₀) b i *
        (forgetHom (sheetHom 1 (scalarMatrix π f.1) (isGraphType_scalarMatrix f))).1 i =
      blockMat (M := freeSheetObj π M₀) (N := freeSheetObj π P₀)
        (fun i s' s ↦ b i s' s * scalarMatrix π f.1 i) i := by
  classical
  ext x y
  rw [Matrix.mul_apply, sum_forgetCoord, Fintype.sum_prod_type, Finset.sum_comm]
  simp only [blockMat_apply, Equiv.apply_symm_apply, forgetHom_val, Matrix.submatrix_apply,
    sheetHom_val, Pi.one_apply, sheet_apply, mul_one, mul_ite, mul_zero]
  rw [Finset.sum_eq_single (forgetCoord (freeSheetObj π M₀) i y).2]
  · simp [Matrix.mul_apply]
  · intro t _ ht
    exact Finset.sum_eq_zero fun k _ ↦ ite_eq_right (Ne.symm ht)
  · simp

theorem freeSheet_mul_blockMat
    (b : ∀ i, G i → G i →
      Matrix (Fin ((freeSheetObj π N₀).rank i)) (Fin ((freeSheetObj π M₀).rank i)) ℚ)
    (f : N₀ ⟶ P₀) (i : ℕ) :
    (forgetHom (sheetHom 1 (scalarMatrix π f.1) (isGraphType_scalarMatrix f))).1 i *
        blockMat (M := freeSheetObj π M₀) (N := freeSheetObj π N₀) b i =
      blockMat (M := freeSheetObj π M₀) (N := freeSheetObj π P₀)
        (fun i s' s ↦ scalarMatrix π f.1 i * b i s' s) i := by
  classical
  ext x y
  rw [Matrix.mul_apply, sum_forgetCoord, Fintype.sum_prod_type, Finset.sum_comm]
  simp only [blockMat_apply, Equiv.apply_symm_apply, forgetHom_val, Matrix.submatrix_apply,
    sheetHom_val, Pi.one_apply, sheet_apply, mul_one, ite_mul, zero_mul]
  rw [Finset.sum_eq_single (forgetCoord (freeSheetObj π P₀) i x).2]
  · simp [Matrix.mul_apply]
  · intro t _ ht
    exact Finset.sum_eq_zero fun k _ ↦ ite_eq_right ht
  · simp

/-- The composite `Res(b) ε c η Res(a)` through the sheet `1`: block `(s', s)` is
`c b_{s'⁻¹} a_s` (manuscript (5.6), `vu`). -/
theorem forgetHom_sheetOne_comp
    (a : GraphFamily G (freeSheetObj π M₀) (freeSheetObj π N₀))
    (ha : HasGraphType (fun _ ↦ id) a)
    (b : GraphFamily G (freeSheetObj π N₀) (freeSheetObj π P₀))
    (hb : HasGraphType (fun _ ↦ id) b) (c : ℕ → ℚ) (i : ℕ) :
    (forgetHom (graphSum _ a ha) ≫ sheetProj π N₀ ≫ seqScalar c N₀ ≫ sheetIncl π N₀ ≫
        forgetHom (graphSum _ b hb)).1 i =
      blockMat (fun i s' s ↦ c i • (b i s'⁻¹ * a i s)) i := by
  ext x y
  simp only [← Category.assoc]
  rw [comp_val, comp_val, comp_seqScalar_val, comp_val, Matrix.mul_smul, Matrix.mul_smul,
    Matrix.smul_apply, sheetProj_val, sheetIncl_val, ← Matrix.mul_assoc, Matrix.mul_apply,
    Fintype.sum_prod_type]
  have key : ∀ (p : Fin (N₀.rank i) × Unit),
      ((forgetHom (graphSum _ b hb)).1 i * sheetInclMat π N₀ i) x p =
        (forgetHom (graphSum _ b hb)).1 i x ((forgetCoord (freeSheetObj π N₀) i).symm (p.1, 1)) :=
    fun p ↦ mul_sheetInclMat N₀ i _ x p
  have key' : ∀ (p : Fin (N₀.rank i) × Unit),
      ((sheetInclMat π N₀ i)ᵀ * (forgetHom (graphSum _ a ha)).1 i) p y =
        (forgetHom (graphSum _ a ha)).1 i ((forgetCoord (freeSheetObj π N₀) i).symm (p.1, 1)) y :=
    fun p ↦ sheetInclMat_transpose_mul N₀ i _ y p
  simp only [key, key']
  simp only [forgetHom_graphSum, blockMat_apply,
    Equiv.apply_symm_apply, Finset.univ_unique, Finset.sum_singleton, mul_one, inv_one, one_mul,
    smul_eq_mul, Matrix.mul_apply, Matrix.smul_apply]
  rfl

end Blocks

/-! ### The sheet `1` in the exterior categories -/

section SheetOneExterior

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {Z : Set X} (hZ : ∀ h : H, h • Z = Z)

/-- Free sheets `Ind : ℬ_{1,Z}(X) → ℬ_{G,Z}(X)`. -/
abbrev indQ : exteriorInvCat (scalarHom H) Z ⟶ exteriorInvCat π Z :=
  (freeSheetFiltrationHom (π := π) hZ).quot

/-- Forgetting the action `Res : ℬ_{G,Z}(X) → ℬ_{1,Z}(X)`. -/
abbrev resQ : exteriorInvCat π Z ⟶ exteriorInvCat (scalarHom H) Z :=
  (forgetFiltrationHom π Z).quot

/-- The inclusion of the sheet `1`, `A → Res Ind A`, in `ℬ_{1,Z}(X)`. -/
def sheetInclE (A : exteriorInvCat (scalarHom H) Z) :
    A ⟶ (resQ π).F.obj ((indQ π hZ).F.obj A) :=
  extM Z (sheetIncl π A.as.as)

/-- The projection onto the sheet `1`, `Res Ind A → A`, in `ℬ_{1,Z}(X)`. -/
def sheetProjE (A : exteriorInvCat (scalarHom H) Z) :
    (resQ π).F.obj ((indQ π hZ).F.obj A) ⟶ A :=
  extM Z (sheetProj π A.as.as)

variable {π hZ}

@[reassoc]
theorem sheetInclE_naturality {A B : exteriorInvCat (scalarHom H) Z} (φ : A ⟶ B) :
    sheetInclE π hZ A ≫ (resQ π).F.map ((indQ π hZ).F.map φ) = φ ≫ sheetInclE π hZ B := by
  obtain ⟨f, rfl⟩ := exists_extM φ
  exact (extM_comp _ _).trans ((congrArg (extM Z) (sheetIncl_naturality f)).trans
    (extM_comp _ _).symm)

@[reassoc]
theorem sheetProjE_naturality {A B : exteriorInvCat (scalarHom H) Z} (φ : A ⟶ B) :
    (resQ π).F.map ((indQ π hZ).F.map φ) ≫ sheetProjE π hZ B = sheetProjE π hZ A ≫ φ := by
  obtain ⟨f, rfl⟩ := exists_extM φ
  exact (extM_comp _ _).trans ((congrArg (extM Z) (sheetProj_naturality f)).trans
    (extM_comp _ _).symm)

@[reassoc (attr := simp)]
theorem sheetInclE_comp_sheetProjE (A : exteriorInvCat (scalarHom H) Z) :
    sheetInclE π hZ A ≫ sheetProjE π hZ A = 𝟙 A := by
  erw [sheetInclE, sheetProjE, extM_comp, sheetIncl_comp_sheetProj, extM_id]
  rfl

theorem star_sheetProjE (A : exteriorInvCat (scalarHom H) Z) :
    (exteriorInvCat (scalarHom H) Z).inv.star (sheetProjE π hZ A) = sheetInclE π hZ A := by
  erw [sheetProjE, extM_star, transpose_sheetProj]
  rfl

variable (π hZ)

/-- The inclusion of the sheet `1` of a chain complex, `C → Res Ind C`. -/
@[simps]
def sheetInclC (C : ChainComplex (exteriorInvCat (scalarHom H) Z) ℤ) :
    C ⟶ (resQ π).mapC ((indQ π hZ).mapC C) where
  f r := sheetInclE π hZ (C.X r)
  comm' r r' _ := sheetInclE_naturality (C.d r r')

/-- The projection onto the sheet `1` of a chain complex, `Res Ind C → C`. -/
@[simps]
def sheetProjC (C : ChainComplex (exteriorInvCat (scalarHom H) Z) ℤ) :
    (resQ π).mapC ((indQ π hZ).mapC C) ⟶ C where
  f r := sheetProjE π hZ (C.X r)
  comm' r r' _ := (sheetProjE_naturality (C.d r r')).symm

variable {π hZ}

@[reassoc (attr := simp)]
theorem sheetInclC_comp_sheetProjC (C : ChainComplex (exteriorInvCat (scalarHom H) Z) ℤ) :
    sheetInclC π hZ C ≫ sheetProjC π hZ C = 𝟙 C := by
  ext r
  simp

/-- The form of `Res Ind C` restricted to the sheet `1`: `ε^* Φ = φ η`. -/
theorem dualHom_sheetProjC_comp {C : ChainComplex (exteriorInvCat (scalarHom H) Z) ℤ} {N : ℤ}
    (φ : dualComplex (exteriorInvCat (scalarHom H) Z).inv N C ⟶ C) :
    dualHom _ N (sheetProjC π hZ C) ≫ (resQ π).mapDual ((indQ π hZ).mapDual φ) =
      φ ≫ sheetInclC π hZ C := by
  ext r
  simp only [HomologicalComplex.comp_f, dualHom_f, sheetProjC_f, InvFunctor.mapDual_f,
    sheetInclC_f]
  exact sheetInclE_naturality (φ.f r)

end SheetOneExterior

end HSFormal

end
end

end _Consolidated_006

-- Source: HSFormal.InducedClass
section _Consolidated_007

@[expose] public section

/-!
# The induced class `𝔡` and `Res 𝔡 = [C]` (manuscript §10, (10.1)–(10.4), Lemmas 5.1–5.2)

For `S : cd.SheetData π` (the hypotheses of (★)):

* `Ech`: the averaged projector `E = q⁻¹ ∑_{g ∈ G_i} A_g ⊗ R_{g⁻¹}` (10.2) on `Ind C`, a chain map
  of `ℬ_{G,Z}(T × Sⁿ)` (`Eg_comm`); `idemH : E² ≃ E` with homotopy `q⁻² ∑_{g,h} B̂_{g,h}` and
  `adjH : ΦE ≃ E^*Φ` with homotopy `q⁻¹ ∑_g V̂_g`.  Each equation holds sequencewise by
  `SheetData` (`R0_seq`, `R2_seq`, `R3_seq`); the worst-sequence lemma turns this into uniform
  endpoint estimates, so the shifted sums satisfy the equations (`extM_eq_of_sum_unif`).
* `proj`, `split`, `corner`: Lemma 5.1, the normalized corner `(D, q⁻¹ r Φ r^*)` (10.3) of a
  truncated Balmer–Schlichting splitting, with `q = (|G_i|)_i` (`qG`).
* `rowColumn`: the data (5.6)–(5.7) of Lemma 5.2 after `Res`, with row `u = q Res(E) ε` and column
  `v = η Res(E)` through the sheet `1` (`u_b = A_b`, `v_a = q⁻¹ A_{a⁻¹}`).  `uv`, `uE` and `conj`
  follow formally from `E² ≃ E`, `ΦE ≃ E^*Φ` and `A_1 = 1`; `vu` uses the blocks `q⁻¹ B̂_{s'⁻¹,s}`
  (`vuH`), which are `T`-controlled after forgetting `G`.
* `res_cls_corner`: `Res 𝔡 = [C]` (Lemma 5.2, (5.8)), hence `inducedClass : InducedClass` and the
  weak form `inducedClass_weak` (equality after `push`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric LTheory AsymptoticObject
  AsymptoticCategory Compression
open scoped ENNReal Topology Pointwise

theorem sum_sheet_prod_mul {Γ B A : Type*} [Group Γ] [Fintype Γ] (a : Γ → Matrix B A ℚ) :
    ∑ p : Γ × Γ, sheet (p.1 * p.2) (a (p.1 * p.2)) =
      (Fintype.card Γ : ℚ) • ∑ k, sheet k (a k) := by
  rw [Fintype.sum_prod_type]
  have h : ∀ g : Γ, ∑ h, sheet (g * h) (a (g * h)) = ∑ k, sheet k (a k) := fun g ↦
    Fintype.sum_equiv (Equiv.mulLeft g) _ _ fun _ ↦ rfl
  simp only [h, Finset.sum_const, Finset.card_univ, ← Nat.cast_smul_eq_nsmul ℚ]

section HomotopySucc

variable {V : Type*} [Category V] [Preadditive V]

/-- A homotopy on `ℤ`-indexed chain complexes from its components `k m : K_m ⟶ L_{m+1}`. -/
def homotopyOfSucc {K L : ChainComplex V ℤ} {f g : K ⟶ L} (k : ∀ m, K.X m ⟶ L.X (m + 1))
    (hk : ∀ m, f.f (m + 1) = K.d (m + 1) m ≫ k m + k (m + 1) ≫ L.d (m + 1 + 1) (m + 1) +
      g.f (m + 1)) : Homotopy f g where
  hom i j := if h : i + 1 = j then k i ≫ eqToHom (by rw [h]) else 0
  zero i j hij := dite_eq_right fun h ↦ hij h
  comm i := by
    obtain ⟨m, rfl⟩ : ∃ m, i = m + 1 := ⟨i - 1, by ring⟩
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel (m + 1) m from rfl),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (m + 1 + 1) (m + 1) from rfl), dite_eq_left rfl,
      dite_eq_left rfl]
    simpa only [eqToHom_refl, Category.comp_id] using hk m

end HomotopySucc

namespace ControlData

variable {p : ℕ} {cd : ControlData p} {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* cd.Cp}

namespace SheetData

variable (S : cd.SheetData π)

/-- The scalar based module in degree `r`. -/
abbrev Mo (r : ℤ) : AsymptoticObject (scalarHom cd.Cp) cd.X := (S.toAction.C.C.X r).as.as

/-- Its free sheets `Ind`, (10.1). -/
abbrev Mg (r : ℤ) : AsymptoticObject π cd.X := cd.sheetObj π (S.toAction.C.C.X r)

/-- A controlled representative of the differential `d̂`. -/
def δ (r r' : ℤ) : S.Mo r ⟶ S.Mo r' := repM (S.toAction.C.C.d r r')

/-- A controlled representative of `φ̂`. -/
def Φr (r : ℤ) : S.Mo (cd.N - r) ⟶ S.Mo r := repM (S.toAction.C.φ.f r)

/-- The matrices of `d̂` on the orbit representatives. -/
abbrev Dm (r r' : ℤ) : ScalarFamily (S.Mg r) (S.Mg r') := scalarMatrix π (S.δ r r').1

/-- The matrices of `φ̂` on the orbit representatives. -/
abbrev Pm (r : ℤ) : ScalarFamily (S.Mg (cd.N - r)) (S.Mg r) := scalarMatrix π (S.Φr r).1

theorem CG_d (r r' : ℤ) :
    S.toAction.CG.d r r' = extM cd.Z ((AsymptoticObject.freeSheet π).map (S.δ r r')) := by
  change (cd.ind π).F.map (S.toAction.C.C.d r r') = _
  rw [← extM_repM (S.toAction.C.C.d r r')]
  rfl

theorem ind_d (r r' : ℤ) : (cd.ind π).F.map (S.toAction.C.C.d r r') =
    extM cd.Z ((AsymptoticObject.freeSheet π).map (S.δ r r')) :=
  S.CG_d r r'

theorem φG_f (r : ℤ) :
    S.toAction.φG.f r = extM cd.Z ((AsymptoticObject.freeSheet π).map (S.Φr r)) := by
  change (cd.ind π).F.map (S.toAction.C.φ.f r) = _
  rw [← extM_repM (S.toAction.C.φ.f r)]
  rfl

/-- The normalizing sequence `q = (|G_i|)_i`. -/
def qs (i : ℕ) : ℚ := (Fintype.card (G i) : ℚ)

theorem qs_ne_zero (i : ℕ) : qs (G := G) i ≠ 0 :=
  Nat.cast_ne_zero.mpr Fintype.card_ne_zero

/-- The averaged projector `E_r = q⁻¹ ∑_g A_g ⊗ R_{g⁻¹}` of (10.2) in degree `r`. -/
abbrev Eg (r : ℤ) : S.Mg r ⟶ S.Mg r := graphAverage (S.toAction.A r) (S.toAction.hA r)

theorem Eg_val (r : ℤ) (i : ℕ) :
    (S.Eg r).1 i = ∑ g, sheet g ((qs (G := G) i)⁻¹ • S.toAction.A r i g) :=
  rfl

/-- The residual of `A_g d = d A_g`. -/
def R0 (r r' : ℤ) : GraphFamily G (S.Mg r) (S.Mg r') :=
  fun i g ↦ S.Dm r r' i * S.toAction.A r i g - S.toAction.A r' i g * S.Dm r r' i

theorem R0_seq (r r' : ℤ) (g : ∀ i, G i) :
    Tendsto (fun i ↦ matEd cd.Z (S.R0 r r' i (g i)) ((S.Mg r).label i) ((S.Mg r').label i))
      atTop (𝓝 0) := by
  have h := S.toAction.comm g r r'
  rw [CG_d] at h
  simp only [ControlData.shift] at h
  erw [extM_comp, extM_comp] at h
  refine tendsto_matEd_of_extM_eq (fun h ↦ cd.smul_Z h) h g _ fun i ↦ ?_
  simp only [comp_val, freeSheet_map, sheetHom_val, Pi.one_apply, sheet_mul, one_mul, mul_one,
    ← sheet_sub, R0]

theorem Eg_comm (r r' : ℤ) :
    extM cd.Z (S.Eg r) ≫ S.toAction.CG.d r r' = S.toAction.CG.d r r' ≫ extM cd.Z (S.Eg r') := by
  erw [CG_d, extM_comp, extM_comp]
  refine extM_eq_of_sum_unif (fun h ↦ cd.smul_Z h) (fun _ ↦ id) (S.R0 r r')
    (fun i _ ↦ (qs (G := G) i)⁻¹) (tendsto_iSup_of_forall_seq (S.R0_seq r r')) fun i ↦ ?_
  simp only [comp_val, Eg_val, freeSheet_map, sheetHom_val, Pi.one_apply, Matrix.mul_sum,
    Matrix.sum_mul, sheet_mul, one_mul, mul_one, ← Finset.sum_sub_distrib, ← sheet_sub, R0,
    Matrix.mul_smul, Matrix.smul_mul, smul_sub, id]

/-- The averaged projector `E` of (10.2) as a chain map of `ℬ_{G,Z}(T × Sⁿ)`. -/
def Ech : S.toAction.CG ⟶ S.toAction.CG where
  f r := extM cd.Z (S.Eg r)
  comm' r r' _ := S.Eg_comm r r'

/-- The residual of `A_g A_h ≃ A_{gh}` with the homotopy `B̂_{g,h}`, in degree `m + 1`. -/
def R2 (m : ℤ) : GraphFamily (fun i ↦ G i × G i) (S.Mg (m + 1)) (S.Mg (m + 1)) :=
  fun i p ↦ S.toAction.A (m + 1) i p.1 * S.toAction.A (m + 1) i p.2 -
    (S.B m i p * S.Dm (m + 1) m i + S.Dm (m + 1 + 1) (m + 1) i * S.B (m + 1) i p +
      S.toAction.A (m + 1) i (p.1 * p.2))

theorem R2_seq (m : ℤ) (gh : ∀ i, G i × G i) :
    Tendsto (fun i ↦ matEd cd.Z (S.R2 m i (gh i)) ((S.Mg (m + 1)).label i)
      ((S.Mg (m + 1)).label i)) atTop (𝓝 0) := by
  obtain ⟨H, hH⟩ := S.mul (fun i ↦ (gh i).1) (fun i ↦ (gh i).2)
  have h := HomotopyIdempotent.comm_succ H m
  rw [hH m, hH (m + 1), CG_d, CG_d] at h
  dsimp only [HomologicalComplex.comp_f, SheetAction.act, ControlData.shift] at h
  erw [extM_comp, extM_comp, extM_comp] at h
  erw [extM_add] at h
  refine tendsto_matEd_of_extM_eq (fun h ↦ cd.smul_Z h) h (fun i ↦ (gh i).1 * (gh i).2) _
    fun i ↦ ?_
  erw [add_val, add_val, comp_val, comp_val]
  simp only [comp_val, freeSheet_map, sheetHom_val, Pi.one_apply, Pi.mul_apply,
    sheet_mul, one_mul, mul_one, ← sheet_add, R2, Prod.mk.eta]
  erw [← sheet_add, ← sheet_sub]

theorem Eg_val_prod (r : ℤ) (i : ℕ) :
    (S.Eg r).1 i = ∑ p : G i × G i,
      sheet (p.1 * p.2) (((qs (G := G) i)⁻¹ ^ 2) • S.toAction.A r i (p.1 * p.2)) := by
  rw [sum_sheet_prod_mul (fun k ↦ ((qs (G := G) i)⁻¹ ^ 2) • S.toAction.A r i k), Eg_val,
    Finset.smul_sum]
  refine Finset.sum_congr rfl fun k _ ↦ ?_
  rw [← sheet_smul, smul_smul]
  congr 2
  have := qs_ne_zero (G := G) i
  rw [qs] at this ⊢
  field_simp

theorem Eg_mul_Eg (r : ℤ) (i : ℕ) :
    (S.Eg r).1 i * (S.Eg r).1 i = ∑ p : G i × G i, sheet (p.1 * p.2)
      (((qs (G := G) i)⁻¹ ^ 2) • (S.toAction.A r i p.1 * S.toAction.A r i p.2)) := by
  rw [Eg_val, Matrix.sum_mul, Fintype.sum_prod_type]
  refine Finset.sum_congr rfl fun g _ ↦ ?_
  rw [Matrix.mul_sum]
  refine Finset.sum_congr rfl fun h _ ↦ ?_
  rw [sheet_mul, Matrix.smul_mul, Matrix.mul_smul, smul_smul, pow_two]

/-- The homotopy `q⁻² ∑_{g,h} B̂_{g,h} ⊗ R_{(gh)⁻¹}` of (10.2). -/
abbrev K1 (m : ℤ) : S.Mg m ⟶ S.Mg (m + 1) :=
  graphSum _ _ ((S.hB m).smul fun i _ ↦ (qs (G := G) i)⁻¹ ^ 2)

/-- (10.2): `E² ≃ E` in `ℬ_{G,Z}(T × Sⁿ)`. -/
def idemH : Homotopy (S.Ech ≫ S.Ech) S.Ech :=
  homotopyOfSucc (fun m ↦ extM cd.Z (S.K1 m)) fun m ↦ by
    rw [HomologicalComplex.comp_f, CG_d, CG_d]
    dsimp only [Ech]
    erw [extM_comp, extM_comp, extM_comp]
    erw [extM_add]
    refine extM_eq_of_sum_unif (fun h ↦ cd.smul_Z h) (fun _ p ↦ p.1 * p.2) (S.R2 m)
      (fun i _ ↦ (qs (G := G) i)⁻¹ ^ 2) (tendsto_iSup_of_forall_seq (S.R2_seq m)) fun i ↦ ?_
    erw [comp_val, add_val, add_val, comp_val, comp_val, Eg_mul_Eg, Eg_val_prod, graphSum_val,
      graphSum_val, freeSheet_map, freeSheet_map, sheetHom_val, sheetHom_val, Matrix.sum_mul,
      Matrix.mul_sum, ← Finset.sum_add_distrib, ← Finset.sum_add_distrib,
      ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun p _ ↦ ?_
    simp only [Pi.one_apply, sheet_mul, one_mul, mul_one, ← sheet_add]
    erw [← sheet_add, ← sheet_sub]
    congr 1
    simp only [R2, smul_sub, smul_add, Matrix.smul_mul, Matrix.mul_smul]

/-- The sign `(-1)^{m+1}` of the dual differential. -/
def sg (m : ℤ) : ℚ := (((m + 1).negOnePow : ℤˣ) : ℤ)

/-- The residual of `A_g φ̂ ≃ φ̂ A_{g⁻¹}^*` with the homotopy `V̂_g`, in degree `m + 1`. -/
def R3 (m : ℤ) : GraphFamily G (S.Mg (cd.N - (m + 1))) (S.Mg (m + 1)) :=
  fun i g ↦ S.toAction.A (m + 1) i g * S.Pm (m + 1) i -
    (sg m • (S.V m i g * (S.Dm (cd.N - m) (cd.N - (m + 1)) i)ᵀ) +
      S.Dm (m + 1 + 1) (m + 1) i * S.V (m + 1) i g +
      S.Pm (m + 1) i * (S.toAction.A (cd.N - (m + 1)) i g⁻¹)ᵀ)

theorem R3_seq (m : ℤ) (g : ∀ i, G i) :
    Tendsto (fun i ↦ matEd cd.Z (S.R3 m i (g i)) ((S.Mg (cd.N - (m + 1))).label i)
      ((S.Mg (m + 1)).label i)) atTop (𝓝 0) := by
  obtain ⟨H, hH⟩ := S.adj g
  have h := HomotopyIdempotent.comm_succ H m
  rw [hH m, hH (m + 1)] at h
  simp only [HomologicalComplex.comp_f, CG_d, φG_f, dualHom_f] at h
  dsimp only [SheetAction.act, ControlData.shift] at h
  erw [extM_star, extM_star, extM_units_smul_rat, extM_comp, extM_comp, extM_comp, extM_comp] at h
  erw [extM_add] at h
  refine tendsto_matEd_of_extM_eq (fun h ↦ cd.smul_Z h) h g _ fun i ↦ ?_
  erw [add_val, add_val, comp_val, comp_val, comp_val, smul_val]
  simp only [comp_val, freeSheet_map, sheetHom_val, Pi.one_apply,
    Pi.inv_apply, transpose_val, sheet_transpose, inv_one, inv_inv, sheet_mul, one_mul, mul_one,
    Matrix.mul_smul, ← sheet_smul, ← sheet_add, R3, sg]
  erw [← sheet_add, ← sheet_sub]

/-- The homotopy `q⁻¹ ∑_g V̂_g ⊗ R_{g⁻¹}` of (10.2). -/
abbrev K2 (m : ℤ) : S.Mg (cd.N - m) ⟶ S.Mg (m + 1) :=
  graphSum _ _ ((S.hV m).smul fun i _ ↦ (qs (G := G) i)⁻¹)

theorem dual_part (m : ℤ) (i : ℕ) :
    sheet (1 : G i) (S.Pm (m + 1) i) * ((S.Eg (cd.N - (m + 1))).1 i)ᵀ = ∑ g, sheet g
      ((qs (G := G) i)⁻¹ • (S.Pm (m + 1) i * (S.toAction.A (cd.N - (m + 1)) i g⁻¹)ᵀ)) := by
  rw [Eg_val, Matrix.transpose_sum, Matrix.mul_sum]
  exact Fintype.sum_equiv (Equiv.inv (G i)) _ _ fun g ↦ by
    simp [sheet_transpose, sheet_mul, Matrix.transpose_smul, Matrix.mul_smul, sheet_smul]

/-- (10.2): `ΦE ≃ E^*Φ` in `ℬ_{G,Z}(T × Sⁿ)`. -/
def adjH :
    Homotopy (S.toAction.φG ≫ S.Ech) (dualHom (cd.BG π).inv cd.N S.Ech ≫ S.toAction.φG) :=
  homotopyOfSucc (fun m ↦ extM cd.Z (S.K2 m)) fun m ↦ by
    simp only [HomologicalComplex.comp_f, CG_d, φG_f, dualHom_f]
    dsimp only [Ech]
    erw [extM_star, extM_star, extM_units_smul_rat, extM_comp, extM_comp, extM_comp, extM_comp]
    erw [extM_add]
    refine extM_eq_of_sum_unif (fun h ↦ cd.smul_Z h) (fun _ ↦ id) (S.R3 m)
      (fun i _ ↦ (qs (G := G) i)⁻¹) (tendsto_iSup_of_forall_seq (S.R3_seq m)) fun i ↦ ?_
    erw [comp_val, add_val, add_val, comp_val, comp_val, comp_val, smul_val, transpose_val,
      transpose_val, freeSheet_map, freeSheet_map, freeSheet_map, sheetHom_val, sheetHom_val,
      sheetHom_val, Pi.one_apply, dual_part, Eg_val, graphSum_val,
      graphSum_val, Matrix.sum_mul, Matrix.sum_mul, Matrix.mul_sum, ← Finset.sum_add_distrib,
      ← Finset.sum_add_distrib, ← Finset.sum_sub_distrib]
    refine Finset.sum_congr rfl fun g _ ↦ ?_
    simp only [sheet_transpose, inv_one, Matrix.mul_smul, sheet_mul, one_mul, mul_one, id,
      ← sheet_smul, ← sheet_add]
    erw [← sheet_add, ← sheet_sub]
    congr 1
    simp only [R3, sg, smul_sub, smul_add, Matrix.smul_mul]
    rw [smul_comm ((qs (G := G) i)⁻¹)]

/-- `W = Ind(C, φ̂) = (C ⊗ ℚ[G], Φ)`, (10.1)–(10.2). -/
abbrev W : SymPoincare (cd.BG π).inv cd.N := S.toAction.C.map (cd.ind π)

theorem W_p : S.W.p = 𝟙 _ := by
  rw [SymPoincare.map_p, S.toAction.p_eq]
  exact CategoryTheory.Functor.map_id _ _

/-- The hypotheses of Lemma 5.1 for the averaged projector (10.2). -/
def proj : HomotopyProjector (cd.BG π).inv cd.N S.W where
  E := S.Ech
  E_kar := by rw [W_p, Category.id_comp, Category.comp_id]
  idem := S.idemH
  adj := S.adjH

/-- `q = (|G_i|)_i` on `ℬ_{G,Z}(T × Sⁿ)`. -/
abbrev qG (_ : cd.SheetData π) : CentralUnit (cd.BG π).inv :=
  seqUnit cd.Z (π := π) (qs (G := G)) qs_ne_zero

/-- `q = (|G_i|)_i` on `ℬ_{1,Z}(T × Sⁿ)`. -/
abbrev q1 (_ : cd.SheetData π) : CentralUnit cd.B1.inv :=
  seqUnit cd.Z (π := scalarHom cd.Cp) (qs (G := G)) qs_ne_zero

/-- A truncated Balmer–Schlichting splitting (5.4) of `E`. -/
def split : HomotopySplitting S.proj := S.proj.exists_splitting.choose

theorem split_supp : SupportedIn S.split.e 0 cd.N := S.proj.exists_splitting.choose_spec

/-- The normalized corner `(D, q⁻¹ r Φ r^*)` of (10.3). -/
def corner : SymPoincare (cd.BG π).inv cd.N :=
  HomotopySplitting.corner S.split S.qG S.split_supp

theorem hq (A : cd.BG π) : (cd.res π).F.map (S.qG.inv A) = S.q1.inv ((cd.res π).F.obj A) :=
  congrArg (extM cd.Z) (forgetHom_seqScalar _ _)

/-- `Res E`. -/
abbrev ResE : (cd.res π).mapC S.toAction.CG ⟶ (cd.res π).mapC S.toAction.CG :=
  (cd.res π).mapH S.Ech

/-- The inclusion of the sheet `1`, `η : C → Res Ind C`. -/
abbrev ηC := sheetInclC π (fun h ↦ cd.smul_Z h) S.toAction.C.C

/-- The projection onto the sheet `1`, `ε : Res Ind C → C`. -/
abbrev εC := sheetProjC π (fun h ↦ cd.smul_Z h) S.toAction.C.C

/-- The `(1, 1)` block of `E` is `q⁻¹ A_1 = q⁻¹` (manuscript (5.3) with `A_1 = 1`). -/
theorem ηC_ResE_εC : S.ηC ≫ S.ResE ≫ S.εC = S.q1.symm.chain S.toAction.C.C := by
  ext r
  change extM _ _ ≫ extM _ (forgetHom (S.Eg r)) ≫ extM _ _ = extM _ _
  rw [extM_comp, extM_comp]
  congr 1
  refine hom_ext fun i ↦ ?_
  dsimp only [Eg, graphAverage]
  rw [sheetIncl_graphSum_sheetProj, seqScalar_val]
  ext c b
  rw [Matrix.of_apply, Matrix.smul_apply, Matrix.smul_apply, id_val_scalar_apply,
    S.toAction.A_one]
  rfl

local notation "𝐊" => HomotopyCategory.quotient _ (ComplexShape.down ℤ)

/-- The homotopy of `vu ≃ E` (5.6): the block `(s', s)` is `q⁻¹ B̂_{s'⁻¹, s}`. -/
def Kvu (m : ℤ) : forgetObj (S.Mg m) ⟶ forgetObj (S.Mg (m + 1)) :=
  blockHom (S.B m) (S.hB m) fun i ↦ (qs (G := G) i)⁻¹

theorem Kvu_val (m : ℤ) (i : ℕ) :
    (S.Kvu m).1 i = blockMat (M := S.Mg m) (N := S.Mg (m + 1))
      (fun i s' s ↦ (qs (G := G) i)⁻¹ • S.B m i (s'⁻¹, s)) i :=
  rfl

/-- The row `u = q Res(E) ε` of (5.6), `u_b = A_b`. -/
abbrev u : (cd.res π).mapC S.toAction.CG ⟶ S.toAction.C.C :=
  S.ResE ≫ S.εC ≫ S.q1.chain S.toAction.C.C

/-- The column `v = η Res(E)` of (5.6), `v_a = q⁻¹ A_{a⁻¹}`. -/
abbrev v : S.toAction.C.C ⟶ (cd.res π).mapC S.toAction.CG := S.ηC ≫ S.ResE

theorem kResE_idem : 𝐊.map S.ResE ≫ 𝐊.map S.ResE = 𝐊.map S.ResE := by
  rw [← Functor.map_comp]
  exact HomotopyCategory.eq_of_homotopy _ _ (S.proj.map (cd.res π)).idem

theorem kResE_adj : 𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) =
    𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ) :=
  HomotopyCategory.eq_of_homotopy _ _ (S.proj.map (cd.res π)).adj

theorem Wres_p : (S.W.map (cd.res π)).p = 𝟙 _ := by
  rw [SymPoincare.map_p, W_p]
  exact CategoryTheory.Functor.map_id _ _

theorem kdual_ResE :
    𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ ≫ S.ResE) =
      𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) := by
  calc 𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ ≫ S.ResE)
      = 𝐊.map (dualHom cd.B1.inv cd.N S.ResE) ≫
          𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) := Functor.map_comp _ _ _
    _ = 𝐊.map (dualHom cd.B1.inv cd.N S.ResE) ≫
          𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ) := by rw [kResE_adj]
    _ = 𝐊.map (dualHom cd.B1.inv cd.N (S.ResE ≫ S.ResE)) ≫ 𝐊.map (S.W.map (cd.res π)).φ := by
        rw [dualHom_comp]; simp only [Functor.map_comp, Category.assoc]
    _ = 𝐊.map (dualHom cd.B1.inv cd.N S.ResE) ≫ 𝐊.map (S.W.map (cd.res π)).φ := by
        rw [kmap_dualHom, kmap_dualHom, Functor.map_comp, kResE_idem]
    _ = 𝐊.map ((S.W.map (cd.res π)).φ ≫ S.ResE) := by rw [← Functor.map_comp, kResE_adj]

theorem vu_residual (m : ℤ) (i : ℕ) :
    (forgetHom (S.Eg (m + 1)) ≫ sheetProj π (S.Mo (m + 1)) ≫ seqScalar (qs (G := G)) (S.Mo (m + 1)) ≫
        sheetIncl π (S.Mo (m + 1)) ≫ forgetHom (S.Eg (m + 1))).1 i -
      ((forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1) m)) ≫ S.Kvu m :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        (S.Kvu (m + 1) ≫ forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1 + 1) (m + 1))) :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        forgetHom (S.Eg (m + 1))).1 i =
      blockMat (M := S.Mg (m + 1)) (N := S.Mg (m + 1))
        (fun i s' s ↦ (qs (G := G) i)⁻¹ • S.R2 m i (s'⁻¹, s)) i := by
  dsimp only [Eg, graphAverage]
  rw [forgetHom_sheetOne_comp, add_val, add_val, comp_val, comp_val, Kvu_val, Kvu_val,
    freeSheet_map, freeSheet_map, blockMat_mul_freeSheet, freeSheet_mul_blockMat,
    forgetHom_graphSum, blockMat_add, blockMat_add, blockMat_sub]
  congr 1
  funext i s' s
  have hq := qs_ne_zero (G := G) i
  simp only [R2, Matrix.smul_mul, Matrix.mul_smul, smul_smul, smul_sub, smul_add]
  simp only [qs] at hq ⊢
  rw [show (Fintype.card (G i) : ℚ) * ((Fintype.card (G i) : ℚ)⁻¹ * (Fintype.card (G i) : ℚ)⁻¹) =
    (Fintype.card (G i) : ℚ)⁻¹ by field_simp]

theorem vu_eq (m : ℤ) :
    extM cd.Z (forgetHom (S.Eg (m + 1)) ≫ sheetProj π (S.Mo (m + 1)) ≫
        seqScalar (qs (G := G)) (S.Mo (m + 1)) ≫ sheetIncl π (S.Mo (m + 1)) ≫
          forgetHom (S.Eg (m + 1))) =
      extM cd.Z ((forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1) m)) ≫ S.Kvu m :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        (S.Kvu (m + 1) ≫ forgetHom ((AsymptoticObject.freeSheet π).map (S.δ (m + 1 + 1) (m + 1))) :
          forgetObj (S.Mg (m + 1)) ⟶ forgetObj (S.Mg (m + 1))) +
        forgetHom (S.Eg (m + 1))) := by
  refine extM_eq_of_forget_entries (r := fun i ↦ ⨆ p, matEd cd.Z (S.R2 m i p)
    ((S.Mg (m + 1)).label i) ((S.Mg (m + 1)).label i)) (tendsto_iSup_of_forall_seq (S.R2_seq m))
    fun i x y hxy ↦ ?_
  rw [S.vu_residual m i, blockMat_apply, Matrix.smul_apply, smul_eq_mul] at hxy
  have h := infEDist_le_matEd (Z := cd.Z) (source := (S.Mg (m + 1)).label i)
    (target := (S.Mg (m + 1)).label i) (right_ne_zero_of_mul hxy)
  simp only [fullLabel, infEDist_smul_of_invariant (fun h ↦ cd.smul_Z h)]
  exact ⟨h.1.trans (le_iSup_of_le _ le_rfl), h.2.trans (le_iSup_of_le _ le_rfl)⟩

theorem res_map_extM {M N : AsymptoticObject π cd.X} (f : M ⟶ N) :
    (cd.res π).F.map (extM cd.Z f) = extM cd.Z (forgetHom f) :=
  rfl

/-- `vu ≃ E` (5.6) after forgetting the action, with the homotopy `Kvu`. -/
def vuH : Homotopy (S.u ≫ S.v) (S.proj.map (cd.res π)).E :=
  homotopyOfSucc (fun m ↦ extM cd.Z (S.Kvu m)) fun m ↦ by
    simp only [HomologicalComplex.comp_f, Functor.mapHomologicalComplex_obj_d,
      Functor.mapHomologicalComplex_map_f, HomotopyProjector.map_E, CentralUnit.chain_f, seqUnit_hom]
    dsimp only [proj, Ech, sheetInclE, sheetProjE]
    erw [ind_d, ind_d, res_map_extM, res_map_extM, res_map_extM, sheetProjC_f, sheetInclC_f]
    dsimp only [sheetInclE, sheetProjE]
    repeat erw [extM_comp]
    erw [extM_add]
    refine Eq.trans ?_ (S.vu_eq m)
    congr 1
    erw [Category.assoc, Category.assoc]; rfl

/-- **Lemma 5.2, (5.6)–(5.7)** for the averaged projector, after forgetting the action. -/
def rowColumn : RowColumn cd.B1.inv cd.N (S.proj.map (cd.res π)) S.toAction.C S.q1 where
  u := S.u
  v := S.v
  u_kar := by rw [Wres_p, S.toAction.p_eq, Category.id_comp, Category.comp_id]
  v_kar := by rw [Wres_p, S.toAction.p_eq, Category.id_comp, Category.comp_id]
  uv := HomotopyCategory.homotopyOfEq _ _ (by
    rw [S.toAction.p_eq]
    calc 𝐊.map (S.v ≫ S.u) = 𝐊.map S.ηC ≫ (𝐊.map S.ResE ≫ 𝐊.map S.ResE) ≫
          𝐊.map (S.εC ≫ S.q1.chain S.toAction.C.C) := by
          simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map ((S.ηC ≫ S.ResE ≫ S.εC) ≫ S.q1.chain S.toAction.C.C) := by
          erw [kResE_idem]; simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map (𝟙 _) := by rw [ηC_ResE_εC, CentralUnit.symm_chain_chain])
  vu := S.vuH
  uE := HomotopyCategory.homotopyOfEq _ _ (by
    calc 𝐊.map (S.ResE ≫ S.u) = (𝐊.map S.ResE ≫ 𝐊.map S.ResE) ≫
          𝐊.map (S.εC ≫ S.q1.chain S.toAction.C.C) := by
          simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map S.u := by rw [kResE_idem]; simp only [Functor.map_comp])
  conj := HomotopyCategory.homotopyOfEq _ _ (by
    have hε := dualHom_sheetProjC_comp (π := π) (hZ := fun h ↦ cd.smul_Z h) (N := cd.N)
      S.toAction.C.φ
    calc 𝐊.map (dualHom cd.B1.inv cd.N S.u ≫ (S.W.map (cd.res π)).φ ≫ S.u)
        = 𝐊.map (S.q1.chain _ ≫ dualHom cd.B1.inv cd.N S.εC) ≫
            𝐊.map (dualHom cd.B1.inv cd.N S.ResE ≫ (S.W.map (cd.res π)).φ ≫ S.ResE) ≫
            𝐊.map (S.εC ≫ S.q1.chain S.toAction.C.C) := by
          simp only [u, dualHom_comp, CentralUnit.dualHom_chain, Functor.map_comp,
            Category.assoc]
      _ = 𝐊.map (S.q1.chain _ ≫ (dualHom cd.B1.inv cd.N S.εC ≫ (S.W.map (cd.res π)).φ) ≫
            S.ResE ≫ S.εC ≫ S.q1.chain S.toAction.C.C) := by
          erw [kdual_ResE]; simp only [Functor.map_comp, Category.assoc]
      _ = 𝐊.map (S.q1.chain _ ≫ S.toAction.C.φ ≫ (S.ηC ≫ S.ResE ≫ S.εC) ≫
            S.q1.chain S.toAction.C.C) := by
          erw [hε]; simp only [Category.assoc]
      _ = 𝐊.map (S.toAction.C.φ ≫ S.q1.chain S.toAction.C.C) := by
          rw [ηC_ResE_εC, CentralUnit.symm_chain_chain, Category.comp_id,
            CentralUnit.chain_comp])

/-- **(10.3)–(10.4)**: `Res 𝔡 = [C]` already over `T × Sⁿ`, by Lemma 5.2 (5.8). -/
theorem res_cls_corner : Lconc.map (cd.res π) (Lconc.cls S.corner) = Lconc.cls S.toAction.C := by
  rw [Lconc.map_cls, corner, S.split.corner_map (cd.res π) S.qG S.q1 S.hq S.split_supp]
  exact Lconc.cls_eq_of_isometry (S.rowColumn.lemma_5_2 _ _)

/-- The corner class `𝔡 ∈ Lconc_N(ℬ_{G,Z}(T × Sⁿ))` of (10.3) with `Res 𝔡 = [C]`. -/
theorem exists_induced :
    ∃ 𝔡 : Lconc (cd.BG π) cd.N, Lconc.map (cd.res π) 𝔡 = Lconc.cls S.toAction.C :=
  ⟨_, S.res_cls_corner⟩

end SheetData

end ControlData

/-- **S4–S6** (Lemmas 5.1–5.2, (10.1)–(10.4)): the step `InducedClass` of `Assembly`. -/
theorem inducedClass : InducedClass :=
  fun _ _ _ _ S ↦ S.exists_induced

/-- The weak form of `InducedClass` used by (★): equality after forgetting `T` as well. -/
theorem inducedClass_weak (p : ℕ) [Fact p.Prime] (cd : ControlData p) (Γ : TailGroups p cd.Cp)
    (S : cd.SheetData Γ.π) :
    ∃ 𝔡 : Lconc (cd.BG Γ.π) cd.N,
      Lconc.map (cd.res Γ.π ≫ cd.push) 𝔡 = Lconc.map cd.push (Lconc.cls S.toAction.C) := by
  obtain ⟨𝔡, h⟩ := S.exists_induced
  exact ⟨𝔡, by rw [Lconc.map_comp, AddMonoidHom.comp_apply, h]⟩

end HSFormal

end
end

end _Consolidated_007
