/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Criterion
public import TopologyByExample.OpenProblems.Solutions.TbeOp1153.Circle
public import Mathlib.Data.Nat.Squarefree

/-!
# The squarefree-order torsion of the circle

Let `sqfTorsion` be the subgroup of the circle `ℝ / ℤ` of the elements of squarefree order, with
the subspace topology, and `SqfGroup` the same group written multiplicatively. This is the group
`G₂` of D. L. Grant and W. W. Comfort, *Products and cardinal invariants of minimal topological
groups*, Canad. Math. Bull. 29 (1986), 44–49, §4 (read): their Theorem 4.1 (p. 47) states that
every finite power of `G_r` (`r ≥ 2`) is minimal and that the countable power is not.

* `isMinimalGroup_fin_pi`: every finite power `Fin n → SqfGroup` (`n = 0` included) is minimal;
* `not_isMinimalGroup_nat_pi`: the countable power `ℕ → SqfGroup` is not minimal.

The proofs differ from Grant and Comfort's. For finite powers we use the minimality criterion of
`Criterion` together with the existence of prime-order elements in nontrivial closed subgroups of
tori (`Circle`), instead of the minimality of powers of the full torsion group. For the countable
power we use the closed subgroup `solenoid` of sequences `x` with `2 x₀ = 0` and `2 x_{j+1} = x_j`,
which meets the power only in `0` (its coordinates would be killed by `2^(j+1)` and by a squarefree
number, hence by `2`), instead of the closure of a cyclic group used in the paper. These arguments
were proposed by an AI model (OpenAI's Codex, GPT-6.2 Astra) asked for help on this problem, and
checked by the agents and by Lean. Not claimed as new; not checked by a human.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.TbeOp1153

open Topology Set Function TopologyByExample.OpenProblems

/-- The least common multiple of two squarefree natural numbers is squarefree. -/
theorem squarefree_lcm {d e : ℕ} (hd : Squarefree d) (he : Squarefree e) :
    Squarefree (d.lcm e) := by
  have hd0 : d ≠ 0 := by rintro rfl; exact not_squarefree_zero hd
  have he0 : e ≠ 0 := by rintro rfl; exact not_squarefree_zero he
  rw [Nat.squarefree_iff_factorization_le_one (Nat.lcm_ne_zero hd0 he0),
    Nat.factorization_lcm hd0 he0]
  intro p
  rw [Finsupp.sup_apply]
  exact sup_le ((Nat.squarefree_iff_factorization_le_one hd0).mp hd p)
    ((Nat.squarefree_iff_factorization_le_one he0).mp he p)

/-- The elements of the circle killed by a squarefree natural number. -/
def sqfTorsion : AddSubgroup Circ where
  carrier := {x | ∃ d : ℕ, Squarefree d ∧ d • x = 0}
  zero_mem' := ⟨1, squarefree_one, smul_zero 1⟩
  add_mem' := by
    rintro x y ⟨d, hd, hdx⟩ ⟨e, he, hey⟩
    refine ⟨d.lcm e, squarefree_lcm hd he, ?_⟩
    have hx : (d.lcm e) • x = 0 :=
      addOrderOf_dvd_iff_nsmul_eq_zero.mp
        ((addOrderOf_dvd_iff_nsmul_eq_zero.mpr hdx).trans (Nat.dvd_lcm_left d e))
    have hy : (d.lcm e) • y = 0 :=
      addOrderOf_dvd_iff_nsmul_eq_zero.mp
        ((addOrderOf_dvd_iff_nsmul_eq_zero.mpr hey).trans (Nat.dvd_lcm_right d e))
    rw [nsmul_add, hx, hy, add_zero]
  neg_mem' := by
    rintro x ⟨d, hd, hdx⟩
    exact ⟨d, hd, by rw [smul_neg, hdx, neg_zero]⟩

/-- An element killed by a prime lies in `sqfTorsion`. -/
theorem mem_sqfTorsion_of_prime {x : Circ} {p : ℕ} (hp : p.Prime) (hx : p • x = 0) :
    x ∈ sqfTorsion :=
  ⟨p, hp.prime.squarefree, hx⟩

/-- An element of `sqfTorsion` killed by a power of `2` is killed by `2`. -/
theorem two_nsmul_eq_zero {x : Circ} (hx : x ∈ sqfTorsion) {k : ℕ} (hk : 2 ^ k • x = 0) :
    2 • x = 0 := by
  obtain ⟨d, hd, hdx⟩ := hx
  have ho1 := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hdx
  have ho2 := addOrderOf_dvd_iff_nsmul_eq_zero.mpr hk
  obtain ⟨i, hi, hoi⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp ho2
  have hi1 : i ≤ 1 := by
    by_contra h
    have h4 : 2 * 2 ∣ d := by
      have : 2 * 2 ∣ 2 ^ i := by
        rw [← pow_two]; exact Nat.pow_dvd_pow 2 (by omega)
      exact this.trans (hoi ▸ ho1)
    exact absurd (Nat.isUnit_iff.mp (hd 2 h4)) (by norm_num)
  apply addOrderOf_dvd_iff_nsmul_eq_zero.mp
  rw [hoi]
  exact (Nat.pow_dvd_pow 2 hi1).trans (by norm_num)

/-- The squarefree-order torsion is dense in the circle. -/
theorem dense_sqfTorsion : Dense (sqfTorsion : Set Circ) := by
  let π := QuotientAddGroup.mk' (AddSubgroup.zmultiples (1 : ℝ))
  let P : AddSubgroup ℝ := sqfTorsion.comap π
  have hinv : ∀ p : ℕ, p.Prime → (1 / p : ℝ) ∈ P := by
    intro p hp
    have hz : (p : ℝ) * (1 / p) = 1 ∨ (p : ℝ) * (1 / p) = -1 :=
      Or.inl (mul_one_div_cancel (by exact_mod_cast hp.ne_zero))
    exact mem_sqfTorsion_of_prime hp (nsmul_coe_eq_zero_and_ne hp hz).1
  have hP : Dense (P : Set ℝ) := by
    refine P.dense_of_no_min ?_ ?_
    · rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
      exact ⟨⟨1 / 2, hinv 2 Nat.prime_two⟩, fun h => by
        have := congrArg Subtype.val h; norm_num at this⟩
    · rintro ⟨a, ⟨-, ha0⟩, hmin⟩
      obtain ⟨p, hp1, hp⟩ := Nat.exists_infinite_primes (⌈1 / a⌉₊ + 1)
      have hpa : 1 / a < p := by
        have := Nat.le_ceil (1 / a)
        have : (⌈1 / a⌉₊ : ℝ) + 1 ≤ p := by exact_mod_cast hp1
        linarith
      have hp0 : (0 : ℝ) < p := by exact_mod_cast hp.pos
      have hlt : 1 / (p : ℝ) < a := by
        rw [div_lt_iff₀ hp0]; rw [div_lt_iff₀ ha0] at hpa; linarith
      exact absurd (hmin ⟨hinv p hp, by positivity⟩) (not_le.mpr hlt)
  have hsurj : Surjective π := QuotientAddGroup.mk'_surjective _
  refine (hsurj.denseRange.dense_image (AddCircle.continuous_mk' 1) hP).mono ?_
  rintro _ ⟨x, hx, rfl⟩
  exact hx

/-- Powers of the circle, written multiplicatively, are Hausdorff (a local instance: Mathlib has
no `T2Space` instance for `Multiplicative`). -/
local instance t2Space_multiplicative_pi (ι : Type) : T2Space (Multiplicative (ι → Circ)) :=
  inferInstanceAs (T2Space (ι → Circ))

/-- The squarefree-order torsion of the circle, as a multiplicative group (with the subspace
topology). -/
abbrev SqfGroup : Type := Multiplicative sqfTorsion

/-- The coordinatewise inclusion of a power of `SqfGroup` into the corresponding power of the
circle, written multiplicatively. -/
def powIncl (ι : Type) : (ι → SqfGroup) →* Multiplicative (ι → Circ) where
  toFun x := Multiplicative.ofAdd fun i => ((Multiplicative.toAdd (x i) : sqfTorsion) : Circ)
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The coordinates of `powIncl ι x` are those of `x`. -/
theorem powIncl_apply (ι : Type) (x : ι → SqfGroup) (i : ι) :
    Multiplicative.toAdd (powIncl ι x) i = ((Multiplicative.toAdd (x i) : sqfTorsion) : Circ) :=
  rfl

/-- `powIncl ι` is inducing (the product topology is the subspace topology). -/
theorem isInducing_powIncl (ι : Type) : IsInducing (powIncl ι) := by
  have : IsInducing (Pi.map fun _ : ι => fun y : SqfGroup =>
      ((Multiplicative.toAdd y : sqfTorsion) : Circ)) :=
    IsInducing.piMap fun _ => IsInducing.subtypeVal.comp IsInducing.id
  exact this

/-- `powIncl ι` is injective. -/
theorem injective_powIncl (ι : Type) : Injective (powIncl ι) := by
  intro x y h
  funext i
  have := congrFun (congrArg Multiplicative.toAdd h) i
  exact congrArg Multiplicative.ofAdd (Subtype.ext this)

/-- `powIncl ι` is continuous. -/
theorem continuous_powIncl (ι : Type) : Continuous (powIncl ι) :=
  (isInducing_powIncl ι).continuous

/-- `powIncl ι` has dense range, since `sqfTorsion` is dense in the circle. -/
theorem denseRange_powIncl (ι : Type) : DenseRange (powIncl ι) := by
  have hd : Dense (univ.pi fun _ : ι => (sqfTorsion : Set Circ)) :=
    dense_pi univ fun _ _ => dense_sqfTorsion
  refine hd.mono ?_
  intro x hx
  exact ⟨fun i => Multiplicative.ofAdd ⟨x i, hx i trivial⟩, rfl⟩

/-- Every finite power of `SqfGroup` is a minimal group. -/
theorem isMinimalGroup_fin_pi (n : ℕ) : IsMinimalGroup (Fin n → SqfGroup) := by
  refine isMinimalGroup_of_forall_closedSubgroup (powIncl (Fin n)) (isInducing_powIncl _)
    (injective_powIncl _) fun H hH hne => ?_
  let H' : AddSubgroup (Fin n → Circ) := AddSubgroup.toSubgroup.symm H
  have hmem : ∀ x, x ∈ H' ↔ Multiplicative.ofAdd x ∈ H := fun _ => Iff.rfl
  have hH' : IsClosed (H' : Set (Fin n → Circ)) := hH.preimage continuous_ofAdd
  have hne' : H' ≠ ⊥ := by
    intro h
    apply hne
    rw [eq_bot_iff]
    intro x hx
    have : Multiplicative.toAdd x ∈ H' := hx
    rw [h, AddSubgroup.mem_bot] at this
    exact (Subgroup.mem_bot).mpr this
  obtain ⟨h, hh, h0, p, hp, hph⟩ := exists_prime_nsmul_eq_zero_pi n H' hH' hne'
  have hmemT : ∀ i, h i ∈ sqfTorsion := fun i =>
    mem_sqfTorsion_of_prime hp (by simpa using congrFun hph i)
  refine ⟨fun i => Multiplicative.ofAdd ⟨h i, hmemT i⟩, fun h1 => h0 ?_, (hmem h).mp hh⟩
  funext i
  have := congrArg (fun y => ((Multiplicative.toAdd (y i) : sqfTorsion) : Circ)) h1
  exact this

/-- The closed subgroup of `ℕ → ℝ/ℤ` of sequences `x` with `2 x₀ = 0` and `2 x_{j+1} = x_j`. -/
def solenoid : AddSubgroup (ℕ → Circ) where
  carrier := {x | 2 • x 0 = 0 ∧ ∀ j, 2 • x (j + 1) = x j}
  zero_mem' := ⟨smul_zero 2, fun _ => smul_zero 2⟩
  add_mem' := by
    rintro x y ⟨hx0, hx⟩ ⟨hy0, hy⟩
    exact ⟨by simp [hx0, hy0], fun j => by simp [hx j, hy j]⟩
  neg_mem' := by
    rintro x ⟨hx0, hx⟩
    exact ⟨by simp [hx0], fun j => by simp [hx j]⟩

/-- The solenoid is closed. -/
theorem isClosed_solenoid : IsClosed (solenoid : Set (ℕ → Circ)) := by
  have h0 : IsClosed {x : ℕ → Circ | 2 • x 0 = 0} :=
    isClosed_eq ((continuous_apply 0).nsmul 2) continuous_const
  have h1 : IsClosed {x : ℕ → Circ | ∀ j, 2 • x (j + 1) = x j} := by
    simp only [ofPred_forall]
    exact isClosed_iInter fun j =>
      isClosed_eq ((continuous_apply (j + 1)).nsmul 2) (continuous_apply j)
  exact h0.inter h1

/-- The solenoid is nontrivial: it contains `(1/2, 1/4, 1/8, …)`. -/
theorem solenoid_ne_bot : solenoid ≠ ⊥ := by
  rw [AddSubgroup.ne_bot_iff_exists_ne_zero]
  let a : ℕ → Circ := fun j => ((1 / 2 ^ (j + 1) : ℝ) : Circ)
  have hz : (2 : ℕ) * (1 / 2 : ℝ) = 1 ∨ (2 : ℕ) * (1 / 2 : ℝ) = -1 := Or.inl (by norm_num)
  have ha : a ∈ solenoid := by
    refine ⟨?_, fun j => ?_⟩
    · simpa [a] using (nsmul_coe_eq_zero_and_ne Nat.prime_two hz).1
    · simp only [a]
      rw [← AddCircle.coe_nsmul, nsmul_eq_mul]
      congr 1
      rw [pow_succ 2 (j + 1)]
      push_cast
      field_simp
  refine ⟨⟨a, ha⟩, fun h => ?_⟩
  have h0 := congrFun (congrArg Subtype.val h) 0
  exact (nsmul_coe_eq_zero_and_ne Nat.prime_two hz).2 (by simpa [a] using h0)

/-- An element of the solenoid has its `j`-th coordinate killed by `2 ^ (j + 1)`. -/
theorem pow_nsmul_eq_zero_of_mem_solenoid {x : ℕ → Circ} (hx : x ∈ solenoid) :
    ∀ j, 2 ^ (j + 1) • x j = 0
  | 0 => by simpa using hx.1
  | j + 1 => by
    rw [pow_succ', mul_nsmul, hx.2 j]
    exact pow_nsmul_eq_zero_of_mem_solenoid hx j

/-- The solenoid meets the countable power of `sqfTorsion` only in `0`. -/
theorem eq_zero_of_mem_solenoid {x : ℕ → Circ} (hx : x ∈ solenoid)
    (hT : ∀ j, x j ∈ sqfTorsion) : x = 0 := by
  have h2 : ∀ j, 2 • x j = 0 := fun j =>
    two_nsmul_eq_zero (hT j) (pow_nsmul_eq_zero_of_mem_solenoid hx j)
  funext j
  rw [Pi.zero_apply, ← hx.2 j, h2 (j + 1)]

/-- The countable power of `SqfGroup` is not a minimal group. -/
theorem not_isMinimalGroup_nat_pi : ¬ IsMinimalGroup (ℕ → SqfGroup) := by
  let N : Subgroup (Multiplicative (ℕ → Circ)) := AddSubgroup.toSubgroup solenoid
  have hN : IsClosed (N : Set (Multiplicative (ℕ → Circ))) :=
    isClosed_solenoid.preimage continuous_toAdd
  have hne : N ≠ ⊥ := by
    intro h
    apply solenoid_ne_bot
    rw [eq_bot_iff]
    intro x hx
    have : Multiplicative.ofAdd x ∈ N := hx
    rw [h, Subgroup.mem_bot] at this
    exact (AddSubgroup.mem_bot).mpr (congrArg Multiplicative.toAdd this)
  refine not_isMinimalGroup_of_closedSubgroup (powIncl ℕ) (continuous_powIncl ℕ)
    (denseRange_powIncl ℕ) N hN hne fun d hd => ?_
  have h0 := eq_zero_of_mem_solenoid (x := Multiplicative.toAdd (powIncl ℕ d)) hd
    fun j => (Multiplicative.toAdd (d j)).property
  funext j
  have := congrFun h0 j
  exact congrArg Multiplicative.ofAdd (Subtype.ext this)

end TopologyByExample.OpenProblems.Solutions.TbeOp1153
