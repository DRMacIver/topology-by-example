/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp0464.Evaluation

/-!
# Restricting Chu quasi-representations to the unit quaternions

The alternating line in the tensor square of the two-dimensional representation is fixed.
After adjoining the trivial representation a unitary can exchange that line with the new
coordinate. Preserving this intertwining relation forces the determinant of the restricted
quasi-representation to be one. The first row then determines the entire matrix.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public noncomputable section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1151

open Opit2Ch38To55 TbeOp0464

variable {n : ℕ}

private abbrev Sq (n : ℕ) := Fin n → Fin n → ℂ

private def adj (A : Sq n) : Sq n := fun i j ↦ star (A j i)

private theorem unitary_adj (A : UnitaryMatrix n) : matMul A.val (adj A.val) = matId n := by
  funext i j
  exact A.property i j

private def twice (A : Sq n) : Sq (n * n) := fun i j ↦
  let a : Fin n × Fin n := finProdFinEquiv.symm i
  let b : Fin n × Fin n := finProdFinEquiv.symm j
  A a.1 b.1 * A a.2 b.2

private theorem twice_apply (A : Sq n) (a b : Fin n × Fin n) :
    twice A (finProdFinEquiv a) (finProdFinEquiv b) = A a.1 b.1 * A a.2 b.2 := by
  simp [twice]

private theorem twice_id : twice (matId n) = matId (n * n) := by
  funext i j
  obtain ⟨⟨a, b⟩, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective i
  obtain ⟨⟨c, d⟩, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective j
  by_cases h : a = c <;> simp [twice_apply, matId, h]

private theorem twice_mul (A B : Sq n) :
    twice (matMul A B) = matMul (twice A) (twice B) := by
  funext i j
  obtain ⟨a, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective i
  obtain ⟨b, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective j
  rw [twice_apply]
  unfold matMul
  rw [Finset.sum_mul_sum, ← (finProdFinEquiv (m := n) (n := n)).sum_comp,
    Fintype.sum_prod_type]
  simp only [twice_apply]
  exact Finset.sum_congr rfl fun _ _ ↦ Finset.sum_congr rfl fun _ _ ↦ mul_mul_mul_comm _ _ _ _

private def tensorSquare (π : FinUnitaryRep G n) : FinUnitaryRep G (n * n) :=
  ⟨⟨fun g ↦ ⟨twice (π.val g).val, by
      have ha (A : Sq n) : adj (twice A) = twice (adj A) := by
        funext i j
        simp [twice, adj, star_mul']
      have hu : matMul (twice (π.val g).val) (adj (twice (π.val g).val)) = matId (n * n) := by
        rw [ha, ← twice_mul, unitary_adj, twice_id]
      exact fun i j ↦ congrFun (congrFun hu i) j⟩, continuous_of_discreteTopology⟩,
    by change twice (π.val 1).val = _; rw [π.property.1, twice_id],
    fun g h ↦ by
      change twice (π.val (g * h)).val = matMul (twice (π.val g).val) (twice (π.val h).val)
      rw [π.property.2, twice_mul]⟩

private theorem tensorSquare_apply (p : ChuQuasiDual G) (π : FinUnitaryRep G n) :
    (p.val _ (tensorSquare π)).val = twice (p.val n π).val := by
  funext i j
  obtain ⟨a, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective i
  obtain ⟨b, rfl⟩ := (finProdFinEquiv (m := n) (n := n)).surjective j
  rw [twice_apply]
  exact p.property.2.2 n n finProdFinEquiv π π (tensorSquare π)
    (fun g ↦ twice_apply (π.val g).val) a b

private def trivRep : FinUnitaryRep G 1 :=
  ⟨⟨fun _ ↦ ⟨fun _ _ ↦ 1, by simp⟩,
    continuous_of_discreteTopology⟩, by
      funext i j
      simp [matId, Subsingleton.elim i j],
    fun g h ↦ by funext i j; simp [matMul]⟩

private theorem trivRep_apply (p : ChuQuasiDual G) : (p.val 1 trivRep).val 0 0 = 1 := by
  have ht := p.property.2.2 1 1 finProdFinEquiv trivRep trivRep trivRep
    (fun _ _ _ ↦ (one_mul (1 : ℂ)).symm) (0, 0) (0, 0)
  change (p.val 1 trivRep).val 0 0 = (p.val 1 trivRep).val 0 0 * (p.val 1 trivRep).val 0 0 at ht
  have hn : (p.val 1 trivRep).val 0 0 ≠ 0 := by
    intro he
    have hu := (p.val 1 trivRep).property 0 0
    simp [he] at hu
  exact mul_left_cancel₀ hn (ht.symm.trans (mul_one _).symm)

private def pad (A : Sq n) : Sq (n + 1) :=
  Fin.lastCases (Fin.lastCases 1 fun _ ↦ 0) fun i ↦ Fin.lastCases 0 (A i)

private theorem pad_id : pad (matId n) = matId (n + 1) := by
  funext i j
  have h (i : Fin n) : Fin.last n ≠ i.castSucc := (Fin.castSucc_ne_last _).symm
  cases i using Fin.lastCases <;> cases j using Fin.lastCases <;> simp [pad, matId, h]

private theorem pad_mul (A B : Sq n) :
    pad (matMul A B) = matMul (pad A) (pad B) := by
  funext i j
  cases i using Fin.lastCases <;> cases j using Fin.lastCases <;>
    simp [pad, matMul, Fin.sum_univ_castSucc]

private def plusTriv (π : FinUnitaryRep G n) : FinUnitaryRep G (n + 1) :=
  ⟨⟨fun g ↦ ⟨pad (π.val g).val, by
      have ha (A : Sq n) : adj (pad A) = pad (adj A) := by
        funext i j
        cases i using Fin.lastCases <;> cases j using Fin.lastCases <;> simp [pad, adj]
      have hu : matMul (pad (π.val g).val) (adj (pad (π.val g).val)) = matId (n + 1) := by
        rw [ha, ← pad_mul, unitary_adj, pad_id]
      exact fun i j ↦ congrFun (congrFun hu i) j⟩, continuous_of_discreteTopology⟩,
    by change pad (π.val 1).val = _; rw [π.property.1, pad_id],
    fun g h ↦ by
      change pad (π.val (g * h)).val = matMul (pad (π.val g).val) (pad (π.val h).val)
      rw [π.property.2, pad_mul]⟩

private theorem plusTriv_apply (p : ChuQuasiDual G) (π : FinUnitaryRep G n) :
    (p.val _ (plusTriv π)).val = pad (p.val n π).val := by
  obtain ⟨h₀₀, h₁₁, h₀₁, h₁₀⟩ := p.property.2.1 n 1 finSumFinEquiv π trivRep (plusTriv π)
    (fun g ↦ by
      refine ⟨fun i j ↦ ?_, fun i j ↦ ?_, fun i j ↦ ?_, fun i j ↦ ?_⟩
      · change pad (π.val g).val i.castSucc j.castSucc = _
        simp [pad]
      · fin_cases i; fin_cases j
        change pad (π.val g).val (Fin.last n) (Fin.last n) = 1
        simp [pad]
      · fin_cases j
        change pad (π.val g).val i.castSucc (Fin.last n) = 0
        simp [pad]
      · fin_cases i
        change pad (π.val g).val (Fin.last n) j.castSucc = 0
        simp [pad])
  funext i j
  cases i using Fin.lastCases <;> cases j using Fin.lastCases <;> simp only [pad,
    Fin.lastCases_last, Fin.lastCases_castSucc]
  · exact (h₁₁ 0 0).trans (trivRep_apply p)
  · exact h₁₀ 0 _
  · exact h₀₁ _ 0
  · exact h₀₀ _ _

private def squarePlusOne (A : Sq 2) : Sq 5 :=
  let a := A 0 0
  let b := A 0 1
  let c := A 1 0
  let d := A 1 1
  ![![a*a, a*b, b*a, b*b, 0],
    ![a*c, a*d, b*c, b*d, 0],
    ![c*a, c*b, d*a, d*b, 0],
    ![c*c, c*d, d*c, d*d, 0],
    ![0,   0,   0,   0,   1]]

private theorem pad_twice (A : Sq 2) : pad (twice A) = squarePlusOne A := by
  funext i j
  fin_cases i <;> fin_cases j <;> rfl

private def phase : ℂ := ⟨1 / 2, 1 / 2⟩

private theorem phase_ne_zero : phase ≠ 0 := by
  intro h
  have hh := congrArg Complex.re h
  norm_num [phase] at hh

private def exchange : UnitaryMatrix 5 :=
  ⟨![![1, 0, 0, 0, 0],
      ![0, 1/2, 1/2, 0, phase],
      ![0, 1/2, 1/2, 0, -phase],
      ![0, 0, 0, 1, 0],
      ![0, phase, -phase, 0, 0]], by
    intro i j
    fin_cases i <;> fin_cases j <;> norm_num [Fin.sum_univ_five, phase, Complex.star_def] <;>
      apply Complex.ext <;> norm_num [Complex.div_re, Complex.div_im, Complex.normSq_apply]⟩

private theorem exchange_commutes (A : Sq 2) (h : A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1) :
    matMul (squarePlusOne A) exchange.val = matMul exchange.val (squarePlusOne A) := by
  funext i j
  fin_cases i <;> fin_cases j <;>
    simp [matMul, Fin.sum_univ_five, squarePlusOne, exchange] <;> ring_nf
  · linear_combination phase * h
  · linear_combination -phase * h
  · linear_combination -phase * h
  · linear_combination phase * h

private theorem det_of_exchange (A : Sq 2)
    (h : matMul (squarePlusOne A) exchange.val = matMul exchange.val (squarePlusOne A)) :
    A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
  have h' := congrFun (congrFun h 1) 4
  simp [matMul, Fin.sum_univ_five, squarePlusOne, exchange] at h'
  apply mul_right_cancel₀ phase_ne_zero
  linear_combination h'

private theorem quat_det (x : ThreeSphere) :
    (quat x).val 0 0 * (quat x).val 1 1 - (quat x).val 0 1 * (quat x).val 1 0 = 1 := by
  have h := Quaternion.normSq_eq_norm_mul_self x.val
  rw [Quaternion.normSq_def', norm_eq_of_mem_sphere, one_mul] at h
  apply Complex.ext <;> norm_num [quat] <;> linarith

/-- The alternating line in the tensor square of each evaluation representation is trivial.
The unitary exchanging that line with an additional trivial coordinate is an intertwiner.
Commuting with it forces the determinant of the quasi-representation to equal one. -/
theorem rho_det (p : ChuQuasiDual G) (x : ThreeSphere) :
    let A := (p.val 2 (rho x)).val
    A 0 0 * A 1 1 - A 0 1 * A 1 0 = 1 := by
  let π := plusTriv (tensorSquare (rho x))
  have hπ (g : G) : (π.val g).val = squarePlusOne (quat (g.toMap x)).val :=
    pad_twice (quat (g.toMap x)).val
  have h := p.property.1 5 exchange π π fun g ↦ by
    rw [hπ]
    exact exchange_commutes _ (quat_det _)
  have he : (p.val 5 π).val = squarePlusOne (p.val 2 (rho x)).val := by
    unfold π
    rw [plusTriv_apply, tensorSquare_apply p (rho x), pad_twice]
  rw [he] at h
  exact det_of_exchange _ h

/-- A special unitary matrix equals the quaternionic matrix of its first row. -/
theorem quat_firstRow_of_det (A : UnitaryMatrix 2)
    (h : A.val 0 0 * A.val 1 1 - A.val 0 1 * A.val 1 0 = 1) : quat (firstRow A) = A := by
  have h₀ := A.property 0 0
  have h₁ := A.property 1 0
  simp only [Fin.sum_univ_two, ite_true, ite_eq_right (by decide : (1 : Fin 2) ≠ 0)] at h₀ h₁
  have hc : A.val 1 0 = -star (A.val 0 1) := by
    linear_combination A.val 0 0 * h₁ - A.val 1 0 * h₀ - star (A.val 0 1) * h
  have hd : A.val 1 1 = star (A.val 0 0) := by
    linear_combination A.val 0 1 * h₁ - A.val 1 1 * h₀ + star (A.val 0 0) * h
  apply Subtype.ext
  funext i j
  fin_cases i <;> fin_cases j <;> apply Complex.ext <;>
    simp [quat, firstRow, hc, hd]

/-- On the compact family of point evaluations, all Chu quasi-representations are
quaternionic. Consequently their sphere maps respect pointwise multiplication. -/
theorem quat_traceMap (p : ChuQuasiDual G) (x : ThreeSphere) :
    quat (traceMap p x) = p.val 2 (rho x) := by
  rw [traceMap_apply]
  exact quat_firstRow_of_det _ (rho_det p x)

end TopologyByExample.OpenProblems.Solutions.TbeOp1151
