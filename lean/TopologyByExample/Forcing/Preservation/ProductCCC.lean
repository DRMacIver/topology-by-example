/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.CountablyClosedPart1
public import TopologyByExample.Forcing.Preservation.CCCAlephs
import TopologyByExample.Forcing.Combinatorics.DeltaSystemFunction
import TopologyByExample.Forcing.Examples.CardinalInjectionHelpers
import TopologyByExample.Forcing.Internal.Selector

/-!
# Products and the countable chain condition

The product of two forcing posets has the countable chain condition if one of the factors has it and
the other is `σ`-centred (`b3_prod_hasCCC_of_sigmaCentred`), and the factors of a ccc product are
ccc (`hasCCC_of_prod`). Some generic filter of a ccc poset contains uncountably many
terms of a given sequence of `ω₁` conditions (`exists_generic_uncountable`).

This file was written by Gemini (Google's AI model) and Claude (Anthropic's AI model) working under
the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open TransitiveModel

/-- The Cartesian product forcing poset `P × Q` inside a transitive model `M`. -/
def b3ProdPoset {M : Set ZFSet.{u}} [TransitiveModel M]
    (P Q : ForcingPoset M) : ForcingPoset M where
  P := ZFSet.prod P.P Q.P
  le := ZFSet.sep (fun pr =>
      ∃ p₁ ∈ P.P, ∃ q₁ ∈ Q.P, ∃ p₂ ∈ P.P, ∃ q₂ ∈ Q.P,
        pr = ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂)
    (ZFSet.prod (ZFSet.prod P.P Q.P) (ZFSet.prod P.P Q.P))
  one := ZFSet.pair P.one Q.one
  P_mem := TransitiveModel.prod_mem P.P_mem Q.P_mem
  le_mem := by
    have hPQM := TransitiveModel.prod_mem P.P_mem Q.P_mem
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p₁ ∈ ρ 1, ∃ q₁ ∈ ρ 2, ∃ p₂ ∈ ρ 1, ∃ q₂ ∈ ρ 2,
          ∃ a ∈ ρ 3, a = ZFSet.pair p₁ q₁ ∧ ∃ b ∈ ρ 3, b = ZFSet.pair p₂ q₂ ∧
            ρ 0 = ZFSet.pair a b ∧ ZFSet.pair p₁ p₂ ∈ ρ 4 ∧ ZFSet.pair q₁ q₂ ∈ ρ 5) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 (PureDelta0.bex 3 (PureDelta0.bex 5
        (PureDelta0.bex 7 ((PureDelta0.isPair 4 3 0).and (PureDelta0.bex 8
          ((PureDelta0.isPair 3 2 0).and ((PureDelta0.isPair 1 0 6).and
            ((PureDelta0.pair_mem 5 3 10).and (PureDelta0.pair_mem 4 2 11))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [P.P, Q.P, ZFSet.prod P.P Q.P, P.le, Q.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact P.P_mem
        · exact Q.P_mem
        · exact hPQM
        · exact P.le_mem
        · exact Q.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]
      refine exists_congr fun p₁ => and_congr_right fun hp₁ =>
        exists_congr fun q₁ => and_congr_right fun hq₁ =>
        exists_congr fun p₂ => and_congr_right fun hp₂ =>
        exists_congr fun q₂ => and_congr_right fun hq₂ => ⟨?_, ?_⟩
      · rintro ⟨_, _, rfl, _, _, rfl, h1, h2, h3⟩; exact ⟨h1, h2, h3⟩
      · rintro ⟨h1, h2, h3⟩
        exact ⟨ZFSet.pair p₁ q₁, ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, rfl,
          ZFSet.pair p₂ q₂, ZFSet.pair_mem_prod.mpr ⟨hp₂, hq₂⟩, rfl, h1, h2, h3⟩)
      (TransitiveModel.prod_mem hPQM hPQM)
  one_mem := TransitiveModel.pair_mem P.one_mem Q.one_mem
  one_mem_P := ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩
  le_subset := ZFSet.sep_subset
  le_refl := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hx⟩, p, hp, q, hq, p, hp, q, hq,
      rfl, P.le_refl p hp, Q.le_refl q hq⟩
  le_trans := fun x y z hxy hyz => by
    obtain ⟨_, p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, h1, hp12, hq12⟩ := ZFSet.mem_sep.mp hxy
    obtain ⟨_, p₂', _, q₂', _, p₃, hp₃, q₃, hq₃, h2, hp23, hq23⟩ := ZFSet.mem_sep.mp hyz
    obtain ⟨rfl, hyEq⟩ := ZFSet.pair_inj.mp h1
    obtain ⟨hyEq', rfl⟩ := ZFSet.pair_inj.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (hyEq.symm.trans hyEq')
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₃, hq₃⟩⟩,
      p₁, hp₁, q₁, hq₁, p₃, hp₃, q₃, hq₃, rfl, P.le_trans hp12 hp23, Q.le_trans hq12 hq23⟩
  le_one := fun x hx => by
    obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr
      ⟨hx, ZFSet.pair_mem_prod.mpr ⟨P.one_mem_P, Q.one_mem_P⟩⟩,
      p, hp, q, hq, P.one, P.one_mem_P, Q.one, Q.one_mem_P, rfl, P.le_one p hp, Q.le_one q hq⟩

theorem b3ProdPoset_le_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset P Q).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ P.P ∧ q₁ ∈ Q.P ∧ p₂ ∈ P.P ∧ q₂ ∈ Q.P ∧ P.Le p₁ p₂ ∧ Q.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset P Q).le ↔ _
  dsimp only [b3ProdPoset]; rw [ZFSet.mem_sep, ZFSet.pair_mem_prod]
  constructor
  · rintro ⟨_, p₁', hp₁, q₁', hq₁, p₂', hp₂, q₂', hq₂, hE, hp, hq⟩
    obtain ⟨h1, h2⟩ := ZFSet.pair_inj.mp hE
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp h2
    exact ⟨hp₁, hq₁, hp₂, hq₂, hp, hq⟩
  · rintro ⟨hp₁, hq₁, hp₂, hq₂, hp, hq⟩
    exact ⟨⟨ZFSet.pair_mem_prod.mpr ⟨hp₁, hq₁⟩, ZFSet.pair_mem_prod.mpr ⟨hp₂, hq₂⟩⟩,
      p₁, hp₁, q₁, hq₁, p₂, hp₂, q₂, hq₂, rfl, hp, hq⟩

theorem b3ProdPoset_compat_iff {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {p₁ q₁ p₂ q₂ : ZFSet.{u}}
    (hp₁ : p₁ ∈ P.P) (hq₁ : q₁ ∈ Q.P) (hp₂ : p₂ ∈ P.P) (hq₂ : q₂ ∈ Q.P) :
    (b3ProdPoset P Q).Compat (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      P.Compat p₁ p₂ ∧ Q.Compat q₁ q₂ := by
  constructor
  · rintro ⟨w, hwP, h1, h2⟩
    obtain ⟨u, huP, v, hvQ, rfl⟩ := ZFSet.mem_prod.mp hwP
    obtain ⟨_, _, _, _, hu1, hv1⟩ := b3ProdPoset_le_iff.mp h1
    obtain ⟨_, _, _, _, hu2, hv2⟩ := b3ProdPoset_le_iff.mp h2
    exact ⟨⟨u, huP, hu1, hu2⟩, ⟨v, hvQ, hv1, hv2⟩⟩
  · rintro ⟨⟨u, huP, hu1, hu2⟩, ⟨v, hvQ, hv1, hv2⟩⟩
    exact ⟨ZFSet.pair u v, ZFSet.pair_mem_prod.mpr ⟨huP, hvQ⟩,
      b3ProdPoset_le_iff.mpr ⟨huP, hvQ, hp₁, hq₁, hu1, hv1⟩,
      b3ProdPoset_le_iff.mpr ⟨huP, hvQ, hp₂, hq₂, hu2, hv2⟩⟩

/-- If `H` is `M`-generic for `b3ProdPoset P Q`, then its first projection
`G₁ = { p | ∃ q, (p, q) ∈ H }`
is `M`-generic for `P`, and `genericSet P G₁ = dom (genericSet (b3ProdPoset P Q) H)`. -/
theorem b3ProdPoset_fst_generic {M : Set ZFSet.{u}} [TransitiveModel M]
    {P Q : ForcingPoset M} {H : Set ZFSet.{u}} (hH : IsGeneric (b3ProdPoset P Q) H) :
    IsGeneric P { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H } ∧
    genericSet P { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H } = dom (genericSet (b3ProdPoset P Q) H) := by
  let G₁ : Set ZFSet.{u} := { p | ∃ q ∈ Q.P, ZFSet.pair p q ∈ H }
  have hSub : G₁ ⊆ P.P := fun p ⟨q, _, hpq⟩ => (ZFSet.pair_mem_prod.mp (hH.subset hpq)).1
  have hGen : IsGeneric P G₁ := by
    refine ⟨⟨hSub, ⟨Q.one, Q.one_mem_P, hH.one_mem⟩, fun {p p'} ⟨q, hqQ, hpq⟩ hp' hpp' => ?_,
      fun {p₁ p₂} ⟨q₁, hq₁Q, h1⟩ ⟨q₂, hq₂Q, h2⟩ => ?_⟩, fun D hDM hDDense => ?_⟩
    · exact ⟨q, hqQ, hH.upward hpq (ZFSet.pair_mem_prod.mpr ⟨hp', hqQ⟩)
        (b3ProdPoset_le_iff.mpr ⟨(ZFSet.pair_mem_prod.mp (hH.subset hpq)).1, hqQ, hp', hqQ, hpp',
          Q.le_refl q hqQ⟩)⟩
    · obtain ⟨w, hwH, hw1, hw2⟩ := hH.directed h1 h2
      obtain ⟨r, hrP, s, hsQ, rfl⟩ := ZFSet.mem_prod.mp (hH.subset hwH)
      exact ⟨r, ⟨s, hsQ, hwH⟩, (b3ProdPoset_le_iff.mp hw1).2.2.2.2.1,
        (b3ProdPoset_le_iff.mp hw2).2.2.2.2.1⟩
    · let DQ := ZFSet.prod D Q.P
      have hDQM : DQ ∈ M := TransitiveModel.prod_mem hDM Q.P_mem
      have hDQDense : (b3ProdPoset P Q).IsDense DQ := fun x hx => by
        obtain ⟨p, hpP, q, hqQ, rfl⟩ := ZFSet.mem_prod.mp hx
        obtain ⟨r, hrD, hrp⟩ := hDDense p hpP
        have hrP : r ∈ P.P := (P.le_subset hrp |> ZFSet.pair_mem_prod.mp).1
        exact ⟨ZFSet.pair r q, ZFSet.pair_mem_prod.mpr ⟨hrD, hqQ⟩,
          b3ProdPoset_le_iff.mpr ⟨hrP, hqQ, hpP, hqQ, hrp, Q.le_refl q hqQ⟩⟩
      obtain ⟨x, hxH, hxDQ⟩ := hH.meets_dense DQ hDQM hDQDense
      obtain ⟨p, hpD, q, hqQ, rfl⟩ := ZFSet.mem_prod.mp hxDQ
      exact ⟨p, ⟨q, hqQ, hxH⟩, hpD⟩
  refine ⟨hGen, ZFSet.ext fun p => ?_⟩
  rw [mem_genericSet hSub, mem_dom]
  constructor
  · rintro ⟨q, _, hpq⟩
    exact ⟨q, (mem_genericSet hH.subset).mpr hpq⟩
  · rintro ⟨q, hpq⟩
    have hpqH := (mem_genericSet hH.subset).mp hpq
    exact ⟨q, (ZFSet.pair_mem_prod.mp (hH.subset hpqH)).2, hpqH⟩

/-- **Single-step product ccc lemma:** if `Q` is `σ`-centred and `Tpos` is ccc in `M`, then
`b3ProdPoset Q Tpos` is ccc in `M`. -/
theorem b3_prod_hasCCC_of_sigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    (Q Tpos : ForcingPoset M) (hQSC : IsSigmaCentredIn M Q) (hTCCC : HasCCC M Tpos) :
    HasCCC M (b3ProdPoset Q Tpos) := by
  obtain ⟨𝒞, h𝒞M, h𝒞Cnt, hCentred, hCov⟩ := hQSC
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨e, heM, heInj⟩ := h𝒞Cnt
  intro A hAM hAAnti
  by_contra hAUnc
  -- Map each `x = (q, t) ∈ A` to the least `n ∈ ω` with `∃ C ∈ 𝒞, (C, n) ∈ e ∧ q ∈ C`!
  let col := ZFSet.sep (fun z => ∃ x ∈ A, ∃ n ∈ ZFSet.omega, z = ZFSet.pair x n ∧
      ∃ q ∈ Q.P, ∃ t ∈ Tpos.P, x = ZFSet.pair q t ∧
        (∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ q ∈ C) ∧
        ∀ m ∈ n, ∀ C ∈ 𝒞, ZFSet.pair C m ∈ e → q ∉ C) (ZFSet.prod A ZFSet.omega)
  have hColM : col ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ n ∈ ρ 2, ρ 0 = ZFSet.pair x n ∧
          ∃ q ∈ ρ 3, ∃ t ∈ ρ 4, x = ZFSet.pair q t ∧
            (∃ C ∈ ρ 5, ZFSet.pair C n ∈ ρ 6 ∧ q ∈ C) ∧
            ∀ m ∈ n, ∀ C ∈ ρ 5, ZFSet.pair C m ∈ ρ 6 → q ∉ C) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.bex 7 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and (PureDelta0.mem 2 0))).and
           (PureDelta0.ball 2 (PureDelta0.ball 10 ((PureDelta0.pair_mem 0 1 12).imp
             (PureDelta0.mem 3 0).not)))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [A, ZFSet.omega, Q.P, Tpos.P, 𝒞, e] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hAM
      · exact hW
      · exact Q.P_mem
      · exact Tpos.P_mem
      · exact h𝒞M
      · exact heM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hAM hW)
  have hColFunc : ZFSet.IsFunc A ZFSet.omega col := by
    refine ⟨ZFSet.sep_subset, fun x hx => ?_⟩
    obtain ⟨q, hqQ, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAAnti.1 hx)
    obtain ⟨C₀, hC₀𝒞, hqC₀⟩ := hCov q hqQ
    obtain ⟨n₀, hC₀n₀, _⟩ := heInj.1.2 C₀ hC₀𝒞
    have hn₀W := (ZFSet.pair_mem_prod.mp (heInj.1.1 hC₀n₀)).2
    let S : Set Ordinal.{u} :=
      { rk | ∃ n ∈ ZFSet.omega, rk = n.rank ∧ ∃ C ∈ 𝒞, ZFSet.pair C n ∈ e ∧ q ∈ C }
    obtain ⟨n, hnW, hnrk, C, hC𝒞, hCn, hqC⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨n₀.rank, n₀, hn₀W, rfl, C₀, hC₀𝒞, hC₀n₀, hqC₀⟩
    have hMin : ∀ m ∈ n, ∀ C' ∈ 𝒞, ZFSet.pair C' m ∈ e → q ∉ C' := fun m hm C' hC' hC'm hqC' =>
      WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨m, isOrdinal_omega.isTransitive _ hnW hm, rfl, C', hC', hC'm, hqC'⟩
        (hnrk ▸ ZFSet.rank_lt_of_mem hm)
    refine ⟨n, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, hnW⟩, ZFSet.pair q t, hx,
      n, hnW, rfl, q, hqQ, t, htT, rfl, ⟨C, hC𝒞, hCn, hqC⟩, hMin⟩, fun n' hn' => ?_⟩
    obtain ⟨_, _, _, _, hn'W, hp, q', _, t', _, hqt, ⟨C', hC', hC'n', hq'C'⟩, hMin'⟩ :=
      ZFSet.mem_sep.mp hn'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hqt
    rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_omega.mem hn'W)
        (isOrdinal_omega.mem hnW) with hlt | heq | hgt
    · exact (hMin n' hlt C' hC' hC'n' hq'C').elim
    · exact heq
    · exact (hMin' n hgt C hC𝒞 hCn hqC).elim
  obtain ⟨n₀, hn₀W, hFibUnc⟩ := pigeonhole_uncountable_to_countable hAM hW hColM hAUnc
    (hasInjectionIn_refl hW) hColFunc
  let Fib := ZFSet.sep (fun x => ZFSet.pair x n₀ ∈ col) A
  have hFibM : Fib ∈ M := by
    have hD1 := (PureDelta0.pair_mem 0 1 2).toDefinable1 (M := M) [n₀, col] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact TransitiveModel.trans hW hn₀W
      · exact hColM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
        List.getD_cons_succ]) hAM
  -- Project `Fib` injectively to `Tpos.P`: any two elements of `Fib` have `q₁, q₂ ∈ C`
  -- (compatible!),
  -- so their `Tpos`-coordinates must be INCOMPATIBLE in `Tpos`!
  let proj := ZFSet.sep (fun z => ∃ x ∈ Fib, ∃ t ∈ Tpos.P, z = ZFSet.pair x t ∧
      ∃ q ∈ Q.P, x = ZFSet.pair q t) (ZFSet.prod Fib Tpos.P)
  have hProjM : proj ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ x ∈ ρ 1, ∃ t ∈ ρ 2, ρ 0 = ZFSet.pair x t ∧ ∃ q ∈ ρ 3, x = ZFSet.pair q t) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        (PureDelta0.bex 5 (PureDelta0.isPair 0 1 2))))
    have hD1 := hRaw.toDefinable1 (M := M) [Fib, Tpos.P, Q.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact hFibM
      · exact Tpos.P_mem
      · exact Q.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem hFibM Tpos.P_mem)
  have hQCompat : ∀ x₁ ∈ Fib, ∀ x₂ ∈ Fib, ∀ q₁ t₁ q₂ t₂,
      x₁ = ZFSet.pair q₁ t₁ → x₂ = ZFSet.pair q₂ t₂ → Q.Compat q₁ q₂ := by
    intro x₁ hx₁ x₂ hx₂ q₁ t₁ q₂ t₂ h1 h2
    obtain ⟨_, _, _, _, _, hp1, q₁', hq₁Q, _, _, hqt1, ⟨C₁, hC₁, hC₁n, hq₁C₁⟩, _⟩ :=
      ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx₁).2
    obtain ⟨_, _, _, _, _, hp2, q₂', hq₂Q, _, _, hqt2, ⟨C₂, hC₂, hC₂n, hq₂C₂⟩, _⟩ :=
      ZFSet.mem_sep.mp (ZFSet.mem_sep.mp hx₂).2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h1.symm.trans hqt1)
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp (h2.symm.trans hqt2)
    have hCEq : C₁ = C₂ := heInj.2 C₁ hC₁ C₂ hC₂ n₀ hn₀W hC₁n hC₂n
    subst hCEq
    have hPairM : ({q₁, q₂} : ZFSet.{u}) ∈ M :=
      TransitiveModel.upair_mem (TransitiveModel.trans Q.P_mem hq₁Q)
        (TransitiveModel.trans Q.P_mem hq₂Q)
    have hPairFin : IsFiniteIn M ({q₁, q₂} : ZFSet.{u}) := by
      have hEq : ({q₁, q₂} : ZFSet.{u}) = insert q₁ (insert q₂ ∅) := by
        ext z; simp only [ZFSet.mem_insert_iff, ZFSet.mem_singleton, insert_empty_eq]
      rw [hEq]
      exact isFiniteIn_insert (TransitiveModel.trans Q.P_mem hq₁Q)
        (TransitiveModel.insert_mem (TransitiveModel.trans Q.P_mem hq₂Q)
          (TransitiveModel.empty_mem M))
        (isFiniteIn_insert (TransitiveModel.trans Q.P_mem hq₂Q) (TransitiveModel.empty_mem M)
          isFiniteIn_empty)
    obtain ⟨w, hwQ, hwLe⟩ := (hCentred C₁ hC₁).2 {q₁, q₂} hPairM
      (fun z hz => (ZFSet.mem_pair.mp hz).elim (· ▸ hq₁C₁) (· ▸ hq₂C₂)) hPairFin
    exact ⟨w, hwQ, hwLe q₁ (ZFSet.mem_pair.mpr (Or.inl rfl)),
      hwLe q₂ (ZFSet.mem_pair.mpr (Or.inr rfl))⟩
  have hProjInj : IsInjection Fib Tpos.P proj := by
    refine ⟨⟨ZFSet.sep_subset, fun x hx => ?_⟩, fun x₁ hx₁ x₂ hx₂ t ht h1 h2 => ?_⟩
    · obtain ⟨q, hqQ, t, htT, rfl⟩ := ZFSet.mem_prod.mp (hAAnti.1 (ZFSet.mem_sep.mp hx).1)
      refine ⟨t, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hx, htT⟩, ZFSet.pair q t, hx,
        t, htT, rfl, q, hqQ, rfl⟩, fun t' ht' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, q', _, hqt⟩ := ZFSet.mem_sep.mp ht'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; exact (ZFSet.pair_inj.mp hqt).2.symm
    · by_contra hne
      obtain ⟨_, _, _, _, _, hp1, q₁, hq₁Q, h1E⟩ := ZFSet.mem_sep.mp h1
      obtain ⟨_, _, _, _, _, hp2, q₂, hq₂Q, h2E⟩ := ZFSet.mem_sep.mp h2
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
      exact hAAnti.2 x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 hne
        ((b3ProdPoset_compat_iff hq₁Q ht hq₂Q ht).mpr
          ⟨hQCompat x₁ hx₁ x₂ hx₂ q₁ t q₂ t h1E h2E, ⟨t, ht, Tpos.le_refl t ht, Tpos.le_refl t ht⟩⟩
          |> fun h => h1E.symm ▸ h2E.symm ▸ h)
  let B := ran proj
  have hBM : B ∈ M := ran_mem hProjM
  have hBAnti : Tpos.IsAntichain B := by
    refine ⟨fun t ht => by
      obtain ⟨x, hxt⟩ := mem_ran.mp ht; exact (ZFSet.pair_mem_prod.mp (hProjInj.1.1 hxt)).2,
      fun t₁ ht₁ t₂ ht₂ hne hTComp => ?_⟩
    obtain ⟨x₁, h1⟩ := mem_ran.mp ht₁; obtain ⟨x₂, h2⟩ := mem_ran.mp ht₂
    have hx₁ := (ZFSet.pair_mem_prod.mp (hProjInj.1.1 h1)).1
    have hx₂ := (ZFSet.pair_mem_prod.mp (hProjInj.1.1 h2)).1
    have hxne : x₁ ≠ x₂ := fun h => hne ((isFunction_of_isFunc hProjInj.1).2 x₁ t₁ t₂ h1 (h ▸ h2))
    obtain ⟨_, _, _, _, ht₁T, hp1, q₁, hq₁Q, h1E⟩ := ZFSet.mem_sep.mp h1
    obtain ⟨_, _, _, _, ht₂T, hp2, q₂, hq₂Q, h2E⟩ := ZFSet.mem_sep.mp h2
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp1; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp2
    exact hAAnti.2 x₁ (ZFSet.mem_sep.mp hx₁).1 x₂ (ZFSet.mem_sep.mp hx₂).1 hxne
      (h1E.symm ▸ h2E.symm ▸ (b3ProdPoset_compat_iff hq₁Q ht₁T hq₂Q ht₂T).mpr
        ⟨hQCompat x₁ hx₁ x₂ hx₂ q₁ t₁ q₂ t₂ h1E h2E, hTComp⟩)
  have hFibInjB : HasInjectionIn M Fib B :=
    ⟨proj, hProjM, ⟨fun z hz => by
      obtain ⟨x, hx, t, _, rfl⟩ := ZFSet.mem_prod.mp (hProjInj.1.1 hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hx, mem_ran.mpr ⟨x, hz⟩⟩, hProjInj.1.2⟩,
      fun x₁ hx₁ x₂ hx₂ t _ h1 h2 => hProjInj.2 x₁ hx₁ x₂ hx₂ t
        (ZFSet.pair_mem_prod.mp (hProjInj.1.1 h1)).2 h1 h2⟩
  exact hFibUnc (isCountableIn_of_hasInjectionIn hFibM hBM hFibInjB (hTCCC B hBM hBAnti))

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: minimal cutoff ordinals `Γ` for a countable antichain
`W` are countable. -/
private theorem b3_fsIter_prod_succ_gamma_cnt {M : Set ZFSet.{u}} [TransitiveModel M]
    (Prodβ : ForcingPoset M) {f W : ZFSet.{u}} (hfM : f ∈ M) (hWM : W ∈ M)
    (hWCnt : IsCountableIn M W)
    (hWSub : W ⊆ ZFSet.sep (fun q => ∃ γ ∈ aleph1In M, ∀ ξ ∈ aleph1In M, γ ∈ ξ →
      ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) Prodβ.P) :
    let Γ := ZFSet.sep (fun γ => ∃ q ∈ W,
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
      ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
        ¬ Prodβ.Compat q y)) (aleph1In M)
    Γ ∈ M ∧ IsCountableIn M Γ := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let Γ := ZFSet.sep (fun γ => ∃ q ∈ W,
      (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
      ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
        ¬ Prodβ.Compat q y)) (aleph1In M)
  have hΓM : Γ ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ q ∈ ρ 1,
          (∀ ξ ∈ ρ 2, ρ 0 ∈ ξ → ∀ y ∈ ρ 3, ZFSet.pair ξ y ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u y ∈ ρ 5)) ∧
          ∀ γ' ∈ ρ 0, ¬ (∀ ξ ∈ ρ 2, γ' ∈ ξ → ∀ y ∈ ρ 3, ZFSet.pair ξ y ∈ ρ 4 →
            ∀ u ∈ ρ 3, ¬ (ZFSet.pair u q ∈ ρ 5 ∧ ZFSet.pair u y ∈ ρ 5))) :=
      PureDelta0.bex 1
        ((PureDelta0.ball 3 ((PureDelta0.mem 2 0).imp (PureDelta0.ball 5
          ((PureDelta0.pair_mem 1 0 7).imp (PureDelta0.ball 6
            (((PureDelta0.pair_mem 0 3 9).and (PureDelta0.pair_mem 0 1 9)).not)))))).and
         (PureDelta0.ball 1 (PureDelta0.ball 4 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 6
           ((PureDelta0.pair_mem 1 0 8).imp (PureDelta0.ball 7
             (((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 1 10)).not)))))).not))
    have hD1 := hRaw.toDefinable1 (M := M) [W, aleph1In M, Prodβ.P, f, Prodβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hWM
        · exact h1M
        · exact Prodβ.P_mem
        · exact hfM
        · exact Prodβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Compat, ForcingPoset.Le, not_exists, not_and]) h1M
  have hΓCnt : IsCountableIn M Γ := by
    let surj := ZFSet.sep (fun z => ∃ q ∈ W, ∃ γ ∈ Γ, z = ZFSet.pair q γ ∧
        (∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
        ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
          ¬ Prodβ.Compat q y)) (ZFSet.prod W Γ)
    have hSurjM : surj ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ q ∈ ρ 1, ∃ γ ∈ ρ 2, ρ 0 = ZFSet.pair q γ ∧
            (∀ ξ ∈ ρ 3, γ ∈ ξ → ∀ y ∈ ρ 4, ZFSet.pair ξ y ∈ ρ 5 →
              ∀ u ∈ ρ 4, ¬ (ZFSet.pair u q ∈ ρ 6 ∧ ZFSet.pair u y ∈ ρ 6)) ∧
            ∀ γ' ∈ γ, ¬ (∀ ξ ∈ ρ 3, γ' ∈ ξ → ∀ y ∈ ρ 4, ZFSet.pair ξ y ∈ ρ 5 →
              ∀ u ∈ ρ 4, ¬ (ZFSet.pair u q ∈ ρ 6 ∧ ZFSet.pair u y ∈ ρ 6))) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 5 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 7
            ((PureDelta0.pair_mem 1 0 9).imp (PureDelta0.ball 8
              (((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 1 11)).not)))))).and
           (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.mem 1 0).imp (PureDelta0.ball 8
             ((PureDelta0.pair_mem 1 0 10).imp (PureDelta0.ball 9
               (((PureDelta0.pair_mem 0 5 12).and (PureDelta0.pair_mem 0 1 12)).not)))))).not))))
      have hD1 := hRaw.toDefinable1 (M := M) [W, Γ, aleph1In M, Prodβ.P, f, Prodβ.le]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
          · exact hWM
          · exact hΓM
          · exact h1M
          · exact Prodβ.P_mem
          · exact hfM
          · exact Prodβ.le_mem)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Compat, ForcingPoset.Le, not_exists,
            not_and]) (TransitiveModel.prod_mem hWM hΓM)
    refine isCountableIn_of_hasSurjectionIn hΓM hWM ⟨surj, hSurjM, ⟨ZFSet.sep_subset, fun q hqW =>
      ?_⟩,
      fun γ hγΓ => ?_⟩ hWCnt
    · obtain ⟨_, γ₀, hγ₀1, hγ₀P⟩ := ZFSet.mem_sep.mp (hWSub hqW)
      let S : Set Ordinal.{u} :=
        { rk | ∃ γ ∈ aleph1In M, rk = γ.rank ∧
            ∀ ξ ∈ aleph1In M, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y }
      obtain ⟨γ, hγ1, hγrk, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀P⟩
      have hMin : ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M, γ' ∈ ξ → ∀ y ∈ Prodβ.P,
          ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) := fun γ' hγ' hP' =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', rfl,
            hP'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ')
      have hγΓ : γ ∈ Γ := ZFSet.mem_sep.mpr ⟨hγ1, q, hqW, hγP, hMin⟩
      refine ⟨γ, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqW, hγΓ⟩, q, hqW, γ, hγΓ, rfl, hγP,
        hMin⟩,
        fun γ' hγ' => ?_⟩
      obtain ⟨_, _, _, _, hγ'Γ, hp, hP', hMin'⟩ := ZFSet.mem_sep.mp hγ'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      rcases ZFSet.IsOrdinal.mem_trichotomous (isOrdinal_aleph1In.mem (ZFSet.mem_sep.mp hγ'Γ).1)
          (isOrdinal_aleph1In.mem hγ1) with hlt | heq | hgt
      · exact (hMin γ' hlt hP').elim
      · exact heq
      · exact (hMin' γ hgt hγP).elim
    · obtain ⟨_, q, hqW, h1, h2⟩ := ZFSet.mem_sep.mp hγΓ
      exact ⟨q, hqW, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hqW, hγΓ⟩, q, hqW, γ, hγΓ, rfl, h1,
        h2⟩⟩
  exact ⟨hΓM, hΓCnt⟩

/-- Helper for `b3_fsIter_prod_hasCCC_succ`: a ccc poset cannot have a total `f : ω₁ → P` bounded in
every generic. -/
theorem b3_fsIter_prod_succ_contra (M : CTM.{u}) (Prodβ : ForcingPoset M.carrier)
    {f : ZFSet.{u}} (hIH : HasCCC M.carrier Prodβ) (hfM : f ∈ M.carrier)
    (hfTot : ∀ ξ ∈ aleph1In M.carrier, ∃ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f)
    (hBounded : ∀ (H : Set ZFSet.{u}), IsGeneric Prodβ H →
      ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
        ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → y ∉ H) : False := by
  have : TransitiveModel M.carrier := M.model
  have h1M : aleph1In M.carrier ∈ M.carrier := aleph1In_mem
  let E := ZFSet.sep (fun q => ∃ γ ∈ aleph1In M.carrier, ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ →
      ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) Prodβ.P
  have hEM : E ∈ M.carrier := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ γ ∈ ρ 1, ∀ ξ ∈ ρ 1, γ ∈ ξ → ∀ y ∈ ρ 2, ZFSet.pair ξ y ∈ ρ 3 →
          ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u y ∈ ρ 4)) :=
      PureDelta0.bex 1 (PureDelta0.ball 2 ((PureDelta0.mem 1 0).imp
        (PureDelta0.ball 4 ((PureDelta0.pair_mem 1 0 6).imp
          (PureDelta0.ball 5 (((PureDelta0.pair_mem 0 4 8).and
            (PureDelta0.pair_mem 0 1 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Prodβ.P, f, Prodβ.le]
      (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl
        · exact h1M
        · exact Prodβ.P_mem
        · exact hfM
        · exact Prodβ.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Compat, ForcingPoset.Le, not_exists, not_and]) Prodβ.P_mem
  have hEDense : Prodβ.IsDense E := by
    intro w hw
    obtain ⟨H, hH, hwH⟩ := exists_generic M Prodβ hw
    obtain ⟨γ, hγ1, hγOut⟩ := hBounded H hH
    let Dγ := ZFSet.sep (fun q =>
        (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∨
        (∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f ∧
          Prodβ.Le q y)) Prodβ.P
    have hDγM : Dγ ∈ M.carrier := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          (∀ ξ ∈ ρ 1, ρ 5 ∈ ξ → ∀ y ∈ ρ 2, ZFSet.pair ξ y ∈ ρ 3 →
            ∀ u ∈ ρ 2, ¬ (ZFSet.pair u (ρ 0) ∈ ρ 4 ∧ ZFSet.pair u y ∈ ρ 4)) ∨
          (∃ ξ ∈ ρ 1, ρ 5 ∈ ξ ∧ ∃ y ∈ ρ 2, ZFSet.pair ξ y ∈ ρ 3 ∧ ZFSet.pair (ρ 0) y ∈ ρ 4)) :=
        (PureDelta0.ball 1 ((PureDelta0.mem 6 0).imp (PureDelta0.ball 3
          ((PureDelta0.pair_mem 1 0 5).imp (PureDelta0.ball 4
            (((PureDelta0.pair_mem 0 3 7).and (PureDelta0.pair_mem 0 1 7)).not)))))).or
        (PureDelta0.bex 1 ((PureDelta0.mem 6 0).and (PureDelta0.bex 3
          ((PureDelta0.pair_mem 1 0 5).and (PureDelta0.pair_mem 2 0 6)))))
      have hD1 := hRaw.toDefinable1 (M := M.carrier) [aleph1In M.carrier, Prodβ.P, f, Prodβ.le, γ]
        (fun z hz => by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl | rfl | rfl | rfl
          · exact h1M
          · exact Prodβ.P_mem
          · exact hfM
          · exact Prodβ.le_mem
          · exact TransitiveModel.trans h1M hγ1)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
          ForcingPoset.Compat, ForcingPoset.Le, not_exists, not_and]) Prodβ.P_mem
    have hDγDense : Prodβ.IsDense Dγ := fun v hv => by
      by_cases hHit : ∃ ξ ∈ aleph1In M.carrier, γ ∈ ξ ∧ ∃ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f ∧
          ∃ u ∈ Prodβ.P, Prodβ.Le u v ∧ Prodβ.Le u y
      · obtain ⟨ξ, hξ1, hγξ, y, hyP, hξy, u, huP, huv, huy⟩ := hHit
        exact ⟨u, ZFSet.mem_sep.mpr ⟨huP, Or.inr ⟨ξ, hξ1, hγξ, y, hyP, hξy, huy⟩⟩, huv⟩
      · exact ⟨v, ZFSet.mem_sep.mpr ⟨hv, Or.inl fun ξ hξ1 hγξ y hyP hξy ⟨u, huP, huv, huy⟩ =>
          hHit ⟨ξ, hξ1, hγξ, y, hyP, hξy, u, huP, huv, huy⟩⟩, Prodβ.le_refl v hv⟩
    obtain ⟨q₀, hq₀H, hq₀D⟩ := hH.meets_dense Dγ hDγM hDγDense
    rcases (ZFSet.mem_sep.mp hq₀D).2 with hIncomp | ⟨ξ, hξ1, hγξ, y, hyP, hξy, hq₀y⟩
    · obtain ⟨q, hqH, hqq₀, hqw⟩ := hH.directed hq₀H hwH
      refine ⟨q, ZFSet.mem_sep.mpr ⟨hH.subset hqH, γ, hγ1, fun ξ hξ1 hγξ y hyP hξy ⟨u, huP, huq,
        huy⟩ =>
        hIncomp ξ hξ1 hγξ y hyP hξy ⟨u, huP, Prodβ.le_trans huq hqq₀, huy⟩⟩, hqw⟩
    · exact (hγOut ξ hξ1 hγξ y hyP hξy (hH.upward hq₀H hyP hq₀y)).elim
  -- Maximal antichain `W ⊆ E` is countable (by `hIH`), so `sup γ < ω₁^M`, contradiction!
  obtain ⟨W, hWAntIn, hWSub, hWMax⟩ := exists_max_antichain_in_subset Prodβ hEM ZFSet.sep_subset
  obtain ⟨hWM, hWAnti⟩ := (mem_antichainsIn Prodβ).mp hWAntIn
  have hWCnt : IsCountableIn M.carrier W := hIH W hWM hWAnti
  let Γ := ZFSet.sep (fun γ => ∃ q ∈ W,
      (∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) ∧
      ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M.carrier, γ' ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f →
        ¬ Prodβ.Compat q y)) (aleph1In M.carrier)
  obtain ⟨hΓM, hΓCnt⟩ := b3_fsIter_prod_succ_gamma_cnt Prodβ hfM hWM hWCnt hWSub
  obtain ⟨γStar, hγStar1,
    hγStarB⟩ := exists_bound_of_isCountableIn_aleph1 hΓM ZFSet.sep_subset hΓCnt
  obtain ⟨y, hyP, hγStarY⟩ := hfTot γStar hγStar1
  obtain ⟨u, huE, huy⟩ := hEDense y hyP
  obtain ⟨q, hqW, hqu⟩ := hWMax u huE
  have hqy : Prodβ.Compat q y := by
    obtain ⟨v, hvP, hvu, hvq⟩ := hqu
    exact ⟨v, hvP, hvq, Prodβ.le_trans hvu huy⟩
  obtain ⟨_, γ₀, hγ₀1, hγ₀P⟩ := ZFSet.mem_sep.mp (hWSub hqW)
  let S : Set Ordinal.{u} :=
    { rk | ∃ γ ∈ aleph1In M.carrier, rk = γ.rank ∧
        ∀ ξ ∈ aleph1In M.carrier, γ ∈ ξ → ∀ y ∈ Prodβ.P, ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y }
  obtain ⟨γ, hγ1, hγrk, hγP⟩ := WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
    ⟨γ₀.rank, γ₀, hγ₀1, rfl, hγ₀P⟩
  have hMin : ∀ γ' ∈ γ, ¬ (∀ ξ ∈ aleph1In M.carrier, γ' ∈ ξ → ∀ y ∈ Prodβ.P,
      ZFSet.pair ξ y ∈ f → ¬ Prodβ.Compat q y) := fun γ' hγ' hP' =>
    WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
      ⟨γ', isOrdinal_aleph1In.isTransitive _ hγ1 hγ', rfl, hP'⟩ (hγrk ▸ ZFSet.rank_lt_of_mem hγ')
  have hγΓ : γ ∈ Γ := ZFSet.mem_sep.mpr ⟨hγ1, q, hqW, hγP, hMin⟩
  exact hγP γStar hγStar1 (hγStarB γ hγΓ) y hyP hγStarY hqy

/-- The first factor of a ccc product is ccc. -/
theorem hasCCC_of_prod {N : Set ZFSet.{u}} [TransitiveModel N] {Q T : ForcingPoset N}
    (hp : HasCCC N (b3ProdPoset Q T)) : HasCCC N Q := by
  intro A hA hanti
  have hA' := prod_mem hA (singleton_mem T.one_mem)
  obtain ⟨F, hF, hf, hs⟩ := exists_selector_of_definable hA hA' (P := fun p x ↦
    ∃ t ∈ ({T.one} : ZFSet.{u}), x = ZFSet.pair p t)
    ((Delta0Pred.bex_const trans (singleton_mem T.one_mem)
      (Delta0Pred.isPair trans nonempty 1 0 2)).toDefinable.of_iff fun _ _ ↦ Iff.rfl)
    fun p hp ↦ ⟨_, ZFSet.pair_mem_prod.mpr ⟨hp, ZFSet.mem_singleton.mpr rfl⟩, _,
      ZFSet.mem_singleton.mpr rfl, rfl⟩
  refine isCountableIn_of_hasInjectionIn hA hA' ⟨F, hF, hf, fun p hp p' hp' q _ h h' ↦ ?_⟩
    (hp _ hA' ⟨fun x hx ↦ ?_, fun x hx y hy hne hc ↦ ?_⟩)
  · obtain ⟨t, -, ht⟩ := hs p hp
    obtain ⟨t', -, ht'⟩ := hs p' hp'
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) h] at ht
    rw [apply_eq_of_mem (isFunction_of_isFunc hf) h'] at ht'
    exact (ZFSet.pair_inj.mp (ht.symm.trans ht')).1
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    exact ZFSet.pair_mem_prod.mpr ⟨hanti.1 hp, ZFSet.mem_singleton.mp ht ▸ T.one_mem_P⟩
  · obtain ⟨p, hp, t, ht, rfl⟩ := ZFSet.mem_prod.mp hx
    obtain ⟨q, hq, t', ht', rfl⟩ := ZFSet.mem_prod.mp hy
    obtain rfl := ZFSet.mem_singleton.mp ht
    obtain rfl := ZFSet.mem_singleton.mp ht'
    exact hanti.2 p hp q hq (fun he ↦ hne (he ▸ rfl)) ((b3ProdPoset_compat_iff (hanti.1 hp)
      T.one_mem_P (hanti.1 hq) T.one_mem_P).mp hc).1

/-- Some generic filter of a ccc poset contains uncountably many terms of a sequence of `ω₁`
conditions, with indices in a given uncountable set. -/
theorem exists_generic_uncountable (M : CTM.{u}) (P : ForcingPoset M.carrier)
    (hP : HasCCC M.carrier P) {W g : ZFSet.{u}} (hW : W ∈ M.carrier)
    (hWs : W ⊆ aleph1In M.carrier) (hWc : ¬ IsCountableIn M.carrier W) (hg : g ∈ M.carrier)
    (hgf : ZFSet.IsFunc (aleph1In M.carrier) P.P g) :
    ∃ (G : Set ZFSet.{u}) (hG : IsGeneric P G), ∃ A ∈ (M.extend P hG).carrier, A ⊆ W ∧
      ¬ IsCountableIn (M.extend P hG).carrier A ∧ ∀ c ∈ A, apply g c ∈ G := by
  have h1 := aleph1In_mem (M := M.carrier)
  have hWu := unbounded_of_uncountable_aleph1 hW hWs hWc
  have hgp {c : ZFSet.{u}} (hc : c ∈ W) : ZFSet.pair c (apply g c) ∈ g :=
    pair_apply_mem (isFunction_of_isFunc hgf) ((dom_eq_of_isFunc hgf).symm ▸ hWs hc)
  by_contra! hno
  refine b3_fsIter_prod_succ_contra M P hP
    (f := ZFSet.sep (fun z ↦ ∃ c ∈ W, ∃ ξ ∈ aleph1In M.carrier,
      ∃ y ∈ P.P, z = ZFSet.pair ξ y ∧ ξ ∈ c ∧ ZFSet.pair c y ∈ g)
      (ZFSet.prod (aleph1In M.carrier) P.P)) ?_ (fun ξ hξ ↦ ?_) fun G hG ↦ ?_
  · have hraw := PureDelta0.bex.{u} 1 (PureDelta0.bex 3 (PureDelta0.bex 5
      ((PureDelta0.isPair 1 0 3).and ((PureDelta0.mem 1 2).and (PureDelta0.pair_mem 2 0 7)))))
    exact sep_mem_of_definable ((hraw.toDefinable1 (M := M.carrier)
      [W, aleph1In M.carrier, P.P, g] (by simp [hW, h1, P.P_mem, hg])).of_iff
        fun _ _ ↦ Iff.rfl) (prod_mem h1 P.P_mem)
  · obtain ⟨c, hc, hξc⟩ := hWu ξ hξ
    have hy := apply_mem_codomain hgf (hWs hc)
    exact ⟨_, hy, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hξ, hy⟩, c, hc, ξ, hξ, _, hy, rfl,
      hξc, hgp hc⟩⟩
  · have hsub : M.carrier ⊆ (M.extend P hG).carrier := subset_genericExtension _ hG.one_mem
    have hκ := ccc_aleph1In_eq M P hP hG
    let A := ZFSet.sep (fun c ↦ ∃ y ∈ genericSet P G, ZFSet.pair c y ∈ g) W
    have hA : A ∈ (M.extend P hG).carrier :=
      sep_mem_of_definable (((PureDelta0.bex.{u} 1 (PureDelta0.pair_mem 1 0 3)).toDefinable1
        (M := (M.extend P hG).carrier) [genericSet P G, g] fun z hz ↦ by
          simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
          rcases hz with rfl | rfl
          exacts [genericSet_mem_genericExtension P hG.toIsFilter, hsub hg]).of_iff
            fun _ _ ↦ Iff.rfl) (hsub hW)
    have hAG (c : ZFSet.{u}) (hc : c ∈ A) : apply g c ∈ G := by
      obtain ⟨-, y, hy, hcy⟩ := ZFSet.mem_sep.mp hc
      rw [apply_eq_of_mem (isFunction_of_isFunc hgf) hcy]
      exact (mem_genericSet hG.subset).mp hy
    have hAc : IsCountableIn (M.extend P hG).carrier A := by
      by_contra hAc
      obtain ⟨c, hc, h⟩ := hno G hG A hA ZFSet.sep_subset hAc
      exact h (hAG c hc)
    obtain ⟨b, hb, hAb⟩ := exists_bound_of_isCountableIn_aleph1 hA
      (hκ.symm ▸ ZFSet.sep_subset.trans hWs) hAc
    refine ⟨b, hκ ▸ hb, fun ξ _ hbξ y _ hy hyG ↦ ?_⟩
    obtain ⟨-, c, hc, ξ', -, y', -, he, hξc, hcy⟩ := ZFSet.mem_sep.mp hy
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he
    have hcb := hAb c (ZFSet.mem_sep.mpr ⟨hc, y, (mem_genericSet hG.subset).mpr hyG, hcy⟩)
    exact ZFSet.mem_asymm hbξ ((isOrdinal_aleph1In.mem hb).isTransitive.mem_trans hξc hcb)

end TopologyByExample.Forcing
