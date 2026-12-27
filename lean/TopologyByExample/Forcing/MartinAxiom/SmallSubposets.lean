/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Cardinals.FiniteSubsets
public import TopologyByExample.Forcing.Cardinals.FunctionsGCH
public import TopologyByExample.Forcing.Cohen.Support
public import TopologyByExample.Forcing.Combinatorics.TowerOfCH
public import TopologyByExample.Forcing.MartinAxiom.Definitions
public import TopologyByExample.Forcing.MartinAxiom.Hechler
public import TopologyByExample.Forcing.MartinAxiom.SouslinTrees
public import TopologyByExample.Forcing.MartinAxiom.Towers
public import TopologyByExample.Forcing.MartinAxiom.Unions

/-!
# Small subposets

For at most `ℵ₁` dense sets in a poset there is a subposet of size at most `ℵ₁` in which these sets
are still dense and compatible conditions are still compatible. So, if `𝔠 = ℵ₂`, Martin's axiom for
`ℵ₁` dense sets implies the one for `σ`-centred posets.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver, who reviews it and is responsible for it.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

section

variable {M : Set ZFSet.{u}} [TransitiveModel M]

/-- The set of `W`-least dense witnesses for `(p, D) ∈ Qk × 𝒟` lies in `M` and has size `≤ ℵ₁^M`. -/
theorem closure_W1_inj (poset : ForcingPoset M) {𝒟 θ W Qk : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D)
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W) (hWSurj : ∀ y ∈ poset.P, ∃ ξ ∈ θ, ZFSet.pair ξ y ∈ W)
    (hQkM : Qk ∈ M) (hQkSub : Qk ⊆ poset.P) (hQkInj : HasInjectionIn M Qk (aleph1In M)) :
    let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
    W1 ∈ M ∧ HasInjectionIn M W1 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro W1
  have hW1M : W1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 3 ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 0) ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 6, ZFSet.pair η z' ∈ ρ 5 →
              ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 3)) :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and ((PureDelta0.pair_mem 2 1 5).and
        (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 3 8).and
          (PureDelta0.ball 0 (PureDelta0.ball 10 ((PureDelta0.pair_mem 1 0 10).imp
            ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 8)).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, poset.le, θ, W, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact h𝒟M
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨hW1M, ?_⟩
  by_cases hW10 : W1 = ∅
  · exact hW10 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  let sur1 := ZFSet.sep (fun pr => ∃ p ∈ Qk, ∃ D ∈ 𝒟, ∃ z ∈ W1,
      pr = ZFSet.pair (ZFSet.pair p D) z ∧ z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p))
    (ZFSet.prod (ZFSet.prod Qk 𝒟) W1)
  have hSur1M : sur1 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u z, ρ 0 = ZFSet.pair u z ∧ z ∈ ρ 3 ∧
          ∃ p ∈ ρ 1, ∃ D ∈ ρ 2, u = ZFSet.pair p D ∧ z ∈ D ∧ ZFSet.pair z p ∈ ρ 4 ∧
            ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 7, ZFSet.pair η z' ∈ ρ 6 →
                ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 0 5).and
        (PureDelta0.bex 3 (PureDelta0.bex 5 ((PureDelta0.isPair 1 0 3).and
          ((PureDelta0.mem 2 0).and ((PureDelta0.pair_mem 2 1 8).and
            (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 3 11).and
              (PureDelta0.ball 0 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 13).imp
                ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 11)).not)))))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, 𝒟, W1, poset.le, θ, W, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact h𝒟M
      · exact hW1M
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem)
    have hEq : sur1 = ZFSet.sep (fun pr => ∃ u z, pr = ZFSet.pair u z ∧ z ∈ W1 ∧
        ∃ p ∈ Qk, ∃ D ∈ 𝒟, u = ZFSet.pair p D ∧ z ∈ D ∧ poset.Le z p ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
            ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p))
        (ZFSet.prod (ZFSet.prod Qk 𝒟) W1) := by
      ext pr; simp only [sur1, ZFSet.mem_sep]; refine and_congr_right fun _ => ⟨?_, ?_⟩
      · rintro ⟨p, hp, D, hD, z, hz, rfl, h1, h2, h3⟩
        exact ⟨ZFSet.pair p D, z, rfl, hz, p, hp, D, hD, rfl, h1, h2, h3⟩
      · rintro ⟨_, z, rfl, hz, p, hp, D, hD, rfl, h1, h2, h3⟩
        exact ⟨p, hp, D, hD, z, hz, rfl, h1, h2, h3⟩
    rw [hEq]
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hQkM h𝒟M) hW1M)
  have hSur1 : HasSurjectionIn M (ZFSet.prod Qk 𝒟) W1 := by
    refine ⟨sur1, hSur1M, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun z hz => ?_⟩
    · obtain ⟨p, hp, D, hD, rfl⟩ := ZFSet.mem_prod.mp hu
      obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD p (hQkSub hp)
      obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀p.mem_left
      let S : Set Ordinal.{u} :=
        { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
      obtain ⟨ξ, hξθ, hξr, z, hzP, hξz, hzD, hzp⟩ :=
        WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
          ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀p.mem_left, hξ₀z₀, hz₀D, hz₀p⟩
      have hMin : ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (z' ∈ D ∧ poset.Le z' p) := fun η hη z' hz' hηz' hGood =>
        WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
          ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
          (hξr ▸ ZFSet.rank_lt_of_mem hη)
      have hzW1 : z ∈ W1 := ZFSet.mem_sep.mpr ⟨hzP, p, hp, D, hD, hzD, hzp, ξ, hξθ, hξz, hMin⟩
      refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzW1⟩,
        p, hp, D, hD, z, hzW1, rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
      obtain ⟨_, _, _, _, _, _, hz'W1, hpq, hz'D, hz'p, ξ', hξ'θ, hξ'z', hMin'⟩ :=
        ZFSet.mem_sep.mp hz'
      obtain ⟨hEq1, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hEq1
      have hξEq : ξ' = ξ := by
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with
          hlt | heq | hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W1) hξ'z' ⟨hz'D, hz'p⟩).elim
        · exact heq
        · exact (hMin' ξ hgt z hzP hξz ⟨hzD, hzp⟩).elim
      exact (isFunction_of_isFunc hWFunc).2 ξ z' z (hξEq ▸ hξ'z') hξz
    · obtain ⟨_, p, hp, D, hD, hzD, hzp, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hz
      exact ⟨ZFSet.pair p D, ZFSet.pair_mem_prod.mpr ⟨hp, hD⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hD⟩, hz⟩,
         p, hp, D, hD, z, hz, rfl, hzD, hzp, ξ, hξθ, hξz, hMin⟩⟩
  exact hasInjectionIn_trans hW1M (TransitiveModel.prod_mem hQkM h𝒟M) h1M
    (hasInjectionIn_of_hasSurjectionIn hW1M (TransitiveModel.prod_mem hQkM h𝒟M) hSur1)
    (hasInjectionIn_trans (TransitiveModel.prod_mem hQkM h𝒟M)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hQkM h𝒟M h1M h1M hQkInj h𝒟Inj1)
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))

/-- The set of `W`-least common lower bounds for compatible pairs `(p, q) ∈ Qk × Qk` lies in `M`
and has size `≤ ℵ₁^M`. -/
private theorem closure_W2_inj (poset : ForcingPoset M) {θ W Qk : ZFSet.{u}}
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W) (hWSurj : ∀ y ∈ poset.P, ∃ ξ ∈ θ, ZFSet.pair ξ y ∈ W)
    (hQkM : Qk ∈ M) (hQkInj : HasInjectionIn M Qk (aleph1In M)) :
    let W2 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ q ∈ Qk, poset.Le z p ∧ poset.Le z q ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (poset.Le z' p ∧ poset.Le z' q)) poset.P
    W2 ∈ M ∧ HasInjectionIn M W2 (aleph1In M) := by
  have hTrans := TransitiveModel.trans (M := M)
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro W2
  have hW2M : W2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, ZFSet.pair (ρ 0) p ∈ ρ 2 ∧ ZFSet.pair (ρ 0) q ∈ ρ 2 ∧
          ∃ ξ ∈ ρ 3, ZFSet.pair ξ (ρ 0) ∈ ρ 4 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 5, ZFSet.pair η z' ∈ ρ 4 →
              ¬ (ZFSet.pair z' p ∈ ρ 2 ∧ ZFSet.pair z' q ∈ ρ 2)) :=
      PureDelta0.bex 1 (PureDelta0.bex 2 ((PureDelta0.pair_mem 2 1 4).and
        ((PureDelta0.pair_mem 2 0 4).and (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 3 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 9 ((PureDelta0.pair_mem 1 0 9).imp
            ((PureDelta0.pair_mem 0 4 7).and (PureDelta0.pair_mem 0 3 7)).not))))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, poset.le, θ, W, poset.P] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨hW2M, ?_⟩
  by_cases hW20 : W2 = ∅
  · exact hW20 ▸ hasInjectionIn_of_subset (TransitiveModel.empty_mem M) (ZFSet.empty_subset _)
  obtain ⟨z₀, hz₀W2⟩ : ∃ z₀, z₀ ∈ W2 := by
    by_contra hNo; push Not at hNo
    exact hW20 (ZFSet.ext fun x =>
      ⟨fun hx => (hNo x hx).elim, fun h => (ZFSet.notMem_empty _ h).elim⟩)
  have hz₀M : z₀ ∈ M := hTrans hW2M hz₀W2
  let sur2 := ZFSet.sep (fun pr => ∃ u z, pr = ZFSet.pair u z ∧ z ∈ W2 ∧
      ∃ p ∈ Qk, ∃ q ∈ Qk, u = ZFSet.pair p q ∧
        ((poset.Le z p ∧ poset.Le z q ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
            ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
              ¬ (poset.Le z' p ∧ poset.Le z' q)) ∨
         ((∀ z' ∈ poset.P, ¬ (poset.Le z' p ∧ poset.Le z' q)) ∧ z = z₀)))
    (ZFSet.prod (ZFSet.prod Qk Qk) W2)
  have hSur2M : sur2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ u z, ρ 0 = ZFSet.pair u z ∧ z ∈ ρ 2 ∧
          ∃ p ∈ ρ 1, ∃ q ∈ ρ 1, u = ZFSet.pair p q ∧
            ((ZFSet.pair z p ∈ ρ 3 ∧ ZFSet.pair z q ∈ ρ 3 ∧
              ∃ ξ ∈ ρ 4, ZFSet.pair ξ z ∈ ρ 5 ∧
                ∀ η ∈ ξ, ∀ z' ∈ ρ 6, ZFSet.pair η z' ∈ ρ 5 →
                  ¬ (ZFSet.pair z' p ∈ ρ 3 ∧ ZFSet.pair z' q ∈ ρ 3)) ∨
             ((∀ z' ∈ ρ 6, ¬ (ZFSet.pair z' p ∈ ρ 3 ∧ ZFSet.pair z' q ∈ ρ 3)) ∧
                z = ρ 7))) :=
      PureDelta0.bex_pair 0 ((PureDelta0.mem 0 4).and
        (PureDelta0.bex 3 (PureDelta0.bex 4 ((PureDelta0.isPair 1 0 3).and
          (((PureDelta0.pair_mem 2 1 7).and ((PureDelta0.pair_mem 2 0 7).and
            (PureDelta0.bex 8 ((PureDelta0.pair_mem 0 3 10).and
              (PureDelta0.ball 0 (PureDelta0.ball 12 ((PureDelta0.pair_mem 1 0 12).imp
                ((PureDelta0.pair_mem 0 4 10).and (PureDelta0.pair_mem 0 3 10)).not))))))).or
           ((PureDelta0.ball 10 ((PureDelta0.pair_mem 0 2 8).and
              (PureDelta0.pair_mem 0 1 8)).not).and (PureDelta0.eq 2 11)))))))
    have hD1 := hRaw.toDefinable1 (M := M) [Qk, W2, poset.le, θ, W, poset.P, z₀] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQkM
      · exact hW2M
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact poset.P_mem
      · exact hz₀M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le])
      (TransitiveModel.prod_mem (TransitiveModel.prod_mem hQkM hQkM) hW2M)
  have hSur2 : HasSurjectionIn M (ZFSet.prod Qk Qk) W2 := by
    refine ⟨sur2, hSur2M, ⟨ZFSet.sep_subset, fun u hu => ?_⟩, fun z hz => ?_⟩
    · obtain ⟨p, hp, q, hq, rfl⟩ := ZFSet.mem_prod.mp hu
      by_cases hComp : ∃ z' ∈ poset.P, poset.Le z' p ∧ poset.Le z' q
      · obtain ⟨z₁, hz₁P, hz₁p, hz₁q⟩ := hComp
        obtain ⟨ξ₁, hξ₁θ, hξ₁z₁⟩ := hWSurj z₁ hz₁P
        let S : Set Ordinal.{u} :=
          { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧
            poset.Le z p ∧ poset.Le z q }
        obtain ⟨ξ, hξθ, hξr, z, hzP, hξz, hzp, hzq⟩ :=
          WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
            ⟨ξ₁.rank, ξ₁, hξ₁θ, rfl, z₁, hz₁P, hξ₁z₁, hz₁p, hz₁q⟩
        have hMin : ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (poset.Le z' p ∧ poset.Le z' q) := fun η hη z' hz' hηz' hGood =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
            (hξr ▸ ZFSet.rank_lt_of_mem hη)
        have hzW2 : z ∈ W2 :=
          ZFSet.mem_sep.mpr ⟨hzP, p, hp, q, hq, hzp, hzq, ξ, hξθ, hξz, hMin⟩
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hzW2⟩,
          ZFSet.pair p q, z, rfl, hzW2, p, hp, q, hq, rfl,
          Or.inl ⟨hzp, hzq, ξ, hξθ, hξz, hMin⟩⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, hpq, hz'W2, _, _, _, _, huEq,
          ⟨hz'p, hz'q, ξ', hξ'θ, hξ'z', hMin'⟩ | ⟨hNo, _⟩⟩ := ZFSet.mem_sep.mp hz'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huEq
          have hξEq : ξ' = ξ := by
            rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with
              hlt | heq | hgt
            · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W2) hξ'z' ⟨hz'p, hz'q⟩).elim
            · exact heq
            · exact (hMin' ξ hgt z hzP hξz ⟨hzp, hzq⟩).elim
          exact (isFunction_of_isFunc hWFunc).2 ξ z' z (hξEq ▸ hξ'z') hξz
        · obtain ⟨rfl, _⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huEq
          exact (hNo z hzP ⟨hzp, hzq⟩).elim
      · push Not at hComp
        refine ⟨z₀, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hu, hz₀W2⟩,
          ZFSet.pair p q, z₀, rfl, hz₀W2, p, hp, q, hq, rfl,
          Or.inr ⟨fun z' hz' ⟨h1, h2⟩ => hComp z' hz' h1 h2, rfl⟩⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, hpq, hz'W2, _, _, _, _, huEq,
          ⟨hz'p, hz'q, _⟩ | ⟨_, rfl⟩⟩ := ZFSet.mem_sep.mp hz'
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp huEq
          exact (hComp z' (ZFSet.sep_subset hz'W2) hz'p hz'q).elim
        · obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq; rfl
    · obtain ⟨_, p, hp, q, hq, hzp, hzq, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hz
      exact ⟨ZFSet.pair p q, ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, ZFSet.mem_sep.mpr
        ⟨ZFSet.pair_mem_prod.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hp, hq⟩, hz⟩,
         ZFSet.pair p q, z, rfl, hz, p, hp, q, hq, rfl,
         Or.inl ⟨hzp, hzq, ξ, hξθ, hξz, hMin⟩⟩⟩
  exact hasInjectionIn_trans hW2M (TransitiveModel.prod_mem hQkM hQkM) h1M
    (hasInjectionIn_of_hasSurjectionIn hW2M (TransitiveModel.prod_mem hQkM hQkM) hSur2)
    (hasInjectionIn_trans (TransitiveModel.prod_mem hQkM hQkM)
      (TransitiveModel.prod_mem h1M h1M) h1M
      (hasInjectionIn_prod_map hQkM hQkM h1M h1M hQkInj hQkInj)
      (hasInjectionIn_card_prod_self h1M isCardinalIn_aleph1In (omega_subset_alephNatIn 1)))

/-- For a family `𝒟 ∈ M` of at most `ℵ₁^M` dense sets there is a `P' ⊆ poset.P` in `M` of size at
most `ℵ₁^M` which contains `poset.one`, in which each `D ∈ 𝒟` is dense, and in which any two members
compatible in `poset` have a common lower bound. -/
private theorem subposet_of_aleph1_dense (poset : ForcingPoset M) {𝒟 : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ P' ∈ M, P' ⊆ poset.P ∧ poset.one ∈ P' ∧ HasInjectionIn M P' (aleph1In M) ∧
      (∀ D ∈ 𝒟, ∀ p ∈ P', ∃ z ∈ P', z ∈ D ∧ poset.Le z p) ∧
      (∀ p ∈ P', ∀ q ∈ P', poset.Compat p q → ∃ r ∈ P', poset.Le r p ∧ poset.Le r q) := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice poset.P_mem
  let G : ZFSet.{u} → ZFSet.{u} → ZFSet.{u} := fun _ r =>
    ZFSet.sep (fun z => z = poset.one ∨ (∃ Q ∈ ran r, z ∈ Q) ∨
      (∃ Q ∈ ran r, ∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ Q ∈ ran r, ∃ p ∈ Q, ∃ q ∈ Q, poset.Le z p ∧ poset.Le z q ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (poset.Le z' p ∧ poset.Le z' q))) poset.P
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      ρ 0 = ρ 3 ∨ (∃ Q ∈ ran (ρ 2), ρ 0 ∈ Q) ∨
      (∃ Q ∈ ran (ρ 2), ∃ p ∈ Q, ∃ D ∈ ρ 4, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 5 ∧
        ∃ ξ ∈ ρ 6, ZFSet.pair ξ (ρ 0) ∈ ρ 7 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 8, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
      (∃ Q ∈ ran (ρ 2), ∃ p ∈ Q, ∃ q ∈ Q, ZFSet.pair (ρ 0) p ∈ ρ 5 ∧ ZFSet.pair (ρ 0) q ∈ ρ 5 ∧
        ∃ ξ ∈ ρ 6, ZFSet.pair ξ (ρ 0) ∈ ρ 7 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 8, ZFSet.pair η z' ∈ ρ 7 →
            ¬ (ZFSet.pair z' p ∈ ρ 5 ∧ ZFSet.pair z' q ∈ ρ 5))) :=
    (PureDelta0.eq 0 3).or ((PureDelta0.bex_ran 2 (PureDelta0.mem 1 0)).or
      ((PureDelta0.bex_ran 2 (PureDelta0.bex 0 (PureDelta0.bex 6
        ((PureDelta0.mem 3 0).and ((PureDelta0.pair_mem 3 1 8).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 4 11).and
            (PureDelta0.ball 0 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 13).imp
              ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 11)).not)))))))))).or
       (PureDelta0.bex_ran 2 (PureDelta0.bex 0 (PureDelta0.bex 1
        ((PureDelta0.pair_mem 3 1 8).and ((PureDelta0.pair_mem 3 0 8).and
          (PureDelta0.bex 9 ((PureDelta0.pair_mem 0 4 11).and
            (PureDelta0.ball 0 (PureDelta0.ball 13 ((PureDelta0.pair_mem 1 0 13).imp
              ((PureDelta0.pair_mem 0 4 11).and (PureDelta0.pair_mem 0 3 11)).not))))))))))))
  let l := [poset.one, 𝒟, poset.le, θ, W, poset.P]
  have hl : ∀ x ∈ l, x ∈ M := fun x hx => by
    simp only [l, List.mem_cons, List.not_mem_nil, or_false] at hx
    rcases hx with rfl | rfl | rfl | rfl | rfl | rfl
    · exact poset.one_mem
    · exact h𝒟M
    · exact poset.le_mem
    · exact hθM
    · exact hWM
    · exact poset.P_mem
  obtain ⟨hGM, hGDef⟩ := sep_wfRec_mem_and_def hStepRaw poset.P_mem l hl
  let seq := wfRecGraph G ZFSet.omega
  have hSeqM : seq ∈ M := wfRecGraph_mem hGM hGDef hW
  let P' := ZFSet.sUnion (ran seq)
  have hP'M : P' ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hP'Mem : ∀ z, z ∈ P' ↔ ∃ n : ℕ, z ∈ wfRec G (zfNat.{u} n) := fun z => by
    simp only [P', seq, ZFSet.mem_sUnion, mem_ran]; constructor
    · rintro ⟨Q, ⟨w, hwQ⟩, hzQ⟩
      obtain ⟨w', hw'W, hp⟩ := mem_wfRecGraph.mp hwQ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw'W; exact ⟨n, hzQ⟩
    · rintro ⟨n, hzn⟩
      exact ⟨wfRec G (zfNat n),
        ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩, hzn⟩
  have hStageSubP : ∀ n : ℕ, wfRec G (zfNat.{u} n) ⊆ poset.P := fun n z hz => by
    rw [wfRec_eq] at hz; exact (ZFSet.mem_sep.mp hz).1
  have hP'SubP : P' ⊆ poset.P := fun z hz => let ⟨n, hzn⟩ := (hP'Mem z).mp hz; hStageSubP n hzn
  have hStageM : ∀ n : ℕ, wfRec G (zfNat.{u} n) ∈ M := fun n =>
    hTrans (ran_mem hSeqM)
      (mem_ran.mpr ⟨zfNat n, mem_wfRecGraph.mpr ⟨zfNat n, zfNat_mem_omega n, rfl⟩⟩)
  have hStageMono : ∀ m n : ℕ, m ≤ n → wfRec G (zfNat.{u} m) ⊆ wfRec G (zfNat.{u} n) := by
    intro m n hmn; induction n with
    | zero => have hm0 : m = 0 := by omega
              subst hm0; exact fun _ h => h
    | succ k ih =>
      rcases Nat.eq_or_lt_of_le hmn with rfl | hlt
      · exact fun _ h => h
      · intro z hz; have hzk := ih (Nat.lt_succ_iff.mp hlt) hz
        rw [wfRec_eq]; refine ZFSet.mem_sep.mpr ⟨hStageSubP k hzk, Or.inr (Or.inl ?_)⟩
        exact ⟨wfRec G (zfNat k), mem_ran.mpr ⟨zfNat k,
          mem_wfRecGraph.mpr ⟨zfNat k, ZFSet.mem_insert _ _, rfl⟩⟩, hzk⟩
  have hStageInj : ∀ n : ℕ, HasInjectionIn M (wfRec G (zfNat.{u} n)) (aleph1In M) := by
    intro n; induction n with
    | zero =>
      have hQ0Eq : wfRec G (zfNat.{u} 0) = {poset.one} := by
        ext z; rw [wfRec_eq, ZFSet.mem_sep, ZFSet.mem_singleton]; constructor
        · rintro ⟨_, rfl | ⟨Q, hQ, _⟩ | ⟨Q, hQ, _⟩ | ⟨Q, hQ, _⟩⟩
          · rfl
          all_goals
            obtain ⟨w, hwQ⟩ := mem_ran.mp hQ; obtain ⟨w', hw0, _⟩ := mem_wfRecGraph.mp hwQ
            exact (ZFSet.notMem_empty w' hw0).elim
        · rintro rfl; exact ⟨poset.one_mem_P, Or.inl rfl⟩
      rw [hQ0Eq]
      exact hasInjectionIn_trans (TransitiveModel.singleton_mem poset.one_mem) hW h1M
        (isCountableIn_singleton poset.one_mem) (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    | succ k ih =>
      let Qk := wfRec G (zfNat.{u} k)
      have hQkM : Qk ∈ M := hStageM k
      have hRanSubQk : ∀ Q ∈ ran (wfRecGraph G (zfNat.{u} (k + 1))), Q ⊆ Qk := by
        intro Q hQ
        obtain ⟨w, hwQ⟩ := mem_ran.mp hQ
        obtain ⟨w', hw', hp⟩ := mem_wfRecGraph.mp hwQ
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        obtain ⟨j, rfl⟩ := mem_omega_iff.mp
          (isOrdinal_omega.isTransitive _ (zfNat_mem_omega (k + 1)) hw')
        exact hStageMono j k (Nat.lt_succ_iff.mp (zfNat_mem_iff.mp hw'))
      obtain ⟨hW1M, hW1Inj⟩ := closure_W1_inj poset h𝒟M h𝒟Inj1 h𝒟Dense hθM hθOrd hWM hWFunc
        hWSurj hQkM (hStageSubP k) ih
      obtain ⟨hW2M, hW2Inj⟩ :=
        closure_W2_inj poset hθM hθOrd hWM hWFunc hWSurj hQkM ih
      have hSub : wfRec G (zfNat.{u} (k + 1)) ⊆
          (Qk ∪ ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
            ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
              ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P) ∪
          ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ q ∈ Qk, poset.Le z p ∧ poset.Le z q ∧
            ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
              ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
                ¬ (poset.Le z' p ∧ poset.Le z' q)) poset.P := by
        intro z hz; rw [wfRec_eq] at hz
        obtain ⟨hzP, rfl | ⟨Q, hQ, hzQ⟩ | ⟨Q, hQ, p, hpQ, D, hD, h1⟩ |
            ⟨Q, hQ, p, hpQ, q, hqQ, h1⟩⟩ := ZFSet.mem_sep.mp hz
        · have h1k : poset.one ∈ Qk := hStageMono 0 k (Nat.zero_le k) (by
            rw [wfRec_eq]; exact ZFSet.mem_sep.mpr ⟨poset.one_mem_P, Or.inl rfl⟩)
          exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl h1k)))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl (hRanSubQk Q hQ hzQ))))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr
            (ZFSet.mem_sep.mpr ⟨hzP, p, hRanSubQk Q hQ hpQ, D, hD, h1⟩))))
        · exact ZFSet.mem_union.mpr (Or.inr
            (ZFSet.mem_sep.mpr ⟨hzP, p, hRanSubQk Q hQ hpQ, q, hRanSubQk Q hQ hqQ, h1⟩))
      exact hasInjectionIn_trans (hStageM (k + 1))
        (TransitiveModel.union_mem (TransitiveModel.union_mem hQkM hW1M) hW2M) h1M
        (hasInjectionIn_of_subset (hStageM (k + 1)) hSub)
        (hasInjectionIn_union_aleph1 (TransitiveModel.union_mem hQkM hW1M) hW2M
          (hasInjectionIn_union_aleph1 hQkM hW1M ih hW1Inj) hW2Inj)
  have hP'Inj1 : HasInjectionIn M P' (aleph1In M) := by
    have hRanInj : HasInjectionIn M (ran seq) (aleph1In M) := by
      have hSeqFunc : ZFSet.IsFunc ZFSet.omega (ran seq) seq :=
        ⟨fun pr hpr => by
            obtain ⟨n, hn, rfl⟩ := mem_wfRecGraph.mp hpr
            exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hpr⟩⟩,
         fun n hn => ⟨wfRec G n, mem_wfRecGraph.mpr ⟨n, hn, rfl⟩, fun y hy => by
          obtain ⟨n', _, hp⟩ := mem_wfRecGraph.mp hy
          obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; rfl⟩⟩
      exact hasInjectionIn_trans (ran_mem hSeqM) hW h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW ⟨seq, hSeqM, hSeqFunc, fun Q hQ =>
          let ⟨n, hnQ⟩ := mem_ran.mp hQ
          ⟨n, (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1, hnQ⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    exact hasInjectionIn_sUnion_of_aleph1 (ran_mem hSeqM) hRanInj fun Q hQ => by
      obtain ⟨w, hwQ⟩ := mem_ran.mp hQ; obtain ⟨w', hw', hp⟩ := mem_wfRecGraph.mp hwQ
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp; obtain ⟨n, rfl⟩ := mem_omega_iff.mp hw'
      exact hStageInj n
  refine ⟨P', hP'M, hP'SubP, (hP'Mem _).mpr ⟨0, by
      rw [wfRec_eq]; exact ZFSet.mem_sep.mpr ⟨poset.one_mem_P, Or.inl rfl⟩⟩, hP'Inj1,
    fun D hD𝒟 p hpP' => ?_, fun p hpP' q hqP' ⟨r₀, hr₀P, hr₀p, hr₀q⟩ => ?_⟩
  · obtain ⟨n, hpn⟩ := (hP'Mem p).mp hpP'
    obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p (hP'SubP hpP')
    obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀p.mem_left
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
    obtain ⟨ξ, hξθ, hξr, z, hzP, hξz, hzD, hzp⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀p.mem_left, hξ₀z₀, hz₀D, hz₀p⟩
    refine ⟨z, (hP'Mem z).mpr ⟨n + 1, by
      rw [wfRec_eq]; refine ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inr (Or.inl ?_))⟩
      exact ⟨wfRec G (zfNat n), mem_ran.mpr ⟨zfNat n,
        mem_wfRecGraph.mpr ⟨zfNat n, ZFSet.mem_insert _ _, rfl⟩⟩, p, hpn, D, hD𝒟, hzD, hzp,
        ξ, hξθ, hξz, fun η hη z' hz' hηz' hGood =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
            (hξr ▸ ZFSet.rank_lt_of_mem hη)⟩⟩, hzD, hzp⟩
  · obtain ⟨n₁, hp1⟩ := (hP'Mem p).mp hpP'
    obtain ⟨n₂, hq2⟩ := (hP'Mem q).mp hqP'
    let m := max n₁ n₂
    have hpm := hStageMono n₁ m (le_max_left _ _) hp1
    have hqm := hStageMono n₂ m (le_max_right _ _) hq2
    obtain ⟨ξ₀, hξ₀θ, hξ₀r₀⟩ := hWSurj r₀ hr₀P
    let S : Set Ordinal.{u} :=
      { γ | ∃ ξ ∈ θ, γ = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧
        poset.Le z p ∧ poset.Le z q }
    obtain ⟨ξ, hξθ, hξr, r, hrP, hξrW, hrp, hrq⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, r₀, hr₀P, hξ₀r₀, hr₀p, hr₀q⟩
    exact ⟨r, (hP'Mem r).mpr ⟨m + 1, by
      rw [wfRec_eq]; refine ZFSet.mem_sep.mpr ⟨hrP, Or.inr (Or.inr (Or.inr ?_))⟩
      exact ⟨wfRec G (zfNat m), mem_ran.mpr ⟨zfNat m,
        mem_wfRecGraph.mpr ⟨zfNat m, ZFSet.mem_insert _ _, rfl⟩⟩, p, hpm, q, hqm, hrp, hrq,
        ξ, hξθ, hξrW, fun η hη z' hz' hηz' hGood =>
          WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
            ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hGood⟩
            (hξr ▸ ZFSet.rank_lt_of_mem hη)⟩⟩, hrp, hrq⟩

/-- If `𝔠 = ℵ₂`, then Martin's axiom for `ℵ₁` dense sets implies Martin's axiom for `σ`-centred
posets. -/
theorem martinAxiomAleph1In_and_continuumEqAleph2In_implies_martinAxiomSigmaCentredIn
    (hMA1 : MartinAxiomAleph1In M) (hC2 : ContinuumEqAleph2In M) :
    MartinAxiomSigmaCentredIn M := by
  have hTrans := TransitiveModel.trans (M := M)
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  have hPW := TransitiveModel.powersetIn_mem hW
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have hCCC : HasCCC M poset := isSigmaCentredIn_implies_hasCCC poset hSC
  have h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M) := by
    by_contra hNo
    have h2𝒟 : HasInjectionIn M (aleph2In M) 𝒟 :=
      hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M h1M hNo
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph2In_mem h𝒟M hC2.2 h2𝒟)
  obtain ⟨P', hP'M, hP'SubP, hOneP', hP'Inj1, hP'Dense, hP'Compat⟩ :=
    subposet_of_aleph1_dense poset h𝒟M h𝒟Inj1 h𝒟Dense
  let le' := poset.le ∩ ZFSet.prod P' P'
  let poset' : ForcingPoset M := {
    P := P'
    le := le'
    one := poset.one
    P_mem := hP'M
    le_mem := TransitiveModel.inter_mem poset.le_mem (TransitiveModel.prod_mem hP'M hP'M)
    one_mem := poset.one_mem
    one_mem_P := hOneP'
    le_subset := fun _ h => (ZFSet.mem_inter.mp h).2
    le_refl := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_refl p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hp⟩⟩
    le_trans := fun p q r h1 h2 => ZFSet.mem_inter.mpr
      ⟨poset.le_trans (ZFSet.mem_inter.mp h1).1 (ZFSet.mem_inter.mp h2).1,
       ZFSet.pair_mem_prod.mpr ⟨(ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h1).2).1,
         (ZFSet.pair_mem_prod.mp (ZFSet.mem_inter.mp h2).2).2⟩⟩
    le_one := fun p hp => ZFSet.mem_inter.mpr ⟨poset.le_one p (hP'SubP hp),
      ZFSet.pair_mem_prod.mpr ⟨hp, hOneP'⟩⟩
  }
  have hCCC' : HasCCC M poset' := by
    intro A hAM ⟨hASub, hAAnti⟩
    refine hCCC A hAM ⟨fun p hp => hP'SubP (hASub hp), fun p hp q hq hne hComp => ?_⟩
    obtain ⟨r, hrP', hrp, hrq⟩ := hP'Compat p (hASub hp) q (hASub hq) hComp
    exact hAAnti p hp q hq hne
      ⟨r, hrP', ZFSet.mem_inter.mpr ⟨hrp, ZFSet.pair_mem_prod.mpr ⟨hrP', hASub hp⟩⟩,
       ZFSet.mem_inter.mpr ⟨hrq, ZFSet.pair_mem_prod.mpr ⟨hrP', hASub hq⟩⟩⟩
  let fR := ZFSet.sep (fun pr => ∃ D ∈ 𝒟, ∃ D' ∈ TransitiveModel.powersetIn M P',
      pr = ZFSet.pair D D' ∧ (∀ x ∈ D', x ∈ D ∧ x ∈ P') ∧ ∀ x ∈ P', x ∈ D → x ∈ D')
    (ZFSet.prod 𝒟 (TransitiveModel.powersetIn M P'))
  have hfRM : fR ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ D ∈ ρ 1, ∃ D' ∈ ρ 2, ρ 0 = ZFSet.pair D D' ∧
          (∀ x ∈ D', x ∈ D ∧ x ∈ ρ 3) ∧ ∀ x ∈ ρ 3, x ∈ D → x ∈ D') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
         (PureDelta0.ball 5 ((PureDelta0.mem 0 2).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, TransitiveModel.powersetIn M P', P'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl
      · exact h𝒟M
      · exact TransitiveModel.powersetIn_mem hP'M
      · exact hP'M)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h𝒟M (TransitiveModel.powersetIn_mem hP'M))
  have hfRFunc : ZFSet.IsFunc 𝒟 (ran fR) fR := by
    refine ⟨fun pr hpr => by
        obtain ⟨D, hD, _, _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hpr)
        exact ZFSet.pair_mem_prod.mpr ⟨hD, mem_ran.mpr ⟨D, hpr⟩⟩,
      fun D hD => ?_⟩
    have hDP : D ∩ P' ∈ TransitiveModel.powersetIn M P' :=
      (TransitiveModel.mem_powersetIn hP'M).mpr
        ⟨TransitiveModel.inter_mem (hTrans h𝒟M hD) hP'M, fun _ h => (ZFSet.mem_inter.mp h).2⟩
    refine ⟨D ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hDP⟩, D, hD, D ∩ P', hDP, rfl,
      fun x hx => ZFSet.mem_inter.mp hx, fun x hxP hxD => ZFSet.mem_inter.mpr ⟨hxD, hxP⟩⟩,
      fun D' hD' => ?_⟩
    obtain ⟨_, _, _, _, _, hpq, h1, h2⟩ := ZFSet.mem_sep.mp hD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    ext x; rw [ZFSet.mem_inter]; exact ⟨h1 x, fun ⟨hxD, hxP⟩ => h2 x hxP hxD⟩
  have h𝒟'Inj1 : HasInjectionIn M (ran fR) (aleph1In M) :=
    hasInjectionIn_trans (ran_mem hfRM) h𝒟M h1M
      (hasInjectionIn_of_hasSurjectionIn (ran_mem hfRM) h𝒟M ⟨fR, hfRM, hfRFunc, fun D' hD' =>
        let ⟨D, hDD'⟩ := mem_ran.mp hD'
        ⟨D, (ZFSet.pair_mem_prod.mp (hfRFunc.1 hDD')).1, hDD'⟩⟩)
      h𝒟Inj1
  have h𝒟'Dense : ∀ D' ∈ ran fR, poset'.IsDense D' := by
    intro D' hD'
    obtain ⟨D, hDD'⟩ := mem_ran.mp hD'
    obtain ⟨_, _, hD𝒟, _, _, hpq, _, h2⟩ := ZFSet.mem_sep.mp hDD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hpq
    intro p hpP'
    obtain ⟨z, hzP', hzD, hzp⟩ := hP'Dense D hD𝒟 p hpP'
    exact ⟨z, h2 z hzP' hzD, ZFSet.mem_inter.mpr ⟨hzp, ZFSet.pair_mem_prod.mpr ⟨hzP', hpP'⟩⟩⟩
  obtain ⟨H', hH'M, hH'Sub, hOneH', _, hH'Dir, hH'Meet⟩ :=
    hMA1 poset' hCCC' hP'Inj1 (ran fR) (ran_mem hfRM) h𝒟'Inj1 h𝒟'Dense
  let H := ZFSet.sep (fun q => ∃ p ∈ H', poset.Le p q) poset.P
  have hHM : H ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} => ∃ p ∈ ρ 1, ZFSet.pair p (ρ 0) ∈ ρ 2) :=
      PureDelta0.bex 1 (PureDelta0.pair_mem 0 1 3)
    have hD1 := hRaw.toDefinable1 (M := M) [H', poset.le] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl
      · exact hH'M
      · exact poset.le_mem)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList,
        List.getD_cons_zero, List.getD_cons_succ, ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one, hOneH', poset.le_refl _ poset.one_mem_P⟩,
    fun p hp q hq hle => let ⟨_, p', hp', hp'p⟩ := ZFSet.mem_sep.mp hp
      ZFSet.mem_sep.mpr ⟨hq, p', hp', poset.le_trans hp'p hle⟩,
    fun p hp q hq => ?_, fun D hD𝒟 => ?_⟩
  · obtain ⟨_, p', hp', hp'p⟩ := ZFSet.mem_sep.mp hp
    obtain ⟨_, q', hq', hq'q⟩ := ZFSet.mem_sep.mp hq
    obtain ⟨r', hr', hr'p', hr'q'⟩ := hH'Dir p' hp' q' hq'
    exact ⟨r', ZFSet.mem_sep.mpr ⟨hP'SubP (hH'Sub hr'), r', hr',
        poset.le_refl _ (hP'SubP (hH'Sub hr'))⟩,
      poset.le_trans (ZFSet.mem_inter.mp hr'p').1 hp'p,
      poset.le_trans (ZFSet.mem_inter.mp hr'q').1 hq'q⟩
  · have hDR := pair_apply_mem (isFunction_of_isFunc hfRFunc)
      ((dom_eq_of_isFunc hfRFunc).symm ▸ hD𝒟)
    obtain ⟨p, hpH', hpD'⟩ := hH'Meet _ (mem_ran.mpr ⟨D, hDR⟩)
    obtain ⟨_, _, _, _, _, hpq, h1, _⟩ := ZFSet.mem_sep.mp hDR
    obtain ⟨rfl, hD'Eq⟩ := ZFSet.pair_inj.mp hpq
    exact ⟨p, ZFSet.mem_sep.mpr ⟨hP'SubP (hH'Sub hpH'), p, hpH',
      poset.le_refl _ (hP'SubP (hH'Sub hpH'))⟩, (h1 p (hD'Eq ▸ hpD')).1⟩

end

end TopologyByExample.Forcing
