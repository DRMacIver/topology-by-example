/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.BorelConjecture.Criteria
import Mathlib.Data.Set.Finite.Lattice
import Mathlib.Order.Interval.Finset.Nat
import TopologyByExample.Forcing.Definability.Choice
import TopologyByExample.Forcing.Model.Naturals

/-!
# Borel's conjecture fails when the bounding number is `ℵ₁`

Suppose `𝔟 = ℵ₁`. There is a sequence of length `ω₁` which is unbounded on every uncountable set
of indices. Let `v` take every value infinitely often. If the slowly growing code of `a` never
agrees with `v` along `f` beyond `N`, then `a` lies in a compact set which depends only on `f`, `v`
and `N`: once `v` guesses the number of an initial segment, the next segment must have a small
number. So one function eventually dominates all functions whose codes are missed by `v`, and there
are only countably many of them in the sequence. A second function predicts their codes.

* `not_borelIn_of_boundingNumberEqAleph1In`: if `𝔟 = ℵ₁` in a transitive model, then Borel's
  conjecture fails in it.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing.BorelIn

open TransitiveModel

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- If `𝔟 = ℵ₁`, some sequence of length `ω₁` is unbounded on every uncountable set of
indices. Bound the first `δ` members of an unbounded family by the function with index `δ`. -/
private theorem exists_unbounded_sequence (hb : BoundingNumberEqAleph1In M) :
    ∃ G ∈ M, ZFSet.IsFunc (aleph1In M) (omegaFunsIn M) G ∧ ∀ b : ℕ → ℕ, code.{u} b ∈ M →
      ∃ ξ ∈ aleph1In M, ∀ δ ∈ aleph1In M, ξ ∈ δ → ∀ a, ZFSet.pair δ (code a) ∈ G →
        ¬ Dominated a b := by
  obtain ⟨F, hF, ⟨e, he, hei⟩, hs, hu⟩ := hb
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  let P (δ g : ZFSet.{u}) := ∀ x ∈ F, ∀ ξ ∈ δ, ZFSet.pair x ξ ∈ e →
    ∃ N ∈ ZFSet.omega, ∀ n ∈ ZFSet.omega, N ⊆ n → ∀ i ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      ZFSet.pair n i ∈ x → ZFSet.pair n j ∈ g → i ⊆ j
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ x ∈ ρ 2, ∀ ξ ∈ ρ 0, ZFSet.pair x ξ ∈ ρ 3 →
        ∃ N ∈ ρ 4, ∀ n ∈ ρ 4, N ⊆ n → ∀ i ∈ ρ 4, ∀ j ∈ ρ 4,
          ZFSet.pair n i ∈ x → ZFSet.pair n j ∈ ρ 1 → i ⊆ j) :=
      PureDelta0.ball 2 (PureDelta0.ball 1 ((PureDelta0.pair_mem 1 0 5).imp
        (PureDelta0.bex 6 (PureDelta0.ball 7 ((PureDelta0.subset 1 0).imp
          (PureDelta0.ball 8 (PureDelta0.ball 9 ((PureDelta0.pair_mem 2 1 5).imp
            ((PureDelta0.pair_mem 2 0 7).imp (PureDelta0.subset 1 0))))))))))
    exact (h.toDefinable2 (M := M) [F, e, ZFSet.omega]
      (by simp [hW, hF, he])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (δ) (b : ℕ → ℕ) : P δ (code b) ↔
      ∀ a, code a ∈ F → ∀ ξ ∈ δ, ZFSet.pair (code a) ξ ∈ e → Dominated a b := by
    simp only [P, forall_mem_omega, exists_mem_omega, zfNat_subset_iff, pair_code]
    constructor
    · intro h a ha ξ hξ hp
      obtain ⟨N, hN⟩ := h _ ha ξ hξ hp
      exact ⟨N, fun n hn ↦ hN n hn _ _ (pair_code.mpr rfl) rfl⟩
    · intro h x hx ξ hξ hp
      obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
      obtain ⟨N, hN⟩ := h a hx ξ hξ hp
      exact ⟨N, fun n hn i j hi hj ↦ pair_code.mp hi ▸ hj ▸ hN n hn⟩
  obtain ⟨G, hG, hGf, hGs⟩ := exists_selector_of_definable h1 (omegaFunsIn_mem (M := M)) hP
    fun δ hδ ↦ by
      let D := ZFSet.sep (fun x ↦ ∃ ξ ∈ δ, ZFSet.pair x ξ ∈ e) F
      have hδM : δ ∈ M := TransitiveModel.trans h1 hδ
      have hD : D ∈ M := by
        have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∃ ξ ∈ ρ 1, ZFSet.pair (ρ 0) ξ ∈ ρ 2) :=
          PureDelta0.bex 1 (PureDelta0.pair_mem 1 0 3)
        exact sep_mem_of_definable ((h.toDefinable1 (M := M) [δ, e]
          (by simp [he, hδM])).of_iff fun _ _ ↦ Iff.rfl) hF
      have hDc : IsCountableIn M D := by
        refine isCountableIn_of_hasInjectionIn hD hδM ⟨restrict e D, restrict_mem he hD,
          ⟨fun p hp ↦ ?_, fun x hx ↦ ?_⟩, fun x hx y hy z _ hxz hyz ↦ ?_⟩
          (isCountableIn_of_mem_aleph1In hδ)
        · obtain ⟨hp, x, hx, z, rfl⟩ := mem_restrict.mp hp
          obtain ⟨hxF, ξ, hξ, hxξ⟩ := ZFSet.mem_sep.mp hx
          rw [(isFunction_of_isFunc hei.1).2 _ _ _ hp hxξ]
          exact ZFSet.pair_mem_prod.mpr ⟨hx, hξ⟩
        · obtain ⟨hxF, ξ, hξ, hxξ⟩ := ZFSet.mem_sep.mp hx
          exact ⟨ξ, pair_mem_restrict.mpr ⟨hxξ, hx⟩, fun z hz ↦
            (isFunction_of_isFunc hei.1).2 _ _ _ (pair_mem_restrict.mp hz).1 hxξ⟩
        · have hz := (pair_mem_restrict.mp hxz).1
          exact hei.2 x (ZFSet.mem_sep.mp hx).1 y (ZFSet.mem_sep.mp hy).1 z
            (ZFSet.pair_mem_prod.mp (hei.1.1 hz)).2 hz (pair_mem_restrict.mp hyz).1
      obtain ⟨b, hb, hbs⟩ := exists_bound_of_countable hD hDc
        fun _ h ↦ hs (ZFSet.mem_sep.mp h).1
      exact ⟨_, code_mem_iff.mpr hb, (hPn δ b).mpr fun a ha ξ hξ hp ↦
        hbs a (ZFSet.mem_sep.mpr ⟨ha, ξ, hξ, hp⟩)⟩
  refine ⟨G, hG, hGf, fun b hb ↦ ?_⟩
  by_contra! hno
  obtain ⟨x, hx, hxb⟩ := hu _ (code_mem_iff.mpr hb)
  obtain ⟨a, rfl, -⟩ := exists_code_in (hs hx)
  obtain ⟨ξ, hξ, -⟩ := hei.1.2 _ hx
  obtain ⟨δ, hδ, hξδ, c, hc, hcb⟩ := hno ξ (ZFSet.pair_mem_prod.mp (hei.1.1 hξ)).2
  have h := hGs δ hδ
  rw [apply_eq_of_mem (isFunction_of_isFunc hGf) hc] at h
  exact hxb (eventuallyLe_code.mpr (((hPn δ c).mp h a hx ξ hξδ hξ).trans hcb))

/-- If `𝔟 = ℵ₁` then Borel's conjecture fails. An unbounded sequence of length `ω₁` gives a
family of codes such that a function guessing all initial segments infinitely often predicts
all but countably many members. A second function predicts the others. -/
theorem _root_.TopologyByExample.Forcing.not_borelIn_of_boundingNumberEqAleph1In
    (hb : BoundingNumberEqAleph1In M) : ¬ BorelIn M := by
  obtain ⟨G, hG, hGf, hGb⟩ := exists_unbounded_sequence hb
  have hW : ZFSet.omega.{u} ∈ M := omega_mem
  have h1 : aleph1In M ∈ M := aleph1In_mem
  have hO : omegaFunsIn M ∈ M := omegaFunsIn_mem
  have hF : ran G ∈ M := ran_mem hG
  have hFs : ran G ⊆ omegaFunsIn M := fun x hx ↦ by
    obtain ⟨δ, hδ⟩ := mem_ran.mp hx
    exact (ZFSet.pair_mem_prod.mp (hGf.1 hδ)).2
  have hsucc {ξ : ZFSet.{u}} (hξ : ξ ∈ aleph1In M) : insert ξ ξ ∈ aleph1In M :=
    (isLimitOrdinal_aleph1In (M := M)).2.2 _ hξ
  have hFu : ¬ IsCountableIn M (ran G) := fun hc ↦ by
    obtain ⟨b, hbM, hbs⟩ := exists_bound_of_countable hF hc hFs
    obtain ⟨ξ, hξ, hξb⟩ := hGb b hbM
    obtain ⟨x, hx, -⟩ := hGf.2 _ (hsucc hξ)
    obtain ⟨a, rfl, -⟩ := exists_code_in (hFs (mem_ran.mpr ⟨_, hx⟩))
    exact hξb _ (hsucc hξ) (ZFSet.mem_insert _ _) a hx (hbs a (mem_ran.mpr ⟨_, hx⟩))
  obtain ⟨E, hE, C, hC, hCf, hst, hX, hXs, hXc, hXu, hXb, hXn⟩ :=
    exists_nested_family hF hFs (hasInjectionIn_ran_of_func h1 hG hGf) hFu
  refine not_borelIn_of_predicts hX hXs hXc hXu hXb hXn fun f hf hfn ↦ ?_
  obtain ⟨v, hv, hvs⟩ := exists_repeating M
  let P (k b : ZFSet.{u}) := ∀ g ∈ ran G, ∀ x ∈ omegaFunsIn M, ∀ N ∈ ZFSet.omega,
    ZFSet.pair g x ∈ C → N ⊆ k → (∀ n ∈ ZFSet.omega, ∀ m ∈ ZFSet.omega, ∀ j ∈ ZFSet.omega,
      N ⊆ n → ZFSet.pair n m ∈ code f → ZFSet.pair n j ∈ code v → ZFSet.pair m j ∉ x) →
    ∀ l ∈ ZFSet.omega, ZFSet.pair k l ∈ g → l ⊆ b
  have hP : Definable2 M P := by
    have h : PureDelta0 (fun ρ : ℕ → ZFSet.{u} ↦ ∀ g ∈ ρ 2, ∀ x ∈ ρ 3, ∀ N ∈ ρ 4,
        ZFSet.pair g x ∈ ρ 5 → N ⊆ ρ 0 → (∀ n ∈ ρ 4, ∀ m ∈ ρ 4, ∀ j ∈ ρ 4,
          N ⊆ n → ZFSet.pair n m ∈ ρ 6 → ZFSet.pair n j ∈ ρ 7 → ZFSet.pair m j ∉ x) →
        ∀ l ∈ ρ 4, ZFSet.pair (ρ 0) l ∈ g → l ⊆ ρ 1) :=
      PureDelta0.ball 2 (PureDelta0.ball 4 (PureDelta0.ball 6
        ((PureDelta0.pair_mem 2 1 8).imp ((PureDelta0.subset 0 3).imp
          ((PureDelta0.ball 7 (PureDelta0.ball 8 (PureDelta0.ball 9 ((PureDelta0.subset 3 2).imp
            ((PureDelta0.pair_mem 2 1 12).imp ((PureDelta0.pair_mem 2 0 13).imp
              (PureDelta0.pair_mem 1 0 4).not)))))).imp
            (PureDelta0.ball 7 ((PureDelta0.pair_mem 4 0 3).imp (PureDelta0.subset 0 5))))))))
    exact (h.toDefinable2 (M := M) [ran G, omegaFunsIn M, ZFSet.omega, C, code f, code v]
      (by simp [hW, hF, hO, hC, hf, hv])).of_iff fun _ _ ↦ Iff.rfl
  have hPn (k b : ℕ) : P (zfNat k) (zfNat b) ↔ ∀ a x, ZFSet.pair (code a) (code x) ∈ C →
      ∀ N, N ≤ k → (∀ n, N ≤ n → x (f n) ≠ v n) → a k ≤ b := by
    simp only [P, forall_mem_omega, zfNat_subset_iff, pair_code]
    constructor
    · intro h a x hax N hN hno
      obtain ⟨ha, hx⟩ := ZFSet.pair_mem_prod.mp (hCf.1 hax)
      refine h _ ha _ hx N hax hN ?_ _ (pair_code.mpr rfl)
      rintro n _ _ hn rfl rfl
      exact fun h ↦ hno n hn (pair_code.mp h)
    · intro h g hg x hx N hgx hN hno l hl
      obtain ⟨a, rfl, -⟩ := exists_code_in (hFs hg)
      obtain ⟨x, rfl, -⟩ := exists_code_in hx
      exact pair_code.mp hl ▸ h a x hgx N hN fun n hn he ↦ hno n _ _ hn rfl rfl (pair_code.mpr he)
  obtain ⟨b, hbM, hbs⟩ := choose_fun hP fun k ↦ by
    simp only [hPn]
    choose B hB using fun N ↦ hE.compact hfn hvs N k
    exact ⟨(Finset.range (k + 1)).sup B, fun a x hax N hN hno ↦ (hB N a x (hst a x hax) hno).trans
      (Finset.le_sup (Finset.mem_range.mpr (Nat.lt_succ_of_le hN)))⟩
  simp only [hPn] at hbs
  obtain ⟨ξ, hξ, hξb⟩ := hGb b hbM
  have hξs := hsucc hξ
  obtain ⟨D, hD, hDc, hDs, hDm⟩ := exists_countable_image h1 hG hGf (TransitiveModel.trans h1 hξs)
    (isCountableIn_of_mem_aleph1In hξs)
  obtain ⟨L, hL, hLc, hLs, hLm⟩ := exists_countable_image hF hC hCf hD hDc
  obtain ⟨h, hh, hhp⟩ := exists_predicts_of_countable hL hLc hLs hf
  refine ⟨v, h, hv, hh, fun x hx N ↦ ?_⟩
  by_cases hxL : code x ∈ L
  · obtain ⟨n, hn, he⟩ := hhp x hxL N
    exact ⟨n, hn, Or.inr he⟩
  by_contra! hno
  obtain ⟨g, hg⟩ := mem_ran.mp hx
  have hgF := (ZFSet.pair_mem_prod.mp (hCf.1 hg)).1
  obtain ⟨a, rfl, -⟩ := exists_code_in (hFs hgF)
  obtain ⟨δ, hδ⟩ := mem_ran.mp hgF
  have hδ1 := (ZFSet.pair_mem_prod.mp (hGf.1 hδ)).1
  have hδξ : δ ∉ insert ξ ξ := fun h ↦ hxL (hLm _ (hDm δ h _ hδ) _ hg)
  rw [ZFSet.mem_insert_iff, not_or] at hδξ
  have ho := isOrdinal_aleph1In (M := M)
  have hlt : ξ ∈ δ := by
    rcases (ho.mem hξ).mem_trichotomous (ho.mem hδ1) with h | h | h
    · exact h
    · exact (hδξ.1 h.symm).elim
    · exact (hδξ.2 h).elim
  exact hξb δ hδ1 hlt a hδ ⟨N, fun k hk ↦ hbs k a x hg N hk fun n hn ↦ (hno n hn).1⟩

end TopologyByExample.Forcing.BorelIn
