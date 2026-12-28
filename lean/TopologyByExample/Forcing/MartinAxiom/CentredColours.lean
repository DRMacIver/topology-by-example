/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.MartinAxiom.Centred

/-!
# Colourings with centred classes in a smaller model

A poset is σ-centred if and only if it has a colouring with countably many colours such that finite
sets of elements of one colour have lower bounds. The finite sets may be those of a smaller model
which contains the set of conditions.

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
    (h : CentredColours Q.P (finSubsetsIn M Q.P) Q.le c) : IsSigmaCentredIn N Q :=
  isSigmaCentredIn_of_stems omega_mem (hasInjectionIn_refl omega_mem)
    (R := fun n p ↦ ZFSet.pair p n ∈ c) (by zfdef) hcov fun n hn A hA ↦
      have ⟨hAN, hAP, hAf⟩ := (mem_finSubsetsIn Q.P_mem).mp hA
      h n hn A (finSubset_mem_ground hQ hAN hAP hAf)

/-- A poset with a function into `ω` whose classes are centred is σ-centred. -/
theorem isSigmaCentredIn_of_colours {N M : Set ZFSet.{u}} [TransitiveModel N]
    [TransitiveModel M] (Q : ForcingPoset N) (hQ : Q.P ∈ M) {c : ZFSet.{u}} (hc : c ∈ N)
    (hcf : ZFSet.IsFunc Q.P ZFSet.omega c)
    (h : CentredColours Q.P (finSubsetsIn M Q.P) Q.le c) : IsSigmaCentredIn N Q :=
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
  have key (S : Set ZFSet.{u}) (hS : S.Finite) : S ⊆ {x | x ∈ A} →
      S = ∅ ∨ ∃ ζ ∈ W, ZFSet.pair ζ n ∈ c ∧ ∀ ξ ∈ S, ZFSet.pair ζ ξ ∈ R := by
    induction S, hS using Set.Finite.induction_on with
    | empty => exact fun _ ↦ .inl rfl
    | @insert x S _ _ ih =>
      intro hS
      have hx := hS (Set.mem_insert _ _)
      rcases ih ((Set.subset_insert _ _).trans hS) with rfl | ⟨ζ, hζ, hζn, hb⟩
      · exact .inr ⟨x, hAW hx, hAc x hx, by simpa using hrefl x (hAW hx)⟩
      · obtain ⟨ζ', hζ', hn', h1, h2⟩ := h n hn x (hAW hx) ζ hζ (hAc x hx) hζn
        exact .inr ⟨ζ', hζ', hn', Set.forall_mem_insert.mpr ⟨h1, fun ξ hξ ↦
          htrans _ hζ' _ hζ _ (hAW (hS (Set.mem_insert_of_mem _ hξ))) h2 (hb ξ hξ)⟩⟩
  rcases key _ hAf subset_rfl with he | ⟨ζ, hζ, -, h⟩
  · exact ⟨h0.choose, h0.choose_spec, fun ξ hξ ↦ ((Set.ext_iff.mp he ξ).mp hξ).elim⟩
  · exact ⟨ζ, hζ, h⟩

/-- A σ-centred poset which is an image of `W` gives a colouring of `W` with centred classes. -/
theorem IsSigmaCentredIn.exists_colours {N : Set ZFSet.{u}} [TransitiveModel N]
    {Q : ForcingPoset N} (hQ : IsSigmaCentredIn N Q) {W Fn π : ZFSet.{u}} (hW : W ∈ N)
    (hFn : ∀ A ∈ Fn, A ∈ N ∧ A ⊆ W ∧ IsFiniteIn N A) (hπ : π ∈ N)
    (hπf : ZFSet.IsFunc W Q.P π) (hπs : ∀ p ∈ Q.P, ∃ ξ ∈ W, apply π ξ = p) :
    ∃ c ∈ N, c ⊆ ZFSet.prod W ZFSet.omega ∧ (∀ ξ ∈ W, ∃ n ∈ ZFSet.omega, ZFSet.pair ξ n ∈ c) ∧
      CentredColours W Fn (ZFSet.pairSep (fun ξ η ↦ Q.Le (apply π ξ) (apply π η)) W W) c := by
  obtain ⟨f, hf, hff, hfc⟩ := isSigmaCentredIn_iff_exists_colouring.mp hQ
  have hπv {ξ : ZFSet.{u}} (hξ : ξ ∈ W) := apply_mem_codomain hπf hξ
  refine ⟨ZFSet.pairSep (fun ξ n ↦ ZFSet.pair (apply π ξ) n ∈ f) W ZFSet.omega,
    pairSep_mem (by zfdef) hW omega_mem, fun z hz ↦ ?_, fun ξ hξ ↦ ?_, fun n hn A hA hAn ↦ ?_⟩
  · obtain ⟨a, ha, b, hb, rfl, -⟩ := ZFSet.mem_pairSep.mp hz
    exact ZFSet.pair_mem_prod.mpr ⟨ha, hb⟩
  · obtain ⟨n, hn, -⟩ := hff.2 _ (hπv hξ)
    have hnω := (ZFSet.pair_mem_prod.mp (hff.1 hn)).2
    exact ⟨n, hnω, ZFSet.mem_pairSep.mpr ⟨ξ, hξ, n, hnω, rfl, hn⟩⟩
  · obtain ⟨hAN, hAW, hAf⟩ := hFn A hA
    have hBN : ZFSet.sep (fun p ↦ ∃ ξ ∈ A, p = apply π ξ) Q.P ∈ N :=
      sep_mem_of_definable (by zfdef) Q.P_mem
    obtain ⟨q, hq, hqA⟩ := hfc n hn _ ((mem_finSubsetsIn Q.P_mem).mpr ⟨hBN, ZFSet.sep_subset,
      isFiniteIn_of_finite hBN ((hAf.finite.image (apply π)).subset fun p hp ↦
        have ⟨ξ, hξ, h⟩ := (ZFSet.mem_sep.mp hp).2
        ⟨ξ, hξ, h.symm⟩)⟩) fun p hp ↦ by
          obtain ⟨-, ξ, hξ, rfl⟩ := ZFSet.mem_sep.mp hp
          obtain ⟨a, _, b, _, he, h⟩ := ZFSet.mem_pairSep.mp (hAn ξ hξ)
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
          exact h
    obtain ⟨ζ, hζ, rfl⟩ := hπs q hq
    exact ⟨ζ, hζ, fun ξ hξ ↦ ZFSet.mem_pairSep.mpr ⟨ζ, hζ, ξ, hAW hξ, rfl, hqA _
      (ZFSet.mem_sep.mpr ⟨hπv (hAW hξ), ξ, hξ, rfl⟩)⟩⟩

end TopologyByExample.Forcing
