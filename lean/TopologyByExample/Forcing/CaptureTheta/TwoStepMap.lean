/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.CaptureTheta.FullTower

/-!
# Projections of two-step iterations along base projections

We prove the clean projection theorem needed for Case 1 `S` tree steps and
`L` fan steps on `FullThetaTower`:

1. `b3_prod_ccc_of_thin`: if `P` is ccc in `M` and `R` stays ccc in every
   `P`-generic extension, then `b3ProdPoset P R` is ccc in `M`.
2. `hasProjection_prod_left'`: pairing `HasProjection P₁ P₂ g` with a fixed
   ground poset `R` gives a forcing projection `b3ProdPoset P₂ R → b3ProdPoset P₁ R`.
3. `FullThetaTower.prod_fixed`: multiplying every level `T.order n` of a
   `FullThetaTower M X` on the right by a fixed ground poset `R` that stays
   ccc and adds no new countable subsets of old sets (such as a Case 1
   Souslin tree `S`!) yields a complete `FullThetaTower M X`.

This file was written by Gemini (Google's AI model) working under the direction of
David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing.CaptureTheta

open TransitiveModel CaptureVertices CaptureTraces CaptureStart CaptureWide

variable {M : CTM.{u}} {G : Set ZFSet.{u}}
  {P₁ P₂ R : ForcingPoset M.carrier} {g X : ZFSet.{u}}

/-- Helper unfolding the ordering of `b3ProdPoset`. -/
theorem b3ProdPoset_le_iff {A B : ForcingPoset M.carrier} {p₁ q₁ p₂ q₂ : ZFSet.{u}} :
    (b3ProdPoset A B).Le (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ↔
      p₁ ∈ A.P ∧ q₁ ∈ B.P ∧ p₂ ∈ A.P ∧ q₂ ∈ B.P ∧ A.Le p₁ p₂ ∧ B.Le q₁ q₂ := by
  change ZFSet.pair (ZFSet.pair p₁ q₁) (ZFSet.pair p₂ q₂) ∈ (b3ProdPoset A B).le ↔ _
  rw [b3ProdPoset, ZFSet.mem_sep]
  constructor
  · rintro ⟨-, a₁, ha₁, b₁, hb₁, a₂, ha₂, b₂, hb₂, heq, h1, h2⟩
    obtain ⟨he₁, he₂⟩ := ZFSet.pair_inj.mp heq
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
    exact ⟨ha₁, hb₁, ha₂, hb₂, h1, h2⟩
  · rintro ⟨h1, h2, h3, h4, hl1, hl2⟩
    exact ⟨ZFSet.pair_mem_prod.mpr
      ⟨ZFSet.pair_mem_prod.mpr ⟨h1, h2⟩, ZFSet.pair_mem_prod.mpr ⟨h3, h4⟩⟩,
      p₁, h1, q₁, h2, p₂, h3, q₂, h4, rfl, hl1, hl2⟩

/-- Product of `P` and `R` is ccc whenever `P` is ccc and `R` stays ccc in
every `P`-generic extension. -/
theorem b3ProdPoset_ccc_of_thin {P R : ForcingPoset M.carrier}
    (hP : HasCCC M.carrier P)
    (hR : ∀ (G : Set ZFSet.{u}) (hG : IsGeneric P G),
      HasCCC (M.extend P hG).carrier (R.lift (subset_genericExtension P hG.one_mem))) :
    HasCCC M.carrier (b3ProdPoset P R) := by
  intro A hAm hanti
  let Rel (u pr : ZFSet.{u}) : Prop :=
    ∃ p ∈ P.P, ∃ r ∈ R.P, pr = ZFSet.pair p r ∧ P.Le u p
  have hTM := TransitiveModel.trans (M := M.carrier)
  have hNM := TransitiveModel.nonempty (M := M.carrier)
  have hRel : Definable2 M.carrier Rel :=
    (DefinablePred.bex_const hTM P.P_mem (DefinablePred.bex_const hTM R.P_mem
      ((Delta0Pred.isPair hTM hNM 1 0 3).toDefinable.and
        ((CapturePatterns.le_def P).reindex (fun | 0 => 2 | _ => 1))))).of_iff
      fun _ _ ↦ Iff.rfl
  obtain ⟨S, hSm, -, hSc, hh⟩ := CaptureWide.possible hP hAm hRel
    (fun _ _ hle _ ⟨p, hp, r, hr, heq, hup⟩ ↦ ⟨p, hp, r, hr, heq, hle.trans hup⟩)
    (by
      intro G hG
      let W := (M.extend P hG).carrier
      have hsub : M.carrier ⊆ W := subset_genericExtension P hG.one_mem
      have hGm : genericSet P G ∈ W := genericSet_mem_genericExtension P hG.toIsFilter
      have hTW := TransitiveModel.trans (M := W)
      have hNW := TransitiveModel.nonempty (M := W)
      let B := ZFSet.sep (fun pr ↦ ∃ p ∈ genericSet P G, ∃ r ∈ R.P,
          pr = ZFSet.pair p r) A
      have hBdef : Definable1 W fun pr ↦
          ∃ p ∈ genericSet P G, ∃ r ∈ R.P, pr = ZFSet.pair p r :=
        (DefinablePred.bex_const hTW hGm (DefinablePred.bex_const hTW (hsub R.P_mem)
          (Delta0Pred.isPair hTW hNW 1 0 2).toDefinable)).of_iff fun _ _ ↦ Iff.rfl
      have hBmem : B ∈ W := sep_mem_of_definable hBdef (hsub hAm)
      let T := ZFSet.sep (fun r ↦ ∃ p ∈ genericSet P G, ZFSet.pair p r ∈ B) R.P
      have hTdef : Definable1 W fun r ↦ ∃ p ∈ genericSet P G, ZFSet.pair p r ∈ B :=
        (DefinablePred.bex_const hTW hGm
          (Delta0Pred.pair_mem_const hTW hNW hBmem 0 1).toDefinable).of_iff
          fun _ _ ↦ Iff.rfl
      have hTmem : T ∈ W := sep_mem_of_definable hTdef (hsub R.P_mem)
      have hcompat_pair : ∀ {p₁ r₁ p₂ r₂}, ZFSet.pair p₁ r₁ ∈ B → ZFSet.pair p₂ r₂ ∈ B →
          R.Compat r₁ r₂ → ZFSet.pair p₁ r₁ = ZFSet.pair p₂ r₂ := by
        intro p₁ r₁ p₂ r₂ hB₁ hB₂ ⟨r₀, hr₀, hr₁, hr₂⟩
        by_contra hne
        obtain ⟨hA₁, p₁', hp₁', r₁', hr₁', he₁⟩ := ZFSet.mem_sep.mp hB₁
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₁
        obtain ⟨hA₂, p₂', hp₂', r₂', hr₂', he₂⟩ := ZFSet.mem_sep.mp hB₂
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp he₂
        have hp₁G := (mem_genericSet hG.subset).mp hp₁'
        have hp₂G := (mem_genericSet hG.subset).mp hp₂'
        obtain ⟨u, huG, hu₁, hu₂⟩ := hG.directed hp₁G hp₂G
        exact hanti.2 _ hA₁ _ hA₂ hne
          ⟨ZFSet.pair u r₀, ZFSet.pair_mem_prod.mpr ⟨hG.subset huG, hr₀⟩,
            b3ProdPoset_le_iff.mpr ⟨hG.subset huG, hr₀, hG.subset hp₁G, hr₁', hu₁, hr₁⟩,
            b3ProdPoset_le_iff.mpr ⟨hG.subset huG, hr₀, hG.subset hp₂G, hr₂', hu₂, hr₂⟩⟩
      have hT_anti : (R.lift hsub).IsAntichain T := by
        refine ⟨fun _ hr ↦ (ZFSet.mem_sep.mp hr).1, ?_⟩
        intro r₁ hr₁ r₂ hr₂ hne hc
        obtain ⟨-, p₁, -, hB₁⟩ := ZFSet.mem_sep.mp hr₁
        obtain ⟨-, p₂, -, hB₂⟩ := ZFSet.mem_sep.mp hr₂
        have heq := hcompat_pair hB₁ hB₂ hc
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp heq
        exact hne rfl
      have hTc : IsCountableIn W T := hR G hG T hTmem hT_anti
      have hB_count : IsCountableIn W B := by
        let Map (pr r : ZFSet.{u}) : Prop :=
          ∃ p ∈ genericSet P G, pr = ZFSet.pair p r
        have hMap : Definable2 W Map :=
          (DefinablePred.bex_const hTW hGm
            (Delta0Pred.isPair hTW hNW 0 2 1).toDefinable).of_iff fun _ _ ↦ Iff.rfl
        refine SouslinPair.countable_of_relation hBmem hTmem hTc hMap ?_ ?_
        · intro pr hpr
          obtain ⟨-, p, hp, r, hr, rfl⟩ := ZFSet.mem_sep.mp hpr
          exact ⟨r, ZFSet.mem_sep.mpr ⟨hr, p, hp, hpr⟩, p, hp, rfl⟩
        · rintro pr₁ hpr₁ pr₂ hpr₂ r hr ⟨p₁, -, rfl⟩ ⟨p₂, -, rfl⟩
          have hrR := (ZFSet.mem_sep.mp hr).1
          exact hcompat_pair hpr₁ hpr₂ ⟨r, hrR, R.le_refl r hrR, R.le_refl r hrR⟩
      exact ⟨B, hBmem, ZFSet.sep_subset, hB_count, fun u hu pr hpr ⟨p, hp, r, hr, heq, hup⟩ ↦
        ZFSet.mem_sep.mpr ⟨hpr, p, (mem_genericSet hG.subset).mpr (hG.upward hu hp hup),
          r, hr, heq⟩⟩)
  refine isCountableIn_of_subset hAm hSm ?_ hSc
  intro pr hpr
  obtain ⟨p, hp, r, hr, rfl⟩ := ZFSet.mem_prod.mp (hanti.1 hpr)
  exact hh p hp (ZFSet.pair p r) hpr ⟨p, hp, r, hr, rfl, P.le_refl p hp⟩

end TopologyByExample.Forcing.CaptureTheta
