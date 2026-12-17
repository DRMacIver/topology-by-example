/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Layer003
public import HSFormal.Layer004
public import HSFormal.Layer005
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.RingTheory.Localization.Submodule
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.Topology.Algebra.Ring.Real
public import Mathlib.Topology.MetricSpace.Pseudo.Defs

/-!
# `HSFormal.Layer010`

DAG-level consolidated bundle of 4 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.ControlledMatrices
section _Consolidated_001

@[expose] public section

/-!
# Propagation and reachable-band factorizations for labelled rational matrices

These are finite-matrix foundations for manuscript Sections 2 and 9.  They prove
support bounds and an exact matrix factorization. They do not define the
asymptotic categories, Poincaré structures, or L-groups used by the manuscript.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix
open scoped Classical

universe u v w x u' v'

variable {A : Type u} {B : Type v} {C : Type w} {X : Type x}
variable [PseudoMetricSpace X]

/-- Every nonzero entry connects labels at distance at most `r`. The row label
is the target and the column label is the source. -/
def HasPropagationLE (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) (r : ℝ) : Prop :=
  MatrixSupportedBy u (fun b a ↦ dist (target b) (source a) ≤ r)

theorem hasPropagationLE_mono (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) {r s : ℝ}
    (hu : HasPropagationLE u source target r) (hrs : r ≤ s) :
    HasPropagationLE u source target s := by
  intro b a hba
  exact (hu b a hba).trans hrs

/-- Rectangular matrix multiplication adds propagation bounds; a nonzero
product entry has an actual nonzero intermediate summand. -/
theorem hasPropagationLE_mul [Fintype B]
    (u : Matrix B A ℚ) (v : Matrix C B ℚ)
    (source : A → X) (middle : B → X) (target : C → X)
    (r s : ℝ) (hu : HasPropagationLE u source middle r)
    (hv : HasPropagationLE v middle target s) :
    HasPropagationLE (v * u) source target (r + s) := by
  intro c a hca
  obtain ⟨b, hvb, huba⟩ := matrix_mul_entry_nonzero_witness u v c a hca
  calc
    dist (target c) (source a) ≤
        dist (target c) (middle b) + dist (middle b) (source a) :=
      dist_triangle _ _ _
    _ ≤ s + r := add_le_add (hv c b hvb) (hu b a huba)
    _ = r + s := add_comm _ _

theorem hasPropagationLE_add (u v : Matrix B A ℚ)
    (source : A → X) (target : B → X)
    (r s : ℝ) (hu : HasPropagationLE u source target r)
    (hv : HasPropagationLE v source target s) :
    HasPropagationLE (u + v) source target (max r s) := by
  have hsupport := matrixSupportedBy_add u v
    (fun b a ↦ dist (target b) (source a) ≤ r)
    (fun b a ↦ dist (target b) (source a) ≤ s) hu hv
  intro b a hba
  rcases hsupport b a hba with hr | hs
  · exact hr.trans (le_max_left r s)
  · exact hs.trans (le_max_right r s)

/-- Transpose, the manuscript's duality operation, preserves the bound. -/
theorem hasPropagationLE_transpose (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) (r : ℝ)
    (hu : HasPropagationLE u source target r) :
    HasPropagationLE u.transpose target source r := by
  intro a b hab
  change u b a ≠ 0 at hab
  rw [dist_comm]
  exact hu b a hab

/-- Restricting rows and columns preserves the original labels and bound. -/
theorem hasPropagationLE_submatrix {A' : Type u'} {B' : Type v'}
    (u : Matrix B A ℚ) (source : A → X) (target : B → X)
    (f : A' → A) (g : B' → B) (r : ℝ)
    (hu : HasPropagationLE u source target r) :
    HasPropagationLE (u.submatrix g f) (source ∘ f) (target ∘ g) r := by
  exact matrixSupportedBy_submatrix u (fun b a ↦ dist (target b) (source a) ≤ r) f g hu

theorem hasPropagationLE_one [Fintype A] (label : A → X) :
    HasPropagationLE (1 : Matrix A A ℚ) label label 0 := by
  intro b a hba
  by_cases h : b = a
  · subst a
    simp
  · exact (hba (by simp [h])).elim

/-- Based diagonal projections have propagation zero. -/
theorem hasPropagationLE_diagonal_zero (d : A → ℚ) (label : A → X) :
    HasPropagationLE (Matrix.diagonal d) label label 0 := by
  intro b a hba
  by_cases h : b = a
  · subst a
    simp
  · exact (hba (Matrix.diagonal_apply_ne d h)).elim

/-- Any finite word of matrices of propagation at most `ε` has propagation
at most its length times `ε`. -/
theorem hasPropagationLE_word [Fintype A]
    (label : A → X) (word : List (Matrix A A ℚ)) (ε : ℝ)
    (hword : ∀ u ∈ word, HasPropagationLE u label label ε) :
    HasPropagationLE word.prod label label ((word.length : ℝ) * ε) := by
  revert hword
  induction word with
  | nil =>
      intro _
      simpa using hasPropagationLE_one label
  | cons u word ih =>
      intro hword
      have hu := hword u (by simp)
      have hw : ∀ v ∈ word, HasPropagationLE v label label ε := by
        intro v hv
        exact hword v (by simp [hv])
      have hmul := hasPropagationLE_mul word.prod u label label label
        ((word.length : ℝ) * ε) ε (ih hw) hu
      simpa only [List.prod_cons, List.length_cons, Nat.cast_add, Nat.cast_one,
        add_mul, one_mul] using hmul

/-- The fixed word-length bound needed for uniform control in Section 9. -/
theorem hasPropagationLE_bounded_word [Fintype A]
    (label : A → X) (word : List (Matrix A A ℚ)) (L : ℕ) (ε : ℝ)
    (hε : 0 ≤ ε) (hlength : word.length ≤ L)
    (hword : ∀ u ∈ word, HasPropagationLE u label label ε) :
    HasPropagationLE word.prod label label ((L : ℝ) * ε) := by
  exact hasPropagationLE_mono _ _ _ (hasPropagationLE_word label word ε hword)
    (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr hlength) hε)

/-- Bounded-length matrix words preserve null propagation bounds even when the
basis type and its cardinality vary with the index. -/
theorem bounded_words_have_null_propagation
    (basis : ℕ → Type u) [∀ i, Fintype (basis i)]
    (label : ∀ i, basis i → X)
    (word : ∀ i, List (Matrix (basis i) (basis i) ℚ))
    (L : ℕ) (ε : ℕ → ℝ) (hε : Tendsto ε atTop (nhds 0))
    (hεnonneg : ∀ i, 0 ≤ ε i) (hlength : ∀ i, (word i).length ≤ L)
    (hword : ∀ i, ∀ u ∈ word i, HasPropagationLE u (label i) (label i) (ε i)) :
    ∃ δ : ℕ → ℝ, Tendsto δ atTop (nhds 0) ∧
      ∀ i, HasPropagationLE (word i).prod (label i) (label i) (δ i) := by
  refine ⟨fun i ↦ (L : ℝ) * ε i, ?_, ?_⟩
  · simpa only [mul_zero] using hε.const_mul (L : ℝ)
  · intro i
    exact hasPropagationLE_bounded_word (label i) (word i) L (ε i)
      (hεnonneg i) (hlength i) (hword i)

/-- The annular set of far rows that can be reached from a source in the
`t + κ` ball by a matrix of propagation at most `r`. -/
def reachableFarBand (middle : B → X) (y : X) (t κ r : ℝ) : Set B :=
  {b | t < dist (middle b) y ∧ dist (middle b) y ≤ t + κ + r}

theorem nonzero_row_mem_reachable_far_band
    (u : Matrix B A ℚ) (source : A → X) (middle : B → X)
    (y : X) (t κ r : ℝ) (hu : HasPropagationLE u source middle r)
    (hsource : ∀ a, dist (source a) y ≤ t + κ)
    (b : B) (a : A) (hba : u b a ≠ 0) (hfar : t < dist (middle b) y) :
    b ∈ reachableFarBand middle y t κ r := by
  refine ⟨hfar, ?_⟩
  calc
    dist (middle b) y ≤ dist (middle b) (source a) + dist (source a) y :=
      dist_triangle _ _ _
    _ ≤ r + (t + κ) := add_le_add (hu b a hba) (hsource a)
    _ = t + κ + r := add_comm _ _

/-- The based projection onto rows outside the radius-`t` ball. -/
def farProjection [Fintype B] (middle : B → X) (y : X) (t : ℝ) : Matrix B B ℚ :=
  Matrix.diagonal fun b ↦ if t < dist (middle b) y then 1 else 0

/-- The far projection is fixed by rational transpose duality. -/
theorem farProjection_transpose [Fintype B]
    (middle : B → X) (y : X) (t : ℝ) :
    (farProjection middle y t).transpose = farProjection middle y t := by
  exact Matrix.diagonal_transpose _

theorem farProjection_idempotent [Fintype B]
    (middle : B → X) (y : X) (t : ℝ) :
    farProjection middle y t * farProjection middle y t = farProjection middle y t := by
  simp only [farProjection, Matrix.diagonal_mul_diagonal]
  apply congrArg Matrix.diagonal
  funext b
  by_cases h : t < dist (middle b) y
  · simp [h]
  · simp [h]

theorem hasPropagationLE_farProjection [Fintype B]
    (middle : B → X) (y : X) (t : ℝ) :
    HasPropagationLE (farProjection middle y t) middle middle 0 := by
  exact hasPropagationLE_diagonal_zero _ middle

/-- An exact reachable-band factorization, rather than a propagation estimate
alone. Both factors are based row/column restrictions of the original maps;
their original propagation bounds are preserved by `hasPropagationLE_submatrix`.
The propagation of the prefix is the only bound needed at the cut. -/
theorem far_projection_factors_through_reachable_band [Fintype B]
    (u : Matrix B A ℚ) (v : Matrix C B ℚ)
    (source : A → X) (middle : B → X)
    (y : X) (t κ r : ℝ) (hu : HasPropagationLE u source middle r)
    (hsource : ∀ a, dist (source a) y ≤ t + κ) :
    v * (farProjection middle y t * u) =
      v.submatrix id (Subtype.val : reachableFarBand middle y t κ r → B) *
      u.submatrix (Subtype.val : reachableFarBand middle y t κ r → B) id := by
  have hsupport : MatrixSupportedBy (farProjection middle y t * u)
      (fun b _ ↦ b ∈ reachableFarBand middle y t κ r) := by
    intro b a hba
    have hfar : t < dist (middle b) y := by
      by_contra hn
      exact hba (by simp [farProjection, Matrix.diagonal_mul, hn])
    have huba : u b a ≠ 0 := by
      intro hu0
      exact hba (by simp [farProjection, Matrix.diagonal_mul, hu0])
    exact nonzero_row_mem_reachable_far_band u source middle y t κ r
      hu hsource b a huba hfar
  have hrestrict :
      (farProjection middle y t * u).submatrix
        (Subtype.val : reachableFarBand middle y t κ r → B) id =
      u.submatrix (Subtype.val : reachableFarBand middle y t κ r → B) id := by
    ext b a
    have hfar : t < dist (middle b) y := b.property.1
    simp only [Matrix.submatrix_apply, farProjection, Matrix.diagonal_mul, id_eq,
      ite_eq_left hfar, one_mul]
  simpa only [hrestrict] using matrix_mul_factors_through_supported_rows
    (farProjection middle y t * u) v (reachableFarBand middle y t κ r) hsupport

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.Cubical.Contraction
section _Consolidated_002

@[expose] public section

/-!
# Contractions of based complexes and cubical boxes (module C1)

A `Contraction` of `C` is an exact augmented contraction `d s + s d = 1 - i ε` to a base
vertex.  Contractions tensor by `s ⊗ 1 + (i ε) ⊗ s'` (manuscript l.566).  A `SubContraction`
is the same identity on the chains of a subcomplex, written on the ambient complex; it is the
transport of a contraction along a cellular embedding, and fills augmentation-zero cycles of
the subcomplex (`SubContraction.fill`).

The one-dimensional complexes `oneDim` (graphs) give the interval `interval ℓ` with its cone
contraction and the circle `circle m`; sub-paths and arcs are cellular embeddings.  Boxes are
iterated tensor products of intervals (`prodComplex`), contracted by `Contraction.prod`, and
embed into cubes and tori by `CellEmbedding.prod`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.Cubical

open Matrix
open scoped Kronecker

namespace BasedComplex

variable {C D Y : BasedComplex}

theorem augAt_hasDeg {b : C.X} (hb : C.deg b = 0) : HasDeg C C 0 (C.augAt b) := fun σ τ h ↦ by
  simp only [augAt, aug, of_apply] at h
  split_ifs at h with h₁ h₂ <;> simp_all

theorem augAt_mulVec (b : C.X) (γ : C.X → ℚ) :
    C.augAt b *ᵥ γ = fun σ ↦ if σ = b then ∑ τ, C.aug τ * γ τ else 0 := by
  ext σ; simp only [mulVec, dotProduct, augAt, of_apply]; split_ifs <;> simp

theorem sum_aug_mul_eq_zero {γ : C.X → ℚ} (h : ∀ σ, γ σ ≠ 0 → C.deg σ ≠ 0) :
    ∑ σ, C.aug σ * γ σ = 0 :=
  Finset.sum_eq_zero fun σ _ ↦ by
    by_cases hσ : γ σ = 0
    · simp [hσ]
    · simp [aug, h σ hσ]

/-! ### Contractions -/

/-- An exact augmented contraction `d s + s d = 1 - i ε` with base vertex `base`. -/
structure Contraction (C : BasedComplex) where
  s : Matrix C.X C.X ℚ
  deg1 : HasDeg C C 1 s
  base : C.X
  base_deg : C.deg base = 0
  eq : C.d * s + s * C.d = 1 - C.augAt base

namespace Contraction

variable (S : Contraction C)

theorem augAt_mul_d : C.augAt S.base * C.d = 0 := by
  have h : C.augAt S.base = 1 - (C.d * S.s + S.s * C.d) := by rw [S.eq]; abel
  calc C.augAt S.base * C.d = C.d - C.d * S.s * C.d := by
        rw [h, Matrix.sub_mul, Matrix.one_mul, Matrix.add_mul, Matrix.mul_assoc S.s, C.d_d,
          Matrix.mul_zero, add_zero]
    _ = C.d * C.augAt S.base := by
        rw [h, Matrix.mul_sub, Matrix.mul_one, Matrix.mul_add, ← Matrix.mul_assoc C.d C.d, C.d_d,
          Matrix.zero_mul, zero_add, Matrix.mul_assoc]
    _ = 0 := d_mul_augAt S.base_deg

/-- A contractible complex is augmented: `ε ∘ d = 0`. -/
theorem sum_aug_mul_d (S : Contraction C) (τ : C.X) : ∑ σ, C.aug σ * C.d σ τ = 0 := by
  have := congr_fun (congr_fun S.augAt_mul_d S.base) τ
  simpa [augAt, Matrix.mul_apply] using this

/-- The point is contractible. -/
def point : Contraction BasedComplex.point where
  s := 0
  deg1 := HasDeg.zero
  base := ()
  base_deg := rfl
  eq := by ext ⟨⟩ ⟨⟩; simp [augAt, aug, BasedComplex.point]

/-- The tensor contraction `s ⊗ 1 + (i ε) ⊗ s'`. -/
def tensor (S : Contraction C) (T : Contraction D) : Contraction (C.tensor D) where
  s := S.s ⊗ₖ 1 + C.augAt S.base ⊗ₖ T.s
  deg1 := by
    simpa using (S.deg1.kronecker HasDeg.one).add
      (by simpa using (augAt_hasDeg S.base_deg).kronecker T.deg1)
  base := (S.base, T.base)
  base_deg := by simp [S.base_deg, T.base_deg]
  eq := by
    have hs : C.sgn * S.s + S.s * C.sgn = 0 := by rw [S.deg1.sgn_anticomm]; abel
    rw [tensor_augAt, tensor_d]
    calc _ = (C.d * S.s + S.s * C.d) ⊗ₖ 1 + (C.sgn * S.s + S.s * C.sgn) ⊗ₖ D.d +
          (C.d * C.augAt S.base + C.augAt S.base * C.d) ⊗ₖ T.s +
          C.augAt S.base ⊗ₖ (D.d * T.s + T.s * D.d) := by
          simp only [Matrix.add_mul, Matrix.mul_add, ← mul_kronecker_mul, add_kronecker,
            kronecker_add, Matrix.mul_one, Matrix.one_mul, sgn_augAt S.base_deg, augAt_sgn]
          abel
      _ = 1 - C.augAt S.base ⊗ₖ D.augAt T.base := by
          rw [S.eq, T.eq, hs, S.augAt_mul_d, d_mul_augAt S.base_deg, add_zero, zero_kronecker,
            zero_kronecker, add_zero, add_zero, sub_kronecker, kronecker_sub, one_kronecker_one]
          abel

end Contraction

/-! ### Contractions of subcomplexes -/

/-- An augmented contraction of the subcomplex spanned by `P`, written on `C`: `s` lives on
`P × P` and `d s + s d = 1 - i ε` on every column in `P`. -/
structure SubContraction (C : BasedComplex) (P : C.X → Prop) where
  s : Matrix C.X C.X ℚ
  deg1 : HasDeg C C 1 s
  supp : ∀ σ τ, s σ τ ≠ 0 → P σ ∧ P τ
  base : C.X
  base_mem : P base
  base_deg : C.deg base = 0
  eq : ∀ σ τ, P τ → (C.d * s + s * C.d) σ τ = (1 - C.augAt base) σ τ

namespace SubContraction

variable {P : C.X → Prop} (S : SubContraction C P)

/-- **Filling in a contractible carrier.** An augmentation-zero cycle supported in `P` is the
boundary of `s γ`, which is again supported in `P`. -/
theorem fill {γ : C.X → ℚ} (hsupp : ∀ σ, γ σ ≠ 0 → P σ) (hcyc : C.d *ᵥ γ = 0)
    (haug : ∑ σ, C.aug σ * γ σ = 0) : C.d *ᵥ (S.s *ᵥ γ) = γ := by
  have key : (C.d * S.s) *ᵥ γ = (1 - C.augAt S.base - S.s * C.d) *ᵥ γ := by
    ext σ
    simp only [mulVec, dotProduct]
    refine Finset.sum_congr rfl fun τ _ ↦ ?_
    by_cases hγ : γ τ = 0
    · simp [hγ]
    have := S.eq σ τ (hsupp τ hγ)
    rw [Matrix.add_apply] at this
    rw [Matrix.sub_apply, ← this]; ring
  rw [mulVec_mulVec, key, sub_mulVec, sub_mulVec, one_mulVec, ← mulVec_mulVec, hcyc,
    mulVec_zero, sub_zero, augAt_mulVec]
  ext σ; simp [haug]

theorem mulVec_supp {γ : C.X → ℚ} {σ : C.X} (h : (S.s *ᵥ γ) σ ≠ 0) : P σ := by
  obtain ⟨κ, hκ, -⟩ := exists_mulVec_ne_zero h
  exact (S.supp σ κ hκ).1

/-- `s` vanishes on columns at or above the top degree of the carrier. -/
theorem s_eq_zero {k : ℕ} (hdim : ∀ ρ, P ρ → C.deg ρ ≤ k) {σ τ : C.X} (hτ : k ≤ C.deg τ) :
    S.s σ τ = 0 := by
  by_contra h
  have := S.deg1 σ τ h
  have := hdim σ (S.supp σ τ h).1
  omega

end SubContraction

/-- Transport of a contraction along a cellular embedding: `e s eᵀ` contracts the image. -/
def Contraction.toSub (S : Contraction Y) (e : CellEmbedding Y C) : SubContraction C e.range where
  s := e.mat * S.s * e.matᵀ
  deg1 := by simpa using (e.mat_hasDeg.mul S.deg1).mul e.transpose_mat_hasDeg
  supp σ τ h := by
    obtain ⟨κ, h₁, h₂⟩ := exists_mul_apply_ne_zero h
    obtain ⟨κ', h₃, -⟩ := exists_mul_apply_ne_zero h₁
    simp only [CellEmbedding.mat, transpose_apply, of_apply, ne_eq, ite_eq_right_iff,
      one_ne_zero, imp_false, not_not] at h₂ h₃
    exact ⟨⟨κ', h₃.symm⟩, ⟨κ, h₂.symm⟩⟩
  base := e.toFun S.base
  base_mem := ⟨S.base, rfl⟩
  base_deg := by rw [e.deg_eq, S.base_deg]
  eq σ τ := by
    rintro ⟨τ, rfl⟩
    have h : (C.d * (e.mat * S.s * e.matᵀ) + e.mat * S.s * e.matᵀ * C.d) * e.mat =
        (1 - C.augAt (e.toFun S.base)) * e.mat := by
      have h₁ := e.transpose_mat_mul_mat
      have h₂ := e.transpose_mat_mul_d_mul_mat
      calc _ = C.d * e.mat * S.s * (e.matᵀ * e.mat) + e.mat * S.s * (e.matᵀ * C.d * e.mat) := by
            simp only [Matrix.add_mul, Matrix.mul_assoc]
        _ = e.mat * (Y.d * S.s + S.s * Y.d) := by
            rw [h₁, h₂, e.d_mul_mat]; simp only [Matrix.mul_one, Matrix.mul_add, Matrix.mul_assoc]
        _ = _ := by rw [S.eq, Matrix.mul_sub, Matrix.sub_mul, e.mat_mul_augAt]; simp
    simpa only [e.mul_mat_apply] using congr_fun (congr_fun h σ) τ

/-! ### One-dimensional complexes: intervals, circles, arcs -/

section OneDim

variable (V E : Type) [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E] (src tgt : E → V)

/-- The cellular chains of a finite graph: vertices `inl v`, edges `inr e` with
`∂ e = tgt e - src e`. -/
abbrev oneDim : BasedComplex where
  X := V ⊕ E
  deg := Sum.elim (fun _ ↦ 0) fun _ ↦ 1
  d := Matrix.of fun σ τ ↦ match σ, τ with
    | .inl v, .inr e => (if v = tgt e then 1 else 0) - if v = src e then 1 else 0
    | _, _ => 0
  d_deg := by rintro (v | e) (w | f) h <;> simp_all
  d_d := by ext (v | e) (w | f) <;> simp [Matrix.mul_apply, Fintype.sum_sum_type]

variable {V E src tgt}

@[simp] theorem oneDim_d_inl_inr (v : V) (e : E) :
    (oneDim V E src tgt).d (.inl v) (.inr e) =
      (if v = tgt e then 1 else 0) - if v = src e then 1 else 0 := rfl
@[simp] theorem oneDim_d_inr (e : E) (τ : V ⊕ E) : (oneDim V E src tgt).d (.inr e) τ = 0 := by
  cases τ <;> rfl
@[simp] theorem oneDim_d_inl_inl (v w : V) : (oneDim V E src tgt).d (.inl v) (.inl w) = 0 := rfl

variable {V' E' : Type} [Fintype V'] [DecidableEq V'] [Fintype E'] [DecidableEq E']
  {src' tgt' : E' → V'}

/-- A graph embedding respecting endpoints is a cellular embedding. -/
def oneDimEmb (fV : V → V') (fE : E → E') (hV : Function.Injective fV)
    (hE : Function.Injective fE) (hs : ∀ e, src' (fE e) = fV (src e))
    (ht : ∀ e, tgt' (fE e) = fV (tgt e)) :
    CellEmbedding (oneDim V E src tgt) (oneDim V' E' src' tgt') where
  toFun := Sum.map fV fE
  inj := hV.sumMap hE
  deg_eq := by rintro (v | e) <;> rfl
  d_eq := by rintro (v | e) (w | f) <;> simp [hs, ht, hV.eq_iff]
  closed := by
    rintro (v | e) (w | f) h
    · simp at h
    · by_cases h₁ : v = fV (tgt f)
      · exact ⟨.inl (tgt f), by simp [h₁]⟩
      · by_cases h₂ : v = fV (src f)
        · exact ⟨.inl (src f), by simp [h₂]⟩
        · simp [h₁, h₂, hs, ht] at h
    · simp at h
    · simp at h

end OneDim

/-- The interval `I_ℓ`: vertices `0, …, ℓ` and edges `[j, j+1]`. -/
abbrev interval (ℓ : ℕ) : BasedComplex := oneDim (Fin (ℓ + 1)) (Fin ℓ) Fin.castSucc Fin.succ

/-- The circle `C_m`: vertices and edges `Fin m`, edge `i` from `i` to `i + 1`. -/
abbrev circle (m : ℕ) [NeZero m] : BasedComplex := oneDim (Fin m) (Fin m) id (· + 1)

private theorem telescope (f : ℕ → ℚ) {j ℓ : ℕ} (h : j ≤ ℓ) :
    ∑ i ∈ Finset.range ℓ, (if i < j then f (i + 1) - f i else 0) = f j - f 0 := by
  induction ℓ with
  | zero => obtain rfl : j = 0 := by omega
            simp
  | succ ℓ ih =>
    rw [Finset.sum_range_succ]
    rcases Nat.lt_or_ge j (ℓ + 1) with hj | hj
    · rw [ih (by omega), ite_eq_right (by omega), add_zero]
    · obtain rfl : j = ℓ + 1 := by omega
      rw [Finset.sum_congr rfl fun i hi ↦ ite_eq_left (by simp at hi; omega), Finset.sum_range_sub,
        ite_eq_left (by omega)]
      ring

private theorem interval_sum_vertex {ℓ : ℕ} (k j : Fin (ℓ + 1)) :
    ∑ x : Fin ℓ, ((if k = x.succ then (1 : ℚ) else 0) - if k = x.castSucc then 1 else 0) *
      (if (x : ℕ) < j then 1 else 0) = (if k = j then 1 else 0) - if k = 0 then 1 else 0 := by
  have h := telescope (fun n : ℕ ↦ if (k : ℕ) = n then (1 : ℚ) else 0) (Nat.lt_succ_iff.mp j.2)
  rw [← Fin.sum_univ_eq_sum_range] at h
  convert h using 1
  · refine Finset.sum_congr rfl fun i _ ↦ ?_
    have e1 : k = i.succ ↔ (k : ℕ) = i + 1 := by rw [Fin.ext_iff, Fin.val_succ]
    have e2 : k = i.castSucc ↔ (k : ℕ) = i := by rw [Fin.ext_iff, Fin.val_castSucc]
    by_cases hi : (i : ℕ) < j
    · simp only [hi, ite_true, mul_one, e1, e2]
    · simp only [hi, ite_false, mul_zero]
  · simp only [Fin.ext_iff, Fin.val_zero]

private theorem interval_sum_edge {ℓ : ℕ} (k j : Fin ℓ) :
    ∑ x : Fin (ℓ + 1), (if (k : ℕ) < x then (1 : ℚ) else 0) *
      ((if x = j.succ then 1 else 0) - if x = j.castSucc then 1 else 0) =
      if k = j then 1 else 0 := by
  simp only [mul_sub, mul_ite, mul_one, mul_zero, Finset.sum_sub_distrib, Finset.sum_ite_eq',
    Finset.mem_univ, ite_true]
  simp only [Fin.val_succ, Fin.val_castSucc, Fin.ext_iff]

  split_ifs <;> first | (exfalso; omega) | norm_num

/-- The cone contraction matrix of `I_ℓ`: `s(v_j) = e_0 + ⋯ + e_{j-1}`. -/
def interval.coneMat (ℓ : ℕ) : Matrix (interval ℓ).X (interval ℓ).X ℚ :=
  Matrix.of fun σ τ ↦ match σ, τ with
    | .inr i, .inl j => if (i : ℕ) < j then 1 else 0
    | _, _ => 0

@[simp] theorem interval.coneMat_inr_inl (ℓ : ℕ) (i : Fin ℓ) (j : Fin (ℓ + 1)) :
    interval.coneMat ℓ (.inr i) (.inl j) = if (i : ℕ) < j then 1 else 0 := rfl
@[simp] theorem interval.coneMat_inl (ℓ : ℕ) (k : Fin (ℓ + 1)) (τ : (interval ℓ).X) :
    interval.coneMat ℓ (.inl k) τ = 0 := by cases τ <;> rfl
@[simp] theorem interval.coneMat_inr_inr (ℓ : ℕ) (i j : Fin ℓ) :
    interval.coneMat ℓ (.inr i) (.inr j) = 0 := rfl

/-- The cone contraction of `I_ℓ` to the vertex `0`. -/
def interval.contraction (ℓ : ℕ) : Contraction (interval ℓ) where
  s := interval.coneMat ℓ
  deg1 := by rintro (k | k) (j | j) h <;> simp_all
  base := .inl 0
  base_deg := rfl
  eq := by
    ext (k | k) (j | j) <;>
      simp only [Matrix.add_apply, Matrix.mul_apply, Fintype.sum_sum_type, Matrix.sub_apply, Matrix.one_apply, augAt, aug,
        of_apply, interval.coneMat_inl,
        interval.coneMat_inr_inl, interval.coneMat_inr_inr, mul_zero, zero_mul,
        Finset.sum_const_zero, add_zero, zero_add, Sum.inl.injEq, Sum.inr.injEq,
        reduceCtorEq, ite_false, Sum.elim_inl, Sum.elim_inr, one_ne_zero, ite_true, sub_zero]
    all_goals first | exact interval_sum_vertex _ _ | exact interval_sum_edge _ _ | simp

/-- The sub-path `[a, a + ℓ]` of `I_m`. -/
def interval.subpath (m a ℓ : ℕ) (h : a + ℓ ≤ m) : CellEmbedding (interval ℓ) (interval m) :=
  oneDimEmb (fun j ↦ ⟨a + j, by have := j.2; omega⟩) (fun i ↦ ⟨a + i, by have := i.2; omega⟩)
    (fun x y hxy ↦ by simpa [Fin.ext_iff] using hxy)
    (fun x y hxy ↦ by simpa [Fin.ext_iff] using hxy)
    (fun e ↦ by ext; simp) (fun e ↦ by ext; simp; omega)

/-- The arc `[a, a + ℓ]` of `C_m`, for `ℓ < m`. -/
def circle.arc (m : ℕ) [NeZero m] (a : Fin m) (ℓ : ℕ) (h : ℓ < m) :
    CellEmbedding (interval ℓ) (circle m) :=
  oneDimEmb (fun j ↦ a + Fin.castLE (by omega) j) (fun i ↦ a + Fin.castLE (by omega) i)
    (fun x y hxy ↦ Fin.castLE_injective _ (add_left_cancel hxy))
    (fun x y hxy ↦ Fin.castLE_injective _ (add_left_cancel hxy))
    (fun e ↦ by simp only [id]; congr 1)
    (fun e ↦ by
      rw [add_assoc]; congr 1
      ext; simp only [Fin.val_add, Fin.val_castLE, Fin.val_succ, Fin.val_one', Nat.add_mod_mod]
      exact Nat.mod_eq_of_lt (by have := e.2; omega))

/-! ### Boxes, cubes and tori -/

/-- The iterated tensor product `C 0 ⊗ (C 1 ⊗ ⋯ ⊗ point)`. -/
@[reducible]
def prodComplex : (n : ℕ) → (Fin n → BasedComplex) → BasedComplex
  | 0, _ => point
  | n + 1, C => (C 0).tensor (prodComplex n fun i ↦ C i.succ)

/-- Iterated tensor contraction. -/
def Contraction.prod : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, Contraction (C i)) →
    Contraction (prodComplex n C)
  | 0, _, _ => Contraction.point
  | n + 1, _, S => (S 0).tensor (Contraction.prod n fun i ↦ S i.succ)

/-- The identity embedding. -/
def CellEmbedding.id (C : BasedComplex) : CellEmbedding C C :=
  ⟨_root_.id, Function.injective_id, fun _ ↦ rfl, fun _ _ ↦ rfl, fun ρ _ _ ↦ ⟨ρ, rfl⟩⟩

/-- Products of embeddings. -/
def CellEmbedding.prod : (n : ℕ) → {Y C : Fin n → BasedComplex} →
    (∀ i, CellEmbedding (Y i) (C i)) → CellEmbedding (prodComplex n Y) (prodComplex n C)
  | 0, _, _, _ => CellEmbedding.id _
  | n + 1, _, _, e => (e 0).tensor (CellEmbedding.prod n fun i ↦ e i.succ)

/-- The cubical grid `I_m^{⊗n}` on `[0, m]^n`. -/
abbrev cube (m n : ℕ) : BasedComplex := prodComplex n fun _ ↦ interval m

/-- The cubical torus `C_m^{⊗n}`. -/
abbrev torus (m n : ℕ) [NeZero m] : BasedComplex := prodComplex n fun _ ↦ circle m

/-- The box `I_{ℓ 0} ⊗ ⋯ ⊗ I_{ℓ (n-1)}`. -/
abbrev box {n : ℕ} (ℓ : Fin n → ℕ) : BasedComplex := prodComplex n fun i ↦ interval (ℓ i)

/-- The product cone contraction of a box. -/
def box.contraction {n : ℕ} (ℓ : Fin n → ℕ) : Contraction (box ℓ) :=
  Contraction.prod n fun i ↦ interval.contraction (ℓ i)

/-- The box `∏ [a i, a i + ℓ i]` in the cube. -/
def cube.boxEmb (m : ℕ) {n : ℕ} (a ℓ : Fin n → ℕ) (h : ∀ i, a i + ℓ i ≤ m) :
    CellEmbedding (box ℓ) (cube m n) :=
  CellEmbedding.prod n fun i ↦ interval.subpath m (a i) (ℓ i) (h i)

/-- The box `∏ [a i, a i + ℓ i]` (arcs) in the torus. -/
def torus.boxEmb (m : ℕ) [NeZero m] {n : ℕ} (a : Fin n → Fin m) (ℓ : Fin n → ℕ)
    (h : ∀ i, ℓ i < m) : CellEmbedding (box ℓ) (torus m n) :=
  CellEmbedding.prod n fun i ↦ circle.arc m (a i) (ℓ i) (h i)

/-- Exact contraction of a box of the cube. -/
def cube.boxContraction (m : ℕ) {n : ℕ} (a ℓ : Fin n → ℕ) (h : ∀ i, a i + ℓ i ≤ m) :
    SubContraction (cube m n) (cube.boxEmb m a ℓ h).range :=
  (box.contraction ℓ).toSub _

/-- Exact contraction of a box of the torus. -/
def torus.boxContraction (m : ℕ) [NeZero m] {n : ℕ} (a : Fin n → Fin m) (ℓ : Fin n → ℕ)
    (h : ∀ i, ℓ i < m) : SubContraction (torus m n) (torus.boxEmb m a ℓ h).range :=
  (box.contraction ℓ).toSub _

/-! ### Augmented complexes -/

/-- `ε ∘ d = 0`. -/
def IsAugmented (C : BasedComplex) : Prop := ∀ σ, ∑ τ, C.aug τ * C.d τ σ = 0

theorem Contraction.isAugmented (S : Contraction C) : C.IsAugmented := S.sum_aug_mul_d

theorem isAugmented_point : point.IsAugmented := fun _ ↦ by simp [point]

theorem isAugmented_oneDim (V E : Type) [Fintype V] [DecidableEq V] [Fintype E] [DecidableEq E]
    (src tgt : E → V) : (oneDim V E src tgt).IsAugmented := by
  rintro (v | e) <;> simp [Fintype.sum_sum_type, aug]

theorem IsAugmented.tensor (hC : C.IsAugmented) (hD : D.IsAugmented) :
    (C.tensor D).IsAugmented := by
  rintro ⟨σ, σ'⟩
  simp only [tensor_aug, Matrix.add_apply, kronecker_apply, Fintype.sum_prod_type, mul_add,
    Finset.sum_add_distrib]
  have e₁ : ∀ τ : C.X, ∑ τ' : D.X, C.aug τ * D.aug τ' * (C.d τ σ * (1 : Matrix D.X D.X ℚ) τ' σ') =
      D.aug σ' * (C.aug τ * C.d τ σ) := fun τ ↦ by
    rw [Finset.sum_eq_single σ' (fun τ' _ h ↦ by simp [one_apply_ne h]) (by simp)]
    simp; ring
  have e₂ : ∀ τ : C.X, ∑ τ' : D.X, C.aug τ * D.aug τ' * (C.sgn τ σ * D.d τ' σ') =
      C.aug τ * C.sgn τ σ * ∑ τ', D.aug τ' * D.d τ' σ' := fun τ ↦ by
    rw [Finset.mul_sum]; exact Finset.sum_congr rfl fun _ _ ↦ by ring
  simp only [e₁, e₂, hD σ', ← Finset.mul_sum, hC σ, mul_zero, Finset.sum_const_zero, add_zero]

theorem IsAugmented.prod : (n : ℕ) → {C : Fin n → BasedComplex} → (∀ i, (C i).IsAugmented) →
    (prodComplex n C).IsAugmented
  | 0, _, _ => isAugmented_point
  | n + 1, _, h => (h 0).tensor (IsAugmented.prod n fun i ↦ h i.succ)

/-! ### Contractible complexes are equivalent to a point -/

/-- The augmentation `C → point`. -/
def augHom (hC : C.IsAugmented) : Hom C point where
  f := Matrix.of fun _ σ ↦ C.aug σ
  deg0 _ σ h := by
    simp only [of_apply, aug, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    simp [h]
  comm := by
    ext _ σ
    simp only [point, Matrix.zero_apply, Matrix.mul_apply, of_apply, zero_mul, Finset.sum_const_zero]
    exact (hC σ).symm

/-- The inclusion of a vertex `point → C`. -/
def vertexHom {b : C.X} (hb : C.deg b = 0) : Hom point C where
  f := Matrix.of fun σ _ ↦ if σ = b then 1 else 0
  deg0 σ _ h := by
    simp only [of_apply, ne_eq, ite_eq_right_iff, one_ne_zero, imp_false, not_not] at h
    simp [h, hb]
  comm := by
    ext σ _
    simp only [point, Matrix.zero_apply, Matrix.mul_apply, of_apply, mul_ite, mul_one, mul_zero,
      Finset.sum_ite_eq', Finset.mem_univ, ite_true, Finset.sum_const_zero]
    by_contra h
    have := C.d_deg σ b h
    omega

/-- A contraction is a homotopy equivalence with the point. -/
def Contraction.htpyEquivPoint (S : Contraction C) : HtpyEquiv C BasedComplex.point where
  hom := augHom S.isAugmented
  inv := vertexHom S.base_deg
  homInv :=
    { h := -S.s
      deg1 := S.deg1.neg
      eq := by
        have e : (vertexHom S.base_deg).f * (augHom S.isAugmented).f = C.augAt S.base := by
          ext σ τ; simp [vertexHom, augHom, augAt, Matrix.mul_apply, BasedComplex.point]
        rw [Hom.comp_f, e, Hom.id_f, Matrix.mul_neg, Matrix.neg_mul, ← neg_add, S.eq]; abel }
  invHom := Htpy.ofEq <| Hom.ext <| by
    ext ⟨⟩ ⟨⟩
    simp [vertexHom, augHom, Matrix.mul_apply, aug, S.base_deg, Hom.id, BasedComplex.point]

end BasedComplex

end HSFormal.Cubical

end

end _Consolidated_002

-- Source: HSFormal.LTheory.Model.NegK.High.RegNoeth
section _Consolidated_003

@[expose] public section

/-!
# Theorem R, part 2: noetherianity and finite resolutions (NegKHigh module N10, `RegNoeth`)

`blueprint/negK-high.md` §4, steps (R3) and (R4), and the splitting used by (R7).

* **(R3)** `isNoetherianRing_monoidAlgebra`: `k[G]` is (left) noetherian for `k` noetherian and
  `G` finite (`k[G]` is a finite `k`-module, so left ideals are finitely generated already over
  `k`); `isNoetherianRing_laurent`, `isNoetherianRing_lpComm`.
* **(R4)** `exists_resolution_step`: over a left noetherian ring, a finitely generated module of
  `pd ≤ d + 1` is a quotient of some `S^k` by a finitely generated kernel of `pd ≤ d`.  Iterating
  this gives a finite resolution by finitely generated free modules ending in a projective; the
  iteration itself is done (with localization) in `RegLocal`.
* `exists_prodEquiv_of_surjective`: a surjection onto a projective splits, `F ≃ ker f × M`
  (the splitting step of the Euler characteristic argument (R7)).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open CategoryTheory

namespace HSFormal.LTheory.Reg

universe u

section Noetherian

/-- **(R3)** The group ring of a finite group over a noetherian commutative ring is (left)
noetherian. -/
lemma isNoetherianRing_monoidAlgebra (k : Type u) [CommRing k] [IsNoetherianRing k] (G : Type u)
    [Group G] [Finite G] : IsNoetherianRing (MonoidAlgebra k G) := by
  have : IsNoetherian k (MonoidAlgebra k G) := isNoetherian_of_isNoetherianRing_of_finite k _
  exact isNoetherian_of_tower k this

/-- Laurent extensions of noetherian commutative rings are noetherian. -/
instance isNoetherianRing_laurent (A : Type u) [CommRing A] [IsNoetherianRing A] :
    IsNoetherianRing (LaurentPolynomial A) :=
  IsLocalization.isNoetherianRing (Submonoid.powers (Polynomial.X : Polynomial A)) _
    inferInstance

/-- Iterated Laurent extensions of noetherian commutative rings are noetherian. -/
lemma isNoetherianRing_lpComm : ∀ (n : ℕ) (A : CommRingCat.{u}) [IsNoetherianRing A],
    IsNoetherianRing (lpComm n A)
  | 0, _, _ => ‹_›
  | n + 1, A, _ => isNoetherianRing_lpComm n (CommRingCat.of (LaurentPolynomial A))

/-- **(R3)** for `S = C[G]`, `C = lpComm n (K[X])`. -/
lemma isNoetherianRing_lpComm_polynomial_monoidAlgebra (K : Type u) [Field K] (G : Type u)
    [Group G] [Finite G] (n : ℕ) :
    IsNoetherianRing (MonoidAlgebra (lpComm n (CommRingCat.of (Polynomial K))) G) := by
  have := isNoetherianRing_lpComm n (CommRingCat.of (Polynomial K))
  exact isNoetherianRing_monoidAlgebra _ G

end Noetherian

section Resolution

variable {S : Type u} [Ring S]

/-- **(R4), one step.** Over a left noetherian ring, a finitely generated module of `pd ≤ d + 1`
is a quotient of a finite free module by a finitely generated submodule of `pd ≤ d`. -/
lemma exists_resolution_step [IsNoetherianRing S] (M : Type u) [AddCommGroup M] [Module S M]
    [Module.Finite S M] {d : ℕ} (hM : PdLE S M (d + 1)) :
    ∃ (k : ℕ) (f : (Fin k → S) →ₗ[S] M), Function.Surjective f ∧
      Module.Finite S (LinearMap.ker f) ∧ PdLE S (LinearMap.ker f) d := by
  obtain ⟨k, f, hf⟩ := Module.Finite.exists_fin' S M
  exact ⟨k, f, hf, inferInstance, pdLE_ker f hf (pdLE_of_projective _) hM⟩

variable {F M : Type*} [AddCommGroup F] [Module S F] [AddCommGroup M] [Module S M]

/-- A surjection onto a projective module splits: `F ≃ ker f × M`. -/
lemma exists_prodEquiv_of_surjective [Module.Projective S M] (f : F →ₗ[S] M)
    (hf : Function.Surjective f) : Nonempty ((LinearMap.ker f × M) ≃ₗ[S] F) := by
  obtain ⟨σ, hσ⟩ := Module.projective_lifting_property f LinearMap.id hf
  have hσ' : ∀ m, f (σ m) = m := fun m ↦ congrArg (fun g : M →ₗ[S] M ↦ g m) hσ
  refine ⟨LinearEquiv.ofBijective ((LinearMap.ker f).subtype.coprod σ) ⟨?_, ?_⟩⟩
  · rw [← LinearMap.ker_eq_bot, LinearMap.ker_eq_bot']
    rintro ⟨x, m⟩ h
    simp only [LinearMap.coprod_apply, Submodule.coe_subtype] at h
    have hm : m = 0 := by
      have := congrArg f h
      rwa [map_add, LinearMap.mem_ker.mp x.2, hσ', zero_add, map_zero] at this
    subst hm
    rw [map_zero, add_zero] at h
    ext <;> simp [h]
  · intro y
    refine ⟨(⟨y - σ (f y), ?_⟩, f y), ?_⟩
    · rw [LinearMap.mem_ker, map_sub, hσ', sub_self]
    · simp

end Resolution

end HSFormal.LTheory.Reg

end

end _Consolidated_003

-- Source: HSFormal.PadicStabilizers
section _Consolidated_004

@[expose] public section

/-!
# Stabilizers of points moved by a p-adic tail

Power subgroups of `ℤ_[p]` are ordered by reversed exponents. Together with the
closed-subgroup classification, this shows that a closed subgroup that does not
contain `p^j ℤ_[p]` lies in `p^(j+1) ℤ_[p]`.

For a continuous action on a Hausdorff space, point stabilizers are closed.
Consequently, a point outside the fixed-point set of the `j`th tail has its
stabilizer inside the next tail. This conclusion uses actual nonfixedness of
the point; it does not assert existence of such points or exclude faithful
p-adic actions on manifolds.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

open Topology

section SubgroupOrder

variable {p : ℕ} [Fact p.Prime]

/-- Power subgroups are ordered by reversed exponents. -/
theorem padicPowerSubgroup_le_iff (m n : ℕ) :
    padicPowerSubgroup p m ≤ padicPowerSubgroup p n ↔ n ≤ m := by
  simp only [padicPowerSubgroup, Submodule.toAddSubgroup_le,
    Ideal.span_singleton_le_span_singleton]
  exact pow_dvd_pow_iff (NeZero.ne _) PadicInt.irreducible_p.not_isUnit

/-- A closed subgroup that fails to contain one tail lies inside the next tail. -/
theorem padicClosedSubgroup_le_nextPower_of_not_power_le (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) (j : ℕ) (hnot : ¬ padicPowerSubgroup p j ≤ H) :
    H ≤ padicPowerSubgroup p (j + 1) := by
  by_cases hzero : H = ⊥
  · rw [hzero]
    exact bot_le
  obtain ⟨n, rfl⟩ := padicClosedSubgroup_eq_power H hH hzero
  have hn : j < n := lt_of_not_ge (fun hnj =>
    hnot ((padicPowerSubgroup_le_iff j n).mpr hnj))
  exact (padicPowerSubgroup_le_iff n (j + 1)).mpr (Nat.succ_le_of_lt hn)

end SubgroupOrder

section Stabilizers

variable {p : ℕ} [Fact p.Prime] {X : Type*} [TopologicalSpace X]
  [T2Space X] [AddAction ℤ_[p] X] [ContinuousVAdd ℤ_[p] X]

/-- Point stabilizers of a continuous p-adic action on a Hausdorff space are closed. -/
theorem padicStabilizer_isClosed (x : X) :
    IsClosed (AddAction.stabilizer ℤ_[p] x : Set ℤ_[p]) := by
  change IsClosed {a : ℤ_[p] | a +ᵥ x = x}
  exact isClosed_eq (continuous_id.vadd continuous_const) continuous_const

/-- A point not fixed by the whole `j`th tail has stabilizer contained in the next tail. -/
theorem padicStabilizer_le_nextPower_of_not_fixed (j : ℕ) (x : X)
    (hnot : x ∉ AddAction.fixedPoints (padicPowerSubgroup p j) X) :
    AddAction.stabilizer ℤ_[p] x ≤ padicPowerSubgroup p (j + 1) := by
  apply padicClosedSubgroup_le_nextPower_of_not_power_le _ (padicStabilizer_isClosed x) j
  intro hle
  apply hnot
  exact AddAction.mem_fixedPoints.mpr (fun a =>
    AddAction.mem_stabilizer_iff.mp (hle a.property))

end Stabilizers

end HSFormal

end

end _Consolidated_004
