/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base
import TopologyByExample.Forcing.Internal.Selector

/-!
# Colourings with centred classes

A poset is σ-centred if and only if it has a colouring with countably many colours such that finite
sets of elements of one colour have lower bounds. For a transitive model the finite sets may be
those of a smaller model which contains the set of conditions.

* `isSigmaCentredIn_of_covering_colours`, `isSigmaCentredIn_of_colours`: a poset with such a
  colouring is σ-centred.
* `centredColours_of_directed`: a colouring with directed classes has this property.
* `IsSigmaCentredIn.exists_colours`: a σ-centred poset which is an image of a set `W` gives such a
  colouring of `W`.

This file was written by Claude (Anthropic's AI model) working under the direction of
David R. MacIver.
-/

public section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- Finite sets of elements of one colour have lower bounds. -/
@[expose] def CentredColours (W Fn R c : ZFSet.{u}) : Prop :=
  ∀ n ∈ ZFSet.omega, ∀ A ∈ Fn, (∀ ξ ∈ A, ZFSet.pair ξ n ∈ c) →
    ∃ ζ ∈ W, ∀ ξ ∈ A, ZFSet.pair ζ ξ ∈ R

/-- A poset with centred colour classes is `σ`-centred. -/
theorem isSigmaCentredIn_of_covering_colours {N M : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel M] (Q : ForcingPoset N) (hQ : Q.P ∈ M) {c : ZFSet.{u}} (hc : c ∈ N)
    (hcov : ∀ p ∈ Q.P, ∃ n ∈ ZFSet.omega, ZFSet.pair p n ∈ c)
    (h : CentredColours Q.P (b3FinSubsetsIn M Q.P) Q.le c) : IsSigmaCentredIn N Q := by
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hR : Definable2 N (fun n C ↦ C ⊆ Q.P ∧ ∀ ξ ∈ Q.P, ξ ∈ C ↔ ZFSet.pair ξ n ∈ c) :=
    (((PureDelta0.subset 1 2).and (PureDelta0.ball 2 ((PureDelta0.mem 0 2).iff
      (PureDelta0.pair_mem 0 1 4)))).toDefinable2 (M := N) [Q.P, c]
        (by simp [Q.P_mem, hc])).of_iff fun _ _ ↦ Iff.rfl
  obtain ⟨F, hF, hFf, hFR⟩ := exists_selector_of_definable hω (powersetIn_mem Q.P_mem) hR
    fun n hn ↦ ⟨ZFSet.sep (fun ξ ↦ ZFSet.pair ξ n ∈ c) Q.P, (mem_powersetIn Q.P_mem).mpr
      ⟨sep_mem_of_definable (((PureDelta0.pair_mem 0 1 2).toDefinable1 (M := N) [n, c]
        (by simp [trans hω hn, hc])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem, ZFSet.sep_subset⟩,
          ZFSet.sep_subset, fun ξ hξ ↦ by simp [ZFSet.mem_sep, hξ]⟩
  have hFF := isFunction_of_isFunc hFf
  refine ⟨ran F, ran_mem hF, hasInjectionIn_ran_of_func hω hF hFf, fun C hC ↦ ?_, fun p hp ↦ ?_⟩
  · obtain ⟨n, hn⟩ := mem_ran.mp hC
    have hnω := (ZFSet.pair_mem_prod.mp (hFf.1 hn)).1
    obtain ⟨hCP, hCn⟩ := hFR n hnω
    rw [apply_eq_of_mem hFF hn] at hCP hCn
    refine ⟨hCP, fun A hA hAC hAf ↦ h n hnω A ?_ fun ξ hξ ↦ (hCn ξ (hCP (hAC hξ))).mp (hAC hξ)⟩
    exact b3_finSubset_mem_ground hQ hA (fun _ h ↦ hCP (hAC h)) hAf
  · obtain ⟨n, hnω, hn⟩ := hcov p hp
    exact ⟨_, mem_ran.mpr ⟨n, pair_apply_mem hFF (dom_eq_of_isFunc hFf ▸ hnω)⟩,
      ((hFR n hnω).2 p hp).mpr hn⟩

/-- A poset with a function into `ω` whose classes are centred is σ-centred. -/
theorem isSigmaCentredIn_of_colours {N M : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel M] (Q : ForcingPoset N) (hQ : Q.P ∈ M) {c : ZFSet.{u}} (hc : c ∈ N)
    (hcf : ZFSet.IsFunc Q.P ZFSet.omega c)
    (h : CentredColours Q.P (b3FinSubsetsIn M Q.P) Q.le c) : IsSigmaCentredIn N Q :=
  isSigmaCentredIn_of_covering_colours Q hQ hc (fun p hp ↦ have ⟨n, hn, _⟩ := hcf.2 p hp
    ⟨n, (ZFSet.pair_mem_prod.mp (hcf.1 hn)).2, hn⟩) h

/-- Finite sets of one colour have lower bounds when the colour classes are directed. -/
theorem centredColours_of_directed {W R c Fn : ZFSet.{u}} (h0 : ∃ ξ, ξ ∈ W)
    (hFn : ∀ A ∈ Fn, A ⊆ W ∧ Set.Finite {x | x ∈ A}) (hrefl : ∀ ξ ∈ W, ZFSet.pair ξ ξ ∈ R)
    (htrans : ∀ ξ ∈ W, ∀ η ∈ W, ∀ ζ ∈ W, ZFSet.pair ξ η ∈ R → ZFSet.pair η ζ ∈ R →
      ZFSet.pair ξ ζ ∈ R)
    (h : ∀ n ∈ ZFSet.omega, ∀ ξ ∈ W, ∀ η ∈ W, ZFSet.pair ξ n ∈ c → ZFSet.pair η n ∈ c →
      ∃ ζ ∈ W, ZFSet.pair ζ n ∈ c ∧ ZFSet.pair ζ ξ ∈ R ∧ ZFSet.pair ζ η ∈ R) :
    CentredColours W Fn R c := by
  intro n hn A hA hAc
  obtain ⟨hAW, hAf⟩ := hFn A hA
  have key : ∀ S : Set ZFSet.{u}, S.Finite → (∀ ξ ∈ S, ξ ∈ W ∧ ZFSet.pair ξ n ∈ c) →
      S = ∅ ∨ ∃ ζ ∈ W, ZFSet.pair ζ n ∈ c ∧ ∀ ξ ∈ S, ZFSet.pair ζ ξ ∈ R := by
    intro S hS
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ .inl rfl
    | @insert x S _ _ ih =>
      intro hall
      obtain ⟨hx, hxn⟩ := hall x (Set.mem_insert _ _)
      right
      rcases ih fun ξ hξ ↦ hall ξ (Set.mem_insert_of_mem _ hξ) with rfl | ⟨ζ, hζ, hζn, hb⟩
      · refine ⟨x, hx, hxn, fun ξ hξ ↦ ?_⟩
        rcases hξ with rfl | hξ
        exacts [hrefl _ hx, hξ.elim]
      · obtain ⟨ζ', hζ', hn', h1, h2⟩ := h n hn x hx ζ hζ hxn hζn
        refine ⟨ζ', hζ', hn', fun ξ hξ ↦ ?_⟩
        rcases hξ with rfl | hξ
        exacts [h1, htrans _ hζ' _ hζ _ (hall ξ (Set.mem_insert_of_mem _ hξ)).1 h2 (hb ξ hξ)]
  rcases key _ hAf fun ξ hξ ↦ ⟨hAW hξ, hAc ξ hξ⟩ with he | ⟨ζ, hζ, -, h⟩
  · exact ⟨h0.choose, h0.choose_spec, fun ξ hξ ↦ ((Set.ext_iff.mp he ξ).mp hξ).elim⟩
  · exact ⟨ζ, hζ, h⟩

/-- A σ-centred poset which is an image of `W` gives a colouring of `W` with centred classes. -/
theorem IsSigmaCentredIn.exists_colours {N : Set ZFSet.{u}} [TransitiveModel N]
    {Q : ForcingPoset N} (hQ : IsSigmaCentredIn N Q) {W Fn π : ZFSet.{u}} (hW : W ∈ N)
    (h0 : ∅ ∈ W) (hFn : ∀ A ∈ Fn, A ∈ N ∧ A ⊆ W ∧ IsFiniteIn N A) (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc W Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ W, apply π ξ = p) :
    ∃ c ∈ N, c ⊆ ZFSet.prod W ZFSet.omega ∧ (∀ ξ ∈ W, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ c) ∧
      CentredColours W Fn (ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) W W) c := by
  obtain ⟨𝒞, h𝒞, ⟨i, hi, hif⟩, hcen, hcov⟩ := hQ
  have hω : ZFSet.omega.{u} ∈ N := omega_mem
  have hπF := isFunction_of_isFunc hπf
  have hπm {ξ : ZFSet.{u}} (hξ : ξ ∈ W) : ZFSet.pair ξ (apply π ξ) ∈ π :=
    pair_apply_mem hπF (dom_eq_of_isFunc hπf ▸ hξ)
  have hD : Definable2 N fun ξ n ↦ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ i ∧
      ∃ p ∈ C, ZFSet.pair ξ p ∈ π :=
    ((PureDelta0.bex 2 ((PureDelta0.pair_mem 0 2 4).and (PureDelta0.bex 0
      (PureDelta0.pair_mem 2 0 6)))).toDefinable2 (M := N) [𝒞, i, π]
        (by simp [h𝒞, hi, hπ])).of_iff fun _ _ ↦ Iff.rfl
  refine ⟨_, pairSep_mem hD hW hω, fun z hz ↦ ?_, fun ξ hξ ↦ ?_, fun n hn A hA hAn ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨C, hC, hp⟩ := hcov _ (apply_mem_codomain hπf hξ)
    obtain ⟨n, hn, -⟩ := hif.1.2 C hC
    have hnω := (ZFSet.pair_mem_prod.mp (hif.1.1 hn)).2
    exact ⟨n, hnω, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, n, hnω, rfl, C, hC, hn, _, hp, hπm hξ⟩⟩
  · obtain ⟨hAN, hAW, hAf⟩ := hFn A hA
    have hn' (ξ : ZFSet.{u}) (hξ : ξ ∈ A) : ∃ C ∈ 𝒞, ZFSet.pair C n ∈ i ∧ apply π ξ ∈ C := by
      obtain ⟨a, _, b, _, he, C, hC, hCn, p, hp, hpπ⟩ := ZFSet.mem_pairSep.mp (hAn ξ hξ)
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
      exact ⟨C, hC, hCn, (apply_eq_of_mem hπF hpπ).symm ▸ hp⟩
    rcases A.eq_empty_or_nonempty with rfl | ⟨ξ₀, hξ₀⟩
    · exact ⟨∅, h0, fun ξ hξ ↦ (ZFSet.notMem_empty _ hξ).elim⟩
    obtain ⟨C, hC, hCn, -⟩ := hn' ξ₀ hξ₀
    let B := ZFSet.sep (fun p ↦ ∃ ξ ∈ A, ZFSet.pair ξ p ∈ π) Q.P
    have hBN : B ∈ N := sep_mem_of_definable (((PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3))
      |>.toDefinable1 (M := N) [A, π] (by simp [hAN, hπ])).of_iff fun _ _ ↦ Iff.rfl) Q.P_mem
    have hB {p : ZFSet.{u}} (hp : p ∈ B) : ∃ ξ ∈ A, apply π ξ = p :=
      let ⟨ξ, hξ, h⟩ := (ZFSet.mem_sep.mp hp).2
      ⟨ξ, hξ, apply_eq_of_mem hπF h⟩
    obtain ⟨q, hq, hqA⟩ := (hcen C hC).2 B hBN (fun p hp ↦ by
        obtain ⟨ξ, hξ, rfl⟩ := hB hp
        obtain ⟨C', hC', hCn', h⟩ := hn' ξ hξ
        exact hif.2 C hC C' hC' n hn hCn hCn' ▸ h)
      (isFiniteIn_of_finite hBN ((hAf.finite.image (apply π)).subset fun p hp ↦ hB hp))
    obtain ⟨ζ, hζ, rfl⟩ := hπs q hq
    exact ⟨ζ, hζ, fun ξ hξ ↦ ZFSet.mem_pairSep.mpr ⟨ζ, hζ, ξ, hAW hξ, rfl, hqA _
      (ZFSet.mem_sep.mpr ⟨apply_mem_codomain hπf (hAW hξ), ξ, hξ, hπm (hAW hξ)⟩)⟩⟩

end TopologyByExample.Forcing
