/-
Copyright (c) 2026 Evgenii Pavlov. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Evgenii Pavlov
-/
module

import Mathlib.Algebra.Field.ZMod
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Normed.Group.AddCircle
import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
import Mathlib.LinearAlgebra.Dimension.Finite
import Mathlib.LinearAlgebra.FiniteDimensional.Defs
import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Data.Nat.Choose.Central

/-!
# Consolidated module `TopologyByExample.Theorems.Consolidated.Bohr`

Consolidated from 14 open-problem solution module(s).

This file was consolidated by Antigravity (Google's AI model) working under the direction
of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: Bohr/Axis.lean
section _Consolidated_001

/-!
# Products with one exceptional axis

The hypotheses for the finite product construction in Section 3 of
*A Bohr recurrent set of integers with a finitely colorable distance graph*,
Hexagon 2612.01885v1 (Ryan Alweiss, submitting contributor).

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

/-- A product of finite cyclic groups with pairwise coprime orders is cyclic. -/
public theorem cyclic_pi {I : Type} [Finite I] (V : I → Type)
    [∀ i, AddCommGroup (V i)] [∀ i, Fintype (V i)] [∀ i, IsAddCyclic (V i)]
    (hp : Pairwise fun i j ↦ Nat.Coprime (Fintype.card (V i)) (Fintype.card (V j))) :
    IsAddCyclic ((i : I) → V i) := by
  classical
  let _ := Fintype.ofFinite I
  choose g hg using fun i ↦ IsAddCyclic.exists_generator (α := V i)
  apply isAddCyclic_of_addOrderOf_eq_card g
  refine Nat.dvd_antisymm (addOrderOf_dvd_natCard g) ?_
  rw [Nat.card_eq_fintype_card, Fintype.card_pi]
  apply Fintype.prod_dvd_of_isRelPrime (fun _ _ hij ↦ Nat.coprime_iff_isRelPrime.mp (hp hij))
  intro i
  rw [← Nat.card_eq_fintype_card, ← addOrderOf_eq_card_of_forall_mem_zmultiples (hg i)]
  exact addOrderOf_dvd_iff_nsmul_eq_zero.mpr (congrFun (addOrderOf_nsmul_eq_zero g) i)

/-- Each axis has recurrent steps. The auxiliary colour need only separate
edges whose common level is different from the axis of the step. -/
@[expose] public def AxisTests (n d : ℕ) (δ : ℝ) : Prop :=
  ∃ (V : Fin n → Type) (_ : ∀ i, AddCommGroup (V i)) (_ : ∀ i, Fintype (V i))
    (_ : ∀ i, IsAddCyclic (V i)) (B : ∀ i, Set (V i))
    (t : ((i : Fin n) → V i) → Fin n) (h : ((i : Fin n) → V i) → Fin 32),
    (∀ i, Odd (Fintype.card (V i))) ∧
    (Pairwise fun i j ↦ Nat.Coprime (Fintype.card (V i)) (Fintype.card (V j))) ∧
    (∀ i, ∀ χ : Fin d → V i →+ UnitAddCircle, ∃ s ∈ B i, ∀ l, ‖χ l s‖ < δ) ∧
    ∀ i, ∀ s ∈ B i, ∀ v : (j : Fin n) → V j,
      let w := v + Pi.single i s
      (t v).val ≤ (t w).val + 1 ∧ (t w).val ≤ (t v).val + 1 ∧
      (t v = t w → t v ≠ i → h v ≠ h w)

end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_001

-- Source: Bohr/Parameters.lean
section _Consolidated_002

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
    simpa only [Finset.sum_const, Finset.card_univ,
        Nat.nsmul_eq_mul] using Nat.mul_le_mul_right (2 * (x ^ W) ^ 2) hS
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
    simp only [Finset.prod_const, Finset.card_univ, Fintype.card_fin, Std.le_refl]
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

end _Consolidated_002

-- Source: Bohr/Quaternion.lean
section _Consolidated_003

/-!
# An elementary six-periodic coloring device

This module gives an alternative to Lemma 6 and Section 7 of
*A Bohr recurrent set of integers with a finitely colorable distance graph*,
submitted by Ryan Alweiss, Hexagon 2612.01885v1 (2026), AI-generated by
OpenAI Codex GPT-6.3 Astra Persistent. The preprint uses equivariant maps
to obtain a fixed local palette in Lemma 5. The group order there depends
on the number of layers. Here the order is always six and we use sixteen colors.

Represent a quaternion q as a pair (z,w) of complex numbers. Let U act by
(−z, ωw) for a primitive cube root ω. We give a polynomial U-equivariant map
from nonzero quaternions to themselves that admits a contraction through
nonzero quaternions. Equivariance is required only at the start of the contraction.

Send q to q (z, conj(w)²) q. For t between 0 and 1 interpolate the middle factor by
(z(1 − t + t(conj(w) − w)), conj(w)² + t |z|²).
For t < 1 the real part of the coefficient of z is positive. At t = 1 the
middle factor equals j q* k q* (−k), where q* is the quaternion conjugate.
Move each of j,k,−k linearly to 1. The result q q* q* q is positive real,
so one final deformation contracts it to 1.

For a label a and weight t, conjugate the time-t map by the a-th power of U.
At zero weight this is independent of the label, and at unit weight it is
independent of the input. Compose these steps for all layers. If at least
one weight is 1, increasing every active label by one applies U to the final
output. Color by the signs of four real coordinates. Equal colors give a
nonnegative dot product, whereas q and Uq have negative dot product.
Compactness allows small changes in weights without increasing the palette.

The explicit quaternion construction and the argument with composed steps were
developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Complex Function Set Topology TopologicalSpace
open scoped ComplexConjugate

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

abbrev Pair := ℂ × ℂ

def prodQ (x y : Pair) : Pair :=
  (x.1 * y.1 - x.2 * conj y.2, x.1 * y.2 + x.2 * conj y.1)

local infixl:70 " ⊙ " => prodQ

private theorem prodQ_assoc (x y z : Pair) : x ⊙ y ⊙ z = x ⊙ (y ⊙ z) := by
  ext <;> simp [prodQ] <;> ring

private def oneQ : Pair := (1, 0)
private def barQ (x : Pair) : Pair := (conj x.1, -x.2)
private def sizeQ (x : Pair) : ℝ := normSq x.1 + normSq x.2

private theorem positive {x : Pair} (hx : x ≠ 0) : 0 < sizeQ x := by
  unfold sizeQ
  by_cases h : x.1 = 0
  · have h' : x.2 ≠ 0 := fun e => hx (Prod.ext h e)
    simpa only [h, map_zero, zero_add, normSq_pos, ne_eq] using normSq_pos.mpr h'
  exact add_pos_of_pos_of_nonneg (normSq_pos.mpr h) (normSq_nonneg _)

private theorem bar_left (x : Pair) : barQ x ⊙ x = ((sizeQ x : ℂ), 0) := by
  apply Prod.ext <;> simp [barQ, sizeQ, prodQ, mul_conj, mul_comm]

private theorem bar_right (x : Pair) : x ⊙ barQ x = ((sizeQ x : ℂ), 0) := by
  apply Prod.ext <;> simp [barQ, sizeQ, prodQ, mul_conj, mul_comm]

private theorem prodQ_ne {x y : Pair} (hx : x ≠ 0) (hy : y ≠ 0) : x ⊙ y ≠ 0 := by
  intro e
  have h : barQ x ⊙ (x ⊙ y) = 0 := by rw [e]; simp only [prodQ, Prod.fst_zero, mul_zero,
      Prod.snd_zero, map_zero, sub_self, add_zero, Prod.mk_eq_zero, and_self]
  rw [← prodQ_assoc, bar_left] at h
  have ne := (positive hx).ne'
  apply hy
  simpa only [Prod.ext_iff, Prod.fst_zero, Prod.snd_zero, prodQ, zero_mul, sub_zero, add_zero,
      mul_eq_zero, ofReal_eq_zero, ne, false_or] using h

private theorem prodQ_cont : Continuous (fun p : Pair × Pair => p.1 ⊙ p.2) := by
  unfold prodQ
  fun_prop

private theorem mul_cont {X : Type} [TopologicalSpace X] {x y : X → Pair}
    (hx : Continuous x) (hy : Continuous y) : Continuous (fun t => x t ⊙ y t) :=
  prodQ_cont.comp (hx.prodMk hy)

private def A (q : Pair) (s : ℝ) : Pair :=
  (q.1 * (1 - s + s * (conj q.2 - q.2)), (conj q.2) ^ 2 + s * normSq q.1)

private def p (z : ℂ) (t : ℝ) : Pair := (t, (1 - t) * z)

private def B (q : Pair) (s : ℝ) : Pair :=
  p 1 s ⊙ barQ q ⊙ p I s ⊙ barQ q ⊙ p (-I) s

private theorem match_AB (q : Pair) : A q 1 = B q 0 := by
  apply Prod.ext <;> simp [A, B, p, barQ, prodQ, ← mul_conj] <;> ring_nf <;> simp [I_sq]
  ring


private theorem A_ne {q : Pair} (hq : q ≠ 0) {s : ℝ} (hs : s < 1) : A q s ≠ 0 := by
  intro h
  have h1 := congrArg Prod.fst h
  have h2 := congrArg Prod.snd h
  have hne : (1 - s + s * (conj q.2 - q.2) : ℂ) ≠ 0 := by
    intro he
    have hh := congrArg Complex.re he
    simp only [add_re, sub_re, one_re, ofReal_re, mul_re, conj_re, sub_self, mul_zero, ofReal_im,
        sub_im, conj_im, zero_mul, add_zero, zero_re] at hh
    linarith
  have he : q.1 = 0 := (mul_eq_zero.mp (show q.1 * _ = 0 from h1)).resolve_right hne
  apply hq
  apply Prod.ext he
  simpa only [Prod.snd_zero, A, he, zero_mul, map_zero, ofReal_zero, mul_zero, add_zero, ne_eq,
      OfNat.ofNat_ne_zero, not_false_eq_true, pow_eq_zero_iff, map_eq_zero] using h2

private theorem p_ne {z : ℂ} (hz : z ≠ 0) (s : ℝ) : p z s ≠ 0 := by
  intro h
  have hs : s = 0 := by simpa only [p, Prod.fst_zero, ofReal_eq_zero] using congrArg Prod.fst h
  exact hz (by simpa [p, hs] using congrArg Prod.snd h)

private theorem B_ne {q : Pair} (hq : q ≠ 0) (s : ℝ) : B q s ≠ 0 := by
  have hb : barQ q ≠ 0 := by simpa only [barQ, ne_eq, Prod.ext_iff, Prod.fst_zero, map_eq_zero,
      Prod.snd_zero, neg_eq_zero, not_and] using hq
  exact prodQ_ne (prodQ_ne (prodQ_ne (prodQ_ne (p_ne one_ne_zero _) hb)
    (p_ne I_ne_zero _)) hb) (p_ne (neg_ne_zero.mpr I_ne_zero) _)

private theorem B_one (q : Pair) : q ⊙ B q 1 ⊙ q = (((sizeQ q : ℂ) ^ 2), 0) := by
  have h (z : ℂ) : p z 1 = oneQ := by simp only [p, ofReal_one, sub_self, zero_mul, oneQ]
  have hl (x : Pair) : oneQ ⊙ x = x := by simp only [prodQ, oneQ, one_mul, zero_mul, sub_zero,
      add_zero, Prod.mk.eta]
  have hr (x : Pair) : x ⊙ oneQ = x := by simp only [prodQ, oneQ, mul_one, map_zero, mul_zero,
      sub_zero, map_one, zero_add, Prod.mk.eta]
  simp only [B, h, hl, hr, prodQ_assoc, bar_left]
  rw [← prodQ_assoc, bar_right]
  simp only [prodQ, map_zero, mul_zero, sub_zero, conj_ofReal, zero_mul, add_zero, pow_two]

private def middle (q : Pair) (s : ℝ) : Pair :=
  if s ≤ 1 then A q s else B q (s - 1)

def H (q : Pair) (t : ℝ) : Pair :=
  if 3 * t ≤ 2 then q ⊙ middle q (3 * t) ⊙ q
  else (((((3 - 3 * t) * sizeQ q) ^ 2 + (3 * t - 2) : ℝ) : ℂ), 0)

theorem H_ne {q : Pair} (hq : q ≠ 0) (t : ℝ) : H q t ≠ 0 := by
  unfold H
  split
  · apply prodQ_ne _ hq
    apply prodQ_ne hq
    unfold middle
    split
    · rename_i h
      rcases h.eq_or_lt with he | ht
      · rw [he, match_AB]; exact B_ne hq _
      · exact A_ne hq ht
    · exact B_ne hq _
  rename_i h
  have hpos : 0 < ((3 - 3 * t) * sizeQ q) ^ 2 + (3 * t - 2) :=
    add_pos_of_nonneg_of_pos (sq_nonneg _) (by linarith)
  intro e
  exact hpos.ne' (Complex.ofReal_eq_zero.mp (congrArg Prod.fst e))

theorem H_one (q : Pair) : H q 1 = (1, 0) := by
  norm_num [H]

private theorem middle_cont : Continuous (fun p : Pair × ℝ => middle p.1 p.2) := by
  apply Continuous.if_le
  · unfold A
    fun_prop
  · unfold B p barQ
    repeat' apply mul_cont
    all_goals fun_prop
  · exact continuous_snd
  · exact continuous_const
  · intro q h
    rw [show q.2 = 1 from h, sub_self, match_AB]

theorem H_cont : Continuous (fun p : Pair × ℝ => H p.1 p.2) := by
  apply Continuous.if_le
  · exact mul_cont (mul_cont continuous_fst (middle_cont.comp
      (continuous_fst.prodMk (continuous_const.mul continuous_snd)))) continuous_fst
  · unfold sizeQ
    fun_prop
  · fun_prop
  · exact continuous_const
  · intro q h
    change 3 * q.2 = 2 at h
    rw [h]
    norm_num [middle, B_one]

private def ω : ℂ := ⟨-1/2, Real.sqrt 3 / 2⟩

private theorem ω_sq : ω ^ 2 = conj ω := by
  apply Complex.ext <;> simp [ω, sq] <;>
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)]

private theorem ω_cube : ω ^ 3 = 1 := by
  rw [pow_succ, ω_sq]
  apply Complex.ext <;> simp [ω] <;>
    nlinarith [Real.sq_sqrt (show (0 : ℝ) ≤ 3 by norm_num)]

def turn (x : Pair) : Pair := (-x.1, ω * x.2)

theorem turn_cont : Continuous turn :=
  continuous_fst.neg.prodMk (continuous_const.mul continuous_snd)

theorem turn_six (x : Pair) : turn (turn (turn (turn (turn (turn x))))) = x := by
  have hw : ω ^ 6 = 1 := by rw [show 6 = 3 * 2 from rfl, pow_mul, ω_cube, one_pow]
  apply Prod.ext
  · simp only [turn, neg_neg]
  · change ω * (ω * (ω * (ω * (ω * (ω * x.2))))) = x.2
    linear_combination x.2 * hw

private theorem formula (q : Pair) : H q 0 =
    (q.1^3 - q.1 * (q.2 ^ 3 + (conj q.2) ^ 3) - q.2 * conj q.2 * conj q.1,
      q.1^2 * q.2 - q.2^4 + q.1 * conj q.1 * (conj q.2)^2 + q.2 * (conj q.1)^2) := by
  apply Prod.ext <;> norm_num [H, middle, prodQ, A] <;> ring

theorem H_turn_zero (q : Pair) : H (turn q) 0 = turn (H q 0) := by
  rw [formula, formula]
  apply Prod.ext <;> simp only [turn, map_mul, map_neg, mul_pow, ← ω_sq] <;>
    ring_nf <;> simp [show ω ^ 4 = ω by rw [show 4 = 3 + 1 from rfl, pow_succ, ω_cube, one_mul],
      show ω ^ 6 = 1 by rw [show 6 = 3 * 2 from rfl, pow_mul, ω_cube, one_pow], ω_cube]

abbrev Label := ZMod 6

def rotate (a : Label) : Pair → Pair := turn^[a.val]

private theorem rotate_add (a : Label) (x : Pair) : rotate (a+1) x = turn (rotate a x) := by
  fin_cases a
  · rfl
  · rfl
  · rfl
  · rfl
  · rfl
  · exact (turn_six _).symm

private theorem rotate_cancel (a : Label) (x : Pair) : rotate a (rotate (-a) x) = x := by
  fin_cases a
  · rfl
  all_goals exact turn_six _

private theorem rotate_pre (a : Label) (x : Pair) :
    rotate (-(a+1)) (turn x) = rotate (-a) x := by
  fin_cases a
  · exact turn_six _
  all_goals rfl

private theorem H_rotate_zero (a : Label) (x : Pair) :
    H (rotate a x) 0 = rotate a (H x 0) := by
  unfold rotate
  exact (show Semiconj (fun y => H y 0) turn turn from H_turn_zero).iterate_right a.val x

private theorem rotate_ne (a : Label) {x : Pair} (hx : x ≠ 0) : rotate a x ≠ 0 := by
  have he (n : ℕ) : turn^[n] 0 = 0 := by
    induction n with
    | zero => rfl
    | succ n ih => rw [Function.iterate_succ_apply', ih]; simp only [turn, Prod.fst_zero, neg_zero,
        Prod.snd_zero, mul_zero, Prod.mk_eq_zero, and_self]
  intro h
  apply hx
  have e := rotate_cancel (-a) x
  rw [neg_neg, h] at e
  exact e.symm.trans (he _)

def step (a : Label) (x : Pair) (t : ℝ) := rotate a (H (rotate (-a) x) t)

theorem step_ne (a : Label) {x : Pair} (hx : x ≠ 0) (t : ℝ) : step a x t ≠ 0 :=
  rotate_ne _ (H_ne (rotate_ne _ hx) _)

theorem step_cont (a : Label) : Continuous (fun p : Pair × ℝ => step a p.1 p.2) :=
  (turn_cont.iterate a.val).comp (H_cont.comp
    (((turn_cont.iterate (-a).val).comp continuous_fst).prodMk continuous_snd))

theorem step_one (a : Label) (x : Pair) : step a x 1 = rotate a (1, 0) := by
  rw [step, H_one]

theorem step_zero (a : Label) (x : Pair) : step a x 0 = H x 0 := by
  rw [step, H_rotate_zero, rotate_cancel]

theorem step_succ (a : Label) (x : Pair) (t : ℝ) :
    step (a+1) (turn x) t = turn (step a x t) := by
  rw [step, rotate_add, rotate_pre]
  rfl

private def dot (x y : Pair) : ℝ :=
  x.1.re * y.1.re + x.1.im * y.1.im + x.2.re * y.2.re + x.2.im * y.2.im

private theorem dot_turn {x : Pair} (hx : x ≠ 0) : dot x (turn x) < 0 := by
  have he : dot x (turn x) = -normSq x.1 - normSq x.2 / 2 := by
    simp only [dot, turn, ω, neg_re, mul_neg, neg_im, mul_re, mul_im, normSq_apply, neg_add_rev]
    ring
  rw [he]
  have hp := positive hx
  unfold sizeQ at hp
  linarith [normSq_nonneg x.1]

abbrev Shade := Bool × Bool × Bool × Bool

private def shade (x : Pair) : Shade :=
  (decide (0 ≤ x.1.re), decide (0 ≤ x.1.im), decide (0 ≤ x.2.re), decide (0 ≤ x.2.im))

private theorem shade_dot {x y : Pair} (h : shade x = shade y) : 0 ≤ dot x y := by
  have aux {a b : ℝ} (e : 0 ≤ a ↔ 0 ≤ b) : 0 ≤ a * b := by
    by_cases ha : 0 ≤ a
    · exact mul_nonneg ha (e.mp ha)
    · exact mul_nonneg_of_nonpos_of_nonpos (le_of_not_ge ha) (le_of_not_ge (mt e.mpr ha))
  simp only [shade, Prod.mk.injEq, decide_eq_decide] at h
  exact add_nonneg (add_nonneg (add_nonneg (aux h.1) (aux h.2.1))
    (aux h.2.2.1)) (aux h.2.2.2)

section Layers

variable {n : ℕ}
private abbrev Weights (n : ℕ) := Fin n → ℝ
private abbrev Labels (n : ℕ) := Fin n → Label

private def combine (a : Labels n) (x : Weights n) : List (Fin n) → Pair
  | [] => (1, 0)
  | i :: l => step (a i) (combine a x l) (x i)

private theorem combine_ne (a : Labels n) (x : Weights n) (l : List (Fin n)) :
    combine a x l ≠ 0 := by
  induction l with
  | nil => simp only [combine, ne_eq, Prod.mk_eq_zero, one_ne_zero, and_true, not_false_eq_true]
  | cons _ _ ih => exact step_ne _ ih _

private theorem combine_cont (a : Labels n) (l : List (Fin n)) :
    Continuous (fun x => combine a x l) := by
  induction l with
  | nil => exact continuous_const
  | cons i _ ih => exact (step_cont _).comp (ih.prodMk (continuous_apply i))

private theorem combine_turn (a b : Labels n) (x : Weights n)
    (h : ∀ i, x i ≠ 0 → b i = a i + 1) (l : List (Fin n))
    (h1 : ∃ i ∈ l, x i = 1) : combine b x l = turn (combine a x l) := by
  induction l with
  | nil => simp only [List.not_mem_nil, false_and, exists_false] at h1
  | cons i l ih =>
    simp only [combine]
    by_cases hi : x i = 1
    · rw [hi, step_one, step_one, h i (by simp [hi]), rotate_add]
    have h1' : ∃ j ∈ l, x j = 1 := by
      obtain ⟨j, hj, he⟩ := h1
      exact ⟨j, (List.mem_cons.mp hj).resolve_left (by rintro rfl; contradiction), he⟩
    rw [ih h1']
    by_cases hz : x i = 0
    · rw [hz, step_zero, step_zero, H_turn_zero]
    rw [h i hz, step_succ]

private def assignment (a : Labels n) (x : Weights n) : Pair :=
  combine a x (List.finRange n)

private def bad (a b : Labels n) : Set (Weights n × Weights n) :=
  {p | (∃ i, p.1 i = 1) ∧
    (∀ i, p.1 i = 0 ∨ p.2 i = 0 ∨ b i = a i + 1) ∧
    0 ≤ dot (assignment a p.1) (assignment b p.2)}

private theorem bad_closed (a b : Labels n) : IsClosed (bad a b) := by
  unfold bad
  simp only [Set.ofPred_and, Set.ofPred_exists, Set.ofPred_forall, Set.ofPred_or]
  have h1 : Continuous (assignment a) := combine_cont a _
  have h2 : Continuous (assignment b) := combine_cont b _
  refine IsClosed.inter (isClosed_iUnion_of_finite fun i =>
    isClosed_eq ((continuous_apply i).comp continuous_fst) continuous_const) ?_
  refine IsClosed.inter (isClosed_iInter fun i => ?_) (isClosed_le continuous_const ?_)
  · refine IsClosed.union (isClosed_eq ((continuous_apply i).comp continuous_fst)
      continuous_const) (IsClosed.union (isClosed_eq ((continuous_apply i).comp continuous_snd)
        continuous_const) ?_)
    by_cases h : b i = a i + 1 <;> simp [h]
  unfold dot
  fun_prop

private theorem bad_off_diagonal (a b : Labels n) (x : Weights n) : (x,x) ∉ bad a b := by
  rintro ⟨⟨i, hi⟩, h, hp⟩
  have hs : ∀ j, x j ≠ 0 → b j = a j + 1 :=
    fun j hj => ((h j).resolve_left hj).resolve_left hj
  have he : assignment b x = turn (assignment a x) :=
    combine_turn a b x hs _ ⟨i, List.mem_finRange _, hi⟩
  change 0 ≤ dot (assignment a x) (assignment b x) at hp
  rw [he] at hp
  exact (dot_turn (combine_ne a x _)).not_ge hp

/-- Six periodic height labels and slowly varying weights give sixteen colors,
independently of how many layers are used. -/
public theorem layer_colors (n : ℕ) :
    ∃ ε : ℝ, 0 < ε ∧
      ∃ c : (Fin n → ZMod 6) → (Fin n → ℝ) → Bool × Bool × Bool × Bool,
        ∀ a b x y, (∀ i, x i ∈ Icc (0 : ℝ) 1) → (∀ i, y i ∈ Icc (0 : ℝ) 1) →
          (∃ i, x i = 1) →
          (∀ i, x i = 0 ∨ y i = 0 ∨ b i = a i + 1) →
          (∀ i, |x i - y i| < ε) → c a x ≠ c b y := by
  let K := Set.univ.pi fun _ : Fin n => Icc (0 : ℝ) 1
  have hk : IsCompact K := isCompact_univ_pi fun _ => isCompact_Icc
  let B := (K ×ˢ K) ∩ ⋃ a : Labels n, ⋃ b : Labels n, bad a b
  have hb : IsCompact B := (hk.prod hk).inter_right
    (isClosed_iUnion_of_finite fun a => isClosed_iUnion_of_finite fun b => bad_closed a b)
  let D := (fun p : Weights n × Weights n => dist p.1 p.2) '' B
  have hd : IsClosed D := (hb.image (continuous_fst.dist continuous_snd)).isClosed
  have h0 : 0 ∉ D := by
    rintro ⟨⟨x,y⟩, ⟨_, h⟩, he⟩
    have he' : x = y := dist_eq_zero.mp he
    subst y
    obtain ⟨a,b,hb⟩ := mem_iUnion₂.mp h
    exact bad_off_diagonal a b x hb
  obtain ⟨ε, hε, he⟩ := Metric.mem_nhds_iff.mp (hd.isOpen_compl.mem_nhds h0)
  refine ⟨ε, hε, fun a x => shade (assignment a x), ?_⟩
  intro a b x y hx hy h1 hl hab hcol
  have hl' : dist x y < ε := (dist_pi_lt_iff hε).mpr fun i => by
    rw [Real.dist_eq]; exact hab i
  apply he (show dist x y ∈ Metric.ball 0 ε by simpa using hl')
  exact ⟨(x,y), ⟨⟨fun i _ => hx i, fun i _ => hy i⟩,
    mem_iUnion₂.mpr ⟨a,b,h1,hl,shade_dot hcol⟩⟩, rfl⟩

end Layers
end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_003

-- Source: Bohr/Radix.lean
section _Consolidated_004

/-!
# Combining finite colourings without carries

This adapts the proof of Theorem 1 from Proposition 3 in Section 2 of
*A Bohr recurrent set of integers with a finitely colorable distance graph*,
Hexagon 2612.01885v1 (Ryan Alweiss, submitting contributor).

Start with period two. Use two charts offset by half the period, which
stay compatible when the period is multiplied by an odd number. For
each forbidden shift at least one chart separates the two integers
without crossing a period boundary. Appending a new digit preserves
this invariant because that digit depends only on the period quotient.
An ultrafilter limit gives the colouring on all levels simultaneously.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

open Filter

private theorem same_block {m x s r t : ℤ} (hm : 0 < m) (he : x = r + m * t)
    (hr : 0 ≤ r) (hr' : r < m) (hs : 0 ≤ r + s) (hs' : r + s < m) :
    (x + s) / m = x / m := by
  rw [he, add_right_comm, Int.add_mul_ediv_left _ _ hm.ne',
    Int.add_mul_ediv_left _ _ hm.ne', Int.ediv_eq_zero_of_lt hr hr',
    Int.ediv_eq_zero_of_lt hs hs']

private theorem two_charts {p s : ℤ} (hp : 0 < p) (hs : |s| ≤ p) (x : ℤ) :
    (x + s) / (2 * p) = x / (2 * p) ∨
    (x + p + s) / (2 * p) = (x + p) / (2 * p) := by
  let r := x % (2 * p)
  let t := x / (2 * p)
  have hm : 0 < 2 * p := by omega
  have hr : 0 ≤ r := Int.emod_nonneg x hm.ne'
  have hr' : r < 2 * p := Int.emod_lt_of_pos x hm
  have he : x = r + 2 * p * t := by rw [mul_comm (2 * p) t]; exact (Int.emod_add_ediv_mul _ _).symm
  rw [abs_le] at hs
  by_cases h : r + s < 0
  · right
    exact same_block (r := r + p) (t := t) hm (by omega) (by omega)
      (by omega) (by omega) (by omega)
  by_cases h' : r + s < 2 * p
  · exact Or.inl (same_block hm he hr hr' (by omega) h')
  right
  exact same_block (r := r - p) (t := t + 1) hm (by rw [he]; ring)
    (by omega) (by omega) (by omega) (by omega)

private structure Stage (k : ℕ) where
  p : ℤ
  pos : 0 < p
  left : ℤ → ZMod k
  right : ℤ → ZMod k

namespace Stage

variable {k : ℕ}

private def separates (u : Stage k) (s : ℤ) : Prop :=
  ∀ x, ((x + s) / (2 * u.p) = x / (2 * u.p) ∧ u.left (x + s) ≠ u.left x) ∨
    ((x + u.p + s) / (2 * u.p) = (x + u.p) / (2 * u.p) ∧ u.right (x + s) ≠ u.right x)

private def extend (u : Stage k) (q : ℤ) (hq : 0 < q) (c : ℤ → ZMod k) : Stage k where
  p := u.p * q
  pos := mul_pos u.pos hq
  left x := u.left x + c (x / (2 * u.p))
  right x := u.right x + c ((x + u.p) / (2 * u.p))

private theorem larger {p x y q : ℤ} (hp : 0 < p) (h : x / (2 * p) = y / (2 * p)) :
    x / (2 * (p * q)) = y / (2 * (p * q)) := by
  rw [← mul_assoc, ← Int.ediv_ediv_of_nonneg (by omega : 0 ≤ 2 * p),
    ← Int.ediv_ediv_of_nonneg (by omega : 0 ≤ 2 * p), h]

private theorem preserve (u : Stage k) {q : ℤ} (hq : 0 < q) (ho : Odd q)
    (c : ℤ → ZMod k) {s : ℤ} (hs : u.separates s) :
    (u.extend q hq c).separates s := by
  intro x
  rcases hs x with ⟨h,e⟩ | ⟨h,e⟩
  · exact Or.inl ⟨larger u.pos h, by simpa only [extend, h, ne_eq, add_left_inj] using e⟩
  right
  refine ⟨larger u.pos ?_, ?_⟩
  · obtain ⟨t,ht⟩ := ho
    have h1 : u.p * q = u.p + 2 * u.p * t := by rw [ht]; ring
    have hp : 2 * u.p ≠ 0 := (mul_pos (by decide) u.pos).ne'
    change (x + u.p * q + s) / (2 * u.p) = (x + u.p * q) / (2 * u.p)
    rw [h1, ← add_assoc, add_right_comm, Int.add_mul_ediv_left _ _ hp,
      Int.add_mul_ediv_left _ _ hp, h]
  · simpa only [extend, add_right_comm x s u.p, h, ne_eq, add_left_inj] using e

private def periodic (u : Stage k) : Prop :=
  ∀ x t, u.left (x + 2 * u.p * t) = u.left x ∧ u.right (x + 2 * u.p * t) = u.right x

private theorem periodic_extend (u : Stage k) (hu : u.periodic) {q : ℤ}
    (hq : 0 < q) (c : ℤ → ZMod k) (hc : ∀ x t, c (x + q * t) = c x) :
    (u.extend q hq c).periodic := by
  intro x t
  have hp : 2 * u.p ≠ 0 := (mul_pos (by decide) u.pos).ne'
  have he : 2 * (u.p * q) * t = 2 * u.p * (q * t) := by ring
  obtain ⟨hl,hr⟩ := hu x (q * t)
  simp only [extend, he, hl, hr, add_right_comm x (2 * u.p * (q * t)) u.p,
    Int.add_mul_ediv_left _ _ hp, hc, and_self]

private theorem new_shift (u : Stage k) (hu : u.periodic) {q : ℤ} (hq : 0 < q)
    (c : ℤ → ZMod k) {a : ℤ} (ha : 2 * |a| ≤ q) (hc : ∀ x, c (x + a) ≠ c x) :
    (u.extend q hq c).separates (2 * u.p * a) := by
  have hp : 2 * u.p ≠ 0 := (mul_pos (by decide) u.pos).ne'
  have hs : |2 * u.p * a| ≤ u.p * q := by
    rw [abs_mul, abs_of_pos (mul_pos (by decide) u.pos), mul_comm 2, mul_assoc]
    exact mul_le_mul_of_nonneg_left ha u.pos.le
  intro x
  obtain ⟨hl, hr⟩ := hu x a
  rcases two_charts (mul_pos u.pos hq) hs x with h | h
  · left
    refine ⟨h, ?_⟩
    simpa [extend, hl, Int.add_mul_ediv_left _ _ hp] using hc (x / (2 * u.p))
  · right
    refine ⟨h, ?_⟩
    simpa [extend, hr, add_right_comm x (2 * u.p * a) u.p, Int.add_mul_ediv_left _ _ hp]
      using hc ((x + u.p) / (2 * u.p))

end Stage

/-- At level n, require a set of shifts satisfying R n. The hypothesis gives a new
digit for any previous period m. The number of colours k is fixed throughout. -/
public theorem assemble {k : ℕ} [NeZero k] (R : ℕ → Set ℤ → Prop)
    (h : ∀ n (m : ℤ), 0 < m → ∃ q : ℤ, 0 < q ∧ Odd q ∧
      ∃ (c : ℤ → ZMod k) (D : Set ℤ), R n D ∧ (∀ x t, c (x + q * t) = c x) ∧
        ∀ s ∈ D, ∃ a, s = m * a ∧ 2 * |a| ≤ q ∧ ∀ x, c (x + a) ≠ c x) :
    ∃ f : ℤ → ZMod k × ZMod k, ∀ n, ∃ D, R n D ∧ ∀ s ∈ D, ∀ x, f (x + s) ≠ f x := by
  let S := {u : Stage k // u.periodic}
  have step (n : ℕ) (u : S) :
      ∃ v : S, (∀ s, u.val.separates s → v.val.separates s) ∧
        ∃ D, R n D ∧ ∀ s ∈ D, v.val.separates s := by
    obtain ⟨q,hq,ho,c,D,hd,hc,hs⟩ := h n (2 * u.val.p) (mul_pos (by decide) u.val.pos)
    refine ⟨⟨_, u.val.periodic_extend u.property hq c hc⟩,
      fun _ ↦ u.val.preserve hq ho c, D, hd, ?_⟩
    intro s hsd
    obtain ⟨a,rfl,ha,he⟩ := hs s hsd
    exact u.val.new_shift u.property hq c ha he
  choose next hnext using step
  let start : S := ⟨⟨1, by decide, fun _ ↦ 0, fun _ ↦ 0⟩, fun _ _ ↦ ⟨rfl,rfl⟩⟩
  let u : ℕ → S := Nat.rec start next
  let b (x : ℤ) (n : ℕ) := ((u n).val.left x, (u n).val.right x)
  let p : Ultrafilter ℕ := Ultrafilter.of atTop
  have hex (x : ℤ) : ∃ v, ∀ᶠ n in p, b x n = v :=
    Ultrafilter.eventually_exists_iff.mp (Eventually.of_forall fun _ ↦ ⟨_, rfl⟩)
  choose f hf using hex
  refine ⟨f, fun n ↦ ?_⟩
  obtain ⟨D,hd,hs⟩ := (hnext n (u n)).2
  refine ⟨D, hd, fun s hsd x hx ↦ ?_⟩
  have he (j : ℕ) (hj : n + 1 ≤ j) : (u j).val.separates s := by
    induction j, hj using Nat.le_induction with
    | base => exact hs s hsd
    | succ j _ ih => exact (hnext j (u j)).1 s ih
  have hn : ∀ᶠ j in p, n + 1 ≤ j :=
    (eventually_ge_atTop _).filter_mono (Ultrafilter.of_le atTop)
  obtain ⟨j,hj,h₁,h₂⟩ := (hn.and ((hf (x + s)).and (hf x))).exists
  have eq : b (x + s) j = b x j := h₁.trans (hx.trans h₂.symm)
  rcases he j hj x with ⟨_, hne⟩ | ⟨_, hne⟩
  · exact hne (congrArg Prod.fst eq)
  · exact hne (congrArg Prod.snd eq)

end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_004

-- Source: Bohr/Torus.lean
section _Consolidated_005

/-!
# Sparse approximation in the torus

This is a geometric alternative to the Fourier minorant argument in §5.1
of *A Bohr recurrent set of integers with a finitely colorable distance
graph*, submitted by Ryan Alweiss, Hexagon 2612.01885v1 (2026), AI-generated
by OpenAI Codex GPT-6.3 Astra Persistent.

For a homomorphism from a finite product to the d-torus, a bounded number
of coordinate groups already approximates the whole image. To see this,
take one coordinate per occupied cell of a fine finite mesh of all
single-coordinate images. Let H be the sum of the chosen coordinate images.

For a single-coordinate image x, each multiple n x is within ε of H. Lift
the difference to a vector uₙ of norm at most ε. Then uₙ + u₁ − uₙ₊₁ maps
into H and has norm at most 3ε. Summing to the finite order of x shows that
u₁ belongs to the real span of short vectors mapping into H. Hence modulo H
all sums of such x lift to this same span. Express a lift in a basis of at
most d short vectors, then round the coefficients to integers. This gives a
point of H at distance at most 3d ε.

This argument was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Function Set Topology BigOperators
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

/-- A finite power of the additive circle with the sup norm. -/
public abbrev Tor (d : ℕ) := Fin d → UnitAddCircle
private abbrev Vec (d : ℕ) := Fin d → ℝ
variable {d : ℕ}

private def red : Vec d →+ Tor d := AddMonoidHom.pi fun i =>
  (QuotientAddGroup.mk' (AddSubgroup.zmultiples (1:ℝ))).comp (Pi.evalAddMonoidHom _ i)

private theorem red_norm (x : Vec d) : ‖red x‖ ≤ ‖x‖ := by
  apply (pi_norm_le_iff_of_nonneg (norm_nonneg _)).mpr
  intro i
  apply le_trans _ (norm_le_pi_norm x i)
  change ‖(x i : UnitAddCircle)‖ ≤ ‖x i‖
  rw [UnitAddCircle.norm_eq, Real.norm_eq_abs]
  simpa only [Int.cast_zero, sub_zero] using round_le (x i) 0

private theorem red_lift (x : Tor d) : ∃ v : Vec d, red v = x ∧ ‖v‖ ≤ ‖x‖ := by
  have hv (i : Fin d) : ∃ t : ℝ, (t : UnitAddCircle) = x i ∧ |t| = ‖x i‖ := by
    obtain ⟨t, ht⟩ := QuotientAddGroup.mk'_surjective (AddSubgroup.zmultiples (1:ℝ)) (x i)
    change (t : UnitAddCircle) = x i at ht
    refine ⟨t - round t, ?_, by rw [← ht, UnitAddCircle.norm_eq]⟩
    have hz : ((round t : ℝ) : UnitAddCircle) = 0 :=
      (AddCircle.coe_eq_zero_iff _).mpr ⟨round t, by simp only [zsmul_eq_mul, mul_one]⟩
    rw [AddCircle.coe_sub, hz, sub_zero, ht]
  choose v hv1 hv2 using hv
  exact ⟨v, funext hv1, (pi_norm_le_iff_of_nonneg (norm_nonneg x)).mpr fun i => by
    rw [Real.norm_eq_abs, hv2]; exact norm_le_pi_norm x i⟩

private def lattice (H : AddSubgroup (Tor d)) (ε : ℝ) : Set (Vec d) :=
  {v | red v ∈ H ∧ ‖v‖ ≤ 3*ε}

private theorem rounding (H : AddSubgroup (Tor d)) {ε : ℝ} (he : 0 < ε) (v : Vec d)
    (hv : v ∈ Submodule.span ℝ (lattice H ε)) :
    ∃ u : Vec d, red u ∈ H ∧ ‖v-u‖ ≤ d * (3*ε) := by
  classical
  obtain ⟨B, hs, heq, hi⟩ := exists_linearIndependent ℝ (lattice H ε)
  have hf := hi.finite
  let _ := Fintype.ofFinite B
  have hcard : Fintype.card B ≤ d := by simpa only [Vec, fintypeCard_eq_ncard,
      Module.finrank_fintype_fun_eq_card, Fintype.card_fin] using hi.fintype_card_le_finrank
  rw [← heq] at hv
  obtain ⟨f, h⟩ := Submodule.mem_span_iff_of_fintype.mp hv
  let u := ∑ b : B, round (f b) • b.val
  refine ⟨u, ?_, ?_⟩
  · unfold u
    rw [map_sum]
    exact H.sum_mem (fun b _ => by rw [map_zsmul]; exact H.zsmul_mem (hs b.property).1 _)
  unfold u
  rw [← h, ← Finset.sum_sub_distrib]
  refine (norm_sum_le _ _).trans ?_
  have hbound (b : B) : ‖f b • b.val - round (f b) • b.val‖ ≤ 3*ε := by
    rw [← Int.cast_smul_eq_zsmul ℝ, ← sub_smul, norm_smul, Real.norm_eq_abs]
    exact (mul_le_of_le_one_left (norm_nonneg _)
      ((abs_sub_round _).trans (by norm_num))).trans (hs b.property).2
  exact (Finset.sum_le_sum (fun b _ => hbound b)).trans (by
    simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast hcard) (by positivity))

private theorem span_small (H : AddSubgroup (Tor d)) {ε : ℝ} (he : 0 < ε) (x : Tor d)
    (hx : IsOfFinAddOrder x) (h : ∀ n : ℕ, ∃ a ∈ H, ‖n • x - a‖ ≤ ε) :
    ∃ v ∈ Submodule.span ℝ (lattice H ε), x - red v ∈ H := by
  choose a ha ha' using h
  choose u hu hu' using fun n => red_lift (n • x - a n)
  have ub (n : ℕ) : ‖u n‖ ≤ ε := (hu' n).trans (ha' n)
  let P := Submodule.span ℝ (lattice H ε)
  have small (v : Vec d) (hv : red v ∈ H) (h' : ‖v‖ ≤ 3 * ε) : v ∈ P :=
    Submodule.subset_span (show v ∈ lattice H ε from ⟨hv,h'⟩)
  have step (m : ℕ) : u m + u 1 - u (m+1) ∈ P := by
    apply small
    · rw [map_sub, map_add, hu, hu, hu, add_smul]
      convert H.sub_mem (ha (m+1)) (H.add_mem (ha m) (ha 1)) using 1
      abel
    · exact (norm_sub_le _ _).trans (by
        linarith [ub m, ub 1, ub (m+1), norm_add_le (u m) (u 1)])
  have all (m : ℕ) : m • u 1 - u m ∈ P := by
    induction m with
    | zero =>
      simp only [zero_smul, zero_sub]
      apply P.neg_mem
      apply small
      · rw [hu, zero_smul, zero_sub]
        exact H.neg_mem (ha _)
      · linarith [ub 0]
    | succ m ih =>
      convert P.add_mem ih (step m) using 1
      rw [succ_nsmul]
      abel
  obtain ⟨m, hm, hm'⟩ := hx.exists_nsmul_eq_zero
  have hm'' : u m ∈ P := by
    apply small
    · rw [hu, hm', zero_sub]
      exact H.neg_mem (ha m)
    · linarith [ub m]
  have hp : (m : ℝ) • u 1 ∈ P := by
    rw [Nat.cast_smul_eq_nsmul]
    simpa only [nsmul_eq_mul, sub_add_cancel] using P.add_mem (all m) hm''
  refine ⟨u 1, ?_, ?_⟩
  · have hn : (m : ℝ) ≠ 0 := by positivity
    simpa only [smul_smul, ne_eq, hn, not_false_eq_true, inv_mul_cancel₀,
        one_smul] using P.smul_mem (m : ℝ)⁻¹ hp
  · rw [hu, one_smul, sub_sub_cancel]
    exact ha _

/-- A finite palette separating torus points up to a prescribed accuracy. -/
public theorem mesh (d : ℕ) {ε : ℝ} (he : 0 < ε) :
    ∃ (L : ℕ) (c : Tor d → Fin L), ∀ x y, c x = c y → ‖x-y‖ < ε := by
  classical
  obtain ⟨S, _, hs, hS⟩ := (isCompact_univ (X := Tor d)).finite_cover_balls (half_pos he)
  let _ := hs.fintype
  have h (x : Tor d) : ∃ a : S, dist x a.val < ε/2 := by
    obtain ⟨z,hz,h⟩ := mem_iUnion₂.mp (hS (mem_univ x))
    exact ⟨⟨z,hz⟩, h⟩
  choose c hc using h
  refine ⟨Fintype.card S, (Fintype.equivFin S) ∘ c, fun x y hxy => ?_⟩
  have h' : c x = c y := (Fintype.equivFin S).injective hxy
  rw [← dist_eq_norm]
  have hx := hc x
  rw [h'] at hx
  exact (dist_triangle_right x y (c y).val).trans_lt (by linarith [hc y])

section Product

variable {ι : Type} [Fintype ι] {A : ι → Type} [∀ i, AddCommGroup (A i)]

private def Supported (A : ι → Type) [∀ i, AddCommGroup (A i)]
    (F : Finset ι) : AddSubgroup ((i : ι) → A i) where
  carrier := {x | ∀ i ∉ F, x i = 0}
  zero_mem' := fun _ _ => rfl
  add_mem' := by
    intro x y hx hy i hi
    rw [Pi.add_apply, hx i hi, hy i hi, add_zero]
  neg_mem' := by
    intro x hx i hi
    rw [Pi.neg_apply, hx i hi, neg_zero]

omit [Fintype ι] in
private theorem add_axes [Finite ι] [∀ i, Finite (A i)] [DecidableEq ι]
    (χ : ((i : ι) → A i) →+ Tor d) {ε : ℝ} (he : 0 < ε)
    (H : AddSubgroup (Tor d))
    (h : ∀ i (a : A i), ∃ u ∈ H, ‖χ (Pi.single i a) - u‖ ≤ ε)
    (x : (i : ι) → A i) : ∃ w ∈ H, ‖χ x - w‖ ≤ d * (3*ε) := by
  let _ := Fintype.ofFinite ι
  have aux (i : ι) : ∃ v ∈ Submodule.span ℝ (lattice H ε),
      χ (Pi.single i (x i)) - red v ∈ H := by
    let ψ := χ.comp (AddMonoidHom.single A i)
    apply span_small H he
    · obtain ⟨n, hn, he⟩ := (isOfFinAddOrder_of_finite (x i)).exists_nsmul_eq_zero
      refine isOfFinAddOrder_iff_nsmul_eq_zero.mpr ⟨n, hn, ?_⟩
      change n • ψ (x i) = 0
      rw [← map_nsmul, he, map_zero]
    intro n
    change ∃ u ∈ H, ‖n • ψ (x i) - u‖ ≤ ε
    rw [← map_nsmul]
    exact h i _
  choose v hv h' using aux
  obtain ⟨u, hu, hbound⟩ := rounding H he (∑ i, v i) (Submodule.sum_mem _ fun i _ => hv i)
  have hm : χ x - red (∑ i, v i) ∈ H := by
    have hm := H.sum_mem (t := Finset.univ) (fun i _ => h' i)
    rwa [Finset.sum_sub_distrib, ← map_sum, ← map_sum, Finset.univ_sum_single] at hm
  refine ⟨_, H.add_mem hm hu, ?_⟩
  rw [← sub_sub, sub_sub_cancel, ← map_sub]
  exact (red_norm _).trans hbound

/-- A bounded number of coordinate subgroups already approximates the entire image.
The bound depends only on the dimension and the tolerance. -/
public theorem sparse (d : ℕ) {δ : ℝ} (hδ : 0 < δ) :
    ∃ L : ℕ, ∀ {ι : Type} [Fintype ι] {A : ι → Type} [∀ i, AddCommGroup (A i)]
      [∀ i, Finite (A i)] (χ : ((i : ι) → A i) →+ Tor d),
      ∃ F : Finset ι, F.card ≤ L ∧ ∀ x, ∃ y, (∀ i ∉ F, y i = 0) ∧ ‖χ x - χ y‖ < δ := by
  classical
  let ε := δ / (3 * d + 1)
  have he : 0 < ε := by unfold ε; positivity
  obtain ⟨L, c, hc⟩ := mesh d he
  refine ⟨L, fun {ι} _ {A} _ _ χ => ?_⟩
  cases isEmpty_or_nonempty ι with
  | inl h =>
    exact ⟨∅, by simp, fun x => ⟨x, fun i _ => isEmptyElim i, by simpa using hδ⟩⟩
  | inr hi =>
    obtain ⟨j⟩ := hi
    have choose_color (t : Fin L) : ∃ i : ι, ∃ a : A i,
        (∃ k, ∃ v : A k, c (χ (Pi.single k v)) = t) → c (χ (Pi.single i a)) = t := by
      by_cases h : ∃ k, ∃ v : A k, c (χ (Pi.single k v)) = t
      · obtain ⟨i, a, he⟩ := h
        exact ⟨i, a, fun _ => he⟩
      · exact ⟨j, 0, fun hh => (h hh).elim⟩
    choose i a ha using choose_color
    let F := Finset.univ.image i
    let H := (Supported A F).map χ
    refine ⟨F, Finset.card_image_le.trans (by simp), fun x => ?_⟩
    have h (k : ι) (b : A k) : ∃ u ∈ H, ‖χ (Pi.single k b) - u‖ ≤ ε := by
      let t := c (χ (Pi.single k b))
      refine ⟨χ (Pi.single (i t) (a t)), ⟨_, ?_, rfl⟩, (hc _ _ (ha t ⟨k, b, rfl⟩).symm).le⟩
      intro v hv
      exact Pi.single_eq_of_ne (by
        rintro rfl
        exact hv (Finset.mem_image_of_mem _ (Finset.mem_univ _))) _
    obtain ⟨w, ⟨y, hy, rfl⟩, hw⟩ := add_axes χ he H h x
    refine ⟨y, hy, hw.trans_lt ?_⟩
    have hm : ε * (3 * d + 1) = δ := div_mul_cancel₀ _ (by positivity)
    nlinarith

end Product
end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_005

-- Source: Bohr/Layers.lean
section _Consolidated_006

/-!
# Uniform local coloring by ball growth

We adapt the proof of Lemma 5 of *A Bohr recurrent set of integers with a
finitely colorable distance graph*, submitted by Ryan Alweiss, Hexagon
2612.01885v1 (2026), AI-generated by OpenAI Codex GPT-6.3 Astra Persistent.
The preprint credits the ball-growing decomposition to Linial and Saks
and their predecessors. Here we work with integer radii and cardinalities
throughout the decomposition.

Suppose a graph has at most n ^ k vertices and admits a height function
modulo six on every ball of radius n³. Use k+1 layers and fix a thickness
r from the tolerance in the quaternion coloring lemma. Inside each layer
grow a ball until its enlargement by 2r+1 adds at most a 1/n fraction
of the current size. Otherwise the ball would double after every n
enlargements. Keep the core of that ball and discard the enlarged ball
for this layer. The combined cores in one layer have enough separation
to patch their labels on the r-neighborhoods. At most a 1/n fraction
remains to be covered by the next layer, so k+1 layers suffice.

In each layer take the weight to be 1 on the cores, decreasing linearly to
zero over distance r. The weights meet the hypotheses of the quaternion
lemma, which gives a palette of sixteen colors independent of k.

This formalization was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Set Function
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

variable {X : Type} {R : X → X → Prop} {x y z : X} {m n : ℕ}

/-- An unoriented edge or a stay at a vertex. -/
@[expose] public def Adj (R : X → X → Prop) (x y : X) : Prop :=
  x = y ∨ R x y ∨ R y x

/-- Reachability by at most the given number of unoriented edges. -/
@[expose] public def Reach (R : X → X → Prop) : ℕ → X → X → Prop
  | 0, x, y => x = y
  | n + 1, x, y => ∃ z, Reach R n x z ∧ Adj R z y

/-- A height function modulo six exists on each ball of radius g. -/
@[expose] public def LocalLift (R : X → X → Prop) (g : ℕ) : Prop :=
  ∀ x, ∃ f : X → ZMod 6, ∀ y z, Reach R g x y → Reach R g x z →
    R y z → f z = f y + 1

private theorem Adj.symm (h : Adj R x y) : Adj R y x := by
  rcases h with he | h | h
  · exact Or.inl he.symm
  · exact Or.inr (Or.inr h)
  · exact Or.inr (Or.inl h)

/-- A vertex is reachable from itself. -/
public theorem reach_self (R : X → X → Prop) (n : ℕ) (x : X) : Reach R n x x := by
  induction n with
  | zero => rfl
  | succ n ih => exact ⟨x, ih, Or.inl rfl⟩

/-- Concatenate two walks. -/
public theorem Reach.trans (h : Reach R m x y) (h' : Reach R n y z) :
    Reach R (m + n) x z := by
  induction n generalizing z with
  | zero => exact (show y = z from h') ▸ h
  | succ n ih =>
    obtain ⟨w, hw, hz⟩ := h'
    exact ⟨w, ih hw, hz⟩

/-- Reverse a walk. -/
public theorem Reach.symm (h : Reach R n x y) : Reach R n y x := by
  induction n generalizing y with
  | zero => exact (show x = y from h).symm
  | succ n ih =>
    obtain ⟨w, hw, hy⟩ := h
    rw [Nat.add_comm]
    exact Reach.trans (show Reach R 1 y w from ⟨y, rfl, hy.symm⟩) (ih hw)

/-- Allow extra steps. -/
public theorem Reach.mono (h : Reach R n x y) (hm : n ≤ m) : Reach R m x y := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hm
  exact h.trans (reach_self R k y)


private theorem slow_growth (a : ℕ → ℕ) (n k : ℕ) (hn : 0 < n) (hk : k ≠ 0)
    (ha : 0 < a 0) (hb : ∀ i, a i ≤ n ^ k) :
    ∃ j < (n * k) * n, n * a (j+1) ≤ n * a j + a j := by
  by_contra! h
  have inc (j : ℕ) (hj : j < n * k * n) : n * a j + a j ≤ n * a (j+1) :=
    (h j hj).le
  have step (j : ℕ) (hj : j < n * k) : 2 * a (j*n) ≤ a ((j+1)*n) := by
    have block (t : ℕ) (ht : t ≤ n) :
        n * a (j*n) + t * a (j*n) ≤ n * a (j*n + t) := by
      induction t with
      | zero => simp only [zero_mul, add_zero, Std.le_refl]
      | succ t ih =>
        have hl := ih (by omega)
        have hm : a (j*n) ≤ a (j*n+t) :=
          Nat.le_of_mul_le_mul_left ((Nat.le_add_right _ _).trans hl) hn
        rw [Nat.succ_mul, ← Nat.add_assoc]
        exact (Nat.add_le_add hl hm).trans (inc _ (by
          have := Nat.mul_le_mul_right n hj
          rw [Nat.succ_mul] at this
          omega))
    apply Nat.le_of_mul_le_mul_left _ hn
    rw [Nat.succ_mul j]
    simpa only [two_mul, Nat.mul_add] using block n le_rfl
  have exp (i : ℕ) (hi : i ≤ n * k) : 2 ^ i ≤ a (i * n) := by
    induction i with
    | zero => simp only [pow_zero, Nat.zero_mul]; exact ha
    | succ i ih =>
      rw [pow_succ']
      exact (Nat.mul_le_mul_left _ (ih (by omega))).trans (step i hi)
  have he := (exp (n*k) le_rfl).trans (hb _)
  rw [pow_mul] at he
  exact (Nat.pow_lt_pow_left Nat.lt_two_pow_self hk).not_ge he

private def Near (R : X → X → Prop) (r : ℕ) (U : Finset X) (x : X) : Prop :=
  ∃ u ∈ U, Reach R r u x

private def Good (R : X → X → Prop) (r : ℕ) (U : Finset X) : Prop :=
  ∃ f : X → ZMod 6, ∀ x y, Near R r U x → Near R r U y → R x y → f y = f x + 1

private theorem good_union [DecidableEq X] {U V : Finset X} {r : ℕ}
    (hu : Good R r U) (hv : Good R r V)
    (h : ∀ u ∈ U, ∀ v ∈ V, ¬ Reach R (r + 1 + r) u v) : Good R r (U ∪ V) := by
  classical
  have sep {x y : X} (hx : Near R r U x) (hy : Near R r V y) (he : Adj R x y) :
      False := by
    obtain ⟨u, hu, hux⟩ := hx
    obtain ⟨v, hv, hvy⟩ := hy
    exact h u hu v hv (Reach.trans (show Reach R (r+1) u y from ⟨x, hux, he⟩) hvy.symm)
  have split (x : X) : Near R r (U ∪ V) x → Near R r U x ∨ Near R r V x := by
    rintro ⟨u, hu, hx⟩
    rcases Finset.mem_union.mp hu with h | h
    · exact Or.inl ⟨u, h, hx⟩
    · exact Or.inr ⟨u, h, hx⟩
  obtain ⟨f, hf⟩ := hu
  obtain ⟨g, hg⟩ := hv
  refine ⟨fun x => if Near R r U x then f x else g x, ?_⟩
  intro x y hx hy he
  have hxy : Adj R x y := Or.inr (Or.inl he)
  by_cases hux : Near R r U x <;> by_cases huy : Near R r U y
  · simpa only [huy, ↓reduceIte, hux] using hf x y hux huy he
  · exact (sep hux ((split y hy).resolve_left huy) hxy).elim
  · exact (sep huy ((split x hx).resolve_left hux) hxy.symm).elim
  · simpa [hux, huy] using hg x y ((split x hx).resolve_left hux)
      ((split y hy).resolve_left huy) he

private theorem peel [DecidableEq X] (R : X → X → Prop) (n k r : ℕ)
    (hn : 0 < n) (hk : k ≠ 0) (hg : LocalLift R (n * k * n * (r + 1 + r)))
    (U : Finset X) (hU : U.card ≤ n ^ k) :
    ∃ C ⊆ U, Good R r C ∧ n * (U \ C).card ≤ U.card := by
  classical
  induction U using Finset.strongInductionOn with
  | _ U ih =>
    rcases U.eq_empty_or_nonempty with hu | ⟨x, hx⟩
    · subst U
      exact ⟨∅, by simp, ⟨fun _ => 0, by simp [Near]⟩, by simp⟩
    let d := r + 1 + r
    let V (j : ℕ) := U.filter (Reach R (j * d) x)
    have hV (j : ℕ) : V j ⊆ U := Finset.filter_subset _ _
    have h0 (j : ℕ) : x ∈ V j := Finset.mem_filter.mpr ⟨hx, reach_self _ _ _⟩
    obtain ⟨j, hj, hslow⟩ := slow_growth (fun j => (V j).card) n k hn hk
      (Finset.card_pos.mpr ⟨_, h0 0⟩) (fun j => (Finset.card_le_card (hV j)).trans hU)
    let W := U \ V (j+1)
    have hwu : W ⊆ U := Finset.sdiff_subset
    have hss : W ⊂ U := ⟨hwu, fun h => (Finset.mem_sdiff.mp (h hx)).2 (h0 _)⟩
    obtain ⟨C, hC, hc, hsmall⟩ := ih W hss ((Finset.card_le_card hwu).trans hU)
    have hgood : Good R r (V j) := by
      obtain ⟨f, hf⟩ := hg x
      have near (y : X) (hy : Near R r (V j) y) : Reach R (n*k*n*d) x y := by
        obtain ⟨u, hu, hy⟩ := hy
        apply ((Finset.mem_filter.mp hu).2.trans hy).mono
        have := Nat.mul_le_mul_right d hj
        rw [Nat.succ_mul] at this
        unfold d at *
        omega
      exact ⟨f, fun y z hy hz => hf y z (near y hy) (near z hz)⟩
    have sep (u : X) (hu : u ∈ V j) (v : X) (hv : v ∈ C) (h : Reach R d u v) : False := by
      obtain ⟨hvU, hvV⟩ := Finset.mem_sdiff.mp (hC hv)
      apply hvV
      refine Finset.mem_filter.mpr ⟨hvU, ?_⟩
      rw [Nat.succ_mul]
      exact ((Finset.mem_filter.mp hu).2).trans h
    have hd : Disjoint (V j) C := Finset.disjoint_left.mpr fun u hu hv =>
      sep u hu u hv (reach_self _ _ _)
    have hs : V j ∪ C ⊆ U := Finset.union_subset (hV _) (hC.trans hwu)
    refine ⟨_, hs, good_union hgood hc sep, ?_⟩
    have hA := Finset.card_sdiff_add_card_eq_card hs
    rw [Finset.card_union_of_disjoint hd] at hA
    have hB := Finset.card_sdiff_add_card_eq_card hC
    have hD : W.card + (V (j+1)).card = U.card := Finset.card_sdiff_add_card_eq_card (hV _)
    have hE : (V j).card ≤ (V (j+1)).card := by
      apply Finset.card_le_card
      intro u hu
      obtain ⟨hu, he⟩ := Finset.mem_filter.mp hu
      exact Finset.mem_filter.mpr ⟨hu, he.mono (Nat.mul_le_mul_right d (Nat.le_succ j))⟩
    have hT : (U \ (V j ∪ C)).card + (V j).card =
        (W \ C).card + (V (j+1)).card := by omega
    have hh := congrArg (n * ·) hT
    simp only [Nat.mul_add] at hh
    omega

private theorem cover (R : X → X → Prop) (n k r : ℕ)
    (hn : 0 < n) (hk : k ≠ 0) (hg : LocalLift R (n * k * n * (r + 1 + r)))
    (U : Finset X) (hU : U.card ≤ n ^ k) (t : ℕ) (ht : U.card < n ^ t) :
    ∃ C : Fin t → Finset X, (∀ i, Good R r (C i)) ∧ ∀ x ∈ U, ∃ i, x ∈ C i := by
  classical
  induction t generalizing U with
  | zero =>
    rw [pow_zero] at ht
    have he := Finset.card_eq_zero.mp (show U.card = 0 by omega)
    exact ⟨Fin.elim0, fun i => Fin.elim0 i, by simp [he]⟩
  | succ t ih =>
    obtain ⟨V, _, hv, hs⟩ := peel R n k r hn hk hg U hU
    rw [pow_succ'] at ht
    obtain ⟨C, hc, hh⟩ := ih (U \ V) ((Finset.card_le_card Finset.sdiff_subset).trans hU)
      (Nat.lt_of_mul_lt_mul_left (hs.trans_lt ht))
    refine ⟨Fin.cons V C, ?_, ?_⟩
    · intro i
      cases i using Fin.cases with
      | zero => simpa only [Fin.cons_zero]
      | succ i => simpa only [Fin.cons_succ] using hc i
    intro x hx
    by_cases h : x ∈ V
    · exact ⟨0, by simpa only [Fin.cons_zero]⟩
    obtain ⟨i, hi⟩ := hh _ (Finset.mem_sdiff.mpr ⟨hx, h⟩)
    exact ⟨i.succ, by simpa only [Fin.cons_succ] using hi⟩

private theorem weight (R : X → X → Prop) (r : ℕ) (hr : 0 < r) (U : Finset X) :
    ∃ w : X → ℝ, (∀ x, w x ∈ Icc (0 : ℝ) 1) ∧ (∀ x ∈ U, w x = 1) ∧
      (∀ x, w x ≠ 0 → Near R r U x) ∧
      ∀ x y, R x y → |w x - w y| ≤ 1 / r := by
  classical
  have ex (x : X) : ∃ m, Near R m U x ∨ m = r := ⟨r, Or.inr rfl⟩
  let d (x : X) := Nat.find (ex x)
  have hd (x : X) : d x ≤ r := Nat.find_min' (ex x) (Or.inr rfl)
  have hs (x : X) : Near R (d x) U x ∨ d x = r := Nat.find_spec (ex x)
  have he (x y : X) (h : Adj R x y) : d y ≤ d x + 1 := by
    rcases hs x with ⟨u, hu, hu'⟩ | hx
    · exact Nat.find_min' (ex y) (Or.inl ⟨u, hu, x, hu', h⟩)
    · rw [hx]
      exact (hd y).trans (Nat.le_succ _)
  have hp : 0 < (r : ℝ) := by exact_mod_cast hr
  let w (x : X) := ((r : ℝ) - d x) / r
  refine ⟨w, ?_, ?_, ?_, ?_⟩
  · intro x
    exact ⟨div_nonneg (sub_nonneg.mpr (by exact_mod_cast hd x)) hp.le,
      (div_le_one hp).mpr (sub_le_self _ (by positivity))⟩
  · intro x hx
    have hz : d x = 0 := Nat.eq_zero_of_le_zero (Nat.find_min' (ex x) (Or.inl ⟨x, hx, rfl⟩))
    simp only [hz, CharP.cast_eq_zero, sub_zero, ne_eq, hp.ne', not_false_eq_true, div_self, w]
  · intro x hx
    obtain ⟨u, hu, he⟩ := (hs x).resolve_right (by intro h; simp [w, h] at hx)
    exact ⟨u, hu, he.mono (hd x)⟩
  intro x y hxy
  have h : Adj R x y := Or.inr (Or.inl hxy)
  have h1 : (d y : ℝ) ≤ d x + 1 := by exact_mod_cast he x y h
  have h2 : (d x : ℝ) ≤ d y + 1 := by exact_mod_cast he y x h.symm
  unfold w
  rw [← sub_div, abs_div, abs_of_pos hp]
  exact div_le_div_of_nonneg_right (abs_le.mpr ⟨by linarith, by linarith⟩) hp.le

/-- A graph of polynomial size with local lifts on balls of radius n³ admits a
proper sixteen-coloring, with the same palette for every polynomial. -/
public theorem small_colors (k : ℕ) :
    ∃ N : ℕ, ∀ n ≥ N, ∀ (X : Type) [Fintype X] (R : X → X → Prop),
      Fintype.card X ≤ n ^ k → LocalLift R (n^3) →
      ∃ c : X → Bool × Bool × Bool × Bool, ∀ x y, R x y → c x ≠ c y := by
  obtain ⟨ε, hε, c, hc⟩ := layer_colors (k+1)
  obtain ⟨r₀, hr₀⟩ := exists_nat_one_div_lt hε
  let r := r₀ + 1
  have hr : 0 < r := Nat.succ_pos _
  have hε' : 1 / (r : ℝ) < ε := by simpa [r] using hr₀
  let d := (k+1) * (r + 1 + r)
  refine ⟨d+2, fun n hn X _ R hX hg => ?_⟩
  have hn' : 1 < n := by omega
  have hnk : n ^ k < n^(k+1) := Nat.pow_lt_pow_right hn' (Nat.lt_succ_self k)
  have hs : n * (k+1) * n * (r + 1 + r) ≤ n^3 := by
    calc
      _ = (n*n)*d := by unfold d; ring
      _ ≤ (n*n)*n := Nat.mul_le_mul_left _ (by omega)
      _ = _ := by ring
  have hlarge : LocalLift R (n * (k+1) * n * (r + 1 + r)) := by
    intro x
    obtain ⟨f, hf⟩ := hg x
    exact ⟨f, fun y z hy hz => hf y z (hy.mono hs) (hz.mono hs)⟩
  have hu : (Finset.univ : Finset X).card < n^(k+1) := by
    rw [Finset.card_univ]
    exact hX.trans_lt hnk
  obtain ⟨C, hC, hcover⟩ := cover R n (k+1) r (by omega) (by omega) hlarge
    Finset.univ hu.le (k+1) hu
  unfold Good at hC
  choose a ha using hC
  choose w hw hone hnear hedge using fun i => weight R r hr (C i)
  refine ⟨fun x => c (fun i => a i x) (fun i => w i x), fun x y he => ?_⟩
  obtain ⟨i, hi⟩ := hcover x (Finset.mem_univ x)
  apply hc _ _ _ _ (fun i => hw i x) (fun i => hw i y) ⟨i, hone i x hi⟩
  · intro j
    exact or_iff_not_imp_left.mpr fun hx => or_iff_not_imp_left.mpr fun hy =>
      ha j x y (hnear j x hx) (hnear j y hy) he
  · exact fun j => (hedge j x y he).trans_lt hε'

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_006

-- Source: Bohr/Waves.lean
section _Consolidated_007

/-!
# A finite model for the triangle waves

This file implements the estimates of §6.1 of *A Bohr recurrent set of
integers with a finitely colorable distance graph*, submitted by Ryan
Alweiss, Hexagon 2612.01885v1 (2026), AI-generated by OpenAI Codex GPT-6.3
Astra Persistent. Here four equally spaced offsets replace a continuous
uniform random shift. The corresponding values of the triangle wave, at
any fixed point, can be paired so that the members of each pair differ
by exactly one. Conditioning on the pair in each coordinate leaves a
translated binomial count. The estimate for its largest atom follows by
induction on half the number of slots.

This formalization was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Finset Function
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

/-- The four choices of a random shift. -/
public abbrev Coin := Bool × Bool

/-- The half turn on the circle. -/
@[expose] public def halfTurn : UnitAddCircle := ↑((1:ℝ)/2)

private def psi (x : UnitAddCircle) : ℝ := 1 - 4 * ‖x‖

private theorem psi_lim (x : UnitAddCircle) : |psi x| ≤ 1 := by
  have h := AddCircle.norm_le_half_period (1:ℝ) (x := x) one_ne_zero
  rw [abs_one] at h
  unfold psi
  exact abs_le.mpr ⟨by linarith,by linarith [norm_nonneg x]⟩

private theorem psi_lip (x y : UnitAddCircle) : |psi x - psi y| ≤ 4 * ‖x-y‖ := by
  unfold psi
  rw [show 1 - 4 * ‖x‖ - (1 - 4 * ‖y‖) = -(4 * (‖x‖ - ‖y‖)) by ring,
    abs_neg, abs_mul, abs_of_nonneg (by norm_num : (0:ℝ) ≤ 4)]
  exact mul_le_mul_of_nonneg_left (abs_norm_sub_norm_le _ _) (by norm_num)

private theorem psi_coe {u : ℝ} (h : |u| ≤ 1 / 2) :
    psi (u : UnitAddCircle) = 1 - 4 * |u| := by
  rw [psi, (AddCircle.norm_coe_eq_abs_iff (1:ℝ) one_ne_zero).mpr (by rwa [abs_one])]

private theorem psi_flip (x : UnitAddCircle) : psi (x + halfTurn) = -psi x := by
  let u : ℝ := AddCircle.equivIco (1:ℝ) (-1/2) x
  have hx : (u : UnitAddCircle) = x := AddCircle.coe_equivIco
  have hu : -1/2 ≤ u ∧ u < -1/2 + 1 := (AddCircle.equivIco _ _ x).property
  rw [← hx,psi_coe (abs_le.mpr ⟨by linarith,by linarith⟩)]
  rcases le_total u 0 with hu'|hu'
  · rw [halfTurn,← AddCircle.coe_add,psi_coe (abs_le.mpr ⟨by linarith,by linarith⟩),
      abs_of_nonneg (by linarith : 0 ≤ u + 1/2),abs_of_nonpos hu']
    ring
  have h : (u : UnitAddCircle) + halfTurn = ↑(u-1/2) := by
    rw [halfTurn, ← AddCircle.coe_add, show u+1/2 = (u-1/2)+1 by ring,
      AddCircle.coe_add, AddCircle.coe_period, add_zero]
  rw [h,psi_coe (abs_le.mpr ⟨by linarith,by linarith⟩),
    abs_of_nonpos (by linarith : u-1/2 ≤ 0),abs_of_nonneg hu']
  ring

private def quarter : UnitAddCircle := ↑((1:ℝ)/4)

private theorem psi_total (x : UnitAddCircle) : |psi x| + |psi (x-quarter)| = 1 := by
  have h (u : ℝ) (hu : 0 ≤ u) (hu' : u ≤ 1/2) :
      |psi (u : UnitAddCircle)| + |psi ((u : UnitAddCircle)-quarter)| = 1 := by
    rw [quarter, ← AddCircle.coe_sub, psi_coe (by rwa [abs_of_nonneg hu]),
      psi_coe (abs_le.mpr ⟨by linarith, by linarith⟩),abs_of_nonneg hu]
    rcases le_total u (1/4) with he|he
    · rw [abs_of_nonpos (by linarith : u - 1/4 ≤ 0),
        abs_of_nonneg (by linarith : 0 ≤ 1 - 4*u), abs_of_nonneg (by linarith)]
      ring
    rw [abs_of_nonneg (by linarith : 0 ≤ u - 1/4),
      abs_of_nonpos (by linarith : 1 - 4*u ≤ 0), abs_of_nonneg (by linarith)]
    ring
  let u : ℝ := AddCircle.equivIco (1:ℝ) 0 x
  have hx : (u : UnitAddCircle) = x := AddCircle.coe_equivIco
  have hu : 0 ≤ u ∧ u < 0 + 1 := (AddCircle.equivIco _ _ x).property
  rcases le_total u (1/2) with he|he
  · rw [← hx]
    exact h u hu.1 he
  have hx' : x = ((↑(u-1/2) : UnitAddCircle) + halfTurn) := by
    rw [halfTurn,← AddCircle.coe_add,sub_add_cancel,hx]
  rw [hx',add_sub_right_comm,psi_flip,psi_flip,abs_neg,abs_neg]
  exact h (u-1/2) (by linarith) (by linarith)


private def wave (x : UnitAddCircle) (c : Coin) : ℝ :=
  let a := psi (x - if c.1 then quarter else 0)
  if c.2 then a else -a

private theorem wave_flip (x y : UnitAddCircle) (c : Coin) :
    |wave x c + wave y c| ≤ 4 * ‖y - x - halfTurn‖ := by
  let t := if c.1 then quarter else (0 : UnitAddCircle)
  have h := psi_lip (y-t) (x-t+halfTurn)
  rw [psi_flip,sub_neg_eq_add,add_comm (psi _),sub_add_eq_sub_sub,sub_sub_sub_cancel_right] at h
  unfold wave
  dsimp only
  split
  · exact h
  rw [← neg_add,abs_neg]
  exact h

private theorem wave_lim (x : UnitAddCircle) (c : Coin) : |wave x c| ≤ 1 := by
  unfold wave
  dsimp only
  split
  · exact psi_lim _
  rw [abs_neg]
  exact psi_lim _

private theorem wave_coins (x : UnitAddCircle) :
    ∃ (e : Coin → Coin) (a : Bool → ℝ), Injective e ∧
      ∀ c, wave x c = a (e c).1 + if (e c).2 then 1 else 0 := by
  let v (b : Bool) := psi (x - if b then quarter else 0)
  have hv (b : Bool) : |v b| + |v (!b)| = 1 := by
    cases b
    · simpa [v] using psi_total x
    simpa [v, add_comm] using psi_total x
  let t (b c : Bool) := if 0 ≤ v b then c else !c
  let e (p : Coin) : Coin := (if t p.1 p.2 then p.1 else !p.1, t p.1 p.2)
  refine ⟨e, fun b => -|v (!b)|, ?_, ?_⟩
  · rintro ⟨b,c⟩ ⟨u,w⟩ he
    have hs := congrArg Prod.snd he
    have hf := congrArg Prod.fst he
    simp only [e] at hf hs
    rw [hs] at hf
    have hb : b = u := by split at hf <;> simpa using hf
    subst u
    unfold t at hs
    split at hs <;> simpa using hs
  rintro ⟨b,c⟩
  change (if c then v b else -v b) = _
  simp only [e,t]
  have hh := hv b
  by_cases h : 0 ≤ v b
  · rw [abs_of_nonneg h] at hh
    cases c <;> simp [h, abs_of_nonneg h]; linarith
  rw [abs_of_neg (lt_of_not_ge h)] at hh
  cases c <;> simp [h, abs_of_neg (lt_of_not_ge h)]; linarith


private theorem binom (n : ℕ) : (n+1) * (Nat.centralBinom n)^2 ≤ (4^n)^2 := by
  induction n with
  | zero => simp only [zero_add, Nat.centralBinom_zero, one_pow, mul_one, pow_zero, Std.le_refl]
  | succ n ih =>
    have h : (n+1+1) * (2*(2*n+1))^2 ≤ (n+1)^2 * 4^2 * (n+1) := by
      nlinarith
    apply Nat.le_of_mul_le_mul_left _ (show 0 < (n+1)^2 by positivity)
    calc
      _ = (n+1+1) * ((n+1)*Nat.centralBinom (n+1))^2 := by ring
      _ = (n+1+1) * (2*(2*n+1))^2 * (Nat.centralBinom n)^2 := by
        rw [Nat.succ_mul_centralBinom_succ,mul_pow,mul_assoc]
      _ ≤ (n+1)^2 * 4^2 * (n+1) * (Nat.centralBinom n)^2 := Nat.mul_le_mul_right _ h
      _ ≤ (n+1)^2 * (4^(n+1))^2 := by
        rw [mul_assoc, pow_succ 4 n, mul_pow, mul_comm ((4^n)^2), ← mul_assoc ((n+1)^2) (4^2)]
        exact Nat.mul_le_mul_left _ ih

private theorem binom_bound (w : ℕ) :
    w * Nat.centralBinom (w^2) ≤ 2^(2*(w^2)) := by
  have h := binom (w^2)
  apply (Nat.pow_le_pow_iff_left (show (2:ℕ) ≠ 0 by decide)).mp
  rw [mul_pow,pow_mul, show (2:ℕ)^2 = 4 by decide]
  exact le_trans (Nat.mul_le_mul_right _ (Nat.le_succ _)) h


private theorem card_near (k H : ℕ) (a : ℝ) :
    (univ.filter fun s : Finset (Fin (2*k)) => |a + s.card| < (H:ℝ)).card ≤
      (2*H+1) * Nat.centralBinom k := by
  let T := univ.filter fun s : Finset (Fin (2*k)) => |a + s.card| < (H:ℝ)
  by_cases h : T.Nonempty
  swap
  · change T.card ≤ _
    simp only [not_nonempty_iff_eq_empty.mp h, card_empty, zero_le]
  obtain ⟨s,hs,hmin⟩ := exists_min_image T card h
  let I := Icc s.card (s.card + 2*H)
  let U := fun r => powersetCard r (univ : Finset (Fin (2*k)))
  have hsub : T ⊆ I.biUnion U := by
    intro t ht
    have hle : (t.card:ℝ) ≤ s.card + 2*H := by
      have h1 := abs_lt.mp (mem_filter.mp hs).2
      have h2 := abs_lt.mp (mem_filter.mp ht).2
      linarith
    exact mem_biUnion.mpr ⟨t.card,mem_Icc.mpr ⟨hmin _ ht,by exact_mod_cast hle⟩,
      mem_powersetCard.mpr ⟨subset_univ _,rfl⟩⟩
  refine (card_le_card hsub).trans (card_biUnion_le.trans ?_)
  have hle (i : ℕ) (_ : i ∈ I) : (U i).card ≤ Nat.centralBinom k := by
    rw [show U i = _ from rfl,card_powersetCard,card_univ,Fintype.card_fin]
    exact Nat.choose_le_centralBinom _ _
  refine (sum_le_sum hle).trans_eq ?_
  rw [sum_const,smul_eq_mul]
  congr 1
  simp only [Nat.card_Icc, I]
  omega


/-- A sum of triangle waves with one independent quarter-period offset in each slot. -/
public def waves {M : ℕ} (x : Fin M → UnitAddCircle) (c : Fin M → Coin) :=
  ∑ i, wave (x i) (c i)

private theorem waves_count (k H : ℕ) (x : Fin (2 * k) → UnitAddCircle) :
    (univ.filter fun c => |waves x c| < (H:ℝ)).card ≤
      2^(2*k) * ((2*H+1) * Nat.centralBinom k) := by
  classical
  let J := Fin (2*k)
  choose e a he ha using fun i => wave_coins (x i)
  let p (c : J → Coin) (i : J) := (e i (c i)).1
  let s (c : J → Coin) := univ.filter fun i => (e i (c i)).2
  let v (b : J → Bool) := ∑ i, a i (b i)
  let U (b : J → Bool) := (univ.filter fun t : Finset J => |v b + t.card| < (H:ℝ)).image
    (fun t => (b,t))
  let f (c : J → Coin) := (p c,s c)
  have hf : Injective f := by
    intro c d h
    obtain ⟨h1,h2⟩ := Prod.mk.inj h
    funext i
    refine he _ (Prod.ext (congrFun h1 i) ?_)
    have hm : i ∈ s c ↔ i ∈ s d := by rw [h2]
    simpa [s] using hm
  have hs (c : J → Coin) : waves x c = v (p c) + (s c).card := by
    unfold waves v s p
    simp only [ha, sum_add_distrib]
    rw [← sum_filter, sum_const,nsmul_eq_mul,mul_one]
  have hsub : (univ.filter fun c => |waves x c| < (H:ℝ)).image f ⊆ univ.biUnion U := by
    intro z hz
    obtain ⟨c,hc,rfl⟩ := mem_image.mp hz
    exact mem_biUnion.mpr ⟨p c,mem_univ _,mem_image.mpr
      ⟨s c,mem_filter.mpr ⟨mem_univ _, by rw [← hs]; exact (mem_filter.mp hc).2⟩,rfl⟩⟩
  rw [← card_image_of_injective _ hf]
  refine (card_le_card hsub).trans (card_biUnion_le.trans ?_)
  have hle (b : J → Bool) (_ : b ∈ univ) :
      (U b).card ≤ (2*H+1) * Nat.centralBinom k :=
    card_image_le.trans (card_near k H (v b))
  exact (sum_le_sum hle).trans_eq (by simp [J])

/-- The probability of a small sum has an explicit inverse square-root bound. -/
public theorem waves_small (w H : ℕ) (x : Fin (2 * w ^ 2) → UnitAddCircle) :
    w * (univ.filter fun c => |waves x c| < (H:ℝ)).card ≤
      (2*H+1) * Fintype.card (Fin (2*w^2) → Coin) := by
  refine (Nat.mul_le_mul_left w (waves_count (w^2) H x)).trans ?_
  calc
    _ = (2*H+1) * 2^(2*w^2) * (w * Nat.centralBinom (w^2)) := by ring
    _ ≤ (2*H+1) * 2^(2*w^2) * 2^(2*w^2) := Nat.mul_le_mul_left _ (binom_bound w)
    _ = _ := by
      simp only [Coin, Fintype.card_fun, Fintype.card_fin, Fintype.card_prod, Fintype.card_bool]
      rw [mul_assoc,← mul_pow]


/-- With prescribed shifts fixed, a simultaneous near half-turn in all but L slots
almost reverses the sign of the sum. -/
public theorem waves_flip {M L : ℕ} (hM : 0 < M) (x y : Fin M → UnitAddCircle)
    (c : Fin M → Coin) (F : Finset (Fin M)) (hf : F.card ≤ L)
    (hxy : ∀ i ∉ F, 4 * ‖y i - x i - halfTurn‖ ≤ 1 / (M : ℝ)) :
    |waves x c + waves y c| < ((2*L+2 : ℕ) : ℝ) := by
  have hm : 0 < (M:ℝ) := by exact_mod_cast hM
  let f (i : Fin M) := wave (x i) (c i) + wave (y i) (c i)
  let g (i : Fin M) : ℝ := if i ∈ F then 2 else 0
  have hle (i : Fin M) (_ : i ∈ univ) : |f i| ≤ g i + 1/(M:ℝ) := by
    by_cases hi : i ∈ F
    · rw [show g i = 2 by simp only [hi, ↓reduceIte, g]]
      refine (abs_add_le _ _).trans ?_
      linarith [wave_lim (x i) (c i),wave_lim (y i) (c i), show 0 < 1/(M:ℝ) by positivity]
    rw [show g i = 0 by simp only [hi, ↓reduceIte, g],zero_add]
    exact (wave_flip _ _ _).trans (hxy i hi)
  unfold waves
  rw [← sum_add_distrib]
  refine (abs_sum_le_sum_abs _ _).trans_lt ((sum_le_sum hle).trans_lt ?_)
  unfold g
  rw [sum_add_distrib,← sum_filter,filter_mem_eq_inter,univ_inter,sum_const,sum_const,
    card_univ,Fintype.card_fin,nsmul_eq_mul,nsmul_eq_mul,mul_one_div_cancel hm.ne']
  push_cast
  linarith [show (F.card:ℝ) ≤ L by exact_mod_cast hf]

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_007

-- Source: Bohr/Connected.lean
section _Consolidated_008

/-!
# Counting connected sets by the supports of walks

For the union bound in Section 6.3 of *A Bohr recurrent set of integers
with a finitely colorable distance graph*, Hexagon 2612.01885v1 (Ryan
Alweiss, submitting contributor). Grow a connected set one vertex at a
time. Each new vertex can be visited by inserting an out-and-back detour
at an existing vertex of a walk. Thus twice the number of vertices bounds
the necessary walk length, and we can count walks by successive choices.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

open Finset

variable {X : Type} {R r : X → X → Prop} {x y u : X} {s : Finset X} {m D T : ℕ}

private theorem crossing (hs : ∀ x y, R x y → R y x) (P : X → Prop)
    (hr : ∀ x y, r x y → P x ∧ P y ∧ R x y)
    (hu : u ∈ s) (h : Reach r m u y) (hy : y ∉ s) :
    ∃ a ∈ s, ∃ b ∉ s, R a b ∧ P a ∧ P b := by
  induction m generalizing y with
  | zero => exact (hy ((show u = y from h) ▸ hu)).elim
  | succ m ih =>
    obtain ⟨z,hz,he⟩ := h
    by_cases a : z ∈ s
    · rcases he with rfl | e | e
      · contradiction
      · obtain ⟨ha,hb,hab⟩ := hr _ _ e
        exact ⟨z,a,y,hy,hab,ha,hb⟩
      · obtain ⟨hb,ha,hba⟩ := hr _ _ e
        exact ⟨z,a,y,hy,hs _ _ hba,ha,hb⟩
    exact ih hz a

private theorem outside (h : T < Nat.card {v // ∃ t, Reach r t u v})
    (hs : s.card ≤ T) : ∃ y ∉ s, ∃ m, Reach r m u y := by
  by_contra! he
  have sub : {v | ∃ t, Reach r t u v} ⊆ (s : Set X) := by
    rintro y ⟨m,hm⟩
    by_contra hy
    exact he y hy m hm
  exact h.not_ge ((Set.ncard_le_ncard sub (Finset.finite_toSet _)).trans (by simpa))

section Walk

variable [Fintype X] [DecidableEq X] [DecidableRel R]

private def walks (R : X → X → Prop) [DecidableRel R] : ℕ → X → Finset (Finset X)
  | 0, x => {({x} : Finset X)}
  | m + 1, x => (univ.filter fun y ↦ x = y ∨ R x y).biUnion
    fun y ↦ (walks R m y).image (insert x)

private theorem walk_count (hd : ∀ x, Nat.card {y // x = y ∨ R x y} ≤ D) (x : X) :
    (walks R m x).card ≤ D ^ m := by
  induction m generalizing x with
  | zero => simp only [walks, card_singleton, pow_zero, Std.le_refl]
  | succ m ih =>
    rw [walks]
    refine card_biUnion_le.trans ((sum_le_sum (g := fun _ ↦ D ^ m)
      (fun y _ ↦ card_image_le.trans (ih y))).trans ?_)
    have h : (univ.filter fun y ↦ x = y ∨ R x y).card ≤ D := by
      simpa only [Nat.card_eq_fintype_card, Fintype.card_subtype] using hd x
    rw [sum_const, smul_eq_mul, pow_succ']
    exact Nat.mul_le_mul_right _ h

private theorem visited (hw : s ∈ walks R m x) (hy : y ∈ s) : Reach R m x y := by
  induction m generalizing s x with
  | zero =>
    rw [walks, mem_singleton] at hw
    subst s
    exact (mem_singleton.mp hy).symm
  | succ m ih =>
    rw [walks] at hw
    obtain ⟨z,hz,ht⟩ := mem_biUnion.mp hw
    obtain ⟨t,hwit,rfl⟩ := mem_image.mp ht
    rcases mem_insert.mp hy with rfl | h
    · exact reach_self _ _ _
    have h1 : Reach R 1 x z := ⟨x,rfl,((mem_filter.mp hz).2.imp_right Or.inl)⟩
    exact (h1.trans (ih hwit h)).mono (by omega)

private theorem detour (hs : ∀ x y, R x y → R y x)
    (hw : s ∈ walks R m x) {a b : X} (ha : a ∈ s) (he : R a b) :
    insert b s ∈ walks R (m + 2) x := by
  induction m generalizing x s with
  | zero =>
    rw [walks, mem_singleton] at hw
    subst s
    obtain rfl := mem_singleton.mp ha
    rw [walks, show insert b ({a} : Finset X) = insert a (insert b {a}) by ext; simp]
    apply mem_biUnion.mpr
    refine ⟨b, mem_filter.mpr ⟨mem_univ _,Or.inr he⟩, mem_image.mpr ⟨insert b {a},?_,rfl⟩⟩
    rw [walks]
    exact mem_biUnion.mpr ⟨a,mem_filter.mpr ⟨mem_univ _,Or.inr (hs _ _ he)⟩,
      mem_image.mpr ⟨{a},by simp only [walks, mem_singleton],rfl⟩⟩
  | succ m ih =>
    have hx : x ∈ s := by
      rw [walks] at hw
      obtain ⟨_,_,ht⟩ := mem_biUnion.mp hw
      obtain ⟨_,_,rfl⟩ := mem_image.mp ht
      exact mem_insert_self _ _
    rcases eq_or_ne a x with rfl | hne
    · rw [walks, show insert b s = insert a (insert b s) by simp [hx]]
      refine mem_biUnion.mpr ⟨b,mem_filter.mpr ⟨mem_univ _,Or.inr he⟩,
        mem_image.mpr ⟨insert b s,?_,rfl⟩⟩
      rw [walks]
      exact mem_biUnion.mpr ⟨a,mem_filter.mpr ⟨mem_univ _,Or.inr (hs _ _ he)⟩,
        mem_image.mpr ⟨s,hw,rfl⟩⟩
    rw [walks] at hw
    obtain ⟨z,hz,ht⟩ := mem_biUnion.mp hw
    obtain ⟨t,hwit,rfl⟩ := mem_image.mp ht
    rw [walks]
    exact mem_biUnion.mpr ⟨z,hz,mem_image.mpr
      ⟨insert b t,ih hwit ((mem_insert.mp ha).resolve_left hne),insert_comm _ _ _⟩⟩
end Walk


/-- A fixed list of possible connected obstructions works for every subset P. -/
public theorem connected_sets {X : Type} [Fintype X] (R : X → X → Prop) {D T : ℕ}
    (hs : ∀ x y, R x y → R y x) (hd : ∀ x, Nat.card {y // x = y ∨ R x y} ≤ D)
    (ht : 0 < T) :
    ∃ U : Finset (Finset X), U.card ≤ Fintype.card X * D ^ (2 * T) ∧
      (∀ s ∈ U, s.card = T ∧ ∀ x ∈ s, ∀ y ∈ s, ∃ r, Reach R r x y) ∧
      ∀ (P : X → Prop) (r : X → X → Prop), (∀ x y, r x y → P x ∧ P y ∧ R x y) →
        (∀ s ∈ U, ¬ ∀ x ∈ s, P x) → ∀ u, Nat.card {v // ∃ t, Reach r t u v} ≤ T := by
  classical
  let U := (univ.biUnion (walks R (2 * T))).filter (fun s ↦ s.card = T)
  refine ⟨U, ?_, ?_, ?_⟩
  · refine (card_filter_le ..).trans (card_biUnion_le.trans ?_)
    refine (sum_le_sum (g := fun _ ↦ D ^ (2 * T)) (fun x _ ↦ walk_count hd x)).trans ?_
    simp only [sum_const, card_univ, Nat.nsmul_eq_mul, Std.le_refl]
  · intro s h
    obtain ⟨hw,he⟩ := mem_filter.mp h
    obtain ⟨x,_,hx⟩ := mem_biUnion.mp hw
    exact ⟨he,fun _ ha _ hb ↦ ⟨_, (visited hx ha).symm.trans (visited hx hb)⟩⟩
  intro P r hr hU u
  by_contra! h
  have one : ({u} : Finset X).card ≤ T := by simpa only [card_singleton]
  obtain ⟨y,hy,m,hm⟩ := outside h one
  obtain ⟨a,ha,_,_,_,hp,_⟩ := crossing hs P hr (mem_singleton_self u) hm hy
  obtain rfl := mem_singleton.mp ha
  have grow (k : ℕ) (hk : k ≤ T) (hk' : 0 < k) :
      ∃ s ∈ walks R (2 * k) a, s.card = k ∧ a ∈ s ∧ ∀ x ∈ s, P x := by
    induction k, hk' using Nat.le_induction with
    | base =>
      refine ⟨{a},?_,by simp,by simp,by simpa⟩
      change {a} ∈ walks R (1 + 1) a
      have loop (j : ℕ) : ({a} : Finset X) ∈ walks R j a := by
        induction j with
        | zero => simp only [walks, mem_singleton]
        | succ j ih =>
          rw [walks]
          exact mem_biUnion.mpr ⟨a,mem_filter.mpr ⟨mem_univ _,Or.inl rfl⟩,
            mem_image.mpr ⟨_,ih,by simp only [mem_singleton, insert_eq_of_mem]⟩⟩
      exact loop _
    | succ j _ ih =>
      obtain ⟨s,hw,hc,ha,hh⟩ := ih (by omega)
      obtain ⟨z,hz,m,hm⟩ := outside h (show s.card ≤ T by omega)
      obtain ⟨x,hx,b,hb,he,_,hpb⟩ := crossing hs P hr ha hm hz
      refine ⟨insert b s,?_,by rw [card_insert_of_notMem hb,hc],mem_insert_of_mem ha,?_⟩
      · rw [Nat.mul_succ]
        exact detour hs hw hx he
      · intro v hv
        rcases mem_insert.mp hv with rfl | hv
        · exact hpb
        exact hh v hv
  obtain ⟨s,hw,hc,_,hh⟩ := grow T le_rfl ht
  exact hU s (mem_filter.mpr ⟨mem_biUnion.mpr ⟨a,mem_univ _,hw⟩,hc⟩) hh

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_008

-- Source: Bohr/Levels.lean
section _Consolidated_009

/-!
# Prefix graphs and their exceptional centres

These definitions use the conventions of Section 6 of *A Bohr recurrent
set of integers with a finitely colorable distance graph*, Hexagon
2612.01885v1 (Ryan Alweiss, submitting contributor), with zero-based axis
indices. All graphs live on the full product. Steps in an interval of
axes leave every coordinate outside the interval fixed.

This file was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)]

/-- An oriented step in an axis belonging to the half-open interval [a,b). -/
@[expose] public def IntervalEdge (B : ∀ i, Finset (V i)) (a b : ℕ)
    (v w : (i : Fin n) → V i) : Prop :=
  ∃ i : Fin n, a ≤ i.val ∧ i.val < b ∧ ∃ s ∈ B i, w = v + Pi.single i s

/-- A small value on a nearby intermediate block, leaving the prefix fixed. -/
@[expose] public def Center (B : ∀ i, Finset (V i))
    (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ) (k : Fin n)
    (u : (i : Fin n) → V i) : Prop :=
  ∃ i : Fin n, k.val ≤ i.val + 1 ∧ ∃ z, Reach (IntervalEdge B k.val (i.val + 1)) n u z ∧
    |F i z| < (n : ℝ) * R

/-- Join centres whose closed prefix balls of radius n touch or are adjacent. -/
@[expose] public def Aux (B : ∀ i, Finset (V i))
    (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ) (k : Fin n)
    (u v : (i : Fin n) → V i) : Prop :=
  Center B F R k u ∧ Center B F R k v ∧ Reach (IntervalEdge B 0 k.val) (2 * n + 1) u v

end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_009

-- Source: Bohr/Degree.lean
section _Consolidated_010

/-!
# Ball sizes in Cartesian products

This file implements a part of §6.3 of *A Bohr recurrent set of integers
with a finitely colorable distance graph*, submitted by Ryan Alweiss,
Hexagon 2612.01885v1 (2026), AI-generated by OpenAI Codex GPT-6.3 Astra
Persistent.

Each axis contributes at most twice its number of steps to the degree.
Induction bounds the number of vertices within a given distance.

This formalization was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Finset
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)] [∀ i, Fintype (V i)]
  (B : ∀ i, Finset (V i)) {a b M : ℕ}

open scoped Classical in
private theorem degree (hB : ∀ i : Fin n, i.val < b → (B i).card ≤ M)
    (x : (j : Fin n) → V j) :
    (univ.filter (Adj (IntervalEdge B a b) x)).card ≤ 1 + 2 * n * M := by
  let I := univ.filter fun i : Fin n => i.val < b
  let S (i : Fin n) := ((B i).image fun s => x + Pi.single i s) ∪
    ((B i).image fun s => x - Pi.single i s)
  have hS (i : Fin n) (hi : i ∈ I) : (S i).card ≤ M+M := by
    have h := hB i (mem_filter.mp hi).2
    exact (card_union_le _ _).trans (Nat.add_le_add
      (card_image_le.trans h) (card_image_le.trans h))
  have hs : univ.filter (Adj (IntervalEdge B a b) x) ⊆ insert x (I.biUnion S) := by
    intro y hy
    rcases (mem_filter.mp hy).2 with rfl | ⟨i,_,hi,s,hs,e⟩ | ⟨i,_,hi,s,hs,e⟩
    · exact mem_insert_self _ _
    · exact mem_insert_of_mem <| mem_biUnion.mpr
        ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩,mem_union_left _ <| mem_image.mpr ⟨s,hs,e.symm⟩⟩
    exact mem_insert_of_mem <| mem_biUnion.mpr
      ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩,mem_union_right _ <|
        mem_image.mpr ⟨s,hs,sub_eq_of_eq_add e⟩⟩
  have hI : I.card ≤ n := (card_filter_le _ _).trans (by simp)
  have hsum := sum_le_sum hS
  rw [sum_const,smul_eq_mul] at hsum
  have he := (card_biUnion_le.trans hsum).trans (Nat.mul_le_mul_right _ hI)
  refine (card_le_card hs).trans ((card_insert_le _ _).trans ?_)
  nlinarith

omit [∀ i, Fintype (V i)] in
/-- A ball of radius r in a prefix using steps of at most M choices per axis. -/
public theorem ball_size [∀ i, Finite (V i)]
    (hB : ∀ i : Fin n, i.val < b → (B i).card ≤ M)
    (x : (j : Fin n) → V j) (r : ℕ) :
    Nat.card {y // Reach (IntervalEdge B a b) r x y} ≤ (1 + 2 * n * M) ^ r := by
  classical
  let _ : ∀ i, Fintype (V i) := fun i ↦ Fintype.ofFinite _
  let R := IntervalEdge B a b
  induction r with
  | zero =>
    simp only [Reach, Nat.card_eq_fintype_card, Fintype.card_unique, pow_zero, Std.le_refl]
  | succ r ih =>
    let I := univ.filter (Reach R r x)
    let S (y : (j : Fin n) → V j) := univ.filter (Adj R y)
    have hs : univ.filter (Reach R (r+1) x) ⊆ I.biUnion S := by
      intro z hz
      obtain ⟨y,hy,hyz⟩ := (mem_filter.mp hz).2
      exact mem_biUnion.mpr ⟨y,mem_filter.mpr ⟨mem_univ _,hy⟩,mem_filter.mpr ⟨mem_univ _,hyz⟩⟩
    have hle (y : (j : Fin n) → V j) (_ : y ∈ I) : (S y).card ≤ 1 + 2 * n * M :=
      degree B hB y
    rw [Nat.card_eq_fintype_card,Fintype.card_subtype] at ih ⊢
    refine (card_le_card hs).trans (card_biUnion_le.trans ((sum_le_sum hle).trans ?_))
    rw [sum_const,smul_eq_mul,pow_succ]
    exact Nat.mul_le_mul_right _ ih

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_010

-- Source: Bohr/Label.lean
section _Consolidated_011

/-!
# Levels on finite products

We implement Section 6.2 of *A Bohr recurrent set of integers with a finitely
colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss, submitting
contributor). Rather than computing graph distances, we record two natural
numbers for each witness, the length of its walk and the integer part of
the scaled magnitude. Spending one extra unit on either number compensates
for moving one edge. The largest witnessed level therefore changes by at
most one. Positive levels lie near centres in the prefix graph.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)]
variable {B : ∀ i, Finset (V i)} {a b r : ℕ} {v w : ((i : Fin n) → V i)}

private theorem shift_edge (h : IntervalEdge B a b v w) (d : ((i : Fin n) → V i)) :
    IntervalEdge B a b (v + d) (w + d) := by
  obtain ⟨i,ha,hb,s,hs,rfl⟩ := h
  exact ⟨i,ha,hb,s,hs,add_right_comm _ _ _⟩

private theorem shift_reach (h : Reach (IntervalEdge B a b) r v w) (d : ((i : Fin n) → V i)) :
    Reach (IntervalEdge B a b) r (v + d) (w + d) := by
  induction r generalizing w with
  | zero => exact congrArg (· + d) (show v = w from h)
  | succ r ih =>
    obtain ⟨x,hx,he⟩ := h
    refine ⟨_,ih hx,?_⟩
    rcases he with rfl | e | e
    · exact Or.inl rfl
    · exact Or.inr (Or.inl (shift_edge e d))
    · exact Or.inr (Or.inr (shift_edge e d))

private theorem split_edge (k : ℕ) (h : IntervalEdge B 0 b v w) :
    IntervalEdge B 0 k v w ∨ IntervalEdge B k b v w := by
  obtain ⟨i,h0,hb,hs⟩ := h
  rcases lt_or_ge i.val k with h | h
  · exact Or.inl ⟨i,h0,h,hs⟩
  · exact Or.inr ⟨i,h,hb,hs⟩

private theorem split_reach (k : ℕ) (h : Reach (IntervalEdge B 0 b) r v w) :
    ∃ u, Reach (IntervalEdge B 0 k) r v u ∧ Reach (IntervalEdge B k b) r u w := by
  induction r generalizing w with
  | zero =>
    obtain rfl : v = w := h
    exact ⟨v,rfl,rfl⟩
  | succ r ih =>
    obtain ⟨x,hx,he⟩ := h
    obtain ⟨u,hu,hux⟩ := ih hx
    have first (e : Adj (IntervalEdge B 0 k) x w) :
        ∃ z, Reach (IntervalEdge B 0 k) (r + 1) v z ∧
          Reach (IntervalEdge B k b) (r + 1) z w := by
      refine ⟨u + (w - x), ⟨u,hu,?_⟩, ?_⟩
      · rcases e with rfl | e | e
        · exact Or.inl (by abel)
        · exact Or.inr (Or.inl (by convert shift_edge e (u - x) using 1 <;> abel))
        · exact Or.inr (Or.inr (by convert shift_edge e (u - x) using 1 <;> abel))
      · have h' := shift_reach hux (w - x)
        rw [show x + (w - x) = w by abel] at h'
        exact h'.mono (by omega)
    rcases he with rfl | e | e
    · exact first (Or.inl rfl)
    · rcases split_edge k e with e | e
      · exact first (Or.inr (Or.inl e))
      · exact ⟨u,hu.mono (by omega),x,hux,Or.inr (Or.inl e)⟩
    · rcases split_edge k e with e | e
      · exact first (Or.inr (Or.inr e))
      · exact ⟨u,hu.mono (by omega),x,hux,Or.inr (Or.inr e)⟩

variable {F : Fin n → ((i : Fin n) → V i) → ℝ} {R : ℝ}

private def witness (B : ∀ i, Finset (V i)) (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ)
    (v : ((i : Fin n) → V i)) (k : Fin n) : Prop :=
  k.val = 0 ∨ ∃ (i : Fin n) (r l : ℕ) (z : ((i : Fin n) → V i)), k.val + r + l = i.val + 1 ∧
    Reach (IntervalEdge B 0 (i.val + 1)) r v z ∧ |F i z| < ((l : ℝ) + 1) * R

private theorem move (hs : ∀ i : Fin n, ∀ v w, IntervalEdge B (i.val + 1) n v w →
    |F i v + F i w| < R) (e : Adj (IntervalEdge B 0 n) v w)
    {k : Fin n} (h : witness B F R v k) (hk : 0 < k.val) :
    witness B F R w ⟨k.val - 1, by omega⟩ := by
  obtain ⟨i,r,l,z,hk',hz,hf⟩ := h.resolve_left hk.ne'
  have hd : Adj (IntervalEdge B 0 (i.val + 1)) w v ∨
      Adj (IntervalEdge B (i.val + 1) n) v w := by
    rcases e with rfl | e | e
    · exact Or.inl (Or.inl rfl)
    · rcases split_edge (i.val + 1) e with h | h
      · exact Or.inl (Or.inr (Or.inr h))
      · exact Or.inr (Or.inr (Or.inl h))
    · rcases split_edge (i.val + 1) e with h | h
      · exact Or.inl (Or.inr (Or.inl h))
      · exact Or.inr (Or.inr (Or.inr h))
  right
  rcases hd with ha | ha
  · have h1 : Reach (IntervalEdge B 0 (i.val + 1)) 1 w v := ⟨w,rfl,ha⟩
    exact ⟨i,1 + r,l,z,by simp only; omega,h1.trans hz,hf⟩
  rcases ha with rfl | e | e
  · exact ⟨i,r + 1,l,z,by simp only; omega,hz.mono (by omega),hf⟩
  · have h1 := hs i _ _ (shift_edge e (z - v))
    rw [show v + (z - v) = z by abel, show w + (z - v) = z + (w - v) by abel] at h1
    have h2 := shift_reach hz (w - v)
    rw [show v + (w - v) = w by abel] at h2
    refine ⟨i,r,l + 1,_,by simp only; omega,h2,?_⟩
    push_cast
    rw [abs_lt] at h1 hf ⊢
    constructor <;> linarith
  · have h1 := hs i _ _ (shift_edge e (z - v))
    rw [show v + (z - v) = z by abel, show w + (z - v) = z + (w - v) by abel] at h1
    have h2 := shift_reach hz (w - v)
    rw [show v + (w - v) = w by abel] at h2
    refine ⟨i,r,l + 1,_,by simp only; omega,h2,?_⟩
    push_cast
    rw [abs_lt] at h1 hf ⊢
    constructor <;> linarith




/-- A level changes by at most one. On a constant level k an edge past k
switches the sign of F k. Every positive level lies near a centre. -/
public theorem levels (hn : 0 < n) (hr : 0 < R)
    (hs : ∀ i : Fin n, ∀ v w, IntervalEdge B (i.val + 1) n v w → |F i v + F i w| < R) :
    ∃ t : ((i : Fin n) → V i) → Fin n,
      (∀ v w, IntervalEdge B 0 n v w →
        (t v).val ≤ (t w).val + 1 ∧ (t w).val ≤ (t v).val + 1) ∧
      (∀ v w, t v = t w → IntervalEdge B ((t v).val + 1) n v w →
        ¬ (0 ≤ F (t v) v ↔ 0 ≤ F (t v) w)) ∧
      ∀ v, 0 < (t v).val →
        ∃ u, Center B F R (t v) u ∧ Reach (IntervalEdge B 0 (t v).val) n v u := by
  classical
  have ex (x : (i : Fin n) → V i) :
      ∃ k, witness B F R x k ∧ ∀ j, witness B F R x j → j.val ≤ k.val := by
    let S := Finset.univ.filter (witness B F R x)
    have hS : S.Nonempty :=
      ⟨⟨0,hn⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, Or.inl rfl⟩⟩
    simpa [S] using S.exists_max_image Fin.val hS
  choose t ht hm using ex
  have big (x : (i : Fin n) → V i) (i : Fin n) (he : t x = i) (hi : i.val + 1 < n) :
      R ≤ |F i x| := by
    by_contra! h
    have ha : witness B F R x ⟨i.val + 1,hi⟩ :=
      Or.inr ⟨i,0,0,x,by simp,rfl,by simpa using h⟩
    have hmax : i.val + 1 ≤ (t x).val := hm x _ ha
    rw [he] at hmax
    omega
  have next_level (x y : (i : Fin n) → V i) (h : Adj (IntervalEdge B 0 n) x y) :
      (t x).val ≤ (t y).val + 1 := by
    by_cases he : 0 < (t x).val
    · have h' : (t x).val - 1 ≤ (t y).val := hm y _ (move hs h (ht x) he)
      omega
    omega
  refine ⟨t, fun x y h ↦ ⟨next_level x y (.inr (.inl h)),next_level y x (.inr (.inr h))⟩,
    ?_,?_⟩
  · intro x y he edge heq
    have h := hs _ _ _ edge
    obtain ⟨i,hi,hi',_⟩ := edge
    have hx := big x _ rfl (by omega)
    have hy := big y _ he.symm (by omega)
    rw [abs_lt] at h
    rcases le_total 0 (F (t x) x) with hp | hp
    · rw [abs_of_nonneg hp] at hx
      linarith [heq.mp hp]
    · have hy' : F (t x) y < 0 := lt_of_not_ge (fun h' ↦ by
        have := heq.mpr h'
        rw [abs_of_nonneg this] at hx
        linarith)
      rw [abs_of_nonpos hy'.le] at hy
      linarith
  · intro x hx
    obtain ⟨i,r,l,z,hl,hz,hf⟩ := (show witness B F R x (t x) from ht x).resolve_left hx.ne'
    obtain ⟨u,h1,h2⟩ := split_reach (t x).val hz
    refine ⟨u,⟨i,by omega,z,h2.mono (by omega),hf.trans_le ?_⟩,h1.mono (by omega)⟩
    exact mul_le_mul_of_nonneg_right (by exact_mod_cast (show l + 1 ≤ n by omega)) hr.le


end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_011

-- Source: Bohr/Offsets.lean
section _Consolidated_012

/-!
# Simultaneous choice of offsets

We use finite counting in place of the independence argument in Section 6.3
of *A Bohr recurrent set of integers with a finitely colorable distance graph*,
Hexagon 2612.01885v1 (Ryan Alweiss, submitting contributor). Replacing a
single offset in one prefix leaves every other centre in a connected
family unchanged. Counting these replacements one at a time bounds the
number of assignments making an entire family bad. A union bound over
walk supports and levels gives one good assignment for all levels.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

open Finset Function
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

section Slots

variable {n : ℕ} {V : Fin n → Type}
  {Y : Fin n → Type} [∀ i, Fintype (Y i)]

private abbrev State {n : ℕ} (V : Fin n → Type) := (i : Fin n) → V i
private abbrev Omega {n : ℕ} (V Y : Fin n → Type) := (i : Fin n) → State V → Y i

omit [∀ i, Fintype (Y i)] in
private def replaceSlot (ω : Omega V Y) (i : Fin n) (x : State V) (b : Y i) : Omega V Y :=
  by classical exact update ω i (update (ω i) x b)

omit [∀ i, Fintype (Y i)] in
private theorem replaceSlot_other (ω : Omega V Y) (i : Fin n) (x : State V) (b : Y i)
    (j : Fin n) (y : State V) (hn : x ≠ y) :
    replaceSlot ω i x b j y = ω j y := by
  classical
  by_cases h : j = i
  · subst j; simp only [replaceSlot, update_self, ne_eq, Ne.symm hn, not_false_eq_true,
      update_of_ne]
  simp only [replaceSlot, ne_eq, h, not_false_eq_true, update_of_ne]

private theorem resample (E : Finset (Omega V Y)) (i : Fin n) (x : State V)
    (hs : ∀ ω ∈ E, ∀ b, replaceSlot ω i x b ∈ E) (U : Finset (Y i))
    [DecidableEq (Y i)] :
    (E.filter fun ω => ω i x ∈ U).card * Fintype.card (Y i) ≤ E.card * U.card := by
  classical
  let D := E.filter fun ω => ω i x ∈ U
  let f : (↥D × Y i) → ↥E × ↥U := fun p =>
    (⟨replaceSlot p.1.val i x p.2, hs _ (mem_filter.mp p.1.property).1 _⟩,
     ⟨p.1.val i x,(mem_filter.mp p.1.property).2⟩)
  have hi : Injective f := by
    rintro ⟨⟨ω,hω⟩,b⟩ ⟨⟨τ,hτ⟩,c⟩ e
    obtain ⟨h1,h2⟩ := Prod.mk.inj e
    have h3 : replaceSlot ω i x b = replaceSlot τ i x c := congrArg Subtype.val h1
    have h4 : ω i x = τ i x := congrArg Subtype.val h2
    have he : b = c := by simpa only [replaceSlot, update_self] using congrFun (congrFun h3 i) x
    have hωτ : ω = τ := by
      funext j y
      have hy := congrFun (congrFun h3 j) y
      by_cases h : j = i
      · subst j
        by_cases hh : y = x
        · subst y; exact h4
        simpa only [replaceSlot, update_self, ne_eq, hh, not_false_eq_true, update_of_ne] using hy
      simpa only [replaceSlot, ne_eq, h, not_false_eq_true, update_of_ne] using hy
    subst c
    subst τ
    rfl
  simpa only [Fintype.card_prod,Fintype.card_coe] using Fintype.card_le_of_injective f hi

end Slots

section Project

variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)]
  {B : ∀ i, Finset (V i)} {x y : State V} {a b r : ℕ}

private def key (i : Fin n) (x : State V) : State V :=
  fun j => if j.val < i.val + 1 then x j else 0

private theorem fixed_outside (j : Fin n) (hj : j.val < a ∨ b ≤ j.val)
    (h : Reach (IntervalEdge B a b) r x y) : x j = y j := by
  have he (u v : State V) (huv : IntervalEdge B a b u v) : u j = v j := by
    obtain ⟨i,h1,h2,s,_,rfl⟩ := huv
    have hne : j ≠ i := by omega
    simp only [Pi.add_apply, ne_eq, hne, not_false_eq_true, Pi.single_eq_of_ne, add_zero]
  induction r generalizing y with
  | zero => exact congrFun (show x=y from h) j
  | succ r ih =>
    obtain ⟨z,hz,hzy⟩ := h
    refine (ih hz).trans ?_
    rcases hzy with rfl|hy|hy
    · rfl
    · exact he _ _ hy
    exact (he _ _ hy).symm


private theorem distinct_keys {k i j : Fin n} {z w : State V} (hne : x ≠ y)
    (hxy : Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) r x y)
    (hi : k.val ≤ i.val + 1) (hj : k.val ≤ j.val + 1)
    (hz : Reach (IntervalEdge B k.val (i.val + 1)) n x z)
    (hw : Reach (IntervalEdge B k.val (j.val + 1)) n y w) : key i z ≠ key j w := by
  intro e
  apply hne
  funext l
  by_cases hl : l.val < k.val
  · rw [fixed_outside l (.inl hl) hz, fixed_outside l (.inl hl) hw]
    have e₁ : l.val < i.val + 1 := by omega
    have e₂ : l.val < j.val + 1 := by omega
    simpa only [key, e₁, ↓reduceIte, e₂] using congrFun e l
  clear e hz hw hne
  induction r generalizing y with
  | zero => exact congrFun (show x=y from hxy) l
  | succ r ih =>
    obtain ⟨u,hu,huy⟩ := hxy
    refine (ih hu).trans ?_
    rcases huy with rfl|h|h
    · rfl
    · exact fixed_outside l (.inr (le_of_not_gt hl)) h
    exact (fixed_outside l (.inr (le_of_not_gt hl)) h).symm

end Project


private theorem union_bound {α β : Type} [DecidableEq α]
    (I : Finset β) (U : β → Finset α) (C : Finset α) (m P : ℕ)
    (hC : C ⊆ I.biUnion U)
    (h : ∀ i ∈ I, I.card * m * (U i).card ≤ P) :
    m * C.card ≤ P := by
  by_cases hI : I.Nonempty
  swap
  · simp only [not_nonempty_iff_eq_empty.mp hI, biUnion_empty, subset_empty] at hC
    simp only [hC, card_empty, mul_zero, zero_le]
  apply Nat.le_of_mul_le_mul_left _ (card_pos.mpr hI)
  rw [← mul_assoc]
  refine (Nat.mul_le_mul_left _ ((card_le_card hC).trans card_biUnion_le)).trans ?_
  rw [mul_sum]
  exact (sum_le_sum h).trans_eq (by rw [sum_const,smul_eq_mul])


section Centers


variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)] [∀ i, Fintype (V i)]
  {Y : Fin n → Type} [∀ i, Fintype (Y i)]
  (B : ∀ i, Finset (V i)) (f : ∀ i, State V → Y i → ℝ) (R : ℝ)

private def evalAt (ω : Omega V Y) (i : Fin n) (x : State V) :=
  f i x (ω i (key i x))

private def allCenters (k : Fin n) (U : Finset (State V)) : Finset (Omega V Y) :=
  by classical exact univ.filter fun ω => ∀ x ∈ U, Center B (evalAt f ω) R k x

omit [∀ i, Fintype (V i)] [∀ i, Fintype (Y i)] in
private theorem preserve {k : Fin n} {x y z : State V} {r : ℕ} {i : Fin n}
    (hne : x ≠ y) (hxy : Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) r x y)
    (hi : k.val ≤ i.val + 1) (hz : Reach (IntervalEdge B k.val (i.val + 1)) n x z)
    (ω : Omega V Y) (hω : Center B (evalAt f ω) R k y) (b : Y i) :
    Center B (evalAt f (replaceSlot ω i (key i z) b)) R k y := by
  obtain ⟨j,hj,w,hw,he⟩ := hω
  refine ⟨j,hj,w,hw,?_⟩
  rw [evalAt,replaceSlot_other _ _ _ _ _ _ (distinct_keys hne hxy hi hj hz hw)]
  exact he


open scoped Classical in
private theorem one_center [∀ i, Nonempty (Y i)] (k : Fin n) (x : State V) (U : Finset (State V))
    (hne : x ∉ U) (hr : ∀ y ∈ U, ∃ t, Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) t x y)
    (P : ℕ) (hsmall : ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * P) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    P * (allCenters B f R k (insert x U)).card ≤ (allCenters B f R k U).card := by
  classical
  let E := allCenters B f R k U
  let Z (i : Fin n) := univ.filter fun z => Reach (IntervalEdge B k.val (i.val + 1)) n x z
  let C (i : Fin n) (z : State V) := univ.filter fun b => |f i z b| < (n : ℝ) * R
  let A (i : Fin n) (z : State V) := E.filter fun ω => ω i (key i z) ∈ C i z
  let I := univ.filter fun i : Fin n => k.val ≤ i.val + 1
  apply union_bound I (fun i => (Z i).biUnion (A i))
  · intro ω hω
    obtain ⟨i,hi,z,hz,hv⟩ := (mem_filter.mp hω).2 x (mem_insert_self _ _)
    have hE : ω ∈ E := mem_filter.mpr
      ⟨mem_univ _,fun y hy => (mem_filter.mp hω).2 y (mem_insert_of_mem hy)⟩
    exact mem_biUnion.mpr ⟨i,mem_filter.mpr ⟨mem_univ _,hi⟩, mem_biUnion.mpr
      ⟨z,mem_filter.mpr ⟨mem_univ _,hz⟩,mem_filter.mpr ⟨hE,mem_filter.mpr ⟨mem_univ _,hv⟩⟩⟩⟩
  intro i hi
  apply union_bound (Z i) (A i) _ _ _ (by exact fun _ h => h)
  intro z hz
  have hpreserve (ω : Omega V Y) (hω : ω ∈ E) (b : Y i) :
      replaceSlot ω i (key i z) b ∈ E := by
    refine mem_filter.mpr ⟨mem_univ _, fun y hy => ?_⟩
    obtain ⟨r,rh⟩ := hr y hy
    exact preserve B f R (fun e : x = y => hne (e.symm ▸ hy)) rh
      (mem_filter.mp hi).2 (mem_filter.mp hz).2 ω ((mem_filter.mp hω).2 y hy) b
  have hI : I.card ≤ n := (card_filter_le _ _).trans (by simp)
  have hc : (Z i).card * (I.card * P) * (C i z).card ≤ Fintype.card (Y i) := by
    refine (Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ (Nat.mul_le_mul_right _ hI))).trans ?_
    simpa only [Z,C,Nat.card_eq_fintype_card, Fintype.card_subtype] using
      hsmall i (mem_filter.mp hi).2 z
  have hs := resample E i (key i z) hpreserve (C i z)
  apply Nat.le_of_mul_le_mul_right _ (Fintype.card_pos (α := Y i))
  calc
    _ = ((Z i).card * (I.card * P)) * ((A i z).card * Fintype.card (Y i)) := mul_assoc _ _ _
    _ ≤ ((Z i).card * (I.card * P)) * (E.card * (C i z).card) := Nat.mul_le_mul_left _ hs
    _ = E.card * ((Z i).card * (I.card * P) * (C i z).card) := by ring
    _ ≤ E.card * Fintype.card (Y i) := Nat.mul_le_mul_left _ hc


open scoped Classical in
private theorem many_centers [∀ i, Nonempty (Y i)] (k : Fin n) (U : Finset (State V))
    (hr : ∀ x ∈ U, ∀ y ∈ U, ∃ t, Reach (Reach (IntervalEdge B 0 k.val) (2 * n + 1)) t x y)
    (P : ℕ) (hsmall : ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * P) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    P ^ U.card * (allCenters B f R k U).card ≤ Fintype.card (Omega V Y) := by
  induction U using Finset.induction_on with
  | empty =>
    rw [card_empty,pow_zero,one_mul]
    exact card_le_univ _
  | @insert x U hne ih =>
    have h₁ := one_center B f R k x U hne
      (fun y hy => hr x (mem_insert_self _ _) y (mem_insert_of_mem hy)) P (hsmall x)
    have h₂ := ih fun y hy z hz => hr y (mem_insert_of_mem hy) z (mem_insert_of_mem hz)
    rw [card_insert_of_notMem hne,pow_succ,mul_assoc]
    exact (Nat.mul_le_mul_left _ h₁).trans h₂



open scoped Classical in
private theorem one_level [∀ i, Nonempty (Y i)] (k : Fin n) (D T : ℕ)
    (ht : 0 < T) (hd : 0 < D)
    (hb : ∀ x, Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ D)
    (hsmall : ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * D ^ 2)) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    ∃ E : Finset (Omega V Y), 2 ^ T * E.card ≤ Fintype.card (State V) * Fintype.card (Omega V Y) ∧
      ∀ ω ∉ E, ∀ u, Nat.card {v // ∃ r, Reach (Aux B (evalAt f ω) R k) r u v} ≤ T := by
  let A := Reach (IntervalEdge B 0 k.val) (2 * n + 1)
  have hA (x : State V) : Nat.card {y // x = y ∨ A x y} ≤ D := by
    have he (y : State V) : x = y ∨ A x y ↔ A x y := by
      exact ⟨fun h => h.elim (fun e => e ▸ reach_self _ _ _) id, Or.inr⟩
    simp_rw [he]
    exact hb x
  obtain ⟨U,hU,hreach,himp⟩ := connected_sets A (fun _ _ h => Reach.symm h) hA ht
  let E := U.biUnion (allCenters B f R k)
  refine ⟨E,?_,?_⟩
  · have hcount (s : Finset (State V)) (hs : s ∈ U) :
        (2 * D ^ 2) ^ T * (allCenters B f R k s).card ≤ Fintype.card (Omega V Y) := by
      rw [← (hreach s hs).1]
      exact many_centers B f R k s (hreach s hs).2 _ hsmall
    have hsum := sum_le_sum hcount
    rw [← mul_sum, sum_const, smul_eq_mul] at hsum
    have he := ((Nat.mul_le_mul_left _ card_biUnion_le).trans hsum).trans
      (Nat.mul_le_mul_right _ hU)
    rw [mul_pow,← pow_mul,mul_right_comm,mul_right_comm _ (D^_)] at he
    exact Nat.le_of_mul_le_mul_right he (pow_pos hd _)
  intro ω hω
  apply himp (Center B (evalAt f ω) R k) _ (fun _ _ h => h)
  intro s hs h
  exact hω (mem_biUnion.mpr ⟨s,hs,mem_filter.mpr ⟨mem_univ _,h⟩⟩)

private theorem offsets [∀ i, Nonempty (Y i)] (D : Fin n → ℕ) (T : ℕ)
    (ht : 0 < T) (hd : ∀ k, 0 < D k) (hV : n * Fintype.card (State V) < 2 ^ T)
    (hb : ∀ k : Fin n, ∀ x, Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ D k)
    (hsmall : ∀ k : Fin n, ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 → ∀ z,
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (D k) ^ 2)) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i)) :
    ∃ ω : Omega V Y, ∀ k u,
      Nat.card {v // ∃ r, Reach (Aux B (evalAt f ω) R k) r u v} ≤ T := by
  classical
  choose E hE hω using fun k =>
    one_level B f R k (D k) T ht (hd k) (hb k) (hsmall k)
  by_contra! hc
  have hsub : univ ⊆ univ.biUnion E := by
    intro ω _
    obtain ⟨k,u,hu⟩ := hc ω
    exact mem_biUnion.mpr ⟨k,mem_univ _,Classical.byContradiction fun hn => hu.not_ge (hω k ω hn u)⟩
  have hsum := sum_le_sum (s := univ) (fun k _ => hE k)
  rw [← mul_sum,sum_const,card_univ,Fintype.card_fin,smul_eq_mul, ← mul_assoc] at hsum
  have hle := (Nat.mul_le_mul_left _ ((card_le_card hsub).trans card_biUnion_le)).trans hsum
  rw [card_univ] at hle
  exact hV.not_ge (Nat.le_of_mul_le_mul_right hle Fintype.card_pos)



/-- Simultaneous deterministic choice of offsets. For each axis, the phases must
almost all make a half turn under any later step. The other assumptions are bounds
on the vertex count, the balls of the prefix and intermediate graphs, and the number
of available phases. -/
public theorem choose_waves {L T : ℕ} (w D : Fin n → ℕ)
    (θ : ∀ i, ((j : Fin n) → V j) → Fin (2 * (w i) ^ 2) → UnitAddCircle)
    (ht : 0 < T) (hd : ∀ k, 0 < D k) (hw : ∀ i, 0 < w i)
    (hV : n * Fintype.card (((j : Fin n) → V j)) < 2 ^ T)
    (hb : ∀ k : Fin n, ∀ x, Nat.card {y // Reach (IntervalEdge B 0 k.val) (2 * n + 1) x y} ≤ D k)
    (hsmall : ∀ k : Fin n, ∀ x, ∀ i : Fin n, k.val ≤ i.val + 1 →
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (D k) ^ 2)) *
        (2 * (n * (2 * L + 2)) + 1) ≤ w i)
    (hθ : ∀ i : Fin n, ∀ x y, IntervalEdge B (i.val + 1) n x y →
      ∃ F : Finset (Fin (2 * (w i) ^ 2)), F.card ≤ L ∧ ∀ j ∉ F,
        4 * ‖θ i y j - θ i x j - halfTurn‖ ≤ 1 / ((2 * (w i) ^ 2 : ℕ) : ℝ)) :
    ∃ (F : Fin n → ((j : Fin n) → V j) → ℝ) (R : ℝ), 0 < R ∧
      (∀ i : Fin n, ∀ x y, IntervalEdge B (i.val + 1) n x y → |F i x + F i y| < R) ∧
      ∀ k u, Nat.card {v // ∃ r, Reach (Aux B F R k) r u v} ≤ T := by
  classical
  let Y (i : Fin n) := Fin (2 * (w i) ^ 2) → Coin
  let f (i : Fin n) (x : State V) (c : Y i) := waves (θ i x) c
  let R := ((2 * L + 2 : ℕ) : ℝ)
  let H := n * (2 * L + 2)
  have hs (k : Fin n) (x : State V) (i : Fin n) (hi : k.val ≤ i.val + 1) (z : State V) :
      Nat.card {u // Reach (IntervalEdge B k.val (i.val + 1)) n x u} * (n * (2 * (D k) ^ 2)) *
        Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ Fintype.card (Y i) := by
    have he : (n : ℝ) * R = (H : ℝ) := by simp only [Nat.cast_add, Nat.cast_mul, Nat.cast_ofNat, R,
        H]
    have hle :
        w i * Nat.card {b // |f i z b| < (n : ℝ) * R} ≤ (2 * H + 1) * Fintype.card (Y i) := by
      rw [he,Nat.card_eq_fintype_card,Fintype.card_subtype]
      exact waves_small _ _ _
    apply Nat.le_of_mul_le_mul_right _ (show 0 < 2 * H + 1 by omega)
    rw [mul_right_comm, mul_comm (Fintype.card (Y i))]
    exact (Nat.mul_le_mul_right _ (hsmall k x i hi)).trans hle
  obtain ⟨ω,hω⟩ := offsets B f R D T ht hd hV hb hs
  refine ⟨evalAt f ω,R,by unfold R; positivity,?_,hω⟩
  intro i x y hxy
  obtain ⟨F,hF,hj⟩ := hθ i x y hxy
  have hk : key i x = key i y := by
    funext l
    unfold key
    split
    · next h =>
        exact fixed_outside l (.inl h)
          (show Reach (IntervalEdge B (i.val + 1) n) 1 x y from ⟨x,rfl,.inr (.inl hxy)⟩)
    rfl
  rw [evalAt,evalAt,hk]
  exact waves_flip (by have := hw i; positivity) _ _ _ F hF hj

end Centers
end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_012

-- Source: Bohr/Words.lean
section _Consolidated_013

/-!
# Short signed relations

We follow §5.3 of *A Bohr recurrent set of integers with a finitely colorable
distance graph*, submitted by Ryan Alweiss, Hexagon 2612.01885v1 (2026),
AI-generated by OpenAI Codex GPT-6.3 Astra Persistent. We use a weaker
invariant, recording just the signed length modulo six. This is enough to
deduce local height functions on the Cartesian product. When extending the
step set by one element, all forbidden residues are enumerated explicitly
using signed words and a coefficient of the new step.

This formalization was developed with OpenAI Codex under the direction of Evgenii Pavlov.
-/

open Finset
namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

section Words

variable {G : Type} [AddCommGroup G] [DecidableEq G]

private abbrev Letter (G : Type) := G × ZMod 6

private def letters (S : Finset G) : Finset (Letter G) :=
  insert 0 ((S.image fun s => (s, (1 : ZMod 6))) ∪ (S.image fun s => -(s, (1 : ZMod 6))))

private theorem mem_letters (S : Finset G) (x : Letter G) :
    x ∈ letters S ↔ x = 0 ∨ (∃ s ∈ S, x = (s,1)) ∨ ∃ s ∈ S, x = -(s,1) := by
  simp only [letters, mem_insert, mem_union, mem_image]
  grind

private def words (S : Finset G) : ℕ → Finset (Letter G)
  | 0 => {0}
  | n+1 => ((words S n) ×ˢ (letters S)).image (fun p => p.1 + p.2)

private theorem mem_words (S : Finset G) (n : ℕ) (x : Letter G) :
    x ∈ words S (n+1) ↔ ∃ y ∈ words S n, ∃ z ∈ letters S, x = y + z := by
  simp only [words, mem_image, Prod.exists, mem_product]
  grind

private theorem word_count (S : Finset G) (n : ℕ) :
    (words S n).card ≤ (2*S.card+1)^n := by
  have h : (letters S).card ≤ 2*S.card+1 := by
    unfold letters
    refine (card_insert_le _ _).trans (Nat.add_le_add_right ((card_union_le _ _).trans ?_) _)
    rw [two_mul]
    exact Nat.add_le_add card_image_le card_image_le
  induction n with
  | zero => simp only [words, card_singleton, pow_zero, Std.le_refl]
  | succ n ih =>
    unfold words
    refine card_image_le.trans ?_
    rw [card_product,pow_succ]
    exact Nat.mul_le_mul ih h

private theorem word_zero (S : Finset G) (n : ℕ) : 0 ∈ words S n := by
  induction n with
  | zero => simp only [words, mem_singleton]
  | succ n ih =>
    exact (mem_words S n 0).mpr ⟨0,ih,0,(mem_letters S 0).mpr (.inl rfl), (zero_add _).symm⟩


private theorem word_sub {S : Finset G} {x y : Letter G} {m n : ℕ}
    (hx : x ∈ words S m) (hy : y ∈ words S n) :
    x - y ∈ words S (m+n) := by
  induction n generalizing y with
  | zero =>
    simp only [words,mem_singleton] at hy
    simpa only [add_zero, hy, sub_zero]
  | succ n ih =>
    obtain ⟨y,hy0,v,hv,rfl⟩ := (mem_words S n _).mp hy
    refine (mem_words S (m+n) _).mpr ⟨x-y, ih hy0, -v, ?_, by abel⟩
    rw [mem_letters] at hv ⊢
    rcases hv with rfl|⟨s,hs,rfl⟩|⟨s,hs,rfl⟩
    · exact .inl neg_zero
    · exact .inr (.inr ⟨s,hs,rfl⟩)
    · exact .inr (.inl ⟨s,hs,neg_neg _⟩)

private theorem letter_split (S : Finset G) (s : G) {x : Letter G}
    (hx : x ∈ letters (insert s S)) :
    ∃ y ∈ letters S, ∃ c : ℤ, -1 ≤ c ∧ c ≤ 1 ∧ x = y + c • (s,1) := by
  have h0 : (0 : Letter G) ∈ letters S := (mem_letters _ _).mpr (.inl rfl)
  rw [mem_letters] at hx
  rcases hx with rfl|⟨a,ha,rfl⟩|⟨a,ha,rfl⟩
  · exact ⟨0,h0,0,by decide,by decide,by simp only [zero_smul, add_zero]⟩
  · rcases mem_insert.mp ha with rfl|ha
    · exact ⟨0,h0,1,by decide,by decide,by simp only [one_smul, zero_add]⟩
    · exact ⟨_,(mem_letters _ _).mpr (.inr (.inl ⟨a,ha,rfl⟩)),0,
        by decide,by decide,by simp only [zero_smul, add_zero]⟩
  · rcases mem_insert.mp ha with rfl|ha
    · exact ⟨0,h0,-1,by decide,by decide,by simp⟩
    · exact ⟨_,(mem_letters _ _).mpr (.inr (.inr ⟨a,ha,rfl⟩)),0,
        by decide,by decide,by simp only [Prod.neg_mk, zero_smul, add_zero]⟩


private theorem word_split (S : Finset G) (s : G) {x : Letter G} {g : ℕ}
    (hx : x ∈ words (insert s S) g) :
    ∃ y ∈ words S g, ∃ c : ℤ, -(g:ℤ) ≤ c ∧ c ≤ g ∧ x = y + c • (s,1) := by
  induction g generalizing x with
  | zero =>
    simp only [words,mem_singleton] at hx
    exact ⟨0,word_zero _ _,0,by simp,by simp,by simp [hx]⟩
  | succ g ih =>
    obtain ⟨u,hu,v,hv,rfl⟩ := (mem_words _ _ _).mp hx
    obtain ⟨y,hy,c,h1,h2,rfl⟩ := ih hu
    obtain ⟨z,hz,a,h3,h4,rfl⟩ := letter_split S s hv
    refine ⟨y+z,(mem_words _ _ _).mpr ⟨y,hy,z,hz,rfl⟩,c+a, by omega, by omega, ?_⟩
    rw [add_smul]
    abel

/-- A short signed sum that is zero in the group has label zero modulo six. -/
public def Balanced (S : Finset G) (g : ℕ) :=
  ∀ x ∈ words S g, x.1 = 0 → x.2 = 0

public theorem balanced_empty (g : ℕ) : Balanced (∅ : Finset G) g := by
  have h (k : ℕ) (x : Letter G) (hx : x ∈ words ∅ k) : x = 0 := by
    induction k generalizing x with
    | zero => simpa only [words, mem_singleton] using hx
    | succ n ih =>
      obtain ⟨u,hu,v,hv,rfl⟩ := (mem_words _ _ _).mp hx
      rw [ih u hu,zero_add]
      simpa only [mem_letters, notMem_empty, false_and, exists_const, Prod.neg_mk, or_self,
          or_false] using hv
  intro x hx _
  rw [h _ _ hx]
  rfl


end Words

/-- When one more residue is chosen in a large prime field, we can maintain the
signed relation invariant by excluding at most this many residues. -/
public theorem Balanced.avoid {q g : ℕ} [Fact q.Prime] (hg : g < q)
    {S : Finset (ZMod q)} (h : Balanced S g) :
    ∃ B : Finset (ZMod q), B.card ≤ (2*g+1)*(2*S.card+1)^g ∧
      ∀ s ∉ B, Balanced (insert s S) g := by
  let I := Icc (-(g:ℤ)) g
  let f : ℤ × Letter (ZMod q) → ZMod q := fun p => -p.2.1 / (p.1 : ZMod q)
  let B := (I ×ˢ words S g).image f
  refine ⟨B, card_image_le.trans ?_, ?_⟩
  · rw [card_product]
    apply Nat.mul_le_mul _ (word_count S g)
    unfold I
    rw [Int.card_Icc]
    omega
  intro s hs x hx he
  obtain ⟨y,hy,c,h1,h2,rfl⟩ := word_split S s hx
  by_cases hc : c = 0
  · simp only [hc,zero_smul,add_zero] at he ⊢
    exact h y hy he
  have hq : (c : ZMod q) ≠ 0 := by
    rw [Ne, ZMod.intCast_zmod_eq_zero_iff_dvd]
    intro hd
    have hle := Int.natAbs_le_of_dvd_ne_zero hd hc
    omega
  simp only [Prod.fst_add, zsmul_eq_mul] at he
  apply (hs _).elim
  refine mem_image.mpr ⟨(c,y),mem_product.mpr ⟨mem_Icc.mpr ⟨h1,h2⟩, hy⟩, ?_⟩
  apply (div_eq_iff hq).mpr
  rw [mul_comm s, eq_comm, eq_neg_iff_add_eq_zero, add_comm]
  exact he


section Graphs

variable {G : Type} [AddCommGroup G] [DecidableEq G] {S : Finset G} {r : ℕ}

private theorem labels {x y : G} (h : Reach (fun x y => y - x ∈ S) r x y) :
    ∃ t : ZMod 6, (y-x,t) ∈ words S r := by
  induction r generalizing y with
  | zero =>
    have e : x = y := h
    exact ⟨0,by simp only [words, e, sub_self, mem_singleton, Prod.mk_eq_zero, and_self]⟩
  | succ r ih =>
    obtain ⟨z,hz,hzy⟩ := h
    obtain ⟨t,ht⟩ := ih hz
    rcases hzy with rfl|hy|hy
    · exact ⟨t, (mem_words _ _ _).mpr
        ⟨_,ht,0,(mem_letters _ _).mpr (.inl rfl), (add_zero _).symm⟩⟩
    · refine ⟨t+1, (mem_words _ _ _).mpr
        ⟨_,ht,(y-z,1),(mem_letters _ _).mpr (.inr (.inl ⟨_,hy,rfl⟩)), ?_⟩⟩
      exact Prod.ext (by simp only [Prod.mk_add_mk, sub_add_sub_cancel']) rfl
    · refine ⟨t-1, (mem_words _ _ _).mpr
        ⟨_,ht,-(z-y,1),(mem_letters _ _).mpr (.inr (.inr ⟨_,hy,rfl⟩)), ?_⟩⟩
      exact Prod.ext (by simp) (sub_eq_add_neg _ _)


/-- The path label gives a local height function. -/
public theorem Balanced.lift (h : Balanced S (2 * r + 1)) :
    LocalLift (fun x y => y-x ∈ S) r := by
  classical
  intro x
  let f (y : G) := if hy : Reach (fun a b => b-a ∈ S) r x y then (labels hy).choose else 0
  have hf (y : G) (hy : Reach (fun a b => b-a ∈ S) r x y) :
      (y-x,f y) ∈ words S r := by
    simpa [f,hy] using (labels hy).choose_spec
  refine ⟨f, ?_⟩
  intro y z hy hz hyz
  have hm := word_sub (hf y hy) (hf z hz)
  rw [two_mul] at h
  have he := h _ ((mem_words _ _ _).mpr
    ⟨_,hm,(z-y,1),(mem_letters _ _).mpr (.inr (.inl ⟨_,hyz,rfl⟩)),rfl⟩)
      (by simp)
  simp only [Prod.snd_add, Prod.snd_sub] at he
  rw [add_comm, ← add_sub_assoc] at he
  rw [add_comm, ← sub_eq_zero, ← neg_eq_zero, neg_sub]
  exact he

end Graphs


/-- Local lifts for each axis can be summed on a product graph. -/
public theorem lift_product {n r : ℕ} {V G : Fin n → Type} [∀ i, AddCommGroup (V i)]
    [∀ i, AddCommGroup (G i)] [∀ i, DecidableEq (G i)]
    (B : ∀ i, Finset (V i)) (f : ∀ i, V i →+ G i)
    (h : ∀ i, Balanced ((B i).image (f i)) (2 * r + 1)) :
    LocalLift (IntervalEdge B 0 n) r := by
  classical
  let R := IntervalEdge B 0 n
  let X := (i : Fin n) → V i
  let S (i : Fin n) := (B i).image (f i)
  let u (i : Fin n) (x : X) := f i (x i)
  have he (x y : X) (hxy : R x y) :
      ∃ i, u i y - u i x ∈ S i ∧ ∀ j, j ≠ i → u j x = u j y := by
    obtain ⟨i,_,_,s,hs,rfl⟩ := hxy
    exact ⟨i, mem_image.mpr ⟨s,hs,by simp [u]⟩,fun j hj => by simp [u,hj]⟩
  have hp (i : Fin n) (x y : X) (hxy : R x y) :
      Adj (fun a b => b-a ∈ S i) (u i x) (u i y) := by
    obtain ⟨j,hj,hother⟩ := he x y hxy
    by_cases hij : i = j
    · subst i; exact .inr (.inl hj)
    exact .inl (hother _ hij)
  have hr (i : Fin n) (x y : X) {k : ℕ} (hxy : Reach R k x y) :
      Reach (fun a b => b-a ∈ S i) k (u i x) (u i y) := by
    induction k generalizing y with
    | zero => exact congrArg (u i) (show x = y from hxy)
    | succ k ih =>
      obtain ⟨z,hz,hzy⟩ := hxy
      refine ⟨_,ih z hz, ?_⟩
      rcases hzy with rfl|hy|hy
      · exact .inl rfl
      · exact hp i _ _ hy
      · rcases hp i _ _ hy with e|e|e
        · exact .inl e.symm
        · exact .inr (.inr e)
        · exact .inr (.inl e)
  intro x
  choose v hv using fun i => (h i).lift (u i x)
  refine ⟨fun y => ∑ i, v i (u i y), ?_⟩
  intro y z hy hz hyz
  obtain ⟨i,hi,hother⟩ := he _ _ hyz
  rw [← sub_eq_iff_eq_add', ← sum_sub_distrib, sum_eq_single i]
  · rw [hv i _ _ (hr i x y hy) (hr i x z hz) hi,add_sub_cancel_left]
  · intro j _ hji
    rw [hother j hji,sub_self]
  exact fun hh => (hh (mem_univ i)).elim

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_013

-- Source: Bohr/Slices.lean
section _Consolidated_014

/-!
# Colouring a level in each prefix graph

This follows Sections 6.3 and 6.4 of *A Bohr recurrent set of integers with
a finitely colorable distance graph*, Hexagon 2612.01885v1 (Ryan Alweiss,
submitting contributor). Take the union of all prefix balls about centres
in one auxiliary component. Two such unions containing adjacent vertices
of the same positive level coincide. We may therefore choose a colouring
separately on each of these small sets. One further bit records a sign to
separate the suffix edges.

This proof was written by Codex (OpenAI GPT-6) under the direction of Evgenii Pavlov.
-/

namespace TopologyByExample.OpenProblems.Solutions.Bohr
noncomputable section

private abbrev Bits := Bool × Bool × Bool × Bool

variable {X : Type} {E : X → X → Prop} {p T : ℕ}

private def patch (A P : X → X → Prop) (n : ℕ) (x : X) : Set X :=
  ⋃ u : {u // ∃ r, Reach A r x u}, {y | Reach P n u.val y}

private theorem patch_mem {A P : X → X → Prop} {n : ℕ} {x y : X} (h : Reach P n y x) :
    y ∈ patch A P n x :=
  Set.mem_iUnion.mpr ⟨⟨x,0,rfl⟩, h.symm⟩

private theorem patch_eq {A P : X → X → Prop} {n : ℕ} {x y : X} (h : A x y) :
    patch A P n x = patch A P n y := by
  have he : Reach A 1 x y := ⟨x,rfl,Or.inr (Or.inl h)⟩
  ext z
  simp only [patch, Set.mem_iUnion]
  constructor
  · rintro ⟨⟨a,r,ha⟩,hz⟩
    exact ⟨⟨a,1 + r,he.symm.trans ha⟩,hz⟩
  · rintro ⟨⟨a,r,ha⟩,hz⟩
    exact ⟨⟨a,1 + r,he.trans ha⟩,hz⟩

private theorem patch_small [Finite X] {A P : X → X → Prop} {n : ℕ} {x : X}
    (ha : Nat.card {u // ∃ r, Reach A r x u} ≤ T)
    (hb : ∀ u, Nat.card {y // Reach P n u y} ≤ T) :
    (patch A P n x).ncard ≤ T * T := by
  classical
  let S := {u // ∃ r, Reach A r x u}
  let _ := Fintype.ofFinite S
  have hS : Fintype.card S ≤ T := by rwa [← Nat.card_eq_fintype_card]
  refine (Set.ncard_iUnion_le_of_fintype (fun u : S ↦ {y | Reach P n u.val y})).trans ?_
  refine (Finset.sum_le_sum (g := fun _ ↦ T) (fun i _ ↦ hb i.val)).trans ?_
  simpa only [Finset.sum_const, Finset.card_univ, Nat.nsmul_eq_mul] using Nat.mul_le_mul_right T hS

private theorem restrict_lift (h : LocalLift E p) (S : Set X) :
    LocalLift (fun x y : S ↦ E x.val y.val) p := by
  have proj (x y : S) (m : ℕ) (hxy : Reach (fun a b : S ↦ E a.val b.val) m x y) :
      Reach E m x.val y.val := by
    induction m generalizing y with
    | zero => exact congrArg Subtype.val (show x = y from hxy)
    | succ m ih =>
      obtain ⟨a,ha,he⟩ := hxy
      refine ⟨_,ih a ha,?_⟩
      exact he.imp (congrArg Subtype.val) id
  intro x
  obtain ⟨f,hf⟩ := h x.val
  exact ⟨fun y ↦ f y.val, fun y z hy hz ↦ hf _ _ (proj _ _ _ hy) (proj _ _ _ hz)⟩

private theorem on_patches [Finite X] (hl : LocalLift E (p ^ 3))
    (hsmall : ∀ (Y : Type) [Fintype Y] (r : Y → Y → Prop), Fintype.card Y ≤ T * T →
      LocalLift r (p ^ 3) → ∃ c : Y → Bits, ∀ x y, r x y → c x ≠ c y) (S : Set X) :
    ∃ c : X → Bits, S.ncard ≤ T * T → ∀ x ∈ S, ∀ y ∈ S, E x y → c x ≠ c y := by
  classical
  by_cases h : S.ncard ≤ T * T
  · let _ := Fintype.ofFinite S
    have hs : Fintype.card S ≤ T * T := by rw [← Nat.card_eq_fintype_card]; exact h
    obtain ⟨g,hg⟩ := hsmall S _ hs (restrict_lift hl S)
    refine ⟨fun x ↦ if hx : x ∈ S then g ⟨x,hx⟩ else default, fun _ x hx y hy he ↦ ?_⟩
    simpa only [dite_eq_left hx,dite_eq_left hy] using hg ⟨x,hx⟩ ⟨y,hy⟩ he
  exact ⟨fun _ ↦ default, fun hh ↦ (h hh).elim⟩


variable {n : ℕ} {V : Fin n → Type} [∀ i, AddCommGroup (V i)] [∀ i, Finite (V i)]

/-- The auxiliary components and their prefix balls may both be as large as T.
It suffices to colour graphs of size at most T squared. -/
public theorem colour_slices (hn : 0 < n) (B : ∀ i, Finset (V i))
    (F : Fin n → ((i : Fin n) → V i) → ℝ) (R : ℝ) (hr : 0 < R)
    (hs : ∀ i : Fin n, ∀ v w, IntervalEdge B (i.val + 1) n v w → |F i v + F i w| < R)
    (ha : ∀ k : Fin n, 0 < k.val → ∀ u,
      Nat.card {v // ∃ r, Reach (Aux B F R k) r u v} ≤ T)
    (hb : ∀ u, ∀ k : Fin n, Nat.card {v // Reach (IntervalEdge B 0 k.val) n u v} ≤ T)
    (hl : LocalLift (IntervalEdge B 0 n) (p ^ 3))
    (hsmall : ∀ (Y : Type) [Fintype Y] (r : Y → Y → Prop), Fintype.card Y ≤ T * T →
      LocalLift r (p ^ 3) → ∃ c : Y → Bool × Bool × Bool × Bool, ∀ x y, r x y → c x ≠ c y) :
    ∃ (t : ((i : Fin n) → V i) → Fin n) (h : ((i : Fin n) → V i) → Fin 32),
      ∀ i, ∀ s ∈ B i, ∀ v : (j : Fin n) → V j,
        let w := v + Pi.single i s
        (t v).val ≤ (t w).val + 1 ∧ (t w).val ≤ (t v).val + 1 ∧
        (t v = t w → t v ≠ i → h v ≠ h w) := by
  classical
  obtain ⟨t,ht,hsgn,hnear⟩ := levels hn hr hs
  have hcent (v : (j : Fin n) → V j) : ∃ u, 0 < (t v).val →
      Center B F R (t v) u ∧ Reach (IntervalEdge B 0 (t v).val) n v u := by
    by_cases h : 0 < (t v).val
    · obtain ⟨u,hu⟩ := hnear v h
      exact ⟨u,fun _ ↦ hu⟩
    exact ⟨v,fun hh ↦ (h hh).elim⟩
  choose u hu using hcent
  let P (v : (j : Fin n) → V j) :=
    patch (Aux B F R (t v)) (IntervalEdge B 0 (t v).val) n (u v)
  choose c hc using on_patches hl hsmall
  let a : Bits × Bool ≃ Fin 32 := Fintype.equivFinOfCardEq (by simp [Bits])
  refine ⟨t,fun v ↦ a (c (P v) v, decide (0 ≤ F (t v) v)), ?_⟩
  intro i s hsi v w
  have he : IntervalEdge B 0 n v w := ⟨i,Nat.zero_le _,i.isLt,s,hsi,rfl⟩
  refine ⟨(ht v w he).1,(ht v w he).2,?_⟩
  intro heq hne hec
  obtain ⟨hc',hbit⟩ := Prod.mk.inj (a.injective hec)
  rcases lt_or_gt_of_ne hne with hi | hi
  · apply hsgn v w heq ⟨i,hi,i.isLt,s,hsi,rfl⟩
    rw [← heq] at hbit
    simpa only [decide_eq_decide] using hbit
  have hk : 0 < (t v).val := by omega
  obtain ⟨h1,h2⟩ := hu v hk
  obtain ⟨h3,h4⟩ := hu w (heq ▸ hk)
  rw [← heq] at h3 h4
  have hadj : Reach (IntervalEdge B 0 (t v).val) 1 v w :=
    ⟨v,rfl,Or.inr (Or.inl ⟨i,Nat.zero_le _,hi,s,hsi,rfl⟩)⟩
  have huvw : Aux B F R (t v) (u v) (u w) :=
    ⟨h1,h3,((h2.symm.trans hadj).trans h4).mono (by omega)⟩
  have hP : P v = P w := by
    unfold P
    rw [← heq]
    exact patch_eq huvw
  have hw : w ∈ P w := patch_mem (hu w (heq ▸ hk)).2
  rw [← hP] at hc' hw
  exact hc _ (patch_small (ha _ hk (u v)) (fun z ↦ hb z (t v)))
    v (patch_mem h2) w hw he hc'

end
end TopologyByExample.OpenProblems.Solutions.Bohr

end _Consolidated_014
