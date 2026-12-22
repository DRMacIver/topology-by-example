/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: A. Dabrowski, Lucas Wiman
-/
module

public import Mathlib.Algebra.Exact.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Data.Finset.Lattice.Fold
public import Mathlib.Order.Filter.AtTopBot.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.Topology.Compactification.OnePoint.Sphere
public import Mathlib.Topology.Homotopy.Basic

/-!
# `HSFormal.Layer007`

DAG-level consolidated bundle of 3 module(s) for parallel build speed.

This file was consolidated by Antigravity (Google's AI model) working under the
direction of David R. MacIver, who reviews it and is responsible for it.
-/

-- Source: HSFormal.AlgebraicReduction
section _Consolidated_001

@[expose] public section

/-!
# Integer arithmetic in the proposed Hilbert–Smith proof

This module isolates the arithmetic used in manuscript Lemma 3.1, Theorem 6.3,
and the final tail contradiction in Section 12.  It does not construct the
controlled L-theory class required to apply that arithmetic to a group action.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

namespace HSFormal

open Filter Polynomial

/-- Manuscript Lemma 3.1 in polynomial form. A polynomial with integer
coefficients that vanishes at a primitive root of prime-power order has
`p`-divisible value at one. The exponent `k + 1` includes exactly the nontrivial
prime-power cyclic groups used by the manuscript's index-`p` subgroups. -/
theorem prime_dvd_eval_one_of_primitive_root
    (p k : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1))) (F : ℤ[X])
    (hzero : aeval ζ F = 0) : (p : ℤ) ∣ F.eval 1 := by
  let : Fact p.Prime := ⟨hp⟩
  have hpos : 0 < p ^ (k + 1) := pow_pos hp.pos _
  have hdiv : cyclotomic (p ^ (k + 1)) ℤ ∣ F := by
    rw [cyclotomic_eq_minpoly hζ hpos]
    exact minpoly.isIntegrallyClosed_dvd (hζ.isIntegral hpos) hzero
  obtain ⟨Q, hQ⟩ := hdiv
  rw [hQ, eval_mul, eval_one_cyclotomic_prime_pow]
  exact dvd_mul_right _ _

/-- The integer multiplicities of a virtual cyclic character, packaged as a
polynomial. Negative coefficients are allowed, as for signature characters. -/
def cyclicSignaturePolynomial {n : ℕ} (multiplicity : Fin n → ℤ) : ℤ[X] :=
  ∑ j, C (multiplicity j) * X ^ (j : ℕ)

/-- The dimension of a virtual character is the sum of its integer
multiplicities. -/
theorem cyclicSignaturePolynomial_eval_one {n : ℕ}
    (multiplicity : Fin n → ℤ) :
    (cyclicSignaturePolynomial multiplicity).eval 1 = ∑ j, multiplicity j := by
  simp only [cyclicSignaturePolynomial, eq_intCast, eval_finsetSum, eval_mul, eval_intCast,
      Int.cast_eq, eval_pow, eval_X, one_pow, mul_one]

/-- Evaluating the multiplicity polynomial at the generator's root of unity
computes the corresponding virtual cyclic character value. -/
theorem cyclicSignaturePolynomial_aeval {n : ℕ}
    (multiplicity : Fin n → ℤ) (ζ : ℂ) :
    aeval ζ (cyclicSignaturePolynomial multiplicity) =
      ∑ j, (multiplicity j : ℂ) * ζ ^ (j : ℕ) := by
  simp only [cyclicSignaturePolynomial, eq_intCast, map_sum, map_mul, map_intCast, map_pow, aeval_X]

/-- Manuscript Lemma 3.1 for the integral multiplicities of a virtual cyclic
signature character. -/
theorem prime_dvd_sum_of_character_vanishes
    (p k : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1)))
    (multiplicity : Fin (p ^ (k + 1)) → ℤ)
    (hzero : (∑ j, (multiplicity j : ℂ) * ζ ^ (j : ℕ)) = 0) :
    (p : ℤ) ∣ ∑ j, multiplicity j := by
  have hpoly : aeval ζ (cyclicSignaturePolynomial multiplicity) = 0 := by
    simpa only [cyclicSignaturePolynomial_aeval] using hzero
  simpa only [cyclicSignaturePolynomial_eval_one] using
    prime_dvd_eval_one_of_primitive_root p k hp ζ hζ _ hpoly

/-- The scalar factor left by the proposed nilpotence argument cannot annihilate
a nonzero complex character value. -/
theorem character_vanishes_of_prime_power_annihilation
    (p s : ℕ) (hp : p.Prime) (z : ℂ)
    (h : (p : ℂ) ^ s * z = 0) : z = 0 := by
  apply (mul_eq_zero.mp h).resolve_left
  exact pow_ne_zero s (Nat.cast_ne_zero.mpr hp.ne_zero)

/-- The arithmetic implication of the character relation appearing in
manuscript Theorem 6.3. -/
theorem prime_dvd_sum_of_character_annihilation
    (p k s : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1)))
    (multiplicity : Fin (p ^ (k + 1)) → ℤ)
    (hzero : (p : ℂ) ^ s *
      (∑ j, (multiplicity j : ℂ) * ζ ^ (j : ℕ)) = 0) :
    (p : ℤ) ∣ ∑ j, multiplicity j := by
  exact prime_dvd_sum_of_character_vanishes p k hp ζ hζ multiplicity
    (character_vanishes_of_prime_power_annihilation p s hp _ hzero)

/-- A signature-one polynomial cannot satisfy the primitive-root vanishing
condition needed by manuscript Lemma 3.1. -/
theorem primitive_root_vanishing_excludes_signature_one
    (p k : ℕ) (hp : p.Prime) (ζ : ℂ)
    (hζ : IsPrimitiveRoot ζ (p ^ (k + 1))) (F : ℤ[X])
    (hzero : aeval ζ F = 0) (hone : F.eval 1 = 1) : False := by
  have h : (p : ℤ) ∣ 1 := by
    simpa only [hone] using prime_dvd_eval_one_of_primitive_root p k hp ζ hζ F hzero
  have hnat : p ∣ 1 := Int.natCast_dvd_natCast.mp h
  exact hp.ne_one (Nat.dvd_one.mp hnat)

/-- The final arithmetic contradiction of Section 12, stated for actual integer
sequences: an eventually `p`-divisible sequence cannot be eventually one. -/
theorem tail_divisibility_excludes_eventual_one
    (p : ℕ) (hp : p.Prime) (signature : ℕ → ℤ)
    (hdiv : ∀ᶠ i in atTop, (p : ℤ) ∣ signature i)
    (hone : ∀ᶠ i in atTop, signature i = 1) : False := by
  obtain ⟨i, hi⟩ := (hdiv.and hone).exists
  have h : (p : ℤ) ∣ 1 := by simpa only [hi.2] using hi.1
  have hnat : p ∣ 1 := Int.natCast_dvd_natCast.mp h
  exact hp.ne_one (Nat.dvd_one.mp hnat)

/-- The combined arithmetic steps of manuscript Theorem 6.3 and Section 12,
with all integer character data and both eventual hypotheses explicit. -/
theorem tail_character_annihilation_excludes_eventual_signature_one
    (p s : ℕ) (hp : p.Prime) (exponent : ℕ → ℕ) (ζ : ℕ → ℂ)
    (multiplicity : ∀ i, Fin (p ^ (exponent i + 1)) → ℤ)
    (hζ : ∀ i, IsPrimitiveRoot (ζ i) (p ^ (exponent i + 1)))
    (hzero : ∀ᶠ i in atTop, (p : ℂ) ^ s *
      (∑ j, (multiplicity i j : ℂ) * ζ i ^ (j : ℕ)) = 0)
    (hone : ∀ᶠ i in atTop, (∑ j, multiplicity i j) = 1) : False := by
  apply tail_divisibility_excludes_eventual_one p hp (fun i ↦ ∑ j, multiplicity i j) _ hone
  filter_upwards [hzero] with i hi
  exact prime_dvd_sum_of_character_annihilation p (exponent i) s hp
    (ζ i) (hζ i) (multiplicity i) hi

end HSFormal

end
end

end _Consolidated_001

-- Source: HSFormal.MVNilpotence
section _Consolidated_002

@[expose] public section

/-!
# Mayer–Vietoris nilpotence (manuscript §4 and Lemma 6.2)

The algebraic core of Lemma 6.2, over abstract groups, to be instantiated with lower L-groups.

* `IsLES i j δ`: a `ℤ`-graded long exact sequence `A n → B n → C n → A (n - 1)`, the connecting
  map written `C (n + 1) → A n` as in the localization interface (L-theory design, W8).
* Barratt–Whitehead (`IsLES.mayerVietoris`): a ladder of two long exact sequences whose third
  vertical maps are isomorphisms gives the Mayer–Vietoris sequence
  `A n → B n × A' n → B' n → A (n - 1)` with boundary `mvBdry = δ ∘ h⁻¹ ∘ j'`.  For the
  localization sequences of `𝒜_Y ⊂ 𝒜_A` and `𝒜_B ⊂ 𝒜(X)` and the excision equivalence
  `h : L(𝒜_A/𝒜_Y) ≃ L(𝒜(X)/𝒜_B)` (2.4) this is Mayer–Vietoris with the boundary (4.1); with
  `𝒜_A/𝒜_Z ⊃ 𝒜_Y`, `𝒜/𝒜_Z ⊃ 𝒜_B` and (4.3) it is (4.2).  Every map is natural for compatible
  endomorphisms (`mvIn_comm`, `mvOut_comm`, `mvBdry_comm`).  The five lemma needed alongside is
  mathlib's `AddMonoidHom.bijective_of_surjective_of_bijective_of_bijective_of_injective`.
* `pow_succ_eq_zero_of_exact`: the inductive step of Lemma 6.2 for one Mayer–Vietoris square.
* `MVSystem`, `MVSystem.NatEnd`: Mayer–Vietoris sequences for all pairs of a lattice of supports,
  and endomorphisms commuting with all Mayer–Vietoris maps.
* `MVSystem.NatEnd.pow_card_eq_zero`: Lemma 6.2 with the paper's exponent: if `ν` vanishes on
  every support below one of `s` pieces, then `ν ^ s = 0` on their union.  Degree `n + 1` only
  needs local vanishing in degrees `n + 1` and `n`; the boundary's degree shift does not raise
  the exponent.  `pow_eq_zero_of_isLUB` and `natSub_pow_eq_zero` (for `ν = p - τ ⊗ (-)`, (6.1))
  are the statements used in Theorem 6.3.

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

namespace HSFormal.MVNilpotence

universe u v

section LES

variable {A B C : ℤ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, AddCommGroup (B n)]
  [∀ n, AddCommGroup (C n)]

/-- A long exact sequence `⋯ → A n → B n → C n → A (n - 1) → ⋯` of abelian groups, exact at every
spot; the connecting map is `δ n : C (n + 1) → A n`. -/
structure IsLES (i : ∀ n, A n →+ B n) (j : ∀ n, B n →+ C n) (δ : ∀ n, C (n + 1) →+ A n) :
    Prop where
  exact_ij : ∀ n, Function.Exact (i n) (j n)
  exact_jδ : ∀ n, Function.Exact (j (n + 1)) (δ n)
  exact_δi : ∀ n, Function.Exact (δ n) (i n)

end LES

section BarrattWhitehead

variable {A B C A' B' C' : ℤ → Type*} [∀ n, AddCommGroup (A n)] [∀ n, AddCommGroup (B n)]
  [∀ n, AddCommGroup (C n)] [∀ n, AddCommGroup (A' n)] [∀ n, AddCommGroup (B' n)]
  [∀ n, AddCommGroup (C' n)]
  (i : ∀ n, A n →+ B n) (j : ∀ n, B n →+ C n) (δ : ∀ n, C (n + 1) →+ A n)
  (i' : ∀ n, A' n →+ B' n) (j' : ∀ n, B' n →+ C' n) (δ' : ∀ n, C' (n + 1) →+ A' n)
  (f : ∀ n, A n →+ A' n) (g : ∀ n, B n →+ B' n) (h : ∀ n, C n ≃+ C' n)

/-- The first Mayer–Vietoris map `a ↦ (i a, f a)`. -/
def mvIn (n : ℤ) : A n →+ B n × A' n := (i n).prod (f n)

/-- The second Mayer–Vietoris map `(b, a') ↦ g b - i' a'`. -/
def mvOut (n : ℤ) : B n × A' n →+ B' n := (g n).coprod (-i' n)

/-- The Mayer–Vietoris boundary `δ ∘ h⁻¹ ∘ j'` (manuscript (4.1), (4.2)). -/
def mvBdry (n : ℤ) : B' (n + 1) →+ A n :=
  (δ n).comp ((h (n + 1)).symm.toAddMonoidHom.comp (j' (n + 1)))

@[simp] theorem mvIn_apply (n : ℤ) (a : A n) : mvIn i f n a = (i n a, f n a) := rfl

@[simp] theorem mvOut_apply (n : ℤ) (x : B n × A' n) : mvOut i' g n x = g n x.1 - i' n x.2 := by
  simp only [mvOut, AddMonoidHom.coprod_apply, AddMonoidHom.neg_apply, sub_eq_add_neg]

@[simp] theorem mvBdry_apply (n : ℤ) (x : B' (n + 1)) :
    mvBdry δ j' h n x = δ n ((h (n + 1)).symm (j' (n + 1) x)) := rfl

variable {i j δ i' j' δ' f g h}

theorem exact_mvIn_mvOut (n : ℤ) (hij : Function.Exact (i n) (j n))
    (hδi : Function.Exact (δ n) (i n)) (hδi' : Function.Exact (δ' n) (i' n))
    (hij' : Function.Exact (i' n) (j' n)) (sq₁ : (g n).comp (i n) = (i' n).comp (f n))
    (sq₂ : (j' n).comp (g n) = (h n).toAddMonoidHom.comp (j n))
    (sq₃ : (f n).comp (δ n) = (δ' n).comp (h (n + 1)).toAddMonoidHom) :
    Function.Exact (mvIn i f n) (mvOut i' g n) := by
  have e₁ := DFunLike.congr_fun sq₁
  have e₂ := DFunLike.congr_fun sq₂
  have e₃ := DFunLike.congr_fun sq₃
  simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at e₁ e₂ e₃
  rintro ⟨b, a'⟩
  simp only [mvOut_apply, sub_eq_zero, Set.mem_range, mvIn_apply, Prod.mk.injEq]
  constructor
  · intro hb
    obtain ⟨a₀, rfl⟩ := (hij b).1 <| (h n).injective <| by
      rw [← e₂, hb, hij'.apply_apply_eq_zero, map_zero]
    obtain ⟨c', hc'⟩ := (hδi' (a' - f n a₀)).1 <| by rw [map_sub, ← hb, e₁, sub_self]
    obtain ⟨c, rfl⟩ := (h (n + 1)).surjective c'
    refine ⟨a₀ + δ n c, ?_, ?_⟩
    · rw [map_add, hδi.apply_apply_eq_zero, add_zero]
    · rw [map_add, e₃, hc', add_sub_cancel]
  · rintro ⟨a, rfl, rfl⟩
    exact e₁ a

theorem exact_mvOut_mvBdry (n : ℤ) (hjδ : Function.Exact (j (n + 1)) (δ n))
    (hij' : Function.Exact (i' (n + 1)) (j' (n + 1)))
    (sq₂ : (j' (n + 1)).comp (g (n + 1)) = (h (n + 1)).toAddMonoidHom.comp (j (n + 1))) :
    Function.Exact (mvOut i' g (n + 1)) (mvBdry δ j' h n) := by
  have e₂ := DFunLike.congr_fun sq₂
  simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at e₂
  intro x
  simp only [mvBdry_apply, Set.mem_range, Prod.exists, mvOut_apply]
  constructor
  · intro hx
    obtain ⟨b, hb⟩ := (hjδ _).1 hx
    obtain ⟨a', ha'⟩ := (hij' (x - g (n + 1) b)).1 <| by
      rw [map_sub, e₂, hb, AddEquiv.apply_symm_apply, sub_self]
    exact ⟨b, -a', by rw [map_neg, sub_neg_eq_add, ha', add_sub_cancel]⟩
  · rintro ⟨b, a', rfl⟩
    rw [map_sub, hij'.apply_apply_eq_zero, sub_zero, e₂, AddEquiv.symm_apply_apply,
      hjδ.apply_apply_eq_zero]

theorem exact_mvBdry_mvIn (n : ℤ) (hδi : Function.Exact (δ n) (i n))
    (hjδ' : Function.Exact (j' (n + 1)) (δ' n))
    (sq₃ : (f n).comp (δ n) = (δ' n).comp (h (n + 1)).toAddMonoidHom) :
    Function.Exact (mvBdry δ j' h n) (mvIn i f n) := by
  have e₃ := DFunLike.congr_fun sq₃
  simp only [AddMonoidHom.comp_apply, AddEquiv.coe_toAddMonoidHom] at e₃
  intro a
  simp only [mvIn_apply, Prod.mk_eq_zero, Set.mem_range, mvBdry_apply]
  constructor
  · rintro ⟨hi, hf⟩
    obtain ⟨c, rfl⟩ := (hδi a).1 hi
    obtain ⟨x, hx⟩ := (hjδ' (h (n + 1) c)).1 (by rw [← e₃, hf])
    exact ⟨x, by rw [hx, AddEquiv.symm_apply_apply]⟩
  · rintro ⟨x, rfl⟩
    refine ⟨hδi.apply_apply_eq_zero _, ?_⟩
    rw [e₃, AddEquiv.apply_symm_apply, hjδ'.apply_apply_eq_zero]

/-- **Barratt–Whitehead.** A map of long exact sequences whose third components `h` are
isomorphisms yields the Mayer–Vietoris long exact sequence
`A n → B n × A' n → B' n → A (n - 1)`. -/
theorem IsLES.mayerVietoris (top : IsLES i j δ) (bot : IsLES i' j' δ')
    (sq₁ : ∀ n, (g n).comp (i n) = (i' n).comp (f n))
    (sq₂ : ∀ n, (j' n).comp (g n) = (h n).toAddMonoidHom.comp (j n))
    (sq₃ : ∀ n, (f n).comp (δ n) = (δ' n).comp (h (n + 1)).toAddMonoidHom) :
    IsLES (mvIn i f) (mvOut i' g) (mvBdry δ j' h) where
  exact_ij n := exact_mvIn_mvOut n (top.exact_ij n) (top.exact_δi n) (bot.exact_δi n)
    (bot.exact_ij n) (sq₁ n) (sq₂ n) (sq₃ n)
  exact_jδ n := exact_mvOut_mvBdry n (top.exact_jδ n) (bot.exact_ij (n + 1)) (sq₂ (n + 1))
  exact_δi n := exact_mvBdry_mvIn n (top.exact_δi n) (bot.exact_jδ n) (sq₃ n)

theorem mvIn_comm {n : ℤ} {νA : A n → A n} {νB : B n → B n} {νA' : A' n → A' n}
    (hi : ∀ a, i n (νA a) = νB (i n a)) (hf : ∀ a, f n (νA a) = νA' (f n a)) (a : A n) :
    mvIn i f n (νA a) = Prod.map νB νA' (mvIn i f n a) := by
  simp only [mvIn_apply, hi, hf, Prod.map_apply]

theorem mvOut_comm {n : ℤ} {νB : AddMonoid.End (B n)} {νA' : AddMonoid.End (A' n)}
    {νB' : AddMonoid.End (B' n)} (hg : ∀ b, g n (νB b) = νB' (g n b))
    (hi' : ∀ a, i' n (νA' a) = νB' (i' n a)) (x : B n × A' n) :
    mvOut i' g n (Prod.map νB νA' x) = νB' (mvOut i' g n x) := by
  simp only [mvOut_apply, Prod.map_fst, hg, Prod.map_snd, hi', map_sub]

theorem mvBdry_comm {n : ℤ} {νA : A n → A n} {νC : C (n + 1) → C (n + 1)}
    {νC' : C' (n + 1) → C' (n + 1)} {νB' : B' (n + 1) → B' (n + 1)}
    (hδ : ∀ c, δ n (νC c) = νA (δ n c)) (hh : ∀ c, h (n + 1) (νC c) = νC' (h (n + 1) c))
    (hj' : ∀ b, j' (n + 1) (νB' b) = νC' (j' (n + 1) b)) (x : B' (n + 1)) :
    mvBdry δ j' h n (νB' x) = νA (mvBdry δ j' h n x) := by
  have hs : ∀ c', (h (n + 1)).symm (νC' c') = νC ((h (n + 1)).symm c') := fun c' => by
    rw [AddEquiv.symm_apply_eq, hh, AddEquiv.apply_symm_apply]
  simp only [mvBdry_apply, hj', hs, hδ]

end BarrattWhitehead

section Step

variable {LA LB LX LY : Type*} [AddCommGroup LA] [AddCommGroup LB] [AddCommGroup LX]
  [AddCommGroup LY]

/-- The inductive step of Lemma 6.2 for one Mayer–Vietoris square: if `ψ : L(A) × L(B) → L(X)`
and `∂ : L(X) → L(Y)` are exact and commute with `ν`, `ν = 0` on `L(Y)` and `ν ^ k = 0` on
`L(A)` and on `L(B)`, then `ν ^ (k + 1) = 0` on `L(X)`.  Only exactness at `L(X)` is used. -/
theorem pow_succ_eq_zero_of_exact {ψ : LA × LB →+ LX} {bd : LX →+ LY}
    (hex : Function.Exact ψ bd) {νA : AddMonoid.End LA} {νB : AddMonoid.End LB}
    {νX : AddMonoid.End LX} {νY : AddMonoid.End LY}
    (hψ : ∀ a b, ψ (νA a, νB b) = νX (ψ (a, b))) (hbd : ∀ x, bd (νX x) = νY (bd x))
    (hY : νY = 0) {k : ℕ} (hA : νA ^ k = 0) (hB : νB ^ k = 0) : νX ^ (k + 1) = 0 := by
  have hψk : ∀ m a b, ψ ((νA ^ m) a, (νB ^ m) b) = (νX ^ m) (ψ (a, b)) := by
    intro m
    induction m with
    | zero => simp only [pow_zero, AddMonoid.End.coe_one, id_eq, implies_true]
    | succ m ih =>
      intro a b
      simp only [AddMonoid.End.coe_pow, Function.iterate_succ_apply'] at ih ⊢
      rw [hψ, ih]
  refine AddMonoidHom.ext fun x => ?_
  obtain ⟨⟨a, b⟩, hab⟩ := (hex (νX x)).1 (by rw [hbd, hY]; rfl)
  have hk := hψk k a b
  rw [hA, hB, hab] at hk
  calc (νX ^ (k + 1)) x = (νX ^ k) (νX x) := by rw [pow_succ]; rfl
    _ = 0 := by rw [← hk]; exact ψ.map_zero

end Step

/-- Mayer–Vietoris sequences over a lattice `α` of supports: groups `L S n`, maps `incl` induced
by inclusions of supports, and for every pair `A, B` the long exact sequence
`L (A ⊓ B) n → L A n × L B n → L (A ⊔ B) n → L (A ⊓ B) (n - 1)` with the conventions of
`IsLES.mayerVietoris`.

This is exactly what lower L-theory provides for `α` the closed invariant subsets of a compact
free `C_p`-space `T` and `L S n = L_n(𝒜_S(T))`: the localization sequences [CP95, 4.2] of the
Karoubi filtrations `𝒜_{A ∩ B} ⊂ 𝒜_A` and `𝒜_B ⊂ 𝒜_{A ∪ B}` (Lemma 2.1), the excision
equivalence (2.4) (Lemma 2.2, inside `A ∪ B` via Lemma 2.4), and Barratt–Whitehead.  No
functoriality of `incl`, vanishing of `L ⊥`, or compatibility between different pairs is
assumed. -/
structure MVSystem (α : Type u) [Lattice α] where
  /-- The groups `L_n(𝒜_S)`. -/
  L : α → ℤ → Type v
  [grp : ∀ S n, AddCommGroup (L S n)]
  /-- The map induced by the inclusion of support categories. -/
  incl : ∀ {S T : α}, S ≤ T → ∀ n, L S n →+ L T n
  /-- The Mayer–Vietoris boundary (4.1). -/
  bdry : ∀ A B n, L (A ⊔ B) (n + 1) →+ L (A ⊓ B) n
  isLES : ∀ A B, IsLES (mvIn (fun n => incl (inf_le_left : A ⊓ B ≤ A) n)
    (fun n => incl (inf_le_right : A ⊓ B ≤ B) n))
    (mvOut (fun n => incl (le_sup_right : B ≤ A ⊔ B) n) (fun n => incl (le_sup_left : A ≤ A ⊔ B) n))
    (bdry A B)

namespace MVSystem

attribute [instance] MVSystem.grp

variable {α : Type u} [Lattice α] {M : MVSystem.{u, v} α}

/-- Endomorphisms of all `L S n` commuting with the inclusions and the Mayer–Vietoris boundaries,
e.g. those induced by a duality-preserving functor such as `τ ⊗ (-)` which preserves every
support subcategory (manuscript l.239, R4.4). -/
structure NatEnd (M : MVSystem.{u, v} α) where
  app : ∀ S n, AddMonoid.End (M.L S n)
  incl_comm : ∀ {S T : α} (h : S ≤ T) n x, M.incl h n (app S n x) = app T n (M.incl h n x)
  bdry_comm : ∀ A B n x, M.bdry A B n (app (A ⊔ B) (n + 1) x) = app (A ⊓ B) n (M.bdry A B n x)

namespace NatEnd

/-- `ν = p - τ` (manuscript (6.1)). -/
def natSub (p : ℕ) (τ : M.NatEnd) : M.NatEnd where
  app S n := (p : AddMonoid.End (M.L S n)) - τ.app S n
  incl_comm h n x := by
    change M.incl h n (p • x - τ.app _ n x) = p • M.incl h n x - τ.app _ n (M.incl h n x)
    rw [map_sub, map_nsmul, τ.incl_comm]
  bdry_comm A B n x := by
    change M.bdry A B n (p • x - τ.app _ _ x) = p • M.bdry A B n x - τ.app _ n (M.bdry A B n x)
    rw [map_sub, map_nsmul, τ.bdry_comm]

@[simp] theorem natSub_app (p : ℕ) (τ : M.NatEnd) (S : α) (n : ℤ) :
    (natSub p τ).app S n = (p : AddMonoid.End (M.L S n)) - τ.app S n := rfl

variable (ν : M.NatEnd)

/-- One Mayer–Vietoris step: from `ν ^ k = 0` on `L A (n + 1)` and `L B (n + 1)` and `ν = 0` on
`L (A ⊓ B) n`, deduce `ν ^ (k + 1) = 0` on `L (A ⊔ B) (n + 1)`. -/
theorem pow_succ_eq_zero (A B : α) (n : ℤ) {k : ℕ} (hA : ν.app A (n + 1) ^ k = 0)
    (hB : ν.app B (n + 1) ^ k = 0) (hY : ν.app (A ⊓ B) n = 0) :
    ν.app (A ⊔ B) (n + 1) ^ (k + 1) = 0 :=
  pow_succ_eq_zero_of_exact ((M.isLES A B).exact_jδ n)
    (fun a b => by simp [ν.incl_comm]) (ν.bdry_comm A B n) hY hA hB

/-- **Lemma 6.2** (`ν ^ s = 0` on a union of `s` pieces), degreewise: if `ν = 0` on each piece
`T a` in degree `n + 1` and on every support below a piece in degree `n`, then
`ν ^ |I| = 0` on `L (⋃_{a ∈ I} T a) (n + 1)`.  As in the paper, the induction splits the union
as `A ∪ B` with `A` the union of the earlier pieces and `B` the new one. -/
theorem pow_card_eq_zero {ι : Type*} (T : ι → α) {I : Finset ι} (hI : I.Nonempty) (n : ℤ)
    (htop : ∀ a ∈ I, ν.app (T a) (n + 1) = 0) (hsub : ∀ a ∈ I, ∀ S ≤ T a, ν.app S n = 0) :
    ν.app (I.sup' hI T) (n + 1) ^ I.card = 0 := by
  induction hI using Finset.Nonempty.cons_induction with
  | singleton a =>
    rw [Finset.sup'_singleton, Finset.card_singleton, pow_one]
    exact htop a (Finset.mem_singleton_self a)
  | cons a I ha hI ih =>
    rw [Finset.sup'_cons hI, sup_comm, Finset.card_cons]
    refine ν.pow_succ_eq_zero _ _ n
      (ih (fun b hb => htop b (Finset.mem_cons_of_mem hb))
        (fun b hb => hsub b (Finset.mem_cons_of_mem hb)))
      ?_ (hsub a (Finset.mem_cons_self a I) _ inf_le_right)
    rw [htop a (Finset.mem_cons_self a I), zero_pow (Finset.card_ne_zero.2 hI)]

/-- Lemma 6.2 in all degrees, for local vanishing in all degrees (Lemma 6.1). -/
theorem pow_card_eq_zero' {ι : Type*} (T : ι → α) {I : Finset ι} (hI : I.Nonempty)
    (hloc : ∀ a ∈ I, ∀ S ≤ T a, ∀ n, ν.app S n = 0) (n : ℤ) :
    ν.app (I.sup' hI T) n ^ I.card = 0 := by
  obtain ⟨m, rfl⟩ : ∃ m, n = m + 1 := ⟨n - 1, (sub_add_cancel n 1).symm⟩
  exact ν.pow_card_eq_zero T hI m (fun a ha => hloc a ha _ le_rfl _)
    fun a ha S hS => hloc a ha S hS m

/-- Lemma 6.2 for a cover `X = T₁ ∪ ⋯ ∪ Tₛ`: `ν ^ s = 0` on `L X n` for every `n`. -/
theorem pow_eq_zero_of_isLUB {s : ℕ} (hs : 0 < s) (T : Fin s → α) {X : α}
    (hX : IsLUB (Set.range T) X) (hloc : ∀ a, ∀ S ≤ T a, ∀ n, ν.app S n = 0) (n : ℤ) :
    ν.app X n ^ s = 0 := by
  have hne : (Finset.univ : Finset (Fin s)).Nonempty := ⟨⟨0, hs⟩, Finset.mem_univ _⟩
  obtain rfl : Finset.univ.sup' hne T = X :=
    le_antisymm (Finset.sup'_le _ _ fun a _ => hX.1 ⟨a, rfl⟩)
      (hX.2 (by rintro _ ⟨a, rfl⟩; exact Finset.le_sup' T (Finset.mem_univ a)))
  simpa only [Finset.card_univ,
      Fintype.card_fin] using ν.pow_card_eq_zero' T hne (fun a _ => hloc a) n

/-- Lemma 6.2 for `ν = p - τ ⊗ (-)` (6.1): if `τ` acts as `p` on every support below a piece
of the cover (Lemma 6.1), then `(p - τ) ^ s = 0` on `L X n`. -/
theorem natSub_pow_eq_zero (τ : M.NatEnd) (p : ℕ) {s : ℕ} (hs : 0 < s) (T : Fin s → α) {X : α}
    (hX : IsLUB (Set.range T) X) (hloc : ∀ a, ∀ S ≤ T a, ∀ n, τ.app S n = p) (n : ℤ) :
    ((p : AddMonoid.End (M.L X n)) - τ.app X n) ^ s = 0 :=
  (natSub p τ).pow_eq_zero_of_isLUB hs T hX (fun a S hS n => by simp [hloc a S hS n]) n

end NatEnd

end MVSystem

end HSFormal.MVNilpotence

end

end _Consolidated_002

-- Source: HSFormal.SpherePinch
section _Consolidated_003

@[expose] public section

/-!
# The oriented pinch and the round target sphere (Section 7, L492–524)

The target sphere `Sⁿ` of Section 7 is the one-point compactification `OnePoint ℝⁿ` of
coordinate space.

* `HSFormal.pinch ρ`: the oriented pinch `s_ρ : ℝⁿ → Sⁿ`, `v ↦ v / (ρ - ‖v‖)` on `B(0,ρ)` and `∞`
  outside (L492). It is continuous, and a homeomorphism of `B(0,ρ)` onto `Sⁿ ∖ {∞}`
  (`HSFormal.pinchBallHomeomorph`).
* `HSFormal.pinchMap`: its extension `Sⁿ → Sⁿ` by `∞ ↦ ∞`, and `HSFormal.pinchHomotopy`, an
  explicit homotopy rel `∞` from the identity of `Sⁿ` to it (so the pinch has degree one).
* `HSFormal.roundSphere`: stereographic identification of `Sⁿ` with the unit sphere of `ℝⁿ⁺¹`;
  `HSFormal.roundDist` is the induced round (chordal) metric, for which `s_ρ(0)` and `∞` are
  antipodal at distance `2` (L519).
* `HSFormal.SphereSelfMapSurjective`: the classical non-contractibility of spheres, isolated as an
  explicit hypothesis (degree theory is not available in mathlib).

Adapted from A. Dabrowski’s HSFormal for the pinned Lean and Mathlib versions.
This port was written by Codex (OpenAI's AI model) working under the direction of Lucas Wiman.
-/

noncomputable section

open Set Filter Metric Module OnePoint
open Topology
open scoped unitInterval

namespace HSFormal

section DivOrInfty

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- `a / d` in the one-point compactification, and `∞` when `d ≤ 0`. -/
def divOrInfty (d : ℝ) (a : E) : OnePoint E :=
  if 0 < d then ((d⁻¹ • a : E) : OnePoint E) else ∞

theorem divOrInfty_of_pos {d : ℝ} (hd : 0 < d) (a : E) :
    divOrInfty d a = ((d⁻¹ • a : E) : OnePoint E) := ite_eq_left hd

theorem divOrInfty_of_nonpos {d : ℝ} (hd : d ≤ 0) (a : E) : divOrInfty d a = ∞ :=
  ite_eq_right hd.not_gt

theorem divOrInfty_eq_infty_iff {d : ℝ} {a : E} : divOrInfty d a = ∞ ↔ d ≤ 0 := by
  rcases lt_or_ge 0 d with hd | hd
  · simp only [divOrInfty_of_pos hd, coe_ne_infty, hd.not_ge]
  · simp only [divOrInfty_of_nonpos hd, hd]

omit [NormedSpace ℝ E] in
/-- Every neighbourhood of `∞` contains all points of sufficiently large norm. -/
theorem exists_forall_norm_gt_mem {s : Set (OnePoint E)} (hs : s ∈ 𝓝 (∞ : OnePoint E)) :
    ∃ R : ℝ, ∀ w : E, R < ‖w‖ → (w : OnePoint E) ∈ s := by
  obtain ⟨L, ⟨-, hL⟩, hLs⟩ := OnePoint.hasBasis_nhds_infty.mem_iff.1 hs
  obtain ⟨R, hR⟩ := hL.isBounded.subset_closedBall 0
  refine ⟨R, fun w hw => hLs (Or.inl ⟨w, fun hwL => ?_, rfl⟩)⟩
  have := mem_closedBall_zero_iff.1 (hR hwL)
  linarith

theorem continuous_divOrInfty {X : Type*} [TopologicalSpace X] {d : X → ℝ} {a : X → E}
    (hd : Continuous d) (ha : Continuous a) (h : ∀ x, d x ≤ 0 → a x ≠ 0) :
    Continuous fun x => divOrInfty (d x) (a x) := by
  refine continuous_iff_continuousAt.2 fun x => ?_
  rcases lt_or_ge 0 (d x) with hx | hx
  · have hev : (fun y => (((d y)⁻¹ • a y : E) : OnePoint E)) =ᶠ[𝓝 x]
        fun y => divOrInfty (d y) (a y) := by
      filter_upwards [hd.continuousAt.eventually (lt_mem_nhds hx)] with y hy
      rw [divOrInfty_of_pos hy]
    exact (OnePoint.continuous_coe.continuousAt.comp
      ((hd.continuousAt.inv₀ hx.ne').smul ha.continuousAt)).congr hev
  · have hax : 0 < ‖a x‖ := norm_pos_iff.2 (h x hx)
    show Tendsto _ (𝓝 x) (𝓝 (divOrInfty (d x) (a x)))
    rw [divOrInfty_of_nonpos hx]
    intro s hs
    rw [Filter.mem_map]
    obtain ⟨R, hR⟩ := exists_forall_norm_gt_mem hs
    set δ := ‖a x‖ / (2 * (|R| + 1)) with hδdef
    have hδ : 0 < δ := by positivity
    have hδR : (|R| + 1) * δ = ‖a x‖ / 2 := by
      rw [hδdef]
      field_simp
    have h1 : ∀ᶠ y in 𝓝 x, ‖a x‖ / 2 < ‖a y‖ :=
      (continuous_norm.comp ha).continuousAt.eventually (lt_mem_nhds (half_lt_self hax))
    have h2 : ∀ᶠ y in 𝓝 x, d y < δ := hd.continuousAt.eventually (gt_mem_nhds (by linarith))
    filter_upwards [h1, h2] with y hy1 hy2
    rcases le_or_gt (d y) 0 with hy | hy
    · rw [mem_preimage, divOrInfty_of_nonpos hy]
      exact mem_of_mem_nhds hs
    · rw [mem_preimage, divOrInfty_of_pos hy]
      apply hR
      rw [norm_smul, norm_inv, Real.norm_of_nonneg hy.le, inv_mul_eq_div, lt_div_iff₀ hy]
      calc R * d y ≤ |R| * d y := mul_le_mul_of_nonneg_right (le_abs_self R) hy.le
        _ ≤ |R| * δ := mul_le_mul_of_nonneg_left hy2.le (abs_nonneg R)
        _ < (|R| + 1) * δ := by nlinarith
        _ < ‖a y‖ := by rw [hδR]; exact hy1

end DivOrInfty

section Extension

variable {X Y Z : Type*} [TopologicalSpace X] [TopologicalSpace Y] [TopologicalSpace Z]

/-- A continuous family `g : X × Y → OnePoint Z` that tends to `∞` off compact subsets of `Y`,
uniformly in `X`, extends continuously to `X × OnePoint Y` by `∞` at `∞`. -/
theorem continuous_elim_prod {g : X × Y → OnePoint Z} (hg : Continuous g)
    (hinf : ∀ s ∈ 𝓝 (∞ : OnePoint Z), ∃ K : Set Y, IsClosed K ∧ IsCompact K ∧
      ∀ x, ∀ y ∉ K, g (x, y) ∈ s) :
    Continuous fun q : X × OnePoint Y => q.2.elim ∞ fun y => g (q.1, y) := by
  refine continuous_iff_continuousAt.2 fun ⟨x, z⟩ => ?_
  induction z using OnePoint.rec with
  | infty =>
    intro s hs
    obtain ⟨K, hKc, hKk, hK⟩ := hinf s hs
    have hU : (univ : Set X) ×ˢ (((↑) '' K)ᶜ : Set (OnePoint Y)) ∈ 𝓝 (x, (∞ : OnePoint Y)) :=
      prod_mem_nhds univ_mem
        ((isOpen_compl_image_coe.2 ⟨hKc, hKk⟩).mem_nhds infty_notMem_image_coe)
    rw [Filter.mem_map]
    filter_upwards [hU] with q hq
    obtain ⟨x', z'⟩ := q
    induction z' using OnePoint.rec with
    | infty => exact mem_preimage.2 (mem_of_mem_nhds hs)
    | coe y => exact hK x' y fun hy => hq.2 ⟨y, hy, rfl⟩
  | coe y =>
    have hι : IsOpenEmbedding (Prod.map (id : X → X) ((↑) : Y → OnePoint Y)) :=
      IsOpenEmbedding.id.prodMap OnePoint.isOpenEmbedding_coe
    exact (hι.continuousAt_iff (g := fun q : X × OnePoint Y => q.2.elim ∞ fun y => g (q.1, y))
      (x := (x, y))).1 hg.continuousAt

/-- One-variable version of `HSFormal.continuous_elim_prod`. -/
theorem continuous_elim {g : Y → OnePoint Z} (hg : Continuous g)
    (hinf : ∀ s ∈ 𝓝 (∞ : OnePoint Z), ∃ K : Set Y, IsClosed K ∧ IsCompact K ∧
      ∀ y ∉ K, g y ∈ s) :
    Continuous fun z : OnePoint Y => z.elim ∞ g :=
  (continuous_elim_prod (X := Unit) (g := fun q => g q.2) (hg.comp continuous_snd)
    fun s hs => (hinf s hs).imp fun _ hK => ⟨hK.1, hK.2.1, fun _ y hy => hK.2.2 y hy⟩).comp
    (continuous_const.prodMk continuous_id : Continuous fun z : OnePoint Y => ((), z))

end Extension

section Pinch

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- The oriented pinch `s_ρ` (L492): `v ↦ v / (ρ - ‖v‖)` on `B(0,ρ)`, and `∞` outside. -/
def pinch (ρ : ℝ) (v : E) : OnePoint E := divOrInfty (ρ - ‖v‖) v

theorem pinch_eq_infty_iff {ρ : ℝ} {v : E} : pinch ρ v = ∞ ↔ ρ ≤ ‖v‖ := by
  rw [pinch, divOrInfty_eq_infty_iff, sub_nonpos]

theorem pinch_of_le {ρ : ℝ} {v : E} (h : ρ ≤ ‖v‖) : pinch ρ v = ∞ := pinch_eq_infty_iff.2 h

theorem pinch_of_lt {ρ : ℝ} {v : E} (h : ‖v‖ < ρ) :
    pinch ρ v = (((ρ - ‖v‖)⁻¹ • v : E) : OnePoint E) :=
  divOrInfty_of_pos (sub_pos.2 h) v

theorem pinch_zero {ρ : ℝ} (hρ : 0 < ρ) : pinch ρ (0 : E) = ((0 : E) : OnePoint E) := by
  rw [pinch_of_lt (by simpa using hρ), smul_zero]

theorem continuous_pinch {ρ : ℝ} (hρ : 0 < ρ) : Continuous (pinch (E := E) ρ) :=
  continuous_divOrInfty (continuous_const.sub continuous_norm) continuous_id fun v hv h0 => by
    simp only [h0, norm_zero, sub_zero] at hv
    linarith

/-- The inverse `w ↦ ρ w / (1 + ‖w‖)` of the pinch on `B(0,ρ)`. -/
def pinchBallInv {ρ : ℝ} (hρ : 0 < ρ) (w : E) : ball (0 : E) ρ :=
  ⟨(ρ / (1 + ‖w‖)) • w, by
    have h1 : 0 < 1 + ‖w‖ := by positivity
    rw [mem_ball_zero_iff, norm_smul, Real.norm_of_nonneg (div_pos hρ h1).le, div_mul_eq_mul_div,
      div_lt_iff₀ h1]
    nlinarith [norm_nonneg w]⟩

theorem pinchBallInv_left {ρ : ℝ} (hρ : 0 < ρ) (v : ball (0 : E) ρ) :
    pinchBallInv hρ ((ρ - ‖(v : E)‖)⁻¹ • (v : E)) = v := by
  obtain ⟨v, hv⟩ := v
  have hpos : 0 < ρ - ‖v‖ := sub_pos.2 (mem_ball_zero_iff.1 hv)
  apply Subtype.ext
  simp only [pinchBallInv]
  rw [norm_smul, norm_inv, Real.norm_of_nonneg hpos.le, smul_smul]
  convert one_smul ℝ v using 2
  field_simp
  ring

theorem pinchBallInv_right {ρ : ℝ} (hρ : 0 < ρ) (w : E) :
    (ρ - ‖(pinchBallInv hρ w : E)‖)⁻¹ • (pinchBallInv hρ w : E) = w := by
  have hpos : 0 < 1 + ‖w‖ := by positivity
  simp only [pinchBallInv]
  rw [norm_smul, Real.norm_of_nonneg (div_pos hρ hpos).le, smul_smul]
  convert one_smul ℝ w using 2
  field_simp
  ring

/-- `s_ρ` is a homeomorphism of `B(0,ρ)` onto `ℝⁿ = Sⁿ ∖ {∞}`, with inverse `w ↦ ρ w / (1 + ‖w‖)`. -/
def pinchBallHomeomorph {ρ : ℝ} (hρ : 0 < ρ) : ball (0 : E) ρ ≃ₜ E where
  toFun v := (ρ - ‖(v : E)‖)⁻¹ • (v : E)
  invFun := pinchBallInv hρ
  left_inv := pinchBallInv_left hρ
  right_inv := pinchBallInv_right hρ
  continuous_toFun := by
    refine Continuous.smul ?_ continuous_subtypeVal
    exact (continuous_const.sub (continuous_norm.comp continuous_subtypeVal)).inv₀ fun v =>
      (sub_pos.2 (mem_ball_zero_iff.1 v.2)).ne'
  continuous_invFun :=
    ((continuous_const.div (continuous_const.add continuous_norm) fun w =>
      (add_pos_of_pos_of_nonneg one_pos (norm_nonneg w)).ne').smul continuous_id).subtype_mk _

theorem pinch_coe_ball {ρ : ℝ} (hρ : 0 < ρ) (v : ball (0 : E) ρ) :
    pinch ρ (v : E) = ((pinchBallHomeomorph hρ v : E) : OnePoint E) :=
  pinch_of_lt (mem_ball_zero_iff.1 v.2)

/-- The scaling family `v ↦ v / (1 - t (1 - ρ + ‖v‖))`, from the identity (`t = 0`) to `s_ρ`. -/
def pinchHomotopyFun (ρ : ℝ) (q : I × E) : OnePoint E :=
  divOrInfty (1 - (q.1 : ℝ) * (1 - ρ + ‖q.2‖)) q.2

theorem continuous_pinchHomotopyFun {ρ : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) :
    Continuous (pinchHomotopyFun (E := E) ρ) := by
  refine continuous_divOrInfty (continuous_const.sub ((continuous_subtypeVal.comp
    continuous_fst).mul (continuous_const.add (continuous_norm.comp continuous_snd))))
    continuous_snd fun q hq h0 => ?_
  rw [h0, norm_zero, add_zero] at hq
  nlinarith [q.1.2.1, q.1.2.2]

variable [ProperSpace E]

/-- The pinch on the compactified coordinate space, `∞ ↦ ∞`. -/
def pinchMap {ρ : ℝ} (hρ : 0 < ρ) : C(OnePoint E, OnePoint E) where
  toFun z := z.elim ∞ (pinch ρ)
  continuous_toFun := continuous_elim (continuous_pinch hρ) fun s hs =>
    ⟨closedBall 0 ρ, isClosed_closedBall, isCompact_closedBall 0 ρ, fun y hy => by
      rw [pinch_of_le (by simpa using (not_le.1 fun h => hy (mem_closedBall_zero_iff.2 h)).le)]
      exact mem_of_mem_nhds hs⟩

@[simp]
theorem pinchMap_infty {ρ : ℝ} (hρ : 0 < ρ) : pinchMap (E := E) hρ ∞ = ∞ := rfl

@[simp]
theorem pinchMap_coe {ρ : ℝ} (hρ : 0 < ρ) (v : E) : pinchMap hρ (v : OnePoint E) = pinch ρ v :=
  rfl

/-- The pinch is homotopic rel `∞` to the identity of `Sⁿ`; in particular it has degree one. -/
def pinchHomotopy {ρ : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) :
    (ContinuousMap.id (OnePoint E)).HomotopyRel (pinchMap hρ) {∞} where
  toFun q := q.2.elim ∞ fun v => pinchHomotopyFun ρ (q.1, v)
  continuous_toFun := by
    refine continuous_elim_prod (continuous_pinchHomotopyFun hρ hρ1) fun s hs => ?_
    obtain ⟨R, hR⟩ := exists_forall_norm_gt_mem hs
    refine ⟨closedBall 0 R, isClosed_closedBall, isCompact_closedBall 0 R, fun t v hv => ?_⟩
    have hvR : R < ‖v‖ := by simpa only [mem_closedBall, dist_zero_right, not_le] using hv
    rcases le_or_gt (1 - (t : ℝ) * (1 - ρ + ‖v‖)) 0 with hd | hd
    · rw [pinchHomotopyFun, divOrInfty_of_nonpos hd]
      exact mem_of_mem_nhds hs
    · rw [pinchHomotopyFun, divOrInfty_of_pos hd]
      apply hR
      have hd1 : 1 - (t : ℝ) * (1 - ρ + ‖v‖) ≤ 1 := by
        nlinarith [t.2.1, norm_nonneg v]
      rw [norm_smul, norm_inv, Real.norm_of_nonneg hd.le, inv_mul_eq_div]
      exact hvR.trans_le (le_div_self (norm_nonneg v) hd hd1)
  map_zero_left z := by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v => simp only [pinchHomotopyFun, Icc.coe_zero, zero_mul, sub_zero,
        divOrInfty_of_pos one_pos, inv_one, one_smul, elim_some, ContinuousMap.id_apply]
  map_one_left z := by
    induction z using OnePoint.rec with
    | infty => rfl
    | coe v =>
      show divOrInfty (1 - ((1 : I) : ℝ) * (1 - ρ + ‖v‖)) v = pinch ρ v
      rw [Set.Icc.coe_one, pinch]
      congr 1
      ring
  prop' t z hz := by
    rw [mem_singleton_iff] at hz
    subst hz
    rfl

theorem pinchMap_homotopicRel_id {ρ : ℝ} (hρ : 0 < ρ) (hρ1 : ρ ≤ 1) :
    (pinchMap (E := E) hρ).HomotopicRel (ContinuousMap.id _) {∞} :=
  ⟨(pinchHomotopy hρ hρ1).symm⟩

end Pinch

section RoundSphere

/-- The north pole of the unit sphere in `ℝⁿ⁺¹`. -/
def northPole (n : ℕ) : EuclideanSpace ℝ (Fin (n + 1)) := EuclideanSpace.single 0 1

theorem norm_northPole (n : ℕ) : ‖northPole n‖ = 1 := by simp only [northPole, PiLp.norm_single,
    norm_one]

/-- A linear identification of `ℝⁿ` with the equatorial hyperplane. -/
def hyperplaneEquiv (n : ℕ) :
    EuclideanSpace ℝ (Fin n) ≃L[ℝ] (ℝ ∙ northPole n)ᗮ :=
  haveI : Fact (finrank ℝ (EuclideanSpace ℝ (Fin (n + 1))) = n + 1) := ⟨by simp⟩
  (FiniteDimensional.nonempty_continuousLinearEquiv_of_finrank_eq (by
    rw [Submodule.finrank_orthogonal_span_singleton (n := n) (by
      intro h; have := norm_northPole n; rw [h, norm_zero] at this; exact zero_ne_one this)]
    simp)).some

/-- The stereographic identification of `Sⁿ = OnePoint ℝⁿ` with the round unit sphere of `ℝⁿ⁺¹`;
`∞` goes to the north pole and `0` to the south pole. -/
def roundSphere (n : ℕ) :
    OnePoint (EuclideanSpace ℝ (Fin n)) ≃ₜ sphere (0 : EuclideanSpace ℝ (Fin (n + 1))) 1 :=
  (hyperplaneEquiv n).toHomeomorph.onePointCongr.trans
    (onePointHyperplaneHomeoUnitSphere (norm_northPole n))

theorem roundSphere_infty (n : ℕ) :
    (roundSphere n ∞ : EuclideanSpace ℝ (Fin (n + 1))) = northPole n := rfl

theorem roundSphere_zero (n : ℕ) :
    (roundSphere n ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))) :
      EuclideanSpace ℝ (Fin (n + 1))) = -northPole n := by
  have h1 : roundSphere n ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))) =
      stereoInvFun (norm_northPole n) (hyperplaneEquiv n 0) := rfl
  rw [h1, map_zero, stereoInvFun_apply]
  norm_num [smul_smul]

/-- The round (chordal) metric on `Sⁿ`, transported from the unit sphere of `ℝⁿ⁺¹`. -/
def roundDist {n : ℕ} (z z' : OnePoint (EuclideanSpace ℝ (Fin n))) : ℝ :=
  dist (roundSphere n z) (roundSphere n z')

theorem continuous_roundDist {n : ℕ} :
    Continuous fun q : OnePoint (EuclideanSpace ℝ (Fin n)) × OnePoint _ => roundDist q.1 q.2 :=
  ((roundSphere n).continuous.comp continuous_fst).dist
    ((roundSphere n).continuous.comp continuous_snd)

theorem continuous_roundDist_left {n : ℕ} (z₀ : OnePoint (EuclideanSpace ℝ (Fin n))) :
    Continuous fun z => roundDist z₀ z :=
  continuous_const.dist (roundSphere n).continuous

/-- `0` and `∞` are antipodal for the round metric. -/
theorem roundDist_zero_infty (n : ℕ) :
    roundDist ((0 : EuclideanSpace ℝ (Fin n)) : OnePoint (EuclideanSpace ℝ (Fin n))) ∞ = 2 := by
  rw [roundDist, Subtype.dist_eq, roundSphere_zero, roundSphere_infty, dist_eq_norm,
    ← neg_add', norm_neg, ← two_smul ℝ, norm_smul, norm_northPole]
  norm_num

end RoundSphere

/-- **Non-contractibility of spheres** (Brouwer; e.g. [Hat02, §2.2]): a continuous self-map of the
`n`-sphere `Sⁿ = OnePoint ℝⁿ` that is homotopic to the identity is surjective. (A non-surjective
map factors through `Sⁿ ∖ {pt} ≅ ℝⁿ`, hence is nullhomotopic, while the identity of `Sⁿ` is not:
`Hₙ(Sⁿ) ≠ 0` for `n ≥ 1`, and `S⁰` is disconnected.) This is the only consequence of the degree-one
statement of L500 used in Section 7; it is an explicit hypothesis, never an axiom. -/
def SphereSelfMapSurjective : Prop :=
  ∀ (n : ℕ) (g : C(OnePoint (EuclideanSpace ℝ (Fin n)), OnePoint (EuclideanSpace ℝ (Fin n)))),
    g.Homotopic (ContinuousMap.id _) → Function.Surjective g

end HSFormal

end
end

end _Consolidated_003
