/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

public import Mathlib.Data.Fintype.BigOperators
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integer parameters for the cyclic construction

We implement the scale separation from Sections 5 and 6 of *A Bohr recurrent
set of integers with a finitely colorable distance graph*, Hexagon 2612.01885v1
(Ryan Alweiss, submitting contributor). We use explicit powers in place of
asymptotic estimates. The exponent of each successive scale is a fixed
multiple of the previous exponent. This allows all the balls and components
to be bounded by fixed powers of the first parameter, even though the
number of vertices can be exponential in one of those powers.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

/-- Bounds for the construction on each axis and the simultaneous offset choice. -/
public structure Sizes (n d L m p K : ℕ) where
  /-- Lower dyadic exponent for the primes on each axis. -/
  b : Fin n → ℕ
  /-- The number of wave summands at i is twice the square of this number. -/
  w : Fin n → ℕ
  /-- Prefix ball size bounds for the auxiliary graphs. -/
  D : Fin n → ℕ
  /-- Common upper bound for the size of each auxiliary component. -/
  T : ℕ
  hw : ∀ i, 0 < w i
  hsep : ∀ i j, i < j → 2 * b i ≤ b j
  hb : ∀ j, 2 ≤ b j
  hslots : ∀ j : Fin n, 1 + (∑ i : {i : Fin n // i < j}, 2 * (w i.val) ^ 2) ≤ b j
  hdim : ∀ i, 2 * (b i) ^ 2 * d < (b i) ^ 4
  hg : ∀ i, 2 * p ^ 3 + 1 < 2 ^ (b i)
  hm : ∀ i, m * ((2 * (2 * p ^ 3 + 1) + 1) *
    (2 * (b i) ^ (6 + 2 * L) + 1) ^ (2 * p ^ 3 + 1)) ≤ 2 ^ (b i)
  ha : ∀ i, (b i) ^ 4 * ((b i + 1) ^ L * m) ≤ (b i) ^ (6 + 2 * L)
  ht : 0 < T
  hp : T * T ≤ p ^ K
  hv : n * (∏ i, 2 ^ (2 * (b i) ^ 2)) < 2 ^ T
  hd : ∀ k, 0 < D k
  hdT : ∀ k, D k ≤ T
  hprefix : ∀ k : Fin n, ∃ M : ℕ, (∀ i : Fin n, i.val < k.val → (b i) ^ (6 + 2 * L) ≤ M) ∧
    (1 + 2 * n * M) ^ (2 * n + 1) ≤ D k
  hsmall : ∀ k i : Fin n, k.val ≤ i.val + 1 →
    (1 + 2 * n * (b i) ^ (6 + 2 * L)) ^ n * (n * (2 * (D k) ^ 2)) *
      (2 * (n * (2 * L + 2)) + 1) ≤ w i

private theorem exponential {p r m L : ℕ} (hp : 8 ≤ p) (hr : 6 ≤ r) (hm : m ≤ p)
    (hc : r * (8 + 2 * L) ≤ p) :
    2 * p ^ 3 + 1 < 2 ^ (p ^ r) ∧
    m * ((2 * (2 * p ^ 3 + 1) + 1) * (2 * (p ^ r) ^ (6 + 2 * L) + 1) ^ (2 * p ^ 3 + 1))
      ≤ 2 ^ (p ^ r) := by
  let b := p ^ r
  let C := 8 + 2 * L
  let g := 2 * p ^ 3 + 1
  have hpb : p ≤ b := Nat.le_self_pow (by omega) p
  have h1 : 2 * g + 1 ≤ p ^ 4 := by
    have H : 1 ≤ p ^ 3 := Nat.one_le_pow _ _ (by omega)
    unfold g
    nlinarith [Nat.mul_le_mul_right (p ^ 3) hp]
  have h2 : p ^ 4 ≤ b := Nat.pow_le_pow_right (by omega) (by omega)
  have hb : b ≤ b ^ C := Nat.le_self_pow (by unfold C; omega) b
  have hb' : 2 * b ^ (6 + 2 * L) + 1 ≤ b ^ C := by
    have hbase : 3 ≤ b ^ 2 := by nlinarith
    have hpow : 0 < b ^ (6 + 2 * L) := pow_pos (by omega) _
    rw [show C = 6 + 2 * L + 2 by unfold C; omega, pow_add b (6 + 2 * L) 2]
    nlinarith [Nat.mul_le_mul_left (b ^ (6 + 2 * L)) hbase]
  have hexp : p * (r * C) * (2 + g) ≤ b := by
    calc
      _ ≤ p * p * p ^ 4 := Nat.mul_le_mul (Nat.mul_le_mul_left _ hc) (by omega)
      _ = p ^ 6 := by ring
      _ ≤ b := Nat.pow_le_pow_right (by omega) hr
  have htarget : g ≤ b := by omega
  refine ⟨htarget.trans_lt Nat.lt_two_pow_self, ?_⟩
  calc
    _ ≤ b ^ C * (b ^ C * (b ^ C) ^ g) :=
      Nat.mul_le_mul (hm.trans (hpb.trans hb))
        (Nat.mul_le_mul (h1.trans (h2.trans hb)) (Nat.pow_le_pow_left hb' _))
    _ = b ^ (C * (2 + g)) := by rw [pow_mul b C (2 + g), pow_add (b ^ C) 2 g, sq]; ring
    _ ≤ ((2 ^ p) ^ r) ^ (C * (2 + g)) := by
      exact Nat.pow_le_pow_left (Nat.pow_le_pow_left Nat.lt_two_pow_self.le _) _
    _ = 2 ^ (p * (r * C) * (2 + g)) := by rw [← pow_mul, ← pow_mul]; congr 1; ring
    _ ≤ 2 ^ b := Nat.pow_le_pow_right (by decide) hexp



private theorem slots {n W J : ℕ} (x : ℕ) (hx : 2 * n + 2 ≤ x) (j : Fin n)
    (w : Fin n → ℕ) (h : ∀ i, i < j → w i ≤ x ^ W) (hJ : J = 2 * W + 2) :
    1 + (∑ i : {i : Fin n // i < j}, 2 * (w i.val) ^ 2) ≤ x ^ J := by
  let S := {i : Fin n // i < j}
  have hS : Fintype.card S ≤ n :=
    (Fintype.card_le_of_injective (Subtype.val : S → Fin n) Subtype.val_injective).trans_eq
      (Fintype.card_fin n)
  have h1 : 0 < x := by omega
  have h2 : 0 < (x ^ W) ^ 2 := by positivity
  have h3 : 1 + n * 2 ≤ x ^ 2 := by nlinarith
  have hs : (∑ i : S, 2 * (w i.val) ^ 2) ≤ n * (2 * (x ^ W) ^ 2) := by
    apply (Finset.sum_le_sum (g := fun _ ↦ 2 * (x ^ W) ^ 2)
      (fun i _ ↦ Nat.mul_le_mul_left 2 (Nat.pow_le_pow_left (h i.val i.property) 2))).trans
    simpa using Nat.mul_le_mul_right (2 * (x ^ W) ^ 2) hS
  rw [hJ, pow_add x (2 * W) 2, mul_comm 2 W, pow_mul x W 2]
  nlinarith [Nat.mul_le_mul_left ((x ^ W) ^ 2) h3]

private theorem total {n : ℕ} (b : Fin n → ℕ) (x : ℕ) (hx : 2 * n + 2 ≤ x)
    (h : ∀ i, b i ≤ x) (E : ℕ) :
    n * (∏ i, 2 ^ (2 * (b i) ^ 2)) < 2 ^ (x ^ (E + 5)) := by
  have h1 : 1 ≤ x := by omega
  have h2 : x ≤ x ^ 2 := Nat.le_self_pow (by decide) x
  have h3 : n + n * (2 * x ^ 2) < x ^ 4 := by
    nlinarith [Nat.mul_le_mul_right (x ^ 2) hx, Nat.mul_le_mul_left (x ^ 2) h2]
  have h4 : (∏ i, 2 ^ (2 * (b i) ^ 2)) ≤ (2 ^ (2 * x ^ 2)) ^ n := by
    refine (Finset.prod_le_prod (g := fun _ ↦ 2 ^ (2 * x ^ 2))
      (fun i _ ↦ Nat.pow_le_pow_right (by decide) (Nat.mul_le_mul_left 2
        (Nat.pow_le_pow_left (h i) 2)))).trans ?_
    simp
  refine lt_of_le_of_lt (Nat.mul_le_mul Nat.lt_two_pow_self.le h4) ?_
  rw [← pow_mul, ← pow_add, mul_comm _ n]
  exact Nat.pow_lt_pow_right (by decide) (h3.trans_le (Nat.pow_le_pow_right h1 (by omega)))


private theorem ball_power (n L x : ℕ) (hx : 2 * n + 2 ≤ x) :
    (1 + 2 * n * x ^ (6 + 2 * L)) ^ (2 * n + 1) ≤ x ^ ((8 + 2 * L) * (2 * n + 1)) := by
  rw [pow_mul x (8 + 2 * L) (2 * n + 1)]
  apply Nat.pow_le_pow_left
  have hp : 0 < x ^ (6 + 2 * L) := pow_pos (by omega) _
  have h1 : 2 * n + 1 ≤ x ^ 2 := by nlinarith
  rw [show 8 + 2 * L = 6 + 2 * L + 2 by omega, pow_add x (6 + 2 * L) 2]
  nlinarith [Nat.mul_le_mul_left (x ^ (6 + 2 * L)) h1]

private theorem budget (x m L : ℕ) (hx : 2 ≤ x) (hm : m ≤ x) :
    x ^ 4 * ((x + 1) ^ L * m) ≤ x ^ (6 + 2 * L) := by
  calc
    _ ≤ x ^ 4 * ((x ^ 2) ^ L * x) :=
      Nat.mul_le_mul_left _ (Nat.mul_le_mul (Nat.pow_le_pow_left (by nlinarith) _) hm)
    _ = x ^ (5 + 2 * L) := by rw [← pow_mul, pow_add x 5]; ring
    _ ≤ _ := Nat.pow_le_pow_right (by omega) (by omega)

/-- The threshold for the graph colouring lemma may depend on the exponent K.
Once K is fixed, arbitrarily large p satisfy all the required bounds. -/
public theorem parameters (n d L m : ℕ) :
    ∃ K : ℕ, ∀ N : ℕ, ∃ p ≥ N, Nonempty (Sizes n d L m p K) := by
  let C := 8 + 2 * L
  let E := C * (2 * n + 1)
  let W := 3 * E + 1
  let J := 2 * W + 2
  let r (i : ℕ) := 6 * J ^ i
  let A := 2 * (n * (2 * L + 2)) + 1
  refine ⟨r n * (E + 5) * 2, fun N ↦ ?_⟩
  let p := N + 8 + 2 * n + 2 * d + m + r n * C + 2 * n * A
  have hp : 8 ≤ p := by unfold p; omega
  have hJ : 2 ≤ J := by unfold J; omega
  have hmono : Monotone r := fun _ _ h ↦
    Nat.mul_le_mul_left _ (Nat.pow_le_pow_right (by omega) h)
  have h6 (i) : 6 ≤ r i := by simpa [r] using hmono (Nat.zero_le i)
  let x (i : ℕ) := p ^ r i
  have hpx (i) : p ≤ x i := Nat.le_self_pow (by have := h6 i; omega) p
  have hx (i) : 2 * n + 2 ≤ x i := (show 2 * n + 2 ≤ p by unfold p; omega).trans (hpx i)
  have hx' (i) : 2 ≤ x i := (show 2 ≤ p by omega).trans (hpx i)
  have hn : Monotone x := fun _ _ h ↦ Nat.pow_le_pow_right (by omega) (hmono h)
  have step (i) : x (i + 1) = x i ^ J := by
    unfold x r
    rw [pow_succ J i, ← mul_assoc, pow_mul]
  let b (i : Fin n) := x i.val
  let w (i : Fin n) := b i ^ W
  let D (k : Fin n) := x (k.val - 1) ^ E
  let T := x n ^ (E + 5)
  have hlarge (i : Fin n) := exponential (m := m) (L := L) hp (h6 i.val)
    (by unfold p; omega)
    ((Nat.mul_le_mul_right C (hmono i.isLt.le)).trans (by unfold p; omega))
  refine ⟨p, by unfold p; omega, ⟨⟨b,w,D,T,?_,?_,?_,?_,?_,
    fun i ↦ (hlarge i).1, fun i ↦ (hlarge i).2, ?_,?_,?_,?_,?_,?_,?_,?_⟩⟩⟩
  · exact fun i ↦ pow_pos (lt_of_lt_of_le (by decide) (hx' i.val)) _
  · intro i j hij
    refine le_trans ?_ (hn (show i.val + 1 ≤ j.val from hij))
    rw [step]
    unfold b
    exact (show 2 * x i.val ≤ x i.val ^ 2 by nlinarith [hx' i.val]).trans
      (Nat.pow_le_pow_right (by have := hx' i.val; omega) hJ)
  · exact fun j ↦ hx' j.val
  · intro j
    by_cases hj : j.val = 0
    · have hempty : IsEmpty {i : Fin n // i < j} := ⟨by rintro ⟨i,hi⟩; omega⟩
      simp only [Finset.univ_eq_empty, Finset.sum_empty, add_zero]
      exact (show 1 ≤ 2 by decide).trans (hx' j.val)
    have hj' : b j = x (j.val - 1) ^ J := by rw [← step, Nat.sub_add_cancel (by omega)]
    rw [hj']
    exact slots _ (hx _) j w (fun i hi ↦ Nat.pow_le_pow_left (hn (by omega)) W) rfl
  · intro i
    have hd : 2 * d < b i := lt_of_lt_of_le (by unfold p; omega) (hpx i.val)
    have hbi := hx' i.val
    change 2 ≤ b i at hbi
    have hsq : 2 * d < b i ^ 2 := by nlinarith
    nlinarith [Nat.mul_lt_mul_of_pos_right hsq (show 0 < b i ^ 2 by positivity)]
  · exact fun i ↦ budget _ _ _ (hx' i.val) ((show m ≤ p by unfold p; omega).trans (hpx i.val))
  · exact pow_pos (lt_of_lt_of_le (by decide) (hx' n)) _
  · unfold T x
    rw [pow_mul p (r n * (E + 5)) 2, pow_mul p (r n) (E + 5), sq]
  · exact total b _ (hx n) (fun i ↦ hn i.isLt.le) E
  · exact fun k ↦ pow_pos (lt_of_lt_of_le (by decide) (hx' (k.val - 1))) _
  · intro k
    exact (Nat.pow_le_pow_left (hn (show k.val - 1 ≤ n by omega)) E).trans
      (Nat.pow_le_pow_right (by have := hx' n; omega) (by omega))
  · intro k
    refine ⟨x (k.val - 1) ^ (6 + 2 * L), fun i hi ↦ ?_, ball_power _ _ _ (hx _)⟩
    exact Nat.pow_le_pow_left (hn (by omega)) _
  · intro k i hki
    have hD : D k ≤ b i ^ E := Nat.pow_le_pow_left (hn (by omega)) _
    have hball : (1 + 2 * n * b i ^ (6 + 2 * L)) ^ n ≤ b i ^ E :=
      (Nat.pow_le_pow_right (by omega) (by omega : n ≤ 2 * n + 1)).trans (ball_power n L _ (hx _))
    have hA : 2 * n * A ≤ b i := le_trans (by unfold p; omega) (hpx i.val)
    calc
      _ ≤ b i ^ E * (n * (2 * (b i ^ E) ^ 2)) * A := by
        exact Nat.mul_le_mul_right A (Nat.mul_le_mul hball
          (Nat.mul_le_mul_left _ (Nat.mul_le_mul_left _ (Nat.pow_le_pow_left hD 2))))
      _ = (b i ^ E) ^ 3 * (2 * n * A) := by ring
      _ ≤ (b i ^ E) ^ 3 * b i := Nat.mul_le_mul_left _ hA
      _ = w i := by
        unfold w W
        rw [pow_succ (b i) (3 * E), mul_comm 3 E, pow_mul (b i) E 3]

end
end TopologyByExample.OpenProblems.Solutions.Bohr
