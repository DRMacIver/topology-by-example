/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0461
public import Mathlib.Topology.ContinuousMap.Bounded.Normed

/-!
# Elements of the Chu quasi-dual from strongly Bohr-convergent sequences

Let `G` be a topological group and `w : ℕ → G` a sequence with `‖1 - π(w j)‖ ≤ C(n) 2⁻ʲ` for all
`n`-dimensional unitary representations `π` (in the catalogue's encoding `FinUnitaryRep`). For a
set `S ⊆ ℕ` the ordered infinite product `∏_{j ∈ S} π(w j)` converges uniformly on each
`FinUnitaryRep G n`, and its limit `chuElem w hw S` is an element of the Chu quasi-dual
`ChuQuasiDual G`: the limit is continuous in `π`, and the direct-sum, tensor-product and
intertwining conditions pass to the limit (`chuElem`). Under a separation hypothesis, different
sets `S` give different elements (`chuElem_ne`).

This is the construction behind A. Thom's remark that a finitely generated group which is not
virtually abelian is not Chu reflexive (*Convergent sequences in discrete groups*, Canad. Math.
Bull. 56 (2013), Section 4).

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Filter Topology
open scoped Matrix.Norms.L2Operator BoundedContinuousFunction
open TopologyByExample.OpenProblems.Opit2Ch38To55 TopologyByExample.OpenProblems.Solutions.TbeOp0461

namespace TopologyByExample.OpenProblems.Solutions.TbeOp0163

variable {G : Type} [Group G] [TopologicalSpace G]

/-! ### Matrix lemmas -/

section MatLemmas

variable {n : ℕ}

local notation "Mat" => Matrix (Fin n) (Fin n) ℂ

/-- Left multiplication by a unitary preserves the operator norm. -/
theorem norm_unitary_mul (u : Matrix.unitaryGroup (Fin n) ℂ) (A : Mat) :
    ‖(u : Mat) * A‖ = ‖A‖ :=
  CStarRing.norm_coe_unitary_mul u A

/-- `uLen` is the distance to the identity. -/
theorem uLen_eq_norm_sub_one (u : Matrix.unitaryGroup (Fin n) ℂ) :
    uLen u = ‖(u : Mat) - 1‖ := by
  rw [uLen, norm_sub_rev]

/-- The distance between `a b` and `a` is `uLen b`. -/
theorem norm_mul_sub_self (a b : Matrix.unitaryGroup (Fin n) ℂ) :
    ‖((a * b : Matrix.unitaryGroup (Fin n) ℂ) : Mat) - (a : Mat)‖ = uLen b := by
  rw [uLen_eq_norm_sub_one, Submonoid.coe_mul,
    show (a : Mat) * b - a = a * (b - 1) by rw [mul_sub, mul_one], norm_unitary_mul]

/-- The identity has length `0`. -/
theorem uLen_one : uLen (1 : Matrix.unitaryGroup (Fin n) ℂ) = 0 := by
  simp [uLen]

/-- `uLen u > 0` exactly when `u ≠ 1`. -/
theorem uLen_pos {u : Matrix.unitaryGroup (Fin n) ℂ} (hu : u ≠ 1) : 0 < uLen u := by
  rw [uLen, norm_pos_iff, sub_ne_zero]
  intro h
  exact hu (Subtype.ext h.symm)

end MatLemmas

/-! ### Partial products -/

/-- The `j`-th factor: `w j` if `j ∈ S`, else `1`. -/
noncomputable def factor (w : ℕ → G) (S : Set ℕ) (j : ℕ) : G := by
  classical exact if j ∈ S then w j else 1

/-- The partial products `∏_{j < N, j ∈ S} w j` (in increasing order of `j`). -/
noncomputable def partProd (w : ℕ → G) (S : Set ℕ) : ℕ → G
  | 0 => 1
  | N + 1 => partProd w S N * factor w S N

/-- The matrix of `π g`, as an element of the normed algebra of matrices. -/
noncomputable def repMat {n : ℕ} (π : FinUnitaryRep G n) (g : G) : Matrix (Fin n) (Fin n) ℂ :=
  (repHom π g : Matrix (Fin n) (Fin n) ℂ)

/-- A factor is no longer than the corresponding term of `w`. -/
theorem uLen_factor_le {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (S : Set ℕ) (j : ℕ) :
    uLen (repHom π (factor w S j)) ≤ uLen (repHom π (w j)) := by
  classical
  unfold factor
  split_ifs
  · exact le_rfl
  · rw [map_one, uLen_one]; exact isThomLength_uLen.nonneg _

/-- Consecutive partial products differ by the length of the new factor. -/
theorem dist_partProd_succ {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (S : Set ℕ) (N : ℕ) :
    dist (repMat π (partProd w S N)) (repMat π (partProd w S (N + 1))) =
      uLen (repHom π (factor w S N)) := by
  rw [dist_comm, dist_eq_norm, repMat, repMat, partProd, map_mul, norm_mul_sub_self]

/-- `π ↦ π g` is continuous on `FinUnitaryRep G n`. -/
theorem continuous_repMat {n : ℕ} (g : G) : Continuous fun π : FinUnitaryRep G n => repMat π g := by
  have : Continuous (fun π : FinUnitaryRep G n => ((π.val g).val : Fin n → Fin n → ℂ)) :=
    continuous_subtypeVal.comp ((continuous_eval_const g).comp continuous_subtypeVal)
  exact this

/-- The matrices `π g` have norm at most `1`. -/
theorem norm_repMat_le {n : ℕ} (π : FinUnitaryRep G n) (g : G) : ‖repMat π g‖ ≤ 1 :=
  norm_coe_unitary_le _

/-- The partial products as bounded continuous functions of the representation. -/
noncomputable def approx (w : ℕ → G) (S : Set ℕ) (n N : ℕ) :
    FinUnitaryRep G n →ᵇ Matrix (Fin n) (Fin n) ℂ :=
  BoundedContinuousFunction.mkOfBound ⟨fun π => repMat π (partProd w S N), continuous_repMat _⟩ 2
    fun π π' => by
      refine (dist_le_norm_add_norm _ _).trans ?_
      have := norm_repMat_le π (partProd w S N)
      have := norm_repMat_le π' (partProd w S N)
      simp only [ContinuousMap.coe_mk]
      linarith

/-- The decay hypothesis: `‖1 - π(w j)‖ ≤ C(n) 2⁻ʲ` uniformly in `π ∈ FinUnitaryRep G n`. -/
def Decays (w : ℕ → G) : Prop :=
  ∀ n : ℕ, ∃ C : ℝ, ∀ (π : FinUnitaryRep G n) (j : ℕ), uLen (repHom π (w j)) ≤ C * (1 / 2) ^ j

/-- The partial products converge uniformly on each `FinUnitaryRep G n`. -/
theorem exists_lim {w : ℕ → G} (hw : Decays w) (S : Set ℕ) (n : ℕ) :
    ∃ F : FinUnitaryRep G n →ᵇ Matrix (Fin n) (Fin n) ℂ,
      Tendsto (approx w S n) atTop (𝓝 F) := by
  obtain ⟨C₀, hC₀⟩ := hw n
  set C := max C₀ 0
  have hC0 : 0 ≤ C := le_max_right _ _
  have hC : ∀ (π : FinUnitaryRep G n) (j : ℕ), uLen (repHom π (w j)) ≤ C * (1 / 2) ^ j :=
    fun π j => (hC₀ π j).trans (by gcongr; exact le_max_left _ _)
  have hcauchy : CauchySeq (approx w S n) := by
    refine cauchySeq_of_dist_le_of_summable (fun N => C * (1 / 2) ^ N) (fun N => ?_)
      ((summable_geometric_of_lt_one (by norm_num) (by norm_num)).mul_left C)
    rw [BoundedContinuousFunction.dist_le (by positivity)]
    intro π
    simp only [approx, BoundedContinuousFunction.mkOfBound_coe, ContinuousMap.coe_mk]
    rw [dist_partProd_succ]
    exact (uLen_factor_le π w S N).trans (hC π N)
  exact cauchySeq_tendsto_of_complete hcauchy

/-- The limit of the partial products, as a bounded continuous function of the representation. -/
noncomputable def limFun {w : ℕ → G} (hw : Decays w) (S : Set ℕ) (n : ℕ) :
    FinUnitaryRep G n →ᵇ Matrix (Fin n) (Fin n) ℂ :=
  Classical.choose (exists_lim hw S n)

/-- The partial products converge uniformly to `limFun`. -/
theorem tendsto_limFun {w : ℕ → G} (hw : Decays w) (S : Set ℕ) (n : ℕ) :
    Tendsto (approx w S n) atTop (𝓝 (limFun hw S n)) :=
  Classical.choose_spec (exists_lim hw S n)

/-- Pointwise convergence of the partial products, in the normed algebra of matrices. -/
theorem tendsto_limFun_apply {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ}
    (π : FinUnitaryRep G n) :
    Tendsto (fun N => repMat π (partProd w S N)) atTop (𝓝 (limFun hw S n π)) :=
  ((continuous_eval_const π).tendsto _).comp (tendsto_limFun hw S n)

/-- Pointwise convergence of the partial products, entrywise. -/
theorem tendsto_limFun_pi {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ}
    (π : FinUnitaryRep G n) :
    Tendsto (fun N => ((π.val (partProd w S N)).val : Fin n → Fin n → ℂ)) atTop
      (𝓝 ((limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) : Fin n → Fin n → ℂ)) :=
  tendsto_limFun_apply hw S π

/-- An identity between continuous functions of two convergent sequences passes to the limit. -/
theorem lim_eq {α β γ : Type*} [TopologicalSpace α] [TopologicalSpace β] [TopologicalSpace γ]
    [T2Space γ] {u : ℕ → α} {v : ℕ → β} {a : α} {b : β} (hu : Tendsto u atTop (𝓝 a))
    (hv : Tendsto v atTop (𝓝 b)) {Φ : α → γ} {Ψ : β → γ} (hΦ : Continuous Φ)
    (hΨ : Continuous Ψ) (h : ∀ N, Φ (u N) = Ψ (v N)) : Φ a = Ψ b := by
  refine tendsto_nhds_unique ((hΦ.tendsto a).comp hu) ?_
  have := (hΨ.tendsto b).comp hv
  simpa only [Function.comp_def, ← h] using this

/-- An identity `Φ (u N) = c` passes to the limit. -/
theorem lim_eq_const {α γ : Type*} [TopologicalSpace α] [TopologicalSpace γ] [T2Space γ]
    {u : ℕ → α} {a : α} (hu : Tendsto u atTop (𝓝 a)) {Φ : α → γ} (hΦ : Continuous Φ) {c : γ}
    (h : ∀ N, Φ (u N) = c) : Φ a = c :=
  lim_eq hu (tendsto_const_nhds (x := c)) hΦ continuous_id h

/-- The limit matrices are unitary. -/
theorem limFun_unitary {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ} (π : FinUnitaryRep G n)
    (i j : Fin n) :
    Finset.univ.sum (fun k : Fin n => (limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) i k *
      star ((limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) j k)) = if i = j then 1 else 0 :=
  lim_eq_const (tendsto_limFun_pi hw S π)
    (Φ := fun A : Fin n → Fin n → ℂ => Finset.univ.sum fun k : Fin n => A i k * star (A j k))
    (by fun_prop) fun N => (π.val (partProd w S N)).property i j

/-- The element of the Chu quasi-dual given by the infinite product `∏_{j ∈ S} w j`. -/
noncomputable def chuElem {w : ℕ → G} (hw : Decays w) (S : Set ℕ) : ChuQuasiDual G :=
  ⟨fun n => ⟨fun π => ⟨(limFun hw S n π : Matrix (Fin n) (Fin n) ℂ), limFun_unitary hw S π⟩,
      by
        have : Continuous fun π => ((limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) :
            Fin n → Fin n → ℂ) := (limFun hw S n).continuous
        exact this.subtype_mk _⟩,
    by
      intro n U π₁ π₂ h
      exact lim_eq (tendsto_limFun_pi hw S π₂) (tendsto_limFun_pi hw S π₁)
        (Φ := fun A => matMul A U.val) (Ψ := fun B => matMul U.val B)
        (by unfold matMul; fun_prop) (by unfold matMul; fun_prop) fun N => h _,
    by
      intro m n e π₁ π₂ π h
      refine ⟨fun i j => ?_, fun i j => ?_, fun i j => ?_, fun i j => ?_⟩
      · exact lim_eq (tendsto_limFun_pi hw S π) (tendsto_limFun_pi hw S π₁)
          (Φ := fun A => A (e (Sum.inl i)) (e (Sum.inl j))) (Ψ := fun B => B i j)
          (by fun_prop) (by fun_prop) fun N => (h (partProd w S N)).1 i j
      · exact lim_eq (tendsto_limFun_pi hw S π) (tendsto_limFun_pi hw S π₂)
          (Φ := fun A => A (e (Sum.inr i)) (e (Sum.inr j))) (Ψ := fun B => B i j)
          (by fun_prop) (by fun_prop) fun N => (h (partProd w S N)).2.1 i j
      · exact lim_eq_const (tendsto_limFun_pi hw S π)
          (Φ := fun A => A (e (Sum.inl i)) (e (Sum.inr j)))
          (by fun_prop) fun N => (h (partProd w S N)).2.2.1 i j
      · exact lim_eq_const (tendsto_limFun_pi hw S π)
          (Φ := fun A => A (e (Sum.inr i)) (e (Sum.inl j)))
          (by fun_prop) fun N => (h (partProd w S N)).2.2.2 i j,
    by
      intro m n e π₁ π₂ π h a b
      exact lim_eq (tendsto_limFun_pi hw S π)
        ((tendsto_limFun_pi hw S π₁).prodMk_nhds (tendsto_limFun_pi hw S π₂))
        (Φ := fun A => A (e a) (e b)) (Ψ := fun B => B.1 a.1 b.1 * B.2 a.2 b.2)
        (by fun_prop) (by fun_prop) fun N => h (partProd w S N) a b⟩

/-- The value of `chuElem` at `π` is the limit of the partial products. -/
theorem chuElem_apply {w : ℕ → G} (hw : Decays w) (S : Set ℕ) {n : ℕ} (π : FinUnitaryRep G n) :
    ((chuElem hw S).val n π).val = (limFun hw S n π : Matrix (Fin n) (Fin n) ℂ) := rfl

/-! ### Different sets give different elements -/

omit [TopologicalSpace G] in
/-- Partial products for two sets that agree below `i` agree up to `i`. -/
theorem partProd_eq_of_agree (w : ℕ → G) {S T : Set ℕ} {i : ℕ} (h : ∀ j < i, j ∈ S ↔ j ∈ T) :
    ∀ N ≤ i, partProd w S N = partProd w T N
  | 0, _ => rfl
  | N + 1, hN => by
    classical
    rw [partProd, partProd, partProd_eq_of_agree w h N (by omega)]
    congr 1
    simp only [factor, h N (by omega)]

/-- The length of a block of the product is at most the sum of the lengths of its factors. -/
theorem uLen_tail_le {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (S : Set ℕ) {M : ℕ} :
    ∀ N, M ≤ N → uLen (repHom π ((partProd w S M)⁻¹ * partProd w S N)) ≤
      ∑ j ∈ Finset.Ico M N, uLen (repHom π (factor w S j)) := by
  intro N hN
  induction N, hN using Nat.le_induction with
  | base => simp [uLen_one]
  | succ N hMN ih =>
    rw [partProd, ← mul_assoc, map_mul, Finset.sum_Ico_succ_top hMN]
    exact (isThomLength_uLen.mul_le _ _).trans (by linarith)

/-- A tail bound for sums of lengths. -/
theorem sum_tail_le {n : ℕ} (π : FinUnitaryRep G n) (w : ℕ → G) (X : Set ℕ) {i : ℕ} {c : ℝ}
    (hc : 0 ≤ c) (htail : ∀ j, i < j → uLen (repHom π (w j)) ≤ c / 8 * (1 / 2) ^ j) (N : ℕ) :
    ∑ j ∈ Finset.Ico (i + 1) N, uLen (repHom π (factor w X j)) ≤ c / 4 := by
  calc ∑ j ∈ Finset.Ico (i + 1) N, uLen (repHom π (factor w X j))
      ≤ ∑ j ∈ Finset.Ico (i + 1) N, c / 8 * (1 / 2 : ℝ) ^ j := by
        refine Finset.sum_le_sum fun j hj => (uLen_factor_le π w X j).trans (htail j ?_)
        rw [Finset.mem_Ico] at hj; omega
    _ ≤ ∑ j ∈ Finset.range N, c / 8 * (1 / 2 : ℝ) ^ j := by
        refine Finset.sum_le_sum_of_subset_of_nonneg (fun j hj => ?_) fun _ _ _ => by positivity
        rw [Finset.mem_Ico] at hj; rw [Finset.mem_range]; omega
    _ = c / 8 * ∑ j ∈ Finset.range N, (1 / 2 : ℝ) ^ j := by rw [Finset.mul_sum]
    _ ≤ c / 8 * 2 := by gcongr; exact sum_geometric_two_le N
    _ = c / 4 := by ring

/-- **Separation.** Let `i` be the first index at which `S` and `T` differ, with `i ∈ S`. If some
representation `π` moves `w i` by `c > 0` and moves every later `w j` by at most `c 2⁻ʲ / 8`, then
the elements of the quasi-dual given by `S` and `T` differ at `π`. -/
theorem chuElem_ne {w : ℕ → G} (hw : Decays w) {S T : Set ℕ} {i : ℕ}
    (hST : ∀ j < i, j ∈ S ↔ j ∈ T) (hiS : i ∈ S) (hiT : i ∉ T) {d : ℕ} (π : FinUnitaryRep G d)
    (hc0 : 0 < uLen (repHom π (w i)))
    (htail : ∀ j, i < j → uLen (repHom π (w j)) ≤ uLen (repHom π (w i)) / 8 * (1 / 2) ^ j) :
    (chuElem hw S).val d π ≠ (chuElem hw T).val d π := by
  classical
  set c := uLen (repHom π (w i)) with hc
  have key : ∀ N, i + 1 ≤ N →
      c / 2 ≤ dist (repMat π (partProd w S N)) (repMat π (partProd w T N)) := by
    intro N hN
    obtain ⟨a, haS⟩ : ∃ a, partProd w S i = a := ⟨_, rfl⟩
    have hTa : partProd w T i = a := (partProd_eq_of_agree w hST i le_rfl).symm.trans haS
    have hS1 : partProd w S (i + 1) = a * w i := by simp [partProd, factor, hiS, haS]
    have hT1 : partProd w T (i + 1) = a := by simp [partProd, factor, hiT, hTa]
    obtain ⟨tS, eS', htS⟩ : ∃ t, partProd w S N = partProd w S (i + 1) * t ∧
        t = (partProd w S (i + 1))⁻¹ * partProd w S N := ⟨_, by group, rfl⟩
    obtain ⟨tT, eT', htT⟩ : ∃ t, partProd w T N = partProd w T (i + 1) * t ∧
        t = (partProd w T (i + 1))⁻¹ * partProd w T N := ⟨_, by group, rfl⟩
    rw [hS1] at eS'
    rw [hT1] at eT'
    have eS : partProd w S N = a * w i * tS := eS'
    have eT : partProd w T N = a * tT := eT'
    have bS : uLen (repHom π tS) ≤ c / 4 := by
      rw [htS]; exact (uLen_tail_le π w S N hN).trans (sum_tail_le π w S hc0.le htail N)
    have bT : uLen (repHom π tT) ≤ c / 4 := by
      rw [htT]; exact (uLen_tail_le π w T N hN).trans (sum_tail_le π w T hc0.le htail N)
    have hdist : dist (repMat π (partProd w S N)) (repMat π (partProd w T N)) =
        ‖(repHom π (w i) : Matrix (Fin d) (Fin d) ℂ) * (repHom π tS : Matrix (Fin d) (Fin d) ℂ) -
          (repHom π tT : Matrix (Fin d) (Fin d) ℂ)‖ := by
      rw [dist_eq_norm, repMat, repMat, eS, eT, map_mul, map_mul, map_mul, Submonoid.coe_mul,
        Submonoid.coe_mul, Submonoid.coe_mul, mul_assoc, ← mul_sub, norm_unitary_mul]
    set Z : Matrix (Fin d) (Fin d) ℂ := (repHom π (w i) : Matrix (Fin d) (Fin d) ℂ)
    set P : Matrix (Fin d) (Fin d) ℂ := (repHom π tS : Matrix (Fin d) (Fin d) ℂ)
    set Q : Matrix (Fin d) (Fin d) ℂ := (repHom π tT : Matrix (Fin d) (Fin d) ℂ)
    have h1 : ‖Z * P - Z‖ = uLen (repHom π tS) := by
      have := norm_mul_sub_self (repHom π (w i)) (repHom π tS)
      rwa [Submonoid.coe_mul] at this
    have h2 : ‖Q - 1‖ = uLen (repHom π tT) := (uLen_eq_norm_sub_one _).symm
    have h3 : c = ‖Z - 1‖ := uLen_eq_norm_sub_one _
    have tri : ‖Z - 1‖ ≤ ‖Z * P - Q‖ + ‖Z * P - Z‖ + ‖Q - 1‖ := by
      have e : Z - 1 = (Z * P - Q) - (Z * P - Z) + (Q - 1) := by abel
      rw [e]
      exact (norm_add_le _ _).trans (by linarith [norm_sub_le (Z * P - Q) (Z * P - Z)])
    rw [hdist]
    linarith
  have hlim : c / 2 ≤ dist (limFun hw S d π) (limFun hw T d π) :=
    ge_of_tendsto ((tendsto_limFun_apply hw S π).dist (tendsto_limFun_apply hw T π))
      (eventually_atTop.2 ⟨i + 1, key⟩)
  intro heq
  have : (limFun hw S d π : Matrix (Fin d) (Fin d) ℂ) = limFun hw T d π := by
    rw [← chuElem_apply, ← chuElem_apply, heq]
  rw [this, dist_self] at hlim
  linarith

end TopologyByExample.OpenProblems.Solutions.TbeOp0163
