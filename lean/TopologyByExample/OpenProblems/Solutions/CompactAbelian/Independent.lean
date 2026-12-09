/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Data.Finsupp.Encodable
public import Mathlib.Data.Nat.Factorization.Induction
public import Mathlib.Algebra.Field.ZMod

/-!
# Uncountable independent families in uncountable abelian groups

An uncountable abelian group `Γ` contains an uncountable family which is independent in one of
two senses:

* `IntIndependent`: no nontrivial relation `∏ x_b ^ n_b = 1` with integer exponents holds; or
* `ModIndependent p`, for a prime `p`: every member has order dividing `p`, and in every relation
  `∏ x_b ^ n_b = 1` all exponents are divisible by `p`.

The proof is elementary. Write `T_n` for the elements killed by `n`. If some `T_n` with `n ≠ 0`
is uncountable, then some `T_p` with `p` prime is uncountable (an element of `T_(ab)` is sent by
`b`-th powers into `T_a`, and the fibres are cosets of `T_b`); `T_p` is a vector space over
`ZMod p`, and a basis of it is uncountable. Otherwise every `T_n` is countable, and a maximal
integer-independent subset `S` must be uncountable: every element has a nonzero multiple in the
span of `S`, so if `S` were countable the group would be a countable union of fibres of the maps
`x ↦ n • x` over a countable set, each fibre being a coset of a countable `T_n`.

The main result is `exists_uncountable_independent`.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Set Submodule

universe u

/-- A family in a commutative group is independent over `ℤ`: in every relation
`∏ b ∈ s, x b ^ n b = 1` all the exponents `n b`, `b ∈ s`, vanish. -/
def IntIndependent {B Γ : Type*} [CommGroup Γ] (x : B → Γ) : Prop :=
  ∀ (s : Finset B) (n : B → ℤ), ∏ b ∈ s, x b ^ n b = 1 → ∀ b ∈ s, n b = 0

/-- A family in a commutative group is independent modulo `p`: every member has order dividing
`p`, and in every relation `∏ b ∈ s, x b ^ n b = 1` all the exponents `n b`, `b ∈ s`, are
divisible by `p`. -/
def ModIndependent (p : ℕ) {B Γ : Type*} [CommGroup Γ] (x : B → Γ) : Prop :=
  (∀ b, x b ^ p = 1) ∧
    ∀ (s : Finset B) (n : B → ℤ), ∏ b ∈ s, x b ^ n b = 1 → ∀ b ∈ s, (p : ℤ) ∣ n b

/-- Independence over `ℤ` passes to subfamilies. -/
theorem IntIndependent.comp_injective {B C Γ : Type*} [CommGroup Γ] {x : B → Γ}
    (hx : IntIndependent x) {e : C → B} (he : Function.Injective e) : IntIndependent (x ∘ e) := by
  classical
  intro s n hprod c hc
  have key := hx (s.map ⟨e, he⟩) (Function.extend e n 0) ?_ (e c) (Finset.mem_map_of_mem _ hc)
  · rwa [he.extend_apply] at key
  · rw [Finset.prod_map]
    simpa only [Function.Embedding.coeFn_mk, he.extend_apply, Function.comp_apply] using hprod

/-- Independence modulo `p` passes to subfamilies. -/
theorem ModIndependent.comp_injective {p : ℕ} {B C Γ : Type*} [CommGroup Γ] {x : B → Γ}
    (hx : ModIndependent p x) {e : C → B} (he : Function.Injective e) :
    ModIndependent p (x ∘ e) := by
  classical
  refine ⟨fun c => hx.1 (e c), fun s n hprod c hc => ?_⟩
  have key := hx.2 (s.map ⟨e, he⟩) (Function.extend e n 0) ?_ (e c) (Finset.mem_map_of_mem _ hc)
  · rwa [he.extend_apply] at key
  · rw [Finset.prod_map]
    simpa only [Function.Embedding.coeFn_mk, he.extend_apply, Function.comp_apply] using hprod

section Additive

variable {M : Type u} [AddCommGroup M]

/-- If the elements killed by `b` form a countable set, every fibre of `x ↦ b • x` is
countable. -/
theorem countable_zsmul_fibre {b : ℤ} (hb : {x : M | b • x = 0}.Countable) (y : M) :
    {x : M | b • x = y}.Countable := by
  rcases eq_empty_or_nonempty {x : M | b • x = y} with h | ⟨x₀, hx₀⟩
  · simp [h]
  · refine (hb.image (x₀ + ·)).mono ?_
    intro x hx
    refine ⟨x - x₀, ?_, add_sub_cancel x₀ x⟩
    simp only [mem_ofPred_eq] at hx hx₀ ⊢
    rw [smul_sub, hx, hx₀, sub_self]

/-- If the `a`-torsion and the `b`-torsion are countable, so is the `a * b`-torsion. -/
theorem countable_torsion_mul {a b : ℤ} (ha : {x : M | a • x = 0}.Countable)
    (hb : {x : M | b • x = 0}.Countable) : {x : M | (a * b) • x = 0}.Countable := by
  have hsub : {x : M | (a * b) • x = 0} ⊆ ⋃ y ∈ {x : M | a • x = 0}, {x | b • x = y} := by
    intro x hx
    simp only [mem_iUnion, mem_ofPred_eq] at hx ⊢
    exact ⟨b • x, by rwa [smul_smul], rfl⟩
  exact (ha.biUnion fun y _ => countable_zsmul_fibre hb y).mono hsub

/-- If the `p`-torsion is countable for every prime `p`, the `n`-torsion is countable for every
`n ≠ 0`. -/
theorem countable_torsion_of_prime (hp : ∀ p : ℕ, p.Prime → {x : M | (p : ℤ) • x = 0}.Countable)
    (n : ℕ) (hn : n ≠ 0) : {x : M | (n : ℤ) • x = 0}.Countable := by
  induction n using induction_on_primes with
  | zero => exact absurd rfl hn
  | one => simp
  | prime_mul p a hp' ih =>
    push_cast
    exact countable_torsion_mul (hp p hp') (ih (right_ne_zero_of_mul hn))

/-- If every torsion subgroup `T_a`, `a ≠ 0`, is countable but the group is uncountable, then
the group has an uncountable integer-independent subset. -/
theorem exists_uncountable_linearIndepOn (hM : ¬ Countable M)
    (ht : ∀ a : ℤ, a ≠ 0 → {x : M | a • x = 0}.Countable) :
    ∃ s : Set M, ¬ s.Countable ∧ LinearIndepOn ℤ id s := by
  obtain ⟨s, hs, hmax⟩ := exists_maximal_linearIndepOn ℤ (id : M → M)
  refine ⟨s, fun hsc => hM ?_, hs⟩
  have hspan : (span ℤ s : Set M).Countable := by
    have : Countable s := hsc.to_subtype
    have h := Finsupp.range_linearCombination ℤ (v := (Subtype.val : s → M))
    rw [Subtype.range_coe] at h
    rw [← h, LinearMap.coe_range]
    exact countable_range _
  rw [← Set.countable_univ_iff]
  refine ((Set.to_countable {a : ℤ | a ≠ 0}).biUnion fun a ha =>
    hspan.biUnion fun y _ => countable_zsmul_fibre (ht a ha) y).mono ?_
  intro x _
  simp only [mem_iUnion, mem_ofPred_eq, SetLike.mem_coe]
  by_cases hx : x ∈ s
  · exact ⟨1, one_ne_zero, x, subset_span hx, one_smul _ _⟩
  · obtain ⟨a, ha, hax⟩ := hmax x hx
    rw [image_id] at hax
    exact ⟨a, ha, a • x, hax, rfl⟩

/-- If the `p`-torsion of `M` is uncountable for a prime `p`, then it has an uncountable family
of elements killed by `p` whose integer relations all have coefficients divisible by `p`. -/
theorem exists_uncountable_modIndependent {p : ℕ} (hp : p.Prime)
    (hT : ¬ {x : M | (p : ℤ) • x = 0}.Countable) :
    ∃ (ι : Type u) (v : ι → M), Uncountable ι ∧ (∀ i, (p : ℤ) • v i = 0) ∧
      ∀ (s : Finset ι) (n : ι → ℤ), ∑ i ∈ s, n i • v i = 0 → ∀ i ∈ s, (p : ℤ) ∣ n i := by
  have : Fact p.Prime := ⟨hp⟩
  let V := AddSubgroup.torsionBy M (p : ℤ)
  let _ : Module (ZMod p) V := AddSubgroup.torsionBy.zmodModule
  let b := Module.Basis.ofVectorSpace (ZMod p) V
  refine ⟨_, fun i => ((b i : V) : M), ?_,
    fun i => (Submodule.mem_torsionBy_iff _ _).mp (b i).property, ?_⟩
  · rw [← not_countable_iff]
    intro hι
    apply hT
    have : Countable V := b.repr.toEquiv.countable_iff.mpr inferInstance
    refine (countable_range (Subtype.val : V → M)).mono ?_
    intro x hx
    exact ⟨⟨x, hx⟩, rfl⟩
  · intro s n hsum i hi
    have hV : ∑ j ∈ s, ((n j : ZMod p) • b j) = 0 := by
      simp_rw [Int.cast_smul_eq_zsmul]
      apply Subtype.ext
      rw [AddSubmonoidClass.coe_finsetSum]
      simpa using hsum
    have hli := b.linearIndependent
    rw [linearIndependent_iff'] at hli
    have := hli s (fun j => (n j : ZMod p)) hV i hi
    exact (ZMod.intCast_zmod_eq_zero_iff_dvd _ _).mp this

end Additive

/-- An uncountable commutative group contains an uncountable family which is either independent
over `ℤ`, or, for some prime `p`, independent modulo `p`. -/
theorem exists_uncountable_independent {Γ : Type u} [CommGroup Γ] (hΓ : ¬ Countable Γ) :
    ∃ (B : Type u) (x : B → Γ), Uncountable B ∧
      (IntIndependent x ∨ ∃ p : ℕ, p.Prime ∧ ModIndependent p x) := by
  let M := Additive Γ
  have hM : ¬ Countable M := hΓ
  by_cases ht : ∀ a : ℤ, a ≠ 0 → {x : M | a • x = 0}.Countable
  · obtain ⟨s, hs, hind⟩ := exists_uncountable_linearIndepOn hM ht
    refine ⟨s, fun b => Additive.toMul (b : M), ?_, Or.inl ?_⟩
    · rwa [← not_countable_iff, Set.countable_coe_iff]
    · intro t n hprod b hb
      apply linearIndependent_iff'.mp hind t n _ b hb
      have := congrArg Additive.ofMul hprod
      simpa [ofMul_prod, ofMul_zpow] using this
  · push Not at ht
    obtain ⟨a, ha, hau⟩ := ht
    have hn : {x : M | (a.natAbs : ℤ) • x = 0} = {x : M | a • x = 0} := by
      ext x
      rcases Int.natAbs_eq a with h | h <;> simp only [mem_ofPred_eq] <;>
        conv_rhs => rw [h]
      simp [neg_smul]
    have hp : ∃ p : ℕ, p.Prime ∧ ¬ {x : M | (p : ℤ) • x = 0}.Countable := by
      by_contra! hp
      exact hau (hn ▸ countable_torsion_of_prime hp _ (Int.natAbs_ne_zero.mpr ha))
    obtain ⟨p, hp, hpu⟩ := hp
    obtain ⟨ι, v, hι, hv, hind⟩ := exists_uncountable_modIndependent hp hpu
    refine ⟨ι, fun i => Additive.toMul (v i), hι, Or.inr ⟨p, hp, fun i => ?_, ?_⟩⟩
    · have := hv i
      apply_fun Additive.ofMul
      simpa [ofMul_pow, natCast_zsmul] using this
    · intro t n hprod i hi
      apply hind t n _ i hi
      have := congrArg Additive.ofMul hprod
      simpa [ofMul_prod, ofMul_zpow] using this

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
