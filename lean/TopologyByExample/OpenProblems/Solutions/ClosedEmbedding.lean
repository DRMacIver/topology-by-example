/-
Copyright (c) 2021 Heather Macbeth. All rights reserved.
Copyright (c) 2022 Alexander Bentkamp. All rights reserved.
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Heather Macbeth, Alexander Bentkamp, Lucas Wiman, Evgenii Pavlov
-/
module

import TopologyByExample.OpenProblems.Solutions.ClosedEmbedding.UnitaryDetector
public import TopologyByExample.OpenProblems.Solutions.ClosedEmbedding.Extension
import Mathlib.Analysis.Matrix.Spectrum
import Mathlib.Analysis.Complex.Polynomial.Basic
import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
import Mathlib.Analysis.CStarAlgebra.Matrix
import Mathlib.LinearAlgebra.Matrix.Permutation
import Mathlib.Topology.Algebra.Star.Unitary

/-!
# A compact ambient group for the closed embedding theorem

We answer both closed subgroup questions in Dikranjan and Megrelishvili,
*Minimality Conditions in Topological Groups*, Question 8.22(3), p. 311.
The two retract questions are separate.

For every point of a compact group K other than the identity, take a continuous
finite-dimensional unitary representation detecting it. Add two trivial
coordinates to each representation. The resulting homomorphism embeds K in
a product W of compact unitary groups.

In each factor take the subgroup of diagonal matrices with a common entry
outside the last coordinate. Their product H is closed, centralizes K, and
meets K trivially because of the first added trivial coordinate.

The second added coordinate lets us show that H meets every central coset
modulo any closed normal subgroup of W. It suffices to check one factor.
If x is central modulo N, all its conjugates agree modulo N. Diagonalize x.
Swapping entries i and t, then dividing by the original diagonal matrix,
produces an element of N supported on i and t. Conjugating by a second swap
moves the correction at t to the last coordinate. Multiplying the original
matrix by this element replaces entry i with entry t and leaves every other
entry except the last undisturbed. Thus one can make all entries but the last
agree without changing the coset. Apply the extension theorem.

The orthogonal eigenspace argument adapts Mathlib's proofs for self-adjoint
operators in Analysis.InnerProductSpace.Spectrum and Analysis.Matrix.Spectrum.
The permutation matrices and norm bound adapt Lucas Wiman's proofs in
TbeOp0163.Detect and TbeOp0461.Unitary, developed with Claude.

This proof was developed with Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Set Function Matrix Module.End
open scoped InnerProductSpace ComplexConjugate Matrix.Norms.L2Operator
namespace TopologyByExample.OpenProblems.Solutions.ClosedEmbedding
noncomputable section

section Spectral

variable {E : Type} [NormedAddCommGroup E] [InnerProductSpace ℂ E] [FiniteDimensional ℂ E]

private theorem eigenbasis {T : E →ₗ[ℂ] E}
    (ht : ∀ v w, ⟪T v, T w⟫_ℂ = ⟪v, w⟫_ℂ) {ι : Type} [Fintype ι]
    (hn : Module.finrank ℂ E = Fintype.card ι) :
    ∃ (b : OrthonormalBasis ι ℂ E) (d : ι → ℂ), ∀ i, T (b i) = d i • b i := by
  classical
  have scalar (v : E) (hv : v ≠ 0) {μ : ℂ} (he : T v = μ • v) : conj μ * μ = 1 := by
    have h := ht v v
    rw [he, inner_smul_left, inner_smul_right, ← mul_assoc] at h
    exact mul_right_cancel₀ (mt inner_self_eq_zero.mp hv) (h.trans (one_mul _).symm)
  have horth : OrthogonalFamily ℂ (fun μ => eigenspace T μ) fun μ =>
      (eigenspace T μ).subtypeₗᵢ := by
    rintro μ ν hμν ⟨v, hv⟩ ⟨w, hw⟩
    change ⟪v, w⟫_ℂ = 0
    by_contra h
    rw [mem_eigenspace_iff] at hv hw
    have he := scalar v (by rintro rfl; simp at h) hv
    have h' := ht v w
    rw [hv, hw, inner_smul_left, inner_smul_right, ← mul_assoc] at h'
    have h'' : conj μ * ν = 1 := mul_right_cancel₀ h (h'.trans (one_mul _).symm)
    exact hμν (mul_left_cancel₀ (left_ne_zero_of_mul_eq_one he) (he.trans h''.symm))
  have hinv : ∀ v ∈ (⨆ μ, eigenspace T μ)ᗮ, T v ∈ (⨆ μ, eigenspace T μ)ᗮ := by
    intro v hv
    rw [← Submodule.iInf_orthogonal, Submodule.mem_iInf] at hv ⊢
    intro μ
    apply (Submodule.mem_orthogonal _ _).mpr
    intro w hw
    by_cases hw' : w = 0
    · simp [hw']
    have he := mem_eigenspace_iff.mp hw
    have h := ht w v
    rw [he, inner_smul_left, (Submodule.mem_orthogonal _ _).mp (hv μ) w hw] at h
    exact (mul_eq_zero.mp h).resolve_left (left_ne_zero_of_mul_eq_one (scalar w hw' he))
  have hb : (⨆ μ, eigenspace T μ)ᗮ = ⊥ := by
    by_contra h
    have : Nontrivial (⨆ μ, eigenspace T μ)ᗮ := Submodule.nontrivial_iff_ne_bot.mpr h
    obtain ⟨μ, hμ⟩ := Module.End.exists_eigenvalue (T.restrict hinv)
    exact hasEigenvalue_iff.mp hμ (eigenspace_restrict_eq_bot hinv
      ((Submodule.isOrtho_orthogonal_right _).mono_left (le_iSup _ μ)).disjoint)
  have ho : OrthogonalFamily ℂ (fun μ : Eigenvalues T => eigenspace T μ)
      fun μ => (eigenspace T μ).subtypeₗᵢ := horth.comp Subtype.coe_injective
  have hs : DirectSum.IsInternal fun μ : Eigenvalues T => eigenspace T μ := by
    apply ho.isInternal_iff.mpr
    change (⨆ μ : { μ // eigenspace T μ ≠ ⊥ }, eigenspace T μ)ᗮ = ⊥
    rw [iSup_ne_bot_subtype, hb]
  let b := hs.subordinateOrthonormalBasis hn ho
  let e := (Fintype.equivFin ι).symm
  refine ⟨b.reindex e, fun i => (hs.subordinateOrthonormalBasisIndex hn (e.symm i) ho).val, ?_⟩
  intro i
  rw [OrthonormalBasis.reindex_apply]
  exact mem_eigenspace_iff.mp (hs.subordinateOrthonormalBasis_subordinate hn (e.symm i) ho)

end Spectral

variable {ι : Type} [Fintype ι] [DecidableEq ι]

private theorem spectral (u : unitaryGroup ι ℂ) :
    ∃ (v : unitaryGroup ι ℂ) (d : ι → ℂ),
      ((v * u * v⁻¹ : unitaryGroup ι ℂ) : Matrix ι ι ℂ) = Matrix.diagonal d := by
  let T := toEuclideanLin u.val
  have ht (v w : EuclideanSpace ℂ ι) : ⟪T v, T w⟫_ℂ = ⟪v, w⟫_ℂ := by
    rw [← LinearMap.adjoint_inner_right]
    suffices he : LinearMap.adjoint T (T w) = w by rw [he]
    unfold T
    rw [← toEuclideanLin_conjTranspose_eq_adjoint]
    simp only [toLpLin_apply, mulVec_mulVec, ← star_eq_conjTranspose,
      Unitary.coe_star_mul_self, one_mulVec, WithLp.toLp_ofLp]
  obtain ⟨b, d, hb⟩ := eigenbasis (ι := ι) ht finrank_euclideanSpace
  let v : unitaryGroup ι ℂ :=
    ⟨(EuclideanSpace.basisFun ι ℂ).toBasis.toMatrix b.toBasis,
      (EuclideanSpace.basisFun ι ℂ).toMatrix_orthonormalBasis_mem_unitary b⟩
  have huv : u.val * v.val = v.val * Matrix.diagonal d := by
    ext i j
    rw [mul_diagonal, mul_comm]
    exact congrArg (fun z : EuclideanSpace ℂ ι => z i) (hb j)
  refine ⟨v⁻¹, d, ?_⟩
  rw [inv_inv, mul_assoc, Submonoid.coe_mul, Submonoid.coe_mul, huv,
    ← mul_assoc, ← Submonoid.coe_mul, inv_mul_cancel, Submonoid.coe_one, one_mul]


private def perm (σ : Equiv.Perm ι) : unitaryGroup ι ℂ :=
  ⟨σ.permMatrix ℂ, by
    rw [Matrix.mem_unitaryGroup_iff, Matrix.star_eq_conjTranspose,
      Matrix.conjTranspose_permMatrix, ← Matrix.permMatrix_mul, inv_mul_cancel,
      Matrix.permMatrix_one]⟩

private theorem perm_conj (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (σ : Equiv.Perm ι) :
    (perm σ * x * (perm σ)⁻¹).val = Matrix.diagonal (fun i => d (σ i)) := by
  change σ.permMatrix ℂ * x.val * (σ.permMatrix ℂ)ᴴ = _
  rw [hd, Matrix.conjTranspose_permMatrix]
  unfold Equiv.Perm.permMatrix
  rw [PEquiv.toMatrix_toPEquiv_mul, PEquiv.mul_toMatrix_toPEquiv]
  ext i j
  simp [Matrix.diagonal_apply, show (Equiv.symm σ⁻¹) j = σ j from rfl]

private theorem inverse_diagonal (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) :
    (x⁻¹).val = Matrix.diagonal (fun i => conj (d i)) := by
  change x.valᴴ = _
  rw [hd]
  ext i j
  by_cases hij : i = j
  · subst i; simp
  · simp [hij, Ne.symm hij]

private theorem norm_one_diagonal (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (i : ι) : conj (d i) * d i = 1 := by
  have h : (x⁻¹).val * x.val = 1 := by rw [← Submonoid.coe_mul, inv_mul_cancel, Submonoid.coe_one]
  rw [inverse_diagonal x hd, hd, Matrix.diagonal_mul_diagonal] at h
  simpa using congrArg (fun A : Matrix ι ι ℂ => A i i) h

private theorem shift (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (N : Subgroup (unitaryGroup ι ℂ)) (hn : N.Normal)
    (hx : ∀ y, y * x * y⁻¹ * x⁻¹ ∈ N) {i t l : ι} (hit : i ≠ t) (hil : i ≠ l) :
    ∃ c ∈ N, ∃ a : ι → ℂ, c.val = Matrix.diagonal a ∧ a i * d i = d t ∧
      ∀ j, j ≠ i → j ≠ l → a j = 1 := by
  let p := perm (Equiv.swap i t)
  let q := perm (Equiv.swap t l)
  let b := p * x * p⁻¹ * x⁻¹
  have hb : b.val = Matrix.diagonal (fun j => d (Equiv.swap i t j) * conj (d j)) := by
    unfold b p
    rw [Submonoid.coe_mul, perm_conj x hd, inverse_diagonal x hd, Matrix.diagonal_mul_diagonal]
  refine ⟨_, hn.conj_mem b (hx p) q, _, perm_conj b hb (Equiv.swap t l), ?_, ?_⟩
  · rw [Equiv.swap_apply_of_ne_of_ne hit hil, Equiv.swap_apply_left, mul_assoc,
      norm_one_diagonal x hd, mul_one]
  intro j hji hjl
  have hk : Equiv.swap t l j ≠ i := by
    rw [← Equiv.swap_apply_of_ne_of_ne hit hil, ne_eq, Equiv.apply_eq_iff_eq]
    exact hji
  have hu : Equiv.swap t l j ≠ t := by
    exact fun e => hjl ((Equiv.swap t l).injective (e.trans (Equiv.swap_apply_right t l).symm))
  rw [Equiv.swap_apply_of_ne_of_ne hk hu, mul_comm, norm_one_diagonal x hd]

private theorem compress (x : unitaryGroup ι ℂ) {d : ι → ℂ}
    (hd : x.val = Matrix.diagonal d) (N : Subgroup (unitaryGroup ι ℂ)) (hn : N.Normal)
    (hx : ∀ y, y * x * y⁻¹ * x⁻¹ ∈ N) (t l : ι) (S : Finset ι) :
    ∃ z : unitaryGroup ι ℂ, z * x⁻¹ ∈ N ∧ ∃ a : ι → ℂ, z.val = Matrix.diagonal a ∧
      ∀ j, j ≠ l → a j = if j ∈ S then d t else d j := by
  induction S using Finset.induction_on with
  | empty => exact ⟨x, by simp, d, hd, by simp⟩
  | @insert i F hi ih =>
    obtain ⟨z, hz, a, ha, he⟩ := ih
    by_cases h : i = t ∨ i = l
    · refine ⟨z, hz, a, ha, fun j hj => ?_⟩
      rw [he j hj]
      rcases h with rfl | rfl
      · by_cases hj' : j = i <;> simp [hj']
      · simp [hj]
    obtain ⟨hit, hil⟩ := not_or.mp h
    obtain ⟨c, hc, b, hb, hbi, hbj⟩ := shift x hd N hn hx hit hil
    refine ⟨c * z, by rw [mul_assoc]; exact N.mul_mem hc hz, fun j => b j * a j,
      by rw [Submonoid.coe_mul, hb, ha, Matrix.diagonal_mul_diagonal], fun j hj => ?_⟩
    change b j * a j = _
    rw [he j hj]
    by_cases hji : j = i
    · subst j
      simpa [hi] using hbi
    · simp [hbj j hji hj, hji]

private def torus (l : ι) : Subgroup (unitaryGroup ι ℂ) where
  carrier := {u | ∃ d : ι → ℂ, u.val = Matrix.diagonal d ∧ ∀ i j, i ≠ l → j ≠ l → d i = d j}
  one_mem' := ⟨fun _ => 1, by simp, by simp⟩
  mul_mem' := by
    rintro x y ⟨d, hd, hd'⟩ ⟨e, he, he'⟩
    refine ⟨fun i => d i * e i, ?_, fun i j hi hj => ?_⟩
    · rw [Submonoid.coe_mul, hd, he, Matrix.diagonal_mul_diagonal]
    · simp only [hd' i j hi hj, he' i j hi hj]
  inv_mem' := by
    rintro x ⟨d, hd, hd'⟩
    exact ⟨_, inverse_diagonal x hd, fun i j hi hj => congrArg _ (hd' i j hi hj)⟩

private theorem torus_lifts (l : ι) : Lifts (torus l) := by
  intro N hn _ x hx
  obtain ⟨v, d, hd⟩ := spectral x
  let u := v * x * v⁻¹
  have hu (y) : y * u * y⁻¹ * u⁻¹ ∈ N := by
    convert N.mul_mem (hx (y * v)) (N.inv_mem (hx v)) using 1
    unfold u
    group
  obtain ⟨z, hz, a, ha, he⟩ := compress u hd N hn hu l l Finset.univ
  refine ⟨z, ⟨a, ha, fun i j hi hj => ?_⟩, ?_⟩
  · simp [he i hi, he j hj]
  · convert N.mul_mem hz (hx v) using 1
    unfold u
    group

private theorem torus_closed (l : ι) : IsClosed (torus l : Set (unitaryGroup ι ℂ)) := by
  have he : (torus l : Set (unitaryGroup ι ℂ)) =
      {u | u.val = Matrix.diagonal u.val.diag} ∩
      {u | ∀ i j, i ≠ l → j ≠ l → u.val i i = u.val j j} := by
    ext u
    constructor
    · rintro ⟨d, hd, he⟩
      simpa [hd] using he
    · rintro ⟨hu, he⟩
      exact ⟨_, hu, he⟩
  rw [he]
  have cv : Continuous (fun u : unitaryGroup ι ℂ => u.val) := continuous_subtypeVal
  refine (isClosed_eq cv (continuous_matrix_diag.comp cv).matrix_diagonal).inter ?_
  simp only [Set.ofPred_forall]
  exact isClosed_iInter fun i => isClosed_iInter fun j =>
    isClosed_iInter fun _ => isClosed_iInter fun _ =>
      isClosed_eq (cv.matrix_elem i i) (cv.matrix_elem j j)

private theorem compact_unitary : CompactSpace (unitaryGroup ι ℂ) := by
  apply isCompact_iff_compactSpace.mp
  refine (isCompact_closedBall (0 : Matrix ι ι ℂ) 1).of_isClosed_subset isClosed_unitary ?_
  intro x hx
  rw [Metric.mem_closedBall, dist_zero_right]
  rcases subsingleton_or_nontrivial (Matrix ι ι ℂ) with h | h
  · simp [Subsingleton.elim x 0]
  · exact (CStarRing.norm_coe_unitary (⟨x,hx⟩ : unitaryGroup ι ℂ)).le

private abbrev Extra (ι : Type) := ι ⊕ Bool

private def pad : unitaryGroup ι ℂ →* unitaryGroup (Extra ι) ℂ where
  toFun u := ⟨Matrix.fromBlocks u.val 0 0 1, by
    rw [Matrix.mem_unitaryGroup_iff, star_eq_conjTranspose, Matrix.fromBlocks_conjTranspose,
      Matrix.fromBlocks_multiply]
    simp [← star_eq_conjTranspose]⟩
  map_one' := Subtype.ext Matrix.fromBlocks_one
  map_mul' := by
    intro u v
    apply Subtype.ext
    change Matrix.fromBlocks (u.val * v.val) 0 0 1 =
      Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) * Matrix.fromBlocks v.val 0 0 1
    simp [Matrix.fromBlocks_multiply]

private theorem pad_continuous : Continuous (pad (ι := ι)) := by
  exact continuous_subtypeVal.matrix_fromBlocks continuous_const continuous_const
    continuous_const |>.subtype_mk _

private theorem pad_commutes (u : unitaryGroup ι ℂ) (z : unitaryGroup (Extra ι) ℂ)
    (hz : z ∈ torus (.inr true)) : Commute (pad u) z := by
  obtain ⟨d, hd, he⟩ := hz
  apply Subtype.ext
  rw [Submonoid.coe_mul, Submonoid.coe_mul, hd]
  change Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) * Matrix.diagonal d = _
  ext i j
  rw [Matrix.mul_diagonal, Matrix.diagonal_mul]
  change Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) i j * d j =
    d i * Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) i j
  rcases i with i | i <;> rcases j with j | j
  · rw [he (.inl i) (.inl j) (by simp) (by simp), mul_comm]
  · simp
  · simp
  · by_cases h : i = j <;> simp [h]

private theorem pad_separates (u : unitaryGroup ι ℂ)
    (hu : pad u ∈ torus (.inr true)) : u = 1 := by
  obtain ⟨d, hd, he⟩ := hu
  change Matrix.fromBlocks u.val 0 0 (1 : Matrix Bool Bool ℂ) = Matrix.diagonal d at hd
  have h1 : d (.inr false) = 1 := by
    simpa using congrArg (fun M => M (.inr false) (.inr false)) hd.symm
  apply Subtype.ext
  ext i j
  have h := congrArg (fun M => M (.inl i) (.inl j)) hd
  have hi := (he (.inl i) (.inr false) (by simp) (by simp)).trans h1
  simpa [Matrix.diagonal_apply, Matrix.one_apply, hi] using h

/-- Every countably compact Hausdorff group is a closed subgroup of
a countably compact totally minimal group. -/
public theorem op3297 :
    RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactTotallyMinimal := by
  apply closed_embedding_of_lifts
  intro K _ _ _ _ _
  let I := {x : K // x ≠ 1}
  have h (x : I) := unitary_detector x.val x.property
  choose n ρ hc hs using h
  let A (x : I) := unitaryGroup (Extra (Fin (n x))) ℂ
  have : ∀ x : I, CompactSpace (A x) := fun _ => compact_unitary
  let H (x : I) : Subgroup (A x) := torus (.inr true)
  let j := MonoidHom.pi (fun x : I => pad.comp (ρ x))
  refine ⟨(x : I) → A x, inferInstance, inferInstance, inferInstance, inferInstance,
    inferInstance, j, Subgroup.pi univ H, ?_, ?_, lifts_pi H (fun _ => torus_lifts _), ?_, ?_⟩
  · exact continuous_pi fun x => pad_continuous.comp (hc x)
  · have he : (Subgroup.pi univ H : Set ((x : I) → A x)) =
        ⋂ x : I, (fun z : (x : I) → A x => z x) ⁻¹' (H x : Set (A x)) := by
      ext z
      simp [Subgroup.mem_pi]
    rw [he]
    exact isClosed_iInter fun x => (torus_closed _).preimage (continuous_apply x)
  · intro k z hz
    exact funext fun x => (pad_commutes (ρ x k) (z x) ((Subgroup.mem_pi univ).mp hz x
      (mem_univ _))).eq
  · intro k hk
    by_contra hne
    let x : I := ⟨k, hne⟩
    exact hs x (pad_separates (ρ x k) ((Subgroup.mem_pi univ).mp hk x (mem_univ _)))

/-- Every countably compact Hausdorff group is a closed subgroup of
a countably compact minimal group. -/
public theorem op2433 :
    RecentProgress3Part1.CountablyCompactGroupClosedSubgroupOfCountablyCompactMinimal :=
  minimal_version op3297

end
end TopologyByExample.OpenProblems.Solutions.ClosedEmbedding
