/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0461.Unitary
public import TopologyByExample.OpenProblems.Opit2Ch38To55

/-!
# A nontrivial Bohr-convergent sequence in `F₂`

Problem TBE-OP-0461 (Galindo–Hernández–Wu, *Open Problems in Topology II*, Chapter 42,
Question 10) asks whether the discrete free group on two generators contains a nontrivial
sequence converging in its Bohr topology. A. Thom answered yes (*Convergent sequences in discrete
groups*, Canad. Math. Bull. 56 (2013), Proposition 3.1 and Proposition 3.7): there are nontrivial
`z_k ∈ F₂` with `‖1 - π(z_k)‖ ≤ C(n) 2⁻ᵏ` for every unitary representation `π : F₂ → U(n)`.
The catalogue statement asks for an injective sequence converging in every finite-dimensional
unitary representation; we take Thom's sequence and the limit `1`.

* `thom_uniform`: Thom's Proposition 3.1 in uniform form. For every `n` there is `q` such that
  `‖1 - ρ (thomSeq j)‖ ≤ 2⁻¹² / 2 ^ j` for every homomorphism `ρ : F₂ → U(n)` and every `j ≥ q`.
* `thomSeq_injective`: the elements `thomSeq j` are pairwise distinct.
* `exists_injective_of_isFreeGroupTwo`, `repHom`, `tendsto_unitaryMatrix_of_norm`: transport along
  the catalogue's `IsFreeGroupTwo` and its matrix encoding of finite-dimensional unitary
  representations.

The argument follows Thom's proof of Proposition 3.1, with these differences of detail. The
conjugating elements of the recursion are `a b`, `a⁻¹ b`, `b` according to the index modulo `3`
(Thom uses a free family `aˡ b a⁻ˡ`), so that the words are reduced as written; this gives their
nontriviality and also their pairwise distinctness, which Thom does not state
(`TbeOp0461.Words`). A single two-step estimate replaces Thom's separate spreading and decay
estimates (`TbeOp0461.Decay`). Thom's Lemma 3.2 is proved with a finite cover of the unit ball
and the pigeonhole principle instead of the Haar measure (`TbeOp0461.Unitary`).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology FreeGroup
open scoped Matrix.Norms.L2Operator
open TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0461

/-- Thom's sequence: `thomSeq j = thomWord (2 j) 0`. -/
def thomSeq (j : ℕ) : FreeGroup (Fin 2) := thomWord (2 * j) 0

/-- Thom's sequence consists of nontrivial elements. -/
theorem thomSeq_ne_one (j : ℕ) : thomSeq j ≠ 1 := thomWord_ne_one _ _

/-- Thom's sequence is injective. -/
theorem thomSeq_injective : Function.Injective thomSeq := fun _ _ h =>
  by simpa using thomWord_injective 0 h

/-- **Thom's Proposition 3.1 (uniform form).** For every dimension `n` there is `q` such that
`‖1 - ρ (thomSeq j)‖ ≤ 2⁻¹² / 2 ^ j` for all homomorphisms `ρ : F₂ → U(n)` and all `j ≥ q`. -/
theorem thom_uniform (n : ℕ) : ∃ q : ℕ, ∀ ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin n) ℂ,
    ∀ j, q ≤ j → uLen (ρ (thomSeq j)) ≤ (2 ^ 12)⁻¹ / 2 ^ j := by
  obtain ⟨q, hq⟩ := exists_pow_uLen_le (n := n) (ε := (2 ^ 12)⁻¹) (by positivity)
  refine ⟨q, fun ρ j hj => ?_⟩
  obtain ⟨m, hm1, hmq, hm⟩ := hq (ρ (of 0))
  exact thomLength_le isThomLength_uLen ρ hm1 hmq hm hj

/-- For each fixed homomorphism into `U(n)`, the images of Thom's sequence tend to `1`
(in the norm). -/
theorem tendsto_uLen_thomSeq (n : ℕ) (ρ : FreeGroup (Fin 2) →* Matrix.unitaryGroup (Fin n) ℂ) :
    Tendsto (fun j => uLen (ρ (thomSeq j))) atTop (𝓝 0) := by
  obtain ⟨q, hq⟩ := thom_uniform n
  have hlim : Tendsto (fun j : ℕ => ((2 : ℝ) ^ 12)⁻¹ / 2 ^ j) atTop (𝓝 0) := by
    have := (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ)) (by norm_num)
      (by norm_num)).const_mul ((2 : ℝ) ^ 12)⁻¹
    simpa [div_eq_mul_inv, one_div, inv_pow] using this
  refine squeeze_zero' (Eventually.of_forall fun j => isThomLength_uLen.nonneg _) ?_ hlim
  exact eventually_atTop.2 ⟨q, fun j hj => hq ρ j hj⟩

/-! ### The catalogue encoding -/

/-- A catalogue unitary matrix is in `Matrix.unitaryGroup`. -/
theorem mem_unitaryGroup_of_unitaryMatrix {n : ℕ} (U : UnitaryMatrix n) :
    (Matrix.of U.val : Matrix (Fin n) (Fin n) ℂ) ∈ Matrix.unitaryGroup (Fin n) ℂ := by
  rw [Matrix.mem_unitaryGroup_iff]
  ext i j
  simpa [Matrix.mul_apply, Matrix.one_apply] using U.property i j

/-- A homomorphism into the matrices underlying a catalogue representation. -/
noncomputable def repHom {G : Type} [Group G] [TopologicalSpace G] {n : ℕ}
    (π : FinUnitaryRep G n) : G →* Matrix.unitaryGroup (Fin n) ℂ where
  toFun g := ⟨Matrix.of (π.val g).val, mem_unitaryGroup_of_unitaryMatrix _⟩
  map_one' := by
    ext i j
    simp only [π.property.1, Submonoid.coe_one, Matrix.of_apply, Matrix.one_apply]
  map_mul' g h := by
    ext i j
    simp only [π.property.2, Submonoid.coe_mul, Matrix.of_apply, Matrix.mul_apply]

/-- The matrix of `repHom π g` is the catalogue matrix `π g`. -/
theorem repHom_apply {G : Type} [Group G] [TopologicalSpace G] {n : ℕ} (π : FinUnitaryRep G n)
    (g : G) : ((repHom π g : Matrix.unitaryGroup (Fin n) ℂ) : Matrix (Fin n) (Fin n) ℂ) =
      Matrix.of (π.val g).val := rfl

/-- Norm convergence of catalogue matrices gives convergence in the catalogue topology. -/
theorem tendsto_unitaryMatrix_of_norm {n : ℕ} {u : ℕ → UnitaryMatrix n} {v : UnitaryMatrix n}
    (h : Tendsto (fun k => ‖(Matrix.of (u k).val : Matrix (Fin n) (Fin n) ℂ) - Matrix.of v.val‖)
      atTop (𝓝 0)) : Tendsto u atTop (𝓝 v) := by
  rw [tendsto_subtype_rng]
  have : Tendsto (fun k => (Matrix.of (u k).val : Matrix (Fin n) (Fin n) ℂ)) atTop
      (𝓝 (Matrix.of v.val)) := tendsto_iff_norm_sub_tendsto_zero.2 h
  exact this

/-- The free group `F₂` embeds in any group satisfying the catalogue's `IsFreeGroupTwo`. -/
theorem exists_injective_of_isFreeGroupTwo {G : Type} [Group G] (hG : IsFreeGroupTwo G) :
    ∃ φ : FreeGroup (Fin 2) →* G, Function.Injective φ ∧
      ∃ ψ : G →* FreeGroup (Fin 2), ∀ x, ψ (φ x) = x := by
  obtain ⟨a, b, hu⟩ := hG
  obtain ⟨ψ, ⟨hψa, hψb⟩, -⟩ := hu (FreeGroup (Fin 2)) (of 0) (of 1)
  let φ : FreeGroup (Fin 2) →* G := FreeGroup.lift ![a, b]
  have hψφ : ψ.comp φ = MonoidHom.id _ := by
    ext i
    fin_cases i <;> simp [φ, hψa, hψb]
  refine ⟨φ, fun x y hxy => ?_, ψ, fun x => DFunLike.congr_fun hψφ x⟩
  have := congrArg ψ hxy
  simpa using (DFunLike.congr_fun hψφ x).symm.trans (this.trans (DFunLike.congr_fun hψφ y))

/-- **TBE-OP-0461** (Thom). The discrete free group on two generators contains an injective
sequence converging in every finite-dimensional unitary representation. -/
theorem proved : GalindoHernandezWuFreeGroupTwoBohrConvSeq := by
  intro G _ _ _ hG
  obtain ⟨φ, hφ, -⟩ := exists_injective_of_isFreeGroupTwo hG
  refine ⟨fun j => φ (thomSeq j), 1, hφ.comp thomSeq_injective, fun n π => ?_⟩
  apply tendsto_unitaryMatrix_of_norm
  have h := tendsto_uLen_thomSeq n ((repHom π).comp φ)
  have e : ∀ j, ‖(Matrix.of (π.val (φ (thomSeq j))).val : Matrix (Fin n) (Fin n) ℂ) -
      Matrix.of (π.val 1).val‖ = uLen ((repHom π).comp φ (thomSeq j)) := by
    intro j
    rw [uLen, ← norm_neg, neg_sub, MonoidHom.comp_apply, repHom_apply]
    congr 2
    rw [← repHom_apply, _root_.map_one, Submonoid.coe_one]
  simpa only [e] using h

end TopologyByExample.OpenProblems.Solutions.TbeOp0461
