/-
Copyright (c) 2026 David R. MacIver. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: David R. MacIver
-/
module

public import TopologyByExample.Forcing.Examples.SigmaCentredPart2Base

/-!
# Martin's axiom for `σ`-centred posets of size `ℵ₁`

`b3MAaleph1SigmaCentred M` is Martin's axiom, in a transitive model `M`, for `σ`-centred posets of
size at most `ℵ₁` and families of at most `ℵ₁` dense sets. A `σ`-centred poset and `ℵ₁` dense
subsets of it have a `σ`-centred subposet of size `ℵ₁` which is closed under witnesses for the dense
sets. So, if `𝔠 = ℵ₂`, this axiom implies the axiom for all `σ`-centred posets
(`b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn`).

This file was written by Gemini (Google's AI model) and refactored by Claude (Anthropic's AI model)
working under the direction of David R. MacIver.
-/

@[expose] public noncomputable section

universe u

namespace TopologyByExample.Forcing

open ZFFormula

/-- Martin's Axiom at `ℵ₁` for `σ`-centred forcing posets of size `≤ ℵ₁` inside `M`. -/
def b3MAaleph1SigmaCentred (M : Set ZFSet.{u}) [TransitiveModel M] : Prop :=
  ∀ (poset : ForcingPoset M), IsSigmaCentredIn M poset →
    HasInjectionIn M poset.P (aleph1In M) →
    ∀ 𝒟 ∈ M, HasInjectionIn M 𝒟 (aleph1In M) → (∀ D ∈ 𝒟, poset.IsDense D) →
      ∃ H ∈ M, H ⊆ poset.P ∧ poset.one ∈ H ∧
        (∀ p ∈ H, ∀ q ∈ poset.P, poset.Le p q → q ∈ H) ∧
        (∀ p ∈ H, ∀ q ∈ H, ∃ r ∈ H, poset.Le r p ∧ poset.Le r q) ∧
        (∀ D ∈ 𝒟, ∃ p ∈ H, p ∈ D)

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: definability of the one-step closure operator.
-/
theorem b3_subposet_step_def {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {𝒟 θ W : ZFSet.{u}}
    (h𝒟M : 𝒟 ∈ M) (hθM : θ ∈ M) (hWM : W ∈ M) :
    let FinP := b3FinSubsetsIn M poset.P
    let stepSet (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z =>
      z ∈ Q ∨
      (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
          ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
    (∀ Q ∈ M, stepSet Q ∈ M) ∧ Definable3 M (fun _ Q Q' => Q' = stepSet Q) := by
  let FinP := b3FinSubsetsIn M poset.P
  have hFinPM : FinP ∈ M := b3FinSubsetsIn_mem poset.P_mem
  let stepSet (Q : ZFSet.{u}) : ZFSet.{u} := ZFSet.sep (fun z =>
    z ∈ Q ∨
    (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
    (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
  have hStepRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
      -- 0=z, 1=Q, 2=𝒟, 3=poset.P, 4=poset.le, 5=θ, 6=W, 7=FinP
      ρ 0 ∈ ρ 1 ∨
      (∃ p ∈ ρ 1, ∃ D ∈ ρ 2, ρ 0 ∈ D ∧ ZFSet.pair (ρ 0) p ∈ ρ 4 ∧
        ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 4)) ∨
      (∃ A ∈ ρ 7, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair (ρ 0) x ∈ ρ 4) ∧
        ∃ ξ ∈ ρ 5, ZFSet.pair ξ (ρ 0) ∈ ρ 6 ∧
          ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 4))) :=
    (PureDelta0.mem 0 1).or
    ((PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.mem 2 0).and
      ((PureDelta0.pair_mem 2 1 6).and (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 3 9).and
        (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
          ((PureDelta0.mem 0 3).and (PureDelta0.pair_mem 0 4 9)).not))))))))).or
     (PureDelta0.bex 7 ((PureDelta0.ball 0 (PureDelta0.mem 0 3)).and
      ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 6)).and
       (PureDelta0.bex 6 ((PureDelta0.pair_mem 0 2 8).and
         (PureDelta0.ball 0 (PureDelta0.ball 6 ((PureDelta0.pair_mem 1 0 10).imp
           (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 9)).not)))))))))
  have hStepM : ∀ Q ∈ M, stepSet Q ∈ M := fun Q hQM => by
    have hD1 := hStepRaw.toDefinable1 (M := M) [Q, 𝒟, poset.P, poset.le, θ, W, FinP] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl | rfl | rfl
      · exact hQM
      · exact h𝒟M
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM
      · exact hFinPM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]; rfl) poset.P_mem
  have hStepDef : Definable3 M (fun _ Q Q' => Q' = stepSet Q) := by
    have hRaw2 : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        -- 0=n, 1=Q, 2=Q', 3=𝒟, 4=P, 5=le, 6=θ, 7=W, 8=FinP
        (∀ z ∈ ρ 2, z ∈ ρ 4 ∧ (z ∈ ρ 1 ∨
          (∃ p ∈ ρ 1, ∃ D ∈ ρ 3, z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
          (∃ A ∈ ρ 8, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair z x ∈ ρ 5) ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 5)))) ∧
        (∀ z ∈ ρ 4, (z ∈ ρ 1 ∨
          (∃ p ∈ ρ 1, ∃ D ∈ ρ 3, z ∈ D ∧ ZFSet.pair z p ∈ ρ 5 ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (z' ∈ D ∧ ZFSet.pair z' p ∈ ρ 5)) ∨
          (∃ A ∈ ρ 8, (∀ x ∈ A, x ∈ ρ 1) ∧ (∀ x ∈ A, ZFSet.pair z x ∈ ρ 5) ∧
            ∃ ξ ∈ ρ 6, ZFSet.pair ξ z ∈ ρ 7 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 4, ZFSet.pair η z' ∈ ρ 7 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 5))) →
          z ∈ ρ 2)) :=
      let sh : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 5 | 4 => 6 | 5 => 7 | 6 => 8 | _ => 9
      (PureDelta0.ball 2 ((PureDelta0.mem 0 5).and (hStepRaw.reindex sh))).and
      (PureDelta0.ball 4 ((hStepRaw.reindex sh).imp (PureDelta0.mem 0 3)))
    obtain ⟨φ, _, hReal⟩ := hRaw2.exists_formula
    let σ : ℕ → ZFSet.{u} := fun
      | 0 => 𝒟 | 1 => poset.P | 2 => poset.le | 3 => θ | 4 => W | _ => FinP
    have hσ : ∀ i, σ i ∈ M := fun
      | 0 => h𝒟M | 1 => poset.P_mem | 2 => poset.le_mem | 3 => hθM | 4 => hWM | _ + 5 => hFinPM
    let mp : ℕ → ℕ | 0 => 0 | 1 => 2 | 2 => 4 | 3 => 1 | 4 => 3 | 5 => 5 | 6 => 7 | 7 => 9 | _ => 11
    refine ⟨φ.reindex mp, σ, hσ, fun ρ hρ => ?_⟩
    rw [realize_reindex]
    refine Iff.trans ?_ (hReal M TransitiveModel.trans _ (fun i =>
      interleave_mem hρ hσ (mp i))).symm
    have h1 : interleave ρ σ (mp 1) = ρ 1 := interleave_even ρ σ 1
    have h2 : interleave ρ σ (mp 2) = ρ 2 := interleave_even ρ σ 2
    have h3 : interleave ρ σ (mp 3) = 𝒟 := interleave_odd ρ σ 0
    have h4 : interleave ρ σ (mp 4) = poset.P := interleave_odd ρ σ 1
    have h5 : interleave ρ σ (mp 5) = poset.le := interleave_odd ρ σ 2
    have h6 : interleave ρ σ (mp 6) = θ := interleave_odd ρ σ 3
    have h7 : interleave ρ σ (mp 7) = W := interleave_odd ρ σ 4
    have h8 : interleave ρ σ (mp 8) = FinP := interleave_odd ρ σ 5
    dsimp only [Function.comp_apply]
    rw [h1, h2, h3, h4, h5, h6, h7, h8]
    constructor
    · intro hEq; rw [hEq]
      exact ⟨fun z hz => ZFSet.mem_sep.mp hz, fun z hz h => ZFSet.mem_sep.mpr ⟨hz, h⟩⟩
    · rintro ⟨ha, hb⟩
      exact ZFSet.ext fun z => ⟨fun hz => ZFSet.mem_sep.mpr (ha z hz),
        fun hz => let ⟨hzP, h⟩ := ZFSet.mem_sep.mp hz; hb z hzP h⟩
  exact ⟨hStepM, hStepDef⟩

/-- Helper for `b3_subposet_of_aleph1_sigmaCentred`: finite-lower-bound closure `W2` injects into
`ω₁^M`. -/
theorem b3_subposet_w2_inj {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M) {θ W Qk : ZFSet.{u}}
    (hθM : θ ∈ M) (hθOrd : ZFSet.IsOrdinal θ) (hWM : W ∈ M)
    (hWFunc : ZFSet.IsFunc θ poset.P W)
    (hQkM : Qk ∈ M) (ih : HasInjectionIn M Qk (aleph1In M)) :
    let FinQk := b3FinSubsetsIn M Qk
    let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
        ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
    W2 ∈ M ∧ HasInjectionIn M W2 (aleph1In M) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  let FinQk := b3FinSubsetsIn M Qk
  have hFinQkM : FinQk ∈ M := b3FinSubsetsIn_mem hQkM
  let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
      ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
        ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
  have hW2M : W2 ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ A ∈ ρ 1, (∀ x ∈ A, ZFSet.pair (ρ 0) x ∈ ρ 3) ∧
          ∃ ξ ∈ ρ 4, ZFSet.pair ξ (ρ 0) ∈ ρ 5 ∧
            ∀ η ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair η z' ∈ ρ 5 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 3)) :=
      PureDelta0.bex 1 ((PureDelta0.ball 0 (PureDelta0.pair_mem 2 0 5)).and
        (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 2 7).and
          (PureDelta0.ball 0 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
            (PureDelta0.ball 3 (PureDelta0.pair_mem 1 0 8)).not))))))
    have hD1 := hRaw.toDefinable1 (M := M) [FinQk, poset.P, poset.le, θ, W] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl | rfl | rfl
      · exact hFinQkM
      · exact poset.P_mem
      · exact poset.le_mem
      · exact hθM
      · exact hWM)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  have hW2Inj : HasInjectionIn M W2 (aleph1In M) := by
    let FinGood := ZFSet.sep (fun A => ∃ z ∈ W2, (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x)) FinQk
    have hFinGoodM : FinGood ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ z ∈ ρ 1, (∀ x ∈ ρ 0, ZFSet.pair z x ∈ ρ 3) ∧
            ∃ ξ ∈ ρ 4, ZFSet.pair ξ z ∈ ρ 5 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 2, ZFSet.pair η z' ∈ ρ 5 → ¬ (∀ x ∈ ρ 0, ZFSet.pair z' x ∈ ρ 3)) :=
        PureDelta0.bex 1 ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 5)).and
          (PureDelta0.bex 5 ((PureDelta0.pair_mem 0 1 7).and
            (PureDelta0.ball 0 (PureDelta0.ball 5 ((PureDelta0.pair_mem 1 0 9).imp
              (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 8)).not))))))
      have hD1 := hRaw.toDefinable1 (M := M) [W2, poset.P, poset.le, θ, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl
        · exact hW2M
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hθM
        · exact hWM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) hFinQkM
    let g2 := ZFSet.sep (fun pr => ∃ A ∈ FinGood, ∃ z ∈ W2, pr = ZFSet.pair A z ∧
        (∀ x ∈ A, poset.Le z x) ∧ ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x))
      (ZFSet.prod FinGood W2)
    have hg2M : g2 ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ A ∈ ρ 1, ∃ z ∈ ρ 2, ρ 0 = ZFSet.pair A z ∧
            (∀ x ∈ A, ZFSet.pair z x ∈ ρ 4) ∧ ∃ ξ ∈ ρ 5, ZFSet.pair ξ z ∈ ρ 6 ∧
              ∀ η ∈ ξ, ∀ z' ∈ ρ 3, ZFSet.pair η z' ∈ ρ 6 → ¬ (∀ x ∈ A, ZFSet.pair z' x ∈ ρ 4)) :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 1 (PureDelta0.pair_mem 1 0 7)).and
            (PureDelta0.bex 7 ((PureDelta0.pair_mem 0 1 9).and
              (PureDelta0.ball 0 (PureDelta0.ball 7 ((PureDelta0.pair_mem 1 0 11).imp
                (PureDelta0.ball 4 (PureDelta0.pair_mem 1 0 10)).not))))))))
      have hD1 := hRaw.toDefinable1 (M := M) [FinGood, W2, poset.P, poset.le, θ, W] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl | rfl | rfl | rfl
        · exact hFinGoodM
        · exact hW2M
        · exact poset.P_mem
        · exact poset.le_mem
        · exact hθM
        · exact hWM)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero,
          List.getD_cons_succ, ForcingPoset.Le]) (TransitiveModel.prod_mem hFinGoodM hW2M)
    have hSurj2 : HasSurjectionIn M FinGood W2 := by
      refine ⟨g2, hg2M, ⟨ZFSet.sep_subset, fun A hAFG => ?_⟩, fun z hzW2 => ?_⟩
      · obtain ⟨_, z, hzW2, hzLe, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hAFG
        refine ⟨z, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAFG, hzW2⟩, A, hAFG, z, hzW2,
          rfl, hzLe, ξ, hξθ, hξz, hMin⟩, fun z' hz' => ?_⟩
        obtain ⟨_, _, _, _, hz'W, hp, hz'Le, ξ', hξ'θ, hξ'z', hMin'⟩ := ZFSet.mem_sep.mp hz'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        rcases ZFSet.IsOrdinal.mem_trichotomous (hθOrd.mem hξ'θ) (hθOrd.mem hξθ) with hlt | heq |
          hgt
        · exact (hMin ξ' hlt z' (ZFSet.sep_subset hz'W) hξ'z' hz'Le).elim
        · exact (isFunction_of_isFunc hWFunc).2 ξ z' z (heq ▸ hξ'z') hξz
        · exact (hMin' ξ hgt z (ZFSet.sep_subset hzW2) hξz hzLe).elim
      · obtain ⟨_, A, hAFinQk, hzLe, ξ, hξθ, hξz, hMin⟩ := ZFSet.mem_sep.mp hzW2
        have hAFG : A ∈ FinGood := ZFSet.mem_sep.mpr ⟨hAFinQk, z, hzW2, hzLe, ξ, hξθ, hξz, hMin⟩
        exact ⟨A, hAFG, ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hAFG, hzW2⟩, A, hAFG, z, hzW2,
          rfl, hzLe, ξ, hξθ, hξz, hMin⟩⟩
    exact hasInjectionIn_trans hW2M hFinGoodM h1M
      (hasInjectionIn_of_hasSurjectionIn hW2M hFinGoodM hSurj2)
      (hasInjectionIn_trans hFinGoodM hFinQkM h1M
        (hasInjectionIn_of_subset hFinGoodM ZFSet.sep_subset)
        (b3_hasInjectionIn_finSubsetsIn hQkM h1M isCardinalIn_aleph1In omega_subset_aleph1In ih))
  exact ⟨hW2M, hW2Inj⟩

/-- Elementary subposet reduction for `σ`-centred posets: given ANY `σ`-centred `poset` in `M`
and `𝒟 ∈ M` with `𝒟 ↪ ω₁^M` of dense subsets, there exists a `σ`-centred subposet `P' ⊆ poset.P`
with `poset.one ∈ P'`, `P' ↪ ω₁^M`, and `D ∩ P'` dense in `P'` for all `D ∈ 𝒟`. -/
theorem b3_subposet_of_aleph1_sigmaCentred {M : Set ZFSet.{u}} [TransitiveModel M]
    (poset : ForcingPoset M)
    {𝒟 : ZFSet.{u}} (h𝒟M : 𝒟 ∈ M) (h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M))
    (h𝒟Dense : ∀ D ∈ 𝒟, poset.IsDense D) :
    ∃ P' ∈ M, P' ⊆ poset.P ∧ poset.one ∈ P' ∧ HasInjectionIn M P' (aleph1In M) ∧
      (∀ D ∈ 𝒟, ∀ p ∈ P', ∃ q ∈ P', q ∈ D ∧ poset.Le q p) ∧
      (∀ A ∈ b3FinSubsetsIn M P', (∃ r ∈ poset.P, ∀ x ∈ A, poset.Le r x) →
        ∃ r ∈ P', ∀ x ∈ A, poset.Le r x) := by
  have h1M : aleph1In M ∈ M := aleph1In_mem
  have hW : ZFSet.omega.{u} ∈ M := TransitiveModel.omega_mem
  obtain ⟨θ, hθM, hθOrd, W, hWM, hWFunc, hWSurj⟩ := TransitiveModel.choice poset.P_mem
  let PP := TransitiveModel.powersetIn M poset.P
  have hPPM : PP ∈ M := TransitiveModel.powersetIn_mem poset.P_mem
  let FinP := b3FinSubsetsIn M poset.P
  have hFinPM : FinP ∈ M := b3FinSubsetsIn_mem poset.P_mem
  -- One closure step `Q ↦ Q ∪ W1(Q) ∪ W2(Q)` inside `PP`!
  let stepSet (Q : ZFSet.{u}) : ZFSet.{u} :=
    ZFSet.sep (fun z => z ∈ Q ∨
      (∃ p ∈ Q, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (z' ∈ D ∧ poset.Le z' p)) ∨
      (∃ A ∈ FinP, A ⊆ Q ∧ (∀ x ∈ A, poset.Le z x) ∧
        ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧
          ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W → ¬ (∀ x ∈ A, poset.Le z' x))) poset.P
  obtain ⟨hStepM, hStepDef⟩ := b3_subposet_step_def poset h𝒟M hθM hWM
  have hQ0In : ({poset.one} : ZFSet.{u}) ∈ PP := (TransitiveModel.mem_powersetIn poset.P_mem).mpr
    ⟨TransitiveModel.singleton_mem poset.one_mem,
      fun x hx => ZFSet.mem_singleton.mp hx ▸ poset.one_mem_P⟩
  obtain ⟨seq, hSeqIn, hSeq0, hSeqSucc⟩ := exists_omega_chain_of_step hPPM hQ0In hStepDef
    (fun _ _ Q hQPP => ⟨stepSet Q, (TransitiveModel.mem_powersetIn poset.P_mem).mpr
      ⟨hStepM Q (TransitiveModel.trans hPPM hQPP), ZFSet.sep_subset⟩, rfl⟩)
  obtain ⟨hSeqM, hSeqFunc⟩ := (TransitiveModel.mem_funsIn hW hPPM).mp hSeqIn
  let P' := ZFSet.sUnion (ran seq)
  have hP'M : P' ∈ M := TransitiveModel.sUnion_mem (ran_mem hSeqM)
  have hStageMem : ∀ k : ℕ, apply seq (zfNat k) ∈ M ∧ apply seq (zfNat k) ⊆ poset.P := fun k =>
    (TransitiveModel.mem_powersetIn poset.P_mem).mp
      (apply_mem_codomain hSeqFunc (zfNat_mem_omega k))
  have hStageMono : ∀ j k : ℕ, j ≤ k → apply seq (zfNat j) ⊆ apply seq (zfNat k) := by
    intro j k hjk
    induction hjk with
    | refl => exact fun _ h => h
    | @step m _ ih =>
      intro z hz
      rw [hSeqSucc m]
      exact ZFSet.mem_sep.mpr ⟨(hStageMem m).2 (ih hz), Or.inl (ih hz)⟩
  have hP'Mem : ∀ z, z ∈ P' ↔ ∃ k : ℕ, z ∈ apply seq (zfNat k) := fun z => by
    simp only [P', ZFSet.mem_sUnion, mem_ran]
    constructor
    · rintro ⟨Q, ⟨n, hnQ⟩, hzQ⟩
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1
      exact ⟨k, apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnQ ▸ hzQ⟩
    · rintro ⟨k, hzk⟩
      exact ⟨apply seq (zfNat k), ⟨zfNat k, pair_apply_mem (isFunction_of_isFunc hSeqFunc)
        ((dom_eq_of_isFunc hSeqFunc).symm ▸ zfNat_mem_omega k)⟩, hzk⟩
  -- Prove each stage `apply seq (zfNat k) ↪ ω₁^M`!
  have hStageInj : ∀ k : ℕ, HasInjectionIn M (apply seq (zfNat k)) (aleph1In M) := by
    intro k
    induction k with
    | zero =>
      change HasInjectionIn M (apply seq ∅) (aleph1In M)
      rw [hSeq0]
      exact hasInjectionIn_trans (TransitiveModel.singleton_mem poset.one_mem) hW h1M
        (isCountableIn_singleton poset.one_mem) (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    | succ k ih =>
      let Qk := apply seq (zfNat k)
      have hQkM := (hStageMem k).1
      have hQkSub := (hStageMem k).2
      have hEq : apply seq (zfNat (k + 1)) = stepSet Qk := hSeqSucc k
      rw [hEq]
      -- Split `stepSet Qk` into `Qk ∪ W1 ∪ W2`, each injecting into `ω₁^M`!
      let W1 := ZFSet.sep (fun z => ∃ p ∈ Qk, ∃ D ∈ 𝒟, z ∈ D ∧ poset.Le z p ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (z' ∈ D ∧ poset.Le z' p)) poset.P
      obtain ⟨hW1M, hW1Inj⟩ := b2_closure_W1_inj poset h𝒟M h𝒟Inj1 h𝒟Dense hθM hθOrd hWM hWFunc
        hWSurj hQkM hQkSub ih
      let FinQk := b3FinSubsetsIn M Qk
      let W2 := ZFSet.sep (fun z => ∃ A ∈ FinQk, (∀ x ∈ A, poset.Le z x) ∧
          ∃ ξ ∈ θ, ZFSet.pair ξ z ∈ W ∧ ∀ η ∈ ξ, ∀ z' ∈ poset.P, ZFSet.pair η z' ∈ W →
            ¬ (∀ x ∈ A, poset.Le z' x)) poset.P
      obtain ⟨hW2M, hW2Inj⟩ := b3_subposet_w2_inj poset hθM hθOrd hWM hWFunc hQkM ih
      have hSubStep : stepSet Qk ⊆ (Qk ∪ W1) ∪ W2 := fun z hz => by
        obtain ⟨hzP, hQ | h1 | ⟨A, hAFinP, hAQ, hRest⟩⟩ := ZFSet.mem_sep.mp hz
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inl hQ)))
        · exact ZFSet.mem_union.mpr (Or.inl (ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hzP,
            h1⟩))))
        · obtain ⟨hAM, _, hAFin⟩ := (mem_b3FinSubsetsIn poset.P_mem).mp hAFinP
          exact ZFSet.mem_union.mpr (Or.inr (ZFSet.mem_sep.mpr ⟨hzP, A,
            (mem_b3FinSubsetsIn hQkM).mpr ⟨hAM, hAQ, hAFin⟩, hRest⟩))
      exact hasInjectionIn_trans (hStepM Qk hQkM)
        (TransitiveModel.union_mem (TransitiveModel.union_mem hQkM hW1M) hW2M) h1M
        (hasInjectionIn_of_subset (hStepM Qk hQkM) hSubStep)
        (hasInjectionIn_union_aleph1 (TransitiveModel.union_mem hQkM hW1M) hW2M
          (hasInjectionIn_union_aleph1 hQkM hW1M ih hW1Inj) hW2Inj)
  have hP'Inj : HasInjectionIn M P' (aleph1In M) := by
    have hRanInj : HasInjectionIn M (ran seq) (aleph1In M) := by
      have hSeqF : ZFSet.IsFunc ZFSet.omega (ran seq) seq :=
        ⟨fun pr hpr => by
          obtain ⟨n, hn, Q, _, rfl⟩ := ZFSet.mem_prod.mp (hSeqFunc.1 hpr)
          exact ZFSet.pair_mem_prod.mpr ⟨hn, mem_ran.mpr ⟨n, hpr⟩⟩, hSeqFunc.2⟩
      exact hasInjectionIn_trans (ran_mem hSeqM) hW h1M
        (hasInjectionIn_of_hasSurjectionIn (ran_mem hSeqM) hW ⟨seq, hSeqM, hSeqF, fun Q hQ =>
          let ⟨n, hnQ⟩ := mem_ran.mp hQ; ⟨n, (ZFSet.pair_mem_prod.mp (hSeqF.1 hnQ)).1, hnQ⟩⟩)
        (hasInjectionIn_of_subset hW omega_subset_aleph1In)
    exact hasInjectionIn_sUnion_of_aleph1 (ran_mem hSeqM) hRanInj fun Q hQ => by
      obtain ⟨n, hnQ⟩ := mem_ran.mp hQ
      obtain ⟨k, rfl⟩ := mem_omega_iff.mp (ZFSet.pair_mem_prod.mp (hSeqFunc.1 hnQ)).1
      exact apply_eq_of_mem (isFunction_of_isFunc hSeqFunc) hnQ ▸ hStageInj k
  refine ⟨P', hP'M, fun z hz => let ⟨k, hzk⟩ := (hP'Mem z).mp hz; (hStageMem k).2 hzk,
    (hP'Mem _).mpr ⟨0, hSeq0.symm ▸ ZFSet.mem_singleton.mpr rfl⟩, hP'Inj,
    fun D hD𝒟 p hpP' => ?_, fun A hAFinP' ⟨r₀, hr₀P, hr₀Le⟩ => ?_⟩
  · obtain ⟨k, hpk⟩ := (hP'Mem p).mp hpP'
    obtain ⟨z₀, hz₀D, hz₀p⟩ := h𝒟Dense D hD𝒟 p ((hStageMem k).2 hpk)
    have hz₀P : z₀ ∈ poset.P := (ZFSet.pair_mem_prod.mp (poset.le_subset hz₀p)).1
    obtain ⟨ξ₀, hξ₀θ, hξ₀z₀⟩ := hWSurj z₀ hz₀P
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ z ∈ D ∧ poset.Le z p }
    obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzD, hzp⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, z₀, hz₀P, hξ₀z₀, hz₀D, hz₀p⟩
    refine ⟨z, (hP'Mem z).mpr ⟨k + 1, ?_⟩, hzD, hzp⟩
    rw [hSeqSucc k]
    exact ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inl ⟨p, hpk, D, hD𝒟, hzD, hzp, ξ, hξθ, hξz,
      fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG.1, hG.2⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hη)⟩)⟩
  · -- Every finite `A ⊆ P'` is contained in `apply seq (zfNat m)` for some `m : ℕ`!
    obtain ⟨hAM, hAP', n, f, hfM, hfBij⟩ := (mem_b3FinSubsetsIn hP'M).mp hAFinP'
    have hBoundA : ∀ (sz : ℕ) (B g : ZFSet.{u}), B ∈ M → B ⊆ P' → g ∈ M →
        IsBijection (zfNat sz) B g → ∃ m : ℕ, B ⊆ apply seq (zfNat m) := by
      intro sz
      induction sz with
      | zero =>
        intro B g _ _ _ hgBij
        refine ⟨0, fun x hx => ?_⟩
        obtain ⟨i, hi, _⟩ := hgBij.2.2 x hx; exact (ZFSet.notMem_empty _ hi).elim
      | succ k ih =>
        intro B g hBM hBP' hgM hgBij
        obtain ⟨y₀, hy₀B, hB'M, hg'M, hg'Bij⟩ := isBijection_sdiff_singleton hBM hgM hgBij
        obtain ⟨m₁, hm₁⟩ := ih (B \ {y₀}) (restrict g (zfNat k)) hB'M
          (fun x hx => hBP' (ZFSet.mem_sdiff.mp hx).1) hg'M hg'Bij
        obtain ⟨m₀, hm₀⟩ := (hP'Mem y₀).mp (hBP' hy₀B)
        refine ⟨max m₀ m₁, fun x hx => ?_⟩
        by_cases hEq : x = y₀
        · exact hStageMono m₀ (max m₀ m₁) (le_max_left _ _) (hEq ▸ hm₀)
        · exact hStageMono m₁ (max m₀ m₁) (le_max_right _ _)
            (hm₁ (ZFSet.mem_sdiff.mpr ⟨hx, fun h => hEq (ZFSet.mem_singleton.mp h)⟩))
    obtain ⟨m, hmSub⟩ := hBoundA n A f hAM hAP' hfM hfBij
    obtain ⟨ξ₀, hξ₀θ, hξ₀r₀⟩ := hWSurj r₀ hr₀P
    let S : Set Ordinal.{u} :=
      { rk | ∃ ξ ∈ θ, rk = ξ.rank ∧ ∃ z ∈ poset.P, ZFSet.pair ξ z ∈ W ∧ ∀ x ∈ A, poset.Le z x }
    obtain ⟨ξ, hξθ, hξrk, z, hzP, hξz, hzLe⟩ :=
      WellFounded.min_mem (wellFounded_lt (α := Ordinal.{u})) S
        ⟨ξ₀.rank, ξ₀, hξ₀θ, rfl, r₀, hr₀P, hξ₀r₀, hr₀Le⟩
    refine ⟨z, (hP'Mem z).mpr ⟨m + 1, ?_⟩, hzLe⟩
    rw [hSeqSucc m]
    have hAFinP : A ∈ FinP := (mem_b3FinSubsetsIn poset.P_mem).mpr
      ⟨hAM, fun x hx => (hStageMem m).2 (hmSub hx), n, f, hfM, hfBij⟩
    exact ZFSet.mem_sep.mpr ⟨hzP, Or.inr (Or.inr ⟨A, hAFinP, hmSub, hzLe, ξ, hξθ, hξz,
      fun η hη z' hz' hηz' hG => WellFounded.not_lt_min (wellFounded_lt (α := Ordinal.{u})) S
        ⟨η, hθOrd.isTransitive _ hξθ hη, rfl, z', hz', hηz', hG⟩
        (hξrk ▸ ZFSet.rank_lt_of_mem hη)⟩)⟩

/-- `b3MAaleph1SigmaCentred ∧ 𝔠 = ℵ₂` implies full `MartinAxiomSigmaCentredIn`! -/
theorem b3_ma_aleph1_sc_and_c2_implies_martinAxiomSigmaCentredIn
    {M : Set ZFSet.{u}} [TransitiveModel M]
    (hMA : b3MAaleph1SigmaCentred M) (hC2 : ContinuumEqAleph2In M) :
    MartinAxiomSigmaCentredIn M := by
  have hPW := TransitiveModel.powersetIn_mem (M := M) TransitiveModel.omega_mem
  have h1M : aleph1In M ∈ M := aleph1In_mem
  intro poset hSC 𝒟 h𝒟M h𝒟Lt h𝒟Dense
  have h𝒟Inj1 : HasInjectionIn M 𝒟 (aleph1In M) := by
    by_contra hNo
    exact h𝒟Lt (hasInjectionIn_trans hPW aleph2In_mem h𝒟M hC2.2
      (hasInjectionIn_cardSuccIn_of_not_hasInjectionIn h𝒟M h1M hNo))
  obtain ⟨P', hP'M, hP'SubP, hOneP', hP'Inj1, hP'Dense, hP'FinLB⟩ :=
    b3_subposet_of_aleph1_sigmaCentred poset h𝒟M h𝒟Inj1 h𝒟Dense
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
      ZFSet.pair_mem_prod.mpr ⟨hp, hOneP'⟩⟩ }
  -- `poset'` is `σ`-centred (covered by `{ C ∩ P' | C ∈ 𝒞 }`)!
  have hSC' : IsSigmaCentredIn M poset' := by
    obtain ⟨𝒞, h𝒞M, h𝒞Cnt, hCentred, hCov⟩ := hSC
    let PP' := TransitiveModel.powersetIn M P'
    have hPP'M : PP' ∈ M := TransitiveModel.powersetIn_mem hP'M
    let mapC := ZFSet.sep (fun pr => ∃ C ∈ 𝒞, ∃ C' ∈ PP', pr = ZFSet.pair C C' ∧
        (∀ x ∈ C', x ∈ C ∧ x ∈ P') ∧ ∀ x ∈ C, x ∈ P' → x ∈ C') (ZFSet.prod 𝒞 PP')
    have hMapCM : mapC ∈ M := by
      have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
          ∃ C ∈ ρ 1, ∃ C' ∈ ρ 2, ρ 0 = ZFSet.pair C C' ∧
            (∀ x ∈ C', x ∈ C ∧ x ∈ ρ 3) ∧ ∀ x ∈ C, x ∈ ρ 3 → x ∈ C') :=
        PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
          ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
           (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
      have hD1 := hRaw.toDefinable1 (M := M) [𝒞, PP', P'] (fun z hz => by
        simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
        rcases hz with rfl | rfl | rfl <;> assumption)
      exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
        simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
        (TransitiveModel.prod_mem h𝒞M hPP'M)
    let 𝒞' := ran mapC
    have h𝒞'M : 𝒞' ∈ M := ran_mem hMapCM
    have hMapFunc : ZFSet.IsFunc 𝒞 𝒞' mapC :=
      ⟨fun z hz => by
        obtain ⟨C, hC, C', _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
        exact ZFSet.pair_mem_prod.mpr ⟨hC, mem_ran.mpr ⟨C, hz⟩⟩,
       fun C hC => by
        have hCM := TransitiveModel.trans h𝒞M hC
        have hIn : C ∩ P' ∈ PP' := (TransitiveModel.mem_powersetIn hP'M).mpr
          ⟨TransitiveModel.inter_mem hCM hP'M, fun x hx => (ZFSet.mem_inter.mp hx).2⟩
        refine ⟨C ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hC, hIn⟩, C, hC, C ∩ P', hIn,
          rfl,
          fun x hx => ZFSet.mem_inter.mp hx, fun x hx1 hx2 => ZFSet.mem_inter.mpr ⟨hx1, hx2⟩⟩,
          fun C' hC' => ?_⟩
        obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hC'
        obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
        exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_inter.mpr (h1 x hx),
          fun hx => let ⟨a, b⟩ := ZFSet.mem_inter.mp hx; h2 x a b⟩⟩
    have h𝒞'Cnt : IsCountableIn M 𝒞' := isCountableIn_of_hasInjectionIn h𝒞'M h𝒞M
      (hasInjectionIn_of_hasSurjectionIn h𝒞'M h𝒞M ⟨mapC, hMapCM, hMapFunc, fun C' hC' =>
        let ⟨C, hCC'⟩ := mem_ran.mp hC'
        ⟨C, (ZFSet.pair_mem_prod.mp (hMapFunc.1 hCC')).1, hCC'⟩⟩) h𝒞Cnt
    refine ⟨𝒞', h𝒞'M, h𝒞'Cnt, fun C' hC' => ?_, fun p hpP' => ?_⟩
    · obtain ⟨C, hCC'⟩ := mem_ran.mp hC'
      obtain ⟨_, _, hC𝒞, _, hC'In, hp, h1, _⟩ := ZFSet.mem_sep.mp hCC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      have hC'Sub : C' ⊆ P' := ((TransitiveModel.mem_powersetIn hP'M).mp hC'In).2
      refine ⟨hC'Sub, fun A hAM hAC' hAFin => ?_⟩
      obtain ⟨r₀, hr₀P, hr₀Le⟩ := (hCentred C hC𝒞).2 A hAM (fun x hx => (h1 x (hAC' hx)).1) hAFin
      obtain ⟨r, hrP', hrLe⟩ := hP'FinLB A
        ((mem_b3FinSubsetsIn hP'M).mpr ⟨hAM, fun x hx => hC'Sub (hAC' hx), hAFin⟩) ⟨r₀, hr₀P, hr₀Le⟩
      exact ⟨r, hrP', fun x hx => ZFSet.mem_inter.mpr
        ⟨hrLe x hx, ZFSet.pair_mem_prod.mpr ⟨hrP', hC'Sub (hAC' hx)⟩⟩⟩
    · obtain ⟨C, hC𝒞, hpC⟩ := hCov p (hP'SubP hpP')
      obtain ⟨C', hCC', _⟩ := hMapFunc.2 C hC𝒞
      obtain ⟨_, _, _, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hCC'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ⟨C', mem_ran.mpr ⟨C, hCC'⟩, h2 p hpC hpP'⟩
  -- Restrict `𝒟` to `𝒟' = { D ∩ P' | D ∈ 𝒟 }`!
  let PP' := TransitiveModel.powersetIn M P'
  have hPP'M : PP' ∈ M := TransitiveModel.powersetIn_mem hP'M
  let mapD := ZFSet.sep (fun pr => ∃ D ∈ 𝒟, ∃ D' ∈ PP', pr = ZFSet.pair D D' ∧
      (∀ x ∈ D', x ∈ D ∧ x ∈ P') ∧ ∀ x ∈ D, x ∈ P' → x ∈ D') (ZFSet.prod 𝒟 PP')
  have hMapDM : mapD ∈ M := by
    have hRaw : PureDelta0 (fun ρ : ℕ → ZFSet.{u} =>
        ∃ D ∈ ρ 1, ∃ D' ∈ ρ 2, ρ 0 = ZFSet.pair D D' ∧
          (∀ x ∈ D', x ∈ D ∧ x ∈ ρ 3) ∧ ∀ x ∈ D, x ∈ ρ 3 → x ∈ D') :=
      PureDelta0.bex 1 (PureDelta0.bex 3 ((PureDelta0.isPair 1 0 2).and
        ((PureDelta0.ball 0 ((PureDelta0.mem 0 2).and (PureDelta0.mem 0 6))).and
         (PureDelta0.ball 1 ((PureDelta0.mem 0 6).imp (PureDelta0.mem 0 1))))))
    have hD1 := hRaw.toDefinable1 (M := M) [𝒟, PP', P'] (fun z hz => by
      simp only [List.mem_cons, List.not_mem_nil, or_false] at hz
      rcases hz with rfl | rfl | rfl <;> assumption)
    exact TransitiveModel.sep_mem_of_definable (hD1.of_iff fun _ _ => by
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ])
      (TransitiveModel.prod_mem h𝒟M hPP'M)
  let 𝒟' := ran mapD
  have h𝒟'M : 𝒟' ∈ M := ran_mem hMapDM
  have hMapDFunc : ZFSet.IsFunc 𝒟 𝒟' mapD :=
    ⟨fun z hz => by
      obtain ⟨D, hD, D', _, rfl⟩ := ZFSet.mem_prod.mp (ZFSet.sep_subset hz)
      exact ZFSet.pair_mem_prod.mpr ⟨hD, mem_ran.mpr ⟨D, hz⟩⟩,
     fun D hD => by
      have hDM := TransitiveModel.trans h𝒟M hD
      have hIn : D ∩ P' ∈ PP' := (TransitiveModel.mem_powersetIn hP'M).mpr
        ⟨TransitiveModel.inter_mem hDM hP'M, fun x hx => (ZFSet.mem_inter.mp hx).2⟩
      refine ⟨D ∩ P', ZFSet.mem_sep.mpr ⟨ZFSet.pair_mem_prod.mpr ⟨hD, hIn⟩, D, hD, D ∩ P', hIn, rfl,
        fun x hx => ZFSet.mem_inter.mp hx, fun x hx1 hx2 => ZFSet.mem_inter.mpr ⟨hx1, hx2⟩⟩,
        fun D' hD' => ?_⟩
      obtain ⟨_, _, _, _, _, hp, h1, h2⟩ := ZFSet.mem_sep.mp hD'
      obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
      exact ZFSet.ext fun x => ⟨fun hx => ZFSet.mem_inter.mpr (h1 x hx),
        fun hx => let ⟨a, b⟩ := ZFSet.mem_inter.mp hx; h2 x a b⟩⟩
  have h𝒟'Inj1 : HasInjectionIn M 𝒟' (aleph1In M) :=
    hasInjectionIn_trans h𝒟'M h𝒟M h1M
      (hasInjectionIn_of_hasSurjectionIn h𝒟'M h𝒟M ⟨mapD, hMapDM, hMapDFunc, fun D' hD' =>
        let ⟨D, hDD'⟩ := mem_ran.mp hD'
        ⟨D, (ZFSet.pair_mem_prod.mp (hMapDFunc.1 hDD')).1, hDD'⟩⟩) h𝒟Inj1
  have h𝒟'Dense : ∀ D' ∈ 𝒟', poset'.IsDense D' := fun D' hD' p hpP' => by
    obtain ⟨D, hDD'⟩ := mem_ran.mp hD'
    obtain ⟨_, _, hD𝒟, _, _, hp, _, h2⟩ := ZFSet.mem_sep.mp hDD'
    obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
    obtain ⟨q, hqP', hqD, hqp⟩ := hP'Dense D hD𝒟 p hpP'
    exact ⟨q, h2 q hqD hqP', ZFSet.mem_inter.mpr ⟨hqp, ZFSet.pair_mem_prod.mpr ⟨hqP', hpP'⟩⟩⟩
  obtain ⟨H', hH'M, hH'Sub, hOneH', _, hH'Dir, hH'Meet⟩ :=
    hMA poset' hSC' hP'Inj1 𝒟' h𝒟'M h𝒟'Inj1 h𝒟'Dense
  -- Take upward closure `H := { q ∈ poset.P | ∃ p ∈ H', p ≤ q }`!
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
      simp only [envCons_zero, envCons_succ, envOfList, List.getD_cons_zero, List.getD_cons_succ,
        ForcingPoset.Le]) poset.P_mem
  refine ⟨H, hHM, ZFSet.sep_subset,
    ZFSet.mem_sep.mpr ⟨poset.one_mem_P, poset.one, hOneH', poset.le_refl _ poset.one_mem_P⟩,
    fun p hpH q hqP hpq => let ⟨_, r, hrH', hrp⟩ := ZFSet.mem_sep.mp hpH
      ZFSet.mem_sep.mpr ⟨hqP, r, hrH', poset.le_trans hrp hpq⟩,
    fun p hpH q hqH => by
      obtain ⟨_, p', hp'H', hp'p⟩ := ZFSet.mem_sep.mp hpH
      obtain ⟨_, q', hq'H', hq'q⟩ := ZFSet.mem_sep.mp hqH
      obtain ⟨r, hrH', hrp', hrq'⟩ := hH'Dir p' hp'H' q' hq'H'
      have hrP : r ∈ poset.P := hP'SubP (hH'Sub hrH')
      exact ⟨r, ZFSet.mem_sep.mpr ⟨hrP, r, hrH', poset.le_refl r hrP⟩,
        poset.le_trans (ZFSet.mem_inter.mp hrp').1 hp'p,
        poset.le_trans (ZFSet.mem_inter.mp hrq').1 hq'q⟩,
    fun D hD𝒟 => ?_⟩
  obtain ⟨D', hDD', _⟩ := hMapDFunc.2 D hD𝒟
  obtain ⟨p, hpH', hpD'⟩ := hH'Meet D' (mem_ran.mpr ⟨D, hDD'⟩)
  obtain ⟨_, _, _, _, _, hp, h1, _⟩ := ZFSet.mem_sep.mp hDD'
  obtain ⟨rfl, rfl⟩ := ZFSet.pair_inj.mp hp
  have hpP : p ∈ poset.P := hP'SubP (hH'Sub hpH')
  exact ⟨p, ZFSet.mem_sep.mpr ⟨hpP, p, hpH', poset.le_refl p hpP⟩, (h1 p hpD').1⟩

end TopologyByExample.Forcing
