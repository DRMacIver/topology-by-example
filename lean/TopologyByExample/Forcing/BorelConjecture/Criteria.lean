/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelConjecture.StallCodes
public import TopologyByExample.Forcing.Universe.Properties
import TopologyByExample.Forcing.Model.Naturals

/-!
# Criteria for a counterexample to Borel's conjecture

Borel's conjecture is used in the form `BorelIn`, about nested families of functions `x` with
`x i ≤ i`: the value of a member at one coordinate determines its earlier values.

* `predict_at_slower`: a function that agrees infinitely often with each member of a nested family
  along `f'` gives one that does so along any `f ≤ f'`.
* `not_borelIn_of_predicts`: Borel's conjecture fails if some uncountable nested family of at most
  `ℵ₁` functions is predicted by two functions along every function above the identity.
* `exists_nested_family`: slowly growing codes turn an uncountable family of functions into an
  uncountable nested family.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BorelIn

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-! ### Predictions at a slower function -/

/-- The nested families of `BorelIn`: the value at one coordinate determines the earlier ones. -/
@[expose] def Nested (X : ZFSet.{u}) : Prop :=
  ∀ x ∈ X, ∀ y ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, i ⊆ j →
    apply x j = apply y j → apply x i = apply y i

/-- Every member of `X` agrees infinitely often with `g` along `f`. -/
@[expose] def Predicts (X : ZFSet.{u}) (f g : ℕ → ℕ) : Prop :=
  ∀ a : ℕ → ℕ, code a ∈ X → ∀ N, ∃ n, N ≤ n ∧ a (f n) = g n

theorem predict_at_slower {X : ZFSet.{u}} (hX : X ∈ M) (hs : X ⊆ omegaFunsIn M)
    (hn : Nested X) {f f' g : ℕ → ℕ} (hf : code.{u} f ∈ M) (hf' : code.{u} f' ∈ M)
    (hg : code.{u} g ∈ M) :
    ∃ g' : ℕ → ℕ, code.{u} g' ∈ M ∧ ∀ a, code.{u} a ∈ X → ∀ n, f n ≤ f' n →
      a (f' n) = g n → a (f n) = g' n := by
  let P (n k : ZFSet.{u}) := ∀ x ∈ X, ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ l ∈ ZFSet.omega,
    ZFSet.pair n i ∈ code f → ZFSet.pair n j ∈ code f' → ZFSet.pair n l ∈ code g → i ⊆ j →
      ZFSet.pair j l ∈ x → ZFSet.pair i k ∈ x
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, ∀ i ∈ ρ 3, ∀ j ∈ ρ 3, ∀ l ∈ ρ 3,
        ZFSet.pair (ρ 0) i ∈ ρ 4 → ZFSet.pair (ρ 0) j ∈ ρ 5 → ZFSet.pair (ρ 0) l ∈ ρ 6 →
          i ⊆ j → ZFSet.pair j l ∈ x → ZFSet.pair i (ρ 1) ∈ x) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 5 (PureDelta0.ball 6
        ((PureDelta0.pair_mem 4 2 8).imp ((PureDelta0.pair_mem 4 1 9).imp
          ((PureDelta0.pair_mem 4 0 10).imp ((PureDelta0.subset 2 1).imp
            ((PureDelta0.pair_mem 1 0 3).imp (PureDelta0.pair_mem 2 5 3)))))))))
    exact (h.toDefinable2 (M := M) [X, ZFSet.omega, code f, code f', code g]
      (by simp [omega_mem (M := M), hX, hf, hf', hg])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n k : ℕ) : P (zfNat n) (zfNat k) ↔
      ∀ a, code a ∈ X → f n ≤ f' n → a (f' n) = g n → a (f n) = k := by
    simp only [P, forall_mem_omega, zfNat_subset_iff, pair_code]
    constructor
    · exact fun h a ha hle he ↦ pair_code.mp (h _ ha _ _ _ rfl rfl rfl hle (pair_code.mpr he))
    · rintro h x hx _ _ _ rfl rfl rfl hle he
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      exact pair_code.mpr (h a hx hle (pair_code.mp he))
  obtain ⟨g', hg', hs'⟩ := choose_fun hP fun n ↦ by
    simp only [hPn]
    by_cases h : ∃ a, code.{u} a ∈ X ∧ f n ≤ f' n ∧ a (f' n) = g n
    · obtain ⟨a, ha, hle, he⟩ := h
      refine ⟨a (f n), fun b hb _ he' ↦ ?_⟩
      have := hn _ hb _ ha _ (zfNat_mem_omega (f n)) _ (zfNat_mem_omega (f' n))
        (zfNat_subset_iff.mpr hle)
      simp only [apply_code, zfNat_injective.eq_iff] at this
      exact this (he'.trans he.symm)
    · exact ⟨0, fun a ha hle he ↦ (h ⟨a, ha, hle, he⟩).elim⟩
  exact ⟨g', hg', fun a ha n ↦ (hPn _ _).mp (hs' n) a ha⟩

/-! ### Criteria for a counterexample -/

/-- The image of a countable set under a function of the model. -/
theorem exists_countable_image {A B C K : ZFSet.{u}} (hA : A ∈ M) (hC : C ∈ M)
    (hf : ZFSet.IsFunc A B C) (hK : K ∈ M) (hc : IsCountableIn M K) :
    ∃ L ∈ M, IsCountableIn M L ∧ L ⊆ B ∧ ∀ y ∈ K, ∀ z, ZFSet.pair y z ∈ C → z ∈ L := by
  have hI : K ∩ A ∈ M := inter_mem hK hA
  have hr : ZFSet.IsFunc (K ∩ A) B (restrict C (K ∩ A)) := by
    refine ⟨fun p hp ↦ ?_, fun y hy ↦ ?_⟩
    · obtain ⟨hp, y, hy, z, rfl⟩ := mem_restrict.mp hp
      exact ZFSet.pair_mem_prod.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (hf.1 hp)).2⟩
    · obtain ⟨z, hz, hu⟩ := hf.2 y (ZFSet.mem_inter.mp hy).2
      exact ⟨z, pair_mem_restrict.mpr ⟨hz, hy⟩, fun w hw ↦ hu w (pair_mem_restrict.mp hw).1⟩
  have hM := restrict_mem hC hI
  refine ⟨ran (restrict C (K ∩ A)), ran_mem hM, ?_, fun z hz ↦ ?_, fun y hy z hz ↦ ?_⟩
  · exact isCountableIn_of_hasInjectionIn (ran_mem hM) hK
      (hasInjectionIn_trans (ran_mem hM) hI hK (hasInjectionIn_ran_of_func hI hM hr)
        (hasInjectionIn_of_subset hI fun _ h ↦ (ZFSet.mem_inter.mp h).1)) hc
  · obtain ⟨y, hy⟩ := mem_ran.mp hz
    exact (ZFSet.pair_mem_prod.mp (hr.1 hy)).2
  · exact mem_ran.mpr ⟨y, pair_mem_restrict.mpr
      ⟨hz, ZFSet.mem_inter.mpr ⟨hy, (ZFSet.pair_mem_prod.mp (hf.1 hz)).1⟩⟩⟩

/-- Countably many functions are predicted along `f` by one function. -/
theorem exists_predicts_of_countable {D : ZFSet.{u}} (hD : D ∈ M)
    (hc : IsCountableIn M D) (hs : D ⊆ omegaFunsIn M) {f : ℕ → ℕ} (hf : code.{u} f ∈ M) :
    ∃ g : ℕ → ℕ, code.{u} g ∈ M ∧ Predicts D f g := by
  rcases (isCountableIn_iff_empty_or_surj hD).mp hc with rfl | ⟨s, hsM, hsf, hss⟩
  · exact ⟨f, hf, fun a ha ↦ (ZFSet.notMem_empty _ ha).elim⟩
  obtain ⟨v, hv, hvs⟩ := exists_repeating M
  let P (n k : ZFSet.{u}) := ∀ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega, ∀ x ∈ D,
    ZFSet.pair n m ∈ code v → ZFSet.pair m x ∈ s → ZFSet.pair n j ∈ code f → ZFSet.pair j k ∈ x
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ m ∈ ρ 2, ∀ j ∈ ρ 2, ∀ x ∈ ρ 3,
        ZFSet.pair (ρ 0) m ∈ ρ 4 → ZFSet.pair m x ∈ ρ 5 → ZFSet.pair (ρ 0) j ∈ ρ 6 →
          ZFSet.pair j (ρ 1) ∈ x) :=
      PureDelta0.ball 2 (PureDelta0.ball 3 (PureDelta0.ball 5
        ((PureDelta0.pair_mem 3 2 7).imp ((PureDelta0.pair_mem 2 0 8).imp
          ((PureDelta0.pair_mem 3 1 9).imp (PureDelta0.pair_mem 1 4 0))))))
    exact (h.toDefinable2 (M := M) [ZFSet.omega, D, code v, s, code f]
      (by simp [omega_mem (M := M), hD, hv, hsM, hf])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (n k : ℕ) : P (zfNat n) (zfNat k) ↔
      ∀ a, code a ∈ D → ZFSet.pair (zfNat (v n)) (code a) ∈ s → a (f n) = k := by
    simp only [P, forall_mem_omega, pair_code]
    constructor
    · exact fun h a ha hp ↦ pair_code.mp (h _ _ _ ha rfl hp rfl)
    · rintro h _ _ x hx rfl hp rfl
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      exact pair_code.mpr (h a hx hp)
  obtain ⟨g, hg, hgs⟩ := choose_fun hP fun n ↦ by
    simp only [hPn]
    obtain ⟨x, hx, hu⟩ := hsf.2 _ (zfNat_mem_omega (v n))
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs (ZFSet.pair_mem_prod.mp (hsf.1 hx)).2)
    exact ⟨a (f n), fun b _ hb ↦ by rw [code_injective (hu _ hb)]⟩
  refine ⟨g, hg, fun a ha N ↦ ?_⟩
  obtain ⟨m, hm, hp⟩ := hss _ ha
  obtain ⟨m, rfl⟩ := mem_omega_iff.mp hm
  obtain ⟨n, hn, rfl⟩ := hvs m N
  exact ⟨n, hn, (hPn _ _).mp (hgs n) a ha hp⟩

/-- It suffices to predict an uncountable nested family along functions above the identity. -/
theorem not_borelIn_of_predicts {X : ZFSet.{u}} (hX : X ∈ M) (hs : X ⊆ omegaFunsIn M)
    (hc : HasInjectionIn M X (aleph1In M)) (hu : ¬ IsCountableIn M X)
    (hb : ∀ a, code a ∈ X → ∀ i, a i ≤ i) (hn : Nested X)
    (hp : ∀ f : ℕ → ℕ, code.{u} f ∈ M → (∀ n, n ≤ f n) → ∃ g h : ℕ → ℕ,
      code.{u} g ∈ M ∧ code.{u} h ∈ M ∧ ∀ a, code a ∈ X →
        ∀ N, ∃ n, N ≤ n ∧ (a (f n) = g n ∨ a (f n) = h n)) : ¬ BorelIn M := by
  intro hB
  refine hu (hB X hX hs hc (fun x hx ↦ ?_) hn fun f hf ↦ ?_)
  · obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
    refine forall_mem_omega.mpr fun i ↦ ?_
    rw [apply_code]
    exact zfNat_subset_iff.mpr (hb a hx i)
  obtain ⟨f, rfl, hfM⟩ := exists_code_in hf
  have hP : Definable2 M (fun n k ↦ n ⊆ k ∧ ∀ i ∈ ZFSet.omega, ZFSet.pair n i ∈ code f → i ⊆ k) :=
    ((PureDelta0.subset 0 1).and (PureDelta0.ball 2 ((PureDelta0.pair_mem 1 0 4).imp
      (PureDelta0.subset 0 2)))).toDefinable2 (M := M) [ZFSet.omega, code f]
        (by simp [omega_mem (M := M), hfM]) |>.of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨f', hf', hs'⟩ := choose_fun hP fun n ↦ by
    simp only [forall_mem_omega, zfNat_subset_iff, pair_code]
    exact ⟨max n (f n), le_max_left _ _, fun i hi ↦ hi ▸ le_max_right _ _⟩
  simp only [forall_mem_omega, zfNat_subset_iff, pair_code] at hs'
  obtain ⟨g, h, hg, hh, hgh⟩ := hp f' hf' fun n ↦ (hs' n).1
  obtain ⟨g', hg', hgs⟩ := predict_at_slower hX hs hn hfM hf' hg
  obtain ⟨h', hh', hhs⟩ := predict_at_slower hX hs hn hfM hf' hh
  refine ⟨_, code_mem_iff.mpr hg', _, code_mem_iff.mpr hh', fun x hx ↦ ?_⟩
  obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
  simp only [forall_mem_omega, exists_mem_omega, apply_code, zfNat_subset_iff,
    zfNat_injective.eq_iff]
  intro N
  obtain ⟨n, hn', h⟩ := hgh a hx N
  exact ⟨n, hn', h.imp (hgs a hx n ((hs' n).2 _ rfl)) (hhs a hx n ((hs' n).2 _ rfl))⟩

/-- An uncountable family of functions gives an uncountable nested family of codes. -/
theorem exists_nested_family {F : ZFSet.{u}} (hF : F ∈ M) (hs : F ⊆ omegaFunsIn M)
    (hc : HasInjectionIn M F (aleph1In M)) (hu : ¬ IsCountableIn M F) :
    ∃ E : (ℕ → ℕ) → ℕ → ℕ, Numbers E ∧ ∃ C ∈ M, ZFSet.IsFunc F (omegaFunsIn M) C ∧
      (∀ a x : ℕ → ℕ, ZFSet.pair (code a) (code x) ∈ C → IsStall E a x) ∧
      ran C ∈ M ∧ ran C ⊆ omegaFunsIn M ∧ HasInjectionIn M (ran C) (aleph1In M) ∧
      ¬ IsCountableIn M (ran C) ∧ (∀ a, code a ∈ ran C → ∀ i, a i ≤ i) ∧ Nested (ran C) := by
  obtain ⟨E, hE, C, hC, hf, hst⟩ := exists_coding hF hs
  have hr : ran C ∈ M := ran_mem hC
  have hrs : ran C ⊆ omegaFunsIn M := fun x hx ↦ by
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hf.1 ha)).2
  have hof (x : ℕ → ℕ) (hx : code x ∈ ran C) : ∃ a, IsStall E a x := by
    obtain ⟨a, ha⟩ := mem_ran.mp hx
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs (ZFSet.pair_mem_prod.mp (hf.1 ha)).1)
    exact ⟨a, hst a x ha⟩
  refine ⟨E, hE, C, hC, hf, hst, hr, hrs,
    hasInjectionIn_trans hr hF aleph1In_mem (hasInjectionIn_ran_of_func hF hC hf) hc,
    fun h ↦ hu (isCountableIn_of_hasInjectionIn hF hr ⟨C, hC, ⟨fun p hp ↦ ?_, hf.2⟩, ?_⟩ h),
    fun x hx ↦ (hof x hx).choose_spec.le, ?_⟩
  · obtain ⟨a, ha, x, -, rfl⟩ := ZFSet.mem_prod.mp (hf.1 hp)
    exact ZFSet.pair_mem_prod.mpr ⟨ha, mem_ran.mpr ⟨a, hp⟩⟩
  · intro a ha b hb x hx hax hbx
    obtain ⟨a, rfl, -⟩ := exists_code_in (hs ha)
    obtain ⟨b, rfl, -⟩ := exists_code_in (hs hb)
    obtain ⟨x, rfl, -⟩ := exists_code_in (hrs hx)
    rw [hE.injective (hst a x hax) (hst b x hbx)]
  · intro x hx y hy
    obtain ⟨x, rfl, -⟩ := exists_code_in (hrs hx)
    obtain ⟨y, rfl, -⟩ := exists_code_in (hrs hy)
    obtain ⟨a, ha⟩ := hof x hx
    obtain ⟨b, hb⟩ := hof y hy
    simp only [forall_mem_omega, apply_code, zfNat_subset_iff, zfNat_injective.eq_iff]
    exact fun i j hij ↦ hE.nested ha hb hij

end TopologyByExample.Forcing.BorelIn
