/-
Copyright (c) 2026 A. Dabrowski, Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import HSFormal.Brouwer.All
public import HSFormal.Core.Part01
public import Mathlib.Algebra.Exact.Basic
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Geometry.Manifold.Algebra.LieGroup
public import Mathlib.Geometry.Manifold.ChartedSpace
public import Mathlib.Geometry.Manifold.Instances.Real
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Prod
public import Mathlib.NumberTheory.Padics.PadicIntegers
public import Mathlib.NumberTheory.Padics.ProperSpace
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.Topology.Algebra.Group.Basic
public import Mathlib.Topology.Algebra.MulAction
public import Mathlib.Topology.Baire.Lemmas
public import Mathlib.Topology.Baire.LocallyCompactRegular
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.Homotopy.Basic
public import Mathlib.Topology.MetricSpace.Defs
public import Mathlib.Topology.MetricSpace.IsometricSMul
public import Mathlib.Topology.MetricSpace.Pseudo.Lemmas
public import Mathlib.Topology.MetricSpace.Ultra.TotallySeparated
public import Mathlib.Topology.Metrizable.Urysohn
public import Mathlib.Topology.Piecewise

/-!
# `HSFormal.Core.Part02`

Consolidated from 16 module(s) to reduce build overhead.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/
-- Source: HSFormal.GraphType
section _Consolidated_001

@[expose] public section

/-!
# Graph type and the free-sheet translation (manuscript §§5, 8–10)

A labelled rational matrix has *graph type* `h ∈ H` (§8, l.544–548) when each nonzero entry
from `a` to `b` has `d(target b, h • source a)` small; `graphProp` is the largest such
distance.  Graph types multiply under composition, are inverted by transpose duality, and the
identity has type `1`.  For `X = T × Y` with `H` acting on `T` only this is the manuscript's pair
of conditions (`graphProp_prod_le_iff`).

For a group `Γ`, `sheet g u = u ⊗ R_{g⁻¹}` copies `u` from sheet `s` to sheet `s g⁻¹` (l.294,
with `R_h : b ↦ b h`, blueprint s10-11 S5).  With the sheet labels `ρ s • ℓ` of (10.1) its
propagation is exactly the graph error of `u` at `ρ g` (`prop_sheet`): graph displacement and
sheet shift cancel (l.851).  Hence families of graph type `τ i j`, uniformly in `j`, become
morphisms of `𝒜_G(X)` and `ℬ_{G,Z}(X)` after the shift, and so do their sums such as the
averaged projector (10.2).  The free-sheet functor `𝒜_1(X) → 𝒜_G(X)` is the type-`1` case.
Finally the reachable-band factorization of Lemma 9.1 is lifted to the sheets.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Matrix CategoryTheory CategoryTheory.Limits Metric
open scoped Classical ENNReal Topology Pointwise

universe u

/-! ### Graph type of a labelled matrix -/

section GraphProp

variable {H X A B C : Type*} [Group H] [MulAction H X] [PseudoEMetricSpace X]
  {u v : Matrix B A ℚ} {source : A → X} {target : B → X}

theorem prop_sum_le {ι : Type*} (s : Finset ι) (w : ι → Matrix B A ℚ) :
    prop (∑ j ∈ s, w j) source target ≤ ⨆ j ∈ s, prop (w j) source target := by
  refine prop_le_iff.mpr fun b a hba ↦ ?_
  rw [Matrix.sum_apply] at hba
  obtain ⟨j, hj, hne⟩ := Finset.exists_ne_zero_of_sum_ne_zero hba
  exact (edist_le_prop hne).trans (le_iSup₂_of_le j hj le_rfl)

/-- The graph-type-`h` error `sup_{u b a ≠ 0} d(target b, h • source a)` of manuscript §8. -/
def graphProp (h : H) (u : Matrix B A ℚ) (source : A → X) (target : B → X) : ℝ≥0∞ :=
  prop u (fun a ↦ h • source a) target

theorem graphProp_le_iff {h : H} {r : ℝ≥0∞} :
    graphProp h u source target ≤ r ↔ ∀ b a, u b a ≠ 0 → edist (target b) (h • source a) ≤ r :=
  prop_le_iff

theorem edist_le_graphProp {h : H} {b : B} {a : A} (hba : u b a ≠ 0) :
    edist (target b) (h • source a) ≤ graphProp h u source target :=
  edist_le_prop (u := u) (source := fun a ↦ h • source a) (target := target) hba

/-- Type `1` is ordinary propagation (2.1). -/
@[simp]
theorem graphProp_one : graphProp (1 : H) u source target = prop u source target := by
  simp [graphProp]

@[simp]
theorem graphProp_zero (h : H) : graphProp h (0 : Matrix B A ℚ) source target = 0 :=
  prop_zero

theorem graphProp_add_le (h : H) :
    graphProp h (u + v) source target ≤
      max (graphProp h u source target) (graphProp h v source target) :=
  prop_add_le

theorem graphProp_smul_le (h : H) (c : ℚ) :
    graphProp h (c • u) source target ≤ graphProp h u source target :=
  prop_smul_le c

@[simp]
theorem graphProp_neg (h : H) : graphProp h (-u) source target = graphProp h u source target :=
  prop_neg

theorem graphProp_sub_le (h : H) :
    graphProp h (u - v) source target ≤
      max (graphProp h u source target) (graphProp h v source target) := by
  simpa [sub_eq_add_neg] using graphProp_add_le (u := u) (v := -v) (source := source)
    (target := target) h

theorem graphProp_submatrix_le {A' B' : Type*} (f : A' → A) (g : B' → B) (h : H) :
    graphProp h (u.submatrix g f) (source ∘ f) (target ∘ g) ≤ graphProp h u source target :=
  prop_submatrix_le (source := fun a ↦ h • source a) f g

/-- Graph-type maps have small propagation in an invariant non-expanding control coordinate,
such as the `f`-coordinate of `T × Sⁿ`. -/
theorem prop_comp_le_graphProp {Y : Type*} [PseudoEMetricSpace Y] {φ : X → Y}
    (hφ : LipschitzWith 1 φ) (hinv : ∀ (h : H) x, φ (h • x) = φ x) (h : H) :
    prop u (φ ∘ source) (φ ∘ target) ≤ graphProp h u source target :=
  prop_le_iff.mpr fun b a hba ↦ by
    have := (hφ.edist_le_mul (target b) (h • source a)).trans
      (by simpa using edist_le_graphProp (h := h) hba)
    simpa [hinv] using this

/-- For `X = T × Y` with `H` acting trivially on `Y`, graph type `h` means that the
`Y`-coordinates approach each other and `d_T(target, h • source) → 0` (manuscript l.546). -/
theorem graphProp_prod_le_iff {T Y : Type*} [PseudoEMetricSpace T] [PseudoEMetricSpace Y]
    [MulAction H T] [MulAction H Y] (htriv : ∀ (h : H) (y : Y), h • y = y)
    {source : A → T × Y} {target : B → T × Y} {h : H} {r : ℝ≥0∞} :
    graphProp h u source target ≤ r ↔ ∀ b a, u b a ≠ 0 →
      edist (target b).1 (h • (source a).1) ≤ r ∧ edist (target b).2 (source a).2 ≤ r := by
  simp only [graphProp_le_iff, Prod.edist_eq, max_le_iff, Prod.smul_fst, Prod.smul_snd, htriv]

variable [IsIsometricSMul H X]

/-- **Graph types multiply:** type `g` after type `h` has type `g * h`. -/
theorem graphProp_mul_le [Fintype B] (g h : H) (w : Matrix C B ℚ) (u : Matrix B A ℚ)
    (source : A → X) (middle : B → X) (target : C → X) :
    graphProp (g * h) (w * u) source target ≤
      graphProp h u source middle + graphProp g w middle target := by
  refine prop_le_iff.mpr fun c a hca ↦ ?_
  obtain ⟨b, hw, hu⟩ := matrix_mul_entry_nonzero_witness u w c a hca
  calc edist (target c) ((g * h) • source a)
      ≤ edist (target c) (g • middle b) + edist (g • middle b) ((g * h) • source a) :=
        edist_triangle _ _ _
    _ = edist (target c) (g • middle b) + edist (middle b) (h • source a) := by
        rw [← smul_smul, edist_smul_left]
    _ ≤ graphProp g w middle target + graphProp h u source middle :=
        add_le_add (edist_le_graphProp hw) (edist_le_graphProp hu)
    _ = _ := add_comm _ _

/-- **Duality inverts graph types.** -/
@[simp]
theorem graphProp_transpose (h : H) :
    graphProp h⁻¹ uᵀ target source = graphProp h u source target := by
  simp only [graphProp, prop, Matrix.transpose_apply]
  rw [iSup_comm]
  refine iSup_congr fun b ↦ iSup_congr fun a ↦ iSup_congr fun _ ↦ ?_
  rw [← edist_smul_left h, smul_inv_smul, edist_comm]

end GraphProp

/-! ### Sheet shifts `u ⊗ R_{g⁻¹}` -/

section Sheet

variable {Γ : Type*} [Group Γ] {A B C : Type*}

/-- The sheet shift `u ⊗ R_{g⁻¹}` of (5.2), (10.2): the block `u` from sheet `s` to `s g⁻¹`. -/
def sheet (g : Γ) (u : Matrix B A ℚ) : Matrix (B × Γ) (A × Γ) ℚ :=
  Matrix.of fun p q ↦ if q.2 = p.2 * g then u p.1 q.1 else 0

@[simp]
theorem sheet_apply (g : Γ) (u : Matrix B A ℚ) (p : B × Γ) (q : A × Γ) :
    sheet g u p q = if q.2 = p.2 * g then u p.1 q.1 else 0 :=
  rfl

theorem sheet_apply_ne_zero {g : Γ} {u : Matrix B A ℚ} {p : B × Γ} {q : A × Γ}
    (h : sheet g u p q ≠ 0) : q.2 = p.2 * g ∧ u p.1 q.1 ≠ 0 := by
  by_cases hq : q.2 = p.2 * g <;> simp_all

@[simp]
theorem sheet_zero (g : Γ) : sheet g (0 : Matrix B A ℚ) = 0 := by
  ext; simp

theorem sheet_add (g : Γ) (u v : Matrix B A ℚ) : sheet g (u + v) = sheet g u + sheet g v := by
  ext p q; by_cases hq : q.2 = p.2 * g <;> simp [hq]

theorem sheet_smul (g : Γ) (c : ℚ) (u : Matrix B A ℚ) : sheet g (c • u) = c • sheet g u := by
  ext p q; by_cases hq : q.2 = p.2 * g <;> simp [hq]

theorem sheet_neg (g : Γ) (u : Matrix B A ℚ) : sheet g (-u) = -sheet g u := by
  ext p q; by_cases hq : q.2 = p.2 * g <;> simp [hq]

theorem sheet_sub (g : Γ) (u v : Matrix B A ℚ) : sheet g (u - v) = sheet g u - sheet g v := by
  ext p q; by_cases hq : q.2 = p.2 * g <;> simp [hq]

/-- The identity is the type-`1` shift of the identity. -/
@[simp]
theorem sheet_one_one [DecidableEq A] : sheet (1 : Γ) (1 : Matrix A A ℚ) = 1 := by
  ext ⟨b, s'⟩ ⟨a, s⟩
  simp only [sheet_apply, mul_one, Matrix.one_apply, Prod.mk.injEq]
  by_cases hs : s = s'
  · subst hs; simp
  · have : s' ≠ s := Ne.symm hs
    simp [hs, this]

/-- Sheet shifts compose: `(w ⊗ R_{g⁻¹})(u ⊗ R_{h⁻¹}) = wu ⊗ R_{(gh)⁻¹}`. -/
theorem sheet_mul [Fintype B] [Fintype Γ] (g h : Γ) (w : Matrix C B ℚ) (u : Matrix B A ℚ) :
    sheet g w * sheet h u = sheet (g * h) (w * u) := by
  ext ⟨c, s''⟩ ⟨a, s⟩
  simp only [Matrix.mul_apply, sheet_apply, Fintype.sum_prod_type, ite_mul, zero_mul,
    Finset.sum_ite_eq', Finset.mem_univ, ite_true, mul_assoc]
  by_cases hs : s = s'' * (g * h) <;> simp [hs]

/-- Duality reverses the sheet translation. -/
theorem sheet_transpose (g : Γ) (u : Matrix B A ℚ) : (sheet g u)ᵀ = sheet g⁻¹ uᵀ := by
  ext ⟨a, s⟩ ⟨b, s'⟩
  have : s = s' * g ↔ s' = s * g⁻¹ := by
    constructor <;> rintro rfl <;> simp
  simp only [transpose_apply, sheet_apply, this]

theorem isEquivariant_sheet {m n : ℕ} (g : Γ) (u : Matrix (Fin n) (Fin m) ℚ) :
    IsEquivariant (sheet g u) := by
  intro x b' b
  simp only [sheet_apply, mul_assoc, mul_right_inj]

/-- Every equivariant matrix is a sum of sheet shifts, `u = ∑_g u_g ⊗ R_{g⁻¹}` with
`u_g k' k = u (k', 1) (k, g)`; cf. `E_{ab} = q⁻¹ A_{a⁻¹b}` in (5.3). -/
theorem eq_sum_sheet [Fintype Γ] {m n : ℕ} {u : Matrix (Fin n × Γ) (Fin m × Γ) ℚ}
    (hu : IsEquivariant u) : u = ∑ g, sheet g (Matrix.of fun k' k ↦ u (k', 1) (k, g)) := by
  ext ⟨k', s'⟩ ⟨k, s⟩
  rw [Matrix.sum_apply, Finset.sum_eq_single (s'⁻¹ * s)]
  · have := hu s' (k', 1) (k, s'⁻¹ * s)
    simp only [mul_one, mul_inv_cancel_left] at this
    simp [this]
  · intro g _ hg
    rw [sheet_apply, ite_eq_right]
    rintro rfl
    exact hg (by simp)
  · simp

variable {H X : Type*} [Group H] [MulAction H X] [PseudoEMetricSpace X]

/-- The sheet labels (10.1): sheet `s` over `a` is labelled `ρ s • ℓ a`. -/
def sheetLabel (ρ : Γ →* H) (ℓ : A → X) (q : A × Γ) : X :=
  ρ q.2 • ℓ q.1

/-- **Graph displacement and sheet shift cancel** (l.851): the propagation of the shifted
matrix is exactly the graph error of the original. -/
theorem prop_sheet [IsIsometricSMul H X] (ρ : Γ →* H) (g : Γ) (u : Matrix B A ℚ)
    (source : A → X) (target : B → X) :
    prop (sheet g u) (sheetLabel ρ source) (sheetLabel ρ target) =
      graphProp (ρ g) u source target := by
  refine le_antisymm (prop_le_iff.mpr fun p q hpq ↦ ?_) (prop_le_iff.mpr fun b a hba ↦ ?_)
  · obtain ⟨hq, hu⟩ := sheet_apply_ne_zero hpq
    calc edist (sheetLabel ρ target p) (sheetLabel ρ source q)
        = edist (target p.1) (ρ g • source q.1) := by
          rw [sheetLabel, sheetLabel, hq, map_mul, ← smul_smul, edist_smul_left]
      _ ≤ _ := edist_le_graphProp hu
  · have : sheet g u (b, 1) (a, g) ≠ 0 := by simpa using hba
    simpa [sheetLabel] using edist_le_prop (source := sheetLabel ρ source)
      (target := sheetLabel ρ target) this

end Sheet

/-! ### Graph-type families and their sheet shifts in `𝒜_G(X)` -/

section Families

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X]

namespace AsymptoticObject

/-- Matrix sequences between the orbit representatives, i.e. on one sheet. -/
abbrev ScalarFamily (M N : AsymptoticObject π X) : Type :=
  ∀ i, Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ

/-- Families `a i j` of matrix sequences, indexed by `j ∈ J i` (e.g. `J i = G i`). -/
abbrev GraphFamily (J : ℕ → Type*) (M N : AsymptoticObject π X) :=
  ∀ i, J i → Matrix (Fin (N.rank i)) (Fin (M.rank i)) ℚ

omit [PseudoEMetricSpace X] in
theorem fullLabel_eq_sheetLabel (M : AsymptoticObject π X) (i : ℕ) :
    M.fullLabel i = sheetLabel (π i) (M.label i) :=
  rfl

variable {M N P : AsymptoticObject π X} {J J' : ℕ → Type*}

/-- Manuscript §8: the sequence `u` has graph type `g = (g i)`. -/
def IsGraphType (g : ∀ i, G i) (u : ScalarFamily M N) : Prop :=
  Tendsto (fun i ↦ graphProp (π i (g i)) (u i) (M.label i) (N.label i)) atTop (𝓝 0)

/-- The sheet shift `u ⊗ R_{g⁻¹}` of a matrix sequence. -/
def sheetFamily (g : ∀ i, G i) (u : ScalarFamily M N) : Family M N :=
  fun i ↦ sheet (g i) (u i)

/-- The uniform graph error `sup_j` of a family `a i j` of types `τ i j`. -/
def graphPropSeq (τ : ∀ i, J i → G i) (a : GraphFamily J M N) (i : ℕ) : ℝ≥0∞ :=
  ⨆ j, graphProp (π i (τ i j)) (a i j) (M.label i) (N.label i)

/-- Manuscript §8: `a i j` has graph type `τ i j`, uniformly in `j` and `i`.  For `J i = G i`
and `τ i = id` this is "`A_g` has graph type `g` uniformly in `g ∈ G i`". -/
def HasGraphType (τ : ∀ i, J i → G i) (a : GraphFamily J M N) : Prop :=
  Tendsto (graphPropSeq τ a) atTop (𝓝 0)

theorem graphProp_le_graphPropSeq (τ : ∀ i, J i → G i) (a : GraphFamily J M N) (i : ℕ)
    (j : J i) : graphProp (π i (τ i j)) (a i j) (M.label i) (N.label i) ≤ graphPropSeq τ a i :=
  le_iSup (fun j ↦ graphProp (π i (τ i j)) (a i j) (M.label i) (N.label i)) j

namespace IsGraphType

variable {g : ∀ i, G i} {u u' : ScalarFamily M N}

theorem add (hu : IsGraphType g u) (hu' : IsGraphType g u') : IsGraphType g (u + u') :=
  tendsto_zero_of_le (by simpa using hu.max hu') fun _ ↦ graphProp_add_le _

theorem smul (c : ℚ) (hu : IsGraphType g u) : IsGraphType g (c • u) :=
  tendsto_zero_of_le hu fun _ ↦ graphProp_smul_le _ c

theorem neg (hu : IsGraphType g u) : IsGraphType g (-u) := by
  simpa [IsGraphType] using hu

theorem sub (hu : IsGraphType g u) (hu' : IsGraphType g u') : IsGraphType g (u - u') := by
  simpa [sub_eq_add_neg] using hu.add hu'.neg

end IsGraphType

theorem isGraphType_one (M : AsymptoticObject π X) :
    IsGraphType (M := M) (N := M) 1 fun _ ↦ 1 :=
  tendsto_zero_of_forall_eq_zero fun i ↦ by simp [prop_one]

/-- Type `1` is ordinary control of the orbit representatives. -/
theorem isGraphType_one_iff {u : ScalarFamily M N} :
    IsGraphType 1 u ↔ Tendsto (fun i ↦ prop (u i) (M.label i) (N.label i)) atTop (𝓝 0) := by
  simp [IsGraphType]

namespace HasGraphType

variable {τ : ∀ i, J i → G i} {a a' : GraphFamily J M N}

/-- Each choice `j i` gives a sequence of graph type `τ i (j i)`. -/
theorem apply (ha : HasGraphType τ a) (j : ∀ i, J i) :
    IsGraphType (fun i ↦ τ i (j i)) (fun i ↦ a i (j i)) :=
  tendsto_zero_of_le ha fun i ↦ graphProp_le_graphPropSeq τ a i (j i)

theorem reindex (ha : HasGraphType τ a) (e : ∀ i, J' i → J i) :
    HasGraphType (fun i j ↦ τ i (e i j)) (fun i j ↦ a i (e i j)) :=
  tendsto_zero_of_le ha fun i ↦ iSup_le fun j ↦ graphProp_le_graphPropSeq τ a i (e i j)

theorem add (ha : HasGraphType τ a) (ha' : HasGraphType τ a') :
    HasGraphType τ (fun i j ↦ a i j + a' i j) :=
  tendsto_zero_of_le (by simpa using ha.max ha') fun i ↦ iSup_le fun j ↦
    (graphProp_add_le _).trans (max_le_max (graphProp_le_graphPropSeq τ a i j)
      (graphProp_le_graphPropSeq τ a' i j))

/-- Coefficients are unrestricted (manuscript §2). -/
theorem smul (c : ∀ i, J i → ℚ) (ha : HasGraphType τ a) :
    HasGraphType τ (fun i j ↦ c i j • a i j) :=
  tendsto_zero_of_le ha fun i ↦ iSup_le fun j ↦
    (graphProp_smul_le _ _).trans (graphProp_le_graphPropSeq τ a i j)

theorem neg (ha : HasGraphType τ a) : HasGraphType τ (fun i j ↦ -a i j) := by
  have : graphPropSeq τ (fun i j ↦ -a i j) = graphPropSeq τ a := funext fun i ↦ by
    simp [graphPropSeq]
  rwa [HasGraphType, this]

theorem sub (ha : HasGraphType τ a) (ha' : HasGraphType τ a') :
    HasGraphType τ (fun i j ↦ a i j - a' i j) := by
  simpa [sub_eq_add_neg] using ha.add ha'.neg

end HasGraphType

/-- The identity has graph type `1`. -/
theorem hasGraphType_one (M : AsymptoticObject π X) :
    HasGraphType (J := J) (M := M) (N := M) (fun _ _ ↦ 1) fun _ _ ↦ 1 :=
  tendsto_zero_of_forall_eq_zero fun i ↦ le_antisymm (iSup_le fun _ ↦ by simp [prop_one]) bot_le

/-- `∑_j a i j ⊗ R_{(τ i j)⁻¹}`. -/
def graphSumFamily [∀ i, Fintype (J i)] (τ : ∀ i, J i → G i) (a : GraphFamily J M N) :
    Family M N :=
  fun i ↦ ∑ j, sheet (τ i j) (a i j)

/-! #### Isometric actions: graph types multiply and invert -/

variable [IsIsometricSMul H X]

theorem propSeq_sheetFamily (g : ∀ i, G i) (u : ScalarFamily M N) (i : ℕ) :
    propSeq M N (sheetFamily g u) i = graphProp (π i (g i)) (u i) (M.label i) (N.label i) :=
  prop_sheet (π i) (g i) (u i) (M.label i) (N.label i)

/-- **Free-sheet translation.** After the shift `s ↦ s g⁻¹` with sheet labels `χ(s) t`, a
matrix sequence is a morphism of `𝒜_G(X)` exactly when it has graph type `g`. -/
theorem isControlled_sheetFamily_iff {g : ∀ i, G i} {u : ScalarFamily M N} :
    IsControlled M N (sheetFamily g u) ↔ IsGraphType g u := by
  have : propSeq M N (sheetFamily g u) =
      fun i ↦ graphProp (π i (g i)) (u i) (M.label i) (N.label i) :=
    funext (propSeq_sheetFamily g u)
  refine ⟨fun h ↦ ?_, fun h ↦ ⟨fun i ↦ isEquivariant_sheet _ _, ?_⟩⟩
  · have h' := h.tendsto_prop
    rwa [this] at h'
  · rw [this]; exact h

namespace IsGraphType

variable {g h : ∀ i, G i} {u : ScalarFamily M N}

/-- **Graph types multiply:** type `g` followed by type `h` has type `h g`. -/
theorem comp {v : ScalarFamily N P} (hu : IsGraphType g u) (hv : IsGraphType h v) :
    IsGraphType (fun i ↦ h i * g i) (fun i ↦ v i * u i) :=
  tendsto_zero_of_le (by simpa using Filter.Tendsto.add hu hv) fun i ↦ by
    rw [map_mul]; exact graphProp_mul_le _ _ _ _ _ _ _

/-- **Duality inverts graph types.** -/
theorem transpose (hu : IsGraphType g u) :
    IsGraphType (M := N) (N := M) (fun i ↦ (g i)⁻¹) (fun i ↦ (u i)ᵀ) := by
  simpa [IsGraphType] using hu

end IsGraphType

namespace HasGraphType

variable {τ : ∀ i, J i → G i} {a : GraphFamily J M N}

/-- **Graph types multiply** under composition, uniformly. -/
theorem comp {τ' : ∀ i, J i → G i} {b : GraphFamily J N P} (ha : HasGraphType τ a)
    (hb : HasGraphType τ' b) :
    HasGraphType (fun i j ↦ τ' i j * τ i j) (fun i j ↦ b i j * a i j) :=
  tendsto_zero_of_le (by simpa using Filter.Tendsto.add ha hb) fun i ↦ iSup_le fun j ↦ by
    rw [map_mul]
    exact (graphProp_mul_le _ _ _ _ _ _ _).trans (add_le_add
      (graphProp_le_graphPropSeq τ a i j) (graphProp_le_graphPropSeq τ' b i j))

/-- All composites `b j' ∘ a j`, of types `τ' j' * τ j`. -/
theorem prodComp {τ' : ∀ i, J' i → G i} {b : GraphFamily J' N P} (ha : HasGraphType τ a)
    (hb : HasGraphType τ' b) :
    HasGraphType (J := fun i ↦ J i × J' i) (fun i p ↦ τ' i p.2 * τ i p.1)
      (fun i p ↦ b i p.2 * a i p.1) :=
  tendsto_zero_of_le (by simpa using Filter.Tendsto.add ha hb) fun i ↦ iSup_le fun p ↦ by
    rw [map_mul]
    exact (graphProp_mul_le _ _ _ _ _ _ _).trans (add_le_add
      (graphProp_le_graphPropSeq τ a i p.1) (graphProp_le_graphPropSeq τ' b i p.2))

/-- **Duality inverts graph types**, uniformly. -/
theorem transpose (ha : HasGraphType τ a) :
    HasGraphType (M := N) (N := M) (fun i j ↦ (τ i j)⁻¹) (fun i j ↦ (a i j)ᵀ) := by
  have : graphPropSeq (M := N) (N := M) (fun i j ↦ (τ i j)⁻¹) (fun i j ↦ (a i j)ᵀ) =
      graphPropSeq τ a := funext fun i ↦ by simp [graphPropSeq]
  rwa [HasGraphType, this]

end HasGraphType

/-! #### Morphisms of `𝒜_G(X)` from shifted graph-type families -/

variable [∀ i, Fintype (G i)]

/-- The morphism of `𝒜_G(X)` (before eventual equality) given by a graph-type sequence. -/
def sheetHom (g : ∀ i, G i) (u : ScalarFamily M N) (hu : IsGraphType g u) : M ⟶ N :=
  ⟨sheetFamily g u, isControlled_sheetFamily_iff.mpr hu⟩

@[simp]
theorem sheetHom_val (g : ∀ i, G i) (u : ScalarFamily M N) (hu : IsGraphType g u) (i : ℕ) :
    (sheetHom g u hu).1 i = sheet (g i) (u i) :=
  rfl

/-- Shifted graph types compose: type `g` then type `h` gives type `h g`. -/
theorem sheetHom_comp {g h : ∀ i, G i} {u : ScalarFamily M N} {v : ScalarFamily N P}
    (hu : IsGraphType g u) (hv : IsGraphType h v) :
    sheetHom g u hu ≫ sheetHom h v hv = sheetHom _ _ (hu.comp hv) :=
  hom_ext fun _ ↦ sheet_mul _ _ _ _

@[simp]
theorem sheetHom_one (M : AsymptoticObject π X) : sheetHom 1 _ (isGraphType_one M) = 𝟙 M :=
  hom_ext fun _ ↦ sheet_one_one

theorem sheetHom_add {g : ∀ i, G i} {u u' : ScalarFamily M N} (hu : IsGraphType g u)
    (hu' : IsGraphType g u') : sheetHom g u hu + sheetHom g u' hu' = sheetHom g _ (hu.add hu') :=
  hom_ext fun _ ↦ (sheet_add _ _ _).symm

theorem sheetHom_smul {g : ∀ i, G i} {u : ScalarFamily M N} (hu : IsGraphType g u) (c : ℚ) :
    c • sheetHom g u hu = sheetHom g _ (hu.smul c) :=
  hom_ext fun _ ↦ (sheet_smul _ _ _).symm

theorem sheetHom_sub {g : ∀ i, G i} {u u' : ScalarFamily M N} (hu : IsGraphType g u)
    (hu' : IsGraphType g u') : sheetHom g u hu - sheetHom g u' hu' = sheetHom g _ (hu.sub hu') :=
  hom_ext fun _ ↦ (sheet_sub _ _ _).symm

/-- Transposition reverses the sheet translation: type `g` becomes type `g⁻¹`. -/
theorem transpose_sheetHom {g : ∀ i, G i} {u : ScalarFamily M N} (hu : IsGraphType g u) :
    AsymptoticObject.transpose (sheetHom g u hu) = sheetHom _ _ hu.transpose :=
  hom_ext fun _ ↦ sheet_transpose _ _

variable [∀ i, Fintype (J i)] [∀ i, Fintype (J' i)] {τ : ∀ i, J i → G i}

omit [∀ i, Fintype (G i)] in
theorem propSeq_graphSumFamily_le (a : GraphFamily J M N) (i : ℕ) :
    propSeq M N (graphSumFamily τ a) i ≤ graphPropSeq τ a i :=
  (prop_sum_le _ _).trans <| iSup₂_le fun j _ ↦ by
    rw [fullLabel_eq_sheetLabel, fullLabel_eq_sheetLabel, prop_sheet]
    exact graphProp_le_graphPropSeq τ a i j

omit [∀ i, Fintype (G i)] in
/-- **Sums of shifted graph-type families are morphisms of `𝒜_G(X)`**: their propagation is
the maximum of the uniform bounds, however many terms there are. -/
theorem HasGraphType.isControlled_sum {a : GraphFamily J M N} (ha : HasGraphType τ a) :
    IsControlled M N (graphSumFamily τ a) :=
  ⟨fun i ↦ Finset.sum_induction _ IsEquivariant (fun _ _ ↦ IsEquivariant.add)
      IsEquivariant.zero fun j _ ↦ isEquivariant_sheet (τ i j) (a i j),
    tendsto_zero_of_le ha (propSeq_graphSumFamily_le a)⟩

/-- The shifted sum `∑_j a i j ⊗ R_{(τ i j)⁻¹}` as a morphism. -/
def graphSum (τ : ∀ i, J i → G i) (a : GraphFamily J M N) (ha : HasGraphType τ a) : M ⟶ N :=
  ⟨graphSumFamily τ a, ha.isControlled_sum⟩

@[simp]
theorem graphSum_val (a : GraphFamily J M N) (ha : HasGraphType τ a) (i : ℕ) :
    (graphSum τ a ha).1 i = ∑ j, sheet (τ i j) (a i j) :=
  rfl

/-- Manuscript (5.3): the `(s', s)` sheet block of `∑_g A_g ⊗ R_{g⁻¹}` is `A_{s'⁻¹ s}`. -/
theorem graphSum_id_apply (a : GraphFamily G M N) (ha : HasGraphType (fun _ ↦ id) a) (i : ℕ)
    (p : Fin (N.rank i) × G i) (q : Fin (M.rank i) × G i) :
    (graphSum _ a ha).1 i p q = a i (p.2⁻¹ * q.2) p.1 q.1 := by
  rw [graphSum_val, Matrix.sum_apply, Finset.sum_eq_single (p.2⁻¹ * q.2)]
  · simp
  · intro g _ hg
    rw [sheet_apply, ite_eq_right]
    intro h
    exact hg (by simp [h])
  · simp

theorem graphSum_comp {τ' : ∀ i, J' i → G i} {a : GraphFamily J M N} {b : GraphFamily J' N P}
    (ha : HasGraphType τ a) (hb : HasGraphType τ' b) :
    graphSum τ a ha ≫ graphSum τ' b hb = graphSum _ _ (ha.prodComp hb) := by
  refine hom_ext fun i ↦ ?_
  simp only [comp_val, graphSum_val, Matrix.sum_mul, Matrix.mul_sum, sheet_mul,
    Fintype.sum_prod_type]

theorem graphSum_add {a a' : GraphFamily J M N} (ha : HasGraphType τ a)
    (ha' : HasGraphType τ a') : graphSum τ a ha + graphSum τ a' ha' = graphSum τ _ (ha.add ha') :=
  hom_ext fun i ↦ by simp [sheet_add, Finset.sum_add_distrib]

theorem graphSum_smul {a : GraphFamily J M N} (ha : HasGraphType τ a) (c : ℚ) :
    c • graphSum τ a ha = graphSum τ _ (ha.smul fun _ _ ↦ c) :=
  hom_ext fun i ↦ by simp [sheet_smul, Finset.smul_sum]

theorem graphSum_sub {a a' : GraphFamily J M N} (ha : HasGraphType τ a)
    (ha' : HasGraphType τ a') : graphSum τ a ha - graphSum τ a' ha' = graphSum τ _ (ha.sub ha') :=
  hom_ext fun i ↦ by simp [sheet_sub, Finset.sum_sub_distrib]

theorem transpose_graphSum {a : GraphFamily J M N} (ha : HasGraphType τ a) :
    AsymptoticObject.transpose (graphSum τ a ha) = graphSum _ _ ha.transpose :=
  hom_ext fun i ↦ by simp [Matrix.transpose_sum, sheet_transpose]

/-- The averaged projector `E_i = q_i⁻¹ ∑_{g ∈ G_i} A_{g,i} ⊗ R_{g⁻¹}` of (10.2). -/
def graphAverage (A : GraphFamily G M M) (hA : HasGraphType (fun _ ↦ id) A) : M ⟶ M :=
  graphSum _ _ (hA.smul fun i _ ↦ (Fintype.card (G i) : ℚ)⁻¹)

end AsymptoticObject

end Families

/-! ### The free-sheet functor `𝒜_1(X) → 𝒜_G(X)` (l.849) -/

section FreeSheet

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]

variable (H) in
/-- The trivial groups `G i = 1` of the scalar category `𝒜_1(X)`. -/
abbrev scalarHom : ∀ _ : ℕ, Unit →* H := fun _ ↦ 1

theorem infEDist_smul_of_invariant {Z : Set X} (hZ : ∀ h : H, h • Z = Z) (h : H) (x : X) :
    infEDist (h • x) Z = infEDist x Z := by
  conv_lhs => rw [← hZ h]
  exact infEDist_smul h x Z

namespace AsymptoticObject

omit [∀ i, Fintype (G i)] in
/-- For an invariant `Z`, support is measured on the orbit representatives. -/
theorem supportDist_eq_iSup_label {Z : Set X} (hZ : ∀ h : H, h • Z = Z)
    (M : AsymptoticObject π X) (i : ℕ) :
    M.supportDist Z i = ⨆ k, infEDist (M.label i k) Z := by
  refine le_antisymm (iSup_le fun b ↦ ?_) (iSup_le fun k ↦ ?_)
  · rw [fullLabel, infEDist_smul_of_invariant hZ]
    exact le_iSup (fun k ↦ infEDist (M.label i k) Z) b.1
  · simpa using infEDist_le_supportDist (S := Z) (M := M) i (k, 1)

variable (π) in
/-- Free sheets over a scalar object: the same orbit representatives and labels, (10.1). -/
@[implicit_reducible] def freeSheetObj (M : AsymptoticObject (scalarHom H) X) : AsymptoticObject π X :=
  ⟨M.rank, M.label⟩

variable {M N P : AsymptoticObject (scalarHom H) X}

omit [∀ i, Fintype (G i)] in
theorem isSupported_freeSheetObj_iff {Z : Set X} (hZ : ∀ h : H, h • Z = Z) :
    (freeSheetObj π M).IsSupported Z ↔ M.IsSupported Z := by
  rw [IsSupported, IsSupported, funext (supportDist_eq_iSup_label hZ (freeSheetObj π M)),
    funext (supportDist_eq_iSup_label hZ M)]
  rfl

variable (π) in
/-- The scalar matrices of a scalar family. -/
def scalarMatrix (f : Family M N) : ScalarFamily (freeSheetObj π M) (freeSheetObj π N) :=
  fun i ↦ Matrix.of fun k' k ↦ f i (k', ()) (k, ())

omit [IsIsometricSMul H X] [∀ i, Fintype (G i)] in
theorem prop_scalarMatrix (f : Family M N) (i : ℕ) :
    prop (scalarMatrix π f i) (M.label i) (N.label i) = propSeq M N f i := by
  refine le_antisymm (prop_le_iff.mpr fun k' k h ↦ ?_) (prop_le_iff.mpr fun b a h ↦ ?_)
  · simpa [fullLabel, propSeq] using
      edist_le_prop (source := M.fullLabel i) (target := N.fullLabel i) h
  · simpa [fullLabel] using edist_le_prop (source := M.label i) (target := N.label i)
      (u := scalarMatrix π f i) (b := b.1) (a := a.1) h

omit [IsIsometricSMul H X] [∀ i, Fintype (G i)] in
theorem isGraphType_scalarMatrix (f : M ⟶ N) : IsGraphType 1 (scalarMatrix π f.1) :=
  isGraphType_one_iff.mpr <| (tendsto_propSeq f).congr fun i ↦ (prop_scalarMatrix f.1 i).symm

omit [IsIsometricSMul H X] [∀ i, Fintype (G i)] in
theorem scalarMatrix_id (i : ℕ) : scalarMatrix π (𝟙 M : M ⟶ M).1 i = 1 := by
  ext k' k
  by_cases h : k' = k
  · simp [scalarMatrix, Matrix.one_apply, h]
  · simp [scalarMatrix, Matrix.one_apply, h]

omit [IsIsometricSMul H X] [∀ i, Fintype (G i)] in
theorem scalarMatrix_comp (f : M ⟶ N) (g : N ⟶ P) (i : ℕ) :
    scalarMatrix π (f ≫ g).1 i = scalarMatrix π g.1 i * scalarMatrix π f.1 i := by
  ext k'' k
  simp [scalarMatrix, Matrix.mul_apply, Fintype.sum_prod_type]
  rfl

variable (π) in
/-- **The free-sheet functor** `𝒜_1(X) → 𝒜_G(X)`: a local scalar matrix is copied on every
sheet (l.849); it is the type-`1` sheet shift. -/
@[implicit_reducible] def freeSheet : AsymptoticObject (scalarHom H) X ⥤ AsymptoticObject π X where
  obj := freeSheetObj π
  map f := sheetHom 1 _ (isGraphType_scalarMatrix f)
  map_id M := hom_ext fun i ↦ by
    simp only [sheetHom_val, id_val, Pi.one_apply, scalarMatrix_id, sheet_one_one]
  map_comp f g := hom_ext fun i ↦ by
    simp only [sheetHom_val, comp_val, Pi.one_apply, scalarMatrix_comp, sheet_mul, mul_one]

theorem freeSheet_map (f : M ⟶ N) :
    (freeSheet π).map f = sheetHom 1 _ (isGraphType_scalarMatrix f) :=
  rfl

/-- The free-sheet functor preserves duality. -/
theorem freeSheet_map_transpose (f : M ⟶ N) :
    (freeSheet π).map (AsymptoticObject.transpose f) =
      AsymptoticObject.transpose ((freeSheet π).map f) :=
  hom_ext fun i ↦ by
    change sheet 1 (scalarMatrix π (AsymptoticObject.transpose f).1 i) =
      (sheet 1 (scalarMatrix π f.1 i))ᵀ
    rw [sheet_transpose, inv_one]
    rfl

end AsymptoticObject

open AsymptoticObject

namespace AsymptoticCategory

variable (π) in
/-- The free-sheet functor on germs, `𝒜_1(X) → 𝒜_G(X)`. -/
def freeSheet : AsymptoticCategory (scalarHom H) X ⥤ AsymptoticCategory π X :=
  CategoryTheory.Quotient.lift _ (AsymptoticObject.freeSheet π ⋙ functor) fun _ _ f g h ↦
    (functor_map_eq_iff _ _).mpr <| h.mono fun i hi ↦ by
      simp only [AsymptoticObject.freeSheet_map, sheetHom_val]
      congr 1
      ext k' k
      simp [scalarMatrix, hi]

theorem freeSheet_map_functor_map {M N : AsymptoticObject (scalarHom H) X} (f : M ⟶ N) :
    (freeSheet π).map (functor.map f) = functor.map ((AsymptoticObject.freeSheet π).map f) :=
  rfl

instance freeSheet_additive : (freeSheet (X := X) π).Additive where
  map_add {A B φ ψ} := by
    obtain ⟨f, rfl⟩ := exists_rep φ
    obtain ⟨g, rfl⟩ := exists_rep ψ
    rw [← Functor.map_add, freeSheet_map_functor_map, freeSheet_map_functor_map,
      freeSheet_map_functor_map]
    erw [← Functor.map_add]
    congr 1
    refine hom_ext fun i ↦ ?_
    change sheet (1 : G i) (scalarMatrix π (f + g).1 i) =
      sheet (1 : G i) (scalarMatrix π f.1 i) + sheet (1 : G i) (scalarMatrix π g.1 i)
    rw [← sheet_add]
    congr 1

theorem freeSheet_map_transpose {A B : AsymptoticCategory (scalarHom H) X} (φ : A ⟶ B) :
    (freeSheet π).map (transpose φ) = transpose ((freeSheet π).map φ) := by
  obtain ⟨f, rfl⟩ := exists_rep φ
  rw [transpose_map, freeSheet_map_functor_map, freeSheet_map_functor_map,
    AsymptoticObject.freeSheet_map_transpose]
  erw [transpose_map]

variable {Z : Set X}

/-- The free-sheet functor preserves the exterior ideal `I_Z` of an invariant `Z`. -/
theorem InIdeal.freeSheet_map (hZ : ∀ h : H, h • Z = Z) {A B : AsymptoticCategory (scalarHom H) X}
    {φ : A ⟶ B} (h : InIdeal Z φ) : InIdeal Z ((freeSheet π).map φ) := by
  obtain ⟨W, hW, u, v, rfl⟩ := h
  exact ⟨(freeSheet π).obj W, (isSupported_freeSheetObj_iff hZ).mpr hW, (freeSheet π).map u,
    (freeSheet π).map v, by simp⟩

end AsymptoticCategory

variable (π) in
/-- The free-sheet functor `ℬ_{1,Z}(X) → ℬ_{G,Z}(X)` for an invariant exterior `Z` (l.849). -/
def ExteriorCategory.freeSheet {Z : Set X} (hZ : ∀ h : H, h • Z = Z) :
    ExteriorCategory (scalarHom H) Z ⥤ ExteriorCategory π Z :=
  CategoryTheory.Quotient.lift _ (AsymptoticCategory.freeSheet π ⋙ ExteriorCategory.functor)
    fun _ _ φ ψ h ↦ (ExteriorCategory.functor_map_eq_iff _ _).mpr <| by
      rw [← Functor.map_sub]
      exact h.freeSheet_map hZ

end FreeSheet

/-! ### Exterior witnesses after the sheet shift -/

section Exterior

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {Z : Set X} {M N : AsymptoticObject π X} {J : ℕ → Type*} [∀ i, Fintype (J i)]
  {τ : ∀ i, J i → G i}

open AsymptoticObject AsymptoticCategory

/-- **Exterior witnesses after the sheet shift.** If the nonzero entries of a family of uniform
graph type have endpoints approaching an invariant exterior `Z` uniformly, its shifted sum lies
in `I_Z`, i.e. vanishes in `ℬ_{G,Z}(X)`; the number of terms is irrelevant. -/
theorem inIdeal_graphSum (hZ : ∀ h : H, h • Z = Z) {a : GraphFamily J M N}
    (ha : HasGraphType τ a) {r : ℕ → ℝ≥0∞} (hr : Tendsto r atTop (𝓝 0))
    (hend : ∀ i j c b, a i j c b ≠ 0 →
      infEDist (N.label i c) Z ≤ r i ∧ infEDist (M.label i b) Z ≤ r i) :
    InIdeal Z (functor.map (graphSum τ a ha)) := by
  rw [inIdeal_map_iff]
  refine tendsto_zero_of_le hr fun i ↦ endpointDist_le_iff.mpr fun p q hpq ↦ ?_
  rw [graphSum_val, Matrix.sum_apply] at hpq
  obtain ⟨j, -, hj⟩ := Finset.exists_ne_zero_of_sum_ne_zero hpq
  simpa [fullLabel, infEDist_smul_of_invariant hZ] using
    hend i j p.1 q.1 (sheet_apply_ne_zero hj).2

/-- Equations between shifted graph-type families hold in `ℬ_{G,Z}(X)` as soon as the
residual has exterior witnesses. -/
theorem exterior_graphSum_eq (hZ : ∀ h : H, h • Z = Z) {a a' : GraphFamily J M N}
    (ha : HasGraphType τ a) (ha' : HasGraphType τ a') {r : ℕ → ℝ≥0∞}
    (hr : Tendsto r atTop (𝓝 0))
    (hend : ∀ i j c b, (a i j - a' i j) c b ≠ 0 →
      infEDist (N.label i c) Z ≤ r i ∧ infEDist (M.label i b) Z ≤ r i) :
    (ExteriorCategory.functor (Z := Z)).map (functor.map (graphSum τ a ha)) =
      ExteriorCategory.functor.map (functor.map (graphSum τ a' ha')) := by
  rw [ExteriorCategory.functor_map_eq_iff, ← Functor.map_sub, graphSum_sub]
  exact inIdeal_graphSum hZ _ hr hend

/-- The single-sequence case of `inIdeal_graphSum`. -/
theorem inIdeal_sheetHom (hZ : ∀ h : H, h • Z = Z) {g : ∀ i, G i} {u : ScalarFamily M N}
    (hu : IsGraphType g u) {r : ℕ → ℝ≥0∞} (hr : Tendsto r atTop (𝓝 0))
    (hend : ∀ i c b, u i c b ≠ 0 →
      infEDist (N.label i c) Z ≤ r i ∧ infEDist (M.label i b) Z ≤ r i) :
    InIdeal Z (functor.map (sheetHom g u hu)) := by
  rw [inIdeal_map_iff]
  refine tendsto_zero_of_le hr fun i ↦ endpointDist_le_iff.mpr fun p q hpq ↦ ?_
  simpa [fullLabel, infEDist_smul_of_invariant hZ] using
    hend i p.1 q.1 (sheet_apply_ne_zero hpq).2

end Exterior

/-! ### Lemma 9.1 on the sheets -/

section Band

variable {Y : Type*} [PseudoMetricSpace Y] {A B C : Type*} [Fintype B]

/-- The based projection onto the far basis elements; for `far` the subcomplex `F_i` this is
`P = 1 - σπ` of (9.1). -/
def farProj (far : B → Prop) : Matrix B B ℚ :=
  diagonal fun b ↦ if far b then 1 else 0

omit [Fintype B] in
/-- The reachable band (9.2): far basis elements with `d(f, y) ≤ t + κ + r`. -/
def reachBand (far : B → Prop) (middle : B → Y) (y : Y) (t κ r : ℝ) : Set B :=
  {b | far b ∧ dist (middle b) y ≤ t + κ + r}

omit [Fintype B] in
/-- The band bounds (9.2), for a far predicate with `far → d(f, y) > t`. -/
theorem reachBand_bounds {far : B → Prop} {middle : B → Y} {y : Y} {t κ r : ℝ}
    (hfar : ∀ b, far b → t < dist (middle b) y) {b : B} (hb : b ∈ reachBand far middle y t κ r) :
    t < dist (middle b) y ∧ dist (middle b) y ≤ t + κ + r :=
  ⟨hfar b hb.1, hb.2⟩

/-- **Lemma 9.1**, exact factorization: a word `v P u` from retained sources factors through
the far basis elements reached by the prefix `u`.  Any far predicate is allowed. -/
theorem farProj_factors_through_reachBand (u : Matrix B A ℚ) (v : Matrix C B ℚ)
    (far : B → Prop) (source : A → Y) (middle : B → Y) (y : Y) (t κ r : ℝ)
    (hu : HasPropagationLE u source middle r) (hsource : ∀ a, dist (source a) y ≤ t + κ) :
    v * (farProj far * u) =
      v.submatrix id ((↑) : reachBand far middle y t κ r → B) * u.submatrix (↑) id := by
  have hsupp : MatrixSupportedBy (farProj far * u)
      (fun b _ ↦ b ∈ reachBand far middle y t κ r) := by
    intro b a hba
    have hfar : far b := by
      by_contra hn
      exact hba (by simp [farProj, diagonal_mul, hn])
    have hu0 : u b a ≠ 0 := fun h0 ↦ hba (by simp [farProj, diagonal_mul, h0])
    refine ⟨hfar, ?_⟩
    calc dist (middle b) y ≤ dist (middle b) (source a) + dist (source a) y := dist_triangle _ _ _
      _ ≤ r + (t + κ) := add_le_add (hu b a hu0) (hsource a)
      _ = t + κ + r := by ring
  rw [matrix_mul_factors_through_supported_rows _ v _ hsupp]
  congr 1
  ext b a
  simp [farProj, diagonal_mul, b.2.1]

/-- **Lemma 9.1 for graph words**: after the sheet shift the factorization persists, the total
translation splitting into the prefix and suffix translations. -/
theorem sheet_farProj_factors_through_reachBand {Γ : Type*} [Group Γ] [Fintype Γ] (g h : Γ)
    (u : Matrix B A ℚ) (v : Matrix C B ℚ) (far : B → Prop) (source : A → Y) (middle : B → Y)
    (y : Y) (t κ r : ℝ) (hu : HasPropagationLE u source middle r)
    (hsource : ∀ a, dist (source a) y ≤ t + κ) :
    sheet (g * h) (v * (farProj far * u)) =
      sheet g (v.submatrix id ((↑) : reachBand far middle y t κ r → B)) *
        sheet h (u.submatrix (↑) id) := by
  rw [farProj_factors_through_reachBand u v far source middle y t κ r hu hsource, sheet_mul]

variable {H X : Type*} [Group H] [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]

/-- The estimates of Lemma 9.1 for one graph word `v P u`: if the band has labels `ℓ` in an
invariant exterior `Z`, `u` has graph type `h` into the band and `v` graph type `g` out of it,
then `v P u` has graph type `g h` and its entries have endpoints near `Z`. -/
theorem farProj_word_bounds {Z : Set X} (hZ : ∀ h : H, h • Z = Z) (g h : H)
    (u : Matrix B A ℚ) (v : Matrix C B ℚ) (far : B → Prop) (fsource : A → Y) (middle : B → Y)
    (y : Y) (t κ r : ℝ) (hu : HasPropagationLE u fsource middle r)
    (hsource : ∀ a, dist (fsource a) y ≤ t + κ) (ℓ : B → X) (source : A → X) (target : C → X)
    (e : ℝ≥0∞) (hband : ∀ b ∈ reachBand far middle y t κ r, ℓ b ∈ Z)
    (hug : ∀ b ∈ reachBand far middle y t κ r, ∀ a, u b a ≠ 0 → edist (ℓ b) (h • source a) ≤ e)
    (hvg : ∀ b ∈ reachBand far middle y t κ r, ∀ c, v c b ≠ 0 →
      edist (target c) (g • ℓ b) ≤ e) :
    graphProp (g * h) (v * (farProj far * u)) source target ≤ e + e ∧
      ∀ c a, (v * (farProj far * u)) c a ≠ 0 →
        infEDist (target c) Z ≤ e ∧ infEDist (source a) Z ≤ e := by
  rw [farProj_factors_through_reachBand u v far fsource middle y t κ r hu hsource]
  set R := reachBand far middle y t κ r
  have hu' : graphProp h (u.submatrix ((↑) : R → B) id) source (ℓ ∘ (↑)) ≤ e :=
    graphProp_le_iff.mpr fun b a hba ↦ hug b b.2 a hba
  have hv' : graphProp g (v.submatrix id ((↑) : R → B)) (ℓ ∘ (↑)) target ≤ e :=
    graphProp_le_iff.mpr fun c b hcb ↦ hvg b b.2 c hcb
  refine ⟨(graphProp_mul_le _ _ _ _ _ _ _).trans (add_le_add hu' hv'), fun c a hca ↦ ?_⟩
  obtain ⟨b, hvb, hub⟩ := matrix_mul_entry_nonzero_witness _ _ c a hca
  have hb : infEDist (ℓ b) Z = 0 := infEDist_zero_of_mem (hband b b.2)
  constructor
  · calc infEDist (target c) Z ≤ infEDist (g • ℓ b) Z + edist (target c) (g • ℓ b) :=
          infEDist_le_infEDist_add_edist
      _ ≤ e := by rw [infEDist_smul_of_invariant hZ, hb, zero_add]; exact hvg b b.2 c hvb
  · calc infEDist (source a) Z = infEDist (h • source a) Z :=
          (infEDist_smul_of_invariant hZ h _).symm
      _ ≤ infEDist (ℓ b) Z + edist (h • source a) (ℓ b) := infEDist_le_infEDist_add_edist
      _ ≤ e := by rw [hb, zero_add, edist_comm]; exact hug b b.2 a hub

end Band

section BandCategory

variable {H : Type*} [Group H] {G : ℕ → Type} [∀ i, Group (G i)] [∀ i, Fintype (G i)]
  {π : ∀ i, G i →* H} {X : Type u} [MulAction H X] [PseudoEMetricSpace X] [IsIsometricSMul H X]
  {Z : Set X} {M N : AsymptoticObject π X} {J : ℕ → Type*} [∀ i, Fintype (J i)]
  {Y : Type*} [PseudoMetricSpace Y]

open AsymptoticObject AsymptoticCategory

/-- **Lemma 9.1 lifted to the sheets.**  Let `u i j` map retained modules (with `f`-labels
within `t + κ i` of `y`) into a middle basis `B i`, with `f`-propagation `r i`, and graph type
`τ i j` into the reachable band; let `v i j` have graph type `τ' i j` out of the band.  If the
band labels `ℓ` lie in the invariant exterior `Z`, then the words `v P u` have uniform graph
type `τ' τ`, and after the sheet shift their sum is a morphism of `𝒜_G(X)` lying in `I_Z`. -/
theorem exists_graphSum_farProj_inIdeal (hZ : ∀ h : H, h • Z = Z) {B : ℕ → Type*}
    [∀ i, Fintype (B i)] (far : ∀ i, B i → Prop) (mid : ∀ i, B i → Y) (ℓ : ∀ i, B i → X)
    (fsrc : ∀ i, Fin (M.rank i) → Y) (y : Y) (t : ℝ) (κ r : ℕ → ℝ) {e : ℕ → ℝ≥0∞}
    (he : Tendsto e atTop (𝓝 0)) {τ τ' : ∀ i, J i → G i}
    (u : ∀ i, J i → Matrix (B i) (Fin (M.rank i)) ℚ) (v : ∀ i, J i → Matrix (Fin (N.rank i)) (B i) ℚ)
    (hsrc : ∀ i k, dist (fsrc i k) y ≤ t + κ i)
    (hu : ∀ i j, HasPropagationLE (u i j) (fsrc i) (mid i) (r i))
    (hband : ∀ i, ∀ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), ℓ i b ∈ Z)
    (hug : ∀ i j, ∀ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), ∀ k, u i j b k ≠ 0 →
      edist (ℓ i b) (π i (τ i j) • M.label i k) ≤ e i)
    (hvg : ∀ i j, ∀ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), ∀ c, v i j c b ≠ 0 →
      edist (N.label i c) (π i (τ' i j) • ℓ i b) ≤ e i) :
    ∃ hw : HasGraphType (fun i j ↦ τ' i j * τ i j) (fun i j ↦ v i j * (farProj (far i) * u i j)),
      InIdeal Z (functor.map (graphSum _ _ hw)) := by
  have key := fun i j ↦ farProj_word_bounds hZ (π i (τ' i j)) (π i (τ i j)) (u i j) (v i j)
    (far i) (fsrc i) (mid i) y t (κ i) (r i) (hu i j) (hsrc i) (ℓ i) (M.label i) (N.label i)
    (e i) (hband i) (hug i j) (hvg i j)
  refine ⟨tendsto_zero_of_le (by simpa using he.add he) fun i ↦ iSup_le fun j ↦ ?_,
    inIdeal_graphSum hZ _ he fun i j c k h ↦ (key i j).2 c k h⟩
  rw [map_mul]
  exact (key i j).1

namespace AsymptoticObject

variable (π) in
/-- The based module whose orbit representatives are a finite type `Q i`, labelled by `ℓ i`. -/
def ofLabels (Q : ℕ → Type*) [∀ i, Fintype (Q i)] (ℓ : ∀ i, Q i → X) : AsymptoticObject π X :=
  ⟨fun i ↦ Fintype.card (Q i), fun i k ↦ ℓ i ((Fintype.equivFin (Q i)).symm k)⟩

/-- The inclusion of the summand `j` of `⨁_{j ∈ J i} R i`, on orbit representatives. -/
def blockIncl {R : ℕ → Type*} [∀ i, Fintype (R i)] (i : ℕ) (j : J i) :
    Matrix (Fin (Fintype.card (J i × R i))) (R i) ℚ :=
  Matrix.of fun k b ↦ if (Fintype.equivFin (J i × R i)).symm k = (j, b) then 1 else 0

theorem blockIncl_ne_zero {R : ℕ → Type*} [∀ i, Fintype (R i)] {i : ℕ}
    {j : J i} {k : Fin (Fintype.card (J i × R i))} {b : R i} (h : blockIncl i j k b ≠ 0) :
    (Fintype.equivFin (J i × R i)).symm k = (j, b) := by
  by_contra hne
  exact h (by simp [blockIncl, hne])

theorem blockIncl_transpose_mul {R : ℕ → Type*} [∀ i, Fintype (R i)] [∀ i, DecidableEq (R i)]
    (i : ℕ) (j j' : J i) :
    (blockIncl (R := R) i j')ᵀ * blockIncl (R := R) i j = if j' = j then 1 else 0 := by
  ext b' b
  simp only [Matrix.mul_apply, transpose_apply, blockIncl, of_apply, mul_ite, mul_one, mul_zero]
  rw [Finset.sum_eq_single ((Fintype.equivFin (J i × R i)) (j, b))]
  · by_cases hj : j' = j
    · subst hj
      by_cases hb : b' = b
      · subst hb; simp
      · have : b ≠ b' := Ne.symm hb
        simp [hb, this]
    · have : j ≠ j' := Ne.symm hj
      simp [hj, this]
  · intro x _ hx
    rw [ite_eq_right]
    rintro h
    exact hx (by rw [← h, Equiv.apply_symm_apply])
  · simp

end AsymptoticObject

/-- **Lemma 9.1 lifted to the sheets, with explicit witnesses.**  Under the hypotheses of
`exists_graphSum_farProj_inIdeal`, the shifted sum of the words `v P u` factors exactly through
the direct sum `W` of the reached bands (a based module labelled in the band (9.2), supported in
`Z`), by a prefix and a suffix morphism of `𝒜_G(X)` whose propagation is at most `e i`. -/
theorem exists_band_factorization (hZ : ∀ h : H, h • Z = Z) {B : ℕ → Type*}
    [∀ i, Fintype (B i)] (far : ∀ i, B i → Prop) (mid : ∀ i, B i → Y) (ℓ : ∀ i, B i → X)
    (fsrc : ∀ i, Fin (M.rank i) → Y) (y : Y) (t : ℝ) (κ r : ℕ → ℝ) {e : ℕ → ℝ≥0∞}
    (he : Tendsto e atTop (𝓝 0)) {τ τ' : ∀ i, J i → G i}
    (u : ∀ i, J i → Matrix (B i) (Fin (M.rank i)) ℚ) (v : ∀ i, J i → Matrix (Fin (N.rank i)) (B i) ℚ)
    (hsrc : ∀ i k, dist (fsrc i k) y ≤ t + κ i)
    (hu : ∀ i j, HasPropagationLE (u i j) (fsrc i) (mid i) (r i))
    (hband : ∀ i, ∀ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), ℓ i b ∈ Z)
    (hug : ∀ i j, ∀ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), ∀ k, u i j b k ≠ 0 →
      edist (ℓ i b) (π i (τ i j) • M.label i k) ≤ e i)
    (hvg : ∀ i j, ∀ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), ∀ c, v i j c b ≠ 0 →
      edist (N.label i c) (π i (τ' i j) • ℓ i b) ≤ e i) :
    ∃ (W : AsymptoticObject π X) (p : M ⟶ W) (q : W ⟶ N)
      (hw : HasGraphType (fun i j ↦ τ' i j * τ i j) (fun i j ↦ v i j * (farProj (far i) * u i j))),
      p ≫ q = graphSum _ _ hw ∧ W.IsSupported Z ∧
      (∀ i k, ∃ b ∈ reachBand (far i) (mid i) y t (κ i) (r i), W.label i k = ℓ i b) ∧
      (∀ i, propSeq M W p.1 i ≤ e i) ∧ ∀ i, propSeq W N q.1 i ≤ e i := by
  let R : ℕ → Type _ := fun i ↦ ↥(reachBand (far i) (mid i) y t (κ i) (r i))
  let : ∀ i, Fintype (R i) := fun i ↦ Fintype.ofFinite _
  let ι : ∀ i, R i → B i := fun _ b ↦ b.1
  let W : AsymptoticObject π X := ofLabels π (fun i ↦ J i × R i) fun i q ↦ ℓ i (ι i q.2)
  have hWlabel : ∀ i k, W.label i k = ℓ i (ι i ((Fintype.equivFin (J i × R i)).symm k).2) :=
    fun _ _ ↦ rfl
  let a : GraphFamily J M W := fun i j ↦ blockIncl (R := R) i j * (u i j).submatrix (ι i) id
  let b : GraphFamily J W N := fun i j ↦ (v i j).submatrix id (ι i) * (blockIncl (R := R) i j)ᵀ
  have ha : ∀ i, graphPropSeq τ a i ≤ e i := fun i ↦ iSup_le fun j ↦
    graphProp_le_iff.mpr fun k m hkm ↦ by
      obtain ⟨c, hc, hcm⟩ := matrix_mul_entry_nonzero_witness _ _ k m hkm
      rw [hWlabel, blockIncl_ne_zero hc]
      exact hug i j c c.2 m hcm
  have hb : ∀ i, graphPropSeq τ' b i ≤ e i := fun i ↦ iSup_le fun j ↦
    graphProp_le_iff.mpr fun n k hnk ↦ by
      obtain ⟨c, hnc, hck⟩ := matrix_mul_entry_nonzero_witness _ _ n k hnk
      rw [hWlabel, blockIncl_ne_zero hck]
      exact hvg i j c c.2 n hnc
  have ha' : HasGraphType τ a := tendsto_zero_of_le he ha
  have hb' : HasGraphType τ' b := tendsto_zero_of_le he hb
  obtain ⟨hw, -⟩ := exists_graphSum_farProj_inIdeal hZ far mid ℓ fsrc y t κ r he u v hsrc hu
    hband hug hvg
  refine ⟨W, graphSum τ a ha', graphSum τ' b hb', hw, ?_, ?_, fun i k ↦ ⟨_, Subtype.prop _, rfl⟩,
    fun i ↦ (propSeq_graphSumFamily_le a i).trans (ha i),
    fun i ↦ (propSeq_graphSumFamily_le b i).trans (hb i)⟩
  · rw [graphSum_comp]
    refine hom_ext fun i ↦ ?_
    simp only [graphSum_val, Fintype.sum_prod_type]
    refine Finset.sum_congr rfl fun j _ ↦ ?_
    rw [Finset.sum_eq_single j]
    · simp only [b, a]
      erw [Matrix.mul_assoc, ← Matrix.mul_assoc (blockIncl i j)ᵀ]
      rw [blockIncl_transpose_mul, ite_eq_left rfl,
        Matrix.one_mul, farProj_factors_through_reachBand (u i j) (v i j) (far i) (fsrc i)
          (mid i) y t (κ i) (r i) (hu i j) (hsrc i)]
      congr 1
      convert rfl
    · intro j' _ hj'
      simp only [b, a]
      erw [Matrix.mul_assoc, ← Matrix.mul_assoc (blockIncl i j')ᵀ]
      rw [blockIncl_transpose_mul, ite_eq_right hj',
        Matrix.zero_mul, Matrix.mul_zero, sheet_zero]
    · simp
  · refine tendsto_zero_of_forall_eq_zero fun i ↦ ?_
    rw [supportDist_eq_iSup_label hZ]
    exact le_antisymm (iSup_le fun k ↦ (infEDist_zero_of_mem (hband i _ (Subtype.prop _))).le)
      bot_le

end BandCategory

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.MVNilpotence
section _Consolidated_002

@[expose] public section

/-!
# Mayer–Vietoris nilpotence (manuscript §4 and Lemma 6.2)

The algebraic core of Lemma 6.2, over abstract groups, to be instantiated with lower L-groups.

* `IsLES i j δ`: a `ℤ`-graded long exact sequence `A n → B n → C n → A (n - 1)`, the connecting
  map written `C (n + 1) → A n` as in the localization interface (L-theory design, W8).
* Barratt–Whitehead (`IsLES.mayerVietoris`): a ladder of two long exact sequences whose third
  vertical maps are isomorphisms gives the Mayer–Vietoris sequence
  `A n → B n × A' n → B' n → A (n - 1)` with boundary `mvBdry = δ ∘ h⁻¹ ∘ j'`.  For the
  localization sequences of `𝒜_Y ⊂ 𝒜_A` and `𝒜_B ⊂ 𝒜(X)` and the excision equivalence
  `h : L(𝒜_A/𝒜_Y) ≃ L(𝒜(X)/𝒜_B)` (2.4) this is Mayer–Vietoris with the boundary (4.1); with
  `𝒜_A/𝒜_Z ⊃ 𝒜_Y`, `𝒜/𝒜_Z ⊃ 𝒜_B` and (4.3) it is (4.2).  Every map is natural for compatible
  endomorphisms (`mvIn_comm`, `mvOut_comm`, `mvBdry_comm`).  The five lemma needed alongside is
  mathlib's `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`.
* `pow_succ_eq_zero_of_exact`: the inductive step of Lemma 6.2 for one Mayer–Vietoris square.
* `MVSystem`, `MVSystem.NatEnd`: Mayer–Vietoris sequences for all pairs of a lattice of supports,
  and endomorphisms commuting with all Mayer–Vietoris maps.
* `MVSystem.NatEnd.pow_card_eq_zero`: Lemma 6.2 with the paper's exponent: if `ν` vanishes on
  every support below one of `s` pieces, then `ν ^ s = 0` on their union.  Degree `n + 1` only
  needs local vanishing in degrees `n + 1` and `n`; the boundary's degree shift does not raise
  the exponent.  `pow_eq_zero_of_isLUB` and `natSub_pow_eq_zero` (for `ν = p - τ ⊗ (-)`, (6.1))
  are the statements used in Theorem 6.3.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.MVNilpotence

universe u v

section LES

variable {A B C : ℤ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, AddCommGroup (B n)]
  [∀ n, AddCommGroup (C n)]

/-- A long exact sequence `⋯ → A n → B n → C n → A (n - 1) → ⋯` of abelian groups, exact at every
spot; the connecting map is `δ n : C (n + 1) → A n`. -/
structure IsLES (i : ∀ n, A n →+ B n) (j : ∀ n, B n →+ C n) (δ : ∀ n, C (n + 1) →+ A n) :
    Prop where
  exact_ij : ∀ n, Function.Exact (i n) (j n)
  exact_jδ : ∀ n, Function.Exact (j (n + 1)) (δ n)
  exact_δi : ∀ n, Function.Exact (δ n) (i n)

end LES

section BarrattWhitehead

variable {A B C A' B' C' : ℤ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, AddCommGroup (B n)]
  [∀ n, AddCommGroup (C n)] [∀ n, AddCommGroup (A' n)] [∀ n, AddCommGroup (B' n)]
  [∀ n, AddCommGroup (C' n)]
  (i : ∀ n, A n →+ B n) (j : ∀ n, B n →+ C n) (δ : ∀ n, C (n + 1) →+ A n)
  (i' : ∀ n, A' n →+ B' n) (j' : ∀ n, B' n →+ C' n) (δ' : ∀ n, C' (n + 1) →+ A' n)
  (f : ∀ n, A n →+ A' n) (g : ∀ n, B n →+ B' n) (h : ∀ n, C n ≃+ C' n)

/-- The first Mayer–Vietoris map `a ↦ (i a, f a)`. -/
def mvIn (n : ℤ) : A n →+ B n × A' n := (i n).prod (f n)

/-- The second Mayer–Vietoris map `(b, a') ↦ g b - i' a'`. -/
def mvOut (n : ℤ) : B n × A' n →+ B' n := (g n).coprod (-i' n)

/-- The Mayer–Vietoris boundary `δ ∘ h⁻¹ ∘ j'` (manuscript (4.1), (4.2)). -/
def mvBdry (n : ℤ) : B' (n + 1) →+ A n :=
  (δ n).comp ((h (n + 1)).symm.toAddMonoidHom.comp (j' (n + 1)))

@[simp] theorem mvIn_apply (n : ℤ) (a : A n) : mvIn i f n a = (i n a, f n a) := rfl

@[simp] theorem mvOut_apply (n : ℤ) (x : B n × A' n) : mvOut i' g n x = g n x.1 - i' n x.2 := by
  simp [mvOut, sub_eq_add_neg]

@[simp] theorem mvBdry_apply (n : ℤ) (x : B' (n + 1)) :
    mvBdry δ j' h n x = δ n ((h (n + 1)).symm (j' (n + 1) x)) := rfl

variable {i j δ i' j' δ' f g h}

theorem exact_mvIn_mvOut (n : ℤ) (hij : Function.Exact (i n) (j n))
    (hδi : Function.Exact (δ n) (i n)) (hδi' : Function.Exact (δ' n) (i' n))
    (hij' : Function.Exact (i' n) (j' n)) (sq₁ : (g n).comp (i n) = (i' n).comp (f n))
    (sq₂ : (j' n).comp (g n) = (h n).toAddMonoidHom.comp (j n))
    (sq₃ : (f n).comp (δ n) = (δ' n).comp (h (n + 1)).toAddMonoidHom) :
    Function.Exact (mvIn i f n) (mvOut i' g n) := by
  have e₁ := DFunLike.congr_fun sq₁
  have e₂ := DFunLike.congr_fun sq₂
  have e₃ := DFunLike.congr_fun sq₃
  simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at e₁ e₂ e₃
  rintro ⟨b, a'⟩
  simp only [mvOut_apply, sub_eq_zero, Set.mem_range, mvIn_apply, Prod.mk.injEq]
  constructor
  · intro hb
    obtain ⟨a₀, rfl⟩ := (hij b).1 <| (h n).injective <| by
      rw [← e₂, hb, hij'.apply_apply_eq_zero, map_zero]
    obtain ⟨c', hc'⟩ := (hδi' (a' - f n a₀)).1 <| by rw [map_sub, ← hb, e₁, sub_self]
    obtain ⟨c, rfl⟩ := (h (n + 1)).surjective c'
    refine ⟨a₀ + δ n c, ?_, ?_⟩
    · rw [map_add, hδi.apply_apply_eq_zero, add_zero]
    · rw [map_add, e₃, hc', add_sub_cancel]
  · rintro ⟨a, rfl, rfl⟩
    exact e₁ a

theorem exact_mvOut_mvBdry (n : ℤ) (hjδ : Function.Exact (j (n + 1)) (δ n))
    (hij' : Function.Exact (i' (n + 1)) (j' (n + 1)))
    (sq₂ : (j' (n + 1)).comp (g (n + 1)) = (h (n + 1)).toAddMonoidHom.comp (j (n + 1))) :
    Function.Exact (mvOut i' g (n + 1)) (mvBdry δ j' h n) := by
  have e₂ := DFunLike.congr_fun sq₂
  simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at e₂
  intro x
  simp only [mvBdry_apply, Set.mem_range, Prod.exists, mvOut_apply]
  constructor
  · intro hx
    obtain ⟨b, hb⟩ := (hjδ _).1 hx
    obtain ⟨a', ha'⟩ := (hij' (x - g (n + 1) b)).1 <| by
      rw [map_sub, e₂, hb, AddEquiv.apply_symm_apply, sub_self]
    exact ⟨b, -a', by rw [map_neg, sub_neg_eq_add, ha', add_sub_cancel]⟩
  · rintro ⟨b, a', rfl⟩
    rw [map_sub, hij'.apply_apply_eq_zero, sub_zero, e₂, AddEquiv.symm_apply_apply,
      hjδ.apply_apply_eq_zero]

theorem exact_mvBdry_mvIn (n : ℤ) (hδi : Function.Exact (δ n) (i n))
    (hjδ' : Function.Exact (j' (n + 1)) (δ' n))
    (sq₃ : (f n).comp (δ n) = (δ' n).comp (h (n + 1)).toAddMonoidHom) :
    Function.Exact (mvBdry δ j' h n) (mvIn i f n) := by
  have e₃ := DFunLike.congr_fun sq₃
  simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at e₃
  intro a
  simp only [mvIn_apply, Prod.mk_eq_zero, Set.mem_range, mvBdry_apply]
  constructor
  · rintro ⟨hi, hf⟩
    obtain ⟨c, rfl⟩ := (hδi a).1 hi
    obtain ⟨x, hx⟩ := (hjδ' (h (n + 1) c)).1 (by rw [← e₃, hf])
    exact ⟨x, by rw [hx, AddEquiv.symm_apply_apply]⟩
  · rintro ⟨x, rfl⟩
    refine ⟨hδi.apply_apply_eq_zero _, ?_⟩
    rw [e₃, AddEquiv.apply_symm_apply, hjδ'.apply_apply_eq_zero]

/-- **Barratt–Whitehead.** A map of long exact sequences whose third components `h` are
isomorphisms yields the Mayer–Vietoris long exact sequence
`A n → B n × A' n → B' n → A (n - 1)`. -/
theorem IsLES.mayerVietoris (top : IsLES i j δ) (bot : IsLES i' j' δ')
    (sq₁ : ∀ n, (g n).comp (i n) = (i' n).comp (f n))
    (sq₂ : ∀ n, (j' n).comp (g n) = (h n).toAddMonoidHom.comp (j n))
    (sq₃ : ∀ n, (f n).comp (δ n) = (δ' n).comp (h (n + 1)).toAddMonoidHom) :
    IsLES (mvIn i f) (mvOut i' g) (mvBdry δ j' h) where
  exact_ij n := exact_mvIn_mvOut n (top.exact_ij n) (top.exact_δi n) (bot.exact_δi n)
    (bot.exact_ij n) (sq₁ n) (sq₂ n) (sq₃ n)
  exact_jδ n := exact_mvOut_mvBdry n (top.exact_jδ n) (bot.exact_ij (n + 1)) (sq₂ (n + 1))
  exact_δi n := exact_mvBdry_mvIn n (top.exact_δi n) (bot.exact_jδ n) (sq₃ n)

theorem mvIn_comm {n : ℤ} {νA : A n → A n} {νB : B n → B n} {νA' : A' n → A' n}
    (hi : ∀ a, i n (νA a) = νB (i n a)) (hf : ∀ a, f n (νA a) = νA' (f n a)) (a : A n) :
    mvIn i f n (νA a) = Prod.map νB νA' (mvIn i f n a) := by
  simp [hi, hf]

theorem mvOut_comm {n : ℤ} {νB : AddMonoid.End (B n)} {νA' : AddMonoid.End (A' n)}
    {νB' : AddMonoid.End (B' n)} (hg : ∀ b, g n (νB b) = νB' (g n b))
    (hi' : ∀ a, i' n (νA' a) = νB' (i' n a)) (x : B n × A' n) :
    mvOut i' g n (Prod.map νB νA' x) = νB' (mvOut i' g n x) := by
  simp [hg, hi']

theorem mvBdry_comm {n : ℤ} {νA : A n → A n} {νC : C (n + 1) → C (n + 1)}
    {νC' : C' (n + 1) → C' (n + 1)} {νB' : B' (n + 1) → B' (n + 1)}
    (hδ : ∀ c, δ n (νC c) = νA (δ n c)) (hh : ∀ c, h (n + 1) (νC c) = νC' (h (n + 1) c))
    (hj' : ∀ b, j' (n + 1) (νB' b) = νC' (j' (n + 1) b)) (x : B' (n + 1)) :
    mvBdry δ j' h n (νB' x) = νA (mvBdry δ j' h n x) := by
  have hs : ∀ c', (h (n + 1)).symm (νC' c') = νC ((h (n + 1)).symm c') := fun c' => by
    rw [AddEquiv.symm_apply_eq, hh, AddEquiv.apply_symm_apply]
  simp [hj', hs, hδ]

end BarrattWhitehead

section Step

variable {LA LB LX LY : Type*} [AddCommGroup LA] [AddCommGroup LB] [AddCommGroup LX]
  [AddCommGroup LY]

/-- The inductive step of Lemma 6.2 for one Mayer–Vietoris square: if `ψ : L(A) × L(B) → L(X)`
and `∂ : L(X) → L(Y)` are exact and commute with `ν`, `ν = 0` on `L(Y)` and `ν ^ k = 0` on
`L(A)` and on `L(B)`, then `ν ^ (k + 1) = 0` on `L(X)`.  Only exactness at `L(X)` is used. -/
theorem pow_succ_eq_zero_of_exact {ψ : LA × LB →+ LX} {bd : LX →+ LY}
    (hex : Function.Exact ψ bd) {νA : AddMonoid.End LA} {νB : AddMonoid.End LB}
    {νX : AddMonoid.End LX} {νY : AddMonoid.End LY}
    (hψ : ∀ a b, ψ (νA a, νB b) = νX (ψ (a, b))) (hbd : ∀ x, bd (νX x) = νY (bd x))
    (hY : νY = 0) {k : ℕ} (hA : νA ^ k = 0) (hB : νB ^ k = 0) : νX ^ (k + 1) = 0 := by
  have hψk : ∀ m a b, ψ ((νA ^ m) a, (νB ^ m) b) = (νX ^ m) (ψ (a, b)) := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      intro a b
      simp only [AddMonoid.End.coe_pow, Function.iterate_succ_apply'] at ih ⊢
      rw [hψ, ih]
  refine AddMonoidHom.ext fun x => ?_
  obtain ⟨⟨a, b⟩, hab⟩ := (hex (νX x)).1 (by rw [hbd, hY]; rfl)
  have hk := hψk k a b
  rw [hA, hB, hab] at hk
  calc (νX ^ (k + 1)) x = (νX ^ k) (νX x) := by rw [pow_succ]; rfl
    _ = 0 := by rw [← hk]; exact ψ.map_zero

end Step

/-- Mayer–Vietoris sequences over a lattice `α` of supports: groups `L S n`, maps `incl` induced
by inclusions of supports, and for every pair `A, B` the long exact sequence
`L (A ⊓ B) n → L A n × L B n → L (A ⊔ B) n → L (A ⊓ B) (n - 1)` with the conventions of
`IsLES.mayerVietoris`.

This is exactly what lower L-theory provides for `α` the closed invariant subsets of a compact
free `C_p`-space `T` and `L S n = L_n(𝒜_S(T))`: the localization sequences [CP95, 4.2] of the
Karoubi filtrations `𝒜_{A ∩ B} ⊂ 𝒜_A` and `𝒜_B ⊂ 𝒜_{A ∪ B}` (Lemma 2.1), the excision
equivalence (2.4) (Lemma 2.2, inside `A ∪ B` via Lemma 2.4), and Barratt–Whitehead.  No
functoriality of `incl`, vanishing of `L ⊥`, or compatibility between different pairs is
assumed. -/
structure MVSystem (α : Type u) [Lattice α] where
  /-- The groups `L_n(𝒜_S)`. -/
  L : α → ℤ → Type v
  [grp : ∀ S n, AddCommGroup (L S n)]
  /-- The map induced by the inclusion of support categories. -/
  incl : ∀ {S T : α}, S ≤ T → ∀ n, L S n →+ L T n
  /-- The Mayer–Vietoris boundary (4.1). -/
  bdry : ∀ A B n, L (A ⊔ B) (n + 1) →+ L (A ⊓ B) n
  isLES : ∀ A B, IsLES (mvIn (fun n => incl (inf_le_left : A ⊓ B ≤ A) n)
    (fun n => incl (inf_le_right : A ⊓ B ≤ B) n))
    (mvOut (fun n => incl (le_sup_right : B ≤ A ⊔ B) n) (fun n => incl (le_sup_left : A ≤ A ⊔ B) n))
    (bdry A B)

namespace MVSystem

attribute [instance] MVSystem.grp

variable {α : Type u} [Lattice α] {M : MVSystem.{u, v} α}

/-- Endomorphisms of all `L S n` commuting with the inclusions and the Mayer–Vietoris boundaries,
e.g. those induced by a duality-preserving functor such as `τ ⊗ (-)` which preserves every
support subcategory (manuscript l.239, R4.4). -/
structure NatEnd (M : MVSystem.{u, v} α) where
  app : ∀ S n, AddMonoid.End (M.L S n)
  incl_comm : ∀ {S T : α} (h : S ≤ T) n x, M.incl h n (app S n x) = app T n (M.incl h n x)
  bdry_comm : ∀ A B n x, M.bdry A B n (app (A ⊔ B) (n + 1) x) = app (A ⊓ B) n (M.bdry A B n x)

namespace NatEnd

/-- `ν = p - τ` (manuscript (6.1)). -/
def natSub (p : ℕ) (τ : M.NatEnd) : M.NatEnd where
  app S n := (p : AddMonoid.End (M.L S n)) - τ.app S n
  incl_comm h n x := by
    change M.incl h n (p • x - τ.app _ n x) = p • M.incl h n x - τ.app _ n (M.incl h n x)
    rw [map_sub, map_nsmul, τ.incl_comm]
  bdry_comm A B n x := by
    change M.bdry A B n (p • x - τ.app _ _ x) = p • M.bdry A B n x - τ.app _ n (M.bdry A B n x)
    rw [map_sub, map_nsmul, τ.bdry_comm]

@[simp] theorem natSub_app (p : ℕ) (τ : M.NatEnd) (S : α) (n : ℤ) :
    (natSub p τ).app S n = (p : AddMonoid.End (M.L S n)) - τ.app S n := rfl

variable (ν : M.NatEnd)

/-- One Mayer–Vietoris step: from `ν ^ k = 0` on `L A (n + 1)` and `L B (n + 1)` and `ν = 0` on
`L (A ⊓ B) n`, deduce `ν ^ (k + 1) = 0` on `L (A ⊔ B) (n + 1)`. -/
theorem pow_succ_eq_zero (A B : α) (n : ℤ) {k : ℕ} (hA : ν.app A (n + 1) ^ k = 0)
    (hB : ν.app B (n + 1) ^ k = 0) (hY : ν.app (A ⊓ B) n = 0) :
    ν.app (A ⊔ B) (n + 1) ^ (k + 1) = 0 :=
  pow_succ_eq_zero_of_exact ((M.isLES A B).exact_jδ n)
    (fun a b => by simp [ν.incl_comm]) (ν.bdry_comm A B n) hY hA hB

/-- **Lemma 6.2** (`ν ^ s = 0` on a union of `s` pieces), degreewise: if `ν = 0` on each piece
`T a` in degree `n + 1` and on every support below a piece in degree `n`, then
`ν ^ |I| = 0` on `L (⋃_{a ∈ I} T a) (n + 1)`.  As in the paper, the induction splits the union
as `A ∪ B` with `A` the union of the earlier pieces and `B` the new one. -/
theorem pow_card_eq_zero {ι : Type*} (T : ι → α) {I : Finset ι} (hI : I.Nonempty) (n : ℤ)
    (htop : ∀ a ∈ I, ν.app (T a) (n + 1) = 0) (hsub : ∀ a ∈ I, ∀ S ≤ T a, ν.app S n = 0) :
    ν.app (I.sup' hI T) (n + 1) ^ I.card = 0 := by
  induction hI using Finset.Nonempty.cons_induction with
  | singleton a =>
    rw [Finset.sup'_singleton, Finset.card_singleton, pow_one]
    exact htop a (Finset.mem_singleton_self a)
  | cons a I ha hI ih =>
    rw [Finset.sup'_cons hI, sup_comm, Finset.card_cons]
    refine ν.pow_succ_eq_zero _ _ n
      (ih (fun b hb => htop b (Finset.mem_cons_of_mem hb))
        (fun b hb => hsub b (Finset.mem_cons_of_mem hb)))
      ?_ (hsub a (Finset.mem_cons_self a I) _ inf_le_right)
    rw [htop a (Finset.mem_cons_self a I), zero_pow (Finset.card_ne_zero.2 hI)]

/-- Lemma 6.2 in all degrees, for local vanishing in all degrees (Lemma 6.1). -/
theorem pow_card_eq_zero' {ι : Type*} (T : ι → α) {I : Finset ι} (hI : I.Nonempty)
    (hloc : ∀ a ∈ I, ∀ S ≤ T a, ∀ n, ν.app S n = 0) (n : ℤ) :
    ν.app (I.sup' hI T) n ^ I.card = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, (sub_add_cancel n 1).symm⟩
  exact ν.pow_card_eq_zero T hI m (fun a ha => hloc a ha _ le_rfl _)
    fun a ha S hS => hloc a ha S hS m

/-- Lemma 6.2 for a cover `X = T₁ ∪ ⋯ ∪ Tₛ`: `ν ^ s = 0` on `L X n` for every `n`. -/
theorem pow_eq_zero_of_isLUB {s : ℕ} (hs : 0 < s) (T : Fin s → α) {X : α}
    (hX : IsLUB (Set.range T) X) (hloc : ∀ a, ∀ S ≤ T a, ∀ n, ν.app S n = 0) (n : ℤ) :
    ν.app X n ^ s = 0 := by
  have hne : (Finset.univ : Finset (Fin s)).Nonempty := ⟨⟨0, hs⟩, Finset.mem_univ _⟩
  obtain rfl : Finset.univ.sup' hne T = X :=
    le_antisymm (Finset.sup'_le _ _ fun a _ => hX.1 ⟨a, rfl⟩)
      (hX.2 (by rintro _ ⟨a, rfl⟩; exact Finset.le_sup' T (Finset.mem_univ a)))
  simpa using ν.pow_card_eq_zero' T hne (fun a _ => hloc a) n

/-- Lemma 6.2 for `ν = p - τ ⊗ (-)` (6.1): if `τ` acts as `p` on every support below a piece
of the cover (Lemma 6.1), then `(p - τ) ^ s = 0` on `L X n`. -/
theorem natSub_pow_eq_zero (τ : M.NatEnd) (p : ℕ) {s : ℕ} (hs : 0 < s) (T : Fin s → α) {X : α}
    (hX : IsLUB (Set.range T) X) (hloc : ∀ a, ∀ S ≤ T a, ∀ n, τ.app S n = p) (n : ℤ) :
    ((p : AddMonoid.End (M.L X n)) - τ.app X n) ^ s = 0 :=
  (natSub p τ).pow_eq_zero_of_isLUB hs T hX (fun a S hS n => by simp [hloc a S hS n]) n

end NatEnd

end MVSystem

end HSFormal.MVNilpotence

end

end _Consolidated_002

-- Source: HSFormal.PadicSubgroups
section _Consolidated_003

@[expose] public section

/-!
# Closed additive subgroups of the p-adic integers

Integer density makes a closed additive subgroup of `ℤ_[p]` stable under every
`ℤ_[p]`-scalar. It is therefore an ideal, and the discrete valuation ring
classification identifies each nonzero such subgroup with `p^n ℤ_[p]`.

The action-kernel results below are conditional on a nontrivial kernel. They do
not establish that a p-adic action on a manifold has a nontrivial kernel.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

open Topology

/-- The additive subgroup `p^n ℤ_[p]`. -/
noncomputable def padicPowerSubgroup (p : ℕ) [Fact p.Prime] (n : ℕ) : AddSubgroup ℤ_[p] :=
  (Ideal.span {(p : ℤ_[p]) ^ n} : Ideal ℤ_[p]).toAddSubgroup

section ClosedSubgroups

variable {p : ℕ} [Fact p.Prime]

/-- Closedness and integer density extend the integer scalar action to every p-adic scalar. -/
theorem padicClosedSubgroup_mul_mem (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) {x : ℤ_[p]} (hx : x ∈ H) (a : ℤ_[p]) : a * x ∈ H := by
  refine PadicInt.denseRange_intCast.induction_on a ?_ ?_
  · exact hH.preimage (continuous_id.mul continuous_const)
  · intro n
    simpa only [zsmul_eq_mul] using H.zsmul_mem hx n

/-- The ideal whose carrier is the given closed additive subgroup. -/
noncomputable def padicClosedSubgroupIdeal (H : AddSubgroup ℤ_[p]) (hH : IsClosed (H : Set ℤ_[p])) :
    Ideal ℤ_[p] where
  carrier := H
  zero_mem' := H.zero_mem
  add_mem' := fun hx hy => H.add_mem hx hy
  smul_mem' := fun a _ hx => padicClosedSubgroup_mul_mem H hH hx a

@[simp]
theorem padicClosedSubgroupIdeal_toAddSubgroup (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) : (padicClosedSubgroupIdeal H hH).toAddSubgroup = H := rfl

/-- Every nontrivial closed additive subgroup of `ℤ_[p]` is a power of `p`. -/
theorem padicClosedSubgroup_eq_power (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) (hne : H ≠ ⊥) :
    ∃ n : ℕ, H = padicPowerSubgroup p n := by
  have hI : padicClosedSubgroupIdeal H hH ≠ ⊥ := by
    intro h
    apply hne
    exact (padicClosedSubgroupIdeal_toAddSubgroup H hH).symm.trans
      (congrArg (fun I : Ideal ℤ_[p] => I.toAddSubgroup) h)
  obtain ⟨n, hn⟩ := PadicInt.ideal_eq_span_pow_p hI
  refine ⟨n, ?_⟩
  change H = (Ideal.span {(p : ℤ_[p]) ^ n} : Ideal ℤ_[p]).toAddSubgroup
  rw [← hn, padicClosedSubgroupIdeal_toAddSubgroup]

/-- The full closed-subgroup classification, including the zero subgroup. -/
theorem padicClosedSubgroup_eq_bot_or_power (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) : H = ⊥ ∨ ∃ n : ℕ, H = padicPowerSubgroup p n := by
  by_cases h : H = ⊥
  · exact Or.inl h
  · exact Or.inr (padicClosedSubgroup_eq_power H hH h)

/-- The power subgroup is a closed ball for the usual p-adic metric. -/
theorem padicPowerSubgroup_eq_closedBall (n : ℕ) :
    (padicPowerSubgroup p n : Set ℤ_[p]) =
      Metric.closedBall (0 : ℤ_[p]) ((p : ℝ) ^ (-(n : ℤ))) := by
  ext x
  change x ∈ (Ideal.span {(p : ℤ_[p]) ^ n} : Ideal ℤ_[p]) ↔
    x ∈ Metric.closedBall (0 : ℤ_[p]) ((p : ℝ) ^ (-(n : ℤ)))
  rw [Metric.mem_closedBall, dist_zero_right]
  exact (PadicInt.norm_le_pow_iff_mem_span_pow x n).symm

/-- Every power subgroup is open; ultrametric closed balls of positive radius are open. -/
theorem padicPowerSubgroup_isOpen (n : ℕ) : IsOpen (padicPowerSubgroup p n : Set ℤ_[p]) := by
  rw [padicPowerSubgroup_eq_closedBall]
  exact IsUltrametricDist.isOpen_closedBall _
    (zpow_ne_zero _ (Nat.cast_ne_zero.mpr (Fact.out : p.Prime).ne_zero))

/-- Every power subgroup is closed. -/
theorem padicPowerSubgroup_isClosed (n : ℕ) : IsClosed (padicPowerSubgroup p n : Set ℤ_[p]) := by
  rw [padicPowerSubgroup_eq_closedBall]
  exact Metric.isClosed_closedBall

/-- A nontrivial closed additive subgroup of `ℤ_[p]` is open. -/
theorem padicClosedSubgroup_isOpen (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) (hne : H ≠ ⊥) : IsOpen (H : Set ℤ_[p]) := by
  obtain ⟨n, rfl⟩ := padicClosedSubgroup_eq_power H hH hne
  exact padicPowerSubgroup_isOpen n

/-- Every proper closed additive subgroup lies in `p ℤ_[p]`. -/
theorem padicClosedSubgroup_le_firstPower (H : AddSubgroup ℤ_[p])
    (hH : IsClosed (H : Set ℤ_[p])) (hproper : H ≠ ⊤) : H ≤ padicPowerSubgroup p 1 := by
  by_cases hzero : H = ⊥
  · rw [hzero]
    exact bot_le
  obtain ⟨n, hn⟩ := padicClosedSubgroup_eq_power H hH hzero
  cases n with
  | zero =>
    exfalso
    apply hproper
    rw [hn]
    ext x
    simp [padicPowerSubgroup]
  | succ n =>
    rw [hn]
    intro x hx
    have hI : (Ideal.span {(p : ℤ_[p]) ^ (n + 1)} : Ideal ℤ_[p]) ≤
        Ideal.span {(p : ℤ_[p])} :=
      Ideal.span_singleton_le_span_singleton.mpr (dvd_pow_self _ (Nat.succ_ne_zero n))
    have hxI : x ∈ (Ideal.span {(p : ℤ_[p]) ^ (n + 1)} : Ideal ℤ_[p]) := hx
    simpa only [padicPowerSubgroup, Submodule.mem_toAddSubgroup, pow_one] using hI hxI

end ClosedSubgroups

section ActionKernel

variable {p : ℕ} [Fact p.Prime] {X : Type*} [AddAction ℤ_[p] X]

/-- The actual global kernel of a p-adic additive action. -/
noncomputable def padicActionKernel : AddSubgroup ℤ_[p] := (AddAction.toPermHom ℤ_[p] X).ker

@[simp]
theorem mem_padicActionKernel (a : ℤ_[p]) :
    a ∈ padicActionKernel (p := p) (X := X) ↔ ∀ x : X, a +ᵥ x = x := by
  change AddAction.toPerm a = (1 : Equiv.Perm X) ↔ _
  exact Equiv.ext_iff

variable [TopologicalSpace X] [T2Space X] [ContinuousVAdd ℤ_[p] X]

/-- The kernel of a continuous action on a Hausdorff space is closed. -/
theorem padicActionKernel_isClosed : IsClosed (padicActionKernel (p := p) (X := X) : Set ℤ_[p]) := by
  have hset : (padicActionKernel (p := p) (X := X) : Set ℤ_[p]) =
      ⋂ x : X, {a : ℤ_[p] | a +ᵥ x = x} := by
    ext a
    change (a ∈ padicActionKernel (p := p) (X := X)) ↔ _
    simp only [Set.mem_iInter, Set.mem_ofPred_eq, mem_padicActionKernel]
  rw [hset]
  exact isClosed_iInter (fun x =>
    isClosed_eq (continuous_id.vadd continuous_const) continuous_const)

/-- If the global kernel is nontrivial, it is exactly one open power subgroup. -/
theorem padicActionKernel_eq_power (hne : padicActionKernel (p := p) (X := X) ≠ ⊥) :
    ∃ n : ℕ, padicActionKernel (p := p) (X := X) = padicPowerSubgroup p n :=
  padicClosedSubgroup_eq_power _ padicActionKernel_isClosed hne

/-- If the global kernel is nontrivial, it is open. -/
theorem padicActionKernel_isOpen (hne : padicActionKernel (p := p) (X := X) ≠ ⊥) :
    IsOpen (padicActionKernel (p := p) (X := X) : Set ℤ_[p]) :=
  padicClosedSubgroup_isOpen _ padicActionKernel_isClosed hne

end ActionKernel

end HSFormal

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

-- Source: HSFormal.FreePoint
section _Consolidated_005

@[expose] public section

/-!
# Section 7, first step: a free point of an effective p-adic action

`HSFormal.PointwisePeriodicIsPeriodic` is the published input [Rob75, Theorem 2] in the only case
used by the manuscript (L37, L458): the discrete group `ℤ`, i.e. Montgomery's theorem on pointwise
periodic homeomorphisms. It is an explicit hypothesis, never an axiom.

`HSFormal.exists_stabilizer_eq_bot` is the free-point claim of L458: an effective continuous
`ℤ_[p]`-action on a connected manifold without boundary has a point with trivial stabilizer.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal

/-- **[Mon37] = [Rob75, Theorem 2] for `Γ = ℤ`** (L37, L458).
D. Montgomery, *Pointwise periodic homeomorphisms*, Amer. J. Math. 59 (1937), 118–120: a
homeomorphism of a connected manifold without boundary all of whose points are periodic is
periodic. J. W. Roberts, *Pointwise finite families of mappings*, Canad. Math. Bull. 18 (1975),
Theorem 2, is the same statement for transformation groups with finite orbits (finite image
modulo the global kernel); for `ℤ` acting through `f` this is exactly the periodicity of `f`.
Manifolds are Hausdorff, second countable, connected, topological (no smoothness), without
boundary, of some dimension `n` (the case `n = 0` is trivial). -/
def PointwisePeriodicIsPeriodic : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M] (f : M ≃ₜ M),
    (∀ x, ∃ k, 0 < k ∧ f^[k] x = x) → ∃ m, 0 < m ∧ ∀ x, f^[m] x = x

variable {p : ℕ} [Fact p.Prime] {X : Type*} [AddAction ℤ_[p] X]

theorem iterate_vadd_one (k : ℕ) (x : X) :
    (fun y : X => (1 : ℤ_[p]) +ᵥ y)^[k] x = (k : ℤ_[p]) +ᵥ x := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [Function.iterate_succ_apply', ih, vadd_vadd, Nat.cast_succ, add_comm]

/-- A nonzero point stabilizer contains a positive integer. -/
theorem exists_pos_nat_mem_stabilizer [TopologicalSpace X] [T2Space X] [ContinuousVAdd ℤ_[p] X]
    (x : X) (hx : AddAction.stabilizer ℤ_[p] x ≠ ⊥) :
    ∃ k : ℕ, 0 < k ∧ (k : ℤ_[p]) ∈ AddAction.stabilizer ℤ_[p] x := by
  obtain ⟨j, hj⟩ := padicClosedSubgroup_eq_power _ (padicStabilizer_isClosed x) hx
  refine ⟨p ^ j, pow_pos (Fact.out : p.Prime).pos j, ?_⟩
  rw [hj]
  change ((p ^ j : ℕ) : ℤ_[p]) ∈ (Ideal.span {(p : ℤ_[p]) ^ j} : Ideal ℤ_[p])
  rw [Nat.cast_pow]
  exact Ideal.mem_span_singleton_self _

/-- **Free point** (L458): an effective jointly continuous `ℤ_[p]`-action on a connected
manifold without boundary has a point with trivial stabilizer. If every stabilizer were nonzero,
each would be some `p^j ℤ_[p]`, so `1` would act by a pointwise periodic homeomorphism; by
Montgomery's theorem some `m > 0` would act trivially, and `(m : ℤ_[p]) ≠ 0`. -/
theorem exists_stabilizer_eq_bot (hMon : PointwisePeriodicIsPeriodic) {n : ℕ} {M : Type}
    [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] [FaithfulVAdd ℤ_[p] M] :
    ∃ x : M, AddAction.stabilizer ℤ_[p] x = ⊥ := by
  by_contra hcon
  push Not at hcon
  have hper : ∀ x : M, ∃ k, 0 < k ∧ (Homeomorph.vadd (1 : ℤ_[p]) : M ≃ₜ M)^[k] x = x := by
    intro x
    obtain ⟨k, hk, hkx⟩ := exists_pos_nat_mem_stabilizer x (hcon x)
    exact ⟨k, hk, (iterate_vadd_one k x).trans hkx⟩
  obtain ⟨m, hm, hmx⟩ := hMon n M _ hper
  have hm0 : ((m : ℕ) : ℤ_[p]) = 0 := eq_of_vadd_eq_vadd (P := M) fun x =>
    ((iterate_vadd_one m x).symm.trans (hmx x)).trans (zero_vadd _ x).symm
  exact (Nat.cast_ne_zero.mpr hm.ne') hm0

end HSFormal

end

end _Consolidated_005

-- Source: HSFormal.SignatureRing
section _Consolidated_006

@[expose] public section

/-!
# Algebraic laws of the equivariant signature (manuscript §3, §6)

The basic tool is a *signature involution* `J` (`J = ±1` on `V^±`): every invariant signature
decomposition gives one, and conversely, and `Sign_G(V, b)(g) = tr (g ∘ J)`
(`IsSignatureInvolution.equivariantSignature_apply`). From this:

* `equivariantSignature_congr`, `equivariantSignature_neg`, `equivariantSignature_orthSum`:
  isometry invariance, `Sign(-b) = -Sign(b)`, additivity under `b₁ ⊥ b₂`.
* `equivariantSignature_eq_zero_of_isotropic`, `equivariantSignature_eq_zero_of_orthogonal_eq`:
  vanishing on metabolic forms; `equivariantSignature_eq_of_isotropic_orthSum_neg`: Witt
  invariance, so `Sign_G` is well defined on the equivariant Witt group.
* `equivariantSignature_tprod`: `Sign(b ⊗ c) = Sign(b) · χ_W` for positive definite `c`;
  `trace_ofMulAction_quotient`: `χ_τ = [G : K] · 1_K` for `τ = k[G/K]`, `K` normal;
  `equivariantSignature_tprod_perm`.
* `hermForm`, `trOne_hermForm`, `forgetForm_hermForm`, `hermForm_forgetForm`,
  `regMatrix_transpose`, `regMatrix_mul`, `toMatrix_eq_regMatrix`: the trace correspondence
  (3.2), with the unnormalized trace `tr₁`.
* `map_nu_pow`, `prime_dvd_signature_of_annihilation`, `prime_dvd_signature_of_nu_pow_eq_zero`:
  the character step of Theorem 6.3.
* `ratEquivariantSignature_*`, `prime_dvd_ratSignature_of_annihilation`: rational versions.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Module Submodule TensorProduct
open LinearMap (BilinForm)

namespace HSFormal

section Involution

variable {G V : Type*} [Group G] [AddCommGroup V] [Module ℝ V]

/-- `J` is a signature involution of `(V, b)`: an equivariant `b`-self-adjoint involution with
`b (J ·) ·` positive definite, i.e. `J = ±1` on `V^±`. -/
structure IsSignatureInvolution (ρ : Representation ℝ G V) (b : BilinForm ℝ V)
    (J : V →ₗ[ℝ] V) : Prop where
  apply_apply : ∀ v, J (J v) = v
  comm : ∀ g v, J (ρ g v) = ρ g (J v)
  selfAdjoint : ∀ v w, b (J v) w = b v (J w)
  posDef : ∀ v, v ≠ 0 → 0 < b (J v) v

theorem trace_restrict_eq [FiniteDimensional ℝ V] {P N : Submodule ℝ V} (h : IsCompl P N)
    (f : V →ₗ[ℝ] V) (hf : P ≤ P.comap f) :
    LinearMap.trace ℝ P (f.restrict hf) = LinearMap.trace ℝ V (f ∘ₗ P.projection N h) := by
  rw [Submodule.projection, ← LinearMap.comp_assoc, LinearMap.trace_comp_comm']
  congr 1
  ext x
  simp [Submodule.projectionOnto_apply_left h ⟨f x, hf x.2⟩]

namespace SignatureDecomposition

variable {ρ : Representation ℝ G V} {b : BilinForm ℝ V} (d : SignatureDecomposition ρ b)

/-- The involution `J = π⁺ - π⁻` of a signature decomposition. -/
def involution : V →ₗ[ℝ] V :=
  d.pos.projection d.neg d.isCompl - d.neg.projection d.pos d.isCompl.symm

theorem involution_apply (v : V) :
    d.involution v =
      d.pos.projection d.neg d.isCompl v - d.neg.projection d.pos d.isCompl.symm v :=
  rfl

theorem involution_of_mem_pos {v : V} (hv : v ∈ d.pos) : d.involution v = v := by
  rw [involution_apply, (projection_eq_self_iff d.isCompl _).mpr hv,
    (projection_apply_eq_zero_iff d.isCompl.symm).mpr hv, sub_zero]

theorem involution_of_mem_neg {v : V} (hv : v ∈ d.neg) : d.involution v = -v := by
  rw [involution_apply, (projection_eq_self_iff d.isCompl.symm _).mpr hv,
    (projection_apply_eq_zero_iff d.isCompl).mpr hv, zero_sub]

theorem exists_add (v : V) : ∃ a c, a ∈ d.pos ∧ c ∈ d.neg ∧ a + c = v :=
  ⟨_, _, projection_apply_mem d.isCompl v, projection_apply_mem d.isCompl.symm v,
    projection_add_projection_eq_self d.isCompl v⟩

theorem apply_involution_add (hb : b.IsSymm) {a c a' c' : V} (ha : a ∈ d.pos) (hc : c ∈ d.neg)
    (ha' : a' ∈ d.pos) (hc' : c' ∈ d.neg) :
    b (d.involution (a + c)) (a' + c') = b a a' - b c c' := by
  have h₁ := d.orthogonal a ha c' hc'
  have h₂ : b c a' = 0 := by rw [hb.eq]; exact d.orthogonal a' ha' c hc
  rw [map_add d.involution, d.involution_of_mem_pos ha, d.involution_of_mem_neg hc]
  simp only [map_add, map_neg, LinearMap.add_apply, LinearMap.neg_apply, h₁, h₂]
  ring

theorem isSignatureInvolution (hb : b.IsSymm) : IsSignatureInvolution ρ b d.involution := by
  refine ⟨fun v => ?_, fun g v => ?_, fun v w => ?_, fun v hv => ?_⟩
  · obtain ⟨a, c, ha, hc, rfl⟩ := d.exists_add v
    rw [map_add, d.involution_of_mem_pos ha, d.involution_of_mem_neg hc, map_add, map_neg,
      d.involution_of_mem_pos ha, d.involution_of_mem_neg hc, neg_neg]
  · simp only [involution_apply, map_sub,
      projection_map_of_le_comap d.isCompl _ (d.pos_le_comap g) (d.neg_le_comap g),
      projection_map_of_le_comap d.isCompl.symm _ (d.neg_le_comap g) (d.pos_le_comap g)]
  · obtain ⟨a, c, ha, hc, rfl⟩ := d.exists_add v
    obtain ⟨a', c', ha', hc', rfl⟩ := d.exists_add w
    rw [d.apply_involution_add hb ha hc ha' hc', hb.eq (a + c),
      d.apply_involution_add hb ha' hc' ha hc,
      hb.eq a', hb.eq c']
  · obtain ⟨a, c, ha, hc, rfl⟩ := d.exists_add v
    rw [d.apply_involution_add hb ha hc ha hc]
    have hc' : ∀ h : c ≠ 0, 0 < -b c c := fun h => by simpa using d.negDefOn c hc h
    by_cases h : a = 0
    · subst h
      have := hc' fun h => hv (by simp [h])
      simp only [map_zero]
      linarith
    · have := d.posDefOn a ha h
      by_cases h' : c = 0
      · simp [h', this]
      · linarith [hc' h']

theorem character_eq_trace [FiniteDimensional ℝ V] (g : G) :
    d.character g = ((LinearMap.trace ℝ V (ρ g ∘ₗ d.involution) : ℝ) : ℂ) := by
  have h₁ := trace_restrict_eq d.isCompl (ρ g) (d.pos_le_comap g)
  have h₂ := trace_restrict_eq d.isCompl.symm (ρ g) (d.neg_le_comap g)
  rw [character, posChar, negChar]
  erw [h₁, h₂]
  rw [involution, LinearMap.comp_sub, map_sub]

end SignatureDecomposition

namespace IsSignatureInvolution

variable {ρ : Representation ℝ G V} {b : BilinForm ℝ V} {J : V →ₗ[ℝ] V}

theorem mem_ker_sub_id {v : V} : v ∈ LinearMap.ker (J - LinearMap.id) ↔ J v = v := by
  simp [sub_eq_zero]

theorem mem_ker_add_id {v : V} : v ∈ LinearMap.ker (J + LinearMap.id) ↔ J v = -v := by
  simp [add_eq_zero_iff_eq_neg]

/-- The signature decomposition `V^± = ker (J ∓ 1)` of a signature involution. -/
def decomposition (hJ : IsSignatureInvolution ρ b J) : SignatureDecomposition ρ b where
  pos := LinearMap.ker (J - LinearMap.id)
  neg := LinearMap.ker (J + LinearMap.id)
  isCompl := by
    refine ⟨Submodule.disjoint_def.mpr fun v h₁ h₂ => ?_, codisjoint_iff_le_sup.mpr fun v _ => ?_⟩
    · rw [mem_ker_sub_id] at h₁
      rw [mem_ker_add_id, h₁] at h₂
      have h : (2 : ℝ) • v = 0 := by rw [two_smul]; nth_rw 2 [h₂]; exact add_neg_cancel v
      exact (smul_eq_zero.mp h).resolve_left two_ne_zero
    · refine Submodule.mem_sup.mpr ⟨(1 / 2 : ℝ) • (v + J v), ?_, (1 / 2 : ℝ) • (v - J v), ?_, ?_⟩
      · rw [mem_ker_sub_id, map_smul, map_add, hJ.apply_apply, add_comm]
      · rw [mem_ker_add_id, map_smul, map_sub, hJ.apply_apply, ← smul_neg, neg_sub]
      · rw [← smul_add, add_add_sub_cancel, ← two_smul ℝ, smul_smul]
        norm_num
  pos_le_comap g v hv := by
    rw [Submodule.mem_comap, mem_ker_sub_id, hJ.comm, mem_ker_sub_id.mp hv]
  neg_le_comap g v hv := by
    rw [Submodule.mem_comap, mem_ker_add_id, hJ.comm, mem_ker_add_id.mp hv, map_neg]
  posDefOn v hv h := by
    simpa [mem_ker_sub_id.mp hv] using hJ.posDef v h
  negDefOn v hv h := by
    simpa [mem_ker_add_id.mp hv] using hJ.posDef v h
  orthogonal v hv w hw := by
    have := hJ.selfAdjoint v w
    rw [mem_ker_sub_id.mp hv, mem_ker_add_id.mp hw, map_neg] at this
    linarith

theorem involution_decomposition (hJ : IsSignatureInvolution ρ b J) :
    hJ.decomposition.involution = J := by
  ext v
  obtain ⟨a, c, ha, hc, rfl⟩ := hJ.decomposition.exists_add v
  rw [map_add, map_add, hJ.decomposition.involution_of_mem_pos ha,
    hJ.decomposition.involution_of_mem_neg hc, mem_ker_sub_id.mp ha, mem_ker_add_id.mp hc]

/-- The equivariant signature is the character `g ↦ tr (g ∘ J)` of any signature involution. -/
theorem equivariantSignature_apply [FiniteDimensional ℝ V] (hJ : IsSignatureInvolution ρ b J)
    (g : G) : equivariantSignature ρ b g = ((LinearMap.trace ℝ V (ρ g ∘ₗ J) : ℝ) : ℂ) := by
  rw [equivariantSignature_eq hJ.decomposition, SignatureDecomposition.character_eq_trace,
    involution_decomposition]

/-- A form admitting a signature involution is nondegenerate. -/
theorem nondegenerate (hJ : IsSignatureInvolution ρ b J) : b.Nondegenerate := by
  refine ⟨fun v hv => ?_, fun v hv => ?_⟩
  · by_contra h
    have := hJ.posDef v h
    rw [hJ.selfAdjoint, hv] at this
    exact lt_irrefl _ this
  · by_contra h
    have := hJ.posDef v h
    rw [hv] at this
    exact lt_irrefl _ this

end IsSignatureInvolution

end Involution

section Laws

variable {G : Type*} [Group G]

/-- A symmetric nondegenerate `G`-invariant bilinear form, the input of manuscript (3.1). -/
structure IsInvariantForm {k V : Type*} [CommRing k] [AddCommGroup V] [Module k V]
    (ρ : Representation k G V) (b : BilinForm k V) : Prop where
  isSymm : b.IsSymm
  nondegenerate : b.Nondegenerate
  map_map : ∀ g v w, b (ρ g v) (ρ g w) = b v w

/-- The orthogonal sum `b₁ ⊥ b₂` on `V₁ × V₂`. -/
def orthSum {k V₁ V₂ : Type*} [CommRing k] [AddCommGroup V₁] [Module k V₁] [AddCommGroup V₂]
    [Module k V₂] (b₁ : BilinForm k V₁) (b₂ : BilinForm k V₂) : BilinForm k (V₁ × V₂) :=
  b₁.compl₁₂ (LinearMap.fst k V₁ V₂) (LinearMap.fst k V₁ V₂) +
    b₂.compl₁₂ (LinearMap.snd k V₁ V₂) (LinearMap.snd k V₁ V₂)

@[simp]
theorem orthSum_apply {k V₁ V₂ : Type*} [CommRing k] [AddCommGroup V₁] [Module k V₁]
    [AddCommGroup V₂] [Module k V₂] (b₁ : BilinForm k V₁) (b₂ : BilinForm k V₂)
    (x y : V₁ × V₂) : orthSum b₁ b₂ x y = b₁ x.1 y.1 + b₂ x.2 y.2 :=
  rfl

namespace IsInvariantForm

variable {k V₁ V₂ : Type*} [CommRing k] [AddCommGroup V₁] [Module k V₁] [AddCommGroup V₂]
  [Module k V₂] {ρ₁ : Representation k G V₁} {ρ₂ : Representation k G V₂}
  {b₁ : BilinForm k V₁} {b₂ : BilinForm k V₂}

theorem neg (h : IsInvariantForm ρ₁ b₁) : IsInvariantForm ρ₁ (-b₁) where
  isSymm := ⟨fun x y => by simp [h.isSymm.eq x y]⟩
  nondegenerate := ⟨fun x hx => h.nondegenerate.1 x fun y => by simpa using hx y,
    fun x hx => h.nondegenerate.2 x fun y => by simpa using hx y⟩
  map_map g v w := by simp [h.map_map]

theorem orthSum (h₁ : IsInvariantForm ρ₁ b₁) (h₂ : IsInvariantForm ρ₂ b₂) :
    IsInvariantForm (ρ₁.prod ρ₂) (orthSum b₁ b₂) where
  isSymm := ⟨fun x y => by simp [h₁.isSymm.eq x.1, h₂.isSymm.eq x.2]⟩
  nondegenerate := ⟨fun x hx => Prod.ext
      (h₁.nondegenerate.1 x.1 fun y => by simpa using hx (y, 0))
      (h₂.nondegenerate.1 x.2 fun y => by simpa using hx (0, y)),
    fun x hx => Prod.ext
      (h₁.nondegenerate.2 x.1 fun y => by simpa using hx (y, 0))
      (h₂.nondegenerate.2 x.2 fun y => by simpa using hx (0, y))⟩
  map_map g v w := by simp [h₁.map_map, h₂.map_map]

end IsInvariantForm

variable {V V₁ V₂ : Type*} [AddCommGroup V] [Module ℝ V] [AddCommGroup V₁] [Module ℝ V₁]
  [AddCommGroup V₂] [Module ℝ V₂]
  {ρ : Representation ℝ G V} {ρ₁ : Representation ℝ G V₁} {ρ₂ : Representation ℝ G V₂}
  {b : BilinForm ℝ V} {b₁ : BilinForm ℝ V₁} {b₂ : BilinForm ℝ V₂} {J : V →ₗ[ℝ] V}

namespace IsSignatureInvolution

theorem nonneg (hJ : IsSignatureInvolution ρ b J) (v : V) : 0 ≤ b (J v) v := by
  by_cases h : v = 0
  · simp [h]
  · exact (hJ.posDef v h).le

theorem congr {J : V₁ →ₗ[ℝ] V₁} (hJ : IsSignatureInvolution ρ₁ b₁ J) (e : V₁ ≃ₗ[ℝ] V₂)
    (he : ∀ g v, e (ρ₁ g v) = ρ₂ g (e v)) (hbe : ∀ v w, b₂ (e v) (e w) = b₁ v w) :
    IsSignatureInvolution ρ₂ b₂ (e.conj J) := by
  have he' : ∀ g v, e.symm (ρ₂ g v) = ρ₁ g (e.symm v) := fun g v => by
    rw [LinearEquiv.symm_apply_eq, he, LinearEquiv.apply_symm_apply]
  refine ⟨fun v => ?_, fun g v => ?_, fun v w => ?_, fun v hv => ?_⟩
  · simp [hJ.apply_apply]
  · simp [he', hJ.comm, he]
  · rw [LinearEquiv.conj_apply_apply, LinearEquiv.conj_apply_apply, ← e.apply_symm_apply w, hbe,
      ← e.apply_symm_apply v, hbe, LinearEquiv.symm_apply_apply, LinearEquiv.symm_apply_apply,
      hJ.selfAdjoint]
  · rw [LinearEquiv.conj_apply_apply, ← e.apply_symm_apply v, hbe, LinearEquiv.symm_apply_apply]
    exact hJ.posDef _ (by simpa using hv)

theorem neg (hJ : IsSignatureInvolution ρ b J) : IsSignatureInvolution ρ (-b) (-J) :=
  ⟨fun v => by simp [hJ.apply_apply], fun g v => by simp [hJ.comm],
    fun v w => by simp [hJ.selfAdjoint], fun v hv => by simpa using hJ.posDef v hv⟩

theorem smul (hJ : IsSignatureInvolution ρ b J) {c : ℝ} (hc : 0 < c) :
    IsSignatureInvolution ρ (c • b) J :=
  ⟨hJ.apply_apply, hJ.comm, fun v w => by simp [hJ.selfAdjoint],
    fun v hv => by simpa using mul_pos hc (hJ.posDef v hv)⟩

theorem prodMap {J₁ : V₁ →ₗ[ℝ] V₁} {J₂ : V₂ →ₗ[ℝ] V₂} (hJ₁ : IsSignatureInvolution ρ₁ b₁ J₁)
    (hJ₂ : IsSignatureInvolution ρ₂ b₂ J₂) :
    IsSignatureInvolution (ρ₁.prod ρ₂) (orthSum b₁ b₂) (J₁.prodMap J₂) := by
  refine ⟨fun v => ?_, fun g v => ?_, fun v w => ?_, fun v hv => ?_⟩
  · simp [hJ₁.apply_apply, hJ₂.apply_apply]
  · simp [hJ₁.comm, hJ₂.comm]
  · simp [hJ₁.selfAdjoint, hJ₂.selfAdjoint]
  · simp only [LinearMap.prodMap_apply, orthSum_apply]
    by_cases h : v.1 = 0
    · have h₂ : v.2 ≠ 0 := fun h₂ => hv (Prod.ext h h₂)
      linarith [hJ₁.nonneg v.1, hJ₂.posDef _ h₂]
    · linarith [hJ₁.posDef _ h, hJ₂.nonneg v.2]

end IsSignatureInvolution

theorem posDefOn_smul_iff {c : ℝ} (hc : 0 < c) {W : Submodule ℝ V} :
    PosDefOn (c • b) W ↔ PosDefOn b W := by
  simp only [PosDefOn, LinearMap.smul_apply, smul_eq_mul, mul_pos_iff_of_pos_left hc]

/-- The ordinary signature is invariant under positive rescaling (e.g. by `1 / |G|`). -/
theorem signature_smul {c : ℝ} (hc : 0 < c) (b : BilinForm ℝ V) :
    signature (c • b) = signature b := by
  have h : -(c • b) = c • -b := by ext; simp
  rw [signature, signature, h]
  simp only [posIndex, posDefOn_smul_iff hc]

variable [FiniteDimensional ℝ V] [FiniteDimensional ℝ V₁] [FiniteDimensional ℝ V₂]

theorem IsInvariantForm.exists_isSignatureInvolution [Finite G] (hb : IsInvariantForm ρ b) :
    ∃ J, IsSignatureInvolution ρ b J :=
  let ⟨d⟩ := exists_signatureDecomposition ρ hb.isSymm hb.nondegenerate hb.map_map
  ⟨d.involution, d.isSignatureInvolution hb.isSymm⟩

theorem IsSignatureInvolution.equivariantSignature_congr {J : V₁ →ₗ[ℝ] V₁}
    (hJ : IsSignatureInvolution ρ₁ b₁ J) (e : V₁ ≃ₗ[ℝ] V₂)
    (he : ∀ g v, e (ρ₁ g v) = ρ₂ g (e v)) (hbe : ∀ v w, b₂ (e v) (e w) = b₁ v w) :
    equivariantSignature ρ₂ b₂ = equivariantSignature ρ₁ b₁ := by
  funext g
  rw [(hJ.congr e he hbe).equivariantSignature_apply, hJ.equivariantSignature_apply,
    ← LinearMap.trace_conj' _ e]
  congr 3
  ext v
  simp [he]

/-- `Sign_G` is an isometry invariant. -/
theorem equivariantSignature_congr [Finite G] (hb₁ : IsInvariantForm ρ₁ b₁) (e : V₁ ≃ₗ[ℝ] V₂)
    (he : ∀ g v, e (ρ₁ g v) = ρ₂ g (e v)) (hbe : ∀ v w, b₂ (e v) (e w) = b₁ v w) :
    equivariantSignature ρ₂ b₂ = equivariantSignature ρ₁ b₁ :=
  let ⟨_, hJ⟩ := hb₁.exists_isSignatureInvolution
  hJ.equivariantSignature_congr e he hbe

theorem equivariantSignature_neg [Finite G] (hb : IsInvariantForm ρ b) :
    equivariantSignature ρ (-b) = -equivariantSignature ρ b := by
  obtain ⟨J, hJ⟩ := hb.exists_isSignatureInvolution
  funext g
  rw [hJ.neg.equivariantSignature_apply, Pi.neg_apply, hJ.equivariantSignature_apply,
    LinearMap.comp_neg, map_neg, Complex.ofReal_neg]

theorem equivariantSignature_smul [Finite G] (hb : IsInvariantForm ρ b) {c : ℝ} (hc : 0 < c) :
    equivariantSignature ρ (c • b) = equivariantSignature ρ b := by
  obtain ⟨J, hJ⟩ := hb.exists_isSignatureInvolution
  funext g
  rw [(hJ.smul hc).equivariantSignature_apply, hJ.equivariantSignature_apply]

/-- Additivity of `Sign_G` under orthogonal sums. -/
theorem equivariantSignature_orthSum [Finite G] (hb₁ : IsInvariantForm ρ₁ b₁)
    (hb₂ : IsInvariantForm ρ₂ b₂) :
    equivariantSignature (ρ₁.prod ρ₂) (orthSum b₁ b₂) =
      equivariantSignature ρ₁ b₁ + equivariantSignature ρ₂ b₂ := by
  obtain ⟨J₁, hJ₁⟩ := hb₁.exists_isSignatureInvolution
  obtain ⟨J₂, hJ₂⟩ := hb₂.exists_isSignatureInvolution
  funext g
  rw [(hJ₁.prodMap hJ₂).equivariantSignature_apply, Pi.add_apply, hJ₁.equivariantSignature_apply,
    hJ₂.equivariantSignature_apply, ← Complex.ofReal_add, ← LinearMap.trace_prodMap']
  rfl

/-- Manuscript §3: `Sign_G` vanishes on metabolic forms, i.e. those with an invariant subspace
`L` on which `b` vanishes and with `2 dim L = dim V`. -/
theorem equivariantSignature_eq_zero_of_isotropic [Finite G] (hb : IsInvariantForm ρ b)
    {L : Submodule ℝ V} (hL : ∀ g, L ≤ L.comap (ρ g)) (hiso : ∀ v ∈ L, ∀ w ∈ L, b v w = 0)
    (hdim : 2 * finrank ℝ L = finrank ℝ V) : equivariantSignature ρ b = 0 := by
  obtain ⟨d⟩ := exists_signatureDecomposition ρ hb.isSymm hb.nondegenerate hb.map_map
  have hneg : Disjoint L d.neg := Submodule.disjoint_def.mpr fun v hvL hvN => by
    by_contra h
    simpa [hiso v hvL v hvL] using d.negDefOn v hvN h
  have hpos : Disjoint L d.pos := Submodule.disjoint_def.mpr fun v hvL hvP => by
    by_contra h
    simpa [hiso v hvL v hvL] using d.posDefOn v hvP h
  have h₁ := Submodule.finrank_sup_add_finrank_inf_eq L d.neg
  have h₂ := Submodule.finrank_sup_add_finrank_inf_eq L d.pos
  rw [hneg.eq_bot, finrank_bot] at h₁
  rw [hpos.eq_bot, finrank_bot] at h₂
  have := Submodule.finrank_le (L ⊔ d.neg)
  have := Submodule.finrank_le (L ⊔ d.pos)
  have := Submodule.finrank_add_eq_of_isCompl d.isCompl
  funext g
  rw [equivariantSignature_eq d]
  have hp := trace_subrepresentation_eq hL d.pos_le_comap d.neg_le_comap d.isCompl hneg
    (by omega) g
  have hn := trace_subrepresentation_eq hL d.neg_le_comap d.pos_le_comap d.isCompl.symm hpos
    (by omega) g
  simp only [SignatureDecomposition.character, SignatureDecomposition.posChar,
    SignatureDecomposition.negChar, ← hp, ← hn, sub_self, Complex.ofReal_zero, Pi.zero_apply]

/-- `Sign_G` vanishes on forms with an invariant Lagrangian `L = L^⊥`. -/
theorem equivariantSignature_eq_zero_of_orthogonal_eq [Finite G] (hb : IsInvariantForm ρ b)
    {L : Submodule ℝ V} (hL : ∀ g, L ≤ L.comap (ρ g)) (hLL : b.orthogonal L = L) :
    equivariantSignature ρ b = 0 := by
  refine equivariantSignature_eq_zero_of_isotropic hb hL
    (fun v hv w hw => LinearMap.BilinForm.mem_orthogonal_iff.mp (by rw [hLL]; exact hw) v hv) ?_
  have h := LinearMap.BilinForm.finrank_add_finrank_orthogonal hb.isSymm.isRefl L
  have htop : L ⊓ b.orthogonal ⊤ = ⊥ := by
    refine eq_bot_iff.mpr fun v hv => (Submodule.mem_bot ℝ).mpr (hb.nondegenerate.1 v fun w => ?_)
    rw [hb.isSymm.eq]
    exact (Submodule.mem_inf.mp hv).2 w Submodule.mem_top
  rw [htop, hLL, finrank_bot] at h
  omega

/-- Witt invariance of `Sign_G`: if `b₁ ⊥ (-b₂)` is metabolic, then
`Sign_G(V₁, b₁) = Sign_G(V₂, b₂)`. With additivity this makes `Sign_G` a homomorphism on the
equivariant Witt group. -/
theorem equivariantSignature_eq_of_isotropic_orthSum_neg [Finite G]
    (hb₁ : IsInvariantForm ρ₁ b₁) (hb₂ : IsInvariantForm ρ₂ b₂) {L : Submodule ℝ (V₁ × V₂)}
    (hL : ∀ g, L ≤ L.comap (ρ₁.prod ρ₂ g))
    (hiso : ∀ v ∈ L, ∀ w ∈ L, orthSum b₁ (-b₂) v w = 0)
    (hdim : 2 * finrank ℝ L = finrank ℝ V₁ + finrank ℝ V₂) :
    equivariantSignature ρ₁ b₁ = equivariantSignature ρ₂ b₂ := by
  have h := equivariantSignature_eq_zero_of_isotropic (hb₁.orthSum hb₂.neg) hL hiso
    (by rw [Module.finrank_prod]; exact hdim)
  rw [equivariantSignature_orthSum hb₁ hb₂.neg, equivariantSignature_neg hb₂] at h
  exact sub_eq_zero.mp (by simpa [sub_eq_add_neg] using h)

end Laws

section PosDef

variable {K V W : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] [AddCommGroup V]
  [Module K V] [AddCommGroup W] [Module K W]

theorem posDef_of_basis {ι : Type*} [Fintype ι] {B : BilinForm K V} (e : Basis ι K V)
    (ho : B.IsOrthoᵢ e) (hpos : ∀ i, 0 < B (e i) (e i)) (v : V) (hv : v ≠ 0) : 0 < B v v := by
  classical
  have hB : B v v = ∑ i, e.repr v i * e.repr v i * B (e i) (e i) := by
    have : B v v = B (∑ i, e.repr v i • e i) (∑ j, e.repr v j • e j) := by rw [e.sum_repr]
    rw [this]
    simp only [map_sum, map_smul, LinearMap.sum_apply, LinearMap.smul_apply, smul_eq_mul]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Finset.sum_eq_single i (fun j _ hj => by simp [show B (e j) (e i) = 0 from ho hj])
      (by simp)]
    ring
  obtain ⟨i, hi⟩ : ∃ i, e.repr v i ≠ 0 := by
    by_contra! h
    exact hv (e.repr.injective (by ext i; simp [h]))
  rw [hB]
  exact Finset.sum_pos' (fun j _ => mul_nonneg (mul_self_nonneg _) (hpos j).le)
    ⟨i, Finset.mem_univ _, mul_pos (mul_self_pos.mpr hi) (hpos i)⟩

theorem exists_basis_isOrthoᵢ_pos [FiniteDimensional K V] {B : BilinForm K V} (hB : B.IsSymm)
    (hpos : ∀ v, v ≠ 0 → 0 < B v v) :
    ∃ e : Basis (Fin (finrank K V)) K V, B.IsOrthoᵢ e ∧ ∀ i, 0 < B (e i) (e i) := by
  have : Invertible (2 : K) := invertibleOfNonzero two_ne_zero
  obtain ⟨e, he⟩ :=
    LinearMap.BilinForm.exists_orthogonal_basis (LinearMap.BilinForm.isSymm_iff.mp hB)
  exact ⟨e, he, fun i => hpos _ (e.ne_zero i)⟩

/-- The tensor product of positive definite symmetric forms is positive definite. -/
theorem posDef_tmul [FiniteDimensional K V] [FiniteDimensional K W] {B₁ : BilinForm K V}
    {B₂ : BilinForm K W} (h₁ : B₁.IsSymm) (h₂ : B₂.IsSymm) (hp₁ : ∀ v, v ≠ 0 → 0 < B₁ v v)
    (hp₂ : ∀ w, w ≠ 0 → 0 < B₂ w w) (x : V ⊗[K] W) (hx : x ≠ 0) : 0 < B₁.tmul B₂ x x := by
  obtain ⟨e, he, hpe⟩ := exists_basis_isOrthoᵢ_pos h₁ hp₁
  obtain ⟨f, hf, hpf⟩ := exists_basis_isOrthoᵢ_pos h₂ hp₂
  refine posDef_of_basis (e.tensorProduct f) ?_ (fun ij => ?_) x hx
  · rintro ⟨i, j⟩ ⟨i', j'⟩ hne
    change B₁.tmul B₂ (e.tensorProduct f (i, j)) (e.tensorProduct f (i', j')) = 0
    simp only [Basis.tensorProduct_apply, LinearMap.BilinForm.tensorDistrib_tmul, smul_eq_mul]
    by_cases hi : i = i'
    · subst hi
      rw [show B₂ (f j) (f j') = 0 from hf fun h => hne (by rw [h]), zero_mul]
    · rw [show B₁ (e i) (e i') = 0 from he hi, mul_zero]
  · simp only [Basis.tensorProduct_apply', LinearMap.BilinForm.tensorDistrib_tmul, smul_eq_mul]
    exact mul_pos (hpf _) (hpe _)

end PosDef

section Tensor

variable {G V W : Type*} [Group G] [AddCommGroup V] [Module ℝ V] [AddCommGroup W] [Module ℝ W]
  {ρ : Representation ℝ G V} {σ : Representation ℝ G W} {b : BilinForm ℝ V}
  {c : BilinForm ℝ W} {J : V →ₗ[ℝ] V}

theorem tmul_compl₁₂_map (J : V →ₗ[ℝ] V) :
    (b.tmul c).compl₁₂ (TensorProduct.map J LinearMap.id) LinearMap.id =
      LinearMap.BilinForm.tmul (b.compl₁₂ J LinearMap.id) c :=
  TensorProduct.ext' fun _ _ => TensorProduct.ext' fun _ _ => by simp

theorem IsSignatureInvolution.map_id [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
    (hJ : IsSignatureInvolution ρ b J) (hb : b.IsSymm) (hc : c.IsSymm)
    (hcpos : ∀ w, w ≠ 0 → 0 < c w w) :
    IsSignatureInvolution (ρ.tprod σ) (b.tmul c) (TensorProduct.map J LinearMap.id) := by
  have hJJ : J ∘ₗ J = LinearMap.id := LinearMap.ext hJ.apply_apply
  have hJρ : ∀ g, J ∘ₗ ρ g = ρ g ∘ₗ J := fun g => LinearMap.ext (hJ.comm g)
  refine ⟨fun x => ?_, fun g x => ?_, fun x y => ?_, fun x hx => ?_⟩
  · rw [← LinearMap.comp_apply, ← TensorProduct.map_comp, hJJ, LinearMap.id_comp,
      TensorProduct.map_id, LinearMap.id_apply]
  · rw [Representation.tprod_apply, ← LinearMap.comp_apply, ← LinearMap.comp_apply,
      ← TensorProduct.map_comp, ← TensorProduct.map_comp, hJρ, LinearMap.id_comp,
      LinearMap.comp_id]
  · have key : (b.tmul c).compl₁₂ (TensorProduct.map J LinearMap.id) LinearMap.id =
        (b.tmul c).compl₁₂ LinearMap.id (TensorProduct.map J LinearMap.id) :=
      TensorProduct.ext' fun v w => TensorProduct.ext' fun v' w' => by
        simp [hJ.selfAdjoint]
    exact LinearMap.congr_fun₂ key x y
  · have h : b.tmul c (TensorProduct.map J LinearMap.id x) x =
        LinearMap.BilinForm.tmul (b.compl₁₂ J LinearMap.id) c x x :=
      LinearMap.congr_fun₂ (tmul_compl₁₂_map J) x x
    rw [h]
    refine posDef_tmul ⟨fun v w => ?_⟩ hc hJ.posDef hcpos x hx
    simp only [LinearMap.compl₁₂_apply, LinearMap.id_apply]
    rw [hJ.selfAdjoint, hb.eq]

/-- Manuscript §3: tensoring with a positive definite symmetric form `(W, c)` multiplies the
signature character by the character `χ_W` of `W`. -/
theorem equivariantSignature_tprod [Finite G] [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
    (hb : IsInvariantForm ρ b) (hc : c.IsSymm) (hcpos : ∀ w, w ≠ 0 → 0 < c w w) (g : G) :
    equivariantSignature (ρ.tprod σ) (b.tmul c) g =
      equivariantSignature ρ b g * (LinearMap.trace ℝ W (σ g) : ℂ) := by
  obtain ⟨J, hJ⟩ := hb.exists_isSignatureInvolution
  rw [(hJ.map_id hb.isSymm hc hcpos).equivariantSignature_apply, hJ.equivariantSignature_apply,
    Representation.tprod_apply, ← TensorProduct.map_comp, LinearMap.comp_id,
    LinearMap.trace_tensorProduct', Complex.ofReal_mul]

theorem IsInvariantForm.tmul [Finite G] [FiniteDimensional ℝ V] [FiniteDimensional ℝ W]
    (hb : IsInvariantForm ρ b) (hc : IsInvariantForm σ c) (hcpos : ∀ w, w ≠ 0 → 0 < c w w) :
    IsInvariantForm (ρ.tprod σ) (b.tmul c) where
  isSymm := LinearMap.BilinForm.isSymm_iff.mpr
    ((LinearMap.BilinForm.isSymm_iff.mp hb.isSymm).tmul
      (LinearMap.BilinForm.isSymm_iff.mp hc.isSymm))
  nondegenerate :=
    let ⟨_, hJ⟩ := hb.exists_isSignatureInvolution
    (hJ.map_id (σ := σ) hb.isSymm hc.isSymm hcpos).nondegenerate
  map_map g x y := by
    have key : (b.tmul c).compl₁₂ ((ρ.tprod σ) g) ((ρ.tprod σ) g) = b.tmul c :=
      TensorProduct.ext' fun v w => TensorProduct.ext' fun v' w' => by
        simp [hb.map_map, hc.map_map]
    exact LinearMap.congr_fun₂ key x y

end Tensor

section Permutation

open Representation

variable (k : Type*) {G : Type*} [Group G] (H : Type*) [MulAction G H] [Fintype H]

/-- The standard form `∑ₓ f x * f' x` on the permutation module `k[H]`, for which `H` is an
orthonormal basis (the form on `τ = ℚ[G/P]` in manuscript §6). -/
def permForm [CommRing k] : BilinForm k (MonoidAlgebra k H) :=
  ∑ x : H, (LinearMap.mul k k).compl₁₂ (Finsupp.lapply x ∘ₗ (MonoidAlgebra.coeffLinearEquiv k).toLinearMap)
    (Finsupp.lapply x ∘ₗ (MonoidAlgebra.coeffLinearEquiv k).toLinearMap)

variable {k H}

@[simp]
theorem permForm_apply [CommRing k] (f f' : MonoidAlgebra k H) :
    permForm k H f f' = ∑ x, f.coeff x * f'.coeff x := by
  simp [permForm]

theorem permForm_isSymm [CommRing k] : (permForm k H).IsSymm :=
  ⟨fun f f' => by simp [mul_comm]⟩

theorem isInvariantForm_permForm [CommRing k] :
    IsInvariantForm (ofMulAction k G H) (permForm k H) where
  isSymm := permForm_isSymm
  nondegenerate := by
    classical
    refine ⟨fun f hf => ?_, fun f hf => ?_⟩
    · ext y
      simpa [Finsupp.single_apply] using hf (MonoidAlgebra.single y 1)
    · ext y
      simpa [Finsupp.single_apply] using hf (MonoidAlgebra.single y 1)
  map_map g f f' := by
    simp only [permForm_apply, coeff_ofMulAction]
    exact Fintype.sum_equiv (MulAction.toPerm g⁻¹) _ _ fun x => rfl

theorem permForm_pos {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    (f : MonoidAlgebra K H) (hf : f ≠ 0) : 0 < permForm K H f f := by
  obtain ⟨x, hx⟩ : ∃ x, f.coeff x ≠ 0 := by
    by_contra! h
    exact hf (MonoidAlgebra.ext (Finsupp.ext h))
  rw [permForm_apply]
  exact Finset.sum_pos' (fun y _ => mul_self_nonneg _) ⟨x, Finset.mem_univ _, mul_self_pos.mpr hx⟩

/-- The permutation character counts fixed points. -/
theorem trace_ofMulAction [CommRing k] [DecidableEq H] (g : G) :
    LinearMap.trace k (MonoidAlgebra k H) (ofMulAction k G H g) =
      ∑ x : H, if g • x = x then 1 else 0 := by
  rw [LinearMap.trace_eq_matrix_trace k (MonoidAlgebra.basis H k)]
  simp [Matrix.trace, LinearMap.toMatrix_apply, MonoidAlgebra.basis, Finsupp.single_apply]

theorem smul_eq_self_iff_mem {K : Subgroup G} [K.Normal] (g : G) (x : G ⧸ K) :
    g • x = x ↔ g ∈ K := by
  induction x using QuotientGroup.induction_on with
  | H a =>
    rw [MulAction.Quotient.smul_mk, QuotientGroup.eq, smul_eq_mul, mul_inv_rev, mul_assoc,
      Subgroup.Normal.mem_comm_iff inferInstance, mul_inv_cancel_right, inv_mem_iff]

open Classical in
/-- The character of `τ = k[G/K]` for normal `K`: it is `[G : K]` on `K` and `0` off `K`. -/
theorem trace_ofMulAction_quotient [CommRing k] (K : Subgroup G) [K.Normal] [Fintype (G ⧸ K)]
    (g : G) : LinearMap.trace k (MonoidAlgebra k (G ⧸ K)) (ofMulAction k G (G ⧸ K) g) =
      if g ∈ K then (K.index : k) else 0 := by
  rw [trace_ofMulAction]
  simp_rw [smul_eq_self_iff_mem]
  split_ifs
  · simp [Subgroup.index_eq_card, Nat.card_eq_fintype_card]
  · simp

end Permutation

section Annihilation

open Representation

variable {G V : Type*} [Group G] [AddCommGroup V] [Module ℝ V] [FiniteDimensional ℝ V]
  {ρ : Representation ℝ G V} {b : BilinForm ℝ V}

/-- Applying a homomorphism `S` with `S (T x) = χ * S x` to `ν ^ s x`, `ν = p - T`
(manuscript (6.1) with `T = τ ⊗ (-)` and `S = Sign_G`). -/
theorem map_nu_pow {A F : Type*} [AddCommGroup A] [CommRing F] (S : A →+ F)
    (T : AddMonoid.End A) (χ : F) (hT : ∀ x, S (T x) = χ * S x) (p s : ℕ) (x : A) :
    S ((((p : AddMonoid.End A) - T) ^ s) x) = ((p : F) - χ) ^ s * S x := by
  induction s with
  | zero => simp
  | succ s ih =>
    have hs : (((p : AddMonoid.End A) - T) ^ (s + 1)) x =
        ((p : AddMonoid.End A) - T) ((((p : AddMonoid.End A) - T) ^ s) x) := by
      rw [pow_succ']
      rfl
    have hsub : ∀ y, ((p : AddMonoid.End A) - T) y = p • y - T y := fun _ => rfl
    rw [hs, hsub, map_sub, map_nsmul, hT, ih, nsmul_eq_mul, pow_succ']
    ring

/-- Theorem 6.3 at the level of characters: if `(p - χ_τ) ^ s · Sign_G(V, b) = 0` for
`τ = ℝ[G/K]`, `K` normal, `|G| = p ^ (k + 1)` and `g ∉ K` (e.g. a generator of `C_{p^a}`),
then `Sign_G(V, b)(g) = 0` and `p ∣ σ(V, b)`. -/
theorem prime_dvd_signature_of_annihilation [Fintype G] (hb : IsInvariantForm ρ b) {p k s : ℕ}
    (hp : p.Prime) (hG : Fintype.card G = p ^ (k + 1)) {K : Subgroup G} [K.Normal]
    [Fintype (G ⧸ K)] {g : G} (hg : g ∉ K)
    (h : ∀ x, ((p : ℂ) - (LinearMap.trace ℝ _ (ofMulAction ℝ G (G ⧸ K) x) : ℂ)) ^ s *
      equivariantSignature ρ b x = 0) :
    equivariantSignature ρ b g = 0 ∧ (p : ℤ) ∣ signature b := by
  have hg' := h g
  rw [trace_ofMulAction_quotient, ite_eq_right hg, Complex.ofReal_zero, sub_zero] at hg'
  have h0 := character_vanishes_of_prime_power_annihilation p s hp _ hg'
  exact ⟨h0, prime_dvd_signature_of_equivariantSignature_eq_zero hb.isSymm hb.nondegenerate
    hb.map_map hp hG h0⟩

/-- Theorem 6.3, signature step: let `S : A →+ (G → ℂ)` be a signature homomorphism on a group
`A` of forms with `S (τ ⊗ y) = χ_τ · S y`. If `ν ^ s x = 0` for `ν = p - τ ⊗ (-)` and
`S x = Sign_G(V, b)`, then `p ∣ σ(V, b)`. -/
theorem prime_dvd_signature_of_nu_pow_eq_zero [Fintype G] (hb : IsInvariantForm ρ b)
    {p k s : ℕ} (hp : p.Prime) (hG : Fintype.card G = p ^ (k + 1)) {K : Subgroup G} [K.Normal]
    [Fintype (G ⧸ K)] {g : G} (hg : g ∉ K) {A : Type*} [AddCommGroup A] (S : A →+ G → ℂ)
    (T : AddMonoid.End A)
    (hT : ∀ y, S (T y) =
      (fun x => (LinearMap.trace ℝ _ (ofMulAction ℝ G (G ⧸ K) x) : ℂ)) * S y)
    {x : A} (hx : (((p : AddMonoid.End A) - T) ^ s) x = 0)
    (hSx : S x = equivariantSignature ρ b) : (p : ℤ) ∣ signature b := by
  have h := map_nu_pow S T _ hT p s x
  rw [hx, map_zero, hSx] at h
  refine (prime_dvd_signature_of_annihilation (s := s) hb hp hG hg fun y => ?_).2
  simpa using (congr_fun h y).symm

end Annihilation

section TraceCorrespondence

open MonoidAlgebra

variable {k G V : Type*} [CommRing k] [Group G] [AddCommGroup V] [Module k V]
  {ρ : Representation k G V}

/-- The unnormalized trace `tr₁ : k[G] → k`, the coefficient of `1` (no factor `1 / |G|`). -/
def trOne : MonoidAlgebra k G →ₗ[k] k :=
  Finsupp.lapply 1 ∘ₗ (coeffLinearEquiv k).toLinearMap

/-- Forgetting the action, `U_*`: the `k`-valued form `tr₁ ∘ λ` underlying `λ`. -/
def forgetForm (l : V →ₗ[k] V →ₗ[k] MonoidAlgebra k G) : BilinForm k V :=
  l.compr₂ trOne

@[simp]
theorem forgetForm_apply (l : V →ₗ[k] V →ₗ[k] MonoidAlgebra k G) (v w : V) :
    forgetForm l v w = (l v w).coeff 1 :=
  rfl

theorem forgetForm_invariant {l : V →ₗ[k] V →ₗ[k] MonoidAlgebra k G}
    (hl₁ : ∀ h v w, l (ρ h v) w = MonoidAlgebra.single h 1 * l v w)
    (hl₂ : ∀ h v w, l v (ρ h w) = l v w * MonoidAlgebra.single h⁻¹ 1) (g : G) (v w : V) :
    forgetForm l (ρ g v) (ρ g w) = forgetForm l v w := by
  rw [forgetForm_apply, forgetForm_apply, hl₁, hl₂]
  simp [coeff_single_mul_apply, coeff_mul_single_apply]

variable {ι : Type*}

/-- The `k`-matrix, in the basis `(g, i) ↦ g e_i`, of a `k[G]`-matrix in a free basis `e`. -/
def regMatrix (A : Matrix ι ι (MonoidAlgebra k G)) : Matrix (G × ι) (G × ι) k :=
  fun p q => (A p.2 q.2).coeff (p.1⁻¹ * q.1)

/-- The adjoint of a `k[G]`-matrix for the involution `g ↦ g⁻¹`. -/
def groupAdjoint (A : Matrix ι ι (MonoidAlgebra k G)) : Matrix ι ι (MonoidAlgebra k G) :=
  fun i j => MonoidAlgebra.ofCoeff (Finsupp.equivMapDomain (Equiv.inv G) (A j i).coeff)

/-- In a free equivariant basis, transpose of the `k`-matrix is the group-ring adjoint. -/
theorem regMatrix_transpose (A : Matrix ι ι (MonoidAlgebra k G)) :
    (regMatrix A).transpose = regMatrix (groupAdjoint A) := by
  ext ⟨g, i⟩ ⟨h, j⟩
  simp [regMatrix, groupAdjoint, Finsupp.equivMapDomain_apply]

variable [Fintype G] (ρ) (b : BilinForm k V)

/-- The `k[G]`-valued form `λ(v, w) = ∑_g b(v, g w) g` of an invariant form, manuscript (3.2). -/
def hermForm : V →ₗ[k] V →ₗ[k] MonoidAlgebra k G :=
  ∑ g : G, (b.compl₂ (ρ g)).compr₂ (MonoidAlgebra.lsingle g)

theorem hermForm_apply (v w : V) :
    hermForm ρ b v w = ∑ g, MonoidAlgebra.single g (b v (ρ g w)) := by
  simp [hermForm]

@[simp]
theorem hermForm_apply_apply (v w : V) (x : G) : (hermForm ρ b v w).coeff x = b v (ρ x w) := by
  classical
  rw [hermForm_apply, coeff_sum, Finsupp.finsetSum_apply]
  simp [Finsupp.single_apply]

/-- Manuscript (3.2): `tr₁ λ(v, w) = b(v, w)`. -/
theorem trOne_hermForm (v w : V) : trOne (hermForm ρ b v w) = b v w := by
  change (hermForm ρ b v w).coeff 1 = b v w
  simp

/-- Forgetting the action returns the original form, with no factor `1 / |G|`. -/
theorem forgetForm_hermForm : forgetForm (hermForm ρ b) = b := by
  ext v w
  simp

variable {ρ b}

theorem hermForm_left (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) (h : G) (v w : V) :
    hermForm ρ b (ρ h v) w = MonoidAlgebra.single h 1 * hermForm ρ b v w := by
  ext x
  rw [coeff_single_mul_apply, hermForm_apply_apply, hermForm_apply_apply, one_mul,
    ← hinv h⁻¹, ρ.inv_self_apply, ← mul_apply_eq_comp, ← map_mul]

theorem hermForm_right (h : G) (v w : V) :
    hermForm ρ b v (ρ h w) = hermForm ρ b v w * MonoidAlgebra.single h⁻¹ 1 := by
  ext x
  rw [coeff_mul_single_apply, hermForm_apply_apply, hermForm_apply_apply, mul_one, inv_inv,
    map_mul, mul_apply_eq_comp]

/-- `λ` is hermitian for the involution `g ↦ g⁻¹`. -/
theorem hermForm_swap (hb : b.IsSymm) (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w)
    (v w : V) (x : G) : (hermForm ρ b w v).coeff x = (hermForm ρ b v w).coeff x⁻¹ := by
  rw [hermForm_apply_apply, hermForm_apply_apply, hb.eq, ← hinv x⁻¹, ρ.inv_self_apply]

theorem hermForm_eq_zero_iff (v : V) : (∀ w, hermForm ρ b v w = 0) ↔ ∀ w, b v w = 0 := by
  refine ⟨fun h w => ?_, fun h w => ?_⟩
  · simpa using congr_arg (·.coeff 1) (h w)
  · ext x
    simp [h]

/-- Conversely, `λ ↦ tr₁ ∘ λ` inverts `b ↦ λ` on sesquilinear forms. -/
theorem hermForm_forgetForm {l : V →ₗ[k] V →ₗ[k] MonoidAlgebra k G}
    (hl : ∀ h v w, l v (ρ h w) = l v w * MonoidAlgebra.single h⁻¹ 1) :
    hermForm ρ (forgetForm l) = l := by
  ext v w x
  rw [hermForm_apply_apply, forgetForm_apply, hl, coeff_mul_single_apply, inv_inv, one_mul, mul_one]

theorem regMatrix_mul [Fintype ι] (A B : Matrix ι ι (MonoidAlgebra k G)) :
    regMatrix (A * B) = regMatrix A * regMatrix B := by
  ext ⟨g, i⟩ ⟨h, j⟩
  simp only [regMatrix, Matrix.mul_apply, Fintype.sum_prod_type]
  rw [coeff_sum, Finsupp.finsetSum_apply, Finset.sum_comm]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [coeff_mul_apply_left, Finsupp.sum_fintype _ _ (by simp)]
  exact Fintype.sum_equiv (Equiv.mulLeft g) _ _ fun x => by simp [mul_assoc]

/-- The Gram matrix of `b` in a free equivariant basis `(g, i) ↦ g e_i` is the `k`-matrix of
the `k[G]`-Gram matrix `λ(e_i, e_j)`. -/
theorem toMatrix_eq_regMatrix [DecidableEq G] [Fintype ι] [DecidableEq ι] (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) (e : ι → V)
    (f : Basis (G × ι) k V) (hf : ∀ g i, f (g, i) = ρ g (e i)) :
    LinearMap.BilinForm.toMatrix f b =
      regMatrix (Matrix.of fun i j => hermForm ρ b (e i) (e j)) := by
  ext ⟨g, i⟩ ⟨h, j⟩
  rw [LinearMap.BilinForm.toMatrix_apply, hf, hf, regMatrix, Matrix.of_apply,
    hermForm_apply_apply, ← hinv g⁻¹, ρ.inv_self_apply, ← mul_apply_eq_comp, ← map_mul]

end TraceCorrespondence

section RationalTrace

variable {G V : Type*} [Group G] [Fintype G] [AddCommGroup V] [Module ℚ V]
  [FiniteDimensional ℚ V] {ρ : Representation ℚ G V} {b : BilinForm ℚ V}

/-- `Sign_G(V, b)(1) = σ(U_*(V, λ))`: the value at `1` is the signature of the form underlying
`λ` after forgetting the action. -/
theorem ratEquivariantSignature_one_eq_forgetForm (hb : b.IsSymm) (hnd : b.Nondegenerate)
    (hinv : ∀ g v w, b (ρ g v) (ρ g w) = b v w) :
    ratEquivariantSignature ρ b 1 = ratSignature (forgetForm (hermForm ρ b)) := by
  rw [forgetForm_hermForm, ratEquivariantSignature_one hb hnd hinv]

omit [FiniteDimensional ℚ V] in
/-- The signature is insensitive to positive rescaling, e.g. a normalized trace `tr₁ / |G|`. -/
theorem ratSignature_smul {c : ℚ} (hc : 0 < c) (b : BilinForm ℚ V) :
    ratSignature (c • b) = ratSignature b := by
  have h : BilinForm.baseChange ℝ (c • b) = (c : ℝ) • BilinForm.baseChange ℝ b := by
    ext x y
    simp [Algebra.smul_def]
  rw [ratSignature, ratSignature, h, signature_smul (by exact_mod_cast hc)]

end RationalTrace

section RationalLaws

open Representation

variable {G : Type*} [Group G]

open Classical in
/-- `Sign(α ⊗ τ) = Sign(α) · χ_τ` for `τ = ℝ[G/K]` with its standard form, `K` normal. -/
theorem equivariantSignature_tprod_perm [Finite G] {V : Type*} [AddCommGroup V] [Module ℝ V]
    [FiniteDimensional ℝ V] {ρ : Representation ℝ G V} {b : BilinForm ℝ V}
    (hb : IsInvariantForm ρ b) (K : Subgroup G) [K.Normal] [Fintype (G ⧸ K)] (g : G) :
    equivariantSignature (ρ.tprod (ofMulAction ℝ G (G ⧸ K))) (b.tmul (permForm ℝ (G ⧸ K))) g =
      equivariantSignature ρ b g * if g ∈ K then (K.index : ℂ) else 0 := by
  rw [equivariantSignature_tprod hb permForm_isSymm permForm_pos,
    trace_ofMulAction_quotient]
  split_ifs <;> simp

theorem bilin_baseChange_ext {M : Type*} [AddCommGroup M] [Module ℚ M]
    {B B' : BilinForm ℝ (ℝ ⊗[ℚ] M)}
    (h : ∀ v w, B (1 ⊗ₜ v) (1 ⊗ₜ w) = B' (1 ⊗ₜ v) (1 ⊗ₜ w)) : B = B' := by
  refine LinearMap.ext fun x => LinearMap.ext fun y => ?_
  induction x using TensorProduct.inductionOn with
  | add x x' hx hx' => simp only [map_add, LinearMap.add_apply, hx, hx']
  | tmul a v =>
    induction y using TensorProduct.inductionOn with
    | add y y' hy hy' => simp only [map_add, hy, hy']
    | tmul a' w =>
      rw [← mul_one a, ← smul_eq_mul, ← smul_tmul', ← mul_one a', ← smul_eq_mul, ← smul_tmul']
      simp only [map_smul, LinearMap.smul_apply, h]

theorem linearMap_baseChange_tmul_ext {M N P : Type*} [AddCommGroup M] [Module ℚ M]
    [AddCommGroup N] [Module ℚ N] [AddCommGroup P] [Module ℝ P]
    {f f' : (ℝ ⊗[ℚ] M) ⊗[ℝ] (ℝ ⊗[ℚ] N) →ₗ[ℝ] P}
    (h : ∀ m n, f ((1 ⊗ₜ m) ⊗ₜ (1 ⊗ₜ n)) = f' ((1 ⊗ₜ m) ⊗ₜ (1 ⊗ₜ n))) : f = f' := by
  refine TensorProduct.ext' fun x y => ?_
  induction x using TensorProduct.inductionOn with
  | add x x' hx hx' => simp only [add_tmul, map_add, hx, hx']
  | tmul a m =>
    induction y using TensorProduct.inductionOn with
    | add y y' hy hy' => simp only [tmul_add, map_add, hy, hy']
    | tmul a' n =>
      have e₁ : (a ⊗ₜ[ℚ] m : ℝ ⊗[ℚ] M) = a • (1 ⊗ₜ m) := by rw [smul_tmul', smul_eq_mul, mul_one]
      have e₂ : (a' ⊗ₜ[ℚ] n : ℝ ⊗[ℚ] N) = a' • (1 ⊗ₜ n) := by
        rw [smul_tmul', smul_eq_mul, mul_one]
      rw [e₁, e₂, smul_tmul_smul, map_smul, map_smul, h]

theorem bilin_baseChange_tmul_ext {M N : Type*} [AddCommGroup M] [Module ℚ M]
    [AddCommGroup N] [Module ℚ N] {B B' : BilinForm ℝ ((ℝ ⊗[ℚ] M) ⊗[ℝ] (ℝ ⊗[ℚ] N))}
    (h : ∀ m n m' n', B ((1 ⊗ₜ m) ⊗ₜ (1 ⊗ₜ n)) ((1 ⊗ₜ m') ⊗ₜ (1 ⊗ₜ n')) =
      B' ((1 ⊗ₜ m) ⊗ₜ (1 ⊗ₜ n)) ((1 ⊗ₜ m') ⊗ₜ (1 ⊗ₜ n'))) : B = B' :=
  linearMap_baseChange_tmul_ext fun m n => linearMap_baseChange_tmul_ext fun m' n' => h m n m' n'

variable {V V₁ V₂ W : Type*} [AddCommGroup V] [Module ℚ V] [FiniteDimensional ℚ V]
  [AddCommGroup V₁] [Module ℚ V₁] [FiniteDimensional ℚ V₁]
  [AddCommGroup V₂] [Module ℚ V₂] [FiniteDimensional ℚ V₂]
  [AddCommGroup W] [Module ℚ W] [FiniteDimensional ℚ W]
  {ρ : Representation ℚ G V} {ρ₁ : Representation ℚ G V₁} {ρ₂ : Representation ℚ G V₂}
  {σ : Representation ℚ G W} {b : BilinForm ℚ V} {b₁ : BilinForm ℚ V₁} {b₂ : BilinForm ℚ V₂}
  {c : BilinForm ℚ W}

theorem IsInvariantForm.baseChange (hb : IsInvariantForm ρ b) :
    IsInvariantForm (realRep ρ) (BilinForm.baseChange ℝ b) :=
  ⟨isSymm_baseChange_real hb.isSymm, nondegenerate_baseChange_real hb.nondegenerate,
    baseChange_invariant hb.map_map⟩

omit [FiniteDimensional ℚ W] in
theorem baseChange_neg (c : BilinForm ℚ W) :
    BilinForm.baseChange ℝ (-c) = -BilinForm.baseChange ℝ c :=
  bilin_baseChange_ext fun v w => by simp

/-- A positive definite rational form stays positive definite over `ℝ`. -/
theorem posDef_baseChange (hc : c.IsSymm) (hpos : ∀ w, w ≠ 0 → 0 < c w w) (x : ℝ ⊗[ℚ] W)
    (hx : x ≠ 0) : 0 < BilinForm.baseChange ℝ c x x := by
  obtain ⟨e, he, hpe⟩ := exists_basis_isOrthoᵢ_pos hc hpos
  refine posDef_of_basis (Algebra.TensorProduct.basis ℝ e) (fun i j hij => ?_) (fun i => ?_) x hx
  · change BilinForm.baseChange ℝ c (Algebra.TensorProduct.basis ℝ e i)
      (Algebra.TensorProduct.basis ℝ e j) = 0
    simp [Algebra.TensorProduct.basis_apply, show c (e i) (e j) = 0 from he hij]
  · simpa [Algebra.TensorProduct.basis_apply] using hpe i

theorem ratEquivariantSignature_neg [Finite G] (hb : IsInvariantForm ρ b) :
    ratEquivariantSignature ρ (-b) = -ratEquivariantSignature ρ b := by
  rw [ratEquivariantSignature, baseChange_neg, equivariantSignature_neg hb.baseChange]
  rfl

/-- Additivity of the rational `Sign_G` under orthogonal sums. -/
theorem ratEquivariantSignature_orthSum [Finite G] (hb₁ : IsInvariantForm ρ₁ b₁)
    (hb₂ : IsInvariantForm ρ₂ b₂) :
    ratEquivariantSignature (ρ₁.prod ρ₂) (orthSum b₁ b₂) =
      ratEquivariantSignature ρ₁ b₁ + ratEquivariantSignature ρ₂ b₂ := by
  rw [ratEquivariantSignature, ratEquivariantSignature, ratEquivariantSignature,
    ← equivariantSignature_orthSum hb₁.baseChange hb₂.baseChange]
  refine (equivariantSignature_congr (hb₁.orthSum hb₂).baseChange
    (prodRight ℚ ℝ ℝ V₁ V₂) (fun g x => ?_) fun x y => ?_).symm
  · induction x using TensorProduct.inductionOn with
    | add x x' hx hx' => simp only [map_add, hx, hx']
    | tmul a v => simp
  · have h : (orthSum (BilinForm.baseChange ℝ b₁) (BilinForm.baseChange ℝ b₂)).compl₁₂
        (prodRight ℚ ℝ ℝ V₁ V₂).toLinearMap (prodRight ℚ ℝ ℝ V₁ V₂).toLinearMap =
        BilinForm.baseChange ℝ (orthSum b₁ b₂) :=
      bilin_baseChange_ext fun v w => by simp [add_smul]
    exact LinearMap.congr_fun₂ h x y

/-- The rational `Sign_G` vanishes on metabolic forms. -/
theorem ratEquivariantSignature_eq_zero_of_isotropic [Finite G] (hb : IsInvariantForm ρ b)
    {L : Submodule ℚ V} (hL : ∀ g, L ≤ L.comap (ρ g)) (hiso : ∀ v ∈ L, ∀ w ∈ L, b v w = 0)
    (hdim : 2 * finrank ℚ L = finrank ℚ V) : ratEquivariantSignature ρ b = 0 := by
  let ι := L.subtype.baseChange ℝ
  have hι : Function.Injective ι := by
    have := Module.Flat.lTensor_preserves_injective_linearMap (M := ℝ) L.subtype
      L.injective_subtype
    rwa [← LinearMap.baseChange_eq_lTensor] at this
  have hinv : ∀ g, LinearMap.range ι ≤ (LinearMap.range ι).comap (realRep ρ g) := by
    rintro g _ ⟨x, rfl⟩
    refine ⟨((ρ g).restrict (hL g)).baseChange ℝ x, ?_⟩
    induction x using TensorProduct.inductionOn with
    | add x x' hx hx' => simp only [map_add, hx, hx']
    | tmul a v => simp [ι]
  have hzero : (BilinForm.baseChange ℝ b).compl₁₂ ι ι = 0 :=
    bilin_baseChange_ext fun v w => by simp [ι, hiso _ v.2 _ w.2]
  refine equivariantSignature_eq_zero_of_isotropic hb.baseChange hinv ?_ ?_
  · rintro _ ⟨x, rfl⟩ _ ⟨y, rfl⟩
    exact LinearMap.congr_fun₂ hzero x y
  · rw [LinearMap.finrank_range_of_inj hι, Module.finrank_baseChange, Module.finrank_baseChange,
      hdim]

/-- Witt invariance of the rational `Sign_G`. -/
theorem ratEquivariantSignature_eq_of_isotropic_orthSum_neg [Finite G]
    (hb₁ : IsInvariantForm ρ₁ b₁) (hb₂ : IsInvariantForm ρ₂ b₂) {L : Submodule ℚ (V₁ × V₂)}
    (hL : ∀ g, L ≤ L.comap (ρ₁.prod ρ₂ g))
    (hiso : ∀ v ∈ L, ∀ w ∈ L, orthSum b₁ (-b₂) v w = 0)
    (hdim : 2 * finrank ℚ L = finrank ℚ V₁ + finrank ℚ V₂) :
    ratEquivariantSignature ρ₁ b₁ = ratEquivariantSignature ρ₂ b₂ := by
  have h := ratEquivariantSignature_eq_zero_of_isotropic (hb₁.orthSum hb₂.neg) hL hiso
    (by rw [Module.finrank_prod]; exact hdim)
  rw [ratEquivariantSignature_orthSum hb₁ hb₂.neg, ratEquivariantSignature_neg hb₂] at h
  exact sub_eq_zero.mp (by simpa [sub_eq_add_neg] using h)

/-- Tensoring with a positive definite rational form `(W, c)` multiplies the rational `Sign_G`
by `χ_W`. -/
theorem ratEquivariantSignature_tprod [Finite G] (hb : IsInvariantForm ρ b) (hc : c.IsSymm)
    (hcpos : ∀ w, w ≠ 0 → 0 < c w w) (g : G) :
    ratEquivariantSignature (ρ.tprod σ) (b.tmul c) g =
      ratEquivariantSignature ρ b g * (LinearMap.trace ℚ W (σ g) : ℂ) := by
  obtain ⟨J, hJ⟩ := hb.baseChange.exists_isSignatureInvolution
  have hcℝ := isSymm_baseChange_real hc
  have hJ' := hJ.map_id (σ := realRep σ) hb.baseChange.isSymm hcℝ (posDef_baseChange hc hcpos)
  set e := (TensorProduct.AlgebraTensorModule.distribBaseChange ℚ ℝ V W).symm
  have he : ∀ a a' v w, e ((a ⊗ₜ v) ⊗ₜ (a' ⊗ₜ w)) = (a' * a) ⊗ₜ (v ⊗ₜ w) := fun a a' v w => by
    simp [e, TensorProduct.AlgebraTensorModule.distribBaseChange, smul_tmul', smul_eq_mul]
  rw [ratEquivariantSignature, hJ'.equivariantSignature_congr e (fun g x => ?_) fun x y => ?_,
    equivariantSignature_tprod hb.baseChange hcℝ (posDef_baseChange hc hcpos), realRep_apply,
    LinearMap.trace_baseChange, ratEquivariantSignature]
  · rfl
  · have h : e.toLinearMap ∘ₗ ((realRep ρ).tprod (realRep σ)) g =
        realRep (ρ.tprod σ) g ∘ₗ e.toLinearMap :=
      linearMap_baseChange_tmul_ext fun v w => by simp [he]
    exact LinearMap.congr_fun h x
  · have h : (BilinForm.baseChange ℝ (b.tmul c)).compl₁₂ e.toLinearMap e.toLinearMap =
        (BilinForm.baseChange ℝ b).tmul (BilinForm.baseChange ℝ c) :=
      bilin_baseChange_tmul_ext fun v w v' w' => by simp [he, mul_comm]
    exact LinearMap.congr_fun₂ h x y

open Classical in
/-- Manuscript §3/§6: `Sign(α ⊗ τ) = Sign(α) · χ_τ` for `τ = ℚ[G/K]` with its orthonormal form
and `K` normal, where `χ_τ(g) = [G : K]` for `g ∈ K` and `0` otherwise. -/
theorem ratEquivariantSignature_tprod_perm [Finite G] (hb : IsInvariantForm ρ b) (K : Subgroup G)
    [K.Normal] [Fintype (G ⧸ K)] (g : G) :
    ratEquivariantSignature (ρ.tprod (ofMulAction ℚ G (G ⧸ K))) (b.tmul (permForm ℚ (G ⧸ K))) g =
      ratEquivariantSignature ρ b g * if g ∈ K then (K.index : ℂ) else 0 := by
  rw [ratEquivariantSignature_tprod hb permForm_isSymm permForm_pos,
    trace_ofMulAction_quotient]
  split_ifs <;> simp

/-- Theorem 6.3 at the level of rational characters: if `(p - χ_τ) ^ s · Sign_G(V, b) = 0`
for `τ = ℚ[G/K]`, `K` normal, `|G| = p ^ (k + 1)` and `g ∉ K`, then `Sign_G(V, b)(g) = 0` and
`p ∣ σ(V, b)`. -/
theorem prime_dvd_ratSignature_of_annihilation [Fintype G] (hb : IsInvariantForm ρ b)
    {p k s : ℕ} (hp : p.Prime) (hG : Fintype.card G = p ^ (k + 1)) {K : Subgroup G} [K.Normal]
    [Fintype (G ⧸ K)] {g : G} (hg : g ∉ K)
    (h : ∀ x, ((p : ℂ) - (LinearMap.trace ℚ _ (ofMulAction ℚ G (G ⧸ K) x) : ℂ)) ^ s *
      ratEquivariantSignature ρ b x = 0) :
    ratEquivariantSignature ρ b g = 0 ∧ (p : ℤ) ∣ ratSignature b := by
  have hg' := h g
  rw [trace_ofMulAction_quotient, ite_eq_right hg, Rat.cast_zero, sub_zero] at hg'
  have h0 := character_vanishes_of_prime_power_annihilation p s hp _ hg'
  exact ⟨h0, prime_dvd_ratSignature hb.isSymm hb.nondegenerate hb.map_map hp hG h0⟩

end RationalLaws

end HSFormal

end
end

end _Consolidated_006

-- Source: HSFormal.SpherePinch
section _Consolidated_007

@[expose] public section

/-!
# The oriented pinch and the round target sphere (Section 7, L492–524)

The target sphere `Sⁿ` of Section 7 is the one-point compactification `OnePoint ℝⁿ` of
coordinate space.

* `HSFormal.pinch ρ`: the oriented pinch `s_ρ : ℝⁿ → Sⁿ`, `v ↦ v / (ρ - ‖v‖)` on `B(0,ρ)` and `∞`
  outside (L492). It is continuous, and a homeomorphism of `B(0,ρ)` onto `Sⁿ ∖ {∞}`
  (`HSFormal.pinchBallHomeomorph`).
* `HSFormal.pinchMap`: its extension `Sⁿ → Sⁿ` by `∞ ↦ ∞`, and `HSFormal.pinchHomotopy`, an
  explicit homotopy rel `∞` from the identity of `Sⁿ` to it (so the pinch has degree one).
* `HSFormal.roundSphere`: stereographic identification of `Sⁿ` with the unit sphere of `ℝⁿ⁺¹`;
  `HSFormal.roundDist` is the induced round (chordal) metric, for which `s_ρ(0)` and `∞` are
  antipodal at distance `2` (L519).
* `HSFormal.SphereSelfMapSurjective`: the classical non-contractibility of spheres, isolated as an
  explicit hypothesis (degree theory is not available in mathlib).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Filter Metric Module OnePoint
open Topology
open scoped unitInterval

namespace HSFormal

section DivOrInfty

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- `a / d` in the one-point compactification, and `∞` when `d ≤ 0`. -/
def divOrInfty (d : ℝ) (a : E) : OnePoint E :=
  if 0 < d then ((d⁻¹ • a : E) : OnePoint E) else ∞

theorem divOrInfty_of_pos {d : ℝ} (hd : 0 < d) (a : E) :
    divOrInfty d a = ((d⁻¹ • a : E) : OnePoint E) := ite_eq_left hd

theorem divOrInfty_of_nonpos {d : ℝ} (hd : d ≤ 0) (a : E) : divOrInfty d a = ∞ :=
  ite_eq_right hd.not_gt

theorem divOrInfty_eq_infty_iff {d : ℝ} {a : E} : divOrInfty d a = ∞ ↔ d ≤ 0 := by
  rcases lt_or_ge 0 d with hd | hd
  · simp [divOrInfty_of_pos hd, hd.not_ge]
  · simp [divOrInfty_of_nonpos hd, hd]

omit [NormedSpace ℝ E] in
/-- Every neighbourhood of `∞` contains all points of sufficiently large norm. -/
theorem exists_forall_norm_gt_mem {s : Set (OnePoint E)} (hs : s ∈ 𝓝 (∞ : OnePoint E)) :
    ∃ R : ℝ, ∀ w : E, R < ‖w‖ → (w : OnePoint E) ∈ s := by
  obtain ⟨L, ⟨-, hL⟩, hLs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hs
  obtain ⟨R, hR⟩ := hL.isBounded.subset_closedBall 0
  refine ⟨R, fun w hw => hLs (Or.inl ⟨w, fun hwL => ?_, rfl⟩)⟩
  have := mem_closedBall_zero_iff.1 (hR hwL)
  linarith

theorem continuous_divOrInfty {X : Type*} [TopologicalSpace X] {d : X → ℝ} {a : X → E}
    (hd : Continuous d) (ha : Continuous a) (h : ∀ x, d x ≤ 0 → a x ≠ 0) :
    Continuous fun x => divOrInfty (d x) (a x) := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  rcases lt_or_ge 0 (d x) with hx | hx
  · have hev : (fun y => (((d y)⁻¹ • a y : E) : OnePoint E)) =ᶠ[𝓝 x]
        fun y => divOrInfty (d y) (a y) := by
      filter_upwards [hd.continuousAt.eventually (lt_mem_nhds hx)] with y hy
      rw [divOrInfty_of_pos hy]
    exact (OnePoint.continuous_coe.continuousAt.comp
      ((hd.continuousAt.inv₀ hx.ne').smul ha.continuousAt)).congr hev
  · have hax : 0 < ‖a x‖ := norm_pos_iff.2 (h x hx)
    show Tendsto _ (𝓝 x) (𝓝 (divOrInfty (d x) (a x)))
    rw [divOrInfty_of_nonpos hx]
    intro s hs
    rw [Filter.mem_map]
    obtain ⟨R, hR⟩ := exists_forall_norm_gt_mem hs
    set δ := ‖a x‖ / (2 * (|R| + 1)) with hδdef
    have hδ : 0 < δ := by positivity
    have hδR : (|R| + 1) * δ = ‖a x‖ / 2 := by
      rw [hδdef]
      field_simp
    have h1 : ∀ᶠ y in 𝓝 x, ‖a x‖ / 2 < ‖a y‖ :=
      (continuous_norm.comp ha).continuousAt.eventually (lt_mem_nhds (half_lt_self hax))
    have h2 : ∀ᶠ y in 𝓝 x, d y < δ := hd.continuousAt.eventually (gt_mem_nhds (by linarith))
    filter_upwards [h1, h2] with y hy1 hy2
    rcases le_or_gt (d y) 0 with hy | hy
    · rw [mem_preimage, divOrInfty_of_nonpos hy]
      exact mem_of_mem_nhds hs
    · rw [mem_preimage, divOrInfty_of_pos hy]
      apply hR
      rw [norm_smul, norm_inv, Real.norm_of_nonneg hy.le, inv_mul_eq_div, lt_div_iff₀ hy]
      calc R * d y ≤ |R| * d y := mul_le_mul_of_nonneg_right (le_abs_self R) hy.le
        _ ≤ |R| * δ := mul_le_mul_of_nonneg_left hy2.le (abs_nonneg R)
        _ < (|R| + 1) * δ := by nlinarith
        _ < ‖a y‖ := by rw [hδR]; exact hy1

end DivOrInfty

section Extension

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A continuous family `g : X × Y → OnePoint Z` that tends to `∞` off compact subsets of `Y`,
uniformly in `X`, extends continuously to `X × OnePoint Y` by `∞` at `∞`. -/
theorem continuous_elim_prod {g : X × Y → OnePoint Z} (hg : Continuous g)
    (hinf : ∀ s ∈ 𝓝 (∞ : OnePoint Z), ∃ K : Set Y, IsClosed K ∧ IsCompact K ∧
      ∀ x, ∀ y ∉ K, g (x, y) ∈ s) :
    Continuous fun q : X × OnePoint Y => q.2.elim ∞ fun y => g (q.1, y) := by
  refine continuous_iff_continuousAt.2 fun ⟨x, z⟩ => ?_
  induction z using OnePoint.rec with
  | infty =>
    intro s hs
    obtain ⟨K, hKc, hKk, hK⟩ := hinf s hs
    have hU : (univ : Set X) ×ˢ (((↑) '' K)ᶜ : Set (OnePoint Y)) ∈ 𝓝 (x, (∞ : OnePoint Y)) :=
      prod_mem_nhds univ_mem
        ((isOpen_compl_image_coe.2 ⟨hKc, hKk⟩).mem_nhds infty_notMem_image_coe)
    rw [Filter.mem_map]
    filter_upwards [hU] with q hq
    obtain ⟨x', z'⟩ := q
    induction z' using OnePoint.rec with
    | infty => exact mem_preimage.2 (mem_of_mem_nhds hs)
    | coe y => exact hK x' y fun hy => hq.2 ⟨y, hy, rfl⟩
  | coe y =>
    have hι : IsOpenEmbedding (Prod.map (id : X → X) ((↑) : Y → OnePoint Y)) :=
      IsOpenEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe
    exact (hι.continuousAt_iff (g := fun q : X × OnePoint Y => q.2.elim ∞ fun y => g (q.1, y))
      (x := (x, y))).1 hg.continuousAt

/-- One-variable version of `HSFormal.continuous_elim_prod`. -/
theorem continuous_elim {g : Y → OnePoint Z} (hg : Continuous g)
    (hinf : ∀ s ∈ 𝓝 (∞ : OnePoint Z), ∃ K : Set Y, IsClosed K ∧ IsCompact K ∧
      ∀ y ∉ K, g y ∈ s) :
    Continuous fun z : OnePoint Y => z.elim ∞ g :=
  (continuous_elim_prod (X := Unit) (g := fun q => g q.2) (hg.comp continuous_snd)
    fun s hs => (hinf s hs).imp fun _ hK => ⟨hK.1, hK.2.1, fun _ y hy => hK.2.2 y hy⟩).comp
    (continuous_const.prodMk continuous_id : Continuous fun z : OnePoint Y => ((), z))

end Extension

section Pinch

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The oriented pinch `s_ρ` (L492): `v ↦ v / (ρ - ‖v‖)` on `B(0,ρ)`, and `∞` outside. -/
def pinch (ρ : ℝ) (v : E) : OnePoint E := divOrInfty (ρ - ‖v‖) v

theorem pinch_eq_infty_iff {ρ : ℝ} {v : E} : pinch ρ v = ∞ ↔ ρ ≤ ‖v‖ := by
  rw [pinch, divOrInfty_eq_infty_iff, sub_nonpos]

theorem pinch_of_le {ρ : ℝ} {v : E} (h : ρ ≤ ‖v‖) : pinch ρ v = ∞ := pinch_eq_infty_iff.2 h

theorem pinch_of_lt {ρ : ℝ} {v : E} (h : ‖v‖ < ρ) :
    pinch ρ v = (((ρ - ‖v‖)⁻¹ • v : E) : OnePoint E) :=
  divOrInfty_of_pos (sub_pos.2 h) v

theorem pinch_zero {ρ : ℝ} (hρ : 0 < ρ) : pinch ρ (0 : E) = ((0 : E) : OnePoint E) := by
  rw [pinch_of_lt (by simpa using hρ), smul_zero]

theorem continuous_pinch {ρ : ℝ} (hρ : 0 < ρ) : Continuous (pinch (E := E) ρ) :=
  continuous_divOrInfty (continuous_const.sub continuous_norm) continuous_id fun v hv h0 => by
    simp only [h0, norm_zero, sub_zero] at hv
    linarith

/-- The inverse `w ↦ ρ w / (1 + ‖w‖)` of the pinch on `B(0,ρ)`. -/
def pinchBallInv {ρ : ℝ} (hρ : 0 < ρ) (w : E) : ball (0 : E) ρ :=
  ⟨(ρ / (1 + ‖w‖)) • w, by
    have h1 : 0 < 1 + ‖w‖ := by positivity
    rw [mem_ball_zero_iff, norm_smul, Real.norm_of_nonneg (div_pos hρ h1).le, div_mul_eq_mul_div,
      div_lt_iff₀ h1]
    nlinarith [norm_nonneg w]⟩

theorem pinchBallInv_left {ρ : ℝ} (hρ : 0 < ρ) (v : ball (0 : E) ρ) :
    pinchBallInv hρ ((ρ - ‖(v : E)‖)⁻¹ • (v : E)) = v := by
  obtain ⟨v, hv⟩ := v
  have hpos : 0 < ρ - ‖v‖ := sub_pos.2 (mem_ball_zero_iff.1 hv)
  apply Subtype.ext
  simp only [pinchBallInv]
  rw [norm_smul, norm_inv, Real.norm_of_nonneg hpos.le, smul_smul]
  convert one_smul ℝ v using 2
  field_simp
  ring

theorem pinchBallInv_right {ρ : ℝ} (hρ : 0 < ρ) (w : E) :
    (ρ - ‖(pinchBallInv hρ w : E)‖)⁻¹ • (pinchBallInv hρ w : E) = w := by
  have hpos : 0 < 1 + ‖w‖ := by positivity
  simp only [pinchBallInv]
  rw [norm_smul, Real.norm_of_nonneg (div_pos hρ hpos).le, smul_smul]
  convert one_smul ℝ w using 2
  field_simp
  ring

/-- `s_ρ` is a homeomorphism of `B(0,ρ)` onto `ℝⁿ = Sⁿ ∖ {∞}`, with inverse `w ↦ ρ w / (1 + ‖w‖)`. -/
def pinchBallHomeomorph {ρ : ℝ} (hρ : 0 < ρ) : ball (0 : E) ρ ≃ₜ E where
  toFun v := (ρ - ‖(v : E)‖)⁻¹ • (v : E)
  invFun := pinchBallInv hρ
  left_inv := pinchBallInv_left hρ
  right_inv := pinchBallInv_right hρ
  continuous_toFun := by
    refine Continuous.smul ?_ continuous_subtypeVal
    exact (continuous_const.sub (continuous_norm.comp continuous_subtypeVal)).inv₀ fun v =>
      (sub_pos.2 (mem_ball_zero_iff.1 v.2)).ne'
  continuous_invFun :=
    ((continuous_const.div (continuous_const.add continuous_norm) fun w =>
      (add_pos_of_pos_of_nonneg one_pos (norm_nonneg w)).ne').smul continuous_id).subtype_mk _

theorem pinch_coe_ball {ρ : ℝ} (hρ : 0 < ρ) (v : ball (0 : E) ρ) :
    pinch ρ (v : E) = ((pinchBallHomeomorph hρ v : E) : OnePoint E) :=
  pinch_of_lt (mem_ball_zero_iff.1 v.2)

/-- The scaling family `v ↦ v / (1 - t (1 - ρ + ‖v‖))`, from the identity (`t = 0`) to `s_ρ`. -/
def pinchHomotopyFun (ρ : ℝ) (q : I × E) : OnePoint E :=
  divOrInfty (1 - (q.1 : ℝ) * (1 - ρ + ‖q.2‖)) q.2

theorem continuous_pinchHomotopyFun {ρ : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) :
    Continuous (pinchHomotopyFun (E := E) ρ) := by
  refine continuous_divOrInfty (continuous_const.sub ((continuous_subtypeVal.comp
    continuous_fst).mul (continuous_const.add (continuous_norm.comp continuous_snd))))
    continuous_snd fun q hq h0 => ?_
  rw [h0, norm_zero, add_zero] at hq
  nlinarith [q.1.2.1, q.1.2.2]

variable [ProperSpace E]

/-- The pinch on the compactified coordinate space, `∞ ↦ ∞`. -/
def pinchMap {ρ : ℝ} (hρ : 0 < ρ) : C(OnePoint E, OnePoint E) where
  toFun z := z.elim ∞ (pinch ρ)
  continuous_toFun := continuous_elim (continuous_pinch hρ) fun s hs =>
    ⟨closedBall 0 ρ, isClosed_closedBall, isCompact_closedBall 0 ρ, fun y hy => by
      rw [pinch_of_le (by simpa using (not_le.1 fun h => hy (mem_closedBall_zero_iff.2 h)).le)]
      exact mem_of_mem_nhds hs⟩

@[simp]
theorem pinchMap_infty {ρ : ℝ} (hρ : 0 < ρ) : pinchMap (E := E) hρ ∞ = ∞ := rfl

@[simp]
theorem pinchMap_coe {ρ : ℝ} (hρ : 0 < ρ) (v : E) : pinchMap hρ (v : OnePoint E) = pinch ρ v :=
  rfl

/-- The pinch is homotopic rel `∞` to the identity of `Sⁿ`; in particular it has degree one. -/
def pinchHomotopy {ρ : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) :
    (ContinuousMap.id (OnePoint E)).HomotopyRel (pinchMap hρ) {∞} where
  toFun q := q.2.elim ∞ fun v => pinchHomotopyFun ρ (q.1, v)
  continuous_toFun := by
    refine continuous_elim_prod (continuous_pinchHomotopyFun hρ hρ1) fun s hs => ?_
    obtain ⟨R, hR⟩ := exists_forall_norm_gt_mem hs
    refine ⟨closedBall 0 R, isClosed_closedBall, isCompact_closedBall 0 R, fun t v hv => ?_⟩
    have hvR : R < ‖v‖ := by simpa using hv
    rcases le_or_gt (1 - (t : ℝ) * (1 - ρ + ‖v‖)) 0 with hd | hd
    · rw [pinchHomotopyFun, divOrInfty_of_nonpos hd]
      exact mem_of_mem_nhds hs
    · rw [pinchHomotopyFun, divOrInfty_of_pos hd]
      apply hR
      have hd1 : 1 - (t : ℝ) * (1 - ρ + ‖v‖) ≤ 1 := by
        nlinarith [t.2.1, norm_nonneg v]
      rw [norm_smul, norm_inv, Real.norm_of_nonneg hd.le, inv_mul_eq_div]
      exact hvR.trans_le (le_div_self (norm_nonneg v) hd hd1)
  map_zero_left z := by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v => simp [pinchHomotopyFun, divOrInfty_of_pos one_pos]
  map_one_left z := by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v =>
      show divOrInfty (1 - ((1 : I) : ℝ) * (1 - ρ + ‖v‖)) v = pinch ρ v
      rw [Set.Icc.coe_one, pinch]
      congr 1
      ring
  prop' t z hz := by
    rw [mem_singleton_iff] at hz
    subst hz
    rfl

theorem pinchMap_homotopicRel_id {ρ : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) :
    (pinchMap (E := E) hρ).HomotopicRel (ContinuousMap.id _) {∞} :=
  ⟨(pinchHomotopy hρ hρ1).symm⟩

end Pinch

section RoundSphere

/-- The north pole of the unit sphere in `ℝⁿ⁺¹`. -/
def northPole (n : ℕ) : EuclideanSpace ℝ (Fin (n + 1)) := EuclideanSpace.single 0 1

theorem norm_northPole (n : ℕ) : ‖northPole n‖ = 1 := by simp [northPole]

/-- A linear identification of `ℝⁿ` with the equatorial hyperplane. -/
def hyperplaneEquiv (n : ℕ) :
    EuclideanSpace ℝ (Fin n) ≃L[ℝ] (ℝ ∙ northPole n)ᗮ :=
  haveI : Fact (finrank ℝ (EuclideanSpace ℝ (Fin (n + 1))) = n + 1) := ⟨by simp⟩
  (FiniteDimensional.nonempty_continuousLinearEquiv_of_finrank_eq (by
    rw [Submodule.finrank_orthogonal_span_singleton (n := n) (by
      intro h; have := norm_northPole n; rw [h, norm_zero] at this; exact zero_ne_one this)]
    simp)).some

/-- The stereographic identification of `Sⁿ = OnePoint ℝⁿ` with the round unit sphere of `ℝⁿ⁺¹`;
`∞` goes to the north pole and `0` to the south pole. -/
def roundSphere (n : ℕ) :
    OnePoint (EuclideanSpace ℝ (Fin n)) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 :=
  (hyperplaneEquiv n).toHomeomorph.onePointCongr.trans
    (onePointHyperplaneHomeoUnitSphere (norm_northPole n))

theorem roundSphere_infty (n : ℕ) :
    (roundSphere n ∞ : EuclideanSpace ℝ (Fin (n + 1))) = northPole n := rfl

theorem roundSphere_zero (n : ℕ) :
    (roundSphere n ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))) :
      EuclideanSpace ℝ (Fin (n + 1))) = -northPole n := by
  have h1 : roundSphere n ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))) =
      stereoInvFun (norm_northPole n) (hyperplaneEquiv n 0) := rfl
  rw [h1, map_zero, stereoInvFun_apply]
  norm_num [smul_smul]

/-- The round (chordal) metric on `Sⁿ`, transported from the unit sphere of `ℝⁿ⁺¹`. -/
def roundDist {n : ℕ} (z z' : OnePoint (EuclideanSpace ℝ (Fin n))) : ℝ :=
  dist (roundSphere n z) (roundSphere n z')

theorem continuous_roundDist {n : ℕ} :
    Continuous fun q : OnePoint (EuclideanSpace ℝ (Fin n)) × OnePoint _ => roundDist q.1 q.2 :=
  ((roundSphere n).continuous.comp continuous_fst).dist
    ((roundSphere n).continuous.comp continuous_snd)

theorem continuous_roundDist_left {n : ℕ} (z₀ : OnePoint (EuclideanSpace ℝ (Fin n))) :
    Continuous fun z => roundDist z₀ z :=
  continuous_const.dist (roundSphere n).continuous

/-- `0` and `∞` are antipodal for the round metric. -/
theorem roundDist_zero_infty (n : ℕ) :
    roundDist ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))) ∞ = 2 := by
  rw [roundDist, Subtype.dist_eq, roundSphere_zero, roundSphere_infty, dist_eq_norm,
    ← neg_add', norm_neg, ← two_smul ℝ, norm_smul, norm_northPole]
  norm_num

end RoundSphere

/-- **Non-contractibility of spheres** (Brouwer; e.g. [Hat02, §2.2]): a continuous self-map of the
`n`-sphere `Sⁿ = OnePoint ℝⁿ` that is homotopic to the identity is surjective. (A non-surjective
map factors through `Sⁿ ∖ {pt} ≅ ℝⁿ`, hence is nullhomotopic, while the identity of `Sⁿ` is not:
`Hₙ(Sⁿ) ≠ 0` for `n ≥ 1`, and `S⁰` is disconnected.) This is the only consequence of the degree-one
statement of L500 used in Section 7; it is an explicit hypothesis, never an axiom. -/
def SphereSelfMapSurjective : Prop :=
  ∀ (n : ℕ) (g : C(OnePoint (EuclideanSpace ℝ (Fin n)), OnePoint (EuclideanSpace ℝ (Fin n)))),
    g.Homotopic (ContinuousMap.id _) → Function.Surjective g

end HSFormal

end
end

end _Consolidated_007

-- Source: HSFormal.SphereNonContractible
section _Consolidated_008

@[expose] public section

/-!
# Non-contractibility of spheres: discharging `SphereSelfMapSurjective`

This module proves `HSFormal.sphereSelfMapSurjective : HSFormal.SphereSelfMapSurjective`, the
classical fact that a continuous self-map of `Sⁿ = OnePoint ℝⁿ` homotopic to the identity is
surjective, from **Brouwer's fixed-point theorem** (`HSFormal.Brouwer.brouwer_fixed_point`, ported
in `HSFormal/Brouwer/` from harfe's MIT-licensed https://github.com/harfe/fixed-point-theorems-lean4,
commit `770940d`; it proves Brouwer for nonempty compact convex sets via a cubical Sperner lemma,
following Kuhn 1960; license text in `HSFormal/Brouwer/LICENSE`).

The argument is the textbook one, carried out on the round unit sphere `𝕊 ⊆ E` of a
finite-dimensional real normed space `E` (we take `E = ℝⁿ⁺¹` and transport along the stereographic
homeomorphism `HSFormal.roundSphere n : OnePoint ℝⁿ ≃ₜ 𝕊`); it is uniform in `n`, including `n = 0`.

* `HSFormal.no_retraction_closedBall_sphere`: there is no retraction of the closed unit ball onto
  the unit sphere (otherwise `y ↦ -r y` would be a fixed-point-free self-map of the ball).
* `HSFormal.false_of_homotopy_id_const_sphere`: the identity of `𝕊` is not homotopic to a
  constant map. A homotopy `F` from `id` to the constant map `q` factors through the quotient map
  `(t, x) ↦ (1 - t) • x` from `I × 𝕊` onto the closed ball, giving a retraction.
* `HSFormal.homotopic_const_of_not_mem_range`: a self-map of `𝕊` missing a point `p` is homotopic
  to the constant map `-p`, via `(t, x) ↦ normalize ((1 - t) • f x - t • p)`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Metric
open scoped unitInterval

namespace HSFormal

section RoundSphere

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- **No-retraction theorem**: the unit sphere of a finite-dimensional real normed space is not a
retract of the closed unit ball. -/
theorem no_retraction_closedBall_sphere [FiniteDimensional ℝ E]
    (r : C(closedBall (0 : E) 1, sphere (0 : E) 1))
    (hr : ∀ (x : E) (hx : x ∈ sphere (0 : E) 1), (r ⟨x, sphere_subset_closedBall hx⟩ : E) = x) :
    False := by
  let f : C(closedBall (0 : E) 1, closedBall (0 : E) 1) :=
    { toFun := fun y => ⟨-(r y : E), by
        rw [mem_closedBall_zero_iff, norm_neg, ← mem_closedBall_zero_iff]
        exact sphere_subset_closedBall (r y).2⟩
      continuous_toFun := by fun_prop }
  obtain ⟨y, hy⟩ := Brouwer.brouwer_fixed_point (closedBall (0 : E) 1) (convex_closedBall 0 1)
    (isCompact_closedBall 0 1) ⟨0, mem_closedBall_self zero_le_one⟩ f
  have hy' : -(r y : E) = y := congrArg Subtype.val hy
  have hys : (y : E) ∈ sphere (0 : E) 1 := by
    rw [mem_sphere_zero_iff_norm, ← hy', norm_neg, ← mem_sphere_zero_iff_norm]
    exact (r y).2
  have hry : (r y : E) = y := by
    have := hr y hys
    simpa using this
  rw [hry] at hy'
  have h0 : (y : E) = 0 := by
    have : (2 : ℝ) • (y : E) = 0 := by rw [two_smul]; nth_rewrite 1 [← hy']; exact neg_add_cancel _
    exact (smul_eq_zero.mp this).resolve_left two_ne_zero
  rw [mem_sphere_zero_iff_norm, h0, norm_zero] at hys
  exact zero_ne_one hys

/-- The identity of the unit sphere of a finite-dimensional real normed space is not homotopic to a
constant map. -/
theorem false_of_homotopy_id_const_sphere [FiniteDimensional ℝ E] (q : sphere (0 : E) 1)
    (F : ContinuousMap.Homotopy (ContinuousMap.id (sphere (0 : E) 1))
      (ContinuousMap.const (sphere (0 : E) 1) q)) : False := by
  classical
  -- the quotient map `(t, x) ↦ (1 - t) • x` from `I × 𝕊` onto the closed unit ball
  let Φ : I × sphere (0 : E) 1 → closedBall (0 : E) 1 := fun p =>
    ⟨(1 - (p.1 : ℝ)) • (p.2 : E), by
      rw [mem_closedBall_zero_iff, norm_smul, norm_eq_of_mem_sphere p.2, mul_one,
        Real.norm_of_nonneg (sub_nonneg.mpr p.1.2.2)]
      linarith [p.1.2.1]⟩
  have hΦc : Continuous Φ := by fun_prop
  have hΦs : Function.Surjective Φ := by
    rintro ⟨y, hy⟩
    by_cases h0 : y = 0
    · refine ⟨(1, q), ?_⟩
      ext1
      simp [Φ, h0]
    · have hn : 0 < ‖y‖ := norm_pos_iff.mpr h0
      have hle : ‖y‖ ≤ 1 := mem_closedBall_zero_iff.mp hy
      refine ⟨(⟨1 - ‖y‖, by constructor <;> linarith⟩,
        ⟨‖y‖⁻¹ • y, by
          rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn.ne']⟩),
        ?_⟩
      ext1
      simp only [Φ, sub_sub_cancel, smul_smul, mul_inv_cancel₀ hn.ne', one_smul]
  have hΦq : Topology.IsQuotientMap Φ :=
    IsClosedMap.isQuotientMap (hΦc.isClosedMap) hΦc hΦs
  -- the induced retraction
  let r : closedBall (0 : E) 1 → sphere (0 : E) 1 := fun y =>
    if h : (y : E) = 0 then q else
      F (⟨1 - ‖(y : E)‖, by
          have := mem_closedBall_zero_iff.mp y.2
          constructor <;> linarith [norm_nonneg (y : E)]⟩,
        ⟨‖(y : E)‖⁻¹ • (y : E), by
          rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
            inv_mul_cancel₀ (norm_pos_iff.mpr h).ne']⟩)
  have hrΦ : r ∘ Φ = F := by
    funext ⟨t, x⟩
    have hx : ‖(x : E)‖ = 1 := norm_eq_of_mem_sphere x
    by_cases ht : (t : ℝ) = 1
    · have ht' : t = 1 := Subtype.ext ht
      subst ht'
      have h0 : (Φ (1, x) : E) = 0 := by simp [Φ]
      simp only [Function.comp_apply, r, dite_eq_left h0]
      exact (F.apply_one x).symm
    · have hpos : 0 < 1 - (t : ℝ) := sub_pos.mpr (lt_of_le_of_ne t.2.2 ht)
      have hnorm : ‖(Φ (t, x) : E)‖ = 1 - (t : ℝ) := by
        simp only [Φ]
        rw [norm_smul, hx, mul_one, Real.norm_of_nonneg hpos.le]
      have h0 : (Φ (t, x) : E) ≠ 0 := by
        rw [← norm_pos_iff, hnorm]; exact hpos
      simp only [Function.comp_apply, r, dite_eq_right h0]
      congr 1
      ext1
      · simp [hnorm]
      · ext1
        simp only [hnorm]
        simp only [Φ, smul_smul, inv_mul_cancel₀ hpos.ne', one_smul]
  have hrc : Continuous r := by
    rw [hΦq.continuous_iff, hrΦ]
    exact F.continuous
  refine no_retraction_closedBall_sphere ⟨r, hrc⟩ fun x hx => ?_
  have hx1 : ‖x‖ = 1 := mem_sphere_zero_iff_norm.mp hx
  have h0 : x ≠ 0 := by rintro rfl; simp at hx1
  change ((r ⟨x, _⟩ : sphere (0 : E) 1) : E) = x
  simp only [r, dite_eq_right h0, hx1, sub_self, inv_one, one_smul]
  have : F ((0 : I), (⟨x, hx⟩ : sphere (0 : E) 1)) = ⟨x, hx⟩ := F.apply_zero _
  exact congrArg Subtype.val this

/-- A continuous self-map of the unit sphere missing the point `p` is homotopic to the constant map
at the antipode `-p`. -/
theorem homotopic_const_of_not_mem_range (f : C(sphere (0 : E) 1, sphere (0 : E) 1))
    (p : sphere (0 : E) 1) (hp : p ∉ range f) :
    f.Homotopic (ContinuousMap.const _ (-p)) := by
  have hne : ∀ (t : I) (x : sphere (0 : E) 1),
      (1 - (t : ℝ)) • (f x : E) - (t : ℝ) • (p : E) ≠ 0 := by
    intro t x h
    have hfx : ‖(f x : E)‖ = 1 := norm_eq_of_mem_sphere (f x)
    have hp1 : ‖(p : E)‖ = 1 := norm_eq_of_mem_sphere p
    have h1 : (1 - (t : ℝ)) • (f x : E) = (t : ℝ) • (p : E) := sub_eq_zero.mp h
    have h2 : 1 - (t : ℝ) = t := by
      have := congrArg norm h1
      rwa [norm_smul, norm_smul, hfx, hp1, mul_one, mul_one,
        Real.norm_of_nonneg (sub_nonneg.mpr t.2.2), Real.norm_of_nonneg t.2.1] at this
    have ht0 : (t : ℝ) ≠ 0 := by intro h0; rw [h0] at h2; norm_num at h2
    rw [h2] at h1
    exact hp ⟨x, Subtype.ext (smul_right_injective E ht0 h1)⟩
  refine ⟨{
    toFun := fun z => ⟨‖(1 - (z.1 : ℝ)) • (f z.2 : E) - (z.1 : ℝ) • (p : E)‖⁻¹ •
        ((1 - (z.1 : ℝ)) • (f z.2 : E) - (z.1 : ℝ) • (p : E)), by
      rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm,
        inv_mul_cancel₀ (norm_ne_zero_iff.mpr (hne z.1 z.2))]⟩
    continuous_toFun := by
      refine Continuous.subtype_mk ?_ _
      refine Continuous.smul ?_ (by fun_prop)
      exact Continuous.inv₀ (by fun_prop) fun z => norm_ne_zero_iff.mpr (hne z.1 z.2)
    map_zero_left := fun x => by
      ext1
      simp [norm_eq_of_mem_sphere (f x)]
    map_one_left := fun x => by
      ext1
      simp [norm_eq_of_mem_sphere p] }⟩

end RoundSphere

/-- **Non-contractibility of spheres**: a continuous self-map of `Sⁿ = OnePoint ℝⁿ` homotopic to the
identity is surjective. This discharges the explicit hypothesis `HSFormal.SphereSelfMapSurjective`
of Section 7 (via Brouwer's fixed-point theorem). -/
theorem sphereSelfMapSurjective : SphereSelfMapSurjective := by
  intro n g hg p
  by_contra hp
  set e := roundSphere n
  let eC : C(OnePoint (EuclideanSpace ℝ (Fin n)), sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) :=
    ⟨e, e.continuous⟩
  let eS : C(sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1, OnePoint (EuclideanSpace ℝ (Fin n))) :=
    ⟨e.symm, e.symm.continuous⟩
  let f : C(sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1,
      sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1) := eC.comp (g.comp eS)
  have hf : f.Homotopic (ContinuousMap.id _) := by
    have h := (ContinuousMap.Homotopic.refl eC).comp (hg.comp (ContinuousMap.Homotopic.refl eS))
    convert h using 1
    ext1 x
    simp [eC, eS]
  have hmiss : e p ∉ range f := by
    rintro ⟨x, hx⟩
    refine hp ⟨e.symm x, ?_⟩
    have : e (g (e.symm x)) = e p := hx
    exact e.injective this
  have hconst := (hf.symm.trans (homotopic_const_of_not_mem_range f (e p) hmiss))
  exact false_of_homotopy_id_const_sphere _ hconst.some

end HSFormal

end
end

end _Consolidated_008

-- Source: HSFormal.Statement
section _Consolidated_009

@[expose] public section

/-!
# The Hilbert–Smith statement and the external inputs of Section 12

This file fixes the precise `Prop`-valued statements used at the top of the formalization of
`fullHS_final.md`.

* `HSFormal.HilbertSmith` and `HSFormal.HilbertSmithWithBoundary` are the consequence stated in
  Section 1 (L21) for manifolds without, respectively with, boundary.
* `HSFormal.PadicExclusion` and `HSFormal.PadicExclusionWithBoundary` are the proposed p-adic
  exclusion (L21).
* `HSFormal.NSSIsLie`, `HSFormal.CompactNonLieContainsPadic` and `HSFormal.UniformNewman` are the
  published transformation-group inputs of Section 1, item 4 (L37), each stated within (and if
  anything inside) its published range. They are used as explicit hypotheses, never as axioms.

Conventions (L15): actions are jointly continuous (`ContinuousSMul`/`ContinuousVAdd`), effective
means faithful (`FaithfulSMul`/`FaithfulVAdd`), and manifolds are Hausdorff, second countable,
connected and finite-dimensional. A topological manifold of dimension `n` without boundary is a
`ChartedSpace (EuclideanSpace ℝ (Fin n))` over the given topology (no smoothness is assumed).
All spaces and groups live in `Type`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open scoped Manifold ContDiff Topology

namespace HSFormal

/-- `G` is a Lie group: for some `d`, the *given* topology of `G` carries a charted-space structure
modelled on `ℝ^d` that makes `G` a `C^∞` Lie group. (`LieGroup` extends `IsManifold`, so the atlas
is smoothly compatible.) Since the charts are partial homeomorphisms for the existing topology, the
Lie structure induces the original topology. -/
def IsLieGroup (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ (d : ℕ) (_ : ChartedSpace (EuclideanSpace ℝ (Fin d)) G),
    LieGroup 𝓘(ℝ, EuclideanSpace ℝ (Fin d)) ∞ G

/-- No small subgroups: some neighbourhood of the identity contains no nontrivial subgroup. -/
def NoSmallSubgroups (G : Type) [Group G] [TopologicalSpace G] : Prop :=
  ∃ W ∈ 𝓝 (1 : G), ∀ S : Subgroup G, (S : Set G) ⊆ W → S = ⊥

/-- **Hilbert–Smith conjecture** (boundaryless form, L21): a second-countable locally compact
Hausdorff group acting continuously and effectively on a connected (Hausdorff, second-countable)
topological manifold without boundary is a Lie group. -/
def HilbertSmith : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [T2Space G] [SecondCountableTopology G] [MulAction G M] [ContinuousSMul G M]
    [FaithfulSMul G M], IsLieGroup G

/-- **Hilbert–Smith conjecture** for manifolds with boundary of dimension `n + 1 ≥ 1`, modelled on
the closed half-space. (Boundaryless manifolds of dimension `n + 1` also admit such charts; the
connected manifolds of dimension `0` are points and are covered by `HilbertSmith`.) -/
def HilbertSmithWithBoundary : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [ConnectedSpace M]
    (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [T2Space G] [SecondCountableTopology G] [MulAction G M] [ContinuousSMul G M]
    [FaithfulSMul G M], IsLieGroup G

/-- **p-adic exclusion** (proposed theorem, L21, boundaryless form): for every prime `p`, no
jointly continuous action of `ℤ_[p]` on a connected manifold without boundary is effective. -/
def PadicExclusion : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M], ¬ FaithfulVAdd ℤ_[p] M

/-- **p-adic exclusion** for manifolds with boundary of dimension `n + 1 ≥ 1`. -/
def PadicExclusionWithBoundary : Prop :=
  ∀ (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanHalfSpace (n + 1)) M] [ConnectedSpace M]
    [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M], ¬ FaithfulVAdd ℤ_[p] M

/-! ### Published inputs (Section 1, item 4) -/

/-- **[Gol10, §8]** (Gleason–Yamabe, Montgomery–Zippin): a locally compact Hausdorff group with no
small subgroups is a Lie group in its original topology. Second countability of `G` is added as a
(redundant for the published theorem) hypothesis; it holds in the only application. -/
def NSSIsLie : Prop :=
  ∀ (G : Type) [Group G] [TopologicalSpace G] [IsTopologicalGroup G] [LocallyCompactSpace G]
    [T2Space G] [SecondCountableTopology G], NoSmallSubgroups G → IsLieGroup G

/-- **[Lee97, Thm 3.1]**: a compact (Hausdorff) group acting continuously and effectively on a
connected manifold without boundary, and not a Lie group, contains a topological subgroup
isomorphic to `ℤ_[p]` for some prime `p`. Since `ℤ_[p]` is compact and `C` is Hausdorff, a
continuous injective homomorphism is the same as a closed topological embedding. Second
countability of `C` (automatic for a compact group acting effectively on a second-countable
manifold) is added as a hypothesis. -/
def CompactNonLieContainsPadic : Prop :=
  ∀ (n : ℕ) (M : Type) [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    (C : Type) [Group C] [TopologicalSpace C] [IsTopologicalGroup C] [CompactSpace C]
    [T2Space C] [SecondCountableTopology C] [MulAction C M] [ContinuousSMul C M]
    [FaithfulSMul C M], ¬ IsLieGroup C →
    ∃ (p : ℕ) (_ : Fact p.Prime) (ι : Multiplicative ℤ_[p] →* C),
      Continuous ι ∧ Function.Injective ι

/-- **[Pa18, Theorem (Newman)]**, uniform Newman theorem: for a nonempty open subset `U` of a
connected manifold `M` without boundary with a compatible metric, there is `ε > 0` such that every
compact Lie group acting on `M` with displacement `< ε` on `U` acts trivially. Pardon's statement
uses `≤ ε` and arbitrary (not necessarily effective) actions; this version additionally assumes
the action effective and the group second countable, so it is a special case. -/
def UniformNewman : Prop :=
  ∀ (n : ℕ) (M : Type) [MetricSpace M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M] (U : Set M),
    IsOpen U → U.Nonempty →
    ∃ ε > 0, ∀ (C : Type) [Group C] [TopologicalSpace C] [IsTopologicalGroup C]
      [CompactSpace C] [T2Space C] [SecondCountableTopology C] [MulAction C M]
      [ContinuousSMul C M] [FaithfulSMul C M], IsLieGroup C →
      (∀ c : C, ∀ x ∈ U, dist (c • x) x < ε) → ∀ (c : C) (x : M), c • x = x

end HSFormal

end

end _Consolidated_009

-- Source: HSFormal.Montgomery
section _Consolidated_010

@[expose] public section

/-!
# Montgomery's theorem on pointwise periodic homeomorphisms, from Newman's theorem

This file proves `HSFormal.pointwisePeriodicIsPeriodic_of_uniformNewman`: the published input
`HSFormal.PointwisePeriodicIsPeriodic` ([Mon37]) follows from `HSFormal.UniformNewman`
([Pa18, Theorem (Newman)]), which is used only for finite cyclic groups acting on connected open
subsets of the manifold with *zero* displacement on an open set. No uniformity of `ε` is used.

Write `F N = Fix (f^[N])` (closed, `f`-invariant) and `O = ⋃ N, int F (N+1)`, the set of points
near which the period is bounded.

* `HSFormal.newman_rigidity` (Newman): a periodic homeomorphism of a connected open `D ⊆ M`
  that is the identity on a nonempty open subset of `D` is the identity on `D`. The cyclic group
  it generates is finite and discrete, hence a compact Lie group of dimension `0`, acting
  effectively on the connected manifold `D` with displacement `0 < ε` on the open set.
* `HSFormal.mem_interior_perSet_of_mem_closure`: if `y ∈ int F (K+1) ∩ closure (int F (N+1))`
  then `y ∈ int F (N+1)` (apply rigidity to `f^[N+1]` on the component of `y` in `int F (K+1)`).
* `HSFormal.boundedSet_eq_univ`: `O = M`. Otherwise Baire on the closed set `Z = M \ O` gives `k`
  and an open `V` with `∅ ≠ V ∩ Z ⊆ F (k+1)`. Let `g = f^[k+1]`, `y ∈ V ∩ Z`, and `D` the
  component of `y` in `int (O ∪ F (k+1))`; `g` maps `D` to itself and fixes `D ∩ Z`. Some
  `w ∈ D ∩ O` is moved by `g` (else `y ∈ O`); say `w ∈ int F (m+1)`, and `Ω = D ∩ int F (m+1)`.
  By the previous step `g` fixes `D ∩ frontier Ω`, so `h = g` on `Ω`, `id` off `Ω`, is a
  periodic homeomorphism of `D`. If `Ω` is not dense in `D`, rigidity gives `h = id`,
  contradicting `h w = g w ≠ w`; if it is dense, `g^[m+1] = id` on `D`, so `y ∈ O`.
* Finally each `int F (N+1)` is clopen in `M = O`, so `f^[N+1] = id` on the connected `M`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter Topology
open scoped Manifold ContDiff Topology

namespace HSFormal

/-- A discrete group is a Lie group (of dimension `0`). -/
theorem isLieGroup_of_discreteTopology (C : Type) [Group C] [TopologicalSpace C]
    [DiscreteTopology C] : IsLieGroup C := by
  let : ChartedSpace (EuclideanSpace ℝ (Fin 0)) C := ChartedSpace.ofDiscreteTopology
  refine ⟨0, this, ?_⟩
  have : IsManifold 𝓘(ℝ, EuclideanSpace ℝ (Fin 0)) ∞ C := IsManifold.of_discreteTopology _
  exact { contMDiff_mul := contMDiff_of_discreteTopology,
          contMDiff_inv := contMDiff_of_discreteTopology }

/-- **Newman's rigidity** (from `HSFormal.UniformNewman` for finite cyclic groups): a map `h`
which restricts to a periodic homeomorphism of a connected open set `D` and is the identity on a
nonempty open subset of `D` is the identity on `D`. -/
theorem newman_rigidity (hN : UniformNewman) {n : ℕ} {M : Type} [TopologicalSpace M] [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    {D U : Set M} (hD : IsOpen D) (hDc : IsConnected D) (hU : IsOpen U)
    (hUD : (U ∩ D).Nonempty) {h : M → M} (hmaps : MapsTo h D D) (hcont : ContinuousOn h D)
    {m : ℕ} (hper : ∀ x ∈ D, h^[m + 1] x = x) (hfix : ∀ x ∈ U ∩ D, h x = x) :
    ∀ x ∈ D, h x = x := by
  set D' : TopologicalSpace.Opens M := ⟨D, hD⟩
  have : ConnectedSpace D' := isConnected_iff_connectedSpace.mp hDc
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  let : MetricSpace D' := TopologicalSpace.metrizableSpaceMetric D'
  let H : D' → D' := fun x => ⟨h x, hmaps x.2⟩
  have hHit : ∀ (k : ℕ) (x : D'), ((H^[k] x : D') : M) = h^[k] x := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih => intro x; rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ← ih]
  have hHper : ∀ x : D', H^[m + 1] x = x := fun x => Subtype.ext ((hHit _ x).trans (hper x x.2))
  have hHc : Continuous H := (hcont.domRestrict).subtype_mk _
  let σ : Equiv.Perm D' :=
    { toFun := H
      invFun := H^[m]
      left_inv := fun x => by
        rw [← Function.iterate_succ_apply H m x]; exact hHper x
      right_inv := fun x => by
        rw [← Function.iterate_succ_apply' H m x]; exact hHper x }
  have hσpow : ∀ k : ℕ, ⇑(σ ^ k) = H^[k] := fun k => Equiv.Perm.coe_pow σ k
  have hσfin : IsOfFinOrder σ := isOfFinOrder_iff_pow_eq_one.mpr
    ⟨m + 1, Nat.succ_pos m, Equiv.ext fun x => by rw [hσpow]; exact hHper x⟩
  let C := Subgroup.zpowers σ
  let : TopologicalSpace C := ⊥
  have : DiscreteTopology C := ⟨rfl⟩
  have : Finite C := finite_zpowers.2 hσfin
  have hCcont : ∀ c : C, Continuous fun x : D' => c • x := by
    intro c
    obtain ⟨k, hk⟩ := (hσfin.mem_powers_iff_mem_zpowers).2 c.2
    have : (fun x : D' => c • x) = H^[k] := by
      funext x
      rw [Subgroup.smul_def, ← hk, Equiv.Perm.smul_def, hσpow]
    rw [this]
    exact hHc.iterate k
  have : ContinuousSMul C D' :=
    ⟨continuous_prod_of_discrete_left.2 fun c => hCcont c⟩
  set U' : Set D' := Subtype.val ⁻¹' U
  have hU' : IsOpen U' := hU.preimage continuous_subtypeVal
  have hU'ne : U'.Nonempty := by
    obtain ⟨x, hxU, hxD⟩ := hUD
    exact ⟨⟨x, hxD⟩, hxU⟩
  obtain ⟨ε, hε, hC⟩ := hN n D' U' hU' hU'ne
  have hstab : ∀ x ∈ U', ∀ c : C, c • x = x := by
    intro x hx c
    have hσx : σ ∈ MulAction.stabilizer (Equiv.Perm D') x :=
      Subtype.ext (hfix x ⟨hx, x.2⟩)
    have := (Subgroup.zpowers_le.2 hσx) c.2
    exact this
  have htriv := hC C (isLieGroup_of_discreteTopology C)
    (fun c x hx => by rw [hstab x hx c, dist_self]; exact hε)
  intro x hx
  have := htriv ⟨σ, Subgroup.mem_zpowers σ⟩ ⟨x, hx⟩
  exact congrArg Subtype.val this

section Montgomery

variable {M : Type} [TopologicalSpace M]

/-- The points fixed by `f^[N]`. -/
def perSet (f : M ≃ₜ M) (N : ℕ) : Set M := {x | f^[N] x = x}

theorem isClosed_perSet [T2Space M] (f : M ≃ₜ M) (N : ℕ) : IsClosed (perSet f N) :=
  isClosed_eq (f.continuous.iterate N) continuous_id

theorem mapsTo_perSet (f : M ≃ₜ M) (N : ℕ) : MapsTo f (perSet f N) (perSet f N) := by
  intro x hx
  change f^[N] (f x) = f x
  rw [← Function.iterate_succ_apply, Function.iterate_succ_apply', hx]

theorem mapsTo_interior_of_mapsTo (f : M ≃ₜ M) {S : Set M} (hS : MapsTo f S S) :
    MapsTo f (interior S) (interior S) := by
  intro x hx
  have : f '' interior S ⊆ interior S := by
    rw [f.image_interior]; exact interior_mono (image_subset_iff.2 hS)
  exact this (mem_image_of_mem f hx)

theorem iterate_mapsTo_interior_perSet (f : M ≃ₜ M) (N j : ℕ) :
    MapsTo f^[j] (interior (perSet f N)) (interior (perSet f N)) :=
  (mapsTo_interior_of_mapsTo f (mapsTo_perSet f N)).iterate j

/-- A point of period dividing `N` has period dividing every multiple of `N`. -/
theorem iterate_iterate_eq_of_mem_perSet (f : M ≃ₜ M) {N : ℕ} (j : ℕ) {x : M}
    (hx : x ∈ perSet f N) : (f^[j])^[N] x = x := by
  rw [← Function.iterate_mul, mul_comm]
  exact Function.IsPeriodicPt.mul_const hx j

/-- The set of points near which the period is bounded. -/
def boundedSet (f : M ≃ₜ M) : Set M := ⋃ N : ℕ, interior (perSet f (N + 1))

theorem interior_perSet_subset_boundedSet (f : M ≃ₜ M) {N : ℕ} (hN : 0 < N) :
    interior (perSet f N) ⊆ boundedSet f := by
  intro x hx
  obtain ⟨N', rfl⟩ := Nat.exists_eq_add_of_lt hN
  exact mem_iUnion.2 ⟨N', by simpa [add_comm] using hx⟩

/-- **Local closedness** (Newman). If `f^[K+1] = id` near `y` and `y` is a limit of points near
which `f^[N+1] = id`, then `f^[N+1] = id` near `y`. -/
theorem mem_interior_perSet_of_mem_closure (hN : UniformNewman) {n : ℕ} [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (f : M ≃ₜ M) {K N : ℕ} {y : M}
    (hyK : y ∈ interior (perSet f (K + 1)))
    (hyN : y ∈ closure (interior (perSet f (N + 1)))) :
    y ∈ interior (perSet f (N + 1)) := by
  have : LocallyConnectedSpace M :=
    ChartedSpace.locallyConnectedSpace (EuclideanSpace ℝ (Fin n)) M
  set C := connectedComponentIn (interior (perSet f (K + 1))) y
  have hCo : IsOpen C := isOpen_interior.connectedComponentIn
  have hCc : IsConnected C := isConnected_connectedComponentIn_iff.2 hyK
  have hyC : y ∈ C := mem_connectedComponentIn hyK
  have hCsub : C ⊆ interior (perSet f (K + 1)) := connectedComponentIn_subset _ _
  set g := f^[N + 1]
  have hgc : Continuous g := f.continuous.iterate _
  have hgy : g y = y :=
    (closure_minimal interior_subset (isClosed_perSet f (N + 1))) hyN
  have hgC : MapsTo g C C := by
    intro x hx
    have hsub : g '' C ⊆ C := by
      refine (hCc.isPreconnected.image g hgc.continuousOn).subset_connectedComponentIn
        ⟨y, hyC, hgy⟩ ?_
      rintro _ ⟨z, hz, rfl⟩
      exact iterate_mapsTo_interior_perSet f (K + 1) (N + 1) (hCsub hz)
    exact hsub (mem_image_of_mem g hx)
  have hfix := newman_rigidity hN (n := n) hCo hCc isOpen_interior
      (by
        obtain ⟨z, hz⟩ := mem_closure_iff.1 hyN C hCo hyC
        exact ⟨z, hz.2, hz.1⟩)
      hgC hgc.continuousOn (m := K)
      (fun x hx => iterate_iterate_eq_of_mem_perSet f (N + 1) (interior_subset (hCsub hx)))
      (fun x hx => by have := interior_subset hx.1; exact this)
  have hCN : C ⊆ interior (perSet f (N + 1)) := interior_maximal (fun x hx => hfix x hx) hCo
  exact hCN hyC

theorem mapsTo_boundedSet (f : M ≃ₜ M) : MapsTo f (boundedSet f) (boundedSet f) := by
  intro x hx
  obtain ⟨N, hN⟩ := mem_iUnion.1 hx
  exact mem_iUnion.2 ⟨N, mapsTo_interior_of_mapsTo f (mapsTo_perSet f (N + 1)) hN⟩

/-- **Baire + Newman**: for a pointwise periodic homeomorphism, the period is bounded near every
point. -/
theorem boundedSet_eq_univ (hN : UniformNewman) {n : ℕ} [T2Space M]
    [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    (f : M ≃ₜ M) (hf : ∀ x, ∃ k, 0 < k ∧ f^[k] x = x) : boundedSet f = univ := by
  have : LocallyConnectedSpace M :=
    ChartedSpace.locallyConnectedSpace (EuclideanSpace ℝ (Fin n)) M
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  set O := boundedSet f
  by_contra hne
  obtain ⟨y₀, hy₀⟩ : (Oᶜ).Nonempty := by
    rw [nonempty_compl]; exact hne
  -- Baire on the closed set `Z = Oᶜ`.
  have hOo : IsOpen O := isOpen_iUnion fun _ => isOpen_interior
  set Z := Oᶜ
  have hZc : IsClosed Z := hOo.isClosed_compl
  have : LocallyCompactSpace Z := hZc.isClosedEmbedding_subtypeVal.locallyCompactSpace
  have : Nonempty Z := ⟨⟨y₀, hy₀⟩⟩
  obtain ⟨k, hk⟩ := nonempty_interior_of_iUnion_of_closed
    (f := fun k : ℕ => (Subtype.val ⁻¹' perSet f (k + 1) : Set Z))
    (fun k => (isClosed_perSet f (k + 1)).preimage continuous_subtypeVal)
    (by
      refine eq_univ_of_forall fun z => mem_iUnion.2 ?_
      obtain ⟨j, hj, hjz⟩ := hf z.1
      obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt hj
      exact ⟨k, by simpa [perSet] using hjz⟩)
  obtain ⟨z, hz⟩ := hk
  obtain ⟨V, hVo, hV⟩ := isOpen_induced_iff.1 (isOpen_interior (s := (Subtype.val ⁻¹'
    perSet f (k + 1) : Set Z)))
  have hzV : z.1 ∈ V := by
    have : z ∈ Subtype.val ⁻¹' V := hV.symm ▸ hz
    exact this
  have hVZ : ∀ x ∈ V, x ∉ O → x ∈ perSet f (k + 1) := by
    intro x hxV hxO
    have : (⟨x, hxO⟩ : Z) ∈ interior (Subtype.val ⁻¹' perSet f (k + 1) : Set Z) := by
      rw [← hV]; exact hxV
    exact (interior_subset this : (⟨x, hxO⟩ : Z) ∈ (Subtype.val ⁻¹' perSet f (k + 1) : Set Z))
  -- the connected component `D` of `y` in `V' = int (O ∪ F_{k+1})`
  set y := z.1
  have hyO : y ∉ O := z.2
  set P := perSet f (k + 1)
  set V' := interior (O ∪ P)
  have hVV' : V ⊆ V' := interior_maximal (fun x hx => by
    by_cases hxO : x ∈ O
    · exact Or.inl hxO
    · exact Or.inr (hVZ x hx hxO)) hVo
  have hyV' : y ∈ V' := hVV' hzV
  set g := f^[k + 1]
  have hgc : Continuous g := f.continuous.iterate _
  have hgy : g y = y := hVZ y hzV hyO
  have hgV' : MapsTo g V' V' :=
    (mapsTo_interior_of_mapsTo f ((mapsTo_boundedSet f).union_union (mapsTo_perSet f _))).iterate _
  have hV'Z : ∀ x ∈ V', x ∉ O → g x = x := by
    intro x hx hxO
    rcases interior_subset hx with h | h
    · exact absurd h hxO
    · exact h
  set D := connectedComponentIn V' y
  have hDo : IsOpen D := isOpen_interior.connectedComponentIn
  have hDc : IsConnected D := isConnected_connectedComponentIn_iff.2 hyV'
  have hyD : y ∈ D := mem_connectedComponentIn hyV'
  have hDsub : D ⊆ V' := connectedComponentIn_subset _ _
  have hgD : MapsTo g D D := by
    intro x hx
    have hsub : g '' D ⊆ D :=
      (hDc.isPreconnected.image g hgc.continuousOn).subset_connectedComponentIn
        ⟨y, hyD, hgy⟩ (by rintro _ ⟨w, hw, rfl⟩; exact hgV' (hDsub hw))
    exact hsub (mem_image_of_mem g hx)
  -- some point of `D ∩ O` is moved by `g`
  obtain ⟨w, hwD, hwO, hgw⟩ : ∃ w ∈ D, w ∈ O ∧ g w ≠ w := by
    by_contra hcon
    push Not at hcon
    have hDP : D ⊆ interior P := interior_maximal (fun x hx => by
      by_cases hxO : x ∈ O
      · exact hcon x hx hxO
      · exact hV'Z x (hDsub hx) hxO) hDo
    exact hyO (interior_perSet_subset_boundedSet f (Nat.succ_pos k) (hDP hyD))
  obtain ⟨m, hwm⟩ := mem_iUnion.1 hwO
  set Ω := D ∩ interior (perSet f (m + 1))
  have hΩo : IsOpen Ω := hDo.inter isOpen_interior
  have hwΩ : w ∈ Ω := ⟨hwD, hwm⟩
  have hgΩ : MapsTo g Ω Ω := fun x hx =>
    ⟨hgD hx.1, iterate_mapsTo_interior_perSet f (m + 1) (k + 1) hx.2⟩
  have hΩper : ∀ x ∈ Ω, g^[m + 1] x = x := fun x hx =>
    iterate_iterate_eq_of_mem_perSet f (k + 1) (interior_subset hx.2)
  -- on the frontier of `Ω` inside `D`, `g` is the identity (local closedness)
  have hfront : ∀ x ∈ D, x ∈ closure Ω → x ∉ Ω → g x = x := by
    intro x hxD hxcl hxΩ
    by_cases hxO : x ∈ O
    · obtain ⟨K, hK⟩ := mem_iUnion.1 hxO
      have := mem_interior_perSet_of_mem_closure hN (n := n) f hK
        (closure_mono inter_subset_right hxcl)
      exact absurd ⟨hxD, this⟩ hxΩ
    · exact hV'Z x (hDsub hxD) hxO
  -- the periodic homeomorphism `h` of `D`: `g` on `Ω`, the identity elsewhere
  classical
  set h : M → M := Ω.piecewise g id
  have hhΩ : ∀ x ∈ Ω, h x = g x := fun x hx => Set.piecewise_eq_of_mem _ _ _ hx
  have hhnΩ : ∀ x ∉ Ω, h x = x := fun x hx => Set.piecewise_eq_of_notMem _ _ _ hx
  have hhc : ContinuousOn h D := by
    refine ContinuousOn.piecewise (fun x hx => ?_) hgc.continuousOn continuousOn_id
    rw [hΩo.frontier_eq] at hx
    exact hfront x hx.1 hx.2.1 hx.2.2
  have hhD : MapsTo h D D := by
    intro x hx
    by_cases hxΩ : x ∈ Ω
    · rw [hhΩ x hxΩ]; exact hgD hx
    · rw [hhnΩ x hxΩ]; exact hx
  have hhit : ∀ j : ℕ, ∀ x ∈ Ω, h^[j] x = g^[j] x := by
    intro j
    induction j with
    | zero => intro x _; rfl
    | succ j ih =>
      intro x hx
      rw [Function.iterate_succ_apply', Function.iterate_succ_apply', ih x hx,
        hhΩ _ (hgΩ.iterate j hx)]
  have hhper : ∀ x ∈ D, h^[m + 1] x = x := by
    intro x hx
    by_cases hxΩ : x ∈ Ω
    · rw [hhit _ x hxΩ]; exact hΩper x hxΩ
    · exact Function.iterate_fixed (hhnΩ x hxΩ) _
  by_cases hdense : D ⊆ closure Ω
  · -- then `g^[m+1] = id` on `D`, so `y ∈ O`
    have hDP : D ⊆ interior (perSet f ((k + 1) * (m + 1))) := interior_maximal (fun x hx => by
      change f^[(k + 1) * (m + 1)] x = x
      rw [Function.iterate_mul]
      by_cases hxΩ : x ∈ Ω
      · exact hΩper x hxΩ
      · exact Function.iterate_fixed (hfront x hx (hdense hx) hxΩ) _) hDo
    exact hyO (interior_perSet_subset_boundedSet f (Nat.mul_pos (Nat.succ_pos k)
      (Nat.succ_pos m)) (hDP hyD))
  · -- otherwise `h` is the identity on the open set `D \ closure Ω`: Newman's rigidity
    obtain ⟨x, hxD, hxcl⟩ := not_subset.1 hdense
    have hid := newman_rigidity hN (n := n) hDo hDc isClosed_closure.isOpen_compl
      ⟨x, hxcl, hxD⟩ hhD hhc hhper
      (fun x hx => hhnΩ x fun hxΩ => hx.1 (subset_closure hxΩ))
    exact hgw ((hhΩ w hwΩ).symm.trans (hid w hwD))

end Montgomery

/-- **Montgomery's theorem from Newman's theorem.** The uniform Newman theorem (used only for
finite cyclic groups, with zero displacement on an open set) implies that a pointwise periodic
homeomorphism of a connected manifold without boundary is periodic. -/
theorem pointwisePeriodicIsPeriodic_of_uniformNewman (h : UniformNewman) :
    PointwisePeriodicIsPeriodic := by
  intro n M _ _ _ _ _ f hf
  have hO := boundedSet_eq_univ h (n := n) f hf
  rcases isEmpty_or_nonempty M with hM | ⟨⟨x₀⟩⟩
  · exact ⟨1, one_pos, fun x => (IsEmpty.false x).elim⟩
  obtain ⟨N, hN⟩ := mem_iUnion.1 (hO.symm ▸ mem_univ x₀ : x₀ ∈ boundedSet f)
  have hcl : IsClopen (interior (perSet f (N + 1))) := by
    refine ⟨closure_subset_iff_isClosed.1 fun y hy => ?_, isOpen_interior⟩
    obtain ⟨K, hK⟩ := mem_iUnion.1 (hO.symm ▸ mem_univ y : y ∈ boundedSet f)
    exact mem_interior_perSet_of_mem_closure h (n := n) f hK hy
  have huniv := hcl.eq_univ ⟨x₀, hN⟩
  refine ⟨N + 1, Nat.succ_pos N, fun x => ?_⟩
  have hx : x ∈ interior (perSet f (N + 1)) := huniv.symm ▸ mem_univ x
  exact (interior_subset hx : x ∈ perSet f (N + 1))

end HSFormal

end

end _Consolidated_010

-- Source: HSFormal.TopologicalReduction
section _Consolidated_011

@[expose] public section

/-!
# Uniform displacement on compact sets

These lemmas formalize the joint-continuity uniformization used in Sections 7 and 12 of
`fullHS_final.md`. They apply to noncompact metric spaces: only the set on which
displacement is measured must be compact. They do not assert the Hilbert–Smith
conjecture or assume any of the proposed controlled realization statements.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter
open scoped Topology

namespace HSFormal

section CompactImage

variable {G X : Type*} [Monoid G] [TopologicalSpace G] [TopologicalSpace X]
  [MulAction G X] [ContinuousSMul G X]

/-- If a compact set lies inside an open chart domain, all its translates by one
identity neighborhood remain inside that domain. -/
@[to_additive]
theorem exists_open_uniform_smul_mem {K U : Set X} (hK : IsCompact K)
    (hU : IsOpen U) (hKU : K ⊆ U) :
    ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
      ∀ g ∈ V, ∀ x ∈ K, g • x ∈ U := by
  have hsub : ({1} : Set G) ×ˢ K ⊆
      (fun z : G × X => z.1 • z.2) ⁻¹' U := by
    rintro ⟨g, x⟩ ⟨hg, hx⟩
    rcases Set.mem_singleton_iff.mp hg with rfl
    simpa only [Set.mem_preimage, one_smul] using hKU hx
  obtain ⟨V, W, hV, _, hOne, hKW, hVW⟩ :=
    generalized_tube_lemma isCompact_singleton hK (hU.preimage continuous_smul) hsub
  exact ⟨V, hV, hOne (Set.mem_singleton 1),
    fun g hg x hx => hVW (show (g, x) ∈ V ×ˢ W from ⟨hg, hKW hx⟩)⟩

end CompactImage

section CompactDisplacement

variable {G X : Type*} [Monoid G] [TopologicalSpace G] [MetricSpace X]
  [MulAction G X] [ContinuousSMul G X]

/-- Joint continuity gives a single open identity neighborhood on which every point of
a prescribed compact set moves less than `ε`. No compactness of the group or ambient
space is required. -/
@[to_additive exists_open_uniform_vadd_displacement /-- Joint continuity gives a single open zero neighborhood on which every
point of a prescribed compact set moves less than `ε`. -/]
theorem exists_open_uniform_displacement {K : Set X} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ V : Set G, IsOpen V ∧ (1 : G) ∈ V ∧
      ∀ g ∈ V, ∀ x ∈ K, dist (g • x) x < ε := by
  have hcont : Continuous (fun z : G × X => dist (z.1 • z.2) z.2) :=
    continuous_smul.dist continuous_snd
  have hopen : IsOpen {z : G × X | dist (z.1 • z.2) z.2 < ε} :=
    isOpen_lt hcont continuous_const
  have hsub : ({1} : Set G) ×ˢ K ⊆
      {z : G × X | dist (z.1 • z.2) z.2 < ε} := by
    rintro ⟨g, x⟩ ⟨hg, _⟩
    rcases Set.mem_singleton_iff.mp hg with rfl
    simpa only [one_smul, dist_self, Set.mem_ofPred_eq] using hε
  obtain ⟨V, U, hV, _, hOne, hKU, hVU⟩ :=
    generalized_tube_lemma isCompact_singleton hK hopen hsub
  exact ⟨V, hV, hOne (Set.mem_singleton 1),
    fun g hg x hx => hVU (show (g, x) ∈ V ×ˢ U from ⟨hg, hKU hx⟩)⟩

/-- A neighborhood-filter version of uniform compact displacement. -/
@[to_additive exists_mem_nhds_uniform_vadd_displacement]
theorem exists_mem_nhds_uniform_displacement {K : Set X} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∃ V ∈ 𝓝 (1 : G), ∀ g ∈ V, ∀ x ∈ K, dist (g • x) x < ε := by
  obtain ⟨V, hV, hOne, hmove⟩ := exists_open_uniform_displacement (G := G) hK hε
  exact ⟨V, hV.mem_nhds hOne, hmove⟩

/-- If a family of sets eventually lies in every identity neighborhood, its action
displacements converge uniformly to zero on each compact set. This is the exact
uniformization needed after choosing shrinking open subgroups in Section 7. -/
@[to_additive eventually_uniform_vadd_displacement_of_shrinking /-- If a family of sets eventually lies in every zero neighborhood, its
action displacements converge uniformly to zero on each compact set. -/]
theorem eventually_uniform_displacement_of_shrinking {I : Type*} {l : Filter I}
    (A : I → Set G)
    (hA : ∀ V ∈ 𝓝 (1 : G), ∀ᶠ i in l, A i ⊆ V)
    {K : Set X} (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in l, ∀ g ∈ A i, ∀ x ∈ K, dist (g • x) x < ε := by
  obtain ⟨V, hV, hmove⟩ := exists_mem_nhds_uniform_displacement (G := G) hK hε
  exact (hA V hV).mono fun _ hi g hg x hx => hmove g (hi hg) x hx

end CompactDisplacement

end HSFormal

end

end _Consolidated_011

-- Source: HSFormal.PadicDisplacement
section _Consolidated_012

@[expose] public section

/-!
# Uniform displacement of actual p-adic power subgroups

The principal ideals `p^n ℤ_[p]` are open additive subgroups and shrink to zero.
Their displacement therefore tends uniformly to zero on every compact set for a
jointly continuous action. This is the actual p-adic specialization used in Section 7
of `fullHS_final.md`, without an assumed shrinking-family premise.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter
open scoped Topology

namespace HSFormal

section PadicDisplacement

/-- The principal ideal representing `p^n ℤ_[p]` is an open additive subgroup. -/
theorem padic_power_subgroup_isOpen (p : ℕ) [Fact (Nat.Prime p)] (n : ℕ) :
    IsOpen (Ideal.span {(p : ℤ_[p]) ^ n} : Set ℤ_[p]) := by
  have hset : (Ideal.span {(p : ℤ_[p]) ^ n} : Set ℤ_[p]) =
      {g : ℤ_[p] | ‖g‖ < (p : ℝ) ^ (-(n : ℤ) + 1)} := by
    ext g
    exact (PadicInt.norm_le_pow_iff_mem_span_pow g n).symm.trans
      (PadicInt.norm_le_pow_iff_norm_lt_pow_add_one g (-(n : ℤ)))
  rw [hset]
  exact isOpen_lt continuous_norm continuous_const

/-- The actual subgroups `p^n ℤ_[p]`, represented by their principal ideals, eventually
lie in every zero neighborhood. This uses the compatible p-adic norm, not a separate
shrinking-subgroups hypothesis. -/
theorem padic_power_subgroups_shrink (p : ℕ) [Fact (Nat.Prime p)]
    (V : Set ℤ_[p]) (hV : V ∈ 𝓝 (0 : ℤ_[p])) :
    ∀ᶠ n : ℕ in atTop, (Ideal.span {(p : ℤ_[p]) ^ n} : Set ℤ_[p]) ⊆ V := by
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.mp hV
  obtain ⟨N, hN⟩ := PadicInt.exists_pow_neg_lt p hε
  refine eventually_atTop.2 ⟨N, fun n hn g hg => hball ?_⟩
  have hp : 1 ≤ (p : ℝ) := by
    exact_mod_cast (Nat.Prime.one_lt (Fact.out : Nat.Prime p)).le
  have hpow : (p : ℝ) ^ (-(n : ℤ)) ≤ (p : ℝ) ^ (-(N : ℤ)) :=
    zpow_le_zpow_right₀ hp (neg_le_neg (Int.ofNat_le.mpr hn))
  have hnorm : ‖g‖ ≤ (p : ℝ) ^ (-(n : ℤ)) :=
    (PadicInt.norm_le_pow_iff_mem_span_pow g n).mpr hg
  simpa only [Metric.mem_ball, dist_zero_right] using
    (hnorm.trans hpow).trans_lt hN

variable {p : ℕ} [Fact (Nat.Prime p)]
variable {X : Type*} [MetricSpace X] [AddAction ℤ_[p] X] [ContinuousVAdd ℤ_[p] X]

/-- The displacements of the actual open p-adic subgroups tend uniformly to zero on
each compact set, as used in the choice of `H` and `K_i` in Section 7. -/
theorem eventually_padic_power_uniform_displacement {K : Set X} (hK : IsCompact K)
    {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ n : ℕ in atTop, ∀ g ∈ (Ideal.span {(p : ℤ_[p]) ^ n} : Set ℤ_[p]),
      ∀ x ∈ K, dist (g +ᵥ x) x < ε := by
  exact eventually_uniform_vadd_displacement_of_shrinking
    (fun n => (Ideal.span {(p : ℤ_[p]) ^ n} : Set ℤ_[p]))
    (padic_power_subgroups_shrink p) hK hε

/-- Any sequence or net of depths tending to infinity has uniformly vanishing
compact-set displacement. The depths may be chosen after the fixed geometric data. -/
theorem eventually_padic_depth_uniform_displacement {I : Type*} {l : Filter I}
    (depth : I → ℕ) (hdepth : Tendsto depth l atTop)
    {K : Set X} (hK : IsCompact K) {ε : ℝ} (hε : 0 < ε) :
    ∀ᶠ i in l, ∀ g ∈ (Ideal.span {(p : ℤ_[p]) ^ depth i} : Set ℤ_[p]),
      ∀ x ∈ K, dist (g +ᵥ x) x < ε := by
  exact hdepth.eventually (eventually_padic_power_uniform_displacement (p := p) hK hε)

end PadicDisplacement

end HSFormal

end

end _Consolidated_012

-- Source: HSFormal.ChartData
section _Consolidated_013

@[expose] public section

/-!
# Section 7: the chart, the subgroup `H`, the averaged coordinate and the sphere map

Fixed data of Section 7 of `fullHS_final.md` (L456–517) for an effective jointly continuous
`ℤ_[p]`-action on a manifold without boundary; the package is completed in `HSFormal.FixedData`.

* `HSFormal.PadicTail`: `H_j` as a compact multiplicative group, with normalized Haar measure.
* `HSFormal.padicChar`: the quotient character `χ : H_j → H_j/H_{j+1} ≅ C_p ⊆ S¹` (L517).
* `HSFormal.ChartData`: the free point `x₀`, a chart `φ` with `φ x₀ = 0`, `B(0,4) ⊆ φ(U)`, and
  `H = H_j` with displacement `≤ D < 1/64` on `φ⁻¹ B̄(0,2)` (7.1). Derived: `Ω = H · φ⁻¹ B(0,2)`
  (L468), the Haar average `F₀` (7.2) with (7.3), and the carrier `Z⁺ = F₀⁻¹ B̄(0,ρ₊)` (7.4).
* `HSFormal.exists_equivariant_sphere_map`: the equivariant map `ρ̃ : Z⁺ → T = S^{2m-1}` (7.7).
  It is obtained from the repo's character detector (`exists_finite_character_detector`), with
  the stabilizer hypothesis supplied by `padicStabilizer_le_nextPower_of_not_fixed`, instead of the
  paper's partition of unity on the free `C_p`-space `Z⁺/H'`. Both give a continuous map
  `Z⁺ → S^{2m-1} ⊆ ℂ^m` with `ρ̃(hx) = χ(h) ρ̃(x)`; here `ρ̃` is even defined and continuous on an
  open neighbourhood of `Z⁺`, and equivariant on all of `M`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Filter Metric MeasureTheory OnePoint Topology
open scoped unitInterval

namespace HSFormal

/-! ### The tail `H_j` as a compact multiplicative group, and the quotient character -/

/-- The tail `H_j = p^j ℤ_[p]`, written multiplicatively (for Haar averages and characters). -/
def PadicTail (p : ℕ) [Fact p.Prime] (j : ℕ) : Type :=
  Multiplicative (padicPowerSubgroup p j)

namespace PadicTail

variable {p : ℕ} [Fact p.Prime] {j : ℕ}

instance : CommGroup (PadicTail p j) := inferInstanceAs (CommGroup (Multiplicative _))

instance : TopologicalSpace (PadicTail p j) :=
  inferInstanceAs (TopologicalSpace (Multiplicative _))

instance : IsTopologicalGroup (PadicTail p j) :=
  inferInstanceAs (IsTopologicalGroup (Multiplicative (padicPowerSubgroup p j)))

instance : CompactSpace (PadicTail p j) :=
  haveI : CompactSpace (padicPowerSubgroup p j) :=
    isCompact_iff_compactSpace.1 (padicPowerSubgroup_isClosed j).isCompact
  inferInstanceAs (CompactSpace (Multiplicative (padicPowerSubgroup p j)))

instance : T2Space (PadicTail p j) :=
  inferInstanceAs (T2Space (Multiplicative (padicPowerSubgroup p j)))

instance : MeasurableSpace (PadicTail p j) := borel _

instance : BorelSpace (PadicTail p j) := ⟨rfl⟩

/-- The underlying p-adic integer. -/
def val (g : PadicTail p j) : ℤ_[p] :=
  ((Multiplicative.toAdd g : padicPowerSubgroup p j) : ℤ_[p])

/-- The element of the tail given by `a ∈ H_j`. -/
def mk (a : ℤ_[p]) (ha : a ∈ padicPowerSubgroup p j) : PadicTail p j :=
  Multiplicative.ofAdd ⟨a, ha⟩

@[simp]
theorem val_mk (a : ℤ_[p]) (ha : a ∈ padicPowerSubgroup p j) : (mk a ha).val = a := rfl

theorem val_mem (g : PadicTail p j) : g.val ∈ padicPowerSubgroup p j :=
  (Multiplicative.toAdd g).2

@[simp]
theorem val_mul (g h : PadicTail p j) : (g * h).val = g.val + h.val := rfl

@[simp]
theorem val_one : (1 : PadicTail p j).val = 0 := rfl

theorem continuous_val : Continuous (val : PadicTail p j → ℤ_[p]) := continuous_subtypeVal

instance {X : Type*} [AddAction ℤ_[p] X] : MulAction (PadicTail p j) X where
  smul g x := g.val +ᵥ x
  one_smul := zero_vadd ℤ_[p]
  mul_smul g h x := add_vadd g.val h.val x

theorem smul_def {X : Type*} [AddAction ℤ_[p] X] (g : PadicTail p j) (x : X) :
    g • x = g.val +ᵥ x := rfl

instance {X : Type*} [TopologicalSpace X] [AddAction ℤ_[p] X] [ContinuousVAdd ℤ_[p] X] :
    ContinuousSMul (PadicTail p j) X :=
  ⟨(continuous_val.comp continuous_fst).vadd continuous_snd⟩

end PadicTail

section Character

variable {p : ℕ} [Fact p.Prime] {j : ℕ}

instance (p : ℕ) [Fact p.Prime] (k : ℕ) : NeZero (p ^ k) :=
  ⟨pow_ne_zero _ (Fact.out : p.Prime).ne_zero⟩

/-- The character `ℤ_[p] → ℤ/p^{j+1} → S¹`. On `H_j` it is the quotient character
`χ : H_j → H_j/H_{j+1} ≅ C_p ⊆ S¹` of (7.7), see `padicChar_eq_one_iff` and
`padicChar_pow_eq_one`. -/
def padicChar (p : ℕ) [Fact p.Prime] (j : ℕ) : AddChar ℤ_[p] Circle :=
  ZMod.toCircle.compAddMonoidHom (PadicInt.toZModPow (j + 1)).toAddMonoidHom

theorem padicChar_eq_one_iff {a : ℤ_[p]} :
    padicChar p j a = 1 ↔ a ∈ padicPowerSubgroup p (j + 1) := by
  have h : padicChar p j a = ZMod.toCircle (PadicInt.toZModPow (j + 1) a) := rfl
  rw [h, ← AddChar.map_zero_eq_one (ZMod.toCircle (N := p ^ (j + 1))),
    (ZMod.injective_toCircle (N := p ^ (j + 1))).eq_iff,
    ← RingHom.mem_ker, PadicInt.ker_toZModPow]
  rfl

/-- On `H_j` the character takes values in the `p`-th roots of unity. -/
theorem padicChar_pow_eq_one {a : ℤ_[p]} (ha : a ∈ padicPowerSubgroup p j) :
    padicChar p j a ^ p = 1 := by
  rw [← AddChar.map_nsmul_eq_pow, padicChar_eq_one_iff]
  change a ∈ Ideal.span _ at ha
  obtain ⟨c, rfl⟩ := Ideal.mem_span_singleton'.1 ha
  change _ ∈ Ideal.span _
  refine Ideal.mem_span_singleton'.2 ⟨c, ?_⟩
  rw [nsmul_eq_mul]
  ring

theorem continuous_padicChar : Continuous (padicChar p j) := by
  refine continuous_iff_continuousAt.2 fun a => ?_
  have hU : {b : ℤ_[p] | b - a ∈ padicPowerSubgroup p (j + 1)} ∈ 𝓝 a :=
    ((padicPowerSubgroup_isOpen (j + 1)).preimage (continuous_id.sub continuous_const)).mem_nhds
      (by simp [(padicPowerSubgroup p (j + 1)).zero_mem])
  refine (continuousAt_const (y := padicChar p j a)).congr
    (Filter.eventuallyEq_of_mem hU fun b hb => ?_)
  rw [show b = a + (b - a) by abel, AddChar.map_add_eq_mul, padicChar_eq_one_iff.2 hb, mul_one]

/-- `C_p` acts freely on `T` by scalars: `χ(h) v = v` with `v ≠ 0` forces `h ∈ H_{j+1}`. -/
theorem mem_of_padicChar_smul_eq {m : ℕ} {a : ℤ_[p]} {v : EuclideanSpace ℂ (Fin m)}
    (hv : v ≠ 0) (h : (padicChar p j a : ℂ) • v = v) : a ∈ padicPowerSubgroup p (j + 1) := by
  rw [← padicChar_eq_one_iff]
  have h1 : ((padicChar p j a : ℂ) - 1) • v = 0 := by rw [sub_smul, h, one_smul, sub_self]
  rcases smul_eq_zero.1 h1 with h2 | h2
  · exact Circle.coe_injective (by rw [Circle.coe_one]; exact sub_eq_zero.1 h2)
  · exact absurd h2 hv

/-- The quotient character on the multiplicative tail, for the character detector. -/
def tailChar (p : ℕ) [Fact p.Prime] (j : ℕ) : PadicTail p j →* Circle where
  toFun g := padicChar p j g.val
  map_one' := by rw [PadicTail.val_one, AddChar.map_zero_eq_one]
  map_mul' g h := by rw [PadicTail.val_mul, AddChar.map_add_eq_mul]

theorem continuous_tailChar : Continuous (tailChar p j) :=
  continuous_padicChar.comp PadicTail.continuous_val

end Character

/-! ### Charts and uniform chart displacement -/

section Chart

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M]

/-- A chart centred at `x₀` whose target contains `B(0,4)` (L460). -/
theorem exists_chart_ball [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] (x₀ : M) :
    ∃ φ : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n)),
      x₀ ∈ φ.source ∧ φ x₀ = 0 ∧ ball 0 4 ⊆ φ.target := by
  set φ₀ := chartAt (EuclideanSpace ℝ (Fin n)) x₀
  obtain ⟨ε, hε, hball⟩ :=
    Metric.isOpen_iff.1 φ₀.open_target (φ₀ x₀) (φ₀.map_source (mem_chart_source _ x₀))
  have hc : (4 / ε : ℝ) ≠ 0 := by positivity
  let A : EuclideanSpace ℝ (Fin n) ≃ₜ EuclideanSpace ℝ (Fin n) :=
    (Homeomorph.addRight (-φ₀ x₀)).trans (Homeomorph.smulOfNeZero (4 / ε) hc)
  have hA : ∀ w, A w = (4 / ε) • (w - φ₀ x₀) := fun w => by
    simp [A, sub_eq_add_neg]
  refine ⟨φ₀.transHomeomorph A, mem_chart_source _ x₀, by simp [hA], fun v hv => ?_⟩
  change A.symm v ∈ φ₀.target
  apply hball
  have h1 := hA (A.symm v)
  rw [Homeomorph.apply_symm_apply] at h1
  have h2 := congrArg norm h1
  rw [norm_smul, Real.norm_of_nonneg (by positivity)] at h2
  rw [mem_ball, dist_eq_norm]
  rw [mem_ball_zero_iff, h2] at hv
  have : 4 / ε * ‖A.symm v - φ₀ x₀‖ = 4 * (‖A.symm v - φ₀ x₀‖ / ε) := by ring
  rw [this] at hv
  have h3 : ‖A.symm v - φ₀ x₀‖ / ε < 1 := by linarith
  rwa [div_lt_one hε] at h3

/-- Joint continuity in a chart: on a compact subset of the chart domain, small group elements
keep points in the chart and move them less than `ε` in chart coordinates. -/
theorem exists_nhds_chart_displacement [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M]
    (φ : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))) {K : Set M} (hK : IsCompact K)
    (hKs : K ⊆ φ.source) {ε : ℝ} (hε : 0 < ε) :
    ∃ V ∈ 𝓝 (0 : ℤ_[p]), ∀ g ∈ V, ∀ x ∈ K,
      g +ᵥ x ∈ φ.source ∧ ‖φ (g +ᵥ x) - φ x‖ < ε := by
  set W : Set (ℤ_[p] × M) := {q | q.2 ∈ φ.source ∧ q.1 +ᵥ q.2 ∈ φ.source}
  have hW : IsOpen W :=
    (φ.open_source.preimage continuous_snd).inter (φ.open_source.preimage continuous_vadd)
  have hcont : ContinuousOn (fun q : ℤ_[p] × M => φ (q.1 +ᵥ q.2) - φ q.2) W :=
    (φ.continuousOn.comp continuous_vadd.continuousOn fun q (hq : q ∈ W) => hq.2).sub
      (φ.continuousOn.comp continuous_snd.continuousOn fun q (hq : q ∈ W) => hq.1)
  have hS := hcont.isOpen_inter_preimage hW (isOpen_ball (x := 0) (ε := ε))
  have hsub : ({0} : Set ℤ_[p]) ×ˢ K ⊆
      W ∩ (fun q : ℤ_[p] × M => φ (q.1 +ᵥ q.2) - φ q.2) ⁻¹' ball 0 ε := by
    rintro ⟨g, x⟩ ⟨hg, hx⟩
    rw [mem_singleton_iff] at hg
    subst hg
    simp [W, hKs hx, hε]
  obtain ⟨V, U, hV, -, hV0, hKU, hVU⟩ := generalized_tube_lemma isCompact_singleton hK hS hsub
  refine ⟨V, hV.mem_nhds (hV0 rfl), fun g hg x hx => ?_⟩
  have h := hVU (mk_mem_prod hg (hKU hx))
  exact ⟨h.1.2, by simpa using h.2⟩

end Chart

/-! ### The chart, the subgroup `H` and the averaged coordinate (7.1)–(7.3) -/

/-- The data `(x₀, φ, H = H_j, D)` of L458–466. -/
structure ChartData (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type*) [TopologicalSpace M]
    [AddAction ℤ_[p] M] where
  /-- A free point (L458). -/
  x₀ : M
  stabilizer_x₀ : AddAction.stabilizer ℤ_[p] x₀ = ⊥
  /-- A chart centred at `x₀` whose image contains `B(0,4)` (L460). -/
  φ : OpenPartialHomeomorph M (EuclideanSpace ℝ (Fin n))
  x₀_mem_source : x₀ ∈ φ.source
  φ_x₀ : φ x₀ = 0
  ball_subset_target : ball 0 4 ⊆ φ.target
  /-- `H = H_j` and the displacement bound `D` of (7.1). -/
  j : ℕ
  D : ℝ
  D_nonneg : 0 ≤ D
  D_lt : D < 1 / 64
  vadd_mem_source : ∀ h ∈ padicPowerSubgroup p j, ∀ x ∈ φ.source, ‖φ x‖ ≤ 2 →
    h +ᵥ x ∈ φ.source
  displacement_le : ∀ h ∈ padicPowerSubgroup p j, ∀ x ∈ φ.source, ‖φ x‖ ≤ 2 →
    ‖φ (h +ᵥ x) - φ x‖ ≤ D

namespace ChartData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (c : ChartData p n M)

/-- `H = H_j = p^j ℤ_[p]`. -/
abbrev H : AddSubgroup ℤ_[p] := padicPowerSubgroup p c.j

/-- `H' = H_{j+1}`. -/
abbrev H' : AddSubgroup ℤ_[p] := padicPowerSubgroup p (c.j + 1)

/-- The fixed set `Fix(H)`. -/
abbrev fixH : Set M := AddAction.fixedPoints (padicPowerSubgroup p c.j) M

/-- `Ω = H · φ⁻¹ B(0,2)` (L468). -/
def Ω : Set M := {x | ∃ h ∈ c.H, h +ᵥ x ∈ c.φ.source ∧ ‖c.φ (h +ᵥ x)‖ < 2}

/-- The averaged coordinate `F₀(x) = ∫_H φ(hx) dμ(h)` for normalized Haar measure (7.2). -/
def F₀ (x : M) : EuclideanSpace ℝ (Fin n) :=
  ∫ g, c.φ (g • x) ∂normalizedCompactHaar (PadicTail p c.j)

/-- The fixed compact chart saturation `H · φ⁻¹ B̄(0,2)` (L538). -/
def Q : Set M :=
  (fun q : ℤ_[p] × M => q.1 +ᵥ q.2) '' ((c.H : Set ℤ_[p]) ×ˢ (c.φ.source ∩ c.φ ⁻¹' closedBall 0 2))

/-- The carrier `Z⁺ = F₀⁻¹ B̄(0,ρ₊)` (7.4), `F₀` being defined on `Ω`. -/
def carrier (ρplus : ℝ) : Set M := c.Ω ∩ c.F₀ ⁻¹' closedBall 0 ρplus

theorem mem_target_of_norm_lt {v : EuclideanSpace ℝ (Fin n)} {r : ℝ} (hv : ‖v‖ ≤ r)
    (hr : r < 4) : v ∈ c.φ.target :=
  c.ball_subset_target (mem_ball_zero_iff.2 (hv.trans_lt hr))

theorem isCompact_chartBall {r : ℝ} (hr : r < 4) :
    IsCompact (c.φ.source ∩ c.φ ⁻¹' closedBall 0 r) := by
  have hsub : closedBall (0 : EuclideanSpace ℝ (Fin n)) r ⊆ c.φ.target := fun v hv =>
    c.mem_target_of_norm_lt (mem_closedBall_zero_iff.1 hv) hr
  rw [← c.φ.symm_image_eq_source_inter_preimage hsub]
  exact (isCompact_closedBall 0 r).image_of_continuousOn (c.φ.continuousOn_symm.mono hsub)

/-- Every point of `Ω` lies, together with its whole `H`-orbit, within `D` of one point of
`φ⁻¹ B(0,2)`. -/
theorem exists_near {x : M} (hx : x ∈ c.Ω) :
    ∃ x₁ ∈ c.φ.source, ‖c.φ x₁‖ < 2 ∧
      ∀ h ∈ c.H, h +ᵥ x ∈ c.φ.source ∧ ‖c.φ (h +ᵥ x) - c.φ x₁‖ ≤ c.D := by
  obtain ⟨h₁, hh₁, hs, hlt⟩ := hx
  refine ⟨h₁ +ᵥ x, hs, hlt, fun h hh => ?_⟩
  have he : h +ᵥ x = (h - h₁) +ᵥ (h₁ +ᵥ x) := by rw [vadd_vadd, sub_add_cancel]
  have hmem : h - h₁ ∈ c.H := c.H.sub_mem hh hh₁
  rw [he]
  exact ⟨c.vadd_mem_source _ hmem _ hs hlt.le, c.displacement_le _ hmem _ hs hlt.le⟩

theorem vadd_mem_source_of_mem_Ω {x : M} (hx : x ∈ c.Ω) {h : ℤ_[p]} (hh : h ∈ c.H) :
    h +ᵥ x ∈ c.φ.source := by
  obtain ⟨x₁, -, -, hx₁⟩ := c.exists_near hx
  exact (hx₁ h hh).1

theorem Ω_subset_source : c.Ω ⊆ c.φ.source := fun x hx => by
  simpa using c.vadd_mem_source_of_mem_Ω hx c.H.zero_mem

/-- On `Ω` the displacement of `H` is at most `2D` (L468). -/
theorem displacement_Ω {x : M} (hx : x ∈ c.Ω) {h : ℤ_[p]} (hh : h ∈ c.H) :
    ‖c.φ (h +ᵥ x) - c.φ x‖ ≤ 2 * c.D := by
  obtain ⟨x₁, -, -, hx₁⟩ := c.exists_near hx
  have h1 := (hx₁ h hh).2
  have h2 := (hx₁ 0 c.H.zero_mem).2
  rw [zero_vadd] at h2
  calc ‖c.φ (h +ᵥ x) - c.φ x‖ = ‖(c.φ (h +ᵥ x) - c.φ x₁) - (c.φ x - c.φ x₁)‖ := by
        congr 1; abel
    _ ≤ ‖c.φ (h +ᵥ x) - c.φ x₁‖ + ‖c.φ x - c.φ x₁‖ := norm_sub_le _ _
    _ ≤ 2 * c.D := by linarith

/-- `φ(Ω) ⊆ B(0, 2 + D)` (L468). -/
theorem norm_lt_of_mem_Ω {x : M} (hx : x ∈ c.Ω) : ‖c.φ x‖ < 2 + c.D := by
  obtain ⟨x₁, -, hx₁2, hx₁⟩ := c.exists_near hx
  have h2 := (hx₁ 0 c.H.zero_mem).2
  rw [zero_vadd] at h2
  calc ‖c.φ x‖ = ‖(c.φ x - c.φ x₁) + c.φ x₁‖ := by rw [sub_add_cancel]
    _ ≤ ‖c.φ x - c.φ x₁‖ + ‖c.φ x₁‖ := norm_add_le _ _
    _ < 2 + c.D := by linarith

theorem mem_Ω_of_norm_lt {x : M} (hx : x ∈ c.φ.source) (h2 : ‖c.φ x‖ < 2) : x ∈ c.Ω :=
  ⟨0, c.H.zero_mem, by rwa [zero_vadd], by rwa [zero_vadd]⟩

/-- `Ω` is `H`-invariant. -/
theorem vadd_mem_Ω_iff {h : ℤ_[p]} (hh : h ∈ c.H) {x : M} : h +ᵥ x ∈ c.Ω ↔ x ∈ c.Ω := by
  constructor
  · rintro ⟨h₁, hh₁, hs, hlt⟩
    refine ⟨h₁ + h, c.H.add_mem hh₁ hh, ?_, ?_⟩ <;> rwa [← vadd_vadd]
  · rintro ⟨h₁, hh₁, hs, hlt⟩
    refine ⟨h₁ - h, c.H.sub_mem hh₁ hh, ?_, ?_⟩ <;> rwa [vadd_vadd, sub_add_cancel]

theorem isOpen_Ω [ContinuousVAdd ℤ_[p] M] : IsOpen c.Ω := by
  have he : c.Ω = ⋃ h ∈ c.H, (h +ᵥ ·) ⁻¹' (c.φ.source ∩ c.φ ⁻¹' ball 0 2) := by
    ext x
    simp only [Ω, mem_ofPred_eq, mem_iUnion, mem_preimage, mem_inter_iff, mem_ball_zero_iff,
      exists_prop]
  rw [he]
  exact isOpen_biUnion fun h _ =>
    (c.φ.isOpen_inter_preimage isOpen_ball).preimage (continuous_const_vadd h)

theorem Ω_subset_Q : c.Ω ⊆ c.Q := by
  rintro x ⟨h, hh, hs, hlt⟩
  exact ⟨(-h, h +ᵥ x), ⟨c.H.neg_mem hh, hs, mem_closedBall_zero_iff.2 hlt.le⟩,
    by simp [vadd_vadd]⟩

theorem Q_subset_source : c.Q ⊆ c.φ.source := by
  rintro _ ⟨⟨h, x⟩, ⟨hh, hs, hx⟩, rfl⟩
  exact c.vadd_mem_source h hh x hs (mem_closedBall_zero_iff.1 hx)

theorem isCompact_Q [ContinuousVAdd ℤ_[p] M] : IsCompact c.Q :=
  ((padicPowerSubgroup_isClosed c.j).isCompact.prod
    (c.isCompact_chartBall (by norm_num))).image continuous_vadd

theorem symm_mem_Ω {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ < 2) : c.φ.symm v ∈ c.Ω := by
  have ht := c.mem_target_of_norm_lt hv.le (by norm_num)
  exact c.mem_Ω_of_norm_lt (c.φ.map_target ht) (by rwa [c.φ.right_inv ht])

/-- The free point is not fixed by `H`. -/
theorem x₀_notMem_fixH : c.x₀ ∉ c.fixH := by
  intro hfix
  have hp : ((p : ℤ_[p]) ^ c.j) ∈ c.H := Ideal.mem_span_singleton_self _
  have hmem : ((p : ℤ_[p]) ^ c.j) ∈ AddAction.stabilizer ℤ_[p] c.x₀ :=
    AddAction.mem_fixedPoints.1 hfix ⟨_, hp⟩
  rw [c.stabilizer_x₀, AddSubgroup.mem_bot] at hmem
  exact pow_ne_zero _ (Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero) hmem

theorem isClosed_fixH [T2Space M] [ContinuousVAdd ℤ_[p] M] : IsClosed c.fixH := by
  have he : c.fixH = ⋂ h : c.H, {x : M | (h : ℤ_[p]) +ᵥ x = x} := by
    ext x
    simp only [AddAction.mem_fixedPoints, mem_iInter, mem_ofPred_eq]
    rfl
  rw [he]
  exact isClosed_iInter fun h => isClosed_eq (continuous_const_vadd _) continuous_id

/-! #### The averaged coordinate -/

theorem continuous_φ_smul [ContinuousVAdd ℤ_[p] M] {x : M} (hx : x ∈ c.Ω) :
    Continuous fun g : PadicTail p c.j => c.φ (g • x) :=
  c.φ.continuousOn.comp_continuous (continuous_id.smul continuous_const) fun g =>
    c.vadd_mem_source_of_mem_Ω hx g.val_mem

theorem integrable_φ_smul [ContinuousVAdd ℤ_[p] M] {x : M} (hx : x ∈ c.Ω) :
    Integrable (fun g : PadicTail p c.j => c.φ (g • x)) (normalizedCompactHaar _) := by
  have hi := ContinuousOn.integrableOn_compact (μ := normalizedCompactHaar (PadicTail p c.j))
    isCompact_univ (c.continuous_φ_smul hx).continuousOn
  simpa only [IntegrableOn, Measure.restrict_univ] using hi

/-- Haar invariance: `F₀(h₀ x) = F₀(x)` for `h₀ ∈ H` (L479). -/
theorem F₀_vadd {h : ℤ_[p]} (hh : h ∈ c.H) (x : M) : c.F₀ (h +ᵥ x) = c.F₀ x := by
  have hx : h +ᵥ x = PadicTail.mk h hh • x := rfl
  simp only [F₀, hx, smul_smul]
  exact integral_mul_right_eq_self (fun g => c.φ (g • x)) (PadicTail.mk h hh)

/-- `F₀(x) = φ(x)` on `Fix(H)` (7.3). -/
theorem F₀_of_mem_fixH {x : M} (hx : x ∈ c.fixH) : c.F₀ x = c.φ x := by
  have h : ∀ g : PadicTail p c.j, c.φ (g • x) = c.φ x := fun g =>
    congrArg c.φ (AddAction.mem_fixedPoints.1 hx (Multiplicative.toAdd g))
  simp [F₀, h]

/-- `|F₀(x) - x| ≤ 2D` on `Ω` (7.3). -/
theorem norm_F₀_sub_le [ContinuousVAdd ℤ_[p] M] {x : M} (hx : x ∈ c.Ω) :
    ‖c.F₀ x - c.φ x‖ ≤ 2 * c.D := by
  have he : c.F₀ x - c.φ x =
      ∫ g, (c.φ (g • x) - c.φ x) ∂normalizedCompactHaar (PadicTail p c.j) := by
    rw [integral_sub (c.integrable_φ_smul hx) (integrable_const _)]
    simp [F₀]
  rw [he]
  calc _ ≤ 2 * c.D * (normalizedCompactHaar (PadicTail p c.j)).real univ :=
        norm_integral_le_of_norm_le_const
          (Eventually.of_forall fun g => c.displacement_Ω hx g.val_mem)
    _ = 2 * c.D := by simp

/-- `F₀` is continuous on `Ω` (L477). -/
theorem continuousOn_F₀ [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M]
    [FirstCountableTopology M] : ContinuousOn c.F₀ c.Ω := by
  rw [continuousOn_iff_continuous_domRestrict]
  have : LocallyCompactSpace c.Ω := c.isOpen_Ω.locallyCompactSpace
  have hf : Continuous fun q : c.Ω × PadicTail p c.j => c.φ (q.2 • (q.1 : M)) :=
    c.φ.continuousOn.comp_continuous
      (continuous_snd.smul (continuous_subtypeVal.comp continuous_fst)) fun q =>
        c.vadd_mem_source_of_mem_Ω q.1.2 q.2.val_mem
  have h := continuous_parametric_integral_of_continuous
    (μ := normalizedCompactHaar (PadicTail p c.j))
    (f := fun (x : c.Ω) (g : PadicTail p c.j) => c.φ (g • (x : M))) hf isCompact_univ
  exact (by simpa only [Measure.restrict_univ] using h :
    Continuous fun x : c.Ω => ∫ g, c.φ (g • (x : M)) ∂normalizedCompactHaar (PadicTail p c.j))

theorem norm_le_of_mem_carrier [ContinuousVAdd ℤ_[p] M] {ρplus : ℝ} {x : M}
    (hx : x ∈ c.carrier ρplus) : ‖c.φ x‖ ≤ ρplus + 2 * c.D := by
  have h1 := c.norm_F₀_sub_le hx.1
  have h2 := mem_closedBall_zero_iff.1 hx.2
  calc ‖c.φ x‖ = ‖c.F₀ x - (c.F₀ x - c.φ x)‖ := by rw [sub_sub_cancel]
    _ ≤ ‖c.F₀ x‖ + ‖c.F₀ x - c.φ x‖ := norm_sub_le _ _
    _ ≤ ρplus + 2 * c.D := by linarith

/-- `Z⁺` is compact (L488). -/
theorem isCompact_carrier [T2Space M] [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M]
    [FirstCountableTopology M] {ρplus : ℝ} (hρ : ρplus < 1 / 4) :
    IsCompact (c.carrier ρplus) := by
  have hD := c.D_lt
  have hD0 := c.D_nonneg
  set K := c.φ.source ∩ c.φ ⁻¹' closedBall 0 (ρplus + 2 * c.D)
  have hK : IsCompact K := c.isCompact_chartBall (by linarith)
  have hKΩ : K ⊆ c.Ω := fun x hx =>
    c.mem_Ω_of_norm_lt hx.1 ((mem_closedBall_zero_iff.1 hx.2).trans_lt (by linarith))
  have he : c.carrier ρplus = K ∩ c.F₀ ⁻¹' closedBall 0 ρplus := by
    ext x
    refine ⟨fun hx => ⟨⟨c.Ω_subset_source hx.1, mem_closedBall_zero_iff.2
      (c.norm_le_of_mem_carrier hx)⟩, hx.2⟩, fun hx => ⟨hKΩ hx.1, hx.2⟩⟩
  rw [he]
  exact hK.of_isClosed_subset ((c.continuousOn_F₀.mono hKΩ).preimage_isClosed_of_isClosed
    hK.isClosed isClosed_closedBall) inter_subset_left

/-- `Z⁺` is `H`-invariant (L488). -/
theorem vadd_mem_carrier_iff {ρplus : ℝ} {h : ℤ_[p]} (hh : h ∈ c.H) {x : M} :
    h +ᵥ x ∈ c.carrier ρplus ↔ x ∈ c.carrier ρplus := by
  simp only [carrier, mem_inter_iff, mem_preimage, c.vadd_mem_Ω_iff hh, c.F₀_vadd hh]

/-- `Z⁺` misses `Fix(H)` once `B̄(0,ρ₊)` misses `φ(Fix H)` (L488). -/
theorem notMem_fixH_of_mem_carrier {ρplus : ℝ}
    (hρ : ∀ x ∈ c.φ.source, ‖c.φ x‖ ≤ ρplus → x ∉ c.fixH) {x : M}
    (hx : x ∈ c.carrier ρplus) : x ∉ c.fixH := fun hfix =>
  hρ x (c.Ω_subset_source hx.1)
    (by rw [← c.F₀_of_mem_fixH hfix]; exact mem_closedBall_zero_iff.1 hx.2) hfix

/-- A radius `ρ₊ < 1/4` with `B̄(0,ρ₊)` missing `φ(Fix H)` (L483). -/
theorem exists_ρplus [T2Space M] [ContinuousVAdd ℤ_[p] M] :
    ∃ ρplus : ℝ, 0 < ρplus ∧ ρplus < 1 / 4 ∧
      ∀ x ∈ c.φ.source, ‖c.φ x‖ ≤ ρplus → x ∉ c.fixH := by
  have h0 : (0 : EuclideanSpace ℝ (Fin n)) ∈ c.φ.target :=
    c.mem_target_of_norm_lt (by simp) (by norm_num : (0 : ℝ) < 4)
  have hU : c.φ.symm ⁻¹' (c.fixH)ᶜ ∈ 𝓝 (0 : EuclideanSpace ℝ (Fin n)) := by
    apply (c.φ.continuousAt_symm h0).preimage_mem_nhds
    rw [← c.φ_x₀, c.φ.left_inv c.x₀_mem_source]
    exact c.isClosed_fixH.isOpen_compl.mem_nhds c.x₀_notMem_fixH
  obtain ⟨ε, hε, hball⟩ := Metric.mem_nhds_iff.1 hU
  refine ⟨min (ε / 2) (1 / 8), by positivity,
    (min_le_right _ _).trans_lt (by norm_num), fun x hx hxρ hfix => ?_⟩
  have hxε : c.φ x ∈ ball (0 : EuclideanSpace ℝ (Fin n)) ε :=
    mem_ball_zero_iff.2 (hxρ.trans_lt ((min_le_left _ _).trans_lt (half_lt_self hε)))
  have h := hball hxε
  rw [mem_preimage, c.φ.left_inv hx] at h
  exact h hfix

end ChartData

/-! ### The equivariant sphere map (7.7) -/

section SphereMap

variable {p : ℕ} [Fact p.Prime] {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]

/-- **(7.7)**: on a compact set missing `Fix(H_j)`, there is a continuous map to the unit sphere
`T = S^{2m-1} ⊆ ℂ^m` with `ρ̃(hx) = χ(h) ρ̃(x)`, defined and continuous on an open neighbourhood.
Stabilizers on the set lie in `H_{j+1}` (L509, `padicStabilizer_le_nextPower_of_not_fixed`), so the
repo's character detector applies; normalizing its coordinates gives `ρ̃`. -/
theorem exists_equivariant_sphere_map [T2Space M] [SecondCountableTopology M]
    [LocallyCompactSpace M] [ContinuousVAdd ℤ_[p] M] (j : ℕ) {K : Set M} (hK : IsCompact K)
    (hfix : ∀ x ∈ K, x ∉ AddAction.fixedPoints (padicPowerSubgroup p j) M) :
    ∃ (m : ℕ) (ρt : M → EuclideanSpace ℂ (Fin m)),
      (∃ U, IsOpen U ∧ K ⊆ U ∧ ContinuousOn ρt U ∧ ∀ x ∈ U, ‖ρt x‖ = 1) ∧
      ∀ h ∈ padicPowerSubgroup p j, ∀ x, ρt (h +ᵥ x) = (padicChar p j h : ℂ) • ρt x := by
  classical
  let : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  have hstab : ∀ x ∈ K, ∀ g : PadicTail p j, g • x = x → tailChar p j g = 1 := fun x hx g hg =>
    padicChar_eq_one_iff.2 (padicStabilizer_le_nextPower_of_not_fixed j x (hfix x hx)
      (show g.val +ᵥ x = x from hg))
  obtain ⟨Fs, hequiv, hnz⟩ :=
    exists_finite_character_detector (tailChar p j) continuous_tailChar hK hstab
  let e := Fs.equivFin
  let Fv : M → EuclideanSpace ℂ (Fin Fs.card) := fun x =>
    WithLp.toLp 2 fun i => ((e.symm i : Fs) : C(M, ℂ)) x
  have hFv : Continuous Fv := (PiLp.continuous_toLp 2 _).comp
    (continuous_pi fun i => ((e.symm i : Fs) : C(M, ℂ)).continuous)
  have hFv_vadd : ∀ h ∈ padicPowerSubgroup p j, ∀ x, Fv (h +ᵥ x) = (padicChar p j h : ℂ) • Fv x := by
    intro h hh x
    ext i
    exact hequiv _ (e.symm i).2 (PadicTail.mk h hh) x
  have hnorm : ∀ h ∈ padicPowerSubgroup p j, ∀ x, ‖Fv (h +ᵥ x)‖ = ‖Fv x‖ := fun h hh x => by
    rw [hFv_vadd h hh x, norm_smul, Circle.norm_coe, one_mul]
  refine ⟨Fs.card, fun x => ((‖Fv x‖⁻¹ : ℝ) : ℂ) • Fv x,
    ⟨{x | Fv x ≠ 0}, isOpen_ne_fun hFv continuous_const, fun x hx => ?_, ?_, fun x hx => ?_⟩,
    fun h hh x => ?_⟩
  · obtain ⟨F, hF, hFx⟩ := hnz x hx
    intro h0
    apply hFx
    have := congrArg (fun w : EuclideanSpace ℂ (Fin Fs.card) => w (e ⟨F, hF⟩)) h0
    simpa [Fv] using this
  · exact (Complex.continuous_ofReal.comp_continuousOn
      (hFv.norm.continuousOn.inv₀ fun x hx => norm_ne_zero_iff.2 hx)).smul hFv.continuousOn
  · rw [norm_smul, Complex.norm_real, Real.norm_of_nonneg (inv_nonneg.2 (norm_nonneg _)),
      inv_mul_cancel₀ (norm_ne_zero_iff.2 hx)]
  · beta_reduce
    rw [hnorm h hh x, hFv_vadd h hh x, smul_comm]

end SphereMap

end HSFormal

end
end

end _Consolidated_013

-- Source: HSFormal.FixedData
section _Consolidated_014

@[expose] public section

/-!
# Section 7: the fixed geometric data from a hypothetical effective action

`HSFormal.FixedData` packages the fixed data of Section 7 of `fullHS_final.md` (L456–539) in the
paper's choice order `(x₀, chart, H) ≺ (ρ₊, ρ, f, Z⁺, T, ρ̃, r, R, t, u) ≺ K_i`:

* the fields are the free choices, with their defining properties;
* `Ω`, `F₀`, `Z⁺`, `f`, `fhat`, `Z₀`, `Z` are derived definitions, given by the paper's formulas;
* the properties (7.1)–(7.9) are theorems below;
* `HSFormal.exists_fixedData`: the data exist for every effective jointly continuous
  `ℤ_[p]`-action on a connected manifold without boundary, given Montgomery's theorem
  `HSFormal.PointwisePeriodicIsPeriodic`.

Degree one (L500) is proved in its homotopy form: the compactified map `fhat` is homotopic rel `∞`
to the identity of `Sⁿ = OnePoint ℝⁿ`, through the homotopy (7.6) and the scaling homotopy of the
pinch. The only further consequence drawn here, `Z⁺ ≠ ∅`, uses the non-contractibility of spheres,
isolated as the explicit hypothesis `HSFormal.SphereSelfMapSurjective`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Filter Metric MeasureTheory OnePoint Topology
open scoped unitInterval

namespace HSFormal

/-- The fixed data of Section 7 for an action of `ℤ_[p]` on `M` with charts in `ℝⁿ`. -/
structure FixedData (p : ℕ) [Fact p.Prime] (n : ℕ) (M : Type*) [TopologicalSpace M]
    [AddAction ℤ_[p] M] extends ChartData p n M where
  /-- `ρ₊ < 1/4` such that `B̄(0,ρ₊)` misses `Fix(H)` (L483). -/
  ρplus : ℝ
  ρplus_pos : 0 < ρplus
  ρplus_lt : ρplus < 1 / 4
  notMem_fixH : ∀ x ∈ φ.source, ‖φ x‖ ≤ ρplus → x ∉ toChartData.fixH
  /-- The pinch radius `0 < ρ < ρ₊` (L492). -/
  ρ : ℝ
  ρ_pos : 0 < ρ
  ρ_lt : ρ < ρplus
  /-- The equivariant map `ρ̃ : Z⁺ → T = S^{2m-1} ⊆ ℂ^m` of (7.7), continuous with values in `T`
  on an open neighbourhood of `Z⁺`. -/
  m : ℕ
  ρtilde : M → EuclideanSpace ℂ (Fin m)
  ρtilde_spec : ∃ U, IsOpen U ∧ toChartData.carrier ρplus ⊆ U ∧ ContinuousOn ρtilde U ∧
    ∀ x ∈ U, ‖ρtilde x‖ = 1
  ρtilde_vadd : ∀ h ∈ padicPowerSubgroup p j, ∀ x,
    ρtilde (h +ᵥ x) = (padicChar p j h : ℂ) • ρtilde x
  /-- The radii `0 < r < R < t < u < d(y, ∞)` of (7.8), for the round metric, `y = s_ρ(0)`. -/
  r : ℝ
  R : ℝ
  t : ℝ
  u : ℝ
  r_pos : 0 < r
  r_lt_R : r < R
  R_lt_t : R < t
  t_lt_u : t < u
  u_lt : u < roundDist (pinch ρ (0 : EuclideanSpace ℝ (Fin n))) ∞

namespace FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-- The carrier `Z⁺ = F₀⁻¹ B̄(0,ρ₊)` (7.4). -/
abbrev Zplus : Set M := d.carrier d.ρplus

/-- `T = S^{2m-1} ⊆ ℂ^m`, with `C_p` acting by the scalars `χ(h)` (L517). -/
abbrev T : Set (EuclideanSpace ℂ (Fin d.m)) := sphere 0 1

/-- `y = s_ρ(0)` (L519). -/
abbrev y : OnePoint (EuclideanSpace ℝ (Fin n)) := pinch d.ρ 0

/-- `Z₀ = {z : d(y,z) ≥ R}` (7.8). -/
def Z₀ : Set (OnePoint (EuclideanSpace ℝ (Fin n))) := {z | d.R ≤ roundDist d.y z}

/-- The fixed exterior `Z = T × Z₀` (7.8). -/
def Z : Set (EuclideanSpace ℂ (Fin d.m) × OnePoint (EuclideanSpace ℝ (Fin n))) := d.T ×ˢ d.Z₀

open scoped Classical in
/-- The invariant map `f = s_ρ ∘ F₀` on `Ω`, `f = ∞` elsewhere (7.5). -/
def f (x : M) : OnePoint (EuclideanSpace ℝ (Fin n)) :=
  if x ∈ d.Ω then pinch d.ρ (d.F₀ x) else ∞

theorem ρ_add_two_D_lt : d.ρ + 2 * d.D < 1 / 2 := by
  linarith [d.ρ_lt, d.ρplus_lt, d.D_lt]

/-- The cutoff annulus `|x| ≥ 1/2 - 2D` stays outside the nonconstant locus (L538, L617). -/
theorem ρ_add_two_D_lt_half_sub : d.ρ + 2 * d.D < 1 / 2 - 2 * d.D := by
  linarith [d.ρ_lt, d.ρplus_lt, d.D_lt]

theorem roundDist_y_infty : roundDist d.y ∞ = 2 := by
  rw [y, pinch_zero d.ρ_pos, roundDist_zero_infty]

theorem f_ne_infty_iff {x : M} : d.f x ≠ ∞ ↔ x ∈ d.Ω ∧ ‖d.F₀ x‖ < d.ρ := by
  by_cases hx : x ∈ d.Ω <;> simp [f, hx, pinch_eq_infty_iff]

/-- `f` is `H`-invariant. -/
theorem f_vadd {h : ℤ_[p]} (hh : h ∈ d.H) (x : M) : d.f (h +ᵥ x) = d.f x := by
  by_cases hx : x ∈ d.Ω
  · simp [f, hx, (d.vadd_mem_Ω_iff hh).2 hx, d.F₀_vadd hh]
  · have hx' : h +ᵥ x ∉ d.Ω := fun h' => hx ((d.vadd_mem_Ω_iff hh).1 h')
    simp [f, hx, hx']

theorem mem_Zplus_of_F₀_eq_zero {x : M} (hx : x ∈ d.Ω) (h0 : d.F₀ x = 0) : x ∈ d.Zplus :=
  ⟨hx, by simp [h0, d.ρplus_pos.le]⟩

theorem notMem_fixH_of_mem_Zplus {x : M} (hx : x ∈ d.Zplus) : x ∉ d.fixH :=
  d.notMem_fixH_of_mem_carrier d.notMem_fixH hx

theorem continuousOn_ρtilde : ContinuousOn d.ρtilde d.Zplus := by
  obtain ⟨U, -, hZU, hcont, -⟩ := d.ρtilde_spec
  exact hcont.mono hZU

theorem ρtilde_mem_T {x : M} (hx : x ∈ d.Zplus) : d.ρtilde x ∈ d.T := by
  obtain ⟨U, -, hZU, -, hnorm⟩ := d.ρtilde_spec
  exact mem_sphere_zero_iff_norm.2 (hnorm x (hZU hx))

/-- `C_p` acts freely on `T` (L517). -/
theorem mem_H'_of_smul_eq {h : ℤ_[p]} {v : EuclideanSpace ℂ (Fin d.m)} (hv : v ∈ d.T)
    (heq : (padicChar p d.j h : ℂ) • v = v) : h ∈ d.H' :=
  mem_of_padicChar_smul_eq (ne_zero_of_mem_unit_sphere ⟨v, hv⟩) heq

/-- `K_i = H_{ℓ_i} ⊆ H'` once `ℓ_i > j` (7.9). -/
theorem tail_le_H' {l : ℕ} (hl : d.j + 1 ≤ l) : padicPowerSubgroup p l ≤ d.H' :=
  (padicPowerSubgroup_le_iff l (d.j + 1)).2 hl

/-- The homotopy `s_ρ((1-t) F₀ + t x)` of (7.6), in chart coordinates. -/
def chartHomotopyFun (q : I × EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n)) :=
  if ‖q.2‖ < 2 then
    pinch d.ρ ((1 - (q.1 : ℝ)) • d.F₀ (d.φ.symm q.2) + (q.1 : ℝ) • q.2)
  else ∞

section Action

variable [ContinuousVAdd ℤ_[p] M]

/-- The nonconstant locus of `f` lies in `φ⁻¹ B(0, ρ + 2D)` (L500). -/
theorem mem_of_f_ne_infty {x : M} (hx : d.f x ≠ ∞) :
    x ∈ d.φ.source ∧ ‖d.φ x‖ < d.ρ + 2 * d.D := by
  obtain ⟨hΩ, hF⟩ := d.f_ne_infty_iff.1 hx
  refine ⟨d.Ω_subset_source hΩ, ?_⟩
  have h := d.norm_F₀_sub_le hΩ
  calc ‖d.φ x‖ = ‖d.F₀ x - (d.F₀ x - d.φ x)‖ := by rw [sub_sub_cancel]
    _ ≤ ‖d.F₀ x‖ + ‖d.F₀ x - d.φ x‖ := norm_sub_le _ _
    _ < d.ρ + 2 * d.D := by linarith

theorem norm_F₀_symm_sub_le {v : EuclideanSpace ℝ (Fin n)} (hv : ‖v‖ < 2) :
    ‖d.F₀ (d.φ.symm v) - v‖ ≤ 2 * d.D := by
  have h := d.norm_F₀_sub_le (d.symm_mem_Ω hv)
  rwa [d.φ.right_inv (d.mem_target_of_norm_lt hv.le (by norm_num))] at h

/-- (7.6) is `∞` outside the fixed compact set `B̄(0, ρ + 2D)`, uniformly in `t` (L507). -/
theorem chartHomotopyFun_eq_infty {q : I × EuclideanSpace ℝ (Fin n)}
    (hq : d.ρ + 2 * d.D < ‖q.2‖) : d.chartHomotopyFun q = ∞ := by
  obtain ⟨t, v⟩ := q
  simp only at hq
  unfold chartHomotopyFun
  split_ifs with h2
  · apply pinch_of_le
    set F := d.F₀ (d.φ.symm v)
    have hFv := d.norm_F₀_symm_sub_le h2
    have ht0 : 0 ≤ 1 - (t : ℝ) := sub_nonneg.2 t.2.2
    have hw : v = ((1 - (t : ℝ)) • F + (t : ℝ) • v) - (1 - (t : ℝ)) • (F - v) := by
      simp only [smul_sub, sub_smul, one_smul]
      abel
    have h := norm_sub_le ((1 - (t : ℝ)) • F + (t : ℝ) • v) ((1 - (t : ℝ)) • (F - v))
    rw [← hw, norm_smul, Real.norm_of_nonneg ht0] at h
    nlinarith [mul_nonneg t.2.1 (norm_nonneg (F - v))]
  · rfl

/-- Stabilizers on `Z⁺` lie in `H' = H_{j+1}`, so `C_p = H/H'` acts freely on `Z⁺/H'` (L509). -/
theorem stabilizer_le_H' [T2Space M] {x : M} (hx : x ∈ d.Zplus) :
    AddAction.stabilizer ℤ_[p] x ≤ d.H' :=
  padicStabilizer_le_nextPower_of_not_fixed d.j x (d.notMem_fixH_of_mem_Zplus hx)

/-- (7.9): for depths `ℓ_i → ∞`, the displacement of `K_i = H_{ℓ_i}` on the fixed compact chart
saturation `Q = H · φ⁻¹ B̄(0,2) ⊇ Ω` tends to zero uniformly, and `K_i` keeps `Q` in the chart. -/
theorem eventually_displacement_lt {ℓ : ℕ → ℕ} (hℓ : Tendsto ℓ atTop atTop) {ε : ℝ}
    (hε : 0 < ε) :
    ∀ᶠ i in atTop, ∀ k ∈ padicPowerSubgroup p (ℓ i), ∀ x ∈ d.Q,
      k +ᵥ x ∈ d.φ.source ∧ ‖d.φ (k +ᵥ x) - d.φ x‖ < ε := by
  obtain ⟨V, hV, hVQ⟩ :=
    exists_nhds_chart_displacement (p := p) d.φ d.isCompact_Q d.Q_subset_source hε
  exact (hℓ.eventually (padic_power_subgroups_shrink p V hV)).mono fun i hi k hk x hx =>
    hVQ k (hi hk) x hx

section Homotopy

/-! ### Degree one: the homotopy (7.6) on the compactified chart -/

variable [LocallyCompactSpace M] [FirstCountableTopology M]

theorem continuous_chartHomotopyFun : Continuous d.chartHomotopyFun := by
  set A : Set (I × EuclideanSpace ℝ (Fin n)) := {q | ‖q.2‖ < 2}
  have hA : IsOpen A := isOpen_lt (continuous_norm.comp continuous_snd) continuous_const
  have hF : ContinuousOn (fun q : I × EuclideanSpace ℝ (Fin n) => d.F₀ (d.φ.symm q.2)) A :=
    d.continuousOn_F₀.comp (d.φ.continuousOn_symm.comp continuous_snd.continuousOn
      fun q hq => d.mem_target_of_norm_lt (le_of_lt hq) (by norm_num))
      fun q hq => d.symm_mem_Ω hq
  have hw : ContinuousOn (fun q : I × EuclideanSpace ℝ (Fin n) =>
      (1 - (q.1 : ℝ)) • d.F₀ (d.φ.symm q.2) + (q.1 : ℝ) • q.2) A :=
    ((continuous_const.sub (continuous_subtypeVal.comp continuous_fst)).continuousOn.smul
      hF).add ((continuous_subtypeVal.comp continuous_fst).smul continuous_snd).continuousOn
  have hlt := d.ρ_add_two_D_lt
  refine continuous_iff_continuousAt.2 fun q => ?_
  by_cases hq : ‖q.2‖ < 2
  · have hev : (fun q' : I × EuclideanSpace ℝ (Fin n) =>
        pinch d.ρ ((1 - (q'.1 : ℝ)) • d.F₀ (d.φ.symm q'.2) + (q'.1 : ℝ) • q'.2)) =ᶠ[𝓝 q]
        d.chartHomotopyFun := by
      filter_upwards [hA.mem_nhds hq] with q' hq'
      simp only [chartHomotopyFun, ite_eq_left (show ‖q'.2‖ < 2 from hq')]
    exact ((continuous_pinch d.ρ_pos).continuousAt.comp
      (hw.continuousAt (hA.mem_nhds hq))).congr hev
  · have hq' : d.ρ + 2 * d.D < ‖q.2‖ := by push Not at hq; linarith
    have hev : (fun _ => ∞) =ᶠ[𝓝 q] d.chartHomotopyFun := by
      filter_upwards [(isOpen_lt continuous_const (continuous_norm.comp continuous_snd)).mem_nhds
        hq'] with q' hq'
      exact (d.chartHomotopyFun_eq_infty hq').symm
    exact continuousAt_const.congr hev

/-- The homotopy (7.6) on the compactified chart `I × Sⁿ → Sⁿ`. -/
def chartHomotopy : C(I × OnePoint (EuclideanSpace ℝ (Fin n)), OnePoint (EuclideanSpace ℝ (Fin n)))
    where
  toFun q := q.2.elim ∞ fun v => d.chartHomotopyFun (q.1, v)
  continuous_toFun := continuous_elim_prod d.continuous_chartHomotopyFun fun s hs =>
    ⟨closedBall 0 (d.ρ + 2 * d.D), isClosed_closedBall, isCompact_closedBall _ _, fun t v hv => by
      rw [d.chartHomotopyFun_eq_infty (by simpa using hv)]
      exact mem_of_mem_nhds hs⟩

/-- `f` on the artificial sphere obtained by compactifying coordinate space (L500). -/
def fhat : C(OnePoint (EuclideanSpace ℝ (Fin n)), OnePoint (EuclideanSpace ℝ (Fin n))) :=
  d.chartHomotopy.comp ⟨fun z => (0, z), by fun_prop⟩

@[simp]
theorem fhat_infty : d.fhat ∞ = ∞ := rfl

theorem fhat_coe (v : EuclideanSpace ℝ (Fin n)) :
    d.fhat v = if ‖v‖ < 2 then pinch d.ρ (d.F₀ (d.φ.symm v)) else ∞ := by
  simp [fhat, chartHomotopy, chartHomotopyFun]

/-- `fhat` is `f` read in the chart, and `∞` off the chart. -/
theorem fhat_coe_of_mem_target {v : EuclideanSpace ℝ (Fin n)} (hv : v ∈ d.φ.target) :
    d.fhat v = d.f (d.φ.symm v) := by
  rw [fhat_coe]
  split_ifs with h2
  · simp [f, d.symm_mem_Ω h2]
  · by_contra hne
    have h := (d.mem_of_f_ne_infty (Ne.symm hne)).2
    rw [d.φ.right_inv hv] at h
    linarith [d.ρ_add_two_D_lt]

/-- (7.6): a homotopy rel `∞` from `fhat` to the chart pinch, constant `∞` outside the fixed
compact set `B̄(0, ρ + 2D)`. -/
def homotopy76 : d.fhat.HomotopyRel (pinchMap d.ρ_pos) {∞} where
  toContinuousMap := d.chartHomotopy
  map_zero_left _ := rfl
  map_one_left z := by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v =>
      change d.chartHomotopyFun (1, v) = pinch d.ρ v
      unfold chartHomotopyFun
      split_ifs with h2
      · simp
      · have h2' : 2 ≤ ‖v‖ := not_lt.1 h2
        exact (pinch_of_le (by linarith [d.ρ_add_two_D_lt, d.D_nonneg])).symm
  prop' t z hz := by
    rw [mem_singleton_iff] at hz
    subst hz
    rfl

/-- **Degree one** (L500): `fhat` is homotopic rel `∞` to the identity of `Sⁿ`. -/
theorem fhat_homotopicRel_id : d.fhat.HomotopicRel (ContinuousMap.id _) {∞} :=
  ⟨d.homotopy76.trans (pinchHomotopy d.ρ_pos (by linarith [d.ρ_lt, d.ρplus_lt])).symm⟩

/-- A degree-one consequence: `F₀` vanishes somewhere on `Ω`. -/
theorem exists_F₀_eq_zero (hB : SphereSelfMapSurjective) : ∃ x ∈ d.Ω, d.F₀ x = 0 := by
  obtain ⟨z, hz⟩ := hB n d.fhat d.fhat_homotopicRel_id.homotopic
    ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n)))
  have hz' : z ≠ ∞ := by
    rintro rfl
    exact infty_ne_coe _ hz
  obtain ⟨v, rfl⟩ := OnePoint.ne_infty_iff_exists.1 hz'
  rw [fhat_coe] at hz
  split_ifs at hz with h2
  · have hne : pinch d.ρ (d.F₀ (d.φ.symm v)) ≠ ∞ := by rw [hz]; exact coe_ne_infty _
    have hlt : ‖d.F₀ (d.φ.symm v)‖ < d.ρ := not_le.1 fun h => hne (pinch_of_le h)
    rw [pinch_of_lt hlt, OnePoint.coe_eq_coe, smul_eq_zero] at hz
    refine ⟨d.φ.symm v, d.symm_mem_Ω h2, hz.resolve_left ?_⟩
    exact inv_ne_zero (sub_pos.2 hlt).ne'
  · exact absurd hz (infty_ne_coe _)

/-- `Z⁺ ≠ ∅`, by degree one and the non-contractibility of spheres. -/
theorem Zplus_nonempty (hB : SphereSelfMapSurjective) : d.Zplus.Nonempty := by
  obtain ⟨x, hx, h0⟩ := d.exists_F₀_eq_zero hB
  exact ⟨x, d.mem_Zplus_of_F₀_eq_zero hx h0⟩

/-! ### Continuity of `f`, compactness of `Z⁺`, the labels (7.8) -/

variable [T2Space M]

theorem continuous_f : Continuous d.f := by
  set K := d.φ.source ∩ d.φ ⁻¹' closedBall 0 (d.ρ + 2 * d.D)
  have hlt := d.ρ_add_two_D_lt
  have hK : IsCompact K := d.isCompact_chartBall (by linarith)
  refine continuous_iff_continuousAt.2 fun x => ?_
  by_cases hx : x ∈ d.Ω
  · have hev : (fun y => pinch d.ρ (d.F₀ y)) =ᶠ[𝓝 x] d.f := by
      filter_upwards [d.isOpen_Ω.mem_nhds hx] with y hy
      simp [f, hy]
    exact ((continuous_pinch d.ρ_pos).continuousAt.comp
      (d.continuousOn_F₀.continuousAt (d.isOpen_Ω.mem_nhds hx))).congr hev
  · have hxK : x ∉ K := fun hxK => hx (d.mem_Ω_of_norm_lt hxK.1
      ((mem_closedBall_zero_iff.1 hxK.2).trans_lt (by linarith)))
    have hev : (fun _ => ∞) =ᶠ[𝓝 x] d.f := by
      filter_upwards [hK.isClosed.isOpen_compl.mem_nhds hxK] with y hy
      by_contra hne
      obtain ⟨hs, hφ⟩ := d.mem_of_f_ne_infty (Ne.symm hne)
      exact hy ⟨hs, mem_closedBall_zero_iff.2 hφ.le⟩
    exact continuousAt_const.congr hev

theorem isCompact_Zplus : IsCompact d.Zplus := d.isCompact_carrier d.ρplus_lt

/-- For every closed `C ⊆ Sⁿ` avoiding `∞`, `f⁻¹ C` is a compact subset of `int Z⁺`. -/
theorem preimage_subset_interior_Zplus {C : Set (OnePoint (EuclideanSpace ℝ (Fin n)))}
    (hC : IsClosed C) (hinf : ∞ ∉ C) :
    IsCompact (d.f ⁻¹' C) ∧ d.f ⁻¹' C ⊆ interior d.Zplus := by
  have hW : IsOpen (d.Ω ∩ d.F₀ ⁻¹' ball 0 d.ρplus) :=
    d.continuousOn_F₀.isOpen_inter_preimage d.isOpen_Ω isOpen_ball
  have hWZ : d.Ω ∩ d.F₀ ⁻¹' ball 0 d.ρplus ⊆ interior d.Zplus :=
    interior_maximal (inter_subset_inter_right _ (preimage_mono ball_subset_closedBall)) hW
  have hsub : d.f ⁻¹' C ⊆ interior d.Zplus := fun x hx => by
    obtain ⟨hΩ, hF⟩ := d.f_ne_infty_iff.1 fun h => hinf (h ▸ hx)
    exact hWZ ⟨hΩ, mem_ball_zero_iff.2 (hF.trans d.ρ_lt)⟩
  exact ⟨d.isCompact_Zplus.of_isClosed_subset (hC.preimage d.continuous_f)
    (hsub.trans interior_subset), hsub⟩

/-- (7.8): `f⁻¹ B̄(y,u)` is compact and lies inside `int Z⁺` (L527). -/
theorem label_preimage :
    IsCompact (d.f ⁻¹' {z | roundDist d.y z ≤ d.u}) ∧
      d.f ⁻¹' {z | roundDist d.y z ≤ d.u} ⊆ interior d.Zplus := by
  have hc : Continuous fun z : OnePoint (EuclideanSpace ℝ (Fin n)) => roundDist d.y z :=
    continuous_roundDist_left _
  have hu : d.u < 2 := d.u_lt.trans_eq d.roundDist_y_infty
  refine d.preimage_subset_interior_Zplus (isClosed_le hc continuous_const) fun h => ?_
  have h' : roundDist d.y ∞ ≤ d.u := h
  rw [d.roundDist_y_infty] at h'
  exact absurd (h'.trans_lt hu) (lt_irrefl 2)

end Homotopy

end Action

end FixedData

/-! ### Existence -/

section Existence

variable (hMon : PointwisePeriodicIsPeriodic) {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type}
  [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
  [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
  [AddAction ℤ_[p] M] [ContinuousVAdd ℤ_[p] M] [FaithfulVAdd ℤ_[p] M]
include hMon

/-- The data `(x₀, φ, H, D)` of (7.1) exist for an effective action (L458–466). -/
theorem exists_chartData : Nonempty (ChartData p n M) := by
  obtain ⟨x₀, hx₀⟩ := exists_stabilizer_eq_bot (p := p) hMon (n := n) (M := M)
  obtain ⟨φ, hx₀s, hφx₀, hball⟩ := exists_chart_ball (n := n) x₀
  have hsub : closedBall (0 : EuclideanSpace ℝ (Fin n)) 2 ⊆ φ.target := fun v hv =>
    hball (mem_ball_zero_iff.2 ((mem_closedBall_zero_iff.1 hv).trans_lt (by norm_num)))
  have hK : IsCompact (φ.source ∩ φ ⁻¹' closedBall 0 2) := by
    rw [← φ.symm_image_eq_source_inter_preimage hsub]
    exact (isCompact_closedBall 0 2).image_of_continuousOn (φ.continuousOn_symm.mono hsub)
  obtain ⟨V, hV, hVK⟩ := exists_nhds_chart_displacement (p := p) φ hK inter_subset_left
    (by norm_num : (0 : ℝ) < 1 / 128)
  obtain ⟨j, hj⟩ := (padic_power_subgroups_shrink p V hV).exists
  exact ⟨{
    x₀ := x₀
    stabilizer_x₀ := hx₀
    φ := φ
    x₀_mem_source := hx₀s
    φ_x₀ := hφx₀
    ball_subset_target := hball
    j := j
    D := 1 / 128
    D_nonneg := by norm_num
    D_lt := by norm_num
    vadd_mem_source := fun h hh x hx hx2 =>
      (hVK h (hj hh) x ⟨hx, mem_closedBall_zero_iff.2 hx2⟩).1
    displacement_le := fun h hh x hx hx2 =>
      (hVK h (hj hh) x ⟨hx, mem_closedBall_zero_iff.2 hx2⟩).2.le }⟩

/-- **Section 7**: an effective jointly continuous `ℤ_[p]`-action on a connected manifold without
boundary has the fixed data `HSFormal.FixedData`, given Montgomery's theorem. -/
theorem exists_fixedData : Nonempty (FixedData p n M) := by
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨c⟩ := exists_chartData (p := p) (n := n) (M := M) hMon
  obtain ⟨ρplus, hρ0, hρ1, hfix⟩ := c.exists_ρplus
  obtain ⟨m, ρt, hU, hvadd⟩ := exists_equivariant_sphere_map c.j (c.isCompact_carrier hρ1)
    fun x hx => c.notMem_fixH_of_mem_carrier hfix hx
  have hd : roundDist (pinch (ρplus / 2) (0 : EuclideanSpace ℝ (Fin n))) ∞ = 2 := by
    rw [pinch_zero (by positivity), roundDist_zero_infty]
  exact ⟨{ c with
    ρplus := ρplus
    ρplus_pos := hρ0
    ρplus_lt := hρ1
    notMem_fixH := hfix
    ρ := ρplus / 2
    ρ_pos := by positivity
    ρ_lt := half_lt_self hρ0
    m := m
    ρtilde := ρt
    ρtilde_spec := hU
    ρtilde_vadd := hvadd
    r := 1 / 2
    R := 1
    t := 3 / 2
    u := 7 / 4
    r_pos := by norm_num
    r_lt_R := by norm_num
    R_lt_t := by norm_num
    t_lt_u := by norm_num
    u_lt := by rw [hd]; norm_num }⟩

end Existence

end HSFormal

end
end

end _Consolidated_014

-- Source: HSFormal.IntegrationControl
section _Consolidated_015

@[expose] public section

/-!
# The control target of Section 7 as a compact metric `C_p`-space

* `HSFormal.RoundSphere n`: the target sphere `Sⁿ = OnePoint ℝⁿ` with the round metric
  `HSFormal.roundDist` as a `MetricSpace`. Its topology is the `OnePoint` topology by construction
  (`RoundSphere.topology_eq`); it is compact, and every monoid acts trivially on it.
* `Circle` acts on `T = S^{2m-1} ⊆ ℂ^m` (and on `ℂ^m`) by scalars, freely and isometrically;
  subgroups of isometric actions are isometric.
* `HSFormal.LabelSpace m n = T × Sⁿ` with the maximum product metric (L70) is the compact
  isometric label space of §§8–11.
* `FixedData.Cp ⊆ S¹`, the image of the quotient character `FixedData.χ : H → C_p` (L517), has
  order `p`; `Z₀`, `Z = T × Z₀`, `f` and `ρ̃` are transported to `Sⁿ` and `T × Sⁿ`.

The stereographic identification `roundSphere` uses an arbitrary linear `hyperplaneEquiv`. Only
its being a homeomorphism and `roundDist_zero_infty` are used downstream (L519–527); the cube
`Q_n ⊆ {d(y,·) < R}` of §11 needs only continuity (`exists_norm_lt_roundDist_lt`).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Metric OnePoint Topology Pointwise

namespace HSFormal

/-! ### The round sphere -/

/-- The target sphere `Sⁿ = OnePoint ℝⁿ`, to be equipped with the round metric. -/
def RoundSphere (n : ℕ) : Type := OnePoint (EuclideanSpace ℝ (Fin n))

namespace RoundSphere

variable {n : ℕ}

instance : TopologicalSpace (RoundSphere n) := inferInstanceAs (TopologicalSpace (OnePoint _))

/-- The identity `Sⁿ → OnePoint ℝⁿ`. -/
def toOnePoint : RoundSphere n ≃ₜ OnePoint (EuclideanSpace ℝ (Fin n)) := Homeomorph.refl _

/-- The round metric, pulled back from the unit sphere of `ℝⁿ⁺¹`, with the `OnePoint` topology. -/
instance : MetricSpace (RoundSphere n) :=
  ((roundSphere n).isEmbedding.comp toOnePoint.isEmbedding).comapMetricSpace _

theorem dist_eq (z z' : RoundSphere n) : dist z z' = roundDist (toOnePoint z) (toOnePoint z') :=
  rfl

/-- The round metric induces the `OnePoint` topology. -/
theorem topology_eq :
    (UniformSpace.toTopologicalSpace : TopologicalSpace (RoundSphere n)) =
      (inferInstance : TopologicalSpace (OnePoint (EuclideanSpace ℝ (Fin n)))) :=
  rfl

theorem isometry_roundSphere : Isometry fun z : RoundSphere n ↦ roundSphere n (toOnePoint z) :=
  Isometry.of_dist_eq fun _ _ ↦ rfl

instance : CompactSpace (RoundSphere n) := inferInstanceAs (CompactSpace (OnePoint _))

/-- `∞`. -/
def infty : RoundSphere n := toOnePoint.symm ∞

/-- `0` and `∞` are antipodal. -/
theorem dist_zero_infty :
    dist (toOnePoint.symm ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))))
      infty = 2 :=
  roundDist_zero_infty n

/-- The control coordinate `Sⁿ` carries the trivial action (`C_p` acts on `T` only, L546). -/
instance (priority := high) {G : Type*} [Monoid G] : SMul G (RoundSphere n) where
  smul _ z := z

instance {G : Type*} [Monoid G] : MulAction G (RoundSphere n) where
  one_smul _ := rfl
  mul_smul _ _ _ := rfl

@[simp]
theorem smul_eq {G : Type*} [Monoid G] (g : G) (z : RoundSphere n) : g • z = z := rfl

instance {G : Type*} [Monoid G] : IsIsometricSMul G (RoundSphere n) :=
  ⟨fun _ ↦ isometry_id⟩

end RoundSphere

/-- Points near `0` are round-close to `0` (used for the cube `Q_n` of §11). -/
theorem exists_norm_lt_roundDist_lt {n : ℕ} {R : ℝ} (hR : 0 < R) :
    ∃ δ > 0, ∀ v : EuclideanSpace ℝ (Fin n), ‖v‖ < δ →
      roundDist ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n)))
        (v : OnePoint (EuclideanSpace ℝ (Fin n))) < R := by
  have hc : Continuous fun v : EuclideanSpace ℝ (Fin n) ↦
      roundDist ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n)))
        (v : OnePoint (EuclideanSpace ℝ (Fin n))) :=
    (continuous_roundDist_left _).comp OnePoint.continuous_coe
  obtain ⟨δ, hδ, h⟩ := Metric.continuousAt_iff.1 hc.continuousAt R hR
  refine ⟨δ, hδ, fun v hv ↦ ?_⟩
  have := h (x := v) (by rwa [dist_zero_right])
  simpa [roundDist, Real.dist_eq] using (le_abs_self _).trans_lt this

/-! ### Isometric scalar actions of the circle -/

section Circle

/-- A subgroup of an isometric action acts isometrically. -/
instance subgroup_isIsometricSMul {G X : Type*} [Group G] [PseudoEMetricSpace X] [MulAction G X]
    [IsIsometricSMul G X] (S : Subgroup G) : IsIsometricSMul S X :=
  ⟨fun c ↦ isometry_smul X (c : G)⟩

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E]

instance circle_isIsometricSMul : IsIsometricSMul Circle E :=
  ⟨fun z ↦ Isometry.of_dist_eq fun a b ↦ by rw [dist_eq_norm, ← smul_sub, Circle.norm_smul,
    dist_eq_norm]⟩

/-- `S¹` acts on the unit sphere by scalars. -/
instance circleSphereAction : MulAction Circle (sphere (0 : E) 1) where
  smul z v := ⟨z • (v : E), by rw [mem_sphere_zero_iff_norm, Circle.norm_smul,
    norm_eq_of_mem_sphere]⟩
  one_smul v := Subtype.ext (one_smul Circle (v : E))
  mul_smul z w v := Subtype.ext (mul_smul z w (v : E))

@[simp]
theorem coe_circle_smul_sphere (z : Circle) (v : sphere (0 : E) 1) :
    ((z • v : sphere (0 : E) 1) : E) = z • (v : E) :=
  rfl

instance circle_isIsometricSMul_sphere : IsIsometricSMul Circle (sphere (0 : E) 1) :=
  ⟨fun z ↦ Isometry.of_dist_eq fun a b ↦ by
    rw [Subtype.dist_eq, Subtype.dist_eq, coe_circle_smul_sphere, coe_circle_smul_sphere,
      dist_smul]⟩

/-- Scalars act freely off zero. -/
theorem circle_smul_eq_self_iff {z : Circle} {v : E} (hv : v ≠ 0) : z • v = v ↔ z = 1 := by
  refine ⟨fun h ↦ ?_, fun h ↦ h ▸ one_smul _ v⟩
  have h1 : ((z : ℂ) - 1) • v = 0 := by rw [sub_smul, one_smul, ← Circle.smul_def, h, sub_self]
  exact Circle.coe_injective (by
    rw [Circle.coe_one]; exact sub_eq_zero.1 ((smul_eq_zero.1 h1).resolve_right hv))

/-- `S¹` acts freely on the unit sphere (L517). -/
theorem eq_one_of_smul_sphere_eq {z : Circle} {v : sphere (0 : E) 1} (h : z • v = v) : z = 1 :=
  (circle_smul_eq_self_iff (ne_zero_of_mem_unit_sphere v)).1 (congrArg Subtype.val h)

/-- The unit sphere is invariant under the circle. -/
theorem circle_smul_sphere (z : Circle) : z • sphere (0 : E) 1 = sphere (0 : E) 1 := by
  ext v
  simp only [mem_sphere_zero_iff_norm]
  refine ⟨?_, fun hv ↦ ⟨z⁻¹ • v, by rwa [mem_sphere_zero_iff_norm, Circle.norm_smul],
    smul_inv_smul z v⟩⟩
  rintro ⟨w, hw, rfl⟩
  rw [mem_sphere_zero_iff_norm] at hw
  exact (Circle.norm_smul z w).trans hw

end Circle

/-! ### The label space `T × Sⁿ` -/

/-- The compact label space `T × Sⁿ`, `T = S^{2m-1} ⊆ ℂ^m`, with the maximum product metric (L70)
and `S¹` acting on `T` by scalars. -/
abbrev LabelSpace (m n : ℕ) := sphere (0 : EuclideanSpace ℂ (Fin m)) 1 × RoundSphere n

section Label

variable {m n : ℕ}

example : CompactSpace (LabelSpace m n) := inferInstance
example : IsIsometricSMul Circle (LabelSpace m n) := inferInstance

instance (S : Subgroup Circle) : MulAction S (RoundSphere n) := RoundSphere.instMulAction

/-- `IsIsometricSMul` for the scalar action induced by the `MulAction` instance above (it agrees
with the trivial `SMul` instance, but only up to unfolding instance definitions). -/
instance isIsometricSMul_subgroup_roundSphere (S : Subgroup Circle) :
    @IsIsometricSMul S (RoundSphere n) _ (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction) :=
  ⟨fun _ ↦ isometry_id⟩

instance (S : Subgroup Circle) : MulAction S (LabelSpace m n) := inferInstance

instance (S : Subgroup Circle) : IsIsometricSMul S (LabelSpace m n) := inferInstance

/-- The same instance for the scalar action induced by the `MulAction` instance above (the two
`SMul` instances agree, but only up to unfolding `inferInstanceAs`-generated definitions). -/
instance isIsometricSMul_subgroup_labelSpace (S : Subgroup Circle) :
    @IsIsometricSMul S (LabelSpace m n) _ (@SemigroupAction.toSMul _ _ _ MulAction.toSemigroupAction) :=
  ⟨fun c ↦ isometry_smul (LabelSpace m n) (c : Circle)⟩

/-- Products `T × S` are invariant under any action trivial on `Sⁿ`. -/
theorem smul_univ_prod {G T : Type*} [Group G] [MulAction G T] (g : G) (S : Set (RoundSphere n)) :
    g • ((univ : Set T) ×ˢ S) = univ ×ˢ S := by
  ext ⟨t, z⟩
  refine ⟨?_, fun h ↦ ⟨(g⁻¹ • t, z), ⟨mem_univ _, h.2⟩, by simp⟩⟩
  rintro ⟨⟨t', z'⟩, ⟨-, hz⟩, h⟩
  simp only [Prod.smul_mk, RoundSphere.smul_eq, Prod.mk.injEq] at h
  exact ⟨mem_univ _, h.2 ▸ hz⟩

/-- The sphere coordinate `T × Sⁿ → Sⁿ` is `1`-Lipschitz and invariant. -/
theorem lipschitzWith_snd : LipschitzWith 1 (Prod.snd : LabelSpace m n → RoundSphere n) :=
  LipschitzWith.prod_snd

theorem snd_smul {G : Type*} [Monoid G] [MulAction G (sphere (0 : EuclideanSpace ℂ (Fin m)) 1)]
    (g : G) (x : LabelSpace m n) : (g • x).2 = x.2 :=
  rfl

end Label

/-! ### Transport of the fixed data -/

namespace FixedData

variable {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type*} [TopologicalSpace M] [AddAction ℤ_[p] M]
  (d : FixedData p n M)

/-- `C_p = χ(H) ⊆ S¹`, the image of the quotient character (L517). -/
def Cp : Subgroup Circle := (tailChar p d.j).range

/-- The quotient character `χ : H → C_p` (L517). -/
def χ : PadicTail p d.j →* d.Cp := (tailChar p d.j).rangeRestrict

@[simp]
theorem coe_χ (g : PadicTail p d.j) : (d.χ g : Circle) = padicChar p d.j g.val := rfl

theorem χ_surjective : Function.Surjective d.χ := MonoidHom.rangeRestrict_surjective _

/-- `ker χ = H'` (L509). -/
theorem χ_eq_one_iff {g : PadicTail p d.j} : d.χ g = 1 ↔ g.val ∈ d.H' := by
  rw [← padicChar_eq_one_iff, ← coe_χ, OneMemClass.coe_eq_one]

theorem pow_eq_one_of_mem_Cp {z : Circle} (hz : z ∈ d.Cp) : z ^ p = 1 := by
  obtain ⟨g, rfl⟩ := hz
  exact padicChar_pow_eq_one g.val_mem

theorem exists_χ_ne_one : ∃ g : PadicTail p d.j, d.χ g ≠ 1 := by
  by_contra! h
  have hle : padicPowerSubgroup p d.j ≤ d.H' := fun a ha ↦
    d.χ_eq_one_iff.1 (h (PadicTail.mk a ha))
  exact absurd ((padicPowerSubgroup_le_iff _ _).1 hle) (by omega)

instance : Finite d.Cp := by
  refine Set.finite_coe_iff.2 ((Set.finite_range fun a : ZMod (p ^ (d.j + 1)) ↦
    ZMod.toCircle a).subset ?_)
  rintro _ ⟨g, rfl⟩
  exact ⟨_, rfl⟩

/-- `|C_p| = p`. -/
theorem card_Cp : Nat.card d.Cp = p := by
  have hp := (Fact.out : p.Prime)
  obtain ⟨g, hg⟩ := d.exists_χ_ne_one
  refine le_antisymm ?_ ?_
  · have hinj : Function.Injective fun z : d.Cp ↦ ((z : Circle) : ℂ) :=
      Circle.coe_injective.comp Subtype.val_injective
    calc Nat.card d.Cp ≤ Nat.card (Polynomial.nthRoots p (1 : ℂ)).toFinset := by
          refine Nat.card_le_card_of_injective (fun z ↦ ⟨((z : Circle) : ℂ), ?_⟩) fun a b h ↦
            hinj (by simpa using h)
          rw [Multiset.mem_toFinset, Polynomial.mem_nthRoots hp.pos, ← Circle.coe_one,
            ← d.pow_eq_one_of_mem_Cp z.2]
          exact (map_pow Circle.coeHom _ p).symm
      _ = (Polynomial.nthRoots p (1 : ℂ)).toFinset.card := Nat.card_eq_finsetCard _
      _ ≤ Multiset.card (Polynomial.nthRoots p (1 : ℂ)) := Multiset.toFinset_card_le _
      _ ≤ p := Polynomial.card_nthRoots p 1
  · have hpow : d.χ g ^ p = 1 := Subtype.ext (d.pow_eq_one_of_mem_Cp (d.χ g).2)
    calc p = orderOf (d.χ g) := (orderOf_eq_prime hpow hg).symm
      _ ≤ Nat.card d.Cp := orderOf_le_card

/-- `C_p` acts freely on `T` (L517). -/
theorem Cp_smul_eq_iff {c : d.Cp} {v : sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1} :
    c • v = v ↔ c = 1 :=
  ⟨fun h ↦ Subtype.ext (eq_one_of_smul_sphere_eq h), fun h ↦ h ▸ one_smul _ v⟩

/-- `y = s_ρ(0)` on the round sphere. -/
def yS : RoundSphere n := RoundSphere.toOnePoint.symm d.y

theorem dist_yS_infty : dist d.yS RoundSphere.infty = 2 := d.roundDist_y_infty

/-- `Z₀ = {z : d(y,z) ≥ R}` (7.8) for the round metric. -/
def Z₀S : Set (RoundSphere n) := {z | d.R ≤ dist d.yS z}

theorem Z₀S_eq : d.Z₀S = RoundSphere.toOnePoint ⁻¹' d.Z₀ := rfl

theorem Z₀S_eq_compl_ball : d.Z₀S = (ball d.yS d.R)ᶜ := by
  ext z
  simp [Z₀S, dist_comm]

theorem isClosed_Z₀S : IsClosed d.Z₀S := by
  rw [Z₀S_eq_compl_ball]
  exact isOpen_ball.isClosed_compl

theorem infty_mem_Z₀S : RoundSphere.infty ∈ d.Z₀S := by
  change d.R ≤ dist d.yS RoundSphere.infty
  rw [dist_yS_infty]
  linarith [d.R_lt_t, d.t_lt_u, d.u_lt.trans_eq d.roundDist_y_infty]

/-- The fixed exterior `Z = T × Z₀` (7.8) in the label space. -/
def ZS : Set (LabelSpace d.m n) := univ ×ˢ d.Z₀S

theorem isClosed_ZS : IsClosed d.ZS := isClosed_univ.prod d.isClosed_Z₀S

theorem smul_ZS {G : Type*} [Group G] [MulAction G (sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1)]
    (g : G) : g • d.ZS = d.ZS :=
  smul_univ_prod g _

/-- The fixed exterior `Z = T × Z₀ ⊆ ℂ^m × Sⁿ` of FixedData, for the round metric. -/
def Zamb : Set (EuclideanSpace ℂ (Fin d.m) × RoundSphere n) := d.T ×ˢ d.Z₀S

theorem Zamb_eq : d.Zamb = Prod.map id RoundSphere.toOnePoint ⁻¹' d.Z := rfl

theorem isCompact_T : IsCompact d.T := isCompact_sphere 0 1

theorem isClosed_Zamb : IsClosed d.Zamb := isClosed_sphere.prod d.isClosed_Z₀S

theorem smul_Zamb (z : Circle) : z • d.Zamb = d.Zamb := by
  ext ⟨v, w⟩
  refine ⟨?_, fun h ↦ ⟨(z⁻¹ • v, w), ⟨?_, h.2⟩, Prod.ext (smul_inv_smul z v) rfl⟩⟩
  · rintro ⟨⟨v', w'⟩, ⟨hv, hw⟩, h⟩
    simp only [Prod.smul_mk, RoundSphere.smul_eq, Prod.mk.injEq] at h
    exact ⟨h.1 ▸ (circle_smul_sphere z).subset (smul_mem_smul_set hv), h.2 ▸ hw⟩
  · have := (circle_smul_sphere z⁻¹).subset (smul_mem_smul_set (a := z⁻¹) h.1)
    exact this

/-- `Z⁺` as an `H`-invariant subset. -/
def ZplusAction : SubMulAction (PadicTail p d.j) M where
  carrier := d.Zplus
  smul_mem' g _ hx := (d.vadd_mem_carrier_iff g.val_mem).2 hx

/-- `f : M → Sⁿ` (7.5) with the round metric on the target. -/
def fS (x : M) : RoundSphere n := RoundSphere.toOnePoint.symm (d.f x)

theorem fS_smul (g : PadicTail p d.j) (x : M) : d.fS (g • x) = d.fS x :=
  congrArg RoundSphere.toOnePoint.symm (d.f_vadd g.val_mem x)

/-- `ρ̃ : Z⁺ → T` (7.7). -/
def ρS (x : d.ZplusAction) : sphere (0 : EuclideanSpace ℂ (Fin d.m)) 1 :=
  ⟨d.ρtilde x, d.ρtilde_mem_T x.2⟩

theorem continuous_ρS : Continuous d.ρS :=
  (continuousOn_iff_continuous_domRestrict.1 d.continuousOn_ρtilde).subtype_mk _

/-- (7.7): `ρ̃(hx) = χ(h) ρ̃(x)`. -/
theorem ρS_smul (g : PadicTail p d.j) (x : d.ZplusAction) : d.ρS (g • x) = d.χ g • d.ρS x :=
  Subtype.ext (d.ρtilde_vadd _ g.val_mem x)

/-- The labels `(ρ̃, f) : Z⁺ → T × Sⁿ` of §§8–10, equivariant through `χ`. -/
def labelMap (x : d.ZplusAction) : LabelSpace d.m n := (d.ρS x, d.fS x)

theorem labelMap_smul (g : PadicTail p d.j) (x : d.ZplusAction) :
    d.labelMap (g • x) = d.χ g • d.labelMap x :=
  Prod.ext (d.ρS_smul g x) (d.fS_smul g x)

section Continuity

variable [ContinuousVAdd ℤ_[p] M] [LocallyCompactSpace M] [FirstCountableTopology M] [T2Space M]

theorem continuous_fS : Continuous d.fS :=
  RoundSphere.toOnePoint.symm.continuous.comp d.continuous_f

theorem continuous_labelMap : Continuous d.labelMap :=
  d.continuous_ρS.prodMk (d.continuous_fS.comp continuous_subtypeVal)

/-- (7.8): `f⁻¹ B̄(y,u)` is compact and lies in `int Z⁺` (L527). -/
theorem label_preimage_closedBall :
    IsCompact (d.fS ⁻¹' closedBall d.yS d.u) ∧ d.fS ⁻¹' closedBall d.yS d.u ⊆ interior d.Zplus := by
  have h : d.fS ⁻¹' closedBall d.yS d.u = d.f ⁻¹' {z | roundDist d.y z ≤ d.u} := by
    ext x
    change roundDist (d.f x) d.y ≤ d.u ↔ roundDist d.y (d.f x) ≤ d.u
    rw [roundDist, roundDist, dist_comm]
  rw [h]
  exact d.label_preimage

end Continuity

end FixedData

end HSFormal

end
end

end _Consolidated_015

-- Source: HSFormal.Reduction
section _Consolidated_016

@[expose] public section

/-!
# Section 12: Hilbert–Smith from the p-adic exclusion

This file proves the reduction of Section 12 of `fullHS_final.md` (L1130–1132): the
boundaryless Hilbert–Smith statement `HSFormal.HilbertSmith` follows from the proposed
p-adic exclusion `HSFormal.PadicExclusion` together with the three published inputs
`HSFormal.NSSIsLie` [Gol10, §8], `HSFormal.CompactNonLieContainsPadic` [Lee97, Thm 3.1] and
`HSFormal.UniformNewman` [Pa18, Theorem (Newman)], all passed as explicit hypotheses.

* `HSFormal.false_of_padic_hom`: a continuous injective `ℤ_[p] → C` into a group acting
  effectively pulls the action back to an effective `ℤ_[p]`-action (L1130).
* `HSFormal.isLieGroup_of_isCompact`: every compact subgroup is Lie (L1130).
* `HSFormal.noSmallSubgroups_of_metric`: no small subgroups, for a compatible metric (L1132).
* `HSFormal.hilbertSmith_of_padicExclusion`: the main reduction.
* `HSFormal.padicExclusion_of_hilbertSmith`: the (unconditional) converse, a sanity check that
  the two statements are not vacuous; hence `HSFormal.hilbertSmith_iff_padicExclusion`.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

open Set Filter
open scoped Topology

namespace HSFormal

section PadicPullback

variable {p : ℕ} [Fact p.Prime] {C M : Type*} [Monoid C] [MulAction C M]

/-- The additive `ℤ_[p]`-action on `M` pulled back along a homomorphism `ι : ℤ_[p] → C`. -/
abbrev padicActionOfHom (ι : Multiplicative ℤ_[p] →* C) : AddAction ℤ_[p] M where
  vadd a x := ι (Multiplicative.ofAdd a) • x
  zero_vadd x := show ι (Multiplicative.ofAdd 0) • x = x by
    rw [ofAdd_zero, map_one, one_smul]
  add_vadd a b x := show ι (Multiplicative.ofAdd (a + b)) • x =
      ι (Multiplicative.ofAdd a) • ι (Multiplicative.ofAdd b) • x by
    rw [ofAdd_add, map_mul, mul_smul]

end PadicPullback

/-- A continuous injective homomorphism `ℤ_[p] → C` into a group acting continuously and
effectively on a connected manifold contradicts the p-adic exclusion (L1130). -/
theorem false_of_padic_hom (hP : PadicExclusion) {p : ℕ} [Fact p.Prime] {n : ℕ} {M : Type}
    [TopologicalSpace M]
    [T2Space M] [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [ConnectedSpace M] {C : Type} [Monoid C] [TopologicalSpace C] [MulAction C M]
    [ContinuousSMul C M] [FaithfulSMul C M] (ι : Multiplicative ℤ_[p] →* C)
    (hcont : Continuous ι) (hinj : Function.Injective ι) : False := by
  let : AddAction ℤ_[p] M := padicActionOfHom ι
  have : ContinuousVAdd ℤ_[p] M :=
    ⟨(hcont.comp (continuous_ofAdd.comp continuous_fst)).smul continuous_snd⟩
  refine hP p n M ⟨fun {a b} h => ?_⟩
  exact Multiplicative.ofAdd.injective (hinj (eq_of_smul_eq_smul (α := M) h))

section Reduction

variable {n : ℕ} {M : Type} {G : Type} [Group G] [TopologicalSpace G] [IsTopologicalGroup G]
  [T2Space G] [SecondCountableTopology G]

/-- **Step 12.R1** (L1130). For an effective action on a connected manifold, every compact
subgroup is a Lie group, by [Lee97, Thm 3.1] and the p-adic exclusion. -/
theorem isLieGroup_of_isCompact (hLee : CompactNonLieContainsPadic) (hP : PadicExclusion)
    [TopologicalSpace M] [T2Space M] [SecondCountableTopology M]
    [ChartedSpace (EuclideanSpace ℝ (Fin n)) M] [ConnectedSpace M]
    [MulAction G M] [ContinuousSMul G M] [FaithfulSMul G M]
    (K : Subgroup G) (hK : IsCompact (K : Set G)) : IsLieGroup K := by
  by_contra hnot
  have : CompactSpace K := isCompact_iff_compactSpace.mp hK
  have : SecondCountableTopology K := inferInstanceAs (SecondCountableTopology (K : Set G))
  obtain ⟨p, _, ι, hcont, hinj⟩ := hLee n M K hnot
  exact false_of_padic_hom hP (n := n) (M := M) ι hcont hinj

/-- **Step 12.R2** (L1132), for a compatible metric on `M`: the group has no small subgroups.
Take a compact neighbourhood `K` of a point and `U = interior K`, the Newman threshold `ε` on
`U`, an identity neighbourhood `V` moving `K` by less than `ε`, and a compact identity
neighbourhood `W ⊆ V`. The closure of a subgroup inside `W` is compact, hence Lie, hence acts
trivially, hence is trivial. -/
theorem noSmallSubgroups_of_metric (hLee : CompactNonLieContainsPadic)
    (hNewman : UniformNewman) (hP : PadicExclusion) [LocallyCompactSpace G]
    [MetricSpace M] [SecondCountableTopology M] [ChartedSpace (EuclideanSpace ℝ (Fin n)) M]
    [ConnectedSpace M] [MulAction G M] [ContinuousSMul G M] [FaithfulSMul G M] :
    NoSmallSubgroups G := by
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  obtain ⟨x₀⟩ : Nonempty M := inferInstance
  obtain ⟨K, hK, hKx⟩ := exists_compact_mem_nhds x₀
  obtain ⟨ε, hε, hN⟩ := hNewman n M (interior K) isOpen_interior
    ⟨x₀, mem_interior_iff_mem_nhds.2 hKx⟩
  obtain ⟨V, hV, hmove⟩ := exists_mem_nhds_uniform_displacement (G := G) hK hε
  obtain ⟨W, hW, hWV, hWc⟩ := local_compact_nhds hV
  refine ⟨W, hW, fun S hS => ?_⟩
  set T := S.topologicalClosure
  have hTW : (T : Set G) ⊆ W := by
    rw [Subgroup.topologicalClosure_coe]
    exact closure_minimal hS hWc.isClosed
  have hTc : IsCompact (T : Set G) := hWc.of_isClosed_subset S.isClosed_topologicalClosure hTW
  have hLie : IsLieGroup T := isLieGroup_of_isCompact hLee hP (n := n) (M := M) T hTc
  have : CompactSpace T := isCompact_iff_compactSpace.mp hTc
  have : SecondCountableTopology T := inferInstanceAs (SecondCountableTopology (T : Set G))
  have htriv : ∀ (c : T) (x : M), c • x = x :=
    hN T hLie fun c x hx => hmove c (hWV (hTW c.2)) x (interior_subset hx)
  refine (Subgroup.eq_bot_iff_forall S).2 fun g hg => ?_
  refine eq_of_smul_eq_smul (α := M) fun x => ?_
  rw [one_smul]
  exact htriv ⟨g, S.le_topologicalClosure hg⟩ x

end Reduction

/-- **Section 12** (L1130–1132): the boundaryless Hilbert–Smith statement follows from the p-adic
exclusion and the published inputs [Gol10, §8], [Lee97, Thm 3.1] and [Pa18, Theorem (Newman)]. -/
theorem hilbertSmith_of_padicExclusion (hNSS : NSSIsLie) (hLee : CompactNonLieContainsPadic)
    (hNewman : UniformNewman) (hP : PadicExclusion) : HilbertSmith := by
  intro n M _ _ _ _ _ G _ _ _ _ _ _ _ _ _
  refine hNSS G ?_
  have : LocallyCompactSpace M := ChartedSpace.locallyCompactSpace (EuclideanSpace ℝ (Fin n)) M
  let : MetricSpace M := TopologicalSpace.metrizableSpaceMetric M
  exact noSmallSubgroups_of_metric (n := n) (M := M) hLee hNewman hP

section Converse

variable (p : ℕ) [Fact p.Prime]

/-- `{0}` is not open in `ℤ_[p]`. -/
theorem padicInt_not_isOpen_singleton_zero : ¬ IsOpen ({0} : Set ℤ_[p]) := by
  intro h
  obtain ⟨ε, hε, hball⟩ := Metric.isOpen_iff.1 h 0 rfl
  have hp1 : (1 : ℝ) < p := by exact_mod_cast (Fact.out : p.Prime).one_lt
  obtain ⟨k, hk⟩ := exists_pow_lt_of_lt_one hε (inv_lt_one_of_one_lt₀ hp1)
  have hmem : (p : ℤ_[p]) ^ k ∈ Metric.ball (0 : ℤ_[p]) ε := by
    rw [mem_ball_zero_iff, PadicInt.norm_p_pow, zpow_neg, zpow_natCast, ← inv_pow]
    exact hk
  have h0 : (p : ℤ_[p]) ^ k = 0 := hball hmem
  exact pow_ne_zero k (Nat.cast_ne_zero.2 (Fact.out : p.Prime).ne_zero) h0


/-- `ℤ_[p]` admits no charted-space structure modelled on any `ℝ^d`. -/
theorem padicInt_not_chartedSpace (d : ℕ)
    (cs : ChartedSpace (EuclideanSpace ℝ (Fin d)) (Multiplicative ℤ_[p])) : False := by
  have : TotallyDisconnectedSpace (Multiplicative ℤ_[p]) :=
    inferInstanceAs (TotallyDisconnectedSpace ℤ_[p])
  set e := chartAt (EuclideanSpace ℝ (Fin d)) (1 : Multiplicative ℤ_[p])
  have hx : (1 : Multiplicative ℤ_[p]) ∈ e.source := mem_chart_source _ _
  rcases Nat.eq_zero_or_pos d with rfl | hd
  · have hsrc : e.source = {1} := Subset.antisymm
      (fun y hy => e.injOn hy hx (Subsingleton.elim _ _)) (singleton_subset_iff.2 hx)
    exact padicInt_not_isOpen_singleton_zero p (hsrc ▸ e.open_source)
  · obtain ⟨r, hr, hball⟩ := Metric.isOpen_iff.1 e.open_target _ (e.map_source hx)
    set v : EuclideanSpace ℝ (Fin d) := EuclideanSpace.single ⟨0, hd⟩ (r / 2)
    have hv : ‖v‖ = r / 2 := by
      simp [v, PiLp.norm_single, abs_of_pos hr]
    have hy : e 1 + v ∈ Metric.ball (e 1) r := by
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left, hv]
      linarith
    have hpc : IsPreconnected (e.symm '' Metric.ball (e 1) r) :=
      (convex_ball _ _).isPreconnected.image _ (e.continuousOn_symm.mono hball)
    have heq := hpc.subsingleton (mem_image_of_mem _ (Metric.mem_ball_self hr))
      (mem_image_of_mem _ hy)
    have hv0 : v = 0 := by
      have := e.symm.injOn (by rw [e.symm_source]; exact e.map_source hx)
        (by rw [e.symm_source]; exact hball hy) heq
      simpa using this
    have : r / 2 = 0 := by rw [← hv, hv0, norm_zero]
    linarith

/-- `ℤ_[p]` is not a Lie group. -/
theorem not_isLieGroup_padicInt : ¬ IsLieGroup (Multiplicative ℤ_[p]) :=
  fun ⟨d, cs, _⟩ => padicInt_not_chartedSpace p d cs

/-- Sanity check of the statements: `HilbertSmith` implies `PadicExclusion`. -/
theorem padicExclusion_of_hilbertSmith (h : HilbertSmith) : PadicExclusion := by
  intro p _ n M _ _ _ _ _ _ _ hfaith
  have : ContinuousSMul (Multiplicative ℤ_[p]) M :=
    ⟨(continuous_toAdd.comp continuous_fst).vadd continuous_snd⟩
  have : FaithfulSMul (Multiplicative ℤ_[p]) M :=
    ⟨fun hg => Multiplicative.toAdd.injective (eq_of_vadd_eq_vadd hg)⟩
  exact not_isLieGroup_padicInt p (h n M (Multiplicative ℤ_[p]))

end Converse

/-- Modulo the published inputs, the Hilbert–Smith statement is equivalent to the p-adic
exclusion. -/
theorem hilbertSmith_iff_padicExclusion (hNSS : NSSIsLie) (hLee : CompactNonLieContainsPadic)
    (hNewman : UniformNewman) : HilbertSmith ↔ PadicExclusion :=
  ⟨padicExclusion_of_hilbertSmith, hilbertSmith_of_padicExclusion hNSS hLee hNewman⟩

end HSFormal

end

end _Consolidated_016
