/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Cubical.Part01
public import HSFormal.Cubical.Part02
public import HSFormal.LTheory.Part01
public import HSFormal.LTheory.Part02
public import HSFormal.LTheory.Part03
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.UniformSpace.Equicontinuity
public import Mathlib.Topology.UniformSpace.HeineCantor

/-!
# `HSFormal.Cubical.Part03`

Consolidated from 6 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.Cubical.SeqDual
section _Consolidated_001

@[expose] public section

/-!
# Duals of controlled sequences (cubical module C2 over `𝒜_G(X)`)

The `N`-dual of a whole `ControlledSeq` (`ControlledSeq.dual` of `GridSeam`): every complex
`C i` is dualized (`BasedComplex.dual`, `δ = (-1)^N dᵀ sgn`) with the same cells and labels;
transposition does not change propagation (`prop_transpose`).  Controlled chain maps, homotopies and homotopy
equivalences dualize termwise, and Ranicki's transposition `Tφ = ε φᵀ` of a controlled
`φ : A^{N-*} → B` is controlled.

Over the prequotient `AsymptoticObject π X` with the transpose involution
(`asymptoticObjInvolution`), `dualIso` identifies `Compression.dualComplex` of `A.toComplex π`
with the complex of the dual sequence (the analogue of `MatRealization.dualIso`); it is
compatible with dual chain maps (`dualHom_toComplex`), dual homotopies
(`dualHomotopy_toHomotopy_hom`) and transposition (`transposeHom_dualityMap`).

A `ControlledSeq.SymDuality` (a controlled homotopy equivalence `A^{N-*} ≃ A` with strictly
symmetric terms, e.g. `SymDuality.ofSeq` from uniformly controlled `BasedComplex.SymDuality`s)
gives the controlled Poincaré complex of the chain model: an M1 `SymPoincare` over the
prequotient (`symPoincareObj`), in the asymptotic `InvCat` `𝒜_G(X)` (`symPoincare`), and in the
exterior quotients `ℬ_Z(X)` (`extSymPoincare`).

In `𝒜_G(X)` itself the identification is `dualIsoQuot`.  `SymDuality.ofFlip` symmetrizes a
controlled duality along a controlled flip homotopy (l. 271).

Graph types: the dual of a graph-type-`τ` family of chain maps (homotopies) is a family of type
`τ⁻¹` (`GraphHom.dual`, `GraphHtpy.dual`), compatible with `dualIso`
(`GraphHom.dualHom_toComplex`, `GraphHtpy.dualHomotopy_toHomotopy_hom`).

Compression (§9): through `dualIso`, Compression's dual near part `(π^*, σ^*)` of `nearPart` is
the inclusion/projection of the retained cells (`dualNearPart_nearPart_i/_r`, `far_dualNearPart`),
and the compressions `φ̂ = πφπ^*`, `b̂ = σ^*bσ` entering the inverse defects of Proposition 9.2 are
realized by the restricted matrices (`compress_dualityMap`, `compress_toDualMap`); `hatPhi` is
the realized based duality `π φ π^*` (`compressDuality`, `hatPhi_dualityMap`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.Compression HSFormal.LTheory
open scoped ENNReal Topology

universe u

/-! ### The transpose involution on the prequotient -/

section Inv

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) (X : Type u) [MulAction H X] [PseudoEMetricSpace X]

/-- Transpose duality on the prequotient `AsymptoticObject π X`. -/
@[simps]
def asymptoticObjInvolution : StrictInvolution (AsymptoticObject π X) where
  star := AsymptoticObject.transpose
  star_comp := AsymptoticObject.transpose_comp
  star_id _ := AsymptoticObject.transpose_id
  star_add := AsymptoticObject.transpose_add
  star_star := AsymptoticObject.transpose_transpose

end Inv

section InvQuot

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) (X : Type) [MulAction H X] [PseudoEMetricSpace X]

/-- The quotient functor `AsymptoticObject π X ⥤ 𝒜_G(X)` preserves duality. -/
def asymptoticQuotInv :
    InvFunctor (asymptoticObjInvolution π X) (asymptoticInvCat π X).inv where
  F := AsymptoticCategory.functor
  additive := AsymptoticCategory.functor_additive
  map_star _ := rfl

theorem asymptoticQuotInv_F : (asymptoticQuotInv π X).F = AsymptoticCategory.functor := rfl

end InvQuot

namespace BasedComplex

/-! ### Controlled transposes -/

section PropTendsto

variable {X : Type*} [PseudoEMetricSpace X] {C D : ℕ → BasedComplex} {a : ∀ i, (C i).X → X}
  {b : ∀ i, (D i).X → X}

theorem PropTendsto.transpose {u : ∀ i, Matrix (D i).X (C i).X ℚ} (hu : PropTendsto u a b) :
    PropTendsto (fun i ↦ (u i)ᵀ) b a := by
  simpa [PropTendsto, prop_transpose] using hu

theorem PropTendsto.diagonal (v : ∀ i, (C i).X → ℚ) :
    PropTendsto (fun i ↦ Matrix.diagonal (v i)) a a :=
  tendsto_zero_of_forall_eq_zero fun _ ↦ prop_diagonal _ _

theorem PropTendsto.sgn : PropTendsto (fun i ↦ (C i).sgn) a a := PropTendsto.diagonal _

theorem PropTendsto.eps (N : ℕ) : PropTendsto (fun i ↦ (C i).eps N) a a := PropTendsto.diagonal _

end PropTendsto

namespace ControlledSeq

variable {X : Type u} [PseudoEMetricSpace X] {A B B' : ControlledSeq X} {N : ℕ}

theorem Hom.ext_f {F F' : Hom A B} (h : ∀ i, F.f i = F'.f i) : F = F' := by
  cases F; cases F'; congr; exact funext h

/-- Transport a controlled homotopy along equalities of its endpoints. -/
def Htpy.congr {F G F' G' : Hom A B} (K : Htpy F G) (hF : F = F') (hG : G = G') : Htpy F' G' :=
  hF ▸ hG ▸ K

/-! ### The dual sequence -/

/-- All complexes of the sequence have dimension `≤ N`. -/
abbrev DimLE (A : ControlledSeq X) (N : ℕ) : Prop := ∀ i, (A.C i).DimLE N

/-! The `N`-dual sequence `A.dual N hN` (the dual complexes `C_i^{N-*}` with the same cells and
labels) is `ControlledSeq.dual` of `HSFormal.Cubical.GridSeam`; `hN : A.DimLE N` is its
hypothesis `∀ i, (A.C i).DimLE N`. -/

@[simp] theorem dual_C (hN : A.DimLE N) (i : ℕ) : (A.dual N hN).C i = (A.C i).dual N (hN i) := rfl

@[simp] theorem dual_label (hN : A.DimLE N) : (A.dual N hN).label = A.label := rfl

theorem dimLE_dual (hN : A.DimLE N) : (A.dual N hN).DimLE N :=
  fun i ↦ BasedComplex.dimLE_dual (hN i)

/-- The dual of a controlled chain map, by transposition. -/
@[simps]
def Hom.dual (F : Hom A B) (N : ℕ) (hA : A.DimLE N) (hB : B.DimLE N) :
    Hom (B.dual N hB) (A.dual N hA) :=
  ⟨fun i ↦ (F.f i).dual N (hA i) (hB i), PropTendsto.transpose F.tendsto⟩

theorem Hom.dual_comp (G : Hom B B') (F : Hom A B) (hA : A.DimLE N) (hB : B.DimLE N)
    (hB' : B'.DimLE N) : (G.comp F).dual N hA hB' = (F.dual N hA hB).comp (G.dual N hB hB') :=
  Hom.ext_f fun _ ↦ BasedComplex.Hom.dual_comp _ _ _ _ _

theorem Hom.dual_id (hA : A.DimLE N) : (Hom.id A).dual N hA hA = Hom.id (A.dual N hA) :=
  Hom.ext_f fun _ ↦ BasedComplex.Hom.dual_id _

/-- The dual of a controlled homotopy, `K = -(-1)^N Hᵀ sgn` termwise. -/
@[simps]
def Htpy.dual {F G : Hom A B} (K : Htpy F G) (hA : A.DimLE N) (hB : B.DimLE N) :
    Htpy (F.dual N hA hB) (G.dual N hA hB) :=
  ⟨fun i ↦ (K.h i).dual (hA i) (hB i), (K.tendsto.transpose.mul PropTendsto.sgn).smul _⟩

/-- The dual of a controlled homotopy equivalence. -/
def HtpyEquiv.dual (e : HtpyEquiv A B) (hA : A.DimLE N) (hB : B.DimLE N) :
    HtpyEquiv (B.dual N hB) (A.dual N hA) where
  hom := e.hom.dual N hA hB
  inv := e.inv.dual N hB hA
  homInv := (e.invHom.dual hB hB).congr (Hom.dual_comp _ _ _ _ _) (Hom.dual_id _)
  invHom := (e.homInv.dual hA hA).congr (Hom.dual_comp _ _ _ _ _) (Hom.dual_id _)

/-- Ranicki's transposition `Tφ = ε φᵀ : B^{N-*} → A` of a controlled `φ : A^{N-*} → B`. -/
@[simps]
def transpose (hA : A.DimLE N) (hB : B.DimLE N) (φ : Hom (A.dual N hA) B) :
    Hom (B.dual N hB) A :=
  ⟨fun i ↦ BasedComplex.transpose (hA i) (hB i) (φ.f i),
    (PropTendsto.eps N).mul (PropTendsto.transpose φ.tendsto)⟩

@[simp]
theorem transpose_transpose (hA : A.DimLE N) (hB : B.DimLE N) (φ : Hom (A.dual N hA) B) :
    transpose hB hA (transpose hA hB φ) = φ :=
  Hom.ext_f fun _ ↦ BasedComplex.transpose_transpose _ _ _

/-- Termwise strict symmetry `Tφ = φ`. -/
def IsSymm (hN : A.DimLE N) (φ : Hom (A.dual N hN) A) : Prop :=
  ∀ i, BasedComplex.IsSymm (hN i) (φ.f i)

theorem isSymm_iff_transpose_eq (hN : A.DimLE N) (φ : Hom (A.dual N hN) A) :
    IsSymm hN φ ↔ transpose hN hN φ = φ :=
  ⟨fun h ↦ Hom.ext_f h, fun h i ↦ congrArg (fun F : Hom _ _ ↦ F.f i) h⟩

/-! ### `dualComplex` of the realization is the realization of the dual -/

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} [MulAction H X] [IsIsometricSMul H X]

theorem hom_eq_of_block {u v : ∀ i, Matrix (B.C i).X (A.C i).X ℚ} (hu hv) {r r' : ℤ}
    (h : ∀ i κ σ, ((A.C i).deg σ : ℤ) = r → ((B.C i).deg κ : ℤ) = r' → u i κ σ = v i κ σ) :
    hom π u hu r r' = hom π v hv r r' :=
  AsymptoticObject.hom_ext fun i ↦ by
    rw [hom_val, hom_val]
    congr 1
    ext k' k
    exact h i _ _ ((cellEquiv (A.C i) r).symm k).2 ((cellEquiv (B.C i) r').symm k').2

theorem transpose_hom (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu) (r r' : ℤ) :
    AsymptoticObject.transpose (hom π u hu r r') =
      hom π (fun i ↦ (u i)ᵀ) (PropTendsto.transpose hu) r' r :=
  AsymptoticObject.hom_ext fun i ↦ by
    rw [AsymptoticObject.transpose_val, hom_val, hom_val, sheet_transpose, inv_one]
    rfl

theorem smul_hom (c : ℚ) (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu) (r r' : ℤ) :
    c • hom π u hu r r' = hom π (fun i ↦ c • u i) (hu.smul c) r r' :=
  AsymptoticObject.hom_ext fun i ↦ by
    rw [AsymptoticObject.smul_val, hom_val, hom_val, ← sheet_smul]
    rfl

theorem units_smul_hom (c : ℤˣ) (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu) (r r' : ℤ) :
    c • hom π u hu r r' = hom π (fun i ↦ (((c : ℤ) : ℚ)) • u i) (hu.smul _) r r' := by
  rw [Units.smul_def, ← Int.cast_smul_eq_zsmul ℚ, smul_hom]

theorem eqToHom_toComplex_X (A : ControlledSeq X) {a b : ℤ} (h : a = b) :
    eqToHom (congrArg (A.toComplex π).X h) =
      hom (A := A) (B := A) π (fun _ ↦ 1) PropTendsto.one a b := by
  subst h
  rw [eqToHom_refl, hom_one]

theorem Hom.toComplex_congr {F F' : Hom A B} (h : ∀ i, (F.f i).f = (F'.f i).f) :
    F.toComplex π = F'.toComplex π := by
  ext r
  exact hom_congr (funext h) F.tendsto F'.tendsto r r

theorem eq_of_one_ne_zero {α : Type*} [DecidableEq α] {κ σ : α}
    (h : (1 : Matrix α α ℚ) κ σ ≠ 0) : κ = σ := by
  by_contra h'; exact h (one_apply_ne h')

/-- The cells of `A^{N-*}` in degree `r` are the `(N - r)`-cells of `A`. -/
theorem deg_dual_iff (hN : A.DimLE N) {i : ℕ} (σ : (A.C i).X) {r : ℤ} :
    ((A.C i).deg σ : ℤ) = N - r ↔ (((A.dual N hN).C i).deg σ : ℤ) = r := by
  have := hN i σ
  change _ ↔ ((N - (A.C i).deg σ : ℕ) : ℤ) = r
  omega

variable (π) in
/-- **`dualComplex` of the realization is the realization of the dual sequence**: the identity
on cells, `A.obj (N - r) ≅ (A.dual N).obj r`; the signs `δ_r = (-1)^r d^*` agree. -/
def dualIso (A : ControlledSeq X) (N : ℕ) (hN : A.DimLE N) :
    dualComplex (asymptoticObjInvolution π X) N (A.toComplex π) ≅ (A.dual N hN).toComplex π :=
  HomologicalComplex.Hom.isoOfComponents
    (fun r ↦
      { hom := hom (A := A) (B := A.dual N hN) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
          PropTendsto.one (N - r) r
        inv := hom (A := A.dual N hN) (B := A) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
          PropTendsto.one r (N - r)
        hom_inv_id := by
          erw [hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
            obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hN κ).mp hσ]
          exact (hom_congr (funext fun _ ↦ Matrix.one_mul _) _ _ _ _).trans hom_one
        inv_hom_id := by
          erw [hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
            obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hN κ).mpr hσ]
          exact (hom_congr (funext fun _ ↦ Matrix.one_mul _) _ _ _ _).trans hom_one })
    (fun r r' h ↦ by
      change r' + 1 = r at h
      change hom (A := A) (B := A.dual N hN) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
          PropTendsto.one (N - r) r ≫ hom π _ (A.dual N hN).tendsto_d r r' =
        (r.negOnePow • AsymptoticObject.transpose (hom π _ A.tendsto_d (N - r') (N - r))) ≫
          hom (A := A) (B := A.dual N hN) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
            PropTendsto.one (N - r') r'
      erw [transpose_hom, units_smul_hom, hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
          obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hN κ).mp hσ,
        hom_comp _ _ _ _ fun i κ σ h hσ ↦ ?_]
      · refine hom_eq_of_block _ _ fun i κ σ hσ hκ ↦ ?_
        have hle := hN i σ
        rw [Matrix.mul_one, Matrix.one_mul]
        change ((A.C i).dual N (hN i)).d κ σ = _
        rw [dual_d_apply, Matrix.smul_apply, transpose_apply,
          MatRealization.negOnePow_cast_eq (k := (A.C i).deg σ) (by omega), smul_eq_mul,
          mul_assoc]
      · rw [Matrix.smul_apply, transpose_apply] at h
        have := (A.C i).d_deg σ κ (right_ne_zero_of_mul h)
        omega)

theorem dualIso_hom_f (A : ControlledSeq X) (N : ℕ) (hN : A.DimLE N) (r : ℤ) :
    (dualIso π A N hN).hom.f r =
      hom (A := A) (B := A.dual N hN) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
        PropTendsto.one (N - r) r := rfl

theorem dualIso_inv_f (A : ControlledSeq X) (N : ℕ) (hN : A.DimLE N) (r : ℤ) :
    (dualIso π A N hN).inv.f r =
      hom (A := A.dual N hN) (B := A) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
        PropTendsto.one r (N - r) := rfl

theorem Htpy.toHomotopy_hom {F G : Hom A B} (K : Htpy F G) (r r' : ℤ) :
    (K.toHomotopy π).hom r r' = hom π (fun i ↦ (K.h i).h) K.tendsto r r' := rfl

set_option maxHeartbeats 1000000 in
/-- `dualIso` is compatible with dual chain maps: `(F)^{N-*} = F^{N-*}` under the
identifications. -/
theorem dualHom_toComplex (F : Hom A B) (N : ℕ) (hA : A.DimLE N) (hB : B.DimLE N) :
    dualHom (asymptoticObjInvolution π X) N (F.toComplex π) =
      (dualIso π B N hB).hom ≫ (F.dual N hA hB).toComplex π ≫ (dualIso π A N hA).inv := by
  ext r
  simp only [HomologicalComplex.comp_f, dualHom_f, asymptoticObjInvolution_star, Hom.toComplex_f,
    dualIso_hom_f, dualIso_inv_f, transpose_hom]
  erw [hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      exact (((F.f i).dual N (hA i) (hB i)).deg0 κ σ h).trans ((add_zero _).trans hσ),
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hB κ).mp hσ]
  exact hom_congr (funext fun i ↦ by simp) _ _ _ _

set_option maxHeartbeats 1000000 in
/-- `dualIso` is compatible with dual homotopies: Compression's `K_r = (-1)^{r+1} T^*` is the
realization of the based dual homotopy `-(-1)^N Tᵀ sgn`. -/
theorem dualHomotopy_toHomotopy_hom {F G : Hom A B} (K : Htpy F G) (hA : A.DimLE N)
    (hB : B.DimLE N) (r r' : ℤ) :
    (dualHomotopy (asymptoticObjInvolution π X) N (K.toHomotopy π)).hom r r' =
      (dualIso π B N hB).hom.f r ≫ ((K.dual hA hB).toHomotopy π).hom r r' ≫
        (dualIso π A N hA).inv.f r' := by
  by_cases hr : r + 1 = r'
  swap
  · have h₁ := (dualHomotopy (asymptoticObjInvolution π X) N (K.toHomotopy π)).zero r r'
      (by simpa using hr)
    have h₂ := ((K.dual hA hB).toHomotopy π).zero r r' (by simpa using hr)
    rw [h₁, h₂, zero_comp, comp_zero]
  subst hr
  simp only [dualHomotopy_hom, Htpy.toHomotopy_hom, asymptoticObjInvolution_star, transpose_hom,
    dualIso_hom_f, dualIso_inv_f]
  erw [units_smul_hom, hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      exact (((K.h i).dual (hA i) (hB i)).deg1 κ σ h).trans (congrArg (· + 1) hσ),
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hB κ).mp hσ]
  refine hom_eq_of_block _ _ fun i κ σ hσ hκ ↦ ?_
  simp only [Matrix.mul_one, Matrix.one_mul, Htpy.dual_h, BasedComplex.Htpy.dual, Matrix.smul_apply,
    transpose_apply, sgn, mul_diagonal, smul_eq_mul]
  rw [Int.negOnePow_succ, Units.val_neg, Int.cast_neg,
    MatRealization.negOnePow_cast_eq (k := (B.C i).deg σ) hσ]
  ring

variable (π) in
/-- The realized duality map `φ : (A)^{N-*} → B` of a controlled `φ : A^{N-*} → B`. -/
def dualityMap (hA : A.DimLE N) (φ : Hom (A.dual N hA) B) :
    dualComplex (asymptoticObjInvolution π X) N (A.toComplex π) ⟶ B.toComplex π :=
  (dualIso π A N hA).hom ≫ φ.toComplex π

theorem dualityMap_f (hA : A.DimLE N) (φ : Hom (A.dual N hA) B) (r : ℤ) :
    (dualityMap π hA φ).f r = hom (A := A) (B := B) π (fun i ↦ (φ.f i).f) φ.tendsto (N - r) r := by
  erw [dualityMap, HomologicalComplex.comp_f, dualIso_hom_f, Hom.toComplex_f,
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hA κ).mp hσ]
  exact hom_congr (funext fun _ ↦ Matrix.mul_one _) _ _ _ _

/-- **The chain-level transpose**: Ranicki's `Tφ = φ^{N-*} ε` of the realized duality map is the
realization of the based transpose `ε φᵀ`. -/
theorem transposeHom_dualityMap (hA : A.DimLE N) (hB : B.DimLE N) (φ : Hom (A.dual N hA) B) :
    transposeHom (asymptoticObjInvolution π X) N (dualityMap π hA φ) =
      dualityMap π hB (transpose hA hB φ) := by
  ext r
  erw [transposeHom_f, dualityMap_f, dualityMap_f, asymptoticObjInvolution_star, transpose_hom,
    eqToHom_toComplex_X A (sub_sub_cancel (N : ℤ) r), hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      have h₁ := (φ.f i).deg0 σ κ h
      have h₂ := hA i κ
      change (((A.C i).deg κ : ℕ) : ℤ) = N - (N - r)
      change ((B.C i).deg σ : ℤ) = ((N - (A.C i).deg κ : ℕ) : ℤ) + 0 at h₁
      omega, units_smul_hom]
  refine hom_eq_of_block _ _ fun i κ σ hσ hκ ↦ ?_
  have hle := hA i κ
  have hc : (((r * (N - r)).negOnePow : ℤˣ) : ℤ) =
      (((((A.C i).deg κ * (N - (A.C i).deg κ) : ℕ) : ℤ).negOnePow : ℤˣ) : ℤ) := by
    congr 2; push_cast [Nat.cast_sub hle]; rw [hκ]
  simp only [Matrix.smul_apply, Matrix.one_mul, transpose_apply, smul_eq_mul, hc,
    Int.cast_negOnePow_natCast, transpose_f, BasedComplex.transpose_f_apply,
    ← eps_eq_neg_one_pow (A.C i) (hA i)]

/-- Based strict symmetry gives Ranicki's strict symmetry of the realized duality map. -/
theorem isStrictSymm_dualityMap {hN : A.DimLE N} {φ : Hom (A.dual N hN) A} (h : IsSymm hN φ) :
    IsStrictSymm (asymptoticObjInvolution π X) N (dualityMap π hN φ) := by
  rw [IsStrictSymm, transposeHom_dualityMap, (isSymm_iff_transpose_eq hN φ).mp h]

end Asymptotic

section AsymptoticQuot

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {Y : Type} [MulAction H Y] [PseudoEMetricSpace Y] [IsIsometricSMul H Y]

/-- `dualIso` in the asymptotic category `𝒜_G(Y)`, for the transpose involution of
`asymptoticInvCat`. -/
def dualIsoQuot (A : ControlledSeq Y) (N : ℕ) (hN : A.DimLE N) :
    dualComplex (asymptoticInvCat π Y).inv N ((asymptoticQuotInv π Y).mapC (A.toComplex π)) ≅
      (asymptoticQuotInv π Y).mapC ((A.dual N hN).toComplex π) :=
  ((asymptoticQuotInv π Y).mapDualIso N (A.toComplex π)).symm ≪≫
    ((asymptoticQuotInv π Y).F.mapHomologicalComplex _).mapIso (dualIso π A N hN)

theorem dualIsoQuot_hom_f (A : ControlledSeq Y) (N : ℕ) (hN : A.DimLE N) (r : ℤ) :
    (dualIsoQuot π A N hN).hom.f r =
      AsymptoticCategory.functor.map ((dualIso π A N hN).hom.f r) := by
  simp [dualIsoQuot, asymptoticQuotInv_F]
  erw [Iso.trans_hom, HomologicalComplex.comp_f, Iso.symm_hom, InvFunctor.mapDualIso_inv_f,
    Category.id_comp]
  rfl

end AsymptoticQuot

/-! ### Controlled symmetric dualities and the controlled Poincaré complex -/

/-- A controlled `N`-dimensional strictly symmetric duality: a controlled homotopy equivalence
`A^{N-*} ≃ A` whose terms `φ_i` are strictly symmetric. -/
structure SymDuality (A : ControlledSeq X) (N : ℕ) (hN : A.DimLE N) extends
    ControlledSeq.HtpyEquiv (A.dual N hN) A where
  symm : IsSymm hN hom

namespace SymDuality

variable {hN : A.DimLE N}

/-- Uniformly controlled termwise symmetric dualities: the duality maps `φ_i`, their inverses
and both homotopies have propagation tending to zero. -/
def ofSeq (Φ : ∀ i, BasedComplex.SymDuality (A.C i) N (hN i))
    (hφ : PropTendsto (fun i ↦ (Φ i).hom.f) A.label A.label)
    (hψ : PropTendsto (fun i ↦ (Φ i).inv.f) A.label A.label)
    (h₁ : PropTendsto (fun i ↦ (Φ i).homInv.h) A.label A.label)
    (h₂ : PropTendsto (fun i ↦ (Φ i).invHom.h) A.label A.label) : A.SymDuality N hN where
  hom := ⟨fun i ↦ (Φ i).hom, hφ⟩
  inv := ⟨fun i ↦ (Φ i).inv, hψ⟩
  homInv := ⟨fun i ↦ (Φ i).homInv, h₁⟩
  invHom := ⟨fun i ↦ (Φ i).invHom, h₂⟩
  symm i := (Φ i).symm

/-- **Controlled symmetrization** (l. 271): a controlled duality equivalence `φ₀` with a
controlled flip homotopy `U : φ₀ ≃ Tφ₀` gives the controlled symmetric duality
`(φ₀ + Tφ₀)/2`, with the same inverse (termwise `BasedComplex.SymDuality.ofFlip`). -/
def ofFlip (e : ControlledSeq.HtpyEquiv (A.dual N hN) A)
    (U : Htpy e.hom (transpose hN hN e.hom)) : A.SymDuality N hN :=
  ofSeq (fun i ↦ BasedComplex.SymDuality.ofFlip ⟨e.hom.f i, e.inv.f i, e.homInv.h i, e.invHom.h i⟩
      (U.h i))
    ((e.hom.tendsto.add (transpose hN hN e.hom).tendsto).smul (1 / 2)) e.inv.tendsto
    ((e.inv.tendsto.mul (U.tendsto.smul (1 / 2)).neg).add e.homInv.tendsto)
    (((U.tendsto.smul (1 / 2)).neg.mul e.inv.tendsto).add e.invHom.tendsto)

theorem ofFlip_hom_f (e : ControlledSeq.HtpyEquiv (A.dual N hN) A)
    (U : Htpy e.hom (transpose hN hN e.hom)) (i : ℕ) :
    (ofFlip e U).hom.f i = sym (hN i) (e.hom.f i) := rfl

theorem ofFlip_inv (e : ControlledSeq.HtpyEquiv (A.dual N hN) A)
    (U : Htpy e.hom (transpose hN hN e.hom)) : (ofFlip e U).inv = e.inv := rfl

/-- The `i`-th term as a based symmetric duality. -/
def term (P : A.SymDuality N hN) (i : ℕ) : BasedComplex.SymDuality (A.C i) N (hN i) where
  hom := P.hom.f i
  inv := P.inv.f i
  homInv := P.homInv.h i
  invHom := P.invHom.h i
  symm := P.symm i

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

/-- The complex of a sequence of dimension `≤ N` is concentrated in `[0, N]`. -/
theorem supportedIn_id (hN : A.DimLE N) :
    SupportedIn (𝟙 (A.toComplex π)) 0 N := fun r hr ↦ by
  rw [HomologicalComplex.id_f]
  change 𝟙 (A.obj π r) = 0
  rw [← hom_one (A := A) (π := π) (r := r)]
  refine hom_eq_zero _ _ fun i κ σ hσ _ ↦ ?_
  have := hN i σ
  omega

/-- **The controlled Poincaré complex of a chain model** over the prequotient: `(A, φ)` with
`φ = (φ_i)` realized through `dualIso`, as an M1 strictly symmetric Poincaré complex. -/
@[reducible] def symPoincareObj (P : A.SymDuality N hN) : SymPoincare (asymptoticObjInvolution π X) N where
  C := A.toComplex π
  p := 𝟙 _
  p_idem := by simp
  support := supportedIn_id π hN
  φ := dualityMap π hN P.hom
  φ_kar := by simp
  symm := isStrictSymm_dualityMap P.symm
  poincare := by
    refine ⟨P.inv.toComplex π ≫ (dualIso π A N hN).inv, by simp, ⟨?_⟩, ⟨?_⟩⟩
    · refine homotopyCongr (P.invHom.toHomotopy π) ?_ (Hom.toComplex_id A)
      rw [Hom.toComplex_comp]; simp [dualityMap]
    · refine homotopyCongr (((P.homInv.toHomotopy π).compRight (dualIso π A N hN).inv).compLeft
        (dualIso π A N hN).hom) ?_ ?_
      · rw [Hom.toComplex_comp]; simp [dualityMap]
      · simp [Hom.toComplex_id]

theorem symPoincareObj_C (P : A.SymDuality N hN) : (P.symPoincareObj π).C = A.toComplex π := rfl

theorem symPoincareObj_φ (P : A.SymDuality N hN) :
    (P.symPoincareObj π).φ = dualityMap π hN P.hom := rfl

end Asymptotic

section InvCat

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {Y : Type} [MulAction H Y] [PseudoEMetricSpace Y] [IsIsometricSMul H Y]
  {A : ControlledSeq Y} {hN : A.DimLE N}

/-- The controlled Poincaré complex of a chain model in the asymptotic `InvCat` `𝒜_G(Y)`. -/
def symPoincare (P : A.SymDuality N hN) : SymPoincare (asymptoticInvCat π Y).inv N :=
  (P.symPoincareObj π).map (asymptoticQuotInv π Y)

theorem symPoincare_C (P : A.SymDuality N hN) :
    (P.symPoincare π).C =
      (AsymptoticCategory.functor.mapHomologicalComplex _).obj (A.toComplex π) := rfl

/-- Its image in the exterior quotient `ℬ_Z(Y) = 𝒜_G(Y)/𝒜_Z(Y)`. -/
def extSymPoincare (Z : Set Y) (P : A.SymDuality N hN) :
    SymPoincare (exteriorInvCat π Z).inv N :=
  (P.symPoincare π).map (supportKaroubiFiltration π Z).proj

end InvCat

end SymDuality

/-! ### Graph types under duality -/

section Graph

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] {π : ∀ i, G i →* H}
  [MulAction H X] [IsIsometricSMul H X] {J : ℕ → Type*} {τ : ∀ i, J i → G i}

/-- **Duality inverts graph types**: the termwise duals `a_j^{N-*} = a_jᵀ` of a family of chain
maps of uniform graph type `τ` form a family of type `τ⁻¹`. -/
@[simps]
def GraphHom.dual (F : GraphHom π τ A B) (N : ℕ) (hA : A.DimLE N) (hB : B.DimLE N) :
    GraphHom π (fun i j ↦ (τ i j)⁻¹) (B.dual N hB) (A.dual N hA) :=
  ⟨fun i j ↦ (F.f i j).dual N (hA i) (hB i), by simpa using F.tendsto.transpose⟩

/-- The duals of a family of homotopies of type `τ`, of type `τ⁻¹`. -/
@[simps]
def GraphHtpy.dual {F F' : GraphHom π τ A B} (K : GraphHtpy π F F') (hA : A.DimLE N)
    (hB : B.DimLE N) : GraphHtpy π (F.dual N hA hB) (F'.dual N hA hB) :=
  ⟨fun i j ↦ (K.h i j).dual (hA i) (hB i),
    ((K.tendsto.transpose.mul_right (PropTendsto.sgn.on fun _ _ ↦ True)
      (Eventually.of_forall fun _ _ _ _ _ ↦ trivial)).smul fun _ _ ↦ -(-1 : ℚ) ^ N).congr
      (funext₂ fun _ _ ↦ (map_inv _ _).symm) rfl⟩

variable [∀ i, Fintype (G i)] [∀ i, Fintype (J i)]

set_option maxHeartbeats 1000000 in
/-- `dualIso` turns the dual `∑_j (a_j ⊗ R_{τ_j⁻¹})^* ` of a shifted sum into the shifted sum
`∑_j a_j^{N-*} ⊗ R_{τ_j}` of the duals, of types `τ⁻¹`. -/
theorem GraphHom.dualHom_toComplex (F : GraphHom π τ A B) (hA : A.DimLE N) (hB : B.DimLE N) :
    dualHom (asymptoticObjInvolution π X) N (F.toComplex π) =
      (dualIso π B N hB).hom ≫ (F.dual N hA hB).toComplex π ≫ (dualIso π A N hA).inv := by
  ext r
  simp only [HomologicalComplex.comp_f, dualHom_f, asymptoticObjInvolution_star,
    GraphHom.toComplex_f, dualIso_hom_f, dualIso_inv_f, transpose_graphHom]
  erw [graphHom_comp_hom _ _ _ fun i j κ σ h hσ ↦ by
      exact (((F.f i j).dual N (hA i) (hB i)).deg0 κ σ h).trans ((add_zero _).trans hσ),
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hB κ).mp hσ]
  exact graphHom_congr rfl (funext₂ fun i j ↦ by simp) _ _ _ _

set_option maxHeartbeats 1000000 in
/-- `dualIso` turns Compression's dual of a shifted homotopy family into the shifted sum of the
based dual homotopies. -/
theorem GraphHtpy.dualHomotopy_toHomotopy_hom {F F' : GraphHom π τ A B} (K : GraphHtpy π F F')
    (hA : A.DimLE N) (hB : B.DimLE N) (r r' : ℤ) :
    (dualHomotopy (asymptoticObjInvolution π X) N K.toHomotopy).hom r r' =
      (dualIso π B N hB).hom.f r ≫ (K.dual hA hB).toHomotopy.hom r r' ≫
        (dualIso π A N hA).inv.f r' := by
  by_cases hr : r + 1 = r'
  swap
  · have h₁ := (dualHomotopy (asymptoticObjInvolution π X) N K.toHomotopy).zero r r'
      (by simpa using hr)
    have h₂ := (K.dual hA hB).toHomotopy.zero r r' (by simpa using hr)
    rw [h₁, h₂, zero_comp, comp_zero]
  subst hr
  change (r + 1).negOnePow • AsymptoticObject.transpose (graphHom π τ (fun i j ↦ (K.h i j).h)
      K.tendsto (N - (r + 1)) (N - r)) =
    hom (A := B) (B := B.dual N hB) π (fun i ↦ (1 : Matrix (B.C i).X (B.C i).X ℚ))
        PropTendsto.one (N - r) r ≫
      graphHom π (fun i j ↦ (τ i j)⁻¹) (fun i j ↦ ((K.dual hA hB).h i j).h) (K.dual hA hB).tendsto
        r (r + 1) ≫
      hom (A := A.dual N hA) (B := A) π (fun i ↦ (1 : Matrix (A.C i).X (A.C i).X ℚ))
        PropTendsto.one (r + 1) (N - (r + 1))
  erw [transpose_graphHom, Units.smul_def, ← Int.cast_smul_eq_zsmul ℚ, graphHom_smul,
    graphHom_comp_hom _ _ _ fun i j κ σ h hσ ↦ by
      exact (((K.h i j).dual (hA i) (hB i)).deg1 κ σ h).trans (congrArg (· + 1) hσ),
    hom_comp_graphHom _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; exact (deg_dual_iff hB κ).mp hσ]
  refine graphHom_eq_of_blockMat _ _ fun i j ↦ ?_
  ext k' k
  have hσ : ((B.C i).deg ((cellEquiv (B.C i) (N - r)).symm k).1 : ℤ) = N - r :=
    ((cellEquiv (B.C i) (N - r)).symm k).2
  simp only [blockMat, submatrix_apply, Matrix.mul_one, Matrix.one_mul, GraphHtpy.dual_h,
    BasedComplex.Htpy.dual, Matrix.smul_apply, transpose_apply, sgn, mul_diagonal, smul_eq_mul]
  rw [Int.negOnePow_succ, Units.val_neg, Int.cast_neg,
    MatRealization.negOnePow_cast_eq (k := (B.C i).deg _) hσ]
  ring

end Graph

/-! ### Compression through the dual near part: `φ̂` and `b̂` -/

section Compress

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} [MulAction H X] [IsIsometricSMul H X]

variable (π) in
/-- The realized map `A → B^{N-*}` of a controlled `ψ : A → B^{N-*}` (e.g. the inverse `b` of a
duality). -/
def toDualMap (hB : B.DimLE N) (ψ : Hom A (B.dual N hB)) :
    A.toComplex π ⟶ dualComplex (asymptoticObjInvolution π X) N (B.toComplex π) :=
  ψ.toComplex π ≫ (dualIso π B N hB).inv

theorem toDualMap_f (hB : B.DimLE N) (ψ : Hom A (B.dual N hB)) (r : ℤ) :
    (toDualMap π hB ψ).f r = hom (A := A) (B := B) π (fun i ↦ (ψ.f i).f) ψ.tendsto r (N - r) := by
  erw [toDualMap, HomologicalComplex.comp_f, dualIso_inv_f, Hom.toComplex_f,
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by exact ((ψ.f i).deg0 κ σ h).trans ((add_zero _).trans hσ)]
  exact hom_congr (funext fun _ ↦ Matrix.one_mul _) _ _ _ _

variable {D D' : ControlledSeq X} {far : ∀ i, (D.C i).X → Prop} {far' : ∀ i, (D'.C i).X → Prop}
  [∀ i, DecidablePred (far i)] [∀ i, DecidablePred (far' i)]
  {hfar : ∀ i, (D.C i).IsSub (far i)} {hfar' : ∀ i, (D'.C i).IsSub (far' i)}

theorem dimLE_quot (hD : D.DimLE N) : (D.quot far hfar).DimLE N := fun i σ ↦ hD i σ.1

/-- Restrictions of controlled matrices to the retained cells are controlled. -/
theorem PropTendsto.quot {u : ∀ i, Matrix (D'.C i).X (D.C i).X ℚ}
    (hu : PropTendsto u D.label D'.label) :
    PropTendsto (fun i ↦ (u i).submatrix Subtype.val Subtype.val) (D.quot far hfar).label
      (D'.quot far' hfar').label :=
  tendsto_zero_of_le hu fun _ ↦ prop_submatrix_le _ _

theorem nearProj_transpose {α : Type*} [DecidableEq α] (P : α → Prop) :
    (nearProj P)ᵀ = nearIncl P := by
  ext ρ σ; simp [nearProj, nearIncl]

theorem nearIncl_transpose {α : Type*} [DecidableEq α] (P : α → Prop) :
    (nearIncl P)ᵀ = nearProj P := by
  rw [← nearProj_transpose, Matrix.transpose_transpose]

/-- The section `π^*` of the dual near part is the inclusion of the retained cells. -/
theorem dualNearPart_nearPart_i (r : ℤ) :
    (dualNearPart (asymptoticObjInvolution π X) N (nearPart π D far hfar) r).i =
      hom (A := D.quot far hfar) (B := D) π (fun i ↦ nearIncl fun σ ↦ ¬far i σ)
        (tendsto_nearIncl D far hfar) (N - r) (N - r) := by
  erw [Compression.dualNearPart_i, nearPart_r, asymptoticObjInvolution_star, transpose_hom]
  exact hom_congr (funext fun _ ↦ nearProj_transpose _) _ _ _ _

/-- The retraction `σ^*` of the dual near part is the projection onto the retained cells. -/
theorem dualNearPart_nearPart_r (r : ℤ) :
    (dualNearPart (asymptoticObjInvolution π X) N (nearPart π D far hfar) r).r =
      hom (A := D) (B := D.quot far hfar) π (fun i ↦ nearProj fun σ ↦ ¬far i σ)
        (D.toQuot far hfar).tendsto (N - r) (N - r) := by
  erw [Compression.dualNearPart_r, nearPart_i, asymptoticObjInvolution_star, transpose_hom]
  exact hom_congr (funext fun _ ↦ nearIncl_transpose _) _ _ _ _

/-- The far projection `P^*` of the dual near part is the diagonal projection onto the far
cells, in degree `N - r`. -/
theorem far_dualNearPart (r : ℤ) :
    Compression.far (dualNearPart (asymptoticObjInvolution π X) N (nearPart π D far hfar) r) =
      hom π (fun i ↦ farProj (far i)) (tendsto_farProj D far) (N - r) (N - r) := by
  rw [dualNearPart, far_starRetract, far_nearPart, asymptoticObjInvolution_star, transpose_hom]
  refine hom_congr (funext fun i ↦ ?_) _ _ _ _
  ext a b
  simp only [transpose_apply, farProj, Matrix.diagonal, Matrix.of_apply]
  by_cases h : a = b
  · subst h; rfl
  · rw [ite_eq_right h, ite_eq_right (Ne.symm h)]

/-- **`φ̂ = π φ π^*` is the restricted matrix**: the compression through the dual near part of the
realized duality map of `φ : D^{N-*} → D'` is realized by `φ` on the retained cells. -/
theorem compress_dualityMap (hD : D.DimLE N) (φ : Hom (D.dual N hD) D') (r : ℤ) :
    Compression.compress (dualNearPart (asymptoticObjInvolution π X) N (nearPart π D far hfar) r)
        (nearPart π D' far' hfar' r) ((dualityMap π hD φ).f r) =
      hom (A := D.quot far hfar) (B := D'.quot far' hfar') π
        (fun i ↦ (φ.f i).f.submatrix Subtype.val Subtype.val)
        (PropTendsto.quot (D := D) (D' := D') (hfar := hfar) (hfar' := hfar') φ.tendsto)
        (N - r) r := by
  erw [Compression.compress, dualNearPart_nearPart_i, dualityMap_f, nearPart_r,
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      exact ((φ.f i).deg0 κ σ h).trans ((add_zero _).trans ((deg_dual_iff hD σ).mp hσ)),
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by obtain rfl := nearIncl_ne_zero h; exact hσ]
  exact hom_congr (funext fun _ ↦ nearProj_mul_mul_nearIncl _) _ _ _ _

/-- **`b̂ = σ^* b σ` is the restricted matrix**: the compression into the dual near part of the
realized `ψ : D → D'^{N-*}` is realized by `ψ` on the retained cells. -/
theorem compress_toDualMap (hD' : D'.DimLE N) (ψ : Hom D (D'.dual N hD')) (r : ℤ) :
    Compression.compress (nearPart π D far hfar r)
        (dualNearPart (asymptoticObjInvolution π X) N (nearPart π D' far' hfar') r)
        ((toDualMap π hD' ψ).f r) =
      hom (A := D.quot far hfar) (B := D'.quot far' hfar') π
        (fun i ↦ (ψ.f i).f.submatrix Subtype.val Subtype.val)
        (PropTendsto.quot (D := D) (D' := D') (hfar := hfar) (hfar' := hfar') ψ.tendsto)
        r (N - r) := by
  erw [Compression.compress, nearPart_i, toDualMap_f, dualNearPart_nearPart_r,
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by
      exact (deg_dual_iff hD' κ).mpr (((ψ.f i).deg0 κ σ h).trans ((add_zero _).trans hσ)),
    hom_comp _ _ _ _ fun i κ σ h hσ ↦ by obtain rfl := nearIncl_ne_zero h; exact hσ]
  exact hom_congr (funext fun _ ↦ nearProj_mul_mul_nearIncl _) _ _ _ _

/-- The compressed duality `π φ π^* : (D/F)^{N-*} → D'/F'` of a controlled `φ : D^{N-*} → D'`,
a controlled chain map since `π` and `π^*` are. -/
def compressDuality (hD : D.DimLE N) (φ : Hom (D.dual N hD) D') :
    Hom ((D.quot far hfar).dual N (dimLE_quot hD)) (D'.quot far' hfar') :=
  (D'.toQuot far' hfar').comp (φ.comp ((D.toQuot far hfar).dual N hD (dimLE_quot hD)))

theorem compressDuality_f (hD : D.DimLE N) (φ : Hom (D.dual N hD) D') (i : ℕ) :
    ((compressDuality (far := far) (far' := far') (hfar := hfar) (hfar' := hfar') hD φ).f i).f =
      (φ.f i).f.submatrix Subtype.val Subtype.val := by
  rw [← nearProj_mul_mul_nearIncl (P := fun σ ↦ ¬far' i σ) (Q := fun σ ↦ ¬far i σ),
    ← nearProj_transpose, Matrix.mul_assoc]
  rfl

/-- **`φ̂` of Compression is the realized compressed duality** (l. 769): `hatPhi` of the realized
`φ` is, degreewise, the realization of the based `π φ π^*`. -/
theorem hatPhi_dualityMap (hD : D.DimLE N) (φ : Hom (D.dual N hD) D) (r : ℤ) :
    (hatPhi (asymptoticObjInvolution π X) N (nearPart π D far hfar)
        (farClosed_nearPart π D far hfar) (dualityMap π hD φ)).f r =
      (dualityMap π (dimLE_quot hD) (compressDuality (far := far) (far' := far) (hfar := hfar)
        (hfar' := hfar) hD φ)).f r := by
  erw [hatPhi_f, compress_dualityMap, dualityMap_f]
  exact hom_congr (funext fun i ↦ (compressDuality_f hD φ i).symm) _ _ _ _

end Compress

end ControlledSeq

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_001

-- Source: HSFormal.Cubical.CutRealize
section _Consolidated_002

@[expose] public section

/-!
# Realized cut pairs of controlled sequences (cubical module C8, the pairs of Lemma 11.2)

Restrictions of a controlled sequence to locally closed cells (`ControlledSeq.restrict`), the
controlled inclusions and projections of subcomplexes and the realized degreewise split
sequences `0 → A_S → A → A/A_S → 0` over the prequotient `AsymptoticObject π X`.

**Based pairs** (`SeqPair`): a controlled sequence `D` of dimension `N + 1`, a subcomplex `Σ` of
dimension `N`, and a controlled `(N+1)`-symmetric top matrix `T` whose defect `d T - T δ` is
carried by `Σ × Σ`.  Then the defect restricted to `Σ` is a strictly symmetric chain map
`φ : Σ^{N-*} → Σ` (`SeqPair.bdHom`), `T` is a symmetric relative boundary
`j φ j^* = d T + T δ` in the prequotient (`SeqPair.δφ`), and the relative duality map `Ψ` of
the realized pair, precomposed with `(Cone(j) → D/Σ)^*`, is the realized relative cap
`T|_{D/Σ}` (`SeqPair.dualHom_coneToCoker_comp_relDuality`).  So if the relative cap is an
equivalence, the pair is a `SymPair` (`SeqPair.toSymPair`, by R1 and
`isKarEquiv_relDuality_of_split`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.LTheory HSFormal.Compression
open scoped ENNReal Topology

namespace BasedComplex

/-! ### Based pairs from symmetric tops -/

section BasedPair

variable {C : BasedComplex} {N : ℕ} (hC : C.DimLE (N + 1)) (T : Matrix C.X C.X ℚ)

/-- `d 𝒟 = -𝒟 δ` for the defect of any matrix. -/
theorem d_mul_defect : C.d * defect C (N + 1) hC T = -(defect C (N + 1) hC T * (C.dual (N + 1) hC).d) := by
  rw [defect, Matrix.mul_sub, Matrix.sub_mul, ← Matrix.mul_assoc, C.d_d, Matrix.zero_mul,
    Matrix.mul_assoc T, (C.dual (N + 1) hC).d_d, Matrix.mul_zero, Matrix.mul_assoc]
  abel

variable {T}
variable (hTdeg : ∀ σ τ, T σ τ ≠ 0 → C.deg σ + C.deg τ = N + 1)
  (hT : ∀ σ τ, ((-1 : ℚ) ^ (N + 1 + 1)) ^ C.deg σ * T τ σ = T σ τ)

include hTdeg in
/-- The degrees of a nonzero defect entry add up to `N`. -/
theorem defect_deg {σ τ : C.X} (h : defect C (N + 1) hC T σ τ ≠ 0) :
    C.deg σ + C.deg τ = N := by
  rw [defect, Matrix.sub_apply] at h
  by_cases h₁ : (C.d * T) σ τ = 0
  · rw [h₁, zero_sub, neg_ne_zero] at h
    obtain ⟨κ, hκ⟩ := exists_mul_apply_ne_zero h
    have e₁ := hTdeg _ _ hκ.1
    have e₂ := (C.dual (N + 1) hC).d_deg _ _ hκ.2
    have := hC τ
    have := hC κ
    change N + 1 - C.deg τ = N + 1 - C.deg κ + 1 at e₂
    omega
  · obtain ⟨κ, hκ⟩ := exists_mul_apply_ne_zero h₁
    have e₁ := C.d_deg _ _ hκ.1
    have e₂ := hTdeg _ _ hκ.2
    omega

include hTdeg hT in
theorem defect_term₁ (σ τ κ : C.X) :
    ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ * (C.d τ κ * T κ σ) =
      -(T σ κ * (C.dual (N + 1) hC).d κ τ) := by
  rw [dual_d_apply]
  by_cases hd : C.d τ κ = 0
  · simp [hd]
  by_cases h0 : T σ κ = 0
  · rw [← hT κ σ, h0]; simp
  have e₁ := C.d_deg _ _ hd
  have e₂ := hTdeg _ _ h0
  rw [← hT κ σ, e₁]
  have hs := cut_sign₂ (a := C.deg σ) (b := C.deg τ) (N := N) (by omega)
  linear_combination (C.d τ κ * T σ κ) * hs

include hTdeg hT in
theorem defect_term₂ (σ τ κ : C.X) :
    ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ * (T τ κ * (C.dual (N + 1) hC).d κ σ) =
      -(C.d σ κ * T κ τ) := by
  rw [dual_d_apply]
  by_cases hd : C.d σ κ = 0
  · simp [hd]
  by_cases h0 : T κ τ = 0
  · rw [← hT τ κ, h0]; simp
  have e₁ := C.d_deg _ _ hd
  have e₂ := hTdeg _ _ h0
  rw [← hT τ κ]
  have hs := cut_sign₁ (a := C.deg σ) (b := C.deg τ) (N := N) (by omega)
  linear_combination (C.d σ κ * T κ τ) * hs

include hTdeg hT in
/-- **The defect of an `(N+1)`-symmetric top is `N`-symmetric.** -/
theorem defect_symm (σ τ : C.X) :
    ((-1 : ℚ) ^ (N + 1)) ^ C.deg σ * defect C (N + 1) hC T τ σ = defect C (N + 1) hC T σ τ := by
  simp only [defect, Matrix.sub_apply, Matrix.mul_apply, mul_sub, Finset.mul_sum]
  rw [Finset.sum_congr rfl fun κ _ ↦ defect_term₁ hC hTdeg hT σ τ κ,
    Finset.sum_congr rfl fun κ _ ↦ defect_term₂ hC hTdeg hT σ τ κ, Finset.sum_neg_distrib,
    Finset.sum_neg_distrib]
  ring

variable {S : C.X → Prop} [DecidablePred S] (hS : C.IsSub S)
  (hsupp : ∀ σ τ, defect C (N + 1) hC T σ τ ≠ 0 → S σ ∧ S τ)

include hTdeg hsupp in
/-- **The boundary structure** of a based pair: the defect of the top on the boundary
subcomplex, a chain map `Σ^{N-*} → Σ`. -/
def bdHomB (hSN : (C.restrict S hS.isLocallyClosed).DimLE N) :
    Hom ((C.restrict S hS.isLocallyClosed).dual N hSN) (C.restrict S hS.isLocallyClosed) where
  f := (defect C (N + 1) hC T).submatrix Subtype.val Subtype.val
  deg0 σ τ h := by
    have := defect_deg hC hTdeg h
    have h' : C.deg τ.1 ≤ N := hSN τ
    change (C.deg σ.1 : ℤ) = ((N - C.deg τ.1 : ℕ) : ℤ) + 0
    omega
  comm := by
    ext σ τ
    have hd := congr_fun (congr_fun (d_mul_defect hC T) σ.1) τ.1
    rw [Matrix.neg_apply, Matrix.mul_apply, Matrix.mul_apply] at hd
    have key : ∀ x : {σ // S σ}, ((C.restrict S hS.isLocallyClosed).dual N hSN).d x τ =
        (-1) ^ N * ((-1) ^ C.deg τ.1 * C.d τ.1 x.1) := fun x ↦ dual_d_apply hSN x τ
    rw [Matrix.mul_apply, Matrix.mul_apply, Finset.sum_congr rfl fun x _ ↦ congrArg _ (key x)]
    change ∑ x : {σ // S σ}, C.d σ.1 x.1 * defect C (N + 1) hC T x.1 τ.1 =
      ∑ x : {σ // S σ}, defect C (N + 1) hC T σ.1 x.1 * ((-1) ^ N * ((-1) ^ C.deg τ.1 * C.d τ.1 x.1))
    rw [sum_subtype_eq (P := S) (fun κ ↦ C.d σ.1 κ * defect C (N + 1) hC T κ τ.1)
      (fun κ h ↦ (hsupp _ _ (right_ne_zero_of_mul h)).1)]
    rw [sum_subtype_eq (P := S) (fun κ ↦ defect C (N + 1) hC T σ.1 κ *
        ((-1) ^ N * ((-1) ^ C.deg τ.1 * C.d τ.1 κ)))
      (fun κ h ↦ (hsupp _ _ (left_ne_zero_of_mul h)).2), hd, ← Finset.sum_neg_distrib]
    refine Finset.sum_congr rfl fun κ _ ↦ ?_
    rw [dual_d_apply, pow_succ]
    ring

theorem bdHomB_f (hSN : (C.restrict S hS.isLocallyClosed).DimLE N) :
    (bdHomB hC hTdeg hS hsupp hSN).f = (defect C (N + 1) hC T).submatrix Subtype.val Subtype.val :=
  rfl

include hT in
theorem isSymm_bdHomB (hSN : (C.restrict S hS.isLocallyClosed).DimLE N) :
    IsSymm hSN (bdHomB hC hTdeg hS hsupp hSN) :=
  (isSymm_iff _).mpr fun σ τ ↦ defect_symm hC hTdeg hT σ.1 τ.1

include hTdeg hsupp in
/-- **The relative cap** of a based pair: the top on cochains vanishing on `Σ`,
`C^{N+1-*}(D, Σ) → C(D)`. -/
def relHomB : Hom ((C.restrict (fun σ ↦ ¬S σ) hS.isLocallyClosed_compl).dual (N + 1)
    (hC.restrict _ _)) C where
  f := T.submatrix id Subtype.val
  deg0 σ τ h := by
    have := hTdeg σ τ.1 h
    have := hC τ.1
    change (C.deg σ : ℤ) = ((N + 1 - C.deg τ.1 : ℕ) : ℤ) + 0
    omega
  comm := by
    ext σ τ
    rw [restrict_dual_d hC, mul_submatrix_apply (P := fun σ ↦ ¬S σ)]
    · have h0 : defect C (N + 1) hC T σ τ.1 = 0 := by_contra fun h' ↦ τ.2 (hsupp _ _ h').2
      rw [defect, Matrix.sub_apply, sub_eq_zero] at h0
      simp only [Matrix.mul_apply, submatrix_apply, id] at h0 ⊢
      exact h0
    · intro κ hκ hSκ
      refine τ.2 (hS _ _ (fun h₀ ↦ right_ne_zero_of_mul hκ ?_) hSκ)
      rw [dual_d_apply, h₀]; ring

theorem relHomB_f :
    (relHomB hC hTdeg hS hsupp).f = T.submatrix id Subtype.val := rfl

end BasedPair

/-! ### Restrictions of controlled sequences -/

/-- Matrices whose nonzero entries join cells with equal labels have propagation `0`. -/
theorem PropTendsto.of_label_eq {X : Type} [PseudoEMetricSpace X] {C D : ℕ → BasedComplex}
    {u : ∀ i, Matrix (D i).X (C i).X ℚ} {a : ∀ i, (C i).X → X} {b : ∀ i, (D i).X → X}
    (h : ∀ i κ σ, u i κ σ ≠ 0 → b i κ = a i σ) : PropTendsto u a b :=
  tendsto_zero_of_forall_eq_zero fun i ↦ le_antisymm
    (prop_le_iff.mpr fun κ σ hκσ ↦ by rw [h i κ σ hκσ, edist_self]) bot_le

/-- The transpose of a degree-`0` matrix has degree `0`. -/
theorem HasDeg.transpose0 {C D : BasedComplex} {u : Matrix D.X C.X ℚ} (h : HasDeg C D 0 u) :
    HasDeg D C 0 uᵀ := fun σ τ hστ ↦ by
  have := h τ σ (by rwa [transpose_apply] at hστ); omega

namespace ControlledSeq

variable {X : Type} [PseudoEMetricSpace X]

/-- The restriction of a controlled sequence to locally closed sets of cells. -/
@[simps]
def restrict (A : ControlledSeq X) (P : ∀ i, (A.C i).X → Prop) [∀ i, DecidablePred (P i)]
    (hP : ∀ i, (A.C i).IsLocallyClosed (P i)) : ControlledSeq X where
  C i := (A.C i).restrict (P i) (hP i)
  label i σ := A.label i σ.1
  tendsto_d := tendsto_zero_of_le A.tendsto_d fun i ↦
    prop_submatrix_le (u := (A.C i).d) (source := A.label i) (target := A.label i)
      Subtype.val Subtype.val

variable (A : ControlledSeq X) {P : ∀ i, (A.C i).X → Prop} [∀ i, DecidablePred (P i)]

/-- The controlled inclusion of a subcomplex. -/
@[simps]
def inclSeq (hP : ∀ i, (A.C i).IsSub (P i)) :
    Hom (A.restrict P fun i ↦ (hP i).isLocallyClosed) A where
  f i := inclHom (hP i)
  tendsto := PropTendsto.of_label_eq fun i κ σ h ↦ by
    change A.label i κ = A.label i σ.1
    by_contra hne
    exact h (ite_eq_right (by rintro rfl; exact hne rfl))

/-- The controlled projection onto the quotient by a subcomplex. -/
@[simps]
def projSeq (hP : ∀ i, (A.C i).IsSub (P i)) :
    Hom A (A.restrict (fun i σ ↦ ¬P i σ) fun i ↦ (hP i).isLocallyClosed_compl) where
  f i := projHom (hP i)
  tendsto := PropTendsto.of_label_eq fun i κ σ h ↦ by
    change A.label i κ.1 = A.label i σ
    by_contra hne
    exact h (ite_eq_right (by rintro rfl; exact hne rfl))

omit [∀ i, DecidablePred (P i)] in
theorem _root_.HSFormal.Cubical.BasedComplex.mul_projHom_transpose_apply_full {C : BasedComplex}
    {Q : C.X → Prop} [DecidablePred Q] (hQ : C.IsSub Q) {Z : Type*} (M : Matrix Z C.X ℚ) (z : Z)
    (σ : {σ // ¬Q σ}) : (M * (projHom hQ).fᵀ) z σ = M z σ.1 := by
  simp [projHom, Matrix.mul_apply]

theorem inclHom_transpose_mul (hP : ∀ i, (A.C i).IsSub (P i)) (i : ℕ) :
    (inclHom (hP i)).fᵀ * (inclHom (hP i)).f = 1 := by
  ext σ τ
  simp only [inclHom, Matrix.mul_apply, transpose_apply, of_apply, ite_mul, one_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true, Matrix.one_apply, Subtype.ext_iff]

theorem projHom_mul_transpose (hP : ∀ i, (A.C i).IsSub (P i)) (i : ℕ) :
    (projHom (hP i)).f * (projHom (hP i)).fᵀ = 1 := by
  ext σ τ
  simp [projHom, Matrix.mul_apply, Matrix.one_apply, Subtype.ext_iff]

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

variable {A} in
/-- Composition of realized degree-`0` matrix sequences. -/
theorem hom_comp_deg0 {B B' : ControlledSeq X} (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ)
    (v : ∀ i, Matrix (B'.C i).X (B.C i).X ℚ) (hu hv) {r r'' : ℤ}
    (h : ∀ i, HasDeg (A.C i) (B.C i) 0 (u i)) :
    hom π u hu r r ≫ hom π v hv r r'' = hom π (fun i ↦ v i * u i) (hv.mul hu) r r'' :=
  hom_comp _ _ _ _ fun i κ σ hne hσ ↦ by have := h i κ σ hne; omega

theorem inclSeq_transpose_tendsto (hP : ∀ i, (A.C i).IsSub (P i)) :
    PropTendsto (fun i ↦ (inclHom (hP i)).fᵀ) A.label
      (A.restrict P fun i ↦ (hP i).isLocallyClosed).label :=
  PropTendsto.transpose (A.inclSeq hP).tendsto

theorem projSeq_transpose_tendsto (hP : ∀ i, (A.C i).IsSub (P i)) :
    PropTendsto (fun i ↦ (projHom (hP i)).fᵀ)
      (A.restrict (fun i σ ↦ ¬P i σ) fun i ↦ (hP i).isLocallyClosed_compl).label A.label :=
  PropTendsto.transpose (A.projSeq hP).tendsto

/-- **The realized split sequence** `0 → A_P → A → A/A_P → 0` of a subcomplex. -/
def splitSeq (hP : ∀ i, (A.C i).IsSub (P i)) :
    DegreewiseSplit ((A.inclSeq hP).toComplex π) ((A.projSeq hP).toComplex π) where
  t n := hom (A := A) (B := A.restrict P fun i ↦ (hP i).isLocallyClosed) π
    (fun i ↦ (inclHom (hP i)).fᵀ) (A.inclSeq_transpose_tendsto hP) n n
  s n := hom (A := A.restrict (fun i σ ↦ ¬P i σ) fun i ↦ (hP i).isLocallyClosed_compl) (B := A) π
    (fun i ↦ (projHom (hP i)).fᵀ) (A.projSeq_transpose_tendsto hP) n n
  it n := by
    erw [Hom.toComplex_f, hom_comp_deg0 _ _ _ _ _ fun i ↦ (inclHom (hP i)).deg0]
    exact (hom_congr (funext fun i ↦ A.inclHom_transpose_mul hP i) _ _ _ _).trans hom_one
  sq n := by
    erw [Hom.toComplex_f, hom_comp_deg0 _ _ _ _ _ fun i ↦ (projHom (hP i)).deg0.transpose0]
    exact (hom_congr (funext fun i ↦ A.projHom_mul_transpose hP i) _ _ _ _).trans hom_one
  total n := by
    erw [Hom.toComplex_f, Hom.toComplex_f,
      hom_comp_deg0 _ _ _ _ _ fun i ↦ (inclHom (hP i)).deg0.transpose0,
      hom_comp_deg0 _ _ _ _ _ fun i ↦ (projHom (hP i)).deg0, ← hom_add]
    exact (hom_congr (funext fun i ↦ inclHom_split (hP i)) _ _ _ _).trans hom_one

end Asymptotic

end ControlledSeq

/-! ### Controlled based pairs -/

/-- **A controlled based pair** `(D, Σ)` of dimension `N + 1` with a symmetric top: a controlled
sequence `D` of dimension `≤ N + 1`, subcomplexes `Σ_i = S i` of dimension `≤ N`, and controlled
matrices `T_i` of total degree `N + 1`, `(N+1)`-symmetric, whose defects `d T - T δ` are carried by
`Σ × Σ` (the relative boundary equation of the pair). -/
structure SeqPair (X : Type) [PseudoEMetricSpace X] where
  D : ControlledSeq X
  N : ℕ
  hD : D.DimLE (N + 1)
  S : ∀ i, (D.C i).X → Prop
  [decS : ∀ i, DecidablePred (S i)]
  hS : ∀ i, (D.C i).IsSub (S i)
  hSN : ∀ i σ, S i σ → (D.C i).deg σ ≤ N
  T : ∀ i, Matrix (D.C i).X (D.C i).X ℚ
  T_deg : ∀ i σ τ, T i σ τ ≠ 0 → (D.C i).deg σ + (D.C i).deg τ = N + 1
  T_symm : ∀ i σ τ, ((-1 : ℚ) ^ (N + 1 + 1)) ^ (D.C i).deg σ * T i τ σ = T i σ τ
  T_tendsto : PropTendsto T D.label D.label
  supp : ∀ i σ τ, defect (D.C i) (N + 1) (hD i) (T i) σ τ ≠ 0 → S i σ ∧ S i τ

namespace SeqPair

variable {X : Type} [PseudoEMetricSpace X] (P : SeqPair X)

attribute [instance] SeqPair.decS

open ControlledSeq

/-- The boundary sequence `Σ`. -/
abbrev Bd : ControlledSeq X := P.D.restrict P.S fun i ↦ (P.hS i).isLocallyClosed

/-- The relative sequence `D/Σ`. -/
abbrev Rel : ControlledSeq X :=
  P.D.restrict (fun i σ ↦ ¬P.S i σ) fun i ↦ (P.hS i).isLocallyClosed_compl

theorem hBd : P.Bd.DimLE P.N := fun i σ ↦ P.hSN i σ.1 σ.2

theorem hRel : P.Rel.DimLE (P.N + 1) := fun i σ ↦ P.hD i σ.1

theorem defect_tendsto :
    PropTendsto (fun i ↦ defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i))
      P.D.label P.D.label :=
  PropTendsto.sub (PropTendsto.mul P.D.tendsto_d P.T_tendsto)
    (PropTendsto.mul P.T_tendsto (P.D.dual (P.N + 1) P.hD).tendsto_d)

/-- The boundary structure `φ : Σ^{N-*} → Σ` (the defect of the top on `Σ`). -/
def bdHom : ControlledSeq.Hom (P.Bd.dual P.N P.hBd) P.Bd where
  f i := bdHomB (P.hD i) (P.T_deg i) (P.hS i) (P.supp i) (P.hBd i)
  tendsto := tendsto_zero_of_le P.defect_tendsto fun i ↦
    prop_submatrix_le (u := defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i))
      (source := P.D.label i) (target := P.D.label i) Subtype.val Subtype.val

theorem bdHom_f (i : ℕ) : (P.bdHom.f i).f =
    (defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i)).submatrix Subtype.val Subtype.val := rfl

theorem bdHom_symm : ControlledSeq.IsSymm P.hBd P.bdHom := fun i ↦
  isSymm_bdHomB (P.hD i) (P.T_deg i) (P.T_symm i) (P.hS i) (P.supp i) (P.hBd i)

/-- The relative cap `C^{N+1-*}(D, Σ) → C(D)`. -/
def relHom : ControlledSeq.Hom (P.Rel.dual (P.N + 1) P.hRel) P.D where
  f i := relHomB (P.hD i) (P.T_deg i) (P.hS i) (P.supp i)
  tendsto := tendsto_zero_of_le P.T_tendsto fun i ↦
    prop_submatrix_le (u := P.T i) (source := P.D.label i) (target := P.D.label i)
      Subtype.val id

theorem relHom_f (i : ℕ) : (P.relHom.f i).f = (P.T i).submatrix id Subtype.val := rfl

/-- The inclusion `j : Σ → D`. -/
abbrev jHom : ControlledSeq.Hom P.Bd P.D := P.D.inclSeq P.hS

/-- The projection `q : D → D/Σ`. -/
abbrev qHom : ControlledSeq.Hom P.D P.Rel := P.D.projSeq P.hS

/-- `j φ j^*` is the defect of the top (it is carried by `Σ × Σ`). -/
theorem incl_bd_incl (i : ℕ) :
    (inclHom (P.hS i)).f * ((defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i)).submatrix
      Subtype.val Subtype.val * (inclHom (P.hS i)).fᵀ) =
      defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i) := by
  ext κ σ
  rw [inclHom_mul_apply]
  split_ifs with hκ
  · rw [mul_inclHom_transpose_apply]
    split_ifs with hσ
    · rfl
    · exact (by_contra fun h ↦ hσ (P.supp i _ _ h).2 :
        defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i) κ σ = 0).symm
  · exact (by_contra fun h ↦ hκ (P.supp i _ _ h).1 :
      defect (P.D.C i) (P.N + 1) (P.hD i) (P.T i) κ σ = 0).symm

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

/-- The realized top `T : D^{N-*} → D` (degree `1`). -/
abbrev topHom (r r' : ℤ) : P.D.obj π ((P.N : ℤ) - r) ⟶ P.D.obj π r' :=
  hom (A := P.D) (B := P.D) π P.T P.T_tendsto (P.N - r) r'

theorem topHom_eq_zero {r r' : ℤ} (h : r + 1 ≠ r') : P.topHom π r r' = 0 :=
  hom_eq_zero _ _ fun i κ σ hσ hκ ↦ by_contra fun hne ↦ h (by have := P.T_deg i κ σ hne; omega)

theorem toComplex_d (A : ControlledSeq X) (r r' : ℤ) :
    (A.toComplex π).d r r' = hom (A := A) (B := A) π (fun i ↦ (A.C i).d) A.tendsto_d r r' := rfl

/-- **The relative boundary** `j φ j^* = d T + T δ`, realized: a homotopy from the realized
`j φ j^*` to `0` with components the top `T`. -/
def δφ : Homotopy (dualHom (asymptoticObjInvolution π X) P.N ((P.jHom).toComplex π) ≫
    dualityMap π P.hBd P.bdHom ≫ (P.jHom).toComplex π) 0 where
  hom r r' := P.topHom π r r'
  zero r r' h := P.topHom_eq_zero π (by simpa using h)
  comm r := by
    rw [dNext_eq _ (show (ComplexShape.down ℤ).Rel r (r - 1) by simp),
      prevD_eq _ (show (ComplexShape.down ℤ).Rel (r + 1) r by simp)]
    simp only [HomologicalComplex.comp_f, HomologicalComplex.zero_f, add_zero, dualHom_f,
      dualityMap_f, Hom.toComplex_f, asymptoticObjInvolution_star, transpose_hom,
      Linear.units_smul_comp]
    have hN : ∀ i (σ : (P.Bd.C i).X), (P.Bd.C i).deg σ ≤ P.N := fun i σ ↦ P.hBd i σ
    erw [hom_comp (A := P.Bd) (B := P.Bd) (B' := P.D) _ _ _ _
        fun i κ σ h hσ ↦ by
          have h₁ := (P.bdHom.f i).deg0 κ σ h
          have h₂ := hN i σ
          change ((P.Bd.C i).deg κ : ℤ) = ((P.N - (P.Bd.C i).deg σ : ℕ) : ℤ) + 0 at h₁
          change ((P.Bd.C i).deg σ : ℤ) = _ at hσ
          omega,
      hom_comp (A := P.D) (B := P.Bd) (B' := P.D) _ _ _ _ fun i κ σ h hσ ↦ by
          have := (P.jHom.f i).deg0.transpose0 κ σ h
          omega,
      hom_comp (A := P.D) (B := P.D) (B' := P.D) _ _ _ _ fun i κ σ h hσ ↦ by
          rw [transpose_apply] at h
          have := (P.D.C i).d_deg _ _ h
          omega,
      hom_comp (A := P.D) (B := P.D) (B' := P.D) _ _ _ _ fun i κ σ h hσ ↦ by
          have := P.T_deg i κ σ h
          omega,
      units_smul_hom, ← hom_add]
    refine hom_eq_of_block _ _ fun i κ σ hσ hκ ↦ ?_
    erw [Matrix.mul_assoc, bdHom_f, show (P.jHom.f i).f = (inclHom (P.hS i)).f from rfl,
      incl_bd_incl, defect, Matrix.sub_apply, Matrix.add_apply, Matrix.smul_apply,
      MatRealization.negOnePow_cast_eq (N := P.N) (k := (P.D.C i).deg σ) (by omega)]
    simp only [Matrix.mul_apply, transpose_apply, smul_eq_mul, Finset.mul_sum]
    have e : ∀ x, ((-1 : ℚ) ^ (P.N + 1) • ((P.D.C i).dᵀ * (P.D.C i).sgn)) x σ =
        (-1) ^ (P.N + 1) * ((-1) ^ (P.D.C i).deg σ * (P.D.C i).d σ x) :=
      fun x ↦ dual_d_apply (P.hD i) x σ
    simp only [e]
    have hb : ∑ x, P.T i κ x * ((-1) ^ (P.N + 1) * ((-1) ^ (P.D.C i).deg σ * (P.D.C i).d σ x)) =
        -∑ x, (-1) ^ P.N * (-1) ^ (P.D.C i).deg σ * (P.T i κ x * (P.D.C i).d σ x) := by
      rw [← Finset.sum_neg_distrib]
      exact Finset.sum_congr rfl fun x _ ↦ by ring
    rw [hb]
    ring

theorem δφ_hom (r r' : ℤ) : (P.δφ π).hom r r' = P.topHom π r r' := rfl

/-- The sign of the transposed top. -/
theorem sign_transpose_top (a N : ℕ) :
    ((((a : ℤ).negOnePow * ((a : ℤ) * ((N : ℤ) - a)).negOnePow : ℤˣ) : ℤ) : ℚ) =
      ((-1 : ℚ) ^ (N + 1 + 1)) ^ a := by
  rw [← Int.negOnePow_add, ← pow_mul, ← Int.cast_negOnePow_natCast ℚ ((N + 1 + 1) * a)]
  congr 2
  rw [Int.negOnePow_eq_iff]
  have : (a : ℤ) + a * (N - a) - (((N + 1 + 1) * a : ℕ) : ℤ) = -(a * (a + 1)) := by
    push_cast; ring
  rw [this, even_neg]
  exact Int.even_mul_succ_self a

/-- **The relative boundary is symmetric** (`T δφ = δφ`): the top is `(N+1)`-symmetric. -/
theorem δφ_symm : IsSymmHomotopy (asymptoticObjInvolution π X) P.N (P.δφ π) := by
  rw [IsSymmHomotopy, transposeHomotopy_hom]
  funext r r'
  by_cases hr : r + 1 = r'
  swap
  · simp only [transposeHomFamily, δφ_hom]
    rw [P.topHom_eq_zero π (show (P.N : ℤ) - r' + 1 ≠ P.N - r by omega), P.topHom_eq_zero π hr,
      StrictInvolution.star_zero]
    simp
  subst hr
  simp only [transposeHomFamily, δφ_hom, bidual_hom_f, asymptoticObjInvolution_star,
    transpose_hom, eqToHom_toComplex_X P.D (sub_sub_cancel (P.N : ℤ) (r + 1)),
    Linear.comp_units_smul]
  rw [hom_comp (A := P.D) (B := P.D) (B' := P.D) _ _ _ _ fun i κ σ h hσ ↦ by
      rw [transpose_apply] at h
      have := P.T_deg i σ κ h
      omega, units_smul_hom, units_smul_hom]
  refine hom_eq_of_block _ _ fun i κ σ hσ hκ ↦ ?_
  rw [Matrix.smul_apply, Matrix.smul_apply, Matrix.one_mul, transpose_apply, ← P.T_symm i κ σ, smul_eq_mul,
    smul_eq_mul, ← mul_assoc, ← Int.cast_mul, ← Units.val_mul]
  by_cases h0 : P.T i σ κ = 0
  · rw [h0, mul_zero, mul_zero]
  have hdeg := P.T_deg i σ κ h0
  obtain rfl : r = (P.D.C i).deg κ - 1 := by omega
  rw [sub_add_cancel, sign_transpose_top]

/-- The realized split sequence `0 → Σ → D → D/Σ → 0`. -/
abbrev split : DegreewiseSplit ((P.jHom).toComplex π) ((P.qHom).toComplex π) :=
  P.D.splitSeq π P.hS

theorem relHom_f_eq (i : ℕ) :
    (P.relHom.f i).f = P.T i * ((1 : Matrix (P.D.C i).X (P.D.C i).X ℚ) *
      (projHom (P.hS i)).fᵀ) :=
  Matrix.ext fun κ σ ↦ by erw [relHom_f, Matrix.one_mul, mul_projHom_transpose_apply_full]; rfl

/-- **The relative cap is `Ψ q^*`**: the relative duality map of the realized pair, precomposed
with the dual of `Cone(j) → D/Σ`, is the realized relative cap. -/
theorem dualHom_coneToCoker_comp_relDuality :
    dualHom (asymptoticObjInvolution π X) ((P.N : ℤ) + 1) (coneToCoker (P.split π)) ≫
      relDuality (P.δφ π) = dualityMap π P.hRel P.relHom := by
  ext r
  rw [HomologicalComplex.comp_f, dualHom_f, coneToCoker_f, relDuality_f,
    StrictInvolution.star_comp, Category.assoc, Preadditive.comp_add, Preadditive.comp_add,
    cone.star_sndX_inrX_assoc, Linear.comp_units_smul, Linear.comp_units_smul,
    cone.star_sndX_inlX_assoc, zero_comp, comp_zero, smul_zero, add_zero]
  simp only [relTop, δφ_hom, HomologicalComplex.XIsoOfEq, eqToIso.hom,
    eqToHom_toComplex_X P.D (show (P.N : ℤ) + 1 - r = P.N - (r - 1) by ring),
    Hom.toComplex_f, asymptoticObjInvolution_star, transpose_hom, dualityMap_f]
  rw [hom_comp (A := P.D) (B := P.D) (B' := P.D) _ _ _ _ fun i κ σ h hσ ↦ by
      obtain rfl := eq_of_one_ne_zero h; omega,
    hom_comp (A := P.Rel) (B := P.D) (B' := P.D) _ _ _ _ fun i κ σ h hσ ↦ by
      rw [(projHom (P.hS i)).deg0.transpose0 κ σ h, add_zero]; exact hσ]
  exact hom_congr (funext fun i ↦ by
    rw [Matrix.mul_assoc]; exact (P.relHom_f_eq i).symm) _ _ _ _

theorem supportedIn_D : SupportedIn (𝟙 (P.D.toComplex π)) 0 ((P.N : ℤ) + 1) := by
  have := ControlledSeq.SymDuality.supportedIn_id π P.hD
  rwa [Nat.cast_succ] at this

/-- **The realized based pair is a Poincaré pair** once its relative cap is an equivalence
(R1 for the boundary, `isKarEquiv_relDuality_of_split` for `Ψ`). -/
def toSymPair (hrel : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π P.hRel P.relHom)) :
    SymPair (asymptoticObjInvolution π X) P.N :=
  SymPair.ofSplit (ControlledSeq.SymDuality.supportedIn_id π P.hBd) (P.supportedIn_D π)
    (dualityMap π P.hBd P.bdHom) (isStrictSymm_dualityMap P.bdHom_symm) (P.split π) (P.δφ π)
    (P.δφ_symm π) (isKarEquiv_relDuality_of_split (P.split π) (P.δφ π) (by
      rw [P.dualHom_coneToCoker_comp_relDuality π]; exact hrel))

variable {π} (hrel : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π P.hRel P.relHom))

@[simp] theorem toSymPair_bd_C : (P.toSymPair π hrel).bd.C = P.Bd.toComplex π := rfl
@[simp] theorem toSymPair_bd_p : (P.toSymPair π hrel).bd.p = 𝟙 _ := rfl
@[simp] theorem toSymPair_bd_φ : (P.toSymPair π hrel).bd.φ = dualityMap π P.hBd P.bdHom := rfl
@[simp] theorem toSymPair_D : (P.toSymPair π hrel).D = P.D.toComplex π := rfl
@[simp] theorem toSymPair_pD : (P.toSymPair π hrel).pD = 𝟙 _ := rfl
@[simp] theorem toSymPair_j : (P.toSymPair π hrel).j = P.jHom.toComplex π := rfl
theorem toSymPair_δφ : (P.toSymPair π hrel).δφ = P.δφ π := rfl

end Asymptotic

end SeqPair

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_002

-- Source: HSFormal.Cubical.CutStep
section _Consolidated_003

@[expose] public section

/-!
# A single cut of a controlled Poincaré complex (cubical module C8, the step of Lemma 11.2)

A controlled strictly symmetric duality `ψ : W^{N+1-*} → W` (Poincaré in the prequotient) and a
cover `W = W_A ∪ W_B` by subcomplexes for which `ψ` is local in both directions (`SeqCut`).

* The **A-pair** `(W_A, Σ = W_A ∩ W_B)` with top `cutTop ψ W_A` is a controlled based pair
  (`SeqCut.Apair`); its relative cap is the left column `ladderLeft` of the excision ladder up to
  the cell bijection `W_A/Σ ≅ W/W_B`.  By two-out-of-three on the realized ladder
  `0 → (W/W_B)^* → W^* → W_B^* → 0`, `0 → W_A → W → W/W_A → 0` (`isKarEquiv_left`), it is an
  equivalence as soon as `ψ` and the right column `ladderRight` (the B-pair map) are: the A-pair is
  a `SymPair` (`SeqCut.toSymPair`).
* Realized cell isomorphisms (`ControlledSeq.Hom.ofCellIso`) and the dualities of compositions
  (`dualHom_toComplex_comp_dualityMap`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.LTheory HSFormal.Compression
open scoped ENNReal Topology

namespace BasedComplex

namespace ControlledSeq

variable {X : Type} [PseudoEMetricSpace X]

/-! ### Realized dualities of compositions -/

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X] {A B C : ControlledSeq X} {N : ℕ}

theorem dualHom_toComplex_comp_dualityMap (hA : A.DimLE N) (hB : B.DimLE N) (F : Hom A B)
    (φ : Hom (A.dual N hA) C) :
    dualHom (asymptoticObjInvolution π X) N (F.toComplex π) ≫ dualityMap π hA φ =
      dualityMap π hB (φ.comp (F.dual N hA hB)) := by
  rw [dualHom_toComplex _ N hA hB, dualityMap, dualityMap, Category.assoc, Category.assoc,
    Iso.inv_hom_id_assoc, Hom.toComplex_comp]

theorem dualityMap_comp_toComplex (hA : A.DimLE N) (φ : Hom (A.dual N hA) B) (F : Hom B C) :
    dualityMap π hA φ ≫ F.toComplex π = dualityMap π hA (F.comp φ) := by
  rw [dualityMap, dualityMap, Category.assoc, Hom.toComplex_comp]

theorem dualityMap_congr (hA : A.DimLE N) {φ φ' : Hom (A.dual N hA) B}
    (h : ∀ i, (φ.f i).f = (φ'.f i).f) : dualityMap π hA φ = dualityMap π hA φ' := by
  rw [Hom.ext_f fun i ↦ BasedComplex.Hom.ext (h i)]

/-- A controlled duality equivalence realizes to a homotopy equivalence. -/
theorem isKarEquiv_dualityMap (hA : A.DimLE N) (E : HtpyEquiv (A.dual N hA) B) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hA E.hom) := by
  have h := (isKarEquiv_id_iff _).mpr ⟨E.toHomotopyEquiv π, rfl⟩
  exact (IsKarEquiv.of_isIso (dualIso π A N hA).hom).comp h (by simp) (by simp) (by simp)

/-- Strictly inverse controlled chain maps realize to inverse isomorphisms. -/
theorem isIso_toComplex (F : Hom A B) (G : Hom B A) (h₁ : G.comp F = Hom.id A)
    (h₂ : F.comp G = Hom.id B) : IsIso (F.toComplex π) :=
  ⟨G.toComplex π, by rw [← Hom.toComplex_comp, h₁, Hom.toComplex_id],
    by rw [← Hom.toComplex_comp, h₂, Hom.toComplex_id]⟩

end Asymptotic

/-! ### Realized cell isomorphisms -/

variable {A B : ControlledSeq X}

/-- The controlled chain map of termwise cell isomorphisms preserving labels. -/
def Hom.ofCellIso (e : ∀ i, CellIso (A.C i) (B.C i))
    (hl : ∀ i σ, B.label i ((e i).toEquiv σ) = A.label i σ) : Hom A B where
  f i := (e i).hom
  tendsto := PropTendsto.of_label_eq fun i κ σ h ↦ by
    change (if κ = (e i).toEquiv σ then (1 : ℚ) else 0) ≠ 0 at h
    have hκ : κ = (e i).toEquiv σ := by by_contra h'; exact h (ite_eq_right h')
    rw [hκ, hl]

theorem Hom.ofCellIso_f (e : ∀ i, CellIso (A.C i) (B.C i)) (hl) (i : ℕ) :
    ((Hom.ofCellIso e hl).f i).f = (e i).mat := rfl

theorem label_symm (e : ∀ i, CellIso (A.C i) (B.C i))
    (hl : ∀ i σ, B.label i ((e i).toEquiv σ) = A.label i σ) (i : ℕ) (σ : (B.C i).X) :
    A.label i ((e i).symm.toEquiv σ) = B.label i σ := by
  rw [← hl, CellIso.apply_symm_apply]

theorem Hom.ofCellIso_comp (e : ∀ i, CellIso (A.C i) (B.C i)) (hl) :
    (Hom.ofCellIso (fun i ↦ (e i).symm) (label_symm e hl)).comp (Hom.ofCellIso e hl) =
      Hom.id A :=
  Hom.ext_f fun i ↦ BasedComplex.Hom.ext (CellIso.mat_symm_mul_mat (e i))

theorem Hom.ofCellIso_comp' (e : ∀ i, CellIso (A.C i) (B.C i)) (hl) :
    (Hom.ofCellIso e hl).comp (Hom.ofCellIso (fun i ↦ (e i).symm) (label_symm e hl)) =
      Hom.id B :=
  Hom.ext_f fun i ↦ BasedComplex.Hom.ext (CellIso.mat_mul_mat_symm (e i))

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

instance isIso_ofCellIso (e : ∀ i, CellIso (A.C i) (B.C i)) (hl) :
    IsIso ((Hom.ofCellIso e hl).toComplex π) :=
  isIso_toComplex π _ _ (Hom.ofCellIso_comp e hl) (Hom.ofCellIso_comp' e hl)

end Asymptotic

/-- The negative of a controlled chain map. -/
def Hom.neg (F : Hom A B) : Hom A B := ⟨fun i ↦ (F.f i).smul (-1), F.tendsto.smul (-1)⟩

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

theorem Hom.neg_toComplex (F : Hom A B) : F.neg.toComplex π = -F.toComplex π := by
  ext r
  rw [Hom.toComplex_f, HomologicalComplex.neg_f_apply, Hom.toComplex_f, ← neg_one_smul ℚ,
    smul_hom]
  rfl

theorem dualityMap_neg {N : ℕ} (hA : A.DimLE N) (φ : Hom (A.dual N hA) B) :
    dualityMap π hA φ.neg = -dualityMap π hA φ := by
  rw [dualityMap, dualityMap, Hom.neg_toComplex, Preadditive.comp_neg]

variable {N : ℕ}

/-- **The realized Poincaré complex** `(A, φ)` of a controlled strictly symmetric duality map
which is a realized equivalence (no controlled inverse needed). -/
@[simps]
def symPoincareOf (hA : A.DimLE N) (φ : Hom (A.dual N hA) A) (hφ : IsSymm hA φ)
    (hP : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hA φ)) :
    SymPoincare (asymptoticObjInvolution π X) N where
  C := A.toComplex π
  p := 𝟙 _
  p_idem := by simp
  support := SymDuality.supportedIn_id π hA
  φ := dualityMap π hA φ
  φ_kar := by simp
  symm := isStrictSymm_dualityMap hφ
  poincare := by rw [isPoincare_iff, dualHom_id]; exact hP

end Asymptotic

end ControlledSeq

theorem CellIso.mat_transpose {C D : BasedComplex} (e : CellIso C D) : e.matᵀ = e.symm.mat := by
  ext σ ρ
  simp only [transpose_apply, CellIso.mat, of_apply]
  by_cases h : ρ = e.toEquiv σ
  · subst h; simp
  · rw [ite_eq_right h, ite_eq_right]
    rintro rfl
    exact h (e.apply_symm_apply ρ).symm

/-- Conjugation by a permutation matrix. -/
theorem CellIso.conj_apply {C D : BasedComplex} (e : CellIso C D) (M : Matrix C.X C.X ℚ)
    (ρ κ : D.X) : (e.mat * (M * e.matᵀ)) ρ κ = M (e.symm.toEquiv ρ) (e.symm.toEquiv κ) := by
  rw [CellIso.mat_mul_apply, CellIso.mat_transpose]
  have := CellIso.mul_mat_apply e.symm M (e.symm.toEquiv ρ) κ
  rw [this]

/-- The transport `c M c^*` of a duality map along a cell isomorphism. -/
abbrev CellIso.transportHom {C D : BasedComplex} {N : ℕ} (c : CellIso C D) (hC : C.DimLE N)
    (hD : D.DimLE N) (M : Hom (C.dual N hC) C) : Hom (D.dual N hD) D :=
  c.hom.comp (M.comp (c.hom.dual N hC hD))

theorem CellIso.transportHom_apply {C D : BasedComplex} {N : ℕ} (c : CellIso C D)
    (hC : C.DimLE N) (hD : D.DimLE N) (M : Hom (C.dual N hC) C) (σ τ : C.X) :
    (c.transportHom hC hD M).f (c.toEquiv σ) (c.toEquiv τ) = M.f σ τ := by
  change (c.mat * (M.f * c.matᵀ)) _ _ = _
  rw [CellIso.conj_apply, CellIso.symm_apply_apply, CellIso.symm_apply_apply]

theorem CellIso.transportHom_ext {C D : BasedComplex} {N : ℕ} (c : CellIso C D)
    (hC : C.DimLE N) (hD : D.DimLE N) (M : Hom (C.dual N hC) C) (M' : Hom (D.dual N hD) D)
    (h : ∀ σ τ, M'.f (c.toEquiv σ) (c.toEquiv τ) = M.f σ τ) : c.transportHom hC hD M = M' := by
  refine Hom.ext (Matrix.ext fun ρ κ ↦ ?_)
  obtain ⟨σ, rfl⟩ := c.toEquiv.surjective ρ
  obtain ⟨τ, rfl⟩ := c.toEquiv.surjective κ
  rw [transportHom_apply, h]

open ControlledSeq

/-! ### Cuts of controlled dualities -/

theorem IsSub.restrict_pred {C : BasedComplex} {P Q : C.X → Prop} [DecidablePred P]
    (hP : C.IsLocallyClosed P) (hQ : C.IsSub Q) :
    (C.restrict P hP).IsSub fun x ↦ Q x.1 :=
  fun _ _ h hy ↦ hQ _ _ h hy

/-- **A cut** of a controlled `(N+1)`-dimensional strictly symmetric duality `ψ` along a cover
`W = W_A ∪ W_B` by subcomplexes, `ψ` local in both directions, `Σ = W_A ∩ W_B` of dimension
`≤ N`. -/
structure SeqCut (X : Type) [PseudoEMetricSpace X] where
  W : ControlledSeq X
  N : ℕ
  hW : W.DimLE (N + 1)
  ψ : ControlledSeq.Hom (W.dual (N + 1) hW) W
  hψ : ControlledSeq.IsSymm hW ψ
  SA : ∀ i, (W.C i).X → Prop
  SB : ∀ i, (W.C i).X → Prop
  [decA : ∀ i, DecidablePred (SA i)]
  [decB : ∀ i, DecidablePred (SB i)]
  hA : ∀ i, (W.C i).IsSub (SA i)
  hB : ∀ i, (W.C i).IsSub (SB i)
  cover : ∀ i σ, SA i σ ∨ SB i σ
  loc : ∀ i σ τ, (ψ.f i).f σ τ ≠ 0 → ¬SB i τ → SA i σ
  loc' : ∀ i σ τ, (ψ.f i).f σ τ ≠ 0 → ¬SA i τ → SB i σ
  hSig : ∀ i σ, SA i σ → SB i σ → (W.C i).deg σ ≤ N

namespace SeqCut

variable {X : Type} [PseudoEMetricSpace X] (K : SeqCut X)

attribute [instance] SeqCut.decA SeqCut.decB

/-- `W_A`. -/
abbrev WA : ControlledSeq X := K.W.restrict K.SA fun i ↦ (K.hA i).isLocallyClosed

/-- `W/W_B` (the cells off `B`, all in `A`). -/
abbrev WnB : ControlledSeq X :=
  K.W.restrict (fun i σ ↦ ¬K.SB i σ) fun i ↦ (K.hB i).isLocallyClosed_compl

/-- `W_B`. -/
abbrev WB : ControlledSeq X := K.W.restrict K.SB fun i ↦ (K.hB i).isLocallyClosed

/-- `W/W_A`. -/
abbrev WnA : ControlledSeq X :=
  K.W.restrict (fun i σ ↦ ¬K.SA i σ) fun i ↦ (K.hA i).isLocallyClosed_compl

theorem hWnB : K.WnB.DimLE (K.N + 1) := fun i σ ↦ K.hW i σ.1
theorem hWB : K.WB.DimLE (K.N + 1) := fun i σ ↦ K.hW i σ.1

theorem T_deg (i : ℕ) (σ τ : (K.W.C i).X) (h : (K.ψ.f i).f σ τ ≠ 0) :
    (K.W.C i).deg σ + (K.W.C i).deg τ = K.N + 1 := by
  have h₁ := (K.ψ.f i).deg0 σ τ h
  have h₂ := K.hW i τ
  change ((K.W.C i).deg σ : ℤ) = ((K.N + 1 - (K.W.C i).deg τ : ℕ) : ℤ) + 0 at h₁
  omega

/-- **The A-pair** `(W_A, Σ)` with top `cutTop ψ W_A`. -/
@[implicit_reducible] def Apair : SeqPair X where
  D := K.WA
  N := K.N
  hD i σ := K.hW i σ.1
  S i x := K.SB i x.1
  hS i := IsSub.restrict_pred (K.hA i).isLocallyClosed (K.hB i)
  hSN i x hx := K.hSig i x.1 x.2 hx
  T i := cutTop (K.hW i) (K.ψ.f i) (K.SA i)
  T_deg i _ _ h := K.T_deg i _ _ h
  T_symm i σ τ := (isSymm_iff (K.ψ.f i)).mp (K.hψ i) σ.1 τ.1
  T_tendsto := tendsto_zero_of_le K.ψ.tendsto fun i ↦
    prop_submatrix_le (u := (K.ψ.f i).f) (source := K.W.label i) (target := K.W.label i)
      Subtype.val Subtype.val
  supp i _ _ h := cutDefect_ne_zero (K.hA i).isLocallyClosed (K.hB i) (K.cover i) (K.loc i)
    (K.loc' i) h

/-- The left column `C^{N+1-*}(W, W_B) → C(W_A)` of the excision ladder. -/
def ladderL : ControlledSeq.Hom (K.WnB.dual (K.N + 1) K.hWnB) K.WA where
  f i := ladderLeft (K.hW i) (K.ψ.f i) (K.hA i) (K.hB i) (K.loc i)
  tendsto := tendsto_zero_of_le K.ψ.tendsto fun i ↦
    prop_submatrix_le (u := (K.ψ.f i).f) (source := K.W.label i) (target := K.W.label i)
      Subtype.val Subtype.val

/-- The right column (the B-pair map) `C^{N+1-*}(W_B) → C(W/W_A)`. -/
def ladderR : ControlledSeq.Hom (K.WB.dual (K.N + 1) K.hWB) K.WnA where
  f i := ladderRight (K.hW i) (K.ψ.f i) (K.hA i) (K.hB i) (K.loc i)
  tendsto := tendsto_zero_of_le K.ψ.tendsto fun i ↦
    prop_submatrix_le (u := (K.ψ.f i).f) (source := K.W.label i) (target := K.W.label i)
      Subtype.val Subtype.val

/-- The cells of `W/W_B` are the cells of `W_A/Σ`. -/
def relIso (i : ℕ) : CellIso (K.WnB.C i) (K.Apair.Rel.C i) where
  toEquiv :=
    { toFun σ := ⟨⟨σ.1, (K.cover i σ.1).resolve_right σ.2⟩, σ.2⟩
      invFun x := ⟨x.1.1, x.2⟩
      left_inv _ := rfl
      right_inv _ := rfl }
  deg_eq _ := rfl
  d_eq _ _ := rfl

/-- The realized cell isomorphism `W/W_B ≅ W_A/Σ`. -/
def relIsoHom : ControlledSeq.Hom K.WnB K.Apair.Rel :=
  Hom.ofCellIso K.relIso fun _ _ ↦ rfl

theorem relHom_eq :
    K.Apair.relHom = K.ladderL.comp (K.relIsoHom.dual (K.N + 1) K.hWnB K.Apair.hRel) := by
  refine Hom.ext_f fun i ↦ BasedComplex.Hom.ext (Matrix.ext fun ρ x ↦ ?_)
  simp only [ControlledSeq.Hom.comp, BasedComplex.Hom.comp, Matrix.mul_apply]
  symm
  refine (Finset.sum_eq_single (⟨x.1.1, x.2⟩ : (K.WnB.C i).X) ?_ ?_).trans ?_
  · intro σ _ hσ
    change _ * (if x = (K.relIso i).toEquiv σ then (1 : ℚ) else 0) = 0
    rw [ite_eq_right, mul_zero]
    rintro rfl
    exact hσ rfl
  · intro h; exact absurd (Finset.mem_univ _) h
  · change _ * (if x = (K.relIso i).toEquiv ⟨x.1.1, x.2⟩ then (1 : ℚ) else 0) = _
    rw [ite_eq_left (by rfl), mul_one]
    rfl

/-- The flat interface `Σ = W_A ∩ W_B`. -/
abbrev Sig : ControlledSeq X :=
  K.W.restrict (fun i σ ↦ K.SA i σ ∧ K.SB i σ) fun i ↦ ((K.hA i).and (K.hB i)).isLocallyClosed

theorem hSigN : K.Sig.DimLE K.N := fun i σ ↦ K.hSig i σ.1 σ.2.1 σ.2.2

theorem hBd' : K.Apair.Bd.DimLE K.N := K.Apair.hBd

/-- The nested cells of the A-pair boundary are the flat interface. -/
def nest (i : ℕ) : CellIso (K.Sig.C i) (K.Apair.Bd.C i) where
  toEquiv :=
    { toFun σ := ⟨⟨σ.1, σ.2.1⟩, σ.2.2⟩
      invFun x := ⟨x.1.1, x.1.2, x.2⟩
      left_inv _ := rfl
      right_inv _ := rfl }
  deg_eq _ := rfl
  d_eq _ _ := rfl

theorem hsuppA (i : ℕ) : ∀ σ τ : {σ // K.SA i σ},
    cutDefect (K.hW i) (K.ψ.f i) (K.SA i) (K.hA i).isLocallyClosed σ τ ≠ 0 →
      (K.SA i σ.1 ∧ K.SB i σ.1) ∧ (K.SA i τ.1 ∧ K.SB i τ.1) := cutDefect_supp_left (hW := K.hW i) (φ := K.ψ.f i) (K.hA i) (K.hB i)
  (K.cover i) (K.loc i) (K.loc' i)

theorem hsuppB (i : ℕ) : ∀ σ τ : {σ // K.SB i σ},
    cutDefect (K.hW i) (K.ψ.f i) (K.SB i) (K.hB i).isLocallyClosed σ τ ≠ 0 →
      (K.SA i σ.1 ∧ K.SB i σ.1) ∧ (K.SA i τ.1 ∧ K.SB i τ.1) := cutDefect_supp_right (hW := K.hW i) (φ := K.ψ.f i) (K.hA i) (K.hB i)
  (K.cover i) (K.loc i) (K.loc' i)

/-- The A-side boundary structure on the flat interface. -/
abbrev bdA (i : ℕ) : BasedComplex.Hom ((K.Sig.C i).dual K.N (K.hSigN i)) (K.Sig.C i) :=
  cutBdHom (K.hW i) (K.ψ.f i) (K.SA i) (fun σ ↦ K.SA i σ ∧ K.SB i σ) (K.hA i).isLocallyClosed
    (fun _ h ↦ h.1) ((K.hA i).and (K.hB i)) (K.hSigN i) (K.hsuppA i)

/-- **The B-side boundary structure** on the flat interface (the boundary of the B-pair). -/
abbrev bdB (i : ℕ) : BasedComplex.Hom ((K.Sig.C i).dual K.N (K.hSigN i)) (K.Sig.C i) :=
  cutBdHom (K.hW i) (K.ψ.f i) (K.SB i) (fun σ ↦ K.SA i σ ∧ K.SB i σ) (K.hB i).isLocallyClosed
    (fun _ h ↦ h.2) ((K.hA i).and (K.hB i)) (K.hSigN i) (K.hsuppB i)

/-- The two sides have opposite boundary structures up to the homotopy `cutTop ψ Σ`. -/
def bdHtpy (i : ℕ) : BasedComplex.Htpy (K.bdA i) ((K.bdB i).smul (-1)) :=
  cutBdHtpy (K.hW i) (K.ψ.f i) (K.hA i) (K.hB i) (K.hSigN i) (K.cover i) (K.hsuppA i)
    (K.hsuppB i)

theorem bdHom_nest (i : ℕ) (σ τ : (K.Sig.C i).X) :
    (K.Apair.bdHom.f i).f ((K.nest i).toEquiv σ) ((K.nest i).toEquiv τ) = (K.bdA i).f σ τ :=
  rfl

section Asymptotic

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

/-- **Two-out-of-three on the excision ladder**: if `ψ` and the B-pair map are realized
equivalences, so is the left column. -/
theorem isKarEquiv_ladderL (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWnB K.ladderL) := by
  refine isKarEquiv_left (((K.W.splitSeq π K.hB).dual (asymptoticObjInvolution π X)
    ((K.N + 1 : ℕ) : ℤ))) (K.W.splitSeq π K.hA) ?_ ?_ hψ hR
  · rw [dualHom_toComplex_comp_dualityMap π K.hW K.hWnB, dualityMap_comp_toComplex]
    refine dualityMap_congr π _ fun i ↦ ?_
    exact congrArg BasedComplex.Hom.f
      (ladderLeft_comm (K.hW i) (K.ψ.f i) (K.hA i) (K.hB i) (K.loc i)).symm
  · rw [dualHom_toComplex_comp_dualityMap π K.hWB K.hW, dualityMap_comp_toComplex]
    refine dualityMap_congr π _ fun i ↦ ?_
    exact congrArg BasedComplex.Hom.f
      (ladderRight_comm (K.hW i) (K.ψ.f i) (K.hA i) (K.hB i) (K.loc i)).symm

/-- The relative cap of the A-pair is a realized equivalence. -/
theorem isKarEquiv_relHom (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.Apair.hRel K.Apair.relHom) := by
  rw [relHom_eq, ← dualHom_toComplex_comp_dualityMap π K.hWnB K.Apair.hRel]
  have : IsIso (K.relIsoHom.toComplex π) := isIso_ofCellIso π _ _
  have : IsIso (dualHom (asymptoticObjInvolution π X) ((K.N + 1 : ℕ) : ℤ)
      (K.relIsoHom.toComplex π)) :=
    inferInstanceAs (IsIso (LTheory.dualIso (asymptoticObjInvolution π X) ((K.N + 1 : ℕ) : ℤ)
      (asIso (K.relIsoHom.toComplex π))).hom)
  exact (IsKarEquiv.of_isIso _).comp (K.isKarEquiv_ladderL π hψ hR) (by simp) (by simp) (by simp)

/-- **The A-pair of a cut is a Poincaré pair** (prequotient). -/
def toSymPair (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) :
    SymPair (asymptoticObjInvolution π X) K.N :=
  K.Apair.toSymPair π (K.isKarEquiv_relHom π hψ hR)

theorem prop_mat_eq_zero {C D : BasedComplex} (e : CellIso C D) {a : C.X → X} {b : D.X → X}
    (h : ∀ σ, b (e.toEquiv σ) = a σ) : prop e.mat a b = 0 :=
  le_antisymm (prop_le_iff.mpr fun ρ σ hρσ ↦ by
    have : ρ = e.toEquiv σ := by
      by_contra h'; exact hρσ (by simp [CellIso.mat, h'])
    rw [this, h, edist_self]) bot_le

/-- **The boundary of the A-pair is the negative of the next closed complex**: if a cell
isomorphism `e : Σ ≅ L` carries the B-side boundary structure (the boundary of the B-pair) to a
Poincaré duality `ψ_L` of `L`, then `∂(A-pair) ≃ -(L, ψ_L)` (`cutBdHtpy`). -/
theorem bd_isometric (hψ : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hW K.ψ))
    (hR : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π K.hWB K.ladderR)) {L : ControlledSeq X}
    {hL : L.DimLE K.N} {ψL : ControlledSeq.Hom (L.dual K.N hL) L} (hψL : ControlledSeq.IsSymm hL ψL)
    (hPL : IsKarEquiv (𝟙 _) (𝟙 _) (dualityMap π hL ψL)) (e : ∀ i, CellIso (K.Sig.C i) (L.C i))
    (hl : ∀ i σ, L.label i ((e i).toEquiv σ) = K.W.label i σ.1)
    (hmatch : ∀ i σ τ, (ψL.f i).f ((e i).toEquiv σ) ((e i).toEquiv τ) = (K.bdB i).f σ τ) :
    SymPoincare.Isometric (K.toSymPair π hψ hR).bd (symPoincareOf π hL ψL hψL hPL).neg := by
  let c : ∀ i, CellIso (K.Apair.Bd.C i) (L.C i) := fun i ↦ (K.nest i).symm.trans (e i)
  have hc : ∀ i x, L.label i ((c i).toEquiv x) = K.Apair.Bd.label i x := fun i x ↦ hl i _
  let F : ControlledSeq.Hom K.Apair.Bd L := Hom.ofCellIso c hc
  let Fi : ControlledSeq.Hom L K.Apair.Bd := Hom.ofCellIso (fun i ↦ (c i).symm) (label_symm c hc)
  -- the transported homotopy
  have h₁ : ∀ i, (e i).transportHom (K.hSigN i) (hL i) (K.bdA i) =
      ((F.comp K.Apair.bdHom).comp (F.dual K.N K.Apair.hBd hL)).f i := fun i ↦ by
    refine CellIso.transportHom_ext _ _ _ _ _ fun σ τ ↦ ?_
    have := (c i).transportHom_apply (K.hBd' i) (hL i) (K.Apair.bdHom.f i) ((K.nest i).toEquiv σ)
      ((K.nest i).toEquiv τ)
    simp only [c, CellIso.trans_apply, CellIso.symm_apply_apply] at this
    rw [← K.bdHom_nest i, ← this, CellIso.transportHom]
    exact congrArg (fun M : BasedComplex.Hom ((L.C i).dual K.N (hL i)) (L.C i) ↦
      M.f ((e i).toEquiv σ) ((e i).toEquiv τ))
      (BasedComplex.Hom.comp_assoc ((c i).hom) (K.Apair.bdHom.f i)
        ((c i).hom.dual K.N (K.hBd' i) (hL i)))
  have h₂ : ∀ i, (e i).transportHom (K.hSigN i) (hL i) ((K.bdB i).smul (-1)) = ψL.neg.f i :=
    fun i ↦ CellIso.transportHom_ext _ _ _ _ _ fun σ τ ↦ by
      change (-1 : ℚ) • (ψL.f i).f _ _ = (-1 : ℚ) • (K.bdB i).f σ τ
      rw [hmatch]
  let Hc : ControlledSeq.Htpy ((F.comp K.Apair.bdHom).comp (F.dual K.N K.Apair.hBd hL))
      ψL.neg :=
    { h := fun i ↦ (((K.bdHtpy i).compRight ((e i).hom.dual K.N (K.hSigN i) (hL i))).compLeft
        (e i).hom).congr (h₁ i) (h₂ i)
      tendsto := by
        refine tendsto_zero_of_le K.ψ.tendsto fun i ↦ ?_
        dsimp only
        rw [Htpy.congr_h, Htpy.compLeft_h, Htpy.compRight_h, Hom.dual_f]
        change prop ((e i).mat * (_ * (e i).matᵀ)) (L.label i) (L.label i) ≤ _
        rw [CellIso.mat_transpose]
        refine prop_mul_le_of_le (b := K.Sig.label i) (prop_mul_le_of_le
          (b := K.Sig.label i) (le_of_eq (prop_mat_eq_zero (e i).symm fun ρ ↦ ?_))
          (prop_submatrix_le (u := (K.ψ.f i).f) (source := K.W.label i)
            (target := K.W.label i) Subtype.val Subtype.val) (by rw [zero_add]))
          (le_of_eq (prop_mat_eq_zero (e i) (hl i))) (by rw [add_zero])
        have := hl i ((e i).symm.toEquiv ρ)
        rw [CellIso.apply_symm_apply] at this
        exact this.symm }
  refine ⟨⟨F.toComplex π, Fi.toComplex π, by simp [symPoincareOf, toSymPair],
    by simp [symPoincareOf, toSymPair],
    Homotopy.ofEq ?_, Homotopy.ofEq ?_, homotopyCongr
      (((Hc.toHomotopy π)).compLeft (dualIso π L K.N hL).hom) ?_ ?_⟩⟩
  · change Hom.toComplex π F ≫ Hom.toComplex π Fi = 𝟙 _
    rw [← Hom.toComplex_comp, Hom.ofCellIso_comp, Hom.toComplex_id]
  · change Hom.toComplex π Fi ≫ Hom.toComplex π F = 𝟙 _
    rw [← Hom.toComplex_comp, Hom.ofCellIso_comp', Hom.toComplex_id]
  · change dualityMap π hL _ = _
    rw [← dualHom_toComplex_comp_dualityMap π K.hBd' hL, ← dualityMap_comp_toComplex]
    rfl
  · change dualityMap π hL _ = _
    rw [dualityMap_neg]
    rfl

end Asymptotic

end SeqCut

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_003

-- Source: HSFormal.Cubical.CubeFaceBased
section _Consolidated_004

@[expose] public section

/-!
# Based cube-face pairs (cubical module C8, the faces of Lemma 11.2)

`K j = I_{m+1}^{⊗j} ⊗ CPcell` with the cube top `cubeTop m j` (`PinchFace`), and its boundary
`∂K j = ∂I^j ⊗ CPcell` (`cubeCP.bdry`).

* (a) `cubeTop_deg`, `cubeTop_symm`: the top has total degree `j + 4` and is `(j+4)`-symmetric;
  `cubeTop_defect_supp`: its defect is carried by `∂K × ∂K`.  So `ψ_j := bdHomB` of the defect is
  a chain map `(∂K)^{j+3-*} → ∂K` (`cubeCP.bdHom`).
* (b) `cubePair_relEquiv`: the relative cap `C^{j+4-*}(K, ∂K) → C(K)` of the based pair, with map
  `cubeTop` on relative cochains, is a homotopy equivalence with radii `η/2`, `η`
  (`cubePair_relEquiv_propLE`): the transpose of `cubeCP.symAbsDualityLoc`.
* (c) For `j = k + 2`, the cover `∂K = R ∪ F` (rest and top face) of `∂K` is local for `ψ_j` in
  both directions (`cubeCP.bdHom_loc`, `cubeCP.bdHom_loc'`), and the right column of the
  excision ladder (the B-pair map of the top face) is a homotopy equivalence with radii `η/2`, `η`
  (`cubeFace_ladderEquiv`, `cubeFace_ladderEquiv_hom`, `cubeFace_ladderEquiv_propLE`).
* (d) The interface `F ∩ R ≅ ∂K (j - 1)` (`cubeFace_sigIso`, via `cube.topEmb`) carries the B-side
  boundary structure `cutBd ψ_j F` to `ψ_{j-1}` (`cubeFace_sigIso_bdHom`): the flag iterates.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker ENNReal

namespace BasedComplex

/-! ### Decidability of the face predicates -/

instance interval.decIsVEnd (ℓ : ℕ) : DecidablePred (interval.IsVEnd ℓ) := fun σ ↦
  inferInstanceAs (Decidable (σ = .inl 0 ∨ σ = .inl (Fin.last ℓ)))

instance cube.decBdry (ℓ n : ℕ) : DecidablePred (cube.Bdry ℓ (n := n)) := fun σ ↦
  inferInstanceAs (Decidable (∃ i, interval.IsVEnd ℓ (coord n σ i)))

instance cube.decTop (ℓ n : ℕ) : DecidablePred (cube.Top ℓ (n := n)) := fun σ ↦
  inferInstanceAs (Decidable (σ.1 = .inl (Fin.last ℓ)))

instance cube.decRest (ℓ n : ℕ) : DecidablePred (cube.Rest ℓ (n := n)) := fun σ ↦
  inferInstanceAs (Decidable (σ.1 = .inl 0 ∨ cube.Bdry ℓ σ.2))

/-! ### General facts -/

/-- Rows of a matrix that agree on the cells off a subcomplex with a chain map into the quotient
carry no defect. -/
theorem defect_eq_zero_of_rows {C : BasedComplex} {N : ℕ} (hC : C.DimLE N)
    {T : Matrix C.X C.X ℚ} {P : C.X → Prop} [DecidablePred P] (hP : C.IsSub P)
    (H : Hom (C.dual N hC) (C.restrict (fun σ ↦ ¬P σ) hP.isLocallyClosed_compl))
    (hH : ∀ σ y, H.f σ y = T σ.1 y) {x : C.X} (hx : ¬P x) (y : C.X) :
    defect C N hC T x y = 0 := by
  have hc := congr_fun (congr_fun H.comm ⟨x, hx⟩) y
  simp only [Matrix.mul_apply] at hc
  rw [defect, Matrix.sub_apply, sub_eq_zero, Matrix.mul_apply, Matrix.mul_apply,
    ← sum_subtype_eq (P := fun σ ↦ ¬P σ) (fun κ ↦ C.d x κ * T κ y)
      (fun κ h hκ ↦ hx (hP _ _ (left_ne_zero_of_mul h) hκ))]
  simp only [hH] at hc
  exact hc

theorem prodLabel_cellInj {E : Type*} : (n : ℕ) → {C D : Fin n → BasedComplex} →
    (f : ∀ i, CellInj (C i) (D i)) → (b : ∀ i, (D i).X → E) → (p : (prodComplex n C).X) →
    prodLabel n b ((CellInj.prod n f).toFun p) = prodLabel n (fun i ↦ b i ∘ (f i).toFun) p
  | 0, _, _, _, _, _ => funext fun i ↦ i.elim0
  | n + 1, _, _, f, b, ⟨p, p'⟩ => by
    change (Fin.cons (b 0 ((f 0).toFun p)) (prodLabel n (fun i ↦ b i.succ)
      ((CellInj.prod n fun i ↦ f i.succ).toFun p')) : Fin (n + 1) → E) = Fin.cons _ _
    rw [prodLabel_cellInj n (fun i ↦ f i.succ) (fun i ↦ b i.succ) p']
    rfl

/-! ### Propagation of transported equivalences -/

section Transport

variable {E E' : Type*} [PseudoEMetricSpace E] [PseudoEMetricSpace E'] {C C' D D' : BasedComplex}
  {r s : ℝ≥0∞}

theorem prop_map_le {A B : Type*} {u : Matrix B A ℚ} {a : A → E} {b : B → E} (F : E → E')
    (hF : ∀ x y, edist (F x) (F y) ≤ edist x y) : prop u (F ∘ a) (F ∘ b) ≤ prop u a b :=
  prop_le_iff.mpr fun _ _ h ↦ (hF _ _).trans (edist_le_prop h)

/-- Radii survive `1`-Lipschitz maps of the labels. -/
theorem HtpyEquiv.PropLE.map {e : HtpyEquiv C D} {a : C.X → E} {b : D.X → E}
    (he : e.PropLE a b r s) (F : E → E') (hF : ∀ x y, edist (F x) (F y) ≤ edist x y) :
    e.PropLE (F ∘ a) (F ∘ b) r s :=
  ⟨(prop_map_le F hF).trans he.hom, (prop_map_le F hF).trans he.inv,
    (prop_map_le F hF).trans he.homInv, (prop_map_le F hF).trans he.invHom⟩

theorem CellIso.prop_mat {e : CellIso C D} {a : C.X → E} {b : D.X → E}
    (h : ∀ σ, b (e.toEquiv σ) = a σ) {r : ℝ≥0∞} : prop e.mat a b ≤ r :=
  prop_le_iff.mpr fun ρ σ hρσ ↦ by
    have : ρ = e.toEquiv σ := by
      by_contra h'; exact hρσ (by simp [CellIso.mat, h'])
    rw [this, h, edist_self]
    exact zero_le

/-- Radii survive transport along cell isomorphisms matching the labels. -/
theorem HtpyEquiv.PropLE.transport {N : ℕ} {hC : C.DimLE N} {f : HtpyEquiv (C.dual N hC) D}
    {a : C.X → E} {b : D.X → E} (hf : f.PropLE a b r s) (eC : CellIso C C') (eD : CellIso D D')
    (hC' : C'.DimLE N) {a' : C'.X → E} {b' : D'.X → E} (ha : ∀ σ, a' (eC.toEquiv σ) = a σ)
    (hb : ∀ σ, b' (eD.toEquiv σ) = b σ) : (f.transport eC eD hC').PropLE a' b' r s := by
  have h₁ : prop (eC.symm.dual hC' hC).mat a' a ≤ 0 :=
    CellIso.prop_mat fun σ ↦ by rw [← ha, CellIso.dual_apply, CellIso.apply_symm_apply]
  have h₂ : prop (eC.symm.dual hC' hC).symm.mat a a' ≤ 0 :=
    CellIso.prop_mat fun σ ↦ ha σ
  have h₃ : prop eD.mat b b' ≤ 0 := CellIso.prop_mat hb
  have h₄ : prop eD.symm.mat b' b ≤ 0 :=
    CellIso.prop_mat fun σ ↦ by rw [← hb, CellIso.apply_symm_apply]
  refine ⟨?_, ?_, ?_, ?_⟩
  · change prop (eD.mat * (f.hom.f * (eC.symm.dual hC' hC).mat)) a' b' ≤ r
    exact prop_mul_le_of_le (prop_mul_le_of_le h₁ hf.hom (by rw [zero_add])) h₃
      (by rw [add_zero])
  · change prop (((eC.symm.dual hC' hC).symm.mat * f.inv.f) * eD.symm.mat) b' a' ≤ r
    exact prop_mul_le_of_le h₄ (prop_mul_le_of_le hf.inv h₂ (by rw [add_zero]))
      (by rw [zero_add])
  · rw [HtpyEquiv.transport, HtpyEquiv.trans_homInv_h, HtpyEquiv.trans_homInv_h]
    simp only [CellIso.htpyEquiv, HtpyEquiv.ofIso, Htpy.ofEq_h, Matrix.zero_mul,
      Matrix.mul_zero, add_zero, zero_add]
    exact prop_mul_le_of_le (prop_mul_le_of_le h₁ hf.homInv (by rw [zero_add])) h₂
      (by rw [add_zero])
  · rw [HtpyEquiv.transport, HtpyEquiv.trans_invHom_h, HtpyEquiv.trans_invHom_h]
    simp only [CellIso.htpyEquiv, HtpyEquiv.ofIso, Htpy.ofEq_h, Matrix.zero_mul,
      Matrix.mul_zero, add_zero, zero_add]
    exact prop_mul_le_of_le (prop_mul_le_of_le h₄ hf.invHom (by rw [zero_add])) h₃
      (by rw [add_zero])

end Transport

/-! ### Cube faces -/

section CubeFaces

variable {ℓ : ℕ}

/-- A boundary cell of `I_ℓ^{⊗n}` has a vertex coordinate, so degree `< n`. -/
theorem cube.deg_lt_of_bdry : (n : ℕ) → {σ : (cube ℓ n).X} → cube.Bdry ℓ σ →
    (cube ℓ n).deg σ + 1 ≤ n
  | 0, _, ⟨i, _⟩ => i.elim0
  | n + 1, ⟨σ₀, σ'⟩, h => by
    change (interval ℓ).deg σ₀ + (cube ℓ n).deg σ' + 1 ≤ n + 1
    rcases (cube.bdry_succ_iff ℓ _).mp h with h₀ | h'
    · have h₁ : (interval ℓ).deg σ₀ = 0 := by rcases h₀ with rfl | rfl <;> rfl
      have h₂ : (cube ℓ n).deg σ' ≤ n := cube.dimLE n ℓ σ'
      omega
    · have h₁ : (cube ℓ n).deg σ' + 1 ≤ n := cube.deg_lt_of_bdry n h'
      have h₂ : (interval ℓ).deg σ₀ ≤ 1 := dimLE_oneDim σ₀
      omega

variable (m : ℕ)

/-- The relative cells `C(Iⁿ, ∂Iⁿ)` are the non-boundary cells of the cube. -/
theorem cube.not_bdry_iff (n : ℕ) (y : (cube (m + 1) n).X) :
    ¬cube.Bdry (m + 1) y ↔ ∃ x, (cubeRelInj m n).toFun x = y := by
  rw [cubeRelInj, CellInj.prod_range_iff, cube.Bdry, not_exists]
  refine forall_congr' fun i ↦ ⟨fun h ↦ ⟨⟨_, h⟩, rfl⟩, ?_⟩
  rintro ⟨x, hx⟩
  rw [← hx]
  exact x.2

end CubeFaces

/-! ### (a) The cube top: degree, symmetry and the support of its defect -/

section CubeTop

variable (m : ℕ)

theorem cubeTop_dimLE (j : ℕ) : ((cube (m + 1) j).tensor CPcell).DimLE (j + 3 + 1) :=
  (cube.dimLE j (m + 1)).tensor CPcell.dimLE

theorem cubeCP.isSub_bdry (j : ℕ) :
    ((cube (m + 1) j).tensor CPcell).IsSub fun x ↦ cube.Bdry (m + 1) x.1 :=
  isSub_fst (cube.isSub_bdry (m + 1))

/-- The top has total degree `j + 4`. -/
theorem cubeTop_deg (j : ℕ) {σ τ : ((cube (m + 1) j).tensor CPcell).X}
    (h : cubeTop m j σ τ ≠ 0) :
    ((cube (m + 1) j).tensor CPcell).deg σ + ((cube (m + 1) j).tensor CPcell).deg τ =
      j + 3 + 1 := by
  obtain ⟨x, c⟩ := σ
  obtain ⟨y, c'⟩ := τ
  rw [cubeTop, koszul, mul_diagonal, kronecker_apply] at h
  have h₁ := cubeSym_deg m j (left_ne_zero_of_mul (left_ne_zero_of_mul h))
  have h₂ := CPcell.φ.deg0 c c' (right_ne_zero_of_mul (left_ne_zero_of_mul h))
  have h₃ := CPcell.dimLE c'
  change ((CPcell.deg c : ℕ) : ℤ) = ((4 - CPcell.deg c' : ℕ) : ℤ) + 0 at h₂
  change (cube (m + 1) j).deg x + CPcell.deg c + ((cube (m + 1) j).deg y + CPcell.deg c') =
    j + 3 + 1
  omega

/-- **The top is `(j+4)`-symmetric** (it is the restriction of the torus duality to a box). -/
theorem cubeTop_symm (j : ℕ) (σ τ : ((cube (m + 1) j).tensor CPcell).X) :
    ((-1 : ℚ) ^ (j + 3 + 1 + 1)) ^ ((cube (m + 1) j).tensor CPcell).deg σ * cubeTop m j τ σ =
      cubeTop m j σ τ := by
  classical
  have h : m + 1 < m + 2 := Nat.lt_succ_self _
  have hP := (torusCP.isSub_WB (m + 2) j (fun _ ↦ 0) (fun _ ↦ m + 1) fun _ ↦ h).isLocallyClosed
  rw [← torusCP.cutTop_boxIso m (m + 2) h (fun _ ↦ 0) hP,
    ← torusCP.cutTop_boxIso m (m + 2) h (fun _ ↦ 0) hP,
    ← (torusCP.boxIso (m + 2) m h (fun _ ↦ 0) hP).deg_eq σ]
  simp only [cutTop, submatrix_apply]
  exact (isSymm_iff _).mp (torusCP.duality (m + 2) j).symm _ _

/-- On relative rows the top is the symmetric B-pair duality `cubeCP.symAbsDuality`. -/
theorem cubeTop_relInj (j : ℕ) (x : ((cubeRel m j).tensor CPcell).X)
    (y : ((cube (m + 1) j).tensor CPcell).X) :
    cubeTop m j ((cubeRelInj m j).toFun x.1, x.2) y = (cubeCP.symAbsDuality m j).hom.f x y := by
  obtain ⟨x, c⟩ := x
  obtain ⟨y, c'⟩ := y
  simp only [cubeTop, cubeCP.symAbsDuality, HtpyEquiv.dualTensor_hom_f, koszul, mul_diagonal,
    kronecker_apply]
  rw [cubeSym_relInj]
  rfl

/-- The relative cells `C(K, ∂K) ≅ C(Iʲ, ∂Iʲ) ⊗ CPcell`. -/
def cubeCP.relIso (j : ℕ) : CellIso ((cubeRel m j).tensor CPcell)
    (((cube (m + 1) j).tensor CPcell).restrict (fun x ↦ ¬cube.Bdry (m + 1) x.1)
      (cubeCP.isSub_bdry m j).isLocallyClosed_compl) :=
  ((cubeRelInj m j).tensor (CellInj.id CPcell)).toIso _ _ fun σ ↦ by
    constructor
    · intro hσ
      obtain ⟨p, hp⟩ := (cube.not_bdry_iff m j σ.1).mp hσ
      exact ⟨(p, σ.2), Prod.ext hp rfl⟩
    · rintro ⟨p, rfl⟩
      exact (cube.not_bdry_iff m j _).mpr ⟨p.1, rfl⟩

@[simp] theorem cubeCP.relIso_apply (j : ℕ) (x : ((cubeRel m j).tensor CPcell).X) :
    ((cubeCP.relIso m j).toEquiv x).1 = ((cubeRelInj m j).toFun x.1, x.2) := rfl

/-- **The controlled absolute B-pair duality** `C^{j+4-*}(K) ≃ C(K, ∂K)` (local inverse). -/
def cubeCP.absEquiv (j : ℕ) :
    HtpyEquiv (((cube (m + 1) j).tensor CPcell).dual (j + 3 + 1) (cubeTop_dimLE m j))
      (((cube (m + 1) j).tensor CPcell).restrict (fun x ↦ ¬cube.Bdry (m + 1) x.1)
        (cubeCP.isSub_bdry m j).isLocallyClosed_compl) :=
  (cubeCP.symAbsDualityLoc m j).transport (CellIso.refl _) (cubeCP.relIso m j) (cubeTop_dimLE m j)

theorem cubeCP.absEquiv_hom_f (j : ℕ) (σ : {x : ((cube (m + 1) j).tensor CPcell).X //
    ¬cube.Bdry (m + 1) x.1}) (y : ((cube (m + 1) j).tensor CPcell).X) :
    (cubeCP.absEquiv m j).hom.f σ y = cubeTop m j σ.1 y := by
  obtain ⟨x, rfl⟩ := (cubeCP.relIso m j).toEquiv.surjective σ
  rw [cubeCP.absEquiv]
  rw [show y = (CellIso.refl _).toEquiv y from rfl, HtpyEquiv.transport_hom_f_apply,
    cubeCP.symAbsDualityLoc_hom_f, cubeCP.relIso_apply, cubeTop_relInj]
  rfl

/-- **(a) The defect of the cube top is carried by `∂K × ∂K`.** -/
theorem cubeTop_defect_supp (j : ℕ) {x y : ((cube (m + 1) j).tensor CPcell).X}
    (h : defect ((cube (m + 1) j).tensor CPcell) (j + 3 + 1)
      ((cube.dimLE j (m + 1)).tensor CPcell.dimLE) (cubeTop m j) x y ≠ 0) :
    cube.Bdry (m + 1) x.1 ∧ cube.Bdry (m + 1) y.1 := by
  have rows : ∀ x, ¬cube.Bdry (m + 1) x.1 → ∀ y, defect ((cube (m + 1) j).tensor CPcell)
      (j + 3 + 1) ((cube.dimLE j (m + 1)).tensor CPcell.dimLE) (cubeTop m j) x y = 0 :=
    fun x hx y ↦ defect_eq_zero_of_rows _ (cubeCP.isSub_bdry m j) (cubeCP.absEquiv m j).hom
      (cubeCP.absEquiv_hom_f m j) hx y
  refine ⟨by_contra fun hx ↦ h (rows x hx y), by_contra fun hy ↦ h ?_⟩
  rw [← defect_symm (cubeTop_dimLE m j) (fun σ τ h ↦ cubeTop_deg m j h) (cubeTop_symm m j),
    rows y hy x, mul_zero]

end CubeTop

/-! ### (b) The relative cap of the based cube pair -/

section RelCap

variable (m : ℕ)

/-- **(b) The relative cap `C^{j+4-*}(K, ∂K) ≃ C(K)` of the based cube pair**: the transpose of
the controlled absolute B-pair duality; its map is the top on relative cochains
(`cubePair_relEquiv_hom_f`). -/
def cubePair_relEquiv (j : ℕ) :
    HtpyEquiv ((((cube (m + 1) j).tensor CPcell).restrict (fun x ↦ ¬cube.Bdry (m + 1) x.1)
        (cubeCP.isSub_bdry m j).isLocallyClosed_compl).dual (j + 3 + 1)
        ((cubeTop_dimLE m j).restrict _ _))
      ((cube (m + 1) j).tensor CPcell) :=
  (cubeCP.absEquiv m j).transpose (cubeTop_dimLE m j) ((cubeTop_dimLE m j).restrict _ _)

theorem cubePair_relEquiv_hom_f (j : ℕ) :
    (cubePair_relEquiv m j).hom.f = (cubeTop m j).submatrix id Subtype.val := by
  ext σ τ
  rw [cubePair_relEquiv, HtpyEquiv.transpose_hom, transpose_f_apply, cubeCP.absEquiv_hom_f,
    submatrix_apply]
  exact cubeTop_symm m j σ τ.1

/-- The map of `cubePair_relEquiv` is the relative cap `relHomB` of the based pair. -/
theorem cubePair_relEquiv_hom (j : ℕ) :
    (cubePair_relEquiv m j).hom = relHomB (cubeTop_dimLE m j) (fun _ _ h ↦ cubeTop_deg m j h)
      (cubeCP.isSub_bdry m j) (fun _ _ h ↦ cubeTop_defect_supp m j h) :=
  Hom.ext (by rw [cubePair_relEquiv_hom_f, relHomB_f])

variable (L : ℝ) [Fact (0 < L)] (M : ℕ) [NeZero M] (h : m + 1 < M)

theorem cubeCP.absEquiv_propLE (j : ℕ) (a : Fin j → Fin M) :
    (cubeCP.absEquiv m j).PropLE
      (fun q ↦ prodLabel j (fun i ↦ interval.arcLabel L M m h (a i)) q.1)
      (fun q ↦ prodLabel j (fun i ↦ interval.arcLabel L M m h (a i)) q.1.1)
      (ENNReal.ofReal (mesh L M / 2)) (ENNReal.ofReal (mesh L M)) :=
  (cubeCP.symAbsDualityLoc_propLE L M m h j a).transport _ _ _ (fun _ ↦ rfl)
    fun x ↦ prodLabel_cellInj j _ _ x.1

/-- **(b) Radii of the relative cap**: `η/2` (maps) and `η` (homotopies) for the product labels
of the arcs (cells of `K` and, through `Subtype.val`, of `C(K, ∂K)`). -/
theorem cubePair_relEquiv_propLE (j : ℕ) (a : Fin j → Fin M) :
    (cubePair_relEquiv m j).PropLE
      (fun q ↦ prodLabel j (fun i ↦ interval.arcLabel L M m h (a i)) q.1.1)
      (fun q ↦ prodLabel j (fun i ↦ interval.arcLabel L M m h (a i)) q.1)
      (ENNReal.ofReal (mesh L M / 2)) (ENNReal.ofReal (mesh L M)) :=
  (cubeCP.absEquiv_propLE m L M h j a).transpose

end RelCap

/-! ### The boundary structure `ψ_j` on `∂K` -/

section BdHom

variable (m : ℕ)

/-- `∂K = ∂Iʲ ⊗ CPcell`. -/
abbrev cubeCP.bdry (j : ℕ) : BasedComplex :=
  ((cube (m + 1) j).tensor CPcell).restrict (fun x ↦ cube.Bdry (m + 1) x.1)
    (cubeCP.isSub_bdry m j).isLocallyClosed

theorem cubeCP.dimLE_bdry (j : ℕ) : (cubeCP.bdry m j).DimLE (j + 3) := fun σ ↦ by
  have h₁ : (cube (m + 1) j).deg σ.1.1 + 1 ≤ j := cube.deg_lt_of_bdry j σ.2
  have h₂ : CPcell.deg σ.1.2 ≤ 4 := CPcell.dimLE σ.1.2
  change (cube (m + 1) j).deg σ.1.1 + CPcell.deg σ.1.2 ≤ j + 3
  omega

/-- **The boundary structure** `ψ_j : (∂K)^{j+3-*} → ∂K` of the based cube pair: the defect of
the top on `∂K` (`bdHomB`). -/
def cubeCP.bdHom (j : ℕ) :
    Hom ((cubeCP.bdry m j).dual (j + 3) (cubeCP.dimLE_bdry m j)) (cubeCP.bdry m j) :=
  bdHomB (cubeTop_dimLE m j) (fun _ _ h ↦ cubeTop_deg m j h) (cubeCP.isSub_bdry m j)
    (fun _ _ h ↦ cubeTop_defect_supp m j h) (cubeCP.dimLE_bdry m j)

theorem cubeCP.bdHom_f (j : ℕ) (σ τ : (cubeCP.bdry m j).X) :
    (cubeCP.bdHom m j).f σ τ = defect ((cube (m + 1) j).tensor CPcell) (j + 3 + 1)
      ((cube.dimLE j (m + 1)).tensor CPcell.dimLE) (cubeTop m j) σ.1 τ.1 := rfl

theorem cubeCP.isSymm_bdHom (j : ℕ) : IsSymm (cubeCP.dimLE_bdry m j) (cubeCP.bdHom m j) :=
  isSymm_bdHomB (cubeTop_dimLE m j) (fun _ _ h ↦ cubeTop_deg m j h) (cubeTop_symm m j)
    (cubeCP.isSub_bdry m j) (fun _ _ h ↦ cubeTop_defect_supp m j h) (cubeCP.dimLE_bdry m j)

/-- The defect of the cube top is the defect of `cubeSym` tensored with `φ_CP`. -/
theorem defect_cubeTop_apply (j : ℕ) (x y : (cube (m + 1) j).X) (c c' : CPcell.X) :
    defect ((cube (m + 1) j).tensor CPcell) (j + 3 + 1)
      ((cube.dimLE j (m + 1)).tensor CPcell.dimLE) (cubeTop m j) (x, c) (y, c') =
    defect (cube (m + 1) j) j (cube.dimLE j (m + 1)) (cubeSym m j) x y * CPcell.φ.f c c' *
      (-1) ^ ((cube (m + 1) j).deg y * (CPcell.deg c' + 4)) := by
  rw [cubeTop, defect_kronecker (cube.dimLE j (m + 1)) CPcell.dimLE _ _
      (fun σ τ h ↦ cubeSym_deg m j h),
    defect_hom CPcell.φ, kronecker_zero, add_zero, koszul, mul_diagonal, kronecker_apply]

/-- The defect of `cubeSym` is carried by `∂Iʲ × ∂Iʲ`. -/
theorem cubeSym_defect_supp (j : ℕ) {x y : (cube (m + 1) j).X}
    (h : defect (cube (m + 1) j) j (cube.dimLE j (m + 1)) (cubeSym m j) x y ≠ 0) :
    cube.Bdry (m + 1) x ∧ cube.Bdry (m + 1) y :=
  cubeTop_defect_supp m j (x := (x, 1)) (y := (y, 1)) (by
    rw [defect_cubeTop_apply, CPcell.φ_f]
    simp [h])

/-- The defect of the interval top `symMat` is diagonal. -/
theorem interval.defect_symMat_eq {x y : (interval (m + 1)).X}
    (h : defect (interval (m + 1)) 1 dimLE_oneDim (interval.symMat m) x y ≠ 0) : x = y := by
  have hd := defect_deg (N := 0) dimLE_oneDim (fun _ _ h ↦ interval.symMat_deg m h) h
  rcases x with v | e
  · rcases y with w | f
    · by_contra hvw
      have hvw' : v ≠ w := fun h' ↦ hvw (by rw [h'])
      apply h
      rw [defect, Matrix.sub_apply, Matrix.mul_apply, Matrix.mul_apply, sub_eq_zero]
      simp [Fintype.sum_sum_type, interval.symMat, sgn, mul_diagonal, Function.swap]
      rw [← sub_eq_zero, ← Finset.sum_neg_distrib, ← Finset.sum_sub_distrib]
      refine Finset.sum_eq_zero fun e _ ↦ ?_
      split_ifs <;> subst_vars <;> simp_all
    · simp at hd
  · simp at hd

end BdHom

/-! ### (c) The top-face cut of `∂K (k + 2)` -/

section Cut

variable (m k : ℕ)

/-- **Locality of the boundary structure** for the cover `∂K = R ∪ F` (rest and top face). -/
theorem cubeTop_defect_local {x y : ((cube (m + 1) (k + 2)).tensor CPcell).X}
    (h : defect ((cube (m + 1) (k + 2)).tensor CPcell) (k + 2 + 3 + 1)
      ((cube.dimLE (k + 2) (m + 1)).tensor CPcell.dimLE) (cubeTop m (k + 2)) x y ≠ 0) :
    (¬cube.Top (m + 1) y.1 → cube.Rest (m + 1) x.1) ∧
      (¬cube.Rest (m + 1) y.1 → cube.Top (m + 1) x.1) := by
  obtain ⟨hx, hy⟩ := cubeTop_defect_supp m (k + 2) h
  obtain ⟨⟨x₀, x'⟩, c⟩ := x
  obtain ⟨⟨y₀, y'⟩, c'⟩ := y
  rw [defect_cubeTop_apply] at h
  have hs := left_ne_zero_of_mul (left_ne_zero_of_mul h)
  rw [defect_congr (C := cube (m + 1) (k + 2)) _ (show k + 2 = 1 + (k + 1) by omega)
    (dimLE_oneDim.tensor (cube.dimLE (k + 1) (m + 1)))] at hs
  change defect ((interval (m + 1)).tensor (cube (m + 1) (k + 1))) (1 + (k + 1)) _
    ((interval.symMat m ⊗ₖ cubeSym m (k + 1)) * koszul _ _ (k + 1)) (x₀, x') (y₀, y') ≠ 0 at hs
  rw [defect_kronecker dimLE_oneDim (cube.dimLE (k + 1) (m + 1)) _ _
      (fun σ τ h ↦ interval.symMat_deg m h), koszul, mul_diagonal, Matrix.add_apply, kronecker_apply,
    kronecker_apply] at hs
  have hs' := left_ne_zero_of_mul hs
  by_cases h₁ : defect (interval (m + 1)) 1 dimLE_oneDim (interval.symMat m) x₀ y₀ = 0
  · rw [h₁, zero_mul, zero_add] at hs'
    obtain ⟨hx', hy'⟩ := cubeSym_defect_supp m (k + 1) (right_ne_zero_of_mul hs')
    exact ⟨fun _ ↦ Or.inr hx', fun hr ↦ (hr (Or.inr hy')).elim⟩
  · obtain rfl := interval.defect_symMat_eq m h₁
    replace hx := (cube.bdry_succ_iff _ _).1 hx
    replace hy := (cube.bdry_succ_iff _ _).1 hy
    simp only [cube.Top, cube.Rest, interval.IsVEnd, cube.bdry_succ_iff] at hx hy ⊢
    tauto

/-- The rest `R` of `∂K`, as a subcomplex of `∂K`. -/
theorem cubeFace.isSub_rest :
    (cubeCP.bdry m (k + 2)).IsSub fun x ↦ cube.Rest (m + 1) x.1.1 :=
  IsSub.restrict_pred (cubeCP.isSub_bdry m (k + 2)).isLocallyClosed
    (isSub_fst (D := CPcell) (cube.isSub_rest (m + 1)))

/-- The top face `F` of `∂K`, as a subcomplex of `∂K`. -/
theorem cubeFace.isSub_top :
    (cubeCP.bdry m (k + 2)).IsSub fun x ↦ cube.Top (m + 1) x.1.1 :=
  IsSub.restrict_pred (cubeCP.isSub_bdry m (k + 2)).isLocallyClosed
    (isSub_fst (D := CPcell) (cube.isSub_top (m + 1)))

theorem cubeFace.cover (σ : (cubeCP.bdry m (k + 2)).X) :
    cube.Rest (m + 1) σ.1.1 ∨ cube.Top (m + 1) σ.1.1 :=
  ((cube.bdry_iff_top_or_rest (m + 1) σ.1.1).mp σ.2).symm

theorem cubeCP.bdHom_loc (σ τ : (cubeCP.bdry m (k + 2)).X)
    (h : (cubeCP.bdHom m (k + 2)).f σ τ ≠ 0) (hτ : ¬cube.Top (m + 1) τ.1.1) :
    cube.Rest (m + 1) σ.1.1 :=
  (cubeTop_defect_local m k h).1 hτ

theorem cubeCP.bdHom_loc' (σ τ : (cubeCP.bdry m (k + 2)).X)
    (h : (cubeCP.bdHom m (k + 2)).f σ τ ≠ 0) (hτ : ¬cube.Rest (m + 1) τ.1.1) :
    cube.Top (m + 1) σ.1.1 :=
  (cubeTop_defect_local m k h).2 hτ

/-- The interface `R ∩ F` has dimension `≤ k + 4`. -/
theorem cubeFace.hSig (σ : (cubeCP.bdry m (k + 2)).X) (hA : cube.Rest (m + 1) σ.1.1)
    (hB : cube.Top (m + 1) σ.1.1) : (cubeCP.bdry m (k + 2)).deg σ ≤ k + 4 := by
  obtain ⟨⟨⟨x₀, x'⟩, c⟩, hσ⟩ := σ
  have hx' := ((cube.top_and_rest_iff (m + 1) (by omega) _).mp ⟨hB, hA⟩).2
  change x₀ = _ at hB
  subst hB
  have h₁ : (cube (m + 1) (k + 1)).deg x' + 1 ≤ k + 1 := cube.deg_lt_of_bdry (k + 1) hx'
  have h₂ : CPcell.deg c ≤ 4 := CPcell.dimLE c
  change (0 + (cube (m + 1) (k + 1)).deg x') + CPcell.deg c ≤ k + 4
  omega

end Cut

/-- Corestriction of a cellular injection to a locally closed set containing its image. -/
def CellInj.codRestrict {C D : BasedComplex} (f : CellInj C D) (P : D.X → Prop) [DecidablePred P]
    (hP : D.IsLocallyClosed P) (h : ∀ x, P (f.toFun x)) : CellInj C (D.restrict P hP) where
  toFun x := ⟨f.toFun x, h x⟩
  inj _ _ hxy := f.inj (congrArg Subtype.val hxy)
  deg_eq := f.deg_eq
  d_eq := f.d_eq

section FaceIso

variable (m k : ℕ)

/-- The top-face embedding `K (k+1) → ∂K (k+2)`, `x ↦ (v_{m+1}, x)`. -/
def cubeFace.topInj : CellInj ((cube (m + 1) (k + 1)).tensor CPcell) (cubeCP.bdry m (k + 2)) :=
  ((CellInj.ofEmb (cube.topEmb (m + 1) (n := k + 1))).tensor (CellInj.id CPcell)).codRestrict _ _
    fun _ ↦ ⟨0, Or.inr rfl⟩

theorem cubeFace.topInj_apply (p : ((cube (m + 1) (k + 1)).tensor CPcell).X) :
    ((cubeFace.topInj m k).toFun p).1 = ((Sum.inl (Fin.last (m + 1)), p.1), p.2) := rfl

/-- **The top face** `F ≅ K (k+1)`. -/
def cubeFace.topIso : CellIso ((cube (m + 1) (k + 1)).tensor CPcell)
    ((cubeCP.bdry m (k + 2)).restrict (fun x ↦ cube.Top (m + 1) x.1.1)
      (cubeFace.isSub_top m k).isLocallyClosed) :=
  (cubeFace.topInj m k).toIso _ _ fun σ ↦ by
    obtain ⟨⟨⟨x₀, x'⟩, c⟩, hσ⟩ := σ
    constructor
    · intro h
      change x₀ = _ at h
      subst h
      exact ⟨(x', c), rfl⟩
    · rintro ⟨p, hp⟩
      rw [← hp]
      rfl

/-- **The interior of the top face** `F ∖ R ≅ C(Iᵏ⁺¹, ∂) ⊗ CPcell`. -/
def cubeFace.relIso : CellIso ((cubeRel m (k + 1)).tensor CPcell)
    ((cubeCP.bdry m (k + 2)).restrict (fun x ↦ ¬cube.Rest (m + 1) x.1.1)
      (cubeFace.isSub_rest m k).isLocallyClosed_compl) :=
  ((cubeFace.topInj m k).comp ((cubeRelInj m (k + 1)).tensor (CellInj.id CPcell))).toIso _ _
    fun σ ↦ by
    obtain ⟨⟨⟨x₀, x'⟩, c⟩, hσ⟩ := σ
    constructor
    · intro h
      have hT := (cubeFace.cover m k ⟨((x₀, x'), c), hσ⟩).resolve_left h
      change x₀ = _ at hT
      subst hT
      have hb : ¬cube.Bdry (m + 1) x' := fun hb ↦ h (.inr hb)
      obtain ⟨p, rfl⟩ := (cube.not_bdry_iff m (k + 1) x').mp hb
      exact ⟨(p, c), rfl⟩
    · rintro ⟨⟨p, c'⟩, hp⟩
      rw [← hp]
      rintro (h | h)
      · have := congrArg Fin.val (Sum.inl_injective h)
        simp at this
      · exact (cube.not_bdry_iff m (k + 1) _).mpr ⟨p, rfl⟩ h

/-- The interface `R ∩ F ≅ ∂K (k+1)` (the flag iterates, `cube.rest_topEmb_iff`). -/
def cubeFace.sigIsoInv : CellIso (cubeCP.bdry m (k + 1))
    ((cubeCP.bdry m (k + 2)).restrict
      (fun x ↦ cube.Rest (m + 1) x.1.1 ∧ cube.Top (m + 1) x.1.1)
      ((cubeFace.isSub_rest m k).and (cubeFace.isSub_top m k)).isLocallyClosed) :=
  ((cubeFace.topInj m k).comp (CellInj.subtype _ _)).toIso _ _ fun σ ↦ by
    obtain ⟨⟨⟨x₀, x'⟩, c⟩, hσ⟩ := σ
    constructor
    · rintro ⟨hR, hT⟩
      have hx' := ((cube.top_and_rest_iff (m + 1) (by omega) _).mp ⟨hT, hR⟩).2
      change x₀ = _ at hT
      subst hT
      exact ⟨⟨(x', c), hx'⟩, rfl⟩
    · rintro ⟨⟨⟨p, c'⟩, hp'⟩, hp⟩
      rw [← hp]
      exact ⟨.inr hp', rfl⟩

end FaceIso

section Ladder

variable (m k : ℕ)

/-- **(c) The B-pair of the top-face cut** `C^{k+5-*}(F) ≃ C(F, F ∩ R)`, with map the right column
`ladderRight ψ_{k+2}` of the excision ladder (`cubeFace_ladderEquiv_hom`): the transport of the
controlled B-pair duality of `K (k+1)` along `F ≅ K (k+1)`. -/
def cubeFace_ladderEquiv :
    HtpyEquiv (((cubeCP.bdry m (k + 2)).restrict (fun x ↦ cube.Top (m + 1) x.1.1)
        (cubeFace.isSub_top m k).isLocallyClosed).dual (k + 2 + 3)
        ((cubeCP.dimLE_bdry m (k + 2)).restrict _ _))
      ((cubeCP.bdry m (k + 2)).restrict (fun x ↦ ¬cube.Rest (m + 1) x.1.1)
        (cubeFace.isSub_rest m k).isLocallyClosed_compl) :=
  (cubeCP.symAbsDualityLoc m (k + 1)).transport (cubeFace.topIso m k) (cubeFace.relIso m k)
    ((cubeCP.dimLE_bdry m (k + 2)).restrict _ _)

theorem cubeFace_ladderEquiv_hom :
    (cubeFace_ladderEquiv m k).hom = ladderRight (cubeCP.dimLE_bdry m (k + 2))
      (cubeCP.bdHom m (k + 2)) (cubeFace.isSub_rest m k) (cubeFace.isSub_top m k)
      (cubeCP.bdHom_loc m k) := by
  refine Hom.ext (Matrix.ext fun ρ σ ↦ ?_)
  obtain ⟨x, rfl⟩ := (cubeFace.relIso m k).toEquiv.surjective ρ
  obtain ⟨y, rfl⟩ := (cubeFace.topIso m k).toEquiv.surjective σ
  rw [cubeFace_ladderEquiv, HtpyEquiv.transport_hom_f_apply, cubeCP.symAbsDualityLoc_hom_f,
    ladderRight, Hom.restrictDual_f, submatrix_apply, cubeCP.bdHom_f, ← cubeTop_relInj]
  exact (defect_cubeTop_top m (k + 1) _ _ _ _).symm

variable (L : ℝ) [Fact (0 < L)] (M : ℕ) [NeZero M] (h : m + 1 < M)

/-- **(c) Radii of the B-pair of the top-face cut**: `η/2` and `η` for the product labels of the
arcs (cells through `Subtype.val`). -/
theorem cubeFace_ladderEquiv_propLE (a : Fin (k + 2) → Fin M) :
    (cubeFace_ladderEquiv m k).PropLE
      (fun q ↦ prodLabel (k + 2) (fun i ↦ interval.arcLabel L M m h (a i)) q.1.1.1)
      (fun q ↦ prodLabel (k + 2) (fun i ↦ interval.arcLabel L M m h (a i)) q.1.1.1)
      (ENNReal.ofReal (mesh L M / 2)) (ENNReal.ofReal (mesh L M)) := by
  let F : (Fin (k + 1) → AddCircle L) → Fin (k + 2) → AddCircle L := fun u ↦
    Fin.cons (α := fun _ ↦ AddCircle L) (interval.arcLabel L M m h (a 0) (.inl (Fin.last (m + 1))))
      u
  have hF : ∀ u v, edist (F u) (F v) ≤ edist u v := fun u v ↦
    (edist_cons_le _ _ u v).trans (by rw [edist_self, max_eq_right (zero_le)])
  refine ((cubeCP.symAbsDualityLoc_propLE L M m h (k + 1) fun i ↦ a i.succ).map F hF).transport
    _ _ _ (fun _ ↦ rfl) fun x ↦ ?_
  change F (prodLabel (k + 1) (fun i ↦ interval.arcLabel L M m h (a i.succ))
    ((cubeRelInj m (k + 1)).toFun x.1)) = F _
  exact congrArg F (prodLabel_cellInj (k + 1) _ _ x.1)

end Ladder

/-! ### (d) The interface carries the next boundary structure -/

section Interface

variable (m k : ℕ)

/-- **(d) The interface `R ∩ F ≅ ∂K (k+1)`** (via `cube.topEmb`). -/
def cubeFace_sigIso : CellIso ((cubeCP.bdry m (k + 2)).restrict
      (fun x ↦ cube.Rest (m + 1) x.1.1 ∧ cube.Top (m + 1) x.1.1)
      ((cubeFace.isSub_rest m k).and (cubeFace.isSub_top m k)).isLocallyClosed)
    (cubeCP.bdry m (k + 1)) :=
  (cubeFace.sigIsoInv m k).symm

theorem cubeFace_sigIso_label (σ) :
    ((cubeFace_sigIso m k).toEquiv σ).1.1 = σ.1.1.1.2 := by
  obtain ⟨x, rfl⟩ := (cubeFace.sigIsoInv m k).toEquiv.surjective σ
  rw [cubeFace_sigIso, CellIso.symm_apply_apply]
  rfl

/-- The top of the B-side on the top face is the next cube top (`defect_cubeTop_top`). -/
theorem cubeFace.cutTop_topIso :
    (cutTop (N := k + 4) (cubeCP.dimLE_bdry m (k + 2)) (cubeCP.bdHom m (k + 2))
      (fun x ↦ cube.Top (m + 1) x.1.1)).submatrix (cubeFace.topIso m k).toEquiv
      (cubeFace.topIso m k).toEquiv = cubeTop m (k + 1) := by
  ext p q
  exact defect_cubeTop_top m (k + 1) p.1 q.1 p.2 q.2

/-- **(d) The flag iterates**: the interface isomorphism carries the B-side boundary structure
`cutBd ψ_{k+2} F` of the top-face cut to `ψ_{k+1}`. -/
theorem cubeFace_sigIso_bdHom (σ τ) :
    (cubeCP.bdHom m (k + 1)).f ((cubeFace_sigIso m k).toEquiv σ)
      ((cubeFace_sigIso m k).toEquiv τ) =
    cutBd (N := k + 4) (cubeCP.dimLE_bdry m (k + 2)) (cubeCP.bdHom m (k + 2))
      (fun x ↦ cube.Top (m + 1) x.1.1)
      (fun x ↦ cube.Rest (m + 1) x.1.1 ∧ cube.Top (m + 1) x.1.1)
      (cubeFace.isSub_top m k).isLocallyClosed (fun _ h ↦ h.2) σ τ := by
  obtain ⟨x, rfl⟩ := (cubeFace.sigIsoInv m k).toEquiv.surjective σ
  obtain ⟨y, rfl⟩ := (cubeFace.sigIsoInv m k).toEquiv.surjective τ
  rw [cubeFace_sigIso, CellIso.symm_apply_apply, CellIso.symm_apply_apply, cubeCP.bdHom_f,
    cutBd, submatrix_apply, cutDefect_eq_defect]
  have := congr_fun (congr_fun (defect_submatrix (cubeFace.topIso m k) (cubeTop_dimLE m (k + 1))
    ((cubeCP.dimLE_bdry m (k + 2)).restrict _ (cubeFace.isSub_top m k).isLocallyClosed)
    (cutTop (N := k + 4) (cubeCP.dimLE_bdry m (k + 2)) (cubeCP.bdHom m (k + 2))
      (fun x ↦ cube.Top (m + 1) x.1.1))) x.1) y.1
  rw [cubeFace.cutTop_topIso, submatrix_apply] at this
  exact this

end Interface

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_004

-- Source: HSFormal.Cubical.CutSupport
section _Consolidated_005

@[expose] public section

/-!
# Supports of realized controlled sequences (cubical module C8)

* `ControlledSeq.LabelsNear A S`: the labels of `A` approach `S` uniformly; then every realized
  object `A.obj π r` lies in `𝒜_S(X)` (`isSupported_obj`).
* `inIdeal_hom`: a realized matrix sequence lies in the ideal `I_S` when the labels of the
  endpoints of its nonzero entries approach `S` uniformly (manuscript §2, `inIdeal_map_iff`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.LTheory HSFormal.Compression
  Metric AsymptoticCategory AsymptoticObject
open scoped ENNReal Topology Pointwise

namespace BasedComplex.ControlledSeq

variable {X : Type} [PseudoEMetricSpace X]

/-- The labels of `A` approach `S` uniformly. -/
def LabelsNear (A : ControlledSeq X) (S : Set X) : Prop :=
  Tendsto (fun i ↦ ⨆ σ, infEDist (A.label i σ) S) atTop (𝓝 0)

theorem LabelsNear.mono {A : ControlledSeq X} {S T : Set X} (h : A.LabelsNear S) (hST : S ⊆ T) :
    A.LabelsNear T :=
  tendsto_zero_of_le h fun _ ↦ iSup_mono fun _ ↦ infEDist_anti hST

/-- Labels of a restriction. -/
theorem labelsNear_restrict (A : ControlledSeq X) {P : ∀ i, (A.C i).X → Prop}
    [∀ i, DecidablePred (P i)] (hP : ∀ i, (A.C i).IsLocallyClosed (P i)) {S : Set X}
    (h : Tendsto (fun i ↦ ⨆ (σ) (_ : P i σ), infEDist (A.label i σ) S) atTop (𝓝 0)) :
    (A.restrict P hP).LabelsNear S :=
  tendsto_zero_of_le h fun i ↦ iSup_le fun σ ↦
    le_iSup₂_of_le (f := fun σ (_ : P i σ) ↦ infEDist (A.label i σ) S) σ.1 σ.2 le_rfl

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) [MulAction H X] [IsIsometricSMul H X]

omit [∀ i, Fintype (G i)] in
theorem isSupported_obj {A : ControlledSeq X} {S : Set X} (hS : ∀ h : H, h • S = S)
    (hA : A.LabelsNear S) (r : ℤ) : (A.obj π r).IsSupported S :=
  tendsto_zero_of_le hA fun i ↦ iSup_le fun b ↦ by
    rw [fullLabel, infEDist_smul_of_invariant hS]
    exact le_iSup (fun σ ↦ infEDist (A.label i σ) S) _

theorem supportProperty_obj {A : ControlledSeq X} {S : Set X} (hS : ∀ h : H, h • S = S)
    (hA : A.LabelsNear S) (r : ℤ) :
    supportProperty S (AsymptoticCategory.functor.obj (A.obj π r)) :=
  isSupported_obj π hS hA r

/-- **Realized matrices in the ideal `I_S`**: the endpoints of the nonzero entries approach `S`. -/
theorem inIdeal_hom {A B : ControlledSeq X} (u : ∀ i, Matrix (B.C i).X (A.C i).X ℚ) (hu)
    (r r' : ℤ) {S : Set X} (hS : ∀ h : H, h • S = S)
    (h : Tendsto (fun i ↦ ⨆ (κ) (σ) (_ : u i κ σ ≠ 0),
      max (infEDist (B.label i κ) S) (infEDist (A.label i σ) S)) atTop (𝓝 0)) :
    InIdeal S (AsymptoticCategory.functor.map (hom (A := A) (B := B) π u hu r r')) := by
  refine (inIdeal_map_iff _).mpr (tendsto_zero_of_le h fun i ↦ endpointDist_le_iff.mpr ?_)
  intro c a hca
  rw [hom_val] at hca
  obtain ⟨-, hne⟩ := sheet_apply_ne_zero hca
  have hle : max (infEDist (B.label i ((cellEquiv (B.C i) r').symm c.1).1) S)
      (infEDist (A.label i ((cellEquiv (A.C i) r).symm a.1).1) S) ≤
      ⨆ (κ) (σ) (_ : u i κ σ ≠ 0), max (infEDist (B.label i κ) S) (infEDist (A.label i σ) S) :=
    le_iSup₂_of_le (f := fun κ σ ↦ ⨆ (_ : u i κ σ ≠ 0),
      max (infEDist (B.label i κ) S) (infEDist (A.label i σ) S)) _ _ (le_iSup_of_le hne le_rfl)
  rw [fullLabel, fullLabel, infEDist_smul_of_invariant hS, infEDist_smul_of_invariant hS]
  exact ⟨(le_max_left _ _).trans hle, (le_max_right _ _).trans hle⟩

end BasedComplex.ControlledSeq

end HSFormal.Cubical

end
end

end _Consolidated_005

-- Source: HSFormal.Cubical.CylinderInvariance
section _Consolidated_006

@[expose] public section

/-!
# Homotopy invariance of controlled Poincaré complexes (cubical module C7, Lemma 11.1)

Manuscript Lemma 11.1 (l. 914): a homotopy of control labels gives equal classes in
`L(𝒜_G(X))`. A sequence of based symmetric dualities `Φ i : SymDuality (C i) N _` with labels
`ℓ i : (C i).X → X` is *controlled* (`IsControlledDuality`) when `d`, `φ`, the inverse `ψ` and
both homotopies have propagation `→ 0`; it then realizes (`SeqDual`) a strictly symmetric
Poincaré complex `toAsymptotic` in `𝒜_G(X)`.

* `IsUnifControlledDuality.cls_eq_of_steps`: labellings `ℓ i 0, …, ℓ i (k i)`, controlling
  uniformly in the step, with `sup_{j,σ} d(ℓ i (j+1) σ, ℓ i j σ) → 0`, give equal end classes.
* `IsUnifControlledDuality.cls_eq_of_homotopy` (**Lemma 11.1**): a family `ℓ i t`, `t ∈ [0,1]`,
  controlling uniformly in `t` and uniformly equicontinuous in `t`.
* `IsControlledDuality.cls_eq_of_homotopic`: cells with centres in a compact `K`, controlled
  over `K`, labelled by `f ∘ centre`; homotopic `f₀ ≃ f₁ : K → X` give equal classes
  (compactness gives both uniformities). `torusCP.cls_eq_of_homotopic` is the germ
  `Tⁿ_{m_i} ⊗ CPcell` over `(ℝ/Lℤ)ⁿ`.

Instead of the prism `C_i ⊗ I_{k_i}` of the manuscript we telescope in the L-group: on
`k i + 1` copies of `C i` (`blocks`), the copy `j` labelled by `ℓ i j`, the cuts at the first and
last copies are `P⁰`, `P¹`, and the shift of copies `j ↦ j + 1` (controlled by the step size) is an
isometry between the complementary cuts; so `[P⁰] + [R] = [R'] + [P¹]` with `[R] = [R']`. The
L-group computation happens over the prequotient `asymptoticObjInvCat` and is pushed to
`𝒜_G(X)` by `asymptoticQuotInv`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal.Cubical

open Filter Matrix CategoryTheory CategoryTheory.Limits HSFormal.LTheory HSFormal.Compression
open scoped ENNReal Topology Kronecker

/-- The prequotient `AsymptoticObject π X` with the transpose involution as an `InvCat`; the
quotient functor `asymptoticQuotInv` is a morphism to `asymptoticInvCat π X`. -/
abbrev asymptoticObjInvCat {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]
    [∀ i, Fintype (G i)] (π : ∀ i, G i →* H) (X : Type) [MulAction H X] [PseudoEMetricSpace X] :
    InvCat where
  carrier := AsymptoticObject π X
  inv := asymptoticObjInvolution π X
  unitary A B := ⟨{ toBinaryBicone := AsymptoticObject.biprodBicone A B
                    isBilimit := isBinaryBilimitOfTotal _ (AsymptoticObject.biprodBicone_total A B)
                    star_inl := rfl
                    star_inr := rfl }⟩

namespace BasedComplex

namespace ControlledSeq

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {A B : ControlledSeq X}

@[simp] theorem Hom.comp_f_f {B' : ControlledSeq X} (G : Hom B B') (F : Hom A B) (i : ℕ) :
    ((G.comp F).f i).f = (G.f i).f * (F.f i).f := rfl

theorem Hom.toComplex_eq_zero {F : Hom A B} (hF : ∀ i, (F.f i).f = 0) : F.toComplex π = 0 := by
  ext r
  rw [HomologicalComplex.zero_f, Hom.toComplex_f]
  exact hom_eq_zero _ F.tendsto fun i κ σ _ _ ↦ by rw [hF]; rfl

end ControlledSeq

/-- The labels `ℓ` control the complexes `C i`, the duality maps `φ_i`, their inverses `ψ_i` and
both homotopies `ψ φ ≃ 1`, `φ ψ ≃ 1`: all propagations tend to zero. -/
structure IsControlledDuality {X : Type*} [PseudoEMetricSpace X] {C : ℕ → BasedComplex}
    {N : ℕ} {hN : ∀ i, (C i).DimLE N} (Φ : ∀ i, SymDuality (C i) N (hN i))
    (ℓ : ∀ i, (C i).X → X) : Prop where
  d : PropTendsto (fun i ↦ (C i).d) ℓ ℓ
  hom : PropTendsto (fun i ↦ (Φ i).hom.f) ℓ ℓ
  inv : PropTendsto (fun i ↦ (Φ i).inv.f) ℓ ℓ
  homInv : PropTendsto (fun i ↦ (Φ i).homInv.h) ℓ ℓ
  invHom : PropTendsto (fun i ↦ (Φ i).invHom.h) ℓ ℓ

namespace IsControlledDuality

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {C : ℕ → BasedComplex} {N : ℕ} {hN : ∀ i, (C i).DimLE N} {Φ : ∀ i, SymDuality (C i) N (hN i)}
  {ℓ : ∀ i, (C i).X → X} (h : IsControlledDuality Φ ℓ)

/-- The controlled sequence `(C i, ℓ i)`. -/
abbrev seq : ControlledSeq X := ⟨C, ℓ, h.d⟩

/-- The controlled symmetric duality `(Φ i)` on `(C i, ℓ i)`. -/
abbrev symDuality : h.seq.SymDuality N hN :=
  ControlledSeq.SymDuality.ofSeq Φ h.hom h.inv h.homInv h.invHom

/-- The controlled Poincaré complex `(C, ℓ, φ)` over the prequotient. -/
abbrev toSymPoincare : SymPoincare (asymptoticObjInvCat π X).inv N :=
  h.symDuality.symPoincareObj π

/-- The controlled Poincaré complex `(C, ℓ, φ)` in `𝒜_G(X)`. -/
abbrev toAsymptotic : SymPoincare (asymptoticInvCat π X).inv N := h.symDuality.symPoincare π

open ControlledSeq

theorem cls_toAsymptotic :
    Lconc.cls (h.toAsymptotic π) =
      Lconc.map (asymptoticQuotInv π X : asymptoticObjInvCat π X ⟶ asymptoticInvCat π X)
        (Lconc.cls (h.toSymPoincare π)) :=
  (Lconc.map_cls (A := asymptoticObjInvCat π X) (B := asymptoticInvCat π X) _ _).symm

/-- The class depends only on the labelling. -/
theorem cls_toAsymptotic_congr {ℓ' : ∀ i, (C i).X → X} (h' : IsControlledDuality Φ ℓ')
    (e : ℓ = ℓ') : Lconc.cls (h.toAsymptotic π) = Lconc.cls (h'.toAsymptotic π) := by
  subst e; rfl

theorem toSymPoincare_p : (h.toSymPoincare π).p = 𝟙 _ := rfl
theorem toSymPoincare_φ :
    (h.toSymPoincare π).φ = (dualIso π h.seq N hN).hom ≫ h.symDuality.hom.toComplex π := rfl

/-- A controlled chain idempotent `e` with `φ eᵀ = e φ` is a reducing idempotent. -/
theorem isReducing (e : h.seq.Hom h.seq) (he : ∀ i, (e.f i).f * (e.f i).f = (e.f i).f)
    (hadj : ∀ i, (Φ i).hom.f * (e.f i).fᵀ = (e.f i).f * (Φ i).hom.f) :
    (h.toSymPoincare π).IsReducing (e.toComplex π) where
  idem := by
    rw [← Hom.toComplex_comp]
    exact Hom.toComplex_congr fun i ↦ by simpa using he i
  comm := by simp
  adj := by
    rw [toSymPoincare_φ]
    rw [dualHom_toComplex _ N hN hN]
    simp only [Category.assoc, Iso.inv_hom_id_assoc, ← Hom.toComplex_comp]
    congr 1
    exact Hom.toComplex_congr fun i ↦ by simp; exact hadj i

variable {D : ℕ → BasedComplex} {hD : ∀ i, (D i).DimLE N} {Ψ : ∀ i, SymDuality (D i) N (hD i)}
  {m : ∀ i, (D i).X → X} (h' : IsControlledDuality Ψ m)

/-- Cuts of two realizations are isometric, hence have equal classes, if controlled chain maps
`F`, `G` restrict to inverse isomorphisms between the summands `e_A`, `e_B` carrying `φ` to `ψ`. -/
theorem cls_cut_eq_cls_cut {eA : h.seq.Hom h.seq} {eB : h'.seq.Hom h'.seq}
    (heA : (h.toSymPoincare π).IsReducing (eA.toComplex π))
    (heB : (h'.toSymPoincare π).IsReducing (eB.toComplex π))
    (F : h.seq.Hom h'.seq) (G : h'.seq.Hom h.seq)
    (hF : ∀ i, (eB.f i).f * ((F.f i).f * (eA.f i).f) = (F.f i).f)
    (hG : ∀ i, (eA.f i).f * ((G.f i).f * (eB.f i).f) = (G.f i).f)
    (hGF : ∀ i, (G.f i).f * (F.f i).f = (eA.f i).f)
    (hFG : ∀ i, (F.f i).f * (G.f i).f = (eB.f i).f)
    (hconj : ∀ i, (F.f i).f * ((eA.f i).f * ((Φ i).hom.f * (F.f i).fᵀ)) =
      (eB.f i).f * (Ψ i).hom.f) :
    Lconc.cls ((h.toSymPoincare π).cut heA) = Lconc.cls ((h'.toSymPoincare π).cut heB) := by
  refine Lconc.cls_eq_of_isometry (SymPoincare.HomotopyIsometry.ofEq (F.toComplex π)
    (G.toComplex π) ?_ ?_ ?_ ?_ ?_)
  · simp only [Category.id_comp, ← Hom.toComplex_comp]
    exact Hom.toComplex_congr fun i ↦ by simpa [Matrix.mul_assoc] using hF i
  · simp only [Category.id_comp, ← Hom.toComplex_comp]
    exact Hom.toComplex_congr fun i ↦ by simpa [Matrix.mul_assoc] using hG i
  · simp only [Category.id_comp, ← Hom.toComplex_comp]
    exact Hom.toComplex_congr fun i ↦ by simpa [Matrix.mul_assoc] using hGF i
  · simp only [Category.id_comp, ← Hom.toComplex_comp]
    exact Hom.toComplex_congr fun i ↦ by simpa [Matrix.mul_assoc] using hFG i
  · simp only [ControlledSeq.dualityMap]
    rw [dualHom_toComplex _ N hN hD]
    simp only [Category.assoc, Iso.inv_hom_id_assoc, ← Hom.toComplex_comp]
    congr 1
    exact Hom.toComplex_congr fun i ↦ by simp [Matrix.mul_assoc]; exact hconj i

/-- Splitting along complementary controlled idempotents. -/
theorem cls_eq_cls_cut_add {e e' : h.seq.Hom h.seq}
    (he : (h.toSymPoincare π).IsReducing (e.toComplex π))
    (he' : (h.toSymPoincare π).IsReducing (e'.toComplex π))
    (hsum : ∀ i, (e.f i).f + (e'.f i).f = 1) (h₁ : ∀ i, (e'.f i).f * (e.f i).f = 0)
    (h₂ : ∀ i, (e.f i).f * (e'.f i).f = 0) :
    Lconc.cls (h.toSymPoincare π) =
      Lconc.cls ((h.toSymPoincare π).cut he) + Lconc.cls ((h.toSymPoincare π).cut he') := by
  have h₁₂ : e.toComplex π ≫ e'.toComplex π = 0 := by
    rw [← Hom.toComplex_comp]; exact Hom.toComplex_eq_zero h₁
  have h₂₁ : e'.toComplex π ≫ e.toComplex π = 0 := by
    rw [← Hom.toComplex_comp]; exact Hom.toComplex_eq_zero h₂
  rw [← Lconc.cls_cut_add _ he he' h₁₂ h₂₁, Lconc.cls_cut_of_eq]
  rw [toSymPoincare_p, Category.id_comp]
  ext r
  simp only [HomologicalComplex.add_f_apply, Hom.toComplex_f, HomologicalComplex.id_f]
  erw [← hom_add]
  exact (hom_congr (funext hsum) _ _ _ _).trans hom_one

end IsControlledDuality

/-! ### Disjoint copies -/

section Blocks

variable {C : BasedComplex} {ι ι' : Type} [Fintype ι] [DecidableEq ι] [Fintype ι']
  [DecidableEq ι'] {N : ℕ}

/-- `ι` disjoint copies `C ⊗ ℚ^ι` of `C`. -/
@[reducible]
def blocks (C : BasedComplex) (ι : Type) [Fintype ι] [DecidableEq ι] : BasedComplex where
  X := C.X × ι
  deg p := C.deg p.1
  d := C.d ⊗ₖ (1 : Matrix ι ι ℚ)
  d_deg := by
    rintro ⟨σ, j⟩ ⟨τ, j'⟩ h
    rw [kronecker_apply] at h
    exact C.d_deg σ τ (left_ne_zero_of_mul h)
  d_d := by rw [← mul_kronecker_mul, C.d_d, Matrix.one_mul, zero_kronecker]

theorem DimLE.blocks (hC : C.DimLE N) : (C.blocks ι).DimLE N := fun p ↦ hC p.1

theorem blocks_dual_d (hC : C.DimLE N) :
    ((C.blocks ι).dual N hC.blocks).d = (C.dual N hC).d ⊗ₖ (1 : Matrix ι ι ℚ) := by
  ext ⟨a, j⟩ ⟨b, j'⟩
  rw [dual_d_apply, kronecker_apply, dual_d_apply]
  change (-1) ^ N * ((-1) ^ C.deg b * (C.d b a * (1 : Matrix ι ι ℚ) j' j)) =
    (-1) ^ N * ((-1) ^ C.deg b * C.d b a) * (1 : Matrix ι ι ℚ) j j'
  rcases eq_or_ne j j' with rfl | h
  · simp
  · simp [one_apply_ne h, one_apply_ne h.symm]

/-- `φ ⊗ 1`, `ψ ⊗ 1` and the homotopies `⊗ 1` on `ι` copies. -/
def SymDuality.blocks {hC : C.DimLE N} (P : SymDuality C N hC) (ι : Type) [Fintype ι]
    [DecidableEq ι] : SymDuality (C.blocks ι) N hC.blocks where
  hom := ⟨P.hom.f ⊗ₖ 1, by rintro ⟨σ, j⟩ ⟨τ, j'⟩ h; exact P.hom.deg0 σ τ (left_ne_zero_of_mul h),
    by rw [blocks_dual_d hC, ← mul_kronecker_mul, ← mul_kronecker_mul, P.hom.comm]⟩
  inv := ⟨P.inv.f ⊗ₖ 1, by rintro ⟨σ, j⟩ ⟨τ, j'⟩ h; exact P.inv.deg0 σ τ (left_ne_zero_of_mul h),
    by rw [blocks_dual_d hC, ← mul_kronecker_mul, ← mul_kronecker_mul, P.inv.comm]⟩
  homInv := ⟨P.homInv.h ⊗ₖ 1,
    by rintro ⟨σ, j⟩ ⟨τ, j'⟩ h; exact P.homInv.deg1 σ τ (left_ne_zero_of_mul h), by
      change P.inv.f ⊗ₖ 1 * P.hom.f ⊗ₖ 1 - 1 =
        ((C.blocks ι).dual N hC.blocks).d * P.homInv.h ⊗ₖ (1 : Matrix ι ι ℚ) +
          P.homInv.h ⊗ₖ 1 * ((C.blocks ι).dual N hC.blocks).d
      rw [blocks_dual_d hC, ← mul_kronecker_mul, ← mul_kronecker_mul, ← mul_kronecker_mul,
        ← one_kronecker_one, Matrix.mul_one, ← sub_kronecker, ← add_kronecker]
      exact congrArg (· ⊗ₖ (1 : Matrix ι ι ℚ)) P.homInv.eq⟩
  invHom := ⟨P.invHom.h ⊗ₖ 1,
    by rintro ⟨σ, j⟩ ⟨τ, j'⟩ h; exact P.invHom.deg1 σ τ (left_ne_zero_of_mul h), by
      change P.hom.f ⊗ₖ 1 * P.inv.f ⊗ₖ 1 - 1 =
        C.d ⊗ₖ 1 * P.invHom.h ⊗ₖ (1 : Matrix ι ι ℚ) + P.invHom.h ⊗ₖ 1 * C.d ⊗ₖ 1
      rw [← mul_kronecker_mul, ← mul_kronecker_mul, ← mul_kronecker_mul,
        ← one_kronecker_one, Matrix.mul_one, ← sub_kronecker, ← add_kronecker]
      exact congrArg (· ⊗ₖ (1 : Matrix ι ι ℚ)) P.invHom.eq⟩
  symm := by
    refine (isSymm_iff _).mpr ?_
    rintro ⟨a, j⟩ ⟨b, j'⟩
    change _ * (P.hom.f b a * (1 : Matrix ι ι ℚ) j' j) = P.hom.f a b * (1 : Matrix ι ι ℚ) j j'
    rw [← mul_assoc, (isSymm_iff _).mp P.symm a b]
    rcases eq_or_ne j j' with rfl | h
    · rfl
    · simp [one_apply_ne h, one_apply_ne h.symm]

theorem SymDuality.blocks_hom_f {hC : C.DimLE N} (P : SymDuality C N hC) :
    (P.blocks ι).hom.f = P.hom.f ⊗ₖ 1 := rfl

/-- The chain map `1 ⊗ D` between copies. -/
@[simps]
def blocksMap (C : BasedComplex) (D : Matrix ι' ι ℚ) : Hom (C.blocks ι) (C.blocks ι') where
  f := (1 : Matrix C.X C.X ℚ) ⊗ₖ D
  deg0 := by
    rintro ⟨σ, j⟩ ⟨τ, j'⟩ h
    rw [kronecker_apply] at h
    obtain rfl : σ = τ := by by_contra h'; exact h (by simp [one_apply_ne h'])
    simp
  comm := by
    change C.d ⊗ₖ 1 * _ = _ * C.d ⊗ₖ 1
    rw [← mul_kronecker_mul, ← mul_kronecker_mul]
    simp

/-- The inclusion of the copy `j`. -/
@[simps]
def blocksIncl (C : BasedComplex) (j : ι) : Hom C (C.blocks ι) where
  f := Matrix.of fun p σ ↦ if p.2 = j then (1 : Matrix C.X C.X ℚ) p.1 σ else 0
  deg0 := by
    rintro ⟨σ, j'⟩ τ h
    simp only [of_apply, ne_eq, ite_eq_right_iff, Classical.not_imp] at h
    obtain rfl : σ = τ := by by_contra h'; exact h.2 (one_apply_ne h')
    simp
  comm := by
    ext ⟨κ, j'⟩ σ
    simp [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, apply_ite]
    split_ifs <;> simp_all

/-- The projection onto the copy `j`. -/
@[simps]
def blocksProj (C : BasedComplex) (j : ι) : Hom (C.blocks ι) C where
  f := (blocksIncl C j).fᵀ
  deg0 p σ h := ((blocksIncl C j).deg0 σ p h).symm
  comm := by
    ext σ ⟨κ, j'⟩
    simp [Matrix.mul_apply, Fintype.sum_prod_type, Matrix.one_apply, apply_ite]
    split_ifs <;> simp_all

end Blocks

/-! ### Propagation on copies -/

section BlockProp

variable {X : Type*} [PseudoEMetricSpace X] {A B ι ι' : Type*}

theorem prop_kronecker_one_le [DecidableEq ι] (u : Matrix B A ℚ) (a : ι → A → X) (b : ι → B → X) :
    prop (u ⊗ₖ (1 : Matrix ι ι ℚ)) (fun p ↦ a p.2 p.1) (fun q ↦ b q.2 q.1) ≤
      ⨆ j, prop u (a j) (b j) := by
  refine prop_le_iff.mpr ?_
  rintro ⟨κ, j'⟩ ⟨σ, j⟩ h
  rw [kronecker_apply] at h
  obtain rfl : j' = j := by_contra fun hne ↦ h (by simp [one_apply_ne hne])
  exact (edist_le_prop (left_ne_zero_of_mul h)).trans (le_iSup (fun j ↦ prop u (a j) (b j)) j')

theorem prop_one_kronecker_le [DecidableEq A] (D : Matrix ι' ι ℚ) (a : ι → A → X)
    (b : ι' → A → X) :
    prop ((1 : Matrix A A ℚ) ⊗ₖ D) (fun p ↦ a p.2 p.1) (fun q ↦ b q.2 q.1) ≤
      ⨆ (j') (j) (_ : D j' j ≠ 0) (σ), edist (b j' σ) (a j σ) := by
  refine prop_le_iff.mpr ?_
  rintro ⟨κ, j'⟩ ⟨σ, j⟩ h
  rw [kronecker_apply] at h
  obtain rfl : κ = σ := by_contra fun hne ↦ h (by simp [one_apply_ne hne])
  exact le_iSup_of_le j' <| le_iSup_of_le j <| le_iSup_of_le (right_ne_zero_of_mul h) <|
    le_iSup_of_le κ le_rfl

theorem prop_one_kronecker_diagonal [DecidableEq A] [DecidableEq ι] (v : ι → ℚ) (L : A × ι → X) :
    prop ((1 : Matrix A A ℚ) ⊗ₖ diagonal v) L L = 0 := by
  rw [← diagonal_one, diagonal_kronecker_diagonal, prop_diagonal]

theorem prop_blocksIncl_le {C : BasedComplex} {ι : Type} [Fintype ι] [DecidableEq ι] (j : ι)
    (a : C.X → X) (b : ι → C.X → X) :
    prop (blocksIncl C j).f a (fun q ↦ b q.2 q.1) ≤ ⨆ σ, edist (b j σ) (a σ) := by
  refine prop_le_iff.mpr ?_
  rintro ⟨κ, j'⟩ σ h
  simp only [blocksIncl_f, of_apply, ne_eq, ite_eq_right_iff, Classical.not_imp] at h
  obtain ⟨rfl, h⟩ := h
  obtain rfl : κ = σ := by_contra fun hne ↦ h (one_apply_ne hne)
  exact le_iSup (fun σ ↦ edist (b j' σ) (a σ)) κ

end BlockProp

/-! ### Indicators and the shift -/

section Scalar

variable {ι : Type*} [DecidableEq ι] {n : ℕ}

/-- The diagonal indicator of `S`. -/
def indMat (S : ι → Prop) [DecidablePred S] : Matrix ι ι ℚ := diagonal fun j ↦ if S j then 1 else 0

variable (S S' : ι → Prop) [DecidablePred S] [DecidablePred S']

theorem indMat_mul_indMat [Fintype ι] : indMat S * indMat S' = indMat fun j ↦ S j ∧ S' j := by
  rw [indMat, indMat, indMat, diagonal_mul_diagonal]
  congr 1
  ext j
  split_ifs <;> simp_all

theorem indMat_add_indMat_not : indMat S + indMat (fun j ↦ ¬S j) = 1 := by
  rw [indMat, indMat, diagonal_add, ← diagonal_one]
  congr 1
  ext j
  split_ifs <;> simp_all

theorem indMat_mul_self [Fintype ι] : indMat S * indMat S = indMat S := by
  rw [indMat, diagonal_mul_diagonal]
  congr 1
  ext j
  split_ifs <;> simp

theorem indMat_transpose : (indMat S)ᵀ = indMat S := diagonal_transpose _

/-- The shiftMat `e_b ↦ e_{b+1}` on `Fin (n + 1)`, killing the last basis vector. -/
def shiftMat (n : ℕ) : Matrix (Fin (n + 1)) (Fin (n + 1)) ℚ :=
  of fun a b ↦ if (a : ℕ) = b + 1 then 1 else 0

theorem sum_ite_val_eq_succ (a : Fin (n + 1)) (f : Fin (n + 1) → ℚ) :
    ∑ x : Fin (n + 1), (if (a : ℕ) = (x : ℕ) + 1 then f x else 0) =
      if h : (a : ℕ) = 0 then 0 else f ⟨a - 1, by omega⟩ := by
  split_ifs with h
  · exact Finset.sum_eq_zero fun x _ ↦ ite_eq_right (by omega)
  · rw [Fintype.sum_eq_single ⟨a - 1, by omega⟩ fun x hx ↦ ite_eq_right fun h' ↦ hx (Fin.ext (by
      simp; omega)), ite_eq_left (by simp; omega)]

theorem sum_ite_succ_eq_val (b : Fin (n + 1)) (f : Fin (n + 1) → ℚ) :
    ∑ x : Fin (n + 1), (if (x : ℕ) = (b : ℕ) + 1 then f x else 0) =
      if h : (b : ℕ) = n then 0 else f ⟨b + 1, by omega⟩ := by
  split_ifs with h
  · exact Finset.sum_eq_zero fun x _ ↦ ite_eq_right (by omega)
  · rw [Fintype.sum_eq_single ⟨b + 1, by omega⟩ fun x hx ↦ ite_eq_right fun h' ↦ hx (Fin.ext (by
      simp; omega)), ite_eq_left rfl]

theorem shiftMat_ne_zero {a b : Fin (n + 1)} (h : shiftMat n a b ≠ 0) : (a : ℕ) = b + 1 := by
  by_contra h'
  simp [shiftMat, h'] at h

theorem shiftMat_mul_transpose : shiftMat n * (shiftMat n)ᵀ = indMat (fun a ↦ ¬a = 0) := by
  ext a a'
  simp only [shiftMat, indMat, Matrix.mul_apply, transpose_apply, of_apply, diagonal_apply, mul_ite,
    mul_one, mul_zero, sum_ite_val_eq_succ, Fin.ext_iff, Fin.val_zero]
  split_ifs <;> first | rfl | (simp; done) | (exfalso; omega)

theorem transpose_mul_shiftMat :
    (shiftMat n)ᵀ * shiftMat n = indMat (fun a ↦ ¬a = Fin.last n) := by
  ext b b'
  simp only [shiftMat, indMat, Matrix.mul_apply, transpose_apply, of_apply, diagonal_apply, ite_mul,
    one_mul, zero_mul, sum_ite_succ_eq_val, Fin.ext_iff, Fin.val_last]
  split_ifs <;> first | rfl | (simp; done) | (exfalso; omega)

theorem shiftMat_mul_indMat : shiftMat n * indMat (fun a ↦ ¬a = Fin.last n) = shiftMat n := by
  ext a b
  simp only [shiftMat, indMat, mul_diagonal, of_apply, Fin.ext_iff, Fin.val_last]
  split_ifs <;> first | (simp; done) | (exfalso; omega)

theorem indMat_mul_shiftMat : indMat (fun a ↦ ¬a = 0) * shiftMat n = shiftMat n := by
  ext a b
  simp only [shiftMat, indMat, diagonal_mul, of_apply, Fin.ext_iff, Fin.val_zero]
  split_ifs <;> first | (simp; done) | (exfalso; omega)

theorem transpose_shiftMat_mul_indMat :
    (shiftMat n)ᵀ * indMat (fun a ↦ ¬a = 0) = (shiftMat n)ᵀ := by
  rw [← indMat_transpose, ← transpose_mul, indMat_mul_shiftMat]

theorem indMat_mul_transpose_shiftMat :
    indMat (fun a ↦ ¬a = Fin.last n) * (shiftMat n)ᵀ = (shiftMat n)ᵀ := by
  rw [← indMat_transpose, ← transpose_mul, shiftMat_mul_indMat]

end Scalar

section BlockIncl

variable {C : BasedComplex} {ι : Type} [Fintype ι] [DecidableEq ι] (j : ι)

theorem blocksIncl_transpose_mul : (blocksIncl C j).fᵀ * (blocksIncl C j).f = 1 := by
  ext σ τ
  simp only [blocksIncl_f, Matrix.mul_apply, transpose_apply, of_apply, Fintype.sum_prod_type, Matrix.one_apply,
    mul_ite, mul_one, mul_zero]
  by_cases h : σ = τ
  · subst h; simp
  · simp [h, Ne.symm h]

theorem blocksIncl_mul_transpose :
    (blocksIncl C j).f * (blocksIncl C j).fᵀ = (1 : Matrix C.X C.X ℚ) ⊗ₖ indMat (· = j) := by
  ext ⟨κ, a⟩ ⟨σ, b⟩
  simp only [blocksIncl_f, Matrix.mul_apply, transpose_apply, of_apply, kronecker_apply, indMat,
    diagonal_apply, Matrix.one_apply]
  split_ifs <;> simp_all [Finset.sum_ite_eq]

theorem indMat_mul_blocksIncl :
    (1 : Matrix C.X C.X ℚ) ⊗ₖ indMat (· = j) * (blocksIncl C j).f = (blocksIncl C j).f := by
  rw [← blocksIncl_mul_transpose, Matrix.mul_assoc, blocksIncl_transpose_mul, Matrix.mul_one]

theorem blocksIncl_transpose_mul_indMat :
    (blocksIncl C j).fᵀ * (1 : Matrix C.X C.X ℚ) ⊗ₖ indMat (· = j) = (blocksIncl C j).fᵀ := by
  rw [← blocksIncl_mul_transpose, ← Matrix.mul_assoc, blocksIncl_transpose_mul, Matrix.one_mul]

theorem blocksIncl_conj (u : Matrix C.X C.X ℚ) :
    (blocksIncl C j).f * (u * (blocksIncl C j).fᵀ) =
      (1 : Matrix C.X C.X ℚ) ⊗ₖ indMat (· = j) * u ⊗ₖ (1 : Matrix ι ι ℚ) := by
  ext ⟨κ, a⟩ ⟨σ, b⟩
  simp only [blocksIncl_f, Matrix.mul_apply, transpose_apply, of_apply, kronecker_apply, indMat,
    diagonal_apply, Matrix.one_apply, Fintype.sum_prod_type]
  rcases eq_or_ne a j with rfl | ha
  · rcases eq_or_ne b a with rfl | hb
    · simp [Finset.sum_ite_eq]
    · simp [hb, Ne.symm hb]
  · simp [ha]

end BlockIncl

/-! ### Uniform control -/

/-- The labellings `ℓ i t` control the complexes, the dualities, their inverses and both
homotopies uniformly in `t : T i`. -/
structure IsUnifControlledDuality {X : Type*} [PseudoEMetricSpace X] {C : ℕ → BasedComplex}
    {N : ℕ} {hN : ∀ i, (C i).DimLE N} (Φ : ∀ i, SymDuality (C i) N (hN i)) {T : ℕ → Type*}
    (ℓ : ∀ i, T i → (C i).X → X) : Prop where
  d : Tendsto (fun i ↦ ⨆ t, prop (C i).d (ℓ i t) (ℓ i t)) atTop (𝓝 0)
  hom : Tendsto (fun i ↦ ⨆ t, prop (Φ i).hom.f (ℓ i t) (ℓ i t)) atTop (𝓝 0)
  inv : Tendsto (fun i ↦ ⨆ t, prop (Φ i).inv.f (ℓ i t) (ℓ i t)) atTop (𝓝 0)
  homInv : Tendsto (fun i ↦ ⨆ t, prop (Φ i).homInv.h (ℓ i t) (ℓ i t)) atTop (𝓝 0)
  invHom : Tendsto (fun i ↦ ⨆ t, prop (Φ i).invHom.h (ℓ i t) (ℓ i t)) atTop (𝓝 0)

namespace IsUnifControlledDuality

variable {X : Type*} [PseudoEMetricSpace X] {C : ℕ → BasedComplex} {N : ℕ}
  {hN : ∀ i, (C i).DimLE N} {Φ : ∀ i, SymDuality (C i) N (hN i)} {T : ℕ → Type*}
  {ℓ : ∀ i, T i → (C i).X → X}

/-- Each labelling of a uniform family is controlling. -/
theorem apply (h : IsUnifControlledDuality Φ ℓ) (t : ∀ i, T i) :
    IsControlledDuality Φ fun i ↦ ℓ i (t i) where
  d := tendsto_zero_of_le h.d fun i ↦ le_iSup (fun t ↦ prop (C i).d (ℓ i t) (ℓ i t)) (t i)
  hom := tendsto_zero_of_le h.hom fun i ↦
    le_iSup (fun t ↦ prop (Φ i).hom.f (ℓ i t) (ℓ i t)) (t i)
  inv := tendsto_zero_of_le h.inv fun i ↦
    le_iSup (fun t ↦ prop (Φ i).inv.f (ℓ i t) (ℓ i t)) (t i)
  homInv := tendsto_zero_of_le h.homInv fun i ↦
    le_iSup (fun t ↦ prop (Φ i).homInv.h (ℓ i t) (ℓ i t)) (t i)
  invHom := tendsto_zero_of_le h.invHom fun i ↦
    le_iSup (fun t ↦ prop (Φ i).invHom.h (ℓ i t) (ℓ i t)) (t i)

/-- The copies `C i ⊗ ℚ^{T i}`, the copy `t` labelled by `ℓ i t`, are controlled. -/
theorem blocks {T : ℕ → Type} [∀ i, Fintype (T i)] [∀ i, DecidableEq (T i)]
    {ℓ : ∀ i, T i → (C i).X → X} (h : IsUnifControlledDuality Φ ℓ) :
    IsControlledDuality (fun i ↦ (Φ i).blocks (T i)) fun i p ↦ ℓ i p.2 p.1 where
  d := tendsto_zero_of_le h.d fun _ ↦ prop_kronecker_one_le _ _ _
  hom := tendsto_zero_of_le h.hom fun _ ↦ prop_kronecker_one_le _ _ _
  inv := tendsto_zero_of_le h.inv fun _ ↦ prop_kronecker_one_le _ _ _
  homInv := tendsto_zero_of_le h.homInv fun _ ↦ prop_kronecker_one_le _ _ _
  invHom := tendsto_zero_of_le h.invHom fun _ ↦ prop_kronecker_one_le _ _ _

end IsUnifControlledDuality

/-! ### Lemma 11.1 -/

section Telescope

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {C : ℕ → BasedComplex} {N : ℕ} {hN : ∀ i, (C i).DimLE N} {Φ : ∀ i, SymDuality (C i) N (hN i)}

theorem IsControlledDuality.isReducing_id {ℓ : ∀ i, (C i).X → X} (h : IsControlledDuality Φ ℓ) :
    (h.toSymPoincare π).IsReducing ((ControlledSeq.Hom.id h.seq).toComplex π) :=
  h.isReducing π _ (fun _ ↦ Matrix.one_mul _) fun _ ↦ by simp [ControlledSeq.Hom.id]

theorem IsControlledDuality.cls_cut_id {ℓ : ∀ i, (C i).X → X} (h : IsControlledDuality Φ ℓ) :
    Lconc.cls ((h.toSymPoincare π).cut (h.isReducing_id π)) = Lconc.cls (h.toSymPoincare π) :=
  Lconc.cls_cut_of_eq _ _ (by rw [ControlledSeq.Hom.toComplex_id]; exact Category.comp_id _)

namespace IsUnifControlledDuality

variable {k : ℕ → ℕ} {ℓ : ∀ i, Fin (k i + 1) → (C i).X → X} (h : IsUnifControlledDuality Φ ℓ)

/-- `1 ⊗ indMat S` on the copies. -/
def indHom (S : ∀ i, Fin (k i + 1) → Prop) [∀ i, DecidablePred (S i)] :
    h.blocks.seq.Hom h.blocks.seq :=
  ⟨fun i ↦ blocksMap (C i) (indMat (S i)),
    tendsto_zero_of_forall_eq_zero fun _ ↦ prop_one_kronecker_diagonal _ _⟩

theorem isReducing_indHom (S : ∀ i, Fin (k i + 1) → Prop) [∀ i, DecidablePred (S i)] :
    (h.blocks.toSymPoincare π).IsReducing ((h.indHom S).toComplex π) := by
  refine h.blocks.isReducing π _ (fun i ↦ ?_) fun i ↦ ?_
  · change (1 : Matrix (C i).X (C i).X ℚ) ⊗ₖ indMat (S i) * (1 ⊗ₖ indMat (S i)) = 1 ⊗ₖ indMat (S i)
    rw [← mul_kronecker_mul, Matrix.one_mul, indMat_mul_self]
  · change (Φ i).hom.f ⊗ₖ (1 : Matrix (Fin (k i + 1)) _ ℚ) * (1 ⊗ₖ indMat (S i))ᵀ =
      1 ⊗ₖ indMat (S i) * (Φ i).hom.f ⊗ₖ 1
    rw [← kroneckerMap_transpose, transpose_one, indMat_transpose, ← mul_kronecker_mul,
      ← mul_kronecker_mul, Matrix.mul_one, Matrix.one_mul, Matrix.one_mul, Matrix.mul_one]

/-- The shiftMat of copies `j ↦ j + 1`, controlled by the step size. -/
def shiftHom (hstep : Tendsto (fun i ↦ ⨆ (j : Fin (k i)) (σ), edist (ℓ i j.succ σ)
      (ℓ i j.castSucc σ)) atTop (𝓝 0)) :
    h.blocks.seq.Hom h.blocks.seq :=
  ⟨fun i ↦ blocksMap (C i) (shiftMat (k i)), tendsto_zero_of_le hstep fun i ↦
    (prop_one_kronecker_le _ _ _).trans <| iSup₂_le fun a b ↦ iSup₂_le fun hab σ ↦ by
      have h₁ := shiftMat_ne_zero hab
      have h₂ := a.2
      refine le_iSup₂_of_le (⟨b, by omega⟩ : Fin (k i)) σ (le_of_eq ?_)
      congr 2
      exact Fin.ext (by simp [h₁])⟩

/-- The transposed shiftMat. -/
def shiftTHom (hstep : Tendsto (fun i ↦ ⨆ (j : Fin (k i)) (σ), edist (ℓ i j.succ σ)
      (ℓ i j.castSucc σ)) atTop (𝓝 0)) :
    h.blocks.seq.Hom h.blocks.seq :=
  ⟨fun i ↦ blocksMap (C i) (shiftMat (k i))ᵀ, by
    have e : ∀ i, (blocksMap (C i) (shiftMat (k i))ᵀ).f = ((blocksMap (C i) (shiftMat (k i))).f)ᵀ :=
      fun i ↦ by rw [blocksMap_f, blocksMap_f, ← kroneckerMap_transpose, transpose_one]
    simpa only [PropTendsto, e, shiftHom] using PropTendsto.transpose (h.shiftHom hstep).tendsto⟩

/-- The inclusion of the copy `j i`. -/
def inclHom (j : ∀ i, Fin (k i + 1)) : (h.apply j).seq.Hom h.blocks.seq :=
  ⟨fun i ↦ blocksIncl (C i) (j i), tendsto_zero_of_forall_eq_zero fun _ ↦
    le_antisymm ((prop_blocksIncl_le _ _ _).trans (by simp)) bot_le⟩

/-- The projection onto the copy `j i`. -/
def projHom (j : ∀ i, Fin (k i + 1)) : h.blocks.seq.Hom (h.apply j).seq :=
  ⟨fun i ↦ blocksProj (C i) (j i), by
    simpa only [PropTendsto, blocksProj_f, prop_transpose, inclHom] using (h.inclHom j).tendsto⟩

theorem cls_apply_eq (j : ∀ i, Fin (k i + 1)) :
    Lconc.cls ((h.apply j).toSymPoincare π) =
      Lconc.cls ((h.blocks.toSymPoincare π).cut (h.isReducing_indHom π fun i a ↦ a = j i)) := by
  rw [← (h.apply j).cls_cut_id π]
  refine (h.apply j).cls_cut_eq_cls_cut π h.blocks _ _ (h.inclHom j) (h.projHom j)
    (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_) fun i ↦ ?_
  · change _ * ((blocksIncl (C i) (j i)).f * 1) = _
    rw [Matrix.mul_one]; exact indMat_mul_blocksIncl _
  · change 1 * ((blocksIncl (C i) (j i)).fᵀ * _) = _
    rw [Matrix.one_mul]; exact blocksIncl_transpose_mul_indMat _
  · exact blocksIncl_transpose_mul _
  · exact blocksIncl_mul_transpose _
  · change (blocksIncl (C i) (j i)).f * (1 * ((Φ i).hom.f * (blocksIncl (C i) (j i)).fᵀ)) = _
    rw [Matrix.one_mul]; exact blocksIncl_conj _ _

/-- **Lemma 11.1**, discrete form: labellings `ℓ i 0, …, ℓ i (k i)` controlling `(C i, φ_i)`
uniformly, with consecutive labellings uniformly close, give the same class at both ends. -/
theorem cls_eq_of_steps_obj (hstep : Tendsto (fun i ↦ ⨆ (j : Fin (k i)) (σ),
      edist (ℓ i j.succ σ) (ℓ i j.castSucc σ)) atTop (𝓝 0)) :
    Lconc.cls ((h.apply fun _ ↦ 0).toSymPoincare π) =
      Lconc.cls ((h.apply fun i ↦ Fin.last (k i)).toSymPoincare π) := by
  have hsum (S : ∀ i, Fin (k i + 1) → Prop) [∀ i, DecidablePred (S i)] (i : ℕ) :
      ((h.indHom S).f i).f + ((h.indHom fun i a ↦ ¬S i a).f i).f = 1 := by
    change (1 : Matrix (C i).X (C i).X ℚ) ⊗ₖ _ + 1 ⊗ₖ _ = 1
    rw [← kronecker_add, indMat_add_indMat_not, one_kronecker_one]
  have horth (S S' : ∀ i, Fin (k i + 1) → Prop) [∀ i, DecidablePred (S i)]
      [∀ i, DecidablePred (S' i)] (hS : ∀ i a, ¬(S i a ∧ S' i a)) (i : ℕ) :
      ((h.indHom S).f i).f * ((h.indHom S').f i).f = 0 := by
    change (1 : Matrix (C i).X (C i).X ℚ) ⊗ₖ _ * 1 ⊗ₖ _ = 0
    rw [← mul_kronecker_mul, indMat_mul_indMat, show (indMat fun a ↦ S i a ∧ S' i a) = 0 by
      simp [indMat, hS], kronecker_zero]
  have h₀ := h.blocks.cls_eq_cls_cut_add π (h.isReducing_indHom π fun _ a ↦ a = 0)
    (h.isReducing_indHom π fun _ a ↦ ¬a = 0) (hsum _) (horth _ _ fun _ _ h ↦ h.1 h.2)
    (horth _ _ fun _ _ h ↦ h.2 h.1)
  have h₁ := h.blocks.cls_eq_cls_cut_add π (h.isReducing_indHom π fun i a ↦ a = Fin.last (k i))
    (h.isReducing_indHom π fun i a ↦ ¬a = Fin.last (k i)) (hsum _)
    (horth _ _ fun _ _ h ↦ h.1 h.2) (horth _ _ fun _ _ h ↦ h.2 h.1)
  have hsh : Lconc.cls ((h.blocks.toSymPoincare π).cut
      (h.isReducing_indHom π fun i a ↦ ¬a = Fin.last (k i))) =
      Lconc.cls ((h.blocks.toSymPoincare π).cut (h.isReducing_indHom π fun _ a ↦ ¬a = 0)) := by
    refine h.blocks.cls_cut_eq_cls_cut π h.blocks _ _ (h.shiftHom hstep) (h.shiftTHom hstep)
      (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_) (fun i ↦ ?_) fun i ↦ ?_ <;>
      simp only [indHom, shiftHom, shiftTHom, blocksMap_f, SymDuality.blocks_hom_f,
        ← kroneckerMap_transpose, transpose_one, ← mul_kronecker_mul, Matrix.one_mul,
        Matrix.mul_one]
    · rw [shiftMat_mul_indMat, indMat_mul_shiftMat]
    · rw [transpose_shiftMat_mul_indMat, indMat_mul_transpose_shiftMat]
    · rw [transpose_mul_shiftMat]
    · rw [shiftMat_mul_transpose]
    · rw [← Matrix.mul_assoc, shiftMat_mul_indMat, shiftMat_mul_transpose]
  have := h₀.symm.trans h₁
  rw [← hsh] at this
  rw [h.cls_apply_eq π, h.cls_apply_eq π]
  exact add_right_cancel this

/-- **Lemma 11.1**, discrete form in `L(𝒜_G(X))`: labellings `ℓ i 0, …, ℓ i (k i)` controlling
`(C i, φ_i)` uniformly, with consecutive labellings uniformly close, give the same class at both
ends. The proof telescopes: `k i + 1` copies of `C i`, the copy `j` labelled by `ℓ i j`, split as
`P⁰ ⊕ (copies 1..k)` and as `(copies 0..k-1) ⊕ P¹`, and the shift of copies is a controlled
isometry between the two middle parts. -/
theorem cls_eq_of_steps (hstep : Tendsto (fun i ↦ ⨆ (j : Fin (k i)) (σ),
      edist (ℓ i j.succ σ) (ℓ i j.castSucc σ)) atTop (𝓝 0)) :
    Lconc.cls ((h.apply fun _ ↦ 0).toAsymptotic π) =
      Lconc.cls ((h.apply fun i ↦ Fin.last (k i)).toAsymptotic π) := by
  rw [IsControlledDuality.cls_toAsymptotic, IsControlledDuality.cls_toAsymptotic,
    h.cls_eq_of_steps_obj π hstep]

end IsUnifControlledDuality

end Telescope

/-! ### Relabelling along uniformly continuous maps -/

section Relabel

variable {X K T : Type*} [PseudoEMetricSpace X] [PseudoEMetricSpace K]

theorem PropTendsto.iSup_comp {C D : ℕ → BasedComplex} {u : ∀ i, Matrix (D i).X (C i).X ℚ}
    {a : ∀ i, (C i).X → K} {b : ∀ i, (D i).X → K} (hu : PropTendsto u a b) {g : T → K → X}
    (hg : UniformEquicontinuous g) :
    Tendsto (fun i ↦ ⨆ t, prop (u i) (fun σ ↦ g t (a i σ)) fun κ ↦ g t (b i κ)) atTop (𝓝 0) := by
  rw [ENNReal.tendsto_nhds_zero]
  intro ε hε
  obtain ⟨δ, hδ, hg⟩ :=
    (uniformity_basis_edist.uniformEquicontinuous_iff uniformity_basis_edist).1 hg ε hε
  filter_upwards [hu.eventually (gt_mem_nhds hδ)] with i hi
  exact iSup_le fun t ↦ prop_le_iff.mpr fun κ σ h ↦
    (hg _ _ ((edist_le_prop h).trans_lt hi) t).le

variable {C : ℕ → BasedComplex} {N : ℕ} {hN : ∀ i, (C i).DimLE N}
  {Φ : ∀ i, SymDuality (C i) N (hN i)} {c : ∀ i, (C i).X → K}

/-- Control over `K` pushes forward along a uniformly equicontinuous family `g t : K → X`,
uniformly in `t`. -/
theorem IsControlledDuality.unifComp (hc : IsControlledDuality Φ c) {g : T → K → X}
    (hg : UniformEquicontinuous g) :
    IsUnifControlledDuality Φ fun i t σ ↦ g t (c i σ) :=
  ⟨hc.d.iSup_comp hg, hc.hom.iSup_comp hg, hc.inv.iSup_comp hg, hc.homInv.iSup_comp hg,
    hc.invHom.iSup_comp hg⟩

/-- Control over `K` pushes forward along a uniformly continuous `f : K → X`. -/
theorem IsControlledDuality.comp (hc : IsControlledDuality Φ c) {f : K → X}
    (hf : UniformContinuous f) : IsControlledDuality Φ fun i σ ↦ f (c i σ) :=
  ⟨.of_uniformContinuous hf hc.d, .of_uniformContinuous hf hc.hom,
    .of_uniformContinuous hf hc.inv, .of_uniformContinuous hf hc.homInv,
    .of_uniformContinuous hf hc.invHom⟩

/-- Reparametrizing a uniform family keeps it uniform. -/
theorem IsUnifControlledDuality.comp {T : ℕ → Type*} {T' : ℕ → Type*}
    {ℓ : ∀ i, T i → (C i).X → X} (h : IsUnifControlledDuality Φ ℓ) (f : ∀ i, T' i → T i) :
    IsUnifControlledDuality Φ fun i t ↦ ℓ i (f i t) where
  d := tendsto_zero_of_le h.d fun i ↦ iSup_le fun t ↦
    le_iSup (fun t ↦ prop (C i).d (ℓ i t) (ℓ i t)) (f i t)
  hom := tendsto_zero_of_le h.hom fun i ↦ iSup_le fun t ↦
    le_iSup (fun t ↦ prop (Φ i).hom.f (ℓ i t) (ℓ i t)) (f i t)
  inv := tendsto_zero_of_le h.inv fun i ↦ iSup_le fun t ↦
    le_iSup (fun t ↦ prop (Φ i).inv.f (ℓ i t) (ℓ i t)) (f i t)
  homInv := tendsto_zero_of_le h.homInv fun i ↦ iSup_le fun t ↦
    le_iSup (fun t ↦ prop (Φ i).homInv.h (ℓ i t) (ℓ i t)) (f i t)
  invHom := tendsto_zero_of_le h.invHom fun i ↦ iSup_le fun t ↦
    le_iSup (fun t ↦ prop (Φ i).invHom.h (ℓ i t) (ℓ i t)) (f i t)

end Relabel

/-! ### Lemma 11.1 for homotopies -/

/-- The grid point `j / k` of `[0, 1]`. -/
def unitTick (k j : ℕ) : unitInterval := Set.projIcc 0 1 zero_le_one (j / k)

theorem unitTick_zero (k : ℕ) : unitTick k 0 = 0 := by
  simp [unitTick, Set.projIcc_left]

theorem unitTick_self {k : ℕ} (hk : k ≠ 0) : unitTick k k = 1 := by
  rw [unitTick, div_self (Nat.cast_ne_zero.2 hk : (k : ℝ) ≠ 0), Set.projIcc_right]
  rfl

theorem edist_unitTick_succ_le (k j : ℕ) :
    edist (unitTick k (j + 1)) (unitTick k j) ≤ ENNReal.ofReal (1 / k) := by
  rw [edist_dist, Subtype.dist_eq, Real.dist_eq]
  refine ENNReal.ofReal_le_ofReal ((Set.abs_projIcc_sub_projIcc _).trans_eq ?_)
  push_cast
  rw [← sub_div, add_sub_cancel_left, abs_of_nonneg (by positivity)]

section Homotopy

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {C : ℕ → BasedComplex} {N : ℕ} {hN : ∀ i, (C i).DimLE N} {Φ : ∀ i, SymDuality (C i) N (hN i)}

/-- **Lemma 11.1.** A homotopy of labellings `ℓ i t`, `t ∈ [0, 1]`, of a sequence of based
symmetric dualities `(C i, φ_i)`, which controls the complexes, the dualities, their inverses and
both homotopies uniformly in `t` and is uniformly equicontinuous in `t` (uniformly in `i` and the
cell), gives the same class `[C, ℓ 0] = [C, ℓ 1]` in `L(𝒜_G(X))`. -/
theorem IsUnifControlledDuality.cls_eq_of_homotopy {ℓ : ∀ i, unitInterval → (C i).X → X}
    (h : IsUnifControlledDuality Φ ℓ)
    (hℓ : UniformEquicontinuous fun p : (Σ i, (C i).X) ↦ fun t ↦ ℓ p.1 t p.2) :
    Lconc.cls ((h.apply fun _ ↦ 0).toAsymptotic π) =
      Lconc.cls ((h.apply fun _ ↦ 1).toAsymptotic π) := by
  have hτ := h.comp fun i (j : Fin (i + 1 + 1)) ↦ unitTick (i + 1) j
  have hstep : Tendsto (fun i ↦ ⨆ (j : Fin (i + 1)) (σ), edist (ℓ i (unitTick (i + 1) j.succ) σ)
      (ℓ i (unitTick (i + 1) j.castSucc) σ)) atTop (𝓝 0) := by
    refine ENNReal.tendsto_nhds_zero.2 fun ε hε ↦ ?_
    obtain ⟨δ, hδ, hℓδ⟩ :=
      (uniformity_basis_edist.uniformEquicontinuous_iff uniformity_basis_edist).1 hℓ ε hε
    have h₀ : Tendsto (fun i : ℕ ↦ ENNReal.ofReal (1 / ((i + 1 : ℕ) : ℝ))) atTop (𝓝 0) := by
      rw [← ENNReal.ofReal_zero]
      exact ENNReal.tendsto_ofReal ((tendsto_one_div_add_atTop_nhds_zero_nat).congr
        fun i ↦ by push_cast; rfl)
    filter_upwards [(tendsto_order.1 h₀).2 δ hδ] with i hi
    refine iSup₂_le fun j σ ↦ (hℓδ _ _ ?_ ⟨i, σ⟩).le
    rw [Fin.val_succ, Fin.val_castSucc]
    exact (edist_unitTick_succ_le _ _).trans_lt hi
  have := hτ.cls_eq_of_steps π hstep
  rwa [IsControlledDuality.cls_toAsymptotic_congr π (hτ.apply fun _ ↦ 0) (h.apply fun _ ↦ 0)
      (funext fun i ↦ by rw [Fin.val_zero, unitTick_zero]),
    IsControlledDuality.cls_toAsymptotic_congr π (hτ.apply fun i ↦ Fin.last (i + 1))
      (h.apply fun _ ↦ 1)
      (funext fun i ↦ by rw [Fin.val_last, unitTick_self (Nat.succ_ne_zero i)])] at this

/-- **Lemma 11.1 for the germ** ((11.3)): cells with centres `c i σ` in a compact space `K`, the
complexes and dualities controlled over `K`, labelled by `f ∘ c` for continuous `f : K → X`
(uniformly continuous by compactness). Homotopic `f₀ ≃ f₁` give the same class. -/
theorem IsControlledDuality.cls_eq_of_homotopic {K : Type*} [PseudoEMetricSpace K]
    [CompactSpace K] {c : ∀ i, (C i).X → K} (hc : IsControlledDuality Φ c) {f₀ f₁ : C(K, X)}
    (hf : f₀.Homotopic f₁) (h₀ : IsControlledDuality Φ fun i σ ↦ f₀ (c i σ))
    (h₁ : IsControlledDuality Φ fun i σ ↦ f₁ (c i σ)) :
    Lconc.cls (h₀.toAsymptotic π) = Lconc.cls (h₁.toAsymptotic π) := by
  obtain ⟨F⟩ := hf
  have hF := EMetric.uniformContinuous_iff.1
    (CompactSpace.uniformContinuous_of_continuous F.continuous)
  have hg : UniformEquicontinuous fun (t : unitInterval) (x : K) ↦ F (t, x) :=
    (uniformity_basis_edist.uniformEquicontinuous_iff uniformity_basis_edist).2 fun ε hε ↦
      let ⟨δ, hδ, h⟩ := hF ε hε
      ⟨δ, hδ, fun x y hxy t ↦ h (by simpa [Prod.edist_eq] using hxy)⟩
  have hU := hc.unifComp hg
  have := hU.cls_eq_of_homotopy π
    ((uniformity_basis_edist.uniformEquicontinuous_iff uniformity_basis_edist).2 fun ε hε ↦
      let ⟨δ, hδ, h⟩ := hF ε hε
      ⟨δ, hδ, fun s t hst p ↦ h (by simpa [Prod.edist_eq] using hst)⟩)
  rwa [IsControlledDuality.cls_toAsymptotic_congr π _ h₀ (funext fun i ↦ funext fun σ ↦
      F.apply_zero _),
    IsControlledDuality.cls_toAsymptotic_congr π _ h₁ (funext fun i ↦ funext fun σ ↦
      F.apply_one _)] at this

end Homotopy

/-! ### The cubical germ `Tⁿ ⊗ CPcell` -/

section Torus

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  (π : ∀ i, G i →* H) {X : Type} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  (L : ℝ) [Fact (0 < L)] (n : ℕ) {m : ℕ → ℕ} [∀ i, NeZero (m i)]

/-- The centres control `W_i = Tⁿ_{m_i} ⊗ CPcell` and its duality over the torus `(ℝ/Lℤ)ⁿ`. -/
theorem torusCP.isControlledDuality (hm : Tendsto m atTop atTop) :
    IsControlledDuality (fun i ↦ torusCP.duality (m i) n)
      fun i q ↦ torus.center L (m i) n q.1 where
  d := tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
    (torusCP.prop_d_le L (m i) n).trans (torus.le_mesh L (m i))
  hom := tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
    (torusCP.propLE L (m i) n).hom.trans (torus.le_mesh L (m i))
  inv := tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
    (torusCP.propLE L (m i) n).inv.trans (torus.le_mesh L (m i))
  homInv := tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
    (torusCP.propLE L (m i) n).homInv
  invHom := tendsto_zero_of_le (tendsto_ofReal_mesh L hm) fun i ↦
    (torusCP.propLE L (m i) n).invHom

/-- **(11.3) for the cubical germ**: `W_i = Tⁿ_{m_i} ⊗ CPcell` labelled by `f ∘ centre` for a
continuous `f : (ℝ/Lℤ)ⁿ → X`; homotopic `f₀ ≃ f₁` give the same class in `L(𝒜_G(X))`. -/
theorem torusCP.cls_eq_of_homotopic (hm : Tendsto m atTop atTop)
    {f₀ f₁ : C(Fin n → AddCircle L, X)} (hf : f₀.Homotopic f₁) :
    Lconc.cls (((torusCP.isControlledDuality L n hm).comp
        (CompactSpace.uniformContinuous_of_continuous f₀.continuous)).toAsymptotic π) =
      Lconc.cls (((torusCP.isControlledDuality L n hm).comp
        (CompactSpace.uniformContinuous_of_continuous f₁.continuous)).toAsymptotic π) :=
  (torusCP.isControlledDuality L n hm).cls_eq_of_homotopic π hf _ _

end Torus

end BasedComplex

end HSFormal.Cubical

end
end

end _Consolidated_006
