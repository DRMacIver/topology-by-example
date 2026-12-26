/-
Copyright (c) 2026 Deklan Webster. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Deklan Webster
-/
module

public import TopologyByExample.OpenProblems.Resolved.HeisGroup
import Mathlib.Algebra.MvPolynomial.Cardinal
import Mathlib.Algebra.Ring.Subring.Basic
import Mathlib.Analysis.Real.Cardinality
import Mathlib.RingTheory.Adjoin.Basic
import Mathlib.Topology.MetricSpace.Perfect
import Mathlib.Tactic

/-!
# Local automorphisms of the integral Heisenberg group do not invert a generic element

Let `g` be an element of the Heisenberg group over the `2`-adic integers whose coordinates are
sufficiently independent. A map of the form `x ↦ g φ(x)`, where `φ` is a continuous extension of
a partial endomorphism of the integral Heisenberg group, cannot send the integral coset of `g` to
the integral elements: `φ` would be inversion modulo the centre, and hence the identity on the
centre.

This file was written by Claude Opus 5.6 (Anthropic's AI model) working under the direction of
Deklan Webster.
-/

open Set Topology

namespace TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold

/-- The inclusion of the integral Heisenberg group in the one over a ring. -/
public abbrev intMap (R : Type*) [CommRing R] : Heis ℤ →* Heis R := Heis.map (Int.castRingHom R)

/-- An element of the `2`-adic Heisenberg group with independent coordinates. -/
public structure Generic (g : Heis ℤ_[2]) : Prop where
  /-- The first two coordinates and `1` are linearly independent over the integers. -/
  lin : ∀ a b c : ℤ, (a : ℤ_[2]) * g.a + b * g.b = c → a = 0 ∧ b = 0
  /-- No nonzero multiple of the central coordinate is a polynomial in the others. -/
  cen : ∀ n : ℤ, n ≠ 0 → (n : ℤ_[2]) * g.c ∉ Algebra.adjoin ℤ ({g.a, g.b} : Set ℤ_[2])

private theorem uncountable_padicInt : ¬ (univ : Set ℤ_[2]).Countable := by
  intro h
  have hp : Perfect (univ : Set ℤ_[2]) := by
    refine ⟨isClosed_univ, ?_⟩
    rw [preperfect_iff_nhds]
    intro x _ U hU
    obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hU
    obtain ⟨n, hn⟩ := PadicInt.exists_pow_neg_lt 2 hε
    refine ⟨x + 2 ^ n, ⟨hb ?_, mem_univ _⟩, ?_⟩
    · rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left]
      rw [norm_pow]
      have : ‖(2 : ℤ_[2])‖ = 2⁻¹ := by exact_mod_cast PadicInt.norm_p (p := 2)
      rw [this, inv_pow]
      simpa using hn
    · simp
  obtain ⟨f, -, -, hf⟩ := hp.exists_nat_bool_injection univ_nonempty
  have : Countable ℤ_[2] := countable_univ_iff.1 h
  have h2 := Cardinal.mk_le_aleph0_iff.2 hf.countable
  have h3 := Cardinal.cantor Cardinal.aleph0
  simp only [Cardinal.mk_pi, Cardinal.mk_bool, Cardinal.prod_const, Cardinal.lift_id,
    Cardinal.mk_nat] at h2
  exact absurd h2 h3.not_ge

private theorem exists_avoiding (S : Set ℤ_[2]) (hS : S.Countable) :
    ∃ x : ℤ_[2], ∀ n : ℤ, n ≠ 0 → (n : ℤ_[2]) * x ∉ S := by
  by_contra! h
  refine uncountable_padicInt (Countable.mono (s₂ := ⋃ n : {n : ℤ // n ≠ 0},
    (fun x : ℤ_[2] ↦ (n.val : ℤ_[2]) * x) ⁻¹' S) ?_ ?_)
  · intro x _
    obtain ⟨n, hn, hx⟩ := h x
    exact mem_iUnion.2 ⟨⟨n, hn⟩, hx⟩
  · refine countable_iUnion fun n ↦ hS.preimage ?_
    exact mul_right_injective₀ (by exact_mod_cast n.property)

private theorem countable_adjoin (α β : ℤ_[2]) :
    (Algebra.adjoin ℤ ({α, β} : Set ℤ_[2]) : Set ℤ_[2]).Countable := by
  rw [Algebra.adjoin_eq_range]
  have : Countable (MvPolynomial ({α, β} : Set ℤ_[2]) ℤ) := by
    refine Cardinal.mk_le_aleph0_iff.1 ((MvPolynomial.cardinalMk_le_max).trans ?_)
    simp
  exact countable_range _

/-- Generic elements exist. -/
public theorem exists_generic : ∃ g : Heis ℤ_[2], Generic g := by
  obtain ⟨α, hα⟩ := exists_avoiding (range (Int.cast : ℤ → ℤ_[2])) (countable_range _)
  obtain ⟨β, hβ⟩ := exists_avoiding (Algebra.adjoin ℤ ({α, α} : Set ℤ_[2])) (countable_adjoin _ _)
  obtain ⟨ζ, hζ⟩ := exists_avoiding (Algebra.adjoin ℤ ({α, β} : Set ℤ_[2])) (countable_adjoin _ _)
  refine ⟨⟨α, β, ζ⟩, ?_, hζ⟩
  intro a b c h
  simp only at h
  have hb : b = 0 := by
    by_contra hb
    refine hβ b hb ?_
    have : (b : ℤ_[2]) * β = c - a * α := by linear_combination h
    rw [this]
    exact sub_mem (intCast_mem _ _)
      (mul_mem (intCast_mem _ _) (Algebra.subset_adjoin (by simp)))
  refine ⟨?_, hb⟩
  by_contra ha
  exact hα a ha ⟨c, by rw [← h, hb]; simp⟩

private theorem pow_a {R : Type*} [CommRing R] (x : Heis R) (n : ℕ) : (x ^ n).a = n * x.a := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, Heis.mul_a, ih]; push_cast; ring

private theorem pow_b {R : Type*} [CommRing R] (x : Heis R) (n : ℕ) : (x ^ n).b = n * x.b := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, Heis.mul_b, ih]; push_cast; ring

private theorem pow_c {R : Type*} [CommRing R] (x : Heis R) (hx : x.a * x.b = 0) (n : ℕ) :
    (x ^ n).c = n * x.c := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ, Heis.mul_c, ih, pow_a]; push_cast; linear_combination (n : R) * hx

/-- The integral elements all of whose coordinates are divisible by `m`. -/
@[expose] public def Cong (m : ℕ) (γ : Heis ℤ) : Prop :=
  (m : ℤ) ∣ γ.a ∧ (m : ℤ) ∣ γ.b ∧ (m : ℤ) ∣ γ.c

private theorem eq_of_nat (f g : ℤ_[2] × ℤ_[2] × ℤ_[2] → ℤ_[2]) (hf : Continuous f)
    (hg : Continuous g) (h : ∀ i j k : ℕ, f (i, j, k) = g (i, j, k)) : f = g := by
  have hd := (PadicInt.denseRange_natCast (p := 2)).prodMap
    ((PadicInt.denseRange_natCast (p := 2)).prodMap (PadicInt.denseRange_natCast (p := 2)))
  exact hd.equalizer hf hg (funext fun x ↦ h x.1 x.2.1 x.2.2)

/-- A continuous map which on a congruence subgroup of the integral Heisenberg group is `g φ` for
a homomorphism `φ` to the integral group does not send an element of the integral coset of a
generic `g` in the closure of the congruence subgroup to an integral element. -/
public theorem no_inversion {g : Heis ℤ_[2]} (hg : Generic g) {m : ℕ} (hm : m ≠ 0)
    (ρ : Heis ℤ_[2] → Heis ℤ_[2]) (hρ : Continuous ρ) (φ : Heis ℤ → Heis ℤ)
    (hφ : ∀ γ γ', Cong m γ → Cong m γ' → φ (γ * γ') = φ γ * φ γ')
    (hρφ : ∀ γ, Cong m γ → ρ (intMap _ γ) = g * intMap _ (φ γ))
    (x y z : ℤ_[2]) (γ₀ γ₁ : Heis ℤ) (h₀ : (⟨m * x, m * y, m * z⟩ : Heis ℤ_[2]) = g * intMap _ γ₀)
    (h₁ : ρ ⟨m * x, m * y, m * z⟩ = intMap _ γ₁) : False := by
  have hm' : (m : ℤ) ≠ 0 := by exact_mod_cast hm
  have hmp : (m : ℤ_[2]) ≠ 0 := by exact_mod_cast hm
  -- the images of the generators
  have cong : ∀ i j k : ℕ, Cong m ⟨m * i, m * j, m * k⟩ := fun i j k ↦
    ⟨dvd_mul_right _ _, dvd_mul_right _ _, dvd_mul_right _ _⟩
  have h1 : φ 1 = 1 := by
    have h := hφ 1 1 (by simp [Cong]) (by simp [Cong])
    simpa using h
  have h10 : φ ⟨0, 0, 0⟩ = 1 := h1
  obtain ⟨P, hP⟩ : ∃ P, P = φ ⟨m, 0, 0⟩ := ⟨_, rfl⟩
  obtain ⟨Q, hQ⟩ : ∃ Q, Q = φ ⟨0, m, 0⟩ := ⟨_, rfl⟩
  obtain ⟨R, hR⟩ : ∃ R, R = φ ⟨0, 0, m⟩ := ⟨_, rfl⟩
  have cP : ∀ n : ℕ, Cong m ⟨m * n, 0, 0⟩ := fun n ↦ by simpa using cong n 0 0
  have cQ : ∀ n : ℕ, Cong m ⟨0, m * n, 0⟩ := fun n ↦ by simpa using cong 0 n 0
  have cR : ∀ n : ℕ, Cong m ⟨0, 0, m * n⟩ := fun n ↦ by simpa using cong 0 0 n
  have powP : ∀ n : ℕ, φ ⟨m * n, 0, 0⟩ = P ^ n := by
    intro n
    induction n with
    | zero => simpa using h10
    | succ n ih =>
      rw [pow_succ, ← ih, hP, ← hφ _ _ (cP n) (by simpa using cP 1)]
      congr 1
  have powQ : ∀ n : ℕ, φ ⟨0, m * n, 0⟩ = Q ^ n := by
    intro n
    induction n with
    | zero => simpa using h10
    | succ n ih =>
      rw [pow_succ, ← ih, hQ, ← hφ _ _ (cQ n) (by simpa using cQ 1)]
      congr 1; ext <;> simp [mul_add]
  have powR : ∀ n : ℕ, φ ⟨0, 0, m * n⟩ = R ^ n := by
    intro n
    induction n with
    | zero => simpa using h10
    | succ n ih =>
      rw [pow_succ, ← ih, hR, ← hφ _ _ (cR n) (by simpa using cR 1)]
      congr 1
  have value : ∀ i j k : ℕ, φ ⟨m * i, m * j, m * k⟩ = Q ^ j * P ^ i * R ^ k := by
    intro i j k
    rw [← powP, ← powQ, ← powR, ← hφ _ _ (cQ j) (cP i), ← hφ _ _ _ (cR k)]
    · congr 1; ext <;> simp
    · convert! cong i j 0 using 1; ext <;> simp
  -- the commutator relation
  have comm : P * Q = Q * P * R ^ m := by
    have h := value 1 1 m
    rw [pow_one, pow_one] at h
    rw [← h, hP, hQ, ← hφ _ _ (by simpa using cP 1) (by simpa using cQ 1)]
    congr 1; ext <;> simp
  have ra : R.a = 0 := by
    have h := congrArg Heis.a comm
    simp only [Heis.mul_a, pow_a] at h
    exact (mul_eq_zero.1 (by linear_combination -h : (m : ℤ) * R.a = 0)).resolve_left hm'
  have rb : R.b = 0 := by
    have h := congrArg Heis.b comm
    simp only [Heis.mul_b, pow_b] at h
    exact (mul_eq_zero.1 (by linear_combination -h : (m : ℤ) * R.b = 0)).resolve_left hm'
  have rc : (m : ℤ) * R.c = P.a * Q.b - Q.a * P.b := by
    have h := congrArg Heis.c comm
    simp only [Heis.mul_c, pow_b, pow_c R (by simp [ra])] at h
    rw [rb] at h
    linear_combination -h
  -- the values of `ρ` on the congruence subgroup
  have hval : ∀ i j k : ℕ, ρ ⟨m * (i : ℤ_[2]), m * (j : ℤ_[2]), m * (k : ℤ_[2])⟩ =
      g * intMap _ (Q ^ j * P ^ i * R ^ k) := by
    intro i j k
    rw [← value, ← hρφ _ (cong i j k)]
    congr 1; ext <;> simp
  have fa := congrFun (eq_of_nat (fun t ↦ (ρ ⟨m * t.1, m * t.2.1, m * t.2.2⟩).a)
    (fun t ↦ g.a + (t.2.1 * Q.a + t.1 * P.a)) (by fun_prop) (by fun_prop) (by
      intro i j k
      simp only [hval]
      simp [pow_a, ra])) (x, y, z)
  have fb := congrFun (eq_of_nat (fun t ↦ (ρ ⟨m * t.1, m * t.2.1, m * t.2.2⟩).b)
    (fun t ↦ g.b + (t.2.1 * Q.b + t.1 * P.b)) (by fun_prop) (by fun_prop) (by
      intro i j k
      simp only [hval]
      simp [pow_b, rb])) (x, y, z)
  have ea := congrArg Heis.a h₀
  have eb := congrArg Heis.b h₀
  have ec := congrArg Heis.c h₀
  simp only [h₁, Heis.map_a, Heis.map_b, Heis.map_c, Heis.mul_a, Heis.mul_b, Heis.mul_c,
    eq_intCast] at fa fb ea eb ec
  obtain ⟨pa, qa⟩ := hg.lin (m + P.a) Q.a (m * γ₁.a - γ₀.b * Q.a - γ₀.a * P.a) (by
    push_cast; linear_combination -(m : ℤ_[2]) * fa - (Q.a : ℤ_[2]) * eb - (P.a : ℤ_[2]) * ea)
  obtain ⟨pb, qb⟩ := hg.lin P.b (m + Q.b) (m * γ₁.b - γ₀.b * Q.b - γ₀.a * P.b) (by
    push_cast; linear_combination -(m : ℤ_[2]) * fb - (Q.b : ℤ_[2]) * eb - (P.b : ℤ_[2]) * ea)
  have pa' : P.a = -m := by linear_combination pa
  have qb' : Q.b = -m := by linear_combination qb
  have rc' : R.c = m := by
    refine mul_left_cancel₀ hm' ?_
    rw [rc, pa', qb', pb]; ring
  have fc := congrFun (eq_of_nat (fun t ↦ (ρ ⟨m * t.1, m * t.2.1, m * t.2.2⟩).c)
    (fun t ↦ g.c + (t.2.1 * Q.c + t.1 * P.c + t.2.2 * m) + g.a * (-(t.2.1 * m)))
    (by fun_prop) (by fun_prop) (by
      intro i j k
      simp only [hval, Heis.mul_c, Heis.map_c, Heis.map_b, Heis.mul_b, Heis.mul_a, pow_a, pow_b,
        pow_c R (by simp [ra]), pow_c Q (by simp [qa]), pow_c P (by simp [pb]), rb, rc', qa, pb,
        qb']
      simp)) (x, y, z)
  simp only [h₁, Heis.map_c, eq_intCast] at fc
  refine hg.cen (2 * m) (by simpa using hm) ?_
  have key : ((2 * m : ℤ) : ℤ_[2]) * g.c = ((m * γ₁.c - γ₀.b * Q.c - γ₀.a * P.c - m * γ₀.c : ℤ)) -
      Q.c * g.b - P.c * g.a - m * γ₀.b * g.a + m * g.a * (g.b + γ₀.b) := by
    push_cast
    linear_combination -(m : ℤ_[2]) * fc - (Q.c : ℤ_[2]) * eb - (P.c : ℤ_[2]) * ea -
      (m : ℤ_[2]) * ec + (m : ℤ_[2]) * g.a * eb
  rw [key]
  have mA : g.a ∈ Algebra.adjoin ℤ ({g.a, g.b} : Set ℤ_[2]) := Algebra.subset_adjoin (by simp)
  have mB : g.b ∈ Algebra.adjoin ℤ ({g.a, g.b} : Set ℤ_[2]) := Algebra.subset_adjoin (by simp)
  have mZ (n : ℤ) : (n : ℤ_[2]) ∈ Algebra.adjoin ℤ ({g.a, g.b} : Set ℤ_[2]) := intCast_mem _ n
  have mN (n : ℕ) : (n : ℤ_[2]) ∈ Algebra.adjoin ℤ ({g.a, g.b} : Set ℤ_[2]) := natCast_mem _ n
  exact add_mem (sub_mem (sub_mem (sub_mem (mZ _) (mul_mem (mZ _) mB)) (mul_mem (mZ _) mA))
    (mul_mem (mul_mem (mN _) (mZ _)) mA))
    (mul_mem (mul_mem (mN _) mA) (add_mem mB (mZ _)))

end TopologyByExample.OpenProblems.Resolved.HeisenbergNilmanifold
