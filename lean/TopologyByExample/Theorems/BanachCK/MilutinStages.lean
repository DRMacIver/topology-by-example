/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Theorems.BanachCK.MilutinDigits
public import TopologyByExample.Theorems.BanachCK.ContinuousFunctions
public import Mathlib.Topology.MetricSpace.PiNat
public import Mathlib.Data.Nat.Pairing
public import Mathlib.Data.Fin.Tuple.Basic
public import Mathlib.Topology.UnitInterval

/-!
# The stage operators of Miljutin's averaging

Let `W = ℕ → Fin 3` and let `Q = ℕ → [0, 1]`. A point `z ∈ W` is cut into countably many digit
sequences: `coord z i = (k ↦ z (Nat.pair i k))`. The map `Φ : W → Q`, `Φ z i = ψ (coord z i)`
(with `ψ` the value of a digit sequence, see `MilutinDigits`), is continuous and onto.

For `t ∈ Q` the *stage weight* of the first `n` positions of `z` is
`V_n(z, t) = ∏_{m < n} p_{z m}(s_{k_m}(coord z i_m, t_{i_m}))`, where `(i_m, k_m) = unpair m`.
It depends on `z` only through `z 0, …, z (n-1)` and, for each `z`, is a continuous function of `t`.
The *stage operator*

`U_n f (t) = ∑_{a : Fin n → Fin 3} V_n(ext a, t) · f(ext a)`

(with `ext a` the extension of `a` by `0`) is linear in `f ∈ C(W)` with values in `C(Q)`, and has
norm at most `1`. The weights add up to `1` and are consistent from stage `n` to stage `n + 1`:
this is what makes the sequence `U_n f` Cauchy
(`TopologyByExample.Theorems.BanachCK.MilutinAveraging`).

## Main declarations

* `Milutin.stage`, `Milutin.stageOp`: the weights `V_n` and the operators `U_n`.
* `Milutin.sum_stage_eq_one`: `∑_a V_n(ext a, t) = 1`.
* `Milutin.sum_stage_succ`: the one-step consistency, for functions depending only on the first
  `n` digits.
* `Milutin.exists_forall_agree_lt`: a continuous function on `W` varies by less than `ε` between two
  points that agree on a long enough initial segment.

## References

S. Z. Ditor, *On a lemma of Milutin concerning averaging operators in continuous function spaces*,
Trans. Amer. Math. Soc. 149 (1970), 443–452.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public section

open Finset Set Topology

namespace TopologyByExample

namespace BanachCK

namespace Milutin

noncomputable section

/-- The `i`-th digit sequence of `z : ℕ → Fin 3`: `k ↦ z (Nat.pair i k)`. -/
def coord (z : ℕ → Fin 3) (i : ℕ) : ℕ → Fin 3 := fun k => z (Nat.pair i k)

/-- The factor of the stage weight at the position `m = pair i k`. -/
def posWeight (z : ℕ → Fin 3) (t : ℕ → ℝ) (m : ℕ) : ℝ :=
  digitWeight (z m) (digitState (coord z m.unpair.1) (t m.unpair.1) m.unpair.2)

/-- The stage weight `V_n(z, t)`. -/
def stage (n : ℕ) (z : ℕ → Fin 3) (t : ℕ → ℝ) : ℝ := ∏ m ∈ range n, posWeight z t m

theorem posWeight_nonneg (z : ℕ → Fin 3) (t : ℕ → ℝ) (m : ℕ) : 0 ≤ posWeight z t m :=
  digitWeight_nonneg _ _

theorem stage_nonneg (n : ℕ) (z : ℕ → Fin 3) (t : ℕ → ℝ) : 0 ≤ stage n z t :=
  prod_nonneg fun m _ => posWeight_nonneg z t m

@[simp] theorem stage_zero (z : ℕ → Fin 3) (t : ℕ → ℝ) : stage 0 z t = 1 := by simp [stage]

theorem stage_succ (n : ℕ) (z : ℕ → Fin 3) (t : ℕ → ℝ) :
    stage (n + 1) z t = stage n z t * posWeight z t n := prod_range_succ _ _

theorem stage_pos_iff {n : ℕ} {z : ℕ → Fin 3} {t : ℕ → ℝ} :
    0 < stage n z t ↔ ∀ m < n, 0 < posWeight z t m := by
  refine ⟨fun h m hm => ?_, fun h => prod_pos fun m hm => h m (mem_range.1 hm)⟩
  by_contra hcon
  have h0 : posWeight z t m = 0 := le_antisymm (not_lt.1 hcon) (posWeight_nonneg _ _ _)
  have : stage n z t = 0 := prod_eq_zero (f := fun m => posWeight z t m) (mem_range.2 hm) h0
  exact absurd h (by rw [this]; exact lt_irrefl 0)

theorem posWeight_congr {z z' : ℕ → Fin 3} (t : ℕ → ℝ) {m : ℕ}
    (h : ∀ m' ≤ m, z m' = z' m') : posWeight z t m = posWeight z' t m := by
  unfold posWeight
  have hm : Nat.pair m.unpair.1 m.unpair.2 = m := Nat.pair_unpair m
  have hst : digitState (coord z m.unpair.1) (t m.unpair.1) m.unpair.2 =
      digitState (coord z' m.unpair.1) (t m.unpair.1) m.unpair.2 :=
    digitState_congr _ fun l hl => by
      have : Nat.pair m.unpair.1 l < m :=
        lt_of_lt_of_eq (Nat.pair_lt_pair_right _ hl) hm
      exact h _ this.le
  rw [h m le_rfl, hst]

/-- The stage weight `V_n(z, t)` only depends on `z 0, …, z (n-1)`. -/
theorem stage_congr {n : ℕ} {z z' : ℕ → Fin 3} (t : ℕ → ℝ) (h : ∀ m < n, z m = z' m) :
    stage n z t = stage n z' t :=
  prod_congr rfl fun _ hm => posWeight_congr t fun m' hm' => h m' (lt_of_le_of_lt hm'
    (mem_range.1 hm))

theorem continuous_stage (n : ℕ) (z : ℕ → Fin 3) :
    Continuous fun t : ℕ → unitInterval => stage n z fun i => (t i : ℝ) := by
  unfold stage posWeight
  refine continuous_finsetProd _ fun m _ => ?_
  exact (continuous_digitWeight _).comp
    ((continuous_digitState _ _).comp (continuous_subtypeVal.comp (continuous_apply _)))

/-! ### Extension of finite prefixes -/

/-- Extend a prefix `a : Fin n → Fin 3` by `0`. -/
def extend {n : ℕ} (a : Fin n → Fin 3) : ℕ → Fin 3 := fun m => if h : m < n then a ⟨m, h⟩ else 0

theorem extend_of_lt {n : ℕ} (a : Fin n → Fin 3) {m : ℕ} (h : m < n) : extend a m = a ⟨m, h⟩ :=
  by simp [extend, h]

theorem extend_of_le {n : ℕ} (a : Fin n → Fin 3) {m : ℕ} (h : n ≤ m) : extend a m = 0 :=
  by simp [extend, not_lt.2 h]

theorem extend_snoc {n : ℕ} (a : Fin n → Fin 3) (j : Fin 3) :
    extend (Fin.snoc (α := fun _ => Fin 3) a j) = Function.update (extend a) n j := by
  funext m
  rcases lt_trichotomy m n with h | rfl | h
  · rw [extend_of_lt _ (Nat.lt_succ_of_lt h), Function.update_of_ne h.ne, extend_of_lt _ h]
    exact Fin.snoc_castSucc (α := fun _ => Fin 3) (i := ⟨m, h⟩) (p := a) (x := j)
  · rw [extend_of_lt _ (Nat.lt_succ_self m), Function.update_self]
    exact Fin.snoc_last (α := fun _ => Fin 3) (p := a) (x := j)
  · rw [extend_of_le _ (Nat.succ_le_of_lt h), Function.update_of_ne h.ne', extend_of_le _ h.le]

/-- Summing over prefixes of length `n + 1` is summing over prefixes of length `n` and a last
digit. -/
theorem sum_extend_succ (n : ℕ) (H : (ℕ → Fin 3) → ℝ) :
    ∑ b : Fin (n + 1) → Fin 3, H (extend b) =
      ∑ a : Fin n → Fin 3, ∑ j : Fin 3, H (Function.update (extend a) n j) := by
  rw [← (Fin.snocEquiv fun _ => Fin 3).sum_comp, Fintype.sum_prod_type_right]
  refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun j _ => ?_
  rw [← extend_snoc a j]
  rfl

/-- One more digit does not change the first `n` digits, and the factor at position `n` only
depends on the first `n` digits. -/
theorem stage_update (n : ℕ) (z : ℕ → Fin 3) (j : Fin 3) (t : ℕ → ℝ) :
    stage (n + 1) (Function.update z n j) t =
      stage n z t * digitWeight j (digitState (coord z n.unpair.1) (t n.unpair.1) n.unpair.2) := by
  rw [stage_succ, stage_congr (z' := z) t (fun m hm => Function.update_of_ne hm.ne _ _)]
  congr 1
  unfold posWeight
  rw [Function.update_self]
  congr 1
  refine digitState_congr _ fun l hl => ?_
  have hm : Nat.pair n.unpair.1 n.unpair.2 = n := Nat.pair_unpair n
  have : Nat.pair n.unpair.1 l < n := lt_of_lt_of_eq (Nat.pair_lt_pair_right _ hl) hm
  exact Function.update_of_ne this.ne _ _

/-- (U2.) The stage weights over all prefixes of length `n` add up to `1`. -/
theorem sum_stage_eq_one (n : ℕ) (t : ℕ → ℝ) :
    ∑ a : Fin n → Fin 3, stage n (extend a) t = 1 := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [sum_extend_succ (H := fun z => stage (n + 1) z t)]
    simp_rw [stage_update, ← Finset.mul_sum, digitWeight_sum, mul_one]
    exact ih

/-- (U3.) One-step consistency: if `G` only depends on the first `n` digits, then the stage-`n + 1`
average of `G` equals the stage-`n` average. -/
theorem sum_stage_succ {n : ℕ} (t : ℕ → ℝ) {G : (ℕ → Fin 3) → ℝ}
    (hG : ∀ z z' : ℕ → Fin 3, (∀ m < n, z m = z' m) → G z = G z') :
    ∑ b : Fin (n + 1) → Fin 3, stage (n + 1) (extend b) t * G (extend b) =
      ∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a) := by
  rw [sum_extend_succ (H := fun z => stage (n + 1) z t * G z)]
  refine Finset.sum_congr rfl fun a _ => ?_
  have hG' : ∀ j : Fin 3, G (Function.update (extend a) n j) = G (extend a) := fun j =>
    hG _ _ fun m hm => Function.update_of_ne hm.ne _ _
  simp_rw [stage_update, hG', mul_assoc, ← Finset.mul_sum, ← Finset.sum_mul, digitWeight_sum,
    one_mul]

/-- (U4.) Iterated consistency. -/
theorem sum_stage_eq_of_le {n m : ℕ} (hnm : n ≤ m) (t : ℕ → ℝ) {G : (ℕ → Fin 3) → ℝ}
    (hG : ∀ z z' : ℕ → Fin 3, (∀ k < n, z k = z' k) → G z = G z') :
    ∑ b : Fin m → Fin 3, stage m (extend b) t * G (extend b) =
      ∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a) := by
  induction hnm with
  | refl => rfl
  | step h ih =>
    rw [sum_stage_succ t (fun z z' hzz => hG z z' fun k hk => hzz k (lt_of_lt_of_le hk h)), ih]

/-! ### The stage operators -/

/-- The stage-`n` average `U_n f (t) = ∑_a V_n(ext a, t) f(ext a)`, as a continuous function of
`t ∈ Q = ℕ → [0, 1]`. -/
def stageFun (n : ℕ) (f : C(ℕ → Fin 3, ℝ)) : C(ℕ → unitInterval, ℝ) where
  toFun t := ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * f (extend a)
  continuous_toFun :=
    continuous_finsetSum _ fun a _ => (continuous_stage n (extend a)).mul continuous_const

theorem stageFun_apply (n : ℕ) (f : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) :
    stageFun n f t = ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * f (extend a) :=
  rfl

theorem abs_sum_stage_mul_le (n : ℕ) (t : ℕ → ℝ) {G : (ℕ → Fin 3) → ℝ} {M : ℝ}
    (hG : ∀ a : Fin n → Fin 3, 0 < stage n (extend a) t → |G (extend a)| ≤ M) :
    |∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a)| ≤ M := by
  calc |∑ a : Fin n → Fin 3, stage n (extend a) t * G (extend a)|
      ≤ ∑ a : Fin n → Fin 3, |stage n (extend a) t * G (extend a)| := Finset.abs_sum_le_sum_abs _ _
    _ ≤ ∑ a : Fin n → Fin 3, stage n (extend a) t * M := by
        refine Finset.sum_le_sum fun a _ => ?_
        rw [abs_mul, abs_of_nonneg (stage_nonneg _ _ _)]
        rcases (stage_nonneg n (extend a) t).eq_or_lt with h0 | hpos
        · rw [← h0]; simp
        · exact mul_le_mul_of_nonneg_left (hG a hpos) (stage_nonneg _ _ _)
    _ = M := by rw [← Finset.sum_mul, sum_stage_eq_one, one_mul]

/-- The stage operator `U_n : C(W) →L C(Q)`, of norm at most `1`. -/
def stageOp (n : ℕ) : C(ℕ → Fin 3, ℝ) →L[ℝ] C(ℕ → unitInterval, ℝ) :=
  LinearMap.mkContinuous
    { toFun := stageFun n
      map_add' := fun f g => by
        ext t
        simp only [stageFun_apply, ContinuousMap.add_apply, mul_add, Finset.sum_add_distrib]
      map_smul' := fun c f => by
        ext t
        simp only [stageFun_apply, ContinuousMap.smul_apply, smul_eq_mul, RingHom.id_apply,
          Finset.mul_sum]
        refine Finset.sum_congr rfl fun a _ => by ring } 1
    (fun f => by
      rw [one_mul]
      refine (ContinuousMap.norm_le _ (norm_nonneg _)).2 fun t => ?_
      rw [Real.norm_eq_abs]
      exact abs_sum_stage_mul_le n _ (G := f) fun a _ => by
        simpa using f.norm_coe_le_norm (extend a))

theorem stageOp_apply (n : ℕ) (f : C(ℕ → Fin 3, ℝ)) (t : ℕ → unitInterval) :
    stageOp n f t = ∑ a : Fin n → Fin 3, stage n (extend a) (fun i => (t i : ℝ)) * f (extend a) :=
  rfl

theorem norm_stageOp_le (n : ℕ) : ‖stageOp n‖ ≤ 1 :=
  LinearMap.mkContinuous_norm_le _ zero_le_one _

/-! ### Uniform continuity on cylinders -/

/-- (U5.) A continuous function on `ℕ → Fin 3` varies by less than `ε` between two points agreeing
on a long enough initial segment. -/
theorem exists_forall_agree_lt (f : C(ℕ → Fin 3, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ z z' : ℕ → Fin 3, (∀ m < N, z m = z' m) → |f z - f z'| < ε := by
  have key : ∀ z : ℕ → Fin 3, ∃ n : ℕ, ∀ y ∈ PiNat.cylinder z n, |f y - f z| < ε / 2 := by
    intro z
    have hnhds : f ⁻¹' Metric.ball (f z) (ε / 2) ∈ 𝓝 z :=
      f.continuous.continuousAt (Metric.ball_mem_nhds _ (half_pos hε))
    obtain ⟨u, ⟨x, n, rfl⟩, hzu, huU⟩ :=
      (PiNat.isTopologicalBasis_cylinders (E := fun _ : ℕ => Fin 3)).mem_nhds_iff.1 hnhds
    refine ⟨n, fun y hy => ?_⟩
    have hy' : y ∈ PiNat.cylinder x n := by
      rw [PiNat.mem_cylinder_iff] at hy hzu ⊢
      exact fun i hi => (hy i hi).trans (hzu i hi)
    have := huU hy'
    simpa [Metric.mem_ball, Real.dist_eq] using this
  choose n hn using key
  obtain ⟨t, ht⟩ := CompactSpace.elim_nhds_subcover (fun z : ℕ → Fin 3 => PiNat.cylinder z (n z))
    fun z => (PiNat.isOpen_cylinder (E := fun _ : ℕ => Fin 3) z (n z)).mem_nhds
      (PiNat.self_mem_cylinder z (n z))
  refine ⟨t.sup n, fun z z' hzz' => ?_⟩
  have hz : z ∈ ⋃ x ∈ t, PiNat.cylinder x (n x) := by rw [ht]; trivial
  simp only [mem_iUnion] at hz
  obtain ⟨z₀, hz₀, hz⟩ := hz
  have hle : n z₀ ≤ t.sup n := Finset.le_sup hz₀
  have hz' : z' ∈ PiNat.cylinder z₀ (n z₀) := by
    rw [PiNat.mem_cylinder_iff] at hz ⊢
    exact fun i hi => (hzz' i (lt_of_lt_of_le hi hle)).symm.trans (hz i hi)
  have h1 := hn z₀ z hz
  have h2 := hn z₀ z' hz'
  rw [abs_lt] at h1 h2 ⊢
  constructor <;> linarith [h1.1, h1.2, h2.1, h2.2]

/-- (U6.) Uniform Cauchy estimate for the stage operators. -/
theorem exists_forall_norm_stageOp_sub_le (f : C(ℕ → Fin 3, ℝ)) {ε : ℝ} (hε : 0 < ε) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ m ≥ n, ‖stageOp m f - stageOp n f‖ ≤ ε := by
  obtain ⟨N, hN⟩ := exists_forall_agree_lt f hε
  refine ⟨N, fun n hn m hnm => ?_⟩
  refine (ContinuousMap.norm_le _ hε.le).2 fun t => ?_
  rw [Real.norm_eq_abs]
  -- the function `G` depends on the first `n` digits only
  set G : (ℕ → Fin 3) → ℝ := fun z => f (extend fun k : Fin n => z k) with hG
  have hGdep : ∀ z z' : ℕ → Fin 3, (∀ k < n, z k = z' k) → G z = G z' := fun z z' h => by
    simp only [hG]
    congr 2
    funext k
    exact h k k.isLt
  have hGext : ∀ a : Fin n → Fin 3, G (extend a) = f (extend a) := fun a => by
    simp only [hG]
    congr 2
    funext m
    rw [extend_of_lt _ m.isLt]
  have h1 : stageOp n f t = ∑ b : Fin m → Fin 3, stage m (extend b) (fun i => (t i : ℝ)) *
      G (extend b) := by
    rw [stageOp_apply, sum_stage_eq_of_le hnm _ hGdep]
    exact Finset.sum_congr rfl fun a _ => by rw [hGext]
  rw [ContinuousMap.sub_apply, stageOp_apply m f t, h1, ← Finset.sum_sub_distrib]
  have : ∀ b : Fin m → Fin 3, |f (extend b) - G (extend b)| ≤ ε := fun b => by
    refine (hN _ _ fun k hk => ?_).le
    have hkn : k < n := lt_of_lt_of_le hk hn
    rw [extend_of_lt (fun k : Fin n => extend b k) hkn]
  convert abs_sum_stage_mul_le m (fun i => (t i : ℝ)) (G := fun z => f z - G z) (M := ε)
    (fun b _ => this b) using 3
  ring

end

end Milutin

end BanachCK

end TopologyByExample
