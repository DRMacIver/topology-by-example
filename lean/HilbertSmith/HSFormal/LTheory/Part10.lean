/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.LTheory.Part03
public import HSFormal.LTheory.Part04
public import HSFormal.LTheory.Part05
public import HSFormal.LTheory.Part06
public import HSFormal.LTheory.Part09

/-!
# `HSFormal.LTheory.Part10`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.LTheory.Model.LiftingPairAux
section _Consolidated_001

@[expose] public section

/-!
# Lifting pairs: technical lemmas (lower L-theory model, module 16)

Auxiliary results for `Model/LiftingPair.lean`, for a Karoubi filtration `F : U ⊂ A`.

* `exists_quotPoincare_of_supportedIn`: `exists_quotPoincare` (LiftComplex) for free complexes
  concentrated in `[lo, M]` (`0 ≤ lo`), with the lift's idempotent the degree truncation.
* `SymPair.transportBdRelHomotopy`: for `SymPair.transportBd` along `e`, `c^* Ψ' ≃ Ψ` with
  `c = g ⊕ p_D : Cone(g j) ⟶ Cone(j)` (`transportRelDualityHomotopy`).
* `InvFunctor.mapDual_*`, `mapDualHomotopy`; `SymPair.mapDual_Ψ_eq`: in `A/U` the relative duality
  map of a pair with boundary in `U` is `[inr]^* ∘ (toQuot).φ`.
* `SymComplex.bdTransport` (with `bdTBd`, `bdTδφ`, `bdTRelHomotopy`): **Ranicki's boundary pair
  `(∂C ⟶ C^{N+1-*}, (0, ∂φ))` transported along any Kar equivalence `e : (∂C, p_∂) ≃ (C', p')`**
  with `(C', p')` in `[0, N]`, as a `SymPair`; unlike `boundaryPair` it only needs `C` in
  `[0, N+1]` (`∂C` itself lives in `[-1, N+1]`).  The proofs follow `SymPair.transportBd`
  (Transport) with the boundary pair's data.
* `SymComplex.exists_trunc` (`exists_truncLo`, `exists_truncHi`): if the bottom differential of
  `∂C` splits (`p₀ (a φ₀ + b d) p₀ = p₀`), then `(∂C, p_∂)` is Kar-equivalent to `(∂C, q)` with
  `q` concentrated in `[0, N]`: an explicit homotopy `s₀ : Cone(φ)_0 ⟶ Cone(φ)_1` cuts the bottom
  (`truncLo`), and Poincaré duality of `∂φ` with `KarHtpyEquiv.trunc` cuts the top.
* `QuotPoincare.flat`, `exists_flat`: **compression of degree `0` of a lift** by `1 - ε`
  (`ε ∈ I_U` idempotent): `C♭ = (C, p d q)`, `φ♭ = τ φ τ^*` for the chain map `τ = q`; its image is
  strictly isometric to that of `L` (`flatIso`), and for `ε` killing the lifted Poincaré defect
  `u = ψ̃ φ₀ - h̃ d - 1` the bottom of `∂C♭` splits.
* `ContractibleMod.of_karHtpyEquiv`, `SymComplex.exists_sub_of_trunc`: the truncated boundary has a
  Kar(U) model (domination + BS01, `SymPoincare.exists_sub`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber LiftComplex

noncomputable section

attribute [local implicit_reducible] SymPair.map

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A}

/-! ### Lifts concentrated in `[lo, M]` -/

/-- **Honest strict lift of a free Poincaré complex concentrated in `[lo, M]`** (the variant of
`exists_quotPoincare` with a lower bound `lo ≥ 0`): if `P.p = 1` on `[lo, M]` and `0` outside,
`P` is strictly isometric to the image of a `QuotPoincare` whose idempotent is the degree
truncation onto `[lo, M]`. -/
theorem exists_quotPoincare_of_supportedIn {M : ℤ} (lo : ℤ) (hlo : 0 ≤ lo)
    (P : SymPoincare F.quot.inv M) (hp : ∀ r, lo ≤ r → r ≤ M → P.p.f r = 𝟙 _)
    (hs : SupportedIn P.p lo M) :
    ∃ L : F.QuotPoincare M, SupportedIn L.p lo M ∧ (∀ r, lo ≤ r → r ≤ M → L.p.f r = 𝟙 _) ∧
      Nonempty (SymPoincare.HomotopyIsometry L.toQuot P) := by
  have hp0 : ∀ r, ¬ (lo ≤ r ∧ r ≤ M) → P.p.f r = 0 := fun r h ↦ hs r (by omega)
  obtain ⟨C'', φ'', e, hsym, hconj, hd, hφ0⟩ := F.exists_strictLift (karTrunc P.p P.p_idem)
    (dualHom F.quot.inv M (karTruncTo P.p P.p_idem) ≫ P.φ ≫ karTruncTo P.p P.p_idem)
    (P.symm.conj (karTruncTo P.p P.p_idem)) M
    (fun i k h ↦ by rw [karTrunc_d, hp0 i (by omega), zero_comp])
  have hd' : ∀ i k, ¬ (lo ≤ i ∧ i ≤ M ∧ lo ≤ k ∧ k ≤ M) → C''.d i k = 0 := fun i k h ↦ hd i k (by
    rw [karTrunc_d]
    by_cases hi : lo ≤ i ∧ i ≤ M
    · rw [P.p.comm, hp0 k (by omega), comp_zero]
    · rw [hp0 i hi, zero_comp])
  set τ := degTrunc C'' lo M hd'
  have hkar : dualHom A.inv M τ ≫ φ'' ≫ τ = φ'' := by
    ext r
    simp only [comp_f, dualHom_f]
    by_cases h : (lo ≤ r ∧ r ≤ M) ∧ (lo ≤ M - r ∧ M - r ≤ M)
    · rw [degTrunc_f_of_mem hd' h.1, degTrunc_f_of_mem hd' h.2]
      erw [A.inv.star_id]
      rw [id_comp, comp_id]
    · rw [hφ0 r, zero_comp, comp_zero]
      simp only [comp_f, dualHom_f, karTruncTo_f]
      rcases not_and_or.mp h with h | h
      · rw [hp0 r h, comp_zero, comp_zero]
      · rw [hp0 (M - r) h, StrictInvolution.star_zero, zero_comp]
  have hτ : ∀ r, F.proj.F.map (τ.f r) = if lo ≤ r ∧ r ≤ M then 𝟙 _ else 0 := fun r ↦ by
    by_cases h : lo ≤ r ∧ r ≤ M
    · rw [degTrunc_f_of_mem hd' h, ite_eq_left h, CategoryTheory.Functor.map_id]
    · rw [degTrunc_f_of_not_mem hd' h, ite_eq_right h, Functor.map_zero]
  have hfg : (e.hom ≫ karTruncFrom P.p P.p_idem) ≫ karTruncTo P.p P.p_idem ≫ e.inv =
      F.projF.mapH τ := by
    ext r
    simp only [comp_f, karTruncFrom_f, karTruncTo_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, hτ]
    split_ifs with h
    · rw [hp r h.1 h.2]; erw [comp_id, id_comp]; exact iso_hom_inv_f e r
    · rw [hp0 r h]; simp
  have hgf : (karTruncTo P.p P.p_idem ≫ e.inv) ≫ e.hom ≫ karTruncFrom P.p P.p_idem = P.p := by
    ext r; simp
  have hpf : F.projF.mapH τ ≫ e.hom ≫ karTruncFrom P.p P.p_idem =
      e.hom ≫ karTruncFrom P.p P.p_idem := by
    ext r
    simp only [comp_f, karTruncFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, hτ]
    split_ifs with h
    · erw [id_comp]
    · rw [hp0 r h]; simp
  have hgp : P.p ≫ karTruncTo P.p P.p_idem ≫ e.inv = karTruncTo P.p P.p_idem ≫ e.inv := by
    ext r; simp [reassoc_of% f_idem P.p P.p_idem]
  have hconj' : dualHom F.quot.inv M (e.hom ≫ karTruncFrom P.p P.p_idem) ≫
      F.projF.mapDual φ'' ≫ e.hom ≫ karTruncFrom P.p P.p_idem = P.φ := by
    rw [dualHom_comp]
    simp only [assoc]
    rw [reassoc_of% hconj, karTruncTo_comp_from, ← assoc (dualHom _ M (karTruncFrom P.p P.p_idem)),
      ← dualHom_comp, karTruncTo_comp_from, P.φ_kar]
  let L : F.QuotPoincare M :=
    { C := C''
      p := τ
      p_idem := degTrunc_idem hd'
      support := (supportedIn_degTrunc hd').mono hlo le_rfl
      φ := φ''
      φ_kar := hkar
      symm := hsym
      poincare := isPoincare_of_strict P (F.projF.mapDual_kar hkar) _ _ hfg hgf hpf hconj' }
  exact ⟨L, supportedIn_degTrunc hd', fun r h h' ↦ degTrunc_f_of_mem hd' ⟨h, h'⟩,
    ⟨strictIsometry (Q := L.toQuot) _ _ hfg hgf hpf hgp hconj'⟩⟩

end KaroubiFiltration

/-! ### Relative duality of a transported pair -/

namespace SymPair

section TransportBdRel

variable {V : Type*} [Category V] [Preadditive V] [Linear ℚ V] [HasFiniteBiproducts V]
  [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ} (X : SymPair J N)
  {C' : ChainComplex V ℤ} {p' : C' ⟶ C'} (e : KarHtpyEquiv X.bd.p p')

/-- The cone map `g ⊕ p_D : Cone(g j) ⟶ Cone(j)` of a boundary transport. -/
abbrev transportBdCone : cone (e.g ≫ X.j) ⟶ cone X.j :=
  coneMap e.g X.pD (by simp : e.g ≫ X.j = (e.g ≫ X.j) ≫ X.pD)

/-- **`c^* Ψ' ≃ Ψ`** for the transport `X'` of `X` along a boundary equivalence `e`
(`c = g ⊕ p_D`): the relative duality maps agree up to the homotopy of
`transportRelDualityHomotopy`. -/
def transportBdRelHomotopy (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) :
    Homotopy (dualHom J (N + 1) (X.transportBdCone e) ≫ (X.transportBd e hp' hs).Ψ) X.Ψ := by
  have hl (r r' : ℤ) : (dualHom J N X.pD).f r ≫ (X.transportBdδφ e).hom r r' =
      (X.transportBdδφ e).hom r r' := by
    conv_lhs => rw [← X.transportBdδφ_kar e]
    rw [← assoc, ← comp_f, ← dualHom_comp, X.pD_idem, X.transportBdδφ_kar]
  have hid : dualHom J (N + 1) (X.transportBdCone e) ≫ relDuality (X.transportBdδφ e) =
      relDuality (X.transportBdδφ₀ e) := by
    ext r
    simp [star_coneMap_f (by simp : e.g ≫ X.j = (e.g ≫ X.j) ≫ X.pD) _ _ (down_rel_sub N r),
      star_comp_relTop _ hl]
    rfl
  exact (Homotopy.ofEq hid).trans
    (transportRelDualityHomotopy (X.bdW e) (X.transportBdδφ₀ e) X.δφ fun _ _ ↦ rfl)

end TransportBdRel

@[reassoc (attr := simp)]
lemma inr_comp_transportBdCone {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
    {J : StrictInvolution V} {N : ℤ} (X : SymPair J N) {C' : ChainComplex V ℤ} {p' : C' ⟶ C'}
    (e : KarHtpyEquiv X.bd.p p') : inr (e.g ≫ X.j) ≫ X.transportBdCone e = X.pD ≫ inr X.j := by
  ext i; simp

end SymPair

/-! ### Duality-preserving functors and `mapDual` -/

namespace InvFunctor

variable {V W : Type*} [Category V] [Preadditive V] [Category W] [Preadditive W]
  {J : StrictInvolution V} {J' : StrictInvolution W} (Φ : InvFunctor J J') {N : ℤ}

lemma mapDual_dualHom_comp {C C' D : ChainComplex V ℤ} (g : C ⟶ C')
    (ψ : dualComplex J N C ⟶ D) :
    Φ.mapDual (dualHom J N g ≫ ψ) = dualHom J' N (Φ.mapH g) ≫ Φ.mapDual ψ := by
  ext r; simp [Φ.map_star]

lemma mapDual_comp {C D D' : ChainComplex V ℤ} (ψ : dualComplex J N C ⟶ D) (g : D ⟶ D') :
    Φ.mapDual (ψ ≫ g) = Φ.mapDual ψ ≫ Φ.mapH g := by
  ext r; simp

lemma mapDual_units_smul {C D : ChainComplex V ℤ} (u : ℤˣ) (ψ : dualComplex J N C ⟶ D) :
    Φ.mapDual (u • ψ) = u • Φ.mapDual ψ := by
  ext r; simp

lemma mapDual_neg {C D : ChainComplex V ℤ} (ψ : dualComplex J N C ⟶ D) :
    Φ.mapDual (-ψ) = -Φ.mapDual ψ := by
  ext r; simp

/-- `Φ.mapDual` respects homotopies. -/
def mapDualHomotopy {C D : ChainComplex V ℤ} {ψ ψ' : dualComplex J N C ⟶ D}
    (H : Homotopy ψ ψ') : Homotopy (Φ.mapDual ψ) (Φ.mapDual ψ') :=
  homotopyCongr ((Φ.F.mapHomotopy H).compLeft (Φ.mapDualIso N C).inv) (Φ.mapDual_eq ψ).symm
    (Φ.mapDual_eq ψ').symm

end InvFunctor

namespace SymPair

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- In `A/U` the relative duality map of a pair with boundary in `U` factors through the top
structure of `toQuot`: `[Ψ] = [inr]^* ∘ (toQuot).φ`. -/
lemma mapDual_Ψ_eq (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    F.projF.mapDual X.Ψ =
      dualHom F.quot.inv (N + 1) (F.projF.mapH (inr X.j)) ≫ (X.toQuot F hU).φ := by
  have hZ : ∀ r, IsZero ((X.map F.projF).bd.C.X r) := fun r ↦ F.isZero_proj_obj (hU r)
  rw [← F.projF.dualHom_coneComparison_comp_relDuality X.δφ]
  have h2 := (X.map F.projF).relDuality_eq_of_isZero hZ
  rw [show relDuality (F.projF.mapRel X.δφ) = relDuality (X.map F.projF).δφ from rfl, h2,
    ← assoc, ← dualHom_comp]
  congr 2
  ext i; simp
  exact F.projF.inrX_coneComparison_f X.j i

end SymPair

/-- A Kar equivalence `f` carrying `φ_P` to `φ_Q` up to homotopy is a homotopy isometry. -/
lemma SymPoincare.HomotopyIsometry.nonempty_of_conj {V : Type*} [Category V] [Preadditive V]
    {J : StrictInvolution V} {M : ℤ} {P Q : SymPoincare J M} (f : P.C ⟶ Q.C)
    (hf : P.p ≫ f ≫ Q.p = f) (he : IsKarEquiv P.p Q.p f)
    (H : Homotopy (dualHom J M f ≫ P.φ ≫ f) Q.φ) :
    Nonempty (SymPoincare.HomotopyIsometry P Q) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := he
  exact ⟨⟨f, g, hf, hg, H₂, H₁, H⟩⟩

namespace SymComplex

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {J : StrictInvolution V} {N : ℤ} (X : SymComplex J (N + 1))

/-- `π ∘ inr = -φ` on `Cone(j)`, `j : ∂C ⟶ C^{N+1-*}`. -/
@[reassoc (attr := simp)]
lemma inr_comp_coneπ : inr X.bdJ ≫ X.coneπ = -X.φ := by
  ext s; simp

end SymComplex

/-- A homotopy isometry from an equality. -/
def SymPoincare.HomotopyIsometry.ofEq' {V : Type*} [Category V] [Preadditive V]
    {J : StrictInvolution V} {M : ℤ} {P Q : SymPoincare J M} (h : P = Q) :
    SymPoincare.HomotopyIsometry P Q :=
  h ▸ .refl P


/-! ### Transport of Ranicki's boundary pair without support hypotheses -/

namespace SymComplex

@[reassoc (attr := simp)]
lemma bdJ_comp_dualHom_p {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
    {J : StrictInvolution V} {N : ℤ} (X : SymComplex J (N + 1)) :
    X.bdJ ≫ dualHom J (N + 1) X.p = X.bdJ := by
  conv_lhs => rw [← X.bdJ_kar]
  rw [assoc, assoc, X.dualHom_p_idem, X.bdJ_kar]

section BdTransport

variable {V : Type*} [Category V] [Preadditive V] [Linear ℚ V] [HasFiniteBiproducts V]
  [HasBinaryBiproducts V] {J : StrictInvolution V} {N : ℤ} (X : SymComplex J (N + 1))
  {C' : ChainComplex V ℤ} {p' : C' ⟶ C'} (e : KarHtpyEquiv X.bdP p')

/-- The Kar homotopy `(gf) ∂φ (gf)^* ≃ ∂φ` on `∂C`, before symmetrization. -/
def bdTW₀ : Homotopy (dualHom J N (e.f ≫ e.g) ≫ X.bdφ ≫ e.f ≫ e.g) X.bdφ :=
  karHomotopy (p := dualHom J N X.bdP) (q := X.bdP)
    (homotopyCongr (conjHomotopy e.fg (Homotopy.refl X.bdφ)) rfl X.bdφ_kar)
    (by simp only [assoc, e.gp]; rw [← assoc (dualHom J N X.bdP), ← dualHom_comp, assoc, e.gp])
    X.bdφ_kar

omit [Linear ℚ V] [HasFiniteBiproducts V] in
lemma bdTW₀_kar (r r' : ℤ) : (dualHom J N X.bdP).f r ≫ (X.bdTW₀ e).hom r r' ≫ X.bdP.f r' =
    (X.bdTW₀ e).hom r r' := by
  have h₁ : X.bdP.f r' ≫ X.bdP.f r' = X.bdP.f r' := idem_f X.bdP_idem r'
  have h₂ : (dualHom J N X.bdP).f r ≫ (dualHom J N X.bdP).f r = (dualHom J N X.bdP).f r :=
    idem_f (dualHom_idem X.bdP_idem) r
  have e₀ : (X.bdTW₀ e).hom r r' = (dualHom J N X.bdP).f r ≫
      (conjHomotopy e.fg (Homotopy.refl X.bdφ)).hom r r' ≫ X.bdP.f r' := rfl
  rw [e₀, assoc, assoc, h₁, ← assoc, h₂]

/-- The symmetrized Kar homotopy `W : (gf) ∂φ (gf)^* ≃ ∂φ`. -/
def bdTW : Homotopy (dualHom J N (e.f ≫ e.g) ≫ X.bdφ ≫ e.f ≫ e.g) X.bdφ :=
  symmHomotopy (X.bdφ_symm.conj _) X.bdφ_symm (X.bdTW₀ e)

omit [HasFiniteBiproducts V] in
lemma bdTW_kar (r r' : ℤ) : (dualHom J N X.bdP).f r ≫ (X.bdTW e).hom r r' ≫ X.bdP.f r' =
    (X.bdTW e).hom r r' :=
  kar_symmHomotopy_hom X.bdP_idem _ _ _ (X.bdTW₀_kar e) r r'

/-- The relative structure `j W j^* + 0` on `j : ∂C ⟶ C^{N+1-*}` for `(gf) ∂φ (gf)^*`. -/
def bdTδφ₀ :
    Homotopy (dualHom J N X.bdJ ≫ (dualHom J N (e.f ≫ e.g) ≫ X.bdφ ≫ e.f ≫ e.g) ≫ X.bdJ) 0 :=
  (((X.bdTW e).compRight X.bdJ).compLeft (dualHom J N X.bdJ)).trans X.bdRel

/-- The relative structure of the transported pair, on `j' = g j`. -/
def bdTδφ : Homotopy (dualHom J N (e.g ≫ X.bdJ) ≫ (dualHom J N e.f ≫ X.bdφ ≫ e.f) ≫
    e.g ≫ X.bdJ) 0 :=
  homotopyCongr (X.bdTδφ₀ e) (by simp) rfl

omit [HasFiniteBiproducts V] in
lemma bdTδφ_hom : (X.bdTδφ e).hom =
    (fun r r' ↦ (dualHom J N X.bdJ).f r ≫ (X.bdTW e).hom r r' ≫ X.bdJ.f r') + X.bdRel.hom :=
  rfl

omit [HasFiniteBiproducts V] in
lemma bdTδφ_kar (r r' : ℤ) : (dualHom J N (dualHom J (N + 1) X.p)).f r ≫ (X.bdTδφ e).hom r r' ≫
    (dualHom J (N + 1) X.p).f r' = (X.bdTδφ e).hom r r' := by
  have hj : X.bdJ ≫ dualHom J (N + 1) X.p = X.bdJ := X.bdJ_comp_dualHom_p
  have h₁ : (dualHom J N (dualHom J (N + 1) X.p)).f r ≫ (dualHom J N X.bdJ).f r =
      (dualHom J N X.bdJ).f r := by
    rw [← comp_f, ← dualHom_comp, hj]
  have h₂ : X.bdJ.f r' ≫ (dualHom J (N + 1) X.p).f r' = X.bdJ.f r' := by rw [← comp_f, hj]
  simp only [bdTδφ_hom, Pi.add_apply, comp_add, add_comp, assoc, h₂, reassoc_of% h₁]
  simp [bdRel, Homotopy.ofEq]

omit [HasFiniteBiproducts V] in
lemma isSymmHomotopy_bdTδφ : IsSymmHomotopy J N (X.bdTδφ e) := by
  have hR : transposeHomFamily J N X.bdRel.hom = X.bdRel.hom := by
    funext r r'; simp [bdRel, Homotopy.ofEq, transposeHomFamily]
  rw [IsSymmHomotopy, transposeHomotopy_hom, bdTδφ_hom, transposeHomFamily_add,
    transposeHomFamily_conj', transposeHomFamily_eq (show IsSymmHomotopy J N (X.bdTW e) from
      isSymmHomotopy_symmHomotopy _ _ _), hR]

/-- The cone map `g ⊕ p^* : Cone(g j) ⟶ Cone(j)`. -/
abbrev bdTCone : cone (e.g ≫ X.bdJ) ⟶ cone X.bdJ :=
  coneMap e.g (dualHom J (N + 1) X.p)
    (by rw [assoc, ← X.bdP_comp_bdJ, e.gp_assoc] : e.g ≫ X.bdJ = (e.g ≫ X.bdJ) ≫ _)

omit [Linear ℚ V] [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma inr_comp_bdTCone : inr (e.g ≫ X.bdJ) ≫ X.bdTCone e = dualHom J (N + 1) X.p ≫ inr X.bdJ := by
  ext i; simp

omit [HasFiniteBiproducts V] in
lemma relDuality_bdTδφ_eq :
    dualHom J (N + 1) (X.bdTCone e) ≫ relDuality (X.bdTδφ e) = relDuality (X.bdTδφ₀ e) := by
  have hl (r r' : ℤ) : (dualHom J N (dualHom J (N + 1) X.p)).f r ≫ (X.bdTδφ e).hom r r' =
      (X.bdTδφ e).hom r r' := by
    conv_lhs => rw [← X.bdTδφ_kar e]
    rw [← assoc, ← comp_f, ← dualHom_comp, X.dualHom_p_idem, X.bdTδφ_kar]
  have hT (r : ℤ) : X.p.f (N + 1 - (N + 1 - r)) ≫ relTop (X.bdTδφ e) r = relTop (X.bdTδφ e) r := by
    simpa using star_comp_relTop (X.bdTδφ e) hl r
  ext r
  simp [star_coneMap_f (by rw [assoc, ← X.bdP_comp_bdJ, e.gp_assoc] :
      e.g ≫ X.bdJ = (e.g ≫ X.bdJ) ≫ dualHom J (N + 1) X.p) _ _ (down_rel_sub N r), hT]
  rfl

/-- **`c^* Ψ' ≃ Ψ`** for the transported boundary pair. -/
def bdTRelHomotopy :
    Homotopy (dualHom J (N + 1) (X.bdTCone e) ≫ relDuality (X.bdTδφ e)) (relDuality X.bdRel) :=
  (Homotopy.ofEq (X.relDuality_bdTδφ_eq e)).trans
    (transportRelDualityHomotopy (X.bdTW e) (X.bdTδφ₀ e) X.bdRel fun _ _ ↦ rfl)

lemma isKarEquiv_bdT (hp' : p' ≫ p' = p') :
    IsKarEquiv (dualHom J (N + 1) (coneMap p' (dualHom J (N + 1) X.p)
      (comm_of_kar hp' X.dualHom_p_idem (by simp :
        p' ≫ (e.g ≫ X.bdJ) ≫ dualHom J (N + 1) X.p = e.g ≫ X.bdJ))))
      (dualHom J (N + 1) X.p) (relDuality (X.bdTδφ e)) := by
  have hj : p' ≫ (e.g ≫ X.bdJ) ≫ dualHom J (N + 1) X.p = e.g ≫ X.bdJ := by simp
  have hc : e.g ≫ X.bdJ = (e.g ≫ X.bdJ) ≫ dualHom J (N + 1) X.p := by simp
  have hC := isKarEquiv_coneMap hp' X.dualHom_p_idem X.bdP_idem X.dualHom_p_idem hj X.bdJ_kar
    e.g_kar (by simp) hc e.symm.isKarEquiv (KarHtpyEquiv.refl X.dualHom_p_idem).isKarEquiv
  have hl (r r' : ℤ) : (dualHom J N (dualHom J (N + 1) X.p)).f r ≫ (X.bdTδφ e).hom r r' =
      (X.bdTδφ e).hom r r' := by
    conv_lhs => rw [← X.bdTδφ_kar e]
    rw [← assoc, ← comp_f, ← dualHom_comp, X.dualHom_p_idem, X.bdTδφ_kar]
  have hr (r r' : ℤ) : (X.bdTδφ e).hom r r' ≫ (dualHom J (N + 1) X.p).f r' =
      (X.bdTδφ e).hom r r' := by
    conv_lhs => rw [← X.bdTδφ_kar e]
    rw [assoc, assoc, ← comp_f, X.dualHom_p_idem, X.bdTδφ_kar]
  have hΨ := X.isKarEquiv_relDuality.of_homotopy (homotopyCongr (transportRelDualityHomotopy
    (X.bdTW e) (X.bdTδφ₀ e) X.bdRel fun _ _ ↦ rfl).symm rfl (X.relDuality_bdTδφ_eq e).symm)
  refine IsKarEquiv.of_comp_left hC.dualHom (dualHom_kar ?_) hΨ ?_
    (dualHom_idem (coneMap_idem _ X.bdP_idem X.dualHom_p_idem))
    (dualHom_idem (coneMap_idem _ hp' X.dualHom_p_idem)) X.dualHom_p_idem
  · rw [coneMap_comp, coneMap_comp]; congr 1 <;> simp
  · have hφ' : dualHom J N p' ≫ (dualHom J N e.f ≫ X.bdφ ≫ e.f) =
        dualHom J N e.f ≫ X.bdφ ≫ e.f := by rw [← assoc, ← dualHom_comp, e.fp]
    rw [← assoc, dualHom_coneMap_comp_relDuality _ _ hφ' hl, relDuality_comp_pD (by simp) _ hr]

/-- The transported boundary `(C', p', f ∂φ f^*)` of `∂C`, an `N`-dimensional Poincaré
complex (no support hypothesis on `C`). -/
@[simps, implicit_reducible]
def bdTBd (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) : SymPoincare J N where
  C := C'
  p := p'
  p_idem := hp'
  support := hs
  φ := dualHom J N e.f ≫ X.bdφ ≫ e.f
  φ_kar := by simp only [assoc, e.fp]; rw [← assoc, ← dualHom_comp, e.fp]
  symm := X.bdφ_symm.conj e.f
  poincare := (e.dual J N).isKarEquiv.comp (IsKarEquiv.comp X.bdφ_poincare e.isKarEquiv
    (dualHom_idem X.bdP_idem) X.bdP_idem hp') (dualHom_idem hp') (dualHom_idem X.bdP_idem) hp'

/-- **Ranicki's boundary pair transported along `e : (∂C, p_∂) ≃ (C', p')`**:
`(g j : C' ⟶ C^{N+1-*}, (j W j^*, f ∂φ f^*))`.  Unlike `boundaryPair` (which needs `C` in
`[1, N+1]` so that `∂C` lies in `[0, N]`), only the target `(C', p')` of `e` must lie in
`[0, N]`; `C` may live in `[0, N+1]` (then `∂C` lives in `[-1, N+1]`). -/
@[simps, implicit_reducible]
def bdTransport (hp' : p' ≫ p' = p') (hs : SupportedIn p' 0 N) (hX : SupportedIn X.p 0 (N + 1)) :
    SymPair J N where
  bd := X.bdTBd e hp' hs
  D := dualComplex J (N + 1) X.C
  pD := dualHom J (N + 1) X.p
  pD_idem := X.dualHom_p_idem
  support := (hX.dualHom (J := J) (N := N + 1)).mono (by omega) (by omega)
  j := e.g ≫ X.bdJ
  j_kar := by simp
  δφ := X.bdTδφ e
  δφ_kar := X.bdTδφ_kar e
  symm := X.isSymmHomotopy_bdTδφ e
  poincare := X.isKarEquiv_bdT e hp'

end BdTransport

/-! ### Truncating `∂C` to `[0, N]` -/

section Trunc

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V]
  {J : StrictInvolution V} {N : ℤ} (X : SymComplex J (N + 1))

/-- The idempotent `p^* ⊕ p` of `Cone(φ)`; `bdP = Σ⁻¹ coneP`. -/
abbrev coneP : cone X.φ ⟶ cone X.φ := coneMap (dualHom J (N + 1) X.p) X.p X.comm

lemma coneP_idem : X.coneP ≫ X.coneP = X.coneP := coneMap_idem _ X.dualHom_p_idem X.p_idem

lemma bdP_eq : X.bdP = desuspMap X.coneP := rfl

variable (a : X.C.X 0 ⟶ (dualComplex J (N + 1) X.C).X 0) (b : X.C.X 0 ⟶ X.C.X 1)

/-- The bottom contraction `s₀ = (p^* ⊕ p)(a, b)π_C (p^* ⊕ p) : Cone(φ)_0 ⟶ Cone(φ)_1`. -/
def botS : (cone X.φ).X 0 ⟶ (cone X.φ).X 1 :=
  X.coneP.f 0 ≫ sndX X.φ 0 ≫ (a ≫ inlX X.φ 0 1 (by simp) + b ≫ inrX X.φ 1) ≫ X.coneP.f 1

lemma coneP_f_eq_zero (hX : SupportedIn X.p 0 (N + 1)) {k : ℤ} (hk : k < 0) :
    X.coneP.f k = 0 := by
  rw [coneMap_f _ k (k - 1) (by simp)]
  simp [hX k (by omega), hX (N + 1 - (k - 1)) (by omega)]

lemma botS_kar : X.coneP.f 0 ≫ X.botS a b ≫ X.coneP.f 1 = X.botS a b := by
  simp only [botS, ← assoc, ← comp_f, X.coneP_idem]
  simp only [assoc, ← comp_f, X.coneP_idem]

lemma botS_d (hX : SupportedIn X.p 0 (N + 1))
    (hab : X.p.f 0 ≫ (a ≫ X.φ.f 0 + b ≫ X.C.d 1 0) ≫ X.p.f 0 = X.p.f 0) :
    X.botS a b ≫ (cone X.φ).d 1 0 = X.coneP.f 0 := by
  have h1 : X.coneP.f 1 ≫ (cone X.φ).d 1 0 = (cone X.φ).d 1 0 ≫ X.coneP.f 0 := X.coneP.comm 1 0
  have hinl : inlX X.φ (-1) 0 (by simp) ≫ X.coneP.f 0 = 0 := by
    rw [inlX_coneMap_f _ 0 (-1) (by simp)]
    simp [hX (N + 1 - (-1)) (by omega)]
  have hd : (a ≫ inlX X.φ 0 1 (by simp) + b ≫ inrX X.φ 1) ≫ (cone X.φ).d 1 0 ≫ X.coneP.f 0 =
      (a ≫ X.φ.f 0 + b ≫ X.C.d 1 0) ≫ X.p.f 0 ≫ inrX X.φ 0 := by
    rw [homotopyCofiber_d, add_comp, assoc, assoc, inlX_d_assoc X.φ 1 0 (-1) (by simp) (by simp),
      inrX_d_assoc]
    simp [hinl]
  rw [botS, assoc, assoc, assoc, h1, hd, ← assoc (X.coneP.f 0), coneMap_f_sndX,
    assoc, reassoc_of% hab, coneMap_f _ 0 (-1) (by simp)]
  simp [hX (N + 1 - (-1)) (by omega)]

/-- The homotopy family supported in degrees `0 ⟶ 1`, given by `-s₀`. -/
def botFam (i j : ℤ) (_ : (ComplexShape.down ℤ).Rel j i) : (cone X.φ).X i ⟶ (cone X.φ).X j :=
  if h : i = 0 then ((cone X.φ).XIsoOfEq h).hom ≫ (-X.botS a b) ≫
    ((cone X.φ).XIsoOfEq (by simp at *; omega : (1 : ℤ) = j)).hom else 0

lemma botFam_zero : X.botFam a b 0 1 (by simp) = -X.botS a b := by
  simp [botFam]

lemma botFam_ne {i j : ℤ} (h : (ComplexShape.down ℤ).Rel j i) (hi : i ≠ 0) :
    X.botFam a b i j h = 0 := by
  simp [botFam, hi]

/-- `x = coneP - (d s₀ + s₀ d)`, homotopic to `coneP` and vanishing in degree `0`. -/
@[implicit_reducible]
def botX : cone X.φ ⟶ cone X.φ := Homotopy.nullHomotopicMap' (X.botFam a b) + X.coneP

/-- The homotopy `x ≃ coneP`. -/
def botHomotopy : Homotopy (X.botX a b) X.coneP :=
  homotopyCongr ((Homotopy.nullHomotopy' (X.botFam a b)).add (Homotopy.refl X.coneP)) rfl
    (zero_add _)

lemma botX_f_zero (hX : SupportedIn X.p 0 (N + 1))
    (hab : X.p.f 0 ≫ (a ≫ X.φ.f 0 + b ≫ X.C.d 1 0) ≫ X.p.f 0 = X.p.f 0) :
    (X.botX a b).f 0 = 0 := by
  rw [botX, add_f_apply, Homotopy.nullHomotopicMap'_f (show (ComplexShape.down ℤ).Rel 1 0 by simp)
    (show (ComplexShape.down ℤ).Rel 0 (-1) by simp), X.botFam_ne a b _ (by omega : (-1 : ℤ) ≠ 0),
    botFam_zero, comp_zero, zero_add, neg_comp, X.botS_d a b hX hab, neg_add_cancel]

lemma botX_f_neg (hX : SupportedIn X.p 0 (N + 1)) {k : ℤ} (hk : k < 0) : (X.botX a b).f k = 0 := by
  rw [botX, add_f_apply, Homotopy.nullHomotopicMap'_f (show (ComplexShape.down ℤ).Rel (k + 1) k by
    simp) (show (ComplexShape.down ℤ).Rel k (k - 1) by simp), X.botFam_ne a b _ (by omega),
    X.botFam_ne a b _ (by omega), X.coneP_f_eq_zero hX hk]
  simp

lemma botHomotopy_hom (i j : ℤ) : (X.botHomotopy a b).hom i j =
    if h : i + 1 = j then X.botFam a b i j h else 0 := by
  by_cases h : i + 1 = j <;> simp [botHomotopy, Homotopy.nullHomotopy'_hom, h]

lemma botHomotopy_kar (i j : ℤ) :
    X.coneP.f i ≫ (X.botHomotopy a b).hom i j ≫ X.coneP.f j = (X.botHomotopy a b).hom i j := by
  rw [botHomotopy_hom]
  split_ifs with h
  · by_cases hi : i = 0
    · subst hi
      obtain rfl : j = 1 := by simp at h; omega
      rw [botFam_zero]
      simp only [comp_neg, neg_comp, X.botS_kar]
    · rw [X.botFam_ne a b h hi]; simp
  · simp

/-- **Bottom truncation**: if `p (a φ + b d) p = p` in degree `0` (the bottom differential of
`∂C` is split, "connectivity"), then `(∂C, p_∂)` is Kar-equivalent to `(∂C, q)` with `q`
concentrated in `[0, N+1]`. -/
theorem exists_truncLo (hX : SupportedIn X.p 0 (N + 1))
    (hab : X.p.f 0 ≫ (a ≫ X.φ.f 0 + b ≫ X.C.d 1 0) ≫ X.p.f 0 = X.p.f 0) :
    ∃ q : X.bdC ⟶ X.bdC, q ≫ q = q ∧ SupportedIn q 0 (N + 1) ∧ Nonempty (KarHtpyEquiv X.bdP q) := by
  let H : Homotopy (desuspMap (X.botX a b)) X.bdP := desuspHomotopy (X.botHomotopy a b)
  have hH : ∀ i j, X.bdP.f i ≫ H.hom i j ≫ X.bdP.f j = H.hom i j := fun i j ↦ by
    show X.coneP.f (i + 1) ≫ (-(X.botHomotopy a b).hom (i + 1) (j + 1)) ≫ X.coneP.f (j + 1) =
      -(X.botHomotopy a b).hom (i + 1) (j + 1)
    rw [neg_comp, comp_neg, X.botHomotopy_kar]
  have hx : ∀ r, r < 0 → (desuspMap (X.botX a b)).f r = 0 := fun r hr ↦ by
    show (X.botX a b).f (r + 1) = 0
    rcases lt_or_eq_of_le (show r + 1 ≤ 0 by omega) with h | h
    · exact X.botX_f_neg a b hX h
    · rw [h]; exact X.botX_f_zero a b hX hab
  refine ⟨truncLo H 0, truncLo_idem X.bdP_idem hH hx, fun r hr ↦ ?_,
    ⟨truncLoEquiv X.bdP_idem hH hx⟩⟩
  rcases hr with hr | hr
  · exact truncLo_f_below H (hx r hr) hr
  · rw [← truncLo_comp_p X.bdP_idem hH hx, comp_f]
    have : X.bdP.f r = 0 := by
      show X.coneP.f (r + 1) = 0
      rw [coneMap_f _ (r + 1) r (by simp)]
      simp [hX (r + 1) (by omega), hX (N + 1 - r) (by omega)]
    rw [this, comp_zero]

/-- **Top truncation by duality**: a Kar complex `(∂C, q₁)` Kar-equivalent to `(∂C, p_∂)` and
concentrated in `[0, N+1]` is Kar-equivalent to a sub-idempotent `q ≤ q₁` concentrated in
`[0, N]`, since `∂φ` makes `(∂C, q₁)` equivalent to its dual `(∂C^{N-*}, q₁^*)`, which lives in
`[-1, N]` (`KarHtpyEquiv.trunc`). -/
theorem exists_truncHi {q₁ : X.bdC ⟶ X.bdC} (e₁ : KarHtpyEquiv X.bdP q₁) (hq₁ : q₁ ≫ q₁ = q₁)
    (hs₁ : SupportedIn q₁ 0 (N + 1)) :
    ∃ q : X.bdC ⟶ X.bdC, q ≫ q = q ∧ SupportedIn q 0 N ∧ Nonempty (KarHtpyEquiv X.bdP q) := by
  let φ₁ := dualHom J N e₁.f ≫ X.bdφ ≫ e₁.f
  have hP : IsKarEquiv (dualHom J N q₁) q₁ φ₁ :=
    (e₁.dual J N).isKarEquiv.comp (IsKarEquiv.comp X.bdφ_poincare e₁.isKarEquiv
      (dualHom_idem X.bdP_idem) X.bdP_idem hq₁) (dualHom_idem hq₁) (dualHom_idem X.bdP_idem) hq₁
  have hk : dualHom J N q₁ ≫ φ₁ ≫ q₁ = φ₁ := by
    simp only [φ₁, assoc, e₁.fp]; rw [← assoc, ← dualHom_comp, e₁.fp]
  let ed := KarHtpyEquiv.ofIsKarEquiv hP hk (dualHom_idem hq₁) hq₁
  have hsd : SupportedIn (dualHom J N q₁) (-1) N := (hs₁.dualHom (J := J) (N := N)).mono
    (by omega) (by omega)
  refine ⟨ed.truncIdem hq₁ (-1) N hsd, ed.truncIdem_idem hq₁ (-1) N hsd, fun r hr ↦ ?_,
    ⟨e₁.trans (ed.symm.trans (ed.trunc hq₁ (-1) N hsd))⟩⟩
  rcases hr with hr | hr
  · rw [← ed.p_comp_truncIdem hq₁ (-1) N hsd, comp_f, hs₁ r (Or.inl hr), zero_comp]
  · exact ed.supportedIn_truncIdem hq₁ (-1) N hsd r (Or.inr hr)

/-- **`∂C` truncated to `[0, N]`**: for `C` in `[0, N+1]` with split bottom differential of
`∂C` (`hab`), `(∂C, p_∂)` (which lives in `[-1, N+1]`) is Kar-equivalent to a Kar complex
`(∂C, q)` concentrated in `[0, N]`. -/
theorem exists_trunc (hX : SupportedIn X.p 0 (N + 1))
    (hab : X.p.f 0 ≫ (a ≫ X.φ.f 0 + b ≫ X.C.d 1 0) ≫ X.p.f 0 = X.p.f 0) :
    ∃ q : X.bdC ⟶ X.bdC, q ≫ q = q ∧ SupportedIn q 0 N ∧ Nonempty (KarHtpyEquiv X.bdP q) := by
  obtain ⟨q₁, hq₁, hs₁, ⟨e₁⟩⟩ := X.exists_truncLo a b hX hab
  exact X.exists_truncHi e₁ hq₁ hs₁

end Trunc

end SymComplex

/-! ### Bottom compression of a lift: splitting the bottom differential of `∂C''` -/

namespace KaroubiFiltration.QuotPoincare

variable {A : InvCat} {F : KaroubiFiltration A} {M : ℤ} (L : F.QuotPoincare M)
  (ε : L.C.X 0 ⟶ L.C.X 0)

/-- `ε` in degree `0`, `0` elsewhere. -/
def epsF (r : ℤ) : L.C.X r ⟶ L.C.X r :=
  if h : r = 0 then (L.C.XIsoOfEq h).hom ≫ ε ≫ (L.C.XIsoOfEq h.symm).hom else 0

@[simp] lemma epsF_zero : L.epsF ε 0 = ε := by simp [epsF]

lemma epsF_ne {r : ℤ} (h : r ≠ 0) : L.epsF ε r = 0 := by simp [epsF, h]

/-- The compressed idempotent `q = p - ε` (`ε` only in degree `0`). -/
def qF (r : ℤ) : L.C.X r ⟶ L.C.X r := L.p.f r - L.epsF ε r

lemma qF_ne {r : ℤ} (h : r ≠ 0) : L.qF ε r = L.p.f r := by simp [qF, L.epsF_ne ε h]

lemma qF_zero : L.qF ε 0 = L.p.f 0 - ε := by simp [qF]

variable {L ε} (hp0 : L.p.f 0 = 𝟙 _) (hε : ε ≫ ε = ε)

omit hp0 in
include L in
lemma qF_neg_one : L.qF ε (-1) = 0 := by
  rw [L.qF_ne ε (by omega), L.support (-1) (by omega)]

include hp0 in
lemma p_qF (r : ℤ) : L.p.f r ≫ L.qF ε r = L.qF ε r := by
  by_cases h : r = 0
  · subst h; rw [hp0, id_comp]
  · rw [L.qF_ne ε h, f_idem L.p L.p_idem]

include hp0 in
lemma qF_p (r : ℤ) : L.qF ε r ≫ L.p.f r = L.qF ε r := by
  by_cases h : r = 0
  · subst h; rw [hp0, comp_id]
  · rw [L.qF_ne ε h, f_idem L.p L.p_idem]

include hp0 in
lemma d_neg_one : L.C.d 0 (-1) = 0 := by
  rw [← id_comp (L.C.d 0 (-1)), ← hp0, L.p.comm, L.support (-1) (by omega), comp_zero]

include hp0 hε in
lemma qF_idem (r : ℤ) : L.qF ε r ≫ L.qF ε r = L.qF ε r := by
  by_cases h : r = 0
  · subst h; simp [qF_zero, hp0, hε]
  · rw [L.qF_ne ε h, f_idem L.p L.p_idem]

lemma map_qF (hU : FactorsThrough F.U ε) (r : ℤ) :
    F.proj.F.map (L.qF ε r) = F.proj.F.map (L.p.f r) := by
  rw [F.proj_map_eq_iff, qF, sub_sub_cancel_left]
  by_cases h : r = 0
  · subst h; simpa using hU.neg
  · rw [L.epsF_ne ε h, neg_zero]; exact FactorsThrough.zero

variable (L ε)

/-- **The compressed complex** `C♭ = (C, p d q)`: same objects as `C`, with the `ε`-part of
degree `0` cut off from the image of `d`. -/
@[simps, implicit_reducible]
def flatC : ChainComplex A ℤ where
  X := L.C.X
  d i j := L.p.f i ≫ L.C.d i j ≫ L.qF ε j
  shape i j h := by simp [L.C.shape i j h]
  d_comp_d' i j k _ hjk := by
    by_cases h : j = 0
    · subst h
      obtain rfl : k = -1 := by simp at hjk; omega
      simp [qF_neg_one]
    · simp only [assoc, L.qF_ne ε h, f_idem_assoc L.p L.p_idem, L.p.comm_assoc j k,
        HomologicalComplex.d_comp_d_assoc, zero_comp, comp_zero]

/-- `τ = q : (C, p) ⟶ (C♭, q)`, an honest chain map. -/
@[simps]
def flatTo : L.C ⟶ L.flatC ε where
  f r := L.qF ε r
  comm' i j hij := by
    by_cases h : i = 0
    · subst h
      obtain rfl : j = -1 := by simp at hij; omega
      simp [qF_neg_one]
    · simp only [flatC_d]
      rw [L.qF_ne ε h, ← assoc, f_idem L.p L.p_idem, L.p.comm_assoc, p_qF hp0]

/-- The idempotent `q` of `C♭`. -/
@[simps]
def flatP : L.flatC ε ⟶ L.flatC ε where
  f r := L.qF ε r
  comm' i j hij := by
    by_cases h : i = 0
    · subst h
      obtain rfl : j = -1 := by simp at hij; omega
      simp [qF_neg_one]
    · simp only [flatC_d]
      rw [L.qF_ne ε h, ← assoc, f_idem L.p L.p_idem, assoc, assoc, qF_idem hp0 hε]

lemma flatP_idem : L.flatP ε hp0 hε ≫ L.flatP ε hp0 hε = L.flatP ε hp0 hε := by
  ext r; exact qF_idem hp0 hε r

lemma flatTo_flatP : L.flatTo ε hp0 ≫ L.flatP ε hp0 hε = L.flatTo ε hp0 := by
  ext r; exact qF_idem hp0 hε r

lemma flatP_support (hM : 0 ≤ M) : SupportedIn (L.flatP ε hp0 hε) 0 M := fun r hr ↦ by
  rw [flatP_f, L.qF_ne ε (by omega), L.support r hr]

/-- The structure `φ♭ = τ φ τ^*` of `C♭`. -/
abbrev flatφ : dualComplex A.inv M (L.flatC ε) ⟶ L.flatC ε :=
  dualHom A.inv M (L.flatTo ε hp0) ≫ L.φ ≫ L.flatTo ε hp0

lemma flatφ_kar : dualHom A.inv M (L.flatP ε hp0 hε) ≫ L.flatφ ε hp0 ≫ L.flatP ε hp0 hε =
    L.flatφ ε hp0 := by
  simp only [flatφ, assoc, flatTo_flatP]
  rw [← assoc, ← dualHom_comp, flatTo_flatP]

lemma flatφ_f (r : ℤ) : (L.flatφ ε hp0).f r =
    A.inv.star (L.qF ε (M - r)) ≫ L.φ.f r ≫ L.qF ε r := rfl

variable (hU : FactorsThrough F.U ε)

include hU in
lemma map_flatφ_f (r : ℤ) : F.proj.F.map ((L.flatφ ε hp0).f r) = F.proj.F.map (L.φ.f r) := by
  have hk : A.inv.star (L.p.f (M - r)) ≫ L.φ.f r ≫ L.p.f r = L.φ.f r := by
    simpa using congrArg (fun f ↦ f.f r) L.φ_kar
  rw [flatφ_f, Functor.map_comp, Functor.map_comp, F.proj.map_star, map_qF hU, map_qF hU,
    ← F.proj.map_star, ← Functor.map_comp, ← Functor.map_comp, hk]

/-- The comparison `C♭ ⟶ C` modulo `U` (componentwise `[q] = [p]`); not a chain map in `A`. -/
@[simps]
def flatFrom : F.projF.mapC (L.flatC ε) ⟶ F.projF.mapC L.C where
  f r := F.proj.F.map (L.qF ε r)
  comm' i j _ := by
    have h : L.p.f i ≫ L.C.d i j ≫ L.p.f j ≫ L.p.f j = L.p.f i ≫ L.C.d i j := by
      rw [f_idem L.p L.p_idem, ← L.p.comm, f_idem_assoc L.p L.p_idem]
    simp only [Functor.mapHomologicalComplex_obj_d, flatC_d, Functor.map_comp, map_qF hU]
    simp only [← Functor.map_comp, assoc]
    rw [h]

lemma flat_fg : L.flatFrom ε hU ≫ F.projF.mapH (L.flatTo ε hp0) =
    F.projF.mapH (L.flatP ε hp0 hε) := by
  ext r
  simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, flatTo_f,
    flatP_f, ← Functor.map_comp, qF_idem hp0 hε]

lemma flat_gf : F.projF.mapH (L.flatTo ε hp0) ≫ L.flatFrom ε hU = F.projF.mapH L.p := by
  ext r
  simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, flatTo_f,
    ← Functor.map_comp, map_qF hU]
  rw [f_idem L.p L.p_idem]

lemma flat_pf : F.projF.mapH (L.flatP ε hp0 hε) ≫ L.flatFrom ε hU = L.flatFrom ε hU := by
  ext r
  simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, flatP_f,
    ← Functor.map_comp, qF_idem hp0 hε]

lemma flat_gp : F.projF.mapH L.p ≫ F.projF.mapH (L.flatTo ε hp0) =
    F.projF.mapH (L.flatTo ε hp0) := by
  rw [← Functor.map_comp]; congr 1; ext r; exact p_qF hp0 r

lemma flat_conj : dualHom F.quot.inv M (L.flatFrom ε hU) ≫ F.projF.mapDual (L.flatφ ε hp0) ≫
    L.flatFrom ε hU = F.projF.mapDual L.φ := by
  have hk (r : ℤ) : A.inv.star (L.p.f (M - r)) ≫ L.φ.f r ≫ L.p.f r = L.φ.f r := by
    simpa using congrArg (fun f ↦ f.f r) L.φ_kar
  ext r
  have e₁ : (dualHom F.quot.inv M (L.flatFrom ε hU) ≫ F.projF.mapDual (L.flatφ ε hp0) ≫
      L.flatFrom ε hU).f r = F.quot.inv.star (F.proj.F.map (L.qF ε (M - r))) ≫
        F.proj.F.map ((L.flatφ ε hp0).f r) ≫ F.proj.F.map (L.qF ε r) := rfl
  rw [e₁, L.map_flatφ_f ε hp0 hU, map_qF hU, map_qF hU, ← F.proj.map_star, ← Functor.map_comp,
    ← Functor.map_comp, hk]
  rfl

/-- **The compressed lift** `L♭ = (C♭, q, φ♭)`: a `QuotPoincare` whose image is strictly
isometric to that of `L` (`flatIso`). -/
@[simps]
def flat (hM : 0 ≤ M) : F.QuotPoincare M where
  C := L.flatC ε
  p := L.flatP ε hp0 hε
  p_idem := L.flatP_idem ε hp0 hε
  support := L.flatP_support ε hp0 hε hM
  φ := L.flatφ ε hp0
  φ_kar := L.flatφ_kar ε hp0 hε
  symm := L.symm.conj _
  poincare := isPoincare_of_strict L.toQuot (F.projF.mapDual_kar (L.flatφ_kar ε hp0 hε))
    (L.flatFrom ε hU) (F.projF.mapH (L.flatTo ε hp0)) (L.flat_fg ε hp0 hε hU)
    (L.flat_gf ε hp0 hU) (L.flat_pf ε hp0 hε hU) (L.flat_conj ε hp0 hU)

/-- `L♭` and `L` have strictly isometric images in `A/U`. -/
def flatIso (hM : 0 ≤ M) :
    SymPoincare.HomotopyIsometry (L.flat ε hp0 hε hU hM).toQuot L.toQuot :=
  strictIsometry (L.flatFrom ε hU) (F.projF.mapH (L.flatTo ε hp0)) (L.flat_fg ε hp0 hε hU)
    (L.flat_gf ε hp0 hU) (L.flat_pf ε hp0 hε hU) (L.flat_gp ε hp0) (L.flat_conj ε hp0 hU)

end KaroubiFiltration.QuotPoincare

namespace KaroubiFiltration.QuotPoincare

variable {A : InvCat} {F : KaroubiFiltration A} {M : ℤ}

/-- **Connected lifts** (the bottom of `∂C''` splits).  If `L` is free in degree `0`
(`p₀ = 1`) and `M ≥ 1`, there is a lift `L♭` with the same image in `A/U` (up to strict
isometry) and maps `a, b` with `q₀ (a φ♭₀ + b d♭) q₀ = q₀`.  In `A/U`, Poincaré duality gives
`ψ₀ φ₀ - h d = 1` in degree `0`; lifting, `u = ψ̃ φ₀ - h̃ d - 1` lies in `I_U`, hence factors
through the `E`-part of a splitting `σ` of `C₀` (`u ε = u`, `ε = σ.idem`); compressing degree `0`
to `1 - ε` (`flat`) kills the defect.  This is the input of `SymComplex.exists_trunc`
(the "connectivity" of Ranicki's boundary construction, [Ran80I, §3]: `∂C''` is then equivalent
to a complex in `[0, M-1]`). -/
theorem exists_flat (L : F.QuotPoincare M) (hM : 1 ≤ M) (hp0 : L.p.f 0 = 𝟙 _) :
    ∃ (L' : F.QuotPoincare M) (a : L'.C.X 0 ⟶ (dualComplex A.inv M L'.C).X 0)
      (b : L'.C.X 0 ⟶ L'.C.X 1),
      L'.p.f 0 ≫ (a ≫ L'.φ.f 0 + b ≫ L'.C.d 1 0) ≫ L'.p.f 0 = L'.p.f 0 ∧
        Nonempty (SymPoincare.HomotopyIsometry L'.toQuot L.toQuot) := by
  obtain ⟨ψ, -, ⟨H₁⟩, -⟩ := L.poincare
  let ψ' : L.C.X 0 ⟶ L.C.X (M - 0) := F.liftQuotHom (ψ.f 0)
  let h' : L.C.X 0 ⟶ L.C.X 1 := F.liftQuotHom (H₁.hom 0 1)
  have hc := homotopy_comm H₁ 0 (-1) 1 (by simp) (by simp)
  have key : F.proj.F.map (ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0) = F.proj.F.map (𝟙 _) := by
    rw [Functor.map_sub, Functor.map_comp, Functor.map_comp, map_liftQuotHom, map_liftQuotHom,
      CategoryTheory.Functor.map_id]
    simp only [comp_f, InvFunctor.mapDual_f, Functor.mapHomologicalComplex_obj_d,
      Functor.mapHomologicalComplex_map_f, d_neg_one hp0, Functor.map_zero, zero_comp, zero_add,
      hp0, CategoryTheory.Functor.map_id] at hc
    rw [sub_eq_iff_eq_add, add_comm]
    exact hc
  have hu : FactorsThrough F.U (ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0 - 𝟙 _) :=
    (F.proj_map_eq_iff _ _).mp key
  obtain ⟨σ, hσ, g, hg⟩ := (F.factorsThrough_iff_target _).mp hu
  have hε : σ.idem ≫ σ.idem = σ.idem := Casc.idem_idem σ
  have hεU : FactorsThrough F.U σ.idem := FactorsThrough.of_mem (F.filt.mem _ σ hσ) σ.πE σ.ιE
  have huε : (ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0 - 𝟙 _) ≫ σ.idem =
      ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0 - 𝟙 _ := by
    rw [hg, assoc, Casc.ιE_idem]
  refine ⟨L.flat σ.idem hp0 hε hεU (by omega), ψ', -h', ?_,
    ⟨L.flatIso σ.idem hp0 hε hεU (by omega)⟩⟩
  have hk : dualHom A.inv M L.p ≫ L.φ = L.φ := kar_left (dualHom_idem L.p_idem) L.φ_kar
  have h1 : A.inv.star (L.qF σ.idem (M - 0)) ≫ L.φ.f 0 = L.φ.f 0 := by
    rw [L.qF_ne σ.idem (by omega)]
    simpa using congrArg (fun f ↦ f.f 0) hk
  have h2 : L.p.f 1 ≫ L.C.d 1 0 = L.C.d 1 0 := by rw [L.p.comm, hp0, comp_id]
  have h3 : (ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0) ≫ L.qF σ.idem 0 = L.qF σ.idem 0 := by
    have e : ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0 =
        (ψ' ≫ L.φ.f 0 - h' ≫ L.C.d 1 0 - 𝟙 _) + 𝟙 _ := by abel
    rw [e, add_comp, id_comp, qF_zero, hp0, comp_sub, comp_id, huε, sub_self, zero_add]
  show L.qF σ.idem 0 ≫ (ψ' ≫ (A.inv.star (L.qF σ.idem (M - 0)) ≫ L.φ.f 0 ≫ L.qF σ.idem 0) +
    (-h') ≫ (L.p.f 1 ≫ L.C.d 1 0 ≫ L.qF σ.idem 0)) ≫ L.qF σ.idem 0 = L.qF σ.idem 0
  rw [reassoc_of% h1, reassoc_of% h2, neg_comp, ← sub_eq_add_neg, ← assoc ψ', ← assoc h',
    ← sub_comp, h3, qF_idem hp0 hε, qF_idem hp0 hε]

end KaroubiFiltration.QuotPoincare

/-! ### Kar(U) model of the truncated boundary -/

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A}

/-- Contractibility modulo `U` is invariant under Kar homotopy equivalence. -/
lemma ContractibleMod.of_karHtpyEquiv {D D' : ChainComplex A ℤ} {p : D ⟶ D} {p' : D' ⟶ D'}
    (h : F.ContractibleMod p) (e : KarHtpyEquiv p p') : F.ContractibleMod p' := by
  obtain ⟨u, -, hU, ⟨H⟩⟩ := h
  refine ⟨e.g ≫ u ≫ e.f, by simp, fun r ↦ ?_, ⟨?_⟩⟩
  · rw [comp_f, comp_f, ← assoc]; exact ((hU r).comp_left _).comp_right _
  · exact (homotopyCongr ((Homotopy.refl e.g).comp (H.comp (Homotopy.refl e.f))) rfl
      (by simp)).trans e.gf

variable {N : ℤ}

/-- **Kar(U) model of `∂C`** in the general case (plan (L1-iii)–(L1-v)): if `φ` is Poincaré in
`Kar(A/U)` and `(∂C, p_∂)` is Kar-equivalent to `(∂C, q)` with `q` concentrated in `[0, N]`, then
`(∂C, p_∂)` is Kar-equivalent to the image of a Poincaré complex of `U`. -/
theorem _root_.HSFormal.LTheory.SymComplex.exists_sub_of_trunc (X : SymComplex A.inv (N + 1))
    (hX : IsPoincare F.quot.inv (N + 1) (F.projI.mapH X.p) (F.projI.mapDual X.φ))
    {q : X.bdC ⟶ X.bdC} (e : KarHtpyEquiv X.bdP q) (hq : q ≫ q = q) (hs : SupportedIn q 0 N) :
    ∃ Q : SymPoincare F.sub.inv N, Nonempty (KarHtpyEquiv X.bdP (Q.map F.inclI).p) := by
  have hc : F.ContractibleMod (X.bdTBd e hq hs).p :=
    (contractibleMod_bd X.p_idem X.φ_kar X.comm hX).of_karHtpyEquiv e
  obtain ⟨Q, ⟨i⟩⟩ := SymPoincare.exists_sub _ hc
  exact ⟨Q, ⟨e.trans i.toKarHtpyEquiv⟩⟩

end KaroubiFiltration

end

end HSFormal.LTheory

end

end _Consolidated_001

-- Source: HSFormal.LTheory.Model.BoundaryConstructionRel
section _Consolidated_002

@[expose] public section

/-!
# The relative boundary construction (L-model module 10)

`blueprint/lower-L-construction.md` §3.2 ((L1)(iii), (L2)), §4 row 10.  Input: an `N`-dimensional
Poincaré complex `P`, a Poincaré pair `W = (j : C ⟶ D, (δφ_W, φ))` on `P`, and a triad
`T = (E; W, ∅; P) : TriadOn W (PairData.zero P)` (an `(N+2)`-dimensional pair `i : D ⟶ E` whose
boundary is the pair `W`, `j i = 0`, top structure `δφ : i δφ_W i^* ≃ 0`; the output shape of
`TriadOn.ofRel`), **not** assumed Poincaré.

## The construction (all on the nose, in `Kar V`)

* `Ψ₀ : Cone(i)^{N+2-*} ⟶ E` (top duality), `Φ = TΨ₀ : E^{N+2-*} ⟶ Cone(i)`,
  `Φ(β) = (-δφ_W i^* β, δφ β)`.
* **The new face** `Z = (j_Z : C ⟶ Z_D)`, `Z_D = Σ⁻¹Cone(Φ)` (`(Z_D)_r = E^{N+2-r} ⊕ D_r ⊕ E_{r+1}`),
  `j_Z c = (0, jc, 0)`, relative structure `δφ_Z` with top `R ≫ p_Z`,
  `R(a', x', e') = ((-1)^{k+1} e', δφ_W x', τ_k a')` (`R_comm`: `j_Z φ j_Z^* = δR + Rd`, strictly
  symmetric, Kar).  Its boundary is **exactly `P`** (no sign, unlike the absolute case).
* `isKarEquiv_δφZ`: **`Z` is Poincaré as soon as `W` is** (ladder `Σ⁻¹Cone(Ψ_W i) ⟶ Cone(j_Z)^* ⟶
  E^{N+2-*}` against `desuspConeKarSplit Φ`, `isKarEquiv_middle_of_comm`); no hypothesis on `T`.
* `contractibleMod_pZ`: **`Z_D` is contractible modulo `U`** if the top of `T` is Poincaré modulo
  `U` (`IsPoincareTopMod`: `[Ψ₀]` a Kar equivalence in `A/U`).
* **The trace** `T.trace : TriadOn W (T.relBdData hE)`, the triad `(M; W, Z; P)` with
  `M = Σ⁻¹Cone(Φ_W)`, `Φ_W = κΦ : E^{N+2-*} ⟶ ΣD` (`M_r = E^{N+2-r} ⊕ D_r`), `i₀' x = (0, x)`,
  `i₁'(a, x, e) = (a, x)`; the triad cycle vanishes on the nose, so the top structure is `0`.
  `trace_isPoincareTop`: its top is Poincaré (both `Cone(i₀')^{N+2-*}` and `Cone(i₁')` are
  Kar-equivalent to `E`, via `β_S^*` and `i_T`, with contractible complements `Cone(p_D)^*`,
  `Cone(p_M)`; `β_S^* Ψ = -(bidual) i_T`).  Hence `relCobordant_relBd : W ∼ Z` rel `P`.

## Degrees

`Z_D` lives in `[-1, N + 2]`.  If `p_E` lives in `[1, N + 2]` (`hE`), `Z_D` lives in `[0, N + 1]`
(`relBd : PairOn P`, `trace`).  In general (`p_E` in `[0, N + 2]`) the face is cut to `[0, N + 1]`
up to Kar equivalence (`exists_relBd`): the bottom by a Kar splitting `hab` of the bottom
differential `E^{N+2} ⊕ D_0 ⊕ E_1 ⟶ E_0` (`exists_truncBot`), the top by Poincaré duality
(`RelRawPair.truncTop`, after `RelRawPair.transportD`).  `hab` is produced by the **relative bottom
compression** `TriadOn.flat`/`exists_flat` (relative version of `QuotPoincare.exists_flat`): if the
top is Poincaré modulo `U` and `p_E = 1` in degree `0`, compressing `E_0` by `1 - ε`
(`ε ∈ I_U` killing the lifted duality defect) splits the bottom, and `isPoincareTopMod_flat`.

## Lifting from `A/U`

* `quotData`, `isPoincareTopMod_iff`: the top modulo `U` is a pair of `A/U` on the closed
  complex `quotBd = W/U`; `T.IsPoincareTopMod F ↔ (T.quotData F hW hP).IsPoincare`.
* `RelLift.ofQuotFam`, `exists_relLiftFam`: relative lift on a frozen boundary whose structure is
  only a family `ψ = relTop δφ_W` (a chain map modulo `U`), with `p_B j'' = j''` and the cascade
  chosen to kill `j_W j''` (`RelLift.exists_cascade_comp_jHom`: this gives `hi : j_W i = 0`).
* `exists_of_quotPair`: a Poincaré pair `Y` of `A/U` on `W/U` (idempotent `1` on `[lo, N + 2]`,
  `0` elsewhere) lifts to a triad `T` with top Poincaré modulo `U`, `p_E = 1_{[lo, N+2]}`.

## Consumer theorems (module 17)

* `nullCobordant_lift_of_quotPair` (`LiftingPairNull`): `P` in `U`, `W` Poincaré on `P`, `W/U`
  bounds `Y` over `A/U` (free on `[0, N + 2]`) ⟹ `NullCobordant (P.lift hP)` over `Kar(U)`
  (lift, compress, cut, dominate: `PairOn.nullCobordant_lift_of_contractibleMod`).  Variants:
  `nullCobordant_lift_of_isPoincareTopMod`, `nullCobordant_lift_of_relBd(')`.
* `exists_relCobordant_of_quotPair` (`LiftingClosedSub`, connected case `Y` in `[1, N + 2]`):
  `W` is cobordant rel `P` (a Poincaré triad, the trace) to a Poincaré pair `Z` on `P` whose top is
  contractible modulo `U`.

## Deviations from the blueprint

* The output triad has face `W` itself (`W' = W`) and top `M = Σ⁻¹Cone(Φ_W)` (not `E`); `∂Z = P`
  on the nose.  The Wall two-out-of-three is not used: each Poincaré condition is proved directly.
* The triad (trace) is only built when `p_E` lives in `[1, N + 2]`; in general degrees only the
  face `Z` is produced (up to Kar equivalence), which is all that `LiftingPairNull` needs.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex homotopyCofiber
  HSFormal.Compression BoundaryConstruction

noncomputable section

attribute [local implicit_reducible] PairData.toPairOn PairOn.toPair SymPair.map SymPair.closedOfIsZero
  TriadOn.ofRel

variable {V : Type*} [Category V] [Preadditive V] [HasBinaryBiproducts V] {J : StrictInvolution V}
  {N : ℤ} {P : SymPoincare J N} {W : PairData P}

/-! ### Duals of cone differentials -/

section ConeStarD

variable {A B : ChainComplex V ℤ} (f : A ⟶ B)

@[reassoc]
lemma bcrel_star_fstX_star_d (i i' k : ℤ) (hi : (ComplexShape.down ℤ).Rel i i')
    (hk : (ComplexShape.down ℤ).Rel i' k) :
    J.star (fstX f i' k hk) ≫ J.star (homotopyCofiber.d f i i') =
      -J.star (A.d i' k) ≫ J.star (fstX f i i' hi) :=
  cone.star_fstX_d f i i' k hi hk

@[reassoc]
lemma bcrel_star_sndX_star_d (i i' : ℤ) (hi : (ComplexShape.down ℤ).Rel i i') :
    J.star (sndX f i') ≫ J.star (homotopyCofiber.d f i i') =
      J.star (f.f i') ≫ J.star (fstX f i i' hi) + J.star (B.d i i') ≫ J.star (sndX f i) :=
  cone.star_sndX_d f i i' hi

@[reassoc]
lemma star_fstX_star_inlX_of_eq {i k k' : ℤ} (h : (ComplexShape.down ℤ).Rel i k)
    (h' : (ComplexShape.down ℤ).Rel i k') :
    J.star (fstX f i k h) ≫ J.star (inlX f k' i h') =
      (A.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h h'; omega)).hom :=
  cone.star_fstX_inlX' f h h'

lemma star_fstX_eq {i k k' : ℤ} (h : (ComplexShape.down ℤ).Rel i k)
    (h' : (ComplexShape.down ℤ).Rel i k') :
    J.star (fstX f i k' h') = (A.XIsoOfEq (by simp only [ComplexShape.down_Rel] at h h'; omega :
      k' = k)).hom ≫ J.star (fstX f i k h) := by
  obtain rfl : k' = k := by simp only [ComplexShape.down_Rel] at h h'; omega
  simp

end ConeStarD

section ConeMapStar

variable {B D B' D' : ChainComplex V ℤ} {j : B ⟶ D} {j' : B' ⟶ D'} {m : B ⟶ B'} {n : D ⟶ D'}
  (hmn : m ≫ j' = j ≫ n)

@[reassoc (attr := simp)]
lemma star_coneMap_f_star_inrX (i : ℤ) :
    J.star ((coneMap m n hmn).f i) ≫ J.star (inrX j i) = J.star (inrX j' i) ≫ J.star (n.f i) := by
  rw [← J.star_comp, ← J.star_comp, inrX_coneMap_f]

@[reassoc (attr := simp)]
lemma star_coneMap_f_star_inlX (i k : ℤ) (hk : (ComplexShape.down ℤ).Rel i k) :
    J.star ((coneMap m n hmn).f i) ≫ J.star (inlX j k i hk) =
      J.star (inlX j' k i hk) ≫ J.star (m.f k) := by
  rw [← J.star_comp, ← J.star_comp, inlX_coneMap_f]
end ConeMapStar

/-! ### Homotopy relations in top-component form -/

section HTopComm

variable {D : ChainComplex V ℤ} {M : ℤ} {f : dualComplex J M D ⟶ D}

omit [HasBinaryBiproducts V] in
/-- The homotopy relation `f = δ H + H d` of `H : f ≃ 0` in terms of top components. -/
lemma hTop_hom_comm (H : Homotopy f 0) (i : ℤ) : f.f i =
    i.negOnePow • J.star (D.d (M - i + 1) (M - i)) ≫
      (D.XIsoOfEq (by omega : M - i + 1 = M + 1 - i)).hom ≫ hTop H i +
    (D.XIsoOfEq (by omega : M - i = M + 1 - (i + 1))).hom ≫ hTop H (i + 1) ≫ D.d (i + 1) i := by
  have h := H.comm i
  rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
    prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp), zero_f, add_zero] at h
  rw [h, hTop_eq H (i - 1) i (by omega), hTop_eq H i (i + 1) rfl]
  simp only [Linear.units_smul_comp, assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc,
    XIsoOfEq_rfl, Iso.refl_hom, id_comp]
  rw [star_d_XIsoOfEq_assoc D (M - i) (by omega : M - i + 1 = M - (i - 1))]

end HTopComm

/-! ### Generic Kar lemmas -/

section GenericKar

/-- Maps into a cone object are determined by the dual projections `inlX^*`, `inrX^*`. -/
lemma cone_ext_to_star {B D : ChainComplex V ℤ} (j : B ⟶ D) {A : V} (i k : ℤ)
    (h : (ComplexShape.down ℤ).Rel i k) {f g : A ⟶ (cone j).X i}
    (h₁ : f ≫ J.star (inlX j k i h) = g ≫ J.star (inlX j k i h))
    (h₂ : f ≫ J.star (inrX j i) = g ≫ J.star (inrX j i)) : f = g := by
  have e : 𝟙 ((cone j).X i) = J.star (inlX j k i h) ≫ J.star (fstX j i k h) +
      J.star (inrX j i) ≫ J.star (sndX j i) := by
    rw [← J.star_comp, ← J.star_comp, ← J.star_add, ← cone.id_X j i k h]
    simp
  rw [← comp_id f, ← comp_id g, e]
  simp only [comp_add, ← assoc, h₁, h₂]

variable {K M Q : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q} {i : K ⟶ M}
  {q : M ⟶ Q}

omit [HasBinaryBiproducts V] in
/-- A degreewise split sequence whose maps commute with idempotents is a Kar split sequence. -/
def KarSplit.ofDegreewise (S : DegreewiseSplit i q) (heK : eK ≫ eK = eK) (heM : eM ≫ eM = eM)
    (heQ : eQ ≫ eQ = eQ) (hi : eK ≫ i = i ≫ eM) (hq : eM ≫ q = q ≫ eQ) :
    KarSplit eK eM eQ i q where
  t n := eM.f n ≫ S.t n ≫ eK.f n
  s n := eQ.f n ≫ S.s n ≫ eM.f n
  t_kar n := by simp only [← assoc, idem_f heM]; simp only [assoc, idem_f heK]
  s_kar n := by simp only [← assoc, idem_f heQ]; simp only [assoc, idem_f heM]
  it n := by
    have h : i.f n ≫ eM.f n = eK.f n ≫ i.f n := by rw [← comp_f, ← comp_f, hi]
    rw [reassoc_of% h, S.it_assoc, idem_f heK]
  sq n := by
    have h : eM.f n ≫ q.f n = q.f n ≫ eQ.f n := by rw [← comp_f, ← comp_f, hq]
    rw [assoc, assoc, h, S.sq_assoc, idem_f heQ]
  total n := by
    have h₁ : i.f n ≫ eM.f n = eK.f n ≫ i.f n := by rw [← comp_f, ← comp_f, hi]
    have h₂ : eM.f n ≫ q.f n = q.f n ≫ eQ.f n := by rw [← comp_f, ← comp_f, hq]
    have e : eM.f n ≫ (S.t n ≫ i.f n + q.f n ≫ S.s n) ≫ eM.f n = eM.f n := by
      rw [S.total, id_comp, idem_f heM]
    simp only [comp_add, add_comp, assoc] at e ⊢
    rw [← h₁, ← reassoc_of% h₂]
    exact e

/-- The Kar split sequence `0 ⟶ Σ⁻¹D ⟶ Σ⁻¹Cone(j) ⟶ B ⟶ 0`. -/
def desuspConeKarSplit {B D : ChainComplex V ℤ} (j : B ⟶ D) {pB : B ⟶ B} {pD : D ⟶ D}
    (hB : pB ≫ pB = pB) (hD : pD ≫ pD = pD) (h : pB ≫ j = j ≫ pD) :
    KarSplit (desuspMap pD) (desuspMap (coneMap pB pD h)) pB (desuspMap (inr j)) (coneFst j) :=
  KarSplit.ofDegreewise (coneSplit j) (by rw [← desuspMap_comp, hD])
    (by rw [← desuspMap_comp, coneMap_idem _ hB hD]) hB
    (by rw [← desuspMap_comp, ← desuspMap_comp]; congr 1; ext n; simp)
    (by ext n; simp)

omit [HasBinaryBiproducts V] in
lemma IsKarEquiv.desuspMap' {X Y : ChainComplex V ℤ} {e : X ⟶ X} {e' : Y ⟶ Y} {f : X ⟶ Y}
    (h : IsKarEquiv e e' f) : IsKarEquiv (desuspMap e) (desuspMap e') (desuspMap f) := by
  obtain ⟨g, hg, ⟨H₁⟩, ⟨H₂⟩⟩ := h
  exact ⟨desuspMap g, by rw [← desuspMap_comp, ← desuspMap_comp, hg],
    ⟨homotopyCongr (desuspHomotopy H₁) rfl rfl⟩, ⟨homotopyCongr (desuspHomotopy H₂) rfl rfl⟩⟩

section DesuspCone

variable {B D : ChainComplex V ℤ} (j : B ⟶ D) {pB : B ⟶ B} {pD : D ⟶ D} (h : pB ≫ j = j ≫ pD)

lemma desuspMap_inr_comm :
    desuspMap pD ≫ desuspMap (inr j) = desuspMap (inr j) ≫ desuspMap (coneMap pB pD h) := by
  rw [← desuspMap_comp, ← desuspMap_comp]; congr 1; ext n; simp

lemma coneFst_comm : desuspMap (coneMap pB pD h) ≫ coneFst j = coneFst j ≫ pB := by
  ext n; simp
end DesuspCone


end GenericKar

namespace TriadOn

variable (T : TriadOn W (PairData.zero P))

omit [HasBinaryBiproducts V] in
lemma i₁_eq_zero : T.i₁ = 0 := by
  have h := T.i₁_kar
  simp only [PairData.zero_pD, zero_comp] at h
  exact h.symm

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma j_comp_i₀ : W.j ≫ T.i₀ = 0 := by
  have h := T.comm
  simpa using h

omit [HasBinaryBiproducts V] in
@[reassoc (attr := simp)]
lemma j_f_comp_i₀_f (r : ℤ) : W.j.f r ≫ T.i₀.f r = 0 := by
  rw [← comp_f, T.j_comp_i₀, zero_f]

/-- The chain map `Cone(i₁ = 0) ⟶ E`, `(x, e) ↦ e`. -/
def coneSnd : cone T.i₁ ⟶ T.E :=
  desc T.i₁ (𝟙 T.E) (Homotopy.ofEq (by rw [comp_id]; exact T.i₁_eq_zero))

@[reassoc (attr := simp)]
lemma inrX_coneSnd_f (r : ℤ) : inrX T.i₁ r ≫ T.coneSnd.f r = 𝟙 _ := by
  simp [coneSnd]

@[reassoc (attr := simp)]
lemma inlX_coneSnd_f (r k : ℤ) (h : (ComplexShape.down ℤ).Rel k r) :
    inlX T.i₁ r k h ≫ T.coneSnd.f k = 0 := by
  simp [coneSnd, Homotopy.ofEq]

/-- The top duality of the triad with empty second face, `Ψ₀ : Cone(i)^{N+2-*} ⟶ E`,
`Ψ₀(α, β) = δφ β + (-1)^{r+1} i δφ_W α`. -/
def Ψ₀ : dualComplex J (N + 1 + 1) (cone T.i₀) ⟶ T.E := T.Ψ ≫ T.coneSnd

lemma Ψ₀_f (r : ℤ) : T.Ψ₀.f r = J.star (inrX T.i₀ (N + 1 + 1 - r)) ≫ T.top r +
    (r + 1).negOnePow • J.star (inlX T.i₀ (N + 1 - r) (N + 1 + 1 - r) (down_rel_sub (N + 1) r)) ≫
      relTop W.δφ r ≫ T.i₀.f r := by
  simp [Ψ₀, ΨF]

/-- `Φ = TΨ₀ : E^{N+2-*} ⟶ Cone(i)`, `Φ(β) = (-δφ_W i^* β, δφ β)`. -/
def Φ : dualComplex J (N + 1 + 1) T.E ⟶ cone T.i₀ := transposeHom J (N + 1 + 1) T.Ψ₀

@[reassoc (attr := simp)]
lemma Φ_f_sndX (r : ℤ) : T.Φ.f r ≫ sndX T.i₀ r = T.top r := by
  rw [Φ, transposeHom_f, Linear.units_smul_comp, assoc,
    eqToHom_sndX (sub_sub_cancel (N + 1 + 1) r), Ψ₀_f]
  simp only [J.star_add, J.star_comp, J.star_star, J.star_units_smul, add_comp, assoc,
    inrX_sndX_assoc, Linear.units_smul_comp, inlX_sndX_assoc, zero_comp, comp_zero, smul_zero,
    add_zero]
  exact hTop_transpose T.δφ T.symm r

@[reassoc (attr := simp)]
lemma Φ_f_fstX (r : ℤ) : T.Φ.f r ≫ fstX T.i₀ r (r - 1) (down_rel_pred r) =
    -(J.star (T.i₀.f (N + 1 + 1 - r)) ≫
      (W.D.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - (r - 1))).hom ≫ relTop W.δφ (r - 1)) := by
  rw [Φ, transposeHom_f, Linear.units_smul_comp, assoc,
    eqToHom_fstX (sub_sub_cancel (N + 1 + 1) r) _ (down_rel_sub (N + 1) (N + 1 + 1 - r)), Ψ₀_f]
  simp only [J.star_add, J.star_comp, J.star_star, J.star_units_smul, add_comp, assoc,
    inrX_fstX_assoc, Linear.units_smul_comp, inlX_fstX_assoc, zero_comp, comp_zero, zero_add]
  rw [relTop_eq_hTop, star_hTop W.δφ W.symm (N + 1 + 1 - r) (r - 1) (by omega)]
  simp only [Linear.units_smul_comp, Linear.comp_units_smul, smul_smul, assoc]
  simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans, eqToHom_refl, comp_id]
  conv_rhs => rw [← one_smul ℤˣ (J.star _ ≫ _), ← Units.neg_smul]
  congr 1
  triad_sign_tac

@[reassoc (attr := simp)]
lemma Φ_f_fstX' (r k : ℤ) (h : (ComplexShape.down ℤ).Rel r k) : T.Φ.f r ≫ fstX T.i₀ r k h =
    -(J.star (T.i₀.f (N + 1 + 1 - r)) ≫
      (W.D.XIsoOfEq (by simp at h; omega : N + 1 + 1 - r = N + 1 - k)).hom ≫ relTop W.δφ k) := by
  obtain rfl : k = r - 1 := by simp at h; omega
  exact T.Φ_f_fstX r

@[reassoc]
lemma star_fstX_star_Φ_f (r k : ℤ) (h : (ComplexShape.down ℤ).Rel r k) :
    J.star (fstX T.i₀ r k h) ≫ J.star (T.Φ.f r) =
      -(J.star (relTop W.δφ k) ≫ (W.D.XIsoOfEq (by simp at h; omega : N + 1 - k =
        N + 1 + 1 - r)).hom ≫ T.i₀.f (N + 1 + 1 - r)) := by
  rw [← J.star_comp, Φ_f_fstX']
  simp [J.star_comp]

@[reassoc]
lemma star_sndX_star_Φ_f (r : ℤ) : J.star (sndX T.i₀ r) ≫ J.star (T.Φ.f r) = J.star (T.top r) := by
  rw [← J.star_comp, Φ_f_sndX]

lemma Φ_f (r : ℤ) : T.Φ.f r = T.top r ≫ inrX T.i₀ r -
    (J.star (T.i₀.f (N + 1 + 1 - r)) ≫
      (W.D.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - (r - 1))).hom ≫ relTop W.δφ (r - 1)) ≫
        inlX T.i₀ (r - 1) r (down_rel_pred r) := by
  apply ext_to_X T.i₀ r (r - 1) (down_rel_pred r) <;> simp

/-- `Ψ₀` is a Kar morphism `(Cone(i)^{N+2-*}, (p_D ⊕ p_E)^*) ⟶ (E, p_E)`. -/
lemma Ψ₀_kar : dualHom J (N + 1 + 1) T.coneIdem₀ ≫ T.Ψ₀ ≫ T.pE = T.Ψ₀ := by
  have h : T.coneIdem₁ ≫ T.coneSnd = T.coneSnd ≫ T.pE := by
    ext n
    apply ext_from_X T.i₁ (n - 1) n (down_rel_pred n) <;> simp
  have hΨ := T.Ψ_kar
  rw [Ψ₀, assoc, ← h, ← assoc T.Ψ, ← assoc, hΨ]

/-- `Φ` is a Kar morphism `(E^{N+2-*}, p_E^*) ⟶ (Cone(i), p_D ⊕ p_E)`. -/
lemma Φ_kar : dualHom J (N + 1 + 1) T.pE ≫ T.Φ ≫ T.coneIdem₀ = T.Φ :=
  transposeHom_kar T.Ψ₀_kar

lemma Φ_comm : dualHom J (N + 1 + 1) T.pE ≫ T.Φ = T.Φ ≫ T.coneIdem₀ :=
  comm_of_kar (dualHom_idem T.pE_idem) (coneMap_idem _ W.pD_idem T.pE_idem) T.Φ_kar

/-! ### The new face `Z = (j_Z : C ⟶ Σ⁻¹Cone(Φ))` -/

/-- **The new face** `Z_D = Σ⁻¹Cone(Φ)`: `(Z_D)_r = E^{N+2-r} ⊕ D_r ⊕ E_{r+1}`, with
`d(a, x, e) = (δa, δφ_W i^* a + dx, -δφ a - ix - de)`. -/
abbrev ZD : ChainComplex V ℤ := desusp (cone T.Φ)

/-- The Kar idempotent `p_E^* ⊕ p_D ⊕ p_E` of `Z_D`. -/
abbrev pZ : T.ZD ⟶ T.ZD := desuspMap (coneMap (dualHom J (N + 1 + 1) T.pE) T.coneIdem₀ T.Φ_comm)

lemma pZ_idem : T.pZ ≫ T.pZ = T.pZ := by
  rw [← desuspMap_comp, coneMap_idem _ (dualHom_idem T.pE_idem)
    (coneMap_idem _ W.pD_idem T.pE_idem)]

/-- The boundary map `j_Z : C ⟶ Z_D`, `c ↦ (0, jc, 0)` (a chain map since `j i = 0`). -/
def jZ : P.C ⟶ T.ZD where
  f r := W.j.f r ≫ inlX T.i₀ r (r + 1) (down_rel_succ r) ≫ inrX T.Φ (r + 1)
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    simp [inlX_d_assoc T.i₀ (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _)]

@[simp]
lemma jZ_f (r : ℤ) : (T.jZ).f r = W.j.f r ≫ inlX T.i₀ r (r + 1) (down_rel_succ r) ≫
    inrX T.Φ (r + 1) := rfl

/-- The sign `τ_k = (-1)^{k + (k+1)(N-k)}` of the `E_{k+1}`-component of the relative structure. -/
abbrev τ (N k : ℤ) : ℤˣ := (k + (k + 1) * (N - k)).negOnePow

/-- The top component `R : Z_D^{N+1-k} ⟶ (Z_D)_k` (source `(Z_D)_s`, `s + k = N + 1`) of the
relative structure of `Z`: in the dual coordinates `(a', x', e') ∈ E_{k+1} ⊕ D^{N+1-k} ⊕ E^{N+2-k}`
of `(Z_D)_s`, `R(a', x', e') = ((-1)^{k+1} e', δφ_W x', τ_k a')`. -/
def R (s k : ℤ) (h : s + k = N + 1) : T.ZD.X s ⟶ T.ZD.X k :=
  (k + 1).negOnePow • (J.star (inrX T.Φ (s + 1)) ≫ J.star (inrX T.i₀ (s + 1)) ≫
      (T.E.XIsoOfEq (by omega : s + 1 = N + 1 + 1 - k)).hom ≫
        inlX T.Φ k (k + 1) (down_rel_succ k)) +
    J.star (inrX T.Φ (s + 1)) ≫ J.star (inlX T.i₀ s (s + 1) (down_rel_succ s)) ≫
      (W.D.XIsoOfEq (by omega : s = N + 1 - k)).hom ≫ relTop W.δφ k ≫
        inlX T.i₀ k (k + 1) (down_rel_succ k) ≫ inrX T.Φ (k + 1) +
    τ N k • (J.star (inlX T.Φ s (s + 1) (down_rel_succ s)) ≫
      (T.E.XIsoOfEq (by omega : N + 1 + 1 - s = k + 1)).hom ≫ inrX T.i₀ (k + 1) ≫
        inrX T.Φ (k + 1))

set_option maxHeartbeats 400000 in
/-- The relative cycle condition for `R`: `j_Z φ j_Z^* = δ R + R d`. -/
lemma R_comm (i : ℤ) : (dualHom J N T.jZ ≫ P.φ ≫ T.jZ).f i =
    ((dualComplex J N T.ZD).d i (i - 1) ≫ T.R (N - (i - 1)) i (by omega) :
      T.ZD.X (N - i) ⟶ T.ZD.X i) + T.R (N - i) (i + 1) (by omega) ≫ T.ZD.d (i + 1) i := by
  have hs : (ComplexShape.down ℤ).Rel (N - (i - 1) + 1) (N - i + 1) := by simp; omega
  apply cone.ext_star (J := J) T.Φ (N - i + 1) (N - i) (down_rel_succ _)
  · apply ext_to_X T.Φ (i + 1) i (down_rel_succ _)
    · simp [R]
    · apply ext_to_X T.i₀ (i + 1) i (down_rel_succ _)
      · simp [R, J.star_comp]
      · simp [R, J.star_comp, bcrel_star_fstX_star_d_assoc _ _ _ _ hs (down_rel_succ _),
          star_fstX_star_inlX_of_eq_assoc,
          ]
        simp only [dualComplex_XIsoOfEq_hom, XIsoOfEq_hom_comp_XIsoOfEq_hom, d_comp_XIsoOfEq_hom,
          smul_smul]
        rw [eq_comm, ← sub_eq_add_neg, sub_eq_zero]
        congr 1
        triad_sign_tac
  · apply cone.ext_star (J := J) T.i₀ (N - i + 1) (N - i) (down_rel_succ _)
    · apply ext_to_X T.Φ (i + 1) i (down_rel_succ _)
      · simp [R]
      · apply ext_to_X T.i₀ (i + 1) i (down_rel_succ _)
        · simp [R, J.star_comp, bcrel_star_sndX_star_d_assoc _ _ _ hs,
            bcrel_star_fstX_star_d_assoc _ _ _ _ hs (down_rel_succ _),
            star_fstX_star_inlX_of_eq_assoc,
            d_fstX T.i₀ (i + 1 + 1) (i + 1) i (down_rel_succ _) (down_rel_succ _),
            star_fstX_star_Φ_f_assoc]
          exact hTop_hom_comm W.δφ i
        · simp [R, J.star_comp, bcrel_star_sndX_star_d_assoc _ _ _ hs,
            bcrel_star_fstX_star_d_assoc _ _ _ _ hs (down_rel_succ _),
            star_fstX_star_inlX_of_eq_assoc,
            d_sndX T.i₀ (i + 1 + 1) (i + 1) (down_rel_succ _),
            star_fstX_star_Φ_f_assoc]
          rw [relTop_eq_hTop, star_hTop W.δφ W.symm (N - i) (i + 1) (by omega)]
          simp only [Linear.units_smul_comp, assoc, smul_smul,
            dualComplex_XIsoOfEq_hom, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc,
            XIsoOfEq_hom_comp_XIsoOfEq_hom, XIsoOfEq_comp_f_comp_XIsoOfEq]
          rw [show τ N i * (i.negOnePow * ((i + 1) * (N + 1 - (i + 1))).negOnePow) = 1 by
            simp only [τ]; triad_sign_tac]
          simp
    · apply ext_to_X T.Φ (i + 1) i (down_rel_succ _)
      · simp [R, J.star_comp, bcrel_star_sndX_star_d_assoc _ _ _ hs,
          star_fstX_star_inlX_of_eq_assoc,
          d_fstX T.Φ (i + 1 + 1) (i + 1) i (down_rel_succ _) (down_rel_succ _)]
        simp only [star_d_XIsoOfEq, smul_smul]
        rw [show (i + 1).negOnePow * i.negOnePow = -1 by triad_sign_tac,
          show (i + 1 + 1).negOnePow * (i + 1).negOnePow = -1 by triad_sign_tac]
        simp
      · apply ext_to_X T.i₀ (i + 1) i (down_rel_succ _)
        · simp [R, J.star_comp, bcrel_star_sndX_star_d_assoc _ _ _ hs,
            star_fstX_star_inlX_of_eq_assoc,
            d_sndX_assoc T.Φ (i + 1 + 1) (i + 1) (down_rel_succ _),
            d_fstX T.i₀ (i + 1 + 1) (i + 1) i (down_rel_succ _) (down_rel_succ _),
            star_sndX_star_Φ_f_assoc]
          simp only [← star_f_XIsoOfEq_assoc, XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc]
          rw [show (i + 1 + 1).negOnePow = i.negOnePow by
            rw [Int.negOnePow_succ, Int.negOnePow_succ, neg_neg]]
          simp
        · simp [R, J.star_comp, bcrel_star_sndX_star_d_assoc _ _ _ hs,
            star_fstX_star_inlX_of_eq_assoc,
            d_sndX_assoc T.Φ (i + 1 + 1) (i + 1) (down_rel_succ _),
            d_sndX T.i₀ (i + 1 + 1) (i + 1) (down_rel_succ _),
            star_sndX_star_Φ_f_assoc]
          rw [star_hTop T.δφ T.symm (N - i + 1) (i + 1) (by omega)]
          simp only [Linear.units_smul_comp, assoc, smul_smul,
            dualComplex_XIsoOfEq_hom,
            XIsoOfEq_hom_comp_XIsoOfEq_hom, XIsoOfEq_rfl, Iso.refl_hom, comp_id]
          rw [show τ N i * (i.negOnePow * ((i + 1) * (N + 1 + 1 - (i + 1))).negOnePow) =
            -(i + 1 + 1).negOnePow by simp only [τ]; triad_sign_tac]
          simp

/-- `R` is self-transposed: `R^* = (-1)^{k(N+1-k)} R`. -/
lemma star_R (s k : ℤ) (h : s + k = N + 1) :
    J.star (T.R s k h) = (k * (N + 1 - k)).negOnePow • T.R k s (by omega) := by
  obtain rfl : s = N + 1 - k := by omega
  apply cone.ext_star (J := J) T.Φ (k + 1) k (down_rel_succ _)
  · apply ext_to_X T.Φ (N + 1 - k + 1) (N + 1 - k) (down_rel_succ _)
    · simp [R, J.star_comp, J.star_add, J.star_units_smul]
    · apply ext_to_X T.i₀ (N + 1 - k + 1) (N + 1 - k) (down_rel_succ _)
      · simp [R, J.star_comp, J.star_add, J.star_units_smul]
      · simp [R, J.star_comp, J.star_add, J.star_units_smul, smul_smul]
        congr 1
        simp only [τ]
        triad_sign_tac
  · apply cone.ext_star (J := J) T.i₀ (k + 1) k (down_rel_succ _)
    · apply ext_to_X T.Φ (N + 1 - k + 1) (N + 1 - k) (down_rel_succ _)
      · simp [R, J.star_comp, J.star_add, J.star_units_smul]
      · apply ext_to_X T.i₀ (N + 1 - k + 1) (N + 1 - k) (down_rel_succ _)
        · simp [R, J.star_comp, J.star_add, J.star_units_smul]
          rw [relTop_eq_hTop, star_hTop W.δφ W.symm k (N + 1 - k) (by omega)]
          simp only [XIsoOfEq, eqToIso.hom, eqToHom_refl, comp_id]
          congr 1
          congr 1
          ring
        · simp [R, J.star_comp, J.star_add, J.star_units_smul]
    · apply ext_to_X T.Φ (N + 1 - k + 1) (N + 1 - k) (down_rel_succ _)
      · simp [R, J.star_comp, J.star_add, J.star_units_smul, smul_smul]
        congr 1
        simp only [τ]
        triad_sign_tac
      · apply ext_to_X T.i₀ (N + 1 - k + 1) (N + 1 - k) (down_rel_succ _)
        · simp [R, J.star_comp, J.star_add, J.star_units_smul]
        · simp [R, J.star_comp, J.star_add, J.star_units_smul]

/-- `R` commutes with the Kar idempotents. -/
@[reassoc]
lemma R_comm_pZ (s k : ℤ) (h : s + k = N + 1) :
    J.star (T.pZ.f s) ≫ T.R s k h = T.R s k h ≫ T.pZ.f k := by
  simp [R, star_f_XIsoOfEq_assoc, XIsoOfEq_hom_naturality_assoc]

@[reassoc]
lemma R_cast (s s' k : ℤ) (hs : s = s') (h : s + k = N + 1) (h' : s' + k = N + 1) :
    (T.ZD.XIsoOfEq hs).hom ≫ T.R s' k h' = T.R s k h := by
  subst hs; simp

lemma R_pZ_eqToHom (s k k' : ℤ) (hk : k = k') (h : s + k = N + 1) (h' : s + k' = N + 1) :
    T.R s k h ≫ T.pZ.f k ≫ eqToHom (congrArg T.ZD.X hk) = T.R s k' h' ≫ T.pZ.f k' := by
  subst hk; simp

@[reassoc (attr := simp)]
lemma jZ_pZ : T.jZ ≫ T.pZ = T.jZ := by
  ext r
  simp

@[reassoc (attr := simp)]
lemma jZ_f_pZ_f (r : ℤ) : T.jZ.f r ≫ T.pZ.f r = T.jZ.f r := by
  rw [← comp_f, jZ_pZ]

@[reassoc (attr := simp)]
lemma p_jZ : P.p ≫ T.jZ = T.jZ := by
  ext r
  simp

lemma jZ_kar : P.p ≫ T.jZ ≫ T.pZ = T.jZ := by simp

/-- **The relative structure of the new face** `δφ_Z : j_Z φ j_Z^* ≃ 0`, with top components
`R ≫ p_Z`. -/
def δφZ : Homotopy (dualHom J N T.jZ ≫ P.φ ≫ T.jZ) 0 where
  hom s k := if h : s + 1 = k then T.R (N - s) k (by omega) ≫ T.pZ.f k else 0
  zero s k hsk := dite_eq_right (by simp at hsk; omega)
  comm i := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel i (i - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (i + 1) i by simp),
      dite_eq_left (by omega : i - 1 + 1 = i), dite_eq_left rfl, zero_f, add_zero]
    have hp : T.pZ.f (i + 1) ≫ T.ZD.d (i + 1) i = T.ZD.d (i + 1) i ≫ T.pZ.f i := T.pZ.comm _ _
    have hj : (dualHom J N T.jZ ≫ P.φ ≫ T.jZ).f i ≫ T.pZ.f i =
        (dualHom J N T.jZ ≫ P.φ ≫ T.jZ).f i := by
      simp
    rw [assoc, hp, ← hj, T.R_comm i]
    simp only [add_comp, assoc]

lemma δφZ_hom_succ (s : ℤ) : T.δφZ.hom s (s + 1) = T.R (N - s) (s + 1) (by omega) ≫ T.pZ.f (s + 1) :=
  dite_eq_left rfl

lemma relTop_δφZ (r : ℤ) : relTop T.δφZ r = T.R (N + 1 - r) r (by omega) ≫ T.pZ.f r := by
  rw [relTop, show T.δφZ.hom (r - 1) r = T.R (N - (r - 1)) r (by omega) ≫ T.pZ.f r from
    dite_eq_left (by omega), R_cast_assoc]

lemma δφZ_kar (r r' : ℤ) :
    (dualHom J N T.pZ).f r ≫ T.δφZ.hom r r' ≫ T.pZ.f r' = T.δφZ.hom r r' := by
  by_cases h : r + 1 = r'
  · simp only [δφZ, dite_eq_left h, dualHom_f, assoc, idem_f T.pZ_idem]
    rw [← assoc, R_comm_pZ, assoc, idem_f T.pZ_idem]
  · simp [δφZ, dite_eq_right h]

lemma δφZ_symm : IsSymmHomotopy J N T.δφZ := by
  rw [IsSymmHomotopy, transposeHomotopy_hom]
  funext r r'
  simp only [transposeHomFamily]
  by_cases h : r + 1 = r'
  · subst h
    rw [show T.δφZ.hom (N - (r + 1)) (N - r) =
      T.R (N - (N - (r + 1))) (N - r) (by omega) ≫ T.pZ.f (N - r) from dite_eq_left (by omega),
      δφZ_hom_succ]
    conv_lhs => rw [J.star_comp, star_R, Linear.comp_units_smul, R_comm_pZ, bidual_hom_f,
      Linear.comp_units_smul]
    simp only [assoc, Linear.units_smul_comp, smul_smul]
    rw [R_pZ_eqToHom (h' := by omega), show (r + 1).negOnePow * (((r + 1) * (N - (r + 1))).negOnePow *
      ((N - r) * (N + 1 - (N - r))).negOnePow) = 1 by triad_sign_tac, one_smul]
    omega
  · have h' : ¬ N - r' + 1 = N - r := by omega
    simp [δφZ, dite_eq_right h, dite_eq_right h']

/-! ### Poincaré duality of the new face -/

/-- The inclusion `(Cone(j)^{N+1-*})_r ⟶ (Cone(j_Z)^{N+1-*})_r`, `(γ, x') ↦ (γ, (0, x', 0))`. -/
def ιC (r : ℤ) : (cone W.j).X (N + 1 - r) ⟶ (cone T.jZ).X (N + 1 - r) :=
  J.star (inlX W.j (N - r) (N + 1 - r) (down_rel_sub N r)) ≫
      J.star (fstX T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)) +
    J.star (inrX W.j (N + 1 - r)) ≫ J.star (fstX T.i₀ (N + 1 - r + 1) (N + 1 - r) (down_rel_succ _)) ≫
      J.star (sndX T.Φ (N + 1 - r + 1)) ≫ J.star (sndX T.jZ (N + 1 - r))

/-- The inclusion `E_{r+1} ⟶ (Cone(j_Z)^{N+1-*})_r` of the `a'`-coordinate. -/
def ιE (r : ℤ) : T.E.X (r + 1) ⟶ (cone T.jZ).X (N + 1 - r) :=
  (T.E.XIsoOfEq (by omega : r + 1 = N + 1 + 1 - (N + 1 - r))).hom ≫
    J.star (fstX T.Φ (N + 1 - r + 1) (N + 1 - r) (down_rel_succ _)) ≫ J.star (sndX T.jZ (N + 1 - r))

/-- `i_K : Σ⁻¹Cone(Ψ_W i) ⟶ Cone(j_Z)^{N+1-*}`. -/
def iKF (r : ℤ) : (desusp (cone (relDuality W.δφ ≫ T.i₀))).X r ⟶
    (dualComplex J (N + 1) (cone T.jZ)).X r :=
  fstX (relDuality W.δφ ≫ T.i₀) (r + 1) r (down_rel_succ r) ≫ T.ιC r +
    τ N r • sndX (relDuality W.δφ ≫ T.i₀) (r + 1) ≫ T.ιE r

abbrev ψi : dualComplex J (N + 1) (cone W.j) ⟶ T.E := relDuality W.δφ ≫ T.i₀

lemma iKF_comm_γ (r : ℤ) :
    J.star (fstX W.j (N + 1 - (r + 1)) (N - (r + 1)) (down_rel_sub N (r + 1))) ≫
      inlX T.ψi (r + 1) (r + 1 + 1) (down_rel_succ _) ≫ T.iKF (r + 1) ≫
        (dualComplex J (N + 1) (cone T.jZ)).d (r + 1) r =
    J.star (fstX W.j (N + 1 - (r + 1)) (N - (r + 1)) (down_rel_sub N (r + 1))) ≫
      inlX T.ψi (r + 1) (r + 1 + 1) (down_rel_succ _) ≫
        (desusp (cone T.ψi)).d (r + 1) r ≫ T.iKF r := by
  have h1 : (ComplexShape.down ℤ).Rel (N + 1 - r) (N + 1 - (r + 1)) := by simp; omega
  have h2 : (ComplexShape.down ℤ).Rel (N + 1 - r + 1) (N + 1 - (r + 1) + 1) := by simp; omega
  apply cone_ext_to_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp [iKF, ιC, ιE, J.star_comp, d_fstX_assoc _ _ _ _ (down_rel_succ (r + 1)) (down_rel_succ r),
      d_sndX_assoc _ _ _ (down_rel_succ (r + 1)),
      bcrel_star_fstX_star_d_assoc _ _ _ _ h1 (down_rel_sub N (r + 1)),
      bcrel_star_fstX_star_d_assoc _ _ _ _ h2 (down_rel_succ _), bcrel_star_sndX_star_d_assoc _ _ _ h2,
      star_fstX_star_inlX_of_eq_assoc,
      bcrel_star_fstX_star_d _ _ _ _ h1 (down_rel_sub N (r + 1)), bcrel_star_sndX_star_d _ _ _ h1,
      star_fstX_star_inlX_of_eq, star_fstX_star_Φ_f_assoc,
      star_fstX_eq T.i₀ (down_rel_succ (N + 1 - r)) h2, star_fstX_eq T.Φ (down_rel_succ (N + 1 - r)) h2]
  · simp [iKF, ιC, ιE, J.star_comp, d_fstX_assoc _ _ _ _ (down_rel_succ (r + 1)) (down_rel_succ r),
      d_sndX_assoc _ _ _ (down_rel_succ (r + 1)),
      bcrel_star_fstX_star_d_assoc _ _ _ _ h1 (down_rel_sub N (r + 1)),
      bcrel_star_fstX_star_d_assoc _ _ _ _ h2 (down_rel_succ _), bcrel_star_sndX_star_d_assoc _ _ _ h2,
      star_fstX_star_inlX_of_eq_assoc,
      bcrel_star_fstX_star_d _ _ _ _ h1 (down_rel_sub N (r + 1)), bcrel_star_sndX_star_d _ _ _ h1,
      star_fstX_star_Φ_f_assoc,
      star_fstX_eq T.i₀ (down_rel_succ (N + 1 - r)) h2, star_fstX_eq T.Φ (down_rel_succ (N + 1 - r)) h2]

set_option maxHeartbeats 400000 in
lemma iKF_comm_x (r : ℤ) :
    J.star (sndX W.j (N + 1 - (r + 1))) ≫
      inlX T.ψi (r + 1) (r + 1 + 1) (down_rel_succ _) ≫ T.iKF (r + 1) ≫
        (dualComplex J (N + 1) (cone T.jZ)).d (r + 1) r =
    J.star (sndX W.j (N + 1 - (r + 1))) ≫
      inlX T.ψi (r + 1) (r + 1 + 1) (down_rel_succ _) ≫
        (desusp (cone T.ψi)).d (r + 1) r ≫ T.iKF r := by
  have h1 : (ComplexShape.down ℤ).Rel (N + 1 - r) (N + 1 - (r + 1)) := by simp; omega
  have h2 : (ComplexShape.down ℤ).Rel (N + 1 - r + 1) (N + 1 - (r + 1) + 1) := by simp; omega
  apply cone_ext_to_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp [iKF, ιC, ιE, J.star_comp, d_fstX_assoc _ _ _ _ (down_rel_succ (r + 1)) (down_rel_succ r),
      d_sndX_assoc _ _ _ (down_rel_succ (r + 1)),
      bcrel_star_sndX_star_d_assoc _ _ _ h1,
      bcrel_star_fstX_star_d_assoc _ _ _ _ h2 (down_rel_succ _), bcrel_star_sndX_star_d_assoc _ _ _ h2,
      star_fstX_star_inlX_of_eq_assoc,
      bcrel_star_fstX_star_d _ _ _ _ h1 (down_rel_sub N (r + 1)), bcrel_star_sndX_star_d _ _ _ h1,
      star_fstX_star_inlX_of_eq, star_fstX_star_Φ_f_assoc,
      star_fstX_eq T.i₀ (down_rel_succ (N + 1 - r)) h2, star_fstX_eq T.Φ (down_rel_succ (N + 1 - r)) h2]
  · simp [iKF, ιC, ιE, J.star_comp, d_fstX_assoc _ _ _ _ (down_rel_succ (r + 1)) (down_rel_succ r),
      d_sndX_assoc _ _ _ (down_rel_succ (r + 1)),
      bcrel_star_sndX_star_d_assoc _ _ _ h1,
      bcrel_star_fstX_star_d_assoc _ _ _ _ h2 (down_rel_succ _), bcrel_star_sndX_star_d_assoc _ _ _ h2,
      star_fstX_star_inlX_of_eq_assoc,
      bcrel_star_fstX_star_d _ _ _ _ h1 (down_rel_sub N (r + 1)), bcrel_star_sndX_star_d _ _ _ h1,
      star_fstX_star_Φ_f_assoc,
      star_fstX_eq T.i₀ (down_rel_succ (N + 1 - r)) h2, star_fstX_eq T.Φ (down_rel_succ (N + 1 - r)) h2]
    simp only [star_d_XIsoOfEq_assoc]
    rw [relTop_eq_hTop, star_hTop W.δφ W.symm (N + 1 - (r + 1)) (r + 1) (by omega)]
    simp only [Linear.units_smul_comp, assoc, smul_smul,
      XIsoOfEq_hom_comp_XIsoOfEq_hom_assoc, dualComplex_XIsoOfEq_hom,
      ← XIsoOfEq_hom_naturality_assoc, XIsoOfEq_rfl, Iso.refl_hom, id_comp]
    congr 1
    rw [← Units.neg_smul]
    congr 1
    simp only [τ]
    triad_sign_tac

set_option maxHeartbeats 400000 in
lemma iKF_comm_e (r : ℤ) :
    inrX T.ψi (r + 1 + 1) ≫ T.iKF (r + 1) ≫ (dualComplex J (N + 1) (cone T.jZ)).d (r + 1) r =
    inrX T.ψi (r + 1 + 1) ≫ (desusp (cone T.ψi)).d (r + 1) r ≫ T.iKF r := by
  have h1 : (ComplexShape.down ℤ).Rel (N + 1 - r) (N + 1 - (r + 1)) := by simp; omega
  have h2 : (ComplexShape.down ℤ).Rel (N + 1 - r + 1) (N + 1 - (r + 1) + 1) := by simp; omega
  apply cone_ext_to_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp [iKF, ιC, ιE, J.star_comp, d_fstX_assoc _ _ _ _ (down_rel_succ (r + 1)) (down_rel_succ r),
      d_sndX_assoc _ _ _ (down_rel_succ (r + 1)),
      bcrel_star_fstX_star_d_assoc _ _ _ _ h2 (down_rel_succ _), bcrel_star_sndX_star_d_assoc _ _ _ h2,
      bcrel_star_fstX_star_d _ _ _ _ h1 (down_rel_sub N (r + 1)), bcrel_star_sndX_star_d _ _ _ h1,
      star_fstX_star_Φ_f_assoc,
      star_fstX_eq T.i₀ (down_rel_succ (N + 1 - r)) h2, star_fstX_eq T.Φ (down_rel_succ (N + 1 - r)) h2]
  · simp [iKF, ιC, ιE, J.star_comp, d_fstX_assoc _ _ _ _ (down_rel_succ (r + 1)) (down_rel_succ r),
      d_sndX_assoc _ _ _ (down_rel_succ (r + 1)),
      bcrel_star_fstX_star_d_assoc _ _ _ _ h2 (down_rel_succ _), bcrel_star_sndX_star_d_assoc _ _ _ h2,
      bcrel_star_fstX_star_d _ _ _ _ h1 (down_rel_sub N (r + 1)), bcrel_star_sndX_star_d _ _ _ h1,
      star_fstX_star_Φ_f_assoc,
      star_fstX_eq T.i₀ (down_rel_succ (N + 1 - r)) h2, star_fstX_eq T.Φ (down_rel_succ (N + 1 - r)) h2]
    simp only [dualComplex_XIsoOfEq_hom, d_comp_XIsoOfEq_hom_assoc, smul_smul]
    rw [← Units.neg_smul]
    congr 1
    simp only [τ]
    triad_sign_tac

/-- `i_K` as a chain map. -/
def iK : desusp (cone T.ψi) ⟶ dualComplex J (N + 1) (cone T.jZ) where
  f := T.iKF
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    apply ext_from_X T.ψi (r' + 1) (r' + 1 + 1) (down_rel_succ _)
    · apply cone.ext_star (J := J) W.j (N + 1 - (r' + 1)) (N - (r' + 1)) (down_rel_sub N (r' + 1))
      · simpa only [assoc] using T.iKF_comm_γ r'
      · simpa only [assoc] using T.iKF_comm_x r'
    · simpa only [assoc] using T.iKF_comm_e r'

/-- The projection `q_S : Cone(j_Z)^{N+1-*} ⟶ E^{N+2-*}` onto the `e'`-coordinate. -/
def qSF (r : ℤ) : (dualComplex J (N + 1) (cone T.jZ)).X r ⟶ (dualComplex J (N + 1 + 1) T.E).X r :=
  (r + 1).negOnePow • (J.star (inrX T.jZ (N + 1 - r)) ≫ J.star (inrX T.Φ (N + 1 - r + 1)) ≫
    J.star (inrX T.i₀ (N + 1 - r + 1)) ≫ (T.E.XIsoOfEq (by omega : N + 1 - r + 1 = N + 1 + 1 - r)).hom)

set_option maxHeartbeats 400000 in
lemma qSF_comm (r : ℤ) : T.qSF (r + 1) ≫ (dualComplex J (N + 1 + 1) T.E).d (r + 1) r =
    (dualComplex J (N + 1) (cone T.jZ)).d (r + 1) r ≫ T.qSF r := by
  have h1 : (ComplexShape.down ℤ).Rel (N + 1 - r) (N + 1 - (r + 1)) := by simp; omega
  have h2 : (ComplexShape.down ℤ).Rel (N + 1 - r + 1) (N + 1 - (r + 1) + 1) := by simp; omega
  apply cone.ext_star (J := J) T.jZ (N + 1 - (r + 1)) (N - (r + 1)) (down_rel_sub N (r + 1))
  · simp [qSF]
  · apply cone.ext_star (J := J) T.Φ (N + 1 - (r + 1) + 1) (N + 1 - (r + 1)) (down_rel_succ _)
    · simp [qSF,
        ]
    · apply cone.ext_star (J := J) T.i₀ (N + 1 - (r + 1) + 1) (N + 1 - (r + 1)) (down_rel_succ _)
      · simp [qSF,
          ]
      · simp [qSF,
          ]
        simp only [star_d_XIsoOfEq, smul_smul]
        rw [show (r + 1).negOnePow * (r + 1 + 1).negOnePow = -1 by triad_sign_tac,
          Units.neg_smul, one_smul]

/-- `q_S` as a chain map. -/
def qS : dualComplex J (N + 1) (cone T.jZ) ⟶ dualComplex J (N + 1 + 1) T.E where
  f := T.qSF
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    exact T.qSF_comm r'

/-- The projection `(Cone(j_Z)^{N+1-*})_r ⟶ (Cone(j)^{N+1-*})_r`. -/
def πC (r : ℤ) : (cone T.jZ).X (N + 1 - r) ⟶ (cone W.j).X (N + 1 - r) :=
  J.star (inlX T.jZ (N - r) (N + 1 - r) (down_rel_sub N r)) ≫
      J.star (fstX W.j (N + 1 - r) (N - r) (down_rel_sub N r)) +
    J.star (inrX T.jZ (N + 1 - r)) ≫ J.star (inrX T.Φ (N + 1 - r + 1)) ≫
      J.star (inlX T.i₀ (N + 1 - r) (N + 1 - r + 1) (down_rel_succ _)) ≫ J.star (sndX W.j (N + 1 - r))

/-- The projection onto the `a'`-coordinate. -/
def πE (r : ℤ) : (cone T.jZ).X (N + 1 - r) ⟶ T.E.X (r + 1) :=
  J.star (inrX T.jZ (N + 1 - r)) ≫ J.star (inlX T.Φ (N + 1 - r) (N + 1 - r + 1) (down_rel_succ _)) ≫
    (T.E.XIsoOfEq (by omega : N + 1 + 1 - (N + 1 - r) = r + 1)).hom

def tF (r : ℤ) : (dualComplex J (N + 1) (cone T.jZ)).X r ⟶ (desusp (cone T.ψi)).X r :=
  T.πC r ≫ inlX T.ψi r (r + 1) (down_rel_succ r) + τ N r • T.πE r ≫ inrX T.ψi (r + 1)

def sF (r : ℤ) : (dualComplex J (N + 1 + 1) T.E).X r ⟶ (dualComplex J (N + 1) (cone T.jZ)).X r :=
  (r + 1).negOnePow • ((T.E.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - r + 1)).hom ≫
    J.star (sndX T.i₀ (N + 1 - r + 1)) ≫ J.star (sndX T.Φ (N + 1 - r + 1)) ≫
      J.star (sndX T.jZ (N + 1 - r)))

lemma iKF_tF (r : ℤ) : T.iKF r ≫ T.tF r = 𝟙 _ := by
  apply ext_from_X T.ψi r (r + 1) (down_rel_succ r)
  · apply cone.ext_star (J := J) W.j (N + 1 - r) (N - r) (down_rel_sub N r)
    · apply ext_to_X T.ψi (r + 1) r (down_rel_succ r)
      · apply cone_ext_to_star (J := J) W.j (N + 1 - r) (N - r) (down_rel_sub N r)
        · simp [iKF, tF, ιC, ιE, πC, πE]
        · simp [iKF, tF, ιC, ιE, πC, πE]
      · simp [iKF, tF, ιC, ιE, πC, πE]
    · apply ext_to_X T.ψi (r + 1) r (down_rel_succ r)
      · apply cone_ext_to_star (J := J) W.j (N + 1 - r) (N - r) (down_rel_sub N r)
        · simp [iKF, tF, ιC, ιE, πC, πE]
        · simp [iKF, tF, ιC, ιE, πC, πE]
      · simp [iKF, tF, ιC, ιE, πC, πE]
  · apply ext_to_X T.ψi (r + 1) r (down_rel_succ r)
    · apply cone_ext_to_star (J := J) W.j (N + 1 - r) (N - r) (down_rel_sub N r)
      · simp [iKF, tF, ιC, ιE, πC, πE]
      · simp [iKF, tF, ιC, ιE, πC, πE]
    · simp [iKF, tF, ιC, ιE, πC, πE, smul_smul]

lemma sF_qSF (r : ℤ) : T.sF r ≫ T.qSF r = 𝟙 _ := by
  simp [sF, qSF, smul_smul]

lemma tF_iKF_add (r : ℤ) : T.tF r ≫ T.iKF r + T.qSF r ≫ T.sF r = 𝟙 _ := by
  apply cone.ext_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp [iKF, tF, ιC, ιE, πC, πE, qSF, sF]
  · apply cone.ext_star (J := J) T.Φ (N + 1 - r + 1) (N + 1 - r) (down_rel_succ _)
    · simp [iKF, tF, ιC, ιE, πC, πE, qSF, sF, smul_smul]
    · apply cone.ext_star (J := J) T.i₀ (N + 1 - r + 1) (N + 1 - r) (down_rel_succ _)
      · simp [iKF, tF, ιC, ιE, πC, πE, qSF, sF]
      · simp [iKF, tF, ιC, ιE, πC, πE, qSF, sF, smul_smul]

/-- The degreewise splitting `0 ⟶ Σ⁻¹Cone(Ψ_W i) ⟶ Cone(j_Z)^{N+1-*} ⟶ E^{N+2-*} ⟶ 0`. -/
def split : DegreewiseSplit T.iK T.qS where
  t := T.tF
  s := T.sF
  it := T.iKF_tF
  sq := T.sF_qSF
  total := T.tF_iKF_add

lemma ψi_comm : dualHom J (N + 1) W.coneIdem ≫ T.ψi = T.ψi ≫ T.pE := by
  rw [ψi, ← assoc, dualHom_coneMap_comp_relDuality _ _ P.dualHom_p_comp_φ
    W.dualHom_pD_comp_δφ_hom, assoc, T.i₀_comp_pE]

/-- The idempotent of `Σ⁻¹Cone(Ψ_W i)`. -/
abbrev eK : desusp (cone T.ψi) ⟶ desusp (cone T.ψi) :=
  desuspMap (coneMap (dualHom J (N + 1) W.coneIdem) T.pE T.ψi_comm)

/-- The idempotent `(p ⊕ p_Z)^*` of `Cone(j_Z)^{N+1-*}`. -/
abbrev eS : dualComplex J (N + 1) (cone T.jZ) ⟶ dualComplex J (N + 1) (cone T.jZ) :=
  dualHom J (N + 1) (coneMap P.p T.pZ (comm_of_kar P.p_idem T.pZ_idem T.jZ_kar))

lemma eK_iK : T.eK ≫ T.iK = T.iK ≫ T.eS := by
  ext r
  apply ext_from_X T.ψi r (r + 1) (down_rel_succ r)
  · apply cone.ext_star (J := J) W.j (N + 1 - r) (N - r) (down_rel_sub N r)
    · apply cone_ext_to_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
      · simp [iK, iKF, ιC, ιE, XIsoOfEq_hom_naturality_assoc]
      · simp [iK, iKF, ιC, ιE, XIsoOfEq_hom_naturality_assoc]
    · apply cone_ext_to_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
      · simp [iK, iKF, ιC, ιE, XIsoOfEq_hom_naturality_assoc]
      · simp [iK, iKF, ιC, ιE, XIsoOfEq_hom_naturality_assoc]
  · apply cone_ext_to_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
    · simp [iK, iKF, ιC, ιE, XIsoOfEq_hom_naturality_assoc]
    · simp [iK, iKF, ιC, ιE, XIsoOfEq_hom_naturality_assoc]

lemma eS_qS : T.eS ≫ T.qS = T.qS ≫ dualHom J (N + 1 + 1) T.pE := by
  ext r
  simp [qS, qSF, star_f_XIsoOfEq]

/-- The comparison `Σ⁻¹(Ψ_W ⊕ p_E) : Σ⁻¹Cone(Ψ_W i) ⟶ Σ⁻¹Cone(i)`. -/
abbrev lK : desusp (cone T.ψi) ⟶ desusp (cone T.i₀) :=
  desuspMap (coneMap (relDuality W.δφ) T.pE (by simp [ψi]))

set_option maxHeartbeats 400000 in
lemma iK_relDuality : T.iK ≫ relDuality T.δφZ = T.lK ≫ desuspMap (inr T.Φ) := by
  ext r
  apply ext_from_X T.ψi r (r + 1) (down_rel_succ r)
  · apply cone.ext_star (J := J) W.j (N + 1 - r) (N - r) (down_rel_sub N r)
    · apply ext_to_X T.Φ (r + 1) r (down_rel_succ r)
      · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
      · apply ext_to_X T.i₀ (r + 1) r (down_rel_succ r)
        · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
        · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
    · apply ext_to_X T.Φ (r + 1) r (down_rel_succ r)
      · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
      · apply ext_to_X T.i₀ (r + 1) r (down_rel_succ r)
        · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
        · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
  · apply ext_to_X T.Φ (r + 1) r (down_rel_succ r)
    · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
    · apply ext_to_X T.i₀ (r + 1) r (down_rel_succ r)
      · simp [iK, iKF, ιC, ιE, relTop_δφZ, R]
      · simp [iK, iKF, ιC, ιE, relTop_δφZ, R, smul_smul, Int.units_mul_self]

lemma qS_relDuality : T.qS ≫ dualHom J (N + 1 + 1) T.pE = relDuality T.δφZ ≫ coneFst T.Φ := by
  ext r
  apply cone.ext_star (J := J) T.jZ (N + 1 - r) (N - r) (down_rel_sub N r)
  · simp [qS, qSF, relTop_δφZ, R]
  · apply cone.ext_star (J := J) T.Φ (N + 1 - r + 1) (N + 1 - r) (down_rel_succ _)
    · simp [qS, qSF, relTop_δφZ, R]
    · apply cone.ext_star (J := J) T.i₀ (N + 1 - r + 1) (N + 1 - r) (down_rel_succ _)
      · simp [qS, qSF, relTop_δφZ, R]
      · simp [qS, qSF, relTop_δφZ, R]

section Poincare

variable [HasFiniteBiproducts V]

/-- **The new face is a Poincaré pair**: `Ψ_Z : (Cone(j_Z)^{N+1-*}, (p ⊕ p_Z)^*) ⟶ (Z_D, p_Z)` is a
Kar equivalence whenever `W` is a Poincaré pair (R2 on the ladder
`Σ⁻¹Cone(Ψ_W i) ⟶ Cone(j_Z)^{N+1-*} ⟶ E^{N+2-*}` over `Σ⁻¹Cone(i) ⟶ Z_D ⟶ E^{N+2-*}`, whose
left vertical `Σ⁻¹(Ψ_W ⊕ 1)` is an equivalence by the five lemma for cones). -/
theorem isKarEquiv_δφZ (hW : W.IsPoincare) : IsKarEquiv T.eS T.pZ (relDuality T.δφZ) := by
  have hcW : W.coneIdem ≫ W.coneIdem = W.coneIdem := W.coneIdem_idem
  have heK : T.eK ≫ T.eK = T.eK := by
    rw [← desuspMap_comp, coneMap_idem _ (dualHom_idem hcW) T.pE_idem]
  have heM : T.eS ≫ T.eS = T.eS := dualHom_idem (coneMap_idem _ P.p_idem T.pZ_idem)
  have heQ : dualHom J (N + 1 + 1) T.pE ≫ dualHom J (N + 1 + 1) T.pE =
      dualHom J (N + 1 + 1) T.pE := dualHom_idem T.pE_idem
  have heK' : desuspMap T.coneIdem₀ ≫ desuspMap T.coneIdem₀ = desuspMap T.coneIdem₀ := by
    rw [← desuspMap_comp, coneMap_idem _ W.pD_idem T.pE_idem]
  have hΨl : dualHom J (N + 1) W.coneIdem ≫ relDuality W.δφ = relDuality W.δφ :=
    dualHom_coneMap_comp_relDuality _ _ P.dualHom_p_comp_φ W.dualHom_pD_comp_δφ_hom
  have hΨr : relDuality W.δφ ≫ W.pD = relDuality W.δφ :=
    relDuality_comp_pD W.j_comp_pD _ W.δφ_hom_comp_pD
  have hm : dualHom J (N + 1) W.coneIdem ≫ relDuality W.δφ ≫ W.pD = relDuality W.δφ := by
    rw [hΨr, hΨl]
  have hj : dualHom J (N + 1) W.coneIdem ≫ T.ψi ≫ T.pE = T.ψi := by
    simp only [ψi, assoc, T.i₀_comp_pE]
    rw [← assoc, hΨl]
  have el : IsKarEquiv T.eK (desuspMap T.coneIdem₀) T.lK :=
    (isKarEquiv_coneMap (dualHom_idem hcW) T.pE_idem W.pD_idem T.pE_idem hj T.i₀_kar hm
      (by simp) _ hW (KarHtpyEquiv.refl T.pE_idem).isKarEquiv).desuspMap'
  refine isKarEquiv_middle_of_comm heK heM heQ heK' T.pZ_idem heQ T.eK_iK T.eS_qS
    (desuspMap_inr_comm T.Φ T.Φ_comm) (coneFst_comm T.Φ T.Φ_comm)
    (KarSplit.ofDegreewise T.split heK heM heQ T.eK_iK T.eS_qS)
    (desuspConeKarSplit T.Φ (dualHom_idem T.pE_idem) (coneMap_idem _ W.pD_idem T.pE_idem)
      T.Φ_comm) ?_ ?_ (by rw [heQ, heQ]) T.iK_relDuality T.qS_relDuality el
    (KarHtpyEquiv.refl (dualHom_idem T.pE_idem)).isKarEquiv
  · rw [← desuspMap_comp, ← desuspMap_comp, coneMap_comp, coneMap_comp]
    congr 1
    exact coneMap_eq_of_eq _ _ (by rw [hm]) (by simp)
  · exact relDuality_kar T.δφZ T.pZ_idem _ T.jZ_pZ P.dualHom_p_comp_φ T.δφZ_kar

end Poincare

/-- Support of `p_Z`: if `p_E` is concentrated in `[lo, N + 2]` (`lo ∈ {0, 1}`), then `p_Z` is
concentrated in `[lo - 1, N + 2 - lo]`. -/
lemma pZ_support {lo : ℤ} (h : SupportedIn T.pE lo (N + 1 + 1)) (hlo : 0 ≤ lo) (hlo' : lo ≤ 1) :
    SupportedIn T.pZ (lo - 1) (N + 1 + 1 - lo) := by
  intro r hr
  have h₁ : T.pE.f (N + 1 + 1 - r) = 0 := h _ (by omega)
  have h₂ : W.pD.f r = 0 := W.support r (by omega)
  have h₃ : T.pE.f (r + 1) = 0 := h _ (by omega)
  rw [desuspMap_f, coneMap_f _ (r + 1) r (down_rel_succ r)]
  simp [coneMap_f _ (r + 1) r (down_rel_succ r), h₁, h₂, h₃]

/-- **The new face as pair data** (`p_E` concentrated in `[1, N + 2]`, so that `Z_D` lies in
`[0, N + 1]`). -/
@[simps, implicit_reducible]
def relBdData (hE : SupportedIn T.pE 1 (N + 1 + 1)) : PairData P where
  D := T.ZD
  pD := T.pZ
  pD_idem := T.pZ_idem
  support := by simpa using T.pZ_support hE (by omega) le_rfl
  j := T.jZ
  j_kar := T.jZ_kar
  δφ := T.δφZ
  δφ_kar := T.δφZ_kar
  symm := T.δφZ_symm

variable [HasFiniteBiproducts V]

lemma relBdData_isPoincare (hW : W.IsPoincare) (hE : SupportedIn T.pE 1 (N + 1 + 1)) :
    (T.relBdData hE).IsPoincare :=
  T.isKarEquiv_δφZ hW

/-- **The relative boundary construction** (`p_E` in `[1, N + 2]`): a Poincaré pair `Z` with
boundary exactly `P`. -/
def relBd (hW : W.IsPoincare) (hE : SupportedIn T.pE 1 (N + 1 + 1)) : PairOn P :=
  (T.relBdData hE).toPairOn (T.relBdData_isPoincare hW hE)

@[simp] lemma relBd_D (hW : W.IsPoincare) (hE : SupportedIn T.pE 1 (N + 1 + 1)) :
    (T.relBd hW hE).D = T.ZD := rfl

@[simp] lemma relBd_pD (hW : W.IsPoincare) (hE : SupportedIn T.pE 1 (N + 1 + 1)) :
    (T.relBd hW hE).pD = T.pZ := rfl

end TriadOn

/-! ### The trace: the Poincaré triad `(M; W, Z; P)` -/

section Trace

variable [HasFiniteBiproducts V]

/-! ### Kar split sequences with a contractible end -/

section KarSplitContr

variable {K M Q : ChainComplex V ℤ} {eK : K ⟶ K} {eM : M ⟶ M} {eQ : Q ⟶ Q} {i : K ⟶ M}
  {q : M ⟶ Q}

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
lemma KarSplit.i_comp_q (S : KarSplit eK eM eQ i q) (hi : eK ≫ i = i) (hi' : i ≫ eM = i)
    (hq : q ≫ eQ = q) : i ≫ q = 0 := by
  have h₁ (n : ℤ) : i.f n ≫ q.f n ≫ S.s n = 0 := by
    have e := congrArg (fun x ↦ i.f n ≫ x) (S.total n)
    simp only [comp_add] at e
    rw [← assoc, S.it, ← comp_f, ← comp_f, hi, hi'] at e
    rw [← assoc]
    simpa using e
  ext n
  have e : i.f n ≫ q.f n = i.f n ≫ q.f n ≫ eQ.f n := by rw [← comp_f q eQ, hq]
  rw [comp_f, zero_f, e, ← S.sq n, ← assoc, ← assoc, assoc (i.f n), h₁, zero_comp]

omit [HasBinaryBiproducts V] in
/-- In a Kar split sequence `K ⟶ M ⟶ Q` with `Q` contractible, `i` is a Kar equivalence. -/
lemma KarSplit.isKarEquiv_i (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK)
    (heM : eM ≫ eM = eM) (heQ : eQ ≫ eQ = eQ) (hi : eK ≫ i = i ≫ eM) (hq : eM ≫ q = q ≫ eQ)
    (hik : eK ≫ i = i) (hqk : q ≫ eQ = q) (hQ : Homotopy eQ 0) : IsKarEquiv eK eM i := by
  have hi' : i ≫ eM = i := by rw [← hi, hik]
  have hiq := S.i_comp_q hik hi' hqk
  let S₀ : KarSplit eK eK (0 : K ⟶ K) (𝟙 K) (0 : K ⟶ K) :=
    { t := fun n ↦ eK.f n
      s := fun _ ↦ 0
      t_kar := fun n ↦ by rw [← comp_f, ← comp_f, heK, heK]
      s_kar := fun n ↦ by simp
      it := fun n ↦ by simp
      sq := fun n ↦ by simp
      total := fun n ↦ by simp }
  have h := isKarEquiv_middle_of_comm heK heK (show (0 : K ⟶ K) ≫ 0 = 0 by simp) heK heM heQ
    (by simp) (by simp) hi hq S₀ S (l := eK) (m := eK ≫ i) (r := 0) (by simp [heK])
    (by simp only [assoc, hi', reassoc_of% heK]) (by simp) (by simp) (by simp [hiq])
    (KarHtpyEquiv.refl heK).isKarEquiv (isKarEquiv_of_contractible _ (Homotopy.refl 0) hQ)
  rwa [hik] at h

omit [HasBinaryBiproducts V] in
/-- In a Kar split sequence `K ⟶ M ⟶ Q` with `K` contractible, `q` is a Kar equivalence. -/
lemma KarSplit.isKarEquiv_q (S : KarSplit eK eM eQ i q) (heK : eK ≫ eK = eK)
    (heM : eM ≫ eM = eM) (heQ : eQ ≫ eQ = eQ) (hi : eK ≫ i = i ≫ eM) (hq : eM ≫ q = q ≫ eQ)
    (hik : eK ≫ i = i) (hqk : q ≫ eQ = q) (hK : Homotopy eK 0) : IsKarEquiv eM eQ q := by
  have hi' : i ≫ eM = i := by rw [← hi, hik]
  have hiq := S.i_comp_q hik hi' hqk
  let S₀ : KarSplit (0 : Q ⟶ Q) eQ eQ (0 : Q ⟶ Q) (𝟙 Q) :=
    { t := fun _ ↦ 0
      s := fun n ↦ eQ.f n
      t_kar := fun n ↦ by simp
      s_kar := fun n ↦ by rw [← comp_f, ← comp_f, heQ, heQ]
      it := fun n ↦ by simp
      sq := fun n ↦ by simp
      total := fun n ↦ by simp }
  have h := isKarEquiv_middle_of_comm heK heM heQ (show (0 : Q ⟶ Q) ≫ 0 = 0 by simp) heQ heQ
    hi hq (by simp) (by simp) S S₀ (l := 0) (m := q) (r := eQ) (by simp)
    (by rw [← assoc, hq, assoc, heQ, hqk]) (by simp [heQ]) (by simp [hiq]) (by simp [hqk])
    (isKarEquiv_of_contractible _ hK (Homotopy.refl 0)) (KarHtpyEquiv.refl heQ).isKarEquiv
  exact h

end KarSplitContr

/-- `Cone(p_D) = (Cone(1_D), p_D ⊕ p_D)` is contractible. -/
def PairData.coneSelfContr (X : PairData P) :
    Homotopy (coneMap (j := 𝟙 X.D) (j' := 𝟙 X.D) X.pD X.pD (by simp)) 0 :=
  homotopyCongr (coneNullHomotopy (j := 𝟙 X.D) (j' := 𝟙 X.D) X.pD)
    (coneMap_eq_of_eq _ _ (by simp) (by simp)) rfl

namespace TriadOn

variable (T : TriadOn W (PairData.zero P))

/-! ### The trace of the relative boundary construction -/

/-- The zero complex. -/
abbrev Z0 : ChainComplex V ℤ := HomologicalComplex.zero

/-- `κ : Cone(i) ⟶ Cone(D ⟶ 0) = ΣD`, `(x, e) ↦ x`. -/
abbrev κ : cone T.i₀ ⟶ cone (0 : W.D ⟶ Z0) := coneMap (𝟙 W.D) 0 (by simp)

/-- `Φ_W = κ Φ : E^{N+2-*} ⟶ ΣD`, `β ↦ -δφ_W i^* β`. -/
abbrev ΦW : dualComplex J (N + 1 + 1) T.E ⟶ cone (0 : W.D ⟶ Z0) := T.Φ ≫ T.κ

/-- **The top of the trace**: `M = Σ⁻¹Cone(Φ_W)`, `M_r = E^{N+2-r} ⊕ D_r` (`Z_D` with the summand
`E_{r+1}` removed). -/
abbrev MD : ChainComplex V ℤ := desusp (cone T.ΦW)

lemma κ_comm : T.coneIdem₀ ≫ T.κ = T.κ ≫ coneMap W.pD (0 : Z0 ⟶ (Z0 : ChainComplex V ℤ)) (by simp) := by
  rw [coneMap_comp, coneMap_comp]
  exact coneMap_eq_of_eq _ _ (by simp) (by simp)

lemma ΦW_comm : dualHom J (N + 1 + 1) T.pE ≫ T.ΦW =
    T.ΦW ≫ coneMap W.pD (0 : Z0 ⟶ (Z0 : ChainComplex V ℤ)) (by simp) := by
  rw [← assoc, T.Φ_comm, assoc, T.κ_comm, assoc]

/-- The Kar idempotent `p_E^* ⊕ p_D` of `M`. -/
abbrev pM : T.MD ⟶ T.MD :=
  desuspMap (coneMap (dualHom J (N + 1 + 1) T.pE) (coneMap W.pD (0 : Z0 ⟶ (Z0 : ChainComplex V ℤ)) (by simp))
    T.ΦW_comm)

lemma pM_idem : T.pM ≫ T.pM = T.pM := by
  rw [← desuspMap_comp, coneMap_idem _ (dualHom_idem T.pE_idem)
    (coneMap_idem _ W.pD_idem (by simp))]

lemma pM_support : SupportedIn T.pM 0 (N + 1 + 1) := by
  intro r hr
  have h₁ : T.pE.f (N + 1 + 1 - r) = 0 := T.support _ (by omega)
  have h₂ : W.pD.f r = 0 := W.support _ (by omega)
  dsimp only [pM, desuspMap]
  rw [coneMap_f _ (r + 1) r (down_rel_succ r), coneMap_f _ (r + 1) r (down_rel_succ r)]
  simp [h₁, h₂]

/-- `κ_p = p_D ⊕ 0 : Cone(i) ⟶ ΣD`. -/
abbrev κp : cone T.i₀ ⟶ cone (0 : W.D ⟶ Z0) := coneMap W.pD 0 (by simp)

lemma κ_pS : T.κ ≫ coneMap W.pD (0 : Z0 ⟶ (Z0 : ChainComplex V ℤ)) (by simp) = T.κp := by
  rw [coneMap_comp]
  exact coneMap_eq_of_eq _ _ (by simp) (by simp)

lemma Φ_κp : dualHom J (N + 1 + 1) T.pE ≫ T.ΦW = T.Φ ≫ T.κp := by
  rw [T.ΦW_comm, assoc, T.κ_pS]

/-- `i₀' : D ⟶ M`, `x ↦ (0, p_D x)`. -/
def i₀' : W.D ⟶ T.MD where
  f r := W.pD.f r ≫ inlX (0 : W.D ⟶ Z0) r (r + 1) (down_rel_succ r) ≫ inrX T.ΦW (r + 1)
  comm' r r' h := by
    obtain rfl : r = r' + 1 := by simp at h; omega
    simp [inlX_d_assoc (0 : W.D ⟶ Z0) (r' + 1 + 1) (r' + 1) r' (down_rel_succ _) (down_rel_succ _),
      W.pD.comm_assoc]

@[simp]
lemma i₀'_f (r : ℤ) : T.i₀'.f r =
    W.pD.f r ≫ inlX (0 : W.D ⟶ Z0) r (r + 1) (down_rel_succ r) ≫ inrX T.ΦW (r + 1) := rfl

/-- `i₁' : Z_D ⟶ M`, `(a, x, e) ↦ (p_E^* a, p_D x)`. -/
abbrev i₁' : T.ZD ⟶ T.MD := desuspMap (coneMap (dualHom J (N + 1 + 1) T.pE) T.κp T.Φ_κp)

lemma i₀'_kar : W.pD ≫ T.i₀' ≫ T.pM = T.i₀' := by
  ext r
  simp [desuspMap, LiftComplex.f_idem_assoc W.pD W.pD_idem]

lemma i₁'_kar : T.pZ ≫ T.i₁' ≫ T.pM = T.i₁' := by
  rw [← desuspMap_comp, ← desuspMap_comp, coneMap_comp, coneMap_comp]
  congr 1
  exact coneMap_eq_of_eq _ _ (by simp [dualHom_idem T.pE_idem])
    (by rw [coneMap_comp, coneMap_comp]; exact coneMap_eq_of_eq _ _ (by simp) (by simp))

lemma trace_comm : W.j ≫ T.i₀' = T.jZ ≫ T.i₁' := by
  ext r
  simp [desuspMap]

omit [HasFiniteBiproducts V] in
@[reassoc]
lemma star_fstX_R (s k : ℤ) (h : s + k = N + 1) :
    J.star (fstX T.Φ (s + 1) s (down_rel_succ s)) ≫ T.R s k h =
      τ N k • ((T.E.XIsoOfEq (by omega : N + 1 + 1 - s = k + 1)).hom ≫ inrX T.i₀ (k + 1) ≫
        inrX T.Φ (k + 1)) := by
  simp [R]

omit [HasFiniteBiproducts V] in
@[reassoc]
lemma star_sndX_R (s k : ℤ) (h : s + k = N + 1) :
    J.star (sndX T.Φ (s + 1)) ≫ T.R s k h =
      (k + 1).negOnePow • (J.star (inrX T.i₀ (s + 1)) ≫
        (T.E.XIsoOfEq (by omega : s + 1 = N + 1 + 1 - k)).hom ≫
          inlX T.Φ k (k + 1) (down_rel_succ k)) +
      J.star (inlX T.i₀ s (s + 1) (down_rel_succ s)) ≫
        (W.D.XIsoOfEq (by omega : s = N + 1 - k)).hom ≫ relTop W.δφ k ≫
          inlX T.i₀ k (k + 1) (down_rel_succ k) ≫ inrX T.Φ (k + 1) := by
  simp [R]

/-- **The triad cycle of the trace vanishes**: `i₁' δφ_Z i₁'^* = i₀' δφ_W i₀'^*`. -/
lemma trace_cycle (s k : ℤ) (h : s + k = N + 1) :
    J.star (T.i₁'.f s) ≫ T.R s k h ≫ T.pZ.f k ≫ T.i₁'.f k =
      J.star (T.i₀'.f s) ≫ (W.D.XIsoOfEq (by omega : s = N + 1 - k)).hom ≫ relTop W.δφ k ≫
        T.i₀'.f k := by
  have e₁ : J.star (fstX T.ΦW (s + 1) s (down_rel_succ s)) ≫ J.star (T.i₁'.f s) =
      J.star ((dualHom J (N + 1 + 1) T.pE).f s) ≫ J.star (fstX T.Φ (s + 1) s (down_rel_succ s)) := by
    rw [← J.star_comp, ← J.star_comp, desuspMap_f, coneMap_f_fstX]
  have e₂ : J.star (sndX T.ΦW (s + 1)) ≫ J.star (T.i₁'.f s) =
      J.star (T.κp.f (s + 1)) ≫ J.star (sndX T.Φ (s + 1)) := by
    rw [← J.star_comp, ← J.star_comp, desuspMap_f, coneMap_f_sndX]
  have e₃ : J.star (fstX T.ΦW (s + 1) s (down_rel_succ s)) ≫ J.star (T.i₀'.f s) = 0 := by
    rw [← J.star_comp, i₀'_f]; simp
  have e₄ : J.star (sndX T.ΦW (s + 1)) ≫ J.star (T.i₀'.f s) =
      J.star (inlX (0 : W.D ⟶ Z0) s (s + 1) (down_rel_succ s)) ≫ J.star (W.pD.f s) := by
    rw [← J.star_comp, ← J.star_comp, i₀'_f]; simp
  apply cone.ext_star (J := J) T.ΦW (s + 1) s (down_rel_succ s)
  · rw [reassoc_of% e₁, reassoc_of% e₃, star_fstX_R_assoc]
    simp [desuspMap_f]
  · rw [reassoc_of% e₂, reassoc_of% e₄, star_sndX_R_assoc]
    simp [desuspMap_f]

variable (hE : SupportedIn T.pE 1 (N + 1 + 1))

lemma trace_triadCycle :
    triadCycle W (T.relBdData hE) T.i₀' T.i₁' T.trace_comm = 0 := by
  ext r
  rw [triadCycle_f, zero_f, relBdData_δφ, relTop_δφZ, assoc,
    T.trace_cycle (N + 1 - r) r (by omega)]
  simp

/-- **The trace of the relative boundary construction**: the triad `(M; W, Z; P)` with
`M = Σ⁻¹Cone(Φ_W)`, `i₀' x = (0, x)`, `i₁'(a, x, e) = (a, x)` and top structure `0` (the triad
cycle vanishes on the nose). -/
@[implicit_reducible]
def trace : TriadOn W (T.relBdData hE) where
  E := T.MD
  pE := T.pM
  pE_idem := T.pM_idem
  support := T.pM_support
  i₀ := T.i₀'
  i₀_kar := T.i₀'_kar
  i₁ := T.i₁'
  i₁_kar := T.i₁'_kar
  comm := T.trace_comm
  δφ := Homotopy.ofEq (T.trace_triadCycle hE)
  δφ_kar r r' := by simp [Homotopy.ofEq]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    funext r r'
    simp [Homotopy.ofEq, transposeHomFamily]

@[simp] lemma trace_E : (T.trace hE).E = T.MD := rfl
@[simp] lemma trace_pE : (T.trace hE).pE = T.pM := rfl
@[simp] lemma trace_i₀ : (T.trace hE).i₀ = T.i₀' := rfl
@[simp] lemma trace_i₁ : (T.trace hE).i₁ = T.i₁' := rfl

lemma trace_top (r : ℤ) : (T.trace hE).top r = 0 := by
  simp [top, hTop, trace, Homotopy.ofEq]

/-! #### The source `Cone(i₀')^{N+2-*}` -/

@[reassoc (attr := simp)]
lemma pD_i₀' : W.pD ≫ T.i₀' = T.i₀' := kar_left W.pD_idem T.i₀'_kar

@[reassoc (attr := simp)]
lemma i₀'_pM : T.i₀' ≫ T.pM = T.i₀' := kar_right T.pM_idem T.i₀'_kar

/-- `α_S = p_D ⊕ i₀' : Cone(1_D) ⟶ Cone(i₀')`. -/
abbrev αS : cone (𝟙 W.D) ⟶ cone T.i₀' := coneMap W.pD T.i₀' (by simp)

lemma i₀'_coneFst : T.i₀' ≫ coneFst T.ΦW ≫ dualHom J (N + 1 + 1) T.pE = 0 := by
  ext r; simp [coneFst]

/-- `β_S : Cone(i₀') ⟶ E^{N+2-*}`, `(x, (a, y)) ↦ p_E^* a`. -/
abbrev βS : cone T.i₀' ⟶ dualComplex J (N + 1 + 1) T.E :=
  desc T.i₀' (coneFst T.ΦW ≫ dualHom J (N + 1 + 1) T.pE) (Homotopy.ofEq T.i₀'_coneFst)

/-- The idempotent `p_D ⊕ p_M` of `Cone(i₀')` (the `coneIdem₀` of the trace). -/
abbrev eMS : cone T.i₀' ⟶ cone T.i₀' :=
  coneMap W.pD T.pM (comm_of_kar W.pD_idem T.pM_idem T.i₀'_kar)

lemma eKS_αS : coneMap W.pD W.pD (by simp) ≫ T.αS = T.αS := by
  rw [coneMap_comp]; exact coneMap_eq_of_eq _ _ (by simp) (by simp)

lemma αS_eMS : T.αS ≫ T.eMS = T.αS := by
  rw [coneMap_comp]; exact coneMap_eq_of_eq _ _ (by simp) (by simp)

lemma eMS_idem : T.eMS ≫ T.eMS = T.eMS := coneMap_idem _ W.pD_idem T.pM_idem

lemma βS_eQS : T.βS ≫ dualHom J (N + 1 + 1) T.pE = T.βS := by
  have h : dualHom J (N + 1 + 1) T.pE ≫ dualHom J (N + 1 + 1) T.pE = dualHom J (N + 1 + 1) T.pE :=
    dualHom_idem T.pE_idem
  ext n
  apply ext_from_X T.i₀' (n - 1) n (down_rel_pred n)
  · simp [inlX_desc_f_assoc _ _ _ _ _ (down_rel_pred n), inlX_desc_f _ _ _ _ _ (down_rel_pred n),
      Homotopy.ofEq]
  · simp only [comp_f, inrX_desc_f_assoc, inrX_desc_f, assoc]
    rw [← comp_f, h]

lemma eMS_βS : T.eMS ≫ T.βS = T.βS ≫ dualHom J (N + 1 + 1) T.pE := by
  have h : dualHom J (N + 1 + 1) T.pE ≫ dualHom J (N + 1 + 1) T.pE = dualHom J (N + 1 + 1) T.pE :=
    dualHom_idem T.pE_idem
  have hc := coneFst_comm T.ΦW (pB := dualHom J (N + 1 + 1) T.pE)
    (pD := coneMap W.pD (0 : Z0 ⟶ (Z0 : ChainComplex V ℤ)) (by simp)) T.ΦW_comm
  ext n
  apply ext_from_X T.i₀' (n - 1) n (down_rel_pred n)
  · simp [inlX_desc_f_assoc _ _ _ _ _ (down_rel_pred n), inlX_desc_f _ _ _ _ _ (down_rel_pred n),
      Homotopy.ofEq]
  · simp only [comp_f, inrX_desc_f_assoc, inrX_desc_f, assoc, inrX_coneMap_f_assoc]
    have := congrArg (fun f ↦ f.f n) hc
    simp only [comp_f] at this
    rw [reassoc_of% this, ← comp_f, h]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma pE_idem_f (k : ℤ) : T.pE.f k ≫ T.pE.f k = T.pE.f k := by rw [← comp_f, T.pE_idem]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
@[reassoc (attr := simp)]
lemma star_pE_f_idem (k : ℤ) : J.star (T.pE.f k) ≫ J.star (T.pE.f k) = J.star (T.pE.f k) := by
  rw [← J.star_comp, ← comp_f, T.pE_idem]

/-- The degreewise retraction `(x, (a, y, 0)) ↦ (x, y)` of `α_S`. -/
def tS₀ (n : ℤ) : (cone T.i₀').X n ⟶ (cone (𝟙 W.D)).X n :=
  fstX T.i₀' n (n - 1) (down_rel_pred n) ≫ inlX (𝟙 W.D) (n - 1) n (down_rel_pred n) +
    sndX T.i₀' n ≫ sndX T.ΦW (n + 1) ≫ fstX (0 : W.D ⟶ Z0) (n + 1) n (down_rel_succ n) ≫
      inrX (𝟙 W.D) n

/-- The degreewise section `a ↦ (0, (a, 0))` of `β_S`. -/
def sS₀ (n : ℤ) : (dualComplex J (N + 1 + 1) T.E).X n ⟶ (cone T.i₀').X n :=
  inlX T.ΦW n (n + 1) (down_rel_succ n) ≫ inrX T.i₀' n

lemma αS_tS₀ (n : ℤ) : T.αS.f n ≫ T.tS₀ n ≫ (coneMap W.pD W.pD (by simp) :
    cone (𝟙 W.D) ⟶ cone (𝟙 W.D)).f n = (coneMap W.pD W.pD (by simp) :
    cone (𝟙 W.D) ⟶ cone (𝟙 W.D)).f n := by
  apply ext_from_X (𝟙 W.D) (n - 1) n (down_rel_pred n) <;>
    simp [tS₀, LiftComplex.f_idem_assoc W.pD W.pD_idem]

lemma sS₀_βS (n : ℤ) : T.sS₀ n ≫ T.βS.f n = (dualHom J (N + 1 + 1) T.pE).f n := by
  simp [sS₀, coneFst]

lemma tS₀_sS₀_total (n : ℤ) : (T.tS₀ n ≫ T.αS.f n + T.βS.f n ≫ T.sS₀ n) ≫ T.eMS.f n =
    T.eMS.f n := by
  apply ext_from_X T.i₀' (n - 1) n (down_rel_pred n)
  · simp [tS₀, sS₀, inlX_desc_f_assoc _ _ _ _ _ (down_rel_pred n), Homotopy.ofEq,
      LiftComplex.f_idem_assoc W.pD W.pD_idem]
  · apply ext_from_X T.ΦW n (n + 1) (down_rel_succ n)
    · simp [tS₀, sS₀, coneFst, star_pE_f_idem_assoc]
    · apply ext_from_X (0 : W.D ⟶ Z0) n (n + 1) (down_rel_succ n)
      · simp [tS₀, sS₀, coneFst]
      · exact (isZero_zero V).eq_of_src _ _

lemma eMS_βS' : T.eMS ≫ T.βS = T.βS := by rw [T.eMS_βS, T.βS_eQS]

/-- **The Kar split sequence** `Cone(p_D) ⟶ Cone(i₀') ⟶ E^{N+2-*}` (`α_S`, `β_S`). -/
def splitS : KarSplit (coneMap W.pD W.pD (by simp) : cone (𝟙 W.D) ⟶ cone (𝟙 W.D)) T.eMS
    (dualHom J (N + 1 + 1) T.pE) T.αS T.βS where
  t n := T.eMS.f n ≫ T.tS₀ n ≫ (coneMap W.pD W.pD (by simp) : cone (𝟙 W.D) ⟶ cone (𝟙 W.D)).f n
  s n := (dualHom J (N + 1 + 1) T.pE).f n ≫ T.sS₀ n ≫ T.eMS.f n
  t_kar n := by
    have h₁ := congrArg (fun f ↦ f.f n) T.eMS_idem
    have h₂ := congrArg (fun f ↦ f.f n) (coneMap_idem
      (by simp : W.pD ≫ 𝟙 W.D = 𝟙 W.D ≫ W.pD) W.pD_idem W.pD_idem)
    simp only [comp_f] at h₁ h₂
    simp only [assoc, h₂, reassoc_of% h₁]
  s_kar n := by
    have h₁ := congrArg (fun f ↦ f.f n) T.eMS_idem
    have h₂ := congrArg (fun f ↦ f.f n) (dualHom_idem (J := J) (N := N + 1 + 1) T.pE_idem)
    simp only [comp_f] at h₁ h₂
    simp only [assoc, h₁, reassoc_of% h₂]
  it n := by
    have h := congrArg (fun f ↦ f.f n) T.αS_eMS
    simp only [comp_f] at h
    rw [reassoc_of% h, αS_tS₀]
  sq n := by
    have h := congrArg (fun f ↦ f.f n) T.eMS_βS'
    have h₂ := congrArg (fun f ↦ f.f n) (dualHom_idem (J := J) (N := N + 1 + 1) T.pE_idem)
    simp only [comp_f] at h h₂
    rw [assoc, assoc, h, sS₀_βS, h₂]
  total n := by
    have h₁ := congrArg (fun f ↦ f.f n) T.eKS_αS
    have h₂ := congrArg (fun f ↦ f.f n) T.αS_eMS
    have h₃ := congrArg (fun f ↦ f.f n) T.βS_eQS
    have h₄ := congrArg (fun f ↦ f.f n) T.eMS_βS'
    have h₅ := congrArg (fun f ↦ f.f n) T.eMS_idem
    simp only [comp_f] at h₁ h₂ h₃ h₄ h₅
    have e := T.tS₀_sS₀_total n
    calc (T.eMS.f n ≫ T.tS₀ n ≫ (coneMap W.pD W.pD (by simp) :
          cone (𝟙 W.D) ⟶ cone (𝟙 W.D)).f n) ≫ T.αS.f n +
        T.βS.f n ≫ (dualHom J (N + 1 + 1) T.pE).f n ≫ T.sS₀ n ≫ T.eMS.f n =
        T.eMS.f n ≫ T.tS₀ n ≫ T.αS.f n + T.βS.f n ≫ T.sS₀ n ≫ T.eMS.f n := by
          rw [assoc, assoc, h₁, ← assoc (T.βS.f n), h₃]
      _ = T.eMS.f n ≫ (T.tS₀ n ≫ T.αS.f n + T.βS.f n ≫ T.sS₀ n) ≫ T.eMS.f n := by
          simp only [comp_add, add_comp, assoc, h₂, reassoc_of% h₄]
      _ = T.eMS.f n := by rw [e, h₅]

/-- **`β_S` is a Kar equivalence** `(Cone(i₀'), p_D ⊕ p_M) ≃ (E^{N+2-*}, p_E^*)` (its kernel
`Cone(p_D)` is contractible). -/
lemma isKarEquiv_βS : IsKarEquiv T.eMS (dualHom J (N + 1 + 1) T.pE) T.βS :=
  T.splitS.isKarEquiv_q (coneMap_idem _ W.pD_idem W.pD_idem) T.eMS_idem
    (dualHom_idem T.pE_idem) (by rw [T.eKS_αS, T.αS_eMS]) (by rw [T.eMS_βS])
    T.eKS_αS T.βS_eQS W.coneSelfContr

/-! #### The target `Cone(i₁')` -/

/-- The inclusion `E_n ⟶ Cone(i₁')_n` of the `E`-coordinate of `Z_D` (any `k` with `n = k + 1`). -/
def ιT (n k : ℤ) (h : n = k + 1) : T.E.X n ⟶ (cone T.i₁').X n :=
  T.pE.f n ≫ (T.E.XIsoOfEq h).hom ≫ inrX T.i₀ (k + 1) ≫ inrX T.Φ (k + 1) ≫
    inlX T.i₁' k n (by simp; omega)

lemma ιT_eq (n k k' : ℤ) (h : n = k + 1) (h' : n = k' + 1) : T.ιT n k h = T.ιT n k' h' := by
  obtain rfl : k = k' := by omega
  rfl

/-- `i_T : E ⟶ Cone(i₁')`, `e ↦ ((0, 0, p_E e), 0)`. -/
def iT : T.E ⟶ cone T.i₁' where
  f n := T.ιT n (n - 1) (by omega)
  comm' n n' h := by
    obtain rfl : n = n' + 1 := by simp at h; omega
    rw [T.ιT_eq (n' + 1) (n' + 1 - 1) n' (by omega) rfl]
    simp only [ιT, assoc, homotopyCofiber_d, inlX_d T.i₁' (n' + 1) n' (n' - 1) (by simp)
      (by simp), comp_add, neg_comp, neg_neg, desuspMap_f]
    simp [inrX_d_assoc, T.pE.comm_assoc, XIsoOfEq_rfl]
    rw [XIsoOfEq_hom_naturality_assoc T.pE, d_comp_XIsoOfEq_hom_assoc]

lemma iT_f (n : ℤ) : T.iT.f n = T.ιT n (n - 1) (by omega) := rfl

@[reassoc (attr := simp)]
lemma pZ_i₁' : T.pZ ≫ T.i₁' = T.i₁' := kar_left T.pZ_idem T.i₁'_kar

@[reassoc (attr := simp)]
lemma i₁'_pM : T.i₁' ≫ T.pM = T.i₁' := kar_right T.pM_idem T.i₁'_kar

/-- `q_T = i₁' ⊕ p_M : Cone(i₁') ⟶ Cone(1_M)`. -/
abbrev qT : cone T.i₁' ⟶ cone (𝟙 T.MD) := coneMap T.i₁' T.pM (by simp)

/-- The idempotent `p_Z ⊕ p_M` of `Cone(i₁')` (the `coneIdem₁` of the trace). -/
abbrev eMT : cone T.i₁' ⟶ cone T.i₁' :=
  coneMap T.pZ T.pM (comm_of_kar T.pZ_idem T.pM_idem T.i₁'_kar)

/-- The idempotent `p_M ⊕ p_M` of `Cone(1_M)`. -/
abbrev eQT : cone (𝟙 T.MD) ⟶ cone (𝟙 T.MD) := coneMap T.pM T.pM (by simp)

lemma eMT_idem : T.eMT ≫ T.eMT = T.eMT := coneMap_idem _ T.pZ_idem T.pM_idem

lemma eQT_idem : T.eQT ≫ T.eQT = T.eQT := coneMap_idem _ T.pM_idem T.pM_idem

lemma eMT_qT : T.eMT ≫ T.qT = T.qT := by
  rw [coneMap_comp]; exact coneMap_eq_of_eq _ _ (by simp) (by simp [T.pM_idem])

lemma qT_eQT : T.qT ≫ T.eQT = T.qT := by
  rw [coneMap_comp]; exact coneMap_eq_of_eq _ _ (by simp) (by simp [T.pM_idem])

lemma pE_iT : T.pE ≫ T.iT = T.iT := by
  ext n; simp [iT_f, ιT]

lemma iT_eMT : T.iT ≫ T.eMT = T.iT := by
  ext n
  simp [iT_f, ιT, desuspMap_f, XIsoOfEq_hom_naturality_assoc T.pE]

/-- `Cone(p_M)` is contractible. -/
def eQT_contr : Homotopy T.eQT 0 :=
  homotopyCongr (coneNullHomotopy (j := 𝟙 T.MD) (j' := 𝟙 T.MD) T.pM)
    (coneMap_eq_of_eq _ _ (by simp) (by simp)) rfl

/-- The degreewise section `(a, y, 0) ↦ (a, y, 0)` of `i₁'`. -/
def σT (k : ℤ) : T.MD.X k ⟶ T.ZD.X k :=
  fstX T.ΦW (k + 1) k (down_rel_succ k) ≫ inlX T.Φ k (k + 1) (down_rel_succ k) +
    sndX T.ΦW (k + 1) ≫ fstX (0 : W.D ⟶ Z0) (k + 1) k (down_rel_succ k) ≫
      inlX T.i₀ k (k + 1) (down_rel_succ k) ≫ inrX T.Φ (k + 1)

lemma σT_i₁' (k : ℤ) : T.σT k ≫ T.i₁'.f k = T.pM.f k := by
  apply ext_from_X T.ΦW k (k + 1) (down_rel_succ k)
  · simp [σT, desuspMap_f]
  · apply ext_from_X (0 : W.D ⟶ Z0) k (k + 1) (down_rel_succ k)
    · simp [σT, desuspMap_f]
    · exact (isZero_zero V).eq_of_src _ _

/-- The degreewise retraction `((a, x, e), m) ↦ e` of `i_T`. -/
def tT₀ (n : ℤ) : (cone T.i₁').X n ⟶ T.E.X n :=
  fstX T.i₁' n (n - 1) (down_rel_pred n) ≫ sndX T.Φ (n - 1 + 1) ≫ sndX T.i₀ (n - 1 + 1) ≫
    (T.E.XIsoOfEq (by omega : n - 1 + 1 = n)).hom

/-- The degreewise section `(m', m) ↦ (σ m', m)` of `q_T`. -/
def sT₀ (n : ℤ) : (cone (𝟙 T.MD)).X n ⟶ (cone T.i₁').X n :=
  fstX (𝟙 T.MD) n (n - 1) (down_rel_pred n) ≫ T.σT (n - 1) ≫
      inlX T.i₁' (n - 1) n (down_rel_pred n) +
    sndX (𝟙 T.MD) n ≫ inrX T.i₁' n

lemma iT_tT₀ (n : ℤ) : T.iT.f n ≫ T.tT₀ n ≫ T.pE.f n = T.pE.f n := by
  simp [iT_f, ιT, tT₀, XIsoOfEq_hom_naturality_assoc T.pE]

lemma sT₀_qT (n : ℤ) : T.sT₀ n ≫ T.qT.f n = T.eQT.f n := by
  apply ext_from_X (𝟙 T.MD) (n - 1) n (down_rel_pred n)
  · have h := T.σT_i₁' (n - 1)
    simp only [desuspMap_f] at h
    simp [sT₀, reassoc_of% h]
  · simp [sT₀]

lemma tT₀_sT₀_total (n : ℤ) : (T.tT₀ n ≫ T.iT.f n + T.qT.f n ≫ T.sT₀ n) ≫ T.eMT.f n =
    T.eMT.f n := by
  apply ext_from_X T.i₁' (n - 1) n (down_rel_pred n)
  · apply ext_from_X T.Φ (n - 1) (n - 1 + 1) (down_rel_succ (n - 1))
    · simp [tT₀, sT₀, σT, iT_f, ιT, desuspMap_f]
    · apply ext_from_X T.i₀ (n - 1) (n - 1 + 1) (down_rel_succ (n - 1))
      · simp [tT₀, sT₀, σT, iT_f, ιT, desuspMap_f]
      · simp [tT₀, sT₀, σT, iT_f, ιT, desuspMap_f]
  · have h := congrArg (fun f ↦ f.f n) T.pM_idem
    simp only [comp_f, desuspMap_f] at h
    simp [tT₀, sT₀, σT, iT_f, ιT, desuspMap_f, reassoc_of% h]

/-- **The Kar split sequence** `E ⟶ Cone(i₁') ⟶ Cone(1_M)` (`i_T`, `q_T`). -/
def splitT : KarSplit T.pE T.eMT T.eQT T.iT T.qT where
  t n := T.eMT.f n ≫ T.tT₀ n ≫ T.pE.f n
  s n := T.eQT.f n ≫ T.sT₀ n ≫ T.eMT.f n
  t_kar n := by
    have h₁ := congrArg (fun f ↦ f.f n) T.eMT_idem
    simp only [comp_f] at h₁
    simp only [assoc, T.pE_idem_f, reassoc_of% h₁]
  s_kar n := by
    have h₁ := congrArg (fun f ↦ f.f n) T.eMT_idem
    have h₂ := congrArg (fun f ↦ f.f n) T.eQT_idem
    simp only [comp_f] at h₁ h₂
    simp only [assoc, h₁, reassoc_of% h₂]
  it n := by
    have h := congrArg (fun f ↦ f.f n) T.iT_eMT
    simp only [comp_f] at h
    rw [reassoc_of% h, iT_tT₀]
  sq n := by
    have h := congrArg (fun f ↦ f.f n) T.eMT_qT
    have h₂ := congrArg (fun f ↦ f.f n) T.eQT_idem
    simp only [comp_f] at h h₂
    rw [assoc, assoc, h, sT₀_qT, h₂]
  total n := by
    have h₁ := congrArg (fun f ↦ f.f n) T.pE_iT
    have h₂ := congrArg (fun f ↦ f.f n) T.iT_eMT
    have h₃ := congrArg (fun f ↦ f.f n) T.qT_eQT
    have h₄ := congrArg (fun f ↦ f.f n) T.eMT_qT
    have h₅ := congrArg (fun f ↦ f.f n) T.eMT_idem
    simp only [comp_f] at h₁ h₂ h₃ h₄ h₅
    have e := T.tT₀_sT₀_total n
    calc (T.eMT.f n ≫ T.tT₀ n ≫ T.pE.f n) ≫ T.iT.f n +
        T.qT.f n ≫ T.eQT.f n ≫ T.sT₀ n ≫ T.eMT.f n =
        T.eMT.f n ≫ T.tT₀ n ≫ T.iT.f n + T.qT.f n ≫ T.sT₀ n ≫ T.eMT.f n := by
          rw [assoc, assoc, h₁, ← assoc (T.qT.f n), h₃]
      _ = T.eMT.f n ≫ (T.tT₀ n ≫ T.iT.f n + T.qT.f n ≫ T.sT₀ n) ≫ T.eMT.f n := by
          simp only [comp_add, add_comp, assoc, h₂, reassoc_of% h₄]
      _ = T.eMT.f n := by rw [e, h₅]

/-- **`i_T` is a Kar equivalence** `(E, p_E) ≃ (Cone(i₁'), p_Z ⊕ p_M)` (its cokernel `Cone(p_M)`
is contractible). -/
lemma isKarEquiv_iT : IsKarEquiv T.pE T.eMT T.iT :=
  T.splitT.isKarEquiv_i T.pE_idem T.eMT_idem T.eQT_idem (by rw [T.pE_iT, T.iT_eMT])
    (by rw [T.eMT_qT, T.qT_eQT]) T.pE_iT T.qT_eQT T.eQT_contr

/-! #### The square and Poincaré duality of the trace -/

@[reassoc (attr := simp)]
lemma inlX_βS (k' k : ℤ) (h : (ComplexShape.down ℤ).Rel k k') :
    inlX T.i₀' k' k h ≫ T.βS.f k = 0 := by
  simp [inlX_desc_f _ _ _ _ _ h, Homotopy.ofEq]

@[reassoc (attr := simp)]
lemma inrX_βS (k : ℤ) : inrX T.i₀' k ≫ T.βS.f k =
    fstX T.ΦW (k + 1) k (down_rel_succ k) ≫ (dualHom J (N + 1 + 1) T.pE).f k := by
  simp [coneFst]

@[reassoc (attr := simp)]
lemma star_βS_star_inlX (k' k : ℤ) (h : (ComplexShape.down ℤ).Rel k k') :
    J.star (T.βS.f k) ≫ J.star (inlX T.i₀' k' k h) = 0 := by
  rw [← J.star_comp, inlX_βS, J.star_zero]

@[reassoc (attr := simp)]
lemma star_βS_star_inrX (k : ℤ) : J.star (T.βS.f k) ≫ J.star (inrX T.i₀' k) =
    T.pE.f (N + 1 + 1 - k) ≫ J.star (fstX T.ΦW (k + 1) k (down_rel_succ k)) := by
  rw [← J.star_comp, inrX_βS, J.star_comp, dualHom_f, J.star_star]

@[reassoc (attr := simp)]
lemma star_fstX_star_i₁' (k : ℤ) : J.star (fstX T.ΦW (k + 1) k (down_rel_succ k)) ≫
    J.star (T.i₁'.f k) = J.star (J.star (T.pE.f (N + 1 + 1 - k))) ≫
      J.star (fstX T.Φ (k + 1) k (down_rel_succ k)) := by
  rw [← J.star_comp, ← J.star_comp, desuspMap_f, coneMap_f_fstX, dualHom_f]

/-- `l = -(bidual ≫ p_E) : E^{**} ⟶ E`. -/
abbrev lT : dualComplex J (N + 1 + 1) (dualComplex J (N + 1 + 1) T.E) ⟶ T.E :=
  -((bidual J (N + 1 + 1) T.E).hom ≫ T.pE)

lemma trace_square : dualHom J (N + 1 + 1) T.βS ≫ (T.trace hE).Ψ = T.lT ≫ T.iT := by
  ext r
  apply ext_to_X T.i₁' r (r - 1) (down_rel_pred r)
  · simp [Ψ_f, ΨF, iT_f, ιT, trace_top]
    rw [relTop_δφZ]
    erw [R_cast_assoc (h := by omega)]
    rw [star_fstX_R_assoc]
    simp only [desuspMap_f, Linear.units_smul_comp, assoc, Linear.comp_units_smul]
    rw [← reassoc_of% (f_comp_eqToHom T.pE (sub_sub_cancel (N + 1 + 1) r))]
    simp only [XIsoOfEq, eqToIso.hom, eqToHom_trans_assoc, ← Units.neg_smul]
    congr 1
    · simp only [τ]
      triad_sign_tac
    · simp only [inrX_coneMap_f, inrX_coneMap_f_assoc]
      rw [← reassoc_of% (f_comp_eqToHom T.pE
        (show N + 1 + 1 - (N + 1 + 1 - r) = r - 1 + 1 by omega)), T.pE_idem_f_assoc]
  · simp [Ψ_f, ΨF, iT_f, ιT, trace_top]

omit [HasBinaryBiproducts V] [HasFiniteBiproducts V] in
lemma isKarEquiv_lT :
    IsKarEquiv (dualHom J (N + 1 + 1) (dualHom J (N + 1 + 1) T.pE)) T.pE T.lT :=
  ((isKarEquiv_bidual T.pE_idem).comp (KarHtpyEquiv.refl T.pE_idem).isKarEquiv
    (dualHom_idem (dualHom_idem T.pE_idem)) T.pE_idem T.pE_idem).neg

/-- **The top of the trace is Poincaré**: `Ψ : Cone(i₀')^{N+2-*} ⟶ Cone(i₁')` is a Kar
equivalence.  Both sides are Kar-equivalent to `E` (`β_S^*` and `i_T`; the complements
`Cone(p_D)^*` and `Cone(p_M)` are contractible), and `β_S^* Ψ = -(bidual) i_T`. -/
theorem trace_isPoincareTop : (T.trace hE).IsPoincareTop := by
  have h₁ : IsKarEquiv (dualHom J (N + 1 + 1) (dualHom J (N + 1 + 1) T.pE))
      (dualHom J (N + 1 + 1) T.eMS) (dualHom J (N + 1 + 1) T.βS) := T.isKarEquiv_βS.dualHom
  have h₂ := T.isKarEquiv_lT.comp T.isKarEquiv_iT (dualHom_idem (dualHom_idem T.pE_idem))
    T.pE_idem T.eMT_idem
  rw [← T.trace_square hE] at h₂
  have hβ : T.eMS ≫ T.βS ≫ dualHom J (N + 1 + 1) T.pE = T.βS := by
    rw [T.βS_eQS, T.eMS_βS']
  exact IsKarEquiv.of_comp_left h₁ (dualHom_kar hβ) h₂ (T.trace hE).Ψ_kar
    (dualHom_idem (dualHom_idem T.pE_idem)) (dualHom_idem T.eMS_idem) T.eMT_idem

/-- **The trace is a Poincaré triad** `(M; W, Z; P)`: a cobordism rel `P` from `W` to the new
face `Z` (module 10, `p_E` in `[1, N + 2]`). -/
theorem trace_isPoincare (hW : W.IsPoincare) : (T.trace hE).IsPoincare :=
  ⟨hW, T.relBdData_isPoincare hW hE, T.trace_isPoincareTop hE⟩

/-- `W` and the new face `Z = T.relBd` are cobordant rel `P`. -/
theorem relCobordant_relBd (hW : W.IsPoincare) :
    (W.toPairOn hW).RelCobordant (T.relBd hW hE) :=
  ⟨T.trace hE, T.trace_isPoincareTop hE⟩

end TriadOn

end Trace

/-! ### Cutting the bottom degree of a desuspended complex -/

section BotTrunc

variable {K : ChainComplex V ℤ} (p : K ⟶ K) (s : K.X 0 ⟶ K.X 1)

/-- The homotopy family supported in degrees `0 ⟶ 1`, given by `-s`. -/
def botFam' (i j : ℤ) (_ : (ComplexShape.down ℤ).Rel j i) : K.X i ⟶ K.X j :=
  if h : i = 0 then (K.XIsoOfEq h).hom ≫ (-s) ≫
    (K.XIsoOfEq (by simp at *; omega : (1 : ℤ) = j)).hom else 0

omit [HasBinaryBiproducts V] in
lemma botFam'_zero : botFam' s 0 1 (by simp) = -s := by simp [botFam']

omit [HasBinaryBiproducts V] in
lemma botFam'_ne {i j : ℤ} (h : (ComplexShape.down ℤ).Rel j i) (hi : i ≠ 0) :
    botFam' s i j h = 0 := by simp [botFam', hi]

/-- `x = p - (d s + s d)`-type modification, homotopic to `p`. -/
@[implicit_reducible]
def botX' : K ⟶ K := Homotopy.nullHomotopicMap' (botFam' s) + p

/-- The homotopy `x ≃ p`. -/
def botHomotopy' : Homotopy (botX' p s) p :=
  homotopyCongr ((Homotopy.nullHomotopy' (botFam' s)).add (Homotopy.refl p)) rfl (zero_add _)

omit [HasBinaryBiproducts V] in
lemma botX'_f_zero (hsd : s ≫ K.d 1 0 = p.f 0) : (botX' p s).f 0 = 0 := by
  rw [botX', add_f_apply, Homotopy.nullHomotopicMap'_f (show (ComplexShape.down ℤ).Rel 1 0 by simp)
    (show (ComplexShape.down ℤ).Rel 0 (-1) by simp), botFam'_ne s _ (by omega : (-1 : ℤ) ≠ 0),
    botFam'_zero, comp_zero, zero_add, neg_comp, hsd, neg_add_cancel]

omit [HasBinaryBiproducts V] in
lemma botX'_f_neg (hneg : ∀ k, k < 0 → p.f k = 0) {k : ℤ} (hk : k < 0) : (botX' p s).f k = 0 := by
  rw [botX', add_f_apply, Homotopy.nullHomotopicMap'_f (show (ComplexShape.down ℤ).Rel (k + 1) k by
    simp) (show (ComplexShape.down ℤ).Rel k (k - 1) by simp), botFam'_ne s _ (by omega),
    botFam'_ne s _ (by omega), hneg k hk]
  simp

omit [HasBinaryBiproducts V] in
lemma botHomotopy'_kar (hs : p.f 0 ≫ s ≫ p.f 1 = s) (i j : ℤ) :
    p.f i ≫ (botHomotopy' p s).hom i j ≫ p.f j = (botHomotopy' p s).hom i j := by
  have e : (botHomotopy' p s).hom i j = if h : i + 1 = j then botFam' s i j h else 0 := by
    by_cases h : i + 1 = j <;> simp [botHomotopy', Homotopy.nullHomotopy'_hom, h]
  rw [e]
  split_ifs with h
  · by_cases hi : i = 0
    · subst hi
      obtain rfl : j = 1 := by omega
      rw [botFam'_zero, neg_comp, comp_neg, hs]
    · rw [botFam'_ne s h hi]; simp
  · simp

omit [HasBinaryBiproducts V] in
/-- **Cutting the bottom**: if `(K, p)` vanishes below `0` and the bottom differential is split
by `s` (`s d = p_0`), then `(Σ⁻¹K, Σ⁻¹p)` (which lives in degrees `≥ -1`) is Kar-equivalent to
`(Σ⁻¹K, q)` with `q ≤ Σ⁻¹p` vanishing below `0`. -/
theorem exists_truncBot (hp : p ≫ p = p) (hneg : ∀ k, k < 0 → p.f k = 0)
    (hs : p.f 0 ≫ s ≫ p.f 1 = s) (hsd : s ≫ K.d 1 0 = p.f 0) :
    ∃ q : desusp K ⟶ desusp K, q ≫ q = q ∧ (∀ r, r < 0 → q.f r = 0) ∧ q ≫ desuspMap p = q ∧
      Nonempty (KarHtpyEquiv (desuspMap p) q) := by
  let H : Homotopy (desuspMap (botX' p s)) (desuspMap p) := desuspHomotopy (botHomotopy' p s)
  have hp' : desuspMap p ≫ desuspMap p = desuspMap p := by rw [← desuspMap_comp, hp]
  have hH : ∀ i j, (desuspMap p).f i ≫ H.hom i j ≫ (desuspMap p).f j = H.hom i j := fun i j ↦ by
    show p.f (i + 1) ≫ (-(botHomotopy' p s).hom (i + 1) (j + 1)) ≫ p.f (j + 1) =
      -(botHomotopy' p s).hom (i + 1) (j + 1)
    rw [neg_comp, comp_neg, botHomotopy'_kar p s hs]
  have hx : ∀ r, r < 0 → (desuspMap (botX' p s)).f r = 0 := fun r hr ↦ by
    show (botX' p s).f (r + 1) = 0
    rcases lt_or_eq_of_le (show r + 1 ≤ 0 by omega) with h | h
    · exact botX'_f_neg p s hneg h
    · rw [h]; exact botX'_f_zero p s hsd
  exact ⟨truncLo H 0, truncLo_idem hp' hH hx, fun r hr ↦ truncLo_f_below H (hx r hr) hr,
    truncLo_comp_p hp' hH hx, ⟨truncLoEquiv hp' hH hx⟩⟩

end BotTrunc

/-! ### Raw Poincaré pairs (no support condition) and their transport -/

/-- A strictly symmetric Poincaré pair on the boundary `P` **without** the support condition on
the top (the new face `Z_D` of the relative boundary construction lives in `[-1, N + 2]`). -/
structure RelRawPair (P : SymPoincare J N) where
  D : ChainComplex V ℤ
  pD : D ⟶ D
  pD_idem : pD ≫ pD = pD
  j : P.C ⟶ D
  j_kar : P.p ≫ j ≫ pD = j
  δφ : Homotopy (dualHom J N j ≫ P.φ ≫ j) 0
  δφ_kar : ∀ r r', (dualHom J N pD).f r ≫ δφ.hom r r' ≫ pD.f r' = δφ.hom r r'
  symm : IsSymmHomotopy J N δφ
  poincare : IsKarEquiv (dualHom J (N + 1) (coneMap P.p pD (comm_of_kar P.p_idem pD_idem j_kar)))
    pD (relDuality δφ)

namespace RelRawPair

variable {P : SymPoincare J N} (X : RelRawPair P)

/-- A raw pair whose top is concentrated in `[0, N + 1]` is a Poincaré pair. -/
@[simps, implicit_reducible]
def toPairOn (hs : SupportedIn X.pD 0 (N + 1)) : PairOn P :=
  ⟨X.D, X.pD, X.pD_idem, hs, X.j, X.j_kar, X.δφ, X.δφ_kar, X.symm, X.poincare⟩

lemma j_comp_pD : X.j ≫ X.pD = X.j := kar_right X.pD_idem X.j_kar

lemma p_comp_j : P.p ≫ X.j = X.j := kar_left P.p_idem X.j_kar

variable {D' : ChainComplex V ℤ} {pD' : D' ⟶ D'} (e : KarHtpyEquiv X.pD pD')

/-- The relative structure `f δφ f^*` on `j f`. -/
def transportDδφ : Homotopy (dualHom J N (X.j ≫ e.f) ≫ P.φ ≫ X.j ≫ e.f) 0 :=
  homotopyCongr ((X.δφ.compRight e.f).compLeft (dualHom J N e.f)) (by simp) (by simp)

lemma transportDδφ_hom (r r' : ℤ) : (X.transportDδφ e).hom r r' =
    (dualHom J N e.f).f r ≫ X.δφ.hom r r' ≫ e.f.f r' := rfl

lemma relDuality_transportDδφ (hc : P.p ≫ X.j ≫ e.f = X.j ≫ e.f) :
    relDuality (X.transportDδφ e) =
      dualHom J (N + 1) (coneMap P.p e.f hc) ≫ relDuality X.δφ ≫ e.f := by
  ext r
  have hφ : J.star (P.p.f (N - r)) ≫ P.φ.f r = P.φ.f r := by
    rw [← dualHom_f, ← comp_f, P.dualHom_p_comp_φ]
  simp [star_coneMap_f hc _ _ (down_rel_sub N r), relTop, transportDδφ_hom, reassoc_of% hφ,
    add_comm, star_f_XIsoOfEq_assoc]

/-- The source `(Cone(j)^{N+1-*}, (p ⊕ p_D)^*)` of `Ψ` lives in `[-1, N + 1]` if `p_D` lives in
`[0, N + 2]`. -/
lemma supportedIn_coneIdem (hs : SupportedIn X.pD 0 (N + 1 + 1)) :
    SupportedIn (dualHom J (N + 1) (coneMap P.p X.pD (comm_of_kar P.p_idem X.pD_idem X.j_kar)))
      (-1) (N + 1) := by
  intro r hr
  rw [dualHom_f, coneMap_f _ (N + 1 - r) (N - r) (down_rel_sub N r)]
  simp [P.support (N - r) (by omega), hs (N + 1 - r) (by omega)]

variable [HasFiniteBiproducts V]

/-- **Transport of a raw pair along a target equivalence** `e : (D, p_D) ≃ (D', p_D')`. -/
@[simps, implicit_reducible]
def transportD (hpD' : pD' ≫ pD' = pD') : RelRawPair P where
  D := D'
  pD := pD'
  pD_idem := hpD'
  j := X.j ≫ e.f
  j_kar := by simp [reassoc_of% X.p_comp_j]
  δφ := X.transportDδφ e
  δφ_kar r r' := by
    have h₁ : (dualHom J N pD').f r ≫ (dualHom J N e.f).f r = (dualHom J N e.f).f r := by
      rw [← comp_f, ← dualHom_comp, e.fp]
    have h₂ : e.f.f r' ≫ pD'.f r' = e.f.f r' := by rw [← comp_f, e.fp]
    simp only [transportDδφ_hom, assoc, h₂, reassoc_of% h₁]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    have e₁ : (X.transportDδφ e).hom =
        fun r r' ↦ (dualHom J N e.f).f r ≫ X.δφ.hom r r' ≫ e.f.f r' := rfl
    rw [e₁, transposeHomFamily_conj', transposeHomFamily_eq X.symm]
  poincare := by
    have hc : P.p ≫ X.j ≫ e.f = X.j ≫ e.f := by simp [reassoc_of% X.p_comp_j]
    rw [relDuality_transportDδφ X e hc]
    have hC := isKarEquiv_coneMap P.p_idem X.pD_idem P.p_idem hpD' X.j_kar
      (j' := X.j ≫ e.f) (by simp [reassoc_of% X.p_comp_j]) (by simp) e.f_kar hc
      (KarHtpyEquiv.refl P.p_idem).isKarEquiv e.isKarEquiv
    exact hC.dualHom.comp (X.poincare.comp e.isKarEquiv
      (dualHom_idem (coneMap_idem _ P.p_idem X.pD_idem)) X.pD_idem hpD')
      (dualHom_idem (coneMap_idem _ P.p_idem hpD'))
      (dualHom_idem (coneMap_idem _ P.p_idem X.pD_idem)) hpD'

/-- The Kar equivalence `Ψ : (Cone(j)^{N+1-*}, (p ⊕ p_D)^*) ≃ (D, p_D)`. -/
def ΨEquiv : KarHtpyEquiv
    (dualHom J (N + 1) (coneMap P.p X.pD (comm_of_kar P.p_idem X.pD_idem X.j_kar))) X.pD :=
  KarHtpyEquiv.ofIsKarEquiv X.poincare
    (relDuality_kar X.δφ X.pD_idem _ X.j_comp_pD P.dualHom_p_comp_φ X.δφ_kar)
    (dualHom_idem (coneMap_idem _ P.p_idem X.pD_idem)) X.pD_idem

/-- **Cutting the top by Poincaré duality**: if `p_D` lives in `[0, N + 2]`, then `(D, p_D)` is
Kar-equivalent to `(D, q)` with `q ≤ p_D` concentrated in `[0, N + 1]` (`(D, p_D)` is equivalent
to `(Cone(j)^{N+1-*}, (p ⊕ p_D)^*)`, which lives in `[-1, N + 1]`). -/
abbrev truncTopIdem (hs : SupportedIn X.pD 0 (N + 1 + 1)) : X.D ⟶ X.D :=
  X.ΨEquiv.truncIdem X.pD_idem (-1) (N + 1) (X.supportedIn_coneIdem hs)

omit [HasFiniteBiproducts V] in
lemma truncTopIdem_idem (hs : SupportedIn X.pD 0 (N + 1 + 1)) :
    X.truncTopIdem hs ≫ X.truncTopIdem hs = X.truncTopIdem hs :=
  X.ΨEquiv.truncIdem_idem X.pD_idem _ _ _

omit [HasFiniteBiproducts V] in
lemma supportedIn_truncTopIdem (hs : SupportedIn X.pD 0 (N + 1 + 1)) :
    SupportedIn (X.truncTopIdem hs) 0 (N + 1) := by
  intro r hr
  rcases hr with hr | hr
  · show (X.ΨEquiv.truncIdem X.pD_idem (-1) (N + 1) (X.supportedIn_coneIdem hs)).f r = 0
    rw [← X.ΨEquiv.p_comp_truncIdem X.pD_idem (-1) (N + 1) (X.supportedIn_coneIdem hs), comp_f,
      hs r (Or.inl hr), zero_comp]
  · exact X.ΨEquiv.supportedIn_truncIdem X.pD_idem _ _ _ r (Or.inr hr)

/-- The equivalence `(D, p_D) ≃ (D, q)`. -/
def truncTopEquiv (hs : SupportedIn X.pD 0 (N + 1 + 1)) : KarHtpyEquiv X.pD (X.truncTopIdem hs) :=
  X.ΨEquiv.symm.trans (X.ΨEquiv.trunc X.pD_idem _ _ _)

/-- **The top-truncated pair**: a Poincaré pair on `P` (support `[0, N + 1]`). -/
def truncTop (hs : SupportedIn X.pD 0 (N + 1 + 1)) : PairOn P :=
  (X.transportD (X.truncTopEquiv hs) (X.truncTopIdem_idem hs)).toPairOn
    (X.supportedIn_truncTopIdem hs)

@[simp]
lemma truncTop_pD (hs : SupportedIn X.pD 0 (N + 1 + 1)) :
    (X.truncTop hs).pD = X.truncTopIdem hs := rfl

end RelRawPair

/-! ### The relative boundary construction in general degrees -/

namespace TriadOn

variable {P : SymPoincare J N} {W : PairData P} (T : TriadOn W (PairData.zero P))

/-- The idempotent `p_E^* ⊕ p_D ⊕ p_E` of `Cone(Φ)` (so `p_Z = Σ⁻¹ pZc`). -/
abbrev pZc : cone T.Φ ⟶ cone T.Φ := coneMap (dualHom J (N + 1 + 1) T.pE) T.coneIdem₀ T.Φ_comm

lemma pZc_idem : T.pZc ≫ T.pZc = T.pZc :=
  coneMap_idem _ (dualHom_idem T.pE_idem) (coneMap_idem _ W.pD_idem T.pE_idem)

lemma pZc_f_neg {k : ℤ} (hk : k < 0) : T.pZc.f k = 0 := by
  have h₁ : T.pE.f (N + 1 + 1 - (k - 1)) = 0 := T.support _ (by omega)
  have h₂ : W.pD.f (k - 1) = 0 := W.support _ (by omega)
  have h₃ : T.pE.f k = 0 := T.support _ (by omega)
  rw [coneMap_f _ k (k - 1) (by simp)]
  simp [coneMap_f _ k (k - 1) (by simp), h₁, h₂, h₃]

lemma pZc_f_zero : T.pZc.f 0 =
    sndX T.Φ 0 ≫ sndX T.i₀ 0 ≫ T.pE.f 0 ≫ inrX T.i₀ 0 ≫ inrX T.Φ 0 := by
  have h₁ : T.pE.f (N + 1 + 1 - -1) = 0 := T.support _ (by omega)
  have h₂ : W.pD.f (-1) = 0 := W.support _ (by omega)
  rw [coneMap_f _ 0 (-1) (by simp)]
  simp [coneMap_f _ 0 (-1) (by simp), h₁, h₂]

variable (a : T.E.X 0 ⟶ T.E.X (N + 1 + 1 - 0)) (b : T.E.X 0 ⟶ W.D.X 0) (c : T.E.X 0 ⟶ T.E.X 1)

/-- The bottom contraction of `Cone(Φ)`: `e ↦ (a e, b e, c e)` on `E_0` (compressed). -/
def botS : (cone T.Φ).X 0 ⟶ (cone T.Φ).X 1 :=
  T.pZc.f 0 ≫ sndX T.Φ 0 ≫ sndX T.i₀ 0 ≫ (a ≫ inlX T.Φ 0 1 (by simp) +
    b ≫ inlX T.i₀ 0 1 (by simp) ≫ inrX T.Φ 1 + c ≫ inrX T.i₀ 1 ≫ inrX T.Φ 1) ≫ T.pZc.f 1

lemma botS_kar : T.pZc.f 0 ≫ T.botS a b c ≫ T.pZc.f 1 = T.botS a b c := by
  simp only [botS, ← assoc, idem_f T.pZc_idem]
  simp only [assoc, idem_f T.pZc_idem]

lemma botS_d (hab : T.pE.f 0 ≫ (a ≫ T.top 0 + b ≫ T.i₀.f 0 + c ≫ T.E.d 1 0) ≫ T.pE.f 0 =
    T.pE.f 0) : T.botS a b c ≫ (cone T.Φ).d 1 0 = T.pZc.f 0 := by
  have h1 : T.pZc.f 1 ≫ (cone T.Φ).d 1 0 = (cone T.Φ).d 1 0 ≫ T.pZc.f 0 := T.pZc.comm 1 0
  have key : (a ≫ inlX T.Φ 0 1 (by simp) + b ≫ inlX T.i₀ 0 1 (by simp) ≫ inrX T.Φ 1 +
      c ≫ inrX T.i₀ 1 ≫ inrX T.Φ 1) ≫ (cone T.Φ).d 1 0 ≫ sndX T.Φ 0 ≫ sndX T.i₀ 0 =
      a ≫ T.top 0 + b ≫ T.i₀.f 0 + c ≫ T.E.d 1 0 := by
    simp [d_sndX_assoc T.Φ 1 0 (by simp), d_sndX T.i₀ 1 0 (by simp), add_assoc]
  have hp0 : T.pZc.f 0 ≫ sndX T.Φ 0 ≫ sndX T.i₀ 0 = sndX T.Φ 0 ≫ sndX T.i₀ 0 ≫ T.pE.f 0 := by
    rw [pZc_f_zero]; simp
  calc T.botS a b c ≫ (cone T.Φ).d 1 0 = (T.pZc.f 0 ≫ sndX T.Φ 0 ≫ sndX T.i₀ 0) ≫
        ((a ≫ inlX T.Φ 0 1 (by simp) + b ≫ inlX T.i₀ 0 1 (by simp) ≫ inrX T.Φ 1 +
          c ≫ inrX T.i₀ 1 ≫ inrX T.Φ 1) ≫ (cone T.Φ).d 1 0 ≫ sndX T.Φ 0 ≫ sndX T.i₀ 0) ≫
          T.pE.f 0 ≫ inrX T.i₀ 0 ≫ inrX T.Φ 0 := by
        simp only [botS, assoc]
        rw [h1, pZc_f_zero]
    _ = T.pZc.f 0 := by
        rw [key, hp0, assoc, assoc, reassoc_of% hab, pZc_f_zero]

section General

variable [HasFiniteBiproducts V]

/-- The new face as a raw Poincaré pair (`Z_D` in `[-1, N + 2]`, no support condition). -/
@[simps, implicit_reducible]
def relBdRaw (hW : W.IsPoincare) : RelRawPair P where
  D := T.ZD
  pD := T.pZ
  pD_idem := T.pZ_idem
  j := T.jZ
  j_kar := T.jZ_kar
  δφ := T.δφZ
  δφ_kar := T.δφZ_kar
  symm := T.δφZ_symm
  poincare := T.isKarEquiv_δφZ hW

/-- **The relative boundary construction in general degrees** (`E` in `[0, N + 2]`): if the
bottom differential `E^{N+2} ⊕ D_0 ⊕ E_1 ⟶ E_0` of `Z_D` is Kar-split (`hab`; the relative
"connectivity" condition, cf. `QuotPoincare.exists_flat`), then there is a Poincaré pair `Z` on
`P` (support `[0, N + 1]`) with `(Z_D, p_Z) ≃ (Z.D, Z.p_D)`: cut the bottom of `Z_D` by the
splitting (`exists_truncBot`), transport, and cut the top by Poincaré duality
(`RelRawPair.truncTop`). -/
theorem exists_relBd (hW : W.IsPoincare)
    (hab : T.pE.f 0 ≫ (a ≫ T.top 0 + b ≫ T.i₀.f 0 + c ≫ T.E.d 1 0) ≫ T.pE.f 0 = T.pE.f 0) :
    ∃ Z : PairOn P, Nonempty (KarHtpyEquiv T.pZ Z.pD) := by
  obtain ⟨q₁, hq₁, hneg, hle, ⟨e₁⟩⟩ := exists_truncBot T.pZc (T.botS a b c) T.pZc_idem
    (fun k hk ↦ T.pZc_f_neg hk) (T.botS_kar a b c) (T.botS_d a b c hab)
  have hs₁ : SupportedIn q₁ 0 (N + 1 + 1) := by
    intro r hr
    rcases hr with hr | hr
    · exact hneg r hr
    · rw [← hle, comp_f, T.pZ_support T.support le_rfl (by omega) r (Or.inr (by omega)),
        comp_zero]
  let X₁ := (T.relBdRaw hW).transportD e₁ hq₁
  exact ⟨X₁.truncTop hs₁, ⟨e₁.trans (X₁.truncTopEquiv hs₁)⟩⟩

end General

end TriadOn

/-! ### Contractibility modulo `U` -/

namespace TriadOn

variable {A : InvCat} {F : KaroubiFiltration A} {P : SymPoincare A.inv N} {W : PairData P}
  (T : TriadOn W (PairData.zero P))

variable (F) in
/-- The top of the triad with empty second face is **Poincaré modulo `U`**: `Ψ₀` is a Kar
equivalence in `Kar(A/U)`. -/
def IsPoincareTopMod : Prop :=
  IsKarEquiv (dualHom F.quot.inv (N + 1 + 1) (F.projF.mapH T.coneIdem₀)) (F.projF.mapH T.pE)
    (F.projF.mapDual T.Ψ₀)

/-- If the top is Poincaré modulo `U`, then `Φ = TΨ₀` is a Kar equivalence in `A/U`. -/
lemma isKarEquiv_mapH_Φ (hT : T.IsPoincareTopMod F) :
    IsKarEquiv (F.projF.mapH (dualHom A.inv (N + 1 + 1) T.pE)) (F.projF.mapH T.coneIdem₀)
      (F.projF.mapH T.Φ) := by
  have hc : F.projF.mapH T.coneIdem₀ ≫ F.projF.mapH T.coneIdem₀ = F.projF.mapH T.coneIdem₀ := by
    rw [← Functor.map_comp, coneMap_idem _ W.pD_idem T.pE_idem]
  have he : F.projF.mapH T.pE ≫ F.projF.mapH T.pE = F.projF.mapH T.pE := by
    rw [← Functor.map_comp, T.pE_idem]
  have h₁ := IsKarEquiv.transposeHom hc he hT
  rw [InvFunctor.transposeHom_mapDual] at h₁
  have h₂ := h₁.conjIso (F.projF.mapDualIso (N + 1 + 1) T.E).symm
  have e₁ : (F.projF.mapDualIso (N + 1 + 1) T.E).symm.inv ≫ dualHom F.quot.inv (N + 1 + 1)
      (F.projF.mapH T.pE) ≫ (F.projF.mapDualIso (N + 1 + 1) T.E).symm.hom =
      F.projF.mapH (dualHom A.inv (N + 1 + 1) T.pE) := by
    rw [F.projF.dualHom_mapH]; simp
  have e₂ : (F.projF.mapDualIso (N + 1 + 1) T.E).symm.inv ≫
      F.projF.mapDual (transposeHom A.inv (N + 1 + 1) T.Ψ₀) = F.projF.mapH T.Φ := by
    rw [F.projF.mapDual_eq]; simp [Φ]
  rwa [e₁, e₂] at h₂

/-- **The new face is contractible modulo `U`** if the top is Poincaré modulo `U`. -/
theorem contractibleMod_pZ (hT : T.IsPoincareTopMod F) : F.ContractibleMod T.pZ :=
  KaroubiFiltration.contractibleMod_desusp_cone (dualHom_idem T.pE_idem)
    (coneMap_idem _ W.pD_idem T.pE_idem) T.Φ_kar (T.isKarEquiv_mapH_Φ hT)

end TriadOn

/-! ### Supports: the new face over `U` -/

namespace TriadOn

variable {A : InvCat} (F : KaroubiFiltration A) {P : SymPoincare A.inv N} {W : PairData P}
  (T : TriadOn W (PairData.zero P))

/-- **Domination of a face**: a Poincaré pair `Z` on `P` (all chain objects of `P` in `U`) whose
top is contractible modulo `U` makes `P` null-cobordant over `Kar(U)`: transport `Z` to the Kar(U)
model of its top (`exists_subModel`, `SymPair.transportD`) and lift (`SymPair.nullCobordant_lift`). -/
theorem _root_.HSFormal.LTheory.PairOn.nullCobordant_lift_of_contractibleMod (Z : PairOn P)
    (hP : ∀ r, F.U (P.C.X r)) (hc : F.ContractibleMod Z.pD) :
    NullCobordant (P.lift (U := F.U) hP) := by
  obtain ⟨M⟩ := KaroubiFiltration.exists_subModel Z.pD_idem Z.support hc
  have hp' : F.inclI.mapH M.e ≫ F.inclI.mapH M.e = F.inclI.mapH M.e := by
    rw [← Functor.map_comp, M.e_idem]
  have hs' : SupportedIn (F.inclI.mapH M.e) 0 (N + 1) := fun r hr ↦ by
    change F.inclI.F.map (M.e.f r) = 0
    rw [M.support r hr, Functor.map_zero]
  exact (Z.toPair.transportD M.equiv hp' hs').nullCobordant_lift hP fun r ↦ (M.X.X r).2

/-- **The boundary is null-cobordant over `Kar(U)`** (the consumer form for (L2), `p_E` in
`[1, N + 2]`): if `P` has all chain objects in `U`, `W` is a Poincaré pair on `P`, and the triad
`T = (E; W, ∅; P)` is Poincaré modulo `U`, then the new face `T.relBd` (a Poincaré pair on `P`,
contractible modulo `U`) dominated by `U` is a null-cobordism of `P` in `U`. -/
theorem nullCobordant_lift_of_relBd (hP : ∀ r, F.U (P.C.X r)) (hW : W.IsPoincare)
    (hT : T.IsPoincareTopMod F) (hE : SupportedIn T.pE 1 (N + 1 + 1)) :
    NullCobordant (P.lift (U := F.U) hP) :=
  (T.relBd hW hE).nullCobordant_lift_of_contractibleMod F hP (T.contractibleMod_pZ hT)

/-- **The boundary is null-cobordant over `Kar(U)`**, general degrees (`p_E` in `[0, N + 2]`,
bottom splitting `hab` of the new face, see `exists_relBd`). -/
theorem nullCobordant_lift_of_relBd' (hP : ∀ r, F.U (P.C.X r)) (hW : W.IsPoincare)
    (hT : T.IsPoincareTopMod F) (a : T.E.X 0 ⟶ T.E.X (N + 1 + 1 - 0)) (b : T.E.X 0 ⟶ W.D.X 0)
    (c : T.E.X 0 ⟶ T.E.X 1)
    (hab : T.pE.f 0 ≫ (a ≫ T.top 0 + b ≫ T.i₀.f 0 + c ≫ T.E.d 1 0) ≫ T.pE.f 0 = T.pE.f 0) :
    NullCobordant (P.lift (U := F.U) hP) := by
  obtain ⟨Z, ⟨e⟩⟩ := T.exists_relBd a b c hW hab
  exact Z.nullCobordant_lift_of_contractibleMod F hP ((T.contractibleMod_pZ hT).of_karHtpyEquiv e)

end TriadOn


/-! ### Addendum to the relative cascade: killing the boundary of the frozen boundary -/

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ}

/-- **Relative cascades killing a further `I_U`-family** (addendum to `RelLift.nonempty_cascade`):
for maps `k_r : K_r ⟶ X̃_r` factoring through `U`, the relative cascade can be chosen with
`k_r ≫ πU = 0` in every degree. -/
theorem RelLift.exists_cascade_kill (R : F.RelLift N) {K : ℤ → A} (k : ∀ r, K r ⟶ R.X r)
    (hk : ∀ r, FactorsThrough F.U (k r)) : ∃ c : R.Cascade, ∀ r, k r ≫ (c.σ r).πU = 0 := by
  obtain ⟨c, hc⟩ := R.toSymLift.exists_cascade_with
    (fun r τ ↦ ((R.j (r + 1) ≫ R.d (r + 1) r - R.B.d (r + 1) r ≫ R.j r) ≫ τ.πU = 0 ∧
      (A.inv.star (R.j (N - r)) ≫ R.ψ r ≫ R.j r -
        (R.dualD r (r - 1) ≫ R.H (r - 1) r + R.H r (r + 1) ≫ R.d (r + 1) r)) ≫ τ.πU = 0) ∧
      k r ≫ τ.πU = 0)
    fun r ↦ ((eventually_comp_πU (R.j_comm _ _)).and (eventually_comp_πU (R.H_comm r))).and
      (eventually_comp_πU (hk r))
  refine ⟨⟨c, fun i k ↦ ?_, fun r ↦ (hc r).1.2⟩, fun r ↦ (hc r).2⟩
  by_cases h : i = k + 1
  · subst h; exact (hc k).1.1
  · rw [R.shape i k (by simp; omega), R.B.shape i k (by simp; omega)]; simp

/-- **The boundary of the frozen boundary dies** (the `hi : j_W i = 0` input of `TriadOn.ofRel`):
if `g : C ⟶ B` has source with all objects in `U` (e.g. `g = j_W : ∂W ⟶ W`, `∂W` in `U`), the
relative cascade can be chosen so that `g ≫ j'' = 0` on the nose. -/
theorem RelLift.exists_cascade_comp_jHom (R : F.RelLift N) {C : ChainComplex A ℤ} (g : C ⟶ R.B)
    (hC : ∀ r, F.U (C.X r)) : ∃ c : R.Cascade, g ≫ c.jHom = 0 := by
  obtain ⟨c, hc⟩ := R.exists_cascade_kill (fun r ↦ g.f r ≫ R.j r)
    fun r ↦ by simpa using FactorsThrough.of_mem (hC r) (𝟙 _) (g.f r ≫ R.j r)
  exact ⟨c, by ext r; simpa using hc r⟩

end KaroubiFiltration

/-! ### The top modulo `U` as a pair of `A/U` -/

namespace TriadOn

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {P : SymPoincare A.inv N}
  {W : PairData P} (T : TriadOn W (PairData.zero P))

variable (F) in
/-- The closed `(N+1)`-dimensional complex `W/U` of `A/U` (the face `W` with its boundary `P`
killed). -/
abbrev quotBd (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) : SymPoincare F.quot.inv (N + 1) :=
  (W.toPairOn hW).toPair.toQuot F hP

lemma quotBd_φ_f (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) (r : ℤ) :
    (quotBd F hW hP).φ.f r = F.proj.F.map (relTop W.δφ r) :=
  SymPair.toClosed_φ_f _ _ _ r

lemma quot_triadCycle (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) :
    (F.proj.mapDualIso (N + 1) T.E).inv ≫
      F.proj.mapH (triadCycle W (PairData.zero P) T.i₀ T.i₁ T.comm) =
    dualHom F.quot.inv (N + 1) (F.proj.mapH T.i₀) ≫ (quotBd F hW hP).φ ≫ F.proj.mapH T.i₀ := by
  ext r
  simp only [comp_f, InvFunctor.mapDualIso_inv_f, id_comp, InvFunctor.mapH,
    Functor.mapHomologicalComplex_map_f, triadCycle_f, T.i₁_eq_zero, zero_f,
    A.inv.star_zero, zero_comp, sub_zero, dualHom_f, quotBd_φ_f, Functor.map_comp,
    F.proj.map_star]

variable (F) in
/-- **The top of `T` modulo `U`**, as an `(N+2)`-dimensional pair `(W/U ⟶ E/U)` of `A/U` on the
closed complex `W/U` (the boundary `P` lies in `U`). -/
@[simps, implicit_reducible]
def quotData (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) : PairData (quotBd F hW hP) where
  D := F.proj.mapC T.E
  pD := F.proj.mapH T.pE
  pD_idem := by rw [← Functor.map_comp, T.pE_idem]
  support r hr := by
    change F.proj.F.map (T.pE.f r) = 0
    rw [T.support r hr, Functor.map_zero]
  j := F.proj.mapH T.i₀
  j_kar := by
    change F.proj.mapH W.pD ≫ _ ≫ _ = _
    simp only [← Functor.map_comp, T.i₀_kar]
  δφ := homotopyCongr ((F.proj.F.mapHomotopy T.δφ).compLeft (F.proj.mapDualIso (N + 1) T.E).inv)
    (T.quot_triadCycle hW hP) (by simp)
  δφ_kar r r' := by
    simp only [homotopyCongr_hom, Homotopy.compLeft_hom, Functor.mapHomotopy_hom,
      InvFunctor.mapDualIso_inv_f, id_comp, dualHom_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← F.proj.map_star, ← Functor.map_comp]
    rw [← dualHom_f, T.δφ_kar]
  symm := by
    have e : ((F.proj.F.mapHomotopy T.δφ).compLeft (F.proj.mapDualIso (N + 1) T.E).inv).hom =
        fun r r' ↦ F.proj.F.map (T.δφ.hom r r') := by
      funext r r'; simp; exact Category.id_comp _
    have hs := T.symm
    rw [IsSymmHomotopy, transposeHomotopy_hom] at hs ⊢
    change transposeHomFamily F.quot.inv (N + 1)
      ((F.proj.F.mapHomotopy T.δφ).compLeft (F.proj.mapDualIso (N + 1) T.E).inv).hom =
        ((F.proj.F.mapHomotopy T.δφ).compLeft (F.proj.mapDualIso (N + 1) T.E).inv).hom
    rw [e, F.proj.transposeHomFamily_map, hs]

lemma quotData_δφ_hom (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) (r r' : ℤ) :
    (T.quotData F hW hP).δφ.hom r r' = F.proj.F.map (T.δφ.hom r r') := by
  simp [quotData]; exact Category.id_comp _

lemma relTop_quotData (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) (r : ℤ) :
    relTop (T.quotData F hW hP).δφ r = F.proj.F.map (T.top r) := by
  simp only [relTop, top, hTop, quotData_δφ_hom, XIsoOfEq, eqToIso.hom, Functor.map_comp,
    eqToHom_map]

/-- **`Ψ₀` modulo `U` is the relative duality of the top modulo `U`**, under the cone comparison
isomorphism. -/
lemma dualHom_coneComparison_comp_relDuality (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) :
    dualHom F.quot.inv (N + 1 + 1) (F.proj.coneComparison T.i₀) ≫
      relDuality (T.quotData F hW hP).δφ = F.proj.mapDual T.Ψ₀ := by
  ext r
  have h₁ := congrArg F.quot.inv.star (F.proj.inrX_coneComparison_f T.i₀ (N + 1 + 1 - r))
  have h₂ := congrArg F.quot.inv.star
    (F.proj.inlX_coneComparison_f T.i₀ _ _ (down_rel_sub (N + 1) r))
  simp only [F.quot.inv.star_comp] at h₁ h₂
  rw [comp_f, dualHom_f, relDuality_f, relTop_quotData, quotBd_φ_f, InvFunctor.mapDual_f, Ψ₀_f,
    comp_add, reassoc_of% h₁, Linear.comp_units_smul, reassoc_of% h₂]
  simp only [InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, Functor.map_add,
    Functor.map_comp, Functor.map_units_smul, F.proj.map_star]

/-- **The top is Poincaré modulo `U` iff the top modulo `U` is a Poincaré pair** on `W/U`. -/
theorem isPoincareTopMod_iff (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r)) :
    T.IsPoincareTopMod F ↔ (T.quotData F hW hP).IsPoincare := by
  set c := F.proj.coneComparison T.i₀
  have e₀ := F.proj.coneComparison_comp_map_coneMap T.i₀
    (comm_of_kar W.pD_idem T.pE_idem T.i₀_kar)
  have hR := T.dualHom_coneComparison_comp_relDuality hW hP
  have hc : (T.quotData F hW hP).coneIdem = c ≫ F.proj.mapH T.coneIdem₀ ≫ inv c := by
    rw [← assoc, e₀, assoc, IsIso.hom_inv_id, comp_id]; rfl
  have e₁ : dualHom F.quot.inv (N + 1 + 1) (inv c) ≫
      dualHom F.quot.inv (N + 1 + 1) (F.proj.mapH T.coneIdem₀) ≫ dualHom F.quot.inv (N + 1 + 1) c =
      dualHom F.quot.inv (N + 1 + 1) (T.quotData F hW hP).coneIdem := by
    rw [hc, dualHom_comp, dualHom_comp, assoc]
  have e₂ : dualHom F.quot.inv (N + 1 + 1) (inv c) ≫ F.proj.mapDual T.Ψ₀ =
      relDuality (T.quotData F hW hP).δφ := by
    rw [← hR, ← assoc, ← dualHom_comp, IsIso.hom_inv_id, dualHom_id, id_comp]
  have e₃ : dualHom F.quot.inv (N + 1 + 1) c ≫
      dualHom F.quot.inv (N + 1 + 1) (T.quotData F hW hP).coneIdem ≫
        dualHom F.quot.inv (N + 1 + 1) (inv c) =
      dualHom F.quot.inv (N + 1 + 1) (F.proj.mapH T.coneIdem₀) := by
    rw [← dualHom_comp, ← dualHom_comp, hc]
    congr 1
    simp
  unfold IsPoincareTopMod PairData.IsPoincare
  change IsKarEquiv (dualHom F.quot.inv (N + 1 + 1) (F.proj.mapH T.coneIdem₀)) (F.proj.mapH T.pE)
    (F.proj.mapDual T.Ψ₀) ↔ _
  constructor
  · intro h
    have h₁ := h.conjIso (dualIso F.quot.inv (N + 1 + 1) (asIso c))
    simp only [dualIso_inv, dualIso_hom, asIso_inv, asIso_hom] at h₁
    rw [e₁, e₂] at h₁
    exact h₁
  · intro h
    have h₁ := h.conjIso (dualIso F.quot.inv (N + 1 + 1) (asIso c)).symm
    simp only [Iso.symm_inv, Iso.symm_hom, dualIso_inv, dualIso_hom, asIso_inv, asIso_hom] at h₁
    rw [e₃, hR] at h₁
    exact h₁

end TriadOn

/-! ### Relative bottom compression -/

namespace TriadOn

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {P : SymPoincare A.inv N}
  {W : PairData P} (T : TriadOn W (PairData.zero P)) (ε : T.E.X 0 ⟶ T.E.X 0)

/-- `ε` in degree `0`, `0` elsewhere. -/
def epsF (r : ℤ) : T.E.X r ⟶ T.E.X r :=
  if h : r = 0 then (T.E.XIsoOfEq h).hom ≫ ε ≫ (T.E.XIsoOfEq h.symm).hom else 0

@[simp] lemma epsF_zero : T.epsF ε 0 = ε := by simp [epsF]

lemma epsF_ne {r : ℤ} (h : r ≠ 0) : T.epsF ε r = 0 := by simp [epsF, h]

/-- The compressed idempotent `q = p_E - ε` (`ε` only in degree `0`). -/
def qF (r : ℤ) : T.E.X r ⟶ T.E.X r := T.pE.f r - T.epsF ε r

lemma qF_ne {r : ℤ} (h : r ≠ 0) : T.qF ε r = T.pE.f r := by simp [qF, T.epsF_ne ε h]

lemma qF_zero : T.qF ε 0 = T.pE.f 0 - ε := by simp [qF]

@[reassoc]
lemma pE_f_idem (r : ℤ) : T.pE.f r ≫ T.pE.f r = T.pE.f r := by rw [← comp_f, T.pE_idem]

variable {T ε} (hp0 : T.pE.f 0 = 𝟙 _) (hε : ε ≫ ε = ε)

lemma qF_neg_one : T.qF ε (-1) = 0 := by
  rw [T.qF_ne ε (by omega), T.support (-1) (by omega)]

include hp0 in
lemma p_qF (r : ℤ) : T.pE.f r ≫ T.qF ε r = T.qF ε r := by
  by_cases h : r = 0
  · subst h; rw [hp0, id_comp]
  · rw [T.qF_ne ε h, T.pE_f_idem]

include hp0 in
lemma qF_p (r : ℤ) : T.qF ε r ≫ T.pE.f r = T.qF ε r := by
  by_cases h : r = 0
  · subst h; rw [hp0, comp_id]
  · rw [T.qF_ne ε h, T.pE_f_idem]

include hp0 in
lemma d_zero_neg_one : T.E.d 0 (-1) = 0 := by
  rw [← id_comp (T.E.d 0 (-1)), ← hp0, T.pE.comm, T.support (-1) (by omega), comp_zero]

include hp0 hε in
@[reassoc]
lemma qF_idem (r : ℤ) : T.qF ε r ≫ T.qF ε r = T.qF ε r := by
  by_cases h : r = 0
  · subst h; simp [qF_zero, hp0, hε]
  · rw [T.qF_ne ε h, T.pE_f_idem]

lemma map_qF (hU : FactorsThrough F.U ε) (r : ℤ) :
    F.proj.F.map (T.qF ε r) = F.proj.F.map (T.pE.f r) := by
  rw [F.proj_map_eq_iff, qF, sub_sub_cancel_left]
  by_cases h : r = 0
  · subst h; simpa using hU.neg
  · rw [T.epsF_ne ε h, neg_zero]; exact FactorsThrough.zero

variable (T ε)

/-- **The compressed top** `E♭ = (E, p_E d q)`: the `ε`-part of `E_0` cut off from the image
of `d`. -/
@[simps, implicit_reducible]
def flatE : ChainComplex A ℤ where
  X := T.E.X
  d i j := T.pE.f i ≫ T.E.d i j ≫ T.qF ε j
  shape i j h := by simp [T.E.shape i j h]
  d_comp_d' i j k _ hjk := by
    by_cases h : j = 0
    · subst h
      obtain rfl : k = -1 := by simp at hjk; omega
      simp [qF_neg_one]
    · simp only [assoc, T.qF_ne ε h, T.pE_f_idem_assoc, T.pE.comm_assoc j k,
        HomologicalComplex.d_comp_d_assoc, zero_comp, comp_zero]

/-- `τ = q : (E, p_E) ⟶ (E♭, q)`, an honest chain map. -/
@[simps]
def flatTo : T.E ⟶ T.flatE ε where
  f r := T.qF ε r
  comm' i j hij := by
    by_cases h : i = 0
    · subst h
      obtain rfl : j = -1 := by simp at hij; omega
      simp [qF_neg_one]
    · simp only [flatE_d]
      rw [T.qF_ne ε h, ← assoc, T.pE_f_idem, T.pE.comm_assoc, p_qF hp0]

/-- The idempotent `q` of `E♭`. -/
@[simps]
def flatP : T.flatE ε ⟶ T.flatE ε where
  f r := T.qF ε r
  comm' i j hij := by
    by_cases h : i = 0
    · subst h
      obtain rfl : j = -1 := by simp at hij; omega
      simp [qF_neg_one]
    · simp only [flatE_d]
      rw [T.qF_ne ε h, ← assoc, T.pE_f_idem, assoc, assoc, qF_idem hp0 hε]

lemma flatP_idem : T.flatP ε hp0 hε ≫ T.flatP ε hp0 hε = T.flatP ε hp0 hε := by
  ext r; exact qF_idem hp0 hε r

lemma flatTo_flatP : T.flatTo ε hp0 ≫ T.flatP ε hp0 hε = T.flatTo ε hp0 := by
  ext r; exact qF_idem hp0 hε r

lemma flatP_support (hN : 0 ≤ N + 1) : SupportedIn (T.flatP ε hp0 hε) 0 (N + 1 + 1) :=
  fun r hr ↦ by rw [flatP_f, T.qF_ne ε (by omega), T.support r hr]

lemma flat_comm : W.j ≫ T.i₀ ≫ T.flatTo ε hp0 = (PairData.zero P).j ≫ 0 := by
  rw [← assoc, T.j_comp_i₀, zero_comp, comp_zero]

lemma flat_triadCycle : dualHom A.inv (N + 1) (T.flatTo ε hp0) ≫
    triadCycle W (PairData.zero P) T.i₀ T.i₁ T.comm ≫ T.flatTo ε hp0 =
    triadCycle W (PairData.zero P) (T.i₀ ≫ T.flatTo ε hp0) 0 (T.flat_comm ε hp0) := by
  ext r
  simp [triadCycle_f, T.i₁_eq_zero, A.inv.star_comp]

/-- The structure `τ δφ τ^*` of the compressed triad. -/
def flatδφ : Homotopy (triadCycle W (PairData.zero P) (T.i₀ ≫ T.flatTo ε hp0) 0
    (T.flat_comm ε hp0)) 0 :=
  homotopyCongr ((T.δφ.compRight (T.flatTo ε hp0)).compLeft
    (dualHom A.inv (N + 1) (T.flatTo ε hp0))) (T.flat_triadCycle ε hp0) (by simp)

lemma flatδφ_hom (r r' : ℤ) : (T.flatδφ ε hp0).hom r r' =
    (dualHom A.inv (N + 1) (T.flatTo ε hp0)).f r ≫ T.δφ.hom r r' ≫ (T.flatTo ε hp0).f r' := rfl

/-- **The compressed triad** `T♭ = (E♭; W, ∅; P)`: `i♭ = i τ`, `δφ♭ = τ δφ τ^*`. -/
@[implicit_reducible]
def flat (hN : 0 ≤ N + 1) : TriadOn W (PairData.zero P) where
  E := T.flatE ε
  pE := T.flatP ε hp0 hε
  pE_idem := T.flatP_idem ε hp0 hε
  support := T.flatP_support ε hp0 hε hN
  i₀ := T.i₀ ≫ T.flatTo ε hp0
  i₀_kar := by rw [assoc, T.flatTo_flatP ε hp0 hε, ← assoc, T.pD_comp_i₀]
  i₁ := 0
  i₁_kar := by simp
  comm := T.flat_comm ε hp0
  δφ := T.flatδφ ε hp0
  δφ_kar r r' := by
    have h₁ : (dualHom A.inv (N + 1) (T.flatP ε hp0 hε)).f r ≫
        (dualHom A.inv (N + 1) (T.flatTo ε hp0)).f r = (dualHom A.inv (N + 1) (T.flatTo ε hp0)).f r := by
      rw [← comp_f, ← dualHom_comp, T.flatTo_flatP ε hp0 hε]
    have h₂ : (T.flatTo ε hp0).f r' ≫ (T.flatP ε hp0 hε).f r' = (T.flatTo ε hp0).f r' := by
      rw [← comp_f, T.flatTo_flatP ε hp0 hε]
    simp only [flatδφ_hom, assoc, h₂, reassoc_of% h₁]
  symm := by
    rw [IsSymmHomotopy, transposeHomotopy_hom]
    have e₁ : (T.flatδφ ε hp0).hom = fun r r' ↦ (dualHom A.inv (N + 1) (T.flatTo ε hp0)).f r ≫
          T.δφ.hom r r' ≫ (T.flatTo ε hp0).f r' := rfl
    rw [e₁, transposeHomFamily_conj', transposeHomFamily_eq T.symm]

lemma flat_δφ_hom (hN : 0 ≤ N + 1) (r r' : ℤ) : (T.flat ε hp0 hε hN).δφ.hom r r' =
    A.inv.star (T.qF ε (N + 1 - r)) ≫ T.δφ.hom r r' ≫ T.qF ε r' := rfl

omit hp0 in
@[reassoc]
lemma XIsoOfEq_star_qF {a a' : ℤ} (h : a = a') :
    (T.E.XIsoOfEq h).hom ≫ A.inv.star (T.qF ε a') = A.inv.star (T.qF ε a) ≫ (T.E.XIsoOfEq h).hom := by
  subst h; simp

lemma flat_top (hN : 0 ≤ N + 1) (r : ℤ) : (T.flat ε hp0 hε hN).top r =
    A.inv.star (T.qF ε (N + 1 + 1 - r)) ≫ T.top r ≫ T.qF ε r := by
  rw [top, hTop, flat_δφ_hom, top, hTop]
  change (T.E.XIsoOfEq (by omega : N + 1 + 1 - r = N + 1 - (r - 1))).hom ≫ _ = _
  rw [T.XIsoOfEq_star_qF_assoc ε]
  simp only [assoc]

/-- The comparison `E♭ ⟶ E` modulo `U` (componentwise `[q] = [p_E]`); not a chain map in `A`. -/
@[simps]
def flatFrom (hU : FactorsThrough F.U ε) : F.proj.mapC (T.flatE ε) ⟶ F.proj.mapC T.E where
  f r := F.proj.F.map (T.qF ε r)
  comm' i j _ := by
    have h : T.pE.f i ≫ T.E.d i j ≫ T.pE.f j ≫ T.pE.f j = T.pE.f i ≫ T.E.d i j := by
      rw [T.pE_f_idem, ← T.pE.comm, T.pE_f_idem_assoc]
    simp only [Functor.mapHomologicalComplex_obj_d, flatE_d, Functor.map_comp, map_qF hU]
    simp only [← Functor.map_comp, assoc]
    rw [h]

/-- **Compression preserves Poincaré duality of the top modulo `U`** (`E♭ ≅ E` strictly in
`A/U`, compatibly with `i` and `δφ`). -/
theorem isPoincareTopMod_flat (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r))
    (hU : FactorsThrough F.U ε) (hN : 0 ≤ N + 1) (hT : T.IsPoincareTopMod F) :
    (T.flat ε hp0 hε hN).IsPoincareTopMod F := by
  rw [isPoincareTopMod_iff _ hW hP] at hT ⊢
  have hfg : T.flatFrom ε hU ≫ F.proj.mapH (T.flatTo ε hp0) = F.proj.mapH (T.flatP ε hp0 hε) := by
    ext r
    simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      flatTo_f, flatP_f, ← Functor.map_comp, qF_idem hp0 hε]
  have hgf : F.proj.mapH (T.flatTo ε hp0) ≫ T.flatFrom ε hU = F.proj.mapH T.pE := by
    ext r
    simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      flatTo_f]
    rw [← Functor.map_comp, qF_idem hp0 hε, map_qF hU]
  have hfk : F.proj.mapH (T.flatP ε hp0 hε) ≫ T.flatFrom ε hU ≫ F.proj.mapH T.pE =
      T.flatFrom ε hU := by
    ext r
    simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      flatP_f, ← Functor.map_comp, qF_idem hp0 hε, qF_p hp0]
  have hj : F.proj.mapH (T.i₀ ≫ T.flatTo ε hp0) ≫ T.flatFrom ε hU = F.proj.mapH T.i₀ := by
    ext r
    simp only [comp_f, flatFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      flatTo_f, Functor.map_comp, assoc, map_qF hU]
    rw [← Functor.map_comp, T.pE_f_idem, ← Functor.map_comp, T.i₀_f_comp_pE_f]
  have hH (r r' : ℤ) : (dualHom F.quot.inv (N + 1) (F.proj.mapH (T.flatTo ε hp0))).f r ≫
      (T.quotData F hW hP).δφ.hom r r' ≫ (F.proj.mapH (T.flatTo ε hp0)).f r' =
      ((T.flat ε hp0 hε hN).quotData F hW hP).δφ.hom r r' := by
    simp only [quotData_δφ_hom, flat_δφ_hom, dualHom_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, flatTo_f, Functor.map_comp, F.proj.map_star]
  exact LiftComplex.isKarEquiv_relDuality_of_strict (quotBd F hW hP).p_idem
    (T.quotData F hW hP).pD_idem ((T.flat ε hp0 hε hN).quotData F hW hP).pD_idem
    (T.quotData F hW hP).j_kar ((T.flat ε hp0 hε hN).quotData F hW hP).j_kar _ _
    (quotBd F hW hP).dualHom_p_comp_φ (T.flatFrom ε hU) (F.proj.mapH (T.flatTo ε hp0)) hfg hgf
    hfk hj hH hT

/-- **Connected relative lifts** (the bottom of the new face splits; relative version of
`QuotPoincare.exists_flat`).  If the top of `T` is Poincaré modulo `U` and `p_E = 1` in degree
`0`, then for some idempotent `ε ∈ I_U` of `E_0` the compressed triad `T♭` has a Kar-split bottom
differential of its new face (`hab` of `exists_relBd`): in `A/U`, `ψ Ψ₀ - h d = 1` in degree `0`;
lifting, `u = ψ̃ Ψ₀ - h̃ d - 1 ∈ I_U` factors through the `E`-part `ε` of a splitting of `E_0`,
and compressing `E_0` to `1 - ε` kills it. -/
theorem exists_flat (hT : T.IsPoincareTopMod F) (hp0 : T.pE.f 0 = 𝟙 _) (hN : 0 ≤ N + 1) :
    ∃ (ε : T.E.X 0 ⟶ T.E.X 0) (hε : ε ≫ ε = ε), FactorsThrough F.U ε ∧
      ∃ (a : T.E.X 0 ⟶ T.E.X (N + 1 + 1 - 0)) (b : T.E.X 0 ⟶ W.D.X 0) (c : T.E.X 0 ⟶ T.E.X 1),
        (T.flat ε hp0 hε hN).pE.f 0 ≫ (a ≫ (T.flat ε hp0 hε hN).top 0 +
          b ≫ (T.flat ε hp0 hε hN).i₀.f 0 + c ≫ (T.flat ε hp0 hε hN).E.d 1 0) ≫
            (T.flat ε hp0 hε hN).pE.f 0 = (T.flat ε hp0 hε hN).pE.f 0 := by
  obtain ⟨ψ, -, ⟨H₁⟩, -⟩ := hT
  let ψ' : T.E.X 0 ⟶ (cone T.i₀).X (N + 1 + 1 - 0) := F.liftQuotHom (ψ.f 0)
  let h' : T.E.X 0 ⟶ T.E.X 1 := F.liftQuotHom (H₁.hom 0 1)
  have hc := homotopy_comm H₁ 0 (-1) 1 (by simp) (by simp)
  dsimp only [KaroubiFiltration.projF] at hc
  have key : F.proj.F.map (ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0) = F.proj.F.map (𝟙 _) := by
    rw [Functor.map_sub, Functor.map_comp, Functor.map_comp, KaroubiFiltration.map_liftQuotHom,
      KaroubiFiltration.map_liftQuotHom,
      CategoryTheory.Functor.map_id]
    simp only [comp_f, InvFunctor.mapDual_f, Functor.mapHomologicalComplex_obj_d,
      Functor.mapHomologicalComplex_map_f, d_zero_neg_one hp0, Functor.map_zero, zero_comp,
      zero_add, hp0, CategoryTheory.Functor.map_id] at hc
    rw [sub_eq_iff_eq_add, hc, add_comm]
  have hu : FactorsThrough F.U (ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0 - 𝟙 _) :=
    (F.proj_map_eq_iff _ _).mp key
  obtain ⟨σ, hσ, g, hg⟩ := (F.factorsThrough_iff_target _).mp hu
  have hε : σ.idem ≫ σ.idem = σ.idem := Casc.idem_idem σ
  have hεU : FactorsThrough F.U σ.idem := FactorsThrough.of_mem (F.filt.mem _ σ hσ) σ.πE σ.ιE
  have huε : (ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0 - 𝟙 _) ≫ σ.idem =
      ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0 - 𝟙 _ := by
    rw [hg, assoc, Casc.ιE_idem]
  refine ⟨σ.idem, hε, hεU, ψ' ≫ A.inv.star (inrX T.i₀ (N + 1 + 1 - 0)),
    ψ' ≫ (((0 : ℤ) + 1).negOnePow • (A.inv.star (inlX T.i₀ (N + 1 - 0) (N + 1 + 1 - 0)
      (down_rel_sub (N + 1) 0)) ≫ relTop W.δφ 0)), -h', ?_⟩
  have h1 : A.inv.star (T.qF σ.idem (N + 1 + 1 - 0)) ≫ T.top 0 = T.top 0 := by
    rw [T.qF_ne _ (by omega), star_pE_comp_top]
  have h2 : T.pE.f 1 ≫ T.E.d 1 0 = T.E.d 1 0 := by rw [T.pE.comm, hp0, comp_id]
  have h3 : (ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0) ≫ T.qF σ.idem 0 = T.qF σ.idem 0 := by
    have e : ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0 =
        (ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0 - 𝟙 _) + 𝟙 _ := by abel
    rw [e, add_comp, id_comp, qF_zero, hp0, comp_sub, comp_id, huε, sub_self, zero_add]
  rw [flat_top]
  change T.qF σ.idem 0 ≫ ((ψ' ≫ A.inv.star (inrX T.i₀ (N + 1 + 1 - 0))) ≫
    (A.inv.star (T.qF σ.idem (N + 1 + 1 - 0)) ≫ T.top 0 ≫ T.qF σ.idem 0) +
    (ψ' ≫ (((0 : ℤ) + 1).negOnePow • (A.inv.star (inlX T.i₀ (N + 1 - 0) (N + 1 + 1 - 0)
      (down_rel_sub (N + 1) 0)) ≫ relTop W.δφ 0))) ≫ (T.i₀.f 0 ≫ T.qF σ.idem 0) +
    (-h') ≫ (T.pE.f 1 ≫ T.E.d 1 0 ≫ T.qF σ.idem 0)) ≫ T.qF σ.idem 0 = T.qF σ.idem 0
  have e : (ψ' ≫ A.inv.star (inrX T.i₀ (N + 1 + 1 - 0))) ≫
      (A.inv.star (T.qF σ.idem (N + 1 + 1 - 0)) ≫ T.top 0 ≫ T.qF σ.idem 0) +
      (ψ' ≫ (((0 : ℤ) + 1).negOnePow • (A.inv.star (inlX T.i₀ (N + 1 - 0) (N + 1 + 1 - 0)
        (down_rel_sub (N + 1) 0)) ≫ relTop W.δφ 0))) ≫ (T.i₀.f 0 ≫ T.qF σ.idem 0) +
      (-h') ≫ (T.pE.f 1 ≫ T.E.d 1 0 ≫ T.qF σ.idem 0) =
      (ψ' ≫ T.Ψ₀.f 0 - h' ≫ T.E.d 1 0) ≫ T.qF σ.idem 0 := by
    rw [Ψ₀_f, reassoc_of% h1, reassoc_of% h2]
    simp only [comp_add, add_comp, sub_comp, assoc, Linear.comp_units_smul,
      Linear.units_smul_comp, neg_comp]
    abel
  rw [e, h3, qF_idem hp0 hε, qF_idem hp0 hε]

end TriadOn

/-! ### Relative lifts on a frozen boundary with a non-closed structure -/

namespace KaroubiFiltration

open LiftComplex

variable {A : InvCat} (F : KaroubiFiltration A)

variable (N : ℤ) in
/-- Relative lifting data from `A/U` on a frozen honest boundary `B` whose structure is only a
family `ψ` (the top `relTop δφ_W` of a face, a chain map modulo `U` only): as `RelLift.ofQuot`,
with `j̃ = p_B [j]~` (so that `p_B j'' = j''` on the nose) and `H̃` the symmetrized lift of `δφ`. -/
@[simps, implicit_reducible]
def RelLift.ofQuotFam (B : ChainComplex A ℤ) (pB : B ⟶ B) (ψ : ∀ r, B.X (N - r) ⟶ B.X r)
    (φ : dualComplex F.quot.inv N (F.proj.mapC B) ⟶ F.proj.mapC B)
    (hφ : ∀ r, φ.f r = F.proj.F.map (ψ r))
    (D : ChainComplex F.quot ℤ) (top : ℤ) (hD : ∀ i k, top < i → D.d i k = 0)
    (j : F.proj.mapC B ⟶ D) (hj : F.proj.mapH pB ≫ j = j)
    (δφ : Homotopy (dualHom F.quot.inv N j ≫ φ ≫ j) 0)
    (hδφ : IsSymmHomotopy F.quot.inv N δφ) : F.RelLift N where
  X r := (D.X r).as
  d i k := F.liftQuotHom (D.d i k)
  shape i k h := F.liftQuotHom_zero (D.shape i k h)
  d_comp_d i k l := by
    simpa using (F.proj_map_eq_iff (F.liftQuotHom (D.d i k) ≫ F.liftQuotHom (D.d k l)) 0).mp
      (by rw [Functor.map_comp, map_liftQuotHom, map_liftQuotHom, D.d_comp_d, Functor.map_zero])
  top := top
  d_eq_zero i k h := F.liftQuotHom_zero (hD i k h)
  B := B
  ψ := ψ
  j r := pB.f r ≫ F.liftQuotHom (j.f r)
  j_comm i k := (F.proj_map_eq_iff _ _).mp (by
    have h := (F.proj.mapH pB ≫ j).comm i k
    simp only [comp_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      Functor.mapHomologicalComplex_obj_d, assoc] at h
    simp only [Functor.map_comp, map_liftQuotHom, assoc]
    rw [h, ← assoc, ← Functor.map_comp, ← pB.comm, Functor.map_comp, assoc])
  H := F.liftFamily D δφ.hom
  H_shape := liftFamily_shape δφ.hom δφ.zero
  H_comm r := (F.proj_map_eq_iff _ _).mp (by
    have hs : transposeHomFamily F.quot.inv N δφ.hom = δφ.hom := by
      rw [← transposeHomotopy_hom]; exact hδφ
    have hj' (k : ℤ) : F.proj.F.map (pB.f k) ≫ j.f k = j.f k := congrArg (fun f ↦ f.f k) hj
    have hjs (k : ℤ) : F.proj.F.map (A.inv.star (pB.f k ≫ F.liftQuotHom (j.f k))) =
        F.quot.inv.star (j.f k) := by
      rw [F.proj.map_star, Functor.map_comp, map_liftQuotHom, hj']
    have hjm (k : ℤ) : F.proj.F.map (pB.f k ≫ F.liftQuotHom (j.f k)) = j.f k := by
      rw [Functor.map_comp, map_liftQuotHom, hj']
    have := δφ.comm r
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)] at this
    rw [Functor.map_comp, Functor.map_comp, hjs, hjm, ← hφ]
    simp only [Functor.map_comp, Functor.map_add, Casc.map_units_smul, F.proj.map_star,
      map_liftQuotHom, map_liftFamily δφ.hom hs]
    simpa using this)

variable {F}

/-- The represented interior of `ofQuotFam` is `D` (identity components). -/
def RelLift.ofQuotFamIso {N : ℤ} (B : ChainComplex A ℤ) (pB : B ⟶ B)
    (ψ : ∀ r, B.X (N - r) ⟶ B.X r) (φ : dualComplex F.quot.inv N (F.proj.mapC B) ⟶ F.proj.mapC B)
    (hφ : ∀ r, φ.f r = F.proj.F.map (ψ r))
    (D : ChainComplex F.quot ℤ) (top : ℤ) (hD : ∀ i k, top < i → D.d i k = 0)
    (j : F.proj.mapC B ⟶ D) (hj : F.proj.mapH pB ≫ j = j)
    (δφ : Homotopy (dualHom F.quot.inv N j ≫ φ ≫ j) 0) (hδφ : IsSymmHomotopy F.quot.inv N δφ) :
    (RelLift.ofQuotFam F N B pB ψ φ hφ D top hD j hj δφ hδφ).toSymLift.quotComplex ≅ D :=
  Hom.isoOfComponents (fun _ ↦ Iso.refl _) (fun i k _ ↦ by
    simp only [Iso.refl_hom, id_comp, comp_id, RelLift.toSymLift,
      RelLift.ofQuotFam_d, map_liftQuotHom])

/-- **Relative honest lift on a frozen boundary with a non-closed structure** (plan (L2), the
input of the relative boundary construction).  Given an honest boundary `B` with a family
`ψ_r : B_{N-r} ⟶ B_r` whose image `φ = [ψ]` is a chain map of `A/U`, and over `A/U` a complex
`D` bounded above, a chain map `j : B ⟶ D` with `[p_B] j = j` and a symmetric relative structure
`δφ : j^* φ j ≃ 0`, there are an honest complex `D''`, an honest chain map `j'' : B ⟶ D''` with
`p_B j'' = j''` and **`g j'' = 0` for a prescribed `g : C ⟶ B` from a complex of `U`**, and an
honest strictly symmetric family `H` with `j''^* ψ j'' = δH + Hd` on the nose, with an isomorphism
`e : D'' ≅ D` in `A/U` carrying `j''` to `j` and `H` to `δφ`. -/
theorem exists_relLiftFam {N : ℤ} (B : ChainComplex A ℤ) (pB : B ⟶ B) (hpB : pB ≫ pB = pB)
    (ψ : ∀ r, B.X (N - r) ⟶ B.X r) (φ : dualComplex F.quot.inv N (F.proj.mapC B) ⟶ F.proj.mapC B)
    (hφ : ∀ r, φ.f r = F.proj.F.map (ψ r))
    (D : ChainComplex F.quot ℤ) (top : ℤ) (hD : ∀ i k, top < i → D.d i k = 0)
    (j : F.proj.mapC B ⟶ D) (hj : F.proj.mapH pB ≫ j = j)
    (δφ : Homotopy (dualHom F.quot.inv N j ≫ φ ≫ j) 0) (hδφ : IsSymmHomotopy F.quot.inv N δφ)
    {C : ChainComplex A ℤ} (g : C ⟶ B) (hC : ∀ r, F.U (C.X r)) :
    ∃ (D'' : ChainComplex A ℤ) (j'' : B ⟶ D'')
      (H : ∀ r r', (dualComplex A.inv N D'').X r ⟶ D''.X r') (e : F.proj.mapC D'' ≅ D),
      pB ≫ j'' = j'' ∧ g ≫ j'' = 0 ∧
      (∀ r r', ¬ (ComplexShape.down ℤ).Rel r' r → H r r' = 0) ∧
      (∀ r, A.inv.star (j''.f (N - r)) ≫ ψ r ≫ j''.f r =
        (dualComplex A.inv N D'').d r (r - 1) ≫ H (r - 1) r + H r (r + 1) ≫ D''.d (r + 1) r) ∧
      transposeHomFamily A.inv N (C := D'') (D := D'') H = H ∧
      F.proj.mapH j'' ≫ e.hom = j ∧
      (∀ r r', (dualHom F.quot.inv N e.hom).f r ≫ F.proj.F.map (H r r') ≫ e.hom.f r' =
        δφ.hom r r') ∧
      (∀ i k, D.d i k = 0 → D''.d i k = 0) ∧ (∀ r, j.f r = 0 → j''.f r = 0) ∧
      (∀ r r', δφ.hom r r' = 0 → δφ.hom (N - r') (N - r) = 0 → H r r' = 0) := by
  have hs : transposeHomFamily F.quot.inv N δφ.hom = δφ.hom := by
    rw [← transposeHomotopy_hom]; exact hδφ
  obtain ⟨c, hc⟩ := (RelLift.ofQuotFam F N B pB ψ φ hφ D top hD j hj δφ hδφ).exists_cascade_comp_jHom
    g hC
  refine ⟨c.complex, c.jHom, c.relH,
    c.toSymCascade.quotIso ≪≫ RelLift.ofQuotFamIso B pB ψ φ hφ D top hD j hj δφ hδφ, ?_, hc,
    fun r r' h ↦ ?_, c.relH_comm, c.relH_symm (liftFamily_symm δφ.hom δφ.zero).symm, ?_, ?_,
    fun i k h ↦ c.toSymCascade.complex_d_eq_zero (F.liftQuotHom_zero h),
    fun r h ↦ by simp [F.liftQuotHom_zero h], fun r r' h₁ h₂ ↦ ?_⟩
  · ext r
    simp only [comp_f, RelLift.Cascade.jHom_f, RelLift.ofQuotFam_j]
    rw [← assoc, ← assoc, f_idem pB hpB]
  · simp [RelLift.Cascade.relH, liftFamily_shape δφ.hom δφ.zero r r' h]
  · ext r
    simp only [Iso.trans_hom, comp_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f]
    erw [c.quot_jHom_assoc r]
    simp only [RelLift.ofQuotFam_j, RelLift.ofQuotFamIso, Hom.isoOfComponents_hom_f,
      Iso.refl_hom]
    erw [comp_id]
    rw [Functor.map_comp, map_liftQuotHom]
    exact congrArg (fun f ↦ f.f r) hj
  · intro r r'
    have := c.quot_relH r r'
    simp only [Iso.trans_hom, dualHom_comp, comp_f, assoc, RelLift.ofQuotFamIso,
      Hom.isoOfComponents_hom_f, Iso.refl_hom, dualHom_f] at this ⊢
    erw [F.quot.inv.star_id, id_comp, comp_id, this]
    exact map_liftFamily δφ.hom hs r r'
  · simp [RelLift.Cascade.relH, liftFamily_eq_zero δφ.hom h₁ h₂]

end KaroubiFiltration

/-! ### The relative lift of a null-cobordism of `W/U` -/


namespace TriadOn

open LiftComplex

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {P : SymPoincare A.inv N}
  {W : PairData P}

/-- **Relative lift of a null-cobordism of `W/U`** (plan (L2)): if `P` lies in `U`, `W` is a
Poincaré pair on `P`, and the closed complex `W/U` of `A/U` bounds a Poincaré pair `Y` of `A/U`
whose idempotent is concentrated in `[lo, N + 2]` and `1` there, then there is an honest triad
`T = (E; W, ∅; P)` with top Poincaré modulo `U` and `p_E` the degree truncation to `[lo, N + 2]`:
lift `Y` relative to the frozen face `W` (`exists_relLiftFam`, with the cascade killing
`j_W j''`), truncate by degrees, and transport the duality of `Y` along the strict isomorphism
`E ≅ Y_D` of `A/U`. -/
theorem exists_of_quotPair (hW : W.IsPoincare) (hP : ∀ r, F.U (P.C.X r))
    (Y : PairOn (quotBd F hW hP)) (lo : ℤ) (hlo : 0 ≤ lo) (hsY : SupportedIn Y.pD lo (N + 1 + 1))
    (hpY : ∀ r, lo ≤ r → r ≤ N + 1 + 1 → Y.pD.f r = 𝟙 _) :
    ∃ T : TriadOn W (PairData.zero P), T.IsPoincareTopMod F ∧ SupportedIn T.pE lo (N + 1 + 1) ∧
      ∀ r, lo ≤ r → r ≤ N + 1 + 1 → T.pE.f r = 𝟙 _ := by
  obtain ⟨D, pD, pD_idem, support, j, j_kar, δφ, δφ_kar, symm, poincare⟩ := Y
  dsimp only at hpY hsY ⊢
  have hp0 : ∀ r, ¬ (lo ≤ r ∧ r ≤ N + 1 + 1) → pD.f r = 0 := fun r h ↦ hsY r (by omega)
  have hjp : j ≫ pD = j := kar_right pD_idem j_kar
  have hpj : (quotBd F hW hP).p ≫ j = j := kar_left (quotBd F hW hP).p_idem j_kar
  let δφ' : Homotopy (dualHom F.quot.inv (N + 1) (j ≫ karTruncTo pD pD_idem) ≫
      (quotBd F hW hP).φ ≫ (j ≫ karTruncTo pD pD_idem)) 0 :=
    homotopyCongr ((δφ.compRight (karTruncTo pD pD_idem)).compLeft
      (dualHom F.quot.inv (N + 1) (karTruncTo pD pD_idem)))
      (by rw [dualHom_comp]; simp only [assoc]) (by simp)
  have hδ : ∀ r r', δφ'.hom r r' = δφ.hom r r' := fun r r' ↦ δφ_kar r r'
  have hδ' : ∀ a b, (¬ (lo ≤ N + 1 - a ∧ N + 1 - a ≤ N + 1 + 1) ∨ ¬ (lo ≤ b ∧ b ≤ N + 1 + 1)) →
      δφ'.hom a b = 0 := fun a b h ↦ by
    change (dualHom F.quot.inv (N + 1) pD).f a ≫ δφ.hom a b ≫ pD.f b = 0
    rcases h with h | h
    · rw [dualHom_f, hp0 _ h, StrictInvolution.star_zero, zero_comp]
    · rw [hp0 _ h, comp_zero, comp_zero]
  have hsymm' : IsSymmHomotopy F.quot.inv (N + 1) δφ' := by
    rw [IsSymmHomotopy, transposeHomotopy_hom] at symm ⊢
    rw [show δφ'.hom = δφ.hom from funext₂ hδ]
    exact symm
  have hj' : F.proj.mapH W.pD ≫ j ≫ karTruncTo pD pD_idem = j ≫ karTruncTo pD pD_idem := by
    rw [← assoc]; exact congrArg (· ≫ _) hpj
  obtain ⟨D'', j'', H, e, hpj'', hgj, hHs, hHc, hHsymm, hje, hHe, hdd, hj0, hH0⟩ :=
    F.exists_relLiftFam W.D W.pD W.pD_idem (fun r ↦ relTop W.δφ r) (quotBd F hW hP).φ
      (quotBd_φ_f hW hP) (karTrunc pD pD_idem) (N + 1 + 1)
      (fun i k h ↦ by rw [karTrunc_d, hp0 i (by omega), zero_comp])
      (j ≫ karTruncTo pD pD_idem) hj' δφ' hsymm' W.j hP
  have hd'' : ∀ i k, ¬ (lo ≤ i ∧ i ≤ N + 1 + 1 ∧ lo ≤ k ∧ k ≤ N + 1 + 1) → D''.d i k = 0 :=
    fun i k h ↦ hdd i k (by
      rw [karTrunc_d]
      by_cases hi : lo ≤ i ∧ i ≤ N + 1 + 1
      · rw [pD.comm, hp0 k (by omega), comp_zero]
      · rw [hp0 i hi, zero_comp])
  set τ := degTrunc D'' lo (N + 1 + 1) hd''
  have hjr : ∀ r, ¬ (lo ≤ r ∧ r ≤ N + 1) → j''.f r = 0 := fun r h ↦ by
    by_cases h₀ : 0 ≤ r ∧ r ≤ N + 1
    · refine hj0 r ?_
      rw [comp_f, ← hjp, comp_f, hp0 r (by omega), comp_zero, zero_comp]
    · rw [← hpj'', comp_f, W.support r (by omega), zero_comp]
  have hi_kar : W.pD ≫ j'' ≫ τ = j'' := by
    ext r
    simp only [comp_f]
    by_cases h : lo ≤ r ∧ r ≤ N + 1
    · rw [degTrunc_f_of_mem hd'' ⟨h.1, by omega⟩, comp_id, ← comp_f, hpj'']
    · rw [hjr r h, zero_comp, comp_zero]
  have hHr : ∀ r r', (¬ (lo ≤ N + 1 - r ∧ N + 1 - r ≤ N + 1 + 1) ∨ ¬ (lo ≤ r' ∧ r' ≤ N + 1 + 1)) →
      H r r' = 0 := fun r r' h ↦ hH0 r r' (hδ' r r' h) (hδ' _ _ (by omega))
  have H_kar : ∀ r r', (dualHom A.inv (N + 1) τ).f r ≫ H r r' ≫ τ.f r' = H r r' := fun r r' ↦ by
    by_cases h : (lo ≤ N + 1 - r ∧ N + 1 - r ≤ N + 1 + 1) ∧ (lo ≤ r' ∧ r' ≤ N + 1 + 1)
    · rw [dualHom_f, degTrunc_f_of_mem hd'' h.1, degTrunc_f_of_mem hd'' h.2]
      erw [A.inv.star_id]
      rw [id_comp, comp_id]
    · rw [hHr r r' (by tauto)]; simp
  let T : TriadOn W (PairData.zero P) := ofRel (X₀ := W) j'' τ (degTrunc_idem hd'')
    (fun r hr ↦ supportedIn_degTrunc hd'' r (by omega)) hi_kar hgj H hHs hHc H_kar hHsymm
  refine ⟨T, ?_, supportedIn_degTrunc hd'', fun r h₁ h₂ ↦ degTrunc_f_of_mem hd'' ⟨h₁, h₂⟩⟩
  rw [isPoincareTopMod_iff T hW hP]
  have hτ : ∀ r, F.proj.F.map (τ.f r) = if lo ≤ r ∧ r ≤ N + 1 + 1 then 𝟙 _ else 0 := fun r ↦ by
    by_cases h : lo ≤ r ∧ r ≤ N + 1 + 1
    · rw [degTrunc_f_of_mem hd'' h, ite_eq_left h, CategoryTheory.Functor.map_id]
    · rw [degTrunc_f_of_not_mem hd'' h, ite_eq_right h, Functor.map_zero]
  have hfg : (e.hom ≫ karTruncFrom pD pD_idem) ≫ karTruncTo pD pD_idem ≫ e.inv =
      F.proj.mapH τ := by
    ext r
    simp only [comp_f, karTruncFrom_f, karTruncTo_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, hτ]
    split_ifs with h
    · rw [hpY r h.1 h.2]; erw [comp_id, id_comp]; exact KaroubiFiltration.iso_hom_inv_f e r
    · rw [hp0 r h]; simp
  have hgf : (karTruncTo pD pD_idem ≫ e.inv) ≫ e.hom ≫ karTruncFrom pD pD_idem = pD := by
    ext r; simp
  have hfk : F.proj.mapH τ ≫ (e.hom ≫ karTruncFrom pD pD_idem) ≫ pD =
      e.hom ≫ karTruncFrom pD pD_idem := by
    ext r
    simp only [comp_f, karTruncFrom_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, hτ,
      assoc, f_idem pD pD_idem]
    split_ifs with h
    · erw [id_comp]
    · rw [hp0 r h]; simp
  have hj : F.proj.mapH j'' ≫ e.hom ≫ karTruncFrom pD pD_idem = j := by
    rw [← assoc, hje, assoc, karTruncTo_comp_from, hjp]
  exact isKarEquiv_relDuality_of_strict (quotBd F hW hP).p_idem pD_idem
    (T.quotData F hW hP).pD_idem j_kar (T.quotData F hW hP).j_kar δφ (T.quotData F hW hP).δφ
    (quotBd F hW hP).dualHom_p_comp_φ _ _ hfg hgf hfk hj (fun r r' ↦ by
      have h₁ : (dualHom F.quot.inv (N + 1) e.inv).f r ≫ (dualHom F.quot.inv (N + 1) e.hom).f r =
          𝟙 _ := by
        rw [← comp_f, ← dualHom_comp, e.hom_inv_id, dualHom_id, id_f]
      have hk : ∀ {Z} (x : D.X r' ⟶ Z), (dualHom F.quot.inv (N + 1) (karTruncTo pD pD_idem)).f r ≫
          δφ.hom r r' ≫ (karTruncTo pD pD_idem).f r' ≫ x = δφ.hom r r' ≫ x :=
        fun x ↦ (reassoc_of% (δφ_kar r r')) x
      have hT : T.δφ.hom r r' = H r r' := rfl
      rw [quotData_δφ_hom, hT, dualHom_comp, comp_f, comp_f]
      simp only [assoc]
      rw [hk, ← hδ, ← hHe r r']
      simp only [assoc]
      rw [reassoc_of% h₁, KaroubiFiltration.iso_hom_inv_f]
      erw [comp_id]) poincare

/-- **The boundary is null-cobordant over `Kar(U)`** for a triad whose top is Poincaré modulo
`U` and free in degree `0`: compress (`exists_flat`), then `nullCobordant_lift_of_relBd'`. -/
theorem nullCobordant_lift_of_isPoincareTopMod (T : TriadOn W (PairData.zero P))
    (hP : ∀ r, F.U (P.C.X r)) (hW : W.IsPoincare) (hT : T.IsPoincareTopMod F)
    (hp0 : T.pE.f 0 = 𝟙 _) (hN : 0 ≤ N + 1) : NullCobordant (P.lift (U := F.U) hP) := by
  obtain ⟨ε, hε, hU, a, b, c, hab⟩ := T.exists_flat hT hp0 hN
  exact (T.flat ε hp0 hε hN).nullCobordant_lift_of_relBd' F hP hW
    (T.isPoincareTopMod_flat ε hp0 hε hW hP hU hN hT) a b c hab

/-- **(L2) for lifting pairs, relative boundary construction (consumer form).**  Let `P` be a
Poincaré complex of `A` with all chain objects in `U`, `W` a Poincaré pair on `P`, and suppose the
closed `(N+1)`-dimensional complex `W/U` of `A/U` bounds a Poincaré pair `Y` of `A/U` whose
idempotent is `1` on `[0, N + 2]`.  Then `P` is null-cobordant over `Kar(U)`. -/
theorem nullCobordant_lift_of_quotPair (hP : ∀ r, F.U (P.C.X r)) (hW : W.IsPoincare)
    (Y : PairOn (quotBd F hW hP)) (hpY : ∀ r, 0 ≤ r → r ≤ N + 1 + 1 → Y.pD.f r = 𝟙 _)
    (hN : 0 ≤ N + 1) : NullCobordant (P.lift (U := F.U) hP) := by
  obtain ⟨T, hT, -, hp0⟩ := exists_of_quotPair hW hP Y 0 le_rfl Y.support hpY
  exact T.nullCobordant_lift_of_isPoincareTopMod hP hW hT (hp0 0 le_rfl (by omega)) hN

/-- **(L2), the cobordism form** (connected case, for `LiftingClosedSub`): if moreover `Y` is
concentrated in `[1, N + 2]`, then `W` is cobordant rel `P` (the trace `T.trace`, a Poincaré triad)
to a Poincaré pair `Z` on `P` whose top is contractible modulo `U`. -/
theorem exists_relCobordant_of_quotPair (hP : ∀ r, F.U (P.C.X r)) (hW : W.IsPoincare)
    (Y : PairOn (quotBd F hW hP)) (hsY : SupportedIn Y.pD 1 (N + 1 + 1))
    (hpY : ∀ r, 1 ≤ r → r ≤ N + 1 + 1 → Y.pD.f r = 𝟙 _) :
    ∃ Z : PairOn P, (W.toPairOn hW).RelCobordant Z ∧ F.ContractibleMod Z.pD := by
  obtain ⟨T, hT, hs, -⟩ := exists_of_quotPair hW hP Y 1 zero_le_one hsY hpY
  exact ⟨T.relBd hW hs, T.relCobordant_relBd hs hW, T.contractibleMod_pZ hT⟩

end TriadOn

end

end HSFormal.LTheory

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.CutInjQuot
section _Consolidated_003

@[expose] public section

/-!
# The germ at `-∞` modulo bounded objects (lower L-theory model, module 22, injectivity of
`tensorLine`, part 1)

**The lower germ functor.**  For `X : C_ℤ(A)` let `X⁻ = X|_{(-∞, 0)}` be the `E`-part of the cut
of `X` at `0` (`CZ.low X = cut X (· < 0)`).  In the quotient `C_ℤ(A)/C_ℤ^{bdd}(A)` by bounded
objects (`bddFiltration`), `X ↦ X⁻`, `f ↦ [ι_E f π_E]` is a strict duality-preserving additive
functor `CZ.lowGerm A : A.cz ⟶ (bddFiltration A).quot`: a map of propagation `b` from `X⁻` to
`Y|_{[0, ∞)}` is supported in the rows `[0, b]` and so factors through a bounded object
(`factorsThrough_low_cross`), which gives `map_comp`; `ι_E^* = π_E` gives `map_star`.  It kills
bounded objects and objects of the positive half-line (`isZero_lowGerm_obj_of_bdd`,
`isZero_lowGerm_obj_of_posHalf`), and on the negative half-line it is the projection up to the
natural unitary isomorphism `[ι_E] : X⁻ ≅ X` (`pr_πE_ιE`, `lowGerm_map_pr_ιE`).

**The `D_X`-block of a union** (any additive `ℚ`-linear `V`).  For pairs `X` on `B` and `Y` on
`-B`, the degreewise projection `unionπX : X ∪ Y = Cone(u) ⟶ D_X` (`sndX` followed by the first
projection) satisfies `π_X^* φ_∪ π_X = δφ_X` on the nose (`block_union_φ`): in the union
structure `½(Hns + T Hns)`, `Hns = ι_W δφ_X ι_W^* + G + ι_Y δφ_Y ι_Y^*`, the cross term `G`
contains the cone homotopy `K'` (whose components land in the `B`-summand, `K'_hom_unionπX`) on
one side, `ι_Y π_X = 0`, and `T` commutes with taking blocks (`blockFam_transpose`).

**Germs of unions.**
* `unionGermIso`: if `B` is bounded and `D_Y` lies in the positive half-line, the germ of the
  union `(X ∪ Y)⁻` is homotopy isometric (with strict identities) to the closed germ
  `X.toClosed lowGerm`; the defects of `[π_X]` factor through `B` and `D_Y`.
* `negGermIso`: if `D_X` lies in the negative half-line, `X.toClosed lowGerm` is homotopy
  isometric to `X.toQuot` (`X` modulo bounded objects), by `[ι_E]`, `[π_E]`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber

noncomputable section

attribute [local implicit_reducible] PairOn.toPair SymPair.neg SymPair.toPairOn PairOn.union PairOn.glue
  SymPair.closedOfIsZero SymPair.map CZ.cut CZ.diagSplitting

universe v u

section Block

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]
  [HasFiniteBiproducts V] {J : StrictInvolution V} {N : ℤ}
  {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

/-- The projection of the union onto the `D_X` summand (degreewise). -/
def unionπX (r : ℤ) : (Glue.U (σU B) X Y).X r ⟶ X.D.X r :=
  sndX (Glue.u (σU B) X Y) r ≫ (sumFst (Glue.bS X Y)).f r

@[reassoc]
lemma ιW_f_unionπX (r : ℤ) : (Glue.ιW (σU B) X Y).f r ≫ unionπX X Y r = 𝟙 _ := by
  simp [unionπX, Glue.ιW]

lemma ιY_f_unionπX (r : ℤ) : (Glue.ιY (σU B) X Y).f r ≫ unionπX X Y r = 0 := by
  simp [unionπX, Glue.ιY]

@[reassoc (attr := simp)]
lemma K'_hom_unionπX (i k : ℤ) : (Glue.K' (σU B) X Y).hom i k ≫ unionπX X Y k = 0 := by
  by_cases h : (ComplexShape.down ℤ).Rel k i
  · rw [Glue.K'_hom, inrCompHomotopy_hom _ _ _ _ h]
    simp [unionπX]
  · rw [Glue.K'_hom, (inrCompHomotopy _ _).zero _ _ h, zero_comp]

@[reassoc (attr := simp)]
lemma star_unionπX_star_K'_hom (i k : ℤ) :
    J.star (unionπX X Y k) ≫ J.star ((Glue.K' (σU B) X Y).hom i k) = 0 := by
  rw [← J.star_comp, K'_hom_unionπX, J.star_zero]

/-- The cross term `G` of the union structure has zero `D_X`-block. -/
lemma block_G (i k : ℤ) :
    J.star (unionπX X Y (N - i)) ≫ (Glue.G (σU B) X Y).hom i k ≫ unionπX X Y k = 0 := by
  simp [Glue.G, conjHomotopy]

lemma block_HW (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.HW (σU B) X Y).hom i k ≫
    unionπX X Y k = X.δφ.hom i k := by
  simp only [Glue.HW, Homotopy.compLeft_hom, Homotopy.compRight_hom, dualHom_f, assoc,
    ιW_f_unionπX, comp_id]
  rw [← assoc, ← J.star_comp, ιW_f_unionπX]
  erw [J.star_id, id_comp]

lemma block_HY (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.HY (σU B) X Y).hom i k ≫
    unionπX X Y k = 0 := by
  simp [Glue.HY, ιY_f_unionπX]

/-- The `D_X`-block of the non-symmetrized union structure is `δφ_X`. -/
lemma block_Hns (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.Hns (σU B) X Y).hom i k ≫
    unionπX X Y k = X.δφ.hom i k := by
  rw [Glue.Hns_hom]
  simp only [add_comp, comp_add, block_HW, block_HY, block_G, add_zero]

end Block

section BlockFam

variable {V : Type u} [Category.{v} V] [Preadditive V] {J : StrictInvolution V} {N : ℤ}
  {C D : ChainComplex V ℤ}

/-- The `π`-block `π h π^*` of a family `C^{N-*} ⟶ C` along degreewise maps `π : C ⟶ D`. -/
def blockFam (π : ∀ k, C.X k ⟶ D.X k) (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    ∀ i k, (dualComplex J N D).X i ⟶ D.X k :=
  fun i k ↦ J.star (π (N - i)) ≫ h i k ≫ π k

lemma fam_eqToHom (π : ∀ k, C.X k ⟶ D.X k) {a b : ℤ} (h : a = b) :
    π a ≫ eqToHom (congrArg D.X h) = eqToHom (congrArg C.X h) ≫ π b := by
  subst h; simp

lemma blockFam_transpose (π : ∀ k, C.X k ⟶ D.X k) (h : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    blockFam π (transposeHomFamily J N h) = transposeHomFamily J N (blockFam π h) := by
  funext i k
  simp only [blockFam, transposeHomFamily, bidual_hom_f, Linear.comp_units_smul,
    Linear.units_smul_comp, J.star_comp, J.star_star, assoc]
  rw [fam_eqToHom π (sub_sub_cancel N k)]

lemma blockFam_smul_add [Linear ℚ V] (π : ∀ k, C.X k ⟶ D.X k) (q : ℚ)
    (h h' : ∀ i k, (dualComplex J N C).X i ⟶ C.X k) :
    blockFam π (q • (h + h')) = q • (blockFam π h + blockFam π h') := by
  funext i k
  simp [blockFam, comp_add, add_comp, Linear.comp_smul, Linear.smul_comp, smul_add]

lemma star_fam_XIsoOfEq (π : ∀ k, C.X k ⟶ D.X k) {a b : ℤ} (h : a = b) :
    J.star (π a) ≫ (C.XIsoOfEq h).hom = (D.XIsoOfEq h).hom ≫ J.star (π b) := by
  subst h; simp

end BlockFam

section Block2

variable {V : Type u} [Category.{v} V] [Preadditive V] [HasBinaryBiproducts V]
  [HasFiniteBiproducts V] {J : StrictInvolution V} {N : ℤ}
  {B : SymPoincare J N} (X : PairOn B) (Y : PairOn B.neg)

section Linear

variable [Linear ℚ V]

lemma blockFam_δφZ : blockFam (J := J) (N := N) (C := Glue.U (σU B) X Y) (unionπX X Y)
    (Glue.δφZ (σU B) X Y).hom = X.δφ.hom := by
  have e₁ : blockFam (J := J) (N := N) (C := Glue.U (σU B) X Y) (unionπX X Y)
      (Glue.Hns (σU B) X Y).hom = X.δφ.hom := by
    funext i k; exact block_Hns X Y i k
  have e₂ : transposeHomFamily J N X.δφ.hom = X.δφ.hom := by
    have h := X.symm
    rwa [IsSymmHomotopy, transposeHomotopy_hom] at h
  rw [Glue.δφZ, symmHomotopy_hom, blockFam_smul_add, blockFam_transpose, e₁, e₂, ← two_smul ℚ,
    smul_smul]
  norm_num

lemma block_δφZ (i k : ℤ) : J.star (unionπX X Y (N - i)) ≫ (Glue.δφZ (σU B) X Y).hom i k ≫
    unionπX X Y k = X.δφ.hom i k :=
  congrFun (congrFun (blockFam_δφZ X Y) i) k

/-- **The `D_X`-block of the union structure is the top of `X`**. -/
lemma block_union_φ (r : ℤ) : J.star (unionπX X Y (N + 1 - r)) ≫ (X.union Y).φ.f r ≫
    unionπX X Y r = relTop X.δφ r := by
  rw [union_φ_f, relTop, relTop, assoc, ← assoc (J.star _),
    star_fam_XIsoOfEq (C := Glue.U (σU B) X Y) (unionπX X Y), assoc, block_δφZ]

end Linear

@[reassoc]
lemma ιW_f_pU_f (r : ℤ) : (Glue.ιW (σU B) X Y).f r ≫ (Glue.pU (σU B) X Y).f r =
    X.pD.f r ≫ (Glue.ιW (σU B) X Y).f r := by
  rw [← comp_f, Glue.ιW_pU, comp_f]

@[reassoc]
lemma pU_f_unionπX (r : ℤ) :
    (Glue.pU (σU B) X Y).f r ≫ unionπX X Y r = unionπX X Y r ≫ X.pD.f r := by
  simp [unionπX, Glue.pS]

/-- The union idempotent splits into its `B`-, `D_X`- and `D_Y`-parts. -/
lemma pU_f_decomp (r : ℤ) : (Glue.pU (σU B) X Y).f r =
    (fstX (Glue.u (σU B) X Y) r (r - 1) (by simp) ≫
        (B.p.f (r - 1) ≫ inlX (Glue.u (σU B) X Y) (r - 1) r (by simp)) :
          (Glue.U (σU B) X Y).X r ⟶ (Glue.U (σU B) X Y).X r) +
      unionπX X Y r ≫ X.pD.f r ≫ (Glue.ιW (σU B) X Y).f r +
      ((sndX (Glue.u (σU B) X Y) r ≫ (sumSnd (Glue.bS X Y)).f r) ≫
        (Y.pD.f r ≫ (Glue.ιY (σU B) X Y).f r) :
          (Glue.U (σU B) X Y).X r ⟶ (Glue.U (σU B) X Y).X r) := by
  conv_lhs => rw [← id_comp ((Glue.pU (σU B) X Y).f r),
    cone.id_X (Glue.u (σU B) X Y) r (r - 1) (by simp)]
  simp only [add_comp, assoc, inlX_coneMap_f, inrX_coneMap_f, unionπX, Glue.ιW, Glue.ιY,
    Glue.pS, comp_f, add_f_apply, sumFst_f, sumSnd_f, sumInl_f, sumInr_f, inr_f, comp_add]
  abel

end Block2

namespace CZ

variable {A : InvCat}

/-- The cut of `X : C_ℤ(A)` at `0`: `E = X|_{(-∞, 0)}`, `U = X|_{[0, ∞)}`. -/
abbrev low (X : A.cz) : Splitting X := cut X (fun v ↦ v < 0)

/-- The cut idempotent minus the identity, sandwiching `f`: entries vanish outside the rows
`[0, b]`. -/
lemma factorsThrough_idem_cross {X Y : A.cz} (f : X ⟶ Y) :
    FactorsThrough (bdd A) ((low X).idem ≫ f ≫ (𝟙 Y - (low Y).idem)) := by
  obtain ⟨b, hb⟩ := f.2
  refine factorsThrough_bdd_of_rows _ 0 b fun w v h ↦ ?_
  rw [cut_idem, cut_idem, comp_sub, comp_sub, comp_id, sub_apply, diag_comp_apply,
    diag_comp_apply, comp_diag_apply]
  by_cases hv : v < 0
  · by_cases hw : w < 0
    · simp [hv, hw]
    · rw [hb w v (by rw [lt_abs]; omega)]; simp
  · simp [hv]

/-- A map from the negative part of `X` to the nonnegative part of `Y` factors through a bounded
object (its entries live in the rows `[0, b]`). -/
lemma factorsThrough_low_cross {X Y : A.cz} (f : X ⟶ Y) :
    FactorsThrough (bdd A) ((low X).ιE ≫ f ≫ (low Y).πU) := by
  have e : (low X).ιE ≫ f ≫ (low Y).πU =
      (low X).ιE ≫ ((low X).idem ≫ f ≫ (𝟙 Y - (low Y).idem)) ≫ (low Y).πU := by
    have t : 𝟙 Y - (low Y).idem = (low Y).πU ≫ (low Y).ιU := by
      rw [Splitting.idem, ← (low Y).total]; abel
    rw [t, Splitting.idem]
    simp only [assoc, Splitting.ιU_πU, comp_id]
    rw [← assoc (low X).ιE (low X).πE, (low X).ιE_πE, id_comp]
  rw [e, ← assoc]
  exact ((factorsThrough_idem_cross f).comp_left _).comp_right _

lemma low_E_bdd_of_posHalf {X : A.cz} (hX : posHalf A X) : bdd A (low X).E := by
  obtain ⟨c, hc⟩ := hX
  refine bdd_iff.2 ⟨c, -1, fun v hv ↦ ?_⟩
  rcases hv with hv | hv
  · have h0 : IsZero (X.obj v) := hc v hv
    change IsZero (if v < 0 then splitE (X.obj v) else splitU (X.obj v)).E
    split_ifs
    · exact h0
    · exact isZero_zero _
  · exact isZero_cut_E X _ (by omega)

lemma low_E_bdd_of_bdd {X : A.cz} (hX : bdd A X) : bdd A (low X).E :=
  low_E_bdd_of_posHalf hX.1

lemma low_U_bdd_of_negHalf {X : A.cz} (hX : negHalf A X) : bdd A (low X).U := by
  obtain ⟨c, hc⟩ := hX
  refine bdd_iff.2 ⟨0, c, fun v hv ↦ ?_⟩
  change IsZero (if v < 0 then splitE (X.obj v) else splitU (X.obj v)).U
  split_ifs with h
  · exact isZero_zero _
  · rcases hv with hv | hv
    · omega
    · exact hc v hv

variable (A) in
/-- The bounded filtration of `C_ℤ(A)`. -/
abbrev bddF : KaroubiFiltration A.cz := bddFiltration A

/-- The projection `C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)` on morphisms. -/
abbrev pr {X Y : A.cz} (f : X ⟶ Y) := (bddF A).proj.F.map f

@[reassoc]
lemma pr_comp {X Y Z : A.cz} (f : X ⟶ Y) (g : Y ⟶ Z) : pr (f ≫ g) = pr f ≫ pr g :=
  (bddF A).proj.F.map_comp f g

lemma pr_eq_iff {X Y : A.cz} (f g : X ⟶ Y) : pr f = pr g ↔ FactorsThrough (bdd A) (f - g) :=
  (bddF A).proj_map_eq_iff f g

lemma pr_eq_zero {X Y : A.cz} {f : X ⟶ Y} (h : FactorsThrough (bdd A) f) : pr f = 0 := by
  rw [← (bddF A).proj.F.map_zero, pr_eq_iff, sub_zero]
  exact h

/-- On an object of the negative half-line, `π_E ι_E = 1` modulo bounded objects. -/
lemma proj_πE_ιE_of_negHalf {X : A.cz} (hX : negHalf A X) :
    pr ((low X).πE ≫ (low X).ιE) = 𝟙 _ := by
  rw [← (bddF A).proj.F.map_id, pr_eq_iff]
  have e : (low X).πE ≫ (low X).ιE - 𝟙 X = -((low X).πU ≫ (low X).ιU) := by
    rw [← (low X).total]; abel
  rw [e]
  exact (FactorsThrough.of_mem (low_U_bdd_of_negHalf hX) _ _).neg

/-- **The lower germ functor** on underlying categories. -/
@[simps, implicit_reducible]
def lowGermF : A.cz ⥤ (bddF A).quot where
  obj X := (bddF A).proj.F.obj (low X).E
  map {X Y} f := pr ((low X).ιE ≫ f ≫ (low Y).πE)
  map_id X := by
    rw [id_comp, (low X).ιE_πE]
    exact (bddF A).proj.F.map_id _
  map_comp {X Y Z} f g := by
    rw [← Functor.map_comp, pr_eq_iff]
    have e : (low X).ιE ≫ (f ≫ g) ≫ (low Z).πE -
        ((low X).ιE ≫ f ≫ (low Y).πE) ≫ (low Y).ιE ≫ g ≫ (low Z).πE =
        ((low X).ιE ≫ f ≫ (low Y).πU) ≫ (low Y).ιU ≫ g ≫ (low Z).πE := by
      have t := (low Y).total
      calc _ = (low X).ιE ≫ f ≫ ((low Y).πE ≫ (low Y).ιE + (low Y).πU ≫ (low Y).ιU) ≫ g ≫
            (low Z).πE - ((low X).ιE ≫ f ≫ (low Y).πE) ≫ (low Y).ιE ≫ g ≫ (low Z).πE := by
              rw [t, id_comp, assoc]
        _ = _ := by simp only [add_comp, comp_add, assoc]; abel
    rw [e]
    exact (factorsThrough_low_cross f).comp_right _

instance : (lowGermF (A := A)).Additive where
  map_add {X Y f g} := by
    simp only [lowGermF_map, add_comp, comp_add, Functor.map_add]

variable (A) in
/-- **The lower germ functor** `C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)`, `X ↦ X|_{(-∞,0)}`. -/
@[implicit_reducible]
def lowGerm : A.cz ⟶ (bddF A).quot where
  F := lowGermF
  map_star {X Y} f := by
    change pr _ = (quotInvolution A.cz.inv (bdd A)).star (pr _)
    erw [quotInvolution_star_map]
    congr 1
    rw [A.cz.inv.star_comp, A.cz.inv.star_comp, star_cut_ιE, star_cut_πE, assoc]

lemma lowGerm_map {X Y : A.cz} (f : X ⟶ Y) :
    (lowGerm A).F.map f = pr ((low X).ιE ≫ f ≫ (low Y).πE) := rfl

lemma lowGerm_obj (X : A.cz) : (lowGerm A).F.obj X = (bddF A).proj.F.obj (low X).E := rfl

lemma isZero_lowGerm_obj_of_bdd {X : A.cz} (hX : bdd A X) : IsZero ((lowGerm A).F.obj X) :=
  (bddF A).isZero_proj_obj (low_E_bdd_of_bdd hX)

lemma isZero_lowGerm_obj_of_posHalf {X : A.cz} (hX : posHalf A X) :
    IsZero ((lowGerm A).F.obj X) :=
  (bddF A).isZero_proj_obj (low_E_bdd_of_posHalf hX)

/-- A composite through an object killed by `lowGerm` is killed. -/
lemma lowGerm_map_comp_eq_zero {X Y Z : A.cz} (f : X ⟶ Y) (g : Y ⟶ Z)
    (h : IsZero ((lowGerm A).F.obj Y)) : (lowGerm A).F.map (f ≫ g) = 0 := by
  rw [Functor.map_comp, h.eq_of_src ((lowGerm A).F.map g) 0, comp_zero]

/-! ### Naturality of `[ι_E]`, `[π_E]` on the negative half-line -/

@[reassoc]
lemma pr_ιE_πE (X : A.cz) : pr (low X).ιE ≫ pr (low X).πE = 𝟙 _ := by
  rw [← Functor.map_comp, (low X).ιE_πE]; exact (bddF A).proj.F.map_id _

@[reassoc]
lemma pr_πE_ιE {X : A.cz} (hX : negHalf A X) : pr (low X).πE ≫ pr (low X).ιE = 𝟙 _ := by
  rw [← Functor.map_comp]; exact proj_πE_ιE_of_negHalf hX

@[reassoc]
lemma lowGerm_map_pr_ιE {X Y : A.cz} (hY : negHalf A Y) (f : X ⟶ Y) :
    (lowGerm A).F.map f ≫ pr (low Y).ιE = pr (low X).ιE ≫ pr f := by
  rw [lowGerm_map, pr_comp, pr_comp, assoc, assoc, pr_πE_ιE hY, comp_id]

@[reassoc]
lemma pr_πE_lowGerm_map {X Y : A.cz} (hX : negHalf A X) (f : X ⟶ Y) :
    pr (low X).πE ≫ (lowGerm A).F.map f = pr f ≫ pr (low Y).πE := by
  rw [lowGerm_map, pr_comp, pr_comp, pr_πE_ιE_assoc hX]

lemma star_pr {X Y : A.cz} (f : X ⟶ Y) : (bddF A).quot.inv.star (pr f) = pr (A.cz.inv.star f) :=
  ((bddF A).proj.map_star f).symm

/-! ### The germ of a closed complex in the negative half-line -/

section NegGerm

variable {N : ℤ} (Z : SymPair A.cz.inv N) (hU : ∀ r, bdd A (Z.bd.C.X r))
  (hD : ∀ r, negHalf A (Z.D.X r))

/-- `[ι_E] : D⁻ ⟶ D` modulo bounded objects, for `D` in the negative half-line. -/
def negGermι : (lowGerm A).mapC Z.D ⟶ (bddF A).proj.mapC Z.D where
  f r := pr (low (Z.D.X r)).ιE
  comm' r r' _ := by
    change _ = (lowGerm A).F.map _ ≫ _
    rw [lowGerm_map_pr_ιE (hD r')]
    rfl

/-- `[π_E] : D ⟶ D⁻` modulo bounded objects, for `D` in the negative half-line. -/
def negGermπ : (bddF A).proj.mapC Z.D ⟶ (lowGerm A).mapC Z.D where
  f r := pr (low (Z.D.X r)).πE
  comm' r r' _ := by
    change _ ≫ (lowGerm A).F.map _ = _
    rw [pr_πE_lowGerm_map (hD r)]
    rfl

lemma negGermι_f (r : ℤ) : (negGermι Z hD).f r = pr (low (Z.D.X r)).ιE := rfl

lemma negGermπ_f (r : ℤ) : (negGermπ Z hD).f r = pr (low (Z.D.X r)).πE := rfl

/-- **On the negative half-line, the germ at `-∞` of a pair with bounded boundary is its image
modulo bounded objects.** -/
def negGermIso : (Z.toClosed (lowGerm A) fun r ↦ isZero_lowGerm_obj_of_bdd (hU r)).HomotopyIsometry
    (Z.toQuot (bddF A) hU) where
  f := negGermι Z hD ≫ (bddF A).proj.mapH Z.pD
  g := negGermπ Z hD ≫ (lowGerm A).mapH Z.pD
  f_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermι_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, assoc]
    rw [lowGerm_map_pr_ιE_assoc (hD r), ← Functor.map_comp, ← Functor.map_comp, ← comp_f,
      ← comp_f, Z.pD_idem, Z.pD_idem]
  g_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermπ_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, assoc]
    rw [← pr_πE_lowGerm_map_assoc (hD r), ← Functor.map_comp, ← Functor.map_comp, ← comp_f,
      ← comp_f, Z.pD_idem, Z.pD_idem]
  fg := Homotopy.ofEq (by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermπ_f, negGermι_f,
      InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, assoc]
    rw [← pr_πE_lowGerm_map_assoc (hD r), pr_ιE_πE_assoc, ← Functor.map_comp, ← comp_f,
      Z.pD_idem])
  gf := Homotopy.ofEq (by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, negGermπ_f, negGermι_f,
      InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, assoc]
    rw [lowGerm_map_pr_ιE_assoc (hD r), pr_πE_ιE_assoc (hD r), ← Functor.map_comp, ← comp_f,
      Z.pD_idem])
  conj := Homotopy.ofEq (by
    ext r
    simp only [SymPair.toClosed_φ_f, comp_f, dualHom_f, negGermι_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, assoc, (bddF A).quot.inv.star_comp, star_pr]
    erw [star_cut_ιE]
    rw [lowGerm_map_pr_ιE_assoc (hD r), pr_πE_ιE_assoc (hD _), ← Functor.map_comp,
      ← Functor.map_comp]
    congr 1
    exact (PairData.ofPairOn Z.toPairOn).star_pD_comp_relTop_assoc r _ |>.trans
      ((PairData.ofPairOn Z.toPairOn).relTop_comp_pD r))

end NegGerm

/-! ### The germ of a union at `-∞` -/

section UnionGerm

variable {N : ℤ} {B : SymPoincare A.cz.inv N} (X : PairOn B) (Y : PairOn B.neg)
  (hB : ∀ r, bdd A (B.C.X r)) (hY : ∀ r, posHalf A (Y.D.X r))

include hB in
/-- The germ `[π_X] : (X ∪ Y)⁻ ⟶ D_X⁻` of the projection onto the `D_X`-summand: a chain map
modulo bounded objects (its defect factors through the bounded boundary `B`). -/
def unionGermπ : (lowGerm A).mapC (X.union Y).C ⟶ (lowGerm A).mapC X.D where
  f r := (lowGerm A).F.map (unionπX X Y r)
  comm' r r' h := by
    dsimp only [InvFunctor.mapC, Functor.mapHomologicalComplex_obj_d]
    rw [← Functor.map_comp, ← Functor.map_comp]
    have e : (Glue.U (σU B) X Y).d r r' ≫ unionπX X Y r' =
        (fstX (Glue.u (σU B) X Y) r r' h ≫ ((Glue.u (σU B) X Y).f r' ≫
          (sumFst (Glue.bS X Y)).f r') : (Glue.U (σU B) X Y).X r ⟶ X.D.X r') +
            unionπX X Y r ≫ X.D.d r r' := by
      simp only [homotopyCofiber_d, unionπX, d_sndX_assoc _ _ _ h, add_comp,
        assoc]
      rw [(sumFst (Glue.bS X Y)).comm r r']
      simp
    rw [show (X.union Y).C.d r r' = (Glue.U (σU B) X Y).d r r' from rfl, e, Functor.map_add,
      lowGerm_map_comp_eq_zero _ _ (isZero_lowGerm_obj_of_bdd (hB r')),
      zero_add]

lemma unionGermπ_f (r : ℤ) : (unionGermπ X Y hB).f r = (lowGerm A).F.map (unionπX X Y r) := rfl

include hY in
/-- **The germ at `-∞` of the union `X ∪ Y` is the closed germ of `X`** (`D_X` with its top
structure), when the boundary is bounded and `Y` lies in the positive half-line. -/
def unionGermIso : ((X.union Y).map (lowGerm A)).HomotopyIsometry
    (X.toPair.toClosed (lowGerm A) fun r ↦ isZero_lowGerm_obj_of_bdd (hB r)) where
  f := unionGermπ X Y hB ≫ (lowGerm A).mapH X.pD
  g := (lowGerm A).mapH (X.pD ≫ Glue.ιW (σU B) X Y)
  f_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f,
      unionGermπ_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, ← Functor.map_comp,
      PairOn.toPair_pD, assoc]
    congr 1
    rw [union_p, pU_f_unionπX_assoc, X.pD_idem_f_assoc, X.pD_idem_f]
  g_kar := by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f,
      InvFunctor.mapH, Functor.mapHomologicalComplex_map_f, ← Functor.map_comp, PairOn.toPair_pD]
    congr 1
    rw [union_p, assoc, ιW_f_pU_f, X.pD_idem_f_assoc, X.pD_idem_f_assoc]
  fg := Homotopy.ofEq (by
    ext r
    simp only [comp_f, unionGermπ_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Functor.map_comp, union_p]
    rw [pU_f_decomp, Functor.map_add, Functor.map_add,
      lowGerm_map_comp_eq_zero _ _ (isZero_lowGerm_obj_of_bdd (hB (r - 1))),
      lowGerm_map_comp_eq_zero _ _ (isZero_lowGerm_obj_of_posHalf (hY r)), zero_add, add_zero]
    congr 1
    simp only [assoc, X.pD_idem_f_assoc])
  gf := Homotopy.ofEq (by
    ext r
    simp only [SymPair.closedOfIsZero_p, SymPair.map_pD, comp_f, unionGermπ_f, InvFunctor.mapH,
      Functor.mapHomologicalComplex_map_f, ← Functor.map_comp, PairOn.toPair_pD, assoc]
    congr 1
    rw [ιW_f_unionπX_assoc, X.pD_idem_f])
  conj := Homotopy.ofEq (by
    ext r
    simp only [InvFunctor.mapDual_f, SymPair.toClosed_φ_f, comp_f,
      dualHom_f, unionGermπ_f, InvFunctor.mapH, Functor.mapHomologicalComplex_map_f,
      ← (lowGerm A).map_star, ← Functor.map_comp]
    congr 1
    rw [A.cz.inv.star_comp]
    simp only [assoc]
    rw [reassoc_of% (block_union_φ X Y r)]
    exact (PairData.ofPairOn X).star_pD_comp_relTop_assoc r _ |>.trans
      ((PairData.ofPairOn X).relTop_comp_pD r))

end UnionGerm

end CZ

end

end HSFormal.LTheory

end

end _Consolidated_003

-- Source: HSFormal.LTheory.Model.CutInj
section _Consolidated_004

@[expose] public section

/-!
# Injectivity of the line transitions (lower L-theory model, module 22)

**Route** (germs at `-∞`, no relative cut of the null-cobordism is needed).  Let `Q` be an
`N`-dimensional Poincaré complex over `A = C_ℤ^{∘k}(B)` with `tensorLine [Q] = 0`.
1. The half-line splitting (`HalfLineSplitKar`) gives pairs `Y` on `Q` placed at `0` (interior in
   the negative half-line) and `Z` on `-(Q at 0)` (interior in the positive half-line) with
   `[Y ∪ Z] = ±tensorLine [Q] = 0`, so `Y ∪ Z` is null-cobordant (`Lconc.cls_eq_zero_iff`), and by
   the relative Wall trick under `NegK` it bounds a pair `W` with **free** interior
   (`NegK.exists_free_nullCobordism` at level `k + 1`).
2. Push `W` along the lower germ functor `lowGerm : C_ℤ(A) ⟶ C_ℤ(A)/C_ℤ^{bdd}(A)`
   (`X ↦ X|_{(-∞, 0)}`, `CutInjQuot`): `W⁻` is a pair of the quotient with free interior
   (`lowGerm` maps `1` to `1`) and boundary `(Y ∪ Z)⁻`.
3. `(Y ∪ Z)⁻ ≃ Y/C_ℤ^{bdd}` (`unionGermIso`, `negGermIso`): the germ kills the bounded boundary
   `Q at 0` and the positive-half-line interior of `Z`, and on the negative half-line it is the
   projection modulo bounded objects.  Retarget `W⁻` along this isometry
   (`PairOn.retargetIso`): `Y/C_ℤ^{bdd}` bounds a free pair of `C_ℤ(A)/C_ℤ^{bdd}(A)`.
4. The relative boundary construction (module 10, `TriadOn.nullCobordant_lift_of_quotPair` for the
   bounded Karoubi filtration) then makes the boundary `Q at 0` of `Y` null-cobordant over
   `C_ℤ^{bdd}(A) ≃ A`, i.e. `[Q] = 0` (`Lconc.czBddEquiv`).

Relation (R) (`UnionRel`) is **not** needed for injectivity.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression

noncomputable section

namespace CZ

variable {A : InvCat}

/-- **The germ at `-∞` of a union over a bounded boundary**: for pairs `X` on `B` (interior in
the negative half-line) and `Y` on `-B` (interior in the positive half-line) with `B` bounded,
`(X ∪ Y)⁻ ≃ X/C_ℤ^{bdd}(A)` in `C_ℤ(A)/C_ℤ^{bdd}(A)`. -/
def unionGermQuotIso {N : ℤ} {B : SymPoincare A.cz.inv N} (hB : ∀ r, bdd A (B.C.X r))
    (X : PairOn B) (Y : PairOn B.neg) (hX : ∀ r, negHalf A (X.D.X r))
    (hY : ∀ r, posHalf A (Y.D.X r)) :
    ((X.union Y).map (lowGerm A)).HomotopyIsometry (X.toPair.toQuot (bddF A) hB) :=
  (unionGermIso X Y hB hY).trans (negGermIso X.toPair hB hX)

/-- **Cutting a free null-cobordism of a union at `0`**: if `X ∪ Y` (`X` on a bounded `B` with
interior in the negative half-line, `Y` on `-B` with interior in the positive half-line) bounds a
pair `W` with free interior, then `B` is null-cobordant over the bounded category
`C_ℤ^{bdd}(A)`. -/
theorem nullCobordant_lift_of_union_bound {N : ℤ} (hN : 0 ≤ N) {B : SymPoincare A.cz.inv N}
    (hB : ∀ r, bdd A (B.C.X r)) (X : PairOn B) (Y : PairOn B.neg)
    (hX : ∀ r, negHalf A (X.D.X r)) (hY : ∀ r, posHalf A (Y.D.X r))
    (W : SymPair A.cz.inv (N + 1)) (hW : W.bd = X.union Y)
    (hfree : ∀ r, 0 ≤ r → r ≤ N + 1 + 1 → W.pD.f r = 𝟙 _) :
    NullCobordant (B.lift (U := bdd A) hB) := by
  have e : Nonempty ((W.map (lowGerm A)).bd.HomotopyIsometry (X.toPair.toQuot (bddF A) hB)) := by
    rw [show (W.map (lowGerm A)).bd = W.bd.map (lowGerm A) from rfl, hW]
    exact ⟨unionGermQuotIso hB X Y hX hY⟩
  obtain ⟨e⟩ := e
  let Y' : PairOn (X.toPair.toQuot (bddF A) hB) := (W.map (lowGerm A)).toPairOn.retargetIso e
  refine TriadOn.nullCobordant_lift_of_quotPair (F := bddF A) (W := PairData.ofPairOn X) hB
    (PairData.isPoincare_ofPairOn X) Y' (fun r h₀ h₁ ↦ ?_) (by omega)
  change (lowGerm A).F.map (W.pD.f r) = 𝟙 _
  rw [hfree r h₀ h₁, CategoryTheory.Functor.map_id]

end CZ

/-- **Injectivity of the line transitions** (the injectivity half of `dec_bij`, lower L-theory
module 22): under `NegK B`, for every level `k ≥ 0` and every `N ≥ 0`, if the line complexes
over `C_ℤ^{∘k}(B)` split into half-lines (`HalfLineSplitKar`), then
`tensorLine : Lconc (C_ℤ^{∘k} B) N → Lconc (C_ℤ^{∘k+1} B) (N + 1)` is injective. -/
theorem NegK.tensorLine_injective_kar {B : InvCat} (hK : NegK B) (k : ℕ) {N : ℤ} (hN : 0 ≤ N)
    (hL : HalfLineSplitKar (B.czIter k) N) :
    Function.Injective (Lconc.tensorLine (B.czIter k) N) := by
  rw [injective_iff_map_eq_zero]
  intro x hx
  obtain ⟨Q, rfl⟩ := Lconc.cls_surjective x
  obtain ⟨Y, Z, hY, hZ, hYZ⟩ := hL Q
  have h₀ : Lconc.cls (Y.union Z) = 0 := by
    rcases hYZ with h | h <;> simp [h, hx]
  obtain ⟨W, hW, hfree⟩ :=
    hK.exists_free_nullCobordism (k := k + 1) (by omega) (N := N + 1) (by omega)
      (Lconc.cls_eq_zero_iff.1 h₀)
  have hnc := CZ.nullCobordant_lift_of_union_bound hN (CZ.bdd_atZero_X Q) Y Z hY hZ W hW hfree
  have h₁ : (Lconc.czBddEquiv (B.czIter k) N).symm (Lconc.cls Q) = 0 := by
    rw [Lconc.czBddEquiv_symm_apply, Lconc.map_cls]
    exact Lconc.cls_eq_zero hnc
  exact (AddEquiv.map_eq_zero_iff _).1 h₁

/-- **`tensorLine` is bijective** in degrees `N ≥ 0` under `NegK`, given relation (R) and the
half-line splitting (surjectivity: `NegK.tensorLine_surjective_kar`). -/
theorem NegK.tensorLine_bijective_kar {B : InvCat} (hK : NegK B) (k : ℕ) {N : ℤ} (hN : 0 ≤ N)
    (hR : UnionRel (B.czIter k).cz N) (hL : HalfLineSplitKar (B.czIter k) N) :
    Function.Bijective (Lconc.tensorLine (B.czIter k) N) :=
  ⟨hK.tensorLine_injective_kar k hN hL, hK.tensorLine_surjective_kar k hN hR hL⟩

end

end HSFormal.LTheory

end

end _Consolidated_004

-- Source: HSFormal.LTheory.Model.LiftingPair
section _Consolidated_005

@[expose] public section

/-!
# Lifting pairs (lower L-theory model, module 16, core)

`blueprint/lower-L-construction.md` §3.2 ("Lifting pairs (definition of ∂)", "(L1) Existence")
and §4 row 16, for a Karoubi filtration `F : U ⊂ A` (any `InvCat`, so it applies verbatim at every
level `C_ℤ^{∘j}` with the filtration `C_ℤ^{∘j} F`).

## Main definitions and results

* `KaroubiFiltration.LiftingPair D'` (deliverable (a)), for a closed `(N+1)`-dimensional Poincaré
  complex `D'` of `Kar(A/U)` (the target is a parameter; module 16's final form takes
  `D' = D ⊗ ℝ^{j-k}`): a pair `X = (Y ⟶ W) : SymPair A.inv N` of `Kar A`, a proof `mem` that all
  chain objects of `Y` lie in `U` (the hypothesis of `SymPair.toQuot`/`SymPair.bdLift`), and a
  homotopy isometry `iso : X.toQuot F mem ≃ D'`.  `LiftingPair.bd = X.bdLift F mem` is `Y` as a
  Poincaré complex of `U`; `LiftingPair.bdCls = Lconc.cls bd` is the candidate value of `∂[D']`.
* Existence (deliverable (b)):
  - `nonempty_liftingPair_of_free` : `0 ≤ N`, `D'.p = 1` on `[0, N+1]`, `SupportedIn D'.p 0 (N+1)`
    `→ Nonempty (F.LiftingPair D')` (free complexes: chain objects of `A/U`, i.e. of `A`);
  - `nonempty_liftingPair` : the same for `D'` free and concentrated in `[1, N+1]` (no compression
    needed, `N` arbitrary);
  - `nonempty_liftingPair_of_isometric(_free)` : for `D'` isometric to such a free complex;
  - `QuotPoincare.bdPairConj`/`bdPair_isometric(_neg)` : for an honest lift `L` and **any** Kar(U)
    model `e : (∂L, p_∂) ≃ incl(Q)` of its boundary, Ranicki's boundary pair transported along `e`
    (`bdPair`) represents `(-1)^N L` in `A/U` (sign computed, not assumed).
* H2 (deliverable (c)): `SymPair.liftingPair X hU : F.LiftingPair (X.toQuot F hU)` (identity
  isometry) with `bd = X.bdLift F hU` (`liftingPair_bd`, `rfl`).
* Naturality (deliverable (d)): `LiftingPair.map Φ : F'.LiftingPair (D'.map Φ.quot)` for
  `Φ : FiltrationHom F F'`, with `(P.map Φ).bd = P.bd.map Φ.sub` (`rfl`) and
  `bdCls_map`; also `ofIsometry`, `neg` (`neg_bdCls : P.neg.bdCls = -P.bdCls`).

## The sign `bsign` (H2)

`bdry_pair` (Interface.lean) reads
`bdry F N (cls (Lconc.cls (X.toQuot F hU))) = bsign N • cls (Lconc.cls (X.bdLift F hU))`.
By `SymPair.liftingPair`, `X` itself is a lifting pair of `X.toQuot` at level `0` with boundary
`X.bdLift`, so if `∂` is defined by `∂(ι_k [D']) := ι_k (σ_k • [Y])` for lifting pairs at level
`k`, then `bsign N = σ_0` and the lifting-pair notion introduces **no** sign: with the
normalisation `σ_0 = 1` one gets `bsign = 1`.  A sign can only enter through the transitions:
if `X ⊗ ℝ` (LineComplex) has `(X ⊗ ℝ).toQuot ≃ t_N • (X.toQuot ⊗ ℝ)` and
`(X ⊗ ℝ).bd = s_N • (X.bd ⊗ ℝ)`, well-definedness on the colimit forces
`σ_{k+1} = s t σ_k` (module 18); taking `σ_0 = 1` keeps `bsign = 1`.  The sign `(-1)^N` of the
boundary construction (`bdPairConj`) is absorbed in the existence proof (it is applied to `-D'`
for odd `N`) and does not affect `∂`.

## Deviation from the blueprint: the degree `-1` of Ranicki's boundary

Plan (L1-iii) applies Ranicki's boundary construction to the honest lift `C''` of `D'`.  For
`C''` in `[0, N+1]` (which is where free models of `D ⊗ ℝ` live: their degree-`0` part is
`C_0 ⊗ ℝ_0 ≠ 0`, and it cannot be removed since `ℝ_1 ⟶ ℝ_0` has no bounded splitting in `C_ℤ`),
`∂C'' = Σ⁻¹Cone(φ'')` lives in `[-1, N+1]` (`∂C''_{-1} = C''_0`, `∂C''_{N+1} = C''^0`), while
`SymPoincare`/`SymPair` require `[0, N]`; `boundaryPair` therefore assumes `C''` in `[1, N+1]`.
Worse, `∂C''` need **not** be homotopy equivalent (in `Kar A`) to a complex in `[0, N]`: with
`ψ̃, h̃` lifts of a Poincaré inverse and its homotopy in degree `0`, the defect
`u = ψ̃ φ''₀ - h̃ d - 1 ∈ I_U` obstructs splitting `∂C''_0 ⟶ ∂C''_{-1}` (e.g. `C''_0 = Y ⊕ E`,
`φ''₀ = 1 - e_E`); the obstruction is a homotopy invariant, so the Kar(U) model of `∂C''` would
also live in `[-1, N+1]`.  **Fix (implemented here):** compress degree `0` of the lift by
`1 - ε` with `ε ∈ I_U` an idempotent and `u ε = u` (`QuotPoincare.exists_flat`; `ε` comes from a
splitting of the filtration), which makes the bottom of `∂C''` split; truncate `∂C''` to
`[0, N]` (`SymComplex.exists_trunc`: bottom via the splitting, top by Poincaré duality of `∂φ`);
take the Kar(U) model of the truncation (`SymComplex.exists_sub_of_trunc`: domination + BS01);
and transport Ranicki's pair along the composite (`SymComplex.bdTransport`, which never forms the
untruncated pair).  Further deviations: existence needs `N ≥ 0` in the free `[0, N+1]` case (for
`N = -1` a form over `A/U` need not lift; module 18 only uses levels with `n + j ≥ 0`), and the
boundary pair represents `(-1)^N L`, not `L`.

## Interface needed from FreeLine / LineComplex (to finish module 16)

For a closed Kar complex `D` of `C_ℤ^{∘k}(A/U)` of dimension `n + 1 + k`, module 16's final
existence statement needs, at some level `j > k` with `N := n + j ≥ 0` and the filtration
`F_j := C_ℤ^{∘j} F` (via the strict isos `(CZ F).quot ≅ CZ F.quot` of CZFiltration):
a complex `D'' : SymPoincare F_j.quot.inv (N + 1)` with `D''.p.f r = 𝟙` for `0 ≤ r ≤ N + 1`,
`SupportedIn D''.p 0 (N + 1)`, and `SymPoincare.Isometric D'' (D ⊗ ℝ^{j-k})`.  Then
`nonempty_liftingPair_of_isometric_free` gives a lifting pair of `D ⊗ ℝ^{j-k}`.  (A free model
in `[1, N+1]` cannot be asked for, see above.)  For H2 at higher levels LineComplex must supply
`X ⊗ ℝ` for pairs with `(X ⊗ ℝ).bd` lying in `U` and the two signs `s_N`, `t_N` above.

## What module 17 (uniqueness, L2) needs

`P₁ P₂ : F.LiftingPair D' → Lconc.cls P₁.bd = Lconc.cls P₂.bd` (possibly after `⊗ ℝ`), i.e.
`Cobordant P₁.bd P₂.bd` (`Lconc.cls_eq_cls_iff`).  Inputs: the isometry
`P₁.iso.trans P₂.iso.symm : X₁.toQuot ≃ X₂.toQuot` (a cylinder over `A/U`), the relative lift of
a free pair rel its frozen boundary (`exists_quotPair`/`exists_relLift` of LiftComplex), the
relative boundary construction of an `(N+2)`-pair (triads; BoundaryConstructionRel), and unions
(Glue).  The degree problem above recurs relatively: the interior of the relative lift must be
compressed in degree `0` (`exists_flat` relative to the boundary) and the third face truncated
(`exists_trunc`), so relative versions of `QuotPoincare.flat`, `SymComplex.exists_trunc` and
`SymComplex.bdTransport` are needed.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex HSFormal.Compression
  homotopyCofiber LiftComplex

noncomputable section

attribute [local implicit_reducible] SymPair.map SymPair.closedOfIsZero SymPair.neg

namespace KaroubiFiltration

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ}

namespace QuotPoincare

variable (L : F.QuotPoincare (N + 1))

/-- The underlying `(N+1)`-dimensional strictly symmetric complex `(C'', p, φ'')` of `A`. -/
@[simps, implicit_reducible]
def toSymComplex : SymComplex A.inv (N + 1) where
  C := L.C
  p := L.p
  p_idem := L.p_idem
  φ := L.φ
  φ_kar := L.φ_kar
  symm := L.symm

/-- **The lifting pair of `L` along a Kar(U) model** `e : (∂C'', p_∂) ≃ incl(Q)` of the
boundary (plan (L1-iii)–(L1-v)): Ranicki's boundary pair `(∂C'' ⟶ C''^{N+1-*}, (0, ∂φ''))`
transported along `e` (`SymComplex.bdTransport`), a pair of `Kar A` whose boundary has all
chain objects in `U`.  No support hypothesis beyond `L.support` (`[0, N+1]`) is needed here;
the boundary `∂C''` itself lives in `[-1, N+1]`, and only `Q` must lie in `[0, N]`. -/
abbrev bdPair (Q : SymPoincare F.sub.inv N)
    (e : KarHtpyEquiv L.toSymComplex.bdP (Q.map F.inclI).p) : SymPair A.inv N :=
  L.toSymComplex.bdTransport e (Q.map F.inclI).p_idem (Q.map F.inclI).support L.support

variable (Q : SymPoincare F.sub.inv N) (e : KarHtpyEquiv L.toSymComplex.bdP (Q.map F.inclI).p)

/-- The boundary of `bdPair` has all chain objects in `U`. -/
lemma bdPair_mem (r : ℤ) : F.U ((L.bdPair Q e).bd.C.X r) := (Q.C.X r).2

/-- **The structure of the lifting pair modulo `U`**: under `φ'' : C''^{N+1-*} ⟶ C''`, the
closed complex `(bdPair).toQuot = (C''^{N+1-*}, p^*, δφ)` is carried to `(-1)^N φ''`.

Proof (in `A/U`, writing `j : ∂C ⟶ C^{N+1-*}`, `j' = g j`, `c = g ⊕ p^* : Cone(j') ⟶ Cone(j)`):
`c^* Ψ' ≃ Ψ` (`bdTRelHomotopy`), `Ψ' = [inr]^* δφ` since the boundary of the transported
pair vanishes in `A/U` (`mapDual_Ψ_eq`), `Ψ = (-1)^{N+1} (p ι)^*` (`relDuality_bdRel`), and
`π inr = -φ`, `ι π = 1`, `inr c = p^* inr`.  Precomposing with `[π]^*` gives
`-[φ]^* δφ ≃ (-1)^{N+1} [p]^*`. -/
def bdPairConj :
    Homotopy (dualHom F.quot.inv (N + 1) (F.projF.mapH L.φ) ≫
      ((L.bdPair Q e).toQuot F (L.bdPair_mem Q e)).φ ≫ F.projF.mapH L.φ)
      (N.negOnePow • F.projF.mapDual L.φ) := by
  let X := L.toSymComplex
  have HA : Homotopy (dualHom A.inv (N + 1) (X.bdTCone e) ≫ (L.bdPair Q e).Ψ)
      (relDuality X.bdRel) := X.bdTRelHomotopy e
  have HC := ((F.projF.mapDualHomotopy HA).compLeft
    (dualHom F.quot.inv (N + 1) (F.projF.mapH X.coneπ))).compRight (F.projF.mapH L.φ)
  have k1 : inr (L.bdPair Q e).j ≫ X.bdTCone e ≫ X.coneπ = -L.φ := by
    rw [← assoc]
    erw [X.inr_comp_bdTCone e]
    rw [assoc, X.inr_comp_coneπ, comp_neg]
    exact congrArg Neg.neg X.dualHom_p_comp_φ
  have k2 : dualHom F.quot.inv (N + 1) (F.projF.mapH X.coneπ) ≫
      dualHom F.quot.inv (N + 1) (F.projF.mapH (X.bdTCone e)) ≫
        dualHom F.quot.inv (N + 1) (F.projF.mapH (inr (L.bdPair Q e).j)) =
      -dualHom F.quot.inv (N + 1) (F.projF.mapH L.φ) := by
    rw [← dualHom_comp, ← dualHom_comp, ← Functor.map_comp, ← Functor.map_comp, assoc, k1,
      Functor.map_neg, dualHom_neg]
  have k3 : X.p ≫ X.coneι ≫ X.coneπ = X.p := by rw [X.coneι_coneπ, comp_id]
  refine homotopyCongr (HC.smul (-1 : ℤ)) ?_ ?_
  · rw [F.projF.mapDual_dualHom_comp, SymPair.mapDual_Ψ_eq F (L.bdPair Q e) (L.bdPair_mem Q e)]
    simp only [assoc]
    rw [reassoc_of% k2]
    simp
  · rw [X.relDuality_bdRel, F.projF.mapDual_units_smul, Linear.comp_units_smul,
      Linear.units_smul_comp, assoc, ← F.projF.mapDual_comp, ← F.projF.mapDual_dualHom_comp,
      ← assoc, ← dualHom_comp, assoc, k3]
    rw [show dualHom A.inv (N + 1) X.p ≫ L.φ = L.φ from X.dualHom_p_comp_φ,
      Int.negOnePow_succ]
    simp [Units.smul_def]

lemma bdPair_f_kar :
    ((L.bdPair Q e).toQuot F (L.bdPair_mem Q e)).p ≫ F.projF.mapH L.φ ≫ L.toQuot.p =
      F.projF.mapH L.φ := by
  show F.projF.mapH (dualHom A.inv (N + 1) L.p) ≫ F.projF.mapH L.φ ≫ F.projF.mapH L.p = _
  rw [← Functor.map_comp, ← Functor.map_comp, L.φ_kar]

/-- **(L1) for a lift, even sign**: if `N` is even, `bdPair` represents `L` in `A/U`, via
`φ'' : C''^{N+1-*} ⟶ C''`. -/
theorem bdPair_isometric (hN : N.negOnePow = 1) :
    Nonempty (SymPoincare.HomotopyIsometry ((L.bdPair Q e).toQuot F (L.bdPair_mem Q e))
      L.toQuot) :=
  SymPoincare.HomotopyIsometry.nonempty_of_conj (F.projF.mapH L.φ) (L.bdPair_f_kar Q e)
    (isKarEquiv_mapH_of_isPoincare L.poincare)
    (homotopyCongr (L.bdPairConj Q e) rfl (by rw [hN, one_smul]; rfl))

/-- **(L1) for a lift, odd sign**: if `N` is odd, `bdPair` represents `-L`. -/
theorem bdPair_isometric_neg (hN : N.negOnePow = -1) :
    Nonempty (SymPoincare.HomotopyIsometry ((L.bdPair Q e).toQuot F (L.bdPair_mem Q e))
      L.toQuot.neg) :=
  SymPoincare.HomotopyIsometry.nonempty_of_conj (F.projF.mapH L.φ) (L.bdPair_f_kar Q e)
    (isKarEquiv_mapH_of_isPoincare L.poincare)
    (homotopyCongr (L.bdPairConj Q e) rfl (by rw [hN, Units.neg_smul, one_smul]; rfl))

/-- The boundary of `bdPair` is `∂C''` transported along `e`; it is homotopy isometric (in `A`) to
the image of `Q` whenever `e` comes from an isometry. -/
lemma bdPair_bd : (L.bdPair Q e).bd = L.toSymComplex.bdTBd e (Q.map F.inclI).p_idem
    (Q.map F.inclI).support := rfl

/-- **Existence of a lifting pair of `L` up to sign**: `L` (or `-L`, by the parity of `N`) has
a lifting pair as soon as `∂C''` has a Kar(U) model. -/
theorem exists_bdPair_isometric (Q : SymPoincare F.sub.inv N)
    (e : KarHtpyEquiv L.toSymComplex.bdP (Q.map F.inclI).p) :
    ∃ (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)),
      Nonempty (SymPoincare.HomotopyIsometry (X.toQuot F hU)
        (if N.negOnePow = 1 then L.toQuot else L.toQuot.neg)) := by
  refine ⟨L.bdPair Q e, L.bdPair_mem Q e, ?_⟩
  split_ifs with hN
  · exact L.bdPair_isometric Q e hN
  · exact L.bdPair_isometric_neg Q e ((Int.units_eq_one_or _).resolve_left hN)

/-! #### The case `C''` concentrated in `[1, N+1]` -/

variable (h : SupportedIn L.p 1 (N + 1))

/-- Plan (L1-iii)–(L1-v): if `C''` lies in `[1, N+1]`, the boundary `∂C''` lies in `[0, N]` and
is homotopy isometric to the image of a Poincaré complex of `U`
(`SymComplex.exists_sub_boundary`: domination and BS01). -/
theorem exists_subBoundary : ∃ Q : SymPoincare F.sub.inv N,
    Nonempty (SymPoincare.HomotopyIsometry (L.toSymComplex.boundary h) (Q.map F.inclI)) :=
  L.toSymComplex.exists_sub_boundary h L.poincare

/-- The chosen Kar(U) model of `∂C''`. -/
def subBd : SymPoincare F.sub.inv N := (L.exists_subBoundary h).choose

/-- The chosen isometry `∂C'' ≃ incl(subBd)`. -/
def subBdIso :
    SymPoincare.HomotopyIsometry (L.toSymComplex.boundary h) ((L.subBd h).map F.inclI) :=
  (L.exists_subBoundary h).choose_spec.some

/-- **The lifting pair of `L`** for `C''` in `[1, N+1]`. -/
abbrev liftPair : SymPair A.inv N := L.bdPair (L.subBd h) (L.subBdIso h).toKarHtpyEquiv

end QuotPoincare

/-! ### Lifting pairs -/

variable (F) in
/-- **A lifting pair of `D'`** (plan §3.2, "definition of `∂`"), for a closed
`(N+1)`-dimensional Poincaré complex `D'` of `Kar(A/U)`: a Poincaré pair `X = (Y ⟶ W)` of
`Kar A` whose boundary `Y = X.bd` has all chain objects in `U` (the hypothesis of
`SymPair.toQuot`/`SymPair.bdLift`, so that `Y` vanishes objectwise in `A/U`), with an isometry
`X.toQuot ≃ D'` (the closed complex `(W, δφ)` of `A/U`, R3).  Its boundary class
`Lconc.cls (X.bdLift F mem)` is the candidate for `∂[D']`.  The target `D'` is a parameter, so
that module 16's final form takes `D' = D ⊗ ℝ^{j-k}` over `C_ℤ^{∘j}(A/U)`. -/
structure LiftingPair (D' : SymPoincare F.quot.inv (N + 1)) where
  /-- The pair `(Y ⟶ W, (δφ, φ))` of `Kar A`. -/
  X : SymPair A.inv N
  /-- All chain objects of the boundary `Y` lie in `U`. -/
  mem : ∀ r, F.U (X.bd.C.X r)
  /-- `W.toQuot ≃ D'` in `Kar(A/U)`. -/
  iso : SymPoincare.HomotopyIsometry (X.toQuot F mem) D'

namespace LiftingPair

variable {D' D'' : SymPoincare F.quot.inv (N + 1)} (P : F.LiftingPair D')

/-- The boundary `Y`, as an `N`-dimensional Poincaré complex of `U`. -/
abbrev bd : SymPoincare F.sub.inv N := P.X.bdLift F P.mem

@[simp]
lemma map_incl_bd : P.bd.map F.incl = P.X.bd := rfl

/-- The boundary class `[Y] ∈ Lconc U N` (the value of `∂[D']`). -/
abbrev bdCls : Lconc F.sub N := Lconc.cls P.bd

/-- Change of target along an isometry `D' ≃ D''`. -/
@[simps]
def ofIsometry (e : SymPoincare.HomotopyIsometry D' D'') : F.LiftingPair D'' where
  X := P.X
  mem := P.mem
  iso := P.iso.trans e

@[simp]
lemma ofIsometry_bd (e : SymPoincare.HomotopyIsometry D' D'') : (P.ofIsometry e).bd = P.bd := rfl

end LiftingPair

/-! ### Existence (L1) -/

/-- **Existence of lifting pairs (L1)** for free complexes concentrated in `[1, N+1]`: if the
idempotent of `D'` is `1` on `[1, N+1]` and `0` elsewhere (chain objects of `A/U`, hence of `A`),
then `D'` has a lifting pair.  Chain: honest strict self-dual lift `L` (L1-ii,
`exists_quotPoincare_of_supportedIn`) → Ranicki's boundary pair of `L` (L1-iii) → Kar(U) model
of `∂L` by domination and BS01 (L1-iv, v) → transport of the pair (`QuotPoincare.liftPair`).
The pair represents `(-1)^N L` (`bdPairConj`), so for odd `N` the construction is applied to
`-D'`. -/
theorem nonempty_liftingPair (D' : SymPoincare F.quot.inv (N + 1))
    (hp : ∀ r, 1 ≤ r → r ≤ N + 1 → D'.p.f r = 𝟙 _) (hs : SupportedIn D'.p 1 (N + 1)) :
    Nonempty (F.LiftingPair D') := by
  rcases Int.units_eq_one_or N.negOnePow with hN | hN
  · obtain ⟨L, hL, -, ⟨eL⟩⟩ := exists_quotPoincare_of_supportedIn 1 zero_le_one D' hp hs
    obtain ⟨e₁⟩ := L.bdPair_isometric _ (L.subBdIso hL).toKarHtpyEquiv hN
    exact ⟨⟨L.liftPair hL, L.bdPair_mem _ _, e₁.trans eL⟩⟩
  · obtain ⟨L, hL, -, ⟨eL⟩⟩ := exists_quotPoincare_of_supportedIn 1 zero_le_one D'.neg hp hs
    obtain ⟨e₁⟩ := L.bdPair_isometric_neg _ (L.subBdIso hL).toKarHtpyEquiv hN
    have e₂ := eL.neg
    rw [SymPoincare.neg_neg] at e₂
    exact ⟨⟨L.liftPair hL, L.bdPair_mem _ _, e₁.trans e₂⟩⟩

/-- The general free case, one sign at a time: a lift `L` of `D''` together with a Kar(U)
model of `∂L` (after compressing degree `0` (`exists_flat`) and truncating `∂L` to `[0, N]`
(`SymComplex.exists_trunc`)). -/
theorem exists_lift_with_subModel (D'' : SymPoincare F.quot.inv (N + 1)) (hN : 0 ≤ N)
    (hp : ∀ r, 0 ≤ r → r ≤ N + 1 → D''.p.f r = 𝟙 _) (hs : SupportedIn D''.p 0 (N + 1)) :
    ∃ (L : F.QuotPoincare (N + 1)) (Q : SymPoincare F.sub.inv N)
      (_ : KarHtpyEquiv L.toSymComplex.bdP (Q.map F.inclI).p),
      Nonempty (SymPoincare.HomotopyIsometry L.toQuot D'') := by
  obtain ⟨L, -, hL1, ⟨eL⟩⟩ := exists_quotPoincare_of_supportedIn 0 le_rfl D'' hp hs
  obtain ⟨L', a, b, hab, ⟨e'⟩⟩ := QuotPoincare.exists_flat L (by omega) (hL1 0 le_rfl (by omega))
  obtain ⟨q, hq, hsq, ⟨eq⟩⟩ := L'.toSymComplex.exists_trunc a b L'.support hab
  obtain ⟨Q, ⟨eQ⟩⟩ := L'.toSymComplex.exists_sub_of_trunc L'.poincare eq hq hsq
  exact ⟨L', Q, eQ, ⟨e'.trans eL⟩⟩

/-- **Existence of lifting pairs (L1), general free case**: if the idempotent of `D'` is `1` on
`[0, N+1]` and `0` elsewhere (a free complex: chain objects of `A/U`, hence of `A`) and
`N ≥ 0`, then `D'` has a lifting pair.  Chain: honest strict self-dual lift `L` (L1-ii) →
compression of degree `0` making the bottom of `∂L` split (`exists_flat`) → Ranicki's boundary
pair of `L` (L1-iii), whose boundary `∂L` lives in `[-1, N+1]` → truncation of `∂L` to `[0, N]`
(`exists_trunc`: bottom by the splitting, top by Poincaré duality) → Kar(U) model by domination
and BS01 (L1-iv, v) → transport of the boundary pair (`SymComplex.bdTransport`).  The pair
represents `(-1)^N L` (`bdPairConj`), so for odd `N` the construction is applied to `-D'`. -/
theorem nonempty_liftingPair_of_free (D' : SymPoincare F.quot.inv (N + 1)) (hN : 0 ≤ N)
    (hp : ∀ r, 0 ≤ r → r ≤ N + 1 → D'.p.f r = 𝟙 _) (hs : SupportedIn D'.p 0 (N + 1)) :
    Nonempty (F.LiftingPair D') := by
  rcases Int.units_eq_one_or N.negOnePow with hN' | hN'
  · obtain ⟨L, Q, e, ⟨eL⟩⟩ := exists_lift_with_subModel D' hN hp hs
    obtain ⟨e₁⟩ := L.bdPair_isometric Q e hN'
    exact ⟨⟨L.bdPair Q e, L.bdPair_mem Q e, e₁.trans eL⟩⟩
  · obtain ⟨L, Q, e, ⟨eL⟩⟩ := exists_lift_with_subModel D'.neg hN hp hs
    obtain ⟨e₁⟩ := L.bdPair_isometric_neg Q e hN'
    have e₂ := eL.neg
    rw [SymPoincare.neg_neg] at e₂
    exact ⟨⟨L.bdPair Q e, L.bdPair_mem Q e, e₁.trans e₂⟩⟩

/-- Existence of lifting pairs for complexes isometric to free ones (general case). -/
theorem nonempty_liftingPair_of_isometric_free {D' D'' : SymPoincare F.quot.inv (N + 1)}
    (hN : 0 ≤ N) (hp : ∀ r, 0 ≤ r → r ≤ N + 1 → D''.p.f r = 𝟙 _)
    (hs : SupportedIn D''.p 0 (N + 1)) (e : SymPoincare.Isometric D'' D') :
    Nonempty (F.LiftingPair D') :=
  let ⟨P⟩ := nonempty_liftingPair_of_free D'' hN hp hs
  let ⟨e⟩ := e
  ⟨P.ofIsometry e⟩

/-- Existence of lifting pairs for complexes isometric to free ones concentrated in `[1, N+1]`. -/
theorem nonempty_liftingPair_of_isometric {D' D'' : SymPoincare F.quot.inv (N + 1)}
    (hp : ∀ r, 1 ≤ r → r ≤ N + 1 → D''.p.f r = 𝟙 _) (hs : SupportedIn D''.p 1 (N + 1))
    (e : SymPoincare.Isometric D'' D') : Nonempty (F.LiftingPair D') :=
  let ⟨P⟩ := nonempty_liftingPair D'' hp hs
  let ⟨e⟩ := e
  ⟨P.ofIsometry e⟩

end KaroubiFiltration

/-! ### H2: pairs over `A` are lifting pairs of their images -/

namespace SymPair

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- **H2 compatibility**: a Poincaré pair `X` of `Kar A` whose boundary has chain objects in `U`
is a lifting pair of its own image `X.toQuot` (identity isometry), with boundary
`X.bdLift`.  Hence `∂[X.toQuot] = [X.bdLift]` for `∂` defined by lifting pairs, with sign `+1`
(see the module docstring for `bsign`). -/
@[simps]
def liftingPair (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    F.LiftingPair (X.toQuot F hU) where
  X := X
  mem := hU
  iso := .refl _

@[simp]
lemma liftingPair_bd (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPair F hU).bd = X.bdLift F hU := rfl

lemma liftingPair_bdCls (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPair F hU).bdCls = Lconc.cls (X.bdLift F hU) := rfl

end SymPair

/-! ### Naturality -/


namespace KaroubiFiltration.LiftingPair

variable {A B : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B} {N : ℤ}
  {D' : SymPoincare F.quot.inv (N + 1)} (P : F.LiftingPair D') (Φ : FiltrationHom F F')

/-- **Naturality of lifting pairs** under maps of filtrations `Φ : (A, U) ⟶ (B, U')`:
`Φ X` is a lifting pair of `Φ_{A/U} D'`, with boundary `Φ_U Y`. -/
def map : F'.LiftingPair (D'.map Φ.quot) where
  X := P.X.map Φ.toHom
  mem r := Φ.map_mem _ (P.mem r)
  iso := (SymPoincare.HomotopyIsometry.ofEq'
    (P.X.toQuot_map F P.mem Φ fun r ↦ Φ.map_mem _ (P.mem r)).symm).trans (P.iso.map Φ.quot)

@[simp]
lemma map_X : (P.map Φ).X = P.X.map Φ.toHom := rfl

@[simp]
lemma map_bd : (P.map Φ).bd = P.bd.map Φ.sub := rfl

lemma map_bdCls : (P.map Φ).bdCls = Lconc.map Φ.sub P.bdCls := by
  rw [Lconc.map_cls]; rfl

end KaroubiFiltration.LiftingPair

/-! ### Negation -/

namespace SymPair

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- `toQuot` commutes with negation of pairs. -/
lemma toQuot_neg (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    X.neg.toQuot F hU = (X.toQuot F hU).neg := by
  have ht (r : ℤ) : X.neg.top r = -X.top r := by simp [SymPair.top, relTop]; rfl
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  rw [SymPoincare.neg_φ, neg_f_apply, toClosed_φ_f, toClosed_φ_f, ht, Functor.map_neg]

/-- `bdLift` commutes with negation of pairs. -/
lemma bdLift_neg (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    X.neg.bdLift F hU = (X.bdLift F hU).neg := by
  refine SymPoincare.ext_of_φ rfl HEq.rfl (heq_of_eq ?_)
  ext r
  rfl

end SymPair

namespace KaroubiFiltration.LiftingPair

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {D' : SymPoincare F.quot.inv (N + 1)}
  (P : F.LiftingPair D')

/-- A lifting pair of `-D'`: the negated pair `-X`, with boundary `-Y`. -/
def neg : F.LiftingPair D'.neg where
  X := P.X.neg
  mem := P.mem
  iso := (SymPoincare.HomotopyIsometry.ofEq' (P.X.toQuot_neg F P.mem)).trans P.iso.neg

lemma neg_bd : P.neg.bd = P.bd.neg := P.X.bdLift_neg F P.mem

lemma neg_bdCls : P.neg.bdCls = -P.bdCls := by
  rw [bdCls, neg_bd, Lconc.cls_neg]

end KaroubiFiltration.LiftingPair

end

end HSFormal.LTheory

end

end _Consolidated_005

-- Source: HSFormal.LTheory.Model.LiftingPairLine
section _Consolidated_006

@[expose] public section

/-!
# Lifting pairs and the line transitions (lower L-theory model, module 16, end)

`blueprint/lower-L-construction.md` §3.2 ("Lifting pairs", "(L1)") and §6: the lifting pairs of
`LiftingPair.lean` connected to the transitions `⊗ ℝ` of the colimit model, for a Karoubi
filtration `F : U ⊂ A` and its iterates `F.czIter j : C_ℤ^{∘j} U ⊂ C_ℤ^{∘j} A`.

## Main results

* (1) **Existence after one transition** (`nonempty_liftingPair_sym`): for every closed
  `D : SymPoincare F.quot.inv (N + 1)` (any Kar complex) with `0 ≤ N + 1`, the transition image
  `D ⊗ ℝ = (CZ.lineData F.quot).sym D`, transported along
  `F.czQuotIso : (C_ℤ F).quot ≅ C_ℤ(A/U)`, has a lifting pair over `F.cz`.  Proof: the free
  model `freeSym D` (identity idempotent, support `[0, N + 2]`) is transported along
  `czQuotIso.inv` and `nonempty_liftingPair_of_isometric_free` is applied at `N + 1`.  The
  negative `-(D ⊗ ℝ)` then has the lifting pair `P.neg`.  At every level:
  `nonempty_liftingPairAt_succ j D` (lifting pairs at level `j` are `F.LiftingPairAt j D`,
  over `F.czIter j`, of `D.map (F.czIterQuotIso j).inv`).
* (2) **Compatibility with the transitions** (H2 at higher levels): for `P : F.LiftingPair D'`,
  `P.line` has `X = (CZ.lineData A).pair P.X` and is a lifting pair over `F.cz` of
  `-(D' ⊗ ℝ)` (quotient sign `t_N = -1`, `CZ.pair_toQuot`), and
  `line_bdCls : czSubIso_*(P.line.bdCls) = tensorLine P.bdCls` (boundary sign `s_N = +1`).
  `P.lineNeg = -(P.line)` is a lifting pair of `D' ⊗ ℝ` itself with
  `lineNeg_bdCls : czSubIso_*(P.lineNeg.bdCls) = -tensorLine P.bdCls`.  Level-`j` versions:
  `LiftingPairAt.line`, `line_bdClsAt`, `lineNeg`, `lineNeg_bdClsAt`, where
  `bdClsAt = (czIterSubIso j)_* bdCls ∈ Lconc (C_ℤ^{∘j} U) N`.
* (3) **Naturality**: `LiftingPairAt.map Φ` (for `Φ : FiltrationHom F F'`) with
  `map_bdClsAt : (P.map Φ).bdClsAt = (mapIter j Φ.sub)_* P.bdClsAt`, and the line construction
  commutes with it on boundary classes (`line_map_bdClsAt`, `lineNeg_map_bdClsAt`).
* Helpers: `LineData.symIsometry` (`P ≃ Q ⇒ P ⊗ ℝ ≃ Q ⊗ ℝ`),
  `SymPoincare.HomotopyIsometry.unmapSubIncl` (isometries are reflected by full subcategory
  inclusions), `SymPoincare.map_hom_inv`/`map_inv_hom` (strict isos).

## Sign bookkeeping for module 18 (`Bdry`) and the colimit transitions

The transitions of `Lmodel B m = colim_k Lconc (B.czIter k) (m + k)` are the **unsigned**
`Lconc.tensorLine`, on the `A/U` side and on the `U` side alike (both are `Lmodel` of some
`InvCat`, so a twist on the quotient side only is not available, and a uniform constant twist
`-tensorLine` cancels).  The two line signs are `s_N = +1` (`line_bdCls`) and `t_N = -1`
(`LiftingPair.line`), so a lifting pair `P` of `D` at level `j` gives the lifting pair
`P.lineNeg` of the transition image `D ⊗ ℝ` at level `j + 1` with boundary class
`-(P.bdClsAt ⊗ ℝ)` (`lineNeg_bdClsAt`).  Hence `σ_{j+1} = s t σ_j = -σ_j`, i.e. with `σ_0 = 1`
the boundary must be normalized by `σ_j = (-1)^j` (`sgnBdClsAt = (j : ℤ).negOnePow • bdClsAt`):

  `∂ (ι_k [D]) := ι_{k+1} (σ_{k+1} • [Y])`, `Y` the boundary of any lifting pair at level `k + 1`
  of `D ⊗ ℝ` (exists by `nonempty_liftingPairAt_succ` when `0 ≤ N + 1`, `N + 1 = dim D`),

and the normalized class commutes with the transitions on the nose (`lineNeg_sgnBdClsAt`:
`P.lineNeg.sgnBdClsAt = tensorLine P.sgnBdClsAt`); independence of the choices is module 17
(L2).  For a pair `X` with boundary in `U`, `X.liftingPairAt F hU` is a level-`0` lifting pair
of `X.toQuot` with `sgnBdClsAt = [X.bdLift]` and its `lineNeg` a level-`1` lifting pair of
`X.toQuot ⊗ ℝ` with `sgnBdClsAt = [X.bdLift] ⊗ ℝ` (`liftingPairAt_lineNeg_sgnBdClsAt`), so
`∂ ι_0 [X.toQuot] = ι_1 ([X.bdLift] ⊗ ℝ) = ι_0 [X.bdLift]`: **`bsign N = 1` for all `N`**.
(Equivalently the sign could be moved into degree-dependent transitions
`(-1)^M • tensorLine` on `Lconc _ M`, which would make `σ_j = 1`; not recommended.)

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.LTheory

open CategoryTheory Category Limits Preadditive HomologicalComplex

noncomputable section

attribute [local implicit_reducible] InvCat.czIter

/-! ### Strict isomorphisms, full subcategories and the line -/

namespace SymPoincare

variable {A B : InvCat} {N : ℤ}

/-- Transport along a strict isomorphism and back is the identity. -/
@[simp]
lemma map_hom_inv (e : A ≅ B) (P : SymPoincare A.inv N) : (P.map e.hom).map e.inv = P := by
  change P.map (e.hom ≫ e.inv) = P
  rw [e.hom_inv_id]
  rfl

/-- Transport along a strict isomorphism and back is the identity. -/
@[simp]
lemma map_inv_hom (e : A ≅ B) (P : SymPoincare B.inv N) : (P.map e.inv).map e.hom = P := by
  change P.map (e.inv ≫ e.hom) = P
  rw [e.inv_hom_id]
  rfl

namespace HomotopyIsometry

/-- An isometry `e(P) ≃ Q` along a strict isomorphism `e` gives `P ≃ e⁻¹(Q)`. -/
def ofMapHom (e : A ≅ B) {P : SymPoincare A.inv N} {Q : SymPoincare B.inv N}
    (h : HomotopyIsometry (P.map e.hom) Q) : HomotopyIsometry P (Q.map e.inv) :=
  (HomotopyIsometry.ofEq' (map_hom_inv e P).symm).trans (h.map e.inv)

/-- **Isometries are reflected by the inclusion of a full subcategory.** -/
def unmapSubIncl {U : ObjectProperty A} [IsAdditiveSub U]
    {P Q : SymPoincare (A.sub U).inv N}
    (e : HomotopyIsometry (P.map (A.subIncl U)) (Q.map (A.subIncl U))) :
    HomotopyIsometry P Q where
  f := liftHom e.f
  g := liftHom e.g
  f_kar := HomologicalComplex.hom_ext _ _ fun r ↦ ObjectProperty.hom_ext _
    (congrArg (fun φ ↦ φ.f r) e.f_kar)
  g_kar := HomologicalComplex.hom_ext _ _ fun r ↦ ObjectProperty.hom_ext _
    (congrArg (fun φ ↦ φ.f r) e.g_kar)
  fg := liftHomotopy (homotopyCongr e.fg (by ext r; rfl) rfl)
  gf := liftHomotopy (homotopyCongr e.gf (by ext r; rfl) rfl)
  conj := liftHomotopy (homotopyCongr e.conj (by ext r; rfl) (by ext r; rfl))

end HomotopyIsometry

end SymPoincare

namespace LineData

variable {A B : InvCat} (L : LineData A B) {N : ℤ}

/-- **`P ⊗ ℝ` is functorial in homotopy isometries**: `P ≃ Q` gives `P ⊗ ℝ ≃ Q ⊗ ℝ`. -/
def symIsometry {P Q : SymPoincare A.inv N} (e : P.HomotopyIsometry Q) :
    (L.sym P).HomotopyIsometry (L.sym Q) where
  f := L.map e.f
  g := L.map e.g
  f_kar := by rw [sym_p, sym_p, ← map_comp, ← map_comp, e.f_kar]
  g_kar := by rw [sym_p, sym_p, ← map_comp, ← map_comp, e.g_kar]
  fg := homotopyCongr (L.htpy e.fg) (L.map_comp _ _) rfl
  gf := homotopyCongr (L.htpy e.gf) (L.map_comp _ _) rfl
  conj := homotopyCongr ((L.htpy e.conj).compLeft (L.θs N Q.C))
    (by simp only [sym_φ, assoc]; rw [θ_natural_assoc, map_comp, map_comp]) rfl

end LineData

/-! ### (1) Existence of lifting pairs after one transition -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- The free model of `D ⊗ ℝ`, transported to `C_ℤ(A)/C_ℤ(U)`, is free on `[0, N + 2]`. -/
lemma freeSym_map_p_f (D : SymPoincare F.quot.inv (N + 1)) (r : ℤ) :
    ((((CZ.lineData F.quot).freeSym D).map F.czQuotIso.inv).p.f r) = 𝟙 _ := by
  simp

theorem nonempty_liftingPair_sym (D : SymPoincare F.quot.inv (N + 1)) (hN : 0 ≤ N + 1) :
    Nonempty (F.cz.LiftingPair (((CZ.lineData F.quot).sym D).map F.czQuotIso.inv)) :=
  nonempty_liftingPair_of_isometric_free hN (fun r _ _ ↦ F.freeSym_map_p_f D r)
    (((CZ.lineData F.quot).freeSym D).map F.czQuotIso.inv).support
    ⟨((CZ.lineData F.quot).freeSymIsometry D).symm.map F.czQuotIso.inv⟩

end KaroubiFiltration

/-! ### (2) Compatibility with the transitions -/

namespace KaroubiFiltration.LiftingPair

variable {A : InvCat} {F : KaroubiFiltration A} {N : ℤ} {D' : SymPoincare F.quot.inv (N + 1)}
  (P : F.LiftingPair D')

/-- **H2 at the next level**: `X ⊗ ℝ` is a lifting pair over `C_ℤ F` of `-(D' ⊗ ℝ)`. -/
def line : F.cz.LiftingPair ((((CZ.lineData F.quot).sym D').neg).map F.czQuotIso.inv) where
  X := (CZ.lineData A).pair P.X
  mem := CZ.pair_bd_mem F P.X P.mem
  iso := SymPoincare.HomotopyIsometry.ofMapHom F.czQuotIso
    ((CZ.pair_toQuot F P.X P.mem).some.trans ((CZ.lineData F.quot).symIsometry P.iso).neg)

@[simp] lemma line_X : P.line.X = (CZ.lineData A).pair P.X := rfl

/-- The boundary of `P.line` is `P.bd ⊗ ℝ`, up to `czSubIso`. -/
def lineBdIsometry :
    P.line.bd.HomotopyIsometry (((CZ.lineData F.sub).sym P.bd).map F.czSubIso.inv) :=
  SymPoincare.HomotopyIsometry.unmapSubIncl ((CZ.lineHom F.incl).symMapIsometry P.bd)

lemma line_bdCls :
    Lconc.map F.czSubIso.hom P.line.bdCls = Lconc.tensorLine F.sub N P.bdCls := by
  rw [Lconc.map_cls, Lconc.tensorLine_cls,
    Lconc.cls_eq_of_isometry (P.lineBdIsometry.map F.czSubIso.hom), SymPoincare.map_inv_hom]

/-- `-(X ⊗ ℝ)` is a lifting pair of `D' ⊗ ℝ` itself (the transition image of `D'`). -/
def lineNeg : F.cz.LiftingPair (((CZ.lineData F.quot).sym D').map F.czQuotIso.inv) :=
  P.line.neg.ofIsometry (.ofEq' (by rw [SymPoincare.map_neg, SymPoincare.neg_neg]))

@[simp] lemma lineNeg_X : P.lineNeg.X = ((CZ.lineData A).pair P.X).neg := rfl

lemma lineNeg_bdCls :
    Lconc.map F.czSubIso.hom P.lineNeg.bdCls = -Lconc.tensorLine F.sub N P.bdCls := by
  change Lconc.map F.czSubIso.hom P.line.neg.bdCls = _
  rw [neg_bdCls, map_neg, line_bdCls]

end KaroubiFiltration.LiftingPair

/-! ### Iterates: lifting pairs at level `j` -/

namespace KaroubiFiltration

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- **A lifting pair at level `j`** of a closed `(N+1)`-complex `D` of `C_ℤ^{∘j}(A/U)`: a
lifting pair over `C_ℤ^{∘j} F` of the transport of `D` along
`F.czIterQuotIso j : (C_ℤ^{∘j} F).quot ≅ C_ℤ^{∘j}(A/U)`. -/
abbrev LiftingPairAt (j : ℕ) (D : SymPoincare (F.quot.czIter j).inv (N + 1)) :=
  (F.czIter j).LiftingPair (D.map (F.czIterQuotIso j).inv)

/-- **(L1) after one transition, at every level**: for a closed `(N+1)`-complex `D` of
`C_ℤ^{∘j}(A/U)` (any Kar complex) with `N + 1 ≥ 0`, its transition image `D ⊗ ℝ` has a lifting
pair at level `j + 1`. -/
theorem nonempty_liftingPairAt_succ (j : ℕ) (D : SymPoincare (F.quot.czIter j).inv (N + 1))
    (hN : 0 ≤ N + 1) :
    Nonempty (F.LiftingPairAt (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D)) := by
  obtain ⟨P⟩ := (F.czIter j).nonempty_liftingPair_sym (D.map (F.czIterQuotIso j).inv) hN
  exact ⟨P.ofIsometry (((CZ.lineHom (F.czIterQuotIso j).inv).symMapIsometry D).map
    (F.czIter j).czQuotIso.inv)⟩

namespace LiftingPairAt

variable {F} {j : ℕ} {D : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D)

/-- The boundary class at level `j`, in `Lconc (C_ℤ^{∘j} U) N`. -/
abbrev bdClsAt : Lconc (F.sub.czIter j) N := Lconc.map (F.czIterSubIso j).hom P.bdCls

/-- The sign-normalized boundary class `σ_j [Y] = (-1)^j [Y]` at level `j`. -/
abbrev sgnBdClsAt : Lconc (F.sub.czIter j) N := (j : ℤ).negOnePow • P.bdClsAt

/-- **Compatibility with the transitions at level `j`**: `X ⊗ ℝ` is a lifting pair at level
`j + 1` of `-(D ⊗ ℝ)`. -/
def line : F.LiftingPairAt (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D).neg :=
  (LiftingPair.line P).ofIsometry
    ((((CZ.lineHom (F.czIterQuotIso j).inv).symMapIsometry D).neg.trans
      (.ofEq' (SymPoincare.map_neg _ _).symm)).map (F.czIter j).czQuotIso.inv)

/-- The boundary of `P.line` is `P.bd ⊗ ℝ` (`s_N = +1`). -/
lemma line_bdClsAt : P.line.bdClsAt = Lconc.tensorLine (F.sub.czIter j) N P.bdClsAt := by
  change Lconc.map ((F.czIter j).czSubIso.hom ≫ CZ.map (F.czIterSubIso j).hom)
    (LiftingPair.line P).bdCls = _
  rw [Lconc.map_comp, AddMonoidHom.comp_apply, LiftingPair.line_bdCls, ← Lconc.tensorLine_map]

/-- `-(X ⊗ ℝ)` is a lifting pair at level `j + 1` of the transition image `D ⊗ ℝ`. -/
def lineNeg : F.LiftingPairAt (j + 1) ((CZ.lineData (F.quot.czIter j)).sym D) :=
  (LiftingPair.neg P.line).ofIsometry (.ofEq' (by rw [SymPoincare.map_neg, SymPoincare.neg_neg]))

/-- The boundary class of `P.lineNeg` is `-(P.bdCls ⊗ ℝ)` (`s_N t_N = -1`). -/
lemma lineNeg_bdClsAt :
    P.lineNeg.bdClsAt = -Lconc.tensorLine (F.sub.czIter j) N P.bdClsAt := by
  change Lconc.map (F.czIterSubIso (j + 1)).hom (LiftingPair.neg P.line).bdCls = _
  rw [LiftingPair.neg_bdCls, map_neg, ← P.line_bdClsAt]

/-- **The normalized boundary class commutes with the transitions**: `σ_{j+1} [∂(-(X ⊗ ℝ))] =
(σ_j [∂X]) ⊗ ℝ` for `σ_j = (-1)^j`. -/
lemma lineNeg_sgnBdClsAt :
    P.lineNeg.sgnBdClsAt = Lconc.tensorLine (F.sub.czIter j) N P.sgnBdClsAt := by
  rw [sgnBdClsAt, sgnBdClsAt, lineNeg_bdClsAt, Nat.cast_succ, Int.negOnePow_succ, Units.neg_smul,
    smul_neg, neg_neg, Units.smul_def, Units.smul_def, map_zsmul]

lemma line_sgnBdClsAt :
    P.line.sgnBdClsAt = -Lconc.tensorLine (F.sub.czIter j) N P.sgnBdClsAt := by
  rw [sgnBdClsAt, sgnBdClsAt, line_bdClsAt, Nat.cast_succ, Int.negOnePow_succ, Units.neg_smul,
    Units.smul_def, Units.smul_def, map_zsmul]

end LiftingPairAt

end KaroubiFiltration

/-! ### Level `0`: H2 -/

namespace SymPair

variable {A : InvCat} (F : KaroubiFiltration A) {N : ℤ}

/-- **H2 at level `0`**: a pair with boundary in `U` is a lifting pair at level `0` of its image
(`SymPair.liftingPair`). -/
def liftingPairAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    F.LiftingPairAt 0 (X.toQuot F hU) :=
  X.liftingPair F hU

lemma liftingPairAt_bdClsAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPairAt F hU).bdClsAt = Lconc.cls (X.bdLift F hU) := by
  change Lconc.map (𝟙 _) _ = _
  rw [Lconc.map_id]
  rfl

lemma liftingPairAt_sgnBdClsAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPairAt F hU).sgnBdClsAt = Lconc.cls (X.bdLift F hU) := by
  rw [KaroubiFiltration.LiftingPairAt.sgnBdClsAt, liftingPairAt_bdClsAt, Nat.cast_zero,
    Int.negOnePow_zero, one_smul]

/-- **H2 through one transition** (`bsign = 1`): `-(X ⊗ ℝ)` is a lifting pair at level `1` of
the transition image `X.toQuot ⊗ ℝ`, and its normalized boundary class `σ_1 [∂] = -[∂]` is
`[X.bdLift] ⊗ ℝ`, the transition image of `[X.bdLift]`. -/
lemma liftingPairAt_lineNeg_sgnBdClsAt (X : SymPair A.inv N) (hU : ∀ r, F.U (X.bd.C.X r)) :
    (X.liftingPairAt F hU).lineNeg.sgnBdClsAt =
      Lconc.tensorLine F.sub N (Lconc.cls (X.bdLift F hU)) := by
  rw [KaroubiFiltration.LiftingPairAt.lineNeg_sgnBdClsAt, liftingPairAt_sgnBdClsAt]
  rfl

end SymPair

/-! ### (3) Naturality -/

namespace KaroubiFiltration

variable {A B : InvCat} {F : KaroubiFiltration A} {F' : KaroubiFiltration B} {N : ℤ}
  (Φ : FiltrationHom F F')

lemma czIterQuotIso_inv_comp_quot (j : ℕ) :
    (F.czIterQuotIso j).inv ≫ (Φ.czIter j).quot =
      CZ.mapIter j Φ.quot ≫ (F'.czIterQuotIso j).inv := by
  rw [Iso.inv_comp_eq, ← assoc, Iso.eq_comp_inv, Φ.czIter_quot_comp_czIterQuotIso]

namespace LiftingPairAt

variable {j : ℕ} {D : SymPoincare (F.quot.czIter j).inv (N + 1)} (P : F.LiftingPairAt j D)

/-- **Naturality of lifting pairs at level `j`** under maps of filtrations. -/
def map : F'.LiftingPairAt j (D.map (CZ.mapIter j Φ.quot)) :=
  (LiftingPair.map P (Φ.czIter j)).ofIsometry (.ofEq' (by
    change D.map ((F.czIterQuotIso j).inv ≫ (Φ.czIter j).quot) =
      D.map (CZ.mapIter j Φ.quot ≫ (F'.czIterQuotIso j).inv)
    rw [czIterQuotIso_inv_comp_quot]))

lemma map_bdClsAt : (P.map Φ).bdClsAt = Lconc.map (CZ.mapIter j Φ.sub) P.bdClsAt := by
  change Lconc.map (F'.czIterSubIso j).hom (LiftingPair.map P (Φ.czIter j)).bdCls = _
  rw [LiftingPair.map_bdCls, ← AddMonoidHom.comp_apply, ← Lconc.map_comp,
    Φ.czIter_sub_comp_czIterSubIso, Lconc.map_comp, AddMonoidHom.comp_apply]

lemma map_sgnBdClsAt : (P.map Φ).sgnBdClsAt = Lconc.map (CZ.mapIter j Φ.sub) P.sgnBdClsAt := by
  rw [sgnBdClsAt, sgnBdClsAt, map_bdClsAt, Units.smul_def, Units.smul_def, map_zsmul]

/-- **Naturality of the line construction** on boundary classes. -/
lemma line_map_bdClsAt : (P.map Φ).line.bdClsAt = (P.line.map Φ).bdClsAt := by
  rw [line_bdClsAt, map_bdClsAt, map_bdClsAt, line_bdClsAt, Lconc.tensorLine_map]
  rfl

lemma lineNeg_map_bdClsAt : (P.map Φ).lineNeg.bdClsAt = (P.lineNeg.map Φ).bdClsAt := by
  rw [lineNeg_bdClsAt, map_bdClsAt, map_bdClsAt, lineNeg_bdClsAt, Lconc.tensorLine_map, map_neg]
  rfl

end LiftingPairAt

end KaroubiFiltration

end

end HSFormal.LTheory

end

end _Consolidated_006
