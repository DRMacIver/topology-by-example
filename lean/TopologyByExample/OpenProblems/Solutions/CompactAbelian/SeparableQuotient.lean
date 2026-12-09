/-
Copyright (c) 2026 Lucas Wiman. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Lucas Wiman
-/
module

public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.Independent
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientOnto
public import TopologyByExample.OpenProblems.Solutions.CompactAbelian.SeparableQuotientDense
public import Mathlib.SetTheory.Cardinal.Continuum

/-!
# Separable quotients with uncountably many characters

`exists_separableQuotient`: assume that continuous characters separate the points of compact
Hausdorff abelian groups. If a compact Hausdorff abelian group `G` has uncountably many
continuous characters, then `G` maps by a continuous surjective homomorphism onto a compact
Hausdorff abelian group `K` which has a countable dense subgroup and still has uncountably many
continuous characters.

The proof: the character group of `G` contains an uncountable family `(χ_b)` which is either
independent over `ℤ` or, for a prime `p`, independent modulo `p` (`exists_uncountable_independent`).
Pass to a subfamily indexed by a set `A` of cardinality `ℵ₁`, which injects into `ℕ → Bool`.
Let `H` be the circle in the first case and the group of `p`-th roots of unity in the second;
in both cases every continuous character of `H` is a power of the inclusion. Then
`g ↦ (χ_a g)_a` maps `G` onto `K = A → H` (`surjective_of_independent`), the product `K` is
separable (`separableSpace_pi_of_injective`) and hence has a countable dense subgroup, and the
coordinate characters of `K` are uncountably many.

In Dikranjan and Shakhmatov's proof that a compact abelian group with uncountably many
characters is not determined (their Corollary 2.6, arXiv:0807.3846), the corresponding step is
obtained from the structure theory of compact abelian groups: a non-metrizable compact abelian
group maps continuously onto `H ^ ω₁`, where `H` is the circle or a cyclic group of prime order,
and this power is separable. The argument here replaces the structure theory by the elementary
one just described; this replacement is this project's own write-up of standard ideas and is
not claimed to be new.

This file was written by Claude (Anthropic's AI model) working under the direction of
Lucas Wiman (lucaswiman).
-/

@[expose] public section

namespace TopologyByExample.OpenProblems.Solutions.CompactAbelian

open Real Cardinal TopologicalSpace

/-- For `p > 1`, the generator `circleRootGen p` of the `p`-th roots of unity is not `1`. -/
theorem circleRootGen_ne_one {p : ℕ} (hp : 1 < p) : circleRootGen p ≠ 1 := by
  intro h
  obtain ⟨n, hn⟩ := Circle.exp_eq_one.mp h
  have hp' : (p : ℝ) ≠ 0 := by positivity
  have h1 : (n : ℝ) * p = 1 := by
    field_simp at hn
    linarith
  have h2 : n * (p : ℤ) = 1 := by exact_mod_cast h1
  have := Int.eq_one_of_mul_eq_one_left (by positivity) h2
  omega

/-- An uncountable type in `Type` contains a subset of cardinality `ℵ₁`, which also injects into
`ℕ → Bool`. -/
theorem exists_uncountable_embeddings (B : Type) [Uncountable B] :
    ∃ (A : Type) (_ : Uncountable A) (e₁ : A → B) (e₂ : A → ℕ → Bool),
      Function.Injective e₁ ∧ Function.Injective e₂ := by
  let A := (ℵ₁ : Cardinal.{0}).out
  have hA : #A = ℵ₁ := Cardinal.mk_out _
  have h1 : ℵ₁ ≤ #B := by
    rw [← Cardinal.succ_aleph0]
    exact Order.succ_le_of_lt (Cardinal.aleph0_lt_mk_iff.mpr ‹_›)
  have h2 : ℵ₁ ≤ #(ℕ → Bool) := by
    rw [← Cardinal.power_def, Cardinal.mk_bool, Cardinal.mk_nat, Cardinal.two_power_aleph0]
    exact Cardinal.aleph_one_le_continuum
  obtain ⟨e₁⟩ := (Cardinal.le_def A B).mp (hA ▸ h1)
  obtain ⟨e₂⟩ := (Cardinal.le_def A (ℕ → Bool)).mp (hA ▸ h2)
  have hu : Uncountable A :=
    Cardinal.aleph0_lt_mk_iff.mp (by rw [hA]; exact Cardinal.aleph0_lt_aleph_one)
  exact ⟨A, hu, e₁, e₂, e₁.injective, e₂.injective⟩

/-- The conclusion of the main theorem for `K = A → H`, from an independent family of continuous
homomorphisms `G → H` indexed by an uncountable set `A` which injects into `ℕ → Bool`. -/
theorem exists_separableQuotient_of_family (hsep : CompactAbelianCharsSeparate)
    {G H A : Type} [CommGroup G] [TopologicalSpace G] [CompactSpace G]
    [CommGroup H] [TopologicalSpace H] [IsTopologicalGroup H] [CompactSpace H] [T2Space H]
    [SeparableSpace H] [Uncountable A]
    (ι : ContinuousMonoidHom H Circle)
    (hpow : ∀ φ : ContinuousMonoidHom H Circle, ∃ n : ℤ, ∀ h, φ h = ι h ^ n)
    {h₀ : H} (hh₀ : ι h₀ ≠ 1) {e : A → ℕ → Bool} (he : Function.Injective e)
    (χ : A → ContinuousMonoidHom G H)
    (hind : ∀ (s : Finset A) (n : A → ℤ), (∀ g, ∏ a ∈ s, ι (χ a g) ^ n a = 1) →
      ∀ a ∈ s, ∀ h, ι h ^ n a = 1) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧
      ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle) := by
  have : Nonempty H := ⟨h₀⟩
  have : SeparableSpace (A → H) := separableSpace_pi_of_injective e he
  exact ⟨A → H, inferInstance, inferInstance, inferInstance, inferInstance, inferInstance,
    piHom χ, surjective_of_independent hsep ι hpow χ hind, exists_countable_dense_subgroup,
    not_countable_char_pi ι hh₀⟩

/-- A compact abelian group with uncountably many continuous characters maps onto a compact
Hausdorff abelian group which has a countable dense subgroup and uncountably many continuous
characters (assuming that continuous characters separate the points of compact Hausdorff abelian
groups). -/
theorem exists_separableQuotient (hsep : CompactAbelianCharsSeparate)
    {G : Type} [CommGroup G] [TopologicalSpace G] [CompactSpace G]
    (hG : ¬ Countable (ContinuousMonoidHom G Circle)) :
    ∃ (K : Type) (_ : CommGroup K) (_ : TopologicalSpace K), IsTopologicalGroup K ∧
      CompactSpace K ∧ T2Space K ∧
      ∃ f : ContinuousMonoidHom G K, Function.Surjective f ∧
        (∃ D : Subgroup K, (D : Set K).Countable ∧ Dense (D : Set K)) ∧
        ¬ Countable (ContinuousMonoidHom K Circle) := by
  obtain ⟨B, x, hB, hx⟩ := exists_uncountable_independent hG
  obtain ⟨A, hA, e₁, e₂, he₁, he₂⟩ := exists_uncountable_embeddings B
  have hprod : ∀ (s : Finset A) (n : A → ℤ) (g : G),
      (∏ a ∈ s, x (e₁ a) ^ n a) g = ∏ a ∈ s, x (e₁ a) g ^ n a := by
    intro s n g
    rw [← evalHom_apply g, map_prod]
    simp only [map_zpow, evalHom_apply]
  rcases hx with hx | ⟨p, hp, hx⟩
  · refine exists_separableQuotient_of_family hsep (ContinuousMonoidHom.id Circle)
      (fun φ => exists_zpow_of_circle_char φ) (h₀ := circleRootGen 2)
      (circleRootGen_ne_one one_lt_two) he₂ (fun a => x (e₁ a)) ?_
    intro s n hrel a ha h
    have h1 : ∏ a ∈ s, x (e₁ a) ^ n a = 1 := ContinuousMonoidHom.ext fun g => by
      rw [hprod]
      exact hrel g
    rw [(hx.comp_injective he₁) s n h1 a ha, zpow_zero]
  · have hp0 : p ≠ 0 := hp.ne_zero
    have hmem : ∀ b g, x b g ∈ circleRoots p := fun b g => by
      rw [mem_circleRoots, ← ContinuousMonoidHom.pow_apply, hx.1 b]
      rfl
    let χ : A → ContinuousMonoidHom G (circleRoots p) := fun a =>
      ⟨(x (e₁ a) : G →* Circle).codRestrict (circleRoots p) (hmem (e₁ a)),
        (x (e₁ a)).continuous.subtype_mk _⟩
    let ι : ContinuousMonoidHom (circleRoots p) Circle :=
      ⟨(circleRoots p).subtype, continuous_subtypeVal⟩
    refine exists_separableQuotient_of_family hsep ι
      (fun φ => exists_zpow_of_circleRoots_hom hp0 φ.toMonoidHom)
      (h₀ := ⟨circleRootGen p, circleRootGen_mem hp0⟩) (circleRootGen_ne_one hp.one_lt) he₂ χ ?_
    intro s n hrel a ha h
    have h1 : ∏ a ∈ s, x (e₁ a) ^ n a = 1 := ContinuousMonoidHom.ext fun g => by
      rw [hprod]
      exact hrel g
    obtain ⟨k, hk⟩ := (hx.comp_injective he₁).2 s n h1 a ha
    have hh : (h : Circle) ^ p = 1 := mem_circleRoots.mp h.property
    change (h : Circle) ^ n a = 1
    rw [hk, zpow_mul, zpow_natCast, hh, one_zpow]

end TopologyByExample.OpenProblems.Solutions.CompactAbelian
