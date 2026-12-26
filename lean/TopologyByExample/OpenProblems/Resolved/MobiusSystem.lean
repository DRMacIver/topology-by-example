/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.MobiusTile
public import Mathlib.Topology.ContinuousMap.Compact
public import Mathlib.Topology.MetricSpace.Contracting
public import Mathlib.Topology.UniformSpace.Pi
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# An iterated function system on a product of a square and a sequence space

The charts `Φ a` of the square are contractions. So every sequence of indices of charts defines a
point `L k` of the square. With a sequence of signs we obtain a point `pt k` of the product `Z` of
the square and a space of sequences. The maps `op x` of `Z` are continuous and injective, and
`pt k` is the image of the point of the shifted sequence under `op (k 0)`.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

@[expose] public section

open Set Function Filter Topology Uniformity

namespace TopologyByExample.OpenProblems.Resolved.Mobius

/-- The letters: the index of a rectangle and a sign. -/
abbrev Letter : Type := Fin 16 × Bool

/-- The space for the values that determine the double covers. -/
abbrev V : Type := ℝ × (ℝ × ℝ)

/-- The product of the square and the space of sequences. -/
abbrev Z : Type := Q × (ℕ → V)

/-- The tail of a sequence. -/
def tl {α : Type} (n : ℕ) (k : ℕ → α) : ℕ → α := fun i ↦ k (i + n)

theorem tl_tl {α : Type} (m n : ℕ) (k : ℕ → α) : tl m (tl n k) = tl (m + n) k :=
  funext fun i ↦ congrArg k (add_assoc i m n)

theorem continuous_tl {α : Type} [TopologicalSpace α] (n : ℕ) :
    Continuous (tl n : (ℕ → α) → ℕ → α) := continuous_pi fun i ↦ continuous_apply (i + n)

theorem continuous_Φ : Continuous fun p : Fin 16 × Q ↦ Φ p.1 p.2 := by
  refine continuous_prod_of_discrete_left.2 fun a ↦ ?_
  exact (LipschitzWith.of_dist_le_mul (K := 3 / 4) fun q q' ↦
    by simpa using dist_Φ a q q').continuous

theorem continuous_U : Continuous fun p : Fin 16 × Q ↦ U p.1 p.2 := by
  refine continuous_prod_of_discrete_left.2 fun a ↦ ?_
  exact (LipschitzWith.of_dist_le_mul (K := 3 / 4) fun q q' ↦
    by simpa using dist_U a q q').continuous

instance : CompleteSpace Q := Metric.isClosed_closedBall.completeSpace_coe

instance : Nonempty Q := ⟨⟨0, by simp⟩⟩

instance : Nonempty C(ℕ → Fin 16, Q) := ⟨ContinuousMap.const _ (Classical.arbitrary Q)⟩

instance : CompactSpace Q := isCompact_iff_compactSpace.1 (isCompact_closedBall _ _)

/-- The operator whose fixed point is the point defined by a sequence of charts. -/
noncomputable def T (F : C(ℕ → Fin 16, Q)) : C(ℕ → Fin 16, Q) where
  toFun k := Φ (k 0) (F (tl 1 k))
  continuous_toFun :=
    continuous_Φ.comp ((continuous_apply 0).prodMk (F.continuous.comp (continuous_tl 1)))

theorem contracting_T : ContractingWith (3 / 4) T := by
  refine ⟨by
    rw [← NNReal.coe_lt_coe]
    norm_num, LipschitzWith.of_dist_le_mul fun F G ↦ ?_⟩
  refine (ContinuousMap.dist_le (by positivity)).2 fun k ↦ ?_
  refine (dist_Φ _ _ _).trans ?_
  have h := ContinuousMap.dist_apply_le_dist (f := F) (g := G) (tl 1 k)
  have h1 : ((3 / 4 : NNReal) : ℝ) = 3 / 4 := by norm_num
  rw [h1]
  linarith

/-- The point of the square defined by a sequence of charts. -/
noncomputable def L : C(ℕ → Fin 16, Q) := contracting_T.fixedPoint

theorem L_eq (k : ℕ → Fin 16) : L k = Φ (k 0) (L (tl 1 k)) :=
  (DFunLike.congr_fun contracting_T.fixedPoint_isFixedPt k).symm

theorem dist_Q (q q' : Q) : dist q q' ≤ 2 := by
  have h := norm_sub_le q.val q'.val
  have h1 : dist q q' = ‖q.val - q'.val‖ := dist_eq_norm q.val q'.val
  linarith [norm_le q, norm_le q']

/-- The point is the only one with the given sequence of charts. -/
theorem L_unique {k : ℕ → Fin 16} {q : ℕ → Q} (h : ∀ n, q n = Φ (k n) (q (n + 1))) : L k = q 0 := by
  have h1 (m : ℕ) : ∀ (k : ℕ → Fin 16) (q : ℕ → Q), (∀ n, q n = Φ (k n) (q (n + 1))) →
      dist (L k) (q 0) ≤ (3 / 4) ^ m * 2 := by
    induction m with
    | zero => exact fun k q _ ↦ by simpa using dist_Q _ _
    | succ m ih =>
      intro k q h
      rw [L_eq, h 0]
      refine (dist_Φ _ _ _).trans ?_
      have h2 := ih (tl 1 k) (tl 1 q) fun n ↦ h (n + 1)
      change dist (L (tl 1 k)) (q (0 + 1)) ≤ _ at h2
      rw [pow_succ]
      linarith
  have h2 : Tendsto (fun m : ℕ ↦ (3 / 4 : ℝ) ^ m * 2) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (3 / 4 : ℝ)) (by norm_num)
      (by norm_num)).mul_const 2
  exact dist_le_zero.1 (ge_of_tendsto' h2 fun m ↦ h1 m k q h)

/-- Adding a first term to a sequence. -/
def cons {α : Type} (v : α) (w : ℕ → α) : ℕ → α := fun n ↦ Nat.casesOn n v w

theorem cons_zero {α : Type} (v : α) (w : ℕ → α) : cons v w 0 = v := rfl

theorem cons_succ {α : Type} (v : α) (w : ℕ → α) (n : ℕ) : cons v w (n + 1) = w n := rfl

/-- The maps of the system. -/
noncomputable def op (x : Letter) (z : Z) : Z := (Φ x.1 z.1, cons (sg x.2 • U x.1 z.1) z.2)

theorem continuous_op : Continuous fun p : Letter × Z ↦ op p.1 p.2 := by
  have h1 : Continuous fun p : Letter × Z ↦ (p.1.1, p.2.1) := by fun_prop
  refine (continuous_Φ.comp h1).prodMk (continuous_pi fun n ↦ ?_)
  cases n with
  | zero =>
    have h2 : Continuous fun p : Letter × Z ↦ sg p.1.2 :=
      (continuous_of_discreteTopology (f := sg)).comp (continuous_snd.comp continuous_fst)
    exact h2.smul (continuous_U.comp h1)
  | succ n => exact (continuous_apply n).comp (continuous_snd.comp continuous_snd)

theorem op_injective (x : Letter) : Injective (op x) := by
  intro z z' h
  have h1 : Φ x.1 z.1 = Φ x.1 z'.1 := congrArg Prod.fst h
  have h2 : sg x.2 • U x.1 z.1 = sg x.2 • U x.1 z'.1 := congrFun (congrArg Prod.snd h) 0
  have h3 : sg x.2 ≠ 0 := fun h ↦ by
    have := abs_sg x.2
    rw [h, abs_zero] at this
    exact zero_ne_one this
  refine Prod.ext (chart_injective (smul_right_injective _ h3 h2) h1) (funext fun n ↦ ?_)
  exact congrFun (congrArg Prod.snd h) (n + 1)

/-- The point defined by a sequence of letters. -/
noncomputable def pt (k : ℕ → Letter) : Z :=
  (L fun i ↦ (k i).1, fun n ↦ sg (k n).2 • U (k n).1 (L fun i ↦ (tl (n + 1) k i).1))

theorem pt_eq (k : ℕ → Letter) : pt k = op (k 0) (pt (tl 1 k)) := by
  refine Prod.ext (L_eq _) (funext fun n ↦ ?_)
  cases n with
  | zero => rfl
  | succ n =>
    change _ = sg (tl 1 k n).2 • U (tl 1 k n).1 (L fun i ↦ (tl (n + 1) (tl 1 k) i).1)
    rw [tl_tl]
    rfl

theorem continuous_L {Y : Type} [TopologicalSpace Y] {f : Y → ℕ → Letter} (hf : Continuous f) :
    Continuous fun y ↦ L fun i ↦ (f y i).1 :=
  L.continuous.comp (continuous_pi fun i ↦ continuous_fst.comp ((continuous_apply i).comp hf))

theorem continuous_pt : Continuous pt := by
  refine (continuous_L continuous_id).prodMk (continuous_pi fun n ↦ ?_)
  have h1 : Continuous fun k : ℕ → Letter ↦ sg (k n).2 :=
    (continuous_of_discreteTopology (f := sg)).comp (continuous_snd.comp (continuous_apply n))
  exact h1.smul (continuous_U.comp ((continuous_fst.comp (continuous_apply n)).prodMk
    (continuous_L (continuous_tl (n + 1)))))

/-- The maps of finite sequences of letters. -/
noncomputable def opl (σ : List Letter) (z : Z) : Z := σ.foldr op z

theorem continuous_opl (σ : List Letter) : Continuous (opl σ) := by
  induction σ with
  | nil => exact continuous_id
  | cons x σ ih => exact continuous_op.comp (continuous_const.prodMk ih)

theorem opl_injective (σ : List Letter) : Injective (opl σ) := by
  induction σ with
  | nil => exact injective_id
  | cons x σ ih => exact (op_injective x).comp ih

/-- The action of a sequence of signs. -/
noncomputable def act (h : ℕ → Bool) (z : Z) : Z := (z.1, fun n ↦ sg (h n) • z.2 n)

theorem dist_sg_smul (e : Bool) (v w : V) : dist (sg e • v) (sg e • w) = dist v w := by
  rw [dist_eq_norm, dist_eq_norm, ← smul_sub, norm_smul, Real.norm_eq_abs, abs_sg, one_mul]

theorem dist_opl_fst (σ : List Letter) (z z' : Z) :
    dist (opl σ z).1 (opl σ z').1 ≤ (3 / 4) ^ σ.length * 2 := by
  induction σ with
  | nil => simpa using dist_Q _ _
  | cons x σ ih =>
    refine (dist_Φ _ _ _).trans ?_
    change 3 / 4 * dist (opl σ z).1 (opl σ z').1 ≤ _
    rw [List.length_cons, pow_succ]
    linarith

theorem dist_opl_snd (n : ℕ) : ∀ (σ : List Letter) (z z' : Z), n < σ.length →
    dist ((opl σ z).2 n) ((opl σ z').2 n) ≤ (3 / 4) ^ (σ.length - n) * 2 := by
  induction n with
  | zero =>
    intro σ z z' h
    cases σ with
    | nil => simp at h
    | cons x σ =>
      change dist (sg x.2 • U x.1 (opl σ z).1) (sg x.2 • U x.1 (opl σ z').1) ≤ _
      rw [dist_sg_smul]
      refine (dist_U _ _ _).trans ?_
      have h1 := dist_opl_fst σ z z'
      rw [List.length_cons, Nat.sub_zero, pow_succ]
      linarith
  | succ n ih =>
    intro σ z z' h
    cases σ with
    | nil => simp at h
    | cons x σ =>
      rw [List.length_cons, Nat.add_sub_add_right]
      exact ih σ z z' (by simpa using h)

/-- The images of long sequences are small. -/
theorem exists_small {E : Set (Z × Z)} (hE : E ∈ 𝓤 Z) : ∃ J, ∀ σ : List Letter, J ≤ σ.length →
    ∀ h z z', (act h (opl σ z), act h (opl σ z')) ∈ E := by
  let ℱ : Filter (List Letter × (ℕ → Bool) × Z × Z) := comap (fun p ↦ p.1.length) atTop
  have hl : Tendsto (fun p : List Letter × (ℕ → Bool) × Z × Z ↦ p.1.length) ℱ atTop := tendsto_comap
  have hp : Tendsto (fun m : ℕ ↦ (3 / 4 : ℝ) ^ m * 2) atTop (𝓝 0) := by
    simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (3 / 4 : ℝ)) (by norm_num)
      (by norm_num)).mul_const 2
  have key : Tendsto (fun p : List Letter × (ℕ → Bool) × Z × Z ↦
      (act p.2.1 (opl p.1 p.2.2.1), act p.2.1 (opl p.1 p.2.2.2))) ℱ (𝓤 Z) := by
    rw [uniformity_prod, tendsto_inf]
    refine ⟨tendsto_comap_iff.2 (tendsto_uniformity_iff_dist_tendsto_zero.2 ?_),
      tendsto_comap_iff.2 ?_⟩
    · exact squeeze_zero (fun _ ↦ dist_nonneg) (fun p ↦ dist_opl_fst p.1 _ _) (hp.comp hl)
    · rw [Pi.uniformity, tendsto_iInf]
      refine fun n ↦ tendsto_comap_iff.2 (tendsto_uniformity_iff_dist_tendsto_zero.2 ?_)
      refine squeeze_zero' (Eventually.of_forall fun _ ↦ dist_nonneg) ?_
        (hp.comp ((tendsto_sub_atTop_nat n).comp hl))
      filter_upwards [hl.eventually (eventually_gt_atTop n)] with p hp
      change dist (sg (p.2.1 n) • (opl p.1 p.2.2.1).2 n) (sg (p.2.1 n) • (opl p.1 p.2.2.2).2 n) ≤ _
      rw [dist_sg_smul]
      exact dist_opl_snd n p.1 _ _ hp
  obtain ⟨s, hs, hsE⟩ := mem_comap.1 (key hE)
  obtain ⟨J, hJ⟩ := mem_atTop_sets.1 hs
  exact ⟨J, fun σ hσ h z z' ↦ @hsE (σ, h, z, z') (hJ _ hσ)⟩

end TopologyByExample.OpenProblems.Resolved.Mobius
