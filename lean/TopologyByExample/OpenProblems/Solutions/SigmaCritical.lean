/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import TopologyByExample.OpenProblems.QagtPartQ3
import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion
import Mathlib.NumberTheory.Padics.ProperSpace
import Mathlib.NumberTheory.Padics.RingHoms
import Mathlib.Topology.Instances.AddCircle.Real
import Mathlib.Analysis.Normed.Group.AddCircle

/-!
# A σ-compact abelian group whose first nonminimal power is uncountable

This answers the countability question in Dikranjan, He and Peng,
*Open questions on products of minimal groups*, QAGT 42 (2024), Problem 4.21.
We construct a dense subgroup H of the 2-adic integers. Any countable family
of 2-adic integers can be multiplied into H by one nonzero scalar. This makes
each countable power minimal by the closed subgroup criterion from 1153.
But H misses every 2^a/3, so the power indexed by all 2-adic integers misses
a nontrivial compact line except at zero.

Write χ_m(x) for the residue modulo 2^m divided by 2^m in the circle.
At step i we double the precision from m = 2^i to 2m. Assign each step
a dimension k by unpairing i, so every dimension occurs infinitely often.
For the first k entries of a given sequence, choose an extension of the
current multiplier minimizing the maximum norm of the k characters χ_{2m}.

The attainable vectors form a coset of the subgroup of vectors at precision m.
That subgroup contains all vectors chosen at previous steps of dimension k.
Thus whenever the minimum exceeds 1/(k+1), the chosen vector is separated
from every earlier such vector. Compactness of the k-torus gives a bound B(k)
on the number of failures, independent of the sequence.

Define H by allowing a single integer C to multiply both the threshold and
the bound in all dimensions. This gives a countable union of closed sets.
The jth coordinate of the scaled sequence passes with C = j+1, since at
dimensions k ≤ j the relaxed threshold is at least one.

The continuity argument follows Lucas Wiman's residue calculation for
Hilbert–Smith. This proof was developed by Codex (OpenAI GPT-6) under the
direction of Evgenii Pavlov.
-/

open Set Function Filter Topology Cardinal
namespace TopologyByExample.OpenProblems.Solutions.SigmaCritical
noncomputable section

local notation "R" => ℤ_[2]
local notation "T" => UnitAddCircle

private def χ (m : ℕ) : R →+ T :=
  ZMod.toAddCircle.comp (PadicInt.toZModPow m).toAddMonoidHom

private theorem cont (m : ℕ) : Continuous (χ m) := by
  apply continuous_iff_continuousAt.mpr
  intro x
  refine (continuousAt_const (y := χ m x)).congr_of_eventuallyEq ?_
  have hp : 0 < (2 : ℝ) ^ (-(m : ℤ)) := by positivity
  filter_upwards [Metric.ball_mem_nhds x hp] with y hy
  have h : ‖y - x‖ ≤ (2 : ℝ) ^ (-(m : ℤ)) := by
    exact le_of_lt (by simpa only [Metric.mem_ball, dist_eq_norm] using hy)
  rw [show (2 : ℝ) = ((2 : ℕ) : ℝ) by norm_num, PadicInt.norm_le_pow_iff_mem_span_pow,
    ← PadicInt.ker_toZModPow, RingHom.mem_ker, map_sub, sub_eq_zero] at h
  exact congrArg ZMod.toAddCircle h

private theorem compat (m : ℕ) (x : R) : χ (m + m) ((2 : R) ^ m * x) = χ m x := by
  refine congrFun (PadicInt.denseRange_natCast.equalizer ((cont (m + m)).comp
    (show Continuous (fun y : R ↦ (2 : R) ^ m * y) by fun_prop)) (cont m) ?_) x
  funext a
  change ZMod.toAddCircle (PadicInt.toZModPow (m + m) ((2 : R) ^ m * (a : R))) =
    ZMod.toAddCircle (PadicInt.toZModPow m (a : R))
  rw [map_mul, map_pow, map_ofNat, map_natCast, map_natCast,
    show (2 : ZMod (2 ^ (m + m))) ^ m * a = ↑((2 : ℕ) ^ m * a) by push_cast; rfl,
    ZMod.toAddCircle_natCast, ZMod.toAddCircle_natCast]
  congr 1
  push_cast
  rw [pow_add]
  field_simp

private theorem zero_high {m n : ℕ} (h : n ≤ m) (x : R) :
    χ n ((2 : R) ^ m * x) = 0 := by
  have he : PadicInt.toZModPow n ((2 : R) ^ m * x) = 0 := by
    rw [← RingHom.mem_ker, PadicInt.ker_toZModPow, Ideal.mem_span_singleton]
    exact dvd_mul_of_dvd_left (pow_dvd_pow _ h) _
  change ZMod.toAddCircle (PadicInt.toZModPow n _) = _
  rw [he, map_zero]

private def vec (x : ℕ → R) (k m : ℕ) (t : R) : Fin k → T :=
  fun i ↦ χ m (t * x i)

private theorem nest (x : ℕ → R) (k : ℕ) {i j : ℕ} (h : i ≤ j) (t : R) :
    ∃ u, vec x k (2 ^ j) u = vec x k (2 ^ i) t := by
  induction j, h using Nat.le_induction with
  | base => exact ⟨t, rfl⟩
  | succ j _ ih =>
    obtain ⟨u, hu⟩ := ih
    refine ⟨(2 : R) ^ (2 ^ j) * u, ?_⟩
    rw [← hu, pow_succ, mul_two]
    funext a
    simp only [vec, mul_assoc, compat]

private def step (x : ℕ → R) (i : ℕ) (t : R) : Prop :=
  ∀ u : R, ‖vec x i.unpair.1 (2 ^ (i + 1)) t‖ ≤
    ‖vec x i.unpair.1 (2 ^ (i + 1)) (t + (2 : R) ^ (2 ^ i) * u)‖

private theorem step_closed (x : ℕ → R) (i : ℕ) : IsClosed {t | step x i t} := by
  have hc : Continuous (vec x i.unpair.1 (2 ^ (i + 1))) :=
    continuous_pi fun _ ↦ (cont _).comp (continuous_id.mul continuous_const)
  simp only [step, ofPred_forall]
  exact isClosed_iInter fun u ↦ isClosed_le hc.norm
    (hc.comp (continuous_id.add continuous_const)).norm

/-- Choose a single multiplier realizing all the successive minima. -/
private theorem choose_all (x : ℕ → R) :
    ∃ t : R, t ≠ 0 ∧ ∀ i, step x i t := by
  let S (n : ℕ) := {t : R | χ 1 t = χ 1 1 ∧ ∀ i < n, step x i t}
  have closed (n) : IsClosed (S n) := by
    simp only [S, ofPred_and, ofPred_forall]
    exact (isClosed_eq (cont _) continuous_const).inter
      (isClosed_iInter fun i ↦ isClosed_iInter fun _ ↦ step_closed x i)
  have ne (n) : (S n).Nonempty := by
    induction n with
    | zero => exact ⟨1, rfl, by simp⟩
    | succ n ih =>
      obtain ⟨t, ht, hs⟩ := ih
      let b := (2 : R) ^ (2 ^ n)
      let f (u : R) := ‖vec x n.unpair.1 (2 ^ (n + 1)) (t + b * u)‖
      have hf : Continuous f := Continuous.norm (continuous_pi fun j ↦ (cont _).comp
        ((continuous_const.add (continuous_const.mul continuous_id)).mul continuous_const))
      obtain ⟨a, _, ha⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
      refine ⟨t + b * a, ?_, ?_⟩
      · rw [map_add, ht, zero_high (by exact Nat.one_le_pow n 2 (by decide)), add_zero]
      intro i hi
      rcases Nat.lt_or_eq_of_le (Nat.le_of_lt_succ hi) with h | rfl
      · have eq (y : R) :
            vec x i.unpair.1 (2 ^ (i + 1)) (y + b * a) = vec x i.unpair.1 (2 ^ (i + 1)) y := by
          funext j
          simp only [vec, add_mul, map_add, b, mul_assoc,
            zero_high (pow_le_pow_right₀ (by decide : 1 ≤ (2 : ℕ)) h), add_zero]
        intro u
        rw [eq, add_right_comm, eq]
        exact hs i h u
      · intro u
        have H : f a ≤ f (a + u) := ha (mem_univ _)
        simpa only [f, b, mul_add, add_assoc] using H
  obtain ⟨t, ht⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed S
    (fun n _ h ↦ ⟨h.1, fun i hi ↦ h.2 i (by omega)⟩) ne (closed 0).isCompact closed
  rw [mem_iInter] at ht
  refine ⟨t, ?_, fun i ↦ (ht (i + 1)).2 i (by omega)⟩
  rintro rfl
  have h := (ht 0).1
  change ZMod.toAddCircle (PadicInt.toZModPow 1 0) = ZMod.toAddCircle (PadicInt.toZModPow 1 1) at h
  rw [ZMod.toAddCircle_inj, map_zero, map_one] at h
  exact (by decide : (0 : ZMod (2 ^ 1)) ≠ 1) h

/-- A packing bound in each fixed dimension. -/
private theorem packing (k : ℕ) :
    ∃ n : ℕ, ∀ (s : Finset ℕ) (y : ℕ → Fin k → T),
    (∀ i ∈ s, ∀ j ∈ s, i < j → (1 : ℝ) / (k + 1) < dist (y j) (y i)) → s.card ≤ n := by
  let r : ℝ := 1 / (k + 1)
  obtain ⟨A, _, ha, hc⟩ := (isCompact_univ (X := Fin k → T)).finite_cover_balls
    (show 0 < r / 2 by unfold r; positivity)
  refine ⟨ha.toFinset.card, fun s y h ↦ ?_⟩
  have hv (i : ℕ) : ∃ z ∈ A, dist (y i) z < r / 2 :=
    by simpa only [Metric.mem_ball, exists_prop] using mem_iUnion₂.mp (hc (mem_univ (y i)))
  choose f hf hg using hv
  apply Finset.card_le_card_of_injOn f (fun i _ ↦ ha.mem_toFinset.mpr (hf i))
  have neq (i) (hi : i ∈ s) (j) (hj : j ∈ s) (hij : i < j) (e : f i = f j) : False := by
    have d := dist_triangle_right (y j) (y i) (f i)
    have a := hg j
    rw [← e] at a
    have b : r < dist (y j) (y i) := h i hi j hj hij
    linarith [hg i]
  intro i hi j hj e
  exact le_antisymm (le_of_not_gt fun h ↦ neq j hj i hi h e.symm)
    (le_of_not_gt fun h ↦ neq i hi j hj h e)

private def B (k : ℕ) := (packing k).choose
private def test (i : ℕ) := χ (2 ^ (i + 1))

private def passes (C : ℕ) (z : R) : Prop :=
  ∀ (k : ℕ) (s : Finset ℕ), (∀ i ∈ s, (Nat.unpair i).1 = k) →
    (∀ i ∈ s, (C : ℝ) / (k + 1) < ‖test i z‖) → s.card ≤ C * B k

/-- A failed step contributes a new separated point. -/
private theorem pass_step (x : ℕ → R) (t : R) (ht : ∀ i, step x i t) (a : ℕ) :
    passes (a + 1) (t * x a) := by
  intro k s hk h
  have ha : a < k ∨ s = ∅ := by
    by_cases e : s = ∅
    · exact Or.inr e
    obtain ⟨i, hi⟩ := Finset.ne_empty_iff_nonempty.mp e
    have hl := h i hi
    have hu := AddCircle.norm_le_half_period 1 (x := test i (t * x a)) one_ne_zero
    norm_num at hl hu
    left
    by_contra! hh
    rw [div_lt_iff₀ (by positivity)] at hl
    nlinarith [show (k : ℝ) ≤ a by exact_mod_cast hh]
  rcases ha with ha | rfl
  · let y (i : ℕ) := vec x k (2 ^ (i + 1)) t
    refine ((packing k).choose_spec s y ?_).trans (Nat.le_mul_of_pos_left _ (by omega))
    intro i hi j hj hij
    have lo : 1 / ((k : ℝ) + 1) < ‖y j‖ := by
      refine lt_of_le_of_lt ?_ ((h j hj).trans_le (norm_le_pi_norm (y j) (⟨a, ha⟩ : Fin k)))
      exact div_le_div_of_nonneg_right (by simp) (by positivity)
    obtain ⟨u, hu⟩ := nest x k (show i + 1 ≤ j from hij) t
    have he : y j - y i = vec x k (2 ^ (j + 1)) (t + (2 : R) ^ (2 ^ j) * -u) := by
      change y j - vec x k (2 ^ (i + 1)) t = _
      rw [← hu]
      funext z
      simp only [y, vec, Pi.sub_apply, add_mul, map_add, mul_assoc, neg_mul,
        pow_succ 2 j, mul_two, compat, map_neg, sub_eq_add_neg]
    rw [dist_eq_norm, he]
    have hv := ht j (-u)
    rw [hk j hj] at hv
    exact lo.trans_le hv
  · simp

private theorem pass_closed (C : ℕ) : IsClosed {z | passes C z} := by
  have eq : {z | passes C z} =
      ⋂ k : ℕ, ⋂ s : Finset ℕ, ⋂ (_ : ∀ i ∈ s, (Nat.unpair i).1 = k),
        ⋂ (_ : C * B k < s.card), ⋃ i ∈ s, {z | ‖test i z‖ ≤ (C : ℝ) / (k + 1)} := by
    ext z
    simp only [passes, mem_ofPred_eq, mem_iInter, mem_iUnion]
    constructor
    · intro h k s hk hc
      by_contra! hh
      exact hc.not_ge (h k s hk hh)
    · intro h k s hk hh
      by_contra! hc
      obtain ⟨i, hi, he⟩ := h k s hk hc
      exact (hh i hi).not_ge he
  rw [eq]
  exact isClosed_iInter fun k ↦ isClosed_iInter fun s ↦ isClosed_iInter fun _ ↦
    isClosed_iInter fun _ ↦ isClosed_biUnion_finset fun i _ ↦
      isClosed_le (cont _).norm continuous_const

private theorem pass_add {C D : ℕ} {x y : R} (hx : passes C x) (hy : passes D y) :
    passes (C + D) (x + y) := by
  classical
  intro k s hk h
  let P (i : ℕ) := (C : ℝ) / (k + 1) < ‖test i x‖
  have h1 := hx k (s.filter P) (fun i hi ↦ hk i (Finset.mem_filter.mp hi).1)
    (fun _ hi ↦ (Finset.mem_filter.mp hi).2)
  have h2 : (s.filter (fun i ↦ ¬P i)).card ≤ D * B k := by
    apply hy k _ (fun i hi ↦ hk i (Finset.mem_filter.mp hi).1)
    intro i hi
    obtain ⟨his, hn⟩ := Finset.mem_filter.mp hi
    have ht := h i his
    rw [map_add, Nat.cast_add, add_div] at ht
    exact lt_of_not_ge fun hh ↦ ht.not_ge
      ((norm_add_le _ _).trans (add_le_add (not_lt.mp hn) hh))
  rw [add_mul, ← Finset.card_filter_add_card_filter_not (s := s) P]
  exact Nat.add_le_add h1 h2

private abbrev A := Multiplicative R

private def H : Subgroup A where
  carrier := {z | ∃ C, passes C z.toAdd}
  one_mem' := by
    refine ⟨0, fun k s _ h ↦ ?_⟩
    have hs : s = ∅ := Finset.eq_empty_of_forall_notMem fun i hi ↦ by simpa using h i hi
    simp [hs]
  mul_mem' := by
    rintro a b ⟨c, hc⟩ ⟨d, hd⟩
    exact ⟨_, pass_add hc hd⟩
  inv_mem' := by
    rintro a ⟨c, hc⟩
    exact ⟨c, fun k s hk h ↦ hc k s hk fun i hi ↦ by simpa using h i hi⟩

private theorem sigma : SigmaCompactSpace H := by
  have h : IsSigmaCompact (H : Set A) := by
    rw [show (H : Set A) = ⋃ C : ℕ, {z : A | passes C z.toAdd} by
      ext z; rw [mem_iUnion]; rfl]
    exact isSigmaCompact_iUnion _ fun i ↦
      (show IsClosed {z : A | passes i z.toAdd} from pass_closed i).isCompact.isSigmaCompact
  exact isSigmaCompact_iff_sigmaCompactSpace.mp h

/-- A 2-adic integer of the form 2^a/3 fails every sufficiently precise test. -/
private theorem away {z : R} {a n : ℕ} (hz : 3 * z = 2 ^ a) (hn : a < n) :
    1 / 7 < ‖χ n z‖ := by
  let r := (PadicInt.toZModPow n z).val
  let N : ℕ := 2 ^ n
  have hN : 0 < N := by unfold N; positivity
  have hd : 2 * 2 ^ a ≤ N := by
    rw [mul_comm, ← pow_succ]
    exact pow_le_pow_right₀ (by decide) hn
  have hmod : 2 ^ a ≡ 3 * r [MOD N] := by
    rw [← ZMod.natCast_eq_natCast_iff]
    have h := congrArg (PadicInt.toZModPow n) hz
    unfold N r
    push_cast
    rw [ZMod.natCast_zmod_val]
    rw [map_mul, map_pow, map_ofNat, map_ofNat] at h
    exact h.symm
  change 2 ^ a % N = 3 * r % N at hmod
  have hne : 3 * r ≠ 2 ^ a := by
    intro h
    have he : 3 ∣ 2 ^ a := ⟨r, h.symm⟩
    exact (by decide : ¬ 3 ∣ 2) (Nat.prime_three.dvd_of_dvd_pow he)
  have hl : N ≤ 3 * r := by
    by_contra! h
    exact hne ((Nat.mod_eq_of_lt h).symm.trans
      (hmod.symm.trans (Nat.mod_eq_of_lt (by omega))))
  have hu : 3 * r ≤ 2 * N + 2 ^ a := by
    obtain ⟨b, hb⟩ := Nat.ModEq.dvd' hmod
    have hr : r < N := ZMod.val_lt _
    have h : b < 3 := by
      by_contra! hg
      have := Nat.mul_le_mul_left N hg
      omega
    have := Nat.mul_le_mul_left N (show b ≤ 2 by omega)
    omega
  change _ < ‖ZMod.toAddCircle (PadicInt.toZModPow n z)‖
  rw [ZMod.toAddCircle_apply, UnitAddCircle.norm_eq]
  change 1 / 7 < |(r : ℝ) / N - ↑(round ((r : ℝ) / N))|
  have h₁ : 1 / 7 < (r : ℝ) / N := by
    rw [lt_div_iff₀ (by positivity)]
    linarith [show (N : ℝ) ≤ 3 * r by exact_mod_cast hl, show (0 : ℝ) < N by positivity]
  have h₂ : (r : ℝ) / N ≤ 5 / 6 := by
    rw [div_le_iff₀ (by positivity)]
    linarith [show 6 * (r : ℝ) ≤ 5 * N by exact_mod_cast (by omega : 6 * r ≤ 5 * N)]
  generalize round ((r : ℝ) / N) = j
  rcases le_or_gt j 0 with hj | hj
  · exact lt_of_lt_of_le (by linarith [show (j : ℝ) ≤ 0 by exact_mod_cast hj] :
      1 / 7 < (r : ℝ) / N - j) (le_abs_self _)
  · have hj' : (1 : ℝ) ≤ j := by exact_mod_cast (by omega : 1 ≤ j)
    exact lt_of_lt_of_le (by linarith : 1 / 7 < -((r : ℝ) / N - j)) (neg_le_abs _)

private theorem outside {z : R} {a : ℕ} (hz : 3 * z = 2 ^ a) :
    Multiplicative.ofAdd z ∉ H := by
  rintro ⟨C, hc⟩
  let k := 7 * C
  let f (j : ℕ) := Nat.pair k (a + j)
  let s := (Finset.range (C * B k + 1)).image f
  have he : s.card = C * B k + 1 := by
    rw [Finset.card_image_of_injective _ (show Injective f by
      intro i j h
      exact Nat.add_left_cancel (Nat.pair_eq_pair.mp h).2), Finset.card_range]
  have hs : s.card ≤ C * B k := by
    refine hc k s ?_ ?_
    · intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      simp [f]
    · intro i hi
      obtain ⟨j, _, rfl⟩ := Finset.mem_image.mp hi
      have hi : a + j ≤ f j := Nat.right_le_pair _ _
      have hj : f j + 1 < 2 ^ (f j + 1) := Nat.lt_two_pow_self
      refine lt_trans ?_ (away hz (by omega : a < 2 ^ (f j + 1)))
      rw [div_lt_div_iff₀ (by positivity) (by norm_num)]
      unfold k
      push_cast
      linarith
  omega

private theorem dense : Dense (H : Set A) := by
  have h1 : Multiplicative.ofAdd (1 : R) ∈ H := by
    refine ⟨1, fun k s hk h ↦ ?_⟩
    have hs : s = ∅ := by
      by_contra! hn
      obtain ⟨i, hi⟩ := hn
      have hl := h i hi
      let n := 2 ^ (i + 1)
      have hi' : i + 1 < n := Nat.lt_two_pow_self
      have he : k ≤ i := (hk i hi) ▸ Nat.unpair_left_le i
      have hN : k + 1 < 2 ^ n := by have := Nat.lt_two_pow_self (n := n); omega
      have hp : 2 ≤ 2 ^ n := by omega
      change (↑(1 : ℕ) : ℝ) / (k + 1) < ‖ZMod.toAddCircle (PadicInt.toZModPow n 1)‖ at hl
      rw [map_one, show (1 : ZMod (2 ^ n)) = ↑(1 : ℕ) by simp, ZMod.toAddCircle_natCast,
        (AddCircle.norm_coe_eq_abs_iff 1 one_ne_zero).mpr, abs_of_pos (by positivity)] at hl
      · rw [Nat.cast_one] at hl
        exact hl.not_ge (one_div_le_one_div_of_le (by positivity) (by exact_mod_cast hN.le))
      · rw [abs_of_pos (by positivity), abs_one, Nat.cast_one]
        exact one_div_le_one_div_of_le (by norm_num) (by exact_mod_cast hp)
    simp [hs]
  have hd : DenseRange (fun n : ℕ ↦ Multiplicative.ofAdd (n : R)) := PadicInt.denseRange_natCast
  apply hd.mono
  rintro _ ⟨n, rfl⟩
  have he : Multiplicative.ofAdd (n : R) = Multiplicative.ofAdd (1 : R) ^ n := by
    apply Multiplicative.toAdd.injective
    change (n : R) = n • (1 : R)
    simp
  change Multiplicative.ofAdd (n : R) ∈ H
  rw [he]
  exact H.pow_mem h1 n

private def scale (a : R) (x : A) : A := Multiplicative.ofAdd (a * x.toAdd)

/-- Closed subgroups are stable under 2-adic scaling. -/
private theorem scale_mem {J : Type} (N : Subgroup (J → A)) (h : IsClosed (N : Set (J → A)))
    {x : J → A} (hx : x ∈ N) (a : R) : (fun j ↦ scale a (x j)) ∈ N := by
  let f (a : R) : J → A := fun j ↦ scale a (x j)
  have hc : Continuous f := continuous_pi fun j ↦
    (show Continuous (fun a : R ↦ a * (x j).toAdd) by fun_prop)
  apply PadicInt.denseRange_natCast.induction_on a (p := fun a ↦ f a ∈ N) (h.preimage hc)
  intro k
  have he : f k = x ^ k := by
    funext j
    rw [Pi.pow_apply]
    apply Multiplicative.toAdd.injective
    change (k : R) * (x j).toAdd = k • (x j).toAdd
    exact (nsmul_eq_mul _ _).symm
  rw [he]
  exact N.pow_mem hx _

private theorem scale_inj (a : R) (ha : a ≠ 0) (x : A) (h : scale a x = 1) : x = 1 := by
  apply Multiplicative.toAdd.injective
  have he : a * x.toAdd = 0 := congrArg Multiplicative.toAdd h
  exact (mul_eq_zero.mp he).resolve_left ha

private def embed (H : Subgroup A) (J : Type) : (J → H) →* (J → A) where
  toFun x j := (x j).val
  map_one' := rfl
  map_mul' _ _ := rfl

private theorem rescale {J : Type} [Countable J] (x : J → A) :
    ∃ a : R, a ≠ 0 ∧ ∀ j, scale a (x j) ∈ H := by
  rcases isEmpty_or_nonempty J with ho | ho
  · exact ⟨1, one_ne_zero, fun j ↦ isEmptyElim j⟩
  obtain ⟨f, hf⟩ := exists_surjective_nat J
  let y (i : ℕ) := (x (f i)).toAdd
  obtain ⟨t, ht, hs⟩ := choose_all y
  refine ⟨t, ht, fun j ↦ ?_⟩
  obtain ⟨i, rfl⟩ := hf j
  exact ⟨_, pass_step y t hs i⟩

private theorem small_power (J : Type) [Countable J] :
    IsMinimalGroup (J → H) := by
  let g := embed H J
  have he : IsEmbedding g := IsEmbedding.piMap (fun _ : J ↦ IsEmbedding.subtypeVal)
  apply TbeOp1153.isMinimalGroup_of_forall_closedSubgroup g he.toIsInducing he.injective
  intro N hc hn
  obtain ⟨⟨x, hx⟩, hne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  have hx' : x ≠ 1 := fun he ↦ hne (Subtype.ext he)
  obtain ⟨a, ha, h⟩ := rescale x
  refine ⟨fun j ↦ ⟨_, h j⟩, ?_, scale_mem N hc hx a⟩
  intro hy
  apply hx'
  exact funext fun j ↦ scale_inj a ha (x j) (congrArg Subtype.val (congrFun hy j))

private theorem single_minimal : IsMinimalGroup H := by
  apply TbeOp1153.isMinimalGroup_of_forall_closedSubgroup H.subtype
    IsInducing.subtypeVal Subtype.val_injective
  intro N hc hn
  obtain ⟨⟨x, hx⟩, hne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hn
  have hx' : x ≠ 1 := fun he ↦ hne (Subtype.ext he)
  obtain ⟨a, ha, h⟩ := rescale (fun _ : Unit ↦ x)
  let p : (Unit → A) →* A := Pi.evalMonoidHom _ ()
  have hy : (fun _ : Unit ↦ x) ∈ N.comap p := hx
  exact ⟨⟨_, h ()⟩, fun he ↦ hx' (scale_inj a ha x (congrArg Subtype.val he)),
    scale_mem _ (hc.preimage (continuous_apply ())) hy a⟩

private def line : A →* (R → A) where
  toFun t a := Multiplicative.ofAdd (t.toAdd * a)
  map_one' := by
    funext a
    apply Multiplicative.toAdd.injective
    exact zero_mul a
  map_mul' := by
    intro x y
    funext a
    apply Multiplicative.toAdd.injective
    exact add_mul x.toAdd y.toAdd a

/-- In the full power the line of all multiples witnesses failure of minimality. -/
private theorem large_failure : ¬ IsMinimalGroup (R → H) := by
  let g := embed H R
  have he : IsEmbedding g := IsEmbedding.piMap (fun _ : R ↦ IsEmbedding.subtypeVal)
  have hd' : DenseRange (@Subtype.val A (fun x ↦ x ∈ H)) :=
    dense.mono (fun x hx ↦ ⟨⟨x, hx⟩, rfl⟩)
  have hg : DenseRange g := DenseRange.piMap (fun _ : R ↦ hd')
  have hc : Continuous line := continuous_pi fun a ↦
    (show Continuous (fun t : R ↦ t * a) by fun_prop)
  have hN : IsClosed (line.range : Set (R → A)) := (isCompact_range hc).isClosed
  have hn : line.range ≠ ⊥ := by
    obtain ⟨a, ha⟩ := exists_ne (1 : A)
    intro h
    have hm : line a ∈ line.range := ⟨a, rfl⟩
    rw [h, Subgroup.mem_bot] at hm
    apply ha
    apply Multiplicative.toAdd.injective
    have he : a.toAdd * 1 = 0 := congrArg Multiplicative.toAdd (congrFun hm 1)
    rwa [mul_one] at he
  apply TbeOp1153.not_isMinimalGroup_of_closedSubgroup g he.continuous hg _ hN hn
  rintro d ⟨a, ha⟩
  have ha1 : a = 1 := by
    apply Multiplicative.toAdd.injective
    by_contra hn
    let t := a.toAdd
    have ht : t ≠ 0 := hn
    let b : R := ↑(PadicInt.unitCoeff ht)⁻¹
    have heq : t * b = (2 : R) ^ t.valuation := by
      calc
        t * b = (↑(PadicInt.unitCoeff ht) * (2 : R) ^ t.valuation) * b := by
          exact congrArg (· * b) (by simpa using PadicInt.unitCoeff_spec ht)
        _ = _ := by rw [mul_right_comm]; simp [b]
    have h3 : IsUnit (3 : R) := PadicInt.isUnit_iff.mpr (by
      simpa using (PadicInt.norm_natCast_eq_one_iff (p := 2) (n := 3)).mpr (by decide))
    obtain ⟨c, hc⟩ := isUnit_iff_dvd_one.mp h3
    have hout : 3 * (t * (b * c)) = 2 ^ t.valuation := by
      rw [← mul_assoc t, heq, mul_left_comm, ← hc, mul_one]
    apply outside hout
    change line a (b * c) ∈ H
    rw [ha]
    exact (d _).property
  apply he.injective
  rw [← ha, ha1, map_one, map_one]

open QagtPartQ3

/-- A σ-compact minimal abelian group can have uncountable critical power. -/
public theorem op1555 : ¬ DikranjanHePengSigmaCompactAbelianCritPowerCountable := by
  intro h
  have ht := h H single_minimal sigma
  refine aleph0_lt_aleph_one.not_ge (le_trans ?_ ht)
  unfold critPowerMinimality
  refine le_csInf ⟨#R, .inl ⟨R, rfl, large_failure⟩⟩ ?_
  rintro _ (⟨J, rfl, hj⟩ | ⟨_, hall⟩)
  · rw [aleph_one_le_iff]
    by_contra! hh
    have := mk_le_aleph0_iff.mp hh
    exact hj (small_power J)
  · exact (large_failure (hall R)).elim

end
end TopologyByExample.OpenProblems.Solutions.SigmaCritical
