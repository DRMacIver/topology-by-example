/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/

module

public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Model
public import TopologyByExample.OpenProblems.Solutions.TbeOp2900.Coefficients
import Mathlib.Tactic

/-!
# Moving active pairs at distinct heights

A finite family of signed coordinates supplies bounded vertical speeds which at least double
between the higher and lower ends of every active pair. This drop absorbs small horizontal
displacements. Pairs strictly below the diameter threshold stay below it for small times.

The proof was written by an AI model (OpenAI's Codex, GPT-6.2 Astra) and checked by Claude
agents and by Lean.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

open Set Filter Topology
open scoped unitInterval

namespace TopologyByExample.OpenProblems.Solutions.TbeOp2900

/-- Bound on the speed of a point in the double cone. -/
def motionBound (J : Type) [Fintype J] (B : ℝ) := 5 * (B * 2 ^ (2 * Fintype.card (Bool × J)))

/-- Move upward at four times the prescribed speed, clipping to the interval. -/
noncomputable def advance (t : I) (v h : ℝ) : I :=
  projIcc 0 1 zero_le_one ((t : ℝ) + 4 * v * h)

/-- For a nonnegative speed vanishing at the top, no clipping occurs for small positive times. -/
theorem advance_eq (t : I) {v : ℝ} (hv : 0 ≤ v) (ht : t = 1 → v = 0) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), (advance t v h : ℝ) = (t : ℝ) + 4 * v * h := by
  by_cases he : t = 1
  · simp [advance, ht he, projIcc_val]
  have ht' : (t : ℝ) < 1 := lt_of_le_of_ne t.property.2 (fun h ↦ he (Subtype.ext h))
  have hb : ∀ᶠ h in 𝓝 (0 : ℝ), (t : ℝ) + 4 * v * h < 1 := by
    apply IsOpen.mem_nhds (isOpen_lt (by fun_prop) continuous_const)
    simpa using ht'
  filter_upwards [mem_nhdsWithin_of_mem_nhds hb, self_mem_nhdsWithin] with h h1 hh
  have h0 : 0 < h := hh
  exact congrArg Subtype.val (projIcc_of_mem zero_le_one
    (show (t : ℝ) + 4 * v * h ∈ I from ⟨by nlinarith [t.property.1, mul_nonneg hv h0.le], h1.le⟩))

variable {J : Type} [Fintype J] [Nonempty J] {S : Set (J → ℝ)}

omit [Nonempty J] in
/-- For fixed angular coordinate the horizontal vector varies at speed at most the weight. -/
theorem horizontal_height {l : ℝ} (hl : 0 ≤ l) (hS : BoundedCoords S) (s t : I) (x : S) :
    dist (horizontal l s x.val) (horizontal l t x.val) ≤ l * |(s : ℝ) - t| := by
  apply (dist_pi_le_iff (mul_nonneg hl (abs_nonneg _))).2
  intro j
  rw [Real.dist_eq]
  change |l * radius s * x.val j - l * radius t * x.val j| ≤ _
  rw [show l * radius s * x.val j - l * radius t * x.val j =
    l * (radius s - radius t) * x.val j by ring, abs_mul, abs_mul, abs_of_nonneg hl]
  exact (mul_le_of_le_one_right (mul_nonneg hl (abs_nonneg _)) (hS _ x.property _)).trans
    (mul_le_mul_of_nonneg_left (radius_lipschitz s t) hl)

/-- Any coordinate witnessing the full diameter with increasing height takes its larger value
at the higher end. -/
theorem lift_orientation (l : ℝ) (s t : I) (x y : J → ℝ) (hs : s < t) (j : Bool × J) :
    liftPoint l s x j - liftPoint l t y j < dist (liftPoint l s x) (liftPoint l t y) := by
  rw [dist_lift, abs_of_neg (sub_neg.mpr (show (s : ℝ) < t from hs))]
  have h := dist_le_pi_dist (horizontal l s x) (horizontal l t y) j.2
  rw [Real.dist_eq, abs_le] at h
  rcases j with ⟨b, j⟩
  cases b <;> simp [liftPoint, horizontal] at * <;> linarith [show (s : ℝ) < t from hs]

variable {a : Type} [Finite a] [Nonempty a]

/-- A change of angular coordinates with suitably small horizontal motion and strict decrease
on the active pairs in each latitude suffices to shrink the entire configuration. -/
theorem shrink_by_motion {l B : ℝ} (hB : 1 ≤ B) (t : a → I) (x : a → S) (D : ℝ)
    (hd : ∀ i j, dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) ≤ D)
    (localStep : ∀ v : I → ℝ, v 1 = 0 → (∀ s, 0 ≤ v s) → (∀ s, s ≠ 1 → B ≤ v s) →
      ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ y : a → S,
        (∀ i, dist (horizontal l (advance (t i) (v (t i)) h) (y i).val)
          (horizontal l (t i) (x i).val) ≤ v (t i) * h / 2) ∧
        ∀ i j, t i = t j →
          dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) = D →
          dist (liftPoint l (advance (t i) (v (t i)) h) (y i).val)
            (liftPoint l (advance (t j) (v (t j)) h) (y j).val) ≤ D - h) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → susp l S,
      (∀ i, dist (q i).val (liftPoint l (t i) (x i).val) ≤ motionBound J B * h) ∧
        ∀ i j, dist (q i) (q j) ≤ D - h := by
  let p (i : a) := liftPoint l (t i) (x i).val
  obtain ⟨w, hw1, hw, hpos, hw2⟩ := exists_velocity (fun i ↦ (t i : ℝ))
    (fun k i ↦ p i k) (fun i j ↦ dist (p i) (p j)) D (fun i ↦ (t i).property.2)
    (fun k i j ↦ (le_abs_self _).trans <| (dist_le_pi_dist (p j) (p i) k).trans (hd j i))
    (fun i j h ↦ h ▸ dist_attained (p i) (p j))
    (fun k i j h ↦ (lift_orientation l _ _ _ _ h k).trans_le (hd i j))
  let v (s : I) := B * w s
  have hv1 : v 1 = 0 := by simp [v, hw1]
  have hv (s : I) : 0 ≤ v s := mul_nonneg (by linarith) (hw s).1
  have hvlow (s : I) (hs : s ≠ 1) : B ≤ v s :=
    le_mul_of_one_le_right (by linarith) (hpos _ (fun h ↦ hs (Subtype.ext h)))
  have hvmax (s : I) : 5 * v s ≤ motionBound J B := by
    dsimp [motionBound, v]
    gcongr
    exact (hw s).2
  have he := Filter.eventually_all.mpr (fun i : a ↦ advance_eq (t i) (hv _) (fun h ↦ h ▸ hv1))
  have he' : ∀ᶠ h in 𝓝[>] (0 : ℝ), ∀ i j, t i < t j →
      (t i : ℝ) + 4 * v (t i) * h < (t j : ℝ) + 4 * v (t j) * h := by
    apply Filter.eventually_all.mpr
    intro i
    apply Filter.eventually_all.mpr
    intro j
    by_cases hij : t i < t j
    · filter_upwards [mem_nhdsWithin_of_mem_nhds
        ((isOpen_lt (f := fun h : ℝ ↦ (t i : ℝ) + 4 * v (t i) * h)
          (g := fun h : ℝ ↦ (t j : ℝ) + 4 * v (t j) * h) (by fun_prop) (by fun_prop)).mem_nhds
          (show (t i : ℝ) + 4 * v (t i) * 0 < (t j : ℝ) + 4 * v (t j) * 0 by simpa using hij))]
        with h hh using fun _ ↦ hh
    · exact Filter.Eventually.of_forall fun _ h ↦ (hij h).elim
  have slack : ∀ᶠ h in 𝓝[>] (0 : ℝ), ∀ i j, dist (p i) (p j) < D →
      dist (p i) (p j) + (2 * motionBound J B + 1) * h < D := by
    apply Filter.eventually_all.mpr
    intro i
    apply Filter.eventually_all.mpr
    intro j
    by_cases hij : dist (p i) (p j) < D
    · filter_upwards [mem_nhdsWithin_of_mem_nhds
        ((isOpen_lt (f := fun h : ℝ ↦ dist (p i) (p j) + (2 * motionBound J B + 1) * h)
          (by fun_prop) continuous_const).mem_nhds
          (show dist (p i) (p j) + (2 * motionBound J B + 1) * 0 < D by simpa using hij))]
        with h hh using fun _ ↦ hh
    · exact Filter.Eventually.of_forall fun _ h ↦ (hij h).elim
  filter_upwards [he, he', slack, localStep v hv1 hv hvlow, self_mem_nhdsWithin] with h e e' sl y hh
  obtain ⟨y, hy, heq⟩ := y
  have hh' : 0 ≤ h := (show 0 < h from hh).le
  let T (i : a) := advance (t i) (v (t i)) h
  let q (i : a) : susp l S := ⟨liftPoint l (T i) (y i).val, T i, y i, (y i).property, rfl⟩
  have hmove (i : a) : dist (q i).val (p i) ≤ motionBound J B * h := by
    change dist (liftPoint _ _ _) (liftPoint _ _ _) ≤ _
    rw [dist_lift, show (T i : ℝ) = _ from e i]
    rw [show (t i : ℝ) + 4 * v (t i) * h - t i = 4 * v (t i) * h by ring,
      abs_of_nonneg (by positivity [hv (t i)])]
    nlinarith [hy i, mul_le_mul_of_nonneg_right (hvmax (t i)) hh', mul_nonneg (hv (t i)) hh']
  refine ⟨q, hmove, fun i j ↦ ?_⟩
  rcases (hd i j).lt_or_eq with lt | eq
  · have htri := dist_triangle4_right (q i).val (q j).val (p i) (p j)
    change dist (q i).val (q j).val ≤ _
    linarith [sl i j lt, hmove i, hmove j]
  have step (u z : a) (hlt : t u < t z) (huz : dist (p u) (p z) = D) :
      dist (q u) (q z) ≤ D - h := by
    have hov := mul_le_mul_of_nonneg_left (hw2 u z hlt huz) (show 0 ≤ B by linarith)
    have hvuz : 2 * v (t z) ≤ v (t u) := by dsimp [v]; linarith
    have hlow := hvlow (t u) (ne_of_lt (hlt.trans_le (t z).property.2))
    have htu : (T u : ℝ) < T z := by
      rw [show (T u : ℝ) = _ from e u, show (T z : ℝ) = _ from e z]
      exact e' _ _ hlt
    have tri := dist_triangle4_right (horizontal l (T u) (y u).val) (horizontal l (T z) (y z).val)
      (horizontal l (t u) (x u).val) (horizontal l (t z) (x z).val)
    change dist (q u).val (q z).val ≤ _
    change dist (liftPoint l (T u) (y u).val) (liftPoint l (T z) (y z).val) ≤ _
    rw [dist_lift, abs_of_neg (sub_neg.mpr htu)]
    change dist (liftPoint _ _ _) (liftPoint _ _ _) = D at huz
    rw [dist_lift, abs_of_neg (sub_neg.mpr (show (t u : ℝ) < t z from hlt))] at huz
    rw [show (T u : ℝ) = _ from e u, show (T z : ℝ) = _ from e z]
    nlinarith [hy u, hy z, mul_le_mul_of_nonneg_right hvuz hh',
      mul_le_mul_of_nonneg_right (hB.trans hlow) hh']
  rcases lt_trichotomy (t i) (t j) with hlt | hsame | hlt
  · exact step i j hlt eq
  · exact heq _ _ hsame eq
  · rw [dist_comm]
    exact step j i hlt ((dist_comm (p j) (p i)).trans eq)

/-- If no pair on a common latitude attains the threshold, vertical motion alone suffices. -/
theorem shrink_separated (hS : BoundedCoords S) {l : ℝ} (hl : 0 < l) (hl' : l ≤ 1 / 128)
    (t : a → I) (x : a → S) (D : ℝ) (_hD : 0 < D)
    (hd : ∀ i j, dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) ≤ D)
    (hs : ∀ i j, t i = t j → dist (liftPoint l (t i) (x i).val) (liftPoint l (t j) (x j).val) < D) :
    ∀ᶠ h in 𝓝[>] (0 : ℝ), ∃ q : a → susp l S,
      (∀ i, dist (q i).val (liftPoint l (t i) (x i).val) ≤ motionBound J 1 * h) ∧
        ∀ i j, dist (q i) (q j) ≤ D - h := by
  apply shrink_by_motion le_rfl t x D hd
  intro v hv1 hv _
  have he := Filter.eventually_all.mpr (fun i : a ↦ advance_eq (t i) (hv _) (fun h ↦ h ▸ hv1))
  filter_upwards [he, self_mem_nhdsWithin] with h he hh
  have hp : 0 < h := hh
  refine ⟨x, fun i ↦ ?_, fun i j ht eq ↦ ((hs i j ht).ne eq).elim⟩
  apply (horizontal_height hl.le hS _ _ _).trans
  rw [he i, add_sub_cancel_left, abs_of_nonneg (by positivity [hv (t i)])]
  nlinarith [mul_le_mul_of_nonneg_right hl' (mul_nonneg (hv (t i)) hp.le),
    mul_nonneg (hv (t i)) hp.le]

end TopologyByExample.OpenProblems.Solutions.TbeOp2900
