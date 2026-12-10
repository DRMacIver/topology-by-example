/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Opit2Ch38To55
public import TopologyByExample.OpenProblems.Solutions.TbeOp4576.IntervalGroup

/-!
# A bounded topological group that is not functionally balanced (TBE-OP-4576)

Bouziad and Troallic ask (E. Pearl (ed.), *Open Problems in Topology II* (2007), Ch. 38,
Question 6, p. 364) whether every injective, respectively bounded, topological group is
functionally balanced (`FSIN`: every bounded left uniformly continuous real function is right
uniformly continuous). This file answers the bounded case in the negative.

The witness is the group `IntervalGroup` of increasing self-homeomorphisms of `[0, 1]` with the
compact-open topology, a Hausdorff topological group.

* It is bounded: given a left uniformly continuous `v` and `g`, the maps
  `k_t = (1 - t) id + t g⁻¹` join `1` to `g⁻¹`, and consecutive points `k_{j/N}⁻¹` of the chain
  from `1` to `g` differ on the left by an element within supremum distance `1 / N` of the
  identity, so `|v g| ≤ |v 1| + N`.
* It is not functionally balanced: `f g = g (1 / 2)` is bounded and right uniformly continuous,
  but not left uniformly continuous. For every neighbourhood of the identity there are `u` in it
  moving `1 / 2` to `c = 1 / 2 - η` and a piecewise linear `x` with `x c = 1 / 4` and
  `x (1 / 2) = 3 / 4`; then `x⁻¹ (x u) = u` while `f x - f (x u) = 1 / 2`.

The catalogue states functional balance with left and right exchanged (every bounded right
uniformly continuous function is left uniformly continuous); the two forms are equivalent via
inversion, which exchanges the two uniformities and preserves boundedness, and we disprove the
catalogue's form directly.

The argument was proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this
problem, and checked by the agents and by Lean. A negative answer to the bounded case is
recorded, in a preprint of Peng, Xie and Yang (arXiv:2611.01802), as due to A. Bouziad (Appl.
Gen. Topol. 20 (2019)), by a different argument (heredity of functional balance and the
Hartman–Mycielski embedding into a bounded group); Bouziad's paper was not read, and the
argument here is not his. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Function unitInterval
open TopologyByExample.OpenProblems TopologyByExample.OpenProblems.Opit2Ch38To55

namespace TopologyByExample.OpenProblems.Solutions.TbeOp4576

open IntervalGroup

/-! ### Fixed endpoints -/

/-- Every element fixes `0`. -/
@[simp]
theorem IntervalGroup.apply_zero (g : IntervalGroup) : g 0 = 0 := by
  have h := g.strictMono.monotone (unitInterval.nonneg' : (0 : I) ≤ g⁻¹ 0)
  rw [apply_inv_self] at h
  exact le_antisymm h unitInterval.nonneg'

/-- Every element fixes `1`. -/
@[simp]
theorem IntervalGroup.apply_one (g : IntervalGroup) : g 1 = 1 := by
  have h := g.strictMono.monotone (unitInterval.le_one' : g⁻¹ 1 ≤ 1)
  rw [apply_inv_self] at h
  exact le_antisymm unitInterval.le_one' h

/-! ### Boundedness -/

/-- The convex combination `(1 - t) id + t g⁻¹`, an element of `IntervalGroup`. -/
noncomputable def chain (g : IntervalGroup) (t : I) : IntervalGroup :=
  mk (fun s => ⟨(1 - t) * s + t * (g⁻¹ s : ℝ), by
      have := t.property; have := s.property; have := (g⁻¹ s).property
      simp only [mem_Icc] at *
      constructor <;> nlinarith⟩)
    ((((continuous_const.mul continuous_subtypeVal).add
      (continuous_const.mul (continuous_subtypeVal.comp (toCM g⁻¹).continuous))).subtype_mk _))
    (by
      intro a b hab
      have hg : (g⁻¹ a : ℝ) < g⁻¹ b := g⁻¹.strictMono hab
      have hab' : (a : ℝ) < b := hab
      have ht := t.property
      simp only [mem_Icc] at ht
      change (1 - (t : ℝ)) * a + t * (g⁻¹ a : ℝ) < (1 - t) * b + t * (g⁻¹ b : ℝ)
      rcases eq_or_lt_of_le ht.2 with h | h
      · rw [h]; linarith
      · nlinarith [mul_pos (sub_pos.2 h) (sub_pos.2 hab'), mul_le_mul_of_nonneg_left hg.le ht.1])
    (Subtype.ext (by simp)) (Subtype.ext (by simp))

/-- The values of `chain`. -/
@[simp]
theorem coe_chain_apply (g : IntervalGroup) (t s : I) :
    (chain g t s : ℝ) = (1 - t) * s + t * (g⁻¹ s : ℝ) := rfl

/-- The chain starts at the identity. -/
theorem chain_zero (g : IntervalGroup) : chain g 0 = 1 :=
  ext fun s => Subtype.ext (by simp)

/-- The chain ends at `g⁻¹`. -/
theorem chain_one (g : IntervalGroup) : chain g 1 = g⁻¹ :=
  ext fun s => Subtype.ext (by simp)

/-- Points of the chain at parameters `t` and `t'` differ, on the right, by an element within
supremum distance `|t - t'|` of the identity. -/
theorem dist_chain_mul_inv_le (g : IntervalGroup) (t t' : I) :
    dist (chain g t * (chain g t')⁻¹).toCM (ContinuousMap.id I) ≤ |(t : ℝ) - t'| := by
  refine dist_le_of_forall (abs_nonneg _) fun x => ?_
  obtain ⟨r, rfl⟩ : ∃ r, x = chain g t' r := ⟨_, (apply_inv_self _ x).symm⟩
  rw [mul_apply, inv_apply_self, coe_chain_apply, coe_chain_apply,
    show (1 - (t : ℝ)) * r + t * (g⁻¹ r : ℝ) - ((1 - t') * r + t' * (g⁻¹ r : ℝ)) =
      (t - t') * ((g⁻¹ r : ℝ) - r) by ring, abs_mul]
  refine mul_le_of_le_one_right (abs_nonneg _) ?_
  have := r.property; have := (g⁻¹ r).property
  simp only [mem_Icc] at *
  rw [abs_le]; constructor <;> linarith

/-- `IntervalGroup` is a bounded topological group: every left uniformly continuous real
function on it is bounded. -/
theorem isBoundedGroup : IsBoundedGroup IntervalGroup := by
  refine ⟨inferInstance, fun v hv => ?_⟩
  obtain ⟨U, hU, h1, hvU⟩ := hv 1 one_pos
  obtain ⟨δ, hδ, hball⟩ := exists_ball_subset hU h1
  obtain ⟨N, hN⟩ := exists_nat_gt (1 / δ)
  have hNpos : (0 : ℝ) < N := lt_trans (by positivity) hN
  have hNδ : 1 / (N : ℝ) < δ := by
    rw [div_lt_iff₀ hNpos]; rw [div_lt_iff₀ hδ] at hN; linarith
  refine ⟨|v 1| + N, fun g => ?_⟩
  let t : ℕ → I := fun j =>
    ⟨min (j / N) 1, le_min (by positivity) zero_le_one, min_le_right _ _⟩
  have key : ∀ j : ℕ, |v (chain g (t j))⁻¹| ≤ |v 1| + j := by
    intro j
    induction j with
    | zero =>
      have : t 0 = 0 := Subtype.ext (by simp [t])
      simp [this, chain_zero]
    | succ j ih =>
      have hstep : ((chain g (t j))⁻¹)⁻¹ * (chain g (t (j + 1)))⁻¹ ∈ U := by
        rw [inv_inv]
        refine hball _ ((dist_chain_mul_inv_le g _ _).trans_lt (lt_of_le_of_lt ?_ hNδ))
        refine (abs_min_sub_min_le_max _ _ _ _).trans ?_
        rw [sub_self, abs_zero, max_le_iff]
        refine ⟨le_of_eq ?_, by positivity⟩
        rw [abs_sub_comm, ← sub_div, abs_div, abs_of_pos hNpos]
        push_cast; congr 1; rw [abs_of_pos (by ring_nf; exact one_pos)]; ring
      have h := hvU _ _ hstep
      have h' := abs_sub_abs_le_abs_sub (v (chain g (t (j + 1)))⁻¹) (v (chain g (t j))⁻¹)
      rw [abs_sub_comm] at h
      push_cast
      linarith
  have htN : t N = 1 := Subtype.ext (by simp [t, div_self hNpos.ne'])
  simpa [htN, chain_one] using key N

/-! ### Failure of functional balance -/

/-- The midpoint `1 / 2` of the unit interval. -/
noncomputable def half : I := ⟨1 / 2, by norm_num, by norm_num⟩

/-- The real value of `half`. -/
@[simp]
theorem coe_half : (half : ℝ) = 1 / 2 := rfl

/-- A piecewise linear element close to the identity, moving `1 / 2` down by `η`. -/
noncomputable def shiftMap (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) : IntervalGroup :=
  ofReal (fun s => max ((1 - 2 * η) * s) (1 + (1 + 2 * η) * (s - 1))) (by fun_prop)
    (fun a b hab => max_lt_max (by nlinarith) (by nlinarith))
    (by simp only [mul_zero, zero_sub]; exact max_eq_left (by nlinarith))
    (by simp only [mul_one, sub_self, mul_zero, add_zero]; exact max_eq_right (by linarith))

/-- The values of `shiftMap η`. -/
theorem coe_shiftMap_apply (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) (p : I) :
    (shiftMap η hη0 hη p : ℝ) = max ((1 - 2 * η) * p) (1 + (1 + 2 * η) * (p - 1)) := rfl

/-- `shiftMap η` sends `1 / 2` to `1 / 2 - η`. -/
theorem coe_shiftMap_half (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) :
    (shiftMap η hη0 hη half : ℝ) = 1 / 2 - η := by
  rw [coe_shiftMap_apply, coe_half, show (1 - 2 * η) * (1 / 2) = 1 / 2 - η by ring,
    show 1 + (1 + 2 * η) * (1 / 2 - 1) = 1 / 2 - η by ring, max_self]

/-- `shiftMap η` is within supremum distance `η` of the identity. -/
theorem dist_shiftMap_le (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) :
    dist (shiftMap η hη0 hη).toCM (ContinuousMap.id I) ≤ η := by
  refine dist_le_of_forall hη0.le fun x => ?_
  have hx := x.property
  simp only [mem_Icc] at hx
  rw [coe_shiftMap_apply, abs_le]
  constructor
  · rcases le_total (x : ℝ) (1 / 2) with h | h
    · have := le_max_left ((1 - 2 * η) * x) (1 + (1 + 2 * η) * (x - 1)); nlinarith
    · have := le_max_right ((1 - 2 * η) * x) (1 + (1 + 2 * η) * (x - 1)); nlinarith
  · have : max ((1 - 2 * η) * x) (1 + (1 + 2 * η) * (x - 1)) ≤ x :=
      max_le (by nlinarith) (by nlinarith)
    linarith

/-- A piecewise linear element sending `1 / 2 - η` to `1 / 4` and `1 / 2` to `3 / 4`. -/
noncomputable def stretchMap (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) : IntervalGroup :=
  ofReal (fun s => min (max (s / (4 * (1 / 2 - η))) (1 / 4 + (s - (1 / 2 - η)) / (2 * η)))
      (3 / 4 + (s - 1 / 2) / 2)) (by fun_prop (disch := (rw [ne_eq]; intro h; linarith)))
    (fun a b hab => lt_min
      ((min_le_left _ _).trans_lt (max_lt_max
        (by rw [div_lt_div_iff_of_pos_right (by linarith)]; exact hab)
        (by rw [add_lt_add_iff_left, div_lt_div_iff_of_pos_right (by linarith)]; linarith)))
      ((min_le_right _ _).trans_lt (by linarith)))
    (by
      have : 1 / 4 + (0 - (1 / 2 - η)) / (2 * η) ≤ 0 := by
        rw [← le_neg_iff_add_nonpos_left, div_le_iff₀ (by positivity)]
        nlinarith
      rw [zero_div, max_eq_left this]
      exact min_eq_left (by norm_num))
    (by
      have : 1 ≤ 1 / 4 + (1 - (1 / 2 - η)) / (2 * η) := by
        rw [← sub_le_iff_le_add', le_div_iff₀ (by positivity)]
        nlinarith
      rw [min_eq_right ((show (3 : ℝ) / 4 + (1 - 1 / 2) / 2 = 1 by norm_num).le.trans
        (this.trans (le_max_right _ _)))]
      norm_num)

/-- The values of `stretchMap η`. -/
theorem coe_stretchMap_apply (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) (p : I) :
    (stretchMap η hη0 hη p : ℝ) = min (max (p / (4 * (1 / 2 - η)))
      (1 / 4 + (p - (1 / 2 - η)) / (2 * η))) (3 / 4 + (p - 1 / 2) / 2) := rfl

/-- `stretchMap η` sends `1 / 2 - η` to `1 / 4`. -/
theorem coe_stretchMap_of_eq (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) (p : I)
    (hp : (p : ℝ) = 1 / 2 - η) : (stretchMap η hη0 hη p : ℝ) = 1 / 4 := by
  have hc : 1 / 2 - η ≠ 0 := by linarith
  rw [coe_stretchMap_apply, hp,
    show (1 / 2 - η) / (4 * (1 / 2 - η)) = 1 / 4 by
      rw [div_eq_iff (mul_ne_zero four_ne_zero hc)]; ring,
    sub_self, zero_div, add_zero, max_self]
  exact min_eq_left (by linarith)

/-- `stretchMap η` sends `1 / 2` to `3 / 4`. -/
theorem coe_stretchMap_half (η : ℝ) (hη0 : 0 < η) (hη : η ≤ 1 / 8) :
    (stretchMap η hη0 hη half : ℝ) = 3 / 4 := by
  rw [coe_stretchMap_apply, coe_half,
    show 1 / 4 + (1 / 2 - (1 / 2 - η)) / (2 * η) = 3 / 4 by field_simp; ring,
    show (3 : ℝ) / 4 + (1 / 2 - 1 / 2) / 2 = 3 / 4 by norm_num]
  have hA : (1 / 2 : ℝ) / (4 * (1 / 2 - η)) ≤ 3 / 4 := by
    rw [div_le_iff₀ (by linarith)]
    nlinarith
  rw [max_eq_right hA, min_self]

/-- `IntervalGroup` is not functionally balanced: `g ↦ g (1 / 2)` is bounded and right
uniformly continuous but not left uniformly continuous. -/
theorem not_isBoundedFSINGroup : ¬ IsBoundedFSINGroup IntervalGroup := by
  rintro ⟨-, h⟩
  have key := h (fun g => (g half : ℝ))
    ⟨1, fun g => by
      have := (g half).property; simp only [mem_Icc] at this; rw [abs_le]; constructor <;> linarith⟩
    (fun ε hε => ⟨_, isOpen_ball ε, one_mem_ball hε, fun x y hxy => by
      have hx : x half = (x * y⁻¹) (y half) := by simp
      rw [hx]
      exact (abs_sub_le_dist _ _).trans_lt hxy⟩)
  obtain ⟨V, hV, h1, hVf⟩ := key (1 / 2) (by norm_num)
  obtain ⟨δ, hδ, hball⟩ := exists_ball_subset hV h1
  set η := min (δ / 2) (1 / 8) with hηdef
  have hη0 : 0 < η := lt_min (by positivity) (by norm_num)
  have hη : η ≤ 1 / 8 := min_le_right _ _
  set u := shiftMap η hη0 hη
  set x := stretchMap η hη0 hη
  have hu : u ∈ V := hball u ((dist_shiftMap_le η hη0 hη).trans_lt
    ((min_le_left _ _).trans_lt (by linarith)))
  have := hVf x (x * u) (by rwa [inv_mul_cancel_left])
  rw [mul_apply, coe_stretchMap_half,
    coe_stretchMap_of_eq η hη0 hη _ (coe_shiftMap_half η hη0 hη)] at this
  norm_num at this

/-- The bounded case of Bouziad–Troallic Question 6 has a negative answer: the group of
increasing self-homeomorphisms of `[0, 1]` is a bounded Hausdorff topological group that is not
functionally balanced. -/
theorem disproved : ¬ BouziadTroallicBoundedGroupIsFsin := fun h =>
  not_isBoundedFSINGroup (h IntervalGroup inferInstance isBoundedGroup)

end TopologyByExample.OpenProblems.Solutions.TbeOp4576
