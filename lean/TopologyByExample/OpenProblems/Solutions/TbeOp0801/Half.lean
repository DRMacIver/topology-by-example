/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import Mathlib.Analysis.Convex.Combination
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Topology.MetricSpace.Polish
public import Mathlib.Topology.Algebra.Module.Basic
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Positivity

/-!
# The complete metrizable vector space of half-summable real sequences

Use bounded partial sums to match the formulation of the absolute selector questions.
The compatible metric is the supremum of the partial sums for the difference.
No local convexity or normed space structure is used.

This file was written by Codex (OpenAI's AI model) working under the direction of Deklan Webster.
-/

@[expose] public section

open Set Filter Topology TopologicalSpace
noncomputable section
namespace TopologyByExample.OpenProblems.Solutions.SelectionObstruction.Half

/-- Partial sums of the square roots of the absolute coordinates. -/
def mass (x : ℕ → ℝ) (m : ℕ) := ∑ i ∈ Finset.range m, Real.sqrt |x i|

theorem mass_add (x y : ℕ → ℝ) (m : ℕ) : mass (x + y) m ≤ mass x m + mass y m := by
  unfold mass
  rw [← Finset.sum_add_distrib]
  apply Finset.sum_le_sum
  intro i _
  rw [Pi.add_apply, Real.sqrt_le_left (by positivity)]
  have h := abs_add_le (x i) (y i)
  nlinarith [Real.sq_sqrt (abs_nonneg (x i)), Real.sq_sqrt (abs_nonneg (y i)),
    mul_nonneg (Real.sqrt_nonneg |x i|) (Real.sqrt_nonneg |y i|)]

theorem mass_smul (r : ℝ) (x : ℕ → ℝ) (m : ℕ) :
    mass (r • x) m = Real.sqrt |r| * mass x m := by
  simp only [mass, Pi.smul_apply, smul_eq_mul, abs_mul, Real.sqrt_mul (abs_nonneg r),
    Finset.mul_sum]

theorem mass_neg (x : ℕ → ℝ) (m : ℕ) : mass (-x) m = mass x m := by
  simp [mass]

/-- The underlying algebraic submodule of real sequences. -/
def sequences : Submodule ℝ (ℕ → ℝ) where
  carrier := {x | ∃ M, ∀ m, mass x m ≤ M}
  zero_mem' := ⟨0, by simp [mass]⟩
  add_mem' := by
    rintro x y ⟨M, hx⟩ ⟨N, hy⟩
    exact ⟨M + N, fun m => (mass_add x y m).trans (add_le_add (hx m) (hy m))⟩
  smul_mem' := by
    rintro r x ⟨M, hx⟩
    exact ⟨Real.sqrt |r| * M, fun m => by
      rw [mass_smul]
      exact mul_le_mul_of_nonneg_left (hx m) (Real.sqrt_nonneg _)⟩

/-- Half-summable sequences with their own metric topology. -/
def Space := ↥sequences

instance : AddCommGroup Space := inferInstanceAs (AddCommGroup ↥sequences)
instance : Module ℝ Space := inferInstanceAs (Module ℝ ↥sequences)

/-- The sequence underlying a vector. -/
def coord (x : Space) : ℕ → ℝ := (x : ↥sequences).val

theorem coord_sub (x y : Space) : coord (x - y) = coord x - coord y := rfl

theorem coord_smul (r : ℝ) (x : Space) : coord (r • x) = r • coord x := rfl

/-- Supremum of the increasing partial sums. -/
def size (x : Space) := ⨆ m, mass (coord x) m

theorem mass_le_size (x : Space) (m : ℕ) : mass (coord x) m ≤ size x := by
  obtain ⟨M, hM⟩ := (x : ↥sequences).property
  apply le_ciSup _ m
  exact ⟨M, by rintro _ ⟨k, rfl⟩; exact hM k⟩

theorem sqrt_le_size (x : Space) (i : ℕ) : Real.sqrt |coord x i| ≤ size x :=
  (Finset.single_le_sum (f := fun j => Real.sqrt |coord x j|) (fun _ _ => Real.sqrt_nonneg _)
    (Finset.mem_range.mpr (Nat.lt_succ_self i))).trans (mass_le_size x (i + 1))

theorem size_add (x y : Space) : size (x + y) ≤ size x + size y :=
  ciSup_le fun m => (mass_add (coord x) (coord y) m).trans
    (add_le_add (mass_le_size x m) (mass_le_size y m))

theorem size_neg (x : Space) : size (-x) = size x := by
  exact congrArg iSup (funext (mass_neg (coord x)))

theorem size_smul (r : ℝ) (x : Space) : size (r • x) ≤ Real.sqrt |r| * size x := by
  apply ciSup_le
  intro m
  rw [coord_smul, mass_smul]
  exact mul_le_mul_of_nonneg_left (mass_le_size _ _) (Real.sqrt_nonneg _)

theorem size_zero : size 0 = 0 := by
  have hc : coord 0 = 0 := rfl
  simp [size, hc, mass]

instance : MetricSpace Space where
  dist x y := size (x - y)
  dist_self x := by rw [sub_self, size_zero]
  dist_comm x y := by rw [← size_neg, neg_sub]
  dist_triangle x y z := by
    simpa only [sub_add_sub_cancel] using size_add (x - y) (y - z)
  eq_of_dist_eq_zero := by
    intro x y h
    apply sub_eq_zero.mp
    apply Subtype.ext
    funext i
    have h' := sqrt_le_size (x - y) i
    rw [h, Real.sqrt_le_left le_rfl, zero_pow (by decide : 2 ≠ 0)] at h'
    exact abs_nonpos_iff.mp h'

theorem dist_def (x y : Space) : dist x y = size (x - y) := rfl

private theorem plus_bound (p q : Space × Space) :
    dist (p.1 + p.2) (q.1 + q.2) ≤ dist p.1 q.1 + dist p.2 q.2 := by
  rw [dist_def, add_sub_add_comm]
  exact size_add _ _

instance : IsTopologicalAddGroup Space where
  continuous_add := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero (fun _ => dist_nonneg) (fun q => plus_bound q p)
    have hfst := tendsto_iff_dist_tendsto_zero.mp (continuous_fst.tendsto p)
    have hsnd := tendsto_iff_dist_tendsto_zero.mp (continuous_snd.tendsto p)
    simpa only [add_zero] using hfst.add hsnd
  continuous_neg := by
    apply continuous_iff_continuousAt.mpr
    intro x
    apply tendsto_iff_dist_tendsto_zero.mpr
    simpa only [id_eq, dist_def, neg_sub_neg, ← neg_sub _ x, size_neg] using
      (tendsto_iff_dist_tendsto_zero.mp (continuous_id.tendsto x))

private theorem scale_bound (p q : ℝ × Space) :
    dist (p.1 • p.2) (q.1 • q.2) ≤
      Real.sqrt |p.1| * dist p.2 q.2 + Real.sqrt |p.1 - q.1| * size q.2 := by
  apply (dist_triangle _ (p.1 • q.2) _).trans
  rw [dist_def, ← smul_sub, dist_def (p.1 • q.2), ← sub_smul]
  exact add_le_add (size_smul _ _) (size_smul _ _)

instance : ContinuousSMul ℝ Space where
  continuous_smul := by
    apply continuous_iff_continuousAt.mpr
    intro p
    apply tendsto_iff_dist_tendsto_zero.mpr
    apply squeeze_zero (fun _ => dist_nonneg) (fun q => scale_bound q p)
    have hfst := continuous_fst.tendsto p
    have hsnd := tendsto_iff_dist_tendsto_zero.mp (continuous_snd.tendsto p)
    simpa only [sub_self, abs_zero, Real.sqrt_zero, zero_mul, mul_zero, add_zero] using
      (hfst.abs.sqrt.mul hsnd).add
        ((hfst.sub (tendsto_const_nhds (x := p.1))).abs.sqrt.mul
          (tendsto_const_nhds (x := size p.2)))

private theorem coord_cauchy {u : ℕ → Space} (hu : CauchySeq u) (i : ℕ) :
    CauchySeq fun n => coord (u n) i := by
  apply Metric.cauchySeq_iff.mpr
  intro ε hε
  obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu (Real.sqrt ε) (Real.sqrt_pos.2 hε)
  refine ⟨N, fun j hj k hk => ?_⟩
  rw [Real.dist_eq, ← Real.sqrt_lt_sqrt_iff (abs_nonneg _)]
  exact (sqrt_le_size (u j - u k) i).trans_lt (hN j hj k hk)

instance : CompleteSpace Space := by
  apply Metric.complete_of_cauchySeq_tendsto
  intro u hu
  choose v hv using fun i => cauchySeq_tendsto_of_complete (coord_cauchy hu i)
  have h (ε : ℝ) (hε : 0 < ε) :
      ∃ N, ∀ j ≥ N, ∀ m, mass (coord (u j) - v) m ≤ ε := by
    obtain ⟨N, hN⟩ := Metric.cauchySeq_iff.mp hu ε hε
    refine ⟨N, fun j hj m => ?_⟩
    have ht : Tendsto (fun k => mass (coord (u j) - coord (u k)) m)
        atTop (𝓝 (mass (coord (u j) - v) m)) := by
      unfold mass
      exact tendsto_finsetSum _ fun i _ =>
        ((tendsto_const_nhds (x := coord (u j) i)).sub (hv i)).abs.sqrt
    apply le_of_tendsto ht
    filter_upwards [eventually_ge_atTop N] with k hk
    exact (mass_le_size (u j - u k) m).trans (hN j hj k hk).le
  obtain ⟨N, hN⟩ := h 1 one_pos
  have hdiff : coord (u N) - v ∈ sequences := ⟨1, hN N le_rfl⟩
  have huN : coord (u N) ∈ sequences := (u N : ↥sequences).property
  have hv' : v ∈ sequences := by
    simpa only [sub_sub_cancel] using sequences.sub_mem huN hdiff
  let x : Space := (⟨v, hv'⟩ : ↥sequences)
  refine ⟨x, Metric.tendsto_nhds.mpr fun ε hε => ?_⟩
  obtain ⟨K, hK⟩ := h (ε / 2) (half_pos hε)
  filter_upwards [eventually_ge_atTop K] with j hj
  exact lt_of_le_of_lt (ciSup_le (hK j hj)) (half_lt_self hε)

/-- The topology used in the two questions about this sequence space. -/
abbrev statedTopology : TopologicalSpace Space := generateFrom
  {U : Set Space | ∃ x : Space, ∃ ε : ℝ, 0 < ε ∧
    U = {y : Space | ∃ r < ε, ∀ m, mass (coord x - coord y) m ≤ r}}

private theorem ball_eq (x : Space) (ε : ℝ) : Metric.ball x ε =
    {y : Space | ∃ r < ε, ∀ m, mass (coord x - coord y) m ≤ r} := by
  ext y
  rw [Metric.mem_ball, dist_comm]
  exact ⟨fun h => ⟨_, h, mass_le_size (x - y)⟩, fun ⟨_, hr, hm⟩ => (ciSup_le hm).trans_lt hr⟩

theorem statedTopology_eq : statedTopology = (inferInstance : TopologicalSpace Space) := by
  apply le_antisymm
  · intro V hV
    apply (@isOpen_iff_forall_mem_open Space statedTopology V).mpr
    intro x hx
    obtain ⟨ε, hε, h⟩ := Metric.isOpen_iff.mp hV x hx
    exact ⟨_, h, isOpen_generateFrom_of_mem ⟨x, ε, hε, ball_eq x ε⟩, Metric.mem_ball_self hε⟩
  · apply le_generateFrom
    rintro _ ⟨x, ε, _, rfl⟩
    rw [← ball_eq]
    exact Metric.isOpen_ball

theorem mass_atom (t : ℝ) (i m : ℕ) :
    mass (Pi.single i t) m ≤ Real.sqrt |t| := by
  simp only [mass, Pi.single_apply, apply_ite abs, abs_zero, apply_ite Real.sqrt, Real.sqrt_zero,
    Finset.sum_ite_eq', Finset.mem_range]
  split_ifs <;> first | exact le_rfl | exact Real.sqrt_nonneg _

/-- The sequence supported at one index. -/
def atom (t : ℝ) (i : ℕ) : Space :=
  (⟨Pi.single i t, Real.sqrt |t|, mass_atom t i⟩ : ↥sequences)

theorem atom_le (t : ℝ) (i : ℕ) : dist (atom t i) 0 ≤ Real.sqrt |t| := by
  rw [dist_def, sub_zero]
  exact ciSup_le (mass_atom t i)

private theorem coord_sum (f : ℕ → Space) (n : ℕ) :
    coord (∑ i ∈ Finset.range n, f i) = ∑ i ∈ Finset.range n, coord (f i) := by
  let h : Space →+ (ℕ → ℝ) := {
    toFun := coord
    map_zero' := rfl
    map_add' := fun _ _ => rfl }
  exact map_sum h f _

private theorem avg_far {n : ℕ} {c : ℝ} (hc : 0 ≤ c) (hs : (n : ℝ) * c = 1) :
    1 ≤ dist (∑ i ∈ Finset.range n, c • atom c i) 0 := by
  rw [dist_def, sub_zero]
  apply le_trans _ (mass_le_size _ n)
  rw [coord_sum]
  have h (j : ℕ) (hj : j ∈ Finset.range n) :
      Real.sqrt |(∑ i ∈ Finset.range n, coord (c • atom c i)) j| = c := by
    have hval : (∑ i ∈ Finset.range n, coord (c • atom c i)) j = c * c := by
      rw [Finset.sum_apply, Finset.sum_eq_single_of_mem j hj]
      · change c * (Pi.single j c : ℕ → ℝ) j = c * c
        rw [Pi.single_eq_same]
      · intro i _ hij
        change c * (Pi.single i c : ℕ → ℝ) j = 0
        rw [Pi.single_eq_of_ne hij.symm, mul_zero]
    rw [hval, abs_of_nonneg (mul_nonneg hc hc), Real.sqrt_mul_self hc]
  rw [mass, Finset.sum_congr rfl h, Finset.sum_const, Finset.card_range, nsmul_eq_mul, hs]

/-- No open convex zero neighborhood fits in the open unit ball. -/
theorem no_convex_nhds (V : Set Space) (hV : IsOpen V) (h0 : 0 ∈ V) (hc : Convex ℝ V) :
    ¬ V ⊆ Metric.ball 0 1 := by
  obtain ⟨ε, hε, hsub⟩ := Metric.isOpen_iff.mp hV _ h0
  obtain ⟨n, hn⟩ := (tendsto_one_div_add_atTop_nhds_zero_nat.eventually
    (gt_mem_nhds (show 0 < ε ^ 2 by positivity))).exists
  let c := 1 / ((n : ℝ) + 1)
  have hp : 0 ≤ c := by unfold c; positivity
  have hs : ((n + 1 : ℕ) : ℝ) * c = 1 := by
    unfold c
    rw [Nat.cast_add, Nat.cast_one, mul_one_div_cancel (by positivity)]
  have ha (i : ℕ) : atom c i ∈ V := by
    apply hsub
    apply (atom_le c i).trans_lt
    rw [abs_of_nonneg hp, Real.sqrt_lt' hε]
    exact hn
  have hsum : ∑ _ ∈ Finset.range (n + 1), c = 1 := by
    rw [Finset.sum_const, Finset.card_range, nsmul_eq_mul, hs]
  intro hv
  have h := hv (hc.sum_mem (fun _ _ => hp) hsum (fun i _ => ha i))
  exact (avg_far hp hs).not_gt (Metric.mem_ball.mp h)

end TopologyByExample.OpenProblems.Solutions.SelectionObstruction.Half
