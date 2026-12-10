/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0163.Chu
public import TopologyByExample.OpenProblems.Solutions.TbeOp0163.Detect

/-!
# The discrete free group `F₂` does not satisfy Chu duality

Problem TBE-OP-0163 (Chu; Galindo–Hernández–Wu, *Open Problems in Topology II*, Chapter 42,
Question 5) asks whether the discrete free group `F₂` satisfies Chu duality, equivalently whether
the evaluation map `F₂ → F₂^{xx}` into the Chu quasi-dual is surjective. A. Thom answered no
(*Convergent sequences in discrete groups*, Canad. Math. Bull. 56 (2013), Corollary 4.1 and
Remark 4.4), as a consequence of his Proposition 3.1 (formalized in `TbeOp0461`).

* `exists_not_eval`: if a countable topological group `G` has a sequence `z` with
  `‖1 - π(z j)‖ ≤ C(n) 2⁻ʲ` for all `n`-dimensional unitary representations `π`, and each `z j`
  is moved by some finite-dimensional unitary representation, then some element of the Chu
  quasi-dual of `G` is not an evaluation.
* `disproved`: the negation of the catalogue statement, for `F₂` with the discrete topology,
  using Thom's sequence (`thom_uniform`) and the maximal almost periodicity of `F₂`
  (`exists_unitary_ne_one`).

Thom's Remark 4.4 deduces non-surjectivity from the Baire category theorem (via a result of Heyer).
We argue directly instead: along a sparse subsequence `w` of Thom's sequence, the infinite
products `∏_{j ∈ S} w j`, for `S ⊆ ℕ`, define continuum many distinct elements of the quasi-dual
(`chuElem`, `chuElem_ne`), while there are only countably many evaluations.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology FreeGroup
open scoped Matrix.Norms.L2Operator
open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.OpenProblems.Solutions.TbeOp0461

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

/-! ### A sparse subsequence -/

/-- The sparse sequence `k 0 = 0`, `k (j + 1) = k j + j + 1 + M (k j)`. -/
def sparse (M : ℕ → ℕ) : ℕ → ℕ
  | 0 => 0
  | j + 1 => sparse M j + j + 1 + M (sparse M j)

/-- The sparse sequence is strictly increasing. -/
theorem sparse_strictMono (M : ℕ → ℕ) : StrictMono (sparse M) :=
  strictMono_nat_of_lt_succ fun j => by simp only [sparse]; omega

/-- The sparse sequence dominates the identity. -/
theorem le_sparse (M : ℕ → ℕ) (j : ℕ) : j ≤ sparse M j := (sparse_strictMono M).le_apply

/-- If `M` dominates `T` on initial segments, later terms of the sparse sequence exceed
`j + T (k i)`. -/
theorem add_le_sparse {M T : ℕ → ℕ} (hMT : ∀ m m', m' ≤ m → T m' ≤ M m) {i j : ℕ} (hij : i < j) :
    j + T (sparse M i) ≤ sparse M j := by
  obtain ⟨j', rfl⟩ : ∃ j', j = j' + 1 := ⟨j - 1, by omega⟩
  have h1 := hMT (sparse M j') (sparse M i) ((sparse_strictMono M).monotone (by omega))
  simp only [sparse]
  omega

/-! ### The general argument -/

variable {G : Type} [Group G] [TopologicalSpace G]

/-- **Non-surjectivity of the evaluation map.** Let `G` be countable, with a sequence `z` that
decays uniformly in each dimension and whose terms are each moved by some finite-dimensional
unitary representation. Then some element of the Chu quasi-dual of `G` is not an evaluation. -/
theorem exists_not_eval [Countable G] {z : ℕ → G} (hz : Decays z)
    (hdet : ∀ j, ∃ d, ∃ π : FinUnitaryRep G d, repHom π (z j) ≠ 1) :
    ∃ p : ChuQuasiDual G, ∀ g : G, ¬ ∀ (n : ℕ) (π : FinUnitaryRep G n), p.val n π = π.val g := by
  choose d πd hπd using hdet
  have hc : ∀ m, 0 < uLen (repHom (πd m) (z m)) := fun m => uLen_pos (hπd m)
  choose C hC using fun m => hz (d m)
  have hT : ∀ m, ∃ t : ℕ, (1 / 2 : ℝ) ^ t <
      uLen (repHom (πd m) (z m)) / (8 * max (C m) 1) := fun m =>
    exists_pow_lt_of_lt_one (by have := hc m; positivity) (by norm_num)
  choose T hT using hT
  set M : ℕ → ℕ := fun m => (Finset.range (m + 1)).sup T
  have hMT : ∀ m m', m' ≤ m → T m' ≤ M m := fun m m' h =>
    Finset.le_sup (f := T) (Finset.mem_range.2 (by omega))
  set k := sparse M
  set w : ℕ → G := fun j => z (k j)
  have hw : Decays w := by
    intro n
    obtain ⟨C₀, hC₀⟩ := hz n
    refine ⟨max C₀ 0, fun π j => (hC₀ π (k j)).trans ?_⟩
    calc C₀ * (1 / 2 : ℝ) ^ k j ≤ max C₀ 0 * (1 / 2) ^ k j := by gcongr; exact le_max_left _ _
      _ ≤ max C₀ 0 * (1 / 2) ^ j := mul_le_mul_of_nonneg_left
          (pow_le_pow_of_le_one (by norm_num) (by norm_num) (le_sparse M j)) (le_max_right _ _)
  have htail : ∀ i j, i < j → uLen (repHom (πd (k i)) (w j)) ≤
      uLen (repHom (πd (k i)) (w i)) / 8 * (1 / 2) ^ j := by
    intro i j hij
    set m := k i
    set c := uLen (repHom (πd m) (z m))
    have hc0 := hc m
    have hC1 : (0 : ℝ) < max (C m) 1 := lt_of_lt_of_le one_pos (le_max_right _ _)
    have hk := add_le_sparse hMT hij
    calc uLen (repHom (πd m) (z (k j))) ≤ C m * (1 / 2 : ℝ) ^ k j := hC m _ _
      _ ≤ max (C m) 1 * (1 / 2) ^ (j + T m) := mul_le_mul (le_max_left _ _)
          (pow_le_pow_of_le_one (by norm_num) (by norm_num) hk) (by positivity) hC1.le
      _ = max (C m) 1 * (1 / 2) ^ T m * (1 / 2) ^ j := by rw [pow_add]; ring
      _ ≤ max (C m) 1 * (c / (8 * max (C m) 1)) * (1 / 2) ^ j := by
          gcongr; exact (hT m).le
      _ = c / 8 * (1 / 2) ^ j := by field_simp
  by_contra hcon
  push Not at hcon
  choose g hg using hcon
  have hinj : Function.Injective fun S : Set ℕ => g (chuElem hw S) := by
    intro S T hST
    have heq : ∀ (n : ℕ) (π : FinUnitaryRep G n),
        (chuElem hw S).val n π = (chuElem hw T).val n π := fun n π => by
      rw [hg, hg]; exact congrArg (fun x => π.val x) hST
    by_contra hne
    have hex : ∃ j, ¬ (j ∈ S ↔ j ∈ T) := by
      by_contra h
      push Not at h
      exact hne (Set.ext fun j => (h j))
    classical
    set i := Nat.find hex
    have hi : ¬ (i ∈ S ↔ i ∈ T) := Nat.find_spec hex
    have hlt : ∀ j < i, j ∈ S ↔ j ∈ T := fun j hj => by
      by_contra h; exact Nat.find_min hex hj h
    by_cases hiS : i ∈ S
    · have hiT : i ∉ T := fun h => hi ⟨fun _ => h, fun _ => hiS⟩
      exact chuElem_ne hw hlt hiS hiT (πd (k i)) (hc _) (htail i) (heq _ _)
    · have hiT : i ∈ T := by tauto
      exact chuElem_ne hw (fun j hj => (hlt j hj).symm) hiT hiS (πd (k i)) (hc _) (htail i)
        (heq _ _).symm
  obtain ⟨e, he⟩ := Countable.exists_injective_nat G
  exact Function.cantor_injective _ (he.comp hinj)

/-! ### The discrete free group -/

/-- The free group on two generators, with the discrete topology. -/
def DF2 : Type := FreeGroup (Fin 2)

/-- `DF2` is the group `F₂`. -/
instance : Group DF2 := inferInstanceAs (Group (FreeGroup (Fin 2)))

/-- The discrete topology on `DF2`. -/
instance : TopologicalSpace DF2 := ⊥

/-- `DF2` is discrete. -/
instance : DiscreteTopology DF2 := ⟨rfl⟩

/-- `DF2` is countable. -/
instance : Countable DF2 := Function.Injective.countable (toWord_injective (α := Fin 2))

/-- The identity map `F₂ → DF2`. -/
def toDF2 : FreeGroup (Fin 2) →* DF2 := MonoidHom.id _

/-- The identity map `DF2 → F₂`. -/
def ofDF2 : DF2 →* FreeGroup (Fin 2) := MonoidHom.id _

/-- `DF2` is a free group on two generators in the sense of the catalogue. -/
theorem isFreeGroupTwo_DF2 : IsFreeGroupTwo DF2 := by
  refine ⟨toDF2 (of 0), toDF2 (of 1), fun H _ x y => ?_⟩
  refine ⟨(FreeGroup.lift ![x, y] : FreeGroup (Fin 2) →* H),
    ⟨by change FreeGroup.lift ![x, y] (of 0) = x; simp,
      by change FreeGroup.lift ![x, y] (of 1) = y; simp⟩,
    fun φ ⟨h0, h1⟩ => ?_⟩
  have : φ.comp toDF2 = FreeGroup.lift ![x, y] := by
    ext i
    fin_cases i
    · simpa using h0
    · simpa using h1
  exact this

/-- The catalogue representation of `DF2` given by a homomorphism into `U(d)`. -/
noncomputable def homRep {d : ℕ} (ρ : DF2 →* Matrix.unitaryGroup (Fin d) ℂ) :
    FinUnitaryRep DF2 d :=
  ⟨⟨fun g => ⟨fun i j => (ρ g : Matrix (Fin d) (Fin d) ℂ) i j, fun i j => by
      have := congrFun (congrFun (Matrix.mem_unitaryGroup_iff.1 (ρ g).property) i) j
      simpa [Matrix.mul_apply, Matrix.one_apply] using this⟩, continuous_of_discreteTopology⟩,
    by
      have := congrArg (fun u : Matrix.unitaryGroup (Fin d) ℂ => (u : Matrix (Fin d) (Fin d) ℂ))
        (map_one ρ)
      ext i j
      simp only [ContinuousMap.coe_mk]
      rw [this]
      simp [Matrix.one_apply],
    fun g h => by
      ext i j
      simp only [ContinuousMap.coe_mk]
      rw [_root_.map_mul, Submonoid.coe_mul, Matrix.mul_apply]⟩

/-- `homRep` and `repHom` are inverse. -/
theorem repHom_homRep {d : ℕ} (ρ : DF2 →* Matrix.unitaryGroup (Fin d) ℂ) :
    repHom (homRep ρ) = ρ := by
  ext g i j
  rfl

/-- Thom's sequence decays uniformly in each dimension. -/
theorem decays_thomSeq : Decays (G := DF2) fun j => toDF2 (thomSeq j) := by
  intro n
  obtain ⟨Q, hQ⟩ := thom_uniform n
  refine ⟨2 ^ (Q + 1), fun π j => ?_⟩
  have h2 : (2 : ℝ) ^ (Q + 1) * (1 / 2) ^ Q = 2 := by
    rw [pow_succ, mul_comm, ← mul_assoc, ← mul_pow]; norm_num
  rcases le_or_gt Q j with hj | hj
  · have h1 : ((2 : ℝ) ^ 12)⁻¹ ≤ 2 ^ (Q + 1) :=
      le_trans (by norm_num) (one_le_pow₀ (by norm_num : (1 : ℝ) ≤ 2))
    calc uLen (repHom π (toDF2 (thomSeq j))) ≤ ((2 : ℝ) ^ 12)⁻¹ / 2 ^ j :=
          hQ ((repHom π).comp toDF2) j hj
      _ ≤ 2 ^ (Q + 1) / 2 ^ j := div_le_div_of_nonneg_right h1 (by positivity)
      _ = 2 ^ (Q + 1) * (1 / 2) ^ j := by rw [one_div_pow, mul_one_div]
  · refine (isThomLength_uLen.le_two _).trans ?_
    calc (2 : ℝ) = 2 ^ (Q + 1) * (1 / 2) ^ Q := h2.symm
      _ ≤ 2 ^ (Q + 1) * (1 / 2) ^ j := mul_le_mul_of_nonneg_left
          (pow_le_pow_of_le_one (by norm_num) (by norm_num) hj.le) (by positivity)

/-- **TBE-OP-0163** (Thom). The discrete free group on two generators does not satisfy Chu
duality: some element of its Chu quasi-dual is not an evaluation. -/
theorem disproved : ¬ ChuFreeGroupTwoGeneratorsSatisfiesChuDuality := by
  intro h
  obtain ⟨p, hp⟩ := exists_not_eval (G := DF2) decays_thomSeq fun j => by
    obtain ⟨d, ρ, hρ⟩ := exists_unitary_ne_one (thomSeq_ne_one j)
    exact ⟨d, homRep (ρ.comp ofDF2), by rw [repHom_homRep]; exact hρ⟩
  obtain ⟨g, hg⟩ := h DF2 inferInstance isFreeGroupTwo_DF2 p
  exact hp g hg

end TopologyByExample.OpenProblems.Solutions.TbeOp0163
